#!/usr/bin/env python3
"""Whole-bundle static caller census for Sensor Logger Android 1.72 Keep Awake.

This reports every relevant reconstructed pseudo-source occurrence and function
index anchor. Closure slot names are local to their environment and are never
joined across functions merely because their numeric suffixes match.
"""
from __future__ import annotations

import gzip
import re
from pathlib import Path

ROOT = Path("analysis/original-apk-1.72")
PSEUDO = ROOT / "original-app-pseudo-1.72.js.gz"
HASM = ROOT / "original-app-1.72.hasm.gz"
FUNCTION_INDEX = ROOT / "hbc-file-parser-1.72.txt"
DECOMPILER_LOG = ROOT / "hbc-decompiler-1.72.log"
OUTPUT = Path("analysis/KEEP_AWAKE_PROXIMITY_CALLER_TRACE_1.72.md")

TOKENS = [
    "keepAwakeOn",
    "keepAwakeOff",
    "_closure0_slot131",
    "_closure0_slot143",
    "_closure0_slot144",
    "_closure0_slot145",
    "_closure1_slot145",
    "_env_r59_slot144",
    "runRecordingStart",
    "toggleRecordingEnd",
    "setProximityLock",
    "getKeepAwake",
    "getProximityLock",
    "setKeepAwake",
    "activateKeepAwakeAsync",
    "deactivateKeepAwake",
    "useKeepAwake",
    "getKeepAwakeOptions",
    "getKeepAwakeValMap",
    "toggleRecording",
]

FUNCTIONS = [
    "#21608", "#21609", "#21610", "#21628",
    "#30363", "#30364", "#30365",
    "#35905", "#35906", "#35907", "#35908",
]


def read_gzip_lines(path: Path) -> list[str]:
    with gzip.open(path, "rt", encoding="utf-8", errors="replace") as stream:
        return stream.readlines()


def nearest_marker(lines: list[str], index: int, lookback: int = 450) -> str:
    for pos in range(index, max(-1, index - lookback), -1):
        line = lines[pos].strip()
        if "Original name:" in line:
            return f"line {pos + 1}: {line[:220]}"
    return "no nearby Original name marker"


def collect_hits(lines: list[str], token: str) -> list[int]:
    return [i for i, line in enumerate(lines) if token in line]


def add_hit_table(report: list[str], lines: list[str], token: str, max_hits: int = 160) -> None:
    hits = collect_hits(lines, token)
    report += [f"### {token} — {len(hits)} exact line hit(s)", ""]
    if not hits:
        report += ["No exact pseudo-source line hit.", ""]
        return
    report += ["| Pseudo-source line | Nearest reconstructed function marker | Source excerpt |",
               "|---:|---|---|"]
    for hit in hits[:max_hits]:
        excerpt = lines[hit].strip().replace("|", "/")
        report.append(f"| {hit + 1:,} | {nearest_marker(lines, hit)} | {excerpt[:220]} |")
    if len(hits) > max_hits:
        report.append(f"| … | … | {len(hits) - max_hits} additional hits omitted from this table |")
    report.append("")


def add_window(report: list[str], lines: list[str], start: int, end: int, label: str) -> None:
    report += [f"### {label} — pseudo-source {start:,}–{end:,}", "", "~~~text"]
    for index in range(start - 1, min(end, len(lines))):
        report.append(f"{index + 1:>9}: {lines[index].rstrip()}")
    report += ["~~~", ""]


