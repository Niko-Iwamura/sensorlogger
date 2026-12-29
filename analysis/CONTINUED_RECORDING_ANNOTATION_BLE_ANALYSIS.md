# Continued original-code analysis — checkpointing, recovery, annotations and BLE

**Reference APK:** Sensor Logger 1.71, `com.kelvin.sensorapp`  
**Evidence source:** HBC99 Hermes bundle reconstructed as `analysis/original-apk-1.71/original-app-pseudo.js.gz`.  
**Scope:** local recording lifecycle, annotation events, Orientation reset, ordinary Bluetooth beacon capture.

> **Decompiler caveat:** the line numbers below refer to the reconstructed pseudo-source generated from Hermes bytecode, not original JavaScript. Some registers and closure slots are unresolved. Explicit field names, literal settings, API method names and visible operations are stronger evidence than inferred control flow. Treat this report as a source-navigation and behavior-analysis record, not a byte-for-byte source reconstruction.

## 1. Checkpoint scheduling is two different clocks

The Logger's `runRecordingStart` reads `getCheckpoint`, `getCheckpointHours` and `getCheckpointMode` at source lines **1440555–1440575**.

### Relative mode

When the mode is not the literal `Time of Day`, the code calculates:

```text
checkpointPeriodMs = checkpointHours * 60 * 60 * 1000
```

and registers the checkpoint callback with `setIntervalBg` using that interval (**1440565–1440601**). This is elapsed-time scheduling from the active recording session, not a wall-clock boundary.

### Time of Day mode

For `Time of Day`, `scheduleNext`:
1. Reads the current local `Date.getHours()`.
2. Computes the next hour boundary divisible by the configured number of hours using `floor(currentHour / hours) + 1`.
3. Sets minutes, seconds and milliseconds to zero.
4. If that boundary is less than 10,000 ms away, skips it and targets the following boundary.
5. Schedules one callback; when it fires, it clears that timer, performs the checkpoint, and calls `scheduleNext` again.

Evidence: **1440618–1440712**, especially the hour calculation at **1440641–1440653**, zeroing sub-hour fields at **1440660–1440664**, and 10-second guard at **1440665–1440684**.

The user-visible schedule presets (midnight, midnight/noon, on the hour, and every N hours starting at midnight) should therefore be treated as local wall-clock scheduling choices, not merely aliases for a fixed interval. The code uses local `Date` methods.

## 2. A checkpoint rotates the recording segment

The `checkpoint` function checks the recording state and only invokes the split path while the recorder reports that it is recording (**1441830–1441845**).

The split path has several distinct operations:

- `segmentTitle` pads the segment number to three digits and appends a date-derived title (or the title value supplied through its closure): **1441714–1441751**.
- `splitRecording` adds the current segment path/title to the segment/catalogue state and calls the local `addRecording` operation with the segment metadata and tags: **1441907–1442050**.
- It creates a new directory under the current recording directory with `fs.mkdir`: **1442085–1442126**.
- It calls `checkpointRecording({})` as part of the split sequence: **1442148–1442156**.
- `checkpointRecording` iterates the enabled sensor descriptors, clears the current writer-map entry, and closes any active writer for that sensor. The close call is explicit at **932949–932965** and **933012–933023**.
- `writePerSegmentFiles` uses `Promise.all` to create each `{name, content}` file under the current `curFileDir` with native `fs.createFile(..., 'utf8')`: **1441680–1441712**.

This is a writer boundary and segment rotation, not just a metadata snapshot. The new segment gets newly created per-segment files; active per-sensor writer handles are closed before/around the transition so subsequent data can be written under the new directory.

**Still requiring fixture validation:** exact ordering of the close/create operations as observed by the native filesystem, whether every stream produces a fresh file immediately or lazily on its next event, and exact segment metadata bytes. The decompiler's asynchronous-generator control flow makes some sequencing detail less certain than the literal close/create operations.

## 3. Interrupted-recording recovery reconstructs the catalogue, not CSV contents

`recoverMissingRecordings` begins at **1462225**.

Its visible algorithm is:

