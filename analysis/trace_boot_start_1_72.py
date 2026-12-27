#!/usr/bin/env python3
"""Trace Sensor Logger Android 1.72 Start Recording on Boot path."""
from __future__ import annotations

import argparse
import gzip
import re
import xml.etree.ElementTree as ET
from pathlib import Path

SOURCE = Path("analysis/original-apk-1.72/original-app-pseudo-1.72.js.gz")
MANIFEST = Path("analysis/original-apk-1.72/apktool-text/AndroidManifest.xml")
OUT = Path("analysis/LOCAL_ANDROID_BOOT_START_TRACE_1.72.md")
ANDROID = "{http://schemas.android.com/apk/res/android}"

WINDOWS = [
    ("setupRecordOnBoot helper and marker writer", 1173550, 1173675,
     "Named helper; includes the marker writer and preference-clearing branch."),
    ("URL handler enclosing scope and injected recording-action dispatcher", 684500, 684760,
     "Trace the assignment that creates the callback captured by handleUrl as _closure0_slot53. Closure slot numbers are local to the same parent environment."),
    ("URL handler enclosing scope and injected recording-action dispatcher", 688700, 689360,
     "The outer function scope in which handleUrl is created; inspect the captured closure slot used for start/stop/toggle actions."),
    ("Application deep-link URL handler", 689320, 690650,
     "The application URL callback distinguishes sensorlogger://boot from study/start and other app links. Follow the boot-specific branch to its actual recording-start action."),
    ("Settings renderer closure environment", 1181634, 1181755,
     "Parent Settings renderer and captured closure values."),
    ("Start Recording on Boot toggle handler", 1186610, 1186735,
     "Persists recordOnBoot, removes the marker when disabled, and invokes a captured callback on the enabled path."),
    ("Boot marker path construction", 1187025, 1187085,
     "Constructs the DocumentDirectory/boot marker path."),
    ("LoggerScreen recording-state initialization", 1446500, 1446530,
     "Identifies the first LoggerScreen state value, its clean initial value and its captured state value used by the autoStart consumer."),
    ("LoggerScreen autoStart action consumer", 1448788, 1448850,
     "Reads and clears the shared action, handles start/stop idempotently against current recording state, and dispatches the toggle helper."),
    ("toggleRecording start/end routing", 1440280, 1440320,
     "Branches on the current recording-state argument and invokes the start or end helper slot."),
    ("toggleRecordingStart and runRecordingStart bindings", 1440360, 1440570,
     "Names the start helper and follows its binding to runRecordingStart."),
    ("toggleRecordingEnd and end-helper binding", 1444318, 1444350,
     "Names the LoggerScreen end helper; paired with the slot assignment near 1,444,835."),
    ("toggleRecordingEnd closure-slot assignment", 1444825, 1444840,
     "Shows the assignment of the completed toggleRecordingEnd function to the parent closure slot used by toggleRecording."),
]

def markers(lines: list[str], idx: int, lookback: int = 450) -> str:
    hits = []
    for i in range(max(0, idx-lookback), idx+1):
        m = re.search(r"Original name:\s*([^,;]+)", lines[i])
        if m:
            hits.append((i+1, m.group(1).strip()))
    return "; ".join(f"{name} (line {n})" for n, name in hits[-8:]) or "No nearby function marker."

def window(lines: list[str], start: int, end: int) -> list[str]:
    return [f"{i+1:>8}: {lines[i][:1600]}" for i in range(max(0, start-1), min(len(lines), end))]

def attr(node: ET.Element, name: str) -> str:
    return node.get(ANDROID + name, "")

