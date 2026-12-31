# Sensor Logger — v3.1 native parity rebuild

A native Kotlin + Android Views rebuild targeting the local behavior of Sensor Logger 1.72. This is an incomplete rebuild, not a claim of full parity. The app package is `com.zcode.sensorlogger`, not the original `com.kelvin.sensorapp`.

## Current work boards

- **[Implementation TODO](docs/IMPLEMENTATION_TODO.md)** — authoritative, prioritized implementation plan for the 1.72 local rebuild.
- **[Feature skeleton](docs/FEATURE_SKELETON.md)** — target architecture, local feature inventory, domain boundaries and release gates.
- **[Original APK analysis](https://github.com/Niko-Iwamura/sensorlogger/tree/inspect-original-apks/analysis)** — source-derived behavior and separate original-app runtime validation.

`docs/PARITY_TODO.md` and `docs/ORIGINAL_*.md` are historical 1.71-era investigations. Use them only where behavior has been rechecked against the 1.72 APK.

## UI structure

The current bottom navigation has three top-level destinations:

- **Logger** — sensor groups, source selection, live preview, warning state and recording controls.
- **Recordings** — local catalogue, sorting, selection, tag filtering, details, export and deletion.
- **About** — app identity, version and remaining local information sections.

**View Sensor** and **All Settings** are child screens, not additional bottom-navigation tabs.

Studies, Stories, Watch (Wear OS) sensors and About's Upgrades, Support and Info sections are deliberately removed. Root-interface channels are optional diagnostics in Device Properties; they are not substitutes for normal Android Network, Wi-Fi or Bluetooth beacon sources.

## Recording implementation baseline

The foreground `RecordingService` owns the active recording. A JVM-testable lifecycle coordinator tracks writer ownership and session phases; accepted sensor, Location, polled, root-channel, annotation and flush work is serialized through an ordered event queue. Stop closes admission, stops producers, waits for poller/producer quiescence, drains accepted events, then flushes/closes writers and finalizes metadata/status. Cleanup failures are retained and can leave an explicit INCOMPLETE result.

The service creates one UTC-named session directory under app-private `filesDir`. It opens one CSV writer per selected implemented source and an `Annotation.csv` writer. It writes the initial `Metadata.csv` before source writers/producers start, then writes the final metadata snapshot after queue drain and writer close. Metadata replacement uses a sibling temporary file and same-directory atomic rename. The Records repository discovers immediate-child CSV candidates, applies explicit RECORDING/COMPLETED/INCOMPLETE/UNVERIFIED status, deduplicates roots and isolates per-directory load failures.

**Checkpointing and segments are not integrated.** A pure-JVM `CheckpointPolicy`/`CheckpointScheduleCalculator` now covers disabled/24-hour Relative defaults, monotonic session-anchored deadlines, local Time-of-Day boundaries, the ten-second guard and DST/time-zone cases; its tests passed in [CI #237](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52914974698). The current service still has one active output directory and one writer per selected source for the whole session. Immutable session/segment models and an in-memory ID/path idempotency index now exist as host-side foundations, but they are not connected to the persistent Records repository. Scheduler arm/cancel, persistent segment catalogue, ordered writer rotation, checkpoint metadata rewrite and Microphone continuation remain P0-B work. The original 1.72 checkpoint source contract is documented in the analysis branch; see [IMPLEMENTATION_TODO.md](docs/IMPLEMENTATION_TODO.md).

### Current source coverage and known differences

Implemented local paths include linear acceleration (the current **Accelerometer** descriptor still maps to `TYPE_LINEAR_ACCELERATION`), gravity, gyroscope, rotation-vector-based Orientation (quaternion plus Euler angles in radians), magnetic field, compass, barometer (pressure plus altitude relative to the first sample), Location, ambient light, Pedometer (steps relative to the first recording sample), battery (charging current converted to milliamps), battery temperature, brightness and optional root-interface channels.

The sensor transformations now have focused JVM tests, but original-output/device compatibility is not yet proven. In particular, Accelerometer versus Linear Acceleration mapping, Orientation frame/sign/order, Compass behavior, per-source field schemas and real sensor timestamps still need parity fixtures. Camera, Microphone, Activity, ordinary Network/Wi-Fi/BLE capture and several other visible sources remain unavailable or placeholders.

Recording-level tags, display name, duration and derived catalogue fields are currently stored in `.sensorlogger-local.json`. A compatible `Tags.csv` export-sidecar lifecycle is **not** implemented. The `RecordingService` KDoc has been corrected to state that tags remain in the local catalogue sidecar.

The writer converts Android monotonic measurement timestamps to Unix epoch nanoseconds and computes `seconds_elapsed` from the recording start anchor. This is a starting implementation; exact 1.72 output and Android failure behavior still need fixtures.

## Export implementation baseline

Current exporter functions exist for ZIP, JSON, SQLite, KML and Excel-compatible SpreadsheetML. The SpreadsheetML file currently uses a `.xls` extension; it is **not** a real `.xlsx` workbook.

Not implemented yet:

- Combined CSV with time-grid resampling and aggregation.
- Real XLSX workbook output.
- Parquet-in-ZIP, introduced by original Sensor Logger 1.72.
- The full local export queue, destination picker, filename preset/token behavior and output compatibility fixtures.

Parquet is an export-time conversion over completed recording files, not a live recording format. Its original 1.72 schema, precision, Zstandard settings, CSV fallback and sidecar/media preservation are documented in the analysis branch and broken into implementation tasks in [IMPLEMENTATION_TODO.md](docs/IMPLEMENTATION_TODO.md).

## Deliberate scope limits

The rebuild targets local capture, recording, processing, persistence, browsing and export. It does not implement cloud synchronization, MQTT/HTTP upload, remote sharing, accounts, subscription/Pro gates or Studies, Stories or Wear OS sensors.

Do not copy arbitrary product limits from the original app (tag/rule/annotation caps, premium-format restrictions or artificial text-length limits). Keep real Android permissions, API, hardware, process, filesystem and resource constraints.

## Build and tests

Requirements: JDK 17, Android SDK Platform 36 and Android Build Tools 35.0.0 (as configured in `app/build.gradle.kts`).

Linux/macOS:

```bash
./gradlew --no-daemon clean testDebugUnitTest assembleDebug
```

Windows:

```powershell
.\\gradlew.bat --no-daemon clean testDebugUnitTest assembleDebug
```

The generated APK is at `app/build/outputs/apk/debug/app-debug.apk`. Always build from the current source before installing; a committed APK may be stale.

The current branch has a broad host-JVM test suite and **no Android instrumentation (`androidTest`) suite yet**. The sensor-transform/scope-removal implementation is [`c1514c9`](https://github.com/Niko-Iwamura/sensorlogger/commit/c1514c96376fe520d514efdcd412f93651022b58); the isolated checkpoint schedule and session/segment model foundations are [`b2c3116`](https://github.com/Niko-Iwamura/sensorlogger/commit/b2c31160af8d8f1f29dc48f10743e763b3f4bf86) and [`b9fa739`](https://github.com/Niko-Iwamura/sensorlogger/commit/b9fa7396043c0e4c99f6a0fc2e2fd06b7b2dbce8). [Android debug build + JVM tests #237](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52914974698) passed the schedule/DST tests; [#245](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52915516831) passed the session/segment identity and in-memory idempotency tests. Both runs uploaded debug APK artifacts. The KDoc-only Tags.csv correction also passed [CI #239](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52915170699). CI proves buildability and host tests, not Android device capture, live checkpoint rotation, process-death recovery or exact output compatibility.

## Reference material

`UI_tree.txt` and `UI_LAYOUT_original.md` are earlier 1.71 UI snapshots. Use the 1.72 feature skeleton and the `inspect-original-apks` evidence reports for active behavior; do not assume an unverified 1.71 detail is unchanged in 1.72.
