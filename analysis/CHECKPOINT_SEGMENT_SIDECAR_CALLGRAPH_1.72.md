# Sensor Logger Android 1.72 — checkpoint split sidecar call graph

**Target:** original Android APK 1.72 only  
**Branch:** inspect-original-apks  
**Evidence:** raw Hermes bytecode from `analysis/1.72.hasm`, cross-checked against `analysis/1.72-pseudo.js`  
**Runtime validation:** not performed

This report resolves the static binding of the post-split sidecar helper. The split generator does load and invoke the recording manager's `writePerSegmentFiles` closure. The helper is also invoked from `runRecordingStart`. The report records exactly what is proved, and separates the unresolved runtime contents of the descriptor list from the proven call graph.

## 1. Closure map: the decisive environment slots

The enclosing component/factory is HBC Function **#3020**, offset `0x004f8251`. Its raw bytecode creates and stores these closures:

| Environment slot | Closure | HBC function |
|---:|---|---:|
| 146 | `toggleRecording` | #21610 |
| 148 | `toggleRecordingStart` | #21611 |
| 149 | `runRecordingStart` | #21612 |
| 150 | `writePerSegmentFiles` | #21613 |
| 151 | `segmentTitle` | #21614 |
| 152 | `checkpoint` | #21615 |
| 153 | `splitRecording` | #21616 |

Raw HBC closure/store sequence in Function #3020 begins at offset `0x004f8251`; relevant instructions are around the function-relative offsets `0x101–0x133`. The critical pair is:

- `CreateClosure function_id:21613` followed by `StoreToEnvironment slot 150`;
- `CreateClosure function_id:21616` followed by `StoreToEnvironment slot 153`.

This removes the earlier ambiguity caused by reading the pseudo-source's local closure-slot labels without the parent environment mapping.

## 2. What writePerSegmentFiles actually does

Helper:

- HBC Function **#21613**, offset `0x006b8ca8`, 43 bytes.
- Pseudo-source: **1443656–1443688**.
- Its map callback is HBC Function **#30367**, offset `0x007eb8fc`, 96 bytes.

The helper reads the shared sidecar descriptor array from parent environment slot **141**, maps each descriptor, and joins the resulting create operations using `Promise.all`.

For each descriptor it constructs:

    <recordingsRoot>/<curFileDir>/<descriptor.name>

and invokes:

    fs.createFile(path, descriptor.content, "utf8")

The descriptor's `name` and `content` are consumed directly. The path contains the recording root and current `curFileDir`; it does not contain the segment counter, segment title or a per-segment numeric directory component.

The helper does not itself clear or consume the descriptor array. It maps the array and returns the Promise.all result.

**Evidence anchors:**
- HBC #21613: `1.72.hasm` offset `0x006b8ca8`.
- HBC #30367: `1.72.hasm` offset `0x007eb8fc`.
- Pseudo-source path construction and createFile call: 1443656–1443688, especially 1443660–1443683.

## 3. Descriptor contents prepared by runRecordingStart

The inner start generator is HBC Function **#35908**, offset `0x008aa77d`. It builds the shared slot-141 descriptor list conditionally:

### SensorZoo.json

When the Sensor Zoo/fusion-mode guard is true, the code pushes:

    { name: "SensorZoo.json", content: JSON.stringify(getAllFusionModes(...)) }

Raw HBC anchors in Function #35908:
- descriptor-array load and `push`: around `0x4a7–0x4b0`;
- `getAllFusionModes` and `JSON.stringify`: around `0x4c5–0x4e3`.

Pseudo-source: 1441113–1441125.

### StudyMetadata.json

When an active study exists and its `questionnaire` has positive length, the code pushes:

    { name: "StudyMetadata.json", content: JSON.stringify(questionnaire) }

Raw HBC anchors:
- questionnaire null/length check: around `0x4ec–0x511`;
- descriptor `push`, serialization and content assignment: around `0x515–0x54e`.

Pseudo-source: 1441126–1441153.

Other than these two conditional entries, the inspected producer path does not add another descriptor to this list. The array is shared through the enclosing environment; its runtime contents at a later split depend on the complete state path of the start generator. The helper itself performs no filtering or deduplication.

