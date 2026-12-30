# Original Sensor Logger 1.71 / 1.72 — analysis evidence

- [Original APK 1.72 runtime fixture protocol](ORIGINAL_APK_RUNTIME_FIXTURE_PROTOCOL_1.72.md)
- [RT-01 start, event admission and stop validation](RT01_START_EVENT_STOP_VALIDATION_1.72.md)
- [RT-01 guided ADB capture matrix](scripts/capture_rt01_matrix.sh)
- [Android 1.72 Live Activity capability audit](LIVE_ACTIVITY_ANDROID_1.72.md)
- [General ADB runtime capture helper](scripts/capture_original_apk_fixture.sh)

This directory contains the recoverable research outputs produced while inspecting the original Sensor Logger 1.71 and 1.72 Android packages. The original 1.71 evidence remains the baseline; the dated 1.72 reports capture the additional version-specific investigations.

## Primary sources

The repository's root-level source archives are the inputs:
- `com.kelvin.sensorapp_1.71.xapk.7z.001` (+ its companion volume `.002`)
- `sensor-logger-apks.7z.001` (+ its companion volume `.002`)

The inspection workflow extracts the XAPK, identifies the base APK, extracts `assets/index.android.bundle`, and inspects the Hermes bytecode. The base APK and raw Hermes bundle are deliberately not duplicated in this directory: they are already contained in the source archives. Their SHA-256 digests and archive/file inventories are included for reproducibility.

## Evidence map

