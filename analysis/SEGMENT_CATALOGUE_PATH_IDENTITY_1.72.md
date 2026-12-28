# Sensor Logger Android 1.72 — segment catalogue identity and path deduplication

**Target:** original Android APK 1.72 only  
**Branch:** inspect-original-apks  
**Evidence:** raw HBC cross-referenced against reconstructed pseudo-source  
**Runtime validation:** not performed

This report records how splitRecording's segment updates reach the recordings catalogue, and how the reducer decides whether to add an entry. The reducer uses exact path-string identity only. It does not use segment number, title, timestamp or object identity.

The source proves strict path-based deduplication and same-object use within one successful split callback. The checkpoint-return path is traced for both successful branches: with no active audio it snapshots getRecordingMeta before makeCurFileDir advances the directory; with active audio and enabled Microphone it first runs stopAudio → setupAudio, then normal Promise fulfillment resumes through the same metadata/directory/CSV-rotation path. Runtime work remains for physical MP4/CSV output and failure edges, not for deciding whether the active-Microphone branch rejoins the common path.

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

### 3.1 Successful branch uses one recording object

The raw HBC register reloads establish **same-object identity within the successful split call**. The critical point is that registers are overwritten after the initial slot-5/6/7 loads at relative offsets 0x00be–0x00c6; later operations must be mapped from the actual reloads, not from stale register labels.

On the normal success path:

1. At 0x00e8, parent environment slot **5** is loaded into r18; at 0x00ec, parent slot **6** is loaded into r17.
2. At 0x0105, the code loads nested slot **2** from r18 (therefore **parent slot 5 → nested slot 2**) and reads its path. That value is appended to the component's slot-139 path accumulator.
3. At 0x0113–0x0129, nested slot 2 is reloaded from the same parent-slot-5 environment and passed to segmentTitle; the returned string is assigned to that object's title.
4. At 0x0137–0x0161, the same parent-slot-5 / nested-slot-2 object receives optional stream metadata. Parent slot 6 supplies the camera recorder object used to obtain info().
5. At 0x0167–0x0191, nested slot 2 is again loaded from parent slot 5 and used as the Object.assign target for study metadata. Parent slot 6 supplies the getStudyMeta helper.
6. At 0x0197–0x01f0, the code reads tags from that same parent-slot-5 / nested-slot-2 recording object and assigns the combined tags back to it.
7. At 0x01f6–0x0208, addRecording is loaded from parent slot 6, nested slot 38; the owner argument comes from parent slot 5, nested slot 1; and the recording argument is loaded from **parent slot 5, nested slot 2**.

Thus path, title, optional stream, study metadata, tags, and the addRecording recording argument all resolve through the **same parent slot 5 → nested slot 2 reference**. Parent slot 6 is a supporting component/helper/state frame in this path; it is not the separate recording object previously attributed to the path/title operations.

The earlier interpretation reversed the slot-5 and slot-6 roles because it followed register names from the initial loads without accounting for the explicit reloads at 0x00e8 and 0x00ec. That interpretation is withdrawn.

The successful path does not consume #30369's wrapper argument slots 0/1. The alternate/error branch around #35910 offset 0x022b uses a different environment and must not be projected onto this successful bookkeeping path.

**Resolved:** within-call object identity. The object whose path is added to slot 139 is the same object mutated with title/stream/study metadata/tags and passed to addRecording.

### 3.2 Provenance of the recording and helper frames

The first-resume branch of split generator #35910 initializes the recording/helper frames before calling the checkpoint helper. The relevant pseudo-source window is analysis/CONTINUED_RECORDING_TRACE_1.72.md, lines 1444116–1444133:

- It creates the recording-side frame and supporting helper frame.
- It initializes the nested recording value as undefined.
- It calls the manager's checkpointRecording({}) and yields the returned Promise.
- On the next resume, it stores the resolved value into recording-frame nested slot 2 (relative offset 0x022f / pseudo-source around 1444061).
- The successful branch then reads that object's path/title/stream/study metadata/tags and passes the same object to addRecording.

Thus the recording object used by splitRecording is the checkpoint helper's result, not a timer argument or a stale preconstructed wrapper object.

### 3.2A Wrapper and generator environment chain

The raw wrapper bodies are now available in [CONTINUED_RECORDING_TRACE_1.72.md](CONTINUED_RECORDING_TRACE_1.72.md); the earlier apparent absence was caused by the extraction script failing to recognize Generator function headers.

- Async wrapper #21616 at 0x006b8d71 obtains its depth-0 parent environment and creates the #30369 closure from it.
- Generator wrapper #30369 at 0x007eb982 creates an 11-slot function environment. It stores parameter 1 at slot 0, parameter 2 at slot 1, and generator bookkeeping values at slots 9, 10 and 8, then creates inner generator #35910. No explicit store to wrapper slots 5, 6 or 7 occurs in that 38-byte body.
- Inner generator #35910 reads its depth-0 slots 5/6/7 at 0x00be–0x00c6. The successful path reloads slots 5/6 at 0x00e8/0x00ec; slot 5 is the recording-side frame, slot 6 is the supporting helper/state frame, and slot 7 is used by the catch/error path. The depth-1 parent is separately loaded at 0x22.

