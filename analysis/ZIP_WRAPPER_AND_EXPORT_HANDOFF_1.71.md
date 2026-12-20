# ZIP wrapper and export hand-off trace — Sensor Logger 1.71

**Status:** JavaScript wrapper, native DEX module and per-recording ZIP worker recovered statically for 1.71 and 1.72. The core native ZIP implementation is byte-identical across those APK versions after removing source-map and line-number metadata. The R8-obfuscated Zip4j-side dependencies have now been extracted and traced; entry ordering, metadata and path semantics are documented below.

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

The raw Hermes closure trace now connects the worker's captured slots to the per-recording path setup: slot 3 carries the source folder `DocumentDirectoryPath + "/" + record.path`, and slot 4 carries `extension + ".tmp"` (ZIP: `.zip.tmp`). See [EXPORT_TEMP_PATH_AND_FINAL_MOVE_TRACE_1.71.md](EXPORT_TEMP_PATH_AND_FINAL_MOVE_TRACE_1.71.md) for the function/offset chain and the remaining relative-path-base caveat.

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

## 7. Native DEX implementation recovered

The actual native module is present in both APKs at `smali_classes2/com/rnziparchive/RNZipArchiveModule.smali`. Registration is also visible in `nn.smali` / `wo1.smali`; both 1.71 and 1.72 register the name `RNZipArchive` and instantiate `com.rnziparchive.RNZipArchiveModule`.

### Native call chain

- `zipFolder(String source, String destination, double compressionLevel, Promise)` wraps the source folder in a one-element `ArrayList` and calls the private `zip` method.
- `zipFiles(ReadableArray files, String destination, double compressionLevel, Promise)` converts the readable array to an `ArrayList` and calls the same private `zip` method.
- Private `zip` creates a ZIP parameter object (`Ln4a`), sets its compression-method field to `2` (DEFLATE), maps the numeric compression level through `getCompressionLevel`, then calls `processZip` with a null password character array for the ordinary non-password route.
- `processZip` starts a new Java `Thread` with the ZIP worker (`fy6.run`).
- The obfuscated dependency API matches Zip4j: `Lg4a` exposes `addFolder`, `addFile`, `close`, `isEncrypted`, `getFileHeaders` and extraction; `Ln4a` is the parameter object; `Lha1` is the `CompressionLevel` enum; `Ll4a` is the ZIP model; and `Ld9` is the ZIP engine.

### Compression level mapping

The native `getCompressionLevel(double)` switch maps:

| Numeric input | Enum field returned |
|---:|---|
| -1 | `Lha1.g` (`NORMAL`) |
| 0 | `Lha1.b` (`NO_COMPRESSION`) |
| 1 | `Lha1.c` (`FASTEST`) |
| 2 | `Lha1.d` (`FASTER`) |
| 3 | `Lha1.e` (`FAST`) |
| 4 | `Lha1.f` (`MEDIUM_FAST`) |
| 5 | `Lha1.g` (`NORMAL`) |
| 6 | `Lha1.h` (`HIGHER`) |
| 7 | `Lha1.i` (`MAXIMUM`) |
| 8 | `Lha1.j` (`PRE_ULTRA`) |
| 9 | `Lha1.k` (`ULTRA`) |

Unsupported values log a warning and fall back to `Lha1.g`, described by the code as normal level 5. Thus the export worker's explicit value **2** reaches native ZIP as `Lha1.d` / `FASTER`; it is not the wrapper's default `-1` (which maps to `NORMAL`, the same enum as numeric level 5). The enum names and integer values are visible in `ha1.smali`.

### Relevant ZipParameters defaults

The R8-obfuscated `Ln4a` parameter object has these relevant defaults in its constructor; the ordinary export route then overrides the compression level:

| Obfuscated field | Recovered meaning | Default / export value |
|---|---|---|
| `a` | Compression method | `2` = DEFLATE for non-empty files; changed to `1` = STORE for directories and zero-length files |
| `b` | Compression level | Default `NORMAL`; export overrides to `FASTER` (numeric 2) |
| `c` | Encrypt files | `false` |
| `e` | Read hidden files | `true` |
| `h` | Include root folder in `addFolder` | `true` |
| `j` | Canonical root path for relative entry names | Set by the folder task |
| `k` | Explicit entry name override | `null` by default; otherwise generated from canonical relative path |
| `l` | Entry last-modified timestamp | Set from `File.lastModified()` |
| `m` | Entry uncompressed size | Set from `File.length()` |
| `o` | Overwrite an existing entry with the same name | `true` |
| `p` | Symlink handling flags | `2`; no symlink-directory recursion, symlink entries skipped, dangling targets rejected |

