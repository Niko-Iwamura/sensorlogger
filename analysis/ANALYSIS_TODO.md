# Sensor Logger Android 1.72 — analysis and validation roadmap

**Updated:** 2026-12-31  
**Working branch:** inspect-original-apks  
**Status companion:** [ANALYSIS_STATUS.md](ANALYSIS_STATUS.md)  
**Static coverage review:** [STATIC_COVERAGE_GAP_AUDIT_2026-12-29.md](STATIC_COVERAGE_GAP_AUDIT_2026-12-29.md)  
**Rebuild comparison:** [RECORDING_PERSISTENCE_REBUILD_GAP_AUDIT_1.72.md](RECORDING_PERSISTENCE_REBUILD_GAP_AUDIT_1.72.md)

This is the active work board. It lists unfinished work, preserves evidence needed to avoid reopening completed investigations, and separates original-app runtime validation from rebuild implementation.

**Audit freshness:** the linked [Static Coverage Gap Audit](STATIC_COVERAGE_GAP_AUDIT_2026-12-29.md) was refreshed against source HEAD `adea42415080e9c874105ccde5629a4bef20575e` (the analysis source snapshot before the audit-refresh commit). The 95 commits since the prior audited HEAD were reconciled by changed-file scope; substantive additions include the P0-A/P0-B/P0-D rebuild audits, Settings setter-alias closure and the 1.72 DocumentPicker native asset-size trace. ST-01 through ST-06 remain STATIC CLOSED, and the GeoJSON DocumentPicker size dataflow is now also statically closed. Provider-specific import behavior, shared JS serializer null/omitted representation and all device observations remain runtime-open. The audit filename is retained for link stability.

---

## 1. Scope and working rules

**Primary reverse-engineering target: Android Sensor Logger 1.72.** Do not expand into a full 1.71/1.72 APK comparison. The focused export comparison already exists; investigate another version only when a specific 1.72 question requires it.

**Local rebuild scope:** sensor capture, recording, metadata, files/media, checkpointing, recovery, local processing, annotations, Records UI, naming and local exports.

**Out of scope:** MQTT/cloud accounts, cloud sync/storage, remote sharing/publishing, cross-device collaboration, account/Study workflows and MCP/remote integrations. Revisit remote work only after local parity is complete.

### Mandatory implementation policy

Do not reproduce original-app product restrictions. This includes subscription/Pro/Ultimate gates, paywalls, recording/sensor/rule/preset quotas, count caps, premium-format restrictions, preset-only choices, fixed input bounds, arbitrary length limits, filename/format rejection rules and account/Study plan restrictions.

Only genuine Android OS/permission, hardware/API capability, shell/process lifecycle, filesystem and real resource constraints remain implementation requirements. A resource-aware design is appropriate; an arbitrary app-imposed quota is not.

Keep original behavior evidence separate from rebuild decisions. For each confirmed defect, record whether the rebuild preserves compatibility or intentionally corrects it.

### Evidence vocabulary

| State | Meaning |
|---|---|
| **STATIC CLOSED** | The relevant 1.72 source/bytecode path is documented. Device behavior may still be untested. |
| **STATIC PARTIAL** | A specifically named source-level path or semantic question remains. |
| **STATIC CENSUS CLOSED / RUNTIME OPEN** | Static caller searches are complete; the remaining question requires an original-app runtime trace. |
| **RUNTIME OPEN** | Static behavior is sufficiently specified to test, but no adequate original-app/device fixture has been recorded. |
| **REBUILD OPEN** | A rebuild implementation, failure correction or acceptance test is still required. |
| **DEFERRED** | Deliberately outside the current execution order/scope. |

A green GitHub Actions report, static assertion or ShellCheck run is not an Android device test. Never mark runtime work complete without recorded observations and artifacts.

---

## 2. Current state at a glance

| Area | Current state | Remaining work |
|---|---|---|
| Native Android sensor acquisition | **STATIC CLOSED / RUNTIME OPEN** | Hardware/rate/timestamp/lifecycle fixtures. Native registration, re-registration, payload mapping, throttle, queue/thread, Location providers and stop lifecycle are documented. |
| Normal Logger start/admission | **STATIC CENSUS CLOSED / RUNTIME OPEN** | Instrument the missing native-start/provider handoff and correlate first event with writer admission. Do not repeat broad call-name searches. |
| Writer, flush and close | **Original path documented / RUNTIME OPEN; REBUILD OPEN** | Original failure fixtures; rebuild writer ownership, cleanup and serialized stop implementation. |
| Checkpoint and segment rotation | **Successful paths STATIC CLOSED / RUNTIME OPEN; REBUILD OPEN** | Verify MP4/CSV/Metadata output, schedule boundaries and failure/crash edges; implement segment persistence in rebuild. |
| Interrupted recovery and Metadata.csv | **STATIC CLOSED / RUNTIME OPEN; REBUILD OPEN** | Original orphan/byte fixtures; correct rebuild discovery and metadata lifecycle. |
| Location/GPS and NTP | **STATIC CLOSED / RUNTIME OPEN** | Provider cadence/permission and clock/network fixtures. Location clean-install speed fallback is statically resolved to 0 ms, not a measured callback guarantee. |
| Local adapters (network, Wi-Fi, Bluetooth, Activity, Brightness, battery, Camera, Microphone) | **STATIC PATHS DOCUMENTED / RUNTIME OPEN** | Permission, payload, hardware, lifecycle and failure fixtures. |
| Sensor Zoo, StepWindow and local Rule Engine | **STATIC CLOSED / RUNTIME OPEN** | Deterministic algorithm, event ordering, action and geofence fixtures. |
| Route Editor and linear referencing | **STATIC CLOSED / RUNTIME OPEN** | GeoJSON parser/format path, Route Editor state-slot size-check defect and native DocumentPicker `_size` population (`m72` → nullable `DocumentInfo.size` → `k72` `size` property) are statically traced. Runtime fixtures remain for real provider behavior, JS null-versus-omitted serialization, visible alerts/parse outcomes, editor interactions, GPS projection, malformed input and large data. Original app caps/validation quirks are not rebuild requirements. |
| Records, filters, tags and naming | **STATIC SUBSTANTIALLY CLOSED / RUNTIME OPEN** | Long-value/serialization fixtures, geocoder/locale behavior, complete dialogs and visual states. |
| Export formats and worker handoff | **STATIC PATHS DOCUMENTED / RUNTIME OPEN** | Exact output bytes, destination-picker behavior, ZIP failure/collision behavior and Parquet interoperability. |
| Local Settings and configuration semantics | **STATIC CLOSED / RUNTIME OPEN** | ST-01 JavaScript configuration semantics, Android TurboModule bridge, exact ABI library, compression/decompression JNI paths and exception mapping are documented. ST-02–ST-06 control-to-effect joins are STATIC CLOSED. Remaining work is original payload round-trip, durable-persistence and control-specific runtime verification. |
| Screen-by-screen parity | **STATIC PARTIAL / VISUAL RUNTIME OPEN** | Exhaustive non-paywall dialogs, destination/failure states, screenshot geometry and device interactions. |
| Rebuild handoff | **REBUILD OPEN** | Canonical models, source-to-Kotlin ownership, compatibility decisions, failure policy and acceptance criteria. |

