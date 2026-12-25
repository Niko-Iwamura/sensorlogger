# Original APK analysis TODO

**Status date:** 2026-12-25  
**Branch:** `inspect-original-apks`  
**Companion status:** [ANALYSIS_STATUS.md](ANALYSIS_STATUS.md)

This is the working task list for reverse-engineering Sensor Logger Android 1.72 only. Existing 1.71/1.72 comparison reports are retained as historical evidence, but no additional 1.71 inspection or cross-version parity work is planned unless explicitly requested. It is an analysis plan, not an implementation checklist. Do not start Kotlin implementation from an item until its behaviour is sufficiently evidenced and the relevant contract is recorded.

## Priority 0 — native sensor acquisition (static analysis complete)

- [x] Recover `Llz7.i(ReadableArray)`, including descriptor storage, threshold setup and queue reset.
- [x] Recover `Llz7.e(List)`, including source dispatch, sensor resolution, unregister/re-register behaviour, requested sampling-period conversion and max-report-latency input.
- [x] Map Android sensor types to original app source names, including API-gated sensors and duplicate-source aliases.
- [x] Trace missing hardware, unsupported sensor types, false registration return and thrown registration exceptions.
- [x] Recover `Llz7.k()` and `Llz7.l()`, including start/reset, location cleanup, global listener unregister, final queue handling and HandlerThread shutdown.
- [x] Trace the `kz7` SensorEventListener callback and payload fields, accuracy, orientation conversion, pedometer baseline and barometer relative-altitude baseline.
- [x] Recover timestamp clock-domain conversion and the shared HandlerThread path.
- [x] Separate hardware sampling period, Android max report latency, native per-source filtering, app-side queue timing and the existing JavaScript gate.
- [x] Trace fused/GPS/network location callback dispatch and the fine/coarse permission mismatch.
- [x] Trace React host pause/resume/destroy and the BackgroundService foreground-notification/start/stop/task-removal path.
- [x] Compare the retained native acquisition/service classes between 1.71 and 1.72.
- [x] Publish [NATIVE_SENSOR_ACQUISITION_LLZ7_1.71_1.72.md](NATIVE_SENSOR_ACQUISITION_LLZ7_1.71_1.72.md) with Smali anchors, pseudocode, contracts, parity requirements and runtime fixtures.

**Static-analysis exit:** core acquisition path documented. This does not mean runtime parity is proven.

### Residual acquisition-specific work

- [x] Recover ba.run dispatch key 12: clear the scheduled flag, snapshot/replace the queue, update the batch clock and emit the batch; subsequent events can schedule another flush.
- [x] Resolve kx4 LocationRequest construction: high-accuracy priority, requested interval/min interval, builder-normalized max delay, 10 s max initial update age and remaining defaults.
- [x] Resolve b41.Y(list): return the first list element, or null when empty.
- [ ] Run the sensor-rate, timestamp, duplicate-sensor, location-permission, background-service and repeated start/stop fixtures listed in the native acquisition report.

## Priority 0 — recording start/stop admission and writer coordination (1.72 static analysis complete)

