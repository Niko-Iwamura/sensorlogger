# Original APK analysis status

**Status date:** 2026-12-25  
**Working branch:** `inspect-original-apks`  
**Last reviewed source HEAD before this call-graph pass:** `f6e877cfcaad8b23553e1e39deb0f91370208992`  
**Reference application:** Sensor Logger Android 1.72 only  
**Purpose:** Track the completeness of reverse engineering for the local-only native Kotlin rebuild.

## Executive status

The active analysis target is Sensor Logger Android 1.72 only. Existing 1.71/1.72 comparison reports remain historical context, not a requirement for further work. The analysis has moved beyond UI reconnaissance. It now contains source-derived contracts for much of the local recording workflow, including the low-level Android acquisition helper, sensor mapping and payloads, timestamp conversion, registration and teardown, background service lifecycle, battery telemetry, native Activity Recognition and Expo Brightness adapters, Network/NetInfo and interface inventory, microphone/camera media paths, live CSV stream semantics, metadata replacement, checkpoint/segment lifecycle, catalogue operations, naming, annotations, Bluetooth, Wi-Fi capture, and several export paths.

It is **not yet a complete parity specification**. A new source-to-source audit now compares the original 1.72 recording/persistence contracts with the Kotlin implementation on `rebuild-v3.1-parity`. It identifies concrete gaps in writer resource cleanup, event/stop serialization, checkpoint and segment rotation, the per-source pending-buffer cap, metadata lifecycle and interrupted-recording discovery. The immediate work order is recording integrity and persistence first, then deterministic failure/crash fixtures. Export polish follows; MCP is explicitly deferred to the very last stage. Static findings are not runtime validation.

Do not treat this document as a claim that the rebuild is implemented or runtime-validated.

## Scope boundary

### In scope

- Native Android sensor acquisition and per-source sampling settings.
- Recording start/stop, foreground operation, wake locks and lifecycle.
- Sensor and network capture, including Wi-Fi and Bluetooth.
- Recording files, metadata, buffering, checkpointing, segmentation and recovery.
- Recordings catalogue, naming, tags, filters, sorting and bulk actions.
- Sensor Zoo, transformations, annotations and local processing.
- Local exports, export options, file naming and output compatibility.
- UI layout and interaction parity, implemented with native Android UI.
- Compatibility decisions for legacy formats and identified original-app defects.

### Explicitly out of scope

- MQTT.
- Cloud synchronization, accounts and remote storage.
- Cross-device synchronization/sharing.
- Cloud studies/stories or remote publishing.
- HTTP streaming and other remote-service features.

A local Android file picker or local destination provider remains in scope where required for export.

## Evidence-state definitions

- **Documented:** Static APK/DEX/Smali/Hermes evidence has been traced and recorded. This does not imply runtime validation.
- **Partial:** A meaningful portion is documented, but important implementation details or edge cases remain open.
- **Unresolved:** The current evidence is insufficient to specify behaviour confidently.
- **Runtime validation:** Static analysis has produced a testable contract, but output/device behaviour still needs controlled fixtures.
- **Out of scope:** Deliberately excluded from the local rebuild target.

## Current coverage