### Start-path invocation

At the end of this descriptor-building block, Function #35908 loads parent environment slot 150 and calls it:

- raw HBC Function #35908, relative bytecode `0x553–0x55b`;
- absolute HBC offset: `0x008aa77d + 0x557 = 0x008aacd4`;
- pseudo-source case 1363, around 1441156–1441164.

The async generator yields the returned Promise. Therefore the start-path call awaits the helper's Promise.all completion; it is not a fire-and-forget call.

## 4. Post-split invocation — binding now resolved

The split generator is HBC Function **#35910**, offset `0x008ac462`; its wrapper is Function #21616, stored in parent environment slot 153.

The successful split bookkeeping path does the following before reaching the sidecar branch:

1. Waits for `checkpointRecording({})`.
2. If checkpoint rejects, the split generator's checkpoint catch path calls `captureException` and continues into segment bookkeeping.
3. Advances the segment counter and appends the prior recording path to the segment-path list.
4. Computes the segment title through parent slot 151 (`segmentTitle`).
5. Attaches camera stream information when the camera recorder object is present.
6. Merges study metadata and tags.
7. Calls `addRecording(userId, updatedRecording)`.

After the `addRecording` call, the generator branches on its captured flag (parent environment slot 137):

- **Truthy branch:** call `fs.mkdir(<recordingsRoot>/<curFileDir>/Camera)`.
- **Falsy branch:** load parent environment slot **150** and call it with no arguments — this is the exact `writePerSegmentFiles` closure established in section 1.

Raw HBC Function #35910:
- `addRecording` call: around relative offset `0x208`.
- branch on parent slot 137: around `0x23b–0x23f`.
- load parent slot 150 and invoke helper: `0x242–0x24a`.
- Camera-directory alternative: begins around `0x265`.
- absolute helper-call offset: `0x008ac462 + 0x246 = 0x008ac6a8`.

Pseudo-source:
- catalogue update: 1443977–1444053;
- branch and helper call: 1444061–1444077;
- Camera directory alternative: 1444078–1444099.

This proves that the split generator has a post-catalogue call to the sidecar helper in the non-Camera-directory branch. It was not merely inferred from the helper's name.

### Ordering consequence

The helper call is **after** `addRecording`. A failure in the later sidecar step therefore occurs after the segment catalogue update has already been attempted. The split generator has exception handlers covering the helper-await region; exact user-visible handling of a createFile rejection is not established by this static call graph alone.

## 5. Descriptor-array lifetime: normal start clears it before later split

The producer-state question is resolved from the raw HBC instruction order and the async-generator resume path.

### 5.1 Initial state and population

The parent component Function #3020 initializes slot 141 to a new empty array at function-relative bytecode `0x0bed`.

The normal `runRecordingStart` inner generator is Function #35908 at offset `0x008aa77d`. It performs these operations:

1. At relative bytecode `0x4a7` onward, it loads slot 141 and conditionally pushes the `SensorZoo.json` descriptor when the Sensor Zoo guard is true.
2. At `0x51d` onward, it conditionally pushes `StudyMetadata.json` when the active questionnaire length is positive.
3. At `0x557` (pseudo-source case 1363 around 1441156–1441164), it loads parent slot 150 and awaits `writePerSegmentFiles()`.
4. The helper maps the slot-141 array and calls createFile for each entry. It does not mutate or clear the source array.

### 5.2 Reset after the initial helper completes

The same inner generator later resumes through its subsequent initialization path. Raw HBC Function #35908 contains:

- relative bytecode `0xf40`: `NewArray`;
- relative bytecode `0xf4c`: `StoreToEnvironment slot 141` with that new array.

This reset appears in the later start-generator phase (pseudo-source around 1442368–1442370, case 3788), after the start-side helper invocation and its await/resume path. The generator also refreshes other per-recording settings/state in this phase.

The lifecycle consequence is that the shared slot-141 array used by the split closure is replaced with an empty array after the normal initial sidecar write completes. The helper itself does not clear it; the caller's later start-generator phase does.

### 5.3 What the split therefore does on the normal successful-start path

