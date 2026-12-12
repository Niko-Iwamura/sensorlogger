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

Checkpoint scheduling is now traced: Relative mode uses an elapsed interval measured from recording start; Time of Day computes the next local wall-clock multiple-of-hours boundary and reschedules after each split (pseudo-source 1440555–1440712). A split registers the segment, creates a new directory, closes current per-sensor writers through `checkpointRecording`, and writes new UTF-8 per-segment files (1441680–1441751, 1441752–1441845, 1441907–1442156, and 932949–933023). This is a true writer/segment boundary. Filesystem ordering and crash durability still require interrupted-session fixtures.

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

The `recoverMissingRecordings` implementation is now mapped (around 1462225): it finds unindexed directories, lists their contents, requires at least one `.csv` file, derives a date from the folder name and appends a minimal catalogue entry. Per-directory errors are caught independently. A companion `reportInterruptedRecordings` helper logs recovered paths and last-exit reasons (around 1462804). This is catalogue discovery only; it does not repair partial CSV rows, reconstruct missing samples or stitch segments. Do not equate catalogue recovery with data integrity.

## 7. Local-only implementation priorities

For the rebuild's local feature set, the original evidence supports this order:

1. **Per-sensor configuration:** persist enablement and sampling period per sensor; pass each sensor's own period into native acquisition.
2. **Reliable local recording:** distinguish start/stop states, stream sensor events, write per-sensor segment files, and checkpoint periodically.
3. **Metadata parity:** write the original `Metadata.csv` header and compatible values, including pipe-separated sensor names and sample periods.
4. **Recording catalogue:** persist recordings by path, support rename/delete, persist tags, and filter by tags.
5. **Processing:** implement the separate resampling and aggregation settings, then validate their exact algorithms against original outputs.
6. **Privacy and units:** implement location cloaking and investigate the real standardisation conversion path.
7. **Workflow controls:** annotations, cached/smart names, Keep Awake, Proximity Lock, recording-on-boot, and sensor-section ordering.
8. **Recovery:** reproduce conservative catalogue discovery separately from writer durability; validate CSV tails, partial-line behavior and segment state after killing the process. The original source scan does not prove that the CSV contents are repaired.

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


## 9. Continued source trace: annotation, Orientation reset and Bluetooth

The full continuation with line-numbered evidence is in [analysis/CONTINUED_RECORDING_ANNOTATION_BLE_ANALYSIS.md](analysis/CONTINUED_RECORDING_ANNOTATION_BLE_ANALYSIS.md); generated source windows are in [analysis/CONTINUED_RECORDING_TRACE.md](analysis/CONTINUED_RECORDING_TRACE.md).

### Annotation events

- The Annotation button records press-in and press-out event timestamps; duration is their difference in milliseconds (1444038–1444207).
- Preset and custom actions record the same `annotation` event schema with `text` and `millisecond_press_duration`, with event time converted to nanoseconds (1444214–1444232, 1448720–1448744).
- Empty custom text is explicitly supported as a timestamp-only bookmark (resource string 565189; prompt path 1448691–1448719).
- Both preset and custom text paths remove commas before `recordNewData`. This is lossy text normalization, not CSV escaping (1444224–1444231, 1448735–1448743).
- A rebuild should preserve bookmark and press-duration semantics while making an explicit compatibility decision about comma removal and still escaping CSV fields correctly.

### Orientation Set Zero

The action arms a one-shot flag. The first subsequent Orientation event supplies the baseline, and the app emits `Orientation has been reset.` as a zero-duration annotation (1433958–1433993, 1436486–1436498). Later Orientation values subtract the baseline yaw/pitch/roll and multiply the current quaternion by the conjugate of the baseline quaternion (1433159–1433221 and following quaternion multiplication code). It does not physically calibrate the device or alter other sensors/prior samples.

### Bluetooth recording

Bluetooth capture is not just a discovery list:
- Raw per-peripheral value source: `bluetooth-<lowercase MAC without colons>` (1440235–1440252).
- Device metadata source: `BluetoothMetadata`, event-driven descriptor with `sampleFrequencyMs: 0` (1439836–1439900); metadata contains id/name/localName/isConnectable/serviceUUIDs/manufacturer/model (1440094–1440118).
- Optional decoder source: `bluetooth-data-<decoderName>-<lowercase MAC without colons>` (1439822–1439832, 1439981–1440002, 1440202–1440217).
- Decoder event timestamps are aligned to wall time using a per-device offset; missing timestamps fall back to Date.now (1439947–1440002).
- Variable-format decoder output is JSON under `_decoded`, with commas replaced by pipes (1440002–1440012, 1440190–1440207).
- RSSI threshold filtering applies while selecting discovered peripherals, but already configured peripherals remain selectable below that threshold (651492–651529). GATT Device Info lookup and a custom decoder's connection/start callback are separate operations.