| Area | State | Current evidence / remaining gap |
|---|---|---|
| APK/Hermes evidence inventory | Documented | 1.71/1.72 archives, Hermes bundle workflow, Smali traces and reproducible source windows are indexed. Pseudo-source is imperfect and must not be treated as original JS. |
| Sensor settings and per-source rates | Documented (static) | Source/type mapping, sampling-period conversion, max report latency, native frequency re-registration and callback payloads are documented. UI/device edge cases still need fixtures. |
| Android sensor acquisition | Documented (static) | `Llz7.i/e/k/l`, shared state maps, `kz7` SensorEventListener, `jz7`/`iz7` location callbacks, `ba.run` queue flush, `kx4` fused LocationRequest builder, `b41.Y` sensor fallback, handler thread, event queue and stop cleanup are traced in [the native acquisition report](NATIVE_SENSOR_ACQUISITION_LLZ7_1.71_1.72.md). Runtime delivery and platform-specific edge cases remain open. |
| Native event bridge / JS gate | Documented | Per-source 95% timestamp gate, strict comparison, frequency update path and Compass-to-magnetometer remapping are documented. |
| Location / battery / light / other native adapters | Partial (Location/GPS interval contract added) | [Location/GPS sampling contract](LOCATION_GPS_SAMPLING_CONTRACT_1.72.md) now distinguishes the user's manually selected 10-second interval from the maximum-rate default, and separates fused `maxUpdateAge=10,000 ms` from the requested interval. Fused, GPS and network request wiring is statically traced; exact default sentinel, in-recording frequency-change caller and provider/runtime cadence still need verification. Battery and TYPE_LIGHT/lux paths are documented. ExpoBrightness effective-window/system fallback and native MotionActivityTracker Google Play services pipeline are traced in focused reports. Android Headphone permission is hardcoded false; other device-state adapters and runtime fixtures remain open. |
| Recording lifecycle | Partial (static start/stop path documented) | [1.72 start/stop admission and event pipeline](RECORDING_START_STOP_ADMISSION_1.72.md) now traces JS listener registration/removal, native descriptor setup, per-source Android registration, native batch queue/final drain, 50 ms listener grace period, JS writer-map admission and Promise.all close semantics. Registration false/exception and late-callback races still need runtime fixtures. Kotlin implementation gaps remain separately listed in [the rebuild gap audit](RECORDING_PERSISTENCE_REBUILD_GAP_AUDIT_1.72.md). |
| CSV writer / buffering | Partial (static event admission traced) | [Start/stop admission trace](RECORDING_START_STOP_ADMISSION_1.72.md) documents how native batches reach JS and how missing writer-map entries drop events; [writer/persistence report](RECORDING_FILE_WRITER_PERSISTENCE_1.71_1.72.md) documents per-source buffers, 50 MiB cap, flush threshold, stream open/write/close and error paths. Runtime race, partial-write and crash/power-loss behaviour remain open. |
| Metadata.csv | Documented (static call graph; runtime fixtures open) | Exact v3 header/fields, units, replacement write and cached rewrite inputs are documented. HBC call graph now proves initial writeMetadata() from internalStartRecording after descriptor normalization and before per-source CSV stream setup; rewriteMetadata() from checkpoint completion after the source rotation Promise.all; and no direct rewrite call in stopRecording. Both helpers fire writeFile without awaiting/returning its Promise, and timezone is re-resolved on rewrite. Native write-failure manifestation, crash windows and byte-for-byte timezone fixtures remain open. See [Metadata writer call graph](METADATA_WRITER_CALLGRAPH_1.72.md) and [recovery/metadata deep dive](INTERRUPTED_RECOVERY_AND_METADATA_LIFECYCLE_1.72.md). |
| Checkpoint and segment rotation | Partial (static flow documented; critical file-open ambiguity open) | [Checkpoint/segment deep dive](CHECKPOINT_SEGMENT_ROTATION_DEEP_DIVE_1.72.md) traces disabled/24h/Relative defaults, Relative vs local Time-of-Day scheduling, exact close→map-clear→reopen order, event-loss gap, Promise.all partial progress, microphone's separate path, split catalogue/title/tag/study update and checkpoint-error continuation. It confirms a static original 1.72 data-loss defect: checkpoint reopens the same CSV path with append=false, truncating prior rows. An original-APK before/after file-hash fixture remains open to verify the observable result. |
| Interrupted-recording recovery | Documented, limited (catalogue reconstruction only) | [Recovery/metadata deep dive](INTERRUPTED_RECOVERY_AND_METADATA_LIFECYCLE_1.72.md) traces root-level orphan discovery, immediate CSV-child predicate, date reconstruction, study/stream tags, per-item error handling and exit-reason telemetry. It does not resume acquisition, reopen old writers or repair CSV rows. The reported S21 new-recording UX is consistent. |
| Recordings catalogue | Partial | Path identity, rename, tags, sorting, filtering and bulk-selection quirks are documented. Delete confirmation/backup warning, selected recording.path mapping, recursive nested-media removal and derived export-variant cleanup (.json/.zip/.csv/.xlsx/.kml/.sqlite; plus .parquet.zip in 1.72) are traced. Original deletion is fire-and-forget and can report success after File.delete failures; rebuild should await and propagate failures. |
| Naming / Smart Name / cache | Partial (1.72 static; segment-title consumer resolved; runtime/output fixtures open) | 1.72 Smart Name and Cache Names are separate settings; cache entries are capped at 20, use first valid location coordinates and a squared-degree proximity threshold; cache hits short-circuit reverse geocoding, while cache misses invoke reverse geocoding only when Smart Name is enabled. Address-priority candidate filtering is traced. The resolved place value gates a segment-title date suffix, but the helper's call site is not recovered. The persisted recording-title reducer (HBC #13690) accepts an explicit caller-supplied title and does not consume the Smart Name closure; traced rename/Integrated-workflow callers pass user text. Automatic main-title assignment is not supported by current evidence. See [SMART_NAME_AND_CACHED_LOCATION_NAMING_1.72.md](SMART_NAME_AND_CACHED_LOCATION_NAMING_1.72.md). All 18 export filename preset IDs and actual sequences, token transforms, path assembly and local-date locale dependence are documented in [FILENAME_PRESET_AND_EXPORT_PATH_AUDIT_1.71.md](FILENAME_PRESET_AND_EXPORT_PATH_AUDIT_1.71.md). The follow-up [export token producer and naming-gate report](EXPORT_TOKEN_PRODUCER_AND_NAMING_GATE_FOLLOWUP_1.71.md) traces the UTC token branch. [The `makePath` argument-contract report](MAKEPATH_ARGUMENT_CONTRACT_AND_UTC_CALLER_BOUNDARY_1.71.md) now establishes the six-argument mapping: argument 0 is passed through as the UTC token; argument 2 separately supplies the Date used by local/epoch tokens. The producer chain for `makePath` argument 0 is now statically resolved in [the export UTC token and worker trace](EXPORT_UTC_TOKEN_PRODUCER_AND_WORKER_TRACE_1.71.md): the worker passes `record.path`, and the recording writer defines this as UTC `curFileDir` (`YYYY-MM-DD_HH-MM-SS`). The `sharePaths` completion callback is a post-share recording-name/cache updater, not the filename builder. Runtime output fixtures, device/geocoder output and complete UI guard callback remain open. See also [the sharePaths caller trace](SHAREPATHS_CALLER_AND_EXPORT_CALLBACK_TRACE_1.71.md). |
| Filters and Sensor Zoo | Documented (static) | Four standard categories, all built-in filters/parameters, driver/fallback inputs, outputs/replacement/append mappings, filter math paths, requirement/enabler logic, parameter-reset and invalidation prompts, System output backup and route encoding/projection are documented in SENSOR_ZOO_FILTER_CATALOGUE_AND_CONFIGURATION_1.71_1.72.md. Eight algorithm bodies compare as semantically stable across 1.71/1.72 after generated identifiers/branch labels are normalized. Runtime numeric parity remains untested; Route MAX_POINTS is now recovered as 5,000 in both releases with three explicit enforcement sites (see [ROUTE_POSITION_FILTER_MAX_POINTS_1.71_1.72.md](ROUTE_POSITION_FILTER_MAX_POINTS_1.71_1.72.md)). The inherited StepWindow windowSize-to-capacity conversion remains open. |
| Annotation / Orientation Set Zero | Documented with validation | Event schema, press duration, comma normalization, empty bookmark and one-shot Orientation baseline are traced. CSV compatibility and quaternion fixtures remain needed. |
| Bluetooth | Partial | Metadata, raw/decoded streams, timestamp alignment and teardown are documented. Physical-device permissions, GATT and decoder behaviour require validation. |
| Microphone/audio media | Documented (static) | MediaRecorder lifecycle, cache temp path, 100 ms metering, segment destination and interrupted-audio recovery move are traced. stopAudio moves when quality is not disable; disable still records LOW_QUALITY temporarily and unlinks it; discardAudio is hardcoded false. Media validity and background behaviour need fixtures. |
| Activity source | Documented (static) | Native MotionActivityTracker uses Google Play services requestActivityUpdates at 3000 ms, API 29+ ACTIVITY_RECOGNITION, a dynamic receiver and onMotionStateChange payload with activity type/confidence buckets. It selects the first probable activity and always emits ENTER. The separate MotionEventStore receiver has no intent-filter and is not proven active. Runtime validation remains open. |
| Camera media | Documented (static) | Camera settings and CameraView configuration are traced, including exact JPEG quality (20/40/80/90), preferred resolutions (640×480/1280×720/1920×1080/max), default lens order, photo/video destinations and MP4 timestamp handling. The temp-file unlink branch is strongly consistent with the excluded remote-only Skip Writing option; local-only rebuild should persist media by default. Device output and interrupted-media behaviour need fixtures. |
| Network capture | Partial | NetInfo provider transport/reachability, Wi-Fi details (strength 0–99, frequency MHz, SSID/BSSID, IP/netmask), cellular generation/carrier and Ethernet IPv4 details are traced; transport string mapping, 250 ms main-Looper refresh on availability/link-property changes, state-change callbacks and separate interface inventory are documented. Runtime transport/permission edge cases remain open. |
| Wi-Fi capture | Documented with validation | Permission/location checks, scan receiver, rate-limit failure mismatch and 1.71/1.72 comparison are documented. Real-device scan outcomes and timing require validation. |
| Export routing and formats | Documented (static, major paths; fixtures open) | Unified matrix maps ZIP, JSON, SQLite, XLSX, Combined CSV, KML and 1.72 Parquet-in-ZIP across both releases. The focused 1.71/1.72 export comparison is documented in [EXPORT_1.71_VS_1.72_LEGACY_ROUTE_DIFF.md](EXPORT_1.71_VS_1.72_LEGACY_ROUTE_DIFF.md): 26 native classes compared by descriptor, 22 identical after debug-metadata normalization, four changed, none missing, and one new ParquetExporter. Native JSON (jkb), Combined CSV (cm1) and KML filter (bm1) are unchanged; ikb widens its return type and adds Parquet. The Hermes comparison also found a concrete XLSX ordering delta: 1.71 descending lexical, 1.72 Result-first / Metadata-second / localeCompare ascending. Follow-up audits record filename preset resolution, the resolved UTC folder-token producer, 1.5× free-space preflight, and the RNZipArchive JavaScript/native hand-off. The native ZIP worker's compression-level mapping, file/folder dispatch, top-level child enumeration, background-thread execution and progress fraction are documented in [ZIP_WRAPPER_AND_EXPORT_HANDOFF_1.71.md](ZIP_WRAPPER_AND_EXPORT_HANDOFF_1.71.md). Native ZipFile/ZipParameters internals are now traced: DEFLATE level 2, STORE for directories/empty files, UTF-8 entry names, hidden-file inclusion, symlink policy, unsorted recursive traversal, root-folder handling, canonical entry paths, timestamps, Linux attributes and ZIP64. The Combined CSV parser/resampler is statically reconstructed in [COMBINED_CSV_RESAMPLING_AND_AGGREGATION_1.71.md](COMBINED_CSV_RESAMPLING_AND_AGGREGATION_1.71.md): BigDecimal time grid, half-open buckets, per-file column prefixes, numeric reducers (min/max/avg/median), categorical reducers (first/mode/last), lexicographically greatest mode-tie rule, absolute-value mode and forward-fill versus blank gaps. The native JSON writer is now traced in [JSON_EXPORT_NATIVE_SERIALIZATION_1.71.md](JSON_EXPORT_NATIVE_SERIALIZATION_1.71.md): exact CSV selection/exclusions, flat row objects, filename-derived sensor values, string typing, missing/extra cell handling, `_decoded` object merge/fallback and `serviceUUIDs` pipe-to-array conversion. The JavaScript SQLite path is documented in [SQLITE_EXPORT_SCHEMA_AND_IMPORT_1.71.md](SQLITE_EXPORT_SCHEMA_AND_IMPORT_1.71.md): DocumentDirectoryPath database open, 256 MiB mmap PRAGMA, per-CSV dynamic tables, first-row SQLite type inference, bound row batches and StudyMetadata schema; the Tags table is always created and populated from the supplied recording tag array when non-empty; StudyMetadata is created/populated only when the exact JSON sidecar exists. SQL literal escaping and asynchronous completion ordering remain runtime-fixture risks. The XLSX route is documented in [XLSX_EXPORT_SHEETSJS_1.71_1.72.md](XLSX_EXPORT_SHEETSJS_1.71_1.72.md): 1.71 reverse-lexical order; 1.72 prioritizes Result then Metadata then localeCompare ascending; both retain filename-stem worksheets, 256 KiB UTF-8 streaming reader, raw string AOA conversion, 10,000-line-per-sheet cap and base64 SheetJS output. The native KML route is documented in [KML_EXPORT_NATIVE_WRITER_1.71.md](KML_EXPORT_NATIVE_WRITER_1.71.md): `endsWith("Location.csv")` file filter, exact required headers, direct time/coordinate interpolation, KML 2.2 layout and no XML escaping. Static export path flow is now documented in [EXPORT_TEMP_PATH_AND_FINAL_MOVE_TRACE_1.71.md](EXPORT_TEMP_PATH_AND_FINAL_MOVE_TRACE_1.71.md): source folder, `.tmp` suffix, ZIP call, final `makePath` output, `exists` check and `fs.mv` source/destination order. The exact absolute resolution of the relative `.zip.tmp` path, captured temp-path alias, existing-file collision handling, annotation integration, SQLite SQL literal escaping and effective asynchronous statement completion order, malformed/mixed CSV edge cases, JSON/Combined CSV/SQLite/XLSX/KML runtime fixtures, Parquet independent-reader and malformed-input fixtures, relative ZIP temp-path base/collision handling, and byte-for-byte output equivalence remain open. The subscription-helper truth table/setter side effect is documented separately. The UTC producer chain and callback role are documented in [the producer/worker trace](EXPORT_UTC_TOKEN_PRODUCER_AND_WORKER_TRACE_1.71.md) and [the caller trace](SHAREPATHS_CALLER_AND_EXPORT_CALLBACK_TRACE_1.71.md). |
| Parquet conversion | Documented (static) | Native type inference, text whitelist, Full/Compact precision, Zstandard compression, sidecar/media preservation, CSV fallback and native failure bridge are traced in [EXPORT_UPDATE_ANALYSIS_1.72.md](EXPORT_UPDATE_ANALYSIS_1.72.md) and [NETWORK_WIFI_PARQUET_PARITY_1.71_1.72.md](NETWORK_WIFI_PARQUET_PARITY_1.71_1.72.md). Independent-reader and malformed-input fixtures remain required. |
| UI layout / interaction parity | Partial | Separate UI layout research exists, but this analysis index does not yet establish a complete screen-by-screen interaction matrix against the original. |
| 1.71 vs 1.72 differences | Partial (focused export diff completed) | 26 export-related native classes compared: 22 identical, four changed, none missing, plus one ParquetExporter addition. Native JSON/Combined CSV/KML helpers are unchanged; ikb and its bridge return contract change for Parquet; XLSX file ordering changes in the Hermes helper. See [EXPORT_1.71_VS_1.72_LEGACY_ROUTE_DIFF.md](EXPORT_1.71_VS_1.72_LEGACY_ROUTE_DIFF.md). Whole-APK class/resource/bundle diff remains incomplete. |
| Runtime/device validation | Unresolved | Static evidence must be converted into a repeatable fixture suite on Android devices/emulators and compared against original outputs. |