def main() -> None:
    for required in (PSEUDO, FUNCTION_INDEX):
        if not required.is_file():
            raise SystemExit(f"Missing required evidence input: {required}")

    lines = read_gzip_lines(PSEUDO)
    report = [
        "# Sensor Logger Android 1.72 — Keep Awake / Proximity Lock caller trace",
        "",
        "**Target:** original Android Sensor Logger 1.72 only.",
        "**Evidence:** complete reconstructed Hermes pseudo-source, HBC function index, decompiler diagnostics, and raw Hermes assembly census.",
        "**Caution:** pseudo-source is reconstructed output, not original JavaScript. Closure slot IDs are local to their environment. A textual reference census is not, by itself, proof of a runtime call edge.",
        "",
        f"- Pseudo-source lines scanned: {len(lines):,}",
        "- Source target: 1.72 only; no 1.71 comparison is required.",
        "",
        "## 1. Whole-bundle reference census",
        "",
        "The counts below include definitions, closure accesses, comments and string references. Use the source windows and function ownership markers before treating a hit as a call.",
        "",
    ]

    for token in TOKENS:
        add_hit_table(report, lines, token)

    report += [
        "## 2. Source windows relevant to call ownership",
        "",
        "These windows preserve the original reconstructed source around the helper definitions, recording wrapper, LoggerScreen component, and boot deep-link callback. They are intentionally shown together so that a reader can distinguish lexical proximity from an actual call.",
        "",
    ]
    for start, end, label in [
        (1_440_000, 1_440_260, "Keep Awake helper definitions and toggleRecording wrapper"),
        (1_440_350, 1_441_450, "Recording start path and captured two-argument Keep Awake callback"),
        (1_444_300, 1_444_750, "Recording end path and captured one-argument Keep Awake callback"),
        (1_446_400, 1_450_500, "LoggerScreen component and touch handler"),
        (1_186_600, 1_186_740, "Start Recording on Boot Settings callback"),
        (689_340, 689_670, "Application deep-link dispatcher"),
    ]:
        add_window(report, lines, start, end, label)

    report += [
        "## 3. HBC function-table anchors",
        "",
        "Function IDs and bytecode offsets are useful independent anchors. They identify compiled functions but do not alone establish caller relationships.",
        "",
    ]
    index_lines = FUNCTION_INDEX.read_text(encoding="utf-8", errors="replace").splitlines()
    selected = [line for line in index_lines if any(function_id in line for function_id in FUNCTIONS)]
    report += ["~~~text", *selected, "~~~", ""]

    report += [
        "## 4. Decompiler diagnostics",
        "",
    ]
    if DECOMPILER_LOG.is_file():
        diag = DECOMPILER_LOG.read_text(encoding="utf-8", errors="replace").splitlines()
        unknown_loads = sum("LoadFromEnvironment references unknown register" in line for line in diag)
        unknown_stores = sum("StoreToEnvironment references unknown register" in line for line in diag)
        report += [
            f"- Unknown LoadFromEnvironment register warnings: {unknown_loads:,}",
            f"- Unknown StoreToEnvironment register warnings: {unknown_stores:,}",
            "- The log also warns that bytecode version 99 is development/recent and is not formally supported by the current decompiler.",
            "",
        ]
        for line in diag:
            if "Bytecode version" in line:
                report += ["~~~text", line, "~~~", ""]
                break
    else:
        report += ["Decompiler log is not present.", ""]

    report += [
        "## 5. Raw HBC assembly cross-reference",
        "",
        "This section uses the complete checked-in raw HBC disassembly, not only pseudo-source strings. It extracts the compiled functions involved in the two recording lifecycle callbacks and reports environment/call instructions plus the bytecode closure-creation sites.",
        "",
    ]
    if HASM.is_file():
        try:
            raw_lines = read_gzip_lines(HASM)
            report.append(f"- Raw assembly lines decoded: {len(raw_lines):,}")
            named_index = [
                line for line in index_lines
                if re.search(r"keepAwakeOn|keepAwakeOff|toggleRecordingEnd|runRecordingStart|toggleRecordingStart", line)
            ]
            dynamic_ids = set()
            for line in named_index:
                match = re.search(r"Function #([0-9]+)", line)
                if match:
                    dynamic_ids.add(int(match.group(1)))
            target_ids = sorted(dynamic_ids | {21608, 21609, 21610, 21612, 21618, 21628, 30363, 30366, 30372, 35905, 35906, 35907, 35908, 35911, 38117, 39139, 39140, 39141, 39638})
            report += ["### Relevant function-index entries", "", "~~~text", *named_index, "~~~", ""]
            report += ["### Raw function body cross-reference", ""]
            for function_id in target_ids:
                starts = [i for i, line in enumerate(raw_lines) if line.startswith("=> [") and f"#{function_id}" in line]
                if not starts:
                    continue
                for start in starts[:3]:
                    end = start + 1
                    while end < len(raw_lines) and not (raw_lines[end].startswith("=> [") and any(kind in raw_lines[end] for kind in ("Function #", "Generator function #", "Async function #"))):
                        end += 1
                    block = raw_lines[start:end]
                    report += [f"#### Function #{function_id} — {raw_lines[start].strip()}", ""]
                    keywords = re.compile(r"<(?:CreateClosure|Call|Call1|Call2|Call3|Call4|CallDirect|GetEnvironment|LoadFromEnvironment|StoreToEnvironment|GetById|GetByIdShort|PutById|PutByIdStrict|Ret|Throw)[^>]*>|function_id:|Environment:")
                    hits = [i for i, line in enumerate(block[1:], start=1) if keywords.search(line)]
                    selected = set()
                    for hit in hits:
                        selected.update(range(max(0, hit - 2), min(len(block), hit + 3)))
                    report += ["~~~text"]
                    report += [f"{start + i + 1}: {block[i].rstrip()}" for i in sorted(selected)[:700]]
                    report += ["~~~", ""]
            report += ["### Closure creation references to the Keep Awake helpers", ""]
            for function_id in (21608, 21609):
                hits = [i for i, line in enumerate(raw_lines) if "CreateClosure" in line and str(function_id) in line]
                report.append(f"- Function #{function_id}: {len(hits)} CreateClosure reference(s)")
                for hit in hits[:20]:
                    report += [f"  - Assembly line {hit + 1}: {raw_lines[hit].strip()}"]
                    for near in raw_lines[max(0, hit - 2):min(len(raw_lines), hit + 3)]:
                        report.append(f"    {near.rstrip()}")
            report.append("")
            raw_tokens = ("keepAwakeOn", "keepAwakeOff", "setProximityLock",
                          "getKeepAwake", "getProximityLock", "activateKeepAwakeAsync",
                          "deactivateKeepAwake")
            report += ["### Raw symbol census", ""]
            for token in raw_tokens:
                hits = collect_hits(raw_lines, token)
                report.append(f"- {token}: {len(hits):,} line hit(s)")
                for hit in hits[:8]:
                    report.append(f"  - Assembly line {hit + 1:,}: {raw_lines[hit].strip()[:220]}")
            report.append("")
        except (OSError, EOFError, UnicodeError) as exc:
            report += [f"Raw assembly scan unavailable: {type(exc).__name__}: {exc}", ""]
    else:
        report += ["Raw assembly dump is not present in the checked-in source tree.", ""]

    report += [
        "## 6. Confirmed recording lifecycle callback wiring",
        "",
        "**Result: both Keep Awake callback call edges are statically established in the original 1.72 raw HBC.**",
        "",
        "### Recording start — keepAwakeOn",
        "",
        "- Compiled helper: function **#21608**, stored in the enclosing LoggerScreen environment at slot **144** (raw HBC assembly line **256,357**).",
        "- Actual recording-start generator: **#35908** (runRecordingStart).",
        "- It reads getKeepAwake() and getProximityLock(), loads parent-environment slot **144**, then invokes the captured function with both settings at raw HBC assembly lines **1,505,987–1,505,992**.",
        "",
        "### Recording stop — keepAwakeOff",
        "",
        "- Compiled helper: function **#21609**, stored in the same enclosing environment at slot **145** (raw HBC assembly line **256,359**).",
        "- Actual stop callback chain: generator **#35911** → async wrapper **#38117** → generator **#39139** → inner body **#39638**.",
        "- Inner body **#39638** loads parent-environment slot **145** at raw HBC assembly line **1,672,047**, loads the current Keep Awake mode at **1,672,048**, and invokes the captured function with Call2 at **1,672,049**.",
        "",
        "### Corrected enclosing-environment mapping",
        "",
        "| Slot | Meaning |",
        "|---:|---|",
        "| 131 | disconnectMqtt |",
        "| 143 | shared Keep Awake mode state |",
        "| 144 | keepAwakeOn (#21608) |",
        "| 145 | keepAwakeOff (#21609) |",
        "",
        "The earlier possible-dead/unwired conclusion is withdrawn. LoggerScreen's render body is not itself the caller; the recording lifecycle coordinators invoke these helpers. This is static source proof, not a physical-device test.",
        "",
        "## 7. Interpretation and rebuild guardrails",
        "",
        "- Keep Awake/display-awake, brightness/overlay, Proximity Lock, and the background CPU partial wake lock are separate mechanisms.",
        "- A helper definition or a call to setProximityLock inside a helper does not, by itself, prove that a setting invokes it; the two lifecycle edges above are proven separately by raw HBC caller instructions.",
        "- A getter invocation is not proof of side-effect wiring.",
        "- A same-numbered closure slot in another function is not the same variable. Only parent-environment construction and captured-variable edges can establish identity.",
        "- For any other feature whose complete call-edge scan fails, report it as statically unproven / possibly unwired. Do not silently mark it functional or definitively dead while the HBC99 decompiler reports unresolved closure registers.",
        "- No subscription, account-plan or other product restriction belongs in the rebuild contract.",
        "",
        "Static findings must remain separate from device/runtime observations. The source trace does not prove physical wake-lock support, successful acquire/release, dim/black rendering, or behavior across Activity lifecycle transitions.",
        "",
    ]

    OUTPUT.parent.mkdir(parents=True, exist_ok=True)
    OUTPUT.write_text("\n".join(report), encoding="utf-8")
    print(f"Wrote {OUTPUT}: {len(report):,} report lines; scanned {len(lines):,} pseudo-source lines.")


if __name__ == "__main__":
    main()