Other fields cover encryption strength/method and data-descriptor/CRC details; the ordinary export leaves encryption disabled.

### ZIP worker behaviour

`fy6.run()` performs the ordinary ZIP creation on a background thread:
1. Construct the ZIP file object (`Lg4a`) from the destination path; if a password char array is present use the password constructor, otherwise use the no-password constructor. The ordinary `zip` route passes null.
2. Emit initial progress for the destination path.
3. For each supplied source path, check `File.exists()`. A missing source rejects the promise with `RNZipArchiveError` / `File or folder does not exist`.
4. If the source is a directory, call `File.listFiles()`. If that returns null, the worker substitutes an empty list. It counts the immediate children, then iterates them: child directories go to `Lg4a.addFolder(child, params)`; other children go to `Lg4a.addFile(child, params)`.
5. If the source is a file, call `addFile` directly.
6. Close the ZIP file, emit final progress, and resolve the promise with the destination path. Exceptions reject the promise with `RNZipArchiveError` and the exception message.

The worker itself does not call `addFolder` on the source root; it lists the root's immediate children and adds those children. The Zip4j parameter object's `includeRootFolder` flag (`Ln4a.h`) defaults to `true`. For each child directory, the ZipEngine includes that child directory as an archive root entry and sets the relative root to its parent. Therefore the original recording root name is omitted, while child subdirectory names are preserved (e.g. `audio/...`); top-level files remain at the archive root. The source-folder mapping is established by the closure trace; the relative temporary destination's absolute base remains a runtime dependency.

The recursive Zip4j helper `Lim8.h(folder, params)` uses `File.listFiles()` and preserves the returned order; it does not sort. It checks `File.isHidden()` and includes hidden entries when `ZipParameters.readHiddenFiles` is true. The default parameter object sets this flag to true, so hidden files and hidden directories are included. The same helper recurses into ordinary directories. It only recurses into a symbolic link when symlink option bit 1 is enabled; the default option value is 2, so symlink directories are not followed. The later file writer skips symlink entries; with the default symlink option it checks that the target exists, and a dangling symlink causes an error.

### Compression method, file metadata and archive structure

The ZipEngine's parameter fields establish two distinct compression settings:
- `Ln4a.a = 2` is the file compression method used for ordinary non-empty files (DEFLATE);
- `Ln4a.b` is the compression-level enum, with the export route selecting `FASTER` (numeric 2).

The ZipEngine changes `Ln4a.a` to `1` for directory entries and zero-length files. The ZIP output stream selects a stored stream for method 1 and `java.util.zip.Deflater(level, true)` for method 2. Thus directory/empty-file entries are STORE, while non-empty file entries use raw DEFLATE at level 2 (`FASTER`).

For each file, the ZipEngine copies `File.lastModified()` into the per-entry parameter timestamp. The timestamp converter uses `Calendar.getInstance()`, so DOS date/time fields are derived in the device's local timezone; it also carries the sub-two-second millisecond remainder in its internal packed value. The writer sets the ZIP UTF-8 filename flag when its charset is null or UTF-8; the native ZipFile constructor leaves the charset unset, and the byte encoder explicitly falls back to `Charset.forName("UTF-8")`. Filename bytes are therefore UTF-8 and the EFS UTF-8 flag is set. It also writes platform file attributes: on Android's Linux runtime it follows the POSIX permission path. Its local-header updater has explicit ZIP64 handling when an uncompressed or compressed size reaches the 32-bit `0xffffffff` limit.

The default ZipParameters object also enables overwrite of existing archive entries (`Ln4a.o=true`): if an entry name already exists, the ZipEngine removes the prior entry before writing the new one. This matters for duplicate input paths but not normally for a fresh temporary archive.

The folder task uses `includeRootFolder=true` by default. When the native RNZipArchive worker receives the recording directory as its source, it enumerates that directory and passes each child directory separately to `addFolder`; the archive then contains child folder names but not a wrapper directory named after the recording's UTC folder component. Empty child directories are retained as directory entries. Directory entry names end in `/`; file and directory paths are made relative to the configured canonical root, and Windows backslashes are replaced with `/`.

### Progress semantics

`updateProgress(completed, total, filePath)` computes `min(completed / total, 1.0)`, logs the value as a percentage, and emits 

- event: `zipArchiveProgressEvent`;
- payload: `{ filePath: destinationPath, progress: fraction }`.

The payload's `progress` is a fraction from 0 to 1, not a 0–100 percentage. For directory inputs, the denominator is the sum of immediate child counts; a nested directory is counted as one top-level item even though `addFolder` may recursively add many files. Progress is therefore item-count based and coarse, not byte-based.