| File / group | Contents |
|---|---|
| `ORIGINAL_APK_FINDINGS.md` (repository root) | Human-readable findings, confidence levels, local-feature scope, implementation priorities, and approximate function index map. |
| `original-app-pseudo.js.gz` | Full reconstructed pseudo-source output from `hermes-decompiler`; compressed because it is large. It is not original JavaScript and must be treated as an imperfect reconstruction. |
| `original-app.hasm.gz` | Full Hermes disassembly produced by `hbc-disassembler`, compressed for Git storage. |
| `recording-filter-index.txt` | Grep index of recording, sensor, sampling, metadata, checkpoint, and processing-related identifiers in the reconstructed source. |
| `CONTINUED_RECORDING_TRACE.md` | Generated line-numbered source windows for checkpoint scheduling/rotation, recovery, annotation, Orientation reset and Bluetooth paths. |
| `CONTINUED_RECORDING_ANNOTATION_BLE_ANALYSIS.md` | Human-readable checkpoint/recovery/annotation/BLE report with source-line citations. |
| `CONTINUED_EXPORT_IMPLEMENTATION_ANALYSIS.md` | Human-readable export routing, JSON/SQLite/XLSX/Combined CSV/KML/ZIP implementation analysis. |
| `EXPORT_FORMAT_MATRIX_1.71_1.72.md` | Consolidated 1.71/1.72 format matrix for ZIP, JSON, SQLite, XLSX, Combined CSV, KML and 1.72 Parquet-in-ZIP; includes input filters, output structures, Tags.csv side effects, option semantics, version delta and runtime fixture plan. |
| `CONTINUED_EXPORT_TRACE.md` | Generated line-numbered Hermes source excerpts for export queue, routing, tags, SQLite, XLSX and file reading. |
| `CONTINUED_CATALOGUE_NETWORK_ANALYSIS.md` | Human-readable catalogue identity/rename, Smart Name and cached-name, export naming, Network and Wi-Fi analysis. |
| `IMPLEMENTATION_CONTRACTS_1.71_1.72.md` | Consolidated source-derived implementation contracts for recording, metadata, segmentation, naming, sensor streams, Network/Wi-Fi/Bluetooth and the 1.71/1.72 export paths. |
| `CONTINUED_CATALOGUE_NETWORK_TRACE.md` | Generated line-numbered Hermes source windows for catalogue updates, name cache, export naming and ordinary Network/Wi-Fi collection. |
| `NETWORK_WIFI_PARQUET_PARITY_1.71_1.72.md` | Native Wi-Fi scan permission/rejection/receiver behaviour, confirmed JS type mismatch, 1.71/1.72 Smali comparison, and 1.72 Parquet settings/wrapper/native export contract. |
| `FILENAME_AND_INTERRUPTED_RECOVERY_1.71_1.72.md` | Recovered filename-token algorithm and presets, version comparison, orphan-recording discovery and limits of interrupted-session recovery. |
| `BLUETOOTH_RECORDING_PIPELINE_1.72.md` | Bluetooth metadata, raw peripheral streams, decoded advertisement/GATT streams, timestamp alignment, variable-format handling and teardown. |
| `GATT_DEVICE_INFO_MODE_STATIC_TRACE_1.72.md` | Static-closed Off/Scan/Always call graph, Hermes Device Information producer, raw-HBC shared flag proof, generic native GATT API and runtime-only questions. |
| `OPEN_SETTINGS_CONTROLS_STATIC_TRACE_1.72.md` | Whole-bundle getter/setter census and focused source windows closing ST-05 Location Prewarm/LocationNavigation and ST-06 Annotation Presets reorder/delete; device watcher/gesture behavior remains runtime work. |
| `STANDARDISE_UNITS_FRAMES_STATIC_TRACE_1.72.md` | Static-closed local Android Standardise behavior: preference captured but unused for local conversion, identity JS helper, and native source-specific SensorEvent mapping. |
| `original-apk-1.72/native-smali/gatt/` | Actions-retained 1.72 Android BLE manager/peripheral/callback Smali and full DEX GATT API reference index. |
| `UNCALIBRATED_SENSOR_SELECTION_STATIC_TRACE_1.72.md` | Exact CalibratedOnly/Both/UncalibratedOnly descriptor expansion, per-family CSV-writer behavior, and Additional Orientation source identities/guards. |
| `extract_zstd_native_library_1_72.py` | Reproducible exact-filename scan of every 1.72 APK/split for libsensorlogger-parquet.so; records APK, ABI, SHA-256 and ELF magic rather than relying on string matching. |
| `ZSTD_NATIVE_JNI_STATIC_TRACE_1.72.md` | Static-closed AArch64 JNI contract for configuration Zstandard compression/decompression, including frame-size requirements, compression-level forwarding, exception mapping and runtime-only payload round-trip. |
| `original-apk-1.72/native-smali/zstd/native-libraries/elf-analysis/` | Exact arm64-v8a split library ELF metadata, dynamic JNI exports, offset-indexed native error strings and AArch64 function disassembly. |
| `CHECKPOINT_SEGMENT_STOP_LIFECYCLE_1.72.md` | Writer checkpoint/reopen behaviour, segment rotation, stop/finalization ordering, concurrency caveats and durability questions. |
| `SEGMENT_CATALOGUE_PATH_IDENTITY_1.72.md` | 1.72 scheduled split-to-catalogue path identity: strict `recording.path` deduplication, same-object use for `.path`/`.title`/optional `.stream`/study metadata/tags/`addRecording`, and distinct segment-path progression on both ordinary and active-Microphone successful checkpoint branches. |
| `EVENT_INGESTION_TRANSFORM_SENSOR_ZOO_1.72.md` | Ordered event transformation pipeline, compass conversion, location cloaking, Sensor Zoo processor output mapping and decoded Bluetooth expansion. |
| `SENSOR_ZOO_FILTER_CATALOGUE_AND_CONFIGURATION_1.71_1.72.md` | Four-category Sensor Zoo inventory, algorithm-level implementation notes, parameter/input/output mappings, requirement/enabler rules, mode-reset UX, System backup, route storage/validation/projection and 1.71/1.72 algorithm-body comparison. |
| `ROUTE_EDITOR_AND_LINEAR_REFERENCING_1.72.md` | 1.72 Location Route Editor UI/interactions, polyline/value codec, GeoJSON importer/parser, original 5,000-point and 32 UTF-16-unit label caps (source observations only, not rebuild requirements), 17 bundled samples, route setter guards, Location linear-referencing outputs and 50 m / 90 m/s projection defaults. Documents raw-HBC evidence for an importer size/selected-label-state collision and the native DocumentPicker three-way `_size` contract (positive, SQL-null and missing-column paths); device/provider confirmation remains open. |
| `ANDROID_HEADPHONE_SOURCE_CAPABILITY_1.72.md` | Android Headphone source permission/capability boundary: hardcoded false adapter, denied status/request wrappers, false recording gate and absence from the native SensorManager source map. |
| `LOCAL_SENSOR_ZOO_VS_REMOTE_SKILLS_BOUNDARY_1.72.md` | Distinguishes the bundled local Sensor Zoo filter system and sidecar from the Skills/MCP remote agent-plugin installation screen. |
| `NATIVE_SENSOR_ACQUISITION_BRIDGE_AND_EVENT_GATE_1.72.md` | Android SensorManager bridge initialization, native recording start/stop calls, JS per-source 95% timestamp gate, Compass-to-magnetometer bridge behaviour, foreground service and wake-lock path. |
| `NATIVE_SENSOR_ACQUISITION_LLZ7_1.71_1.72.md` | Full native sensor acquisition helper, Android type/source mapping, SensorManager registration and frequency changes, SensorEvent payload/timestamps, native queue, location adapters, foreground service lifecycle, 1.71/1.72 class comparison and Kotlin parity requirements. |
| `NATIVE_CAPTURE_ADAPTERS_AND_MEDIA_1.71_1.72.md` | Battery telemetry, NetInfo transport classification and debounced refresh, MediaRecorder lifecycle/metering/temp-file flow, Camera settings defaults and CameraView configuration, exact JPEG quality/resolution/lens maps, photo/video local media moves and 1.71/1.72 comparison. |
| `ACTIVITY_RECOGNITION_NATIVE_PIPELINE_1.71_1.72.md` | Google Play services ActivityRecognition request cadence, permission and receiver lifecycle, event schema/type/confidence mapping, manifest receiver reachability, MotionEventStore caller analysis and 1.71/1.72 comparison. |
| `trace_catalogue_network_unresolved.py` | Reproducible bounded extractor for the catalogue, naming and network source windows. |
| `trace_export_unresolved.py` | Reproducible extractor for the original JS export function source windows. |
| `trace_ble_scan_arguments_1_72.py` | Reproducible raw-HBC caller, wrapper, generator and BLE helper extraction; verifies the saved-duration public argument and closure forwarding. |
| `trace_ble_native_timeout_1_72.py` | Reproducible 1.72 native Smali audit of the BLE seconds timeout thread, generation guard and stop dispatch. |
| `trace_interval_tone_cleanup_1_72.py` | Reproducible raw-HBC inventory and closure-creator trace for Interval Tone timer installation, replacement and recording-stop clearing; same-token component-environment identity is statically closed, while stop-rejection behavior remains runtime-open. |
| `original-apk-1.71/native-export-smali-trace.txt` | Targeted DEX/Smali excerpts for export bridge, helpers, CSV aggregation and the KML Location.csv FileFilter. |
| `original-apk-1.71/native-network-smali-trace.txt` | Targeted DEX/Smali excerpts for native Wi-Fi scanning and Android connectivity APIs (generated by the extended APK workflow). |
| `trace_recording_unresolved.py` | Reproducible bounded extractor for the above source windows. |
| `hbc-file-parser.*`, `hermes-*.{txt,log,exit}` | Bytecode parser output, logs, status codes, metadata and tool diagnostics. |
| `dump-*` | Hermes structured dumps (strings, functions, function sources, string kinds, CommonJS modules and object shapes) when the installed parser supports them. |
| `xref-*` | Cross-reference query output and diagnostics for selected function names. |
| `index.android.bundle.strings.txt` | Strings extracted from the original HBC bundle. |
| `base-apk-filelist.txt`, `apk-inventory.txt`, `*-archive-list.txt` | APK and input archive inventories. |
| `apktool-text/` | Text-only Android manifest, apktool metadata, and decoded values XML files; binary resources are not copied. |
| `SHA256SUMS.txt` | Digests of the source archives and key extracted binaries used by this run. |
| `RECORDING_FILE_WRITER_PERSISTENCE_1.71_1.72.md` | Live CSV stream open/truncate/write/close semantics, per-source JS buffer and original 50 MiB permanent-drop behavior (forensic observation only, not a rebuild quota), Metadata.csv replacement, createFile string-versus-URI branch semantics, checkpoint partial failure and durability limits. |
| `EXPORT_PREFERENCES_AND_HANDOFF_1.72.md` | Consolidated 1.72 export preferences and worker arguments: seven formats, 18 naming sequences, Combined CSV and Parquet defaults, conversion into worker options, and root/child navigation persistence branches. Product gates and format/name rejection are excluded. |
| `SETTINGS_CONTROL_ALIAS_CLOSURE_1.72.md` and `audit_settings_control_aliases.py` | Reconciles zero-hit candidate setter names with actual local Settings callbacks and draft-based export preference saves, checked against exact original 1.72 pseudo-source windows. |
| `DOCUMENT_PICKER_ASSET_SIZE_NATIVE_TRACE_1.72.md` and `extract_document_picker_native_1_72.py` | Retains the 1.72 DocumentInfo model, native `m72` query/population and `k72` record mapping; distinguishes SQL-null `_size` from an absent column and traces cache-copy metadata behavior. |
| `ZIP_TEMP_PATH_AND_FINAL_MOVE_AUDIT_2026-12-29.md` | Main per-record ZIP path is now statically closed by raw HBC: final path + `.tmp`, same captured environment passed to ZIP writer and final `fs.mv`, exact `.zip.tmp` on the ZIP branch under Android DocumentDir. Distinguishes `.dir.tmp` and separate `prepareZip` helper; runtime collision/failure/output tests remain. |
| `ZIP_TEMP_PATH_RAW_HBC_CLOSURE_PROOF_1.72.md` | Raw HBC instruction/closure chain proving per-record E.slot4 = E.slot1 + `.tmp`, ZIP writer destination E.slot4, and finalizer fs.mv(E.slot4, E.slot1); confirms `.zip.tmp` and absolute DocumentDir base. |
| `RECORD_ON_BOOT_CLOSURE_CHAIN_1.72.md` | Raw HBC proof linking the Start Recording on Boot Settings callback through the captured parent environment to `setupRecordOnBoot`; separates original paywall gating from local rebuild scope and leaves physical boot validation open. |
| `DATA_INTEGRITY_VS_PRODUCT_LIMITS_1.72.md` | Separates structural/schema correctness and real Android/filesystem/resource constraints from original app-imposed count, length, range, quota and export truncation limits. |
| `P0A_REBUILD_WRITER_CLEANUP_AND_SERIALIZATION_AUDIT_2026-12-29.md` | Source-to-rebuild P0-A audit of rejected-writer ownership, partial Location provider rollback, poller/stop barrier and late-manifest/late-error race, correction contract and deterministic tests. Rechecked against current rebuild branch head 6d2154e. |
| `REBUILD_WRITER_CLOSE_IDEMPOTENCE_AUDIT_2026-12-30.md` and `audit_rebuild_writer_close.py` | Reproducible current-rebuild-branch source audit covering non-idempotent writer close, partial GPS/Network registration rollback, the late poller/manifest/failure-scan race, and a JDK `BufferedWriter` micro-probe; separates source proof from Android runtime testing. |
| `REBUILD_FIRST_EVENT_FLUSH_WINDOW_AUDIT_2026-12-30.md` and `audit_rebuild_first_flush_window.py` | Original-versus-rebuild first-event flush comparison, 64 KiB writer-buffer source trace and JDK abrupt-halt probe; process-death window only, not Android or fsync validation. |
| `P0B_CHECKPOINT_SEGMENT_REBUILD_CONTRACT_2026-12-29.md` | Source-to-rebuild P0-B contract for checkpoint scheduling, per-source CSV rotation, segment catalogue identity and active-Microphone continuation. |
| `P0B_REBUILD_IMPLEMENTATION_INVENTORY_2026-12-30.md` and `audit_p0b_rebuild_absence.py` | Reproducible tree/source census of all 25 app Kotlin files, one test source, no Android instrumentation tree, and no existing checkpoint/segment implementation. |
| `P0C_INTERRUPTED_RECOVERY_AND_METADATA_LIFECYCLE_AUDIT_2026-12-29.md` | Source-to-rebuild P0-C audit of CSV-based orphan discovery, initial/checkpoint Metadata.csv lifecycle and incomplete-recovery semantics. |
| `P0D_DETERMINISTIC_FAILURE_AND_CRASH_FIXTURE_AUDIT_2026-12-29.md` | P0-D source-based failure/crash fixture map, separating host JVM, Android instrumentation, original-APK runtime, fault injection and controlled power-cut tests. No fixtures claimed as run. |
| `RECORDING_DELETION_AND_RECURSIVE_UNLINK_1.71_1.72.md` | Records delete confirmation and backup warning, derived export-variant cleanup, ReactNativeBlobUtil recursive File.delete traversal, partial-failure semantics and nested media removal. |
| `EXPO_BRIGHTNESS_NATIVE_ADAPTER_1.71_1.72.md` | ExpoBrightness native API, effective window/system brightness fallback and normalization, global Settings.System write permission, window overrides, JS polling path and version comparison. |
| `ORIGINAL_UI_NAVIGATION_AND_SCREEN_INVENTORY_1.72.md` | 1.72 five-tab navigation, **53 registered root-stack routes**, 13 All Settings groups, Logger/Recordings/Tags/Details/Sensor Settings, Map Selector circle/polygon editor, nested local settings controls, per-source sampling bounds/presets, Rule Engine routes, ExportScreen dispatch, all seven output formats, Combined CSV and Parquet option controls. Screenshot geometry and exhaustive dialogs remain open. |
| `TAGS_SCREEN_AND_RECORDING_TAG_SEMANTICS_1.72.md` | Tags route single/bulk parameters, catalogue-wide vocabulary, none/partial/full bulk state, add/duplicate suppression, reserved system tags and last-occurrence deletion confirmation. Raw HBC traces MAX_TAG_LENGTH to the i18n module object rather than a number, predicting that the over-length guard is ineffective; intended limit and device behavior remain open. |
| `CUSTOM_BLUETOOTH_DECODER_LOADING_1.72.md` | Local custom BLE decoder source lifecycle: persisted entry metadata and local JavaScript file copies, startup offline load, add/refresh/delete, source parser and validator, restricted-code regex gate, dynamic registry, bundled decoder precedence, and recording/preview integration. Includes explicit security limitations and runtime fixture plan. |
| `BLE_SCAN_DURATION_RAW_HBC_ALIAS_AUDIT_1.72.md` | Raw-HBC proof that the discovery preference is public startScan argument a3, survives the generator environment copies as slot 3, and reaches the native scan helper; distinguishes the lowered receiver from explicit arguments. |
| `BLE_NATIVE_SCAN_TIMEOUT_1.72.md` | Exact 1.72 native Smali contract for BLE scan duration: double-to-int conversion, positive-seconds timeout thread, UI-thread guarded stop, scan-generation token and zero/no-auto-stop behavior. Physical device timing remains open. |
| `BEFORE_REMOVE_LISTENER_CENSUS_1.72.md` | 18 source clusters and eight app-level `beforeRemove` handlers; distinguishes StudyMetadataView parent-state propagation, InfoEditor dirty-draft confirmation, and the Study-only `StudyMetadata.json` helper from ordinary recording `Metadata.csv`; actual navigation action remains runtime-open. |
| `EXPORT_ADVANCED_SETTINGS_ROUTE_CALLERS_1.72.md` | Static caller proof that AggregationOptions navigates to Combined CSV and Parquet settings using their exact route names/props; return action is supplied by the navigation runtime and remains unverified. |
| `ACTIVE_RECORDING_SETTINGS_EFFECT_MATRIX_1.72.md` | Source-backed Settings-by-Settings matrix separating persisted preferences, active recording effects, caller wiring and runtime-only questions; includes the corrected BLE, Interval Tone and Keep Awake findings. |
| `CHECKPOINT_AND_INTERVAL_TONE_ACTIVE_REBINDING_1.72.md` | Checkpoint and Interval Tone start-time capture and timer rebinding; checkpoint cleanup registration; exact same component slot-77 token is statically cleared on successful stop. A rejected `stopRecording()` bypasses that later clear, so failure/device timing remains open. |
| `KEEP_AWAKE_PROXIMITY_CALLER_TRACE_1.72.md` | Raw-HBC LoggerScreen start/stop caller chain for Keep Awake and Proximity Lock, distinguishing those helpers from the background service partial CPU wake lock. |
| `INTERVAL_TONE_STOP_CLEANUP_RAW_HBC_AUDIT_1.72.md` | Actions-generated raw-HBC lifecycle bodies and creator chain proving start/replacement and successful-stop clear/null use the same component environment slot 77; stop rejection bypasses the cleanup continuation. |
| `RULE_ENGINE_RUNTIME_AND_UI_1.72.md` | Local 1.72 Rule Engine settings/defaults, Rules Editor/Gallery/Help/Advanced/Trigger/Notification Editor route family, seven condition and eight action families, 18 source namespaces and measurement catalogue, rule ordering/AND/OR semantics, 60-second scheduler, 30-second source cache, On Change/Every Time behavior, rate limits, actions and rules.csv/Console logging. Includes a static finding that the tag action shares the likely wrong MAX_TAG_LENGTH/i18n-module import; runtime long-tag behavior remains open. MQTT triggers are excluded. |
| `GEOFENCE_MAP_SELECTOR_AND_RULE_EVALUATION_1.72.md` | Local Map Selector route and circle/polygon editing, coordinate/address search, radius and vertex controls, save/return semantics, 30-second Location freshness, Haversine circle tests, even-odd polygon ray casting, Inside/Outside bounds and malformed-polygon edge behavior. |
| `SETTINGS_GETTER_DEFAULTS_AND_CLEAN_INSTALL_EFFECTIVE_STATE_1.72.md` | 1.72 clean-install state shape and effective getter fallbacks for local recording, camera, Bluetooth, checkpoint, tones, exports, Rule Engine, timestamps and Sensor Zoo settings; distinguishes sparse persisted state, captured-constant defaults and selectors with no fallback; clean-install accent selection remains unset, with the separate React Navigation DefaultTheme still supplied. |
| `LANGUAGE_SELECTION_AND_DEVICE_LOCALE_FALLBACK_1.72.md` | 1.72 supported-language catalogue, Expo device-locale initialization, Chinese TW/HK/MO normalization, English translation fallback, saved-language override, Settings selection and Restore Settings reset; static audit finds no caller of the exported OS-locale-change listener hook. |
| `NTP_TIME_SYNCHRONIZATION_AND_TIMESTAMP_CORRECTION_1.72.md` | 1.72 NTP settings/UI gate, UDP4 NTP request packet and offset/delay formula, eight-attempt successful-sample median, three-hour offset refresh, session-state retention, and timestamp correction for sensor events and Camera media paths. |

