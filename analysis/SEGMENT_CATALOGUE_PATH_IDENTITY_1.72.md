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

## 3. Scheduled split callback argument flow — producer mapping partially recovered

The Relative-mode timer callback is Function #38107 at offset 0x009004c6 (43 bytes). Its raw HBC:

    GetParentEnvironment depth 0
    GetParentEnvironment depth 1
    LoadFromEnvironment depth 1, slot 152  // splitRecording
    LoadFromEnvironment depth 0, slot 1
    LoadFromEnvironment depth 0, slot 2
    Call3(splitRecording, slot1, slot2)

The Time-of-Day scheduler uses scheduleNext (Function #38105 at 0x0090038f) and timer wrappers #38106/#38108; the callback path reaches the same split closure.

### How the callback environment is built

The timer closure is created in runRecordingStart's inner generator, HBC Function #35908 at offset 0x008aa77d:

- At relative offset 0x122f, CreateClosure(function_id:38107) creates the split callback using an environment loaded from parent slot 19.
- That parent slot-19 environment is assembled in the generator's state-machine path around 0x1831–0x18a8.
- The generator copies argument-environment slots 0 through 10 into the callback environment. In particular:
  - 0x1848 loads slot 1 and 0x184c stores it as callback-environment slot 1.
  - 0x1850 loads slot 2 and 0x1854 stores it as callback-environment slot 2.
- Thus Function #38107's slots 1 and 2 are the corresponding runRecordingStart inner-generator arguments a1 and a2. They are not constructed from segment counter/path state within the timer callback.

### runRecordingStart caller mapping

The outer toggleRecording function is HBC Function #35906 at offset 0x008aa476. Its case 134 calls the runRecordingStart closure (parent component slot 148) with eleven arguments. The first three are:

    runRecordingStart(
        toggleRecording.a1,  // runRecordingStart a0
        toggleRecording.a2,  // runRecordingStart a1
        toggleRecording.a3,  // runRecordingStart a2
        ...
    )

The LoggerScreen component's HBC pseudo-source creates the toggleRecording call in its autoStart path (pseudo-source around 1448843). The 14 arguments passed to toggleRecording include, in positions 2 and 3, the values currently held in local registers r2 and r60. In that LoggerScreen function, r2 originated from the second useState result (pseudo-source around 1446547), while r60 is the second value returned from useStore() (around 1447034–1447044). The decompiler-level source does not label these values with stable semantic names, and the same minified register names are reused in nested closures.

**Important:** this demonstrates a concrete call chain, but does not yet justify naming runRecordingStart a1/a2 as a user ID and recording object. The currently recovered LoggerScreen producer values do not obviously match those semantic roles. This means the previous shorthand description of the split callback arguments as userId and recording must be treated as an interpretation of how splitRecording consumes them, not a fully proven upstream value identity.

The remaining step is to resolve the actual runtime types/values of these captured arguments at the UI/manager boundary, or establish that a different recording-start coordinator is responsible for normal scheduled splitting. Until then, the duplicate-path catalogue risk stays conditional and no duplicate-segment bug is claimed.

## 4. The segment-path array's consumer is a Stream metadata callback

The split generator appends each segment's supplied `recording.path` to parent environment slot 139 (the path list). This list is not used to construct local CSV/media filenames. Its recovered consumer is the stream-status callback created by `runRecordingStart`.

### 4.1 Array initialization and reset

The containing component is HBC Function #3020 at offset `0x004f8251`. Its constructor initializes slot 139 to an empty array at function-relative offsets:

- `0x0bd9`: `StoreNPToEnvironment slot 138` (segment counter initial value);
- `0x0bdd`: `NewArray`;
- `0x0be1`: `StoreToEnvironment slot 139`;
- `0x0be5`: `StoreNPToEnvironment slot 140`;
- `0x0be9`: `NewArray`;
- `0x0bed`: `StoreToEnvironment slot 141` (the separate sidecar descriptor array).

At the start workflow, inner generator #35908 (offset `0x008aa77d`) resets both arrays again:

- `0x0f40`: `NewArray`;
- `0x0f44`: store new array in parent slot 139;
- `0x0f48`: `NewArray`;
- `0x0f4c`: store new array in parent slot 141.

Thus slot 139 (segment paths) and slot 141 (optional JSON sidecar descriptors) are distinct arrays with distinct consumers. Do not conflate them.

### 4.2 splitRecording appends the previous path

The split generator is HBC Function #35910 at offset `0x008ac462`. On its segment bookkeeping path, raw bytecode at relative offsets `0x0fc–0x10e`:

1. Loads parent slot 139.
2. Reads its `push` method.
3. Loads the supplied recording object's `path`.
4. Pushes that path into slot 139.

This occurs before the split code computes the new segment title and calls `addRecording` (around offsets `0x123–0x208`). Pseudo-source around 1443977–1444053 shows the same sequence.

### 4.3 The sole recovered consumer: stream state becomes "streaming"

The start workflow installs a callback when it creates a stream subscription:

- Inner generator: HBC Function #35908 at offset `0x008aa77d`.
- Loads `createStream` from its stream provider and obtains the current stream object with `getStream()` (relative offsets around `0x1520–0x1534)).
- Creates callback HBC Function #38111 at relative offset `0x1539`.
- Calls `createStream(getStream(), callback)` at relative offset `0x153e`.
- Stores the returned subscription handle in parent slot 134.

Callback #38111 is HBC Function #38111 at offset `0x00900559`, 171 bytes, 2 parameters.

Its raw HBC control flow:

| Function-relative offset | Operation |
|---:|---|
| `0x11–0x1a` | Read callback argument `state`; return unless it equals literal `"streaming"` |
| `0x1e–0x34` | Add literal `"Stream"` to the captured `extraTags` set |
| `0x39–0x50` | Read `sessionId`; if non-null, call the helper that updates the current recording object's `recordingStream.sessionId` |
| `0x55–0x60` | Read parent slot 139 and check its `length`; return if no prior segment paths exist |
| `0x64–0x6a` | Require callback `sessionId` to be non-null |
| `0x6e–0x7f` | Copy slot 139 to a new array using array spread |
| `0x83–0x8e` | Create and call helper #39137 with that path-array copy and the captured owner key |

The helper #39137 is HBC Function #39137 at offset `0x0091be94`, 236 bytes. It iterates the copied paths. For each path:

1. Calls the captured catalogue manager's `getRecording(ownerKey, path)`.
2. Skips the path if there is no catalogue entry.
3. Skips the entry if its `stream` field is already non-null.
4. Otherwise calls `updateRecording(ownerKey, path, patch)`, where the patch:
   - sets `stream: { sessionId: callback.sessionId }`;
   - preserves existing tags (or starts with an empty list);
   - adds literal `"Stream"` only if it is not already present.

The helper uses `updateRecording`, not `addRecording`. The update is catalogue metadata only; it does not touch CSV writers, Metadata.csv, media file paths, file deletion or interrupted-recording recovery.

### 4.4 Meaning for the local recording/saving pipeline

The exact static purpose of slot 139 is now established: it retains segment path identifiers so that, if the associated Stream provider later reports a live `streaming` state with a session ID, the app can backfill that stream-session metadata and Stream tag onto already-created segment catalogue entries.

This behavior belongs to remote streaming/session metadata. It is outside the local-only rebuild scope (no cloud synchronization, HTTP streaming, external sharing or remote publishing). For local recording persistence:

- slot 139 is not the list that drives file creation or segment-directory rotation;
- it is not consumed by CSV writer close/open logic;
- it is not used by orphan recovery;
- it is not used by local camera/microphone file finalization;
- its only recovered consumer in this component is the `state === "streaming"` callback.

This is why the segment path list should be documented for completeness but does not add a local filesystem persistence requirement.

## 5. Why path identity still matters to addRecording

The checkpoint generator has two main branches; see [MICROPHONE_CHECKPOINT_PERSISTENCE_1.72.md](MICROPHONE_CHECKPOINT_PERSISTENCE_1.72.md):

- No active audio URI, or no enabled Microphone after the active-audio stop: makeCurFileDir(new Date()) runs before ordinary CSV writer rotation and changes the recording manager's curFileDir.
- Active audio URI + enabled Microphone: stopAudio({keepSessionActive:true}) followed by setupAudio(Microphone); this branch does not advance curFileDir and does not rotate ordinary sensor CSV writers.

The splitRecording function's recording object path is not assigned from the updated curFileDir in the inspected function. Therefore two separate concepts must not be conflated:

- recording manager current output directory (curFileDir), which controls where new file writers/media destinations are created;
- catalogue object identity (recording.path), which addRecording uses to suppress duplicate entries.

A new current file directory does not automatically prove that the recording object passed to addRecording has a new path. Conversely, an unchanged current directory does not by itself prove a reducer collision unless the callback continues passing an already-catalogued path.


## 6. Conditional behavior table

| Input to addRecording | Reducer result | Consequence |
|---|---|---|
| No existing catalogue object with the same exact path | Prepends the supplied object | New catalogue entry appears |
| An existing object has the same exact path | Returns the original state unchanged | No new entry; updated title/tags/study metadata from this call are not stored |
| Same title, different path | Prepends the supplied object | Title does not deduplicate |
| Different title, same path | Returns original state | Title difference does not create another entry |

Path matching is strict equality; normalization, case folding, date comparison and segment-number comparison are not part of this reducer.

## 7. Rebuild implications

1. Give each persisted segment a stable unique path or segment ID. Do not rely on the display title to distinguish segments.
2. Keep the catalogue entry path aligned with the actual directory containing that segment's CSV/media files.
3. Treat current active output directory and catalogue identity as separate state fields.
4. When a segment is finalized, insert or update its catalogue record explicitly; do not silently discard changed title/tags when a path collision occurs.
5. Use an idempotency key for retried segment-finalization operations so an actual retry does not create duplicate catalogue records.
6. Preserve the original segment title format separately from path identity.

These are rebuild design requirements derived from the reducer contract, not claims about the original UI's visible behavior under repeated scheduled splits.

## 8. Remaining evidence

- [x] Trace the raw producer path to the scheduled callback: #38107 slot1/slot2 copy runRecordingStart arguments a1/a2; #35906 passes toggleRecording arguments a2/a3 into those positions; LoggerScreen's autoStart callsite provides minified register values r2/r60. Their semantic identity remains unresolved.
- [ ] Establish whether the scheduled split callback always reuses an original recording object or receives an updated object after a prior split.
- [ ] On original APK, trigger multiple Relative checkpoints with microphone enabled and disabled; inspect catalogue item count, paths, titles and associated physical directories after each split.
- [ ] Repeat Time-of-Day mode where practical, and include a restart/recovery case.
- [ ] Verify whether the segment-path list is consumed by stop/end recording, exports, deletion or catalogue reconstruction; don't assume an array push alone causes a persistent path record.

## 9. Source anchors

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
| Segment-path list initialization | Component Function #3020 at 0x004f8251, offsets 0x0bdd–0x0be1 (slot 139); runRecordingStart #35908 at 0x008aa77d, offsets 0x0f40–0x0f44 resets slot 139 and 0x0f48–0x0f4c resets sidecar slot 141 |
| Segment-path append | splitRecording Function #35910 at 0x008ac462, offsets 0x0fc–0x10e load slot 139 and push the supplied recording.path |
| Stream-status callback registration | runRecordingStart Function #35908, offsets around 0x1520–0x153e calls createStream(getStream(), callback #38111) |
| Stream callback guard and path-list read | Function #38111 at 0x00900559, offsets 0x11–0x1a (state === "streaming"), 0x55–0x60 (slot 139 length), 0x64–0x8e (sessionId and helper call) |
| Historical segment stream backfill | Function #39137 at 0x0091be94, offsets 0x32–0xe3; getRecording(ownerKey,path), skip existing stream, updateRecording with sessionId and Stream tag |
| Checkpoint branch effects | [MICROPHONE_CHECKPOINT_PERSISTENCE_1.72.md](MICROPHONE_CHECKPOINT_PERSISTENCE_1.72.md) |

**Static result:** addRecording is path-keyed and does not merge an existing path; splitRecording changes display metadata but does not assign recording.path in its own bookkeeping path. The slot-139 segment-path list's sole recovered consumer is a remote Stream-state callback that backfills session metadata/tags onto old catalogue entries; it has no local persistence consumer. The scheduled callback's raw argument path is mapped to runRecordingStart a1/a2, but the LoggerScreen producer values are not semantically resolved. **Unresolved:** whether a real scheduled split passes an already-catalogued path. No runtime catalogue fixture was run.
