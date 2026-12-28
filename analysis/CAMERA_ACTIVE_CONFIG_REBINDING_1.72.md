# Camera settings and active CameraView reconfiguration — Android 1.72

**Target:** original Android Sensor Logger 1.72 only.  
**Status:** Settings/store → LoggerScreen camera config → CameraIcon/native view properties is statically traced. Images mode forwards explicit Flash `Off`/`On`/`Auto` values to the native `takePhoto` API; Video mode explicitly forces native torch for `On`; Snapshot uses `takeSnapshot({quality})` without a Flash option. Device-level capture/torch effect and camera-session acceptance remain runtime-open.  
**Scope:** local camera preview and saved media capture. Subscription/Study/premium flags are excluded from the rebuild requirements.

## 1. Conclusion

Camera configuration is not merely stored UI state. The recovered path is:

1. Settings handlers call local store setters for camera type, flash, image quality, mode, FPS and depth.
2. LoggerScreen reads the camera getters and constructs a camera configuration object.
3. CameraIcon receives that object and resolves a device using `useCameraDevice(cameraType, depth, lensOrder)`.
4. It resolves a compatible format using `getFormatFilters(quality, mode, fps)` and `useCameraFormat`.
5. It renders the native Vision Camera view with the resolved device/format and explicit photo, video, audio, FPS, JPEG quality, depth and exposure props.
6. The native CameraViewManager exposes setters for corresponding view properties. After React Native applies a prop transaction, `onAfterUpdateTransaction` calls the native view's `d()` update method.
7. Flash is mode-specific. Images mode reads the stored Flash value and maps `Off`/`On`/`Auto` to `off`/`on`/`auto` in the options passed to `camera.current.takePhoto()`, then Vision Camera forwards the options to native `CameraModule.takePhoto`. Video mode is separate: only `On` explicitly sends `flash: 'on'` to `camera.current.startRecording()`; the Vision Camera wrapper sets `isRecordingWithFlash = true` and its render path forces native `torch: 'on'` until the recording callback clears that state. `Off` and `Auto` are not explicitly passed by the recovered Video-start callback. Snapshot mode calls `camera.current.takeSnapshot({quality})` and does not include a Flash option.

This is a real JS→native-view configuration path. If the mounted LoggerScreen/CameraIcon rerenders after a store update, changed non-Flash settings can be delivered to the existing native view. Video Flash-On is statically proven through the separate recording-options/state/torch path. Neither path proves uninterrupted device/session changes or the observable result on a particular camera device.

## 2. Store setters and LoggerScreen configuration

The camera Settings controls call store setters that patch the relevant local state keys:
- `setFlash` patches `flash`;
- `setImageQuality` patches `imageQuality`;
- `setCameraMode` patches `cameraMode`;
- `setCameraFps` patches `cameraFps`;
- `setCameraDepth` patches `cameraDepth`.

The camera type control calls the camera-setting action; the retrieved UI maps Front/Rear to the stored values. The control wrappers include original subscription/Study presentation logic, but that is a product gate and is not part of this rebuild.

At render time, LoggerScreen constructs a camera configuration object carrying `flash`, `cameraType`, `isAudioEnabled`, `mode`, `quality`, `fps`, `depth` and `lensOrder`. It calls `getFlash()` and `getCameraMode()`; when mode is `Video` and Flash is `On`, it changes the config value to `Torch`. Otherwise it preserves the stored value. That object is passed as the `camera` prop into the sensor item/CameraIcon subtree. The CameraIcon body does not itself pass `camera.flash` to its native view; Video Flash-On is applied by the separate imperative recording path described below.