- [Configuration clipboard export and restore — 1.72](CONFIG_CLIPBOARD_EXPORT_RESTORE_1.72.md)
- [Zstandard native JNI static trace — 1.72](ZSTD_NATIVE_JNI_STATIC_TRACE_1.72.md)

## Important interpretation notes

- The original application is an Expo / React Native Android app. Most app logic is inside Hermes bytecode; the Android Java shell alone does not describe the recording workflow.
- The inspected bundle is Hermes bytecode version 99.
- The HBC99 decompiler emitted warnings and unresolved register/environment details. Pseudo-source is navigational evidence, not a faithful source-code reconstruction.
- Function indices are bundle-specific search anchors, not stable symbols or public APIs.
- A method name or UI label alone is not proof of implementation semantics. The findings document distinguishes directly visible behavior from uncertain control-flow interpretation.
- Some methods named `startRecording` / `stopRecording` belong to camera capture or replay/telemetry hooks. Do not confuse those with the sensor recorder.
- The intended parity target is local sensor collection, recording, metadata, segmented file persistence, processing, annotation, and local recording management. Cloud, MQTT, HTTP streaming, external sharing and cross-device functionality are intentionally out of scope.

## Reproduce

Run `.github/workflows/inspect-original-apks.yml` on `inspect-original-apks` to regenerate the original APK/Hermes evidence and native Smali reports. Run `.github/workflows/trace-recording-unresolved.yml` to regenerate the line-numbered recording, export, and catalogue/network HBC source traces. The 1.72 Hermes/native adapter extraction is retained as an Actions artifact in [run 51321212670](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/51321212670); its artifact includes broader selected paths `analysis/native-adapters-smali/1.72/` and `analysis/smali-1.72-selected/`, which are artifact-internal rather than checked-in directories. The focused native-acquisition extraction is reproducible with [run 51845519590](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/51845519590). The selected 1.72 native acquisition/capture source subset is committed in `analysis/original-apk-1.72/native-smali/acquisition/`, with the generated method inventory at `analysis/original-apk-1.72/native-smali/METHOD_INDEX.md`. The extraction workflow also retains the BLE timeout implementation classes `it/innove/BleManager`, `dv1` and `si7`, then runs `trace_ble_native_timeout_1_72.py` to generate `BLE_NATIVE_SCAN_TIMEOUT_1.72.md`; this makes the discovery timeout contract reproducible from the base APK rather than dependent on a temporary artifact. The active-settings trace workflow runs `trace_ble_scan_arguments_1_72.py` and publishes `BLE_SCAN_DURATION_RAW_HBC_ALIAS_AUDIT_1.72.md`; it also runs `trace_interval_tone_cleanup_1_72.py` to publish the Interval Tone raw-HBC audit. The BLE extraction was verified by [Actions run #160](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52447156483); the raw-HBC audit regeneration passed in [run #25](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52447403731). The expanded Interval Tone closure audit passed in [Actions run #34](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52449568350), and the updated findings block plus corrected creator-window rendering were regenerated successfully in [Actions run #36](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52450098948). The latest branch-head validation passed in [Actions run #37](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52451118004): Settings, BLE argument forwarding and Interval Tone raw-HBC generators all succeeded. The workflow now also reruns when the main TODO or active-recording effects matrix changes. The workflow replaces its selected source directory before copying, preventing stale missing-file markers. Rerun the documented workflow to regenerate all extraction output. The latest active-settings generator, [Actions run #56](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52458271045), completed successfully and regenerated the Settings trace, BLE argument alias audit, Interval Tone cleanup audit, Android Live Activity shim audit, advanced export route/caller audit and beforeRemove census. [RT-01 capture-helper run #6](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52455596129) also passed Bash syntax and ShellCheck validation; it did not execute a phone test. These Actions runs generate and lint evidence only; no original-APK runtime fixture is claimed complete.

Tool versions, exit codes, logs and source inventories are retained so later reviewers can distinguish successful outputs from failed or unsupported decompiler passes.


## Analysis tracking

- [Current analysis status](ANALYSIS_STATUS.md) — coverage, confidence boundaries, open areas and next investigation target.
- [Prioritized analysis TODO](ANALYSIS_TODO.md) — actionable reverse-engineering tasks and completion criteria.

Update these two tracking documents as findings are confirmed. Static APK evidence and runtime validation must remain separate.

## 1.72 focused analysis reports

The following reports are implementation-oriented summaries. Each records recovered pseudocode or stepwise algorithms, source/Smali anchors, parity implications, and explicit limits on what static analysis proves:

- [Unified export format matrix — 1.71 / 1.72](EXPORT_FORMAT_MATRIX_1.71_1.72.md)
- [Network/Wi-Fi and Parquet parity](NETWORK_WIFI_PARQUET_PARITY_1.71_1.72.md)
- [Filename formatter and interrupted-recording recovery](FILENAME_AND_INTERRUPTED_RECOVERY_1.71_1.72.md)
- [Bluetooth recording pipeline](BLUETOOTH_RECORDING_PIPELINE_1.72.md)
- [Checkpoint, segment rotation and stop lifecycle](CHECKPOINT_SEGMENT_STOP_LIFECYCLE_1.72.md)
- [Event ingestion, transformations and Sensor Zoo](EVENT_INGESTION_TRANSFORM_SENSOR_ZOO_1.72.md)
- [Sensor Zoo filter catalogue and configuration parity](SENSOR_ZOO_FILTER_CATALOGUE_AND_CONFIGURATION_1.71_1.72.md)
- [Route Editor and linear referencing — 1.72](ROUTE_EDITOR_AND_LINEAR_REFERENCING_1.72.md)
- [Reproducible Sensor Zoo algorithm bundle comparison](../scripts/compare_sensor_zoo_algorithms.py)
- [Native sensor acquisition bridge and JS event gate](NATIVE_SENSOR_ACQUISITION_BRIDGE_AND_EVENT_GATE_1.72.md)
- [Native sensor acquisition helper, callbacks and BackgroundService](NATIVE_SENSOR_ACQUISITION_LLZ7_1.71_1.72.md)
- [Local battery, network, microphone and camera adapters](NATIVE_CAPTURE_ADAPTERS_AND_MEDIA_1.71_1.72.md)
- [Android Activity Recognition native pipeline](ACTIVITY_RECOGNITION_NATIVE_PIPELINE_1.71_1.72.md)
- [Expo Brightness native adapter](EXPO_BRIGHTNESS_NATIVE_ADAPTER_1.71_1.72.md)
- [Original UI navigation and screen inventory — 1.72](ORIGINAL_UI_NAVIGATION_AND_SCREEN_INVENTORY_1.72.md)
- [Custom Bluetooth decoder loading and execution — 1.72](CUSTOM_BLUETOOTH_DECODER_LOADING_1.72.md)
- [Local Rule Engine runtime and UI contract — 1.72](RULE_ENGINE_RUNTIME_AND_UI_1.72.md)
- [Map Selector and Rule Engine geofence evaluation — 1.72](GEOFENCE_MAP_SELECTOR_AND_RULE_EVALUATION_1.72.md)
- [Settings getter defaults and clean-install state — 1.72](SETTINGS_GETTER_DEFAULTS_AND_CLEAN_INSTALL_EFFECTIVE_STATE_1.72.md)
- [Language selection and device-locale fallback — 1.72](LANGUAGE_SELECTION_AND_DEVICE_LOCALE_FALLBACK_1.72.md)
- [NTP synchronization and timestamp correction — 1.72](NTP_TIME_SYNCHRONIZATION_AND_TIMESTAMP_CORRECTION_1.72.md)
- [Tags screen and recording tag semantics — 1.72](TAGS_SCREEN_AND_RECORDING_TAG_SEMANTICS_1.72.md)
- [Recording stream, metadata and persistence semantics](RECORDING_FILE_WRITER_PERSISTENCE_1.71_1.72.md)
- [LoggerScreen start coordinator and scheduled split argument trace — 1.72](RECORDING_START_COORDINATOR_AND_SCHEDULED_SPLIT_ARGUMENTS_1.72.md)
- [Recording start admission and initial writer installation — 1.72](RECORDING_START_ADMISSION_AND_INITIAL_WRITER_SETUP_1.72.md)
- [Recording deletion and recursive filesystem cleanup](RECORDING_DELETION_AND_RECURSIVE_UNLINK_1.71_1.72.md)
- [Export preferences and worker handoff — 1.72](EXPORT_PREFERENCES_AND_HANDOFF_1.72.md)
- [Settings control setter-alias closure — 1.72](SETTINGS_CONTROL_ALIAS_CLOSURE_1.72.md)
- [ZIP temporary path and final move audit — 1.72](ZIP_TEMP_PATH_AND_FINAL_MOVE_AUDIT_2026-12-29.md)
- [Data-integrity validation versus product limits — 1.72](DATA_INTEGRITY_VS_PRODUCT_LIMITS_1.72.md)
- [Record-on-Boot Settings closure chain — 1.72](RECORD_ON_BOOT_CLOSURE_CHAIN_1.72.md)
- [Configuration clipboard export and restore — 1.72](CONFIG_CLIPBOARD_EXPORT_RESTORE_1.72.md)
- [Static coverage gap audit — remaining 1.72 static work](STATIC_COVERAGE_GAP_AUDIT_2026-12-29.md)
- [P0-A writer cleanup and stop serialization audit](P0A_REBUILD_WRITER_CLEANUP_AND_SERIALIZATION_AUDIT_2026-12-29.md)
- [Rebuild writer close/idempotence audit](REBUILD_WRITER_CLOSE_IDEMPOTENCE_AUDIT_2026-12-30.md)
- [Rebuild first-event flush-window audit](REBUILD_FIRST_EVENT_FLUSH_WINDOW_AUDIT_2026-12-30.md)
- [P0-B checkpoint and segment rebuild contract](P0B_CHECKPOINT_SEGMENT_REBUILD_CONTRACT_2026-12-29.md)
- [P0-B current rebuild implementation inventory](P0B_REBUILD_IMPLEMENTATION_INVENTORY_2026-12-30.md)
- [P0-C interrupted recovery and metadata lifecycle audit](P0C_INTERRUPTED_RECOVERY_AND_METADATA_LIFECYCLE_AUDIT_2026-12-29.md)
- [P0-D deterministic failure and crash fixture audit](P0D_DETERMINISTIC_FAILURE_AND_CRASH_FIXTURE_AUDIT_2026-12-29.md)

Static evidence and runtime validation are deliberately distinguished. Reports identify unresolved behaviour rather than presenting inferred native implementation details as established facts. The core native sensor acquisition helper behind `Llz7` is documented in `NATIVE_SENSOR_ACQUISITION_LLZ7_1.71_1.72.md`, including the `ba.run` delayed-queue dispatch, `kx4` fused LocationRequest builder and `b41.Y` sensor fallback selector. Those helpers are no longer static-analysis gaps; hardware delivery, provider throttling/batching, foreground-service policy, lifecycle outcomes and runtime/device validation remain open.
