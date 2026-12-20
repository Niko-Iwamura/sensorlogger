#!/usr/bin/env python3
"""Compare legacy native export Smali helpers between the Sensor Logger 1.71 and 1.72 base APKs."""
from __future__ import annotations

import difflib
import re
from pathlib import Path

ROOT_171 = Path("work/full-smali")
ROOT_172 = Path("work/full-smali-1.72")
TRACE_171 = Path("analysis/original-apk-1.71/native-export-smali-trace.txt")
TRACE_172 = Path("analysis/original-apk-1.72/native-export-smali-trace.txt")
DIFF_OUT = Path("analysis/original-apk-1.72/legacy-export-smali-diff.md")

CLASS_HEADING = re.compile(r"^### ((?:smali|smali_classes\d+)/[^:]+\.smali):", re.M)


def class_descriptor(path: Path) -> str | None:
    try:
        for line in path.read_text(encoding="utf-8", errors="replace").splitlines()[:20]:
            match = re.match(r"^\.class\s+.*?\s+(L[^;]+;)", line)
            if match:
                return match.group(1)
    except OSError:
        return None
    return None


def normalize(lines: list[str]) -> list[str]:
    """Ignore R8 source-map and debug line-number noise, not executable instructions."""
    return [
        line.rstrip()
        for line in lines
        if not re.match(r"^\s*\.source\s+", line)
        and not re.match(r"^\s*\.line\s+\d+\s*$", line)
    ]


def main() -> None:
    if not TRACE_171.is_file() or not ROOT_171.is_dir() or not ROOT_172.is_dir():
        raise SystemExit("missing 1.71 trace or one of the decoded Smali trees")

    target_paths = sorted(set(CLASS_HEADING.findall(
        TRACE_171.read_text(encoding="utf-8", errors="replace")
    )))

    by_descriptor_171: dict[str, Path] = {}
    for path in ROOT_171.rglob("*.smali"):
        descriptor = class_descriptor(path)
        if descriptor:
            by_descriptor_171[descriptor] = path

    by_descriptor_172: dict[str, Path] = {}
    for path in ROOT_172.rglob("*.smali"):
        descriptor = class_descriptor(path)
        if descriptor:
            by_descriptor_172[descriptor] = path

    targets: list[tuple[str, str, Path | None, Path | None]] = []
    for relative in target_paths:
        old_path = ROOT_171 / relative
        descriptor = class_descriptor(old_path) if old_path.is_file() else None
        new_path = by_descriptor_172.get(descriptor) if descriptor else None
        targets.append((
            relative,
            descriptor or "(descriptor unavailable)",
            old_path if old_path.is_file() else None,
            new_path,
        ))

    # Include the Parquet Java bridge as a deliberate 1.72-only export addition.
    parquet_descriptor = "Lcom/reactlibrary/ParquetExporter;"
    parquet_path = by_descriptor_172.get(parquet_descriptor)
    if parquet_path:
        targets.append(("1.72-only ParquetExporter", parquet_descriptor, None, parquet_path))

    report = [
        "# Legacy export Smali comparison — Sensor Logger 1.71 vs 1.72",
        "",
        "Generated from fully decoded base APK Smali trees.",
        "Normalization removes .source and .line metadata only; executable instructions, method descriptors, constants and branch structure are retained.",
        "",
        f"1.71 decoded classes: {len(by_descriptor_171)}",
        f"1.72 decoded classes: {len(by_descriptor_172)}",
        f"1.71 export trace class paths: {len(target_paths)}",
        "",
        "| 1.71 trace class path | Descriptor | 1.72 result |",
        "|---|---|---|",
    ]

    full_trace = [
        "# Sensor Logger 1.72 native export Smali trace",
        "",
        "Classes are selected by descriptors referenced from the 1.71 native export trace, plus the 1.72 Parquet bridge.",
        "Each class body is copied from the decoded 1.72 base APK. This is Smali, not original Java/Kotlin source.",
        "",
    ]

    summaries: list[tuple[str, list[str]]] = []
    counts = {"identical": 0, "changed": 0, "missing": 0, "added": 0}
    seen_172: set[Path] = set()
    for relative, descriptor, old_path, new_path in targets:
        if old_path is None:
            status = "1.72-only addition"
            counts["added"] += 1
        elif new_path is None:
            status = "not found by descriptor"
            counts["missing"] += 1
        else:
            old_lines = normalize(old_path.read_text(encoding="utf-8", errors="replace").splitlines())
            new_lines = normalize(new_path.read_text(encoding="utf-8", errors="replace").splitlines())
            if old_lines == new_lines:
                status = "identical (after debug-metadata normalization)"
                counts["identical"] += 1
            else:
                status = "executable/class body differs"
                counts["changed"] += 1
                diff_lines = list(difflib.unified_diff(
                    old_lines,
                    new_lines,
                    fromfile=f"1.71/{relative}",
                    tofile=f"1.72/{new_path.relative_to(ROOT_172)}",
                    lineterm="",
                ))
                summaries.append((relative, diff_lines))
        report.append(f"| {relative} | {descriptor} | {status} |")

        if new_path and new_path not in seen_172:
            seen_172.add(new_path)
            new_text = new_path.read_text(encoding="utf-8", errors="replace").rstrip()
            full_trace += [
                f"## {new_path.relative_to(ROOT_172)}",
                "",
                "~~~smali",
                new_text,
                "~~~",
                "",
            ]

    report += [
        "",
        "## Summary",
        "",
        f"- Identical: {counts['identical']}",
        f"- Changed: {counts['changed']}",
        f"- Missing by descriptor: {counts['missing']}",
        f"- 1.72-only additions included: {counts['added']}",
        "",
        "## Executable diffs",
        "",
        "Only changed classes are included below. A missing descriptor is not automatically proof of deletion; R8 may have moved or renamed the class.",
        "",
    ]
    for relative, diff_lines in summaries:
        report += [
            f"### {relative}",
            "",
            "~~~diff",
            *diff_lines,
            "~~~",
            "",
        ]

    TRACE_172.parent.mkdir(parents=True, exist_ok=True)
    TRACE_172.write_text("\n".join(full_trace) + "\n", encoding="utf-8")
    DIFF_OUT.write_text("\n".join(report) + "\n", encoding="utf-8")
    print(f"Wrote {TRACE_172} ({TRACE_172.stat().st_size} bytes)")
    print(f"Wrote {DIFF_OUT} ({DIFF_OUT.stat().st_size} bytes)")
    print(counts)


if __name__ == "__main__":
    main()
