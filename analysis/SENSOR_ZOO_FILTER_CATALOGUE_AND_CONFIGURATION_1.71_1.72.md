# Sensor Zoo filter catalogue, requirements and configuration — 1.71 / 1.72

**Status:** built-in category catalogue, filter parameter contracts, requirement enforcement, event mapping and route processing statically traced. Runtime comparison of numerical outputs remains open.  
**Scope:** local event processing and settings UI; cloud/MQTT publication is excluded.  
**Primary evidence:** reconstructed Hermes pseudo-source from the original 1.71 and 1.72 bundles. Pseudo-source line numbers are not original JavaScript line numbers.

## 1. Summary

Sensor Zoo is an active event transformation pipeline, not merely a preview or visualization feature. A selected category filter consumes one or more sensor events and can replace a normal sensor's values or append derived columns to an existing event. Its output therefore affects recording CSV content and, in some cases, which original OS sensor sources are requested.

The standard Sensor Zoo screen exposes four categories:

1. Orientation (AHRS)
2. Step Counter
3. Compass
4. Location

Each category has a system/default mode and optional local filter algorithms. Filter modes and parameters are held in settings state and instantiated when recording event handling is prepared.

A separate feature-flagged Fused Compass experiment exists in the bundle behind the lab/feature-flag path. It is not part of the standard four-category Sensor Zoo list and should not be treated as an ordinary available filter without validating the relevant build flags.

## 2. Event processing order and result mapping

The 1.72 gotData handler (HBC pseudo-source around 1437607–1438650) constructs the configured processor chain and applies incoming events in this order:

1. built-in transformData (Compass magnetic-bearing derivation);
2. cloakData (location coordinate redaction/rounding);
3. standardiseData helper (identity in the JS implementation);
4. each configured Sensor Zoo processor's onData(event);
5. declared output resultMapping and optional transformResult;
6. replacement/appended values are attached to the event/result handoff;
7. the recorder callback receives the transformed event.

The order matters: a Sensor Zoo processor sees the event after the built-in compass transform and after coordinate cloaking. Coordinate cloaking therefore affects data that a configured Location processor can consume.

### Output declaration semantics

Each category declares one or more output descriptors:

- Replacement output has replaces, title, detail, resultMapping and optional transformResult. The handler builds a mapped result object; applies transformResult when present; and stores it in the replacement-result map under replaces.toLowerCase().
- Append output has appends, title, detail and resultMapping. It is applied only when the incoming event's name matches appends case-insensitively; mapped values are written into the existing event.values object.

A category processor's onData may return no output for an event that is not its driver/input event. The chain is event-driven; it does not necessarily emit a derived row for every event source.

## 3. Category and filter catalogue

### 3.1 Orientation (AHRS) — zooOrientation

Category description: uses accelerometer, gyroscope and magnetometer information to estimate attitude/heading; controls Gravity, Orientation and user Acceleration.

Declared outputs:

| Output mode | Replaces | Values mapped from filter result |
|---|---|---|
| Estimated Gravity | Gravity | x←gravityX, y←gravityY, z←gravityZ |
| Orientation | Orientation | qw, qx, qy, qz, roll, pitch, yaw |
| User Acceleration | Accelerometer | x←userAccelX, y←userAccelY, z←userAccelZ |

The Orientation output transform is significant. The output mapping is followed by a transformResult that applies:
- output roll = filter result pitch;
- output pitch = negative filter result roll;
- output yaw = negative filter result yaw;
- quaternion qw/qx/qy/qz are passed through unchanged.

System Default uses the device's built-in OS sensor-fusion values.

Custom filters:

| Filter | Required inputs | Optional inputs | Driver | Parameter defaults |
|---|---|---|---|---|
| Complementary Filter | AccelerometerUncalibrated, Gyroscope | none | Gyroscope | alpha=0.997 |
| Madgwick Filter | AccelerometerUncalibrated, Gyroscope | Magnetometer | Gyroscope | beta=0.05, betaMag=0.3 |
| Mahony Filter | AccelerometerUncalibrated, Gyroscope | Magnetometer | Gyroscope | kP=0.7, kI=0.01 |
| Extended Kalman Filter | AccelerometerUncalibrated, Gyroscope | Magnetometer | Gyroscope | processNoise=0.01, accelNoise=0.3, magNoise=1 |
| VQF | AccelerometerUncalibrated, Gyroscope | Magnetometer | Gyroscope | tauAcc=3 s, tauMag=9 s |

