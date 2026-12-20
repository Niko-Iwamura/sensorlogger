# Local export format matrix — Sensor Logger 1.71 / 1.72

**Status:** major static routing and serialization contracts consolidated; output fixtures remain open.  
**Branch:** inspect-original-apks  
**Primary sources:** reconstructed Hermes HBC99 pseudo-source from both base APKs, 1.71/1.72 Smali, 1.72 ARM64 Parquet JNI library and native disassembly.  
**Related evidence:** [CONTINUED_EXPORT_IMPLEMENTATION_ANALYSIS.md](CONTINUED_EXPORT_IMPLEMENTATION_ANALYSIS.md), [EXPORT_UPDATE_ANALYSIS_1.72.md](EXPORT_UPDATE_ANALYSIS_1.72.md), [NETWORK_WIFI_PARQUET_PARITY_1.71_1.72.md](NETWORK_WIFI_PARQUET_PARITY_1.71_1.72.md).

> Hermes source line numbers are reconstructed pseudo-source locations, not original JS source lines. Smali/DEX anchors identify the native implementation. None of the output claims below represents a runtime export test.

## Evidence/version scope

The focused 1.71/1.72 comparison is now documented in [EXPORT_1.71_VS_1.72_LEGACY_ROUTE_DIFF.md](EXPORT_1.71_VS_1.72_LEGACY_ROUTE_DIFF.md). It compares 26 native export-related classes by descriptor: 22 are identical after removing only .source/.line metadata, four differ, none are missing, and 1.72 adds ParquetExporter. The native JSON writer (jkb), Combined CSV reader/reducer (cm1), KML filter (bm1), and their traced helpers are among the identical classes. The ikb dispatcher changes its return descriptor and adds the Parquet branch. The Hermes helper comparison also finds a concrete 1.72 XLSX filename-ordering change: Result first, Metadata second, then localeCompare ascending; 1.71 used descending lexical order. The helper-size table and evidence limitations are in the cross-version report.

The 1.72-specific Parquet route is analyzed separately against its Hermes pseudo-source, DEX wrapper and ARM64 JNI library in [EXPORT_UPDATE_ANALYSIS_1.72.md](EXPORT_UPDATE_ANALYSIS_1.72.md). Static analysis does not replace original-app output fixtures.

## 1. Format and implementation matrix

