# Original APK analysis TODO

**Status date:** 2026-12-16  
**Branch:** `inspect-original-apks`  
**Companion status:** [ANALYSIS_STATUS.md](ANALYSIS_STATUS.md)

This is the working task list for completing the original Sensor Logger 1.71/1.72 reverse engineering. It is an analysis plan, not an implementation checklist. Do not start Kotlin implementation from an item until its behaviour is sufficiently evidenced and the relevant contract is recorded.

## Priority 0 — native sensor acquisition (static analysis complete)

- [x] Recover `Llz7.i(ReadableArray)`, including descriptor storage, threshold setup and queue reset.
- [x] Recover `Llz7.e(List)`, including source dispatch, sensor resolution, unregister/re-register behaviour, requested sampling-period conversion and max-report-latency input.
- [x] Map Android sensor types to original app source names, including API-gated sensors and duplicate-source aliases.
- [x] Trace missing hardware, unsupported sensor types, false registration return and thrown registration exceptions.
- [x] Recover `Llz7.k()` and `Llz7.l()`, including start/reset, location cleanup, global listener unregister, final queue handling and HandlerThread shutdown.
- [x] Trace the `kz7` SensorEventListener callback and payload fields, accuracy, orientation conversion, pedometer baseline and barometer relative-altitude baseline.
- [x] Recover timestamp clock-domain conversion and the shared HandlerThread path.
- [x] Separate hardware sampling period, Android max report latency, native per-source filtering, app-side queue timing and the existing JavaScript gate.
- [x] Trace fused/GPS/network location callback dispatch and the fine/coarse permission mismatch.
- [x] Trace React host pause/resume/destroy and the BackgroundService foreground-notification/start/stop/task-removal path.
- [x] Compare the retained native acquisition/service classes between 1.71 and 1.72.
- [x] Publish [NATIVE_SENSOR_ACQUISITION_LLZ7_1.71_1.72.md](NATIVE_SENSOR_ACQUISITION_LLZ7_1.71_1.72.md) with Smali anchors, pseudocode, contracts, parity requirements and runtime fixtures.

**Static-analysis exit:** core acquisition path documented. This does not mean runtime parity is proven.

### Residual acquisition-specific gaps

- [ ] Recover the delayed event-flush Runnable body (`ba`) and confirm exact reschedule semantics.
- [ ] Resolve the fused LocationRequest builder (`kx4`) method semantics.
- [ ] Resolve fallback sensor-selection helper `b41.Y(list)`.
- [ ] Run the sensor-rate, timestamp, duplicate-sensor, location-permission, background-service and repeated start/stop fixtures listed in the native acquisition report.

## Priority 1 — finish native capture-source contracts

- [x] Trace `BackgroundService.smali` foreground notification, start/restart entry point, task removal, destruction, permission-dependent foreground-service type and promotion fallback (static evidence in the native acquisition report).
  - [ ] Foreground notification creation/update/removal.
  - [ ] Service start, restart, task removal and destruction.
  - [ ] Permission checks and Android-version-specific branches.
  - [ ] Wake-lock acquisition/release and failure paths.
- [ ] Trace the remaining native source adapters individually:
  - [ ] Location / fused or platform location provider.
  - [ ] Battery state, temperature and charging current.
  - [ ] Light / brightness and other device-state sources.
  - [ ] Activity, step counter/pedometer and barometer.
  - [ ] Network connectivity / cellular generation / IP metadata.
  - [ ] Camera capture metadata and media-file lifecycle.
  - [ ] Microphone/audio capture, quality settings and teardown.
  - [ ] Hinge and other device-specific sensors where supported.
- [ ] For each source, document:
  - [ ] Source name and enabled/configuration descriptor.
  - [ ] Native API and required permissions.
  - [ ] Requested interval and actual callback cadence semantics.
  - [ ] Event timestamp source and unit.
  - [ ] Payload schema, units, nullability and normalization.
  - [ ] Failure, unavailable hardware and permission-denial behaviour.
  - [ ] Stop/cleanup path and local file side effects.
- [ ] Reconcile the native payload contracts with the JS `gotData` → `transformData` → `cloakData` → `standardiseData` → Sensor Zoo → writer pipeline.

**Exit criterion:** every in-scope capture source has a source-level contract and no source is represented by a guessed placeholder.

## Priority 1 — recording persistence and recovery

- [ ] Trace the concrete CSV writer implementation and all callees.
  - [ ] Determine create/truncate/append semantics when a file already exists.
  - [ ] Determine buffering, flush, close and error propagation.
  - [ ] Determine whether close implies fsync or any durability guarantee.
  - [ ] Determine CSV quoting/escaping and line-ending behaviour per writer.
  - [ ] Determine handling of invalid values, embedded delimiters and newlines.
