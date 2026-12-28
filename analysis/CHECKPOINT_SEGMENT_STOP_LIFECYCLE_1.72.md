# Checkpoint, segment rotation and stop lifecycle — original Sensor Logger 1.72

Date: 2026-12-29  
Reference: original Sensor Logger 1.72 Hermes pseudo-source in `analysis/1.72-pseudo.js`.

Scope: local recording lifecycle only. Cloud upload, streaming and MQTT are not treated as rebuild requirements.

## 1. Checkpoint: audio prelude followed by shared CSV rotation

The checkpointRecording inner generator is HBC Function #34603 at offset 0x0086c9d5 (pseudo-source 933604–934029). Its state machine has a conditional audio prelude, but successful branches converge on the same metadata/directory/CSV-rotation completion path.

### 1.1 No active audio URI

The initial state reads the current Expo Audio.Recording object from parent environment slot 14 and calls getURI() when present.

If there is no recorder or getURI() returns null, the generator calls:

1. getRecordingMeta() (parent slot 23), obtaining a snapshot of the directory just completed;
2. makeCurFileDir(new Date()) (parent slot 32), creating and selecting the next UTC-named directory;
3. the shared per-source CSV writer-rotation stage.

### 1.2 Active audio URI

If getURI() is non-null, the generator first calls stopAudio({keepSessionActive:true}) (parent slot 36). It then searches enabledSensors for the exact descriptor name Microphone.

- If Microphone is present, it calls setupAudio(microphoneDescriptor) (parent slot 34), stores generator state 3 and yields that Promise.
- If Microphone is absent, it falls through to the common directory/CSV path without reinitializing Microphone.

**Important correction:** setupAudio is not the terminal checkpoint branch. On normal Promise fulfillment, state-3 dispatch reaches 0x00ee–0x00f2. The throw/return guards do not match an ordinary .next() resume, so execution continues to 0x025a. That continuation calls getRecordingMeta() and makeCurFileDir(new Date()), then the resumed state-2 path reaches the shared per-source CSV Promise.all at 0x0115–0x0169. After that Promise.all succeeds, the common rewriteMetadata / Checkpoint diagnostic leg runs at 0x005e–0x00d0.

Raw HBC anchors in Function #34603:

| Operation | Relative offset |
|---|---:|
| Current Audio.Recording lookup / getURI / non-null test | 0x023e–0x0256 |
| Active-audio stopAudio({keepSessionActive:true}) | 0x02ae–0x02b8 |
| Microphone descriptor lookup | 0x0197–0x01ba |
| setupAudio call | 0x01c9–0x01d1 |
| Store state 3 and yield setupAudio | 0x01d6–0x01eb |
| State-3 dispatch to normal continuation | 0x004c → 0x00ee |
| Normal fulfillment continuation | 0x00ee–0x00f2 → 0x025a |
| getRecordingMeta and makeCurFileDir | 0x025a–0x029e |
| Shared per-source CSV Promise.all | 0x0115–0x0169 |
| rewriteMetadata / Checkpoint diagnostic completion | 0x005e–0x00d0 |

This confirms that every successful normal checkpoint path reaches directory advance and ordinary CSV writer rotation. The active-Microphone route adds stop/reinitialize work before that shared continuation; it does not skip it.

### 1.3 Shared per-source CSV rotation

After makeCurFileDir has advanced curFileDir, the checkpoint maps enabledSensors and joins per-source operations through Promise.all. For each enabled source with an existing writer, it:

1. derives the lowercased writer-map key;
2. looks up the current writer and skips the source if none exists;
3. invokes and awaits close();
4. clears the writer-map entry only after close resolves;
5. constructs the replacement path under the newly selected curFileDir;
6. creates and stores the replacement writer.

The source does not show Android sensor listeners being stopped/re-registered for this writer rotation. Native acquisition remains a separate lifecycle.

The writer-map gap remains a confirmed event-loss window: after the old close resolves and before the replacement is installed, onNewData returns when the writer-map entry is absent.

Per-source tasks run through Promise.all. If one task rejects, the aggregate rejects, but sibling operations already launched are not cancelled or rolled back. splitRecording catches checkpoint errors and continues its segment bookkeeping; a catalogue update therefore does not prove that every source rotated successfully.

### 1.4 Microphone file path across the directory transition

In the active-audio path, stopAudio moves the just-finished temporary audio file under the old/current curFileDir as Microphone.<extension>. setupAudio then starts the next temporary audio interval. After setupAudio resolves, getRecordingMeta snapshots the old/current directory and makeCurFileDir advances curFileDir before the next audio interval is finalized.

Therefore successful successive microphone checkpoints normally use different full paths even though the basename repeats as Microphone.mp4. The native move helper deletes an existing destination before rename, so reusing the same full destination on a failure/retry edge can replace an earlier file. Do not treat same-basename files in different segment directories as a collision, and do not claim a normal successful checkpoint overwrites the prior segment.

### 1.5 Metadata rewrite

rewriteMetadata and the Checkpoint diagnostic are on the common completion leg after the per-source CSV Promise.all succeeds. Both the no-active-audio route and the active-audio + enabled-Microphone route reach this leg after directory advance and CSV rotation. The initial Metadata.csv write at recording start remains a separate operation.

**Evidence:** [MICROPHONE_CHECKPOINT_PERSISTENCE_1.72.md](MICROPHONE_CHECKPOINT_PERSISTENCE_1.72.md), especially HBC Function #34603 state-3 continuation and shared-path anchors above.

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
- Every successful checkpoint branch reaches the shared CSV rotation. With active audio and enabled Microphone, the branch first finalizes the current audio interval and restarts capture; after normal setupAudio fulfillment it rejoins getRecordingMeta → makeCurFileDir → CSV Promise.all → rewriteMetadata.
- Segment catalogue metadata and tags must describe the segment actually written.
- Audio/microphone finalization must use its own lifecycle and must not be silently omitted from a recording just because ordinary CSV writers have closed.
- Stop must close every active writer and complete source-specific teardown before marking the recording finalized.
- A writer-close failure must remain observable. Do not report a fully finalized recording merely because the stop button was pressed.

Recommended native design: a single serialized recording coordinator owns the current segment, source-writer registry, checkpoint mutex, segment catalogue update and stop state transition. Sensor callbacks should enqueue immutable events into that coordinator; they should not manipulate file handles directly.

## 5. Outstanding validation (not proven by static source)

The decompiled JavaScript does not establish:
- physical verification of directory names, catalogue paths, per-segment CSV bytes and microphone media output for both checkpoint branches; static control flow already establishes that normal successful active-Microphone checkpoints rejoin the shared directory/CSV rotation path;
- whether all native filesystem writes are fsync'd before `close()` resolves;
- whether a partial failure in `Promise.all` leaves some writers reopened and others closed;
- whether checkpoint and stop can race, or how the coordinator serializes them;
- exact crash consistency if power is lost between writer close, segment catalogue update and next-segment initialization;
- same-full-path microphone destination reuse on failure/retry or directory-advance failure; native mv deletes an existing destination before rename, but normal successful checkpoints advance to distinct segment directories (see [microphone checkpoint persistence](MICROPHONE_CHECKPOINT_PERSISTENCE_1.72.md));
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
