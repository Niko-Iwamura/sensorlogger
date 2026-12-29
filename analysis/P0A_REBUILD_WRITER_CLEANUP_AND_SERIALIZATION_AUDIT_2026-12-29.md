# P0-A — rebuild writer cleanup and recording-stop serialization audit

**Date:** 2026-12-30  
**Original contract:** Sensor Logger Android 1.72, documented on `inspect-original-apks`  
**Implementation inspected:** current `rebuild-v3.1-parity` head `6d2154ee39f67e37ae20701d7e043df747308a6b`. Compared with the previously inspected `d28b7652ba46206b1055bdd71fa0a075ecd77a9b`, the three intervening commits change only `README.md` and add `docs/FEATURE_SKELETON.md`; no Kotlin implementation source changed.  
**Scope:** writer ownership, source rejection, poller lifetime, stop/finalization ordering  
**Result:** static audit only; no Kotlin implementation changes and no device/runtime validation.

## Executive result

The earlier source-to-rebuild gap audit correctly identified unclosed writers and a non-serialized stop path. This focused pass pins those issues to the current Kotlin source and establishes an additional timing fact:

- Three source-rejection paths remove a `RecordingWriter` from the active map without calling `close()`: failed SensorManager registration, Location permission failure, and root-access denial.
- Location setup registers GPS and Network sequentially, but its shared `SecurityException` catch does not undo an earlier successful provider registration. The discarded writer leaves the earlier listener alive (callbacks return early without a writer) until ordinary stop cleanup.
- The stop path waits at most 1,500 ms for the poller, then proceeds without checking whether the thread has terminated.
- The root permission check and each root-channel command are configured with a 4,000 ms timeout. `RootChannels.defs()` exposes four root channels sampled sequentially, so the first successful root poll has up to 20 seconds of configured timeout windows (4 seconds for the root check plus four 4-second sample commands) against the 1.5-second join. This is a sum of configured timeout windows, not a guaranteed wall-clock maximum.
- The stop sequence writes `Manifest.csv`, closes writers, and only then scans retained `ioFailure` values. A still-running root poll can therefore write after the manifest snapshot or report a close/write failure after the service's failure scan.
- The writer's per-instance synchronized methods serialize operations on one file, but they do not establish a recording-wide barrier across producers, all writers, manifest generation and final close.

This is a P0-A correctness issue, not a feature-parity detail. The analysis does not prove that every stop produces corrupt data; it proves that the current ordering allows a writer to be abandoned or a producer to remain active during finalization.

## 1. Exact source evidence

The following source links are pinned to the inspected `rebuild-v3.1-parity` branch. The file SHAs are included to keep the audit reproducible.

| Source | Blob SHA | Relevant lines |
|---|---|---|
| `RecordingService.kt` | `a49f7ec1f279efb883b00ea5c01a2e61c4d5a941` | 224–305, 445–541, 479–540 |
| `RecordingWriter.kt` | `9121dcbecd25c55e1152e27ed99c6346369157eb` | 52–88, 98–125 |
| `Su.kt` | `b7baacdd0553f26a9b73d66697d603202fe3a44e` | 29–67, 94–109 |
| `RootChannels.kt` | `1a81ebd8a4d0de7ab323b6cfbdf31e8e9e7cf55b` | 86–103 |

### 1.1 Writers are opened before source registration

The service creates each selected source writer and inserts it into `writers` before attempting native sensor registration:

- `RecordingService.kt#L222-L251`: creates per-source writers and the Annotation writer.
- `RecordingService.kt#L253-L274`: groups physical sensors and calls `registerListener`.

If writer creation succeeds but later registration fails, that already-open file must be closed even when its source is removed from the recording.

### 1.2 Failed sensor registration removes the writer without closing it

At `RecordingService.kt#L253-L274`, a failed or unavailable SensorManager registration executes:

```kotlin
if (!registered) {
    targets.forEach { target ->
        writers.remove(target.key)
        defs.remove(target.key)
        sampleRatesUs.remove(target.key)
        samplePeriodsNs.remove(target.key)
    }
}
```

