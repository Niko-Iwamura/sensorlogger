# Original export implementation — rebuild parity notes

Reference implementation: Sensor Logger 1.71 (com.kelvin.sensorapp).  
Full evidence report: [CONTINUED_EXPORT_IMPLEMENTATION_ANALYSIS.md](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/CONTINUED_EXPORT_IMPLEMENTATION_ANALYSIS.md).  
Native DEX/Smali excerpts: [native-export-smali-trace.txt](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/original-apk-1.71/native-export-smali-trace.txt).

The export format names alone are not enough for parity. The original uses three different execution paths and several non-obvious serialization rules.

## 1. Format routing

| Format | Original path | Key implementation detail |
|---|---|---|
| ZIP | RNZipArchive | Uses zipFolder or zipFiles; strips file:// prefix. |
| JSON | Native Android bridge | Flat JSON array, one object per source CSV data row. |
| Combined CSV | Native Android bridge | Time-grid aggregation, not concatenation. |
| KML | Native Android bridge | Reads filenames ending in exact case-sensitive Location.csv. |
| XLSX | JS / SheetJS | Genuine XLSX workbook, one sheet per CSV, original cap 10,000 rows/sheet. |
| SQLite | JS / Expo SQLite | Per-stream tables plus StudyMetadata and Tags. |

Original export dispatcher: reconstructed pseudo-source 1059597–1060366. Native bridge: ReactNativeBackgroundSensorsModule.smali 3768–3979 / 6827–7044; native helper ikb.smali 7–3358. XLSX and SQLite helpers are pseudo-source 1062732–1063165 and 1061651–1062732.

## 2. Staging and tags

The original uses a shared FIFO task queue with a single-running-worker guard: processQueue shifts and awaits one job before advancing to the next (pseudo-source 681307–681487; queueExportTask 684411–684438). The outer UI may use Promise.all, but export file generation is serialized. Each task writes to a temporary output ending in .tmp, checks available space against an estimate multiplied by 1.5, then moves successfully generated output to the final name. On failure it cleans up the temporary path. A separate Tags.csv is written after the selected export completes (pseudo-source 1059908–1059915, 1060117–1060128, 1060210–1060224, 1060349–1060353 and writeTagsCsv 684485–684667).

Tags.csv has one column named tag and one tag per line. It excludes tags prefixed studyName: and exact tags To Upload, Uploaded, Story, Stream and Result. It must not be conflated with Annotation.csv, Metadata.csv or the rebuild's private catalogue tag sidecar. It is persistent and created after an export: the first export is generated before Tags.csv exists, but repeat exports may see it. Combined CSV and SQLite explicitly filter it; the native JSON filter only excludes manifest.csv and the XLSX helper selects CSVs, so repeat-export behavior should be checked by fixture for each format.

## 3. JSON behavior

Original output is one flat JSON array. Each object represents one data row from one CSV. It gets a sensor property containing the filename without .csv; other properties come from that file's header. Ordinary field values remain strings.

Special conversions:
- serviceUUIDs: pipe-delimited string becomes an array.
- _decoded: pipes are changed to commas and the value is parsed as JSON. Parsed keys are merged into the row object; a parse failure leaves the raw value under _decoded.
- Empty CSV lines are skipped; manifest.csv is excluded; Metadata.csv is not excluded by the native filter.

The native writer splits on literal commas, so quoted commas can corrupt field alignment (jkb.smali 2010–2452). The rebuild should use a proper CSV parser; this is a correctness improvement, not bug-for-bug parity.

## 4. SQLite behavior

The original creates:
- StudyMetadata(title TEXT, description TEXT, asked TEXT, optional BOOLEAN, value TEXT);
- Tags(tag TEXT);
- one dynamic table per CSV file, using the filename without extension.

The dynamic CSV pass excludes Metadata.csv, Tags.csv and manifest.csv; it includes Annotation.csv. Header spaces become underscores. Types are inferred from the first data value: boolean text -> BOOLEAN; decimal/scientific number -> REAL; integer-like number -> INTEGER; other text -> TEXT. Prepared placeholders and batch execution are used. Rows with a split field count that differs from the header are skipped. The importer splits literal commas, not quoted CSV fields.

The visible helper does not create a Metadata table or import the version-3 Metadata.csv row into the dynamic table set. A rebuild may include a well-formed Metadata table as a deliberate improvement, but must document the divergence (original sqlite helper 1061651–1062732).

## 5. XLSX behavior

