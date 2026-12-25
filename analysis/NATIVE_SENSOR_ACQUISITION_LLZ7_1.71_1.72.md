# Native Android sensor acquisition — 1.71 / 1.72

**Analysis status:** static acquisition path traced; runtime/device validation remains open.  
**Branch:** inspect-original-apks  
**Evidence run:** [Actions run 49648442444](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/49648442444)  
**Evidence artifact:** `sensorlogger-1.72-export-analysis`, artifact ID `16931404677`, generated from the native-adapter extraction pass. The artifact contains both `analysis/native-acquisition-smali/1.71/` and `analysis/native-acquisition-smali/1.72/` source sets; these paths are inside the workflow artifact, not checked-in repository directories.

This document records behaviour recovered from apktool Smali and the React Native bridge. It is static analysis, not runtime validation.

## 1. Core conclusion

The native recorder pipeline is:

React bridge → Llz7.i(configure) → Llz7.k(start) → Llz7.e(register) → SensorEventListener kz7 → Llz7.j(native throttle) → Llz7.h(queue/emission)

Stop is Llz7.l(). Shared state and source/type maps live in mz7. Fused and platform location callbacks are jz7 and iz7. Background execution is mediated by BackgroundService.

Key results:

- i(ReadableArray) stores descriptors, builds per-source thresholds and resets native timestamp/queue state. It does not register sensors.
- e(List) is the actual registration/frequency-adjustment path. It unregisters the current listener for each specific sensor, then registers it again.
- Android sampling period is (int)(sampleFrequencyMs * 1000) microseconds. The five-argument registerListener call receives a separate global max-report-latency value and a Handler from SensorPipelineThread.
- The registration boolean is ignored. Missing hardware is silently skipped; thrown exceptions are logged and the loop continues.
- Native event filtering is separate from the JavaScript gate: native threshold = trunc(sampleFrequencyMs) - 5 ms; the JS gate independently uses sampleFrequencyMs * 0.95.
- Event timestamps are converted from the elapsed-realtime clock domain to epoch-like nanoseconds using a fixed offset computed on each k().
- k() resets timestamp alignment, queue and source baselines, then marks acquisition active and registers configured sources. It has no already-running guard.
- l() unregisters location and sensor callbacks, flushes a residual local batch, removes the delayed flush task and quits the HandlerThread.
- All eight retained native helper/service classes compared identically between 1.71 and 1.72 after removing the generated .source R8 map-ID line.

## 2. Smali evidence and method anchors

The Actions artifact contains the complete selected files for both versions under:

    analysis/native-acquisition-smali/1.71/smali/
    analysis/native-acquisition-smali/1.72/smali/

| File | Method / line anchors (1.72) | Purpose |
|---|---|---|
| lz7.smali | a(I) 7–131; c() 133–270; d(Location,String) 272–879; e(List) 881–1665; f(...) 1667–1904; g(String) 1906–2173; h(...) 2175–2916; i(ReadableArray) 2918–3190; j(long,String) 3192–3407; k() 3409–3550; b() 3554–3683; l() 3685–4472 | Registration, callbacks, config, throttle, queue, start and stop |
| mz7.smali | fields 7–67; <clinit> 71–1011 | Shared state and sensor mappings |
| kz7.smali | onAccuracyChanged 10–54; onSensorChanged 56–903 | Sensor event payload |
| jz7.smali | fused callback 7–54 | Fused location dispatch |
| iz7.smali | location listener 54–116 | GPS/network location dispatch |
| BackgroundService.smali | constructor 37–69; onDestroy 111–141; onStartCommand 143–867; onTaskRemoved 869–968 | Notification and service lifecycle |
| React bridge | hasLocationPerms 4314–4365; adjustFrequency 6671–6700; onHostDestroy 9752–9851; onHostPause 9853–9942; onHostResume 9944–9985; startRecording 12564–12646; startRecordingBackground 12648–12915; stop methods 13327–13468 | Entry points and host lifecycle |

