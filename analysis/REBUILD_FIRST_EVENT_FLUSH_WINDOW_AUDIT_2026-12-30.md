# Rebuild initial CSV flush-window audit

**Date:** 2026-12-30  
**Original contract:** Sensor Logger Android 1.72  
**Rebuild branch:** `rebuild-v3.1-parity`  
**Rebuild HEAD:** `6d2154ee39f67e37ae20701d7e043df747308a6b` (2026-12-29T14:17:09+07:00)  
**Audit type:** static source comparison plus JDK BufferedWriter/file-visibility probe. No Kotlin patch, Gradle test, Android instrumentation, original-device test or power-loss test was run.

## Source identity

- `RecordingWriter.kt`: blob `9121dcbecd25c55e1152e27ed99c6346369157eb`
- `RecordingService.kt`: blob `a49f7ec1f279efb883b00ea5c01a2e61c4d5a941`

## Original 1.72 contract

The original source report [Recording file writer and persistence semantics](RECORDING_FILE_WRITER_PERSISTENCE_1.71_1.72.md) records:

- The first event creates that source's header and first row and selects an immediate flush path (source report line 130).
- Later flushes use the source's event timestamp and a strict threshold greater than the previous flush time plus 1,000,000,000 ns (line 131).
- The flush generator awaits the native stream-open Promise before draining the JS string buffer; once native write begins, the pending batch is cleared before the write callback. A native write failure does not restore that batch (see [stream-open readiness and failure](STREAM_OPEN_READINESS_AND_FAILURE_1.72.md)).

This establishes an immediate write attempt for the first event, not fsync or guaranteed survival of sudden power loss. The original native writeChunk path does not call FileDescriptor.sync or FileChannel.force.

## Rebuild source behavior

- RecordingWriter creates a 64 KiB BufferedWriter (line 121) and writes the CSV header at line 123; the create block (lines 111–126) contains no flush before returning the writer.
- Each row is handed to BufferedWriter at line 61; the writeRow block (lines 46–68) contains no flush.
- onSensorChanged writes a row but does not flush in its callback (lines 641–657).
- The flusher's recurring body begins by flushing writers at line 101. Its first schedule is delayed by 1,000 ms at line 305.
- Normal stop has a separate flush at line 498.

Thus, in ordinary low-volume startup, the header and first row can remain in the Java character buffer until the first delayed flusher tick (or until that buffer fills). If the process exits abruptly before the first flush, those buffered characters are lost with the process. A normal stop invokes its own flush, so this finding is specifically about abrupt process death before the first scheduled flush and similar early interruption.

## JDK probe

A Java probe used the same file pipeline shape as the rebuild: FileOutputStream → UTF-8 OutputStreamWriter → 65,536-character BufferedWriter. It wrote a CSV header and one row, checked file size before flush, then exercised both normal flush and abrupt Runtime.halt before flushing.

JDK: openjdk version "21.0.13.1" 2026-11-17 LTS

- Bytes before flush: 0
- Bytes after normal flush: 35
- Bytes left on disk after abrupt process halt before flush: 0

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
