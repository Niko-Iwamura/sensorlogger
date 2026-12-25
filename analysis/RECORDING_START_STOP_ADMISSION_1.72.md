# Sensor Logger 1.72 — recording start/stop admission and event pipeline

**Target:** original Android APK 1.72 only  
**Date:** 2026-12-23  
**Evidence:** extracted 1.72 base APK, Hermes HBC decompilation and DEX/Smali  
**Primary sources:** `analysis/1.72-pseudo.js` and targeted `native-acquisition-smali/1.72` / `native-adapters-smali/1.72` from Actions run [51320931877](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/51320931877), artifact `sensorlogger-1.72-export-analysis` (artifact 17658620706).

This is a static reverse-engineering report, not a runtime test. Hermes pseudo-source is reconstructed output; the native acquisition claims below are cross-checked against the original 1.72 Smali.

## 1. End-to-end event path

The local sensor CSV pipeline has distinct stages:

1. Android `SensorEventListener` callback receives a hardware event on the configured sensor-pipeline Handler.
2. Native code maps the Sensor object to a logical stream name, applies a native per-stream sampling gate, converts the timestamp to epoch nanoseconds, and constructs the source payload.
3. Native code batches payloads in a shared `WritableArray` under a monitor and emits a `data` event to React Native.
4. The JS bridge listener receives the event and calls the recording engine's `onNewData`.
5. `onNewData` resolves the logical source's active writer, constructs the CSV header/row and appends it to that source's independent pending string buffer.
6. The JS writer flushes its pending string through the native `writeStream` handle when the source's event-time threshold is crossed.

These are two different buffering layers: the native event batch and the JS per-source CSV pending buffers. The native batch's 20 ms default is not the CSV writer's one-second event-time flush threshold.

## 2. JavaScript bridge start ordering

The 1.72 bridge adapter is `startRecording` at pseudo-source line 531013.

- The default native event-batch interval is 20 ms. An options object can supply `flushIntervalMs`.
- It constructs per-source helper maps and adds the React Native `data` event listener.
- It then invokes native `startRecording(sensorDescriptors, flushIntervalMs)`.
- It returns a subscription-like object with an idempotent `remove()` method.
- `remove()` sets its removed flag, calls native `stopRecording()`, then schedules removal of the JS event listener 50 ms later. The returned method does not await that timer.

The listener is deliberately not removed synchronously with the native stop call. This leaves a short interval in which the native stop path can emit its final queued data and the JS listener can still receive it.

The adapter also conditionally adds a logical magnetometer descriptor when its descriptor checks match. The source-level generated registers are not sufficiently transparent to state the exact user-visible condition here; no inferred rule is added to the rebuild contract.

## 3. Native start: configuration, state and registration

### React Native module entry

Original Smali:
- `ReactNativeBackgroundSensorsModule.startRecording(ReadableArray, double)`
- `ReactNativeBackgroundSensorsModule.stopRecording()`

The start method:
1. Uses 20 ms when the supplied interval is negative; otherwise converts the supplied value to a long.
2. Stores the event batch interval in native static state (`s`) and its microsecond form in `r`.
3. Resets the native mode flag `c` to zero.
4. Calls `Llz7.i(descriptors)` to configure the enabled descriptor list and per-source sample gates.
5. Calls `Llz7.k()` to initialize and start acquisition.

It returns synchronously and does not provide a per-source registration result to JavaScript.

### Descriptor configuration — `Llz7.i`

For each descriptor:
- Reads `name` and `sampleFrequencyMs`.
- Stores a native gate interval of `sampleFrequencyMs - 5` milliseconds in map `y`.
- Replaces the active descriptor list.
- Clears the gate maps and resets the pending native event array under the shared monitor.

The separate native callback gate `Llz7.j(timestampNs, name)` compares the current sensor timestamp against the previous accepted timestamp for that logical source. If the interval is shorter than the stored threshold, the callback is discarded. Otherwise it records the new accepted timestamp. This is separate from the Android `registerListener` sampling period.

### Acquisition initialization — `Llz7.k`

The native start initializer:
- Computes an epoch-nanosecond offset from `System.currentTimeMillis() - SystemClock.elapsedRealtime()`.
- Resets the step-counter baseline and pending timestamp state.
- Replaces the pending event array under the monitor and clears the delayed-flush scheduled flag.
- Sets native running state `mz7.b = true`.
- Invokes `Llz7.e(descriptors)` to register the requested sources.

### Per-source registration — `Llz7.e`

The native loop handles each descriptor independently.

- Logical names are mapped through a name-to-type map.
- Unknown/unmapped names are skipped.
- Special location entries are routed to fused-location, GPS or network-location registration paths.
- Ordinary Android sensor entries resolve a default Sensor object, unregister that listener/sensor pair first, map the Sensor object to the logical stream name, then call `SensorManager.registerListener`.
- The sampling period passed to Android is `sampleFrequencyMs * 1000` microseconds.
- The maximum report latency is the native batch interval in microseconds.
- Registration is associated with the `SensorPipelineThread` Handler.

