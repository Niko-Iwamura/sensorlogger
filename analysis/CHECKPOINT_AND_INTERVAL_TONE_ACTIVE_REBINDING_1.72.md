# Checkpoint and Interval Tone — active-recording reconfiguration (Android 1.72)

**Target:** original Android Sensor Logger 1.72 only.  
**Status:** static setter-to-timer path closed; checkpoint stop cleanup proven; Interval Tone stop cleanup remains an unresolved defect candidate. No runtime result is claimed.  
**Scope:** local recording scheduler/audio cue behavior. Product gates on the original Settings UI are excluded from rebuild requirements.

## 1. Conclusions

| Control | What the original does when recording starts | Does a Settings change reconfigure the running timer? | Stop cleanup |
|---|---|---|---|
| Checkpoint enabled | Reads enabled flag, interval hours and scheduling mode; creates either a relative interval or a local-time self-rearming schedule. | No setter-to-active-scheduler rebind path is present in the recovered 1.72 caller trace. Treat edits as persisted state for a later start unless runtime proves otherwise. | Both scheduling branches register explicit cleanup callbacks. |
| Interval Tone enabled | Reads enabled flag, period seconds and tone type; creates a background interval whose closure captures the period and tone type. | No setter-to-active-timer rebind path is present. The callback keeps using the captured values. | The token is cleared at the next recording-start setup if a previous token exists; no corresponding cleanup callback for this token is registered in the shown recording-start cleanup list. Stop-time clearing remains unproven and is a possible original-app bug. |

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

### 3.3 Stop cleanup: unresolved defect candidate

The recording-start path explicitly adds checkpoint timer cleanup closures to the cleanup array. The Interval Tone setup instead stores its returned token in the enclosing environment and does not add a cleanup closure alongside those checkpoint callbacks.

The recovered clearIntervalBg call-site census shows the Interval Tone token being cleared at a later recording-start setup before a replacement token is installed. It does not show a stop-time clear of that token. The tone callback itself calls playIntervalTone and has no captured recording-state guard.

Static conclusion: **the recovered path does not prove that the Interval Tone timer is cancelled when recording stops.** It may continue firing until another start replaces it, or there may be an untraced external timer lifecycle. Treat it as a defect candidate, not an established runtime fact.

Source: [ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md — interval timer creation](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L3345-L3385), [checkpoint callbacks registered in the recording cleanup array](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L4475-L4620), and [clearIntervalBg call-site census](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L15460-L15475).

## 4. Rebuild implications

- Model Checkpoint and Interval Tone as separate schedulers; neither is part of Android sensor acquisition.
- Snapshot the selected settings at scheduler creation if matching the original static behavior.
- Do not let a Settings store update masquerade as an active timer reconfiguration.
- Checkpoint Relative and Time-of-Day schedulers both require deterministic cancellation at stop.
- Preserve the Time-of-Day local-wall-clock calculation separately from Relative elapsed-time scheduling.
- For a robust native rebuild, cancel Interval Tone on stop even though the recovered original start path does not show that cleanup. Label this as a deliberate lifecycle correction rather than original behavior parity.
- Keep product-only premium switches/limits out of the rebuilt UI and logic. The actual interval/tone scheduler remains part of the local recording experience.

## 5. Runtime fixtures still required

| Fixture | Action during active recording | Observe |
|---|---|---|
| Checkpoint Relative | Change enabled flag, hours and mode | Does the current timer keep its original deadline, restart, or stop? |
| Checkpoint Time of Day | Change hours/mode after first schedule | Does current target remain based on captured hours; when is the next boundary recomputed? |
| Interval Tone | Change enabled flag, seconds and type | Does callback cadence/type change immediately or remain captured? |
| Interval Tone stop | Stop recording before next cue | Does a cue still fire after stop? Record timer lifetime until next start/app process exit. |
| New recording start | Start a new recording after changing Interval Tone | Is old token cleared exactly once and only one new callback active? |
| Checkpoint stop | Stop while either checkpoint scheduler is pending | Confirm both timer cancellation and Time-of-Day cancellation-flag behavior. |

Static HBC reconstruction is not a substitute for these physical-device observations.
