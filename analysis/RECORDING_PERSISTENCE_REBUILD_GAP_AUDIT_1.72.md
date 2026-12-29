# Sensor Logger 1.72 recording and persistence — original-to-rebuild gap audit

**Date:** 2026-12-25  
**Original target:** Sensor Logger Android 1.72 only  
**Original evidence branch:** `inspect-original-apks`  
**Implementation inspected:** `rebuild-v3.1-parity`  
**Scope:** local recording, stream writers, metadata, checkpoint/segment persistence, stop/failure handling and interrupted-recording catalogue recovery.  
**Excluded:** MCP, MQTT, cloud, sync, remote upload and external sharing.

This is a source-level comparison of the retained 1.72 APK evidence against the current Kotlin implementation. It is not a runtime parity claim. The original contracts are anchored in [RECORDING_FILE_WRITER_PERSISTENCE_1.71_1.72.md](RECORDING_FILE_WRITER_PERSISTENCE_1.71_1.72.md) and [CHECKPOINT_SEGMENT_STOP_LIFECYCLE_1.72.md](CHECKPOINT_SEGMENT_STOP_LIFECYCLE_1.72.md). The rebuild files inspected are `RecordingService.kt`, `RecordingWriter.kt` and `RecordingsRepository.kt` on `rebuild-v3.1-parity`.

## Executive result

The rebuild already has a functioning basic local recording path: UTC-named directories, one CSV writer per selected source, timestamped rows, periodic flush, Metadata.csv v3 generation, annotation output, and a local catalogue sidecar.

It is **not yet recording/persistence parity**. The highest-impact gaps are:

1. No checkpoint/segment rotation implementation.
2. No serialization barrier between sensor callbacks, writer rotation and stop.
3. The rebuild does not copy the original fixed 50 MiB permanent-drop policy. It still needs resource-aware backpressure/queue management and explicit overload behavior; the original threshold is not a parity requirement.
4. Interrupted-recording discovery is stricter than the original and misses directories without Metadata.csv.
5. Metadata is currently written only during stop; original metadata helpers write at recording start and rewrite after the shared successful checkpoint continuation. Both ordinary and active-audio + enabled-Microphone checkpoint paths reach `getRecordingMeta → makeCurFileDir → CSV Promise.all → rewriteMetadata` after any audio stop/restart.
6. Start-time source-registration failures remove writers without closing them.
7. The rebuild's manifest is calculated from its own writer state and is not a substitute for original recovery or durability semantics.
8. The original end callback runs most resource teardown only after stopRecording succeeds; a CSV close failure therefore skips camera, polling, Bluetooth, checkpoint-timer, Meshtastic, keep-awake/proximity and recording-state cleanup. Even on success, its cleanup callback array uses non-awaiting Array.forEach, so async camera/media teardown is not joined. See [END_CALLBACK_POST_STOP_CLEANUP_1.72.md](END_CALLBACK_POST_STOP_CLEANUP_1.72.md).

## 1. Original 1.72 contract

### Live CSV stream

- One logical stream per source; UTF-8; ordinary local file path; open with `append=false` (truncate, do not resume).
- JavaScript owns a separate pending string buffer per source. It builds the header and rows, and flushes on the source's event-time threshold: the first event takes the immediate path; later flush requires a strict crossing of the one-second threshold.
- Pending data is capped at 52,428,800 bytes (50 MiB) per source. The row that reaches/exceeds the cap is rejected and that source enters a permanent drop state for the remainder of the recording; other sources continue.
- Per-source `writeStream` is asynchronous. The start loop attaches a `.then()` to retain the future stream UUID, but installs the writer object in the map immediately and returns the descriptor from Array.map without awaiting the open Promise. `onNewData` checks writer-object presence, not stream readiness; flush awaits the hidden open Promise later. See [STREAM_OPEN_READINESS_AND_FAILURE_1.72.md](STREAM_OPEN_READINESS_AND_FAILURE_1.72.md).
- Native `writeChunk` writes encoded bytes to the stream. It does not call `FileDescriptor.sync()` or `FileChannel.force()`.
- Native close removes the UUID from the global stream registry before calling `OutputStream.close()`. A missing UUID is reported through the same empty callback shape as a successful write, so a race can become a successful-looking no-op.
- Flush waits for stream open before draining the JS buffer. If open rejects, captureException is called before the pending text is cleared. If native write rejects, the pending text was already cleared and the original flush path does not restore it. A missing native UUID can look successful despite writing no bytes.

