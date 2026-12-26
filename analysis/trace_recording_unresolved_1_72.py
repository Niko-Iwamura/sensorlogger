#!/usr/bin/env python3
"""Extract focused 1.72 recording closure evidence from HBC disassembly and pseudo-source."""
import gzip
import re
from pathlib import Path

PSEUDO = Path("analysis/original-apk-1.72/original-app-pseudo-1.72.js.gz")
HASM = Path("analysis/original-apk-1.72/original-app-1.72.hasm.gz")
PARSER = Path("analysis/original-apk-1.72/hbc-file-parser-1.72.txt")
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

def extract_hasm(function_ids, target_offsets):
    """Stream HBC disassembly, retaining function blocks by ID and by exact offset."""
    found = {fid: [] for fid in function_ids}
    offsets = {value.lower(): [] for value in target_offsets}
    current_id = None
    current_bucket = None
    headers_near = []
    with gzip.open(HASM, "rt", encoding="utf-8", errors="replace") as stream:
        for line in stream:
            match = re.match(r"=> \[(?:(?:Async|Generator) )?function #(\d+)\b", line, re.I)
            if match:
                current_id = int(match.group(1))
                offset_match = re.search(r"@ offset (0x[0-9a-f]+)", line, re.I)
                offset = offset_match.group(1).lower() if offset_match else None
                current_bucket = None
                if current_id in found:
                    current_bucket = ("id", current_id)
                elif offset in offsets:
                    current_bucket = ("offset", offset)
                if offset:
                    try:
                        numeric = int(offset, 16)
                        target = int("0x007eb982", 16)
                        if abs(numeric - target) <= 0x1000:
                            headers_near.append((numeric, current_id, line.rstrip("\n")))
                    except ValueError:
                        pass
            if current_bucket:
                kind, key = current_bucket
                if kind == "id":
                    found[key].append(line.rstrip("\n"))
                else:
                    offsets[key].append(line.rstrip("\n"))
    return found, offsets, sorted(headers_near, key=lambda x: abs(x[0] - int("0x007eb982", 16)))[:20]

