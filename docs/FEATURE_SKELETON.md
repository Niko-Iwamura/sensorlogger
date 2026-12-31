# Feature skeleton — local Sensor Logger rebuild

**Target behavior:** original Sensor Logger **1.72** (Android).  
**Implementation:** native Kotlin / Android Views in `com.zcode.sensorlogger`.  
**Scope:** local capture, recording, persistence, processing, browsing and export.

This is the feature and component blueprint for the rebuild. It is not a claim that every listed feature already exists. The existing code is a starting implementation; status labels below distinguish working foundations from incomplete work and planned modules. The older `docs/PARITY_TODO.md` and `docs/ORIGINAL_*.md` files contain 1.71-era investigations; treat them as historical inputs, not as v1.72 proof, unless a behavior has been rechecked against the 1.72 APK. The authoritative implementation order and actionable acceptance checklist are in [docs/IMPLEMENTATION_TODO.md](IMPLEMENTATION_TODO.md); original-app runtime validation remains separately tracked on `inspect-original-apks`.

## 1. Product boundary

### In scope

- Sensor discovery, per-source configuration, live preview and sampling.
- A reliable foreground recording session with independent source producers.
- Local CSV files, Metadata.csv, annotations, tags, segments, manifests and recovery.
- Local processing: filters, transforms, derived sensor data and optional local rules.
- Recordings catalogue, details, search/filter/sort, naming and annotations.
- Local exports and export configuration.
- Android lifecycle integration: permissions, foreground service, reboot start, wake/display behavior where supported.
- Device capabilities and root-only diagnostics as separate optional sources.

### Explicitly out of scope

- Account, subscription, plan/entitlement and quota logic.
- Cloud sync, MQTT/HTTP upload, remote sharing, cross-device collaboration and cloud-backed Studies/Stories.
- Studies/Stories screens, Watch (Wear OS) sensors, and About Upgrades/Support/Info sections (removed 2026-12-31).
- Artificial product limits: fixed maximum numbers of tags/rules/annotations, arbitrary text-length caps, preset-only choices, premium-format gates, or subscription-based feature restrictions.

Keep genuine Android permission, API, hardware, process, storage and resource constraints. Do not copy product restrictions from the original app into this rebuild.

Camera and microphone are local capture features, not cloud features; keep them in the source roadmap, but do not pretend they work until the Android capture and file finalization paths exist. The local subset of Rule Engine actions may be implemented later; network/remote actions remain out of scope.

## 2. Feature inventory and current baseline

Status meanings:
- **Foundation exists** — source code is present and forms a usable base; parity and failure behavior still need tests.
- **Partial** — some paths work, but important original behavior or source coverage is missing.
- **Not implemented** — currently absent or represented by a placeholder.
- **Evidence-only** — behavior is understood from APK analysis but not implemented/validated on-device.

