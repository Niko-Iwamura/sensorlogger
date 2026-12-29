#!/usr/bin/env python3
"""Census every 1.72 Hermes pseudo-source beforeRemove listener and nearby save logic."""
from __future__ import annotations

import gzip
import re
from pathlib import Path

PSEUDO = Path("analysis/original-apk-1.72/original-app-pseudo-1.72.js.gz")
OUT = Path("analysis/BEFORE_REMOVE_LISTENER_CENSUS_1.72.md")

MARKER = re.compile(r"Original name: ([^,}]+)")
ACTION_TERMS = re.compile(
    r"beforeRemove|action\.type|data\.action|RESET|preventDefault|setTimeout|setState|"
    r"set[A-Z]\w+|AsyncStorage|persist|writeFile"
)


def window(lines: list[str], index: int, before: int, after: int) -> str:
    lo, hi = max(0, index - before), min(len(lines), index + after)
    return "\n".join(f"{n + 1:>8}: {lines[n]}" for n in range(lo, hi))


def nearest_function(lines: list[str], index: int, lookback: int = 1200) -> str:
    for n in range(index, max(-1, index - lookback), -1):
        m = MARKER.search(lines[n])
        if m:
            return f"{m.group(1).strip()} (source line {n + 1})"
    return "no nearby Original name marker"


def clusters(indices: list[int], gap: int = 12) -> list[list[int]]:
    groups: list[list[int]] = []
    for index in indices:
        if not groups or index - groups[-1][-1] > gap:
            groups.append([index])
        else:
            groups[-1].append(index)
    return groups


