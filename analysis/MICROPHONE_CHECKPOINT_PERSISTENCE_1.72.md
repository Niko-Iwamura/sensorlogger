# Sensor Logger Android 1.72 — microphone checkpoint and segment persistence

**Target:** original Android APK 1.72 only  
**Branch:** inspect-original-apks  
**Evidence:** raw Hermes bytecode cross-checked against pseudo-source; native ReactNativeBlobUtil Smali  
**Runtime validation:** not performed

This report corrects an earlier oversimplification of checkpointRecording in both directions. The active-audio + enabled-Microphone route has an audio stop/reinitialize stage, but that stage is not terminal: after setupAudio resolves, the generator rejoins the common getRecordingMeta → makeCurFileDir → per-source CSV Promise.all → rewriteMetadata path. The current temporary audio file is moved into the directory that is current before the advance; after the recorder is restarted, curFileDir advances before the next checkpoint. Successive microphone intervals therefore normally land in different segment directories even though each directory uses the same basename Microphone.mp4.

The audio final path is built from the current curFileDir and uses the basename Microphone.<extension> within that segment directory. The native move helper deletes an existing destination before renaming the new temporary file. However, the successful checkpoint state machine advances curFileDir after each audio stop/restart; the next audio interval is later finalized under the next segment directory. Therefore the repeated basename normally resolves to different full paths. Replacement is possible only when the same full destination is reused, such as a failure/retry edge, and requires a targeted failure fixture.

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

When the current Audio.Recording exists and getURI() returns a value, checkpoint first calls:

    stopAudio({ keepSessionActive: true })

It then resumes through the state-1 branch and searches enabledSensors for the exact descriptor name Microphone.

- If Microphone exists, it calls parent slot 34: setupAudio(microphoneDescriptor), stores checkpoint program state 3, and yields that Promise.
- After setupAudio resolves normally, the generator does not return. The state-3 continuation resumes through the ordinary checkpoint continuation at HBC 0x00ee–0x00f2 and falls through to 0x025a for a normal .next() resume.
- That continuation calls getRecordingMeta() (parent slot 23), then makeCurFileDir(new Date()) (parent slot 32), stores the next program state and yields the directory operation.
- On the next normal resume, the state-2 continuation enters the shared per-source CSV Promise.all at 0x0115–0x0169. After it resolves, the common completion leg runs rewriteMetadata and emits the Checkpoint diagnostic (0x005e–0x00d0).
- If Microphone is absent, the active-audio branch falls through to the same getRecordingMeta / makeCurFileDir / CSV-rotation path without reinitializing Microphone.

Raw HBC Function #34603:
- enabledSensors.find with name === Microphone: 0x0197–0x01ba.
- load parent slot 34 and call setupAudio: 0x01c9–0x01d1.
- store program state 3 and yield setupAudio: 0x01d6–0x01eb.
- state-3 dispatch target: 0x004c → 0x00ee.
- normal continuation after the setupAudio await: 0x00ee–0x00f2 → 0x025a.
- common getRecordingMeta and makeCurFileDir: 0x025a–0x029e.
- shared CSV writer rotation after the directory await: state-2 dispatch to 0x0115–0x0169.
- shared rewriteMetadata / Checkpoint diagnostic completion: 0x005e–0x00d0.

The normal-resume mode is distinct from generator throw/return modes: the branch at 0x00ee sends a thrown await into the error path and a generator return into the return path; ordinary Promise fulfillment continues to 0x025a. This is why the active-audio branch rejoins the ordinary directory and CSV rotation rather than terminating after setupAudio.

### 2.2 No-active-audio / no-Microphone branch

When no Audio.Recording URI is available, or the active-audio path finds no Microphone descriptor, the generator calls:

    getRecordingMeta()
    makeCurFileDir(new Date())

The makeCurFileDir helper creates the new UTC-named directory and updates the recording manager's curFileDir closure. It uses UTC date components to build YYYY-MM-DD_HH-MM-SS.

The generator then enters the sensor-writer rotation state.

### 2.3 Shared directory and CSV writer rotation after audio handling

The per-source CSV Promise.all is a shared later state. All successful paths reach it:

