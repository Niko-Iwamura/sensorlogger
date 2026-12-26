#!/usr/bin/env python3
"""Trace 1.72 ZIP export source/temp/final path flow from Hermes HBC and pseudo-source."""
import gzip
import re
from pathlib import Path

PSEUDO = Path("analysis/original-apk-1.72/original-app-pseudo-1.72.js.gz")
HASM = Path("analysis/original-apk-1.72/original-app-1.72.hasm.gz")
PARSER = Path("analysis/original-apk-1.72/hbc-file-parser-1.72.txt")
OUT = Path("analysis/ZIP_EXPORT_PATH_TRACE_1.72.md")

# Verified HBC function-map entries:
# 15492 processQueue, 15493 queueExportTask, 18360 makePath, 18362 async prepareExport,
# 18497 zip, 2467 module factory, 28269 prepareExport generator wrapper, 34916 inner generator,
# 37753 per-record worker, 39000/39830 queued task wrappers, 39578 path/ZIP worker,
# 39957/39997 nested ZIP worker wrappers/generator.
# 35690 uploadItem caller, #37753 per-record Promise.all callback, #39851 prepareZip nested caller.
SEED_IDS = [15492, 15493, 18360, 18362, 18497, 2467, 28269, 34916, 35690, 37753, 39000, 39578, 39611, 39830, 39851, 39957, 39960, 39997]
MAX_DESCENDANT_IDS = 36

def read_pseudo():
    with gzip.open(PSEUDO, "rt", encoding="utf-8", errors="replace") as f:
        return f.read().splitlines()

def parser_function_records(wanted):
    records = {}
    rx = re.compile(r"=> \[(?:(?:Async|Generator) )?function #(\d+)\b.*", re.I)
    with PARSER.open("r", encoding="utf-8", errors="replace") as f:
        for line in f:
            m = rx.match(line)
            if m and int(m.group(1)) in wanted:
                records[int(m.group(1))] = line.rstrip("\n")
    return records

def extract_function_graph():
    """Extract seed bodies and a bounded graph of their nested CreateClosure functions."""
    wanted = set(SEED_IDS)
    bodies = {}
    refs_by_parent = {}
    headers = {}
    creator_census = {fid: [] for fid in SEED_IDS}
    prepare_export_string_refs = []
    current_id = None
    current_header = "(no function header)"
    ring = []
    with gzip.open(HASM, "rt", encoding="utf-8", errors="replace") as f:
        for lineno, line in enumerate(f, 1):
            ring.append(line.rstrip("\n"))
            if len(ring) > 8:
                ring.pop(0)
            hm = re.match(r"=> \[(?:(?:Async|Generator) )?function #(\d+)\b", line, re.I)
            if hm:
                current_id = int(hm.group(1))
                current_header = line.rstrip("\\n")
            if re.search(r"string_id: 49793\\b|# String: 'prepareExport'", line):
                prepare_export_string_refs.append({
                    "parent_id": current_id,
                    "parent_header": current_header,
                    "line_no": lineno,
                    "context": list(ring),
                })
            cm = re.search(r"function_id: (\d+)\b", line)
            if cm and int(cm.group(1)) in creator_census:
                creator_census[int(cm.group(1))].append({
                    "parent_id": current_id,
                    "parent_header": current_header,
                    "line_no": lineno,
                    "context": list(ring),
                })
    for depth in range(6):
        missing = wanted - set(bodies)
        if not missing:
            break
        current = None
        capture = False
        with gzip.open(HASM, "rt", encoding="utf-8", errors="replace") as f:
            for lineno, line in enumerate(f, 1):
                m = re.match(r"=> \[(?:(?:Async|Generator) )?function #(\d+)\b", line, re.I)
                if m:
                    current = int(m.group(1))
                    capture = current in missing
                    if capture:
                        bodies[current] = []
                        headers[current] = line.rstrip("\n")
                        refs_by_parent[current] = []
                if capture:
                    stripped = line.rstrip("\n")
                    bodies[current].append(stripped)
                    cm = re.search(r"function_id: (\d+)\b", line)
                    if cm:
                        child = int(cm.group(1))
                        refs_by_parent[current].append((child, lineno, stripped))
        discovered = set()
        for parent in missing:
            discovered.update(child for child, _, _ in refs_by_parent.get(parent, []))
        discovered -= wanted
        if not discovered:
            break
        room = MAX_DESCENDANT_IDS - len(wanted)
        if room <= 0:
            break
        wanted.update(sorted(discovered)[:room])
    return bodies, refs_by_parent, headers, wanted, creator_census, prepare_export_string_refs

