# Additional Data and uncalibrated sensor selection — static trace (Android 1.72)

**Status:** the selector-to-recording-writer contract is now statically closed for the three modes. Hardware delivery, missing-source behavior and exact device output remain runtime-open.

**Target:** original Android Sensor Logger 1.72 only.

## Settings control and persisted value

The Additional Data selector is built in the Settings component at HBC pseudo-source **1185051–5190**. Its choices map to stored values:

- `CalibratedOnly`
- `Both`
- `UncalibratedOnly`

Selecting a choice calls `setUncalibrated` through the local state updater and invokes the Sensor Zoo fusion-requirements checker. The UI also renders an Uncalibrated Only warning and, when Accelerometer is enabled, checks whether the detected sensor inventory contains `accelerometeruncalibrated` before showing the missing-source warning.

The Logger recording-start coordinator reads `getUncalibrated` and passes the result into the internal recording configuration at **1443232–3379**. This is not a value that is merely serialized into metadata: `internalStartRecording` consumes it while preparing the recording's descriptor list and CSV writers.

## Descriptor expansion

In `internalStartRecording` (function #34606; pseudo-source **934381 onward**), the selector value is compared directly against the two string constants:

- `mode !== 'CalibratedOnly'` controls whether the uncalibrated expansion runs.
- `mode === 'UncalibratedOnly'` is captured separately for writer selection.

When expansion runs, the function searches the existing descriptor list and clones a descriptor (preserving its other fields, including sampling period) with a new `name` for each matching source:

| Existing descriptor name | Appended uncalibrated descriptor |
|---|---|
| `magnetometer` | `MagnetometerUncalibrated` |
| `gyroscope` | `GyroscopeUncalibrated` |
| `accelerometer` or `totalacceleration` | `AccelerometerUncalibrated` |
| `gyroscope2` | `GyroscopeUncalibrated2` |
| `totalacceleration2` | `AccelerometerUncalibrated2` |

The checks are independent. An uncalibrated descriptor is appended only when its matching base descriptor exists in the list. There is no corresponding `MagnetometerUncalibrated2` branch in this expansion.

## What each mode writes

The same internal-start path subsequently builds the per-source CSV writer map from the resulting descriptor list. The captured `UncalibratedOnly` boolean is used by the writer-creation map:

- **Calibrated Only:** no uncalibrated descriptors are appended; the ordinary calibrated descriptors remain eligible for writer creation.
- **Both:** uncalibrated descriptors are appended, and the calibrated base descriptors remain eligible too.
- **Uncalibrated Only:** uncalibrated descriptors are appended, but writer creation returns early for the six calibrated base names `accelerometer`, `gyroscope`, `magnetometer`, `totalacceleration`, `gyroscope2` and `totalacceleration2`. The uncalibrated descriptor names are not in that exclusion list, so their writers can be created.

This is a **per-family output selection**, not a global suppression of every calibrated sensor. The code only applies the calibrated exclusion list to those six named streams; other enabled sources continue through the ordinary writer path.

## Additional Orientation

The same Logger start coordinator also handles the separate Additional Orientation option at **1442465–2526**. It appends orientation extras only when all of the following hold:

1. `getAdditionalOrientation` is enabled.
2. The normalized recording descriptor list already contains `Orientation`.
3. The detected device sensor inventory contains the corresponding lower-case source identifier.

The identifiers are resolved in the same function's constant setup at **1440623–1440625**:

- `gameorientation` → append descriptor `GameOrientation`.
- `geomagneticorientation` → append descriptor `GeomagneticOrientation`.

Each appended descriptor receives its `sampleFrequencyMs` through `getSensorSpeed` for the matching source. The two checks are independent, so either, both or neither extra can be appended according to the sensor inventory.

Additional Location Data is a separate, already-closed path: it appends `LocationNetwork` and `LocationGps` using the Location period. This report does not reopen it.

## Evidence anchors

| HBC pseudo-source | Evidence |
|---|---|
| **1185051–5190** | Selector choices, `setUncalibrated`, fusion-requirements check, Uncalibrated Only warning and missing AccelerometerUncalibrated UI warning. |
| **1440623–1440625** | Exact `gameorientation` and `geomagneticorientation` identifier constants. |
| **1442465–2526** | Additional Orientation guard, Orientation descriptor requirement, source-inventory checks, appended descriptor names and sampling-period reads. |
| **1443232–3379** | Recording-start `getUncalibrated` read and inclusion in the internal recording configuration. |
| **934425–934455** | Mode constants, non-CalibratedOnly expansion guard and UncalibratedOnly boolean. |
| **934457–934600** | Six independent base-descriptor searches and uncalibrated descriptor append operations. |
| **934701–934771** | Captured UncalibratedOnly writer guard and early return for the six calibrated base stream names. |

Source line labels are reconstructed pseudo-source positions, not raw HBC byte offsets. The generated full source windows are retained in [the active-recording settings source trace](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md).

## Remaining runtime checks

Static closure does not establish that the handset exposes every optional uncalibrated sensor or that each stream delivers usable events. Keep these tests open:

- Compare the actual files and row contents for all three selector values on hardware exposing the relevant calibrated/uncalibrated sources.
- Test each family independently, including `totalacceleration`, `gyroscope2` and `totalacceleration2` when those descriptors are available.
- Test missing AccelerometerUncalibrated and missing GyroscopeUncalibrated/MagnetometerUncalibrated sources; determine whether the original app omits the stream, produces an empty file or reports an error.
- Verify that other enabled sources and Orientation/Gravity streams remain present in Uncalibrated Only mode.
- Validate the Additional Orientation extras against devices exposing neither, one or both optional sources.

## Rebuild policy

Implement the source selection as an explicit descriptor/writer transformation and preserve the intended local output semantics. Do not copy app-imposed count, quota, subscription or input restrictions. Do not infer sensor availability from the presence of a setting; use the actual Android sensor inventory and handle unavailable sources through real platform capability behavior.