**Checkpoint control:** wrapper #30368 at 0x007eb95c creates a 7-slot environment, stores args0/1 and bookkeeping slots3/6/5, and creates #35909. The checkpoint inner generator explicitly writes its depth-1 parent into its own slot2 at 0x00ae. This is a different generated layout and does not establish the binding for split slots5/6/7.

**Interpretation limit:** absence of explicit stores in #30369 is an observed instruction fact. It does not prove that the values later read by #35910 are undefined, inherited in a particular way, or erroneous. The exact lexical-scope binding/provenance of #35910's depth-0 slots5/6/7 remains open pending scope metadata mapping or runtime observation. Do not equate these environment slots with slots5/6/7 in Function #3020's separate module-import environment.

### 3.3 Cross-checkpoint path progression — successful branches resolved

The checkpoint manager's no-active-audio / no-Microphone fallback calls its captured getRecordingMeta function (manager closure slot 23). That helper constructs a fresh object with:

- path = curFileDir
- title = undefined
- duration = start - Date.now()
- date = start.toISOString()

The helper then calls makeCurFileDir(new Date()) (manager closure slot 32). makeCurFileDir creates the next UTC-named directory and updates the manager's curFileDir before the per-source replacement CSV paths are opened.

splitRecording awaits the checkpoint result and uses that fresh metadata object. The first normal split therefore catalogues the directory that has just been written; the following checkpoint sees the already-advanced curFileDir, creates a new metadata object with that next path, and catalogs the next segment. Strict path-based deduplication does not suppress successive ordinary CSV segments on this branch.

**Active-audio + enabled-Microphone continuation:** when the Audio.Recording URI is active and a Microphone descriptor is enabled, checkpoint first stops/finalizes audio and reinitializes the recorder. On normal Promise fulfillment it resumes through the common getRecordingMeta → makeCurFileDir → CSV writer rotation and Metadata rewrite path. The metadata snapshot describes the directory that received the audio file just finalized; curFileDir then advances before the next audio interval is later finalized. The same segment-path progression therefore applies to active Microphone. Runtime checks remain necessary for MP4 playability, native move failures and interruption windows, not to decide whether the normal path advances the directory.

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

- No active audio URI: getRecordingMeta() snapshots the current directory, then makeCurFileDir(new Date()) advances curFileDir before ordinary CSV writer rotation.
- Active audio URI + enabled Microphone: stopAudio({keepSessionActive:true}) finalizes the current audio file under the old curFileDir; setupAudio(Microphone) is awaited as an intermediate step. On normal Promise fulfillment, generator state 3 resumes through 0x00ee–0x00f2 to 0x025a, calls getRecordingMeta() and makeCurFileDir(new Date()), and then reaches the shared CSV Promise.all / rewriteMetadata path.
- Active audio URI without an enabled Microphone descriptor: falls through to the same getRecordingMeta() → makeCurFileDir() → CSV rotation path without reinitializing Microphone.

The splitRecording function does not mutate recording.path itself. Instead, it obtains the catalogue object from the awaited checkpointRecording result. On the ordinary CSV-rotation branch, checkpointRecording calls getRecordingMeta() before makeCurFileDir(new Date()) advances curFileDir. That snapshot carries the old/current path (the directory just completed); the next checkpoint snapshots the new curFileDir. Thus the catalogue path is refreshed by object creation in checkpointRecording, not by splitRecording assigning the new manager directory.

Keep two separate concepts explicit:

- manager current output directory (curFileDir), which determines where subsequent writers are created;
- the finalized segment object (recording.path), which identifies the directory that has just been completed and is passed to the path-keyed catalogue reducer.

The active-audio + enabled-Microphone checkpoint branch stops/reinitializes audio and then rejoins getRecordingMeta() and makeCurFileDir() on normal Promise fulfillment. It follows the same successful segment-path progression as ordinary CSV checkpoints; runtime checks remain for MP4 output and failure handling.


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
- [x] Resolve within-call alias identity from raw HBC: parent slot 5/nested slot 2 supplies path, title, optional stream, study metadata, tags and the addRecording argument. Parent slot 6 supplies supporting helpers/state.
- [x] Trace the split generator's first-resume frame creation, checkpointRecording await, and storage of the resolved result into nested slot 2.
- [ ] Verify actual catalogue rows, incoming paths and physical segment directories with multiple-checkpoint fixtures.
- [ ] Run multiple Relative checkpoints with active Microphone/audio URI; inspect catalogue count, recording.path, titles, physical directories, and Microphone.mp4 replacement. The ordinary CSV path progression is statically resolved; its physical output comparison remains part of RT-02 fixture validation.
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

**Static result:** #38107 passes two wrapper arguments, but the successful #35910 branch does not use them as the recording identity. Its first-resume state initializes a recording-side frame, awaits checkpointRecording({}), and stores the resolved object into nested slot 2. Raw HBC then uses that same parent-slot-5 / nested-slot-2 object for path/title/optional stream/study metadata/tags and as the addRecording argument. Both successful checkpoint paths obtain a fresh getRecordingMeta snapshot before makeCurFileDir advances curFileDir: the active-audio + enabled-Microphone route first runs stopAudio → setupAudio and then resumes through the same metadata/directory path. Successive segment paths therefore differ on both branches. The slot-139 list only backfills remote Stream metadata. No runtime catalogue fixture was run.
