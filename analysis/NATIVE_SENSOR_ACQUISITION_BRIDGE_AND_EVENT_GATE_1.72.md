# Native sensor acquisition bridge and JS event gate — original Sensor Logger 1.72

Date: 2026-12-15  
Reference branch: `inspect-original-apks`  
Evidence: Hermes pseudo-source `analysis/1.72-pseudo.js`; extracted Android Smali for `ReactNativeBackgroundSensorsModule` from original 1.71 and 1.72 APKs.

## Scope and confidence

This report documents the part of the acquisition path that is directly visible in the recovered JavaScript and native React Native bridge. It does **not** yet claim a complete reconstruction of the obfuscated low-level sensor manager implementation. The bridge delegates the actual registration/configuration work to obfuscated helper class `Llz7`; its full Smali method bodies are the next evidence target.

Confirmed:
- The Android module obtains and stores the system `SensorManager`.
- The JS recording bridge passes an enabled-sensor inventory, including each source's `sampleFrequencyMs`, into the native recording module.
- JS applies an additional per-source event timestamp gate before forwarding native events to the recorder.
- Compass acquisition is backed by the Android magnetometer when the configured sensor inventory contains Compass but not Magnetometer.
- Background recording uses a foreground service path, CPU wake-lock handling and a distinct default flush interval.
- The extracted `ReactNativeBackgroundSensorsModule` capture-related methods are text-identical between 1.71 and 1.72; the visible class diff is limited to generated source ID, a module-name constant and an export return-type change.

Not yet proven:
- Exact mapping from app source names to Android `Sensor.TYPE_*` constants.
- Exact `registerListener` delay mode / sampling period argument.
- SensorEvent timestamp conversion and origin.
- Native event payload field mapping for each Android sensor.
- Whether native callbacks run on a dedicated Handler/Looper or the main thread.
- Native sensor registration failure handling and unregister lifecycle details.

## 1. Native module initialization

Smali: `ReactNativeBackgroundSensorsModule.initialize()`, 1.72 lines 8670–8760.

The method:
1. Obtains the React application context.
2. Stores it in static native state.
3. Obtains the React Native `RCTDeviceEventEmitter`.
4. Calls `getSystemService("sensor")`.
5. Casts the returned service to `android.hardware.SensorManager` and stores it in static native state.
6. Instantiates additional obfuscated helper objects.

This is direct evidence that the module uses Android's platform SensorManager. It does not by itself establish the specific sensor types or registration parameters.

## 2. Recording setup: JS bridge input

Hermes pseudo-source: `startRecordingBackground` wrapper at 530634–531012; recording call site at 932744–932776.

Before calling the native bridge, the JS wrapper maps the selected sensor inventory to objects with lowercased `name` fields while retaining the other sensor properties, including `sampleFrequencyMs`.

The wrapper accepts a flush-interval configuration. Its recovered defaults include 100 ms for the background path. The native bridge receives:
- foreground-service title and description;
- enabled sensor array;
- send mode;
- flush interval in milliseconds.

The non-background route calls native `startRecording(sensors, interval)` instead (call site around 932744–932766).

### Native start methods

Smali: `ReactNativeBackgroundSensorsModule.startRecording(ReadableArray, double)`, lines 12564–12646.

Recovered operations:
1. If interval is non-negative, convert it to a long; otherwise use 20 ms.
2. Multiply by 1000 and store the result in native static state (microseconds).
3. Store the interval value.
4. Set native send-mode state to zero.
5. Pass the sensor array to `Llz7.i(ReadableArray)`.
6. Call `Llz7.k()` to start the native recording path.

Smali: `startRecordingBackground(String, String, ReadableArray, int, double)`, lines 12648 onward.

Recovered operations:
1. Acquire the CPU wake lock if a wake-lock object exists and is not already held.
2. Use the supplied non-negative interval, otherwise default to 100 ms.
3. Convert interval milliseconds to microseconds and store interval/send-mode state.
4. Pass the sensor array to `Llz7.i(ReadableArray)`.
5. Check location permissions. If the check fails, call `Llz7.k()` and return without starting the foreground service.
6. Set the static background-service running flag.
7. Construct an Intent for `com.reactlibrary.BackgroundService`, passing title and description.
8. On Android O and later, use the foreground-service start helper; on older Android, call `startService`.
9. If service startup throws, log the failure, clear the running flag and call `Llz7.k()`.

