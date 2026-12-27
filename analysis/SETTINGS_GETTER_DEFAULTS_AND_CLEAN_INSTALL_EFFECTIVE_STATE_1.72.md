# Sensor Logger Android 1.72 — settings getter defaults and clean-install effective state

**Target:** original Android 1.72 only  
**Branch:** inspect-original-apks  
**Evidence:** 1.72 Hermes v99 pseudo-source, StateProvider and settings selector module.  
**Evidence class:** static. This records getter fallback behavior, not a physical-device first-install interaction capture.

**Rebuild scope:** Do not reproduce paid/free accent palettes, subscription visibility, premium settings, quota or other app-imposed product restrictions. Every local setting/format/color supported by the device is available. Preserve only actual Android permission, hardware/API, shell/process and filesystem constraints; getter defaults remain useful behavioral evidence.

## 1. The important distinction: persisted state vs effective setting

The clean-install state object is deliberately small:

~~~javascript
{
  sensorState: {},
  recordings: []
}
~~~

The startup loader reads AsyncStorage key `state`. When the key exists, its parsed properties overlay this base object. It separately adds hardware inventory under `sensors`; this does not seed a per-source `sensorState.Location.speed` preference. The loader generates and persists a `uniqueId` when none exists.

Many settings are therefore **not materialized as properties in the clean-install object**. Their effective first-use values are produced by getters that substitute a fallback when a property is nullish. A missing getter fallback is not the same as a zero, false or empty setting; several selectors simply return undefined and let a later layer decide.

See [Location frequency and clean-install state](LOCATION_FREQUENCY_ADJUSTMENT_AND_MAX_DEFAULT_1.72.md) for the full initial-state merge and Location's specific zero-millisecond sampling fallback.

## 2. Local recording and device defaults

| Getter | Stored key | Missing/null fallback | Notes |
|---|---|---|---|
| `getWorkflow` | `workflow` | `Classic` | The classic recording workflow is the effective first-use selection. |
| `getEnableSmartName` | `enableSmartName` | `true` | Smart Name is enabled unless explicitly disabled. |
| `getSmartNamePriority` | `smartNamePriority` | `default` | Priority token is the literal lower-case string. |
| `getRecordOnBoot` | `recordOnBoot` | `false` | Does not start automatically on a clean install. |
| `getCamera` | `camera` | `Rear` | The camera-facing preference. |
| `getCameraType` | derived from `camera` | `back` | Not a separate persisted setting: Rear maps to back; Front maps to front. |
| `getKeepAwake` | `keepAwake` | `Off` | UI modes are Off, On, On & Dim and On & Black. |
| `getProximityLock` | `proximityLock` | `false` | A distinct control from Keep Awake. |
| `getConfirmEnding` | `confirmEnding` | `false` | No confirmation prompt by default. |
| `getInlinePreview` | `inlinePreview` | `false` | Inline previews disabled by default. |
| `getLiveActivity` | `liveActivity` | `false` | Disabled by default. |
| `getInlinePreviewHistory` | `inlinePreviewHistory` | `50` | Numeric history limit. |
| `getCachedNamesEnabled` | `cachedNamesEnabled` | `false` | Cache Names is separate from Smart Name. |
| `getCachedNames` | `cachedNames` | `[]` | Starts with no cached location/name entries. |

Getter anchors: HBC pseudo-source **571391–571506** (`workflow`, Smart Name, boot); **571532–571650** (camera, Keep Awake, proximity); **573182–573297** (confirm ending, preview, Live Activity and history); **573298–573392** (name cache).

## 3. Camera and sensor-extra defaults

| Getter | Stored key | Missing/null fallback | Notes |
|---|---|---|---|
| `getFlash` | `flash` | `Off` | Flash default. |
| `getImageQuality` | `imageQuality` | `Low` | Maps to the Low camera quality profile. |
| `getCameraMode` | `cameraMode` | `Images` | Images mode, not Snapshot or Video. |
| `getCameraFps` | `cameraFps` | `30` | Requested target; runtime format can clamp to supported bounds. |
| `getCameraDepth` | `cameraDepth` | `false` | Depth capture disabled. |
| `getAdditionalLocation` | `additionalLocation` | `false` | Additional Location payload disabled. |
| `getAdditionalOrientation` | `additionalOrientation` | `false` | Additional Orientation payload disabled. |
| `getWatchHighRateMotion` | `watchHighRateMotion` | `false` | Watch-specific option, not a handset sensor. |
| `getLocationNavigation` | `locationNavigation` | `false` | Navigation-derived Location feature disabled. |
| `getLocationPrewarm` | `locationPrewarm` | `false` | Location prewarming disabled. |
| `getDecodingEnabled` | `decodingEnabled` | `true` | Bluetooth decoded values enabled by default. |
| `getGattMode` | `gattMode` | `Off` | GATT device-info mode disabled. |
| `getRssiThreshold` | `rssiThreshold` | `> -70dBm` | Bluetooth RSSI filter threshold. |
| `getBluetoothScanningDuration` | `bluetoothScanningDuration` | `"4"` | Stored/read as a string in this selector. |

