# Sensor Logger 1.71 → 3.1 — active parity TODO

**Reference:** Sensor Logger 1.71 (com.kelvin.sensorapp)  
**Rebuild:** Sensor Logger 3.1 (com.zcode.sensorlogger)

## Active scope

Only these areas are active:

1. Recording folders, files, timestamps, annotations, catalogue, sorting, tags and naming.
2. Export formats, aggregation, export filename patterns, local save and reopen.
3. Per-sensor settings, sampling rates and supported sensor sources.
4. Recording-time filters and Sensor Zoo processing.
5. Ordinary Network.csv, WiFi.csv and Bluetooth beacon capture.

The root-interface su channels are optional diagnostics, not substitutes for the original Network/WiFi/Bluetooth sources.

## Evidence references

- [ORIGINAL_RECORDING_EXPORT_NETWORK_ANALYSIS.md](ORIGINAL_RECORDING_EXPORT_NETWORK_ANALYSIS.md) — scoped overview of the original recording format, Network/WiFi capture, naming and exports.
- [ORIGINAL_FILTER_ANALYSIS.md](ORIGINAL_FILTER_ANALYSIS.md) — the thirteen processing/filter groups and Sensor Zoo algorithms.
- [ORIGINAL_APK_FINDINGS.md](../ORIGINAL_APK_FINDINGS.md) — earlier recording/metadata observations.
- Original APK archive: inspect-original-apks branch, latest archive Архив (2).7z.

Evidence levels: [H] explicit fields/options/formulas; [M] reconstructed control flow; [L] name or UI hint only. Failed empty Hermes/xref output is not evidence.

## P0 — Recording integrity and file format

- [x] New recordings use app-private files/<UTC YYYY-MM-DD_HH-mm-ss>/ folders.
- [x] New recordings write version-3 Metadata.csv with the twelve original fields and no final newline.
- [x] Annotation.csv is created on every recording and the manual annotation action writes to it.
- [x] Recording-level tags are kept separately in .sensorlogger-local.json, deduplicated and editable.
- [x] The Recordings screen filters by local recording tags.
- [x] Writer I/O errors are retained; the service stops and attempts to mark an incomplete recording.
- [ ] Verify Metadata.csv bytes and values against original 1.71 fixtures, including sensor ordering, sampleRateMs, timezone, appVersion and device-id provenance.
  - Checked against a 1.72 export (2027-01-01): field names/order and sensor ordering (Annotation, then companions) match. Still differing: device id is blank and standardisation defaults to false (original phone had it on). Location default rate 0 matches the original (rechecked; about 1 fix per second).
- [ ] Complete Annotation.csv parity: measure press duration from press-in/out timestamps; support empty-text bookmark events; preserve the automatic `Orientation has been reset.` annotation with zero duration. Original removes commas from annotation text before recording; make and test an explicit compatibility decision, then CSV-escape fields correctly.
- [ ] Add checkpoint segments: 1 / 3 / 12 / 24 hour presets; Relative uses elapsed interval from recording start, while Time of Day schedules the next local wall-clock multiple-of-hours boundary; retain midnight/on-hour schedules and NNN - <date or name> segment directories. Checkpoints close current per-sensor writers and rotate to a new segment.
- [x] Trace static incomplete-recording discovery: recoverMissingRecordings indexes unlisted directories with at least one `.csv`, reconstructs a date from the folder name and restores a minimal catalogue entry; per-directory errors are isolated. This is catalogue recovery, not CSV repair or segment stitching.
- [ ] Validate actual interrupted-process durability and recovered CSV tails using kill-during-recording fixtures; do not assume indexed files are complete.
- [ ] Verify monotonic timestamp conversion and cross-source alignment using original recordings.
- [ ] Verify per-segment file creation, ordering and complete manifest/count/size accounting.

## P1 — Catalogue and naming

