#!/usr/bin/env python3
"""Extract 1.72 recording-start and split closure evidence from checked-in HBC pseudo-source.

The source is Hermes decompiler output, not original JavaScript. This report is an
index of source windows and candidate environment assignments; raw HBC offsets
remain primary wherever decompiler register names disagree.
"""
import gzip
import re
from pathlib import Path

SOURCE = Path("analysis/original-apk-1.72/original-app-pseudo-1.72.js.gz")
OUT = Path("analysis/CONTINUED_RECORDING_TRACE_1.72.md")

def find_hits(lines, needle):
    return [i for i, line in enumerate(lines) if needle in line]

def render(lines, lo, hi):
    lo = max(0, lo)
    hi = min(len(lines), hi)
    return "\n".join(f"{i + 1:>8}: {lines[i]}" for i in range(lo, hi))

def add_window(out, lines, title, index, before, after):
    out.extend([f"### {title} (source line {index + 1})", "", "~~~text",
                render(lines, index - before, index + after),
                "~~~", ""])

def main():
    if not SOURCE.is_file():
        raise SystemExit(f"missing source archive: {SOURCE}")
    with gzip.open(SOURCE, "rt", encoding="utf-8", errors="replace") as stream:
        lines = stream.read().splitlines()

    names = {
        "runRecordingStart": find_hits(lines, "Original name: runRecordingStart"),
        "splitRecording": find_hits(lines, "Original name: splitRecording"),
        "toggleRecording": find_hits(lines, "Original name: toggleRecording"),
        "checkpoint": find_hits(lines, "Original name: checkpoint"),
    }
    out = [
        "# Sensor Logger Android 1.72 — continued recording source trace",
        "",
        "Generated from analysis/original-apk-1.72/original-app-pseudo-1.72.js.gz.",
        "This is reconstructed Hermes pseudo-source, not original JavaScript. The output is a navigation aid; raw HBC offsets and explicit bytecode operations remain primary.",
        "",
        f"Source line count: {len(lines)}",
        "",
        "## Function marker inventory",
        "",
    ]
    for name, hits in names.items():
        out.append(f"- {name}: {', '.join(str(i + 1) for i in hits) if hits else 'not found'}")
    out.append("")

    if names["runRecordingStart"]:
        start = names["runRecordingStart"][0]
        lo, hi = max(0, start - 3000), min(len(lines), start + 4500)
        markers = [(i, line.strip()) for i, line in enumerate(lines[lo:hi], lo)
                   if "Original name:" in line]
        out.extend(["## Enclosing component function-marker neighborhood", "",
                    "The following marker list shows nested function declarations in the source region containing the start and split callbacks. It is not, by itself, proof of lexical identity.", ""])
        for i, line in markers[:180]:
            out.append(f"- line {i + 1}: {line[:240]}")
        out.append("")

    for name in ("runRecordingStart", "splitRecording", "toggleRecording", "checkpoint"):
        hits = names[name]
        for n, index in enumerate(hits[:3], 1):
            before = 14
            after = 320 if name == "splitRecording" else (500 if name == "runRecordingStart" else 180)
            add_window(out, lines, f"{name} occurrence {n}", index, before, after)

    if names["runRecordingStart"] and names["splitRecording"]:
        a = names["runRecordingStart"][0]
        b = names["splitRecording"][0]
        lo, hi = max(0, a - 3000), min(len(lines), b + 1800)
        rx = re.compile(r"(?:_closure\d+|_env_r\d+)_slot(?:5|6|7)\b")
        candidate = [(i, line.strip()) for i, line in enumerate(lines[lo:hi], lo)
                     if rx.search(line)]
        out.extend([
            "## Candidate lexical environment slot 5/6/7 references",
            "",
            f"Scanned source lines {lo + 1}-{hi}; found {len(candidate)} lines. "
            "These decompiler variable names are leads only, not a bytecode-level slot map.",
            "",
        ])
        for i, line in candidate[:240]:
            out.append(f"- {i + 1}: {line[:360]}")
        if len(candidate) > 240:
            out.append(f"- ... {len(candidate) - 240} additional matching lines omitted.")
        out.append("")

        rx = re.compile(r"(?:_closure\d+|_env_r\d+)_slot(?:5|6|7)\s*=")
        stores = [(i, line.strip()) for i, line in enumerate(lines[lo:hi], lo)
                  if rx.search(line)]
        out.extend(["## Candidate stores to lexical environment slots 5/6/7", "",
                    f"Scanned source lines {lo + 1}-{hi}; found {len(stores)} matching assignments.", ""])
        for i, line in stores[:160]:
            out.append(f"- {i + 1}: {line[:360]}")
        if len(stores) > 160:
            out.append(f"- ... {len(stores) - 160} additional assignments omitted.")
        out.append("")

    out.extend([
        "## Interpretation boundary",
        "",
        "- The split generator wrapper/environment mechanics are separately documented in RECORDING_START_COORDINATOR_AND_SCHEDULED_SPLIT_ARGUMENTS_1.72.md and SEGMENT_CATALOGUE_PATH_IDENTITY_1.72.md.",
        "- A pseudo-source closure variable name must not be equated automatically with raw HBC LoadFromEnvironment depth/slot coordinates.",
        "- A match in this report is a candidate producer only. It must be cross-checked against the corresponding raw HBC function's environment creation and store/load instructions before changing the alias conclusion.",
        "- If the parent frame references remain opaque after that check, preserve the unresolved boundary and use a multi-checkpoint original-APK fixture.",
        "",
    ])
    OUT.write_text("\n".join(out) + "\n", encoding="utf-8")
    print(f"Wrote {OUT} ({OUT.stat().st_size} bytes)")
    for name, hits in names.items():
        print(f"{name}: {len(hits)} marker(s)")

if __name__ == "__main__":
    main()
