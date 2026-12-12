> **Parked / out of active scope.** The current parity work is limited to recordings, exports, sensor configuration, recording-time filters, naming, and ordinary Network/WiFi/Bluetooth capture. This Rule Engine analysis is retained as reference material only; do not implement it as part of the active TODO unless the scope changes.

# Original Sensor Logger 1.71 — Rule Engine analysis

**Reference:** com.kelvin.sensorapp 1.71, Hermes HBC99  
**Primary source:** archived deep-dive session 7, cross-checked against raw pseudo-source around 1467040–1469835, 1435631–1436690 and 1440395–1440465.  
**Rebuild scope:** local automation only. MQTT transport, Meshtastic mirroring, cloud/study workflows and external services are excluded.

## 1. What the Rule Engine does

The Rule Engine is a recording-session automation engine, not a sensor-data filter. When enabled it evaluates configured rules on incoming data points and at least once every 60 seconds. A rule is a set of AND conditions; multiple rules are evaluated independently (OR across rules). Actions run in the rule's stored order.

Settings and defaults recovered from the original:

| Setting | Default | Effect |
|---|---|---|
| rulesEnabled | false | Enables evaluation during recording. |
| rules | empty array | Ordered rule definitions. |
| rulesLogging | true | Persists satisfied-condition / action history in Rules.csv. |
| rulesRateLimit | Default | Enables the default notification/tone rate limits; Unrestricted disables them. |

Rules are inactive outside an active recording. The UI warns that every sensor needed by a sensor or geofence condition must be enabled in the Logger first.

## 2. Recording lifecycle and pipeline position

At recording start the original:

1. Reads the four settings above and clears the live rule log.
2. Removes rules whose sensor conditions depend on disabled sensors; a geofence condition also requires Location.
3. Normalizes sensor picker names into event names (for example LinearAcceleration → linear acceleration).
4. Adds a Rules stream descriptor when the Rule Engine itself is enabled.
5. Creates the evaluator and a 60-second interval; disposes that interval at recording end.

For each data event, the engine evaluates rules before the normal recording transform/write path. If the evaluator says the recording is paused, the event is discarded before it reaches the CSV path. Annotation and Rules events are ignored by the evaluator to prevent feedback loops.

The 60-second timer evaluates the cached latest values with no new event name. This permits duration/time/weekday rules to continue progressing while no sensor data arrives and gives pause/resume rules a path to recover from a paused event stream.

## 3. Rule schema

A rule has this shape:

    { if: Condition[], then: Action[], triggerOnChange?: boolean }

Conditions inside if must all hold. The triggerOnChange property selects On Change versus Every Time behavior.

### Condition types

| Type | Fields | Meaning |
|---|---|---|
| sensor | sensor, measurement, operator, value | Compare the latest value (or instantaneous change rate) from a selected sensor stream. |
| geofence | circle: latitude, longitude, radius; or polygon | Test latest Location fix against a circle or polygon. Circle radius is in kilometres. |
| duration | operator, value | Seconds elapsed since the Rule Engine/recording session began. |
| time | operator, value (HH:MM), timezone | Compare the event time with today's selected local or UTC clock time. |
| weekday | operator, value, timezone | Compare the event's weekday name (lowercase) in local or UTC time. |
| bluetooth | field, operator, value | Compare a field in the latest decoded Bluetooth event. |
| mqtt | operator, value, messageWindow | Compare a received MQTT message. **Out of rebuild scope.** |

Numeric operators: >, ≥, <, ≤, =, ≠, reported as. Text operators: =, ≠; MQTT message operators: message exactly matches, message contains; time operators: before, after; geofence operators: inside, outside.

Equality is strict except that a non-empty numeric threshold string is converted to a number when the measured value is neither boolean nor bigint. A sensor condition whose measurement name ends in change rate uses the engine's cached per-second delta rather than the absolute latest value.

### Sensor measurement catalogue

The original picker exposes measurements for accelerometer, gravity, gyroscope, magnetometer, orientation, compass, barometer, location, microphone, wrist motion, pedometer, light, heart rate, headphone motion, battery, brightness, network and activity. Important local examples:

- Inertial: x, y, z, magnitude, and magnitude change rate.
- Orientation: pitch, roll, yaw, qx, qy, qz, qw.
- Compass: magneticBearing and its change rate.
- Barometer: pressure, relativeAltitude.
- Location: altitude, bearing, accuracy fields, latitude, longitude, speed, alongTrack, crossTrack, and text routeValue.
- Battery: batteryLevel, batteryState, lowPowerMode, and batteryLevel change rate.
- Network: connection flags, type, strength, SSID/BSSID, IP address, frequency, cellular generation and carrier.
- Bluetooth: decoded payload fields.
- Motion devices: acceleration, rotation-rate, gravity and quaternion components.

Magnitude measurements are calculated lazily from component fields when they are not already present.

## 4. Cache and timing semantics

The evaluator caches the last sample per event name, including its values, event timestamp and receipt time.

- Sensor, Bluetooth, MQTT and Location-related cached data becomes stale after **30 seconds**; stale values do not satisfy a condition.
- Change rates are computed only when the previous sample exists and the sample delta is strictly positive and below **30 seconds**. For numeric fields present and non-null in both samples, rate = (current − previous) / elapsed seconds.
- A zero/negative or 30-second-or-longer gap does not generate a fresh change rate.
- The engine start time is the baseline for Recording Duration.
- Wall-clock helpers can include the configured NTP clock offset; time comparisons also have a local/UTC selection.

### On Receipt / reported-as edge case

The raw evaluator has an explicit gate: for reported as or messageWindow == on receipt, it requires the incoming event name to equal condition.type.

The evaluator is called with the actual event name (accelerometer, location, mqtt, bluetooth, etc.). Therefore this comparison is naturally consistent for mqtt and bluetooth, but appears inconsistent for sensor conditions: the incoming name is normally accelerometer while the condition type is the literal sensor. This suggests reported as / on receipt on ordinary sensor conditions may never pass in this build. Treat this as an observed original-app quirk unless a further wrapper is found that rewrites the event name.

## 5. Condition algorithms

### Sensor

Uses the cached sample for the named sensor, or the change-rate cache when the measurement requests a change rate. Missing, null or stale values fail. magnitude, accelerationMagnitude and rotationRateMagnitude are calculated from their component triples if necessary. routeValue is coerced to string for text comparison.

### Geofence

Circle mode uses the haversine distance with Earth radius **6,371,000 m** and compares it with radius × 1000. Polygon mode uses ray casting against the supplied {latitude, longitude} vertices. A Location cache older than 30 seconds fails the condition.

### Duration

elapsedSeconds = receivedAt / 1e9 − engineStartSeconds.

### Time

Parses HH:MM, constructs today's comparison time in the selected timezone, then compares the incoming event timestamp with that wall-clock timestamp. Use two time conditions (one before, one after) for a time window.

### Weekday

Converts the event timestamp to a weekday name: sunday through saturday. UTC mode adjusts the date before reading the day. Equality/inequality operators are used.

### Bluetooth

Uses the latest normalized bluetooth-data cache, rejects values older than 30 seconds, then compares the requested field. Numeric comparison is used when both sides convert to finite numbers and the threshold is not empty; otherwise comparison is textual.

### MQTT — excluded

The original base64-decodes the latest MQTT message, checks message age and applies exact-match/contains. Keep the serialized condition recognizable for import diagnostics if desired, but do not implement a transport or allow it to trigger local actions in this local-only rebuild.

## 6. Trigger behavior

- **Every Time:** actions fire on each evaluation pass where every condition is true.
- **On Change:** actions fire on a false-to-true transition of the rule's condition state.
- A rule containing an on receipt condition has event-arrival-driven behavior irrespective of trigger mode.
- Rules are evaluated sequentially in configured order.

## 7. Actions and local-scope decision

