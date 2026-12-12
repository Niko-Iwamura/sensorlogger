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
- Cached-name lookup is disabled by default: `getCachedNamesEnabled` returns false when `cachedNames` is absent/null. Source: lines 573120–573148.
- `getCachedNames` returns an empty list while caching is disabled, otherwise it returns `cachedNamesValues` (or an empty list if no values exist). Source: lines 573054–573082.
- `addCachedNamesValue` appends one value and bounds the stored list to the newest 20: when the old list is already 20 or more, it first keeps the last 19, then appends the new value. Source: lines 573083–573119.

The rename submit path writes a cache entry only when its location object is available. The entry shape is exactly `{ name, latitude, longitude }`; it then calls `updateRecordingName` for the selected recording path. Source: lines 1448393–1448416.

**Parity implication:** keep the title, cached-name suggestion and storage path separate. Cache entries are names associated with coordinates, not alternate recording IDs. Preserve the 20-entry newest-first-insertion cap; the code appends new entries after retaining the last 19.

**Still open:** the complete Smart Name geocoding/field-priority selection path and the UI behavior for selecting/deleting/reusing cached names need a dedicated component trace. The stored priority key and defaults are confirmed, but the priority choices alone do not prove the full fallback order.

## 3. Export filename selection

- The default filename pattern is `RECORDING_NAME-DATETIME_UTC_FORMATTED`. Source: `getFileName`, lines 569238–569255.
- `setFileName` persists the selected pattern string; `setFileFormat` persists the selected format. Source: lines 573431–573451.
- The export chooser exposes six format records: ZIP CSV, JSON, Combined CSV, Excel Sheets, KML and SQLite. Combined CSV, Excel Sheets, KML and SQLite are marked `proOnly=true`; ZIP and JSON are not. Source: `getFormatOptions`, lines 1065603–1065648.
- The chooser builds 18 naming-pattern records. The supported token families include recording name, local/UTC formatted date, UTC epoch, device ID, platform and an aggregation option. Source: lines 1065651–1065723.
- `AGGREGATION_OPTION` is composed from the resampling interval, numerical grouping, categorical grouping and upsampling values, with an optional `-abs` suffix. Source: `makePath`, lines 1059249–1059323.
- Local date rendering is evaluated in the export path at export time, not frozen at recording time (also stated in the export-screen resource text at line 565327).

The localized export strings label **Custom File Names** as a paid feature. That is a UI/paywall clue, not proof of the custom editor's data model or token-validation logic. Source: line 565327.

**Still open:** trace the custom-name editor separately from the 18 preset picker entries, including how arbitrary sequences are validated, persisted and applied to every export format. Also preserve the existing discovered preset sequence mismatch: the preset ID containing `DEVICE_ID-PLATFORM` has a token sequence that omits `PLATFORM` (lines 1065660–1065667).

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

**Important naming trap:** the nearby JavaScript `startScan` function at line 651861 is the Bluetooth LE scanner; its error message explicitly says `[startScan] ble error thrown` (line 651903). It is not the Wi-Fi scanner. The Wi-Fi path calls `reScanAndLoadWifiList()`, which reaches Android `WifiManager.startScan()`.


## 5. Sensor setting accessors

The settings accessors confirm that absent sensor-enable state is treated as disabled: `getSensorEnabled` reads `sensorState[name].enabled` and returns false when the value is absent/null (lines 671711–671731). `getSensorSpeed` performs name aliasing before looking up the stored `speed`: names beginning with `bluetooth` map to `Bluetooth`, `Compass` maps to `Magnetometer`, and `Watch Compass` maps to `Watch Magnetometer` (lines 671733 onward). Use the existing sensor-settings analysis for the per-sensor fallback values and UI validators.

## 6. Source trace and next work

The bounded extractor is `analysis/trace_catalogue_network_unresolved.py`. Its generated HBC source windows are `analysis/CONTINUED_CATALOGUE_NETWORK_TRACE.md`. The extraction workflow runs it alongside the previously existing recording and export traces.

The outstanding highest-value source work is now:

1. Trace the Smart Name geocoding/priority algorithm, cached-name suggestion UI, and the complete rename/tag interaction path.
2. Trace the Custom File Names editor and validate all 18 preset sequences (including the ID/sequence mismatch) against actual export path generation.
3. Trace the Recordings screen tag-filter interaction and verify whether tag selection, search and sorting have additional persistence semantics.
4. Validate Wi-Fi scan success, rate-limit and permission-denied paths on runtime fixtures/physical Android versions; static Smali does not establish real-device behavior.
5. Continue remaining sensor-specific filters and settings only where needed for the local recording parity scope.

This report is static source analysis. It does not claim that scans work on a physical device or that export/capture behavior has been validated by runtime fixtures.
