#!/usr/bin/env python3
"""Extract focused 1.72 recording closure evidence from HBC disassembly and pseudo-source."""
import gzip
import re
from pathlib import Path

PSEUDO = Path("analysis/original-apk-1.72/original-app-pseudo-1.72.js.gz")
HASM = Path("analysis/original-apk-1.72/original-app-1.72.hasm.gz")
OUT = Path("analysis/CONTINUED_RECORDING_TRACE_1.72.md")

def find_hits(lines, needle):
    return [i for i, line in enumerate(lines) if needle in line]

def render(lines, lo, hi):
    lo = max(0, lo)
    hi = min(len(lines), hi)
    return "\n".join(f"{i + 1:>8}: {lines[i]}" for i in range(lo, hi))

def add_window(out, lines, title, index, before, after):
    out.extend([f"### {title} (source line {index + 1})", "", "~~~text",
                render(lines, index - before, index + after),
                "~~~", ""])

def extract_hasm(function_ids):
    """Stream the gzip disassembly and retain selected complete function blocks."""
    found = {fid: [] for fid in function_ids}
    current_id = None
    with gzip.open(HASM, "rt", encoding="utf-8", errors="replace") as stream:
        for line in stream:
            match = re.match(r"=> \[(?:Async )?function #(\d+)\b", line, re.I)
            if match:
                current_id = int(match.group(1))
            if current_id in found:
                found[current_id].append(line.rstrip("\n"))
    return found

def main():
    if not PSEUDO.is_file() or not HASM.is_file():
        raise SystemExit("missing 1.72 Hermes pseudo-source or raw HBC disassembly archive")

    with gzip.open(PSEUDO, "rt", encoding="utf-8", errors="replace") as stream:
        lines = stream.read().splitlines()

    names = {
        "runRecordingStart": find_hits(lines, "Original name: runRecordingStart"),
        "splitRecording": find_hits(lines, "Original name: splitRecording"),
        "toggleRecording": find_hits(lines, "Original name: toggleRecording"),
        "checkpoint": find_hits(lines, "Original name: checkpoint"),
    }
    out = [
        "# Sensor Logger Android 1.72 — continued recording source trace",
        "",
        "Generated from the checked-in 1.72 Hermes pseudo-source and raw HBC disassembly.",
        "The pseudo-source is reconstructed output, not original JavaScript. Raw HBC instruction listings below are the controlling evidence.",
        "",
        f"Pseudo-source line count: {len(lines)}",
        "",
        "## Function marker inventory",
        "",
    ]
    for name, hits in names.items():
        out.append(f"- {name}: {', '.join(str(i + 1) for i in hits) if hits else 'not found'}")
    out.append("")

    if names["runRecordingStart"]:
        start = names["runRecordingStart"][0]
        lo, hi = max(0, start - 3000), min(len(lines), start + 4500)
        markers = [(i, line.strip()) for i, line in enumerate(lines[lo:hi], lo)
                   if "Original name:" in line]
        out.extend(["## Enclosing component function-marker neighborhood", "",
                    "Nested function declarations around runRecordingStart/splitRecording; navigation only, not proof of lexical identity.", ""])
        for i, line in markers[:180]:
            out.append(f"- line {i + 1}: {line[:240]}")
        out.append("")

    for name in ("runRecordingStart", "splitRecording", "toggleRecording", "checkpoint"):
        hits = names[name]
        for n, index in enumerate(hits[:3], 1):
            after = 320 if name == "splitRecording" else (500 if name == "runRecordingStart" else 180)
            add_window(out, lines, f"{name} occurrence {n}", index, 14, after)

    if names["runRecordingStart"] and names["splitRecording"]:
        a, b = names["runRecordingStart"][0], names["splitRecording"][0]
        lo, hi = max(0, a - 3000), min(len(lines), b + 1800)
        rx = re.compile(r"(?:_closure\d+|_env_r\d+)_slot(?:5|6|7)\b")
        candidate = [(i, line.strip()) for i, line in enumerate(lines[lo:hi], lo)
                     if rx.search(line)]
        out.extend([
            "## Candidate lexical environment slot 5/6/7 references",
            "",
            f"Scanned pseudo-source lines {lo + 1}-{hi}; found {len(candidate)} lines. "
            "These decompiler variable names are leads only, not a bytecode-level slot map.",
            "",
        ])
        for i, line in candidate[:240]:
            out.append(f"- {i + 1}: {line[:360]}")
        if len(candidate) > 240:
            out.append(f"- ... {len(candidate) - 240} additional matching lines omitted.")
        out.append("")

    # Raw HBC functions central to the unresolved split environment chain.
    targets = [3020, 21616, 30369, 35910, 35908, 38107]
    blocks = extract_hasm(targets)
    out.extend([
        "## Raw HBC function extraction",
        "",
        "The raw disassembly uses explicit function IDs, bytecode offsets and environment operands. Function #3020 is filtered to closure/environment instructions; the smaller wrapper/generator functions are shown in full.",
        "",
    ])
    for fid in targets:
        block = blocks[fid]
        if not block:
            out.extend([f"### Function #{fid}", "", "No matching function header was found in the raw disassembly.", ""])
            continue
        header = next((x for x in block if x.startswith("=> [")), block[0])
        out.extend([f"### Function #{fid}", "", f"Header: {header.strip()}", ""])
        if fid == 3020:
            keep = []
            for i, line in enumerate(block):
                if any(op in line for op in (
                    "<CreateFunctionEnvironment>", "<GetParentEnvironment>",
                    "<CreateClosure>", "<StoreToEnvironment>",
                    "<LoadFromEnvironment>", "<CreateGenerator>"
                )):
                    lo, hi = max(0, i - 2), min(len(block), i + 3)
                    for j in range(lo, hi):
                        if j not in keep:
                            keep.append(j)
            out.append("Environment/closure instruction windows (with two adjacent lines):")
            out.append("")
            out.append("~~~text")
            out.extend(block[i] for i in keep)
            out.append("~~~")
            out.append("")
        else:
            out.extend(["~~~text", *block, "~~~", ""])

    out.extend([
        "## Interpretation boundary",
        "",
        "- Function #3020 creates and stores the splitRecording closure; its environment stores must be mapped against Function #21616 and the generator wrapper #30369.",
        "- Function #30369's local environment and Function #35910's environment loads must be read as explicit HBC depth/slot operands, not inferred from pseudo-source closure variable names.",
        "- Do not declare parent slot 5/nested slot 2 and parent slot 6/nested slot 2 aliases unless the raw closure/environment producer path proves object identity or assignment from the same register/reference.",
        "- If raw HBC leaves the references opaque, preserve the unresolved boundary and use a multi-checkpoint original-APK fixture.",
        "",
    ])
    OUT.write_text("\n".join(out) + "\n", encoding="utf-8")
    print(f"Wrote {OUT} ({OUT.stat().st_size} bytes)")
    for name, hits in names.items():
        print(f"{name}: {len(hits)} pseudo-source marker(s)")
    for fid, block in blocks.items():
        print(f"Function #{fid}: {len(block)} raw-disassembly line(s)")

if __name__ == "__main__":
    main()
