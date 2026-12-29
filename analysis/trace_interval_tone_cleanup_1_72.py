#!/usr/bin/env python3
"""Audit original 1.72 Interval Tone timer ownership and recording-stop cleanup."""
from __future__ import annotations

import gzip
import re
from pathlib import Path

ROOT = Path("analysis/original-apk-1.72")
SOURCE = ROOT / "original-app-1.72.hasm.gz"
OUTPUT = Path("analysis/INTERVAL_TONE_STOP_CLEANUP_RAW_HBC_AUDIT_1.72.md")

FUNCTION_HEADER = re.compile(r"(?im)^=> \[([^\n]*)function #(\d+)\b[^\n]*\]")


def load_hbc() -> str:
    if not SOURCE.is_file():
        raise FileNotFoundError(f"Missing checked-in raw HBC: {SOURCE}")
    with gzip.open(SOURCE, "rt", encoding="utf-8", errors="replace") as stream:
        return stream.read()


def headers(text: str):
    return list(FUNCTION_HEADER.finditer(text))


def get_function(text: str, function_id: int) -> str:
    matches = [m for m in headers(text) if int(m.group(2)) == function_id]
    if not matches:
        raise ValueError(f"Raw HBC function #{function_id} not found")
    start = matches[0].start()
    next_header = re.search(r"(?m)^=> \[", text[matches[0].end():])
    end = matches[0].end() + next_header.start() if next_header else len(text)
    return text[start:end].rstrip()


def render_matches(text: str, terms: tuple[str, ...], radius: int = 12):
    lines = text.splitlines()
    counts = {term: 0 for term in terms}
    function_terms: dict[int, set[str]] = {}
    rendered = []
    function_id = None
    headers_by_line = []
    for line in lines:
        match = FUNCTION_HEADER.match(line)
        if match:
            function_id = int(match.group(2))
        headers_by_line.append(function_id)

    for i, line in enumerate(lines):
        found = [term for term in terms if term in line]
        if not found:
            continue
        fid = headers_by_line[i]
        for term in found:
            counts[term] += 1
            if fid is not None:
                function_terms.setdefault(fid, set()).add(term)
        lo, hi = max(0, i - radius), min(len(lines), i + radius + 1)
        rendered.append(
            f"### HBC line {i + 1} — function #{fid if fid is not None else 'unknown'} — {', '.join(found)}\n\n"
            "~~~text\n"
            + "\n".join(f"{n + 1:>8}: {lines[n]}" for n in range(lo, hi))
            + "\n~~~\n"
        )
    return rendered, counts, function_terms


def render_creator_windows(text: str, target_ids: tuple[int, ...], radius: int = 18) -> list[str]:
    """Show the exact closure/generator creation sites for lifecycle functions."""
    lines = text.splitlines()
    current_id = None
    ids_by_line = []
    for line in lines:
        match = FUNCTION_HEADER.match(line)
        if match:
            current_id = int(match.group(2))
        ids_by_line.append(current_id)

    windows = []
    for index, line in enumerate(lines):
        if not re.search(r"<CreateClosure>|<CreateGenerator>", line):
            continue
        targets = [
            target for target in target_ids
            if re.search(rf"function_id: {target}\b", line)
        ]
        if not targets:
            continue
        lo, hi = max(0, index - radius), min(len(lines), index + radius + 1)
        parent_id = ids_by_line[index]
        windows.extend([
            f"### Creator function #{parent_id} creates {', '.join(f'#{x}' for x in targets)} at HBC line {index + 1}",
            "",
            "~~~text",
            "\n".join(f"{n + 1:>8}: {lines[n]}" for n in range(lo, hi)),
            "~~~",
            "",
        ])
    return windows


