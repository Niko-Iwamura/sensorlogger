# Sensor Logger Android 1.72 — end-callback post-stop cleanup and resource lifetime

**Target:** original Android Sensor Logger 1.72 only  
**Branch:** inspect-original-apks  
**Scope:** user-confirmed end action, success-only teardown, cleanup callback registry, Camera Video and sampling timer, polling/event sources, Bluetooth, checkpoint timers, Meshtastic, keep-awake/proximity restoration and pending split Promise  
**Evidence:** raw Hermes bytecode cross-checked against reconstructed pseudo-source; callback producers traced in the runRecordingStart generator and LoggerScreen  
**Runtime validation:** not performed

This report follows the user-confirmed end callback beyond the local recording-manager stop call. It distinguishes (1) work that happens before stopRecording, (2) resource teardown that only happens after stopRecording resolves, and (3) asynchronous teardown callbacks which are invoked but not awaited.

The main result is that Function #39638 has no finally-style cleanup. If stopRecording rejects, the end callback rethrows before the post-stop cleanup state. That skips the registered callback array, recording-state reset, interval-tone timer cancellation and keep-awake/proximity restoration. The array includes Camera Video stop, Camera sample-interval cancellation, Battery/Brightness/Network/WiFi update disposers, Activity updates, Bluetooth scan/GATT cleanup, checkpoint timers and Meshtastic stop.

A separate success-path weakness remains: the callback array is processed with Array.forEach. The callback wrapper invokes each callback and returns its result, but forEach ignores returned Promises. Therefore asynchronous teardown is initiated but not joined by the end callback. Camera Video stop is a concrete example.

## 1. End-action generator and stop boundary

The user-confirmed end workflow is:

- End-action wrapper: HBC Function #21618 at offset 0x006b8f67.
- Inner end-action generator: HBC Function #35911 at offset 0x008ac7fb.
- User-confirmation callback: HBC Function #38117 at offset 0x00900687.
- Main async end callback: HBC Function #39638 at offset 0x0092b267, 1,152 bytes.
- Pseudo-source for Function #39638 begins around analysis/1.72-pseudo.js line 1444413.

The stopRecording call is at Function #39638 relative offsets 0x2e7–0x323. Its awaited Promise is yielded at 0x328–0x33d. The post-stop cleanup state begins at offset 0x035b (pseudo-source case 859), which is reached only after that Promise resolves.

Function #39638 exception table:

| Protected range | Catch target |
|---|---:|
| [0x0027, 0x028f) | 0x0442 |
| [0x0297, 0x029e) | 0x0442 |
| [0x02aa, 0x0333) | 0x0442 |
| [0x033f, 0x0346) | 0x0442 |
| [0x0352, 0x0436) | 0x0442 |

The stopRecording call at 0x0323 is inside [0x02aa,0x0333). The common catch block at 0x0442–0x044b stores and rethrows the exception. There is no finally block that continues through the post-stop cleanup after stopRecording rejects.

This confirms the failure boundary: every action described in section 3 and section 4 is success-only.

## 2. Work performed before stopRecording

Two cleanup operations happen before the local stop call, so they still happen if stopRecording later rejects.

### 2.1 Detach the Stream-provider handle from manager state

At Function #39638 offsets 0x2c1–0x2d7:

1. Load parent environment slot 134 into a local variable.
2. Store null into parent slot 134.

