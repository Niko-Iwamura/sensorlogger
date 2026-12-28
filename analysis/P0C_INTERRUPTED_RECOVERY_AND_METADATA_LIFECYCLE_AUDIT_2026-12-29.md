# P0-C — interrupted recovery and metadata lifecycle audit

**Date:** 2026-12-29  
**Original target:** Sensor Logger Android 1.72 only  
**Original evidence branch:** `inspect-original-apks`  
**Implementation inspected:** `rebuild-v3.1-parity` at `d28b7652ba46206b1055bdd71fa0a075ecd77a9b`  
**Scope:** orphan-directory discovery, catalogue reconstruction, Metadata.csv timing and failure visibility  
**Result:** static source-to-rebuild audit; no Kotlin implementation changes and no original-device/crash validation.

## Executive result

P0-C contains two concrete rebuild gaps and two documentation corrections:

1. **Recovery predicate mismatch:** original 1.72 reconstructs catalogue entries for uncatalogued root directories with at least one immediate child filename ending in `.csv`. It does not require Metadata.csv, a nonzero file or a parseable row. The rebuild's `RecordingsRepository.list()` instead excludes every directory without Metadata.csv.
2. **Metadata timing mismatch:** original 1.72 starts an initial Metadata.csv write from `internalStartRecording` after descriptor normalization and before the source CSV writer loop; it also rewrites Metadata.csv after each successful checkpoint's shared CSV-rotation continuation (including the active-Microphone route). Direct stop has no direct rewrite call. The rebuild currently calls `writeMetadata` only from `stopRecording()`, so a process death before stop leaves CSV files but no Metadata.csv.
3. **Stale metadata call-graph statement:** two old reports described active-audio + enabled-Microphone checkpoints as bypassing both CSV rotation and metadata rewrite. That is inconsistent with the raw-HBC state-3 normal-resume trace corrected in the checkpoint reports. Both branches reach the shared metadata/directory/CSV/metadata-rewrite continuation.
4. **Recovery predicate documentation contradiction:** the existing recovery report says that a Metadata.csv-only directory does not pass, despite describing the predicate as any immediate child ending in `.csv`. Since `Metadata.csv` itself has the suffix `.csv`, it satisfies the stated predicate unless the source contains an additional explicit exclusion. The recovered call-path description contains no such exclusion. The false negative claim and fixture will be corrected; a device/controlled source fixture can confirm any unexpected caller-side filtering.

**P0-C remains OPEN.** The rebuild needs a recovery policy that makes eligible data visible while truthfully marking it incomplete; it must not pretend to repair rows or resume acquisition.

## 1. Original 1.72 orphan-directory recovery contract

The original `recoverMissingRecordings` routine begins at pseudo-source 1464201.

The recovered discovery path is:

1. Read the root recordings-directory listing supplied by the caller.
2. Keep directory entries.
3. Compare their path/name against existing in-memory `recording.path` values.
4. For each directory not already in the catalogue, list its immediate children.
5. Keep it when at least one immediate child filename ends with the literal `.csv`.
6. Reconstruct a minimal catalogue object from the folder name and merge any study/stream metadata the routine can resolve.

The test is **immediate-child filename suffix**, not a recursive walk. The routine does not require:
- a Metadata.csv file specifically;
- a nonzero child-file size;
- a valid CSV header or data row;
- a complete last row or an integrity/hash check;
- successful writer close or a prior stop callback.

A zero-byte `Accelerometer.csv` therefore satisfies the documented predicate. A media-only directory with no immediate `.csv` child does not satisfy this sensor-CSV route. Existing catalogue membership is path-based.

### 1.1 Important correction: Metadata.csv is itself a .csv child

The earlier wording in this report said that a directory containing only Metadata.csv did not pass. That statement does not follow from the recovered predicate: `Metadata.csv` ends in `.csv`. No separate exclusion of that filename is present in the documented condition.

**Corrected interpretation:** a directory containing only Metadata.csv also satisfies the recovered suffix predicate, unless a caller-side or additional HBC guard outside the retained description excludes it. The correct fixture assertion is therefore that the immediate-child suffix condition is honored—including this edge—not that Metadata.csv is excluded.

This is a documentation correction, not a claim that Metadata.csv proves sensor data exists. The recovery routine does not validate file contents or integrity.

### 1.2 Reconstructed object and semantics

For each qualifying candidate, the routine derives a date from the UTC-looking folder name, adjusts a JavaScript Date using the device's timezone offset, and creates a minimal object with:
- `path`: directory name;
- `date`: reconstructed ISO timestamp;
- `tags`: initially empty.