### Checkpoint and segment split

- Checkpoint is a conditional state machine, not one unconditional writer-rotation routine. If there is no active Audio.Recording URI, it calls `makeCurFileDir(new Date())` and then rotates enabled source CSV writers. If an active audio URI exists, it calls `stopAudio({keepSessionActive:true})`; if Microphone remains enabled, it calls `setupAudio(microphoneDescriptor)` and yields. On normal Promise fulfillment, the generator resumes through state 3 and rejoins the same `getRecordingMeta → makeCurFileDir → CSV Promise.all → rewriteMetadata` path. If active audio exists but Microphone is no longer enabled, it falls directly into the shared metadata/directory/CSV path without reinitializing Microphone. See [microphone checkpoint persistence](MICROPHONE_CHECKPOINT_PERSISTENCE_1.72.md).
- On the ordinary CSV-rotation branch, each per-source task awaits the old writer's `close()`, then clears the writer-map entry, then creates/installs the replacement. The event-loss interval is after close resolves and before replacement installation; `onNewData` returns without buffering during that gap.
- The ordinary CSV-rotation branch first advances `curFileDir`; therefore the earlier claim that checkpoint unconditionally reopens the same CSV path with append=false and truncates its prior rows is withdrawn. The shared writer factory still opens with append=false, but the normal rotation branch uses the new directory. Preserve this distinction and test both branches.
- Per-source checkpoint operations on the CSV branch run under `Promise.all`. A rejection does not roll back already completed or still-running sibling operations.
- Split awaits checkpoint, advances the segment counter, derives the segment title, and updates catalogue/tag/study metadata even after a caught checkpoint failure. Microphone uses a separate Expo Audio.Recording lifecycle. The current temporary audio file is moved to `<root>/<curFileDir>/Microphone.<extension>` before the shared checkpoint continuation advances `curFileDir`; the next interval is later finalized under the next segment directory. Native `fs.mv` deletes an existing destination before rename, so reuse of the same full path on a failure/retry edge can replace prior media, but the normal successful sequence uses distinct segment directories. See [microphone checkpoint persistence](MICROPHONE_CHECKPOINT_PERSISTENCE_1.72.md).

### Stop and recovery

