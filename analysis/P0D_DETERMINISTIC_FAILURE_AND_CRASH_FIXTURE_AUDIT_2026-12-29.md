# P0-D — deterministic failure and crash fixture audit

**Date:** 2026-12-29  
**Original target:** Sensor Logger Android 1.72 only  
**Original evidence branch:** inspect-original-apks  
**Implementation inspected:** rebuild-v3.1-parity at d28b7652ba46206b1055bdd71fa0a075ecd77a9b  
**Scope:** stream open/write/close, checkpoint, stop, media cleanup, interrupted discovery and process-death tests  
**Result:** static fixture-design audit; no original-device fault injection and no Kotlin tests/build were executed during this pass.

## Executive result

The existing fixture protocol already defines RT-01 through RT-04. This pass maps each fixture to a concrete source mechanism and separates what can be tested deterministically on a host from what requires Android instrumentation or an original-APK device run.

The highest-risk original failure chain is:

1. Native stream writer objects enter the JS map while their writeStream() open Promises are still pending.
2. onNewData admits rows based on writer-object presence, not successful stream readiness.
3. Flush waits for stream-open resolution before draining the pending text.
4. Once native write begins, the pending JS string is cleared before the write callback. A write failure is captured but the batch is not restored.
5. A missing native stream UUID can call back with an empty argument list and appear success-shaped despite writing no bytes.
6. Stop removes the subscription, waits 50 ms, then closes all CSV writers with Promise.all.
7. A single close rejection aborts stop before stopAudio(); the active microphone recorder may remain running in its temporary cache path.
8. The end callback has no finally-style cleanup. If stop rejects, timer cancellation, camera stop, Bluetooth teardown, checkpoint cancellation, keep-awake/proximity restoration and recording-state reset are skipped.
9. Catalogue insertion occurs before stop finalization; a catalogue entry is not proof of completed files.
10. The app code does not establish an fsync/power-loss durability barrier.

These are source-derived failure modes, not claims that a given device will reproduce each condition. The corresponding runtime fixtures remain unrun.

## 1. Existing test infrastructure and what it proves

The inspected rebuild tree has only one JVM test source, LocationCloakingTest.kt, with five coordinate tests. There is no recording-specific JVM suite and no app/src/androidTest suite. The Gradle module includes JUnit 4.13.2; no Robolectric or mocking framework is declared.

The rebuild branch's Android CI workflow runs:

    ./gradlew --no-daemon clean testDebugUnitTest assembleDebug

