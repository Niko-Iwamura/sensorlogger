# Sensor Logger 1.72 — interrupted-recording recovery and metadata lifecycle

**Target:** original Android APK 1.72 only  
**Date:** 2026-12-29  
**Evidence:** original 1.72 Hermes pseudo-source from Actions artifact `sensorlogger-1.72-export-analysis`, run [51320931877](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/51320931877). Relevant pseudo-source anchors are listed below.

This is static reverse engineering. No S21 runtime fixture or crash-injection test was run.

## 1. First, define what “recovery” means

The original 1.72 routine named `recoverMissingRecordings` is **catalogue reconstruction**, not recording continuation.

It does not:
- reopen the previous CSV writers;
- append new rows to the old CSVs;
- restart sensor acquisition into the previous directory;
- repair a partial CSV row or recreate missing rows;
- validate the CSV contents or prove the tail is complete.

That matches the reported S21 behaviour: the user sees the recovered files as a past recording and starts a new recording rather than continuing the old one. The static source does not establish a user-facing “continue previous recording” workflow.

The rebuild should therefore implement recovery as **make existing data visible and preserve it**, while a new recording gets a new directory and new writers. Do not silently add resume semantics.

## 2. Exact orphan-directory discovery

The 1.72 `recoverMissingRecordings` function begins at pseudo-source 1464201.

The filesystem discovery path is:

1. Read the recordings-root directory listing (the caller supplies the listing to the recovery function).
2. Keep entries whose `type === "directory"`.
3. Map them to their `filename` values.
4. Map the current in-memory catalogue to its `recording.path` values.
5. Keep root directory names that are not already present in the catalogue.
6. For each candidate, list the candidate directory's immediate children.
7. Keep the candidate only if at least one child filename ends with the literal `.csv`.
8. If no such child exists, return no recovered entry for that directory.

Important consequences:

- The test is for an immediate child filename ending in `.csv`; it is not a recursive file walk.
- It does not require `Metadata.csv`.
- It does not require a non-zero file size.
- It does not parse a CSV header or row.
- It does not inspect whether the CSV is truncated, malformed, or missing its final buffered rows.
- A zero-byte `Accelerometer.csv` can satisfy the discovery predicate.
- A directory containing only audio/video/image files is not recovered by this sensor-CSV path.
- Existing catalogue membership is determined by path string, not by title, date, inode or content hash.

Thus the routine can recover visibility of a directory whose data is incomplete or empty, but cannot certify its integrity.

## 3. Reconstructed recording object

For each qualifying directory, the code:

1. Splits the directory name on `_`.
2. Splits the date portion on `-`.
3. Uses the date and time components to construct a JavaScript Date.
4. Adjusts the Date's minutes by subtracting `getTimezoneOffset()`.
5. Converts the adjusted Date to ISO using `toISOString()`.
6. Creates a minimal object with:
   - `path`: the directory name;
   - `date`: reconstructed ISO timestamp;
   - `tags`: initially an empty array.
7. Merges the result of `getStudyMeta` into that object.
8. If an associated recording stream session ID exists, attaches stream metadata and the recovery/stream tag branch.
9. Special-cases the `FilesReceived` directory with its corresponding tag.

The date adjustment converts the UTC-looking folder name back to an ISO timestamp despite parsing a local date-time string. It depends on the device's timezone offset at the parsed date. Invalid names/date components and DST edge cases need fixture coverage; the source does not establish a robust schema validation step before constructing the Date.

The recovery function also handles an in-memory recording object whose `recordingData` or `audioPaths` is missing by checking the audio path state and invoking the separate audio-recovery helper when applicable. That is not general recovery of camera or arbitrary media.

### Error isolation

Each orphan candidate is processed asynchronously and the candidates are joined through `Promise.all`. The per-candidate body has its own catch/log path. A failure for one directory is logged as an `error with recovery`; the code is structured to let other candidate operations proceed. The overall scan is not a transactional repair.

## 4. Interrupted-recording reporting is telemetry

The sibling `reportInterruptedRecordings` function begins at pseudo-source 1464780.

It obtains the last exit reasons through `getLastExitReasons()`. When recovered entries are available, it sends a warning-level telemetry event named:

```text
Recovered interrupted recording
```

