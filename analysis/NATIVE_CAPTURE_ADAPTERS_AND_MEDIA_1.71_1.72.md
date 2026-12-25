# Local capture adapters and media lifecycle — 1.71 / 1.72

**Analysis status:** substantial static source recovery; runtime validation remains open.  
**Branch:** inspect-original-apks  
**Latest evidence run:** [Actions run 51321212670](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/51321212670)  
**Latest evidence artifact:** `sensorlogger-1.72-export-analysis`, artifact ID `17658805313` (includes both 1.71/1.72 selected adapter Smali, HBC output and indexes).

This report covers non-SensorManager local capture adapters and how camera/audio media is associated with a recording. The native SensorManager and location path is covered separately in [NATIVE_SENSOR_ACQUISITION_LLZ7_1.71_1.72.md](NATIVE_SENSOR_ACQUISITION_LLZ7_1.71_1.72.md).

All conclusions are static APK/Smali/Hermes findings. They do not prove successful device delivery or media integrity at runtime.

## 1. Evidence inventory

The selected implementation classes are retained inside the Actions artifact ZIP (not as checked-in repository directories) at:

    analysis/native-adapters-smali/1.71/
    analysis/native-adapters-smali/1.72/

The earlier evidence run 49648442444/artifact 16931404677 is retained as historical provenance. The latest artifact linked above is the preferred source for reproducing the current report anchors.

Important 1.72 evidence files:

- smali/com/reactlibrary/ReactNativeBackgroundSensorsModule.smali
- smali/com/reactnativecommunity/netinfo/NetInfoModule.smali
- smali/com/mrousavy/camera/react/CameraViewModule.smali
- smali/com/mrousavy/camera/react/CameraViewManager.smali
- smali_classes2/expo/modules/battery/BatteryModule.smali
- smali_classes2/expo/modules/audio/AudioRecorder.smali
- HBC pseudo-source analysis/1.72-pseudo.js

Source windows refer to the 1.72 generated pseudo-source line numbers. It is an imperfect reconstruction of Hermes bytecode, not original JS source. Native references use Smali line numbers where retained; Activity Recognition and ExpoBrightness currently use DEX code-item anchors in their focused reports, and the extraction workflow now retains their obfuscated Smali helpers.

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

### Expo Battery event observers versus the recording poller

The native ExpoBattery module exposes events batteryLevelDidChange, batteryStateDidChange and powerModeDidChange, plus async getters. Its receiver lifecycle is separate from the app's recorder polling path.

- BatteryModule.a(context) registers three receivers:
  - ACTION_BATTERY_CHANGED → BatteryModule$a, which reads status and plugged and emits batteryStateDidChange.
  - POWER_SAVE_MODE_CHANGED → g60 mode 1, which queries PowerManager.isPowerSaveMode() and emits lowPowerMode through powerModeDidChange.
  - BATTERY_LOW and BATTERY_OKAY → g60 mode 0, which queries the sticky ACTION_BATTERY_CHANGED intent for level/scale and emits batteryLevelDidChange as level/scale.
- BatteryModule.b(context) unregisters all three stored receivers and clears the receiver list.
- BatteryModule$a maps Android battery status: 2→CHARGING, 3→UNPLUGGED, 4→NOT_CHARGING when plugged is nonzero (otherwise UNPLUGGED), 5→FULL, other→UNKNOWN.
- The JS Expo Battery wrapper exposes addBatteryLevelListener/addBatteryStateListener/addLowPowerModeListener, but the app's recorder does not call those subscription methods. Its getPowerStateAsync instead polls getBatteryLevelAsync, getBatteryStateAsync and isLowPowerModeEnabledAsync concurrently.
- getBatteryLevelAsync reads the sticky ACTION_BATTERY_CHANGED level/scale and returns a float fraction. getBatteryStateAsync reads status/plugged and returns the enum value. isLowPowerModeEnabledAsync calls PowerManager.isPowerSaveMode(). isBatteryOptimizationEnabledAsync is a separate API and is not part of the recorder's getPowerStateAsync Promise.all.
- The recording row cadence therefore comes from the app's polling scheduler, not these native event broadcasts. The custom temperature/voltage/current/health helper remains a separate one-shot bridge.

