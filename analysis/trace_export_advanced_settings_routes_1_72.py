#!/usr/bin/env python3
"""Extract the 1.72 ExportScreen advanced-settings route/caller evidence."""
from __future__ import annotations

import gzip
import re
from pathlib import Path

PSEUDO = Path("analysis/original-apk-1.72/original-app-pseudo-1.72.js.gz")
OUT = Path("analysis/EXPORT_ADVANCED_SETTINGS_ROUTE_CALLERS_1.72.md")

MARKERS = (
    "Original name: ExportScreen",
    "Original name: AggregationSettingsScreen",
    "Original name: ParquetSettingsScreen",
)
TERMS = (
    "AggregationSettings",
    "ParquetSettings",
    "Aggregation Settings",
    "Parquet Settings",
    "AGGREGATION_OPTION",
    "PARQUET_FORMAT",
)
NAV_RE = re.compile(
    r"\.(?:navigate|push|replace|reset|dispatch|goBack|pop)\b|"
    r"\b(?:navigate|push|replace|reset|dispatch)\s*\("
)


def window(lines: list[str], index: int, before: int, after: int) -> str:
    lo, hi = max(0, index - before), min(len(lines), index + after)
    return "\n".join(f"{n + 1:>8}: {lines[n]}" for n in range(lo, hi))


def nearby_marker(lines: list[str], index: int, lookback: int = 180) -> str:
    for n in range(index, max(-1, index - lookback), -1):
        m = re.search(r"Original name: ([^,}]+)", lines[n])
        if m:
            return f"{m.group(1).strip()} (line {n + 1})"
    return "no nearby function marker"


