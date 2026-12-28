# Active-recording settings effect matrix — Android 1.72

**Status: STATIC PARTIAL.** This report classifies whether local settings are consumed by an already-running recording path, merely read when that path starts, or remain unresolved. It does not claim device/runtime validation.

**Scope:** original Android 1.72 only. This is a rebuild-semantics investigation, not a requirement to reproduce subscription gates, quotas, preset lists, fixed input bounds, format restrictions or other product-imposed limits.

## Evidence base

Primary source-window inventory: [ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md). That trace retains the 1.72 recording coordinator, checkpoint/timer logic, NTP helpers, Camera consumer, sensor configuration dispatchers and settings getter/setter census. The matrix below deliberately distinguishes a global setting setter from a proven call path into an active native acquisition instance.

Related contracts:
- [LOCAL_SETTINGS_CONTROL_TRACE_1.72.md](LOCAL_SETTINGS_CONTROL_TRACE_1.72.md)
- [LIVE_SENSOR_CONFIGURATION_REBINDING_1.72.md](LIVE_SENSOR_CONFIGURATION_REBINDING_1.72.md)
- [LOCAL_SETTINGS_SIDE_EFFECT_TRACE_1.72.md](LOCAL_SETTINGS_SIDE_EFFECT_TRACE_1.72.md)
- [LOCAL_ANDROID_BACKGROUND_LIFECYCLE_AND_WAKELOCK_1.72.md](LOCAL_ANDROID_BACKGROUND_LIFECYCLE_AND_WAKELOCK_1.72.md)
- [LOCAL_ANDROID_BOOT_START_TRACE_1.72.md](LOCAL_ANDROID_BOOT_START_TRACE_1.72.md)

## Classification

| Setting / subsystem | Static evidence | While recording | Confidence / remaining proof |
|---|---|---|---|
| Timestamp display/serialization format | The recording data path reads the timestamp-format getter while processing samples; the format is not shown as a one-time start argument. | **Live for subsequently processed samples**, subject to the Settings UI allowing the edit. Already-written rows are not rewritten. | Strong source-level data-flow evidence. Verify exact setting-screen reachability during recording at runtime. |
| NTP correction | The event timestamp path obtains the corrected timestamp from shared NTP offset state. The NTP helper refreshes that shared offset independently of the per-sample writer. | **Live after the shared offset changes**; already-persisted timestamps remain unchanged. Enabling/disabling NTP affects subsequent correction after its effect/refresh path runs. | Static data-flow evidence; network availability, refresh timing and wall-clock behavior require runtime tests. |
| Camera capture parameters | The Camera consumer reads settings and supplies the selected camera configuration to the capture component. Store updates can cause React to render new props. | **Live prop/configuration update is plausible and statically wired**, but seamless hardware reconfiguration while a camera session is active is not proven. Treat the next accepted frame/photo as the earliest expected effect; do not promise an in-flight capture changes. | Partial. Verify the actual Vision Camera device/format reconfiguration behavior on a device and identify any component remount boundary. |
| Sensor sampling frequency | HBC Function #36020 maps active sensor configuration changes for the inertial group, Barometer and Location into `{name, sampleFrequencyMs}` descriptors and calls `adjustFrequency`. The JS bridge updates tracked 95% event-forwarding thresholds; the native bridge calls `Llz7.e(List)`, which re-registers the listed Android sensors or replaces the listed Location requests. Separately, the ordinary Settings `SamplingFrequencyView` calls the local `setSensorSpeed` action; a direct Settings-setter-to-active-dispatcher chain is not proven. | **Live sampling-period reconfiguration is statically established for tracked sources passed through the active configuration dispatcher.** This does not prove that every ordinary Settings-page edit reaches that dispatcher. The native operation only adjusts supplied descriptors. | Static path confirmed; actual callback cadence remains runtime-open. See [live sensor configuration and enablement](LIVE_SENSOR_CONFIGURATION_REBINDING_1.72.md). |
| Sensor enabled/disabled selection | The LoggerScreen row handler calls the local `setSensorEnabled` action for ordinary rows (with the fusion-requirements path where applicable). It does not call `adjustFrequency`, native start or stop. No native enabled-set update method is exposed in the retained module method inventory. `Llz7.e(List)` does not unregister omitted descriptors. Bluetooth entitlement/count branches are product restrictions and excluded. | **The UI can change ordinary sensor selection while recording, but live addition/removal of the corresponding native listener is not established.** Treat this as a state/UI mutation until runtime proves an additional active-session path. | Static caller census is substantially closed; actual mid-recording listener behavior is runtime-open. See [live sensor configuration and enablement](LIVE_SENSOR_CONFIGURATION_REBINDING_1.72.md). |
| Interval tone / audio cue | The recording/timer path reads the interval-tone configuration and uses timer/audio helpers. The source inventory does not establish a complete setter-triggered timer cancellation/recreation path for an already-running recording. A preview/play helper is not proof of active schedule reconfiguration. | **Treat as start-time/timer-creation configuration until the live timer update path is proven.** A changed tone may affect a future timer callback only if the callback reads shared state; that exact closure behavior remains open. | Partial. Resolve timer closure capture and prove whether changing interval/type resets the active timer. |
| Checkpoint frequency/mode | The checkpoint scheduler reads checkpoint settings in the recording lifecycle. No complete setter-to-active-scheduler reconfiguration path is established in the current trace. | **Treat as start-time/scheduler configuration**; changes during recording are not yet proven to reschedule the active checkpoint timer. | Partial. Trace scheduler closure capture, timer identity and cleanup/restart behavior. |
| Microphone capture | The background lifecycle trace establishes foreground-service microphone permission/type branching, but that is not proof that changing a microphone setting mutates an active recorder. | **Unresolved.** Permission/FGS promotion and audio capture configuration are separate concerns. | Open. Trace microphone setting through recorder creation and any active recorder reconfiguration API. |
| Bluetooth acquisition | The UI has a Bluetooth-specific branch during active recording, but it is tied to an original entitlement prompt. The underlying Bluetooth listener path is not yet closed by this matrix. | **Underlying active listener behavior unresolved; disregard the original subscription gate as a rebuild requirement.** | Open. Trace Bluetooth-specific enable state, listener registration and service behavior without reproducing product restrictions. |
| Location acquisition | The active configuration-change dispatcher #36020 explicitly maps a Location period change to `location`, `locationnetwork` and `locationgps` descriptors and calls `adjustFrequency`. The JS bridge forwards changed tracked values to native; `Llz7.e(List)` removes and re-requests the listed fused/GPS/network callbacks. This proves the live period path, not enable/disable reconciliation. | **Live provider-period replacement is statically established for the Location descriptors included in the update.** Enabling/disabling Location sources in an active session remains unproven. | Static call path closed for the period update; provider cadence, permissions and enabled-set effects remain runtime-open. See [Location frequency adjustment](LOCATION_FREQUENCY_ADJUSTMENT_AND_MAX_DEFAULT_1.72.md) and [live sensor configuration](LIVE_SENSOR_CONFIGURATION_REBINDING_1.72.md). |
| Keep Awake / Proximity Lock | The native helpers exist, but the LoggerScreen caller chain has not been proven. The partial CPU wake lock held by background acquisition is a separate mechanism. | **Do not claim a working user-facing toggle.** | Open/unproven caller wiring; continue raw HBC call-site analysis. |

