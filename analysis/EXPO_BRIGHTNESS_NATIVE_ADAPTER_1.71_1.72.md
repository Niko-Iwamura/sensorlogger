# Expo Brightness native adapter — 1.71 / 1.72

**Status:** native implementation and app capture call path statically traced; no runtime validation.  
**Evidence:** DEX method/code-item analysis of base APK classes2.dex and Hermes pseudo-source.  
**Version comparison:** normalized DEX instruction streams and referenced symbols match for the module and its helper classes.

## 1. Main result

The app's Brightness capture source is not a SensorManager sensor. It polls ExpoBrightness.getBrightnessAsync() and emits a JS object containing the brightness value:

    { "brightness": <float> }

The capture path uses getBrightnessAsync(), not getSystemBrightnessAsync(). Native getBrightnessAsync() reads the current Activity window's WindowManager.LayoutParams.screenBrightness override; if the window is using the system default sentinel (-1), it falls back to the current system brightness. The value is normalized to approximately 0..1.

This means the recorded Brightness value is the effective brightness for the app window, including an app-specific override when present, rather than simply the raw system slider setting.

## 2. Source anchors

The Expo module name is ExpoBrightness. R8-obfuscated implementation classes in classes2.dex:

- Lsc0: module definition and brightness/system-setting helpers.
- Lqc0: getter/restore/permission AsyncFunction implementation.
- Lrc0: setter/permission AsyncFunction implementation.
- Ltc0: permission-related exception helper.

Exact DEX code-item anchors:

| Class / method | 1.71 code offset | 1.72 code offset | Code units |
|---|---:|---:|---:|
| Lsc0.definition | 0x1295cc | 0x129614 | 1594 |
| Lsc0.a(int) | 0x12a380 | 0x12a3c8 | 21 |
| Lsc0.b() | 0x12a2f0 | 0x12a338 | 64 |
| Lsc0.c() | 0x12a2cc | 0x12a314 | 9 |
| Lqc0.invoke | 0x129078 | 0x1290c0 | 390 |
| Lrc0.invoke | 0x1293b4 | 0x1293fc | 244 |
| Ltc0.<init> | 0x12a3d4 | 0x12a41c | 7 |

The module definition exposes:

- requestPermissionsAsync
- getPermissionsAsync
- setBrightnessAsync
- getBrightnessAsync
- getSystemBrightnessAsync
- setSystemBrightnessAsync
- restoreSystemBrightnessAsync
- isUsingSystemBrightnessAsync
- getSystemBrightnessModeAsync
- setSystemBrightnessModeAsync

It also declares the Expo.brightnessDidChange event.

The AndroidManifest declares android.permission.WRITE_SETTINGS. This is special app-op access, not an ordinary runtime dangerous permission.

## 3. App capture path

Hermes pseudo-source around 1459310–1459505 contains getBrightnessUpdates:

1. Calls the ExpoBrightness getBrightnessAsync wrapper.
2. Receives the native float.
3. Returns it under the brightness property.
4. The common event ingestion/recording pipeline adds the source identity and timestamp.

The app's Brightness default sample period is 1000 ms. It is therefore polled by the JS capture adapter; the native Expo brightness-change event is not the path used by this recorder function.

If the native ExpoBrightness method is unavailable, the JS wrapper throws an UnavailabilityError; the capture adapter's catch path handles the failure rather than substituting a SensorManager reading.

## 4. Effective brightness read

Lqc0.invoke dispatches the getter operations. The getBrightnessAsync path reads:

    Activity.getWindow()
      .getAttributes()
      .screenBrightness

If screenBrightness is non-negative, that window override is returned. If it is negative (the Android default/system-brightness sentinel), the code calls Lsc0.b() and returns the system-derived value instead.

getSystemBrightnessAsync calls Lsc0.b() directly and therefore ignores a window-specific override.

### System brightness normalization — Lsc0.b()

The helper reads Settings.System.screen_brightness_mode:

- Automatic mode (raw value 1): reads screen_auto_brightness_adj and calculates (adjustment + 1) / 2.
- Manual mode: reads screen_brightness, parses the integer and calculates (brightness - 1) / 254.

The resulting values are normalized to the 0..1 range expected by the app's Brightness source. The manual path reflects Android's 1..255 brightness integer range; the automatic path maps the -1..1 adjustment to 0..1.

## 5. Window-level brightness controls

The native module separates the app window override from global system brightness:

- setBrightnessAsync(value) writes value to the current Activity window's LayoutParams.screenBrightness and applies the updated attributes.
- restoreSystemBrightnessAsync() writes -1.0f to screenBrightness, removing the window override and returning control to system brightness.
- isUsingSystemBrightnessAsync() tests whether the window is using that system-default state.
- getBrightnessAsync() returns the window override when present, otherwise the normalized system value.

These window-level operations do not require WRITE_SETTINGS access; they modify the current Activity window.

## 6. Global system brightness controls

Global settings operations use Settings.System and check Settings.System.canWrite(context).

- getSystemBrightnessAsync() returns the normalized global value from Lsc0.b().
- setSystemBrightnessAsync(value) checks canWrite; if access is absent, it throws the module's permission-related exception. When permitted, it switches screen_brightness_mode to manual (0), then writes screen_brightness as round(1 + 254 * value).
- getSystemBrightnessModeAsync() maps the Android setting into the module's exposed mode values.
- setSystemBrightnessModeAsync(mode) checks canWrite and maps exposed mode 1 to Android automatic mode 1, and exposed mode 2 to Android manual mode 0.
- Lsc0.a(int) accepts only the exposed mode values 1 and 2; other values throw RuntimeException("Unsupported brightness mode ...").

The module also exposes getPermissionsAsync() and requestPermissionsAsync() for the special WRITE_SETTINGS access. The exact settings-screen return timing should be runtime-tested; callers must not assume that opening the settings page itself grants the permission.

## 7. 1.71 versus 1.72

The following code was normalized by resolving DEX method, field and string references rather than comparing raw indices:

- Lsc0.definition / a / b / c
- Lqc0.invoke
- Lrc0.invoke
- Ltc0 constructor

The normalized instruction streams and referenced symbols match. Raw code-item offsets differ, but no behavioural change was found in the Brightness native adapter.

## 8. Kotlin rebuild contract

- Model Brightness as a software display-state adapter, not a physical sensor.
- Keep window override and global system brightness as separate values.
- For capture parity, read the effective window value and fall back to normalized system brightness when the window attribute is -1.
- Preserve the 1..255 manual and -1..1 automatic normalization formulas.
- Keep global setters behind explicit WRITE_SETTINGS capability checks; do not request this special access merely to read the Brightness capture source.
- Preserve the app's 1000 ms polling cadence unless the user changes its sampling setting.
- Keep the system-brightness mode mapping explicit; do not leak Android's raw 0/1 values into the app's 1/2 enum contract.
- Treat Expo.brightnessDidChange as a separate event capability; do not substitute it for the original polling capture path without validation.

## 9. Runtime fixtures still required

- Window screenBrightness = -1, 0, 0.5 and 1.
- System manual brightness raw values 1, 128 and 255.
- Automatic adjustment values -1, 0 and 1.
- Window override while global system brightness changes.
- setBrightnessAsync followed by restoreSystemBrightnessAsync.
- WRITE_SETTINGS absent/present, request flow and return to app.
- setSystemBrightnessAsync with boundary values 0 and 1.
- set/get system brightness mode mapping.
- Activity absent or finishing while getBrightnessAsync runs.
- Screen off, lock screen, app background and Activity recreation.

