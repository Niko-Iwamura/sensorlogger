package com.zcode.sensorlogger.core

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.app.Service
import android.content.Intent
import android.content.IntentFilter
import android.content.pm.ServiceInfo
import android.hardware.Sensor
import android.hardware.SensorEvent
import android.hardware.SensorEventListener
import android.hardware.SensorManager
import android.location.Location
import android.location.LocationListener
import android.location.LocationManager
import android.os.BatteryManager
import android.os.Build
import android.os.Bundle
import android.os.Handler
import android.os.HandlerThread
import android.os.IBinder
import android.os.Looper
import android.os.PowerManager
import android.os.SystemClock
import android.provider.Settings
import android.widget.Toast
import androidx.core.app.NotificationCompat
import androidx.core.app.ServiceCompat
import com.zcode.sensorlogger.MainActivity
import com.zcode.sensorlogger.R
import org.json.JSONArray
import org.json.JSONObject
import java.io.File
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale
import java.util.TimeZone
import java.util.concurrent.ConcurrentHashMap
import java.util.concurrent.TimeUnit
import java.util.concurrent.atomic.AtomicBoolean

/** Live state the UI polls, like the original's logger screen. */
object RecordingState {
    @Volatile var running = false
    @Volatile var folderName: String? = null
    @Volatile var startedAt = 0L
    @Volatile var rootDenied = false
    @Volatile var outputError: String? = null
    val sourceWarnings = ConcurrentHashMap<String, String>()
    val rows = ConcurrentHashMap<String, Long>()
}

/**
 * Foreground service that reproduces the original's write path:
 * a folder named by UTC start time, one CSV per enabled sensor with the
 * header time,seconds_elapsed,fields, written through buffered streams
 * flushed about once a second, and finalised with Metadata.csv and
 * Manifest.csv when the recording stops. Recording-level tags currently
 * live in the local catalogue sidecar; this service does not write Tags.csv.
 *
 * Root-interface channels (cellular / Wi-Fi / Bluetooth / thermal) are
 * sampled through su on a background poll thread, not on the UI thread,
 * and written to their own CSVs like any other source.
 */
class RecordingService : Service(), SensorEventListener, LocationListener {

    companion object {
        const val ACTION_START = "com.zcode.sensorlogger.START"
        const val ACTION_STOP = "com.zcode.sensorlogger.STOP"
        const val ACTION_ANNOTATE = "com.zcode.sensorlogger.ANNOTATE"
        const val EXTRA_TAG = "tag"
        const val EXTRA_PRESS_MS = "press_ms"
        const val ACTION_RESET_ORIENTATION = "com.zcode.sensorlogger.RESET_ORIENTATION"
        private const val ANNOTATION = "annotation"
        private const val CHANNEL_ID = "recording"
        private const val NOTIF_ID = 1
    }

    private lateinit var sensorManager: SensorManager
    private lateinit var locationManager: LocationManager
    private var wakeLock: PowerManager.WakeLock? = null
    private val recordingLifecycle = RecordingLifecycle<RecordingWriter>()

    private var dir: File? = null
    private val writers = ConcurrentHashMap<String, RecordingWriter>()
    private val defs = HashMap<String, SensorDef>()   // sensor key -> descriptor
    private val sampleRatesUs = HashMap<String, Int>()
    private val samplePeriodsNs = HashMap<String, Long>()
    private val lastSampleElapsedNs = HashMap<String, Long>()
    private var locationDef: SensorDef? = null
    private var pollDefKeys = listOf<String>()        // battery, brightness
    private var rootDefKeys = listOf<String>()        // su-sampled channels
    private var rootChecked = false                    // su grant checked once per recording
    private var annotationWriter: RecordingWriter? = null
    private var startedAt = 0L
    private var startedElapsedNs = 0L
    private var epochOffsetNs = 0L
    private var rate = SensorCatalog.RATE_NORMAL
    private val handler = Handler(Looper.getMainLooper())
    private var pollThread: HandlerThread? = null
    private var pollHandler: Handler? = null
    private val finalizationCallbacks = mutableListOf<() -> Unit>()
    private val eventFailureStopPosted = AtomicBoolean(false)
    private val rowTotal: Long get() = RecordingState.rows.values.sum()

    /**
     * Register ownership before exposing a writer to source callbacks. The active
     * map may later drop a rejected source, but the lifecycle registry retains the
     * writer so stop/rollback still closes it and accounts for its I/O result.
     */
    private fun registerWriter(key: String, writer: RecordingWriter): RecordingWriter {
        try {
            recordingLifecycle.ownWriter(key, writer)
        } catch (error: Exception) {
            writer.close()
            throw error
        }
        writers[key] = writer
        return writer
    }

    /** Stop sampling with a source but retain lifecycle ownership for diagnostics/final inventory. */
    private fun rejectWriter(key: String, reason: String) {
        RecordingState.sourceWarnings[key] = reason
        val rejected = writers.remove(key) ?: return
        // Queue the close behind every earlier accepted row for this writer.
        // If admission has already closed, the finalizer owns the close instead.
        dispatchRecordingEvent { rejected.close() }
    }