- [x] Six Recordings sort choices exist: Newest, Oldest, Longest, Shortest, Name A-Z, Name Z-A.
- [x] Manual rename is stored outside Metadata.csv and does not change the UTC directory.
- [x] Tags are editable, duplicate tags are ignored, and tag filtering exists.
- [ ] Confirm Longest/Shortest duration behavior and recover durations for imported/original recordings.
- [ ] Implement Smart Name (enabled by default): derive a display name from Location when enabled.
- [ ] Implement Smart Name priority exactly: Default [name, street, postalCode, district, city, subregion], Prefer Street [street, district, city, subregion], Prefer City [city, district, subregion]. Native reverse-geocoding resolution still requires device/fixture validation.
- [ ] Implement Cached Names toggle (default off) and 20-entry reusable-name history; entries are {name, latitude, longitude} when location is available and oldest entries are discarded when full.
- [ ] Preserve comma normalization and all naming state independently of the UTC folder and version-3 Metadata.csv.

## P1 — Sensor settings and acquisition

- [ ] Replace the global-only sampling UX with the original sensor-group selectors:
  - Inertial/magnetic: min 2 ms, max 1,800,000 ms; quick choices 10 / 50 ms (100 / 20 Hz).
  - Barometer and Location: min 50 ms, max 1,800,000 ms; quick choices 1,000 / 10,000 ms.
  - Camera: min 500 ms, max 1,800,000 ms; quick choices 1,000 / 10,000 ms.
  - Bluetooth: min 100 ms, max 10,000 ms; quick choices 200 / 1,000 ms.
  - Each selector must provide Max, Custom, and period/frequency labels; Custom Frequency validates against 1,000/maxPeriod through 1,000/minPeriod and converts to 1,000/Hz ms. Custom Period validates the group's inclusive ms bounds.
- [ ] Persist each source's enabled state and effective sampleFrequencyMs independently.
- [x] Trace main Logger descriptor assembly. toggleRecording builds active descriptors from getDATA plus enabled Bluetooth peripherals, filters through getSensorEnabled, and supplies sampleFrequencyMs via getSensorSpeed. getSensorSpeed reads stored sensorState speed first, then its fallback table; the separate map at 1478376 belongs to SandboxScreen and is not Logger's recording default. Keep the two paths separate.
- [ ] Keep native event flush interval (20 ms foreground / 100 ms background) distinct from sensor sampling periods and the 0.95 JS event throttle.
- [x] System Compass uses magnetic-field vector bearing; Compass can share the Magnetometer event source.
- [ ] Implement uncalibrated selection: Calibrated Only / Both / Uncalibrated Only for accelerometer, gyroscope and magnetometer; preserve fallback warnings.
- [ ] Implement Additional Location Data (off by default): the main Logger appends LocationGps and LocationNetwork when Location is enabled and this setting is on; both inherit Location's configured rate.
- [ ] Implement the native TotalAcceleration companion. The main Logger auto-adds its descriptor whenever Accelerometer is enabled and copies Accelerometer's sampling period; the stream is linear acceleration + gravity and is distinct from Sensor Zoo User Acceleration.
- [x] (column order and angle formulas checked against an original 1.72 export with standardisation on) Correct Orientation source/format: original pitch/roll/yaw are radians and quaternion qx/qy/qz/qw are recorded; current TYPE_ORIENTATION azimuth/pitch/roll in degrees is not equivalent.
- [x] (unit-tested; test phone has no barometer; baseline and column order unconfirmed against fixtures) Add Barometer relativeAltitude in metres from recording start; the current stream writes pressure only. Confirm the original relative-altitude baseline against fixtures.
- [x] (step counting with real movement still to be checked) Normalize Pedometer to steps since recording start; current TYPE_STEP_COUNTER value is cumulative from device boot and needs a baseline.
- [x] Correct Battery chargingCurrent units: original is milliamps; current conversion from Android microamps divides by 1,000,000 (amperes) and should be /1,000 for mA.
- [ ] Expand applicable hardware source descriptors and availability checks without presenting unsupported hardware as available.
- [ ] Preserve sensor group/section order and per-sensor units when editing configuration.

## P1 — Ordinary network and Bluetooth capture