DEX anchors (byte offsets in classes2.dex):

| Class / method | 1.71 offset | 1.72 offset | Code units |
|---|---:|---:|---:|
| BatteryModule.definition | 0x2bb964 | 0x2bba24 | 609 |
| BatteryModule.a(context) | 0x2bbea8 | 0x2bbf68 | 101 |
| BatteryModule.b(context) | 0x2bbf9c | 0x2bc05c | 34 |
| BatteryModule$a.onReceive | 0x2bc018 | 0x2bc0d8 | 46 |
| g60.onReceive | 0x124404 | 0x12444c | 120 |
| Lh60.invoke | 0x124504 | 0x12454c | 218 |
| BatteryModule$b.a(status,plugged) | 0x2bc084 | 0x2bc144 | 32 |

The normalized instruction streams and referenced symbols match between 1.71 and 1.72 for all listed battery methods.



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

The current-state provider classes were found in the initial general Smali-selection output: `lp5.smali` (NetworkCapabilities adapter), `vb1.smali` (base provider/state-to-map formatter) and `kp5.smali` (NetworkCallback dispatcher). They resolve the key normalized NetInfo properties.

### Native type and reachability state

- `lp5.e()` derives a network type from `NetworkCapabilities.hasTransport`: cellular, Wi-Fi, Ethernet, VPN and Bluetooth are distinct cases; an unrecognized/no active transport falls back to the provider's unknown/other state. The enum-to-string conversion is delegated to the separate `fm0.c(type)` helper, not reproduced in this selected file.
- The provider's connected flag is false for its two no-network/disconnected states; the other recognized transport values are considered connected.
- On API 28+, Internet reachability requires NetworkCapabilities `INTERNET` (12), `VALIDATED` (16) and `NOT_SUSPENDED` (21). On older Android, the legacy NetworkInfo detailed state must be CONNECTED, in addition to the Internet/Validated capability check.
- `isInternetReachable` is exposed only for the current matching network type; an override can force the internal reachability state. State changes are emitted as `netInfo.networkStatusDidChange` only when type, cellular subtype/generation or reachability changes and the provider is actively listening.
- `isConnectionExpensive` is queried from `ConnectivityManager.isActiveNetworkMetered()` only when the network is treated as connected. It is not a direct Wi-Fi-vs-cellular string heuristic.
- NetworkCallback `onAvailable` stores the Network and schedules a 250 ms delayed refresh on the main Handler; `onCapabilitiesChanged` stores Network + capabilities and recomputes immediately; `onLost` clears them and recomputes the no-network state. The delayed Runnable implementation itself is not in this selected Smali slice.

### Wi-Fi details map

For type `wifi`, provider `vb1.a()` checks `ACCESS_WIFI_STATE`, then calls `WifiManager.getConnectionInfo()`. It emits fields individually inside separate try/catch blocks, so a failed field read need not discard other details:

| Output field | Android API / transformation |
|---|---|
| `ssid` | `WifiInfo.getSSID()`; omit null or values containing `<unknown ssid>`; strip double-quote characters |
| `bssid` | `WifiInfo.getBSSID()`, when non-null |
| `strength` | `WifiManager.calculateSignalLevel(WifiInfo.getRssi(), 100)`; integer scale 0–99, not raw dBm |
| `frequency` | `WifiInfo.getFrequency()`; Android MHz integer |
| `ipAddress` | `WifiInfo.getIpAddress()` converted to an IPv4 string |
| `subnet` | Finds the matching NetworkInterface and derives an IPv4 netmask from its InterfaceAddress prefix length |
| `linkSpeed` | `WifiInfo.getLinkSpeed()` |
| `rxLinkSpeed`, `txLinkSpeed` | API 29+ helper calls on WifiInfo |

The React Native NetInfo native module therefore has more detail fields than the Sensor Logger HBC recorder copies into its Network row. HBC selects the normalized top-level fields only; `linkSpeed`/RX/TX are not part of that CSV source schema.

