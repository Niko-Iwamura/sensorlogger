# Checkpoint and Interval Tone — active-recording reconfiguration (Android 1.72)

**Target:** original Android Sensor Logger 1.72 only.  
**Status:** static setter-to-timer path closed; checkpoint stop cleanup proven; Interval Tone stop cleanup is **PARTIAL**. Raw HBC shows a stop-time `clearIntervalBg` call and slot reset, but the start and stop paths have not yet been proven to target the same timer-holder environment. No runtime result is claimed.  
**Scope:** local recording scheduler/audio cue behavior. Product gates on the original Settings UI are excluded from rebuild requirements.

## 1. Conclusions

| Control | What the original does when recording starts | Does a Settings change reconfigure the running timer? | Stop cleanup |
|---|---|---|---|
| Checkpoint enabled | Reads enabled flag, interval hours and scheduling mode; creates either a relative interval or a local-time self-rearming schedule. | No setter-to-active-scheduler rebind path is present in the recovered 1.72 caller trace. Treat edits as persisted state for a later start unless runtime proves otherwise. | Both scheduling branches register explicit cleanup callbacks. |
| Interval Tone enabled | Reads enabled flag, period seconds and tone type; creates a background interval whose closure captures the period and tone type. | No setter-to-active-timer rebind path is present. The callback keeps using the captured values. | Raw HBC shows a stop-generator path that reads environment slot 77, calls `clearIntervalBg`, and writes null back. The start and stop paths reach their slot-77 holders through different environment walks; exact token-holder identity remains partial. Do not call this a confirmed missing-cleanup bug or confirmed cancellation of the same token. |

These are stronger than a generic “start-time setting” classification: the exact captured values, timer creation and cleanup difference are visible in the reconstructed source.

## 2. Checkpoint scheduler

### 2.1 Settings read at recording start

The runRecordingStart function reads getCheckpoint(state). If enabled, it reads getCheckpointHours(state), converts hours to milliseconds using hours * 60 * 60 * 1000, then reads getCheckpointMode(state).

The mode selection determines which scheduler is installed:

- Relative: create a repeating background interval using the captured milliseconds value.
- Time of Day: capture the hours value, calculate the next local wall-clock multiple, schedule a one-shot background timer, then clear it, execute the checkpoint and schedule the next local boundary.

Source: [ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md — Relative and Time-of-Day scheduler](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L4460-L4620).

### 2.2 Relative mode

The relative branch passes the computed interval to setIntervalBg. Its callback invokes the captured checkpoint/split function and catches rejections through the exception-capture helper. The returned timer token is stored and a closure that calls clearIntervalBg(token) is pushed into the recording-start cleanup array.

Therefore the active relative scheduler is not just a periodic check of mutable settings: the interval is created from the value read during start, and its timer token is explicitly owned by recording cleanup.

Source: [ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md — relative timer and cleanup registration](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L4475-L4510).

### 2.3 Time-of-Day mode

The Time-of-Day branch reads getCheckpointHours again and captures it in the scheduleNext closure. It uses the current local Date, rounds/clamps the interval to at least one hour, chooses the next hour multiple, zeroes minutes/seconds/milliseconds and advances one additional period when the delay would be under 10 seconds.

Each scheduled callback:
1. clears the currently held timer token;
2. invokes the checkpoint/split operation;
3. calls scheduleNext to calculate and arm the next local boundary.

A cancellation flag prevents a later re-arm after cleanup. The registered cleanup closure sets that flag and clears the currently held timer token.

This is an application-level one-shot/re-arm loop using the background interval abstraction, not a conventional recurring interval aligned to a wall-clock boundary.