The Bluetooth defaults are RSSI > -70 dBm, scan duration 4 s, Decode Values on and GATT Device Info Off (getters 572627, 572656, 573642 and 573671). The UI explains GATT lookup can briefly connect and interrupt some peripherals (resource 565222). The scan wrapper uses Sticky match mode, Balanced scan mode, AllMatches callback, all supported PHYs and non-legacy scanning (652361–652385).

Static source evidence does not establish physical-device BLE interoperability, battery impact, permissions behavior or complete crash durability. Those remain fixture/device checks.


## 10. Continued source trace: export implementation

The detailed report is [analysis/CONTINUED_EXPORT_IMPLEMENTATION_ANALYSIS.md](analysis/CONTINUED_EXPORT_IMPLEMENTATION_ANALYSIS.md). The machine-readable source excerpts are in [analysis/original-apk-1.71/native-export-smali-trace.txt](analysis/original-apk-1.71/native-export-smali-trace.txt).

The export screen formats do not share one writer. ZIP uses RNZipArchive; JSON, Combined CSV and KML enter the native Android export bridge; XLSX and SQLite are generated in JavaScript. The dispatcher writes a temporary output, checks estimated free space with a 1.5 multiplier, moves completed output to its final path, then writes a separate Tags.csv.

Key findings:
- JSON is one flat array of objects, one per CSV data row, with the source filename as sensor. Normal values stay strings; serviceUUIDs becomes an array and _decoded content is expanded into row properties when it parses. The parser splits literal commas, so quoted commas are unsafe.
- SQLite creates StudyMetadata and Tags tables and one table per stream CSV; Metadata.csv, Tags.csv and manifest.csv are excluded from the dynamic table pass. Annotation.csv is included. Column types come from the first data row; mismatched row widths are skipped.
- XLSX is a genuine SheetJS workbook with one worksheet per CSV, ordered by reverse lexical filename. It silently limits each sheet to 10,000 rows.
- Combined CSV is native time-grid aggregation, not concatenation. It excludes Metadata.csv/Tags.csv/manifest.csv but includes Annotation.csv; its header starts with seconds_elapsed and flattens the data columns after each source's first two time columns. It uses left-closed/right-open BigDecimal bins. Absolute values are taken before aggregation. Numeric policies are min/max/avg/median; categorical policies are first/mode/last. Even-count median chooses the upper central value; mode ties use first encounter. forwardFill carries the previous value.
- KML's native FileFilter uses case-sensitive endsWith("Location.csv"); GPS/network optional location files are not included. The route writer emits a KML 2.2 Route.
- Export generation stages to .tmp and moves successful output into place, with a preflight disk-space estimate ×1.5. Tags.csv is separate from Annotation.csv and Metadata.csv.

Static source does not establish every malformed-file corner case, XLSX duplicate-sheet handling, ZIP ordering or physical-storage atomicity. Those are fixture tests, not claims to infer from a function name.


## 11. Continued source trace: catalogue, naming and network capture

The detailed continuation is [analysis/CONTINUED_CATALOGUE_NETWORK_ANALYSIS.md](analysis/CONTINUED_CATALOGUE_NETWORK_ANALYSIS.md); generated line-numbered evidence is in [analysis/CONTINUED_CATALOGUE_NETWORK_TRACE.md](analysis/CONTINUED_CATALOGUE_NETWORK_TRACE.md).

### Recording catalogue and rename

- Catalogue lookup, update and deletion use the recording `path` as identity, not its title (570366–570437, 570441–570522, 570563–570587).
- `addRecording` rejects a duplicate path (570523–570561).
- Local title/tag edits invalidate `metadataSynced` for ordinary local recordings; backed-up/imported records skip that invalidation path (570391–570423, 570471–570503).
- Renaming updates the title on the existing path. It is not evidence of a folder/file rename.

### Smart Name and cached-name suggestions