It merges study metadata and any associated stream-session metadata it can resolve. A separate audio helper may move a known temporary audio file when the relevant audioPaths information exists; this is not general video/media discovery.

Per-candidate errors are caught/logged so one unreadable directory does not necessarily abort all candidates.

**Recovery is catalogue reconstruction only.** It does not reopen old CSV writers, resume sensor acquisition, repair a truncated row, recreate missing rows, validate a CSV tail or prove durability. The reported S21 behavior—old data remains a past recording and a new recording starts—is consistent with this source contract.

Primary source report: [INTERRUPTED_RECOVERY_AND_METADATA_LIFECYCLE_1.72.md](INTERRUPTED_RECOVERY_AND_METADATA_LIFECYCLE_1.72.md).

## 2. Original Metadata.csv v3 lifecycle

Metadata helpers are private closures in recording-manager factory HBC Function #1994:

| Parent environment slot | Helper | HBC function |
|---:|---|---:|
| 38 | `writeMetadata` | #16125 |
| 39 | `rewriteMetadata` | #16126 |

### 2.1 Initial write

The initial call is from `internalStartRecording`:
- manager wrapper HBC #16121;
- inner generator HBC #34606;
- call around pseudo-source 934655, case 623.

The order is:

1. Build/normalize the enabled descriptor list.
2. Call `writeMetadata(deviceId, enabledSensors, standardisation)`.
3. Perform microphone-specific setup.
4. Enter the ordinary per-source CSV stream setup loop (case 731).

The helper caches the device ID, descriptors and standardisation inputs, then builds the v3 file at:

`<recordingsRoot>/<curFileDir>/Metadata.csv`

The 12-column header is:

```csv
version,device name,recording epoch time,recording time,recording timezone,platform,appVersion,device id,sensors,sampleRateMs,standardisation,platform version
```

The header has a final newline; the one data row does not. The original source concatenates values with literal commas rather than using a general CSV encoder; device model commas are replaced with hyphens. This is an observed source quirk, not a recommended implementation.

### 2.2 Checkpoint rewrite

The checkpoint generator is HBC #34603. It loads private closure slot 39 and invokes `rewriteMetadata()` on the common successful completion leg after the per-source CSV Promise.all resolves.

The corrected branch order is:

- No active audio URI: `getRecordingMeta → makeCurFileDir → CSV Promise.all → rewriteMetadata`.
- Active URI + enabled Microphone: `stopAudio → setupAudio`; after normal setupAudio Promise fulfillment, state-3 resumes through `0x00ee–0x00f2 → 0x025a`, then `getRecordingMeta → makeCurFileDir → CSV Promise.all → rewriteMetadata`.
- Active URI but no enabled Microphone descriptor: falls through to the same common metadata/directory/CSV path without reinitializing Microphone.

The active-Microphone path is **not** a terminal audio-only path. See the corrected raw-HBC report [MICROPHONE_CHECKPOINT_PERSISTENCE_1.72.md](MICROPHONE_CHECKPOINT_PERSISTENCE_1.72.md) and [P0-B contract](P0B_CHECKPOINT_SEGMENT_REBUILD_CONTRACT_2026-12-29.md).

The rewrite helper retains the original recording-start Date and cached descriptors/standardisation, but re-resolves the timezone at rewrite time. A timezone change during a recording can therefore change the timezone field while the start epoch/folder name remain stable.

### 2.3 Direct stop does not rewrite Metadata.csv

The direct stop generator is HBC #34604 (offset 0x0086cd03, pseudo-source 934030 onward). It closes active writer-map entries and proceeds through audio/stop handling; it does not load private environment slot 39 and contains no direct `rewriteMetadata()` call.

Do not infer that direct stop performs a Metadata rewrite. An earlier explicit checkpoint is a distinct event.

### 2.4 Asynchronous write semantics

Both metadata helpers invoke `fs.writeFile(path, text)` without awaiting or returning its Promise. Their return value is undefined after starting the write. Therefore:
- metadata write completion is not a barrier before later writer setup/checkpoint continuation;
- a metadata write failure is not synchronously propagated through the helper's return value;
- a successful stop callback alone is not proof that the fire-and-forget write completed.

The rebuild may deliberately improve this by awaiting an atomic replacement and propagating errors, but it must document the difference and preserve the 12-column schema/field order.

## 3. Rebuild implementation inspected

Pinned rebuild sources:

