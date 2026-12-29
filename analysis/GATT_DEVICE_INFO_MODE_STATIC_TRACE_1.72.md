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

The callback's use of `hasDeviceInfo` is downstream evidence that some peripheral producer can populate it. The 1.72 base APK's native BLE stack has now been retained and inspected from [the GATT Smali evidence tree](original-apk-1.72/native-smali/gatt/), produced by [Actions run #181](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52517253645). The extraction matched the Android BLE manager and peripheral/callback classes, including `it.innove.BleManager` and `it.innove.h` (the per-peripheral GATT object), plus runnable callback helpers.

Native evidence establishes a **generic UUID-driven GATT API**, not the Device Information policy:
- `BleManager.retrieveServices(deviceId, ..., callback)` resolves the connected peripheral and queues service retrieval. The `onServicesDiscovered` callback posts a handler task that enumerates every discovered service and characteristic and returns UUIDs, property flags, permissions and descriptors in generic maps.
- `BleManager.read(deviceId, serviceUUID, characteristicUUID, callback)` routes to the peripheral's UUID-based read helper. That helper searches the requested service for a readable characteristic with the requested UUID (including readable/encrypted-readable properties), then starts the native characteristic read and reports missing-characteristic or read errors through the callback.
- The native callback receives characteristic bytes and status, then posts a queued completion handler; it does not decode manufacturer/model names itself.
- Disconnect/close handling is provided by the generic peripheral class. None of the retained native BLE classes contains `hasDeviceInfo`, the Device Information Service UUID, its standard characteristic UUIDs, or a Device-Info-specific manufacturer/model parser.

The tightened complete-DEX index contains Android GATT API references but **zero semantic Device Information identifiers and zero full standard Device Information UUIDs**. This is not proof the feature is absent: the UUIDs and orchestration can be supplied dynamically by the Hermes caller. The Smali evidence identifies the likely bridge boundary, not the application-level producer or mode policy.

Exact Smali anchors in the retained files:
- `analysis/original-apk-1.72/native-smali/gatt/smali_classes2/it/innove/BleManager.smali`: `retrieveServices` at 9045, `read` at 6260, `connect` at 3579, `disconnect` at 4051.
- `.../it/innove/h.smali`: UUID-driven peripheral read helper `l(UUID, UUID, Boolean, Callback)` at 2804; `onCharacteristicRead` overloads at 5618 and 5642; `onConnectionStateChange` at 6173; `onServicesDiscovered` at 7015.
- `analysis/original-apk-1.72/native-smali/gatt/smali/sj.smali`: queued service-discovery completion branch begins at `:pswitch_4`; it enumerates all services/characteristics and their UUIDs/property/permission metadata. This class is shared with unrelated Runnable tasks, so classify by its branch and callsite, not its class name.
- `device-info-reference-index.txt` contains 22 matched Smali files / 284 matching lines; all the semantic-name/full-UUID searches have no hit. Its matches are generic Android GATT API references.


## What is not proven

- Which code initiates the Device Information Service connection/read.
- Whether `Off`, `Scan` and `Always` select different connection timing or frequency.
- Whether the setting affects discovery scans, recording scans, or both.
- Whether GATT metadata reads are performed by the custom BLE native manager, a wrapper/helper, or another dependency.
- Disconnect/error handling specific to the metadata lookup.

Do not conflate this with decoder GATT connections. The recording pipeline independently connects peripherals whose selected decoder exposes a `start` method and registers `disconnectAll` for recording teardown. That is a separate, already-documented path.

## Native Smali candidate extraction

The complete 1.72 base APK is decoded by [the native acquisition workflow](../.github/workflows/extract-native-acquisition.yml). The workflow now writes a separate `output/native-gatt-smali/1.72` tree, uploads it as part of the Actions artifact and replaces the committed snapshot at `analysis/original-apk-1.72/native-smali/gatt/`. This is deliberately separate from the already-closed discovery scan-duration implementation.

The first retained run exposed a matcher defect rather than an implementation:
- Actions run #180 uploaded and committed the GATT output successfully.
- The only matched class was obfuscated `Ll;`, whose 256-byte AES substitution table includes the unrelated integer literal `-0x18a2a246`.
- The search expression matched the substring `18a` inside that integer because it searched short UUID fragments without UUID boundaries.
- The class is an AES lookup-table implementation, not a Bluetooth/GATT class. Its appearance is a confirmed false positive.

The matcher has therefore been tightened to search for:
- `hasDeviceInfo` and Device Information Service/characteristic names;
- Android API/type references such as `BluetoothGatt`, `BluetoothDevice`, `connectGatt`, `discoverServices`, `readCharacteristic` and characteristic callbacks;
- full canonical 128-bit Device Information Service/characteristic UUID strings, rather than unbounded short hexadecimal fragments.

The follow-up run must be inspected to establish whether DEX contains the producer or only generic GATT plumbing. A string/API match is a candidate locator, not proof that Off / Scan / Always selects a particular operation. If the tightened DEX search does not locate the producer, the next boundary is the Hermes JS/native bridge and any relevant native-library code; absence of a match in this specific Smali search alone does not establish that the feature is absent.

## Rebuild policy

Implement only the actual local capability once its contract is established. Do not add a setting that has no proven effect, and do not introduce product restrictions. The original warning about interrupting BLE data is relevant to the eventual connection scheduling and test plan, not proof of a specific mode algorithm.
