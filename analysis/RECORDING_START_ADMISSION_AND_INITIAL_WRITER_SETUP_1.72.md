# Sensor Logger Android 1.72 — recording start admission and initial writer installation

**Target:** original Android APK 1.72 only  
**Branch:** inspect-original-apks  
**Evidence:** raw Hermes bytecode (HBC) cross-checked against pseudo-source; native bridge ordering from the retained 1.72 adapter analysis  
**Runtime validation:** not performed

This report separates three operations that can be confused:

1. `subscribe()`: starts native Android sensor acquisition through the bridge.
2. `internalStartRecording()`: creates per-source CSV writer entries and initial Metadata.csv.
3. `onNewData()`: accepts events only when a writer entry already exists.

The first two are separate methods. The event handler does not queue samples for a source whose writer is absent. The source trace proves the conditional startup-loss mechanism, but the outer application call order between `subscribe()` and `internalStartRecording()` remains unresolved. Therefore this report does **not** claim that the original necessarily loses samples at every startup.

## 1. Native acquisition subscription is a separate recorder-manager method

The recording-manager factory is HBC Function #1994 at offset `0x004a431b`. It stores its private subscription object in parent environment slot 33 and exposes two methods on its returned API:

- `subscribe`: HBC Function **#16127**, offset `0x00619d55`, 138 bytes.
- `unsubscribe`: HBC Function **#16128**, offset `0x00619ddf`, 31 bytes.

The parent manager stores these on the returned object alongside `internalStartRecording`; they are not called from inside the body of `internalStartRecording`.

### 1.1 subscribe() exact behavior

Raw HBC Function #16127:

| Offset | Operation |
|---:|---|
| 0x00–0x35 | If an existing subscription object is present in parent slot 33, log a warning, invoke its `remove()`, and clear the stored subscription. |
| 0x39–0x4c | Read the background flag, sensor descriptor list and flush interval. Map descriptors, preserving fields but replacing each `name` with `name.toLowerCase()`. |
| 0x51–0x68 | For foreground mode, call native adapter `startRecording(normalizedDescriptors, flushIntervalMs)`, then store its returned subscription object in slot 33. |
| 0x6a–0x84 | For background mode, call `startRecordingBackground("Recording sensor data", "Tap to open", normalizedDescriptors, flushIntervalMs)`, then store the returned subscription object. |
| 0x88 | Return undefined. |

Equivalent pseudocode:

    subscribe(background, descriptors, flushIntervalMs):
        if activeSubscription exists:
            warn("already have active sub, closing it")
            activeSubscription.remove()
            activeSubscription = undefined

        normalized = descriptors.map(d => ({
            ...d,
            name: d.name.toLowerCase()
        }))

        if not background:
            activeSubscription =
                nativeSensors.startRecording(normalized, flushIntervalMs)
        else:
            activeSubscription =
                nativeSensors.startRecordingBackground(
                    "Recording sensor data",
                    "Tap to open",
                    normalized,
                    flushIntervalMs
                )

The descriptor array is normalized here for the native bridge. This is independent of the later CSV-writer path mapping.

### 1.2 unsubscribe() exact behavior

Raw HBC Function #16128 at 0x00619ddf:

- loads the stored subscription from parent slot 33;
- if present, invokes `remove()`;
- clears the stored slot to undefined;
- returns undefined.

The bridge `remove()` path itself stops native acquisition and schedules JS event-listener removal after 50 ms; see [RECORDING_START_STOP_ADMISSION_1.72.md](RECORDING_START_STOP_ADMISSION_1.72.md).

## 2. Native adapter start order: event listener before native sensor registration

The native bridge adapter's `startRecording(sensorDescriptors, flushIntervalMs)` order is documented in [RECORDING_START_STOP_ADMISSION_1.72.md](RECORDING_START_STOP_ADMISSION_1.72.md):

1. Install the React Native `data` EventEmitter listener.
2. Invoke the native module's `startRecording(sensorDescriptors, flushIntervalMs)`.
3. Return a subscription-like object whose `remove()` stops native acquisition and schedules listener removal 50 ms later.

This ensures that the JS event listener is installed before native registration starts emitting data.

It does **not** ensure that the recording engine's per-source CSV writer map has already been populated. That map belongs to the separate recording-manager closure.

## 3. internalStartRecording creates Metadata.csv and the CSV writer map

