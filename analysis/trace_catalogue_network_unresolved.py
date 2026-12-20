#!/usr/bin/env python3
"""Extract focused original-HBC evidence for catalogue, naming, and network capture."""
import gzip
import re
from pathlib import Path

SOURCE = Path("analysis/original-apk-1.71/original-app-pseudo.js.gz")
OUT = Path("analysis/CONTINUED_CATALOGUE_NETWORK_TRACE.md")
HASMSOURCE = Path("analysis/original-apk-1.71/original-app.hasm.gz")
HASMOUT = Path("analysis/original-apk-1.71/export-hasm-probe.txt")
HASM_CLOSURE_OUT = Path("analysis/original-apk-1.71/export-hasm-closure-trace.txt")

FUNCTIONS = [
    "updateRecording", "updateRecordingName", "addRecording",
    "removeRecordings", "getRecording", "makePath",
    "getNetworkUpdates", "?anon_2_getWiFiUpdates", "getUpdates", "?anon_0_onSubmit",
    "getCachedNames", "addCachedNamesValue", "getCachedNamesEnabled",
    "setCachedNamesEnabled", "getEnableSmartName", "setEnableSmartName",
    "getSmartNamePriority", "setSmartNamePriority",
    "getFileName", "setFileFormat", "setFileName", "getFormatOptions",
    "makePath", "sharePaths", "prepareExport", "exportRecordingToServer", "doShare", "deletePaths", "sqlite", "runSqlSync", "runSql", "xlsx",
    "getNetworkUpdates", "getWifiUpdates", "getWiFiUpdates", "?anon_2_getWiFiUpdates",
    "getNetworkData", "getWifiData", "getWiFiData", "getNetworkState",
    "normalizeFilePath", "zip", "zipFolder", "zipFiles", "zipWithPassword", "zipFolderWithPassword", "zipFilesWithPassword", "getUncompressedSize", "isPasswordProtected",
    "getUpdates", "useNetInfo",
    "reScanAndLoadWifiList", "startScan",
    "setSensorEnabled", "setSensorSpeed", "getSensorEnabled", "getSensorSpeed",
    "RecordingsScreen", "DetailsScreen", "SortByView", "TagsScreen", "calculateAllTags",
    "onToggleTag", "gotData", "ExportScreen", "RenderSection",
    "NamingPatternToken", "getSubscription", "isPaidSubscriber",
]
ANCHORS = [
    "enableSmartName", "getEnableSmartName", "setEnableSmartName",
    "smartNamePriority", "cachedNames", "cachedNamesValues",
    "addCachedNamesValue", "Custom File Names",
    "DATETIME_LOCAL_FORMATTED", "DATETIME_UTC_FORMATTED", "AGGREGATION_OPTION",
    "isInternetReachable", "shouldFetchWiFiSSID", "cellularGeneration",
    "Network.csv", "WiFi.csv", "reScanAndLoadWifiList",
    "getScanResults", "startScan", "BSSID", "SSID", "capabilities",
    "recordings.noMatchingTags", "recordings.showingCount",
    "recordings.sortOptions.longestDuration",
    "recordings.sortOptions.shortestDuration", "recordings.showAll",
    "tagsScreen.enterNewTag", "tagsScreen.tagTooLong",
    "tagsScreen.invalidTag", "tagsScreen.deleteTag",
    "MAX_TAG_LENGTH", "checkReserved", "selectedTags",
    "locationPriorityTemplates", "reverseGeocodeAsync",
    "exportScreen.customFileNames", "exportScreen.customFileNamesMessage",
    "exportScreen.incompatibleNamingPattern",
]

def clip(lines, line_no, before, after):
    lo = max(0, line_no - before - 1)
    hi = min(len(lines), line_no + after)
    return "\n".join(f"{i+1:>8}: {lines[i]}" for i in range(lo, hi))

def owner_marker(lines, index, lookback=600):
    lo = max(0, index - lookback)
    for i in range(index, lo - 1, -1):
        m = re.search(r"Original name: ([^,}]+)", lines[i])
        if m:
            return f"{m.group(1).strip()} (line {i+1})"
    return "no nearby Original name marker"


def extract_hasm_probe():
    """Probe the raw Hermes assembly around export helper function IDs."""
    if not HASMSOURCE.is_file():
        raise SystemExit(f"missing Hermes assembly: {HASMSOURCE}")
    head = []
    matches = []
    ring = []
    with gzip.open(HASMSOURCE, "rt", encoding="utf-8", errors="replace") as stream:
        for line_no, line in enumerate(stream, 1):
            if line_no <= 100:
                head.append(f"{line_no:>8}: {line.rstrip()}")
            ring.append((line_no, line.rstrip()))
            if len(ring) > 24:
                ring.pop(0)
            if re.search(r"18345|18346|18347|39519|39938|makePath|sharePaths|prepareExport|zipFolder|zipFiles", line, re.I):
                matches.append((line_no, list(ring), line.rstrip()))
    out = [
        "# Hermes assembly probe — export call graph",
        "",
        f"Source: {HASMSOURCE}",
        "This is a diagnostic excerpt from the raw Hermes assembly; function IDs and offsets must be checked against the HBC function table.",
        "",
        "## File header / format sample",
        "",
        "~~~text",
        *head,
        "~~~",
        "",
        f"## Matches: {len(matches)}",
        "",
    ]
    for n, (line_no, context, match) in enumerate(matches[:120], 1):
        out += [
            f"### Match {n} — assembly line {line_no}",
            "",
            "~~~text",
            *[f"{i:>8}: {text}" for i, text in context],
            f"{line_no:>8}: {match}",
            "~~~",
            "",
        ]
    HASMOUT.write_text("\n".join(out) + "\n", encoding="utf-8")
    print(f"Wrote {HASMOUT} ({HASMOUT.stat().st_size} bytes), matches={len(matches)}")


