# Rebuild writer close/idempotence audit

**Date:** 2026-12-30  
**Original contract:** Sensor Logger Android 1.72  
**Rebuild branch:** `rebuild-v3.1-parity`  
**Rebuild HEAD:** `2a6eb0497a211b5eff28cc7f77b18bc05a6d2655` (2026-12-31T00:50:41+07:00)  
**Previous P0-A baseline:** `d28b7652ba46206b1055bdd71fa0a075ecd77a9b`  
**Audit type:** source-shape assertions plus a JDK BufferedWriter micro-probe; no Kotlin patch, Gradle test, Android instrumentation or original-app runtime fixture.

## Rebuild branch freshness

The branch has 6 commit(s) after the earlier P0-A baseline. Changed paths:

- `README.md`
- `docs/FEATURE_SKELETON.md`
- `docs/IMPLEMENTATION_TODO.md`

No app Kotlin implementation files changed since the P0-A audit baseline.

`RecordingWriter.kt` blob: `9121dcbecd25c55e1152e27ed99c6346369157eb`  
`RecordingService.kt` blob: `a49f7ec1f279efb883b00ea5c01a2e61c4d5a941`

The current feature skeleton explicitly requires one session owner, idempotent close (line 150) and stop-time admission shutdown. These design requirements are consistent with the P0-A contract.

## Finding — wrapper close is not idempotent

Source anchors in the current branch:

- RecordingWriter.close() is synchronized, calls flush() at line 79, then writer.close() at line 81.
- RecordingWriter.flush() calls the underlying writer.flush() at line 71; its IOException handler stores the error via rememberFailure at line 73.
- Closed-state guard present: **False**. No closed-state property/guard was found in the writer source. Each wrapper close therefore re-enters flush before underlying close.
- The writer's @Synchronized modifier serializes calls; it does not short-circuit a later sequential call.

The micro-probe executed on the Actions JDK (openjdk version "21.0.13.1" 2026-11-17 LTS) produced:

    java.io.IOException: Stream closed

The mechanism is therefore:

1. First RecordingWriter.close() flushes and closes the underlying BufferedWriter.
2. A second wrapper close() again calls the wrapper flush().
3. The underlying closed writer throws IOException("Stream closed").
4. The wrapper catches and retains that exception as ioFailure.
5. The wrapper then attempts the underlying close() again.

**Impact boundary:** this proves the wrapper's repeated-close behavior. It does not prove that the current Service necessarily closes a particular writer twice during ordinary use. It becomes a false failure when a future or alternate cleanup path calls close() more than once; it is especially relevant to the feature skeleton's explicit idempotent-cleanup requirement.

## Current stop-path ordering

RecordingService.stopRecording() begins at line 479. The current method calls the poller join at line 486, then flushes writers at line 498, writes Metadata/Manifest at lines 501/502, and closes writers at line 507. Stop call sites found in the Service:

- `110: stopRecording()`
- `138: stopRecording()`
- `154: stopRecording()`
- `160: try { stopRecording() } catch (_: Exception) {}`
- `626: stopRecording()`
- `631: if (dir != null || RecordingState.running) stopRecording()`

The prior P0-A findings remain current: the bounded join is not followed by a confirmed thread-termination barrier, and source-rejection paths remove writers from the active map without preserving/closing ownership.

## Additional finding — in-flight root poll can cross the manifest and failure-scan boundary

The current root poll path is statically linked as follows:

- `pollRootChannels()` starts at line 445; its per-key sample call is line 464, the writer lookup/write is line 469, and the service-level `row(key)` count update is line 470.
- `RootChannels.run` delegates each channel command to `Su.run(cmd, true, 4000)` at `RootChannels.kt#L64`. The timeout implementation starts a killer thread that sleeps for the configured timeout (line 43) and destroys the process at line 44; the caller still reads/waits for process termination before returning.
- Stop calls `pt.join(1500)` at line 486. Between that timed join and the first writer flush at line 498, there is no second join or `isAlive` barrier (**barrier present: False**).
- The stop finalization sequence is: flush 498, write manifest 502, close writers 507, scan `ioFailure` 509, then clear `writers` 521.