- The user-confirmed end callback first assembles the final recording object and dispatches `addRecording(ownerKey, recording)`, then calls the recording manager's `stopRecording(options)`. See [RECORDING_END_CATALOGUE_COMMIT_ORDER_1.72.md](RECORDING_END_CATALOGUE_COMMIT_ORDER_1.72.md). Catalogue presence therefore precedes writer/media finalization and is not proof of completed persistence.
- After stop succeeds, the end callback performs additional cleanup, but only in its success path. It clears the interval-tone timer, restores keep-awake/proximity/brightness state, resets recording flags, and iterates a shared cleanup array for camera, sampling timers, Battery/Brightness/Network/WiFi and Activity updates, Bluetooth, checkpoint timers and Meshtastic. A rejected stop skips this entire phase. On success, cleanup callbacks run through Array.forEach without awaiting Promises. See [END_CALLBACK_POST_STOP_CLEANUP_1.72.md](END_CALLBACK_POST_STOP_CLEANUP_1.72.md).
- `stopRecording` invokes the stored sensor-subscription removal callback and waits 50 ms; it then closes active CSV writer-map entries through `Promise.all`; only after that aggregate succeeds does it inspect the current Audio.Recording URI and call `stopAudio()`. See [STOP_FAILURE_ORDERING_AND_AUDIO_CLEANUP_1.72.md](STOP_FAILURE_ORDERING_AND_AUDIO_CLEANUP_1.72.md).
- Each stop writer callback clears its writer-map entry before awaiting close. Close operations aggregate through `Promise.all`; partial failure can leave mixed completion state. The stop generator rethrows a CSV close rejection before reaching stopAudio, so the active microphone recorder may remain running in its temporary cache path. The earlier addRecording dispatch is not rolled back in the end callback. No `finally` cleanup is visible in either generator. This is a static path; actual UI state and later lifecycle cleanup require a fault-injection fixture.
- After stopRecording resolves, the end callback alone performs the remaining resource teardown. It clears the interval-tone timer, conditionally plays the stop tone, restores keep-awake/proximity/brightness state, invokes the false-state callback, sets its internal isRecording ref false, iterates slot-132 cleanup callbacks and resets that array, then attaches a no-op catch to a pending split Promise without awaiting it. See [END_CALLBACK_POST_STOP_CLEANUP_1.72.md](END_CALLBACK_POST_STOP_CLEANUP_1.72.md).
- The slot-132 callback array contains Camera Video stop and Camera sample timer cancellation, Battery/Battery Temp/Brightness/Network/WiFi update disposers, Activity update disposal, Bluetooth stopScan/disconnectAll, checkpoint background-timer cleanup and Meshtastic stop. If stopRecording rejects, none of these callbacks are invoked and the recording state/keep-awake cleanup is skipped. On success, Array.forEach invokes callbacks but ignores returned Promises, so async Camera stop/media move and other async disposers are not joined before the end callback continues. A synchronous callback throw also stops iteration and prevents the array reset.
- Orphan recording recovery reconstructs catalogue entries from uncatalogued root-level directories with at least one immediate child filename ending in `.csv`. Metadata.csv is not required, and it itself satisfies the suffix test unless an additional exclusion is proven. Recovery does not repair partial CSV rows, resume streams or prove that a file tail is complete. It does not offer a demonstrated continue-previous-recording path; the S21 behaviour reported in this project (treat old data as a past recording and start a new one) is consistent with the source.
- Interrupted audio has a separate best-effort move path; it is not general media recovery.

### Metadata and sidecars

- Metadata.csv is schema version 3, with the exact 12-column header and one data row. It is replaced (append=false), not appended; the row has no final newline.
- Recording folder names use UTC `YYYY-MM-DD_HH-MM-SS`; the metadata epoch field is milliseconds.
- `writeMetadata` and `rewriteMetadata` are separate private helpers. The completed 1.72 HBC call graph proves that `internalStartRecording` invokes the initial writer after descriptor normalization and before the per-source CSV stream setup loop. `checkpointRecording` invokes the rewrite after the shared successful checkpoint continuation reaches `makeCurFileDir(new Date())` and the per-source Promise.all. Both the no-active-audio route and active-audio + enabled-Microphone route reach this continuation; the latter first runs `stopAudio → setupAudio`, then normal Promise fulfillment resumes into the shared metadata/directory/CSV/rewrite path. The direct `stopRecording` generator has no rewrite call. Both helpers start `fs.writeFile` without awaiting or returning its Promise; timezone is re-resolved on rewrite. See [Metadata writer call graph](METADATA_WRITER_CALLGRAPH_1.72.md), [microphone checkpoint persistence](MICROPHONE_CHECKPOINT_PERSISTENCE_1.72.md) and [recovery and metadata lifecycle](INTERRUPTED_RECOVERY_AND_METADATA_LIFECYCLE_1.72.md).
- The original sidecar `createFile` string path is create-only and rejects EEXIST; it is not a generic overwrite helper.

## 2. Rebuild implementation inspected

### What is already present