Detailed parameter contracts:

| Filter / parameter | Min | Max | Step | Default |
|---|---:|---:|---:|---:|
| Complementary alpha | 0.8 | 0.999 | 0.001 | 0.997 |
| Madgwick beta | 0.001 | 0.2 | 0.001 | 0.05 |
| Madgwick betaMag | 0 | 5 | 0.1 | 0.3 |
| Mahony kP | 0 | 5 | 0.1 | 0.7 |
| Mahony kI | 0 | 0.1 | 0.005 | 0.01 |
| EKF processNoise | 0.001 | 1 | 0.001 | 0.01 |
| EKF accelNoise | 0.01 | 10 | 0.01 | 0.3 |
| EKF magNoise | 0.1 | 50 | 0.1 | 1 |
| VQF tauAcc | 0.5 | 10 | 0.5 | 3 |
| VQF tauMag | 1 | 30 | 1 | 9 |

Input roles and units:
- AccelerometerUncalibrated is described as total/raw acceleration including gravity.
- Gyroscope is device angular velocity in radians per second.
- Magnetometer is magnetic field strength in microteslas.
- AccelerometerUncalibrated has a declared fallback to Accelerometer.

Enabler behaviour:
- Complementary: enables Accelerometer and Gyroscope; sets Accelerometer, Gravity, Gyroscope and Orientation speeds to 10 ms; enables standardisation and requests uncalibrated recording.
- Madgwick, Mahony, EKF and VQF: enable Accelerometer, Gyroscope and Magnetometer; set Accelerometer, Gravity, Gyroscope, Orientation and Magnetometer speeds to 10 ms; enable standardisation and request uncalibrated recording.

Complementary has a declared warning: it does not use magnetometer data, so yaw is relative to zero at initialization and may differ from the system's absolute yaw; roll and pitch are unaffected.

Processor implementation pattern:
- retain the latest accelerometer, magnetometer and previous gyro timestamp;
- use AccelerometerUncalibrated as the accelerometer source, with Accelerometer fallback when the uncalibrated vector is not yet available;
- update the filter on Gyroscope events (Gyroscope is the driver);
- derive dt from event.time differences in nanoseconds, converted to seconds; the first/default dt is 0.01 s;
- reject non-positive dt and dt greater than or equal to 1 second;
- initialize the filter on the first valid gyro-driven update, then call the selected filter's update with acceleration, gyroscope, optional magnetometer and dt.

### 3.2 Step Counter — zooStepCounter

Category description: detects steps from accelerometer data. Its single output replaces Pedometer and maps the filter result's steps field to the Pedometer steps value.

System mode: System Pedometer, using the device's built-in step counter.

Custom filters:

| Filter | Required input | Driver | Fallback | Parameters |
|---|---|---|---|---|
| Adaptive Threshold | AccelerometerUncalibrated | AccelerometerUncalibrated | AccelerometerUncalibrated→Accelerometer | windowSize=2 s, cooldown=0.35 s, minAmplitude=2 |
| Windowed Peak Detection | AccelerometerUncalibrated | AccelerometerUncalibrated | AccelerometerUncalibrated→Accelerometer | windowSize=0.6 s, cooldown=0.3 s, minProminence=1.5 m/s² |

Parameter ranges:

| Filter / parameter | Min | Max | Step | Default |
|---|---:|---:|---:|---:|
| Adaptive windowSize | 1 s | 5 s | 0.5 s | 2 s |
| Adaptive cooldown | 0.15 s | 1 s | 0.05 s | 0.35 s |
| Adaptive minAmplitude | 0.2 | 3 | 0.1 | 2 |
| Windowed windowSize | 0.2 s | 2 s | 0.1 s | 0.6 s |
| Windowed cooldown | 0.15 s | 1 s | 0.05 s | 0.3 s |
| Windowed minProminence | 0.5 m/s² | 5 m/s² | 0.1 m/s² | 1.5 m/s² |

The Adaptive Threshold description says it tracks running min/max over a sliding window and sets the threshold at their midpoint, adapting to different phone placements. Windowed Peak Detection detects peaks in smoothed acceleration magnitude inside a sliding window and is described as more tolerant of changing gait.

