# Sensor Logger 1.72 — Location/GPS sampling contract

**Date:** 2026-12-25  
**Target:** Original Sensor Logger Android 1.72 only  
**Branch:** `inspect-original-apks`  
**Scope:** Location provider request intervals, sample-rate gates, callback delivery and interpretation of exported cadence.  
**Evidence:** Retained 1.72 Hermes bridge pseudo-source and original Android DEX/Smali analysis in [NATIVE_SENSOR_ACQUISITION_LLZ7_1.71_1.72.md](NATIVE_SENSOR_ACQUISITION_LLZ7_1.71_1.72.md), [NATIVE_SENSOR_ACQUISITION_BRIDGE_AND_EVENT_GATE_1.72.md](NATIVE_SENSOR_ACQUISITION_BRIDGE_AND_EVENT_GATE_1.72.md), and [RECORDING_START_STOP_ADMISSION_1.72.md](RECORDING_START_STOP_ADMISSION_1.72.md).  
**Evidence class:** Static source analysis plus a user clarification about how the original app was configured. No device/runtime fixture was run for this report.

## 1. Important configuration correction

The 10-second Location interval in the supplied export must be treated as a **manually selected interval**, not as the app's default.

The user clarified that the original app's default Location setting is set to the maximum acquisition rate supported by the location source/device. Static analysis now resolves the **effective getter fallback**: HBC function #15329 (`getSensorSpeed`, offset `0x00601ad0`) returns numeric `0` for Location when the stored `sensorState.Location.speed` is absent or not a valid BigInt. The recording-start workflow uses this getter result for the Location provider descriptors. This is the source-derived fallback passed to the provider request path; it is not a promise of a particular observed callback rate. The lower-level settings-store initializer that creates/populates the persisted `sensorState.Location` record has not been separately recovered. See [the Location default and frequency-adjustment trace](LOCATION_FREQUENCY_ADJUSTMENT_AND_MAX_DEFAULT_1.72.md).

Consequently:

- The effective getter fallback is numeric `0` when the persisted speed is absent/invalid; a valid stored BigInt speed takes precedence.
- The 10,000 ms value associated with the supplied capture is a manual configuration.
- It is not evidence that 1.72 defaults to a 10-second GPS period.
- A manual request interval is not a guarantee that a location callback or CSV row arrives at exactly that interval.
- The provider's actual callback cadence must be measured from callback timestamps, not inferred from the configured value alone.

## 2. Source-derived path from settings to provider

The recording bridge passes an enabled-sensor descriptor array containing each source's `sampleFrequencyMs` into the native module. The JS bridge also keeps a per-source timestamp gate:

```text
thresholdNs[source] = sampleFrequencyMs[source] * 1,000,000 * 0.95
```

The JS gate accepts an event only when its timestamp is strictly beyond the last-forwarded timestamp plus this threshold. Thus a source can receive provider callbacks that are subsequently suppressed before reaching the CSV writer.

The native 1.72 helper maps three special location descriptors to separate acquisition routes:

| Native descriptor code | Provider path | Logical stream |
|---:|---|---|
| -1 | Google Play services fused location | `location` |
| -2 | Android LocationManager network provider | `locationnetwork` |
| -3 | Android LocationManager GPS provider | `locationgps` |

For the fused provider, the original code constructs a high-accuracy LocationRequest with:

- `interval = periodMs`
- `minUpdateInterval = periodMs`
- `maxUpdateAge = 10,000 ms`
- `maxUpdateDelay` initially left at the builder default, then normalized by the builder to at least the requested interval.

The 10-second `maxUpdateAge` is **not** the configured sampling interval. It controls how old an initial/cached location may be when satisfying the request. It must not be copied into the sampling-period field or interpreted as a fixed 10-second callback schedule.

For GPS and network LocationManager routes, 1.72 calls the provider request overload with:

```text
requestLocationUpdates(provider, minTimeMs, 0.0f, listener)
```

The requested `periodMs` is passed as `minTimeMs`, and the minimum-distance argument is zero. This is a provider request constraint, not a promise of exact periodic delivery.

### In-recording Location interval changes

The 1.72 configuration-change callback is HBC function #36020 (`0x008b1c7d`). When the changed setting has `sensor === "location"`, it parses the selected `sampling` value and constructs three descriptors — `location`, `locationnetwork`, and `locationgps` — each carrying that `sampleFrequencyMs`. It passes the descriptor array to the recording manager's `adjustFrequency` method.

The bridge helper #13040 updates the tracked per-source 95% thresholds and forwards the new descriptors to `ReactNativeBackgroundSensorsModule.adjustFrequency` only when at least one tracked threshold changes. That native bridge delegates to `Llz7.e(List)`, which removes and re-requests the listed fused/GPS/network callbacks using the new period. Thus the static caller and provider re-registration route are now traced; runtime provider cadence and behavior still require fixtures. Exact anchors and caveats are in [the Location default and frequency-adjustment trace](LOCATION_FREQUENCY_ADJUSTMENT_AND_MAX_DEFAULT_1.72.md).

## 3. Why exported gaps can exceed the configured interval

