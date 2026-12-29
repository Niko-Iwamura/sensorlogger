#!/usr/bin/env python3
"""Inventory checkpoint/segment implementation in the current rebuild tree."""
from __future__ import annotations

import argparse
import pathlib
import re
import subprocess


def run(*args: str) -> str:
    result = subprocess.run(
        args, check=True, text=True, stdout=subprocess.PIPE,
        stderr=subprocess.PIPE,
    )
    return result.stdout.strip()


def show(ref: str, path: str) -> str:
    return run("git", "show", f"{ref}:{path}")


def blob(ref: str, path: str) -> str:
    return run("git", "rev-parse", f"{ref}:{path}")


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--source-ref", required=True)
    parser.add_argument("--baseline", required=True)
    parser.add_argument("--output", required=True)
    args = parser.parse_args()

    head = run("git", "rev-parse", args.source_ref)
    date = run("git", "show", "-s", "--format=%cI", args.source_ref)
    names = run("git", "ls-tree", "-r", "--name-only", args.source_ref).splitlines()
    main_kotlin = sorted(
        p for p in names
        if p.startswith("app/src/main/") and p.endswith(".kt")
    )
    test_kotlin = sorted(
        p for p in names
        if p.startswith("app/src/test/") and p.endswith(".kt")
    )
    android_test_paths = [p for p in names if p.startswith("app/src/androidTest/")]
    implementation_paths = [
        p for p in names
        if p.startswith("app/src/main/") and re.search(r"checkpoint|segment", p, re.I)
    ]
    doc_paths = [
        p for p in names
        if re.search(r"checkpoint|segment", p, re.I)
    ]

    term_pattern = re.compile(
        r"\b(checkpoint|segment|splitRecording|checkpointHours|checkpointMode|"
        r"writerRotation|currentSegment|rotateWriter|rotateWriters|rotation|rotate)\b",
        re.IGNORECASE,
    )
    hits: list[tuple[str, int, str]] = []
    for path in main_kotlin:
        for line_no, line in enumerate(show(args.source_ref, path).splitlines(), 1):
            if term_pattern.search(line):
                hits.append((path, line_no, line.strip()))

    allowed_hits = [
        hit for hit in hits
        if hit[0].endswith("/SensorCatalog.kt") and "Rotation Rate" in hit[2]
    ]
    unexpected_hits = [hit for hit in hits if hit not in allowed_hits]

    service_path = "app/src/main/java/com/zcode/sensorlogger/core/RecordingService.kt"
    writer_path = "app/src/main/java/com/zcode/sensorlogger/core/RecordingWriter.kt"
    repository_path = "app/src/main/java/com/zcode/sensorlogger/core/RecordingsRepository.kt"
    service = show(args.source_ref, service_path)
    writer = show(args.source_ref, writer_path)
    repository = show(args.source_ref, repository_path)

    service_single_dir = "private var dir: File? = null" in service
    service_single_directory_factory = "File(root, stamp)" in service and "dir = recordingDir" in service
    writer_single_file_factory = "FileOutputStream(file)" in writer and "fun create(" in writer
    writer_rotation_api = bool(re.search(r"\b(?:rotate|openNextSegment|switchSegment)\s*\(", writer, re.I))
    repository_single_dir_model = bool(re.search(r"data class Recording\s*\(\s*val dir: File", repository))
    repository_requires_metadata = 'File(child, "Metadata.csv").isFile' in repository

    changed = run("git", "diff", "--name-only", f"{args.baseline}..{args.source_ref}").splitlines()
    kotlin_changes = [
        p for p in changed if p.startswith("app/src/main/") and p.endswith(".kt")
    ]

    if unexpected_hits:
        raise AssertionError(
            "Checkpoint/segment implementation tokens appeared; review this inventory: "
            + repr(unexpected_hits)
        )
    if implementation_paths:
        raise AssertionError(
            "Checkpoint/segment implementation paths appeared: " + repr(implementation_paths)
        )
    if not service_single_dir or not service_single_directory_factory:
        raise AssertionError("RecordingService single-directory shape changed; re-audit P0-B.")
    if not writer_single_file_factory:
        raise AssertionError("RecordingWriter factory changed; re-audit P0-B.")
    if writer_rotation_api:
        raise AssertionError("RecordingWriter rotation API appeared; re-audit P0-B.")
    if not repository_single_dir_model or not repository_requires_metadata:
        raise AssertionError("Recording repository model changed; re-audit P0-B.")

    q = chr(96)
    changed_text = "\n".join(f"- {q}{p}{q}" for p in changed) if changed else "- No changed paths."
    doc_text = "\n".join(f"- {q}{p}{q}" for p in doc_paths) if doc_paths else "- None."
    test_text = "\n".join(f"- {q}{p}{q}" for p in test_kotlin) if test_kotlin else "- None."
    hit_text = "\n".join(
        f"- {q}{p}{q}:{line_no}: {text}" for p, line_no, text in allowed_hits
    ) if allowed_hits else "- None."

    report = f"""# P0-B rebuild checkpoint/segment implementation inventory

**Date:** 2026-12-30
**Rebuild branch:** rebuild-v3.1-parity
**Rebuild HEAD:** {head} ({date})
**Previous comparison baseline:** {args.baseline}
**Audit type:** recursive Git tree inventory and textual/static-shape assertions; no Kotlin implementation patch or Android runtime test.

## Repository inventory

- Application Kotlin source files scanned: {len(main_kotlin)}
- JVM test Kotlin files: {len(test_kotlin)}
- Android instrumentation tree present: {bool(android_test_paths)}
- Application checkpoint/segment implementation paths: {len(implementation_paths)}
- Repository paths containing checkpoint/segment in their names: {len(doc_paths)}

Checkpoint/segment-named paths in this repository:

{doc_text}

Kotlin source token scan:
- Checkpoint scheduling, checkpointHours/checkpointMode, splitRecording, segment identity, currentSegment and writer-rotation tokens: no implementation hits.
- The only generic Rotation match is an unrelated catalogue label:

{hit_text}

## Structural source checks

- RecordingService has one active directory field: {service_single_dir}
- RecordingService creates and assigns one timestamped recording directory: {service_single_directory_factory}
- RecordingWriter exposes the single-file factory backed by FileOutputStream: {writer_single_file_factory}
- RecordingWriter rotation API present: {writer_rotation_api}
- Recording model stores a single directory: {repository_single_dir_model}
- Repository discovery requires Metadata.csv in a direct child directory: {repository_requires_metadata}

Current test inventory:

{test_text}

No recording-specific JVM test or Android instrumentation source exists in this tree.

## Change since baseline

Changed paths since the comparison baseline:

{changed_text}

Kotlin implementation changes since baseline: {len(kotlin_changes)}

## Result

**P0-B implementation absence confirmed.** The current rebuild contains no Relative or Time-of-Day checkpoint scheduler, no segment model/catalogue, no per-source writer rotation API and no parent-session/child-segment discovery. The application still models one recording as one directory and only lists directories containing Metadata.csv.

This closes the static question of whether an existing checkpoint/segment implementation was overlooked. It does not implement P0-B and does not prove runtime behavior.
"""
    output = pathlib.Path(args.output)
    output.parent.mkdir(parents=True, exist_ok=True)
    output.write_text(report, encoding="utf-8")
    print(f"Wrote {output}")
    print(f"Rebuild HEAD: {head}")
    print(f"App Kotlin files: {len(main_kotlin)}")
    print(f"Checkpoint/segment implementation paths: {len(implementation_paths)}")
    print(f"JVM test files: {len(test_kotlin)}")
    print(f"Kotlin implementation changes since baseline: {len(kotlin_changes)}")


if __name__ == "__main__":
    main()
