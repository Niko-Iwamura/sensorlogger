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
2. The scheduled checkpoint callback passes two captured runRecordingStart arguments to splitRecording, but the successful split/catalogue branch does not consume those wrapper arguments. It operates through other captured lexical environments. The path used for segment bookkeeping is read from a captured object; the final addRecording call also uses captured values. Exact alias identity between nested environment slots remains unresolved.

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
- Compass Preview and Orientation Preview also import module **1987** and call its `subscribe` / `unsubscribe` API for preview sensor feeds. These are concrete callers of #16127, but they are not evidence that the main recording route invokes it.
- Sensor Settings uses a different module, ID **1315**, which is the `ReactNativeBackgroundSensors` native adapter wrapper. Its direct native start call must not be attributed to recording-manager Function #16127.
- A separate `startRecordingBackground` call occurs in SandboxScreen's callback Function **#30561** (the reconstructed pseudo-source region around line 1,478,251). That is sandbox acquisition, not the LoggerScreen recording-start path.

This explains why a global search for `subscribe` or `startRecordingBackground` produces false positives. At present, the public manager `subscribe` method has identified preview-screen callers; the normal LoggerScreen route is confirmed to use the manager for `internalStartRecording`, but no manager-`subscribe` invocation is present in the direct start generator #35908. The normal recorder's actual native-acquisition start boundary remains unresolved.


This is distinct from #34606's initial writer setup. The latter creates Metadata.csv and installs per-source CSV writer objects. Its event callback, #27379, checks the writer map and immediately returns when a source writer is absent.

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

The successful bookkeeping path in #35910 begins at relative offset 0x0be and reaches its completion around 0x208. It uses captured lexical-environment frames:

- At 0x105–0x10e, it reads .path from a captured object and appends that path to the component's segment-path list (parent slot 139).
- At 0x113–0x129, it passes a captured object to segmentTitle and assigns the returned value to its title.
- At 0x12f–0x161, it may attach Stream information from the captured recording-stream object.
- At 0x17a–0x191, it merges study metadata into a captured catalogue object.
- At 0x19f–0x1f0, it constructs and assigns tags using captured tags and the extra-tag set.
- At 0x1f6–0x208, it calls the captured addRecording wrapper with owner/catalogue values loaded from captured environment slots.

The normal success path does not read #30369's wrapper argument slots 0/1. It reaches the path/title/tag/catalogue work through other captured lexical environments. The error/alternate branch at #35910 offsets 0x22b onward consults a different outer environment, so do not project its argument use onto the normal success path.

The HBC proves that the segment path is read from a captured object's path field and that #35910 does not assign a new value to that field in the successful bookkeeping branch. It also proves that the final addRecording call takes its owner and recording values from captured environments rather than directly from #38107's two timer arguments. The decompiler's nested environment labels do not, by themselves, prove whether every captured object slot aliases the same object instance; that precise alias relationship remains unresolved.

### 4.3 Catalogue identity consequence

The catalogue reducer uses strict path equality:

~~~text
existing = recordings.find(item => item.path === incoming.path)
if existing:
    return state unchanged
else:
    prepend incoming recording
~~~

The predicate is HBC Function #32609 at 0x00829c42; the reducer is #25687 at 0x0072d78d. A duplicate path does not merge an updated title, tags, stream metadata or study metadata.

Because the split-success path mutates display/catalogue metadata without assigning a new recording.path, repeated calls with the same captured path would be deduplicated. That is a conditional static risk, not a demonstrated runtime duplicate: external mutation or replacement of a captured object/path is not excluded by this trace, and the nested closure-slot alias identity has not been fully resolved.

The segment-path accumulator at parent slot 139 is separate: its only recovered consumer is the Stream-state callback #38111, which uses the paths to backfill Stream session IDs/tags via #39137. It is not a local CSV-writer or filesystem-rotation list and remains outside the local-only rebuild requirement.

## 5. Static conclusions and open work

| Question | Static result | Still open |
|---|---|---|
| Does direct LoggerScreen start call manager #16127 subscribe? | No direct read/call appears in #35908. | Identify any indirect/external caller or establish the actual native acquisition route. |
| What occurs before internalStartRecording in the direct route? | Stream-provider registration and gotData execute first; method invocation is at #35908 0x17c5. | Runtime event timing and whether acquisition has already begun. |
| Do timer callback arguments supply the successful catalogue path object? | #38107 passes #35908 args a1/a2 through #30369; the successful #35910 branch does not read #30369 slots 0/1. | Exact semantic identity/aliasing of the captured outer objects. |
| Can repeated splits be suppressed by the reducer? | Yes, if the captured path remains unchanged; reducer is strict path equality and split branch does not assign a new path. | Multiple-checkpoint fixture to inspect actual paths, rows, titles and catalogue count. |

### Required original-APK fixtures

1. **Start admission:** trace native start request/registration completion, JS data listener, #35908 entry, gotData, #34606 entry, writer installation and first row append. Use a fast (10 ms) source and immediate stop.
2. **Relative splits:** trigger multiple checkpoints with Microphone disabled and enabled; inspect catalogue item count, recording.path, display titles, physical segment directories and per-segment CSV bytes after every split.
3. **Time-of-Day splits:** repeat around a local time boundary where practical; also test a restart/recovery case.
4. **Media branch:** for active Microphone, inspect whether the unchanged-path catalogue object and fixed Microphone.mp4 destination produce a visible catalogue or media overwrite effect.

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
| Split success bookkeeping | #35910 at 0x008ac462, offsets 0x0be–0x208; path read 0x105, title write 0x129, metadata/tags and reducer call 0x17a–0x208. |
| addRecording identity predicate | Reducer #25687 at 0x0072d78d; strict path predicate #32609 at 0x00829c42. |
| Segment-path Stream metadata consumer | Callback #38111 at 0x00900559; historical update helper #39137 at 0x0091be94. |