## Existing focused reports

- [Focused 1.71 / 1.72 legacy export route diff](EXPORT_1.71_VS_1.72_LEGACY_ROUTE_DIFF.md)

- [Network, Wi-Fi and Parquet parity](NETWORK_WIFI_PARQUET_PARITY_1.71_1.72.md)
- [Filename generation and interrupted recovery](FILENAME_AND_INTERRUPTED_RECOVERY_1.71_1.72.md)
- [Filename preset and export-path audit](FILENAME_PRESET_AND_EXPORT_PATH_AUDIT_1.71.md)
- [Export naming, entitlement and preparation audit](EXPORT_NAMING_ENTITLEMENT_AND_PREPARATION_AUDIT_1.71.md)
- [Bluetooth recording pipeline](BLUETOOTH_RECORDING_PIPELINE_1.72.md)
- [Checkpoint, segment and stop lifecycle](CHECKPOINT_SEGMENT_STOP_LIFECYCLE_1.72.md)
- [Event ingestion and Sensor Zoo](EVENT_INGESTION_TRANSFORM_SENSOR_ZOO_1.72.md)
- [Sensor Zoo filter catalogue, algorithms and configuration](SENSOR_ZOO_FILTER_CATALOGUE_AND_CONFIGURATION_1.71_1.72.md)
- [Reproducible Sensor Zoo algorithm bundle comparison](../scripts/compare_sensor_zoo_algorithms.py)
- [Native sensor acquisition bridge and JS event gate](NATIVE_SENSOR_ACQUISITION_BRIDGE_AND_EVENT_GATE_1.72.md)
- [Native sensor acquisition helper, callbacks and BackgroundService](NATIVE_SENSOR_ACQUISITION_LLZ7_1.71_1.72.md)
- [Local battery, network, microphone and camera adapters](NATIVE_CAPTURE_ADAPTERS_AND_MEDIA_1.71_1.72.md)
- [Android Activity Recognition native pipeline](ACTIVITY_RECOGNITION_NATIVE_PIPELINE_1.71_1.72.md)
- [Expo Brightness native adapter](EXPO_BRIGHTNESS_NATIVE_ADAPTER_1.71_1.72.md)
- [Recording stream, metadata and persistence semantics](RECORDING_FILE_WRITER_PERSISTENCE_1.71_1.72.md)
- [1.72 original-to-rebuild recording/persistence gap audit](RECORDING_PERSISTENCE_REBUILD_GAP_AUDIT_1.72.md)
- [1.72 Metadata.csv writer call graph and lifecycle](METADATA_WRITER_CALLGRAPH_1.72.md)
- [1.72 recording start/stop admission and event pipeline](RECORDING_START_STOP_ADMISSION_1.72.md)
- [Consolidated implementation contracts](IMPLEMENTATION_CONTRACTS_1.71_1.72.md)
- [Earlier recording, annotation and Bluetooth analysis](CONTINUED_RECORDING_ANNOTATION_BLE_ANALYSIS.md)
- [Earlier export implementation analysis](CONTINUED_EXPORT_IMPLEMENTATION_ANALYSIS.md)
- [Unified export format matrix — 1.71 / 1.72](EXPORT_FORMAT_MATRIX_1.71_1.72.md)
- [Earlier catalogue and network analysis](CONTINUED_CATALOGUE_NETWORK_ANALYSIS.md)

