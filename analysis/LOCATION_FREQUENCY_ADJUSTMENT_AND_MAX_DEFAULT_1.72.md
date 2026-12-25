# Sensor Logger Android 1.72 — Location effective default and frequency adjustment

**Date:** 2026-12-25  
**Target:** Original Sensor Logger Android 1.72 only  
**Branch:** `inspect-original-apks`  
**Scope:** Effective Location sampling default, construction of the three Location provider descriptors, and the in-recording frequency-adjustment path.  
**Evidence:** 1.72 Hermes pseudo-source, HBC function index/offsets, and the existing 1.72 native acquisition Smali trace.  
**Evidence class:** Static. No original-device frequency-change fixture has been run.

## 1. Result

The exact effective fallback used by the 1.72 settings getter for Location is **0 ms**. This is a source-derived sentinel, not the 10-second value seen in the supplied export.

The setting getter first returns a valid stored `sensorState.Location.speed` value when it is a BigInt. When the stored speed is absent or not a BigInt, its source-specific fallback branch returns numeric `0`. The start workflow uses the getter result when it builds the Location provider descriptors. The native request path then receives a zero interval for the fallback case: fused LocationRequest interval/minimum interval are zero; GPS/network LocationManager `minTimeMs` is zero. This asks the provider for the fastest available updates; it does not guarantee any fixed callback cadence.

A separate configuration-change callback also maps a Location sampling selection to all three provider descriptor names — `location`, `locationnetwork`, and `locationgps` — and passes the selected interval through the bridge's `adjustFrequency` helper. The bridge updates its per-source 95% thresholds and delegates changed entries to native `Llz7.e(List)`, which removes and re-requests the corresponding location callbacks.

Therefore, the static path from a changed Location sampling value to provider re-registration is now documented. What remains is runtime confirmation of callback timing and per-provider behaviour.

## 2. Getter semantics and effective default

HBC function #15329, `getSensorSpeed`, begins at `0x00601ad0` (351 bytes; three parameters). Its pseudo-source is at lines 672331–672462 of the 1.72 decompiler output.

The getter:
1. Normalizes special source names (including Compass to Magnetometer).
2. Reads `settings.sensorState[normalizedName]`.
3. Reads that record's `speed`.
4. Returns the stored value when it is a BigInt (with a separate Boolean treatment for Microphone).
5. Otherwise applies source-specific fallback cases.

