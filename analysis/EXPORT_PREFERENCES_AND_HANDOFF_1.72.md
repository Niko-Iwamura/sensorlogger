# Sensor Logger Android 1.72 — export preferences and worker handoff contract

**Date:** 2026-12-29  
**Target:** original Android Sensor Logger 1.72 only  
**Evidence branch:** `inspect-original-apks`  
**Scope:** export format/name preferences, Combined CSV and Parquet drafts, nested navigation persistence semantics, and worker argument handoff  
**Result:** static UI/state/worker contract consolidated from the 1.72 Hermes traces and native export reports. Output bytes, actual nested-route return actions and physical destination/failure behavior remain runtime-open.

## Executive result

The local export preference contract is now statically mapped end-to-end for all seven formats:

1. ExportScreen reads saved `fileFormat` and `fileName` preferences, displays the format and Naming Pattern sections, and dispatches selected recordings into `sharePaths`.
2. The generic Settings route contains the File Format and Naming Pattern selectors. The original picker contains an `AGGREGATION_OPTION`/Combined CSV compatibility rejection; the local rebuild must **not** reproduce that rejection or any original access/Pro gate.
3. Combined CSV has five stored options, known clean-install getter fallbacks and an explicit conversion into seconds-based resampling and aggregation worker arguments.
4. Parquet has Full/Balanced defaults, explicit compression-level and compact-precision conversion, and a distinct native Parquet-in-ZIP route.
5. The root ExportScreen and its two nested advanced screens have different `beforeRemove` semantics:
   - ExportScreen's RESET handler commits its current format and naming selection.
   - Aggregation Settings and Parquet Settings skip persistence on RESET and schedule persistence after 1 ms for non-RESET removals.
6. All seven format engines and their main input/output contracts are already covered by the [format matrix](EXPORT_FORMAT_MATRIX_1.71_1.72.md). This report records the preference-to-worker boundary; it does not repeat the broad export implementation audit.

The original product restrictions are historical observations only. The local rebuild exposes every supported format and naming choice, with only genuine OS, hardware/API, filesystem and serialization constraints.

## 1. Saved preference keys and clean-install defaults

The shared state provider exposes the following export preferences. Getter fallbacks apply when the relevant stored key is absent/null; they are not automatically inserted into the base clean-install state.

| Preference | Stored key | Getter fallback | Purpose |
|---|---|---|---|
| File format | `fileFormat` | `.zip` | Selects the export worker branch |
| Naming pattern | `fileName` | `RECORDING_NAME-DATETIME_UTC_FORMATTED` | Selects one of the built-in output-name sequences |
| Combined CSV resampling | `resampling` | `1s` | Export-time resampling-bin width |
| Combined CSV numeric reducer | `numericDownsampling` | `avg` | Numeric bucket aggregation |
| Combined CSV categorical reducer | `categoricalDownsampling` | `mode` | Non-numeric bucket aggregation |
| Combined CSV absolute-before-reduction | `numericDownsamplingAbs` | `no` | Absolute-value behavior for numeric reduction |
| Combined CSV upsampling | `upsampling` | `null` | Empty-bucket fill behavior |
| Parquet precision | `parquetPrecision` | `Full` | Full precision or compact float32 conversion |
| Parquet compression | `parquetCompression` | `Balanced` | Zstandard compression level |

The state setters for the root choices patch `fileFormat` and `fileName` independently. The advanced screens persist their own draft objects through their respective store setters.

**Evidence:** [SETTINGS_GETTER_DEFAULTS_AND_CLEAN_INSTALL_EFFECTIVE_STATE_1.72.md](SETTINGS_GETTER_DEFAULTS_AND_CLEAN_INSTALL_EFFECTIVE_STATE_1.72.md), [LOCAL_SETTINGS_CONTROL_TRACE_1.72.md](LOCAL_SETTINGS_CONTROL_TRACE_1.72.md), [LOCAL_SETTINGS_SIDE_EFFECT_TRACE_1.72.md](LOCAL_SETTINGS_SIDE_EFFECT_TRACE_1.72.md).

## 2. ExportScreen state and dispatch

The 1.72 ExportScreen component is HBC pseudo-source function/component at approximately 1,374,671.

It receives the selected recording array in route params and initializes its current format/name state from the saved `getFileFormat` and `getFileName` getters. The visible settings rows are:

- **File Format** — navigates to the generic Settings route with section ID `fileFormat`.
- **Naming Pattern** — navigates to the generic Settings route with section ID `fileNaming`.

The primary export action invokes the asynchronous `sharePaths` pipeline with the selected recordings and the current format/name, together with aggregation settings, internal-file options and state/settings inputs consumed by the worker. The button exposes an exporting/progress state; successful completion navigates back to the caller. The route-level completion path is separate from the per-format serialization worker.

### 2.1 ExportScreen beforeRemove

The root ExportScreen listener has a RESET-specific preference-commit branch. On that navigation action it sends the current format and naming values through `setFileFormat` and `setFileName`.

Do not conflate this with the nested Aggregation Settings or Parquet Settings handlers below. The root and child routes have different RESET behavior.

### 2.2 Seven format identifiers

The 1.72 format producer exposes these choices:

| Display name | Worker identifier | Engine |
|---|---|---|
| CSV in Zip File | `.zip` | ZIP archive of recording directory |
| JSON | `.json` | Native JSON writer |
| Combined CSV | `.csv` | Native resampling/aggregation writer |
| Parquet in Zip File | `PARQUET_FORMAT` constant | Native Parquet conversion, then ZIP packaging |
| Excel Sheets | `.xlsx` | JavaScript SheetJS writer |
| KML | `.kml` | Native KML writer |
| SQLite | `.sqlite` | JavaScript SQLite writer |

Format IDs must remain separate from display labels. In particular, `.csv` means **Combined CSV**, not CSV-in-ZIP.

The original `proOnly` flags, premium badges and paid-access branches are excluded from rebuild behavior. Every listed format must remain available locally.

## 3. Naming-pattern contract

The picker contains 18 built-in token sequences. Their IDs, exact token order, value transformations and output path construction are catalogued in [FILENAME_PRESET_AND_EXPORT_PATH_AUDIT_1.71.md](FILENAME_PRESET_AND_EXPORT_PATH_AUDIT_1.71.md). The 1.72 UI uses the same built-in naming model; no broader app-version comparison is required for this work.

The original picker rejects an `AGGREGATION_OPTION`-containing pattern when the format is not Combined CSV. This is an app-level compatibility restriction, not a filesystem/API constraint, and must not be copied.

Rebuild behavior:
- Keep every naming pattern selectable for every supported format.
- Expand `AGGREGATION_OPTION` when the selected exporter supplies aggregation settings.
- For exporters without an aggregation option, preserve the token literally or render it with another non-blocking deterministic rule. Do not reject the naming selection.
- Ignore the original custom-name and advanced-format entitlement gates.

The filename-producer work already establishes the six-argument `makePath` contract and the UTC folder-token source: the export worker supplies the recording's `record.path` as the UTC token; argument 2 separately supplies the Date used by local/epoch tokens. The `sharePaths` completion callback updates recording naming/cache state after sharing; it is not the path builder.

**Evidence:** [FILENAME_PRESET_AND_EXPORT_PATH_AUDIT_1.71.md](FILENAME_PRESET_AND_EXPORT_PATH_AUDIT_1.71.md), [MAKEPATH_ARGUMENT_CONTRACT_AND_UTC_CALLER_BOUNDARY_1.71.md](MAKEPATH_ARGUMENT_CONTRACT_AND_UTC_CALLER_BOUNDARY_1.71.md), [EXPORT_UTC_TOKEN_PRODUCER_AND_WORKER_TRACE_1.71.md](EXPORT_UTC_TOKEN_PRODUCER_AND_WORKER_TRACE_1.71.md), [SHAREPATHS_CALLER_AND_EXPORT_CALLBACK_TRACE_1.71.md](SHAREPATHS_CALLER_AND_EXPORT_CALLBACK_TRACE_1.71.md).

## 4. Combined CSV — settings and worker mapping

The Aggregation Settings screen edits five persisted preferences:

| UI setting | Preference | Values | Missing-value default |
|---|---|---|---|
| Resampling | `resampling` | `0.01s`, `0.1s`, `1s`, `10s`, `1min`, `10min` | `1s` |
| Numeric Downsampling | `numericDownsampling` | `avg`, `median`, `min`, `max` | `avg` |
| Non-Numeric Downsampling | `categoricalDownsampling` | `mode`, `first`, `last` | `mode` |
| Upsampling | `upsampling` | `null`, `forward fill` | `null` |
| Absolute Before Downsampling | `numericDownsamplingAbs` | `yes`, `no` | `no` |