- `RecordingService.startRecording()` creates a UTC second-resolution folder under `filesDir`.
- It opens per-source CSV files through `RecordingWriter.create()`, with UTF-8 and truncating `FileOutputStream(file)`.
- `RecordingWriter` writes the `time,seconds_elapsed,<fields>` header and timestamped rows; it uses a 64 KiB `BufferedWriter`.
- The service periodically flushes all writers on a one-second Handler callback and checks retained IOExceptions.
- `stopRecording()` stops polling, unregisters sensor/location listeners, releases the wake lock, flushes writers, writes Metadata.csv and Manifest.csv, then closes writers.
- Metadata.csv uses the v3 12-column header, comma-escapes values, and omits the final newline.
- Display name, tags, duration and sensor count are stored in `.sensorlogger-local.json`, separate from Metadata.csv.
- RecordingsRepository reads Metadata.csv and the local sidecar, supports sorting/tag filtering/rename/delete, and can display Manifest.csv or a file walk.

### Gaps and differences

| Area | Status | Evidence / consequence |
|---|---|---|
| Basic source CSV writing | **PARTIAL** | Same broad one-file-per-source shape and truncating open. The rebuild opens file handles synchronously during writer creation, whereas original 1.72 installs writer objects before asynchronous native stream-open completion; the original event path can buffer against a pending stream Promise. Rebuild uses a 64 KiB Java buffer and wall-clock 1 s service flush, not original per-source event-time buffering/strict threshold. See [stream-open readiness](STREAM_OPEN_READINESS_AND_FAILURE_1.72.md). |
| First-event flush / early interruption | **DIFFERENT / DATA-LOSS WINDOW** | Original 1.72 takes an immediate flush path for the first source event. Rebuild writes the header/row into its 64 KiB `BufferedWriter` without flushing from `create()` or `writeRow()` and schedules the first periodic flush 1,000 ms later. A process exit before that callback can discard the buffered header/first row. A JDK probe confirms the Java buffering mechanism, not Android process behavior or power-loss durability; see [the first-event flush-window audit](REBUILD_FIRST_EVENT_FLUSH_WINDOW_AUDIT_2026-12-30.md). |
| Stream-open readiness | **DIFFERENT / PARTIAL** | Original writer map can contain a writer whose native stream-open Promise is still pending; `onNewData` buffers rows against it and flush awaits readiness later. Rebuild creates a Java writer synchronously, so open failure is returned at create time. This is a safer readiness boundary if partial start is handled consistently; add tests for one source failing to open while others succeed. |
| Pending-buffer/resource management | **RESOURCE MANAGEMENT OPEN; SOURCE QUOTA INTENTIONALLY NOT COPIED** | The original drops one source permanently after a fixed 50 MiB pending-string threshold. The rebuild must not reproduce that product/app threshold. It does need resource-aware bounded buffering, backpressure or disk-backed staging, and an explicit incomplete/failure state for actual memory/storage/throughput exhaustion. |
| Write failure semantics | **DIFFERENT** | Rebuild retains IOExceptions and stops on a later flusher tick. Original catches stream-open/native-write failures through captureException; open failure happens before the pending buffer is drained, but write failure occurs after it is cleared and no restore is visible. A missing stream ID can look successful. Rebuild's retained IOException policy is a deliberate safer direction, but needs explicit retry/failed-recording tests. |
| Checkpoint | **MISSING** | No checkpoint API or writer close/reopen path in the inspected service. Original 1.72 has branch-specific behavior: ordinary CSV rotation advances curFileDir first; active Microphone finalizes/reinitializes audio and then rejoins the shared metadata, directory-advance and CSV-rotation continuation. The earlier unconditional same-path CSV-truncation claim is withdrawn. Successful successive microphone intervals are normally finalized under different segment directories; validate MP4 hashes/playability and failure/retry collision edges with original-APK fixtures. |
| Segment split | **MISSING** | No segment counter, NNN directory/title handling, segment catalogue update or scheduled checkpoint modes in the inspected service. |
| Event/rotation serialization | **MISSING** | Sensor callbacks write directly to the shared writer map. There is no single recording coordinator/mutex or immutable event queue to serialize callback, checkpoint and stop transitions. |
| Stop/end ordering | **PARTIAL / RISK** | Rebuild flushes, writes Metadata/Manifest, then closes writers; callback/poller races remain possible. Original end callback inserts the catalogue entry before stopRecording. Stop removes the subscription, waits 50 ms, awaits CSV writer Promise.all, then stops/unloads/moves microphone audio. A rejected CSV close prevents stopAudio, is rethrown, and leaves catalogue insertion unrolled back. Post-stop callback-array cleanup (Camera Video, sampling timer, Battery/Network/Activity, Bluetooth, checkpoint timers, Meshtastic) and keep-awake/proximity/state reset are also skipped. On success, Array.forEach invokes cleanup callbacks without awaiting their Promise results, so camera/media finalization may outlive the end callback. Rebuild should attempt all finalizers independently, await them and mark the catalogue complete only after verified finalization. |
| End callback cleanup | **MISSING / RISK** | Rebuild must make cleanup independent of CSV writer success, await camera/media/source disposer Promises, cancel every timer and restore keep-awake/proximity state even when one cleanup fails. Original 1.72 invokes its callback registry only after stop succeeds and uses non-awaiting Array.forEach; a failed stop skips the registry entirely. |
| Registration failure cleanup | **BUG RISK** | Failed SensorManager registration removes writer entries but does not close the just-opened RecordingWriter. Location permission failure and root-denied cleanup also remove entries without closing their writers. |
| Metadata v3 | **PARTIAL** | Header, field count/order, schema version, UTC folder name and no-final-newline layout are present. Device ID is deliberately blank pending provenance; timezone is read from TimeZone.getDefault(); sensor names/rate ordering and exact values need fixtures. |
| Metadata lifecycle | **PARTIAL** | Current service writes Metadata.csv during stop. Original 1.72 calls writeMetadata at internalStartRecording after descriptor normalization and before CSV writer setup, then calls rewriteMetadata after the shared successful checkpoint continuation has advanced curFileDir and the source-writer Promise.all succeeds. Both the no-active-audio route and the active-audio + enabled-Microphone route reach this continuation; the latter first stops/restarts audio; direct stop has no rewrite call. Rebuild should preserve distinct start/checkpoint operations or document a deliberate safety policy, and make both writes awaited/observable. See [METADATA_WRITER_CALLGRAPH_1.72.md](METADATA_WRITER_CALLGRAPH_1.72.md). |
| Metadata error propagation | **DIFFERENT** | Rebuild performs synchronous File.writeText inside stop's try/catch. Original helpers fire writeFile without awaiting/returning the Promise. Preserve observed behaviour only if exact parity is desired; otherwise record the safer synchronous failure propagation as an intentional correction. |
| Segment sidecars | **MISSING / UNVERIFIED** | No equivalent create-only per-segment sidecar writer is present in the inspected service. Do not treat Manifest.csv as proof of parity with original per-segment files. |
| Interrupted recovery | **PARTIAL / DIFFERENT** | Original catalogue recovery indexes orphan directories with at least one CSV child. RecordingsRepository.list currently requires Metadata.csv to exist, so a crash before metadata creation can hide an otherwise recoverable recording. Neither path repairs CSV rows. |
| Media recovery | **OUT OF CURRENT BASIC CSV PATH** | The inspected service does not implement original microphone/camera media lifecycle. Keep those distinct from CSV writer parity; do not silently fold them into ordinary source writers. |
| Durability | **NOT TESTABLE FROM SOURCE** | Neither source establishes fsync/power-loss guarantees. Rebuild BufferedWriter.flush()/close() is not equivalent to a verified durable commit. |

