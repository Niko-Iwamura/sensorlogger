# Sensor Logger 1.71 / 1.72 — implementation contracts

**Reference builds:** Android 1.71 and 1.72, package `com.kelvin.sensorapp`  
**Purpose:** Turn the recovered original behavior into implementation-ready contracts for the local v3.1 rebuild.  
**Evidence:** HBC99 reconstructed pseudo-source, 1.71 DEX/Smali, 1.72 DEX/Smali, and the 1.72 ARM64 native library disassembly.  
**Inspection branch:** `inspect-original-apks`

This document is intentionally prescriptive. It separates behavior that should be reproduced from original defects that should be corrected while preserving the external data contract.

## 1. Version comparison — what actually changed

The 1.72 release did not replace the ordinary recording pipeline. Comparing the base APKs shows the same application permissions and the same ordinary recording paths for sensor dispatch, checkpointing, recovery, annotations, Bluetooth, Network, Wi-Fi and the catalogue. The principal export difference is an additional Parquet branch.

The obfuscated export dispatcher class `ikb` exists in both releases. Its dispatch method changes its return type from `String` in 1.71 to `Object` in 1.72 so it can return a React Native map for Parquet. The 1.72 dispatcher adds the `format == "parquet"` case and calls the new `com.reactlibrary.ParquetExporter`. Existing ZIP, JSON, Combined CSV, KML, XLSX and SQLite paths remain.

1.72 adds `libsensorlogger-parquet.so` to the ARM64 split. The 1.71 split instead contains `libreactnativezstd.so`. The 1.72 library exports Parquet export plus Zstandard compress/decompress JNI methods; Zstandard support has been moved into the new library, not removed. The 1.71/1.72 manifest-permission diff is empty.

**Implementation consequence:** implement the 1.71 local recording contracts as the baseline, then add Parquet as a distinct export transformation in the common export pipeline. Do not redesign live recording around Parquet.

## 2. Persistent device identity and Metadata.csv v3

### Device ID

The original uses Expo Modules Core's native UUIDv4 generator exposed as `globalThis.expo.uuidv4()`. If the native generator is unavailable, the helper throws an explicit error. The generated ID is stored in application state and that state is persisted in AsyncStorage under `STATE_KEY`. `getUniqueDeviceId` returns the persisted `uniqueId`.

**Contract for the rebuild:** generate one UUIDv4 on first initialization, persist it in app-private durable state, and reuse it for every recording. Do not substitute Android ID and do not generate a new ID per recording.

Evidence: original pseudo-source `210292–210318` (native uuidv4 helper), persisted state accessor and AsyncStorage path around `569337` / `1460811–1462142`, `getUniqueDeviceId` at `570763–570768`, and recording-start use at `1441252–1441266`.

### Metadata.csv

The header is exactly:

```csv
version,device name,recording epoch time,recording time,recording timezone,platform,appVersion,device id,sensors,sampleRateMs,standardisation,platform version
```

The version-3 row is assembled in this order:

1. Literal version `3`.
2. Device model/name, with every comma replaced by a hyphen.
3. Recording start Date's epoch milliseconds.
4. UTC folder/segment timestamp string in `yyyy-MM-dd_HH-mm-ss` form.
5. `Intl.DateTimeFormat().resolvedOptions().timeZone`.
6. Literal platform `android`.
7. Native application version.
8. Persistent Expo UUIDv4.
9. Active recording descriptor names, in descriptor order, joined with `|`.
10. Their `sampleFrequencyMs` values in the same order, joined with `|`.
11. Standardisation setting.
12. Android `Platform.Version`.

The same writer is used when metadata is rewritten. rewriteMetadata reuses deviceId, enabledSensors and standardisation from the initial write, while recomputing the start Date epoch value, timezone from Intl.DateTimeFormat().resolvedOptions().timeZone, and the current model/app/platform fields. The row is interpolated as a plain comma-delimited line, not RFC4180-quoted; the device name is normalized before interpolation. The file write has no final newline. Both writeMetadata and rewriteMetadata call fs.writeFile without awaiting or returning its Promise; the helper returns undefined after scheduling the write, so write failures are not propagated through the helper's return value.

Evidence: `writeMetadata` / `rewriteMetadata` at `931755–931839` and `931842–931920`; the UTC folder timestamp builder at `930849–930895`; metadata object reconstruction at `1070423–1070470`.

**Rebuild decision:** preserve the field order and value provenance above, but use a proper CSV writer if arbitrary metadata values are ever introduced. Keep the 12-column v3 schema byte-stable for current supported values.

## 3. Recording directories, segment files and recovery

### Directory layout

A recording has a stable recording-root directory based on its UTC start time: `yyyy-MM-dd_HH-mm-ss`. A checkpoint creates another segment directory beneath the active recording root. A segment title is:

`NNN - TITLE`

where NNN is the zero-padded three-digit segment index. TITLE uses the most recently resolved Smart Name candidate when present; otherwise it falls back to the date string derived from the segment's date. This is separate from the recording catalogue's display title and from the root directory identity.

The `segmentTitle` helper pads the index to three characters, then appends ` - ` and the candidate/fallback title (`1441714–1441748`). `splitRecording` assigns this title to the segment recording entry (`1441907–1442074`). The directory timestamp helper constructs UTC year/month/day/hour/minute/second fields (`930849–930895`).

### Checkpoint scheduling and rotation

There are two checkpoint modes:

- **Relative:** schedule the configured interval (1 / 3 / 12 / 24 hours) from the recording session's elapsed start.
- **Time of Day:** calculate the next local wall-clock multiple of the configured number of hours. After a split, calculate and schedule the next boundary again.

A checkpoint only proceeds while recording is active. The split path registers the outgoing segment, records its metadata/tags, closes the active per-sensor writers through `checkpointRecording`, creates a new segment directory and allows new per-sensor files to be written in it. This is a true writer rotation, not merely a metadata snapshot.

Evidence: `runRecordingStart` and checkpoint scheduling `1440555–1440712`; `checkpoint` `1441752` onward; `splitRecording` `1441907–1442156`; per-sensor writer close paths `932949–933023`; segment title `1441714–1441748`.

### Interrupted-recording recovery

Recovery enumerates unindexed recording directories, filters out null file-list entries, and requires at least one `.csv` file. It derives a date from the folder name and adds a minimal catalogue entry with path/date/empty tags, merging study metadata if present. Errors are isolated per directory.

This is catalogue discovery only. It does not repair malformed/truncated CSV rows, reconstruct missing samples, or stitch broken segments.

Evidence: `recoverMissingRecordings` around `1462225–1462615`; report details in [checkpoint/recovery/annotation/BLE analysis](CONTINUED_RECORDING_ANNOTATION_BLE_ANALYSIS.md).

## 4. Event-to-CSV recording contract

### Per-source files and schema

Each event source has its own CSV file. Its header is created on the first event for that source:

`time,seconds_elapsed,<Object.keys(event.values) in insertion order>`

The event's own measurement time is retained in nanoseconds. `seconds_elapsed` is calculated relative to the recording's start event time. The key order is taken from the first value object; later objects are serialized against that header. Null/undefined cells are represented as empty cells.