The repository-root [ORIGINAL_APK_FINDINGS.md](../ORIGINAL_APK_FINDINGS.md) remains the broad 1.71 baseline. It should be kept aligned with new findings, not treated as the only current specification.

## Current next investigation targets

The static P0 native sensor acquisition path is documented, including the delayed queue Runnable, fused LocationRequest builder and fallback sensor selection. The StepWindow investigation has recovered the exact 1.72 constructor capacity formulas and ring-buffer startup/overwrite semantics from raw Hermes bytecode; see [STEPWINDOW_CAPACITY_AND_FILTER_RING_BUFFER_1.72.md](STEPWINDOW_CAPACITY_AND_FILTER_RING_BUFFER_1.72.md). Runtime step-count fixtures remain open; no 1.71 cross-check is planned. See [NATIVE_SENSOR_ACQUISITION_LLZ7_1.71_1.72.md](NATIVE_SENSOR_ACQUISITION_LLZ7_1.71_1.72.md). Its remaining work is runtime validation, not missing static helper recovery.

The major export routes for 1.71 and 1.72 are consolidated in [EXPORT_FORMAT_MATRIX_1.71_1.72.md](EXPORT_FORMAT_MATRIX_1.71_1.72.md). The Route utility cap is now statically recovered as 5,000 in both 1.71 and 1.72; GeoJSON import, shared route setter and map-editor additions enforce it independently. See [ROUTE_POSITION_FILTER_MAX_POINTS_1.71_1.72.md](ROUTE_POSITION_FILTER_MAX_POINTS_1.71_1.72.md). The major static export routes are now documented for 1.71 and 1.72: ZIP archive internals, JSON, Combined CSV reducers, SQLite schema/import, XLSX/streaming reader (including the cross-version sorting delta), KML writer, and 1.72 Parquet conversion. The focused native class diff and the 1.72 XLSX comparator change are documented in EXPORT_1.71_VS_1.72_LEGACY_ROUTE_DIFF.md. Remaining work is runtime-focused: ZIP relative `.tmp` path/collision semantics, malformed/quoted CSV behavior, sidecar interactions, SQL literal escaping/async completion order, reducer and 10,000-row boundary fixtures, and Parquet independent-reader/fallback validation.