def extract_hasm_closure_trace():
    """Extract complete raw-HASM functions reachable from export helpers."""
    header_re = re.compile(
        r'^=> \[(?:Async generator function|Generator function|Async function|Function) #(\d+)(?: "([^"]*)")? of (\d+) bytes\].*@ offset (0x[0-9a-fA-F]+)'
    )
    closure_re = re.compile(r'function_id: (\d+)')
    functions = {}
    current = None
    body = []
    with gzip.open(HASMSOURCE, "rt", encoding="utf-8", errors="replace") as stream:
        for line in stream:
            match = header_re.match(line)
            if match:
                if current is not None:
                    functions[current["id"]] = {**current, "body": body}
                current = {
                    "id": int(match.group(1)),
                    "name": match.group(2) or "(unnamed)",
                    "size": int(match.group(3)),
                    "offset": match.group(4),
                    "header": line.rstrip(),
                }
                body = [line.rstrip()]
            elif current is not None:
                body.append(line.rstrip())
    if current is not None:
        functions[current["id"]] = {**current, "body": body}

    target_terms = ("makePath", "sharePaths", "prepareExport", "onSubmit")
    roots = {
        fid for fid, fn in functions.items()
        if any(term.casefold() in fn["name"].casefold() for term in target_terms)
        or fn["name"] in ("zip", "zipFolder", "zipFiles", "normalizeFilePath")
        or fid in (18345, 18346, 18347, 18482, 39519, 39938)
    }
    parents_by_child = {}
    children_by_parent = {}
    for parent_id, fn in functions.items():
        for line in fn["body"]:
            for child_text in closure_re.findall(line):
                child_id = int(child_text)
                parents_by_child.setdefault(child_id, set()).add(parent_id)
                children_by_parent.setdefault(parent_id, set()).add(child_id)

    included = set(roots)
    frontier = [(fid, 0) for fid in roots]
    while frontier and len(included) < 140:
        fid, depth = frontier.pop(0)
        if depth >= 5 or fid not in functions:
            continue
        for child_id in children_by_parent.get(fid, set()):
            if child_id in functions and child_id not in included:
                included.add(child_id)
                frontier.append((child_id, depth + 1))

    # Walk backwards from the two worker IDs named by the reconstructed
    # pseudo-source. Their parents initialize captured environment slots.
    ancestor_frontier = [(fid, 0) for fid in (39519, 39938)]
    ancestors = set()
    while ancestor_frontier and len(included) < 180:
        fid, depth = ancestor_frontier.pop(0)
        if depth >= 3:
            continue
        for parent_id in parents_by_child.get(fid, set()):
            if parent_id in functions and parent_id not in ancestors:
                ancestors.add(parent_id)
                included.add(parent_id)
                ancestor_frontier.append((parent_id, depth + 1))
                # Include sibling closures created from the same environment.
                for sibling_id in children_by_parent.get(parent_id, set()):
                    if sibling_id in functions:
                        included.add(sibling_id)

    out = [
        "# Hermes raw assembly — export helper closure trace",
        "",
        f"Source: {HASMSOURCE}",
        "Complete function bodies are copied from Hermes disassembly. Register and environment indices are bytecode evidence; source-level names remain reconstructed.",
        "",
        f"Function blocks parsed: {len(functions)}",
        f"Root functions selected: {len(roots)}",
        f"Functions retained (closure descendants plus worker ancestors/siblings): {len(included)}",
        "",
        "## Function and closure index",
        "",
    ]
    for fid in sorted(included, key=lambda x: int(functions[x]["offset"], 16)):
        fn = functions[fid]
        child_ids = sorted(children_by_parent.get(fid, set()))
        parent_ids = sorted(parents_by_child.get(fid, set()))
        out.append(f"- #{fid} {fn['name']} — {fn['size']} bytes @ {fn['offset']}; parents: {parent_ids}; closure refs: {child_ids}")
    out += ["", "## Complete function bodies", ""]
    for fid in sorted(included, key=lambda x: int(functions[x]["offset"], 16)):
        fn = functions[fid]
        out += [
            f"### Function #{fid}: {fn['name']}",
            "",
            f"Size: {fn['size']} bytes; offset: {fn['offset']}",
            "",
            "~~~text",
            *fn["body"],
            "~~~",
            "",
        ]
    HASM_CLOSURE_OUT.write_text("\n".join(out) + "\n", encoding="utf-8")
    print(f"Wrote {HASM_CLOSURE_OUT} ({HASM_CLOSURE_OUT.stat().st_size} bytes), functions={len(included)}")

