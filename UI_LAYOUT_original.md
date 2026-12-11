# Sensor Logger (com.kelvin.sensorapp) 1.71 build 31459813: UI layout
Observed 2026-12-10, Android 8.1, 720x1440 screen, English, red theme.

## Global
- White background, red accent (titles, icons, active tab), dark slate row titles, grey subtitles.
- Header: large red title, optional text action on the right; back arrow on subpages.
- Section header: uppercase bold, thin dividers.
- Row: red icon | title + grey subtitle | control or arrow.
- Bottom tabs: Logger, Recordings, Studies, Stories, About.

## Logger
Row: icon | name/subtitle | warning triangle (if any) | switch | eye (preview).
Pinned above tabs: square grey gear button + wide orange "Start Recording".
- Inertial Sensors: Accelerometer
- Non-inertial Sensors: Location
- Vision: Camera
- Watch: Heart Rate, Wrist Motion, Location, Barometer, Magnetometer, Microphone ("Install WearOS App")
- Other Sensors: Audio & Level (microphone), Light, Activity
- Device Properties: Battery, Battery Temp, Brightness, Network, WiFi
- Bluetooth Beacons: Clear, Scan, All Nearby Devices
- Potential Configuration Issues: background location warning, Health Check link

## View Sensor (eye, checked on Accelerometer)
Icon + name, fullscreen button, live X/Y/Z line chart (x axis "Samples"), grey warning box,
Description, Important Notes, Setting Shortcuts (Change Sampling Frequency, Log Additional Data),
Units, reference link.

## Recordings
- Header action: Select. Toolbar: cloud, WiFi icons, sort ("Newest").
- Row: time + date, folder + name, duration, arrow. Footer: count, Clear Export Cache.
- Details: name, time, Rename, Tags, Export, Delete, Metadata, Annotation, WiFi, file count, Analysis Resources.

## Studies
Create / Join; toggle As Participant | As Investigator; empty state (icon, "Join a Study", info card).

## Stories
Create; toggle Stories | Recordings; empty state ("Tell Stories with Data", info card).

## About
- App name, version, Lord Kelvin quote, More Inspiration.
- Customise: Theme (10 color circles), App Icon, Language
- Upgrades: Subscribe, Sensor Logger Cloud
- Resources: What's New, Help Me!, Health Check, Resources
- References: Unit, Coordinate, Sampling, Deep Link, Skills, Sandbox, Sensor Zoo
- Support: Feedback. Info: website, Privacy, Terms, Logger Labs

## All Settings (gear)
Rows with arrow; some carry an "Off" badge. Subpages are titled "Settings" or by name.
- Recording Workflow: Confirm Before Ending (switch), Smart Name (switch; Default/Street/City),
  Keep Awake (Off/On/On & Dim/On & Black), Proximity Lock, Workflow [Paid] (Classic/Integrated),
  Cache Names, Audio Indicator (tones, Soft/Sharp/Double, interval 10s/1m/30m/Custom),
  Checkpoint (1h/3h/12h/24h; Relative/Time of Day), Reset to Defaults
- Rule Engine: switch, Help & Tips, Examples & Gallery, Advanced, empty state, Add Rule
- Data Streaming: HTTP Push, MQTT, Stream, Meshtastic
- Sensor Configuration:
  - Microphone quality [Paid]: Lossy/Lossless/Loudness Only
  - Location cloaking: Precise/0.001°/0.1°/Drop
  - Bluetooth: scan 2/4/10/15 s, RSSI No Limit/-70/-60, info lookup Off/During Scan/Always, Decode Values
  - Uncalibrated: Both/Calibrated/Uncalibrated; Additional Location Data (switch)
  - Camera: Front/Rear, Flash, Quality (Lowest..High), Images/Video/Snapshot, FPS 30/60
- Standardisation: Standardise Units & Frames (switch)
- Sensor Zoo: Orientation (AHRS), Step Counter, Compass, Location
- Sampling Frequencies: IMU Max/100/20 Hz/Custom; Barometer and Location Max/1s/10s/Custom;
  Camera interval; Bluetooth; Contribute Anonymously (switch)
