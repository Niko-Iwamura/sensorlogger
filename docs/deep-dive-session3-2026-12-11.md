# Original Sensor Logger 1.71 — deep dive session 3 (2026-12-11)

Third-pass behavior recovery from the Hermes (HBC99) pseudo-source
(`original-app-pseudo.js`, 1,549,052 lines). This pass closed the remaining
P1/P2 gaps from `ORIGINAL_APK_FINDINGS.md`: the **Sensor Zoo** filter
architecture (the "Logger filter menu"), the exact location-precision option
values, and the resampling/aggregation semantics. Line numbers are anchors
into that pseudo-source file.

Confidence marks: [H] explicit in bundle (strings, object literals, arithmetic)
/ [M] reconstructed control flow / [L] name-only lead.

## 1. Sensor Zoo — what it is and where it lives [H]

Sensor Zoo is the original's **standardised per-sensor processing/filter
layer**. It is a first-class settings surface, not a hidden internal:

- Settings navigation registry includes a `sensorZoo` section between
  `standardisation` and `samplingFrequencies` (pseudo.js:565241).
- A screen component named **'Sensor Zoo'** with title exists
  (pseudo.js:222149-222154).
- Settings-store keys: `zooOrientation`, `zooStepCounter`, `zooCompass`,
  `zooLocation`, `zooSystemBackup` (pseudo.js:575507; getter/setter pairs
  e.g. `getZooSystemBackup` at 573935). `zooSystemBackup` backs up the Zoo
  configuration (import/export with validation, see §6).