def main() -> None:
    if not PSEUDO.is_file():
        raise SystemExit(f"missing checked-in source: {PSEUDO}")
    with gzip.open(PSEUDO, "rt", encoding="utf-8", errors="replace") as stream:
        lines = stream.read().splitlines()

    hits = [i for i, line in enumerate(lines) if "beforeRemove" in line]
    if not hits:
        raise RuntimeError("No beforeRemove references found in 1.72 pseudo-source")
    groups = clusters(hits)

    report = [
        "# Sensor Logger Android 1.72 — beforeRemove listener census",
        "",
        "**Evidence:** checked-in 1.72 Hermes pseudo-source. Context windows are navigational reconstructions, not original JavaScript; they do not prove which native/stack action a physical back gesture emits.",
        "",
        f"Pseudo-source lines: {len(lines)}",
        f"Lines containing beforeRemove: {len(hits)}",
        f"Distinct source clusters: {len(groups)}",
        "",
        "## Listener/call-site inventory",
        "",
    ]

    for n, group in enumerate(groups, 1):
        first, last = group[0], group[-1]
        report.extend([
            f"### Cluster {n} — source line(s) {first + 1}–{last + 1}",
            "",
            f"Nearest function marker: {nearest_function(lines, first)}",
            "",
            "~~~text",
            window(lines, first, 18, max(28, last - first + 20)),
            "~~~",
            "",
        ])
        lo, hi = max(0, first - 12), min(len(lines), last + 100)
        nearby = [
            (i, lines[i].strip())
            for i in range(lo, hi)
            if ACTION_TERMS.search(lines[i])
        ]
        report.append("Nearby action/state/persistence lines:")
        report.extend(f"- {i + 1}: {line[:360]}" for i, line in nearby[:160])
        report.append("")

    # Expand app-owned screen handlers beyond the short census windows.
    # The framework's own beforeRemove/usePreventRemove implementation is
    # excluded from this section; only app-bundle screens are shown.
    screen_hits = [i for i in hits if i >= 1_000_000]
    report.extend([
        "## Full app-screen beforeRemove handler windows",
        "",
        f"App-level beforeRemove call sites: {len(screen_hits)}",
        "",
    ])
    for index in screen_hits:
        report.extend([
            f"### App handler — source line {index + 1}",
            "",
            f"Nearest function marker: {nearest_function(lines, index)}",
            "",
            "~~~text",
            window(lines, index, 18, 175),
            "~~~",
            "",
        ])
        nearby_markers = [
            (n, marker.group(1).strip())
            for n in range(max(0, index - 900), index + 1)
            if (marker := MARKER.search(lines[n]))
            and re.search(r"Screen|View|Editor|Settings", marker.group(1), re.I)
        ]
        report.append("Nearby screen/component markers (lookback 900 lines):")
        report.extend(f"- Line {n + 1}: {name}" for n, name in nearby_markers[-18:])
        report.append("")

    # Reconstruct each app-owned screen's component prologue through its
    # exit handler. This reveals callback props, local draft state and save
    # helpers that the short listener window alone cannot identify.
    report.extend([
        "## Screen-level prologue and beforeRemove wiring",
        "",
    ])
    screen_names = (
        "AggregationSettingsScreen",
        "ParquetSettingsScreen",
        "ExportScreen",
        "StudyMetadataView",
        "MapSelectorScreen",
        "RulesEditorScreen",
        "RuleTriggerScreen",
        "InfoEditorScreen",
    )
    for index in screen_hits:
        screen_start = None
        screen_name = None
        for n in range(index, max(-1, index - 1200), -1):
            marker = MARKER.search(lines[n])
            if marker and marker.group(1).strip() in screen_names:
                screen_start = n
                screen_name = marker.group(1).strip()
                break
        if screen_start is None:
            screen_start = max(0, index - 180)
            screen_name = "unknown-screen-component"
        report.extend([
            f"### {screen_name} — source lines {screen_start + 1}–{min(len(lines), index + 230)}",
            "",
            "~~~text",
            window(lines, screen_start, 520, index - screen_start + 230),
            "~~~",
            "",
        ])

    # Focused caller inventory for the metadata questionnaire and Markdown
    # editor. These callers supply callback props, so the screen component's
    # beforeRemove listener alone does not establish durable persistence.
    report.extend([
        "## StudyMetadataView and InfoEditorScreen caller/prop census",
        "",
    ])
    caller_terms = (
        "StudyMetadataView",
        "InfoEditorScreen",
        "Info Editor",
        "initialInfo",
        "isEditing",
    )
    for term in caller_terms:
        indices = [i for i, line in enumerate(lines) if term in line]
        report.extend([
            f"### {term}",
            "",
            f"Occurrences: {len(indices)}",
            "",
        ])
        for index in indices[:100]:
            report.extend([
                f"#### Source line {index + 1} — {nearest_function(lines, index)}",
                "",
                "~~~text",
                window(lines, index, 10, 18),
                "~~~",
                "",
            ])
        if len(indices) > 100:
            report.append(f"First 100 shown; {len(indices) - 100} further hits omitted.")
            report.append("")

    # Expand callback owners that explain what a screen's generic action/onSave
    # prop actually does. These windows are intentionally separate from the
    # beforeRemove listener itself.
    report.extend([
        "## Study metadata persistence helper and Info Editor save callers",
        "",
    ])
    focused_specs = (
        ("Study metadata persistence helper", "Original name: persistMetadata", 12, 180),
        ("QuestionnaireScreen consumer", "Original name: QuestionnaireScreen", 8, 180),
        ("Study Detail Info Editor onSave caller", "Original name: onSave", 600, 150),
    )
    for title, needle, before, after in focused_specs:
        found = [i for i, line in enumerate(lines) if needle in line]
        if title == "Study Detail Info Editor onSave caller":
            # The first Info Editor route caller is the Study Detail edit action.
            found = [i for i in found if 1150000 <= i <= 1153000]
        if not found:
            report.extend([f"### {title}", "", "No matching marker found.", ""])
            continue
        for n, index in enumerate(found[:8], 1):
            report.extend([
                f"### {title} occurrence {n} — source line {index + 1}",
                "",
                "~~~text",
                window(lines, index, before, after),
                "~~~",
                "",
            ])

    # Include the separate second Info Editor caller, whose onSave callback
    # is created inside a larger Details screen function without a stable
    # Original name marker of its own.
    for index in [i for i, line in enumerate(lines) if "initialInfo" in line and 1160000 <= i <= 1172000]:
        report.extend([
            f"### Details screen Info Editor launch/save context — source line {index + 1}",
            "",
            "~~~text",
            window(lines, index, 1100, 220),
            "~~~",
            "",
        ])
        break

    # Explicit reference census for the exported StudyMetadata.json writer,
    # its QuestionnaireScreen route and local call-site evidence. This avoids
    # mistaking an exported helper for a live recording persistence path.
    report.extend([
        "## StudyMetadata.json export/helper reference census",
        "",
    ])
    for term in ("persistMetadata", "StudyMetadata.json", "QuestionnaireScreen", "Questionnaire"):
        indices = [i for i, line in enumerate(lines) if term in line]
        report.extend([
            f"### {term}",
            "",
            f"Occurrences: {len(indices)}",
            "",
        ])
        for index in indices[:100]:
            report.extend([
                f"#### Source line {index + 1} — {nearest_function(lines, index)}",
                "",
                "~~~text",
                window(lines, index, 10, 20),
                "~~~",
                "",
            ])
        if len(indices) > 100:
            report.append(f"First 100 shown; {len(indices) - 100} further hits omitted.")
            report.append("")

    # A wider census of related route-leave methods can reveal custom back
    # paths even if they do not literally use the beforeRemove event.
    related = {
        term: [i for i, line in enumerate(lines) if term in line]
        for term in ("navigation.goBack", "navigation.pop", "navigation.dispatch", "navigation.reset")
    }
    report.extend(["## Related navigation exit API census", ""])
    for term, indices in related.items():
        report.extend([f"### {term}", "", f"Occurrences: {len(indices)}", ""])
        for index in indices[:80]:
            report.extend([
                f"#### Source line {index + 1} — {nearest_function(lines, index)}",
                "",
                "~~~text",
                window(lines, index, 5, 9),
                "~~~",
                "",
            ])
        if len(indices) > 80:
            report.append(f"First 80 shown; {len(indices) - 80} additional occurrences omitted.")
            report.append("")

    report.extend([
        "## Interpretation boundary",
        "",
        "- The inventory distinguishes app-defined beforeRemove handlers from navigation methods that may dispatch an exit action.",
        "- A handler checking action.type proves its branch condition; it does not prove which action header back, Android system back, swipe-back or parent navigation emits.",
        "- Do not classify a route's draft as saved/discarded until its handler branch and the actual incoming navigation action are both established.",
        "- Keep app-imposed product restrictions out of the rebuild regardless of what an original handler checked.",
        "",
    ])
    OUT.write_text("\n".join(report) + "\n", encoding="utf-8")
    print(f"Wrote {OUT} ({OUT.stat().st_size} bytes)")
    print(f"beforeRemove lines: {len(hits)}; clusters: {len(groups)}")


if __name__ == "__main__":
    main()
