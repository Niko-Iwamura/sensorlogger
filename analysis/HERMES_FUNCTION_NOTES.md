# Hermes HBC99 function notes — Sensor Logger 1.71

This file records the function-level observations recovered during the APK pass. The main narrative and evidence confidence levels are in `../ORIGINAL_APK_FINDINGS.md`.

## Main recording path versus name collisions

The bundle contains several similarly named functions. These are not interchangeable:

- `getRecordingSamplingOptions` near function index **425583** is a Sentry/replay-related hook. The recovered body configures replay sampling (including mouse-move suppression); it is not the sensor-specific sample-rate store.
- `getHandleRecordingEmit` near **425645** is associated with that replay/event capture path, not the native sensor event stream.
- `startRecording` near **530945** is the JavaScript adapter to the native sensor recorder.
- `startRecording` / `stopRecording` near **941106 / 941487** belong to camera recording. Do not use these as evidence for sensor recording semantics.
- `computeAcquisitionMode` near **656593** is a BLE manufacturer-data decoder, not the primary sensor acquisition scheduler. The decoded bit flags include device-specific capabilities such as accelerometer, gyroscope, magnetometer, temperature, humidity, pressure, light, infrared, range and microphone indicators.

## Native sensor bridge — around 530945

The recovered adapter shows this sequence:

1. It defaults the native event flush/batch interval to `20 ms` when no override is supplied.
2. It creates a listener on the native `data` event stream.
3. It builds/passes a list of sensor descriptors to native `startRecording`.
4. Each descriptor includes a sensor `name` and that sensor's `sampleFrequencyMs`.
5. It returns a subscription-like object. Its removal path invokes native stop behavior and then removes the listener after a short delay.

This is strong evidence for passing per-sensor periods to the native acquisition layer. The 20 ms flush interval is a batching/event-delivery setting and must not be interpreted as every sensor's period.

The bridge contains a conditional path that adds a magnetometer descriptor using another sensor's `sampleFrequencyMs`. The pseudo-source around the selection tests has unresolved generated registers/closure context. The exact condition and which selected sensor drives this addition remain unconfirmed; do not encode a guessed rule.

Other bridge methods:
- `saveFiles` around **531051** delegates to native `open(path1, path2)`; this is not evidence that the app invokes Android's external share sheet.
- `getSensors` around **531060** delegates native sensor enumeration.
- `exportRecording` around **531093** delegates to the native export implementation. That native implementation still needs a separate trace for exact save-picker, file-format and URI behavior.
- The native battery-temperature method returns the raw reading divided by ten, except a sentinel reading of `-990`, which is treated as unavailable.

## Local state/store functions

### Sensor configuration
- `getAllSensorSpeeds` **570135**
- `getSensorUnits` **570175**
- `setSensorEnabled` **570197**
- `setSensorSpeed` **570285**

Enablement and configured speed are separate state mutations. The per-sensor speed setter updates speed for the addressed sensor key(s).

### Recording catalogue
- `updateRecording` **570366**
- `updateRecordingName` **570441**
- `addRecording` **570523**
- `removeRecordings` **570563**
- `getRecording` **570588**

`addRecording` avoids a duplicate path. `getRecording` defaults missing `tags` to an empty array. Update paths modify local metadata such as name/tags and may set a `metadataSynced` flag. That flag is sync bookkeeping and can be omitted from a strictly local-only rebuild.

### Recording and device settings
- `getRecordOnBoot` **571234**
- `setRecordOnBoot` **571253**
- `setStandardise` **571794**
- `getSensorSectionOrder` **572717**
- `setSensorSectionOrder` **572736**
- `getCachedNames` **573054**
- `addCachedNamesValue` **573083**
- `getCachedNamesEnabled` **573120**
- `setCachedNamesEnabled` **573139**

Cached-name storage was observed to retain at most 20 values. UI resources state that commas in names are replaced by dashes and comma-separated lists in CSV exports are represented with pipes as delimiters.

### Processing/export settings
- `setFileFormat` **573431**
- `setFileName` **573442**
- `getResampling` **573452** — default `1s`
- `getNumericDownsampling` **573471** — default `avg`
- `getNumericDownsamplingAbs` **573490** — default `no`
- `getCategoricalDownsampling` **573509** — default `mode`
- `getUpsampling` **573528** — default `null`

The getters are separate, so these settings should not be collapsed into one generic aggregation preference. Exact enum lists and edge cases are not fully recovered.

## Metadata and segmented output

- `writeMetadata` **931755** creates `Metadata.csv` in the current recording directory and writes schema version 3 plus device, time, timezone, platform, app version, device identifier, sensor names, sampling periods, standardisation and platform-version fields. Full field names are in the root findings document.
- `checkpointRecording` **932803** iterates enabled sensors and their buffered data and constructs per-sensor CSV paths.
- `stopRecording` **933229** is in the recording-engine path; do not confuse it with the camera stop function.
- `writePerSegmentFiles` **1441680** iterates `{name, content}` records and creates local UTF-8 files within the current recording directory.
- `checkpoint` **1441752** checks recording state and calls a closure-provided checkpoint function. The closure target still needs to be followed to fully specify checkpoint ordering.
- `recoverMissingRecordings` **1462225** is a promising local recovery path, but its complete behavior and recovery conditions were not traced during this pass.

A segment-title helper pads segment indices to three digits and appends a date-derived title. The complete segment naming contract and recovery guarantees remain open.