A single root command has a configured four-second timeout, already longer than the 1.5-second join. The current source defines 4 root channels; on the first successful root poll, the configured timeout windows can total 20 seconds (the 4-second root check plus one 4-second command window for each channel), because the commands are sampled sequentially. This is a sum of configured timeout windows, not a guaranteed wall-clock maximum; process destruction and output draining affect actual completion time. `quitSafely()` prevents future queued callbacks from starting after the Looper shuts down, but does not interrupt the currently executing poll callback. If it is still inside `RootChannels.sample` after the join returns, the service can run the manifest/close/failure-scan sequence concurrently with that in-flight producer.

That permits several timing-dependent outcomes:

1. If the poll result writes after the manifest snapshot but before close, the subsequent close may flush the late row into the CSV while the manifest still has the earlier row/byte count.
2. If the poll result reaches a writer after that writer has been closed but before the active map is cleared, `RecordingWriter.writeRow` can retain an `IOException`; because the service-level failure scan may already have run, that late failure can miss the incomplete-recording decision.
3. If the result returns only after `writers.clear()`, the writer lookup is null, but the caller still executes `row(key)`; this can update the in-memory service counter after finalization.

These are possible interleavings implied by the source order, not claims that every stop produces one. Per-writer synchronization serializes individual `writeRow/flush/close` calls, but it does not make the entire poll→manifest→close→failure-scan operation atomic or establish producer quiescence.

**Required correction/test:** do not publish a final manifest, close writers or scan the terminal failure set until the poller is actually terminated or its in-flight work is explicitly joined/drained. On shutdown deadline expiry, mark the recording incomplete and retain a diagnostic; do not silently continue as completed. Extend HD-05 with a blocked root sample released after the 1.5-second join and assert no late row/error escapes finalization. Add a manifest fixture that proves the manifest counts equal the final closed CSV bytes/rows.

## Additional finding — Location provider registration has no partial rollback

The current Service registers GPS first (line 280) and Network second (line 283) in the same `try` block. A `SecurityException` from the second request enters the shared catch at line 286; the catch removes the Location writer at line 288, but a source-block check finds `removeUpdates(this)` in that catch: **False**. The eventual stop-time cleanup does call `removeUpdates(this)` at line 493.

Consequently, if GPS registration succeeds and the later Network request throws, the earlier GPS listener is not rolled back at the failure point. The writer is removed, and the Location callback's writer lookup at line 663 returns early when it cannot find that key. The already-registered listener may therefore continue delivering callbacks until the recording is stopped, while no Location CSV receives them.

**Impact boundary:** this is a source-level partial-initialization path, not proof that a particular Android device/provider will produce the exception sequence. The defect is the absence of rollback in the catch after sequential registrations.

Required correction: track/undo registrations on partial failure (or call `removeUpdates(this)` in the failure branch), close/retain the rejected Location writer rather than discard it, and record the Location source failure. Add a deterministic fixture where GPS registration succeeds and the Network registration throws; assert the GPS listener is removed, the writer is closed and other sources remain active.

## Required correction and regression tests

1. Add a closed state guarded by the same synchronization boundary as write/flush/close.
2. On the first close, attempt flush and underlying close, retain the first genuine failure, and mark the wrapper terminal even when close fails.
3. Repeated close must return the same terminal result without touching the already-closed BufferedWriter or manufacturing Stream closed.
4. Post-close writes must be rejected deterministically and must not increment rows.
5. Add host JVM tests for first close, repeated close, post-close write, close after a genuine failure, and write-versus-close ordering.

## Result

**P0-A remains OPEN.** This report tightens the close/idempotence contract and makes the JDK exception mechanism reproducible. It does not change Kotlin code or validate Android framework/device behavior.

The larger P0-A requirements remain: writer ownership across source rejection, producer quiescence, a real stop barrier, all-resource finalization and a single terminal session result.