- Smart Name defaults enabled; priority defaults to `default` (571176–571233).
- Cached-name suggestions are disabled by default; when enabled, the lookup returns the stored list (573054–573148).
- The cache retains at most 20 entries, newest appended last (573083–573119).
- The rename submit path stores `{name, latitude, longitude}` when a location object is available, then updates the selected recording's title by path (1448393–1448416).
- The full Smart Name geocoding/priority resolution and picker UI flow remain open for further tracing.

### Export naming

- Default filename pattern: `RECORDING_NAME-DATETIME_UTC_FORMATTED` (569238–569255).
- The format list contains ZIP CSV and JSON as non-pro formats; Combined CSV, Excel Sheets, KML and SQLite are marked pro-only (1065603–1065648).
- The filename-pattern list contains 18 entries, built from recording-name, local/UTC date, epoch, device ID, platform and aggregation tokens (1065651–1065723).
- `AGGREGATION_OPTION` includes resampling interval, numerical/categorical grouping, upsampling and an optional absolute-value suffix (1059249–1059323).
- The preset whose ID says `DEVICE_ID-PLATFORM` has a token sequence that omits `PLATFORM` (1065660–1065667). This discrepancy should be preserved as an observation until verified against runtime behavior.
- The separate Custom File Names editor is still not fully traced; the localized string establishes a paid-feature gate, not the editor's complete model or validation semantics (565327).

### Network and Wi-Fi are distinct sensor streams

- Network emits connection type/status, internet reachability, Wi-Fi enabled/expensive flags, SSID/BSSID, signal strength, IP address, frequency, cellular generation and carrier (1457579–1457695).
- The Network dispatcher configures NetInfo with `shouldFetchWiFiSSID: true` (1457858–1457865); default NetInfo configuration starts with it false (647766).
- Wi-Fi is a separate access-point scan stream that calls `reScanAndLoadWifiList()` (1456966). The generic JS dispatcher clamps its interval to at least 31,000 ms (1457844–1457857); this is not evidence that native Android imposes the same interval.
- The HBC Wi-Fi adapter maps each returned AP item, removes its native `timestamp`, and encodes its `SSID`; the common event wrapper emits one `WiFi` event per AP with a generated event time based on `Date.now() * 1,000,000` (1456883–1456937, 1457883–1458008).
- **Potential mismatch to test:** the native bridge resolves a string when `WifiManager.startScan()` returns false, but the HBC adapter treats non-boolean output as an array and calls `.map()` (1456912–1456937). A rate-limited scan may therefore fail during JS normalization instead of producing a normal `WiFi` row; this remains a static-source prediction until tested.
- The nearby `startScan` function is BLE scanning, not Wi-Fi; its error text explicitly identifies BLE (651861–651903).
- Native Wi-Fi scan implementation is now verified in `analysis/original-apk-1.71/native-network-smali-trace.txt`: `RNWifiModule` checks `ACCESS_FINE_LOCATION` and system `location_mode`, calls `WifiManager.startScan()`, registers for `android.net.wifi.SCAN_RESULTS` on successful start, then maps the results to `SSID`, `BSSID`, `capabilities`, `frequency`, `level` and `timestamp`. Empty SSID becomes `(hidden SSID)`. The plugin's startScan-false path resolves a rate-limit explanation string; the native callback rejects only on an exception while reading/converting results (Smali RNWifiModule lines 125–217, 8655–8798; receiver 344–415; converter 2154–2328). The native permission helper checks rather than requests the location permission. The decoded manifest has fine/coarse/background location and Wi-Fi/network state/change permissions, but no `NEARBY_WIFI_DEVICES` declaration.

Static source does not establish physical-device scan interoperability, Android-version permission behavior, or runtime export parity. Those remain runtime/fixture checks.


## 12. Continued source trace: Recording list filters and tag management

The full analysis is [analysis/CONTINUED_CATALOGUE_NETWORK_ANALYSIS.md](analysis/CONTINUED_CATALOGUE_NETWORK_ANALYSIS.md); generated source windows are [analysis/CONTINUED_CATALOGUE_NETWORK_TRACE.md](analysis/CONTINUED_CATALOGUE_NETWORK_TRACE.md).

