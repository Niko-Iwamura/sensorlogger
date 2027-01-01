package com.zcode.sensorlogger.ui

import android.Manifest
import android.content.Intent
import android.content.res.ColorStateList
import android.content.pm.PackageManager
import android.hardware.Sensor
import android.hardware.SensorEvent
import android.hardware.SensorEventListener
import android.hardware.SensorManager
import android.os.Build
import android.os.Bundle
import android.os.Handler
import android.os.Looper
import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import android.widget.ImageButton
import android.widget.TextView
import android.widget.Toast
import androidx.activity.result.contract.ActivityResultContracts
import androidx.core.content.ContextCompat
import androidx.fragment.app.Fragment
import androidx.recyclerview.widget.LinearLayoutManager
import androidx.recyclerview.widget.RecyclerView
import com.google.android.material.appbar.MaterialToolbar
import com.google.android.material.button.MaterialButton
import com.google.android.material.dialog.MaterialAlertDialogBuilder
import com.zcode.sensorlogger.MainActivity
import com.zcode.sensorlogger.R
import com.zcode.sensorlogger.core.RecordingService
import com.zcode.sensorlogger.core.RecordingState
import com.zcode.sensorlogger.core.SensorCatalog
import com.zcode.sensorlogger.core.SelectionStore
import java.util.Locale

/** Logger list with the original's pinned gear and Start/End Recording footer. */
class LoggerFragment : Fragment(), SensorEventListener {
    private lateinit var adapter: SensorAdapter
    private lateinit var banner: View
    private lateinit var bannerText: TextView
    private lateinit var configurationWarning: View
    private lateinit var button: MaterialButton
    private lateinit var toolbar: MaterialToolbar
    private val handler = Handler(Looper.getMainLooper())
    private var pendingStart = false
    private var serviceStartPending = false
    private var serviceStartDeadline = 0L
    private var notificationPermissionResolved = false
    private val live = HashMap<String, String>()
    private var lastLivePush = 0L

    private val locationPermission =
        registerForActivityResult(ActivityResultContracts.RequestMultiplePermissions()) { grants ->
            if (grants.values.any { it }) maybeStart()
            else {
                pendingStart = false
                dialog(R.string.problematic_permission, R.string.location_permission_needed)
            }
        }
    private val notificationPermission =
        registerForActivityResult(ActivityResultContracts.RequestPermission()) { granted ->
            // Android permits foreground services when notifications are denied;
            // it simply limits where the FGS notification is shown.
            notificationPermissionResolved = true
            maybeStart()
        }
    private val activityRecognitionPermission =
        registerForActivityResult(ActivityResultContracts.RequestPermission()) { granted ->
            if (granted) maybeStart()
            else {
                pendingStart = false
                dialog(R.string.problematic_permission, R.string.activity_recognition_needed)
            }
        }
    private val uiRefresher = object : Runnable {
        override fun run() {
            if (!isAdded || view == null) return
            if (RecordingState.running) serviceStartPending = false
            if (serviceStartPending && System.currentTimeMillis() >= serviceStartDeadline) {
                serviceStartPending = false
                Toast.makeText(requireContext(), R.string.record_start_failed, Toast.LENGTH_LONG).show()
            }
            refreshRecordingUi()
            if (RecordingState.running || serviceStartPending) handler.postDelayed(this, 500)
        }
    }

    override fun onCreateView(inflater: LayoutInflater, container: ViewGroup?, savedInstanceState: Bundle?) =
        inflater.inflate(R.layout.fragment_logger, container, false)

    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        super.onViewCreated(view, savedInstanceState)
        banner = view.findViewById(R.id.recording_banner)
        bannerText = view.findViewById(R.id.recording_banner_text)
        configurationWarning = view.findViewById(R.id.configuration_warning)
        button = view.findViewById(R.id.record_button)
        toolbar = view.findViewById(R.id.toolbar)

        adapter = SensorAdapter(
            SensorCatalog.sections(requireContext()),
            SelectionStore.selected(requireContext()),
            { key, on ->
                SelectionStore.toggle(requireContext(), key, on)
                adapter.setSelected(SelectionStore.selected(requireContext()))
                refreshConfigurationWarning()
            },
            { def -> (activity as? MainActivity)?.push(ViewSensorFragment.newInstance(def.key), "sensor") },
        )
        view.findViewById<RecyclerView>(R.id.sensor_list).apply {
            layoutManager = LinearLayoutManager(context)
            adapter = this@LoggerFragment.adapter
        }
        view.findViewById<ImageButton>(R.id.settings_button).setOnClickListener {
            (activity as? MainActivity)?.push(SettingsFragment(), "settings")
        }
        configurationWarning.setOnClickListener {
            (activity as? MainActivity)?.push(HealthCheckFragment(), "health")
        }
        button.setOnClickListener { onRecordClicked() }

