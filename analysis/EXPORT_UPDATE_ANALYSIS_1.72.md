# Sensor Logger 1.72 — export update analysis

**Compared:** Sensor Logger 1.71 vs 1.72  
**App archive commit:** `57d0483fd6b1a47840ffaca1a4c3ed2b06649bce` (`V.172 - new storage method`)  
**Inspection branch:** `inspect-original-apks`  
**Scope:** Android base APK, ARM64 native split, Hermes JS bundle, and 1.71 baseline APK.

## Executive finding

Sensor Logger 1.72 adds a **Parquet-in-ZIP export format**. This is an export-time conversion path, not a replacement of the live recording format: the exporter reads the recording directory's CSV files, converts eligible sensor CSVs to individual `.parquet` files, preserves selected sidecars and other assets, and packages the result as a ZIP.

The 1.71 APK does not contain the Parquet UI/settings symbols, the `com.reactlibrary.ParquetExporter` DEX class, or the new `libsensorlogger-parquet.so` ARM64 library. A focused descriptor-based native comparison covers 26 export-related classes: 22 are identical after removing only `.source`/`.line` metadata, four differ, none are missing, and 1.72 adds ParquetExporter. The complete diff is committed at [legacy-export-smali-diff.md](original-apk-1.72/legacy-export-smali-diff.md), with the interpretation in [EXPORT_1.71_VS_1.72_LEGACY_ROUTE_DIFF.md](EXPORT_1.71_VS_1.72_LEGACY_ROUTE_DIFF.md).

The `ikb` dispatcher return descriptor changes from `String` in 1.71 to `Object` in 1.72, and 1.72 adds the `parquet` sparse-switch case returning a React Native map. The old JSON/Combined CSV/KML branches remain. The native JSON writer (`jkb`), Combined CSV reader/reducer (`cm1`) and KML filename filter (`bm1`) are byte-identical across the two compared base APKs after debug-metadata normalization. A separate Hermes helper comparison found a concrete legacy XLSX delta: 1.71 sorts then reverses filenames, while 1.72 prioritizes names containing `Result`, then `Metadata`, then uses `localeCompare` ascending. Parquet is an additional export branch, not a replacement of the legacy serializers.

## What the UI exposes

- A new format titled **“Parquet in Zip File”**; the format metadata marks it `proOnly: true`.
- The format description says each sensor is exported to a compressed Parquet file and packaged in a ZIP.
- A dedicated **Parquet Settings** screen exposes precision and compression.
- Defaults are **Full** precision and **Balanced** compression.

### Precision

`getParquetPrecision` defaults to `Full`. `getParquetOptionsFromState` maps:

| Setting | Native option | Meaning |
|---|---:|---|
| Full | `parquetCompact = false` | Keep numeric values at their recorded precision. |
| Compact | `parquetCompact = true` | Store eligible numeric values as 32-bit floats (~7 significant digits). |

The UI help explicitly exempts `time`, `seconds_elapsed`, `timestamp`, `latitude`, and `longitude` from compact precision. It says Compact saves about a third on iPhone exports; Android sensor values are already 32-bit, so Android exports should see little size reduction from this option.

### Compression

Both choices use Zstandard:

| Setting | Native compression level |
|---|---:|
| Balanced (default) | 3 |
| Smallest | 9 |

The app's help says Smallest typically makes files a few percent smaller but takes somewhat longer to prepare.

## Export pipeline

