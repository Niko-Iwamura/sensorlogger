# Smart Name and cached-location naming — Sensor Logger 1.72

## Scope and evidence

This report traces the 1.72 local naming settings and the related recording-data path in reconstructed Hermes pseudo-source, with the key cache helpers cross-checked against raw Hermes bytecode. The pseudo-source is decompiler output, not original JavaScript. Line numbers below are navigation anchors into `analysis/1.72-pseudo.js`; HBC function IDs are bundle-specific.

Relevant raw HBC functions:

- `#13801 getCachedNames`
- `#13802 addCachedNamesValue`
- `#13803 getCachedNamesEnabled`
- `#13804 setCachedNamesEnabled`
- `#21595 gotData`
- `#21597 findClosestLocation`

## 1. Two distinct settings

The app has two separate naming mechanisms:

- **Smart Name** (`enableSmartName`): location-based automatic naming. The settings description says it names recordings based on location when the Location sensor is enabled.
- **Cache Names** (`cachedNames`): in Integrated workflow, a manually chosen recording name and its location can be reused for future recordings made nearby.

Do not collapse these into one preference. The cache preference controls whether the saved cache list is exposed to the recording pipeline; Smart Name is a separate geocoding-related setting.

Evidence:
- Smart Name setting labels and descriptions: pseudo-source lines 565341–565343.
- Cache Names labels and “~100m” description: line 565343.
- Settings state keys include `enableSmartName`, `smartNamePriority`, `cachedNames`, and `cachedNamesValues`: line 575799.
- Settings UI reads/writes Smart Name and its priority: lines 1186826–1186879.
- Cache Names UI state is read/written separately: lines 1186328–1186339.

## 2. Cache read and write contract

### Read

`getCachedNames(state)` returns an empty array when:

- state is nullish;
- `state.cachedNames` is false/nullish; or
- `state.cachedNamesValues` is nullish.

Otherwise it returns `cachedNamesValues` directly. It does not clone, sort, or filter entries.

Evidence: pseudo-source lines 573307–573324; raw HBC function #13801 around disassembly lines 583972–583993.

### Write and retention

`addCachedNamesValue(state, entry)`:

1. Reads `state.cachedNamesValues`, defaulting to an empty array when nullish.
2. If the current list has 20 or more entries, keeps only its last 19 entries.
3. Appends the new entry.
4. Returns a shallow state copy with the replacement `cachedNamesValues` array.

The maximum retained list length is therefore **20**. Oldest entries are evicted first. There is no timestamp-based expiry or distance-based cleanup in this helper.

Evidence: pseudo-source lines 573327–573361; raw HBC function #13802 around disassembly lines 583995–584058.

### Entry schema and insertion condition

The Integrated-workflow submit handler constructs this entry:

```javascript
{
  name: submittedName,
  latitude: firstLocation.latitude,
  longitude: firstLocation.longitude
}
```

It inserts the entry only when:

- the submitted name differs from the recording's existing title; and
- a first-location coordinate pair is available.

If the title is unchanged, or no location was captured, it skips cache insertion and still proceeds to update the recording name.

Evidence: pseudo-source lines 1450292–1450395, especially the nested submit callback around 1450330–1450380. The setting helper called is `addCachedNamesValue` (function #13802).

## 3. Proximity lookup is coordinate-space arithmetic, not geodesic distance

`findClosestLocation(latitude, longitude, cachedNames)` scans every cached entry and calculates:

```text
distanceSquared =
    (entry.latitude  - latitude)²
  + (entry.longitude - longitude)²
```

It tracks the nearest entry only while `distanceSquared <= 0.000001` and returns that entry's `name`. If no entry meets the threshold, it returns null/undefined.

Raw HBC function #21597 proves:

- initial best-distance value is `1e-6`;
- latitude and longitude deltas are independently squared;
- the squared deltas are added;
- the candidate replaces the current best only when its sum is less than or equal to the current best;
- the result is the selected entry's `name`.

Evidence: pseudo-source lines 1438717–1438777; raw HBC disassembly lines 875139–875225.

This is **not a true 100-metre radius calculation**. It does not use a haversine/geodesic formula or compensate longitude distance by latitude. The UI's “~100m” description is an approximation. The effective acceptance region is a circle in latitude/longitude-degree space with squared radius (10^{-6}), which is geographically distorted and latitude-dependent.

At the equator, a 0.001° latitude or longitude difference is roughly 111 metres; longitude distance shrinks with cosine of latitude. A native parity implementation should reproduce the original arithmetic if strict behavioural compatibility is required, rather than silently replacing it with a geodesic radius.

## 4. First-location and reverse-geocoding path

The `gotData` handler checks location events for non-null, non-NaN latitude and longitude. It records the first valid coordinate pair in a closure slot and does not replace that first pair on subsequent location events.

When a cached-name list is present, it calls `findClosestLocation` with that first coordinate pair. On a cache miss, the code checks the Smart Name enablement flag before proceeding into `reverseGeocodeAsync`.

The reverse-geocoding result is examined using the selected `locationPriorityTemplates` entry. The parser walks returned address objects and the configured priority keys, and accepts a candidate only if it is:

- not null;
- not in the excluded-value list;
- not digits-only (regular expression `^\\d+$`); and
- non-empty.

Evidence: pseudo-source lines 1438095–1438184, including `gotData` function #21595 and the `findClosestLocation` call.

**Important unresolved point:** this static trace establishes the cache lookup and reverse-geocoding candidate extraction, but does not yet prove the final assignment path from the resolved address/cache result into the persisted recording title. Do not treat “geocoder returns a place string” as proof that the title is automatically changed. That final handoff needs a dedicated closure/call-site trace or a runtime fixture.

## 5. Native rebuild contract

For strict 1.72 parity:

- Keep Smart Name and Cache Names as independent settings.
- Cache entries use `name`, `latitude`, and `longitude`.
- Cache list is exposed as empty when Cache Names is disabled.
- Retain at most 20 entries, evicting oldest first.
- Add a cache entry only on Integrated-workflow submit when the submitted title differs from the existing title and first-location coordinates exist.
- Capture the first valid location coordinate pair, not the last.
- Match using the original squared-degree threshold and nearest-entry selection, unless an intentional compatibility correction is documented.
- Preserve the address-priority scan and reject null, excluded, numeric-only and empty strings.
- Keep the final auto-title assignment unresolved until its handoff is proven.

## 6. Open validation

- Determine whether cache lookup supplies a title directly or only suppresses/changes the geocoder path.
- Trace the asynchronous reverse-geocoder result through to the actual recording-title update.
- Verify cache behaviour when disabled but old values remain in settings.
- Verify no-location, invalid-coordinate, no-network, empty-address and geocoder-error cases.
- Verify boundary points around the (10^{-6}) squared-degree threshold, high latitudes, and multiple cached entries.
- Verify whether duplicate names/coordinates are retained as separate entries.
