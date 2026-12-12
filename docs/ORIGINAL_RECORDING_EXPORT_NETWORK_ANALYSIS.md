# Sensor Logger 1.71 — recording, export, settings and network analysis

Reference APK: Sensor Logger 1.71 (com.kelvin.sensorapp)
Rebuild: Sensor Logger 3.1 (com.zcode.sensorlogger)

**Active scope:** recordings and their catalogue, exports, sensor configuration, recording-time filters, naming, and ordinary Network/WiFi/Bluetooth capture.

**Parked:** Rule Engine, cloud/study services, external sharing, camera/audio capture, and unrelated UI-tree parity. These are not requirements for this pass.

Evidence is from the extracted HBC99 pseudo-source and the session notes in the original APK analysis archive. [H] means explicit fields, settings or arithmetic; [M] means control-flow reconstruction requiring a fixture; [L] means a name/UI lead only.

## 1. Recording files and lifecycle

### Folder and segment layout

The original stores a recording under app-private:

    files/<UTC YYYY-MM-DD_HH-mm-ss>/

The UTC folder timestamp is also the Metadata.csv recording-time value. Without checkpointing, the recording's files are directly in this folder. With checkpointing, numbered segment directories are created underneath it:

    001 - <date or custom name>/
    002 - <date or custom name>/

The segment writer creates files for each segment rather than appending to the previous segment. Checkpoint intervals are 1, 3, 12 and 24 hours; there is no 6-hour preset. Modes are Relative and Time of Day. Time-of-Day schedules include At Midnight, At Midnight and Noon, On the Hour, and Every N Hours Starting at Midnight.

`recoverMissingRecordings` is now traced: it discovers unindexed recording directories, requires at least one .csv file, parses the folder name into a date, and reconstructs a minimal catalogue entry. It does not repair CSV contents, partial rows, missing timestamps, or stitch segments. A companion interrupted-recording reporter logs last-exit reasons. See [ORIGINAL_CHECKPOINT_RECOVERY_ANNOTATION_BLE_ANALYSIS.md](ORIGINAL_CHECKPOINT_RECOVERY_ANNOTATION_BLE_ANALYSIS.md). Actual writer durability after process death still needs interrupted-recording fixtures.

### Per-sensor CSV structure

Every sensor CSV begins:

    time,seconds_elapsed,<sensor-specific fields...>

The first column is Unix epoch nanoseconds. The second is seconds since recording start, calculated from the source event timestamp. Source event timestamps should be preserved; do not replace them with the time when a delayed callback happens to be written.

The generic event writer derives columns from the first event for each source name, preserves the source's field order, and writes null/undefined fields as empty cells. The generic in-memory buffer has a 50 MB limit per source name; data beyond that cap is dropped with a warning. Several fast hardware streams use native fast paths instead of the generic JavaScript buffer.

### Other periodic data fields

The recovered recording fixtures show these exact data columns for common non-hardware sources:

| File | Fields | Notes |
|---|---|---|
| Light.csv | lux | Ambient illuminance. |
| Battery.csv | batteryLevel,batteryState,lowPowerMode,voltage,chargingCurrent,health | batteryLevel is a 0-1 fraction, not 0-100. |
| BatteryTemp.csv | temperature | Battery temperature. |
| Brightness.csv | brightness | 0-1 fraction; the UI converts it to a percentage for display. |
| Network.csv | See Network section below | Active connection state, separate from WiFi scan results. |
| WiFi.csv | See WiFi section below | One row per nearby AP result. |

Additional unit contract from the original sensor-info panels:
- Accelerometer is OS linear acceleration in m/s²; Gravity is m/s²; Gyroscope is rad/s; Magnetometer is µT.
- Orientation pitch/roll/yaw are radians; quaternion components are qx/qy/qz/qw.
- System Compass is degrees from magnetic north and is not tilt compensated.
- Barometer pressure is mbar; relative altitude is metres from recording start.
- Battery level is a 0–1 fraction; voltage is volts and chargingCurrent is milliamps.
- Brightness is a 0–1 fraction; Light is lux.
- Pedometer is steps since recording start; OS computation can introduce delay.
- TotalAcceleration is a separate companion stream: the OS linear-acceleration vector plus the gravity vector, when the device exposes the required sensors.
- Network strength is normalized 0–100; Network frequency is MHz. WiFi level is dBm and WiFi frequency is MHz.


### Metadata.csv v3

The exact header is:

    version,device name,recording epoch time,recording time,recording timezone,platform,appVersion,device id,sensors,sampleRateMs,standardisation,platform version

