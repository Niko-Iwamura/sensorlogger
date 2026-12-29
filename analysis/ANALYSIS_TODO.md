# Sensor Logger Android 1.72 — analysis and validation roadmap

**Updated:** 2026-12-29  
**Working branch:** `inspect-original-apks`  
**Status companion:** [ANALYSIS_STATUS.md](ANALYSIS_STATUS.md)  
**Rebuild comparison:** [RECORDING_PERSISTENCE_REBUILD_GAP_AUDIT_1.72.md](RECORDING_PERSISTENCE_REBUILD_GAP_AUDIT_1.72.md)

This file is the current work board, not a chronological research log. It separates what is already established from what still needs static investigation, original-app runtime validation, or rebuild specification work.

## 1. Scope and working rules

**Implementation policy:** Ignore all app-imposed product restrictions in the original APK. Do not reproduce subscription/Pro/Ultimate gates, paywalls, recording or sensor quotas, count caps, premium-format restrictions or account/Study plan limits. Only real OS/permission, hardware/API capability, shell/process and filesystem constraints remain. Keep source evidence for context, but never turn those business rules into Kotlin requirements.


- **Primary target: Sensor Logger Android 1.72.** Do not spend time on a full 1.71/1.72 APK comparison. The focused export-route comparison already exists; broader version work is deferred unless a concrete 1.72 question requires it.
- **Local rebuild scope:** sensor capture, recording, metadata, files/media, checkpointing, recovery, local processing, annotations, Records UI, naming and local exports.
- **Out of scope:** MQTT/cloud accounts, cloud sync/storage, remote sharing/publishing and cross-device features. MCP/remote integration investigation remains last, after local parity.
- **Static evidence is not runtime proof.** A checked/closed static item means the code path is documented, not that an Android device has demonstrated the behavior.
- **Do not re-analyze completed paths without a concrete contradiction.** Follow the focused reports linked below.
- **Do not start a Kotlin implementation task from an unresolved behavior.** First record the original contract, failure behavior, uncertainty and acceptance test.
- Keep original-app quirks separate from intentional rebuild corrections. Do not silently reproduce a defect or silently “fix” it.

### Status vocabulary

| Status | Meaning |
|---|---|
| **STATIC CLOSED** | Relevant 1.72 call path and behavior are documented with source/bytecode evidence. Runtime tests may still be open. |
| **STATIC OPEN** | A specific call path, initializer, alias or behavior is still not resolved. |
| **RUNTIME OPEN** | Static behavior is sufficiently specified to test, but original-app/device observations are missing. |
| **PARTIAL** | Some behavior is documented; a named residual remains. |
| **DEFERRED** | Deliberately not part of the current execution order. |

## 2. At-a-glance state

| Area | Static state | What remains |
|---|---|---|
| Android sensor acquisition | **STATIC CLOSED** | Device/rate/timestamp/lifecycle fixtures. |
| Recording start and writer admission | **STATIC PARTIAL / RUNTIME OPEN** | HBC importer/call-site census and native bridge lifecycle are checked; normal LoggerScreen's initial sensor-start handoff is not found in the recovered JS route. Runtime call tracing is required; event-admission and stop/failure fixtures remain. |
| CSV writer, flush and close | **STATIC CLOSED** | Runtime disk/write/close failure and concurrency fixtures. |
| Checkpoint and segment rotation | **SUCCESS PATHS STATICALLY TRACED / RUNTIME OPEN** | Both ordinary and active-audio + enabled-Microphone paths reach getRecordingMeta → makeCurFileDir → shared CSV Promise.all → rewriteMetadata after any audio stop/restart. The audio file being finalized is moved under the old current directory before curFileDir advances; the next audio interval uses the next segment directory. Runtime work remains for per-segment MP4 existence/playability, move failures, partial close, crash, schedule/DST and sidecars. |
| Interrupted recovery and Metadata.csv | **STATIC CLOSED** | Runtime orphan-directory, metadata-byte and write-failure fixtures. |
| Location/GPS | **STATIC CLOSED / RUNTIME OPEN** | Clean-install base object is `{sensorState: {}, recordings: []}`; persisted JSON overlays it, detected hardware inventory is a separate `sensors` field, and no physical `Location.speed` is initialized. Missing/invalid speed reaches getter fallback `0` ms. Manual interval and provider re-registration/cadence fixtures remain. |
| NTP timestamp correction | **STATIC CLOSED / RUNTIME OPEN** | NTP preference/default/UI gates, UDP4 NTP exchange, 8-attempt success-only median, offset/delay formula, three-hour refresh, session-state retention, non-system event timestamp correction and Camera timestamp fallback are documented in [the NTP report](NTP_TIME_SYNCHRONIZATION_AND_TIMESTAMP_CORRECTION_1.72.md). Network accuracy, failure timing and clock-change fixtures remain. |
| Network, Wi-Fi, Bluetooth, Activity, Brightness, Camera and Microphone | **STATIC CLOSED / RUNTIME OPEN** | The 1.72 local handset adapter surfaces are documented across native acquisition, capture/media, Bluetooth, Network/Wi-Fi and Activity/Brightness reports. Permission, cadence, payload and failure fixtures remain runtime work. |
| StepWindow / Sensor Zoo algorithms | **STATIC CLOSED / RUNTIME OPEN** | Both concrete constructors directly calculate capacity (100 Hz scale; minima 50/10); raw HBC confirms ring overwrite and startup gates. Deterministic step-count/cadence fixtures remain. |
| Route Editor / linear referencing | **STATIC CLOSED / RUNTIME OPEN** | 1.72 RouteEditorScreen UI, encoded polyline/value storage, GeoJSON parsing/import, source-side 5,000-point and 32-code-unit limits, 17 bundled samples, route setter guards and Location projection outputs are documented in [the Route Editor report](ROUTE_EDITOR_AND_LINEAR_REFERENCING_1.72.md). Those app-imposed caps are source observations only and are not rebuild requirements. RoutePositionFilter tuning defaults are 50 m max offset and 90 m/s max speed. Raw HBC shows the importer compares positive asset.size against closure slot24, initialized null and reused for the selected point-label index; this statically predicts a “too large” branch for non-empty files when size is supplied. Confirm the importer defect only to make an explicit rebuild correction; do not reproduce an arbitrary size/point/label cap. GPS projection and editor/import interactions remain runtime-open. |
| Rule Engine and geofencing | **STATIC CLOSED / RUNTIME OPEN** | Local Rule Engine state/defaults, 7 condition types, 8 action types, 18 sensor namespaces, scheduler/cache, ordering, logs, sampling updates, trigger modes and UI are documented. The Map Selector route and circle/polygon editor, coordinate/address search, radius/vertex controls, 30-second Location freshness, Haversine/ray-cast evaluator, Inside/Outside bounds and malformed-polygon edge are traced in [the geofence report](GEOFENCE_MAP_SELECTOR_AND_RULE_EVALUATION_1.72.md). Runtime transition, map/geocoder, GPS-quality, geofence boundary and action-race fixtures remain. MQTT-specific condition/template behavior is excluded from local parity. |
| Records, filters and naming | **STATIC PARTIAL / RUNTIME OPEN** | Records/catalogue sort, tag, rename/delete and naming contracts are documented; the Tags route's global vocabulary, bulk tri-state, reserved tags, add/remove and last-occurrence confirmation are traced in [the Tags report](TAGS_SCREEN_AND_RECORDING_TAG_SEMANTICS_1.72.md). Raw HBC shows the shared MAX_TAG_LENGTH getter returns module 1319 (the i18n namespace object), not a numeric constant, so the over-length guard is predicted ineffective. Do not invent or reproduce an app-level tag-length cap; validate long Unicode values and actual serialization instead. The five-tab/53-route navigation and major local screen/control surfaces are mapped in [the UI inventory](ORIGINAL_UI_NAVIGATION_AND_SCREEN_INVENTORY_1.72.md). Screenshot geometry, dynamic UI states and geocoder/locale fixtures remain. |
| Export formats | **STATIC PATHS DOCUMENTED / RUNTIME OPEN** | The seven format engines and settings/worker arguments are documented. Raw HBC now proves the per-record ZIP path: final target `makePath(...) + extension`, temp target `final + .tmp`, ZIP writer destination equals the finalizer's `fs.mv` source, and the finalizer moves to the same final target. On the ZIP branch this is exactly `.zip.tmp`, under Android `DocumentDir`; the shared `.dir.tmp` and separate `prepareZip` helper are distinct. See [raw-HBC ZIP closure proof](ZIP_TEMP_PATH_RAW_HBC_CLOSURE_PROOF_1.72.md) and [ZIP path audit](ZIP_TEMP_PATH_AND_FINAL_MOVE_AUDIT_2026-12-29.md). Output bytes, collisions, cleanup, entry ordering and native Parquet behavior still need runtime fixtures. |
| Screen-by-screen UI parity | **STATIC PARTIAL / VISUAL RUNTIME OPEN** | Static route map and major nested local settings controls are documented: five tabs, 53 root stack routes, 13 All Settings groups, five sampling groups with interval bounds/presets, Logger/Recordings/Tags/Details/Sensor surfaces, Route Editor/linear referencing, Rule Engine routes, NTP timestamp controls, seven output formats, Combined CSV aggregation settings and Parquet precision/compression settings, plus ExportScreen dispatch. Effective clean-install getter fallbacks for the main local settings are catalogued in [the settings default report](SETTINGS_GETTER_DEFAULTS_AND_CLEAN_INSTALL_EFFECTIVE_STATE_1.72.md); the NTP algorithm is documented separately in [the NTP report](NTP_TIME_SYNCHRONIZATION_AND_TIMESTAMP_CORRECTION_1.72.md). Clean-install accent behavior is now statically resolved: no custom swatch is selected; root screen options receive undefined accent tint values while the separate React Navigation DefaultTheme remains configured. Camera-lens order, sensor-section order and language/device-locale precedence are also statically resolved. The Expo locale-change hook has no recovered caller in the 1.72 bundle; runtime confirmation is still open. Exhaustive non-paywall dialogs, destination/failure states, screenshot geometry and physical-device interactions remain. See [the 1.72 UI inventory](ORIGINAL_UI_NAVIGATION_AND_SCREEN_INVENTORY_1.72.md). |
| Rebuild handoff specification | **NOT COMPLETE** | Consolidate contracts, ownership boundaries, models and acceptance criteria. |

**Reality check:** the deepest original-app reverse engineering so far is in native acquisition and recording/persistence. Metadata writer internals are not an outstanding static-analysis task. The main start-path acquisition boundary, a few static edge questions, runtime validation and UI inventory are the meaningful gaps.

