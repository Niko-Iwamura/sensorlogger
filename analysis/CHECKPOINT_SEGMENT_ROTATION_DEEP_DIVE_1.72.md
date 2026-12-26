# Sensor Logger 1.72 — checkpoint and segment rotation deep dive

**Target:** original Android APK 1.72 only  
**Date:** 2026-12-25  
**Evidence:** retained 1.72 Hermes pseudo-source from Actions artifact `sensorlogger-1.72-export-analysis` (run [51320931877](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/51320931877)); native file-writer Smali trace already retained in [RECORDING_FILE_WRITER_PERSISTENCE_1.71_1.72.md](RECORDING_FILE_WRITER_PERSISTENCE_1.71_1.72.md).

This is static reverse engineering. Hermes pseudo-source is reconstructed output, not original JavaScript. No runtime checkpoint fixture was run.

## 1. Checkpoint settings and scheduling

The settings helpers establish these defaults:

| Setting | Default | Meaning |
|---|---:|---|
| `checkpoint` | `false` | Checkpoint scheduling disabled |
| `checkpointHours` | `24` | Interval in hours |
| `checkpointMode` | `Relative` | Scheduling mode |

The settings UI marks the checkpoint interval and mode controls as Pro-only. The hour value is converted to milliseconds as `hours * 60 * 60 * 1000`.

### Relative mode

When checkpointing is enabled and mode is `Relative`, the workflow registers a background interval using the configured hours converted to milliseconds. Each tick invokes the segment-split function with the current recording context. The callback catches and reports rejected split promises through the exception-capture helper.

This is elapsed-time scheduling; it does not align the checkpoint to a wall-clock hour.

### Time of Day mode

For `Time of Day`, the app calculates the next local wall-clock boundary:

1. Read the current local Date and its hour.
2. Round the configured hour interval and clamp it to at least 1.
3. Compute the next multiple of that interval after the current hour.
4. Set minutes, seconds and milliseconds to zero.
5. If the resulting delay is less than 10,000 ms, advance one more interval.
6. Schedule a one-shot background timer.
7. On firing, clear that timer, run the split, then schedule the next local boundary.

This path uses the device's local Date/hour, not UTC. DST and timezone changes can therefore affect the actual elapsed duration between Time-of-Day checkpoints. No static code here proves how the background timer behaves across process death.

Evidence:
- Setting getters/defaults: pseudo-source 573019–573125.
- UI mode labels and values: 1174062–1174090.
- Scheduling setup: 1442526–1442635.
- `scheduleNext` local boundary arithmetic: 1442594 onward.
- Timer cleanup registration: 1442635 onward.

## 2. Checkpoint state machine and conditional CSV rotation

The original checkpointRecording inner generator is HBC Function #34603, offset 0x0086c9d5; pseudo-source 933604–934029.

The earlier interpretation treated the per-source CSV Promise.all as unconditional. That missed the first state-dispatch branch and the conditional makeCurFileDir call. Raw HBC establishes two paths.

### Active-audio path

The initial state checks the current Expo Audio.Recording object at parent environment slot 14 and calls getURI().

If the URI is non-null:

1. Load parent slot 36 and call stopAudio({keepSessionActive:true}).
2. On completion, enter the next state and search enabledSensors for the exact descriptor name Microphone.
3. If Microphone is present, load parent slot 34 and call setupAudio(microphoneDescriptor).
4. setupAudio is the serialized wrapper around setupAudioInner; the latter reconfigures/prepares and starts another Expo Audio.Recording.
5. The checkpoint generator yields setupAudio, stores program state 3, and resumes after normal Promise fulfillment. The state-3 continuation branches through 0x00ee–0x00f2 to 0x025a.
6. That common continuation calls getRecordingMeta(), then makeCurFileDir(new Date()). It advances curFileDir before the next audio interval is later finalized.
7. The resumed state-2 path reaches the shared per-source CSV Promise.all and, after success, the common rewriteMetadata / Checkpoint diagnostic leg.

If the URI exists but the enabled list no longer contains Microphone, the generator falls back to makeCurFileDir and the same CSV rotation branch without reinitializing Microphone.

**Raw-HBC proof:** Function #34603 calls setupAudio at 0x01c9–0x01d1, stores program state 3 and yields at 0x01d6–0x01eb. The state dispatcher routes state 3 at 0x004c to 0x00ee. On an ordinary .next() resume, the throw/return guards at 0x00ee–0x00f2 route to the common getRecordingMeta / makeCurFileDir path at 0x025a–0x029e. That path stores state 2; state 2 then dispatches to the CSV Promise.all at 0x0115–0x0169. After it resolves, the rewriteMetadata / Checkpoint diagnostic completion is at 0x005e–0x00d0.

