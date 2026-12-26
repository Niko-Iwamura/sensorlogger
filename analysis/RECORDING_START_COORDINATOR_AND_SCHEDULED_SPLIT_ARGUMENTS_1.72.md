# Sensor Logger Android 1.72 — LoggerScreen start coordinator and scheduled split argument trace

**Target:** original Android APK 1.72 only  
**Branch:** inspect-original-apks  
**Evidence:** raw Hermes bytecode (HBC) from the 1.72 base bundle, cross-checked against reconstructed pseudo-source  
**Runtime validation:** not performed  
**Scope:** direct LoggerScreen start route, recording-manager subscription API, scheduled split callback argument flow, and catalogue identity effects

Pseudo-source is a decompiler reconstruction used for navigation. HBC instruction offsets and closure construction sites are the primary static evidence. This report does not claim that a runtime event-order fixture has been performed.

## 1. Findings at a glance

Two separate pieces of the P0 recording path are now better constrained:

1. The direct LoggerScreen start generator registers a Stream-provider state callback, loads the recording manager's internalStartRecording reference, calls the component's gotData callback (HBC call-arity 24), and only then invokes internalStartRecording. The property lookup and the invocation are different instructions.
2. The scheduled checkpoint callback passes two captured runRecordingStart arguments to splitRecording, but the successful split/catalogue branch does not consume those wrapper arguments as the recording identity. The first-resume inner generator awaits checkpointRecording({}) and stores its result in the recording frame. The successful branch uses the resulting parent-slot-5 / nested-slot-2 object for path/title/optional Stream/study metadata/tags and as the addRecording argument. The helper's ordinary CSV path returns a fresh getRecordingMeta snapshot before advancing curFileDir, so successive ordinary checkpoints receive distinct paths.

Neither finding proves runtime data loss or duplicate segment rows. Both narrow which source paths and fixtures need attention.

## 2. Recording manager API: acquisition subscription is separate from writer setup

The recording-manager factory is HBC Function #1994 at offset 0x004a431b. It creates a returned API containing separate methods including:

- internalStartRecording — public manager method; wrapper HBC Function #16121, inner async generator #34606 at 0x0086d284.
- subscribe — HBC Function #16127 at 0x00619d55.
- unsubscribe — HBC Function #16128 at 0x00619ddf.

Function #16127 accepts the background flag, descriptors and flush interval. It removes any existing subscription handle in manager closure slot 33, normalizes descriptor names to lowercase, then calls the native foreground startRecording or background startRecordingBackground adapter and stores the returned subscription handle. Its removal counterpart is #16128.

### 2.1 Module identity and identified UI consumers

The module/dependency map resolves which object is being discussed:

- The recording-manager JavaScript module is module ID **1987**; its factory is HBC Function **#1994**.
- LoggerScreen is defined by module ID **3013**. Its dependency slot 15 resolves to module **1987**, and the `runRecordingStart` closure captures that manager object through parent environment slot 15. This is the same receiver on which #35908 reads and invokes `internalStartRecording`.
- Sensor Settings is module **3125**. It imports both the native adapter module **1315** and the manager module **1987**. The Settings preview path reads sensor information through the adapter's `getSensorInfo`, but obtains its live preview feed through manager `subscribe()` (#16127) and cleans it up through manager `unsubscribe()` (#16128). The call supplies `false`, a one-source descriptor (including `sampleFrequencyMs: 0` in the recovered path), and an event callback.
- Compass Preview (module **3135**) and Orientation Preview (module **3137**) also import manager module **1987** and call its `subscribe()` / `unsubscribe()` API for preview sensor feeds.
- A separate `startRecordingBackground` call occurs in SandboxScreen's callback Function **#30561** (the reconstructed pseudo-source region around line 1,478,251). That is sandbox acquisition, not the LoggerScreen recording-start path.

**Correction to the earlier draft:** Sensor Settings does not use module #1315 as a substitute for manager `subscribe()`. It uses #1315 for sensor information and #1987 for the subscription. All three identified preview screens use the manager API.