| Format / extension | Availability | Engine | Input selection | Output layout and important behaviour |
|---|---|---|---|---|
| ZIP .zip | 1.71 and 1.72 | RNZipArchive wrapper (zipFolder / zipFiles) plus native Zip4j worker | Directory source selects folder zipping; file-list source selects file zipping. Wrapper strips `file://`. Export worker supplies `DocumentDirectoryPath/record.path` and `extension + ".tmp"` (ZIP: `.zip.tmp`). | Static contract: DEFLATE level 2 (`FASTER`) for files, STORE for directories/empty files, UTF-8 names, hidden-file inclusion, symlink exclusion/dangling-link failure, recursive unsorted traversal, recording-root omission, canonical relative entry paths, timestamps/attributes and ZIP64. Temporary destination is relative at the native boundary; its base directory and collision/cleanup behaviour still require runtime fixtures. See [ZIP_WRAPPER_AND_EXPORT_HANDOFF_1.71.md](ZIP_WRAPPER_AND_EXPORT_HANDOFF_1.71.md) and [EXPORT_TEMP_PATH_AND_FINAL_MOVE_TRACE_1.71.md](EXPORT_TEMP_PATH_AND_FINAL_MOVE_TRACE_1.71.md). |
| JSON .json | 1.71 and 1.72 | Android exportRecording bridge → native ikb dispatcher → jkb JSON writer | Selects case-sensitive `.csv` suffixes from `File.listFiles()`; excludes `manifest.csv` only. Metadata.csv, Tags.csv and Annotation.csv are eligible. No source sorting. | One flat UTF-8 JSON array of row objects. Each object starts with a filename-stem `sensor` property; ordinary CSV values stay strings. Missing cells are omitted; extra cells overwrite the shared `unknown` key. Duplicate headers overwrite. `serviceUUIDs` pipe-delimited content becomes an array; `_decoded` pipe-to-comma content is parsed and flattened when valid, otherwise retained as a string. Literal-comma parsing; quoted commas are not supported. See [JSON_EXPORT_NATIVE_SERIALIZATION_1.71.md](JSON_EXPORT_NATIVE_SERIALIZATION_1.71.md). |
| SQLite .sqlite | 1.71 and 1.72 | JS helper using Expo SQLite | Enumerates source directory and selects every case-sensitive `.csv` suffix; no explicit exclusions for Metadata.csv, Tags.csv, manifest.csv or Annotation.csv and no sort. `StudyMetadata.json` is located separately. | Opens DB in DocumentDirectoryPath, applies `PRAGMA mmap_size=268435456`. Always creates Tags(tag) and inserts the supplied recording tag array as inline SQL; creates StudyMetadata(title, description, asked, optional, value) only when exact StudyMetadata.json exists; plus one dynamic table per selected CSV. First data row determines column type (INTEGER/REAL/BOOLEAN/TEXT); header spaces become underscores; mismatched row widths are skipped; values are bound through placeholders. Uses literal-comma splitting. Tags array is passed separately and mapped to double-quoted SQL tuples; the StudyMetadata JSON sidecar is also inserted with a string-built statement. SQL quote escaping and completion ordering relative to asynchronous per-file batches still require fixtures. See [SQLITE_EXPORT_SCHEMA_AND_IMPORT_1.71.md](SQLITE_EXPORT_SCHEMA_AND_IMPORT_1.71.md).
| XLSX .xlsx | 1.71 and 1.72 | JS helper using SheetJS | Selects every case-sensitive `.csv` suffix (no explicit sidecar exclusions). 1.71 uses default sort then reverse (descending lexical). 1.72 uses custom priority: names containing `Result` first, then `Metadata`, then remaining names by `localeCompare` ascending. | One SheetJS worksheet per CSV, sheet name is filename stem; input becomes array-of-arrays (first line retained as header, cells remain strings). Chunked UTF-8 reader uses 256 KiB chunks. Stops at 10,000 total lines per sheet, including header. SheetJS base64 serialization is written through RNFS. Literal-comma splitting; quoted commas are not supported. This XLSX ordering difference is a confirmed 1.71/1.72 behaviour delta. See [XLSX_EXPORT_SHEETSJS_1.71_1.72.md](XLSX_EXPORT_SHEETSJS_1.71_1.72.md) and [EXPORT_1.71_VS_1.72_LEGACY_ROUTE_DIFF.md](EXPORT_1.71_VS_1.72_LEGACY_ROUTE_DIFF.md). |
| Combined CSV .csv | 1.71 and 1.72 | Android exportRecording bridge → native ikb / cm1 aggregation | Selects case-sensitively `.csv`-suffixed names from `File.listFiles()`; then excludes `metadata.csv`, `tags.csv` and `manifest.csv` case-insensitively. Includes `Annotation.csv`. No sorting is performed before per-file parser creation. | One UTF-8 time-grid CSV. Header begins `seconds_elapsed,`, followed by file-stem-prefixed channel names; the original first two source columns are omitted. Uses BigDecimal left-closed/right-open bins `[0,Δ)`, `[Δ,2Δ)`, etc. Numeric reducers are min/max/avg/median; categorical reducers are first/mode/last. Mode ties select the lexicographically greatest tied string; empty buckets produce blank cells unless `forwardFill` reuses the previous aggregated cell values. See [COMBINED_CSV_RESAMPLING_AND_AGGREGATION_1.71.md](COMBINED_CSV_RESAMPLING_AND_AGGREGATION_1.71.md). |
| KML .kml | 1.71 and 1.72 | Android exportRecording bridge → native ikb route writer | Uses the case-sensitive `endsWith("Location.csv")` suffix, not exact equality. Includes `Location.csv` and any other filename ending in `Location.csv`; does not match `LocationGps.csv` or `LocationNetwork.csv`. Input order is unsorted. | UTF-8 KML 2.2 document with Document `Sensor Logger`, Folder `Route`, required exact headers latitude/longitude/time/altitude; timestamp copied to `<when>`, coordinates written longitude,latitude,altitude, altitudeMode absolute. Literal-comma parsing and no XML escaping are visible. See [KML_EXPORT_NATIVE_WRITER_1.71.md](KML_EXPORT_NATIVE_WRITER_1.71.md). |
| Parquet-in-ZIP .parquet.zip | 1.72 only | Native ParquetExporter / libsensorlogger-parquet.so, then common ZIP export layer | Recursively walks the completed recording directory. Eligible CSV sensor streams are converted individually. metadata.csv, tags.csv and manifest.csv remain CSV sidecars; non-CSV files are preserved unchanged. | Mixed-format ZIP: individual .parquet files, preserved CSV fallbacks/sidecars and media/other assets. Full/Balanced defaults; Compact is float32 for eligible columns; Zstandard levels 3/9. Failed/unrepresentable CSVs can remain CSV and are listed in keptAsCsv. |