The helper classes sy5 and xa8 also occur in the sensor API cross-reference, but are separate video/display components: sy5 performs display-coordinate rotation handling; xa8 is an ExoPlayer/OpenGL surface with its own sensor listener. They are not the Llz7 recording pipeline.

## 2A. Remaining helper methods closed

The three previously open helper details are now recovered from DEX. Their normalized instruction streams and referenced symbols match between 1.71 and 1.72.

| Class / method | 1.71 code offset | 1.72 code offset | Code units |
|---|---:|---:|---:|
| ba.run() | 0x1a89c8 | 0x1a89c8 | 436 |
| mz7.<clinit>() | 0x514bdc | 0x514bdc | 457 |
| Llz7.h(name,map) | 0x514614 | 0x514614 | 260 |
| Llz7.k() | 0x51492c | 0x51492c | 61 |
| Llz7.l() | 0x5149c4 | 0x5149c4 | 211 |
| kx4.<init>(priority,interval) | 0x3d60bc | 0x3d60bc | 9 |
| kx4.<init>(interval) | 0x3d60e0 | 0x3d60e0 | 61 |
| kx4.a() build LocationRequest | 0x3d5fd8 | 0x3d5fd8 | 106 |
| kx4.b(maxUpdateAgeMs) | 0x3d616c | 0x3d616c | 23 |
| kx4.c(maxUpdateDelayMs) | 0x3d61ac | 0x3d61ac | 17 |
| kx4.d(minUpdateIntervalMs) | 0x3d61e0 | 0x3d61e0 | 23 |
| b41.Y(list) | 0x143fcc (classes2.dex) | 0x144014 (classes2.dex) | 17 |

### Delayed queue Runnable — ba.run dispatch key 12

mz7.<clinit> constructs mz7.E as new ba(12). Llz7.h schedules this shared Runnable on the SensorPipelineThread Handler after the selected queue interval and sets mz7.D=true.

The mode-12 branch in ba.run:

1. Acquires the same mz7.f monitor used by Llz7.h.
2. Sets mz7.D=false, allowing a later event to schedule another delayed flush.
3. Reads the pending WritableArray; if empty, exits.
4. Creates a fresh empty WritableArray and stores it in mz7.g.
5. Updates mz7.h using System.currentTimeMillis().
6. Emits the detached batch on the local data event, or sends it through WearConnectivity when send mode is 1.

The Runnable does not reschedule itself. Resetting D is what allows the next event to post another delayed flush. Independently, Llz7.h flushes immediately when queue age is strictly greater than the selected interval or queue size reaches 500. Stop performs its own final local flush.

### Fused LocationRequest — kx4 builder

The constructor called by Llz7.e is kx4(100, periodMs). Priority 100 is Google Play services PRIORITY_HIGH_ACCURACY. The helper then calls d(periodMs), b(10000), and a():

- d(periodMs) sets minUpdateIntervalMillis.
- b(10000) sets maxUpdateAgeMillis to 10 seconds.
- c(maxUpdateDelayMillis) is not called; its default is zero.
- The build method normalizes minUpdateInterval to no greater than interval, and maxUpdateDelay to no less than interval.
- For the app's values, the resulting request has interval=p, minUpdateInterval=p, maxUpdateDelay=p, maxUpdateAge=10,000 ms, duration=Long.MAX_VALUE, maxUpdates=Integer.MAX_VALUE, minUpdateDistance=0, waitForAccurateLocation=true, default granularity/throttle fields, and an empty/default WorkSource.
- The callback is registered with the SensorPipelineThread Looper after the old fused callback is removed.

### Sensor-list fallback — b41.Y

When Llz7.a(type) finds no wake-up sensor in getSensorList(type), it calls b41.Y(list). This helper returns list.get(0) if the list is non-empty, otherwise null. Thus selection order is: first wake-up sensor if any; otherwise first system-list entry. No call to getDefaultSensor is used.

## 3. App source names and Android sensor types

The mz7 static initializer builds a source→type map and a reverse type→default-source map.