- No active audio URI: call getRecordingMeta(), then makeCurFileDir(new Date()), then rotate CSV writers.
- Active audio URI + enabled Microphone: stop the current audio file, restart Microphone capture, then call getRecordingMeta(), makeCurFileDir(new Date()), and rotate CSV writers.
- Active audio URI but no enabled Microphone descriptor: fall through to getRecordingMeta(), makeCurFileDir(new Date()), and rotate CSV writers.

Raw HBC Function #34603:
- Audio restart state is set and yielded at 0x01d6–0x01eb.
- State-3 normal resume branches to 0x025a; it is not a terminal return.
- Common metadata snapshot and directory advance: 0x025a–0x029e.
- Shared per-source CSV Promise.all: 0x0115–0x0169.
- Shared rewriteMetadata and Checkpoint diagnostic after Promise.all: 0x005e–0x00d0.

The per-source callback is HBC Function #37536 at offset 0x008e9663. It closes/clears existing writer-map entries, opens replacement CSV streams under the newly advanced curFileDir, and stores the new writers.

### 2.4 Correction: the earlier active-Microphone bypass conclusion was wrong

The first analysis stopped at the setupAudio yield and treated it as a terminal audio-only branch. The generator state machine shows another normal continuation:

1. At 0x01c9–0x01d1, checkpoint calls setupAudio(microphoneDescriptor).
2. At 0x01d6–0x01eb, it stores state 3 and yields that Promise.
3. On ordinary Promise fulfillment, state-3 dispatch reaches 0x00ee. The throw/return-mode guards do not match a normal .next() resume, so execution continues to 0x025a.
4. At 0x025a–0x0268, it calls getRecordingMeta() and stores the fresh metadata snapshot.
5. At 0x0270–0x029e, it constructs Date, calls makeCurFileDir(new Date()), stores state 2 and yields.
6. State 2 subsequently enters the shared CSV Promise.all at 0x0115–0x0169.
7. After Promise.all resolves, the common rewriteMetadata / Checkpoint diagnostic completion leg runs at 0x005e–0x00d0.

The no-active-audio branch enters the same common metadata/directory path directly. Thus every successful checkpoint branch in the recovered state machine reaches directory advance and ordinary CSV writer rotation. The active-Microphone route adds audio stop/restart before that shared continuation; it does not bypass it.

The common metadata snapshot is captured before curFileDir advances. stopAudio has already moved the just-finished audio file to <recordingsRoot>/<old-curFileDir>/Microphone.mp4; makeCurFileDir then advances curFileDir before the next audio interval is later finalized. Therefore normal successive microphone checkpoints use different full paths (different segment directories), although each segment folder contains a file named Microphone.mp4.

The shared writer factory still opens CSV streams with append=false. The earlier unconditional same-path CSV truncation theory remains disproven because the shared directory transition occurs before replacement writer creation.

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

## 6. Repeated microphone checkpoint: normal per-segment directory progression

On a successful active-audio + enabled-Microphone checkpoint:

1. checkpoint calls stopAudio({keepSessionActive:true});
2. stopAudio moves the current temporary audio file to <recordingsRoot>/<curFileDir>/Microphone.mp4;
3. checkpoint calls setupAudio(microphoneDescriptor), preparing/starting the next temporary audio recording;
4. after setupAudio resolves, checkpoint resumes through getRecordingMeta() and makeCurFileDir(new Date());
5. curFileDir advances to the next segment directory;
6. the shared CSV writer Promise.all and rewriteMetadata completion path then run;
7. splitRecording continues its segment counter/path/title/study/tag/catalogue bookkeeping using the metadata snapshot for the directory just completed.

At the following checkpoint, the next temporary audio file is moved under the then-current (new) curFileDir. Thus the usual successful sequence does not repeatedly target the same <recordingsRoot>/<curFileDir>/Microphone.mp4 full path. The basename repeats, but the segment directory changes.

**Corrected conclusion:** the static evidence does not establish a normal repeated-checkpoint audio overwrite defect. The native mv implementation still deletes an existing destination before rename, so reuse of the same full destination path would replace prior contents; however, the ordinary successful state machine advances the directory between audio finalizations. Treat destination replacement as a conditional failure/reuse edge, not the expected successful path.

