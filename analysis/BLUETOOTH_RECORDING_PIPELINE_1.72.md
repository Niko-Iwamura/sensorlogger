# Bluetooth recording pipeline: 1.72 static source findings

Date: 2026-12-15  
Reference: original Sensor Logger 1.72 Hermes pseudo-source, `analysis/1.72-pseudo.js`.

## 1. Recording setup

**Custom decoder source and lifecycle:** the active decoder registry includes both the 12 bundled decoders and user-installed dynamic decoders. The local Custom Bluetooth Decoders UI downloads a Sensor-BLE-compatible JavaScript file, validates it, saves it below `FileSystem.documentDirectory/decoders/`, persists its metadata in `state.customDecoders`, and loads the local file at startup. The full parser, source-pattern restrictions, add/refresh/delete handlers, bundle rules and registry application are documented in [CUSTOM_BLUETOOTH_DECODER_LOADING_1.72.md](CUSTOM_BLUETOOTH_DECODER_LOADING_1.72.md). This is a local BLE extension system and is not the remote Skills/MCP marketplace.


The recording setup constructs a Bluetooth sensor inventory from the normal sensor data plus `getBluetoothSensors(...)`. Bluetooth entries are flattened from their `data` arrays and filtered through the normal sensor-enabled setting accessor.

For entries whose title starts with `bluetooth`, the recording setup derives:

- a raw stream name from the title after removing colons;
- a decoder name from the entry's `auxiliaryData.decoderName`.

It also adds a `BluetoothMetadata` source with `sampleFrequencyMs: 0`. This is a separate metadata event stream, not the raw per-device advertisement stream.

## 2. Per-device decoder connection

For each discovered Bluetooth peripheral ID:

1. The recorder obtains the peripheral object from the Bluetooth manager.
2. It calls `findDecoderForPeripheral(peripheral, decoderRegistry)`.
3. If a decoder is found and has a `start` handler, it connects the peripheral through `connectPeripheral`.
4. The connection callback receives decoded notification data and records it as a separate `bluetooth-data-<decoderName>-<id>` stream.

The device ID used in generated stream names has colons removed and is lowercased.

The decoder connection path is conditional: a peripheral without a matching decoder, or whose decoder has no `start` handler, does not get the decoded-notification stream from this path.

## 3. Decoded notification event format

The callback calls the recording event sink with an object containing:

```json
{
  "name": "bluetooth-data-<decoderName>-<lowercase-id-without-colons>",
  "time": "<nanoseconds>",
  "values": "<decoder result>"
}
```

Timestamp alignment is per peripheral ID:

- On the first callback for a peripheral, the recorder calculates an offset as `Date.now() - notification.timestamp`.
- If the notification has no timestamp, it uses `Date.now()` as the fallback source time, producing an initial zero offset.
- The event time is `(notification.timestamp + storedOffset) * 1,000,000`, or `(Date.now() + storedOffset) * 1,000,000` when the notification timestamp is absent.
- The offset is retained in a per-device map for later notifications.

This is a one-time per-device wall-clock alignment, not a fresh offset calculation for every packet. A fixture should verify the peripheral library's timestamp unit and monotonicity, and test the case where the first callback lacks a timestamp but later callbacks provide one.

### Variable-format decoder handling

When the decoder's `variableFormat` flag is true, the callback wraps the decoded result as:

```json
{"_decoded":"<JSON string>"}
```

Before storing the JSON string, it replaces commas with pipes. When `variableFormat` is false, it passes the decoder result object directly.

This is an intentional compatibility transformation in the original app. It is not equivalent to a structured nested JSON column in CSV.

## 4. Advertisement decoding

The scan-result callback also supports advertisement decoders:

- It looks up a decoder for the peripheral.
- If the decoder defines `advertisementDecode`, it calls that function with the decoder and peripheral.
- A non-null decoded result is recorded under the same `bluetooth-data-<decoderName>-<id>` naming convention.
- Advertisement decoded events use `Date.now() * 1,000,000` for their event time, rather than the notification timestamp alignment path.
- The same `variableFormat` transformation is applied.

Therefore advertisement-decoded data and GATT-notification-decoded data can share a stream naming convention but have different timestamp provenance.

## 5. Raw peripheral records and BluetoothMetadata

The scan callback creates a separate `BluetoothMetadata` event with:

- `id`
- `name`
- `localName`
- `isConnectable`
- `serviceUUIDs`
- `manufacturer`
- `model`

The metadata event timestamp is `Date.now() * 1,000,000`.

Manufacturer and model strings are filtered through an allowlist-like character expression before being stored. The scan callback tracks per-device metadata state using a map and the peripheral's `hasDeviceInfo` flag, avoiding repeated metadata writes once the device information state has been observed.

For the raw stream, the callback removes metadata-only fields from the peripheral object before recording it. The raw event name is `bluetooth-<lowercase-id-without-colons>`; its event time is the scan callback's time in nanoseconds.

This yields three logically distinct data products:

1. `BluetoothMetadata`: descriptive peripheral information.
2. `bluetooth-<id>`: raw peripheral/advertisement record after metadata fields are removed.
3. `bluetooth-data-<decoder>-<id>`: decoded advertisement or notification data, when a decoder is available.

## 6. Shutdown

The recording setup queues both `stopScan` and `disconnectAll` in the recording cleanup callback list. This establishes that scan shutdown and GATT disconnection are both part of recording teardown, rather than being left to the screen component's lifecycle.

The static trace does not establish how the native manager behaves if `stopScan` or `disconnectAll` rejects, nor whether every OS-level connection has terminated before file finalization. Those require runtime tests.

## 7. Rebuild implications

- Keep metadata, raw peripheral data and decoded data as separate named streams.
- Preserve the original stream-name normalization (colon removal and lowercase) only if existing data compatibility requires it. A safer rebuild should also guard against collisions after normalization.
- Keep the notification timestamp alignment per peripheral and explicitly define timestamp units.
- Do not use the same timestamp policy for advertisement decoding and GATT notifications without a deliberate compatibility decision.
- Treat `variableFormat` as a schema decision. Preserve `_decoded` serialization for strict compatibility; otherwise store typed decoded fields and record the legacy transformation in export compatibility code.
- Ensure scan and GATT cleanup are awaited or otherwise completed before the recording is marked finalized.
- Add tests for repeated advertisements, paired vs unpaired devices, missing names, manufacturer/model strings, multiple peripherals mapping to the same decoder, disconnect during notification, decoder exceptions, missing timestamps, timestamp rollover and duplicate IDs after normalization.

## 8. Source anchors

- Sensor inventory and BluetoothMetadata setup: 1.72 pseudo-source around 1441871–1442010.
- Notification callback and per-device timestamp alignment: around 1441877–1441996.
- Scan callback, metadata event and advertisement decoder: around 1442031–1442252.
- Cleanup queue for `stopScan` and `disconnectAll`: around 1442258 onward.
