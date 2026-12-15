# Local capture adapters and media lifecycle — 1.71 / 1.72

**Analysis status:** substantial static source recovery; runtime validation remains open.  
**Branch:** inspect-original-apks  
**Evidence run:** [Actions run 49606275531](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/49606275531)  
**Evidence artifact:** sensorlogger-1.72-export-analysis, artifact ID 16910669182.

This report covers non-SensorManager local capture adapters and how camera/audio media is associated with a recording. The native SensorManager and location path is covered separately in [NATIVE_SENSOR_ACQUISITION_LLZ7_1.71_1.72.md](NATIVE_SENSOR_ACQUISITION_LLZ7_1.71_1.72.md).

All conclusions are static APK/Smali/Hermes findings. They do not prove successful device delivery or media integrity at runtime.

## 1. Evidence inventory

The P1 extraction retains selected implementation classes from both base APKs in:

    analysis/native-adapters-smali/1.71/
    analysis/native-adapters-smali/1.72/

Important 1.72 evidence files:

- smali/com/reactlibrary/ReactNativeBackgroundSensorsModule.smali
- smali/com/reactnativecommunity/netinfo/NetInfoModule.smali
- smali/com/mrousavy/camera/react/CameraViewModule.smali
- smali/com/mrousavy/camera/react/CameraViewManager.smali
- smali_classes2/expo/modules/battery/BatteryModule.smali
- smali_classes2/expo/modules/audio/AudioRecorder.smali
- HBC pseudo-source analysis/1.72-pseudo.js

Source windows refer to the 1.72 generated pseudo-source line numbers. It is an imperfect reconstruction of Hermes bytecode, not original JS source. Native references use Smali line numbers.

## 2. Battery: power state versus hardware telemetry

### Custom hardware telemetry bridge

ReactNativeBackgroundSensorsModule.getBatteryTemperature(Promise) — Smali 7105–7404.

It performs a one-shot sticky broadcast query:

1. Constructs an IntentFilter for ACTION_BATTERY_CHANGED.
2. Calls registerReceiver(null, filter); this is not a retained receiver subscription.
3. Reads battery extras and creates a map.
4. Resolves the map.

Returned fields:

| Field | Native source | Transformation / absence behaviour |
|---|---|---|
| temperature | Intent.getIntExtra("temperature", -990) | Raw integer is retained. Missing broadcast uses sentinel -990; Android battery temperature convention is tenths of a degree Celsius. |
| voltage | Intent.getIntExtra("voltage", -1) | Converts mV to V by dividing by 1000. Published only when positive. |
| chargingCurrent | BatteryManager.getIntProperty(2) | Property 2 is current-now in µA; divides by 1000 to mA. Omitted for Integer.MIN_VALUE. No app-side sign normalization is visible. |
| health | Intent.getIntExtra("health", -1) | Mapped to string below, published when value is nonnegative. |

Health mapping — batteryHealthToString(I), Smali 1692–1768:

| Android health integer | Output |
|---:|---|
| 2 | good |
| 3 | overheat |
| 4 | dead |
| 5 | over_voltage |
| 6 | unspecified_failure |
| 7 | cold |
| Other | unknown |

This bridge does not return battery percentage, charging/discharging state or low-power mode.

### Expo Battery state

The HBC getBatteryUpdates function (around 1,459,129) runs Expo Battery.getPowerStateAsync() concurrently with the custom temperature helper and merges their results. The app-level battery payload therefore contains:

    batteryLevel, batteryState, lowPowerMode,
    voltage, chargingCurrent, health, temperature

The Expo Battery module also owns native receivers for ACTION_BATTERY_CHANGED, power-save-mode changes and low/okay battery events. Its BatteryModule and receiver classes are retained in the artifact. The app's polling function calls the async power-state API; do not assume the sensor row cadence is the broadcast cadence.

