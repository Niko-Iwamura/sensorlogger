#!/usr/bin/env python3
"""Extract bounded source windows around unresolved Sensor Logger 1.71 Hermes functions."""
import gzip
from pathlib import Path

SOURCE = Path("analysis/original-apk-1.71/original-app-pseudo.js.gz")
OUT = Path("analysis/CONTINUED_RECORDING_TRACE.md")
FUNCTIONS = [
    "runRecordingStart", "checkpointRecording", "writePerSegmentFiles",
    "segmentTitle", "checkpoint", "splitRecording", "recoverMissingRecordings",
    "reportInterruptedRecordings", "captureOrientationOffset",
    "applyOrientationOffset", "getBluetoothSensors", "bleScan",
]
ANCHORS = [
    "millisecond_press_duration", "Annotation.csv", "orientationOffset",
    "getBluetoothScanningDuration", "getRssiThreshold", "BluetoothMetadata",
    "bluetooth-data-", "setZero",
]

def clip(lines, line_no, before, after):
    lo = max(0, line_no - before - 1)
    hi = min(len(lines), line_no + after)
    return "\n".join(f"{i+1:>8}: {lines[i]}" for i in range(lo, hi))

def main():
    if not SOURCE.is_file():
        raise SystemExit(f"missing source archive: {SOURCE}")
    with gzip.open(SOURCE, "rt", encoding="utf-8", errors="replace") as stream:
        lines = stream.read().splitlines()

    out = [
        "# Continued original recording source trace (Sensor Logger 1.71)", "",
        "Generated from analysis/original-apk-1.71/original-app-pseudo.js.gz.",
        "This is reconstructed Hermes pseudo-source, not original JavaScript. Closure/register names may be imperfect.",
        "", f"Source lines: {len(lines)}", "",
    ]

    for name in FUNCTIONS:
        hits = [i for i, line in enumerate(lines) if ("Original name: " + name) in line]
        out += [f"## Function: {name}", ""]
        if not hits:
            out += ["No matching Original name marker found.", ""]
            continue
        out += [f"Occurrences: {', '.join(str(i + 1) for i in hits)}", ""]
        for number, index in enumerate(hits[:3], 1):
            out += [
                f"### Occurrence {number} (source line {index + 1})", "",
                "SOURCE EXCERPT", clip(lines, index + 1, 8, 130), "END SOURCE EXCERPT", "",
            ]

    for term in ANCHORS:
        hits = [i for i, line in enumerate(lines) if term.lower() in line.lower()]
        out += [f"## Anchor: {term}", ""]
        if not hits:
            out += ["No literal occurrence found.", ""]
            continue
        out += [
            f"Occurrences: {len(hits)}; source lines: {', '.join(str(i + 1) for i in hits[:30])}",
            "",
        ]
        for number, index in enumerate(hits[:6], 1):
            out += [
                f"### Match {number} (source line {index + 1})", "",
                "SOURCE EXCERPT", clip(lines, index + 1, 5, 24), "END SOURCE EXCERPT", "",
            ]

    OUT.write_text("\n".join(out) + "\n", encoding="utf-8")
    print(f"Wrote {OUT} ({OUT.stat().st_size} bytes)")
    for name in FUNCTIONS:
        count = sum(("Original name: " + name) in line for line in lines)
        print(f"{name}: {count} marker(s)")

if __name__ == "__main__":
    main()