- Standardisation subtitle cross-sells it: "…To also standardise data
  processing algorithms and filters, check out Sensor Zoo." Strings also
  confirm Zoo config can be shared as a link and reset ("Invalid Sensor Zoo
  configuration. Please reset your filter settings.").
- About screen has an `about.zooSubtext` entry.
- Plot/map value names `alongTrack`, `crossTrack` and `routeValue` are
  **only produced by the Zoo's Linear Referencing filter** — the string
  "alongTrack, crossTrack and routeValue require the Sensor Zoo's Linear
  Referencing filter." makes them Zoo-exclusive outputs.

The registry (pseudo.js:670433-671460) defines four per-sensor processors.
Every processor entry has the shape `{key, label, description, outputs[],
systemDefault, createProcessor, filters[]}`. Every filter entry has
`{label, description, inputs{required[], optional[], driverSensor},
requirements, enableRequirements, createFilter, warnings, params[]}`.

### 1.1 zooOrientation — "Orientation (AHRS)" [H]

- key `zooOrientation`, label **"Orientation (AHRS)"**, preview screen
  **"Orientation Preview"**. Description: "Attitude and heading reference
  using accelerometer, gyroscope, and magnetometer. Controls gravity,
  orientation, and user acceleration."
- **Outputs (all `replaces` existing sensors):**
  1. replaces **Gravity** → "Estimated Gravity": "Gravity vector derived
     from the filter's orientation estimate." Fields `gravityX/gravityY/gravityZ`.
  2. replaces **Orientation** → "Orientation": "Quaternion and Euler angles
     (roll, pitch, yaw) from the filter." Fields `qw,qx,qy,qz,roll,pitch,yaw`;
     `transformResult` maps filter output to device convention:
     `roll' = pitch; pitch' = -roll; yaw' = -yaw`.
  3. replaces **Accelerometer** → "User Acceleration": "Linear acceleration
     with estimated gravity removed." Fields `userAccelX/userAccelY/userAccelZ`.
     — **This is the "linear acceleration pseudo-sensor" (P3 lead): it is
     NOT a standalone sensor; it replaces the Accelerometer columns while a
     Zoo AHRS filter is active.**
- systemDefault: "System Default — Uses the device's built-in sensor fusion
  provided by the operating system."
- Inputs: required AccelerometerUncalibrated ("Total Acceleration — Raw
  accelerometer including gravity, without iOS bias correction.") and
  Gyroscope ("Rotation Rate — Device angular velocity in radians per
  second."); optional Magnetometer ("Magnetic Field — Ambient magnetic field
  strength in microteslas."). Fallback map
  `{'AccelerometerUncalibrated': 'Accelerometer'}` — on devices without
  uncalibrated accel, plain `accelerometer` is lifted instead
  (`liftUncalibrated: true`).
- Auto-enable: enabling a filter enables driver sensors (Complementary:
  `['Accelerometer','Gyroscope']`; all others
  `['Accelerometer','Gyroscope','Magnetometer']`) and disables/replaces
  `['Accelerometer','Gravity','Gyroscope','Orientation','Magnetometer']`
  outputs; forces `standardise: true` and their shared sampling speed
  (`inertialSpeed`).
- Processor runtime: consumes `accelerometeruncalibrated` (fallback
  `accelerometer`), `magnetometer`, `gyroscope` events; `init()` on first
  accel sample; dt computed as nanosecond delta / 1e9, **clamped to
  [0.01, 1] s** (pseudo.js:670560-670575).

#### The five AHRS filters [H] (pseudo.js:670634-670912)

| Filter | Description | Params (key, range, default) |
|---|---|---|
| **Complementary** | "Blends gyroscope integration with accelerometer correction." | `alpha` 0.8–0.999 step 0.001, def **0.997** ("balance between gyroscope (higher) and accelerometer (lower) trust") |
| **Madgwick** | "Gradient-descent with magnetometer correction." | `beta` 0.001–0.2 step 0.001, def **0.05** (estimated mean gyro error, rad/s); `betaMag` 0–5 step 0.1, def **0.3** ("Set to 0 to disable magnetometer") |
| **Mahony** | "PI-controller that estimates gyroscope bias." | `kP` 0–5 step 0.1, def **0.7** (proportional gain); `kI` 0–0.1 step 0.005, def **0.01** (gyro bias estimation rate) |
| **Extended Kalman Filter** | "Error-state EKF with adaptive gains, gyro bias estimation, and magnetometer fusion." | `processNoise` 0.001–1 step 0.001, def **0.01**; `accelNoise` 0.01–10 step 0.01, def **0.3**; `magNoise` 0.1–50 step 0.1, def **1** |
| **VQF** | "Versatile quaternion filter with gyro bias estimation and magnetic disturbance rejection (Laidig and Seel 2023)." | `tauAcc` 0.5–10 step 0.5, def **3**; `tauMag` 1–30 step 1, def **9** |

Filter key map: `{'complementary','madgwick','mahony','ekf','vqf'}`
(670634). Implementation classes: `ComplementaryFilter`, `MadgwickFilter`,
`MahonyFilter`, EKF, `VQFFilter` (exports at 661970+; VQF constructed with
`(tauAcc, tauMag)`, EKF with `(processNoise, accelNoise, magNoise)`).
Complementary carries a warning: "The complementary filter does not use the
magnetometer, so yaw is relative to zero at initialisation… Roll and pitch
are unaffected." Whats-new string: "Introducing VQF, plus a much more
accurate EKF without a magnetometer."

### 1.2 zooStepCounter — "Step Counter" [H] (pseudo.js:670915-671008)

- Description: "Detects steps from accelerometer data."
- Output: replaces **Pedometer** → "Step Count": "Cumulative step count
  detected by the filter." Field `steps`.
- systemDefault: "System Pedometer — Uses the device's built-in step counter."
- Filter class `AdaptiveStepCounter` (export at 661981); processor consumes
  `accelerometeruncalibrated` (fallback `accelerometer`), init on first
  sample, dt clamp [0.01, 1] s, then `update(x, y, z, dt)`.

### 1.3 zooCompass — "Compass" [H] (pseudo.js:671232-671278)

- Filter: **"Tilt-Compensated Compass"** — "Computes magnetic bearing with
  tilt compensation using accelerometer data."
- Params: `smoothing` — "EMA alpha for heading stability. Lower values
    produce smoother but slower-responding headings; higher values respond
    faster but are noisier (1.0 disables smoothing)." Range 0.01–1 step 0.01,
    default **0.15**.
- Inputs: required Magnetometer (role `magnetometer`, µT); optional Gravity
  ("Gravity vector estimated by the system sensor fusion.");
  `driverSensor: 'Magnetometer'`.
- Enable requirements: `['Compass','Magnetometer','Gravity']` +
  `standardise: true`. Replaces the plain compass bearing (cf. `transformData`
  compass math in session-2 §11).

### 1.4 zooLocation — "Location" [H] (pseudo.js:671280-671439)

- Description: "Post-processing of Location fixes."
- Output (appends to Location, does not replace): **"Route Position"** —
  "Distance along the route in metres, the route's label at that point, and
  perpendicular offset in metres. The label is interpolated between the two
  nearest labelled points when every label is a number, and is the nearest
  label itself when any of them is a name."
  Result mapping: `alongTrack → distance`, `routeValue → marker`,
  `crossTrack → offset`.
- systemDefault: "System Default — Location recorded as reported by the
  device."
- Filter: **"Linear Referencing"** — "Projects each Location fix onto the
  nearest segment of a route you define, giving a custom label and the
  distance along the route." Inputs: required Location (role `location`,
  "GPS fixes to project onto the route."); no optional inputs.
- Params: `route` (type `route` — "The line fixes are projected onto, with
  the labels that give each point its position."); `maxOffset` 5–500 m
  step 5, def **50** ("Metres from the route before a fix counts as
  off-route"); `maxSpeed` 1–150 m/s step 1, def **90** ("Caps how far along
  the route a fix may advance from the last one").
- Processor runtime (671289-671390): only reacts to `location` events;
  computes dt between fixes in seconds (non-positive or > 3600 s → 0);
  `update(latitude, longitude, dt)`; writes `{distance, marker, offset}`;
  marker sanitised with `/[,\r\n]/g → ' '` (CSV-safe).

## 2. Location precision — exact option values [H]

`getLocPrecisionOption` (pseudo.js:1171830) returns exactly four options:

| State value (stored) | Display label | Behaviour (session-2 §3 math) |
|---|---|---|
| `Precise` | Precise | identity transform |
| `To 0.001°` | To 0.001° | `round(coord × 1000) / 1000` (~100 m) |
| `To 0.1°` | To 0.1° | `round(coord × 10) / 10` (~10 km) |
| `Drop` | Drop | latitude/longitude → null |

i18n keys: `settings.location.coordinatesPrecise`, `coordinatesTo0001`,
`coordinatesTo01`, `coordinatesDrop`. `getCoordinatesValMap` (1171856)
confirms the stored values are the English state strings above; they are
compared verbatim by `cloakData`'s factor map
(`{'To 0.001°': 1000, 'To 0.1°': 10}`). Health-check row "Coordinates
Cloaking Off" requires stored value `Precise`.

## 3. Sampling — consolidated option table [H]

### Sampling Frequencies screen (`settings.samplingFrequencies`)

Per sensor/group the choices are: **Max** ("Samples as frequently as
possible, subject to device limitations"), preset **"Up to %{frequency} Hz"**
/ **"Up to every %{seconds} sec"** / **"Up to every %{minutes} min"**, and
**Custom**. Custom opens a **Select Input Type** dialog: Frequency (Hz) or
Period (ms), each validated against per-sensor `[min, max]`; above max →
"The maximum sampling frequency is %{max} Hz. If you require higher sampling,
choose Maximum…". Invalid entries → "Invalid Sampling Frequency". Info
banner: "The sampling frequency for each sensor is device dependent. The true
sampling rate may be slower than these values."

Health-check recommended config rows (670356-410): "Inertial Sensor Sampling
Rate at 100 Hz" (required '100 Hz'), "Accelerometer Sampling Rate at 100 Hz"
(check: `getSensorSpeed('Accelerometer') === 10` ms), "Coordinates Cloaking
Off" (required 'Precise').

### Default per-sensor periods (`getSensorSpeed`, session-2 §11b)

| Sensor group | Default `sampleFrequencyMs` |
|---|---|
| Accelerometer, Gravity, Gyroscope, Orientation, Magnetometer, Compass | null → native default (recommended 100 Hz) |
| Barometer, Location, Light, Hinge, Activity | 0 (Max) |
| Battery, Battery Temp, Brightness, Bluetooth | 1000 |
| Network | 2000 |
| WiFi | 40000 |
| Camera | 10000 |
| Heart Rate, Wrist Motion + all watch sensors | 10 |
| Microphone | 'lossy' (quality string, not a period) |

'Compass' shares 'Magnetometer' speed; 'Watch Compass' shares 'Watch
Magnetometer'; `bluetooth-*` keys map to 'Bluetooth'. Enabling 'Wrist
Motion' expands to five watch sensors (Orientation, Accelerometer, Gravity,
Gyroscope, TotalAcceleration) sharing its period.

## 4. Resampling / aggregation — semantics recovered [H]

Closes ORIGINAL_APK_FINDINGS §4 ("complete option lists … not established"):

- Combined CSV: "Resamples, combines and aggregates into a single CSV,
  aligning all timestamps." Target interval: `resampling` (default **1s**).
- **Bin semantics**: "The resampled range is closed and labelled on the
  left: E.g. at a 1 second resampling, the label 2 seconds implies a time
  range of 2 to 3, inclusive of 2 but exclusive of 3." → left-closed,
  right-open `[t, t+interval)` bins labelled by left edge.
- Why: "Resampling is the process of grouping data together. Grouping is
  needed because different sensors may have different sampling rates. For
  example, if one sensor samples at 1Hz and another samples at 10Hz, you
  can resample to every 1 second, in which case the latter sensor needs to
  be upsampled; or you can resample to every 10 seconds, in which case the
  former sensor needs to be downsampled."
- **Numeric downsampling** (default **avg**; options include Maximum and
  Minimum): "the process of combining multiple numeric values into a single
  value. Maximum and Minimum are useful if you are interested…" (in
  extremes).
- **Absolute Before Downsampling** (`numericDownsamplingAbs`, default no):
  "Take the absolute value before applying the Numeric Downsampling
  Aggregator. This is useful if you are interested in the magnitude of the
  values, but not the direction."
- **Categorical ("Non-numeric") downsampling** (default **mode**): "the
  process of combining multiple non-numeric values into a single value,
  such as booleans and texts. Mode is useful if you…"
- **Upsampling** (`upsampling`, default **null**): "the process of filling
  in missing values. Null is useful if you want to be explicit about missing
  values. Forward fill is u…" (forward fill is the alternative).
- Headline metrics: "Numeric and categorical values are downsampled by
  total_ms on the aggregate span. Headline measurements still reflect the
  full totals."
- Housekeeping: "Resampling and aggregation creates temporary files on your
  device. Ensure there is enough free disk space." Plot-side thinning uses a
  stride ("the plot shows 1 in every %{stride} samples") and `DownsampleFrequencyMs`.

## 5. Standardisation — concrete conversions [H]

Still `standardiseData` identity at its hook, but the strings now pin real
conversions the feature performs:

- Pressure: the watch reports in a different unit — "Relative altitude is
  in meters, the same as the phone. When Standardise Units & Frames is
  enabled, pressure is converted to mbar to match the phone."
- Quaternions: "Quaternions are now standardised across devices. Please
  refer to the documentation for details."
- Scope: phone + watch + headphones — "…covering both units and coordinate
  frames" (per-accessory standardisation).
- Active banner: "Units and coordinate standardisation is active. Tap to
  learn." (confirmed via DE/ID translations).
- `standardisation` value is written into Metadata.csv (session-1 §3).

## 6. Sensor Zoo import validation [H] (pseudo.js:568939-569135)

`checkZooParams` validates imported Zoo configurations per param. Failure
records `{zooKey, param, reason}` with reasons:

- `unknown` — param not in the registry;
- `out of range` (+ `value`, `min`, `max`) — outside the param's min/max;
- `not a number` — non-numeric where a number is required.

Import failures surface as "Invalid Sensor Zoo configuration in import." /
"Invalid Sensor Zoo configuration. Please reset your filter settings."
This is the parity contract for a rebuild's import/restore path: validate
against the same registry (keys, min/max/step/decimals/defaults above).

## 7. Rebuild impact — final parity checklist updates

1. **P1 "Logger filter menu" = Sensor Zoo.** Model per sensor key:
   `{processor: 'system' | <zooKey>, filter, params{}}`, persisted under
   `zooOrientation/zooStepCounter/zooCompass/zooLocation`; System Default
   always available; enabling a filter auto-enables its required sensors,
   forces standardisation (and uncalibrated lift for AHRS), and replaces or
   appends the outputs in §1.
2. **P3 "linear acceleration" resolved**: implement as the AHRS filter's
   `userAccelX/Y/Z` output replacing the Accelerometer columns — not a new
   sensor row.
3. **P2 cloaking** (session-2 §3 + §2 above): factor map and stored values
   are byte-exact; the state value strings ARE the factor keys.
4. **Resampling engine**: left-closed bins, avg/max/min numeric, abs
   pre-transform, mode categorical, null/forward-fill upsampling, 1s
   default; write temp files, then combine.
5. Zoo import validation reasons and message strings should be reproduced
   verbatim for config-share parity.

## 8. New anchors recovered this session

| Symbol | pseudo.js line |
|---|---|
| Zoo registry (all four processors + filters) | 670433–671460 |
| Health-check rows (100 Hz, Precise) | 670356–670431 |
| AHRS filter key map | 670634 |
| zooOrientation outputs/transform | 670434–670462 |
| Complementary/Madgwick/Mahony/EKF/VQF params | 670682–670911 |
| zooStepCounter | 670915–671008 |
| zooCompass (Tilt-Compensated) | 671232–671278 |
| zooLocation (Linear Referencing) | 671280–671439 |
| `getLocPrecisionOption` / `getCoordinatesValMap` | 1171830 / 1171856 |
| `checkZooParams` | 568939 |
| Settings nav registry (sensorZoo section) | 565241 |
| Sensor Zoo screen component | 222149 |