The original uses SheetJS and produces a genuine .xlsx workbook. CSV filenames are sorted lexically and reversed; each becomes a worksheet named after the filename without .csv. Workbook creation uses book_new, aoa_to_sheet and book_append_sheet, then serializes with bookType xlsx.

The original's row append callback checks the accumulated worksheet array length before each push and stops once it reaches 10,000 total worksheet rows. The CSV header is read into that same array, so a normal one-header CSV can contribute at most 9,999 data rows. No truncation warning is visible. The rebuild should not silently truncate: either support the complete file or expose a clear limit/error. Its CSV reader uses comma splitting, so quoted commas are also mishandled (pseudo-source 1062732–1063165; chunked read helper 1061376–1061650).

## 6. Combined CSV semantics

The native helper takes resamplingInterval, groupingAbsolute, numericalGrouping, categoricalGrouping and upsampling (ikb.smali 1058–1123).

Source files are selected from CSVs excluding case-insensitive Metadata.csv, Tags.csv and manifest.csv. Annotation.csv is included. The output header is seconds_elapsed followed by flattened fields from each source CSV starting at column index 2; the original epoch time column is not kept. Duplicate field names from different streams are not sensor-prefixed and can therefore be ambiguous (ikb.smali 1176–1324, 1435–1648).

Time begins at zero and advances using BigDecimal. Each bucket is left-closed/right-open: [start,end). Values whose seconds_elapsed is strictly less than the bucket end enter the current bucket; the row exactly on the right boundary belongs to the next bucket. Output seconds_elapsed labels the left edge (ikb.smali 1653–1895; cm1.smali 627–747).

Aggregation requirements:
- groupingAbsolute applies Math.abs to each numeric sample before grouping.
- Numerical grouping: min, max, avg, median.
- Median sorts values and takes index size/2; even sample counts select the upper middle value, not the average of the two central values.
- Categorical grouping: first, mode, last.
- Mode ties resolve to the first encountered value.
- forwardFill carries the preceding grouped value into a bucket with no source sample; otherwise the cell remains null/empty.
- Empty/nonnumeric cells do not enter numerical aggregation and follow the categorical path.

These are backed by the native cm1 aggregator (roughly Smali 614–2542; field parsing around 863–1111, categorical grouping 1140–1720, numerical grouping 1750–2197, no-row/forwardFill 754–860).

Defaults already found in the UI: intervals 0.01/0.1/1/10/60/600 seconds (default 1s); numerical avg; absolute off; categorical mode; upsampling null.

The original parser uses literal comma splitting. The rebuild should use correct CSV parsing while preserving the original aggregation math. Fixture tests should explicitly cover boundary timestamps, even-count median, mode ties, forward-fill across gaps, duplicate field names and all streams ending at different times.

## 7. KML and ZIP

KML emits a KML 2.2 document with a Route folder and Placemark records. Its FileFilter calls String.endsWith("Location.csv") with case-sensitive matching. Thus only the canonical Location.csv is selected; LocationGps.csv and LocationNetwork.csv are not merged. Coordinates are written longitude,latitude,altitude. Original evidence: ikb.smali 447–970 and bm1.smali 10–56.

ZIP uses RNZipArchive through the TurboModuleRegistry / NativeModules fallback, with zipFolder or zipFiles based on input shape. The wrapper strips file:// (pseudo-source 1076083–1076191). Archive ordering, hidden-file inclusion and compression settings still need a ZIP fixture.

## 8. Required rebuild changes / validation

1. Replace the SpreadsheetML .xls helper with real OOXML XLSX; remove the original silent 10k-row cap rather than silently truncating.
2. Implement Combined CSV as a real time-grid aggregator with the rules above; don't concatenate source rows.
3. Match JSON flattening and BLE special-field conversions while using quote-aware CSV input.
4. Match SQLite stream tables and StudyMetadata/Tags; decide whether to add an explicit Metadata table.
5. Keep KML based on canonical Location.csv, not merged optional location sources.
6. Make export staging/failure cleanup robust and preserve separate Tags.csv semantics.
7. Test all formats with commas/quotes in text, empty fields, duplicate headers, missing source files, large recordings, segment folders, multi-file output and interrupted exports.

### Confidence and remaining fixtures

The format dispatch, JSON row mapping, SQLite table selection, XLSX row limit, Combined CSV binning/grouping, and KML Location.csv suffix filter are visible in source/DEX. Actual output bytes, malformed inputs, SQL table-name collisions, duplicate XLSX sheet names, KML malformed-location handling, ZIP archive internals, and interruption safety still need output fixtures. No claim is made that static reverse engineering alone proves those runtime edge cases.