def source_windows(lines, patterns, before=12, after=95, max_per=10):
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
    bodies, refs_by_parent, headers, wanted, creator_census, prepare_export_string_refs = extract_function_graph()
    parser = parser_function_records(wanted)

    patterns = {
        "prepareExport declaration": r"Original name: prepareExport",
        "nested prepareExport generator": r"Original name: \?anon_2_prepareExport",
        "temporary directory suffix": r"\.dir\.tmp",
        "ZIP extension constant": r"'\.zip'|\.zip",
        "ZIP wrapper declaration": r"Original name: zip, environment",
        "queue task declaration": r"Original name: queueExportTask|Original name: processQueue",
    }
    windows = source_windows(pseudo, patterns, before=20, after=180, max_per=12)

    # The per-record worker is very large. Preserve a longer bounded view from
    # its exact generator marker instead of relying on a global slot-name grep.
    prepare_generator = source_windows(
        pseudo,
        {"prepareExport generator full path/ZIP/move region": r"Original name: \?anon_2_prepareExport"},
        before=10,
        after=780,
        max_per=1,
    )

    out = [
        "# Sensor Logger Android 1.72 — ZIP export path trace",
        "",
        "Inputs: checked-in 1.72 Hermes pseudo-source, raw HBC disassembly, and HBC parser output.",
        "The pseudo-source is reconstructed output, not original JavaScript. Raw HBC instruction operands are the primary evidence for call/closure flow.",
        "",
        "## Verified seed function map",
        "",
    ]
    for fid in SEED_IDS:
        out.append(f"- Function #{fid}: {parser.get(fid, 'not found in parser output')}")
    out.extend([
        "",
        "## Raw creators of seed functions",
        "",
        "This census scans the full HBC listing for CreateClosure/CreateGenerator references to the selected seed functions and records the enclosing function identity.",
        "",
    ])
    for fid, refs in creator_census.items():
        out.extend([f"### Creators of function #{fid}", "", f"References: {len(refs)}", ""])
        for ref in refs[:60]:
            out.extend([
                f"#### Raw line {ref['line_no']} — parent #{ref['parent_id']}",
                "",
                f"Parent header: {ref['parent_header']}",
                "",
                "~~~text",
                *ref["context"],
                "~~~",
                "",
            ])

    out.extend([
        "",
        "## Global HBC prepareExport property-reference census",
        "",
        f"Found {len(prepare_export_string_refs)} raw references to prepareExport string ID 49793 (the property key exported by module factory #2467) across the full disassembly.",
        "The factory's property export and any dynamic caller access are shown with the enclosing function identity.",
        "",
    ])
    for ref in prepare_export_string_refs[:100]:
        out.extend([
            f"### Raw line {ref['line_no']} — parent #{ref['parent_id']}",
            "",
            f"Parent header: {ref['parent_header']}",
            "",
            "~~~text",
            *ref["context"],
            "~~~",
            "",
        ])

    out.extend([
        "",
        "## Nested function graph",
        "",
        f"Extracted {len(bodies)} functions total (seed count {len(SEED_IDS)}; bounded descendants up to {MAX_DESCENDANT_IDS}).",
        "Each CreateClosure operand in a selected body is listed under its parent. Descendant functions are included so the per-record worker and queued ZIP task are not guessed from decompiler labels.",
        "",
    ])
    for fid in sorted(bodies):
        out.extend([f"### Function #{fid}", "", f"Parser record: {parser.get(fid, 'not found')}", ""])
        children = refs_by_parent.get(fid, [])
        out.append("CreateClosure/CreateGenerator function references:")
        if children:
            out.extend(f"- line {line_no}: function #{child} — {instruction}" for child, line_no, instruction in children)
        else:
            out.append("- none")
        out.extend(["", "~~~text", *bodies[fid], "~~~", ""])

    out.extend(["## Extended prepareExport generator window", ""])
    for line_no, text in prepare_generator["prepareExport generator full path/ZIP/move region"]:
        out.extend([f"Source line {line_no}", "", "~~~text", text, "~~~", ""])

    out.extend(["## Pseudo-source source windows", ""])
    for label, matches in windows.items():
        out.extend([f"### {label}", ""])
        if matches:
            for line_no, text in matches:
                out.extend([f"Source line {line_no}", "", "~~~text", text, "~~~", ""])
        else:
            out.extend(["No matching source window.", ""])

    out.extend([
        "## Reconstructed per-record path flow (1.72)",
        "",
        "- Public async wrapper #18362 (offset 0x0063cfea) creates generator wrapper #28269 (0x0079b929). Wrapper #28269 creates a 10-slot function environment and stores its six explicit arguments in slots 0 through 5 before creating the inner prepareExport generator #34916 (0x00876158).",
        "- The per-record callback #37753 creates generator wrapper #39000, which creates the 926-byte per-record generator #39578 (0x00927f7b). That generator constructs its ZIP source-folder string as DocumentDirectoryPath + '/' + recording.path and stores it in the queued task environment's source slot.",
        "- In #39578, the temporary destination is constructed as the value in its captured per-record environment slot 1 plus the literal '.tmp', then stored in slot 4. The code at 0x01c6–0x01ce does not add DocumentDirectoryPath or the source-folder path to that value.",
        "- The ZIP worker chain is #39578 → async wrapper #39830 → generator wrapper #39957 → worker generator #39997. In #39997, the ZIP branch is selected by the '.zip' format value and calls the ZIP wrapper with captured source and destination values (0x081c–0x086a).",
        "- The worker's finalizer separately checks the '.zip' format, compares captured environment slot 2 with slot 4, then calls fs.mv with slot 4 as source and slot 1 as destination (0x095b–0x099e). The final path is built separately in #39578 through makePath(record.path, title, date, sequence, device ID, aggregation) plus the selected extension, and fs.exists is called on that result.",
        "",
        "## Proven path facts versus unresolved alias/base facts",
        "",
        "**Proven statically:**",
        "- ZIP input folder is rooted at DocumentDirectoryPath and the recording's stored path.",
        "- The temporary string is formed from a captured value plus '.tmp'; no Documents-directory join is visible in that expression.",
        "- The archive final path is a separate makePath(...) result plus the selected format extension. The makePath prefix is proven to be `default.fs.dirs.DocumentDir`: module factory #2467 loads `default`, then `fs`, then `dirs`, then `DocumentDir` at 0x069f–0x06b0 and stores that value in environment slot 33 at 0x06b6; makePath #18360 reads parent-environment slot 33 and appends '/'.",
        "- RNZipArchive receives the source/destination strings from JavaScript; its wrapper strips a leading file:// prefix but does not prepend DocumentDirectoryPath.",
        "- The native worker constructs java.io.File directly from the destination string. No Documents-directory join is present in processZip/zipFolder.",
        "- After ZIP completion, the HBC worker invokes fs.mv(captured slot4, captured slot1) only on the ZIP branch and when the captured slot2/slot4 equality guard passes.",
        "",
        "**Still unresolved statically:**",
        "- Whether the per-record environment's slot-1 value used to form '.tmp' is exactly the '.zip' extension value selected by the worker. Similar slot numbers in different nested environments are not sufficient proof.",
        "- Whether the temp destination passed to RNZipArchive and the later fs.mv source are the same runtime string across the nested #39578/#39997 environment chain. The call flow and slots are known, but the complete captured-cell identity has not been closed.",
        "- The absolute path produced by Java File(String) for a relative destination. Static code shows no base join, but not the process working directory on the original device.",
        "- Existing-final-file, failed ZIP/move cleanup and retry/overwrite behavior.",
        "",
    ])
    OUT.write_text("\n".join(out) + "\n", encoding="utf-8")
    print(f"Wrote {OUT} ({OUT.stat().st_size} bytes)")
    print("Functions extracted:", sorted(bodies))
    for fid in SEED_IDS:
        print(f"Seed #{fid}: {len(bodies.get(fid, []))} lines")
    print("CreateClosure/CreateGenerator references:",
          sum(len(v) for v in refs_by_parent.values()))
    print("Seed creators:", {fid: len(refs) for fid, refs in creator_census.items()})
    print("prepareExport string refs:", len(prepare_export_string_refs))

if __name__ == "__main__":
    main()