Caution: the helper names are obfuscated and their semantic roles are inferred from call position and surrounding state. In particular, `Llz7.k()` is called on the normal start path and also in two early-exit/failure paths; do not assume its exact meaning without its method body.

## 3. JS-side event gate

Hermes pseudo-source: `startRecordingBackground` wrapper, 530694–530935.

For every configured source, JS computes:

```text
thresholdNs[source] = sampleFrequencyMs[source] * 1,000,000 * 0.95
```

It maintains a last-forwarded timestamp per source name.

For a single incoming event:
1. Resolve its source name and event timestamp.
2. If the source has no configured threshold, forward it.
3. If its name is in the wrapper's exclusion list, do not forward it through this path.
4. Otherwise, forward only when:

```text
lastForwardedNs[source] + thresholdNs[source] < event.timeNs
```

5. On forwarding, update the source's last-forwarded timestamp to the incoming event timestamp.
6. Forward the event to the recorder callback.

The comparison is strict: an event exactly on the threshold boundary is not forwarded. The 0.95 multiplier means the JS gate uses 95% of the configured nominal interval, rather than a full interval.

The same gate is applied item-by-item when the native event payload is an array. The wrapper also has a special-source list that bypasses the interval comparison but still updates the last-forwarded timestamp. This means the JS layer can drop events even after Android has delivered them; the configured period is therefore not necessarily the CSV row cadence.

### Frequency updates

Hermes pseudo-source: `adjustFrequency`, 530579–530633.

When the sensor configuration changes, JS:
1. filters the new list to source names already represented in its threshold map;
2. recalculates each threshold using `sampleFrequencyMs * 1e6 * 0.95`;
3. records whether any threshold changed;
4. calls native `adjustFrequency(sensorList)` only if at least one tracked value changed.

Smali: `ReactNativeBackgroundSensorsModule.adjustFrequency(ReadableArray)`, lines 6671–6718, converts the ReadableArray to a Java List and delegates to `Llz7.e(List)`.

This proves the JS gate and native configuration are both updated, but the exact native re-registration strategy remains unproven until `Llz7.e` is inspected.

## 4. Compass uses magnetometer acquisition

Hermes pseudo-source: 530715–530725 and 530933–530968.

When Compass is present in the enabled sensor list:
- If Magnetometer is already present, the list is left as-is.
- If Magnetometer is absent, JS appends a native sensor request with name `magnetometer` and `sampleFrequencyMs: null`.
- Incoming native `magnetometer` events are cloned with the event name changed to `compass` before being passed through the Compass threshold gate.
- The array-event path performs the same name substitution.

Implications:
- Compass is not shown here as an independent Android sensor registration; it is derived from magnetometer events in this bridge path.
- The configured Compass interval controls the JS forwarding gate after the event has been renamed.
- The synthetic Magnetometer request with a null period is an implementation detail. Its native interpretation must be verified in `Llz7.i/e`; do not assume null means a particular Android sampling constant.

This bridge-level transformation is separate from the later JS `transformData` magnetic-bearing calculation documented in `EVENT_INGESTION_TRANSFORM_SENSOR_ZOO_1.72.md`.

## 5. Background service and stop behaviour

Smali: `stopRecordingBackground()`, lines 13361 onward.

Visible operations:
- Releases the CPU wake lock if held.
- Calls `Llz7.l()`.
- Clears the static background-service running flag.
- Calls `Llz7.l()` again.
- Stops the `BackgroundService`.

The repeated helper invocation is present in the extracted method. Its effect cannot be judged until the helper body is recovered; it may be idempotent, or it may expose a duplicate-stop quirk.

The ordinary `stopRecording()` route calls `Llz7.l()` once.

## 6. Module-level periodic scheduler is not sensor sampling

Smali:
- Constructor: creates a Handler bound to `Looper.getMainLooper()`.
- `setInterval(id, delayMs)`: creates a Runnable and posts it with `Handler.postDelayed`, then stores it by ID.
- `clearInterval(id)`: removes the stored Runnable from the Handler and removes the map entry.

This is a main-thread delayed-task scheduler exposed by the native module. It must not be confused with Android SensorManager's sampling period. The Runnable implementation is in a separate synthetic class and its exact repeated scheduling behaviour is not asserted here.

## 7. 1.71 vs 1.72 comparison

