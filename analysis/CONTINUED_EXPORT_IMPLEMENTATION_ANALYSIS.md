# Continued original-code analysis — export execution and file formats

**Reference APK:** Sensor Logger 1.71 (com.kelvin.sensorapp)  
**Scope:** local recording exports and their actual serialization paths.  
**Primary evidence:** Hermes HBC99 reconstructed pseudo-source and Android DEX/Smali from the original base APK. The complete targeted native trace is in [native-export-smali-trace.txt](original-apk-1.71/native-export-smali-trace.txt).

> **Evidence caveat:** JS line numbers below refer to reconstructed pseudo-source, not original JS. Smali line numbers refer to apktool-decoded DEX disassembly. Decompiled/obfuscated names such as ikb, jkb, cm1 and bm1 are implementation helpers, not meaningful source-level names. They are cited so the behavior is reproducible. The export paths discussed here do not provide a quote-aware CSV parser.

## 1. Export routing and completion semantics

The UI-level prepareExport dispatcher routes the selected format to different implementations; there is no single universal exporter:

| Format | Extension | Execution path |
|---|---|---|
| ZIP | .zip | RNZipArchive wrapper; zipFolder or zipFiles |
| JSON | .json | Native exportRecording bridge, DEX JSON writer |
| Combined CSV | .csv | Native exportRecording bridge, DEX resampling/aggregation |
| KML | .kml | Native exportRecording bridge, DEX route writer |
| XLSX | .xlsx | JavaScript helper using SheetJS |
| SQLite | .sqlite | JavaScript helper using Expo SQLite |

Source locations:
- prepareExport: pseudo-source **1059597–1060366**.
- Native Android exportRecording(recordingPath, outputPath, options) bridge: ReactNativeBackgroundSensorsModule.smali **3768–3979**, worker/lambda **6827–7044**.
- The worker calls obfuscated Likb.a(options, recordingPath, outputPath) and resolves with the returned output path; exceptions reject the promise with E_EXPORT_FAILED.
- Native helper dispatches format to json, csv and kml: ikb.smali **7–3358**.

The JS preparation path assembles each selected recording's source directory and a temporary output name ending in .tmp (pseudo **1059908–1059915**). Before writing, it checks available disk space against an estimate multiplied by **1.5** (**1060117–1060128**). A successful exporter is moved from the temporary name to its final name (**1060210–1060224**); failure cleanup uses a safe unlink path. The path also keeps the device awake around export work. The exact disk-space estimate is an implementation heuristic, not a guarantee of available space after concurrent writes.

The dispatcher uses a queue helper (queueExportTask, pseudo **684411–684438**) backed by a shared pending-task array and a single-running-worker guard. processQueue (pseudo **681307–681487**) sets the guard, shifts one task, awaits it, resolves or rejects that task's promise, then advances to the next task; when the queue drains it clears the running state. The outer UI may use Promise.all for selected recording jobs, but the queue serializes the actual export tasks. Preserve this sequential queue contract; do not write several exports concurrently.

### A second CSV file is written after the selected export

After the selected output is generated and finalized, the app calls writeTagsCsv (pseudo **684485–684667**, called from **1060349–1060353**) to write Tags.csv into the source recording directory. The source directory is assembled as the root recording directory plus recording.path (pseudo **1059908–1059912**); it is not the selected export output path. Its header is tag, followed by one tag per line. It excludes tags prefixed studyName: and the exact values To Upload, Uploaded, Story, Stream, and Result.

This is not Annotation.csv, not Metadata.csv, and not the recording catalogue's private tag sidecar. It is a persistent source-folder CSV sidecar created after the export operation. Therefore the first export occurs before Tags.csv is created, while later exports can encounter it. The input filters differ: Combined CSV and SQLite explicitly exclude tags.csv; the native JSON filter only excludes manifest.csv, and the XLSX helper selects CSV files. Whether the generated sidecar is included in each repeat-export output depends on that format's source enumeration and should be checked with a repeated-export fixture.

