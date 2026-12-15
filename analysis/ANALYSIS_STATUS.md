# Original APK analysis status

**Status date:** 2026-12-15  
**Working branch:** `inspect-original-apks`  
**Last reviewed branch HEAD:** `bee2a663dcc3119ddb800d1627392e9d32f35085`  
**Reference applications:** Sensor Logger Android 1.71 and 1.72  
**Purpose:** Track the completeness of reverse engineering for the local-only native Kotlin rebuild.

## Executive status

The analysis has moved beyond UI reconnaissance. It now contains source-derived contracts for much of the local recording workflow: sensor configuration state, event ingestion, recording files and metadata, checkpoint/segment lifecycle, catalogue operations, naming, annotations, Bluetooth, Network/Wi-Fi capture, and several export paths.

It is **not yet a complete parity specification**. In particular, the low-level Android sensor acquisition helper behind the 1.72 React Native bridge has not been recovered, some local capture adapters remain incompletely traced, and multiple file/export behaviours need controlled runtime fixtures.

Do not treat this document as a claim that the rebuild is implemented or runtime-validated.

## Scope boundary

### In scope

- Native Android sensor acquisition and per-source sampling settings.
- Recording start/stop, foreground operation, wake locks and lifecycle.
- Sensor and network capture, including Wi-Fi and Bluetooth.
- Recording files, metadata, buffering, checkpointing, segmentation and recovery.
- Recordings catalogue, naming, tags, filters, sorting and bulk actions.
- Sensor Zoo, transformations, annotations and local processing.
- Local exports, export options, file naming and output compatibility.
- UI layout and interaction parity, implemented with native Android UI.
- Compatibility decisions for legacy formats and identified original-app defects.

### Explicitly out of scope

- MQTT.
- Cloud synchronization, accounts and remote storage.
- Cross-device synchronization/sharing.
- Cloud studies/stories or remote publishing.
- HTTP streaming and other remote-service features.

A local Android file picker or local destination provider remains in scope where required for export.

## Evidence-state definitions

- **Documented:** Static APK/DEX/Smali/Hermes evidence has been traced and recorded. This does not imply runtime validation.
- **Partial:** A meaningful portion is documented, but important implementation details or edge cases remain open.
- **Unresolved:** The current evidence is insufficient to specify behaviour confidently.
- **Runtime validation:** Static analysis has produced a testable contract, but output/device behaviour still needs controlled fixtures.
- **Out of scope:** Deliberately excluded from the local rebuild target.

## Current coverage

| Area | State | Current evidence / remaining gap |
|---|---|---|
| APK/Hermes evidence inventory | Documented | 1.71/1.72 archives, Hermes bundle workflow, Smali traces and reproducible source windows are indexed. Pseudo-source is imperfect and must not be treated as original JS. |
| Sensor settings and per-source rates | Partial | Enablement, speed state, defaults and UI rate ranges are documented. Exact native sensor type mapping and registration semantics remain open. |
| Android sensor acquisition | Partial | Native module obtains SensorManager and delegates to obfuscated `Llz7`. Exact helper methods, SensorEvent mapping, timestamp clock domain, threading and unregister behaviour remain open. |
| Native event bridge / JS gate | Documented | Per-source 95% timestamp gate, strict comparison, frequency update path and Compass-to-magnetometer remapping are documented. |
| Location / battery / light / other native adapters | Partial | Source contracts and some JS ingestion paths are known; adapter-by-adapter native implementation and failure semantics need tracing. |
| Recording lifecycle | Partial | Start/stop bridge, background service, wake-lock path and writer shutdown are documented. Native acquisition teardown and lifecycle races remain open. |
| CSV writer / buffering | Partial | Per-source buffers, 50 MiB pending-buffer cap, flush threshold, UTF-8 output and writer map behaviour are documented. Durability, append/truncate and partial-write semantics remain open. |
| Metadata.csv | Documented with validation | Header and fields are recovered. Exact time-column representation and byte-level output should be fixture-checked. |
| Checkpoint and segment rotation | Partial | Writer close/reopen, split ordering, segment naming and catalogue updates are traced. Crash consistency and concurrent failure cases remain open. |
| Interrupted-recording recovery | Documented, limited | Orphan-directory discovery and catalogue reconstruction are traced. It is not CSV repair or sample recovery. |
| Recordings catalogue | Partial | Path identity, rename, tags, sorting, filtering and bulk-selection quirks are documented across reports. Full delete/media lifecycle and persistence edge cases need a parity pass. |
| Naming / Smart Name / cache | Documented with validation | Token generation, presets, sanitization, priority, cache cap and matching are traced. Device/geocoder output requires fixtures. |
| Filters and Sensor Zoo | Partial | Tag AND semantics, event transform order, location cloaking and Sensor Zoo processor mapping are documented. Full UI control inventory and all processor contracts need review. |
| Annotation / Orientation Set Zero | Documented with validation | Event schema, press duration, comma normalization, empty bookmark and one-shot Orientation baseline are traced. CSV compatibility and quaternion fixtures remain needed. |
| Bluetooth | Partial | Metadata, raw/decoded streams, timestamp alignment and teardown are documented. Physical-device permissions, GATT and decoder behaviour require validation. |
| Network capture | Partial | Local Network source and Wi-Fi scan path are traced. Cellular/network adapter field completeness and Android-version behaviour need further verification. |
| Wi-Fi capture | Documented with validation | Permission/location checks, scan receiver, rate-limit failure mismatch and 1.71/1.72 comparison are documented. Real-device scan outcomes and timing require validation. |
| Export routing and formats | Partial | JSON/SQLite/XLSX/Combined CSV/KML/ZIP and Parquet investigations exist. Some format options, media handling, naming and boundary cases still need systematic coverage. |
| Parquet conversion | Documented with validation | Native type inference, compact/full settings, compression and failure bridge are traced. Independent-reader and malformed-input fixtures remain required. |
| UI layout / interaction parity | Partial | Separate UI layout research exists, but this analysis index does not yet establish a complete screen-by-screen interaction matrix against the original. |
| 1.71 vs 1.72 differences | Partial | Several key bridge/helper/export paths have been compared. A complete class/resource/bundle delta inventory is still needed. |
| Runtime/device validation | Unresolved | Static evidence must be converted into a repeatable fixture suite on Android devices/emulators and compared against original outputs. |

