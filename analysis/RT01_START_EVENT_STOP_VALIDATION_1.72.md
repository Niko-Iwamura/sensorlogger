# Sensor Logger Android 1.72 — RT-01 start, event admission and stop validation

**Target:** original Android APK 1.72 only  
**Status at 2026-12-29:** static contract substantially documented; original-device runtime fixtures **not run**  
**Scope:** LoggerScreen start, native acquisition, first-event admission, CSV stream readiness, normal/rapid stop and failure cleanup  
**Out of scope:** MQTT/cloud behavior and all app-imposed subscription, quota or feature gates

This is the focused execution sheet for RT-01 in [ANALYSIS_TODO.md](ANALYSIS_TODO.md). It distinguishes what source analysis establishes from what a handset or instrumented build must demonstrate. A successful Actions run validates the capture helper; it is not an Android runtime result.

## 1. Static contract already established

| Stage | 1.72 source finding | Boundary / uncertainty |
|---|---|---|
| LoggerScreen start | \`runRecordingStart\` registers the Stream-provider status callback, creates the event-processing callback via \`gotData\`, then calls \`internalStartRecording\`. | The recovered normal LoggerScreen HBC route does not show the manager's public \`subscribe()\` call or native \`startRecording()\` / \`startRecordingBackground()\` call. The actual initial acquisition handoff is an unresolved runtime/provider boundary. |
| Native bridge start, when invoked | The JS adapter installs the React Native \`data\` listener before calling native \`startRecording\`. Native start configures descriptors and invokes \`Llz7.k()\`, which starts per-source registration. | This proves ordering inside the adapter, not that LoggerScreen reaches the adapter. |
| Native registration | Each descriptor is handled separately. Ordinary sensor registration uses \`SensorManager.registerListener\`; its Boolean return is ignored. Exceptions are logged and the loop continues. | A started recording may contain only a subset of requested sources, without a JS-level aggregate registration error. Retail-device false/throw cases may not be inducible. |
| Writer installation | \`internalStartRecording\` writes initial Metadata.csv, then installs per-source writer objects in the writer map. The native stream-open Promise is retained but not awaited by the map callback. | Writer-map presence can precede native stream readiness. Initial Metadata.csv is fire-and-forget. |
| Event admission | \`onNewData\` transforms an event, looks up the source writer, and returns immediately when the writer is absent. There is no startup queue or replay. | An event delivered before that source's writer-map insertion is discarded. This is a conditional loss mechanism, not proof it occurs on every normal start. |
| Stream readiness | Events may be buffered while the writer's stream-open Promise is pending. Flush waits for that Promise before draining the buffer. | Open rejection occurs before buffer drain; later native write rejection occurs after the JS buffer is cleared and that batch is not restored. |
| Native stop | Native stop marks acquisition stopped, unregisters providers/listeners, emits the pending native batch, clears its delayed flush and requests \`HandlerThread.quitSafely()\`. | It does not join the HandlerThread. A final native batch emission is not proof that all queued JS callbacks have finished. |
| JS stop | The subscription \`remove()\` invokes native stop and schedules JS listener removal 50 ms later. The manager then separately waits 50 ms before it enumerates writers and closes them via \`Promise.all\`. | The grace period is a timer, not an acknowledged JS-event-queue drain barrier. Each writer-map entry is cleared before its close Promise resolves; a late event then sees no writer and is dropped. |
| End callback | The recording object is added to the catalogue before the manager's \`stopRecording()\` is awaited. | Catalogue presence is not proof that every file finalized. There is no rollback in the traced callback if stop rejects. |
| Stop failure / cleanup | Any writer-close rejection rejects the aggregate close and prevents that invocation from reaching \`stopAudio()\`. The end callback's post-stop cleanup is success-only. | A failure can leave a catalogue entry plus incomplete CSV/media and skipped resource cleanup. Exact user-visible recovery remains runtime work. |

### Key distinction

Three independent states must be observed; they must not be collapsed into a single “recording started” Boolean:

1. Native acquisition is active and delivering events.
2. A per-source writer object exists, so JS admits events for that source.
3. The native file stream is open and can accept writes.

The original source proves that these boundaries are separate. It does not prove their outer runtime ordering on the normal LoggerScreen route.

## 2. RT-01 runtime matrix

Run each ordinary scenario from an idle state with a disposable recording configuration. Keep Microphone, Camera and checkpointing disabled for the start/admission baseline. Use one continuously available fast source (Accelerometer is suitable) and optionally one slower source. Do not change sensor settings between scenarios unless the scenario specifically calls for it.

| Case | Operator action | Evidence to retain | What the case can establish |
|---|---|---|---|
| **01-A Normal first event** | Start once; mark the tap; mark the first live sample shown by the app; wait another 5 seconds; stop normally. | Before/start/first-row/stable/stop/finalized snapshots, logcat, complete recording folder, first 20 rows per CSV. | Whether the normal route records data; the first persisted event timestamp relative to the user action; whether source files and catalogue entry appear. It does not, by itself, reveal the exact internal call ordering. |
| **01-B Immediate stop** | From idle, tap Start and immediately tap Stop. | Action-pair marker, post-stop snapshots, exported folder, UI observations. | Whether the start/stop race leaves a catalogue row, header-only/empty files, an error, or resources still active. Record what happened; do not infer a required outcome from static code alone. |
| **01-C Duplicate start** | Tap Start, then repeat the start action while the first transition is still in progress. | Marker after the repeated action, logcat, snapshots, catalogue and file inventory. | Whether the component prevents a second start, and whether the recording-manager duplicate guard is reached. The inner \`internalStartRecording\` guard logs and ignores duplicate setup; it does not prove how the UI handles a rapid second tap. |
| **01-D Stop under load** | Start and wait for rows; while the fast source is producing callbacks, tap Stop. | Stop-action and finalized snapshots, logcat, CSV tail rows and timestamps. | Whether final rows arrive and are persisted around stop; whether files continue changing after the UI stop action. The 50 ms delay is not assumed to be a complete drain barrier. |
| **01-E Background/resume** | Start; background the app and turn the screen off briefly; return to the app; stop normally. | Foreground/background snapshots, sensorservice and service dumps, logcat, exported CSVs. | Whether acquisition/session state survives the tested device/OS transition. This is an observational lifecycle fixture, not a proof of every OEM's behavior. |
| **01-F Registration false/throw** | Only with a controlled instrumented environment, force one ordinary \`registerListener\` call to return false and a separate run to throw. | Per-descriptor native call/return/exception trace, app log, source-file inventory. | Confirms the statically recovered partial-registration behavior. If no safe injection is available, mark **NOT RUN**; do not substitute a permission-denied test and call it equivalent. |
| **01-G Writer-close rejection** | In an emulator/instrumented build, force one selected writer close to reject while other writers are active. | Injected source, native close result, catalogue state, all CSV/media files, audio state, UI error and post-stop resource snapshots. | Confirms whether one rejection skips microphone finalization and the end callback's later cleanup. Never induce this on a device containing valuable recordings. |
| **01-H Listener-removal window** | Under instrumentation, deliver/observe callbacks at native stop, final native batch emission, the 50 ms JS listener-removal timer and writer-map clearing. | Monotonic timestamps at each boundary, callback count, source writer-map state and CSV tail. | Determines whether a callback can arrive after its writer entry is cleared or after the 50 ms grace interval. A snapshot-only test cannot prove this interleaving. |

### Retail-device versus instrumented cases

01-A through 01-E are practical with a retail handset and ADB. 01-F through 01-H require instrumentation or a deliberately controlled test build to establish the internal boundary or inject a failure. A normal \`dumpsys sensorservice\` snapshot is state evidence, not a timestamped history of every registration or callback.

## 3. Capture and analysis procedure

Use [\`capture_rt01_matrix.sh\`](scripts/capture_rt01_matrix.sh) from a host with ADB installed:

\`\`\`sh
PACKAGE=<installed.package.id> bash ./analysis/scripts/capture_rt01_matrix.sh ./fixture-RT01
\`\`\`

For multiple connected devices, pass the serial as the second argument or set \`ADB_SERIAL\`. Set \`CAPTURE_SCREENSHOTS=1\` to opt into screenshots; screenshots are off by default. The helper does not tap controls, change app settings, clear logcat or export the private app recording directory. The operator performs the actions at each prompt and exports the resulting recording folder separately.

The `first-live-sample` marker records when the operator first sees the app display a live sample. Identify the first persisted row later from the exported CSV bytes and their event timestamp; do not treat the UI marker as the write time.

The helper records:
- installed base/split APK files and SHA-256 values;
- device model/build, app package state, storage state and device uptime;
- timestamped \`dumpsys sensorservice\`, activity-service and package snapshots;
- host/device markers in a TSV timeline and \`RT01_MARK\` logcat entries;
- a local hash manifest for captured files.

Keep the fixture directory private until logcat, screenshots and sensor recordings have been reviewed for personal data. Do not commit raw Location or personal sensor data.

For each run, also preserve the full recording directory and produce:
\`\`\`sh
find exported-recording -type f -print0 | sort -z | xargs -0 sha256sum > recording-SHA256SUMS.txt
find exported-recording -type f -printf '%P\\t%s bytes\\n' | sort > recording-FILES.txt
\`\`\`

### Result worksheet

Complete one row per scenario. The capture helper does not fill behavioral conclusions automatically.

| Case | Run/device/date | Started? | First row / source timestamps | Final rows present? | Catalogue/file state | Error or cleanup issue | Result |
|---|---|---|---|---|---|---|---|
| 01-A |  |  |  |  |  |  | NOT RUN |
| 01-B |  |  |  |  |  |  | NOT RUN |
| 01-C |  |  |  |  |  |  | NOT RUN |
| 01-D |  |  |  |  |  |  | NOT RUN |
| 01-E |  |  |  |  |  |  | NOT RUN |
| 01-F |  |  |  |  |  |  | NOT RUN |
| 01-G |  |  |  |  |  |  | NOT RUN |
| 01-H |  |  |  |  |  |  | NOT RUN |

A case is **PASS** only when its required artifacts and observations support the stated conclusion. Use **INCONCLUSIVE** where timestamps or internal call boundaries are not observable. Use **NOT RUN** where the required device or injection method was unavailable. A missing first row is not automatically proof of startup loss: compare the sensor's actual callback sequence and timestamps, not just the gap from the tap.

## 4. Instrumentation points needed to close the ordering question

To prove the exact runtime sequence rather than infer it from output files, record monotonic timestamps and source identifiers at these boundaries:

1. LoggerScreen start action and \`runRecordingStart\` entry.
2. Native data-listener installation.
3. Manager \`subscribe()\` entry/exit, if invoked; native \`startRecording()\` entry/exit.
4. Each \`SensorManager.registerListener\` result or exception.
5. \`internalStartRecording\` entry/exit and each per-source writer-map insertion.
6. Native sensor callback, native event-batch emission and JS \`onNewData\` entry.
7. Writer-map lookup result, first CSV append, stream-open resolution, flush start/end and native write result.
8. Native stop entry, provider unregistration, final native batch emission, listener removal, writer-map deletion, writer-close completion and \`stopAudio()\`.
9. Catalogue insertion and the end callback's post-stop cleanup.

Use one monotonic clock domain where possible. Wall-clock timestamps alone can jump with clock correction or timezone changes. Preserve source names in a normalized form while retaining the original descriptor name for the exported record.

## 5. Current conclusion and rebuild decision boundary

- **Established statically:** missing writer entry means immediate event rejection; stream-open is asynchronous; native stop attempts a final-batch emission; writer closure follows a 50 ms grace timer; writer-close failure can short-circuit audio and end cleanup; catalogue insertion precedes local finalization.
- **Not established:** whether the normal LoggerScreen runtime starts native acquisition before or after its writer map is installed; whether any first events are actually lost; how often a callback crosses the stop window; and the observed UI/catalogue/resource state under real device failures.
- **No original-device RT-01 fixture is claimed as executed by this update.** Actions only checks the capture helper's shell syntax and static lint. Android runtime evidence must come from the fixture directory and exported recording artifacts.
- **Rebuild direction:** keep native acquisition, event admission and stream readiness as explicit separate states; do not discard events silently while a writer is being installed; quiesce/acknowledge event producers before clearing writer references; close every resource even if one close fails; and do not mark a catalogue item complete until persistence finalization reports its outcome. These are robustness requirements, not instructions to reproduce original-app failure behavior.