### Dispatcher and output-finalization contract

The selected format is routed by prepareExport; there is no universal serializer. Existing ZIP, JSON, Combined CSV, KML, XLSX and SQLite routes remain in 1.72. Parquet is a separate new branch.

The common export infrastructure:

1. Queues actual export tasks through queueExportTask / processQueue. The queue has one running worker and serializes jobs, even when the caller schedules several selected recordings.
2. Estimates required storage and checks available space against an estimated size multiplied by 1.5. This is a preflight heuristic, not a reservation.
3. Writes to temporary output paths (.tmp for ordinary outputs; the Parquet route stages a directory using .dir.tmp).
4. Finalizes by moving the temporary result to its final destination. Failure paths attempt cleanup and display a generic export-failure message.
5. The app keeps the device awake around export work.

The native Android exportRecording(recordingPath, outputPath, options) bridge dispatches JSON, Combined CSV and KML through ikb. The bridge worker resolves with the resulting output path; native bridge exceptions reject with E_EXPORT_FAILED. XLSX and SQLite are JavaScript implementations; ZIP uses RNZipArchive.

Evidence:
- prepareExport: 1.71 HBC 1059597–1060366; 1.72 implementation adds the Parquet route around 1061786–1061797 and follow-on staging/finalization through 1062180.
- queueExportTask: 684411–684438; processQueue: 681307–681487.
- Android exportRecording bridge: ReactNativeBackgroundSensorsModule.smali 3768–3979; worker/lambda 6827–7044.
- Native format dispatcher: ikb.smali (methods within 7–3358).

## 2. Shared source-folder side effect: Tags.csv

After a selected export has been generated/finalized, the app calls writeTagsCsv to create Tags.csv in the source recording directory, not the selected export output path.

- Header: tag.
- One tag per following line.
- Excludes tags beginning studyName: and the exact values To Upload, Uploaded, Story, Stream and Result.
- First export of a recording occurs before this sidecar has been created; subsequent exports may see it in the source directory.

This creates format-dependent repeated-export behaviour:

| Format | Explicit Tags.csv handling |
|---|---|
| Combined CSV | Excluded |
| SQLite | Excluded |
| Parquet-in-ZIP | Preserved as a CSV sidecar, not converted |
| JSON | No explicit Tags.csv exclusion; only manifest.csv is excluded |
| XLSX | CSV enumeration includes it if present at workbook-generation time |
| ZIP | Depends on whether the selected source is the recording folder or a specific file list; wrapper alone does not establish exact membership |

Do not merge Tags.csv with Annotation.csv, Metadata.csv, or the catalogue's private tag sidecar. They have different schemas and purposes.

Evidence: writeTagsCsv 1.71 HBC 684485–684667, called from prepareExport around 1060349–1060353; Parquet 1.72 sidecar preservation in EXPORT_UPDATE_ANALYSIS_1.72.md.

