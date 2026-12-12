# Evidence inventory

This folder contains the full text-based outputs produced by the APK inspection workflow.
The original base APK and raw Hermes bundle are not duplicated; they are embedded in the checked-in source archive.
Their SHA-256 digests are recorded in `SHA256SUMS.txt`.

| File | Description |
|---|---|
| `original-app-pseudo.js.gz` | Full reconstructed Hermes pseudo-source (not original JavaScript). |
| `original-app.hasm.gz` | Full Hermes disassembly. |
| `native-export-smali-trace.txt` | Targeted Android DEX/Smali excerpts for native export and recording bridge methods. |\n          | `native-network-smali-trace.txt` | Targeted Android DEX/Smali excerpts for native Wi-Fi and connectivity APIs. |
| `recording-filter-index.txt` | Search index of recording/sensor/processing symbols. |
| `index.android.bundle.strings.txt` | Strings extracted from the original HBC bundle. |
| `hbc-file-parser.*`, `hermes-*` | Parser/decompiler output, logs, status codes and metadata. |
| `dump-*`, `xref-*` | Structured Hermes dumps and selected cross-reference outputs, when supported by installed tools. |
| `apktool-text/` | Decoded manifest and text resource XML only. |
| `*-archive-list.txt`, `apk-inventory.txt`, `base-apk-filelist.txt` | Source archive and APK inventories. |

See `../README.md`, `../HERMES_FUNCTION_NOTES.md`, and the repository-root `ORIGINAL_APK_FINDINGS.md` for interpretation and confidence caveats.