Source: [ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md — scheduleNext and cleanup](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L4510-L4620). The original checkpoint defaults and mode arithmetic are also summarized in [CHECKPOINT_SEGMENT_ROTATION_DEEP_DIVE_1.72.md](CHECKPOINT_SEGMENT_ROTATION_DEEP_DIVE_1.72.md#L12).

### 2.4 Settings setters do not rebuild the scheduler

The Settings controls call setCheckpoint, setCheckpointHours and setCheckpointMode. The corresponding store actions each construct a one-property patch and pass it to the shared update function. Their UI handlers do not call setIntervalBg, clearIntervalBg, runRecordingStart or a scheduler-replacement helper.

The active recording source reads checkpoint state in the scheduler setup. The recovered caller inventory has no separate live scheduler consumer that responds to those setter actions.

Static conclusion: changing checkpoint enablement, hours or mode while recording updates stored settings but is not shown to replace the already-running schedule. New settings are expected to govern a subsequent scheduler setup (normally the next recording start). Confirm on the original app before treating this as a user-visible guarantee.

Sources: [LOCAL_SETTINGS_CONTROL_TRACE_1.72.md — checkpoint store getters/setters](LOCAL_SETTINGS_CONTROL_TRACE_1.72.md#L6187-L6280), [ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md — checkpoint start-time consumer](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L4460-L4620), and [checkpoint/segment stop lifecycle](CHECKPOINT_SEGMENT_STOP_LIFECYCLE_1.72.md).

## 3. Interval Tone scheduler

### 3.1 Captured values

At recording start, the code checks getIntervalTone(state). If enabled, it reads getIntervalToneSeconds(state) and getIntervalToneType(state) into closure values, clears a previous stored token if one exists, then calls setIntervalBg(callback, seconds * 1000).

The callback calls playIntervalTone(capturedType). It does not read the live store again to obtain either the latest interval seconds or latest tone type. Consequently, the existing interval continues on the period and tone type captured when it was created.

Source: [ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md — Interval Tone read, token replacement and callback](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L3345-L3385).

### 3.2 Settings controls are state updates only

The Settings handlers call:
- setIntervalTone for on/off;
- setIntervalToneSeconds for the period;
- setIntervalToneType for the selected tone type.

The store actions patch those properties and call the shared update function. The recovered setter bodies contain no timer clear/recreation and no active recording callback dispatch. The Settings preview button directly calls playIntervalTone, but preview playback is independent of the timer already installed by recording start.

Sources: [LOCAL_SETTINGS_CONTROL_TRACE_1.72.md — interval-tone store setters](LOCAL_SETTINGS_CONTROL_TRACE_1.72.md#L8854-L8950), [ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md — interval-tone Settings handlers](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L1270-L1580), and [active consumer call-site census](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L14665-L14710).

Static conclusion: changing Interval Tone on/off, seconds or type is not shown to affect the already-running timer. The currently installed closure retains its start-time period and tone type. A subsequent recording-start setup reads the new settings.

### 3.3 Stop cleanup: clear path found; timer-holder identity partial

The earlier conclusion that no stop-time clear operation exists is withdrawn. Raw-HBC start function #35908 calls `setIntervalBg` and stores its returned token in a slot-77 environment cell. Raw-HBC stop generator #39638 independently reaches an environment through `GetParentEnvironment` / `GetEnvironment`, checks its slot 77, calls `clearIntervalBg` with that value, then stores null back into that slot. This is a real stop-path clear operation, not merely a string reference.

The creator trace also establishes that #3020 creates both lifecycle wrappers #21612 (`runRecordingStart`) and #21618 (`toggleRecordingEnd`) from the same environment register `r6`. The start and stop generators nevertheless reach the timer-holder cell through different nested/parent environment paths. In #35908 the set timer result is stored through environment register `r59` at slot 77; in #39638 the clear path reads/writes slot 77 through environment register `r7`. The shared wrapper owner is proven, but the identity `r59 === r7` is not established by the current bytecode chain.

Static conclusion: **stop-time clearing is present, but clearing of the exact token created by the start path remains PARTIAL.** Withdraw the old “no stop cleanup exists” and “confirmed leak until next start” interpretations. Do not claim the same-token cancellation is proven, either. A physical-device fixture should still check whether an Interval Tone cue fires after stop and whether a later recording start creates only one active timer.

Source: [raw-HBC Interval Tone cleanup and creator audit](INTERVAL_TONE_STOP_CLEANUP_RAW_HBC_AUDIT_1.72.md), [active-recording source trace — interval timer creation](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L3345-L3385), [checkpoint callbacks registered in the recording cleanup array](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L4475-L4620), and [clearIntervalBg call-site census](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L15460-L15475).

## 4. Rebuild implications

- Model Checkpoint and Interval Tone as separate schedulers; neither is part of Android sensor acquisition.
- Snapshot the selected settings at scheduler creation if matching the original static behavior.
- Do not let a Settings store update masquerade as an active timer reconfiguration.
- Checkpoint Relative and Time-of-Day schedulers both require deterministic cancellation at stop.
- Preserve the Time-of-Day local-wall-clock calculation separately from Relative elapsed-time scheduling.
- For the native rebuild, give Interval Tone an owned timer handle and cancel it deterministically on stop. The original APK contains a stop-path clear operation, but exact same-token identity remains unresolved; do not label cancellation as either confirmed original parity or a proven original defect until the environment alias is closed.
- Keep product-only premium switches/limits out of the rebuilt UI and logic. The actual interval/tone scheduler remains part of the local recording experience.

## 5. Runtime fixtures still required

| Fixture | Action during active recording | Observe |
|---|---|---|
| Checkpoint Relative | Change enabled flag, hours and mode | Does the current timer keep its original deadline, restart, or stop? |
| Checkpoint Time of Day | Change hours/mode after first schedule | Does current target remain based on captured hours; when is the next boundary recomputed? |
| Interval Tone | Change enabled flag, seconds and type | Does callback cadence/type change immediately or remain captured? |
| Interval Tone stop | Stop recording before next cue | Does the stop-path clear target the start-created token? Does a cue still fire after stop? Record timer lifetime and whether one or multiple callbacks remain active. |
| New recording start | Start a new recording after changing Interval Tone | Is old token cleared exactly once and only one new callback active? |
| Checkpoint stop | Stop while either checkpoint scheduler is pending | Confirm both timer cancellation and Time-of-Day cancellation-flag behavior. |

Static HBC reconstruction is not a substitute for these physical-device observations.
