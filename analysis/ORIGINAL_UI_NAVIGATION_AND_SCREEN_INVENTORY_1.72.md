# Sensor Logger Android 1.72 — navigation and local-screen inventory

**Target:** original Sensor Logger Android 1.72 only  
**Branch:** `inspect-original-apks`  
**Evidence:** 1.72 Hermes v99 decompiler output, checked-in as `analysis/original-apk-1.72/original-app-pseudo-1.72.js.gz`; extracted Actions artifact run [51321212670](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/51321212670).  
**Evidence class:** static component/navigation reconstruction. The pseudo-source is decompiler output, not original JS. No controlled device interaction or screenshot-geometry capture was performed in this pass.

**Local rebuild scope:** Do not reproduce app-imposed restrictions, arbitrary caps, quotas, preset-only whitelists, fixed input bounds or paywalls. This includes subscription/Pro/Ultimate gates, recording and sensor-count caps, route point/label limits, annotation/rule/reminder quotas, fixed sampling ranges, arbitrary timer ceilings, format/naming rejection rules and premium-only settings. Keep only genuine OS/permission/security, hardware/API capability, shell/process and filesystem constraints. Preserve structural validity and safe serialization without copying arbitrary original-app limits.

This report establishes a usable screen map and local interaction inventory. It is not a claim that every nested setting or visual state has been reproduced.

## 1. Main navigation

### Bottom tabs

HBC pseudo-source identifies `BottomTabNavigator` at line **1547207**. It registers five tabs in this order:

| Tab route | Localized title key | Icon name |
|---|---|---|
| `Logger` | `screenTitle.logger` | `compass` |
| `Recordings` | `screenTitle.recordings` | `list` |
| `Studies` | `screenTitle.studies` | `people` |
| `Stories` | `screenTitle.stories` | `book` |
| `About` | `screenTitle.about` | `information-circle` |

The navigator uses the app's bold font for header titles and regular font for back-title/labels; the tab icon style is 30 × 30. The implementation uses a custom tab-bar wrapper and suppresses the Android ripple on tab buttons. These are source-derived style properties, not screenshot-measured dimensions. See HBC lines **1547257–1547320** and **1547323–1547535**.

### Root stack routes

The root App native stack registers **53 Screen routes** (including the five-tab navigator as one route), in the declaration order below. The exact route-name literals were counted from HBC declarations at **221643–222677**; the earlier 20-route table was incomplete because it stopped after Aggregation Settings.

| # | Route name | Functional family / local scope |
|---:|---|---|
| 1 | TopLevelTabBar | Five-tab navigator; primary local entry point |
| 2 | View Sensor | Per-sensor settings and preview; local |
| 3 | Details | Recording directory details; local |
| 4 | Stream | Remote streaming; deferred |
| 5 | Settings Preview | Sensor preview/settings helper; local |
| 6 | Questionnaire | Study workflow; optional |
| 7 | Whats New | Informational |
| 8 | Health Check | Local diagnostics |
| 9 | Settings | Generic settings-section renderer; local |
| 10 | Plot | Recording stream plot; local |
| 11 | Tags | Recording tags editor; local |
| 12 | Subscribe | Subscription/entitlement UI |
| 13 | App Icon | Presentation setting |
| 14 | Export | Recording export; local pipeline with separate remote/share branches |
| 15 | Add Study | Study workflow; optional |
| 16 | Create Study | Study workflow; optional |
| 17 | Storage Location | Study data region; entitlement-gated |
| 18 | Study Detail | Study workflow; optional |
| 19 | Info Editor | Recording/study metadata editor |
| 20 | Aggregation Settings | Aggregation/export configuration |
| 21 | Parquet Settings | Parquet export configuration |
| 22 | Join Study | Study workflow; optional |
| 23 | All Settings | Settings-section index; local |
| 24 | Sensor Zoo | Local Sensor Zoo/filter configuration |
| 25 | Data Streaming | Remote transport configuration; deferred |
| 26 | Rules Editor | Local Rule Engine; local |
| 27 | Map Selector | Circle/polygon geofence editor; coordinate/address search, radius and vertex editing; local Rule Engine support |
| 28 | Rules Gallery | Local Rule Engine templates |
| 29 | Rules Help | Local Rule Engine help |
| 30 | Rules Settings | Local Rule Engine logging/rate-limit settings |
| 31 | Rule Trigger | Local Rule Engine trigger mode |
| 32 | Notification Editor | Rule notification text/icon editing |
| 33 | Console | Live rule/debug console; local |
| 34 | Cloud | Cloud account/features; deferred |
| 35 | File Server | Local file-serving/share utility; separate from export writer |
| 36 | Backups | Cloud backup management; deferred |
| 37 | Cloud Recording | Cloud recording feature; deferred |
| 38 | Cloud Recording Upload | Cloud upload flow; deferred |
| 39 | Skills | Remote Skills/MCP feature; deferred |
| 40 | Citations | Citation/resource screen |
| 41 | Sandbox Hub | Sandbox/demo entry |
| 42 | Sandbox | Sandbox/demo feature |
| 43 | QR Scanner | QR/deep-link utility |
| 44 | Story Details | Story workflow; optional/remote |
| 45 | Add Story | Story workflow; optional/remote |
| 46 | Create Story | Story workflow; optional/remote |
| 47 | Story Template | Story workflow; optional/remote |
| 48 | Story Template Details | Story workflow; optional/remote |
| 49 | Story Wizard | Story workflow; optional/remote |
| 50 | Orientation Preview | Local sensor preview |
| 51 | Compass Preview | Local sensor preview |
| 52 | Route | Location Sensor Zoo Route Editor; linear-referencing polyline, labels/mileposts, GeoJSON import and bundled samples; local |
| 53 | Update | Informational/update screen |

