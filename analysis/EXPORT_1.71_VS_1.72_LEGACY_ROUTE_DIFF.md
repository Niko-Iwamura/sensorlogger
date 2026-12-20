# Sensor Logger 1.71 → 1.72 export-route comparison

**Scope:** focused comparison of the Android base APK Hermes export helpers and native export Smali classes, not a complete whole-APK diff.

**Evidence:** the 1.71 and 1.72 base APK inventories, Hermes function tables and reconstructed export helper windows in their respective analysis/original-apk folders; the complete native class diff is analysis/original-apk-1.72/legacy-export-smali-diff.md; the new Parquet implementation is covered by EXPORT_UPDATE_ANALYSIS_1.72.md.

> Hermes line labels are reconstructed decompiler positions, not original JavaScript source lines or raw HBC byte offsets. Smali bodies are DEX disassembly, not Java/Kotlin source. Function-size changes alone do not prove semantic changes.

## 1. Native export Smali comparison

The comparison script selected the 26 class paths retained by the 1.71 native export trace, then found their 1.72 counterparts by DEX class descriptor. It normalized only .source and .line metadata; executable instructions, method descriptors, constants and branch structure were retained.

| Result | Count |
|---|---:|
| Identical after debug-metadata normalization | 22 |
| Changed executable/class bodies | 4 |
| Missing by descriptor | 0 |
| New 1.72-only Parquet exporter | 1 |

The complete class-by-class result and executable diffs are in analysis/original-apk-1.72/legacy-export-smali-diff.md.

### Existing native helpers that are unchanged

These key native format helpers are byte-identical after debug-metadata normalization:
- cm1.smali: Combined CSV per-file reader and numeric/categorical grouping.
- jkb.smali: JSON CSV-row writer and _decoded / serviceUUIDs conversions.
- bm1.smali: KML Location.csv filename filter.
- z37.smali: shared filename and UTF-8 reader helper.
- The other unchanged dependency classes are listed in the diff table.

This is strong evidence that the audited native Combined CSV reducer, JSON row mapping and KML filename-selection logic have not changed between the two base APKs.

### Four changed classes

1. **ikb.smali, native format dispatcher**
   - Return type changes from String to Object.
   - The dispatcher is rewritten from equality/branch checks into a sparse switch; register allocation and labels are consequently reworked.
   - The existing json, kml and Combined CSV csv branches remain present.
   - A new parquet branch calls com.reactlibrary.ParquetExporter.a(ReadableMap, String, String): WritableMap and returns that map.
   - The material change is the widened return contract plus the new Parquet dispatch; the old format branches remain in the dispatcher.

2. **ReactNativeBackgroundSensorsModule.smali**
   - Adds MODULE_NAME = "ReactNativeBackgroundSensors".
   - The bridge call to ikb.a(...) changes its expected return descriptor from String to Object, matching the dispatcher.

3. **j17.smali**
   - UI transition enum references change from obfuscated type Lcw7; to Ldw7;.
   - This is not a CSV/JSON/KML/SQLite/XLSX serializer change.

4. **e23.smali**
   - Two cast targets change from obfuscated type Liy7; to Ljy7;.
   - This is an obfuscated UI/application type change, not an export-format algorithm change.

### 1.72-only native addition

The 1.72 base APK adds com.reactlibrary.ParquetExporter, absent from the 1.71 base APK. Its Java bridge and ARM64 JNI implementation are described separately in EXPORT_UPDATE_ANALYSIS_1.72.md.

## 2. Hermes function-table comparison

The selected helper signatures remain the same (HBC parameter counts include JavaScript this):
- makePath: 7 parameters;
- sharePaths: 8;
- prepareExport: 7;
- readLines2: 4;
- sqlite: 5;
- xlsx: 3.

Function IDs and absolute offsets move between bundles. Relevant generator sizes:

| Helper / generator | 1.71 function ID / size | 1.72 function ID / size | Delta |
|---|---:|---:|---:|
| makePath outer function | #18345 / 165 B | #18360 / 165 B | 0 B |
| ?anon_0_sharePaths | #34867 / 502 B | #34915 / 494 B | −8 B |
| ?anon_2_prepareExport | #34868 / 622 B | #34916 / 755 B | +133 B |
| ?anon_2_exportRecordingToServer | #34869 / 1,233 B | #34917 / 1,221 B | −12 B |
| ?anon_2_doShare | #34870 / 793 B | #34918 / 785 B | −8 B |
| ?anon_0_readLines2 | #34871 / 866 B | #34919 / 858 B | −8 B |
| ?anon_2_sqlite | #34872 / 1,709 B | #34920 / 1,705 B | −4 B |
| ?anon_2_xlsx | #34873 / 709 B | #34921 / 705 B | −4 B |
| ?anon_2_writeTagsCsv | #32832 / 393 B | #32878 / 385 B | −8 B |
| make_xlsx_lib | #18486 / 5,587 B | #18501 / 5,587 B | 0 B |

