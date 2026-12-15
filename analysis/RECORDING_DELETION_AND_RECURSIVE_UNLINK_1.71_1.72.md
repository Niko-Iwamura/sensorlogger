# Recording deletion and recursive filesystem cleanup — 1.71 / 1.72

**Status:** static delete path and native recursive unlink semantics recovered; no runtime validation.  
**Evidence:** Hermes pseudo-source and DEX code-item analysis of ReactNativeBlobUtil.unlink / l37.a(File).  
**Version comparison:** normalized native method bodies are identical between 1.71 and 1.72.

## 1. User-visible delete path

The Records details delete path:

1. Finds the current recording in the catalogue by path.
2. If backup is enabled and the record is missing or not marked backed up, shows the unbacked-data warning.
3. Shows the destructive confirmation.
4. On confirmation, derives a base path from the captured recordings root plus recording.path.
5. Schedules cleanup of each known export-format variant, then the base recording directory.
6. Dispatches removeRecordings without waiting for all cleanup promises.

HBC anchors:
- Records delete confirmation/backup warning: 1.71 pseudo-source lines 1064351–1064456; 1.72 lines 1066229–1066334.
- The generic deletePaths wrapper using the same cleanup callback: 1.71 lines 1065245–1065257; 1.72 lines 1067123–1067135.
- safeUnlink: 1.71 lines 617247 onward; 1.72 lines 617449 onward.

## 2. JavaScript deletion scheduling

The Records delete callback creates a one-element path array for the selected recording and runs it through fn#28246 (1.71) / fn#28277 (1.72). The same callback is reused by the generic deletePaths wrapper.

The callback derives a base path from the captured recordings root plus recording.path, then calls safeUnlink for each suffix:
- 1.71: .json, .zip, .csv, .xlsx, .kml, .sqlite
- 1.72: the same list plus PARQUET_FORMAT (.parquet.zip)

It finally calls safeUnlink for the base recording path itself. Thus deletion attempts both the known exported-file variants derived from the record path and the recording directory.

safeUnlink first checks fs.exists(path) and only then calls fs.unlink(path). Neither the extension loop nor the outer forEach awaits these asynchronous operations. The catalogue reducer is dispatched without waiting for filesystem cleanup promises to settle.

Consequences:

- a record can disappear from the Records list before its directory and export variants have finished deleting;
- the delete UI does not receive a joined success/failure result for all file removals through this path;
- a failed or delayed unlink can leave orphaned directory contents or export variants after the catalogue entry is removed;
- the export suffix list is a set of cleanup candidates, not proof that each artifact exists or that deletion succeeds.

The 1.72 list adds .parquet.zip; 1.71 predates the Parquet export branch.

## 3. Native recursive unlink implementation

ReactNativeBlobUtil.unlink(path, callback) constructs a java.io.File from the supplied path and delegates to l37.a(File). The native wrapper catches thrown exceptions and calls the callback with the localized error message; otherwise it invokes the success callback.

The helper l37.a(File) is recursive:

    deleteRecursively(file):
        if file.isDirectory():
            children = file.listFiles()
            if children == null:
                throw NullPointerException(
                    "Received null trying to list files of directory ..."
                )
            for child in children:
                deleteRecursively(child)

        if !file.delete():
            log("Failed to delete ...")
        return

Important semantics:

- directories are traversed recursively, children before parent;
- files and directories are deleted with java.io.File.delete();
- listFiles()==null throws, which reaches the native error callback;
- File.delete()==false only logs; it does not throw or propagate a failure result;
- consequently, a partial deletion can still be reported as success to the JS callback;
- the helper does not aggregate child delete results;
- it does not canonicalize paths or explicitly reject symlinks. Java File.isDirectory/listFiles follow directory symlinks, so symlink behaviour should be considered in a hardened rebuild.

The recursive operation is not a single atomic filesystem transaction.

## 4. What is removed

The base recording path is recursively removed, including its descendants:

- per-source CSV streams;
- Metadata.csv and recording-local metadata/sidecars;
- Camera/ photo media;
- Audio/ media;
- any additional nested files inside the recording folder.

The delete callback also attempts the known export variants derived from the recording path: .json, .zip, .csv, .xlsx, .kml and .sqlite; 1.72 adds .parquet.zip. These are separate cleanup candidates, not a blanket deletion of the entire documents/export directory. Unrelated exports are not targeted.

The backup warning is based on catalogue backup state. The local delete helper does not delete remote/backup copies; it only schedules local path cleanup.

## 5. DEX evidence anchors

Offsets are byte offsets in classes.dex:

| Class / method | 1.71 code offset | 1.72 code offset | Code units |
|---|---:|---:|---:|
| ReactNativeBlobUtil.unlink(String,Callback) | 0x5faff0 | 0x5faff0 | 43 |
| l37.a(File) | 0x4becdc | 0x4becdc | 62 |

The normalized instruction streams and referenced symbols match between versions.

## 6. Kotlin rebuild contract

For strict local parity, deleting a recording should recursively remove its root directory and nested local media/metadata, and attempt the original known export variants derived from that recording path (.json, .zip, .csv, .xlsx, .kml, .sqlite; plus .parquet.zip in 1.72). Unrelated exports and remote/backup copies should remain untouched.

Do not reproduce the original failure semantics blindly:

- await all filesystem deletion jobs before removing the catalogue entry;
- report partial failures explicitly;
- do not treat File.delete()==false as success;
- do not allow symlink traversal outside the recording root;
- preserve the backup warning independently of local deletion;
- make repeated delete requests idempotent and safe under concurrent UI actions.

These are recommended correctness improvements over the static original behaviour, not claims about the original runtime.

## 7. Runtime fixtures still required

- delete a record with only CSV files;
- delete a record containing Camera/ and Audio/ directories;
- delete a record containing arbitrary nested sidecars;
- delete several records with one missing/unreadable path;
- force listFiles()==null and File.delete()==false;
- delete while a writer or media finalizer still has an open handle;
- delete while a record is selected in bulk mode;
- verify the listed export variants are removed and unrelated exports/backup copies remain untouched;
- verify catalogue removal timing against actual filesystem completion.

