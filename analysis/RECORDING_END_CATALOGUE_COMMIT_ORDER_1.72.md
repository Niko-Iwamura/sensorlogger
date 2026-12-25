# Sensor Logger Android 1.72 — recording-end catalogue insertion versus file finalization

**Target:** original Android APK 1.72 only  
**Branch:** inspect-original-apks  
**Scope:** user-confirmed end action, recording catalogue insertion, CSV/media finalization and failure propagation  
**Evidence:** raw Hermes bytecode cross-checked against pseudo-source  
**Runtime validation:** not performed

This report establishes a critical ordering fact: the normal end-recording callback inserts the current recording object into the catalogue **before** it calls the recording manager's stopRecording() method. The latter is responsible for closing the active CSV writers and finalizing microphone media. If it rejects, the catalogue insertion has already happened and the callback rethrows; no compensating removeRecording action is visible in the callback.

Therefore catalogue presence is not proof that all CSV writers closed, the microphone file was moved, or the final file set is complete.

## 1. UI confirmation path

The component creates an endRecording confirmation helper:

- HBC Function #21594
- Offset: `0x006b7fb9`
- 179 bytes; 3 parameters
- Stored in component parent environment slot 97 by Function #3020 at offset `0x004f8251`.

The helper is a confirmation/prompt wrapper. It either invokes the supplied end callback immediately (when its confirmation flag is false) or presents the confirmation UI and invokes the supplied callback from the destructive action. It is not itself the file writer or catalogue reducer.

The manager's end action is exposed as `toggleRecordingEnd`:

- HBC Function #21618, offset `0x006b8f67`, 32-byte wrapper.
- Inner generator: HBC Function #35911, offset `0x008ac7fb`, 327 bytes.
- Function #35911 creates the end-action callback and passes it through the component's endRecording helper (parent slot 97). The supplied callback is HBC Function #38117 at offset `0x00900687`; it is the UI confirmation callback boundary.
- The callback's actual async end work is HBC Function #39638 at offset `0x0092b267`, 1,152 bytes.

The following order is inside Function #39638, after the user end action has reached its callback. This is the important persistence sequence.

## 2. Catalogue entry is added before local writer shutdown

HBC Function #39638 at offset `0x0092b267` is the async end-recording workflow.

Before it reaches the local recording manager stop call, it:

1. Finishes the active stream-provider session when a recording-stream object exists. Its finish rejection has a local catch that calls captureException.
2. Applies the final title logic, including the segment counter/title helper when applicable.
3. Reads camera recorder info when a camera recorder object is present and assigns it to the recording object.
4. Merges current study metadata into the recording object.
5. Builds the tags array from the recording's tags and captured extraTags.
6. Calls the catalogue manager's `addRecording(ownerKey, recording)`.

The decisive raw HBC instruction sequence:

| Function #39638 relative offset | Instruction / operation |
|---:|---|
| `0x14c–0x156` | Load `getStudyMeta`, call it with the current recording context |
| `0x15b` | `Object.assign(recording, studyMeta)` |
| `0x16d–0x1be` | Read existing tags, default to empty, append the captured extraTags set and assign the resulting array |
| `0x1c4–0x1d6` | Load catalogue manager `addRecording`, load owner key and recording object, then call `addRecording(ownerKey, recording)` |

The reducer for addRecording is HBC Function #25687 at offset `0x0072d78d`. It inserts at the front of state.recordings unless an existing object has an exactly equal `recording.path`. The add action is a catalogue state change; it is not a filesystem close or durability barrier.

## 3. stopRecording is called only after addRecording

After the catalogue add call, Function #39638 continues through end-state bookkeeping and then invokes the recording manager's stopRecording method.

Raw HBC Function #39638:

| Function-relative offset | Instruction / operation |
|---:|---|
| `0x2e3` | Load recording manager from the captured environment |
| `0x2e7` | Read its `stopRecording` method |
| `0x2ed–0x31f` | Build stop options: `aggSamplingDiagnosisResults` and `sensorSpeeds` |
| `0x323` | Call `stopRecording(options)` |
| `0x328–0x33d` | Store the pending async state and yield the stop Promise |

The stopRecording implementation is the separately traced HBC inner generator #34604 at offset `0x0086cd03`. It performs:

1. Invoke the stored acquisition-subscription removal callback.
2. Wait 50 ms.
3. Close active per-source CSV writers through Promise.all.
4. Only after CSV writer closure succeeds, stop/unload microphone audio and move/unlink its temporary media file.
5. Continue its normal stop/diagnostic completion path.

See [STOP_FAILURE_ORDERING_AND_AUDIO_CLEANUP_1.72.md](STOP_FAILURE_ORDERING_AND_AUDIO_CLEANUP_1.72.md) for the exact inner stop order and writer-close failure behavior. The outer end callback's success-only resource teardown is separately traced in [END_CALLBACK_POST_STOP_CLEANUP_1.72.md](END_CALLBACK_POST_STOP_CLEANUP_1.72.md): failure to stop skips the callback array, timer cancellation, camera stop, polling/Bluetooth/checkpoint teardown, keep-awake/proximity restoration and recording-state reset.

