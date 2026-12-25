# Sensor Logger Android 1.72 — segment catalogue identity and path deduplication

**Target:** original Android APK 1.72 only  
**Branch:** inspect-original-apks  
**Evidence:** raw HBC cross-referenced against reconstructed pseudo-source  
**Runtime validation:** not performed

This report records how splitRecording's segment updates reach the recordings catalogue, and how the reducer decides whether to add an entry. The reducer uses exact path-string identity only. It does not use segment number, title, timestamp or object identity.

The source proves a conditional deduplication risk: if repeated split calls pass a recording object whose path already exists in state.recordings, addRecording returns the unchanged state, so the changed title/tags/study metadata are not inserted as another catalogue entry. The path producer for every scheduled split callback argument is not yet fully mapped, so this report does not claim that every real split collides.

## 1. addRecording reducer: exact identity rule

Public action wrapper:

- HBC Function #13691, offset 0x005dd2b2, 27 bytes, 3 parameters.
- Pseudo-source action factory around 570760–570790.

It creates an action which is handled by the reducer function #25687:

- HBC Function #25687, offset 0x0072d78d, 72 bytes, 2 parameters.
- Pseudo-source 570767–570800.

The reducer does the equivalent of:

    addRecordingReducer(state, recording):
        existing = state.recordings.find(
            candidate => candidate.path === recording.path
        )

        if existing:
            return state

        return {
            ...state,
            recordings: [recording, ...state.recordings]
        }

The predicate is HBC Function #32609 at offset 0x00829c42 (26 bytes). Its bytecode loads:

1. candidate object's path;
2. captured recording object's path;
3. strict equality comparison.

There is no merge/update path when a matching path is found. The existing row is left untouched, including its previous title/tags/metadata.

## 2. splitRecording: what it mutates before addRecording

The split closure is HBC Function #21616, created by parent component Function #3020 and stored in parent environment slot 153.

Its inner async generator is:

- HBC Function #35910, offset 0x008ac462, 921 bytes, 3 parameters.
- Pseudo-source 1443883–1444170.

On its successful bookkeeping path (pseudo-source case 232 onward), after awaiting checkpointRecording, it:

1. Advances the shared segment counter (parent slot 138).
2. Appends the supplied recording object's current path to the segment-path list (parent slot 139).
3. Calls segmentTitle(counter, recording), using parent slot 151.
4. Assigns the returned text to recording.title.
5. If a camera recorder object is present, reads info() and assigns recording.stream.
6. Merges getStudyMeta(...) into the recording object.
7. Constructs a replacement tags array from the recording's current tags and configured extraTags.
8. Calls addRecording(userId, recording), loading the user ID and recording object from parent slots 1 and 2 respectively.

The key negative fact: this split generator does **not** assign a new value to recording.path anywhere in the traced successful bookkeeping path. The path is read for segmentPaths, but not replaced with the newly advanced recording-manager curFileDir.

The addRecording call site is pseudo-source around 1444047, within the bookkeeping range 1443977–1444053.

## 3. Scheduled split callback argument flow — partially resolved

The Relative-mode timer callback is Function #38107 at offset 0x009004c6 (43 bytes). Its raw HBC:

    GetParentEnvironment depth 0
    GetParentEnvironment depth 1
    LoadFromEnvironment depth 1, slot 152  // splitRecording
    LoadFromEnvironment depth 0, slot 1
    LoadFromEnvironment depth 0, slot 2
    Call3(splitRecording, slot1, slot2)