The extracted `ReactNativeBackgroundSensorsModule.smali` files compare identically in all capture-related methods. The observed textual differences are:
- generated R8 source-map identifier;
- 1.72 adds `MODULE_NAME = "ReactNativeBackgroundSensors"`;
- export bridge return descriptor changes from String to Object.

No change to the visible `initialize`, `startRecording`, `startRecordingBackground`, `adjustFrequency`, `setInterval`, `clearInterval` or stop method bodies was observed.

This comparison is limited to the module class. It does not establish that all obfuscated helper classes or service implementations are identical between versions.

## 8. Language-independent pseudocode (confirmed bridge layer)

```text
initialize:
    context = reactApplicationContext
    eventEmitter = context.getJSModule(RCTDeviceEventEmitter)
    sensorManager = context.getSystemService("sensor")
    initialize helper state

startRecording(sensorList, flushIntervalMs):
    interval = flushIntervalMs if flushIntervalMs >= 0 else 20
    nativeFlushIntervalUs = interval * 1000
    nativeSendMode = 0
    nativeConfigureSensors(sensorList)
    nativeStart()

startRecordingBackground(title, description, sensorList, sendMode, flushIntervalMs):
    acquire wake lock if available and not held
    interval = flushIntervalMs if flushIntervalMs >= 0 else 100
    nativeFlushIntervalUs = interval * 1000
    nativeSendMode = sendMode
    nativeConfigureSensors(sensorList)
    if location permissions are missing:
        invoke native start helper
        return
    mark background service running
    start foreground service on Android O+, otherwise start service
    if service startup fails:
        clear running flag
        invoke native start helper

onNativeEvent(event):
    if event is an array:
        process each item independently
    else:
        if Compass is configured and event.name == "magnetometer":
            event = copy(event, name = "compass")
        threshold = sampleFrequencyMs[event.name] * 1e6 * 0.95
        if source is excluded:
            drop event
        else if no previous timestamp exists
             or previousTimestamp + threshold < event.timeNs:
            previousTimestamp[event.name] = event.timeNs
            recorderCallback(event)
        else:
            drop event

adjustFrequency(updatedSensorList):
    update JS thresholds for known source names
    if any threshold changed:
        nativeAdjustFrequency(updatedSensorList)

stopRecordingBackground:
    release wake lock if held
    invoke native stop helper
    clear background-running flag
    invoke native stop helper again
    stop BackgroundService
```

The pseudocode above intentionally describes only behaviour directly visible at this bridge layer. It does not fill in Android sensor type IDs, SensorEvent conversion or native callback mechanics that have not yet been recovered.

## 9. Rebuild implications

- Model three independent rates: Android sampling request, JS/native event forwarding gate, and file flush interval.
- Keep per-source event timestamps in nanoseconds at the bridge boundary; verify their clock domain before mixing with wall-clock timestamps.
- Treat Compass as a magnetometer-backed derived source unless later native evidence contradicts this.
- Preserve the 0.95 gate only if reproducing original effective cadence is required; implement it as a tested compatibility policy rather than hiding it inside the Android adapter.
- Keep foreground-service lifetime and wake-lock lifetime explicit and idempotent in Kotlin.
- Do not copy the missing-location-permission early-exit behaviour blindly. Determine whether it is a legacy defect or an intentional guard for background recording.
- Do not mark the recording fully stopped until native sensor unregistration and writer finalization have both completed.

## 10. Exact evidence anchors

- 1.72 pseudo-source:
  - bridge setup and defaults: 530634–530714;
  - per-source threshold and event gate: 530701–530935;
  - compass magnetometer injection and event rename: 530715–530725, 530933–530968;
  - frequency adjustment: 530579–530633.
- 1.72 Smali:
  - `ReactNativeBackgroundSensorsModule.initialize`: 8670–8760;
  - `getSensors`: 8442 onward;
  - `getSensorInfo`: 8180 onward;
  - `adjustFrequency`: 6671 onward;
  - `setInterval` / `clearInterval`: 6671–6828;
  - `startRecording`: 12564–12646;
  - `startRecordingBackground`: 12648 onward;
  - `stopRecording`: 13327 onward;
  - `stopRecordingBackground`: 13361 onward.
- 1.71/1.72 comparison: extracted `ReactNativeBackgroundSensorsModule.smali` files; capture-related methods are text-identical.
