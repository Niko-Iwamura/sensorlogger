# P0-B — checkpoint and segment persistence rebuild contract

**Date:** 2026-12-30  
**Original target:** Sensor Logger Android 1.72 only  
**Original evidence branch:** `inspect-original-apks`  
**Implementation inspected:** current `rebuild-v3.1-parity` HEAD `6d2154ee39f67e37ae20701d7e043df747308a6b`. Compared with the earlier baseline `d28b7652ba46206b1055bdd71fa0a075ecd77a9b`, the three intervening commits changed only `README.md` and added `docs/FEATURE_SKELETON.md`; no Kotlin implementation source changed.  
**Scope:** checkpoint scheduling, per-source CSV rotation, segment directories/catalogue, active Microphone handling and segment sidecars  
**Result:** static source-to-rebuild audit and current-branch Kotlin inventory; no Kotlin implementation changes and no original-device validation.

## Executive result

The original 1.72 checkpoint contract is now consistently resolved from raw HBC:

- Checkpointing is disabled by default; the stored interval default is 24 hours and the mode default is Relative.
- Relative mode uses an elapsed interval. Time-of-Day mode computes the next local wall-clock multiple of the configured hour interval and schedules a one-shot timer.
- Every successful checkpoint path reaches the common `getRecordingMeta → makeCurFileDir → per-source CSV Promise.all → rewriteMetadata` continuation.
- When a microphone recording URI is active and Microphone remains enabled, the checkpoint first runs `stopAudio({keepSessionActive:true}) → setupAudio(microphoneDescriptor)`. A normal Promise fulfillment is an intermediate generator continuation, not a terminal audio-only branch.
- The just-finished audio file is moved under the old/current segment directory. The directory then advances before the next audio interval is later finalized. Repeated `Microphone.mp4` basenames therefore normally resolve to distinct full paths.
- Sensor acquisition is not stopped/re-registered for ordinary CSV writer rotation. The original does have an event-loss gap while a writer-map entry is absent, and its per-source `Promise.all` is not transactional.

The inspected Kotlin rebuild branch has no checkpoint scheduler, segment counter/directory transition, writer rotation or segment catalogue model. It currently creates one recording directory, opens one writer per selected source, and finalizes that folder on stop. A fresh recursive tree and source census against HEAD `6d2154ee39f67e37ae20701d7e043df747308a6b` confirms this is not just a filename guess: no checkpoint/segment implementation path exists, and the 25 application Kotlin files contain no checkpoint/segment/scheduler/rotation implementation references.

**P0-B remains open.** P0-A writer ownership and stop serialization is a prerequisite for implementing safe checkpoint rotation.

## 1. Original 1.72 checkpoint contract

### 1.1 Settings and scheduling

The settings defaults are:

| Setting | Default | Behavior |
|---|---:|---|
| `checkpoint` | `false` | Automatic checkpoint scheduling disabled |
| `checkpointHours` | `24` | Configured interval in hours |
| `checkpointMode` | `Relative` | Elapsed interval mode |

When enabled:

- **Relative:** register a repeating timer for `hours × 60 × 60 × 1000` milliseconds. Each tick invokes the segment-split function.
- **Time of Day:** calculate the next local wall-clock multiple of the configured hour interval, set minutes/seconds/milliseconds to zero, and schedule a one-shot timer. If the computed delay is under 10 seconds, advance one more interval. When the callback runs, split and schedule the next local boundary.

Time-of-Day therefore follows local Date/hour semantics, not UTC or a fixed monotonic period. DST, time-zone changes and manual clock changes require runtime fixtures. Do not copy the original Pro presentation gate into the local rebuild; app-imposed business restrictions are out of scope.

**Source evidence:** HBC pseudo-source scheduling setup 1442526–1442635; local-boundary arithmetic 1442594 onward; default and UI getter windows 573019–573125 and 1174062–1174090. See [checkpoint/segment rotation deep dive](CHECKPOINT_SEGMENT_ROTATION_DEEP_DIVE_1.72.md).

### 1.2 Common checkpoint state machine

Checkpoint inner generator: HBC Function #34603, offset `0x0086c9d5`, pseudo-source 933604–934029.

The first state reads the current Expo Audio.Recording object from parent slot 14 and calls `getURI()`.