Sources:
- [Settings setters and Camera UI callbacks](LOCAL_SETTINGS_CONTROL_TRACE_1.72.md#L7783-L8210).
- [LoggerScreen camera configuration object](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L7688-L7748).
- [Camera Settings section and active component path](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L650-L1225).

## 3. CameraIcon device and format resolution

CameraIcon reads its `camera` object from props and passes the relevant values into Vision Camera hooks:

```js
useCameraDevice(cameraType, depth, lensOrder)
useCameraFormat(deviceOrFilteredDevice, getFormatFilters(quality, mode, fps))
```

When depth is enabled and the chosen device is available, the component filters its format list to formats whose `supportsDepthCapture` property is true before selecting the format.

The format selector receives quality, camera mode and target FPS. Thus changes to these settings can affect the selected format/device inputs on a React render. Selection remains device-dependent; the source itself does not prove that the requested combination exists on a particular Android device.

Source: [CameraIcon input, device selection, depth filtering and format selection](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L9760-L9890).

## 4. Native CameraView props

CameraIcon creates the native Vision Camera element with these props:

| Prop | Source behavior |
|---|---|
| `device` | Selected device from `useCameraDevice` |
| `format` | Selected format from `useCameraFormat` |
| `photo` | true only for Images mode |
| `video` | true for Video or Snapshot mode |
| `audio` | true only when the camera audio option is enabled and microphone permission is `granted` |
| `isActive` | Constant true while this view is rendered |
| `fps` | Requested FPS clamped between the selected format's `minFps` and `maxFps` |
| `jpegQuality` | Quality lookup fraction multiplied by 100 |
| `enableDepthData` | true only when the selected format supports depth capture and the depth setting is enabled |
| `exposure` | Derived from the selected format's exposure range and the live slider value |
| `videoHdr`, `photoHdr` | Both false |
| `animatedProps` | Separate animated property object |

The native prop object is rebuilt from the current CameraIcon inputs. The component does not set `isActive` from the LoggerScreen recording state; it sets it to true.

Source: [CameraIcon native CameraView prop object](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L10635-L10745). The native object explicitly contains `ref`, `format`, `style`, `device`, `onInitialized`, `photo`, `video`, `audio`, `isActive`, `fps`, `videoHdr`, `photoHdr`, `jpegQuality`, `enableDepthData`, `exposure` and `animatedProps`; it does not contain `torch`/`flash`. Quality maps and format-filter behavior are summarized in [NATIVE_CAPTURE_ADAPTERS_AND_MEDIA_1.71_1.72.md](NATIVE_CAPTURE_ADAPTERS_AND_MEDIA_1.71_1.72.md#L337-L380).

## 4.1 Video Flash-On: imperative recording option → native torch

The generated 1.72 source trace closes the path that was previously thought missing:

1. LoggerScreen calls `getFlash()` and stores its result in the recording callback closure (pseudo-source 1,447,916–1,447,918).
2. The Video start callback reads the stored value. Only when it equals `On` does it set the recording option to the lowercase string `on`; it builds `{flash, fileType: 'mp4', onRecordingFinished, onRecordingError}` and invokes `camera.current.startRecording(options)` (pseudo-source 1,448,463–1,448,553).
3. Vision Camera's `startRecording(options)` wrapper reads `options.flash`. When the value is `on`, it sets internal `isRecordingWithFlash = true`. Its recording callback resets that state to false on finish/error, then the wrapper forwards the same options to `CameraModule.startRecording(handle, options, callback)` (pseudo-source 941,907–941,971).
4. Android `CameraViewModule.startRecording(viewId, options: ReadableMap, callback)` is the native-module endpoint; it dispatches the options map to its recording coroutine ([CameraViewModule.smali](original-apk-1.72/native-smali/acquisition/smali/com/mrousavy/camera/react/CameraViewModule.smali#L2640)).
5. The Vision Camera native view's React render reads `state.isRecordingWithFlash`; for true it forces the `torch` prop to `on`, otherwise it uses the regular `props.torch`. It passes that value to `NativeCameraView` (pseudo-source 943,631–943,697). The Android `CameraViewManager.setTorch` property setter maps the value to the native torch mode ([CameraViewManager.smali](original-apk-1.72/native-smali/acquisition/smali/com/mrousavy/camera/react/CameraViewManager.smali#L3901)).

**Static conclusion:** Flash=On during Video recording is linked from the Settings getter to the CameraModule recording options and the native CameraView torch prop. This is separate from the CameraIcon preview prop object, which does not directly contain `flash` or `torch`.

**Still unresolved:** the recovered caller path only explicitly sets `options.flash = 'on'` for the `On` value. Exact Off/Auto behavior, still-photo Flash behavior and Snapshot behavior are not established by this chain. Actual hardware torch acceptance, device-specific limitations and capture interruption require runtime tests.

Evidence: [LoggerScreen Video recording callback](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L14952), [Vision Camera recording wrapper](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L14499), [native CameraView torch render path](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L14654), and [CameraViewManager.setTorch](original-apk-1.72/native-smali/acquisition/smali/com/mrousavy/camera/react/CameraViewManager.smali#L3901).

## 4.2 Images and Snapshot Flash options

The still-image callback is distinct from Video recording:

1. LoggerScreen reads and retains `getFlash()` in the Camera callback closure (pseudo-source 1,447,916–1,447,918).
2. In the Images capture callback, LoggerScreen calls `camera.current.takePhoto()` with an options object containing `flash` and `quality`. The mapping is explicit: `Off → off`, `On → on`, `Auto → auto` (pseudo-source 1,448,235–1,448,245).
3. Vision Camera's `takePhoto(options)` wrapper forwards the same options object together with its native view handle to `CameraModule.takePhoto(handle, options)` (pseudo-source 941,545–941,642). Android `CameraViewModule.takePhoto(viewId, options: ReadableMap, promise)` is the native-module endpoint and dispatches that map to its photo coroutine ([CameraViewModule.smali](original-apk-1.72/native-smali/acquisition/smali/com/mrousavy/camera/react/CameraViewModule.smali#L2841)).

Snapshot is a separate path. LoggerScreen calls `camera.current.takeSnapshot({quality})` (pseudo-source 1,448,373–1,448,381); the recovered caller does not include a `flash` field. Do not silently assume Snapshot inherits the Images flash option.

**Static conclusion:** Flash Off/On/Auto selection is forwarded to the native still-photo API in Images mode. Snapshot has no Flash option in the recovered call. This closes the JS caller/bridge option mapping, not the physical camera's observable flash response or hardware support. Video remains separate: the callback explicitly passes `flash: 'on'` only for the On setting; Off/Auto are not explicitly supplied there.

Evidence: [LoggerScreen image capture options](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L20555-L20572), [Vision Camera `takePhoto` native forwarding](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L19281-L19371), [LoggerScreen Snapshot call](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L20709-L20718), and [Android `CameraViewModule.takePhoto`](original-apk-1.72/native-smali/acquisition/smali/com/mrousavy/camera/react/CameraViewModule.smali#L2841).
## 5. Android native prop delivery

The retained Android 1.72 `CameraViewManager.smali` declares React Native view properties and forwards them to the concrete native view (`Lms0;`). Examples:

| CameraViewManager method | Native view operation |
|---|---|
| `setAudio` | `setAudio` |
| `setCameraId` | `setCameraId` |
| `setEnableDepthData` | `setEnableDepthData` |
| `setExposure` | `setExposure` |
| `setFormat` | converts the format map and sets format configuration |
| `setIsActive` | `setActive` |
| `setJpegQuality` | `setJpegQuality` |
| `setMaxFps` / `setMinFps` | sets FPS bounds |
| `setPhoto` / `setVideo` | sets photo/video enablement |
| `setTorch` | maps the string to the native torch enum and sets torch |
 
The manager's `onAfterUpdateTransaction(Lms0;)` calls `ms0.d()` after the base view-manager update transaction. This gives the view a native post-prop-update point at which it can reconcile its configured state.

Evidence:
- [onAfterUpdateTransaction](original-apk-1.72/native-smali/acquisition/smali/com/mrousavy/camera/react/CameraViewManager.smali#L601).
- [setAudio](original-apk-1.72/native-smali/acquisition/smali/com/mrousavy/camera/react/CameraViewManager.smali#L920).
- [setCameraId](original-apk-1.72/native-smali/acquisition/smali/com/mrousavy/camera/react/CameraViewManager.smali#L973).
- [setEnableDepthData](original-apk-1.72/native-smali/acquisition/smali/com/mrousavy/camera/react/CameraViewManager.smali#L1742).
- [setExposure](original-apk-1.72/native-smali/acquisition/smali/com/mrousavy/camera/react/CameraViewManager.smali#L2007) and [setFormat](original-apk-1.72/native-smali/acquisition/smali/com/mrousavy/camera/react/CameraViewManager.smali#L2060).
- [setIsActive](original-apk-1.72/native-smali/acquisition/smali/com/mrousavy/camera/react/CameraViewManager.smali#L2682), [setJpegQuality](original-apk-1.72/native-smali/acquisition/smali/com/mrousavy/camera/react/CameraViewManager.smali#L2788), [setMaxFps](original-apk-1.72/native-smali/acquisition/smali/com/mrousavy/camera/react/CameraViewManager.smali#L2894).
- [setPhoto](original-apk-1.72/native-smali/acquisition/smali/com/mrousavy/camera/react/CameraViewManager.smali#L3115), [setTorch](original-apk-1.72/native-smali/acquisition/smali/com/mrousavy/camera/react/CameraViewManager.smali#L3901), [setVideo](original-apk-1.72/native-smali/acquisition/smali/com/mrousavy/camera/react/CameraViewManager.smali#L3990).

The native `ms0.d()` implementation is not separately retained in the current evidence tree, so this report does not claim its internal session-rebind algorithm. It proves that the manager invokes that hook after updating view props.

## 6. Per-setting classification

| Setting | Static result | Remaining uncertainty |
|---|---|---|
| Camera type (Front/Rear) | Feeds `useCameraDevice`; selected device is passed to native CameraView. | Device switch may force camera-session reconfiguration; in-flight capture behavior is runtime-open. |
| Lens order | Passed into `useCameraDevice`; it changes device preference ordering when the input changes. | Full Settings control/editing path and exact behavior when preferred lens is unavailable need runtime confirmation. |
| Depth | Affects device selection, filters to depth-capable formats, and controls native `enableDepthData`. | Format/device change and actual depth stream availability are hardware-dependent. |
| Image quality | Feeds format filters and native `jpegQuality`; maps to 20/40/80/90. | Format reconfiguration during video capture and quality effect on a current capture need runtime testing. |
| Camera mode | Determines photo/video flags and format filter type. | Switching Images/Video/Snapshot during an active recording may need a session transition; no uninterrupted transition is proven. |
| FPS | Feeds format selection and is clamped against the selected format bounds before reaching CameraView. | Device support and actual delivered frame cadence require runtime verification. |
| Exposure | CameraControls passes the slider value as an exposure prop; native manager exposes `setExposure`. | Whether a slider change while recording is accepted immediately by the current camera device is runtime-open. |
| Flash | Images mode maps stored `Off`/`On`/`Auto` to `off`/`on`/`auto` and passes `{flash, quality}` to `camera.current.takePhoto()`, which forwards the options to native `CameraModule.takePhoto`. Video mode explicitly passes `flash: 'on'` only when stored Flash is `On`; Vision Camera holds `isRecordingWithFlash` and forces native `torch: 'on'` until finish/error. Snapshot calls `takeSnapshot({quality})` without a Flash field. | **Images Flash Off/On/Auto → native takePhoto options is statically traced. Video Flash-On → native torch is statically traced. Snapshot has no Flash option in the recovered caller; Video Off/Auto are not explicitly passed.** CameraIcon preview props still do not directly carry Flash. | Caller/API mapping is closed for Images and Video-On. Runtime-test actual photo flash effect, video torch effect, and Snapshot behavior on supported hardware. Keep Video Off/Auto's omitted option distinct. |
| Audio | CameraView audio is enabled only when the camera audio option is true and microphone permission is granted. | Whether a Microphone enabled/disabled store change rerenders this prop during a running video capture is not proven. |

## 7. Rebuild implications

- Keep camera settings as local state and derive a camera configuration object from the current values.
- Preserve the device-selection and format-selection steps rather than hardcoding one camera or format.
- Pass resolved device/format, photo/video/audio flags, clamped FPS, JPEG quality, depth and exposure to the native camera view.
- Treat native view prop updates as the reconfiguration interface; do not model camera settings as CSV sensor-frequency changes.
- Keep camera device/format support, permission state and runtime configuration failures in scope. Do not copy subscription/Study/premium UI locks.
- Do not promise that camera type, mode, format or FPS can change without interrupting an active video capture until the original APK is tested on hardware.
- Keep Flash mode-specific: Images passes explicit Off/On/Auto values to `CameraModule.takePhoto`; Video-On reaches `CameraViewModule.startRecording` and is rendered as native `torch: 'on'`; Video Off/Auto are not explicitly passed; Snapshot sends only quality to `takeSnapshot`. Do not collapse these into one generic CameraView preview prop.

## 8. Runtime fixtures still required

| Fixture | Action while previewing/recording | Observe |
|---|---|---|
| Camera type | Switch Front/Rear | Selected device, CameraView update, preview interruption and active video capture outcome |
| Image quality | Change each quality level | Selected format, JPEG quality and whether an in-flight video is affected |
| Mode | Switch Images/Video/Snapshot | Photo/video flags, view reconfiguration and resulting media file |
| FPS | Change 15/30/60 | Selected format bounds and actual frame cadence |
| Depth | Enable/disable on supported and unsupported devices | Format filtering, depth stream and fallback/error behavior |
| Exposure | Move slider during a recording | Immediate exposure response and capture metadata |
| Flash | Images: Off/On/Auto; Video: Off/On/Auto; Snapshot | Confirm still-photo flash effect, Video-On torch effect, behavior when Video setting is Off/Auto, and Snapshot's no-flash-option behavior |
| Audio | Toggle Microphone while video is active | CameraView audio prop, recorder behavior and saved file audio track |

Static Hermes and Smali evidence does not substitute for these physical-device observations.
