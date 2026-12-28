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

Source: [LOCAL_SETTINGS_CONTROL_TRACE_1.72.md — setSensorSpeed](LOCAL_SETTINGS_CONTROL_TRACE_1.72.md#L6876), [SamplingFrequencyView](LOCAL_SETTINGS_CONTROL_TRACE_1.72.md#L22), and [Settings side-effect/caller census](LOCAL_SETTINGS_SIDE_EFFECT_TRACE_1.72.md#L14480-L14550).

### 1.2 What happens to the setting values

Recording startup calls `getSensorSpeed` while building the enabled-source descriptor inventory. For an ordinary sensor the captured descriptor contains `{name, sampleFrequencyMs}`; Microphone is special and stores its quality option. The Logger row also receives `samplingFrequency` as a display prop; the row uses it to render a textual rate label.

Thus, the static source establishes the Setting value as:
- local persisted/configuration state;
- an input to the next recording-start descriptor build;
- a display value on the live Logger row.

The row's `samplingFrequency` prop is not itself a native subscription API call.

Sources: [recording-start descriptor inventory](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L3393), [Logger sensor item render path](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L7171), and [ItemInternal samplingFrequency display](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L8844).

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

Source: [ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md — Function #36020](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L13905).

### 2.2 Function #30563: reference/set reconciliation callback

Function #30563 is a reconciliation callback over refs:
1. increments a generation ref;
2. replaces its current name Set with an empty Set;
3. invokes callbacks that clear/refresh the currently tracked source names and associated state;
4. if the previous active-name list is non-empty and the captured sample period is present, maps those names to `{name, sampleFrequencyMs}` and calls `adjustFrequency`;
5. otherwise calls the alternate callback with the empty list and current generation value.

This makes #30563 a source-set reconciliation path, not a direct Settings action. The trace does not identify the upstream owner that populates the refs or supplies the captured period.

Source: [ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md — Function #30563](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L14030-L14060).

### 2.3 Function #38170: asynchronous set-difference callback

Function #38170 consumes an asynchronous iterator/update stream. For each yielded update it:
1. creates a Set from the incoming names;
2. filters names against a supported-name Set captured by the hook;
3. sorts the resulting current names and compares them with the previous sorted list;
4. calls `adjustFrequency` when membership changes, passing descriptors for the current name list plus the associated configuration callback/value;
5. updates the previous-set state and continues its async loop.

A nested async loop then iterates tracked source names, checks a Set of names already handled, and calls the captured provider object's `getUpdates(name)` method. This gives us a more specific description of the dynamic mechanism: it manages per-name update streams and reconciles the active registration set as provider membership changes. However, the retained source window ends at the `getUpdates(name)` call; it does not identify the concrete provider object, its creator, or a Settings-origin event. Do not equate this provider stream with `SamplingFrequencyView` or `setSensorSpeed`.

Source: [ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md — Function #38170, name-set diff and getUpdates loop](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L14120-L14445).

## 3. Native effect remains proven

The active JS helper filters changes to source names already in its tracked threshold map and updates the JS event-forwarding threshold. The native bridge receives the changed descriptors and calls `Llz7.e(List)`. For listed ordinary Android sensors, the native method unregisters the current listener and registers it again with the new sampling period. For listed Location descriptors it removes and re-requests the corresponding providers.

This is a live mechanism, but the distinction above means the implementation must not claim that a normal Settings store write reaches it automatically.

Sources: [NATIVE_SENSOR_ACQUISITION_BRIDGE_AND_EVENT_GATE_1.72.md](NATIVE_SENSOR_ACQUISITION_BRIDGE_AND_EVENT_GATE_1.72.md#L108), [NATIVE_SENSOR_ACQUISITION_LLZ7_1.71_1.72.md](NATIVE_SENSOR_ACQUISITION_LLZ7_1.71_1.72.md#L165), and [LIVE_SENSOR_CONFIGURATION_REBINDING_1.72.md](LIVE_SENSOR_CONFIGURATION_REBINDING_1.72.md).

## 4. BLE recording scan vs discovery scan duration

The local Settings getter `getBluetoothScanningDuration` is read in the LoggerScreen Bluetooth-list/render helper. The helper parses it and passes it to `getBluetoothSensors` while building the nearby/configured device list (see `LOCAL_SETTINGS_SIDE_EFFECT_TRACE_1.72.md`, pseudo-source `1450130–1450150`).

The active recording coordinator's retained HBC startup window is separate. It reads `getDecodingEnabled`, `getGattMode` and `checkZooParams` (`ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md`, pseudo-source `1441355–1441387`); it does not directly read `getBluetoothScanningDuration` or `getRssiThreshold` in that window. It builds the enabled Bluetooth inventory through `getBluetoothSensors` with the decoding-enabled value, then calls the Bluetooth manager's `startScan` from its recording-start callback. That call passes eight positional arguments. Its seventh argument is the captured `_env_r59_slot30` object; the same object is later read through its `FUSION_CATEGORIES` property in the same recording-start function. It is therefore not the direct numeric return value of `getBluetoothScanningDuration`. The exact manager-side role of this object argument and the actual recording scan time limit are not present in the retained caller window.

A previous BLE analysis note attributed `getBluetoothScanningDuration` and `getRssiThreshold` to recording startup; this attribution has been withdrawn because the referenced getter call is in the LoggerScreen list/render helper. See the correction in `CONTINUED_RECORDING_ANNOTATION_BLE_ANALYSIS.md`.

A separate LoggerScreen discovery/scan control calls the same manager's `startScan` with a literal `1000` at that positional slot and a GATT-mode-dependent final flag. This is a separate UI discovery scan path. The two calls demonstrate that the seventh argument differs by context; they do not prove that recording scan duration is set to the discovery duration.

Static conclusion:
- `getBluetoothScanningDuration` is proven to feed the discovery/device-selection helper.
- The recording scan's seventh argument is a constants/config object later used for `FUSION_CATEGORIES`, not a direct numeric setting getter result.
- The scan method signature/meaning of this argument remains open until the manager implementation is traced. Do not copy discovery duration into recording scan as an assumption.

Sources: [LoggerScreen list helper: duration getter and `getBluetoothSensors`](LOCAL_SETTINGS_SIDE_EFFECT_TRACE_1.72.md#L4315-L4350), [recording coordinator configuration reads](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L3355-L3390), [recording `startScan` call](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L3930-L3955), [same captured object read as `FUSION_CATEGORIES`](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L4758-L4764), and [LoggerScreen discovery scan button's literal 1000](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L7770-L7815).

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
3. Identify the concrete provider object/creator whose `getUpdates(name)` stream is consumed by Function #38170, and identify the async update producer it wraps.
4. Trace the Bluetooth manager `startScan` implementation to assign semantics to its seventh argument. The callsite value is now known to be the captured object later read through `FUSION_CATEGORIES`, not the direct discovery-duration number.
5. On the original APK, change each sampling setting during recording and observe whether it emits the Function #36020 event, changes the live native registrations, or only affects the next start.

Static HBC reconstruction does not replace physical-device observation.
