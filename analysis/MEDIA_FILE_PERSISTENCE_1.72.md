# Sensor Logger Android 1.72 — local media persistence contract

**Target:** original Sensor Logger Android 1.72 only  
**Branch:** inspect-original-apks  
**Scope:** local camera photos/videos, microphone media, metering CSV, checkpoint interaction and interrupted-media recovery  
**Evidence:** retained 1.72 Hermes pseudo-source, Android Smali and an original 1.72 export artifact  
**Runtime validation:** no controlled device or failure-injection test was run

This report documents media persistence separately from ordinary sensor CSV writers. Camera and microphone media are written through temporary-file / recorder APIs and then moved into the recording directory. The microphone dBFS stream is a separate event stream and does not contain the actual audio data.

## 1. Export fixture: observed directory layout

The source evidence was compared against the recursively extracted original export artifact:

- Repository: `Niko-Iwamura/wlan.scan`
- Actions run: [51632819567](https://github.com/Niko-Iwamura/wlan.scan/actions/runs/51632819567)
- Artifact: `original-sensorlogger-exports-inspection-recursive`
- Artifact ID: `17786572741`
- Artifact SHA-256: `f09c9c8f2bc3910c6605cbfac5d8edb3f72ee7b4b8ea0168868ae578a43d5844`

The complete supplied recording directory contains:

| Entry | Count | Observed shape |
|---|---:|---|
| Root-level CSV files | 25 | One per populated/configured stream plus Metadata.csv |
| `Camera/` JPEGs | 6 | `Camera/<millisecond-like timestamp>.jpg` |
| `Microphone.mp4` | 1 | MP4 container |
| `Microphone.csv` | 1 of the root CSVs | Separate dBFS metering events |

The six JPEG filenames are timestamp-shaped (for example `1798028921459.jpg`); each file begins with the JPEG SOI signature `FF D8 FF`. The MP4 begins with an ISO Base Media File Format `ftyp` box and `mp42` brand. The inventory establishes that the exported recording contains actual media files, not merely media-related metadata.

This is one real export fixture. It does not prove all capture modes, all failure paths, or media behavior across checkpoints.

## 2. Microphone: two distinct outputs

### 2.1 Native MediaRecorder preparation

The original uses the native Expo Audio recorder module, not an ordinary CSV stream, to capture the audio file.

Relevant 1.72 Smali anchors:

| Operation | Native method / Smali lines |
|---|---|
| Prepare recorder | `prepareAudioRecorder(ReadableMap, Promise)`, 10339–11073 |
| Start recorder | `startAudioRecording`, 12321–12563 |
| Pause recorder | `pauseAudioRecording`, 10209–10338 |
| Stop recorder | `stopAudioRecording`, 13133–13325 |
| Remove/release recorder | `removeAudioRecorder`, 6336–6440 |
| Duration query | `getAudioRecorderDurationMillis`, 4050–4112 |
| Metering query | `getAudioRecorderLevels`, 4145–4208 |

Preparation behavior:

1. Requires `android.permission.RECORD_AUDIO`; missing permission rejects with `E_MISSING_PERMISSION`.
2. Removes/releases a previously held recorder before creating another.
3. Requires the options map to provide an output format and audio encoder; otherwise rejects with `E_AUDIO_RECORDERNOTCREATED`.
4. Defaults the extension to `.mp4`.
5. Generates a random `recording-<UUID><extension>` filename beneath `Context.getCacheDir()/Audio`.
6. Sets the audio source, output format and encoder; optional sample rate, channel count and bitrate are applied when supplied.
7. Calls `setOutputFile`, installs native error/info listeners, then calls `prepare()`.
8. Retains the MediaRecorder and temporary path, and returns a `file://` URI/status to JS.

The recovered default JS recording options near HBC 935284–935299 are MP4/AAC, 48,000 Hz, two channels and 128,000 bit/s. Quality presets can choose LOW_QUALITY or HIGH_QUALITY.

If native `prepare()` fails, the module releases the recorder, clears its retained path and rejects. This method does not prove the failed temporary file is always deleted.

### 2.2 Start, pause, stop and duration

The native start path checks permission and prepared-recorder state. It calls `MediaRecorder.resume()` when paused; otherwise `start()`. A successful start records `SystemClock.elapsedRealtime()`, and marks the recorder active.

Pause invokes `MediaRecorder.pause()`, sets paused state and accumulates elapsed duration. The duration calculation is monotonic-clock based:

    durationMs =
        accumulatedDurationMs
        + (elapsedRealtimeNow - uptimeOfLastStart) when recording

It is not derived from wall-clock time.

Stop invokes `MediaRecorder.stop()`. On success, it accumulates duration and clears recording/paused flags, but retains the recorder object and temporary path for subsequent handling. A stop exception clears those flags and rejects with `E_AUDIO_RECORDINGSTOP`.

`removeAudioRecorder()` removes listeners, attempts stop (swallowing RuntimeException), releases the recorder, clears recorder/path/error state and resets duration. That native helper does not itself guarantee deletion of the temporary file.

### 2.3 Metering is not the audio file

When metering is enabled and recording is active, the native amplitude is converted as:

    dBFS = (int)(20 * log10(getMaxAmplitude() / 32767.0))

Zero amplitude, disabled metering, non-recording state or a caught exception returns `-160`.

HBC `onRecordingUpdate` (931468–931524) emits a sensor event:

    { name: "microphone",
      time: Date.now() * 1e6,
      values: { dBFS: status.metering } }

That event goes through the normal source event pipeline and becomes `Microphone.csv`. The actual audio is a separate media file moved into `Microphone.mp4` (or its selected extension).

**Therefore:** `Microphone.csv` is a loudness timeline. It is not the audio recording and it cannot be used to reconstruct the audio.

## 3. Microphone temporary file → recording directory

HBC anchors:

- `getAudioPaths(uri)`: 931255–931295.
- `setupAudioInner`: 931888–932253.
- `stopAudio`: 932254–932555.
- `onRecordingUpdate`: 931468–931524.
- checkpoint caller: 933604–934029.

`getAudioPaths` strips a leading `file://`, extracts the extension, and constructs:

    <recordings document root>/<curFileDir>/Microphone.<extension>

The recording engine checks whether an enabled descriptor has the exact name `Microphone`. If so, and the active Expo Recording URI is non-null, checkpoint calls:

    stopAudio({ keepSessionActive: true })

The audio-specific stop path gets the temporary URI and final path, then calls `stopAndUnloadAsync({ keepSessionActive })`.

Recovered file-retention controls:

- `audioFileEnabled = (quality !== "disable")`.
- `discardAudio = false` is hardcoded in the recovered setup path.
- HIGH_QUALITY is selected only when `quality === "lossless"`; every other value, including `"disable"`, chooses LOW_QUALITY.
- If `audioFileEnabled` is true, the temporary URI is moved to `Microphone.<extension>` using `fs.mv(uri, finalPath)`.
- Otherwise, if `discardAudio` is false, the temporary URI is removed with `fs.unlink(uri)`.

Thus `quality="disable"` does **not** mean that the recorder is never prepared. The source still initializes the LOW_QUALITY recorder path for metering, then removes the resulting media file when stopping. `keepSessionActive` is an Expo audio-session option, not the file-retention switch.

The move/unlink operation is inside a catch/report path. There is no proven fallback that preserves or relocates the file if the move fails.

### Checkpoint consequence — corrected raw-HBC state-machine trace

The controlling state-machine proof is in [MICROPHONE_CHECKPOINT_PERSISTENCE_1.72.md](MICROPHONE_CHECKPOINT_PERSISTENCE_1.72.md), especially HBC Function #34603 and its normal state-3 Promise-fulfillment continuation. The active-Microphone route is not terminal after `setupAudio`:

1. If an active `Audio.Recording` URI exists, checkpoint calls `stopAudio({keepSessionActive:true})`. That finalizes the current temporary media file to `<recordingsRoot>/<old-curFileDir>/Microphone.<extension>` when audio retention is enabled.
2. It searches `enabledSensors` for the exact Microphone descriptor. If found, it calls the serialized `setupAudio(microphoneDescriptor)` wrapper to prepare/start the next audio interval and yields that Promise.
3. On normal Promise fulfillment, generator state 3 resumes through the ordinary continuation at HBC `0x00ee–0x00f2 → 0x025a`. It calls `getRecordingMeta()`, then `makeCurFileDir(new Date())`, which advances `curFileDir`.
4. The resumed checkpoint then reaches the shared per-source CSV `Promise.all` rotation and the common `rewriteMetadata` / Checkpoint completion leg.

The no-active-audio branch and the active-audio branch therefore both reach the same successful CSV-writer rotation and metadata rewrite. The active branch adds audio stop/reinitialization before that continuation; it does not bypass CSV rotation.

The audio file is moved into the directory that was current before the advance. The next interval is finalized under the newly current directory on the next checkpoint or final stop. Thus normal successful checkpoints use distinct full paths even though the basename repeats as `Microphone.mp4`.

Native `fs.mv` still deletes an existing destination before rename. Replacing an earlier MP4 remains possible if a failure/retry or duplicate execution reuses the same full destination path, but the normal successful state machine does not do that. Keep that conditional collision/failure fixture distinct from the ordinary checkpoint path.

Runtime file-hash/playability, move-failure and crash-window fixtures remain necessary; static state-machine proof does not establish that each resulting MP4 is playable or durable.

## 4. Camera: photo/video files are local media, not CSV rows

Relevant 1.72 native API Smali anchors:

| Operation | Class method / Smali lines |
|---|---|
| Start video | `CameraViewModule.startRecording`, 2640–2770 |
| Stop video | `CameraViewModule.stopRecording`, 2771–2840 |
| Cancel video | `CameraViewModule.cancelRecording`, 1823–1892 |
| Pause/resume video | 2382–2443 / 2570–2639 |
| Take photo | `CameraViewModule.takePhoto`, 2841–2973 |
| Take snapshot | `CameraViewModule.takeSnapshot`, 2974 onward |

### 4.1 Photo persistence path

HBC photo flow: approximately 1447925–1448145.

The callback receives a temporary photo URI/path and strips `file://` for filesystem operations. It contains separate remote-publishing and local-file branches. The remote branch reads the temporary file as base64 for configured HTTP Push/MQTT/Stream features; those remote features are outside the local rebuild scope.

In the local branch, the raw HBC contains both an `fs.mv` and an `fs.unlink` edge. The Boolean reduction below shows that the unlink edge is contradictory under the app's normal stable settings objects; the reachable local path is `fs.mv` to `<current recording directory>/Camera/<timestamp>.jpg`.

The “Skip Writing” switch is not a standalone Camera preference. The Settings UI writes a `skip` field into the transport configuration object:

- MQTT settings: the switch handler copies the current MQTT object, assigns `skip = value`, and calls `setMqtt(...)` (pseudo-source 1179152–1179168). The switch value is read from the MQTT object's `skip` field.
- HTTP Push settings: the corresponding handler assigns `skip = value` and calls `setHttpPush(...)` (pseudo-source 1180312–1180328); the switch value is read from the HTTP Push object's `skip` field at 1180369.

The LoggerScreen camera callback captures the HTTP Push, MQTT and Stream settings objects from `getHttpPush`, `getMqtt` and `getStream` (component HBC #21628, environment slots 30–32; assignments at function-relative offsets `0x0702`, `0x0711`, `0x0720`). Its photo post-processing generator is HBC function **#38127** at `0x00900784` (681 bytes). That function:

1. Strips `file://` from the temporary photo path (relative offsets `0x00b7–0x00cf`).
2. Reads the configured `sendPhotos` flags from the HTTP Push/MQTT objects and, behind an outer-environment guard, the Stream object (`0x00d3–0x0108`). When the remote photo-send branch is selected, it reads the file as base64 and returns the image payload with width/height (`0x022e–0x0269`).
3. Computes a nominal local-unlink predicate from HTTP Push `enabled`, `skip`, `sendPhotos` and the guarded MQTT `skip`/`sendPhotos` values (relative offsets `0x010b–0x014a)); the Stream and MQTT guards read outer module-environment slots 134 and 129 respectively.
4. At the raw branch level, a true predicate calls `fs.unlink(tempPath)` at `0x0205–0x0214`; false calls `fs.mv(tempPath, recordingRoot/curFileDir/Camera/<timestamp>.jpg)` at `0x017f–0x01c6`. Section 4.1.1 demonstrates why the unlink predicate cannot be true on the local-file branch for ordinary stable settings objects.

### 4.1.1 Raw-HBC Boolean reduction: the local unlink edge is contradictory

The branch can be simplified from the actual instructions, rather than treating the optional guards as an unexplained truth table.

Define:

```text
R = HTTP.sendPhotos
    OR MQTT.sendPhotos
    OR (streamSubscriptionHandle != null AND Stream.sendPhotos)

U = (HTTP.enabled AND HTTP.skip AND HTTP.sendPhotos)
    OR (mqttPushTopicActive AND MQTT.skip AND MQTT.sendPhotos)
```

The two guard values are not arbitrary feature booleans:

- The Stream guard is the non-null value returned by the Stream-provider status subscription registered by `runRecordingStart`. Raw HBC Function #35908 at `0x008aa77d`, relative offsets `0x151c–0x1544`, loads `createStream`, obtains `getStream()`, creates callback #38111, invokes `createStream(streamState, callback)`, then stores the returned handle into the parent environment slot 134 at `0x1544`. The photo callback reads that same slot as its guard. The start diagnostic separately records whether slot 134 is non-null as its `stream` flag. If the subscription handle is absent, the Stream `sendPhotos` property is not read.
- The MQTT guard is closure slot 129, written by `mqttPushData` HBC Function **#21606** at `0x006b89c4`. Its body sets the slot false at relative `0x001b–0x001d`, computes the effective topic from the configured topic plus `${deviceId}`, `${sessionId}` and `${userId}` substitutions at `0x0133–0x0180`, then sets the slot true only if `enabled === true` and the resulting topic is non-null at `0x0184–0x0191`. The same path adds the `Skip Writes` extra tag when MQTT `skip` is true (`0x0195–0x01b1`). This guard indicates an active configured MQTT push topic; it is not the top-level MQTT enabled field alone.

HBC Function #38127 at `0x00900784` implements these in this order:

| Function-relative offsets | Raw instruction behavior | Consequence |
|---|---|---|
| `0x00d3–0x0108` | Read HTTP `sendPhotos`; if false read MQTT `sendPhotos`; if still false, check outer Stream-context slot 134 and then Stream `sendPhotos`. | Compute `R`. |
| `0x010b–0x014a` | Compute HTTP enabled/skip/sendPhotos condition; if not true, check outer MQTT guard slot 129, MQTT skip and MQTT sendPhotos. | Compute `U`. |
| `0x0150` | `JmpTrueLong` on `R` to `0x022e`. | When any provider sends photos, read the temporary image as base64 and return the remote payload. The local move/unlink block is skipped. |
| `0x0179–0x020f` | When `R` is false, branch on `U`: true calls `fs.unlink(tempPath)`; false calls `fs.mv(tempPath, recordingRoot/curFileDir/Camera/<timestamp>.jpg)`. | This is the local file-persistence block. |

There is a Boolean contradiction in the local unlink condition:

- Reaching the local file-operation block requires `R == false`.
- Since `R` includes both `HTTP.sendPhotos` and `MQTT.sendPhotos`, `R == false` implies both are false.
- But `U` can only be true through HTTP or MQTT, and each disjunct explicitly requires the corresponding same provider's `sendPhotos` to be true.
- Stream `sendPhotos` can make `R` true and select the base64 branch, but Stream does not participate in `U`.

Therefore, for ordinary stable settings objects, **`R == false` implies `U == false`**. The `fs.unlink` edge at `0x0205–0x0214` is unreachable under the captured configuration values; the local branch proceeds to `fs.mv` at `0x017f–0x01c6`. No `await`, callback or state mutation occurs between reading `R` and computing `U` that would ordinarily change those plain settings fields.

This is stronger than the previous “Skip Writing participates” interpretation: the `skip` reads are present in bytecode, but their unlink outcome is gated by a condition that has already routed those same `sendPhotos` configurations away from the local file block. Treat the unlink block as **statically dead/contradictory for the normal object model**, not as evidence that enabling Skip Writing deletes local Camera photos.

**Confidence boundary:** this conclusion assumes the settings values are ordinary stable objects as created by the app's settings/state layer. It does not claim a runtime test of exotic mutation/proxy behavior, nor does it prove every possible error/cancel path. The raw HBC branch structure itself is direct evidence.

For the local-only rebuild, persist captured photos beneath `Camera/` by default. Remote base64 upload and transport-specific skip-writing behavior are outside the local rebuild contract; do not let an omitted remote service accidentally suppress local Camera persistence.

### 4.2 Video persistence path

HBC video flow: approximately 1448463–1448540.

The JS layer starts CameraView video capture as MP4. On completion it:

1. Uses `firstFrameTimestampMs` when present; otherwise uses the captured start time.
2. Adds `offsetNs / 1,000,000` when a recording offset is available.
3. Strips `file://` from the returned path.
4. Moves the completed file to:

       <current recording directory>/Camera/<timestamp>.mp4

Camera errors are logged. This produces ordinary MP4 media alongside CSV streams, not a new CSV source.

The supplied export fixture confirms six JPEGs in `Camera/`; it does not contain a video-camera MP4. The one MP4 at the recording root is the microphone audio output. Thus the fixture validates the photo directory shape and microphone file presence, but not the Camera video path.

## 5. Interrupted media recovery boundary

The orphan scan is primarily a sensor-CSV catalogue reconstruction. It does not perform a generic recursive scan of Camera media or validate JPEG/MP4 integrity.

There is one separate audio recovery hook:

- `recoverMissingRecordings` reads known `recordingData.audioPaths`.
- If that metadata is available, it calls `recoverAudio`.
- `recoverAudio` reads `{ uri, audioPath }` and calls `fs.mv(uri, audioPath)`.
- Its catch path logs `error recovering audio`.

HBC anchors:
- recovery integration: 1464277–1464292;
- `recoverAudio`: 1464947–1465043.

This is a best-effort move of a known temporary audio file to its recorded destination. It is not a general media-directory scan, not file-integrity checking and not camera-video recovery. If `audioPaths` is missing, this hook is not called.

### Consequences

- A recovered recording directory can be listed even if its camera media is absent or incomplete.
- Camera photos/videos do not make a directory qualify for the orphan CSV predicate by themselves.
- Microphone recovery depends on retained `recordingData.audioPaths`, not merely the existence of an MP4 in cache.
- Neither the camera path nor the audio path proves power-loss durability or file-container finalization after process death.

## 6. Audio move/unlink failures are caught and logged by stopAudio

The inner stopAudio generator is HBC Function #34609 at offset 0x0086de3f. Its raw HBC declares a single catch target at function-relative offset 0x305, with multiple protected ranges. Two ranges cover the actual media filesystem operations:

| HBC protected range | Operation inside range | Catch target |
|---|---|---|
| 0x00ca–0x0120 | `fs.unlink(tempUri)` branch (call at 0x010c–0x0110) | 0x0305 |
| 0x012c–0x0167 | `fs.mv(tempUri, audioPath)` branch (call at 0x014e–0x0156) | 0x0305 |

The decompiler maps the catch target to pseudo-source case 411. That handler:

1. Retrieves the caught error.
2. Calls the captured `captureException(error)` helper.
3. Calls `console.log(error)`.
4. Falls through to case 473, which returns a completed generator result with `undefined`.

In other words, a rejected media move or unlink is not rethrown through the stopAudio Promise on this path. The helper records/logs the failure, then completes.

### Consequence for stop status

The normal stopRecording generator awaits stopAudio after its CSV writer Promise.all succeeds. Because the media move/unlink rejection is swallowed by stopAudio's own catch path, the outer stop generator can continue to its downstream getRecordingMeta / "Stopped recording" diagnostic even though the audio file did not reach its intended destination or a temporary file was not removed.

**Therefore, a successful stopRecording completion or Stopped recording diagnostic is not proof that Microphone.mp4 exists, is complete, or is playable.** File presence, size, hash and container validity must be checked independently.

This is different from the earlier stop failure dependency: a rejected CSV writer close is rethrown by stopRecording before stopAudio is reached, whereas an audio move/unlink error is caught inside stopAudio and does not propagate through that helper's returned Promise.

The source does not establish whether a failed move leaves the cache source intact, creates a partial destination, or can be retried later. Those are filesystem/runtime questions.

**Evidence:**
- HBC Function #34609 at 0x0086de3f.
- Exception table entries `[0x00ca,0x0120,target=0x0305]` and `[0x012c,0x0167,target=0x0305]`.
- Raw HBC catch block 0x0305–0x0333.
- Pseudo-source stopAudio catch handler: case 411 (captureException + console.log), then case 473 (completed generator return).
- Native mv failure behavior: ReactNativeBlobUtil.mv Smali 7961–8128, summarized in section 5.

## 6. Failure behavior and runtime questions

Static code establishes the intended normal paths, but not actual durability or all error outcomes.

| Failure point | Static result | Still needs original-APK fixture |
|---|---|---|
| MediaRecorder prepare | Releases recorder, clears retained path and rejects | Whether partial cache file remains and can be reopened/recovered |
| MediaRecorder start | RuntimeException becomes E_AUDIO_RECORDING | Device-specific error and cleanup |
| MediaRecorder stop | Clears active flags and rejects E_AUDIO_RECORDINGSTOP | Whether partial MP4 is playable and whether later move is attempted |
| Audio temporary-file move | Error is caught/reported | Whether source remains in cache, destination partial file exists, retry occurs |
| Audio temporary-file unlink | Error is caught/reported | Whether temp file is left behind |
| Camera photo move | Local branch resolves to `fs.mv`; raw-HBC unlink predicate is contradictory/unreachable for ordinary stable settings objects | Move failure cleanup, output integrity and cancel/interruption behavior |
| Camera video completion | MP4 is moved into Camera/; errors are logged | Partial/aborted video retention and file finalization |
| Process death | Audio path metadata may enable best-effort move | Whether audioPaths survives every crash boundary; Camera media has no generic recovery |

## 7. Rebuild requirements

1. Keep microphone dBFS events and microphone media files separate.
2. Preserve distinct sensor CSV and MediaRecorder lifecycles.
3. Use a temporary recording path, then move the finalized audio file into the recording directory.
4. Keep microphone checkpoint/finalization separate from CSV writer rotation.
5. Persist camera photos and videos under `Camera/` with timestamp-based filenames.
6. Make media move outcomes explicit; do not silently claim a completed recording if move failed.
7. Recovery should not pretend to repair missing/partial media. Surface missing media separately from recovered CSV catalogue entries.
8. Add a bounded media-finalization state to recording stop/checkpoint; only mark a media file finalized after recorder stop/unload and successful move.
9. Use an atomic/durable move strategy in the rebuild where platform constraints permit; this is a deliberate safety improvement, not an assertion about original behavior.

## 8. Required original-APK fixtures

- Record microphone enabled and disabled; inspect both Microphone.csv and media files.
- Trigger a checkpoint during microphone capture; verify old MP4 finalization and next-segment behavior.
- Kill the process during active audio capture; inspect cache files and recovery paths.
- Deny RECORD_AUDIO after camera starts; verify CameraView's audio gate and photo/video behavior.
- Capture Images, Video and Snapshot modes; compare Camera directory output and timestamps.
- Cancel video and trigger camera errors; inventory partial temp/final files.
- Fail or interrupt audio/photo/video moves; record source/destination existence and hashes.
- Recover a directory with audioPaths metadata but missing sensor CSV; separately test camera-only media folder.
- For each fixture, record APK SHA-256, device/Android build, settings, steps, file inventory, file hashes and playable/container validation.

**Static exit:** the normal camera and microphone media paths, file destinations, timestamp construction, checkpoint separation and best-effort audio recovery are documented. **Runtime exit:** media finalization, move failure, process death and camera output fixtures remain open. No Kotlin implementation changed.