There is one data row after the header and no trailing newline after that row.

- version: 3.
- device name: device model; commas are replaced by hyphens.
- recording epoch time: recording-start epoch milliseconds.
- recording time: UTC folder timestamp.
- recording timezone: resolved IANA timezone at recording time.
- platform: android.
- appVersion: native app version.
- device id: supplied by the original caller; provenance is not established, so do not substitute Android_ID without evidence.
- sensors: ordered enabled sensor names joined with the pipe character.
- sampleRateMs: corresponding sample periods joined with the pipe character, in exactly the same order.
- standardisation: enabled/disabled value.
- platform version: Android platform version.

Sensor names and periods are positional pairs. Never sort these independently or split display labels by spaces.

### Annotation.csv and recording tags

Annotation.csv is always present, even when unused. Its header is:

    time,seconds_elapsed,text,millisecond_press_duration

Annotations are timestamped events, not recording-level tags. The original annotation panel supports presets, custom text and press duration; empty/bookmark events and the automatic “Orientation has been reset.” event are also visible in the source.

Recording-level tags are stored in the local recording catalogue, duplicate tags are ignored, and tags are used to filter the Recordings screen. They must remain separate from Annotation.csv.

## 2. Recording catalogue and naming

### Recordings list

The six sort choices are Newest, Oldest, Longest Duration, Shortest Duration, Name A-Z and Name Z-A. Recording display names can be changed without changing the UTC directory. Recording tags belong to the catalogue and provide a tag filter.

### Smart Name and cached names

Smart Name is enabled by default. Its stated purpose is to name recordings from location when Location is enabled. Priority defaults to default and the exact option order is:

| UI choice | Stored value | Preferred location fields, in order |
|---|---|---|
| Default | default | name, street, postalCode, district, city, subregion |
| Prefer Street | preferStreet | street, district, city, subregion |
| Prefer City | preferCity | city, district, subregion |

These are fallback-priority lists for available location/geocoding fields, not separate geocoding providers. The app passes Smart Name enabled state and selected priority into the recording-start/native path; exact native reverse-geocoding resolution is not reconstructed from Hermes JavaScript.

Cached Names is disabled by default. When enabled, it offers previously used recording names for selection. New entries are stored as {name, latitude, longitude} when a location is available at the time of renaming; the cache retains at most 20 entries, dropping the oldest entries when full. It is not just a list of strings. Commas in user-entered names are normalized because the original uses comma-delimited CSV structures.

These are two different mechanisms:
- Smart Name proposes a display name from the current location and the selected field-priority list.
- Cached Names remembers manual names together with the location coordinates where they were used, so those names can be selected again.

### Export filename pattern

The original has a separate export filename pattern, independent of the recording's display name. The Export screen contains a File Format section and a Naming Pattern section. Naming Pattern is a list of preset rows; the selected row is shown with a checkmark, and each row displays its token sequence visually (token pills separated by plus signs). The source does not show drag-to-reorder behavior in this component. The separate “Custom File Names” option is gated by the original subscription flow; its editor is not reconstructed here. For the local rebuild, make all 18 useful presets available without the original subscription restriction, but do not assume arbitrary token reordering until the custom-name editor is traced.

Supported tokens:

- RECORDING_NAME
- DATETIME_LOCAL_FORMATTED
- DATETIME_UTC_FORMATTED
- DEVICE_ID
- PLATFORM
- DATETIME_UTC_EPOCH
- AGGREGATION_OPTION

Default pattern:

    RECORDING_NAME-DATETIME_UTC_FORMATTED

The 18 built-in sequences recovered from the source are:

1. RECORDING_NAME-DATETIME_LOCAL_FORMATTED
2. RECORDING_NAME-DATETIME_UTC_FORMATTED
3. RECORDING_NAME-DATETIME_UTC_FORMATTED-DEVICE_ID (preset ID says ...-DEVICE_ID-PLATFORM, but its actual sequence omits PLATFORM)
4. RECORDING_NAME-DATETIME_UTC_FORMATTED-PLATFORM
5. RECORDING_NAME-DATETIME_UTC_EPOCH
6. DATETIME_LOCAL_FORMATTED-RECORDING_NAME
7. DATETIME_UTC_FORMATTED-RECORDING_NAME
8. DATETIME_UTC_FORMATTED-RECORDING_NAME-DEVICE_ID
9. DATETIME_UTC_FORMATTED-RECORDING_NAME-PLATFORM
10. DATETIME_UTC_EPOCH-RECORDING_NAME
11. RECORDING_NAME
12. RECORDING_NAME-DEVICE_ID
13. DEVICE_ID-RECORDING_NAME
14. DATETIME_LOCAL_FORMATTED
15. DATETIME_UTC_FORMATTED
16. DATETIME_UTC_EPOCH
17. DATETIME_UTC_FORMATTED-AGGREGATION_OPTION
18. RECORDING_NAME-AGGREGATION_OPTION