    /**
     * Any dispatch failure while the session is starting/recording is a fail-stop
     * condition. The lifecycle retains the cause; this callback routes it through
     * the same queue-draining finalizer used by an ordinary user stop.
     */
    private fun dispatchRecordingEvent(event: () -> Unit): Boolean {
        val accepted = recordingLifecycle.dispatchEvent(event)
        if (!accepted &&
            (recordingLifecycle.phase == RecordingPhase.STARTING ||
                recordingLifecycle.phase == RecordingPhase.RECORDING) &&
            eventFailureStopPosted.compareAndSet(false, true)
        ) {
            val posted = handler.post {
                try {
                    if (recordingLifecycle.phase == RecordingPhase.STARTING ||
                        recordingLifecycle.phase == RecordingPhase.RECORDING
                    ) {
                        Toast.makeText(
                            this,
                            "Recording stopped: writer queue failed or was saturated; partial data retained.",
                            Toast.LENGTH_LONG,
                        ).show()
                        stopRecording { stopSelf() }
                    }
                } finally {
                    eventFailureStopPosted.set(false)
                }
            }
            if (!posted) eventFailureStopPosted.set(false)
        }
        return accepted
    }

    private fun enqueueRow(
        key: String,
        values: List<String>,
        measurementElapsedNs: Long = SystemClock.elapsedRealtimeNanos(),
    ) {
        val target = writers[key] ?: return
        val immutableValues = values.toList()
        dispatchRecordingEvent {
            target.writeRow(immutableValues, measurementElapsedNs)
            row(key)
        }
    }

    private fun enqueueValues(
        key: String,
        values: List<Double>,
        measurementElapsedNs: Long = SystemClock.elapsedRealtimeNanos(),
    ) {
        val target = writers[key] ?: return
        val immutableValues = values.toList()
        dispatchRecordingEvent {
            target.write(immutableValues, measurementElapsedNs)
            row(key)
        }
    }

    private val flusher = object : Runnable {
        override fun run() {
            val accepted = dispatchRecordingEvent {
                val owned = recordingLifecycle.ownedWriters().map { it.second }
                owned.forEach { it.flush() }
                val writerFailure = owned.firstNotNullOfOrNull { it.ioFailure }
                val eventFailure = recordingLifecycle.eventFailure()
                handler.post {
                    if (recordingLifecycle.phase != RecordingPhase.RECORDING) return@post
                    val failure = writerFailure ?: eventFailure
                    if (failure != null) {
                        android.util.Log.e(
                            "RecordingService",
                            "Stopping recording after a CSV/event failure",
                            failure,
                        )
                        Toast.makeText(
                            this@RecordingService,
                            "Recording stopped: storage write failed (${failure.message ?: failure.javaClass.simpleName}).",
                            Toast.LENGTH_LONG,
                        ).show()
                        stopRecording { stopSelf() }
                    } else {
                        updateNotification()
                        handler.postDelayed(this, 1000)
                    }
                }
            }
            if (!accepted) return
        }
    }

    /** Runs on the background poll thread: system values + root channels. */
    private var tick = 0
    private val poller = object : Runnable {
        override fun run() {
            if (!recordingLifecycle.beginProducer()) return
            try {
                pollPolledSensors()
                if (tick++ % 2 == 0) pollRootChannels()
            } finally {
                recordingLifecycle.endProducer()
            }
            pollHandler?.postDelayed(this, 1000)
        }
    }