### Cellular details map

For type `cellular`:
- `carrier` comes from `TelephonyManager.getNetworkOperatorName()`.
- `cellularGeneration` is derived from legacy `NetworkInfo.getSubtype()`, not a direct modern TelephonyDisplayInfo query.
- Subtype 20 is specially mapped to 5g.
- The packed subtype switch groups common 2G, 3G and 4G subtypes; notably subtype 15 is grouped as 4g by this implementation even though the Android subtype constant is HSPA+ (a likely legacy classification quirk).
- Generation is omitted when the provider has no usable subtype classification or the network isn't in the qualifying active/reachable state.

### Ethernet details map

For type `ethernet`, provider iterates all `NetworkInterface` entries and their addresses, skipping loopback and non-`Inet4Address` entries. It uses the first qualifying IPv4 address, adds `ipAddress`, then calculates `subnet` through the matching interface's prefix length. Unlike the separate `getNetworkInterfaces()` bridge described below, this provider path does not check `NetworkInterface.isUp()` and does not return the interface name.

### Distinguish two APIs

- NetInfo Network recording source: current active transport/capabilities and transport-specific `details` (Wi-Fi SSID/BSSID, signal level, frequency; cellular generation/carrier; Ethernet IP/netmask).
- ReactNativeBackgroundSensorsModule.getNetworkInterfaces(): all up, non-loopback interfaces, IPv4 only, with `name`, `address`, `netmask`.

They are not interchangeable. The second does not return SSID, carrier or connectivity reachability; the first does not enumerate every interface.

Native source anchors: `vb1.a()` Smali 405–2028; `vb1.b(InetAddress)` 154–252; `vb1.c(int,int,boolean)` 2029 onward; `lp5.d(int)` 67–115; `lp5.e()` 119 onward; `kp5.onAvailable` 329–468; `kp5.onCapabilitiesChanged` 613–1244; `kp5.onLost` 1436 onward.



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

### API 31 MediaRecorder constructor selection — helper fully resolved

The 1.72 method body behind the API-gated constructor call has now been checked in the extracted Smali artifact:

- Caller: `ReactNativeBackgroundSensorsModule.prepareAudioRecorder(ReadableMap, Promise)`, Smali source region around lines **10642–10674** (the method begins at line 10339).
- The caller reads `Build.VERSION.SDK_INT` and compares it with `0x1f` (31). For SDK 31 or newer it invokes `vp5.j(ReactApplicationContext)`; below 31 it calls the no-argument `MediaRecorder.<init>()`.
- Helper: `vp5.smali`, method `j(ReactApplicationContext): MediaRecorder` (lines **531–545** in the retained file). Its complete body is only:
  1. `new-instance MediaRecorder`;
  2. `invoke-direct {v0, p0}, MediaRecorder.<init>(Context)`;
  3. `return-object v0`.

There is no extra wrapper state, audio routing, permission check or recorder configuration in `vp5.j`; all of that remains in `prepareAudioRecorder` after the constructor returns. The helper is therefore just the Android 12+ context-aware MediaRecorder constructor bridge. It is not a custom media backend.

**Evidence artifact:** [native adapter extraction run](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/49648442444), artifact `sensorlogger-1.72-export-analysis` (ID `16931404677`), files:
- `analysis/native-adapters-smali/1.72/smali/com/reactlibrary/ReactNativeBackgroundSensorsModule.smali`
- `analysis/native-adapters-smali/1.72/smali/vp5.smali`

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

At checkpoint, the code searches enabled sensors for the exact name Microphone. If found and the current Expo Recording URI is non-null, it calls stopAudio({keepSessionActive: true}). stopAudio obtains the URI and final path, then calls stopAndUnloadAsync({keepSessionActive}).

The closure conditions are now recovered from the HBC pseudo-source:

- setupAudioInner captures audioFileEnabled = (quality !== "disable").
- It captures discardAudio = false and passes that value into Expo RecordingOptions.discardAudio.
- Preset selection is HIGH_QUALITY only when quality === "lossless"; every other value, including "disable", selects LOW_QUALITY.
- After stopAndUnloadAsync, stopAudio moves the temporary URI to the final Microphone.<extension> path when audioFileEnabled is true.
- Otherwise, if discardAudio is true, the file-operation branch is skipped; if false, the temporary URI is unlinked.
- In the app's recovered setup path discardAudio is hardcoded false, so quality "disable" still creates a LOW_QUALITY temporary recording for metering, then unlinks the media file. It does not mean "do not initialize MediaRecorder".

Reconstructed pseudocode:

    audioFileEnabled = quality != "disable"
    discardAudio = false
    preset = quality == "lossless" ? HIGH_QUALITY : LOW_QUALITY
    prepareToRecordAsync({...preset, discardAudio})

    stopAudio({keepSessionActive}):
        uri, finalPath = getAudioPaths(recording.getURI())
        await recording.stopAndUnloadAsync({keepSessionActive})
        if audioFileEnabled:
            await fs.mv(uri, finalPath)
        else if !discardAudio:
            await fs.unlink(uri)
        // discardAudio=true skips the file operation

Thus keepSessionActive controls Expo Audio session teardown, while quality/discardAudio control media-file retention. They are separate decisions. The file-operation catch path captures/logs errors; a failed move is not proven to fall back to unlink.

The custom native setAudioMode method is a no-op/resolves; HBC separately calls Expo Audio.setAudioModeAsync with allowsRecordingIOS, staysActiveInBackground and playsInSilentModeIOS.

## 5. Camera: preview controls and durable media move

Native implementation:

- CameraViewModule: startRecording 2640–2770; stopRecording 2771–2840; cancelRecording 1823–1892; pauseRecording 2382–2443; resumeRecording 2570–2639; takePhoto 2841–2973; takeSnapshot 2974 onward.
- Permission status helpers: camera 2026–2064, location 2065–2118, microphone 2119–2157.
- CameraViewManager: setAudio 920–972; setEnableLocation 1848–1900; other props include photo/video mode, quality, FPS, torch, zoom, stabilization and HDR.

The module finds the view by React tag and delegates to the corresponding camera view/session methods. The manager exposes microphone audio and location metadata as distinct view properties.

### Camera settings and CameraView configuration

The camera settings store provides these fallbacks when a value is absent:

| Setting | Default | Effect |
|---|---|---|
| Camera type | Rear | Maps Rear→back and Front→front for device selection |
| Flash | Off | Flash mode is a separate capture setting |
| Image quality | Low | Feeds camera-format selection and JPEG quality |
| Camera mode | Images | Images, Video or Snapshot |
| Camera FPS | 30 | Requested target; clamped to selected format bounds |
| Depth capture | false | Enables depth only when the selected device supports depth capture |
| Lens order | wide-angle, ultra-wide-angle, telephoto | Preference order; first available lens is used |

The settings UI offers image quality Lowest/Low/Medium/High; camera modes Images/Video/Snapshot; flash On/Off/Auto; depth Image or Image+Depth; and video target FPS 15/30/60. The UI explicitly says Snapshot bypasses the standard image-processing pipeline, and video sound requires enabling the Microphone sensor.

The CameraView component:
- selects a device with useCameraDevice(cameraType, depth, lensOrder);
- selects a format with getFormatFilters(quality, mode, fps) and useCameraFormat;
- sets photo=true only for Images;
- sets video=true for Video or Snapshot;
- sets audio only when the Microphone source is enabled and microphone permission is granted;
- clamps requested FPS to the selected format's minFps/maxFps;
- sets jpegQuality from a quality lookup multiplied by 100;
- sets videoHdr=false and photoHdr=false;
- enables depth data only when the format supports depth capture and the depth setting is enabled;
- derives exposure from the selected format's min/max exposure and the UI slider;
- keeps isActive=true while this camera view is mounted.

The exact maps are now recovered and match between 1.71 and 1.72:

- Image-quality → JPEG quality fraction: Lowest=0.2, Low=0.4, Medium=0.8, High=0.9. CameraView passes jpegQuality = fraction × 100, so the native component receives 20, 40, 80 or 90.
- Image-quality → preferred resolution: Lowest=640×480, Low=1280×720, Medium=1920×1080, High="max".
- getFormatFilters(quality, mode, fps) chooses photoResolution for Images and videoResolution for Video/Snapshot, and also supplies the FPS filter. The format hook then selects the supported device format; it may clamp/warn or fall back to a format with a different supported FPS.
- Default lens order: ["wide-angle-camera", "ultra-wide-angle-camera", "telephoto-camera"].

Evidence anchors (1.71 / 1.72 Hermes pseudo-source):
- quality/resolution map: 1224230–1224238 / 1226141–1226149;
- getResolutionFilter/getFormatFilters: 1224129–1224200 / 1226040–1226111;
- JPEG quality values: 1452892 / 1454868;
- default lens order: 575529 / 575823.

These values are static source findings, not proof that every device can supply the requested format. Actual format selection remains device-dependent and needs runtime fixtures.

### Local photo/video handling

HBC photo flow around 1447925–1448145:
- receives a temporary photo URI/path from the camera and strips file:// for filesystem operations;
- reads sendPhotos from the HTTP-push, MQTT and Stream configuration objects, with enabled/skip checks around the active transport configuration;
- when the send-photo branch is selected, reads the temporary file as base64 for the remote publisher path;
- otherwise the local branch either moves the temporary file into <current recording directory>/Camera/<timestamp>.jpg or unlinks the temporary path;
- the local move/unlink decision uses a separate captured Boolean, not simply the sendPhotos property.

The move target, unlink call and base64 branch are proven. The UI labels the transport-level skip property as “Skip Writing” and describes it as “Skip writing data to disk to save space, and only stream to the server. Data is not saved if the transfer fails.” The camera callback's separate local move/unlink Boolean is consistent with that skip-writing state: true unlinks the temporary photo; false moves it into the recording's Camera directory. The closure-slot provenance of that Boolean is not fully reconstructed, so record this mapping as a high-confidence inference rather than a proven direct variable identity.

The sendPhotos properties belong to HTTP Push, MQTT and Stream and are remote base64-payload options (“Send Images”; video mode unsupported). Their combined priority/selection truth table is not required for this local-only rebuild because all three remote publishing features are explicitly excluded. For the requested rebuild scope, do not implement those remote branches or Skip Writing; persist locally captured photos into Camera/ by default.

HBC video flow around 1448463–1448540:
- starts CameraView recording as MP4;
- on completion uses firstFrameTimestampMs when present, otherwise the recorded start time;
- if recording offset is available, adds offsetNs / 1,000,000;
- strips file:// from the returned path;
- moves the finished file to <current recording directory>/Camera/<timestamp>.mp4.
- Camera errors are logged.

The app thus stores photos/videos as media files under a Camera subdirectory, not as ordinary CSV rows. The microphone media path is similarly separate from the Microphone.csv dBFS event stream.

## 6. Brightness, Activity and Android Headphone boundary

### Brightness source

HBC getBrightnessUpdates (pseudo-source 1459340–1459495) awaits Expo Brightness.getBrightnessAsync() and yields a source value under the brightness key. The regular getUpdates poller selects this getter when the enabled source name is Brightness; the default UI/sample interval recorded elsewhere is 1,000 ms.

This is the display backlight brightness value, not the physical illuminance reading from Android TYPE_LIGHT (which is a separate SensorManager source and yields lux). Native ExpoBrightness implementation is now recovered: getBrightnessAsync reads the current Activity window's screenBrightness override and falls back to normalized system brightness when the override is -1. Manual system brightness is normalized as (screen_brightness - 1) / 254; automatic adjustment as (screen_auto_brightness_adj + 1) / 2. The app uses getBrightnessAsync, not getSystemBrightnessAsync, and polls at 1,000 ms by default. See [the Expo Brightness native adapter report](EXPO_BRIGHTNESS_NATIVE_ADAPTER_1.71_1.72.md).