- [ ] **Network.csv:** implement the normal connectivity-state source through Android connectivity APIs, with exact field order: type,isConnected,isInternetReachable,isWifiEnabled,isConnectionExpensive,ssid,bssid,strength,ipAddress,frequency,cellularGeneration,carrier.
- [ ] Network default period is 2000 ms; perform an initial state fetch and monitor connectivity changes. Unknown/unavailable values must remain null/empty, not be synthesized.
- [ ] **WiFi.csv:** implement native WiFi scan results, exact field order: level,capabilities,frequency,BSSID,SSID. Modern Android startScan/getScanResults require fine-location permission and enabled location services; NEARBY_WIFI_DEVICES does not replace fine location for these APIs.
- [ ] WiFi default period is 40000 ms; handle the original ~31-second request floor, but also report Android scan throttling. On Android 9+ foreground apps get up to four scans/two minutes; background apps share one scan/30 minutes, so the original 40-second period is not a background guarantee.
- [ ] Implement Bluetooth peripheral discovery and per-peripheral recording; Bluetooth default period 1000 ms. Record separate `bluetooth-<MAC>` raw, `BluetoothMetadata` event-driven (`sampleFrequencyMs: 0`) and optional `bluetooth-data-<decoder>-<MAC>` streams; align peripheral event timestamps to the recorder wall clock.
- [ ] Implement Bluetooth scan duration (2 / 4 / 10 / 15 seconds), RSSI threshold (No Limit / > -70 / > -60 dBm), Decode Values and custom Sensor-BLE decoders. Preserve configured peripherals even when current RSSI is below the scan-selection threshold. Keep GATT Device Info lookup distinct from decoder-start connections. Do not set neverForLocation casually: Android warns it can filter some BLE beacons.
- [ ] Add manifest/runtime permissions missing from the rebuild: ACCESS_NETWORK_STATE, ACCESS_WIFI_STATE, CHANGE_WIFI_STATE, Bluetooth scan/connect and legacy Bluetooth declarations; handle fine-location/location-services requirements for WiFi scans, Android 13+ nearby-WiFi permission as applicable, and target-SDK version gates. Ordinary sources must not require root.
- [ ] Keep CellularRadio.csv / WifiRadio.csv / BluetoothRadio.csv / Thermal.csv root-shell diagnostics separate from ordinary Network.csv / WiFi.csv / Bluetooth beacon streams.
- [ ] Validate output rows and timing against original 1.71 Network/WiFi/Bluetooth fixtures, including unavailable permissions and disabled radios, configured peripherals below RSSI threshold, raw/metadata/decoded stream names, and peripheral timestamp alignment.

## P1 — Recording-time filters and Sensor Zoo

- [x] Location Cloaking: Precise, To 0.001°, To 0.1°, Drop; JavaScript rounding semantics are covered by JVM tests.
- [x] System Compass transform: magnetic-vector bearing, no tilt compensation.
- [ ] Bluetooth Decode Values: expand decoded payload fields when supported; parse failures must not stop recording.
- [ ] RSSI threshold filtering: strict greater-than threshold when selecting discovered peripherals; already configured peripherals remain selectable below threshold. Do not blanket-drop their recorder rows.
- [ ] Implement Standardise Units & Frames for supported external watch/headphone sources only; do not apply those conversions blindly to phone-native sensors.
- [ ] Implement Orientation Set Zero: arm one-shot offset, capture the next Orientation sample, append zero-duration reset annotation, subtract Euler baseline and multiply by the conjugate baseline quaternion. Validate quaternion order and angle wrap.
- [ ] Implement Sensor Zoo Orientation AHRS (Complementary, Madgwick, Mahony, EKF, VQF) with driver selection, output replacement semantics, parameter validation and numerical fixtures.
- [ ] Implement Sensor Zoo Step Counter (Adaptive and Windowed Peak), replacing Pedometer output.
- [ ] Implement Sensor Zoo Tilt-Compensated Compass, separate from system magnetic bearing.
- [ ] Implement Sensor Zoo Linear Referencing/RoutePositionFilter, appending alongTrack/crossTrack/routeValue.
- [ ] Implement sample-throttle coverage for location, polled and peripheral streams; keep it distinct from hardware sampling and native flush.
- [ ] Verify every transform against original source fixtures, including NaN/zero vectors, missing sensors and permission loss.

## P1 — Export, aggregation and local save

