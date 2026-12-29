# Static coverage gap audit — original Sensor Logger 1.72

**Audit date:** 2026-12-29  
**Audited branch:** `inspect-original-apks`  
**Audited HEAD:** `069f8ca97710d9f39dd528b2809175fcba5abd29`  
**Target:** Android Sensor Logger 1.72 only.

## Executive result

The repository has broad static coverage. The branch tree contains **396 files under `analysis/`, including 113 Markdown reports** plus source extracts, generated traces, scripts, Smali and build evidence. The main status/TODO/index and the substantive reports for acquisition, recording, persistence, settings, navigation, processing, BLE, media, export and Android lifecycle were reviewed; large generated HBC/Smali dumps were inspected through targeted source windows rather than read byte-for-byte.

The important result is not “start the APK analysis again.” Most major subsystems already have a source-backed contract. The remaining static work is concentrated in **a small number of control-to-effect joins**, particularly the less central Settings groups. Several apparent gaps are already runtime-only and should not consume more generic static searches.

### Coverage already substantially closed

| Area | Static state | What is already established |
|---|---|---|
| Android native sensor acquisition | Substantially closed | Sensor type/name map, registration and re-registration, source-specific fields, native and JS throttles, timestamps, queue/thread, location providers and stop lifecycle are traced in the native Smali report. |
| Main Logger start path | Static census closed to a runtime boundary | The normal LoggerScreen route and manager callsites were inspected. No recovered main-Logger direct native `startRecording`/manager-`subscribe` edge closes the actual provider-start handoff. More keyword searches are not a substitute for runtime/provider tracing. |
| Recording writer and checkpointing | Successful paths substantially closed | Ordinary and active-audio/Microphone checkpoint progression, metadata rewrite, file moves, segment-directory advancement and the relevant closure relationships have dedicated reports. |
| Metadata, catalogue and recovery | Substantially closed statically | Metadata writer shape, catalogue insertion/update, names/tags, sorting/filtering, orphan discovery, delete behavior and several crash-window boundaries are documented. Exact output bytes and crash durability remain fixtures. |
| Annotations and tags | Substantially closed | Annotation file/event path and automatic orientation-reset event; TagsScreen single/bulk semantics, vocabulary, tri-state normalization, duplicate handling and removal confirmation are traced. |
| Rule Engine and Sensor Zoo | Substantially closed | Local rule condition/action semantics, recording-time evaluation, Sensor Zoo category/filter inventory, parameters, enablers, requirement checks and event-pipeline order are documented. |
| Location and timekeeping | Substantially closed | Location default/frequency path and native provider routing, cloaking, NTP request/offset logic and timestamp correction are traced. |
| BLE source/decoder pipeline | Substantially closed, with one control family open below | Raw, metadata and decoded streams, timestamps, decoder loading, scan argument/timeout and teardown are documented. GATT Device Info mode still needs a control-to-connection trace. |
| Camera and microphone | Substantially closed statically | Camera configuration/prop delivery, photo/video/snapshot flash mapping, media persistence and Microphone recorder creation/checkpoint restart are documented. Physical device/session behavior remains open. |
| Exports | Substantially closed statically | Format matrix, JSON/SQLite/XLSX/KML/Combined CSV/Parquet contracts, filename options, preference handoff, advanced settings entry routes and ZIP temp/final closure are documented. Runtime output and destination behavior remain open. |
| Android lifecycle | Substantially closed statically | Foreground service, wake-lock caller wiring, Record-on-Boot closure/receiver/deep link and Android Live Activity no-op shim are documented. Physical behavior remains open. |
| Product restrictions | Closed for rebuild scope | Subscription, entitlement, fixed quotas, preset-only gates and arbitrary app-level input bounds are reference-only. Do not copy them into the local rebuild. |

## Actual remaining static-analysis gaps

The priority is based on whether a result can still change the local rebuild's architecture or data contract, not on how large the original screen looks.

### S1 — Configuration clipboard export/restore contract

**Status: STATIC SUBSTANTIALLY CLOSED; Zstandard native module selection proven; native implementation details remain open.**

See the focused [Configuration clipboard export/restore report](CONFIG_CLIPBOARD_EXPORT_RESTORE_1.72.md).