The `getAggregationFromState` converter maps the display choices into worker arguments:

| Worker argument | Conversion |
|---|---|
| `resamplingInterval` | Seconds: 0.01, 0.1, 1, 10, 60 or 600 |
| `numericalGrouping` | Selected reducer string |
| `groupingAbsolute` | Boolean derived from yes/no |
| `categoricalGrouping` | Selected categorical reducer string |
| `upsampling` | `forwardFill` or `null` |

These are export-time transform settings, not live sensor sampling periods.

### 4.1 Aggregation Settings persistence

The screen uses draft state. Its `beforeRemove` handler checks `action.type`:
- `RESET`: return without saving.
- Any non-RESET removal: schedule the preference update after 1 ms.

The entry route is now statically closed. ExportScreen renders the shared AggregationOptions component with `screen: "Aggregation Settings"` for Combined CSV; the component's onPress handler invokes `navigation.navigate(screen)`. The return path is different: this component contains no back dispatch. The child `beforeRemove` listener receives an action generated by the navigation runtime/platform path. The exact action type on header back, Android system back and interactive gesture remains runtime-open; do not assume back, pop and reset are equivalent. See [the route/caller audit](EXPORT_ADVANCED_SETTINGS_ROUTE_CALLERS_1.72.md).

## 5. Parquet in ZIP — settings and worker mapping

The Parquet Settings screen edits two persisted preferences:

| UI setting | Preference | Values | Missing-value default |
|---|---|---|---|
| Precision | `parquetPrecision` | `Full`, `Compact` | `Full` |
| Compression | `parquetCompression` | `Balanced`, `Smallest` | `Balanced` |

The `getParquetOptionsFromState` converter maps them to native options:

| Worker argument | Conversion |
|---|---|
| `parquetCompressionLevel` | Balanced → 3; Smallest → 9 |
| `parquetCompact` | Full → false; Compact → true |

Both compression choices are Zstandard. Compact mode converts eligible numeric sensor values to float32; the source UI explicitly preserves full precision for time, `seconds_elapsed`, timestamp, latitude and longitude.

The native Parquet conversion is a distinct 1.72 route. It returns a result map containing output path and `keptAsCsv` on success. A native conversion error string causes the wrapper to log, delete the output directory and resolve null; library-load failure throws. Caller behavior for a resolved null result remains runtime-open.

### 5.1 Parquet Settings persistence

The `beforeRemove` handler has the same branch direction as Aggregation Settings:
- `RESET`: return without saving.
- Non-RESET removal: schedule the preference update after 1 ms.

The entry route is statically closed: ExportScreen renders the shared AggregationOptions component with `screen: "Parquet Settings"` for Parquet in Zip File, and its onPress handler invokes `navigation.navigate(screen)`. The return path contains no app-side back dispatch in this component; the child `beforeRemove` action is generated by the navigation runtime/platform path. The exact event action for header back, Android system back and interactive gesture remains runtime-open. See [the route/caller audit](EXPORT_ADVANCED_SETTINGS_ROUTE_CALLERS_1.72.md).

**Evidence:** [NETWORK_WIFI_PARQUET_PARITY_1.71_1.72.md](NETWORK_WIFI_PARQUET_PARITY_1.71_1.72.md), [EXPORT_UPDATE_ANALYSIS_1.72.md](EXPORT_UPDATE_ANALYSIS_1.72.md), [ORIGINAL_UI_NAVIGATION_AND_SCREEN_INVENTORY_1.72.md](ORIGINAL_UI_NAVIGATION_AND_SCREEN_INVENTORY_1.72.md).

## 6. Worker and finalization boundary

The [export format matrix](EXPORT_FORMAT_MATRIX_1.71_1.72.md) records the seven distinct serializers and their input filters/output layouts. The shared orchestration queues export work serially, performs a 1.5× free-space preflight estimate, writes temporary outputs, then moves results to final names. The preflight is a heuristic, not a reservation.