The key order is therefore:

    End action callback (#39638)
      |
      +-- finish active stream provider when present
      +-- finalize recording object fields (title / camera info / study / tags)
      +-- addRecording(ownerKey, recording)          <-- catalogue entry first
      |
      +-- stopRecording(diagnostics, sensorSpeeds)   <-- local writers/media second
            |
            +-- stop acquisition subscription
            +-- wait 50 ms
            +-- close CSV writers
            +-- stop/unload/move microphone media
            +-- normal stop diagnostic

## 4. Failure behavior: catalogue insertion is not rolled back

Function #39638 has exception ranges:

- `[0x0027, 0x028f) -> catch 0x0442`
- `[0x0297, 0x029e) -> catch 0x0442`
- `[0x02aa, 0x0333) -> catch 0x0442`
- `[0x033f, 0x0346) -> catch 0x0442`
- `[0x0352, 0x0436) -> catch 0x0442`

The stopRecording invocation at `0x0323` is inside the protected range `[0x02aa,0x0333)`. The catch target is:

    0x0442: Catch
    0x0444: Mov exception state
    0x044b: Throw caught error

It rethrows the failure. There is no removeRecording action or catalogue rollback in this generator after addRecording.

### Consequence if CSV close fails

As established in [STOP_FAILURE_ORDERING_AND_AUDIO_CLEANUP_1.72.md](STOP_FAILURE_ORDERING_AND_AUDIO_CLEANUP_1.72.md), a CSV writer close rejection makes stopRecording rethrow before reaching stopAudio(). In the end workflow:

1. addRecording has already inserted the recording object into the catalogue;
2. stopRecording rejects during CSV close;
3. stopRecording does not reach microphone stop/unload/move in that invocation;
4. Function #39638 catches and rethrows;
5. the code path contains no compensating removeRecording or “mark incomplete” mutation.

Thus a recording can already have a catalogue entry when local writer/media finalization fails. The files may be incomplete, and microphone capture may remain active in its temporary cache path. The source does not prove whether a higher-level UI caller subsequently removes or annotates that entry; no such rollback is present in this end callback.

### Consequence if microphone move fails

This is a distinct case. The microphone `fs.mv` / `fs.unlink` rejection is caught internally by stopAudio, logged/captured and swallowed. The outer stopRecording can continue. That means the final stop workflow may complete even when the expected Microphone.mp4 was not moved successfully. A completed stop callback or catalogue entry is not a media-integrity assertion.

See [MEDIA_FILE_PERSISTENCE_1.72.md](MEDIA_FILE_PERSISTENCE_1.72.md), section 6.

## 5. What the catalogue does and does not mean

Catalogue insertion proves only that the app dispatched the addRecording action with the assembled recording object and that the reducer accepted it (i.e. no exact path duplicate).

It does **not** prove:

- every per-source CSV writer opened successfully;
- every pending CSV string was written;
- all CSV OutputStream.close operations succeeded;
- the last row of each CSV is complete;
- microphone MediaRecorder stopped or its temporary file moved;
- every camera file is present and valid;
- the filesystem has synchronized data to durable storage;
- interrupted recovery has validated the file contents.

The original orphan-recovery routine is a separate catalogue reconstruction path: it checks for a root directory with at least one immediate child filename ending in .csv. It does not repair files or verify integrity. If the end callback has already inserted a path, that path is already present in the catalogue and will not be considered an orphan on the ordinary path comparison alone.

## 6. Native rebuild implications

1. Separate catalogue draft/visible state from a finalized recording state.
2. Prefer to stop acquisition, drain events, close all CSV writers and finalize media before marking a recording complete.
3. If the UI needs an immediate catalogue row, mark it explicitly as Finalizing / Incomplete until every local writer/media finalizer reports an outcome.
4. On a writer-close failure, keep the catalogue entry but attach a visible failure state and preserve all remaining recovery handles; do not silently treat it as complete.
5. Always attempt microphone and camera cleanup independently of CSV close success; use structured finalization that collects every failure instead of allowing one Promise.all rejection to skip later media cleanup.
6. Verify media destination existence, byte size and container validity after move. Do not equate stopAudio Promise resolution with successful media persistence.
7. Do not use the recovery scanner as an integrity checker. Keep recovered/incomplete status distinct from a normal finalized recording.
8. Preserve the original's title, tag, stream and study metadata fields, but make local persistence completion explicit.

These are rebuild safety recommendations. They do not claim original 1.72 shows a finalization status UI.

## 7. Source anchors

| Behavior | Evidence |
|---|---|
| End confirmation helper | HBC Function #21594 at `0x006b7fb9`; component parent slot 97 |
| End-action wrapper | HBC Function #21618 at `0x006b8f67` |
| End-action inner generator | HBC Function #35911 at `0x008ac7fb`; invokes endRecording confirmation helper |
| User-confirmed end callback | HBC Function #38117 at `0x00900687`; passed to parent endRecording helper from #35911 |
| Catalogue assembly and add | HBC Function #39638 at `0x0092b267`; study/tags at `0x014c–0x01be`, addRecording at `0x01c4–0x01d6` |
| Local recording-manager stop call | HBC Function #39638 at `0x0092b267`; stopRecording call at `0x02e7–0x0323` |
| End callback exception target | HBC Function #39638 catch target `0x0442–0x044b`; rethrows |
| addRecording reducer | HBC Function #25687 at `0x0072d78d` |
| Stop writer/audio ordering | [STOP_FAILURE_ORDERING_AND_AUDIO_CLEANUP_1.72.md](STOP_FAILURE_ORDERING_AND_AUDIO_CLEANUP_1.72.md) |
| Metadata object fields | [RECORDING_FILE_WRITER_PERSISTENCE_1.71_1.72.md](RECORDING_FILE_WRITER_PERSISTENCE_1.71_1.72.md), section 4A |

**Static result:** in the user-confirmed end callback, catalogue insertion precedes the call to local stopRecording; a stop rejection is rethrown with no rollback in this callback. **Runtime result:** failure injection not performed. No Kotlin implementation changed.
