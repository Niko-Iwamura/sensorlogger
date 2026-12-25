# Sensor Logger Android 1.72 — stream-open readiness, flush serialization and write failures

**Target:** original Android Sensor Logger 1.72 only  
**Branch:** inspect-original-apks  
**Evidence:** raw Hermes bytecode cross-checked against reconstructed pseudo-source  
**Runtime validation:** not performed

This report follows the asynchronous boundary between per-source CSV writer-map installation and the native stream actually becoming available. The important distinction is that the recorder installs a writer object in its map immediately, while the native `writeStream()` Promise is still pending. The event handler can therefore accept and buffer rows before the underlying stream ID has resolved.

The report also distinguishes two different I/O failures:

- If `writeStream()` rejects before a stream ID is available, the flush path catches/reports the error before it clears that source's pending CSV string.
- If the later native `write()` rejects, the flush path has already moved the pending string to an empty value. Its catch reports the error but does not restore the chunk. That batch is lost from the JavaScript pending buffer.

These are static source findings. They do not prove the amount written by the OS before an OutputStream error, nor whether a particular device will encounter either failure.

## 1. Per-source stream setup is synchronous at the map level, asynchronous at the filesystem level

The inner start generator is HBC Function **#34606**, offset `0x0086d284`; pseudo-source begins at 934381.

Its ordinary CSV writer setup uses an Array.map callback:

- HBC Function **#37549**, offset `0x008e97c5`, 277 bytes.
- Pseudo-source **934704–934772**.

For each eligible descriptor, Function #37549:

1. Derives the map key from `descriptor.name.toLowerCase()`.
2. Derives the filename by removing spaces from the displayed name and appending `.csv`.
3. Creates a new writer closure environment.
4. Calls `fs.writeStream(path, "utf8", false)`.
5. Immediately attaches `.then()` to the returned Promise; the callback stores the resolved stream ID in writer-environment slot 1.
6. Stores the still-pending `.then()` Promise in writer-environment slot 4.
7. Creates the writer object with `flush` and `close` closures.
8. Assigns that writer object to the shared writer map under the lower-case source key.
9. Returns the original descriptor from the map callback.

The raw HBC proves that the Promise is not returned from this Array.map callback:

| Function #37549 relative offset | Instruction | Meaning |
|---:|---|---|
| `0x00a1` | `CreateEnvironment` | Allocates per-source writer closure |
| `0x00d1` | load `fs.writeStream` | Gets native stream factory |
| `0x00db` | `Call4(writeStream, path, "utf8", false)` | Starts stream open with truncate mode |
| `0x00e2` | load `.then` | Attaches stream-ID continuation |
| `0x00e7` | `CreateClosure #27376` | Stores resolved stream ID in writer closure |
| `0x00ec` | `Call2(then, ...)` | Creates continuation Promise |
| `0x00f1` | `StoreToEnvironment slot 4` | Retains the pending Promise privately |
| `0x00f5–0x0109` | `NewObjectWithBuffer`, closures #27374/#27375 | Creates flush/close API |
| `0x010d` | `PutByValStrict(writerMap, key, writer)` | Installs writer object immediately |
| `0x0111` | `Ret descriptor` | Callback returns descriptor, not stream-open Promise |

Because the map callback returns the descriptor and not the stream Promise, the surrounding `enabledSensors.map(...)` does not wait for each native stream to open. The writer-map entry is visible before writer-environment slot 1 contains a resolved native stream ID.

The generic `createStreamWriter` helper is also represented as HBC Function #16113 at offset `0x0061977f`; it uses the same closure shape: pending stream-ID Promise in slot 4, resolved ID in slot 1, plus flush/close closures. The actual `internalStartRecording` per-source loop duplicates this setup inline in Function #37549.

## 2. onNewData admits events based on writer-object presence, not stream readiness

The event callback is HBC Function **#27379**, offset `0x0077b390`, 547 bytes. Its recorder-facing wrapper is in the recording-manager HBC around pseudo-source 931297.

Admission sequence:

1. Transform the incoming event.
2. Return if the transformed event is null.
3. Read the source name.
4. Look up the source's writer-map entry.
5. Return only if that writer object is undefined.
6. Initialize the CSV header/value-key order if this source has not seen an event yet.
7. Append the formatted row to the source's pending string buffer.
8. Apply the per-source pending-buffer cap.
9. If the event time crosses that source's flush threshold, invoke the writer's `flush()`.

The callback checks whether the writer object exists. It does **not** check whether the writer's stream-ID Promise has resolved.

Raw HBC Function #27379 anchors:

| Relative offset | Operation |
|---:|---|
| `0x00–0x19` | Transform event and reject null result |
| `0x1a–0x30` | Read source name and writer-map entry |
| `0x31 onward` | Initialize field keys and CSV header only after writer entry exists |
| `0x184–0x1d9` | Build time/seconds_elapsed/value row and append to pending buffer |
| `0x17b–0x1c7` | Compare pending-buffer size with limit and set source-local drop flag |
| `0x1e1–0x219` | Apply event-time flush threshold and call writer.flush() |
| `0x21d` | Return from callback |

