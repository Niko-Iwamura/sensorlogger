# Sensor Logger Android 1.72 — microphone checkpoint and segment persistence

**Target:** original Android APK 1.72 only  
**Branch:** inspect-original-apks  
**Evidence:** raw Hermes bytecode cross-checked against pseudo-source; native ReactNativeBlobUtil Smali  
**Runtime validation:** not performed

This report corrects an earlier oversimplification of checkpointRecording. The 1.72 checkpoint generator is a state machine with distinct active-audio and no-active-audio paths. If an active Expo Audio.Recording URI exists and the enabled descriptor list includes Microphone, the generator finalizes the current audio file and reinitializes the recorder; it does not enter the ordinary per-source CSV close/reopen Promise.all path. If there is no active audio URI, it creates a new current recording directory and then takes the CSV writer rotation path.

The audio final path is built from the current curFileDir and has no segment-specific filename. The native move helper deletes an existing destination before renaming the new temporary file. Repeated microphone checkpoints can therefore replace the previous Microphone.mp4 in the same directory. This is a static data-loss risk requiring an original-device fixture.

## 1. Recording-manager closure bindings

The parent recording-manager factory is HBC Function #1994 at offset 0x004a431b.

| Parent environment slot | Helper | HBC function |
|---:|---|---:|
| 23 | getRecordingMeta | #16114 |
| 24 | getAudioPaths | #16115 |
| 32 | makeCurFileDir | #16120 |
| 34 | setupAudio | #16122 |
| 35 | setupAudioInner | #16123 |
| 36 | stopAudio | #16124 |
| 38 | writeMetadata | #16125 |
| 39 | rewriteMetadata | #16126 |

Raw HBC Function #1994 creates/stores these closures in the following bytecode ranges: getAudioPaths 0x30–0x35; makeCurFileDir 0x4b–0x50; setupAudio/setupAudioInner 0x54–0x62; stopAudio 0x66–0x6b; metadata helpers 0x6f–0x7d.

This parent-slot map is important: decompiler-local closure slot numbers inside nested functions are not interchangeable with parent environment slot numbers.

## 2. Checkpoint state machine: actual branch order

Checkpoint inner generator:

- HBC Function #34603
- Offset 0x0086c9d5
- Pseudo-source begins at 933604.

The initial state is 0. Its first branch checks the current Expo Audio.Recording object in parent slot 14:

1. If there is no Audio.Recording object, proceed to makeCurFileDir.
2. If there is an Audio.Recording object, call getURI().
3. If getURI() is null, proceed to makeCurFileDir.
4. If getURI() is non-null, invoke stopAudio({keepSessionActive:true}) and yield that asynchronous operation.

Raw HBC Function #34603 anchors:

| Operation | Function-relative HBC offset |
|---|---:|
| Initial state dispatch | 0x0000–0x005a |
| Load current Audio.Recording from parent slot 14 | 0x023e |
| Call getURI() | 0x0248–0x0252 |
| Test URI for non-null | 0x0256 |
| Active-audio branch: load parent slot 36 (stopAudio) | 0x02ae |
| Pass keepSessionActive:true and call stopAudio | 0x02b2–0x02b8 |
| No-active-URI branch: load parent slot 23 (getRecordingMeta) | 0x025a–0x0268 |
| Create Date and call parent slot 32 (makeCurFileDir) | 0x0270–0x028f |
| Set next state to writer-rotation stage | 0x0294–0x029e |

### 2.1 Active audio URI branch

When the current Audio.Recording exists and getURI() returns a value, checkpoint calls:

    stopAudio({ keepSessionActive: true })

It then resumes through the state-1 branch. That branch searches enabledSensors for a descriptor whose name equals the literal Microphone.

- If Microphone exists, it calls parent slot 34: setupAudio(microphoneDescriptor). It sets the generator to the audio-reinitialization completion state.
- If Microphone is absent, it falls back to makeCurFileDir and continues into CSV writer rotation.

Raw HBC:
- enabledSensors.find with name === Microphone: Function #34603, 0x0197–0x01ba.
- load parent slot 34 and call setupAudio with the found descriptor: 0x01c9–0x01d1.
- set the generator state to 3: 0x01d6–0x01e1.

### 2.2 No-active-audio / no-Microphone branch

When no Audio.Recording URI is available, or the active-audio path finds no Microphone descriptor, the generator calls:

    getRecordingMeta()
    makeCurFileDir(new Date())

The makeCurFileDir helper creates the new UTC-named directory and updates the recording manager's curFileDir closure. It uses UTC date components to build YYYY-MM-DD_HH-MM-SS.

The generator then enters the sensor-writer rotation state.

### 2.3 Ordinary CSV writer rotation is a separate state

