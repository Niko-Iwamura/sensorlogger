# Camera settings and active CameraView reconfiguration — Android 1.72

**Target:** original Android Sensor Logger 1.72 only.  
**Status:** Settings/store → LoggerScreen camera config → CameraIcon hooks → native CameraView property delivery is statically traced. Device/session acceptance during an active still/video capture remains runtime-open.  
**Scope:** local camera preview and saved media capture. Subscription/Study/premium flags are excluded from the rebuild requirements.

## 1. Conclusion

Camera configuration is not merely stored UI state. The recovered path is:

1. Settings handlers call local store setters for camera type, flash, image quality, mode, FPS and depth.
2. LoggerScreen reads the camera getters and constructs a camera configuration object.
3. CameraIcon receives that object and resolves a device using `useCameraDevice(cameraType, depth, lensOrder)`.
4. It resolves a compatible format using `getFormatFilters(quality, mode, fps)` and `useCameraFormat`.
5. It renders the native Vision Camera view with the resolved device/format and explicit photo, video, audio, FPS, JPEG quality, depth and exposure props.
6. The native CameraViewManager exposes setters for corresponding view properties. After React Native applies a prop transaction, `onAfterUpdateTransaction` calls the native view's `d()` update method.

This is a real JS→native-view configuration path. If the mounted LoggerScreen/CameraIcon rerenders after a store update, changed settings can be delivered to the existing native view. It is not proof that every change is accepted immediately by the camera hardware, that an in-flight photo/video operation can be altered without interruption, or that a device/format change avoids session reconfiguration.

## 2. Store setters and LoggerScreen configuration

The camera Settings controls call store setters that patch the relevant local state keys:
- `setFlash` patches `flash`;
- `setImageQuality` patches `imageQuality`;
- `setCameraMode` patches `cameraMode`;
- `setCameraFps` patches `cameraFps`;
- `setCameraDepth` patches `cameraDepth`.

The camera type control calls the camera-setting action; the retrieved UI maps Front/Rear to the stored values. The control wrappers include original subscription/Study presentation logic, but that is a product gate and is not part of this rebuild.

At render time, LoggerScreen constructs a camera configuration object carrying `flash`, `cameraType`, `isAudioEnabled`, `mode`, `quality`, `fps`, `depth` and `lensOrder`. It calls `getFlash()` and `getCameraMode()`; when mode is `Video` and Flash is `On`, it changes the config value to `Torch`. Otherwise it preserves the stored flash value. The object is passed as the `camera` prop into the sensor item/render path. This proves store-state translation and prop carriage to the CameraIcon subtree, but not a native torch update.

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
| Flash | LoggerScreen maps stored Flash=On + Video mode to `Torch` in the `camera` config passed to the sensor item/CameraIcon subtree. However, the recovered CameraIcon render body does not read `camera.flash`, and the native CameraView props contain no `torch`/`flash` prop or corresponding animated prop. The manager's `setTorch` setter exists but is not linked to this setting in the retained path. | **Settings state and mode-dependent `Torch` mapping are proven; delivery to an active CameraView/native torch is not.** There may be another capture-options consumer or an omitted path; do not claim Flash parity until it is found. |
| Audio | CameraView audio is enabled only when the camera audio option is true and microphone permission is granted. | Whether a Microphone enabled/disabled store change rerenders this prop during a running video capture is not proven. |

## 7. Rebuild implications

- Keep camera settings as local state and derive a camera configuration object from the current values.
- Preserve the device-selection and format-selection steps rather than hardcoding one camera or format.
- Pass resolved device/format, photo/video/audio flags, clamped FPS, JPEG quality, depth and exposure to the native camera view.
- Treat native view prop updates as the reconfiguration interface; do not model camera settings as CSV sensor-frequency changes.
- Keep camera device/format support, permission state and runtime configuration failures in scope. Do not copy subscription/Study/premium UI locks.
- Do not promise that camera type, mode, format or FPS can change without interrupting an active video capture until the original APK is tested on hardware.
- Keep Flash state/mode translation separate from native torch control. Do not pass a presumed `torch` prop merely because CameraViewManager supports one; trace a real consumer first.

## 8. Runtime fixtures still required

| Fixture | Action while previewing/recording | Observe |
|---|---|---|
| Camera type | Switch Front/Rear | Selected device, CameraView update, preview interruption and active video capture outcome |
| Image quality | Change each quality level | Selected format, JPEG quality and whether an in-flight video is affected |
| Mode | Switch Images/Video/Snapshot | Photo/video flags, view reconfiguration and resulting media file |
| FPS | Change 15/30/60 | Selected format bounds and actual frame cadence |
| Depth | Enable/disable on supported and unsupported devices | Format filtering, depth stream and fallback/error behavior |
| Exposure | Move slider during a recording | Immediate exposure response and capture metadata |
| Flash | On/Off/Auto and Video Torch | Exact prop, native torch state and photo/video effect |
| Audio | Toggle Microphone while video is active | CameraView audio prop, recorder behavior and saved file audio track |

Static Hermes and Smali evidence does not substitute for these physical-device observations.