1. Filter null file-list entries.
2. Select entries whose type is `directory`, then compare their paths with the paths already present in the recordings catalogue (**1462381–1462421**).
3. For each directory not already represented, list its contents with `fs.ls` (**1462422–1462456**, and the per-directory listing beginning **1462647–1462656**).
4. Continue only if at least one listed filename ends with `.csv` (**1462494–1462512**).
5. Parse the directory name into date/time components, construct a `Date`, compensate for the local timezone offset, and store `toISOString()` as the reconstructed date (**1462490–1462575**).
6. Construct a minimal recording entry with `path`, `date` and an empty `tags` array; merge recovered study metadata where available (**1462560–1462615**).
7. Preserve stream-session information when the recovery context contains a stream session (**1462615–1462634**).
8. Handle a per-directory error locally and log `error with recovery`, rather than abandoning all other directories (**1462465–1462488**).

The state update appends recovered entries to the existing recordings array and clears active `recordingData` / `recordingStream` state (**1462338–1462364**).

A companion `reportInterruptedRecordings` helper reads last-exit reasons and records a warning titled `Recovered interrupted recording`, including recovered paths and exit reasons (**1462804–1462918**).

### What this does *not* prove

This is directory/catalogue recovery. It does **not** show code that scans CSV rows, repairs partial lines, reconstructs missing timestamps, or stitches a broken segment back into a single file. A folder with at least one CSV can be indexed even when the data inside the CSV has not been validated. Do not describe this as sensor-data repair or guaranteed crash-safe recovery.

The rebuild should implement a similar conservative catalogue-discovery path, but separately test the durability and integrity of its own writers after process death. It should not fabricate missing rows or treat “directory recovered” as “all sensor data recovered”.

## 4. Annotation events: press timing and bookmark semantics

The UI resources say: tap a preset to log a timestamped annotation; press and hold controls duration; a custom comment can be associated with the timestamp and duration; leaving the text empty creates a bookmark (**resource string at 565189**).

The component source supports that description:

- `AnnotationButton` wires `onPressIn` / `onPressOut` and sets `delayPressOut: 100`: **1444038–1444075**.
- The panel captures `event.timeStamp` on press-in, then computes `pressOut.timeStamp - pressIn.timeStamp` in milliseconds on release: **1444177–1444207**.
- For a preset with text, it creates `{name: 'annotation', time, values: {text, millisecond_press_duration}}` and converts the event timestamp to nanoseconds by multiplying by 1,000,000: **1444214–1444232**.
- If the button action has no preset text, it opens a prompt with the captured timestamp and duration instead (**1444234–1444241**, UI prompt at **1448691–1448719**).
- Custom submission uses the captured time and duration and emits the same `annotation` event schema: **1448720–1448744**.

**Important serialization behavior:** both preset text and custom text have commas removed with `replaceAll(',', '')` before being passed to `recordNewData` (**1444224–1444231**, **1448735–1448743**). This is lossy normalization; it is not CSV quoting. A rebuild should make an explicit compatibility decision here and test commas in annotation text. It must still correctly CSV-escape the resulting field at file-write time.

The UI explicitly allows empty text as a timestamp-only bookmark. The stored event still uses the annotation schema with a text field; the source UI contract does not require the rebuild to invent a special separate bookmark file.

## 5. Orientation “Set Zero” is a recording-scoped relative transform

The Orientation row exposes the Set Zero action. Its confirmation text says the angle values are zeroed for calibration/mounting, it lasts until the end of the recording, and it does not alter other sensors or previous readings (**resource string at 565189**).

The code provides the transform:

- `captureOrientationOffset` copies `yaw,pitch,roll,qw,qx,qy,qz` from the first Orientation event used as the baseline (**1433159–1433176**).
- The UI action sets a pending flag after the user confirms Set Zero (**1433958–1433993**, especially **1433985–1433989**).
- When the next Orientation event arrives, the callback captures the offset, writes an automatic annotation `Orientation has been reset.` with duration zero, and clears the pending flag (**1436486–1436498**).
- Subsequent Orientation values pass through `applyOrientationOffset` (**1436500–1436511**): yaw, pitch and roll are each current-minus-baseline (**1433179–1433195**), and the quaternion is multiplied by the conjugate of the baseline quaternion (**1433196–1433221**, continuing through the remainder of the function).

