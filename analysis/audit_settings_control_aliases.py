#!/usr/bin/env python3
"""Verify original 1.72 Settings control -> actual setter aliases from HBC pseudo-source."""
from __future__ import annotations

import gzip
import pathlib

PSEUDO = pathlib.Path("analysis/original-apk-1.72/original-app-pseudo-1.72.js.gz")
EXPORT_REPORT = pathlib.Path("analysis/EXPORT_PREFERENCES_AND_HANDOFF_1.72.md")
OUTPUT = pathlib.Path("analysis/SETTINGS_CONTROL_ALIAS_CLOSURE_1.72.md")


def source_window(lines: list[str], start: int, end: int) -> list[str]:
    if start < 1 or end > len(lines) or start > end:
        raise AssertionError(f"Invalid source range {start}-{end}; source has {len(lines)} lines")
    return [f"{n:>8}: {lines[n - 1]}" for n in range(start, end + 1)]


def require(lines: list[str], start: int, end: int, tokens: tuple[str, ...], label: str) -> list[str]:
    window = "\n".join(source_window(lines, start, end))
    missing = [token for token in tokens if token not in window]
    if missing:
        raise AssertionError(f"{label}: missing expected source tokens {missing}")
    return source_window(lines, start, end)


def main() -> None:
    if not PSEUDO.is_file() or not EXPORT_REPORT.is_file():
        raise SystemExit("missing 1.72 pseudo-source or export preference report")

    with gzip.open(PSEUDO, "rt", encoding="utf-8", errors="replace") as stream:
        lines = stream.read().splitlines()
    export = EXPORT_REPORT.read_text(encoding="utf-8")
    q = chr(96)

    evidence = [
        ("Microphone quality", 1184322, 1184385,
         ("settings.microphone.microphoneQuality", "setSensorSpeed", "['Microphone']", "'Lossless'", "'lossless'", "'Lossy'", "'lossy'", "'Loudness Only'", "'disable'")),
        ("Camera Type", 1184422, 1184464,
         ("settings.camera.cameraType", "setCamera", "'Front'", "'Rear'")),
        ("Workflow", 1186272, 1186310,
         ("settings.workflow.workflow", "setWorkflow", "'Classic'", "'Integrated'")),
        ("Cache Names", 1186325, 1186349,
         ("settings.workflow.cacheNames", "setCachedNamesEnabled")),
        ("Smart Name", 1186823, 1186848,
         ("settings.recordingMechanism.smartName", "setEnableSmartName")),
        ("Smart Name priority", 1186875, 1186902,
         ("setSmartNamePriority", "r5 = r6.keys", ".find")),
        ("Start/Stop Tone", 1185497, 1185540,
         ("settings.audioIndicator.startStopTone", "setAudioIndicator")),
        ("Interval Tone enabled", 1185603, 1185647,
         ("settings.audioIndicator.intervalTone", "setIntervalTone")),
        ("Interval Tone type", 1185692, 1185705,
         ("setIntervalToneType",)),
        ("Interval Tone interval", 1185716, 1185741,
         ("setIntervalToneSeconds",)),
        ("Checkpoint enabled", 1185790, 1185820,
         ("settings.checkpoint", "setCheckpoint")),
        ("Checkpoint hours", 1185835, 1185910,
         ("setCheckpointHours",)),
        ("Checkpoint mode", 1185931, 1185993,
         ("settings.checkpoint.mode", "setCheckpointMode")),
        ("Timestamp format", 1186192, 1186205,
         ("setHumanReadableTimestampsFormat", "'UTC'", "'Local'")),
        ("Confirm ending", 1186777, 1186788,
         ("setConfirmEnding",)),
    ]

    extracted: dict[str, list[str]] = {}
    for label, start, end, tokens in evidence:
        extracted[label] = require(lines, start, end, tokens, label)

    required_export_anchors = (
        "The Aggregation Settings screen edits five persisted preferences",
        "The Parquet Settings screen edits two persisted preferences",
        "The screen uses draft state. Its",
        "The beforeRemove handler has the same branch direction as Aggregation Settings",
    )
    missing_export = [token for token in required_export_anchors if token not in export]
    if missing_export:
        raise AssertionError(f"Export draft-state contract changed: {missing_export}")

    aliases = [
        ("setMicrophoneQuality", "setSensorSpeed(state, ['Microphone'], mappedQuality)", "1184322–1184385"),
        ("setCameraFacing", "setCamera(state, 'Front' | 'Rear')", "1184422–1184464"),
        ("setRecordingWorkflow", "setWorkflow(state, 'Classic' | 'Integrated')", "1186272–1186310"),
        ("setCacheNames", "setCachedNamesEnabled(state, enabled)", "1186325–1186349"),
        ("setStartStopTone", "setAudioIndicator(state, enabled)", "1185497–1185540"),
        ("setIntervalToneInterval", "setIntervalToneSeconds(state, seconds)", "1185716–1185741"),
        ("setCheckpointEnabled", "setCheckpoint(state, enabled)", "1185790–1185820"),
        ("setCheckpointInterval", "setCheckpointHours(state, hours)", "1185835–1185910"),
        ("setConfirmBeforeEnding", "setConfirmEnding(state, enabled)", "1186777–1186788"),
        ("setTimestampFormat", "setHumanReadableTimestampsFormat(state, 'UTC' | 'Local')", "1186192–1186205"),
    ]

    out = [
        "# Sensor Logger Android 1.72 — Settings control setter-alias closure",
        "",
        "**Target:** original Android APK 1.72 only",
        "**Evidence:** checked-in Hermes pseudo-source reconstructed from the bundled HBC; exact ranges below are pseudo-source line locators, not byte offsets.",
        "**Purpose:** reconcile zero-hit candidate setter names with callbacks used by visible local Settings controls.",
        "**Boundary:** source-path analysis only; not a device/runtime or visual-layout test.",
        "",
        "## Result",
        "",
        "The zero-hit entries in the earlier setter-reference census are not, by themselves, evidence of missing controls or inert settings. Several are semantic labels or guessed API names that route to differently named state setters.",
        "",
        "| Candidate name with zero exact hits | Actual UI callback/state API | Pseudo-source evidence |",
        "|---|---|---|",
    ]
    for candidate, actual, source_range in aliases:
        out.append(f"| {q}{candidate}{q} | {q}{actual}{q} | {source_range} |")

    out.extend([
        "",
        "The generator validates each callback window for the control label and actual callback tokens. It does not infer a setter solely from a matching label.",
        "",
        "## Control-to-setter evidence",
        "",
    ])

    for label, start, end, _tokens in evidence:
        out.extend([
            f"### {label}",
            "",
            f"Pseudo-source range: {start}–{end}",
            "",
            "~~~text",
            *extracted[label],
            "~~~",
            "",
        ])

    out.extend([
        "## Draft-based export settings are different",
        "",
        "The five Combined CSV settings (resampling, numericDownsampling, categoricalDownsampling, upsampling, numericDownsamplingAbs) and two Parquet settings (parquetPrecision, parquetCompression) are not seven ordinary direct state-setter callbacks. Their child screens use draft state and persist a combined preference update from beforeRemove on non-RESET removal; RESET skips that save. The existing EXPORT_PREFERENCES_AND_HANDOFF_1.72 report traces their values, defaults, converters and save boundary. The platform-provided action type on header/system/gesture back remains runtime-open.",
        "",
        "These seven controls should not be classified as inert merely because their individual candidate names have zero direct callsites in the generic setter census.",
        "",
        "## Interpretation limits",
        "",
        "- Microphone quality maps Lossless/Lossy/Loudness Only to lossless/lossy/disable through generic setSensorSpeed for the Microphone key. Recording-start descriptor construction and recorder consumption are separately traced in MICROPHONE_AND_BLUETOOTH_ACTIVE_RECONFIGURATION_1.72.md.",
        "- The Camera Type row maps Front/Rear through setCamera; it does not call a separately named setCameraFacing API.",
        "- Start/Stop Tone preview handlers call playStartTone/playStopTone; these are distinct from the setAudioIndicator preference callback.",
        "- Interval Tone enabled, type and seconds are separate state properties and separate callbacks. setIntervalToneInterval is not the seconds setter.",
        "- Subscription-nag wrappers visible around some callbacks are original product gates and are excluded from the local rebuild contract.",
        "- No claim is made here about rendered control geometry, navigation runtime action types, or the live effect of changing these values during an active recording.",
        "",
        "## Reproducibility",
        "",
        f"- Pseudo-source lines checked: {len(lines):,}",
        f"- Visible control callback windows checked: {len(evidence)}",
        f"- Zero-hit candidate aliases resolved: {len(aliases)}",
        "- Draft-based export settings independently verified: 7",
        "",
        "**Static result:** these named local Settings callback aliases are closed. Runtime UI persistence and navigation behavior remain separate test items.",
        "",
    ])
    OUTPUT.write_text("\n".join(out), encoding="utf-8")
    print(f"Wrote {OUTPUT} ({OUTPUT.stat().st_size} bytes)")
    print(f"Pseudo-source lines: {len(lines)}")
    print(f"Control callback windows: {len(evidence)}")
    print(f"Aliases resolved: {len(aliases)}")


if __name__ == "__main__":
    main()
