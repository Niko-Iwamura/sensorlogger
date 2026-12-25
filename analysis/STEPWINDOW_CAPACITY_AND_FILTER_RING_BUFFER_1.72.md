# StepWindow capacity and step-filter ring-buffer semantics — Sensor Logger 1.72

## Scope and evidence standard

This report follows the two custom step filters in the original Sensor Logger 1.72 Android bundle:

- `AdaptiveStepCounter`
- `WindowedPeakStepCounter`

The primary evidence for constructor arithmetic and ring-buffer behavior is the raw Hermes v99 disassembly of the 1.72 bundle, cross-checked against the reconstructed pseudo-source. The decompiler's unsupported `CreateBaseClass` placeholder is a class-definition/decompiler limitation; it is **not** evidence that a separate StepWindow base constructor computes instance capacity. The raw constructor bodies allocate the instance with `NewObjectWithParent`, then calculate and assign `this.capacity` directly. No base-constructor call appears in either constructor.

This investigation is intentionally scoped to Sensor Logger 1.72. No 1.71 comparison is required for the 1.72 parity target.

## 1. Constructor capacity

Both classes capture a scale constant of **100** in their enclosing module. The 1.72 constructor bytecode multiplies the configured window duration (seconds) by that constant, rounds the result, applies a class-specific minimum with `Math.max`, and stores the result in `this.capacity`.

### Adaptive Threshold

Raw HBC disassembly:

- Function `#15263 AdaptiveStepCounter`
- `analysis/1.72.hasm`, around disassembly lines 630274–630313
- Key operations:
  - load constructor parameter 1 (window size)
  - load captured environment slot 1 (100)
  - multiply
  - `Math.round`
  - `Math.max(50, roundedValue)`
  - assign `capacity`

Therefore:

```text
capacity = max(50, round(windowSizeSeconds * 100))
```

The other constructor parameters are stored as `cooldown` and `minAmplitude`.

### Windowed Peak Detection

Raw HBC disassembly:

- Function `#15267 WindowedPeakStepCounter`
- `analysis/1.72.hasm`, around disassembly lines 630476–630534
- Key operations:
  - store constructor parameter 1 as `windowSize`
  - store parameters 2 and 3 as `cooldown` and `minProminence`
  - multiply window size by captured constant 100
  - `Math.round`
  - `Math.max(10, roundedValue)`
  - assign `capacity`

Therefore:

```text
capacity = max(10, round(windowSizeSeconds * 100))
```

### Consequences at UI defaults

| Filter | Default window | Capacity formula | Result |
|---|---:|---:|---:|
| Adaptive Threshold | 2.0 s | max(50, round(2.0 × 100)) | 200 samples |
| Windowed Peak Detection | 0.6 s | max(10, round(0.6 × 100)) | 60 samples |

This is a fixed nominal 100-sample/second sizing assumption. It is **not** a capacity calculation based on measured event cadence, sensor-reported frequency, or elapsed wall-clock time.

### No inherited StepWindow capacity conversion

The suspected inherited conversion is not present in the two constructor bodies. The raw HBC instruction sequence is direct:

| Constructor | HBC function / absolute offset | Direct capacity instructions | Result |
|---|---|---|---|
| Adaptive Threshold | #15263 at `0x005ff9fd` | `GetNewTarget` / `.prototype` / `NewObjectWithParent`; load captured scale from environment slot 1; multiply constructor parameter 1; call `Math.round`; call `Math.max(50, rounded)`; `PutByIdStrict 'capacity'`. Relative offsets `0x34–0x50`. | `max(50, round(windowSizeSeconds * 100))` |
| Windowed Peak Detection | #15267 at `0x005ffd08` | `GetNewTarget` / `.prototype` / `NewObjectWithParent`; load captured scale from environment slot 1; multiply stored `windowSize`; call `Math.round`; call `Math.max(10, rounded)`; `PutByIdStrict 'capacity'`. Relative offsets `0x3d–0x56`. | `max(10, round(windowSizeSeconds * 100))` |

There is no `SuperConstruct` or call to a shared StepWindow constructor in either body. The object prototype comes from the current constructor's `new.target.prototype`; capacity is computed in the concrete filter constructor. **ST-04's presumed missing base-class conversion is therefore closed as a false premise.**

## 2. Ring-buffer write and overwrite behaviour

Both update methods use the same storage policy:

1. While `ringBuffer.length < capacity`, append the new sample with `push`.
2. Once the buffer is full, write the new sample into `ringBuffer[ringIndex % capacity]`.
3. Increment `ringIndex` for every accepted update.

The decompiler's branch shape is easy to misread: the branch to `push` is taken when the current length is still below capacity; the indexed write is the full-buffer overwrite path. The array therefore remains bounded at `capacity` after filling. It does not grow indefinitely.

Adaptive entries are scalar smoothed magnitudes. Windowed Peak entries are objects with `value` and `time`.

## 3. Startup gates differ

### Adaptive Threshold

The update method begins evaluating the rolling min/max threshold once:

```text
ringBuffer.length >= capacity / 2
```