A directory-advance failure, an interrupted/failed checkpoint, duplicate checkpoint execution within the same timestamp directory, or finalization retry could still leave a same-destination collision. Those are failure-path questions, not evidence that normal successive microphone checkpoints overwrite one another.

### Supplied export observation

The supplied 1.72 export contains one root-level Microphone.mp4 alongside a separate Microphone.csv metering stream. This confirms the final audio destination shape for that recording. It does not show multiple checkpoints or prove that earlier audio segments were overwritten.

## 7. Relationship to segment bookkeeping

splitRecording (HBC #35910; pseudo-source 1443883–1444170):

1. awaits checkpointRecording({});
2. catches checkpoint errors and captures them;
3. continues segment counter/path/title/study/tag/catalogue bookkeeping;
4. in its non-Camera branch invokes writePerSegmentFiles; in the alternative branch creates the Camera directory.

The value returned by checkpointRecording on the successful active-Microphone route is the same fresh getRecordingMeta snapshot returned by the shared directory-advance path, not the result of setupAudio. The setupAudio await is an intermediate state. The snapshot identifies the directory that just received the finalized audio file, and the next directory is made current before the next audio interval is captured/finalized.

The segment catalogue update still does not prove that the media file is playable or that native mv succeeded. Keep media finalization errors, destination delete/rename failures and process-death windows as runtime checks. But do not infer normal same-path replacement from the repeated basename alone: the enclosing segment directory is part of the full destination path.

The sidecar helper's closure binding and empty descriptor state on the normal completed-start path are documented in [CHECKPOINT_SEGMENT_SIDECAR_CALLGRAPH_1.72.md](CHECKPOINT_SEGMENT_SIDECAR_CALLGRAPH_1.72.md).

## 8. Required original-APK fixtures

1. Microphone enabled, normal quality: record audio, trigger checkpoint 1, export/hash the first segment directory's Microphone.mp4; continue, trigger checkpoint 2, export/hash the second segment directory's Microphone.mp4. Verify that both distinct files exist and are playable.
2. After checkpoint 2, normal-stop the recording. Verify the currently active audio interval is finalized into the latest segment directory and does not replace the earlier segment file.
3. Microphone quality=disable: confirm temp media is unlinked and no durable Microphone.mp4 is retained.
4. Microphone disabled: verify the same common metadata/directory advance and CSV rotation occur without audio stop/restart.
5. Active audio recorder with getURI()==null: capture which branch is taken and whether a fresh directory is created.
6. Force or instrument a makeCurFileDir failure after audio stop/restart; determine whether the next attempt can reuse the same full Microphone.mp4 destination. Do this only in a controlled harness.
7. Test native destination-delete and rename failure only with a controlled test harness.
8. Record sensor writer hashes, Metadata.csv timestamps, directory listings, segment catalogue entries, each MP4 hash and playable duration before/after every branch.

For each fixture record APK SHA-256, device/Android build, microphone quality, enabled descriptors, checkpoint mode, operation sequence, directory inventory, audio playback/duration and file hashes.

## 9. Static result and rebuild implications

- Checkpoint has distinct active-audio and no-active-audio branches; do not model it as one unconditional Promise.all.
- The active-audio + enabled-Microphone branch stops/finalizes the current audio file, restarts recording, then rejoins getRecordingMeta → makeCurFileDir → CSV Promise.all → rewriteMetadata.
- Successful audio checkpointing uses the old current segment directory for the file being finalized, then advances curFileDir before the next audio interval is later finalized. The repeated Microphone.mp4 basename is scoped by distinct segment directories.
- Native mv still deletes an existing destination before rename. Preserve each segment directory and surface finalization/move failures; do not rely on basename uniqueness alone.
- A rebuild should preserve the original per-segment directory structure or use an equally collision-safe media naming scheme and propagate failure/rollback information.
- Keep microphone dBFS events and audio media as separate outputs.
- Do not claim segment durability based only on the catalogue update.

**No Kotlin implementation changes. No runtime/device fixture was run in this analysis step.**
