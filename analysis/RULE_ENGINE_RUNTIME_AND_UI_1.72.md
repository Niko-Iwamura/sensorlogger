# Sensor Logger Android 1.72 — local Rule Engine runtime and UI contract

**Target:** original Android 1.72 only  
**Branch:** inspect-original-apks  
**Evidence:** Hermes v99 pseudo-source from the original 1.72 bundle.  
**Evidence class:** static source reconstruction. No original-device rule execution fixture was run.

## 1. Result and rebuild scope

The original APK contains a local rule engine that evaluates conditions during a recording and can change sensor sampling, add tags, write annotations, pause/resume/end the recording, show notifications and play tones. This is a genuine local recording feature, not part of Sensor Zoo and not the remote Skills/MCP marketplace.

The local rebuild should treat the rule engine as an event-driven subsystem with an explicit rule model, condition evaluator, action dispatcher, transition state, per-source value cache, rate limiter and optional log stream.

The MQTT condition and MQTT template-substitution branches exist in the original, but MQTT/cloud transports are outside the chosen local-only rebuild scope. The other condition/action families remain relevant independently of those transports.

## 2. Persisted state and defaults

The app stores these Rule Engine properties in the same persisted settings object under AsyncStorage key state:

| Property | Getter behavior when missing/null | Default |
|---|---|---|
| rulesEnabled | getRulesEnabled returns false | false |
| rules | getRules returns empty array | [] |
| rulesLogging | getRulesLogging returns true | true |
| rulesRateLimit | getRulesRateLimit returns "Default" | "Default" |

HBC settings helpers:
- getRulesEnabled / setRulesEnabled: **573992–574020**.
- getRules / setRules: **574102–574130**.
- setRulesLogging / getRulesLogging: **574131–574159**.
- setRulesRateLimit / getRulesRateLimit: **574160–574188**.
- The persisted settings-key list contains all four properties at **575799**.

The Rules Editor reads the store's enabled flag and rules array. The engine is conditionally created by the recording event-ingestion setup when rules are enabled; it is not a permanent background daemon. The engine exposes an evaluation callback and a stop/cleanup callback. The Logger event pipeline resets rule state before constructing it (HBC gotData, **1437607–1437671**).

### Rule object

The Add Rule handler creates this default object:

~~~javascript
{
  if: [],
  then: [],
  triggerOnChange: true
}
~~~

HBC AddNewRuleBlock: **1527314 onward** (the literal object is around **1527559–1527580**).

- if is the ordered list of conditions for the block.
- then is the ordered list of actions to dispatch when the conditions pass.
- triggerOnChange: true selects edge-triggered behavior by default.
- Rule array order is meaningful: the help/editor copy says rules execute top-to-bottom.

## 3. UI entry points and limits

### Rules Editor

**Component:** RulesEditorScreen, HBC **1526596**.

The editor shows:
- Title Rule Engine.
- Subtitle: automation during a recording session based on sensors, location and time; rules are evaluated in order; actions fire when all conditions in the same block are met.
- A top-level enable switch.
- Help & Tips, Examples & Gallery, and Advanced links to Rules Help, Rules Gallery, and Rules Settings.
- An empty state: No Rules, with Add Rule and Gallery affordances.
- A draggable rule list; long press reorders rules.
- A maximum-rules alert.
- An invalid/incomplete-rule guard when leaving or applying edits; the UI warns that some blocks are incomplete and offers the user a choice to discard or continue editing.
- A context flag for studies; prescribed study rules are not freely editable.

The editor has a hard maximum of **100 rules** (closure limit initialized to 100). It also caps each rule at **50 conditions** and **50 actions** (two closure limits initialized to 50). The screen additionally checks the subscription helper's freeTierLimits.rules; its copy says multiple rules are subscriber-only. The exact free-tier numeric allowance is supplied by the subscription configuration and should not be hardcoded from this component.

**Anchors:** RulesEditorScreen **1526596–1527313**; limit initialization at **1527600 onward**; AddNewCondition **1527314–1527530**; AddNewRuleBlock **1527531–1527629**.