## Location cloaking and standardisation

The recovered `cloakData` transform has two visible branches:
- `Drop`: sets `latitude` and `longitude` to `null` for names in a configured sensor-name set.
- Numeric cloaking: for finite coordinates, returns `Math.round(coordinate * factor) / factor`.

The exact closure-slot-to-factor mapping was not resolved, even though the UI resources expose Precise / 0.001° / 0.1° / Drop.

The function named `standardiseData` near **1437011** returns an identity transform in the specific hook where it was recovered. This is not proof that app-wide unit/frame standardisation is a no-op; the setting exists in state and is written to metadata, so other conversion paths may apply it.

## Other recovered anchors

- `writeMetadata` **931755**
- `checkpointRecording` **932803**
- `stopRecording` **933229**
- `standardiseData` **1437011**
- `writePerSegmentFiles` **1441680**
- `checkpoint` **1441752**
- `recoverMissingRecordings` **1462225**

The function indices are approximate, bundle-specific offsets in the decompiler's output. Always inspect the emitted instruction body and call sites before implementing behavior.


## Continued trace — checkpoint, recovery, annotation and BLE

The later source pass resolves several earlier open questions. See `CONTINUED_RECORDING_ANNOTATION_BLE_ANALYSIS.md` for line-by-line detail and `CONTINUED_RECORDING_TRACE.md` for generated source windows.

- `runRecordingStart` at 1438578 reads checkpoint settings. Relative mode uses an interval of hours × 3,600,000 ms; Time of Day computes the next local wall-clock multiple-of-hours boundary and reschedules after firing (1440555–1440712).
- `checkpoint` at 1441752 only splits while recording. `splitRecording` at 1441907 registers the segment, creates a new directory and calls `checkpointRecording`; that function closes current per-sensor writers. `writePerSegmentFiles` creates the segment's UTF-8 files.
- `recoverMissingRecordings` at 1462225 discovers unindexed directories containing at least one CSV and rebuilds minimal catalogue entries. It does not repair/truncate/validate CSV contents or stitch segments. `reportInterruptedRecordings` at 1462804 logs last-exit reasons.
- Annotation press duration is measured from press-in/out timestamp differences. Both presets and custom entries record `text` and `millisecond_press_duration`; empty text bookmarks the timestamp. Original text handling removes commas before recordNewData. See 1444038–1444232 and 1448720–1448744.
- Orientation Set Zero captures the next Orientation event as baseline, logs `Orientation has been reset.`, subtracts Euler angles and applies inverse-baseline quaternion multiplication to subsequent readings. See 1433159–1433221, 1433958–1433993 and 1436486–1436511.
- Bluetooth recording comprises raw per-device streams, event-driven `BluetoothMetadata`, and optional decoder-specific streams. Peripheral timestamps are aligned to wall time; variable-format decoder output is JSON in `_decoded`. Configured peripherals survive the RSSI discovery threshold. GATT Device Info lookup is distinct from decoder connections. See 651483–651853, 652361–652385 and 1439822–1440252.

Static code trace does not establish real crash durability, exact native FS flush ordering, all BLE device behavior or timezone/DST correctness. Those remain fixture/device validation tasks.


## Continued trace — actual export implementations

See `CONTINUED_EXPORT_IMPLEMENTATION_ANALYSIS.md` for line-by-line export routing and behavior, and `original-apk-1.71/native-export-smali-trace.txt` for native DEX excerpts.

- The export dispatcher routes ZIP through RNZipArchive, JSON/Combined CSV/KML through the native Android export bridge, and XLSX/SQLite through JS helpers (prepareExport 1059597–1060366).
- Export writes to a .tmp destination, checks estimated required space ×1.5, then moves the successful temporary file to the final name (1059908–1059915, 1060117–1060128, 1060210–1060224). A separate Tags.csv is written afterward; it is not Annotation.csv (684485–684667).
- JSON is a flat array of row objects with a sensor filename property; serviceUUIDs is pipe-split to an array and _decoded JSON is unpacked as top-level fields. The DEX writer uses simple comma splitting (jkb.smali 2010–2452).
- SQLite creates StudyMetadata and Tags plus a table per stream CSV; it excludes Metadata.csv, Tags.csv and manifest.csv from the stream-table import. It uses first-row type inference and skips field-count-mismatched rows (sqlite helper 1061651–1062732).
- XLSX is a real SheetJS workbook with one sheet per CSV, sorted in reverse filename order, but it silently stops appending after 10,000 rows per sheet (xlsx helper 1062732–1063165).
- Combined CSV is native DEX aggregation: excludes Metadata.csv, Tags.csv and manifest.csv; includes Annotation.csv; builds a flattened seconds_elapsed header; uses BigDecimal left-closed/right-open bins; supports numeric min/max/avg/median and categorical first/mode/last; even-count median chooses the upper middle; mode ties resolve by first encountered; absolute applies before grouping; forwardFill carries previous values (ikb.smali 1058–1895; cm1.smali 627–2452).
- KML accepts filenames ending in exact case-sensitive Location.csv; optional LocationGps.csv and LocationNetwork.csv are not included (bm1.smali 10–56). The output is KML 2.2 Route Placemarks (ikb.smali 447–970).

Static reverse engineering does not establish exact output fixtures, all malformed CSV behavior, ZIP archive ordering or failure atomicity on every storage provider. Those remain validation items.