The latest inspected build run [Android debug build #159](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/51327311140) succeeded on 2026-12-23. This establishes that the then-current debug APK assembled and the existing JVM unit-test task passed. It does not establish recording, persistence, segment, Android registration, service lifecycle or crash behavior.

The original-APK capture helper in [ORIGINAL_APK_RUNTIME_FIXTURE_PROTOCOL_1.72.md](ORIGINAL_APK_RUNTIME_FIXTURE_PROTOCOL_1.72.md) can collect installed APK hashes, device/build information, timestamped dumpsys snapshots and logcat. It does not tap controls, cause filesystem faults, inject native failures or export private recording data automatically. An operator must perform the fixture and add the recording export separately.

## 2. Source-derived failure mechanisms

### 2.1 Stream-open failure differs from native write failure

**Open path:** HBC #37549 installs a writer object in the map immediately after starting fs.writeStream(path, "utf8", false). The Promise is retained in writer-closure slot 4; the resolved stream ID is stored in slot 1. The Array.map callback returns the descriptor, not the open Promise.

**Admission path:** HBC #27379 (onNewData) checks for the writer object. It does not check whether the stream ID is resolved. Rows can therefore be buffered while open is pending.

**Flush path:** HBC #37533 waits for the slot-4 open Promise before reading and clearing the pending CSV string.

- If stream open rejects, the flush catch captures the error before the shared pending string is cleared.
- If native stream.write() rejects, the pending string has already been moved to an empty value. The catch captures the exception and does not restore the batch.
- If the native UUID is absent, writeChunk can callback with an empty argument list without writing bytes; the JS wrapper can interpret this as success-shaped.

The native writer close path (#37534) sets a closing flag, waits for an active flush by 10 ms polling, writes any remaining pending text and then closes the stream. Those per-writer guards do not make a multi-source checkpoint or stop transactional.

**Primary evidence:** [STREAM_OPEN_READINESS_AND_FAILURE_1.72.md](STREAM_OPEN_READINESS_AND_FAILURE_1.72.md), [RECORDING_FILE_WRITER_PERSISTENCE_1.71_1.72.md](RECORDING_FILE_WRITER_PERSISTENCE_1.71_1.72.md).

### 2.2 Checkpoint is a non-transactional fan-out

Checkpoint maps per-source close/reopen tasks and awaits Promise.all. A rejected task does not cancel siblings already started; there is no rollback. The original source also has a writer-map gap during close/reopen where onNewData drops events for that source.

The active-Microphone checkpoint path first stops/restarts audio, then normal Promise fulfillment rejoins the same successful metadata/directory/CSV rotation path. This is now consistent across the corrected checkpoint and Metadata call-graph reports.

**Primary evidence:** [CHECKPOINT_SEGMENT_ROTATION_DEEP_DIVE_1.72.md](CHECKPOINT_SEGMENT_ROTATION_DEEP_DIVE_1.72.md), [MICROPHONE_CHECKPOINT_PERSISTENCE_1.72.md](MICROPHONE_CHECKPOINT_PERSISTENCE_1.72.md), [P0-B contract](P0B_CHECKPOINT_SEGMENT_REBUILD_CONTRACT_2026-12-29.md).

### 2.3 Stop failure prevents downstream audio and end cleanup

Raw HBC Function #34604:
- invokes the sensor-subscription removal callback;
- waits a 50 ms grace period;
- enumerates active writer-map keys and runs close callbacks through Promise.all;
- clears each map entry before awaiting that writer's close;
- only after successful aggregate completion checks the Audio.Recording URI and calls stopAudio().

A CSV close rejection is caught and rethrown. The generator does not continue to stopAudio. The outer end callback's resource teardown is success-only and has no finally-style cleanup.

**Primary evidence:** [STOP_FAILURE_ORDERING_AND_AUDIO_CLEANUP_1.72.md](STOP_FAILURE_ORDERING_AND_AUDIO_CLEANUP_1.72.md), [END_CALLBACK_POST_STOP_CLEANUP_1.72.md](END_CALLBACK_POST_STOP_CLEANUP_1.72.md), [RECORDING_END_CATALOGUE_COMMIT_ORDER_1.72.md](RECORDING_END_CATALOGUE_COMMIT_ORDER_1.72.md).

### 2.4 Metadata and recovery cannot certify a complete recording

Metadata helpers fire asynchronous writeFile Promises without awaiting them. Direct stop has no direct rewriteMetadata call. Orphan recovery reconstructs catalogue visibility from a directory's immediate .csv children; it does not repair CSV rows, resume acquisition or verify file tails.

The corrected predicate includes Metadata.csv itself because that filename ends in .csv; the previous assertion that a Metadata.csv-only directory fails was withdrawn. The rebuild currently requires Metadata.csv to list a directory and writes it only at stop, which can hide CSV-only folders after abrupt process death.

**Primary evidence:** [P0-C audit](P0C_INTERRUPTED_RECOVERY_AND_METADATA_LIFECYCLE_AUDIT_2026-12-29.md), [INTERRUPTED_RECOVERY_AND_METADATA_LIFECYCLE_1.72.md](INTERRUPTED_RECOVERY_AND_METADATA_LIFECYCLE_1.72.md).

### 2.5 Rebuild first-event flush is deferred behind a one-second timer

Original 1.72 selects an immediate source flush path when the first event creates that source's header and first row. Later flushes use the source's event timestamp and a strict one-second threshold. The rebuild's `RecordingWriter.create()` writes the header into a 64 KiB `BufferedWriter`; `writeRow()` appends the first row but does not flush. `RecordingService` schedules its first all-writer flush for 1,000 ms after startup. A process death before that first callback can therefore discard the entire buffered header/first row even though the `RecordingWriter.rows` counter has incremented in memory.

The reproducible [first-event flush-window audit](REBUILD_FIRST_EVENT_FLUSH_WINDOW_AUDIT_2026-12-30.md) pins the rebuild source lines and compares the original 1.72 writer report. Its JDK 21 probe writes the same small header/row through a 65,536-character `BufferedWriter`: file length is 0 before flush, positive after flush, and remains 0 after an abrupt `Runtime.halt()` before flush.

**Impact boundary:** the JDK probe demonstrates the writer-buffer mechanism and abrupt JVM process exit. It is not an Android device observation, a real Android process-kill test or a power-cut/fsync test. Normal stop explicitly flushes, so the finding is the startup interval before the first timer or another explicit flush.

**Required correction/test:** issue an explicit first-row persistence flush per source, or otherwise guarantee a bounded initial persistence barrier before reporting recording as actively recording. Keep that I/O off sensor callbacks where necessary by using a serialized writer executor. Add an abrupt child-process test plus a service scheduler fixture proving the first accepted event is flushed without waiting solely for the periodic timer.

## 3. Fixture execution tiers

Not all failures should be provoked on a retail handset.

| Tier | What belongs here | Why |
|---|---|---|
| Host-side JVM/unit tests | Writer ownership, idempotent close/stop, fake writer failures, recording state transitions, recovery directory predicates, CSV/metadata byte layout, fake clocks | Deterministic and repeatable without Android hardware |
| Android instrumentation tests | SensorManager registration/permission behavior, LocationManager permission revocation, foreground service lifecycle, actual file descriptors and MediaRecorder/camera cleanup | Requires Android framework and platform resources |
| Original APK on disposable device/emulator | First-event ordering, 50 ms stop behavior, camera/audio output, checkpoint timing, original recovery UI and output files | Source behavior must be observed in the original app |
| Instrumented fault-injection environment | Native stream-open/write/close failures, partial Promise.all progress, disk-full and exact race windows | These failures cannot be reliably forced through normal UI controls |
| Controlled power-cut lab | Actual loss of power while a native write/flush is underway | am force-stop, app crash, reboot and normal shutdown are not power-loss tests |

The same case may require multiple tiers. For example, writer-stop state logic should have host tests, while a genuine SensorManager registration failure still needs an Android integration fixture.

## 4. Deterministic host-side suite to add to the rebuild

The following suite can be implemented without Robolectric if service coordination is extracted behind injectable interfaces. The core lifecycle coordinator should not directly construct SensorManager, LocationManager, HandlerThread, shell processes or concrete writers.

| ID | Injected condition | Required assertion |
|---|---|---|
| HD-01 | Sensor source registration returns false | Removed source writer is closed and its failure retained; other sources continue |
| HD-02 | Location registration throws SecurityException | Location writer is closed; partial updates are removed; other sources survive |
| HD-03 | Root check is denied after root writers opened | Every rejected root writer is closed and its output/manifest state is explicit |
| HD-04 | Poll operation is blocked while stop starts | State becomes STOPPING, new events are rejected, finalization waits for producer quiescence |
| HD-05 | Root poll operation exceeds the 1.5 s join window and is released during/after stop finalization | Stop does not publish Metadata/Manifest, close writers or scan terminal failures until the poller is terminated/drained; final manifest matches closed CSV rows/bytes; any shutdown timeout produces an explicit incomplete result |
| HD-06 | Two stop requests arrive together | Exactly one finalizer runs; both callers observe one terminal result |
| HD-07 | One writer flush/close fails | All other writers and media finalizers are still attempted; failure is retained and recording is incomplete |
| HD-08 | Checkpoint close/open fails for one source | No source silently vanishes; segment is marked partial; successful sibling operations remain represented |
| HD-09 | Event arrives during checkpoint boundary | Every accepted event is assigned once to old or new segment; no writer-map gap drops it |
| HD-10 | Recovery root contains CSV-only, zero-byte CSV, Metadata-only, nested-only and media-only folders | Immediate-child suffix predicate is implemented consistently; existing catalogue paths are not duplicated |
| HD-11 | Process dies before stop metadata write | On next list/recovery, the CSV directory remains visible as recovered/incomplete |
| HD-12 | Metadata replacement fails | Previous snapshot remains readable or the recording is visibly incomplete; failure is surfaced |
| HD-13 | CSV cell includes comma, quote, CR/LF and Unicode | Serializer emits parseable CSV and preserves the documented column contract |
| HD-14 | Close is called repeatedly or after a prior close failure | Close is idempotent; original failure is not lost or overwritten |
| HD-15 | Process halts after a source's first accepted row but before the first 1 s service flush | First header/row are already persisted by the required initial flush; no accepted row exists only in the Java writer buffer |

The P0-A report defines writer ownership and stop barriers; P0-B defines checkpoint/session transitions; P0-C defines recovery and metadata semantics. Implement those ownership/state seams before adding tests around a monolithic Android Service.

## 5. Android/original-app fixtures that remain necessary

### RT-01 — initial start and end cleanup

- Capture first native registration, UI recording state, writer readiness and first persisted event.
- Verify duplicate start, immediate stop, final batch and background/screen-off behavior.
- Under controlled close failure, verify the original's stopAudio and end-callback cleanup dependency. Do not treat the static ordering as a device observation.

### RT-02 — checkpoint and media

- Run ordinary and active-Microphone checkpoint branches.
- Verify actual per-segment CSV/Metadata outputs and Microphone.mp4 existence, hash and playable duration.
- Test Time-of-Day local boundary, DST, timezone change, final stop and sidecars.
- Inject one close/open failure and inventory the mixed state.

### RT-03 — recovery and metadata

- Test CSV-only, zero-byte, Metadata.csv-only, nested-only CSV, media-only and unreadable siblings.
- Verify that catalogue reconstruction does not reopen writers or repair incomplete rows.
- Capture initial Metadata.csv, checkpoint rewrite and timezone-change bytes.
- Kill before stop and before/during metadata rewrite; verify visibility and incomplete status.

### RT-04 — failure and durability

- Inject disk-full, partial write, missing native UUID, OutputStream.close failure and checkpoint/stop process death.
- Kill the rebuild immediately after a source's first accepted event but before the first 1 s flusher callback; compare pre-kill CSV bytes and recovered incomplete-recording visibility against the original first-event flush path.
- Compare exact file sizes, hashes, row tails, catalogue state and all cleanup resources.
- Mark sudden power-loss durability UNTESTED unless a controlled power-cut environment is used.

The checked-in procedure is [ORIGINAL_APK_RUNTIME_FIXTURE_PROTOCOL_1.72.md](ORIGINAL_APK_RUNTIME_FIXTURE_PROTOCOL_1.72.md). Its RT-03 expectations have now been corrected for the .csv suffix and active-Microphone Metadata rewrite path.

## 6. P0-D acceptance criteria

P0-D is not closed when a checklist exists. It is closed only after:
1. Host-side tests cover the recording coordinator's normal and injected-failure state transitions.
2. Android instrumentation covers producer registration, permission failures and actual media/service teardown.
3. Original-APK runtime fixtures have result records and preserved file hashes for the cases that require original behavior.
4. Process-death tests prove catalogue visibility and incomplete-state reporting, not row repair.
5. Every test distinguishes app process death from power loss.
6. Any intentional rebuild correction is documented separately from observed original-app behavior.

**No tests were run in this audit. No device or fault-injection environment was available here. P0-D remains OPEN.**

## 7. Source links

- [Stream-open readiness and write failure](STREAM_OPEN_READINESS_AND_FAILURE_1.72.md)
- [Writer persistence and native close registry](RECORDING_FILE_WRITER_PERSISTENCE_1.71_1.72.md)
- [Stop failure and audio cleanup ordering](STOP_FAILURE_ORDERING_AND_AUDIO_CLEANUP_1.72.md)
- [End callback post-stop cleanup](END_CALLBACK_POST_STOP_CLEANUP_1.72.md)
- [Runtime fixture protocol](ORIGINAL_APK_RUNTIME_FIXTURE_PROTOCOL_1.72.md)
- [P0-A writer ownership and stop barrier](P0A_REBUILD_WRITER_CLEANUP_AND_SERIALIZATION_AUDIT_2026-12-29.md)
- [P0-B checkpoint and segment contract](P0B_CHECKPOINT_SEGMENT_REBUILD_CONTRACT_2026-12-29.md)
- [P0-C recovery and Metadata lifecycle](P0C_INTERRUPTED_RECOVERY_AND_METADATA_LIFECYCLE_AUDIT_2026-12-29.md)
