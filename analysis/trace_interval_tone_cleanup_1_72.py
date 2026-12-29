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

    # Assert the exact slot-77 holder chain, not merely matching slot numbers.
    raw = {fid: get_function(hbc, fid) for fid in preferred_ids if fid in available_ids}
    required = {
        3020: (
            r"<CreateClosure>: <Reg8: 7, Reg8: 6, function_id: 21612>",
            r"<CreateClosure>: <Reg8: 7, Reg8: 6, function_id: 21618>",
        ),
        35908: (
            r"<GetParentEnvironment>: <Reg8: 48, UInt8: 1>",
            r"<StoreToEnvironment>: <Reg8: 1, UInt8: 20, Reg8: 48>",
            r"<CreateEnvironment>: <Reg8: 66, Reg8: 48, UInt32: 77>",
            r"<StoreToEnvironment>: <Reg8: 1, UInt8: 19, Reg8: 66>",
            r"<StoreToEnvironment>: <Reg8: 59, UInt8: 77, Reg8: 58>",
        ),
        35911: (
            r"<GetParentEnvironment>: <Reg8: 7, UInt8: 1>",
            r"<CreateEnvironment>: <Reg8: 5, Reg8: 7, UInt32: 7>",
            r"<CreateClosure>: <Reg8: 5, Reg8: 5, function_id: 38117>",
        ),
        38117: (
            r"<GetParentEnvironment>: <Reg8: 1, UInt8: 0>",
            r"<CreateClosure>: <Reg8: 2, Reg8: 1, function_id: 39139>",
        ),
        39139: (
            r"<CreateFunctionEnvironment>: <Reg8: 1, UInt8: 7>",
            r"<CreateGenerator>: <Reg8: 1, Reg8: 1, function_id: 39638>",
        ),
        39638: (
            r"<GetParentEnvironment>: <Reg8: 8, UInt8: 1>",
            r"<GetEnvironment>: <Reg8: 7, Reg8: 8, UInt8: 1>",
            r"<LoadFromEnvironment>: <Reg8: 9, Reg8: 7, UInt8: 77>",
            r"<LoadFromEnvironment>: <Reg8: 9, Reg8: 7, UInt8: 14>",
            r"<StoreNPToEnvironment>: <Reg8: 7, UInt8: 77, Reg8: 9>",
        ),
    }
    for fid, patterns in required.items():
        body = raw.get(fid, "")
        missing = [pattern for pattern in patterns if not re.search(pattern, body)]
        if missing:
            raise RuntimeError(f"Interval Tone environment proof failed in function #{fid}: {missing}")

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
        "1. Raw-HBC start generator #35908 snapshots Interval Tone seconds and type, then creates the periodic background timer. The returned timer token is stored at environment slot 77; the callback captures the nested recording-start environment, while the token is owned by the shared LoggerScreen component environment.",
        "2. The timer replacement branch at offsets 0x0968–0x0981 reads the existing token from that same component-environment slot 77, obtains clearIntervalBg from component-environment slot 14 and calls it with the token. The new setIntervalBg call uses the same slot-14 timer API and stores its returned token back to component-environment slot 77 at 0x09ab.",
        "3. Stop generator #39638 resolves the component environment through the explicit chain GetParentEnvironment(depth 1) → GetEnvironment(parent depth 1). At offsets 0x037b–0x0397 it reads component-environment slot 77, obtains clearIntervalBg from slot 14, calls it with that exact token and writes null back to slot 77.",
        "4. Creator evidence shows #3020 creates both wrapper closures #21612 (runRecordingStart) and #21618 (toggleRecordingEnd) from the same component environment register r6. The complete start chain is #21612 → #30366 → #35908. The stop chain is #21618 → #30372 → #35911 → #38117 → #39139 → #39638.",
        "",
        "**Shared timer-holder identity: STATIC CLOSED.** Start and stop target the same environment object, not merely equal slot numbers. In #35908, GetParentEnvironment r48,1 resolves the component environment; the generator stores that reference in its local frame slot 20 and creates a nested environment in slot 19 with the component environment as parent. The timer setup loads the component environment from slot 20, uses its slot 14 timer API and writes the returned token to its slot 77. In the stop chain, #35911 resolves that same component environment as the parent of its generator environment and creates the end-callback environment beneath it. #38117/#39139 preserve that ancestry; #39638 first resolves the end-callback environment, then walks one parent to the component environment. Its clear/null operations therefore act on the exact component-environment slot 77 written by #35908. Hermes GetParentEnvironment/GetEnvironment depth semantics are recorded against the bytecode reference at https://p1sec.github.io/hermes-dec/opcodes_table.html. This closes the static holder-identity question; it does not demonstrate device scheduling or cancellation timing.",
        "",
        "**Runtime boundary retained:** #39638 reaches the clear path only after the awaited recording-manager stop succeeds. If stopRecording rejects, its catch/rethrow bypasses this later cleanup section. Device validation should still check cue timing after a successful stop and the state after a failed stop; do not describe the successful-path identity proof as unconditional cleanup on every failure path.",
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
