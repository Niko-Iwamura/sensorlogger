# Checkpoint, segment rotation and stop lifecycle — original Sensor Logger 1.72

Date: 2026-12-15  
Reference: original Sensor Logger 1.72 Hermes pseudo-source in `analysis/1.72-pseudo.js`.

Scope: local recording lifecycle only. Cloud upload, streaming and MQTT are not treated as rebuild requirements.

## 1. Checkpoint is a writer boundary, not a sensor restart

The function `checkpointRecording` (pseudo-source 933604–934029) iterates the configured `enabledSensors` and performs an asynchronous operation for each sensor through `Promise.all`.

For each sensor, it:
1. Normalizes the sensor name to lowercase.
2. Looks up the active writer in the writer map.
3. If a writer exists, calls its `close()`.
4. Clears that writer-map entry.
5. Creates/opens the sensor's `.csv` file path under the current recording directory and stores the returned writer handle back in the map.

This is a close-and-reopen writer boundary for the current segment. The code does not show sensor listeners being stopped and restarted as part of this function. That distinction matters: a native rebuild should flush/close file writers without unnecessarily unregistering Android sensor listeners at every checkpoint.

The per-sensor operations are joined with `Promise.all`. Successful checkpoint completion requires every mapped operation to resolve; a rejection rejects the aggregate promise, although other already-started operations may still be running.

Microphone is handled separately after the sensor-writer pass: the function locates the enabled Microphone entry and invokes the audio-specific helper. It is not safe to model microphone output as an ordinary sensor CSV writer.

The function also emits a `Checkpoint` diagnostic event with duration information. That is diagnostic telemetry, not part of the recording file format.

## 2. Automatic segment split

The `splitRecording` function is at pseudo-source 1443883–1444160.

Confirmed operations:
- It invokes and awaits `checkpointRecording({})` as part of the split path.
- It advances a segment counter and adds the prior/current segment path to a path list.
- It derives the segment title through `segmentTitle`, which zero-pads the segment number to three digits and, when available, appends a date string.
- It obtains study metadata through `getStudyMeta`, merges it into the segment's recording object, combines existing tags with extra tags, and calls `addRecording` to update the recording catalogue.
- A camera-specific directory path is handled separately from the ordinary per-sensor CSV writer path.

The title is `NNN - <value>`: the value is the location-derived Smart Name/cache string when the closure contains one; otherwise it is `Date(recording.date).toDateString()`. The helper always appends the selected value after the three-digit index. See the [1.72 checkpoint/segment deep dive](CHECKPOINT_SEGMENT_ROTATION_DEEP_DIVE_1.72.md).

The split function catches a rejected checkpoint and reports it through the exception-capture helper, then continues with segment counter/path/title and catalogue bookkeeping. A catalogue update therefore does not prove that all source writers checkpointed successfully. The static source does not establish crash-atomic filesystem operations.

## 3. Stop closes writers concurrently

The `stopRecording` function begins at pseudo-source 934030.

The normal close path:
- enumerates the keys in the active writer map;
- maps each key to an asynchronous close operation;
- clears the writer-map entry before awaiting that writer's `close()`;
- joins the close operations with `Promise.all`.

Successful completion requires all close operations to resolve. If one rejects, the aggregate rejects even though other closes may still be in flight.

It then proceeds through the recorder's remaining teardown/finalization path. This confirms that finalization is not simply a UI state toggle: active file handles are explicitly closed.

The same function has a separate path for audio/recording state and emits a `Stopped recording` diagnostic with duration information. Do not treat this telemetry as a durable completion marker.

## 4. Native rebuild requirements

A faithful native implementation should preserve these lifecycle invariants:

- Sensor acquisition and file writing are separate lifecycles. A checkpoint should not implicitly unregister/re-register every sensor.
- Each active source has an independently managed writer.
- Checkpoint waits for all source writers to close and reopen before the segment operation proceeds.
- Segment catalogue metadata and tags must describe the segment actually written.
- Audio/microphone finalization must use its own lifecycle and must not be silently omitted from a recording just because ordinary CSV writers have closed.
- Stop must close every active writer and complete source-specific teardown before marking the recording finalized.
- A writer-close failure must remain observable. Do not report a fully finalized recording merely because the stop button was pressed.

Recommended native design: a single serialized recording coordinator owns the current segment, source-writer registry, checkpoint mutex, segment catalogue update and stop state transition. Sensor callbacks should enqueue immutable events into that coordinator; they should not manipulate file handles directly.

## 5. Outstanding validation (not proven by static source)

The decompiled JavaScript does not establish:
- whether the checkpoint's replacement stream targets the same path and truncates it: the shared stream helper opens with append=false and the visible path components appear unchanged, creating a high-risk truncation concern;
- whether all native filesystem writes are fsync'd before `close()` resolves;
- whether a partial failure in `Promise.all` leaves some writers reopened and others closed;
- whether checkpoint and stop can race, or how the coordinator serializes them;
- exact crash consistency if power is lost between writer close, segment catalogue update and next-segment initialization;
- the audio helper's exact flush/close durability guarantees;
- whether the camera directory branch is fully included in all recovery/export paths.

These need targeted fixtures or runtime observation before claiming byte-for-byte durability parity.

## 6. Source anchors

- `checkpointRecording`: `analysis/1.72-pseudo.js`, 933604–934029.
- Detailed corrected checkpoint order, schedule modes, failure continuation and possible truncation: [CHECKPOINT_SEGMENT_ROTATION_DEEP_DIVE_1.72.md](CHECKPOINT_SEGMENT_ROTATION_DEEP_DIVE_1.72.md).
- `stopRecording`: `analysis/1.72-pseudo.js`, 934030 onward.
- `splitRecording`: `analysis/1.72-pseudo.js`, 1443883–1444160.
- `writePerSegmentFiles`: `analysis/1.72-pseudo.js`, 1441680–1441712.
- `segmentTitle`: `analysis/1.72-pseudo.js`, 1441714–1441748.