Both custom filters require Pedometer enabled, Accelerometer enabled and Accelerometer at 100 Hz (10 ms). Their enabler turns on Pedometer and Accelerometer and sets Accelerometer speed to 10 ms. The processor is driven by accelerometer events, initializes the selected step filter on its first accepted input, then calculates dt from event timestamps (default 0.01 s) and ignores invalid dt (not greater than 0 or at least 1 s).

### 3.3 Compass — zooCompass

The category emits a Bearing output that replaces Compass, mapping magneticBearing to magneticBearing.

System mode: Basic Bearing, described as calculating heading from the raw magnetometer XY plane and assuming the device is flat.

Custom filter: Tilt-Compensated Compass.

- Required input: Magnetometer.
- Optional input: Gravity.
- Driver: Magnetometer.
- Parameter: smoothing (EMA alpha), min 0.01, max 1, step 0.01, default 0.15.
- Requirements: standardisation on, Compass on, Magnetometer on and Gravity on.
- Enabler: enables Compass, Magnetometer and Gravity; turns on standardisation.

The processor retains the most recent Gravity vector and initializes/updates the tilt-compensated filter from Magnetometer events. dt is derived from nanosecond event-time differences; first/default dt is 0.01 s; invalid dt (not positive or at least 1 s) is ignored. The filter output is mapped to magneticBearing.

### 3.4 Location — zooLocation

System Default stores Location as reported by the device.

Custom filter: Linear Referencing.

- Required input / driver: Location.
- Output is appended to the existing Location event, not a replacement stream.
- Output columns: distance (along-route metres), marker (route label/value), offset (perpendicular/cross-track metres).
- Route parameter: default null; stored in the category setting's Route state key.
- Maximum Offset: 5–500 m, step 5 m, default 50 m.
- Maximum Speed: 1–150 m/s, step 1 m/s, default 90 m/s.
- Requirements: Location enabled and precise coordinates.
- Enabler: enables Location and sets coordinate cloaking to Precise.

The output description says marker is interpolated between adjacent labels when all route labels are numeric; if any label is a name, the nearest label is used.

Route persistence format:
- route object contains p (encoded polyline geometry) and v (nullable per-point values/labels);
- polyline geometry encodes latitude/longitude deltas at a 1e6 scale;
- route-to-GeoJSON creates a FeatureCollection containing a LineString with [longitude, latitude] coordinate pairs and point values in feature properties;
- encoded points with absent labels decode with value=null.

Route validation:
- route must be an object with an encoded string p;
- v, when present, must be an array;
- decoded route must have at least two points;
- when v exists, its length must equal the point count;
- latitude must be within -90..90 and longitude within -180..180;
- every point cannot be at the same coordinate;
- unusable coordinates and unreadable/incomplete geometry produce explicit validation errors;
- the shared Route utility exports `MAX_POINTS = 5000` in both 1.71 and 1.72. Its neighbouring `1_000_000` constant is the polyline coordinate scale, not the route cap. The constant is consumed by GeoJSON parsing and route editing; the behaviours and error paths are described in [ROUTE_POSITION_FILTER_MAX_POINTS_1.71_1.72.md](ROUTE_POSITION_FILTER_MAX_POINTS_1.71_1.72.md).

Route editor behaviour (the 1.72 screen, importer and sample catalogue are traced in [ROUTE_EDITOR_AND_LINEAR_REFERENCING_1.72.md](ROUTE_EDITOR_AND_LINEAR_REFERENCING_1.72.md)):
- the map editor refuses a new point once the current route has 5,000 points; it opens the “Maximum Points Reached” alert. The shared `setRoutePoints` helper also rejects arrays longer than 5,000.
- replacing an existing route uses an “Import This Route?” confirmation; new routes offer “Use”, existing routes offer destructive “Replace”;
- saved route values are encoded into zooLocation.Route only when the category is not in System mode;
- invalid saved routes produce an editor call-to-action rather than being silently accepted;
- the Route Editor's point-label text has a separate maximum of 32 JavaScript UTF-16 code units, with additional leading-character/comma/CR/LF validation. This is not a second route point cap;
- 1.72's GeoJSON importer contains an apparent closure-state defect: it compares positive `asset.size` against the same `useState(null)` slot later used for selected label-point index. Raw HBC predicts the “too large” branch for any positive-size asset; picker metadata and user-visible behavior still need a device fixture.

