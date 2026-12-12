# Sensor Logger 1.71 → 3.1 parity TODO

**Target branch:** rebuild-v3.1-parity  
**Reference:** Sensor Logger 1.71 (com.kelvin.sensorapp)  
**Rebuild:** Kotlin / Android Views (com.zcode.sensorlogger)  
**Scope:** local sensor acquisition, processing, recording, persistence, browsing and export. MQTT, HTTP streaming, cloud sync, studies/stories backends, QR/deep-link collaboration and external sharing are excluded. Android's system document picker is in scope for local save.

This is an implementation checklist, not a claim that the listed behavior is already present. Items marked **partial** have code, but still differ from the original or lack verification.

## Evidence rules

- **[H]** Directly visible in original bundle/UI/resource data.
- **[M]** Reconstructed control flow; validate before exact parity claims.
- **[L]** Name/UI lead only; do not implement from the label alone.
- Use the archived HBC99 pseudo-source and HASM together. The decompiler can lose class-constructor bodies; HASM wins when the two disagree.
- The dump-*, hermes-*, and xref-* JSON/text outputs with exit code 4 and empty payloads are failed tool outputs, not evidence.

Reference documents in the inspect-original-apks branch / Архив (2).7z evidence package:
- FILTERS_ORIGINAL.md — thirteen filter groups and their locations/defaults.
- deep-dive-session8-filters-impl-2026-12-12.md — AHRS, step counter, route projection and aggregation corrections.
- deep-dive-session4-2026-12-12.md — Metadata.csv, UTC folder, Annotation.csv, checkpoint rotation.
- deep-dive-session5-2026-12-12.md — aggregation export boundary, standardisation units and TotalAcceleration.
- deep-dive-session7-rules-2026-12-12.md — Rule Engine schema, conditions, actions, logging and gallery templates.
- ORIGINAL_APK_FINDINGS.md — earlier acquisition / local catalogue notes.

## P0 — Recording integrity and file-format parity

- [x] **[H] Write the original Metadata.csv schema.** New recordings now use the version-3 two-row/twelve-field schema with UTC folder time and no trailing newline. Local catalogue data is kept separately in .sensorlogger-local.json. The reader retains compatibility with earlier key/value recordings.
- [x] **[H] Use the original private recording layout.** New recordings now go directly under app-private files/<UTC YYYY-MM-DD_HH-mm-ss>/. The repository also scans the prior external-files/Recordings location so earlier rebuild data remains visible.
- [x] **[H] Separate the annotation event stream.** RecordingService now creates Annotation.csv on every recording with time,seconds_elapsed,text,millisecond_press_duration; the current manual annotation action writes the event text and a zero press-duration value.
- [x] **[H] Implement recording-level tags independently.** Recording-level tags are stored in the local sidecar, deduplicated and editable from recording Details; the Recordings tab can filter by tag. These are separate from Annotation.csv.
- [x] **[H] Stop swallowing storage failures.** RecordingWriter retains the first write/flush/close IOException. RecordingService checks on its periodic flush, stops the session and attempts to write RECORDING_INCOMPLETE.txt; the original failure is also retained in RecordingState.outputError.
- [ ] **[H/M] Implement checkpoint rotation.** 1 h / 3 h / 12 h / 24 h presets and Relative / Time of Day modes. Close active per-sensor streams and start NNN - <date or name>/ segment folders. Verify exact schedule boundaries against the original.
- [ ] **[M] Implement incomplete-recording discovery and recovery.** Trace recoverMissingRecordings and checkpoint metadata before asserting crash-recovery guarantees. Recover only files whose structure/metadata validates; never silently mark partial data as complete.
- [ ] **[H] Validate timestamp contract.** CSV time is epoch nanoseconds; seconds_elapsed is relative to recording start. The service calibrates monotonic time against UTC and uses monotonic sensor/location timestamps; add fixture tests for drift and cross-source alignment.

## P1 — Acquisition and sensor configuration

- [ ] **[H] Complete per-sensor sample periods end-to-end.** Hardware and Location streams now have independent stored periods and 5%-early throttling; Compass can inherit the Magnetometer driver period. Add the original per-sensor Max / preset / Custom UI and finish polled/root source scheduling. A global Android delay selector is not a substitute.
- [ ] **[H] Verify and complete original defaults.** Hardware / Location defaults and the poller periods are only partly wired; validate every stream against the original defaults: inertial ~100 Hz; Barometer, Location, Light and Activity Max (0 ms); Battery, Battery Temp, Brightness and Bluetooth 1000 ms; Network 2000 ms; WiFi 40000 ms. Do not confuse the native 20 ms event flush interval with sensor sampling.
- [ ] **[H] TotalAcceleration companion.** When linear acceleration and gravity are available, record their vector sum in TotalAcceleration.csv. Distinguish this OS-derived stream from Sensor Zoo's AHRS-derived User Acceleration. Surface the original warning when linear acceleration is unavailable.
- [ ] **[H] Separate location streams.** Preserve default/fused location behavior and the optional additional LocationGps / LocationNetwork streams. The current implementation sends GPS and network provider callbacks into one Location.csv.
- [ ] **[H] Implement Network and WiFi acquisition.** Network fields: type enum, connectivity flags, strength 0–100, SSID/BSSID, frequency in MHz, cellular generation and carrier; 2 Hz. WiFi scan rows: level, capabilities, frequency, BSSID, SSID; 40 s cadence. Respect Android permissions and scan throttling.
- [ ] **[H/M] Implement Bluetooth decode and RSSI selection.** Add the Decode Values option (on by default) and RSSI threshold (> -70 dBm default). Verify native/runtime behavior where the APK bundle only exposes the option or event shape.
- [ ] **[H] Expand device sensor coverage.** Include uncalibrated streams, game/geomagnetic orientation, activity, hinge and other applicable Android sources where available. Hardware availability must be explicit, not represented as a falsely available sensor.

