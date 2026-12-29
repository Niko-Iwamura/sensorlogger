#!/usr/bin/env python3
"""Extract the exact Sensor Logger 1.72 Zstd JNI library from every APK split.

The Android package inventory includes ABI split APKs. Searching only the base
APK can therefore miss native libraries packaged outside base.apk.
"""
from __future__ import annotations

import argparse
import csv
import hashlib
import re
import zipfile
from pathlib import Path, PurePosixPath

LIBRARY_NAME = "libsensorlogger-parquet.so"


def safe_name(value: str) -> str:
    cleaned = re.sub(r"[^A-Za-z0-9._-]+", "_", value).strip("._")
    return cleaned or "apk"


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--apk-root", type=Path, default=Path("output/payload172"))
    parser.add_argument(
        "--output-root",
        type=Path,
        default=Path("output/native-zstd-smali/1.72/native-libraries"),
    )
    args = parser.parse_args()

    apk_root = args.apk_root.resolve()
    output_root = args.output_root
    output_root.mkdir(parents=True, exist_ok=True)

    apks = sorted(apk_root.rglob("*.apk"))
    records: list[dict[str, str | int]] = []
    scan_rows: list[dict[str, str | int]] = []

    for apk in apks:
        relative_apk = apk.relative_to(apk_root)
        try:
            with zipfile.ZipFile(apk) as archive:
                found = 0
                for info in archive.infolist():
                    if info.is_dir():
                        continue
                    member = PurePosixPath(info.filename)
                    parts = member.parts
                    if (
                        len(parts) != 3
                        or parts[0] != "lib"
                        or parts[2] != LIBRARY_NAME
                    ):
                        continue

                    abi = parts[1]
                    data = archive.read(info)
                    digest = hashlib.sha256(data).hexdigest()
                    apk_label = safe_name(apk.stem)
                    destination = (
                        output_root / abi / apk_label / LIBRARY_NAME
                    )
                    destination.parent.mkdir(parents=True, exist_ok=True)
                    destination.write_bytes(data)

                    records.append({
                        "apk": relative_apk.as_posix(),
                        "abi": abi,
                        "archive_member": info.filename,
                        "size_bytes": len(data),
                        "sha256": digest,
                        "elf_magic": "yes" if data.startswith(b"\x7fELF") else "no",
                        "extracted_path": destination.as_posix(),
                    })
                    found += 1

                scan_rows.append({
                    "apk": relative_apk.as_posix(),
                    "status": "exact_library_found" if found else "no_exact_library",
                    "matching_entries": found,
                })
        except (OSError, zipfile.BadZipFile) as exc:
            scan_rows.append({
                "apk": relative_apk.as_posix(),
                "status": f"scan_error: {exc.__class__.__name__}: {exc}",
                "matching_entries": 0,
            })

    manifest = output_root / "exact-library-manifest.tsv"
    with manifest.open("w", encoding="utf-8", newline="") as stream:
        writer = csv.DictWriter(
            stream,
            fieldnames=[
                "apk", "abi", "archive_member", "size_bytes",
                "sha256", "elf_magic", "extracted_path",
            ],
            delimiter="\t",
        )
        writer.writeheader()
        writer.writerows(records)

    scan_manifest = output_root / "apk-scan-manifest.tsv"
    with scan_manifest.open("w", encoding="utf-8", newline="") as stream:
        writer = csv.DictWriter(
            stream,
            fieldnames=["apk", "status", "matching_entries"],
            delimiter="\t",
        )
        writer.writeheader()
        writer.writerows(scan_rows)

    no_match = output_root / "NO_EXACT_LIBRARY_MATCH.md"
    if records:
        no_match.unlink(missing_ok=True)
        print(f"Extracted {len(records)} exact {LIBRARY_NAME} candidate(s).")
        for record in records:
            print(
                f"  ABI={record['abi']} APK={record['apk']} "
                f"SHA256={record['sha256']}"
            )
    else:
        errors = [row for row in scan_rows if str(row["status"]).startswith("scan_error")]
        no_match.write_text(
            "# Exact native library not found in scanned APKs\n\n"
            f"Scanned APK root: {apk_root}\n\n"
            f"APK files scanned: {len(apks)}\n\n"
            f"No archive member matched lib/<ABI>/{LIBRARY_NAME}.\n\n"
            "This is a bounded result for the APK files listed in "
            "apk-scan-manifest.tsv; it does not prove that the library "
            "is absent from another package, downloaded module, or runtime source.\n\n"
            f"Unreadable APKs: {len(errors)}\n",
            encoding="utf-8",
        )
        print(
            f"No exact {LIBRARY_NAME} member found in {len(apks)} APK file(s); "
            "see apk-scan-manifest.tsv."
        )

    print(f"Library manifest: {manifest}")
    print(f"APK scan manifest: {scan_manifest}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