RoutePositionFilter mechanics (HBC pseudo-source around 669518–669849):
- precomputes per-segment lengths and cumulative route distance;
- projects each valid finite latitude/longitude fix onto nearby route segments;
- uses equirectangular local metre-per-degree approximations for latitude/longitude;
- constrains the search around the previous along-route distance using maxSpeed × max(dt, 1 second) + maxOffset;
- selects the lowest cross-track projection in that constrained range;
- if no projection exists or cross-track offset exceeds maxOffset, returns null distance/marker/offset;
- if labels are all numeric, interpolates the label by distance along the route; otherwise returns the nearest label;
- successful output is {distance, marker, offset}.

The Location processor derives dt from event timestamps in nanoseconds and clamps it to 0..3600 seconds before passing it to RoutePositionFilter. The route label is sanitized by replacing commas, carriage returns and line feeds with spaces before it is added to the Location values.

## 4. Requirement checker and automatic enabling

The shared requirements catalogue contains these requirements:

| Requirement key | Check |
|---|---|
| standardise | getStandardise(settings) is true |
| uncalibrated | recordsUncalibrated(settings) is true |
| sensorOn(name) | getSensorEnabled(settings, name) is true |
| inertialSpeed | Accelerometer getSensorSpeed is exactly 10 ms |
| accelSpeed | Accelerometer getSensorSpeed is exactly 10 ms |
| preciseCoordinates | coordinate-cloaking mode is exactly Precise |

The speed checks' labels say “Inertial Sensor Sampling Rate at 100 Hz” and “Accelerometer Sampling Rate at 100 Hz”, but both currently test only the Accelerometer speed accessor against 10 ms. Do not infer separate Gyroscope/Magnetometer rate checks from those labels.

makeEnabler applies declared requirement changes to the proposed settings:
- enable list: sets each listed sensorState[name].enabled=true;
- speed list: sets each listed sensorState[name].speed=10 (milliseconds);
- standardise=true: sets the top-level standardise setting;
- preciseCoordinates=true: sets coordinatesCloaking=Precise;
- liftUncalibrated=true: sets uncalibrated=Both only when recordsUncalibrated currently evaluates false; an already-enabled uncalibrated setting is preserved.

confirmEnableFusionRequirements calculates unmet requirements for the selected filter. If none are missing, it continues without a dialog. Otherwise it shows “Enable Requirements”, lists current values and says the settings will be changed automatically; buttons are Cancel and Enable. Enable invokes the filter's enabler and then continues with the mode selection.

checkFusionRequirements protects already-active filters when the user changes some other setting. It merges the proposed settings into the active settings (including sensorState entries), reevaluates active filter requirements and, when filters would become invalid, shows a “Sensor Zoo” warning:
- Nevermind cancels the proposed setting change;
- Continue resets each affected category's mode to {mode: system}, then applies the proposed setting change.

This is why changing a sensor rate or coordinate-cloaking setting can result in a Sensor Zoo category falling back to System mode. The checker does not silently leave a custom filter active while its declared requirements are unmet.

## 5. Filter parameter configuration UI

The SensorZooSectionsScreen lists the four standard categories and routes to the category settings screen. That settings screen:
- offers System Default first, then the category's declared filters;
- displays the filter's description and requirement status;
- shows filter-specific parameters through ParamSlider controls;
- displays the FilterFlowDiagram / input-source requirements;
- supports the Route parameter through the route editor/RouteSetting rather than a numeric slider;
- hides filters behind the applicable feature-availability gates.

When a user selects another mode, the app constructs a fresh category state object with mode=<selected filter key> and assigns every parameter's stateKey to that filter's declared defaultValue.

Before switching, it compares current parameter values with the defaults for the target mode. If changing modes would discard customized parameter values, it prompts:
- title: “Discard Changes?”
- message: “Switching resets <filter> to its defaults. Nothing else keeps a copy of what you changed.”
- buttons: Cancel and Discard.

Discard applies the new mode and default parameter values. There is no separate hidden copy of the discarded slider values in this flow.

## 6. System output backup