The recording callback may normalize event time by applying the recorder's configured nanosecond offset before further processing. Hardware sensor, polled device-state and peripheral events should retain a common epoch-based event-time contract; do not replace measurement time with the time at which a buffered row happens to be written.

### Buffering and persistence

Buffers and writer handles are per source, not global. The source buffer is a string containing serialized rows. After the first event for a source, the writer establishes its next flush threshold at that event timestamp plus 1,000,000,000 ns and flushes the initial header/row buffer immediately. Later it flushes only when a source event has a timestamp strictly greater than that threshold; the threshold is then advanced to the current event time plus 1,000,000,000 ns. The flush function copies the pending string, resets the buffer to empty, and writes the copied text to that source's UTF-8 write stream.

The per-source pending buffer limit is exactly 52,428,800 bytes (50 × 1024 × 1024). If adding the next row would reach or exceed that size, the app logs one `Buffer for <source> exceeded 50MB safety limit, dropping data` warning and sets a per-source drop flag. The current row and all subsequent rows for that source are then dropped for the rest of the recording session; ordinary flushes do not clear the flag. This is a cap on pending in-memory data, not a cap on the complete CSV file. Checkpointing closes the current source writers before rotating to the next segment. Segment files are UTF-8.

Evidence: recording-data callback at `1436080` onward; sensor/segment writer around `932803–933023`; `writePerSegmentFiles` `1441680–1441712`; source-line references are retained in [CONTINUED_RECORDING_TRACE.md](CONTINUED_RECORDING_TRACE.md).

**Compatibility decision:** the original simple serializer does not provide complete RFC4180 quoting semantics for arbitrary text. The rebuild should preserve the recorded columns and data semantics but use a quote-aware writer/parser. In particular, annotation and decoded Bluetooth values must not break later imports.

## 5. Sensor selection, rate and descriptor assembly

### Enabled state and aliases

Absent or null `sensorState[name].enabled` is treated as disabled. Sampling speed reads the stored source speed after applying these aliases:

- `bluetooth-*` → `Bluetooth`
- `Compass` → `Magnetometer`
- `Watch Compass` → `Watch Magnetometer`

The main Logger does not simply pass every catalogue row to the native recorder. At Start it builds the source catalogue, appends enabled Bluetooth peripherals, flattens groups, filters by `getSensorEnabled`, then creates descriptors with each source's effective `sampleFrequencyMs` from `getSensorSpeed`.

The main Logger always appends Annotation. It appends TotalAcceleration when Accelerometer is enabled, using the same sample period. With Additional Location Data enabled and Location selected, it appends LocationNetwork and LocationGps using Location's period. Additional Orientation Data can add GameOrientation and GeomagneticOrientation. Bluetooth peripherals create their own descriptors plus a separate event-driven BluetoothMetadata descriptor at `sampleFrequencyMs: 0`.

Evidence: `getSensorEnabled` `671711–671731`; `getSensorSpeed` `671733` onward; main descriptor creation in `runRecordingStart` `1438578` onward, including additional streams at `1439665–1439693`; Bluetooth stream details at `1439822–1440252`.

### Default sample periods

The fallback used when a source has no persisted period is:

| Source / family | Default |
|---|---:|
| Accelerometer, Gravity, Gyroscope, Orientation, Magnetometer, Compass | 10 ms |
| Heart Rate, Wrist Motion, Watch Location/Barometer/Magnetometer/Microphone | 10 ms |
| Barometer, Location, Light, Hinge, Activity | 0 ms (Max) |
| Battery, Battery Temp, Brightness | 1000 ms |
| Bluetooth and configured Bluetooth peripherals | 1000 ms |
| Network | 2000 ms |
| Wi-Fi | 40000 ms requested; the dispatcher raises requests below 31000 ms |
| Camera | 10000 ms |
| Microphone | `lossy` quality mode, not a period |

The persisted per-source speed takes precedence over this fallback table. Keep sensor sampling, the native event flush interval and the JavaScript event throttle as three separate mechanisms.

### UI sampling groups and validation

| Group | Minimum period | Maximum period | Quick periods (ms) | UI choices |
|---|---:|---:|---|---|
| Inertial/magnetic | 2 ms | 1,800,000 ms | 10, 50 | Max, 100 Hz, 20 Hz, Custom |
| Barometer | 50 ms | 1,800,000 ms | 1000, 10000 | Max, every 1 s, every 10 s, Custom |
| Location | 50 ms | 1,800,000 ms | 1000, 10000 | Max, every 1 s, every 10 s, Custom |
| Camera | 500 ms | 1,800,000 ms | 1000, 10000 | Max, every 1 s, every 10 s, Custom |
| Bluetooth | 100 ms | 10,000 ms | 200, 1000 | Max, 5 Hz, every 1 s, Custom |

Custom frequency input accepts the inclusive range implied by the group's period limits and converts using `periodMs = 1000 / frequencyHz`. Custom period input is accepted when it lies inclusively between the minimum and maximum. The microphone uses a quality selector rather than a frequency selector.

### Source-specific data contracts to retain

- Orientation: radians for pitch/roll/yaw plus quaternion `qx,qy,qz,qw`; the deprecated Android TYPE_ORIENTATION azimuth/pitch/roll in degrees is not equivalent.
- Barometer: pressure plus relative altitude in metres from recording start.
- Pedometer: steps relative to the beginning of the recording, not the device's cumulative boot counter.
- Battery: `chargingCurrent` is milliamps.
- Brightness: normalized fraction 0–1.
- TotalAcceleration: OS linear acceleration plus gravity, distinct from Sensor Zoo User Acceleration.
- Compass: magnetic-field vector bearing; it is not the tilt-compensated Sensor Zoo compass.

## 6. Annotations and Orientation Set Zero

### Annotation events

Press-in captures the UI event timestamp. Press-out captures the release timestamp and derives `millisecond_press_duration` from the difference. Preset buttons create an annotation event; the custom prompt receives the captured timestamp and duration. Empty custom text is valid and produces a timestamp-only bookmark. The event schema is:

```json
{"name":"annotation","time":<epoch nanoseconds>,"values":{"text":"...","millisecond_press_duration":<milliseconds>}}
```

The original removes commas from both preset and custom annotation text before recording. It is not performing CSV escaping at that stage.

Evidence: AnnotationButton press handlers `1444038–1444075`; preset event `1444214–1444232`; custom submit `1448720–1448744`; the UI resource explicitly describes empty text as a bookmark.

### Orientation Set Zero

Set Zero arms a one-shot flag. The first subsequent Orientation event becomes the baseline; the app writes `Orientation has been reset.` with zero duration and clears the pending flag. For subsequent samples, subtract the baseline yaw/pitch/roll and compute the relative quaternion as current quaternion multiplied by the conjugate of the baseline quaternion. It is recording-scoped: it does not recalibrate hardware, rewrite earlier rows or alter other sensors.

Evidence: `captureOrientationOffset` `1433159–1433176`; `applyOrientationOffset` `1433179–1433221`; pending action and next-event annotation `1436486–1436511`.

## 7. Smart Name, cached names and catalogue identity