def read_manifest(path: Path) -> tuple[list[str], list[dict[str, object]], list[str], str]:
    root = ET.parse(path).getroot()
    package = root.get("package", "(missing)")
    permissions = sorted({
        node.get(ANDROID + "name", "")
        for node in root
        if node.tag.rsplit("}", 1)[-1] in {"uses-permission", "uses-permission-sdk-23"}
    } - {""})
    app = next((node for node in root if node.tag.rsplit("}", 1)[-1] == "application"), None)
    if app is None:
        raise SystemExit("Decoded 1.72 manifest has no application element.")
    components = []
    for node in app:
        kind = node.tag.rsplit("}", 1)[-1]
        if kind not in {"activity", "activity-alias", "service", "receiver", "provider"}:
            continue
        actions = []
        filters = []
        for filt in node:
            if filt.tag.rsplit("}", 1)[-1] != "intent-filter":
                continue
            one = []
            for child in filt:
                if child.tag.rsplit("}", 1)[-1] == "action":
                    value = attr(child, "name")
                    if value:
                        actions.append(value)
                        one.append(value)
            if one:
                filters.append(one)
        components.append({
            "kind": kind, "name": attr(node, "name") or "(unnamed)",
            "enabled": attr(node, "enabled") or "(default)",
            "exported": attr(node, "exported") or "(default)",
            "actions": actions, "filters": filters,
        })
    boot_actions = {
        "android.intent.action.BOOT_COMPLETED",
        "android.intent.action.LOCKED_BOOT_COMPLETED",
        "android.intent.action.QUICKBOOT_POWERON",
    }
    receivers = [c for c in components if c["kind"] == "receiver" and set(c["actions"]) & boot_actions]
    rows = [
        "## Decoded original 1.72 AndroidManifest.xml", "",
        f"- Package: {package}",
        f"- RECEIVE_BOOT_COMPLETED permission: {'present' if 'android.permission.RECEIVE_BOOT_COMPLETED' in permissions else 'absent'}",
        "", "### Declared components and intent-filter actions", "",
        "| Component | Name | Enabled | Exported | Actions |",
        "|---|---|---|---|---|",
    ]
    for c in components:
        rows.append(f"| {c['kind']} | {c['name']} | {c['enabled']} | {c['exported']} | {'; '.join(c['actions']) or '—'} |")
    rows += ["", "### Boot-receiver finding", "",
             f"- Declared receiver components: {sum(c['kind'] == 'receiver' for c in components)}",
             f"- Receivers declaring a standard boot action: {len(receivers)}"]
    if receivers:
        for c in receivers:
            rows.append(f"- {c['name']}: {', '.join(sorted(set(c['actions']) & boot_actions))}")
    else:
        rows.append("- No manifest-declared receiver has a standard Android boot action.")
    rows += ["", "### Declared permissions", ""] + [f"- {p}" for p in permissions]
    return rows, components, permissions, package

