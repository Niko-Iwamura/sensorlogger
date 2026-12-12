# Original Sensor Logger 1.71 — APK behavior findings

**Target:** `com.kelvin.sensorapp`, version 1.71 (base APK extracted from the repository's `com.kelvin.sensorapp_1.71.xapk.7z.001/.002` archive).  
**Analysis date:** 2026-12-11  
**Purpose:** Record behavior recovered from the original app bundle so the `com.zcode.sensorlogger` rebuild can reproduce the local recording workflow from evidence, rather than UI guesses.

This document supplements [`UI_LAYOUT_original.md`](UI_LAYOUT_original.md). It focuses on local sensor acquisition, recording, persistence, processing, and management. It deliberately does not specify MQTT, cloud synchronization, studies/stories backends, cross-device sharing, or external sharing integrations.

## 1. Evidence and confidence

The original base APK contains `assets/index.android.bundle`, a Hermes bytecode (HBC) bundle, version 99. The Java/Android shell exposes native bridge methods, while most app behavior is implemented in the Hermes bundle.

The bundle was inspected with Hermes bytecode parsing/disassembly and reconstructed pseudo-source. The HBC99 pseudo-source is not equivalent to original JavaScript: some environment/register information is unresolved, and the decompiler emitted warnings. Therefore:

- **High confidence:** method names and call sites visible in the bundle; explicit metadata headers/values; explicit file creation and state mutations.
- **Moderate confidence:** control-flow interpretation from reconstructed pseudo-source, especially where closure slots or generated register names are involved.
- **Not yet established:** behavior whose implementation is only hinted at by a function name, UI label, or unresolved closure map.

Function indices below are search anchors in this particular bundle, not stable API identifiers. They are included to make rechecking easier.

## 2. Sensor configuration and acquisition

### Per-sensor enablement and rates

The original does not model acquisition as only one global sampling rate. The bundle contains separate state operations:

| Bundle function | Approx. function index | Observed responsibility |
|---|---:|---|
| `getAllSensorSpeeds` | 570135 | Reads the configured sensor speed values. |
| `getSensorUnits` | 570175 | Reads sensor unit metadata. |
| `setSensorEnabled` | 570197 | Changes enabled state for a sensor key. |
| `setSensorSpeed` | 570285 | Changes the speed value associated with sensor key(s). |
| `getSensors` (native bridge) | 531060 | Delegates sensor enumeration to the native module. |

The native recording bridge builds a sensor descriptor list and passes it to native `startRecording`. Each descriptor includes a sensor `name` and `sampleFrequencyMs`. This is direct evidence that a selected sensor's configured period is conveyed individually to the native acquisition layer.

The original's displayed/default sampling guidance specifies **100 Hz for most sensors**, with **25 Hz for temperature, humidity, and pressure**. Actual availability remains device- and sensor-dependent; these are not guarantees that every handset exposes every sensor.

The native bridge also defaults its data-event flush interval to **20 ms** (`flushIntervalMs`). This is the bridge's flush/batching interval, not a replacement for each sensor's own `sampleFrequencyMs`.

The Logger UI exposes additional sensor-specific sampling choices. In the observed settings screen, inertial sensors have Max / 100 Hz / 20 Hz / Custom choices; Barometer and Location expose Max / 1 s / 10 s / Custom; Camera and Bluetooth have their own settings. These UI choices should not be collapsed into one universal rate selector.

### Sensor state and device-dependent capabilities

Sensor enablement and speed are separately addressable in the app state. The original also has a native sensor enumeration bridge, so the set of available sensors is supplied by the device/runtime rather than being a fixed list that every device must support.

The observed S21 Logger screen included Gravity, Gyroscope, Orientation, Magnetometer, Compass, and Barometer, while another tested device showed a reduced set and configuration warnings. See the device observations in `UI_LAYOUT_original.md`.

## 3. Recording lifecycle and local files

### Native start/stop bridge

The bundle contains a native recording adapter around `startRecording` (around function index 530945):

1. It attaches a listener to the native `data` event stream.
2. It passes the selected sensor descriptors, including per-sensor `sampleFrequencyMs`, to native `startRecording`.
3. It returns a removable subscription/handle; its removal path invokes native stop behavior and then removes the listener after a short delay.

There are multiple functions named `startRecording` and `stopRecording` in the bundle. Some belong to camera capture or other subsystems. They must not be mistaken for the sensor recording lifecycle. Relevant sensor-side paths include the native bridge and the recording-engine functions around indices 932803–933229.

The original UI also states that a recording cannot be resumed after it has been ended. The rebuild should preserve the distinction between an active recording and a completed recording rather than treating a stopped recording as a paused session.

### Metadata.csv

The recording writer creates a local `Metadata.csv` in the recording directory. The observed header is:

```csv
version,device name,recording epoch time,recording time,recording timezone,platform,appVersion,device id,sensors,sampleRateMs,standardisation,platform version
```

The corresponding row is assembled from the following values:

- metadata schema version (`3`);
- device model/name, with commas replaced by hyphens;
- recording epoch/time values from the app's time helpers;
- the device's resolved IANA timezone (`Intl.DateTimeFormat().resolvedOptions().timeZone`);
- platform (`android`);
- native application version;
- device identifier;
- enabled sensor names joined with `|`;
- the enabled sensors' sample periods joined with `|`;
- the standardisation setting;
- `Platform.Version`.

The same metadata writer logic is used when metadata is rewritten. The decompiled time-helper flow is not fully reconstructed, so the precise representation/units of both time columns should be verified before implementing a byte-for-byte metadata match. The field names and the other listed values are visible in the writer.

### Segments and checkpointing

The original writes local recording data in segments, rather than relying solely on one in-memory recording buffer:

- A `checkpointRecording` path (around function index 932803) iterates enabled sensors, handles their buffered data, and constructs per-sensor CSV output paths.
- A per-segment writer (`writePerSegmentFiles`, around index 1441680) iterates an array of `{name, content}` entries and creates each file under the current recording directory using UTF-8 content.
- A segment-title helper formats the segment index with three digits and appends a date-derived title.
- The recording settings UI exposes checkpoint intervals of 1 h / 3 h / 12 h / 24 h and Relative / Time of Day modes.

This supports implementing a local segmented writer with periodic checkpointing. The exact crash-recovery guarantees and every segment filename convention have not yet been fully traced; they should not be inferred solely from the presence of the checkpoint functions.

### Local recording catalogue

The bundle contains local recording-store operations:

| Bundle function | Approx. function index | Observed responsibility |
|---|---:|---|
| `addRecording` | 570523 | Adds a recording while avoiding a duplicate path. |
| `removeRecordings` | 570563 | Removes recordings by path. |
| `getRecording` | 570588 | Retrieves a recording by path; missing `tags` are defaulted to an empty array. |
| `updateRecording` | 570366 | Updates recording metadata such as name/tags. |
| `updateRecordingName` | 570441 | Updates a recording's display name. |

Recording tags are stored with the recording object. The UI explicitly describes tags as a way to filter the Recordings screen, and repeated tags are ignored. This is a local catalogue/filtering behavior and should not be conflated with cloud metadata synchronization.

The original has a `metadataSynced` flag in some update paths. That is a sync-oriented bookkeeping detail; it is not required for a local-only implementation.

## 4. Resampling and data reduction

The bundle exposes separate settings for combined-data resampling and aggregation:

| Getter | Approx. function index | Observed default |
|---|---:|---|
| `getResampling` | 573452 | `1s` |
| `getNumericDownsampling` | 573471 | `avg` |
| `getNumericDownsamplingAbs` | 573490 | `no` |
| `getCategoricalDownsampling` | 573509 | `mode` |
| `getUpsampling` | 573528 | `null` |

The original settings UI describes Combined CSV resampling with a target interval and aggregation controls. These getters establish the persisted defaults and that numeric, absolute-numeric, categorical, and upsampling choices are separate settings.

The complete option lists and the exact edge-case semantics (empty intervals, ties, missing values, and interpolation behavior) are not established by the current pass. Do not silently substitute one aggregation algorithm for all sensor types.

## 5. Location cloaking and standardisation

### Location cloaking

A location transform (`cloakData`) was recovered in the bundle. Its observed behavior is:

- In **Drop** mode, it returns a transform that sets `latitude` and `longitude` to `null` for the configured sensor-name set.
- In non-Drop modes, finite coordinates are rounded using a configurable factor: `Math.round(coordinate * factor) / factor`.

The settings UI presents Precise / 0.001° / 0.1° / Drop. The exact closure-slot mapping from each UI choice to its numeric factor and sensor-name set is not yet resolved, so the formula is documented but no guessed factor mapping is prescribed here.

### Standardisation

The bundle has a `setStandardise` state setter (around index 571794), and `standardisation` is written into recording metadata. The settings UI labels the option “Standardise Units & Frames”.

One separately recovered function named `standardiseData` (around index 1437011) appears to be an identity transform in that particular hook. This does **not** prove that the entire standardisation feature is a no-op: the true conversion path may be implemented elsewhere or assembled through other hooks. The implementation must not infer conversion formulas from that one function.

## 6. Annotations, names, and device behavior

The original UI and bundle resources expose several local workflow features relevant to a faithful recording tool:

- **Timestamped annotations:** annotation presets can be reordered and added; custom annotations can be added during recording. Their stated use includes post-processing and filtering.
- **Tags:** recording-level tags are available as a Recordings-screen filter; duplicate tags are ignored.
- **Smart Name / cached names:** cached-name getters and setters are present (`getCachedNames`, `addCachedNamesValue`, `getCachedNamesEnabled`), and the observed cache is capped at 20 values. The UI explains that commas in names are replaced with dashes; CSV comma-separated lists use pipes as delimiters.
- **Keep Awake:** Off / On / On & Dim / On & Black.
- **Proximity Lock:** can turn off the screen when the proximity sensor is triggered, even while Keep Awake is active.
- **Start on Boot:** a stored setting is exposed through `getRecordOnBoot` / `setRecordOnBoot`.
- **Inline preview:** the UI offers preview-history lengths of 50 / 100 / 200.
- **Rule Engine:** the UI/resources include an option to save rule-evaluation history in the recording; enabling it can enlarge recordings.
- **Sensor section order:** a local getter/setter pair (`getSensorSectionOrder`, `setSensorSectionOrder`) stores the user's section order.

The bundle also includes a function named `recoverMissingRecordings` (around index 1462225). Its full implementation and recovery conditions have not yet been mapped. Treat it as a lead for further analysis, not proof of a particular recovery algorithm.

## 7. Local-only implementation priorities

For the rebuild's local feature set, the original evidence supports this order:

1. **Per-sensor configuration:** persist enablement and sampling period per sensor; pass each sensor's own period into native acquisition.
2. **Reliable local recording:** distinguish start/stop states, stream sensor events, write per-sensor segment files, and checkpoint periodically.
3. **Metadata parity:** write the original `Metadata.csv` header and compatible values, including pipe-separated sensor names and sample periods.
4. **Recording catalogue:** persist recordings by path, support rename/delete, persist tags, and filter by tags.
5. **Processing:** implement the separate resampling and aggregation settings, then validate their exact algorithms against original outputs.
6. **Privacy and units:** implement location cloaking and investigate the real standardisation conversion path.
7. **Workflow controls:** annotations, cached/smart names, Keep Awake, Proximity Lock, recording-on-boot, and sensor-section ordering.
8. **Recovery:** trace `recoverMissingRecordings` and checkpoint behavior before claiming crash-recovery parity.

### Explicitly outside this local scope

MQTT, HTTP streaming, cloud sync, studies/stories services, QR/deep-link flows, external sharing integrations, and cross-device collaboration are intentionally excluded from this parity target. A system file picker or Android's local save destination is still in scope where needed for saving a local recording/export.

## 8. Recovered function index

The following names are useful search anchors in the HBC99 bundle:

- Native/local recording bridge: `startRecording` (around 530945), `saveFiles` (531051), `getSensors` (531060), `exportRecording` (531093).
- Sensor configuration: `getAllSensorSpeeds` (570135), `getSensorUnits` (570175), `setSensorEnabled` (570197), `setSensorSpeed` (570285).
- Recording catalogue: `updateRecording` (570366), `updateRecordingName` (570441), `addRecording` (570523), `removeRecordings` (570563), `getRecording` (570588).
- Workflow/device: `getRecordOnBoot` (571234), `setRecordOnBoot` (571253), `setStandardise` (571794), `getSensorSectionOrder` / `setSensorSectionOrder` (572717 / 572736).
- Cache names and processing settings: `getCachedNames` (573054), `addCachedNamesValue` (573083), `getCachedNamesEnabled` (573120), `setCachedNamesEnabled` (573139), `setFileFormat` (573431), `setFileName` (573442), and resampling getters (573452–573528).
- Recording engine / file output: `checkpointRecording` (932803), `writeMetadata` (931755), `stopRecording` (933229), `standardiseData` (1437011), `writePerSegmentFiles` (1441680), `checkpoint` (1441752), `recoverMissingRecordings` (1462225).

These indices are approximate navigation aids; always verify the surrounding instructions and call sites before porting behavior.

## Addendum 2026-12-11: from decompiled JS (analysis/original-apk-1.71, original-app-pseudo.js.gz)
- Metadata.csv is written by `writeMetadata`: header + one row (version 3, model name, start epoch ms,
  time zone, "android", app version of the original app, device id, sensor names joined by "|",
  per-sensor sampleFrequencyMs joined by "|", standardisation, Platform.Version).
- Sensor file names: Accelerometer, AccelerometerUncalibrated, Gyroscope, Gravity, Orientation, Magnetometer,
  TotalAcceleration, LocationGps, LocationNetwork, GameOrientation, GeomagneticOrientation, BluetoothMetadata.
- Sampling-source clarification: getSensorSpeed (pseudo.js 671733–671862) returns a stored
  sensorState[name].speed first, and only then uses its own fallback values (Accelerometer and
  inertial/magnetic names 10 ms; Barometer/Location/Light/Hinge/Activity 0; Battery/Battery Temp/
  Brightness/Bluetooth 1000; Network 2000; WiFi 40000; Camera 10000; listed Watch sources 10;
  Microphone lossy). The health check explicitly expects Accelerometer speed = 10 ms.
  A separate map at pseudo.js 1478376 is consumed by buildNativeSensorList inside SandboxScreen
  and differs for Barometer/Light; it is not proven to drive the main Logger. Main Logger
  sensorState initialization and final descriptor assembly still need tracing.
- File names: the rebuild's names already match for Accelerometer, Gyroscope, Gravity, Orientation,
  Magnetometer, Battery and Tags. LocationGps/LocationNetwork are extra streams that "Additional Location"
  adds, so Location.csv does not need renaming.
- No JS writer found for SQLite or Annotation.csv; they are probably produced natively. The SQLite
  layout (tables per sensor, metadata and tags) is only described in the UI text.
- Export UI text: local times are decided at export time, exports are cached, naming patterns that
  include aggregation are reset for non-aggregating formats.

## Addendum 2: observed CSV layouts and recording folder (original 1.71, DRA-LX5, 2026-12-12)
- Recordings live in the app's private `files/<UTC start>/` (no segment folders unless Checkpoint is on).
  Every recording has Metadata.csv and Annotation.csv (empty if unused) plus one CSV per sensor.
- All sensor CSVs begin: `time` (epoch ns), `seconds_elapsed`.
- Light.csv: lux
- Battery.csv: batteryLevel (0-1 fraction), batteryState, lowPowerMode, voltage, chargingCurrent, health
- BatteryTemp.csv: temperature
- Network.csv: type,isConnected,isInternetReachable,isWifiEnabled,isConnectionExpensive,ssid,bssid,strength,ipAddress,frequency,cellularGeneration,carrier
- WiFi.csv: level,capabilities,frequency,BSSID,SSID (one row per scan result, same time for a scan)
- Recordings sort options: Newest, Oldest, Longest Duration, Shortest Duration, Name (A-Z), Name (Z-A).
- Checkpoint: presets 1/3/12/24 h; segment folder title `NNN - <date or name>` (see docs/deep-dive-2026-12-11.md).
- Rebuild differences: Battery is one column in percent, Light column is `illuminance`, Network and WiFi are not recorded.