### Activity source

HBC recording setup at 1441732–1441741 searches enabledSensors for the exact descriptor name Activity. When present, it installs recordActivityData (1441748 onward) as a listener on MotionActivityTracker.

HBC wrapper implementation at 1461445–1461540:

1. Calls addMotionStateChangeListener(eventCallback).
2. The callback reads event.state and maps event.confidence through the confidence-name array [low, medium, high, unknown].
3. Calls startTracking() through a resolved Promise; errors from the start call are swallowed by a catch handler.
4. The returned cleanup removes the event subscription, then calls stopTracking() in a finally chain; errors from stop are also swallowed.

The recording callback at 1441748–1441776 creates:

    {
      name: "activity",
      time: Date.now() * 1_000_000,
      values: { activity: event.activity }
    }

The handler passes both activity and confidence to this callback, but the recorder row copies only activity. Thus the confidence value is deliberately or accidentally discarded before CSV persistence. The event timestamp is wall-clock epoch-like nanoseconds, not a SensorEvent monotonic timestamp plus offset.

Expo Location motion record enums are present in the 1.72 APK:

| Record type | String values |
|---|---|
| MotionActivityType | automotive, cycling, running, walking, stationary, unknown |
| MotionActivityConfidence | low=0, medium=1, high=2 |

The Android MotionActivityTracker implementation is now traced from DEX: it uses Google Play services requestActivityUpdates at 3,000 ms, checks ACTIVITY_RECOGNITION on API 29+, registers a dynamic receiver through module lifecycle hooks, and emits onMotionStateChange with state, transitionType, confidence and timestamp. The first probable activity is selected; confidence is bucketed at 80/60 and transitionType is always ENTER. The JS wrapper maps state/confidence, but the persisted row contains only values.activity and uses Date.now()*1e6 rather than the native ActivityRecognitionResult timestamp; confidence and transitionType are discarded. See [the Activity Recognition native pipeline report](ACTIVITY_RECOGNITION_NATIVE_PIPELINE_1.71_1.72.md).

### Android Headphone source boundary

The Android platform bridge's `hasHeadphonePermission()` returns the literal false (HBC #13045 at `0x0050db38`); the permission-status and request wrappers map it to denied, and the recording permission gate returns false without prompting. The native `mz7.w` source map also has no Headphone entry, and `getSensors()` only returns names from that map that resolve through `Llz7.g(name)`. The source is therefore unavailable in this Android APK, not a permission that can be enabled by the user. See [the dedicated Android Headphone capability trace](ANDROID_HEADPHONE_SOURCE_CAPABILITY_1.72.md) for all HBC offsets and the exact false/denied branches.

The app's Microphone capture and microphone dBFS stream are separate features; do not reinterpret them as Headphone capture.

## 7. MotionEventStore: bounded native sidecar spool and reachability

The APK contains expo/modules/motionactivitytracker/MotionEventStore, methods append(Context,Map), readAllAndClear(Context), nextWritable(File), enforceCaps(File). Static implementation:

- Storage root: Context.getFilesDir()/motion_store.
- Segment files: seg_<currentTimeMillis>.log.
- Segment maximum: 0x80000 bytes (512 KiB); when the newest segment is already at/above this limit, nextWritable creates a new segment.
- append serializes the supplied Map to one JSON object per line, opens FileOutputStream(file,true), writes UTF-8 bytes and closes it.
- After append, enforceCaps sorts the segment files and deletes oldest files until aggregate size is at most 0x100000 bytes (1 MiB).
- readAllAndClear sorts files, reads lines in order, parses events into maps, then deletes each file after it has been processed. The result cap is 1,000 events total. If the cap is reached partway through a segment file, control still reaches File.delete() for that current file and the method stops iterating; unread lines in that file and later files are therefore discarded. This is a real data-loss boundary in the helper, but the receiver's reachability is separate from the live Activity event path and remains unproven.
- Reconstructed input/output mapping: stored JSON line fields ts/type/conf become timestamp/activityType/confidence, with transitionType hardcoded to UNKNOWN. append writes JSON lines with append=true and closes the stream after every record.

