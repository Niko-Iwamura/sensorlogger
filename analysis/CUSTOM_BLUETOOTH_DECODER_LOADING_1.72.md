# Sensor Logger Android 1.72 — custom Bluetooth decoder loading and execution

**Target:** original Android 1.72 only  
**Branch:** `inspect-original-apks`  
**Evidence:** 1.72 Hermes pseudo-source and HBC function anchors from `analysis/original-apk-1.72/original-app-pseudo-1.72.js.gz`.  
**Evidence class:** static. No remote decoder URL was fetched or executed, and no BLE hardware fixture was run.

## 1. Result

The APK implements a **local dynamic Bluetooth decoder system**. Users add a URL to a Sensor-BLE-compatible JavaScript file. The app downloads and validates the source, saves a local copy under its documents directory, persists a small entry record in app settings, and registers the decoder objects with the Bluetooth decoder manager.

This feature is separate from the remote Skills/MCP marketplace. The Bluetooth decoder itself runs inside the app's JavaScript runtime and participates in the local recording path.

The persisted entry shape is:

```javascript
{
  id: "<uuid>",
  localFilename: "<uuid>.js",
  url: "<source URL>",
  decoderNames: ["<decoderName>", "..."]
}
```

A single source file may provide one decoder or a bundle of multiple decoders.

## 2. Persistence layout and lifecycle

### Settings record

The settings selector `getCustomDecoders(state)` returns `state.customDecoders`, falling back to an empty array when the state or property is nullish. `setCustomDecoders(state, entries)` is a normal StateProvider patch of the `customDecoders` field.

- Getter: HBC pseudo-source **574330–574348**.
- Setter: HBC pseudo-source **574349–574358**.
- The whole settings state is persisted under AsyncStorage key `state`; see [Location state persistence](LOCATION_FREQUENCY_ADJUSTMENT_AND_MAX_DEFAULT_1.72.md).

### Script file

The loader derives the script directory as:

```text
FileSystem.documentDirectory + "/decoders/"
```

It creates the directory if needed. Each source file is written as UTF-8 to:

```text
<documentDirectory>/decoders/<localFilename>
```

The generated `localFilename` is a UUID plus `.js`; the original URL is metadata, not the local file name.

- Directory construction: HBC around **1319255–1319280**.
- Ensure-directory helper: module 2791, HBC around **1317527–1317690**.
- Write: `saveDecoderFile`, HBC around **1318572–1318733**, calls FileSystem `writeFile(path, code, "utf8")`.
- Delete: `deleteDecoderFile`, HBC around **1318734–1318896**, checks `exists(path)` and then calls `unlink(path)`.

### Startup load: local file, not network refresh