The recording-manager's initial writer setup is the async inner generator:

- HBC Function **#34606**
- Offset `0x0086d284`
- Pseudo-source begins at 934381.

The function has a duplicate-start guard and logs:

    Recording already active or starting, ignoring duplicate internalStartRecording

It performs the following relevant work:

1. Normalize and expand the active descriptor list, including applicable calibrated/uncalibrated aliases and watch descriptors.
2. Call `writeMetadata(deviceId, enabledDescriptors, standardisation)`.
3. Start microphone-specific setup if the Microphone descriptor is enabled.
4. Iterate eligible descriptors and create one writer entry per ordinary CSV source.
5. Store the writer map entries in the shared manager closure.
6. Continue recording-start diagnostics/state bookkeeping and return.

The initial Metadata write precedes CSV writer installation and is fire-and-forget; see [METADATA_WRITER_CALLGRAPH_1.72.md](METADATA_WRITER_CALLGRAPH_1.72.md). It is not a barrier for the CSV writers or acquisition.

### 3.1 Writer setup details

The per-source writer setup is pseudo-source case 731 onward (around 934690–934780) in Function #34606.

For each eligible source it constructs:

    <recordingsRoot>/<curFileDir>/<sensor.name with spaces removed>.csv

It lowercases the source name for the writer-map key, then creates the writer via the private `createStreamWriter(name, path)` helper.

The helper is HBC Function **#16113**, offset `0x0061977f`, 109 bytes. Its raw HBC:

- loads the filesystem module's `writeStream`;
- passes the path, literal `"utf8"` and the supplied append Boolean;
- immediately attaches a `.then()` closure to the returned Promise and stores that Promise in the writer closure;
- returns an object with `flush` and `close` closures.

For the live recording call, the third argument is literal false. The underlying normal local-file branch therefore opens with truncation semantics.

Critically, the helper does not await the stream-open Promise before returning the writer object. The inline per-source callback #37549 likewise attaches a then handler and stores the Promise in the writer closure, but returns the descriptor from Array.map rather than returning/awaiting the Promise. The map receives a writer object whose stream UUID Promise is still pending. Its flush/close closures await that Promise when they need the handle.

The ordinary CSV writer map is therefore installed synchronously as entries are constructed, while the native stream handles may still be opening asynchronously. The consequences are traced in [STREAM_OPEN_READINESS_AND_FAILURE_1.72.md](STREAM_OPEN_READINESS_AND_FAILURE_1.72.md): onNewData can admit rows to the pending buffer while open is unresolved; open failure is captured before buffer drain; a later native write failure occurs after buffer drain and the original flush path does not restore that chunk.

### 3.2 Sources excluded from ordinary CSV writers

The setup loop filters out these descriptors from the ordinary per-source CSV file map:

- Heart Rate
- Wrist Motion
- names beginning with Watch
- Microphone
- Annotation
- Rules

These are handled through separate processing or media paths. This report does not treat their absence from the ordinary CSV writer map as a failure.

## 4. onNewData has no startup queue for missing writer entries

The event handler:

- HBC Function **#16118**, offset `0x006198fe`, 56 bytes;
- its event-processing callback is HBC Function **#27379**, offset `0x0077b390`, 547 bytes;
- pseudo-source for the callback begins at 931297.

The callback's admission order is:

1. Run the event/source transformation function.
2. If the transformed event is null, return.
3. Read the source name.
4. Check whether a writer exists for that source in the shared writer map.
5. If the writer entry is undefined, return immediately.
6. Only after that check, initialize/append the header and row in that source's pending CSV string buffer.

Raw HBC for Function #27379 contains the decisive test:

- relative 0x00–0x19: load event processor and transform the incoming event;
- 0x1a–0x30: test transformed event for null;
- 0x31 onward: load event name and writer-map entry from the manager parent environment;
- writer lookup test branches to the return path when the entry is undefined;
- only the non-missing-writer path proceeds to field-key/header initialization and pending-buffer append.

Pseudo-source around 931297–931358 shows the same order: source writer lookup and immediate return occur before the code initializes the per-source value-key array and CSV row buffer.

Equivalent pseudocode:

    onNewData(event):
        transformed = transform(event)
        if transformed is null:
            return

        source = transformed.name
        writer = writers[source]

        if writer is undefined:
            return  // no startup queue, no deferred retry

        initializeHeaderIfFirstEvent(source, transformed.values)
        appendCsvRowToSourceBuffer(source, transformed)

