# Continued original-code analysis — checkpointing, recovery, annotations and Bluetooth

**Reference APK:** Sensor Logger 1.71 (`com.kelvin.sensorapp`)  
**Rebuild:** Sensor Logger 3.1 (`com.zcode.sensorlogger`)  
**Primary evidence:** reconstructed Hermes/HBC99 pseudo-source from the original APK, indexed in the original-analysis branch at [CONTINUED_RECORDING_TRACE.md](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/CONTINUED_RECORDING_TRACE.md). The readable source-oriented report is [CONTINUED_RECORDING_ANNOTATION_BLE_ANALYSIS.md](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/CONTINUED_RECORDING_ANNOTATION_BLE_ANALYSIS.md).

> **Decompiler caveat:** the line numbers below refer to reconstructed pseudo-source, not original JavaScript. Some registers and closure slots are unresolved. Literal fields, settings and API calls are stronger evidence than guessed control flow. This is not a byte-for-byte reconstruction.

## 1. Checkpoint scheduling uses two different clocks

The Logger's `runRecordingStart` reads `getCheckpoint`, `getCheckpointHours` and `getCheckpointMode` at source lines **1440555–1440575**.

### Relative mode

When mode is not the literal `Time of Day`, the code calculates:

```text
checkpointPeriodMs = checkpointHours * 60 * 60 * 1000
```

It registers a background-capable interval callback using that period (**1440565–1440601**). This is elapsed-time scheduling from the active recording session.

### Time of Day mode

For `Time of Day`, the `scheduleNext` function:
1. Reads current local `Date.getHours()`.
2. Computes the next multiple-of-hours boundary using `floor(currentHour / hours) + 1`.
3. Sets minutes, seconds and milliseconds to zero.
4. If the boundary is less than 10,000 ms away, skips it and targets the following boundary.
5. Schedules one callback; when it fires, it clears the old timer, performs a checkpoint and schedules the next boundary.

Evidence: **1440618–1440712**, notably the hour calculation at **1440641–1440653**, clearing sub-hour fields at **1440660–1440664**, and 10-second guard at **1440665–1440684**. It uses local Date methods, so these are local wall-clock schedules. The existing UI presets (midnight, midnight/noon, hourly, every N hours starting at midnight) are not aliases for a fixed elapsed interval.

## 2. A checkpoint rotates recording segments and closes writers

The `checkpoint` path checks recording state and invokes the split path only while the recorder reports that it is recording (**1441830–1441845**).

The split operation:
- Builds a three-digit segment title with a date-derived suffix in `segmentTitle` (**1441714–1441751**).
- Adds the current segment path/title to segment/catalogue state and calls local `addRecording` with segment metadata and tags (**1441907–1442050**).
- Creates the next directory below the current recording directory via native `fs.mkdir` (**1442085–1442126**).
- Calls `checkpointRecording({})` as part of the transition (**1442148–1442156**).
- `checkpointRecording` iterates enabled sensor descriptors, clears the active writer-map entry, and closes any active writer (**932949–932965**, **933012–933023**).
- `writePerSegmentFiles` iterates `{name, content}` records and creates local UTF-8 files below `curFileDir` using native `fs.createFile` (**1441680–1441712**).

This is a writer boundary/segment rotation, not merely a metadata snapshot. Active per-sensor writers are closed around the transition and the next segment is written under a new directory.

**Still fixture-dependent:** precise native filesystem ordering, whether each new stream file is created immediately or lazily on its next event, and exact segment metadata bytes. Async-generator reconstruction leaves some sequence detail at medium confidence.

## 3. Interrupted-recording recovery rebuilds the catalogue, not CSV contents

`recoverMissingRecordings` begins at **1462225**. Its visible behavior:

1. Filters null file-list entries, selects directories, and compares directory paths with the existing recording catalogue (**1462381–1462421**).
2. Lists each unindexed directory through `fs.ls` (**1462422–1462456**, and **1462647–1462656**).
3. Includes the directory only when at least one entry ends in `.csv` (**1462494–1462512**).
4. Parses the directory basename into date/time parts, constructs a Date, compensates for the local timezone offset and stores `toISOString()` (**1462490–1462575**).
5. Constructs a minimal recording entry with `path`, `date` and `tags: []`, merging recovered study metadata where available (**1462560–1462615**).
6. Preserves stream-session data when the recovery context provides it (**1462615–1462634**).
7. Handles per-directory exceptions locally and logs `error with recovery` (**1462465–1462488**).