| Feature | Required behavior | Current rebuild baseline |
|---|---|---|
| Logger home | Original sensor groups, enable switches, preview/eye action, warning state, gear and pinned record controls | **Partial** — LoggerFragment, SensorAdapter and SensorCatalog exist |
| Sensor catalogue | Enumerate device-supported sources; expose units, fields, capability and unavailable state | **Foundation exists** — catalogue exists; source coverage and descriptors need parity work |
| Per-source configuration | Independent enablement, sample period/frequency, custom values, calibration choice and source-specific settings | **Partial** — selection/rate foundation exists; settings and descriptor parity remain |
| Live preview | Current values, recent history and sensor detail/chart screen | **Partial** — View Sensor and chart UI exist; not every source is wired |
| Recording lifecycle | Start, active, stop, completed/incomplete states; one owner for source and writer lifecycle | **Foundation exists** — RecordingService uses a JVM-testable ownership/state coordinator, ordered event queue, producer-quiescence/finalization barrier and aggregated cleanup failures; Android service/device failure fixtures remain open |
| Sensor acquisition | Native sensors, location, platform-polled values, network, Wi-Fi and BLE sources | **Partial** — several phone sensors/location/polled/root sources exist; ordinary Network/Wi-Fi/BLE parity is missing |
| Recording files | Per-source CSV with stable headers, monotonic sample timestamps and elapsed time | **Foundation exists** — headers and first accepted rows cross explicit flush barriers; per-source schemas, timestamp alignment and device behavior still need fixtures |
| Metadata and manifest | Original Metadata.csv schema plus a correct inventory/manifest | **Foundation exists** — initial Metadata.csv precedes producer startup; final snapshot follows queue drain/writer close and uses atomic replacement; checkpoint rewrites and segment inventory depend on P0-B |
| Checkpointing | Relative and local Time-of-Day schedules; close current segment and rotate without losing samples | **Partial foundation** — pure-JVM policy/deadline calculation plus immutable session/segment models and an in-memory ID/path index exist; no service scheduler, persistent segment catalogue or writer rotation is integrated |
| Recovery | Find incomplete folders after process death; restore catalogue entries without claiming damaged files are repaired | **Partial** — repository scanning exists; robust orphan/segment recovery and crash fixtures remain |
| Annotations | Manual timestamped notes, press duration/bookmark behavior, presets and automatic event annotations | **Partial** — basic annotation writer/UI exists; original event semantics remain |
| Tags | Recording-level tags, duplicate handling, editing and filtering | **Foundation exists** — local sidecar and tag filtering exist |
| Naming | Manual name, Smart Name location priority and reusable cached names | **Partial** — manual rename exists; Smart Name and cached-name workflow remain |
| Processing | Location cloaking, compass, orientation zeroing, sample throttling, supported unit/frame conversions | **Partial** — LocationCloaking, compass, rotation-vector quaternion/Euler conversion, relative barometer altitude, recording-relative steps and battery current units exist; original-output fixtures and remaining transforms are open |
| Sensor Zoo | Derived orientation/AHRS, step counting, tilt-compensated compass and route filters | **Not implemented** |
| BLE decoding | Discover/configure peripherals, RSSI selection, raw/metadata/decoded streams and custom decoders | **Not implemented** — scan timing contract is statically understood |
| Camera and microphone | Local media capture, segment/file lifecycle and metadata references | **Not implemented** |
| Records browser | List, details, sort, search/filter, select, rename, tags, delete and open local files | **Partial** — list/details/sort and some local actions exist |
| Exports | ZIP, JSON, Combined CSV, XLSX, KML, SQLite and Parquet-in-ZIP with local save | **Partial** — ZIP/JSON/SQLite/KML/SpreadsheetML foundations exist; Combined CSV, real XLSX, Parquet and output validation remain |
| Export configuration | Aggregation, filename tokens/presets, local destination, temporary staging and cache management | **Partial** |
| Local automation | Optional rules evaluated against current recording data; local actions only | **Not implemented** — keep separate from the capture/write pipeline |
| Boot and device behavior | Start-on-boot handoff, Keep Awake, proximity/display behaviors and Android notifications | **Evidence-only / partial** — the 1.72 receiver/marker/URI/Logger autoStart chain and Settings-helper closure are statically traced; actual Android broadcast, launch and recording remain runtime-unverified |
| Settings and navigation | Settings groups, editor flows, return/discard behavior and all local options | **Partial** — screen hierarchy exists; route interactions and backend coverage need validation |

A present screen, menu item, or source file is not proof that its underlying feature works. Placeholders must be labeled as unavailable until their complete data path exists.

## 3. Runtime architecture

Keep UI, source acquisition, recording ownership, file persistence and export responsibilities separate. The intended flow is:

```text
Settings + Sensor Selection
          |
          v
   Sensor Catalogue
          |
          v
     Source Adapters  <---- Android APIs / hardware / permissions
          |
          v
       Sample Event
          |
          v
  Recording Coordinator ---- Session State / Clock / Annotations
          |
          v
   Ordered Processing Pipeline
          |
          v
     Segment / File Writers
          |
          +------> Metadata + Manifest
          |
          v
   Local Recording Repository
          |
          +------> Records UI
          |
          +------> Export Queue -> Format Exporters -> Local Save
```

The foreground service owns the active session. UI fragments send commands and observe state; they must not own writers or directly start/stop individual producers.

### 3.1 Core domain objects

Create explicit models rather than passing unstructured maps across every layer:

- `SensorDescriptor`: stable source ID, display name, group, fields/units, default period, supported configuration and capability state.
- `SourceConfig`: enabled state and effective source-specific options, including the requested sampling period.
- `Sample`: source ID, measurement timestamp in monotonic nanoseconds, values and optional source metadata.
- `RecordingConfig`: selected descriptors, per-source configuration, metadata values and checkpoint policy captured at Start.
- `RecordingSession`: session ID, directory, wall-clock and monotonic start anchors, current state, active segment and accumulated errors.
- `AnnotationEvent`: session-relative timestamp, text/type and optional press duration.
- `RecordingSegment`: ordered segment index, directory, start/end timestamps and file inventory.
- `RecordingEntry`: catalogue-facing name, timestamps, duration, sensors, tags and size.
- `ExportRequest`: source recording, format, aggregation options, filename pattern and destination.

Use monotonic event time for sample ordering and elapsed time. Derive wall-clock/UTC timestamps from a single session clock anchor; do not mix device wall-clock jumps into sensor ordering.

### 3.2 Source adapter contract

Each source should have a common lifecycle but retain source-specific configuration:

- Describe capability and required Android permissions.
- Prepare and register/start acquisition.
- Emit timestamped samples to the coordinator.
- Stop/unregister and report completion or failure.
- Expose actual effective sampling behavior where the platform allows it.

A source registration failure must not leave the session half-started with writers or previously registered listeners still active. Decide explicitly whether a non-required source failure aborts the whole session or marks that source unavailable; record the reason.

Keep ordinary Android sources separate from root-shell diagnostics. Root access must never be required for ordinary Network.csv, WiFi.csv or BLE capture.

### 3.3 Session lifecycle and writer ownership

Use one serialized coordinator/state machine:

```text
IDLE -> STARTING -> RECORDING -> STOPPING -> COMPLETED
             |           |            |
             +-----------+------------+----> INCOMPLETE (on unrecoverable failure)
```

Required invariants:

1. Only one active session can own the recording directory.
2. Start is transactional: promote the foreground service, create the session, open writers and register producers in a controlled order; roll back everything acquired if startup fails.
3. Stop first prevents new sample admission, then stops/unregisters producers, joins pollers, drains queued events, flushes and closes writers, writes final metadata/manifest state and releases device resources.
4. Every close path is idempotent. A failed close remains visible as a session error; it must not be silently treated as success.
5. The writer is not closed while a producer can still submit data. A timeout is a recorded failure, not permission to race a live producer.
6. Storage errors stop or degrade recording deterministically and leave enough state for recovery.
7. A completed recording is not resumed as the same session. A later Start creates a new session.

Do not let independent sensor callbacks and UI actions race to write/close the same file. Use a single ordered write queue or another design with an equally clear ownership and drain guarantee.

## 4. Logical module skeleton

The current repository has `core/`, `ui/` and `util/` packages. These are **logical boundaries to introduce incrementally**, not a requirement for a risky one-shot package rewrite.

