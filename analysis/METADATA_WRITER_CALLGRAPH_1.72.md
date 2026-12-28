# Sensor Logger Android 1.72 — Metadata.csv writer call graph and lifecycle

**Target:** original Android 1.72 only  
**Branch:** inspect-original-apks  
**Scope:** Metadata.csv initial creation, checkpoint rewrite, CSV stream setup and normal stop  
**Evidence:** raw Hermes bytecode (HBC) cross-checked against decompiler-generated pseudo-source  
**Runtime validation:** not performed

This report closes the previously open question about who invokes writeMetadata() and rewriteMetadata(). The initial writer is called from internalStartRecording. The rewrite helper is called on the common successful checkpoint completion path after the per-source CSV-rotation Promise.all; both the no-active-audio and active-audio + enabled-Microphone branches reach that path. The direct stopRecording generator has no corresponding rewrite call.

Pseudo-source is a navigation aid, not original JavaScript. The call-site conclusions below are cross-checked against raw HBC instruction locations and closure-slot wiring.

## 1. Evidence artifact

Source artifact: [GitHub Actions run 51320931877](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/51320931877), artifact sensorlogger-1.72-export-analysis.

Extracted files and SHA-256:

| File | SHA-256 |
|---|---|
| 1.72-pseudo.js | de16ce1f71f0f70602485689172aa0d7902235f7ccaa45f2826f9eca8df40561 |
| 1.72.hasm | 29f4a9fbc408d09d0a51b1799579578669bafab155f7f43aa6e88329dc94c614 |

These identify the extracted evidence files, not the APK itself.

## 2. Closure wiring: both helpers are private to the recording manager

The enclosing recording-manager factory is HBC Function #1994, offset 0x004a431b, 925 bytes, 8 parameters. Its raw HBC creates and stores the metadata helpers in its environment:

| HBC bytecode offset | Instruction | Result |
|---:|---|---|
| 0x6f | CreateClosure #16125 | Creates writeMetadata |
| 0x74 | StoreToEnvironment slot 38 | Saves the initial metadata writer |
| 0x78 | CreateClosure #16126 | Creates rewriteMetadata |
| 0x7d | StoreToEnvironment slot 39 | Saves the rewrite helper |

The same manager exposes checkpointRecording, stopRecording and internalStartRecording as properties of its returned API object. It does not expose writeMetadata or rewriteMetadata. They remain private closures that the internal lifecycle generators reach through their captured environment.

This explains why searching only the returned recorder API does not reveal the callers.

**Raw HBC anchor:** 1.72.hasm, Function #1994 at offset 0x004a431b; closure creation/storage at bytecode offsets 0x6f–0x7d.  
**Pseudo-source anchors:** manager construction immediately before writeMetadata at 932556 and rewriteMetadata at 932643.

## 3. Helper bodies

### 3.1 Initial writer: writeMetadata

- HBC Function #16125
- Offset 0x00619a98; size 340 bytes
- Pseudo-source 932556–932642

Its three arguments are cached in a private object:

    { deviceId, enabledSensors, standardisation }

It reads the retained recording-start Date, obtains the filesystem module's writeFile function, builds:

    <recordingsRoot>/<curFileDir>/Metadata.csv

and serializes the 12-column version-3 header and data row.

Source details:

- sensor names are mapped from the enabled descriptor list and joined with a pipe;
- sampleFrequencyMs is read from the same descriptor list, in the same order, and joined with a pipe;
- timezone is resolved from Intl.DateTimeFormat().resolvedOptions().timeZone;
- recording epoch is getTime() on the retained recording-start Date;
- UTC folder component comes from the current curFileDir closure value;
- metadata text is passed to fs.writeFile(path, text).

The helper starts the writeFile call but returns undefined. It does not await or return the write Promise.

### 3.2 Rewrite helper: rewriteMetadata

- HBC Function #16126
- Offset 0x00619bec; size 361 bytes
- Pseudo-source 932643–932724

This helper takes no meaningful metadata input arguments. It reads the cached object saved by writeMetadata, regenerates the same Metadata.csv structure and calls fs.writeFile for the path resolved from the current recording-root and curFileDir closures.