The final call is a plain method invocation:

    flush = writer.flush
    flush.bind(writer)()

There is no `await` or returned Promise from the event callback. The callback returns after initiating the asynchronous flush.

### Startup consequence

A source event can be admitted into the pending CSV buffer while the writer object exists but before the stream ID is available. That is not by itself a loss: the flush routine waits on the stored stream-open Promise before calling native `write()`.

However, if the outer app begins native acquisition before all writer objects have been installed, the already documented missing-writer check still discards events outright. The outer ordering between public `subscribe()` and `internalStartRecording()` remains unresolved; see [RECORDING_START_ADMISSION_AND_INITIAL_WRITER_SETUP_1.72.md](RECORDING_START_ADMISSION_AND_INITIAL_WRITER_SETUP_1.72.md).

## 3. Flush waits for stream open before draining the pending CSV string

Writer flush async generator:

- HBC Function **#37533**, offset `0x008e8fe6`, 798 bytes.
- Exception table: protected ranges from `0x003c` through `0x02be`, all targeting catch block `0x02be).
- Pseudo-source nested beneath `createStreamWriter` at **930670–930936**.

The writer stores:
- writer key in closure slot 0;
- resolved stream ID in writer closure slot 1;
- internal flush/closing flags in slots 2 and 3;
- stream-open continuation Promise in slot 4.

When flush runs:

1. If the writer is closing or another flush is already in progress, the flush call returns without starting a second write.
2. It checks whether there is a non-empty pending string for the source.
3. If the stream ID has not resolved, it yields/awaits the Promise in writer closure slot 4.
4. Only after a stream ID exists does it read the pending text and replace the shared pending-buffer entry with an empty string.
5. It calls the native stream object's `write(pendingText)`.
6. It awaits the write Promise.
7. It clears the in-progress state when the operation completes or its handled error path finishes.

The critical order is proved by raw HBC Function #37533:

| Relative offset | Instruction | Effect |
|---:|---|---|
| `0x01c5–0x01de` | Load writer slot-4 Promise; yield it | Wait for native stream open if stream ID is not yet resolved |
| `0x0233–0x024b` | Read current source buffer and store it in the writer generator's local environment | Snapshot pending text |
| `0x024f–0x0257` | Write empty string into shared pending-buffer map | **Drain/clear the pending string before native write** |
| `0x025b–0x0268` | Load stream object's `write` and call it with the snapshot | Start native write |
| `0x026d–0x0282` | Store await state and return the write Promise | Wait for native write completion |
| `0x02be` | Exception handler | Routes open/write errors through the generator's error-state handler |

This ordering is the basis for the separate open-failure and write-failure consequences below.

## 4. Open failure and write failure have different data-retention outcomes

### 4.1 writeStream() rejects before a stream ID is available

The flush generator awaits writer closure slot 4 before it reads and clears the pending string. Its exception table catches a rejected stream-open Promise. The catch path calls the captured `captureException` helper and completes the flush generator's handled-error leg.

Because the shared buffer reset at Function #37533 relative offsets `0x024f–0x0257` occurs only after the open Promise has resolved, a stream-open rejection happens before that reset. The pending string is therefore still in the JavaScript buffer immediately after the failed open attempt.

What is **not** proven by static code:
- whether a later flush retries a rejected stream-open Promise successfully (a rejected Promise normally remains rejected);
- whether the close path leaves an orphan file or a zero-byte/headerless file;
- whether the error is surfaced in UI or only through exception reporting;
- whether another lifecycle action replaces the writer object.

Treat open failure as a captured asynchronous writer failure with the pending JS text not yet drained—not as a successful recording.

### 4.2 Native write() rejects after the pending string has been drained

After the stream ID is available, Function #37533 snapshots the pending string and clears the shared buffer **before** calling `stream.write()`.

If that write Promise rejects:
- the byte/string batch has already been removed from the pending JS buffer;
- the exception handler captures the error through `captureException`;
- the flush path does not restore the drained string to the source buffer;
- there is no visible retry queue or rollback in this flush call.

Therefore the failed batch is lost from the JS pending buffer. Whether the underlying native OutputStream wrote a prefix before throwing is filesystem/device dependent; static analysis cannot determine the exact bytes that reached the file.

This is consistent with the native writeChunk contract in [RECORDING_FILE_WRITER_PERSISTENCE_1.71_1.72.md](RECORDING_FILE_WRITER_PERSISTENCE_1.71_1.72.md): normal writes call OutputStream.write(byte[]), exceptions are returned through the callback, and there is no fsync/force barrier.

### 4.3 Missing native stream UUID can look like success

The native writeChunk implementation has another distinct case: when the UUID is absent from the native stream registry, it invokes the callback with an empty argument array and returns without writing. The JS wrapper can interpret that callback shape as success.

Combined with the flush order:
1. pending JS string is cleared;
2. writeChunk sees no registered UUID;
3. callback is success-shaped although no bytes were written;
4. flush has no basis to restore the drained string.

This is a possible silent data-loss path during stale-handle/close races. The native registry behavior is documented in [RECORDING_FILE_WRITER_PERSISTENCE_1.71_1.72.md](RECORDING_FILE_WRITER_PERSISTENCE_1.71_1.72.md).

## 5. Flush calls are detached from onNewData, but the writer serializes its own operations

The event callback invokes `writer.flush()` without awaiting it. The writer closure maintains internal flags:

- slot 2: flush in progress;
- slot 3: writer closing.

The flush function returns if a flush is already running or if close has started. The close generator (HBC Function **#37534**, offset `0x008e9304`) marks the writer as closing. If a flush is active, it creates a short Promise using `setTimeout(..., 10)`, yields it, and checks again. This is a 10 ms polling wait for the active flush to leave its busy state.

After the in-flight flush finishes, close checks for any remaining pending source text, writes that remainder, and then calls the native stream object's `close()`.

This per-writer guard prevents multiple native writes from being started concurrently through repeated flush calls. It does not make the entire recorder transactional: source writers are independent, and stop/checkpoint still fan out with Promise.all.

Useful anchors:

- Flush flag and closing guard: Function #37533 pseudo-source 930794–930798.
- Flush flag set before open/write: 930810–930819.
- Close sets closing flag and checks active flush: Function #37534 pseudo-source 931084–931090.
- 10 ms poll Promise: Function #37534 pseudo-source 931153–931174.
- Pending tail write and native close: Function #37534 pseudo-source 931105–931131.

## 6. Mechanism summary

    internalStartRecording (#34606)
      |
      +-- enabledSensors.map(writer setup)
      |     |
      |     +-- writeStream(path, "utf8", false)  [async Promise]
      |     +-- store Promise in writer closure slot 4
      |     +-- create { flush, close }
      |     +-- install writer object in writer map
      |     +-- map callback returns descriptor, not open Promise
      |
      +-- later native acquisition subscription is coordinated separately
             |
             v
    onNewData (#27379)
      |
      +-- writer object lookup
      +-- missing writer -> drop event
      +-- present writer -> append CSV row to pending string
      +-- threshold reached -> call flush() without await
             |
             v
    flush (#37533)
      |
      +-- if stream ID pending: await open Promise
      |       |
      |       +-- reject -> captureException; pending text not yet cleared
      |
      +-- snapshot pending string
      +-- clear shared pending buffer
      +-- native stream.write(snapshot)
              |
              +-- success -> complete
              |
              +-- reject -> captureException; no buffer restoration
              |
              +-- missing native UUID -> native callback looks success-shaped,
                                         but no bytes are written

    close (#37534)
      |
      +-- mark writer as closing
      +-- wait for active flush (10 ms polling)
      +-- flush remaining pending text
      +-- native close()

## 7. Rebuild implications

1. Make stream readiness explicit. Do not equate “writer object inserted into map” with “native file descriptor successfully opened”.
2. Prefer awaiting all per-source stream opens before enabling native acquisition. If parity requires earlier acquisition, put events in a bounded pre-writer queue and drain it after open succeeds.
3. Make flush failure observable to the recording coordinator. Do not rely solely on asynchronous exception telemetry.
4. Keep a copy of the pending chunk until the native write callback confirms success. On failure, preserve it for a controlled retry or mark the source/recording incomplete.
5. Treat “unknown stream ID” as an error, not an empty success callback.
6. Preserve per-source flush serialization, but coordinate stop/checkpoint transitions across all sources.
7. During finalization, verify stream opens succeeded before claiming a CSV exists; then flush tail, close, and record exact per-source failures separately.
8. Keep durability policy explicit. A successful stream write/close is not equivalent to a proven fsync/power-loss commit.

These are safer rebuild requirements, not claims about what original 1.72 does under every device/filesystem failure.

## 8. Required original-APK fixtures

- Delay stream open and emit sensor events before the stream ID Promise resolves; verify writer-map admission and buffered-row ordering.
- Fail writeStream before resolving the stream ID; inspect pending text, exception logging, file presence and stop behavior.
- Fail native writeChunk after a chunk is drained; capture file size/hash and confirm whether the batch is gone from future writes.
- Exercise stale/missing native UUID while a flush is pending; verify whether the JS callback reports success and whether file bytes change.
- Deliver events during an active flush; verify the internal busy guard and whether buffered tail is flushed on next threshold/stop.
- Call stop while a flush is active; confirm the 10 ms close polling completes and no tail rows are lost on success.
- For every case record APK SHA-256, Android build, enabled sensors, sample rates, event timestamps, file inventory, row counts, byte sizes, hashes and logs.

**Static result:** writer-map insertion precedes stream-open completion; stream-open is awaited only from flush/close; write errors occur after the JS buffer is cleared and are not restored by the original flush path. **Runtime result:** failure injection not performed. No Kotlin implementation changed.
