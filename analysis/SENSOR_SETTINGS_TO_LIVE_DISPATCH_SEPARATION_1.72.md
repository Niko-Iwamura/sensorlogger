# Sensor Settings values vs active acquisition reconfiguration — Android 1.72

**Target:** original Android Sensor Logger 1.72.  
**Status:** The live sampling reconfiguration source is identified: Rule Engine `then` Sensor actions invoke the active dispatcher. Ordinary Settings `setSensorSpeed` remains a separate store-only path with no direct recovered edge to that dispatcher. The other two dynamic callbacks are inside the separate `SandboxScreen` peer/session component and are deferred with remote Sandbox integration, not treated as local recording-settings paths.  
**Runtime:** no original-device result is claimed.

## 1. Key distinction

The 1.72 source contains a working live acquisition reconfiguration mechanism. Its local producer is the Rule Engine's configured `then` action list. This must not be misrepresented as proof that the ordinary Settings frequency selector drives it.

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

The `adjustFrequency` reference census contains a helper definition/property installation and three call sites. They do not have the same owner or scope:

- **Nested action handler #36020:** a local Rule Engine action consumer, called while `evaluateRules` walks a matched rule's `then` actions.
- **Function #30563 and async Function #38170:** callbacks nested in the separate `SandboxScreen` component. Its surrounding environment carries `peerId`, `useSelfHosted`, `getCustomerId` and server-connection state. Treat these as Sandbox/peer-session reconciliation, deferred with remote integration work, not as the normal local LoggerScreen recording path.

None of the recovered `setSensorSpeed` call sites is a direct caller of the Rule Engine action handler. The Settings setter census and the local Rule Engine action path are separate source paths.

### 2.1 Function #36020: explicit configuration-change payload

Function #36020 is not an independent Settings/configuration-event subscriber. Its caller is inside `evaluateRules`: after a rule's conditions pass, the evaluator iterates that rule's `then` action list with `forEach` and invokes the action callback with each action object (pseudo-source 1,470,093–1,470,096). The callback dispatches on `action.type`.

For `type: 'sensor'`, the action's `sensor` field selects one of three supported groups (inertial family, Barometer or Location); the action's `sampling` value is parsed and converted into `{name, sampleFrequencyMs}` descriptors, then sent to the active recording manager's `adjustFrequency` (pseudo-source 1,470,454–1,470,498). The Rule Engine report independently documents the default action shape `{type: 'sensor', sensor, sampling}` and the corresponding supported target groups (see [Rule Engine action contract](RULE_ENGINE_RUNTIME_AND_UI_1.72.md#L262-L297)).

The same action callback has a separate Microphone branch: `sampling: 'pause'` invokes the current recording handle's `pause()`, and `sampling: 'resume'` invokes `record()` (pseudo-source 1,470,500–1,470,538). This is an audio-recorder action, not an Android SensorManager period update.

**Static conclusion:** Rule Engine Sensor actions are a proven local producer of live sampling reconfiguration during recording. They are separate from generic Settings `setSensorSpeed`; no direct Settings-setter → Rule Engine action or dispatcher call edge is recovered. Do not claim that changing the Settings frequency selector automatically changes the current native subscription.

