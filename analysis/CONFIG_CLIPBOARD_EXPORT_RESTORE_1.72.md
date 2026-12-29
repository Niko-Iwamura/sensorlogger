# Sensor Logger Android 1.72 — configuration clipboard export and restore

**Target:** original Android Sensor Logger 1.72 only.  
**Status:** JavaScript, Android TurboModule bridge and native Zstandard JNI implementation STATIC CLOSED; original payload byte-compatibility and persistence RUNTIME OPEN. See [Zstandard native JNI static trace](ZSTD_NATIVE_JNI_STATIC_TRACE_1.72.md).  
**Scope:** local Settings import/export contract only. Study/account/cloud workflows are documented as exclusions, not local parity requirements.

## Executive result

The Settings clipboard feature serializes a selected configuration object as compact JSON, compresses it with the app's `compress` helper at level `10`, converts the compressed bytes to Base64, and prefixes the result with `sensorlogger://config/`.

Import reverses that envelope, normalizes selected compatibility fields, validates the configuration, then merges accepted settings into the existing Settings state. It is not a wholesale replacement of the user's settings.

The codec family is Zstandard: Metro module `1316` wraps the native TurboModule `BackgroundSensorsZstd`; module `295` supplies React Native APIs/`TurboModuleRegistry`, not compression. Pako is a separate bundled module and is not used by this wrapper. The Android TurboModule implementation is extracted in `original-apk-1.72/native-smali/zstd/`, and its exact string/byte conversions are documented. The native library is recovered from `split_config.arm64_v8a.apk`, and the exported JNI compression/decompression functions have been statically traced through AArch64 disassembly, including frame-size requirements and exception behavior. See [the native JNI trace](ZSTD_NATIVE_JNI_STATIC_TRACE_1.72.md). Original clipboard byte-round-trip and durable-persistence validation remain runtime work.

## Evidence map

| Path | Source anchors | What is proven |
|---|---|---|
| Settings copy action | HBC pseudo-source 1183358–3373; component #18701 | Calls `getExportable(settings, false)`, prepends `sensorlogger://config/`, and writes to clipboard. |
| Export serializer | `getExportable`, function #13677; pseudo-source 569775–569887 | Allowlist selection, special-field normalization, compact JSON, compression level 10, Base64 encoding. |
| Decoder | `decodeConfig`, function #13678; pseudo-source 568985–569058 | Prefix removal, Base64 decode, decompression, JSON parse, file-format/file-name normalization, catch/fallback behavior. |
| Restore routine | `restoreFromExported`, function #13679; pseudo-source 569890–570219 | Merge semantics, import flags, allowlist, legacy product gates/caps, sensor validation, Sensor Zoo validation, and error/no-op returns. |
| Notification preflight | `promptNotificationsForConfig`, function #32923; pseudo-source 695939–696075 | Detects imported local notification needs and runs the platform permission flow. |
| Deep-link route | `handleUrlOrScheme` #13674, `handleUrl` #15543; pseudo-source 580529–580538 and 689360 onward | Normalizes recognized links, identifies config URLs, asks for confirmation, then applies import. |
| UI callers | deep-link async callback #36695 and updater #38385; clipboard callback #37883 and updater #39049 | Both local import entry points run the notification preflight and apply the result through a functional Settings state updater. |

The reproducible source windows and raw HBC function bodies are in [ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md). Function IDs are bundle-specific anchors, not public APIs.

## Native implementation evidence

The exact library is `lib/arm64-v8a/libsensorlogger-parquet.so` in the 1.72 arm64 split APK. Its SHA-256, ABI, ELF metadata, dynamic JNI exports, error strings with file offsets and AArch64 wrapper disassembly are recorded in [the native JNI static trace](ZSTD_NATIVE_JNI_STATIC_TRACE_1.72.md) and its referenced manifest/report. Compression uses the requested integer level and no dictionary. Decompression requires a Zstandard frame with a known content size and rejects invalid/unknown-size frames. Native errors propagate synchronously through the TurboModule as Java exceptions; the bridge does not translate them locally.

## 1. Export envelope

### Settings clipboard action

The Settings copy callback:

1. Calls `getExportable(settings, false)`.
2. Concatenates the literal prefix `sensorlogger://config/`.
3. Calls Clipboard `setStringAsync` with that string.

The helper's other Boolean mode builds an app URL form (`APP_URL + "config/" + payload`); the Settings clipboard action explicitly passes `false` and constructs the deep-link scheme itself.

### Exportable top-level settings

The serializer iterates a fixed 60-key allowlist. It omits values that are null/undefined; it does not omit ordinary false, zero or empty-string values merely for being falsy.

