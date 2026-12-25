# Network/Wi-Fi and Parquet parity findings (Sensor Logger 1.71 vs 1.72)

Date: 2026-12-15  
Reference branch: `inspect-original-apks`  
Evidence: Hermes HBC pseudo-source, Android Smali extracted from both APKs, and the 1.72 native Parquet library. Selected Smali is retained in [Actions run 51321212670](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/51321212670), artifact `sensorlogger-1.72-export-analysis` (ID `17658805313`). The `analysis/smali-1.71-selected/` and `analysis/smali-1.72-selected/` paths below are paths inside that artifact ZIP, not checked-in directories.

## Executive summary

1. The Wi-Fi scan-rejection type mismatch is confirmed. Android's `RNWifiModule.reScanAndLoadWifiList` resolves the Promise with an explanatory **String** when `WifiManager.startScan()` returns false. Hermes `getWiFiUpdates` only special-cases booleans; every other value is treated as an array and receives `.map()`. A String therefore throws.
2. The Wi-Fi receiver has no visible timeout. On accepted scans, it waits for `android.net.wifi.SCAN_RESULTS`, unregisters itself when that broadcast arrives, then reads the scan results. A missing broadcast leaves the Promise pending.
3. The Wi-Fi implementation is unchanged between 1.71 and 1.72 in the inspected Smali: the method bodies match; only the R8 source/map identifier differs in the file header.
4. 1.72 adds a native Parquet export route. Its settings map to compression levels 3 (Balanced) and 9 (Smallest), and a Full/Compact precision boolean. Defaults are Full and Balanced.
5. The Parquet Kotlin wrapper has a notable result distinction: successful conversion returns a map containing `path` and `keptAsCsv`; a native conversion error string is logged, the output directory is deleted, and the wrapper returns null. Native-library load failure throws an IOException and is rejected by the React Native Promise.

## Wi-Fi: exact native-to-JS failure path

### Android permission and location checks

Smali: `analysis/smali-1.71-selected/smali/com/reactlibrary/rnwifi/RNWifiModule.smali`, method `assertLocationPermissionGranted(Promise)`.

- Checks `android.permission.ACCESS_FINE_LOCATION`.
- Missing permission: rejects with code `locationPermissionMissing` and message `Location permission (ACCESS_FINE_LOCATION) is not granted`.
- If permission exists, reads secure setting `location_mode`.
- Location mode zero: rejects with code `locationServicesOff` and message `Location service is turned off`.

The same implementation is present in the 1.72 Smali.

### Rejected scan

Smali: `RNWifiModule.reScanAndLoadWifiList(Promise)`.

- Calls `WifiManager.startScan()`.
- If true, creates a receiver and registers it for `android.net.wifi.SCAN_RESULTS`.
- If false, logs `Wifi scan rejected` and resolves the Promise with this String:

```text
Starting Android 9, it's only allowed to scan 4 times per 2 minuts in a foreground app.
```

Hermes HBC: `getWiFiUpdates`, original source around 1456877–1456974.

- Checks `typeof result !== 'boolean'`.
- For a non-boolean result, calls `result.map(...)`.
- Each array entry has its `timestamp` deleted and `SSID` passed through `encodeSsid`.
- Boolean results end the generator without yielding an update.

Because the native rejected-scan result is a String, not a boolean, it enters the map branch and throws a TypeError. This is a confirmed defect, not merely a theoretical type risk.

### Accepted scan and receiver lifecycle

The synthetic receiver `nq8` is constructed with mode 2, the WifiManager, and the Promise. In its `onReceive` path it:

1. unregisters itself;
2. calls `WifiManager.getScanResults()`;
3. converts the result list to a React Native writable array;
4. resolves the Promise.

An exception while reading results rejects with code `exception` and the exception message.

There is no timeout or alternate completion path in this receiver branch. If the scan is accepted but the expected broadcast does not arrive, the Promise can remain pending. Whether Android can produce that condition in a given device/OS combination requires runtime testing.

### Version comparison

The extracted 1.71 and 1.72 `RNWifiModule.smali` files are identical apart from the generated R8 `.source` identifier. The same applies to the receiver implementation. Therefore 1.72 does not appear to fix the rejected-scan mismatch or add a timeout.

## 1.72 Parquet export: recovered wrapper contract

### UI settings and defaults

Hermes HBC:

- `getParquetPrecision`: default `Full`.
- `getParquetCompression`: default `Balanced`.
- `getParquetOptionsFromState` maps:
  - Balanced → compression level 3.
  - Smallest → compression level 9.
  - Full → `parquetCompact=false`.
  - Compact → `parquetCompact=true`.

