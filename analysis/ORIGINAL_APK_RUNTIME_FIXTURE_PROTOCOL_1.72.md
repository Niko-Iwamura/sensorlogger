# Sensor Logger Android 1.72 — original-APK runtime fixture protocol

**Status:** protocol prepared; **no original-device fixture has been executed by this report**.  
**Target:** original Sensor Logger Android 1.72 only.  
**Scope:** local recording, checkpoint/segment persistence, interrupted recovery and writer durability.  
**Out of scope:** MQTT, cloud synchronization, HTTP streaming, remote storage and cross-device sharing.

This document turns the remaining P0 runtime questions in ANALYSIS_TODO.md into repeatable device procedures. A fixture is complete only when the observed result and the actual recording artifacts are attached. A source-derived expectation is not an observation.

## 1. Test environment and artifact hygiene

Use a disposable emulator or a dedicated test device/profile with no valuable recordings. Do not fill the storage of a primary phone to provoke disk-full behavior. Keep the original 1.72 APK set intact. The checked-in evidence identifies the source archive commit as 57d0483fd6b1a47840ffaca1a4c3ed2b06649bce. The focused input digests in analysis/original-apk-1.72/SHA256SUMS.txt include:

- base APK: 19e2c78bd4cfef3128c5523745ff69a3f0079ac9bf9541547af08116bedd3f87
- Hermes bundle: 4f8ec3f5a2c588c55245f2b817512ff820449c96945d0dae1af715504709985f
- raw HBC disassembly: 29f4a9fbc408d09d0a51b1799579578669bafab155f7f43aa6e88329dc94c614

The full APK inventory lists base, ARM64, locale and density splits, but individual split hashes are not included in the checked-in SHA256SUMS.txt. Calculate and record the installed split hashes from the exact files used for the test; do not infer them from file sizes.

Before each test series, record:

- exact app version and SHA-256 of every installed APK split;
- device model, Android release/build fingerprint, security patch level and available storage;
- granted permissions, Location toggle/provider state, battery-optimization state and screen/background state;
- exact enabled sources and their sampling settings;
- Checkpoint mode/interval, Microphone and Camera settings, Smart Name/cache settings where relevant;
- whether the device was freshly installed or has existing app data.

Capture app logs from the host before launching the test:

~~~sh
adb logcat -c
adb logcat -v threadtime > sensorlogger-1.72-logcat.txt
~~~

Stop the log capture after the fixture. The second command is intentionally left running in its terminal until the test finishes. Capture Android sensor and service state at key boundaries:

~~~sh
adb shell dumpsys sensorservice > sensorservice-before.txt
adb shell dumpsys activity services > services-before.txt
# Start recording and repeat:
adb shell dumpsys sensorservice > sensorservice-recording.txt
adb shell dumpsys activity services > services-recording.txt
# Stop recording and repeat:
adb shell dumpsys sensorservice > sensorservice-after-stop.txt
adb shell dumpsys activity services > services-after-stop.txt
~~~

Some Android builds redact or reshape parts of these dumps. Preserve the raw output; do not infer missing registrations from a shortened display.

Export the complete original recording folder through the app's local export flow or another supported local file route. Do not assume an internal storage path is readable through adb shell. Preserve the original folder tree, filenames and all sidecars/media. On the host, calculate hashes and sizes:

~~~sh
find exported-recording -type f -print0 | sort -z | xargs -0 sha256sum > SHA256SUMS.txt
find exported-recording -type f -printf '%P\t%s bytes\n' | sort > FILES.txt
~~~

For each fixture, create a folder such as analysis/fixtures/RT-01-start-stop/<device>-<date>/ containing the environment record, procedure, raw logs, exported files (or a link to a stored artifact), FILES.txt, SHA256SUMS.txt, and the completed result table. Do not commit private location recordings or unrelated personal sensor data.

### Automated host-side capture helper