This is not a device-wide sensor calibration and must not rewrite earlier rows. It is an app-side, per-recording transform of the Orientation stream. There is a small practical timing nuance: the baseline is taken on the first subsequent Orientation sample after the tap, rather than backdating or modifying the previous sample.

## 6. Bluetooth discovery and recording are separate but connected paths

### Settings and scan policy

The persisted setting getters show these defaults:

| Setting | Default | Evidence |
|---|---|---|
| RSSI threshold | `> -70dBm` | `getRssiThreshold`, **572627–572654** |
| Scanning duration | `4` seconds | `getBluetoothScanningDuration`, **572656–572684** |
| Decode Values | `true` | `getDecodingEnabled`, **573642–573669** |
| GATT Device Info | `Off` | `getGattMode`, **573671–573698** |

The RSSI choices are No Limit, > -70 dBm and > -60 dBm; the GATT choices are Off, During Scan and Always (**1171924–1172054**). The UI explains that GATT Device Info briefly connects to read manufacturer/model, is not required for decoding, and can interrupt data from some peripherals (**565222**). Do not treat this lookup setting as the same thing as a custom decoder's own `start` callback.

The scanning-duration UI text says it controls how long to scan for nearby devices when refreshing the list (**565222**). The retained LoggerScreen render/list helper reads `getRssiThreshold`, parses `getBluetoothScanningDuration` into `_closure1_slot58`, then reads `getDecodingEnabled`. It passes the RSSI-threshold value and decoding flag to `getBluetoothSensors`; the duration is **not** passed to that helper (**1450133–1450150** in `LOCAL_SETTINGS_SIDE_EFFECT_TRACE_1.72.md`).

The discovery button callback passes `_closure1_slot58` as public `startScan(a3)`, the **fourth explicit argument** (**1451496–1451511**; second callback **1451671–1451686**). The raw HBC caller has a leading undefined receiver before its seven explicit values; do not count that receiver as an explicit argument. The normal recording coordinator uses a separate `startScan` call whose `a3` value is literal **0** (**1442258–1442262**). Its later `_env_r59_slot30` argument is the captured object accessed via `.FUSION_CATEGORIES` (**1442028**, **1442839–1442842**); it is not the scan-duration number.

The shared `BleManager.startScan(a0, a1, a2, a3, a4, a5)` wrapper receives the discovery duration as formal argument `a3`. The async wrapper has a lowered/hidden receiver; the initial undefined in the caller is that receiver, while the subsequent values are the explicit arguments. Raw HBC proves the generator copies explicit `a0`–`a5` to environment slots 0–5, and the nested generator copies those slots one-to-one; nested slot 3 is passed to `bleScan(a0)`. Thus `startScan(a3) → bleScan(a0)` is statically closed (see [the raw-HBC alias audit](BLE_SCAN_DURATION_RAW_HBC_ALIAS_AUDIT_1.72.md)). The helper calls native `scan([], a0, true, options)`, so the saved duration reaches native `scan` argument 2. Exact 1.72 Smali now closes the timeout contract: the bridge accepts a `double`, truncates it to an integer, and positive values schedule a timeout in whole seconds followed by a generation-checked UI-thread stop; zero/negative skips automatic stop. The native implementation and source windows are retained in [BLE_NATIVE_SCAN_TIMEOUT_1.72.md](BLE_NATIVE_SCAN_TIMEOUT_1.72.md). The value is not a sensor sample period.

The native scan wrapper sets `matchMode: Sticky`, `scanMode: Balanced`, `callbackType: AllMatches`, `phy: ALL_SUPPORTED`, and `legacy: false` (**652361–652385**). Its options object contains no scan-duration field; duration is supplied separately as native `scan` argument 2 and its seconds/auto-stop behavior is established by the retained 1.72 native Smali.

### Peripheral selection

`getBluetoothSensors` merges currently discovered peripherals with already configured peripherals and filters by strict `rssi > threshold`; an already configured peripheral remains available even if its current RSSI is below the threshold (**651492–651529**). When Decode Values is on, it tries to find a decoder for a peripheral when the device is connectable or exposes manufacturer/service data (**651587–651612**). Custom-decoder peripherals sort ahead of non-decoded peripherals; each group is then sorted by RSSI descending, with missing RSSI treated as very weak (**651627–651670**). The displayed signal-strength bucket is only UI presentation (**651769–651797**).