```text
workflow
camera
sensorState
http
mqtt
meshtastic
pushInterruptions
stream
flash
imageQuality
additionalLocation
uncalibrated
watchHighRateMotion
checkpoint
checkpointHours
checkpointMode
confirmEnding
liveActivity
fileFormat
fileName
coordinatesCloaking
rssiThreshold
enableSmartName
cameraDepth
cameraMode
cameraFps
cameraLensOrder
bluetoothScanningDuration
keepAwake
proximityLock
resampling
numericDownsampling
numericDownsamplingAbs
categoricalDownsampling
upsampling
parquetPrecision
parquetCompression
rulesEnabled
rulesLogging
rulesRateLimit
rules
standardise
locationNavigation
cachedNames
smartNamePriority
contributeSamplingReference
annotationPresets
humanReadableTimestampsFormat
decodingEnabled
gattMode
ntp
zooOrientation
zooStepCounter
zooCompass
zooLocation
zooSystemBackup
audioIndicator
intervalTone
intervalToneSeconds
intervalToneType
```

The `sensorState` export is special: it builds a nested object excluding keys whose names start with the literal lowercase prefix `bluetooth`. This means dynamic Bluetooth sensor state is not copied in the ordinary exported settings payload.

### Compatibility transformations

Two derived fields are added outside the 60-key list:

- `keepAwake === "On & Black"` is serialized as `keepAwake: "On & Dim"` plus `keepAwakeBlack: true`.
- `fileFormat === ".parquet.zip"` is serialized as `fileFormat: ".zip"` plus `fileFormatParquet: true`.

The decoder restores `.parquet.zip` when the Parquet flag is present. The restore routine also uses the Keep Awake compatibility flag to restore `"On & Black"` when the imported value was normalized to `"On & Dim"`.

### Serialization

The final payload is:

```text
Base64(Buffer.from(compress(JSON.stringify(exportObject), 10)))
```

The JSON call uses compact output (no indentation). The Base64 data follows the `sensorlogger://config/` prefix.

## 2. Decoder

`decodeConfig`:

1. Removes the `sensorlogger://config/` prefix from the supplied string.
2. Decodes the remaining text using `Buffer.from(payload, "base64")`.
3. Converts the resulting buffer to an array of bytes.
4. Calls the app's `decompress(bytes)` helper.
5. Parses the decompressed text with `JSON.parse`.
6. Normalizes `fileFormat` with the app's current file-format helper.
7. Restores the Parquet ZIP variant when the derived Parquet flag is true.
8. Derives `fileName` with the app's filename helper.

Decode errors are caught and logged. When an error label is supplied, the helper displays a translated error alert. Its failure result is an empty object, which causes the restore helper to preserve the existing configuration.

The deep-link path first normalizes supported `sensorlogger://` and recognized HTTPS app/link URLs before dispatching to the config handler.

## 3. Restore semantics

### Merge, not replacement

For the ordinary settings import path, the helper decodes the payload and checks whether it has enumerable keys. An empty/invalid result returns the previous state unchanged.

When the decoded object does not contain the special `merge` field, the helper constructs a new object by copying the existing state and then overlaying accepted imported settings. Unrecognized or missing keys do not clear existing values.

There is a separate legacy `merge` branch that handles `http` and `mqtt` data. That branch is remote-service configuration and is outside the local rebuild target.

### Allowed keys and original product behavior

Restore iterates the same 60-key allowlist. The original implementation then applies three plan-oriented filters when the relevant Boolean flags are false:

- A 19-key subscription filter omits some fields for free/unsubscribed state.
- A rules array is truncated to one element.
- An annotationPresets array is truncated to three elements.

A separate flag can skip nine export-related fields (`fileFormat`, `fileName`, `resampling`, `numericDownsampling`, `numericDownsamplingAbs`, `categoricalDownsampling`, `upsampling`, `parquetPrecision`, `parquetCompression`).

The Settings clipboard and config-link callers pass all three behavior flags as `false`, so the original app applies its plan rules. These limits and subscription omissions are business restrictions, not data-integrity requirements. **Do not implement them in the rebuild.** The rebuild should accept arbitrary valid rule/preset counts and the supported local export options, subject only to real OS, hardware, filesystem and resource constraints.

### Sensor-state validation

The imported `sensorState` must be a non-null object and must not be an array. An invalid shape aborts the import and returns the previous state.

The helper compares sensor-state keys to the currently available sensor catalogue. Keys not recognized as available are removed, except keys starting with the lowercase prefix `bluetooth`, which are retained. When unsupported sensor keys are removed, the app shows a translated unavailable-sensors alert containing the removed names.

This availability reconciliation is distinct from the original paid-feature filtering and is a reasonable local integrity check, provided the rebuild's sensor catalogue accurately reflects available local hardware/adapters.

### Sensor Zoo validation

After constructing the candidate state, the helper calls `checkZooParams(candidateState)`. If it reports invalid Sensor Zoo configuration, the original app displays an error (“Invalid Sensor Zoo configuration in import.”) and returns the previous state rather than applying the candidate.

This is a genuine structural/configuration validation branch, not a subscription gate. The rebuild should preserve equivalent validation but should not copy arbitrary caps or premium restrictions.

### Incomplete restoration and error behavior

The original helper can display an incomplete-restoration alert when subscription fields or capped arrays were omitted. Those omissions are solely due to the original product rules and should disappear in the rebuild.

Other validation failures return the old state:
- invalid/missing Sensor Zoo `sensorState` shape;
- invalid Sensor Zoo parameters;
- an empty or malformed decoded object.

