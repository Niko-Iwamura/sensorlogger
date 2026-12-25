# Checkpoint, segment rotation and stop lifecycle — original Sensor Logger 1.72

Date: 2026-12-15  
Reference: original Sensor Logger 1.72 Hermes pseudo-source in `analysis/1.72-pseudo.js`.

Scope: local recording lifecycle only. Cloud upload, streaming and MQTT are not treated as rebuild requirements.

## 1. Checkpoint has conditional audio and CSV branches

The checkpointRecording inner generator is HBC Function #34603 at offset 0x0086c9d5 (pseudo-source 933604–934029). A later raw-HBC state-machine trace shows that it is not one unconditional source-writer rotation followed by microphone finalization.

### Active audio URI and enabled Microphone

1. Read the current Expo Audio.Recording object from parent environment slot 14.
2. If getURI() is non-null, call parent slot 36: stopAudio({keepSessionActive:true}).
3. After that Promise resolves, find the enabledSensors entry named Microphone.
4. If present, call parent slot 34: setupAudio(microphoneDescriptor). This wrapper invokes setupAudioInner, which prepares and starts another Expo Audio.Recording.
5. The checkpoint generator completes through this audio reinitialization branch. It does not enter the normal per-source CSV Promise.all rotation or the rewriteMetadata completion leg.

### No active audio URI, or active audio without a Microphone descriptor

The generator calls getRecordingMeta() and makeCurFileDir(new Date()). makeCurFileDir creates a new UTC-named directory and updates curFileDir. It then enters the ordinary per-source CSV rotation branch.

For each enabled sensor:

1. Normalize the name for the writer-map key.
2. Look up the active writer.
3. If one exists, await close().
4. Clear the writer-map entry only after close resolves.
5. Create/open a CSV under the newly selected curFileDir and install the new writer.

These per-source tasks are joined through Promise.all. A rejection rejects the aggregate, but sibling operations already launched are not cancelled or rolled back.

The source does not show Android sensor listeners being stopped/re-registered for this writer rotation. Native acquisition remains a separate lifecycle.

The writer-map gap remains a confirmed event-loss window: after the old close resolves and before the replacement is installed, onNewData returns when the writer-map entry is absent.

The CSV-rotation branch reaches rewriteMetadata and emits the Checkpoint diagnostic after Promise.all succeeds. The active-audio + Microphone branch completes through its audio reinitialization leg instead.

**Evidence and bytecode anchors:** see [MICROPHONE_CHECKPOINT_PERSISTENCE_1.72.md](MICROPHONE_CHECKPOINT_PERSISTENCE_1.72.md), especially HBC Function #34603 offsets 0x023e–0x02b8 (audio URI/stop), 0x0197–0x01e1 (Microphone lookup/setupAudio), 0x025a–0x029e (makeCurFileDir) and 0x0115–0x0169 (CSV Promise.all).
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
- On the ordinary CSV-rotation branch, checkpoint waits for all source writer close/reopen tasks before segment bookkeeping proceeds. The active-microphone branch instead finalizes/reinitializes audio and skips that CSV Promise.all path.
- Segment catalogue metadata and tags must describe the segment actually written.
- Audio/microphone finalization must use its own lifecycle and must not be silently omitted from a recording just because ordinary CSV writers have closed.
- Stop must close every active writer and complete source-specific teardown before marking the recording finalized.
- A writer-close failure must remain observable. Do not report a fully finalized recording merely because the stop button was pressed.

Recommended native design: a single serialized recording coordinator owns the current segment, source-writer registry, checkpoint mutex, segment catalogue update and stop state transition. Sensor callbacks should enqueue immutable events into that coordinator; they should not manipulate file handles directly.

## 5. Outstanding validation (not proven by static source)

The decompiled JavaScript does not establish:
- the exact on-device result of both checkpoint branches, including the new curFileDir and whether any unexpected path state can still cause same-path CSV replacement;
- whether all native filesystem writes are fsync'd before `close()` resolves;
- whether a partial failure in `Promise.all` leaves some writers reopened and others closed;
- whether checkpoint and stop can race, or how the coordinator serializes them;
- exact crash consistency if power is lost between writer close, segment catalogue update and next-segment initialization;
- repeated active-microphone checkpoint/final-stop moves to the fixed Microphone.mp4 destination; native mv deletes an existing destination before rename, so prior audio may be replaced (see [microphone checkpoint persistence](MICROPHONE_CHECKPOINT_PERSISTENCE_1.72.md));
- the audio helper's exact flush/close durability guarantees;
- whether the camera directory branch is fully included in all recovery/export paths.

These need targeted fixtures or runtime observation before claiming byte-for-byte durability parity.

## 6. Source anchors

- `checkpointRecording`: `analysis/1.72-pseudo.js`, 933604–934029.
- Detailed conditional checkpoint branch, CSV directory rotation and failure continuation: [CHECKPOINT_SEGMENT_ROTATION_DEEP_DIVE_1.72.md](CHECKPOINT_SEGMENT_ROTATION_DEEP_DIVE_1.72.md).
- Active microphone stop/reinitialize and same-destination media replacement risk: [MICROPHONE_CHECKPOINT_PERSISTENCE_1.72.md](MICROPHONE_CHECKPOINT_PERSISTENCE_1.72.md).
- `stopRecording`: `analysis/1.72-pseudo.js`, 934030 onward.
- `splitRecording`: `analysis/1.72-pseudo.js`, 1443883–1444160.
- `writePerSegmentFiles`: `analysis/1.72-pseudo.js`, 1441680–1441712.
- `segmentTitle`: `analysis/1.72-pseudo.js`, 1441714–1441748.
