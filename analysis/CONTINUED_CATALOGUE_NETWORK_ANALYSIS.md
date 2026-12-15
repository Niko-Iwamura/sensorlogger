# Continued original APK analysis — catalogue, naming and network capture

**Reference build:** Sensor Logger Android 1.71  
**Source:** Hermes HBC99 bundle reconstructed to pseudo-source.  
**Analysis branch:** `inspect-original-apks`

This continuation picks up after the recording lifecycle / checkpoint / annotation / Bluetooth report and the export implementation report. Those earlier reports had already traced the principal record writer and export routes. The remaining relevant areas were catalogue updates, rename/name-picking, cached names, export filename selection, and ordinary Network/Wi-Fi collection.

The source is reconstructed Hermes pseudo-source, not original JavaScript. Register and closure names are decompiler artefacts; use the cited source windows as evidence and verify any delicate control flow against the surrounding HBC/Smali before porting it.

## 1. Recording catalogue semantics

The catalogue is keyed by a recording's **path**, not by its display title:

- `updateRecording` locates an entry with `findIndex(recording.path === suppliedPath)`, merges the supplied object into that record, and returns a new catalogue state. Source: `original-app-pseudo.js`, lines 570366–570437.
- `updateRecordingName` also locates the entry by path and changes its `title`. It does not construct a new recording path. Source: lines 570441–570522.
- `addRecording` checks for an existing entry with the same path and does nothing when it already exists. Source: lines 570523–570561.
- `removeRecordings` removes entries by matching their paths against the supplied path list. Source: lines 570563–570587.
- `getRecording` searches by path and normalizes a missing `tags` value to an empty array. Source: lines 570588 onward.

For non-imported, non-backed-up entries, the update functions compare old and new title/tag values and set `metadataSynced=false` if those metadata values changed. Backed-up or imported records skip that invalidation branch (lines 570391–570423 and 570471–570503).

**Parity implication:** renaming a recording is a catalogue-title change, not a folder rename. The underlying `path` remains the record identity used by lookup, update, and removal. Do not implement rename as a filesystem move unless separate filesystem evidence requires it.

## 2. Smart Name and cached-name picker

The settings store supplies these defaults:

- `getEnableSmartName` returns `true` when `enableSmartName` is absent/null; setter is `setEnableSmartName`. Source: lines 571176–571204.
- `getSmartNamePriority` defaults to `"default"`; setter is `setSmartNamePriority`. Source: lines 571205–571233.
- The Settings UI exposes both the Smart Name toggle and a priority picker. Its three templates are:
  - **Default:** `name → street → postalCode → district → city → subregion`.
  - **Prefer Street:** `street → district → city → subregion`.
  - **Prefer City:** `city → district → subregion`.
  The template objects store both a display name and the ordered field list. Source: lines 1185254–1185269; UI construction and `setSmartNamePriority` callback around lines 1184911–1184990.
- In the recording data callback, a valid `location` event (both coordinates present and non-NaN) enters a name-resolution path. When its closure guards permit, it calls Expo `Location.reverseGeocodeAsync({latitude, longitude})`, obtains the list of result objects and checks the chosen priority-template fields. It skips null/missing values, values in an exclusion list, strings matching only digits, and empty strings; the first usable candidate is retained. Source: lines 1436080–1436216.
- Before reverse geocoding, the callback calls `findClosestLocation(latitude, longitude, cachedNames)` when Smart Name is enabled. That helper computes `(cached.latitude-latitude)^2 + (cached.longitude-longitude)^2` and accepts the closest entry only when the squared distance is at most `1e-6`; a match supplies the cached name and bypasses reverse geocoding. Source: `findClosestLocation`, lines 1436741–1436800, called in the Location callback at 1436133–1436147. The cached list itself is empty when Cached Names is disabled.
- Cached-name lookup is disabled by default: `getCachedNamesEnabled` returns false when `cachedNames` is absent/null. Source: lines 573120–573148.
- `getCachedNames` returns an empty list while caching is disabled, otherwise it returns `cachedNamesValues` (or an empty list if no values exist). Source: lines 573054–573082.
- `addCachedNamesValue` appends one value and bounds the stored list to the newest 20: when the old list is already 20 or more, it first keeps the last 19, then appends the new value. Source: lines 573083–573119.