- Timestamps [Paid]: Human Readable, Device Clock or NTP, NTP URL, Fetch NTP
- Sensor Sections: drag to reorder
- Annotations: draggable presets, Add Preset
- Device Settings: Inline Preview, Preview History (Short/Medium/Long), Start on Boot,
  Custom Bluetooth Decoders (Add Decoder)
- Language: full-width buttons, selected one filled (English, Español, 简体中文, 繁體中文,
  日本語, Deutsch, Français, Português, 한국어, हिन्दी, list continues)
- Export, Share & Restore: explanation, Copy Deep Link, Restore from Clipboard, QR code, save image button

## Not explored
Active recording screen, About subpages, Create/Join and Create Story flows, rule editor,
streaming subpages, other sensors' View Sensor pages, dialogs.

## Rebuild (com.zcode.sensorlogger 3.1) differences seen
- No eye button on rows (tapping a row opens the sensor page).
- No pinned gear + Start Recording bar (gear is in the header, record button is below the list).
- Sensor page shows numeric readings, not a chart.
- Different section names and a "Root Interface" section.

## Galaxy S21 check (SM-G991B, Android 15, 1080x2400, same app 1.71)
- Same layout: header, rows, pinned gear + Start Recording, five tabs.
- Logger shows more sensors: Gravity, Gyroscope, Orientation, Magnetometer, Compass, Barometer.
- Start Recording is green (orange on the DRA-LX5, where a Location warning was shown).
- Accelerometer is true linear acceleration (no "lacks the sensors" warning box).
- View Sensor content runs behind the translucent navigation bar.
- Developer "Pointer location" overlay is on and covers the top of the header in screenshots.
- A com.kelvin.sensorapp.compat package is also installed (not explored).

## Full Logger list on the S21 (name: subtitle)
- Inertial Sensors: Accelerometer (Linear Acceleration), Gravity (Gravity Vector), Gyroscope (Rotation Rate), Orientation (Device Orientation)
- Non-inertial Sensors: Magnetometer (Magnetic Field), Compass (Magnetic Bearing), Barometer (Altitude & Pressure), Location (GPS Coordinates)
- Vision: Camera (Images or Video)
- Watch (Install WearOS App): Heart Rate, Wrist Motion, Location, Barometer, Magnetometer, Microphone
- Other Sensors: Microphone (Audio & Level), Light (Ambient Brightness), Pedometer (Step Count), Activity (Walk, Run, Drive)
- Device Properties: Battery (Battery Level), Battery Temp (Battery Temperature), Brightness (Screen Brightness), Network (Type & Quality), WiFi (Nearby Networks)
- Bluetooth Beacons [Clear] [Scan]: Bluetooth (All Nearby Devices), "Tap to scan for individual devices"

## Recording > Export (observed 2026-12-11)
Header: back, "Export", Help. Pinned button: Export Recording.
- File Format (radio): CSV in Zip (default; one CSV per sensor), JSON (single file, no audio/images),
  Combined CSV [Paid] (Resample 1s, Downsample avg & mode, Upsample null), Excel .xlsx [Paid]
  (max 10K rows per sensor), KML [Paid] (location only), SQLite [Paid] (table per sensor, metadata, tags).
- Naming Pattern [Paid]: Name+Local, Name+UTC (selected), Name+UTC+Device, Name+UTC+Platform,
  Name+Epoch, Local+Name, UTC+Name.
- Not checked: anything below the naming list, Combined CSV sub-options.

## Export formats wanted: CSV Zip, JSON, SQLite (original output observed 2026-12-11)
- File name: UTC start time, e.g. 2026-12-10_06-14-37.zip / .json
- Zip: one CSV per sensor plus Metadata.csv and Annotation.csv (empty file when unused).
- Sensor CSV starts: time (epoch ns), seconds_elapsed, then sensor columns.
  WiFi: level,capabilities,frequency,BSSID,SSID
- Metadata.csv header: version,device name,recording epoch time,recording time,recording timezone,
  platform,appVersion,device id,sensors,sampleRateMs,standardisation,platform version (version = 3)
- JSON: one flat array; each row has "sensor" plus that CSV's columns, all values as strings;
  Metadata is a row too.
- SQLite: paid in the original, not observed.