The event's extra data contains the recovered recording paths and exit reasons. Failure to report is caught and logged as `failed to report interrupted recording`.

This is reporting/diagnostics after recovery. It is not a resume prompt, a repair operation, or proof that the CSV contents are intact.

## 5. Metadata.csv v3: exact write contract

The original metadata helpers are in the recording-engine pseudo-source:

- `writeMetadata`: 932556–932642.
- `rewriteMetadata`: 932643–932724.
- `getRecordingMeta`: 931235 onward.
- `makeCurFileDir`: 931525 onward.

Both helpers target the same `<recordingsRoot>/<curFileDir>/Metadata.csv` path and call `fs.writeFile(path, text)` without an append=true argument. The native writeFile ordinary-path implementation opens with append=false. Metadata is therefore replacement content, not an append-only event log.

The exact header is:

```csv
version,device name,recording epoch time,recording time,recording timezone,platform,appVersion,device id,sensors,sampleRateMs,standardisation,platform version
```

The single row contains, in order:

| Column | Value |
|---|---|
| version | literal `3` |
| device name | runtime model name, commas replaced by hyphens |
| recording epoch time | retained recording-start Date.getTime(), milliseconds |
| recording time | `curFileDir`, UTC `YYYY-MM-DD_HH-MM-SS` |
| recording timezone | current `Intl.DateTimeFormat().resolvedOptions().timeZone` |
| platform | literal `android` |
| appVersion | native application version |
| device id | supplied device ID |
| sensors | enabled sensor names, descriptor order, joined with `|` |
| sampleRateMs | descriptor `sampleFrequencyMs` values, same order, joined with `|` |
| standardisation | supplied standardisation value |
| platform version | `Platform.Version` |

The header ends with a newline; the data row has no final newline. Values are concatenated with literal commas rather than passed through a CSV escaping routine. The only explicit sanitization is comma-to-hyphen for the device model. This is a source quirk, not a safe CSV serialization strategy.

### Initial write versus rewrite

`writeMetadata(deviceId, enabledSensors, standardisation)` first stores those three inputs in a closure object, then builds and writes Metadata.csv.

`rewriteMetadata()` reads the cached values and rebuilds the same document. It retains the original recording-start Date and folder name, but re-resolves the timezone at rewrite time. Consequently, if the device timezone changes during a recording, the metadata row can combine the original UTC folder/start time with the new timezone identifier.

### Asynchronous failure semantics

Both helpers call `fs.writeFile` but do not await or return its Promise. Their own return value is undefined after starting the write. Therefore:
- callers cannot use the helper's returned Promise as a metadata-write completion barrier;
- a metadata write failure is not synchronously propagated through the helper's return value;
- a later stop/close does not, from this helper alone, prove Metadata.csv completed successfully.

This is materially different from the rebuild's current synchronous `File.writeText` inside stop handling.

### Call-site boundary — resolved statically

The caller trace is now documented separately in [METADATA_WRITER_CALLGRAPH_1.72.md](METADATA_WRITER_CALLGRAPH_1.72.md), using both pseudo-source and raw HBC closure-slot references.