It appends recovered entries to the catalogue and clears active `recordingData` / `recordingStream` state (**1462338–1462364**). A companion `reportInterruptedRecordings` helper reads last-exit reasons and records a warning titled `Recovered interrupted recording` with recovered paths and exit reasons (**1462804–1462918**).

**This is directory/catalogue recovery, not data repair.** The visible source does not scan CSV rows, repair truncated lines, recreate missing timestamps or stitch segment data. A directory with one CSV can be rediscovered even though the integrity of its contents remains unknown. The rebuild should implement conservative catalogue discovery separately from its own writer durability/recovery tests.

## 4. Annotation events preserve press timing, with a notable text normalization

The UI resources say tap a preset to log a timestamped annotation; press-and-hold controls duration; leaving custom text empty bookmarks the timestamp (**565189**).

The component source shows:
- `AnnotationButton` wires `onPressIn` / `onPressOut`, with `delayPressOut: 100` (**1444038–1444075**).
- The panel captures `event.timeStamp` on press-in, then computes `pressOut.timeStamp - pressIn.timeStamp` in milliseconds (**1444177–1444207**).
- Preset text emits `{name: 'annotation', time, values: {text, millisecond_press_duration}}`; the event timestamp is multiplied by 1,000,000 to convert milliseconds to nanoseconds (**1444214–1444232**).
- With no preset text, a prompt is opened and receives the captured timestamp/duration (**1444234–1444241**, prompt configuration **1448691–1448719**).
- Custom submission emits the same event shape with the stored timestamp and press duration (**1448720–1448744**).

**Text normalization:** both preset and custom event paths remove commas with `replaceAll(',', '')` before calling `recordNewData` (**1444224–1444231**, **1448735–1448743**). This is lossy normalization, not CSV quoting. The rebuild should explicitly decide whether to match it, test commas, and still perform proper CSV escaping at write time. Empty custom text is supported as a timestamp-only bookmark marker; it remains an annotation event, separate from recording-level tags.

## 5. Orientation Set Zero is a recording-scoped relative transform

The Orientation UI description says Set Zero establishes a zero angle for calibration/mounting, lasts until the end of the recording, and does not change other sensors or prior readings (**565189**).

The code shows:
- `captureOrientationOffset` copies `yaw,pitch,roll,qw,qx,qy,qz` from the first Orientation event used as the baseline (**1433159–1433176**).
- The user action confirms Set Zero and sets a pending flag (**1433958–1433993**, flag set at **1433985–1433989**).
- The next Orientation event captures the baseline, records automatic annotation `Orientation has been reset.` with duration zero, and clears the pending flag (**1436486–1436498**).
- Future Orientation samples use `applyOrientationOffset` (**1436500–1436511**): Euler yaw/pitch/roll are current-minus-baseline (**1433179–1433195**); quaternion output is current quaternion multiplied by the conjugate of the baseline quaternion (**1433196–1433221**, continuing to around **1433260**).

This is not device calibration and does not rewrite earlier samples. It is an app-side, per-recording Orientation transform. The baseline is the first subsequent Orientation sample after the tap, not a backdated value from the moment the user tapped.

## 6. Bluetooth discovery and recording are related but separate

### Persisted settings and discovery filter

The recovered getters show:

| Setting | Default | Evidence |
|---|---:|---|
| RSSI threshold | `> -70dBm` | `getRssiThreshold`, **572627–572654** |
| Scanning duration | `4` seconds | `getBluetoothScanningDuration`, **572656–572684** |
| Decode Values | `true` | `getDecodingEnabled`, **573642–573669** |
| GATT Device Info | `Off` | `getGattMode`, **573671–573698** |

RSSI choices are No Limit, > -70 dBm and > -60 dBm; GATT choices are Off, During Scan, Always (**1171924–1172054**). The UI says GATT lookup briefly connects to read manufacturer/model, is not required for decoding, and can interrupt data from some peripherals (**565222**). The scan-duration text says how long to scan for nearby devices when refreshing the device list. The recording-start path also reads these settings (**1448157–1448170**), but scan duration is not the per-device stream sample rate.

The native scan wrapper sets `matchMode: Sticky`, `scanMode: Balanced`, `callbackType: AllMatches`, `phy: ALL_SUPPORTED`, `legacy: false` (**652361–652385**).

