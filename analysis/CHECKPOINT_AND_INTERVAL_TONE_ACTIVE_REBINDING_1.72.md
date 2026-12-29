# Checkpoint and Interval Tone — active-recording reconfiguration (Android 1.72)

**Target:** original Android Sensor Logger 1.72 only.  
**Status:** static setter-to-timer path closed; checkpoint stop cleanup proven; Interval Tone start/replacement/stop token ownership is **STATIC CLOSED**. Raw HBC proves that start and stop address the same component-environment slot 77. Successful-stop cleanup is source-proven; stop-rejection behavior and physical cue timing remain runtime-open. No runtime result is claimed.  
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

### 3.3 Stop cleanup: same timer-holder identity statically closed

The earlier conclusion that no stop-time clear operation exists is withdrawn. More importantly, raw HBC now proves that start/replacement and stop use the same component-environment timer holder.

**Start-side environment resolution**

1. LoggerScreen component function #3020 creates both wrapper closures #21612 (\`runRecordingStart\`) and #21618 (\`toggleRecordingEnd\`) from the same component environment register \`r6\`.
2. Wrapper #21612 creates #30366, whose function environment is the start-generator frame; #30366 creates generator #35908.
3. In #35908, \`GetParentEnvironment r48, 1\` resolves the component environment (the parent of the #30366 frame). It is retained in #35908 frame slot 20. A nested environment is created with that same component environment as its parent and retained in frame slot 19.
4. The Interval Tone code reloads the component environment from frame slot 20. It reads an existing token from component-environment slot 77, obtains \`clearIntervalBg\` from component-environment slot 14 and clears the previous token (0x0968–0x0981). It then obtains \`setIntervalBg\` from the same slot 14, creates the callback using the nested environment, and stores the returned token to **component-environment slot 77** (0x0986–0x09ab).

The callback's nested lexical environment and the token's owner are different objects. That distinction was the source of the earlier ambiguity.

**Stop-side environment resolution**

1. Wrapper #21618 creates #30372, whose function environment is the end-generator frame; #30372 creates #35911.
2. #35911 uses \`GetParentEnvironment r7, 1\` to resolve the same component environment, then creates the end-callback environment as a child of it.
3. #38117 creates #39139 from that end-callback environment. #39139 creates the final generator #39638 with a frame environment whose parent is the end-callback environment.
4. In #39638, \`GetParentEnvironment r8, 1\` resolves the end-callback environment; \`GetEnvironment r7, r8, 1\` then walks one parent to the component environment. The cleanup reads component-environment slot 77, obtains \`clearIntervalBg\` from slot 14, calls it with that token and writes null back to slot 77 (0x035b–0x0397).

Therefore the stop path clears the exact slot written by #35908. This is a bytecode-level identity proof, not an inference from matching slot numbers. The GetParentEnvironment and GetEnvironment depth semantics used here are defined in the [Hermes bytecode opcode reference](https://p1sec.github.io/hermes-dec/opcodes_table.html).

**Static conclusion: STATIC CLOSED — start/replacement/stop target the same timer token cell.** Do not retain the earlier same-token identity PARTIAL status. A runtime test is still useful for actual background-timer cancellation timing and post-stop audible behavior.

**Failure boundary:** the #39638 clear occurs after its awaited recording-manager \`stopRecording()\` succeeds. If that Promise rejects, the end generator's catch/rethrow path bypasses this later cleanup section. Thus same-token cleanup is proven for the successful stop path, not unconditional for every failure path.

Source: [raw-HBC Interval Tone cleanup and creator audit](INTERVAL_TONE_STOP_CLEANUP_RAW_HBC_AUDIT_1.72.md), [active-recording source trace — interval timer creation](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L3345-L3385), [checkpoint callbacks registered in the recording cleanup array](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L4475-L4620), and [clearIntervalBg call-site census](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L15460-L15475).

## 4. Rebuild implications

- Model Checkpoint and Interval Tone as separate schedulers; neither is part of Android sensor acquisition.
- Snapshot the selected settings at scheduler creation if matching the original static behavior.
- Do not let a Settings store update masquerade as an active timer reconfiguration.
- Checkpoint Relative and Time-of-Day schedulers both require deterministic cancellation at stop.
- Preserve the Time-of-Day local-wall-clock calculation separately from Relative elapsed-time scheduling.
- For the native rebuild, give Interval Tone an owned timer handle and cancel it deterministically on stop. The original APK's successful-stop path clears the exact component-environment slot 77 populated by the start path. That static identity is closed; runtime cue timing and stop-rejection cleanup remain open.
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