For repeatable \`adb\` collection, use [capture_original_apk_fixture.sh](scripts/capture_original_apk_fixture.sh). It does not tap controls, start/stop recording or modify app data; it only captures the device state when the operator reaches each prompt.

~~~sh
PACKAGE=<installed-package-id> ./analysis/scripts/capture_original_apk_fixture.sh ./fixture-RT01
~~~

For multiple connected devices, pass the desired serial as the second argument or set \`ADB_SERIAL\`. Set \`CAPTURE_SCREENSHOTS=1\` to opt into screenshots; screenshots are off by default. Checkpoint prompts can be skipped with \`s\` for a start/stop-only fixture. The helper captures the installed base/split APK files and SHA-256 values, device/build information, timestamped \`dumpsys\` snapshots, logcat from the current buffer position, and a local artifact hash manifest. It does not clear logcat.

Keep the resulting folder local until it has been reviewed for personal data. Add the exported recording directory separately; the helper cannot read private app recording data automatically. Never commit raw location/sensor logs or screenshots without checking them for sensitive content.

## 2. RT-01 — normal start, first event, stop and teardown

### RT-01A — first-event admission and start ordering

**Configuration:** Microphone and Camera disabled. Enable one continuously available fast source (for example Accelerometer at the fastest available setting) and one slower source if useful for comparison. Grant only the permissions required for the selected sources.

1. Clear the logcat buffer and begin log capture.
2. Capture dumpsys sensorservice and dumpsys activity services before recording.
3. Start one recording from LoggerScreen. Do not navigate to a preview screen.
4. Capture both dumps immediately after the UI enters recording state, again after the first CSV row is visible/exportable, and once after several seconds.
5. Stop normally and capture the dumps again.
6. Export the complete recording folder. Preserve every CSV header and the first 20 rows of each source.
7. Compare Android sensor registration timing, first visible UI recording state, first CSV row time, and stop/unregistration timing.

**Static expectation:** the direct LoggerScreen call path registers the Stream-provider status callback, constructs the gotData event handler, then invokes internalStartRecording; the HBC census does not show the normal route's explicit native acquisition-start call. Native module initialization alone does not start sensor acquisition. The exact runtime/provider handoff is intentionally unresolved.

**Required conclusion:** identify the first observable native sensor registration and the first persisted source row relative to the UI start action and writer creation. If dumpsys sensorservice does not expose a usable timestamp/registration entry, mark the ordering **inconclusive**, not resolved.

### RT-01B — duplicate start, immediate stop and final batch

Run each case from a fresh idle state, preserving a separate export:

1. One normal start, wait for a few rows, normal stop.
2. Start and immediately stop.
3. Rapid repeated start action while the first start is in progress.
4. Stop while a fast source is producing callbacks.
5. Start, background the app, turn the screen off briefly, foreground it, then stop.

For each run, compare catalogue state, source file existence, CSV header/row count, final timestamps, UI error/confirmation, foreground service state and whether any final rows arrive after the stop action.

### RT-01C — registration and cleanup failure cases

Test permission denial only with a disposable recording configuration. In particular, test Location permission denial and verify that the UI, catalogue and remaining writers agree about which sources actually started. A hardware registration returning false or throwing is not necessarily reproducible on a retail handset; if it cannot be induced without instrumentation, leave it untested.

The source contract predicts that a writer-close rejection can abort later stop/audio cleanup, and that some end-handler cleanup occurs only after stop succeeds. Do not inject a failure by corrupting valuable recordings. Use an emulator or instrumented test build for close-failure injection.

**Primary evidence:** RECORDING_START_ADMISSION_AND_INITIAL_WRITER_SETUP_1.72.md, STREAM_OPEN_READINESS_AND_FAILURE_1.72.md, RECORDING_START_STOP_ADMISSION_1.72.md, STOP_FAILURE_ORDERING_AND_AUDIO_CLEANUP_1.72.md, RECORDING_END_CATALOGUE_COMMIT_ORDER_1.72.md, END_CALLBACK_POST_STOP_CLEANUP_1.72.md.

## 3. RT-02 — checkpoint and segment rotation

### RT-02A — ordinary CSV-rotation branch

**Configuration:** Microphone disabled; Camera disabled. Use a short supported Relative checkpoint interval. Enable at least two ordinary CSV sources.

1. Start a recording and export/capture the initial directory state.
2. Before checkpoint 1, record the current directory identity, catalogue item count and latest CSV sizes/hashes.
3. Allow checkpoint 1 to complete. Capture the catalogue and export the recording tree.
4. Repeat for checkpoint 2.
5. Compare directory names, Metadata.csv values, per-source CSV headers/rows, segment titles, catalogue paths and hashes.

**Static expectation:** splitRecording awaits checkpointRecording({}); the resolved object is the catalogue record. On the ordinary CSV-rotation branch, getRecordingMeta() snapshots the current curFileDir before makeCurFileDir(new Date()) advances it. The next checkpoint therefore snapshots the next directory. Strict path-based catalogue deduplication should not collapse successive ordinary CSV segments on this branch.

This fixture validates physical file output and catalogue presentation; it is not needed to re-prove the source-level snapshot order.

### RT-02B — active-audio + enabled-Microphone branch

Use a disposable device. Enable Microphone and verify that the original app has an active Audio.Recording URI before the checkpoint. Do not assume that merely enabling the Microphone setting activates this branch.

1. Start a recording with Microphone enabled and confirm audio capture is actually active.
2. Capture the catalogue, audio-related files and current directory state.
3. Trigger checkpoint 1 and record the same state afterward.
4. Trigger checkpoint 2 and repeat.
5. Stop normally and export all segment/media folders.
6. Compare the Microphone.mp4 under each segment directory (hash, size and playable duration) after checkpoint 1, checkpoint 2 and final stop. Verify earlier files remain present, and record Microphone.csv, ordinary CSVs, Metadata.csv, catalogue row count and each item's path/title/tags.

**Static expectation:** active Audio.Recording URI + enabled Microphone first runs stopAudio({keepSessionActive:true}) and setupAudio(microphoneDescriptor). After setupAudio resolves normally, checkpoint continues through getRecordingMeta(), makeCurFileDir(new Date()), the shared per-source CSV Promise.all and the common metadata-rewrite leg. stopAudio moves the just-finished audio file under the old current segment directory before curFileDir advances; the next audio interval is later moved under the next segment directory. Each segment folder uses the basename Microphone.mp4, but the normal full paths differ. Native mv still deletes an existing destination before rename, so same-full-path replacement remains a failure/reuse edge rather than the expected successful behavior.

**Open observation:** verify that each finalized Microphone.mp4 exists, is playable, and matches the catalogue path for its completed segment. Also verify the shared CSV and Metadata rewrite output after active-audio checkpoints, and test stop/move/directory-advance failures separately.

### RT-02C — Time-of-Day and sidecars

On a disposable device, run Time-of-Day checkpoints across at least two scheduled boundaries. Record local timezone, date, DST status and actual elapsed time. Separately test optional SensorZoo.json and StudyMetadata.json sidecar creation when their corresponding settings/study data are present. Preserve exact filenames and bytes.

### RT-02D — partial checkpoint failure

A partial close/open failure can leave source writers in mixed states because per-source operations are joined through Promise.all without rollback. This is not safely inducible through ordinary settings. Use a controlled emulator/instrumented environment; record which old files remain, which replacement files appear, whether the segment catalogue changes, and whether acquisition continues. Do not mark the fixture complete from a successful ordinary checkpoint.

**Primary evidence:** CHECKPOINT_SEGMENT_ROTATION_DEEP_DIVE_1.72.md, MICROPHONE_CHECKPOINT_PERSISTENCE_1.72.md, CHECKPOINT_SEGMENT_SIDECAR_CALLGRAPH_1.72.md, SEGMENT_CATALOGUE_PATH_IDENTITY_1.72.md.

## 4. RT-03 — interrupted recovery and Metadata.csv

### RT-03A — orphan-directory discovery

Create test-only recording folders through a supported local file route, using separate cases:

- at least one ordinary CSV child, no Metadata.csv;
- zero-byte CSV child;
- Metadata.csv only, no ordinary CSV;
- media-only folder;
- malformed date-like folder name;
- unreadable sibling directory.

Refresh/relaunch the original app's Recordings catalogue and record which folders appear, their reconstructed titles/dates/tags, any warnings and whether the app attempts to resume or repair them.

**Static expectation:** original recovery indexes uncatalogued root folders with at least one immediate child filename ending in `.csv`; it reconstructs catalogue visibility but does not resume acquisition, reopen old writers or repair CSV rows. Metadata.csv itself ends in `.csv` and therefore satisfies the recovered suffix predicate unless an additional exclusion is proven. Recovery is not a file-integrity audit.

### RT-03B — Metadata.csv bytes and rewrite

1. Start an ordinary recording and export Metadata.csv immediately after start.
2. Trigger an ordinary CSV-rotation checkpoint and export Metadata.csv again.
3. Compare header, exact 12-column order, delimiters, units, blank values, timestamp/timezone fields and final-newline behavior.
4. Change device timezone between initial metadata write and checkpoint rewrite on a disposable device, then repeat.
5. If possible, induce a metadata write failure on an emulator and record any UI/logcat indication.

**Static expectation:** schema v3, replacement write (not append), initial write during recording initialization, checkpoint rewrite after the shared successful checkpoint continuation on both the no-active-audio and active-audio + enabled-Microphone routes, no direct rewrite in normal stop. The active-Microphone route first runs stopAudio → setupAudio and then resumes through getRecordingMeta → makeCurFileDir → CSV Promise.all → rewriteMetadata. The helper's write Promise is not awaited/returned by the JS helper.

**Primary evidence:** INTERRUPTED_RECOVERY_AND_METADATA_LIFECYCLE_1.72.md, METADATA_WRITER_CALLGRAPH_1.72.md.

## 5. RT-04 — writer durability and failure matrix

Use an emulator snapshot or disposable test device with enough free space to restore safely. Do not attempt to fill the storage of a primary device.

| Failure | Safe setup | Evidence to collect |
|---|---|---|
| Disk full | Emulator with constrained data volume or isolated test image | App/logcat error, pending rows, file sizes and exact tail bytes |
| Partial write | Instrumented filesystem/native bridge test; retail-device disk pressure alone is not deterministic | Failed write count, file prefix/tail, retry or loss behavior |
| OutputStream.close failure | Instrumented bridge/test build | Which stop/checkpoint stages ran, open handles, catalogue state and cleanup |
| Process death during row write | Reproducible emulator kill at a logged write boundary | Exported CSV tail, row completeness, recovered catalogue entry |
| Process death during checkpoint | Kill between close/reopen and metadata/segment transitions | Old/new directories, per-source writer state, Metadata.csv, catalogue |
| Process death during stop | Kill after end callback starts but before finalizers complete | Catalogue presence, file closure, audio/media finalization and residual service state |
| Sudden power loss | Only a controlled power-cut test environment | State explicitly whether the filesystem/controller had power-loss protection; otherwise mark untested |

Use adb shell am force-stop <package> only for a process-death test. It is not a sudden power-loss test and must not be reported as one. A reboot or normal shutdown also does not simulate abrupt power removal.

**Static expectation:** pending JS text is volatile; a failed native write occurs after the pending batch is drained; exact partial bytes depend on native/filesystem behavior. The traced recording stream path has no explicit FileDescriptor.sync() / FileChannel.force() call. Do not infer the final truncated row from static source.

**Primary evidence:** RECORDING_FILE_WRITER_PERSISTENCE_1.71_1.72.md, STREAM_OPEN_READINESS_AND_FAILURE_1.72.md, RECORDING_PERSISTENCE_REBUILD_GAP_AUDIT_1.72.md.

## 6. Fixture result record

Copy this block for each independently executed case:

~~~text
Fixture ID:
Status: NOT RUN | PASS | FAIL | INCONCLUSIVE
App version / APK SHA-256:
Device / Android build:
Permissions and system state:
Exact source/settings configuration:
Procedure and timing:
Static expectation:
Observed native registration / service state:
Observed UI and catalogue state:
Observed directory and file inventory:
SHA-256 manifest:
Relevant logcat / dumpsys excerpts:
Difference from static expectation:
Conclusion:
Follow-up:
~~~

A fixture may be marked PASS only when the observed artifacts support the expected result. If the required instrumentation is unavailable, record INCONCLUSIVE and name the missing observation. Static source analysis alone never changes a runtime fixture from NOT RUN.