### Trigger mode

**Component:** RuleTriggerScreen, HBC **1529106 onward**.

The two options are:

- **Every Time:** actions fire repeatedly while all conditions remain true.
- **On Change:** actions fire only when conditions first become true; the state resets when any condition becomes false, allowing a later transition to trigger again.

The screen text explicitly says rules are evaluated on every data point and at least once every 60 seconds. The selected mode writes triggerOnChange = true for On Change and false for Every Time.

### Advanced settings

**Component:** RulesSettingsScreen, HBC **1528908**.

It contains two controls:

1. **Rules Logging.** When enabled, rule evaluation history is recorded alongside the sensor data and is viewable/exportable. The screen warns that long-running recordings can produce a large log. Live messages remain available in the Console regardless of this setting.
2. **Rate Limit.** Values are Default and Unrestricted.

Default limits, taken directly from the UI copy:
- Notifications: at most once every **5 seconds** for On Change rules, or once per **60 seconds** for Every Time rules.
- Sounds: at most once every **3 seconds**.

Unrestricted removes the notification and sound rate limits. The UI warns that Every Time rules can fire on each data point and flood the user with notifications/sounds.

### Notification editor

**Component:** NotificationEditorScreen, HBC **1529336 onward**.

The notification action's title/message/icon fields can be edited. The default title/message token is conditionTriggered; the default icon comes from DEFAULT_NOTIFICATION_ICON. The notification resolver accepts configured title/body strings and can expand the app's template values. The notification handler also supports an empty body.

### Gallery and Help

**Components:** RulesGalleryScreen **1527631**, RulesHelpScreen **1528391**, WhatAreRulesFor **1528605**.

The gallery includes 13 built-in templates:
1. Geofencing Magic
2. Sleeping Giant
3. Battery Saver
4. Shake to Annotate
5. On the Move
6. When I Board a Train
7. Complex Timing
8. On Elevated Heart Rate
9. When GPS Signal is Weak
10. End On Final Approach
11. Shout to End!
12. Recording Too Long!?
13. Let Me Know!

Templates demonstrate local combinations of geofence, time, weekday, sensor thresholds, dynamic sampling, pause/resume/end, annotation, tag, notification and tone actions. The Gallery has an explicit study guard: users in a study with prescribed rules are told to leave the study before applying/modifying a template.

Help copy states:
- Rules operate only during a recording session.
- All conditions in one rule must be met.
- Rules are evaluated top-to-bottom.
- Evaluation occurs for every new data point and at least once per minute.
- Latest values are cached for up to 30 seconds; multi-sensor conditions therefore require the participating sensors to report close enough in time.
- OR logic is expressed by multiple separate rules.
- Unused rules should be removed to improve performance.
- Rule evaluation messages can be viewed live in Console and later in the recording.
- HTTP Push / MQTT / Study-related usage examples are part of the original broader app, not all part of local-only parity.

## 4. Condition schema

Seven condition families are declared by the 1.72 engine:

| Type | Default object shape | Meaning |
|---|---|---|
| Sensor | {type:"sensor", sensor, measurement, operator, value} | Compare a selected sensor field or derived measurement. |
| Time | {type:"time", operator, value, timezone} | Compare the current time to a configured time, in Local or UTC mode. |
| Weekday | {type:"weekday", operator, value, timezone} | Compare the current weekday (Sunday–Saturday), with timezone. |
| Recording Duration | {type:"duration", operator, value} | Compare elapsed recording duration. |
| Location Geofence | {type:"geofence", operator, longitude, latitude, radius} plus optional polygon | Circle conditions use Haversine distance; polygon conditions use even-odd ray casting. The latest Location event must be no older than 30 seconds. Circle radius is km; Inside is inclusive and Outside is strict. Malformed truthy polygon data can satisfy Outside. Full geometry/UI details are in [the Map Selector and geofence report](GEOFENCE_MAP_SELECTOR_AND_RULE_EVALUATION_1.72.md). |
| MQTT | {type:"mqtt", operator, value, messageWindow} | Match an incoming MQTT message, either on receipt or within a 30-second receipt window. Remote feature; excluded from local core. |
| Bluetooth | {type:"bluetooth", field, operator, value} | Compare a decoded Bluetooth field. |