### No-active-audio path

If the current Audio.Recording object is absent or getURI() returns null:

1. Call getRecordingMeta().
2. Call makeCurFileDir(new Date()).
3. makeCurFileDir creates a new UTC-named directory and updates the recording manager's curFileDir closure.
4. Enter the per-source CSV writer-rotation stage.

This path changes curFileDir before the replacement CSV stream paths are constructed.

### Recording object returned to splitRecording

The same checkpoint helper supplies the segment catalogue object on both successful paths. Its manager-side getRecordingMeta closure (slot 23) builds a fresh snapshot using the current curFileDir, start time and current duration. With no active audio, it is called directly. With active audio + enabled Microphone, it is called after stopAudio and setupAudio have completed. In both cases the snapshot is created before makeCurFileDir(new Date()) (slot 32) advances the directory.

splitRecording awaits this helper and stores the resolved object into its recording-side frame before its success branch reads path and calls addRecording. The object therefore points to the segment directory just finished. The next successful checkpoint, including one with active Microphone, snapshots the newly advanced directory, so successive segment catalogue paths differ; strict path deduplication does not collapse normal segments.

Active Audio.Recording URI + enabled Microphone adds stopAudio and setupAudio before rejoining getRecordingMeta, makeCurFileDir and the shared CSV writer Promise.all. It uses the same successful segment-path progression after the audio has been finalized and restarted; its MP4 output and failure handling remain separate runtime fixtures.

### Per-source CSV rotation — shared post-directory-advance branch

The writer-rotation stage is pseudo-source 933604–934029, case 285; raw HBC Function #34603 offsets 0x0115–0x0169.

It maps enabledSensors and joins the per-source tasks through Promise.all. For each enabled sensor descriptor:

1. Derive the writer-map key from name.toLowerCase().
2. Read the active writer from the source-writer map.
3. If no writer exists, skip that source.
4. If a writer exists, invoke and await close().
5. Only after close resolves, clear the writer-map entry for that key.
6. Construct the CSV path using recordings root, the current curFileDir (already advanced by makeCurFileDir on this branch), the descriptor name with spaces removed, and .csv.
7. Create the replacement stream writer and store it in the writer map.

The path uses the descriptor's displayed name with spaces removed; the writer-map key is separately lowercased.

The native acquisition listeners are not stopped or re-registered. They continue delivering while JS rotates its file handles. Events delivered after the old writer closes and before the replacement writer is installed are dropped because onNewData returns when the writer-map entry is absent.

### Failure behavior on the CSV rotation branch

- A source close rejection prevents that source from reaching the map-clear/reopen steps.
- Promise.all rejects.
- Other source operations already launched are not cancelled and may have completed their close/reopen operations.
- There is no rollback to restore a common pre-checkpoint state.
- splitRecording catches checkpoint errors and continues segment catalogue bookkeeping.

### Metadata rewrite and Checkpoint diagnostic

The rewriteMetadata call (parent slot 39) and Checkpoint diagnostic are on the common completion leg after the per-source Promise.all resolves. The active-audio + enabled-Microphone route reaches this leg after stopAudio → setupAudio → getRecordingMeta → makeCurFileDir; it does not terminate at audio reinitialization.

Evidence:
- Active-audio URI test and stopAudio call: HBC #34603, 0x023e–0x02b8.
- makeCurFileDir branch: HBC #34603, 0x025a–0x029e.
- Microphone descriptor lookup and setupAudio call: HBC #34603, 0x0197–0x01e1.
- Per-source Promise.all: HBC #34603, 0x0115–0x0169; pseudo-source case 285.
- Checkpoint completion/rewriteMetadata: HBC #34603, 0x005e–0x00d0; pseudo-source case 94.
- Helper bindings: recording-manager Function #1994, slots 23/24/32/34/35/36/39. See [MICROPHONE_CHECKPOINT_PERSISTENCE_1.72.md](MICROPHONE_CHECKPOINT_PERSISTENCE_1.72.md).
## 3. Correction: same-path CSV truncation is not established

The shared createStreamWriter(name, path) helper is at pseudo-source 930646 onward. It opens through:

    fs.writeStream(path, "utf8", false)

The native ordinary-file implementation uses FileOutputStream(file, append), so append=false truncates an existing path. That open-mode fact remains valid.

However, the prior report incorrectly concluded that every checkpoint reopens the same current CSV path. It assumed curFileDir remained unchanged before the writer-rotation stage. The raw HBC state machine shows that on the branch that performs CSV rotation, makeCurFileDir(new Date()) is called first and updates curFileDir. The replacement writers therefore use the newly selected directory path, not the old segment's CSV path.