def main():
    if not SOURCE.is_file():
        raise SystemExit(f"missing source archive: {SOURCE}")
    with gzip.open(SOURCE, "rt", encoding="utf-8", errors="replace") as stream:
        lines = stream.read().splitlines()

    out = [
        "# Continued original-source trace — catalogue, naming and network",
        "",
        "Generated from original-app-pseudo.js.gz (Hermes HBC99 reconstructed pseudo-source).",
        "This is navigation evidence, not original JavaScript; decompiler closure/register names may be imperfect.",
        f"Source lines: {len(lines)}",
        "",
        "## Function marker search",
        "",
    ]

    for name in FUNCTIONS:
        marker = "Original name: " + name
        hits = [i for i, line in enumerate(lines) if marker in line]
        out += [f"### Function: {name}", f"Occurrences: {len(hits)}", ""]
        if not hits:
            out += ["No matching Original name marker found.", ""]
            continue
        for n, index in enumerate(hits[:3], 1):
            after = (
                1800 if name == "DetailsScreen" else
                900 if name == "RecordingsScreen" else
                680 if name == "SortByView" else
                740 if name == "TagsScreen" else
                820 if name == "gotData" else
                520 if name == "ExportScreen" else
                310 if name == "RenderSection" else
                150 if name == "NamingPatternToken" else
                85 if name in ("getSubscription", "isPaidSubscriber") else
                280 if name == "onToggleTag" else
                70 if name == "calculateAllTags" else
                260 if name in ("zip", "zipFolder", "zipFiles", "zipWithPassword", "zipFolderWithPassword", "zipFilesWithPassword", "getUncompressedSize", "normalizeFilePath", "isPasswordProtected") else
                900 if name == "exportRecordingToServer" else
                420 if name in ("doShare", "deletePaths", "sqlite", "runSqlSync", "runSql", "xlsx") else
                500 if name == "?anon_0_onSubmit" else
                1100 if name == "prepareExport" else
                740 if name == "sharePaths" else
                320 if name == "getNetworkUpdates" else
                280 if name == "makePath" else
                260 if name == "?anon_2_getWiFiUpdates" else
                300 if name == "getUpdates" else
                220 if name in ("getFormatOptions",) else
                190 if name == "startScan" else 92
            )
            out += [
                f"#### Occurrence {n}: line {index+1}", "",
                "~~~text", clip(lines, index+1, 8, after), "~~~", "",
            ]

    # Keep a wider ancestry window for the export submit callback. The callback's
    # lexical parent is needed to resolve the final sharePaths argument.
    target_hits = [i for i, line in enumerate(lines)
                   if "Original name: ?anon_0_onSubmit" in line]
    if target_hits:
        # Select the occurrence whose immediate enclosing async function is named onSubmit.
        target = next((i for i in target_hits if any(
            "Original name: onSubmit" in lines[j]
            for j in range(max(0, i - 30), i))), target_hits[0])
        lo = max(0, target - 5000)
        out += [
            "## Export submit callback ancestry window",
            "",
            f"Target pseudo-source line: {target+1}",
            "This wider source window identifies the enclosing component and closure-slot producer.",
            "",
            "### Nearby function markers",
            "",
        ]
        for i in range(lo, target + 1):
            if "Original name:" in lines[i]:
                out.append(f"{i+1}: {lines[i].strip()}")
        out += ["", "### Source window", "", "~~~text",
                clip(lines, target+1, 5000, 140), "~~~", ""]

    out += ["## String / operation anchors", ""]
    for term in ANCHORS:
        hits = [i for i, line in enumerate(lines) if term.casefold() in line.casefold()]
        out += [f"### Anchor: {term}", f"Occurrences: {len(hits)}", ""]
        if not hits:
            out += ["No literal occurrence found.", ""]
            continue
        out += [
            "First source locations: " + ", ".join(str(i+1) for i in hits[:30]),
            "",
        ]
        for n, index in enumerate(hits[:5], 1):
            after = (
                120 if term in ("reScanAndLoadWifiList", "addCachedNamesValue",
                                "MAX_TAG_LENGTH", "checkReserved") else
                80 if term.startswith("recordings.sortOptions.") or term.startswith("tagsScreen.") else
                26
            )
            out += [
                f"#### Match {n}: line {index+1} (near {owner_marker(lines, index)})", "",
                "~~~text", clip(lines, index+1, 6, after), "~~~", "",
            ]

    OUT.write_text("\n".join(out) + "\n", encoding="utf-8")
    extract_hasm_probe()
    extract_hasm_closure_trace()
    print(f"Wrote {OUT} ({OUT.stat().st_size} bytes)")
    for name in FUNCTIONS:
        print(f"{name}: {sum(('Original name: ' + name) in line for line in lines)} marker(s)")

if __name__ == "__main__":
    main()
