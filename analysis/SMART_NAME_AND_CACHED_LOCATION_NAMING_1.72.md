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


## 7. Follow-up: cache-hit short circuit and asynchronous result capture

A closer read of the 1.72 `gotData` event handler resolves the order of operations:

1. On the first valid location event, the handler stores the latitude/longitude pair in its first-location closure.
2. If cached names are enabled, it calls `findClosestLocation(latitude, longitude, cachedNames)` and stores the returned name in a separate closure value.
3. Only when that cache result is nullish does it test the Smart Name enablement flag.
4. If Smart Name is enabled, it calls `reverseGeocodeAsync({latitude, longitude})`.
5. The promise's `.then` callback scans the returned address objects against the configured priority template and stores the first acceptable value in the closure value.

Consequently, a cache hit takes precedence over Smart Name and suppresses the reverse-geocoding request. A cache miss with Smart Name disabled does not invoke reverse geocoding. This is stronger than merely saying the cache can be used as a fallback: it is an explicit short-circuit in the location-event path.

Evidence: pseudo-source lines 1438095–1438184, especially the branch at 1438120–1438135 and the promise callback at 1438136–1438184.

The app's JS wrapper for `reverseGeocodeAsync` forwards the supplied coordinate object to the Expo Location native module's `reverseGeocodeAsync` method. It rejects inputs whose latitude or longitude is not a JavaScript number (the decompiled check is against Hermes BigInt values, followed by a TypeError for invalid coordinate objects). It does not itself implement geocoding.

Evidence: pseudo-source lines 1390949–1391080; raw HBC function #? is not assigned here because the available report does not yet include a verified function-ID mapping for this wrapper.

### What this still does not prove

The selected cache/geocoder string is held in the event handler's closure and is not visibly assigned to a recording title in the inspected `gotData` body. The remainder of that handler processes sensor events through configured processors and writes transformed event values; that is not evidence of a recording-title mutation.

Therefore the final title handoff remains **unproven**. In particular, do not implement a title mutation merely because the place string has been resolved. The next static trace must identify the consumer of this closure value (or prove it is only used for another purpose), and separately identify the title persistence API/call site.


## 8. Follow-up: downstream title-formatting clue, but not a proven title mutation

The same recording-module environment also defines `segmentTitle(index, segment)` (pseudo-source lines 1443690–1443727). It pads the supplied index to three digits. It then reads the module's `_closure0_slot133` value:

- if that value is nullish, it appends `" - "` plus a date string derived from `segment.date`;
- if it is non-null, it returns only the padded index.

The `gotData` location path assigns the cache hit or selected reverse-geocoder string into its `_closure0_slot133` closure value (lines 1438120 and 1438181). Both functions are emitted with the same enclosing environment label in the decompiler. This is a plausible downstream dependency: a resolved place value changes whether the segment title includes the date suffix.

However, `segmentTitle` itself does **not** append the place-name string; it only tests nullness. Its generated function binding is at line 1443727, and no direct call site for that binding was recovered in the inspected pseudo-source. Therefore this is evidence of a conditional segment-title formatting path, not proof that Smart Name writes the main recording's persisted `title`. The latter remains open.

## 9. Follow-up: title persistence API is independent of the geocoder closure