`getBluetoothSensors` merges discovered peripherals with already configured peripherals, filtering by strict `rssi > threshold`; a configured peripheral remains available even if its current RSSI is below the threshold (**651492–651529**). When Decode Values is on, it tries to find a decoder for a peripheral when the device is connectable or exposes manufacturer/service data (**651587–651612**). Custom-decoder matches sort ahead of non-decoded peripherals, each group by RSSI descending; missing RSSI is treated as very weak (**651627–651670**). The UI signal bucket is display-only (**651769–651797**).

**Correction to a tempting interpretation:** this threshold is part of peripheral discovery/selection, with a configured-device exception. It is not evidence of a universal JavaScript per-row RSSI filter inside the recorder.

### Three recording surfaces

When a peripheral is enabled, the descriptor assembly creates:

1. **Raw per-peripheral stream:** `bluetooth-<lowercase MAC without colons>` (**1440235–1440252**).
2. **Metadata stream:** `BluetoothMetadata`, descriptor period `0` (**1439836–1439900**). Treat this as event-driven metadata, not a 0-ms periodic acquisition loop.
3. **Decoder-specific stream:** `bluetooth-data-<decoderName>-<lowercase MAC without colons>` (**1439822–1439832**, **1439981–1440002**, **1440202–1440217**).

The metadata event uses `Date.now() * 1,000,000` and fields `id,name,localName,isConnectable,serviceUUIDs,manufacturer,model`; manufacturer/model strings are sanitized before recording (**1440050–1440118**). It is de-duplicated after the initial metadata event, with a later update when additional device info becomes available (**1440068–1440094**).

A custom decoder's `start` method can connect to a peripheral and receive a data callback (**1439907–1439950**); its `advertisementDecode` handles advertisement/manufacturer/service data (**1440137–1440200**). This decoder-driven connection is distinct from the optional GATT Device Info lookup.

### Peripheral event clock alignment and decoder values

For streamed decoder events, the first device callback caches:

```text
offset = Date.now() - event.timestamp
recordedTimeNs = (event.timestamp + offset) * 1_000_000
```

Later events use that same per-device offset. If an event has no timestamp, the callback uses `Date.now()` (**1439947–1440002**). This aligns peripheral-relative event timestamps to the recorder wall clock while retaining event timing after the first callback.

If the decoder declares `variableFormat`, values are JSON-stringified into a `_decoded` field and commas are replaced with pipes (**1440002–1440012**, **1440190–1440207**). Otherwise structured decoder values pass through.

**Rebuild implication:** BLE must not be implemented as only a scan-results CSV. There are raw per-device values, metadata events and optional decoder-specific values; these have different clocks, semantics and setup paths. Decode Values, RSSI selection, scan duration, GATT lookup and stream sample period are separate concerns.

## 7. Remaining validation, not code-analysis gaps

Static analysis closes the source-level behavior above, but operational validation remains:
- Compare checkpoint segment boundaries/file bytes against real 1.71 recordings in both modes.
- Kill the original during recording and inspect resulting CSV tails to establish actual crash durability.
- Validate folder date parsing across timezones and DST changes.
- Test annotation comma normalization, empty text, long holds and repeated taps.
- Compare Orientation offsets against known quaternion fixtures, including wrapping/singularities.
- Capture BLE traces from raw-only, connectable and custom-decoder peripherals, including missing timestamps and disappearing devices.
- Confirm native GATT behavior, permission denial and Android-version compatibility against the APK manifest and physical devices.

Do not turn those fixture/device requirements into claims about behavior already proved by static code.

## 8. Source anchors

All line numbers are in the decompressed pseudo-source from the HBC99 original APK bundle.

| Function / operation | Source lines |
|---|---:|
| `runRecordingStart` | 1438578 |
| Checkpoint scheduler | 1440555–1440712 |
| `writePerSegmentFiles` | 1441680 |
| `segmentTitle` | 1441714 |
| `checkpoint` | 1441752 |
| `splitRecording` | 1441907 |
| `recoverMissingRecordings` | 1462225 |
| `reportInterruptedRecordings` | 1462804 |
| `captureOrientationOffset` / `applyOrientationOffset` | 1433159 / 1433179 |
| Annotation press timing | 1444038–1444232 |
| `getBluetoothSensors` | 651483 |
| `bleScan` | 652361 |
| BLE recording setup | 1439822–1440252 |