### 2.2 Call-site census for the normal LoggerScreen route

The 1.72 Hermes dependency/call-site census was extended across every module importing recording-manager module #1987 and native adapter module #1315.

- In LoggerScreen module #3013, the only `.subscribe` property call is on the MQTT client (the `subscribeTopics` path); it is not the recording manager's method.
- LoggerScreen's `.startRecording` call is `cameraRef.current.startRecording(...)` in its Camera Video callback. The other textual hit is the translation key `logger.startRecording`. Neither is a sensor bridge call.
- The direct LoggerScreen recording generator #35908 calls `internalStartRecording`, but does not call manager `subscribe()`, native adapter `startRecording()`, or `startRecordingBackground()`. It does contain a similarly named `startRecordingActivity` call at relative offsets `0x2f9–0x325` when its `isRecording` branch is taken. That is not the sensor acquisition bridge: the imported shim is module **3019**, whose four exports (`startRecordingActivity`, `endRecordingActivity`, `setRecordingActivityPaused`, `endStaleRecordingActivities`) are all empty functions returning `undefined`. Their HBC bodies #21694–#21697 are each two instructions (`LoadConstUndefined; Ret`) at `0x003fff86`. The call therefore does not invoke `ReactNativeBackgroundSensorsModule.startRecording()` or register Android sensors.
- Across the other modules importing #1987, the recovered actual manager-`subscribe()` call sites are Sensor Settings #3125, Compass Preview #3135 and Orientation Preview #3137. The call-site census did not find a normal-recorder subscription hidden in another static importer.
- The native adapter's explicit foreground/background start wrappers are called by manager #1987's `subscribe()` implementation and by the separate SandboxScreen #3042 background-start route. No additional normal LoggerScreen start invocation was recovered. The normal #35908 `startRecordingActivity` call is a module-3019 no-op shim, not a third acquisition entry point.

The result is a **negative call-site finding bounded to the recovered 1.72 HBC module graph**, not proof that the original application never starts normal recording sensors. The direct LoggerScreen route and its imported manager object are known; the acquisition-starting call is not located in that route.

### 2.3 Android bridge lifecycle does not supply an implicit initial start

The 1.72 native adapter Smali was checked to determine whether acquisition starts automatically when the React Native module or service is initialized.

Raw Smali is retained in the GitHub Actions artifact produced by [`extract-native-acquisition.yml`](../.github/workflows/extract-native-acquisition.yml), not as a checked-in `analysis/native-adapters-smali/` directory. The artifact's paths are `output/native-acquisition-smali/1.72/smali/com/reactlibrary/ReactNativeBackgroundSensorsModule.smali` and `output/native-acquisition-smali/1.72/smali/com/reactlibrary/BackgroundService.smali`. The workflow was updated in this analysis pass to retain the React Native module source alongside the service and obfuscated acquisition helpers.

| Native method / callback | Recovered behavior | What it establishes |
|---|---|---|
| `initialize()` | Saves the React context, obtains the JS event emitter and Android `SensorManager`, constructs listener/helper objects, and registers lifecycle/activity listeners. | Module initialization does **not** call `Llz7.i()` or `Llz7.k()`; it is not the initial acquisition start. |
| `startRecording(ReadableArray, double)` | Normalizes the batch interval (negative input falls back to 20 ms), stores interval state, calls `Llz7.i(descriptors)`, then `Llz7.k()`. | Foreground acquisition has an explicit native bridge entry point. |
| `startRecordingBackground(...)` | Acquires the CPU wake lock, sets interval/background state, calls `Llz7.i(descriptors)`, and explicitly starts `BackgroundService` (foreground service on Android O+). | Background acquisition also requires an explicit bridge call. |
| `BackgroundService.onStartCommand()` | Builds/posts the foreground notification, then calls `Llz7.k()`. | The service starts the already-configured sensor helper; it is not an independent trigger unless the service is started. |
| `onHostPause()` | When the native helper is already active and the background service is not active, marks `didPause` and calls `Llz7.l()`. | This is teardown of an active foreground session on pause. |
| `onHostResume()` | Calls `Llz7.k()` only when `didPause` was set by that pause path. | Resume can restart a previously active session; it does not explain the first start. |
| `onHostDestroy()` / service `onDestroy()` | Call `Llz7.l()`. | Lifecycle destruction is cleanup, not acquisition start. |

