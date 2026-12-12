# Original Sensor Logger 1.71 — full analysis evidence

This directory contains the recoverable research outputs produced while inspecting the original Sensor Logger 1.71 Android package.

## Primary sources

The repository's root-level source archives are the inputs:
- `com.kelvin.sensorapp_1.71.xapk.7z.001` (+ its companion volume `.002`)
- `sensor-logger-apks.7z.001` (+ its companion volume `.002`)

The inspection workflow extracts the XAPK, identifies the base APK, extracts `assets/index.android.bundle`, and inspects the Hermes bytecode. The base APK and raw Hermes bundle are deliberately not duplicated in this directory: they are already contained in the source archives. Their SHA-256 digests and archive/file inventories are included for reproducibility.

## Evidence map

| File / group | Contents |
|---|---|
| `ORIGINAL_APK_FINDINGS.md` (repository root) | Human-readable findings, confidence levels, local-feature scope, implementation priorities, and approximate function index map. |
| `original-app-pseudo.js.gz` | Full reconstructed pseudo-source output from `hermes-decompiler`; compressed because it is large. It is not original JavaScript and must be treated as an imperfect reconstruction. |
| `original-app.hasm.gz` | Full Hermes disassembly produced by `hbc-disassembler`, compressed for Git storage. |
| `recording-filter-index.txt` | Grep index of recording, sensor, sampling, metadata, checkpoint, and processing-related identifiers in the reconstructed source. |
| `CONTINUED_RECORDING_TRACE.md` | Generated line-numbered source windows for checkpoint scheduling/rotation, recovery, annotation, Orientation reset and Bluetooth paths. |
| `CONTINUED_RECORDING_ANNOTATION_BLE_ANALYSIS.md` | Human-readable checkpoint/recovery/annotation/BLE report with source-line citations. |
| `CONTINUED_EXPORT_IMPLEMENTATION_ANALYSIS.md` | Human-readable export routing, JSON/SQLite/XLSX/Combined CSV/KML/ZIP implementation analysis. |
| `CONTINUED_EXPORT_TRACE.md` | Generated line-numbered Hermes source excerpts for export queue, routing, tags, SQLite, XLSX and file reading. |
| `trace_export_unresolved.py` | Reproducible extractor for the original JS export function source windows. |
| `original-apk-1.71/native-export-smali-trace.txt` | Targeted DEX/Smali excerpts for export bridge, helpers, CSV aggregation and the KML Location.csv FileFilter. |
| `trace_recording_unresolved.py` | Reproducible bounded extractor for the above source windows. |
| `hbc-file-parser.*`, `hermes-*.{txt,log,exit}` | Bytecode parser output, logs, status codes, metadata and tool diagnostics. |
| `dump-*` | Hermes structured dumps (strings, functions, function sources, string kinds, CommonJS modules and object shapes) when the installed parser supports them. |
| `xref-*` | Cross-reference query output and diagnostics for selected function names. |
| `index.android.bundle.strings.txt` | Strings extracted from the original HBC bundle. |
| `base-apk-filelist.txt`, `apk-inventory.txt`, `*-archive-list.txt` | APK and input archive inventories. |
| `apktool-text/` | Text-only Android manifest, apktool metadata, and decoded values XML files; binary resources are not copied. |
| `SHA256SUMS.txt` | Digests of the source archives and key extracted binaries used by this run. |

## Important interpretation notes

- The original application is an Expo / React Native Android app. Most app logic is inside Hermes bytecode; the Android Java shell alone does not describe the recording workflow.
- The inspected bundle is Hermes bytecode version 99.
- The HBC99 decompiler emitted warnings and unresolved register/environment details. Pseudo-source is navigational evidence, not a faithful source-code reconstruction.
- Function indices are bundle-specific search anchors, not stable symbols or public APIs.
- A method name or UI label alone is not proof of implementation semantics. The findings document distinguishes directly visible behavior from uncertain control-flow interpretation.
- Some methods named `startRecording` / `stopRecording` belong to camera capture or replay/telemetry hooks. Do not confuse those with the sensor recorder.
- The intended parity target is local sensor collection, recording, metadata, segmented file persistence, processing, annotation, and local recording management. Cloud, MQTT, HTTP streaming, external sharing and cross-device functionality are intentionally out of scope.

## Reproduce

Run `.github/workflows/inspect-original-apks.yml` on `inspect-original-apks` to regenerate the original evidence bundle. Run `.github/workflows/trace-recording-unresolved.yml` to regenerate the targeted source windows in `CONTINUED_RECORDING_TRACE.md` and its Actions artifact. The human-readable continuation report is maintained alongside the evidence.

Tool versions, exit codes, logs and source inventories are retained so later reviewers can distinguish successful outputs from failed or unsupported decompiler passes.
