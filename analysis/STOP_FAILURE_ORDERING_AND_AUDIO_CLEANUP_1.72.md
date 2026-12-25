# Sensor Logger Android 1.72 — stop failure ordering and microphone cleanup dependency

**Target:** original Android APK 1.72 only  
**Branch:** inspect-original-apks  
**Scope:** stopRecording ordering, sensor subscription removal, source CSV writer close aggregation, microphone stopAudio and failure propagation  
**Evidence:** raw Hermes bytecode cross-checked against reconstructed pseudo-source  
**Runtime validation:** not performed

This report documents a high-impact stop-path dependency: the recorder removes/stops its sensor subscription first, waits 50 ms, then closes all active per-source CSV writers through Promise.all. The microphone MediaRecorder is stopped and its file moved only after that aggregate succeeds. A rejected CSV writer close therefore prevents the normal stopRecording path from reaching microphone finalization. The generator propagates the error; it does not continue to stopAudio.

This is a static control-flow finding. It does not prove that a particular Android filesystem will produce a close failure or that no unrelated lifecycle callback could later release the MediaRecorder.

## 1. Relevant HBC functions and offsets

| Function | HBC ID | Offset | Role |
|---|---:|---:|---|
| recording manager stopRecording wrapper | #16117 | 0x006198de | Public async stop method |
| stopRecording inner async generator | #34604 | 0x0086cd03 | Ordered shutdown generator |
| per-source async close callback wrapper | #37538 | 0x008e969b | Creates the per-key async generator |
| per-source close callback generator | #38939 | 0x0091792c | Loads writer by key, clears map entry, calls close() and awaits it |
| per-source close callback inner generator | #39558 | 0x0092796f | Performs writer-map lookup, clears entry and calls writer.close() |
| 50 ms timer executor | #37537 | 0x008e9683 | Resolves the grace-period Promise |

The decisive raw HBC disassembly for Function #34604 is in `analysis/1.72.hasm`, Function #34604 at offset `0x0086cd03` (the retained extracted listing begins around line 1431732). The corresponding pseudo-source is `analysis/1.72-pseudo.js`, `stopRecording` beginning at line 934030.

The decompiler-generated pseudo-source is navigational; raw HBC instruction offsets are the primary evidence for the ordering.

## 2. Phase 1 — invoke the sensor subscription removal callback

On the first invocation, the generator initializes its local stop-state and loads its captured callback from parent environment slot 41.

Raw HBC Function #34604:

- `0x1fa–0x208`: obtains/creates the nested environment used by the Promise executor;
- `0x224`: loads the stored removal callback from parent environment slot 41;
- `0x228`: invokes that callback;
- `0x22c–0x240`: constructs the Promise and the 50 ms timer executor;
- `0x244–0x25d`: stores the pending state and yields the Promise.

The timer executor is Function #37537 at offset `0x008e9683`. Its pseudo-source uses:

    setTimeout(resolve, 50)

The subscription removal callback is the bridge object returned by the sensor adapter. Its `remove()` path invokes native sensor stop and schedules React Native `data` listener removal 50 ms later. The recording engine then independently waits on this 50 ms timer before starting writer closure.

The resulting intent is to give the native final-batch/event-listener path a short grace period before source CSV writers are closed. It is not a formal queue-drain/join barrier.

See [RECORDING_START_STOP_ADMISSION_1.72.md](RECORDING_START_STOP_ADMISSION_1.72.md) for the bridge remove and native final-batch order.

## 3. Phase 2 — close all CSV writers with Promise.all

After the 50 ms Promise resolves, Function #34604 enters the writer-close phase.

Raw HBC Function #34604:

- `0x17b–0x1a5`: obtains global Promise/Object, loads the active writer map from parent environment slot 17, enumerates Object.keys(writerMap) and obtains .map;
- `0x1aa`: creates per-source async callback Function #37538;
- `0x1af`: maps the writer keys to close tasks;
- `0x1b4`: calls Promise.all on those tasks;
- `0x1b9–0x1ce`: stores the pending state and yields the aggregate Promise.

The per-source async callback wrapper is Function #37538 at offset `0x008e969b`; it creates generator #38939 at `0x0091792c`, whose inner generator is #39558 at `0x0092796f`. The innermost raw HBC (`0x5f–0xad`) loads the writer by key, clears the map entry, calls `close()` and yields its Promise. The corresponding pseudo-source is nested inside the stopRecording listing around lines 934170 onward. The callback does:

    writer = writerMap[key]
    if (writer === undefined):
        return
    writerMap[key] = undefined
    await writer.close()

The writer-map entry is therefore cleared **before** the close Promise resolves. If close rejects, the active map no longer holds that writer object under the source key.