The split generator Function #35910 loads the same parent slot 150 and invokes `writePerSegmentFiles()` after `addRecording` in the non-Camera branch (relative bytecode `0x242–0x24a`; absolute offset `0x008ac6a8`).

Because slot 141 has been reset to an empty array by the normal completed start path, the helper's later split invocation evaluates:

    Promise.all([].map(writeOneSidecar))

That produces no createFile calls and resolves immediately. The split-side helper invocation is real, but on the normal successful-start state it does not re-create `SensorZoo.json` or `StudyMetadata.json`.

This corrects the former uncertainty about whether the same non-empty descriptor list survives until a later split. It does not prove that no unusual overlapping-start, rejected-start or interrupted state can expose a non-empty list; those are not the normal completed path.

### 5.4 Split branch flag

The split generator also branches on parent environment slot 137:

- truthy: create `<recordingsRoot>/<curFileDir>/Camera`;
- falsy: invoke `writePerSegmentFiles()`.

The split function's branch is directly visible in HBC #35910 at relative bytecode `0x23b–0x26e`. The branch's higher-level product meaning is not inferred here. Slot 137 is manipulated by the recording-start state machine; a runtime trace would be needed to establish all transient states under camera recording and overlapping lifecycle operations.

### 5.5 Supplied original export fixture

The recursively inspected export artifact from [wlan.scan Actions run 51632819567](https://github.com/Niko-Iwamura/wlan.scan/actions/runs/51632819567) contains the supplied 1.72 recording directory:

- 25 root-level CSV files, including Metadata.csv;
- six JPEG files under `Camera/`;
- one `Microphone.mp4`;
- no `SensorZoo.json`, `StudyMetadata.json` or `Manifest.csv`.

This is a concrete observation of the supplied export, not proof that the Sensor Zoo / active-study guards were enabled or disabled, and not proof that a split happened in that recording. It is consistent with the absence of those optional sidecars in this particular capture.

### What remains fixture-only

- Run an original recording with Sensor Zoo enabled and verify the initial SensorZoo.json.
- Run an active study with a non-empty questionnaire and verify StudyMetadata.json.
- Trigger a scheduled split and confirm the split-side helper is a no-op on the completed-start state.
- Exercise camera recording to capture the truthy slot-137 branch and verify Camera directory handling.
- Test overlapping/rejected start and split timing only if such concurrency is reachable through the UI.

The native string-data createFile path remains create-only and rejects EEXIST for an existing destination; see [RECORDING_FILE_WRITER_PERSISTENCE_1.71_1.72.md](RECORDING_FILE_WRITER_PERSISTENCE_1.71_1.72.md), section 5. That collision risk is not expected on the normal successful-start split path with slot 141 already reset to empty.
## 6. Rebuild implications

1. Keep Metadata.csv replacement, live CSV stream opening and create-only sidecars as separate write contracts.
2. Do not copy the apparent checkpoint same-path CSV truncation into the rebuild.
3. Sidecar paths need an explicit per-segment destination if each segment is intended to own a copy. The original helper itself adds no segment index.
4. Make sidecar writes idempotent or atomic-replace in the rebuild; the original create-only EEXIST behavior is unsafe for repeated segment writes.
5. Treat the segment catalogue and sidecar persistence as separate outcomes. The original attempts catalogue update before the post-split sidecar helper.
6. Report a split as partially completed if catalogue state has advanced but sidecar creation fails.

## 7. Remaining validation

- [x] Resolve normal completed-start slot-141 lifetime: the start generator awaits the initial helper, then replaces the shared descriptor list with a new empty array before later split calls.
- [ ] Runtime-validate slot-137 branch behavior during camera capture and split, including Camera mkdir branch.
- [ ] Runtime-test initial SensorZoo.json / StudyMetadata.json creation and confirm the later split-side helper is a no-op after slot 141 is reset.
- [ ] Compare actual before/after directory listings, filenames, byte sizes and hashes.
- [ ] Test createFile EEXIST and write/close error handling on the original APK.
- [ ] Verify whether the directory path changes between initial start and split on a real recording.

**Static result:** helper closure binding, both call sites, descriptor producers, post-start array reset and the normal split-side no-op are documented. **Runtime result:** optional sidecar contents, camera branch and physical file behavior remain untested.
