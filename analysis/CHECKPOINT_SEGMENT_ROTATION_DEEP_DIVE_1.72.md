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

## 2. Exact per-source checkpoint sequence

The original recording engine's `checkpointRecording` is pseudo-source 933604–934029.

It maps over `enabledSensors` and joins the per-source asynchronous operations with `Promise.all`.

For each enabled sensor descriptor:

1. Derive the writer-map key from `name.toLowerCase()`.
2. Read the active writer from the source-writer map.
3. If there is no writer, skip that source.
4. If a writer exists, invoke and await its `close()`.
5. **Only after close resolves**, clear the writer-map entry for that key.
6. Construct the CSV path from the recordings root, current `curFileDir`, the descriptor name with spaces removed, and `.csv`.
7. Create a replacement stream writer and store it in the writer map.

The path uses the descriptor's displayed name with spaces removed; the writer-map key is separately lowercased. Do not assume the path's case matches the map key.

This is a writer-only checkpoint. The function does not stop or re-register Android sensor listeners. The native acquisition pipeline continues while JS rotates the file handles.

### Important correction to the earlier lifecycle summary

The earlier report described the writer-map entry as being cleared before awaiting close. The 1.72 pseudo-source shows the opposite for checkpoint:

- the current writer is looked up and its `close()` is awaited first;
- after that await succeeds, the map entry is set to undefined;
- the replacement writer is then created and assigned.

The no-writer interval therefore begins **after the old writer's close resolves and before the replacement is installed**, not before close begins.

The JS event handler returns immediately when the writer-map entry is absent. Events delivered in that close-to-reopen gap are dropped for that source; they are not queued for replay.

### Checkpoint failure behaviour

The per-source operations are launched by `enabledSensors.map(...)` and joined through `Promise.all`.

- A source close rejection prevents that source from reaching the map-clear/reopen steps.
- The aggregate rejects.
- Other source operations already launched are not cancelled and may have completed their close/reopen operations.
- There is no rollback to restore a common pre-checkpoint state.
- The microphone checkpoint path is reached only after the sensor `Promise.all` succeeds. A sensor-side rejection therefore skips the microphone checkpoint helper.

This is a partial-progress failure model, not an atomic checkpoint transaction.

### Microphone is separate

After the sensor-writer Promise.all succeeds, the function searches `enabledSensors` for `Microphone` and calls the audio-specific checkpoint helper. Microphone data is not handled by the ordinary per-sensor CSV writer map.

After successful work, the recorder emits a `Checkpoint` diagnostic with duration information. That diagnostic is not a durable commit record.

Evidence:
- Per-source close, map clear and reopen: pseudo-source 933604–933875.
- Microphone lookup/helper: 933875–933970.
- Checkpoint diagnostic and function completion: 933604–934029.

## 3. Confirmed static data-loss defect: checkpoint reopens the same CSV with append=false

The source-level call chain exposes a potentially destructive inconsistency that must be fixture-tested before rebuild semantics are finalized.

The shared `createStreamWriter(name, path)` helper is at pseudo-source 930646 onward. It opens the path through:

```js
fs.writeStream(path, "utf8", false)
```

The native ReactNativeBlobUtil Smali trace in [RECORDING_FILE_WRITER_PERSISTENCE_1.71_1.72.md](RECORDING_FILE_WRITER_PERSISTENCE_1.71_1.72.md) establishes that the third argument is the append flag and false opens an ordinary path with truncation semantics.

The checkpoint path construction uses the same visible components as the initial per-source file path:

```text
recordingsRoot / curFileDir / (sensor.name with spaces removed) .csv
```

The checkpoint closure invokes the stream-writer factory after closing the current writer. No append=true argument is visible in this call path.

**Static conclusion:** the checkpoint closure resolves its writer factory to the same `createStreamWriter` helper (closure slot 22) used by the recorder engine. It resolves the path components to the same recordings root and `curFileDir` closure value used for the active writer. The recorder engine assigns `curFileDir` during `makeCurFileDir`; no later assignment to that closure value appears in the inspected recording-engine source. The sensor name transformation and `.csv` suffix also match the initial writer path.

Therefore the checkpoint replacement opens the **same existing CSV path** with append=false. The native stream implementation opens ordinary local paths with `FileOutputStream(file, false)`, which truncates the file. The old writer has just been closed, so this is not merely a race with an open descriptor: the replacement open is statically destructive to the existing CSV content.

The scheduled split calls `checkpointRecording({})` before its segment bookkeeping. The visible source does not create or switch to a new `curFileDir` before that call. The best-supported conclusion is that a scheduled checkpoint truncates each successfully reopened sensor CSV, losing rows recorded before the checkpoint. This is an **original 1.72 defect**, not a rebuild requirement to reproduce.

A runtime fixture remains valuable to verify the user-visible file effect on the target device, but the static open-mode/path chain is now sufficiently specific to treat same-path truncation as the source-level result.

Required fixture:
- Record a known row sequence before a checkpoint.
- Trigger one Relative checkpoint and one Time-of-Day checkpoint.
- Inspect the original CSV immediately before and after each checkpoint.
- Compare file inode/path, size, header and pre-checkpoint rows.
- Confirm whether the replacement stream targets the same path or a newly selected segment path.
- Repeat with two sources and with one source close failure.

Until that fixture resolves the contradiction, a rebuild must not copy the apparent truncate-on-checkpoint behaviour without an explicit compatibility decision.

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
| Does microphone use the same CSV path? | No; separate audio checkpoint helper after sensor Promise.all. |
| What are default checkpoint settings? | Disabled, 24 hours, Relative. |
| What does Relative mean? | Repeated elapsed-hour interval. |
| What does Time of Day mean? | Next local wall-clock multiple of the configured hour interval. |
| Does failed checkpoint prevent segment catalogue update? | No; split catches and reports the error, then continues bookkeeping. |
| How are segment titles formed? | Three-digit index plus Smart Name/cache place if available, otherwise `toDateString()` of recording date. |
| Is checkpoint reopen append-safe? | **Confirmed static defect:** the checkpoint reopens the same CSV path with append=false, so prior rows are truncated. Original-APK runtime fixture still recommended to confirm the observable file result. |

### Native rebuild requirements

1. Keep acquisition running across checkpoint; only writer ownership changes.
2. Serialize callback admission and writer rotation. The original missing-writer gap drops events; decide whether to correct this rather than reproduce it.
3. Do not use Promise.all as an implicit transaction. Track per-source close/open outcomes and keep a recoverable segment state.
4. Resolve the append/truncate contradiction before implementing checkpoint file semantics.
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

**Scope:** This report covers 1.72 checkpoint/segment static behaviour. Runtime truncation, timing, partial-close, crash consistency and sidecar collision fixtures remain open. MCP remains deferred until all local recording, persistence, capture, filters, exports and UI parity work is complete.