Native close has a second non-retryable boundary: ReactNativeBlobUtil.closeStream removes the stream UUID from its native registry before calling OutputStream.close(). That native close order is documented in [RECORDING_FILE_WRITER_PERSISTENCE_1.71_1.72.md](RECORDING_FILE_WRITER_PERSISTENCE_1.71_1.72.md). Combining both layers means a failed close can leave neither the JS writer map nor the native UUID map holding a retryable handle.

### Promise.all failure semantics

All per-source tasks are started by Array.map before Promise.all is awaited.

- If every close resolves, the generator continues to the audio cleanup phase.
- If one close rejects, Promise.all rejects.
- Promise.all does not cancel sibling close tasks already started; some other source writers may still finish closing.
- There is no rollback that reinstalls the cleared writer-map entries.
- The generator's exception handler rethrows the rejection; it does not continue into the following audio cleanup phase.

This is a partial-progress shutdown, not an all-or-nothing transaction.

## 4. Phase 3 — microphone finalization is downstream of successful CSV closure

Only after the CSV Promise.all resolves does the stop generator reach its subsequent state.

Raw HBC Function #34604:

- `0x7b–0x85`: loads the current Expo Audio.Recording object from parent environment slot 14 and tests whether it exists;
- `0x89–0x9b`: invokes `getURI()` and checks for a non-null URI;
- if the URI is non-null, branch to `0x132`;
- `0x132–0x13c`: loads parent environment slot 36 (`stopAudio`) and calls it;
- `0x140–0x155`: stores the pending state and yields the audio-finalization Promise.

The stopAudio helper is HBC Function #16124, with its async generator body in Function #34609 at offset `0x0086de3f`. It obtains the temporary URI/final Microphone path, calls stopAndUnloadAsync, and moves or unlinks the temporary file according to the audioFileEnabled/discardAudio settings. See [MEDIA_FILE_PERSISTENCE_1.72.md](MEDIA_FILE_PERSISTENCE_1.72.md) and [MICROPHONE_CHECKPOINT_PERSISTENCE_1.72.md](MICROPHONE_CHECKPOINT_PERSISTENCE_1.72.md).

If no active Audio.Recording URI exists, the generator skips stopAudio and proceeds directly to recording metadata/diagnostic completion.

### Separate media-move failure: stopAudio can resolve without a saved MP4

Do not confuse the CSV-close rejection above with a later microphone filesystem failure. The inner stopAudio generator has its own catch ranges around fs.mv and fs.unlink; the catch calls captureException, logs the error and completes its generator with undefined rather than propagating that media-file operation failure. Consequently, when CSV closes succeed but the audio move fails, the outer stopRecording generator can still continue to its normal completion/Stopped diagnostic. See [MEDIA_FILE_PERSISTENCE_1.72.md](MEDIA_FILE_PERSISTENCE_1.72.md), section 6.

The two failure boundaries therefore differ:

| Failure | Stop behavior |
|---|---|
| CSV writer close rejects | stopRecording rethrows before stopAudio; microphone cleanup is skipped in this invocation. |
| stopAudio fs.mv / fs.unlink rejects | stopAudio captures/logs and resolves; outer stop can continue, but media persistence/removal is not guaranteed. |

### Consequence if a CSV close rejects

The control-flow dependency is:

    stopRecording()
      |
      +-- subscription.remove()
      |     +-- native sensor acquisition stop
      |     +-- schedule JS listener removal after 50 ms
      |
      +-- await 50 ms grace period
      |
      +-- await Promise.all(active CSV writer closes)
      |     |
      |     +-- any rejection -> generator catch/rethrow
      |                         |
      |                         +-- stopAudio() is not reached
      |
      +-- if Audio.Recording URI exists:
      |     await stopAudio()
      |       +-- stopAndUnloadAsync()
      |       +-- move temporary audio to Microphone.<extension>
      |
      +-- getRecordingMeta()
      +-- capture "Stopped recording" diagnostic

Thus, when a source CSV writer close rejects, the normal stopRecording flow has already requested native sensor shutdown but has not yet stopped/unloaded the Expo Audio.Recording object. The audio MediaRecorder may continue recording to its temporary cache file, rather than being moved to the recording directory. The stop operation itself rejects, and its normal "Stopped recording" diagnostic is not reached.

This is the most consequential static conclusion in this report. It creates a possible orphaned active recorder/temp file when a CSV close failure occurs.

The exact status of the UI, any outer caller recovery and any later Expo recorder cleanup are outside this function's local control flow and require separate tracing or runtime fixtures. Do not claim that the file is necessarily lost: the temporary file may remain, may later be recoverable if audioPaths metadata survives, or may be cleaned up elsewhere. The proven fact is that this stopRecording invocation does not reach stopAudio after the writer Promise.all rejection.

## 5. Exception propagation evidence

