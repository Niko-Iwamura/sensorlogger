#!/usr/bin/env python3
"""Extract bounded source windows around unresolved Sensor Logger 1.71 Hermes functions."""
import gzip
from pathlib import Path

SOURCE = Path("analysis/original-apk-1.71/original-app-pseudo.js.gz")
OUT = Path("analysis/CONTINUED_RECORDING_TRACE.md")
FUNCTIONS = ["runRecordingStart", "checkpointRecording", "writePerSegmentFiles", "segmentTitle", "checkpoint", "splitRecording", "recoverMissingRecordings", "reportInterruptedRecordings", "captureOrientationOffset", "applyOrientationOffset", "getBluetoothSensors", "bleScan"]
ANCHORS = ["millisecond_press_duration", "Annotation.csv", "orientationOffset", "setZero", "bookmark", "getBluetoothSensors", "decodeValues", "bluetooth-data-", "BluetoothMetadata"]

def clip(lines, line_no, before, after):
    lo = max(0, line_no - before - 1)
    hi = min(len(lines), line_no + after)
    return "\n".join(f"{i+1:>8}: {lines[i]}" for i in range(lo, hi))

def main():
    if not SOURCE.is_file():
        raise SystemExit(f"missing source archive: {SOURCE}")
    with gzip.open(SOURCE, "rt", encoding="utf-8", errors="replace") as f:
        lines = f.read().splitlines()
    out = [
        "# Continued original recording trace (Sensor Logger 1.71)", "",
        "Generated from analysis/original-apk-1.71/original-app-pseudo.js.gz.",
        "This is decompiler pseudo-source, not original JavaScript. Offsets and closure/register names must be verified before porting.",
        "", f"Source lines: {len(lines)}", ""
    ]
    for name in FUNCTIONS:
        hits = [i for i, line in enumerate(lines) if ("Original name: " + name) in line]
        out += [f"## Function: {name}", ""]
        if not hits:
            out += ["No Original name marker found in the reconstructed source.", ""]
            continue
        out += [f"Occurrences: {', '.join(str(i+1) for i in hits)}", ""]
        for n, i in enumerate(hits[:3], 1):
            out += [f"### Occurrence {n} (source line {i+1})", "", "```text", clip(lines, i+1, 8, 130), "```", ""]

    for term in ANCHORS:
        hits = [i for i, line in enumerate(lines) if term.lower() in line.lower()]
        out += [f"## Anchor: {term}", ""]
        if not hits:
            out += ["No literal occurrence found.", ""]
            continue
        out += [f"Occurrences: {len(hits)}; source lines: {', '.join(str(i+1) for i in hits[:30])}", ""]
        for n, i in enumerate(hits[:6], 1):
            out += [f"### Match {n} (source line {i+1})", "", "```text", clip(lines, i+1, 5, 24), "```", ""]

    OUT.write_text("\n".join(out) + "\n", encoding="utf-8")
    print(f"Wrote {OUT} ({OUT.stat().st_size} bytes)")
    for name in FUNCTIONS:
        print(f"{name}: {sum((\"Original name: \" + name) in line for line in lines)} marker(s)")

if __name__ == "__main__":
    main()