## 2. JSON: flattened event array, not a copy of the recording folder

The native JSON writer (jkb.smali, method b(String, BufferedWriter, boolean), **2010–2452**) reads CSV files line by line and appends JSON objects to one output array.

For each data row:
- It takes the source filename (without .csv) as the sensor property.
- It uses the CSV header cells as property names.
- Ordinary values are stored as strings; the exporter does not infer numeric JSON types.
- Each sensor row becomes an independent object in the same flat array. It does not create one nested array/object per sensor.

Special handling:
- A non-empty serviceUUIDs field is split on | into an array.
- A non-empty _decoded field has | replaced by commas and is parsed as JSON. When parsing succeeds, its properties are merged into the row object instead of retaining a nested _decoded string. When parsing fails, the raw string is retained under _decoded.

The native JSON path skips empty lines and excludes manifest.csv. The filter does not exclude Metadata.csv; therefore do not assume JSON is limited to measurement streams. Source: ikb.smali **38–400** and jkb.smali **2010–2452**.

**Important CSV limitation:** the JSON writer splits a line on literal commas. It does not implement RFC-style quoted-field parsing. A comma inside a quoted field is treated as a delimiter and can shift values relative to headers. This affects text-bearing streams such as Annotation.csv and custom decoder output. A rebuild should prefer correct CSV parsing unless strict bug-for-bug compatibility is deliberately required; call that an intentional compatibility improvement.

## 3. SQLite: dynamic per-CSV tables plus two dedicated tables

SQLite is produced by a JavaScript helper (sqlite, pseudo **1061651–1062732**) using Expo SQLite.

The exporter:
- Opens a database at the requested output path.
- Executes PRAGMA mmap_size=268435456 (256 MiB).
- Creates a StudyMetadata table with columns title TEXT, description TEXT, asked TEXT, optional BOOLEAN, value TEXT.
- Creates a Tags table with tag TEXT.
- Imports study metadata from StudyMetadata.json and recording tags into their respective tables.
- Creates one dynamic table per selected CSV file, using the filename without .csv as the table name.
- Excludes case-insensitive metadata.csv, tags.csv and manifest.csv from the dynamic CSV-table pass. It does not exclude Annotation.csv, so annotations are represented as their own table.

Header column names have spaces changed to underscores. Types are inferred from the first data value:
- nonnumeric values become TEXT, except case-insensitive true / false, which become BOOLEAN;
- decimal/scientific numeric spellings become REAL;
- integer-looking numeric spellings become INTEGER.

Rows are inserted with prepared placeholders (?) through batch execution. A row is inserted only when its comma-split field count matches the header count; mismatching rows are skipped. The importer splits literal commas rather than parsing quoted CSV fields.

**Important omission:** the dynamic-table filter excludes Metadata.csv, and the separately created tables are StudyMetadata and Tags. Do not claim that the SQLite export contains the recording's version-3 Metadata.csv row in a Metadata table. The visible helper does not create such a table.

Source: sqlite pseudo **1061651–1062732**. The first-value inference and dynamic SQL setup occur in the helper; exact behavior for malformed/empty first cells should be verified with a fixture before being reproduced.

## 4. XLSX: real SheetJS workbook, one sheet per CSV, 10,000-row cap

The xlsx helper (pseudo **1062732–1063165**) uses SheetJS:
- It selects CSV files, sorts their filenames lexically and reverses the order (**1062825–1062840**).
- Creates a workbook with book_new() (**1062842–1062846**).
- Reads each CSV into an array-of-arrays and creates a worksheet with aoa_to_sheet; sheet names are the source filename without the final .csv (**1062888–1062898**, **1062930–1062935**).
- Appends one worksheet per selected CSV.
- Serializes using write({type: 'base64', bookType: 'xlsx'}) and writes the base64 data to disk (**1063050–1063060**).