- [x] ZIP export copies source recording files unchanged and excludes rebuild-private catalogue sidecar/manifest.
- [x] JSON, SQLite, XLSX and KML builders exist in ExportUtils; original paths traced: JSON flat row array with sensor filename and serviceUUIDs/_decoded conversions; SQLite stream tables plus StudyMetadata/Tags; SheetJS one-sheet-per-CSV XLSX (original silently caps at 10,000 total worksheet rows including the header); native KML only consumes names ending in exact case-sensitive Location.csv.
- [ ] Add Combined CSV (.csv) export; this is the only format that resamples/aggregates. Keep numeric vs categorical handling separate; numeric min/max/avg/median and categorical first/mode/last; null or forwardFill when no samples occur in a bucket.
- [ ] Replace the current SpreadsheetML XML .xls helper with a genuine .xlsx workbook export; original uses SheetJS, one worksheet per CSV, sorted in reverse lexical filename order. Original silently caps each sheet at 10,000 total worksheet rows including the header (up to 9,999 data rows in the normal case); rebuild should not silently truncate.
- [ ] Combined CSV interval: 0.01 s / 0.1 s / 1 s / 10 s / 1 min / 10 min; default 1 s; use BigDecimal stepping from zero and left-closed/right-open bins labelled by left edge.
- [ ] Numeric aggregator: avg / median / min / max; default avg. Original even-count median chooses the upper middle value (sorted[size / 2]), not the mean of the two middle values.
- [ ] Absolute-before-numeric-downsampling: no by default; when enabled, Math.abs applies to each numeric sample before grouping.
- [ ] Non-numeric aggregator: mode / first / last; default mode; ties in mode select the first encountered value.
- [ ] Upsampling: null / forward fill; default null; forwardFill carries the preceding grouped value into a bucket with no source sample.
- [ ] Per source CSV, skip its first two columns (time and seconds_elapsed) for flattened data columns; output header is seconds_elapsed plus the flattened field list. Exclude Metadata.csv, Tags.csv and manifest.csv; include Annotation.csv.
- [ ] Compare Combined CSV output to original fixtures; native DEX aggregation is now traced (ikb/cm1). The parser splits literal commas, so use a quote-aware CSV parser in the rebuild and treat that as a correctness improvement.
- [ ] Expose all local formats in the Details export UI: ZIP, JSON, Combined CSV, XLSX, KML and SQLite.
- [ ] Implement export filename tokens: RECORDING_NAME, DATETIME_LOCAL_FORMATTED, DATETIME_UTC_FORMATTED, DEVICE_ID, PLATFORM, DATETIME_UTC_EPOCH, AGGREGATION_OPTION.
- [ ] Add the 18 original filename preset choices; show each preset's ordered token sequence and the selected-state checkmark. Default RECORDING_NAME-DATETIME_UTC_FORMATTED. The recovered screen is a preset picker, not a drag-to-reorder token editor. The original Custom File Names feature is separate and subscription-gated; trace its editor before deciding whether to reproduce it. Preserve the observed preset-3 ID/sequence mismatch by following the actual sequence, not its label.
- [ ] Allow AGGREGATION_OPTION only for Combined CSV; reset patterns containing it for non-aggregating formats.
- [ ] Compute local-time filename tokens at export time.
- [ ] Replace ACTION_SEND with local SAF document creation/save; keep the external share sheet out of the active local-only target.
- [ ] Keep KML input to canonical Location.csv for original parity; DEX FileFilter is case-sensitive endsWith("Location.csv"), so LocationGps.csv and LocationNetwork.csv are not included.
- [ ] SQLite parity: per-stream tables plus StudyMetadata(title, description, asked, optional, value) and Tags(tag); original excludes Metadata.csv, Tags.csv and manifest.csv from dynamic tables, but includes Annotation.csv. Decide explicitly whether to add a Metadata table as a documented improvement.
- [ ] JSON/SQLite/XLSX/Combined CSV use comma splitting in the original; use quote-aware parsing in rebuild and test commas/quotes in annotation and decoded text.
- [ ] Preserve export staging and scheduling: one shared FIFO queue with a single worker awaits each export task before starting the next; write to .tmp, preflight estimated free space ×1.5, move only completed output into final name, clean temporary output on failure. Tags.csv is written back into the source recording directory after export and filters studyName:* plus To Upload/Uploaded/Story/Stream/Result; test first export versus repeat exports because per-format source filters differ.
- [ ] Validate exports by reopening them; test large recordings, segment folders, duplicate names, caching and Clear Export Cache.