It retains the original recording-start Date and cached device ID, descriptors and standardisation. It re-resolves timezone at rewrite time. A timezone change during a recording can therefore change the timezone field without changing the original start epoch or UTC recording-folder name.

It also returns undefined after initiating fs.writeFile; the caller receives no Promise representing completion.

### 3.3 File-open semantics

The helper calls fs.writeFile(path, text) without an append option. The native default is append=false, and the ordinary local-file path opens the destination using FileOutputStream(file, append). The result is a replacement write, not an append-only metadata journal.

See [RECORDING_FILE_WRITER_PERSISTENCE_1.71_1.72.md](RECORDING_FILE_WRITER_PERSISTENCE_1.71_1.72.md), section 4, for the bridge-to-native writeFile / r37 path and Smali anchors.

## 4. Initial Metadata.csv call site — recording start

The caller is the inner async generator for internalStartRecording:

- outer wrapper: HBC Function #16121;
- inner generator: HBC Function #34606;
- inner generator offset: 0x0086d284;
- pseudo-source function begins at 934381;
- call site: case 623, around pseudo-source 934655.

The call-site pseudo-source resolves the private helper and arguments as follows:

    writeMetadata(deviceId, enabledSensorDescriptors, standardisation)

Register / closure mapping:

    r28 = _env_r25_slot38; // private writeMetadata closure
    r27 = _env_r24_slot1;  // deviceId
    r26 = _env_r24_slot0;  // enabled descriptor list
    r25 = _env_r24_slot3;  // standardisation
    r25 = r28.bind(r23)(r27, r26, r25);

Raw HBC Function #34606 independently shows:

- bytecode 0x277: load outer environment slot 38;
- bytecode 0x27b: load device ID from the internal-start environment;
- bytecode 0x27f: load enabled descriptor list;
- bytecode 0x283: load standardisation;
- bytecode 0x287: Call4 of the private writer with those three values.

### Ordering relative to CSV writer creation

The call occurs after the start function has assembled and normalized the enabled descriptor list, including its sensor aliases and applicable virtual/watch descriptors.

Immediately after the metadata call, the generator checks for the Microphone descriptor and then proceeds into the stream-setup section beginning at pseudo-source case 731. That section maps eligible descriptors to paths and opens per-source CSV streams through:

    fs.writeStream(path, "utf8", false)

The statically recovered order is therefore:

1. Finish building the active descriptor list for this start.
2. Invoke writeMetadata(deviceId, descriptors, standardisation).
3. Check microphone-specific setup.
4. Proceed to the per-source CSV writer setup loop.

**Timing qualification:** the call to writeMetadata does not await its return value (which is undefined). Native writeFile work is asynchronous. There is no source-level barrier guaranteeing that Metadata.csv has completed before subsequent per-source stream opens or later acquisition callbacks.

Metadata.csv must not be treated as a synchronous “recording has safely started” marker.

## 5. Rewrite call site — checkpoint completion path

The caller is the inner async generator for checkpointRecording:

- outer wrapper: HBC Function #16116;
- inner generator: HBC Function #34603;
- inner generator offset: 0x0086c9d5;
- pseudo-source checkpoint body begins at 933600;
- rewrite call: case 94, around pseudo-source 933649.

Pseudo-source call:

    r9 = _env_r8_slot39; // private rewriteMetadata closure
    r9 = r9.bind(r10)();

Raw HBC Function #34603 confirms:

- bytecode 0x66: load environment slot 39;
- bytecode 0x6a: call the loaded closure without metadata arguments.

The checkpoint generator has conditional state-machine branches; see [MICROPHONE_CHECKPOINT_PERSISTENCE_1.72.md](MICROPHONE_CHECKPOINT_PERSISTENCE_1.72.md) for the full dispatch trace.

The ordinary CSV-rotation branch is pseudo-source case 285:

1. It is reached after the generator calls makeCurFileDir(new Date()), advancing the current output directory.
2. Read the enabled sensor descriptors.
3. Map each descriptor to an asynchronous close/reopen task.
4. For an existing source writer, await its close, then clear the map entry.
5. Construct/open the replacement stream beneath the newly selected curFileDir and reinstall the source writer entry.
6. Join these per-source tasks using Promise.all.