**Critical provenance limit:** MotionEventStore.append has one direct caller: MotionActivityUpdatesReceiver.onReceive. That receiver is manifest-declared but has no intent-filter in either APK; the MotionActivityTracker module's PendingIntent is package-scoped and implicit, with no explicit component. No direct DEX caller of MotionEventStore.readAllAndClear was found. The separate live MotionActivityTrackerModule$registerReceiver$1 receiver emits onMotionStateChange directly to JS. Therefore the JSONL spool is not proven to participate in the live recorder and should be treated as dormant/legacy until runtime instrumentation proves otherwise. See [the Activity Recognition pipeline report](ACTIVITY_RECOGNITION_NATIVE_PIPELINE_1.71_1.72.md).

## 7A. NetInfo transport mapping and callback refresh

The previously open provider helper details are now recovered from DEX code in classes.dex/classes2.dex.

### Transport mapper

The state builder vb1.a calls fm0.c(int) to turn the provider's internal transport code into the public NetInfo type string:

| Internal code | Public type |
|---:|---|
| 1 | bluetooth |
| 2 | cellular |
| 3 | ethernet |
| 4 | none |
| 5 | unknown |
| 6 | wifi |
| 7 | wimax |
| 8 | vpn |

The active lp5.e provider derives this code from NetworkCapabilities.hasTransport checks:

- TRANSPORT_BLUETOOTH (2) → 1
- TRANSPORT_CELLULAR (0) → 2
- TRANSPORT_ETHERNET (3) → 3
- TRANSPORT_WIFI (1) → 6
- TRANSPORT_VPN (4) → 8
- no active Network/capabilities → 4 (none)
- active capabilities with no recognized transport → 5 (unknown)

The current provider does not assign internal code 7 (wimax) in the inspected NetworkCapabilities path. The order of hasTransport checks is Bluetooth, cellular, Ethernet, Wi-Fi, then VPN; if multiple transports are reported, the first matching branch wins. The resulting type, connected-state integer and reachability Boolean are passed to vb1.c, which updates the state and emits the NetInfo network-status event when values change.

### Delayed refresh

lp5.d(delayMs) obtains the Handler from Ljh9.i(), which lazily creates a Handler on Looper.getMainLooper(), constructs the shared jp2 Runnable with dispatch key 25 and the lp5 instance, then calls Handler.postDelayed.

The relevant NetworkCallback behaviour:

- onAvailable schedules lp5.d(250).
- onLinkPropertiesChanged also schedules lp5.d(250).
- onCapabilitiesChanged refreshes the provider state.
- onLosing, onLost and onUnavailable take immediate state-refresh/cleanup paths.
- NetInfoModule.initialize performs an initial lp5.d(0) refresh.

The Runnable's dispatch-key-25 branch calls lp5.e() after the requested delay. The 250 ms value is a debounce/settling delay for network availability/link-property changes, not the user-facing Network sample period.

### DEX evidence anchors

| Class / method | 1.71 code offset | 1.72 code offset | Code units |
|---|---:|---:|---:|
| fm0.c(int) | 0x247f04 | 0x247f04 | 50 |
| lp5.d(int) | 0x43f860 | 0x43f860 | 21 |
| lp5.e() | 0x43f89c | 0x43f89c | 202 |
| vb1.a(String) | 0x29729c | 0x29729c | 484 |
| vb1.c(int,int,boolean) | 0x297830 | 0x297830 | 67 |
| jp2.run() | 0x32d024 | 0x32d024 | 754 |
| kp5.onAvailable | 0x1fdbb0 | 0x1fdc64 | 118 |
| kp5.onCapabilitiesChanged | 0x1fdcc4 | 0x1fdd78 | 270 |
| kp5.onLinkPropertiesChanged | 0x1fdf20 | 0x1fdfd4 | 32 |
| kp5.onLosing | 0x1fdf70 | 0x1fe024 | 26 |
| kp5.onLost | 0x1fdfb4 | 0x1fe068 | 138 |
| kp5.onUnavailable | 0x1fe0f0 | 0x1fe1a4 | 78 |

