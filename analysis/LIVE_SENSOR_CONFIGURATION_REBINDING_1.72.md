# Live sensor configuration and enablement — Android 1.72

**Target:** original Android Sensor Logger 1.72 only.  
**Branch:** `inspect-original-apks`  
**Status:** Rule Engine `then` Sensor action → live sampling reconfiguration path statically traced; ordinary Settings `setSensorSpeed` is not linked to it. Active enable/disable listener reconciliation not found. Runtime effects remain unverified.  
**Scope:** local sensor acquisition only. Subscription/Study/Bluetooth entitlement branches, quotas, preset limits and other product restrictions are not rebuild requirements.

## 1. Conclusion

The source contains two different mechanisms that must not be conflated:

1. **A local Rule Engine Sensor `then` action has a real live sampling-period path during recording.** `evaluateRules` walks the matched rule's `then` actions and invokes nested action handler #36020. For `{type: 'sensor', sensor, sampling}`, that handler maps the inertial group, Barometer or Location into descriptors carrying `sampleFrequencyMs`, then calls the recording manager's `adjustFrequency`. The bridge updates the JS event-forwarding threshold and, when a tracked threshold changes, calls native `adjustFrequency`. The native bridge delegates to `Llz7.e(List)`, which unregisters and re-registers each listed Android sensor or replaces the listed Location provider request. The `setSensorSpeed` action used by ordinary Settings is separate; no direct setter-to-#36020 edge is recovered.
2. **Changing the enabled-source selection is not shown to update an active native listener set.** The LoggerScreen row handler calls the local `setSensorEnabled` action. Its recovered path contains no call to `adjustFrequency`, no native enable/disable method, and no stop/start handoff. The native `Llz7.e(List)` operation adjusts registrations for entries supplied; it does not remove omitted sources. Therefore the source does not prove that toggling an ordinary sensor while recording starts/stops its native listener immediately.

This report does not turn the second finding into a claim that the behavior is impossible. It records the limit of the recovered call path. The exact observable effect of a mid-recording enable/disable toggle remains a runtime question.

## 2. Live sampling reconfiguration path

### 2.1 Recording-side dispatcher

The 1.72 trace shows nested action handler **#36020** inside `evaluateRules`. After a matched rule's conditions pass, the evaluator iterates its `then` action list and passes each action to that handler. The sensor branch reads `action.sensor` and `action.sampling`:

| `sensor` value | Descriptor names sent to `adjustFrequency` |
|---|---|
| `accel, grav, gyro, orient & mag` | `accelerometer`, `accelerometeruncalibrated`, `gravity`, `gyroscope`, `gyroscopeuncalibrated`, `orientation`, `totalacceleration`, `magnetometer`, `magnetometeruncalibrated` |
| `barometer` | `barometer` |
| `location` | `location`, `locationnetwork`, `locationgps` |

The dispatcher parses `sampling` with `parseInt`, maps each selected name to:

```js
{ name, sampleFrequencyMs: parsedSampling }
```

and calls the manager's `adjustFrequency(descriptors)`. The same Rule Engine action handler has a separate Microphone branch: `sampling: 'pause'` invokes the current recording handle's `pause()`, while `sampling: 'resume'` invokes `record()`; this is recorder control, not Android SensorManager period adjustment.

**Producer closed:** this is a Rule Engine action path, not a generic active-settings event feed. The action schema is `{type: 'sensor', sensor, sampling}`. The ordinary Settings `setSensorSpeed` store action has no direct recovered edge to `evaluateRules`, #36020 or manager `adjustFrequency`.