**Important failure semantics:** the boolean returned by `SensorManager.registerListener` is ignored. Exceptions are caught and logged as `Failed to register sensor listener`; the loop continues with later descriptors. There is no aggregate success/failure result and no rollback of previously registered sources. Therefore a recording can enter its running state with only a subset of requested hardware sensors actually registered, without a JS-level start rejection.

This is not equivalent to a transactional “all selected sensors or fail” start.

## 4. Native callback and batching

### Sensor callback

Original class: `kz7`, implementing `SensorEventListener`.

The callback:
- Resolves the Sensor object through the active Sensor-to-name map, with a type-map fallback.
- Returns for an unknown source.
- Applies the native per-source sample gate.
- Converts the Android elapsed-realtime sensor timestamp to epoch nanoseconds using the offset initialized at start.
- Converts the sensor's values into the source-specific payload shape.
- Passes the payload to `Llz7.h(name, payload)`.

The callback body does not check the native running boolean `mz7.b`. Stop relies on unregistering listeners and tearing down the pipeline rather than a callback-level `if (!running) return` guard.

### Event batching — `Llz7.h`

For the ordinary mode (`c == 0`):
- If the configured batch interval is non-positive, the payload is emitted immediately.
- Otherwise the payload is appended to the shared pending array while holding the shared monitor.
- A batch is emitted when elapsed wall-clock time since the last batch is strictly greater than the configured interval, or when the pending array reaches 500 entries.
- If neither condition is met, one delayed flush runnable is scheduled on the pipeline Handler; a boolean prevents duplicate scheduling.
- The batch array is swapped for a fresh array while still under the monitor; emission occurs after releasing the monitor.

This batching queue is not the CSV writer's per-source 50 MiB buffer. Its 500-entry threshold is an event-batch count limit.

## 5. Native stop and final event drain

Native stop is `Llz7.l()`, called by `ReactNativeBackgroundSensorsModule.stopRecording()`.

The order is significant:

1. Sets `mz7.b = false`.
2. Removes fused-location updates when configured.
3. Removes GPS and network LocationManager updates.
4. Calls `SensorManager.unregisterListener` for the shared sensor listener.
5. Under the shared event-array monitor, checks whether a pending batch remains. If the emitter exists and ordinary mode is active, it emits that pending batch.
6. Replaces the pending event array with a fresh empty array.
7. Removes the delayed batch-flush runnable and clears the scheduled flag.
8. Calls `HandlerThread.quitSafely()`, then nulls the stored HandlerThread and Handler references.

The stop method does not join/wait for the HandlerThread to terminate. The static code therefore proves that shutdown requests safe queue termination and drops stored thread references; it does not prove that the thread has fully terminated before the native stop call returns.

The native final batch drain is a deliberate part of stop. A rebuild that unregisters producers and immediately discards its pending native queue would lose events that 1.72 attempts to emit.

## 6. JavaScript CSV writer admission and close

### Writer construction

The recording engine's `internalStartRecording` is at pseudo-source line 934381. It contains an explicit duplicate-start guard whose warning is:

`Recording already active or starting, ignoring duplicate internalStartRecording`

The engine creates one logical writer per eligible source. The source path is opened through:

```js
fs.writeStream(path, "utf8", false)
```

The `false` append argument means truncate rather than resume for the ordinary local-file path.

The stream-open Promise is retained by the writer closure; the writer object exposes `flush` and `close`. The per-source writer-map entry is installed with that closure. The writer's later write/close path awaits the stream identifier Promise rather than requiring the native stream identifier to exist synchronously at object construction.

### Event admission

The `onNewData` function is at pseudo-source lines 931297–931467.

- It applies the configured transform/callback to the incoming payload.
- It looks up the logical source in the active writer map.
- If no writer exists for that source, it returns immediately. It does not queue the event for a future writer and does not transfer it to another source.
- It establishes the source's CSV field order on its first accepted event.
- It maintains an independent pending string buffer per source.
- It appends the header and row, with the time and seconds_elapsed columns preceding source values.
- It permanently drops that source after the pending buffer reaches the 50 MiB safety boundary.
- It flushes when the source event timestamp crosses its strict one-second threshold.

This confirms that writer-map presence is the JS event-admission test. It is not a general recording-state flag.

### Stop order at the JS layer

The recording engine's `stopRecording` begins at pseudo-source line 934030.

The static control flow shows:
- It invokes the stored subscription-removal callback first.
- It then waits through a 50 ms timer.
- It enumerates active writer-map keys and closes them through `Promise.all`.
- For each source, it clears the writer-map entry before awaiting that writer's `close()`.
- Only after the aggregate close stage succeeds does it inspect the current Audio.Recording URI and invoke `stopAudio()` when needed; it then emits the normal Stopped recording diagnostic.

The bridge `remove()` itself calls native stop and schedules listener removal 50 ms later. The engine's separate 50 ms wait gives the native final-batch/event-listener path a short grace interval before it begins closing the JS writers.