Raw Smali anchors:
- `ReactNativeBackgroundSensorsModule.initialize()`: after wiring the context/emitter/SensorManager, it invokes `addLifecycleEventListener(this)` and `addActivityEventListener(this)`; there is no sensor start in this method.
- `ReactNativeBackgroundSensorsModule.startRecording(ReadableArray, double)`: invokes `Llz7.i(ReadableArray)` followed by `Llz7.k()`.
- `ReactNativeBackgroundSensorsModule.startRecordingBackground(...)`: invokes `Llz7.i(ReadableArray)`, starts the service through `startForegroundService` (or `startService` on older Android), and handles service-start failure by calling `Llz7.k()` directly.
- `BackgroundService.onStartCommand()`: after notification setup, invokes `Llz7.k()`; `onDestroy()` invokes `Llz7.l()`.
- `onHostPause()`, `onHostResume()` and `onHostDestroy()`: pause/resume/destroy handling as summarized above.

The JS adapter wrapper for foreground start first registers the `data` event listener, then invokes the native `startRecording` method; its returned remove handle invokes native stop and schedules listener removal 50 ms later. Manager #16127 uses this wrapper for its foreground branch and the background wrapper for its background branch. That listener-before-native-start ordering is established **inside the adapter when it is actually called**; it does not establish that LoggerScreen calls it.

### 2.4 The `internalStartRecording` callee is writer/setup, not acquisition

The direct caller and callee have now both been checked in raw HBC.

At the LoggerScreen call site in Function **#35908** (`0x008aa77d`):