- [x] Trace the JS native bridge start order: install the `data` listener before invoking native start.
- [x] Recover the default 20 ms native event-batch interval and the separate configured sampling periods.
- [x] Trace per-descriptor native sampling-gate initialization and timestamp filtering.
- [x] Trace Android sensor registration period/max-report-latency arguments.
- [x] Establish failure handling: `registerListener` false is ignored; thrown exceptions are logged per source and do not abort the remaining descriptor loop.
- [x] Trace the native shared event queue, monitor, interval flush, 500-event threshold and final batch emission.
- [x] Trace native stop order: running flag, location removal, sensor unregister, final queue drain, delayed-flush cancellation and HandlerThread quitSafely.
- [x] Trace the JS bridge subscription's idempotent remove path and 50 ms delayed listener removal.
- [x] Trace the recording engine's 50 ms stop grace period, writer-map clearing, per-writer close and Promise.all failure behaviour.
- [x] Trace `onNewData` missing-writer early return and distinguish it from the native event batch.
- [x] Publish [RECORDING_START_STOP_ADMISSION_1.72.md](RECORDING_START_STOP_ADMISSION_1.72.md) with Hermes/Smali anchors, ordering, failure semantics and fixture requirements.
- [x] Trace the separate acquisition subscription helper and initial writer creation: subscribe() normalizes descriptors and invokes native start; internalStartRecording() installs per-source writer-map entries; onNewData() returns immediately for a missing writer. See [RECORDING_START_ADMISSION_AND_INITIAL_WRITER_SETUP_1.72.md](RECORDING_START_ADMISSION_AND_INITIAL_WRITER_SETUP_1.72.md).
- [x] Trace async stream-open readiness: internalStartRecording installs writer objects before the per-source writeStream Promise resolves; onNewData can buffer rows against the object while flush awaits the hidden stream-ID Promise. See [STREAM_OPEN_READINESS_AND_FAILURE_1.72.md](STREAM_OPEN_READINESS_AND_FAILURE_1.72.md).
- [x] Trace distinct flush I/O failure outcomes: writeStream-open rejection is captured before JS buffer drain; native write rejection occurs after buffer clear and is not restored; missing native stream UUID can use a success-shaped callback despite writing no bytes.
- [x] Trace per-writer flush/close guards: flush suppresses overlapping calls, close marks writer closing, waits for an active flush via 10 ms polling, then flushes pending tail and closes the stream.
- [x] Trace the direct LoggerScreen route: toggleRecording (#35906) → runRecordingStart (#35908); the direct route registers the Stream-provider callback, calls gotData (#21595) at 0x16b5, then invokes internalStartRecording at 0x17c5. The 0x159d instruction only loads the method reference. See [the coordinator trace](RECORDING_START_COORDINATOR_AND_SCHEDULED_SPLIT_ARGUMENTS_1.72.md).
- [x] Identify the manager module identity (module #1987 / factory HBC #1994), its LoggerScreen dependency binding, and concrete Compass Preview / Orientation Preview callers of subscribe() / unsubscribe(); distinguish Sensor Settings' separate native adapter (module #1315) and SandboxScreen's direct background-start call. See [the coordinator trace](RECORDING_START_COORDINATOR_AND_SCHEDULED_SPLIT_ARGUMENTS_1.72.md), section 2.1.
- [ ] Resolve the normal LoggerScreen recording workflow's actual native-acquisition start boundary: the direct #35908 generator invokes internalStartRecording but contains no manager.subscribe() call; determine whether acquisition is started by another app-level hook, external boundary or alternate route. Establish whether acquisition starts before or after writer-map installation. Keep first-event runtime fixtures open.
- [x] Publish [STOP_FAILURE_ORDERING_AND_AUDIO_CLEANUP_1.72.md](STOP_FAILURE_ORDERING_AND_AUDIO_CLEANUP_1.72.md) with raw HBC control-flow anchors proving microphone finalization is downstream of successful CSV writer Promise.all.
- [x] Publish [RECORDING_END_CATALOGUE_COMMIT_ORDER_1.72.md](RECORDING_END_CATALOGUE_COMMIT_ORDER_1.72.md) with raw HBC proof that catalogue addRecording precedes the stopRecording file-finalization call.
- [x] Publish [END_CALLBACK_POST_STOP_CLEANUP_1.72.md](END_CALLBACK_POST_STOP_CLEANUP_1.72.md) with raw HBC proof of success-only cleanup, resource callback inventory, non-awaited forEach teardown and pending-split behavior.
- [x] Publish [STREAM_OPEN_READINESS_AND_FAILURE_1.72.md](STREAM_OPEN_READINESS_AND_FAILURE_1.72.md) with HBC proofs for async open Promise storage, immediate writer-map insertion, event admission, buffer drain ordering and error handling.
- [ ] Run duplicate-start, immediate-stop, final-batch, registration-false/exception and late-callback-at-50-ms fixtures against the original APK.
- [ ] Runtime-test end callback order under writer-close failure: inspect whether the already-inserted catalogue entry remains, whether UI reports failure, and whether the same path is later recovered or left appearing finalized.
- [ ] Run startup-admission fixture with event timestamps around subscribe/native registration and writer-map installation; quantify first-row loss or confirm writer setup always precedes acquisition.

**Static-analysis exit:** source-level start/stop ordering and admission semantics are documented. Runtime callback scheduling and device registration outcomes remain open.

## Priority 0 — checkpoint and segment persistence (1.72 static analysis complete; critical runtime fixture open)

- [x] Recover checkpoint settings: disabled by default, 24-hour default, Relative mode default.
- [x] Trace Relative scheduling as elapsed-hour background intervals.
- [x] Trace Time of Day scheduling as the next local wall-clock hour multiple, including rounding, minimum interval and the 10-second near-boundary skip.
- [x] Recover per-source checkpoint ordering on the CSV-rotation branch: await writer close, clear the map entry only after close resolves, then reopen and reinstall the writer. Raw HBC also proves the conditional branch that advances curFileDir before this rotation; see [MICROPHONE_CHECKPOINT_PERSISTENCE_1.72.md](MICROPHONE_CHECKPOINT_PERSISTENCE_1.72.md).
- [x] Confirm checkpoint does not stop/re-register Android acquisition listeners.
- [x] Trace the event-loss interval after close and before replacement writer installation.
- [x] Trace Promise.all partial-progress semantics and resolve the active-microphone branch: stopAudio({keepSessionActive:true}) followed by setupAudio(Microphone), with no ordinary CSV Promise.all or metadata rewrite on that branch. See [MICROPHONE_CHECKPOINT_PERSISTENCE_1.72.md](MICROPHONE_CHECKPOINT_PERSISTENCE_1.72.md).
- [x] Trace splitRecording checkpoint call, segment counter/path list, title, study metadata, tags and catalogue update.
- [x] Trace addRecording reducer identity: exact recording.path strict equality suppresses a duplicate without merging updated title/tags; trace that splitRecording updates display metadata but does not assign recording.path. See [SEGMENT_CATALOGUE_PATH_IDENTITY_1.72.md](SEGMENT_CATALOGUE_PATH_IDENTITY_1.72.md).
- [x] Trace the segment-path accumulator (parent slot 139): splitRecording appends each supplied recording.path; the sole recovered consumer is the Stream status callback (#38111), which backfills sessionId/Stream tag metadata via updateRecording on prior paths when state becomes `streaming`. It has no local CSV/media/recovery/deletion consumer and is remote-stream bookkeeping outside the local rebuild scope; see [SEGMENT_CATALOGUE_PATH_IDENTITY_1.72.md](SEGMENT_CATALOGUE_PATH_IDENTITY_1.72.md).
- [x] Trace scheduled callback #38107 argument flow: its slots 1/2 are copied from runRecordingStart a1/a2, but the successful #35910 catalogue branch uses separate captured lexical environments and does not read wrapper argument slots 0/1. See [the coordinator and split trace](RECORDING_START_COORDINATOR_AND_SCHEDULED_SPLIT_ARGUMENTS_1.72.md).
- [ ] Resolve alias identity of the captured path/title object and captured addRecording object; run multiple Relative/Time-of-Day checkpoint fixtures to determine whether the path stays the same and catalogue rows are deduplicated.
- [x] Resolve segment-title consumer: three-digit sequence plus Smart Name/cache place, falling back to recording-date toDateString().
- [x] Trace checkpoint failure capture and continuation into segment catalogue bookkeeping.
- [x] Trace create-only per-segment sidecar helper and its Promise.all behaviour.
- [x] Publish [CHECKPOINT_SEGMENT_ROTATION_DEEP_DIVE_1.72.md](CHECKPOINT_SEGMENT_ROTATION_DEEP_DIVE_1.72.md) and correct [CHECKPOINT_SEGMENT_STOP_LIFECYCLE_1.72.md](CHECKPOINT_SEGMENT_STOP_LIFECYCLE_1.72.md).
- [x] Publish [CHECKPOINT_SEGMENT_SIDECAR_CALLGRAPH_1.72.md](CHECKPOINT_SEGMENT_SIDECAR_CALLGRAPH_1.72.md) with raw HBC slot bindings, both helper call sites, optional descriptor producers, exact destination construction and create-only failure semantics.
- [x] Publish [SEGMENT_CATALOGUE_PATH_IDENTITY_1.72.md](SEGMENT_CATALOGUE_PATH_IDENTITY_1.72.md) documenting path-only catalogue identity, scheduled callback argument mapping, and the segment-path array's remote Stream metadata backfill consumer.
- [x] Resolve the checkpoint path branch and current-directory transition from raw HBC: ordinary CSV rotation is preceded by makeCurFileDir(new Date()), so the earlier unconditional same-path append=false truncation claim is withdrawn. The active-audio + Microphone branch does not run CSV writer rotation.
- [ ] Run original-APK fixtures for both branches: verify directory transition and old CSV preservation on the ordinary branch; verify active-microphone CSV writers remain open and measure the resulting files on the audio branch.
- [x] Resolve post-split helper binding from raw HBC: splitRecording loads parent slot 150 = writePerSegmentFiles (#21613) after addRecording in the non-Camera branch; runRecordingStart also invokes it. Trace optional SensorZoo.json and StudyMetadata.json descriptors, path construction and create-only Promise.all behavior. See [CHECKPOINT_SEGMENT_SIDECAR_CALLGRAPH_1.72.md](CHECKPOINT_SEGMENT_SIDECAR_CALLGRAPH_1.72.md).
- [x] Resolve normal completed-start slot-141 state at split time: the start generator awaits the initial sidecar helper, then replaces the shared descriptor list with an empty array; the later split-side helper is therefore a no-op on the normal successful-start path. Actual optional sidecar file creation still requires configured Sensor Zoo / active-study fixtures.
- [ ] Run Relative/Time-of-Day boundary, DST/timezone-change, partial writer-close failure and crash-during-rotation fixtures.
- [ ] Run microphone checkpoint replacement fixture: capture Microphone.mp4 hash/duration after first checkpoint, second checkpoint and final stop; verify native mv replacement behavior and recoverability of earlier audio.

**Static-analysis exit:** schedule modes, checkpoint state-machine branches, conditional CSV rotation, active-microphone stop/reinitialization, segment catalogue update and failure continuation are documented. The earlier unconditional same-path CSV-truncation claim is withdrawn. A separate static risk remains: repeated active-microphone moves target the same Microphone.mp4, and native mv deletes an existing destination before rename. Runtime branch, row/hash and audio replacement fixtures remain open. Checkpoint is not transactionally safe.

## Priority 0 — interrupted recovery and metadata lifecycle (1.72 static contract and metadata call-site timeline documented; runtime fixtures open)

- [x] Trace orphan-directory discovery: root-level directories not already in catalogue.
- [x] Confirm recovery requires at least one immediate child filename ending in `.csv`; Metadata.csv is not required.
- [x] Confirm the predicate does not validate CSV size, header, rows, integrity or tail completeness.
- [x] Recover date reconstruction from UTC-style folder name through local Date construction, timezone-offset adjustment and ISO conversion.
- [x] Trace reconstructed catalogue fields, study metadata merge, optional stream session metadata and special FilesReceived tagging.
- [x] Trace per-candidate error isolation and Promise.all aggregation.
- [x] Trace the separate missing-audio-path path and recoverAudio move helper.
- [x] Trace reportInterruptedRecordings: last exit reasons and warning telemetry event; it is not a resume prompt.
- [x] Confirm original recovery does not reopen CSV writers, resume sensor acquisition or repair rows. User observation on S21 (new recording rather than continue) is consistent with the source-level contract.
- [x] Recover Metadata.csv v3 header, exact field order, separators, units, no-final-newline row, replacement open mode and timezone re-resolution on rewrite.
- [x] Recover writeMetadata argument caching and rewriteMetadata reuse of cached device ID/sensor descriptors/standardisation.
- [x] Confirm both metadata helpers fire writeFile without awaiting/returning its Promise; no completion barrier is provided by the helper return.
- [x] Publish [INTERRUPTED_RECOVERY_AND_METADATA_LIFECYCLE_1.72.md](INTERRUPTED_RECOVERY_AND_METADATA_LIFECYCLE_1.72.md).
- [x] Trace every writeMetadata/rewriteMetadata caller in the recording-manager closure: initial write from internalStartRecording after descriptor normalization and before per-source CSV stream setup; rewrite only from the ordinary CSV-rotation checkpoint completion path after makeCurFileDir and the per-source Promise.all; active-audio + enabled-Microphone checkpoint branch bypasses rewrite; no direct rewrite call in stopRecording. See [METADATA_WRITER_CALLGRAPH_1.72.md](METADATA_WRITER_CALLGRAPH_1.72.md) and [MICROPHONE_CHECKPOINT_PERSISTENCE_1.72.md](MICROPHONE_CHECKPOINT_PERSISTENCE_1.72.md).
- [ ] Run orphan directory fixtures: missing Metadata.csv, zero-byte CSV, Metadata.csv only, media-only directory, malformed folder date, timezone/DST boundaries and one unreadable sibling.
- [ ] Run metadata write failure and timezone-change rewrite fixtures; verify exact bytes and whether the app exposes a failure.

**Static-analysis exit:** recovery semantics are clear: catalogue reconstruction only, not recording continuation or file repair. Metadata helper bodies and the recording-manager call-site timeline are documented: initial write at recording start, rewrite on checkpoint completion, and no direct rewrite in normal stop. Runtime write failures, byte-level timezone rewrite and crash-window behaviour remain open.

## Priority 0 — StepWindow and step-filter semantics (1.72 static analysis complete; runtime checks open)

- [x] Recover raw HBC constructor capacity for Adaptive Threshold: `max(50, round(windowSizeSeconds * 100))`.
- [x] Recover raw HBC constructor capacity for Windowed Peak Detection: `max(10, round(windowSizeSeconds * 100))`.
- [x] Trace bounded ring-buffer append-until-full and modulo overwrite behaviour.
- [x] Distinguish Adaptive half-capacity startup from Windowed Peak full-capacity startup.
- [x] Trace midpoint/amplitude/rising-edge/cooldown logic and delayed strict-local-maximum/prominence/cooldown logic.
- [x] Trace fixed 0.2/0.8 magnitude smoothing and separate event-derived `dt`.
- [x] Publish [STEPWINDOW_CAPACITY_AND_FILTER_RING_BUFFER_1.72.md](STEPWINDOW_CAPACITY_AND_FILTER_RING_BUFFER_1.72.md) with raw HBC function anchors and rebuild contract.
- [ ] Run original-app step-count fixtures at multiple actual sensor rates and across window/cooldown/minimum-amplitude/prominence boundaries.

**Static 1.72 exit:** constructor and update semantics are recovered from bytecode/pseudo-source. This does not prove runtime parity on real devices.

## Priority 1 — native capture-source contracts (partial static analysis complete)

### Location/GPS interval semantics (1.72 effective getter fallback and in-recording adjustment path documented; initializer/runtime fixtures open)

- [x] Confirm the JS bridge forwards each Location descriptor's `sampleFrequencyMs` into native acquisition and applies a strict 95%-of-configured-interval timestamp gate.
- [x] Trace fused-location request construction: HIGH_ACCURACY priority, request interval and minimum interval use `periodMs`; maxUpdateAge is separately fixed at 10,000 ms; maxUpdateDelay is builder-normalized.
- [x] Trace GPS and network LocationManager request calls: configured period is passed as `minTimeMs`, with zero minimum-distance argument.
- [x] Record user clarification that the 10-second Location interval in the supplied export was manually selected; do not treat it as the app default.
- [x] Recover the effective Location getter fallback used when `sensorState.Location.speed` is absent/invalid: `getSensorSpeed(settings, "Location")` returns numeric `0`; the recording-start workflow uses the getter result in Location provider descriptors. See [LOCATION_FREQUENCY_ADJUSTMENT_AND_MAX_DEFAULT_1.72.md](LOCATION_FREQUENCY_ADJUSTMENT_AND_MAX_DEFAULT_1.72.md).
- [x] Trace the in-recording Location sampling-change callback: `sensor === "location"` maps the parsed interval to `location`, `locationnetwork`, and `locationgps`, then calls the recording manager's `adjustFrequency`; bridge and native helper statically re-request the listed provider callbacks. Runtime behaviour is not implied. See [LOCATION_FREQUENCY_ADJUSTMENT_AND_MAX_DEFAULT_1.72.md](LOCATION_FREQUENCY_ADJUSTMENT_AND_MAX_DEFAULT_1.72.md).
- [ ] Trace the lower-level settings-store initializer that creates/populates the persisted `sensorState.Location.speed` record; the effective getter fallback is resolved, but that initializer is not.
- [ ] Run default (getter fallback 0) and manual-10-second fixtures; measure provider callbacks separately from JS-admitted events and CSV rows.
- [ ] Change the Location interval during recording and observe fused/GPS/network callback re-registration and resulting cadence.

**Evidence:** [LOCATION_GPS_SAMPLING_CONTRACT_1.72.md](LOCATION_GPS_SAMPLING_CONTRACT_1.72.md), [LOCATION_FREQUENCY_ADJUSTMENT_AND_MAX_DEFAULT_1.72.md](LOCATION_FREQUENCY_ADJUSTMENT_AND_MAX_DEFAULT_1.72.md), [NATIVE_SENSOR_ACQUISITION_LLZ7_1.71_1.72.md](NATIVE_SENSOR_ACQUISITION_LLZ7_1.71_1.72.md), and [NATIVE_SENSOR_ACQUISITION_BRIDGE_AND_EVENT_GATE_1.72.md](NATIVE_SENSOR_ACQUISITION_BRIDGE_AND_EVENT_GATE_1.72.md).

- [x] Trace the core LocationManager/fused-location registration and callbacks in the native acquisition report.
- [x] Trace battery state and telemetry:
  - [x] Battery temperature, voltage, current-now and health bridge.
  - [x] Expo Battery power-state merge and Android receiver inventory.
- [x] Trace the Network recording polling path and native NetInfo lifecycle.
- [x] Trace the separate native interface inventory helper (up/non-loopback IPv4, address and netmask).
- [x] Trace microphone MediaRecorder permission, prepare, start, pause/resume, stop, duration, metering and release paths.
- [x] Consolidate 1.72 microphone temporary-file move, checkpoint-specific finalization, dBFS CSV separation and interrupted-audio recovery into [MEDIA_FILE_PERSISTENCE_1.72.md](MEDIA_FILE_PERSISTENCE_1.72.md).
- [x] Trace temporary microphone file path and the checkpoint-time stop/unload + conditional move/unlink path.
- [x] Trace camera module permission/status and start/stop/pause/resume/photo/snapshot APIs.
- [x] Document local photo/video temporary-file handling, timestamp naming and Camera/ destinations in [MEDIA_FILE_PERSISTENCE_1.72.md](MEDIA_FILE_PERSISTENCE_1.72.md); keep remote base64 upload paths out of local rebuild scope.
- [x] Trace local camera photo/video media paths and video timestamp-to-destination move.
- [x] Trace the JS Brightness polling getter and distinguish display brightness from TYPE_LIGHT illuminance.
- [x] Trace the JS Activity enablement check, native motion event subscription/start/stop wrapper, timestamp and recorded payload.
- [x] Confirm Android Headphone permission helper returns false; no Android Headphone capture path is exposed.
- [x] Inspect MotionEventStore segmented JSONL persistence and its 1,000-event read cap.
- [x] Identify MotionEventStore.append caller as MotionActivityUpdatesReceiver.onReceive; establish that its manifest receiver has no intent-filter, the module PendingIntent is implicit, and readAllAndClear has no direct DEX caller. Do not treat this spool as part of the live Activity event path without runtime evidence.
- [x] Trace NetInfo provider type/transport classification, connected/reachability calculation and NetworkCallback state changes.
- [x] Trace Wi-Fi SSID/BSSID, 0–99 RSSI strength level, frequency MHz, IPv4 address/netmask and link-speed fields.
- [x] Trace cellular carrier and subtype-derived generation (including the original HSPA+ → 4g classification).
- [x] Trace Ethernet first non-loopback IPv4 selection and netmask derivation.
- [x] Resolve fm0.c(int) transport-code mapping and the shared jp2 dispatch-key-25 refresh Runnable: onAvailable and onLinkPropertiesChanged schedule a main-Looper refresh after 250 ms; initial setup uses 0 ms.
- [ ] Validate permission denial, captive portal, VPN, Ethernet, disconnected, Wi-Fi and cellular generation results on Android versions in scope.
- [x] Resolve microphone stopAudio file disposition: quality !== disable moves to Microphone.<extension>; quality=disable with discardAudio=false unlinks; discardAudio is hardcoded false; keepSessionActive is a separate Audio session option.
- [x] Trace media finalization error propagation: fs.mv and fs.unlink are in stopAudio HBC catch ranges; the catch calls captureException + console.log then completes, so a failed media move/unlink can be swallowed while outer stop continues. See [MEDIA_FILE_PERSISTENCE_1.72.md](MEDIA_FILE_PERSISTENCE_1.72.md).
- [x] Confirm Camera's remote sendPhotos branch reads base64 for HTTP Push/MQTT/Stream; these publishing features are excluded from the rebuild.
- [x] Recover Camera settings fallbacks and CameraView props: Rear, Low, Images, 30 FPS, depth=false, flash=Off; format-based FPS clamp, photo/video/snapshot mode, microphone-permission audio gate and depth support gate.
- [x] Recover exact Camera quality/resolution/lens defaults from HBC: Lowest/Low/Medium/High JPEG quality 20/40/80/90, preferred resolutions 640×480 / 1280×720 / 1920×1080 / max, lens order wide-angle → ultra-wide-angle → telephoto; confirmed identical in 1.71/1.72.
- [ ] Runtime-confirm that the local Camera temp-file unlink Boolean is exactly the Skip Writing setting (UI semantics and branch behaviour strongly indicate this); local-only rebuild should persist photos under Camera/ by default.
- [x] Extract and trace the native ExpoBrightness module, including effective window/system brightness fallback, Settings.System normalization, WRITE_SETTINGS handling and the JS polling path.
- [x] Trace Light as Android TYPE_LIGHT / lux through the native sensor mapping and SensorEventListener.
- [ ] Trace remaining device-state adapters not covered by the sensor acquisition helper.
- [x] Isolate the native MotionActivityTracker module, ACTIVITY_RECOGNITION permission, Google Play services request interval, dynamic receiver lifecycle, event payload and activity/confidence mapping.
- [x] Resolve MotionEventStore reachability: append is called by the manifest receiver only; no direct readAllAndClear caller exists and the receiver has no intent-filter, so the spool is not proven active.
- [x] Trace Expo Battery receiver side-effects and prove the recorder uses getPowerStateAsync polling rather than battery event subscriptions; map state/level/power-mode events and observer registration/cleanup.
- [ ] Validate MediaRecorder and CameraView output on actual Android devices, including background execution and permission denial.
- [ ] Runtime-test microphone media move/unlink failure: force destination collision/rename failure, inspect source temp and destination bytes, and confirm whether stopRecording still emits its normal completion diagnostic.
- [ ] Validate Activity state/confidence events and Brightness values against the original app on Android.

**Evidence:** [NATIVE_CAPTURE_ADAPTERS_AND_MEDIA_1.71_1.72.md](NATIVE_CAPTURE_ADAPTERS_AND_MEDIA_1.71_1.72.md), [ACTIVITY_RECOGNITION_NATIVE_PIPELINE_1.71_1.72.md](ACTIVITY_RECOGNITION_NATIVE_PIPELINE_1.71_1.72.md), [EXPO_BRIGHTNESS_NATIVE_ADAPTER_1.71_1.72.md](EXPO_BRIGHTNESS_NATIVE_ADAPTER_1.71_1.72.md), plus the native acquisition report for Location and SensorManager.

**Exit criterion:** every in-scope capture source has a source-level contract, output schema, timestamp/interval policy, permissions, failure paths and stop/cleanup behaviour. Items still unchecked above must remain explicit rather than becoming guessed placeholders.

## Priority 1 — recording persistence and recovery (partial static analysis complete)

- [x] Trace live sensor CSV stream creation:
  - [x] Confirm JS opens writeStream with UTF-8 and append=false.
  - [x] Confirm native normal-path FileOutputStream(file, append) truncates for append=false.
  - [x] Trace native writeChunk and closeStream operations.
  - [x] Record stream UUID registry and remove-before-close ordering.
- [x] Trace JS per-source string buffers, CSV row/header construction and strict one-second flush threshold.
- [x] Recover the 50 MiB per-source pending-buffer cap and permanent per-source drop flag.
- [x] Trace Metadata.csv write/rewrite via writeFile default append=false and native r37 close path.
- [x] Trace createFile mode-5 branches: ordinary UTF-8 string sidecars reject existing paths with EEXIST and write without explicit close; URI-copy branch ignores the createNewFile Boolean, overwrites an existing destination, and closes both streams.
- [x] Trace the checkpoint/segment writer close-and-reopen ordering from the lifecycle report.
- [ ] Validate partial-write and OutputStream.close failure handling in runtime fixtures.
- [x] Trace checkpoint and stop writer-map ordering against onNewData; confirmed that events arriving while a source writer entry is undefined are dropped rather than buffered (see the writer persistence report).
- [ ] Runtime-test the confirmed close/reopen event-drop window and quantify its occurrence on supported Android devices.
- [x] Trace Promise.all partial failure and already-started close/reopen operations for checkpoint and stop; no rollback exists.
- [x] Trace stopRecording failure ordering: subscription removal + 50 ms grace, then CSV writer Promise.all, then stopAudio only after CSV closure succeeds. A writer-close rejection is rethrown before microphone stop/unload/move; see [STOP_FAILURE_ORDERING_AND_AUDIO_CLEANUP_1.72.md](STOP_FAILURE_ORDERING_AND_AUDIO_CLEANUP_1.72.md).
- [x] Trace user-confirmed end callback ordering: Function #39638 dispatches addRecording before calling recordingManager.stopRecording; its catch rethrows without a catalogue rollback. If local stop fails, the catalogue entry may already exist without completed writer/media finalization. See [RECORDING_END_CATALOGUE_COMMIT_ORDER_1.72.md](RECORDING_END_CATALOGUE_COMMIT_ORDER_1.72.md).
- [x] Trace full post-stop cleanup state: interval-tone timer, stop tone, keep-awake/proximity/brightness restoration, recording-state reset, Activity-module no-op, slot-132 callback array and pending-split catch. Confirm all post-stop steps are success-only after the awaited stopRecording Promise. See [END_CALLBACK_POST_STOP_CLEANUP_1.72.md](END_CALLBACK_POST_STOP_CLEANUP_1.72.md).
- [x] Enumerate slot-132 cleanup producers: Camera Video stop + Camera sampling timer, Battery/Battery Temp/Brightness/Network/WiFi update disposers, Activity update disposer, Bluetooth stopScan/disconnectAll, checkpoint background timers and Meshtastic stop. Confirm Array.forEach ignores returned Promises; asynchronous cleanup is not joined.
- [ ] Runtime-test end cleanup on CSV-close rejection and on successful Video end; determine whether camera capture/timers and polling callbacks continue, whether stop returns before CameraView finalizes, and whether state/keep-awake resources remain active.
- [ ] Runtime-test one CSV OutputStream.close failure with microphone active; verify whether MediaRecorder remains active, whether its temp file continues growing, and whether a later lifecycle callback recovers or abandons it.
- [x] Trace static disk-full/write-failure and JS buffer retention: the pending string is drained before native write; writeChunk error rejects the inner write Promise, but flush catches it through captureException and completes without restoring the batch; onNewData does not await flush. Missing native UUID can still look success-shaped. See [STREAM_OPEN_READINESS_AND_FAILURE_1.72.md](STREAM_OPEN_READINESS_AND_FAILURE_1.72.md).
- [x] Establish static crash-loss boundary: pending JS buffer content is volatile and lost on process death; a partially completed native write remains filesystem-dependent.
- [x] Trace static recovery scope: orphan directories are catalogue-reconstructed based on CSV-child evidence; audio has a metadata-directed best-effort move; no general camera/media integrity scan or CSV row repair is shown.
- [x] Confirm no explicit FileDescriptor.sync/FileChannel.force call in the traced stream path.
- [ ] Runtime-test disk-full, partial OutputStream.write, OutputStream.close failure, process kill during a write, and sudden power loss to determine exact persisted bytes and tail-row shape.
- [x] Trace the Records delete confirmation, backup warning, catalogue reducer and asynchronous cleanup helper; identify that filesystem cleanup is not awaited before catalogue removal.
- [x] Trace interrupted audio recovery from recordingData.audioPaths through recoverAudio to fs.mv, including its logged failure path.
- [x] Resolve Records delete confirmation/backup warning, selected recording.path mapping, asynchronous cleanup ordering, recursive ReactNativeBlobUtil unlink semantics, nested media removal and derived export-variant cleanup (.json/.zip/.csv/.xlsx/.kml/.sqlite; plus .parquet.zip in 1.72).
- [x] Recover exact Metadata.csv v3 header/12-column field order, field provenance, UTC recording-folder format (YYYY-MM-DD_HH-MM-SS), millisecond epoch value, sensor/frequency delimiters, raw CSV concatenation and no-final-newline behaviour from 1.71/1.72 HBC.
- [x] Trace rewriteMetadata caching and dynamic timezone re-resolution; identify that writeMetadata/rewriteMetadata start fs.writeFile without awaiting or returning its Promise.
- [ ] Runtime-fixture byte-for-byte Metadata.csv output, timezone changes between write/rewrite, hostile commas/newlines in model/settings, and metadata I/O failure.

**Evidence:** [RECORDING_FILE_WRITER_PERSISTENCE_1.71_1.72.md](RECORDING_FILE_WRITER_PERSISTENCE_1.71_1.72.md) (including deletion, audio recovery and Promise.all failure addenda), [CHECKPOINT_SEGMENT_STOP_LIFECYCLE_1.72.md](CHECKPOINT_SEGMENT_STOP_LIFECYCLE_1.72.md), [FILENAME_AND_INTERRUPTED_RECOVERY_1.71_1.72.md](FILENAME_AND_INTERRUPTED_RECOVERY_1.71_1.72.md), [FILENAME_PRESET_AND_EXPORT_PATH_AUDIT_1.71.md](FILENAME_PRESET_AND_EXPORT_PATH_AUDIT_1.71.md), and [EXPORT_NAMING_ENTITLEMENT_AND_PREPARATION_AUDIT_1.71.md](EXPORT_NAMING_ENTITLEMENT_AND_PREPARATION_AUDIT_1.71.md).

**New source-to-rebuild audit:** [RECORDING_PERSISTENCE_REBUILD_GAP_AUDIT_1.72.md](RECORDING_PERSISTENCE_REBUILD_GAP_AUDIT_1.72.md) compares the original 1.72 writer/checkpoint/metadata/recovery paths with the Kotlin service, writer and repository. It identifies implementation gaps and orders the next work: (1) writer cleanup and serialized stop/start, (2) checkpoint/segment rotation, (3) orphan recovery and metadata lifecycle, (4) deterministic failure/crash fixtures. MCP is explicitly last.

**Exit criterion:** file lifecycle, failure semantics and recoverability are explicit state transitions; durability is not claimed without a fixture.

## Priority 1 — export completeness

- [x] Build a single 1.71/1.72 export matrix covering ZIP, JSON, SQLite, XLSX, Combined CSV, KML and 1.72 Parquet-in-ZIP, with engine, input filters, output layout, sidecars, option semantics, version delta and fixture gaps (see EXPORT_FORMAT_MATRIX_1.71_1.72.md).
  - [x] JSON native dispatcher, CSV selection, row-field mapping, _decoded flattening and serviceUUIDs conversion (see [JSON_EXPORT_NATIVE_SERIALIZATION_1.71.md](JSON_EXPORT_NATIVE_SERIALIZATION_1.71.md)); runtime fixtures remain open.
  - [x] SQLite static path, dynamic schema/type inference, Tags array-to-inline-SQL mapping, conditional StudyMetadata side-table, CSV row batching and mmap PRAGMA (see [SQLITE_EXPORT_SCHEMA_AND_IMPORT_1.71.md](SQLITE_EXPORT_SCHEMA_AND_IMPORT_1.71.md)); SQL quoting/async completion order and runtime fixtures remain open.
  - [x] XLSX static file ordering, worksheet naming, chunked UTF-8 reader, row cap, SheetJS AOA conversion and base64 write; 1.71 descending lexical order differs from 1.72 Result-first / Metadata-second / localeCompare ascending (see [XLSX_EXPORT_SHEETSJS_1.71_1.72.md](XLSX_EXPORT_SHEETSJS_1.71_1.72.md) and [EXPORT_1.71_VS_1.72_LEGACY_ROUTE_DIFF.md](EXPORT_1.71_VS_1.72_LEGACY_ROUTE_DIFF.md)); runtime fixtures remain open.
  - [x] Combined CSV static source flow and reducer semantics (see [COMBINED_CSV_RESAMPLING_AND_AGGREGATION_1.71.md](COMBINED_CSV_RESAMPLING_AND_AGGREGATION_1.71.md)); original-app fixtures remain open.
  - [x] KML static route selection, header contract, XML template and direct field mapping (see [KML_EXPORT_NATIVE_WRITER_1.71.md](KML_EXPORT_NATIVE_WRITER_1.71.md)); malformed-input/encoding fixtures remain open.
  - [x] ZIP / raw recording archive (static native archive semantics traced; runtime parity fixtures remain open).
  - [x] Parquet-in-ZIP 1.72 static route, settings, JNI conversion contract, type inference, sidecar/media preservation and CSV fallback (see [EXPORT_UPDATE_ANALYSIS_1.72.md](EXPORT_UPDATE_ANALYSIS_1.72.md) and [NETWORK_WIFI_PARQUET_PARITY_1.71_1.72.md](NETWORK_WIFI_PARQUET_PARITY_1.71_1.72.md)); independent-reader and malformed-input fixtures remain open.
- [x] Static trace of each format's input selection, filtering, filename path, metadata/sidecar inclusion, media preservation, output layout and cleanup is consolidated in [EXPORT_FORMAT_MATRIX_1.71_1.72.md](EXPORT_FORMAT_MATRIX_1.71_1.72.md) and the linked format-specific reports. Remaining work is runtime fixture validation.
- [x] Trace Combined CSV configuration, per-file parser construction, UTF-8 input/output, output header naming, resampling grid, half-open bucket boundaries, numeric reducers, categorical reducers, mode tie-break, absolute-value handling and forward-fill/blank-gap behaviour; see [COMBINED_CSV_RESAMPLING_AND_AGGREGATION_1.71.md](COMBINED_CSV_RESAMPLING_AND_AGGREGATION_1.71.md).
- [ ] Runtime-validate Combined CSV with boundary, mixed-type, malformed, missing-value, multiple-rate and annotation fixtures; confirm source file enumeration order and exact output bytes.
- [x] Trace JSON row schema and special-field conversion semantics; see [JSON_EXPORT_NATIVE_SERIALIZATION_1.71.md](JSON_EXPORT_NATIVE_SERIALIZATION_1.71.md).
- [x] Trace SQLite database location, mmap PRAGMA, per-CSV dynamic tables, first-row type inference, bound row batches, unconditional Tags table and tag-array inline INSERT, and conditional StudyMetadata schema/import; see [SQLITE_EXPORT_SCHEMA_AND_IMPORT_1.71.md](SQLITE_EXPORT_SCHEMA_AND_IMPORT_1.71.md). SQL literal escaping and effective async completion order remain runtime fixture tasks.
- [x] Trace XLSX worksheet naming, version-specific filename ordering, string cell arrays, 10,000-line cap, streaming UTF-8 reader and SheetJS serialization; see [XLSX_EXPORT_SHEETSJS_1.71_1.72.md](XLSX_EXPORT_SHEETSJS_1.71_1.72.md). Runtime fixtures remain open.
- [x] Trace KML source filter, exact headers, timestamp and coordinate field mapping, document structure and lack of XML escaping; see [KML_EXPORT_NATIVE_WRITER_1.71.md](KML_EXPORT_NATIVE_WRITER_1.71.md). Runtime malformed/no-file fixtures remain open.
- [x] Trace the ZIP JavaScript wrapper, RNZipArchive native module registration, compression-level mapping, background worker, top-level directory enumeration, and progress-event payload; see [ZIP_WRAPPER_AND_EXPORT_HANDOFF_1.71.md](ZIP_WRAPPER_AND_EXPORT_HANDOFF_1.71.md).
- [x] Trace the obfuscated ZipFile/ZipParameters dependencies: DEFLATE level 2 (`FASTER`) for non-empty files, STORE for directories/empty files, UTF-8 entry names, hidden-file inclusion, symlink exclusion/dangling-link failure, recursive unsorted `listFiles()` traversal, root-folder policy, canonical relative entry names, timestamps, Linux file attributes and ZIP64 handling; see [ZIP_WRAPPER_AND_EXPORT_HANDOFF_1.71.md](ZIP_WRAPPER_AND_EXPORT_HANDOFF_1.71.md).
- [x] Trace the ZIP worker's source-folder producer, temporary suffix producer, ZIP call, final filename producer, existence check and `fs.mv` source/destination order; see [EXPORT_TEMP_PATH_AND_FINAL_MOVE_TRACE_1.71.md](EXPORT_TEMP_PATH_AND_FINAL_MOVE_TRACE_1.71.md).
- [ ] Runtime-resolve the relative `.zip.tmp` base directory and exact captured temp-path alias; establish existing-final-file and failed-move cleanup behaviour, then run original-app ZIP fixtures for filename, entry-order, timestamp, hidden-file, symlink and empty-directory parity.
- [ ] Runtime-validate Parquet schema inference, fixed text whitelist, empty/header-only/zero-byte files, mixed-type rows, CSV fallback, Zstandard output and independent-reader compatibility.
- [x] Trace the filename-preset lookup by ID, use of the actual sequence array, date-token classification, device-ID provider call and keep-awake activation; see EXPORT_NAMING_ENTITLEMENT_AND_PREPARATION_AUDIT_1.71.md.
- [x] Recover the exact isPaidSubscriber truth table and setSubscription nullish-transition feedback side effect; subscription source normalization and full preset-row callback remain open. The callback excerpt confirms the custom-name denial and incompatible-pattern alert branches, but not every guard predicate.
- [x] Trace the 1.5× available-disk-space preflight, ZIP wrapper call site, native ZIP worker and library-level archive-entry semantics; see [ZIP_WRAPPER_AND_EXPORT_HANDOFF_1.71.md](ZIP_WRAPPER_AND_EXPORT_HANDOFF_1.71.md). Temporary-path base resolution and collision/failure behaviour remain runtime-fixture tasks.
- [x] Cross-check the visible export format metadata/entitlement flags, all 18 filename presets and token sequences, Combined CSV grouping/resampling settings, and 1.72 Parquet precision/compression options against their consumer branches; unresolved filename-preset guard predicates and subscription source normalization remain explicitly documented in [EXPORT_NAMING_ENTITLEMENT_AND_PREPARATION_AUDIT_1.71.md](EXPORT_NAMING_ENTITLEMENT_AND_PREPARATION_AUDIT_1.71.md).
- [x] Document known original export defects separately from parity requirements and recommended rebuild corrections in Section 5 of [EXPORT_FORMAT_MATRIX_1.71_1.72.md](EXPORT_FORMAT_MATRIX_1.71_1.72.md), including literal-comma CSV parsing, JSON string typing, SQLite identifier/SQL quoting limitations, XLSX row truncation, Combined CSV reducer quirks, KML XML escaping and ZIP temporary-path uncertainty.

**Exit criterion:** no export option is left as a UI-only label; each has a traced code path, output contract or explicitly recorded unresolved status.

## Priority 1 — records, filters and naming parity

- [ ] Complete the Recordings screen interaction inventory.
  - [x] Sorting choices and comparator behaviour (including the reversed Longest/Shortest Duration comparator bug; runtime confirmation remains open).
  - [x] Tag filter AND semantics, empty selections and stale-selection pruning.
  - [x] Bulk selection path mapping and tag-editor full/partial/none normalization.
  - [x] Rename/title update and delete path mapping/backup warning; filesystem failure and duplicate/missing-directory edge cases remain covered by separate persistence work.
  - [x] Duration display consumes the recorded millisecond duration; reversed duration sort labels are documented as an original bug.
- [x] Trace Sensor Zoo filter controls and settings from category screen through persisted per-category mode/parameter state, defaults, Discard Changes? confirmation, requirements/enablers, invalidation handling and recording processor construction. Static evidence: SENSOR_ZOO_FILTER_CATALOGUE_AND_CONFIGURATION_1.71_1.72.md.
- [x] Inventory all four standard Sensor Zoo categories and every built-in processor, its inputs/driver/fallback, outputs/replacements/appends, parameters/ranges/defaults, requirement checks and processor implementation paths. Static evidence: SENSOR_ZOO_FILTER_CATALOGUE_AND_CONFIGURATION_1.71_1.72.md; runtime algorithm equivalence remains untested.
- [ ] Trace custom processor/plugin loading only insofar as it is a local feature; exclude remote plugin services.
- [x] Recover all 18 filename preset IDs and actual token sequences; document the preset-3 ID/sequence mismatch in [FILENAME_PRESET_AND_EXPORT_PATH_AUDIT_1.71.md](FILENAME_PRESET_AND_EXPORT_PATH_AUDIT_1.71.md).
- [x] Trace `makePath` token transforms, path assembly, local-date locale dependence, epoch units, device-ID cleanup and platform token from HBC.
- [x] Recover the six-argument `makePath` contract: argument 0 passes through as the UTC token; argument 1 is the recording name; argument 2 supplies the Date used by local/epoch tokens; argument 3 is the sequence; arguments 4/5 supply device ID/aggregation. Path assembly and undefined-token filtering are documented in [MAKEPATH_ARGUMENT_CONTRACT_AND_UTC_CALLER_BOUNDARY_1.71.md](MAKEPATH_ARGUMENT_CONTRACT_AND_UTC_CALLER_BOUNDARY_1.71.md).
- [x] Resolve the `sharePaths` completion callback and trace `makePath` argument 0 to its producer. The callback is a post-share recording-name/cache updater; the per-recording worker separately calls `makePath(record.path, record.title, record.date, sequence, deviceId, aggregation)`. `record.path` is `curFileDir`, the UTC `YYYY-MM-DD_HH-MM-SS` directory component. See [EXPORT_UTC_TOKEN_PRODUCER_AND_WORKER_TRACE_1.71.md](EXPORT_UTC_TOKEN_PRODUCER_AND_WORKER_TRACE_1.71.md).
- [x] Trace Sensor Logger 1.72 Smart Name/Cache Names settings separation, cached-name getter, 20-entry FIFO retention, Integrated-workflow cache insertion preconditions, first-valid-location capture, squared-degree nearest-cache lookup, cache-hit short-circuit ahead of reverse geocoding, and reverse-geocoder address-priority candidate filtering; see [SMART_NAME_AND_CACHED_LOCATION_NAMING_1.72.md](SMART_NAME_AND_CACHED_LOCATION_NAMING_1.72.md).
- [ ] Recover any remaining caller of `segmentTitle` and determine the exact segment filename/label consumer; the persisted recording-title reducer (HBC #13690) accepts a caller-supplied title and does not read the Smart Name closure. The traced rename and Integrated-workflow callers supply user text. Automatic main-title assignment is not supported by current evidence. Also test geocoder-error/no-network/cache-hit fallback behaviour; see [SMART_NAME_AND_CACHED_LOCATION_NAMING_1.72.md](SMART_NAME_AND_CACHED_LOCATION_NAMING_1.72.md).
- [ ] Complete locale/time-zone/DST fixtures for local date tokens; static analysis has established the device-default locale/time-zone dependency and the component reordering.
- [ ] Record each observed original UI bug and make an explicit parity-versus-correction decision.

**Exit criterion:** every local Records/filter/naming control has a mapped state variable, action, persistence effect and resulting file/catalogue behaviour.

**Sensor Zoo residuals (static):**
- [ ] Recover the inherited StepWindow base-class conversion from windowSize/sample cadence to ring-buffer capacity; the decompiler does not expose the CreateBaseClass constructor.
- [x] Recover Route MAX_POINTS from both HBC bundles: 5,000 points; verify strict > checks for GeoJSON import/shared setter and >= guard for map-editor additions. The adjacent 1,000,000 value is the polyline coordinate scale, not the cap. See [ROUTE_POSITION_FILTER_MAX_POINTS_1.71_1.72.md](ROUTE_POSITION_FILTER_MAX_POINTS_1.71_1.72.md). Runtime boundary fixtures remain open.
- [ ] Run deterministic input-vector fixtures against Sensor Logger 1.72 for every custom algorithm, including NaN, missing optional magnetometer/gravity, zero vectors, invalid dt and reset paths.

## Priority 1 — UI parity inventory

- [ ] Build a screen-by-screen UI parity matrix against the original APK.
- [ ] For each screen/dialog, capture:
  - [ ] Entry point and navigation destination.
  - [ ] Visible controls, labels, defaults and ordering.
  - [ ] Tap/long-press/swipe interactions.
  - [ ] Dialog validation, cancellation and error states.
  - [ ] Persisted setting changes and immediate side effects.
  - [ ] Dynamic states for unavailable sensors, permissions and active recording.
- [ ] Cover at minimum:
  - [ ] Sensor selection and per-sensor settings.
  - [ ] Capture configuration and naming.
  - [ ] Active recording controls, annotations and status.
  - [ ] Records list, filters, sorting, bulk actions and rename.
  - [ ] Export format/options/destination flows.
  - [x] Local processing / Sensor Zoo configuration (behaviour and control flow documented; visual geometry/screenshots remain part of the full UI matrix).
- [ ] Separate visual geometry/style observations from behaviour contracts.
- [ ] Keep CardNest as an architecture/code-organization reference only; do not copy its UI.

**Exit criterion:** a native Android Views/XML implementation can be built from the matrix without inventing screen structure or interaction behaviour.

## Priority 2 — version delta and evidence quality

- [x] Produce the focused export-route 1.71/1.72 native class diff and compare key Hermes helper sizes/behaviour; see [EXPORT_1.71_VS_1.72_LEGACY_ROUTE_DIFF.md](EXPORT_1.71_VS_1.72_LEGACY_ROUTE_DIFF.md) and [original-apk-1.72/legacy-export-smali-diff.md](original-apk-1.72/legacy-export-smali-diff.md). The 26-class export subset is compared; a whole-APK class/resource/bundle inventory comparison remains open.
- [ ] Produce a complete 1.71/1.72 APK inventory comparison.
  - [ ] Manifest and permissions.
  - [ ] Native classes and methods.
  - [ ] React Native bridge modules.
  - [ ] Hermes bundle strings/functions and relevant call paths.
  - [ ] Resources and UI strings.
  - [ ] Native libraries and exported symbols.
- [ ] Identify which reports describe 1.71 baseline, 1.72 behaviour or shared behaviour.
- [ ] Verify every source anchor against the checked-in reproducible trace or APK extraction output.
- [ ] Add exact source anchors to reports that currently summarize without enough navigation detail.
- [ ] Correct stale or malformed analysis indexes and cross-links.
- [ ] Keep decompiler uncertainty visible; do not convert pseudo-source into a claim of original source fidelity.

**Exit criterion:** reviewers can identify the source version and evidence basis for every major implementation contract.

## Priority 2 — runtime validation fixtures

Static analysis is not runtime validation. Create reproducible tests using the original APK and record device model, Android version, permissions, settings, steps, observed files and hashes.

- [ ] Sensor-rate fixtures: Max, common presets, custom periods, rate changes mid-recording and unavailable sensors.
- [ ] Timestamp fixtures: compare native event time to elapsed realtime and wall clock; test sleep/resume and clock changes.
- [ ] Lifecycle fixtures: foreground/background, screen off, permission denial, process kill, service restart and normal stop.
- [ ] Persistence fixtures: checkpoint boundary, segment rotation, disk-full/write failure, abrupt kill during write and recovery.
- [ ] Network fixtures: connected/disconnected, Wi-Fi scan success, throttling, permission denial, location off and Android-version differences.
- [ ] Bluetooth fixtures: advertisements, configured peripheral, GATT lookup, decoder success/failure, disconnect and permission denial.
- [ ] Export fixtures: empty recording, one row, header-only file, malformed CSV, quoted delimiters, nulls, mixed types, large files and media.
- [ ] Combined CSV fixtures: exact bin edges, missing intervals, ties, multiple source rates and upsampling.
- [ ] UI fixtures: capture screenshots and interaction outcomes for each parity-matrix screen.

For each fixture, record:
- original APK version and SHA-256;
- device model, Android build and app permissions;
- exact settings and reproduction steps;
- expected result inferred from static source;
- observed result from original APK;
- generated file inventory and SHA-256;
- mismatch analysis and resulting spec change.

**Exit criterion:** a fixture is repeatable by another developer and the expected/observed distinction is explicit.

## Priority 3 — consolidate into implementation-ready specification

- [ ] Update `IMPLEMENTATION_CONTRACTS_1.71_1.72.md` from the focused reports.
- [ ] Create a source-to-Kotlin responsibility map: pure Kotlin/JVM core versus Android platform adapter versus UI.
- [ ] Define canonical event, recording, metadata, segment, catalogue, filter and export models.
- [ ] Define timestamp and unit policy at every boundary.
- [ ] Define compatibility policy for legacy CSV/Metadata.csv and export formats.
- [ ] List original bugs to correct and behaviours to preserve.
- [ ] Add acceptance criteria and test cases for each in-scope feature.
- [ ] Mark a feature implementation-ready only when its source contract and unresolved risks are explicit.

**Exit criterion:** the rebuild can proceed feature-by-feature with no undocumented assumptions about original behaviour.

## Working order

1. Recover `Llz7` and native SensorManager behaviour.
2. Trace BackgroundService and remaining native source adapters.
3. Close writer/checkpoint/recovery uncertainty using [the 1.72 original-to-rebuild gap audit](RECORDING_PERSISTENCE_REBUILD_GAP_AUDIT_1.72.md): fix resource leaks and serialization first, then checkpoint/segments and recovery.
4. Static export matrix and Combined CSV algorithms are documented; finish export runtime fixtures and resolve ZIP relative-temp path behaviour.
5. Finish Records/filter/naming and UI interaction matrix.
6. Run original-app/device fixtures.
7. Consolidate the implementation-ready specification.
8. MCP investigation only after all recording, persistence, capture, filters, exports and UI parity work is complete.

## Analysis hygiene

- [ ] Update [ANALYSIS_STATUS.md](ANALYSIS_STATUS.md) when a major task changes state.
- [ ] Link each completed task to the report or fixture that proves completion.
- [ ] Do not mark static findings as runtime-tested.
- [ ] Do not mix analysis commits with Kotlin rebuild implementation commits.
- [ ] Preserve the local-only scope boundary.
