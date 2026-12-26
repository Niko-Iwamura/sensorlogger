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

### Direct LoggerScreen start route — now traced

The direct route is toggleRecording → runRecordingStart:

- toggleRecording: HBC Function #21610; its inner generator is #35906 at offset 0x008aa476.
- runRecordingStart: HBC closure #21612 is stored in the LoggerScreen component environment at slot 148; its inner generator is #35908 at offset 0x008aa77d.
- The runRecordingStart generator receives the recording-manager object through its captured component environment (parent slot 15).

The relevant raw HBC order inside #35908 is:

| Relative offset | Instruction / action | Meaning |
|---:|---|---|
| 0x151c–0x153e | Load createStream, call getStream(), create callback #38111, then Call3 | Register the Stream-provider status callback. This is not the native sensor acquisition subscription. |
| 0x159d | GetById 'internalStartRecording' from the captured manager object | Loads the method reference into a register. It does not invoke it. |
| 0x16b5 | Call with HBC call-arity 24 | Calls the component's gotData callback, HBC Function #21595, created by Function #3020 and stored in component environment slot 100. |
| 0x17c5 | Call through the previously loaded method register (HBC call-arity 7) | Actually invokes recordingManager.internalStartRecording(...). |

This corrects a tempting but incorrect reading of the earlier excerpt: offset 0x159d is a property lookup; the invocation is at 0x17c5. The 24-argument gotData call occurs between those two instructions. The HBC offsets above, not the decompiler's register names, are the ordering evidence.

The intermediate `gotData` invocation is a **callback factory**, not a native start request. Raw HBC Function #21595 (`gotData`, 24 parameters, base `0x006b806c`) prepares the enabled Sensor Zoo processor list and related rule/notification context, then at relative offsets `0x442–0x44d` creates closure **#30345** and returns it. Closure #30345 accepts an event object, reads/modifies its `name`, `time` and `values`, runs the configured processing path, and can dispatch data through `recordNewData`. #35908 passes that returned handler as one of the arguments to `internalStartRecording`. Therefore the visible #35908 sequence is Stream callback setup → event-handler construction → writer/setup call; it still contains no call to manager `subscribe()` or native sensor `startRecording()`.

Raw anchors: #21595 at `0x006b806c`, especially `CreateClosure #30345` / `Ret` at relative `0x442–0x44d`; #30345 at `0x007ea903`.

The Stream-provider registration at 0x153e must not be conflated with recordingManager.subscribe(). Its callback #38111 is used for Stream state/session metadata.

### What this resolves — and what it does not

The direct LoggerScreen start path is now established as:

1. Register the Stream-provider status callback.
2. Load the internalStartRecording method reference.
3. Invoke gotData (#21595) (HBC call-arity 24).
4. Invoke internalStartRecording (#16121 wrapper / #34606 inner generator).

The manager factory is HBC Function #1994. It independently creates and exposes a public subscribe method (#16127, offset 0x00619d55) and unsubscribe (#16128). The body of #35908 does not read or call the manager's subscribe property. A static scan of nearby subscribe-like calls is not sufficient to identify a call to this specific manager method: many other subscribe calls belong to stores, sensor adapters, Sentry and messaging paths.

Consequently, the exact application-level caller or external coordinator that invokes this manager's subscribe method remains unresolved. The evidence does not establish whether native acquisition begins before or after writer-map installation, nor whether this manager method is reached indirectly from another boundary. Do not equate gotData with subscribe.

### Event-loss implication remains conditional

The event gate described in section 4 is still important: onNewData() returns when a source has no writer-map entry, and it does not queue that event for later delivery. If acquisition is active before the relevant writer entries are installed, early events can be lost. The direct call route above does not prove that this ordering occurs.

### Required follow-up

- Identify the actual caller or boundary for the recording manager's public #16127 subscribe method, or establish that the normal app path bypasses it and uses a different acquisition route.
- If the caller is not inside the visible Hermes bundle, identify that external boundary and its arguments.
- Run an original-APK fixture recording the native start request, native registration completion, JS data listener entry, internalStartRecording entry/exit, writer-map insertion and first CSV append.
- Repeat with a fast source (for example 10 ms) and immediate start/stop.

Until then, startup data loss remains a conditional source-level risk, not an observed defect.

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
| internalStartRecording | Manager wrapper #16121; inner generator #34606, offset 0x0086d284; pseudo-source 934381 onward; writer loop begins case 731 |
| native bridge listener-before-start order | [RECORDING_START_STOP_ADMISSION_1.72.md](RECORDING_START_STOP_ADMISSION_1.72.md) |
| Metadata start call order | [METADATA_WRITER_CALLGRAPH_1.72.md](METADATA_WRITER_CALLGRAPH_1.72.md) |
| LoggerScreen coordinator order | #35906 → #35908; Stream callback at 0x153e, method lookup at 0x159d, gotData call at 0x16b5, actual internalStartRecording call at 0x17c5 |
| gotData callback | HBC Function #21595, 24 parameters, offset 0x006b806c; created by Function #3020 and stored in component environment slot 100 |
| Manager subscribe method | HBC Function #16127, offset 0x00619d55; separate public API method; caller not identified in direct LoggerScreen start path |

**Static result:** the acquisition method, writer setup, and event admission gate are separately recovered. **Unresolved:** outer caller order between `subscribe()` and `internalStartRecording()`. **Runtime result:** no startup-loss fixture has been run.