| Android type/code | Android sensor/provider | App source | Native callback values |
|---:|---|---|---|
| 1 | TYPE_ACCELEROMETER | totalacceleration | x/y/z |
| 2 | TYPE_MAGNETIC_FIELD | magnetometer | x/y/z |
| 4 | TYPE_GYROSCOPE | gyroscope | x/y/z |
| 5 | TYPE_LIGHT | light | lux |
| 6 | TYPE_PRESSURE | barometer | pressure, relativeAltitude |
| 9 | TYPE_GRAVITY | gravity | x/y/z |
| 10 | TYPE_LINEAR_ACCELERATION | accelerometer | x/y/z |
| 11 | TYPE_ROTATION_VECTOR | orientation | yaw/pitch/roll and qw/qx/qy/qz |
| 14 | TYPE_MAGNETIC_FIELD_UNCALIBRATED | magnetometeruncalibrated | x/y/z only |
| 15 | TYPE_GAME_ROTATION_VECTOR | gameorientation | x/y/z |
| 16 | TYPE_GYROSCOPE_UNCALIBRATED | gyroscopeuncalibrated | x/y/z only |
| 19 | TYPE_STEP_COUNTER | pedometer | relative steps |
| 20 | TYPE_GEOMAGNETIC_ROTATION_VECTOR | geomagneticorientation | x/y/z |
| 21 | TYPE_HEART_RATE | heartrate | bpm |
| 35 (API 26+) | TYPE_ACCELEROMETER_UNCALIBRATED | accelerometeruncalibrated | x/y/z only |
| 36 (API 30+) | TYPE_HINGE_ANGLE | hinge | angle |
| -1 / -2 / -3 | fused / network / GPS location | location / locationnetwork / locationgps | location fields |

Mapping anchors: mz7.smali:153–596; duplicate aliases 798–826; hinge API gate 830–948.

Do not reverse the two acceleration names: type 1 is exposed as totalacceleration; type 10 (linear acceleration) is exposed as accelerometer. Uncalibrated sensor bias fields are dropped: the listener emits only the first three values. Types 15 and 20 are not converted to orientation angles/quaternions; only type 11 gets that conversion.

### Duplicate sensor aliases

mz7.A contains totalacceleration2, gyroscope2, gyroscopeuncalibrated2, plus accelerometeruncalibrated2 on API 26+. These aliases map to the same Android type as their base source. For an alias, g(name) chooses a primary sensor, then searches the type list for a different object with the same vendor and same wake-up property. The loop retains the last matching candidate. If no second sensor is found, the alias is skipped.

The primary selector a(type) scans getSensorList(type), selects the first wake-up sensor if one exists, otherwise returns b41.Y(list), which is simply list.get(0) when non-empty and null when empty. The recorder path uses getSensorList, not getDefaultSensor.

### Native sensor inventory and per-sensor hardware details

The React Native bridge exposes two sensor inventory calls:

- getSensors(Promise), module Smali 8442–8489. It iterates the LinkedHashMap key set mz7.w in insertion order, calls Llz7.g(name) for each key, and returns only names for which a physical Sensor resolves. This is the native hardware-availability filter used to avoid offering unavailable mapped sources.
- getSensorInfo(name, Promise), module Smali 8180–8308. It resolves the physical Sensor with Llz7.g(name). If unavailable, the promise resolves null. Otherwise it returns:
  - power use: Sensor.getPower() formatted as a string plus "mA";
  - resolution: Sensor.getResolution();
  - max value: Sensor.getMaximumRange();
  - max frequency (hz): integer 1,000,000 / Sensor.getMinDelay(), included only when minDelay != 0;
  - version: Sensor.getVersion() converted to string;
  - vendor: Sensor.getVendor();
  - name: Sensor.getName();
  - wake up: Sensor.isWakeUpSensor().

The maximum-frequency display is integer division based on Android minDelay in microseconds, not a measured runtime rate. It does not expose reporting mode, FIFO event count, FIFO reserved count, string type, sensor ID, direct-channel support or dynamic sensor state.

