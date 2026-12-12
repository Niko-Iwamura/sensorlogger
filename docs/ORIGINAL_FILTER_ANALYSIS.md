> **Active scope note:** This filter analysis is retained for the recording-time filters and Sensor Zoo algorithms in the scoped rebuild. Ordinary Network.csv and WiFi.csv capture, Bluetooth beacon recording, sensor-rate settings, filenames and export behavior are documented in [ORIGINAL_RECORDING_EXPORT_NETWORK_ANALYSIS.md](ORIGINAL_RECORDING_EXPORT_NETWORK_ANALYSIS.md). Rule Engine and remote integrations are parked.

# Original Sensor Logger 1.71 — filter and processing analysis

**Reference build:** com.kelvin.sensorapp 1.71, Hermes/HBC99  
**Rebuild target:** com.zcode.sensorlogger 3.1  
**Evidence source:** the 2026-12-12 archive package on inspect-original-apks, especially FILTERS_ORIGINAL.md, session 8, the HASM constructor extract, and sessions 3–5.

## Pipeline classification

The recovered inventory contains thirteen functional groups, but they do not belong in one generic “filters” stage:

1. Recording-time data transforms: location cloaking, compass bearing conversion, decoded Bluetooth payload expansion.
2. Native/selection filters: RSSI threshold, calibrated/uncalibrated stream selection, optional extra location streams.
3. Event delivery: per-sensor JS sample throttle.
4. Sensor Zoo processors: AHRS, step counting, tilt-compensated compass, linear route referencing. All are opt-in; System Default is the default.
5. Export-time processing: combined CSV resampling and aggregation.
6. Unit/frame handling: Standardise Units & Frames, applied natively for supported external-device streams.

Do not apply export aggregation to the live recording writer, and do not confuse native sensor sampling, native event flush, and the JS sample throttle.

## Recording-time transforms

| Group | UI location / default | Recovered behavior |
|---|---|---|
| Location Cloaking | Settings → Location → Coordinates; Precise (off) | Drop sets latitude/longitude to null for location, GPS, network and watch-location events. To 0.001° uses round(v × 1000) / 1000; To 0.1° uses round(v × 10) / 10. |
| Compass Bearing | Automatic when Compass is enabled | Uses magnetic-field vector x/y/z. If the magnitude is invalid/zero, emits magneticBearing=0. Otherwise bearing = atan2(x/magnitude, y/magnitude) × 180/π, normalized to [0,360). It is not tilt compensated; hold device flat. |
| Bluetooth Decoded Payload | Settings → Bluetooth → Decode Values; on | Parses the _decoded payload as JSON after replacing commas with pipes, then merges decoded fields into the event values. Parse errors are ignored. |
| RSSI Threshold | Settings → Bluetooth → RSSI Threshold; > -70 dBm | Peripheral-discovery filter retains RSSI strictly greater than the threshold, with one important exception: an already configured peripheral remains selectable even below threshold. Options include No Limit, > -70 dBm and > -60 dBm. This is native enumeration/selection behavior, not a universal per-row recording transform. |
| Uncalibrated Streams | Settings → Additional Data → Uncalibrated Values; Both | Calibrated Only / Both / Uncalibrated Only. Applies to accelerometer, gyroscope and magnetometer stream families; uncalibrated variants are separate descriptors. |
| Additional Location Streams | Settings → Additional Data; off | When enabled alongside Location, adds LocationGps and LocationNetwork streams using Location's sampling period. |
| JS Sample Throttle | Automatic | Per-name period is sampleFrequencyMs × 1,000,000 × 0.95 ns. Compass selected without Magnetometer auto-adds Magnetometer at the Compass period and duplicates its events as Compass. |

### Standardisation

Settings → Standardise Units & Frames; default off. The JavaScript standardiseData hook is an identity function; this does not mean the feature is globally a no-op. The conversion occurs in the native pipeline for supported external-device streams:

- Watch acceleration and gravity: g → m/s², multiply by 9.80665.
- Watch barometer: kPa → mbar, multiply by 10.
- Watch quaternions: normalize the documented frame/convention across devices.
- Phone-only values are otherwise unchanged; the setting is still recorded in Metadata.csv.

