# Original APK analysis status

**Status date:** 2026-12-16  
**Working branch:** `inspect-original-apks`  
**Last reviewed branch HEAD:** `8d09ee045bd52dbcd5a5704cb0201ed098a4861e`  
**Reference applications:** Sensor Logger Android 1.71 and 1.72  
**Purpose:** Track the completeness of reverse engineering for the local-only native Kotlin rebuild.

## Executive status

The analysis has moved beyond UI reconnaissance. It now contains source-derived contracts for much of the local recording workflow, including the low-level Android acquisition helper, sensor mapping and payloads, timestamp conversion, registration and teardown, background service lifecycle, battery telemetry, native Activity Recognition and Expo Brightness adapters, Network/NetInfo and interface inventory, microphone/camera media paths, live CSV stream semantics, metadata replacement, checkpoint/segment lifecycle, catalogue operations, naming, annotations, Bluetooth, Wi-Fi capture, and several export paths.

It is **not yet a complete parity specification**. The core acquisition helper and remaining static details (delayed queue Runnable, fused-location request builder and fallback sensor selection) are recovered. NetInfo transport classification, Activity and Brightness adapters, microphone file disposition and Camera quality/resolution/lens defaults are also statically documented. Runtime/device validation remains open, especially camera local-write/Skip Writing inference, partial writer failures, media finalization and crash/power-loss behaviour.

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
| Sensor settings and per-source rates | Documented (static) | Source/type mapping, sampling-period conversion, max report latency, native frequency re-registration and callback payloads are documented. UI/device edge cases still need fixtures. |
| Android sensor acquisition | Documented (static) | `Llz7.i/e/k/l`, shared state maps, `kz7` SensorEventListener, `jz7`/`iz7` location callbacks, `ba.run` queue flush, `kx4` fused LocationRequest builder, `b41.Y` sensor fallback, handler thread, event queue and stop cleanup are traced in [the native acquisition report](NATIVE_SENSOR_ACQUISITION_LLZ7_1.71_1.72.md). Runtime delivery and platform-specific edge cases remain open. |
| Native event bridge / JS gate | Documented | Per-source 95% timestamp gate, strict comparison, frequency update path and Compass-to-magnetometer remapping are documented. |
| Location / battery / light / other native adapters | Partial | Location, battery and TYPE_LIGHT/lux paths are documented. ExpoBrightness effective-window/system fallback and native MotionActivityTracker Google Play services pipeline are traced in focused reports. Android Headphone permission is hardcoded false; other device-state adapters and runtime fixtures remain open. |
| Recording lifecycle | Partial | Bridge start/stop, `BackgroundService` notification/foreground promotion, wake-lock path, host pause/resume, audio MediaRecorder lifecycle and camera recording delegation are traced. Checkpoint/stop Promise.all failure can leave partial writer rotation and skip downstream audio cleanup; media finalization and platform behaviour still need fixtures. |
| CSV writer / buffering | Partial | Live streams open UTF-8 FileOutputStream with append=false; writes use OutputStream.write; stream IDs are removed before close. Per-source JS buffers, immediate first flush, strict one-second threshold, 50 MiB permanent per-source drop cap, Promise.all failure propagation and drained-buffer loss on rejected writes are documented. Sidecar `createFile` ordinary string branch rejects existing paths with EEXIST and writes without explicit OutputStream.close/flush/sync; its URI-copy branch has different overwrite semantics. Partial native writes and crash/power-loss durability remain runtime questions. |
| Metadata.csv | Documented (static) | Schema version 3 and fields are recovered; writeMetadata/rewriteMetadata use writeFile with default append=false, so the file is replaced. Byte-level output and time formatting still need fixtures. |
| Checkpoint and segment rotation | Partial | Writer close/reopen, split ordering, segment naming and catalogue updates are traced. Crash consistency and concurrent failure cases remain open. |
| Interrupted-recording recovery | Documented, limited | Orphan-directory discovery, catalogue reconstruction and the best-effort audioPaths-to-destination move are traced. It is not CSV row repair, a media integrity audit or general camera-media recovery. |
| Recordings catalogue | Partial | Path identity, rename, tags, sorting, filtering and bulk-selection quirks are documented. Delete confirmation/backup warning, selected recording.path mapping, recursive nested-media removal and derived export-variant cleanup (.json/.zip/.csv/.xlsx/.kml/.sqlite; plus .parquet.zip in 1.72) are traced. Original deletion is fire-and-forget and can report success after File.delete failures; rebuild should await and propagate failures. |
| Naming / Smart Name / cache | Documented with validation | Token generation, presets, sanitization, priority, cache cap and matching are traced. Device/geocoder output requires fixtures. |
| Filters and Sensor Zoo | Partial | Tag AND semantics, event transform order, location cloaking and Sensor Zoo processor mapping are documented. Full UI control inventory and all processor contracts need review. |
| Annotation / Orientation Set Zero | Documented with validation | Event schema, press duration, comma normalization, empty bookmark and one-shot Orientation baseline are traced. CSV compatibility and quaternion fixtures remain needed. |
| Bluetooth | Partial | Metadata, raw/decoded streams, timestamp alignment and teardown are documented. Physical-device permissions, GATT and decoder behaviour require validation. |
| Microphone/audio media | Documented (static) | MediaRecorder lifecycle, cache temp path, 100 ms metering, segment destination and interrupted-audio recovery move are traced. stopAudio moves when quality is not disable; disable still records LOW_QUALITY temporarily and unlinks it; discardAudio is hardcoded false. Media validity and background behaviour need fixtures. |
| Activity source | Documented (static) | Native MotionActivityTracker uses Google Play services requestActivityUpdates at 3000 ms, API 29+ ACTIVITY_RECOGNITION, a dynamic receiver and onMotionStateChange payload with activity type/confidence buckets. It selects the first probable activity and always emits ENTER. The separate MotionEventStore receiver has no intent-filter and is not proven active. Runtime validation remains open. |
| Camera media | Partial | Camera settings and CameraView configuration are traced, including exact JPEG quality (20/40/80/90), preferred resolutions (640×480/1280×720/1920×1080/max), default lens order and MP4 timestamp/move flow. Local photo temp-file unlink is strongly consistent with Skip Writing, but closure provenance, interruption and media validity need fixtures. |
| Network capture | Partial | NetInfo provider transport/reachability, Wi-Fi details (strength 0–99, frequency MHz, SSID/BSSID, IP/netmask), cellular generation/carrier and Ethernet IPv4 details are traced; transport string mapping, 250 ms main-Looper refresh on availability/link-property changes, state-change callbacks and separate interface inventory are documented. Runtime transport/permission edge cases remain open. |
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
- [Native sensor acquisition helper, callbacks and BackgroundService](NATIVE_SENSOR_ACQUISITION_LLZ7_1.71_1.72.md)
- [Local battery, network, microphone and camera adapters](NATIVE_CAPTURE_ADAPTERS_AND_MEDIA_1.71_1.72.md)
- [Android Activity Recognition native pipeline](ACTIVITY_RECOGNITION_NATIVE_PIPELINE_1.71_1.72.md)
- [Expo Brightness native adapter](EXPO_BRIGHTNESS_NATIVE_ADAPTER_1.71_1.72.md)
- [Recording stream, metadata and persistence semantics](RECORDING_FILE_WRITER_PERSISTENCE_1.71_1.72.md)
- [Consolidated implementation contracts](IMPLEMENTATION_CONTRACTS_1.71_1.72.md)
- [Earlier recording, annotation and Bluetooth analysis](CONTINUED_RECORDING_ANNOTATION_BLE_ANALYSIS.md)
- [Earlier export implementation analysis](CONTINUED_EXPORT_IMPLEMENTATION_ANALYSIS.md)
- [Earlier catalogue and network analysis](CONTINUED_CATALOGUE_NETWORK_ANALYSIS.md)