## Existing focused reports

- [Network, Wi-Fi and Parquet parity](NETWORK_WIFI_PARQUET_PARITY_1.71_1.72.md)
- [Filename generation and interrupted recovery](FILENAME_AND_INTERRUPTED_RECOVERY_1.71_1.72.md)
- [Bluetooth recording pipeline](BLUETOOTH_RECORDING_PIPELINE_1.72.md)
- [Checkpoint, segment and stop lifecycle](CHECKPOINT_SEGMENT_STOP_LIFECYCLE_1.72.md)
- [Event ingestion and Sensor Zoo](EVENT_INGESTION_TRANSFORM_SENSOR_ZOO_1.72.md)
- [Native sensor acquisition bridge and JS event gate](NATIVE_SENSOR_ACQUISITION_BRIDGE_AND_EVENT_GATE_1.72.md)
- [Consolidated implementation contracts](IMPLEMENTATION_CONTRACTS_1.71_1.72.md)
- [Earlier recording, annotation and Bluetooth analysis](CONTINUED_RECORDING_ANNOTATION_BLE_ANALYSIS.md)
- [Earlier export implementation analysis](CONTINUED_EXPORT_IMPLEMENTATION_ANALYSIS.md)
- [Earlier catalogue and network analysis](CONTINUED_CATALOGUE_NETWORK_ANALYSIS.md)

The repository-root [ORIGINAL_APK_FINDINGS.md](../ORIGINAL_APK_FINDINGS.md) remains the broad 1.71 baseline. It should be kept aligned with new findings, not treated as the only current specification.

## Current next investigation target

The immediate next target is the obfuscated 1.72 native helper class `Llz7`, especially methods called by the React Native module:

- `Llz7.i(ReadableArray)`: sensor configuration.
- `Llz7.e(List)`: frequency adjustment.
- `Llz7.k()`: native start/helper path.
- `Llz7.l()`: native stop/helper path.

Recover the full method bodies and their callees from DEX/Smali. Do not infer semantics from obfuscated method names. Trace the Android SensorManager calls and compare the equivalent 1.71 classes before writing a definitive acquisition contract.

## Rules for updating this status

1. Every status change must point to a report, source anchor, reproducible artifact or runtime fixture.
2. Keep static-analysis findings separate from runtime observations.
3. Mark a behaviour **Documented** only when the relevant call path and failure paths are sufficiently traced.
4. Mark runtime validation complete only when the fixture, device/OS version, expected result and observed result are recorded.
5. Keep original-app quirks separate from intentional rebuild corrections.
6. Keep local-only scope exclusions explicit; do not let remote/cloud work expand the parity target.
