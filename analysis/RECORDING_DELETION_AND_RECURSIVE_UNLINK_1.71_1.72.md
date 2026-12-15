# Recording deletion and recursive filesystem cleanup — 1.71 / 1.72

**Status:** static delete path and native recursive unlink semantics recovered; no runtime validation.  
**Evidence:** Hermes pseudo-source and DEX code-item analysis of ReactNativeBlobUtil.unlink / l37.a(File).  
**Version comparison:** normalized native method bodies are identical between 1.71 and 1.72.

## 1. User-visible delete path

The Records bulk-delete path:

1. Maps selected UI indexes back to recording objects.
2. Checks whether any selected recording is not backed up while the backup warning is enabled.
3. Shows the destructive confirmation.
4. On confirmation, maps each selected record to its path and calls deletePaths(paths).

HBC anchors:
- deletePaths helper: 1.71 pseudo-source lines 1065245–1065257; 1.72 lines 1067123–1067135.
- backup warning condition: 1.71 pseudo-source lines 1155980–1156091; 1.72 lines 1157891–1157931.
- selection-to-path mapping and destructive Alert callback: 1.71 pseudo-source around 1156030–1156100; 1.72 lines 1157940–1158010.

The path list contains recording.path only. The delete helper does not enumerate export output paths or pass separate Audio/Camera paths.

## 2. JavaScript deletion scheduling

Recovered deletePaths logic:

    deletePaths(paths):
        paths.forEach(async path => {
            await fs.unlink(path)
        })
        removeRecordings(paths)

The callback is asynchronous, but Array.forEach does not await its returned promises. The catalogue removal is therefore initiated immediately after scheduling the filesystem deletions; it is not gated on all unlink operations succeeding.

Consequences:

- the record can disappear from the catalogue before its directory has finished deleting;
- a rejected unlink promise is not collected by a Promise.all and may become an unhandled rejection;
- there is no all-path atomicity or rollback;
- one failed path does not prevent catalogue removal from being requested.

The native unlink wrapper returns a callback result, but the caller's forEach does not aggregate or await those results.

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

The only filesystem root passed from the Records delete action is each selected recording.path. Recursive unlink therefore removes that recording directory and its descendants, including any files/subdirectories stored inside it, such as:

- per-source CSV streams;
- Metadata.csv and recording-local metadata/sidecars;
- Camera/ photo media;
- Audio/ media;
- any additional nested files inside the recording folder.

The delete path does not pass the separate documents/export directory or individual exported files. Exports outside recording.path are not removed by this action.

A backup warning is shown based on backup state, but the local delete helper itself only receives recording paths. Do not infer that the remote/backup copy is deleted.

## 5. DEX evidence anchors

Offsets are byte offsets in classes.dex:

| Class / method | 1.71 code offset | 1.72 code offset | Code units |
|---|---:|---:|---:|
| ReactNativeBlobUtil.unlink(String,Callback) | 0x5faff0 | 0x5faff0 | 43 |
| l37.a(File) | 0x4becdc | 0x4becdc | 62 |

The normalized instruction streams and referenced symbols match between versions.

## 6. Kotlin rebuild contract

For strict local parity, deleting a recording should target its root recording directory and recursively remove all nested local media/metadata. Exported files outside that directory should remain untouched.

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
- verify exported files and backup copies remain untouched;
- verify catalogue removal timing against actual filesystem completion.

