# Static coverage gap audit — original Sensor Logger 1.72

**Audit date:** 2026-12-31 (refreshed; filename retained for link stability)  
**Audited branch:** `inspect-original-apks`  
**Audited HEAD:** `adea42415080e9c874105ccde5629a4bef20575e`  
**Target:** Android Sensor Logger 1.72 only.

## Executive result

The repository has broad static coverage. The current branch tree contains **564 files under `analysis/`, including 126 Markdown reports** plus source extracts, generated traces, scripts, Smali and build evidence. The main status/TODO/index and the substantive reports for acquisition, recording, persistence, settings, navigation, processing, BLE, media, export, route handling and Android lifecycle were reviewed; large generated HBC/Smali dumps were inspected through targeted source windows rather than read byte-for-byte.

The important result is not “start the APK analysis again.” The focused Settings investigations ST-01 through ST-06 have now all reached **STATIC CLOSED**. There is no identified open control-to-effect static-analysis gap in the current local Android 1.72 scope. The remaining work is original-app runtime validation, one clipboard payload/persistence round-trip, rebuild implementation and evidence maintenance; those must not be relabeled as missing static analysis.

## Delta since the previous audited HEAD

The previous audit was pinned to `9ba01b44b9e670789c82fdb6e7da2491d5c1f17a`. GitHub comparison shows **95 commits** through the reviewed source snapshot `adea42415080e9c874105ccde5629a4bef20575e`. Their substantive analysis changes were reconciled by scope rather than treating every generated/documentation commit as a new reverse-engineering gap:

- The P0-A/P0-B/P0-D reports and reproducible Actions checks refine the **rebuild** writer ownership, partial Location-registration rollback, poller/stop barrier, first-event flush window, checkpoint/segment absence and deterministic failure fixture requirements. They do not create missing original-app static-analysis work.
- The Settings setter-alias census joins visible controls to their real state setters. The seven Combined CSV/Parquet values were found to be draft-state saves, not missing setter paths.
- The 1.72 GeoJSON DocumentPicker path is now closed against actual bundled Smali. The integrated [native acquisition workflow run #204](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52810032812) passed syntax preflight, APK extraction, cross-package helper retention, assertions, artifact upload and generated evidence commits. The retained [native picker trace](DOCUMENT_PICKER_ASSET_SIZE_NATIVE_TRACE_1.72.md) plus [Route Editor report](ROUTE_EDITOR_AND_LINEAR_REFERENCING_1.72.md) establish: positive provider `_size` becomes a boxed `Long`; a present-but-SQL-null value remains null; an absent `_size` column is not guarded before `Cursor.isNull(-1)`; `k72` exposes the nullable `DocumentInfo.getSize()` result as the `size` property; cache-copy preserves the provider value rather than recomputing file length; and the GeoJSON importer compares `asset.size` against its null-initialized point-selection state slot.
- The native extraction run is a reproducible **static evidence check**, not an original-app DocumentsProvider/device fixture. The shared record-to-JavaScript serializer's null-versus-omitted representation is deliberately not claimed as resolved; tracing the generic Expo `Record`/`Field` conversion from nullable `Long` to the JavaScript property is retained as a narrow static follow-up in the TODO.

The focused Settings conclusions ST-01 through ST-06 remain STATIC CLOSED. The DocumentPicker/GeoJSON native source path is an additional static closure. No new control-to-effect gap was identified; one narrowly scoped generic nullable-Long-to-JavaScript serialization boundary remains for source tracing.

### Coverage already substantially closed

| Area | Static state | What is already established |
|---|---|---|
| Android native sensor acquisition | Substantially closed | Sensor type/name map, registration and re-registration, source-specific fields, native and JS throttles, timestamps, queue/thread, location providers and stop lifecycle are traced in the native Smali report. |
| Main Logger start path | Static census closed to a runtime boundary | The normal LoggerScreen route and manager callsites were inspected. No recovered main-Logger direct native `startRecording`/manager-`subscribe` edge closes the actual provider-start handoff. More keyword searches are not a substitute for runtime/provider tracing. |
| Recording writer and checkpointing | Successful paths substantially closed | Ordinary and active-audio/Microphone checkpoint progression, metadata rewrite, file moves, segment-directory advancement and the relevant closure relationships have dedicated reports. |
| Metadata, catalogue and recovery | Substantially closed statically | Metadata writer shape, catalogue insertion/update, names/tags, sorting/filtering, orphan discovery, delete behavior and several crash-window boundaries are documented. Exact output bytes and crash durability remain fixtures. |
| Annotations and tags | Substantially closed | Annotation file/event path and automatic orientation-reset event; TagsScreen single/bulk semantics, vocabulary, tri-state normalization, duplicate handling and removal confirmation are traced. |
| Rule Engine and Sensor Zoo | Substantially closed | Local rule condition/action semantics, recording-time evaluation, Sensor Zoo category/filter inventory, parameters, enablers, requirement checks and event-pipeline order are documented. |
| Location and timekeeping | Substantially closed | Location default/frequency path and native provider routing, cloaking, NTP request/offset logic and timestamp correction are traced. |
| Route Editor / GeoJSON import | Static source path closed / runtime provider behavior open | GeoJSON formats/parser, route setter, Route Editor size-check state-slot collision, and native DocumentPicker `m72` query → nullable `DocumentInfo.size` → `k72` record-property path are documented. Actual DocumentsProvider results, shared JS serializer null-versus-omitted representation and visible import/route outcomes remain runtime fixtures. |
| BLE source/decoder pipeline | STATIC CLOSED / RUNTIME OPEN | Raw, metadata and decoded streams, timestamps, decoder loading, scan argument/timeout, GATT Device Info producer/native bridge/mode gate and teardown are documented. Physical service reads, disconnects and mode timing remain runtime work. |
| Camera and microphone | Substantially closed statically | Camera configuration/prop delivery, photo/video/snapshot flash mapping, media persistence and Microphone recorder creation/checkpoint restart are documented. Physical device/session behavior remains open. |
| Exports | Substantially closed statically | Format matrix, JSON/SQLite/XLSX/KML/Combined CSV/Parquet contracts, filename options, preference handoff, advanced settings entry routes and ZIP temp/final closure are documented. Runtime output and destination behavior remain open. |
| Android lifecycle | STATIC CLOSED / RUNTIME OPEN | Foreground service, wake-lock caller wiring, Record-on-Boot closure/receiver/deep link and Android Live Activity no-op shim are documented. Physical behavior remains open. |
| Product restrictions | Closed for rebuild scope | Subscription, entitlement, fixed quotas, preset-only gates and arbitrary app-level input bounds are reference-only. Do not copy them into the local rebuild. |

## Focused static closure status — ST-01 through ST-06

**No outstanding static-analysis items remain in this focused Settings-control sequence.** The previous S1–S6 labels are retained below as historical identifiers, but each source-to-effect question is now closed. Device behavior and output compatibility are deliberately tracked separately.

### ST-01 / former S1 — Configuration clipboard export/restore and Zstandard JNI

**Status: STATIC CLOSED / ORIGINAL PAYLOAD RUNTIME ROUND-TRIP OPEN.**

The [configuration clipboard report](CONFIG_CLIPBOARD_EXPORT_RESTORE_1.72.md) establishes the 60-key schema, compact JSON envelope, compression level 10, Base64 + sensorlogger://config/ prefix, decoder, merge/validation behavior, notification preflight and state-updater callers.

The concrete Android implementation is now recovered:

- ZstdModule loads sensorlogger-parquet and implements synchronous BackgroundSensorsZstd TurboModule methods.
- The exact library is in split_config.arm64_v8a.apk, member lib/arm64-v8a/libsensorlogger-parquet.so, ABI arm64-v8a, 594,608 bytes, SHA-256 9d0428592fde4933e6db6cc4f1f67e00025efc5d593692c23ff855113d5f13fd.
- The ELF dynamic symbol table retains Java_com_reactlibrary_ZstdModule_nativeCompress at 0x121d8 and Java_com_reactlibrary_ZstdModule_nativeDecompress at 0x1244c; a separate Parquet exporter JNI method is also exported.
- Compression passes the requested integer level, no dictionary, destination pointer/capacity and source pointer/length into the internal compressor. The native bound helper matches the Zstandard compressBound contract.
- Decompression reads the frame's declared content size, rejects invalid/unknown-size frames, rejects unsafe output sizes, and requires the actual output count to equal the declared size.
- Native exception behavior is traced: IllegalArgumentException covers invalid/null input, invalid frame, oversized output, codec errors and size mismatch; output-buffer allocation failure raises OutOfMemoryError.

See [Zstandard native JNI static trace](ZSTD_NATIVE_JNI_STATIC_TRACE_1.72.md), [exact-library manifest](original-apk-1.72/native-smali/zstd/native-libraries/exact-library-manifest.tsv), [six-APK scan manifest](original-apk-1.72/native-smali/zstd/native-libraries/apk-scan-manifest.tsv) and the [ELF/AArch64 disassembly report](original-apk-1.72/native-smali/zstd/native-libraries/elf-analysis/arm64-v8a_split_config.arm64_v8a_libsensorlogger-parquet.so.txt). Exact split extraction and disassembly passed [Actions run #192](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/52575187816).

**Remaining:** capture an original clipboard payload, round-trip it through the original app, compare decompressed JSON/bytes and verify persisted settings after restart. Comparing compressed bytes alone is not sufficient because codec implementation/version/level may affect byte identity. This is runtime compatibility work, not an open native static-analysis gap.

### ST-02 / former S2 — Bluetooth GATT Device Info Off / Scan / Always

**Status: STATIC CLOSED / RUNTIME OPEN.**

The [GATT Device Info static trace](GATT_DEVICE_INFO_MODE_STATIC_TRACE_1.72.md) joins:
- Settings values/default and persisted store path;
- Hermes getDeviceInformation service/characteristic enumeration and decoding;
- generic native UUID-driven GATT service discovery/read/callback/disconnect bridge;
- interactive discovery/SensorSettings startScan argument and shared manager environment flag;
- the peripheral callback gate and BluetoothMetadata consumer;
- the separate normal recording scan, which explicitly supplies false.

In recovered interactive paths, Scan and Always both pass true; a distinct Always effect is not established. The normal recording scan does not enable Device Info. The old unknown mode-to-producer edge is therefore closed statically; actual connection/read timing, missing characteristics, disconnections, cleanup and whether Scan/Always differ are runtime tests.

Do not reopen the independently closed BLE discovery scan-duration/timeout path.

### ST-03 / former S3 — Additional Data and uncalibrated source selection

**Status: STATIC CLOSED / RUNTIME OPEN.**

The [uncalibrated sensor selection trace](UNCALIBRATED_SENSOR_SELECTION_STATIC_TRACE_1.72.md) joins all three UI values to recording-start configuration, descriptor expansion and CSV writer admission:
- Calibrated Only, Both and Uncalibrated Only map to their stored mode values.
- Both/Uncalibrated Only append matching uncalibrated descriptors for the supported inertial source families.
- Both retains calibrated base writers; Uncalibrated Only suppresses the six calibrated inertial base writer names while retaining uncalibrated variants. Other source families continue through the ordinary writer path.
- Additional Orientation resolves the game/geomagnetic source names and guards; Additional Location appends LocationNetwork and LocationGps.
- Native sensor mappings/payload fields are documented.

Missing optional hardware, actual row output, source cadence and the presence of the secondary sensor variants remain device fixtures. Arbitrary selector/feature count limits are product restrictions, not rebuild requirements.

### ST-04 / former S4 — Standardise Units & Frames

**Status: STATIC CLOSED / OPTIONAL RUNTIME COMPARISON.**

The [Standardise Units & Frames trace](STANDARDISE_UNITS_FRAMES_STATIC_TRACE_1.72.md) proves the preference is persisted and forwarded at recording startup but is not consumed by the local Android recording callee for sample conversion, descriptor selection or writer admission. The JavaScript helper is an identity function and its recovered caller belongs to the remote Sandbox path. Native Android SensorEvent mappings use source-specific conversions independent of this preference.

**Conclusion:** no Standardise-controlled transformation is recovered in the in-scope local Android pipeline. Keep native units and documented adapter derivations; do not invent conversion behavior. Comparing representative recordings with the setting enabled/disabled is an optional compatibility fixture.

### ST-05 / former S5 — Location Prewarm and LocationNavigation

**Status: STATIC CLOSED / PREWARM DEVICE CHECKS OPEN.**

The [remaining Settings controls trace](OPEN_SETTINGS_CONTROLS_STATIC_TRACE_1.72.md) records the focused effect and whole-bundle getter/setter census.

Location Prewarm is a separate LoggerScreen focus-bound foreground watcher, not the native recording Location provider. It checks foreground permission status and starts only when already granted; it does not request permission in the recovered path. It uses High accuracy, a 1,000 ms time interval and zero distance interval. Cleanup deactivates the effect and removes the captured subscription.

LocationNavigation has a false default; its two recovered reads are discarded before use and its setter has no recovered caller. No visible local Settings row or effective local Android consumer is found. Treat it as inert legacy/compatibility state, not as an active feature to invent in the rebuild.

Actual watcher callbacks, permission revocation, provider errors, route/focus transitions and cleanup remain runtime checks.

### ST-06 / former S6 — Annotation Presets reorder/delete

**Status: STATIC CLOSED / UI-PERSISTENCE CHECKS OPEN.**

The [remaining Settings controls trace](OPEN_SETTINGS_CONTROLS_STATIC_TRACE_1.72.md) joins the OrderAnnotations drag/delete handlers to the exact persisted-state setter:
- Drag completion maps the reordered draggable rows back to preset strings and calls setAnnotationPresets with the screen's state updater.
- Delete opens an explicit Cancel/Delete confirmation. Cancel does not mutate state; confirmed deletion filters the selected name and calls the same persisted setter.
- Deleting the final preset stores an empty array. The getter returns defaults only for null/missing state, not for an empty array.
- The Add flow is separate. Original count/length/upgrade gates are product behavior and are not rebuild requirements.

Actual gesture interaction, confirmation presentation and persistence after restart remain device/UI fixtures.

## Stale evidence reconciliation

The former stale Interval Tone entry is now corrected: same slot-77 token-holder identity is **STATIC CLOSED**. Raw HBC establishes that start/replacement and successful-stop cleanup resolve the same LoggerScreen component environment and same slot-77 token. The clear is reached only after awaited stopRecording() succeeds, so a rejection skips it. Physical timer cancellation latency and audible behavior remain runtime-open. See [Interval Tone raw-HBC cleanup audit](INTERVAL_TONE_STOP_CLEANUP_RAW_HBC_AUDIT_1.72.md) and [checkpoint/Interval Tone active reconfiguration](CHECKPOINT_AND_INTERVAL_TONE_ACTIVE_REBINDING_1.72.md).

## Runtime-only work — do not misclassify as missing static analysis

These items need an original device, controlled fixture or platform behavior; more HBC searching cannot prove them:

- RT-01 actual native-start/provider handoff, first event admission, duplicate/immediate start-stop, registration exceptions, event/stop races and final batch behavior.
- RT-02 real audio segment creation/playability, checkpoint deadlines, wall-clock/timezone/DST behavior, move failures and crash windows.
- RT-03 actual orphan/recovery file bytes and interrupted CSV tails.
- RT-04 disk-full, partial write, close failure, process death and restart recovery.
- Physical permission revocation/provider availability, native sensor delivery and actual sample cadence.
- BLE scan timing/OEM behavior, real GATT service/device information, decoder callback timing and disconnect failures.
- Camera session/flash/torch hardware results, microphone output validity and media finalization.
- Boot broadcast/activity launch, foreground-service behavior, Keep Awake/proximity behavior and visual UI geometry/gestures.
- Export byte fixtures, ZIP collision/failure cleanup, filesystem move results, actual DocumentsProvider metadata behavior, picker errors and GeoJSON import/route outcomes; plus cross-reader compatibility. The generic Record-to-JavaScript nullable-Long conversion is a static source-trace follow-up, not a provider fixture.

The existing RT-01 capture protocol is a device-test aid; GitHub Actions syntax/ShellCheck success is not a phone test.

## Recommended next work — runtime and rebuild, not more static search

1. **RT-01 — start/admission/stop:** obtain an original-device trace of the normal LoggerScreen native-start boundary; test first-event admission, duplicate/immediate start, final batch, registration failure and stop cleanup.
2. **P0-A — writer ownership/serialization:** fix rejected-source writer leaks, producer quiescence and serialized stop before adding checkpoint complexity.
3. **RT-02 + P0-B — checkpoint/segment:** verify original output and implement writer-only rotation, catalogue identity and crash-safe segment transitions.
4. **RT-03 + P0-C — recovery/metadata:** validate original orphan discovery and Metadata.csv bytes; implement robust rebuild recovery and metadata lifecycle.
5. **RT-04 + P0-D — deterministic failures/crashes:** add host JVM and Android instrumentation coverage, plus original device fixtures. Keep power-cut claims separate.
6. **RT-05–RT-10:** validate adapters, media, algorithms, Route Editor, Rule Engine and geofencing.
7. **Export fixtures and Records/UI matrix:** validate exact output, destination/failure states, dialogs, screenshots and interactions.
8. **P3 implementation handoff:** consolidate canonical models, responsibility boundaries, compatibility decisions, failure semantics and acceptance criteria.

No further ST-01–ST-06 generic static investigation is recommended unless a runtime mismatch or new source artifact contradicts the current proofs. All original-device fixtures remain open until the device, procedure, observations and exported artifacts are recorded.

## Evidence references

- [Settings control trace](LOCAL_SETTINGS_CONTROL_TRACE_1.72.md)
- [Remaining Settings controls static trace (ST-05/ST-06)](OPEN_SETTINGS_CONTROLS_STATIC_TRACE_1.72.md)
- [Standardise Units & Frames static trace](STANDARDISE_UNITS_FRAMES_STATIC_TRACE_1.72.md)
- [Configuration clipboard export/restore](CONFIG_CLIPBOARD_EXPORT_RESTORE_1.72.md)
- [Zstandard native JNI static trace](ZSTD_NATIVE_JNI_STATIC_TRACE_1.72.md)
- [Exact Zstandard ABI split manifest](original-apk-1.72/native-smali/zstd/native-libraries/exact-library-manifest.tsv)
- [AArch64 Zstandard JNI disassembly](original-apk-1.72/native-smali/zstd/native-libraries/elf-analysis/arm64-v8a_split_config.arm64_v8a_libsensorlogger-parquet.so.txt)
- [Settings side-effect trace](LOCAL_SETTINGS_SIDE_EFFECT_TRACE_1.72.md)
- [Active recording settings source trace](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md)
- [Settings clean-install defaults](SETTINGS_GETTER_DEFAULTS_AND_CLEAN_INSTALL_EFFECTIVE_STATE_1.72.md)
- [UI/navigation inventory](ORIGINAL_UI_NAVIGATION_AND_SCREEN_INVENTORY_1.72.md)
- [Active recording settings effect matrix](ACTIVE_RECORDING_SETTINGS_EFFECT_MATRIX_1.72.md)
- [Event ingestion and Sensor Zoo](EVENT_INGESTION_TRANSFORM_SENSOR_ZOO_1.72.md)
- [Sensor Zoo configuration catalogue](SENSOR_ZOO_FILTER_CATALOGUE_AND_CONFIGURATION_1.71_1.72.md)
- [Bluetooth recording pipeline](BLUETOOTH_RECORDING_PIPELINE_1.72.md)
- [Native sensor acquisition](NATIVE_SENSOR_ACQUISITION_LLZ7_1.71_1.72.md)
- [Native bridge and event gate](NATIVE_SENSOR_ACQUISITION_BRIDGE_AND_EVENT_GATE_1.72.md)
- [Location GPS/sampling contract](LOCATION_GPS_SAMPLING_CONTRACT_1.72.md)
- [RT-01 device validation protocol](RT01_START_EVENT_STOP_VALIDATION_1.72.md)