HBC condition templates and option lists: **1471515–1471541**.

### Supported sensor namespaces

The measurement definition map contains 18 sensor keys:

accelerometer, gravity, gyroscope, orientation, magnetometer, compass, barometer, location, microphone, wristMotion, pedometer, light, heartRate, headphone, battery, brightness, network, and activity.

This is the Rule Engine's schema catalogue, not a guarantee that every source exists on every device. In particular, the Android 1.72 adapter does not provide a Headphone sensor; see [Android Headphone capability](ANDROID_HEADPHONE_SOURCE_CAPABILITY_1.72.md).

| Sensor | Measurements exposed to rules |
|---|---|
| Accelerometer | x, y, z, magnitude, magnitude change rate |
| Gravity | x, y, z, magnitude, magnitude change rate |
| Gyroscope | x, y, z, magnitude, magnitude change rate |
| Orientation | pitch, roll, yaw, qx, qy, qz, qw |
| Magnetometer | x, y, z, magnitude, magnitude change rate |
| Compass | magneticBearing, magneticBearing change rate |
| Barometer | pressure, relativeAltitude, pressure change rate, relativeAltitude change rate |
| Location | altitude, bearing, bearingAccuracy, horizontalAccuracy, latitude, longitude, speed, speedAccuracy, verticalAccuracy, alongTrack, crossTrack, routeValue, plus selected altitude/bearing/latitude/longitude/speed change rates |
| Microphone | dBFS, dBFS change rate |
| Wrist Motion | rotationRateX/Y/Z, gravityX/Y/Z, accelerationX/Y/Z, quaternionW/X/Y/Z, accelerationMagnitude, rotationRateMagnitude |
| Pedometer | steps |
| Light | lux, lux change rate |
| Heart Rate | bpm |
| Headphone | accelerationX/Y/Z, devicelocation, gravityX/Y/Z, pitch/roll/yaw, quaternionW/X/Y/Z, rotationRateX/Y/Z, magnitudes and selected change rates |
| Battery | batteryLevel, batteryState, lowPowerMode, batteryLevel change rate |
| Brightness | brightness, brightness change rate |
| Network | type, isConnected, isInternetReachable, isWifiEnabled, isConnectionExpensive, ssid, bssid, strength, ipAddress, frequency, cellularGeneration, carrier |
| Activity | activity |

Measurement metadata includes numeric float, text and Boolean fields. The Rule Engine also derives magnitude and selected change-rate values from adjacent source events. The change-rate path uses the per-source prior value/time cache and a freshness bound; do not treat it as a sensor hardware measurement.

**Anchors:** sensor-to-measurement map **1471542–1471804**; operator arrays **1471805–1471820**.

### Operators

The engine declares these operator sets:

- Numeric comparison: >, ≥, <, ≤, =, ≠.
- Text/Boolean comparison: =, ≠.
- Time comparisons: before, after.
- Weekdays: sunday through saturday.
- Geofence: inside, outside.
- Bluetooth: numeric comparisons plus reported as.
- MQTT: message exactly matches, message contains.

The shared isOperatorMet helper implements numeric ordering/equality, strict match/equality and substring contains. The Bluetooth reported as operator is equality against the selected decoded field. The UI option catalog is in HBC **1471805–1471820**; helper #21772 begins at **1469007**.

### Location geofence behavior

The Map Selector is a local Rules Editor child screen for circular and polygonal geofence geometry. Its route, defaults, coordinate/address search, radius slider, vertex editing, beforeRemove save behavior and raw HBC evidence are detailed in [GEOFENCE_MAP_SELECTOR_AND_RULE_EVALUATION_1.72.md](GEOFENCE_MAP_SELECTOR_AND_RULE_EVALUATION_1.72.md).

The evaluator branch itself is now statically closed:

- It requires a cached Location source whose receivedAt is within 30 seconds of current engine time. Missing or stale Location makes the condition false for both operators.
- Circle mode calculates Haversine distance in metres using Earth radius 6,371,000 m, converts the stored radius from km to metres, then compares distance <= radius for Inside and distance > radius for Outside. Equal-to-radius is Inside.
- Polygon mode checks an array with at least three points and uses even-odd ray casting over latitude/longitude edges. The Outside operator negates the computed inside flag.
- A truthy malformed polygon (non-array or fewer than three points) leaves the inside flag false; on a fresh Location fix that means Outside can pass. Ordinary Map Selector UI blocks returning fewer than three vertices, but malformed imported data can still reach this evaluator.

**Source:** evaluateRules inner function #36018, HBC geofence branch **1469596–1469764**, raw function offset 0x008b0f04; isOperatorMet #21772 at offset 0x006bfa2a.

### Sensor availability filtering

Before execution, filterRulesToRelevantSensors examines the rule's condition list:
- A sensor condition is retained only if its source is already in the active set or the app's enabled-source predicate accepts it; accepted sources are added to the relevant set.
- A geofence condition similarly requires Location to be active/enabled.
- Non-sensor conditions do not add a hardware source.

This is why a rule schema entry is not equivalent to an available live source. Keep disabled/missing-sensor rule behavior explicit in the rebuild rather than treating null data as a failed comparison with no diagnostic.

## 5. Runtime evaluation model

### Scheduling and value cache

The engine implementation is exported as rulesEngine by module **3037**, with evaluateRules, resetRuleState, formatRules and filterRulesToRelevantSensors.

- The event pipeline calls the engine's evaluation callback for incoming transformed source data.
- The engine also creates a setInterval tick at **60,000 ms**; the tick runs the current rule set even if no new sensor event arrives.
- The engine maintains a latest-value cache per source, with values, event time and receivedAt.
- Cached values are treated as fresh for **30 seconds**. The Rules Help UI explicitly describes that bound.
- Rules are iterated in their stored list order.
- Conditions within a rule are checked through if.every (AND semantics). Separate rule blocks are the supported way to express OR.
- The default triggerOnChange: true stores edge state: it fires when the full condition set transitions to true, and becomes eligible again after a later false evaluation. Every Time skips that edge-only restriction and can fire repeatedly while conditions remain true.
- resetRuleState clears the state used for pause/edge tracking and creates a fresh tag Set.
- Incoming annotation and rules events are excluded from normal rule input so generated actions/logs do not recursively trigger rules.
- Raw bluetooth scan events are not used as decoded-field condition input. The bluetooth-data-* path can be normalized and cached for Bluetooth rules, including parsing the _decoded serialization used by variable-format decoders.

**Anchors:** evaluateRules **1469145 onward**; rulesEngine **1470963–1471331**; resetRuleState **1470949–1470962**; filterRulesToRelevantSensors **1471395–1471471**; 60-second interval literal at **1471053–1471105**; 30-second cache checks around **1469243–1469247** and **1471150–1471164**.

### Rule logs

When a condition passes, the engine generates a human-readable log line. With rulesLogging=true, it appends a row through recordNewData with:

~~~javascript
{
  name: "rules",
  time: eventTime,
  values: { text: "..." }
}
~~~

This becomes the rules recording stream (normally rules.csv). Live messages are also sent to the app's rule log/Console path independently of whether persisted logging is enabled.

### Rule ordering and state

The engine evaluates rule blocks sequentially in the array order. Each rule's if list must pass before its then actions are traversed. This means multiple rule blocks can express OR, but actions from earlier rules may occur before later rules are evaluated. Preserve order and do not parallelize action execution without an explicit compatibility decision.

## 6. Action schema and behavior

Eight action families are declared:

| Action | Default shape | Static behavior |
|---|---|---|
| Sensor | {type:"sensor", sensor, sampling} | Changes sampling for a supported source group using the recording manager's adjustFrequency. |
| Notification | {type:"notification", message:"conditionTriggered", icon:DEFAULT_NOTIFICATION_ICON} | Resolves title/body/icon, triggers a notification and writes a live rule-log line. |
| Tag | {type:"tag", tag} | Resolves a template if configured; calls the shared reserved-tag check and then compares string length with MAX_TAG_LENGTH before adding to the active recording tag Set. Static HBC traces that export to the i18n module namespace (module 1319), not a numeric limit, so the length guard is likely ineffective by JavaScript object-to-number coercion; see [Tags screen and recording tag semantics](TAGS_SCREEN_AND_RECORDING_TAG_SEMANTICS_1.72.md). |
| Annotation | {type:"annotation", annotation} | Resolves the text and emits recordNewData({name:"annotation", time, values:{text}}). |
| End recording | {type:"end"} | Uses a one-shot guard and invokes the captured recording-end route; the engine schedules a user-facing end alert. |
| Pause recording | {type:"pause"} | Uses the pause-state guard and invokes the captured recording pause method. |
| Resume recording | {type:"resume"} | Uses the resume-state guard and invokes the captured recording resume/start method. |
| Play sound | {type:"tone", tone} | Plays the selected tone; rate-limit logic can suppress repeat sounds. |

### Shared tag-length guard — apparent source defect

The Rule Engine tag action obtains MAX_TAG_LENGTH from the same helper module as TagsScreen. That helper's factory is module 1814 / HBC function #1821; dependency slot 29 resolves to module 1319, the i18n module. The exported MAX_TAG_LENGTH getter #15555 returns that slot directly. The tag action compares tag.length > MAX_TAG_LENGTH before adding the value, and the shared Tags screen performs the same comparison.

Because module 1319 exports language/i18n functions and no numeric MAX_TAG_LENGTH, the shared value is an ordinary module namespace object. Standard JavaScript relational coercion converts it to NaN, making the greater-than test false. Static source therefore predicts that neither the Tags editor nor the Rule Engine tag action rejects over-length strings through this guard. This is a likely original-app defect, not a confirmed runtime observation. The intended numeric limit remains unknown; do not borrow the separate Route Editor label limit of 32.

**Raw proof:** module 1814 dependency ID list at pseudo-source **673639**; raw factory #1821 dependency index 29 at offset 0x08fb and environment store slot29 at 0x0904; getter #15555 at offset 0x00607ee6; module 1319 exports at **532662–532441**; Rule Engine tag-action comparison around **1470419–1470430**.
### Sensor sampling action values

The UI/engine defines four sampling targets:

- accel, grav, gyro, orient & mag
- barometer
- location
- microphone

The numeric interval choices are 0, 5, 10, 100, 1000, 5000, 10000, and 100000 milliseconds. 0 is the Max/fastest setting. For the grouped inertial target, the action updates accelerometer, accelerometeruncalibrated, gravity, gyroscope, gyroscopeuncalibrated, orientation, totalacceleration, magnetometer and magnetometeruncalibrated. Barometer updates only Barometer. Location updates location, locationnetwork and locationgps.

Microphone has a separate pause/resume sampling-action path rather than being added to the numeric adjustFrequency descriptor list. This interacts with the recording's microphone/recording handle and must not be conflated with pausing the entire Android sensor pipeline.

**Action anchors:** then dispatch HBC around **1470093–1470480**; sampling map and intervals around **1470450–1470500** and constants **1471821–1471854**.

## 7. Gallery templates

The 13 bundled templates provide useful acceptance-test seeds:

| Template | Intended behavior |
|---|---|
| Geofencing Magic | Enter/leave a place using Location; supports Circle/Polygon hints. |
| Sleeping Giant | Reduce sampling and pause early; later resume and restore higher rates. |
| Battery Saver | Lower sampling when battery is low or when unplugged/charging state changes. |
| Shake to Annotate | Detect an acceleration event and add a timestamped annotation. |
| On the Move | Record only while Location speed indicates movement. |
| When I Board a Train | Use Wi-Fi SSID as a proxy for a moving/geographic condition. |
| Complex Timing | Combine time-of-day and weekday constraints with timezone selection. |
| On Elevated Heart Rate | Change Location sampling when heart rate is elevated (watch source required). |
| When GPS Signal is Weak | Adjust Location sampling when horizontal accuracy indicates weak GPS. |
| End On Final Approach | Combine Barometer altitude/pressure and elapsed duration to end recording. |
| Shout to End! | Use Microphone dBFS threshold to end recording. |
| Recording Too Long!? | Repeated duration reminder; use a range to avoid repeated alerts. |
| Let Me Know! | Notify before another action as a debugging/reminder aid. |

