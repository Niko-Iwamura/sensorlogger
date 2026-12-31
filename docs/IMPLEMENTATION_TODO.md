# Native rebuild implementation TODO — Sensor Logger 1.72

**Authoritative implementation branch:** `rebuild-v3.1-parity`  
**Original-app evidence branch:** `inspect-original-apks`  
**Target:** local Android functionality of Sensor Logger 1.72, rebuilt in native Kotlin / Android Views.  
**Created:** 2026-12-31  
**Last reviewed:** 2026-12-31

## 0. Baseline and purpose

This is the implementation work board. It supersedes the older 1.71-oriented `docs/PARITY_TODO.md` for current implementation ordering. Keep that file and the `docs/ORIGINAL_*.md` reports as historical/evidence material; do not treat their unchecked boxes as the current priority list.

Current reviewed branch snapshots (2026-12-31):

- Original-app evidence branch `inspect-original-apks`: [`5b5e2cd`](https://github.com/Niko-Iwamura/sensorlogger/commit/5b5e2cd38c67d685c2a3c9b7069148487384be29). The latest tracker commits reconcile the boot-marker/receiver closure, background lifecycle report and rebuild handoff; they do not change the pinned APK-source snapshot.
- The detailed static coverage audit remains pinned to source snapshot `adea42415080e9c874105ccde5629a4bef20575e`. Keep that audited snapshot visible rather than implying the full coverage audit was rerun against the latest analysis HEAD.
- Latest implementation-source commit on `rebuild-v3.1-parity`: [`b9fa739`](https://github.com/Niko-Iwamura/sensorlogger/commit/b9fa7396043c0e4c99f6a0fc2e2fd06b7b2dbce8). It adds immutable session/segment identity models and an in-memory idempotent segment catalogue index. [Android debug build + JVM tests #245](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52915516831) passed, including APK artifact upload. The isolated schedule calculator/test source passed [#237](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52914974698); the RecordingService KDoc correction passed [#239](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52915170699). These models/index are not wired into the persistent Records repository or live service. Live checkpoint service integration remains gated on Android P0-A validation. The preceding sensor-transform/scope-removal source commit [`c1514c9`](https://github.com/Niko-Iwamura/sensorlogger/commit/c1514c96376fe520d514efdcd412f93651022b58) passed [#232](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52906218716).
- Earlier [Android debug build #165](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52806551067) passed on a historical rebuild baseline and uploaded the normal CI build output. It does not validate the current implementation or Android recording behavior.
- Earlier P0-B inventory [run #8](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52812424204), writer close audit [run #22](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52812424194), and RT-01 ADB helper validation [run #35](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52812424283) passed on historical snapshots. These are audits/helper validation, not device recording fixtures.
- The earlier rebuild inventory counted 25 application Kotlin files and one five-test JVM source before the P0 implementation expansion. The current branch has a much broader host-JVM suite, but still has no `app/src/androidTest` suite. A successful build is not proof of device capture, persistence integrity or format compatibility.

**Purpose:** turn the completed source research into an ordered implementation backlog. Keep three states separate:

- **Source contract documented:** reverse-engineered from the 1.72 APK, Hermes/HBC, DEX/Smali or native code.
- **Implemented:** present in this Kotlin branch and covered by tests appropriate to the feature.
- **Runtime validated:** observed on Android using the rebuild and, where required, compared with an original-app fixture.

A source contract being documented does not make the feature implemented or runtime validated.

## 1. Research reconciliation — what is already understood

The static research is broad enough to begin implementation. Do not restart generic APK searches or reopen already closed source paths without a concrete contradiction.

### Contracts already documented

- Android sensor acquisition, native registration/re-registration, event timestamps, per-source sampling gates, queue/thread and teardown.
- Logger source mapping, sensor settings/defaults, derived source fan-out, uncalibrated selection, Additional Data and active-recording setting effects.
- Location GPS/network routing, interval adjustment, permission behavior, Location Prewarm and NTP timestamp correction.
- Battery, light/brightness, Activity Recognition and other available Android adapters.
- Network state, Wi-Fi scanning, Bluetooth beacon recording, GATT Device Info modes, decoder loading/execution and scan timeout wiring.
- CSV writer/open/flush/close behavior, Metadata.csv schema and call graph, annotations, stop ordering, checkpoint scheduling, segment rotation, microphone checkpoint continuation and interrupted-recording catalogue reconstruction.
- Records catalogue, tags, annotation presets, manual rename, Smart Name/cache behavior and filename token/preset sequences.
- Sensor Zoo filters, StepWindow ring-buffer/capacity semantics, local Rule Engine conditions/actions/evaluation and map/geofence algorithms.
- Route Editor, GeoJSON import, native DocumentPicker size propagation and linear referencing.
- Settings/control callback-to-effect traces, navigation and beforeRemove census, boot-start source chain, Keep Awake/Proximity Lock behavior and the Android Live Activity no-op finding.
- All seven 1.72 export paths: ZIP, JSON, Combined CSV, SQLite, XLSX, KML and Parquet-in-ZIP, including export preferences, worker handoff, filename presets and Parquet/Zstandard JNI behavior.

Primary evidence index: [ANALYSIS_STATUS.md](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/ANALYSIS_STATUS.md) and [ANALYSIS_TODO.md](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/ANALYSIS_TODO.md).

### Known remaining original-app research/validation boundaries

These are not reasons to repeat broad static reverse engineering:

- The normal Logger start path still has a runtime-only provider/native-start handoff boundary. The source census is closed; the unresolved part needs an original-device trace.
- Original-app device fixtures RT-01 through RT-10 have not been executed. Hardware timing, permission/OEM behavior, output bytes, media playability and failure behavior therefore remain unverified.
- Export serializers, including Parquet, have static contracts; exact generated outputs and independent-reader compatibility still need fixtures.
- The integrated native-acquisition workflow was subsequently rerun successfully as [run #204](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52810032812): all 12 steps passed, including native helper retention, DocumentPicker extraction/assertions and evidence commits. Earlier failed runs #198/#199 and cancelled run #203 are superseded, not outstanding blockers. Run #204 tested analysis commit `d85baa688dc1bfe16d771a58df3f15448e9572f6`; its resulting evidence commit is `e189ad5904b3c140511cf96b6348e70c4fe43cf2`.
- The DocumentPicker native size path is statically traced and committed. Remaining boundaries are provider-specific runtime behavior and the generic Expo serializer's nullable-Long representation (JavaScript `null` versus an omitted property); neither blocks beginning rebuild implementation.

The static coverage audit found no identified open control-to-effect static-analysis gap in the in-scope 1.72 local feature set. Focus effort on implementation and targeted runtime validation.

## 2. Current rebuild baseline

### Present foundations

- Native Android app shell, three top-level tabs (Logger, Recordings, About) and child-screen stack navigation.
- Logger groups, sensor catalogue, source selection, live preview and a basic sampling-rate preference.
- Foreground RecordingService with a JVM-testable lifecycle/ownership coordinator, serialized event queue, producer-quiescence and finalization barriers, cleanup failure aggregation and explicit incomplete outcomes.
- Implemented local sample paths include linear acceleration, gravity, gyroscope, rotation-vector Orientation (quaternion plus Euler radians), magnetic field, compass, barometer, Location, light, Pedometer, battery, battery temperature and brightness. Barometer altitude and Pedometer steps are relative to the first sample; Battery charging current is converted to milliamps.
- Optional root-only Cellular/Wi-Fi/Bluetooth/Thermal diagnostic channels. These are **not** equivalents of normal Android Network.csv, WiFi.csv or Bluetooth beacon capture.
- Per-source CSV writer, monotonic-to-epoch timestamp conversion, elapsed-time column, flushed headers/first accepted row and periodic flush.
- Initial Metadata.csv is written before source writers/producers start; final metadata is written after producer/event quiescence and writer close. Metadata replacement uses a sibling temporary file and same-directory atomic rename.
- Immediate-child CSV recovery discovery, explicit RECORDING/COMPLETED/INCOMPLETE/UNVERIFIED catalogue status, canonical-path deduplication and per-directory load isolation.
- Basic Annotation.csv, Metadata.csv, Manifest.csv, local catalogue sidecar, tag filtering/editing, manual rename, sort, detail view and deletion.
- Location Cloaking transform and five export-related UI/format foundations: ZIP, JSON, SQLite, SpreadsheetML `.xls`, and KML.

### Remaining implementation and validation gaps

- P0-A host-side ownership, ordered-event and finalization mechanisms are implemented and covered by JVM tests, but Android service/device failure injection, real SensorManager/LocationManager behavior, root-denial integration, concurrent-stop device behavior and abrupt process-death fixtures remain open.
- P0-B checkpoint scheduling, stable session/segment models, segment rotation, writer replacement and checkpoint/Microphone continuation are not implemented yet.
- P0-C initial/final metadata, atomic replacement, immediate-child discovery and recovery-status policy are implemented. Checkpoint-specific metadata rewrite depends on P0-B; real Android process-death and unreadable-filesystem integration remain open. The JVM root-discovery fixture covers private and legacy roots, but does not instantiate the Android Context adapter.
- Source-registration warnings are recorded in the sidecar and shown in the Logger banner; dedicated sidecar round-trip and Logger warning-display tests remain open.
- Several visible Logger sources are placeholders; ordinary Network/Wi-Fi/BLE are absent.
- Sensor parity remains incomplete: the current “Accelerometer” descriptor still maps `TYPE_LINEAR_ACCELERATION`; Orientation now uses `TYPE_ROTATION_VECTOR` and writes quaternion/Euler-radian fields, but its frame/sign/order still needs an original-output fixture. Per-source field names/order/units, Compass behavior, actual sensor timestamps and Accelerometer versus Linear Acceleration selection also remain open.
- Sensor Zoo, StepWindow, the local Rule Engine, route processing/editor and local Camera/Microphone capture are absent.
- Tags are held in `.sensorlogger-local.json`; a real Tags.csv/export-sidecar lifecycle is not implemented. The current README and a RecordingService comment overstate this by saying Tags.csv is written during recording.
- Current Excel output is SpreadsheetML with a `.xls` extension, not a real `.xlsx` workbook.
- Combined CSV and Parquet are absent; export serializers still need independent output fixtures, including Parquet reader/Zstandard compatibility checks.
- The Settings screen is mostly a hierarchy with a few local controls, not the original local-settings backend.
- Visual and interaction parity has not been validated on-device.

## 3. Implementation rules

1. **Keep the rebuild local-only.** Do not add MQTT, cloud sync, accounts, remote sharing, Study/Stories backends or remote Rule Engine actions.
2. **Do not implement product gates.** No Pro/Ultimate format restrictions, subscription checks, arbitrary tag/rule/annotation limits, artificial text-length caps or fixed sensor-count quotas. Keep real OS, hardware, permission, storage and resource constraints.
3. **Do not copy accidental original defects.** Improve unsafe writer-map gaps, partial checkpoint state, fire-and-forget finalization, unbounded cleanup ordering and malformed CSV handling. Document every intentional compatibility deviation.
4. **Do not invent missing provenance.** In particular, keep device-ID source unresolved rather than substituting Android_ID or another guessed identifier.
5. **Use monotonic time for ordering/elapsed duration.** Derive wall/UTC time from an explicit recording clock anchor; handle wall-clock and timezone changes separately.
6. **Keep root diagnostics independent.** Root access must never be required for ordinary Network.csv, WiFi.csv, or BLE acquisition.
7. **Build vertical slices.** Introduce interfaces/models when they create a real test seam; do not create empty packages/classes just to imitate the proposed architecture.
8. **No false completion.** A compile, lint, source assertion or host-JVM micro-probe cannot close an Android/device fixture.

## 4. P0 — trustworthy recording and persistence

**P0 exit gate:** ordinary start/sample/stop, failed start, immediate stop, concurrent stop, storage failure, checkpoint transition and process-death recovery have deterministic outcomes. The first accepted header/event must cross an explicit persistence barrier; finalized files and catalogue state must agree; every failure must remain visible.

**Required vertical slice before checkpoint work:** demonstrate one source end to end: create a session → create its source file/header → persist the first accepted event under the defined barrier → stop and drain → close/finalize → reopen through the local Records repository, then repeat on a real Android source/device.
- [x] Host file-backed slice: `RecordingPipelineTest.oneSourceCanStartPersistStopCloseAndReopenCsv` creates a real `RecordingWriter`, dispatches its first sample through the lifecycle queue, closes admission, runs the shared finalization barrier, closes the writer and reopens the CSV to verify header/row bytes. [Android debug build + JVM tests #197](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52821741517) passed on commit `aa408cc45cb579223986205c8c0e2b5c90d968a4`.
- [x] Extend the host slice through initial `Metadata.csv`, immediate-child catalogue discovery, Metadata v3 readback, source CSV reopen and stale-RECORDING/COMPLETED status resolution in `RecordingPipelineTest.oneSourceSessionIncludesInitialMetadataCatalogueDiscoveryAndRecoveryReadback`.
- [ ] Run the same one-source path with a real Android sensor on a device/emulator, and preserve the recording folder/output as a fixture.
Do not wire P0-B checkpoint transitions into the live Android service until the real-device one-source P0-A slice and Android service failure/stop fixtures pass. Pure-JVM schedule calculation and immutable session/segment model work may proceed independently; integration remains gated.

### P0-A — Recording ownership, event serialization and stop

**Blocking dependency for checkpointing.** Current source audit: [P0-A writer cleanup/serialization](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/P0A_REBUILD_WRITER_CLEANUP_AND_SERIALIZATION_AUDIT_2026-12-29.md) and [writer close/idempotence audit](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/REBUILD_WRITER_CLOSE_IDEMPOTENCE_AUDIT_2026-12-30.md).

**P0-A.1 implementation status (2026-12-31):** implemented in [`RecordingLifecycle.kt`](https://github.com/Niko-Iwamura/sensorlogger/blob/rebuild-v3.1-parity/app/src/main/java/com/zcode/sensorlogger/core/RecordingLifecycle.kt), `RecordingService.kt` and `RecordingWriter.kt`. The service now has an explicit lifecycle state/ownership registry independent of its active-source map; rejected sensor, Location and root writers are closed but retained for final accounting; partial Location registration is rolled back; writer close is idempotent; and startup exceptions are carried into rollback so a partially created directory is not treated as a successful recording. `RecordingLifecycleTest` and `RecordingWriterTest` cover lifecycle transitions/ownership, repeated close, stable output and post-close write rejection.

Validation: [Android debug build + JVM tests #170](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52816083011) passed on commit `135b92616402656093cfea20e97b76fc5335000f`; [run #171](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52816317340) also passed after startup-failure propagation was added. These were build/host-test runs, not Android device fixtures. P0-A.1 is implemented; the subsequent P0-A.2 queue/barrier work is recorded below.

- [x] Extract a JVM-testable recording coordinator/state machine from the Android Service. Model IDLE, STARTING, RECORDING, STOPPING, COMPLETED and INCOMPLETE.
- [x] Give every opened writer one explicit owner until a close attempt and its result are recorded. Keep active-source membership separate from ownership/closing registries.
- [x] Close rejected writers on SensorManager registration failure, Location permission failure and root denial. Retain close errors after removing a source from active sampling.
- [x] Roll back partial Location registration: if GPS registration succeeds and Network registration then throws, remove registered Location listeners and close/record the Location writer.
- [x] Make RecordingWriter.close() idempotent. A repeated close must not manufacture IOException("Stream closed"); preserve the first genuine I/O failure.
- [x] Define deterministic behavior for a write attempted after close; it is rejected and retained as an I/O failure.
- [x] Add a concurrent write/flush/close boundary fixture and verify that the first genuine I/O failure is preserved. Tests use an injected writer sink to force first/later flush and close failures, and race write/flush/close calls to verify a linearizable outcome without a fabricated "Stream closed" error.

**P0-A.2 implementation status (2026-12-31):** implemented in [`RecordingLifecycle.kt`](https://github.com/Niko-Iwamura/sensorlogger/blob/rebuild-v3.1-parity/app/src/main/java/com/zcode/sensorlogger/core/RecordingLifecycle.kt) and [`RecordingService.kt`](https://github.com/Niko-Iwamura/sensorlogger/blob/rebuild-v3.1-parity/app/src/main/java/com/zcode/sensorlogger/core/RecordingService.kt). The lifecycle lock serializes event admission with STOPPING; one FIFO executor now handles sensor, Location, polled, root-channel, annotation and periodic-flush work. Producer values are copied before dispatch. Stop closes admission first, unregisters listeners and cancels polling, then a background finalizer uses [`RecordingFinalizationBarrier.kt`](https://github.com/Niko-Iwamura/sensorlogger/blob/rebuild-v3.1-parity/app/src/main/java/com/zcode/sensorlogger/core/RecordingFinalizationBarrier.kt) to wait for actual poller exit, zero in-flight producer permits, and accepted event-queue drain before flushing/closing writers or generating Metadata.csv/Manifest.csv. The prior 1.5-second join is removed without blocking the main looper. Duplicate stop requests attach to the same finalization completion. Event-task and writer errors produce an incomplete marker instead of a false successful status. The FIFO event executor has a bounded 8,192-entry waiting queue (one additional task may be running); saturation is a fail-stop error, not a silent drop or user-facing recording quota. Already accepted work drains, later events are rejected, and an atomic gate coalesces the overload stop request into one main-thread callback. The `eventFailureStopPosted` guard is reset per new session.

Validation: [runs #174](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52817268726), [#175](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52817365325), [#180](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52818494079), [#181](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52818697825), [#185](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52819316297), [#190](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52820315621), [#191](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52820762929), [#194](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52821269618), and [#195](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52821349540) passed the Android build/JVM workflow. Registration decision seams passed #199/#200; metadata/recovery/status and source predicate fixtures passed #204–#208. Run #190 validates the extracted finalization barrier and blocking-poller/blocked-event test; #191 validates the per-source warning UI/sidecar compile. These are CI build and host-JVM tests, not physical Android recording tests. No physical Android recording/device test has been run. P0-A remains open for service-level producer/failure fixtures and full lifecycle validation.

- [x] Route existing SensorEvent, Location, polled values, root-channel results, annotation and periodic flush through one serialized coordinator/ordered writer executor. Callbacks submit copied/timestamped events; only the queue worker performs writer operations.
- [x] Gate the polled/root sampling pass with a lifecycle producer permit; STOPPING atomically closes producer admission and the finalizer waits for admitted producer work to leave its critical section.
- [ ] Integrate checkpoint boundary/finalization operations with the same serialized coordinator when P0-B is implemented.
- [x] Bound the writer-event queue for resource safety and fail-stop on saturation; retain/drain accepted events, reject further submissions and coalesce the resulting stop request. Host saturation coverage is in `RecordingLifecycleTest.fullQueueFailsStopAndRejectsLaterEventsWithoutDroppingAcceptedWork`; overload callback coalescing is guarded by `eventFailureStopPosted`.
- [x] Add an admission gate and producer-quiescence barrier. STOPPING atomically rejects new events; listeners are unregistered; future polling is cancelled; the finalizer waits for the in-flight poller and drains accepted queue work before touching writers.
- [x] Remove the 1.5-second "join and hope" behavior. The finalizer waits for actual poller termination off the main looper; it does not proceed to close/manifest on a timed-out join.
- [x] Make repeated/concurrent stop requests share one finalization result; duplicate requests attach completion callbacks instead of running another finalizer.
- [x] Close/flush every owned writer even when another writer fails. Each writer is attempted independently and failures are aggregated.
- [x] Finalize in the established order: close admission → stop/unregister producers and release the recording wakelock → await poller quiescence → drain queue → flush/close owned writers → collect errors → write final metadata/manifest/status → release foreground/service resources.
- [x] Generate Manifest.csv only after the producer and event-queue barriers and writer close attempts; include the full owned-writer snapshot, including rejected sources.

**P0-A.3 implementation status (2026-12-31):** implemented in [`RecordingWriter.kt`](https://github.com/Niko-Iwamura/sensorlogger/blob/rebuild-v3.1-parity/app/src/main/java/com/zcode/sensorlogger/core/RecordingWriter.kt). `RecordingWriter.create()` flushes each CSV header before returning, so headers are out of `BufferedWriter` memory before the service registers source producers. The first accepted row is flushed immediately inside `writeRow()`, which now runs on the serialized writer executor rather than on a high-frequency Android callback. The service only publishes `RecordingState.running = true` after creating/flushing headers and setting up source registration. This is a Java-buffer/OS-file-path flush guarantee; it does **not** call `FileDescriptor.sync()` and does not claim survival of sudden power loss.

Validation: corrected [Android debug build + JVM tests #178](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52817902341) passed on commit `cdb7669b35b3fed6e5e627b0252904b28df2284b`; it ran `testDebugUnitTest` and `assembleDebug`. [Latest writer-race suite #188](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52819845711) passed on commit `ccad1460f10d492b533f47780efefa021c597727`, including injected first-I/O-failure retention and concurrent write/flush/close coverage. `RecordingWriterTest` also verifies headers and the first accepted row are readable before writer close.
- [x] Attempt every currently installed recording disposer independently: flusher callback removal, poll callbacks, poll-thread quit, SensorManager listener unregister, Location updates removal, recording wakelock release and foreground removal. A failure is accumulated, later cleanup still runs, and the terminal session is marked INCOMPLETE with the first failure plus later suppressed failures.
- [ ] When Camera/Microphone and any additional asynchronous media, Keep Awake or Proximity resources are implemented, register their finalizers with the same failure accumulator and stop barrier.
- [x] Keep source-registration failures visible in session diagnostics and the UI instead of silently dropping a source. The service records hardware-registration, Location-permission and root-denial warnings in `RecordingState.sourceWarnings`; Logger shows up to four sorted warnings in the active banner; finalization persists the structured warning list in `.sensorlogger-local.json` without altering original-format Metadata.csv or marking otherwise usable recordings incomplete.
- [ ] Add JVM/service tests for warning creation, sidecar round-trip and Logger display; physical Android permission/hardware behavior remains a device fixture.

**P0-A.4 implementation status (2026-12-31):** implemented in [`RecordingFailureAccumulator.kt`](https://github.com/Niko-Iwamura/sensorlogger/blob/rebuild-v3.1-parity/app/src/main/java/com/zcode/sensorlogger/core/RecordingFailureAccumulator.kt) and `RecordingService.kt`. Cleanup actions now run independently even if poll cancellation, listener removal or wakelock release fails. The first failure remains primary and later cleanup/writer/metadata/manifest failures are attached as suppressed exceptions. Foreground removal is also captured before the final lifecycle state is committed; if it fails, the incomplete marker is refreshed.

Host tests in [`RecordingFailureAccumulatorTest.kt`](https://github.com/Niko-Iwamura/sensorlogger/blob/rebuild-v3.1-parity/app/src/test/java/com/zcode/sensorlogger/core/RecordingFailureAccumulatorTest.kt) cover continued disposer attempts, primary/suppressed error ordering, and duplicate failure identity. [Android debug build + JVM tests #194](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52821269618) passed on commit `b6854f3ff3a6066ee4e6da340f8443f3faca1521`. [Run #195](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52821349540) passed after the incomplete-marker newline correction. These are host/CI validations, not a physical Android failure-injection test.
**First-event persistence window (required for the P0-A vertical slice and before P0 is considered complete):**

- [x] Ensure each CSV header is flushed before source registration, and the first accepted row is flushed before its serialized write task completes; do not rely solely on the first one-second periodic flush.
- [x] Keep first-row flush I/O off high-frequency sensor callbacks by performing it on the serialized writer executor. Header flush is startup work before producer registration.
- [x] Publish the active UI state only after writer headers have been flushed and source registration setup has completed. Row counters update only after the first-row flush returns.

**P0-A host fixtures:**

- [x] Lifecycle queue tests: accepted events run FIFO; submissions after STOPPING are rejected; a blocked accepted event prevents the drain barrier from completing; task exceptions remain visible after drain.
- [x] Producer-quiescence test: a fake blocked producer holds a lifecycle permit; STOPPING rejects a new permit and the barrier stays closed until the in-flight producer exits.
- [x] Writer persistence tests: headers are readable before writer close; the first accepted row is readable before the first write returns.
- [x] Writer failure/race tests: first injected flush failure remains the reported error through later flush and close failures; concurrent write/flush/close linearizes to either one completed row or an explicit post-close rejection, never a fabricated `Stream closed` failure.
- [x] Cleanup accumulator tests: all disposer actions run after failures; first failure stays primary and later independent failures are retained as suppressed exceptions.
- [ ] Add Android service-level failure injection for listener unregister, poll cancellation and wakelock release, proving the incomplete result is persisted on-device.
- [x] Bounded-queue test: one running task plus one queued task fills the fixture capacity; the next event is rejected with a retained overflow failure, later submissions remain rejected, and accepted events drain FIFO.
- [x] Add a JVM-testable finalization-barrier fixture with a fake blocked poller and a blocked accepted writer event; it proves writer close waits for both poller termination and event-queue drain. The actual Android HandlerThread/root-command device fixture remains open.
- [x] Host decision-seam tests: `SensorListenerRegistrationTest` covers unavailable hardware, false return, `SecurityException` and success; `LocationProviderRegistrationTest` covers GPS success followed by Network denial, rollback failure, GPS denial and success. [Runs #199](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52822144808) and [#200](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52822294591) passed.
- [ ] HD-01/02 Android service integration: prove rejected writers are closed/retained and actual SensorManager/LocationManager listeners are rolled back under injected platform failures.
- [ ] HD-03: root denial closes all rejected root writers and keeps manifest/state honest.
- [ ] HD-04/05: blocked poll + stop proves no finalization while a producer remains active; timeout is visibly incomplete.
- [ ] HD-06: two or more stop requests produce one finalization result.
- [ ] HD-07: one writer fails while other writers and cleanup actions are still attempted.
- [x] HD-14: repeated close and post-close write preserve the original failure state without inventing a new one; `RecordingWriterTest` covers idempotent close, post-close rejection and unchanged output.
- [ ] HD-15: abrupt child-process halt after the first accepted row proves the initial flush policy.

### P0-B — Checkpoint scheduler and segment persistence

**Depends on P0-A.** Source contract: [P0-B checkpoint/segment rebuild contract](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/P0B_CHECKPOINT_SEGMENT_REBUILD_CONTRACT_2026-12-29.md), [checkpoint deep dive](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/CHECKPOINT_SEGMENT_ROTATION_DEEP_DIVE_1.72.md), [segment catalogue identity](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/SEGMENT_CATALOGUE_PATH_IDENTITY_1.72.md).

- [x] Add immutable `RecordingSession` and `RecordingSegment` models carrying stable session/segment IDs, start/end wall and monotonic timestamps, checkpoint policy, ordered segment indices, directory, title, file inventory and status. Host validation passed in [#245](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52915516831).
- [x] Add an in-memory `SegmentCatalogueIndex` that makes repeated ID/path commits idempotent and rejects an ID moving to another path or a second ID claiming an existing canonical path; host validation passed in [#245](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52915516831).
- [ ] Persist segment catalogue commits by stable ID/canonical path in `RecordingsRepository`. The index is not persistent and is not wired to the active output directory. Keep active output directory separate from the last completed segment.
- [ ] Implement checkpoint disabled by default, interval default 24 hours and Relative mode default.
- [ ] Implement Relative scheduling using elapsed monotonic time, not wall-clock timers.
- [ ] Implement Time-of-Day scheduling against local wall-clock hour boundaries; cover midnight, DST gaps/repeats, timezone changes and manual clock jumps.
- [ ] Serialize scheduler arm/cancel/re-arm with the same coordinator as stop.
- [ ] Implement a checkpoint boundary as an ordered event: all previously accepted samples belong to the old segment; later accepted samples belong to the new segment.
- [ ] Drain the pre-boundary queue and finalize old writers without unregistering/re-registering Android sensor listeners.
- [ ] Open replacement writers with correct headers under the next segment directory; keep each source's registration/rate lifecycle independent from file rotation.
- [ ] Handle close/open failures per source. Preserve partial artifacts and explicit failure state; do not treat Promise.all-style fan-out as transactional.
- [ ] Commit the prior segment only after its file/media finalization outcome is known. A failed segment remains visible as incomplete, not complete.
- [ ] Add optional per-segment sidecar handling for SensorZoo/StudyMetadata only where relevant to the local feature scope.
- [ ] Design the media hook so P2 Microphone files can be finalized under the old segment before advancing the active directory; do not let repeated basenames overwrite an earlier segment.
- [ ] Recover partial old/new directory states after process death without claiming that missing rows were repaired.

- [x] Add the isolated pure-JVM `CheckpointPolicy`/`CheckpointScheduleCalculator`: disabled default, 24-hour Relative default, monotonic session-anchored deadlines, local Time-of-Day hour multiples, ten-second guard and DST/time-zone cases. Implementation commits `9d80d9f`/`b2c3116`; [CI #237](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52914974698) passed. This calculator is not a live scheduler and is not wired into `RecordingService`.

**P0-B fixtures:**

- [ ] Relative: multiple short intervals create distinct directories with sensor listeners continuously registered.
- [ ] Time of Day: verify next boundary at normal hour, midnight, DST gap/repeat and timezone/clock change.
- [ ] Rotation: preserve old CSV bytes, create new headers, and assign every accepted boundary event exactly once.
- [ ] Failure: one source close/open failure leaves a visible partial segment while successful sibling outcomes remain represented.
- [ ] Stop/checkpoint overlap is serialized and cannot double-finalize.
- [ ] Process death during transition makes both old and partial new state discoverable.

### P0-C — Metadata lifecycle and interrupted-recording recovery

**Depends on P0-A and the segment model from P0-B.** Source contract: [P0-C metadata/recovery audit](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/P0C_INTERRUPTED_RECOVERY_AND_METADATA_LIFECYCLE_AUDIT_2026-12-29.md), [Metadata writer call graph](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/METADATA_WRITER_CALLGRAPH_1.72.md), [interrupted recovery analysis](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/INTERRUPTED_RECOVERY_AND_METADATA_LIFECYCLE_1.72.md).

- [ ] Split initial metadata creation, checkpoint metadata rewrite and final-stop metadata policy into explicit operations. Current initial/final writes share the v3 codec; checkpoint-specific rewrite and Microphone continuation remain dependent on P0-B.
- [x] Write the 12-column v3 Metadata.csv snapshot at recording start, after descriptor/rate normalization and before opening source CSV writers. The start path writes it before sensor/Location producer registration, making the folder discoverable if the process dies before the first source row.
- [x] Preserve the v3 header/12-column field order, UTC folder identity, epoch-millisecond field, sensor/rate order, CSV escaping and no-final-newline layout. Golden byte/layout and quoted-field tests cover the codec.
- [x] Keep device-ID provenance unresolved; the rebuild writes an empty device-ID field rather than guessing an Android identifier.
- [ ] At checkpoint, write/rewrite metadata only at the defined successful segment transition point. Make the active-Microphone continuation join the same shared rotation path.
- [x] Define final-stop behavior explicitly. The original direct stop does not call rewriteMetadata; the rebuild writes a final snapshot after producer quiescence and writer close as an intentional safety improvement.
- [x] Make Metadata.csv write failures part of the terminal recording result through the P0-A failure accumulator.
- [x] Write metadata through a sibling temporary snapshot, flush and `FileDescriptor.sync()` it, then replace `Metadata.csv` with same-directory POSIX `rename` (`android.system.Os.rename`). A failed temp write or rename leaves the previous snapshot untouched; temp cleanup failures are suppressed onto the primary failure. Host failure/replace fixtures are in `AtomicFileReplacementTest`; [Android debug build + JVM tests #221](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52831956593) passed. This syncs the temporary file; directory-entry durability across sudden power loss has not been demonstrated.
- [x] Change orphan discovery to inspect immediate child files and admit a candidate when an immediate filename ends in `.csv`, even when Metadata.csv is absent. Metadata.csv-only and source-CSV-only folders qualify.
- [x] Do not use a recursive-only CSV search for the original immediate-child recovery contract. A nested-only CSV does not satisfy that predicate.
- [x] Recovered folders have explicit catalogue status. Persisted `RECORDING` after process restart resolves to `UNVERIFIED`; sidecar `INCOMPLETE` or `RECORDING_INCOMPLETE.txt` resolves to `INCOMPLETE`; only an explicit successful terminal status resolves to `COMPLETED`. No writers are resumed or tails repaired.
- [x] Avoid duplicate catalogue entries by canonical path; the list merges roots and applies canonical-path deduplication. The focused duplicate-root fixture passed in #211.
- [x] Isolate a bad/unreadable directory so it does not hide other recordings; each directory is loaded independently and a failing directory is logged/skipped without aborting neighboring entries. The focused isolation fixture passed in #211.
- [x] Keep media-only recovery distinct from CSV-based recording recovery; media-only folders do not satisfy the CSV candidate predicate.
- [x] Align Manifest.csv generation with P0-A writer quiescence. It is generated only after poller/producer/queue barriers and writer close attempts; it is not evidence that rows survived a process death.

**P0-C implementation evidence (2026-12-31):** [Android build/JVM tests #201–#208](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52824299734) passed. #204 covers immediate-child CSV discovery and Metadata v3 readback; #205 validates the corrected initial-Metadata-before-writer-open order; #206 validates the persisted RECORDING/COMPLETED/INCOMPLETE/UNVERIFIED model and Records list/Details UI; #207 tests zero-byte CSV candidate behavior; #208 tests media-only exclusion. [#211](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52825189381) passed the focused canonical-path deduplication and per-directory failure-isolation fixtures. [#221](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52831956593) passed atomic metadata replacement failure/replace tests. [#225](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52901730115) passed the pure-JVM discovery fixture for the app-private root, both legacy roots, null-external-path fallback and overlapping-root deduplication. These are host/CI validations, not Android device or process-death fixtures.

**Atomic metadata replacement fixtures:**
- [x] Verify complete replacement, previous-snapshot preservation on temp write/sync failure and rename failure, temporary-file cleanup, and primary/suppressed cleanup error ordering. [Android debug build + JVM tests #221](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52831956593) passed.

**P0-C fixtures:**
- [x] CSV-only orphan without Metadata.csv is a candidate; missing/stale status resolves to UNVERIFIED.
- [x] Zero-byte immediate CSV satisfies the presence predicate and is not reported as verified data.
- [x] Metadata.csv-only, nested-only CSV and media-only folders follow the documented predicate (Metadata-only accepted; nested-only and media-only rejected).
- [x] Existing catalogue paths are not duplicated; canonical-path deduplication is covered by the focused duplicate-root test in #211.
- [x] `discoverRecordingDirectories` scans app-private `filesDir`, external `Recordings/` and private `Recordings/`, applies the immediate-child CSV predicate and deduplicates overlapping roots including the null-external-directory fallback. The focused host fixture passed in [#225](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52901730115).
- [ ] Metadata initial/checkpoint/final writes preserve the schema and surface write errors (initial/final are covered; checkpoint metadata rewrite remains open until P0-B).
- [ ] Process death before stop leaves a discoverable UNVERIFIED recording, with a retained fixture from an Android process-death test. The host pipeline now verifies the discovery/status policy, but it does not simulate an OS process kill.
### P0-D — Deterministic failure, process-death and persistence test suite

Source plan: [P0-D failure/crash fixture audit](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/P0D_DETERMINISTIC_FAILURE_AND_CRASH_FIXTURE_AUDIT_2026-12-29.md) and [first-event flush audit](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/REBUILD_FIRST_EVENT_FLUSH_WINDOW_AUDIT_2026-12-30.md).

- [ ] Build host-side JVM fixtures for writer ownership, fake clocks, state transitions, metadata bytes, CSV parsing/escaping, recovery predicates, checkpoint math and injected failures. The combined initial-metadata → source CSV → finalization → repository discovery/readback host slice is implemented. Pure-JVM root discovery covers private and legacy roots plus overlap/fallback behavior; the Android `Context` adapter, full Android catalogue integration and process-death integration remain open.
- [ ] Add Android instrumentation tests for SensorManager/LocationManager registration, permission revocation, foreground service lifetime, wakelock and actual file-descriptor cleanup.
- [ ] Add deterministic fake writer/source/media interfaces; do not make all tests depend on Robolectric if the coordinator can be pure Kotlin.
- [ ] Test open/write/flush/close failure, disk full, partial file, rejected source, duplicate stop, stop/poll race, checkpoint/stop race and process death at every state transition.
- [ ] Test bounded queues/backpressure under fast sources and slow storage. Do not copy the original fixed 50 MiB source-drop threshold or invent a new arbitrary product cap.
- [ ] Preserve fixture artifacts: output files, row counts, file sizes, hashes, log/error state, catalogue state and Android build/device details.
- [ ] Keep process death, application crash, device reboot and sudden power loss as separate test cases. Do not claim fsync/power-loss durability without a controlled power-cut test.
- [ ] Make CI run all host tests on every push; keep device/instrumentation jobs separate and clearly identified.

**P0 completion gate:** P0-A through P0-D are not complete until the host test suite passes, Android-specific paths have instrumentation coverage, and the recovery/status behavior is demonstrated. A green assembleDebug alone is insufficient.

## 5. P1 — source acquisition and per-sensor behavior

### P1-A — Canonical descriptors, settings and sensor correctness

Evidence: [native acquisition bridge](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/NATIVE_SENSOR_ACQUISITION_BRIDGE_AND_EVENT_GATE_1.72.md), [sensor settings/live dispatch separation](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/SENSOR_SETTINGS_TO_LIVE_DISPATCH_SEPARATION_1.72.md), [uncalibrated selection](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/UNCALIBRATED_SENSOR_SELECTION_STATIC_TRACE_1.72.md).

- [ ] Replace the global-only sampling UX with typed per-source settings and correct groups, bounds, presets, custom period/frequency conversion and effective sampling state.
- [ ] Build a single descriptor registry for source ID, display name, group, units, ordered fields, default period, capability, permissions, producer and derived-source dependencies.
- [ ] Separate supported capability from current selection and UI placeholder state. Do not show a missing hardware source as recording-capable.
- [ ] Correct Accelerometer versus Linear Acceleration mapping; implement raw/calibrated/uncalibrated selection and explicit fallback warnings.
- [ ] Implement Additional Location Data (GPS/network) and Total Acceleration fan-out when enabled/required, preserving source-specific rates and output schemas.
- [x] Replace legacy `TYPE_ORIENTATION` input with `TYPE_ROTATION_VECTOR` and emit quaternion plus Euler-radian values through `SensorValueTransforms.orientation`; the four-test transform suite is covered by [#232](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52906218716). [ ] Compare quaternion/Euler frame, signs, field order and reset behavior against an original 1.72 recording/device fixture.
- [x] Add Barometer relativeAltitude in metres relative to the recording start.
- [x] Convert Android cumulative step-counter values into steps since this recording's start; handle sensor reset/unavailable cases.
- [x] Correct Battery chargingCurrent units to milliamps and verify sign/charging-state semantics.
- [ ] Verify Compass system bearing contract and keep it separate from Sensor Zoo tilt-compensated compass.
- [ ] Implement exact per-source field names/order/units and event timestamp admission rules.
- [ ] Add fixtures for maximum provider rate, standard/custom intervals, mid-recording changes, unavailable hardware, timestamp alignment and source registration failure.

### P1-B — Location, time correction and device state

Evidence: [Location GPS sampling contract](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/LOCATION_GPS_SAMPLING_CONTRACT_1.72.md), [NTP correction](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/NTP_TIME_SYNCHRONIZATION_AND_TIMESTAMP_CORRECTION_1.72.md), [active-recording settings effects](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/ACTIVE_RECORDING_SETTINGS_EFFECT_MATRIX_1.72.md).

- [ ] Complete GPS and Network location providers, permission-aware setup/rollback, callback cadence and location-interval changes while recording.
- [ ] Implement Location Prewarm as a focus-bound watcher using the original permission precondition; do not silently request permission from the prewarm path.
- [ ] Implement NTP time correction as a separate optional clock-offset service: disabled default, explicit preference/UI state, UDP4 request/response, sample rejection and session-scoped offset. Preserve monotonic sample ordering.
- [ ] Implement Battery, Battery Temp, Brightness and Activity source semantics with explicit capability/permission errors and lifecycle cleanup.
- [ ] Do not implement an Android Live Activity/Dynamic Island imitation: the original Android module exports are no-ops. Keep the actual foreground notification as a separate function.
- [ ] Validate background/foreground, screen-off, battery state changes, provider disabled, permission denial/revocation and device reboot.

### P1-C — Ordinary Network and Wi-Fi adapters

Evidence: [catalogue Network/Wi-Fi analysis](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/CONTINUED_CATALOGUE_NETWORK_ANALYSIS.md), [Network/Wi-Fi/Parquet parity report](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/NETWORK_WIFI_PARQUET_PARITY_1.71_1.72.md).

- [ ] Implement Network.csv through Android connectivity APIs, including connected transport, reachability, expense state, SSID/BSSID where permitted, strength, IP/frequency and cellular/carrier fields.
- [ ] Use the recovered 2-second default polling plus connectivity-change callbacks; preserve null/unknown values instead of synthesizing data.
- [ ] Implement WiFi.csv independently from Network.csv using Android scan APIs and the recovered 40-second default cadence.
- [ ] Model scan outcomes as typed results (success, throttled/rejected, permission missing, Location services off, timeout/cancelled, platform error). Never pass an explanatory String into array processing.
- [ ] Add bounded scan completion and unregister receivers on success, failure, timeout and cancellation.
- [ ] Validate API-level permission and location-service requirements, Android scan throttling, background limits and OEM behavior.

### P1-D — Bluetooth beacons, GATT and local decoders

Evidence: [Bluetooth recording pipeline](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/BLUETOOTH_RECORDING_PIPELINE_1.72.md), [GATT Device Info modes](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/GATT_DEVICE_INFO_MODE_STATIC_TRACE_1.72.md), [custom decoder loading](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/CUSTOM_BLUETOOTH_DECODER_LOADING_1.72.md), [native scan timeout](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/BLE_NATIVE_SCAN_TIMEOUT_1.72.md).

- [ ] Implement scan setup/teardown, configured peripheral filtering, RSSI selection, raw advertisement streams and BluetoothMetadata.
- [ ] Preserve event timestamps and align raw/decoded/metadata rows.
- [ ] Implement Device Information GATT Off/Scan/Always behavior using the recovered state contract; keep the observed distinction/uncertainty covered by tests.
- [ ] Implement the local bundled/custom decoder registry, file lifecycle, execution and error isolation. Treat decoder code as untrusted input; the original regex gate is not a security sandbox.
- [ ] Keep discovery duration and recording scan lifetime distinct: positive duration has a guarded timeout; a zero value requires explicit lifecycle teardown.
- [ ] Validate Android 12+ Bluetooth permissions, adapter off/on, scan failure, GATT timeout/disconnect, malformed advertisement and decoder exceptions.
- [ ] Keep root Bluetooth diagnostic CSV separate from ordinary beacon capture.

## 6. P1 — local processing and automation

### P1-E — Processing pipeline and Sensor Zoo

Evidence: [Sensor Zoo filter catalogue](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/SENSOR_ZOO_FILTER_CATALOGUE_AND_CONFIGURATION_1.71_1.72.md), [StepWindow capacity/ring-buffer contract](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/STEPWINDOW_CAPACITY_AND_FILTER_RING_BUFFER_1.72.md), [event ingestion and transforms](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/EVENT_INGESTION_TRANSFORM_SENSOR_ZOO_1.72.md).

- [ ] Add a deterministic ordered transform pipeline between acquisition and writers. A failure in an optional transform must not corrupt unrelated streams.
- [ ] Implement Orientation AHRS/filter variants, including input requirements, calibration/reset behavior, output replacement/append semantics and quaternion conventions.
- [ ] Implement both StepWindow algorithms (Adaptive and Windowed Peak) with exact capacity arithmetic, ring overwrite, startup gate, signal conditioning, cooldown and timing semantics.
- [ ] Implement Sensor Zoo compass as a separate tilt-compensated algorithm; test cardinal directions, quadrants, zero/invalid vectors and missing gravity/magnetometer.
- [ ] Implement Location route filtering/linear-referencing integration and the additional distance/marker/offset fields.
- [ ] Implement Location Cloaking in the recording transform pipeline, not only as a stored setting/helper.
- [ ] Implement Orientation Set Zero and its one-shot baseline/reset annotation.
- [ ] Implement Standardise Units & Frames only for source families where the 1.72 side-effect trace establishes a real data-transform effect; do not invent conversions for a setting that has no local Android transform callsite.
- [ ] Add deterministic numerical fixtures (normal vectors, NaN, infinity, missing optional inputs, invalid dt, sensor reset, timestamp reversal) and original-output comparisons.

### P1-F — Local Rule Engine and geofence

Evidence: [Rule Engine runtime/UI contract](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/RULE_ENGINE_RUNTIME_AND_UI_1.72.md), [geofence and Map Selector](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/GEOFENCE_MAP_SELECTOR_AND_RULE_EVALUATION_1.72.md).

- [ ] Add typed Rule/Condition/Action models and local persistence.
- [ ] Implement the recovered local condition families, source namespaces, operators, On Change/Every Time transition state, per-source event cache and freshness behavior.
- [ ] Implement ordered local actions: sampling, tag, annotation, notification, tone, pause, resume and end.
- [ ] Implement event-driven evaluation plus periodic evaluation when no new sensor events arrive.
- [ ] Implement circle/polygon geofences, Haversine distance, even-odd polygon containment, location accuracy/provider loss and the recovered cached-location semantics.
- [ ] Serialize rule actions with manual stop, checkpoint, microphone lifecycle and recording state transitions; avoid action deadlocks/reentrant stop.
- [ ] Implement local Rule logs/Rules.csv semantics and Console display.
- [ ] Exclude MQTT triggers, HTTP/remote actions, Study/account guards and product-imposed rule/condition/action count limits.
- [ ] Test action ordering, stale cache, notification/audio permissions, timezone/DST, geofence boundaries and process death.

### P1-G — Route Editor, GeoJSON and linear referencing

Evidence: [Route Editor/linear referencing](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/ROUTE_EDITOR_AND_LINEAR_REFERENCING_1.72.md), [DocumentPicker asset size trace](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/DOCUMENT_PICKER_ASSET_SIZE_NATIVE_TRACE_1.72.md).

- [ ] Implement route point models, ordered geometry, numeric/categorical labels, save/discard and Undo.
- [ ] Implement GeoJSON import for FeatureCollection, Feature, LineString, MultiLineString, Point and GeometryCollection, with explicit invalid geometry/coordinate handling.
- [ ] Consume the native asset size as a nullable value correctly; distinguish positive size, SQL NULL and absent column without reproducing the original closure-slot alert defect.
- [ ] Implement export and import without arbitrary 5,000-point, 32-character label or file-size product caps. Enforce only real resource/path/platform limits.
- [ ] Implement route projection/interpolation for along-route distance, marker and cross-track offset; cover loops, endpoints, categorical labels, GPS offset and stale/backwards timestamps.
- [ ] Add deterministic geometry/codec fixtures and Android file-picker/map interaction tests.

## 7. P1 — Records, annotations, tags and naming

Evidence: [Tags semantics](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/TAGS_SCREEN_AND_RECORDING_TAG_SEMANTICS_1.72.md), [Smart Name/cache](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/SMART_NAME_AND_CACHED_LOCATION_NAMING_1.72.md), [recording end/catalogue order](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/RECORDING_END_CATALOGUE_COMMIT_ORDER_1.72.md).

- [ ] Make the Records catalogue segment-aware and recovery-aware, preserving stable path/session identity and correct duration/source/file summaries.
- [ ] Complete sort, metadata/tag filter, multi-select, batch export/delete, nested media deletion and cache cleanup. Await filesystem operations and report failures; do not report deletion success before it succeeds.
- [ ] Complete Annotation.csv: press-in/press-out duration, empty-text bookmark events, automatic Orientation reset annotation, timestamp ordering and CSV round-trip. Decide and document the original comma-normalization quirk rather than losing user text.
- [ ] Keep recording tags in the rebuild-local catalogue model, but materialize the required Tags.csv sidecar for compatible export workflows. Do not claim the service already writes Tags.csv.
- [ ] Complete Tags editor behavior: duplicate normalization, bulk add/remove, partial/full selection and long Unicode/delimiter-safe persistence without arbitrary text-length caps.
- [ ] Implement Smart Name with the recovered location priority and clear fallback to date when geocoding is unavailable.
- [ ] Implement cached-name lookup/storage with explicit cache policy; do not reproduce arbitrary product-side entry caps.
- [ ] Implement filename token resolution at export time, including UTC/local/device/session fields. Keep segment display titles separate from stable UTC/path identity.
- [ ] Add round-trip tests for Unicode, commas, quotes, CR/LF, duplicate tags, timezone/DST, geocoder failure, missing location and nested segment paths.

## 8. P2 — local Camera and Microphone

Evidence: [native capture/media adapters](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/NATIVE_CAPTURE_ADAPTERS_AND_MEDIA_1.71_1.72.md), [media file persistence](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/MEDIA_FILE_PERSISTENCE_1.72.md), [microphone checkpoint persistence](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/MICROPHONE_CHECKPOINT_PERSISTENCE_1.72.md).

- [ ] Implement local Camera photo/video capture, permission/device/format/mode/FPS settings, flash behavior, cancellation and output file finalization.
- [ ] Implement local Microphone MediaRecorder lifecycle, temporary-file staging, audio/level CSV behavior and final media move.
- [ ] Integrate camera/microphone with P0-B segments. Finalize media under the segment being closed before advancing the session directory; avoid same-destination replacement.
- [ ] Ensure every media stop/move/unlink/dispose is attempted and awaited during normal stop, failure, checkpoint and service destruction.
- [ ] Keep camera/microphone local even though their original code has remote transport branches. No HTTP/MQTT/photo upload behavior.
- [ ] Test Android permission denial/revocation, background policy, device variants, interrupted recording, failed move/unlink, media hashes, duration and actual playback.

## 9. P2 — full local export subsystem (seven formats)

**Static export contracts are already documented.** See [format matrix](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/EXPORT_FORMAT_MATRIX_1.71_1.72.md), [preferences/worker handoff](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/EXPORT_PREFERENCES_AND_HANDOFF_1.72.md), [Parquet implementation analysis](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/EXPORT_UPDATE_ANALYSIS_1.72.md) and [Combined CSV reducers](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/COMBINED_CSV_RESAMPLING_AND_AGGREGATION_1.71.md).

### Shared export infrastructure

- [ ] Introduce typed ExportRequest/ExportResult and an exporter interface per format.
- [ ] Implement a FIFO single-worker export queue; do not run multiple large exports concurrently against shared mutable state.
- [ ] Preflight free space using a documented estimate; stage to a temporary file/directory; only publish with a successful final move; clean staging on every failure/cancellation.
- [ ] Add local destination selection (Storage Access Framework/document tree) and permission/reopen behavior. Do not require cloud/share integrations.
- [ ] Materialize Tags.csv when required by the original export pipeline without mutating unrelated source CSV data.
- [ ] Implement filename token/preset resolution from the 1.72 contract, including local time at export time. Do not implement format/filename Pro gates or rejection rules.
- [ ] Use a quote-aware CSV parser for the rebuild even where original serializers split literal commas; add large-file/streaming behavior with real resource-aware handling.
- [ ] Keep source recording files unchanged. Cache only when source identity and all relevant options make the cached artifact valid.

### Format implementations

- [ ] **ZIP:** include original-compatible recording files and media; implement staging/final move/cleanup, collision-safe behavior, timestamps, hidden files and nested paths. Verify that Manifest.csv and rebuild-only catalogue state are handled intentionally.
- [ ] **JSON:** flat sensor-tagged rows, exact field conversion rules, metadata/tags/annotation inclusion and deterministic handling of null/missing/extra columns.
- [ ] **Combined CSV:** implement left-closed/right-open time bins, configured interval, numeric reducers (min/max/average/median), categorical reducers (first/mode/last), tie handling, forward-fill and up/down-sampling options. This is not a naive timestamp join.
- [ ] **SQLite:** per-source tables and required metadata/tags representation; safe identifier/value binding, consistent type inference and completion before returning the database.
- [ ] **XLSX:** generate a real `.xlsx` workbook with one sheet per source, 1.72 Results/Metadata ordering, unique safe sheet names and no copied 10,000-row app-imposed cap. Do not ship XML SpreadsheetML with a misleading extension.
- [ ] **KML:** export the Location route with correct coordinate/time fields, XML escaping, encoding and malformed/missing-location handling.
- [ ] **Parquet-in-ZIP:** implement as a conversion/export stage over a completed recording, not as the live recording format. Convert eligible CSV streams individually; preserve Metadata.csv, Tags.csv, Manifest.csv and non-CSV media/assets; retain unconvertible CSVs and report them explicitly.
- [ ] **Parquet settings:** Full and Balanced defaults; Compact is float32 only for eligible numeric columns; keep time, seconds_elapsed, timestamp, latitude and longitude at full precision; Zstandard Balanced=3 and Smallest=9.
- [ ] **Parquet schema:** implement the recovered string-column whitelist and first-data-row type inference (strict signed 64-bit integer, then floating-point, otherwise text), with nulls for missing trailing values and explicit CSV fallback for incompatible rows.
- [ ] **Parquet native/library choice:** select an Android-compatible Parquet writer and Zstandard implementation after a dependency/ABI/proguard/size review. The original 1.72 ARM64 `libsensorlogger-parquet.so` is valuable reference evidence, not an instruction to copy its binary. Preserve a clear error/result contract rather than the original ambiguous null-on-native-error path.
- [ ] **Parquet validation:** cover zero-byte, header-only, quoted-comma, malformed, mixed-type, overflow, null, fallback and large files; validate output with an independent Parquet reader and inspect Zstandard compatibility.
- [ ] Add golden input/output fixtures for every format, plus cancellation, destination failure, existing-file collision, failed final move and cache invalidation.

## 10. P2 — Settings, navigation and native UI parity

- [ ] Replace unavailable placeholders with working local backends or explicit, accurate unavailable states. A visible menu item is not functional parity.
- [ ] Implement per-source sampling/config editors, calibration, Additional Data, unit/frame options, BLE/GATT settings, annotations, checkpoint, timestamp/NTP, export settings and the settings controls traced in 1.72.
- [ ] Implement configuration backup/restore with the recovered JSON allowlist, validation/merge behavior and Zstandard envelope; test actual clipboard payload round-trip and corrupt/malformed input.
- [ ] Implement local navigation, save/discard, RESET semantics, editor draft persistence and back-button/gesture paths for in-scope screens.
- [ ] Complete Logger/Records/Settings/Details/Route/Rule/Export interactions: taps, long press, drag/reorder, swipes, disabled state, confirm/cancel, errors and empty states.
- [ ] Capture rebuild screenshots on target devices and compare layout/geometry against original 1.72 screenshots. Do not attempt to reproduce account/paywall screens or cloud backends.
- [ ] Keep Android Live Activity absent; implement actual foreground notification, Keep Awake and Proximity Lock behavior separately.

## 11. P3 — Android lifecycle, device integration and release

- [ ] Implement and validate Record-on-Boot using Android receiver/permission/lifecycle constraints. Start a new session only when the persisted setting and boot marker authorize it; prevent duplicate starts.
- [ ] Validate foreground service types/permissions on supported Android versions, background restrictions, wake locks, notification denial and OEM process management.
- [ ] Validate screen-off, proximity behavior, Keep Awake restoration and cleanup after all stop/failure paths.
- [ ] Add device compatibility matrix for Android API level, available hardware, location providers, Wi-Fi scan limits, Bluetooth/GATT, camera and microphone.
- [ ] Add release build/signing/versioning, install/upgrade data migration and recovery regression gates.
- [ ] Keep MCP/remote integrations out of scope unless the local-only rebuild is complete and scope is explicitly changed.

## 12. Separate original-app runtime validation lane

These fixtures validate the source contract. They do **not** replace rebuild tests and should be recorded separately in `inspect-original-apks/analysis`.

- [ ] **RT-01 Start/admission/stop:** capture normal first native start, first event, immediate/duplicate start, final batch, stop cleanup and native/provider handoff.
- [ ] **RT-02 Checkpoint:** exercise Relative and Time-of-Day transitions, active Microphone branch, segment directories, media hashes/playability and DST/timezone behavior.
- [ ] **RT-03 Recovery/metadata:** orphan folder variants, Metadata bytes, start/checkpoint writes, timezone rewrite and process death.
- [ ] **RT-04 Failures/durability:** open/write/close, checkpoint and stop failures; keep process death distinct from power loss.
- [ ] **RT-05 Sensors/Location:** rate/timestamp, sleep/resume, hardware fallback, GPS/network cadence, permission and provider behavior.
- [ ] **RT-06 Network/Bluetooth:** connectivity variants, Wi-Fi scan rejection/throttle/timeout, BLE advertisements/GATT/decoder behavior and OEM differences.
- [ ] **RT-07 Media:** camera/microphone permission, output, stop, checkpoint, failed move and interrupted media.
- [ ] **RT-08 Algorithms:** Sensor Zoo, StepWindow and transform output vectors on actual recorded artifacts.
- [ ] **RT-09 Rule Engine/geofence:** condition transitions, freshness, action ordering, notifications/audio and conflicts with stop/checkpoint.
- [ ] **RT-10 Route Editor:** file import, GeoJSON geometry, point editing, route projection and GPS behavior.
- [ ] **Export fixtures:** exact bytes, file inventory, independent readers and fallback behavior for all seven formats, especially Parquet.

## 13. Recommended execution order

1. **P0-A.1 — ownership and state machine:** establish the JVM-testable coordinator, explicit writer ownership, idempotent close and transactional startup rollback.
2. **P0-A.2 — ordered admission and stop:** serialize callbacks/writes, add the STOPPING admission gate, quiesce producers, drain accepted events and make concurrent stop calls share one finalization result.
3. **P0-A.3 — first-event durability and cleanup:** implement the first-event persistence barrier, aggregate cleanup failures, and make all terminal outcomes explicit.
4. **P0-D host-test foundation in parallel:** add fake sources/writers/clocks and deterministic failure injection with P0-A; tests must be introduced alongside each behavior, not after implementation.
5. **P0-A vertical slice gate:** prove one-source start → first persisted event → stop/drain/close → repository reopen, first on the host and then with one real Android source/device smoke test.
6. **P0-B:** add stable sessions/segments and checkpoint rotation on the proven P0-A coordinator.
7. **P0-C:** implement initial/checkpoint metadata lifecycle, orphan discovery, truthful incomplete status and segment-aware repository behavior.
8. **P0-D completion:** finish Android instrumentation, process-death and failure fixtures; only then call the recording core trustworthy.
9. **P1-A/B:** correct sensor schema/configuration and Location/time/device-state paths.
10. **P1-C/D:** ordinary Network/Wi-Fi and Bluetooth/GATT/decoders.
11. **P1-E/F/G:** processing/Sensor Zoo, Rule Engine/geofence and Route Editor/linear referencing.
12. **P1 Records:** annotations, tags, Smart Name/cache, segment-aware catalogue and delete/export actions.
13. **P2 media:** Camera/Microphone with checkpoint integration.
14. **P2 exports:** shared worker/staging first, then CSV/JSON/SQLite/XLSX/KML/ZIP and Parquet-in-ZIP.
15. **P2 UI/settings:** complete local controls and interaction parity against the already mapped screen inventory.
16. **P3:** boot/device lifecycle, release validation and compatibility matrix.

The order is dependency-aware: **recording correctness is the immediate critical path**. Do not expand source adapters, media, export implementation or UI polish ahead of the P0-A vertical slice and the P0-B/P0-C persistence gates. Independent pure-format fixtures or dependency research may proceed in parallel when they do not change the recording architecture or divert the critical-path work.

## 14. Definition of done

A feature is complete only when all applicable checks pass:

- Its source-derived behavior and any intentional deviation are linked in this document or the corresponding focused report.
- Its implementation is present in the Kotlin branch; a screen or placeholder alone does not count.
- Pure logic has deterministic JVM tests and filesystem behavior has failure tests.
- Android API/permission/lifecycle behavior has instrumentation or a recorded device fixture.
- Its output is validated against original 1.72 artifacts where file compatibility matters.
- Errors, partial completion, cancellation and recovery are explicit; no silent data loss or false "completed" status.
- CI builds the app and runs the relevant host test suite.
- User-facing documentation accurately describes what the app currently writes and exports.

## 15. Primary evidence links

- [Analysis status](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/ANALYSIS_STATUS.md)
- [Analysis TODO / runtime validation lane](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/ANALYSIS_TODO.md)
- [Static coverage gap audit](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/STATIC_COVERAGE_GAP_AUDIT_2026-12-29.md)
- [Original-to-rebuild recording/persistence gap audit](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/RECORDING_PERSISTENCE_REBUILD_GAP_AUDIT_1.72.md)
- [Feature skeleton / architecture](FEATURE_SKELETON.md)
- [Historical 1.71 parity notes](PARITY_TODO.md)