The `RecordingWriter` returned by `writers.remove` is discarded. There is no `close()` call and no retained reference for stop-time cleanup.

The source file remains in the recording directory, normally with its already-written CSV header, but it is no longer represented in the active writer map or the later manifest iteration.

### 1.3 Location permission failure removes the writer without closing it

At `RecordingService.kt#L276-L290`, a `SecurityException` during provider registration executes:

```kotlin
} catch (_: SecurityException) {
    // permission revoked mid-flight; drop the location writer
    writers.remove(locDef.key)
}
```

Again, the returned writer is discarded without being closed. The outer stop path later calls `removeUpdates(this)`, but that does not close the removed file writer.

The two provider registrations are sequential inside the same `try`: GPS is requested first, then Network (`RecordingService.kt#L280-L285`). If GPS registration succeeds and the Network request subsequently throws `SecurityException`, the shared catch only removes the writer. It does not call `locationManager.removeUpdates(this)` or otherwise roll back the already registered GPS listener. `onLocationChanged` subsequently returns early when it cannot find the removed writer (`RecordingService.kt#L661-L663` in the inspected source layout). The listener can therefore remain subscribed, producing callbacks that are discarded, until the eventual stop-time `removeUpdates(this)`.

**Correction/test requirement:** on any partial Location setup failure, roll back already registered providers, close/retain the rejected writer and surface the source failure. Add a fixture where GPS registration succeeds and Network registration throws; assert the GPS registration is removed, its writer is closed and other sources remain active. This is a source-level missing rollback path, not proof that a particular Android device will reproduce that exception sequence.

### 1.4 Root denial also removes writers without closing them

The poller performs the one-time root check in `RecordingService.kt#L445-L460`. On denial, it removes each root writer and its row counter:

```kotlin
for (key in rootDefKeys) {
    writers.remove(key)
    RecordingState.rows.remove(key)
}
rootDefKeys = emptyList()
```

This runs from the background poller. The root CSV files may remain on disk, but the removed writers are no longer flushed/closed by the stop path and are omitted from `writeManifest`, which iterates `writers.values` at `RecordingService.kt#L615-L621`.

### 1.5 Stop has a bounded join that is shorter than root-operation timeouts

The poller is created on a dedicated `HandlerThread` and runs `pollPolledSensors()` / `pollRootChannels()` before scheduling itself again:

- `RecordingService.kt#L120-L127`: poller body.
- `RecordingService.kt#L296-L299`: HandlerThread creation and initial post.

Stop currently does the following at `RecordingService.kt#L479-L541`:

```kotlin
pollHandler?.removeCallbacksAndMessages(null)
pt.quitSafely()
try {
    pt.join(1500)
} catch (_: InterruptedException) {
}
pollThread = null
pollHandler = null
// stop then continues to unregister, flush, write metadata/manifest and close
```

The return from `join(1500)` is not followed by an `isAlive` check or another completion barrier. The method proceeds to flush and create metadata/manifest at lines 492–508.

The duration mismatch is concrete:

- `Su.checkRoot(4000)` is called by `RecordingService.kt#L447-L450`.
- `Su.exec` starts a timeout-killer thread and waits for process output/termination in `Su.kt#L29-L67`.
- `RootChannels.run` calls `Su.run(cmd, true, 4000)` at `RootChannels.kt#L86-L88`; the channel samplers call that helper for their shell commands.
- `RootChannels.defs()` currently declares four root channels, and `pollRootChannels()` samples them sequentially. A first successful poll can therefore consume up to five configured four-second windows: one root check and four channel commands (20 seconds in total). This is a sum of configured timeout windows rather than a guaranteed wall-clock maximum, because process destruction and output draining affect observed completion.

A poller already inside one of these operations can therefore still be running after the 1.5-second join returns. `quitSafely()` prevents future queued work from being processed after shutdown; it is not a cancellation barrier for a currently executing shell read.

### Consequence for finalization

The current stop path can reach the following sequence while a root poll operation has not yet returned:

1. The 1.5-second join times out without proving thread termination.
2. Flush the current map of writers.
3. Write Metadata.csv and snapshot Manifest.csv.
4. Close the current map of writers.
5. Inspect the current map for retained writer failures.
6. Clear the active map and reset recording state.

The running poller may still be inside the first root check or the sequential root-channel commands (up to 20 seconds of configured timeout windows for a full first pass). When those calls return, it continues through the old `rootDefKeys` iteration and then performs a fresh `writers[key]` lookup. Depending on the interleaving:

- A row written after Manifest.csv was generated can be flushed by the later writer close, so the final CSV contains it while the manifest's earlier row/byte count does not.
- A write attempted after close but before `writers.clear()` can store `IOException` in the writer after the service's failure scan, so the incomplete marker decision can miss it.
- A poll result arriving after `writers.clear()` finds no writer, but the service still calls `row(key)` after the null-safe write, incrementing the in-memory service counter after finalization.

`RecordingWriter.writeRow/flush/close` are individually synchronized (`RecordingWriter.kt#L52-L88`), which serializes operations on one writer. It does not make the entire poll→manifest→close→failure-scan sequence atomic or prove producer quiescence. These are possible source-derived interleavings, not claims that every stop produces corrupt data.

## 2. Writer API behavior relevant to the fix

`RecordingWriter.kt#L52-L88` has useful safety behavior:

- `writeRow`, `flush` and `close` are synchronized per writer.
- The first `IOException` is retained in `ioFailure`.
- Write/flush/close methods catch errors rather than throwing them to the caller.
- `close()` calls `flush()` and then closes the underlying `BufferedWriter`.

This means the service must not discard a writer before close has been attempted and its retained failure has been collected. It also means `close()` should become explicitly idempotent before multiple cleanup paths can safely call it.

### 2.1 Exact non-idempotent close behavior

The current `RecordingWriter.kt` implementation is unchanged at the current rebuild branch head (blob `9121dcbecd25c55e1152e27ed99c6346369157eb`):

- `close()` is `@Synchronized`, but has no closed-state flag or early-return guard (`RecordingWriter.kt#L77-L85`).
- Every invocation calls the wrapper's `flush()` first (`L79`), then calls the underlying `BufferedWriter.close()` (`L81`).
- After a first successful close, a second wrapper call again invokes `flush()`. A flush on the already-closed `BufferedWriter` throws `IOException("Stream closed")`; the wrapper catches it in `flush()` and stores it in `ioFailure` (`L68-L75`). The second underlying `close()` is then attempted as well.
- Therefore, a second close after a successful first close can turn an otherwise successful writer into a writer with a recorded I/O failure. `@Synchronized` prevents overlapping wrapper method bodies; it does not make sequential repeated close calls idempotent.

A standalone JDK 21 probe of `BufferedWriter.close(); BufferedWriter.flush()` reproduced `java.io.IOException: Stream closed`. This is a Java-library micro-probe, not an Android instrumentation test and not proof that the current Service necessarily invokes the same writer's close twice.

**Required correction:** add an explicit closed state checked under the same monitor before flushing; set it after the first close attempt, while retaining the first genuine write/flush/close failure. Repeated close must return without manufacturing a new failure. Define a deterministic post-close write result rather than relying on an exception from the underlying writer.

Add a dedicated writer fixture: close once successfully and assert `ioFailure == null`; close again and assert it remains null and the file is unchanged. Also test close after an earlier write/flush failure, post-close writes and a concurrent write-versus-close boundary.

This sharpens, rather than replaces, the existing P0-A idempotence requirement. See [the reproducible close/idempotence audit](REBUILD_WRITER_CLOSE_IDEMPOTENCE_AUDIT_2026-12-30.md).

## 3. P0-A correction contract

This is a design/acceptance contract for the rebuild branch; it is not an implementation patch.

### A. Single ownership for every opened writer

- As soon as `RecordingWriter.create` returns, a single service-owned registry must own that writer until a close attempt has completed.
- Rejecting a source must remove it from the *active source map* but not discard ownership. Close it immediately through a common rejection helper, or move it to a retained closing/closed-writer registry.
- Apply the same rule to SensorManager registration failure, Location permission failure and root denial.
- Preserve close failures in recording-level diagnostics even after the source has been removed from the active sampling map.
- Make writer close explicitly idempotent and expose its terminal result; do not make a second close look like a new storage failure.