def main() -> None:
    if not PSEUDO.is_file():
        raise SystemExit(f"missing checked-in 1.72 pseudo-source: {PSEUDO}")
    with gzip.open(PSEUDO, "rt", encoding="utf-8", errors="replace") as stream:
        lines = stream.read().splitlines()

    hits_by_marker = {
        marker: [i for i, line in enumerate(lines) if marker in line]
        for marker in MARKERS
    }
    export_hits = hits_by_marker[MARKERS[0]]
    if not export_hits:
        raise RuntimeError("No 1.72 ExportScreen function marker was found")

    report = [
        "# Sensor Logger Android 1.72 — Export advanced-settings route/caller audit",
        "",
        "**Evidence:** checked-in 1.72 Hermes pseudo-source. The pseudo-source is reconstructed output; it is navigational evidence, not original JavaScript. This audit does not claim a device navigation test.",
        "",
        f"Pseudo-source lines: {len(lines)}",
        "",
        "## Function marker inventory",
        "",
    ]
    for marker, hits in hits_by_marker.items():
        report.append(f"- {marker}: " + (", ".join(str(i + 1) for i in hits) if hits else "not found"))
    report.append("")

    for n, index in enumerate(export_hits[:3], 1):
        report.extend([
            f"## ExportScreen occurrence {n} — source line {index + 1}",
            "",
            "~~~text",
            window(lines, index, 18, 2200),
            "~~~",
            "",
        ])

    # Locate ExportScreen's own module initializer and its imported component
    # bindings. The registration of the next module is not its dependency table.
    report.extend(["## ExportScreen enclosing module initializer", ""])
    prelude_start = max(0, export_hits[0] - 6500)
    prelude = lines[prelude_start:export_hits[0] + 60]
    module_ids = [
        (n + prelude_start, line.strip())
        for n, line in enumerate(prelude)
        if re.search(r"r7 = 2920;|r7 = 2921;|r7 = 2922;", line)
    ]
    report.append(f"Scanned source lines {prelude_start + 1}–{export_hits[0] + 60}.")
    report.append("Module registration ID candidates in this window:")
    report.extend(f"- Line {n + 1}: {line}" for n, line in module_ids)
    report.append("")
    marker_lines = [
        (n + prelude_start, line.strip())
        for n, line in enumerate(prelude)
        if "Original name:" in line
    ]
    report.append("Function markers in the enclosing initializer:")
    report.extend(f"- Line {n + 1}: {line[:260]}" for n, line in marker_lines[-180:])
    report.append("")
    report.extend([
        "### Complete prelude / dependency registration context",
        "",
        "~~~text",
        window(lines, export_hits[0], 6500, 60),
        "~~~",
        "",
    ])

    # Include the nearby component module definitions to locate a helper
    # consuming the screen/navigation props passed by ExportScreen.
    report.extend(["## Nearby imported component module definitions", ""])
    for module_id in (2920, 2921, 2922):
        found = [
            i for i, line in enumerate(lines)
            if re.search(rf"r7 = {module_id};", line)
        ]
        for n, index in enumerate(found[:6], 1):
            report.extend([
                f"### Module ID {module_id}, occurrence {n}, source line {index + 1}",
                "",
                "~~~text",
                window(lines, index, 10, 800),
                "~~~",
                "",
            ])

    # Route-name / option producer census with enclosing component markers.
    report.extend(["## Global route and option-name census", ""])
    for term in TERMS:
        found = [i for i, line in enumerate(lines) if term.casefold() in line.casefold()]
        report.extend([f"### {term}", "", f"Occurrences: {len(found)}", ""])
        for index in found[:100]:
            report.extend([
                f"#### Source line {index + 1} — {nearby_marker(lines, index)}",
                "",
                "~~~text",
                window(lines, index, 5, 9),
                "~~~",
                "",
            ])
        if len(found) > 100:
            report.append(f"First 100 shown; {len(found) - 100} further hits omitted.")
            report.append("")

    # Show every navigation API line inside the main ExportScreen component body.
    report.extend(["## Navigation API calls inside ExportScreen", ""])
    start = export_hits[0]
    end = min(len(lines), start + 5000)
    nav_hits = [i for i in range(start, end) if NAV_RE.search(lines[i])]
    report.append(f"Scanned source lines {start + 1}–{end}; found {len(nav_hits)} navigation-like call lines.")
    report.append("")
    for index in nav_hits[:160]:
        report.extend([
            f"### Source line {index + 1}",
            "",
            "~~~text",
            window(lines, index, 7, 11),
            "~~~",
            "",
        ])
    if len(nav_hits) > 160:
        report.append(f"First 160 shown; {len(nav_hits) - 160} further lines omitted.")
        report.append("")

    # Focus on calls containing route/format tokens even if the decompiler
    # did not reconstruct their surrounding API name as a literal call.
    report.extend(["## Focused child-route and option references in ExportScreen", ""])
    focused = []
    rx = re.compile(r"Aggregation|Parquet|aggregation|parquet|AGGREGATION_OPTION|PARQUET_FORMAT")
    for i in range(start, end):
        if rx.search(lines[i]):
            focused.append(i)
    report.append(f"Found {len(focused)} matching source lines in the ExportScreen window.")
    report.append("")
    for index in focused[:180]:
        report.extend([
            f"### Source line {index + 1}",
            "",
            "~~~text",
            window(lines, index, 5, 9),
            "~~~",
            "",
        ])
    if len(focused) > 180:
        report.append(f"First 180 shown; {len(focused) - 180} further lines omitted.")
        report.append("")

    report.extend([
        "## Interpretation boundary",
        "",
        "- A child component marker/export is not itself proof that ExportScreen navigates to it.",
        "- A format option naming an advanced screen is not proof of the route action emitted on selection.",
        "- A navigate/push call must be tied to the exact route string and action type before concluding the beforeRemove save branch.",
        "- If the ExportScreen call graph does not contain a route action, keep the exact child-return action runtime-open; do not infer POP merely because the UI has a back button.",
        "",
    ])
    OUT.write_text("\n".join(report) + "\n", encoding="utf-8")
    print(f"Wrote {OUT} ({OUT.stat().st_size} bytes)")
    print(f"ExportScreen markers: {len(export_hits)}; navigation calls: {len(nav_hits)}; focused caller lines: {len(focused)}")


if __name__ == "__main__":
    main()