    override fun onCreate() {
        super.onCreate()
        sensorManager = getSystemService(SENSOR_SERVICE) as SensorManager
        locationManager = getSystemService(LOCATION_SERVICE) as LocationManager
    }

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        when (intent?.action) {
            ACTION_STOP -> {
                stopRecording { stopSelf(startId) }
                return START_NOT_STICKY
            }
            ACTION_ANNOTATE -> {
                if (dir != null) annotate(intent.getStringExtra(EXTRA_TAG), intent.getDoubleExtra(EXTRA_PRESS_MS, 0.0))
                else stopSelf(startId)
            }
            ACTION_RESET_ORIENTATION -> {
                if (dir != null) resetOrientation() else stopSelf(startId)
            }
            ACTION_START -> {
                // The service, not the Activity, owns the recording state.
                // Promote immediately before doing any sensor/file setup.
                if (dir == null) {
                    val wantsLocation = SensorCatalog.LOCATION in SelectionStore.selected(this)
                    try {
                        startInForeground(wantsLocation)
                        if (!startRecording()) {
                            stopRecording { stopSelf(startId) }
                            return START_NOT_STICKY
                        }
                    } catch (error: Exception) {
                        android.util.Log.e("RecordingService", "Could not start recording", error)
                        stopRecording(startFailure = error) { stopSelf(startId) }
                        return START_NOT_STICKY
                    }
                }
            }
            else -> {
                stopSelf(startId)
                return START_NOT_STICKY
            }
        }
        return START_NOT_STICKY
    }

    private fun startRecording(): Boolean {
        if (!recordingLifecycle.beginStart()) return false
        eventFailureStopPosted.set(false)
        pollDefKeys = emptyList()
        rootDefKeys = emptyList()
        rootChecked = false
        annotationWriter = null
        val selectedKeys = SelectionStore.selected(this)
        val available = SensorCatalog.available(this).toSet()
        val compassNeedsMagDriver = "compass" in selectedKeys && "magnetometer" !in selectedKeys
        val selected = SensorCatalog.ALL.filter { it.key in selectedKeys && it in available }.toMutableList()
        // The original automatically adds a magnetometer driver when Compass is
        // selected by itself; the driver also produces Magnetometer.csv.
        if (compassNeedsMagDriver) {
            SensorCatalog.byKey("magnetometer")?.let { driver ->
                if (driver in available && selected.none { it.key == driver.key }) selected.add(driver)
            }
        }
        selected.sortBy { SensorCatalog.ALL.indexOf(it) }
        val companionOf = selected.flatMap { parent ->
            SensorCatalog.COMPANIONS[parent.key].orEmpty().map { it to parent.key }
        }.filter { (def, _) -> sensorManager.getDefaultSensor(def.sensorType!!) != null }.toMap()
        selected.addAll(companionOf.keys)
        if (selected.isEmpty()) return false
        defs.clear()
        sampleRatesUs.clear()
        samplePeriodsNs.clear()
        lastSampleElapsedNs.clear()

        // Original recordings live directly under the app-private files/ directory
        // and use a UTC timestamp as the folder name. If a second collides, wait
        // for the next UTC stamp rather than truncating the previous CSV files.
        fun utcRecordingStamp(): String = SimpleDateFormat("yyyy-MM-dd_HH-mm-ss", Locale.US)
            .apply { timeZone = TimeZone.getTimeZone("UTC") }
            .format(Date())
        val root = filesDir
        var stamp = utcRecordingStamp()
        var recordingDir = File(root, stamp)
        while (recordingDir.exists()) {
            Thread.sleep(50L)
            stamp = utcRecordingStamp()
            recordingDir = File(root, stamp)
        }
        if (!recordingDir.mkdirs()) throw java.io.IOException("Could not create recording folder: $recordingDir")
        dir = recordingDir
        // Calibrate Android's monotonic measurement clock against UTC at start.
        // SensorEvent.timestamp and Location.elapsedRealtimeNanos share this time base.
        val elapsedBefore = SystemClock.elapsedRealtimeNanos()
        startedAt = System.currentTimeMillis()
        val elapsedAfter = SystemClock.elapsedRealtimeNanos()
        startedElapsedNs = elapsedBefore + (elapsedAfter - elapsedBefore) / 2L
        epochOffsetNs = RecordingWriter.epochNanos(startedAt) - startedElapsedNs
        RecordingState.startedAt = startedAt
        RecordingState.folderName = stamp
        RecordingState.rootDenied = false
        RecordingState.outputError = null
        RecordingState.sourceWarnings.clear()
        RecordingState.rows.clear()
        valueTransforms.reset()

        // Normalize source descriptors and effective rates before opening files.
        // Metadata.csv is the first persisted session snapshot and must exist even
        // when process death happens before source registration or the first row.
        for (def in selected) {
            when {
                def.sensorType != null -> {
                    defs[def.key] = def
                    val configuredRate = if (compassNeedsMagDriver && def.key == "magnetometer") {
                        SelectionStore.rate(this, "compass")
                    } else if (def in companionOf) {
                        SelectionStore.rate(this, companionOf.getValue(def))
                    } else SelectionStore.rate(this, def.key)
                    sampleRatesUs[def.key] = configuredRate
                    // Original JS throttle releases samples 5% before the configured period.
                    samplePeriodsNs[def.key] = SelectionStore.periodUs(configuredRate) * 950L
                }
                def.isLocation -> {
                    locationDef = def
                    val configuredRate = SelectionStore.rate(this, def.key)
                    sampleRatesUs[def.key] = configuredRate
                    samplePeriodsNs[def.key] = SelectionStore.periodUs(configuredRate) * 950L
                }
                def.isRoot -> rootDefKeys = rootDefKeys + def.key
                def.isPolled -> pollDefKeys = pollDefKeys + def.key
            }
        }
        writeMetadata(dir!!, selected)

        // Open one writer per selected source after the initial metadata snapshot.
        for (def in selected) {
            registerWriter(
                def.key,
                RecordingWriter.create(dir!!, def.csvName, def.columns, startedElapsedNs, epochOffsetNs),
            )
        }

        // Annotation.csv is present in every original recording, even when empty.
        // It is a timestamped event stream, separate from recording-level tags.
        annotationWriter = registerWriter(
            ANNOTATION,
            RecordingWriter.create(
                dir!!, "Annotation.csv", listOf("text", "millisecond_press_duration"),
                startedElapsedNs, epochOffsetNs,
                headerWithFirstRow = true,
            ),
        )

        // Initial Metadata.csv was already persisted after descriptor/rate
        // normalization and before opening the source writers.

        // Register each physical sensor once. Derived streams (such as Compass)
        // share the magnetic-field event source but keep independent sample periods.
        val hardwareGroups = defs.values.groupBy { it.sensorType!! }
        for ((sensorType, targets) in hardwareGroups) {
            val sensor = sensorManager.getDefaultSensor(sensorType)
            val fastestTarget = targets.minByOrNull { samplePeriodsNs[it.key] ?: Long.MAX_VALUE }
            val registrationRate = fastestTarget?.let { sampleRatesUs[it.key] }
                ?: SensorCatalog.RATE_FASTEST
            val registration = SensorListenerRegistration.register(sensorAvailable = sensor != null) {
                sensor != null && sensorManager.registerListener(this, sensor, registrationRate)
            }
            if (registration is SensorListenerRegistrationResult.Rejected) {
                val reason = when {
                    !registration.sensorAvailable -> "Required Android sensor hardware is unavailable"
                    registration.permissionFailure != null ->
                        "Android denied sensor listener registration: ${registration.permissionFailure.message ?: "permission error"}"
                    else -> "Android rejected sensor listener registration"
                }
                targets.forEach { target ->
                    rejectWriter(target.key, reason)
                    defs.remove(target.key)
                    sampleRatesUs.remove(target.key)
                    samplePeriodsNs.remove(target.key)
                }
            }
        }

        // Location provider registration can partially succeed (for example GPS
        // registers, then Network throws after permission revocation). Keep the
        // rollback ordering in a JVM-testable seam.
        val locDef = locationDef
        if (locDef != null) {
            val locationResult = LocationProviderRegistration.register(
                registerGps = {
                    locationManager.getProvider(LocationManager.GPS_PROVIDER)?.let {
                        locationManager.requestLocationUpdates(it.name, 0, 0f, this)
                    }
                },
                registerNetwork = {
                    locationManager.getProvider(LocationManager.NETWORK_PROVIDER)?.let {
                        locationManager.requestLocationUpdates(it.name, 0, 0f, this)
                    }
                },
                rollback = { locationManager.removeUpdates(this) },
            )
            if (locationResult is LocationProviderRegistrationResult.Rejected) {
                val rollbackDetail = locationResult.rollbackFailure?.let {
                    "; provider rollback also failed: ${it.javaClass.simpleName}: ${it.message ?: "cleanup failure"}"
                }.orEmpty()
                rejectWriter(
                    locDef.key,
                    "Location permission was unavailable or revoked during provider registration$rollbackDetail",
                )
                locationDef = null
                sampleRatesUs.remove(locDef.key)
                samplePeriodsNs.remove(locDef.key)
                lastSampleElapsedNs.remove(locDef.key)
            }
        }

        wakeLock = (getSystemService(POWER_SERVICE) as PowerManager)
            .newWakeLock(PowerManager.PARTIAL_WAKE_LOCK, "sensorlogger:recording")
            .apply { acquire(6 * 60 * 60 * 1000L) }

        if (pollDefKeys.isNotEmpty() || rootDefKeys.isNotEmpty()) {
            pollThread = HandlerThread("recording-poller").apply { start() }
            pollHandler = Handler(pollThread!!.looper).apply { post(poller) }
        }

        // Publish the active state only after the foreground service and
        // all selected writers/listeners have been initialized successfully.
        recordingLifecycle.markRecording()
        RecordingState.running = true
        updateNotification()
        handler.postDelayed(flusher, 1000)
        return true
    }

    /** Timestamped annotation event; recording-level tags live in the catalogue. */
    private fun resetOrientation() {
        valueTransforms.resetOrientation()
    }

    private fun annotate(tag: String?, pressMs: Double = 0.0) {
        val text = tag?.trim().orEmpty()
        if (text.isEmpty()) return
        val target = annotationWriter ?: return
        val values = listOf(text.replace('\n', ' ').replace('\r', ' '), if (pressMs > 0) pressMs.toString() else "0")
        val timestamp = SystemClock.elapsedRealtimeNanos()
        dispatchRecordingEvent { target.writeRow(values, timestamp) }
    }

    private fun startInForeground(wantsLocation: Boolean) {
        val nm = getSystemService(NOTIFICATION_SERVICE) as NotificationManager
        if (Build.VERSION.SDK_INT >= 26) {
            nm.createNotificationChannel(
                NotificationChannel(
                    CHANNEL_ID,
                    getString(R.string.notif_title),
                    NotificationManager.IMPORTANCE_LOW,
                )
            )
        }
        val notif = buildNotification()
        val type = when {
            Build.VERSION.SDK_INT >= Build.VERSION_CODES.UPSIDE_DOWN_CAKE -> {
                ServiceInfo.FOREGROUND_SERVICE_TYPE_SPECIAL_USE or
                    (if (wantsLocation) ServiceInfo.FOREGROUND_SERVICE_TYPE_LOCATION else 0)
            }
            Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q -> {
                if (wantsLocation) ServiceInfo.FOREGROUND_SERVICE_TYPE_LOCATION
                else ServiceInfo.FOREGROUND_SERVICE_TYPE_DATA_SYNC
            }
            else -> 0
        }
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q && type != 0) {
            ServiceCompat.startForeground(this, NOTIF_ID, notif, type)
        } else {
            startForeground(NOTIF_ID, notif)
        }
    }

    private fun buildNotification(): Notification {
        val open = PendingIntent.getActivity(
            this, 0, Intent(this, MainActivity::class.java),
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        )
        val stop = PendingIntent.getService(
            this, 1,
            Intent(this, RecordingService::class.java).setAction(ACTION_STOP),
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        )
        return NotificationCompat.Builder(this, CHANNEL_ID)
            .setSmallIcon(R.drawable.ic_tab_logger)
            .setContentTitle(getString(R.string.notif_title))
            .setContentText(if (startedAt > 0L) notifText() else getString(R.string.notif_preparing))
            .setContentIntent(open)
            .setOngoing(true)
            .setOnlyAlertOnce(true)
            .setUsesChronometer(startedAt > 0L)
            .setWhen(if (startedAt > 0L) startedAt else System.currentTimeMillis())
            .addAction(0, getString(R.string.action_stop), stop)
            .build()
    }

    private fun notifText(): String =
        getString(R.string.notif_text, writers.size - 1, rowTotal, durationText())

    private fun durationText(): String {
        val s = (System.currentTimeMillis() - startedAt) / 1000
        return String.format(Locale.US, "%02d:%02d:%02d", s / 3600, (s % 3600) / 60, s % 60)
    }

    private fun updateNotification() {
        val nm = getSystemService(NOTIFICATION_SERVICE) as NotificationManager
        nm.notify(NOTIF_ID, buildNotification())
    }

    private fun pollPolledSensors() {
        val now = System.currentTimeMillis()
        for (key in pollDefKeys) {
            when (key) {
                SensorCatalog.BATTERY -> {
                    val intent = registerReceiver(null, IntentFilter(Intent.ACTION_BATTERY_CHANGED))
                    val level = intent?.getIntExtra(BatteryManager.EXTRA_LEVEL, -1) ?: -1
                    val scale = intent?.getIntExtra(BatteryManager.EXTRA_SCALE, -1) ?: -1
                    if (level >= 0 && scale > 0) {
                        val status = intent?.getIntExtra(BatteryManager.EXTRA_STATUS, -1) ?: -1
                        val state = when (status) {
                            BatteryManager.BATTERY_STATUS_CHARGING -> "charging"
                            BatteryManager.BATTERY_STATUS_FULL -> "full"
                            BatteryManager.BATTERY_STATUS_DISCHARGING, BatteryManager.BATTERY_STATUS_NOT_CHARGING -> "unplugged"
                            else -> "unknown"
                        }
                        val health = when (intent?.getIntExtra(BatteryManager.EXTRA_HEALTH, -1)) {
                            BatteryManager.BATTERY_HEALTH_GOOD -> "good"
                            BatteryManager.BATTERY_HEALTH_OVERHEAT -> "overheat"
                            BatteryManager.BATTERY_HEALTH_DEAD -> "dead"
                            BatteryManager.BATTERY_HEALTH_OVER_VOLTAGE -> "overVoltage"
                            BatteryManager.BATTERY_HEALTH_COLD -> "cold"
                            BatteryManager.BATTERY_HEALTH_UNSPECIFIED_FAILURE -> "failure"
                            else -> "unknown"
                        }
                        val voltageMv = intent?.getIntExtra(BatteryManager.EXTRA_VOLTAGE, 0) ?: 0
                        val bm = getSystemService(BATTERY_SERVICE) as BatteryManager
                        val currentUa = bm.getLongProperty(BatteryManager.BATTERY_PROPERTY_CURRENT_NOW)
                        val powerSave = (getSystemService(POWER_SERVICE) as android.os.PowerManager).isPowerSaveMode
                        enqueueRow(key, listOf(
                            (level.toDouble() / scale).toString(), state, powerSave.toString(),
                            String.format(java.util.Locale.US, "%.3f", voltageMv / 1000.0),
                            if (currentUa == Long.MIN_VALUE) "" else String.format(java.util.Locale.US, "%.3f", SensorValueTransforms.chargingCurrentMilliamps(currentUa)),
                            health))
                    }
                }
                SensorCatalog.BATTERY_TEMP -> {
                    val intent = registerReceiver(null, IntentFilter(Intent.ACTION_BATTERY_CHANGED))
                    val temperatureTenthsC = intent?.getIntExtra(BatteryManager.EXTRA_TEMPERATURE, Int.MIN_VALUE)
                        ?: Int.MIN_VALUE
                    if (temperatureTenthsC != Int.MIN_VALUE) {
                        enqueueValues(key, listOf(temperatureTenthsC / 10.0))
                    }
                }
                SensorCatalog.BRIGHTNESS -> {
                    try {
                        val b = Settings.System.getInt(contentResolver, Settings.System.SCREEN_BRIGHTNESS)
                        enqueueValues(key, listOf((b / 255.0).coerceIn(0.0, 1.0)))
                    } catch (_: Settings.SettingNotFoundException) {
                    } catch (_: SecurityException) {
                    }
                }
            }
        }
    }

    /**
     * Root-interface sampling: one su check at the start, then every
     * enabled channel is read via su and written to its CSV.
     */
    private fun pollRootChannels() {
        if (rootDefKeys.isEmpty()) return
        if (!rootChecked) {
            rootChecked = true
            if (Su.checkRoot(4000) != Su.ROOT_GRANTED) {
                RecordingState.rootDenied = true
                for (key in rootDefKeys) {
                    rejectWriter(key, "Root access was denied; this diagnostic source was not captured")
                    RecordingState.rows.remove(key)
                }
                rootDefKeys = emptyList()
                handler.post {
                    Toast.makeText(this, R.string.root_denied_recording, Toast.LENGTH_LONG).show()
                }
                return
            }
        }
        for (key in rootDefKeys) {
            val values = try {
                RootChannels.sample(key)
            } catch (_: Throwable) {
                null
            }
            if (values != null) {
                enqueueRow(key, values)
            }
        }
    }

    private fun row(key: String) {
        RecordingState.rows[key] = (RecordingState.rows[key] ?: 0L) + 1
    }

    private fun stopRecording(
        startFailure: Exception? = null,
        onComplete: (() -> Unit)? = null,
    ) {
        // This method is called on the service main thread. The lifecycle lock
        // closes event admission before any producer is unregistered or cancelled.
        if (onComplete != null) finalizationCallbacks += onComplete
        if (!recordingLifecycle.beginStopping()) {
            if (recordingLifecycle.phase == RecordingPhase.STOPPING) return
            try {
                removeForeground()
            } catch (error: Throwable) {
                android.util.Log.e("RecordingService", "Could not remove foreground state", error)
            }
            val callbacks = finalizationCallbacks.toList()
            finalizationCallbacks.clear()
            callbacks.forEach { callback ->
                try { callback() } catch (error: Throwable) {
                    android.util.Log.e("RecordingService", "Stop completion callback failed", error)
                }
            }
            return
        }

        RecordingState.running = false
        val failures = RecordingFailureAccumulator(startFailure)

        // Attempt every disposer independently. A failed unregister/cancel must
        // remain visible in the terminal session result without preventing the
        // remaining cleanup operations from running.
        failures.attempt { handler.removeCallbacks(flusher) }

        val pt = pollThread
        if (pt != null) {
            failures.attempt { pollHandler?.removeCallbacksAndMessages(null) }
            failures.attempt { pt.quitSafely() }
        }
        failures.attempt { sensorManager.unregisterListener(this) }
        failures.attempt { locationManager.removeUpdates(this) }
        try {
            failures.attempt {
                if (wakeLock?.isHeld == true) wakeLock?.release()
            }
        } finally {
            wakeLock = null
        }

        val directory = dir
        val ownedWriters = recordingLifecycle.ownedWriters()
        val finalizer = Thread({
            // The shared, JVM-testable barrier enforces poller exit → producer
            // quiescence → accepted-event queue drain before any writer is finalized.
            RecordingFinalizationBarrier(recordingLifecycle, pt).await()
            pollThread = null
            pollHandler = null

            recordingLifecycle.eventFailure()?.let(failures::record)

            // Close all writers independently. Rejected-source writers remain
            // in the ownership snapshot even though they are absent from writers.
            ownedWriters.forEach { (_, writer) -> failures.attempt { writer.flush() } }
            ownedWriters.forEach { (_, writer) -> failures.attempt { writer.close() } }

            if (directory != null) {
                failures.attempt { writeMetadata(directory) }
                failures.attempt { writeManifest(directory, ownedWriters) }
            }

            val writerFailure = ownedWriters.firstNotNullOfOrNull { it.second.ioFailure }
            if (writerFailure != null) failures.record(writerFailure)

            fun persistIncompleteMarker(failure: Throwable?) {
                if (failure == null || directory == null) return
                val detail = "Recording is incomplete: ${failure.javaClass.simpleName}: ${failure.message ?: "recording finalization failure"}"
                RecordingState.outputError = detail
                failures.attempt { File(directory, "RECORDING_INCOMPLETE.txt").writeText(detail + "\n") }
            }
            persistIncompleteMarker(failures.failure())

            handler.post {
                // Foreground removal is also a disposer. Include its failure in
                // the final status, then refresh the marker if it changed success.
                failures.attempt { removeForeground() }
                if (directory != null) {
                    val intendedStatus = if (failures.failure() == null) {
                        RecordingStatus.COMPLETED
                    } else {
                        RecordingStatus.INCOMPLETE
                    }
                    failures.attempt {
                        if (!RecordingsRepository.setRecordingStatus(directory, intendedStatus)) {
                            throw java.io.IOException("Could not persist terminal recording status")
                        }
                    }
                    if (failures.failure() != null) {
                        failures.attempt {
                            if (!RecordingsRepository.setRecordingStatus(directory, RecordingStatus.INCOMPLETE)) {
                                throw java.io.IOException("Could not persist incomplete recording status")
                            }
                        }
                    }
                }
                val failure = failures.failure()
                persistIncompleteMarker(failure)

                recordingLifecycle.finish(success = directory != null && failure == null)
                writers.clear()
                defs.clear()
                sampleRatesUs.clear()
                samplePeriodsNs.clear()
                lastSampleElapsedNs.clear()
                locationDef = null
                pollDefKeys = emptyList()
                rootDefKeys = emptyList()
                rootChecked = false
                annotationWriter = null
                RecordingState.startedAt = 0L
                RecordingState.folderName = null
                dir = null
                startedAt = 0L
                startedElapsedNs = 0L
                epochOffsetNs = 0L

                val callbacks = finalizationCallbacks.toList()
                finalizationCallbacks.clear()
                callbacks.forEach { callback ->
                    try {
                        callback()
                    } catch (error: Exception) {
                        android.util.Log.e("RecordingService", "Stop completion callback failed", error)
                    }
                }
            }
        }, "sensorlogger-recording-finalizer").apply {
            isDaemon = true
            start()
        }
    }

    private fun removeForeground() {
        if (Build.VERSION.SDK_INT >= 24) stopForeground(STOP_FOREGROUND_REMOVE)
        else @Suppress("DEPRECATION") stopForeground(true)
    }

    private fun writeMetadata(
        dir: File,
        metadataDefinitions: List<SensorDef> = (SensorCatalog.ALL + SensorCatalog.COMPANIONS.values.flatten())
            .filter { it.key in writers.keys },
    ) {
        val sensorDefs = metadataDefinitions
        val appVersion = try {
            packageManager.getPackageInfo(packageName, 0).versionName ?: "3.1"
        } catch (_: Exception) {
            "3.1"
        }
        // The original receives deviceId from its caller; its origin is not yet traced.
        // Keep this local-only rebuild field blank rather than exporting Android_ID by guess.
        val snapshot = MetadataV3Snapshot(
            deviceName = Build.MODEL.replace(',', '-'),
            recordingEpochTime = startedAt.toString(),
            recordingTime = dir.name,
            recordingTimezone = TimeZone.getDefault().id,
            appVersion = appVersion,
            deviceId = "",
            sensors = MetadataSensorOrder.arrange(sensorDefs.map { it.title to sampleFrequencyMs(it) })
                .joinToString("|") { it.first },
            sampleRateMs = MetadataSensorOrder.arrange(sensorDefs.map { it.title to sampleFrequencyMs(it) })
                .joinToString("|") { it.second },
            standardisation = SelectionStore.flag(this, "standardise", false).toString(),
            platformVersion = Build.VERSION.SDK_INT.toString(),
        )

        // Match the original byte layout: header + one data row, no final newline.
        AtomicFileReplacement.write(File(dir, "Metadata.csv"), MetadataV3Codec.encode(snapshot))

        // Catalogue-only fields are kept separate from the original recording metadata.
        val durationSeconds = (System.currentTimeMillis() - startedAt) / 1000
        try {
            val localFile = File(dir, ".sensorlogger-local.json")
            val localInfo = try {
                if (localFile.isFile) JSONObject(localFile.readText(Charsets.UTF_8)) else JSONObject()
            } catch (_: Exception) {
                JSONObject()
            }
            if (!localInfo.has("name")) localInfo.put("name", dir.name)
            localInfo.put("durationSec", durationSeconds)
            localInfo.put("sensorCount", sensorDefs.size)
            localInfo.put("recordingStatus", RecordingStatus.RECORDING.storedValue)
            if (!localInfo.has("tags")) localInfo.put("tags", JSONArray())
            val warningRecords = JSONArray()
            RecordingState.sourceWarnings.toSortedMap().forEach { (source, reason) ->
                warningRecords.put(JSONObject().put("source", source).put("reason", reason))
            }
            localInfo.put("sourceWarnings", warningRecords)
            localFile.writeText(localInfo.toString(), Charsets.UTF_8)
        } catch (error: Exception) {
            android.util.Log.w("RecordingService", "Could not update local recording index", error)
        }
    }

    private fun sampleFrequencyMs(def: SensorDef): String {
        val periodUs = when {
            def.isPolled -> 1_000_000L
            def.isRoot -> 2_000_000L
            def.key == "network" -> 2_000_000L
            def.key == "wifi" -> 40_000_000L
            else -> SelectionStore.periodUs(sampleRatesUs[def.key] ?: SelectionStore.rate(this, def.key))
        }
        val milliseconds = periodUs / 1000.0
        return if (milliseconds == milliseconds.toLong().toDouble()) {
            milliseconds.toLong().toString()
        } else {
            String.format(Locale.US, "%.3f", milliseconds).trimEnd('0').trimEnd('.')
        }
    }

    private fun writeManifest(dir: File, ownedWriters: List<Pair<String, RecordingWriter>>) {
        val sb = StringBuilder("file,rows,bytes\n")
        ownedWriters.map { it.second }.sortedBy { it.file.name }.forEach {
            sb.append(it.file.name).append(',').append(it.rows).append(',').append(it.bytes).append('\n')
        }
        File(dir, "Manifest.csv").writeText(sb.toString())
    }

    @Suppress("DEPRECATION")
    override fun onTimeout(startId: Int, fgsType: Int) {
        // Defensive cleanup for any legacy dataSync start on Android 15+.
        stopRecording { stopSelf(startId) }
    }

    override fun onDestroy() {
        if (dir != null || RecordingState.running) stopRecording()
        super.onDestroy()
    }

    override fun onBind(intent: Intent): IBinder? {
        return null
    }

    // ---- SensorEventListener ----

    private val valueTransforms = SensorValueTransforms()

    override fun onSensorChanged(event: SensorEvent) {
        // Copy values before leaving the Android callback: SensorEvent.values is
        // owned/reused by the framework. Accepted samples are then written FIFO.
        val eventWrites = mutableListOf<Triple<String, List<Double>, Long>>()
        val targets = defs.values.filter { it.sensorType == event.sensor.type }
        for (def in targets) {
            if (writers[def.key] == null) continue
            val periodNs = samplePeriodsNs[def.key] ?: 0L
            val previous = lastSampleElapsedNs[def.key]
            if (periodNs > 0L && previous != null && event.timestamp - previous < periodNs) continue
            lastSampleElapsedNs[def.key] = event.timestamp
            val values = when (def.key) {
                "barometer" -> valueTransforms.barometer(event.values[0].toDouble())
                "orientation" -> valueTransforms.relativeOrientation(event.values) { annotate("Orientation has been reset.") }
                "pedometer" -> valueTransforms.steps(event.values[0].toDouble())
                else -> SensorCatalog.eventValues(def, event.values).toList()
            }
            // On-change sensors replay their last reading; it only serves as the step baseline.
            if (def.key == "pedometer" && event.timestamp < startedElapsedNs) continue
            eventWrites += Triple(def.key, values, event.timestamp)
        }
        if (eventWrites.isNotEmpty()) {
            dispatchRecordingEvent {
                eventWrites.forEach { (key, values, timestamp) ->
                    writers[key]?.let { target ->
                        target.write(values, timestamp)
                        row(key)
                    }
                }
            }
        }
    }

    override fun onAccuracyChanged(sensor: Sensor?, accuracy: Int) {}

    // ---- LocationListener ----

    override fun onLocationChanged(location: Location) {
        val def = locationDef ?: return
        val writer = writers[def.key] ?: return
        val periodNs = samplePeriodsNs[def.key] ?: 0L
        val previous = lastSampleElapsedNs[def.key]
        if (periodNs > 0L && previous != null &&
            location.elapsedRealtimeNanos - previous < periodNs) return
        lastSampleElapsedNs[def.key] = location.elapsedRealtimeNanos
        val vAcc = if (Build.VERSION.SDK_INT >= 26 && location.hasVerticalAccuracy()) {
            location.verticalAccuracyMeters.toDouble()
        } else 0.0
        val hAcc = location.accuracy.toDouble()
        val sAcc = if (Build.VERSION.SDK_INT >= 26 && location.hasSpeedAccuracy()) {
            location.speedAccuracyMetersPerSecond.toDouble()
        } else 0.0
        val bAcc = if (Build.VERSION.SDK_INT >= 26 && location.hasBearingAccuracy()) {
            location.bearingAccuracyDegrees.toDouble()
        } else 0.0
        val coordinates = LocationCloaking.apply(
            location.latitude,
            location.longitude,
            SelectionStore.locationCloakingMode(this),
        )
        val msl = Build.VERSION.SDK_INT >= 34
        val values = listOf(
            if (msl && location.hasMslAltitudeAccuracy()) location.mslAltitudeAccuracyMeters.toString() else "",
            bAcc.toString(),
            sAcc.toString(),
            vAcc.toString(),
            hAcc.toString(),
            location.speed.toString(),
            if (msl && location.hasMslAltitude()) location.mslAltitudeMeters.toString() else "",
            location.bearing.toString(),
            location.altitude.toString(),
            coordinates.longitude?.toString().orEmpty(),
            coordinates.latitude?.toString().orEmpty(),
        )
        val timestamp = location.elapsedRealtimeNanos
        dispatchRecordingEvent {
            writer.writeRow(values, timestamp)
            row(def.key)
        }
    }

    @Deprecated("Deprecated in Java")
    override fun onStatusChanged(provider: String?, status: Int, extras: Bundle?) {}

    override fun onProviderEnabled(provider: String) {}

    override fun onProviderDisabled(provider: String) {}
}