## P0 — Tests and release gates

- [ ] Add fixture tests for recording folder paths, Metadata.csv exact bytes, all CSV headers/order, timestamps, segment rotation and Annotation.csv press duration/bookmark/reset event semantics.
- [ ] Add deterministic tests for per-sensor defaults, custom Hz/ms validation, throttle timing, compass, cloaking and stream selection.
- [ ] Add fixtures for Network.csv, WiFi.csv and Bluetooth output, permission denial and Android scan throttling, including raw peripheral, metadata and custom-decoder streams.
- [ ] Add export fixtures for ZIP/JSON/Combined CSV/XLSX/KML/SQLite, filename patterns, aggregation bins and local SAF save; include duplicate headers/sheet names, 10k+ rows, quoted commas, missing Location.csv, and multi-segment folders.
- [ ] Test imported original recordings and rebuild-created recordings in the same catalogue.
- [ ] Verify Excel output is a valid .xlsx workbook, not SpreadsheetML XML renamed as .xls.
- [ ] Run clean JVM tests and Android assemble; verify on a physical Android device with WiFi, cellular and Bluetooth, plus permission-denied and radio-disabled states.
- [ ] Publish APK and test reports from GitHub Actions.

## Original 1.72 export checks (2027-01-01, SM-G991B, standardisation on)

- [x] Orientation columns qz,qy,qx,qw,roll,pitch,yaw.
- [x] Accelerometer also records TotalAcceleration.csv and AccelerometerUncalibrated.csv; all three z,y,x.
- [x] Orientation reset button writes "Orientation has been reset." (duration 0). Math follows the static source trace (q times conj(baseline), angles subtracted, baseline from the next sample); not compared with a rotated-device export.
- [x] Annotation press duration; Annotation.csv is 0 bytes when nothing was annotated.
- [x] Gravity, Gyroscope and Magnetometer are z,y,x; the last two also record Uncalibrated files.
- [x] Location.csv has the original's eleven value columns in order.
- [ ] The original can include a pre-start location fix; not checked in the rebuild.

## Parked / out of active scope

- Removed by owner decision (2026-12-31): Studies and Stories tabs, Watch/Wear OS sensors, and the About Upgrades, Support and Info sections.
- Rule Engine conditions/actions and Rules.csv automation.
- MQTT/HTTP streaming, cloud sync, studies/stories, Meshtastic and other network relays.
- External sharing/collaboration, QR/deep links and account/subscription restrictions.
- Camera, microphone and audio indicator features.
- UI-tree-only parity and long translated help text.

These may remain documented for reference, but they should not displace the active recording/export/sensor/network work above.


## Additional static-source analysis

See [ORIGINAL_CHECKPOINT_RECOVERY_ANNOTATION_BLE_ANALYSIS.md](ORIGINAL_CHECKPOINT_RECOVERY_ANNOTATION_BLE_ANALYSIS.md) for exact source anchors and caveats covering:
- elapsed versus local wall-clock checkpoint scheduling;
- writer close/segment rotation and catalogue-only recovery;
- annotation press duration, bookmark events and comma normalization;
- Orientation Set Zero's Euler/quaternion transform and automatic annotation;
- Bluetooth raw/metadata/decoded streams, discovery RSSI exception, and timestamp alignment.


## Additional export implementation evidence

See [ORIGINAL_EXPORT_IMPLEMENTATION_ANALYSIS.md](ORIGINAL_EXPORT_IMPLEMENTATION_ANALYSIS.md) and the original DEX excerpts in [native-export-smali-trace.txt](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/original-apk-1.71/native-export-smali-trace.txt). Confirmed details include:
- JSON flat row-array mapping and BLE special fields;
- SQLite dynamic tables, StudyMetadata/Tags and Metadata.csv exclusion;
- SheetJS XLSX with 10,000-total-worksheet-row per-sheet original cap (header included);
- native Combined CSV binning, grouping and upsampling behavior;
- KML's case-sensitive Location.csv-only filter;
- staged temporary export and separate Tags.csv generation.
