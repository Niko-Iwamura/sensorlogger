# Sensor Logger 1.72 analysis evidence

The source archive is from project-history commit `57d0483fd6b1a47840ffaca1a4c3ed2b06649bce`.
It contains a base APK and an ARM64 split. The base APK and its Hermes bundle are not duplicated in Git; SHA-256 digests are recorded in `SHA256SUMS.txt`.

| File | Description |
|---|---|
| `native-export-smali-trace.txt` | 1.72 Smali bodies for export classes located by descriptor from the 1.71 trace, plus ParquetExporter. |
| `legacy-export-smali-diff.md` | Executable-code diff of legacy native export classes; only .source and .line metadata are normalized away. |
| `export-helpers-pseudo-1.72.md` | Reconstructed Hermes pseudo-source windows for SQLite, XLSX, readLines2, prepareExport, makePath and related helpers. |
| `original-app-pseudo-1.72.js.gz` | Full reconstructed Hermes pseudo-source, not original JavaScript. |
| `original-app-1.72.hasm.gz` | Hermes disassembly for the 1.72 base bundle. |
| `hbc-*`, `hermes-*`, `dump-*` | Parser/decompiler output, logs, status codes and structured dumps. |
| `sensor-logger-1.72-archive-list.txt`, `sensor-logger-1.72-apk-inventory.txt` | Exact source archive and APK inventories. |

Missing descriptors in the Smali diff can indicate R8 renaming/movement; they are not automatically proof of deletion. The pseudo-source remains a decompiler reconstruction. The 1.72 ARM64 Parquet JNI library is documented separately in `EXPORT_UPDATE_ANALYSIS_1.72.md`.