This is a genuine .xlsx workbook, not SpreadsheetML XML renamed to .xlsx (nor the rebuild's current SpreadsheetML .xls helper).

**Hard limit:** the row-array append logic stops adding rows after **10,000 rows per sheet** (**1062952–1062985**). The visible code does not add a warning or truncation marker. Treat this as a silent per-sheet truncation limit in the original implementation.

The file reader uses chunked reads (262,144-byte chunks) and a TextDecoder (readLines2, pseudo **1061376–1061650**), but the complete sheet rows are still accumulated for SheetJS. The workbook helper splits CSV lines on literal commas, so quoted commas are not handled correctly. This is a compatibility limitation, not a behavior the rebuild should necessarily preserve.

The XLSX path selects CSV files rather than applying the Combined CSV exclusions. In practice this path builds sheets from the recording folder's CSV files, including the metadata stream; a Tags.csv generated afterward should not be assumed present at workbook-generation time.

## 5. Combined CSV: native time-grid aggregation

This is the most technically distinct export. It is not a renamed per-sensor CSV and does not simply concatenate files.

### Source selection and output header

The native helper receives:
- resamplingInterval
- groupingAbsolute
- numericalGrouping
- categoricalGrouping
- upsampling

It converts the interval to BigDecimal (ikb.smali **1058–1123**). It selects CSV files but excludes case-insensitive Metadata.csv, Tags.csv and manifest.csv (**1176–1324**). Annotation.csv is not excluded.

For each selected stream it constructs a reader/aggregator (cm1). The output header is seconds_elapsed, followed by the flattened source headers from column index 2 onward; the original epoch time column is omitted (**1435–1648**). The field names are concatenated in source-file order; this is not a sensor-prefixed namespace, so duplicate field names from different files can remain ambiguous.

### Time buckets

The output clock starts at zero and advances by the configured interval using BigDecimal arithmetic (**1653–1750**). For a bucket ending at t+Δ, each source reader consumes rows while its seconds_elapsed value is strictly less than the bucket end. The emitted seconds_elapsed is the bucket's left edge. This implements left-closed, right-open bins:

    [0, Δ), [Δ, 2Δ), [2Δ, 3Δ), ...

Rows exactly on the right boundary are deferred to the next bin. Each input file's first two columns are treated as time and seconds_elapsed; the latter is parsed as BigDecimal. Lines with fewer than two comma-separated cells are skipped. See ikb.smali **1653–1895** and cm1.smali **627–747**.

### Values and grouping

For every output field, numeric-looking cells are parsed as doubles; empty or nonnumeric values do not enter the numerical collection and follow the categorical path.

- **Absolute first:** when groupingAbsolute is true, the absolute value of each numeric sample is taken before grouping (cm1.smali **1061–1111**). It is not the absolute value of the final average/minimum/maximum.
- **Numerical grouping:** min, max, avg, median (cm1.smali **1750–2197**). Average is sum/count. Median sorts the values and picks index size / 2; with an even number of samples this is the upper middle value, not the mean of the two central values.
- **Categorical grouping:** first, mode, last (cm1.smali **1140–1720**). Mode counts insertion-ordered values; ties resolve to the first value encountered among the tied modes.
- **No samples in the bucket:** upsampling: forwardFill carries the preceding grouped value forward; otherwise the cell remains null/empty. The no-row branch is explicit at cm1.smali **754–860**.

The visible aggregator therefore has distinct numerical and categorical paths. Do not convert every column to numeric or apply numerical grouping indiscriminately.

### Defaults and user settings

The previously traced UI contract remains: intervals 0.01 s / 0.1 s / 1 s / 10 s / 1 min / 10 min (default 1 s); numerical grouping avg by default; absolute disabled by default; categorical grouping mode by default; upsampling null by default. These are configuration defaults; the aggregation behavior above is now backed by native DEX evidence.

**CSV parsing warning:** the aggregator uses literal comma splitting, not quoted-field parsing. Fields containing commas can be shifted. A rebuild should use a proper CSV parser and treat that as a deliberate correctness improvement.

## 6. KML: route export reads only files ending in Location.csv

The DEX writer creates a KML 2.2 document named Sensor Logger, with a Folder named Route, and emits route Placemarks from the selected location file. Coordinates are written in KML order longitude,latitude,altitude; time is emitted as a timestamp and altitude uses the absolute altitude mode. See ikb.smali **447–970**.

The FileFilter is now confirmed in bm1.smali **10–56**. It calls String.endsWith("Location.csv") (case-sensitive). Thus the canonical Location.csv is selected; LocationGps.csv and LocationNetwork.csv are not. This confirms that the current rebuild's decision to source KML from the canonical Location stream is consistent with the original.

KML's route writer is in the native ikb helper; it is not the XLSX/SQLite JS helper. If canonical Location.csv is missing or empty, do not claim that the original will automatically merge the optional location streams into KML.

## 7. ZIP: separate archive module

The ZIP path uses RNZipArchive (resolved through TurboModuleRegistry with NativeModules fallback) and chooses zipFolder or zipFiles depending on whether the provided source argument is a directory path or a list of files. The wrapper strips a file:// prefix before passing local paths. Hermes source: pseudo **1076083–1076191**.

The exact archive entry ordering, compression settings and treatment of hidden files are not established by this wrapper alone; validate a produced ZIP fixture rather than infer them from the method name.

## 8. Rebuild parity priorities updated by this trace

1. **Combined CSV:** implement a proper time-grid aggregator with the exact bin boundaries, field flattening, source exclusions, absolute-before-aggregation option, numerical/categorical policies and forward-fill semantics. Add fixture coverage for upper-median behavior and mode ties.
2. **XLSX:** use a real OOXML .xlsx writer. The original truncates at 10,000 rows per sheet; the rebuild can improve this, but should not silently truncate.
3. **JSON:** emit the original's flat event array with source sensor labels and special serviceUUIDs / _decoded normalization; use a real CSV parser rather than reproducing quoted-comma corruption.
4. **SQLite:** create per-stream tables plus StudyMetadata and Tags; decide explicitly whether to include a proper recording Metadata table as a deliberate improvement over the original's omission.
5. **KML:** consume only canonical Location.csv for direct parity; do not silently substitute GPS/network files.
6. **Export safety:** preserve the temporary output then final move pattern, disk-space guard and queue semantics. Keep cleanup robust, ensure incomplete outputs are never presented as finished.
7. **Tags:** preserve the separate tag export and original filtering rules, distinct from Annotation.csv and catalogue tag sidecar.
8. **Fixtures:** compare outputs of all six formats with original app fixtures; include text containing commas/quotes, empty cells, duplicate headers, missing files, multi-segment recordings, 10k+ rows, Combined CSV boundary samples, and first-versus-repeat export after Tags.csv has been written back to the source recording directory.

## 9. Remaining uncertainties

Static analysis now establishes the major format routing and serialization behavior, but the following still need original output fixtures or targeted native tests:
- Full JSON behavior for duplicate CSV header names and rows with more cells than headers.
- Exact SQLite typing for empty/malformed first values, SQL table naming collisions and transaction/close ordering.
- XLSX behavior for duplicate sheet names and the precise threshold semantics around the 10,000th row.
- Combined CSV behavior for NaN/Infinity, mixed numeric/text rows, empty source files, duplicate flattened headers and when every stream is exhausted at different times.
- KML date parsing/altitude behavior for null or malformed location rows.
- ZIP content/order and whether hidden files or segment subdirectories are included in each wrapper mode.
- Export queue behavior under simultaneous user requests, process death while writing, disk-space changes after the preflight check, and whether fs.mv is atomic on all target storage providers.

These are now fixture-validation items, not reasons to guess at the static-code behavior above.