The rename submit path writes a cache entry only when its location object is available. The entry shape is exactly `{ name, latitude, longitude }`; it then calls `updateRecordingName` for the selected recording path. Source: lines 1448393–1448416.

**Parity implication:** keep the title, cached-name suggestion and storage path separate. Cache entries are names associated with coordinates, not alternate recording IDs. Preserve the 20-entry newest-first-insertion cap; the code appends new entries after retaining the last 19.

The candidate-to-title hand-off is now resolved: the Location callback keeps the selected candidate in the current segment-name state; `segmentTitle` returns the zero-padded index plus ` - ` plus that candidate, falling back to the segment date when no candidate exists. `splitRecording` assigns this value to the segment catalogue entry. Sources: `segmentTitle` at 1441714–1441748; `splitRecording` at 1441907–1442074.

**Still open:** the cached-name picker’s exact row-selection/delete affordances and reverse-geocode guard timing remain UI/runtime checks. The core cache-match threshold, reuse-before-geocode branch, candidate selection and segment-title hand-off are statically traced.

## 3. Export filename selection

- The default filename pattern is `RECORDING_NAME-DATETIME_UTC_FORMATTED`. Source: `getFileName`, lines 569238–569255.
- `setFileName` persists the selected pattern string; `setFileFormat` persists the selected format. Source: lines 573431–573451.
- The export chooser exposes six format records: ZIP CSV, JSON, Combined CSV, Excel Sheets, KML and SQLite. Combined CSV, Excel Sheets, KML and SQLite are marked `proOnly=true`; ZIP and JSON are not. Source: `getFormatOptions`, lines 1065603–1065648.
- The chooser builds 18 naming-pattern records. The supported token families include recording name, local/UTC formatted date, UTC epoch, device ID, platform and an aggregation option. Source: lines 1065651–1065723.
- `AGGREGATION_OPTION` is composed from the resampling interval, numerical grouping, categorical grouping and upsampling values, with an optional `-abs` suffix. Source: `makePath`, lines 1059249–1059323.
- Local date rendering is evaluated in the export path at export time, not frozen at recording time (also stated in the export-screen resource text at line 565327).

The Export screen renders the 18 `namingOptions` as selectable token-sequence presets. The `RenderSection` tap handler checks aggregation presets against the currently selected format: if an option ID contains `AGGREGATION_OPTION` and the format is not `.csv`, it shows `exportScreen.incompatibleNamingPattern` instead of selecting the option (lines 1372139–1372303). On the non-entitled/null-subscription path it calls `subscriptionNag` with `exportScreen.customFileNames` and `exportScreen.customFileNamesMessage`; the localized copy says Custom File Names is only available to paying subscribers (resource string around line 565327). The traced ExportScreen presents preset rows and token labels; it does **not** show a free-form token editor or arbitrary sequence composer. Therefore the evidence supports a paid naming-pattern selection/upgrade path, not a separately implemented editor in this screen.

The shared store helper `isPaidSubscriber` returns true only when the subscription is non-null and not the literal `"free"` (lines 573191–573214), while the option-row callback's immediate gate checks only whether its subscription value is non-null (1372247–1372286). Those tests are not identical: verify how the store normalizes a free-tier subscription before treating the callback as a complete paid-entitlement check.

Also preserve the existing discovered preset sequence mismatch: the preset ID containing `DEVICE_ID-PLATFORM` has a token sequence that omits `PLATFORM` (lines 1065660–1065667).

**Still open:** trace the cached-name suggestion picker and how Smart Name candidates are ultimately committed to the catalogue title; validate subscription states and the aggregation-format alert against runtime fixtures.

## 4. Network and Wi-Fi collection are separate streams

The recorder's generic `getUpdates` dispatcher branches on the sensor name. `Network` and `WiFi` are separate branches; they do not share the Bluetooth scan routine. Source: lines 1457825–1457866.

### Network state

The `getNetworkUpdates` path takes the active NetInfo state/details and constructs a record with these fields:

`type, isConnected, isInternetReachable, isWifiEnabled, isConnectionExpensive, ssid, bssid, strength, ipAddress, frequency, cellularGeneration, carrier`