## P1 — Processing and filters

- [x] **[H] Location cloaking.** Precise (off), To 0.001°, To 0.1°, and Drop are selectable; transforms are applied before writing. Rounding matches JavaScript Math.round, including negative half-step behavior.
- [x] **[H] System Compass bearing transform.** Compass now derives from TYPE_MAGNETIC_FIELD using the original x/y magnetic bearing formula and remains distinct from the optional tilt-compensated Sensor Zoo compass.
- [ ] **[H/M] Standardise Units & Frames.** Implement native-equivalent conversions: watch accel/gravity in g → m/s² (×9.80665), watch pressure kPa → mbar (×10), and the documented quaternion convention. Do not infer this from the identity JS hook.
- [ ] **[H] Sensor Zoo AHRS family.** Implement Complementary, Madgwick, Mahony, EKF and VQF with the recovered constructor defaults and shared math. Keep the 10-input update contract, quaternion normalization, magnetometer gate (10–200 µT), and 9.807 / 9.81 / 9.80665 constant distinctions where observed.
- [ ] **[M] EKF details.** Validate init covariance and Kalman update masks against HASM before claiming numeric parity. Preserve the recovered adaptive measurement-noise behavior.
- [ ] **[H/M] VQF.** Prefer the reference implementation corresponding to Laidig & Seel 2023 / VQF JS v1.1; verify state mapping and output parity against original exports.
- [ ] **[H] Step counters.** Implement AdaptiveStepCounter and WindowedPeakStepCounter with recovered window, cooldown, amplitude/prominence and warm-up behavior. Verify WindowedPeak neighbor comparison order.
- [ ] **[H/M] Tilt-compensated compass.** Implement Basic Bearing default and smoothing parameter; validate the tilt compensation math and magnetic reference.
- [ ] **[H/M] RoutePositionFilter.** Parse GeoJSON route lines and marker points; nearest-segment projection in local metric coordinates, cumulative along-track distance and marker interpolation; enforce max offset / speed gates.
- [ ] **[H] Complete JS sample throttle coverage.** Hardware sensor streams now use independent per-stream 5%-early throttling and a shared physical sensor registration. Extend/verify the same contract for location, polled and future JS-originated streams; keep it distinct from native sampling and the native flush interval.
- [ ] **[H/M] Combined CSV aggregation.** Implement left-closed bins [t, t + interval); intervals 0.01 s / 0.1 s / 1 s / 10 s / 1 min / 10 min; numeric avg / median / min / max; absolute-before-downsampling yes/no; categorical mode / first / last; upsampling null / forward-fill. Native original implementation is not present in the JS bundle, so byte-level parity must be measured against original exports.

## P1 — Local catalogue and recording workflow

- [x] **[H] Recording-level tags.** Tag arrays are persisted independently, duplicate tags are ignored, tags are editable from Details and the Recordings list supports tag filtering.
- [ ] **[H] Annotations.** Support presets, custom text, press duration, empty/bookmark rows, pending annotations if needed, and automatic orientation-reset annotation. Store rows in Annotation.csv.
- [x] **[H] Recording names (basic).** Rename writes the local sidecar without changing the UTC directory or original Metadata.csv; comma and newline characters are normalized. The original 20-value smart-name history is still outstanding.
- [ ] **[H] Recording list.** Keep all six sort modes (newest, oldest, longest, shortest, name A–Z, name Z–A); include local tag filter, stable duration calculation and correct size across segment subfolders.
- [ ] **[H/M] Sensor section order.** Persist user order locally and restore it in the Logger.
- [ ] **[H/M] Device controls.** Implement Keep Awake (Off / On / On & Dim / On & Black), Proximity Lock, Start on Boot and preview-history length (50 / 100 / 200), subject to Android background/permission restrictions.

## P1 — Export and reopen