### Smart Name

Smart Name defaults to enabled. Priority defaults to `default`:

- Default: `name → street → postalCode → district → city → subregion`.
- Prefer Street: `street → district → city → subregion`.
- Prefer City: `city → district → subregion`.

On a valid Location event (both coordinates present and non-NaN), the app first calls `findClosestLocation(latitude, longitude, cachedNames)` when Smart Name is enabled. It computes squared Euclidean degree distance, `(cached.latitude-latitude)^2 + (cached.longitude-longitude)^2`, and accepts the closest entry only when the squared distance is at most `1e-6` (approximately 0.001° per axis when the other axis is unchanged). If a cached match exists, its name is reused and reverse geocoding is skipped. Otherwise the app calls Expo reverse geocoding with that coordinate. It walks the chosen priority fields over the returned result objects, skipping null/missing values, excluded values, digit-only strings and empty strings, and retains the first usable candidate.

The candidate is used by the segment-title helper: `NNN - candidate`. If no candidate is available, the title falls back to the segment date string. It is not used as the UTC recording-root directory name. The location callback stores the resolved candidate in the segment-name closure; `splitRecording` passes that candidate into `segmentTitle` when it builds the segment catalogue entry.

Evidence: location callback and candidate lookup `1436080–1436216`; priority templates/settings `1184911–1185269`; `segmentTitle` `1441714–1441748`; `splitRecording` assigns the generated title `1441907–1442074`.

### Cache Names UI and automatic reuse

The Workflow settings screen exposes a single **Cache Names** switch, using `getCachedNamesEnabled` and `setCachedNamesEnabled`. The English subtitle says names assigned during the Integrated workflow are cached with their coordinates so future recordings within approximately 100 m default to that name. There is no separate cached-name list, picker, row selection or delete screen in the traced settings/navigation tree.

The behavior is automatic:
- Cache Names defaults off.
- In the Integrated workflow, the rename submit handler stores `{name, latitude, longitude}` when a location object is available and the feature is enabled.
- Later, Smart Name's Location-event handler checks the cached coordinate list before reverse geocoding. A matching entry supplies the candidate title automatically.
- The cache is bounded to 20 most-recent entries; an insertion at capacity retains the newest 19 and appends the new entry.

Evidence: localized setting strings at pseudo-source `565202`; Workflow setting row and switch at `1184417–1184438`; cache accessors `573054–573148`; Integrated rename submit `1448393–1448416`; Smart Name lookup `1436133–1436147`; `findClosestLocation` `1436741–1436800`.

### Cached names

Cached Names defaults to disabled. The getter returns an empty list while disabled. When enabled, stored entries have the shape `{name, latitude, longitude}`. Adding an entry preserves the newest 19 existing entries when the list is already at least 20, then appends the new entry. Rename submit saves a cache entry only when a location object is available, then calls `updateRecordingName` for the selected recording path.

Evidence: `getCachedNames` / `addCachedNamesValue` / `getCachedNamesEnabled` `573054–573148`; rename submit `1448393–1448416`.

### Catalogue identity and tag filtering

The recording catalogue is keyed by path. Rename updates the catalogue `title`; it does not rename the folder. Duplicate add by path is ignored; deletion and updates resolve by path. The Recordings screen tag filter requires every selected tag (AND semantics), not any selected tag. Bulk tag editing normalizes a partial selection to all selected recordings on the first tap.

Evidence: catalogue functions `570366–570588`; Recordings screen `1155426–1155713`; tag screen `1158811–1159515`.

### Recording duration and sort ordering

The Recordings UI stores/reads a numeric `recording.duration` field. The row component passes this value directly to the `humanize-duration` helper with `largest: 1` and `maxDecimalPoints: 1`; this helper's input is milliseconds. Duration sort comparators compare the raw number, so their order is equivalent whether normalized to milliseconds or another monotonic unit.

The six sort choices and source comparator behavior are:

| UI choice | Source comparison | Actual order |
|---|---|---|
| Newest | date(a1) − date(a0) | Newest first |
| Oldest | date(a0) − date(a1) | Oldest first |
| Longest Duration | a0.duration − a1.duration | **Shortest first** (label/comparator mismatch) |
| Shortest Duration | a1.duration − a0.duration | **Longest first** (label/comparator mismatch) |
| Name A–Z | title.localeCompare | A–Z |
| Name Z–A | reverse title.localeCompare | Z–A |

The action-sheet callback stores the selected index directly; there is no label-to-direction remapping. This inversion is established by static source at `1155714–1155895`. For the rebuild, use conventional semantics (Longest descending, Shortest ascending) unless strict bug-for-bug parity is explicitly required; do not preserve an inverted comparator accidentally. The original duration's producer for every imported/legacy catalogue entry is not fully isolated in this static pass, so persist a numeric duration in milliseconds for rebuild-created recordings and derive it from actual start/end times.

## 8. Ordinary Network, Wi-Fi and Bluetooth capture

These are ordinary data sources and must not be replaced with root-shell radio diagnostics.

### Network

Network is a NetInfo-backed snapshot, separate from the nearby Wi-Fi access-point scan. The recorded field order is:

`type,isConnected,isInternetReachable,isWifiEnabled,isConnectionExpensive,ssid,bssid,strength,ipAddress,frequency,cellularGeneration,carrier`

Missing/unavailable values remain null. Before collecting Network, the app configures NetInfo with `shouldFetchWiFiSSID: true`. The Android NetInfo module uses `ConnectivityManager.getActiveNetwork()` and `registerDefaultNetworkCallback`.

Default period: 2000 ms.

Evidence: `getNetworkUpdates` `1457579–1457695`; dispatcher setup `1457825–1457866`; native NetInfo Smali in `original-apk-1.71/native-network-smali-trace.txt`.

### Wi-Fi access-point scan

Wi-Fi is a separate native `RNWifiModule.reScanAndLoadWifiList()` call. Successful scan results are normalized into one recorded event per access point with fields:

`level,capabilities,frequency,BSSID,SSID`

The app deletes the native `timestamp` field before recording and normalizes SSID with `encodeSsid`. All AP records from one scan share the common event timestamp generated by the generic update wrapper. The Android converter maps hidden SSIDs to `(hidden SSID)`.

The native permission guard requires ACCESS_FINE_LOCATION and location services enabled. It calls `WifiManager.startScan()`; if true it registers the SCAN_RESULTS receiver and resolves converted `getScanResults()`. If false, the original resolves a human-readable string, while JavaScript expects an array and calls `.map()`. That is an original type-contract bug. The rebuild must return a typed empty/error result and must not let a scan refusal crash recording.

- Default requested period: 40000 ms.
- The generic dispatcher enforces a 31000 ms minimum.
- `loadWifiList()` reads cached scan results; it does not initiate a new scan.

Evidence: HBC Wi-Fi wrapper `1456887–1456937`, generic interval/array path `1457825–1458008`; RNWifi Smali methods `assertLocationPermissionGranted`, `reScanAndLoadWifiList`, broadcast receiver and converter in `native-network-smali-trace.txt`.

### Bluetooth peripherals