| Action | Original behavior | Rebuild decision |
|---|---|---|
| sensor | Changes sampling period for a sensor group; supports numeric period, pause, resume. | **Implement locally.** Needs a dynamic scheduler, not just changing a preference. |
| notification | Creates a local notification and console alert; rate-limited per rule/action. MQTT string templating can fill title/body. | **Implement locally** with simple local text; no remote push or transport mirror. |
| tag | Adds a tag to a Set, rejects reserved names and tags longer than 20 characters; tags are attached to the recording at end. | **Implement locally.** Merge tags into .sensorlogger-local.json at finalization. |
| annotation | Writes an Annotation event with the event timestamp; text is limited to 500 characters and also shown in the Logger ticker. | **Implement locally.** Use Annotation.csv and its timestamp/elapsed columns. |
| end | Ends recording once; a special explanatory alert is shown when triggered in the first 10 seconds. | **Implement locally.** |
| pause | Pauses the recording event path. Subsequent sensor data is dropped until resumed. | **Implement locally**, with explicit paused state and timer evaluation. |
| resume | Resumes the paused recording path. | **Implement locally.** |
| tone | Plays a selected sound; rate-limited to once every 3 seconds under Default rate limit. | Optional local implementation. |
| MQTT message actions / remote integrations | Depends on MQTT or other external transport. | **Exclude.** |

Notification default rate limits: at most once per 5 seconds for On Change rules and once per 60 seconds for Every Time rules, per rule/action key. Unrestricted bypasses these limits. Tone is limited to once every 3 seconds. Notification title/body/icon limits in the original are 200/500/200 characters; local text fields can retain compatible validation without adding long UI strings.

Sensor sampling action groups:

- accel, grav, gyro, orient & mag: accelerometer, accelerometeruncalibrated, gravity, gyroscope, gyroscopeuncalibrated, orientation, totalacceleration, magnetometer, magnetometeruncalibrated.
- barometer: barometer.
- location: location, locationnetwork, locationgps.
- microphone: no entries in the recovered group map.

Numeric values are passed through parseInt before the runtime adjustFrequency call. pause / resume in the sensor action use a separate sensor-sampling pause flag from the global recording pause action.

## 8. Rules.csv and recording tags

When enabled, the original adds a Rules stream descriptor. With Rules Logging on, each satisfied condition writes a rules event with a human-readable text field at the adjusted event timestamp. The log describes condition satisfaction, rule triggering, and alert lines. It is not the same as the recording-level tag list.

At recording end, original recording tags are composed from existing/study tags plus the Rule Engine's accumulated extraTags. In the rebuild, only local tag persistence is in scope: merge those rule-generated tags into .sensorlogger-local.json; do not recreate study tags or cloud sync fields.

## 9. Rule editor and gallery

Original UI surfaces include Rule Engine settings, ordered rule list, rule editor, per-rule trigger-mode sheet, duplicate/delete actions, gallery presets, Rules Logging and Rate Limit settings. The gallery has twelve examples (geofence, battery saver, shake-to-annotate, movement, train Wi-Fi, timing, heart rate, weak GPS, pressure/approach, voice/end and long-recording notifications).

These gallery entries should be treated as examples, not as the formal specification. In particular, remote or device-specific recipes should be removed or disabled in the local rebuild rather than presented as functional.

## 10. Explicitly excluded integrations

- MQTT condition transport and MQTT template variables.
- Meshtastic notification mirroring and any other radio/network relay.
- Cloud/study tags and study recording state.
- External sharing or upload actions.

The local Rule Engine does not require these integrations to implement sensor, geofence, duration, time, weekday and Bluetooth conditions, or the local actions listed above.

## 11. Evidence confidence and unresolved items

- **High confidence:** settings defaults, schema, action/condition names, 60-second tick, cache/staleness windows, change-rate formula, circle/polygon geometry, action limits/rate limits, Rules.csv event shape, tag aggregation, event-pipeline pause behavior.
- **Observed quirk:** incoming event name is compared directly to condition type for reported as / on receipt; ordinary sensor conditions appear mismatched.
- **Implementation-dependent:** exact scheduling response of native adjustFrequency, Android background execution limits, local notification behavior.
- **Not required for the local target:** MQTT payload decoding/template resolution, Meshtastic mirroring, study tag merging.