- [ ] Trace checkpoint failure and concurrency paths.
  - [ ] Partial `Promise.all` failure and already-started writer operations.
  - [ ] Checkpoint overlapping with incoming events or stop.
  - [ ] Writer-map state after failed close/reopen.
  - [ ] Segment counter/catalogue update ordering.
- [ ] Trace interruption recovery against actual directory/file logic.
  - [ ] Determine how partial final rows are treated.
  - [ ] Determine whether metadata is rewritten or reconstructed.
  - [ ] Determine whether missing segment files or media files are detected.
  - [ ] Keep catalogue reconstruction distinct from data repair.
- [ ] Recover recording delete semantics for CSV, metadata, camera/audio media and catalogue entries.
- [ ] Reconcile Metadata.csv time fields, timezone, schema version and exact delimiter rules.

**Exit criterion:** file lifecycle, failure semantics and recoverability are described as explicit state transitions; unsupported durability claims are labelled unresolved.

## Priority 1 — export completeness

- [ ] Build a single export matrix covering every format, option and source file.
  - [ ] JSON.
  - [ ] SQLite.
  - [ ] XLSX.
  - [ ] Combined CSV.
  - [ ] KML.
  - [ ] ZIP / raw recording archive.
  - [ ] Parquet.
- [ ] For each format, trace input selection, filtering, filename generation, metadata inclusion, media inclusion, output layout and cleanup.
- [ ] Trace the complete Combined CSV algorithm.
  - [ ] Bin boundary inclusivity and timestamp alignment.
  - [ ] Numeric aggregation options and even-count median.
  - [ ] Categorical mode ties and missing values.
  - [ ] Upsampling / forward-fill behaviour and gaps.
  - [ ] Annotation and nonnumeric source handling.
- [ ] Trace JSON and SQLite schemas, types, nulls and relationship/metadata layout.
- [ ] Trace XLSX worksheet naming, cell typing, row/column limits and media behaviour.
- [ ] Trace KML route source selection, coordinates, timestamps and malformed/missing-location handling.
- [ ] Trace ZIP directory structure, path preservation and archive naming.
- [ ] Confirm Parquet schema inference, text whitelist, empty/header-only files and CSV fallback with fixtures.
- [ ] Compare every export option visible in the original UI with the implementation branch that consumes it.
- [ ] Document known original defects separately from compatibility requirements and recommended rebuild corrections.

**Exit criterion:** no export option is left as a UI-only label; each has a traced code path, output contract or explicitly recorded unresolved status.

## Priority 1 — records, filters and naming parity

- [ ] Complete the Recordings screen interaction inventory.
  - [ ] Sorting choices and comparator behaviour.
  - [ ] Tag filter AND/OR semantics and empty selections.
  - [ ] Bulk selection, partial selection and filtered-list index handling.
  - [ ] Rename, delete, duplicate path and missing directory behaviour.
  - [ ] Duration calculation and display formatting.
- [ ] Trace all filter controls and Sensor Zoo settings from UI state through persisted configuration to event processing.
- [ ] Inventory every built-in Sensor Zoo processor and its inputs, outputs, replacement semantics, units and failure behaviour.
- [ ] Trace custom processor/plugin loading only insofar as it is a local feature; exclude remote plugin services.
- [ ] Verify all filename presets and token sequences against the UI labels.
- [ ] Trace Smart Name geocoder input/output, cache matching and fallback when geocoding fails.
- [ ] Document locale, timezone and daylight-saving effects on display names and filenames.
- [ ] Record each observed original UI bug and make an explicit parity-versus-correction decision.

**Exit criterion:** every local Records/filter/naming control has a mapped state variable, action, persistence effect and resulting file/catalogue behaviour.

## Priority 1 — UI parity inventory

- [ ] Build a screen-by-screen UI parity matrix against the original APK.
- [ ] For each screen/dialog, capture:
  - [ ] Entry point and navigation destination.
  - [ ] Visible controls, labels, defaults and ordering.
  - [ ] Tap/long-press/swipe interactions.
  - [ ] Dialog validation, cancellation and error states.
  - [ ] Persisted setting changes and immediate side effects.
  - [ ] Dynamic states for unavailable sensors, permissions and active recording.
- [ ] Cover at minimum:
  - [ ] Sensor selection and per-sensor settings.
  - [ ] Capture configuration and naming.
  - [ ] Active recording controls, annotations and status.
  - [ ] Records list, filters, sorting, bulk actions and rename.
  - [ ] Export format/options/destination flows.
  - [ ] Local processing / Sensor Zoo configuration.
