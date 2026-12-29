# ZIP temporary path and final move audit — Sensor Logger 1.72

**Date:** 2026-12-29  
**Target:** original Android Sensor Logger 1.72 only  
**Evidence branch:** `inspect-original-apks`  
**Scope:** distinguish the shared export working directory, per-record temporary path, ZIP wrapper destination and final `makePath` target.  
**Result:** raw-HBC static closure proof completed. The per-record ZIP temporary path is the final path plus `.tmp`; on the ZIP branch it is exactly `.zip.tmp`. The same captured environment supplies the ZIP writer destination and the later `fs.mv` source, while the final target is the move destination. `makePath` places that path under Android `DocumentDir`, so the relative-path-base uncertainty is also closed. Runtime collision/failure/output behavior remains open.

## Executive result

The 1.72 ZIP export path contains multiple temporary objects. They must not be collapsed into one presumed `.zip.tmp` path:

1. The shared export orchestrator #34916 contains the literal `.dir.tmp` used for a temporary working directory. This is not, by itself, the per-record ZIP archive's `.tmp` suffix.
2. The per-record worker #39578 constructs the final target as `makePath(...) + selectedExtension`, then appends literal `.tmp` to that exact final target in the same captured per-record environment. The raw-HBC chain in [ZIP_TEMP_PATH_RAW_HBC_CLOSURE_PROOF_1.72.md](ZIP_TEMP_PATH_RAW_HBC_CLOSURE_PROOF_1.72.md) proves the ZIP writer receives that `.tmp` sibling and the finalizer later moves it to the original target. On the ZIP branch the resulting temp name is `.zip.tmp`.
3. The nested `prepareZip` worker #39851 strips a leading `file://` from its input path and calls the shared `prepareExport` method with a one-element path array and a literal `.zip` format argument. This establishes that this particular helper requests a ZIP-format export; it does not, by itself, prove that the separate #39578 temporary-path cell is that same `.zip` value.
4. The per-record worker constructs the final target through `makePath(record.path, title, date, sequence, device ID, aggregation) + extension`, checks it with `fs.exists`, and stores it in the same captured environment as the temp path. Raw HBC proves that the ZIP writer receives `E.slot4` and that the ZIP finalizer calls `fs.mv(E.slot4, E.slot1)` after its guard passes. See the dedicated closure proof.
5. The final target's prefix is statically tied to `default.fs.dirs.DocumentDir`. The ZIP wrapper strips `file://` prefixes and forwards the remaining source/destination strings to RNZipArchive. The Android native ZIP implementation constructs `java.io.File` directly from the destination string and does not join it to DocumentDirectoryPath.

**Conclusion:** the full static path is connected. The archive destination is the final output path plus `.tmp`; when the selected format is ZIP, the exact temporary name is `.zip.tmp`. The ZIP writer receives that temp destination, and the finalizer moves from it to the same final `.zip` destination. The final path is absolute under Android `DocumentDir`. Do not conflate this per-record `.zip.tmp` with the separate shared `.dir.tmp` working directory.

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

The final output target is built in #39578 by calling `makePath` with the recording path, title, date, sequence, device ID and aggregation values, then appending the selected format extension. The worker checks this final target with `fs.exists` and stores it in captured environment E.slot1. The raw-HBC closure proof identifies that same E at the ZIP writer and finalizer boundaries.

The `makePath` base is statically proven:
- module factory #2467 loads `default.fs.dirs.DocumentDir` and stores it in environment slot 33;
- helper #18360 reads parent-environment slot 33 and appends `/`.

The ZIP wrapper:
- accepts source and destination strings;
- strips `file://` from either string when present;
- calls RNZipArchive's `zipFolder`/ `zipFiles` method with those strings;
- does not prepend DocumentDirectoryPath.

The Android native ZIP implementation constructs `java.io.File` directly from the supplied destination. The captured destination is already based on `makePath` under `DocumentDir`, so it is absolute on Android; no extra relative-path resolution is needed for this per-record path.

## 6. Final move and raw-HBC closure proof

The complete per-record environment chain is now proven; detailed instruction-by-instruction evidence is in [ZIP_TEMP_PATH_RAW_HBC_CLOSURE_PROOF_1.72.md](ZIP_TEMP_PATH_RAW_HBC_CLOSURE_PROOF_1.72.md).

- #39578 creates environment E and stores the recording object in E.slot0.
- It computes the final target with `makePath(...) + selectedExtension` and stores it in E.slot1.
- It builds the source folder from `DocumentDir + "/" + recording.path` and stores it in E.slot3.
- It computes E.slot4 as E.slot1 + literal `.tmp`.
- #39578 creates #39830 with E; #39830 creates #39957 with the same E; #39957 creates generator #39997 with E in its parent chain.
- #39997's ZIP writer call receives E.slot3 and E.slot4.
- The ZIP finalizer checks its guard and calls `fs.mv(E.slot4, E.slot1)`.

This proves that the writer's temporary destination and the move's source are the same string, and the move's destination is the original final output path. When the selected extension is `.zip`, E.slot4 is `.zip.tmp`. The final path is absolute under Android `DocumentDir`. The `.dir.tmp` value in #34916 remains a distinct shared working-directory artifact.

### Remaining runtime work

1. Existing-final-file behavior and whether the native move replaces, retains or rejects the previous target.
2. ZIP-creation failure, move failure, cleanup/retry and partial archive behavior.
3. Exact ZIP contents and byte-level validity across representative data cases.

No runtime ZIP export or failure fixture was executed during this audit.

## 7. Required runtime evidence

The raw-HBC closure and path-base questions are closed. The remaining useful evidence is device/runtime behavior:

- On a disposable device, capture one ZIP export and verify the actual temp and final paths against the static `.zip.tmp` contract.
- Inject destination-exists, ZIP failure and move failure; preserve all temporary and final file hashes and determine replacement, cleanup and retry behavior.

No ZIP output, destination collision or move-failure runtime fixture was run during this audit.

## 8. Source index

- [Raw HBC ZIP temp-path closure proof](ZIP_TEMP_PATH_RAW_HBC_CLOSURE_PROOF_1.72.md)
- [ZIP_EXPORT_PATH_TRACE_1.72.md — Function #28269 / #34916 / #39578 / #39997 and path-flow summary](ZIP_EXPORT_PATH_TRACE_1.72.md)
- [ZIP_EXPORT_PATH_TRACE_1.72.md — Function #39611 / #39851 prepareZip helper](ZIP_EXPORT_PATH_TRACE_1.72.md)
- [ZIP_EXPORT_PATH_TRACE_1.72.md — ZIP wrapper declaration](ZIP_EXPORT_PATH_TRACE_1.72.md)
- [MAKEPATH_ARGUMENT_CONTRACT_AND_UTC_CALLER_BOUNDARY_1.71.md](MAKEPATH_ARGUMENT_CONTRACT_AND_UTC_CALLER_BOUNDARY_1.71.md)
- [EXPORT_TEMP_PATH_AND_FINAL_MOVE_TRACE_1.71.md](EXPORT_TEMP_PATH_AND_FINAL_MOVE_TRACE_1.71.md)