- [ ] **[H] Add combined CSV export.** This is the original format that performs resampling/aggregation. It is currently missing from the rebuild.
- [x] **[H] Preserve source ZIP bytes.** ZIP export now copies the original Metadata.csv and all recording files unchanged, excluding only rebuild-private .sensorlogger-local.json and the rebuild-generated Manifest.csv.
- [ ] **[H] Save locally through SAF.** Replace the current ACTION_SEND chooser path with ACTION_CREATE_DOCUMENT / a local destination flow. External sharing integrations are outside scope.
- [x] **[H] Correct original Metadata.csv export.** Version-3 metadata exports preserve the stored sensor names, sample periods, timezone and device fields directly; legacy key/value files use a separate compatibility path.
- [ ] **[H/M] Reopen and verify exports.** Validate CSV / JSON / SQLite / XLSX / KML / ZIP contents against original recordings; test large recordings and nested checkpoint directories.
- [ ] **[H] Fix KML source selection.** Handle the canonical location stream(s), not only the current single Location.csv assumption.

## P2 — Local Rule Engine

- [ ] **[H/M] Recover the local rule subset.** Sensor, geofence, duration, time and weekday conditions; thresholds / operators; trigger rate limits; tag and annotation actions; Rules.csv logging and optional recording history.
- [ ] **[H] Exclude remote actions.** Do not implement MQTT or HTTP stream actions. Bluetooth-dependent conditions remain optional and must be permission-gated.
- [ ] **[M] Validate action order and edge semantics.** Use session-7 pseudo-source/HASM anchors and original sample presets; do not copy gallery templates without checking their references.

## P2 — Settings and UX completeness

- [ ] Replace the current settings_not_implemented dialogs with functioning screens for sampling, standardisation, Sensor Zoo, timestamps, annotations, sensor sections, device settings and export/aggregation.
- [ ] Keep cloud/WiFi service entry points visibly unavailable or remove them; do not present non-functional remote workflows as local features.
- [ ] Preserve the five-tab hierarchy and expose permission / unavailable-hardware states accurately.

## P0 — Verification and release gates

- [ ] Add JVM tests for CSV quoting, Metadata.csv exact bytes, UTC naming, timestamp conversion, sampling-period mapping, aggregation bins, route projection and sensor-filter math. **Partial:** JUnit is configured and LocationCloaking has deterministic edge-case tests.
- [ ] Add instrumentation tests for sensor permission denial, service start/stop, process death, checkpoint recovery and SAF document save.
- [ ] Add fixture-based parity tests using original 1.71 recordings / exports. Record expected-vs-actual diffs; do not call a feature parity-complete based only on build success.
- [ ] Verify on a physical Android device with sensors and on a restricted device/emulator where sensors / permissions are missing.
- [ ] Run ./gradlew clean testDebugUnitTest assembleDebug and the instrumentation suite; publish test reports and APK artifacts.

## Current implementation snapshot (reviewed against rebuild-v3.1-parity)

| Area | State | Code review note |
|---|---|---|
| Foreground recording service | Partial | Starts/stops; detects and marks writer failures; not yet segmented or recoverable. |
| SensorEvent capture | Partial | Per-sensor hardware throttling and shared Compass/Magnetometer fan-out are implemented; custom-rate UI, other event families and fixture parity remain. |
| Location | Gap | GPS and network providers merged into one stream. |
| Polled device sensors | Partial | Battery, temperature and brightness; brightness is now normalized to 0–1, while full source/units and per-sensor scheduling still need parity checks. |
| Metadata.csv | Partial | New recordings write v3 layout; repository/export readers understand v3 plus prior rebuild key/value files. Device ID is intentionally blank pending caller provenance; no byte-fixture parity test yet. |
| Annotation | Partial | Annotation.csv is created and used; manual UI annotations currently carry zero press duration. Pending/bookmark and automatic sources remain. |
| Recording-level tags | Implemented | Sidecar storage, deduplication, editing and list filtering are wired. |
| Recording catalogue | Partial | Six sort modes, sidecar-backed rename/tags, tag filter and recursive file sizes; original smart-name history and full duration recovery remain. |
| Checkpoint / recovery | Gap | No rotation or validated crash recovery. |
| Sensor Zoo / filters | Gap | No processing package present in the branch tree. |
| Aggregation / combined CSV | Gap | No combined CSV aggregation export. |
| Other export formats | Partial | ZIP preserves recording source files; JSON/SQLite/SpreadsheetML parse v3 metadata. Combined CSV and SAF destination saving remain absent. |
| Local save | Gap | Export uses ACTION_SEND chooser rather than SAF destination. |
| Settings | Gap | Most setting rows still display not-implemented dialogs. |
| Tests | Partial | JVM tests now cover coordinate cloaking; more core/parity fixtures and instrumentation tests remain. |

## Suggested execution order

1. Close P0 file correctness and silent-write-loss risks first.
2. Finish acquisition and sensor identity/period semantics.
3. Build the processing layer as pure Kotlin modules with deterministic JVM tests.
4. Implement catalogue, annotation, checkpoint and recovery.
5. Add combined export / SAF save / reopen validation.
6. Implement local-only Rule Engine subset and complete settings screens.
7. Run physical-device parity checks and publish a measured gap report.