## 3. Concrete rebuild defects to fix before feature expansion

1. **Close writers when a source is rejected.** In `startRecording()`, every `writers.remove(key)` path must close the removed writer and retain any close failure. Apply to failed sensor registration, location permission failure and root denial.
2. **Make stop a serialized state transition.** Prevent new events and poller writes before final flush/close. Join or otherwise quiesce the poll thread deterministically; the current 1.5 s join timeout does not prove it has exited before finalization.
3. **Introduce a recording coordinator.** One owner should serialize source events, checkpoint, segment switch and stop. Sensor callbacks should enqueue immutable timestamped events; only the coordinator should mutate the active writer registry.
4. **Implement checkpoint without restarting acquisition.** Flush/close/reopen each active source writer at the segment boundary, and account for all source operations. Avoid reproducing the original event-loss window if the rebuild is allowed to correct it; document the intentional behavioural improvement.
5. **Implement segment state.** Add elapsed-relative and local wall-clock Time-of-Day schedules, segment numbering/title, new segment directory, metadata/tags/catalogue update, and recovery/export enumeration across segments.
6. **Implement resource-aware pending-data management.** Do not copy the original fixed 50 MiB threshold or permanent per-source drop state. Use bounded queues, backpressure, prompt persistence or disk-backed staging as appropriate; if actual resources are exhausted, surface an explicit incomplete/failure state and account for every accepted/dropped event.
7. **Relax catalogue recovery evidence.** Discover interrupted folders by CSV-child evidence even when Metadata.csv is absent; create a minimal recoverable catalogue entry without pretending the data is repaired.
8. **Separate metadata lifecycle methods.** Implement initial metadata write and rewrite as separate operations with explicit call sites; test timezone changes and failure handling. Keep device-ID provenance unresolved rather than inventing a value.
9. **Keep the manifest truthful.** Generate row/byte accounting only after writers are quiescent and closed (or after a documented flush barrier). Distinguish files present, rows counted in-process and bytes persisted; do not report an exact manifest if the source stream failed.

