#!/usr/bin/env python3
"""Compare reconstructed Sensor Zoo algorithm code windows across APK bundles.

The inputs are Hermes decompiler pseudo-source files, not original JS source.
The normalizer removes generated source-line numbers, register identifiers,
and decompiler-generated control-flow labels. Numeric constants and executable
operations remain in the comparison.
"""

from __future__ import annotations

import argparse
import difflib
import re
import sys
from pathlib import Path

RANGES = (
    ("ComplementaryFilter", (663048, 663313), (663646, 663911)),
    ("MadgwickFilter", (663314, 663920), (663912, 664518)),
    ("MahonyFilter", (663921, 664729), (664519, 665327)),
    ("EKFFilter", (664730, 665770), (665328, 666368)),
    ("VQFFilter", (665771, 667977), (666369, 668575)),
    ("AdaptiveStepCounter", (667978, 668174), (668576, 668772)),
    ("WindowedPeakStepCounter", (668175, 668385), (668773, 668983)),
    ("TiltCompensatedCompass", (668386, 668919), (668984, 669517)),
)


def normalize(lines: list[str], start: int, end: int) -> list[str]:
    if start < 1 or end < start or end > len(lines):
        raise ValueError(f"invalid line range {start}..{end} for {len(lines)} lines")

    output: list[str] = []
    for line in lines[start - 1 : end]:
        line = re.sub(r"^\s*\d+:\s*", "", line)
        line = re.sub(r"_fun\d+", "_fun", line)
        line = re.sub(r"_ip\s*=\s*\d+", "_ip = TARGET", line)
        line = re.sub(r"^\s*case\s+\d+:", "case TARGET:", line)
        line = re.sub(r"\br\d+\b", "rX", line)
        line = line.strip()
        if line:
            output.append(line)
    return output


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("pseudo_171", type=Path)
    parser.add_argument("pseudo_172", type=Path)
    parser.add_argument("--show-diff", action="store_true")
    parser.add_argument("--minimum-ratio", type=float, default=0.98)
    args = parser.parse_args()

    try:
        lines171 = args.pseudo_171.read_text(encoding="utf-8", errors="replace").splitlines()
        lines172 = args.pseudo_172.read_text(encoding="utf-8", errors="replace").splitlines()
        failed = False

        print("| Class | 1.71 lines | 1.72 lines | Normalized similarity |")
        print("|---|---:|---:|---:|")
        for name, range171, range172 in RANGES:
            a = normalize(lines171, *range171)
            b = normalize(lines172, *range172)
            matcher = difflib.SequenceMatcher(a=a, b=b, autojunk=False)
            ratio = matcher.ratio()
            print(
                f"| {name} | {range171[0]}–{range171[1]} | "
                f"{range172[0]}–{range172[1]} | {ratio:.4%} |"
            )
            if ratio < args.minimum_ratio:
                failed = True
            if args.show_diff and ratio < 1.0:
                for tag, i1, i2, j1, j2 in matcher.get_opcodes():
                    if tag != "equal":
                        print(f"\n### {name}: {tag}")
                        print("1.71:", *a[i1:i2], sep="\n  ")
                        print("1.72:", *b[j1:j2], sep="\n  ")

        if failed:
            print(
                f"At least one normalized window is below "
                f"{args.minimum_ratio:.2%}. Review differences before claiming parity.",
                file=sys.stderr,
            )
            return 1
        print(
            "\nAll algorithm windows passed the normalized similarity threshold. "
            "This is a static pseudo-source comparison, not runtime equivalence."
        )
        return 0
    except (OSError, ValueError) as exc:
        print(f"comparison failed: {exc}", file=sys.stderr)
        return 2


if __name__ == "__main__":
    raise SystemExit(main())
