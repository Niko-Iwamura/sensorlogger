# Bluetooth GATT Device Info mode — static investigation (Sensor Logger 1.72)

**Status:** partial. The UI/store and recording-start read are confirmed; the mode-to-GATT-operation edge is not recovered. Do not infer the three mode behaviors from labels alone.

## Confirmed Settings behavior

- Settings exposes three values: `Off`, `Scan`, `Always`.
- The subtitle describes the feature as briefly connecting to nearby devices to read manufacturer and model, says it is not required for decoding, and warns that it may interrupt data from some devices.
- The row callback maps the selected option to the literal stored values and calls `setGattMode`.
- The setting is part of the configuration export allowlist, so it is serialized with local settings.
- Clean-install default is `Off` (see the existing settings/store trace).

Source anchors: Settings option builders **1173927–3968**; row and setter **1184072–4125**; recording start read **1441374–1386**.

## Recording-start read

The Logger start coordinator invokes `getGattMode` alongside `getDecodingEnabled` and stores the result in a local environment slot (pseudo-source **1441374–1382**).

However, the whole-bundle source census finds only two JavaScript getter call sites:
- Settings component read: **1181752**.
- Logger start coordinator read: **1441379**.

The raw HBC caller for the Logger start action shows the `getGattMode` call result returned in a temporary register and then overwritten by the next getter call; there is no corresponding `StoreToEnvironment` instruction at that call site. The reconstructed pseudo-source names an environment assignment, but the raw HBC is the stronger evidence for whether the value is retained. No proven use of that result in the subsequent BLE inventory or scan call has been recovered.

This is a strong indication of an unused/vestigial read in that caller, not proof that all GATT Device Info behavior is absent.

## Bluetooth metadata path

The scan-result callback consumes the peripheral property `hasDeviceInfo`:
- It tracks a per-device state in a map.
- A device whose `hasDeviceInfo` flag is true advances to the completed state.
- It emits a `BluetoothMetadata` record with `id`, `name`, `localName`, `isConnectable`, `serviceUUIDs`, `manufacturer` and `model`.
- Manufacturer/model strings are sanitized before recording.
- Metadata-only properties, including `hasDeviceInfo`, are removed from the raw peripheral record before the raw Bluetooth stream is written.

Source anchors: scan callback **1442031–1442230**; metadata event construction **1442069–2107**; raw record cleanup **1442217–2230**. Existing [Bluetooth recording pipeline](BLUETOOTH_RECORDING_PIPELINE_1.72.md) describes the stream outputs.

The callback's use of `hasDeviceInfo` is downstream evidence that some peripheral producer can populate it. The checked-in `BleManager.smali` exposes generic `connect`, `retrieveServices`, `read`, `disconnect` and scan methods, but the retained class does not itself contain a `hasDeviceInfo` literal or a named Device Information Service routine. Therefore it does not yet identify the producer or prove the Off/Scan/Always policy.

## What is not proven

- Which code initiates the Device Information Service connection/read.
- Whether `Off`, `Scan` and `Always` select different connection timing or frequency.
- Whether the setting affects discovery scans, recording scans, or both.
- Whether GATT metadata reads are performed by the custom BLE native manager, a wrapper/helper, or another dependency.
- Disconnect/error handling specific to the metadata lookup.

Do not conflate this with decoder GATT connections. The recording pipeline independently connects peripherals whose selected decoder exposes a `start` method and registers `disconnectAll` for recording teardown. That is a separate, already-documented path.

## Next static extraction

The existing acquisition workflow decodes the complete 1.72 base APK with apktool but retains only a selected set of native classes. Extend the extraction to produce a targeted index of all Smali references to:
- `hasDeviceInfo`
- `Device Information`, `deviceInformation`, `manufacturer`, `model`
- standard Device Information Service / characteristic UUID literals
- generic GATT `connect`, `retrieveServices`, `read` and `disconnect` callsites around the matching classes.

Retain matching class files and inspect the call graph from the peripheral scan result producer. If the strings are not present in DEX, check native libraries and the JS/native bridge boundary before concluding the behavior is externally supplied.

## Rebuild policy

Implement only the actual local capability once its contract is established. Do not add a setting that has no proven effect, and do not introduce product restrictions. The original warning about interrupting BLE data is relevant to the eventual connection scheduling and test plan, not proof of a specific mode algorithm.
