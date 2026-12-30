#!/usr/bin/env python3
"""Summarize Expo DocumentPicker Android Smali and asset-size field production."""
from __future__ import annotations

import argparse
import pathlib
import re
import shutil
import subprocess


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--decoded-apk", required=True, type=pathlib.Path)
    parser.add_argument("--output-root", required=True, type=pathlib.Path)
    args = parser.parse_args()

    decoded = args.decoded_apk
    output = args.output_root
    output.mkdir(parents=True, exist_ok=True)

    package_dirs = sorted(
        p for root in decoded.glob("smali*")
        for p in root.glob("expo/modules/documentpicker")
        if p.is_dir()
    )
    if not package_dirs:
        (output / "PACKAGE_NOT_FOUND.txt").write_text(
            "No expo/modules/documentpicker directory was found in the decoded 1.72 base APK.\n"
            "Search every DEX Smali tree for the module descriptor before drawing conclusions.\n",
            encoding="utf-8",
        )
        raise SystemExit("Expo DocumentPicker Smali package not found")

    classes: list[pathlib.Path] = []
    for package in package_dirs:
        for source in sorted(package.rglob("*.smali")):
            rel = source.relative_to(decoded)
            dest = output / rel
            dest.parent.mkdir(parents=True, exist_ok=True)
            shutil.copy2(source, dest)
            classes.append(dest)

    # Retain cross-package callers before validating the helper classes below.
    # The DocumentPicker models live under expo/modules/documentpicker, but R8
    # places the provider-query and JS record-mapping helpers elsewhere in DEX.
    global_pattern = re.compile(
        r"DocumentInfo;->|DocumentPickerResult;->|OpenableColumns|COLUMN_SIZE|"
        r"getColumnIndex|getLong|ContentResolver;->query|const-string[^\n]*['\"]size['\"]",
        re.IGNORECASE,
    )
    global_hits: list[tuple[str, int, str]] = []
    referenced_sources: set[pathlib.Path] = set()
    for root in decoded.glob("smali*"):
        for source in sorted(root.rglob("*.smali")):
            for line_no, line in enumerate(source.read_text(encoding="utf-8", errors="replace").splitlines(), 1):
                if global_pattern.search(line):
                    global_hits.append((str(source.relative_to(decoded)), line_no, line.strip()))
                    if ("DocumentInfo;->" in line or "DocumentPickerResult;->" in line
                            or ("->size:Ljava/lang/Long;" in line and "documentpicker" in str(source).lower())):
                        referenced_sources.add(source)
    cross_package_dir = output / "cross-package"
    cross_package_dir.mkdir(parents=True, exist_ok=True)
    copied_cross_paths = []
    for source in sorted(referenced_sources):
        relative = source.relative_to(decoded)
        dest = cross_package_dir / relative
        dest.parent.mkdir(parents=True, exist_ok=True)
        shutil.copy2(source, dest)
        copied_cross_paths.append(str(relative))
    global_index = output / "DOCUMENT_PICKER_GLOBAL_REFERENCE_INDEX.txt"
    global_index.write_text(
        "\n".join(f"{p}:{line_no}: {text}" for p, line_no, text in global_hits) + "\n",
        encoding="utf-8",
    )
    model_candidates = list(output.rglob("DocumentInfo.smali"))
    m72_candidates = list(output.rglob("m72.smali"))
    k72_candidates = list(output.rglob("k72.smali"))
    if not model_candidates or not m72_candidates or not k72_candidates:
        raise AssertionError(
            "DocumentPicker source retention incomplete: "
            f"DocumentInfo={model_candidates}, m72={m72_candidates}, k72={k72_candidates}"
        )
    model_path = model_candidates[0]
    m72_path = m72_candidates[0]
    k72_path = k72_candidates[0]
    model_text = model_path.read_text(encoding="utf-8", errors="replace")
    m72_text = m72_path.read_text(encoding="utf-8", errors="replace")
    k72_text = k72_path.read_text(encoding="utf-8", errors="replace")

    size_start = m72_text.index('const-string v0, "_size"')
    size_end = m72_text.index(":goto_0", size_start)
    size_block = m72_text[size_start:size_end]
    last_modified_start = m72_text.index('const-string v0, "last_modified"')
    last_modified_tail = m72_text[last_modified_start:]
    # Match the actual label declaration, not the earlier branch operand
    # (":cond_1") that jumps to it.
    last_modified_label = re.search(r"(?m)^[ \t]*:cond_1\\b", last_modified_tail)
    if last_modified_label is None:
        raise AssertionError("The last_modified branch label is missing.")
    last_modified_block = last_modified_tail[:last_modified_label.start()]
    if "Cursor;->getColumnIndex(Ljava/lang/String;)I" not in size_block:
        raise AssertionError("The _size column lookup changed.")
    if "Cursor;->isNull(I)Z" not in size_block or "Cursor;->getLong(I)J" not in size_block:
        raise AssertionError("The _size null/value read path changed.")
    if "Long;->valueOf(J)Ljava/lang/Long;" not in size_block:
        raise AssertionError("The _size Long boxing path changed.")
    if "if-eq v0, v10" in size_block or "if-gez v0" in size_block:
        raise AssertionError("The _size column lookup now has an explicit -1 guard; re-audit this report.")
    if "if-eq v0, v10, :cond_1" not in last_modified_block:
        raise AssertionError("The last_modified missing-column guard changed.")
    if '.field public size:Ljava/lang/Long;' not in model_text:
        raise AssertionError("DocumentInfo.size is no longer nullable Long storage.")
    if "DocumentInfo;->getSize()Ljava/lang/Long;" not in k72_text:
        raise AssertionError("The JS-facing record getter no longer reads nullable getSize().")
    if 'const-string v1, "size"' not in k72_text:
        raise AssertionError("The DocumentInfo record schema no longer exposes the size field.")
    if "DocumentInfo;->size:Ljava/lang/Long;" not in k72_text:
        raise AssertionError("The record setter no longer writes the nullable size field.")
    if "DocumentInfo;->copy$default" not in m72_text:
        raise AssertionError("The cache-copy metadata preservation path changed.")

    patterns = re.compile(
        r"OpenableColumns|COLUMN_SIZE|SIZE|size|length|ContentResolver|query\(|"
        r"getColumnIndex|getLong|Cursor|putString|putInt|putLong|putDouble|"
        r"JSONObject;->put|WritableMap;->put",
        re.IGNORECASE,
    )
    hits: list[tuple[str, int, str]] = []
    descriptors = []
    method_rows = []
    for path in classes:
        body = path.read_text(encoding="utf-8", errors="replace")
        rel = str(path.relative_to(output))
        descriptor = next((line.strip() for line in body.splitlines() if line.startswith(".class ")), "descriptor unknown")
        descriptors.append((rel, descriptor))
        method_rows.extend(
            f"- {rel} — {m.group(1)}"
            for m in re.finditer(r"^\.method\s+(.+)$", body, re.M)
        )
        for line_no, line in enumerate(body.splitlines(), 1):
            if patterns.search(line):
                hits.append((rel, line_no, line.strip()))

    report = [
        "# Sensor Logger Android 1.72 — Expo DocumentPicker native asset-size trace",
        "",
        "**Target:** original Android APK 1.72 base APK",
        "**Method:** apktool DEX/Smali decode of the checked-in original APK archive; this report is based on the bundled native implementation, not current upstream Expo source.",
        "**Boundary:** no device picker session was run; provider-specific metadata may still vary at runtime.",
        "",
        "## Extracted classes",
        "",
        f"- Package directories: {len(package_dirs)}",
        f"- Smali classes copied: {len(classes)}",
        "",
        *[f"- {p}: {descriptor}" for p, descriptor in descriptors],
        "",
        "## Native methods",
        "",
        *method_rows,
        "",
        "## Asset-size and cursor-related source references inside DocumentInfo models",
        "",
        f"Matching source lines: {len(hits)}",
        "",
    ]
    report.extend(f"- {p}:{line_no}: {text}" for p, line_no, text in hits)
    report.extend([
        "",
        "## Cross-package references across all DEX Smali trees",
        "",
        f"Global matching lines: {len(global_hits)}",
        f"Referenced Smali source files retained: {len(copied_cross_paths)}",
        "",
    ])
    report.extend(f"- {p}" for p in copied_cross_paths)
    report.extend(["", "### Reference lines", ""])
    report.extend(f"- {p}:{line_no}: {text}" for p, line_no, text in global_hits)
    report.extend([
        "",
        "## Resolved native size-population contract",
        "",
        "The actual 1.72 Expo DocumentPicker module is smali_classes2/m72.smali. Its b(Uri) method queries ContentResolver with a null projection (all provider columns), finds _display_name and _size, and constructs DocumentInfo from those values.",
        "",
        "- If the _size column exists and Cursor.isNull(index) is true, the native method leaves the boxed Long as null and passes that null into DocumentInfo.",
        "- If the _size column exists and is non-null, it calls Cursor.getLong(index), boxes the result with Long.valueOf, and passes that Long into DocumentInfo.",
        "- Unlike the last_modified path in the same method, the _size path does not check whether getColumnIndex returned -1 before calling isNull(index). If a provider omits _size altogether, the native code passes the missing-column index into Cursor.isNull; it does not normalize that case to null. The resulting exception/behavior depends on the Cursor implementation and should be treated as a provider-compatibility failure edge.",
        "- DocumentInfo stores size as java.lang.Long and its getter returns that reference. The k72 record schema exposes a field named size, and its property getter returns DocumentInfo.getSize(); the native bridge does not replace null with zero.",
        "- When copyToCacheDirectory is enabled, m72 copies the selected stream into its cache file and uses DocumentInfo.copy$default to replace the URI while defaulting the other metadata properties. It does not recompute the size from the copied file length; the original nullable/provider size is retained.",
        "",
        "The same m72 method treats last_modified differently: it checks for a missing column and then falls back to File(uri.path).lastModified(), or currentTimeMillis when no file timestamp is available. There is no analogous fallback for _size.",
        "",
        "## Route Editor implication",
        "",
        "The RouteEditor HBC path in ROUTE_EDITOR_AND_LINEAR_REFERENCING_1.72.md first tests asset.size for nullishness, then compares a non-null value against captured slot 24. That slot is initialized to null and reused for the selected label-point index.",
        "",
        "- A provider-supplied positive _size is non-null and therefore reaches the faulty comparison; the fresh-editor null state compares numerically as zero, so a positive size is routed to the too-large warning.",
        "- A provider result whose _size column exists but whose row value is SQL-null becomes DocumentInfo.size = null; the RouteEditor size guard is skipped and the importer can proceed to read/parse.",
        "- A provider that omits _size entirely is not shown to produce a null-size asset; the native code invokes Cursor.isNull(-1) without a guard, creating a separate picker failure edge.",
        "- The optional cache-copy path preserves the provider-reported size instead of obtaining a new size from the cached copy.",
        "",
        "This closes the static JS-to-native data-flow question. The exact behavior of individual DocumentsProviders, Cursor implementations, null/unsupported metadata and visible picker errors still needs a device fixture. The generic record mapper exposes getSize as the size property, but this report does not claim whether a nullable value is represented to JavaScript as null versus an omitted property without tracing the shared record-to-JS serializer runtime.",
        "",
        "**Static result:** native size retrieval and the nullable-data path are traced through the actual bundled APK 1.72 classes; provider-specific runtime behavior remains open.",
        "",
    ])
    report_path = output / "DOCUMENT_PICKER_ASSET_SIZE_NATIVE_TRACE_1.72.md"
    report_path.write_text("\n".join(report), encoding="utf-8")
    print(f"Classes copied: {len(classes)}")
    print(f"Asset-size related Smali lines: {len(hits)}")
    print(f"Cross-package source files retained: {len(copied_cross_paths)}")
    print(f"Report: {report_path}")


if __name__ == "__main__":
    main()