The mapping is visible at lines 1457579–1457695. Missing/null detail values are normalized to null. SSID passes through the app's `encodeSsid` helper (lines 1457624–1457629).

Before collecting the Network stream, the dispatcher calls NetInfo `configure({ shouldFetchWiFiSSID: true })` (lines 1457858–1457865). The default NetInfo configuration has `shouldFetchWiFiSSID: false`, uses native reachability, and configures a HEAD request to `https://clients3.google.com/generate_204` with expected status 204; timeout settings are 5 s short, 60 s long and 15 s request (line 647766 and adjacent reachability code).

### Wi-Fi access-point scan

The Wi-Fi update wrapper is the anonymous `?anon_2_getWiFiUpdates` path (around line 1456887), which invokes the imported native method `reScanAndLoadWifiList()` (line 1456966). This is separate from the Network/NetInfo snapshot.

The generic `getUpdates` dispatcher raises a requested Wi-Fi period to at least **31,000 ms** when it is lower (lines 1457844–1457857). The app's configured default remains 40,000 ms as documented in the existing sensor-default analysis. The 31-second guard is visible in the JavaScript dispatcher; it should not be attributed to an Android native scan helper without additional evidence.

**Important naming trap:** the nearby JavaScript `startScan` function at line 651861 is the Bluetooth LE scanner; its error message explicitly says `[startScan] ble error thrown` (line 651903). It is not the Wi-Fi scanner. The Wi-Fi call is `reScanAndLoadWifiList()`.

### Native Android Wi-Fi implementation (DEX/Smali confirmed)

The generated evidence is `analysis/original-apk-1.71/native-network-smali-trace.txt`:

- `com/reactlibrary/rnwifi/RNWifiModule.assertLocationPermissionGranted` checks `android.permission.ACCESS_FINE_LOCATION`. If granted, it reads `Settings.Secure.location_mode`; a zero value rejects with `locationServicesOff` / `Location service is turned off`. Missing permission rejects with `locationPermissionMissing` / `Location permission (ACCESS_FINE_LOCATION) is not granted`. It only checks; this method does not request the permission. Smali lines 125–217.
- `reScanAndLoadWifiList(Promise)` invokes that guard, then calls `WifiManager.startScan()`. If it returns true, the module constructs the callback receiver with switch discriminator 2 and registers it for `android.net.wifi.SCAN_RESULTS`. Smali lines 8655–8770; the receiver switch table maps discriminator 2 to the result-handling branch (receiver lines 940–945).
- On the matching broadcast branch, the receiver unregisters itself, calls `WifiManager.getScanResults()`, converts the list, and resolves the Promise. If conversion throws, it rejects with code `exception` and the exception message. Smali lines 344–415.
- If `startScan()` returns false, it logs `Wifi scan rejected` and **resolves a string**, not an empty array and not a rejected Promise: `Starting Android 9, it's only allowed to scan 4 times per 2 minuts in a foreground app.` Smali lines 8677–8791. Treat this as the plugin's own explanatory message; it is not an independent statement of current Android platform policy.
- The converter maps each Android `ScanResult` to a bridge object containing `SSID`, `BSSID`, `capabilities`, `frequency`, `level` and `timestamp`. Empty SSID becomes `(hidden SSID)`. Frequency and level are integers; timestamp is copied from `ScanResult.timestamp` as a double without a conversion in this method. Smali lines 2154–2328.
- The separate `loadWifiList(Promise)` method does not start a new scan; it checks the same permission gate, reads the currently available `getScanResults()`, converts them and resolves. Smali lines 8495–8565.
- The bridge's current-connection getters use `WifiManager.getConnectionInfo()`: BSSID (uppercased), signal RSSI, frequency and IP address are returned separately from the nearby-access-point scan list. Smali lines 8082–8350.
- The decoded manifest declares `ACCESS_FINE_LOCATION`, `ACCESS_COARSE_LOCATION`, `ACCESS_BACKGROUND_LOCATION`, `ACCESS_WIFI_STATE`, `CHANGE_WIFI_STATE`, `ACCESS_NETWORK_STATE` and `CHANGE_NETWORK_STATE`; it does not declare `NEARBY_WIFI_DEVICES`. This is a manifest observation for this particular APK, not a recommendation to copy permissions blindly into a new target SDK.
- NetInfo is a separate active-network path. Its Android module calls `ConnectivityManager.getActiveNetwork()`, then `registerDefaultNetworkCallback()`, catching `SecurityException`. Smali lines 229–277 in `NetInfoModule.smali`. This supports the HBC finding that Network and Wi-Fi are distinct collection paths.

