# Recording file writer and persistence semantics — 1.71 / 1.72

**Analysis status:** core write/open/close semantics recovered statically; crash durability and failure recovery remain unvalidated.  
**Branch:** inspect-original-apks  
**Evidence run:** [Actions run 49648442444](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/49648442444)  
**Evidence artifact:** sensorlogger-1.72-export-analysis, artifact ID 16931404677.

This report traces the live per-sensor CSV writer and distinguishes it from metadata replacement, create-only sidecar files and export writers. It builds on [CHECKPOINT_SEGMENT_STOP_LIFECYCLE_1.72.md](CHECKPOINT_SEGMENT_STOP_LIFECYCLE_1.72.md).

Static APK evidence does not establish power-loss durability or actual filesystem behaviour under failure.

## 1. Three write paths — do not conflate them

| Path | JS/HBC entry | Native implementation | Open behaviour |
|---|---|---|---|
| Live per-sensor CSV stream | createStreamWriter | ReactNativeBlobUtil.writeStream / writeChunk / closeStream | Explicit append=false for normal file paths; truncates existing file at that path |
| Metadata.csv write/rewrite | writeMetadata / rewriteMetadata | ReactNativeBlobUtil.writeFile → r37 | Default append=false; writes replacement file content |
| Additional per-segment files | writePerSegmentFiles | ReactNativeBlobUtil.createFile → ss0 | Create-only: rejects when path already exists; does not append |

These are separate contracts. A rebuild should not implement all three through an ambiguous generic “write file” helper without preserving each mode.

## 2. Live CSV stream open/write/close

### JavaScript stream wrapper

HBC createStreamWriter: 930646 onward.

It calls:

    fs.writeStream(path, "utf8", false)

The third parameter is the append flag, explicitly false. The Promise resolves to a stream UUID. The returned writer wrapper exposes flush and close operations.

The app keeps JavaScript string buffers per source and sends buffer contents through the native stream writer. The stream handle is not the same thing as the JS buffer.

HBC anchors:
- createStreamWriter: 930646–931200.
- nested flush: begins 930670.
- nested close: begins 930938.
- event-to-row/buffer logic onNewData: 931297–931467.
- pending-buffer cap constant: 935213.

### Native writeStream

ReactNativeBlobUtil.writeStream — Smali 11845–12055.

For a normal filesystem path it constructs:

    new FileOutputStream(file, append)

and stores the resulting OutputStream under a generated UUID in the module's static stream map.

The same method has separate URI branches:
- bundle-assets path → AssetFileDescriptor output stream;
- content URI → ContentResolver.openOutputStream(uri);
- ordinary local path → FileOutputStream(file, append).

The live recording path calls the ordinary local-path branch with append=false. The ContentResolver branch does not receive this FileOutputStream boolean and is not the observed live-recording path.

**Result:** opening a recording stream with append=false truncates an existing file at that path. It does not resume or append to an existing CSV. If the rebuild intends crash-resume, that must be a deliberate new design with explicit validation; it is not the observed original stream mode.

### Native writeChunk

ReactNativeBlobUtil.writeChunk — Smali 10798–10888.

1. Looks up the writer object by UUID in the static map.
2. If no entry exists, invokes the callback with an empty argument array and returns.
3. Encodes the input string using the stream's stored encoding.
4. Calls OutputStream.write(byte[]) directly.
5. Invokes the callback; exceptions are converted to callback error data.

The write call does not issue FileDescriptor.sync(), FileChannel.force() or a separate explicit durability operation.

### writeChunk error and stale/missing-handle semantics

ReactNativeBlobUtil.writeChunk (Smali 10798–10888) has two different callback outcomes:

- Normal write: callback invoked with an empty argument array.
- No stream UUID found in the global stream map: callback is also invoked with an empty argument array and returns without writing.
- OutputStream.write exception: callback invoked with a single argument containing Throwable.getLocalizedMessage().