The Time-of-Day scheduler uses scheduleNext (Function #38105 at 0x0090038f) and timer wrappers #38106/#38108; the callback path reaches the same split closure.

This proves that the two split arguments are captured values from a parent environment, rather than freshly computed from the current segment counter inside Function #38107. The environment at depth 0 is supplied to the callback closure by runRecordingStart. The exact upstream producer mapping for its slots 1 and 2 is not fully proven in this report.

**Unresolved:** establish whether those captured values are (a) the original user ID and recording metadata object, (b) updated values whose path follows curFileDir, or (c) another object. Until the producer slots are mapped, do not claim every scheduled split passes the same recording.path.

## 4. Why this matters with the conditional checkpoint branches

The checkpoint generator has two main branches; see [MICROPHONE_CHECKPOINT_PERSISTENCE_1.72.md](MICROPHONE_CHECKPOINT_PERSISTENCE_1.72.md):

- No active audio URI, or no enabled Microphone after the active-audio stop: makeCurFileDir(new Date()) runs before ordinary CSV writer rotation and changes the recording manager's curFileDir.
- Active audio URI + enabled Microphone: stopAudio({keepSessionActive:true}) followed by setupAudio(Microphone); this branch does not advance curFileDir and does not rotate ordinary sensor CSV writers.

The splitRecording function's recording object path is not assigned from the updated curFileDir in the inspected function. Therefore two separate concepts must not be conflated:

- recording manager current output directory (curFileDir), which controls where new file writers/media destinations are created;
- catalogue object identity (recording.path), which addRecording uses to suppress duplicate entries.

A new current file directory does not automatically prove that the recording object passed to addRecording has a new path. Conversely, an unchanged current directory does not by itself prove a reducer collision unless the callback continues passing an already-catalogued path.

## 5. Conditional behavior table

| Input to addRecording | Reducer result | Consequence |
|---|---|---|
| No existing catalogue object with the same exact path | Prepends the supplied object | New catalogue entry appears |
| An existing object has the same exact path | Returns the original state unchanged | No new entry; updated title/tags/study metadata from this call are not stored |
| Same title, different path | Prepends the supplied object | Title does not deduplicate |
| Different title, same path | Returns original state | Title difference does not create another entry |

Path matching is strict equality; normalization, case folding, date comparison and segment-number comparison are not part of this reducer.

## 6. Rebuild implications

1. Give each persisted segment a stable unique path or segment ID. Do not rely on the display title to distinguish segments.
2. Keep the catalogue entry path aligned with the actual directory containing that segment's CSV/media files.
3. Treat current active output directory and catalogue identity as separate state fields.
4. When a segment is finalized, insert or update its catalogue record explicitly; do not silently discard changed title/tags when a path collision occurs.
5. Use an idempotency key for retried segment-finalization operations so an actual retry does not create duplicate catalogue records.
6. Preserve the original segment title format separately from path identity.

These are rebuild design requirements derived from the reducer contract, not claims about the original UI's visible behavior under repeated scheduled splits.

## 7. Remaining evidence

- [ ] Trace the creation/population of the runRecordingStart parent environment slots 1 and 2 captured by Function #38107.
- [ ] Establish whether the scheduled split callback always reuses an original recording object or receives an updated object after a prior split.
- [ ] On original APK, trigger multiple Relative checkpoints with microphone enabled and disabled; inspect catalogue item count, paths, titles and associated physical directories after each split.
- [ ] Repeat Time-of-Day mode where practical, and include a restart/recovery case.
- [ ] Verify whether the segment-path list is consumed by stop/end recording, exports, deletion or catalogue reconstruction; don't assume an array push alone causes a persistent path record.

## 8. Source anchors

| Behavior | Evidence |
|---|---|
| Split closure binding | Component HBC Function #3020 at 0x004f8251; stores splitRecording (#21616) in parent slot 153 |
| Split inner generator | HBC Function #35910 at 0x008ac462; pseudo-source 1443883–1444170 |
| Segment counter/path/title/metadata/tag mutation | HBC #35910; pseudo-source 1443977–1444053 |
| addRecording call from split | HBC #35910; pseudo-source around 1444047 |
| addRecording action wrapper | HBC Function #13691 at 0x005dd2b2 |
| addRecording reducer | HBC Function #25687 at 0x0072d78d; pseudo-source 570767–570800 |
| Exact path predicate | HBC Function #32609 at 0x00829c42 |
| Relative timer callback | HBC Function #38107 at 0x009004c6; raw call uses parent slot 152 and captured slots 1/2 |
| Time-of-Day scheduler | HBC Function #38105 at 0x0090038f plus timer wrappers #38106/#38108 |
| Checkpoint branch effects | [MICROPHONE_CHECKPOINT_PERSISTENCE_1.72.md](MICROPHONE_CHECKPOINT_PERSISTENCE_1.72.md) |

**Static result:** addRecording is path-keyed and does not merge an existing path; splitRecording changes display metadata but does not assign recording.path in its own bookkeeping path. **Unresolved:** whether the scheduled callback passes a stable/reused recording.path across splits. No runtime catalogue fixture was run.