- **No recorder / null URI:** call `getRecordingMeta()` (manager slot 23), then `makeCurFileDir(new Date())` (slot 32), then enter the shared writer-rotation stage.
- **Active URI:** call `stopAudio({keepSessionActive:true})` (slot 36), then find the enabled descriptor named Microphone.
  - **Microphone still enabled:** call `setupAudio(microphoneDescriptor)` (slot 34), store generator state 3 and yield the Promise.
  - **Microphone absent:** skip audio reinitialization and continue to the common metadata/directory path.

**Critical state-machine proof:** after setupAudio resolves normally, state-3 dispatch reaches HBC 0x00ee–0x00f2. Ordinary Promise fulfillment falls through to 0x025a; it is not a terminal return. That continuation calls `getRecordingMeta()`, then `makeCurFileDir(new Date())`, and the resumed state-2 path reaches the shared per-source CSV Promise.all at 0x0115–0x0169. After the aggregate succeeds, the common completion leg calls `rewriteMetadata` and emits the Checkpoint diagnostic at 0x005e–0x00d0.

Raw HBC anchors:

| Operation | HBC Function #34603 relative offset |
|---|---:|
| Active-audio URI lookup/test | 0x023e–0x0256 |
| stopAudio({keepSessionActive:true}) | 0x02ae–0x02b8 |
| Enabled Microphone descriptor lookup | 0x0197–0x01ba |
| setupAudio call and yield | 0x01c9–0x01eb |
| State-3 dispatch | 0x004c → 0x00ee |
| Normal fulfillment continuation | 0x00ee–0x00f2 → 0x025a |
| getRecordingMeta / makeCurFileDir | 0x025a–0x029e |
| Shared per-source CSV Promise.all | 0x0115–0x0169 |
| rewriteMetadata / Checkpoint diagnostic | 0x005e–0x00d0 |

This resolves the old interpretation that active Microphone skips ordinary CSV rotation. The older terminal-branch conclusion stopped at the setupAudio yield and did not follow the generator's normal-resume state.

### 1.3 Directory identity and CSV writer rotation

On every successful branch:

1. `getRecordingMeta()` creates a fresh catalogue snapshot using the current `curFileDir`.
2. `makeCurFileDir(new Date())` creates the next UTC-named directory and updates `curFileDir`.
3. Each enabled source's current writer is looked up by lowercased source key.
4. If a writer exists, its `close()` is awaited.
5. The writer-map entry is cleared only after close resolves.
6. A replacement writer is created beneath the newly advanced `curFileDir`.
7. The per-source tasks are joined through `Promise.all`.
8. Only after successful aggregate completion does the common `rewriteMetadata` / Checkpoint diagnostic leg run.

The metadata snapshot identifies the directory just completed; the current output directory has already advanced by the time replacement writers open.

The original does not show Android sensor listeners being stopped/re-registered for this writer rotation. Acquisition and output-file rotation are separate lifecycles.

### 1.4 Writer-gap and failure semantics

The writer map is not switched atomically:

- The old writer is closed first.
- The map entry is removed after close resolves.
- The replacement writer is created and inserted later.

During the missing-entry interval, `onNewData` returns without queuing that event. This is a confirmed static event-loss window in the original implementation.

The per-source tasks run concurrently under `Promise.all`. If one source operation rejects, the aggregate rejects, but sibling operations already launched are not cancelled or rolled back. Some source writers can therefore have advanced while another remains failed/closed. `splitRecording` catches the checkpoint error, reports it, and continues segment counter/path/title/catalogue bookkeeping. A catalogue update is not proof that every source rotated successfully.

The rebuild should correct the drop window and mixed-state risk rather than reproduce them.

### 1.5 Active Microphone media lifecycle

The active-audio route has a separate media operation:

1. `stopAudio({keepSessionActive:true})` stops/unloads the current recorder.
2. `stopAudio` derives `<recordingsRoot>/<old-curFileDir>/Microphone.<extension>` from the temporary URI and current directory, then moves the temporary file there.
3. `setupAudio(microphoneDescriptor)` starts the next temporary audio interval.
4. After normal setupAudio fulfillment, checkpoint resumes through `getRecordingMeta → makeCurFileDir → CSV Promise.all → rewriteMetadata`.
5. The following audio interval is later finalized under the newly current segment directory.