On the active-audio + enabled-Microphone branch, checkpoint stops/reinitializes audio and then resumes through getRecordingMeta → makeCurFileDir before executing the per-source CSV Promise.all. It is not a CSV-rotation bypass.

**Revised static conclusion:** the available 1.72 source evidence does not establish a normal checkpoint path that both (a) reopens the existing CSV at the unchanged curFileDir and (b) uses append=false. The earlier confirmed-static-CSV-truncation claim is withdrawn. The remaining CSV fixture should verify the directory transition and preserve before/after hashes for both checkpoint branches.

This correction does not remove other checkpoint risks:
- source writer-map gap and event drops during rotation;
- Promise.all partial progress and no rollback;
- split catalogue bookkeeping continuing after a caught checkpoint failure;
- microphone audio finalization and move failures, documented separately in [MICROPHONE_CHECKPOINT_PERSISTENCE_1.72.md](MICROPHONE_CHECKPOINT_PERSISTENCE_1.72.md).

Required fixtures:
- Microphone disabled/no active audio: verify new curFileDir is created before CSV replacement writers open and that old CSV files remain in the previous directory.
- Microphone enabled/active URI: verify audio stop/restart followed by common directory advance, CSV writer rotation and Metadata rewrite; compare the MP4 under each distinct segment directory.
- Active audio but no Microphone descriptor: verify fallback to makeCurFileDir and CSV rotation.
- For each case, record old/new directory paths, file hashes, source row counts and checkpoint/segment catalogue state.

Do not reproduce the earlier suspected CSV truncation as an established original defect in the rebuild contract.
## 4. Segment split and catalogue update

The 1.72 `splitRecording` function is pseudo-source 1443883–1444170. The scheduled checkpoint callback invokes this function.

The successful path is:

1. Await `recording.checkpointRecording({})`.
2. Increment the shared segment counter.
3. Append the prior segment recording's `path` to the segment-path list.
4. Generate the new segment title using `segmentTitle(counter, recording)`.
5. If a camera recorder object is present, obtain its `info()` and attach the resulting stream information to the recording object.
6. Merge the current study metadata into the segment recording object.
7. Build the new tag array from existing tags followed by configured extra tags.
8. Call `addRecording(userId, updatedRecording)`.
9. Run the subsequent segment helper. If the camera-specific branch is active, create a `Camera` directory under the current recording directory.

The segment path is recorded separately from the display title. The code increments the segment counter and adds the old path to a path list; it does not simply rename the original recording title.

### Segment title contract

The helper at pseudo-source 1443690–1443727:

- converts the segment number to text;
- left-pads it to three characters with zeroes;
- reads the location-derived title value held in closure slot 133;
- if that value is nullish, uses `Date(recording.date).toDateString()`;
- otherwise uses the location-derived value;
- returns `NNN - <value>`.

This resolves a previously open Smart Name question: the cached/geocoded location string is consumed by the segment-title helper. It does not prove that the main recording's title reducer is automatically changed; it proves the segment's title can use that location string.

Examples of the shape (not literal captured output):
- `001 - Tue Dec 22 2026` when no location name is available;
- `002 - Amsterdam` when the location closure contains that place string.

The date rendering uses JavaScript `toDateString()`, hence device/runtime locale/timezone behaviour rather than the UTC folder-name formatter.

### Checkpoint failure does not abort segment bookkeeping

The split function catches an error from its checkpoint await and sends it to the exception-capture helper. The generator then continues into the segment-counter/path/title/catalogue update path.

Therefore a failed checkpoint can still be followed by a segment catalogue update. Since checkpoint's own Promise.all may already have partially rotated other sources, the resulting state can be mixed: some sources reopened, one source still on its old writer or failed close, microphone checkpoint skipped, but segment bookkeeping continues.

This is a significant original failure-mode quirk. The catalogue update is not evidence that every source was safely checkpointed.

Evidence:
- Checkpoint await: pseudo-source 1444111–1444133.
- Exception capture and continuation into segment bookkeeping: 1443966–1444053.
- Segment counter/path/title/study/tags/catalogue update: 1443977–1444053.
- Camera directory branch: 1444078–1444099.

## 5. Per-segment sidecar files

The sibling `writePerSegmentFiles` helper at pseudo-source 1443656–1443689:

- maps the configured per-segment file descriptors;
- constructs each target beneath `recordingsRoot/curFileDir`;
- calls `fs.createFile(path, content, "utf8")`;
- awaits the group with `Promise.all`.

The run-start path prepares optional `SensorZoo.json` and `StudyMetadata.json` descriptors before invoking the helper (pseudo-source 1441187–1441363). The helper is distinct from live CSV stream opening and from Metadata.csv replacement.