The inventory API only describes mapped sources that resolve via Llz7.g; it is not a general dump of every SensorManager sensor on the device. It also uses the helper's duplicate-sensor selection path, so aliases may resolve to alternate physical devices.

## 4. Configuration, registration and frequency adjustment

### i(ReadableArray) — configure

At lz7.smali:2918–3190:

1. Converts the RN array to an ArrayList and stores it in mz7.x.
2. Clears native threshold map mz7.y and last-timestamp map mz7.z.
3. For each descriptor, stores y[name] = trunc(sampleFrequencyMs) - 5.
4. A missing or non-Double period defaults to 0 for this pass; malformed/missing names are not validated into a useful source.
5. Replaces the pending event queue with an empty array under a monitor.

This does not call SensorManager or unregister old listeners.

### e(List) — register/re-register

At lz7.smali:881–1665, the helper gets the native location-permission state once and iterates supplied descriptors:

- -1: fused location provider.
- -2: LocationManager network provider.
- -3: LocationManager GPS provider.
- Positive code: resolve a Sensor with g(name); if absent, skip.

For ordinary sensors, the critical sequence is at lz7.smali:1514–1578: unregister the shared listener for that Sensor object; store Sensor-object→source-name mapping in mz7.C; get the SensorPipelineThread Handler; calculate samplingPeriodUs = (int)(periodMs * 1000.0); load global mz7.r; call the five-argument registerListener(listener, sensor, samplingPeriodUs, maxReportLatencyUs, handler).

The Boolean result is discarded. The exception catch logs “Sensors / Failed to register sensor listener” and continues (lz7.smali:1582–1644).

Frequency adjustment is real re-registration, not just changing a JS throttle. Bridge adjustFrequency forwards a List to Llz7.e (ReactNativeBackgroundSensorsModule.smali:6671–6700). Each supplied source is unregistered/re-registered with its new period. Location sources have their provider callbacks removed and requested again.

**Important limitation:** e(List) only processes entries present in the list. It does not unregister sensors omitted from a new configuration. i clears state maps but does not unregister any active SensorManager listener. A changed enabled-source set therefore requires reconciliation by its caller/stop lifecycle; the helper does not implement full set replacement.

### Separate timing controls

- mz7.r: global Android maximum report latency in microseconds, default 20,000 (mz7.smali:137–141).
- mz7.s: app-side event queue interval in milliseconds, default 20 (mz7.smali:145–149).
- Foreground start defaults interval to 20 ms; background start defaults to 100 ms. Both store r=intervalMs*1000 and s=intervalMs (bridge:12564–12745).
- Per-source hardware sampling period is independently set from each descriptor.