Function #34604 declares exception handlers for the awaited async phases. They all target the common catch block at function-relative offset `0x27b`:

    0x27b: Catch r5
    0x27d: StoreNPToEnvironment state
    0x284: Throw r5

The raw HBC exception table includes ranges covering the writer Promise.all path (`0x1e3–0x24f`) and the audio stop path (`0x132–0x14b`), all targeting `0x27b`. The catch block rethrows; it does not issue a compensating stopAudio call or close remaining resources in a finally block.

The catch behavior is therefore not a “log and continue” path in this generator.

## 6. What the outer end callback skips after this rejection

The stopRecording rejection propagates to the user-confirmed end callback Function #39638, whose common catch rethrows. The success-only end cleanup is now traced in [END_CALLBACK_POST_STOP_CLEANUP_1.72.md](END_CALLBACK_POST_STOP_CLEANUP_1.72.md).

In particular, after a CSV close rejection:
- the earlier catalogue add remains dispatched; no rollback is present in the end callback;
- the interval-tone timer is not cleared;
- keep-awake/proximity/brightness restoration is not run;
- the false-state callback and internal isRecording=false assignment are skipped;
- the slot-132 cleanup array is not iterated or reset, so Camera Video stop, Camera sample timer cancellation, Battery/Brightness/Network/WiFi and Activity disposers, Bluetooth teardown, checkpoint timers and Meshtastic stop are skipped;
- pending split Promise slot 140 does not receive the later no-op catch.

This is why the writer-close error is not merely a failed CSV file operation: it bypasses a larger group of resource teardown and UI-state reset operations.

## 7. Rebuild implications

1. Stop must quiesce sensor producers and stop/unload microphone independently of CSV close success. Cleanup should be in a finally-style phase or a structured supervisor that always attempts all source finalizers.
2. Keep the primary failure and cleanup failures separately. A CSV close failure should not prevent audio stop/unload/move from being attempted.
3. Do not mark the recording fully finalized while any source writer or media recorder remains unresolved.
4. Retain failed writer handles in a recoverable error registry; do not clear them irreversibly before close succeeds.
5. Keep the JS/native grace-period intent, but replace a fixed delay with an explicit event-dispatch drain/barrier where the native platform permits it.
6. On audio move failure, preserve the temporary source and record its recovery metadata; do not silently delete it.
7. Make interrupted recovery recognize pending audio paths even when one sensor CSV close failed, and surface the recording as incomplete.

These are safety improvements for the native rebuild, not claims about the original implementation.

## 8. Required original-APK fixtures

- Inject or provoke a CSV OutputStream.close failure while Microphone recording is active; confirm stopAudio is not called by this stop generator.
- Record whether the MediaRecorder remains active, whether its cache temp file grows, and whether a later lifecycle callback stops/releases it.
- Inspect recordingData.audioPaths retention and whether recoverAudio can subsequently move the file.
- Fail one writer close while other source closes succeed; inventory writer handles and output files afterward.
- Repeat with microphone disabled to isolate CSV stop behavior.
- Record APK SHA-256, Android build, enabled descriptors, audio quality, exact operation sequence, file paths/sizes/hashes and error/diagnostic output.

A device test may be difficult without a controlled fault-injection setup. Static evidence nevertheless establishes the ordering and skipped cleanup path.

## 9. Source anchors

| Evidence | Anchor |
|---|---|
| Stop generator | HBC Function #34604, offset 0x0086cd03; pseudo-source 934030 onward |
| 50 ms Promise and subscription remove | HBC #34604 raw offsets 0x1fa–0x25d; timer executor #37537 at 0x008e9683 |
| Writer-map Promise.all | HBC #34604 raw offsets 0x17b–0x1ce |
| Per-source close callback wrapper / generator | HBC #37538 at 0x008e969b → #38939 at 0x0091792c → #39558 at 0x0092796f; innermost body looks up writer, clears entry, calls close() and awaits it |
| Current Audio.Recording URI check | HBC #34604 raw offsets 0x07b–0x09b |
| stopAudio call | HBC #34604 raw offsets 0x132–0x14b |
| stopAudio implementation | HBC Function #16124 and inner Function #34609 at 0x0086de3f; pseudo-source 932254–932555 |
| Native close removes UUID before OutputStream.close | [RECORDING_FILE_WRITER_PERSISTENCE_1.71_1.72.md](RECORDING_FILE_WRITER_PERSISTENCE_1.71_1.72.md) |
| MediaRecorder and recovery | [MEDIA_FILE_PERSISTENCE_1.72.md](MEDIA_FILE_PERSISTENCE_1.72.md) |

**Static result:** sensor subscription removal and the 50 ms grace period precede CSV close; microphone stop/unload/move follows only if the CSV Promise.all succeeds. A CSV close rejection is rethrown before audio finalization. **Runtime result:** failure injection not performed. No Kotlin implementation changed.