## 4. Required fixtures and release gates

The next work is not more feature breadth. It is a deterministic recording/persistence fixture suite.

| Fixture | Required assertion |
|---|---|
| Basic recording | Folder UTC stamp, exact per-source headers, row field order, UTF-8, timestamp/elapsed units, Metadata.csv bytes. |
| Buffer timing | First-row flush, strict one-second boundary, independent source buffers and multi-rate streams. |
| Buffer pressure | Sustain input beyond the original 50 MiB threshold under normal and slow-storage conditions; verify adaptive buffering/backpressure/spooling or explicit resource failure, with no silent permanent source drop. |
| Write failure | Disk full, partial write, missing writer handle, close failure; exact error surfaced and no false finalized state. |
| Stop race | Sensor event and poll event concurrent with stop; no post-finalization writes or leaked handles. |
| Checkpoint | Active listeners remain registered; each source writer rotates; injected close/open failure leaves a consistent recoverable state. |
| Segment schedule | Relative intervals and local wall-clock boundaries, including midnight/DST; correct NNN naming and catalogue metadata. |
| Crash recovery | Kill before first metadata write, during row write, during checkpoint, between segment directory creation and catalogue update, and during stop. Recovered rows must be described as incomplete unless verified. |
| Metadata | Exact v3 header/row, sensor/rate order, timezone rewrite, empty values, commas/quotes/newlines, device ID provenance and write failure. |
| Manifest/catalogue | Row/byte counts after close; orphan CSV directory without Metadata.csv; missing/corrupt local sidecar; recursive delete failure. |

## 5. Work order

**P0-A — stop/start writer resource correctness and serialization.** Fix unclosed writers on rejected sources; introduce a single serialized recording state machine; make stop quiesce all producers before finalization.

**P0-B — checkpoint and segment persistence.** Implement writer-only checkpoint rotation, segment directory/title/catalogue state and schedule modes without restarting acquisition.

**P0-C — interrupted recovery and metadata lifecycle.** Recover orphan CSV directories without requiring Metadata.csv; reproduce separate metadata write/rewrite call sites; keep metadata/device-ID unknowns explicit.

**P0-D — deterministic persistence fixtures.** Exercise write/close failure, buffer cap, stop/checkpoint races and process-death boundaries. Do not claim crash durability until measured.

Only after these recording/persistence gates should attention move to export-format polish. MCP remains explicitly last and is not part of this audit.
