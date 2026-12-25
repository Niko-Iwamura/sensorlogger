# Android Headphone source capability and permission gate — Sensor Logger 1.72

**Target:** original Android APK 1.72 only  
**Branch:** `inspect-original-apks`  
**Evidence:** raw 1.72 Hermes HBC and Android bridge Smali; cross-reference to the native `mz7` source map  
**Runtime validation:** not performed

## 1. Result

The Android 1.72 app does not expose a grantable Headphone permission.

The adapter method `hasHeadphonePermission()` is a four-byte HBC function which unconditionally returns `false`. Its permission UI wrapper maps every result except the literal `"always"` to `"denied"`. The recording permission gate also has a dedicated `headphone` branch that immediately returns `false`; it does not call an Android permission API or ask the user to grant one.

Separately, the Android native sensor inventory is a finite map of supported Android sensor sources. That map includes the documented Android sensor types and fused/GPS/network Location pseudo-types, but no `headphone` source. The bridge's `getSensors()` enumerates only that map and returns names whose native sensor resolves through `Llz7.g(name)`. As a result, a physical Android sensor cannot become the app's Headphone source merely by being present in `SensorManager.getSensorList()`.

**Rebuild interpretation:** do not present Headphone as a permission that can be fixed in Android Settings. Preserve it as unavailable on the Android platform unless a separate, explicit implementation is added. Do not silently substitute ordinary accelerometer or gyroscope data for the Headphone-specific stream.

## 2. Adapter capability method: unconditional false

The Android adapter factory is HBC Function **#1322** at `0x00478b95`. It exports the following method in its bridge object:

- HBC Function **#13045**, name `hasHeadphonePermission`, at `0x0050db38`.
- Function length: 4 bytes.
- Raw bytecode:

```text
00000000: LoadConstFalse r0
00000002: Ret r0
```

There is no permission API call, OS-version branch, device feature check, Bluetooth check, or user prompt in this method. Its result is always Boolean false.

The same adapter object exposes `getSensors()` as HBC Function **#13044** at `0x005d2ae5`, which delegates to the native bridge. Headphone capability is not inferred from that inventory method.

## 3. Permission UI maps it to denied

The app's permission-status component is HBC Function **#16112**, `checkSensorPermissions`, at `0x006196fa`. Its asynchronous effect calls the adapter's `hasHeadphonePermission()` and builds a status object for the Headphone entry.

The generated status callback checks whether the result equals the string `"always"`:
- equals `"always"` → `Headphone: "ready"`;
- any other value → `Headphone: "denied"`.

The actual adapter returns Boolean false, not the string `"always"`, so the status is always denied.

A second explicit wrapper covers requests from the sensor-permission flow:

- HBC Function **#21624**, `requestSensorPermissionWrapper`, at `0x006b9395`.
- When the requested source is `"Headphone"`, it calls `hasHeadphonePermission()`.
- Its result callback returns `"ready"` only when the value equals `"always"`; otherwise it returns `"denied"`.
- This branch does not call `requestSensorPermission`, Camera permission APIs, or any Android runtime permission API.

## 4. Recording permission gate also refuses Headphone

The source-level recording permission helper is inner async generator HBC Function **#36040** at `0x008b280e` (1,140 bytes).

Its source-name dispatch includes `location`, `microphone`, `headphone`, `pedometer`, and `activity`. For `headphone`, the direct branch is:

| Relative HBC offset | Instruction | Meaning |
|---:|---|---|
| `0x0358` | `JStrictEqual r24, "headphone" → 0x03a2` | Select the Headphone special case. |
| `0x03a2–0x03ad` | Return generator result `{value: false, done: true}` | Permission gate rejects the source. |

This branch returns false directly. It does not call `Audio.getPermissionsAsync` (the separate Microphone branch), `Pedometer.getPermissionsAsync`, or a native Headphone permission method.

## 5. Native Android inventory has no Headphone source

The 1.72 native bridge method `ReactNativeBackgroundSensorsModule.getSensors(Promise)` is retained in the acquisition Smali artifact at lines 8442–8489. It:

1. Iterates the key set of native map `mz7.w`.
2. Calls `Llz7.g(name)` for each mapped source.
3. Appends the source name only when a corresponding Android `Sensor` resolves.
4. Resolves the resulting array.

The complete source/type map recovered from `mz7.<clinit>` (summarized in [the native acquisition report](NATIVE_SENSOR_ACQUISITION_LLZ7_1.71_1.72.md), section 3) contains the supported Android sensor mappings plus fused, network and GPS Location pseudo-sources. It contains no `headphone` entry. The app-level sampler table does contain a `headphone: 10` value, but a sampler value is not proof of native hardware support; the permission and native inventory gates above still reject/exclude the source.

The separately observed Watch/peer event path (for example `watchMicrophone`, `watchLocation`, and `watchBarometer`) is not Headphone sensor acquisition and must not be used as evidence that Android Headphone motion data is supported.

## 6. Rebuild contract

- On Android, represent the original Headphone source as unsupported/unavailable unless a new source implementation is deliberately added.
- Do not display a runtime permission prompt that cannot succeed.
- Do not add `headphone` to the Android native sensor inventory by guessing a sensor type.
- Do not alias Headphone to device Accelerometer/Gyroscope; the app's plot schema has separate `headphoneAccelerometer`, `headphoneGravity`, and `headphoneGyroscope` inputs.
- Keep this platform capability separate from Microphone permission and Bluetooth permissions.
- Any future Headphone implementation needs its own evidence for hardware/API availability, event payload, coordinate frame, timestamp clock, permission model and lifecycle.

## 7. Exact evidence anchors

| Claim | Evidence |
|---|---|
| Adapter exports `hasHeadphonePermission` | HBC factory #1322 at `0x00478b95`, closure creation at factory-relative `0x006c` |
| Permission method always false | HBC #13045 at `0x0050db38`, `LoadConstFalse` at relative `0x00`, `Ret` at `0x02` |
| Permission status mapping | HBC #16112 at `0x006196fa`, async effect closure #27373; success mapping around pseudo-source 933100–933180 |
| Request wrapper maps Headphone to denied | HBC #21624 at `0x006b9395`, Headphone branch offsets `0x000e–0x0076`; callback #30378 |
| Recording permission gate returns false | HBC #36040 at `0x008b280e`, Headphone branch relative `0x0358` → `0x03a2` → false result `0x03ad` |
| Native inventory only enumerates mapped sources | `ReactNativeBackgroundSensorsModule.getSensors(Promise)`, 1.72 Smali lines 8442–8489; iterates `mz7.w`, filters through `Llz7.g(name)` |
| Native map lacks Headphone | `mz7.<clinit>`; complete source/type map and evidence anchors summarized in [native acquisition report](NATIVE_SENSOR_ACQUISITION_LLZ7_1.71_1.72.md), section 3 |

**Conclusion:** the Android app's Headphone source is statically unavailable, not merely permission-denied by the user. This report does not generalize that limitation to iOS or other Sensor Logger builds.