- [ ] Separate visual geometry/style observations from behaviour contracts.
- [ ] Keep CardNest as an architecture/code-organization reference only; do not copy its UI.

**Exit criterion:** a native Android Views/XML implementation can be built from the matrix without inventing screen structure or interaction behaviour.

## Priority 2 — version delta and evidence quality

- [ ] Produce a complete 1.71/1.72 APK inventory comparison.
  - [ ] Manifest and permissions.
  - [ ] Native classes and methods.
  - [ ] React Native bridge modules.
  - [ ] Hermes bundle strings/functions and relevant call paths.
  - [ ] Resources and UI strings.
  - [ ] Native libraries and exported symbols.
- [ ] Identify which reports describe 1.71 baseline, 1.72 behaviour or shared behaviour.
- [ ] Verify every source anchor against the checked-in reproducible trace or APK extraction output.
- [ ] Add exact source anchors to reports that currently summarize without enough navigation detail.
- [ ] Correct stale or malformed analysis indexes and cross-links.
- [ ] Keep decompiler uncertainty visible; do not convert pseudo-source into a claim of original source fidelity.

**Exit criterion:** reviewers can identify the source version and evidence basis for every major implementation contract.

## Priority 2 — runtime validation fixtures

Static analysis is not runtime validation. Create reproducible tests using the original APK and record device model, Android version, permissions, settings, steps, observed files and hashes.

- [ ] Sensor-rate fixtures: Max, common presets, custom periods, rate changes mid-recording and unavailable sensors.
- [ ] Timestamp fixtures: compare native event time to elapsed realtime and wall clock; test sleep/resume and clock changes.
- [ ] Lifecycle fixtures: foreground/background, screen off, permission denial, process kill, service restart and normal stop.
- [ ] Persistence fixtures: checkpoint boundary, segment rotation, disk-full/write failure, abrupt kill during write and recovery.
- [ ] Network fixtures: connected/disconnected, Wi-Fi scan success, throttling, permission denial, location off and Android-version differences.
- [ ] Bluetooth fixtures: advertisements, configured peripheral, GATT lookup, decoder success/failure, disconnect and permission denial.
- [ ] Export fixtures: empty recording, one row, header-only file, malformed CSV, quoted delimiters, nulls, mixed types, large files and media.
- [ ] Combined CSV fixtures: exact bin edges, missing intervals, ties, multiple source rates and upsampling.
- [ ] UI fixtures: capture screenshots and interaction outcomes for each parity-matrix screen.

For each fixture, record:
- original APK version and SHA-256;
- device model, Android build and app permissions;
- exact settings and reproduction steps;
- expected result inferred from static source;
- observed result from original APK;
- generated file inventory and SHA-256;
- mismatch analysis and resulting spec change.

**Exit criterion:** a fixture is repeatable by another developer and the expected/observed distinction is explicit.

## Priority 3 — consolidate into implementation-ready specification

- [ ] Update `IMPLEMENTATION_CONTRACTS_1.71_1.72.md` from the focused reports.
- [ ] Create a source-to-Kotlin responsibility map: pure Kotlin/JVM core versus Android platform adapter versus UI.
- [ ] Define canonical event, recording, metadata, segment, catalogue, filter and export models.
- [ ] Define timestamp and unit policy at every boundary.
- [ ] Define compatibility policy for legacy CSV/Metadata.csv and export formats.
- [ ] List original bugs to correct and behaviours to preserve.
- [ ] Add acceptance criteria and test cases for each in-scope feature.
- [ ] Mark a feature implementation-ready only when its source contract and unresolved risks are explicit.

**Exit criterion:** the rebuild can proceed feature-by-feature with no undocumented assumptions about original behaviour.

## Working order

1. Recover `Llz7` and native SensorManager behaviour.
2. Trace BackgroundService and remaining native source adapters.
3. Close writer/checkpoint/recovery uncertainty.
4. Finish export matrix and Combined CSV algorithms.
5. Finish Records/filter/naming and UI interaction matrix.
6. Run original-app/device fixtures.
7. Consolidate the implementation-ready specification.

## Analysis hygiene

- [ ] Update [ANALYSIS_STATUS.md](ANALYSIS_STATUS.md) when a major task changes state.
- [ ] Link each completed task to the report or fixture that proves completion.
- [ ] Do not mark static findings as runtime-tested.
- [ ] Do not mix analysis commits with Kotlin rebuild implementation commits.
- [ ] Preserve the local-only scope boundary.