The recording-name persistence reducer is updateRecordingName (raw HBC function #13690, disassembly around line 581250; pseudo-source around line 570685). Its contract is explicit:

1. It receives the proposed title as its first argument, the recording object as its third argument, and the catalogue state as its fourth argument.
2. If the proposed title strictly equals the recording's current title, it returns the state unchanged.
3. Otherwise it copies the recording and assigns the supplied value to recording.title.
4. It replaces the matching recording in the recordings array.
5. For a backed-up, non-imported recording, a title or tags change clears metadataSynced.

The reducer does not read the Smart Name closure slot, call the geocoder, or derive a title from coordinates. Its title mutation is a plain caller-supplied value assignment.

Two callers are visible in the 1.72 pseudo-source:

- The recording rename prompt passes its entered value to updateRecordingName (around lines 1065870–1065886).
- The Integrated-workflow submit callback passes its submitted value to updateRecordingName after the optional Cache Names insertion (around lines 1450356–1450395). The cache entry uses that submitted value and the first-location coordinates; this is a manual-name cache write, not a Smart Name geocoder result being persisted.

The geocoder/cache result is written to _closure0_slot133 in gotData (#21595; around lines 1438120 and 1438181). The only consumer found in the same recording-module lexical environment is segmentTitle (#21614; around lines 1443690–1443727): it checks whether the slot is nullish. When nullish, it appends " - " plus the segment date string; when non-null, it returns only the zero-padded segment index. It does not append the place string. A scan of the remainder of that enclosing pseudo-source region (lines 1443728–1454853) finds no invocation/reference to the stored segmentTitle closure binding, so the exact caller/use of this helper is still not recovered.

### Current conclusion

- **Proven:** the Smart Name/cache location result changes the nullness state consumed by the segment-title formatter; the formatter conditionally suppresses its date suffix.
- **Proven:** the catalogue's persisted recording.title is changed only by updateRecordingName when a caller supplies a different title. The traced rename and Integrated-workflow callers supply user-entered/submitted text.
- **Not proven:** whether any other caller derives a title from the geocoder/cache result, or exactly where segmentTitle is invoked to produce segment filenames/labels.
- **Not supported by the current evidence:** automatically assigning the reverse-geocoded place string to the main persisted recording title.

### Rebuild implication

Do not wire Smart Name directly into recording.title on the basis of this trace. Preserve the separately evidenced manual rename/Integrated-workflow title update and the cache write. Keep the segment-title date-suffix rule as a separate compatibility behaviour, pending recovery of its call site and a runtime observation.

### Evidence map

| Behaviour | Evidence |
|---|---|
| updateRecordingName title assignment and early return | HBC #13690, 1.72.hasm lines 581250–581324; pseudo-source lines 570685–570766 |
| Rename prompt caller | pseudo-source lines 1065870–1065886 |
| Integrated-workflow caller and cache insertion | pseudo-source lines 1450356–1450395 |
| Geocoder/cache closure writes | HBC #21595; pseudo-source lines 1438120–1438181 |
| Segment formatter reads closure slot and emits date suffix only for null | HBC #21614, 1.72.hasm lines 875792–875830; pseudo-source lines 1443690–1443727 |
| No recovered helper invocation in enclosing region | pseudo-source lines 1443728–1454853; no reference to the stored segmentTitle closure binding in that range |


## 8. Follow-up: segment-title consumer resolved (1.72)

The previously unresolved segment-title consumer is now traced in the 1.72 recording workflow.

The `segmentTitle(index, recording)` helper at pseudo-source 1443690–1443727 reads the same closure value populated by the location/cache path (closure slot 133):

- It formats the segment index as a three-character zero-padded string.
- If the location-derived closure value is non-null, it appends that value.
- If the value is nullish, it instead derives `Date(recording.date).toDateString()`.
- It returns `NNN - <location name>` or `NNN - <date string>`.

The `splitRecording` function assigns this helper's result to the segment recording object's `title` before calling `addRecording` (pseudo-source 1443977–1444053).

**Resolved distinction:** Smart Name/cache output is consumed by the segment-title path. This does **not** establish that the main recording title reducer is automatically mutated; it establishes the segment record's title handoff. The earlier conclusion that no title handoff was proven should be read narrowly as applying to the main recording title, not segment titles.

Detailed lifecycle context: [CHECKPOINT_SEGMENT_ROTATION_DEEP_DIVE_1.72.md](CHECKPOINT_SEGMENT_ROTATION_DEEP_DIVE_1.72.md).


## 10. Reverse-geocoder rejection and no-network behavior

The asynchronous failure path is now bounded in raw 1.72 HBC. The important distinction is between what the JavaScript bundle guarantees and what the Expo/native geocoder returns on a device with no network.

### 10.1 Cache miss → asynchronous geocoder

The location-event callback is HBC Function **#30345** at `0x007ea903` (1,886 bytes). It is created by `gotData` Function **#21595** at `0x006b806c` (closure creation at #21595 relative offset `0x0448`).

In #30345:

| Relative offset | HBC operation | Meaning |
|---:|---|---|
| `0x010b–0x0139` | Read parent environment slot 20; if enabled, read first coordinates and call closest-cache helper; store result in slot 133 | Cache lookup precedes Smart Name. |
| `0x013d–0x0149` | Load slot 133; compare with null; read Smart Name Boolean from parent env slot 2 | Geocoder branch is taken only when cache result is nullish and Smart Name is enabled. |
| `0x014c–0x016a` | Create environment and load selected `locationPriorityTemplates[priority].value` | Capture the address-priority key list for the callback. |
| `0x016e–0x019c` | Load `reverseGeocodeAsync`, create {latitude, longitude}, invoke it | Start native reverse-geocoding request. |
| `0x01a1` | `GetById 'then'` | Attach a Promise success callback. |
| `0x01a6–0x01ab` | Create closure #35896 and invoke `.then(success)` | Only one callback is supplied; there is no rejection callback. |

The reverse-geocode call and `.then` attachment are before the first exception-table protected range in #30345 (which begins at `0x01e8`). There is no `.catch`, rejection handler, retry, timeout or explicit network-reachability check around this operation.

### 10.2 What happens when the request resolves

Success callback **#35896** is at `0x008aa038` (145 bytes). It iterates the returned address array and accepts the first candidate that:
- is not null;
- is not in the configured exclusion list;
- does not match `^\\d+$`;
- has non-zero length.

It writes the accepted string into parent environment slot **133** at callback-relative `0x007a`. If the result array is empty or every candidate is rejected, the callback returns without writing slot 133; the slot remains nullish.

That nullish value is consumed by `segmentTitle` (#21614): it formats `NNN - <date string>` when no location value is present, and `NNN - <location name>` after a valid cache/geocoder result has populated the slot. The main persisted recording title remains a separate caller-supplied value; this path does not prove a main-title rename.

### 10.3 Rejection and network-off consequences

The Expo JS wrapper's async generator **#35787** at `0x008a72de` calls the native Location module's `reverseGeocodeAsync` at relative `0x00ac–0x00b2`. Its exception handler stores the caught exception and rethrows it at `0x0107–0x0110`; it does not convert failure to an empty result or fallback string.

Combining that wrapper with caller #30345 gives these static outcomes:

| Native result | JavaScript outcome | Segment-title state |
|---|---|---|
| Promise resolves with acceptable address | #35896 stores the selected string in slot 133 | A later split can use `NNN - <location name>`. |
| Promise resolves with empty array or no acceptable candidate | Success callback leaves slot 133 unchanged | A later split uses `NNN - <date string>`. |
| Promise rejects | #35787 rethrows; caller attached only `.then(success)` and has no rejection handler | Slot 133 remains nullish; the rejected chain is not recovered here. |
| Device has no network | Not uniquely determined by the JS bundle | Depends on whether the platform geocoder rejects or resolves empty; there is no app-level connectivity check or fallback in this caller. |

The sensor-event callback does **not** await the reverse-geocode Promise. It attaches `.then` and continues to subsequent processor/event handling at #30345 offsets `0x01b0+`. This creates a timing boundary: if a checkpoint calls `segmentTitle` before the geocoder success callback has written slot 133, that segment receives the date suffix; a later checkpoint after successful resolution may receive the location label. This is a source-derived race possibility, not a demonstrated device observation.

### 10.4 Rebuild implications and remaining validation

- Treat reverse geocoding as optional naming enrichment, never as a prerequisite for accepting or persisting sensor events.
- Preserve the cache-hit short circuit and the existing address-priority/exclusion rules where compatibility is required.
- Do not let a rejected geocoder Promise abort recording or event ingestion.
- Decide deliberately whether the rebuild should preserve the original unhandled rejection diagnostic or improve it with explicit error capture; either way, keep the segment title deterministic and define whether location enrichment is frozen at recording start or applied only to future segments.
- Runtime fixtures still need to distinguish airplane mode/offline with location enabled, platform geocoder service unavailable, empty geocoder result, permission/provider state, delayed result crossing a checkpoint, and a successful result before the first checkpoint.

**Static conclusion:** cache-hit/miss and success/failure control flow is traced. The native no-network result and the exact device-visible handling of the unhandled rejection remain platform/runtime questions. No offline/device fixture is claimed complete.