| Logical module | Proposed responsibility / files |
|---|---|
| `core/model` | `SensorDescriptor`, `SourceConfig`, `Sample`, `RecordingConfig`, `RecordingSession`, `RecordingSegment`, `AnnotationEvent`, `ExportRequest` |
| `core/sensors` | `SensorSource`, `AndroidSensorSource`, `LocationSource`, `NetworkStateSource`, `WifiScanSource`, `BluetoothBeaconSource`, `MediaCaptureSource`, `RootChannelSource` |
| `core/recording` | `RecordingCoordinator`, `SessionStateMachine`, `SampleDispatcher`, `RecordingService`, `RecordingWriter`, `CheckpointScheduler`, `SegmentManager` |
| `core/storage` | `RecordingLayout`, `MetadataWriter`, `ManifestWriter`, `AnnotationWriter`, `RecordingRepository`, `RecoveryScanner`, `CatalogueStore` |
| `core/processing` | `SampleTransform`, `TransformPipeline`, `LocationCloaking`, `OrientationZero`, `CompassTransform`, `SampleThrottle`, Sensor Zoo algorithms |
| `core/automation` | Optional local `RuleEngine`, condition evaluation and local action handlers; no remote transport |
| `core/export` | `ExportCoordinator`, quote-aware CSV reader, ZIP/JSON/CombinedCsv/Xlsx/Kml/Sqlite exporters, filename resolver and cache |
| `core/settings` | Typed settings, per-source configuration and migration/default handling |
| `ui` | Logger, View Sensor, Settings, Recordings, Recording Details, annotation and configuration editors |
| `util` | Formatting, clocks, permission helpers and small platform-independent utilities |

Avoid creating empty classes for every row just to make the tree look complete. Add an interface when at least two real implementations or a meaningful test seam require it.

## 5. Recording directory and file contract

A session is a local directory with original-compatible files. The exact layout and headers must be fixture-tested against v1.72 before being treated as final.

Expected file families:

- `Metadata.csv` — session metadata and selected source/rate description.
- One CSV per active data source, preserving the original field names/order where the v1.72 source establishes them.
- `Annotation.csv` — timestamped manual and automatic annotation events.
- `Tags.csv` — recording-level tags where required by the original export/file workflow.
- `Manifest.csv` — rebuild inventory/accounting; do not let a rebuild-only manifest replace original files.
- Segment directories for checkpointed recordings, with a stable index and deterministic source-file naming.

Keep rebuild-only catalogue state (display name, tags, derived duration, import bookkeeping) in a separate local index when doing so preserves original Metadata.csv bytes. Renaming a recording must not rename its identity directory or silently rewrite captured metadata.

### Checkpointing

Support both schedule modes:

- **Relative:** next checkpoint is based on elapsed time from session start.
- **Time of Day:** next checkpoint is based on local wall-clock boundaries, including midnight and timezone/DST transitions.

The original UI exposes 1 h / 3 h / 12 h / 24 h choices. Treat these as presets, not hard maximums; the internal scheduler should support a valid custom duration too. A checkpoint drains and closes the current segment, finalizes its inventory and starts the next segment without stopping the overall session.

### Recovery

At app startup and when opening Records, scan for directories absent from the catalogue. Recover discoverable metadata and index entries, but distinguish:
- catalogue reconstruction;
- a file that exists but may have a truncated tail;
- a missing/invalid metadata file;
- a partially written segment;
- a fully completed recording.

Never label an orphan as repaired merely because a directory contains a CSV file.

## 6. Processing and local feature groups

Implement transforms as separately testable steps with explicit input/output schemas. A failure in an optional transform or decoder must not silently corrupt unrelated source streams.

- **Location:** permission-aware GPS/network sources, precision cloaking and Drop mode.
- **Orientation:** raw Euler/quaternion fields, orientation zeroing and reset annotation.
- **Compass:** distinguish system magnetic bearing from tilt-compensated Sensor Zoo output.
- **Derived sources:** total acceleration, relative altitude and steps-since-start where supported by source data.
- **Standardisation:** apply only to source families for which the original behavior and conversion are established.
- **BLE:** raw peripheral values, event-driven metadata and optional decoded fields; decoder failures are isolated.
- **Sensor Zoo:** AHRS/orientation filters, adaptive/windowed step counter, tilt-compensated compass and route/linear-reference filter.
- **Local Rule Engine (later phase):** evaluate enabled conditions while recording and execute only local actions. Keep it outside the source adapter and writer lifecycle.

