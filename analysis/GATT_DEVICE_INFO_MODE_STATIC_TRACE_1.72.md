# Bluetooth GATT Device Info mode — static trace (Android 1.72)

**Status: STATIC CLOSED / RUNTIME OPEN.** The setting, Hermes producer, native GATT bridge, mode-to-scan flag and metadata consumer are now joined. The remaining questions concern actual handset connection timing, device compatibility and whether the two non-Off labels have any practical distinction outside the recovered call paths.

**Target:** original Android Sensor Logger 1.72 only.

## Settings and stored values

Settings exposes `Off`, `Scan` and `Always`. Its subtitle says the feature briefly connects to nearby devices to read manufacturer/model, is not required for decoding and may interrupt data from some devices.

The Settings row maps the selection to those literal values and calls `setGattMode`. The setting is in the configuration export allowlist; clean-install default is `Off`.

Source anchors: option builders **1173927–3968**; row/setter **1184072–4125**; getter definition **573963**; setting getter read **1181752**; `setGattMode` call **1184092**.

## Application-side Device Information producer

The producer is in the Hermes Bluetooth manager, not in a dedicated native Device Information implementation.

### Service discovery and characteristic reads

The helper reconstructed as `getDeviceInformation` is pseudo-source **649301** and raw Hermes function **#32809**. It:

1. Receives the peripheral/device identifier and obtains its discovered GATT services/characteristics through the native bridge.
2. Selects Device Information Service UUID `180a`.
3. Iterates the discovered characteristics and recognizes these characteristic UUIDs:

| Characteristic UUID | Result property |
|---|---|
| `2a29` | `manufacturer` |
| `2a24` | `model` |
| `2a25` | `serialNumber` |
| `2a27` | `hardwareRevision` |
| `2a26` | `firmwareRevision` |
| `2a28` | `softwareRevision` |

4. Reads the matching characteristic through the UUID-driven native read bridge. The returned bytes are converted through `Buffer.from(...).toString()`; commas are replaced before the values are stored in the metadata object.
5. Builds the `serviceUUIDs` field from discovered services and creates the metadata object with `hasDeviceInfo: true`.

The complete UUID-to-field map is visible at **653271**; the Device Information service/characteristic loop is in **649412–649490**. Raw HBC function #32809 contains the literal `180a`, the `hasDeviceInfo: true` object creation, the byte-to-string conversion, the characteristic map lookups and the service UUID assembly.

### Native bridge boundary

The retained [1.72 GATT Smali evidence](original-apk-1.72/native-smali/gatt/) shows generic UUID-driven operations, not a Device Information-specific parser:

- `BleManager.retrieveServices(deviceId, callback)` resolves the peripheral and queues service retrieval. The native `onServicesDiscovered` path enumerates all services/characteristics and returns UUIDs, properties, permissions and descriptors in generic maps.
- `BleManager.read(deviceId, serviceUUID, characteristicUUID, callback)` accepts the service and characteristic UUIDs from the JavaScript caller. The peripheral helper searches for a readable matching characteristic, starts the read, and reports raw bytes/status or generic errors.
- Characteristic-read completion is posted through the native handler/queue. Device Information names and value decoding are performed in Hermes.
- Generic connect/disconnect/close operations are available on the same manager/peripheral abstraction.

Exact Smali anchors:
- `analysis/original-apk-1.72/native-smali/gatt/smali_classes2/it/innove/BleManager.smali`: `connect` at 3579, `disconnect` at 4051, `read` at 6260, `retrieveServices` at 9045.
- `.../it/innove/h.smali`: UUID-driven peripheral read helper `l(UUID, UUID, Boolean, Callback)` at 2804; `onCharacteristicRead` overloads at 5618 and 5642; `onConnectionStateChange` at 6173; `onServicesDiscovered` at 7015.
- `analysis/original-apk-1.72/native-smali/gatt/smali/sj.smali`: queued service-discovery completion branch `:pswitch_4` enumerates discovered service/characteristic metadata.
- `device-info-reference-index.txt`: 22 matched Smali files / 260 matching lines. The complete DEX scan has no `hasDeviceInfo` or Device Information semantic identifier and no full standard Device Information UUID. The initial short-substring matcher false-positive was an AES table match; the corrected matcher uses Android GATT API names, semantic identifiers and full canonical UUIDs.

## Exact mode-to-callback dataflow

The key distinction is between the stored three-valued setting and the boolean consumed by the discovery scan callback.

### Interactive discovery and SensorSettings paths

There are two recovered UI consumers of `getGattMode`:

- Bluetooth discovery/list screen reads it at **1450142**, captures the value, and in its rescan handlers computes `mode !== 'Off'` before calling `startScan` (for example **1451496–1511**).
- SensorSettings reads it at **1530113** and computes the same `mode !== 'Off'` boolean before its scan call at **1530692–1703**.

Therefore both `Scan` and `Always` pass `true`; `Off` passes `false`. In these recovered local call paths, the two non-Off labels are treated identically.

### Raw-Hermes proof that the boolean gates Device Info

The public `startScan` helper is raw function **#32813** (seven parameters). Its final parameter is carried into the helper's environment, then written into the Bluetooth manager's parent/module environment cell **17**. The critical raw-HBC relationships are:

- #32813 obtains the parent environment at instruction offset **0x29** (`GetParentEnvironment`, depth 1).
- It retains that environment pointer in its environment slot **8** at **0x24d**.
- Its generator environment slot **6** carries the final scan argument. During the resumed body, the code loads that value and executes `StoreToEnvironment` to **slot 17** of the retained parent environment (pseudo-source **1360929–1360938**).
- The sibling `handleDiscoverPeripheral` callback is raw function **#15062**. It obtains its parent environment at offset **0x00**, reads **slot 17** at offset **0xc4**, and immediately branches around the Device Info path when that value is false at **0xc8**.
- When the flag is true, the callback checks the peripheral's connectability and per-device state, then invokes the retained Device Information helper for that peripheral.
- `stopScan` raw function **#15060** clears slot 17 along with its scan-state cells before calling native `stopScan`.

This ties the boolean passed by the UI to the actual callback gate using shared Hermes environment identity; it does not rely on decompiler variable names alone.

### Normal Logger recording path

The Logger-start coordinator also reads `getGattMode` at **1441379**, but raw HBC shows that result is left in a temporary register and overwritten by the next getter call; there is no corresponding environment store or recovered downstream use.

More importantly, the normal recording-start scan call explicitly supplies `false` as the final `startScan` argument (**1443275–1443279**). Thus the regular Logger recording scan does not enable this Device Information callback path, including when the stored selection is `Always`.

### Static behavior matrix

| Entry path | `Off` | `Scan` | `Always` |
|---|---:|---:|---:|
| Bluetooth discovery/list rescan | Device Info flag false | true | true |
| SensorSettings scan | false | true | true |
| Normal Logger recording scan | false (explicit argument) | false | false |

**Interpretation:** static evidence proves the Off-versus-non-Off gate for the two interactive scan entry points. It does **not** show a distinct Scan-versus-Always operation in those callers. The `Always` label has no recovered effect on the normal recording scan; the Logger coordinator's getter read appears vestigial. Do not invent a separate Always policy. Record this as an original-app ambiguity/possible inert option pending runtime observation.

## Metadata recording consumer

The recording scan-result callback at **1442031–1442230** consumes `hasDeviceInfo`:

- It tracks per-device metadata state.
- It emits a `BluetoothMetadata` record with `id`, `name`, `localName`, `isConnectable`, `serviceUUIDs`, `manufacturer` and `model`.
- Manufacturer/model strings are sanitized before recording.
- Metadata-only properties, including `hasDeviceInfo`, are removed from the raw peripheral record before the raw Bluetooth stream is written.

This consumer is distinct from the discovery UI callbacks and is the persistence side of the Bluetooth recording pipeline.

## Runtime validation still required

Static analysis is closed for the source contract. Device/runtime work remains:

- Verify actual connection/discovery/read timing for Off versus non-Off on real peripherals.
- Test devices that reject or delay service discovery, lack service 180a, omit individual characteristics, disconnect during reads, or expose unreadable characteristics.
- Verify repeated scans do not create concurrent reads for the same peripheral and that scan stop/cancel/error paths release connections.
- Observe whether `Scan` and `Always` differ on-device despite their identical recovered non-Off boolean in the local UI scan callers.
- Verify whether the Settings warning about interrupting BLE data corresponds to actual peripheral/decoder interruptions.

Actions evidence:
- [Run #181](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52517253645): corrected DEX GATT API candidate extraction and retention.
- [Run #186](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52520013754): refreshed GATT native Smali snapshot.
- [Run #91](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52520772004): generated the expanded source report with raw Hermes function bodies.

A green Actions run only verifies the extraction/report generation, not physical BLE behavior.

## Rebuild policy

Implement the proven local Device Information capability only if it is required by the agreed local parity target. Keep discovery-time metadata collection separate from decoder connections and from normal recording scan setup. Treat actual Android Bluetooth permission/API capability and peripheral failures as runtime constraints. Do not reproduce product-tier or arbitrary device-count restrictions.