The basename repeats, but normal successful segment directories differ. Native `mv` deletes an existing destination before rename, so reuse of the same full destination on a failure/retry edge can replace prior contents. This is not the expected successful multi-checkpoint path.

The catalogue entry uses the checkpoint's returned metadata snapshot for the directory just completed. `splitRecording` then increments the segment counter, derives the title, merges study metadata/tags and calls `addRecording`. The title shape is `NNN - <Smart Name/cache place>`, or `NNN - <Date(recording.date).toDateString()>` when no location name is available.

Optional per-segment sidecars are a distinct helper: `writePerSegmentFiles` uses create-only `fs.createFile` under the current segment directory. The normal start path prepares optional `SensorZoo.json` and `StudyMetadata.json` descriptors. Do not conflate these files with Metadata.csv or live CSV streams.

**Primary evidence:** [microphone checkpoint persistence](MICROPHONE_CHECKPOINT_PERSISTENCE_1.72.md), [checkpoint/segment deep dive](CHECKPOINT_SEGMENT_ROTATION_DEEP_DIVE_1.72.md), [segment catalogue identity](SEGMENT_CATALOGUE_PATH_IDENTITY_1.72.md), [sidecar call graph](CHECKPOINT_SEGMENT_SIDECAR_CALLGRAPH_1.72.md).

## 2. Rebuild implementation inspected

The source-to-source inspection is pinned to the current rebuild branch HEAD `6d2154ee39f67e37ae20701d7e043df747308a6b`; implementation blob SHAs below match that tree.

| File | Blob SHA | Observed shape |
|---|---|---|
| `RecordingService.kt` | `a49f7ec1f279efb883b00ea5c01a2e61c4d5a941` | One session directory; creates source writers once; one-second flush/poll loops; one stop finalizer |
| `RecordingWriter.kt` | `9121dcbecd25c55e1152e27ed99c6346369157eb` | One open BufferedWriter per CSV; creates header; synchronized write/flush/close; no rotation API |
| `RecordingsRepository.kt` | `f9b9aacd9e0d1c2b7513cda13a3712ae8ab132e1` | One directory per Recording model; discovers top-level folders requiring Metadata.csv |

### 2.1 RecordingService

- The service has one `dir` field for the active recording.
- `startRecording()` creates one UTC-stamped directory and assigns it to `dir` (`RecordingService.kt#L190-L218`).
- It opens each selected source writer and the Annotation writer under that same `dir` (`RecordingService.kt#L222-L251`).
- The only recurring service callbacks are the one-second flusher and poller (`RecordingService.kt#L99-L127`); there is no Relative/Time-of-Day checkpoint scheduler.
- `stopRecording()` removes callbacks, unregisters producers, flushes, writes Metadata.csv/Manifest.csv, closes the writers and clears the single directory state (`RecordingService.kt#L479-L541`).
- No segment counter, `curFileDir`, checkpoint state machine, per-segment catalogue update or writer replacement path is present in the inspected service.

### 2.2 RecordingWriter and repository model

- `RecordingWriter.create()` opens a new `BufferedWriter` over `FileOutputStream(file)`, writes the CSV header and returns the live writer (`RecordingWriter.kt#L111-L125`). It has no append/rotation abstraction or per-segment writer identity.
- The `Recording` data class stores one `dir` and no segment list/ID (`RecordingsRepository.kt#L8-L17`).
- `RecordingsRepository.list()` scans immediate child directories and requires each to contain Metadata.csv (`RecordingsRepository.kt#L26-L45`). It has no parent-session/child-segment aggregation.

This confirms that checkpoint and segment persistence are not merely untested; they are absent from the inspected implementation.

### 2.3 Current-branch source inventory

The recursive Git tree and source census were refreshed against `rebuild-v3.1-parity` HEAD `6d2154ee39f67e37ae20701d7e043df747308a6b`:

- The path inventory contains no checkpoint/segment implementation source. The only path matching checkpoint/segment terms is the existing documentation file `docs/ORIGINAL_CHECKPOINT_RECOVERY_ANNOTATION_BLE_ANALYSIS.md`.
- All 25 files under `app/src/main` ending in `.kt` were fetched and searched for checkpoint/segment/split/rotation identifiers. No application source contains checkpoint scheduling, segment identity, writer rotation or split-recording implementation. The sole generic "Rotation" hit is the Gyroscope catalogue subtitle "Rotation Rate".
- The tree has one JVM test source, `app/src/test/java/com/zcode/sensorlogger/core/LocationCloakingTest.kt`, and no `app/src/androidTest` tree. It has no recording-specific JVM test.
- The three commits after the earlier rebuild baseline are README/design-document changes only; the `RecordingService.kt`, `RecordingWriter.kt` and `RecordingsRepository.kt` implementation blobs are unchanged.

This is a repository-wide Kotlin source/path census, not a runtime test. It closes the question of whether an already-existing checkpoint implementation was overlooked; P0-B remains an implementation gap. The reproducible [P0-B rebuild implementation inventory](P0B_REBUILD_IMPLEMENTATION_INVENTORY_2026-12-30.md) runs the same tree and source-shape checks in GitHub Actions.

## 3. Required P0-B rebuild contract

P0-B depends on P0-A's writer-ownership and producer-quiescence barrier. Do not implement rotation while writers can be orphaned or callbacks can still race stop.

### 3.1 Session and segment model

Separate a recording session from its finalized segments.

- Session identity: stable root/session ID, start time, overall settings, active state and list of segment records.
- Segment identity: stable unique ID and directory path, sequential number, start/end timestamps, duration, title, source/file inventory, tags/study metadata and finalization status.
- Keep the active output directory separate from the last finalized catalogue segment. Do not mutate a previous segment's path to point at the newly current directory.
- Make catalogue insertion idempotent by segment ID/path and allow a failed segment to remain visible as incomplete rather than masquerading as finalized.

### 3.2 Scheduler

- Default checkpoint scheduling disabled; default interval 24 hours; default mode Relative.
- Relative mode should use an elapsed monotonic clock so wall-clock corrections do not change interval duration.
- Time-of-Day should calculate local wall-clock boundaries and explicitly handle DST gaps/repeats, time-zone changes and clock jumps.
- Cancel/re-arm scheduler handles through the same serialized coordinator used by stop.
- Checkpoint must not be a recording stop/start; Android source listeners and the recording foreground service remain active.

Do not reproduce paywall/Pro gates or arbitrary product-level interval restrictions.

### 3.3 Checkpoint transition

Use a serialized event/command queue established by P0-A:

1. Enqueue a checkpoint boundary after all earlier accepted events; subsequent events belong to the next segment.
2. Drain the pre-boundary queue and flush each active source writer.
3. When Microphone is active, stop/finalize its current temporary file into the old segment directory and start the next interval. Preserve this independent media lifecycle.
4. Snapshot the segment just completed (old directory path, timing, metadata).
5. Create/select the next segment directory.
6. Close all old source writers and create replacement writers with their headers under the new directory. Keep native sensor registration active.
7. Update/rewrite segment metadata only after the new writer set and old segment finalization have reached their defined success state.
8. Commit the finalized segment catalogue entry idempotently.
9. Resume normal event admission to the new segment.

The rebuild may deliberately improve the original's writer-map gap and Promise.all partial-progress behavior. It must document this as an intentional safety correction.

### 3.4 Failure handling

- Track close/open outcomes per source; do not treat Promise.all as an all-or-nothing transaction.
- If any source close/open or media move fails, preserve both old and newly created files, record exact per-source outcomes, and mark the segment/session incomplete.
- Do not silently increment a visible successful segment catalogue entry after a failed rotation.
- Ensure recovery can discover a partially created new directory even if Metadata.csv has not yet been written (P0-C).
- Prevent destination replacement for an earlier finalized Microphone file. Use distinct segment directories or a collision-safe media name and verify the move result.
- Sidecars are optional segment outputs and need their own create/replace policy; do not use their success as a proxy for CSV/media completion.

## 4. P0-B deterministic fixtures