A manually requested 10-second interval does not force the platform to manufacture a fix every 10 seconds. The provider may deliver later than requested because of availability, quality, power policy, background conditions, permission state, or its own scheduling. The app writes callback timestamps; it does not create interpolated Location rows to fill missing periods.

There are therefore several independent quantities which must not be conflated:

1. **User-configured provider interval** — for the supplied Location capture, 10,000 ms.
2. **Provider-delivered callback cadence** — measured from actual Location event timestamps; may be slower or irregular.
3. **JS event-forwarding gate** — based on 95% of the configured `sampleFrequencyMs`, with a strict timestamp comparison.
4. **Native event batching interval** — a separate queue/emission interval (20 ms foreground default in the 1.72 bridge path; 100 ms background default).
5. **CSV writer flush threshold** — a separate per-source event-time threshold, not the GPS interval.

For any export-cadence analysis, compare actual `time` values and `seconds_elapsed` values in Location.csv; do not infer callback rate from Metadata.csv alone. Metadata records the requested descriptor value, not a guarantee of how frequently the provider emitted fixes.

## 4. Permission and provider caveat

The native location permission check distinguishes fine/background, fine-only, and no-fine-permission states. The bridge's coarse-or-fine check is not equivalent to the native provider's fine-permission gate. The acquisition report documents a coarse-only edge case in which the higher-level bridge may pass its gate while native location registration is skipped.

A rebuild must surface missing/unavailable location acquisition clearly. It must not silently report the configured interval as if location samples were actually being collected.

## 5. Rebuild contract

- Preserve the user's selected interval as a requested provider interval, in milliseconds.
- Preserve the app's maximum-rate default as a distinct default policy. Do not silently substitute 10 seconds.
- Keep provider-request interval separate from actual sample timestamps and CSV row cadence.
- Do not synthesize missing Location rows or rewrite callback timestamps to match a timer.
- Keep fused, GPS and network provider paths distinct where the UI exposes them.
- Preserve high-accuracy fused request configuration and the original provider-specific interval wiring when strict parity is required.
- Do not interpret fused `maxUpdateAge=10,000 ms` as a 10-second sampling request.
- Record both requested interval and observed cadence in diagnostics/fixtures so provider throttling can be distinguished from app-side event filtering.
- Validate fine/coarse/background permission behavior explicitly.

## 6. Remaining verification

1. Recover the exact 1.72 settings/default initializer that maps the UI's maximum-rate selection to the descriptor's `sampleFrequencyMs` value.
2. Identify the lower-level settings-store initializer that creates/populates the persisted `sensorState.Location.speed` record; the `getSensorSpeed` fallback is statically resolved to 0, but that initializer is not yet traced.
3. Run a device fixture at the default (getter fallback 0) setting and at a manual 10-second setting; record requested descriptor values, provider callback times, JS-admitted event times and CSV rows.
4. Repeat with fused, GPS-only and network-only sources where the UI allows those paths; include foreground/background and fine/coarse permission cases.
5. Change Location sampling during an active recording and observe whether all enabled provider callbacks are removed/re-requested and how the event cadence changes.
6. Compare Metadata.csv `sampleRateMs` with observed Location.csv timestamp deltas, preserving their different meanings.

## 7. Source anchors

- 1.72 bridge descriptor forwarding and JS event gate: pseudo-source 530634–531012; the 95% threshold and strict comparison are also documented in [NATIVE_SENSOR_ACQUISITION_BRIDGE_AND_EVENT_GATE_1.72.md](NATIVE_SENSOR_ACQUISITION_BRIDGE_AND_EVENT_GATE_1.72.md).
- Effective Location default getter: HBC function #15329, `0x00601ad0`, pseudo-source 672331–672462; Location fallback at case 345.
- Start-time provider descriptors: HBC function #35908, `0x008aa77d`, pseudo-source around 1441654–1441665.
- In-recording Location change callback: HBC function #36020, `0x008b1c7d`, pseudo-source around 1470450–1470525; bridge adjustment helper #13040, `0x005d280d`, pseudo-source 530579–530633.
- 1.72 native `startRecording` configuration: ReactNativeBackgroundSensorsModule Smali 12564–12646.
- 1.72 location registration: `Llz7.e(List)`, lz7.smali 881–1665.
- Fused LocationRequest builder: `kx4` constructor and methods a/b/d, lz7.smali 1101–1277 plus the corresponding helper implementation described in [NATIVE_SENSOR_ACQUISITION_LLZ7_1.71_1.72.md](NATIVE_SENSOR_ACQUISITION_LLZ7_1.71_1.72.md).
- GPS/network LocationManager registration: lz7.smali 1280–1437 and helper f 1667–1904.
- The 1.72 recording event path and independent queue/writer buffering: [RECORDING_START_STOP_ADMISSION_1.72.md](RECORDING_START_STOP_ADMISSION_1.72.md).

The reconstructed Hermes pseudo-source is decompiler output, not original JavaScript. Native method behavior is cross-checked against the retained 1.72 Smali evidence. The report does not claim that a runtime fixture has been completed.