## 3. Combined CSV aggregation options

The native aggregation contract is:

- Options: resamplingInterval, groupingAbsolute, numericalGrouping, categoricalGrouping, upsampling.
- Interval is converted to BigDecimal.
- Default interval: 1 second; UI presets include 0.01 s, 0.1 s, 1 s, 10 s, 1 min and 10 min.
- Default numerical grouping: average.
- Default categorical grouping: mode.
- Default absolute: false.
- Default upsampling: null/no forward fill.
- Absolute mode is applied to individual numeric samples before min/max/avg/median aggregation.
- Median for an even sample count selects the upper middle item (sorted[size/2]), not the mean of the two central values.
- Mode ties resolve to the lexicographically greatest string among tied modes (the native implementation selects the maximum key after filtering to max-frequency entries).
- Missing buckets produce empty-string cells unless `forwardFill` is enabled; forward-fill reuses the prior aggregated values. The first empty bucket still has blank values because the previous-value list is initialized empty.

Native anchors:
- ikb.smali: option conversion / source filtering 1058–1324; output header 1435–1648; time-grid and bucket consumption 1653–1895.
- cm1.smali: numeric grouping 1061–1111 and 1750–2197; categorical grouping 1140–1720; empty-bucket / forward-fill 754–860.

## 4. Parquet-in-ZIP specific contract (1.72)

### User settings

| Setting | Default | Native option |
|---|---|---|
| Precision | Full | parquetCompact=false |
| Compact precision | opt-in | parquetCompact=true |
| Compression | Balanced | Zstandard level 3 |
| Smallest compression | opt-in | Zstandard level 9 |

Compact precision stores eligible floating columns as float32. Time-sensitive and geospatial fields retain full precision: time, seconds_elapsed, timestamp, latitude, longitude. The native fixed-string whitelist includes text-bearing, identifier, network, battery, activity and decoded fields such as text, ssid, bssid, carrier, serviceUUIDs, manufacturerData, _decoded, raw, type, activity, utc_time and the other names documented in EXPORT_UPDATE_ANALYSIS_1.72.md. Other columns are inferred from the first data row: strict signed 64-bit integer, then floating-point, otherwise text. Conversion hands rows to the Parquet writer in batches of 65,536.

### Mixed output and fallback rules

- Zero-byte CSV without a header: retain as CSV.
- Header-only CSV: native code constructs a zero-row Parquet table (output fixture still required).
- Row contains more values than the header: file falls back to CSV and is listed in keptAsCsv.
- Missing trailing values: represented as null.
- Later value incompatible with inferred column type: per-file conversion failure and CSV fallback.
- Non-CSV files/directories are preserved recursively. Native preservation attempts a hard link, then a symlink for absolute paths, then falls back to copying in 64 KiB chunks.
- Native CSV parsing uses literal commas and is not quote-aware.

Wrapper result:
- Native return null means conversion success; wrapper returns {path, keptAsCsv}.
- Native non-null error string: wrapper deletes output, logs error and resolves null.
- Library-load failure: wrapper throws IOException; the bridge rejects with E_EXPORT_FAILED.
- JS reads result.keptAsCsv; a resolved null therefore becomes an exception in the outer export handler and presents the generic export-failure path.

The result is a mixed ZIP, not a guarantee that every input CSV becomes Parquet. Preserve sidecars, media and per-file CSV fallbacks.

## 5. Format-specific correctness defects and rebuild decisions