After that aggregate resolves, the generator reaches the metadata-rewrite leg. If the per-source Promise.all rejects, the normal post-aggregate completion path is not reached; sibling tasks already started by Promise.all are not rolled back.

The active-audio URI + enabled-Microphone path is an audio prelude to this same completion path, not an alternate terminal branch:

1. It calls stopAudio({keepSessionActive:true}), then setupAudio(microphoneDescriptor).
2. The setupAudio Promise is yielded with checkpoint generator state 3.
3. On normal Promise fulfillment, state-3 dispatch reaches 0x00ee–0x00f2. Ordinary .next() continuation falls through to 0x025a; it is not a terminal return.
4. The generator then calls getRecordingMeta() and makeCurFileDir(new Date()) (0x025a–0x029e).
5. The resumed state-2 path reaches the same per-source CSV Promise.all in case 285 (0x0115–0x0169).
6. After that aggregate succeeds, the common metadata-rewrite leg invokes rewriteMetadata (case 94).

Thus both successful checkpoint branches reach rewriteMetadata: the no-active-audio branch enters the common directory/CSV path directly; the active-Microphone branch first finalizes/restarts audio and then rejoins it. A rejected setupAudio or CSV operation remains a failure path and does not establish a successful rewrite. See [MICROPHONE_CHECKPOINT_PERSISTENCE_1.72.md](MICROPHONE_CHECKPOINT_PERSISTENCE_1.72.md) for the raw-HBC state-dispatch proof.
## 6. Normal stop path — no direct Metadata.csv rewrite

The direct stop generator is:

- outer wrapper: HBC Function #16117;
- inner generator: HBC Function #34604;
- inner generator offset: 0x0086cd03;
- pseudo-source begins at 934030.

The stop body closes active writer-map entries through its asynchronous close aggregation and then proceeds with downstream stop/audio handling.