def main() -> None:
    hbc = load_hbc()
    matches, counts, function_terms = render_matches(
        hbc, ("setIntervalBg", "clearIntervalBg", "Interval Tone", "playIntervalTone"), radius=10
    )

    # Reconstructed pseudo-source function indices are not assumed to be raw-HBC
    # indices. Select actual raw-HBC functions by their literal call/property
    # references, and optionally include nearby stop-chain functions only when
    # those exact headers exist in this disassembly.
    available_ids = {int(m.group(2)) for m in headers(hbc)}
    preferred_ids = (3020, 21612, 21618, 30366, 30372, 35908, 35911, 38117, 39139, 39638)
    selected_ids = sorted(function_terms)
    selected_ids = sorted(set(selected_ids) | (set(preferred_ids) & available_ids))

    sections = []
    for fid in selected_ids:
        sections += [
            f"## Raw HBC function #{fid} — {', '.join(sorted(function_terms.get(fid, set())))}",
            "",
            "~~~text",
            get_function(hbc, fid),
            "~~~",
            "",
        ]

    functions_index = [
        f"- Raw-HBC function #{fid}: {', '.join(sorted(terms))}"
        for fid, terms in sorted(function_terms.items())
    ]
    not_found = [fid for fid in preferred_ids if fid not in available_ids]
    creator_windows = render_creator_windows(hbc, (3020, 21612, 21618, 30366, 30372, 35908, 35911, 38117, 39139, 39638))

    report = [
        "# Interval Tone timer ownership and stop cleanup — raw HBC audit (Android 1.72)",
        "",
        "**Target:** original Sensor Logger Android 1.72 only.",
        "**Method:** checked-in raw Hermes disassembly; this report is generated by GitHub Actions.",
        "**Purpose:** verify how the Interval Tone token is retained, whether its cleanup callback is registered with recording stop, and whether stop reaches another clear path.",
        "",
        "## Audit scope",
        "",
        "- Recording-start generator #35908.",
        "- Recording-stop coordinator/generator chain #35911 → #38117 → #39139 → #39638.",
        "- Every raw-HBC line containing setIntervalBg, clearIntervalBg, Interval Tone, or playIntervalTone.",
        "",
        "## String-reference inventory",
        "",
        *[f"- {term}: {count} raw-HBC line(s)" for term, count in counts.items()],
        "",
        "Pseudo-source function anchors not present as raw-HBC headers (kept distinct, not assumed equivalent):",
        "",
        *[f"- pseudo-source #{fid}: no matching raw-HBC header" for fid in not_found],
        "",
        "Functions containing the searched strings:",
        "",
        *functions_index,
        "",
        "A string occurrence is not treated as a call by itself; inspect the surrounding loads, closure creation, environment copies and call opcode.",
        "",
        "## Mapped findings and evidence boundary",
        "",
        "1. Raw-HBC start generator #35908 replaces any previously held Interval Tone timer before installing a new one. At offsets 0x0968–0x0981 it checks the existing slot-77 value, loads the timer environment, obtains clearIntervalBg from slot 14, and calls it with the slot-77 token.",
        "2. The same start generator then obtains setIntervalBg from slot 14 of the timer environment, creates the periodic callback, calls setIntervalBg, and stores the returned token to slot 77 of that environment (offsets 0x0986–0x09ab).",
        "3. Raw-HBC stop generator #39638 contains a separate cleanup path. At offsets 0x035b–0x0397 it follows GetParentEnvironment/GetEnvironment, reads slot 77 from the resulting environment, obtains clearIntervalBg from slot 14, calls it with that token, and writes null back to slot 77. Therefore a stop-time clear path is present; the earlier conclusion that no stop-time clear exists is withdrawn.",
        "4. Creator evidence shows outer function #3020 creates both wrapper closures #21612 (runRecordingStart) and #21618 (toggleRecordingEnd) using the same environment register r6. The start and stop chains then diverge: #21612 → #30366 → #35908, while #21618 → #30372 → #35911 → #38117 → #39139 → #39638.",
        "",
        "**Remaining identity question: PARTIAL.** The start generator loads its timer-holder environment from its lexical-parent slot 20 and stores the new token in that environment's slot 77. The stop generator reaches its cleanup environment through a GetParentEnvironment/GetEnvironment chain and clears that environment's slot 77. The current creator and body windows prove a shared outer wrapper owner and a real stop-clear operation, but they do not prove that the start-side holder object is identical to the stop-side environment register r7. Do not claim either a confirmed missing cleanup or confirmed clearing of the same timer token. A device fixture should observe whether Interval Tone fires after stop and whether a subsequent start leaves more than one active timer.",
        "",
        "## Creator closure environments",
        "",
        "The following contexts are the actual raw-HBC CreateClosure/CreateGenerator sites for the start and stop lifecycle functions. They are included to trace shared environment ancestry; function IDs are not inferred from pseudo-source numbering.",
        "",
        *creator_windows,
        "## Full recording lifecycle functions",
        "",
        *sections,
        "## All matching raw-HBC windows",
        "",
        *matches,
    ]
    OUTPUT.write_text("\n".join(report) + "\n", encoding="utf-8")
    print(f"Wrote {OUTPUT} ({OUTPUT.stat().st_size} bytes)")


if __name__ == "__main__":
    main()