**Anchor:** RulesGalleryScreen **1527631–1528390**; template declarations approximately **1528140–1528360**.

## 8. Rebuild requirements and deliberate boundary decisions

1. Implement a deterministic local evaluator with source/event cache, 30-second freshness, 60-second tick, rule ordering, AND/OR-by-separate-rule semantics and explicit On Change/Every Time transition state.
2. Keep rules, enabled state, logging preference and rate-limit preference in durable settings. Preserve the observed missing-value defaults.
3. Validate rule object shape and supported condition/action payloads before persistence and execution. Do not reproduce the 100-rule/50-condition/50-action UI ceilings or any plan/entitlement limit; allow larger valid rule collections subject to actual memory, storage and execution constraints.
4. Implement the supported local condition families first: sensor, time, weekday, duration, geofence and decoded Bluetooth. MQTT remains excluded unless that feature is intentionally brought back.
5. Implement the local actions: sampling, tag, annotation, end, pause/resume, notification and tone. Keep camera/microphone recorder state and sensor-manager state distinct.
6. Ensure rule-triggered annotation/log records are excluded from recursive evaluation.
7. Make execution order and action completion semantics explicit. The original applies actions in order; a Kotlin implementation should not silently dispatch them concurrently.
8. Treat the original dynamic rules as privileged local automation. MQTT message template substitution and remote HTTP Push examples are not part of the local baseline.
9. Do not copy the original rule parser/evaluator's implicit Number() coercions without tests. Preserve typed numeric/text/Boolean values and record any intentional normalization change.
10. Surface missing/disabled sensor sources to the user rather than silently treating a rule as false without a diagnostic.

## 9. Validation matrix still open

- [ ] New empty rule, one rule, multiple rules, more than 100 rules and rules with more than 50 conditions/actions; verify there is no copied UI count ceiling, while tracking actual resource behavior.
- [ ] On Change false→true, remains true, true→false→true; compare with Every Time.
- [ ] Two conditions across different sensors at event gaps under and over 30 seconds.
- [ ] Sensor value and change-rate boundaries; missing/null/NaN, text and Boolean comparisons.
- [ ] Local/UTC time, weekday, midnight, DST and device timezone changes.
- [ ] Circle/polygon geofence inside/outside, inaccurate/missing Location and permission loss.
- [ ] Pause/resume/end action races against manual start/stop and checkpoint.
- [ ] Sampling changes for inertial, Barometer and all three Location providers.
- [ ] Microphone pause/resume action vs whole-recording pause/resume semantics.
- [ ] Tag reserved/system namespace behavior, duplicate tags, long Unicode strings and CSV-safe serialization; no arbitrary maximum length.
- [ ] Annotation templates, commas/newlines and rules.csv output.
- [ ] Notification editing, actual Android notification permission/channel behavior and audio-focus/system restrictions; do not reproduce product-level Default/Unrestricted throttles.
- [ ] Custom Bluetooth decoder fields and variable-format decoded input.
- [ ] Confirm rule logs appear in Console even when persisted Rules Logging is disabled; confirm rules.csv only when enabled.
- [ ] Malformed/unknown persisted rule objects and process-death recovery; Study/subscription-limit flows are excluded.
- [ ] Process death/restart: the engine should not run outside recording; verify persisted rule config and per-session transient state reset.

**Static conclusion:** the Rule Engine's state schema, settings, UI, condition/action type catalogues, sensor measurement model, evaluator scheduling/cache, ordered execution, logs, sampling updates and local actions are traced. **Not concluded:** runtime timing guarantees, all action side effects, study/subscription behavior on a live account, or crash/concurrency outcomes.