def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--decoded-apk", type=Path, required=True)
    args = ap.parse_args()
    manifest = args.decoded_apk / "AndroidManifest.xml"
    if not SOURCE.is_file() or not manifest.is_file():
        raise SystemExit("Missing original 1.72 pseudo-source or decoded base-APK manifest.")
    with gzip.open(SOURCE, "rt", encoding="utf-8", errors="replace") as stream:
        lines = stream.read().splitlines()

    report = [
        "# Sensor Logger Android 1.72 — Start Recording on Boot trace", "",
        "**Target:** original Android Sensor Logger 1.72 only.",
        "**Evidence:** reconstructed 1.72 Hermes pseudo-source, decoded original 1.72 base-APK manifest, and complete base-APK Smali scan.",
        "**Caution:** pseudo-source is decompiler output, not original JavaScript. Line labels are source locators, not HBC byte offsets. Smali is DEX disassembly.",
        "", f"- Pseudo-source lines: {len(lines):,}",
        "- Decoded manifest is retained at analysis/original-apk-1.72/apktool-text/AndroidManifest.xml.",
        "", "## 1. Relevant 1.72 source windows", "",
    ]
    for title, start, end, why in WINDOWS:
        report += [
            f"### {title}", "", f"- Pseudo-source positions: {start:,}–{end:,}",
            f"- Purpose: {why}", f"- Nearby function markers: {markers(lines, start-1)}",
            "", "~~~text", *window(lines, start, end), "~~~", "",
        ]

    report += ["## 2. Full-bundle boot-symbol census", "",
               "These hits locate code and strings; they do not prove Android broadcast registration.", ""]
    for symbol in ["setupRecordOnBoot", "sensorlogger://boot", "recordOnBoot",
                   "setRecordOnBoot", "safeUnlink", "BOOT_COMPLETED",
                   "LOCKED_BOOT_COMPLETED", "RECEIVE_BOOT_COMPLETED"]:
        hits = [i for i, line in enumerate(lines) if symbol.lower() in line.lower()]
        report += [f"### {symbol} — {len(hits)} source-line hit(s)", ""]
        for idx in hits[:30]:
            report += [f"- Line {idx+1}; nearest markers: {markers(lines, idx, 700)}",
                       "~~~text", *window(lines, max(1, idx-7), min(len(lines), idx+10)), "~~~", ""]
        if len(hits) > 30:
            report += [f"- Omitted {len(hits)-30} further hits.", ""]

    manifest_rows, components, permissions, package = read_manifest(manifest)
    report += manifest_rows

    report += ["", "## 3. Complete base-APK Smali boot-token scan", "",
               "Every decoded Smali file is scanned, not only the previously selected acquisition classes. Dependency/library hits are not automatically app-owned boot handling.", ""]
    rx = re.compile(r"BOOT_COMPLETED|LOCKED_BOOT_COMPLETED|QUICKBOOT_POWERON|RECEIVE_BOOT_COMPLETED|sensorlogger://boot|ACTION_BOOT_COMPLETED", re.I)
    smali_files = sorted(args.decoded_apk.rglob("*.smali"))
    hits = []
    for path in smali_files:
        try:
            body = path.read_text(encoding="utf-8", errors="replace").splitlines()
        except OSError:
            continue
        for line_no, line in enumerate(body, 1):
            if rx.search(line):
                hits.append((str(path.relative_to(args.decoded_apk)), line_no, line.strip()))
    report += [f"- Smali files scanned: {len(smali_files):,}",
               f"- Matching Smali lines: {len(hits):,}", ""]
    if hits:
        report += ["| File | Line | Match |", "|---|---:|---|"]
        for path, number, line in hits:
            report.append(f"| {path} | {number} | {line[:250].replace('|', '/')} |")
    else:
        report.append("No boot-broadcast or boot-deep-link tokens were found in decoded Smali.")

    boot_actions = {"android.intent.action.BOOT_COMPLETED",
                    "android.intent.action.LOCKED_BOOT_COMPLETED",
                    "android.intent.action.QUICKBOOT_POWERON"}
    boot_receivers = [c for c in components if c["kind"] == "receiver" and set(c["actions"]) & boot_actions]
    report += ["", "## 4. App-owned boot receiver DEX implementation", ""]
    app_receiver_name = "com.reactlibrary.SenBootReceiver"
    app_receiver = next((c for c in boot_receivers if c["name"] == app_receiver_name), None)
    receiver_path = None
    if app_receiver:
        descriptor = "L" + app_receiver_name.replace(".", "/") + ";"
        receiver_body = None
        for candidate in smali_files:
            try:
                candidate_body = candidate.read_text(encoding="utf-8", errors="replace")
            except OSError:
                continue
            if any(descriptor in line for line in candidate_body.splitlines()[:20]):
                receiver_path, receiver_body = candidate, candidate_body
                break
        if receiver_path and receiver_body is not None:
            receiver_lines = receiver_body.splitlines()
            report += [
                f"- Manifest component: {app_receiver_name}",
                f"- Enabled: {app_receiver['enabled']}; exported: {app_receiver['exported']}",
                f"- Intent actions: {', '.join(app_receiver['actions'])}",
                f"- Declared RECEIVE_BOOT_COMPLETED: {'yes' if 'android.permission.RECEIVE_BOOT_COMPLETED' in permissions else 'no'}",
                f"- DEX source: {receiver_path.relative_to(args.decoded_apk)} ({len(receiver_lines)} lines)",
                "",
                "~~~smali",
                *receiver_lines,
                "~~~",
                "",
            ]
        else:
            report += [f"- Manifest declares {app_receiver_name}, but its Smali descriptor was not located in the decoded base APK.", ""]
    else:
        report += ["- No app-owned com.reactlibrary.SenBootReceiver with a standard boot action is declared.", ""]

    report += ["", "## 5. Recording-action dispatcher closure binding census", "",
               "Closure slot IDs are local to the function/environment. The following matches are restricted to the reconstructed parent scope around handleUrl, rather than joining same-numbered slots from unrelated modules.", ""]
    for idx, line in enumerate(lines):
        if 680_000 <= idx + 1 <= 690_650 and "_closure0_slot53" in line:
            report += [f"### Enclosing-module reference at pseudo-source line {idx+1}", "",
                       "~~~text", *window(lines, max(1, idx-14), min(len(lines), idx+19)), "~~~", ""]

    report += ["", "## 6. Auto-start state object and consumer census", "",
               "The deep-link callback is named setAutoStart. It writes the incoming action string to the shared _closure0_slot52 object's action field and calls internalClear with an increment function. This census searches only the same reconstructed parent-module range so closure slot IDs from unrelated modules are not mixed.", ""]
    for symbol in ["_closure0_slot52", "_closure0_slot53", "setAutoStart", "internalClear", "autoStart", "recordingAction", "action"]:
        hits = [idx for idx in range(len(lines))
                if 680_000 <= idx + 1 <= 690_650 and symbol in lines[idx]]
        report += [f"### {symbol} — {len(hits)} parent-module hit(s)", ""]
        for idx in hits[:80]:
            report += [f"- Pseudo-source line {idx+1}; nearest markers: {markers(lines, idx, 500)}",
                       "~~~text", *window(lines, max(1, idx-10), min(len(lines), idx+16)), "~~~", ""]
        if len(hits) > 80:
            report += [f"- Omitted {len(hits)-80} additional parent-module hits.", ""]

    report += ["", "## 7. Full-bundle autoStart consumer census", "",
               "The parent-module census above identifies the exported autoStart getter and setAutoStart writer. This second search follows references across the complete reconstructed 1.72 bundle; cross-module closure slot IDs are not joined, and a string/property hit is only a locator until its call site is read.", ""]
    for symbol in ["autoStart", "setAutoStart", "getAutoStart", "internalClear", "recordOnBoot"]:
        hits = [idx for idx, source_line in enumerate(lines) if symbol in source_line]
        report += [f"### {symbol} — {len(hits)} full-bundle source-line hit(s)", ""]
        for idx in hits[:100]:
            report += [f"- Pseudo-source line {idx+1}; nearest markers: {markers(lines, idx, 700)}",
                       "~~~text", *window(lines, max(1, idx-9), min(len(lines), idx+14)), "~~~", ""]
        if len(hits) > 100:
            report += [f"- Omitted {len(hits)-100} additional hits.", ""]

    # The receiver calls d23.n(File) to read the marker. Retain the reader and
    # resolve the obfuscated React Native Blob Util delegate by DEX descriptor.
    boot_support = Path("analysis/original-apk-1.72/native-smali/boot-support")
    boot_support.mkdir(parents=True, exist_ok=True)
    (boot_support / "SenBootReceiver.smali").write_text(receiver_body or "", encoding="utf-8")
    support_descriptors = {
        "Lcom/ReactNativeBlobUtil/ReactNativeBlobUtil;": "ReactNativeBlobUtil.smali",
        "Ld23;": "d23.smali",
        "Ll37;": "l37.smali",
        "Ls37;": "s37.smali",
    }
    for descriptor, output_name in support_descriptors.items():
        for candidate in smali_files:
            try:
                candidate_body = candidate.read_text(encoding="utf-8", errors="replace")
            except OSError:
                continue
            class_decl = next((line.strip() for line in candidate_body.splitlines()[:20]
                               if line.strip().startswith(".class ")), "")
            if class_decl.endswith(descriptor):
                target = boot_support / output_name
                target.write_text(candidate_body, encoding="utf-8")
                if descriptor in {"Ll37;", "Ls37;"}:
                    support_lines = candidate_body.splitlines()
                    label = "ReactNativeBlobUtil directory/path constants helper (Ll37)" if descriptor == "Ll37;" else "ReactNativeBlobUtil module delegate (Ls37)"
                    report += ["", f"## {label}", "",
                               f"- DEX source: {candidate.relative_to(args.decoded_apk)} ({len(support_lines)} lines)",
                               "", "~~~smali", *support_lines, "~~~", ""]
                break

    document_dir_hits = []
    for candidate in smali_files:
        try:
            candidate_lines = candidate.read_text(encoding="utf-8", errors="replace").splitlines()
        except OSError:
            continue
        for line_no, source_line in enumerate(candidate_lines, 1):
            if "DocumentDir" in source_line:
                document_dir_hits.append((candidate, line_no, candidate_lines))
    report += ["", "## Full DEX DocumentDir token census", "",
               f"- Matching source lines: {len(document_dir_hits)}", ""]
    for candidate, line_no, candidate_lines in document_dir_hits:
        report += [f"### {candidate.relative_to(args.decoded_apk)}:{line_no}", "", "~~~smali",
                   *candidate_lines[max(0,line_no-7):min(len(candidate_lines),line_no+9)], "~~~", ""]

    files_dir_hits = []
    for candidate in smali_files:
        try:
            candidate_lines = candidate.read_text(encoding="utf-8", errors="replace").splitlines()
        except OSError:
            continue
        for line_no, source_line in enumerate(candidate_lines, 1):
            if "Context;->getFilesDir()Ljava/io/File;" in source_line:
                files_dir_hits.append((candidate, line_no, candidate_lines))
    report += ["", "## 6. Full DEX Context.getFilesDir() call-site census", "",
               f"- Matching call sites: {len(files_dir_hits)}", ""]
    for candidate, line_no, candidate_lines in files_dir_hits:
        report += [f"### {candidate.relative_to(args.decoded_apk)}:{line_no}", "", "~~~smali",
                   *candidate_lines[max(0,line_no-7):min(len(candidate_lines),line_no+9)], "~~~", ""]

    report += ["", "## 9. Static conclusion", ""]
    if app_receiver and receiver_path:
        report.append("The original 1.72 base APK declares the app-owned com.reactlibrary.SenBootReceiver as enabled/exported and subscribes it to BOOT_COMPLETED. Its onReceive() checks the action, reads filesDir/boot using d23.n(File), parses the contents as a URI, then launches ACTION_VIEW with FLAG_ACTIVITY_NEW_TASK. It does not directly start a foreground service or register sensors.")
    elif boot_receivers:
        report.append("The decoded 1.72 manifest declares standard boot-action receivers, but the app-owned Sensor Logger receiver implementation was not found in the decoded base APK. Do not equate framework/library receivers with the app's recording feature.")
    else:
        report.append("The decoded 1.72 manifest declares no receiver with a standard Android boot action. A RECEIVE_BOOT_COMPLETED permission by itself does not register a receiver.")
    report += [
        "",
        "The named setupRecordOnBoot routine writes the UTF-8 payload sensorlogger://boot to a captured file path in one branch, and clears the recordOnBoot preference in the other. The Settings toggle persists the Boolean, deletes DocumentDir/boot when disabled, and invokes a captured setup callback on its enabled path after an original-app Study/subscription branch. That product gate is excluded from the local rebuild.",
        "",
        "The full Smali source for RNBlobUtil's Ll37.d(ReactApplicationContext) proves that DocumentDir is populated from Context.getFilesDir().getAbsolutePath(). Therefore DocumentDir/boot written by the Settings helper and filesDir/boot read by SenBootReceiver are the same app-private file path.",
        "",
        "The JavaScript handleUrl branch recognizes sensorlogger://boot and invokes setAutoStart(\"toggle\") before navigating to Logger; start and stop deep links invoke the same function with start and stop respectively. setAutoStart writes the supplied action string into the shared action object and calls its internalClear update trigger.",
        "",
        "LoggerScreen's recording-state hook initializes the current-recording Boolean to false at pseudo-source lines 1,446,507–1,446,522. Its autoStart consumer at 1,448,798–1,448,843 reads the queued action, clears the action field, then applies idempotent rules: start is ignored if already recording; stop is ignored if not recording; toggle always dispatches. The dispatch calls toggleRecording with the current recording-state Boolean.",
        "",
        "toggleRecording at 1,440,212 branches on that Boolean: false calls _closure0_slot148, the start helper named runRecordingStart at 1,440,554; true calls _closure0_slot155, the function toggleRecordingEnd declared at 1,444,324 and assigned to that slot at 1,444,835. Therefore the boot URI's toggle action reaches the normal LoggerScreen start path when recording is inactive, and the normal stop path if recording is already active. The receiver still does not start acquisition directly.",
        "",
        "This closes the reconstructed static JS/DEX control chain from BOOT_COMPLETED through the marker, ACTION_VIEW, handleUrl, setAutoStart, LoggerScreen state consumer and normal recording start/end coordinator. The exact Settings captured closure _closure1_slot53 → setupRecordOnBoot remains unproven in pseudo-source. No physical-device test confirms that Android delivers the broadcast, allows the Activity launch, or completes a recording start.",
        "",
        "**Rebuild scope:** do not reproduce the original Study/subscription gate. Any local boot-start implementation must be designed around current Android platform rules, explicit user opt-in, permission/state restoration and failure-safe acquisition startup.",
        "",
    ]
    OUT.parent.mkdir(parents=True, exist_ok=True)
    OUT.write_text("\n".join(report), encoding="utf-8")
    print(f"Wrote {OUT}: {OUT.stat().st_size:,} bytes")
    print(f"Manifest package={package}; boot receivers={len(boot_receivers)}; Smali files={len(smali_files)}; token hits={len(hits)}")

if __name__ == "__main__":
    main()
