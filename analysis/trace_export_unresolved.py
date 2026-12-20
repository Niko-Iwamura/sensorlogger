#!/usr/bin/env python3
"""Extract source windows for Sensor Logger 1.71 JavaScript export functions."""
import gzip
from pathlib import Path

SOURCE = Path("analysis/original-apk-1.71/original-app-pseudo.js.gz")
OUT = Path("analysis/CONTINUED_EXPORT_TRACE.md")
FUNCTIONS = [
    ("processQueue", 240),
    ("queueExportTask", 150),
    ("zip", 180),
    ("writeTagsCsv", 260),
    ("prepareExport", 420),
    ("sqlite", 1350),
    ("xlsx", 650),
    ("readLines2", 350),
]
ANCHORS = [
    "RNZipArchive", "zipFolder", "zipFiles", ".tmp", "availableDiskSpace",
    "StudyMetadata", "mmap_size", "bookType", "book_append_sheet",
    "zipArchiveProgressEvent", "DEFAULT_COMPRESSION", "BEST_SPEED", "BEST_COMPRESSION", "NO_COMPRESSION",
    "aoa_to_sheet", "10000", "serviceUUIDs", "_decoded",
    "resamplingInterval", "numericalGrouping", "categoricalGrouping",
    "groupingAbsolute", "forwardFill", "Tags.csv", "studyName:",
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
        "# Continued original export source trace (Sensor Logger 1.71)", "",
        "Generated from analysis/original-apk-1.71/original-app-pseudo.js.gz.",
        "This is reconstructed Hermes pseudo-source, not original JavaScript. Treat closure/register naming as imperfect.",
        "", f"Source lines: {len(lines)}", "",
    ]
    for name, after in FUNCTIONS:
        hits = [i for i, line in enumerate(lines) if ("Original name: " + name) in line]
        out += [f"## Function: {name}", ""]
        if not hits:
            out += ["No matching Original name marker found.", ""]
            continue
        out += [f"Occurrences: {', '.join(str(i+1) for i in hits)}", ""]
        for n, index in enumerate(hits[:3], 1):
            out += [
                f"### Occurrence {n} (source line {index+1})", "",
                "SOURCE EXCERPT", clip(lines, index+1, 8, after),
                "END SOURCE EXCERPT", "",
            ]
    # Capture the RNZipArchive wrapper's enclosing module initializer so the
    # default compression constant and path normalizer can be traced to their
    # definitions, not inferred from exported symbol names.
    zip_hits = [i for i, line in enumerate(lines)
                if "Original name: zip, environment" in line]
    if zip_hits:
        target = zip_hits[0]
        out += [
            "## RNZipArchive wrapper and module-initializer context",
            "",
            f"zip wrapper source line: {target+1}",
            "SOURCE EXCERPT",
            clip(lines, target+1, 700, 190),
            "END SOURCE EXCERPT",
            "",
        ]
    for term in ANCHORS:
        hits = [i for i, line in enumerate(lines) if term.lower() in line.lower()]
        out += [f"## Anchor: {term}", ""]
        if not hits:
            out += ["No literal occurrence found.", ""]
            continue
        out += [
            f"Occurrences: {len(hits)}; source lines: {', '.join(str(i+1) for i in hits[:40])}",
            "",
        ]
        for n, index in enumerate(hits[:5], 1):
            out += [
                f"### Match {n} (source line {index+1})", "",
                "SOURCE EXCERPT", clip(lines, index+1, 5, 28),
                "END SOURCE EXCERPT", "",
            ]
    OUT.write_text("\n".join(out) + "\n", encoding="utf-8")
    print(f"Wrote {OUT} ({OUT.stat().st_size} bytes)")
    for name, _ in FUNCTIONS:
        count = sum(("Original name: " + name) in line for line in lines)
        print(f"{name}: {count} marker(s)")

if __name__ == "__main__":
    main()
