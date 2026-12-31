# Sensor Logger — v3.1 native parity rebuild

A native Kotlin + Android Views rebuild. The implementation began as a UI/local-recording baseline for Sensor Logger 1.71; the active behavior target is Sensor Logger 1.72. This branch is an incomplete rebuild, not full parity. The app package is `com.zcode.sensorlogger`, not the original `com.kelvin.sensorapp`.

## Current work boards

- **[Implementation TODO](docs/IMPLEMENTATION_TODO.md)** — authoritative, prioritized implementation plan for the 1.72 local rebuild.
- **[Feature skeleton](docs/FEATURE_SKELETON.md)** — target architecture, local feature inventory, domain boundaries and release gates.
- **[Original APK analysis](https://github.com/Niko-Iwamura/sensorlogger/tree/inspect-original-apks/analysis)** — source-derived behavior and separate original-app runtime validation.

`docs/PARITY_TODO.md` and `docs/ORIGINAL_*.md` are historical 1.71-era investigations. Use them as supporting evidence only where behavior has been rechecked against the 1.72 APK; do not treat their unchecked boxes as the current implementation priority.

## UI structure

The current app shell contains the three top-level tabs:

- **Logger** — seven sensor groups, selection switches, live preview/eye actions, warning state, settings gear and Start/End Recording controls.
- **View Sensor** — chart-first sensor detail with live values, units and reference information.
- **All Settings** — a represented settings hierarchy; most controls still need their local backend.
- **Recordings** — local recording list, sorting, selection, tag filtering, details, export and deletion.
- **About** — app identity, version and customise, resources and references sections.

Studies, Stories, Watch (Wear OS) sensors and the About screen's Upgrades, Support and Info sections are deliberately removed.

Root-interface channels are optional diagnostics in Device Properties. They are not substitutes for normal Android Network, Wi-Fi or Bluetooth beacon sources.

## Recording implementation baseline

Implemented local source paths currently include linear acceleration (the current Accelerometer descriptor uses `TYPE_LINEAR_ACCELERATION`), gravity, gyroscope, legacy orientation, magnetic field, compass, barometer, location, ambient light, step counter, battery, battery temperature, brightness and optional root-interface channels. Several of these still differ from the original 1.72 schema or transformation contract; see the [implementation TODO](docs/IMPLEMENTATION_TODO.md).

The current service creates a UTC `yyyy-MM-dd_HH-mm-ss` directory under app-private `filesDir`. It opens one CSV writer per selected implemented source and creates `Annotation.csv`. On stop it writes `Metadata.csv` and `Manifest.csv`. Recording-level tags, display name, duration and derived catalogue fields are currently stored in `.sensorlogger-local.json`.

**Important current limitations:** Metadata.csv is written at stop rather than at recording start; orphan discovery requires Metadata.csv; the first row is not guaranteed to be flushed before the first one-second flush callback; writer ownership/stop serialization is not yet safe; checkpoints and segments are not implemented. The current service does **not** create `Tags.csv`, despite an older service comment and previous README wording. A compatible Tags.csv export-sidecar lifecycle remains to be implemented.

The writer converts Android monotonic measurement timestamps to Unix epoch nanoseconds and computes `seconds_elapsed` from the recording start anchor. This is a starting implementation, not yet validated for exact 1.72 output or failure behavior.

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

Camera, microphone, activity classification, ordinary Wi-Fi scanning, Network.csv, Bluetooth beacon scanning/decoding, Sensor Zoo, Rule Engine and route editing are not all implemented yet. A visible screen or menu item does not mean its data source or backend works.

Do not copy arbitrary product limits from the original app (tag/rule/annotation caps, premium-format restrictions or artificial text-length limits). Keep real Android permissions, API, hardware, process, storage and resource constraints.

## Build and tests

Requirements: JDK 17, Android SDK Platform 36 and Android Build Tools 35.0.0 (as configured in `app/build.gradle.kts`).

Linux/macOS:

```bash
./gradlew --no-daemon clean testDebugUnitTest assembleDebug
```

Windows:

```powershell
.\gradlew.bat --no-daemon clean testDebugUnitTest assembleDebug
```

The generated APK is at `app/build/outputs/apk/debug/app-debug.apk`. Always build from the current source before installing; a committed APK may be stale.

The current tree has one JVM test class (five Location Cloaking tests) and no Android instrumentation suite. [Android debug build #162](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52471438406) passed the build and current unit-test task, but does not validate recording integrity or device behavior.

## Reference material

`UI_tree.txt` and `UI_LAYOUT_original.md` are earlier 1.71 UI snapshots. Use the 1.72 feature skeleton and the `inspect-original-apks` evidence reports for active behavior; do not assume an unverified 1.71 detail is unchanged in 1.72.