### B. Establish a real producer-quiescence barrier

- Enter a serialized `STOPPING` state before accepting more events or starting new poll work.
- Unregister SensorManager listeners and remove Location updates.
- Cancel scheduled flusher/poller work and wait for any currently executing poll operation to finish. Do not equate `join(1500)` returning with thread termination.
- Prefer a single recording coordinator/actor (or one serialized executor) as the sole owner of writer-map mutation, row admission, checkpoint and stop. Route SensorManager, Location and poll results through it as immutable timestamped events.
- If a bounded shutdown deadline is required, a timeout must result in an explicit incomplete/failure state; it must not silently proceed as though all producers were quiescent.
- Stop must be idempotent: a second stop request should join or observe the existing stop transition, not run another independent finalizer.

### C. Finalize only after the barrier

Required order:

1. Atomically transition `RUNNING → STOPPING`; reject new source events.
2. Disable native/platform producers and cancel future poll/flusher callbacks.
3. Await all in-flight producers and queued recording events.
4. Flush and close every owned writer, including writers removed from the active-source map.
5. Collect all writer/setup/close failures.
6. Generate Metadata.csv/Manifest.csv from the completed writer/file state. A manifest must not claim a stable row/byte count before writers are quiescent and closed.
7. Mark the recording complete only when finalization succeeded; otherwise preserve a clear incomplete marker and all failure details.
8. Transition to `IDLE` and release service resources.

This ordering intentionally improves on original-app failure behavior; the rebuild should not reproduce an original cleanup omission.

## 4. Deterministic P0-A fixtures

| Fixture | Setup / injection | Required assertion |
|---|---|---|
| Sensor registration rejection | Fake SensorManager returns false for one selected physical source | Rejected writer is closed; other sources continue; rejected file is either deliberately retained and represented or safely removed; no open descriptor remains |
| Registration exception | Fake SensorManager throws `SecurityException` | Same cleanup as a false return; the permission/capability failure is surfaced without leaking the writer |
| Location permission failure | Revoke/deny Location permission between writer creation and provider registration | Location writer is closed; partial provider registration is removed; other sources remain valid |
| Partial Location registration | GPS registration succeeds; Network registration then throws `SecurityException` | GPS update registration is rolled back; the Location writer is closed/retained for diagnostics; other sources remain valid |
| Root denied | Make `Su.checkRoot` return denied after root CSV writers are opened | All rejected root writers are closed; files/manifest and row counts tell the same story |
| Slow root check | Hold `Su.checkRoot` longer than 1.5 seconds, up to its configured timeout | Stop does not proceed to manifest/close while the poller is still active; shutdown either waits for completion or explicitly marks incomplete |
| Slow root sample | Hold `RootChannels.sample` beyond the 1.5 s join, then release it once stop has reached manifest/close | Stop must wait/drain before manifest; final manifest matches closed CSV rows/bytes; any late write/close error is included in the terminal incomplete result |
| Stop vs poll/write | Pause poller between command completion and writer lookup, then stop | A deterministic barrier prevents any post-finalization write |
| Repeated stop | Issue user stop, storage-failure stop and service-destroy stop close together | Exactly one finalization; all callers observe the same terminal result |
| Close failure on rejected writer | Inject close failure during a source rejection | Failure remains visible after removal from active map and recording is not falsely marked complete |
| Repeated writer close | Close one writer successfully, then invoke its wrapper `close()` again | The second call is a no-op; `ioFailure` remains null; file length/content do not change |

No test above was run during this static pass.

## 5. Existing test-harness coverage inspected

The `rebuild-v3.1-parity` tree currently contains only one JVM test source:

- `app/src/test/java/com/zcode/sensorlogger/core/LocationCloakingTest.kt` — five coordinate-cloaking tests.
- No `app/src/androidTest` tree or recording-specific test class is present.
- `app/build.gradle.kts` declares JUnit 4.13.2, but no Robolectric or mocking framework dependency is declared.
- `.github/workflows/android-build.yml` runs `./gradlew --no-daemon clean testDebugUnitTest assembleDebug`. The latest run on the inspected branch, [Android debug build #159](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/51327311140), succeeded on December 23, 2026.

Thus CI proves that the then-current debug APK assembled and the existing JVM unit-test task passed. It does **not** validate writer lifecycle, Android registration failure, poller/stop races or persistence behavior; there are no tests for those paths in the inspected tree.

**Minimal testability seam:** extract the lifecycle/ownership coordinator behind injectable source-registration, location-registration, poll-executor and writer-factory interfaces. Keep the core stop state machine and writer ownership JVM-testable; add Android instrumentation tests only for actual SensorManager/LocationManager integration. Avoid making the entire Android Service depend on Robolectric solely to test orchestration.

## 6. Priority decision

**P0-A remains OPEN.** This pass refines the source-to-rebuild audit with exact code-level evidence and a testable correction contract. It does not close the issue, because the Kotlin branch has not been changed and no instrumentation/build/test execution was performed.

Next work, in order:

1. Implement or formally assign the P0-A writer ownership and stop-barrier correction on `rebuild-v3.1-parity`.
2. Run the P0-A deterministic host/instrumentation tests.
3. Only then proceed to P0-B checkpoint and segment persistence.
4. Keep original APK runtime fixtures separate: the actual original `subscribe()` → `internalStartRecording()` ordering still requires a device/emulator trace and cannot be resolved by additional static searches alone.

## 7. Source links

- [RecordingService.kt — writer creation, rejected sensor and Location paths](https://github.com/Niko-Iwamura/sensorlogger/blob/6d2154ee39f67e37ae20701d7e043df747308a6b/app/src/main/java/com/zcode/sensorlogger/core/RecordingService.kt#L222-L305)
- [RecordingService.kt — root-denial writer removal](https://github.com/Niko-Iwamura/sensorlogger/blob/6d2154ee39f67e37ae20701d7e043df747308a6b/app/src/main/java/com/zcode/sensorlogger/core/RecordingService.kt#L445-L460)
- [RecordingService.kt — stop/join/finalization sequence](https://github.com/Niko-Iwamura/sensorlogger/blob/6d2154ee39f67e37ae20701d7e043df747308a6b/app/src/main/java/com/zcode/sensorlogger/core/RecordingService.kt#L479-L541)
- [RecordingService.kt — Manifest.csv writer enumeration](https://github.com/Niko-Iwamura/sensorlogger/blob/6d2154ee39f67e37ae20701d7e043df747308a6b/app/src/main/java/com/zcode/sensorlogger/core/RecordingService.kt#L615-L621)
- [RecordingWriter.kt — synchronized row/flush/close and retained I/O errors](https://github.com/Niko-Iwamura/sensorlogger/blob/6d2154ee39f67e37ae20701d7e043df747308a6b/app/src/main/java/com/zcode/sensorlogger/core/RecordingWriter.kt#L52-L88)
- [RecordingWriter.kt — non-idempotent close sequence](https://github.com/Niko-Iwamura/sensorlogger/blob/6d2154ee39f67e37ae20701d7e043df747308a6b/app/src/main/java/com/zcode/sensorlogger/core/RecordingWriter.kt#L68-L85)
- [Su.kt — process timeout implementation](https://github.com/Niko-Iwamura/sensorlogger/blob/6d2154ee39f67e37ae20701d7e043df747308a6b/app/src/main/java/com/zcode/sensorlogger/core/Su.kt#L29-L67)
- [RootChannels.kt — root command timeout](https://github.com/Niko-Iwamura/sensorlogger/blob/6d2154ee39f67e37ae20701d7e043df747308a6b/app/src/main/java/com/zcode/sensorlogger/core/RootChannels.kt#L86-L103)
- [Original-to-rebuild recording/persistence gap audit](RECORDING_PERSISTENCE_REBUILD_GAP_AUDIT_1.72.md)
