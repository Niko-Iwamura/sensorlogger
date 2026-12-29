# Standardise Units & Frames — static trace (Android 1.72)

**Status: STATIC CLOSED for the in-scope local Android recording pipeline.** The preference is persisted and captured at recording start, but the recovered local Logger/native sensor path does not apply a value transformation based on it. Android-native sensor values and the Android adapter's own source-specific derivations remain in effect. Watch/AirPods cross-platform descriptions are not evidence of a local Android conversion path.

**Target:** original Android Sensor Logger 1.72 only.

## Settings and start-time capture

The All Settings component reads `getStandardise` at HBC pseudo-source **1181741–1742** and exposes a `setStandardise` row callback at **1183286–3308**. Its description says the option aligns sensor data across devices/platforms for comparable results and links to the cross-platform guide.

The Logger start coordinator reads `getStandardise` at **1442357–1442360**, storing the result in its closure slot 40.

At **1443225**, it resolves `internalStartRecording`. The start path later invokes that function at **1443372–1443379** with the captured Standardise value in its fourth declared argument (`a3`): the call uses an undefined receiver followed by the six actual arguments `[r63, r62, r61, r60, r59, r58]`, where `r60` is the captured value from closure slot 40. The final object argument also includes a `standardise` property at **1443310–1443362**.

This proves that the value is read and forwarded; it does not prove that the local event pipeline uses it.

## Local Logger recording consumer

The callee is Hermes function **#34606**, reconstructed as `internalStartRecording` at **934381–935049**.

- Its formal parameters `a0`–`a4) and `arguments[5]` are copied into closure slots at **934388–934399**.
- The fourth argument (`a3`, the Standardise value from the Logger start call) is copied into closure slot 3 at **934394–934395**.
- The only subsequent occurrence of that slot in this function body is the generator-state restoration at **934976–934977**. It is not read by a conversion call, a unit/frame branch or the descriptor/writer selection logic.
- The local recording source descriptor construction and CSV writer admission contain no Standardise-dependent conversion. The uncalibrated mode, by contrast, has explicit branches and per-family writer exclusions in this same function; those are documented separately in [the uncalibrated selection trace](UNCALIBRATED_SENSOR_SELECTION_STATIC_TRACE_1.72.md).

The whole-bundle Hermes census finds only the Settings getter read and the Logger-start getter read. There is no additional local recording sample-handler callsite that consumes the preference.

## Native Android SensorEvent adapter

The retained [1.72 acquisition Smali](original-apk-1.72/native-smali/acquisition/) confirms that Android handset sensor payload handling is performed in the native `SensorEventListener` implementation, not by a general Standardise transformer.

In `analysis/original-apk-1.72/native-smali/acquisition/smali/kz7.smali`, method `onSensorChanged(SensorEvent)`:

- Resolves the sensor name from the sensor-object map or sensor type map, then passes the selected event through the normal timestamp/throttle gate.
- For ordinary vector sensor families, reads `SensorEvent.values[0..2]`, converts each float to a double for the React Native map, and emits `x`, `y`, `z`. There is no scale factor or frame rotation controlled by the Standardise setting.
- For the rotation-vector sensor, calls Android `SensorManager.getQuaternionFromVector`, `getRotationMatrixFromVector` and `getOrientation` to derive quaternion and yaw/pitch/roll fields. This is a fixed source-specific decoding path, not a Standardise-dependent transform.
- For pressure, emits the event pressure and computes `relativeAltitude` using `SensorManager.getAltitude(1013.25f, pressure)`, with a cached first altitude as the baseline. This is unconditional pressure-derived metadata.
- For the step-counter source, stores a first-value baseline and emits the difference as `steps`.
- Heart-rate, light and orientation single-value sensors are mapped to `bpm`, `lux` and `angle` respectively.

These are API-specific payload mappings/derived fields. The method has no Standardise argument or preference lookup. The native acquisition bridge receives sensor descriptors and sampling settings, not this preference as a unit/frame transformation option.

## The JavaScript helper is an identity function in Sandbox

The helper reconstructed as `standardiseData` at HBC **1438987–8995** returns a function that returns its input unchanged; it does not convert values, units or coordinate frames.

Its only recovered caller is in SandboxScreen at **1477991–7999**, where it is invoked with `true`. The surrounding navigation passes `peerId` and `useSelfHosted` into the Sandbox route (**689588–689594**); the screen also handles server connection state and requires the current recording to end before opening Sandbox (**689596–689601**). This is a remote/peer Sandbox workflow, excluded from the local-only rebuild scope.

## Cross-platform strings are not local Android implementation evidence

The localization catalogue contains Watch/AirPods descriptions for the Standardise setting, including:
- Watch acceleration/gravity in g converted to m/s².
- Watch pressure in kPa converted to mbar.
- AirPods acceleration in g converted to m/s².

Those strings describe cross-platform input families. They do not establish that the Android handset SensorEvent path performs those conversions. The Android Headphone source capability audit separately records the local Android build's Headphone source as unavailable/false; do not infer an Android Headphone conversion implementation from an AirPods translation string.

## Conclusion and rebuild treatment

For the local Android handset recording path, **Standardise Units & Frames has no recovered effect on sensor payload values or coordinate frames in v1.72**. The Settings preference is read and forwarded at start, but the local recording callee does not consume it for transformation; the native adapter emits Android SensorEvent values and performs only its unconditional sensor-type-specific derivations.

Do not invent a general scale/frame transformation or apply one to local Android sensor streams. Preserve native source units, field definitions and the adapter's documented derivations. The preference may be retained as inert compatibility/UI state if exact Settings parity requires it, but a rebuild should not pretend that it standardizes local handset data. Cross-platform Watch/AirPods handling remains outside this local Android contract unless a separately in-scope local producer is identified.

## Runtime confirmation still useful

The source-level question is closed. A device fixture can still confirm the observable result by recording representative vector, rotation-vector, pressure, step-counter and light sources with Standardise enabled and disabled, then comparing rows. This is a compatibility check, not an unresolved static conversion path.

## Evidence anchors

| Evidence | Anchor |
|---|---|
| Settings getter read | **1181741–1742** |
| Settings setter row | **1183286–3308** |
| Logger start getter capture | **1442357–2360** |
| `internalStartRecording` lookup and call | **1443225**, **1443372–3379** |
| Standardise field in start configuration object | **1443310–3362** |
| Callee formal/extra argument capture | **934381–934399** |
| Callee Standardise parameter capture and only state-restoration use | **934394–934395**, **934976–934977** |
| `standardiseData` identity helper | **1438987–8995** |
| Sandbox identity-helper caller | **1477991–7999** |
| Sandbox remote/peer navigation arguments | **689588–601** |
| Native `SensorEventListener` | `kz7.smali`, `onSensorChanged(SensorEvent)`, especially lines **1–410** |

Source line labels are reconstructed pseudo-source positions, not raw HBC byte offsets. Smali line labels refer to the retained disassembly.