The handle was originally created by runRecordingStart (Function #35908) when it calls createStream(getStream(), callback #38111), around relative offsets 0x1539–0x1544. The returned handle is stored in slot 134.

On the successful end path, the captured local handle is later invoked with false at Function #39638 offsets 0x3c3–0x3d2. This is a Stream-provider control/subscription handle, not the native Android SensorManager subscription and not a CSV writer.

If stopRecording rejects, slot 134 has already been cleared, while the captured handle has not reached its later false invocation. This end callback does not restore the manager slot or invoke that handle on the rejection path. The exact provider-side side effect is outside the local-only rebuild scope.

### 2.2 Clear live sparkline buffers

Immediately after detaching slot 134, Function #39638 calls parent slot 110, the clearAllSparklineBuffers helper.

- Helper: HBC Function #21599.
- Pseudo-source: around 1438896–1438920.
- It deletes the keys from the shared sparkline buffer object and resets the global sparkline count.

This occurs before stopRecording, so it happens even if the local stop fails. It is UI preview-memory cleanup, not a flush of CSV buffers or a filesystem persistence operation.

### 2.3 Catalogue insertion and other pre-stop updates

The callback has already assembled the recording title, camera info, study metadata and tags, and dispatched addRecording before the local stop call. This ordering is documented separately in [RECORDING_END_CATALOGUE_COMMIT_ORDER_1.72.md](RECORDING_END_CATALOGUE_COMMIT_ORDER_1.72.md).

The callback also invokes the Watch companion update before local stop. Study/remote post-processing may run depending on settings; those are not part of local file persistence.

## 3. Post-stop cleanup — all of this is skipped if stopRecording rejects

After the awaited stopRecording Promise resolves, Function #39638 resumes at raw HBC offset 0x035b, pseudo-source case 859.

### 3.1 Cancel interval-tone timer

The end callback reads parent environment slot 77. If a handle is present, it calls clearIntervalBg(handle) and then stores null in slot 77.

The handle is created in runRecordingStart (Function #35908), pseudo-source around 1441457–1441480. If the interval-tone setting is enabled, the background interval periodically calls playIntervalTone(intervalToneType).

This is separate from the checkpoint background timers and the Camera sampling timer, which are kept in the cleanup callback array.

If stopRecording rejects, this timer is not cleared and slot 77 is not reset by the end callback.

### 3.2 Optionally play stop tone

The callback calls getAudioIndicator(ownerKey). If that helper returns true, it calls playStopTone.

This is feedback after successful local stop. It does not stop or finalize the microphone recorder; microphone finalization is handled inside the recording manager's stopAudio path.

### 3.3 Release keep-awake and proximity state

The callback invokes parent slot 145, the keepAwakeOff helper (HBC Function #21609 at offset 0x006b8bdb; pseudo-source 1440172–1440210).

Its exact logic is:

1. Always call setProximityLock(false).
2. If the proximity timeout in slot 142 exists, clear it with clearTimeout and set slot 142 to null.
3. If the setting is Off, return without calling deactivateKeepAwake.
4. For all other settings, call deactivateKeepAwake.
5. If the setting is On, return.
6. For the other modes (On & Dim and On & Black), call restoreSystemBrightnessAsync.

Thus the helper always releases the proximity lock and its timer. It deactivates keep-awake for every non-Off mode, but restores system brightness only for the modes other than Off and On.

If stopRecording rejects, this helper is not called. Proximity lock/timer cleanup, keep-awake deactivation and the conditional brightness restore are skipped by this end callback.

### 3.4 Reset recording state and Activity-module call

The successful path then:

1. Invokes a captured state callback with false (Function #39638 offsets 0x3cc–0x3d2). The minified source does not identify that callback with a stable semantic name, so it is described here as the false-state callback.
2. Sets parent slot 67's isRecording property to false (offsets 0x3d7–0x3db). This is an internal recording guard/status ref, not a filesystem operation.
3. Calls endRecordingActivity() on parent slot 17 (offsets 0x3e1–0x3eb).

The imported Activity module implements endRecordingActivity as a no-op returning undefined (pseudo-source around 1457728–1457735). Do not interpret this call as a native Android Live Activity dismissal.

If stopRecording rejects, the false-state callback is not invoked and slot 67 is not reset to false. The no-op Activity-module call is also skipped, but has no recovered platform side effect.

## 4. Registered cleanup callbacks: resources and timers

The component owns parent environment slot 132, an array of cleanup callbacks. The component initializes it as an empty array; runRecordingStart and associated setup paths add resource cleanup functions to it.

After stopRecording succeeds, Function #39638 executes the equivalent of:

    cleanupCallbacks.forEach(callback => callback())
    cleanupCallbacks = []

Raw HBC Function #39638:

| Function-relative offset | Operation |
|---:|---|
| 0x03ef–0x03f3 | Load slot 132 and its forEach method |
| 0x03f8 | Create callback wrapper Function #39863 |
| 0x03fd | Call Array.forEach |
| 0x0402–0x0406 | Replace slot 132 with a new empty array |

Function #39863 is an 11-byte wrapper at offset 0x0053e5eb. It invokes the supplied callback and returns the result. Array.forEach ignores that returned value: the end generator does not await a Promise, use Promise.all, or attach a per-callback catch around this loop.

Two important failure distinctions follow:

- If a callback throws synchronously, forEach stops at that callback. The subsequent array reset and pending-split handling are not reached; the end generator's protected range catches and rethrows.
- If a callback returns a rejected Promise, forEach does not observe or await it. The rejection is not handled by this loop.

### 4.1 Camera Video stop and Camera sampling timer

runRecordingStart (Function #35908) reads the configured camera mode using getCameraMode. For Video mode (not Images or Snapshot), it:

- invokes the supplied sendPhotos callback;
- pushes the supplied stopVideo callback into slot 132;
- creates a JavaScript setInterval using the Camera descriptor's sampleFrequencyMs;
- pushes a clearInterval callback for that timer into slot 132.

The LoggerScreen call chain supplies these functions:
- sendPhotos closure: pseudo-source around 1447923–1448154;
- stopVideo closure: pseudo-source around 1448602–1448709;
- LoggerScreen passes them into toggleRecording, which forwards them into runRecordingStart.

The Camera sample timer callback is HBC Function #38115 at offset 0x0090064f. Its async worker reaches Function #39637 at offset 0x0092b046. When the capture result contains a base64 image, it sends a recordNewData event with:
- source name camera;
- event time Date.now() multiplied by 1,000,000;
- values containing image base64 and imageFormat jpg.

The timer-clear closure is Function #38116 at offset 0x0090066f and calls clearInterval on the captured timer handle.

The stopVideo callback's inner generator is Function #38131 at offset 0x00900dd0. It reads the Camera recorder ref's current object and, when non-null, calls and awaits current.stopRecording().

The completed Camera video file is moved by the CameraView completion handler into Camera/<timestamp>.mp4; see [MEDIA_FILE_PERSISTENCE_1.72.md](MEDIA_FILE_PERSISTENCE_1.72.md).

Consequences:

- If stopRecording rejects, neither Camera callback is invoked. The Video recorder's stop callback is skipped and the Camera sample interval is not cleared by the end handler. Camera capture/sample callbacks may continue.
- If stopRecording succeeds, forEach invokes stopVideo but does not await its Promise. The end handler can proceed to clear slot 132 and finish while CameraView stop/final MP4 handling remains pending.
- The timer-clear callback is synchronous, but it is in the same success-only list. A failed local stop leaves the Camera sample interval registered.

This is a distinct camera lifecycle from the ordinary sensor CSV writer map.

### 4.2 Battery, Battery Temp, Brightness, Network and WiFi updates

In Function #35908, pseudo-source case 3054 (around 1441680–1441729):

1. Iterate the configured source names Battery, Battery Temp, Brightness, Network and WiFi.
2. Find an enabled descriptor with the matching name.
3. Call the capture module's getUpdates(name, sampleFrequencyMs, onData).
4. Push the returned disposer/callback into slot 132.

The onData closure forwards events into recordNewData. The exact return object is stored directly as a cleanup callback; this report does not assume more about its internals than the registration/disposal use visible in the call path.

If stopRecording rejects, these cleanup callbacks are not invoked by the end handler. If stop succeeds, the returned functions are invoked but their return values are not joined.

### 4.3 Activity updates

In Function #35908, pseudo-source case 3103 (around 1441742–1441777), if Activity is enabled, the manager calls recordActivityData(onData) and pushes its return value into slot 132. The onData closure builds an activity event with Date.now() * 1,000,000 and the activity value before forwarding it to recordNewData.

This disposer is skipped on stop failure and invoked without awaiting its result on success.

### 4.4 Bluetooth scan and connected-peripheral cleanup

The Bluetooth setup path in Function #35908 (pseudo-source around 1442262–1442272) pushes two functions into slot 132:

- stopScan
- disconnectAll

They are therefore success-only teardown in the end callback. The local-only rebuild still needs Bluetooth capture/disposal for parity, but this report does not expand the GATT decoding or remote peripheral protocols.

### 4.5 Checkpoint background timers

The checkpoint setup path registers cleanup functions for the background interval and its scheduler.

- The periodic checkpoint interval is created through setIntervalBg and its handle is captured; one slot-132 callback calls clearIntervalBg(handle).
- The Relative/Time-of-Day schedule helper is Function #38105 at offset 0x0090038f. Its closure tracks the current background interval and stop state. Another callback in slot 132 sets the scheduler stop flag and clears the current background interval.

These callbacks are after stopRecording succeeds. If the local stop fails, the end handler does not invoke them; the scheduled checkpoint mechanism is not stopped by this cleanup path.

### 4.6 Meshtastic streamer

The Meshtastic setup path in Function #35908 (around pseudo-source 1443200–1443220):

1. Creates a streamer using createMeshtasticStreamer and getMeshtastic.
2. If a streamer object exists, pushes a callback that calls streamer.stop() into slot 132.

This callback is skipped when stopRecording rejects. On successful stop, its returned result is invoked but not awaited by Array.forEach.

### 4.7 Other conditionally registered callbacks

The shared slot-132 array is also populated by setup paths outside the source list above, including interruption-notification and optional remote integrations. Those remote delivery behaviors are out of scope for the local-only rebuild, and are not represented here as a complete inventory. The important common lifecycle fact remains: the end generator only iterates slot 132 after the local stop Promise resolves.

## 5. Pending checkpoint/split Promise is not joined with stop

The recording manager's checkpoint wrapper is HBC Function #35909 at offset 0x008ac2f0. It stores a pending splitRecording Promise in parent slot 140 when the internal isRecording ref is true.

After successful stop, Function #39638 checks slot 140 and, if non-null, attaches:

    pendingSplit.catch(() => undefined)

Raw HBC offsets 0x040a–0x0423; pseudo-source case 1049 around 1444731–1444742.

It does not await the pending split Promise or wait for it to finish before ending. Its rejection is swallowed by the attached no-op catch.

If stopRecording rejects, execution never reaches this handler. A pending split therefore receives no catch from this end-callback path, and the callback does not coordinate or serialize completion of that split before rethrowing the stop error.

This is a concurrency/cleanup risk, not proof that a split always overlaps stop. Actual timing needs runtime instrumentation.

## 6. Success versus failure matrix

| Action | Before local stop | After stop success | If stopRecording rejects |
|---|---:|---:|---:|
| Add recording to catalogue | Yes | — | Already committed; no rollback |
| Detach Stream-provider handle from slot 134 | Yes | Invoke captured handle with false | Slot stays null; captured handle invocation skipped |
| Clear sparkline buffers | Yes | — | Already done |
| Stop active CSV writers | Inside stopRecording | — | Promise.all can partially fail |
| Stop/unload/move microphone | Inside stopRecording after CSV Promise.all | — | Not reached when CSV close rejects |
| Clear interval-tone timer slot 77 | — | Yes | Skipped; timer remains |
| Play stop tone | — | Conditional on audio indicator | Skipped |
| Release proximity/keep-awake/brightness state | — | Yes, per setting branch | Skipped |
| Call false-state callback | — | Yes | Skipped |
| Set internal isRecording=false | — | Yes | Skipped |
| Call endRecordingActivity | — | Called; imported implementation is a no-op | Skipped |
| Stop Camera Video recorder | — | Invoked; Promise ignored by forEach | Not invoked |
| Clear Camera sample interval | — | Invoked synchronously | Not invoked |
| Dispose Battery/Brightness/Network/WiFi updates | — | Invoked; return values not awaited | Not invoked |
| Dispose Activity updates | — | Invoked; return value not awaited | Not invoked |
| Stop Bluetooth scan/disconnect peripherals | — | Invoked; results not awaited | Not invoked |
| Clear checkpoint background timers | — | Invoked; results not awaited | Not invoked |
| Stop Meshtastic streamer | — | Invoked; result not awaited | Not invoked |
| Reset callback array slot 132 | — | Yes, after forEach | Not reset |
| Attach catch to pending split Promise slot 140 | — | Yes, no-op catch; not awaited | Not reached |

## 7. End-handler failure containment defects

1. **No unconditional finalizer:** all post-stop resource teardown is after the awaited stop call, not in finally.
2. **Partial pre-stop teardown:** slot 134 is cleared before stop, but its captured handle is only invoked after stop success.
3. **Callback fan-out is not joined:** callbacks are invoked with Array.forEach, and asynchronous return values are ignored.
4. **Callback failure can abort remaining teardown:** a synchronously throwing callback stops forEach; slot 132 is not reset and later pending-split handling is skipped. A rejected Promise returned by an async callback is not observed by forEach.
5. **Pending split is not awaited:** end only attaches a no-op catch after successful stop; it does not join the split Promise.
6. **Catalogue is already committed:** a failed stop can leave a catalogue entry with incomplete local outputs.

The rebuild should not reproduce these cleanup weaknesses.

## 8. Native rebuild implications

1. Use one end coordinator with explicit phases: stop acquisition, drain admitted events, stop camera/audio recorders, close every writer, cancel all timers, unsubscribe all sources, restore keep-awake/proximity/brightness state, then mark the catalogue entry complete.
2. Put cleanup in a finally-style supervisor. Attempt every cleanup even if another fails; collect and report all outcomes rather than rejecting on the first failure.
3. Await asynchronous camera/media stop and move operations. Do not invoke them inside an unobserved Array.forEach.
4. Keep camera frame sampling and camera video recording as separate resources with separate completion statuses.
5. Do not clear a stored resource handle until its cleanup function has been attempted and its result recorded.
6. Await pending checkpoint/split operations before final catalogue commit, or cancel them explicitly with a known terminal state.
7. Mark recordings Finalizing or Incomplete until all local files are checked and finalized; a catalogue insertion alone is not a completion signal.
8. Ensure keep-awake/proximity/brightness restoration runs on every end/failure path.

These are robustness recommendations for the native rebuild, not claims about original 1.72's UI behavior.

## 9. Required original-APK fixtures

- Inject a CSV writer close failure during end while Camera mode is Video; observe CameraView recording, Camera sample timer, camera output files, interval tone, proximity state, keep-awake state and UI/internal isRecording state.
- Repeat with Camera mode Images and Snapshot to confirm the Video-only stopVideo registration branch.
- End successfully with Video mode and measure whether the main end callback resolves before CameraView.stopRecording / MP4 move completes.
- Force one slot-132 callback to throw synchronously and another to return a rejected Promise; observe whether remaining callbacks run and whether slot 132 is reset.
- Fail local stop with checkpoint scheduled; inspect pending slot-140 split completion and unhandled rejection behavior.
- Verify keep-awake settings Off, On, On & Dim and On & Black: proximity lock reset, deactivateKeepAwake and brightness restoration.
- Verify interval-tone background timer stops after successful end and whether it continues after failed stop.
- Record APK SHA-256, Android build, camera/recording settings, directory inventory, file hashes, timer/callback state and UI state at each failure point.

**Static result:** end callback resource teardown is success-only; slot-132 callbacks include Camera Video stop, Camera sample timer cancellation and multiple capture-source/timer cleanups; Array.forEach does not await asynchronous cleanup results; pending split is not joined. **Runtime result:** failure injection not performed. No Kotlin implementation changed.