zooSystemBackup defaults to false. Its UI help explains: custom filters replace default system values; enabling backup also saves original system output alongside fusion data. Backups are saved locally and are not streamed via HTTP/MQTT.

During recording setup, when zooSystemBackup is enabled, the app walks replacement outputs for active fusion categories. For each replacement, it finds the original enabled sensor descriptor with the corresponding source name and adds an additional descriptor:
- name = System + replaces
- sampleFrequencyMs = the matched original descriptor's sampleFrequencyMs.

For example, replacing Orientation can add a SystemOrientation stream. The implementation is conditional on a matching original descriptor being present. It is not a blanket promise that every replacement has a backup on every device.

## 7. Pseudocode: configure and run the processor chain

    configureSensorZoo(settings, enabledSensorDescriptors):
        categories = []

        for category in FUSION_CATEGORIES:
            mode = settings[category.key].mode or "system"
            filter = category.filters[mode]

            if mode == "system":
                categories.append(systemCategoryProcessor(category))
                continue

            params = {}
            for descriptor in filter.params:
                params[descriptor.key] =
                    settings[category.key][descriptor.stateKey]
                    ?? descriptor.defaultValue

            processor = filter.createFilter(params)
            categories.append({
                category: category,
                processor: processor,
            })

        if settings.zooSystemBackup:
            for replacement in activeCategory.outputs where output.replaces:
                original = findEnabledDescriptor(replacement.replaces)
                if original != null:
                    enabledSensorDescriptors.append({
                        name: "System" + replacement.replaces,
                        sampleFrequencyMs: original.sampleFrequencyMs,
                    })

        return categories

    processEvent(event):
        event = transformData(event)
        event = cloakData(event)
        event = standardiseData(event)

        for active in categories:
            result = active.processor.onData(event)
            if result is null:
                continue

            for output in active.category.outputs:
                if output.appends matches event.name:
                    event.values += map(result, output.resultMapping)

                else if output.replaces:
                    mapped = map(result, output.resultMapping)
                    if output.transformResult:
                        mapped = output.transformResult(mapped)
                    replacementResults[lowercase(output.replaces)] = mapped

        recorder.onData(event, replacementResults)

This pseudocode abstracts the reconstructed HBC control flow and is not rebuild code.



## 7A. Internal algorithm implementation observations

This section follows the actual imported filter class implementations in the Hermes bundle, beyond their UI descriptors. The code is reconstructed from HBC and must not be treated as pristine source. It documents the operation sequence and guard behaviour visible in the decompilation; exact numeric-output parity still requires controlled fixtures.

### Orientation filter cores

All five AHRS implementations initialize orientation from the acceleration/gravity vector and return a shared result object containing:

- gravityX / gravityY / gravityZ;
- userAccelX / userAccelY / userAccelZ (input acceleration minus estimated gravity);
- quaternion qw / qx / qy / qz;
- roll / pitch / yaw.

A NaN guard is used by these filters. When the main update inputs contain NaN, the filter returns its last quaternion through ahrsNaNGuard rather than continuing the update. The output's gravity and user-acceleration values are then based on the retained orientation state.

**ComplementaryFilter** (HBC 663646–663887):
- Initializes quaternion from gravity.
- Integrates gyro angular rate into a quaternion increment for dt > 0, multiplies it into the current quaternion and normalizes.
- Estimates gravity predicted by the updated quaternion and compares it with the normalized measured acceleration direction.
- Applies a tilt correction weighted by 1 - alpha; a high alpha therefore favours gyro integration and reduces accelerometer correction.
- Does not consume magnetometer input. The system's yaw is not absolutely magnetically referenced by this filter, matching its UI warning.

**MadgwickFilter** (HBC 663912–664494):
- Initializes from gravity and integrates the quaternion derivative from angular velocity.
- Computes a normalized accelerometer objective/gradient and uses beta as the gradient-descent correction gain.
- If betaMag > 0 and all three magnetometer components are finite and the measured magnetic-field norm is within the implementation's accepted 10–200 µT interval, adds the magnetic objective/gradient correction scaled by betaMag.
- Normalizes the gradient when its norm is non-negligible; integrates and normalizes the quaternion.
- Invalid main inputs take the shared last-quaternion NaN-guard path. Invalid/absent magnetometer does not force the entire orientation update to fail; it leaves the update on the accelerometer/gyro correction path.