The native `createFile` path is create-only: it rejects when the destination already exists. It is not a safe overwrite or append primitive. A repeated sidecar write to the same directory can therefore reject rather than update an existing file.

The no-argument post-catalogue helper in `splitRecording` is now statically resolved: it loads parent environment slot 150, which Function #3020 stores as `writePerSegmentFiles` (HBC #21613). The split invokes it in the non-Camera-directory branch after `addRecording`; the alternate branch creates the Camera directory. The helper reads the shared slot-141 descriptor list and writes `<recordingsRoot>/<curFileDir>/<name>` with create-only `fs.createFile`. `runRecordingStart` also populates that list with optional `SensorZoo.json` and `StudyMetadata.json` entries and calls the same helper. The exact slot-141 contents at split time remain unresolved because the start generator has multiple state-dependent reset/build paths; do not claim every split definitely writes both sidecars. See [CHECKPOINT_SEGMENT_SIDECAR_CALLGRAPH_1.72.md](CHECKPOINT_SEGMENT_SIDECAR_CALLGRAPH_1.72.md).

## 6. P0-B conclusions and implementation implications

| Question | 1.72 static result |
|---|---|
| Does checkpoint stop acquisition? | No; it rotates JS writers only. |
| Is the source writer map cleared before close? | No; clear occurs after close resolves. |
| Can events be dropped during rotation? | Yes; missing-map interval after close and before reopen makes `onNewData` return. |
| Is checkpoint atomic across sources? | No; Promise.all fan-out with no rollback. |
| Does microphone use the ordinary CSV checkpoint path? | Yes, after an audio stage. With an active audio URI and enabled Microphone, checkpoint runs stopAudio → setupAudio, then resumes through getRecordingMeta → makeCurFileDir → CSV Promise.all → rewriteMetadata. |
| What are default checkpoint settings? | Disabled, 24 hours, Relative. |
| What does Relative mean? | Repeated elapsed-hour interval. |
| What does Time of Day mean? | Next local wall-clock multiple of the configured hour interval. |
| Does failed checkpoint prevent segment catalogue update? | No; split catches and reports the error, then continues bookkeeping. |
| How are segment titles formed? | Three-digit index plus Smart Name/cache place if available, otherwise `toDateString()` of recording date. |
| Does checkpoint always reopen the same CSV path? | **No.** All successful paths reach makeCurFileDir before the shared CSV writer rotation. The active-audio + enabled-Microphone route reaches it after stopAudio and setupAudio. The former unconditional CSV-truncation conclusion is withdrawn. Verify both branches with original-APK directory/hash fixtures. |

### Native rebuild requirements

1. Keep acquisition running across checkpoint; only writer ownership changes.
2. Serialize callback admission and writer rotation. The original missing-writer gap drops events; decide whether to correct this rather than reproduce it.
3. Do not use Promise.all as an implicit transaction. Track per-source close/open outcomes and keep a recoverable segment state.
4. Preserve the full active-microphone sequence: stop/finalize current audio, restart capture, then advance curFileDir and rotate CSV writers. Do not terminate checkpoint handling at setupAudio or assume repeated Microphone.mp4 basenames share the same full path.
5. Model Relative and Time-of-Day scheduling separately; Time-of-Day must use local calendar boundaries and account for DST/timezone changes.
6. Keep microphone/audio finalization separate from CSV writers.
7. Preserve segment counter, path list, title, study metadata, tags and camera stream information.
8. Do not mark a segment fully persisted merely because `addRecording` ran after a caught checkpoint failure.
9. Keep create-only sidecars separate from replaceable Metadata.csv and append/truncate live streams.

## 7. Evidence anchors

- Checkpoint settings defaults/getters: `analysis/1.72-pseudo.js` 573019–573125.
- Checkpoint settings labels/options: 1174027–1174090; UI controls 1185800–1186020.
- Shared stream writer open mode: 930646–930674.
- Checkpoint writer close/reopen: 933604–934029.
- Segment sidecar writer: 1443656–1443689.
- Segment title helper: 1443690–1443727.
- Relative/Time-of-Day scheduling: 1442526–1442635.
- Split error handling and segment catalogue update: 1443883–1444170.
- Run-start sidecar descriptor construction: 1441187–1441363.
- Native writeStream/createFile semantics: [RECORDING_FILE_WRITER_PERSISTENCE_1.71_1.72.md](RECORDING_FILE_WRITER_PERSISTENCE_1.71_1.72.md).

**Scope:** This report covers 1.72 checkpoint/segment static behaviour. Runtime directory-transition, active-microphone replacement, timing, partial-close, crash-consistency and sidecar fixtures remain open. The former unconditional CSV-truncation conclusion was withdrawn. MCP remains deferred until all local recording, persistence, capture, filters, exports and UI parity work is complete.