The practical implication is that the threshold is a discovery/selection filter, not evidence of a universal per-row RSSI cutoff in the recorder. Preserve the configured-device exception.

### Recorded streams and time alignment

When a Bluetooth peripheral is enabled for recording, the descriptor assembly:

- creates a raw per-device stream named `bluetooth-<MAC>` with the MAC normalized to lowercase and colons removed (**1440235–1440252**);
- adds a separate `BluetoothMetadata` descriptor with `sampleFrequencyMs: 0`, indicating an event-driven metadata source rather than a 0-ms periodic sensor (**1439836–1439900**);
- creates decoder-specific sources named `bluetooth-data-<decoderName>-<MAC>` (**1439822–1439832**, **1439981–1440002**, **1440202–1440217**).

The metadata event is timestamped using `Date.now() * 1,000,000` and contains `id,name,localName,isConnectable,serviceUUIDs,manufacturer,model`; manufacturer/model strings are sanitized before recording (**1440050–1440118**). The state suppresses repeats after the initial metadata event, but allows an update when additional device info becomes available (**1440068–1440094**).

For decoder streaming, the callback caches a per-device offset on first event:

```text
offset = Date.now() - event.timestamp
recordedTimeNs = (event.timestamp + offset) * 1_000_000
```

If the peripheral event has no timestamp, it uses `Date.now()` (**1439947–1440002**). This converts device-relative event timestamps into the wall-clock time expected by the recording timeline while retaining event timing thereafter.

A decoder's `start` function can initiate a peripheral connection and receive a data callback (**1439907–1439950**). Its `advertisementDecode` function is invoked when present for advertisement/manufacturer/service data (**1440137–1440200**). If the decoder declares `variableFormat`, output is JSON-stringified into a `_decoded` field and commas are replaced by pipes (**1440002–1440012**, **1440190–1440207**). Otherwise the decoder's structured values are written directly.

**Rebuild implications:** do not implement Bluetooth as just a scan-results CSV. There are three distinct recording surfaces (raw per-peripheral values, metadata, optional decoded values), and event timestamps need a consistent wall-clock conversion. GATT metadata lookup and decoder-driven connections must remain separate settings/operations.

## 7. Remaining validation work

Static code evidence has closed several questions, but not every operational edge:

- Compare checkpoint segment boundaries and file bytes against a real 1.71 recording fixture in both modes.
- Kill the original app during active recording and inspect all resulting directory/CSV tails to establish actual crash durability; source code alone does not establish it.
- Validate folder-date parsing under multiple device time zones and daylight-saving transitions.
- Verify annotation text behavior for commas, empty text, long holds, and repeated taps.
- Compare Orientation offsets against known quaternion fixtures, especially angle wrapping and singularities.
- Capture BLE traces from a supported peripheral, a raw-only peripheral, a decoder with advertisement data, and a decoder with streamed data; test disappearing peripherals and missing event timestamps.
- Confirm native GATT behavior, permission denial and Android-version compatibility against the APK's manifest and device behavior.

## 8. Reproducible source navigation

The source archive is `analysis/original-apk-1.71/original-app-pseudo.js.gz` on this branch. The source-line references in this report refer to its decompressed pseudo-source output. Related anchors:

| Function / operation | Pseudo-source line |
|---|---:|
| `runRecordingStart` | 1438578 |
| checkpoint settings/scheduler | 1440555–1440712 |
| `writePerSegmentFiles` | 1441680 |
| `segmentTitle` | 1441714 |
| `checkpoint` | 1441752 |
| `splitRecording` | 1441907 |
| `recoverMissingRecordings` | 1462225 |
| `reportInterruptedRecordings` | 1462804 |
| `captureOrientationOffset` | 1433159 |
| `applyOrientationOffset` | 1433179 |
| `AnnotationPanel` / press timing | 1444088–1444232 |
| `getBluetoothSensors` | 651483 |
| `bleScan` | 652361 |
| Bluetooth recorder path | 1439822–1440252 |
