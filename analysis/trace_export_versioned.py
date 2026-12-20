#!/usr/bin/env python3
"""Extract comparable Hermes pseudo-source windows for a specified Sensor Logger APK version."""
from __future__ import annotations

import argparse
import gzip
from pathlib import Path

FUNCTIONS = [
    ("prepareExport", 1250),
    ("sharePaths", 850),
    ("makePath", 420),
    ("sqlite", 1450),
    ("xlsx", 760),
    ("readLines2", 430),
    ("writeTagsCsv", 360),
    ("zip", 360),
]
ANCHORS = [
    "PARQUET_FORMAT", ".parquet.zip", "keptAsCsv", "parquetCompressionLevel",
    "parquetCompact", "StudyMetadata", "mmap_size", "serviceUUIDs", "_decoded",
    "10000", "forwardFill", "resamplingInterval", "DATETIME_UTC_FORMATTED",
    "Tags.csv", "writeTagsCsv", "sqlite", "book_append_sheet", "readBytesSync",
]


def clip(lines: list[str], line_no: int, before: int, after: int) -> str:
    lo = max(0, line_no - before - 1)
    hi = min(len(lines), line_no + after)
    return "\n".join(f"{i+1:>8}: {lines[i]}" for i in range(lo, hi))


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--source", required=True, type=Path)
    parser.add_argument("--output", required=True, type=Path)
    parser.add_argument("--version", required=True)
    args = parser.parse_args()

    if not args.source.is_file():
        raise SystemExit(f"missing pseudo-source: {args.source}")

    with gzip.open(args.source, "rt", encoding="utf-8", errors="replace") as stream:
        lines = stream.read().splitlines()

    report = [
        f"# Export helper pseudo-source windows — Sensor Logger {args.version}",
        "",
        f"Source: {args.source}",
        "This is reconstructed Hermes pseudo-source, not original JavaScript. Numeric labels are decompiler source-window positions, not original JS lines or raw HBC byte offsets.",
        f"Total pseudo-source lines: {len(lines)}",
        "",
    ]

    for name, after in FUNCTIONS:
        hits = [i for i, line in enumerate(lines) if f"Original name: {name}" in line]
        report += [f"## Function: {name}", "", f"Occurrences: {len(hits)}", ""]
        if not hits:
            report += ["No matching Original name marker found.", ""]
            continue
        for n, index in enumerate(hits[:4], 1):
            report += [
                f"### Occurrence {n}: pseudo-source line {index+1}",
                "",
                "~~~text",
                clip(lines, index + 1, 8, after),
                "~~~",
                "",
            ]

    report += ["## String and operation anchors", ""]
    for term in ANCHORS:
        hits = [i for i, line in enumerate(lines) if term.casefold() in line.casefold()]
        report += [f"### Anchor: {term}", f"Occurrences: {len(hits)}", ""]
        if not hits:
            report += ["No literal occurrence found.", ""]
            continue
        report += [
            "First source locations: " + ", ".join(str(i+1) for i in hits[:30]),
            "",
        ]
        for n, index in enumerate(hits[:6], 1):
            report += [
                f"#### Match {n}: line {index+1}",
                "",
                "~~~text",
                clip(lines, index + 1, 5, 28),
                "~~~",
                "",
            ]

    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text("\n".join(report) + "\n", encoding="utf-8")
    print(f"Wrote {args.output} ({args.output.stat().st_size} bytes)")
    for name, _ in FUNCTIONS:
        count = sum(f"Original name: {name}" in line for line in lines)
        print(f"{name}: {count} marker(s)")


if __name__ == "__main__":
    main()
