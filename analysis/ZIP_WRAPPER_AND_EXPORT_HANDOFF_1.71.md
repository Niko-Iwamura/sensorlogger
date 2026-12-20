# ZIP wrapper and export hand-off trace — Sensor Logger 1.71

**Status:** JavaScript wrapper contract and export call arguments recovered statically. Native DEX implementation extraction for both 1.71 and 1.72 is being added to the analysis workflow; archive-entry semantics remain unverified until that evidence is inspected.

**Evidence:** `analysis/CONTINUED_EXPORT_TRACE.md` and `analysis/CONTINUED_CATALOGUE_NETWORK_TRACE.md`, reconstructed Hermes pseudo-source; HBC function table in `analysis/original-apk-1.71/hbc-file-parser.txt`.

> Numeric anchors below are reconstructed pseudo-source line labels, not raw HBC bytecode offsets.

## 1. Native module identity and resolution

The bundle contains a React Native ZIP wrapper that resolves the native module named `RNZipArchive`:
1. call `TurboModuleRegistry.get("RNZipArchive")`;
2. if not found, fall back to `NativeModules.RNZipArchive`;
3. if still absent, throw an error explicitly stating that the library must be linked and React Native must be at least 0.70.0.

The wrapper creates a `NativeEventEmitter` for the module. The separate `subscribe(listener)` function registers the listener under the event name `zipArchiveProgressEvent` and returns the event subscription.

This proves the JavaScript-to-native module contract. It does **not** by itself prove the implementation class's package, compression algorithm, archive ordering, or file filtering.

## 2. Path normalization

The wrapper defines `normalizeFilePath(path)`:
- if the string starts with the exact prefix `file://`, remove the first seven characters;
- otherwise return it unchanged.

No percent-decoding, URI normalization, or canonicalization is visible in this helper.

The `zip` wrapper applies this normalizer:
- to each source element when the source argument is an array;
- to the source string when it is not an array;
- to the destination string in either branch.

## 3. zip dispatch contract

The wrapper's `zip(source, destination, compressionLevel?)`:
- checks `Array.isArray(source)`;
- for an array, calls `RNZipArchive.zipFiles(normalizedFiles, normalizedDestination, compressionLevel)`;
- for a non-array source, calls `RNZipArchive.zipFolder(normalizedSource, normalizedDestination, compressionLevel)`.

The third argument is read from `arguments[2]`; if absent, it defaults to the exported `DEFAULT_COMPRESSION` constant.

The module exports these numeric constants:
- `DEFAULT_COMPRESSION = -1`;
- `NO_COMPRESSION = 0`;
- `BEST_SPEED = 1`;
- `BEST_COMPRESSION = 9`.

These values are defined in the module initializer at pseudo-source lines 1075713–1075720. The wrapper forwards the selected value unchanged to the native `zipFolder` or `zipFiles` method.

## 4. Export worker's ZIP call

Inside the per-recording export worker in `prepareExport`, the ZIP wrapper is called at pseudo-source line **1060136**:

- receiver/`this`: `undefined`;
- source: captured environment slot `_env_r7_slot3`;
- destination: captured environment slot `_env_r7_slot4`;
- third argument: register `r4`.

The inner generator initializes and retains `r4 = 2` at line 1059936; no intervening reassignment to `r4` appears before the ZIP call. The reconstructed call therefore passes numeric **2** as the third ZIP-wrapper argument. This is not the wrapper's `DEFAULT_COMPRESSION` value of `-1`.

The source/destination environment-slot mapping still needs a precise closure-layout proof. Nearby worker code constructs a full recording source-folder path by concatenating `DocumentDir + "/" + record.path` (1059906–1059912) and constructs a `.zip.tmp` suffix from the requested extension (1059913–1059915). The exact relationship between those locals and `_env_r7_slot3/_env_r7_slot4` is not fully exposed in the current pseudo-source window, so this report does not claim an exact temporary destination path.

The worker also performs a free-space preflight using an estimated size multiplied by 1.5 (1060117–1060128). It then awaits the ZIP wrapper call (1060132–1060143). The final naming path is generated separately with `makePath`, extension-appended and checked with `fs.exists` (1060457–1060473).

## 5. Progress reporting

The module exports `subscribe(listener)`, which attaches a listener to `zipArchiveProgressEvent`. The traced export worker invokes `zip`; no corresponding `subscribe` call is visible in this worker excerpt. Therefore:
- progress event support exists in the bundled wrapper;
- whether this particular export UI subscribes elsewhere remains unproven;
- do not implement a progress percentage formula from this wrapper alone.

## 6. Password and other ZIP APIs present but not shown in this route

The bundled wrapper also exports:
- `zipWithPassword`;
- `unzip`;
- `unzipWithPassword`;
- `unzipAssets`;
- `isPasswordProtected`;
- `getUncompressedSize`.

It exposes encryption method constants `STANDARD`, `AES-128`, and `AES-256`. Their presence in the bundle does not prove that the Sensor Logger export path uses password protection; the traced call is the ordinary `zip` wrapper.

## 7. Native DEX evidence gap and extraction

The existing `analysis/original-apk-1.71/native-export-smali-trace.txt` contains 15,894 decoded Smali files but its retained candidates do not include the RNZipArchive implementation. The JavaScript bundle proves the native module name and method contract, but native archive details cannot be claimed from that file.

The workflow `.github/workflows/extract-native-acquisition.yml` has now been extended to:
- search all decoded Smali files in both original 1.71 and 1.72 base APKs for `RNZipArchive`, `zipFolder`, `zipFiles`, password variants and the progress event;
- retain matching Smali files and API-reference indexes;
- publish per-version `native-zip-smali-trace.txt` files to the repository;
- upload the matched raw Smali as an Actions artifact.

The extraction workflow must complete successfully before any conclusions are made about the native implementation.

## 8. Current proven contract vs. unresolved behaviour

**Proven statically:**
- native module identifier is `RNZipArchive`;
- TurboModuleRegistry-first / NativeModules fallback;
- `file://` prefix removal;
- array source dispatches to `zipFiles`, string source to `zipFolder`;
- third argument is forwarded as compression level;
- default compression constant is `-1`; named levels are 0, 1 and 9;
- the traced export worker supplies numeric 2;
- progress event name is `zipArchiveProgressEvent`.

**Not yet proven:**
- exact native Java/Kotlin class and package in the original APK;
- whether native code maps level 2 directly to the standard deflate level 2;
- archive entry order;
- inclusion/exclusion of hidden files, directories, symlinks, and metadata;
- entry timestamps and path normalization beyond the JS `file://` stripping;
- compression method and ZIP64 behaviour;
- overwrite/collision behaviour and cleanup of `.tmp` files;
- whether progress events are subscribed to by the export UI.

Do not reproduce ZIP internals in the native rewrite until the matched DEX/Smali implementation and original-app fixtures are inspected.