If the JS promise wrapper interprets the first callback argument as an error (the standard callback contract used by this wrapper), the missing-UUID case appears successful even though no bytes were written. Combined with closeStream removing the UUID before closing the OutputStream, a write that races after registry removal can become a successful-looking no-op. That is a static race/failure path; actual occurrence requires runtime concurrency tests.

The JS flush generator moves the per-source pending string to an empty string before awaiting the native stream write (HBC Function #37533 at 0x008e8fe6; pseudo-source 930848–930868). No restoration of the pre-write string is visible. The lower-level stream.write Promise rejects when writeChunk returns an error, but the enclosing flush generator catches this asynchronous failure, calls captureException and completes its handled-error path (HBC catch target 0x02be; pseudo-source case 268 around 930767–930778). onNewData invokes flush() without awaiting it (HBC Function #27379 at 0x0077b390; pseudo-source 931297–931467). Thus the failure is reported through exception capture rather than propagated as a rejected onNewData call, but the drained batch is still not restored. See [STREAM_OPEN_READINESS_AND_FAILURE_1.72.md](STREAM_OPEN_READINESS_AND_FAILURE_1.72.md).

### Native closeStream

ReactNativeBlobUtil.closeStream — Smali 1126–1178.

The method:
1. looks up the stream object by UUID;
2. extracts its OutputStream;
3. removes the UUID from the static map;
4. calls OutputStream.close();
5. invokes the callback.

Notable failure property: map removal happens before OutputStream.close(). If close throws, the UUID has already been removed, so a second close by the same ID cannot retrieve that handle through the map. This is a static control-flow observation; whether a particular filesystem/device produces such a close failure is a runtime question.

### Pseudocode contract

    openRecordingCsv(path):
        streamId = await writeStream(path, encoding="utf8", append=false)
        return StreamWriter(streamId)

    flush(writer, pendingString):
        if pendingString is not empty:
            await writeChunk(writer.streamId, pendingString)
            pendingString = ""

    close(writer):
        await flush(writer, writer.pendingString)
        await closeStream(writer.streamId)

The caller's responsibility to flush its JS string buffer before close is important. Native closeStream only closes the native OutputStream; it does not know about the JS-side string buffer.

## 3. CSV row construction, per-source buffers and drop limit

HBC onNewData: 931297–931467.

For a configured source:

- The first event establishes the column keys from its values object.
- The CSV header contains time, seconds_elapsed and those value keys.
- The event becomes a row containing event time, elapsed seconds and the source values.
- Missing/undefined/null value entries are emitted as empty columns in the row builder.
- A newline terminates header and rows.
- Buffers are maintained per source; one busy sensor does not share the same CSV string buffer with every other sensor.

Flush timing:
- The first source event initializes the header/row buffer and sets an immediate flush path.
- Later, the source's flush threshold is based on the last flushed/threshold event time plus 1,000,000,000 ns.
- The comparison is strict: the event time must be greater than the threshold; equality does not satisfy it.
- When the threshold is crossed, the associated stream wrapper's flush method is called.
- The actual native stream write occurs through writeChunk.

### 50 MiB pending-buffer safety limit

HBC initialization at line 935213 sets the cap to 52,428,800 bytes (50 MiB).

When appending the next row would make the pending source buffer reach/exceed the cap:
- a warning is recorded: “Buffer for <source> exceeded 50MB safety limit, dropping data”;
- a per-source drop flag is set;
- that row is not appended;
- later rows for that source are also dropped for the rest of the recording.

This is a cap on the pending in-memory JS buffer, **not** a maximum total CSV file size. Flushing does not clear the permanent drop flag. The other sensor writers can continue.

**Rebuild policy:** this 50 MiB threshold and permanent per-source drop flag are original-app behavior, not a rebuild requirement. Do not reproduce a fixed source quota or silently disable one sensor for the rest of the session. Use resource-aware bounded buffering, prompt persistence, backpressure or disk-backed staging; if actual memory/storage/throughput limits are exceeded, surface an explicit incomplete/failure state and preserve all data already accepted.

## 4. Metadata.csv: replacement write, not live stream

HBC:
- writeMetadata: 932556–932642.
- rewriteMetadata: begins 932643.

writeMetadata builds a Metadata.csv document with schema version 3 and fields including device name, recording epoch time, recording time, timezone, platform, app version, device ID, enabled sensor names, sample-rate values, standardisation and platform version.

It calls:

    fs.writeFile(metadataPath, metadataText, "utf8")

The app does not pass append=true. The wrapper's default append argument is false.

Native ReactNativeBlobUtil.writeFile schedules the operation on its worker pool and delegates to r37. The ordinary string/byte path in r37 constructs FileOutputStream(file, append), writes the byte array, obtains the byte count, and closes the stream.

Smali anchors:
- ReactNativeBlobUtil.writeFile dispatch: ReactNativeBlobUtil.smali around 10956 onward.
- r37.run: r37.smali 694 onward.
- parent-directory creation: r37.smali 776 onward.
- createNewFile for absent destination: r37.smali 848 onward.
- byte write: r37.smali 1174–1194.
- error close path: r37.smali around 1220.

Therefore Metadata.csv is rewritten/truncated rather than appended. The companion rewriteMetadata function reuses the saved metadata inputs and regenerates the same path.

## 4A. Metadata.csv v3 exact field composition and recording-time naming

The Hermes recorder code reconstructs the exact header and row field order. The corresponding 1.71 and 1.72 pseudo-source locations are:

| Operation | 1.71 pseudo-source | 1.72 pseudo-source |
|---|---:|---:|
| getRecordingMeta | 930434 onward | 931235 onward |
| onNewData | 930496 onward | 931297 onward |
| makeCurFileDir | 930724 onward | 931525 onward |
| writeMetadata | 931755 onward | 932556 onward |
| rewriteMetadata | 931842 onward | 932643 onward |

### Recording directory name

makeCurFileDir(date) builds the directory component from UTC date fields, not locale-formatted local time:

    YYYY-MM-DD_HH-MM-SS

It uses getUTCFullYear(), getUTCMonth()+1, getUTCDate(), getUTCHours(), getUTCMinutes() and getUTCSeconds(), padding every component to two digits except the four-digit year. It then creates the directory under the configured recordings root. Milliseconds are not included in the directory name.

The live recorder state exposes this value as curFileDir. getRecordingMeta returns:
- path = curFileDir;
- duration = Date.now() - start.getTime();
- date = start.toISOString().

Thus the directory component is a UTC second-resolution name, while the metadata epoch field below is a millisecond value. Two recording starts that map to the same second can collide at the directory-creation step; the mkdir failure path logs a warning containing the directory, start ISO time and error. The code does not add a random suffix in the shown formatter.

### Exact Metadata.csv header and row

The header is exactly:

```csv
version,device name,recording epoch time,recording time,recording timezone,platform,appVersion,device id,sensors,sampleRateMs,standardisation,platform version
```

The single metadata row starts with schema version 3 and then supplies these values in this exact order:

| Column | Value source / transformation |
|---|---|
| version | literal `3` |
| device name | `modelName`, with every comma replaced by hyphen |
| recording epoch time | recording-start Date.getTime(), integer milliseconds since Unix epoch |
| recording time | `curFileDir`, the UTC `YYYY-MM-DD_HH-MM-SS` directory component |
| recording timezone | `Intl.DateTimeFormat().resolvedOptions().timeZone` at metadata write/rewrite time |
| platform | literal `android` |
| appVersion | Expo/native `nativeApplicationVersion` |
| device id | `writeMetadata` first argument, cached for rewrite |
| sensors | enabled sensor names in descriptor order, joined with `|` |
| sampleRateMs | corresponding `sampleFrequencyMs` values in descriptor order, joined with `|` |
| standardisation | `writeMetadata` third argument, cached for rewrite |
| platform version | `Platform.Version` |

The data row is concatenated with literal commas and no CSV quoting/escaping routine, and no final newline is appended after the platform-version value. Only the device model has an explicit comma replacement. The source names and sample-frequency arrays preserve their input order; the two arrays are independently joined with `|`.

### Rewrite semantics

rewriteMetadata reuses the originally supplied device ID, enabled-sensor descriptor array and standardisation value, but reconstructs the row and calls fs.writeFile on the same Metadata.csv path. It recomputes:
- recording-start epoch milliseconds from the retained start Date (the start itself is not replaced);
- the timezone from the current Intl runtime settings;
- device model, native application version and Platform.Version from their captured app/runtime objects.

The writeFile call uses the native wrapper's default append=false, so Metadata.csv is replaced, not appended. Native r37 opens the ordinary string path with FileOutputStream(file, false), writes the UTF-8 bytes and closes the stream. Parent-directory creation is part of r37's ordinary path handling. The HBC writeMetadata and rewriteMetadata functions call fs.writeFile but do not await it or return its Promise (both return undefined after starting the call). A metadata write failure therefore is not propagated through those helper return values to their caller; runtime handling of the resulting rejected Promise remains to be tested.

### Parity and fixture implications

- Preserve the exact 12-column header, field order, schema version 3, units and separators.
- Preserve the UTC folder format independently of the recording-start epoch field.
- Do not convert the epoch field to seconds or ISO text.
- A rebuild should use proper CSV escaping for untrusted metadata values rather than copying the original's raw comma concatenation; document this as a deliberate robustness improvement if exact byte parity is not required.
- Add fixtures for timezone change between initial write and rewrite, model names containing commas/newlines, standardisation values, empty sensor lists, and two starts within the same UTC second.

## 5. createFile: create-only sidecar path

HBC writePerSegmentFiles: 1.71 1441680–1441711; 1.72 1443656–1443687.

It maps a list of {name, content} descriptors to:

    fs.createFile(currentRecordingDirectory + "/" + name, content, "utf8")

and awaits Promise.all.

The native bridge dispatches to the generic ss0 Runnable with mode 5:
- ReactNativeBlobUtil.createFile(String,String,String,Promise) is at ReactNativeBlobUtil.smali:2555–2601; it constructs ss0 with mode 5 and submits it to the thread pool.
- ss0.run() mode-5 branch is at ss0.smali:1212–1455 in the retained 1.72 file; the corresponding 1.71 method body is normalized-identical apart from the generated R8 source line.
- Both paths first call File.createNewFile(), but the two modes handle its Boolean return differently.
- **Ordinary string-data path (the app's writePerSegmentFiles caller):** if createNewFile() returns false, rejects with EEXIST. If it succeeds, the code opens FileOutputStream(file), converts the supplied string through x37.e(encoding), writes the byte array and resolves. There is no explicit OutputStream.close(), flush() or sync() before resolve in this branch.
- **URI-copy path:** the code branches on encoding/mode=="uri" before checking the createNewFile() Boolean. If the source URI file exists, it opens FileInputStream and FileOutputStream, copies in 0x2800-byte (10 KiB) chunks, and closes both streams. If the destination already existed, the false createNewFile() result is ignored in this URI branch and FileOutputStream(file) opens it for overwrite/truncation. A missing source rejects with ENOENT.
- The ordinary string-data path does not create missing parent directories; File.createNewFile() throws when the parent path is absent.
- x37.e supports ascii, base64 and utf8 conversion. The recording sidecar caller passes utf8.

This distinction matters: the app's sidecar caller passes an ordinary UTF-8 string, so its relevant behaviour is create-only with EEXIST on a collision. The URI-copy overload has different collision semantics and must not be generalized from the string branch. The string-data path has a potential native resource-lifetime problem because the stream is not explicitly closed; static evidence does not establish how long the descriptor remains open or whether bytes are immediately visible after resolution.

### DEX / Smali anchors

| Class / method | 1.71 offset | 1.72 offset | Code units / source |
|---|---:|---:|---|
| ReactNativeBlobUtil.createFile | 0x5fa28c | 0x5fa28c | 21; Smali lines 2555–2601 |
| ss0.run | 0x25f260 | 0x25f260 | 1,252; Smali lines 1212–1455 for mode 5 |
| x37.d(path resolver) | 0x4c2184 | 0x4c2184 | 437 |
| x37.e(encoding conversion) | 0x4c20ec | 0x4c20ec | 67 |

Mode-specific source anchors in ss0.smali (1.72; same body in 1.71):
- createNewFile and Boolean capture: 1212–1225;
- URI mode check and source path validation: 1226–1311;
- URI FileInputStream/FileOutputStream copy and close: 1312–1379;
- ordinary branch EEXIST rejection: 1381–1427;
- ordinary string FileOutputStream, encoding conversion and write, with no close: 1429–1455.

The normal string-data branch is a potential native resource leak. Static code establishes that no explicit close occurs on that path; runtime testing is still needed to determine descriptor lifetime, buffered/visible bytes and practical impact.

Do not use createFile for a path that needs update/append semantics.

### 1.71 versus 1.72 native createFile helpers

The retained native helper classes ReactNativeBlobUtil, ss0, x37 and l37 were compared after removing the generated R8 source identifier. Their remaining Smali is identical between 1.71 and 1.72. The branch-specific createFile collision and stream-closing behaviour described above therefore applies to both versions.

## 6. Checkpoint, segment rotation and stop interaction

The previously recovered checkpoint contract remains:

- checkpointRecording (HBC 933604 onward) iterates active writer entries, closes them and clears the active writer map entries.
- It then reopens source writers for the current output directory, producing a boundary between the prior and next segment's CSV files.
- splitRecording awaits the checkpoint before incrementing the segment counter, choosing the next segment directory/title and updating associated tags/metadata/catalogue state.
- stopRecording closes the active writer entries and clears them; stop is asynchronous and aggregates close operations.

The per-segment sidecar helper writePerSegmentFiles is separate from sensor CSV streams.

An interrupted-recording recovery pass reconstructs catalogue entries from orphaned recording directories; it is not proof of partial CSV repair, row truncation repair or file resumption. See [FILENAME_AND_INTERRUPTED_RECOVERY_1.71_1.72.md](FILENAME_AND_INTERRUPTED_RECOVERY_1.71_1.72.md).

### Confirmed event-loss window during checkpoint and stop

Cross-reading the writer-map mutations with the recorder's event callback exposes a concrete race:

1. checkpointRecording maps over enabledSensors.
2. For each sensor it sets that source's writer-map entry to undefined **before** awaiting the old writer's close.
3. It then creates/opens a new stream and stores the new handle only after that await completes.
4. onNewData resolves the event's source name, reads the source's writer-map entry and immediately returns when the writer is undefined. It does not append the event to the pending CSV buffer or defer it to the next stream.

Thus, any event delivered for a source during that source's close/reopen interval is dropped by the JS callback. The other sources have independent windows because checkpoint uses Promise.all over the enabled-sensor map.

The ordinary stopRecording writer-close path has the same ordering: it enumerates writer-map keys, sets each entry to undefined, then awaits close. An event that arrives before native acquisition has fully stopped can hit the same early-return guard.

This is confirmed static control flow, not merely a theoretical race inferred from Promise.all. Runtime tests are still needed to measure whether/how often callbacks actually interleave with these windows on target Android versions.

Anchors:
- checkpointRecording outer function: HBC pseudo-source 933604–934029; per-source writer clearing occurs in its nested enabledSensors map callback.
- stopRecording writer close: HBC pseudo-source 934030 onward; nested writer-key map clears the entry before invoking close.
- onNewData early-return guard and writer-map lookup: HBC pseudo-source 931297–931467, early section around 931297–931358.

**Rebuild requirement:** don't copy this gap. Serialize segment transition against event acceptance, or temporarily divert events into a boundary buffer and assign them deterministically to the old or new segment. On stop, first stop/disable event delivery or set an explicit finalizing gate, then drain pending events and close streams. Record a segment-boundary sequence number/time so tests can prove no event vanished.

## 7. Durability and failure boundaries

The live sensor CSV path uses FileOutputStream-backed writeStream, OutputStream.write and OutputStream.close. In the traced live-stream code, there is no explicit:
- FileDescriptor.sync();
- FileChannel.force(...);
- android.system.Os.fsync(...).

This does **not** prove that data is never written to storage; it means the app code path does not request an explicit fsync-style durability barrier. A successful write callback or close callback is not evidence that the file survives sudden power loss.

Other unrelated classes in the extracted APK contain sync/force calls (for example database, loader and platform subsystems). Those calls are not on the traced live recording stream path and must not be used to claim that sensor CSV writes are fsynced.

Other unproven failure cases:
- partial write or close failure and how the JS queue reacts;
- disk full / quota exceeded while flushing;
- process death with pending JS buffers;
- process death after a native write but before metadata/catalogue update;
- segment checkpoint failing after some streams close but before others;
- a new segment path colliding with an existing file;
- native write callback returning without an active UUID;
- partial final UTF-8/CSV row after abrupt process termination.

## 8. Kotlin parity requirements

- Separate stream open modes: live CSV open/truncate, metadata replacement, and create-only sidecar.
- Make append/truncate an explicit parameter in the persistence API; do not infer it from file existence.
- Retain per-source writer handles and per-source pending buffers as separate state.
- Preserve first-event header/row behaviour, column order, null/undefined handling, elapsed-seconds formatting and strict one-second threshold if exact parity is required.
- Do not reproduce the original fixed 50 MiB pending-buffer cap or permanent source-local drop flag. Implement resource-aware buffering/backpressure/spooling and explicit failure reporting instead.
- On checkpoint, coordinate event ingestion with writer close/reopen so no event can be lost into a stale handle; runtime fixtures must test this.
- On close failure, retain enough handle/state to retry or report an unrecoverable stream error. Do not copy the original remove-before-close ordering blindly.
- Use explicit durability policy: buffered write, close, optional fsync, and atomic metadata/segment transition should be separate decisions.
- Add recovery fixtures for truncated rows, missing metadata, disk full, abrupt kill and partial segment rotation.

## 9. Runtime fixtures still open

Test against the original APK and rebuild:

1. Existing CSV path: verify stream-open truncation rather than append.
2. Header-only/empty recording and one-event recording.
3. Different per-source key orders, missing values and embedded commas/newlines.
4. Exact 1-second flush boundary and first-event immediate flush.
5. Sustained high-rate input and slow storage beyond the original 50 MiB threshold; verify backpressure/spooling or explicit incomplete failure without a permanent per-source silent drop.
6. Stop with pending JS buffer, stop during event callback and repeated stop.
7. Checkpoint with multiple source streams and segment rotation while events arrive.
8. Metadata.csv rewrite and schema version.
9. createFile collision, URI copy and string-data sidecar resource lifetime.
10. Disk-full, partial write, OutputStream.close failure, process kill and recovery.

For each test record APK hash, Android build, source settings, operation sequence, file inventory, byte size, file hash and expected-versus-observed result.

## 10. Explicit limits

- No live-device test in this report establishes fsync, persistence after sudden power loss or exact kernel page-cache timing.
- The app's 50 MiB cap is reconstructed from Hermes pseudo-source as an original behavior observation only. It is not a Kotlin parity requirement; see [DATA_INTEGRITY_VS_PRODUCT_LIMITS_1.72.md](DATA_INTEGRITY_VS_PRODUCT_LIMITS_1.72.md).
- The string-data branch of createFile has no explicit OutputStream.close in the retained Smali window; treat resource lifetime as a static concern to validate, not as a proven leak duration.
- FileOutputStream append=false truncation applies to the ordinary local filesystem branch; SAF/content-URI streams use a different ContentResolver path.


## 11. Recording deletion and interrupted-media recovery

This section follows the user-facing local delete action through the catalogue reducer and the file cleanup helper. It remains static analysis; it does not prove that every unlink succeeds on-device.

### Delete confirmation and catalogue mutation

The recording details screen's delete handler is at HBC pseudo-source 1066266–1066329:

- If backup is enabled and the selected recording is absent from the catalogue or is not marked backed up, the confirmation dialog shows the warning that deleting it permanently loses unbacked data.
- The destructive action navigates back, then invokes a callback that calls a path cleanup helper for the selected path.
- After starting the cleanup helper, it dispatches removeRecordings.
- removeRecordings itself is only a catalogue reducer: it filters recordings to retain entries whose path is not in the supplied path list (HBC 570807–570831). It does not delete files.

### Cleanup helper and asynchronous ordering

The callback is an ordinary synchronous forEach over the selected paths (HBC 1066314–1066325). Its callback is fn#28277 in the raw HBC (1.72.hasm, Function #28277, offset 0x0079ba7b). That helper iterates known export extensions (.json, .zip, .csv, .xlsx, .kml, .sqlite, plus .parquet.zip in 1.72) and invokes safeUnlink for the corresponding path variants, then invokes it for the base path.

safeUnlink (HBC 617449 onward) first checks fs.exists(path) and only then calls fs.unlink(path). The cleanup helper is not an async function and the forEach caller does not await its returned work. The catalogue reducer is therefore dispatched without waiting for the filesystem cleanup promises to settle.

Consequences:
- A recording can disappear from the Records list before its path cleanup has completed.
- The delete UI does not receive a joined success/failure result for all file removals through this path.
- A failed or delayed unlink can leave orphaned files after the catalogue entry is removed.
- Native recursive-delete semantics are now recovered: ReactNativeBlobUtil.unlink constructs a java.io.File and calls l37.a(File), which recursively traverses listFiles() children before deleting the parent. listFiles()==null throws; File.delete()==false only logs and does not propagate failure. The wrapper reports success if no exception is thrown. See [RECORDING_DELETION_AND_RECURSIVE_UNLINK_1.71_1.72.md](RECORDING_DELETION_AND_RECURSIVE_UNLINK_1.71_1.72.md) for DEX anchors and failure semantics.

The extension list is evidence of cleanup candidates, not proof that every candidate exists or that each deletion succeeds. The 1.72 list includes PARQUET_FORMAT=.parquet.zip; 1.71 predates the Parquet export branch.

### Audio recovery hook

recoverMissingRecordings checks recovered recording metadata for recordingData.audioPaths and, when present, passes that object to recoverAudio (HBC 1464277–1464292). recoverAudio reads {uri, audioPath} and calls fs.mv(uri, audioPath) (HBC 1464947–1465043). Its catch path logs "error recovering audio" (same function, around 1464976–1464980).

This is a best-effort move of a known temporary audio file to its recorded destination. It is not a general media-directory scan, file-integrity check or camera-video recovery mechanism. If the audioPaths metadata is absent, this particular recovery hook is not called.

### Persistence failure interpretation

The combined static contract is now:

1. Pending CSV strings live in JS memory until a flush is initiated; process death before a successful flush loses those pending strings.
2. The flush path clears the pending string before awaiting the native write; no restoration of that drained string is visible in the wrapper.
3. Native write errors are returned through the callback, while a missing stream UUID returns an empty callback argument list and can look successful to the wrapper.
4. The stream UUID is removed before native close; a close failure cannot be retried through that same registry entry.
5. The app code path has no explicit fsync/force barrier.
6. Interrupted recovery reconstructs catalogue state from directory/metadata evidence and has a specific best-effort audio move hook; it is not CSV row repair or a full media audit.

Do not infer the contents of a truncated final row after abrupt process death. The amount of data lost depends on the last completed native write and the in-memory buffer at the moment of process death; a partially completed underlying filesystem write still requires a controlled failure fixture.

### Rebuild requirements

- Make deletion a joined operation: stop accepting events, close active writers, recursively delete the recording directory and related export variants, then remove the catalogue entry only after success (or preserve an explicit deletion-pending/error state).
- Preserve the original unbacked-data confirmation warning if the UI parity target includes its backup state.
- Make media recovery explicit and idempotent. Verify source existence, destination collision, successful move, and failure cleanup; do not silently assume fs.mv succeeded.
- On abrupt termination, recover catalogue metadata separately from row-level CSV repair. If row repair is added, make it an intentional compatibility extension with tests for quoted fields, newline boundaries and partial UTF-8.
- Retain the original export-extension compatibility list only if local export artifacts are meant to be deleted alongside a recording; do not couple the list to a generic file-delete routine.


## 12. Promise.all failure propagation and writer rotation

### Checkpoint path

The checkpointRecording body is at HBC pseudo-source 933604–934029.

- It maps every enabled sensor to an async close/reopen task and awaits Promise.all.
- For each source, it removes the current writer-map entry before awaiting that writer's close.
- After close resolves, it constructs the next segment CSV path, opens a new UTF-8 stream and stores the new writer handle.
- A source with no existing writer skips the close and proceeds to create the new stream.
- A close/open rejection propagates out of that per-source task. Promise.all rejects on the first rejection; it does not cancel other already-started tasks and the code has no rollback of successful rotations.
- The microphone stop/unload and later checkpoint metadata work occur after the Promise.all stage. A rejected stream task prevents those later stages from being reached on that call.

The split/segment caller awaits checkpointRecording before incrementing its segment counter and updating the catalogue. Therefore a single stream failure can leave a mixed state: some sources have already reopened under the next segment path, other sources may have no writer or an old writer still closing, while the segment counter/catalogue transition has not completed. Events delivered during any interval where the writer-map entry is absent are dropped by the recorder path.

### Final stop path

stopRecording is at HBC pseudo-source 934030 onward. It enumerates the current writer-map keys, starts one close task per entry under Promise.all, and clears each map entry before awaiting close. A close rejection rejects the aggregate while other started closes continue. The subsequent audio stop and normal "Stopped recording" diagnostic are downstream of that aggregate, so they are not reached if the writer-close aggregate rejects.

This is not transactional shutdown. It is a fan-out of independent close operations with early map removal and no compensating action.

### Write failure and buffer retention

The stream writer flush at HBC 930670 onward swaps the pending source buffer to an empty string before awaiting the stream write. The ReactNativeBlobUtil writeChunk implementation is at Smali 10798–10849:

- unknown stream UUID: invokes the callback with an empty argument array and returns;
- known stream: converts the chunk to bytes and calls OutputStream.write(byte[]);
- exception: calls back with the localized exception message.

The native writeChunk callback supplies an error argument for OutputStream.write exceptions, so the wrapper's inner stream.write Promise rejects. The enclosing flush generator #37533 catches that rejection at its HBC exception handler, calls captureException and completes without restoring the already-drained source buffer (catch target 0x02be; pseudo-source case 268, 930767–930778). onNewData starts flush() without awaiting it. Therefore a disk-full or storage-I/O exception is captured/reported internally, not returned as a rejected onNewData call, while the drained batch is nevertheless lost from the JS pending buffer. Exact native partial-write effects remain platform/filesystem dependent and require a fixture; see [STREAM_OPEN_READINESS_AND_FAILURE_1.72.md](STREAM_OPEN_READINESS_AND_FAILURE_1.72.md).

The empty callback for an unknown UUID is especially problematic: it can be interpreted as success even though no bytes were written, and the JS buffer has already been drained.

### Close failure and retryability

The native closeStream implementation at Smali 1126–1168 obtains the stream entry, removes the UUID from the registry, then calls OutputStream.close(). If close throws, the callback reports the localized message, but the registry entry has already been removed. The same UUID cannot be used to retry close through that registry.

### What can and cannot be concluded

Static evidence establishes:
- Promise.all is used for checkpoint and stop fan-out;
- per-source writer entries are removed before close;
- no rollback exists for successful sibling operations;
- JS buffer is cleared before the native write resolves;
- native write/close exceptions are surfaced through callbacks;
- close removes the stream registry entry before closing;
- no explicit fsync/FileDescriptor.sync/FileChannel.force call appears in the traced stream path.

Static evidence does not establish:
- whether a native write that throws has already persisted a prefix of the byte array;
- whether OutputStream.close flushes all kernel/device caches before returning;
- the actual data-loss window under disk-full, abrupt process death or power loss;
- the frequency/duration of the writer-map gap under real sensor load.

These remain runtime fixtures, not assumptions for the Kotlin implementation.
