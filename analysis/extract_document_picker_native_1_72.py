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
        "## Asset-size and cursor-related source references",
        "",
        f"Matching source lines: {len(hits)}",
        "",
    ]
    report.extend(f"- {p}:{line_no}: {text}" for p, line_no, text in hits)
    report.extend([
        "",
        "## Interpretation requirements",
        "",
        "Do not conclude that every picker result has a positive numeric size merely because the JS wrapper reads asset.size. Confirm whether the native module:",
        "",
        "1. Queries ContentResolver / OpenableColumns.SIZE, and how it handles a missing column or null cursor.",
        "2. Emits the size key unconditionally, emits null, or omits the key when metadata is unavailable.",
        "3. Converts the cursor value to a JavaScript number or string.",
        "4. Uses a separate file-length fallback for local/content URIs.",
        "",
        "The RouteEditor comparison is against the captured closure state slot 24, whose initial value and point-label writes are established in ROUTE_EDITOR_AND_LINEAR_REFERENCING_1.72.md. This native trace determines whether normal Android picker metadata usually supplies a value that reaches that comparison; actual providers can still vary.",
        "",
        "**Static result:** extracted the exact Expo DocumentPicker native code bundled in APK 1.72. Whether an individual Android content provider exposes a usable size remains provider/runtime dependent.",
        "",
    ])
    report_path = output / "DOCUMENT_PICKER_ASSET_SIZE_NATIVE_TRACE_1.72.md"
    report_path.write_text("\n".join(report), encoding="utf-8")
    print(f"Classes copied: {len(classes)}")
    print(f"Asset-size related Smali lines: {len(hits)}")
    print(f"Report: {report_path}")


if __name__ == "__main__":
    main()