| Relative offset | Operation | Static interpretation |
|---:|---|---|
| `0x15a3–0x15b5` | Load enabled-source descriptor array and call `getUniqueDeviceId(settings)` | First manager argument preparation. |
| `0x15ba–0x15c8` | Call `getUncalibrated(settings)` | Second setting value preparation. |
| `0x15d1` | Load the component's captured `gotData` callback from parent environment slot 100. | Identifies the callback factory used by this recording start. |
| `0x16b5` | HBC `Call` with call-arity 24 through that callback. | Invoke `gotData` (#21595); its return value is retained in register r59. |
| `0x16b9–0x17a9` | Construct a 15-field recording/start diagnostic object. | Captures transport/study/rule/decoder/uncalibrated/Sensor Zoo state; this is not a native sensor request. |
| `0x17b1–0x17c5` | Pass six arguments and execute the loaded method with HBC call-arity 7. | Invoke `internalStartRecording` (#16121); the fifth supplied argument is the result returned by `gotData`. |

The manager method reference itself is loaded at `0x159d`. The call at `0x17c5` is the actual invocation. The six supplied values are, in order: enabled descriptors, unique device ID, the configured uncalibrated-source selection, a captured value from the LoggerScreen closure (semantic label not assigned here), the `gotData` callback result, and the 15-field diagnostic object. The call uses an undefined receiver value; do not infer receiver-bound state from this call shape.

The callee chain is:

- Wrapper **#16121** at `0x00619a18`; its async generator factory is **#27381** at `0x0077b5d2`.
- Writer/setup generator **#34606** at `0x0086d284` (1,582 bytes; six parameters).

Function #34606 checks the duplicate-start guard, normalizes/expands uncalibrated descriptors, filters non-recordable pseudo-sources, creates the per-source CSV output-stream/writer state, records the optional audio-path state, and emits the start diagnostic. Its retained 1.72 HBC body does **not** load or invoke the manager's exported `subscribe` function (#16127), nor the native adapter's `startRecording` / `startRecordingBackground` entry points. Those are separate methods in the manager factory: #16127 is explicitly exported alongside #16121, and its body performs the native adapter handoff.

The `gotData` call immediately before #16121 is also not a hidden start request. HBC Function #21595 (`gotData`, base `0x006b806c`) prepares the enabled Sensor Zoo processor/rule context and returns a per-event closure #30345 (`CreateClosure` + `Ret` at relative offsets `0x442–0x44d`). That closure accepts an event object and transforms/dispatches it through the data path. #35908 passes the returned closure into `internalStartRecording`; it does not call `subscribe()` by constructing it. This narrows the intermediate call at #35908 `0x16b5` to event-handler preparation rather than native acquisition.

This closes an important ambiguity: calling `internalStartRecording` does not implicitly perform the operation implemented by `subscribe`. The direct LoggerScreen call has a callback result and writers readying, but no visible sensor-acquisition request in that call chain.

**Raw bytecode anchors**
- `analysis/original-apk-1.72/original-app-1.72.hasm.gz`: Function #35908 at `0x008aa77d`; relative `0x159d`, `0x16b5`, and `0x17c5`.
- Same disassembly: wrapper #16121 at `0x00619a18`; #34606 at `0x0086d284`; manager subscribe #16127 at `0x00619d55`; `gotData` #21595 at `0x006b806c` creates event-processing closure #30345 at relative `0x442–0x44d`.
- The raw HBC bundle is not original JavaScript. Pseudo-source is used for navigation; instruction offsets above are the primary evidence.

### 2.5 ST-01 conclusion and remaining boundary

The static evidence now rules out two tempting explanations:

1. The native module does not start sensors merely because it was initialized.
2. The normal LoggerScreen route is not shown calling the manager's public `subscribe()` method, while the identified preview and sandbox routes are distinct.

The unresolved start seam is specific: **LoggerScreen's direct start path installs recording-side writer state through `internalStartRecording`, but the recovered HBC call graph does not show the explicit native foreground/background start request that activates Llz7.** The corresponding native methods require an explicit call; lifecycle resume only restarts a session that was already active. This is a separate runtime/provider-boundary question; it is not the split-recording object identity question.

Do not turn this into a claim that recording is impossible or that first-row loss is proven. The bundle/decompiler/caller inventory may still be missing a dynamic or externally mediated edge, and no original-device runtime trace was performed in this pass. The user's observed recordings are consistent with a functioning runtime path, but do not identify its entry point.

**Remaining proof required**
- Capture the original 1.72 runtime call sequence for native `startRecording` / `startRecordingBackground`, data event delivery, `internalStartRecording` entry/exit, writer-map insertion and first CSV append.
- If runtime instrumentation is unavailable, inspect the outermost app/provider/navigation boundary and native bridge registration again, preserving the fact that the direct LoggerScreen generator has no such call.
- Only after that, determine whether acquisition precedes writer-map installation and whether the conditional missing-writer event-drop path is reached.

Until then, first-event loss remains a conditional source-level risk, not an observed defect.

## 3. Direct LoggerScreen start call sequence

The relevant closures are created by LoggerScreen component Function #3020:

- toggleRecording: HBC Function #21610; inner generator #35906 at 0x008aa476.
- runRecordingStart: closure #21612 is stored in component environment slot 148; inner generator #35908 at 0x008aa77d.
- gotData: HBC Function #21595, 24 parameters, at 0x006b806c; created by #3020 and stored in component environment slot 100.

The outer toggleRecording generator calls runRecordingStart with its argument set. Within #35908, the relevant raw HBC is:

| Relative offset | Raw operation | Interpretation |
|---:|---|---|
| 0x151c–0x153e | Obtain createStream, call getStream(), create callback #38111, then Call3 | Register callback for the Stream provider's state/session information. Not the native sensor acquisition subscription. |
| 0x159d | GetById 'internalStartRecording' from the captured recording-manager object | Load the method reference into a register. No method call occurs at this offset. |
| 0x16b5 | Call with HBC call-arity 24 | Invoke the gotData callback #21595. |
| 0x17c5 | Call through the method register loaded at 0x159d (HBC call-arity 7) | Invoke recordingManager.internalStartRecording(...). |

The actual order in this direct route is therefore:

1. Register the Stream-provider callback.
2. Load the internalStartRecording method reference.
3. Call gotData (#21595, HBC call-arity 24).
4. Invoke internalStartRecording.

The distinction between 0x159d and 0x17c5 matters: reading a property is not invoking it. Treating the earlier property lookup as the call would reverse the observed sequence around gotData.

### What this does not establish

The direct #35908 body does not read or call the recording manager's subscribe property. This does not prove that #16127 is unused: another coordinator, indirect call or boundary may invoke it. It does mean the visible direct LoggerScreen flow cannot be used as evidence that manager subscribe happens before or after internalStartRecording.

The event-loss mechanism remains conditional. If native acquisition delivers an event before the matching CSV writer-map entry exists, #27379 discards that event. The direct #35908 sequence alone does not establish when the native sensor adapter is started.

## 4. Scheduled split callback: argument path and successful bookkeeping path

### 4.1 Timer closure and its arguments

The Relative scheduler callback is HBC Function #38107 at 0x009004c6. The Time-of-Day scheduler reaches the same callback via #38105 and timer wrappers #38106/#38108.

The callback's raw HBC loads:

- the captured splitRecording closure from parent environment slot 152;
- its own captured environment slots 1 and 2;
- then calls splitRecording(slot1, slot2).

The callback is created by runRecordingStart inner generator #35908 at relative offset 0x122f. The callback environment is assembled around 0x1831–0x18a8; argument-environment slots 1 and 2 are copied into callback-environment slots 1 and 2. These correspond to runRecordingStart arguments a1 and a2.

The async splitRecording wrapper is #21616 at 0x006b8d71. Its generator wrapper #30369 at 0x007eb982 stores the two passed arguments in its own environment slots 0 and 1 before creating inner generator #35910 at 0x008ac462.

### 4.2 What the successful split branch actually reads

The successful bookkeeping path in #35910 begins at relative offset 0x00be. Its register values must be followed through the later explicit reloads:

- 0x00e8: load parent slot **5** into r18.
- 0x00ec: load parent slot **6** into r17.
- 0x0105: load nested slot 2 through r18, so path comes from **parent slot 5 / nested slot 2**; append it to the component's slot-139 path accumulator.
- 0x0113–0x0129: reload parent slot 5 / nested slot 2, pass it to segmentTitle, and assign the returned value to the same object's title.
- 0x0137–0x0161: reload the same parent-slot-5 / nested-slot-2 object and assign optional stream metadata. Parent slot 6 provides the camera recorder object.
- 0x0167–0x0191: reload parent slot 5 / nested slot 2 as the Object.assign target for study metadata. Parent slot 6 provides getStudyMeta.
- 0x0197–0x01f0: read and replace tags on the same parent-slot-5 / nested-slot-2 object.
- 0x01f6–0x0208: load addRecording from parent slot 6 / nested slot 38; load owner from parent slot 5 / nested slot 1; load the recording argument from **parent slot 5 / nested slot 2**.

**Conclusion:** path/title/stream, study metadata, tags, and the catalogue recording argument all use the same parent-slot-5 / nested-slot-2 object. Parent slot 6 is a supporting helper/state frame. The earlier conclusion that the path/title/stream object was parent-slot-6 / nested-slot-2 is withdrawn; it followed stale register assignments before the reloads at 0x00e8–0x00ec.

The successful path still does not read #30369's wrapper argument slots 0/1. The error/alternate branch around #35910 offset 0x022b uses a different environment and should not be projected onto the successful path.

### 4.3 Catalogue identity consequence

The catalogue reducer uses strict path equality:

~~~text
existing = recordings.find(item => item.path === incoming.path)
if existing:
    return state unchanged
else:
    prepend incoming recording
~~~

The path appended to slot 139 and the recording.path seen by the reducer are statically tied to the same object within the successful callback. The successful split branch itself does not assign a new path; instead, it uses the object returned by checkpointRecording. On ordinary CSV rotation, getRecordingMeta snapshots the current curFileDir before makeCurFileDir advances it. The active-audio + enabled-Microphone route first runs stopAudio and setupAudio, then resumes through that same getRecordingMeta / makeCurFileDir continuation. Both successful paths therefore supply distinct successive segment paths.

### 4.3A Split first-resume handoff and checkpoint-return identity

The successful #35910 split path does not take its catalogue object from either timer argument. Its first-resume setup (pseudo-source 1444116–1444133) creates the recording-side and supporting frames, initializes nested slot 2 to undefined, calls checkpointRecording({}), and yields. When the Promise resolves, #35910 stores the resolved value into recording-frame nested slot 2 (relative HBC offset 0x022f / pseudo-source around 1444061). The success branch then uses that exact object for path, title, optional stream, study metadata, tags and addRecording.

For ordinary CSV rotation, checkpoint's manager-side no-active-audio/no-Microphone path calls getRecordingMeta (manager closure slot 23) before makeCurFileDir(new Date()) (slot 32). The active-audio + enabled-Microphone path first stops/restarts audio, then rejoins the same getRecordingMeta → makeCurFileDir continuation. In both paths the returned object describes the segment directory that has just finished; makeCurFileDir advances curFileDir before replacement CSV writers are opened. The next successful checkpoint snapshots the newly advanced directory. Thus strict addRecording path dedupe does not suppress normal successive segments, including active Microphone.

The active-audio + enabled-Microphone branch adds an audio stop/reinitialize stage, then rejoins the fresh metadata snapshot, directory advance and ordinary CSV writer rotation. Its MP4 file output, native move failures and crash windows remain runtime-validation items.

### 4.4 Raw split-wrapper environment chain and checkpoint control

The wrapper bodies are now recovered in the generated trace report. The earlier missing-body report was caused by the extraction regex not recognizing Generator function headers, not by missing bytes in the HBC artifact.

- Async wrapper #21616 (0x006b8d71) obtains its parent environment at depth 0 and creates closure #30369 from it.
- Split generator wrapper #30369 (0x007eb982) creates an 11-slot function environment; it stores its two parameters in slots0/1 and generator bookkeeping in slots8/9/10, then creates inner generator #35910. No explicit stores to wrapper slots5/6/7 appear in this 38-byte body.
- Inner generator #35910 reads depth-0 slots5/6/7 at 0x00be–0x00c6. On the success path, slots5/6 are reloaded at 0x00e8/0x00ec; slot5 supplies the recording-side frame, slot6 supporting helpers/state, while slot7 participates in the error path. Its depth-1 parent is loaded separately at 0x22.

Checkpoint control differs: wrapper #30368 (0x007eb95c) creates a 7-slot environment and writes args0/1 plus bookkeeping slots3/6/5. Its inner generator #35909 explicitly stores the depth-1 parent environment into its own slot2 at 0x00ae. This comparison does not, by itself, explain split's slots5/6/7.

**Boundary:** the lack of explicit stores to split wrapper slots5/6/7 is an observation about wrapper #30369 only; it does not indicate missing values in the successful split path. The inner #35910 first-resume state creates its own recording/helper frames, awaits checkpointRecording, and stores the resolved result into the recording frame before the success branch reads it. Function #3020's own module-import slots5/6/7 are a separate environment and must not be conflated with these generator-local frames. The source-to-source path is now statically traced for ordinary CSV rotation; only the active-Microphone branch and runtime behavior remain open.

## 5. Static conclusions and open work

| Question | Static result | Still open |
|---|---|---|
| Does direct LoggerScreen start call manager #16127 subscribe? | No direct read/call appears in #35908. | Identify any indirect/external caller or establish the actual native acquisition route. |
| What occurs before internalStartRecording in the direct route? | Stream-provider registration and gotData execute first; method invocation is at #35908 0x17c5. | Runtime event timing and whether acquisition has already begun. |
| Which object supplies the segment-path string and which is catalogued? | Parent slot 5/nested slot 2 supplies both the path appended to slot 139 and the addRecording recording argument. | Resolved for both successful branches: active Microphone rejoins getRecordingMeta and makeCurFileDir after audio reinitialization. Runtime checks remain for media bytes and failures. |
| Can repeated successful splits be suppressed by the reducer? | No on the statically traced success path, including active Microphone: after optional audio reinitialization, each checkpoint returns a fresh getRecordingMeta snapshot before curFileDir advances. | Runtime-check the distinct segment directories and MP4 content; test failure/reuse paths separately. |

### Required original-APK fixtures

1. **Start admission:** trace native start request/registration completion, JS data listener, #35908 entry, gotData, #34606 entry, writer installation and first row append. Use a fast (10 ms) source and immediate stop.
2. **Ordinary Relative splits:** with Microphone disabled, compare the catalogue paths/titles with the physical segment directories and CSV bytes. This validates output; the distinct path progression is already statically established. Separately, with an active Microphone URI, inspect catalogue item count/path and Microphone.mp4 state after two checkpoints.
3. **Time-of-Day splits:** repeat around a local time boundary where practical; also test a restart/recovery case.
4. **Media branch:** for active Microphone, inspect the checkpoint-return snapshot, distinct segment directory for every finalized MP4, file hashes/playability, and native move failure behavior.

No runtime fixture is claimed complete by this report.

## 6. Rebuild implications

- Keep writer admission and native acquisition as explicit, serialized coordinator steps. Do not assume the original manager subscribe order from a property lookup or from the separate Stream-provider registration.
- Use a bounded pre-writer event queue or install writers before enabling acquisition in the rebuild.
- Give each persisted segment a stable unique path/ID. Treat display titles, active output directory and catalogue identity as separate state.
- Make segment finalization idempotent and explicit: update/insert the matching segment object rather than silently relying on path-keyed addRecording deduplication.

## 7. Source anchors

| Behavior | Evidence |
|---|---|
| LoggerScreen component / callback creation | HBC Function #3020, offset 0x004f8251; creates gotData (#21595) and stores it in slot 100; stores runRecordingStart (#21612) in slot 148. |
| Toggle start caller | HBC Function #35906, offset 0x008aa476; calls runRecordingStart closure. |
| Direct start coordinator | HBC Function #35908, offset 0x008aa77d; Stream callback 0x153e, method lookup 0x159d, gotData call 0x16b5, actual internalStartRecording call 0x17c5. |
| gotData | HBC Function #21595, offset 0x006b806c, 24 parameters. |
| Recording-manager factory | HBC Function #1994, offset 0x004a431b. |
| Manager subscribe / unsubscribe | #16127 at 0x00619d55; #16128 at 0x00619ddf. |
| internalStartRecording | Manager wrapper #16121; inner generator #34606 at 0x0086d284. |
| Relative split callback | #38107 at 0x009004c6; loads split closure slot 152 and arguments slots 1/2, then calls #21616. |
| Split callback creation / environment | #35908 at 0x008aa77d, relative offset 0x122f; argument slot copies around 0x1848–0x1854. |
| Split wrapper and argument storage | #21616 at 0x006b8d71; #30369 at 0x007eb982, stores callback arguments into its environment slots 0/1. |
| Split environment provenance | #30369 uses `CreateFunctionEnvironment` size 11; writes 0/1/8/9/10; #35910 reads depth-0 slots 5/6/7 (0x00be–0x00c6) and parent depth 1 (0x22). |
| Split success bookkeeping | #35910 at 0x008ac462, offsets 0x0be–0x208; path read 0x105, title write 0x129, metadata/tags and reducer call 0x17a–0x208. |
| addRecording identity predicate | Reducer #25687 at 0x0072d78d; strict path predicate #32609 at 0x00829c42. |
| Segment-path Stream metadata consumer | Callback #38111 at 0x00900559; historical update helper #39137 at 0x0091be94. |

