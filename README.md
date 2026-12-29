# Sensor Logger — v3.1 parity rebuild

A native Kotlin + Android Views rebuild. The current implementation began as a UI and local-recording baseline for Sensor Logger 1.71; the active behavior target is Sensor Logger 1.72, as defined in [the feature skeleton](docs/FEATURE_SKELETON.md). This branch is an incomplete rebuild, not full parity. The app package is `com.zcode.sensorlogger`, not the original `com.kelvin.sensorapp`.

## Feature blueprint\n\nSee [docs/FEATURE_SKELETON.md](docs/FEATURE_SKELETON.md) for the local-only feature inventory, status of the current code, proposed module boundaries, data flow, integrity invariants, priorities and release gates.\n\n## UI structure

The five bottom tabs follow the reference app:

- **Logger** — seven groups: Inertial Sensors, Non-inertial Sensors, Vision, Watch, Other Sensors, Device Properties, and Bluetooth Beacons. Sensor rows expose a switch when the source is implemented, a preview/eye action, and a warning indicator when configuration requires attention. The gear and Start/End Recording controls remain pinned at the bottom.
- **View Sensor** — chart-first detail view with live values, Description, Important Notes, Setting Shortcuts, units, and a reference action.
- **All Settings** — a separate destination opened from the Logger gear. The settings hierarchy is represented; individual settings without their original backend are explicitly shown as unavailable.
- **Recordings** — Select, Cloud, WiFi, and Sort actions, timestamped recording folders, selection actions, a count footer, and recording details.
- **Studies** — As Participant / As Investigator modes. Cloud join/create actions are placeholders.
- **Stories** — Stories / Recordings modes and the reference-style empty states.
- **About** — app identity, version, Lord Kelvin quote, Customise, Upgrades, Resources, References, Support, and Info.

Root-interface channels are retained for rooted devices and appear within **Device Properties**, rather than introducing an eighth Logger section.

## Recording implementation

The currently implemented local sources are linear acceleration, gravity, gyroscope, orientation, magnetic field, compass, barometer, location, ambient light, step counter, battery level and temperature, screen brightness, and the optional root-interface channels. Camera, microphone, activity classification, watch transport, and Bluetooth beacon scanning remain unavailable placeholders.

The local recording service writes one CSV per enabled implemented source, plus `Tags.csv`, `Metadata.csv`, and `Manifest.csv`. Recording folders use local-time names in `yyyy-MM-dd_HH-mm-ss` format. Metadata stores the UTC epoch in milliseconds, UTC recording time, timezone, platform, and app version so sorting remains stable even if the device's timezone later changes. Sensor rows preserve Android's measurement timestamp by converting its monotonic event clock into Unix epoch nanoseconds; `seconds_elapsed` is measured from the recording start and can be negative for buffered samples received after the Start tap.

The service promotes itself to the foreground before initializing writers or sensor listeners. The service owns the active-recording state and finalizes writers when recording stops. On Android 14 and later, it declares the `specialUse` foreground-service type for continuous on-device sensor recording, adding the `location` type when location is selected. Android 10–13 use the applicable `dataSync` or `location` type fallback.

**Distribution note:** `specialUse` is intended for ongoing use cases that do not fit a more specific foreground-service category. Google Play distribution may require a foreground-service declaration and review; the manifest subtype describes the sensor-recording use case. Do not remove the subtype or relabel this work as data sync merely to bypass platform limits.

The app requests the Android 10+ Physical Activity permission when the Step Counter is selected, and requests location/notification permissions when needed.

## Exports

The recording detail screen exposes the original-style format picker for CSV in ZIP, JSON, Excel Sheets, KML, and SQLite. JSON is a flat array of sensor-tagged rows, grouped by source and sorted by measurement time. SQLite uses one table per sensor plus recording metadata. Excel Sheets writes one worksheet per source, splitting each at 10,000 rows. JSON, SQLite, KML, and Excel exports are streamed or processed in bounded chunks where practical; cached exports are keyed to the source recording and can be cleared from the Recordings footer.

Combined CSV export is not implemented. The original combines different sensor rates using configurable resampling, upsampling, and downsampling strategies; silently substituting a simplistic timestamp join would produce misleading data. The ZIP contains all files this rebuild actually records, but cannot include camera images or microphone audio because those sources are not implemented.

## Deliberate limitations

The following integrations are not implemented and are shown as disabled placeholders or explanatory actions: camera capture, microphone capture, activity recognition beyond the platform step counter, Wear OS transport, Bluetooth beacon scanning/decoding, cloud sync, WiFi sharing, studies backend, Stories cloud publishing, and several paid/reference subpages. A placeholder being visible does not mean that its data source is functional.

The rebuild is not a binary-compatible replacement for the original app. It has a different application ID, its own local recording format implementation, and no access to the original service's cloud account.

## Build

Requirements: JDK 17, Android SDK Platform 36, and Android Build Tools 35.0.0 (as configured in `app/build.gradle.kts`).

Linux/macOS:

```bash
./gradlew --no-daemon clean assembleDebug
```

Windows:

```powershell
.\gradlew.bat --no-daemon clean assembleDebug
```

The generated APK is at `app/build/outputs/apk/debug/app-debug.apk`. Always rebuild from the current source before installing; an APK already committed to this branch predates the fixes described above.

## Reference material

The repository's `UI_tree.txt` and `UI_LAYOUT_original.md` are earlier 1.71 UI snapshots. Use the v1.72 feature skeleton and the `inspect-original-apks` analysis reports for the active behavior target; do not assume an unverified 1.71 detail is unchanged in 1.72.