The per-source CSV Promise.all is reached from checkpoint generator state 2, not unconditionally from the active-audio path.

Raw HBC Function #34603:

- At 0x0115–0x0169, loads enabledSensors, maps the per-source close/reopen operation and calls Promise.all.
- The per-source callback is HBC Function #37536 at offset 0x008e9663.
- After starting the aggregate, it stores state 4 at 0x0151–0x015f and yields.
- When that aggregate resolves, the default completion leg loads parent slot 39 and calls rewriteMetadata, then emits the Checkpoint diagnostic (0x005e–0x00d0).

### 2.4 Correction: the earlier unconditional CSV-truncation conclusion was wrong

The previous checkpoint report assumed every checkpoint ran the CSV Promise.all and reopened the same curFileDir path. The HBC state dispatch disproves that unconditional assumption:

- If the no-audio branch is taken, makeCurFileDir(new Date()) runs before CSV rotation. The replacement writers use the newly updated curFileDir, not the prior directory.
- If the active-audio + Microphone branch is taken, the generator finalizes/reinitializes audio and exits through its audio branch; it does not execute the ordinary CSV writer Promise.all branch or the rewriteMetadata completion leg.
- If active audio exists but no Microphone descriptor is found, the generator creates a new curFileDir and then takes the ordinary CSV rotation path.

Therefore the static evidence does **not** support the earlier statement that every scheduled checkpoint truncates existing CSV files. The shared writer factory still uses append=false, but the normal CSV-rotation branch first changes curFileDir. The suspected same-path CSV truncation must be removed as a confirmed defect and retained only as a regression fixture for unusual states where the path has not advanced.

## 3. setupAudio is a serialized wrapper around setupAudioInner

HBC:
- setupAudio wrapper: Function #34607, offset 0x0086d8b2.
- setupAudioInner: Function #34608, offset 0x0086d9dd.