These names are the registered route literals; the functional labels above are a scope guide, not a claim that every route is part of the recording workflow. Remote Cloud/Streaming/Skills, study/story collaboration and subscription services remain outside the local recording parity target. The five Rule Engine child routes (Rules Editor, Rules Gallery, Rules Help, Rules Settings, Rule Trigger) plus Notification Editor and Console are relevant to the local automation feature and are documented in [RULE_ENGINE_RUNTIME_AND_UI_1.72.md](RULE_ENGINE_RUNTIME_AND_UI_1.72.md).

**Evidence boundary:** HBC route declarations **221643–222677**. Component declarations also include AboutScreen **673647**, DetailsScreen **1065043**, RecordingsScreen **1157330**, StudiesScreen **1347030**, StoriesScreen **1362915**, LoggerScreen **1446436**, StorageLocationScreen **1520217**, SettingsSections **1520819**, SensorSettings **1530066**, SensorZooSectionsScreen **1534932**, StudyDetailScreen **1149464**, RulesEditorScreen **1526596**, RulesGalleryScreen **1527631**, RulesHelpScreen **1528391**, RulesSettingsScreen **1528908**, RuleTriggerScreen **1529106**, and NotificationEditorScreen **1529336**.
## 2. Logger tab — recording and capture surface

**Component:** `LoggerScreen`, HBC line **1446436** (component factory/module identity documented in the recording call-graph reports).

The Logger screen is the recording control centre, not just a sensor list. Its recovered local UI/interaction areas include:

- **Capture configuration and sensor status:** enabled sensor descriptors, source-specific status, permission/availability messaging and preview values. The detailed sensor row/editor is the `View Sensor` / `SensorSettings` route.
- **Start/end controls:** localized `logger.startRecording` and `logger.endRecording` title keys are selected by the recording-state-aware title helper at lines **1452424–1452440**. The actual start callback and writer/acquisition boundary are documented separately in [the recording-start coordinator report](RECORDING_START_COORDINATOR_AND_SCHEDULED_SPLIT_ARGUMENTS_1.72.md).
- **Location prewarming:** the screen constructs accuracy and prewarming labels (around **1449852–1449867**) before recording; this UI must not be confused with the native provider's actual callback cadence.
- **Checkpoint controls/status:** Relative/hour and Time-of-Day checkpoint label construction appears at **1449871–1449910**. The checkpoint engine and active-microphone branch are documented in the checkpoint reports.
- **Annotations:** a custom annotation prompt uses `logger.addCustomAnnotation`; a contextual message includes the selected annotation time and duration. On submit, the handler calls `recordNewData` with a separate `annotation` event (HBC around **1450670–1450710**). It is therefore an event in the recording stream, not merely a local UI note.
- **All Settings shortcut:** the Logger settings button navigates to `Settings`, passing `fromScreen`, `disabledSections` and study-aware hint/lock context (around **1451941–1451976**). This preserves the caller context rather than opening an unqualified settings list.
- **Tap-to-wake overlay:** a full-screen Modal can hide the StatusBar and show a time readout, updated on a 1,000 ms interval, with the localized `logger.recordingTapToWake` hint (HBC **1452317–1452397**).
- **Camera controls and capture view:** the Logger component owns camera flow and camera UI state; native CameraView configuration and media destination are documented in [MEDIA_FILE_PERSISTENCE_1.72.md](MEDIA_FILE_PERSISTENCE_1.72.md).
- **Health/configuration hints:** the screen can show scan, configuration warnings and a Health Check navigation affordance (HBC around **1451725–1451822**). The Health Check route is separately registered.

**Important:** this is a component-level inventory, not a fully enumerated pixel/control map. LoggerScreen is large and contains remote transport controls (HTTP Push, MQTT, Stream and Meshtastic) as well as local recording. Those remote features remain excluded from the local rebuild scope.

## 3. Recordings tab — list, selection and bulk actions

**Component:** `RecordingsScreen`, HBC line **1157330**.

### List and navigation

- The screen reads the recordings catalogue from the app store and calculates the available tag set from the recordings.
- Empty states distinguish **no recordings** (`recordings.noRecordings`) from **no rows matching the selected tags** (`recordings.noMatchingTags`) at **1157811–1157830**.
- A row tap navigates to `Details` with the selected recording's `path` and `fromScreen = screenTitle.recordings` at **1157859–1157875**.
- The toolbar displays the filtered/total count through `recordings.showingCount` at **1158133–1158151**.
- The list uses a `FlatList`; selection mode changes the navigation header to a selected-count title and a Select/Cancel action at **1158620–1158811**.

### Sorting and filtering

Six sort options are built in the action sheet (HBC **1159745–1159871**):

1. Newest
2. Oldest
3. Longest duration
4. Shortest duration
5. Name A–Z
6. Name Z–A

The screen also exposes a Show All tag-filter option (`recordings.showAll`, around **1159904**). Tag-based filtering is applied to the catalogue before display; detailed AND semantics and state normalization are covered in the existing Records/catalogue reports.

### Bulk operations

The selected-row toolbar exposes:

- **Delete:** warns when selected recordings have not been backed up and otherwise shows the delete count confirmation. The local handler maps selected indices to paths and calls `deletePaths` (HBC **1157888–1157998**). The warning's cloud-backup wording is UI context; cloud backup itself is not part of local parity.
- **Tags:** navigates to `Tags` with selected recording paths (HBC **1158022–1158049**).
- **Export:** navigates to `Export` with the selected recording records and `fromScreen = screenTitle.recordings` (HBC **1158071–1158103**).
- **Clear export cache:** exposes a separate cache-clearing action and success/empty-state alerts (around **1158182–1158558**).