Sources: [Rule Engine `evaluateRules` and `then` action iteration](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L13438-L14945), [nested #36020 sensor/Microphone action handling](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L14942-L15388), and [Rule Engine action schema/targets](RULE_ENGINE_RUNTIME_AND_UI_1.72.md#L262-L297).

### 2.2 JavaScript bridge update

The bridge helper `adjustFrequency` filters incoming descriptors to sensor names already present in its active threshold map. For each retained descriptor it recomputes:

```text
thresholdNs[name] = sampleFrequencyMs * 1,000,000 * 0.95
```

It forwards the list to native `adjustFrequency` only if at least one tracked threshold changes. This is separate from the native acquisition sampling period and from the native event throttle. The JS threshold controls which received events are forwarded; it does not itself alter Android's listener period.

Source: [NATIVE_SENSOR_ACQUISITION_BRIDGE_AND_EVENT_GATE_1.72.md](NATIVE_SENSOR_ACQUISITION_BRIDGE_AND_EVENT_GATE_1.72.md#L108).

### 2.3 Native bridge and actual Android registration

The native module's `adjustFrequency(ReadableArray)` converts the array to a Java List and calls `Llz7.e(List)` (ReactNativeBackgroundSensorsModule Smali, lines 6671–6700).

For ordinary Android sensors, `Llz7.e(List)`:
1. resolves the physical Sensor for the supplied descriptor;
2. unregisters the existing shared listener for that Sensor;
3. updates the Sensor-object-to-source mapping;
4. computes `samplingPeriodUs = (int)(sampleFrequencyMs * 1000)`;
5. calls Android's five-argument `SensorManager.registerListener(listener, sensor, samplingPeriodUs, maxReportLatencyUs, handler)`.

For Location descriptors it removes and re-requests the corresponding fused/GPS/network callbacks using the supplied period.

This is genuine active re-registration, not a preference-only change or a JS timestamp-filter change.

Source: [NATIVE_SENSOR_ACQUISITION_LLZ7_1.71_1.72.md](NATIVE_SENSOR_ACQUISITION_LLZ7_1.71_1.72.md#L165), [ReactNativeBackgroundSensorsModule.smali](original-apk-1.72/native-smali/acquisition/smali/com/reactlibrary/ReactNativeBackgroundSensorsModule.smali#L6671), and [Llz7.e(List)](original-apk-1.72/native-smali/acquisition/smali/lz7.smali#L881).

### 2.4 Re-registration is not full source-set reconciliation

`Llz7.e(List)` only processes descriptors included in its argument. It does not walk the previous registration set and unregister sources absent from the new list. Separately, `Llz7.i(ReadableArray)` stores/configures the descriptor list and resets native tracking/queue state; it does not perform listener unregistration or registration itself.

The full acquisition lifecycle remains:
- `Llz7.k()` starts native acquisition and calls `Llz7.e` with the configured list;
- `Llz7.l()` removes Location callbacks and unregisters the shared SensorEventListener when stopping.

Consequently, a frequency update can replace the sampling period of listed active sources, but the same method cannot be treated as an enable/disable-set diff.

Source: [Llz7.i/k/l lifecycle](original-apk-1.72/native-smali/acquisition/smali/lz7.smali#L2918), [Llz7.k()](original-apk-1.72/native-smali/acquisition/smali/lz7.smali#L3409), [Llz7.l()](original-apk-1.72/native-smali/acquisition/smali/lz7.smali#L3685), and the native acquisition report's explicit omission caveat (NATIVE_SENSOR_ACQUISITION_LLZ7_1.71_1.72.md#L178).

## 3. Settings preference is a separate path

The Settings `SamplingFrequencyView` reads configured rates with `getSensorSpeed` and calls `setSensorSpeed` for groups including Accelerometer/Gravity/Gyroscope/Orientation/Magnetometer, Barometer and Location. The available control trace records these calls as local settings actions.

The recovered source inventory does not establish a direct call from this ordinary `setSensorSpeed` action to the Rule Engine's `evaluateRules` / #36020 action handler or to manager `adjustFrequency`. The live path proven above is triggered by a configured Rule Engine `then` Sensor action, not by the Settings preference setter. The Location report documents its own live provider re-registration details, but this should not be generalized into proof that every Settings screen edit automatically changes an already-running session.

Implementation distinction:
- persist the chosen sensor-rate preference as application state;
- when the active-recording configuration-change path fires for an already tracked source, update the JS threshold and re-register its native/provider listener;
- do not claim that a preference setter alone changes a running sensor subscription.

Sources: [LOCAL_SETTINGS_CONTROL_TRACE_1.72.md — SamplingFrequencyView](LOCAL_SETTINGS_CONTROL_TRACE_1.72.md#L7356), [ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md — Rule Engine `then` dispatcher](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L14942), [LOCATION_FREQUENCY_ADJUSTMENT_AND_MAX_DEFAULT_1.72.md](LOCATION_FREQUENCY_ADJUSTMENT_AND_MAX_DEFAULT_1.72.md#L88).

## 4. Enable/disable selection while recording

The LoggerScreen sensor-row render path passes the current `isRecording` state and an enabled-state callback into the sensor item. In the active-recording branch, the visible disabled flag is specifically derived from whether the row is a Bluetooth source; ordinary non-Bluetooth rows are not disabled by that condition.

The ordinary handler calls the local `setSensorEnabled` action (with a fusion-requirements callback where applicable). The special Bluetooth entitlement prompt and Bluetooth count restrictions are product gates and are excluded here.

The recovered native bridge class exposes acquisition start/stop and `adjustFrequency` operations, but no dedicated `setSensorEnabled`/replace-enabled-sources operation. The LoggerScreen handler does not call native `adjustFrequency`, `startRecording` or `stopRecording`. In addition, `Llz7.e(List)` does not unregister omitted descriptors.

**Static conclusion:** ordinary sensor enable/disable edits can update the UI/settings selection while recording, but the recovered path does not prove that those edits add or remove Android sensor listeners in the current acquisition session. Do not represent the setting write itself as a completed hardware transition.

**Still open:** a controlled original-app runtime test must establish whether the current session keeps the original listener set until stop/restart, or whether another untraced effect/bridge path changes it. Verify both directions (enable previously inactive source; disable currently active source), then inspect the emitted event stream and the next recording's descriptor set.

Sources: [LoggerScreen sensor-row handler](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L7218), [native bridge method inventory](original-apk-1.72/native-smali/METHOD_INDEX.md#L193), and [native listener registration semantics](NATIVE_SENSOR_ACQUISITION_LLZ7_1.71_1.72.md#L165).

## 5. Rebuild contract and validation

- Treat sampling-period reconfiguration and enabled-source selection as separate state transitions.
- For a live period update, recalculate the JS admission threshold and replace only the currently tracked native/provider registrations represented by the update list.
- Keep Android sampling period (microseconds), max-report latency (microseconds), native event-throttle threshold and JS event-forwarding threshold as separate quantities.
- Do not infer listener removal from an omitted descriptor in `adjustFrequency`.
- Do not reproduce subscription, Study, Bluetooth entitlement, quota or count-limit branches.
- Keep actual Android sensor availability, API support, registration failures and platform permission/provider outcomes in scope.
- Do not mark mid-recording enable/disable as live until the original-app fixture proves listener addition/removal.

### Runtime fixture matrix

| Starting state | Action during recording | Required observation |
|---|---|---|
| Sensor disabled before start | Enable it | Does current recording begin receiving that source? Does the next recording include it? |
| Sensor enabled before start | Disable it | Do callbacks stop immediately, continue until stop, or stop only after another transition? |
| Enabled source with known rate | Change its active period | Compare requested descriptors, provider registrations and actual event timestamp deltas. |
| One member of a grouped sensor family changed | Change the group period | Verify all tracked members receive the new period and the JS gate matches. |
| Location active on fused/GPS/network | Change Location period | Observe replacement/removal/re-request of each active provider independently. |

Static HBC/Smali analysis does not substitute for these runtime observations.