## 7. Records and export features

### Records catalogue

The catalogue should support:
- newest/oldest, longest/shortest and name sorting;
- filtering by tags and available recording metadata;
- selection and batch operations;
- recording details, duration/size/source summary;
- rename, tags, annotations and deletion;
- opening individual CSV/media files and importing compatible local recording folders.

Do not hard-code arbitrary item-count or text-length ceilings. Validate only what is needed for safe paths, file formats and platform APIs.

### Exporters

Keep each format independent behind a shared request/result contract:

- ZIP — package the original recording files without modifying them.
- JSON — flat sensor-tagged rows with deterministic field conversion.
- Combined CSV — time-bucketed resampling/aggregation across source streams.
- XLSX — real workbook with one worksheet per source, not XML renamed to an Excel extension.
- KML — location track output from the established location source.
- SQLite — per-stream tables plus the required recording metadata/tags representation.
- Parquet-in-ZIP — convert eligible source CSV streams to individual Parquet files, preserve metadata/tags/manifest sidecars and non-CSV assets, retain CSV fallbacks for unsupported inputs, and package the mixed-format directory as ZIP. Full/Balanced are the defaults; Compact uses float32 only for eligible numeric columns; Zstandard levels are 3 (Balanced) and 9 (Smallest).

Combined CSV needs distinct numeric and categorical policies (aggregation, absolute-value option and upsampling); it must not be implemented as a naïve timestamp join. Parse CSV with a quote-aware parser even if the original parser was less robust.

All exports should use a serialized queue, temporary output, final move only after success, cleanup on failure, and a local save destination. Exporting must not mutate source sensor files. Filename patterns should resolve at export time using session and device metadata.

## 8. Suggested implementation order

### P0 — Make recording trustworthy

1. Complete Android service/device validation of the implemented coordinator, producer shutdown, wake-lock cleanup and failure outcomes.
2. Implement stable session/segment models and checkpoint scheduling (Relative and local Time-of-Day).
3. Implement ordered segment boundaries, per-source writer rotation and idempotent segment catalogue commits.
4. Add checkpoint/stop overlap, per-source close/open failure, Microphone continuation and process-death fixtures.
5. Complete checkpoint-aware Metadata.csv/manifest updates and segment recovery.