A sequencing detail worth preserving during parity checks: this native bridge calls `startScan()` before registering the scan-results receiver (the receiver is registered only when `startScan()` returns true). Static code establishes that order; whether it can cause a missed broadcast on a particular device/timing should be tested rather than assumed.

The JavaScript 31,000 ms minimum and the native plugin's “four scans per two minutes” message are separate observations. The first is a confirmed HBC guard; the second is the plugin's failure message. Their similarity is consistent with a rate-limit safeguard but does not prove that the JavaScript clamp was derived from the Android message.

**JavaScript-to-recording normalization:** once the native promise returns a list, `getWiFiUpdates` maps each entry, explicitly deletes the native `timestamp`, and runs `encodeSsid` on its `SSID`; the other ScanResult fields remain on the object (1456883–1456937). The common `getUpdates` event wrapper recognizes array results and calls the recorder once per array element, attaching a generated event time based on `Date.now() * 1,000,000` (1457883–1458008). Thus one successful scan produces separate `WiFi` records for the APs observed in that scan, with a shared event-time basis; the Android ScanResult's own timestamp is not retained in the recorded values.

**Potential rate-limit type mismatch:** when Android `startScan()` returns false, the native module resolves the explanatory string described above. The HBC `getWiFiUpdates` wrapper expects a non-boolean result to expose `.map()` and maps it as an array (1456912–1456937). A string does not satisfy that contract, so the rate-limit message appears likely to trigger a JS type error instead of becoming a structured Wi-Fi row. This is a source-level compatibility issue to verify in a runtime fixture, not a confirmed observed crash.

**Important naming trap:** the nearby JavaScript `startScan` function at line 651861 is the Bluetooth LE scanner; its error message explicitly says `[startScan] ble error thrown` (line 651903). It is not the Wi-Fi scanner. The Wi-Fi path calls `reScanAndLoadWifiList()`, which reaches Android `WifiManager.startScan()`.


## 5. Recording-list filters, sorting and tag editor

The local list is `RecordingsScreen` (HBC lines 1155426 onward). Do not confuse it with another component also named `Recordings` around line 1359049: that one belongs to a cloud-upload flow, and its `getTags` helper only reads `item.tags ?? []`.

### Recording-list filter semantics