Sources: [Rule Engine `evaluateRules` and `then` action dispatcher](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L13438-L14945), [sensor/Microphone action handling](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L14942-L15388), and [Rule Engine action schema and target values](RULE_ENGINE_RUNTIME_AND_UI_1.72.md#L262-L297).

### 2.2 Function #30563: reference/set reconciliation callback

Function #30563 is nested in `SandboxScreen` (the component begins at pseudo-source 1,477,653), not in the normal LoggerScreen recording coordinator. The parent component reads route `peerId` and `useSelfHosted` values and maintains `getCustomerId` and server-connection/checking state. Within that component, #30563 performs reference/set reconciliation:
1. increments a generation ref;
2. replaces its current name Set with an empty Set;
3. invokes callbacks that clear/refresh currently tracked source names and associated state;
4. when the previous active-name list is non-empty and a captured sample period exists, maps those names to `{name, sampleFrequencyMs}` and calls `adjustFrequency`;
5. otherwise invokes the alternate callback with the empty list and current generation value.

This is Sandbox/peer-session source-set reconciliation, not a Settings action or proof of the normal local LoggerScreen path. Its exact upstream provider ownership is not needed to close local Settings parity; defer deeper remote Sandbox tracing until remote integrations are in scope.

Source: [SandboxScreen parent and peer/session state](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L15508-L15815) and [nested #30563 callback](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L16218-L16275).

### 2.3 Function #38170: asynchronous set-difference callback

Function #38170 is the async reconciliation callback in the same `SandboxScreen` component. It consumes an asynchronous iterator/update stream, normalizes each yielded source-name set, filters it against a supported-name Set, sorts it and compares membership with the prior set. When membership changes it calls `adjustFrequency` with descriptors for the current name list and the associated callback/configuration value. Its nested async loop then walks tracked source names and calls the captured provider object's `getUpdates(name)` method (pseudo-source 1,478,717–1,478,760).

The component context again carries peer/session identity and server state. This is not a recovered caller of the ordinary Settings slider or a normal LoggerScreen local recorder event. The exact concrete `getUpdates` provider remains unbound, but that is a deferred Sandbox/peer integration question rather than an open local acquisition-settings requirement.

Source: [SandboxScreen parent and refs](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L15508-L15815), [#38170 async diff callback](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L16295-L16590), and [per-name `getUpdates` loop](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L16612-L16630).

## 3. Native effect remains proven

The active JS helper filters changes to source names already in its tracked threshold map and updates the JS event-forwarding threshold. The native bridge receives the changed descriptors and calls `Llz7.e(List)`. For listed ordinary Android sensors, the native method unregisters the current listener and registers it again with the new sampling period. For listed Location descriptors it removes and re-requests the corresponding providers.

This is a live mechanism, but the distinction above means the implementation must not claim that a normal Settings store write reaches it automatically.

Sources: [NATIVE_SENSOR_ACQUISITION_BRIDGE_AND_EVENT_GATE_1.72.md](NATIVE_SENSOR_ACQUISITION_BRIDGE_AND_EVENT_GATE_1.72.md#L108), [NATIVE_SENSOR_ACQUISITION_LLZ7_1.71_1.72.md](NATIVE_SENSOR_ACQUISITION_LLZ7_1.71_1.72.md#L165), and [LIVE_SENSOR_CONFIGURATION_REBINDING_1.72.md](LIVE_SENSOR_CONFIGURATION_REBINDING_1.72.md).

## 4. BLE recording scan vs discovery scan duration

The LoggerScreen Bluetooth-list/render helper reads the settings independently:

1. `getRssiThreshold(state)` is read first.
2. `getBluetoothScanningDuration(state)` is parsed with `parseInt` and retained in `_closure1_slot58`.
3. `getDecodingEnabled(state)` is read separately.
4. `getBluetoothSensors(rssiThresholdValue, decodingEnabledValue)` receives the RSSI threshold and decoding flag. It does **not** receive the saved duration. The first parameter is used in the peripheral RSSI filter.

The discovery button callback then passes `_closure1_slot58` as the **fifth positional argument** to the manager's `startScan` method. Its call vector is `(undefined, r17, r16, [], duration, null, 1000, gattFlag)`; a second discovery callback uses the same order (pseudo-source 1,451,496–1,451,511 and 1,451,671–1,451,686).

The active recording coordinator is a different call site. It reads `getDecodingEnabled`, `getGattMode` and `checkZooParams`, builds its enabled-source inventory, then calls `startScan` with `(undefined, false, noop, bluetoothItems, 0, peripheralCallback, _env_r59_slot30, gattFlag)`. The fifth positional argument is the literal **0**, not the saved discovery duration. The seventh argument is the captured object later accessed via `FUSION_CATEGORIES`; it is not the duration.

The shared BleManager wrapper is declared as `startScan(a0, a1, a2, a3, a4, a5)` and separately reads `arguments[6]` (pseudo-source 652,459–652,479). The fifth formal argument `a4` is captured and a non-null check occurs in the nested generator (652,584–652,604). The retained body does not show a direct `setTimeout` using this argument. The nearby `setTimeout` pseudo-source 649,624 belongs to the separate `connectPeripheral` flow. The native `bleScan` helper creates the Android scan options object and calls native `scan`; the object contains scan mode/match/callback/PHY/legacy fields but no duration field. The manager's `stopScan` method explicitly resets local state and calls native `stopScan` (652,959–653,014).

**Static conclusion:**
- Saved duration → fifth argument of the **discovery** `startScan` call: established.
- `getBluetoothSensors` receives RSSI threshold + decode setting, not duration: established.
- Fifth argument of the **recording** `startScan` call: literal `0`, established.
- Exact units and timeout/deadline behavior of the manager's fifth argument: still open.
- No Settings-to-current-recording-scan/GATT reconfiguration path is established.

Do not infer the recording scan's duration from the discovery setting, and do not confuse the seventh positional argument with the fifth. See [BLE scan duration and recording/discovery argument trace](BLE_SCAN_DURATION_AND_RECORDING_ARGUMENTS_1.72.md).

Sources: [settings reads and `getBluetoothSensors` args](LOCAL_SETTINGS_SIDE_EFFECT_TRACE_1.72.md#L1450133-L1450150), [discovery scan call](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L7775), [recording scan call/fifth argument](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L4177), [BleManager wrapper](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L21336), and [native scan/stop wrappers](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L21836-L21900).
 
## 5. Rebuild and validation contract

- Persist and display the selected sampling preference.
- Build the initial descriptor inventory from current settings when starting a session.
- Keep a separate explicit active-reconfiguration API/event for native sources; only call it when the application state transition is known to affect the running session.
- Do not silently equate generic Settings-store mutation with native listener replacement.
- When implementing live sampling changes, update the JS admission threshold and the Android/Location registration period together.
- Treat BLE scan duration, discovery duration, BLE connection lifecycle and peripheral notification cadence as separate mechanisms until the source mapping is closed.
- Do not implement subscription, Study, Bluetooth entitlement, quota or arbitrary count limits.

### Remaining local-analysis and validation targets

1. The local Rule Engine producer of `#36020` is now statically closed. Verify at runtime that a configured Sensor `then` action changes the live Android/Location registration and that the separate Microphone pause/resume action operates on the recorder as predicted.
2. The ordinary Settings `setSensorSpeed` → active-session update edge remains unproven. Test whether the Settings screen can be reached during recording and whether an edit has any current-session effect or only changes the next recording's descriptor values.
3. The `#30563` and `#38170` callbacks are identified as SandboxScreen peer/session reconciliation. Defer their provider internals with remote Sandbox integrations; do not keep them in the local Settings/native-acquisition queue.
4. The BLE call-site argument split is now statically closed: discovery passes the saved duration as arg 5; recording passes `0`; `getBluetoothSensors` receives RSSI threshold and decode state. Only the manager's exact fifth-argument unit/timeout behavior remains open. See [BLE_SCAN_DURATION_AND_RECORDING_ARGUMENTS_1.72.md](BLE_SCAN_DURATION_AND_RECORDING_ARGUMENTS_1.72.md).
5. Camera Flash caller mappings are documented in [CAMERA_ACTIVE_CONFIG_REBINDING_1.72.md](CAMERA_ACTIVE_CONFIG_REBINDING_1.72.md); only actual hardware effects remain runtime-open.

Static HBC reconstruction does not replace physical-device observation.