Do not apply these watch conversions indiscriminately to phone sensor values. The phone compass sensor's ordinary magnetic bearing is not the tilt-compensated Sensor Zoo compass.

## Opt-in Sensor Zoo

All Sensor Zoo processors are opt-in per sensor under Settings → Sensor Zoo. The default is System Default, meaning the OS stream is retained. Enabling a processor can auto-enable required driver streams and force standardisation. The common AHRS runtime uses the uncalibrated accelerometer when available (plain accelerometer fallback), gyroscope, and optional magnetometer. The update interval is clamped to 0.01–1.0 seconds.

### Orientation / AHRS

Outputs replace the system orientation/gravity streams and include estimated gravity, quaternion/Euler orientation, and user acceleration. Shared math helpers include quaternion normalization, Hamilton multiplication, vector rotation, gyro axis-angle integration and ZYX Euler conversion. Gravity output uses 9.807 m/s²; the EKF model uses 9.81 m/s². Do not normalize these distinct constants away when reproducing the observed behavior.

| Algorithm | Parameters and defaults | Core behavior |
|---|---|---|
| Complementary | alpha 0.8–0.999, step 0.001, default 0.997 | Integrates gyro quaternion, then applies a multiplicative accelerometer correction q ← normalize(q ⊗ qc), with correction angle scaled by (1-alpha). No magnetometer; yaw remains relative to initialization. |
| Madgwick | beta 0.001–0.2 default 0.05; betaMag 0–5 default 0.3 | Gradient-descent AHRS with quaternion kinematics qdot = 0.5 × q ⊗ ω. betaMag weights magnetic yaw correction. |
| Mahony | kP 0–5 default 0.7; kI 0–0.1 default 0.01; hidden kPMag defaults to kP | PI feedback: accelerometer tilt error, yaw-only magnetic error projected on gravity axis, integral accelerometer error and gyro integration. |
| EKF | processNoise 0.001–1 default 0.01; accelNoise 0.01–10 default 0.3; magNoise 0.1–50 default 1 | Six-dimensional error-state filter for attitude error and gyro bias. Adaptive measurement noise increases when acceleration magnitude deviates from gravity; invalid magnetometer data adds an angular-rate-dependent factor. |
| VQF | tauAcc 0.5–10 default 3; tauMag 1–30 default 9 | State and field names align with the Laidig & Seel 2023 JavaScript reference v1.1. Use the reference algorithm rather than inventing a substitute, then validate numerical parity. |

For Madgwick, Mahony and EKF, magnetometer data is considered valid only when all components are finite and the vector norm is within 10–200 µT. Otherwise use the six-axis accel+gyro path. Invalid accel input freezes the last valid quaternion; user acceleration is zeroed for that sample.

EKF adaptive noise recovered from bytecode: for dev = abs(norm(accel)/9.81 - 1), if dev > 0.1 then R is multiplied by (1 + 10 × dev²). When the magnetometer is invalid, an additional multiplier (1 + 0.0001 × norm(ω′)²) is applied. Initial covariance diagonal and some Kalman update masks remain medium-confidence and must be checked against HASM before numeric-parity claims.

### Step counter

The default is the OS System Pedometer; custom algorithms are opt-in.

| Algorithm | Parameters and defaults | Recovered behavior |
|---|---|---|
| AdaptiveStepCounter | windowSize 1–5 s, step 0.5, default 2; cooldown 0.15–1 s, step 0.05, default 0.35; minAmplitude 0.2–3 m/s², step 0.1, default 2 | EMA magnitude (0.8 previous + 0.2 current), ring buffer, warm-up for half the window, threshold at window mid-range, minimum swing amplitude gate, rising threshold crossing and cooldown. Capacity max(50, round(windowSize × rateHz)). |
| WindowedPeakStepCounter | windowSize default 2 s; cooldown default 0.3 s; minProminence 0.5–5 m/s², step 0.1, default 1.5 | EMA magnitude, rolling window, local center peak, prominence gate and cooldown. Capacity max(10, round(windowSize × rateHz)). Neighbor comparison order remains medium-confidence. |