Therefore, if native data is delivered before `internalStartRecording` installs the corresponding writer entry, that event is discarded. It is not replayed after the writer appears.

This is a **conditional source-level event-loss mechanism**, not yet a demonstrated loss in the ordinary start flow.

## 5. Does the original call subscribe before or after internalStartRecording?

### What is proved

- `subscribe()` starts native acquisition via the foreground/background native adapter.
- The native adapter installs its JS event listener before it invokes native start.
- `internalStartRecording()` installs the writer map entries; it does not call `subscribe()` in its own HBC body.
- `onNewData()` discards a source event when its writer-map entry is absent.
- The writer map is populated synchronously during writer setup, but each native stream-open Promise remains pending inside its writer wrapper.

### What remains unresolved

The public `subscribe` and `unsubscribe` methods are created by the recording-manager factory and exposed on its returned API object. A complete raw-HBC call-site trace linking the application-level start action to `subscribe()` was not recovered in this pass. The `runRecordingStart` workflow calls `internalStartRecording()`, but it does not directly invoke the manager's `subscribe()` method in the inspected body.

Therefore, the evidence available here does **not** establish whether the normal application start sequence is:

    subscribe() -> native events may arrive -> internalStartRecording()

or:

    internalStartRecording() -> writer entries installed -> subscribe()

Nor does it establish whether a third lifecycle coordinator sequences both operations. Do not select one sequence from method names or intuition.

### Required follow-up

- Recover the exact caller or external coordinator that invokes the manager's public `subscribe()` method.
- If the call occurs outside the visible Hermes application bundle, identify that external boundary and its arguments.
- Instrument the original APK to record timestamps for native start request, native registration completion, JS `data` listener entry, `internalStartRecording` entry/exit, per-source writer-map insertion and first CSV append.
- Test fast sources (for example 10 ms sensors) and immediate recording start/stop to determine whether any first events are lost.

Until that caller is identified, startup data loss remains a **conditional risk**. The mechanism itself is fully supported by the source.

## 6. Rebuild implications

1. Establish writer admission before enabling the native source pipeline, or use a bounded pre-writer event queue that is drained after all writers are installed.
2. Treat stream-open completion separately from writer-map installation. A writer object can exist while its underlying native stream UUID Promise is still pending.
3. Do not let a missing source writer silently discard a valid event during start. Count and surface admission drops or hold them in a bounded queue.
4. Keep Metadata.csv write completion separate from start readiness. The original does not await its write Promise.
5. Make the start coordinator explicit: normalize descriptors, create directories, open all CSV writers, await/record open results, prepare media, then begin native acquisition (or define a safe event queue).
6. Preserve the native adapter's listener-before-native-start ordering.
7. Make partial source registration visible; do not treat a partially populated writer map or a failed stream-open Promise as a fully successful recording.

These are rebuild safety recommendations. They do not claim that original 1.72 performs the sequence in point 5.

## 7. Source anchors

| Evidence | Anchor |
|---|---|
| Recording-manager factory | HBC Function #1994, offset 0x004a431b; private subscribe/unsubscribe closures stored in slots 33 / API properties |
| subscribe helper | HBC Function #16127, offset 0x00619d55; raw instructions 0x00–0x88 |
| unsubscribe helper | HBC Function #16128, offset 0x00619ddf |
| createStreamWriter | HBC Function #16113, offset 0x0061977f; raw instructions 0x00–0x6b |
| onNewData adapter | HBC Function #16118, offset 0x006198fe |
| onNewData callback | HBC Function #27379, offset 0x0077b390; pseudo-source 931297 onward |
| internalStartRecording | HBC Function #34606, offset 0x0086d284; pseudo-source 934381 onward; writer loop begins case 731 |
| native bridge listener-before-start order | [RECORDING_START_STOP_ADMISSION_1.72.md](RECORDING_START_STOP_ADMISSION_1.72.md) |
| Metadata start call order | [METADATA_WRITER_CALLGRAPH_1.72.md](METADATA_WRITER_CALLGRAPH_1.72.md) |

**Static result:** the acquisition method, writer setup, and event admission gate are separately recovered. **Unresolved:** outer caller order between `subscribe()` and `internalStartRecording()`. **Runtime result:** no startup-loss fixture has been run.
