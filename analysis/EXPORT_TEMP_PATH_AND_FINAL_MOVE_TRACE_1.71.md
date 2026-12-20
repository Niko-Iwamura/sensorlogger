# Export temporary path and final move trace — Sensor Logger 1.71

**Status:** static source/destination flow recovered; relative-path base and existing-file collision behaviour still require an original-app runtime fixture.  
**Evidence:** reconstructed Hermes pseudo-source in `analysis/CONTINUED_CATALOGUE_NETWORK_TRACE.md`; raw Hermes assembly in `analysis/original-apk-1.71/export-hasm-closure-trace.txt`; native ZIP trace in `analysis/original-apk-1.71/native-zip-smali-trace.txt`.

> Pseudo-source line labels (for example 1059906) are not raw HBC byte offsets. Raw assembly function IDs and offsets are listed separately below. The raw Hermes assembly is used to confirm call arity and closure/environment loads; it is not unobfuscated original JavaScript.

## 1. Per-recording source and temporary suffix

The per-recording export worker constructs the source folder from the React Native document directory and the recording's stored path:

```javascript
sourceFolder = DocumentDirectoryPath + "/" + recording.path;
temporarySuffix = extension + ".tmp";
```

Evidence:
- reconstructed pseudo-source 1059906–1059915;
- raw Hermes function #39519, bytecode offsets 0x0019b–0x001d2;
- the worker stores the source folder and temporary suffix in captured environment slots 3 and 4.

For the traced ZIP route, `extension` is `.zip`, so the second value supplied to the ZIP wrapper is `.zip.tmp`.

## 2. ZIP call and native path handling

The export generator invokes the ZIP wrapper with two captured path values and compression level 2:

- pseudo-source 1060132–1060136;
- raw Hermes generator function #39938, bytecode around 0x00239–0x00255;
- the call loads captured environment slots 3 and 4 and passes the numeric compression-level argument 2.

The JS ZIP wrapper's `normalizeFilePath` helper strips a leading `file://` prefix. It does not prepend `DocumentDirectoryPath` or join a relative destination to the source folder. The wrapper then dispatches to the native `RNZipArchive.zipFolder`/ `zipFiles` methods.

The native path is also direct:
- `RNZipArchiveModule.processZip` forwards the destination string to the ZIP worker;
- the native worker constructs a `java.io.File` from the destination string;
- no `DocumentDirectoryPath` prefix or source-folder join is added in the traced native path.

**Important unresolved path dependency:** at the JS/native boundary, the ZIP destination appears as the relative suffix `.zip.tmp`, not a visibly absolute path. Java's `File(String)` resolves relative paths against the process working directory. The APK trace does not establish that working directory. Therefore do not silently rewrite this as `DocumentDirectoryPath + "/.zip.tmp"` in the native implementation without an original-device fixture. If the original process working directory is the document directory, the resulting file would be `<DocumentDirectoryPath>/.zip.tmp`; that is a conditional interpretation, not a proven absolute path.

## 3. Final output path

The worker calls `makePath` with the six formal arguments:
1. `record.path` (the UTC folder-name component);
2. `record.title`;
3. `record.date`;
4. selected filename-preset sequence;
5. unique device ID;
6. aggregation configuration.

The leading zero in the raw Hermes `Call` operand list is the `this` receiver, not an additional JavaScript argument. The helper's result is extended by the selected extension:

```javascript
finalPath = makePath(
  recording.path,
  recording.title,
  recording.date,
  sequence,
  deviceId,
  aggregation
) + extension;
```

For the traced preset `RECORDING_NAME-DATETIME_UTC_FORMATTED`, this reconstructs:

```text
<DocumentDirectoryPath>/<sanitized-title>-<recording.path>.zip
```

The worker calls `fs.exists(finalPath)` at pseudo-source 1060469–1060473 and returns the result to its caller. The existence check itself does not show a unique-suffix generator.

## 4. Final move

After format-specific export work, the generator compares two captured path values. When the equality guard succeeds, it calls:

```javascript
await fs.mv(capturedSlot4, capturedSlot1);
```

Evidence:
- pseudo-source 1060201–1060217;
- raw Hermes generator function #39938, bytecode around 0x0035d–0x00384.

The move call's argument order is source first (captured slot 4), destination second (captured slot 1). The slot values are supplied by the surrounding closure environment; the filename producer establishes the final path in the worker, while the temp-path producer establishes the temporary output suffix. The exact absolute-path resolution of the temp source remains the unresolved point described above.

The move is conditional: the worker compares captured slot 2 with captured slot 4 and only enters the move branch when those values are equal. When the comparison does not match, that branch returns without calling `fs.mv`.

## 5. Cleanup and queue semantics

The worker calls `safeUnlink` on a captured temporary path in its cleanup path (pseudo-source 1059887–1059889), and another `safeUnlink` call is present in the error/cleanup branch around 1060425–1060429. These are cleanup paths, not evidence of an automatic filename suffix strategy.

The shared `queueExportTask`/ `processQueue` helper serializes actual export tasks. This is relevant because the traced temporary suffix is shared-looking (`.zip.tmp`): queued jobs are not written concurrently by this helper. Preserve the serialized worker contract in a native implementation.

## 6. What is proven and what is not

**Proven statically:**
- source folder expression: `DocumentDirectoryPath + "/" + recording.path`;
- temporary suffix expression: `extension + ".tmp"` (ZIP route: `.zip.tmp`);
- ZIP wrapper receives the captured source/destination values and compression level 2;
- wrapper strips `file://` but does not add a base directory;
- native ZIP worker creates a `File` from the supplied destination string without a visible base-directory join;
- final path expression: `makePath(...six arguments...) + extension`;
- `fs.exists(finalPath)` is called;
- finalization calls `fs.mv(source, destination)` using captured slot 4 then slot 1 under an equality guard;
- safe-unlink cleanup and serialized export queue are present.

**Not proven without runtime validation:**
- the process working directory used to resolve `.zip.tmp` on the original device;
- whether the temp path resolves to the document directory or another directory;
- the exact relationship between the temp suffix and the captured absolute move-source path;
- what happens when `finalPath` already exists (overwrite, failure, pre-delete, or caller-level handling);
- whether a failed move leaves a temp artifact;
- byte-for-byte path behaviour on Android versions and storage configurations.

## 7. Required fixture before native parity is frozen

On the original APK, export one recording as ZIP and capture:
1. `RNFS.DocumentDirectoryPath` (or equivalent path);
2. process working directory;
3. the actual destination passed into `RNZipArchive.zipFolder`;
4. the resulting temporary file's absolute path;
5. the source/destination passed to `fs.mv`;
6. behaviour when the final output already exists;
7. cleanup after an injected ZIP failure.

Until that fixture exists, the native implementation should keep the temporary-path resolution as an explicit compatibility parameter rather than silently assuming an absolute location.