**MahonyFilter** (HBC 664519–664928):
- Initializes from gravity.
- Normalizes measured acceleration where its norm is non-zero.
- Rotates the predicted gravity direction from the current quaternion and computes an accelerometer cross-product error.
- If a finite optional magnetometer vector is present and its norm is 10–200 µT, calculates a magnetic-reference error as an additional correction term.
- Maintains a three-axis integral-error state, updated with kI × error × dt.
- Corrects gyro angular rate using the proportional accelerometer error (kP), optional magnetic error (kPMag internal gain) and integral error; integrates the quaternion derivative and normalizes.
- Returns the same gravity/user-acceleration/quaternion/Euler result structure. The UI-exposed kP and kI are configurable; kPMag is an internal implementation parameter, not a separately exposed Sensor Zoo slider in the inspected category definition.

**EKFFilter** (HBC 665328–666215; helper routines 665911–666215):
- Maintains quaternion orientation, a three-axis gyroscope bias estimate and a 6×6 covariance matrix.
- Initialization sets the quaternion from gravity, bias to zero and covariance diagonal to 0.1 for the first three state dimensions and 0.0001 for the three bias dimensions.
- The prediction step uses gyro minus estimated bias to propagate orientation and covariance using the process-noise setting.
- Accelerometer correction compares measured acceleration direction with quaternion-predicted gravity. The measurement covariance starts from accelNoise² and is increased when acceleration magnitude differs sufficiently from 9.81 m/s², reducing trust during non-gravitational acceleration.
- A finite optional magnetometer vector is accepted only when its norm is in the 10–200 µT interval; it supplies a second measurement update using magNoise².
- The shared Kalman update computes the innovation/covariance correction, updates the small-angle quaternion correction and gyro bias, then updates covariance.
- Invalid primary inputs return the last valid orientation via ahrsNaNGuard.

**VQFFilter** (HBC 666371 onward in the recovered class):
- This is a more stateful filter than the preceding quaternion-correction examples. Its implementation state includes gyro and accelerometer quaternions, acceleration/magnetic low-pass states, motion/rest detection, gyro-bias and bias-covariance state, and magnetic-disturbance detection/rejection state.
- The inspected default internal configuration enables motion-based bias estimation, rest-based bias estimation and magnetic-disturbance rejection. Internal defaults include biasSigmaInit=0.5, biasForgettingTime=100 s, biasClip=2, biasSigmaMotion=0.1, biasSigmaRest=0.03, restMinT=1.5 s, restFilterTau=0.5 s, restThGyr=2, restThAcc=0.5, magCurrentTau=0.05 s, magRefTau=20 s, magNormTh=0.1, magDipTh=10°, magNewTime=20 s, magNewFirstTime=5 s, magNewMinGyr=20, magMinUndisturbedTime=0.5 s, magMaxRejectionTime=60 s and magRejectionFactor=2.
- The Sensor Zoo UI exposes tauAcc=3 s and tauMag=9 s as the user parameters; the remaining values listed above are internal defaults, not user sliders.
- The constructor/setup computes low-pass coefficients from tauAcc/tauMag and the sampling intervals. It maintains independent gyro/accelerometer/magnetometer timing state. Its first 40 positive dt samples are collected; after sorting, the median cadence is used to set up coefficients. If the current cadence differs from that estimate by more than 20%, the filter reinitializes coefficients/state while preserving the current 6D quaternion and magnetic declination delta.
- Each update runs gyro and accelerometer paths, and runs the magnetometer path only when all three optional magnetic values are finite and the cadence is positive. Output uses getQuat6D when no valid magnetometer update is supplied, otherwise getQuat9D.
- The gyro path integrates bias-corrected angular velocity into gyrQuat. It includes rest detection and motion/rest-dependent gyro-bias estimation, with bias covariance/forgetting and clipping.
- The accelerometer path performs rest detection against a low-pass acceleration estimate, filters acceleration using tauAcc, and updates accQuat so the 6D result combines gyro integration and gravity correction.
- The magnetometer path tracks a reference magnetic-field norm and dip, candidate field changes and rejection/undisturbed timers. Disturbed magnetic updates can be rejected rather than immediately rotating the 9D heading.
- This class is fully present in the recovered 1.72 pseudo-source range 666371–668575; the internal update helpers are _setup, _updateGyr, _updateAcc and _updateMag. Runtime comparison is still required before a Kotlin implementation claims numerical VQF parity.