The fallback cases for Barometer, Location, Light, Hinge and Activity return numeric `0` (the Location branch is HBC function #15329, pseudo-source case 345). Thus, for Location, **missing/invalid stored speed → getter result 0**. If the record contains a valid BigInt speed, that configured value is returned instead.

This resolves the effective getter fallback/sentinel. The saved setting and the effective fallback are separate layers: the app stores its whole settings object under AsyncStorage key `state`, while this getter supplies `0` when the loaded `sensorState.Location.speed` is absent or not a BigInt.

### State persistence and startup rehydration

The state path is now bounded to the following source calls:

- Settings/context module **1563**, factory HBC Function **#1570** at `0x00485b1a`, assigns the literal `'state'` to its `STATE_KEY` environment slot (factory-relative offset `0x10c8`; absolute instruction offset `0x00486be2`).
- Its `StateProvider` is HBC Function **#13680** at `0x005dcdef`. It initializes React state from its `initialState` prop and persists accepted state updates through AsyncStorage `setItem(STATE_KEY, JSON.stringify(nextState))`.
- Startup resource loader module **3029** creates the initial-state flow; async generator **#39159** at `0x0091ccec` calls the native adapter's `getSensors()` (relative `0x12fe–0x1304`) and reads the saved state using AsyncStorage `getItem(STATE_KEY)` (relative `0x1370–0x1385`). It captures `JSON.parse` at relative `0x1359` and uses the returned JSON as persisted state input.
- The loader's sensor-inventory work is separate from sensor-rate defaults. The visible startup mutations to `sensorState` in this function add disabled Watch entries on the iPad branch; the traced function does not assign a physical `Location.speed` value.
- The Location row in the Sampling Frequency UI reads `getSensorSpeed(state, 'Location')`; it offers quick selections `1000` and `10000` ms, permits a 50–1,800,000 ms range, and calls `setSensorSpeed` for the explicit user selection. The helper is HBC Function **#13684** at `0x005dd04d`; it returns the per-source `speed` patch. Those quick selections are UI affordances, not the getter's missing-value default.

**Important boundary:** the base clean-install object is now recovered: `sensorState: {}` and `recordings: []`. The loader adds hardware inventory under a separate `sensors` field; it does not add a physical `Location.speed` preference. See the bytecode-backed clean-install trace below.

### Clean-install default object and saved-state merge

The startup fallback is constructed directly in the module factory:

- Module **3029** factory HBC Function **#3036** at `0x004f9d5c`.
- Factory-relative offsets `0x0211–0x0225` create an object with `sensorState` and `recordings`, assign a new empty object to `sensorState`, and assign a new empty array to `recordings`.

The exact base object is:

```javascript
{
  sensorState: {},
  recordings: []
}
```

The loader then places that module-level fallback into its state environment and overlays saved state:

- Inner loader HBC Function **#39159** at `0x0091ccec).
- Relative offsets `0x13ae–0x13e1` create the loader's state environment and copy module environment slot 11 (the fallback object) into its slot 0.
- AsyncStorage `getItem(STATE_KEY)` is invoked at relative offsets `0x1370–0x1380`.
- The returned string is passed to the captured `JSON.parse` at `0x0d2a–0x0d3b`. When the parsed value is non-null, the loader creates a new object by copying the fallback state first and the parsed saved object second (`0x0d47–0x0d63)); saved fields therefore override same-named fallback fields.
- If the key is absent and `getItem` resolves null, `JSON.parse(null)` produces null and the merge branch is skipped. The base object remains `sensorState: {}` and `recordings: []`.
- The loader separately calls native `getSensors()` (relative `0x0db3–0x0db9`) to construct hardware/source inventory. In its normal completion path it copies the state object, adds a `sensors` property containing that inventory, then calls the hook's state setter (relative `0x01f1–0x0214`). This hardware inventory is not a per-source setting and does not populate `sensorState.Location.speed`.
- When the loaded state has no `uniqueId`, the loader generates one with `uuidv4()` and stores the serialized state under the same `state` key (relative `0x0179–0x01f1` in the relevant state-machine branch).
- A separate `Platform.isPad` branch (relative `0x0367–0x0377`, with Watch entries assigned at `0x03d7–0x0467`) seeds disabled Watch-source entries such as `Watch Location` and `Watch Barometer` into `sensorState`. This is not the Android physical Location preference path. The equivalent hardware inventory is otherwise kept in the separate `sensors` array.

**Clean-install conclusion:** before the user changes Location sampling, the loaded preference map is empty for Location. The Settings getter therefore takes its missing-value branch and returns numeric `0` ms. It does not read a stored 10,000 ms default. A 10-second value appears only after explicit user configuration or in an imported/saved state containing that value.

### Start-time descriptor construction

The recording-start workflow is HBC function #35908 at `0x008aa77d` (7,027 bytes; 12 parameters in the HBC function record). Its pseudo-source is in the 1.72 bundle around lines 1440554 onward.

When it builds `LocationNetwork` and `LocationGps` descriptors, it calls `getSensorSpeed(settings, "Location")` and places the returned value in each descriptor's `sampleFrequencyMs` field (pseudo-source around lines 1441654–1441665). The native acquisition report documents the associated fused/GPS/network provider routing and request construction.

The 10,000 ms value in the supplied export remains a **manual setting**, consistent with the user's clarification. It is not the getter fallback.

## 3. In-recording Location frequency change

### UI/configuration callback

The Location sampling-change path is in HBC function #36020 at `0x008b1c7d` (1,622 bytes; three parameters). Its pseudo-source includes the branch around lines 1470450–1470525.

When the changed configuration object has `sensor === "location"`, the callback sets the descriptor-name list to:

```text
location
locationnetwork
locationgps
```

It parses the selected `sampling` value with `parseInt`, maps the three names to descriptor objects of the form:

```text
{name, sampleFrequencyMs: parsedSampling}
```

and invokes the manager's `adjustFrequency` method with that array.

The same callback has separate branches for Barometer and the grouped accelerometer/gravity/gyroscope/orientation/magnetometer sources. The Location branch is explicit and updates all three Location source names with one selected interval.

### Bridge-side adjustment gate

HBC function #13040, `adjustFrequency`, starts at `0x005d280d` (71 bytes; two parameters). Its pseudo-source is at lines 530579–530633.

The helper:
- filters the incoming descriptor array to source names already present in the bridge's current threshold map;
- recalculates each tracked threshold as `sampleFrequencyMs * 1,000,000 * 0.95`;
- compares the new threshold with the cached value and records whether any tracked value changed;
- calls the native module's `adjustFrequency(sensorList)` only when at least one tracked threshold changed.

This makes the adjustment conditional on the source already being tracked by the active bridge path. The helper is not a full enabled-source-set replacement: names omitted from the update array are not removed here.

### Native provider re-registration

The native bridge method `ReactNativeBackgroundSensorsModule.adjustFrequency(ReadableArray)` converts the input array to a Java List and delegates to `Llz7.e(List)` (Smali lines 6671–6700).

The existing 1.72 acquisition trace establishes that `Llz7.e` processes the listed sources by replacing their current registrations:
- fused Location: remove the previous fused callback and request a replacement using the new period;
- GPS/network LocationManager sources: remove the old listener updates and call `requestLocationUpdates` again with the new `minTimeMs`;
- ordinary Android sensors: unregister the prior sensor listener and register it again with the new sampling period.

For the Location UI branch, all three corresponding names are in the update array. If the bridge has those names in its threshold map and at least one threshold changes, the bridge forwards them to native re-registration.

The exact provider request construction is documented in [LOCATION_GPS_SAMPLING_CONTRACT_1.72.md](LOCATION_GPS_SAMPLING_CONTRACT_1.72.md) and [NATIVE_SENSOR_ACQUISITION_LLZ7_1.71_1.72.md](NATIVE_SENSOR_ACQUISITION_LLZ7_1.71_1.72.md).

## 4. Static state transition

```text
Location settings / sampling change
    ↓
function #36020: sensor == "location"
    ↓
parseInt(sampling)
    ↓
[{location, sampleFrequencyMs}, 
 {locationnetwork, sampleFrequencyMs},
 {locationgps, sampleFrequencyMs}]
    ↓
manager.adjustFrequency(...)
    ↓
function #13040: update tracked 95% JS thresholds
    ↓
if any tracked threshold changed
    ↓
ReactNativeBackgroundSensorsModule.adjustFrequency(...)
    ↓
Llz7.e(List)
    ↓
replace the listed fused / GPS / network registrations
```

The start-time default follows a separate path:

```text
settings.sensorState.Location.speed
    ↓
getSensorSpeed(settings, "Location") — function #15329
    ├─ valid stored BigInt speed → return configured value
    └─ absent / invalid speed      → return 0
    ↓
runRecordingStart builds Location provider descriptors
    ↓
native provider request receives the requested interval
```

## 5. What this does and does not prove

Proven statically:
- the effective Location getter fallback is zero;
- the start workflow uses the getter for the Location provider descriptors;
- the Location sampling-change callback updates the `location`, `locationnetwork`, and `locationgps` descriptors together;
- bridge-side update is conditional on tracked names and changed thresholds;
- the native helper replaces the listed provider registrations rather than only changing the JS timestamp gate.

Not proven by this static trace:
- actual callback cadence after setting zero or a manual interval;
- whether every device/provider accepts and honours a zero-interval request in the same way;
- timing or reliability under background execution, permission changes, provider loss or device-specific throttling.

## 6. Runtime fixtures still required

1. Start the original APK with the default Location setting. Record the descriptor value, fused/GPS/network request path, actual provider callback timestamps, JS-admitted timestamps and Location.csv rows.
2. Repeat with a manually selected 10,000 ms interval.
3. While recording, change the Location sampling value and determine whether each enabled provider is removed/re-requested and whether event cadence changes.
4. Repeat for fused, GPS-only and network-only sources where the UI permits them, including foreground/background and fine/coarse permission states.
5. Compare Metadata.csv requested `sampleRateMs` with actual Location.csv timestamp deltas; keep those as separate measurements.

## 7. Exact source anchors

| Evidence | Anchor |
|---|---|
| `getSensorSpeed` fallback | HBC function #15329, `0x00601ad0`, 351 bytes; pseudo-source 672331–672462; Location fallback at case 345 |
| Start-time Location descriptor construction | HBC function #35908, `0x008aa77d`, 7,027 bytes; pseudo-source around 1441654–1441665 |
| Configuration-change handler | HBC function #36020, `0x008b1c7d`, 1,622 bytes; pseudo-source around 1470450–1470525 |
| Bridge `adjustFrequency` helper | HBC function #13040, `0x005d280d`, 71 bytes; pseudo-source 530579–530633 |
| Native adjustment bridge | `ReactNativeBackgroundSensorsModule.adjustFrequency`, Smali 6671–6700 |
| Native Location re-registration | `Llz7.e(List)`, lz7.smali 881–1665; detailed route handling in [native acquisition trace](NATIVE_SENSOR_ACQUISITION_LLZ7_1.71_1.72.md) |

The Hermes pseudo-source is decompiler output, not the original JavaScript. No runtime/device result is claimed by this report.