Important format-specific boundaries:
- ZIP: RNZipArchive wrapper/native worker; selected compression value 2 maps to the native FASTER level. Source folder and final `makePath` target are established. The ZIP-specific audit distinguishes the shared `.dir.tmp` working directory from the per-record captured-value `.tmp` path; the latter is not yet proven to be `.zip.tmp`, and its absolute base/captured-cell identity remain open. See [ZIP temp-path and final-move audit](ZIP_TEMP_PATH_AND_FINAL_MOVE_AUDIT_2026-12-29.md).
- JSON and Combined CSV: native export bridge; Combined CSV uses the settings mapping in §4.
- Parquet: native ParquetExporter / ARM64 library followed by common ZIP packaging; mixed Parquet/CSV/media output.
- XLSX and SQLite: JavaScript writers with their own ordering/schema/row behavior.
- KML: native writer with its own Location filename filter and schema.

Do not turn the original's arbitrary list/length/format compatibility restrictions into rebuild requirements. Retain only necessary path safety, valid serialization, real free-space checks and platform/file-system errors.

## 7. Remaining validation — deliberately not claimed as static completion

| Item | State | Required evidence |
|---|---|---|
| ExportScreen root RESET commit | Static branch mapped | Confirm root ExportScreen caller/navigation reset behavior in UI fixture |
| Aggregation/Parquet non-RESET save | Static branch mapped | Capture actual child-route return action and persisted values |
| Output destinations and sharing | Runtime open | Verify picker/provider behavior and final path on device |
| Parquet null-on-native-error caller | Runtime open | Observe UI state/message when worker resolves null |
| ZIP temporary destination | Partial static trace + runtime open | Keep `.dir.tmp` separate from per-record `.tmp`; prove whether captured value is `.zip`, whether the ZIP destination equals the `fs.mv` source, and the relative path base; test collision/failure cleanup. See [ZIP temp-path audit](ZIP_TEMP_PATH_AND_FINAL_MOVE_AUDIT_2026-12-29.md). |
| ZIP/JSON/Combined CSV/XLSX/SQLite/KML bytes | Runtime/output fixtures open | Independent reader, malformed/empty CSV, sidecar and exact-byte/hash fixtures |
| Parquet output schema/fallback list | Runtime/output fixtures open | Independent Parquet reader, schema/type/precision and `keptAsCsv` checks |

No export UI, worker, output or device fixture was run during this static consolidation.

## 8. Source index

- [ORIGINAL_UI_NAVIGATION_AND_SCREEN_INVENTORY_1.72.md — ExportScreen and advanced settings](ORIGINAL_UI_NAVIGATION_AND_SCREEN_INVENTORY_1.72.md)
- [SETTINGS_GETTER_DEFAULTS_AND_CLEAN_INSTALL_EFFECTIVE_STATE_1.72.md — clean-install export defaults](SETTINGS_GETTER_DEFAULTS_AND_CLEAN_INSTALL_EFFECTIVE_STATE_1.72.md)
- [LOCAL_SETTINGS_CONTROL_TRACE_1.72.md — format/name setters and advanced setting handlers](LOCAL_SETTINGS_CONTROL_TRACE_1.72.md)
- [LOCAL_SETTINGS_SIDE_EFFECT_TRACE_1.72.md — export caller and sharePaths handoff](LOCAL_SETTINGS_SIDE_EFFECT_TRACE_1.72.md)
- [EXPORT_FORMAT_MATRIX_1.71_1.72.md — per-format engine/output matrix](EXPORT_FORMAT_MATRIX_1.71_1.72.md)
- [FILENAME_PRESET_AND_EXPORT_PATH_AUDIT_1.71.md — 18 naming sequences](FILENAME_PRESET_AND_EXPORT_PATH_AUDIT_1.71.md)
- [ZIP_EXPORT_PATH_TRACE_1.72.md — per-record ZIP source/temp/final path flow](ZIP_EXPORT_PATH_TRACE_1.72.md)
- [NETWORK_WIFI_PARQUET_PARITY_1.71_1.72.md — Parquet native wrapper](NETWORK_WIFI_PARQUET_PARITY_1.71_1.72.md)
- [COMBINED_CSV_RESAMPLING_AND_AGGREGATION_1.71.md — aggregation algorithm](COMBINED_CSV_RESAMPLING_AND_AGGREGATION_1.71.md)