### Step-counter implementations

Both custom step filters calculate acceleration magnitude:

    magnitude = sqrt(x*x + y*y + z*z)

Both use the same fixed exponential smoothing:

    smoothed = 0.2 * magnitude + 0.8 * previousSmoothed

The first sample initializes the smoothed value directly. Each update advances elapsed time and time-since-last-step and returns the cumulative steps value.

**AdaptiveStepCounter** (HBC 668576–668751):
- Stores smoothed magnitudes in a rolling ring buffer.
- Starts evaluating once at least half the configured capacity is populated.
- Finds the current buffer minimum and maximum and sets the threshold to their midpoint.
- Requires peak-to-peak amplitude to be at least minAmplitude.
- Increments only on a below-to-above threshold crossing, and only when timeSinceLastStep >= cooldown.
- The ring capacity is supplied through the inherited filter/base-class construction. The HBC windowing class contains the capacity uses but the inherited constructor logic that converts windowSize and sample cadence into capacity is not decoded clearly enough here to state its exact rounding formula. Do not invent a sample-count formula.

**WindowedPeakStepCounter** (HBC 668773–668964):
- Stores {value: smoothedMagnitude, time: elapsedSeconds} samples in a rolling ring buffer.
- Waits until the configured ring capacity is full.
- Selects the sample approximately half a window behind the newest sample as the candidate peak.
- Scans the window to find its minimum and rejects the candidate if a later sample is greater than or equal to it; this makes the candidate a local maximum over the sampled window.
- Requires candidatePeak - windowMinimum >= minProminence.
- Requires timeSinceLastStep >= cooldown; on acceptance increments steps and resets the cooldown clock.
- The ring capacity's exact inherited conversion from windowSize remains unresolved for the same reason as AdaptiveStepCounter.

### Tilt-compensated compass

TiltCompensatedCompass (HBC 668984–669169) implements:

- A flat-device fallback when Gravity is absent or its magnitude is below 0.01: -atan2(magnetometerX, magnetometerY).
- With valid Gravity, normalizes the gravity vector, projects the magnetic vector into a horizontal reference plane using cross products, and calculates heading from the resulting horizontal axes.
- If the horizontal projection is near-degenerate (norm below 0.01), falls back to the flat-device bearing.
- Converts radians to degrees and normalizes into [0, 360).
- Applies EMA smoothing over the shortest circular angular difference: wrap the difference into [-180, 180], multiply by the configured smoothing alpha, add to the previous heading, and wrap the result into [0, 360).
- Returns magneticBearing.

This makes the smoothing parameter an angular interpolation factor, not a time constant. At alpha=1 the filter follows the current heading directly; at lower alpha it smooths the heading more heavily.

### 1.71 versus 1.72 algorithm-body comparison

The eight algorithm implementation windows were also compared independently of the category declarations. A normalized instruction-sequence comparison removes reconstructed source-line labels, register numbers and branch-target labels while retaining constants and executable pseudo-instructions. The observed similarity scores are:

| Class | 1.71 pseudo-source | 1.72 pseudo-source | Normalized similarity |
|---|---:|---:|---:|
| ComplementaryFilter | 663048–663313 | 663646–663911 | 98.87% |
| MadgwickFilter | 663314–663920 | 663912–664518 | 99.51% |
| MahonyFilter | 663921–664729 | 664519–665327 | 99.63% |
| EKFFilter | 664730–665770 | 665328–666368 | 99.71% |
| VQFFilter | 665771–667977 | 666369–668575 | 99.91% |
| AdaptiveStepCounter | 667978–668174 | 668576–668772 | 98.98% |
| WindowedPeakStepCounter | 668175–668385 | 668773–668983 | 99.05% |
| TiltCompensatedCompass | 668386–668919 | 668984–669517 | 99.63% |

The small remaining differences are generated base-class/import identifiers and decompiler module indices, not algorithm operation differences in the compared windows. Reproduce this static comparison with [scripts/compare_sensor_zoo_algorithms.py](../scripts/compare_sensor_zoo_algorithms.py), passing the 1.71 and 1.72 pseudo-source files. The comparison normalizes decompiler labels; it is not a formal proof and does not replace runtime numerical equivalence tests.