The source contains a small internal inconsistency: preset 3's human-readable ID includes both DEVICE_ID and PLATFORM, but its actual sequence array contains RECORDING_NAME, DATETIME_UTC_FORMATTED and DEVICE_ID only. The sequence array drives filename assembly, so PLATFORM is not included by that preset.

AGGREGATION_OPTION is valid only for Combined CSV. It expands to the selected aggregation configuration (interval, numeric aggregator, categorical aggregator, upsampling, plus an optional abs suffix). When a non-aggregating export format is selected, a pattern containing this token is reset to the default. Local date tokens are evaluated at export time, not recording time.

The local rebuild should expose the 18 preset choices without reproducing the original commercial/subscription restrictions. The custom-name editor is a separate feature and remains an open trace item.

## 3. Sensor settings and acquisition rates

The original passes one descriptor per enabled sensor to native acquisition:

    { name, sampleFrequencyMs }

The separate native data flush interval is 20 ms in foreground and 100 ms in background. That is a batching/flush interval, not a sensor's sampling period.

The UI exposes per-sensor or per-group choices:
- Max.
- Up to N Hz.
- Up to every N seconds or minutes.
- Custom, entered as Frequency (Hz) or Period (ms), with per-group min/max validation.

### Exact sampling controls recovered from SamplingFrequencyView

| Group | Applies to | Minimum period | Maximum period | Quick choices (ms) | Displayed quick choices |
|---|---|---:|---:|---|---|
| Inertial/magnetic | Accelerometer, Gravity, Gyroscope, Orientation, Compass, Magnetometer | 2 ms | 1,800,000 ms (30 min) | 10, 50 | Max, 100 Hz, 20 Hz, Custom |
| Barometer | Barometer | 50 ms | 1,800,000 ms | 1,000, 10,000 | Max, every 1 s, every 10 s, Custom |
| Location | Location | 50 ms | 1,800,000 ms | 1,000, 10,000 | Max, every 1 s, every 10 s, Custom |
| Camera | Camera | 500 ms | 1,800,000 ms | 1,000, 10,000 | Max, every 1 s, every 10 s, Custom |
| Bluetooth | Bluetooth / bluetooth-* peripherals | 100 ms | 10,000 ms | 200, 1,000 | Max, 5 Hz, every 1 s, Custom |

The quick-choice values are periods in milliseconds. The selector formats 0 as Max; periods below 1,000 ms as Hz; periods of 1,000–59,999 ms as seconds; and longer periods as minutes. Preset labels are rounded to whole values (for example 10 ms → 100 Hz, 50 ms → 20 Hz, 200 ms → 5 Hz); the currently selected value is shown to one decimal place.

Custom input has two paths:
- Frequency (Hz): minimum frequency = 1,000 / maximum period; maximum frequency = 1,000 / minimum period. The accepted range is inclusive. A valid frequency is converted to period as 1,000 / frequency ms.
- Period (ms): the entered period is accepted when it is inclusively between the group's minimum and maximum period.

The UI uses a numeric decimal keypad. The original shows short labels such as Max, Frequency, Period, Custom, and “Up to N Hz / Up to every N sec / Up to every N min”. Those concise labels carry the function; the rebuild does not need to reproduce the original long explanatory paragraphs.

Confirmed default periods:

| Source | getSensorSpeed fallback when no stored sensorState speed exists |
|---|---:|
| Accelerometer, Gravity, Gyroscope, Orientation, Magnetometer, Compass | 10 ms (100 Hz) |
| Barometer, Location, Light, Hinge, Activity | 0 ms (Max) |
| Battery, Battery Temp, Brightness | 1000 ms |
| Bluetooth and bluetooth-* peripherals | 1000 ms |
| Network | 2000 ms |
| WiFi | 40000 ms |
| Camera | 10000 ms |
| Heart Rate, Wrist Motion, Watch Location/Barometer/Magnetometer/Microphone | 10 ms |
| Microphone | lossy (quality mode, not a period) |

