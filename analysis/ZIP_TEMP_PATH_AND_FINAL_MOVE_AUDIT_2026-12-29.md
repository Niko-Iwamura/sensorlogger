# ZIP temporary path and final move audit — Sensor Logger 1.72

**Date:** 2026-12-29  
**Target:** original Android Sensor Logger 1.72 only  
**Evidence branch:** `inspect-original-apks`  
**Scope:** distinguish the shared export working directory, per-record temporary path, ZIP wrapper destination and final `makePath` target.  
**Result:** static audit refinement. The path builders and move call are located; one nested closure-cell identity and relative-path base remain unresolved.

## Executive result

The 1.72 ZIP export path contains multiple temporary objects. They must not be collapsed into one presumed `.zip.tmp` path:

1. The shared export orchestrator #34916 contains the literal `.dir.tmp` used for a temporary working directory. This is not, by itself, the per-record ZIP archive's `.tmp` suffix.
2. The per-record worker #39578 constructs one path by appending the literal `.tmp` to a captured per-record environment value. That exact captured value has not yet been proven to be the selected `.zip` extension.
3. The nested `prepareZip` worker #39851 strips a leading `file://` from its input path and calls the shared `prepareExport` method with a one-element path array and a literal `.zip` format argument. This establishes that this particular helper requests a ZIP-format export; it does not, by itself, prove that the separate #39578 temporary-path cell is that same `.zip` value.
4. The per-record worker constructs a final target separately through `makePath(record.path, title, date, sequence, device ID, aggregation) + extension`, checks it with `fs.exists`, and its finalizer later calls `fs.mv(captured slot4, captured slot1)` on the ZIP branch when its equality guard passes.
5. The final target's prefix is statically tied to `default.fs.dirs.DocumentDir`. The ZIP wrapper strips `file://` prefixes and forwards the remaining source/destination strings to RNZipArchive. The Android native ZIP implementation constructs `java.io.File` directly from the destination string and does not join it to DocumentDirectoryPath.

**Conclusion:** the final path construction is understood; the ZIP archive's temporary path and final move are not yet fully connected by proven closure-cell identity. The report does not call the temp path `.zip.tmp` as a confirmed fact.

## 1. Distinct functions and responsibilities

| Function | Role | Evidence |
|---|---|---|
| #28269 | Public `prepareExport` wrapper; stores six explicit arguments in its function environment | `ZIP_EXPORT_PATH_TRACE_1.72.md`, Function #28269 |
| #34916 | Shared `prepareExport` worker/orchestrator; includes `.dir.tmp`, format dispatch and serial export queue | Function #34916 |
| #37753 → #39000 → #39578 | Per-record async callback/generator; builds source folder, constructs a captured-value `.tmp` path, queues worker callback #39830 | Functions #37753, #39000, #39578 |
| #39830 → #39957 → #39997 | Async per-record worker and finalizer; format dispatch and ZIP-branch `fs.mv` | Functions #39830, #39957, #39997 |
| #39089 → #39611 → #39851 | Separate `prepareZip` helper route; strips `file://`, then calls shared `prepareExport` for one path using literal `.zip` format | Functions #39611 and #39851; #39089 wrapper is in the parent module |
| #35690 | `uploadItem` cloud/remote-upload function, not the local ZIP path | Parser record and function label in the trace; excluded from ZIP path proof |

The earlier exploratory pass saw a `prepareExport` reference near #35690. It is not evidence for the local ZIP worker: the parser record labels it `?anon_2_uploadItem`, and its call context belongs to a separate upload flow. The ZIP trace must use #39578/#39997 and the distinct #39851 `prepareZip` helper instead.

## 2. Source folder

Inside #39578, the source folder is built from:
- the per-record recording object path;
- the module's `DocumentDirectoryPath`;
- a literal slash.

The resulting source folder therefore follows the recording's stored path beneath the app document directory. This is the ZIP input folder, not the final archive filename.

Relevant HBC anchors in Function #39578:
- `0x0197–0x01c2`: reads the per-record object/path, obtains the document-directory value from the nested module environment, concatenates `DocumentDirectoryPath + "/" + recording.path`, and stores the result in a per-record environment.
- `0x01c6–0x01ce`: reads a separate captured per-record environment value, appends literal `.tmp`, and stores that result in another per-record environment slot.
- `0x01e6–0x01f1`: queues the per-record worker closure #39830.

The first path is therefore directly tied to DocumentDirectoryPath plus the recording's stored path. The second is not visibly joined to that source folder in these instructions.

## 3. Shared `.dir.tmp` is a different temporary path

Function #34916 loads the literal `.dir.tmp` alongside the format extension constants. That value belongs to the shared export orchestrator's temporary-directory lifecycle.

Do not infer that:
- `.dir.tmp` is the ZIP file's own temporary archive suffix;
- `.dir.tmp` and the per-record `.tmp` target are the same path;
- the source folder and temporary destination share a base directory.