Statically established:
- The Settings copy action calls `getExportable(settings, false)` and writes `sensorlogger://config/<payload>` to the clipboard.
- Export is a 60-key allowlist with null omission, special Keep Awake and Parquet compatibility fields, compact JSON serialization, app compression at level 10, and Base64 encoding.
- Decode removes the prefix, Base64-decodes, decompresses, parses JSON and normalizes file format and filename.
- Restore uses a validated merge into the existing state, not wholesale replacement. Missing keys remain unchanged.
- The SensorState object is validated, unavailable sensor IDs are filtered (with a dedicated alert), and invalid Sensor Zoo parameters reject the candidate state.
- Clipboard and confirmed deep-link import both run notification permission preflight and apply the result through a functional Settings state updater.
- The codec selection is now identified: native sensor wrapper #1322 depends on `[295, 1316]`; raw HBC proves #295 supplies React Native APIs/NativeModules, while module #1316's default export is the native TurboModule returned by `TurboModuleRegistry.getEnforcing("BackgroundSensorsZstd")`. This is Zstandard, not the separate Pako bundle module.

**Remaining native-boundary work:** the concrete Android `BackgroundSensorsZstd` TurboModule implementation is not present in the currently committed selected-Smali subset. Extract its class/method bodies to establish argument/result conversion, exact byte framing and native error mapping. Runtime capture/round-trip and durable-persistence tests also remain open.

**Not rebuild requirements:** the original 19-key subscription filter, one-rule/three-preset caps, premium-format restrictions and the remote `http`/`mqtt` merge-only branch. These are product/remote workflows, not local data-integrity requirements.

### S2 — Bluetooth GATT Device Info mode

**Status: setting UI/store path known; operational meaning not joined to the BLE manager path.**

Known:

- Bluetooth settings renders GATT Device Info values **Off / Scan / Always** and calls `setGattMode` (HBC pseudo-source **1184072–4125**).
- The clean-install getter default is `Off`.
- Recording startup reads `getGattMode` (HBC pseudo-source **1441374–1382**).
- The recording inventory separately calls `getBluetoothSensors` with the active-study and decode-enabled inputs (HBC pseudo-source **1441471–1497**); the GATT mode is not one of those two visible arguments.
- BLE metadata includes manufacturer/model and `hasDeviceInfo`; the separate BLE report does not yet link that state to the three GATT mode values.

Required static closure:

1. Find every consumer of the captured GATT mode after recording-start initialization.
2. Trace the Device Info lookup/connect/read path separately from decoder-start GATT connections.
3. Determine what Off, Scan and Always change: discovery-time lookup, on-demand lookup, repeat lookup, connection policy or another operation. Do not infer this from labels.
4. Tie results to `BluetoothMetadata` fields and `hasDeviceInfo`; trace disconnect/error cleanup.
5. Establish whether the setting affects only discovery or also active recording.

Do not reopen the already-closed scan-duration path or confuse scan timeout with GATT connection lifetime.

### S3 — Additional Data and uncalibrated-value selection

**Status: UI callback and parts of startup/native mapping are known; descriptor-selection semantics remain incomplete.**

Known:

- Additional Data renders **Calibrated Only / Both / Uncalibrated Only**, plus Additional Location Data and Additional Orientation Data toggles (HBC pseudo-source **1185051–5313**).
- The uncalibrated selector maps its visible choices to stored values `CalibratedOnly`, `Both` and `UncalibratedOnly`, invokes `checkFusionRequirements`, and calls `setUncalibrated` (around **1185083–5141**).
- The UI displays a missing-`accelerometeruncalibrated` warning when Uncalibrated Only is chosen and Accelerometer is enabled (around **1185173–5190**).
- Fusion requirement checks use `recordsUncalibrated(settings)`; Sensor Zoo enablers can request uncalibrated data.
- Recording startup reads `getUncalibrated` and passes it into `internalStartRecording`; the recording configuration/metadata object also stores an `uncalibrated` value (HBC pseudo-source **1443232–3379**).
- Native source mapping exists for `accelerometeruncalibrated`, `gyroscopeuncalibrated` and `magnetometeruncalibrated`. Android's listener emits x/y/z and drops the bias fields. This is documented in [native acquisition](NATIVE_SENSOR_ACQUISITION_LLZ7_1.71_1.72.md).

Still to prove:

1. Exactly how the selected mode changes the enabled source inventory: which calibrated and uncalibrated descriptors are added, suppressed or substituted for each of the three sensor families.
2. Whether **Both** means recording both streams concurrently, whether Uncalibrated Only replaces calibrated streams, and how absent hardware/fallback is handled outside the visible accelerometer warning.
3. Whether the captured `uncalibrated` field is only metadata/config passed to the native manager or also consumed by native/JS source selection.
4. Additional Orientation Data checks the enabled Orientation descriptor and appends `GameOrientation` and `GeomagneticOrientation` descriptors at the Orientation sampling period (HBC pseudo-source **1442465–2526**). Resolve the source-name identities currently represented by closure variables and confirm exact conditions.
5. Additional Location Data appends `LocationNetwork` and `LocationGps` with the Location period (HBC pseudo-source **1441645–1669**). This descriptor path is already visible; document it as closed in the focused report rather than reopening it.

This is the most direct route to determining whether the selector is just metadata/feature-requirement state or changes actual recording contents.

### S4 — Standardise Units & Frames

**Status: toggle and Sensor Zoo requirements known; complete data-source effect not established.**

Known:

- Settings control calls `setStandardise` through the fusion-requirements path (HBC pseudo-source **1183286–3314**).
- Recording start snapshots `getStandardise` and carries the value into the recording configuration (around **1442357–2360**, and **1443310–3379**).
- The event pipeline calls `standardiseData` after `transformData` and `cloakData`, but the recovered 1.72 JS helper returns an identity function (HBC pseudo-source **1438987–8995**).
- Sensor Zoo filters declare `standardise` as a requirement; several enablers turn the setting on.
- Native Android sensor payloads have explicit per-source conversions (rotation-vector Euler/quaternion output, relative barometer altitude, steps-since-start), but the native source report does not identify a general-purpose standardisation pass.

Remaining static work:

1. Search for native/provider-side or external-source conversions that depend on the standardise flag.
2. Confirm which sources can actually be affected: handset sensors, Watch, headphones, BLE decoded data or another adapter.
3. Trace any conversion before the JS `gotData` event pipeline; the JS identity helper alone cannot close this.
4. Decide whether the Android handset path is already in native units and therefore unaffected, while an external-source family owns the feature.

Do not implement speculative unit/frame conversions. Watch/external integrations can remain deferred if they are outside the current Android-local target.

### S5 — Location Prewarm and the orphaned LocationNavigation state

**Status: Prewarm is partially traced; LocationNavigation semantics are unresolved.**

Location Prewarm:
- Store setter and Settings callback are visible at pseudo-source **572776–785** and **1184277–4304**.
- The Logger effect depends on focus, the setting and Location enabled state (around **1447265–95**).
- It calls `Location.watchPositionAsync` using High accuracy, a 1,000 ms time interval and zero distance interval; it displays rounded accuracy (around **1447383–7435**).
- It fetches foreground Location permission (around **1447477**).
- The effect cleanup removes the subscription (around **1447544–7564**).

Still to consolidate: exact permission-status branch/retry behavior, watcher error handling, focus-loss/re-enable transitions and whether the effect's cleanup is reached on every route transition. The report should be concise; no need to repeat the native Location provider contract.

LocationNavigation:
- Clean-install default is false and the getter reads the `locationNavigation` key.
- Recording startup reads `getLocationNavigation` only when a Location descriptor exists (pseudo-source **1441671–1680**).
- The current extracted control report does not show a Settings row or a concrete setter invocation; a nearby-function marker alone is not proof of a callsite.
- The downstream consumer of the returned value is not classified in the existing report.

Find all reads/writes and determine whether this is an active local feature, an internal compatibility field or an unused legacy read. Do not invent a visible toggle.

### S6 — Annotation Presets editor write path

**Status: principal behavior is mapped; callback-level persistence proof could be made easier to locate.**

The Settings UI inventory maps `OrderAnnotations` drag reordering and delete-with-confirmation at HBC **1176207–6427**. The store exposes `getAnnotationPresets` / `setAnnotationPresets` (pseudo-source **572990–3018**), and the Add action trims, rejects duplicates, appends through the setter, and includes an original 100-character product validation branch (HBC **1182188–2478**).

Remaining focused-source task: join the reorder/delete handlers to the exact setter and capture cancellation/confirmation branches in one short report. Do not copy original arbitrary name-length/count limits or upgrade prompts into the rebuild. The two order screens for **sensor sections** and **camera lenses** are already recorded as statically resolved in the current TODO; they are not re-opened here.