**Main Logger recording path — now traced:** the toggleRecording start action builds the descriptor array from the main sensor catalogue. It calls getDATA(), appends enabled Bluetooth peripheral descriptors from getBluetoothSensors(), flattens each category's data list, filters it with getSensorEnabled(sensorState, title), and maps each active source to a descriptor containing its name and sampleFrequencyMs from getSensorSpeed(sensorState, name). Microphone additionally carries quality: "lossy". It then appends Annotation and any applicable derived/auxiliary streams before calling internalStartRecording. The native bridge receives this descriptor array; per-source sampling is therefore driven by the Logger's sensorState speed value or the getter fallback, not by the SandboxScreen map.

getSensorEnabled returns false when no state entry or enabled flag exists. getSensorSpeed first uses a stored per-sensor speed; where absent it uses the fallback table above. Name aliases are applied before reading state: bluetooth-* maps to Bluetooth, Compass maps to Magnetometer, and Watch Compass maps to Watch Magnetometer. getAllSensorSpeeds includes only enabled entries and calls this same getter. The health check explicitly expects Accelerometer speed = 10 ms.

A separate map at pseudo-source 1478376 is used by buildNativeSensorList inside SandboxScreen. It differs for Barometer (10), Light (100), Pedometer (100) and other entries; it is not the main Logger's recording descriptor source and must not be merged into this table. The makeEnabler helper also sets speed 10 for driver sensors required by particular Sensor Zoo fusion processors; that is a processor-specific dependency override, not the default for all Logger streams.

Compass shares Magnetometer's sampling speed; Watch Compass shares Watch Magnetometer's speed. Bluetooth peripheral keys share the Bluetooth sampling configuration. Enabling Wrist Motion expands into Watch Orientation, Watch Accelerometer, Watch Gravity, Watch Gyroscope and Watch TotalAcceleration at the same period.

**How the actual Logger applies these settings:** at recording start it enumerates the main Logger catalogue from getDATA(), appends the enabled Bluetooth peripheral entries, flattens the groups, removes sensors whose sensorState entry is not enabled, then maps each remaining item to the native descriptor {name, sampleFrequencyMs} using getSensorSpeed. Thus a setting is not active merely because a sensor is listed in the catalogue; its enabled state is checked before descriptor creation.

The main Logger's start path also makes several deliberate descriptor adjustments before calling the native bridge:

- Always append an Annotation descriptor.
- If Accelerometer is enabled, append TotalAcceleration with the same sampleFrequencyMs as Accelerometer. If the device supports the required linear-acceleration and gravity inputs, the native path can produce the companion stream.
- If Location is enabled and Additional Location Data is on, append LocationNetwork and LocationGps, both using the Location speed.
- If Additional Orientation Data is enabled and Orientation is selected, append GameOrientation and GeomagneticOrientation using the respective getSensorSpeed fallback/state.
- Add Rules/Mqtt descriptors only when those separate features are enabled; they remain parked for this rebuild's scope.
- Battery, Battery Temp, Brightness, Network and WiFi are started through the generic getUpdates polling adapter using each descriptor's sampleFrequencyMs. Activity is emitted via its own recordActivityData callback.
- For Bluetooth peripherals, the main Logger adds a BluetoothMetadata stream at 0 ms; peripherals have separate descriptor identities, and custom decoders can generate additional bluetooth-data-* event names.

Additional sensor settings:
- Uncalibrated Values: Calibrated Only / Both / Uncalibrated Only. Default Both. Affects Accelerometer, Gyroscope and Magnetometer families; fused Gravity and Orientation are unaffected.
- Additional Location Data: default off. When enabled with Location, add LocationGps and LocationNetwork using Location's sampling period.
- Bluetooth Scanning Duration: observed choices 2 / 4 / 10 / 15 seconds.
- RSSI Threshold: No Limit / greater than -70 dBm / greater than -60 dBm; default greater than -70 dBm.
- Decode Values: default on. Expands supported decoded advertised/streamed payload fields.
- Custom Bluetooth Decoders: Sensor-BLE compatible JavaScript decoder files; add, refresh, delete, and detect name conflicts.
- Standardise Units & Frames: default off. Native conversions cover supported external watch/headphone streams (watch acceleration/gravity g to m/s2, watch pressure kPa to mbar, and quaternion convention); do not apply these watch conversions blindly to phone sensors.

### Device-value gaps found in the current rebuild

The inspected rebuild source contains several data-contract differences that matter even when the sensor list looks present:

| Stream | Original 1.71 contract | Current rebuild |
|---|---|---|
| Orientation.csv | Pitch/roll/yaw in radians plus quaternion qx/qy/qz/qw. | Uses deprecated TYPE_ORIENTATION, columns azimuth/pitch/roll in degrees; this is not parity. |
| Barometer.csv | Pressure in mbar and relative altitude in metres from recording start. | Writes only pressure; relativeAltitude is missing. |
| Pedometer.csv | Cumulative steps since the start of this recording. | TYPE_STEP_COUNTER exposes a device cumulative count; no recording-start baseline subtraction is present. |
| TotalAcceleration.csv | Separate file for OS linear acceleration + gravity vector when available. | Not implemented. Keep it separate from AHRS-derived User Acceleration. |
| Battery.csv | batteryLevel as 0–1, batteryState, lowPowerMode, voltage in V, chargingCurrent in mA, health. | batteryLevel fraction and voltage conversion are aligned; chargingCurrent currently divides microamps by 1,000,000 (A), not by 1,000 (mA). |
| Brightness.csv | brightness fraction 0–1. | Current code normalizes Android's 0–255 value to 0–1; this is aligned. |
| Light.csv | lux. | Current schema is aligned. |

The exact native formula/state used for Barometer relativeAltitude should be tested against a recording fixture before porting.

## 4. Ordinary Network and WiFi capture

The original records **Network** and **WiFi** as separate ordinary sensor sources. Neither requires root access. These sources must not be confused with optional root-shell radio diagnostics.

### Network.csv — current connection state

Default sample period: 2000 ms. The source is routed through the generic getUpdates adapter with that period; the Network getter configures the connectivity module with shouldFetchWiFiSSID=true and fetches the current state.

Exact CSV field order:

    type,isConnected,isInternetReachable,isWifiEnabled,isConnectionExpensive,ssid,bssid,strength,ipAddress,frequency,cellularGeneration,carrier

Field meaning:
- type: none, unknown, cellular, wifi, bluetooth, ethernet, wimax, vpn or other.
- isConnected: connection state.
- isInternetReachable: reachability state; can be unknown.
- isWifiEnabled: WiFi enabled state.
- isConnectionExpensive: metered/expensive-connection state.
- ssid and bssid: active WiFi identifiers where Android permits access.
- strength: normalized signal strength (0-100).
- ipAddress: address exposed by the native connectivity module.
- frequency: channel frequency in MHz.
- cellularGeneration: 2G/3G/4G/5G or null.
- carrier: carrier name where available.

The source uses the per-source two-second getUpdates sampling path. Do not model it as only a change listener. Missing/unknown values should stay null/empty; do not derive them from unrelated root command output.

### WiFi.csv — nearby scan results

Default scan period: 40000 ms. The original invokes the native WifiManager helper reScanAndLoadWifiList(). The update path removes the scan timestamp from each result, normalizes/encodes SSID, then emits each scan result as a row.

Exact CSV field order:

    level,capabilities,frequency,BSSID,SSID

- level: received signal level in dBm.
- capabilities: capabilities/security string.
- frequency: MHz.
- BSSID: access-point MAC.
- SSID: network name.

Each result in a scan is recorded with the scan's event time. The native scan helper enforces a lower bound of approximately 31000 ms even if the configured interval is faster. This reflects Android WiFi scan throttling; the effective scan rate is not guaranteed to match the requested period.

Network.csv is the current active connection. WiFi.csv is the list of nearby scan results. They are separate streams with separate periods.

### Bluetooth capture is a separate radio source

Bluetooth beacons are not Network.csv or WiFi.csv. The original builds a set of enabled peripheral descriptors, reads the Bluetooth RSSI threshold, parses the scan duration, and applies the Decode Values and GATT lookup settings. Individual peripherals use their own sensor keys (bluetooth-<lowercase MAC without colons>) and share the Bluetooth sampling speed (default 1000 ms). The original also adds a BluetoothMetadata descriptor at sampleFrequencyMs 0 for scan/device metadata. If a custom decoder is associated with a peripheral, decoded values are emitted under bluetooth-data-<decoder name>; the raw peripheral event and its decoder metadata are handled separately. Device metadata fields (name, localName, isConnectable, serviceUUIDs, manufacturer, model, hasDeviceInfo) are removed from the measurement-value object rather than repeated as ordinary numeric sensor fields.

The GATT lookup setting has Off / During Scan / Always modes. The recording path adds BluetoothMetadata at 0 ms and records each enabled peripheral separately. Bluetooth decoded values can be emitted as bluetooth-data-<decoder name>; device metadata is stored separately from measurement values. Individual enabled peripherals can produce their own event streams; this is not a single generic Bluetooth snapshot. A root dumpsys snapshot is not a substitute for beacon scanning, per-peripheral identity, or decoded payloads.