Camera/extra anchors: **571767–572028**; Location and Bluetooth selectors: **572728–572928**; decoding and GATT: **573934–573991**.

The default camera lens order is now recovered exactly from the captured constant returned by `getCameraLensOrder`: `wide-angle-camera`, `ultra-wide-angle-camera`, `telephoto-camera` (HBC closure initialization **575823–575824**, getter **571912–571930**). This matches the lens order rendered by the Camera Lens Order editor. The default sensor-section order is also recovered exactly: `Inertial Sensors`, `Non-inertial Sensors`, `Vision`, `Watch`, `Other Sensors`, `Device Properties`. The `getSensorSectionOrder` fallback returns the array of `title` fields generated by `getDATA` (**574917–575798**); the getter itself is **572961–572979**, and the captured array is bound at **575790–575798**. These are resolved constants, not open questions.

## 4. Checkpoint, annotation and audible-indicator defaults

| Getter | Stored key | Missing/null fallback |
|---|---|---|
| `getCheckpoint` | `checkpoint` | `false` |
| `getCheckpointHours` | `checkpointHours` | `24` |
| `getCheckpointMode` | `checkpointMode` | `Relative` |
| `getAnnotationPresets` | `annotationPresets` | `["My Annotation 1", "My Annotation 2"]` |
| `getAudioIndicator` | `audioIndicator` | `false` |
| `getIntervalTone` | `intervalTone` | `false` |
| `getIntervalToneSeconds` | `intervalToneSeconds` | `60` |
| `getIntervalToneType` | `intervalToneType` | `Soft` |

Checkpoint and annotation anchors: **572990–573125**; audio/interval tone: **571651–571766**.

The checkpoint feature is disabled on a clean install, even though its latent interval and mode getters yield 24 hours and Relative. Those values do not mean that a checkpoint is scheduled until the separate enabled flag is set.

## 5. Export defaults

These are getter values for export preferences, not properties automatically inserted into the base clean-install state.

| Getter | Stored key | Missing/null fallback |
|---|---|---|
| `getFileFormat` | `fileFormat` | `.zip` |
| `getFileName` | `fileName` | `RECORDING_NAME-DATETIME_UTC_FORMATTED` naming preset |
| `getParquetPrecision` | `parquetPrecision` | `Full` |
| `getParquetCompression` | `parquetCompression` | `Balanced` |
| `getResampling` | `resampling` | `1s` |
| `getNumericDownsampling` | `numericDownsampling` | `avg` |
| `getNumericDownsamplingAbs` | `numericDownsamplingAbs` | `no` |
| `getCategoricalDownsampling` | `categoricalDownsampling` | `mode` |
| `getUpsampling` | `upsampling` | `null` (literal preference token) |

Export preference getters: `getFileFormat` / `getFileName` **569453–569490**; Parquet and Combined CSV **573706–573838**. The screen/worker mappings and option lists are described in [the 1.72 UI inventory](ORIGINAL_UI_NAVIGATION_AND_SCREEN_INVENTORY_1.72.md).

## 6. Rule Engine and local filter defaults

| Getter | Stored key | Missing/null fallback |
|---|---|---|
| `getRulesEnabled` | `rulesEnabled` | `false` |
| `getRules` | `rules` | `[]` |
| `getRulesLogging` | `rulesLogging` | `true` |
| `getRulesRateLimit` | `rulesRateLimit` | `Default` |
| `getGlobalRecordingEndingCount` | `globalRecordingEndingCount` | `0` |
| `getZooSystemBackup` | `zooSystemBackup` | `false` |

HBC anchors: **573992–574275**. The Rule Engine's behavior and defaults are described in [RULE_ENGINE_RUNTIME_AND_UI_1.72.md](RULE_ENGINE_RUNTIME_AND_UI_1.72.md); the Sensor Zoo backup flag is a local setting for its filter configuration path.

## 7. Sampling-reference, timestamp and miscellaneous defaults

| Getter | Stored key | Missing/null fallback |
|---|---|---|
| `getNtp` | `ntp` | `{enabled: false, server: "time.google.com"}` |
| `getHumanReadableTimestampsFormat` | `humanReadableTimestampsFormat` | `off` |
| `getContributeSamplingReference` | `contributeSamplingReference` | `true` |
| `getStudyStorage` | `storage` | `{used: 0, limit: 0}` |
| `getStudies` | `studies.ownedStudies` / `studies.participatingStudies` | Each list `[]` |