        toolbar.inflateMenu(R.menu.menu_logger)
        toolbar.setOnMenuItemClickListener { item ->
            when (item.itemId) {
                R.id.action_annotate -> openAnnotationPanel()
            }
            true
        }
        refreshConfigurationWarning()
        refreshRecordingUi()
    }

    private fun refreshConfigurationWarning() {
        val selected = SelectionStore.selected(requireContext())
        val locationPermissionMissing = SensorCatalog.LOCATION in selected && !hasLocationPermission()
        configurationWarning.visibility = if (locationPermissionMissing) View.VISIBLE else View.GONE
        adapter.setWarnings(if (locationPermissionMissing) setOf(SensorCatalog.LOCATION) else emptySet())
        updateRecordButtonColor()
    }

    /** Original app uses green for a ready logger and orange when setup needs attention. */
    private fun updateRecordButtonColor() {
        val color = when {
            RecordingState.running -> R.color.accent
            configurationWarning.visibility == View.VISIBLE -> R.color.record_warning
            else -> R.color.record_green
        }
        button.backgroundTintList = ColorStateList.valueOf(
            ContextCompat.getColor(requireContext(), color)
        )
    }
    private fun openAnnotationPanel() {
        if (!RecordingState.running) {
            dialog(R.string.annotation_title, R.string.annotation_not_recording)
            return
        }
        AnnotationDialogFragment().show(childFragmentManager, "annotate")
    }
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        childFragmentManager.setFragmentResultListener(AnnotationDialogFragment.RESULT_KEY, this) { _, bundle ->
            val tag = bundle.getString(AnnotationDialogFragment.RESULT_TAG) ?: return@setFragmentResultListener
            requireContext().startService(
                Intent(requireContext(), RecordingService::class.java)
                    .setAction(RecordingService.ACTION_ANNOTATE)
                    .putExtra(RecordingService.EXTRA_TAG, tag)
                    .putExtra(RecordingService.EXTRA_PRESS_MS, bundle.getDouble(AnnotationDialogFragment.RESULT_PRESS_MS))
            )
        }
    }
    private fun onRecordClicked() {
        if (RecordingState.running && !SelectionStore.flag(requireContext(), "confirm_end", true)) {
            stopService()
            return
        }
        if (RecordingState.running) {
            MaterialAlertDialogBuilder(requireContext())
                .setTitle(R.string.end_recording_title).setMessage(R.string.end_recording_confirm)
                .setPositiveButton(R.string.record_stop) { _, _ -> stopService() }
                .setNegativeButton(R.string.continue_recording, null).show()
            return
        }
        val selected = SelectionStore.selected(requireContext())
        if (selected.isEmpty()) {
            dialog(R.string.no_sensors_enabled, R.string.no_sensors_message)
            return
        }
        notificationPermissionResolved = false
        pendingStart = true
        maybeStart()
    }
    private fun maybeStart() {
        refreshConfigurationWarning()
        if (!pendingStart || RecordingState.running || serviceStartPending) {
            pendingStart = false
            return
        }
        val selected = SelectionStore.selected(requireContext())
        if (selected.isEmpty()) {
            pendingStart = false
            dialog(R.string.no_sensors_enabled, R.string.no_sensors_message)
            return
        }
        // Re-evaluate the whole permission chain after each Android permission
        // result; combined selections must not skip the next required grant.
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q &&
            "pedometer" in selected &&
            ContextCompat.checkSelfPermission(requireContext(), Manifest.permission.ACTIVITY_RECOGNITION) !=
            PackageManager.PERMISSION_GRANTED
        ) {
            activityRecognitionPermission.launch(Manifest.permission.ACTIVITY_RECOGNITION)
            return
        }
        if (SensorCatalog.LOCATION in selected && !hasLocationPermission()) {
            locationPermission.launch(arrayOf(
                Manifest.permission.ACCESS_FINE_LOCATION, Manifest.permission.ACCESS_COARSE_LOCATION,
            ))
            return
        }
        if (Build.VERSION.SDK_INT >= 33 && !notificationPermissionResolved &&
            ContextCompat.checkSelfPermission(requireContext(), Manifest.permission.POST_NOTIFICATIONS) !=
            PackageManager.PERMISSION_GRANTED
        ) {
            notificationPermission.launch(Manifest.permission.POST_NOTIFICATIONS)
            return
        }
        if (selected.isNotEmpty()) {
            serviceStartPending = true
            serviceStartDeadline = System.currentTimeMillis() + 15_000L
            refreshRecordingUi()
            try {
                ContextCompat.startForegroundService(
                    requireContext(), Intent(requireContext(), RecordingService::class.java)
                        .setAction(RecordingService.ACTION_START)
                )
                handler.removeCallbacks(uiRefresher)
                handler.post(uiRefresher)
            } catch (error: Exception) {
                serviceStartPending = false
                refreshRecordingUi()
                Toast.makeText(requireContext(), R.string.record_start_failed, Toast.LENGTH_LONG).show()
                android.util.Log.e("LoggerFragment", "Could not start recording service", error)
            }
        }
        pendingStart = false
    }
    private fun stopService() {
        requireContext().startService(
            Intent(requireContext(), RecordingService::class.java).setAction(RecordingService.ACTION_STOP)
        )
        // RecordingService clears the shared state after flushing and closing files.
        refreshRecordingUi()
    }
    private fun refreshRecordingUi() {
        if (RecordingState.running) serviceStartPending = false
        toolbar.menu.findItem(R.id.action_annotate)?.isVisible = RecordingState.running
        button.isEnabled = !serviceStartPending
        button.keepScreenOn = RecordingState.running &&
            SelectionStore.flag(requireContext(), "keep_awake", false)
        updateRecordButtonColor()
        if (RecordingState.running) {
            banner.visibility = View.VISIBLE
            val rows = RecordingState.rows.values.sum()
            val sec = (System.currentTimeMillis() - RecordingState.startedAt) / 1000
            val duration = String.format(Locale.US, "%02d:%02d:%02d",
                sec / 3600, (sec % 3600) / 60, sec % 60)
            val baseText = getString(R.string.notif_text, RecordingState.rows.size, rows, duration) +
                "\n" + RecordingState.folderName
            val warnings = RecordingState.sourceWarnings.entries.sortedBy { it.key }
            val warningText = if (warnings.isEmpty()) "" else {
                val shown = warnings.take(4).joinToString("\n") { "${it.key}: ${it.value}" }
                val remaining = warnings.size - 4
                "\nSource warnings:\n" + shown +
                    if (remaining > 0) "\n+ $remaining more" else ""
            }
            bannerText.text = baseText + warningText
            button.setText(R.string.record_stop)
            button.setIconResource(R.drawable.ic_stop)
        } else {
            banner.visibility = View.GONE
            button.setText(if (serviceStartPending) R.string.record_starting else R.string.record_start)
            button.setIconResource(R.drawable.ic_record_dot)
        }
    }
    private fun hasLocationPermission() =
        ContextCompat.checkSelfPermission(requireContext(), Manifest.permission.ACCESS_FINE_LOCATION) ==
            PackageManager.PERMISSION_GRANTED ||
        ContextCompat.checkSelfPermission(requireContext(), Manifest.permission.ACCESS_COARSE_LOCATION) ==
            PackageManager.PERMISSION_GRANTED
    private fun dialog(titleRes: Int, msgRes: Int) = MaterialAlertDialogBuilder(requireContext())
        .setTitle(titleRes).setMessage(msgRes).setPositiveButton(android.R.string.ok, null).show()

    override fun onResume() {
        super.onResume()
        adapter.setSelected(SelectionStore.selected(requireContext()))
        refreshConfigurationWarning()
        val sm = requireContext().getSystemService(android.content.Context.SENSOR_SERVICE) as SensorManager
        SensorCatalog.available(requireContext()).forEach { def ->
            def.sensorType?.let { type -> sm.getDefaultSensor(type)?.let {
                try {
                    sm.registerListener(this, it, SensorCatalog.RATE_NORMAL)
                } catch (_: SecurityException) {
                    // Runtime-gated sensors (such as the step counter) may be unavailable.
                }
            } }
        }
        handler.post(uiRefresher)
    }
    override fun onPause() {
        super.onPause()
        val sm = requireContext().getSystemService(android.content.Context.SENSOR_SERVICE) as SensorManager
        sm.unregisterListener(this)
        handler.removeCallbacks(uiRefresher)
    }
    override fun onSensorChanged(event: SensorEvent?) {
        if (event == null || !isAdded) return
        val def = SensorCatalog.available(requireContext()).firstOrNull { it.sensorType == event.sensor.type } ?: return
        val displayValues = SensorCatalog.eventValues(def, event.values)
        live[def.key] = displayValues.joinToString(", ") { String.format(Locale.US, "%.2f", it) }
        val now = System.currentTimeMillis()
        if (now - lastLivePush > 300) {
            lastLivePush = now
            adapter.setLive(live.toMap(), SelectionStore.selected(requireContext())
                .mapNotNull { SensorCatalog.byKey(it) }.filter { it.sensorType != null }.map { it.key }.toSet())
        }
    }
    override fun onAccuracyChanged(sensor: Sensor?, accuracy: Int) {}
}