- `writeMetadata(deviceId, enabledSensors, standardisation)` is called from the `internalStartRecording` inner generator (HBC #34606, pseudo-source case 623 around 934655). The enabled descriptors have already been normalized. The call occurs before the per-source CSV stream setup loop (case 731), and the helper does not await its `fs.writeFile` Promise.
- `rewriteMetadata()` is called from the `checkpointRecording` inner generator (HBC #34603, pseudo-source case 94 around 933649) after the shared successful checkpoint continuation: `makeCurFileDir(new Date())`, per-source close/reopen Promise.all, then metadata rewrite. Both the no-active-audio route and the active-audio + enabled-Microphone route reach it. The active-Microphone route first runs `stopAudio({keepSessionActive:true})` and `setupAudio(microphoneDescriptor)`; on normal Promise fulfillment, generator state 3 resumes through `0x00ee–0x00f2 → 0x025a` and rejoins the common directory/CSV/metadata path. See [MICROPHONE_CHECKPOINT_PERSISTENCE_1.72.md](MICROPHONE_CHECKPOINT_PERSISTENCE_1.72.md).
- The direct `stopRecording` inner generator (HBC #34604) does not load the private rewrite helper from environment slot 39 and has no direct metadata rewrite call.
- The helpers are private closures in the recording-manager factory (HBC #1994, environment slots 38 and 39); they are not methods on the returned recorder API.

This closes the **static call-site timeline**. It does not prove that the asynchronous native write succeeds, that it completes before CSV callbacks, or that a stop indirectly follows a separate checkpoint. Runtime write-failure and crash-window fixtures remain open.

## 6. Recovery and metadata are independent concerns

The recovery predicate is “at least one immediate child filename ends with the literal `.csv`”. It does not specially require Metadata.csv, but **Metadata.csv itself also matches the suffix**. No separate Metadata.csv exclusion is present in the recovered predicate.

Consequences:

- a crash after a sensor CSV is created but before metadata write can still leave a directory eligible for catalogue reconstruction;
- a directory containing only Metadata.csv also satisfies the documented suffix predicate; do not claim otherwise unless a separate source guard is found;
- a directory with one zero-byte sensor CSV and missing Metadata.csv can pass;
- Metadata.csv presence is not a data-integrity check and cannot certify that sensor rows are complete.

This is consistent with the S21 observation: recovery makes the orphan directory visible as a past recording; it does not resume it.

## 7. Native rebuild contract and safety decisions

1. On startup/catalogue refresh, enumerate orphan recording directories and recover those with at least one immediate sensor CSV child, even if Metadata.csv is absent.
2. Create a minimal catalogue entry with path/date/tags and any verified study/stream metadata.
3. Mark recovered entries as potentially incomplete unless a separate validation pass establishes integrity.
4. Never reopen recovered CSVs for append as an implicit resume feature. Original live writer opens with append=false, and the original recovery routine does not resume them.
5. Keep metadata creation/rewrite separate from recovery. Metadata is a snapshot file, not a recovery journal.
6. In the rebuild, prefer awaited atomic replacement (temp file + fsync/rename if durability is required) and propagate errors. Document this as a deliberate safety improvement over the original fire-and-forget write.
7. Use a proper CSV encoder for metadata values; preserve the 12-column schema and field order.
8. Keep device-ID provenance explicit; do not fabricate a device identifier.
9. Add a visible incomplete/recovered status or warning so users do not mistake catalogue reconstruction for repaired data.
10. Keep audio recovery separate from sensor CSV recovery.

## 8. Required fixtures

| Fixture | Expected assertion |
|---|---|
| Orphan with valid sensor CSV, no Metadata.csv | Catalogue entry reconstructed; no resume offered/attempted. |
| Orphan with zero-byte sensor CSV | Entry may be reconstructed; flagged unverified/incomplete. |
| Orphan with only Metadata.csv | The recovered suffix predicate admits it because Metadata.csv ends in `.csv`; confirm any additional caller-side filtering separately. |
| Orphan with only audio/video | Not recovered by this CSV path; audio helper tested separately. |
| Existing catalogue path | Not duplicated. |
| Multiple orphan dirs, one unreadable | Other recoveries continue; failing directory logged. |
| Invalid folder date | No crash of whole recovery scan; explicit invalid-date handling in rebuild. |
| DST/timezone boundary | Reconstructed date is checked against UTC folder stamp. |
| Metadata initial write failure | Failure is observable in rebuild; no false finalized status. |
| Metadata rewrite after timezone change | Start epoch/folder stable; timezone field follows intended policy. |
| Crash after CSV creation but before metadata | CSV directory remains discoverable. |
| Crash during partial CSV row | Catalogue recovery does not claim row repair. |

## 9. Evidence anchors

- `getRecordingMeta`: pseudo-source 931235 onward.
- `makeCurFileDir`: 931525 onward.
- `writeMetadata`: 932556–932642.
- `rewriteMetadata`: 932643–932724.
- `recoverMissingRecordings`: 1464201–1464779.
- `reportInterruptedRecordings`: 1464780–1464950.
- Existing 1.72 archive: [Actions run 51320931877](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/51320931877).

**Scope:** original Sensor Logger 1.72 local recovery and metadata only. No Kotlin implementation changes, no runtime/device validation, and no MCP work.