**Kotlin parity:** preserve the distinction between state (batteryLevel, batteryState, lowPowerMode) and telemetry (temperature, voltage, chargingCurrent, health). Preserve units and sentinel/null rules; do not turn one-shot sticky queries into a different output schema.

## 3. Network: active network state versus local interface inventory

There are two distinct local data paths.

### Network recording source

HBC getNetworkUpdates (around 1,459,496) calls NetInfo.fetch() and normalizes its result into:

    type
    isConnected
    isInternetReachable
    isWifiEnabled
    isConnectionExpensive
    ssid
    bssid
    strength
    ipAddress
    frequency
    cellularGeneration
    carrier

Missing/unavailable values are normalized to null; SSID is processed by the app's encodeSsid helper. getUpdates polls this function using the background interval scheduler. It is not a NetworkCallback sample written for every connectivity event.

Native NetInfoModule:

- getCurrentState: Smali 141–197, delegates to the implementation/provider.
- initialize: Smali 229–507. Obtains ConnectivityManager and current active network, updates state and registers registerDefaultNetworkCallback; catches SecurityException. Also initializes an Amazon-TV-specific monitor path when applicable.
- destroy: Smali 509–647. Unregisters the network callback/receiver and cancels Handler callbacks.

The current-state provider classes (lp5 / vb1) were not retained in the focused P1 copy. Therefore the exact mapping of each Android NetworkCapabilities field into NetInfo's normalized properties remains only partially traced.

### Native interface inventory helper

ReactNativeBackgroundSensorsModule.getNetworkInterfaces(Promise) — Smali 7879–8179.

Algorithm:

1. Call NetworkInterface.getNetworkInterfaces().
2. Iterate interfaces, keeping only isUp == true and isLoopback == false.
3. Iterate each interface's addresses.
4. Keep only Inet4Address; IPv6 addresses are discarded.
5. For each IPv4 address, emit {name, address, netmask}.
6. The netmask is generated from InterfaceAddress.getNetworkPrefixLength() by prefixLengthToNetmask (Smali around 5672).
7. A null enumeration resolves to an empty array. Exceptions reject with network_interfaces_failed.

This helper does not include MAC addresses and is not the same API as the recording Network sensor's NetInfo payload.

**Kotlin parity:** keep the Network source schema and the optional interface-inventory result distinct. Preserve active/non-loopback filtering and IPv4-only behaviour for strict compatibility, while deciding separately whether the rebuild should expose IPv6 as an intentional extension.

## 4. Microphone: MediaRecorder, metering and local segment files

### Native preparation and permission

prepareAudioRecorder(ReadableMap, Promise) — Smali 10339–11073.

- Requires android.permission.RECORD_AUDIO; missing permission rejects E_MISSING_PERMISSION.
- Removes/releases the previous recorder before creating a new one.
- Requires the nested android options map and both outputFormat and audioEncoder; otherwise rejects E_AUDIO_RECORDERNOTCREATED.
- Extension defaults to .mp4.
- Generates a random recording-<UUID><extension> filename beneath Context.getCacheDir()/Audio; creates the parent directory.
- Uses an API-31+ constructor helper (vp5.j(context)) and a direct no-argument MediaRecorder() path for older Android.
- Sets audio source 0, output format and encoder; optionally sets sample rate, channel count and encoding bitrate.
- Calls setOutputFile, installs error/info listeners and calls prepare().
- Stores the recorder and temporary path, then returns a file:// URI and status.
- On prepare failure it releases the recorder, clears the path and rejects. A guaranteed deletion of the failed temporary file is not visible in this method.

Default JS recording options visible in HBC near 935284–935299 are MP4, AAC, 48,000 Hz, two channels and 128,000 bit/s; preset selection can choose LOW_QUALITY or HIGH_QUALITY. Metering defaults enabled in the app options.

### Start, pause, stop and duration

Native bridge anchors:

- startAudioRecording: 12321–12563.
- pauseAudioRecording: 10209–10338.
- stopAudioRecording: 13133–13325.
- removeAudioRecorder: 6336–6440.
- getAudioRecorderDurationMillis: 4050–4112.
- getAudioRecorderLevels: 4145–4208.
- hasAudioPermission: 4209 onward.

Start checks permission and prepared-recorder state. If paused it calls MediaRecorder.resume(); otherwise start(). On success it records SystemClock.elapsedRealtime(), marks recording true and paused false. RuntimeException rejects E_AUDIO_RECORDING.

Pause invokes MediaRecorder.pause(), sets paused state and accumulates elapsed duration. Duration uses monotonic elapsed realtime, not wall-clock time:

    durationMs = accumulatedDurationMs
               + (elapsedRealtimeNow - uptimeOfLastStart) when recording

Stop invokes MediaRecorder.stop(). On success it accumulates duration and clears recording/paused flags but retains the recorder object and path. Stop failure clears the flags and rejects E_AUDIO_RECORDINGSTOP. It rejects E_AUDIO_NORECORDER when no recorder exists.

removeAudioRecorder() removes listeners, attempts stop (swallowing RuntimeException), releases the recorder, clears recorder/path/error state and resets duration. This helper does not explicitly delete the temporary file.

### dBFS meter

If metering is enabled and recorder is active:

    dBFS = (int)(20 * log10(getMaxAmplitude() / 32767.0))

Zero amplitude, disabled metering, non-recording state or a caught exception returns -160.

HBC onRecordingUpdate (931468 onward) emits a sensor event with:

    {"name":"microphone","time":Date.now() * 1e6,"values":{"dBFS":status.metering}}

This event is separate from the audio media file.

### Temporary-to-recording-folder flow

HBC anchors:

- getAudioPaths(uri): 931255–931295.
- setupAudioInner: 931888–932253.
- stopAudio: 932254–932555.
- checkpointRecording: 933604–934029.
- onRecordingUpdate: 931468–931524.

getAudioPaths strips a leading file://, extracts the extension and constructs:

    <recordings document root>/<current recording directory>/Microphone.<extension>

At checkpoint, the code searches enabled sensors for the exact name Microphone. If found and the current Expo Recording URI is non-null, it calls stopAudio({keepSessionActive: true}). stopAudio obtains the URI and final path, then calls stopAndUnloadAsync({keepSessionActive}). The pseudo-source shows conditional fs.mv(uri, audioPath) and fs.unlink(uri) paths; the closure booleans controlling those alternatives are not reliably reconstructed. The nearby setup path passes a discardAudio option into the RecordingOptions object, but the decompiler does not make the complete option-to-file-action mapping sufficiently clear.

Therefore the proven contract is:
- recording begins in cache;
- the app derives a per-recording/segment Microphone.<extension> destination;
- checkpoint uses a keep-session-active stop/unload path;
- the app conditionally moves or removes the temporary file.

Do not claim a precise discardAudio=true → unlink mapping without a runtime fixture or a better recovered closure mapping.

The custom native setAudioMode method is a no-op/resolves; HBC separately calls Expo Audio.setAudioModeAsync with allowsRecordingIOS, staysActiveInBackground and playsInSilentModeIOS.

## 5. Camera: preview controls and durable media move

Native implementation:

- CameraViewModule: startRecording 2640–2770; stopRecording 2771–2840; cancelRecording 1823–1892; pauseRecording 2382–2443; resumeRecording 2570–2639; takePhoto 2841–2973; takeSnapshot 2974 onward.
- Permission status helpers: camera 2026–2064, location 2065–2118, microphone 2119–2157.
- CameraViewManager: setAudio 920–972; setEnableLocation 1848–1900; other props include photo/video mode, quality, FPS, torch, zoom, stabilization and HDR.

The module finds the view by React tag and delegates to the corresponding camera view/session methods. The manager exposes microphone audio and location metadata as distinct view properties.

### Local photo/video handling