The repository-root [ORIGINAL_APK_FINDINGS.md](../ORIGINAL_APK_FINDINGS.md) remains the broad 1.71 baseline. It should be kept aligned with new findings, not treated as the only current specification.

## Current next investigation targets

The core P0 native sensor acquisition path is now documented for both 1.71 and 1.72. See [NATIVE_SENSOR_ACQUISITION_LLZ7_1.71_1.72.md](NATIVE_SENSOR_ACQUISITION_LLZ7_1.71_1.72.md).

Remaining acquisition-specific gaps:
- Recover the delayed event-flush Runnable body (`ba`).
- Resolve fused LocationRequest builder semantics (`kx4`).
- Resolve fallback sensor-selection helper semantics (`b41.Y`).
- Validate timestamp alignment, batching, duplicate sensor selection, permission edge cases, and repeated start/stop on real Android devices.

Continue with runtime confirmation of the Camera Skip Writing/local-move inference and any uncovered device-state adapters; close writer partial-write/recovery cases; then finish export completeness, Records/filter/naming/UI parity and the original-app runtime fixture suite.

## Rules for updating this status

1. Every status change must point to a report, source anchor, reproducible artifact or runtime fixture.
2. Keep static-analysis findings separate from runtime observations.
3. Mark a behaviour **Documented** only when the relevant call path and failure paths are sufficiently traced.
4. Mark runtime validation complete only when the fixture, device/OS version, expected result and observed result are recorded.
5. Keep original-app quirks separate from intentional rebuild corrections.
6. Keep local-only scope exclusions explicit; do not let remote/cloud work expand the parity target.