The local deletion, recursive media cleanup and error semantics are separately documented in [RECORDING_DELETION_AND_RECURSIVE_UNLINK_1.71_1.72.md](RECORDING_DELETION_AND_RECURSIVE_UNLINK_1.71_1.72.md). This report records the screen interaction contract, not a claim that deletion is atomic.

### Tags route — single and bulk editing

**Component:** `TagsScreen`, HBC **1160720–1161446**. Recordings opens this route with `path` for one item or `paths` for a selected set.

- Bulk mode is enabled only when the supplied `paths` array contains more than one path. A missing `paths` value is normalized to a one-item array containing `path`; a one-item array still uses single-recording mode.
- The vocabulary is collected from every recording in the catalogue, then sorted. In bulk mode each tag is marked **none**, **partial** or **full** depending on how many selected recordings contain it.
- Adding a tag trims the text, rejects empty values, checks the shared `MAX_TAG_LENGTH` and reserved-tag predicate, then adds it to every selected recording that lacks it through `updateRecording`. The add path suppresses duplicates.
- Tapping a bulk tag normalizes the entire selection: none/partial becomes full; full becomes none. It does not merely invert each record separately.
- In single-recording mode, toggling a tag adds/removes it from that recording. Removing the final occurrence of a tag in the entire catalogue raises a confirmation; removing a tag that remains on another recording does not require that last-occurrence confirmation.
- Reserved names (including the `studyName:` prefix) are filtered from the ordinary visible tag list and rejected by the add flow. The precise length limit is imported from a shared utility; the localized copy says “less than 20 characters”, while the component compares against the imported constant.

**Evidence:** [Tags screen and recording tag semantics](TAGS_SCREEN_AND_RECORDING_TAG_SEMANTICS_1.72.md).

## 4. Details route — one recording directory

**Component:** `DetailsScreen`, HBC line **1065043**.

The route receives a recording `path`, loads the catalogue item, lists the directory contents and sorts the file list so `Result` and `Metadata` receive explicit ordering treatment ahead of the remaining entries (HBC **1065275–1065347**). It obtains the recording tags, title, date, optional study association and study status.

The top-level local actions are:

- **Rename:** opens the title-edit state (button around **1065964–1065981**).
- **Tags:** navigates to `Tags` with the recording path (**1065985–1066003**).
- **Export:** navigates to `Export` with the current recording as a one-item array and `fromScreen = screenTitle.details` (**1066011–1066057**).
- **Study association:** shows a study hint and can navigate to `Study Detail`; upload/progress controls belong to the separate study/remote path (**1065411–1065503**).
- **Per-file/source view:** recording streams are rendered as individual items. The plot route is `Plot` (component helper around **1066894–1067078**); the stream label formatter normalizes names such as WiFi and Bluetooth sources (**1067137–1067193**).

The directory's local content is more than sensor CSVs: Metadata, Result, annotations/tags and media sidecars can coexist. Export format and output semantics are addressed in the export reports.

## 5. View Sensor route — per-source live detail

**Component:** `SensorSettings`, HBC line **1530066**.

The detail view reads the source's live value, descriptor and sensor information. The recovered visible sections include:

- **Instantaneous and rolling-average plots** (`sensorSettings.instantaneous`, `sensorSettings.rollingAverage`) and sample plots; a placeholder distinguishes waiting-for-data from data with no plottable fields (around **1531207–1531689**).
- **Sampling frequency:** selected frequency, shortcuts and current setting controls (`sensorSettings.sampling`, `sensorSettings.settingShortcuts`; **1532601–1532624**).
- **Units and references:** unit selection, unit reference and coordinate reference (`sensorSettings.units`, **1532671–1532699**).
- **Standardisation:** visible toggle/status (`sensorSettings.standardisationEnabled`, **1532742–1532758**).
- **Latest/live readings:** dedicated sections and waiting-for-sensor state (**1532758–1532777**).
- **Device/source information:** optional device-information table (**1532386–1532397**).
- **Additional/decoded data:** Bluetooth decoded information and waiting state (**1532824–1532839**).
- **Source-specific panels:** Camera preview, Location current coordinates and compass-calibration warning branches (**1532437–1532463**, with further Location rendering immediately after); special-case watch-source hints appear around **1532560–1532588**.
- **Analysis resource links:** a help/resources action, including Bluetooth-specific resources (**1532888–1532924**).

The screen acquires temporary preview data through the recording manager's `subscribe` API and cleans up when the preview unmounts. This is a separate preview path; it does not resolve the normal LoggerScreen acquisition boundary.

## 6. All Settings — section inventory

**Component:** `SettingsSections`, HBC line **1520819**. It constructs 13 groups at **1520897–1521074**. Each group's sub-section IDs are passed to the generic `Settings` route along with the caller's existing route params and a localized `fromScreen` value (navigation at **1521202–1521298**).

| Group | Child section IDs |
|---|---|
| Recording & Workflow | `recordingMechanism`, `workflow`, `audioIndicator`, `checkpoint` |
| Rule Engine | `rules` |
| Data Streaming | `stream`, `manageStreams`, `streamTips`, `httpDataPush`, `mqttDataPush`, `mqttSubscription`, `pushInterruptions`, `meshtastic` |
| Sensor Configuration | `cameraConfiguration`, `microphoneConfiguration`, `gpsConfiguration`, `bluetoothConfiguration`, `additionalData` |
| Standardisation | `standardisation` |
| Sensor Zoo | `sensorZoo_orientation`, `sensorZoo_stepCounter`, `sensorZoo_compass`, `sensorZoo_location`, `sensorZooBackup` |
| Sampling Frequencies | `samplingFrequencies`, `watchSampling`, `samplingReference` |
| Timestamps | `timestamps`, `ntp` |
| Sensor Sections | `orderSensors` |
| Annotations | `annotationPresets` |
| Device Settings | `deviceSettings`, `customDecoders` |
| Language | `languageSetting` |
| Export, Share & Restore | `saveExportAndRestore` |