Bluetooth discovery and recording are related but separate. Preserve:
- scan durations 2 / 4 / 10 / 15 seconds (default 4 s);
- RSSI choices No Limit / strictly greater than -70 dBm / strictly greater than -60 dBm (default > -70);
- already configured peripherals remain selectable below the current RSSI threshold;
- Decode Values defaults on;
- custom Sensor-BLE JavaScript decoders;
- GATT Device Info lookup distinct from decoder-driven connection work.

For each enabled peripheral the recorder creates:
1. raw stream `bluetooth-<MAC>` (lowercase MAC without colons);
2. event-driven `BluetoothMetadata` descriptor with `sampleFrequencyMs: 0`;
3. optional decoded stream `bluetooth-data-<decoderName>-<MAC>`.

Metadata includes device identity/name/connectability/service UUIDs/manufacturer/model; repeated metadata is suppressed except when additional device information becomes available. Peripheral event timestamps must be aligned to the recorder's wall-clock event domain.

Evidence: peripheral selection `651492–651670`; descriptor creation `1439822–1440252`; metadata event mapping `1440050–1440118`.

## 9. Recording-time filters and Sensor Zoo

Keep each processing stage separate. The original does not have one generic global filter pass.

- **Location cloaking:** Precise leaves coordinates unchanged; 0.001° uses `round(v*1000)/1000`; 0.1° uses `round(v*10)/10`; Drop sets latitude/longitude null for applicable location streams.
- **System Compass:** derives magnetic bearing from the magnetic-field vector. It is not the tilt-compensated Sensor Zoo processor.
- **Bluetooth Decode Values:** parse decoded payload JSON and merge its fields into the event; malformed decoder output must not stop recording.
- **RSSI threshold:** filters discovery/selection, not every subsequent recorder row; already-configured peripherals are exempt from disappearing below the scan threshold.
- **Uncalibrated Values:** Calibrated Only / Both / Uncalibrated Only for accelerometer, gyroscope and magnetometer families.
- **Additional Location Data:** when enabled with Location, add LocationGps and LocationNetwork.
- **Standardise Units & Frames:** applies native conversions to supported external watch/headphone streams, including acceleration/gravity g→m/s² and pressure kPa→mbar. Do not apply those conversions blindly to phone-native sensors.
- **Sensor Zoo:** opt-in processors replace/derive the relevant streams; they are not export-time transforms. The detailed algorithms, defaults and remaining numeric edge checks are in [ORIGINAL_FILTER_ANALYSIS.md on the rebuild branch](https://github.com/Niko-Iwamura/sensorlogger/blob/rebuild-v3.1-parity/docs/ORIGINAL_FILTER_ANALYSIS.md).

## 10. Export contracts — 1.71

| Format | Original execution path | Contract |
|---|---|---|
| ZIP | RNZipArchive | Archive source files; uses folder or file-list ZIP operation depending on input. |
| JSON | Native Android bridge | Flat array; one object per data row, adds `sensor` filename; `serviceUUIDs` pipe-split array; `_decoded` JSON parsed/merged when possible. |
| Combined CSV | Native Android bridge | Time-grid aggregation, not concatenation. |
| KML | Native Android bridge | Reads filenames ending in exact case-sensitive `Location.csv`; emits KML 2.2 route placemarks. |
| XLSX | JS / SheetJS | Genuine XLSX, one worksheet per CSV, sorted reverse lexical filename order; total worksheet rows capped at 10,000 including header. |
| SQLite | JS / Expo SQLite | Dynamic per-stream tables plus `StudyMetadata` and `Tags`; excludes Metadata.csv, Tags.csv and manifest.csv; includes Annotation.csv. |

### Export filename pattern selection

The Export screen offers 18 fixed ordered token sequences. It is a preset picker with a selected-state checkmark, not a drag-to-reorder token editor. The default sequence is `RECORDING_NAME-DATETIME_UTC_FORMATTED`.

| Preset | Ordered sequence |
|---:|---|
| 1 | RECORDING_NAME, DATETIME_LOCAL_FORMATTED |
| 2 | RECORDING_NAME, DATETIME_UTC_FORMATTED |
| 3 | RECORDING_NAME, DATETIME_UTC_FORMATTED, DEVICE_ID |
| 4 | RECORDING_NAME, DATETIME_UTC_FORMATTED, PLATFORM |
| 5 | RECORDING_NAME, DATETIME_UTC_EPOCH |
| 6 | DATETIME_LOCAL_FORMATTED, RECORDING_NAME |
| 7 | DATETIME_UTC_FORMATTED, RECORDING_NAME |
| 8 | DATETIME_UTC_FORMATTED, RECORDING_NAME, DEVICE_ID |
| 9 | DATETIME_UTC_FORMATTED, RECORDING_NAME, PLATFORM |
| 10 | DATETIME_UTC_EPOCH, RECORDING_NAME |
| 11 | RECORDING_NAME |
| 12 | RECORDING_NAME, DEVICE_ID |
| 13 | DEVICE_ID, RECORDING_NAME |
| 14 | DATETIME_LOCAL_FORMATTED |
| 15 | DATETIME_UTC_FORMATTED |
| 16 | DATETIME_UTC_EPOCH |
| 17 | DATETIME_UTC_FORMATTED, AGGREGATION_OPTION |
| 18 | RECORDING_NAME, AGGREGATION_OPTION |

Preset 3 contains an internal ID/sequence inconsistency: its ID string says `...-DEVICE_ID-PLATFORM`, but its actual sequence array omits PLATFORM. The array controls path assembly; follow the sequence, not the ID.

Token construction:
- `RECORDING_NAME`: replace runs not matching `[a-zA-Z0-9-]` with underscore; omit if missing.
- `DEVICE_ID`: remove all hyphens from the persistent UUIDv4.
- `PLATFORM`: literal `android`.
- `DATETIME_UTC_EPOCH`: `Date.getTime()`, milliseconds since epoch.
- `AGGREGATION_OPTION`: `resamplingInterval-numericalGrouping-categoricalGrouping-upsampling`, with `-abs` appended when absolute-before-numeric-grouping is enabled.
- `DATETIME_LOCAL_FORMATTED`: evaluated at export time from local Date formatting, with path separators replaced by hyphens and date/time joined by an underscore.
- `DATETIME_UTC_FORMATTED`: evaluated at export time. Its exact locale-independent formatting is the remaining narrow raw-HBC cross-check; do not guess a format string.

The aggregation token is valid only for the Combined CSV (`.csv`) format. Selecting an aggregation preset with another format shows the incompatibility message and leaves the previous pattern selected. Date tokens are evaluated at export time, not recording time. The original applies a paid/subscription gate around pattern rows, but the local rebuild should expose the 18 presets without reproducing commercial restrictions. The separately described “Custom File Names” entitlement is not an arbitrary token editor in this preset screen.

Evidence: preset array `1065651–1065723`; `makePath` `1059249–1059408`; pattern and format state accessors `569238–569255`, `573431–573451`; aggregation token builder `1059249–1059323`; compatibility check in ExportScreen `1372139–1372303`.

### Shared export queue and staging

A single FIFO worker serializes export jobs. Each task:
1. checks free disk space against an estimated export size multiplied by 1.5;
2. writes to a temporary output ending in `.tmp`;
3. moves the completed temporary output to the final name;
4. removes temporary output on failure;
5. writes a separate `Tags.csv` into the source recording directory after export.

The Tags.csv sidecar contains one tag per line and excludes `studyName:*` and exact tags `To Upload`, `Uploaded`, `Story`, `Stream`, `Result`. Because it is written after export, a first export and repeated exports may see different source-folder contents. JSON/XLSX/Combined CSV/SQLite filters differ; preserve the format-specific source selection.

### Combined CSV

- Default interval 1 s; choices 0.01 / 0.1 / 1 / 10 / 60 / 600 s.
- Default numeric grouping avg; choices avg / median / min / max.
- Absolute-before-grouping default off.
- Default categorical grouping mode; choices mode / first / last.
- Upsampling default null; optional forwardFill.
- Time begins at zero and advances with BigDecimal.
- Bins are left-closed/right-open `[start,end)`; output labels the left edge.
- Numeric median uses sorted index `size/2` (upper middle for an even count).
- Mode ties keep the first encountered value.
- forwardFill carries the preceding grouped value to empty buckets.
- Input excludes Metadata.csv, Tags.csv and manifest.csv, includes Annotation.csv; first two source columns are omitted, and output begins with `seconds_elapsed`.

### Format-specific details

- JSON: ordinary values remain strings; serviceUUIDs are pipe-separated; _decoded has special JSON parsing/merge behavior. Metadata.csv is not excluded by the native JSON filter; manifest.csv is.
- SQLite: dynamic table names come from CSV filenames; header spaces become underscores; types inferred from first data value; malformed rows with the wrong number of columns are skipped.
- XLSX: original SheetJS uses one sheet per CSV; total 10,000 rows per sheet including header (normally up to 9,999 data rows); no truncation warning.
- KML: exact case-sensitive `Location.csv` suffix filter. LocationGps.csv and LocationNetwork.csv are not merged.
- Original native CSV parsers use literal commas and are not quote-aware. The rebuild should use a correct CSV parser while preserving the output schema and aggregation math.

Evidence: [CONTINUED_EXPORT_IMPLEMENTATION_ANALYSIS.md](CONTINUED_EXPORT_IMPLEMENTATION_ANALYSIS.md), [native-export-smali-trace.txt](original-apk-1.71/native-export-smali-trace.txt), and [CONTINUED_EXPORT_TRACE.md](CONTINUED_EXPORT_TRACE.md).

## 11. Parquet-in-ZIP export — 1.72

### Format, settings and JS path

The format is labelled **Parquet in Zip File**, is Pro-only, and has extension `.parquet.zip`. Defaults are Full precision and Balanced compression.

- Balanced → Zstandard level 3.
- Smallest → Zstandard level 9.
- Full → `parquetCompact=false`.
- Compact → `parquetCompact=true`, storing eligible numeric columns as float32.
- Compact preserves full precision for `time`, `seconds_elapsed`, `timestamp`, `latitude`, `longitude`.

The common export queue and `.dir.tmp` staging remain. JS calls the native Parquet dispatcher with the source directory, destination directory and options; after conversion, the existing RNZipArchive folder helper packages the Parquet staging directory into the final ZIP. The normal size check (estimated source folder size ×1.5), temporary output finalization and post-export Tags.csv behavior remain.

### Directory and file handling

The native directory walker:
- creates the output directory with mode 0755;
- recursively traverses directories;
- converts regular files whose extension is exact lowercase `.csv`;
- excludes `metadata.csv`, `tags.csv`, `manifest.csv` from conversion case-insensitively;
- changes converted filename suffix from `.csv` to `.parquet`;
- preserves other assets, including non-CSV files, by trying hard link, then symlink for absolute source paths, then a byte-copy fallback in 64 KiB chunks;
- returns source CSV filenames that could not be converted as `keptAsCsv`.

The resulting ZIP can therefore contain Parquet files, CSV sidecars/fallbacks and unchanged media/assets. It is not guaranteed to contain only Parquet.

### CSV parsing and schema

The native parser reads the first line as the header and splits on literal commas. It does not implement quote-aware CSV parsing. Each header field is assigned one of these types:

1. A fixed string-column whitelist is always stored as text. It covers the event `text` field, routeValue, SSID/BSSID, carrier, capabilities, device identity and BLE metadata fields, decoded/raw payload fields, Network flags and other non-numeric metadata fields.
2. Other columns are inferred from the first data row: strict signed 64-bit integer parse → int64; otherwise successful floating-point parse → double; otherwise text.
3. Under Compact, eligible double columns are written as float32, except the five protected fields listed above. Integer columns remain integers.

The fixed text whitelist is represented in the native library's rodata table and converter lookup. The full values are: `text`, `routeValue`, `ssid`, `bssid`, `carrier`, `SSID`, `BSSID`, `capabilities`, `id`, `name`, `localName`, `isConnectable`, `serviceUUIDs`, `manufacturer`, `model`, `serialNumber`, `firmwareRevision`, `hardwareRevision`, `softwareRevision`, `manufacturerData`, `serviceData`, `advertisement`, `_decoded`, `raw`, `macAddress`, `type`, `isConnected`, `isInternetReachable`, `isWifiEnabled`, `isConnectionExpensive`, `ipAddress`, `cellularGeneration`, `batteryState`, `lowPowerMode`, `health`, `activity`, `utc_time`.

For each data row:
- cells beyond the header width make that file fail conversion and remain CSV;
- missing trailing cells are represented as nulls rather than causing the row to be rejected;
- numeric parse failure for a column inferred as integer causes per-file conversion failure and CSV fallback;
- CSV quotes are not interpreted, so quoted commas can shift fields and trigger wrong-width/type behavior.

Conversion writes in batches of 65,536 rows. The native code uses `getline`, literal-comma `strchr` splitting, per-column typed buffers and a Parquet writer. A zero-byte file is kept as CSV. A header-only CSV follows the empty-input path and is written as an empty Parquet table in the static control flow; validate this once with a produced archive before claiming binary parity.

### Bridge result and failure behavior

The new dispatcher returns `Object` rather than the old 1.71 `String`, because Parquet returns a map:

`{ path: outputDirectory, keptAsCsv: string[] }`

The native method's nullable string has inverted success semantics:
- native return null = successful conversion; Java converts the optional newline-separated kept-file buffer into `keptAsCsv` and returns the map;
- native return non-null string = conversion failure; Java deletes the output directory, logs the message and returns null;
- failure to delete a pre-existing output directory also logs and returns null;
- failure to load the native library throws IOException; the React Native module rejects with `E_EXPORT_FAILED`.

The JS caller expects the map. A native null result is dereferenced and caught by the outer export routine, which performs temporary-directory cleanup and displays the generic export-failure alert. The original loses the native error detail at the JS boundary. The rebuild should preserve the user-visible failed-export state but propagate a typed error and diagnostic cause.

Evidence: 1.72 `ikb.smali` Parquet case, `ParquetExporter.smali`, `ReactNativeBackgroundSensorsModule.smali`, `libsensorlogger-parquet.so` dynamic symbols and ARM64 disassembly. Workflow comparison artifact: Run 19.

## 12. Original defects to correct, not reproduce

| Original behavior | Rebuild behavior |
|---|---|
| Native JSON/Combined CSV/SQLite and Parquet CSV parsers split literal commas; quotes are not respected. | Use RFC4180-compatible parsing/writing and preserve original field order/schema. |
| Wi-Fi native module resolves a string when startScan returns false, but JS wrapper calls `.map()`. | Return a typed scan status/empty result; never allow rate-limit/permission failure to crash recording. |
| Parquet native error string is converted to null, then lost at JS bridge and reduced to a generic alert. | Propagate structured error, preserve partial-failure diagnostics, clean temp output. |
| Parquet header/first-row inference means later values can conflict with the inferred column type. | Use deterministic schema policy; either preserve file-level fallback behavior or record a structured conversion warning. |
| Original annotation removes commas rather than CSV-escaping them. | Decide compatibility policy explicitly; at minimum keep valid CSV output. |
| Original XLSX silently caps a worksheet at 10,000 total rows including header. | Do not silently truncate; emit a clear export limit or support full data. |

## 13. Runtime fixtures required before declaring device-level parity

Static code now establishes the implementation rules above. Only these behaviors need physical-device/output-fixture confirmation:

1. Recording interruption at each writer/segment transition; compare CSV tail validity and exact checkpoint file ordering.
2. Verify Wi-Fi scan success, permission denial, location-services-off, rate-limit and Android-version behavior on real devices.
3. Open actual Parquet-in-ZIP output with an independent Parquet reader; verify schema, null handling, row counts, metadata and media preservation.
4. Verify header-only Parquet behavior and type inference with empty, all-null, mixed numeric/text and malformed CSV fixtures.
5. Compare Combined CSV bins at exact boundaries, even-count median, mode ties, missing sources and forward-fill gaps.
6. Verify real-device Bluetooth permissions/GATT behavior, configured-device RSSI exception, decoder failures and timestamp alignment.

These are validation tasks, not unresolved design alternatives. The source-derived contracts are sufficient to implement the corresponding features without guessing.


## 14. Android Activity Recognition and display Brightness

### Activity Recognition

Activity is a software/Google Play services adapter, not a SensorManager sensor. The native MotionActivityTracker module requests ActivityRecognition updates at a fixed 3000 ms interval using a package-scoped PendingIntent. On Android API 29+, it checks ACTIVITY_RECOGNITION; below API 29 the native permission check returns granted. The module registers a dynamic receiver on create, unregisters on destroy, and re-registers on foreground entry if needed.

The live receiver extracts ActivityRecognitionResult, selects only the first probable activity and emits onMotionStateChange with:

- state: lower-case ActivityType name;
- transitionType: TransitionType.ENTER ordinal (always 0 in the recovered implementation);
- confidence: HIGH at >=80, MEDIUM at 60–79, LOW below 60;
- timestamp: ActivityRecognitionResult timestamp in milliseconds.

The JS wrapper maps state/confidence, but the persisted CSV callback drops confidence and transitionType and replaces the native timestamp with Date.now()*1e6. The CSV row is name=activity, values.activity=<mapped state>, with callback-time wall-clock epoch-like nanoseconds. Do not persist the native timestamp unless intentionally changing parity.

Activity type codes: 0 AUTOMOTIVE, 1 CYCLING, 2 WALKING, 3 STATIONARY, 4 UNKNOWN, 5 TILTING, 7 WALKING, 8 RUNNING, other UNKNOWN.

Compatibility decision: preserve the first-probable-activity selection, 3-second request interval, event field names, timestamp unit and confidence buckets. The always-ENTER transition is original behaviour, not a genuine enter/exit classification. Preserve it only if strict compatibility is desired; any corrected transition semantics must be an explicit rebuild deviation.

The separate MotionActivityUpdatesReceiver writes compact {ts,type,conf} records to MotionEventStore, but it is manifest-declared without an intent-filter, while the module's PendingIntent is implicit and package-scoped. No direct readAllAndClear caller exists in either DEX. This spool is not proven to participate in the live recorder and must not be used as the primary Activity source without runtime confirmation.

Evidence: [ACTIVITY_RECOGNITION_NATIVE_PIPELINE_1.71_1.72.md](ACTIVITY_RECOGNITION_NATIVE_PIPELINE_1.71_1.72.md).

### Display Brightness

Brightness is also a software adapter, not TYPE_LIGHT. The app polls ExpoBrightness.getBrightnessAsync() at the configured 1000 ms default and records the result under the brightness property. It does not use getSystemBrightnessAsync() for the capture source.

getBrightnessAsync() reads the current Activity window's LayoutParams.screenBrightness. If that field is the system-default sentinel (-1), it falls back to normalized system brightness. System normalization is:

- Automatic mode: (screen_auto_brightness_adj + 1) / 2.
- Manual mode: (screen_brightness - 1) / 254.

Window-level setBrightnessAsync changes only the current Activity window. restoreSystemBrightnessAsync resets the window field to -1.0; isUsingSystemBrightnessAsync tests that state. Global setSystemBrightnessAsync requires Settings.System.canWrite, switches to manual mode and writes round(1 + 254 * value). System brightness mode exposed values map 1→Android automatic (1) and 2→Android manual (0).

The native module also exposes WRITE_SETTINGS permission helpers and system-level getters/setters, but reading the capture value does not require WRITE_SETTINGS. Do not request special write access merely to record Brightness.

Evidence: [EXPO_BRIGHTNESS_NATIVE_ADAPTER_1.71_1.72.md](EXPO_BRIGHTNESS_NATIVE_ADAPTER_1.71_1.72.md).

### Version comparison

The normalized DEX instruction streams and referenced symbols for the Activity Recognition and ExpoBrightness module paths match between 1.71 and 1.72. No behaviour delta was found in these adapters. Runtime/device validation remains required.


## 15. NetInfo transport classification and refresh timing

The native NetInfo provider maps Android NetworkCapabilities transports to an internal code, then fm0.c(int) converts that code into the public type string:

- 1 bluetooth
- 2 cellular
- 3 ethernet
- 4 none
- 5 unknown
- 6 wifi
- 7 wimax
- 8 vpn

The active lp5.e path maps TRANSPORT_BLUETOOTH(2)→1, CELLULAR(0)→2, ETHERNET(3)→3, WIFI(1)→6 and VPN(4)→8. No active network yields none (4); an active network with no recognized transport yields unknown (5). The provider checks transports in Bluetooth, cellular, Ethernet, Wi-Fi, VPN order, so the first recognized transport wins if multiple flags are present. Wimax is present in the mapper but is not assigned by the inspected NetworkCapabilities path.

The provider's lp5.d(delayMs) posts a shared jp2 dispatch-key-25 Runnable on a Handler bound to the main Looper. The Runnable refreshes through lp5.e(). NetInfoModule initialization schedules delay 0; NetworkCallback.onAvailable and onLinkPropertiesChanged schedule 250 ms; capability changes and loss/unavailable paths refresh immediately.

Evidence and exact DEX offsets: see the NetInfo subsection in [NATIVE_CAPTURE_ADAPTERS_AND_MEDIA_1.71_1.72.md](NATIVE_CAPTURE_ADAPTERS_AND_MEDIA_1.71_1.72.md). The normalized methods match between 1.71 and 1.72.


## 16. Records deletion and recursive local cleanup

The Records details delete action checks backup state and warns when backup is enabled and the selected record is missing or not marked backedUp. On confirmation, it derives a base path from the recordings root and recording.path, then schedules safeUnlink for the known export variants (.json, .zip, .csv, .xlsx, .kml, .sqlite; plus .parquet.zip in 1.72) and for the base recording path itself.

safeUnlink checks fs.exists(path) before calling fs.unlink(path). The extension loop and outer forEach do not await those asynchronous operations; removeRecordings is dispatched without waiting for filesystem completion.

The Android ReactNativeBlobUtil.unlink implementation delegates to l37.a(File), which recursively descends directories and deletes children before the parent. This removes nested recording content, including CSV streams, Metadata.csv, Audio/, Camera/ and recording-local sidecars. The separate derived export variants are also attempted; unrelated exports and remote/backup copies are not targeted.

Original failure semantics:
- listFiles()==null throws and reaches the native error callback;
- File.delete()==false only logs and does not propagate failure;
- child deletion results are not aggregated;
- asynchronous safeUnlink promises are not awaited;
- catalogue entries may disappear before the directory and export variants finish deleting.

Rebuild recommendation: await all recursive deletions, propagate partial failures, constrain traversal to the recording root, reject symlink escapes, and remove catalogue entries only after successful filesystem completion. Preserve the backup warning independently. These are correctness improvements, not strict bug parity.

Evidence: [RECORDING_DELETION_AND_RECURSIVE_UNLINK_1.71_1.72.md](RECORDING_DELETION_AND_RECURSIVE_UNLINK_1.71_1.72.md).


## 17. Camera photo persistence boundary

The Camera settings store falls back to cameraType=Rear (mapped to back), flash=Off, imageQuality=Low, cameraMode=Images, cameraFps=30 and cameraDepth=false. Default lens preference is wide-angle-camera → ultra-wide-angle-camera → telephoto-camera; device selection uses the first available preferred lens.

Image-quality mapping is exact: Lowest=0.2, Low=0.4, Medium=0.8, High=0.9. CameraView passes jpegQuality = qualityFraction × 100, so the component receives 20, 40, 80 or 90. The preferred resolution map is Lowest=640×480, Low=1280×720, Medium=1920×1080, High="max". getFormatFilters selects photoResolution for Images, videoResolution for Video/Snapshot, and adds the requested FPS filter. The format hook then selects a supported device format; actual supported FPS and resolution are device-dependent.

CameraView selects a device from cameraType/depth/lensOrder and a format from quality/mode/fps filters. It sets photo=true for Images, video=true for Video or Snapshot, audio only when the Microphone source is enabled and microphone permission is granted, clamps FPS to the selected format's min/max, sets HDR off, and enables depth only when supported and requested. Exposure is mapped into the selected format's min/max range.

Evidence (Hermes pseudo-source, same semantics in both):
- quality/resolution map and getFormatFilters: 1.71 lines 1224230–1224250; 1.72 lines 1226141–1226170;
- quality-to-JPEG fraction: 1.71 line 1452892; 1.72 line 1454868;
- default lens preference array: 1.71 line 575529; 1.72 line 575823.

The Camera callback receives a temporary photo URI. When the remote send-photo branch is selected, it reads the temporary file as base64 for HTTP Push, MQTT or Stream. Those are remote publishing features and are excluded from this rebuild.

The local branch either moves the temporary photo to the current recording's Camera/<timestamp>.jpg path or unlinks the temporary file. The separate unlink Boolean is strongly consistent with the app's Skip Writing setting, whose UI text explicitly says that data is not written to disk and is streamed only to the server. Direct closure-slot provenance remains unproven and needs an original-app fixture. Video files move to Camera/<timestamp>.mp4; their timestamp uses firstFrameTimestampMs when present, otherwise the recording start time plus any recording offset.

For the requested local-only scope, omit sendPhotos/HTTP/MQTT/Stream publishing and Skip Writing. Persist locally captured photos and videos under the recording's Camera directory by default. Validate photo naming, dimensions, file format, segment placement, camera lifecycle and cleanup on-device.

Evidence: NATIVE_CAPTURE_ADAPTERS_AND_MEDIA_1.71_1.72.md, CameraView/photo flow around HBC lines 1447925–1448540.

## 18. Sidecar createFile semantics

The JS writePerSegmentFiles helper maps each {name, content} descriptor to:

    fs.createFile(
        currentRecordingDirectory + "/" + name,
        content,
        "utf8"
    )

and awaits Promise.all. A single rejection rejects the aggregate, but already-started sibling writes may still complete; no rollback is performed.

On Android, ReactNativeBlobUtil.createFile dispatches ss0 Runnable mode 5 to its thread pool. Both branches first call File.createNewFile(), but their collision handling differs:
- ordinary string-data path (the app's sidecar caller): if createNewFile() returns false, rejects with EEXIST; otherwise opens FileOutputStream(file), converts and writes the UTF-8 string, then resolves without an explicit close/flush/fsync in that branch;
- file-URI copy path: branches before checking the createNewFile() Boolean; if the source exists, it copies in 10 KiB chunks and closes both streams. If the destination already existed, the false return is ignored and FileOutputStream opens it for overwrite/truncation; missing source rejects ENOENT;
- ordinary paths require their parent directory to exist.

The app's sidecar caller passes ordinary UTF-8 string data, so its path is create-only and rejects an existing sidecar with EEXIST. The URI-copy overload has different collision semantics. The string-data path has a static descriptor-lifetime concern; runtime impact remains unvalidated.

Rebuild contract: create the parent directory explicitly, fail or reconcile on existing destinations rather than silently overwrite, write UTF-8 bytes, and always close the stream. If durability beyond normal close is required, use an explicit sync policy and document that as a deliberate improvement.

Evidence: RECORDING_FILE_WRITER_PERSISTENCE_1.71_1.72.md, section 5 (DEX offsets: ReactNativeBlobUtil.createFile 0x5fa28c; ss0.run 0x25f260; x37.d 0x4c2184; x37.e 0x4c20ec; identical 1.71/1.72).


## 19. Local export pipeline and format contracts

The seven local export routes are not one serializer. Preserve their separate input filters, output models and error/result behaviour. The complete matrix, source anchors and runtime fixtures are in [EXPORT_FORMAT_MATRIX_1.71_1.72.md](EXPORT_FORMAT_MATRIX_1.71_1.72.md).

| Format | Engine | Parity contract |
|---|---|---|
| ZIP | RNZipArchive | Folder source calls zipFolder; explicit file list calls zipFiles. Exact archive ordering/compression/hidden-file inclusion remains fixture-only. |
| JSON | Native ikb/jkb | Flat array of row objects, source filename in sensor field, ordinary cell values strings, serviceUUIDs split on pipe, _decoded restored/merged; excludes manifest.csv, not Metadata.csv; literal-comma parsing. |
| SQLite | Expo SQLite JS | StudyMetadata and Tags tables plus dynamic per-CSV tables; excludes Metadata.csv, Tags.csv and manifest.csv; includes Annotation.csv; first-value type inference; mismatched row widths skipped. |
| XLSX | SheetJS JS | Real OOXML workbook; one worksheet per selected CSV, reverse lexical order; silently caps each sheet at 10,000 rows; Metadata.csv can be selected. |
| Combined CSV | Native ikb/cm1 | BigDecimal time grid; excludes Metadata.csv, Tags.csv and manifest.csv; left-closed/right-open bins; seconds_elapsed left-edge output; absolute-before-grouping; numerical and categorical aggregation kept distinct; forwardFill optional. |
| KML | Native ikb | Case-sensitive Location.csv suffix only; do not merge LocationGps.csv or LocationNetwork.csv. |
| Parquet-in-ZIP | 1.72 only: native ParquetExporter + common ZIP layer | Each eligible CSV can become its own Parquet file; metadata/tags/manifest sidecars remain CSV; non-CSV assets preserved; conversion failures can retain individual CSVs and report keptAsCsv. Full/Balanced defaults; Zstandard levels 3/9; Compact float32 only for eligible values, with temporal/geospatial columns protected. |

### Shared export execution

- The export queue is sequential: processQueue runs one task at a time even when UI code schedules multiple recording exports.
- The common path performs a 1.5× free-space preflight estimate, writes to temporary output (.tmp; Parquet stages .dir.tmp), then moves the result to its final destination. This estimate is not a storage reservation.
- Native exportRecording handles JSON, Combined CSV and KML; XLSX and SQLite are JS implementations; ZIP is RNZipArchive; Parquet uses the native library and then the ZIP layer.
- writeTagsCsv writes Tags.csv into the source recording directory after export processing. It filters studyName:* tags and the exact tags To Upload, Uploaded, Story, Stream and Result. Repeated exports can therefore see different source-folder contents.
- CSV parsing in several original exporters uses literal commas rather than quoted-field parsing. Rebuild should use a proper CSV parser; preserve the external field/type contracts, not the original parser corruption.

### Version delta

1.71 has ZIP, JSON, Combined CSV, KML, XLSX and SQLite. 1.72 adds Parquet-in-ZIP and Parquet settings/UI; it does not replace live CSV recording or the existing export routes. The ikb dispatcher return descriptor changes String→Object in 1.72 for the map result from Parquet. Zstandard JNI functionality moves into libsensorlogger-parquet.so alongside the exporter.

### Rebuild decision

Implement each exporter as a transformation over a completed recording directory and an explicit ExportRequest. Keep file-selection, sidecar/media policy and output destination independent of serialization. Model results as typed success/failure plus warnings/fallback files; do not reproduce the original null-on-native-error behaviour. Use proper CSV parsing/writing and do not silently truncate XLSX at 10,000 rows.

Evidence: [EXPORT_FORMAT_MATRIX_1.71_1.72.md](EXPORT_FORMAT_MATRIX_1.71_1.72.md), [CONTINUED_EXPORT_IMPLEMENTATION_ANALYSIS.md](CONTINUED_EXPORT_IMPLEMENTATION_ANALYSIS.md), [EXPORT_UPDATE_ANALYSIS_1.72.md](EXPORT_UPDATE_ANALYSIS_1.72.md), and [NETWORK_WIFI_PARQUET_PARITY_1.71_1.72.md](NETWORK_WIFI_PARQUET_PARITY_1.71_1.72.md).


## 20. Sensor Zoo filter and configuration contract

Sensor Zoo is part of the local recording transformation chain. Its complete category/filter parameter catalogue, input-source requirements, enablers, route processing, settings UI and version comparison are documented in [SENSOR_ZOO_FILTER_CATALOGUE_AND_CONFIGURATION_1.71_1.72.md](SENSOR_ZOO_FILTER_CATALOGUE_AND_CONFIGURATION_1.71_1.72.md).

The four standard categories are:

- Orientation (AHRS): system output or Complementary, Madgwick, Mahony, EKF and VQF custom orientation fusion. Custom results can replace Gravity, Orientation and Accelerometer (User Acceleration).
- Step Counter: system pedometer, Adaptive Threshold or Windowed Peak Detection. Custom result replaces Pedometer.
- Compass: Basic Bearing or Tilt-Compensated Compass. Result replaces Compass magneticBearing.
- Location: System Default or Linear Referencing. Route-derived distance, marker and cross-track offset are appended to Location.

The processor pipeline order is transformData → cloakData → standardiseData → configured category processors → output mappings/transforms → recorder callback. Cloaking is therefore upstream of Sensor Zoo and affects the location values that Linear Referencing receives.

The active mode and its parameter values are stored per category. When a filter mode is selected, the app constructs a fresh category state containing the selected mode and fills each parameter stateKey with that filter's defaultValue. If customized values would be discarded, it prompts Discard Changes?; Cancel leaves the old mode and values, Discard applies the new mode and default parameters.

Filter requirements are enforced in both directions:
- Selecting a filter with unmet requirements offers Enable Requirements and can automatically enable sensors, set sampling speeds, enable standardisation, request uncalibrated recording or set coordinate cloaking to Precise.
- Changing another setting that would invalidate an active filter triggers a Sensor Zoo warning. Continue resets affected categories to System mode before applying the proposed setting; Nevermind cancels the proposed change.

Important requirement nuance: the checks labelled “Inertial Sensor Sampling Rate at 100 Hz” and “Accelerometer Sampling Rate at 100 Hz” both check the Accelerometer speed equals 10 ms. Do not infer separate gyro/magnetometer speed checks from the display labels.

The optional zooSystemBackup setting defaults false. When enabled, recording setup adds a local System<source> capture descriptor for each replacement output where the matching original sensor descriptor is enabled, using the original descriptor's sampleFrequencyMs. It preserves OS values alongside custom fusion output; it is local and is not part of remote publishing.

Rebuild contract:
- Keep filter definitions (inputs, output mapping, transformResult, parameter defaults/ranges, requirements and enablers) as data, and implement processors as deterministic core components.
- Keep requirement validation in the settings/use-case layer so changes to sensor configuration cannot silently leave an invalid filter active.
- Preserve the original parameter-reset confirmation UX.
- Make the system-output backup option explicit and keep generated system streams separate from replacement outputs.
- Preserve the distinction between outputs.replaces and outputs.appends.
- Keep location route serialization/validation independent of UI drawing; validate geometry before activation and keep max-point limits explicit.

Evidence: [SENSOR_ZOO_FILTER_CATALOGUE_AND_CONFIGURATION_1.71_1.72.md](SENSOR_ZOO_FILTER_CATALOGUE_AND_CONFIGURATION_1.71_1.72.md), [EVENT_INGESTION_TRANSFORM_SENSOR_ZOO_1.72.md](EVENT_INGESTION_TRANSFORM_SENSOR_ZOO_1.72.md).
