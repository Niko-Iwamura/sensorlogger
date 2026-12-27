# Active-recording settings effect matrix — Android 1.72

**Status: STATIC PARTIAL.** This report classifies whether local settings are consumed by an already-running recording path, merely read when that path starts, or remain unresolved. It does not claim device/runtime validation.

**Scope:** original Android 1.72 only. This is a rebuild-semantics investigation, not a requirement to reproduce subscription gates, quotas, preset lists, fixed input bounds, format restrictions or other product-imposed limits.

## Evidence base

Primary source-window inventory: [ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md). That trace retains the 1.72 recording coordinator, checkpoint/timer logic, NTP helpers, Camera consumer, sensor configuration dispatchers and settings getter/setter census. The matrix below deliberately distinguishes a global setting setter from a proven call path into an active native acquisition instance.

Related contracts:
- [LOCAL_SETTINGS_CONTROL_TRACE_1.72.md](LOCAL_SETTINGS_CONTROL_TRACE_1.72.md)
- [LOCAL_SETTINGS_SIDE_EFFECT_TRACE_1.72.md](LOCAL_SETTINGS_SIDE_EFFECT_TRACE_1.72.md)
- [LOCAL_ANDROID_BACKGROUND_LIFECYCLE_AND_WAKELOCK_1.72.md](LOCAL_ANDROID_BACKGROUND_LIFECYCLE_AND_WAKELOCK_1.72.md)
- [LOCAL_ANDROID_BOOT_START_TRACE_1.72.md](LOCAL_ANDROID_BOOT_START_TRACE_1.72.md)

## Classification

| Setting / subsystem | Static evidence | While recording | Confidence / remaining proof |
|---|---|---|---|
| Timestamp display/serialization format | The recording data path reads the timestamp-format getter while processing samples; the format is not shown as a one-time start argument. | **Live for subsequently processed samples**, subject to the Settings UI allowing the edit. Already-written rows are not rewritten. | Strong source-level data-flow evidence. Verify exact setting-screen reachability during recording at runtime. |
| NTP correction | The event timestamp path obtains the corrected timestamp from shared NTP offset state. The NTP helper refreshes that shared offset independently of the per-sample writer. | **Live after the shared offset changes**; already-persisted timestamps remain unchanged. Enabling/disabling NTP affects subsequent correction after its effect/refresh path runs. | Static data-flow evidence; network availability, refresh timing and wall-clock behavior require runtime tests. |
| Camera capture parameters | The Camera consumer reads settings and supplies the selected camera configuration to the capture component. Store updates can cause React to render new props. | **Live prop/configuration update is plausible and statically wired**, but seamless hardware reconfiguration while a camera session is active is not proven. Treat the next accepted frame/photo as the earliest expected effect; do not promise an in-flight capture changes. | Partial. Verify the actual Vision Camera device/format reconfiguration behavior on a device and identify any component remount boundary. |
| Sensor sampling frequency | The native/provider configuration path contains an explicit frequency-adjustment operation (adjustFrequency) and updates active sampling machinery. Separately, the Settings store exposes setSensorSpeed. The trace does not establish a complete direct call chain from that UI setter to the active provider's adjustment operation. | **A live provider reconfiguration mechanism exists; live application of the Settings screen's changed value is not yet proven.** Do not conflate the two. | Partial. Resolve the setter-to-dispatcher bridge and the exact frequency value mapping before calling the UI setting live. |
| Sensor enabled/disabled selection | The Logger sensor-item handler calls the store setter for ordinary sensor rows and has a fusion-requirements guard. Its active-recording branch treats Bluetooth specially through an original entitlement prompt; that product gate is out of rebuild scope. The trace still does not close the store setter to already-registered native listener removal/addition. | **The UI can request an ordinary sensor enable-state change while recording; live native listener reconfiguration remains unproven.** Do not mistake the UI/store update for a completed hardware change. | Partial. Trace the store setter through the acquisition manager and native listener registration/unregistration. The Bluetooth-only original entitlement branch is not an OS/hardware requirement and must not be copied. |
| Interval tone / audio cue | The recording/timer path reads the interval-tone configuration and uses timer/audio helpers. The source inventory does not establish a complete setter-triggered timer cancellation/recreation path for an already-running recording. A preview/play helper is not proof of active schedule reconfiguration. | **Treat as start-time/timer-creation configuration until the live timer update path is proven.** A changed tone may affect a future timer callback only if the callback reads shared state; that exact closure behavior remains open. | Partial. Resolve timer closure capture and prove whether changing interval/type resets the active timer. |
| Checkpoint frequency/mode | The checkpoint scheduler reads checkpoint settings in the recording lifecycle. No complete setter-to-active-scheduler reconfiguration path is established in the current trace. | **Treat as start-time/scheduler configuration**; changes during recording are not yet proven to reschedule the active checkpoint timer. | Partial. Trace scheduler closure capture, timer identity and cleanup/restart behavior. |
| Microphone capture | The background lifecycle trace establishes foreground-service microphone permission/type branching, but that is not proof that changing a microphone setting mutates an active recorder. | **Unresolved.** Permission/FGS promotion and audio capture configuration are separate concerns. | Open. Trace microphone setting through recorder creation and any active recorder reconfiguration API. |
| Bluetooth acquisition | The UI has a Bluetooth-specific branch during active recording, but it is tied to an original entitlement prompt. The underlying Bluetooth listener path is not yet closed by this matrix. | **Underlying active listener behavior unresolved; disregard the original subscription gate as a rebuild requirement.** | Open. Trace Bluetooth-specific enable state, listener registration and service behavior without reproducing product restrictions. |
| Location acquisition | The background lifecycle and native acquisition reports establish the acquisition service and LocationRequest construction. The remaining question is whether changing the UI sampling/enable setting updates the already-running request or only the next request/session. | **Live provider adjustment exists in the general sensor manager, but the UI setting-to-active LocationRequest path remains unproven.** | Partial. Trace the Location-specific setter/event through fused-provider request replacement and cancellation. |
| Keep Awake / Proximity Lock | The native helpers exist, but the LoggerScreen caller chain has not been proven. The partial CPU wake lock held by background acquisition is a separate mechanism. | **Do not claim a working user-facing toggle.** | Open/unproven caller wiring; continue raw HBC call-site analysis. |