### Android constraints and permission gap

The original 1.71 manifest declares INTERNET, ACCESS_NETWORK_STATE, ACCESS_WIFI_STATE, CHANGE_NETWORK_STATE, CHANGE_WIFI_STATE, CHANGE_WIFI_MULTICAST_STATE, ACCESS_COARSE_LOCATION, ACCESS_FINE_LOCATION, ACCESS_BACKGROUND_LOCATION, BLUETOOTH, BLUETOOTH_ADMIN, BLUETOOTH_SCAN and BLUETOOTH_CONNECT (alongside recording/foreground-service permissions).

The current rebuild manifest does not declare the network-state, WiFi-state/change, or Bluetooth permissions. It already declares coarse/fine location, but not background location. This is a package-level gap as well as a missing acquisition implementation.

For a modern target SDK, permissions must be version-gated and requested at runtime where required:

- WiFi scans: getScanResults() requires ACCESS_FINE_LOCATION, ACCESS_WIFI_STATE and location services enabled; startScan() requires ACCESS_FINE_LOCATION, CHANGE_WIFI_STATE and location services enabled on modern targets. NEARBY_WIFI_DEVICES applies to certain Android 13+ WiFi-management APIs, but does **not** replace ACCESS_FINE_LOCATION for getScanResults() or startScan(). See [WiFi permissions](https://developer.android.com/develop/connectivity/wifi/wifi-permissions) and [WiFi scanning](https://developer.android.com/develop/connectivity/wifi/wifi-scan).
- WiFi throttling: Android 9+ foreground apps can scan up to four times in two minutes; all background apps share a one-scan-per-30-minute limit. Android 8.0/8.1 background apps also have a one-scan-per-30-minute limit. The original helper's ~31-second minimum is only a requested foreground cadence, not a guarantee of 40-second scans while the recording app is in the background. Handle failed startScan(), listen for scan completion, and never write cached results as though they came from a successful new scan. See [WiFi scanning restrictions](https://developer.android.com/develop/connectivity/wifi/wifi-scan).
- Bluetooth: Android 12+ discovery requires runtime BLUETOOTH_SCAN; GATT communication with paired devices requires runtime BLUETOOTH_CONNECT. Legacy BLUETOOTH / BLUETOOTH_ADMIN declarations should use maxSdkVersion=30. Do not set BLUETOOTH_SCAN usesPermissionFlags=neverForLocation blindly: Android notes that it can filter some BLE beacons. See [Bluetooth permissions](https://developer.android.com/develop/connectivity/bluetooth/bt-permissions).

The original NetInfo defaults include a Google 204 HEAD reachability fallback and useNativeReachability=true; getNetworkUpdates additionally configures shouldFetchWiFiSSID=true. For this local rebuild, prefer Android's system NetworkCapabilities with NET_CAPABILITY_INTERNET / NET_CAPABILITY_VALIDATED for reachability, rather than adding an app-specific external probe. Android documents VALIDATED as the system's last-known successful public-internet validation: [NetworkCapabilities](https://developer.android.com/reference/android/net/NetworkCapabilities).

SSID/BSSID and scan access remain permission/privacy-sensitive. The rebuild needs explicit permission-denied, location-services-off, scan-throttled and radio-disabled states. Ordinary Network/WiFi recording must not depend on su/root.

## 5. Recording-time filters and Sensor Zoo

The original filter chain has three distinct levels:

1. Recording-time transforms before per-sensor CSV writing.
2. Optional Sensor Zoo processors that replace or append derived streams.
3. Export-time aggregation for Combined CSV only.

Recording-time behavior:
- Location Cloaking: Precise (off), To 0.001°, To 0.1°, Drop; affects fused Location, LocationGps, LocationNetwork and watch Location.
- System Compass transform: derives magneticBearing from the magnetic-field vector. It is not tilt compensated.
- Bluetooth Decode: expands the decoded payload when enabled (default on).
- RSSI Threshold: filters weak discovered peripherals during selection (default > -70 dBm); already configured peripherals remain selectable even below the threshold. This is not a blanket recorder row filter.
- Uncalibrated selection: default Both.
- Additional Location streams: default off.
- Standardise Units & Frames: supported external accessory conversions; default off.
- JS sample throttle: period is configured sampleFrequencyMs multiplied by 0.95; separate from native sample timing and flush cadence.

Sensor Zoo is optional per sensor and System Default is the default:
- Orientation (AHRS): Complementary, Madgwick, Mahony, EKF and VQF. Replaces Gravity, Orientation and Accelerometer outputs with estimated gravity, orientation and user acceleration.
- Step Counter: system pedometer default; optional Adaptive and Windowed Peak algorithms replace Pedometer.
- Compass: optional tilt-compensated compass, separate from the system magnetic bearing.
- Location: optional Linear Referencing appends alongTrack, crossTrack and routeValue.

The algorithm details and evidence confidence are documented in docs/ORIGINAL_FILTER_ANALYSIS.md and the archived session-8 analysis.

## 6. Export formats and aggregation

Original export choices:

| Format | Extension | Aggregates/resamples? |
|---|---|---|
| CSV in Zip File | .zip | No |
| JSON | .json | No |
| Combined CSV | .csv | Yes |
| Excel Sheets | .xlsx | No |
| KML | .kml | No |
| SQLite | .sqlite | No |

Combined CSV, Excel, KML and SQLite have an original subscription gate; that restriction is not required for this local rebuild.

Aggregation applies only to Combined CSV:
- Interval: 0.01 s / 0.1 s / 1 s / 10 s / 1 min / 10 min; default 1 s.
- Numeric: avg / median / min / max; default avg.
- Absolute before numeric downsampling: yes/no; default no.
- Non-numeric: mode / first / last; default mode.
- Upsampling: null / forward fill; default null.
- Bins are left-closed, right-open [t, t + interval), labelled by their left edge.

The original Combined CSV aggregator is native, not implemented in the inspected Hermes JavaScript. Numeric tie behavior, empty-bin behavior and forward-fill boundaries must be validated against original export fixtures.

Other export observations:
- ZIP preserves all original recording files.
- JSON, SQLite and XLSX are generated separately from the native ZIP path.
- KML uses location data.
- Exports are cached; there is a Clear Export Cache action.
- Filename patterns may include aggregation settings only for Combined CSV.
- The current rebuild contains ZIP/JSON/SQLite/KML code plus a SpreadsheetML XML writer that emits .xls. That is not the original .xlsx workbook format. The Details export chooser exposes only ZIP/JSON/SQLite. Combined CSV and true .xlsx are missing.
- The current rebuild uses ACTION_SEND for export; the local-only target should save through Android's document picker (ACTION_CREATE_DOCUMENT / SAF), not an external share chooser.
- Current KML code reads only Location.csv; support canonical location streams when GPS/network streams are enabled.

## 7. Root diagnostics are not normal network capture

The rebuild currently has optional su-only diagnostic files:
- CellularRadio.csv
- WifiRadio.csv
- BluetoothRadio.csv
- Thermal.csv

These come from dumpsys/sysfs/iw commands. They are additional experimental diagnostics, not the original Network.csv / WiFi.csv / Bluetooth beacon event streams. Keep them clearly separate if retained. They must not be shown as completing Network/WiFi parity.

## 8. Current rebuild assessment

| Feature | Rebuild state | Gap |
|---|---|---|
| Recording folders | Partial | UTC private folder exists; checkpoint segments and recovery are absent. |
| Metadata.csv | Partial | V3 row is written; device ID intentionally blank pending provenance; exact fixture compare still needed. |
| Annotation.csv | Partial | Created and used, but press duration/pending/bookmark/automatic sources are incomplete. |
| Recording-level tags | Implemented | Local sidecar, dedupe, edit and list filter exist. |
| Smart Name | Missing | Current rename is manual only; location-derived name and priority are absent. |
| Cached Names | Missing | 20-entry history and reuse UI are absent. |
| Export filename pattern | Missing | Tokens, 18 presets, custom sequence and CSV-only aggregation token are absent. |
| ZIP/JSON/SQLite/KML | Partial | Code exists; UI exposes only ZIP/JSON/SQLite; fixture parity/large-file checks remain. |
| Excel workbook | Missing parity | Existing helper writes SpreadsheetML XML with .xls extension; original export is .xlsx. |
| Combined CSV | Missing | Native-style alignment/resampling/aggregation not implemented. |
| Local save | Missing | ACTION_SEND still used instead of SAF. |
| Per-sensor rates | Partial | Overrides/throttle exist, but Max/preset/custom Hz-or-ms UI and full defaults are not complete. |
| Uncalibrated selection | Missing | No calibrated/both/uncalibrated stream selection. |
| Additional Location | Missing | GPS and network providers are currently merged into Location.csv; separate extra streams absent. |
| Network.csv | Missing | Current Network is a placeholder; normal connectivity-state capture absent. |
| WiFi.csv | Missing | Current WiFi is a placeholder; native scan list capture absent. |
| Bluetooth beacons | Missing | Scan/peripheral/decoder backend absent. Root BluetoothRadio.csv is not equivalent. |
| Recording-time filters | Partial | Location Cloaking and system Compass exist; decode/RSSI/uncalibrated/additional location remain. |
| Sensor Zoo | Missing | No processor implementation present in rebuild tree. |

## 9. Priority order for this scoped pass

1. Implement ordinary Network.csv and WiFi.csv with exact headers, independent periods, permission states and normal Android APIs; do not use su.
2. Implement Bluetooth beacon discovery, per-peripheral recording, RSSI threshold, scan duration and decoded values.
3. Complete per-sensor sampling choices and sensor defaults.
4. Implement uncalibrated selection and separate LocationGps/LocationNetwork.
5. Complete Smart Name, cached names and export filename pattern.
6. Implement Sensor Zoo processors and validate transforms with fixtures.
7. Implement Combined CSV aggregation from the traced DEX semantics, a genuine .xlsx workbook writer without silent truncation, match JSON/SQLite serialization deliberately, and expose all local export formats.
8. Keep KML sourced from canonical Location.csv only (the original DEX FileFilter confirms this); replace ACTION_SEND with local SAF save and validate reopened format fixtures.
9. Add fixture parity tests for folder layout, CSV headers/rows, metadata bytes, Network, WiFi, Bluetooth, naming and every export format.


## 9. Additional original-code trace: checkpoint, recovery, annotation and BLE

The unresolved source paths have now been mapped in [ORIGINAL_CHECKPOINT_RECOVERY_ANNOTATION_BLE_ANALYSIS.md](ORIGINAL_CHECKPOINT_RECOVERY_ANNOTATION_BLE_ANALYSIS.md), with line-numbered excerpts available in the original-analysis branch.

Key corrections/additions:
- Relative checkpoint mode uses an elapsed interval measured from recording start; Time of Day calculates the next local wall-clock multiple-of-hours boundary and reschedules after each split.
- A checkpoint closes active per-sensor writers, registers the segment, creates a new directory and starts writing the next segment. This is segment rotation, not merely a metadata snapshot.
- Recovery is catalogue discovery only; a recovered directory needs at least one CSV, but its content is not repaired or integrity-checked.
- Annotation press duration is measured from UI press-in/out timestamps. Empty custom text is a bookmark; the original strips commas from annotation text before recording.
- Orientation Set Zero captures the next Orientation sample as baseline, writes an automatic reset annotation, subtracts Euler angles and applies the inverse baseline quaternion to later Orientation events.
- Bluetooth has raw per-device, BluetoothMetadata and optional decoder-specific streams. Device timestamps are aligned to wall-clock time; the RSSI threshold has an exception for already configured peripherals; GATT Device Info and decoder connection are separate.

These are static-source findings. Physical-device/fixture checks remain necessary for file durability, timing and BLE hardware behavior.


## 10. Export implementation details traced in original source/DEX

See [ORIGINAL_EXPORT_IMPLEMENTATION_ANALYSIS.md](ORIGINAL_EXPORT_IMPLEMENTATION_ANALYSIS.md) for the full source-backed breakdown. It corrects the earlier UI-only export analysis:
- JSON/Combined CSV/KML use the native Android bridge; XLSX/SQLite are JS helpers; ZIP uses RNZipArchive.
- Combined CSV's actual BigDecimal time bins, field flattening, exclusions, grouping and fill behavior are now traced in DEX.
- XLSX is a real SheetJS workbook but has a 10,000-row-per-sheet silent cap in the original.
- SQLite creates StudyMetadata and Tags plus stream tables; the dynamic import excludes Metadata.csv, Tags.csv and manifest.csv, and includes Annotation.csv.
- KML's FileFilter includes filenames ending in exact case-sensitive Location.csv only; optional LocationGps/LocationNetwork are not merged.
- Export uses a temporary .tmp output, 1.5× disk-space estimate and final move after success; Tags.csv is written back into the source recording directory after export (not inside the chosen export file). A first export happens before this sidecar exists; repeat exports may see it, depending on each format's file filter.

The original's CSV exporters split literal commas. The rebuild should use a proper CSV parser and treat that as an intentional correctness improvement.


The reproducible JS source windows for export queueing and the SQLite/XLSX/ZIP helpers are available in [CONTINUED_EXPORT_TRACE.md](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/CONTINUED_EXPORT_TRACE.md).