The startup state loader calls `loadAllCustomDecoders(state.customDecoders)` after it has loaded/merged the persisted app state (HBC async loader **#39159**, pseudo-source around **1463523–1463525**).

`loadAllCustomDecoders` ensures the decoder directory exists, iterates saved entries, checks their `localFilename`, tests the corresponding local file, reads it as UTF-8, parses and validates it, and collects decoded definitions by entry ID. Its load path uses FileSystem existence/read operations; it does not call `fetchDecoderCode` or re-download the URL on every startup.

Read/parse failures are logged with the entry's local filename and processing continues through the remaining entries. The metadata entry is therefore not proof that its local source file exists or still parses successfully.

**Consequence:** normal app startup is offline-capable for already-installed decoders. Refresh is a separate explicit user action.

## 3. Add, refresh and delete UI behavior

**Component:** `CustomDecodersSection`, HBC pseudo-source **1174344**.

The section explains that users can add support for BLE beacons by supplying a Sensor-BLE-compatible decoder URL. It links to the Sensor-BLE documentation:
[Loading a custom decoder into Sensor Logger](https://github.com/tszheichoi/sensor-ble/blob/main/README.md#loading-a-custom-decoder-into-sensor-logger).

### Add

HBC `handleAddDecoder` starts at **1174487**.

The visible flow:
1. Opens the localized Add Decoder prompt. Its copy asks for a `.js` decoder URL and warns users to install only from a trusted source.
2. Trims the submitted URL and rejects an empty value.
3. Calls `fetchDecoderCode(url)`.
4. Passes the returned source to `validateDecoderFile(code)`.
5. If validation succeeds, extracts the decoder names and checks for name conflicts against other saved entries.
6. Creates a UUID entry and UUID-based `.js` local filename, writes the source, updates the `customDecoders` state, and applies the resulting dynamic decoder set.
7. Shows a success alert with a singular/plural count. Fetch, validation and name-conflict failures have separate localized alerts.

The entry's `decoderNames` list comes from the decoded objects, not from the source URL filename. Multiple names are supported for a bundle.

### Refresh

HBC `handleRefreshDecoder` starts at **1174940**.

- If the record has no saved URL, the UI shows the `decoderNoUrl` error and tells the user to remove/re-add it.
- Otherwise it fetches the source again, validates it and checks decoder-name conflicts while excluding the entry being refreshed.
- It overwrites the same local `localFilename`, updates the entry's `decoderNames`, reapplies the dynamic decoder registry and displays a refreshed-success alert.
- A failed fetch, validation or conflict does not constitute a successful update.

Refresh is thus an explicit source update, while startup reloads the locally saved source.

### Delete

HBC `handleDeleteDecoder` starts at **1175286**; the row-level delete confirmation and action are around **1175480–1175620**.

- A one-decoder entry gets a single-decoder confirmation.
- A bundle entry gets a bundle confirmation displaying its decoder count.
- On confirmation, the app removes the entry from the saved list, applies the remaining entries to the dynamic registry, then deletes its local script file using `deleteDecoderFile(localFilename)`.
- Cancel leaves the saved entry untouched.

The visible row also includes a refresh button, a delete button, the display label, and the number of decoders in the entry.

## 4. Source parser and accepted decoder shapes

The parser/validator utility is exported from module 2791. Important functions:

| Function | HBC / pseudo-source anchor |
|---|---|
| `checkSecurityPolicy` | #20564, **1317691 onward** |
| `parseDecoderCode` | #20565, **1317753 onward** |
| `wrapAdvertisementDecode` | #20566, **1317892 onward** |
| `validateDecoderFile` | #20567, **1317942 onward** |
| `getEntryDecoderNames` | #20568, **1318171 onward** |
| `applyCustomDecoderEntries` | #20574, **1318188 onward** |
| `findDecoderNameConflict` | #20570, **1318350 onward** |
| `fetchDecoderCode` | **1318401 onward** |
| `saveDecoderFile` | **1318572 onward** |
| `deleteDecoderFile` | **1318734 onward** |
| `loadAllCustomDecoders` | **1318897 onward** |

### Export normalization

Before evaluation, the parser rewrites common ES-module export forms into the module-export form expected by the loader:

- `export default X` becomes `module.exports.default = X`.
- `export const/let/var/function/class ...` has the leading `export` removed.
- Named `decoders` and `decoder` declarations receive generated `module.exports.decoders` / `module.exports.decoder` assignments when not already assigned.

The normalized source is wrapped in a strict-mode function and evaluated using the JavaScript `Function` constructor. The result resolver accepts a decoder from `module.exports.decoder`, `module.exports.default`, or a root exported object with `decoderName`; it also returns `module.exports.decoders` for bundle files.

### Accepted top-level forms

- **Single decoder:** an exported `decoder` object (or default/root decoder object).
- **Bundle:** a non-empty exported `decoders` array.
- If both `decoder` and `decoders` are exported, the single decoder must also be included in the array; otherwise validation fails.

### Per-decoder contract

The validation loop requires a decoder object with a non-empty `decoderName`. It accepts either:
- an `advertisementDecode` function; or
- a GATT-style decoder providing a `start` function and a `notify` array.

Names must be unique within one file. Duplicate names produce an indexed validation message. Empty/missing exports, an empty `decoders` array, mixed single/bundle exports not satisfying the inclusion rule, and malformed decoder entries are rejected.

After validation, `advertisementDecode` is wrapped in a try/catch adapter. An exception is sent to `console.warn` with the decoder name and the handler returns null rather than propagating that advertisement-decoder exception into the scan path. The GATT `start`/notification handlers are not shown receiving the same wrapper in this helper; their error behavior needs separate runtime validation.

## 5. Restricted-code gate — exact static policy

Before parsing, `checkSecurityPolicy` removes quoted string/template contents and comments from the source text, then tests the remaining text against eleven regex patterns:

| Restricted API / construct | Regex |
|---|---|
| `fetch(` | `/\\bfetch\\s*\\(/` |
| `XMLHttpRequest` | `/\\bXMLHttpRequest\\b/` |
| `WebSocket` | `/\\bWebSocket\\b/` |
| `AsyncStorage` | `/\\bAsyncStorage\\b/` |
| `NativeModules` | `/\\bNativeModules\\b/` |
| `globalThis` | `/\\bglobalThis\\b/` |
| `process` | `/\\bprocess\\b/` |
| `require(` | `/\\brequire\\s*\\(/` |
| dynamic `import(` | `/\\bimport\\s*\\(/` |
| `eval` | `/\\beval\\b/` |
| constructor-chain escape form | `/\\.constructor\\s*\\.\\s*constructor/` |

The dynamic Function wrapper also declares parameters named `eval`, `Function`, `require`, `NativeModules`, `ReactNativeBlobUtil`, `AsyncStorage`, `self`, `window`, `global`, `globalThis` and `fetch`, and invokes the wrapper with those parameters set to `undefined`. It supplies the actual `console`, `Buffer`, `exports` and `module` objects.

**Security interpretation:** this is a source-pattern gate plus global-name shadowing around dynamically evaluated JavaScript. It is not evidence of an OS-level sandbox, isolated VM, worker boundary or comprehensive security proof. The pattern list is finite and regex-based; do not describe downloaded scripts as harmless or assume the restrictions eliminate every possible side effect. The app itself warns the user to install only from trusted sources.

## 6. Dynamic decoder registry and peripheral matching

The Bluetooth decoder manager module **1784** starts with **12 bundled decoder modules** (modules 1785–1796) and maintains:
- the active decoder list;
- a dynamic-decoder list;
- a decoder-name lookup map.

Its exported methods include:

- `registerDynamicDecoder(decoder)`: replaces an existing active entry with the same `decoderName`, or appends a new one; updates the decoder-name map.
- `setDynamicDecoders(decoders)`: resets the active list to the 12 bundled entries, rebuilds the name map, registers the supplied dynamic decoders, and replaces the current custom-decoder test/matcher list.
- `findDecoderForPeripheral(peripheral, registry)`: matches a peripheral using manufacturer data (first four characters), normalized service UUIDs, and a substring match against the peripheral name; it also supports explicit `peripheral.decoderName` lookup through the decoder-name map.

The service UUID normalizer removes hyphens, lowercases the value and shortens Bluetooth-base UUIDs of the form `0000xxxx-0000-1000-8000-00805f9b34fb` to their 16-bit `xxxx` portion.

The custom-decoder utility's `applyCustomDecoderEntries(entries, loadedByEntryId)` removes in-memory decoder arrays for entries no longer present, replaces/retains the per-entry loaded arrays, flattens those arrays and calls the decoder manager's `setDynamicDecoders`. This is the bridge between persisted source-file entries and runtime decoder selection.

## 7. Recording and preview integration

The normal LoggerScreen setup loads the decoder manager and uses `findDecoderForPeripheral` for each discovered Bluetooth peripheral (HBC around **1441889**). For a matched decoder:

- If it has `start`, the recording path calls `connectPeripheral` and records decoded GATT notification values under `bluetooth-data-<decoderName>-<lowercase-device-id-without-colons>`.
- If it has `advertisementDecode`, the scan callback invokes it and records a decoded event under the same stream naming convention.
- For `variableFormat` decoders, the callback stores `{"_decoded":"<JSON string>" }` with commas replaced by pipes. The event-ingestion `expandDecoded` path converts the pipe delimiters back and parses the JSON; see [event ingestion and Sensor Zoo](EVENT_INGESTION_TRANSFORM_SENSOR_ZOO_1.72.md).
- Raw peripheral data, `BluetoothMetadata`, and decoded values remain separate streams, as documented in [the Bluetooth recording pipeline](BLUETOOTH_RECORDING_PIPELINE_1.72.md).

The Sensor Settings preview path also calls `findDecoderForPeripheral` (HBC around **1530745**). The dynamic decoder system therefore participates in both local sensor preview and full recording, not just a management screen.

## 8. Rebuild implications

1. Include custom Bluetooth decoders as a distinct **local extension subsystem**, not as Skills/MCP plugins.
2. Persist metadata records separately from script bytes. On startup, load the local file copy; do not silently require network connectivity for already-installed decoders.
3. Preserve single-decoder and multi-decoder bundle support, decoder-name conflict checks, refresh and delete behavior if exact feature parity is required.
4. Keep the 12 bundled decoders and dynamic decoders in a single active lookup registry with explicit precedence and name uniqueness.
5. Keep advertisement decoding and GATT connection/notification decoding as separate execution paths.
6. Preserve the `variableFormat` compatibility serialization only where existing exports/data require it; otherwise make any typed-field modernization an explicit compatibility decision.
7. Do not copy the original regex gate as if it were a robust sandbox. A safer rebuild should use an explicitly constrained execution model or a non-executable declarative decoder format where feasible. If arbitrary JavaScript compatibility is retained, isolate it and define resource/network/native API boundaries deliberately.
8. Treat script refresh, parse failure, decoder handler exceptions, peripheral disconnect and duplicate normalized stream names as observable failure cases.

## 9. Remaining validation

- [ ] Load a single-decoder file and a multi-decoder bundle from a known fixture.
- [ ] Validate malformed exports, empty arrays, duplicate names, missing `start`/`notify`, and advertisement handler exceptions.
- [ ] Verify conflict detection against bundled and other custom decoder names.
- [ ] Test add, refresh, delete and app-restart offline behavior, including a missing/corrupt local file.
- [ ] Test advertisement match precedence: manufacturer, service UUID, device-name substring and explicit decoder name.
- [ ] Test GATT connect/notify/disconnect, decoder exceptions and a device advertising multiple matching identifiers.
- [ ] Record actual stream names, timestamps, `variableFormat` serialization and generated CSV output.
- [ ] Review the restricted-code gate separately as a security property; static pattern recovery alone is not a security audit.

**Static conclusion:** the local decoder lifecycle, local file path, state record, parser/validator, restricted-code gate, dynamic registry and recording/preview integration are now traced. Runtime script and peripheral behavior remains untested.