Some sections configure excluded remote services; their presence in the original UI does not make them in-scope for local parity. The Settings list conditionally marks Data Streaming/Standardisation/Sensor Zoo as active based on their current store settings, and Rule Engine based on its enable flag (HBC **1521105–1521185**).

### Route Editor — Location linear referencing

**Component:** `RouteEditorScreen`, HBC around **1542280–1545622**; bundled sample declarations continue to approximately **1546900**. The Route root-stack entry is the Location Sensor Zoo route editor, not just a generic map utility.

The editor loads the saved `zooLocation.Route`, validates/decodes its polyline and per-point labels, and provides map point-add, marker drag, sortable-point reorder, point label, delete, Undo, Clear, GeoJSON import and 17 bundled samples. It is read-only in study mode. Unsaved changes have a discard/back guard; Save writes through the shared route setter only when the Location filter is enabled and not in System mode.

Its persisted model separates encoded polyline geometry from per-point values. The original app enforces a 5,000-point cap, a 32 UTF-16 code-unit label limit and spreadsheet-formula-prefix rejection; these are app-imposed restrictions, not rebuild requirements. Do not copy them. Accept additional valid points and longer labels subject only to actual memory/storage/filesystem and platform constraints; preserve valid geometry and safe serialization. During recording, the Location filter projects fixes onto the route and appends `distance`, `marker` and `offset` to Location output.

The detailed behavior and the apparent GeoJSON importer file-size/state-slot defect are documented in [ROUTE_EDITOR_AND_LINEAR_REFERENCING_1.72.md](ROUTE_EDITOR_AND_LINEAR_REFERENCING_1.72.md). The defect remains a static candidate pending an original-app import fixture.

### Sensor Zoo screens

`SensorZooSectionsScreen` begins at HBC **1534932**. The local categories are Orientation (AHRS), Step Counter, Compass and Location; the category/configuration behaviors and filter defaults are covered in [SENSOR_ZOO_FILTER_CATALOGUE_AND_CONFIGURATION_1.71_1.72.md](SENSOR_ZOO_FILTER_CATALOGUE_AND_CONFIGURATION_1.71_1.72.md). The Route Editor is the Location category's local linear-referencing tool, documented separately above. The screen is a local configuration route, distinct from the Skills/MCP marketplace path.

## 7. Other local and informational routes

- **Health Check** (`HealthCheckScreen`, **1533586**) presents diagnostic rows for Heart Rate, Wrist Motion, Watch Location, Watch Barometer, Watch Magnetometer, Watch Compass, Watch Microphone, Camera and Bluetooth (source inventory at **1533379**). Several Watch rows refer to paired Wear OS capabilities and should not be mistaken for handset Android sensors.
- **About** (`AboutScreen`, **673647**) is a sticky-section list. It contains Customise (colour/icon/language), Upgrades (subscribe/cloud), Resources (new/help/health/awesome), References (unit/coordinate/sampling/deeplinks/skills/sandbox/zoo/citations), Support (feedback/email) and Info (about/privacy/terms/loggerlabs) at **673710–673769**. Many links lead to remote/documentation/entitlement flows.
- **Storage Location** (`StorageLocationScreen`, **1520217**) is for study data region selection, not the normal recordings directory. Its copy says the region cannot be changed after study creation; selecting a specific region requires Pro or Ultimate (HBC **1520328–1520402**). Keep this separate from local recording storage settings.
- **Studies** and **Stories** are top-level tabs, with study creation/joining, storage region, questionnaire and story-template flows. Their wider remote/team/participant functionality is not required for local sensor capture parity.

## 8. Nested local settings controls — static control inventory

The generic Settings route is backed by RenderSectionInternal (HBC pseudo-source line **1181634**). It dispatches the section IDs listed above into concrete rows, pickers, switches, prompts, and navigation links. This section records the local controls whose handlers and persisted setters are visible in the 1.72 bundle. It intentionally does not restate the remote HTTP/MQTT/Stream/Meshtastic controls.

### Sampling Frequencies

**Component:** SamplingFrequencyView, HBC **1176428**; SamplingSelector, HBC **1176674**. This is the actual sampling editor, not just the Settings section tile.

| UI source group | Minimum interval | Maximum interval | Quick intervals | Setter target |
|---|---:|---:|---|---|
| Accelerometer, Gravity, Gyroscope, Compass, Orientation & Magnetometer | 2 ms | 1,800,000 ms | 10, 50 ms | Accelerometer, Gravity, Gyroscope, Orientation, Magnetometer together |
| Barometer | 50 ms | 1,800,000 ms | 1,000, 10,000 ms | Barometer |
| Location | 50 ms | 1,800,000 ms | 1,000, 10,000 ms | Location |
| Camera | 500 ms | 1,800,000 ms | 1,000, 10,000 ms | Camera |
| Bluetooth | 100 ms | 10,000 ms | 200, 1,000 ms | Bluetooth |

Control behavior:

- The segmented selector contains **Max**, the source's quick intervals, and **Custom**. The Max selection is represented by interval 0.
- Display formatting uses frequency (Hz) below 1 second, seconds below 1 minute, and minutes at/above 1 minute. Zero is presented as the Max label.
- Custom mode offers **Frequency** or **Period** input. The prompt uses a decimal keypad. Frequency is converted to interval as 1000 / Hz; period is stored directly in milliseconds.
- The original app checks custom values against source-specific min/max intervals. Do not copy those arbitrary application bounds. Require a finite positive numeric value and apply the actual sensor/Location API capabilities and OS-reported limits; surface genuine platform errors rather than silently clamping.
- The grouped inertial selector calls checkFusionRequirements before committing a grouped rate change. The Location setter is one source, while the native bridge subsequently expands that interval to its fused/GPS/network provider descriptors as documented in [the Location sampling report](LOCATION_FREQUENCY_ADJUSTMENT_AND_MAX_DEFAULT_1.72.md).
- Camera and Bluetooth have their own warning callouts. The original also blocks some edits in Study mode; ignore that account/product-state restriction in the local rebuild.

**Anchors:** SamplingFrequencyView **1176428–1176673**; SamplingSelector **1176674–1177250**; custom frequency and period validation **1176800–1177163**; input-type chooser **1177164–1177214**.

### Sensor-specific local configuration

| Section | Visible controls and choices | Persisted effect / notes |
|---|---|---|
| Bluetooth Configuration | Scanning duration; RSSI threshold presets; GATT Device Info: Off, Scan, Always; Decode Values toggle; supported-device link. | Uses Bluetooth scanning-duration, RSSI-threshold, GATT-mode and decoding setters. Presets are conveniences, not a whitelist: accept custom thresholds and do not impose an original-app sensor-count cap. Preserve only actual BLE stack, device and permission limits. Custom decoder management is a separate `customDecoders` subsection under the Device Settings group; its local file/state/parser/registry lifecycle is traced in [CUSTOM_BLUETOOTH_DECODER_LOADING_1.72.md](CUSTOM_BLUETOOTH_DECODER_LOADING_1.72.md). |
| GPS / Location Configuration | Coordinate cloaking: Precise, To 0.001°, To 0.1°, Drop; Prewarm Location toggle. | Cloaking changes the stored coordinate-cloaking mode and invokes the Sensor Zoo fusion-requirements check. Do not hide Prewarm behind the original feature flag; expose it and rely on actual Android location permissions/provider capabilities. |
| Microphone Configuration | Microphone quality: Lossless, Lossy, Loudness Only. | UI values map to lossless, lossy, and disable; the setter receives the exact Microphone source. Ignore the original subscription gate. This is separate from the Microphone dBFS sample-rate control and the physical media-recorder file. |
| Camera Configuration | Camera: Front/Rear; Flash; image quality; Images/Snapshot/Video; target video FPS; lens order; capture depth. | Camera settings are independently persisted. Lens preference is reorderable. Ignore Pro metadata and the original fixed FPS choice list. Query the actual camera device/format/frame-rate capabilities and expose supported values; see [media persistence](MEDIA_FILE_PERSISTENCE_1.72.md). |
| Additional Data | Uncalibrated values: Calibrated Only, Both, Uncalibrated Only; Additional Location Data toggle; Additional Orientation Data toggle. | The selection changes source descriptor/payload options; changing Location or Orientation extras runs the Sensor Zoo fusion-requirements check. UI also provides source-specific help links. |
| Watch Sampling | High-rate motion toggle and help link. | This is a Watch capability setting, not a handset Android sensor-rate row. |

**Anchors:** Bluetooth **1183956–4189**; GPS/Location **1184190–4314**; Microphone **1184315–4415**; Camera **1184416–4999**; Watch **1185000–5050**; Additional Data **1185051–5313**.

### Recording, workflow and persistence-facing settings

| Section | Controls | Behavior recovered |
|---|---|---|
| Recording Mechanism | Confirm Before Ending; Live Activity; Smart Name; Keep Awake (Off, On, On & Dim, On & Black); Proximity Lock. | Separate setters are used. Proximity Lock is its own toggle; it is not the same state as Keep Awake. Smart Name controls naming behavior described in [the Smart Name report](SMART_NAME_AND_CACHED_LOCATION_NAMING_1.72.md). |
| Device Settings | Inline Preview; Inline Preview History; Start Recording on Boot. | History count is persisted as a preference, not a cap on captured data. Do not restrict the history value to the original 50/100/200 presets. Start-on-boot uses an asynchronous OS/file-marker path; preserve only a real Android boot receiver, permission and process-lifecycle integration once statically verified. |
| Recording Workflow | Classic or Integrated; Cache Names toggle. | Classic/Integrated and Cache Names are independently persisted. Ignore the original Study-mode change block; Cache Names is not the Smart Name toggle itself. |
| Checkpoint | Enable checkpoint; interval in hours; mode Relative or Time of Day. | Interval/mode controls are local settings. Ignore the Pro row metadata and any preset-only interval restriction; support valid hour values and rely on timer/process limits of the platform. The cloud-backup callout is not part of local recording parity. |
| Audio Indicator | Start/Stop Tone toggle; Interval Tone toggle; interval selection in minutes/seconds/custom; numeric interval prompt; preview-start, preview-stop and preview buttons. | These are audible cues, not Microphone sensor data or MediaRecorder capture. The original custom interval handler rejects values above 86,400 seconds; do not copy that application-imposed 24-hour ceiling. Require a representable positive interval and respect actual timer/process constraints. |
| Timestamps | Human-readable timestamp option, UTC/Local timestamp-format selector, and NTP subsection. | UTC and Local are explicit format values. Ignore the original entitlement branch for human-readable timestamps. NTP's disabled/default-server getter, Device Clock/NTP toggle, server editor, Fetch NTP test are traced in [NTP synchronization and timestamp correction](NTP_TIME_SYNCHRONIZATION_AND_TIMESTAMP_CORRECTION_1.72.md). |
| Sampling Reference | Contribute Anonymously toggle and View Sampling Reference link. | Contribution preference is stored locally; the reference action is informational. |
| Standardisation | Standardisation title/subtitle control. | The toggle is tied to the persisted standardisation state and influences source processing; event transformation details are separately documented. |