- The actual local list is `RecordingsScreen` (HBC 1155426 onward). A separate component named `Recordings` around 1359049 belongs to a cloud-upload flow and should not be mistaken for this local catalogue.
- Available tag chips are computed from the tags attached to recording records. The selected tag filter uses `every()`: a recording must contain **all** selected tags (AND semantics), not just any one. No selected tags means no tag restriction (1155611–1155713).
- Tag chips toggle selected-tag membership. Show All clears the selected-tag list (SortByView 1157987–1158124). The empty-list UI distinguishes no recordings from no matches for the selected tags; the count text receives filtered and total counts (1155902–1155924, 1156236–1156243).
- Six sort labels are exposed: newest, oldest, longest duration, shortest duration, name A–Z and name Z–A. The date and name comparators match their labels. The reconstructed HBC's duration branches appear reversed: “Longest” uses ascending duration while “Shortest” uses descending duration (1155714–1155899). Runtime verification is required before deciding whether this is an original-app defect or a decompilation/control-flow artifact.
- Multi-select deletion warns about unbacked-up selected recordings when backup is enabled, then deletes by recording path. The Tags action navigates with selected paths; Export navigates with selected recording objects (1155980–1156209).
- TagsScreen takes one path or a list of paths; multiple paths activate bulk mode. Tag state is derived as full/partial/none depending on how many selected recordings contain a tag (1158811–1159020).
- Adding a tag trims it, ignores empty input, enforces `MAX_TAG_LENGTH`, rejects reserved names via `checkReserved`, and appends it to each selected record only when absent (1159143–1159260).
- In bulk mode, tapping a partial or absent tag adds it to all selected recordings; tapping a full tag removes it from all selected recordings (1159413–1159515). In single-record mode, removal is confirmed with Keep Tag / Delete Tag actions (1159291–1159412).
- There is no global tag registry shown in this flow: tag names and counts are derived from the tags arrays stored on individual recording records.

These findings are static HBC pseudo-source observations. The duration-sort discrepancy, tag edge cases and backup-warning interaction should be validated against original-app runtime fixtures before claiming byte-for-byte behavioral parity.


## 13. Continued source trace: Smart Name priority and export naming gate

The detailed report is [analysis/CONTINUED_CATALOGUE_NETWORK_ANALYSIS.md](analysis/CONTINUED_CATALOGUE_NETWORK_ANALYSIS.md), with generated line-numbered evidence in [analysis/CONTINUED_CATALOGUE_NETWORK_TRACE.md](analysis/CONTINUED_CATALOGUE_NETWORK_TRACE.md).

### Smart Name

- The Settings UI exposes a Smart Name toggle and a priority picker; the toggle defaults to enabled and the priority defaults to `default` (571176–571233; UI around 1184911–1184990).
- The three priority field orders are explicit:
  - Default: `name, street, postalCode, district, city, subregion`.
  - Prefer Street: `street, district, city, subregion`.
  - Prefer City: `city, district, subregion`.
  (1185254–1185269).
- In `gotData`, valid GPS location events (coordinates present and non-NaN) enter a name-resolution branch. Under its closure guards, the app calls `Location.reverseGeocodeAsync` and tests the selected priority fields. Null/missing values, excluded strings, numeric-only strings and empty strings are skipped; a usable candidate is retained (1436080–1436216).
- The preceding injected lookup helper and final application of the selected candidate are not fully resolved from the decompiled closure map. Do not claim that every location fix causes a network geocode or that the candidate is immediately committed as the final title.
- Cached-name entries are written during manual rename as `{name, latitude, longitude}` and the cache is capped at 20; the picker reuse/selection UI remains open for tracing.

### Custom File Names and subscription state

- ExportScreen presents the 18 token-sequence naming presets and token labels; the traced component does not show a free-form token editor.
- If an aggregation token preset is selected with a non-CSV export format, the handler shows an incompatible-naming-pattern alert (1372139–1372303).
- The no-subscription/null-entitlement branch invokes `subscriptionNag` using the Custom File Names title/message; the localized copy says the feature is only available to paying subscribers (resource string around 565327).
- The generic `isPaidSubscriber` helper treats null and literal `free` as unpaid (573191–573214), while the option-row handler checks only for a non-null subscription value (1372247–1372286). Confirm the actual free-tier store representation before treating those gates as equivalent.
- The preset ID `RECORDING_NAME-DATETIME_UTC_FORMATTED-DEVICE_ID-PLATFORM` maps to a token sequence that omits `PLATFORM` (1065660–1065667). Preserve this discrepancy as an observed source inconsistency until runtime verification.

The HBC pseudo-source supports the above selection and field-validation observations. Cached-name UI reuse, actual subscription-state normalization and physical export-path results still require runtime/fixture confirmation.
