#!/usr/bin/env python3
"""Verify Android 1.72 Live Activity shims and local call sites from Hermes evidence."""
from __future__ import annotations

import gzip
import re
from pathlib import Path

ROOT = Path("analysis/original-apk-1.72")
PSEUDO = ROOT / "original-app-pseudo-1.72.js.gz"
HASM = ROOT / "original-app-1.72.hasm.gz"
OUTPUT = Path("analysis/LIVE_ACTIVITY_ANDROID_1.72.md")

HEADER = re.compile(r"(?im)^=> \[([^\n]*)function #(\d+)\b[^\n]*\]")
NAMES = (
    "startRecordingActivity",
    "endRecordingActivity",
    "setRecordingActivityPaused",
    "endStaleRecordingActivities",
)
FUNCTION_IDS = (21694, 21695, 21696, 21697)
CALL_RE = re.compile(r"\b(" + "|".join(map(re.escape, NAMES)) + r")\b")


def read_gzip(path: Path) -> list[str]:
    if not path.is_file():
        raise FileNotFoundError(f"Missing evidence input: {path}")
    with gzip.open(path, "rt", encoding="utf-8", errors="replace") as stream:
        return stream.read().splitlines()


def function_blocks(text: str) -> dict[int, tuple[str, list[str]]]:
    matches = list(HEADER.finditer(text))
    blocks: dict[int, tuple[str, list[str]]] = {}
    for idx, match in enumerate(matches):
        fid = int(match.group(2))
        end = matches[idx + 1].start() if idx + 1 < len(matches) else len(text)
        lines = text[match.start():end].splitlines()
        blocks[fid] = (lines[0], lines)
    return blocks


def source_window(lines: list[str], index: int, radius: int = 7) -> str:
    lo, hi = max(0, index - radius), min(len(lines), index + radius + 1)
    return "\n".join(f"{n + 1:>8}: {lines[n]}" for n in range(lo, hi))