**Anchors:** Device Settings **1186483–6757**; Recording Mechanism **1186758–7344**; Workflow **1186243–6373**; Checkpoint **1185791–6016**; Audio Indicator **1185314–5790**; Timestamps **1186099–6220**; NTP clock route **1186221–6242**; Sampling Reference **1186017–6098**; Standardisation **1183250–3317**.

### Reordering, annotations and export/restore settings

- **Sensor Sections:** OrderSensors creates a drag list from the saved sensor-section order, uses a long-press gesture to start dragging, and persists the resulting key order through setSensorSectionOrder (HBC **1175833–6008**).
- **Camera Lens Order:** OrderCameraLenses uses the same long-press drag pattern and persists the new lens sequence through the camera-lens-order setter (HBC **1176009–6206**).
- **Annotation Presets:** OrderAnnotations supports drag reordering and delete-with-confirmation (HBC **1176207–6427**). The original add-preset UI rejects empty/duplicate names and has length/count/paywall branches (HBC **1182188–2478**). Do not copy those arbitrary name/length/count restrictions or upgrade prompts. The rebuild may use stable internal IDs so identical display labels do not collide.
- **Export, Share & Restore:** the settings section includes explanatory export text, copy-deep-link and restore-from-clipboard actions, with explicit failure alerts and an original cannot-export-in-Study branch (HBC **1183318–3641**). Ignore the Study-mode export restriction; keep this rebuild path local and implement the supported local restore behavior.
- **Sensor Zoo:** category-specific filter/enabler/configuration behavior remains in [the Sensor Zoo catalogue report](SENSOR_ZOO_FILTER_CATALOGUE_AND_CONFIGURATION_1.71_1.72.md); it is not duplicated here.

### Cross-cutting gates

- isInStudy is passed to the generic setting rows and individual editors. Several setters route to a study-specific alert or are disabled rather than mutating global settings.
- Some rows carry explicit pro/proOnly props or call a subscription helper. Those are original product gates only and must be ignored in the local rebuild.
- A section name in SettingsSections is only a navigation taxonomy. The real control semantics are in the individual section renderer and setter functions listed above.

**Static conclusion:** the major local controls in the Sampling Frequencies, Bluetooth, Location, Microphone, Camera, Additional Data, Recording Mechanism, Device Settings, Workflow, Checkpoint, Audio Indicator, Timestamps, Sampling Reference, Standardisation, Sensor Sections, Annotation Presets, and Export/Restore groups are now inventoried with handlers and source anchors. **Not concluded:** every localized string/validation state, every control default on a clean install, iPad geometry, actual rendered screenshots, or interaction success on a physical device.

## 9. Export route UI — format, naming and execution

**Component:** `ExportScreen`, HBC pseudo-source **1374671**. The screen receives the selected recording array in its route params and initializes its local output name/format from the saved export preferences (`getFileName` / `getFileFormat`).

### Visible structure

- A Help action in the header opens the Sensor Logger resources URL (HBC **1374915–1375028**).
- The main `SectionList` contains two settings sections:
  - **File Format** (`fileFormat`)
  - **Naming Pattern** (`fileNaming`)
  These section rows navigate to the generic Settings route, with the selected section ID and current route context (HBC **1375033–1375171**).
- A footer note is displayed below the settings sections (HBC **1375085–1375171**).
- If the local File Server feature is available, a tip/action navigates to the File Server route. This is separate from selecting an export format (HBC **1375172–1375234**); its sharing/serving behavior is not part of the local export writer contract.
- The bottom primary button is labelled according to singular/plural recording count. Its label changes to a progress indicator while export is in progress (HBC **1375235–1375324**).
- When export completes successfully, the route calls `goBack()`; the export pipeline itself is covered in the export reports.

### Action contract and state

The primary button invokes `sharePaths` with the selected recordings and the current file format/name, plus aggregation, internal-file options and the state/settings inputs needed by the export worker (HBC **1375172–1375234**). The route-level action resolves back to the caller after the export Promise completes.

A before-remove listener handles a navigation RESET by committing the current output format and filename through their setters (HBC **1374795–1374914**). This means a route reset and ordinary back navigation are not interchangeable for preference persistence.

The screen passes an `exporting` progress value to its progress component. When the value is a BigInt, it is displayed as a percentage with one decimal place (HBC component `MaybeProgress`, **1375326–1375383**). The screen also calculates the absolute total duration across the selected recordings and compares it with a configured threshold to decide whether to render a hint bar (HBC **1375000–1375032**).

**Static boundary:** ExportScreen, the saved format/name state, all seven format identifiers, the 18 built-in naming sequences, Combined CSV and Parquet option values/defaults, their worker-argument mappings, and the distinct root/child `beforeRemove` persistence branches are now documented in [EXPORT_PREFERENCES_AND_HANDOFF_1.72.md](EXPORT_PREFERENCES_AND_HANDOFF_1.72.md). The format-specific serializers and native/JS output contracts are documented in [the export format matrix](EXPORT_FORMAT_MATRIX_1.71_1.72.md). Static route entry is now closed: the ExportScreen shared AggregationOptions press handler calls `navigation.navigate(screen)` with the exact `Aggregation Settings` and `Parquet Settings` route names. The child screens' return action is still runtime/platform-open because the navigation runtime supplies the action delivered to `beforeRemove` for header back, Android system back and interactive gesture. Destination-picker behavior, confirmation/failure states and output bytes also remain runtime/UI validation. See [the advanced-settings route/caller audit](EXPORT_ADVANCED_SETTINGS_ROUTE_CALLERS_1.72.md). Paywall/entitlement messages are excluded.