HBC photo flow around 1447925–1448145:
- receives a temporary photo URI/path from the camera;
- evaluates app flags for local persistence, skip and send-photo behaviour;
- the local persist branch moves the temporary file into <current recording directory>/Camera/<timestamp>.jpg;
- a discard branch unlinks the temporary path;
- the send-photo branch reads the temporary photo as base64.

The exact truth table for all interacting sendPhotos, enabled and skip flags is not fully proven from the decompiler; preserve this as a conditional branch rather than reducing it to one setting.

HBC video flow around 1448463–1448540:
- starts CameraView recording as MP4;
- on completion uses firstFrameTimestampMs when present, otherwise the recorded start time;
- if recording offset is available, adds offsetNs / 1,000,000;
- strips file:// from the returned path;
- moves the finished file to <current recording directory>/Camera/<timestamp>.mp4.
- Camera errors are logged.

The app thus stores photos/videos as media files under a Camera subdirectory, not as ordinary CSV rows. The microphone media path is similarly separate from the Microphone.csv dBFS event stream.

## 6. 1.71 versus 1.72

After stripping the generated .source mapping identifier, these retained native adapter classes are text-identical:

- ReactNativeBlobUtil.smali
- RNWifiModule.smali
- NetInfoModule.smali
- CameraViewModule.smali
- CameraViewManager.smali
- Expo BatteryModule.smali
- Expo AudioRecorder.smali

The custom ReactNativeBackgroundSensorsModule.smali has only two normalized differences in the retained body:
1. 1.72 adds the static MODULE_NAME = "ReactNativeBackgroundSensors" field.
2. The export bridge descriptor for ikb.a(...) changes its return type from String to Object.

The inspected audio, battery, network-interface and recording method bodies are otherwise unchanged. This is a comparison of the listed classes, not a claim that every class/resource in the APKs is identical.

## 7. Kotlin parity requirements

- Keep battery state and battery hardware telemetry as separate inputs and preserve units, sentinel values and health strings.
- Model Network polling and interface inventory as separate outputs; retain the app's normalized fields and nullability.
- Keep Microphone.csv dBFS event rows separate from the audio media file.
- Treat audio recording as a MediaRecorder state machine: permission, prepare, start, pause/resume, stop, release and segment move/discard.
- Use monotonic time for audio duration. Do not use wall clock deltas.
- Keep temporary media in cache until successful move into the recording/segment folder; define cleanup for prepare/stop/move errors explicitly.
- Keep camera metadata and camera media files separate from CSV streams.
- Preserve the video timestamp source preference (first-frame time when supplied) and recording-offset conversion.
- Do not copy uncertain decompiler branches as definite behaviour; make their runtime fixtures explicit.

## 8. Runtime fixtures and unresolved behaviour

Static source is insufficient to settle:

- Battery current sign/availability and temperature sentinel behaviour across devices.
- NetInfo property mapping on cellular, VPN, Ethernet, disconnected and Wi-Fi networks; exact strength and frequency sources.
- Audio file move/unlink truth table, discardAudio meaning, pause/resume behaviour, incomplete/zero-length recordings and temporary-file cleanup.
- Foreground microphone service type/permission interactions across supported Android versions.
- Camera photo persistence flags, snapshot/video output path, first-frame timestamp correctness, failed move and interrupted recording cleanup.
- Whether repeated audio segment stop/start preserves encoder/container correctness.
- Actual media container metadata, codecs, sample rate, channels and playable output.

Record original APK version/hash, device model, Android build, permissions, configured quality, sensor set, operations, final media inventory and hashes for each fixture.

## 9. Explicit limits

- NetInfo's concrete lp5/vb1 provider implementation was not included in the targeted retained files.
- Audio stopAudio move/unlink closure flags are not fully reconstructed from Hermes pseudo-source.
- Camera photo flag truth table is not fully reconstructed.
- The API-31+ MediaRecorder constructor helper vp5.j(context) is a call-site lead; its internals were not part of this source pass.
- Runtime media validity and background capture are not established by static code.