## Important distinctions

1. **A persisted store update is not itself a live hardware update.** A setter proves that a preference changed; it does not prove that an existing sensor subscription, camera session, timer or recorder was reconfigured.
2. **A live manager operation is not proof that the Settings UI reaches it.** The in-recording configuration dispatcher #36020 does reach `adjustFrequency` for its supported groups; the normal Settings `setSensorSpeed` action remains a distinct path unless a direct caller link is demonstrated.
3. **Per-sample reads are materially different from start-time snapshots.** Timestamp formatting and NTP correction can affect future samples without rewriting earlier data.
4. **Camera props are not a device-runtime result.** React can deliver new props while the camera API/device may reject, defer or require a session restart for some changes.
5. **Preview audio is not the recording timer.** A test-tone button and an already-scheduled periodic cue are separate call paths.

## Next static work

1. Trace the checkpoint and interval-tone timer closures: captured values vs shared getters, timer cancellation, rescheduling and cleanup on stop/pause.
2. Trace microphone and Bluetooth preferences to the active native recorder/listener lifecycle.
3. Close the Camera path from each setting setter through the Camera component props to the Vision Camera session configuration; separate prop updates from hardware acceptance.
4. Resolve whether the ordinary `setSensorSpeed` Settings action is available during a running recording and whether it reaches the active configuration dispatcher; do not infer this from the separate dispatcher path.
5. Run the enabled/disabled listener fixture: enable an inactive source and disable an active source during recording, then inspect current and next-session event streams.
6. Add device fixtures for the remaining controls only after static call paths are clear. Record device/OS, active setting change, expected effect and observed effect separately.

## Non-goals

- No reproduction of Study/subscription gates, paid-only restrictions, arbitrary quotas, hard-coded app limits or product-level input rejection.
- No claim that original process-death/task-removal behavior is an Android requirement.
- No claim of runtime success from Smali/Hermes source inspection alone.