## 9A. Local Rule Engine

The Rules Editor and its child routes are not just a set of remote service screens. The Rule Engine runs in the local recording event path and supports local sensor/time/weekday/duration/geofence/Bluetooth conditions plus sampling, tag, annotation, pause/resume/end, notification and tone actions. Its cache, 60-second scheduler, 30-second freshness window, defaults, limits and failure/test boundaries are documented in [RULE_ENGINE_RUNTIME_AND_UI_1.72.md](RULE_ENGINE_RUNTIME_AND_UI_1.72.md). MQTT condition and remote template branches remain outside the local baseline.

## 9B. Export format and transformation controls

The ExportScreen format list exposes seven format choices and (for Combined CSV / Parquet) dedicated settings screens. The original entitlement flags are source metadata only; the rebuild must expose every supported format.

### Available output formats (original access metadata ignored)

The `getFormatOptions()` producer (HBC around **1067481–1067585**) constructs:

| Display name | Format identifier | Access flag | Notes |
|---|---|---|---|
| CSV in Zip File | `.zip` | `proOnly: false` | Standard archive export |
| JSON | `.json` | `proOnly: false` | JSON export |
| Combined CSV | `.csv` | `proOnly: true` | Resampled/aggregated multi-source table; opens Aggregation Settings |
| Parquet in Zip File | `PARQUET_FORMAT` constant | `proOnly: true` | Parquet conversion inside a ZIP; opens Parquet Settings |
| Excel Sheets | `.xlsx` | `proOnly: true` | XLSX workbook export |
| KML | `.kml` | `proOnly: true` | Geographic KML export |
| SQLite | `.sqlite` | `proOnly: true` | SQLite database export |

The format list is rendered by the ExportScreen `fileFormat` section. `RenderFileFormat` displays the selected checkmark, title, description and Pro badge. The rebuild ignores original Pro badges and accepts every supported format without a subscription prompt; the original gated selection behavior is historical evidence only (HBC **1374310–1374450** and the seven option producer around **1067481–1067585**).

### Naming-pattern compatibility and selection

The naming-pattern list is generated as 18 built-in sequences (also inventoried in [FILENAME_PRESET_AND_EXPORT_PATH_AUDIT_1.71.md](FILENAME_PRESET_AND_EXPORT_PATH_AUDIT_1.71.md)). The original ExportScreen includes a format/name compatibility rejection rule, which is not a rebuild requirement:

- The original picker rejects an `AGGREGATION_OPTION` preset when the format is not Combined CSV (`.csv`). Do not reproduce this block or alert. Allow every naming preset with every supported format.
- When the selected format is Combined CSV, `AGGREGATION_OPTION` expands to the aggregation-option naming component. For other formats, selection remains allowed; define a non-blocking token rendering (for example, preserve it literally) rather than rejecting the selection.

Custom filename selection and advanced-format selection are separately gated in the original app; ignore both gates. The built-in pattern list and `AGGREGATION_OPTION` mapping are in HBC **1374140–1374460**. Make all supported formats and naming options available without paywalls or arbitrary compatibility rejection.

### Combined CSV — Aggregation Settings

**Component:** `AggregationSettingsScreen`, HBC **1054490**. It edits five persisted state keys:

| Setting key | UI title | Available values | Missing-value default |
|---|---|---|---|
| `resampling` | Resampling | `0.01s`, `0.1s`, `1s`, `10s`, `1min`, `10min` | `1s` |
| `numericDownsampling` | Numeric Downsampling | `avg`, `median`, `min`, `max` | `avg` |
| `categoricalDownsampling` | Non-Numeric Downsampling | `mode`, `first`, `last` | `mode` |
| `upsampling` | Upsampling | `null`, `forward fill` | `null` |
| `numericDownsamplingAbs` | Absolute Before Downsampling | `yes`, `no` | `no` |

The options have explanatory descriptions and a question-mark help affordance that opens a fuller Alert explanation. The top of the screen renders an illustration based on the current resampling interval and aggregators, followed by the editable options. The help text defines left-labelled, closed-left/open-right resampling bins (for example a label at 2 seconds represents [2 s, 3 s)).

The screen's state is initialized using the settings getters, so the defaults above also apply when the corresponding preference is absent. Its `beforeRemove` listener checks `action.type`: when it is `RESET`, the handler returns without saving; for non-`RESET` removals, it schedules the store update after 1 ms. Thus the static branch is **save on non-RESET, skip save on RESET** (Aggregation Settings HBC pseudo-source **1054671–1054715**). Confirm which navigation actions the actual ExportScreen callers dispatch in a device/UI fixture; do not assume back/pop/reset are interchangeable.

The export screen converts these labels into worker arguments in `getAggregationFromState` (HBC around **1055419–1055460**):

- `resamplingInterval`: seconds, mapped to 0.01, 0.1, 1, 10, 60 or 600.
- `numericalGrouping`: selected numeric aggregator string.
- `groupingAbsolute`: Boolean mapped from yes/no.
- `categoricalGrouping`: selected categorical aggregator string.
- `upsampling`: `forwardFill` or `null`.

The export worker receives these options only for the Combined CSV route. The transform settings must not be conflated with per-sensor recording rates; they are export-time resampling and aggregation controls.

