#!/usr/bin/env python3
"""Trace 1.72 ZIP export source/temp/final path flow from Hermes HBC and pseudo-source."""
import gzip
import re
from pathlib import Path

PSEUDO = Path("analysis/original-apk-1.72/original-app-pseudo-1.72.js.gz")
HASM = Path("analysis/original-apk-1.72/original-app-1.72.hasm.gz")
PARSER = Path("analysis/original-apk-1.72/hbc-file-parser-1.72.txt")
OUT = Path("analysis/ZIP_EXPORT_PATH_TRACE_1.72.md")

FUNCTION_IDS = [18482, 34916, 39516, 39519]
CREATOR_IDS = {18482, 34916, 39516, 39519}

def read_pseudo():
    with gzip.open(PSEUDO, "rt", encoding="utf-8", errors="replace") as f:
        return f.read().splitlines()

def extract_functions():
    wanted = {fid: [] for fid in FUNCTION_IDS}
    current = None
    creators = {fid: [] for fid in CREATOR_IDS}
    current_header = ""
    ring = []
    with gzip.open(HASM, "rt", encoding="utf-8", errors="replace") as f:
        for lineno, line in enumerate(f, 1):
            ring.append(line.rstrip("\n"))
            if len(ring) > 8:
                ring.pop(0)
            m = re.match(r"=> \[(?:(?:Async|Generator) )?function #(\d+)\b", line, re.I)
            if m:
                current = int(m.group(1))
                current_header = line.rstrip("\n")
                if current in wanted:
                    wanted[current].append(line.rstrip("\n"))
            cm = re.search(r"function_id: (\d+)\b", line)
            if cm and int(cm.group(1)) in creators:
                creators[int(cm.group(1))].append({
                    "line": lineno,
                    "header": current_header or "(no enclosing function header)",
                    "context": list(ring),
                })
            if current in wanted:
                wanted[current].append(line.rstrip("\n"))
    return wanted, creators

def parser_function_records():
    records = {}
    rx = re.compile(r"=> \[(?:Async )?function #(\d+)\b.*")
    with PARSER.open("r", encoding="utf-8", errors="replace") as f:
        for line in f:
            m = rx.match(line)
            if m and int(m.group(1)) in FUNCTION_IDS:
                records[int(m.group(1))] = line.rstrip("\n")
    return records

def source_windows(lines, patterns, before=12, after=90, max_per=8):
    out = {}
    for label, pattern in patterns.items():
        rx = re.compile(pattern, re.I)
        hits = [i for i, line in enumerate(lines) if rx.search(line)]
        out[label] = []
        for i in hits[:max_per]:
            lo = max(0, i - before)
            hi = min(len(lines), i + after)
            out[label].append((i + 1, "\n".join(
                f"{j+1:>8}: {lines[j]}" for j in range(lo, hi)
            )))
    return out

def main():
    for path in (PSEUDO, HASM, PARSER):
        if not path.is_file():
            raise SystemExit(f"missing input: {path}")
    pseudo = read_pseudo()
    functions, creators = extract_functions()
    parser = parser_function_records()

    patterns = {
        "prepareExport declaration": r"Original name: prepareExport",
        "nested prepareExport generator": r"Original name: \?anon_2_prepareExport",
        "recording source and temp suffix": r"_closure1_slot33|\.tmp|\.zip",
        "ZIP wrapper call": r"r\d+\.zip|Original name: zip, environment",
        "queue task closure": r"queueExportTask",
        "final move and cleanup": r"safeUnlink|\.mv|Original name: .*move",
    }
    windows = source_windows(pseudo, patterns, before=10, after=95, max_per=10)

    out = [
        "# Sensor Logger Android 1.72 — ZIP export path trace",
        "",
        "Inputs: checked-in 1.72 Hermes pseudo-source, raw HBC disassembly, and HBC parser output.",
        "The pseudo-source is reconstructed output, not original JavaScript. Raw HBC instruction operands are the primary evidence for call/closure flow.",
        "",
        "## Function map",
        "",
    ]
    for fid in FUNCTION_IDS:
        out.append(f"- Function #{fid}: {parser.get(fid, 'not found in parser output')}")
    out.extend(["", "## Raw HBC function bodies", ""])
    for fid in FUNCTION_IDS:
        body = functions.get(fid, [])
        out.extend([f"### Function #{fid}", ""])
        if body:
            out.extend(["~~~text", *body, "~~~", ""])
        else:
            out.extend(["No function header/body matched the extraction regex.", ""])

    out.extend([
        "## Raw CreateClosure creator census",
        "",
        "Each entry shows the enclosing HBC function header and the bytecode lines preceding the closure creation.",
        "",
    ])
    for fid, refs in creators.items():
        out.extend([f"### function_id {fid}", "", f"References: {len(refs)}", ""])
        if refs:
            for ref in refs[:120]:
                out.extend([
                    f"#### Raw disassembly line {ref['line']}",
                    "",
                    f"Enclosing function: {ref['header']}",
                    "",
                    "~~~text",
                    *ref["context"],
                    "~~~",
                    "",
                ])
        else:
            out.extend(["No CreateClosure reference found.", ""])

    out.extend(["## Pseudo-source source windows", ""])
    for label, matches in windows.items():
        out.extend([f"### {label}", ""])
        if matches:
            for line_no, text in matches:
                out.extend([f"Source line {line_no}", "", "~~~text", text, "~~~", ""])
        else:
            out.extend(["No matching source window.", ""])

    out.extend([
        "## Interpretation boundary",
        "",
        "- Source-folder base, recording.path, temporary ZIP destination, final filename, equality guards and fs.mv arguments must be followed as separate values. Similar suffixes do not prove alias identity.",
        "- A bare .zip.tmp argument is relative unless a prior string concatenation or native path-normalization step makes it absolute. Do not assign a directory base without evidence.",
        "- Java File(String) receives the exact destination string supplied by RNZipArchive. The native trace contains no visible DocumentDirectoryPath join in processZip/zipFolder.",
        "- If the raw HBC shows a final-move source derived from a different captured variable than the ZIP destination, preserve that as a possible alias/path mismatch rather than silently equating them.",
        "- Static bytecode cannot reveal the process working directory used to resolve a relative Java File path on the original device. That last base-directory question requires a runtime observation.",
        "",
    ])
    OUT.write_text("\n".join(out) + "\n", encoding="utf-8")
    print(f"Wrote {OUT} ({OUT.stat().st_size} bytes)")
    for fid in FUNCTION_IDS:
        print(f"Function #{fid}: {len(functions.get(fid, []))} lines")
    print("Creators:", {fid: len(refs) for fid, refs in creators.items()})

if __name__ == "__main__":
    main()
