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

## 3. Scheduled split callback argument flow — arguments are not the successful catalogue inputs

The Relative-mode timer callback is Function #38107 at offset 0x009004c6 (43 bytes). Its raw HBC:

~~~text
GetParentEnvironment depth 0
GetParentEnvironment depth 1
LoadFromEnvironment depth 1, slot 152  // splitRecording
LoadFromEnvironment depth 0, slot 1
LoadFromEnvironment depth 0, slot 2
Call3(splitRecording, slot1, slot2)
~~~

The Time-of-Day scheduler reaches the same callback through #38105 and wrappers #38106/#38108.

The timer closure is created in runRecordingStart inner generator #35908 at relative offset 0x122f. During callback-environment construction around 0x1831–0x18a8, #35908 copies its argument-environment slots 1 and 2 into the callback environment's slots 1 and 2. These are runRecordingStart arguments a1 and a2; the callback does not derive them from the segment counter or current directory.

The split async wrapper #21616 at 0x006b8d71 uses generator wrapper #30369 at 0x007eb982. #30369 stores the two arguments it receives in its environment slots 0 and 1, then creates inner generator #35910 at 0x008ac462.

### 3.1 Successful branch uses separate helper and recording frames, but one recording object

The successful bookkeeping branch of #35910 begins at relative offset 0x0be. It loads captured frame references from parent slots **5** and **6**, plus the extra-tag set from slot **7**. The success path uses two different nested object references, and the raw HBC must not be collapsed into one presumed recording object:

1. At 0x105–0x10e, it loads **parent slot 6, nested slot 2**, reads that object's `.path`, and appends the value to the component's slot-139 segment-path list.
2. At 0x113–0x129, it reloads **parent slot 6, nested slot 2**, passes that object to `segmentTitle`, and assigns the returned value to its `.title`.
3. At 0x12f–0x161, optional Stream metadata is assigned to the same **parent-slot-6 / nested-slot-2** object.
4. At 0x17a–0x191, `Object.assign` instead loads its target from **parent slot 5, nested slot 2**, then merges study metadata into that object.
5. At 0x19f–0x1f0, the combined tags are assigned to the **parent-slot-5 / nested-slot-2** object's `.tags` field.
6. At 0x1f6–0x208, `addRecording` is loaded from parent slot 6, nested slot 38; its owner argument comes from parent slot 5, nested slot 1, and its recording argument comes from **parent slot 5, nested slot 2** (reloaded at 0x204).

The raw instructions therefore show two access paths: **slot 6 → nested slot 2** supplies `.path`, `.title` and optional `.stream`; **slot 5 → nested slot 2** supplies the study-metadata/tag mutations and the recording argument passed to `addRecording`. These are distinct captured frame references. The bytecode establishes that each operation reloads its stated frame/slot, but it does not establish whether the two resulting JavaScript object values alias the same object. The successful path also does not read #30369's wrapper argument slots 0/1. The alternate/error path around #35910 0x22b onward reads a different outer environment and must not be projected onto the successful catalogue-write path.

**Boundary:** within-call object identity between the slot-6 path/title/stream object and the slot-5 catalogue object remains unproven. Nor does this trace establish whether either nested object or its `.path` is replaced between scheduled checkpoint callbacks. The timer's two arguments are not the direct values used by the successful branch.

### 3.2 Provenance of the two captured frame references

The raw wrapper/generator chain narrows the unresolved alias question but does not yet resolve it:

- `splitRecording` is async wrapper #21616 at `0x006b8d71`. It obtains the closure environment with `GetParentEnvironment 0` and creates wrapper closure #30369 from that environment.
- Wrapper #30369 at `0x007eb982` creates an 11-slot function environment (`CreateFunctionEnvironment ... 11`). It explicitly stores the two wrapper arguments in slots 0 and 1, then initializes generator bookkeeping slots 8, 9 and 10. Its 38-byte body has no explicit store to slots 5, 6 or 7 before it passes this environment to `CreateGenerator` for #35910.
- Inner generator #35910 at `0x008ac462` reads slot 10 as its generator state, then reads slots 5, 6 and 7 at relative offsets `0x00be–0x00c6`. Slot 5 and slot 6 are subsequently treated as environment references; slot 7 is used in the error-reporting path. The path/title/Stream access path starts at slot 6 → nested slot 2; study metadata/tags/`addRecording` uses slot 5 → nested slot 2.
- #35910 also executes `GetParentEnvironment 1` at relative offset `0x22`, which reaches the wrapper's parent environment for outer component/module values. Do not confuse this depth-1 scope with the depth-0 slot-5/6 references.