def main():
    if not PSEUDO.is_file() or not HASM.is_file() or not PARSER.is_file():
        raise SystemExit("missing 1.72 Hermes pseudo-source, raw HBC disassembly, or HBC parser output")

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
    targets = [3020, 21616, 30368, 30369, 30370, 35909, 35910, 35908, 38107]
    offset_targets = ["0x007eb982"]
    blocks, offset_blocks, nearby_headers = extract_hasm(targets, offset_targets)
    out.extend([
        "## Raw HBC function extraction",
        "",
        "The raw disassembly uses explicit function IDs, bytecode offsets and environment operands. Function #3020 is shown in full because its component environment initializes the captured slots 5/6/7. The split wrapper is also searched by its previously recorded exact offset 0x007eb982 in case its disassembler function ID differs from the HBC function-map label.",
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
            out.extend(["Full component-function bytecode (focus on environment slots 5/6/7):", "", "~~~text", *block, "~~~", ""])
        else:
            out.extend(["~~~text", *block, "~~~", ""])

    out.extend(["## Split-wrapper lookup by bytecode offset", ""])
    for key, block in offset_blocks.items():
        out.extend([f"### Exact offset {key}", ""])
        if block:
            out.extend(["~~~text", *block, "~~~", ""])
        else:
            out.append("No function header matched this exact offset.")
            out.append("")
    out.extend(["### Nearby raw function headers around 0x007eb982", "", "~~~text"])
    out.extend(f"offset=0x{off:08x} function_id=#{fid}: {header}" for off, fid, header in nearby_headers)
    out.extend(["~~~", ""])

    # Compare parser-indexed adjacent 38-byte async wrappers against the saved
    # disassembly artifact. This tests whether the missing split wrapper is isolated
    # or part of a broader output gap.
    hasm_hits = []
    hasm_terms = re.compile(r"(?:#30368|#30369|#30370|0x007eb95c|0x007eb982|0x007eb9a8)", re.I)
    with gzip.open(HASM, "rt", encoding="utf-8", errors="replace") as stream:
        for line_no, line in enumerate(stream, 1):
            if hasm_terms.search(line):
                hasm_hits.append((line_no, line.rstrip()))
                if len(hasm_hits) >= 80:
                    break
    out.extend([
        "## Saved-disassembly checks for adjacent wrappers",
        "",
        f"Scanned the raw hasm stream; recorded {len(hasm_hits)} matching lines (maximum 80).",
        "Function #30368 (checkpoint wrapper) and #30369 (split wrapper) are both 38-byte parser-indexed functions; #30370 is the adjacent ordinary onPress function.",
        "",
    ])
    if hasm_hits:
        out.extend(["~~~text", *(f"{line_no}: {line}" for line_no, line in hasm_hits), "~~~", ""])
    else:
        out.append("No matching wrapper IDs or bytecode offsets were present in the saved disassembly.")
        out.append("")

    # The disassembler omitted a body for the async wrapper referenced at 0x007eb982.
    # Search parser output for its ID/offset and report only bounded context.
    parser_hits = []
    parser_terms = re.compile(r"30369|007eb982|7eb982", re.I)
    with PARSER.open("r", encoding="utf-8", errors="replace") as stream:
        parser_lines = stream.readlines()
    for i, line in enumerate(parser_lines):
        if parser_terms.search(line):
            lo, hi = max(0, i - 2), min(len(parser_lines), i + 3)
            parser_hits.append((i + 1, "".join(parser_lines[lo:hi]).rstrip()))
            if len(parser_hits) >= 80:
                break

    out.extend([
        "## HBC parser references to wrapper #30369 / offset 0x007eb982",
        "",
        f"Scanned {len(parser_lines)} parser-output lines; recorded {len(parser_hits)} bounded matches (maximum 80).",
        "This section is an index only; it does not substitute for the raw instruction body.",
        "",
    ])
    if parser_hits:
        for line_no, context in parser_hits:
            out.extend([f"### Parser output around line {line_no}", "", "~~~text", context, "~~~", ""])
    else:
        out.extend(["No matching function-ID or offset strings were present in the parser output.", ""])

    # Search for the wrapper's pseudo-source signature as an independent identity
    # check, retaining its exact source window and the immediately enclosing code.
    wrapper_marker = find_hits(lines, "Original name: ?anon_0_splitRecording")
    out.extend(["## Pseudo-source wrapper/generator declarations", ""])
    if wrapper_marker:
        for n, index in enumerate(wrapper_marker[:4], 1):
            add_window(out, lines, f"splitRecording nested generator declaration {n}", index, 10, 70)
    else:
        out.append("No nested splitRecording marker found.")
        out.append("")

    out.extend([
        "## Interpretation boundary",
        "",
        "- Function #3020 is the enclosing component/module factory. Its own environment slots 5/6/7 are imported dependency wrappers and must not be equated automatically with the depth-0 slots read by #35910 through the async-wrapper/generator environment chain.",
        "- Function #35910's successful branch reloads parent slot 5 for path/title/stream/study metadata/tags and the addRecording recording argument. This establishes same-object use within one successful split call.",
        "- The remaining question is whether parent-slot-5 nested slot 2 is mutated or replaced between separate scheduled callbacks; do not infer runtime catalogue outcomes without that producer/callback lifecycle mapping or a multi-checkpoint fixture.",
        "- The wrapper is searched both by function ID and its recorded bytecode offset, because the current disassembly extraction did not return a block labelled #30369.",
        "",
    ])
    OUT.write_text("\n".join(out) + "\n", encoding="utf-8")
    print(f"Wrote {OUT} ({OUT.stat().st_size} bytes)")
    for name, hits in names.items():
        print(f"{name}: {len(hits)} pseudo-source marker(s)")
    for fid, block in blocks.items():
        print(f"Function #{fid}: {len(block)} raw-disassembly line(s)")
    for offset, block in offset_blocks.items():
        print(f"Function at {offset}: {len(block)} raw-disassembly line(s)")
    print(f"Nearby headers around 0x007eb982: {len(nearby_headers)}")

if __name__ == "__main__":
    main()
