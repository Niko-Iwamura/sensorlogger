# Configuration clipboard export and restore — static trace (Sensor Logger 1.72)

**Status:** core wire format and primary helper behavior traced; caller/state-commit details remain partially open.

## Evidence scope

Generated from the original 1.72 Hermes source trace in `analysis/ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md`, especially:
- `decodeConfig`: source lines 568985–569059
- `getExportable`: 569775–569889
- `restoreFromExported`: 569890–570219
- deep-link dispatch: 689360 onward; config branch at 689380–689383
- notification prompt helper: 695939–696075
- Settings clipboard copy/paste UI: 1183358 onward

## Export wire format — established

The export path is not plain JSON.

1. `getExportable(settings, asLink)` reduces the settings object to the module's `exportableStates` allow-list.
2. The special `sensorState` member is filtered separately. It retains selected sensor-state entries but excludes keys beginning with `bluetooth`.
3. It normalizes two values before serialization:
   - `keepAwake: 'On & Black'` is rewritten to `'On & Dim'`, with the associated compatibility flag set.
   - One legacy file-format value is rewritten to `.zip`, with its associated compatibility flag set.
4. It runs `JSON.stringify(exportable, null, 0)`.
5. The JSON string is compressed through the bundled compression helper with argument `10`.
6. The compressed bytes are Base64-encoded.
7. With `asLink=false`, the Base64 string is returned. With `asLink=true`, it returns `APP_URL + 'config/' + base64`.

The Settings clipboard-copy handler calls `getExportable(currentSettings, false)`, prepends `sensorlogger://config/`, and writes the resulting string with the clipboard `setStringAsync` method. Therefore the clipboard representation is:

`sensorlogger://config/<base64(compress(JSON.stringify(exportableSettings)))>`

The export helper uses an allow-list; it does not blindly serialize the entire live settings object.

## Decode path — established

`decodeConfig(input, errorMessage)`:

1. Normalizes supported HTTPS app/link URLs into the `sensorlogger://` scheme using `handleUrlOrScheme`.
2. Removes the `sensorlogger://config/` prefix.
3. Base64-decodes the remaining text into bytes.
4. Decompresses the bytes.
5. Parses the decompressed text as JSON.
6. Recomputes/normalizes `fileFormat` and `fileName` through the module helpers.
7. Returns the decoded object.

The decode body is wrapped in a catch path. On failure it logs the caught value, optionally shows an Alert when an error-message argument is supplied, and returns an empty object. This is a soft-failure return, not a thrown parse error from this helper.

## Restore path — established, with boundaries

`restoreFromExported` calls `decodeConfig` first. An empty decoded object returns the original state argument unchanged.

For a non-empty decoded object, the helper constructs a candidate state object and selectively copies imported keys. It has explicit handling for:
- subscription-related legacy compatibility logic;
- sensor-state reconciliation against the current device's sensor list;
- exclusion of Bluetooth-prefixed sensor-state keys;
- array-valued settings that are sliced to the corresponding configured array length;
- `keepAwake` compatibility normalization;
- Sensor Zoo configuration validation and user alerts;
- incomplete-restoration and unavailable-sensor alerts.

The function returns a state object; the inspected body does not itself demonstrate the final React/provider state commit or persistence write. That commit must be tied to the callers before claiming the complete restore transaction.

The implementation also contains HTTP/MQTT-related branches. Those are outside this project's local parity scope and are not requirements for the rebuild.

## Deep-link path — established

The shared `handleUrl` dispatcher normalizes the incoming URL and explicitly recognizes the `sensorlogger://config/` prefix. The config branch invokes the restore helper and then invokes `promptNotificationsForConfig` on the resulting configuration. A separate failure callback supplies the message “Failed to import configuration from link”.

The notification helper decodes the configuration again, checks whether the imported configuration needs notifications, and only then invokes the notification prompt path. This is ancillary notification behavior, not part of the serialized settings payload itself.

## Settings clipboard restore — partially traced

The Settings paste handler reads clipboard text with `getStringAsync`. Its callback invokes `restoreFromExported` and supplies the Settings-specific failure text `settings.export.restoreFailedError`. The current extracted window establishes this route and the helper's return contract, but the complete callback argument mapping and final state-provider commit still need a focused closure/caller trace.

## Important implementation conclusions

- Preserve the compressed-JSON + Base64 + `sensorlogger://config/` wire format if compatibility with original exports is desired.
- Do not use a generic JSON merge as a substitute: the original helper has an explicit allow-list and special reconciliation/normalization logic.
- Do not reproduce subscription-tier or business/product restrictions. They are intentionally excluded from this rebuild's requirements.
- Do not treat notification prompting, HTTP/MQTT branches, or Study/cloud workflows as local settings parity.
- Keep error handling explicit: malformed payloads can decode to an empty object, while restore callers also have their own error callback/message paths.

## Still open

1. Resolve the `exportableStates` allow-list and `freeTierLimits` constant contents from their defining module scope, not just their exported getters.
2. Trace the full Settings paste callback closure, including all arguments and the final provider/state setter or persistence path.
3. Trace the deep-link caller's complete config branch and confirm whether its state commit is the same provider path.
4. Determine whether the array slicing in restore is purely structural compatibility behavior or a product limit. Do not carry product limits into the rebuild.
5. Tie the helper's error-message parameter and notification prompt inputs to named caller arguments with closure identity evidence.

Until those are closed, classify ST-01 as **core format traced / restore transaction partially open**, not fully closed.