| Fixture | Required assertion |
|---|---|
| Disabled default | No automatic split occurs with checkpoint disabled |
| Relative mode | Two short test intervals create distinct segment directories while native sensors stay registered |
| Time-of-Day | Next local boundary is selected correctly; test midnight, time-zone change, DST gap and DST repeat |
| Ordinary CSV rotation | Prior segment CSVs remain intact; replacement headers exist in the new segment; no admitted event is lost at the boundary |
| Active Microphone | Each checkpoint finalizes a playable Microphone file in the segment just completed, starts the next interval, then rotates CSV writers and metadata |
| Catalogue identity | Each finalized segment gets exactly one path/ID-matched record with correct title, timestamps, tags and study metadata |
| Writer close failure | Segment is not reported complete; unaffected writers/files remain recoverable |
| Writer open failure | Partial new segment is marked incomplete; active acquisition is not falsely represented as fully persisted |
| Checkpoint vs stop | Serialized order prevents overlapping close/reopen and final stop |
| Process death during transition | Recovery discovers old/new segment state without claiming incomplete rows were repaired |
| Sidecars | Optional SensorZoo/StudyMetadata files appear only when configured and are associated with the right segment |

No fixture above was run during this static pass.

## 5. Priority decision

**P0-B remains OPEN.** Original 1.72 behavior is statically documented and contradictory checkpoint reports were corrected in this pass. The rebuild branch still lacks checkpoint/segment code, and no implementation or runtime validation was performed.

Execution order:

1. Complete P0-A writer ownership, producer quiescence and idempotent stop.
2. Implement the P0-B session/segment model and serialized checkpoint transition.
3. Add P0-B unit/instrumentation fixtures; verify media and schedule edge cases on device.
4. Proceed to P0-C orphan recovery and initial/rewrite metadata lifecycle.
5. Proceed to P0-D deterministic persistence/crash fixtures.

## 6. Source links

- [MICROPHONE_CHECKPOINT_PERSISTENCE_1.72.md — raw HBC state-3 proof and audio file move order](MICROPHONE_CHECKPOINT_PERSISTENCE_1.72.md)
- [CHECKPOINT_SEGMENT_ROTATION_DEEP_DIVE_1.72.md — scheduling, writer map, catalogue and sidecar branches](CHECKPOINT_SEGMENT_ROTATION_DEEP_DIVE_1.72.md)
- [CHECKPOINT_SEGMENT_STOP_LIFECYCLE_1.72.md — corrected complete checkpoint lifecycle](CHECKPOINT_SEGMENT_STOP_LIFECYCLE_1.72.md)
- [SEGMENT_CATALOGUE_PATH_IDENTITY_1.72.md — segment path identity and deduplication](SEGMENT_CATALOGUE_PATH_IDENTITY_1.72.md)
- [RECORDING_PERSISTENCE_REBUILD_GAP_AUDIT_1.72.md — original-to-rebuild gap matrix](RECORDING_PERSISTENCE_REBUILD_GAP_AUDIT_1.72.md)
- [ANALYSIS_TODO.md — current P0 work board](ANALYSIS_TODO.md)

### Kotlin implementation source anchors

- [RecordingService.kt — one-second flusher/poller](https://github.com/Niko-Iwamura/sensorlogger/blob/6d2154ee39f67e37ae20701d7e043df747308a6b/app/src/main/java/com/zcode/sensorlogger/core/RecordingService.kt#L99-L127)
- [RecordingService.kt — one directory and initial writer creation](https://github.com/Niko-Iwamura/sensorlogger/blob/6d2154ee39f67e37ae20701d7e043df747308a6b/app/src/main/java/com/zcode/sensorlogger/core/RecordingService.kt#L190-L251)
- [RecordingService.kt — one-time stop/finalization](https://github.com/Niko-Iwamura/sensorlogger/blob/6d2154ee39f67e37ae20701d7e043df747308a6b/app/src/main/java/com/zcode/sensorlogger/core/RecordingService.kt#L479-L541)
- [RecordingWriter.kt — single-file writer factory](https://github.com/Niko-Iwamura/sensorlogger/blob/6d2154ee39f67e37ae20701d7e043df747308a6b/app/src/main/java/com/zcode/sensorlogger/core/RecordingWriter.kt#L111-L125)
- [RecordingsRepository.kt — single-folder catalogue model and discovery](https://github.com/Niko-Iwamura/sensorlogger/blob/6d2154ee39f67e37ae20701d7e043df747308a6b/app/src/main/java/com/zcode/sensorlogger/core/RecordingsRepository.kt#L8-L45)

**Static result:** checkpoint rotation and segment persistence are a genuine missing rebuild capability, not a small metadata-writer refinement. The active-Microphone checkpoint path is now described consistently across the analysis documents.