| File | Blob SHA | Relevant behavior |
|---|---|---|
| `RecordingsRepository.kt` | `f9b9aacd9e0d1c2b7513cda13a3712ae8ab132e1` | Lists only directories with Metadata.csv |
| `RecordingService.kt` | `a49f7ec1f279efb883b00ea5c01a2e61c4d5a941` | Calls writeMetadata only during stop |
| `RecordingWriter.kt` | `9121dcbecd25c55e1152e27ed99c6346369157eb` | Creates CSV headers/files at recording start |

### 3.1 Catalogue scan is too strict

`RecordingsRepository.list()` scans immediate child directories under the current/legacy roots, but its filter is:

```kotlin
child.isDirectory && File(child, "Metadata.csv").isFile
```

This excludes a directory containing valid or partial sensor CSVs but no Metadata.csv.

The original 1.72 recovery predicate is broader: at least one immediate child filename ending in `.csv` is enough. Thus the Kotlin catalogue can hide a recoverable orphan that the original would make visible.

The Kotlin `load(dir)` method already has useful fallbacks once a folder is admitted:
- start time: Metadata epoch, else UTC folder-name parse, else directory modification time;
- name: local sidecar name, else directory name;
- sensor count: local index, metadata sensor list, else a CSV-file count;
- tags: local index or empty set;
- duration: local index/metadata duration or zero.

The primary blocker is the `list()` predicate, not an inability to construct any Recording object when Metadata.csv is missing.

### 3.2 Metadata is written only at stop

`RecordingService.stopRecording()` calls `writeMetadata(d)` in its finalization block (around lines 496–508). The `writeMetadata` method writes the Metadata.csv bytes and updates the local catalogue sidecar (around lines 545–610).

The inspected `startRecording()` creates the directory and opens source writers, but contains no initial `writeMetadata` call. Therefore the rebuild's current lifecycle is:

- start: create directory, open source CSVs;
- process death before a clean stop: no Metadata.csv and likely no local index;
- list after restart: reject directory because Metadata.csv is absent.

That creates a high-impact recovery hole. The original writes initial metadata at recording start (fire-and-forget) before its ordinary CSV writer loop, and independently reconstructs qualifying orphan directories without requiring metadata.

The rebuild's synchronous `File.writeText` at stop is safer error propagation than the original fire-and-forget helper, but putting the only write at stop leaves the abrupt-termination window uncovered. P0-C should split the lifecycle into explicit initial-write and checkpoint-rewrite operations, then choose and document stop-finalization behavior separately.

### 3.3 Metadata schema and intentional differences

The inspected rebuild writes the 12-column v3 schema and no final newline. It uses CSV quoting for values; the original mostly concatenates raw comma-separated values. The rebuild leaves device ID blank rather than guessing its provenance. These are separate compatibility decisions; do not treat them as reasons to require Metadata.csv as the only recovery signal.

## 4. P0-C rebuild correction contract

1. **Recover from CSV evidence, not Metadata.csv presence.** Scan immediate child files and admit a path when an immediate filename ends in `.csv`, using the source's case-sensitive suffix behavior unless a deliberate compatibility correction is documented. The predicate includes Metadata.csv itself; do not silently add an exclusion.
2. **Keep recovery and integrity separate.** A recovered folder is not a resumed recording and not proof of valid rows. Mark it recovered/incomplete or unverified unless a separate validator establishes integrity.
3. **Do not append to orphan streams.** New recordings receive new directories and writer instances. No implicit resume behavior.
4. **Initial metadata write:** add an explicit start-time metadata snapshot after descriptor normalization and before source writer setup, with a defined readiness/failure policy.
5. **Checkpoint metadata rewrite:** after the P0-B segment transition succeeds, write the metadata for the active/new segment. Handle active Microphone through the shared checkpoint continuation.
6. **Stop metadata:** define a separate final-stop policy. The original direct stop has no rewrite call; any rebuild stop rewrite should be documented as an intentional improvement rather than attributed to the original.
7. **Await and propagate rebuild metadata failures.** Prefer temp-file + atomic replacement for snapshot updates where the platform/filesystem permits; retain clear incomplete status on failure.
8. **Keep ID provenance explicit.** Do not invent a device ID or imply that an empty value is sourced from Android.
9. **Keep media recovery separate.** A sensor CSV suffix predicate does not imply audio/video scanning or repair.

## 5. P0-C deterministic fixtures