## Stale evidence that must be reconciled

`ACTIVE_RECORDING_SETTINGS_EFFECT_MATRIX_1.72.md` § Important distinctions item 6 still says the Interval Tone slot-77 identity is partial. Its own matrix row 31, the dedicated [Interval Tone raw-HBC cleanup audit](INTERVAL_TONE_STOP_CLEANUP_RAW_HBC_AUDIT_1.72.md), `ANALYSIS_STATUS.md` and `ANALYSIS_TODO.md` now establish the same holder cell for start/replacement and successful-stop cleanup.

Correct wording: same slot-77 token-holder identity is **STATIC CLOSED**; the clear occurs only after awaited `stopRecording()` succeeds, so a rejection skips it. Actual timer timing/audible behavior remains runtime-open.

## Runtime-only work — do not misclassify as missing static analysis

These items need an original device, controlled fixture or platform behavior; more HBC searching cannot prove them:

- RT-01 actual native-start/provider handoff, first event admission, duplicate/immediate start-stop, registration exceptions, event/stop races and final batch behavior.
- RT-02 real audio segment creation/playability, checkpoint deadlines, wall-clock/timezone/DST behavior, move failures and crash windows.
- RT-03 actual orphan/recovery file bytes and interrupted CSV tails.
- RT-04 disk-full, partial write, close failure, process death and restart recovery.
- Physical permission revocation/provider availability, native sensor delivery and actual sample cadence.
- BLE scan timing/OEM behavior, real GATT service/device information, decoder callback timing and disconnect failures.
- Camera session/flash/torch hardware results, microphone output validity and media finalization.
- Boot broadcast/activity launch, foreground-service behavior, Keep Awake/proximity behavior and visual UI geometry/gestures.
- Export byte fixtures, ZIP collision/failure cleanup, filesystem move results, document-picker behavior and cross-reader compatibility.

The existing RT-01 capture protocol is a device-test aid; GitHub Actions syntax/ShellCheck success is not a phone test.

## Recommended next static sequence

1. **Clipboard configuration export/restore** — settle whether it belongs in local parity and define the import/export model.
2. **GATT Device Info Off/Scan/Always** — connect UI selection to the BLE manager's lookup/connection path.
3. **Uncalibrated Additional Data** — prove exact descriptor inventory and payload selection.
4. **Standardisation** — determine whether any in-scope Android source is changed beyond the JS identity helper.
5. **Location Prewarm + LocationNavigation** — finish the permission/cleanup map and classify the orphaned state key.
6. **Annotation Presets reorder/delete** — small callback-to-setter closure.

After these, broad static discovery should stop unless a focused report reveals a new local data path. The next large block of work is P0 implementation/runtime validation, not more keyword searches.

## Evidence references

- [Settings control trace](LOCAL_SETTINGS_CONTROL_TRACE_1.72.md)
- [Settings side-effect trace](LOCAL_SETTINGS_SIDE_EFFECT_TRACE_1.72.md)
- [Active recording settings source trace](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md)
- [Settings clean-install defaults](SETTINGS_GETTER_DEFAULTS_AND_CLEAN_INSTALL_EFFECTIVE_STATE_1.72.md)
- [UI/navigation inventory](ORIGINAL_UI_NAVIGATION_AND_SCREEN_INVENTORY_1.72.md)
- [Active recording settings effect matrix](ACTIVE_RECORDING_SETTINGS_EFFECT_MATRIX_1.72.md)
- [Event ingestion and Sensor Zoo](EVENT_INGESTION_TRANSFORM_SENSOR_ZOO_1.72.md)
- [Sensor Zoo configuration catalogue](SENSOR_ZOO_FILTER_CATALOGUE_AND_CONFIGURATION_1.71_1.72.md)
- [Bluetooth recording pipeline](BLUETOOTH_RECORDING_PIPELINE_1.72.md)
- [Native sensor acquisition](NATIVE_SENSOR_ACQUISITION_LLZ7_1.71_1.72.md)
- [Native bridge and event gate](NATIVE_SENSOR_ACQUISITION_BRIDGE_AND_EVENT_GATE_1.72.md)
- [Location GPS/sampling contract](LOCATION_GPS_SAMPLING_CONTRACT_1.72.md)
- [RT-01 device validation protocol](RT01_START_EVENT_STOP_VALIDATION_1.72.md)
