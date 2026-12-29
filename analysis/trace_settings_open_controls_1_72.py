#!/usr/bin/env python3
"""Reproduce the remaining focused Settings-control traces for Android 1.72.

This is static evidence extraction only. It does not claim Android device/runtime
validation and deliberately keeps app-level product limits out of rebuild policy.
"""
from __future__ import annotations

import gzip
from pathlib import Path

ROOT = Path("analysis")
PSEUDO = ROOT / "original-apk-1.72" / "original-app-pseudo-1.72.js.gz"
OUTPUT = ROOT / "OPEN_SETTINGS_CONTROLS_STATIC_TRACE_1.72.md"

WINDOWS = [
    (572700, 572875, "LocationNavigation and LocationPrewarm getter/setter definitions"),
    (572950, 573025, "Annotation Presets getter default and persisted-state setter"),
    (1176100, 1176470, "OrderAnnotations component, row handlers, drag completion, and adjacent sampling component"),
    (1181670, 1181765, "Settings component getter reads and captured local-setting values"),
    (1182160, 1182435, "Annotation Presets screen, Add dialog, persistence setter, and app-level add gate"),
    (1184200, 1184320, "Location Prewarm Settings row and its feature-flag gate"),
    (1441600, 1441700, "Logger recording-start LocationNavigation read and subsequent descriptor construction"),
    (1447225, 1447580, "Logger focus-bound Location Prewarm effect, permission check, watcher callback, and cleanup"),
]

IDENTIFIERS = (
    "getLocationNavigation",
    "setLocationNavigation",
    "getLocationPrewarm",
    "setLocationPrewarm",
    "getAnnotationPresets",
    "setAnnotationPresets",
    "OrderAnnotations",
    "onDragEnd",
)


def load_lines() -> list[str]:
    if not PSEUDO.is_file():
        raise SystemExit(f"Missing original 1.72 pseudo-source: {PSEUDO}")
    with gzip.open(PSEUDO, "rt", encoding="utf-8", errors="replace") as stream:
        return stream.read().splitlines()


def main() -> None:
    lines = load_lines()
    report: list[str] = [
        "# Remaining Settings controls — static trace (Android 1.72)",
        "",
        "**Scope:** original Sensor Logger Android 1.72 only.",
        "",
        "**Evidence boundary:** this report extracts reconstructed Hermes pseudo-source. It establishes static source paths, not device behavior. Pseudo-source line labels are navigation locators, not byte offsets or original JavaScript.",
        "",
        f"- Input: {PSEUDO.as_posix()}",
        f"- Pseudo-source lines: {len(lines):,}",
        "",
        "## 1. Targeted source windows",
        "",
    ]

    for start, end, label in WINDOWS:
        if start > len(lines):
            report += [f"### {label}", "", f"Requested range {start:,}–{end:,} is beyond the available source ({len(lines):,} lines).", ""]
            continue
        report += [
            f"### {label} — pseudo-source {start:,}–{min(end, len(lines)):,}",
            "",
            "~~~text",
        ]
        for index in range(start - 1, min(end, len(lines))):
            report.append(f"{index + 1:>9}: {lines[index].rstrip()}")
        report += ["~~~", ""]

    report += [
        "## 2. Static source-to-effect conclusions",
        "",
        "### ST-05 — Location Prewarm and LocationNavigation",
        "",
        "- Location Prewarm defaults to false. Its Settings row is rendered only when the original app prewarm feature flag is unlocked; that product gate is not a rebuild requirement.",
        "- LoggerScreen effect dependencies include the Prewarm value, Location sensor enabled state, screen focus, and one additional captured guard. It starts only when Prewarm and Location are enabled, the screen is focused, and the guard permits it.",
        "- The async path calls getForegroundPermissionsAsync() and starts watchPositionAsync() only when permission status is granted. No permission-request API is called by this path.",
        "- The watcher uses High accuracy, timeInterval 1000 ms, and distanceInterval 0. Its callback reads reported accuracy and updates the displayed prewarming accuracy.",
        "- Cleanup marks the effect inactive and removes the captured location subscription. The watcher is separate from the native recording Location provider and does not establish a change to recording sample cadence.",
        "- getLocationNavigation defaults to false. The whole-bundle census below finds only its definition/registration, one Settings-component getter read whose result is overwritten immediately, and one Logger-start read whose result is overwritten before subsequent descriptor handling. setLocationNavigation has no recovered callsite beyond its definition/registration. No visible local Settings row or effective local consumer is recovered. Classify it as inert legacy/compatibility state, not an active Android feature.",
        "",
        "### ST-06 — Annotation Presets reorder/delete",
        "",
        "- OrderAnnotations reads persisted preset strings, maps them to draggable row objects, and enables dragging only outside Study mode.",
        "- onDragEnd maps the reordered rows back to strings and calls setAnnotationPresets(stateUpdater, strings). This is the exact persisted-state setter, not merely a local component-state change.",
        "- The delete icon opens a confirmation alert with Cancel and Delete actions. Cancel performs no state mutation. Confirm filters the selected name from the current list and calls the same setAnnotationPresets helper.",
        "- The getter returns the default two presets only when the stored value is null/missing. Deleting the final preset therefore stores and preserves an empty array; it does not restore defaults.",
        "- The Add flow is separate. Its duplicate/length checks and original three-preset product cap do not limit reorder/delete semantics and must not be copied into the rebuild.",
        "",
        "## 3. Whole-bundle identifier census",
        "",
        "The following counts include function declarations, property registration, and callsites. Use the source windows above to distinguish those roles; a getter/setter definition alone is not evidence of a UI control or a live consumer.",
        "",
        "| Identifier | Occurrences | Pseudo-source lines |",
        "|---|---:|---|",
    ]
    for identifier in IDENTIFIERS:
        hits = [i + 1 for i, line in enumerate(lines) if identifier in line]
        report.append(
            f"| {identifier} | {len(hits)} | "
            + (", ".join(str(n) for n in hits) if hits else "None")
            + " |"
        )

    report += [
        "",
        "## 4. Interpretation guardrails",
        "",
        "- Location Prewarm is a separate Settings preference and LoggerScreen focus effect. Do not equate its watcher with the recording Location provider or claim it changes recording cadence without a traced consumer.",
        "- LocationNavigation must be classified from the full getter/setter/consumer census, not from its preference name or the presence of a clean-install default.",
        "- Annotation Presets reorder/delete completion requires joining the OrderAnnotations callbacks to the exact persisted-state setter. The Add flow is separate and must not be used as evidence for reorder/delete.",
        "- Original subscription/quota/preset caps are product restrictions and are not rebuild requirements.",
        "",
        "## 5. Runtime boundary",
        "",
        "Permission prompts, actual foreground watcher delivery, accuracy updates, effect timing during route transitions, drag gestures, delete confirmation behavior, and persisted-state behavior on device remain runtime questions unless a separate recorded fixture establishes them.",
        "",
    ]

    OUTPUT.write_text("\n".join(report), encoding="utf-8")
    print(
        f"Wrote {OUTPUT}: {len(report):,} report lines; "
        f"scanned {len(lines):,} pseudo-source lines."
    )


if __name__ == "__main__":
    main()