**Interpretation limit:** the HBC proves the reads and the explicit stores listed above. It does not show where the values read from depth-0 slots 5/6/7 are supplied. Therefore it is not safe to call those slots undefined, and it is not safe to call the slot-5/nested-2 and slot-6/nested-2 objects aliases. This is now a specific closure-environment provenance gap rather than a vague decompiler-variable-name concern. The Hermes opcode reference describes `CreateFunctionEnvironment` as a new environment with the current enclosing environment as parent, `CreateGenerator` as taking a parent environment, and `GetParentEnvironment` level 0 as the closure environment (level 1 its parent); the v99 opcode table is available at [hermes-dec opcode reference](https://p1sec.github.io/hermes-dec/opcodes_table.html), with the corresponding environment model in [Hermes IR frames](https://github.com/facebook/hermes/blob/static_h/doc/IR.md).

**Next static target:** inspect the relevant HBC scope metadata and caller/closure environment construction to identify how the depth-0 slots 5/6/7 are populated or represented. If the 1.72 bytecode contains no additional initializer/mapping evidence, keep the alias unresolved and move the question to runtime rather than inferring object identity.

### 3.3 Conditional path-deduplication risk

The successful branch reads a path from the slot-6/nested-slot-2 object, but passes the slot-5/nested-slot-2 object to `addRecording`. It does not assign a new `.path` to either object in this branch. The reducer compares `candidate.path` against the incoming slot-5/nested-slot-2 object's path and returns the original state unchanged on a match. Whether that catalogue object's path equals the separately appended slot-6 object's path, and whether later callbacks reuse either value, is not established by this call-site trace.

This remains a conditional static risk, not a demonstrated runtime bug. The within-call frame/object alias is not resolved, and the cross-call lifecycle of both captured values is also unknown. A multiple-checkpoint fixture is required before claiming that users actually see missing segment rows.

The outer toggleRecording caller also needs to be kept distinct from the timer arguments: HBC Function #35906 calls runRecordingStart (#35908) with eleven arguments. The earlier attempt to label the timer arguments as userId and recording was an interpretation of how the split body consumes captured values, not a proven upstream value mapping.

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

- [x] Trace the Relative and Time-of-Day callback to #38107: it loads splitRecording from parent slot 152 and passes its captured slots 1/2. Those slots are copied from runRecordingStart arguments a1/a2 by #35908 when constructing the timer closure.
- [x] Trace the wrapper layer: #21616 invokes generator wrapper #30369, which stores the two supplied values in slots 0/1 before creating #35910.
- [x] Determine that the successful #35910 catalogue branch does not read those wrapper argument slots 0/1; it uses separate captured lexical environments for the path/title mutation and the final addRecording call.
- [ ] Resolve whether parent slot 6/nested slot 2 (path/title/Stream operations) aliases parent slot 5/nested slot 2 (study metadata/tags/`addRecording` recording argument). Do not infer identity merely because both are named nested slot 2.
- [ ] Trace how those two captured values are created/updated in the parent component and whether either is refreshed between scheduled checkpoint callbacks.
- [ ] Verify actual catalogue rows, incoming paths and physical segment directories with multiple-checkpoint fixtures.
- [ ] Run multiple Relative checkpoints with Microphone enabled and disabled; inspect catalogue count, every recording.path, titles and corresponding physical directories after each split.
- [ ] Repeat Time-of-Day mode where practical, and include restart/recovery.
- [x] Verify that the segment-path list's only recovered consumer is the Stream-status callback #38111 / helper #39137; it is not consumed by local CSV/media creation, filesystem recovery or deletion.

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
| Split wrapper/generator environments | #21616 at 0x006b8d71 creates #30369; #30369 at 0x007eb982 creates an 11-slot environment, explicitly stores slots 0/1/8/9/10, then creates #35910; #35910 reads depth-0 slots 5/6/7 at 0x00be–0x00c6 and depth-1 parent at 0x22 |
| Time-of-Day scheduler | HBC Function #38105 at 0x0090038f plus timer wrappers #38106/#38108 |
| Segment-path list initialization | Component Function #3020 at 0x004f8251, offsets 0x0bdd–0x0be1 (slot 139); runRecordingStart #35908 at 0x008aa77d, offsets 0x0f40–0x0f44 resets slot 139 and 0x0f48–0x0f4c resets sidecar slot 141 |
| Segment-path append | splitRecording Function #35910 at 0x008ac462, offsets 0x0fc–0x10e load slot 139 and push the supplied recording.path |
| Stream-status callback registration | runRecordingStart Function #35908, offsets around 0x1520–0x153e calls createStream(getStream(), callback #38111) |
| Stream callback guard and path-list read | Function #38111 at 0x00900559, offsets 0x11–0x1a (state === "streaming"), 0x55–0x60 (slot 139 length), 0x64–0x8e (sessionId and helper call) |
| Historical segment stream backfill | Function #39137 at 0x0091be94, offsets 0x32–0xe3; getRecording(ownerKey,path), skip existing stream, updateRecording with sessionId and Stream tag |
| Checkpoint branch effects | [MICROPHONE_CHECKPOINT_PERSISTENCE_1.72.md](MICROPHONE_CHECKPOINT_PERSISTENCE_1.72.md) |

**Static result:** #38107's arguments are #35908 a1/a2, but the successful #35910 branch does not consume #30369 argument slots 0/1. Raw HBC reads `.path`/`.title`/optional `.stream` through parent slot 6/nested slot 2, while study metadata/tags and the `addRecording` recording argument come through parent slot 5/nested slot 2. Those references are not proven to alias. The successful branch assigns no new `.path`; the reducer is strict path-keyed, so a repeated incoming catalogue path would suppress insertion. **Unresolved:** the relationship between the two captured objects and their values across successive callbacks. The slot-139 list only backfills remote Stream metadata. No runtime catalogue fixture was run.