The static path proves the function returns the old state on those branches. It does not by itself prove how every alert is presented on-device or whether the state update is durably persisted.

## 4. Import routes and notification permissions

### Clipboard restore

The Settings clipboard callback reads `getStringAsync()`, runs `promptNotificationsForConfig`, and then passes a functional updater to the Settings component's `setState`. That updater calls `restoreFromExported` with the clipboard text, current state, and all three behavior flags set to false; it supplies the translated restore-failure message.

This proves that the helper's merged return object is applied to the live Settings state. It does not establish a separate durable-storage commit at this callback boundary.

### Config deep link

The `handleUrl` route detects `sensorlogger://config/`. If an active Study context is present, the original app shows a refusal alert; otherwise it asks for confirmation before import. The confirmed callback runs the same notification preflight and then uses a separate functional state updater that calls the same restore helper. The link path supplies a different failure message.

The Study-context refusal and the Study editor's other uses of the same helper are not part of local settings parity.

### Notification preflight

The helper determines whether the candidate config needs notifications when either:

- `pushInterruptions.notify === true`, or
- any imported rule has a `then` action with `type === "notification"`.

When required, it checks the platform's notification permission state. It avoids requesting again if permission is already sufficient, requests when the platform says it can ask again, and otherwise presents the user with an option to open system Settings.

This is a local OS permission concern and belongs in the rebuild for local notifications/rule actions. The original subscription-based filtering around `pushInterruptions` does not.

## 5. Compression backend — remaining uncertainty

The serializer calls the app wrapper `compress(value, 10)`; the decoder calls `decompress(byteArray)`. The wrapper delegates to `default.compress` and `default.decompress` on its first imported dependency. The module registration/import chain identifies that dependency as Metro module ID `295` (the sibling dependency is `1316`).

Pako's Deflate/Inflate implementation is present elsewhere in the bundle as a separate module (registration around pseudo-source 1,417,433; functions and public Deflate/Inflate exports around 1,416,800–1,433,050). It is not the dependency used by the configuration wrapper: the recovered module chain points to the native `BackgroundSensorsZstd` TurboModule.

The reproducible source trace now includes the module `295` and `1316` registrations and the `BackgroundSensorsZstd` factory. The remaining static/native work is to extract the concrete Android module implementation and establish its input/output type handling, compression-frame details and exception mapping. Do not treat the JavaScript wrapper alone as proof of every native failure behavior.

## 6. Local rebuild contract

Implement a dedicated local configuration schema and import/export service:

1. Define an explicit allowlist of **local** settings. Exclude cloud/remote settings such as HTTP/MQTT/Meshtastic streaming and account/Study/workflow-only configuration; do not blindly copy the original 60-key list.
2. Preserve meaningful local preferences, including camera and sensor selection, sampling-related settings, local BLE decoder/discovery settings, local Rule Engine settings, Sensor Zoo configuration, annotations, naming and local export options where the rebuild supports them.
3. Preserve compatibility transformations only when the corresponding local feature exists and has a clear model (for example, Keep Awake mode or Parquet ZIP format).
4. Treat import as a validated merge by default. Missing keys should not clear existing user settings. Offer an explicit reset/replace operation separately, rather than overloading import.
5. Validate types, enum values, sensor availability and Sensor Zoo parameters before committing the candidate state. Apply the candidate atomically so a failed import leaves the existing configuration untouched.
6. Keep OS notification permission requests tied to imported local notification/rule settings. Permission grants are platform state and should not be serialized as ordinary app preferences.
7. Do not enforce the original subscription filter, one-rule cap, three-preset cap, or nine-field product restriction. Do not invent arbitrary bounds.
8. The codec family is now known (Zstandard), but do not claim full wire compatibility until the native method implementation is inspected and a captured original payload is round-tripped.

## 7. Static/runtime boundary

**Statically resolved:** export allowlist and transformations, JSON/compress/Base64 call order, prefix and reverse decode path, restore merge behavior, import flags used by local Settings/link callers, sensor-state filtering, Sensor Zoo validation, notification-preflight logic, and state-updater wiring.

**Still open at the native boundary:** concrete Android implementation behind `BackgroundSensorsZstd`, including exact argument/result conversions and failure mapping. The JavaScript codec selection is statically identified as Zstandard.

**Runtime still required:** capture real clipboard payloads from the original 1.72 app; verify round-trip decoding with the original app; test invalid payloads, sensor catalogue differences, permission denial/settings redirection, and whether Settings state changes are persisted across app restart. GitHub Actions generation success is not a device/runtime test.

## Reproducible evidence

- [ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md) — source windows and raw HBC bodies for the serializer, decoder, restore helper, Settings/deep-link callers and notification helper.
- [STATIC_COVERAGE_GAP_AUDIT_2026-12-29.md](STATIC_COVERAGE_GAP_AUDIT_2026-12-29.md) — updated remaining static gap list.
- [ANALYSIS_TODO.md](ANALYSIS_TODO.md) — active workboard and next static tasks.

