#!/usr/bin/env python3
"""Compare original first-event flush behavior with the rebuild writer path."""
from __future__ import annotations

import argparse
import pathlib
import subprocess
import tempfile
import textwrap


def run(*args: str) -> str:
    result = subprocess.run(
        args, check=True, text=True, stdout=subprocess.PIPE,
        stderr=subprocess.PIPE,
    )
    return result.stdout.strip()


def show(ref: str, path: str) -> str:
    return run("git", "show", f"{ref}:{path}")


def blob(ref: str, path: str) -> str:
    return run("git", "rev-parse", f"{ref}:{path}")


def line_of(lines: list[str], predicate, start: int = 0) -> int:
    for index in range(start, len(lines)):
        if predicate(lines[index]):
            return index + 1
    raise AssertionError("Required source anchor is missing")


def block_between(lines: list[str], start_text: str, end_text: str) -> tuple[int, int, str]:
    start = line_of(lines, lambda line: start_text in line)
    end = line_of(lines, lambda line: end_text in line, start)
    return start, end, "\n".join(lines[start - 1:end])


def jdk_buffer_probe() -> tuple[int, int, int, str]:
    java = textwrap.dedent(
        """
        import java.io.BufferedWriter;
        import java.io.FileOutputStream;
        import java.io.OutputStreamWriter;
        import java.nio.charset.StandardCharsets;
        import java.nio.file.Files;
        import java.nio.file.Path;
        import java.nio.file.Paths;

        public final class BufferedWriterFirstFlushProbe {
            public static void main(String[] args) throws Exception {
                String mode = args[0];
                Path path = Paths.get(args[1]);
                BufferedWriter writer = new BufferedWriter(
                    new OutputStreamWriter(new FileOutputStream(path.toFile()), StandardCharsets.UTF_8),
                    1 << 16
                );
                writer.write("time,seconds_elapsed,value\\n");
                writer.write("1,0.0,2\\n");
                long before = Files.size(path);
                System.out.println("bytes-before-flush=" + before);
                System.out.flush();
                if ("halt".equals(mode)) {
                    Runtime.getRuntime().halt(0);
                }
                writer.flush();
                long after = Files.size(path);
                System.out.println("bytes-after-flush=" + after);
                writer.close();
            }
        }
        """
    )
    with tempfile.TemporaryDirectory(prefix="sensorlogger-first-flush-") as tmp:
        root = pathlib.Path(tmp)
        source = root / "BufferedWriterFirstFlushProbe.java"
        source.write_text(java, encoding="utf-8")
        run("javac", str(source))

        normal_file = root / "normal.csv"
        normal = run("java", "-cp", tmp, "BufferedWriterFirstFlushProbe", "normal", str(normal_file))
        before_line = next(line for line in normal.splitlines() if line.startswith("bytes-before-flush="))
        after_line = next(line for line in normal.splitlines() if line.startswith("bytes-after-flush="))
        before = int(before_line.split("=", 1)[1])
        after = int(after_line.split("=", 1)[1])

        halt_file = root / "halt.csv"
        halted = run("java", "-cp", tmp, "BufferedWriterFirstFlushProbe", "halt", str(halt_file))
        halted_before = int(next(
            line for line in halted.splitlines() if line.startswith("bytes-before-flush=")
        ).split("=", 1)[1])
        halted_after = halt_file.stat().st_size

        version_result = subprocess.run(
            ["java", "-version"], check=True, text=True,
            stdout=subprocess.PIPE, stderr=subprocess.PIPE,
        )
        version = (version_result.stderr or version_result.stdout).strip().splitlines()[0]

    if before != 0 or after <= 0 or halted_before != 0 or halted_after != 0:
        raise AssertionError(
            f"Unexpected BufferedWriter probe: normal=({before},{after}), "
            f"halt=({halted_before},{halted_after})"
        )
    return before, after, halted_after, version


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--source-ref", required=True)
    parser.add_argument("--output", required=True)
    args = parser.parse_args()

    writer_path = "app/src/main/java/com/zcode/sensorlogger/core/RecordingWriter.kt"
    service_path = "app/src/main/java/com/zcode/sensorlogger/core/RecordingService.kt"
    original_report_path = pathlib.Path("analysis/RECORDING_FILE_WRITER_PERSISTENCE_1.71_1.72.md")

    writer = show(args.source_ref, writer_path)
    service = show(args.source_ref, service_path)
    writer_lines = writer.splitlines()
    service_lines = service.splitlines()

    create_start, create_return, create_block = block_between(
        writer_lines, "fun create(", "return RecordingWriter("
    )
    row_start, row_end, row_block = block_between(
        writer_lines, "fun writeRow(", "@Synchronized"
    )
    callback_start, callback_end, callback_block = block_between(
        service_lines, "override fun onSensorChanged(event: SensorEvent)", "override fun onAccuracyChanged"
    )
    flusher_run = line_of(service_lines, lambda line: "writers.values.forEach { it.flush() }" in line)
    initial_delay = line_of(service_lines, lambda line: "handler.postDelayed(flusher, 1000)" in line)
    stop_start = line_of(service_lines, lambda line: line.strip() == "private fun stopRecording() {")
    stop_flush = line_of(service_lines, lambda line: "writers.values.forEach { it.flush() }" in line, stop_start)
    buffer_line = line_of(writer_lines, lambda line: "1 shl 16" in line)
    write_line = line_of(writer_lines, lambda line: "writer.write(sb.toString())" in line)
    header_line = line_of(writer_lines, lambda line: 'stream.write("time,seconds_elapsed")' in line)
    no_header_flush = "stream.flush()" not in create_block
    no_row_flush = "writer.flush()" not in row_block
    no_callback_flush = "writer.flush()" not in callback_block and "writers.values.forEach { it.flush() }" not in callback_block
    if not no_header_flush or not no_row_flush or not no_callback_flush:
        raise AssertionError(f"Unexpected explicit flush in startup path: create={no_header_flush}, row={no_row_flush}, callback={no_callback_flush}")

    original_report = original_report_path.read_text(encoding="utf-8")
    first_event_anchor = "The first source event initializes the header/row buffer and sets an immediate flush path."
    later_threshold_anchor = "Later, the source's flush threshold is based on the last flushed/threshold event time plus 1,000,000,000 ns."
    if first_event_anchor not in original_report or later_threshold_anchor not in original_report:
        raise AssertionError("Original 1.72 first-event flush evidence anchor changed.")

    writer_blob = blob(args.source_ref, writer_path)
    service_blob = blob(args.source_ref, service_path)
    head = run("git", "rev-parse", args.source_ref)
    head_date = run("git", "show", "-s", "--format=%cI", args.source_ref)
    before, after, halted_after, java_version = jdk_buffer_probe()

    q = chr(96)
    report = f"""# Rebuild initial CSV flush-window audit

**Date:** 2026-12-30  
**Original contract:** Sensor Logger Android 1.72  
**Rebuild branch:** {q}rebuild-v3.1-parity{q}  
**Rebuild HEAD:** {q}{head}{q} ({head_date})  
**Audit type:** static source comparison plus JDK BufferedWriter/file-visibility probe. No Kotlin patch, Gradle test, Android instrumentation, original-device test or power-loss test was run.

## Source identity

- {q}RecordingWriter.kt{q}: blob {q}{writer_blob}{q}
- {q}RecordingService.kt{q}: blob {q}{service_blob}{q}

## Original 1.72 contract

The original source report [Recording file writer and persistence semantics](RECORDING_FILE_WRITER_PERSISTENCE_1.71_1.72.md) records:

- The first event creates that source's header and first row and selects an immediate flush path (source report line 130).
- Later flushes use the source's event timestamp and a strict threshold greater than the previous flush time plus 1,000,000,000 ns (line 131).
- The flush generator awaits the native stream-open Promise before draining the JS string buffer; once native write begins, the pending batch is cleared before the write callback. A native write failure does not restore that batch (see [stream-open readiness and failure](STREAM_OPEN_READINESS_AND_FAILURE_1.72.md)).

This establishes an immediate write attempt for the first event, not fsync or guaranteed survival of sudden power loss. The original native writeChunk path does not call FileDescriptor.sync or FileChannel.force.

## Rebuild source behavior

- RecordingWriter creates a 64 KiB BufferedWriter (line {buffer_line}) and writes the CSV header at line {header_line}; the create block (lines {create_start}–{create_return}) contains no flush before returning the writer.
- Each row is handed to BufferedWriter at line {write_line}; the writeRow block (lines {row_start}–{row_end}) contains no flush.
- onSensorChanged writes a row but does not flush in its callback (lines {callback_start}–{callback_end}).
- The flusher's recurring body begins by flushing writers at line {flusher_run}. Its first schedule is delayed by 1,000 ms at line {initial_delay}.
- Normal stop has a separate flush at line {stop_flush}.

Thus, in ordinary low-volume startup, the header and first row can remain in the Java character buffer until the first delayed flusher tick (or until that buffer fills). If the process exits abruptly before the first flush, those buffered characters are lost with the process. A normal stop invokes its own flush, so this finding is specifically about abrupt process death before the first scheduled flush and similar early interruption.

## JDK probe

A Java probe used the same file pipeline shape as the rebuild: FileOutputStream → UTF-8 OutputStreamWriter → 65,536-character BufferedWriter. It wrote a CSV header and one row, checked file size before flush, then exercised both normal flush and abrupt Runtime.halt before flushing.

JDK: {java_version}

- Bytes before flush: {before}
- Bytes after normal flush: {after}
- Bytes left on disk after abrupt process halt before flush: {halted_after}

The probe confirms the Java buffering mechanism. It is not an Android device result and does not establish filesystem power-loss guarantees.

## Difference and correction contract

This is a material early-interruption difference from the original's immediate first-event flush path. The rebuild's initial one-second Handler flush leaves a startup window during which an accepted in-memory row is not yet visible in the file.

Recommended rebuild behavior:

1. Persist the header and first accepted row promptly for each source, before exposing a stable "recording active" state or through a dedicated serialized writer executor immediately after first-event admission.
2. Keep later flushes periodic or threshold-based, but make the maximum unflushed interval explicit and testable.
3. Preserve write/flush failures in recording-level state; do not increment a "persisted row" count merely because the row was accepted into a Java buffer.
4. Distinguish a successful Java flush from fsync/power-loss durability. Only claim the former unless an explicit durable sync policy is implemented and measured.

Do not copy the original 50 MiB per-source buffer cap or permanent source-drop behavior.

## Required fixtures

| Fixture | Injection | Assertion |
|---|---|---|
| First-row visibility | Create writer, append header and one row without running the service flusher | The test records the pre-flush file length and verifies first-row persistence occurs when the explicit initial flush is issued |
| Early process death | Child process writes first row and exits abruptly before flush | The pre-flush data-loss window is reproducible and is removed by the chosen first-flush correction |
| Flusher scheduling | Start a session and inject a first sample immediately | First flush is not deferred solely to the one-second periodic timer |
| Write failure | Fail the initial flush | Recording becomes incomplete, exact error is retained, no false persisted-row count is reported |
| Device confirmation | Start original APK and rebuild with identical source/settings; capture the earliest CSV visibility and first event | Compare first-row admission/write timing separately from fsync/power-loss behavior |

## Result

**Static finding confirmed; runtime/device validation remains OPEN.** The rebuild's first accepted row is not explicitly flushed from the event path; the first periodic flush is delayed by 1,000 ms. The JDK probe demonstrates buffered-byte loss when the process halts before flush, but this is not an Android or power-cut test.
"""
    output = pathlib.Path(args.output)
    output.parent.mkdir(parents=True, exist_ok=True)
    output.write_text(report, encoding="utf-8")
    print(f"Wrote {output}")
    print(f"Rebuild HEAD: {head}")
    print(f"BufferedWriter capacity line: {buffer_line}")
    print(f"First-flush schedule line: {initial_delay}")
    print(f"JDK probe: before={before}, after={after}, abrupt-halt={halted_after}")


if __name__ == "__main__":
    main()