Continue with:
- run filename parity fixtures for empty/non-ASCII titles, UTC midnight and same-second recordings; runtime-validate the ZIP relative temp-path base/collision cleanup and archive output; validate SQLite SQL literal escaping/async completion; run JSON/Combined CSV/XLSX/KML/Parquet output fixtures; resolve subscription source normalization and run entitlement fixtures;
- runtime-resolve the relative `.zip.tmp` base directory and exact captured temp-path alias, then test existing-final-file and failed-move cleanup behaviour with controlled original-app ZIP fixtures;
- controlled capture/persistence tests on the original APK (sensor rates/timestamps, background service, location permissions, Activity, Brightness, Network and media);
- writer failure fixtures (disk full, partial write, close failure, process death, sidecar createFile collision and descriptor lifetime);
- export format fixtures and byte/structure comparison;
- Records/filter/naming/Sensor Zoo and screen-by-screen native UI parity.

## Rules for updating this status

1. Every status change must point to a report, source anchor, reproducible artifact or runtime fixture.
2. Keep static-analysis findings separate from runtime observations.
3. Mark a behaviour **Documented** only when the relevant call path and failure paths are sufficiently traced.
4. Mark runtime validation complete only when the fixture, device/OS version, expected result and observed result are recorded.
5. Keep original-app quirks separate from intentional rebuild corrections.
6. Keep local-only scope exclusions explicit; do not let remote/cloud work expand the parity target.