## Important distinctions

1. **A persisted store update is not itself a live hardware update.** A setter proves that a preference changed; it does not prove that an existing sensor subscription, camera session, timer or recorder was reconfigured.
2. **A live manager operation is not proof that the Settings UI reaches it.** The sensor provider's adjustFrequency path must be linked to the UI's setSensorSpeed path before the setting is classified as live.
3. **Per-sample reads are materially different from start-time snapshots.** Timestamp formatting and NTP correction can affect future samples without rewriting earlier data.
4. **Camera props are not a device-runtime result.** React can deliver new props while the camera API/device may reject, defer or require a session restart for some changes.
5. **Preview audio is not the recording timer.** A test-tone button and an already-scheduled periodic cue are separate call paths.

## Next static work

1. Resolve the Settings setSensorSpeed and sensor-enable setters to the active acquisition manager, including listener/request teardown and replacement.
2. Trace the checkpoint and interval-tone timer closures: captured values vs shared getters, timer cancellation, rescheduling and cleanup on stop/pause.
3. Trace microphone and Bluetooth preferences to the active native recorder/listener lifecycle.
4. Close the Camera path from each setting setter through the Camera component props to the Vision Camera session configuration; separate prop updates from hardware acceptance.
5. Resolve Keep Awake / Proximity Lock callers in raw HBC; keep the independent background partial wake lock out of that conclusion.
6. Add device fixtures only after static call paths are clear. Record device/OS, active setting change, expected effect and observed effect separately.

## Non-goals

- No reproduction of Study/subscription gates, paid-only restrictions, arbitrary quotas, hard-coded app limits or product-level input rejection.
- No claim that original process-death/task-removal behavior is an Android requirement.
- No claim of runtime success from Smali/Hermes source inspection alone.