The prepareExport generator grows by 133 bytes because it adds the Parquet call with parquetCompressionLevel and parquetCompact, then handles the returned keptAsCsv list and alert path. The smaller 4–12-byte reductions in other helpers prove the bytecode is not literally identical; they should not be called semantic changes without an instruction-level cause.

The 1.72 reconstructed helper windows are retained in analysis/original-apk-1.72/export-helpers-pseudo-1.72.md.

## 3. Confirmed JavaScript helper behaviour delta: XLSX ordering

A real legacy-format behaviour delta exists in the XLSX helper.

**1.71**
- Filter filenames by the exact case-sensitive .csv suffix.
- Use default JavaScript sort() followed by reverse().
- Result: descending lexical filename order.

**1.72**
- Filter filenames with the same case-sensitive .csv suffix.
- Use a custom comparator.
- A filename containing Result sorts before a filename that does not.
- Next, a filename containing Metadata sorts before one that does not.
- Remaining names are ordered by localeCompare in ascending order.

The 1.72 comparator is visible at reconstructed pseudo-source lines 1065294–1065339. Its ordering priority is:
1. names containing Result;
2. names containing Metadata;
3. all remaining names in locale-aware ascending order.

The 1.72 XLSX path still creates one worksheet per selected CSV, retains the first line as the first worksheet row, uses SheetJS array-of-arrays conversion, caps each sheet at 10,000 total lines, and writes base64 XLSX output. The changed comparator is the concrete legacy XLSX delta established by the focused source comparison.

## 4. Other reviewed JavaScript helper windows

The 1.72 bundle retains the named sqlite, xlsx and readLines2 helpers at shifted source labels.

The SQLite window still contains the key SQL templates:
- PRAGMA mmap_size=268435456;
- CREATE TABLE IF NOT EXISTS Tags (tag TEXT);
- INSERT INTO Tags VALUES;
- CREATE TABLE IF NOT EXISTS StudyMetadata (...);
- INSERT INTO StudyMetadata VALUES.

The case-sensitive .endsWith(".csv") filter and exact StudyMetadata.json lookup remain visible. The CSV table importer still uses first-row type inference and bound SQL values in the inspected 1.72 pseudo-source.

The 1.72 readLines2 window retains the chunked streaming reader and 256 KiB readBytesSync chunks with streaming UTF-8 decoding. Its function-table body is 8 bytes smaller, but no material change to chunk size or decoder strategy was found in the focused window.

The XLSX row collector still contains the 10,000-line guard and SheetJS base64 workbook output. The ordering comparator above is the concrete behaviour difference.

The writeTagsCsv generator is 8 bytes smaller in the 1.72 function table. That size delta does not prove a schema change; do not describe the body as byte-identical without a deeper instruction comparison.

## 5. Format-by-format conclusion

| Format / area | 1.71 → 1.72 conclusion |
|---|---|
| ZIP native module / Zip4j archive writer | Core native ZIP classes and dependencies were separately compared; the implementation remains identical after debug-metadata normalization. |
| JSON native row writer | jkb.smali is byte-identical; row typing and special-field conversion contract unchanged. |
| Combined CSV native parser/reducer | cm1.smali and traced dependencies are byte-identical; reducer and bin semantics unchanged. |
| KML native writer/filter | bm1.smali and relevant helpers are byte-identical; Location.csv suffix match and KML writer contract unchanged. |
| SQLite JS helper | Same named helper and key SQL templates; 4-byte function-size reduction; no material schema/filter change found in the inspected window. |
| XLSX JS helper | 4-byte function-size reduction; row cap and SheetJS serialization remain; **file-order comparator changes** as documented above. |
| Chunked CSV reader | 8-byte function-size reduction; 256 KiB chunks and streaming UTF-8 decode remain in the inspected window. |
| Common export preparation | Adds Parquet handling; 133-byte generator growth. |
| Parquet | New 1.72-only export route, Java bridge and ARM64 native library. |

## 6. Evidence boundary and unverified work

This is a focused comparison of 26 native classes selected by the 1.71 export trace, plus the 1.72 Parquet exporter. It is not a complete whole-APK class/resource/bundle delta inventory.

The Hermes function sizes and pseudo-source are reconstructed evidence. They show function-size and visible branch changes, but do not replace a full instruction-level semantic comparison of every function. In particular, do not claim every SQLite/XLSX/tag helper byte is identical merely because its main constants and data flow remain visible.

No original-app export fixture was run. Remaining validation:
- verify 1.72 XLSX ordering using a directory containing Result.csv, Metadata.csv and ordinary sensor CSVs;
- confirm sheet order, duplicate/invalid sheet names and 10,000-row boundary;
- run JSON, Combined CSV, SQLite, KML and ZIP fixtures against both versions;
- test SQLite SQL literal escaping and asynchronous completion behaviour;
- validate ZIP relative .zip.tmp base and collision/cleanup handling;
- validate Parquet ZIP contents with an independent reader and malformed/mixed CSV fixtures;
- compare outputs logically and byte-for-byte where stable fields permit it.