**Anchors:** screen initialization/options and listener **1054490–1055555**; settings getters/defaults **573744–573838**; export conversion **1055419–1055460**.

### Parquet in ZIP — Parquet Settings

**Component:** `ParquetSettingsScreen`, HBC **1056940**. It exposes two settings:

| Setting key | UI title | Available values | Missing-value default |
|---|---|---|---|
| `parquetPrecision` | Precision | Full, Compact | Full |
| `parquetCompression` | Compression | Balanced, Smallest | Balanced |

Help text explains:
- **Full** stores decimal values without reducing precision. **Compact** stores numeric values as 32-bit floats (about seven significant digits). The app says time, `seconds_elapsed`, timestamp, latitude and longitude always retain full precision; it also notes that Android sensor values are already 32-bit, so the compact setting is expected to change Android export size very little.
- Both compression choices use Zstandard. **Balanced** is faster to prepare; **Smallest** takes longer and makes the files a few percent smaller.

The UI draft is initialized from `getParquetPrecision` and `getParquetCompression`, whose missing-value fallbacks are Full and Balanced. Its `beforeRemove` listener has the same branch direction as Aggregation Settings: `RESET` returns without saving; non-`RESET` removals persist the draft after 1 ms (Parquet Settings HBC pseudo-source **1057112–1057150**). The entry call is now static: ExportScreen passes `screen: "Parquet Settings"` to the shared AggregationOptions row, whose press handler calls `navigation.navigate(screen)`. The exact return action (header back, Android system back or interactive gesture) remains runtime/platform-open; the navigation runtime generates the `beforeRemove` action. See [the advanced-settings route/caller audit](EXPORT_ADVANCED_SETTINGS_ROUTE_CALLERS_1.72.md).

The exporter maps the display values to native worker options via `getParquetOptionsFromState` (HBC around **1057242–1057260**):

- `parquetCompressionLevel`: Balanced → 3; Smallest → 9.
- `parquetCompact`: Full → false; Compact → true.

The Parquet screen's footer warns that temporary files are created on-device and sufficient free storage is needed. The help text says convertible CSVs are written as `.parquet`; empty CSVs and files whose rows do not match their header remain CSV; audio, images and other non-converted files are included unchanged in the ZIP.

**Anchors:** Parquet screen/options/listener **1056940–1057385**; settings getters/defaults **573706–573743**; exporter option conversion **1057242–1057260**.

### Local rebuild implications

1. Preserve the format IDs separately from display labels; `.csv` is Combined CSV, not ordinary CSV-in-ZIP.
2. Expose all seven supported formats without a paid/free distinction or entitlement state.
3. Treat Combined CSV resampling as an export pipeline setting with seconds-based bin widths and typed numeric/categorical aggregators.
4. Preserve Parquet's fixed precision exceptions and Zstandard compression-level mapping if byte/schema parity is required.
5. Do not enforce the original naming-pattern/format compatibility rejection. Allow the pattern selection for every format; only expand `AGGREGATION_OPTION` when the selected exporter supplies aggregation options, otherwise preserve it as a literal token or apply another non-blocking naming rule.
6. Entry navigation is statically closed: the shared AggregationOptions component calls `navigation.navigate(screen)` with `Aggregation Settings` or `Parquet Settings`. Retain runtime validation for the exact return action delivered to `beforeRemove` (header back, Android system back and interactive gesture), draft persistence outcome and dirty-state behavior. Static handlers save on non-`RESET` and skip `RESET`.

**Static conclusion:** all seven format choices, their original Pro flags (reference only), the two advanced-settings screens, option values/defaults, worker argument mappings, original naming compatibility rejection (not to be implemented) and the UI's save-on-non-RESET/skip-on-RESET branch are now statically documented. Exact rendered selection states, entitlement account behavior, the exact route-return action/save interaction (including `beforeRemove` action type) and output fixtures remain runtime/UI validation.

### Map Selector and geofence evaluator

The Map Selector is the geometry editor launched from a Rule Engine Location Geofence condition. It returns either a circle tuple (longitude, latitude, radius in km) or a polygon vertex array, not both. The static route contract, search/permission flow, radius bounds and polygon editing controls are documented in [GEOFENCE_MAP_SELECTOR_AND_RULE_EVALUATION_1.72.md](GEOFENCE_MAP_SELECTOR_AND_RULE_EVALUATION_1.72.md).

The same report traces the evaluator's 30-second Location-cache gate, Haversine circle distance, even-odd polygon containment and strict Inside/Outside boundary semantics. Map tile rendering still requires network access; the rule evaluator itself is local and does not depend on remote services.

## 10. Remaining UI-analysis work

Static component/navigation reconnaissance is now sufficient to identify the major local screen families and their entry points. The following work is still open (product paywalls, tiers and quotas are excluded):

1. Capture the original 1.72 app's screen screenshots and layout geometry for every in-scope state; HBC style objects are not a substitute for rendered measurements.
2. Enumerate every nested setting control and record its default, validation, cancel/save semantics and immediate side effect. The 13 section groups above are a map, not a full control-by-control inventory.
3. Exercise empty, permission-denied, unavailable-hardware, active-recording and selection states on a real device; exclude account/Study-plan states.
4. Verify platform-specific navigation/header/tab behavior, especially iPad layout.
5. Produce a final interaction matrix and compare it with the native rebuild.

**Static conclusion:** the main navigation, major local route families, Logger recording surface, Recordings list/bulk actions, Details actions, Sensor detail sections and All Settings taxonomy are mapped. **Runtime/visual conclusion:** incomplete; no screenshots, tap-through fixture or visual parity claim is made here.
