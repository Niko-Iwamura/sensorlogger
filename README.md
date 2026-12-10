# Sensor Logger — parity rebuild

Kotlin + View-based UI with Material Components 3, coroutines — the same stack
as the reference app (`CardNest Offline` sample: Kotlin 1.9, classic Views,
no Compose, no native code). minSdk 24 / targetSdk 36, matching the original
Sensor Logger 1.71 manifest. One APK runs on ARMv7 (32-bit) and ARM64 alike.

## What is implemented (parity core loop + navigation)
- Five-tab shell with stack navigation: Logger / Recordings / Studies /
  Stories / About, and child screens pushed on top of the tab root like
  the original's native stack navigator (View Sensor, recording Details,
  Console, Health Check), with slide-in transitions and the tab bar kept
  visible underneath.
- Logger: the sensor checklist grouped into sections like the original
  (Sensors / Log Additional Data / Root Interface), switches, live values
  with a Waiting-for-Data state, sampling-rate presets, the big record
  button with the original's pre-flight alerts ("No Sensors Enabled",
  "Are you sure you want to end this recording session?"), the battery
  warning on Fastest, the annotation pencil (presets + custom, rows land
  in Tags.csv) and the settings gear.
- Recording foreground service: partial wake lock, notification with
  elapsed time and stop action, location FGS type when Location is logged.
- Recording via the root interface: the Root Interface section of the
  checklist (visible only when a su binary exists) offers Cellular
  (dumpsys telephony.registry), Wi-Fi (/proc/net/wireless + wpa_cli),
  Bluetooth (dumpsys bluetooth_manager) and Thermal (sysfs zones)
  channels; each is sampled through `su` every 2 s on a background poll
  thread and writes its own CSV (CellularRadio.csv, WifiRadio.csv,
  BluetoothRadio.csv, Thermal.csv) exactly like any other sensor. A
  denied su grant drops the root writers with a toast, non-root installs
  just don't show the section.
- Data format parity: folder per recording named by UTC start time
  (yyyy-MM-dd_HH-mm-ss), one CSV per sensor with header
  time,seconds_elapsed,<fields>, plus Metadata.csv, Manifest.csv,
  Tags.csv (timestamped annotations).
- Recordings tab: six sort orders, "Showing X of Y Recordings" footer,
  details screen (file list, rename via Metadata.csv display name,
  delete, export), multi-select with bulk delete and bulk export.
- Exports (free-tier formats of the original): Zipped CSV and JSON,
  cached and reused, shared via the system share sheet.
- Studies tab: As Participant / As Investigator, join by eight-digit
  code or QR — cloud flows explain themselves (no backend in rebuild).
- Stories tab: the original's intro, template gallery and upload card.
- About tab as the original's settings list: Customise (Theme
  Light/Dark/System, Language), Root Interface (Console, Root status),
  Support (Help Me!, Health Check, What's New, Feedback), Resources
  (Skills, website), Info (Privacy, Terms, Rebuild Info, Version Build).
- Console screen: su diagnostics (cellular / Wi-Fi / Bluetooth /
  properties) — the "diag" view of the root interface.
- Health Check screen: background location, notifications, storage,
  battery, sensors and root access with Granted / Warning statuses.

## Not yet in the rebuild
Studies and Stories cloud flows, microphone, camera, rule engine, plots,
sensor zoo, Bluetooth beacons, the other four export formats (Combined
CSV, Excel, KML, SQLite — paid tier in the original).

## Build
Android Studio, or from the command line:

    gradle assembleDebug

JDK 17 required; Android SDK with platforms;android-36.
Point local.properties at your SDK if needed.