They are separate operations and use separate environment values.

## 4. Separate prepareZip helper

Function #39851 is parsed as `?anon_0_prepareZip`. Its source-level operations are:

1. Read a one-element path array from its parent environment.
2. Take element zero and call `replace(/^file:\/\//, '')`.
3. Create a one-element array containing that normalized path.
4. Read the naming-pattern value through the state provider's `getFileName()`.
5. Read aggregation settings through `getAggregationFromState()`.
6. Use literal `.zip` as the format argument.
7. Call the shared `prepareExport` function with those values.

This confirms that #39851 requests a ZIP-format export for the supplied normalized path. It does **not** close the separate #39578 cell identity: #39851's literal `.zip` argument is not shown in the retained evidence as the same runtime cell as the value loaded from #39578's captured slot before appending `.tmp`.

## 5. Final target and ZIP wrapper

The final output target is built separately in #39578 by calling `makePath` with the recording path, title, date, sequence, device ID and aggregation values, then appending the selected format extension. The worker checks this final target with `fs.exists`.

The `makePath` base is statically proven:
- module factory #2467 loads `default.fs.dirs.DocumentDir` and stores it in environment slot 33;
- helper #18360 reads parent-environment slot 33 and appends `/`.

The ZIP wrapper:
- accepts source and destination strings;
- strips `file://` from either string when present;
- calls RNZipArchive's `zipFolder`/ `zipFiles` method with those strings;
- does not prepend DocumentDirectoryPath.

The Android native ZIP implementation constructs `java.io.File` directly from the supplied destination. It does not show an additional DocumentDirectoryPath join. This is enough to rule out an explicit JS/native Documents-directory prefix at the wrapper boundary; it is not enough to establish the absolute path base for a relative destination.

## 6. Final move and remaining alias

In #39997's ZIP branch:
- the worker checks the selected format against literal `.zip`;
- the finalizer compares captured environment slot 2 with slot 4;
- when that guard passes, it calls `fs.mv(slot4, slot1)`.

The flow indicates a temporary-to-final move, but the complete environment chain has not been closed. Similar slot numbers in #39578 and #39997 are not proof that the strings are identical.

### Proven

- source folder: DocumentDirectoryPath + `/` + recording.path;
- per-record helper appends `.tmp` to a captured value;
- separate final path: `makePath(...)` under `default.fs.dirs.DocumentDir` + selected extension;
- ZIP wrapper strips a leading `file://` and forwards strings;
- native ZIP layer uses the supplied destination string directly;
- #39997's ZIP finalizer calls `fs.mv` using captured slots after a guard.

### Still unresolved

1. Whether #39578's captured value immediately before `.tmp` is exactly the selected `.zip` format extension.
2. Whether the destination passed into RNZipArchive and the later #39997 `fs.mv` source are the same string, across the #39578 → #39830 → #39957 → #39997 environment chain.
3. The actual absolute base used if Java `File(String)` receives a relative destination.
4. Existing-final-file, failed ZIP, failed move, retry and cleanup behavior.

Do not label the constructed temporary archive `.zip.tmp` until items 1–2 are proven by the raw HBC environment chain or a runtime observation.

## 7. Required next evidence

- Use the raw HBC environment/closure metadata for #28269, #34916, #37753, #39000, #39578, #39830, #39957 and #39997 to map each captured slot to its originating parameter/cell.
- If that metadata is unavailable in the checked-in disassembly, keep the alias unresolved; do not infer it from equal slot numbers or helper names.
- On a disposable device, capture the actual temporary/final paths for one ZIP export, including whether the temporary path is absolute or relative and the working-directory resolution.
- Inject destination-exists, ZIP failure and move failure; preserve all temporary and final file hashes and check whether an old final file is replaced or retained.

No ZIP output, destination collision or move-failure runtime fixture was run during this audit.

## 8. Source index

- [ZIP_EXPORT_PATH_TRACE_1.72.md — Function #28269 / #34916 / #39578 / #39997 and path-flow summary](ZIP_EXPORT_PATH_TRACE_1.72.md)
- [ZIP_EXPORT_PATH_TRACE_1.72.md — Function #39611 / #39851 prepareZip helper](ZIP_EXPORT_PATH_TRACE_1.72.md)
- [ZIP_EXPORT_PATH_TRACE_1.72.md — ZIP wrapper declaration](ZIP_EXPORT_PATH_TRACE_1.72.md)
- [MAKEPATH_ARGUMENT_CONTRACT_AND_UTC_CALLER_BOUNDARY_1.71.md](MAKEPATH_ARGUMENT_CONTRACT_AND_UTC_CALLER_BOUNDARY_1.71.md)
- [EXPORT_TEMP_PATH_AND_FINAL_MOVE_TRACE_1.71.md](EXPORT_TEMP_PATH_AND_FINAL_MOVE_TRACE_1.71.md)