The wrapper loads parent environment slot 35 and calls setupAudioInner with its argument (Function #34607 bytecode 0x009c–0x00a5).

setupAudioInner manages the Expo Audio.Recording instance:
- creates a new Audio.Recording object;
- sets the progress update interval to 100 ms and installs the recording-status callback;
- chooses HIGH_QUALITY only when quality === lossless; otherwise LOW_QUALITY;
- supplies the captured discardAudio option (false in the normal app setup);
- calls prepareToRecordAsync();
- its continuation calls startAsync() on the prepared recording;
- when an existing recording object is present, it retrieves its URI and calls stopAndUnloadAsync(), with a catch that suppresses that old-recorder cleanup failure before proceeding through reconfiguration.

The wrapper is a sequencing layer. Checkpoint calls it to reinitialize microphone capture after its active-audio stop branch. It is not the helper that moves the old audio file into the recording directory.

## 4. stopAudio moves the current temporary media file to Microphone.<extension>

HBC:
- getAudioPaths: Function #16115; pseudo-source 931255–931295.
- stopAudio: Function #16124; pseudo-source 932254–932555.
- inner stopAudio generator: Function #34609; offset 0x0086de3f.

getAudioPaths(uri) strips the file:// prefix and derives:

    <recordingsDocumentRoot>/<curFileDir>/Microphone.<extension>

The extension is taken from the temporary URI. The path uses the current curFileDir and contains no split counter, segment title or per-segment index.

stopAudio:
1. Reads the current recorder URI.
2. Calls getAudioPaths(uri), retaining the temporary URI and final audioPath.
3. Calls stopAndUnloadAsync({keepSessionActive: option.keepSessionActive}).
4. When audioFileEnabled is true, calls fs.mv(uri, audioPath).
5. Otherwise, when discardAudio is false, calls fs.unlink(uri).
6. Catches the media finalization/move error, captures/logs it, and has no proven retry fallback.

The normal checkpoint active-audio branch passes keepSessionActive:true. The normal stopRecording path separately calls stopAudio() with no arguments when the current recorder has a URI.

## 5. Native mv destination semantics — replacement, not safe segment append

The 1.72 native bridge implementation is ReactNativeBlobUtil.mv(String source, String destination, Callback) in:

    analysis/native-adapters-smali/1.72/smali/com/ReactNativeBlobUtil/ReactNativeBlobUtil.smali

Important Smali lines:

| Lines | Operation |
|---|---|
| 7961–8002 | Verify source exists; otherwise callback error |
| 8016–8057 | Verify destination parent directory exists |
| 8068–8085 | If destination exists, call File.delete() |
| 8086–8091 | Call source.renameTo(destination) and capture Boolean |
| 8094–8128 | Report rename failure or empty-argument success |

The code does not append new audio bytes to the old Microphone.mp4. It attempts to delete the existing destination and then rename the new temporary source to that path.

The File.delete() Boolean is ignored. If deletion succeeds, the previous Microphone.mp4 is removed before the new file is moved. If deletion fails, renameTo may fail and produce "mv failed for unknown reasons". Therefore native fs.mv has destination-replacement semantics, not segment-preserving semantics.

## 6. Repeated microphone checkpoint: static data-loss risk

In the active-audio + Microphone branch:

1. checkpoint calls stopAudio({keepSessionActive:true});
2. stopAudio moves the current temporary audio file to <recordingsRoot>/<curFileDir>/Microphone.mp4;
3. checkpoint calls setupAudio(microphoneDescriptor), preparing/starting another temporary audio recording;
4. the checkpoint state machine completes through its audio branch, without the ordinary CSV Promise.all rotation or Metadata rewrite leg;
5. splitRecording then continues its segment counter/path/title/catalogue bookkeeping after the checkpoint Promise resolves.

The splitRecording function does not call makeCurFileDir itself. In the active-audio branch of checkpointRecording, the state machine calls stopAudio and setupAudio; it does not call makeCurFileDir. The curFileDir used by getAudioPaths therefore remains unchanged on that branch.

On a later checkpoint or final stop, the next temporary audio file is again moved to the same Microphone.mp4 path. Native mv attempts to delete that destination before rename. This can replace the prior checkpoint's audio file rather than preserve a separate media file for each catalogue segment.

This is a **static, branch-specific data-loss risk**. Actual file deletion, rename success and user-visible segment contents require an original-APK fixture. It is not a runtime-observed loss.

### Supplied export observation

The supplied 1.72 export contains one root-level Microphone.mp4 alongside a separate Microphone.csv metering stream. This confirms the final audio destination shape for that recording. It does not show multiple checkpoints or prove that earlier audio segments were overwritten.

## 7. Relationship to segment bookkeeping

splitRecording (HBC #35910; pseudo-source 1443883–1444170):

1. awaits checkpointRecording({});
2. catches checkpoint errors and captures them;
3. continues segment counter/path/title/study/tag/catalogue bookkeeping;
4. in its non-Camera branch invokes writePerSegmentFiles; in the alternative branch creates the Camera directory.

The segment catalogue update is not proof that audio for every preceding segment still exists. In the active-microphone path, checkpoint media finalization and split catalogue bookkeeping are separate operations, and a later same-destination move can replace an earlier MP4.

The sidecar helper's closure binding and empty descriptor state on the normal completed-start path are documented in [CHECKPOINT_SEGMENT_SIDECAR_CALLGRAPH_1.72.md](CHECKPOINT_SEGMENT_SIDECAR_CALLGRAPH_1.72.md).

## 8. Required original-APK fixtures

1. Microphone enabled, normal quality: record audio, trigger one checkpoint, hash Microphone.mp4; continue, trigger a second checkpoint, hash the same destination; determine whether the first audio interval remains recoverable.
2. Microphone enabled, normal stop after one checkpoint: compare checkpoint output and final-stop output at the same Microphone.mp4 path.
3. Microphone quality=disable: confirm temp media is unlinked and no durable Microphone.mp4 is retained.
4. Microphone disabled: verify makeCurFileDir runs before ordinary per-source writer rotation and old CSV files remain in the previous directory.
5. Active audio recorder with getURI()==null: capture which branch is taken and whether a fresh directory is created.
6. Record sensor writer file hashes, Metadata.csv timestamps, directory listings and segment catalogue entries before/after each branch.
7. Test destination-delete and rename failure only with a controlled test harness.

For each fixture record APK SHA-256, device/Android build, microphone quality, enabled descriptors, checkpoint mode, operation sequence, directory inventory, audio playback/duration and file hashes.

## 9. Static result and rebuild implications

- Checkpoint has distinct active-audio and no-active-audio branches; do not model it as one unconditional Promise.all.
- In the active-audio + Microphone branch, audio is finalized to one fixed Microphone.<extension> path and the recorder is reinitialized; the ordinary CSV Promise.all and Metadata rewrite branch are not reached in the recovered state machine.
- In the no-active-audio branch, a new curFileDir is created before ordinary CSV writers rotate to the new segment directory. This corrects the former same-path CSV truncation conclusion.
- The native move operation deletes an existing destination before rename; it does not preserve previous checkpoint audio as a separately numbered segment.
- The rebuild should use unique per-segment media names or explicit segment directories, preserve previous media, and make finalization/move failure visible.
- Keep microphone dBFS events and audio media as separate outputs.
- Do not claim segment durability based only on the catalogue update.

**No Kotlin implementation changes. No runtime/device fixture was run in this analysis step.**