Android describes the sampling period as a hint and max report latency as the event batching window. See [SensorManager.registerListener](https://developer.android.com/reference/android/hardware/SensorManager#registerListener(android.hardware.SensorEventListener,android.hardware.Sensor,int,int,android.os.Handler)).

## 5. Native throttle and callback payload

### Native throttle

j(timestampNs, sourceName) at lz7.smali:3192–3407:

- Reads y[name], defaulting to 100 ms if absent.
- If threshold is non-negative, multiplies by 1,000,000 to nanoseconds.
- If previous timestamp is non-zero, current timestamp is not earlier, and delta is strictly less than threshold, returns true (drop).
- Otherwise stores the current timestamp and accepts.
- Negative threshold bypasses filtering and does not update the last-timestamp map.

So a 10 ms requested period gives 5 ms native threshold; 2 ms gives -3 ms and bypasses this native filter. hinge also bypasses this filter (mz7.B; callback kz7.smali:132–169). The JS event gate remains separate and uses sampleFrequencyMs * 0.95; see the native bridge and event gate report.

### SensorEventListener

kz7.onSensorChanged (kz7.smali:56–903) resolves name from mz7.C by Sensor object, falling back to reverse map mz7.v by type. Unknown sources return. Unless name is hinge, native throttle runs before payload creation.

Every event contains time, accuracy, values and name. onAccuracyChanged is a no-op (kz7.smali:10–54); accuracy is included in each event as an integer.

Special values:

- type 11 orientation: SensorManager.getQuaternionFromVector, getRotationMatrixFromVector, getOrientation; writes yaw/pitch/roll plus quaternion qw,qx,qy,qz (kz7.smali:442–610). Angular output follows Android's radians convention.
- types 15/20: generic x/y/z, not converted to yaw/pitch/roll.
- type 19 pedometer: first callback after start captures cumulative raw steps; emitted steps is current minus baseline, so first event is zero (kz7.smali:345–433).
- type 6 barometer: emits pressure and pressure-derived altitude relative to the first callback's calculated altitude, using 1013.25 hPa as reference (kz7.smali:650–761).
- type 5 light: lux; type 21 heart rate: bpm; type 36 hinge: angle.
- vector sources: only x/y/z are copied (kz7.smali:806–871).

## 6. Timestamp conversion and location

At every k(), the helper computes:

    offsetNs = (System.currentTimeMillis() - SystemClock.elapsedRealtime()) * 1_000_000
    mz7.d = offsetNs
    eventTimeNs = SensorEvent.timestamp + mz7.d

The SensorEvent timestamp shares the elapsedRealtimeNanos clock domain ([Android SensorEvent](https://developer.android.com/reference/android/hardware/SensorEvent#timestamp)). The result is epoch-like nanoseconds, but the offset has only millisecond granularity because it is constructed from millisecond APIs. It is fixed for that start, not recalculated per event.

Location uses Location.getElapsedRealtimeNanos() and the same offset (lz7.smali:272–879). Output fields: latitude, longitude, altitude, bearing, speed and horizontalAccuracy; API 26+ adds verticalAccuracy, speedAccuracy, bearingAccuracy; API 34+ adds altitudeAboveMeanSeaLevel and mslAltitudeAccuracy (null when unavailable).

Fused provider uses builder kx4 (lz7.smali:1101–1277): constructor priority=100 (PRIORITY_HIGH_ACCURACY) and interval=periodMs converted to long; d(period) sets minUpdateIntervalMillis=period; b(10000) sets maxUpdateAgeMillis=10,000 ms; a() builds the LocationRequest. The builder normalizes minUpdateInterval to no greater than interval and maxUpdateDelay to no less than interval. With the app's values, the resulting request has interval=p, minUpdateInterval=p, maxUpdateDelay=p (builder default 0 raised to the minimum interval), maxUpdateAge=10,000 ms, duration Long.MAX_VALUE, maxUpdates Integer.MAX_VALUE, minDistance 0, waitForAccurateLocation=true, default granularity/throttle settings and no WorkSource. It supplies the callback plus SensorPipelineThread Looper. GPS/network use LocationManager.isProviderEnabled, remove existing listener and call requestLocationUpdates(provider, minTimeMs, 0.0f, listener) (lz7.smali:1280–1437, helper f at 1667–1747). That overload does not explicitly pass the SensorPipelineThread Handler.

### Permission mismatch

Bridge hasLocationPerms accepts fine OR coarse permission (ReactNativeBackgroundSensorsModule.smali:4314–4365). Native Llz7.c() returns:

- 1: fine + background location;
- 2: fine only;
- 0: no fine permission (coarse is ignored).

The provider registration pass skips all location sources when native state is 0. Therefore coarse-only permission can pass the bridge's background-service gate while native location acquisition is skipped. Non-location sensors can still register. States 1 and 2 are both accepted by e(List).

## 7. Event queue and lifecycle

### Native queue

h(name,map) is the common entry from sensor and location callbacks (lz7.smali:2175–2916). In local mode (mz7.c==0):

- missing React emitter → drop;
- s<=0 → emit immediately on data;
- otherwise append to shared queue under a monitor;
- flush when wall-clock age since mz7.h is strictly greater than s, or queue size reaches 500;
- otherwise schedule mz7.E on the Handler after s ms when no flush is already pending;
- a flush replaces the array, updates h, emits a data batch.

The delayed Runnable is ba, instantiated as mz7.E = new ba(12) in mz7.<clinit>. Its generic run() dispatch key 12 is the queue-flush branch. It acquires mz7.f, resets the scheduled flag mz7.D=false, snapshots the pending array, replaces it with a new empty array, updates mz7.h to currentTimeMillis, then emits the batch through the local data event or the WearConnectivity path. It does not reschedule itself; the next event can schedule it again because D was reset. Llz7.h schedules this shared Runnable once when D is false and sets D=true. Immediate event-driven flush still occurs when queue age is strictly greater than the selected interval or size reaches 500. The selected interval is s when s>0; when s<=0 it falls back to 20 ms if maxReportLatencyUs r<=20,000, otherwise 100 ms. Stop-time flush is visible in l: local mode emits residual events; non-local mode clears them. Send mode 1 is the WearConnectivity branch and outside the local-only rebuild scope.

### Start k()

At lz7.smali:3409–3550: return if context absent; compute wall/elapsed offset; clear pedometer baseline and accepted-timestamp map; reset batch clock and queue; clear scheduled flag; set active flag; clear barometer baseline; call e(configuredDescriptors). No already-running guard exists.

### Handler thread b()

At lz7.smali:3554–3683: synchronized lazy HandlerThread named SensorPipelineThread; reuses if alive, otherwise creates/starts thread and stores a Handler for its Looper. SensorManager registration uses that Handler. Fused location uses that Looper.

### Stop l()

At lz7.smali:3685–4472: set active false; remove fused callback; remove GPS/network listener updates; globally unregister the shared SensorEventListener; flush final local queue or discard non-local queue; clear the queue; remove delayed Runnable; call quitSafely(); null thread/Handler references. It does not clear configured descriptors, object→name map, throttle config, listener instance or interval fields. There is no single re-entrancy guard.

### React host lifecycle

- onHostPause: if acquisition active and BackgroundService.b false, sets didPause=true and calls l() (bridge:9853–9942).
- onHostResume: calls k() when didPause true (bridge:9944–9985). It does not clear didPause itself; setDidPause(boolean) simply assigns it (bridge:12157–12165).
- onHostDestroy: calls l() unconditionally (bridge:9752–9851).

### Wake-lock modes

The ReactNativeBackgroundSensorsModule constructor creates two independent PowerManager wake locks when the device reports the levels supported (module Smali 8840–8915):

- level 0x20, tag sl:screenlock → PROXIMITY_SCREEN_OFF_WAKE_LOCK, stored as proximityWakeLock;
- level 0x01, tag sl:cpulock → PARTIAL_WAKE_LOCK, stored as cpuWakeLock.

setProximityLock(boolean), Smali 12259–12287, operates only proximityWakeLock: true acquires it only when not already held; false releases it only when held. Background recording start/stop operates cpuWakeLock separately. The two controls have different meanings and must remain distinct in the native UI/platform adapter contract.

### BackgroundService

Background bridge flow: acquire module CPU wake lock if available and not held; set global interval/send mode; call i; check location permission; on missing permission call k and return without service; otherwise mark service flag true and start foreground service on API 26+ or startService on earlier Android. The successful bridge path does not call k; BackgroundService.onStartCommand does after attempting foreground promotion.

The service creates the Recording notification channel on API 26+, uses title/description extras with defaults Recording / Sensors are being recorded, and calls startForeground with location type 0x08 or location+microphone 0x88 when RECORD_AUDIO is granted. If microphone promotion throws SecurityException, it retries location-only. If promotion still fails it logs, but the method still reaches Llz7.k(). Null Intent returns START_NOT_STICKY (2) before k. onDestroy calls l; onTaskRemoved clears service flag, calls l, stops service and kills process.

Normal stopRecordingBackground releases the wake lock, calls l, clears the service flag, calls l again and stops service; onDestroy calls l again. The helper is therefore called multiple times along this path.

**Potential wake-lock leak path:** the bridge acquires the CPU wake lock before its permission check. Neither the missing-permission early return nor service-start exception path releases it; normal explicit background stop does. Treat this as a runtime fixture and likely defect, not desired behaviour to copy blindly.

## 8. Reconstructed pseudocode and state transitions

The following pseudocode abstracts the observed Smali control flow. It intentionally retains quirks such as ignored registration return values and partial-list adjustment; it is not proposed rebuild code.

### Configure descriptors — Llz7.i

    configure(descriptorArray):
        descriptors = toArrayList(descriptorArray)
        configuredSources = descriptors
        nativeThresholds.clear()
        lastAcceptedTimestamp.clear()

        for descriptor in descriptors:
            name = stringOrNull(descriptor.name)
            periodMs = doubleOrZero(descriptor.sampleFrequencyMs)
            if name != null:
                nativeThresholds[name] = trunc(periodMs) - 5

        synchronized(queueLock):
            pendingEvents = []

This is state preparation only. No listener registration or old-listener cleanup occurs here.

### Register or adjust listed sources — Llz7.e

    registerListedSources(descriptors):
        locationPermissionState = hasFineLocationPermission()

        for descriptor in descriptors:
            name = descriptor.name
            periodMs = descriptor.sampleFrequencyMs
            nativeThresholds[name] = trunc(periodMs) - 5

            sourceCode = sourceTypeMap[name]
            if sourceCode == FUSED_LOCATION:
                if locationPermissionState != 0:
                    replaceFusedLocationCallback(periodMs)
                continue

            if sourceCode == NETWORK_LOCATION or GPS_LOCATION:
                if locationPermissionState != 0:
                    replaceLocationManagerListener(sourceCode, periodMs)
                continue

            sensor = resolveSensor(name)
            if sensor == null:
                continue

            try:
                sensorManager.unregisterListener(sharedListener, sensor)
                sensorToName[sensor] = name
                handler = getOrCreateSensorPipelineThreadHandler()
                requestedUs = int(periodMs * 1000)
                sensorManager.registerListener(
                    sharedListener, sensor, requestedUs,
                    globalMaxReportLatencyUs, handler
                )
                // Return Boolean is ignored.
            catch error:
                logRegistrationFailure(name, error)
                continue

This method iterates only the supplied descriptors. It does not diff the old configured set against the new one.

### Start — Llz7.k

    start():
        if applicationContext == null:
            return

        wallToElapsedOffsetNs =
            (currentTimeMillis() - elapsedRealtimeMillis()) * 1_000_000

        stepBaseline = unset
        barometerAltitudeBaseline = unset
        lastAcceptedTimestamp.clear()

        synchronized(queueLock):
            batchStartWallTime = currentTimeMillis()
            pendingEvents = []
            flushScheduled = false

        acquisitionActive = true
        registerListedSources(configuredSources)

There is no already-active guard. A repeated start resets timestamp/baseline/queue state and attempts registration again.

### Sensor callback — kz7.onSensorChanged

    onSensorChanged(sensorEvent):
        name = sensorToName[sensorEvent.sensor]
             or defaultNameForType[sensorEvent.sensor.type]
        if name == null:
            return

        eventTimeNs = sensorEvent.timestamp + wallToElapsedOffsetNs

        if name != "hinge":
            thresholdNs = nativeThresholds.getOrDefault(name, 100) * 1_000_000
            previous = lastAcceptedTimestamp[name]
            if thresholdNs >= 0 and previous != 0
                    and eventTimeNs >= previous
                    and eventTimeNs - previous < thresholdNs:
                return
            if thresholdNs >= 0:
                lastAcceptedTimestamp[name] = eventTimeNs

        event = buildSourceSpecificPayload(sensorEvent, name, eventTimeNs)
        enqueueOrEmit(event)

Payload construction is source-specific: orientation uses Android rotation-vector conversion, pedometer and barometer use per-start baselines, other mapped vector sensors copy x/y/z, and accuracy is carried in the event.

### Stop — Llz7.l

    stop():
        acquisitionActive = false
        removeFusedLocationCallback()
        removeGpsAndNetworkLocationListeners()
        sensorManager.unregisterListener(sharedListener)

        if localSendMode:
            emit(pendingEvents) if pendingEvents is not empty
        pendingEvents = []

        handler.removeCallbacks(delayedFlushRunnable)
        flushScheduled = false
        handlerThread.quitSafely()
        handler = null
        handlerThread = null

Configured descriptors, source maps, listener instance and interval values are retained. The implementation has no single re-entrancy guard, so callers may reach stop more than once.

### Observable state transitions

| Trigger | Acquisition active flag | Registration/queue effect |
|---|---:|---|
| Configure (i) | unchanged | Replace descriptors, native thresholds, last-timestamp map and pending queue; no unregister/register |
| Start (k) | true | Reset baselines and queue, recompute clock offset, register every configured descriptor |
| Frequency update (e) | unchanged | Re-register only descriptors supplied to the adjustment call |
| Host pause while not background service | false after l | Remove providers/listeners and flush local residual queue |
| Host resume when didPause is set | true after k | Recompute offset/baselines and re-register configured descriptors |
| Explicit stop / service destroy / task removal | false after l | Unregister and shutdown; repeated calls can occur |

## 9. Kotlin parity requirements

- Keep per-source sampling period, Android max report latency, native per-source filtering, app-side queue timing and JS-equivalent event filtering as separate variables.
- Preserve the exact source-name/type map and payload fields, especially the counterintuitive acceleration names.
- Preserve clock-domain correctness; use monotonic elapsed realtime for intervals and explicit wall-clock conversion only where exported timestamps require it.
- Reconcile removed source registrations explicitly. Original e(List) only touches supplied entries and i does not unregister.
- Model absent hardware, unsupported API type, false registerListener result, permission denial and thrown registration exceptions as explicit outcomes.
- Preserve duplicate-sensor alias selection, step/altitude baselines and stop-time residual batch handling.
- Make stop safe under callback races and repeated calls, even though the original has no single re-entrancy guard.
- Deliberately decide whether to correct the coarse/fine permission mismatch and early-return wake-lock path.

## 10. Runtime fixtures still open

Static analysis is not enough to assert actual platform delivery. Test original and rebuild on devices with: sensors missing/present, multiple same-type/vendor/wakeup sensors, sampling periods 0/2/5/10 ms and fractional values, mid-recording frequency changes, 0/20/100 ms global batch intervals, queue around 500 events, wall clock changes, sleep/resume, repeated start/stop, orientation/uncalibrated/step/barometer payloads, fine-only/fine+background/coarse-only/neither location permissions, disabled GPS/network providers, foreground promotion failure, Home/background/task removal, event during stop, and wake-lock early returns. Capture APK/hash, Android build, permissions, descriptor settings, event timestamps, emitted rows and output hashes.

## 11. Explicit remaining static-analysis limits

- The core static acquisition helper paths, including ba.run dispatch key 12, kx4 LocationRequest construction and b41.Y fallback selection, are now recovered.
- The original ignores a false registerListener return; actual hardware delivery, provider throttling/batching and FGS policy outcomes require runtime tests.

## Android API references

- [SensorManager.registerListener with maxReportLatencyUs and Handler](https://developer.android.com/reference/android/hardware/SensorManager#registerListener(android.hardware.SensorEventListener,android.hardware.Sensor,int,int,android.os.Handler))
- [SensorEvent.timestamp](https://developer.android.com/reference/android/hardware/SensorEvent#timestamp)
- [SystemClock.elapsedRealtimeNanos](https://developer.android.com/reference/android/os/SystemClock#elapsedRealtimeNanos())
- [Android Sensor types](https://developer.android.com/reference/android/hardware/Sensor)