It does not wait for the full configured window. With the default capacity of 200, evaluation can begin at 100 stored samples (nominally one second at 100 samples/s).

The method scans the current buffer for minimum and maximum values, then calculates:

```text
threshold = (minimum + maximum) / 2
amplitude = maximum - minimum
```

A step is counted when all relevant conditions hold:

- amplitude is at least `minAmplitude`
- current smoothed magnitude is above the midpoint threshold
- the previous sample was not already above the threshold
- `timeSinceLastStep >= cooldown`

The previous-above-threshold state is updated even when a step is not counted, preventing repeated counts during one continuous above-threshold run.

### Windowed Peak Detection

This filter waits for:

```text
ringBuffer.length >= capacity
```

It then selects a delayed centre sample using the ring index:

```text
centreIndex = (ringIndex - 1 - floor(capacity / 2)) mod capacity
```

It scans the full window, tracks the minimum value, and rejects the candidate if another sample is greater than or equal to the centre value. Thus the centre must be a strict local maximum across the retained window.

The candidate prominence is:

```text
prominence = centre.value - minimum
```

A step is counted only if prominence is at least `minProminence` and the cooldown has elapsed. The centre offset means the decision is intentionally delayed until samples on both sides of the candidate are available.

## 4. Shared signal conditioning and time input

Both filters calculate acceleration magnitude:

```text
magnitude = sqrt(x*x + y*y + z*z)
```

The first processed sample initializes `smoothedMag` directly. Later samples apply the same fixed exponential smoothing:

```text
smoothedMag = 0.2 * magnitude + 0.8 * previousSmoothedMag
```

Each update adds its supplied `dt` to `elapsed` and `timeSinceLastStep`. Windowed Peak records `elapsed` alongside each sample.

The filter's processor wrapper derives `dt` from successive sensor-event timestamps (nanoseconds converted to seconds), initializes its first interval to 0.01 seconds, and rejects intervals outside its accepted range. That event-derived `dt` affects smoothing-independent timers and the peak sample timestamps, but **does not alter the constructor's fixed 100 Hz capacity scale**.

## 5. Native-reimplementation contract

For a parity implementation, preserve these as separate behaviours:

- Adaptive capacity: `max(50, round(windowSeconds * 100))`.
- Windowed Peak capacity: `max(10, round(windowSeconds * 100))`.
- Append until full, then overwrite at `ringIndex % capacity`.
- Adaptive startup at half capacity; Windowed Peak startup at full capacity.
- Adaptive threshold midpoint, amplitude gate, rising-edge gate, and cooldown.
- Windowed strict-maximum test, delayed centre selection, minimum-prominence gate, and cooldown.
- Fixed smoothing coefficients 0.2 / 0.8.
- Event timestamp-derived `dt` remains distinct from the fixed capacity scale.

Do not replace the two different startup gates with a shared “buffer full” rule.

## 6. Evidence status and remaining proof

| Claim | 1.72 evidence |
|---|---|---|
| Adaptive capacity minimum 50 and scale 100 | Direct HBC constructor disassembly, function #15263 at `0x005ff9fd`; assignment to `capacity` at relative `0x50` |
| Windowed capacity minimum 10 and scale 100 | Direct HBC constructor disassembly, function #15267 at `0x005ffd08`; assignment to `capacity` at relative `0x56` |
| No shared base-class capacity conversion | Both concrete constructors use `NewObjectWithParent` then calculate/assign capacity; no base-constructor call |
| Ring append-then-overwrite | Raw HBC update functions #15265 and #15269; the length/capacity branch selects `push` or write at `ringIndex % capacity` |
| Adaptive half-capacity startup | Raw HBC function #15265, `ringBuffer.length < capacity / 2` gate at relative `0x00f5–0x0107` |
| Windowed full-capacity startup and delayed centre | Raw HBC function #15269, full-capacity gate at relative `0x00fd–0x010e`; centre calculation uses `floor(capacity / 2)` at `0x0115–0x0149` |

The decompiler output is navigation evidence, not original JavaScript. The constructor arithmetic above is read from the 1.72 HBC instruction sequence. No runtime sensor fixture has yet validated real-device cadence, startup latency, or step-count output.

## 7. Source locations

- 1.72 raw disassembly extracted from `analysis/original-apk-1.72/original-app-1.72.hasm.gz` in the analysis workflow (local working copy: `/mnt/data/sensorlogger-1.72.hasm` during this pass):
  - Function #15263 at `0x005ff9fd`: AdaptiveStepCounter constructor.
  - Function #15265 at `0x005ffad4`: AdaptiveStepCounter update.
  - Function #15267 at `0x005ffd08`: WindowedPeakStepCounter constructor.
  - Function #15269 at `0x005ffdd5`: WindowedPeakStepCounter update.
- 1.72 reconstructed pseudo-source (navigation/cross-check only): `analysis/original-apk-1.72/original-app-pseudo-1.72.js.gz`
  - Adaptive class module starts around line 668576.
  - Windowed class module starts around line 668773.
  - Step Zoo filter configuration is around lines 671000–671110.

HBC function IDs are bundle-specific. Do not assume the 1.72 function IDs are valid identifiers in 1.71.