1. The existing export queue (`queueExportTask`) is still used. The common export path checks free space using a **1.5×** estimate and uses a `.dir.tmp` working directory. This is consistent with the older export infrastructure.
2. For `PARQUET_FORMAT`, the JS `prepareExport` path calls the native `exportRecording` bridge with `{ format: 'parquet', parquetCompressionLevel, parquetCompact }`.
3. The native exporter walks the recording directory. Eligible CSV sensor files are converted to Parquet, with the output filename changed from `.csv` to `.parquet`.
4. `metadata.csv`, `tags.csv`, and `manifest.csv` are explicitly excluded from conversion and retained as CSV sidecars. Non-CSV files are retained unchanged. The native preservation helper first attempts a hard link; for absolute source paths it also attempts a symlink, then falls back to opening and copying the file in 64 KiB chunks. Directories are traversed recursively.
5. A zero-byte CSV with no header is retained as CSV. A header-only CSV follows a different native path: static control flow creates a zero-row Parquet table (this specific case still needs an output fixture). A data row with more fields than the header causes that file to fall back to CSV and be listed in `keptAsCsv`. Missing trailing cells are represented as nulls rather than being rejected. A later value that cannot be represented by the inferred column type causes per-file conversion failure and CSV fallback. The JS caller displays an alert naming the files returned in `keptAsCsv`. A header-only CSV is not included in this fallback description: static native control flow creates an empty Parquet table for it, pending validation with an actual output file.
6. The native method creates a staging directory (its implementation calls `mkdir`; it does not itself write a ZIP container). The JS export pipeline performs the common folder-size and `writeTagsCsv` handling, then produces the registered `.parquet.zip` format using the app's ZIP-export layer. The format constant is `.parquet.zip`, and the user-facing description says audio, images, and other files are included unchanged.

This means the Parquet archive is a **mixed-format ZIP** when a recording contains sidecars, zero-byte CSVs, CSVs that fail schema/type conversion, or non-CSV assets. It is not necessarily a ZIP containing only `.parquet` files.

## Native implementation change

The 1.72 ARM64 split adds `libsensorlogger-parquet.so` (594,608 bytes). The 1.71 ARM64 split instead had `libreactnativezstd.so` (508,520 bytes). In 1.72, the new library exports:

```text
Java_com_reactlibrary_ParquetExporter_nativeExport
Java_com_reactlibrary_ZstdModule_nativeCompress
Java_com_reactlibrary_ZstdModule_nativeDecompress
```

So Zstandard support was **not removed**; its JNI compression/decompression entry points moved into the new library alongside the Parquet exporter. The old standalone Zstd library is absent from the 1.72 ARM64 split.

The new library contains the embedded `carquet` Parquet writer and schema code. Useful embedded diagnostics/metadata strings include `ARROW:schema`, `sensorlogger.precision`, `sensorlogger.compression`, `sensorlogger.source`, `.parquet`, and explicit Parquet schema/writer failure messages. Its fixed string-column whitelist contains `text`, `routeValue`, `ssid`, `bssid`, `carrier`, `SSID`, `BSSID`, `capabilities`, `id`, `name`, `localName`, `isConnectable`, `serviceUUIDs`, `manufacturer`, `model`, `serialNumber`, `firmwareRevision`, `hardwareRevision`, `softwareRevision`, `manufacturerData`, `serviceData`, `advertisement`, `_decoded`, `raw`, `macAddress`, `type`, `isConnected`, `isInternetReachable`, `isWifiEnabled`, `isConnectionExpensive`, `ipAddress`, `cellularGeneration`, `batteryState`, `lowPowerMode`, `health`, `activity`, and `utc_time`. Other columns are inferred from the first data row: strict signed 64-bit integer, then floating-point, otherwise text. Compact stores eligible floating columns as float32 but leaves `time`, `seconds_elapsed`, `latitude`, `longitude`, and `timestamp` at full precision. The native converter hands rows to the Parquet writer in batches of 65,536. It uses literal-comma splitting, not quoted CSV parsing; this is a real compatibility defect for quoted commas.

The JNI `nativeExport` wrapper accepts source and destination paths, compression level, compact boolean and a one-element String array used as an output parameter for newline-delimited fallback filenames. The native method returns a nullable error string: null means success; non-null means conversion failure. The Java wrapper splits the output parameter and returns `{path, keptAsCsv}` on success; on native error it deletes the output directory, logs the error and returns null. Failure to delete an existing output directory also logs and returns null. Failure to load the library throws an IOException (the RN module rejects with `E_EXPORT_FAILED`). The underlying native directory walker and CSV writer were confirmed by ARM64 disassembly; this is not just a bundle-string inference.

## What did not change / parity implications