### Algorithm-level caveats

- The common AHRS wrapper skips invalid/non-positive dt and dt >= 1 second before calling its filter. This is outside the individual algorithms and applies across the configured gyro-driven orientation filters.
- The Step Counter wrapper likewise drives custom filters from Accelerometer events and derives dt from nanosecond timestamps; its input sample period therefore affects ring-buffer timing/window population.
- The report's HBC offsets above are decompiler navigation anchors. The native numeric result of each algorithm must still be compared with original APK output under known input fixtures.
- Basic Bearing system mode is a separate simple magnetometer path; it is not the same implementation as the custom tilt-compensated filter.

## 8. 1.71 versus 1.72

The built-in category definitions, system defaults, filter labels, parameter names/ranges/defaults, input roles, driver sensors, fallback mappings, requirement declarations and enabler declarations match in the inspected 1.71 and 1.72 Hermes pseudo-source.

Matched category/filter anchors:

| Definition | 1.71 | 1.72 |
|---|---:|---:|
| Orientation (AHRS) | 670434 | 671032 |
| Adaptive Threshold | 671011 | 671609 |
| Windowed Peak Detection | 671060 | 671658 |
| Tilt-Compensated Compass | 671233 | 671831 |
| Linear Referencing | 671393 | 671991 |
| getFusionRequirementsStatus | 571956 | 572200 |
| confirmEnableFusionRequirements | 572465 | 572709 |
| Discard Changes? parameter reset flow | 1168391 / 1180982 | 1170300 / 1182893 |

The offsets move because the bundles differ in length and earlier code layout. The inspected declarations and values are semantically identical. This comparison does not substitute for runtime comparison of the numerical output from each algorithm.

## 9. Runtime fixtures still required

- Compare System Orientation/Gravity/Accelerometer outputs with every custom AHRS mode on supported devices.
- Verify quaternion and Euler mapping, axis/sign transforms, gravity replacement and user acceleration output.
- Test missing/unavailable AccelerometerUncalibrated and fallback to Accelerometer.
- Test gap, backwards timestamp, zero dt and >=1 second dt handling for all custom processors.
- Compare step counts, double-count rejection, phone placement, cadence changes and reset behaviour for System, Adaptive and Windowed modes.
- Test Compass flat versus tilted, missing Gravity, magnetic disturbances and smoothing response.
- Test routes with numeric labels, named labels, mixed labels, duplicate points, invalid coordinates, too many points and MAX_POINTS boundary.
- Test route projections at the start/end, sharp corners, off-route fixes, repeated/backwards timestamps, long gaps, high speeds and GPS jumps.
- Verify requirement prompts and automatic enabling for every filter; verify Cancel/Enable and Nevermind/Continue paths.
- Change a sensor speed/permission/coordinate-cloaking setting while a custom filter is active and verify the category's fallback to System mode.
- Test Discard Changes? with customized parameters and verify fresh defaults are persisted.
- Test zooSystemBackup on/off and confirm generated System<source> CSVs and their matching sample periods.
- Compare all fixtures between 1.71 and 1.72; static declaration equality alone does not prove runtime output equality.

## 10. Evidence anchors

All line numbers below are reconstructed Hermes pseudo-source lines in the relevant original APK bundle:

- Category/filter declarations and all parameter maps:
  - 1.71 Orientation 670434 onward; Step Counter 671011 onward; Compass 671233 onward; Location 671393 onward.
  - 1.72 Orientation 671032 onward; Step Counter 671609 onward; Compass 671831 onward; Location 671991 onward.
- makeEnabler and requirement declarations: 670681–671031 (1.72).
- requirement status/check/enable/confirmation helpers: 572200–572717 (1.72).
- settings mode selection, defaults and Discard Changes? prompt: 1182528–1182895 (1.72).
- route geometry encoder/decoder and validation: 670363 onward (1.72).
- RoutePositionFilter projection: 669518–669849 (1.72).
- SensorZooSectionsScreen: 1534932 onward (1.72).
- event-time processor construction and output mapping: gotData 1437863–1438650 (1.72).
- local System<replaces> descriptor creation when zooSystemBackup is enabled: recording start setup 1442778–1442916 (1.72).