### Tilt-compensated compass

Opt-in Sensor Zoo compass; default label is Basic Bearing, smoothing default 0.15 (range 0.01–1). This is separate from the system compass transform above. The recovered document identifies the constructor and exposed parameters; verify the exact tilt-compensation and magnetic-reference behavior against the quoted pseudo-source/HASM before claiming exact numeric parity.

### Linear referencing / RoutePositionFilter

Opt-in Sensor Zoo location processor; default System Default. Defaults: maxOffset 50 m (range 5–500 m), maxSpeed 90 m/s (range 1–150 m/s). Accepts GeoJSON line geometry/features and marker points. It projects each fix onto the nearest eligible route segment in a local metric frame, tracks cumulative along-route distance, and interpolates marker positions. Enforce off-route and speed gates; do not treat display-only route simplification as a recording transform.

## Export-time combined CSV aggregation

Aggregation runs only when exporting the combined CSV. It does not rewrite the sensor CSVs stored during recording. Settings defaults:

| Setting | Options | Default |
|---|---|---|
| Resampling interval | 0.01 s, 0.1 s, 1 s, 10 s, 1 min, 10 min | 1 s |
| Numeric downsampling | avg, median, min, max | avg |
| Absolute before numeric downsampling | yes, no | no |
| Categorical downsampling | mode, first, last | mode |
| Upsampling | null, forward fill | null |

Bins are left-closed: [t, t + interval), labeled at the left edge. The native aggregation loop is not present in the inspected Hermes bundle; implement the documented behavior and validate against original combined-CSV exports. Median and first/last were confirmed in the session-8 UI option block.

## Evidence confidence and unresolved items

- High confidence: visible option values/defaults, transform formulas and parameter ranges, constructor fields, stream names and metadata/export boundaries.
- Medium confidence: reconstructed control flow in the EKF, RoutePositionFilter, and some Sensor Zoo update paths.
- Still needs validation: EKF initial covariance diagonal / update masks, WindowedPeak neighbor comparison order, VQF numeric parity, exact tilt-compass behavior, and native aggregation edge cases (ties, empty bins, missing values, forward-fill boundaries).
- Display-only plotting thinning and route/WKBrew simplification are not recording-data filters.
- The archived empty Hermes dump/xref outputs (exit code 4) are not valid evidence. Use the reconstructed pseudo-source plus raw HASM anchors.

## Implementation implication

Build this as staged, deterministic processing modules with explicit types and test fixtures:
1. Preserve raw sensor event identity and timestamps.
2. Apply stream-selection/driver dependencies and native-equivalent sampling semantics.
3. Apply per-event recording transforms (cloaking, compass conversion, Bluetooth decode) only to the appropriate stream names.
4. Run an enabled Sensor Zoo processor as a replacement/derived stream, not as a global export transform.
5. Keep live recording and stored raw CSV data separate from combined-CSV export resampling/aggregation.


## Orientation Set Zero (recording-scoped)

The Orientation screen's Set Zero action does not calibrate the device's physical sensors and does not rewrite earlier samples. It arms a one-shot flag; the first subsequent Orientation event becomes the baseline. The app writes an automatic annotation `Orientation has been reset.` with `millisecond_press_duration: 0`, then transforms subsequent Orientation events only.

The transform subtracts baseline yaw, pitch and roll from the current Euler values. It also multiplies the current quaternion by the conjugate of the baseline quaternion, producing an orientation relative to the captured baseline. Source anchors: `captureOrientationOffset` 1433159–1433176; `applyOrientationOffset` 1433179–1433221 and following quaternion multiplication code; user action/pending flag 1433958–1433993; next-event capture and annotation 1436486–1436511.

The baseline is captured on the next Orientation sample, not the exact UI tap timestamp. It lasts for the recording session and does not affect other sensors or prior events. See [ORIGINAL_CHECKPOINT_RECOVERY_ANNOTATION_BLE_ANALYSIS.md](ORIGINAL_CHECKPOINT_RECOVERY_ANNOTATION_BLE_ANALYSIS.md) for the full source trace.