| Fixture | Required assertion |
|---|---|
| CSV-only orphan | Immediate Accelerometer.csv, no Metadata.csv: catalogue entry is reconstructed, marked unverified/incomplete, and not resumed |
| Zero-byte CSV | An immediate zero-byte sensor CSV still satisfies the original presence predicate; no integrity claim is made |
| Metadata.csv-only folder | Since the recovered predicate is any immediate `.csv` suffix, Metadata.csv itself satisfies it unless a separately proven exclusion exists |
| Nested-only CSV | A CSV located only in a nested subdirectory does not satisfy the immediate-child predicate |
| Media-only folder | Audio/video/image children without immediate .csv do not satisfy the sensor-CSV recovery path |
| Existing catalogue path | Candidate already present by path is not duplicated |
| Multiple candidates, one unreadable | Candidate errors are isolated; other valid candidates are still surfaced |
| Invalid folder date / DST | Rebuild handles invalid names safely and has an explicit date/time-zone reconstruction policy |
| Kill before stop | CSV folder remains discoverable even though Metadata.csv/local sidecar may be absent |
| Initial metadata failure | Start readiness/failure policy is explicit; no false complete state |
| Checkpoint metadata rewrite | Both no-audio and active-Microphone branches update the new segment metadata after successful rotation |
| Timezone change | Start epoch/folder remain stable; checkpoint timezone behavior matches the chosen compatibility policy |
| Crash during rewrite | Prior valid metadata remains recoverable or the segment is visibly marked incomplete |

No fixture above was run during this static pass.

## 6. Priority decision

**P0-C remains OPEN.** This report establishes the source-to-rebuild gaps and corrects two mistaken documentation claims. It does not add recovery code, change Metadata.csv behavior or validate a device crash.

Execution order:

1. Finish P0-A writer ownership and producer quiescence.
2. Implement P0-B session/segment state and serialized checkpoint transitions.
3. Implement P0-C orphan discovery and explicit initial/checkpoint metadata lifecycle.
4. Add P0-D deterministic process-death, I/O and metadata-failure fixtures.

## 7. Source links

- [INTERRUPTED_RECOVERY_AND_METADATA_LIFECYCLE_1.72.md — original recovery predicate and minimal object](INTERRUPTED_RECOVERY_AND_METADATA_LIFECYCLE_1.72.md)
- [METADATA_WRITER_CALLGRAPH_1.72.md — private helper call sites and direct-stop boundary](METADATA_WRITER_CALLGRAPH_1.72.md)
- [MICROPHONE_CHECKPOINT_PERSISTENCE_1.72.md — active-Microphone state-3 continuation](MICROPHONE_CHECKPOINT_PERSISTENCE_1.72.md)
- [P0-B checkpoint and segment rebuild contract](P0B_CHECKPOINT_SEGMENT_REBUILD_CONTRACT_2026-12-29.md)
- [Original-to-rebuild recording/persistence gap audit](RECORDING_PERSISTENCE_REBUILD_GAP_AUDIT_1.72.md)

### Kotlin implementation source anchors

- [RecordingsRepository.kt — root scan and Metadata.csv-only filter](https://github.com/Niko-Iwamura/sensorlogger/blob/d28b7652ba46206b1055bdd71fa0a075ecd77a9b/app/src/main/java/com/zcode/sensorlogger/core/RecordingsRepository.kt#L26-L45)
- [RecordingsRepository.kt — fallback fields once a directory is loaded](https://github.com/Niko-Iwamura/sensorlogger/blob/d28b7652ba46206b1055bdd71fa0a075ecd77a9b/app/src/main/java/com/zcode/sensorlogger/core/RecordingsRepository.kt#L47-L72)
- [RecordingService.kt — start creates directory and writers without Metadata.csv call](https://github.com/Niko-Iwamura/sensorlogger/blob/d28b7652ba46206b1055bdd71fa0a075ecd77a9b/app/src/main/java/com/zcode/sensorlogger/core/RecordingService.kt#L190-L305)
- [RecordingService.kt — stop invokes metadata writer](https://github.com/Niko-Iwamura/sensorlogger/blob/d28b7652ba46206b1055bdd71fa0a075ecd77a9b/app/src/main/java/com/zcode/sensorlogger/core/RecordingService.kt#L496-L541)
- [RecordingService.kt — Metadata.csv writer and local sidecar](https://github.com/Niko-Iwamura/sensorlogger/blob/d28b7652ba46206b1055bdd71fa0a075ecd77a9b/app/src/main/java/com/zcode/sensorlogger/core/RecordingService.kt#L545-L610)

**Static result:** the rebuild's Metadata.csv requirement hides orphan CSV directories that original 1.72 can catalogue-reconstruct. Metadata creation also occurs too late to support that recovery after abrupt process death. Recovery must expose incomplete files without claiming it has repaired or resumed them.