| Original behaviour / limitation | Suggested local rebuild behaviour |
|---|---|
| JSON/SQLite/XLSX/Combined CSV/Parquet use literal-comma CSV splitting or conversion, not full quoted-field parsing. | Use a real quote-aware CSV parser/writer. Preserve value types/schema semantics separately from parser correctness. |
| JSON stores ordinary CSV values as strings and emits a flat array. | Keep that output contract unless a separately versioned schema is introduced. |
| SQLite uses a suffix-only `.csv` filter and does not explicitly exclude Metadata.csv, Tags.csv or manifest.csv; StudyMetadata.json is imported separately. | Preserve the observed directory enumeration/filter contract; confirm exact side-table execution order and sidecar behavior with fixtures. |
| XLSX silently truncates after 10,000 total CSV lines per sheet, including the header. | Prefer complete workbook output; report memory/output limitations rather than silently truncating. |
| Combined CSV even-count median is upper-middle; mode ties are lexicographically greatest. | Preserve exact aggregation results if exported numeric compatibility is required. |
| KML selects names by case-sensitive `endsWith("Location.csv")`, which is broader than exact `Location.csv`. | Preserve observed suffix matching for strict compatibility; separately test whether extra suffix-matching filenames occur in real recordings. |
| Parquet can preserve selected CSVs as fallbacks. | Keep the fallback list visible and retain the original CSV bytes for failed conversions. |
| ZIP internals are statically traced against the matched native DEX/Smali. | Runtime-confirm the relative `.zip.tmp` base, temp-to-final move, existing-file collision handling and actual archive output with original-app fixtures. |

## 6. 1.71 / 1.72 version delta

- 1.71: ZIP, JSON, Combined CSV, KML, XLSX and SQLite.
- 1.72: all above plus Parquet-in-ZIP and Parquet settings/UI.
- The focused native comparison covers 26 classes: 22 identical after debug-metadata normalization, four changed, zero missing, and one 1.72-only ParquetExporter. See [EXPORT_1.71_VS_1.72_LEGACY_ROUTE_DIFF.md](EXPORT_1.71_VS_1.72_LEGACY_ROUTE_DIFF.md).
- Native JSON (jkb), Combined CSV (cm1), and KML filtering (bm1) helpers are byte-identical in the compared class set. The ikb dispatcher changes its return descriptor from String to Object and adds the Parquet branch returning a React Native map.
- The focused Hermes comparison finds that XLSX file ordering changes: 1.71 descending lexical order; 1.72 Result-first, Metadata-second, then localeCompare ascending. The XLSX row cap and SheetJS serialization remain visible in both versions.
- 1.72 adds com.reactlibrary.ParquetExporter and ARM64 libsensorlogger-parquet.so. Zstandard JNI entry points move into that library alongside Parquet; Zstandard functionality is not removed.
- The existing legacy routes remain separate; live recording remains CSV-based. The 26-class Smali comparison is focused, not a complete whole-APK delta inventory.

## 7. Runtime export fixtures still required

For each format, run the original and the rebuild against identical recording folders and compare file inventories, bytes/hashes where stable, parsed structure and error outcomes:

- Empty recording, one sensor/one row, header-only stream, zero-byte CSV and missing Metadata.csv.
- CSV with quoted commas, quotes, embedded newlines, empty cells, null-like values, malformed rows and duplicate headers.
- Multiple segments, Camera/ and Audio/ directories, Bluetooth decoded streams, Annotation.csv, Tags.csv present and absent.
- JSON: duplicate headers, extra cells, fewer cells, serviceUUIDs and valid/invalid _decoded.
- SQLite: first data values empty/malformed, integer/real/boolean mixtures, table-name collisions and transaction/close failures.
- XLSX: duplicate sheet names and 9,999/10,000/10,001 row boundaries.
- Combined CSV: exact bin edges, even median, mode ties, null buckets, forward-fill, mixed types and source exhaustion.
- KML: no Location.csv, empty Location.csv, malformed coordinates, missing altitude/time.
- ZIP: folder versus explicit file list, entry ordering, timestamps, hidden files, symlinks, empty directories, nested media, relative `.zip.tmp` resolution, existing-final-file collision and repeated export after Tags.csv creation.
- Parquet: zero-byte/header-only CSVs, overfull/missing fields, mixed-type later rows, fixed-string whitelist, compact precision protections, Zstandard levels, native library load failure and existing-output deletion failure.

Do not describe any of these as runtime-tested until fixtures have actually been run on the original APK and compared with rebuild output.