**Important:** Metadata writer internals, native sensor acquisition helpers, the normal caller census, checkpoint successful paths and most export/settings routes are already statically researched. They are not general-purpose static-analysis backlog items.

---

## 3. Focused static closure status — 1.72 only

Use the focused [Static Coverage Gap Audit](STATIC_COVERAGE_GAP_AUDIT_2026-12-29.md) as the detailed evidence map. Do the following source-to-effect joins; do not broaden them into another generic Settings search.

### ST-01 — Configuration clipboard export/restore

**Status: STATIC CLOSED / RUNTIME BYTE-COMPATIBILITY OPEN.** The JavaScript contract, Android TurboModule bridge, exact ABI library and both native Zstandard JNI paths are documented. See [Zstandard native JNI static trace](ZSTD_NATIVE_JNI_STATIC_TRACE_1.72.md).

The complete JS-side import/export contract is recorded in [Configuration clipboard export/restore — 1.72](CONFIG_CLIPBOARD_EXPORT_RESTORE_1.72.md). The native bridge classes have since been extracted and committed under [the 1.72 Zstandard Smali evidence](original-apk-1.72/native-smali/zstd/smali/com/reactlibrary/ZstdModule.smali) and [NativeZstdSpec](original-apk-1.72/native-smali/zstd/smali/com/reactlibrary/NativeZstdSpec.smali). The extraction is produced by the [native acquisition workflow](../.github/workflows/extract-native-acquisition.yml); its successful [Actions run #178](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52495088112) uploaded the selected Smali evidence and committed it to this branch.

Proven:

- Exact 60-key export allowlist, null omission and special Keep Awake / Parquet compatibility fields.
- Compact JSON → app `compress(..., 10)` → Buffer/Base64 envelope with `sensorlogger://config/` prefix.
- Decoder's prefix removal, Base64 decode, decompression, JSON parse and filename/file-format normalization.
- Restore merge behavior, allowlist, local caller flags, sensor availability handling, Sensor Zoo validation and invalid-import rollback.
- Settings clipboard and confirmed deep-link paths apply the returned merged state through a functional state updater.
- Notification preflight checks local notification/rule needs and delegates permission handling to the OS.
- Raw HBC establishes that Metro module `1316` wraps `TurboModuleRegistry.getEnforcing("BackgroundSensorsZstd")`; module `295` supplies React Native APIs and is not the compressor. The separate bundled Pako module is not used by this wrapper.
- `NativeZstdSpec` declares synchronous TurboModule methods `compress(String, double): WritableArray` and `decompress(ReadableArray): String`.
- `ZstdModule` loads `sensorlogger-parquet` with `System.loadLibrary`. Its Java/Kotlin bridge converts the input string to the app's selected charset, truncates the compression-level double to an integer, calls `nativeCompress(byte[], int)`, and returns each compressed byte as an unsigned integer in a React Native array.
- Decompression converts each array integer back to a byte, calls `nativeDecompress(byte[])`, and constructs a string using the same charset. An empty input array returns an empty string. The inspected bridge methods contain no local catch/translation block around the native calls.
- The exact library was found in `split_config.arm64_v8a.apk`, not `base.apk`: archive member `lib/arm64-v8a/libsensorlogger-parquet.so`, ABI `arm64-v8a`, 594,608 bytes, SHA-256 `9d0428592fde4933e6db6cc4f1f67e00025efc5d593692c23ff855113d5f13fd`. The six-APK scan inventory and [exact-library manifest](original-apk-1.72/native-smali/zstd/native-libraries/exact-library-manifest.tsv) are committed under `original-apk-1.72/native-smali/zstd/native-libraries/`.
- ELF inspection identifies an ELF64 little-endian AArch64 Android shared object, built with NDK r27b for Android 21. Its dynamic symbols export `Java_com_reactlibrary_ZstdModule_nativeCompress` (offset `0x121d8`, size 628), `Java_com_reactlibrary_ZstdModule_nativeDecompress` (`0x1244c`, size 720), and the separate `Java_com_reactlibrary_ParquetExporter_nativeExport` (`0x12054`, size 388). The library is stripped, but these JNI entry points remain named in `.dynsym`.
- The native wrappers are disassembled at `0x121d8` and `0x1244c`. Compression uses the requested integer level, no dictionary, a Zstandard compression-bound helper and the native codec error predicate/name helpers. Decompression reads the frame content size, rejects invalid/unknown-size frames, rejects oversized output, and requires actual output size to equal the declared size.
- Native exceptions are mapped: invalid/null input, invalid frame, oversized output, codec errors and size mismatch raise `java.lang.IllegalArgumentException`; native output-buffer allocation failure raises `java.lang.OutOfMemoryError`. Exact strings and callsite/file offsets are recorded in the native JNI trace and ELF report.
- The native path is synchronous. JNI input arrays are released with `JNI_ABORT`; native output is copied into a Java byte array. The JS bridge then maps bytes to/from unsigned integer arrays and uses the same charset for strings.

Remaining runtime work:

- Capture an original clipboard payload and retain the exact `sensorlogger://config/` string.
- Independently decode the payload and compare its frame, decompressed bytes, JSON bytes and charset behavior against the static contract.
- Import the captured payload in the original app, verify resulting local settings and confirm persistence across app restart.
- Compare compressed bytes separately from semantic JSON equality; compression output can vary with compressor/version/level even where decompressed content is identical.
- Exercise malformed frame, corrupt data and native allocation failures only through controlled runtime fixtures; the static exception mapping is now known, but user-visible caller behavior is not.

Rebuild policy:

- Implement a local-only schema and validated merge; exclude remote/account/Study-only state.
- Preserve real OS notification permission behavior.
- Do not copy subscription filters, the original one-rule/three-preset caps, premium-format restrictions or other product gates.
- Zstandard frame compression is statically traced, including native level handling, known-content-size decompression and exception mapping. Do not claim original deep-link byte compatibility or persistence parity until a captured original payload round-trips through the original app.

### ST-02 — Bluetooth GATT Device Info: Off / Scan / Always

**Status: STATIC CLOSED / RUNTIME OPEN.** The Settings/store path, Hermes Device Information producer, native UUID-driven GATT bridge, mode flag, peripheral callback gate and recording metadata consumer are joined. See [GATT Device Info mode static trace](GATT_DEVICE_INFO_MODE_STATIC_TRACE_1.72.md).

Established:
- Settings persists `Off`, `Scan` or `Always`; clean-install default is `Off`.
- Hermes `getDeviceInformation` (function #32809) enumerates Device Information Service `180a` and reads characteristics `2a29`, `2a24`, `2a25`, `2a27`, `2a26` and `2a28` into manufacturer, model, serial, hardware, firmware and software revision fields.
- The generic native `BleManager` provides service discovery, UUID-driven characteristic reads, raw byte/status callbacks and disconnect/close. The Device Info UUID selection/decoding is implemented in Hermes, not a bespoke native parser.
- The two recovered interactive scan entry points (Bluetooth discovery/list and SensorSettings) pass `getGattMode() !== 'Off'` as the final `startScan` argument. Raw HBC proves `startScan` writes that value into Bluetooth manager environment slot 17; sibling `handleDiscoverPeripheral` reads the same cell and branches around Device Info for false.
- When enabled, the peripheral callback checks connectability/per-device state and invokes the Device Information helper. The recording callback separately emits `BluetoothMetadata` and strips metadata-only fields before writing the raw peripheral row.
- The normal Logger recording scan explicitly passes `false` as its final scan argument. Its separate `getGattMode` getter read has no recovered use (raw result is overwritten before storage).
- In the recovered interactive UI paths, `Scan` and `Always` are equivalent: both pass true. No distinct Always behavior is established, and the Logger recording path does not enable Device Info.

Runtime remains open:
- Observe actual connection, service-discovery and read timing for Off versus non-Off on real peripherals.
- Test missing/unreadable 180a service/characteristics, disconnects, repeated scans, connection cleanup and BLE interruption warnings.
- Verify on-device whether Scan and Always differ despite identical recovered local boolean paths.

Evidence: report above; [retained GATT Smali index](original-apk-1.72/native-smali/gatt/device-info-reference-index.txt); [native extraction workflow](../.github/workflows/extract-native-acquisition.yml); source windows in `ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md`. The native GATT API snapshot was retained by [run #186](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52520013754); the expanded raw-Hermes report was generated by [run #91](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52520772004).

Do not reopen the independently closed discovery scan-duration/timeout path. Do not copy app-imposed restrictions into the rebuild.

### ST-03 — Additional Data and uncalibrated source selection

**Status: STATIC CLOSED / RUNTIME OPEN.** The three selector values are now joined through recording-start configuration, descriptor expansion and CSV writer creation. See [uncalibrated sensor selection static trace](UNCALIBRATED_SENSOR_SELECTION_STATIC_TRACE_1.72.md).

Established:
- UI maps Calibrated Only / Both / Uncalibrated Only to `CalibratedOnly`, `Both` and `UncalibratedOnly`, calls `setUncalibrated` and invokes the Sensor Zoo fusion-requirements checker.
- Logger start reads `getUncalibrated` and passes the value into `internalStartRecording`; that value directly controls the writer descriptor list, not just metadata.
- Both and Uncalibrated Only append cloned descriptors for matching enabled base sources:
  - magnetometer → MagnetometerUncalibrated
  - gyroscope → GyroscopeUncalibrated
  - accelerometer or totalacceleration → AccelerometerUncalibrated
  - gyroscope2 → GyroscopeUncalibrated2
  - totalacceleration2 → AccelerometerUncalibrated2.
- Calibrated Only skips that expansion. Both retains calibrated base writers and creates the appended uncalibrated writers. Uncalibrated Only suppresses CSV-writer creation for the six calibrated base names in the inertial family list while retaining the uncalibrated variants. Other source families continue through the ordinary writer path.
- Additional Orientation closure identities are resolved: when enabled and an Orientation descriptor exists, detected `gameorientation` and/or `geomagneticorientation` inventory entries append `GameOrientation` and/or `GeomagneticOrientation` descriptors with their configured sampling periods.
- Additional Location Data appends LocationNetwork and LocationGps using the Location period. This subpath remains statically closed.
- The native acquisition mappings for accelerometer, gyroscope and magnetometer uncalibrated sources remain documented; the native listener emits x/y/z and omits bias fields.

HBC anchors: selector **1185051–5190**; orientation identifier constants **1440623–1440625**; orientation descriptor append **1442465–2526**; recording configuration **1443232–3379**; uncalibrated expansion **934425–934600**; Uncalibrated Only CSV-writer exclusion **934701–934771**.

Remaining runtime work:
- Verify actual files/rows for all three selector values on hardware with the relevant calibrated and uncalibrated sources.
- Test missing AccelerometerUncalibrated, GyroscopeUncalibrated and MagnetometerUncalibrated behavior, including whether streams are omitted, empty or erroring.
- Test variants gyroscope2/totalacceleration2 when exposed and verify other enabled families remain present in Uncalibrated Only.
- Validate Additional Orientation when neither, one or both optional source identifiers appear in the actual Android sensor inventory.
- Confirm native delivery rates and payloads against persisted CSV output.

Do not reproduce the original selector's arbitrary app-level restrictions.

### ST-04 — Standardise Units & Frames

**Status: STATIC CLOSED / RUNTIME COMPARISON OPTIONAL.** See [Standardise Units & Frames static trace](STANDARDISE_UNITS_FRAMES_STATIC_TRACE_1.72.md).

The preference is persisted and forwarded at recording startup, but the local Android internalStartRecording callee only captures it and does not use it for sample conversion, descriptor selection or writer admission. The whole-bundle census finds no other local recording consumer. The JavaScript standardiseData helper is an identity function; its only recovered caller belongs to the remote Sandbox path. Native Android SensorEvent adapters perform their own unconditional source-specific decoding/derivations, without a Standardise argument.

**Conclusion:** for the in-scope local Android recording pipeline, Standardise Units & Frames has no recovered effect on sensor values or coordinate frames. Preserve native source units and documented adapter derivations; do not invent a transform. A device comparison with the preference enabled/disabled remains an optional compatibility fixture, not an unresolved static question.

### ST-05 — Location Prewarm and LocationNavigation

**Status: STATIC CLOSED / RUNTIME WATCHER CHECKS OPEN.** See [remaining Settings controls static trace](OPEN_SETTINGS_CONTROLS_STATIC_TRACE_1.72.md).

Location Prewarm:
- Getter defaults false; the Settings row is behind the original prewarm feature flag. The unlock helper sets the flag and turns Prewarm on; that product gate is not a rebuild requirement.
- LoggerScreen uses a focus-bound effect whose dependencies include Prewarm, Location enabled state and screen focus. The watcher is separate from the native recording Location provider.
- The async path calls getForegroundPermissionsAsync() and starts watchPositionAsync() only when permission status is granted. It does not request permission itself.
- The watcher uses High accuracy, timeInterval 1000 ms and distanceInterval 0; its callback reads position accuracy. Cleanup marks the effect inactive and removes the captured subscription.
- No explicit error callback is supplied to watchPositionAsync; observed provider errors, permission changes while focused, and route/lifecycle cleanup remain device checks.

LocationNavigation:
- Getter default is false. The whole-bundle census finds only the getter definition/registration and two reads: the Settings getter result is immediately overwritten by the next getter call; the Logger-start result is overwritten before subsequent descriptor handling.
- The setter appears only as its definition/registration; no caller or visible local Settings row is recovered.
- **Conclusion:** no effective local Android consumer is recovered. Treat this as inert legacy/compatibility state, not an active navigation feature or a control to invent in the rebuild. Retain the field only where needed for configuration-schema compatibility.

### ST-06 — Annotation Presets reorder/delete

**Status: STATIC CLOSED / RUNTIME UI-PERSISTENCE CHECKS OPEN.** See [remaining Settings controls static trace](OPEN_SETTINGS_CONTROLS_STATIC_TRACE_1.72.md).

- OrderAnnotations reads the persisted preset strings, maps them to draggable rows and disables dragging in Study mode.
- onDragEnd maps the new order back to strings and calls setAnnotationPresets with the parent state updater.
- The delete icon opens a confirmation alert with Cancel and Delete actions. Cancel does not mutate state; confirmed deletion filters the selected name and calls the same persisted setter.
- Deleting the final preset stores an empty array. The getter returns defaults only for null/missing state, so an empty array remains empty.
- The Add flow is separate. Its original length/count restrictions and upgrade prompts are product gates and are not rebuild requirements.

Runtime drag behavior, dialog presentation and persistence across app restart remain untested. Do not reopen this static proof without contradictory evidence.

### Static paths explicitly closed — do not reopen without contradictory evidence

- **ST-02 GATT Device Info, ST-03 uncalibrated selection, ST-04 Standardise, ST-05 Location Prewarm/LocationNavigation and ST-06 Annotation Presets reorder/delete:** focused source-to-effect joins are STATIC CLOSED. Original-device behavior remains runtime-open where a meaningful local behavior exists. See [remaining Settings controls static trace](OPEN_SETTINGS_CONTROLS_STATIC_TRACE_1.72.md), [GATT trace](GATT_DEVICE_INFO_MODE_STATIC_TRACE_1.72.md), [uncalibrated selection trace](UNCALIBRATED_SENSOR_SELECTION_STATIC_TRACE_1.72.md) and [Standardise trace](STANDARDISE_UNITS_FRAMES_STATIC_TRACE_1.72.md).
- **GeoJSON DocumentPicker size path:** the bundled 1.72 `m72` provider query, nullable `DocumentInfo.size`, `k72` record mapping and cache-copy behavior are statically traced and retained. The integrated extractor/assertions/artifact/evidence commit passed [Actions run #204](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52810032812). Provider-specific behavior and shared JS serializer representation remain RT-10 runtime work; see [native picker trace](DOCUMENT_PICKER_ASSET_SIZE_NATIVE_TRACE_1.72.md) and [Route Editor report](ROUTE_EDITOR_AND_LINEAR_REFERENCING_1.72.md).
- **Normal Logger callsite census:** recovered JS route inspected; unresolved native-start/provider handoff is a runtime trace task.
- **Clean-install Location state:** base object, AsyncStorage overlay, detected-sensor separation and Location speed getter fallback are resolved. See [Location frequency/default report](LOCATION_FREQUENCY_ADJUSTMENT_AND_MAX_DEFAULT_1.72.md).
- **Native acquisition:** Llz7 registration/re-registration, sensor map, payloads, throttles, queue/thread, timestamps, Location routing and stop lifecycle are documented. See [native acquisition report](NATIVE_SENSOR_ACQUISITION_LLZ7_1.71_1.72.md). The current [active-recording settings matrix](ACTIVE_RECORDING_SETTINGS_EFFECT_MATRIX_1.72.md) separately classifies persisted settings versus effects on an already-running session.
- **StepWindow:** constructor capacity, ring overwrite and startup semantics are resolved. See [StepWindow report](STEPWINDOW_CAPACITY_AND_FILTER_RING_BUFFER_1.72.md).
- **Sensor Zoo and Rule Engine:** local filter/configuration and local rule/action/evaluation contracts are documented.
- **Sensor rate Settings vs live Rule Engine dispatch:** ordinary setSensorSpeed persistence and Rule Engine adjustFrequency are statically separated. Their live effects are runtime questions. Sandbox callbacks #30563/#38170 are remote/session work and deferred.
- **Sensor-section and Camera Lens order:** statically resolved.
- **Checkpoint scheduler:** Relative and Time-of-Day capture/cleanup path is statically resolved.
- **Interval Tone:** same slot-77 token-holder identity is statically closed. Cleanup occurs only after stopRecording() succeeds; rejection skips the later clear. Device timing remains runtime-open. See [the Interval Tone raw-HBC cleanup proof](INTERVAL_TONE_STOP_CLEANUP_RAW_HBC_AUDIT_1.72.md) and [checkpoint/Interval Tone rebinding report](CHECKPOINT_AND_INTERVAL_TONE_ACTIVE_REBINDING_1.72.md).
- **Microphone recorder creation/checkpoint restart and BLE recording inventory/teardown:** static paths documented.
- **BLE discovery duration:** saved setting → public startScan(a3) → native scan argument 2, positive-second timeout and generation guard are closed. Recording passes zero and uses explicit teardown. See [the public-argument/closure proof](BLE_SCAN_DURATION_RAW_HBC_ALIAS_AUDIT_1.72.md), [recording-vs-discovery argument trace](BLE_SCAN_DURATION_AND_RECORDING_ARGUMENTS_1.72.md) and [native timeout proof](BLE_NATIVE_SCAN_TIMEOUT_1.72.md).
- **Keep Awake/Proximity Lock:** start/stop helper caller wiring is closed; hardware support/acquire/release remains runtime-open.
- **Record-on-Boot:** Settings callback → helper closure → marker → receiver → deep-link/Logger consumer is statically closed; physical boot behavior remains runtime-open.
- **Android Live Activity:** Android shim exports are no-ops; do not build a fake Live Activity. Keep the actual foreground-service notification separate.
- **Camera settings/Flash caller mapping:** Images/Video/Snapshot call behavior is statically mapped; hardware/session effect remains runtime-open.
- **Export preferences/worker routing, advanced-settings entry routes and per-record ZIP temp/final move path:** static contracts are documented. Only output/UI/failure fixtures remain. See [advanced-settings route callers](EXPORT_ADVANCED_SETTINGS_ROUTE_CALLERS_1.72.md), [export preferences/handoff](EXPORT_PREFERENCES_AND_HANDOFF_1.72.md) and [ZIP temp/final closure proof](ZIP_TEMP_PATH_RAW_HBC_CLOSURE_PROOF_1.72.md).
- **beforeRemove census:** 18 source clusters and eight app-level handlers are mapped; actual navigator actions remain runtime/platform behavior. See [the beforeRemove listener census](BEFORE_REMOVE_LISTENER_CENSUS_1.72.md).
- **Entitlement/subscription normalization, quota and paid-tier paths:** out of scope.

---

## 4. P0 — original-app recording and persistence validation

These tasks require the original 1.72 app on a device/emulator, exported artifacts and recorded observations. Static evidence alone cannot close them.

### RT-01 — Start, event admission and stop

**Preparation complete:** [RT-01 device validation protocol](RT01_START_EVENT_STOP_VALIDATION_1.72.md) and [capture helper](scripts/capture_rt01_matrix.sh) exist. GitHub Actions has checked Bash syntax/ShellCheck only; it has not executed a phone test.

- [ ] Instrument native startRecording()/startRecordingBackground() and JS callbacks during normal LoggerScreen start.
- [ ] Correlate native start request, registration, data delivery, #35908 entry, internalStartRecording, writer-map insertion and first CSV append.
- [ ] Test fast-source first-event admission and inspect initial rows for event loss.
- [ ] Test rapid duplicate start, immediate stop, normal stop and final-batch delivery.
- [ ] Test registration returning false and throwing an exception, using a controlled harness where direct injection into the original app is not possible.
- [ ] Test callbacks around the delayed listener-removal boundary.
- [ ] Test writer-close rejection; inspect catalogue state, UI error, files and resource cleanup.

### RT-02 — Checkpoint and segment rotation

Successful normal and active-Microphone paths are statically traced. Test their observed output and failure edges:

- [ ] Ordinary CSV branch: verify directory transition, prior CSV preservation, replacement writer headers and rows.
- [ ] Active-Microphone branch: verify stop/restart, shared CSV rotation and Metadata rewrite, distinct segment directories, per-segment MP4 existence/content and final-stop output.
- [ ] Run multiple Relative and Time-of-Day checkpoints; compare segment paths, titles, catalogue row count and duplicate-path behavior.
- [ ] Test schedule boundaries, local midnight, timezone changes and DST.
- [ ] Induce partial writer-close failure and crash during rotation.
- [ ] Compare each segment's Microphone.mp4 hash/playability after checkpoints and final stop; verify earlier segments remain present.
- [ ] Exercise optional SensorZoo.json and StudyMetadata.json sidecar creation only where the corresponding feature/workflow is in scope.

### RT-03 — Interrupted recovery and Metadata.csv

- [ ] Recovery fixtures: ordinary CSV without Metadata.csv; zero-byte CSV; Metadata.csv-only directory; media-only folder; nested-only CSV; malformed folder date; unreadable sibling; timezone/DST boundaries.
- [ ] Confirm qualifying orphan folders are indexed without resuming acquisition, reopening writers or repairing incomplete CSV rows.
- [ ] Capture byte-for-byte Metadata.csv v3 output: header, column order, delimiters, units, blanks and final newline.
- [ ] Change timezone between initial metadata write and checkpoint rewrite.
- [ ] Induce metadata-write failure and determine whether any UI/error path exposes it.
- [ ] Kill the process at initial metadata-write and checkpoint-rewrite boundaries.

### RT-04 — Writer durability and failure matrix

- [ ] Disk full, partial write, OutputStream.close failure and missing/invalid native stream UUID.
- [ ] Process kill during a row write, flush, checkpoint and stop.
- [ ] Measure persisted bytes and tail-row shape; establish whether failed writes are retried or lost.
- [ ] Test power-loss behavior only in a controlled environment; otherwise record it as untested.
- [ ] Compare original failure behavior with the rebuild's intended safety corrections.

**Primary evidence:** [runtime fixture protocol](ORIGINAL_APK_RUNTIME_FIXTURE_PROTOCOL_1.72.md), [writer persistence report](RECORDING_FILE_WRITER_PERSISTENCE_1.71_1.72.md), [interrupted recovery/metadata report](INTERRUPTED_RECOVERY_AND_METADATA_LIFECYCLE_1.72.md), [Metadata writer call graph](METADATA_WRITER_CALLGRAPH_1.72.md), and [RT-01 protocol](RT01_START_EVENT_STOP_VALIDATION_1.72.md).

---

## 5. P0 — rebuild implementation and test gates

The analysis reports define contracts; they are not Kotlin implementation. Keep implementation commits on the rebuild branch, not in this analysis branch.

### P0-A — Writer ownership, cleanup and serialized stop

**Status: REBUILD OPEN.** See [P0-A audit](P0A_REBUILD_WRITER_CLEANUP_AND_SERIALIZATION_AUDIT_2026-12-29.md).

- [ ] Close writers on SensorManager registration failure, Location permission exception and root-access denial.
- [ ] Roll back a GPS listener if the later Network provider registration throws; close/retain the Location writer and surface the source failure. See [the partial-registration finding](REBUILD_WRITER_CLOSE_IDEMPOTENCE_AUDIT_2026-12-30.md).
- [ ] Make `RecordingWriter.close()` genuinely idempotent: the current wrapper unconditionally calls `flush()` before every underlying close, so a second call after success records `IOException("Stream closed")` as `ioFailure`. Add a regression test that closes twice and confirms the second call does not manufacture a failure. See [the close/idempotence audit](REBUILD_WRITER_CLOSE_IDEMPOTENCE_AUDIT_2026-12-30.md).
- [ ] Serialize producer events, flush, checkpoint and stop operations; define explicit writer ownership and idempotent close.
- [ ] Quiesce/cancel producers and join pollers before finalizing writers; do not generate Manifest.csv or scan terminal writer failures until no poll result can still write.
- [ ] Resolve the observed 1.5-second stop join versus the full first-root-poll configured timeout budget: one 4-second root check plus up to four sequential 4-second channel commands (20 seconds of timeout windows, not a guaranteed wall-clock maximum). A late root result can write after the manifest snapshot or report a writer error after the stop-path failure scan; add the blocked-sample HD-05 fixture.
- [ ] Add recording-specific JVM tests and Android instrumentation tests for success, failure and concurrent start/stop.

### P0-B — Checkpoint scheduler and segment persistence

**Status: REBUILD OPEN.** See [P0-B contract](P0B_CHECKPOINT_SEGMENT_REBUILD_CONTRACT_2026-12-29.md).

- [ ] Implement Relative and Time-of-Day schedulers with deterministic cancellation/cleanup.
- [ ] Add a segment model and stable recording/segment identity.
- [ ] Rotate writer state without unnecessarily restarting Android sensor acquisition.
- [ ] Persist segment directory/title/catalogue transitions and active-Microphone media movement.
- [ ] Define atomic/crash-safe transitions for partial checkpoint failure.
- [ ] Add deterministic scheduler, segment progression and failure tests.

### P0-C — Interrupted recovery and metadata lifecycle

**Status: REBUILD OPEN.** See [P0-C audit](P0C_INTERRUPTED_RECOVERY_AND_METADATA_LIFECYCLE_AUDIT_2026-12-29.md).

- [ ] Discover eligible orphan CSV directories without requiring Metadata.csv to exist.
- [ ] Define recovery behavior for CSV-only, Metadata-only, zero-byte and partial recordings.
- [ ] Separate initial metadata creation from checkpoint rewrite and final metadata completion.
- [ ] Make write completion/failure explicit; do not assume an unawaited metadata write succeeded.
- [ ] Add process-death and malformed-folder fixture tests.

### P0-D — Deterministic failure/crash fixtures

**Status: REBUILD OPEN.** See [P0-D audit](P0D_DETERMINISTIC_FAILURE_AND_CRASH_FIXTURE_AUDIT_2026-12-29.md).

- [ ] Cover stream open/write/flush/close, checkpoint, stop, media cleanup and recovery failure paths.
- [ ] Resolve the initial persistence window: original 1.72 flushes the first source event immediately; rebuild waits for its first 1 s flush timer while the 64 KiB writer buffer can still hold the header/first row. Add the early-process-death fixture from [the first-event flush audit](REBUILD_FIRST_EVENT_FLUSH_WINDOW_AUDIT_2026-12-30.md).
- [ ] Test queue/backpressure under resource pressure without inventing arbitrary product-side caps.
- [ ] Separate host JVM tests, Android instrumentation tests, original-APK device fixtures and controlled power-cut tests.
- [ ] Record which failures are recoverable, which artifacts remain and how the UI reports them.

**Current rebuild baseline checked 2026-12-31:** implementation-source HEAD is [`b9fa739`](https://github.com/Niko-Iwamura/sensorlogger/commit/b9fa7396043c0e4c99f6a0fc2e2fd06b7b2dbce8) on `rebuild-v3.1-parity`; [Android debug build + JVM tests #237](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52914974698) passed the pure-JVM checkpoint policy/deadline and DST/time-zone tests, and [#245](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52915516831) passed immutable session/segment model and in-memory ID/path idempotency tests; both uploaded debug APK artifacts. Since the older P0-A/P0-B audits, the rebuild has added a JVM-testable recording lifecycle/ownership coordinator, serialized event queue, producer-quiescence/finalization barrier, failure aggregation, explicit metadata/recovery state and atomic metadata replacement; it also now has a broad recording-specific host-JVM suite and sensor transformation tests. The latest sensor changes add rotation-vector Orientation, recording-relative Pedometer steps, relative Barometer altitude and Battery current conversion, plus remove Studies/Stories/Watch placeholders. Checkpoint schedule, session and segment identity foundations are isolated and are not wired to RecordingService or the persistent Records repository; production scheduler, writer rotation and catalogue/recovery integration remain absent. The rebuild still has no Android instrumentation suite. The older [P0-B inventory run #7](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52811771586) and [writer-close audit run #21](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52811771767) are historical source/probe snapshots, not current implementation status. Use [docs/IMPLEMENTATION_TODO.md](https://github.com/Niko-Iwamura/sensorlogger/blob/rebuild-v3.1-parity/docs/IMPLEMENTATION_TODO.md) for the live rebuild backlog. No original-app/device runtime fixture is claimed.

---

## 6. P1 — capture-source and algorithm runtime validation

### RT-05 — Sensors, Location and lifecycle

- [ ] Sensor-rate fixtures: maximum provider rate, standard selections, custom periods, mid-recording changes and unavailable sensors.
- [ ] Timestamp fixtures: event timestamp versus elapsed realtime/wall clock, sleep/resume and clock changes.
- [ ] Lifecycle fixtures: foreground/background, screen off, permission denial, process kill, service restart and normal stop.
- [ ] Location clean-install fallback and manually selected interval; measure provider callbacks separately from JS-admitted events and CSV rows.
- [ ] Change Location interval while recording; inspect fused/GPS/network re-registration and cadence.
- [ ] Validate fine/coarse/background Location permission differences and provider-disabled behavior.
- [ ] Exercise Location Prewarm permission denial, focus changes and watcher cleanup once its static contract is finished.

### RT-06 — Network and device-state adapters

- [ ] Network combinations: connected, disconnected, captive portal, VPN, Ethernet, Wi-Fi, cellular, Location off and permission denial.
- [ ] Validate recorded Wi-Fi fields and scan outcomes, including platform throttling/permission failures.
- [ ] Validate Bluetooth advertisements, configured peripherals, GATT lookup/device-info modes, decoder success/failure, disconnect and permission denial.
- [ ] Validate Activity state/confidence payloads and Brightness values against the original app.
- [ ] Confirm Battery polling and device-state cleanup under foreground/background transitions.

### RT-07 — Camera and Microphone

- [ ] Validate MediaRecorder and CameraView output, permissions and background execution.
- [ ] Test microphone temp-file move/unlink failure and inspect source/destination bytes and completion diagnostics.
- [ ] Test CSV-close failure while Microphone is active; inspect whether MediaRecorder keeps running and whether the temp file grows.
- [ ] Validate local Camera photo/video destinations and Skip Writing behavior.
- [ ] Exercise Images Flash Off/On/Auto, Video-On torch and Video Off/Auto behavior on actual hardware.
- [ ] Validate camera device/format/mode/FPS/depth changes and whether a session restart is required.

### RT-08 — Sensor Zoo and StepWindow algorithms

- [ ] Step-count fixtures at multiple actual sensor rates and at window/cooldown/minimum-amplitude/prominence boundaries.
- [ ] Deterministic vectors for each custom algorithm: NaN, missing optional magnetometer/gravity, zero vectors, invalid dt and reset paths.
- [ ] Verify missing AccelerometerUncalibrated behavior and calibrated-source fallback.
- [ ] Validate Compass edge vectors (north/east/west, all quadrants, zero vector, NaN and infinity) against original runtime before choosing preserve/correct behavior.
- [ ] Validate Sensor Zoo outputs and event ordering through recorded artifacts, including filters that replace or append values.

### RT-09 — Local Rule Engine and geofencing

- [ ] Test On Change and Every Time transition sequences.
- [ ] Test multi-source conditions with cached events under and over the 30-second freshness boundary.
- [ ] Verify periodic 60-second evaluation when no new sensor events arrive.
- [ ] Verify action ordering: sampling, tag, annotation, notification, tone, pause, resume and end.
- [ ] Validate notification and tone dispatch under Android notification/audio permissions and background/foreground transitions.
- [ ] Check rules.csv persistence versus live Console logging when Rules Logging is disabled.
- [ ] Test action collisions with manual stop, checkpoint, Microphone and lifecycle transitions.
- [ ] Test timezone/DST, geofence accuracy/provider loss and Bluetooth decoded-field input.
- [ ] Validate process-death behavior. MQTT-specific triggers and Study/account guards are excluded.

### RT-10 — Route Editor and linear referencing

- [ ] Exercise original-app GeoJSON imports against separate DocumentsProvider cases: positive `_size`, present-but-SQL-null `_size`, and absent `_size` column. Static expectations are already established: positive values become boxed `Long`; SQL-null remains nullable; an absent column reaches an unguarded `Cursor.isNull(-1)` path and may fail native asset construction. At runtime, record native asset construction, the actual JS `asset.size` value, visible too-large alert, parse result and final route state. Repeat after a label-point prompt has a selected index to confirm the slot-24 collision. Also test small/large files, invalid coordinates and genuine memory/storage failures. The generic nullable-Long-to-JS serializer remains a separate source question in P2.
- [ ] Exercise FeatureCollection, Feature, LineString, MultiLineString, Point and GeometryCollection, including flattened geometry order and malformed data.
- [ ] Validate mixed numeric/string labels, delimiters, CR/LF and spreadsheet-formula handling. Do not copy the original app's label-length limit.
- [ ] Confirm the original importer size-check state-slot defect only to guide an explicit rebuild correction; do not reproduce accidental rejection.
- [ ] Exercise Undo, reorder, drag, point-delete, Clear, save/discard and bundled sample replacement.
- [ ] Validate linear-reference interpolation, categorical labels, nearest-segment marker, distance/offset, route loops/ends, off-route GPS and stale/backwards timestamps.
- [ ] Test actual GPS projection and route-following behavior.

**Primary evidence:** [Route Editor and linear referencing](ROUTE_EDITOR_AND_LINEAR_REFERENCING_1.72.md), [Sensor Zoo catalogue](SENSOR_ZOO_FILTER_CATALOGUE_AND_CONFIGURATION_1.71_1.72.md), [StepWindow report](STEPWINDOW_CAPACITY_AND_FILTER_RING_BUFFER_1.72.md), [Rule Engine report](RULE_ENGINE_RUNTIME_AND_UI_1.72.md) and [geofence report](GEOFENCE_MAP_SELECTOR_AND_RULE_EVALUATION_1.72.md).

---

## 7. P1 — export output validation

Static routes, schemas, options and worker arguments are documented. Remaining work is exact output compatibility and runtime filesystem behavior.

- [ ] **Combined CSV:** exact bin edges, missing intervals, ties, multiple source rates, upsampling, annotations, mixed types, malformed/missing values, source enumeration order and output bytes.
- [ ] **ZIP/raw archive:** observe actual .zip.tmp/final path behavior; test existing-final collision, ZIP-creation failure, failed move, cleanup/retry, entry ordering, timestamps, hidden files, symlinks, empty directories and final naming. Do not conflate the separate .dir.tmp working directory or prepareZip helper.
- [ ] **Parquet-in-ZIP:** schema inference, text handling, empty/header-only/zero-byte input, mixed types, CSV fallback, Zstandard output and independent-reader compatibility.
- [ ] **SQLite:** SQL literal/identifier escaping, async statement completion ordering, empty files, mixed columns and independent database opening.
- [ ] **JSON:** empty/one-row/malformed CSV, special-field conversion and exact serialized output.
- [ ] **XLSX:** worksheet order/naming and results/metadata ordering for large exports. Do not reproduce the source app's 10,000-row cap.
- [ ] **KML:** malformed/missing Location.csv, invalid coordinates, encoding and XML escaping.
- [ ] For every format, include empty recordings, header-only files, quoted delimiters, nulls, mixed types, large files and media sidecars where relevant.

**Primary index:** [export format matrix](EXPORT_FORMAT_MATRIX_1.71_1.72.md), [export preferences and handoff](EXPORT_PREFERENCES_AND_HANDOFF_1.72.md), [ZIP temp/final closure proof](ZIP_TEMP_PATH_RAW_HBC_CLOSURE_PROOF_1.72.md).

---

## 8. P1 — Records, naming and screen parity

### Functional runtime/compatibility work

- [ ] Test Smart Name/cache fallback: cache hit/miss, no network, geocoder error, empty/invalid location and checkpoint timing.
- [ ] Test locale/timezone/DST-sensitive filename tokens.
- [ ] Test long Unicode tags, commas, quotes, CR/LF and actual serialization/round-trip in Tags and Rule Engine actions. Static evidence predicts a defective shared MAX_TAG_LENGTH guard; do not invent or impose a replacement product-side cap.
- [ ] Exercise delete/backup warnings, recursive nested-media removal and export-variant cleanup on device.
- [ ] Record each known original-app defect and make an explicit preserve-versus-correct decision.

Already statically documented: Records catalogue sorting/filtering, tag-filter AND semantics, stale-selection pruning, bulk actions, TagsScreen vocabulary/tri-state/add/remove behavior, rename/delete path mapping, all filename presets and Smart Name/cache code. Do not repeat those investigations without a concrete contradiction.

### UI inventory still to finish

The static inventory maps five tabs, 53 root routes, 13 All Settings groups and the major Logger, Records, Tags, Details, Sensor, Route Editor, Rule Engine and Export surfaces. This is not exhaustive visual parity.

- [ ] Capture remaining non-paywall dialogs: validation, cancel/confirm, empty states, destination picker, permission prompts and failure/error dialogs.
- [ ] Test navigation entry/return, header/system/gesture back, save/discard and state persistence. The export-child entry route is statically closed; the actual navigator-generated return action remains runtime/platform behavior.
- [ ] Capture visual geometry/screenshots for main and active-recording states.
- [ ] Cover missing hardware, denied permissions, empty data, process/lifecycle changes and active recording.
- [ ] Complete tap, long-press, drag, swipe and disabled-state behavior for the remaining local screens.
- [ ] Keep product/paywall, account and Study states excluded from implementation parity.

Already statically closed: major Records route/action inventory, Tags route contract, Map Selector/geofence contract, Route Editor contract, Logger active component inventory, ExportScreen/preference-worker contract and Sensor Zoo configuration route. Camera Lens and sensor-section reorder paths are also closed. The interaction/visual evidence above remains open.

---

## 9. P2 — evidence quality and research maintenance

- [x] Recheck the current `rebuild-v3.1-parity` head against the earlier P0-A source baseline; confirm whether Kotlin implementation files changed and reconcile the writer-close finding. See [the reproducible close/idempotence audit](REBUILD_WRITER_CLOSE_IDEMPOTENCE_AUDIT_2026-12-30.md).
- [x] Trace and retain the original 1.72 DocumentPicker `_size` path, including cross-package `m72`/`k72` helpers, nullable `Long` semantics, cache-copy behavior and a reproducible extraction workflow; [Actions run #204](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52810032812) passed extraction, assertions, artifact upload and evidence commits.
- [ ] Trace Expo Modules Kotlin `Record`/`Field` serialization from `k72`'s nullable `Long` getter to the JavaScript value. Determine whether a null is emitted as JS `null` or the property is omitted; do not infer the result from `DocumentInfo`/`k72` alone. If the generic bridge path cannot be recovered, record that limit explicitly and verify the actual value in the RT-10 provider fixtures.
- [ ] Verify source anchors in focused reports against checked-in trace output/APK evidence when touching those reports.
- [ ] Add exact HBC/Smali offsets where a conclusion currently relies only on a broad summary.
- [ ] Label source basis clearly: 1.72, 1.71 historical baseline or shared behavior.
- [x] Refresh [STATIC_COVERAGE_GAP_AUDIT_2026-12-29.md](STATIC_COVERAGE_GAP_AUDIT_2026-12-29.md) against current evidence and pin it to source snapshot `adea42415080e9c874105ccde5629a4bef20575e`; filename retained for link stability.
- [x] Reconcile the ST-01 native-bridge status in [ANALYSIS_STATUS.md](ANALYSIS_STATUS.md) with extracted Smali, the arm64 split library and the JNI disassembly. Runtime payload round-trip remains open.
- [x] Align the evidence index in [analysis README](README.md) with BLE, Interval Tone, export-route, beforeRemove, Settings-control, Zstandard JNI and DocumentPicker native-size reports.
- [ ] Fix stale indexes and broken cross-links when discovered.
- [ ] Keep decompiler uncertainty visible; pseudo-source line labels are navigation locators, not byte offsets or original JavaScript.
- [x] Update [ANALYSIS_STATUS.md](ANALYSIS_STATUS.md) for the ST-01 native JNI closure and ST-02–ST-06 static closures; runtime work remains open.
- [ ] Keep analysis commits separate from Kotlin rebuild implementation commits.
- [ ] Do not generate reports/Actions runs that merely repeat an already closed proof without a new assertion or source question.

**Not planned:** complete APK-wide 1.71/1.72 manifest/class/bundle/resource/native-library comparison. The focused export comparison is retained as historical evidence.

---

## 10. P3 — implementation-ready handoff

Complete after high-risk source questions and required validation are explicit.

- [ ] Consolidate focused reports into implementation contracts.
- [ ] Create a source-to-Kotlin responsibility map: pure Kotlin/JVM core, Android platform adapters and UI.
- [ ] Define canonical event, recording, metadata, segment, catalogue, filter and export models.
- [ ] Define timestamp clocks, units and conversion rules at every boundary.
- [ ] Define compatibility policy for CSV, Metadata.csv, sidecars, media and exports.
- [ ] List original quirks/bugs to preserve and defects intentionally corrected.
- [ ] Add acceptance criteria and tests for every in-scope feature.
- [ ] Make failure semantics, ownership, cancellation and recovery explicit.
- [ ] Mark a feature implementation-ready only when its source contract, failure semantics and unresolved risks are clear.

**Exit criterion:** another developer can implement an in-scope feature without inventing original-app behavior or relying on undocumented assumptions.

---

## 11. Recommended execution order

1. **Finish the static coverage audit:** all focused 1.72 Settings/control paths ST-01 through ST-06 are now STATIC CLOSED. Do not schedule more generic static searches. The remaining ST-01 clipboard payload round-trip is runtime compatibility work, not static analysis.
2. **RT-01 — start/admission/stop:** obtain a device trace of the normal LoggerScreen native-start boundary; test first-event admission, duplicate/immediate start, final batch, registration failure and stop cleanup.
3. **P0-A — writer ownership/serialization:** fix rejected-source writer leaks, producer quiescence and serialized stop before adding checkpoint complexity.
4. **RT-02 + P0-B — checkpoint/segment:** verify original output and implement writer-only rotation, catalogue identity and crash-safe segment transitions.
5. **RT-03 + P0-C — recovery/metadata:** validate original orphan discovery and Metadata.csv bytes; implement robust rebuild recovery and metadata lifecycle.
6. **RT-04 + P0-D — deterministic failures/crashes:** add host JVM and Android instrumentation coverage, plus original device fixtures. Keep power-cut claims separate.
7. **RT-05–RT-10:** validate adapters, media, algorithms, Route Editor, Rule Engine and geofencing.
8. **Export fixtures:** validate exact output for every supported format.
9. **Records/UI matrix:** finish non-paywall dialogs, device interactions and visual inventory.
10. **P3 handoff:** consolidate models, responsibility boundaries and acceptance tests.
11. **MCP/remote integrations:** only after local-only scope is complete.

This ordering prioritizes reliable recording and persistence over export polish and UI cosmetics. If a static gap uncovers a new data path that changes P0 architecture, update the relevant P0 contract before implementation.

---

## 12. Runtime fixture record template

For every original-app fixture, preserve:

| Field | Required information |
|---|---|
| App | Sensor Logger version and APK SHA-256 |
| Device | Model, Android version/build and relevant manufacturer changes |
| Permissions | Granted/denied state and Location/service settings |
| Configuration | Exact sensor rates, checkpoint mode, media options and relevant settings |
| Procedure | Reproducible actions and timing |
| Static expectation | What the 1.72 source evidence predicts |
| Observation | What actually happened on the original app |
| Artifacts | File inventory, sizes, hashes and relevant contents |
| Result | Match, mismatch, inconclusive or not reproducible |
| Follow-up | Spec change, new investigation or rebuild correction |

Never mark a runtime fixture complete from a static trace, plausible inference, lint run or expected result alone.