- The 1.72 export selector still contains the existing JSON, CSV, KML, XLSX, and SQLite paths. Parquet is added as a distinct route, not a universal serializer replacing all formats.
- The established queue, temporary-directory flow, disk-space guard, folder-size handling, and `writeTagsCsv` helper remain in the JS export pipeline.
- SAF/document-tree and `op-sqlite` string markers appear in both 1.71 and 1.72. They are not evidence of this release's new export feature.
- For a local reimplementation, treat Parquet as a conversion/export stage over a completed recording directory. Preserve the metadata/tags/manifest sidecars, mixed media files, and CSV fallbacks. Do not silently force every CSV through Parquet.
- Preserve `Full` as the default. `Compact` is an explicit precision trade-off, albeit with the timestamp/time/location fields protected by the app's documented option behavior.

## Evidence locations

All paths below refer to the reconstructed 1.72 pseudo-source extracted from `assets/index.android.bundle`, unless otherwise stated.

| Evidence | Location |
|---|---|
| New format entry and `proOnly: true` | `1.72-pseudo.js:1067505–1067514` |
| Format description/settings help | `1.72-pseudo.js:1057057–1057058`, `1057332–1057339` |
| Default precision/compression getters | `1.72-pseudo.js:573706–573746` |
| Balanced/Smallest → levels 3/9; Full/Compact → false/true | `1.72-pseudo.js:1057240–1057255` |
| Queue and `.dir.tmp` / 1.5× disk guard | `1.72-pseudo.js:1061297–1061345`, `1061773–1061778` |
| Native bridge call with Parquet options | `1.72-pseudo.js:1061786–1061797` |
| Returned `keptAsCsv` list and JS alert | `1.72-pseudo.js:1061551–1061597`, `1061014–1061026` |
| Parquet branch, `.parquet.zip` format constant, folder-size and tags handling | `1.72-pseudo.js:1061786–1061797`, `1062016–1062084`, `1062175–1062180`, `575829–575830` |
| Native JNI symbols | `libsensorlogger-parquet.so` dynamic symbol table; `nativeExport` at `0x12054`, Zstd methods at `0x121d8` and `0x1244c` |
| Native CSV conversion / directory walker | ARM64 `.text` disassembly: converter at `0x10450`; directory walker at `0x11770`; file-path replacement helper at `0x11bf8`; file-preservation helper at `0x11cd8`; kept-as-CSV append helper at `0x11f28` |
| Dispatcher delta | 1.71 and 1.72 both contain `ikb.smali`; method return descriptor changes from `String` to `Object`; 1.72 adds the `parquet` sparse-switch case and calls `ParquetExporter.a(...):WritableMap`. Focused native class comparison: 26 selected, 22 identical, 4 changed, 0 missing, 1 ParquetExporter addition. See [legacy-export-smali-diff.md](original-apk-1.72/legacy-export-smali-diff.md). |
| Legacy XLSX delta | 1.71 uses descending lexical order; 1.72 sorts `Result` names first, `Metadata` second, then `localeCompare` ascending. See [EXPORT_1.71_VS_1.72_LEGACY_ROUTE_DIFF.md](EXPORT_1.71_VS_1.72_LEGACY_ROUTE_DIFF.md). |
| 1.71 lacks Parquet bundle symbols | `1.71-pseudo.js` search: no `PARQUET_FORMAT`, `getParquetOptionsFromState`, `parquetCompact`, or `keptAsCsv` |

## Limitations

This is static APK analysis, not a runtime export test against a real recording. The 1.72 Hermes bundle is bytecode version 99; the available parser reports an unsupported regex opcode while reading some bytecode metadata, but the decompiler and disassembler did produce the focused pseudo-source used here. JADX ran out of heap while decompiling at about 55%, so this report does not rely on decompiled Java source. The Java bridge behavior is recovered from decoded DEX/Smali; the C-level CSV conversion is reconstructed from JNI symbols, strings and ARM64 disassembly. No file-size or speed benchmark was run; “significantly smaller and faster” is the app's own 1.72 release-note claim, not an independently measured result in this analysis.
