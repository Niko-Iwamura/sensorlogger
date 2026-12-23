#!/usr/bin/env python3
"""Extract Sensor Logger 1.72 StepWindow evidence from reconstructed Hermes output and raw HBC disassembly.

Pseudo-source is reconstructed output, not original JavaScript. Constructor
arithmetic hidden by the decompiler's CreateBaseClass placeholder is retained
from the raw disassembler output when available.
"""
from pathlib import Path
import re

ROOT = Path("output/analysis")
WINDOWS = {
    "1.72": [(668498, 669030), (671000, 671180)],
}
HBC_FUNCTIONS_172 = (15263, 15265, 15267, 15269)
TERMS = re.compile(
    r"StepWindow|windowSize|capacity|samplePeriod|sampleFrequency|ring|buffer|constructor|extends|super\(",
    re.I,
)


def excerpt(lines, start, end):
    lo = max(0, start - 1)
    hi = min(len(lines), end)
    return "\n".join(f"{i+1:>8}: {lines[i]}" for i in range(lo, hi))


def hasm_functions(path, wanted):
    if not path.is_file():
        raise SystemExit(f"Missing raw HBC disassembly: {path}")
    blocks = {}
    current_id = None
    current = []
    for line in path.read_text(encoding="utf-8", errors="replace").splitlines():
        match = re.match(r"=> \[Function #(\d+) ", line)
        if match:
            current_id = int(match.group(1))
            current = [line]
        elif current_id is not None:
            current.append(line)
            if line.strip() == "===============":
                if current_id in wanted:
                    blocks[current_id] = "\n".join(current)
                current_id = None
                current = []
    missing = sorted(set(wanted) - set(blocks))
    if missing:
        raise SystemExit(f"Missing expected HBC functions in {path}: {missing}")
    return blocks


def main():
    out = [
        "# StepWindow and step-filter constructor extraction",
        "",
        "Scope: Sensor Logger 1.72 only. Pseudo-source is reconstructed Hermes decompiler output, not original JavaScript.",
        "Raw HBC disassembly is included for 1.72 constructors and update methods.",
        "Pseudo-source line numbers are navigation anchors; raw HBC function IDs are bundle-specific.",
        "",
    ]
    for version, ranges in WINDOWS.items():
        path = ROOT / f"{version}-pseudo.js"
        out += [f"## Sensor Logger {version}", ""]
        if not path.is_file():
            raise SystemExit(f"Missing generated pseudo-source: {path}")
        lines = path.read_text(encoding="utf-8", errors="replace").splitlines()
        out += [f"Pseudo-source lines: {len(lines)}", ""]
        for start, end in ranges:
            out += [f"### Pseudo-source lines {start}–{end}", "", excerpt(lines, start, end), ""]
        hits = [
            i for i, line in enumerate(lines)
            if TERMS.search(line)
            and re.search(r"Original name:|windowSize|capacity|samplePeriod|sampleFrequency|StepWindow", line, re.I)
        ]
        out += [f"### Global constructor/window anchors ({len(hits)} matching lines)", ""]
        for i in hits:
            out += [excerpt(lines, max(1, i + 1 - 2), min(len(lines), i + 1 + 5)), "", "---", ""]

    hasm = hasm_functions(ROOT / "1.72.hasm", HBC_FUNCTIONS_172)
    out += ["## Sensor Logger 1.72 raw HBC functions", ""]
    for function_id in HBC_FUNCTIONS_172:
        out += [f"### Function #{function_id}", "", hasm[function_id], ""]

    target = ROOT / "stepwindow-constructor-trace.txt"
    target.write_text("\n".join(out) + "\n", encoding="utf-8")
    print(f"Wrote {target} ({target.stat().st_size} bytes)")


if __name__ == "__main__":
    main()
