# Sensor Settings values vs active acquisition reconfiguration — Android 1.72

**Target:** original Android Sensor Logger 1.72.  
**Status:** Settings store action and UI call sites are traced; no direct Settings-setter-to-active-native-reconfiguration edge is present in the recovered HBC reference census. Two other dynamic `adjustFrequency` call paths exist but their upstream triggering state/event is not fully resolved.  
**Runtime:** no original-device result is claimed.

## 1. Key distinction

The 1.72 source contains a working live acquisition reconfiguration mechanism, but this must not be misrepresented as proof that the ordinary Settings frequency selector drives it.

### 1.1 The ordinary Settings action

`SamplingFrequencyView` obtains current values using `getSensorSpeed` and passes updated values to the store action `setSensorSpeed`. The control handles the inertial group, Barometer, Location, Camera and Bluetooth. The Microphone quality selector also uses the same generic setter with the Microphone key.

The recovered store action implementation is named `setSensorSpeed` and iterates the supplied sensor keys. It has no reference to the recording manager, native bridge `adjustFrequency`, Android SensorManager, Location provider registration, BLE scan restart, or recorder replacement.

Settings caller references include:
- the `SamplingFrequencyView` grouped inertial set and individual Barometer/Location/Camera/Bluetooth rows;
- the Microphone quality setting;
- the local store action definition itself.