The settings UI describes both compression modes as Zstandard. Compact precision stores eligible decimal sensor columns as 32-bit floats. The UI explicitly says time, `seconds_elapsed`, `timestamp`, latitude and longitude retain full precision.

### Java/Kotlin wrapper

Smali: `analysis/smali-1.72-selected/smali/com/reactlibrary/ParquetExporter.smali`.

Native entrypoint signature:

```text
nativeExport(inDir, outDir, compressionLevel, compact, keptOut)
(String, String, int, boolean, String[]) -> String
```

Wrapper behaviour:

- If the output path already exists, it attempts recursive deletion first. If deletion fails, it logs `Could not remove <path>` and returns null.
- It invokes the native exporter with the two settings and a one-element String array for fallback-file reporting.
- Native return null means conversion success. The wrapper returns a WritableMap:
  - `path`: output directory path.
  - `keptAsCsv`: newline-split contents of the native `keptOut[0]`, or an empty array.
- Native return non-null means an error string. The wrapper deletes the output directory, logs the string, and returns null.
- If the Parquet library failed to load, the wrapper throws an IOException beginning `Parquet library failed to load:`.

The React Native export bridge was widened in 1.72: the corresponding helper return descriptor changes from `String` in 1.71 to `Object` in 1.72. This is consistent with the new Parquet path returning a map rather than the previous string path.

### Native library evidence

1.72 ships `libsensorlogger-parquet.so` for ARM64. Its exported JNI entrypoint is `Java_com_reactlibrary_ParquetExporter_nativeExport`. Embedded strings identify a CSV-to-Parquet implementation (including the internal `carquet` source path), Zstandard compression, and failure cases for CSV reading, schema creation, column conversion, compression, metadata encoding and file writing.

### Remaining Parquet questions

- Confirm the JavaScript caller's handling of a resolved null result from the native error path. The native wrapper does not reject for a non-null native error string; it logs and resolves null.
- Validate the exact output schema and inferred types with fixture CSVs.
- Validate header-only CSV, zero-byte CSV, quoted commas, escaped quotes, malformed rows, extra fields, missing trailing fields, mixed-type columns, precision and Zstandard output.
- Confirm whether the fallback list contains paths or relative filenames and whether the UI alert displays them consistently.
- Test an existing output directory that cannot be deleted and a failed native-library load.

## Rebuild implications

- Keep the 1.71 Wi-Fi behaviour as a known bug, not as a desired compatibility requirement. Return a typed scan outcome (results / throttled / permission error / location services off / native error); never pass an explanatory String into array processing.
- Add a bounded timeout for scan completion and unregister receivers on timeout, cancellation and all terminal paths.
- Keep Network connectivity snapshots separate from nearby Wi-Fi AP scan results.
- Implement Parquet as a first-class export result with explicit success/error types. Do not copy the original wrapper's ambiguous null-on-native-error behaviour.
- Preserve the original Parquet settings defaults and numeric mappings if UI parity is required: Full, Balanced, levels 3 and 9.
- Keep Full precision for temporal and geospatial columns even in Compact mode.

## Evidence locations

- HBC: `CONTINUED_CATALOGUE_NETWORK_TRACE.md`, `getWiFiUpdates` and `getNetworkUpdates`.
- 1.71 Smali: `smali-1.71-selected/smali/com/reactlibrary/rnwifi/RNWifiModule.smali`, `smali-1.71-selected/smali/nq8.smali`.
- 1.72 Smali: corresponding `smali-1.72-selected` files and `com/reactlibrary/ParquetExporter.smali`.
- 1.72 bridge diff: `export-dispatcher-1.71-vs-1.72.diff`.
- Native library: `native-1.72/libsensorlogger-parquet.so`.


### JavaScript handling of Parquet fallback and failure

The 1.72 `prepareExport` HBC confirms that the successful result map is consumed directly:

- It reads `result.keptAsCsv` and iterates that array.
- It uses the result's `path` as the generated directory path when building the export file list.
- If the native wrapper resolves null after a conversion error, the subsequent `keptAsCsv` property access throws. The enclosing export catch captures the exception, displays the generic `failedToExport` alert, and calls `safeUnlink` on the temporary export path.

Thus the native wrapper's null-on-error is not silently treated as a successful export. It is still an awkward two-stage error path: native conversion errors become a resolved null, then a JS property-access exception becomes the user-facing export failure. By contrast, a library-load IOException rejects the Promise and enters the same outer failure handling through the rejected-Promise path.

The fallback alert is not a native warning: the JS caller collects the returned `keptAsCsv` entries and displays them in the localized `keptAsCsv` alert before proceeding with the rest of the export pipeline.