Normalized instruction streams and referenced symbols match between 1.71 and 1.72 for fm0.c, lp5.d/e, vb1.a/c, jp2.run and all listed kp5 callbacks.

## 7B. Camera native-module version comparison

The retained CameraX bridge files were compared after removing the generated R8 source identifier. Their remaining Smali is identical between 1.71 and 1.72:

- CameraDevicesManager.smali
- CameraViewManager.smali
- CameraViewModule.smali

This confirms no native CameraX bridge instruction-level delta in those retained classes. The HBC CameraView/settings paths also expose the same exact quality, resolution and lens preference maps in both versions. Device-specific format availability and actual capture output still require runtime tests.

## 8. 1.71 versus 1.72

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

## 9. Kotlin parity requirements

- Keep battery state and battery hardware telemetry as separate inputs and preserve units, sentinel values and health strings.
- Model Network polling and interface inventory as separate outputs; retain the app's normalized fields and nullability.
- Keep Microphone.csv dBFS event rows separate from the audio media file.
- Treat audio recording as a MediaRecorder state machine: permission, prepare, start, pause/resume, stop, release and segment move/discard.
- Use monotonic time for audio duration. Do not use wall clock deltas.
- Keep temporary media in cache until successful move into the recording/segment folder; define cleanup for prepare/stop/move errors explicitly.
- Keep camera metadata and camera media files separate from CSV streams.
- Preserve the video timestamp source preference (first-frame time when supplied) and recording-offset conversion.
- Do not copy uncertain decompiler branches as definite behaviour; make their runtime fixtures explicit.

## 10. Runtime fixtures and unresolved behaviour

Static source is insufficient to settle:

- Battery current sign/availability and temperature sentinel behaviour across devices.
- NetInfo property mapping on cellular, VPN, Ethernet, disconnected and Wi-Fi networks; exact strength and frequency sources.
- Audio temporary-file cleanup and playable output after failed prepare/stop/move, pause/resume under lifecycle transitions, incomplete/zero-length recordings and crash boundaries. The normal quality/discard/move-vs-unlink branch inputs are statically traced.
- Foreground microphone service type/permission interactions across supported Android versions.
- Camera photo output integrity, cancel/error behavior, native move failure and interrupted recording cleanup. The HBC photo-retention guard is statically reduced; its apparent local unlink branch is contradictory/unreachable for ordinary stable settings objects.
- Whether repeated audio segment stop/start preserves encoder/container correctness.
- Actual media container metadata, codecs, sample rate, channels and playable output.

Record original APK version/hash, device model, Android build, permissions, configured quality, sensor set, operations, final media inventory and hashes for each fixture.

## 11. Explicit limits

- The expanded Smali artifact is still needed for convenient line-number anchors on lp5/vb1/fm0/jp2/kp5; the DEX method and transport/refresh behaviour is now statically traced.
- Audio move/unlink branch inputs are statically reconstructed in [MEDIA_FILE_PERSISTENCE_1.72.md](MEDIA_FILE_PERSISTENCE_1.72.md): `audioFileEnabled = quality !== "disable"`, `discardAudio = false` in the recovered setup path, and the post-stop action is move versus unlink. Runtime filesystem outcomes/failure recovery remain open.
- Camera photo HBC Boolean path is reduced in [MEDIA_FILE_PERSISTENCE_1.72.md](MEDIA_FILE_PERSISTENCE_1.72.md): the remote/base64 branch is selected by HTTP/MQTT/eligible Stream `sendPhotos`; on the local branch the unlink predicate is contradictory because it requires HTTP/MQTT `sendPhotos` to be true even though those same flags being false are what selects the local branch. Under the normal stable-settings object model, local photo persistence reaches `fs.mv`; runtime move/output failure behavior remains open.
- No open static question remains for the API-31+ MediaRecorder constructor helper; `vp5.j(context)` is a direct wrapper around `MediaRecorder(Context)` (see section 4).
- Runtime media validity and background capture are not established by static code.