- `RecordingsScreen` derives the available tag names from `Object.keys(calculateAllTags(recordings)).sort()` (1155611–1155631). The source helper walks all recordings and counts occurrences of each tag (1158893–1158933 in the Tags screen's inline equivalent; the exported `calculateAllTags` delegates to this same counter callback at 1159840–1159849).
- The selected-tag state is filtered against the current available tag names. Stale selections for tags no longer present are dropped (1155633–1155658).
- A recording passes the filter only when **every** selected tag is present in its `tags` array. It is an AND filter, not an OR filter. Missing/null `tags` are treated as an empty list (1155668–1155713).
- With no selected tags, the list is not restricted by tag. The Show All chip clears the selected-tag array, and each tag chip toggles membership in that array (SortByView, 1157987–1158124).
- The zero-state component receives two distinct messages: `recordings.noRecordings` and `recordings.noMatchingTags`. The list also renders `recordings.showingCount` with the filtered and total counts (1155902–1155924 and 1156236–1156243).

### Sort choices and a likely duration-label mismatch

The six displayed action-sheet options are Newest, Oldest, Longest Duration, Shortest Duration, Name A–Z and Name Z–A. The action-sheet callback writes the selected index directly into sort state; Cancel is index 6 (SortByView, 1157820–1157977).

The list comparator dispatch at 1155714–1155899 maps the first two, last two labels as expected:
- index 0: descending date (newest first);
- index 1: ascending date (oldest first);
- index 4: ascending title comparison (A–Z);
- index 5: descending title comparison (Z–A).

**Potential original-app bug:** the duration comparator branches appear reversed relative to their labels. Index 2 (labelled Longest Duration) sorts by `a0.duration - a1.duration`, which is ascending/shortest-first. Index 3 (labelled Shortest Duration) sorts by `a1.duration - a0.duration`, which is descending/longest-first (1155779–1155873). The index is passed directly from the action sheet (1157820–1157977), so there is no intervening label-to-index remapping in this component. This is strong static evidence of a mismatch in the reconstructed HBC control flow, but a runtime fixture is still needed before treating it as a user-visible defect; retain the observation rather than silently “correcting” it in the rebuild.

### Bulk selection and tag editing

- List selection is index-based over the currently filtered/sorted `items`; opening Details maps the selected row to its recording `path` (1155951–1155969).
- Delete maps selected indexes back to records, checks whether any selected item is not backed up while backup is enabled, warns about possible data loss, and after confirmation calls `deletePaths` with each selected record's path (1155980–1156091).
- Tags navigates to `Tags` with the selected recording paths; Export navigates to `Export` with the selected recording objects. Both exit selection mode before navigation (1156110–1156209).
- `TagsScreen` accepts either one `path` or multiple `paths`. It enters bulk mode only when `paths.length > 1`; otherwise it wraps the single path into a one-element list (1158811–1158880).
- Tag names are not stored in a separate global registry. The screen counts the tags currently present on all recording records, sorts the resulting names, and derives each bulk selection's state as `full` (all selected recordings have the tag), `partial` (some have it) or `none` (none have it) (1158893–1159020).
- Adding a tag trims the input, ignores empty input, rejects names longer than `MAX_TAG_LENGTH`, rejects values for which `checkReserved(tag)` is true, and then appends the tag to every selected recording where it is not already present. Each update is written through `updateRecording(path, {...record, tags})`; the input is cleared afterward (1159143–1159260).
- In bulk mode, tapping a `full` tag removes it from every selected recording; tapping a `partial` or `none` tag adds it to every selected recording that lacks it (1159413–1159515). This is a useful parity detail: partial state is normalized to “all selected have it” on the first tap.
- In single-record mode, tapping an existing tag opens a confirmation with Keep Tag / Delete Tag; confirming removes the tag from that recording. Tapping a missing tag adds it. This is record-local removal, not deletion from a global tag registry (1159291–1159412).

**Parity implication:** implement tag filters as conjunctions, compute tag availability from the local recording catalogue, and keep the tag editor path-based. Bulk tag actions should normalize a partial selection to all-on, while removal should remove from all selected records. Preserve the delete warning's dependence on backup state.

## 5. Sensor setting accessors

The settings accessors confirm that absent sensor-enable state is treated as disabled: `getSensorEnabled` reads `sensorState[name].enabled` and returns false when the value is absent/null (lines 671711–671731). `getSensorSpeed` performs name aliasing before looking up the stored `speed`: names beginning with `bluetooth` map to `Bluetooth`, `Compass` maps to `Magnetometer`, and `Watch Compass` maps to `Watch Magnetometer` (lines 671733 onward). Use the existing sensor-settings analysis for the per-sensor fallback values and UI validators.

## 6. Source trace and next work

The bounded extractor is `analysis/trace_catalogue_network_unresolved.py`. Its generated HBC source windows are `analysis/CONTINUED_CATALOGUE_NETWORK_TRACE.md`. The extraction workflow runs it alongside the previously existing recording and export traces.

The outstanding highest-value source work is now:

1. Trace cached-name suggestion selection/reuse and the final hand-off from the Smart Name candidate to the recording catalogue title; validate the reverse-geocode guards with fixtures.
2. Validate all 18 naming presets against actual export paths, including the `DEVICE_ID-PLATFORM` ID/sequence mismatch and the subscription-state gate discrepancy.
3. Check the apparent reversed duration-sort labels against runtime behavior; also test tag edge cases such as reserved names, max length, stale selections and mixed bulk states.
4. Validate Wi-Fi scan success, rate-limit and permission-denied paths on runtime fixtures/physical Android versions; static Smali does not establish real-device behavior.
5. Continue remaining sensor-specific filters and settings only where needed for the local recording parity scope.

This report is static source analysis. It does not claim that scans work on a physical device or that export/capture behavior has been validated by runtime fixtures.