### 1.71 / 1.72 comparison

The extraction retains 35 ZIP-related/dependency Smali classes for each APK. After removing `.source` R8 map IDs and `.line` metadata:
- 32 of 35 class bodies are byte-identical between 1.71 and 1.72;
- `ta4.smali` has identical method bodies and differs only in the obfuscated interface descriptor it implements (`Lpx7;` vs. `Lqx7;`);
- `nn.smali` and `wo1.smali` differ because they are native-module registration/provider tables; both still register `RNZipArchive` and instantiate `com.rnziparchive.RNZipArchiveModule`.

The ZIP module, ZIP worker, ZipFile/ZipParameters/ZipEngine dependencies, folder enumeration, compression implementation, filename encoding and archive writer are therefore unchanged across the two APK versions.

### Retained evidence

- [1.71 native ZIP Smali trace](original-apk-1.71/native-zip-smali-trace.txt)
- [1.72 native ZIP Smali trace](original-apk-1.72/native-zip-smali-trace.txt)
- [APK extraction workflow](../.github/workflows/extract-native-acquisition.yml)

The current trace retains 35 ZIP-related and directly referenced obfuscated dependency classes per APK, including the ZipFile, ZipParameters, CompressionLevel, ZipEngine, recursive folder enumerator, output stream and filename encoder. The extraction workflow commits the trace files and uploads the raw matched Smali as an Actions artifact.

## 8. Behavioural pseudocode

The following pseudocode is a reconstruction of the wrapper and native worker control flow. Obfuscated parameter fields are named only where their behaviour is proven.

```javascript
async function zip(source, destination, compressionLevel = DEFAULT_COMPRESSION) {
  const native = TurboModuleRegistry.get("RNZipArchive")
             ?? NativeModules.RNZipArchive;
  const target = normalizeFilePath(destination);

  if (Array.isArray(source)) {
    const files = source.map(normalizeFilePath);
    return native.zipFiles(files, target, compressionLevel);
  }

  return native.zipFolder(normalizeFilePath(source), target, compressionLevel);
}
```

```java
void zipFolder(String source, String destination, double level, Promise promise) {
    List<String> sources = new ArrayList<>();
    sources.add(source);
    ZipParameters params = new ZipParameters();
    params.compressionMethod = DEFLATE; // obfuscated field Ln4a.a = 2
    params.compressionLevel = mapLevel(level);
    processZip(sources, destination, params, /* password */ null, promise);
}

void zipWorker(List<String> sources, String destination, ZipParameters params) {
    ZipFile zip = new ZipFile(destination);  // no password on ordinary route
    int total = 0;
    int completed = 0;

    emitProgress(destination, 0, 100);

    for (String source : sources) {
        File input = new File(source);
        if (!input.exists()) throw new RNZipArchiveError("File or folder does not exist");

        if (input.isDirectory()) {
            File[] children = input.listFiles();
            if (children == null) children = new File[0];
            total += children.length;

            for (File child : children) {
                if (child.isDirectory()) zip.addFolder(child, params);
                else zip.addFile(child, params);

                completed++;
                emitProgress(destination, completed, total);
            }
        } else {
            total++;
            zip.addFile(input, params);
            completed++;
            emitProgress(destination, completed, total);
        }
    }

    zip.close();
    emitProgress(destination, 1, 1);
    resolvePromise(destination);
}
```

This reconstruction describes the visible module/worker contract. The exact ZipParameters field meanings, nested folder traversal and file filtering depend on the obfuscated dependency tasks currently being extracted.

## 9. Current proven contract vs. unresolved behaviour

**Proven statically:**
- native module class/package and registration;
- JS wrapper dispatch and `file://` normalization;
- native folder/file source handling;
- compression input 2 maps to native enum field `Lha1.d`;
- ordinary export uses a null password;
- native work runs on a background thread;
- top-level directory children are added individually, with no explicit hidden-file filter or sort in the worker;
- progress payload is a 0–1 fraction and is based on top-level item count.

**Still open:**
- exact archive entry names and whether directory entries are emitted;
- file timestamps, attributes, ZIP64 behaviour and compression method flags;
- runtime confirmation of the process working directory used to resolve the relative `.zip.tmp` destination and the captured move-source path;
- final temp-file rename/cleanup and collision handling;
- whether the export UI subscribes to progress events;
- runtime fixture confirmation for timestamps, UTF-8 names, hidden files, symlinks and empty directories.

Static ZIP internals are now traced against the matched DEX/Smali implementation. Preserve the documented behaviour in the native rewrite, but do not claim byte-for-byte output equivalence until original-app runtime fixtures confirm timestamps, entry ordering and relative temporary-path resolution.