def main() -> None:
    pseudo_lines = read_gzip(PSEUDO)
    raw_text = "\n".join(read_gzip(HASM))
    blocks = function_blocks(raw_text)

    missing = [fid for fid in FUNCTION_IDS if fid not in blocks]
    if missing:
        raise RuntimeError(f"Missing expected Android Live Activity shim bodies: {missing}")

    verified = {}
    for fid, name in zip(FUNCTION_IDS, NAMES):
        header, lines = blocks[fid]
        instructions = [line for line in lines if re.search(r"==> [0-9a-f]{8}: <", line)]
        opcodes = [re.search(r"<([^>]+)>", line).group(1) for line in instructions]
        if opcodes != ["LoadConstUndefined", "Ret"]:
            raise RuntimeError(
                f"Expected {name} (#{fid}) to be a two-instruction no-op; got {opcodes}"
            )
        verified[name] = (header, instructions)

    definitions = {}
    hits = []
    current_marker = "(no Original name marker)"
    for index, line in enumerate(pseudo_lines):
        marker = re.search(r"Original name: ([^,}]+)", line)
        if marker:
            current_marker = marker.group(1).strip()
        for name in NAMES:
            if f"['{name}']" in line or f'["{name}"]' in line:
                definitions.setdefault(name, []).append((index, line.strip(), current_marker))
        if CALL_RE.search(line):
            hits.append((index, line.strip(), current_marker))

    context = []
    for index, line, marker in hits:
        context.append(
            f"### Pseudo-source line {index + 1} — {marker}\n\n"
            "~~~text\n"
            + source_window(pseudo_lines, index, 5)
            + "\n~~~\n"
        )

    state_hits = []
    for index, line in enumerate(pseudo_lines):
        if "getLiveActivity" in line or "setLiveActivity" in line:
            state_hits.append(f"{index + 1}: {line.strip()}")

    call_windows = []
    for fid, name in ((35908, "startRecordingActivity"), (39638, "endRecordingActivity")):
        if fid not in blocks:
            continue
        header, lines = blocks[fid]
        indices = [i for i, line in enumerate(lines) if name in line]
        for i in indices:
            lo, hi = max(0, i - 5), min(len(lines), i + 6)
            call_windows.append(
                f"### Raw HBC function #{fid} — {name}\n\n"
                "~~~text\n" + "\n".join(lines[lo:hi]) + "\n~~~\n"
            )

    # Find the module registration nearest the JS shim definitions.
    definition_line = next(
        (i for i, line in enumerate(pseudo_lines) if "Original name: startRecordingActivity" in line),
        -1,
    )
    module_context = "Module-registration marker not found near the shim definition."
    if definition_line >= 0:
        lo = max(0, definition_line - 45)
        module_context = source_window(pseudo_lines, definition_line, 18)
        for i in range(definition_line, lo - 1, -1):
            if re.search(r"=\s*3019\s*;", pseudo_lines[i]):
                module_context = source_window(pseudo_lines, i, 24)
                break

    report = [
        "# Sensor Logger Android 1.72 — Live Activity capability audit",
        "",
        "**Target:** original Android APK 1.72 only.",
        "**Method:** checked-in pseudo-source for module/export/caller navigation; raw HBC function bodies for implementation proof.",
        "**Runtime validation:** none claimed.",
        "",
        "## Result",
        "",
        "**Android implementation: NO-OP SHIMS.** The four app-facing Live Activity methods resolve to raw-HBC bodies that each contain exactly LoadConstUndefined; Ret. They do not invoke an Android notification, foreground-service, lock-screen, or native Live Activity API.",
        "",
        "The persisted liveActivity preference and its Settings row still exist. They are state/UI plumbing, not proof of an Android implementation. Its localized description refers to a lock-screen timer and Dynamic Island controls, an iOS presentation surface. Do not invent a fake Android Dynamic Island or port an unimplemented feature into the native rebuild.",
        "",
        "## Raw-HBC implementation proof",
        "",
    ]
    for name in NAMES:
        fid = FUNCTION_IDS[NAMES.index(name)]
        header, instructions = verified[name]
        report.extend([
            f"### {name}",
            "",
            f"Raw-HBC function: #{fid}.",
            f"Header: {header}",
            "",
            "~~~text",
            *instructions,
            "~~~",
            "",
        ])

    report.extend([
        "## Pseudo-source module/export wiring",
        "",
        "The following contexts are the module registration and property assignments for the JavaScript shim. Pseudo-source lines are navigational; the raw-HBC bodies above control the no-op conclusion.",
        "",
        "~~~text",
        module_context,
        "~~~",
        "",
    ])
    for name in NAMES:
        for index, line, marker in definitions.get(name, []):
            report.append(f"- Line {index + 1} ({marker}): {line}")

    report.extend([
        "",
        "## Local call-site census",
        "",
        "All pseudo-source lines matching the four public method names are retained below with their enclosing function marker.",
        "",
        *context,
        "## Preference state and UI",
        "",
        "The getter reads state.liveActivity with a clean fallback of false; the setter patches the state object. The Settings row reads that getter and invokes the setter when toggled. These are persistence/UI paths only. The runRecordingStart and toggleRecordingEnd call sites invoke separate Android shim methods, not a platform Live Activity service.",
        "",
        *state_hits[:50],
        "",
        "## Coordinator call bytecode",
        "",
        *call_windows,
        "## Rebuild decision",
        "",
        "- Do not implement Android Live Activity or imitate Dynamic Island/lock-screen controls from this setting.",
        "- Omit the inert Android toggle from the native UI, or retain it only as clearly unsupported legacy state during migration; do not present it as functional.",
        "- Keep actual Android recording notification and foreground-service behavior separate. Those are implemented by the sensor BackgroundService and are not this Live Activity API.",
        "- This closes the Android shim/static-call question. It does not claim that iOS builds use the same no-op implementation.",
        "",
    ])
    OUTPUT.write_text("\n".join(report) + "\n", encoding="utf-8")
    print(f"Wrote {OUTPUT} ({OUTPUT.stat().st_size} bytes)")


if __name__ == "__main__":
    main()