A raw/pseudo cross-reference of the recording-manager environment shows the only slot-39 invocation in this manager is the checkpoint call at pseudo-source 933649. The stopRecording generator (#34604) does not load the private slot-39 rewrite closure and has no direct rewriteMetadata() call.

**Do not infer a final metadata rewrite merely because recording stops.** A separate explicit checkpoint before stop can have executed the rewrite path; that is a different event. The direct stop implementation itself is not a metadata-rewrite call site.

This conclusion is limited to the direct stop generator. It does not assert that no unrelated module can ever write a file named Metadata.csv.

## 7. Lifecycle mechanism — combined view

    internalStartRecording (#34606)
      |
      +-- normalize enabled descriptor list
      |
      +-- writeMetadata(deviceId, descriptors, standardisation)
      |     |
      |     +-- cache args in closure
      |     +-- build Metadata.csv v3
      |     +-- fs.writeFile(path, text) [not awaited]
      |
      +-- microphone-specific setup
      |
      +-- create/open per-source CSV writers
      |
      +-- acquisition and event delivery continue

    checkpointRecording (#34603)
      |
      +-- inspect current Audio.Recording URI
      |
      +-- active URI + Microphone enabled:
      |     |
      |     +-- stopAudio({keepSessionActive:true})
      |     +-- setupAudio(Microphone)
      |     +-- no CSV writer Promise.all
      |     +-- no rewriteMetadata()
      |
      +-- no active URI / no Microphone:
            |
            +-- makeCurFileDir(new Date())
            +-- close/reopen enabled source writers
            +-- await Promise.all(source tasks)
            +-- rewriteMetadata() [not awaited]
                  |
                  +-- reuse cached deviceId/descriptors/standardisation
                  +-- retain original start Date
                  +-- re-resolve current timezone
                  +-- fs.writeFile(path, replacement text)

    stopRecording (#34604)
      |
      +-- close active source writers
      +-- stopAudio() when the current recorder has a URI
      +-- no direct rewriteMetadata() call

The diagram represents statically recovered branches, not a runtime timing trace.
## 8. Consequences and rebuild implications

1. **Metadata is a snapshot, not a journal.** Initial start creates/replaces it; the ordinary CSV-rotation checkpoint branch regenerates/replaces it. The active-audio + Microphone branch bypasses the rewrite. There is no append-only event history.
2. **The initial metadata write is not a startup barrier.** It is started before the CSV writer setup loop but is not awaited.
3. **Checkpoint refresh is branch-conditional.** A failed CSV-rotation aggregate prevents the rewrite; the active-audio + Microphone branch does not call rewriteMetadata at all.
4. **Normal stop does not directly rewrite metadata.** Do not collapse the original's distinct initial/checkpoint lifecycle into “write once at stop”.
5. **Timezone is mutable across snapshots.** The start epoch and folder remain associated with the original start, while the timezone label is queried again when the ordinary CSV-rotation checkpoint branch rewrites metadata.
6. **Metadata reports requested/configured rates.** sampleRateMs comes from descriptor sampleFrequencyMs values. It is not a measured record of actual callbacks or rows. In particular, the supplied 10,000 ms Location descriptor was manually configured; it must not be mistaken for the app's maximum-rate default or a promise of 10-second provider delivery.
7. **A rejected write Promise is not observed by these helper callers.** The helpers return undefined, and the lifecycle code has no await/catch boundary around the metadata write. The exact JS bridge rejection/logging manifestation still requires a runtime failure fixture.
8. **Recovery is independent.** The orphan scanner can reconstruct a catalogue entry when an immediate CSV child exists even if Metadata.csv is missing. Metadata is not the recovery gate and is not an integrity proof.

For the rebuild, preserve the v3 schema and its configured-rate meaning, but use an awaited, observable metadata write. Atomic replacement (temporary file plus rename, with a deliberate durability policy) is a safer implementation choice; that is a documented rebuild improvement, not a claim about original 1.72.

## 9. Remaining unchecked work

The static caller timeline is now complete for the recording-manager helpers. The following still require fixtures or separate source work:

- initial metadata write failure: determine actual rejection handling/logging and whether recording continues;
- checkpoint metadata write failure after otherwise successful rotation;
- timezone change between initial write and checkpoint rewrite, with exact resulting bytes;
- compare all 12 columns and row bytes against the real 1.72 exports;
- crash between starting writeFile and its completion, including whether Metadata.csv is absent, empty, old or new;
- verify exact path behavior if curFileDir changes during segment splitting;
- test repeated checkpoints and checkpoint/stop overlap on the original APK.

No runtime fixture was run in this analysis step. Existing export observations corroborate the v3 file shape, but do not prove these call timings or failure outcomes dynamically.

## 10. Source anchors

| Evidence | Anchor |
|---|---|
| Recording-manager closure factory | HBC Function #1994, 1.72.hasm offset 0x004a431b; closure creation at bytecode 0x6f–0x7d, environment slots 38 and 39 |
| writeMetadata body | HBC Function #16125, offset 0x00619a98; pseudo-source 932556–932642 |
| rewriteMetadata body | HBC Function #16126, offset 0x00619bec; pseudo-source 932643–932724 |
| Initial write caller | HBC Function #34606, offset 0x0086d284; pseudo-source internalStartRecording 934381 onward, case 623 around 934655; raw bytecode 0x277–0x287 |
| Per-source checkpoint rotation | HBC Function #34603, offset 0x0086c9d5; pseudo-source case 285 around 933675 onward; Promise.all aggregation |
| Checkpoint rewrite caller | HBC Function #34603, offset 0x0086c9d5; pseudo-source case 94 around 933649; raw bytecode 0x66–0x6a |
| Direct stop path | HBC Function #34604, offset 0x0086cd03; pseudo-source 934030 onward; no slot-39 rewrite invocation |
| Native writeFile semantics | [RECORDING_FILE_WRITER_PERSISTENCE_1.71_1.72.md](RECORDING_FILE_WRITER_PERSISTENCE_1.71_1.72.md), section 4 and its r37/Smali anchors |
| Recovery predicate | [INTERRUPTED_RECOVERY_AND_METADATA_LIFECYCLE_1.72.md](INTERRUPTED_RECOVERY_AND_METADATA_LIFECYCLE_1.72.md), sections 2 and 6 |

**Static-analysis result:** initial writer call = recording start; rewrite call = ordinary CSV-rotation checkpoint completion only; active-audio + Microphone branch bypasses the rewrite; direct stop = no metadata rewrite. **Runtime result:** untested. No Kotlin implementation changes and no MCP work.
