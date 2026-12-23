#!/usr/bin/env python3
"""Extract the inherited StepWindow/ring-buffer implementation from both APK bundles.

The inputs are reconstructed Hermes pseudo-source, not original JavaScript.
"""
from pathlib import Path
import re

ROOT = Path("output/analysis")
WINDOWS = {
    "1.71": [(667900, 668430)],
    "1.72": [(668498, 669030)],
}
TERMS = re.compile(r"StepWindow|windowSize|capacity|samplePeriod|sampleFrequency|ring|buffer|constructor|extends|super\\(", re.I)

def excerpt(lines, start, end):
    lo = max(0, start - 1)
    hi = min(len(lines), end)
    return "\n".join(f"{i+1:>8}: {lines[i]}" for i in range(lo, hi))

def main():
    out = [
        "# StepWindow and step-filter constructor extraction",
        "",
        "Generated from the original APK Hermes decompiler output.",
        "The pseudo-source is reconstructed output, not original JavaScript.",
        "Line numbers are decompiler navigation anchors; verify call/register relationships before treating them as source-level semantics.",
        "",
    ]
    for version, ranges in WINDOWS.items():
        path = ROOT / f"{version}-pseudo.js"
        out += [f"## Sensor Logger {version}", ""]
        if not path.is_file():
            out += [f"Missing generated input: {path}", ""]
            continue
        lines = path.read_text(encoding="utf-8", errors="replace").splitlines()
        out += [f"Pseudo-source lines: {len(lines)}", ""]
        for start, end in ranges:
            out += [f"### Bounded HBC window {start}–{end}", "", excerpt(lines, start, end), ""]
        hits = [i for i, line in enumerate(lines) if TERMS.search(line)]
        out += [f"### Global constructor/window anchors ({len(hits)} matching lines)", ""]
        for i in hits:
            if re.search(r"Original name:|windowSize|capacity|samplePeriod|sampleFrequency|StepWindow", lines[i], re.I):
                out += [excerpt(lines, max(1, i+1-3), min(len(lines), i+1+8)), "", "---", ""]
    target = ROOT / "stepwindow-constructor-trace.txt"
    target.write_text("\n".join(out) + "\n", encoding="utf-8")
    print(f"Wrote {target} ({target.stat().st_size} bytes)")
if __name__ == "__main__":
    main()
