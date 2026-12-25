# Sensor Logger Android 1.72 — navigation and local-screen inventory

**Target:** original Sensor Logger Android 1.72 only  
**Branch:** `inspect-original-apks`  
**Evidence:** 1.72 Hermes v99 decompiler output, checked-in as `analysis/original-apk-1.72/original-app-pseudo-1.72.js.gz`; extracted Actions artifact run [51321212670](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/51321212670).  
**Evidence class:** static component/navigation reconstruction. The pseudo-source is decompiler output, not original JS. No controlled device interaction or screenshot-geometry capture was performed in this pass.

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

The root `App` component registers the following native-stack routes at HBC lines **221642–222092**. The tab navigator is itself the `TopLevelTabBar` route.

| Route name | Identified component / purpose | Scope note |
|---|---|---|
| `TopLevelTabBar` | Five-tab navigator | Local entry point |
| `View Sensor` | Sensor detail/settings view (`SensorSettings`) | Local |
| `Details` | Recording directory details (`DetailsScreen`) | Local |
| `Stream` | `StreamScreen` | Remote streaming; deferred |
| `Settings Preview` | Preview settings view | Local preview |
| `Questionnaire` | `QuestionnaireScreen` | Study workflow; optional study feature |
| `Whats New` | `WhatsNewScreen` | Informational |
| `Health Check` | `HealthCheckScreen` | Local diagnostics |
| `Settings` | `SettingsSections` / section list | Local settings entry |
| `Plot` | Plot view (`PlotsScreen`) | Local |
| `Tags` | `TagsScreen` | Local catalogue/tag editing |
| `Subscribe` | Subscription/pro screen | Entitlement UI |
| `App Icon` | `AppIconScreen` | Presentation setting |
| `Export` | `ExportScreen` | Local export plus excluded remote branches |
| `Add Study` | `AddStudyScreen` | Study workflow |
| `Create Study` | `CreateStudyScreen` | Study workflow |
| `Storage Location` | `StorageLocationScreen` | Study-region selection; entitlement-gated |
| `Study Detail` | `StudyDetailScreen` | Study workflow |
| `Info Editor` | `InfoEditorScreen` | Recording/study metadata |
| `Aggregation Settings` | `AggregationSettingsScreen` | Study/export aggregation |

**Evidence boundary:** these are registered route names from the root stack. Some screens are part of remote Studies/Stories/Streaming or subscription features and are not requirements for the local recording rebuild. HBC component declarations are indexed at AboutScreen **673647**, DetailsScreen **1065043**, RecordingsScreen **1157330**, StudiesScreen **1347030**, StoriesScreen **1362915**, LoggerScreen **1446436**, StorageLocationScreen **1520217**, SettingsSections **1520819**, SensorSettings **1530066**, SensorZooSectionsScreen **1534932**, and StudyDetailScreen **1149464**.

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

### Sensor Zoo screens

`SensorZooSectionsScreen` begins at HBC **1534932**. The local categories are Orientation (AHRS), Step Counter, Compass and Location; the category/configuration behaviors and filter defaults are covered in [SENSOR_ZOO_FILTER_CATALOGUE_AND_CONFIGURATION_1.71_1.72.md](SENSOR_ZOO_FILTER_CATALOGUE_AND_CONFIGURATION_1.71_1.72.md). The screen is a local configuration route, distinct from the Skills/MCP marketplace path.

## 7. Other local and informational routes

- **Health Check** (`HealthCheckScreen`, **1533586**) presents diagnostic rows for Heart Rate, Wrist Motion, Watch Location, Watch Barometer, Watch Magnetometer, Watch Compass, Watch Microphone, Camera and Bluetooth (source inventory at **1533379**). Several Watch rows refer to paired Wear OS capabilities and should not be mistaken for handset Android sensors.
- **About** (`AboutScreen`, **673647**) is a sticky-section list. It contains Customise (colour/icon/language), Upgrades (subscribe/cloud), Resources (new/help/health/awesome), References (unit/coordinate/sampling/deeplinks/skills/sandbox/zoo/citations), Support (feedback/email) and Info (about/privacy/terms/loggerlabs) at **673710–673769**. Many links lead to remote/documentation/entitlement flows.
- **Storage Location** (`StorageLocationScreen`, **1520217**) is for study data region selection, not the normal recordings directory. Its copy says the region cannot be changed after study creation; selecting a specific region requires Pro or Ultimate (HBC **1520328–1520402**). Keep this separate from local recording storage settings.
- **Studies** and **Stories** are top-level tabs, with study creation/joining, storage region, questionnaire and story-template flows. Their wider remote/team/participant functionality is not required for local sensor capture parity.

## 8. Remaining UI-analysis work

Static component/navigation reconnaissance is now sufficient to identify the major local screen families and their entry points. The following work is still open:

1. Capture the original 1.72 app's screen screenshots and layout geometry for every in-scope state; HBC style objects are not a substitute for rendered measurements.
2. Enumerate every nested setting control and record its default, validation, cancel/save semantics and immediate side effect. The 13 section groups above are a map, not a full control-by-control inventory.
3. Exercise empty, permission-denied, unavailable-hardware, active-recording, study-associated and selection states on a real device.
4. Verify platform-specific navigation/header/tab behavior, especially iPad layout.
5. Produce a final interaction matrix and compare it with the native rebuild.

**Static conclusion:** the main navigation, major local route families, Logger recording surface, Recordings list/bulk actions, Details actions, Sensor detail sections and All Settings taxonomy are mapped. **Runtime/visual conclusion:** incomplete; no screenshots, tap-through fixture or visual parity claim is made here.