## 3. Immediate static-analysis queue

These are the next source-analysis tasks. Finish them before broadening the investigation.

### ST-01 — Resolve the normal LoggerScreen native-acquisition boundary

**Status: STATIC CENSUS CLOSED / RUNTIME HANDOFF OPEN.** The direct LoggerScreen route, all relevant HBC call sites and native adapter lifecycle semantics have been checked. The unresolved initial native-start invocation is not present in the recovered normal UI call graph; further static keyword searches are not useful.

Known facts:
- LoggerScreen is module **3013**. Its dependency slot 15 resolves to recording-manager module **1987** (factory HBC Function **#1994**).
- The direct UI route is `toggleRecording` (#35906) → `runRecordingStart` (#35908).
- In that generator, the Stream-provider status callback is registered, the `internalStartRecording` method reference is loaded, `gotData` (#21595) is called at relative offset `0x16b5`, and `internalStartRecording` is invoked at `0x17c5`.
- `gotData` (#21595, `0x006b806c`) is a callback factory: it prepares Sensor Zoo/rule context and returns event-processing closure #30345 (`CreateClosure`/`Ret` at relative `0x442–0x44d`). That returned handler is passed to `internalStartRecording`; it does not start native acquisition.
- The direct #35908 body does **not** call the manager's public `subscribe()` method.
- Sensor Settings is module **3125**. It imports native adapter module **1315** for `getSensorInfo` and recording-manager module **1987` for preview `subscribe()` (#16127) / `unsubscribe()` (#16128).
- Compass Preview (module **3135**) and Orientation Preview (module **3137**) also call manager module #1987's `subscribe()` / `unsubscribe()` API. These preview subscriptions are not evidence of main recording startup.
- SandboxScreen module **3042** has a separate `startRecordingBackground()` call (callback #30561); that is not the normal LoggerScreen path.
- The relevant HBC call-site census found no normal LoggerScreen native sensor-start invocation. LoggerScreen's own `.subscribe` call is on the MQTT client; its `.startRecording` call is Camera Video.
- LoggerScreen #35908 does call a similarly named `startRecordingActivity` helper on one branch, but this resolves to module **3019**, whose four activity-recording exports are empty `LoadConstUndefined; Ret` stubs (#21694–#21697). It does not start Android sensors; see the coordinator trace for the exact call and function offsets.
- Native Smali confirms that adapter `initialize()` does not start acquisition. Foreground acquisition requires explicit `startRecording()` (calls `Llz7.i()` then `Llz7.k()`); background acquisition requires explicit `startRecordingBackground()` / service start. Resume restarts only a previously paused active session.

**Work completed in the current static pass**
1. Mapped LoggerScreen's manager dependency and closure environment.
2. Enumerated manager/native-adapter call sites across the relevant HBC modules; separated MQTT and Camera calls from sensor acquisition.
3. Identified all concrete manager `subscribe()` callers in the inspected bundle: Sensor Settings, Compass Preview and Orientation Preview.
4. Traced the `internalStartRecording` callee itself: wrapper #16121 → async generator #27381 → HBC body #34606. The body performs recording setup/writer work and does not invoke manager `subscribe()` or native `startRecording` / `startRecordingBackground`.
5. Mapped the six arguments passed by #35908 at HBC relative offset `0x17c5`; the result from `gotData` (#21595) is passed as one argument to the writer/setup method. It does not convert the method call into an acquisition start.
6. Inspected native adapter/service Smali for initialize, foreground start, background start, pause/resume and destroy behavior; ruled out automatic start during module initialization.
7. Updated [the coordinator trace](RECORDING_START_COORDINATOR_AND_SCHEDULED_SPLIT_ARGUMENTS_1.72.md), sections 2.1–2.5, with the importer census, argument handoff, writer-only callee and native lifecycle evidence.

**Remaining work — runtime only**
1. Instrument native `startRecording()` / `startRecordingBackground()` and the JS callbacks while starting a normal LoggerScreen recording. Determine whether an outer provider, runtime registration or dynamic callback mediates the call.
2. Correlate native start, data-event delivery, #35908 entry, writer-map insertion and first CSV append. Only then conclude whether acquisition is ordered before or after writer installation.

**Static conclusion:** the recovered 1.72 bundle census is complete. The normal route's initial acquisition handoff is absent from the statically recovered direct call graph; do not repeat broad name searches.

**Evidence:** [LoggerScreen start coordinator and scheduled split trace](RECORDING_START_COORDINATOR_AND_SCHEDULED_SPLIT_ARGUMENTS_1.72.md), [start admission and initial writer setup](RECORDING_START_ADMISSION_AND_INITIAL_WRITER_SETUP_1.72.md), [start/stop admission](RECORDING_START_STOP_ADMISSION_1.72.md), [native acquisition bridge](NATIVE_SENSOR_ACQUISITION_BRIDGE_AND_EVENT_GATE_1.72.md), and [native acquisition Smali report](NATIVE_SENSOR_ACQUISITION_LLZ7_1.71_1.72.md).

### ST-02 — Resolve split-recording record identity and cross-checkpoint path reuse

**Status: NORMAL AND ACTIVE-MICROPHONE SUCCESS PATHS STATICALLY RESOLVED / MEDIA OUTPUT AND FAILURE RUNTIME OPEN.**

The raw HBC and generated 1.72 pseudo-source establish the checkpoint-return identity and directory progression:

1. On its first resume, splitRecording (#35910) initializes its recording-side/helper frames and calls checkpointRecording({}).
2. It yields that Promise. On resume, the resolved return value is stored into the recording frame's nested slot 2.
3. The successful split branch uses that exact object for path, title, optional stream, study metadata, tags, and the addRecording recording argument.
4. With no active audio, checkpointRecording calls getRecordingMeta() (manager slot 23), then makeCurFileDir(new Date()) (slot 32), then enters CSV rotation.
5. With an active Audio.Recording URI and enabled Microphone, checkpoint first calls stopAudio({keepSessionActive:true}), then setupAudio(microphoneDescriptor). It yields at HBC 0x01d6–0x01eb.
6. On normal Promise fulfillment, generator state 3 resumes through the ordinary .next() continuation (0x00ee–0x00f2) and falls through to 0x025a. It then calls getRecordingMeta() and makeCurFileDir(new Date()) (0x025a–0x029e), enters the shared CSV Promise.all after the directory await (0x0115–0x0169), and reaches the common rewriteMetadata / Checkpoint completion leg (0x005e–0x00d0).
7. stopAudio has already moved the just-finished audio file under the old current curFileDir before that directory advances. The next audio interval is later finalized under the newly current segment directory. Repeated Microphone.mp4 basenames therefore reside under different segment directories on the successful path.

**Resolved:** within-call object identity and successive segment path progression for both the ordinary CSV and active-audio + enabled-Microphone success paths. The previous claim that active Microphone bypasses CSV rotation/Metadata rewrite and repeatedly uses the same full Microphone.mp4 destination is withdrawn.

**Remaining runtime validation — media bytes and failure edges**
1. Start a recording with Microphone enabled and confirm an active audio URI.
2. Trigger two checkpoints; verify the first and second finalized MP4 files exist under distinct segment directories, and record their hashes/playable durations.
3. Confirm each catalogue path matches the directory receiving its finalized audio file.
4. Stop normally and verify the last active interval is finalized under the current segment directory without replacing earlier segments.
5. Use an instrumented failure case to test directory-advance, stopAudio/mv and rename failures; do not infer failure behavior from the normal successful path.

**Wrapper/generator environment notes:** async wrapper #21616 creates #30369; #30369 stores its arguments and generator bookkeeping before creating #35910. The missing wrapper-local slot stores were initially mistaken for an unexplained capture gap. The inner split generator's first-resume branch initializes its own recording/helper frames (source window 1444116 onward), then awaits checkpointRecording; the resolved object is what populates nested slot 2. There is no need to infer those values from similarly numbered slots in Function #3020's separate module environment.

**Evidence:** [segment catalogue path identity](SEGMENT_CATALOGUE_PATH_IDENTITY_1.72.md), [LoggerScreen start coordinator and scheduled split trace](RECORDING_START_COORDINATOR_AND_SCHEDULED_SPLIT_ARGUMENTS_1.72.md), [checkpoint/segment rotation deep dive](CHECKPOINT_SEGMENT_ROTATION_DEEP_DIVE_1.72.md), [microphone checkpoint persistence](MICROPHONE_CHECKPOINT_PERSISTENCE_1.72.md), and raw HBC/pseudo-source in [CONTINUED_RECORDING_TRACE_1.72.md](CONTINUED_RECORDING_TRACE_1.72.md).

### ST-03 — Recover the clean-install Location state

**Status: STATIC CLOSED — exact base state, AsyncStorage overlay and Location getter path are documented.**

Known facts:
- Settings/context module **1563**, factory HBC Function **#1570** at `0x00485b1a`, sets `STATE_KEY = "state"` (factory-relative `0x10c8`; absolute `0x00486be2`).
- Module **3029** factory HBC Function **#3036** at `0x004f9d5c` constructs the fallback object at factory-relative offsets `0x0211–0x0225`: `sensorState: {}` and `recordings: []`.
- Startup loader HBC Function **#39159** at `0x0091ccec` puts that fallback in its state environment (relative `0x13ae–0x13e1`), reads AsyncStorage `state` (relative `0x1370–0x1380`), parses it and overlays parsed properties over the fallback (relative `0x0d2a–0x0d63`). If the key is absent and resolves null, the parsed value is null and the overlay is skipped.
- The loader separately calls native `getSensors()` and attaches detected hardware/source names under a separate `sensors` property. It does not construct physical per-source settings in `sensorState`. The loader's Watch-source defaults are behind a `Platform.isPad` branch and do not apply to Android.
- The Location settings row reads `getSensorSpeed(state, "Location")`, exposes quick choices 1,000 and 10,000 ms plus a 50–1,800,000 ms range, and calls `setSensorSpeed` for explicit selection. Setter HBC Function **#13684** at `0x005dd04d`.
- Getter HBC Function **#15329** at `0x00601ad0` returns a valid stored BigInt speed; when absent/invalid it returns numeric `0` for Location. Thus the clean-install state has no stored Location speed and uses the fastest-provider request sentinel. The 10-second value seen in an export is a manual setting, not a clean-install default.

There is no more static ST-03 work. Move provider cadence, permissions, background execution and mid-recording re-registration to RT-05.

**Evidence:** [Location persistence, clean-install state and frequency adjustment](LOCATION_FREQUENCY_ADJUSTMENT_AND_MAX_DEFAULT_1.72.md), [Location/GPS sampling contract](LOCATION_GPS_SAMPLING_CONTRACT_1.72.md).

### ST-04 — StepWindow capacity conversion (closed)

**Status: STATIC CLOSED — the presumed inherited conversion does not exist.**

The raw 1.72 HBC constructors allocate their concrete instances with `NewObjectWithParent` and directly compute/assign `capacity`; neither body calls a shared StepWindow base constructor.

- Adaptive Threshold: HBC #15263 at `0x005ff9fd`; `max(50, round(windowSizeSeconds * 100))`.
- Windowed Peak Detection: HBC #15267 at `0x005ffd08`; `max(10, round(windowSizeSeconds * 100))`.
- Raw update functions #15265/#15269 also confirm append-until-full then modulo overwrite, Adaptive half-capacity startup and Windowed full-capacity startup with delayed centre selection.

There is no more static ST-04 work. Keep only the real-device/numeric algorithm fixtures under RT-08.

**Evidence:** [StepWindow capacity and filter ring buffer](STEPWINDOW_CAPACITY_AND_FILTER_RING_BUFFER_1.72.md).

### ST-05 — Close the small remaining local-feature static questions

**Status: STATIC CLOSED for the inspected local 1.72 adapter/feature surface; runtime behavior remains open.**

- Android Headphone capability is statically resolved: adapter HBC #13045 always returns false; permission/status wrappers yield denied and recording gate #36040 returns false; native `mz7.w` sensor map has no Headphone entry. Do not treat it as a grantable Android permission or alias it to phone motion sensors. The other handset-side local adapters are covered by the native acquisition, capture/media, Bluetooth, Network/Wi-Fi and Activity/Brightness reports; no additional static handset adapter gap is currently identified. Runtime permissions and device payloads remain open.
- Custom Bluetooth decoders are a genuine local extension system, not Skills/MCP: the 1.72 local file/state lifecycle, add/refresh/delete actions, parser/validator, security-pattern gate, dynamic registry and recording/preview hookup are traced in [CUSTOM_BLUETOOTH_DECODER_LOADING_1.72.md](CUSTOM_BLUETOOTH_DECODER_LOADING_1.72.md). Runtime JS and BLE peripheral fixtures remain open. The regex gate is not a security sandbox; the rebuild must make an explicit execution/isolation decision.
- The local Rule Engine is now statically closed: the seven condition families, eight action families, settings defaults, 60-second scheduler, 30-second data cache, On Change/Every Time semantics, rules.csv logging and screen routes are documented in [RULE_ENGINE_RUNTIME_AND_UI_1.72.md](RULE_ENGINE_RUNTIME_AND_UI_1.72.md). Map Selector and geofence geometry/evaluation (Haversine circles, even-odd polygon test, freshness gate and malformed polygon edge) are documented in [GEOFENCE_MAP_SELECTOR_AND_RULE_EVALUATION_1.72.md](GEOFENCE_MAP_SELECTOR_AND_RULE_EVALUATION_1.72.md). The engine only runs within the recording event path; runtime map/geo and action ordering fixtures remain.
- Language selection is statically traced in [LANGUAGE_SELECTION_AND_DEVICE_LOCALE_FALLBACK_1.72.md](LANGUAGE_SELECTION_AND_DEVICE_LOCALE_FALLBACK_1.72.md): the 13-code translation map, Expo first-locale initialization, Chinese TW/HK/MO normalization, English fallback, explicit saved-language override and Restore Settings reset. The app exposes a locale-change hook but the 1.72 bundle has no recovered consumer; runtime OS-locale-change confirmation remains open.
- NTP is statically traced as an in-scope timestamp feature rather than a UI-only setting: the original preference defaults disabled with `time.google.com`; the runtime median offset is held in session memory, refreshed every three hours, applied to non-system sensor events and to Camera's fallback file timestamp. Network and clock accuracy remain runtime-open. See [NTP_TIME_SYNCHRONIZATION_AND_TIMESTAMP_CORRECTION_1.72.md](NTP_TIME_SYNCHRONIZATION_AND_TIMESTAMP_CORRECTION_1.72.md).
- TagsScreen is statically traced for single/bulk route arguments, catalogue-wide vocabulary, tri-state selection, reserved names, add validation, updateRecording mutations and last-occurrence confirmation. Runtime interactions remain open; see [TAGS_SCREEN_AND_RECORDING_TAG_SEMANTICS_1.72.md](TAGS_SCREEN_AND_RECORDING_TAG_SEMANTICS_1.72.md).
- Shared tag-length guard is now traced to a likely wrong-import defect: module 1814's MAX_TAG_LENGTH getter returns dependency module 1319 (i18n), not a numeric limit. This predicts ineffective length checks in TagsScreen and Rule Engine. Do not copy the defective guard or invent a numeric maximum; verify long-tag Unicode/serialization behavior instead.
- Local processor/plugin boundary is resolved for the visible APK UI: Sensor Zoo is the bundled local category/filter system with persisted configuration; the Skills screen's `/plugin marketplace add` / `/plugin install` commands target the external `awesome-sensor-logger` agent package and `https://mcp.sensorlogger.app/mcp`, not a local sensor filter loader. No further work on that remote path is needed for local parity; keep it deferred/out of scope.
- The `segmentTitle` consumer is resolved: the segment record receives `NNN - <location name>` when Smart Name/cache has supplied a value, otherwise `NNN - <date string>`. This does not mutate the main persisted recording title; the known title reducer callers pass explicit user-entered text. Keep this distinction in the rebuild contract.
- Smart Name/cache miss-hit and candidate filtering are statically traced. Raw HBC now proves that reverse geocoding is asynchronous, attaches only a success `.then` callback, has no caller-level catch/retry/connectivity check, and does not block sensor event processing. If the native geocoder rejects, the segment-name closure stays unset; if it resolves empty/rejected candidates, the date-suffix fallback remains. Actual no-network native result and rejection diagnostics, plus geocoder-vs-checkpoint timing, remain runtime questions.
- Camera photo HBC Boolean path is now reduced: the base64/remote branch is selected when any HTTP Push/MQTT/eligible Stream `sendPhotos` flag is true. The local unlink predicate separately requires HTTP or MQTT `sendPhotos` to be true, so it cannot be true on the local branch where those same flags are false. Under normal stable settings objects the `fs.unlink` branch is statically unreachable and local persistence proceeds through `fs.mv`. Exotic mutation/runtime failure cases are not tested; see the Boolean reduction in [MEDIA_FILE_PERSISTENCE_1.72.md](MEDIA_FILE_PERSISTENCE_1.72.md).
- Keep the existing decompiler/environment-slot uncertainty explicit.

**Evidence:** [Android Headphone source capability](ANDROID_HEADPHONE_SOURCE_CAPABILITY_1.72.md), [Smart Name and cached location naming](SMART_NAME_AND_CACHED_LOCATION_NAMING_1.72.md), [native capture adapters and media](NATIVE_CAPTURE_ADAPTERS_AND_MEDIA_1.71_1.72.md), [media file persistence](MEDIA_FILE_PERSISTENCE_1.72.md), and [local Sensor Zoo vs remote Skills/MCP boundary](LOCAL_SENSOR_ZOO_VS_REMOTE_SKILLS_BOUNDARY_1.72.md).

### ST-06 — Recover the local Rule Engine contract

**Status: STATIC CLOSED / RUNTIME OPEN.**

The 1.72 local rule engine is now documented end-to-end from settings and UI through HBC evaluation, condition/action dispatch, source cache, scheduler, state transition and rules log output. Its route family includes Rules Editor, Gallery, Help, Settings, Rule Trigger, Notification Editor and Console. MQTT conditions and remote template/HTTP integrations remain excluded. Do not reopen static code archaeology without a concrete contradiction; use the focused runtime matrix in [RULE_ENGINE_RUNTIME_AND_UI_1.72.md](RULE_ENGINE_RUNTIME_AND_UI_1.72.md).

## 4. P0 — original-app recording and persistence validation

These tests validate the highest-risk paths. They are separate from static source analysis and require the original 1.72 app on a device/emulator plus access to its output files.

### RT-01 — Start, event admission and stop

**Preparation update (2026-12-29):** the source-derived start/admission/stop sequence has been consolidated into [RT-01 start, event admission and stop validation](RT01_START_EVENT_STOP_VALIDATION_1.72.md). A guided ADB capture matrix now covers normal first-row admission, immediate stop, rapid duplicate start, stop under load and background/resume, with explicit NOT RUN boundaries for native registration-result injection, writer-close rejection and callback/removal interleaving. The capture helper and its CI lint do not execute Android runtime cases. All RT-01 runtime checkboxes below remain open until exported recording artifacts and observations are reviewed.

- [ ] Record the exact ordering of native start request, native registration, JS data listener, `internalStartRecording`, writer-map insertion and first appended row.
- [ ] Test a fast source and inspect the first rows for event loss.
- [ ] Test duplicate start, immediate stop, normal stop and final-batch delivery.
- [ ] Test registration returning false and throwing an exception.
- [ ] Test callback delivery around the 50 ms delayed listener removal.
- [ ] Test writer-close rejection and inspect catalogue state, UI error, remaining files and resource cleanup.

**Primary reports:** [runtime fixture protocol](ORIGINAL_APK_RUNTIME_FIXTURE_PROTOCOL_1.72.md), [start/stop admission](RECORDING_START_STOP_ADMISSION_1.72.md), [stream-open readiness and failure](STREAM_OPEN_READINESS_AND_FAILURE_1.72.md), [stop failure and audio cleanup](STOP_FAILURE_ORDERING_AND_AUDIO_CLEANUP_1.72.md), [end-callback catalogue ordering](RECORDING_END_CATALOGUE_COMMIT_ORDER_1.72.md), [post-stop cleanup](END_CALLBACK_POST_STOP_CLEANUP_1.72.md).

### RT-02 — Checkpoint and segment rotation

- [ ] Ordinary CSV branch: verify directory transition, prior CSV preservation, replacement writer headers and rows.
- [ ] Active-microphone branch: verify stop/restart, shared CSV rotation and Metadata rewrite, distinct segment directories, per-segment Microphone.mp4 contents and final-stop output.
- [ ] Run multiple Relative and Time-of-Day checkpoints; compare segment paths, titles, catalogue row count and duplicate-path behavior.
- [ ] Test schedule boundaries, local midnight, timezone change and DST.
- [ ] Inject/induce partial writer-close failure and crash during rotation.
- [ ] Compare each segment directory's `Microphone.mp4` hash/playability after checkpoints 1 and 2 and final stop; verify earlier segment files remain present. Test same-destination replacement only under an induced directory-advance/finalization failure.
- [ ] Exercise optional SensorZoo.json and StudyMetadata.json sidecar creation with the corresponding settings/study enabled.

**Primary reports:** [runtime fixture protocol](ORIGINAL_APK_RUNTIME_FIXTURE_PROTOCOL_1.72.md), [checkpoint/segment rotation deep dive](CHECKPOINT_SEGMENT_ROTATION_DEEP_DIVE_1.72.md), [microphone checkpoint persistence](MICROPHONE_CHECKPOINT_PERSISTENCE_1.72.md), [segment sidecar call graph](CHECKPOINT_SEGMENT_SIDECAR_CALLGRAPH_1.72.md), [segment catalogue path identity](SEGMENT_CATALOGUE_PATH_IDENTITY_1.72.md).

### RT-03 — Interrupted recovery and Metadata.csv

- [ ] Recovery fixtures: directory with ordinary CSV but no Metadata.csv; zero-byte CSV; Metadata.csv-only directory (the recovered literal `.csv` suffix predicate admits it unless a separate exclusion is proven); media-only folder; nested-only CSV; malformed folder date; unreadable sibling; timezone/DST boundaries.
- [ ] Confirm the app indexes qualifying orphan folders but does not resume acquisition, reopen writers or repair incomplete CSV rows.
- [ ] Capture byte-for-byte Metadata.csv v3 output, including header, column order, delimiters, units, blank values and final newline behavior.
- [ ] Change timezone between initial metadata write and checkpoint rewrite.
- [ ] Induce metadata write failure and determine whether any UI/error path exposes it.
- [ ] Test process death at initial metadata write and checkpoint rewrite boundaries.

**Primary reports:** [runtime fixture protocol](ORIGINAL_APK_RUNTIME_FIXTURE_PROTOCOL_1.72.md), [interrupted recovery and metadata lifecycle](INTERRUPTED_RECOVERY_AND_METADATA_LIFECYCLE_1.72.md), [Metadata.csv writer call graph](METADATA_WRITER_CALLGRAPH_1.72.md).

### RT-04 — Writer durability and failure matrix

- [ ] Disk full, partial write, OutputStream.close failure and missing/invalid native stream UUID.
- [ ] Process kill during a row write, during flush, during checkpoint and during stop.
- [ ] Sudden power-loss behavior only if a controlled test environment is available; otherwise mark untested.
- [ ] Compare persisted bytes and tail-row shape; inspect whether a failed write is retried or lost.
- [ ] Verify whether the rebuild's intended safety corrections differ from original behavior.

**Primary reports:** [runtime fixture protocol](ORIGINAL_APK_RUNTIME_FIXTURE_PROTOCOL_1.72.md), [recording writer persistence](RECORDING_FILE_WRITER_PERSISTENCE_1.71_1.72.md), [stream-open readiness and failure](STREAM_OPEN_READINESS_AND_FAILURE_1.72.md), [rebuild gap audit](RECORDING_PERSISTENCE_REBUILD_GAP_AUDIT_1.72.md).

### P0 rebuild gates — keep aligned with the source-to-rebuild audit

The original-to-rebuild audit already defines the implementation risk order. This analysis TODO tracks evidence; the Kotlin implementation remains a separate workstream.

1. **P0-A — writer resource cleanup and serialized start/stop.** Close writers on rejected sources; serialize events, flush, checkpoint and stop; quiesce producers before finalization.
2. **P0-B — checkpoint and segment persistence.** Rotate writer state without restarting Android acquisition; define segment directory/title/catalogue behavior and crash-safe transitions.
3. **P0-C — interrupted recovery and metadata lifecycle.** Recover orphan CSV directories without requiring Metadata.csv; preserve distinct initial-write and checkpoint-rewrite semantics with explicit, observable completion.
4. **P0-D — deterministic failure/crash fixtures.** Test writer failures, stop/checkpoint races, queue/backpressure under resource pressure and process death. Do not copy arbitrary app-level buffer/quota limits or claim power-loss durability without measurement.

**Latest P0-A source-to-rebuild audit (2026-12-29):** [P0-A writer cleanup and stop serialization audit](P0A_REBUILD_WRITER_CLEANUP_AND_SERIALIZATION_AUDIT_2026-12-29.md) pins the three unclosed-writer rejection paths (SensorManager registration, Location permission and root denial) and the poller shutdown gap: the stop path joins for 1.5 s while root checks/channel commands have 4 s timeouts. P0-A remains open; this is source analysis and a correction/test contract, not a Kotlin patch or runtime result. The inspected rebuild branch currently has only the five LocationCloaking JVM tests and no recording-specific or Android instrumentation tests; see the test-harness section of the P0-A report.

**Latest P0-B source-to-rebuild contract (2026-12-29):** [P0-B checkpoint and segment rebuild contract](P0B_CHECKPOINT_SEGMENT_REBUILD_CONTRACT_2026-12-29.md) documents the original Relative/Time-of-Day scheduler, common successful checkpoint path (including active Microphone), writer-only rotation, catalogue identity, and the absence of all these capabilities in the inspected Kotlin branch. Two stale reports that incorrectly described active Microphone as bypassing CSV rotation have been corrected. P0-B remains open pending P0-A and implementation work.

**Latest P0-C recovery/metadata audit (2026-12-29):** [P0-C interrupted recovery and metadata lifecycle audit](P0C_INTERRUPTED_RECOVERY_AND_METADATA_LIFECYCLE_AUDIT_2026-12-29.md) identifies the rebuild's Metadata.csv-only discovery gate and stop-only metadata write, both of which hide CSV-only folders after abrupt process death. It also corrects the false claim that Metadata.csv-only folders fail the original suffix predicate, and updates the metadata call graph to include active-Microphone checkpoint rewrite. P0-C remains open.

**Latest P0-D failure/crash fixture audit (2026-12-29):** [P0-D deterministic failure and crash fixture audit](P0D_DETERMINISTIC_FAILURE_AND_CRASH_FIXTURE_AUDIT_2026-12-29.md) maps stream-open/write/close, checkpoint, stop, media cleanup and recovery failure paths to their source evidence. It separates host JVM tests from Android instrumentation, original-APK device fixtures and controlled power-cut tests. The rebuild currently has no recording-specific test suite; all these cases remain unrun. P0-D remains open.

**Important source findings already established:** events arriving while the per-source writer entry is absent are discarded; checkpoint close/reopen has a gap; writer close failures can prevent microphone finalization; the end callback adds the catalogue entry before file finalization; post-stop cleanup is success-only; metadata helpers do not await their write Promise. These are documented source behaviors/risks, not proof that every failure occurs in routine use.

## 5. P1 — capture-source and algorithm validation

### RT-05 — Sensor, Location and lifecycle behavior

- [ ] Sensor-rate fixtures: Max, standard presets, custom periods, mid-recording changes and unavailable sensors.
- [ ] Timestamp fixtures: event timestamp vs elapsed realtime/wall clock, sleep/resume and clock changes.
- [ ] Lifecycle fixtures: foreground/background, screen off, permission denial, process kill, service restart and normal stop.
- [ ] Location default/fallback and manually selected 10-second interval; measure provider callbacks separately from JS-admitted events and CSV rows.
- [ ] Change Location interval while recording and inspect fused/GPS/network re-registration and cadence.
- [ ] Validate Location permission denial and relevant Android-version behavior.

### RT-06 — Network and device-state adapters

- [ ] Network combinations: connected, disconnected, captive portal, VPN, Ethernet, Wi-Fi, cellular, location off and permission denial.
- [ ] Validate Wi-Fi fields and scan outcomes, including throttling/permission failures.
- [ ] Validate Bluetooth advertisements, configured peripherals, GATT lookup, decoder success/failure, disconnect and permission denial.
- [ ] Validate Activity state/confidence payloads and Brightness values against the original app.
- [ ] Confirm Battery polling and device-state cleanup under foreground/background transitions.

### RT-07 — Camera and microphone

- [ ] Validate MediaRecorder and CameraView output on device, including permissions and background execution.
- [ ] Test microphone temp-file move/unlink failure and inspect source/destination bytes and completion diagnostics.
- [ ] Test CSV-close failure while microphone is active; inspect whether MediaRecorder keeps running and whether the temp file grows.
- [ ] Validate local Camera photo/video file destinations and the Skip Writing behavior.

### RT-08 — Sensor Zoo and step filters

- [ ] Step-count fixtures at multiple actual sensor rates and at window/cooldown/minimum-amplitude/prominence boundaries.
- [ ] Deterministic vectors for each custom algorithm: NaN, missing optional magnetometer/gravity, zero vectors, invalid dt and reset paths.
- [ ] Validate GeoJSON parsing/round-trip with small and large routes, valid/invalid coordinates, and real memory/storage failures. Do not copy the source-side 5,000-point app cap.
- [ ] Validate label serialization and mixed numeric/string labels, including delimiter, CR/LF and spreadsheet-formula handling. Do not copy the source-side 32 UTF-16-code-unit label cap.
- [ ] Validate FeatureCollection/Feature/LineString/MultiLineString/Point/GeometryCollection handling, flattened geometry order, invalid coordinate/label arrays and non-JSON errors; do not reproduce a product-level total-point cap.
- [ ] Confirm the importer state-slot bug candidate on the original app only to decide whether the rebuild should correct it: import non-empty GeoJSON with positive asset.size and compare with missing/null size. Do not reproduce an accidental “too large” rejection caused by the closure-slot collision.
- [ ] Route editor Undo, reorder, drag, point-delete, Clear, save/discard, study-mode and bundled sample replacement flows.
- [ ] Linear-reference outputs for numeric interpolation, mixed/named categorical labels, nearest-segment marker, distance/offset, route loops, route ends, off-route GPS and stale/backwards timestamps.

### RT-09 — Local Rule Engine

- [ ] Test On Change and Every Time transition behavior, including false→true→true→false→true sequences.
- [ ] Test multi-source conditions with cached events under and over the 30-second freshness limit.
- [ ] Verify periodic 60-second evaluation when no new sensor events arrive.
- [ ] Verify every action in sequence: sampling, tag, annotation, notification, tone, pause, resume and end.
- [ ] Validate notification and tone dispatch under Android notification/audio permissions and background/foreground transitions. Do not reproduce Default/Unrestricted product rate ceilings.
- [ ] Check rules.csv persistence versus live Console logging when Rules Logging is disabled.
- [ ] Test action collisions with manual stop, checkpoint, microphone operation and screen/lifecycle transitions.
- [ ] Test timezones/DST, geofence accuracy/provider loss and Bluetooth decoded-field input.
- [ ] Validate process-death behavior. Study guards and plan limits are app/business restrictions and are excluded; MQTT-specific triggers are excluded from local parity.

**Primary reports:** [Route Editor and linear referencing](ROUTE_EDITOR_AND_LINEAR_REFERENCING_1.72.md), [Rule Engine runtime and UI contract](RULE_ENGINE_RUNTIME_AND_UI_1.72.md), [Map Selector and geofence evaluation](GEOFENCE_MAP_SELECTOR_AND_RULE_EVALUATION_1.72.md).

## 6. P1 — export output validation

Static routes, schemas and option semantics have been researched. Remaining work is output compatibility, not another broad export code survey.

- [ ] **Combined CSV:** exact bin edges, missing intervals, ties, multiple source rates, upsampling, annotations, mixed types, malformed/missing values, source enumeration order and exact output bytes.
- [ ] **ZIP/raw archive runtime fixtures:** static path identity is closed by [ZIP_TEMP_PATH_RAW_HBC_CLOSURE_PROOF_1.72.md](ZIP_TEMP_PATH_RAW_HBC_CLOSURE_PROOF_1.72.md): final target + `.tmp`, ZIP writer uses that temp path, finalizer moves it to the final target, and the ZIP branch yields `.zip.tmp` under Android `DocumentDir`. Test actual path observation, existing-final-file collision, failed ZIP/move cleanup and retry, entry ordering, timestamps, hidden files, symlinks, empty directories, and final naming. Do not conflate the separate `.dir.tmp` working directory or `prepareZip` helper.
- [ ] **Parquet-in-ZIP (1.72):** schema inference, text whitelist, empty/header-only/zero-byte input, mixed types, CSV fallback, Zstandard output and independent-reader compatibility.
- [ ] **SQLite:** SQL literal/identifier escaping, async statement completion ordering, empty files, mixed columns and independent database opening.
- [ ] **JSON:** empty/one-row/malformed CSV, special-field conversion and exact serialized output.
- [ ] **XLSX:** worksheet order/naming and result/metadata ordering for large exports. Do not reproduce the source app's 10,000-row cap.
- [ ] **KML:** malformed/missing Location.csv, invalid coordinates, encoding and XML escaping behavior.
- [ ] For every format, include empty recordings, header-only files, quoted delimiters, nulls, mixed types, large files and media sidecars where relevant.

**Primary index:** [export format matrix](EXPORT_FORMAT_MATRIX_1.71_1.72.md). Focused reports are linked from that matrix.

## 7. P1 — Records, naming and UI parity

### Functional behavior still to finish

- [x] Map the major Recordings screen route/actions: Details, bulk Delete/Tags/Export, empty states, sort modes, filter and cache-clear action (see [the 1.72 UI inventory](ORIGINAL_UI_NAVIGATION_AND_SCREEN_INVENTORY_1.72.md)). Full dialog/state and screenshot verification remain open.
- [x] Resolve the `segmentTitle` consumer and separate segment label from persisted main recording title; retain the Smart Name/date fallback distinction in the rebuild contract.
- [ ] Test Smart Name/cache fallback behavior for cache hit/miss, no network, geocoder error and invalid location.
- [ ] Test locale/timezone/DST-sensitive filename tokens.
- [ ] Test very long user tags in TagsScreen and Rule Engine tag actions; static HBC predicts the shared MAX_TAG_LENGTH getter yields the i18n module object and the greater-than check is ineffective. Exercise long Unicode strings, commas, quotes and CR/LF; capture persisted bytes/round-trip. Do not invent a numeric length cap. The Route Editor's 32-code-unit value is also an original UI cap, not a rebuild requirement.
- [ ] Record each known original-app defect and make an explicit **preserve vs correct** decision.
- [x] Trace the local custom Bluetooth decoder loader and execution registry; distinguish it from remote Skills/MCP. The static source lifecycle is documented in [CUSTOM_BLUETOOTH_DECODER_LOADING_1.72.md](CUSTOM_BLUETOOTH_DECODER_LOADING_1.72.md). Runtime decoder/GATT tests and the rebuild's safe-execution design remain open.

Already documented within Records/filters/naming: sort choices/comparators (including the suspicious reversed duration comparator), tag-filter AND semantics, stale-selection pruning, bulk-selection path mapping, tag-editor normalization, rename/title and delete path mapping, duration display, all 18 filename presets, makePath argument contract and Smart Name/cache internals. Do not redo those without a specific gap.

### Screen-by-screen parity matrix

**Status: STATIC PARTIAL — major route/component surfaces, nested local controls and the principal clean-install getter defaults are inventoried; visual geometry and exhaustive dialog states are not.** See [ORIGINAL_UI_NAVIGATION_AND_SCREEN_INVENTORY_1.72.md](ORIGINAL_UI_NAVIGATION_AND_SCREEN_INVENTORY_1.72.md) and [SETTINGS_GETTER_DEFAULTS_AND_CLEAN_INSTALL_EFFECTIVE_STATE_1.72.md](SETTINGS_GETTER_DEFAULTS_AND_CLEAN_INSTALL_EFFECTIVE_STATE_1.72.md).

For each screen/dialog, capture:
- Entry point, navigation destination and back behavior.
- Visible controls, labels, defaults and ordering.
- Tap, long-press, swipe and disabled-state behavior.
- Dialog validation, cancellation, confirmation and error states.
- Persisted setting changes and immediate side effects.
- Dynamic states: missing hardware, denied permissions, empty data and active recording.
- Screenshots/geometry separately from behavioral contracts.

Minimum screen groups:
- [x] Static Sensor selection/per-sensor settings and nested local settings-control inventory; actual sensor availability, visual geometry and every validation state remain open.
- [x] Static Tags route contract: single/bulk route args, global tag vocabulary, bulk tri-state, reserved tags, add validation, duplicate suppression and last-occurrence confirmation (see the Tags report). Runtime tap-through and store failure states remain open.
- [x] Static Map Selector and geofence contract: circle/polygon selection, radius/vertex editing, geocoding/permission flow, save-on-navigation behavior, Location cache freshness, Haversine and ray-cast evaluator (see the geofence report). Runtime map, GPS and boundary tests remain open.
- [x] Static Route Editor and linear-referencing contract: route point/label editing, polyline codec, GeoJSON formats/validation, sample routes, shared setter guards and Location projection output. The apparent importer size-check state-slot collision, all editor interactions and GPS projection still need original-app validation (see the Route Editor report).
- [x] Static Logger and active recording component inventory, including start/end, checkpoint labels, annotation event path, settings shortcut and tap-to-wake overlay; active-state screenshots and physical interaction tests remain open.
- [x] Static Records list, filter/sort, Details, bulk actions, rename and delete route/action inventory; complete dialogs and visual states remain open.
- [x] Static ExportScreen shell and preference-to-worker contract consolidated in [EXPORT_PREFERENCES_AND_HANDOFF_1.72.md](EXPORT_PREFERENCES_AND_HANDOFF_1.72.md): saved format/name defaults and setters, seven format IDs, 18 naming sequences, non-blocking `AGGREGATION_OPTION` policy, Combined CSV and Parquet defaults/options/worker mappings, and distinct root-versus-child `beforeRemove` behavior. [x] Per-format serializer routing is covered by the export format matrix. [ ] Runtime/UI work remains for child-route return actions, rendered selection states, non-paywall validation/permission prompts, destination-picker behavior, error/failure dialogs and output fixtures. No product/paywall gates or format/name rejection may be implemented.
- [x] Sensor Zoo/local processing behavior and configuration flow are statically documented; visual/interaction capture remains open.

Use CardNest only as an architecture/code-organization reference. Do not copy its UI.

### ST-07 — App-imposed entitlement and quota restrictions

**Status: SOURCE BEHAVIOR DOCUMENTED / IMPLEMENTATION EXPLICITLY OUT OF SCOPE.**

The original 1.72 findings are preserved in [LOCAL_FEATURE_ENTITLEMENT_DECISION_1.72.md](LOCAL_FEATURE_ENTITLEMENT_DECISION_1.72.md), [LOCAL_FEATURE_ENTITLEMENT_GATE_AUDIT_1.72.md](LOCAL_FEATURE_ENTITLEMENT_GATE_AUDIT_1.72.md) and [SUBSCRIPTION_ENTITLEMENT_TRACE_1.72.md](SUBSCRIPTION_ENTITLEMENT_TRACE_1.72.md). They are reference evidence only.

**Do not implement any of the following original-app product restrictions:**
- RevenueCat, subscription state, Pro/Ultimate tiers, purchase/restore, paywalls or premium-only control availability.
- Recording-count caps or other app-imposed recording quotas.
- Bluetooth sensor-count caps or “all Bluetooth sensors” premium gates.
- Annotation-preset or Rule Engine rule-count quotas.
- Premium-only export formats, custom filename restrictions or gated local settings.
- Study/account plan restrictions and other business packaging.

All supported local capture, processing, settings and export functions are to be available without synthetic entitlement checks. Genuine OS permissions, hardware/API capability, shell/process lifecycle and filesystem constraints remain mandatory.

**Closure rule:** Do not spend further static-analysis time resolving subscription normalization, setter census, RevenueCat refresh ordering, purchase/restore transitions, entitlement expiration or paid-tier fixtures unless account-backed Study/billing functionality is deliberately brought back into scope.

**Scope note:** this supersedes earlier wording suggesting that a specific local quota or UI paywall might be reproduced for exact UI parity. Those source findings are not implementation requirements.

---

### ST-08 — Complete control-level local settings semantics (1.72 only)

**Status: STATIC PARTIAL / ACTIVE, NOW NARROWED TO NAMED GAPS.** Continue from the 1.72 route inventory and getter-default report. The [2026-12-29 static coverage gap audit](STATIC_COVERAGE_GAP_AUDIT_2026-12-29.md) identifies the remaining control-to-effect questions: clipboard config restore, GATT Device Info modes, uncalibrated source selection, Standardise scope, Location Prewarm/LocationNavigation and Annotation Presets reorder/delete. Do not repeat broad keyword searches or reopen already-closed order/flash/boot/ZIP/Interval Tone paths. Work only on local capture, processing, persistence, timekeeping and export semantics. Do not map or reproduce app-imposed subscription/premium gates, quotas, preset-only choices, fixed input bounds or format/naming rejection rules.

**Target outcome:** one source-backed contract per in-scope control, with exact input values/conversion, state setter, persistence behavior, immediate side effect, and any relevant effect while recording is active.

**Already established in this pass**
1. **Aggregation and Parquet drafts — ENTRY ROUTE STATICALLY CLOSED / RETURN ACTION RUNTIME-OPEN:** both settings screens' `beforeRemove` handlers skip persistence on `RESET`; non-`RESET` removal schedules persistence after 1 ms. ExportScreen constructs the shared `AggregationOptions` component with `screen: "Aggregation Settings"` for Combined CSV and `screen: "Parquet Settings"` for Parquet in Zip File. Its press handler calls `navigation.navigate(screen)`, so the entry route and route names are statically closed. The child component contains no return/back dispatch; header back, Android system back and interactive gesture are handled by the navigation runtime/platform path. The exact action delivered to `beforeRemove` therefore remains runtime-open; do not infer POP/GO_BACK/REMOVE/RESET. See [Export advanced-settings route/caller audit](EXPORT_ADVANCED_SETTINGS_ROUTE_CALLERS_1.72.md), [Export preferences and handoff](EXPORT_PREFERENCES_AND_HANDOFF_1.72.md) and [UI inventory](ORIGINAL_UI_NAVIGATION_AND_SCREEN_INVENTORY_1.72.md).
2. **Sampling input:** custom frequency is converted to period using `1000 / Hz`; period is stored directly in milliseconds. Do not copy source-specific app min/max intervals; preserve finite-positive input and use actual sensor/Location API capabilities.
3. **Audio interval:** original input handler parses integer seconds and enforces 1–86,400. Do not copy the 24-hour app ceiling; retain only representability/validity and real timer/process constraints.
4. **Keep Awake/Proximity Lock:** the native bridge implements Android's `PROXIMITY_SCREEN_OFF_WAKE_LOCK` only when `isWakeLockLevelSupported(0x20)` returns true. The background module separately holds `PARTIAL_WAKE_LOCK` (level 1) while background sensor acquisition is active. These are distinct from display brightness/screen-on behavior.
5. **Foreground capture:** BackgroundService uses an ongoing notification. It requests location+microphone FGS type when RECORD_AUDIO permission is granted, otherwise location-only; SecurityException on microphone promotion falls back to location-only. Background startup falls back to the in-process acquisition path when the location-permission check or service-start path fails. Use current Android platform requirements in the rewrite, not copied numeric SDK policy.
6. **Native acquisition lifecycle:** `onHostPause/onHostResume` pause/restart acquisition when no background service is active. Background service uses `START_NOT_STICKY`; task removal explicitly kills the original app process, which is not an OS requirement. Decide interrupted-recording behavior independently.
7. **Boot preference / Settings closure statically recovered; physical behavior runtime-open:** 1.72 Settings persists `recordOnBoot`; the Start Recording on Boot row's setter callback is now linked by raw-HBC closure proof to the `setupRecordOnBoot` helper stored in the same captured parent environment at slot 53. The helper writes UTF-8 `sensorlogger://boot` and clears the marker through its unlink path when disabled. The decoded manifest declares `RECEIVE_BOOT_COMPLETED` and enabled/exported `com.reactlibrary.SenBootReceiver` for `BOOT_COMPLETED`. Receiver DEX checks `filesDir/boot`, reads the URI and launches an `ACTION_VIEW` activity. `Ll37.d()` maps RNBlobUtil `DocumentDir` to `Context.getFilesDir().getAbsolutePath()`, confirming writer/receiver path identity. The JS `handleUrl` maps `sensorlogger://boot` to `setAutoStart("toggle")`, then navigates to Logger; sibling links send `start` and `stop`. LoggerScreen consumes and clears that action; with recording state initially false, `toggle` routes to `runRecordingStart`, while an already active recording routes to `toggleRecordingEnd`. The closure proof and HBC function/offset chain are in [RECORD_ON_BOOT_CLOSURE_CHAIN_1.72.md](RECORD_ON_BOOT_CLOSURE_CHAIN_1.72.md); the receiver/deep-link flow is in [LOCAL_ANDROID_BOOT_START_TRACE_1.72.md](LOCAL_ANDROID_BOOT_START_TRACE_1.72.md). Physical boot broadcast, Activity launch, permission handling and actual recording remain runtime tests. The original Study/subscription gate is out of rebuild scope.
8. **Keep Awake / Proximity Lock caller wiring — STATICALLY COMPLETE:** the 1.72 module environment stores `keepAwakeOn` (#21608) at slot 144 and `keepAwakeOff` (#21609) at slot 145; slot 131 is `disconnectMqtt`, and slot 143 is shared Keep Awake mode state. Start: raw-HBC generator #35908 reads `getKeepAwake()` and `getProximityLock()`, loads slot 144 and calls it (assembly lines 1,505,987–1,505,992). Stop: inner generator #39638 in the `toggleRecordingEnd` chain (#35911 → #38117 → #39139 → #39638) loads slot 145 at assembly line 1,672,047, loads the current Keep Awake mode at 1,672,048 and calls the captured helper at 1,672,049; the enclosing environment stores #21609 into slot 145 at 256,359. The previous **dead/unwired** conclusion is withdrawn. Remaining work is runtime validation of wake-lock support/acquire/release, dim/black rendering, brightness restoration and lifecycle cleanup.
9. **Live Activity — ANDROID SHIM STATICALLY CLOSED:** Settings persists `state.liveActivity` and renders a toggle, but Android module #3019 exports `startRecordingActivity`, `endRecordingActivity`, `setRecordingActivityPaused` and `endStaleRecordingActivities` as four raw-HBC two-instruction no-ops (`LoadConstUndefined; Ret`, functions #21694–#21697). The call-site census covers start, end, pause-state and stale-activity cleanup; none reaches an Android notification/lock-screen service through this API. The setting getter/setter is state/UI plumbing only. Do not build a fake Android Dynamic Island/Live Activity or present the stored toggle as functional. Keep the actual sensor BackgroundService notification/foreground-service path separate. See [Android Live Activity capability audit](LIVE_ACTIVITY_ANDROID_1.72.md).
10. **Active sensor sampling-period routes — STATICALLY DISTINGUISHED / MID-RECORD EFFECT RUNTIME-OPEN:** `evaluateRules` iterates a matched rule's `then` actions and invokes nested handler #36020; the `{type:'sensor', sensor, sampling}` action maps the inertial group, Barometer or Location into `adjustFrequency` descriptors. Its separate Microphone action handles pause/resume. The ordinary Settings `SamplingFrequencyView` calls `setSensorSpeed` to persist the selected period; it has no direct recovered edge to the active Rule Engine/dispatcher path. Logger row `samplingFrequency` is display-only, and the next recording reads the stored value into its source descriptors. Therefore the Settings→stored-preference→next-start path and the separate Rule Engine→live-dispatch path are statically distinguished; whether a Settings edit while recording affects the current session is a runtime question, not an unresolved static link. The other dynamic callbacks #30563/#38170 are inside SandboxScreen peer/session reconciliation, not normal LoggerScreen local acquisition; defer their provider internals with remote Sandbox integrations. See [SENSOR_SETTINGS_TO_LIVE_DISPATCH_SEPARATION_1.72.md](SENSOR_SETTINGS_TO_LIVE_DISPATCH_SEPARATION_1.72.md), [LIVE_SENSOR_CONFIGURATION_REBINDING_1.72.md](LIVE_SENSOR_CONFIGURATION_REBINDING_1.72.md), and [RULE_ENGINE_RUNTIME_AND_UI_1.72.md](RULE_ENGINE_RUNTIME_AND_UI_1.72.md).
11. **Active sensor enable/disable — STATIC CALLER CENSUS COMPLETE / RUNTIME OPEN:** LoggerScreen ordinary sensor rows call `setSensorEnabled`, but the recovered handler has no `adjustFrequency`, native start or stop call. The native module exposes no enabled-set update method, and `Llz7.e(List)` does not unregister omitted descriptors. This does not prove what the running app visibly does; test enabling an inactive source and disabling an active one during recording. Do not copy Bluetooth entitlement/count gates. See [LIVE_SENSOR_CONFIGURATION_REBINDING_1.72.md](LIVE_SENSOR_CONFIGURATION_REBINDING_1.72.md).
12. **Checkpoint timer rebinding — STATIC CALL PATH CLOSED:** `runRecordingStart` snapshots enabled/hours/mode. Relative mode uses a repeating timer; Time-of-Day uses a local-clock one-shot/re-arm closure. Settings setters only patch state and do not call timer APIs. Both scheduler branches register stop cleanup (Time-of-Day also sets a cancellation flag). Active edits are not shown to reschedule the current scheduler. See [CHECKPOINT_AND_INTERVAL_TONE_ACTIVE_REBINDING_1.72.md](CHECKPOINT_AND_INTERVAL_TONE_ACTIVE_REBINDING_1.72.md).
13. **Interval Tone rebinding — SAME TIMER HOLDER STATICALLY CLOSED; SUCCESS-STOP CLEAR PROVEN / FAILURE AND DEVICE RUNTIME OPEN:** `runRecordingStart` snapshots seconds and tone type in the interval callback; Settings setters patch state only. Raw HBC #35908 resolves the LoggerScreen component environment with `GetParentEnvironment` depth 1, retains it in start-frame slot 20, reads/clears any prior token from component slot 77 and stores the replacement `setIntervalBg` token into that same component slot 77. Stop chain #21618 → #30372 → #35911 → #38117 → #39139 → #39638 resolves the same component environment: #35911 obtains it as the parent of its generator environment; #39638 follows `GetParentEnvironment` depth 1 and `GetEnvironment` parent depth 1 to return to that component environment, then clears and nulls slot 77. This closes the exact token-holder identity; the earlier same-token PARTIAL status is withdrawn. Important failure boundary: this clear occurs after awaited `stopRecording()` succeeds, so a stop rejection skips this later end-callback cleanup. Physical cue timing, successful-stop cancellation latency and rejection behavior remain runtime-open. See [the raw-HBC cleanup audit](INTERVAL_TONE_STOP_CLEANUP_RAW_HBC_AUDIT_1.72.md), [the checkpoint/Interval Tone report](CHECKPOINT_AND_INTERVAL_TONE_ACTIVE_REBINDING_1.72.md), and the [Hermes opcode reference](https://p1sec.github.io/hermes-dec/opcodes_table.html).
14. **Microphone active reconfiguration — STATIC START/STOP PATH CLOSED:** recording-start inventory filters enabled sources and captures Microphone quality in its descriptor. Expo Audio.Recording uses that descriptor at recorder creation; generic `setSensorSpeed` and `setSensorEnabled` setters do not mutate a running recorder. Checkpoint restarts reuse the captured descriptor. The next recording reads updated state. See [MICROPHONE_AND_BLUETOOTH_ACTIVE_RECONFIGURATION_1.72.md](MICROPHONE_AND_BLUETOOTH_ACTIVE_RECONFIGURATION_1.72.md).
15. **Bluetooth acquisition and scan timeout — STATIC CLOSED / DEVICE RUNTIME OPEN:** BLE sources are built/filtered at recording start, decoder-supported peripherals are connected from scan callbacks, and `stopScan`/`disconnectAll` are registered for cleanup. The discovery-list helper reads RSSI threshold, parses `getBluetoothScanningDuration`, then reads decode enablement; `getBluetoothSensors` receives RSSI threshold + decode enablement, not duration. Raw HBC callers #35949/#35951 load the saved value into public `startScan` argument `a3` (fourth explicit argument; the lowered call's leading undefined value is the receiver, not an explicit parameter). The generator's environment-copy chain proves `a3` → nested slot 3 → `bleScan(a0)` → native `scan` argument 2. The separate recording call supplies literal `0` in the same `a3` position and keeps its later `FUSION_CATEGORIES` object separate. Exact 1.72 Smali now closes the native contract: `BleManager.scan(ReadableArray, double, boolean, ReadableMap, Callback)` truncates the double to an integer; positive values start a timeout thread that sleeps for that integer × 1,000 ms and then requests a guarded UI-thread stop. Zero/negative values do not schedule automatic stop; recording teardown calls `stopScan`. The timer is protected by a scan-generation token so an old timeout does not stop a newer scan. Physical scan duration, adapter/OEM behavior and observed stop-event timing remain device fixtures. See [BLE_SCAN_DURATION_AND_RECORDING_ARGUMENTS_1.72.md](BLE_SCAN_DURATION_AND_RECORDING_ARGUMENTS_1.72.md), [BLE_SCAN_DURATION_RAW_HBC_ALIAS_AUDIT_1.72.md](BLE_SCAN_DURATION_RAW_HBC_ALIAS_AUDIT_1.72.md), [BLE_NATIVE_SCAN_TIMEOUT_1.72.md](BLE_NATIVE_SCAN_TIMEOUT_1.72.md), [MICROPHONE_AND_BLUETOOTH_ACTIVE_RECONFIGURATION_1.72.md](MICROPHONE_AND_BLUETOOTH_ACTIVE_RECONFIGURATION_1.72.md), and [BLUETOOTH_RECORDING_PIPELINE_1.72.md](BLUETOOTH_RECORDING_PIPELINE_1.72.md).
16. **Camera settings → native CameraView — STATIC CALLER/OPTION MAPPING CLOSED; HARDWARE/SESSION RUNTIME-OPEN:** LoggerScreen/CameraIcon delivers non-Flash device/format/photo/video/audio/FPS/JPEG/depth/exposure props to CameraViewManager. Images mode maps Flash `Off`/`On`/`Auto` to `off`/`on`/`auto` in `{flash, quality}` and passes it to `camera.current.takePhoto()`, which forwards the options map to native `CameraModule.takePhoto`. Video mode explicitly passes `flash: 'on'` only for `On`; Vision Camera holds `isRecordingWithFlash` and forces native `torch: 'on'` until completion/error. Snapshot calls `takeSnapshot({quality})` without a Flash field. Video Off/Auto are not explicitly supplied. Caller/API mappings are static; actual photo flash, torch, session acceptance and uninterrupted changes remain runtime-open. See [CAMERA_ACTIVE_CONFIG_REBINDING_1.72.md](CAMERA_ACTIVE_CONFIG_REBINDING_1.72.md).


17. **Settings clipboard config export/restore — STATIC PARTIAL:** Copy uses `getExportable(settings, false)` and writes `sensorlogger://config/<payload>` to the clipboard; restore reads clipboard text and calls `restoreFromExported`, with a notification/config prompt. Trace the payload schema, encoding, parser, merge/replace semantics, exact state keys and error rollback before deciding the local-only import/export contract. HBC pseudo-source **1183318–3578**, with a separate Study caller at **1169972–9985**. See [static coverage gap audit](STATIC_COVERAGE_GAP_AUDIT_2026-12-29.md).
18. **Bluetooth GATT Device Info Off/Scan/Always — STATIC PARTIAL:** Settings callback/store setter and clean-install default are known; recording startup reads `getGattMode`, but its consumer is not joined to the GATT device-info path. Trace mode-specific lookup/connect/read behavior, `hasDeviceInfo` and manufacturer/model metadata, and cleanup. Do not reopen the independently closed discovery scan-duration path. HBC pseudo-source **1184072–4125**, startup **1441374–1382**.
19. **Additional Data / uncalibrated selection — STATIC PARTIAL:** join CalibratedOnly/Both/UncalibratedOnly to the final per-source descriptor inventory and native payload selection. Current evidence covers the Settings map/setter and warning (**1185051–5190**), the recording-start config/metadata handoff (**1443232–3379**), Sensor Zoo requirement helpers and native source types, but not the complete selection rule. Also resolve the closure identities for GameOrientation/GeomagneticOrientation checks at **1442465–2526**. Additional Location descriptors are already statically visible at **1441645–1669**; document closed rather than reopening.
20. **Standardise Units & Frames — STATIC PARTIAL:** Settings setter and recording-start snapshot are known; the JS `standardiseData` helper is identity (**1438987–8995**), while Sensor Zoo filters declare it as a requirement. Trace any provider/native/external-source conversion that consumes the flag. Do not invent conversions or treat the handset path as converted without evidence.
21. **Location Prewarm / LocationNavigation — STATIC PARTIAL:** finish permission-result/error/cleanup and focus/re-enable behavior for the `watchPositionAsync` prewarm subscription (callback **1184277–4304**, effect around **1447265–7564**). Separately resolve all reads/writes and consumer of the `locationNavigation` key; current evidence shows default false and a recording-start read at **1441677–1680**, but no recovered visible Settings row or classified effect.
22. **Annotation Presets reorder/delete — focused closure:** map the OrderAnnotations drag/delete handlers (**1176207–6427**) to the exact `setAnnotationPresets` state write and cancellation/confirmation branches. Add-preset setter path is already documented. Do not copy app-imposed name-length/count caps or upgrade prompts.

**Next static priority**
1. The Settings `setSensorSpeed` persistence path and Rule Engine Sensor-action → live dispatcher path are statically separated. No broader static setter search is indicated; runtime-test ordinary Settings edits during an active recording and configured Rule Engine Sensor actions independently. #30563/#38170 are SandboxScreen peer/session paths and remain deferred with remote integrations.
2. BLE saved-setting → public `startScan(a3)` → nested helper → native `scan` argument 2 is now statically closed; the native Smali also proves positive-second auto-stop and zero/no-auto-stop semantics. Do not reopen the alias. Remaining work is physical-device validation of observed scan timing, adapter transitions and timeout-generation races; use [BLE_SCAN_DURATION_AND_RECORDING_ARGUMENTS_1.72.md](BLE_SCAN_DURATION_AND_RECORDING_ARGUMENTS_1.72.md) and [BLE_NATIVE_SCAN_TIMEOUT_1.72.md](BLE_NATIVE_SCAN_TIMEOUT_1.72.md).
3. Camera Flash caller mappings are now static: Images passes explicit Off/On/Auto to `takePhoto`; Video-On reaches native torch; Snapshot passes quality only; Video Off/Auto are omitted. No more broad static Flash search is needed. Runtime-test the observable photo/torch effect and device/session behavior.
4. Determine whether the Settings screen stays reachable during recording and test whether sensor-rate slider edits affect the current session or only persist for the next start.
5. Runtime fixtures: Camera device/format/mode/FPS/depth; Images Flash Off/On/Auto effect; Video-On torch and Video Off/Auto behavior; Snapshot; native sensor, Microphone and BLE enable/disable; discovery/recording scan timing; checkpoint deadlines; Interval Tone after stop.
6. Record on Boot: the Settings callback → `setupRecordOnBoot` binding is now **STATIC CLOSED** by the raw HBC parent-environment chain; see [RECORD_ON_BOOT_CLOSURE_CHAIN_1.72.md](RECORD_ON_BOOT_CLOSURE_CHAIN_1.72.md). Do not reopen this alias question. Physical-device boot broadcast, Activity launch, permission handling and recording validation remain runtime work.
7. **Export preference/worker and ZIP temp/final static path CLOSED:** see [EXPORT_PREFERENCES_AND_HANDOFF_1.72.md](EXPORT_PREFERENCES_AND_HANDOFF_1.72.md) and [ZIP_TEMP_PATH_RAW_HBC_CLOSURE_PROOF_1.72.md](ZIP_TEMP_PATH_RAW_HBC_CLOSURE_PROOF_1.72.md). Do not repeat broad static export-preference or ZIP closure searches. Remaining export work is runtime/UI validation of child-route return actions, destination-picker/failure states, actual ZIP collision/failure behavior, output bytes and Parquet independent-reader/fallback validation. The separate `.dir.tmp` shared working directory and #39851 `prepareZip` helper remain distinct from the per-record `.zip.tmp` path.
8. **Data-integrity vs product-limit policy CLOSED:** see [DATA_INTEGRITY_VS_PRODUCT_LIMITS_1.72.md](DATA_INTEGRITY_VS_PRODUCT_LIMITS_1.72.md). Corrected stale route, tag, Rule Engine, writer-buffer and XLSX implementation advice; no arbitrary point/label/tag/rule/row/buffer ceilings are rebuild requirements. Retain structural validation, real API/filesystem constraints and resource-aware backpressure.
9. Follow the named control-to-effect gaps in [STATIC_COVERAGE_GAP_AUDIT_2026-12-29.md](STATIC_COVERAGE_GAP_AUDIT_2026-12-29.md). Do not use a generic “search remaining ambiguous closure flow” task as a substitute for a concrete missing path. Pseudo-source line labels are navigation locators, not byte offsets.

**Evidence reports**
- [ACTIVE_RECORDING_SETTINGS_EFFECT_MATRIX_1.72.md](ACTIVE_RECORDING_SETTINGS_EFFECT_MATRIX_1.72.md) — classifies per-sample/live, start-time and unresolved active-setting effects.
- [STATIC_COVERAGE_GAP_AUDIT_2026-12-29.md](STATIC_COVERAGE_GAP_AUDIT_2026-12-29.md) — whole-branch report inventory and the remaining statically unclosed local Settings/control-to-effect paths.
- [LIVE_ACTIVITY_ANDROID_1.72.md](LIVE_ACTIVITY_ANDROID_1.72.md) — raw-HBC proof that all four Android Live Activity shim exports are no-ops; separates the inert persisted toggle from the real sensor foreground-service notification.
- [EXPORT_ADVANCED_SETTINGS_ROUTE_CALLERS_1.72.md](EXPORT_ADVANCED_SETTINGS_ROUTE_CALLERS_1.72.md) — proves the shared AggregationOptions entry calls `navigation.navigate(screen)` with the exact Combined CSV and Parquet child-route names; keeps the navigator-generated return action separate.
- [BEFORE_REMOVE_LISTENER_CENSUS_1.72.md](BEFORE_REMOVE_LISTENER_CENSUS_1.72.md) — 18 source clusters and eight app-level `beforeRemove` handlers; distinguishes StudyMetadataView parent-state propagation, InfoEditor dirty-draft confirmation, and the Study-only `StudyMetadata.json` writer from ordinary recording `Metadata.csv`. The actual navigator action for header/system/gesture back remains runtime-open.
- [DATA_INTEGRITY_VS_PRODUCT_LIMITS_1.72.md](DATA_INTEGRITY_VS_PRODUCT_LIMITS_1.72.md) — separates structural/schema and platform/resource validation from app-imposed count, length, preset, range and truncation limits.
- [LIVE_SENSOR_CONFIGURATION_REBINDING_1.72.md](LIVE_SENSOR_CONFIGURATION_REBINDING_1.72.md) — proves the in-recording sample-rate re-registration path and documents the still-unproven enable/disable listener-set effect.
- [CHECKPOINT_AND_INTERVAL_TONE_ACTIVE_REBINDING_1.72.md](CHECKPOINT_AND_INTERVAL_TONE_ACTIVE_REBINDING_1.72.md) — closes the setter-to-timer static path; records checkpoint cleanup and the Interval Tone same-holder token proof, including the stop-rejection boundary.
- [INTERVAL_TONE_STOP_CLEANUP_RAW_HBC_AUDIT_1.72.md](INTERVAL_TONE_STOP_CLEANUP_RAW_HBC_AUDIT_1.72.md) and [trace_interval_tone_cleanup_1_72.py](trace_interval_tone_cleanup_1_72.py) — Actions-generated raw-HBC inventory, lifecycle function bodies and closure creator chain for Interval Tone timer creation/replacement and stop-time clearing.
- [MICROPHONE_AND_BLUETOOTH_ACTIVE_RECONFIGURATION_1.72.md](MICROPHONE_AND_BLUETOOTH_ACTIVE_RECONFIGURATION_1.72.md) — closes Microphone recorder creation/quality and BLE recording inventory/teardown paths; distinguishes discovery public `startScan(a3)` saved-duration argument from the recording call's literal `a3=0` (fourth explicit argument; the lowered HBC receiver is not counted).
- [BLE_SCAN_DURATION_AND_RECORDING_ARGUMENTS_1.72.md](BLE_SCAN_DURATION_AND_RECORDING_ARGUMENTS_1.72.md) — exact Settings/getBluetoothSensors and discovery/recording `startScan` mapping; the saved preference is public argument `a3` and is traced through the nested HBC closure to native scan argument 2.
- [CAMERA_ACTIVE_CONFIG_REBINDING_1.72.md](CAMERA_ACTIVE_CONFIG_REBINDING_1.72.md) — closes camera Settings→CameraIcon→native CameraView prop delivery and Images/Video/Snapshot Flash caller mappings; actual hardware effects and device/session behavior remain runtime-open.
- [SENSOR_SETTINGS_TO_LIVE_DISPATCH_SEPARATION_1.72.md](SENSOR_SETTINGS_TO_LIVE_DISPATCH_SEPARATION_1.72.md) — separates Settings `setSensorSpeed` from active event-driven `adjustFrequency` callers and distinguishes BLE discovery scan duration from recording scan arguments.
- [ORIGINAL_UI_NAVIGATION_AND_SCREEN_INVENTORY_1.72.md](ORIGINAL_UI_NAVIGATION_AND_SCREEN_INVENTORY_1.72.md)
- [SETTINGS_GETTER_DEFAULTS_AND_CLEAN_INSTALL_EFFECTIVE_STATE_1.72.md](SETTINGS_GETTER_DEFAULTS_AND_CLEAN_INSTALL_EFFECTIVE_STATE_1.72.md)
- [LOCAL_SETTINGS_CONTROL_TRACE_1.72.md](LOCAL_SETTINGS_CONTROL_TRACE_1.72.md)
- [LOCAL_SETTINGS_SIDE_EFFECT_TRACE_1.72.md](LOCAL_SETTINGS_SIDE_EFFECT_TRACE_1.72.md)
- [LOCAL_ANDROID_BACKGROUND_LIFECYCLE_AND_WAKELOCK_1.72.md](LOCAL_ANDROID_BACKGROUND_LIFECYCLE_AND_WAKELOCK_1.72.md)
- [LOCAL_ANDROID_BOOT_START_TRACE_1.72.md](LOCAL_ANDROID_BOOT_START_TRACE_1.72.md) and [trace_boot_start_1_72.py](trace_boot_start_1_72.py) — 1.72 manifest, full-DEX boot scan, receiver, marker and deep-link evidence.
- [trace_boot_start_1_72.py](trace_boot_start_1_72.py) — source/manifest/component/full-DEX boot-path audit generator.
- [NTP_TIME_SYNCHRONIZATION_AND_TIMESTAMP_CORRECTION_1.72.md](NTP_TIME_SYNCHRONIZATION_AND_TIMESTAMP_CORRECTION_1.72.md)
- [LOCATION_FREQUENCY_ADJUSTMENT_AND_MAX_DEFAULT_1.72.md](LOCATION_FREQUENCY_ADJUSTMENT_AND_MAX_DEFAULT_1.72.md)
- [MEDIA_FILE_PERSISTENCE_1.72.md](MEDIA_FILE_PERSISTENCE_1.72.md)
- [EXPORT_FORMAT_MATRIX_1.71_1.72.md](EXPORT_FORMAT_MATRIX_1.71_1.72.md) and focused format reports.

**Runtime-open items:** physical wake-lock support/acquire/release; actual FGS permission/type behavior on supported OS versions; active-recording setting effects; save behavior for back/pop/reset actions; process death and task-removal recording recovery; boot-broadcast delivery, Activity launch and recording-toggle behavior. No physical-device test is claimed complete.

---

## 8. P2 — evidence quality and research maintenance

- [ ] Verify source anchors in the focused reports against checked-in trace output/APK evidence.
- [ ] Add exact HBC/Smali offsets where a report currently relies on a broad summary.
- [ ] Label each report's source basis clearly: 1.72 behavior, 1.71 historical baseline, or shared behavior.
- [ ] Correct stale indexes and broken cross-links.
- [ ] Keep HBC decompiler uncertainty visible; pseudo-source is navigational evidence, not original JavaScript.
- [ ] Update [ANALYSIS_STATUS.md](ANALYSIS_STATUS.md) when a major work package changes state.
- [ ] Keep analysis commits separate from Kotlin rebuild implementation commits.

**Not planned:** a complete 1.71/1.72 APK inventory diff (manifest, every native class, bundle, resource and native library). The user has specified 1.72 as the target and does not require broad version comparison. The existing focused export comparison is retained as historical/context evidence.

## 9. P3 — implementation-ready handoff

Do this after the high-risk source questions and required validation are explicit.

- [ ] Consolidate the focused reports into the implementation contract set.
- [ ] Create a source-to-Kotlin responsibility map: pure Kotlin/JVM core, Android platform adapters and UI.
- [ ] Define canonical event, recording, metadata, segment, catalogue, filter and export models.
- [ ] Define timestamp clocks, units and conversion rules at every boundary.
- [ ] Define compatibility policy for CSV, Metadata.csv, sidecars, media and exports.
- [ ] List original bugs to preserve and defects intentionally corrected in the rebuild.
- [ ] Add acceptance criteria and test cases for every in-scope feature.
- [ ] Mark a feature implementation-ready only when its source contract, failure semantics and unresolved risks are explicit.

**Exit criterion:** another developer can implement an in-scope feature without inventing original-app behavior or relying on undocumented assumptions.

## 10. Recommended execution order

1. **RT-01 — Start/admission/stop:** obtain a device trace of the normal LoggerScreen native-start boundary; test first-event admission, duplicate start, immediate stop, final batch, registration failure and stop cleanup.
2. **RT-02 — Checkpoint/segment:** verify both successful branches' directory/catalogue progression; for active Microphone, check separate per-segment MP4 existence/playability and shared CSV/Metadata rotation. Test native move/directory-advance failures, sidecars, schedule boundaries and partial rotation failure.
3. **RT-03 — Recovery/Metadata.csv:** test orphan-directory discovery, metadata bytes, timezone rewrite and metadata-write failure/crash windows.
4. **RT-04 — Writer durability:** inject disk-full/partial-write/close failures and process death; record exact persisted bytes without claiming power-loss durability unless measured.
5. **RT-05–RT-09:** validate sensors, Location, network, media, Sensor Zoo algorithms and local Rule Engine behavior.
6. **Export fixtures:** validate exact output for each supported format.
7. **Records/UI matrix:** complete remaining non-paywall dialogs, destination/failure states and visual inventory; product paywalls and account-tier states are excluded.
8. **P3:** consolidate implementation-ready contracts and acceptance tests.
9. **MCP/remote integrations:** only after the local-only scope is complete.

This order deliberately puts recording integrity ahead of export polish and UI cosmetics.

## 11. Runtime fixture record template

For every original-app fixture, preserve the following in a report or fixture log:

| Field | Required information |
|---|---|
| App | Sensor Logger version and APK SHA-256 |
| Device | Model, Android version/build and relevant manufacturer changes |
| Permissions | Granted/denied state and location/service settings |
| Configuration | Exact sensor rates, checkpoint mode, media options and other relevant settings |
| Procedure | Reproducible step-by-step actions and timing |
| Static expectation | What the 1.72 source evidence predicts |
| Observation | What actually happened on the original app |
| Artifacts | File inventory, sizes, hashes and relevant contents |
| Result | Match, mismatch, inconclusive or not reproducible |
| Follow-up | Spec change, new investigation or rebuild correction |

Never mark a runtime fixture complete from a static trace, a plausible inference or an expected result alone.
