# Sensor Logger — v3.1 parity rebuild

A Kotlin + Android Views rebuild of Sensor Logger 1.71's primary UI and local recording workflow. The app package is `com.zcode.sensorlogger`; it is not the original `com.kelvin.sensorapp` package and does not include every original cloud or sensor integration.

## UI structure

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

The local recording service writes one CSV per enabled implemented source, plus `Tags.csv`, `Metadata.csv`, and `Manifest.csv`. Recording folders use local-time names in `yyyy-MM-dd_HH-mm-ss` format. Metadata stores the exact UTC epoch, UTC recording time, and recording timezone so sorting remains stable even if the device's timezone later changes. Hardware sensor event values are recorded in Android's documented `x,y,z` order; Orientation uses `azimuth,pitch,roll`.

The service promotes itself to the foreground before initializing writers or sensor listeners. The service owns the active-recording state and finalizes writers when recording stops. On Android 14 and later, it declares the `specialUse` foreground-service type for continuous on-device sensor recording, adding the `location` type when location is selected. Android 10–13 use the applicable `dataSync` or `location` type fallback.

**Distribution note:** `specialUse` is intended for ongoing use cases that do not fit a more specific foreground-service category. Google Play distribution may require a foreground-service declaration and review; the manifest subtype describes the sensor-recording use case. Do not remove the subtype or relabel this work as data sync merely to bypass platform limits.

The app requests the Android 10+ Physical Activity permission when the Step Counter is selected, and requests location/notification permissions when needed.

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

The repository's `UI_tree.txt` and `UI_LAYOUT_original.md` document the observed Sensor Logger 1.71 hierarchy and screen structure. This rebuild aims for UI-tree parity while keeping unavailable integrations visibly non-functional rather than fabricating backend behaviour.