**Important failure dependency:** if any per-source close rejects, the Promise.all rejects and the stop generator's common catch block rethrows. It does not continue to `stopAudio()`. Thus native sensor acquisition may already be stopped while an active Expo Audio.Recording remains un-stopped in its temporary cache location. This is traced in [STOP_FAILURE_ORDERING_AND_AUDIO_CLEANUP_1.72.md](STOP_FAILURE_ORDERING_AND_AUDIO_CLEANUP_1.72.md).

**Confirmed JS close-window:** once a source's writer-map entry is cleared and before its close finishes, a late `onNewData` event for that source returns without buffering. The native stop/final-drain plus 50 ms grace period is the mitigation visible in the call path, but the code does not establish a formal barrier proving that every queued React Native event callback has completed before writer-map clearing. This is a static ordering observation; actual interleaving frequency needs runtime instrumentation.

### Promise aggregation

Both checkpoint and stop use per-source asynchronous operations aggregated by `Promise.all`.

- A rejection rejects the aggregate.
- It does not cancel sibling operations already started.
- There is no rollback for sources that have already closed/reopened or closed successfully.
- Because writer-map entries are cleared before awaiting close, the JS map no longer provides a handle for a failed close through that entry.

This is not a transactional writer shutdown.

## 7. P0-A conclusions

| Question | 1.72 result |
|---|---|
| Is sensor registration all-or-nothing? | **No.** Per-source registration failures are logged; false return values are ignored; later sources continue. |
| Is the native event queue distinct from CSV buffers? | **Yes.** Shared native batch queue plus per-source JS pending CSV buffers. |
| Does native stop attempt to drain pending events? | **Yes.** It emits the remaining native batch before clearing it. |
| Does native stop wait for its HandlerThread to terminate? | **No explicit join.** It calls quitSafely and clears references. |
| Does JS keep its event listener briefly after native stop? | **Yes.** Listener removal is scheduled 50 ms later. |
| Does the JS recording stop wait before closing writers? | **Yes.** It waits 50 ms after invoking the subscription removal callback. |
| Can JS events be dropped when a writer-map entry is absent? | **Yes.** `onNewData` returns immediately for a missing writer. |
| Is stop transactional across source writers? | **No.** Promise.all fan-out; no rollback; map entries cleared before close completes. |
| Is there a callback-level native running-state gate? | **Not in the inspected `kz7.onSensorChanged` body.** Native stop relies on unregister/queue teardown. |

## 8. P0-A remaining validation

Static analysis is sufficient to specify the intended call ordering and failure policy above. It cannot settle:

1. Whether `SensorManager.registerListener` returns false on target devices for any supported source, and how the UI behaves when that happens.
2. Whether a callback already queued on `SensorPipelineThread` can execute after unregister and during `quitSafely`.
3. Whether React Native's event delivery can still invoke the JS listener after the 50 ms timer has fired.
4. Whether JS `onNewData` can interleave with per-source map clearing during stop on actual Hermes/React Native scheduling.
5. Whether the native final batch is delivered synchronously or merely enqueued by `RCTDeviceEventEmitter.emit`.
6. The practical loss window under a forced close/write failure.

Required fixtures: instrument start/stop timestamps, source registration return values, native callback entry/exit, batch-array counts, JS listener entry/exit, writer-map transitions, stream write/close callbacks, and per-source CSV row counts. Exercise duplicate start, immediate stop, stop with a non-empty native batch, registration false/exception, and a late callback at the 50 ms boundary.

## 9. Evidence anchors

### Hermes pseudo-source (1.72)
- Bridge adapter `startRecording`: 531013 onward.
- Recording engine `createStreamWriter`: 930646 onward.
- Recording engine `onNewData`: 931297–931467.
- Recording engine `checkpointRecording`: 933604–934029.
- Recording engine `stopRecording`: 934030 onward.
- Recording engine `internalStartRecording`: 934381 onward.

### Native Smali (1.72)
- `ReactNativeBackgroundSensorsModule.startRecording`: `native-adapters-smali/1.72/smali/com/reactlibrary/ReactNativeBackgroundSensorsModule.smali`, method around line 12564.
- `ReactNativeBackgroundSensorsModule.stopRecording`: same file, method around line 13327.
- `mz7`: static acquisition state, maps, queue and thread fields.
- `kz7.onSensorChanged`: `native-acquisition-smali/1.72/smali/kz7.smali`, method at line 56.
- `Llz7.i`: descriptor/sample-gate initialization, `lz7.smali` line 2918.
- `Llz7.j`: per-source timestamp gate, `lz7.smali` line 3192.
- `Llz7.k`: acquisition initialization/start, `lz7.smali` line 3409.
- `Llz7.e`: per-source registration loop, `lz7.smali` line 881.
- `Llz7.h`: native event batching/emission, `lz7.smali` line 2175.
- `Llz7.l`: native stop/drain/teardown, `lz7.smali` line 3685.

**Scope note:** This report addresses recording admission, acquisition startup and stop ordering only. Checkpoint/segment semantics, Metadata.csv, interrupted-directory recovery, microphone/camera finalization and persistence durability remain separate work items. MCP remains deferred until the end of the project.
