#!/usr/bin/env python3
"""Static audit of the rebuild RecordingWriter close contract."""
from __future__ import annotations

import argparse
import pathlib
import re
import subprocess
import tempfile
import textwrap


def run(*args: str) -> str:
    completed = subprocess.run(
        args, check=True, text=True, stdout=subprocess.PIPE,
        stderr=subprocess.PIPE,
    )
    return completed.stdout.strip()


def show(ref: str, path: str) -> str:
    return run("git", "show", f"{ref}:{path}")


def blob_sha(ref: str, path: str) -> str:
    return run("git", "rev-parse", f"{ref}:{path}")


def find_line(lines: list[str], predicate) -> int:
    for number, line in enumerate(lines, 1):
        if predicate(line):
            return number
    raise AssertionError("Required source anchor was not found")


def probe_buffered_writer() -> tuple[str, str]:
    """Exercise the JDK BufferedWriter contract used by RecordingWriter."""
    java = textwrap.dedent(
        """
        import java.io.BufferedWriter;
        import java.io.IOException;
        import java.io.StringWriter;

        public final class BufferedWriterCloseProbe {
            public static void main(String[] args) throws Exception {
                BufferedWriter writer = new BufferedWriter(new StringWriter());
                writer.close();
                try {
                    writer.flush();
                    throw new AssertionError("flush after close unexpectedly succeeded");
                } catch (IOException expected) {
                    System.out.println(expected.getClass().getName() + ": " + expected.getMessage());
                }
            }
        }
        """
    )
    with tempfile.TemporaryDirectory(prefix="sensorlogger-close-probe-") as tmp:
        root = pathlib.Path(tmp)
        source = root / "BufferedWriterCloseProbe.java"
        source.write_text(java, encoding="utf-8")
        run("javac", str(source))
        output = run("java", "-cp", tmp, "BufferedWriterCloseProbe")
    if output != "java.io.IOException: Stream closed":
        raise AssertionError(f"Unexpected BufferedWriter probe result: {output}")
    version_result = subprocess.run(["java", "-version"], check=True, text=True, stdout=subprocess.PIPE, stderr=subprocess.PIPE)
    version = (version_result.stderr or version_result.stdout).strip().splitlines()[0]
    return output, version


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--source-ref", required=True)
    parser.add_argument("--baseline", required=True)
    parser.add_argument("--output", required=True)
    args = parser.parse_args()

    writer_path = "app/src/main/java/com/zcode/sensorlogger/core/RecordingWriter.kt"
    service_path = "app/src/main/java/com/zcode/sensorlogger/core/RecordingService.kt"
    blueprint_path = "docs/FEATURE_SKELETON.md"

    writer = show(args.source_ref, writer_path)
    service = show(args.source_ref, service_path)
    root_channels_path = "app/src/main/java/com/zcode/sensorlogger/core/RootChannels.kt"
    su_path = "app/src/main/java/com/zcode/sensorlogger/core/Su.kt"
    root_channels = show(args.source_ref, root_channels_path)
    su = show(args.source_ref, su_path)
    blueprint = show(args.source_ref, blueprint_path)
    writer_lines = writer.splitlines()
    service_lines = service.splitlines()
    root_channel_lines = root_channels.splitlines()
    su_lines = su.splitlines()

    writer_blob = blob_sha(args.source_ref, writer_path)
    service_blob = blob_sha(args.source_ref, service_path)
    head = run("git", "rev-parse", args.source_ref)
    head_date = run("git", "show", "-s", "--format=%cI", args.source_ref)
    commits = run("git", "rev-list", "--count", f"{args.baseline}..{args.source_ref}")
    changed = run("git", "diff", "--name-only", f"{args.baseline}..{args.source_ref}")
    changed_paths = [item for item in changed.splitlines() if item]
    implementation_changes = [
        item for item in changed_paths
        if item.startswith("app/src/main/") or item.endswith(".kt")
    ]

    close_start = find_line(writer_lines, lambda s: s.strip() == "override fun close() {")
    close_flush = next(
        n for n in range(close_start, len(writer_lines) + 1)
        if writer_lines[n - 1].strip() == "flush()"
    )
    writer_close = next(
        n for n in range(close_start, len(writer_lines) + 1)
        if writer_lines[n - 1].strip() == "writer.close()"
    )
    flush_start = find_line(writer_lines, lambda s: s.strip() == "fun flush() {")
    flush_writer = next(
        n for n in range(flush_start, len(writer_lines) + 1)
        if writer_lines[n - 1].strip() == "writer.flush()"
    )
    flush_catch = next(
        n for n in range(flush_writer, len(writer_lines) + 1)
        if "rememberFailure(error)" in writer_lines[n - 1]
    )
    has_closed_guard = bool(re.search(
        r"\b(?:var|val)\s+(?:is)?closed\b|\b(?:closed|isClosed)\s*=\s*(?:true|false)\b",
        writer,
        flags=re.IGNORECASE,
    ))
    blueprint_lines = blueprint.splitlines()
    blueprint_close_rule = find_line(
        blueprint_lines, lambda s: "Every close path is idempotent" in s
    )
    find_line(blueprint_lines, lambda s: "Only one active session can own the recording directory." in s)
    find_line(blueprint_lines, lambda s: "Stop first prevents new sample admission" in s)

    stop_decl = find_line(service_lines, lambda s: s.strip() == "private fun stopRecording() {")
    join_line = find_line(service_lines, lambda s: "pt.join(1500)" in s)
    stop_calls = [
        f"{n}: {line.strip()}"
        for n, line in enumerate(service_lines, 1)
        if "stopRecording()" in line and "private fun stopRecording()" not in line
    ]
    flush_all = next(
        n for n in range(stop_decl, len(service_lines) + 1)
        if "writers.values.forEach { it.flush() }" in service_lines[n - 1]
    )
    metadata_line = next(n for n in range(stop_decl, len(service_lines) + 1) if "writeMetadata(d)" in service_lines[n - 1])
    manifest_line = next(n for n in range(stop_decl, len(service_lines) + 1) if "writeManifest(d)" in service_lines[n - 1])
    close_all = next(
        n for n in range(stop_decl, len(service_lines) + 1)
        if "writers.values.forEach { it.close() }" in service_lines[n - 1]
    )
    writer_failure_scan = next(
        n for n in range(close_all, len(service_lines) + 1)
        if "writers.values.firstNotNullOfOrNull { it.ioFailure }" in service_lines[n - 1]
    )
    writers_clear = next(
        n for n in range(writer_failure_scan, len(service_lines) + 1)
        if service_lines[n - 1].strip() == "writers.clear()"
    )
    stop_barrier_present = any(
        "isAlive" in service_lines[n - 1] or "join(" in service_lines[n - 1]
        for n in range(join_line + 1, flush_all)
    )

    poll_root_start = find_line(service_lines, lambda s: s.strip() == "private fun pollRootChannels() {")
    poll_sample = next(
        n for n in range(poll_root_start, len(service_lines) + 1)
        if "RootChannels.sample(key)" in service_lines[n - 1]
    )
    poll_write = next(
        n for n in range(poll_sample, len(service_lines) + 1)
        if "writers[key]?.writeRow(values)" in service_lines[n - 1]
    )
    poll_row = next(
        n for n in range(poll_write, len(service_lines) + 1)
        if "row(key)" in service_lines[n - 1]
    )
    root_run_line = find_line(
        root_channel_lines, lambda s: "Su.run(cmd, true, 4000)" in s
    )
    root_channel_count = sum(1 for line in root_channel_lines if "isRoot = true" in line)
    if root_channel_count == 0:
        raise AssertionError("No root channels found; timeout budget cannot be calculated.")
    nominal_first_root_pass_timeout_ms = 4000 * (1 + root_channel_count)
    su_timeout_sleep = find_line(su_lines, lambda s: "Thread.sleep(timeoutMs)" in s)
    su_timeout_destroy = find_line(su_lines, lambda s: "p.destroy()" in s)
    if not join_line < flush_all < manifest_line < close_all < writer_failure_scan < writers_clear:
        raise AssertionError("Stop finalization order changed; revise the poller-race audit.")
    if not poll_root_start < poll_sample < poll_write < poll_row:
        raise AssertionError("Root poll sample/write/row sequence changed.")
    if stop_barrier_present:
        raise AssertionError("A post-join producer-termination barrier is now present; revisit this finding.")

    location_start = find_line(service_lines, lambda s: s.strip() == "val locDef = locationDef")
    gps_request = next(n for n in range(location_start, len(service_lines) + 1) if "LocationManager.GPS_PROVIDER" in service_lines[n - 1])
    network_request = next(n for n in range(gps_request, len(service_lines) + 1) if "LocationManager.NETWORK_PROVIDER" in service_lines[n - 1])
    location_catch = next(n for n in range(network_request, len(service_lines) + 1) if "} catch (_: SecurityException) {" in service_lines[n - 1])
    location_writer_remove = next(n for n in range(location_catch, len(service_lines) + 1) if "writers.remove(locDef.key)" in service_lines[n - 1])
    location_cleanup = any("locationManager.removeUpdates(this)" in service_lines[n - 1] for n in range(location_catch, location_writer_remove + 1))
    stop_location_cleanup = next(n for n in range(stop_decl, len(service_lines) + 1) if "locationManager.removeUpdates(this)" in service_lines[n - 1])
    callback_writer_guard = find_line(service_lines, lambda s: "val writer = writers[def.key] ?: return" in s)

    probe_output, java_version = probe_buffered_writer()
    q = chr(96)
    changed_text = "\n".join(f"- {q}{p}{q}" for p in changed_paths) if changed_paths else "- No changed paths."
    if not close_start < close_flush < writer_close:
        raise AssertionError("close() no longer has the expected flush-then-close sequence")

    implementation_status = (
        "No app Kotlin implementation files changed since the P0-A audit baseline."
        if not implementation_changes
        else "Kotlin/application implementation files changed since the P0-A baseline: "
             + ", ".join(implementation_changes)
    )
    if has_closed_guard:
        close_conclusion = "A closed-state guard was found; review the current implementation rather than applying the prior finding."
    else:
        close_conclusion = (
            "No closed-state property/guard was found in the writer source. "
            "Each wrapper close therefore re-enters flush before underlying close."
        )

    report = f"""# Rebuild writer close/idempotence audit

**Date:** 2026-12-30  
**Original contract:** Sensor Logger Android 1.72  
**Rebuild branch:** {q}rebuild-v3.1-parity{q}  
**Rebuild HEAD:** {q}{head}{q} ({head_date})  
**Previous P0-A baseline:** {q}{args.baseline}{q}  
**Audit type:** source-shape assertions plus a JDK BufferedWriter micro-probe; no Kotlin patch, Gradle test, Android instrumentation or original-app runtime fixture.

## Rebuild branch freshness

The branch has {commits} commit(s) after the earlier P0-A baseline. Changed paths:

{changed_text}

{implementation_status}

{q}RecordingWriter.kt{q} blob: {q}{writer_blob}{q}  
{q}RecordingService.kt{q} blob: {q}{service_blob}{q}

The current feature skeleton explicitly requires one session owner, idempotent close (line {blueprint_close_rule}) and stop-time admission shutdown. These design requirements are consistent with the P0-A contract.

## Finding — wrapper close is not idempotent

Source anchors in the current branch:

- RecordingWriter.close() is synchronized, calls flush() at line {close_flush}, then writer.close() at line {writer_close}.
- RecordingWriter.flush() calls the underlying writer.flush() at line {flush_writer}; its IOException handler stores the error via rememberFailure at line {flush_catch}.
- Closed-state guard present: **{has_closed_guard}**. {close_conclusion}
- The writer's @Synchronized modifier serializes calls; it does not short-circuit a later sequential call.

The micro-probe executed on the Actions JDK ({java_version}) produced:

    {probe_output}

The mechanism is therefore:

1. First RecordingWriter.close() flushes and closes the underlying BufferedWriter.
2. A second wrapper close() again calls the wrapper flush().
3. The underlying closed writer throws IOException("Stream closed").
4. The wrapper catches and retains that exception as ioFailure.
5. The wrapper then attempts the underlying close() again.

**Impact boundary:** this proves the wrapper's repeated-close behavior. It does not prove that the current Service necessarily closes a particular writer twice during ordinary use. It becomes a false failure when a future or alternate cleanup path calls close() more than once; it is especially relevant to the feature skeleton's explicit idempotent-cleanup requirement.

## Current stop-path ordering

RecordingService.stopRecording() begins at line {stop_decl}. The current method calls the poller join at line {join_line}, then flushes writers at line {flush_all}, writes Metadata/Manifest at lines {metadata_line}/{manifest_line}, and closes writers at line {close_all}. Stop call sites found in the Service:

{chr(10).join(f"- {q}{item}{q}" for item in stop_calls)}

The prior P0-A findings remain current: the bounded join is not followed by a confirmed thread-termination barrier, and source-rejection paths remove writers from the active map without preserving/closing ownership.

## Additional finding — in-flight root poll can cross the manifest and failure-scan boundary

The current root poll path is statically linked as follows:

- `pollRootChannels()` starts at line {poll_root_start}; its per-key sample call is line {poll_sample}, the writer lookup/write is line {poll_write}, and the service-level `row(key)` count update is line {poll_row}.
- `RootChannels.run` delegates each channel command to `Su.run(cmd, true, 4000)` at `RootChannels.kt#L{root_run_line}`. The timeout implementation starts a killer thread that sleeps for the configured timeout (line {su_timeout_sleep}) and destroys the process at line {su_timeout_destroy}; the caller still reads/waits for process termination before returning.
- Stop calls `pt.join(1500)` at line {join_line}. Between that timed join and the first writer flush at line {flush_all}, there is no second join or `isAlive` barrier (**barrier present: {stop_barrier_present}**).
- The stop finalization sequence is: flush {flush_all}, write manifest {manifest_line}, close writers {close_all}, scan `ioFailure` {writer_failure_scan}, then clear `writers` {writers_clear}.

A single root command has a configured four-second timeout, already longer than the 1.5-second join. The current source defines {root_channel_count} root channels; on the first successful root poll, the configured timeout windows can total {nominal_first_root_pass_timeout_ms // 1000} seconds (the 4-second root check plus one 4-second command window for each channel), because the commands are sampled sequentially. This is a sum of configured timeout windows, not a guaranteed wall-clock maximum; process destruction and output draining affect actual completion time. `quitSafely()` prevents future queued callbacks from starting after the Looper shuts down, but does not interrupt the currently executing poll callback. If it is still inside `RootChannels.sample` after the join returns, the service can run the manifest/close/failure-scan sequence concurrently with that in-flight producer.

That permits several timing-dependent outcomes:

1. If the poll result writes after the manifest snapshot but before close, the subsequent close may flush the late row into the CSV while the manifest still has the earlier row/byte count.
2. If the poll result reaches a writer after that writer has been closed but before the active map is cleared, `RecordingWriter.writeRow` can retain an `IOException`; because the service-level failure scan may already have run, that late failure can miss the incomplete-recording decision.
3. If the result returns only after `writers.clear()`, the writer lookup is null, but the caller still executes `row(key)`; this can update the in-memory service counter after finalization.

These are possible interleavings implied by the source order, not claims that every stop produces one. Per-writer synchronization serializes individual `writeRow/flush/close` calls, but it does not make the entire poll→manifest→close→failure-scan operation atomic or establish producer quiescence.

**Required correction/test:** do not publish a final manifest, close writers or scan the terminal failure set until the poller is actually terminated or its in-flight work is explicitly joined/drained. On shutdown deadline expiry, mark the recording incomplete and retain a diagnostic; do not silently continue as completed. Extend HD-05 with a blocked root sample released after the 1.5-second join and assert no late row/error escapes finalization. Add a manifest fixture that proves the manifest counts equal the final closed CSV bytes/rows.

## Additional finding — Location provider registration has no partial rollback

The current Service registers GPS first (line {gps_request}) and Network second (line {network_request}) in the same `try` block. A `SecurityException` from the second request enters the shared catch at line {location_catch}; the catch removes the Location writer at line {location_writer_remove}, but a source-block check finds `removeUpdates(this)` in that catch: **{location_cleanup}**. The eventual stop-time cleanup does call `removeUpdates(this)` at line {stop_location_cleanup}.

Consequently, if GPS registration succeeds and the later Network request throws, the earlier GPS listener is not rolled back at the failure point. The writer is removed, and the Location callback's writer lookup at line {callback_writer_guard} returns early when it cannot find that key. The already-registered listener may therefore continue delivering callbacks until the recording is stopped, while no Location CSV receives them.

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
"""
    output = pathlib.Path(args.output)
    output.parent.mkdir(parents=True, exist_ok=True)
    output.write_text(report, encoding="utf-8")
    print(f"Wrote {output}")
    print(f"Rebuild HEAD: {head}")
    print(f"Changed paths since baseline: {len(changed_paths)}")
    print(f"Kotlin/app implementation changes: {len(implementation_changes)}")
    print(f"BufferedWriter probe: {probe_output}")
    print(f"Location partial rollback present: {location_cleanup}")
    print(f"Root command timeout line: {root_run_line} (4000 ms)")
    print(f"Root channels: {root_channel_count}; first-pass configured timeout windows: {nominal_first_root_pass_timeout_ms} ms")
    print(f"Post-join stop barrier present: {stop_barrier_present}")
    print(f"Poller write/manifest/close/failure-scan order: {poll_write}/{manifest_line}/{close_all}/{writer_failure_scan}")


if __name__ == "__main__":
    main()
