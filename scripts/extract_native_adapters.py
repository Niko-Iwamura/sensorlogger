#!/usr/bin/env python3
"""Copy a bounded Smali dependency closure for local capture adapters."""

from __future__ import annotations

import re
import shutil
import sys
from collections import deque
from pathlib import Path


def main() -> int:
    if len(sys.argv) != 3:
        print("usage: extract_native_adapters.py DECODED_APK DESTINATION", file=sys.stderr)
        return 2

    decoded = Path(sys.argv[1]).resolve()
    dest = Path(sys.argv[2]).resolve()
    dest.mkdir(parents=True, exist_ok=True)

    files = sorted(decoded.glob("smali*/**/*.smali"))
    descriptor_index: dict[str, Path] = {}
    class_pattern = re.compile(r"^\.class\s+.*?\s+(L[^;]+;)", re.MULTILINE)

    for source in files:
        body = source.read_text(encoding="utf-8", errors="replace")
        match = class_pattern.search(body)
        if match:
            descriptor_index[match.group(1)] = source

    roots = [
        "Lcom/reactnativecommunity/netinfo/NetInfoModule;",
        "Lexpo/modules/audio/AudioRecorder;",
        "Lcom/reactlibrary/ReactNativeBackgroundSensorsModule;",
        "Lcom/mrousavy/camera/react/CameraViewModule;",
        "Lexpo/modules/battery/BatteryModule;",
        "Lexpo/modules/brightness/BrightnessModule;",
        "Lexpo/modules/motionactivitytracker/MotionActivityTrackerModule;",
    ]

    queue: deque[tuple[str, int]] = deque((item, 0) for item in roots)
    visited: set[str] = set()
    short_class = re.compile(r"^L[A-Za-z0-9_$]+;$")

    while queue and len(visited) < 800:
        descriptor, depth = queue.popleft()
        if descriptor in visited or descriptor not in descriptor_index:
            continue

        visited.add(descriptor)
        source = descriptor_index[descriptor]
        relative = source.relative_to(decoded)
        target = dest / relative
        target.parent.mkdir(parents=True, exist_ok=True)
        shutil.copy2(source, target)

        if depth >= 2:
            continue

        body = source.read_text(encoding="utf-8", errors="replace")
        references = set(re.findall(r"L[^;]+;", body))
        for reference in references:
            if reference not in descriptor_index:
                continue
            if (
                short_class.fullmatch(reference)
                or reference.startswith("Lcom/reactnativecommunity/netinfo/")
                or reference.startswith("Lcom/reactlibrary/")
                or reference.startswith("Lexpo/modules/audio/")
                or reference.startswith("Lexpo/modules/battery/")
                or reference.startswith("Lexpo/modules/brightness/")
                or reference.startswith("Lexpo/modules/motionactivitytracker/")
            ):
                queue.append((reference, depth + 1))

    anchor = re.compile(
        r"MotionActivityTracker|ActivityRecognitionClient|DetectedActivity|"
        r"BrightnessModule|getBrightnessAsync|BRIGHTNESS_MODE|"
        r"MediaRecorder;->|BatteryManager;->|ACTION_BATTERY_CHANGED|"
        r"NetworkInterface;->|ConnectivityManager;->|NetworkCapabilities;->|"
        r"WifiManager;->|FileOutputStream;->|FileWriter;->|RandomAccessFile;->|"
        r"FileChannel;->force|FileDescriptor;->sync|Os;->fsync|openOutputStream|"
        r"ParcelFileDescriptor"
    )

    anchor_hits: list[str] = []
    for source in files:
        body = source.read_text(encoding="utf-8", errors="replace")
        if not anchor.search(body):
            continue
        relative = source.relative_to(decoded)
        target = dest / relative
        target.parent.mkdir(parents=True, exist_ok=True)
        if not target.exists():
            shutil.copy2(source, target)
        anchor_hits.append(str(relative))

    (dest / "DEPENDENCY-RESOLUTION.txt").write_text(
        "Adapter root/dependency closure; maximum dependency depth = 2.\n"
        + "\n".join(sorted(visited))
        + "\n",
        encoding="utf-8",
    )
    (dest / "SOURCE-ADAPTER-HITS.txt").write_text(
        "\n".join(sorted(anchor_hits)) + "\n", encoding="utf-8"
    )

    method_rows = ["# Local capture adapter Smali inventory", ""]
    for source in sorted(dest.rglob("*.smali")):
        body = source.read_text(encoding="utf-8", errors="replace")
        descriptor = next(
            (line.strip() for line in body.splitlines() if line.startswith(".class ")),
            "descriptor unknown",
        )
        methods = re.findall(r"^\.method\s+(.+)$", body, re.MULTILINE)
        method_rows.extend(
            [
                f"## {source.relative_to(dest)}",
                f"- {descriptor}",
                f"- bytes: {source.stat().st_size}",
                "- methods:",
            ]
        )
        method_rows.extend(f"  - {method}" for method in methods)
        method_rows.append("")

    (dest / "METHOD_INDEX.md").write_text("\n".join(method_rows), encoding="utf-8")
    print(
        f"copied {len(list(dest.rglob('*.smali')))} Smali files; "
        f"resolved {len(visited)} dependency descriptors; "
        f"matched {len(anchor_hits)} API/string classes"
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