Anchors: `getNtp` **571023–571042**; human-readable timestamp and sampling reference **573556–573617**; studies/storage **574247–574304**. The studies/storage fields are study-context metadata, not local recording storage configuration. The NTP getter's fallback object uses `server`, while the NTP editor and timestamp updater consume `url`; both consumers provide their own `time.google.com` fallback. NTP's network offset is session state and is not included in the persisted preference object; see [NTP synchronization and timestamp correction](NTP_TIME_SYNCHRONIZATION_AND_TIMESTAMP_CORRECTION_1.72.md).

## 8. Selectors without a local fallback

These selectors simply return the stored field (or the derived field value) when present. The getter itself does not invent a default:

- `uniqueId` — generated by the startup loader when absent, then persisted.
- `storageLocation` — study storage region; absent is left unset.
- `language` — language preference; absent remains nullish. The language module initializes i18n from the first Expo Localization device locale, with zh/TW/HK/MO mapped to `zh-TW`, and configures `defaultLocale = "en"` plus `enableFallback = true`. The root App applies a saved language preference only when it is non-null; without one, it leaves the device-derived i18n locale intact. The Settings selector uses `localeUsed()` and displays English for an unsupported locale code. See [language selection and device-locale fallback](LANGUAGE_SELECTION_AND_DEVICE_LOCALE_FALLBACK_1.72.md).
- `accent` — the getter returns `accentColorsFree[accent]` when the saved `accent` property is nullish; with no saved index, this resolves to `undefined`, not the first free accent. The available free palette is `#394B59`, `#7C327C`, `#AC2F33`, `#184A90`, `#946638`; the additional palette constants (also available in the rebuild) are `#007067`, `#0F6894`, `#C87619`, `#C22762`, `#E76A6E` (theme constants **224730–224735**; getter **572929–572950**). `AppView` passes that undefined value to the bottom-tab screen-options builder, which assigns it to `headerTintColor` and `tabBarActiveTintColor` without a local fallback (root HBC **221346–221348**, **221627–221640**; screen-options helper **1546948–1546998**). `ColorButton` shows its selected checkmark only when its palette color equals the current accent; with an undefined current accent, none of the free or paid swatches is selected (HBC **676525–676528**, **676577–676585**). Separately, the root constructs the `NavigationContainer` theme by copying React Navigation `DefaultTheme` and its colors, then overriding only `colors.background` with `#fff` (HBC **223689–223701**). Thus a clean install has no custom accent selection, but it does retain the navigation library theme as a separate fallback layer. Exact rendered tint appearance for undefined screen-option values still needs device verification.
- `customerId`, `subscription`, `prevConfig` — account/study/restore context; no local default should be invented for them.
- `fileServer`, `stream`, `pushInterruptions` — composite objects are returned as empty objects when nullish; remote-related objects are outside the local rebuild baseline.

Do not mistake selectors for default-object construction. A fallback can be effective at the UI/API boundary without being serialized to AsyncStorage until a setter or startup migration writes it.

## 9. Rebuild implications and remaining verification

1. Keep the durable state schema sparse. Do not write every getter fallback into the initial JSON unless that is an intentional rebuild normalization.
2. Keep getter defaults centralized and typed. In particular, preserve string-valued settings such as the Bluetooth scan duration and the literal `"null"` upsampling token where the original uses those values.
3. Keep separate concepts separate: Camera facing vs camera type, Keep Awake vs proximity lock, Smart Name vs Cache Names, checkpoint enable vs dormant period/mode, audio indicators vs Microphone recording, and Location prewarm vs Location sampling.
4. The effective Location sample fallback is a special case: its getter returns numeric 0 ms for missing/invalid `sensorState.Location.speed`, as documented in [the Location report](LOCATION_FREQUENCY_ADJUSTMENT_AND_MAX_DEFAULT_1.72.md).
5. Camera-lens order and sensor-section order are now resolved from captured constants. The language selection sequence is also statically traced: device locale seeds i18n, a saved non-null preference overrides it, unsupported codes display English, and Restore Settings resets to device locale. Accent selection is now resolved statically: a clean install has no selected swatch/custom accent, while the separate React Navigation `DefaultTheme` is still supplied to the container; OS-locale-change and exact rendered tint behavior still need runtime fixtures.
6. Confirm all rendered clean-install values and all local controls independent of account tier on a physical Android install; static getters do not prove the exact UI shown to every account/device.

**Static conclusion:** the key local recording, camera, Bluetooth, checkpoint, audio indicator, export, Rule Engine, timestamp and Sensor Zoo preference fallbacks are now enumerated from individual 1.72 getter code. Some captured-constant getters and fields without explicit fallback remain deliberately separated rather than guessed. Runtime/visual behavior remains open; account-tier visibility and other product gates are excluded from the rebuild.