Source: [LOCAL_SETTINGS_CONTROL_TRACE_1.72.md — setSensorSpeed](LOCAL_SETTINGS_CONTROL_TRACE_1.72.md#L6870-L6970), [SamplingFrequencyView](LOCAL_SETTINGS_CONTROL_TRACE_1.72.md#L1176428-L1176525), and [Settings side-effect/caller census](LOCAL_SETTINGS_SIDE_EFFECT_TRACE_1.72.md#L14480-L14550).

### 1.2 What happens to the setting values

Recording startup calls `getSensorSpeed` while building the enabled-source descriptor inventory. For an ordinary sensor the captured descriptor contains `{name, sampleFrequencyMs}`; Microphone is special and stores its quality option. The Logger row also receives `samplingFrequency` as a display prop; the row uses it to render a textual rate label.

Thus, the static source establishes the Setting value as:
- local persisted/configuration state;
- an input to the next recording-start descriptor build;
- a display value on the live Logger row.

The row's `samplingFrequency` prop is not itself a native subscription API call.

Sources: [recording-start descriptor inventory](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L1441470-L1441510), [Logger sensor item render path](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L1450898-L1450950), and [ItemInternal samplingFrequency display](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L1453659-L1453695).

## 2. Live reconfiguration paths are separate

The HBC `adjustFrequency` reference census has six hits:
- helper definition/property installation;
- one call from active configuration dispatcher Function #36020;
- one call inside secondary Function #30563;
- one call inside async Function #38170.

None of the recovered `setSensorSpeed` call sites is a direct caller of those functions. The Settings setter census and the `adjustFrequency` census are separate source inventories.

### 2.1 Function #36020: explicit configuration-change payload

Function #36020 consumes a configuration event containing a `sensor` group and `sampling` value. It maps the inertial family, Barometer or Location to descriptors carrying `sampleFrequencyMs`, then calls the active manager `adjustFrequency`. Its separate Microphone branch pauses/resumes the audio recorder.

This proves that **some active configuration-change feed** can cause live reconfiguration. The source window does not bind that event payload to the ordinary Settings setter.

Source: [ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md — Function #36020](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L13900-L13990).

### 2.2 Function #30563: reference/set reconciliation callback

Function #30563 maintains versioned refs and sets of source names. When its current list is non-empty and a corresponding current value exists, it maps those names to `{name, sampleFrequencyMs}` and calls `adjustFrequency`. Otherwise it invokes a separate callback to update the references/state.

This is another active reconfiguration caller, but the retained callsite excerpt does not prove that the name list or sample-period input originates from `SamplingFrequencyView` or `setSensorSpeed`.

Source: [ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md — Function #30563](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L14000-L14050).

### 2.3 Function #38170: asynchronous set-difference callback

Function #38170 consumes an asynchronous iterator/update sequence, derives and sorts a current name set, compares it with a previous set, and when the sets differ calls `adjustFrequency` with the current name list and associated period/configuration value. It then continues its asynchronous update loop.

This suggests a dynamic source/configuration reconciliation mechanism, but the captured caller does not establish a direct edge from the Settings selector to the iterator input.

Source: [ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md — Function #38170](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L14050-L14445).

## 3. Native effect remains proven

The active JS helper filters changes to source names already in its tracked threshold map and updates the JS event-forwarding threshold. The native bridge receives the changed descriptors and calls `Llz7.e(List)`. For listed ordinary Android sensors, the native method unregisters the current listener and registers it again with the new sampling period. For listed Location descriptors it removes and re-requests the corresponding providers.

This is a live mechanism, but the distinction above means the implementation must not claim that a normal Settings store write reaches it automatically.

Sources: [NATIVE_SENSOR_ACQUISITION_BRIDGE_AND_EVENT_GATE_1.72.md](NATIVE_SENSOR_ACQUISITION_BRIDGE_AND_EVENT_GATE_1.72.md#L108), [NATIVE_SENSOR_ACQUISITION_LLZ7_1.71_1.72.md](NATIVE_SENSOR_ACQUISITION_LLZ7_1.71_1.72.md#L165), and [LIVE_SENSOR_CONFIGURATION_REBINDING_1.72.md](LIVE_SENSOR_CONFIGURATION_REBINDING_1.72.md).

## 4. BLE recording scan vs discovery scan duration

The local Settings getter `getBluetoothScanningDuration` is read in the Bluetooth device discovery/selection helper. That helper parses the setting and passes it into `getBluetoothSensors` to build the discovered device list.

The recording coordinator calls the Bluetooth manager's `startScan` from its own recording-start callback. The call passes eight positional arguments assembled from local closures/environments, including a callback for scan results and a parent-environment value at the seventh position. The recovered recording-start function does not directly call `getBluetoothScanningDuration`; the seventh argument's exact upstream binding remains unresolved.

A separate LoggerScreen discovery/scan control calls the same manager's `startScan` with a literal `1000` argument and GATT-mode-dependent flag. That is a UI discovery scan path and must not be confused with the recording-start scan.

Static conclusion:
- `getBluetoothScanningDuration` is proven to affect the discovery/device-selection helper.
- The recording scan is initiated separately during recording startup.
- The exact relationship between its parent-environment argument and the saved duration setting is not proven. Do not copy discovery duration into the recording scan as an assumption.

Sources: [LOCAL_SETTINGS_SIDE_EFFECT_TRACE_1.72.md — discovery duration getter](LOCAL_SETTINGS_SIDE_EFFECT_TRACE_1.72.md#L1450130-L1450150), [recording-start scan call and scan-result/GATT callbacks](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L1442008-L1442035, [ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L1442140-L1442272]), and [LoggerScreen discovery scan button](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L1451500-L1451530).

## 5. Rebuild and validation contract

- Persist and display the selected sampling preference.
- Build the initial descriptor inventory from current settings when starting a session.
- Keep a separate explicit active-reconfiguration API/event for native sources; only call it when the application state transition is known to affect the running session.
- Do not silently equate generic Settings-store mutation with native listener replacement.
- When implementing live sampling changes, update the JS admission threshold and the Android/Location registration period together.
- Treat BLE scan duration, discovery duration, BLE connection lifecycle and peripheral notification cadence as separate mechanisms until the source mapping is closed.
- Do not implement subscription, Study, Bluetooth entitlement, quota or arbitrary count limits.

### Remaining static targets

1. Bind the producer of Function #36020's `{sensor, sampling}` event payload.
2. Identify the external owner/trigger of Function #30563's reference reconciliation.
3. Identify the async iterator/update producer consumed by Function #38170.
4. Bind the recording `startScan` seventh argument to its environment producer; compare with the separately proven discovery duration getter.
5. On the original APK, change each sampling setting during recording and observe whether it emits the Function #36020 event, changes the live native registrations, or only affects the next start.

Static HBC reconstruction does not replace physical-device observation.