**Current state:** the P0-A host-side ownership/queue/finalization mechanisms and P0-C initial/final metadata/recovery foundations exist. The pure-JVM checkpoint policy/deadline calculator passed [CI #237](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52914974698). Immutable session/segment models and an in-memory ID/path index have been added; their tests are running in [CI #245](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52915516831). Persistent catalogue integration, service scheduling, writer rotation and recovery integration remain open. The Android service/device gate remains open; independent model/scheduling work may proceed, but must not be wired into the live service until the P0-A device gate is satisfied.

**Exit condition:** normal start/sample/stop, failed start, immediate stop, storage failure, checkpoint transition, process death and recovery all have deterministic, tested outcomes.

### P1 — Complete the local capture surface

1. Complete per-source descriptors and sampling settings.
2. Correct phone sensor fields/units and derived-source behavior.
3. Complete Location and ordinary Network/Wi-Fi capture.
4. Implement BLE discovery, configured peripheral capture and decoded streams.
5. Complete annotations, Smart Name, cached names and Records filters.
6. Add transform pipeline and the core Sensor Zoo features.

**Exit condition:** selected sources produce correct original-compatible local files and remain independent when another source is unavailable or denied permission.

### P2 — Complete media and exports

1. Camera and microphone local capture/finalization.
2. All six local export formats and exact option semantics.
3. Export names, local save, queue/cache behavior and reopen validation.
4. UI editor/navigation parity for all local settings and recording details.

**Exit condition:** every supported recording can be browsed and exported locally without source mutation or silent truncation.

### P3 — Device integration and optional local automation

1. Start on Boot, Keep Awake, proximity/display behavior and notification behavior on physical devices.
2. Optional local Rule Engine actions and Sensor Zoo extensions.
3. Additional supported device and external sensor sources.

**Exit condition:** behavior is tested on real Android versions/devices; unavailable hardware and denied permissions are reported honestly.

## 9. Test layers and release gates

- **Pure JVM tests:** clocks, scheduling calculations, metadata serialization, CSV escaping/parsing, transforms, aggregators, filename resolver and recovery decisions.
- **Filesystem tests:** writer creation/flush/close failures, temp-to-final move, disk-full simulation where feasible, partial files, segment rotation and recovery.
- **Android instrumentation/device tests:** sensor registration, location permissions, Wi-Fi scan behavior, BLE APIs, foreground service lifecycle, boot receiver, camera/microphone permissions and notification behavior.
- **Golden fixtures:** original v1.72 recordings and output samples. Compare headers, field order, timestamps, metadata bytes, annotation semantics and each export format.
- **Failure matrix:** registration failure, permission revoked during recording, listener/poller still active at stop, immediate stop, duplicate stop, writer failure, close failure, process death and restart recovery.

A green Kotlin compile or GitHub Actions build proves buildability only. It does not prove acquisition, output compatibility, lifecycle correctness or physical-device behavior.

## 10. v1.72 evidence references

The active original-APK analysis is maintained on the `inspect-original-apks` branch. Particularly relevant reports:

- [Analysis TODO](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/ANALYSIS_TODO.md)
- [Analysis status](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/ANALYSIS_STATUS.md)
- [RT-01 start/event/stop validation](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/RT01_START_EVENT_STOP_VALIDATION_1.72.md)
- [P0-A writer cleanup and serialization audit](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/P0A_REBUILD_WRITER_CLEANUP_AND_SERIALIZATION_AUDIT_2026-12-29.md)
- [Checkpoint/segment rebuild contract](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/P0B_CHECKPOINT_SEGMENT_REBUILD_CONTRACT_2026-12-29.md)
- [Android background lifecycle and wake-lock contract](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/LOCAL_ANDROID_BACKGROUND_LIFECYCLE_AND_WAKELOCK_1.72.md)
- [Android Start Recording on Boot trace](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/LOCAL_ANDROID_BOOT_START_TRACE_1.72.md)
- [Record-on-Boot Settings closure proof](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/RECORD_ON_BOOT_CLOSURE_CHAIN_1.72.md)
- [Checkpoint/Record-on-Boot source analysis](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/RECORD_ON_BOOT_CLOSURE_CHAIN_1.72.md)
- [BLE scan duration audit](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/BLE_SCAN_DURATION_RAW_HBC_ALIAS_AUDIT_1.72.md)
- [Interval Tone stop cleanup audit](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/INTERVAL_TONE_STOP_CLEANUP_RAW_HBC_AUDIT_1.72.md)
- [Android Live Activity audit](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/LIVE_ACTIVITY_ANDROID_1.72.md)
- [ZIP temporary-path closure proof](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/ZIP_TEMP_PATH_RAW_HBC_CLOSURE_PROOF_1.72.md)
- [Navigation beforeRemove census](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/BEFORE_REMOVE_LISTENER_CENSUS_1.72.md)

Static evidence and runtime evidence must remain separate. For example, the 1.72 Record-on-Boot closure chain and BLE scan timeout path are statically mapped, but boot behavior and OEM BLE timing still require device tests. The Android Live Activity bridge is a no-op in the inspected APK; do not build a fake Android live activity to mimic an iOS-only UI concept.
