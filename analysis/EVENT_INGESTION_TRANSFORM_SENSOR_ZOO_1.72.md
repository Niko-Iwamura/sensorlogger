# Original 1.72 event ingestion and transformation pipeline

Date: 2026-12-15  
Reference: original Sensor Logger 1.72 Hermes pseudo-source, `analysis/1.72-pseudo.js`.

Scope: local event transformation, Sensor Zoo processing and record handoff. Cloud/MQTT transport is excluded.

## 1. Incoming event path

The `gotData` handler (around 1437607) constructs the configured Sensor Zoo processor list from the active filter/category configuration. It resolves each filter parameter from the selected state key or the filter's declared default value, then creates the filter and processor instances.

For each incoming event, the visible callback path applies these transformations in order:

1. `transformData`
2. `cloakData`
3. `standardiseData`
4. configured Sensor Zoo category processors via `processor.onData(event)`
5. each processor output's result mapping / transformResult handling
6. event handoff to the recorder's data callback, where recording-state, timestamp presentation, annotation/orientation-zero and local UI handling are applied.

The ordering is significant. In particular, location cloaking and the compass conversion happen before Sensor Zoo processors see the event.

## 2. Built-in compass conversion

The JS `transformData` helper only changes events whose name is `compass`.

It reads x/y/z, calculates vector magnitude, and if the magnitude is finite and non-zero calculates:

- normalized x and y;
- `atan2(normalizedX, normalizedY)`;
- converts radians to degrees;
- applies a conditional 360-degree adjustment;
- stores the result as `values.magneticBearing`.

If the magnitude is zero or non-finite, `magneticBearing` is set to 0.

The decompiled branch applies `abs(angle - 360)` when the calculated angle is not greater than zero; otherwise it leaves the angle unchanged. This means the exact-zero and negative-angle cases deserve explicit fixtures: a mathematical north-aligned vector may produce 360 rather than 0, and negative angles may exceed the conventional 0–360 range. Treat this as a suspicious legacy behaviour to verify against runtime output, not as a desired formula for a clean native implementation.

## 3. Location cloaking

The `cloakData` helper is configured with a selected precision mode.

- In `Drop` mode, events in the configured location-source name list have both `latitude` and `longitude` set to null.
- In numeric precision modes, finite latitude and longitude values are rounded by multiplying by the configured factor, applying `Math.round`, then dividing by that factor.
- Non-finite coordinate values are left unchanged.
- Non-location events pass through unchanged.

This is an event-payload transformation, not merely a display preference. The native recorder must apply it before writing if it is to match the original stored data.

## 4. Standardisation helper

The 1.72 JS helper named `standardiseData` returns an identity function: the event passed to it is returned unchanged. The pipeline invokes that function after `transformData` and `cloakData`.

This proves only that this particular JS helper is a no-op. It does not prove that no upstream native module or sensor adapter performs unit/frame conversion before the event reaches this callback. Native-side standardisation still needs to be traced separately before declaring the feature absent.

## 5. Sensor Zoo processing

The handler enumerates configured fusion categories and their outputs. For each category with a processor, it calls `processor.onData(event)`.

Output handling supports two shapes:
- outputs with `appends`: selected result fields are mapped into the event's `values`;
- replacement-style outputs: mapped results are assembled into a result object, optionally passed through `transformResult`, and stored under the lowercased `replaces` key.

Filter instances are created from their configured parameter values, with defaults applied when a parameter has no selected state value. This confirms that the UI's Sensor Zoo configuration is instantiated into a live event-processing chain, rather than being only a settings/display feature.

## 6. Decoded Bluetooth expansion

The `expandDecoded` helper recognises `values._decoded`. It converts pipe separators back to commas, parses the resulting JSON, and returns a copy of the event with the parsed object merged into its values.

If parsing fails, it returns the original event unchanged. This is the inverse side of the Bluetooth decoder's `variableFormat` serialization and is relevant to the effective schema seen by downstream processing/export paths.

## 7. Native rebuild implications

- Keep the event pipeline ordered and explicit; do not scatter transformations across UI, sensor adapters and CSV writers.
- Apply location cloaking before persistence, not only when displaying or exporting.
- Preserve the original Bluetooth `_decoded` compatibility path if exact data compatibility is required.
- Implement the Sensor Zoo processor chain as deterministic, testable core logic with explicit parameter defaults and output mappings.
- Add compass fixtures for all quadrants, exact north, exact east/west, zero vector, NaN and infinity. Compare against original runtime output before deciding whether to reproduce the suspicious negative-angle branch or correct it.
- Treat JS standardisation as identity only; inspect native source/Smali for upstream conversions before implementing or removing unit/frame standardisation.

## 8. Source anchors

- `gotData` and processor-chain construction: `analysis/1.72-pseudo.js`, around 1437607–1438650.
- `transformData` compass conversion: around 1438918–1438986.
- `standardiseData`: around 1438987–1438995.
- `cloakData`: around 1438996–1439090.
- `expandDecoded`: around 1439091–1439146.
- `recordNewData` handoff and event callback: around 1438xxx and 1440xxx.


## 9. Complete built-in category catalogue

The original report above traced the event callback, but did not yet enumerate the full built-in configuration surface. That inventory is now provided in [SENSOR_ZOO_FILTER_CATALOGUE_AND_CONFIGURATION_1.71_1.72.md](SENSOR_ZOO_FILTER_CATALOGUE_AND_CONFIGURATION_1.71_1.72.md).

The four standard categories are Orientation (AHRS), Step Counter, Compass and Location. Their filter choices, input roles, parameter ranges/defaults, output replacement/append mappings, enablers and requirement checks are all traced in that report. It also documents the configuration UI's Discard Changes? flow, requirement enforcement when unrelated settings change, the local zooSystemBackup side-stream behaviour and the 1.71/1.72 declaration comparison.

