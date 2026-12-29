#!/usr/bin/env python3
"""Extract full original 1.72 source windows for the active-recording effects matrix.

This creates a reproducible evidence report from the checked-in gzip-compressed
Hermes pseudo-source. It deliberately preserves complete function/source windows
and makes no runtime claims from a setter definition alone.
"""
from __future__ import annotations

import gzip
from pathlib import Path

ROOT = Path("analysis/original-apk-1.72")
PSEUDO = ROOT / "original-app-pseudo-1.72.js.gz"
HASM = ROOT / "original-app-1.72.hasm.gz"
OUTPUT = Path("analysis/ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md")

WINDOWS = [
    (1_168_180, 1_168_440, "Sensor enable controls and fusion checks"),
    (1_176_430, 1_176_670, "Per-source sampling-frequency controls"),
    (1_184_290, 1_185_000, "Camera capture settings"),
    (1_185_430, 1_185_795, "Audio indicator and interval tone settings"),
    (1_185_800, 1_186_020, "Checkpoint settings"),
    (1_169_000, 1_174_050, "Settings context module parent, boot-marker helper and captured closure owner"),
    (1_180_000, 1_186_600, "All Settings parent component definition, closure captures and Record on Boot binding"),
    (1_185_900, 1_187_360, "All Settings component render and Record on Boot setValue callback"),
    (1_186_170, 1_186_243, "Timestamp format and NTP settings"),
    (567_000, 570_550, "Configuration helper module and closure bindings, serializer and restore implementation"),
    (689_350, 689_830, "Deep-link config URL dispatch, import confirmation and restore caller"),
    (694_500, 696_250, "Notification configuration helpers and their captured dependencies"),
    (1_149_900, 1_150_450, "Additional configuration import/export action handlers"),
    (1_169_700, 1_171_100, "Study creation and configuration restore/export callers"),
    (530_000, 531_205, "Compression utility module and configuration compression/decompression wrappers"),
    (531_900, 532_200, "Metro module-1316 registration and dependency list for compress/decompress backend"),
    (146_990, 147_900, "Metro module-295 registration and full imported-module factory; identify its exports and default codec object"),
    (1_416_800, 1_418_350, "Pako/Deflate module wrapper and exports"),
    (1_426_200, 1_428_250, "Pako Deflate/Inflate API implementation"),
    (1_432_250, 1_433_050, "Pako inflate helper and public API export"),
    (1_183_000, 1_183_650, "Configuration clipboard copy and restore Settings handlers"),
    (1_169_900, 1_170_080, "Study editor configuration restore caller"),
    (1_440_000, 1_443_500, "Recording start/stop coordinator and capture-option construction"),
    (934_250, 935_050, "Recording-manager internalStartRecording descriptor normalization and calibrated/uncalibrated expansion"),
    (1_442_435, 1_442_535, "Additional Orientation descriptor append conditions and closure captures"),
    (1_443_500, 1_444_150, "Checkpoint scheduler and recording-state callback"),
    (1_434_700, 1_435_180, "NTP offset updater and corrected-timestamp getter"),
    (1_438_060, 1_438_300, "Sensor event normalization and timestamp path"),
    (1_447_800, 1_447_950, "LoggerScreen NTP refresh effect"),
    (1_450_700, 1_451_700, "Sensor item parent render, recording-state capture and enable handler"),
    (1_449_300, 1_450_100, "LoggerScreen recording-state and sensor-enabled asynchronous consumers"),
    (1_453_600, 1_454_500, "Sensor item render/consumer and disabled/recording control handling"),
    (1_436_200, 1_439_000, "CameraIcon capture component and Camera hook props"),
    (1_457_755, 1_458_450, "CaptureCountdown interval/timestamp consumer"),
    (1_468_905, 1_469_250, "CameraMask component source"),
    (1_468_700, 1_470_650, "Rule Engine condition evaluation and then-action dispatcher, including active sensor sampling action"),
    (1_476_800, 1_477_660, "SandboxScreen parent environment and peer/session wiring"),
    (1_477_650, 1_479_650, "SandboxScreen sensor refs, source reconciliation and async provider loop"),
    (646_000, 654_200, "Complete Bluetooth manager module factory: closure initialization, scanning, peripheral callbacks, GATT bridge and exports"),
    (649_250, 651_050, "Bluetooth getDeviceInformation, connectPeripheral and UUID-driven native GATT caller chain"),
    (652_400, 653_200, "Bluetooth startScan helper: parameter flow, settings mode handling and discovery lifecycle"),
    (653_200, 653_930, "Bluetooth Device Information UUID-to-field mapping and peripheral merge helpers"),
    (1_450_050, 1_450_220, "Logger/active-session getGattMode consumer and surrounding behavior"),
    (1_451_470, 1_451_710, "Bluetooth discovery-screen rescan callbacks and GATT-mode argument"),
    (1_529_950, 1_530_220, "SensorSettings getGattMode consumer and surrounding behavior"),
    (1_530_650, 1_531_150, "SensorSettings GATT mode use in scan/retrieve state and cleanup"),
    (572_850, 572_935, "Bluetooth RSSI threshold and scan-duration getters/setters"),
    (652_950, 653_050, "BleManager.stopScan implementation"),
    (653_930, 654_140, "BleManager module and native-module binding"),
    (654_850, 655_080, "BleManager scan/discovery native bridge calls"),
    (941_500, 941_660, "Vision Camera takePhoto wrapper and native option mapping"),
    (941_860, 942_040, "Vision Camera startRecording wrapper and flash/torch options"),
    (943_590, 943_735, "Vision Camera torch prop driven by isRecordingWithFlash"),
    (1_448_140, 1_448_310, "LoggerScreen still-photo capture callback and options"),
    (1_448_300, 1_448_850, "LoggerScreen camera video start/stop callbacks and capture options"),
]

TOKENS = [
    "getExportable",
    "restoreFromExported",
    "promptNotificationsForConfig",
    "sensorlogger://config/",
    "_closure0_slot47",
    "_closure0_slot48",
    "_closure0_slot49",
    "_closure0_slot50",
    "_closure0_slot54",
    "_closure0_slot55",
    "_closure0_slot69",
    "APP_URL",
    "configNeedsNotifications",
    "handleUrlOrScheme",
    "compress",
    "decompress",
    "pako",
    "deflate",
    "inflate",
    "Z_DEFAULT_COMPRESSION",
    "r7 = 295;",
    "r7 = 1316;",
    "= 295;",
    "= 1316;",
    "[295, 1316]",
    "deflate",
    "inflate",
    "gzip",
    "fflate",
    "pako",
    "fileFormatParquet",
    "keepAwakeBlack",
    "decodeConfig",
    "getExportable",
    "restoreFromExported",
    "promptNotificationsForConfig",
    "adjustFrequency",
    "setSensorEnabled",
    "getSensorEnabled",
    "setSensorSpeed",
    "getSensorSpeed",
    "setCameraMode",
    "setCameraFps",
    "setCameraDepth",
    "setImageQuality",
    "setIntervalTone",
    "setIntervalToneSeconds",
    "setIntervalToneType",
    "playIntervalTone",
    "getIntervalTone",
    "getIntervalToneSeconds",
    "getIntervalToneType",
    "getAudioIndicator",
    "setAudioIndicator",
    "getCheckpoint",
    "getCheckpointHours",
    "getCheckpointMode",
    "getCameraMode",
    "getCameraFps",
    "getCameraDepth",
    "getImageQuality",
    "checkpoint",
    "checkpointHours",
    "setCheckpoint",
    "setCheckpointHours",
    "setCheckpointMode",
    "getCheckpoint",
    "getCheckpointHours",
    "getCheckpointMode",
    "setHumanReadableTimestampsFormat",
    "getHumanReadableTimestampsFormat",
    "updateNtpOffset",
    "getNtpCorrectedTimestamp",
    "getNtp",
    "setNtp",
    "getNtpCorrectedTimestamp",
    "onRecordingFinished",
    "firstFrameTimestampMs",
    "isRecording",
    "samplingFrequency",
    "camera",
    "CameraMask",
    "CaptureCountdown",
    "captureTimestamp",
    "intervalMs",
    "frameProcessor",
    "takePhoto",
    "startRecording",
    "stopRecording",
    "intervalMs",
    "captureTimestamp",
    "setIntervalBg",
    "clearIntervalBg",
    "onFrame",
    "frameProcessor",
    "runAtTargetFps",
    "takePhoto",
    "capturePhoto",
    "captureImage",
    "firstFrameTimestampMs",
    "recordingOptions",
    "isRecordingWithFlash",
    "getFlash",
    "setFlash",
    "flashMode",
    "torch",
    "Torch",
    "setTorch",
    "fileType",
    "onRecordingError",
    "startScan",
    "stopScan",
    "getBluetoothSensors",
    "FUSION_CATEGORIES",
    "BluetoothManager",
    "BleManager",
    "getUpdates",
    "sensorConfigurationChanged",
    "sampling",
    # GATT Device Information path: census whole-bundle callers and data producers,
    # not just the Settings getter or the native BLE manager's generic methods.
    "getGattMode",
    "setGattMode",
    "hasDeviceInfo",
    "BluetoothMetadata",
    "serviceUUIDs",
    "manufacturer",
    "model",
    "localName",
    "isConnectable",
    "retrieveServices",
    "readCharacteristic",
    # Exact selector values and source descriptor identifiers for ST-03.
    "CalibratedOnly",
    "UncalibratedOnly",
    "recordsUncalibrated",
    "setUncalibrated",
    "accelerometeruncalibrated",
    "gyroscopeuncalibrated",
    "magnetometeruncalibrated",
    "additionalOrientation",
    "gameorientation",
    "geomagneticorientation",
    "Device Information",
    "deviceInformation",
    "Manufacturer Name String",
    "Model Number String",
    "0000180a-0000-1000-8000-00805f9b34fb",
    "00002a29-0000-1000-8000-00805f9b34fb",
    "00002a24-0000-1000-8000-00805f9b34fb",
]


def read_source() -> list[str]:
    with gzip.open(PSEUDO, "rt", encoding="utf-8", errors="replace") as stream:
        return stream.readlines()


def read_source_assembly() -> list[str]:
    with gzip.open(HASM, "rt", encoding="utf-8", errors="replace") as stream:
        return stream.readlines()


def nearest_marker(lines: list[str], index: int, lookback: int = 5000) -> str:
    for position in range(index, max(-1, index - lookback), -1):
        text = lines[position].strip()
        if "Original name:" in text:
            return f"line {position + 1}: {text[:220]}"
    return "no nearby Original name marker"


def main() -> None:
    if not PSEUDO.is_file():
        raise SystemExit(f"Missing original 1.72 pseudo-source: {PSEUDO}")

    lines = read_source()
    report = [
        "# Sensor Logger Android 1.72 — active-recording settings source trace",
        "",
        "**Target:** original Android Sensor Logger 1.72 only.",
        "**Evidence:** complete reconstructed Hermes pseudo-source from the original base APK.",
        "**Purpose:** support the active-recording effects matrix. A setter or UI callback is not, by itself, evidence that the acquisition pipeline reconfigures live.",
        "**Caution:** source line labels are navigational locators, not HBC byte offsets. Closure names are local to their compiled environment.",
        "",
        f"- Pseudo-source lines scanned: {len(lines):,}",
        "- No 1.71 comparison is performed.",
        "- No physical-device/runtime result is claimed.",
        "",
        "## 1. Full source windows",
        "",
        "The following windows are retained intact so that callers, guards, state setters, callback captures and downstream side effects can be read in their original surrounding context.",
        "",
    ]

    for start, end, label in WINDOWS:
        report += [
            f"### {label} — pseudo-source {start:,}–{end:,}",
            "",
            "~~~text",
        ]
        for index in range(start - 1, min(end, len(lines))):
            report.append(f"{index + 1:>9}: {lines[index].rstrip()}")
        report += ["~~~", ""]

    report += [
        "## 2.1 Module-id 295 and compressor dependency locator",
        "",
        "The native sensor wrapper imports module 295 as its first dependency and exposes compress/decompress wrappers. The following scan preserves every direct module-id assignment candidate so the imported module can be identified without guessing from bundle-wide package presence.",
        "",
    ]
    import re
    for module_id in (295, 1316):
        pattern = re.compile(rf"\br\d+\s*=\s*{module_id};")
        matches = [i for i, line in enumerate(lines) if pattern.search(line)]
        report += [f"### Direct assignments to module ID {module_id}: {len(matches)}", ""]
        for index in matches:
            report += [f"- Source line {index + 1:,}: {lines[index].strip()}"]
            if index < 3 or index > len(lines) - 4:
                report += [f"  - Context: {lines[max(0,index-2)].strip()} | {lines[min(len(lines)-1,index+1)].strip()}"]
        report.append("")

    report += [
        "## 2. Whole-bundle reference census",
        "",
        "These counts locate references throughout the bundle. Each row includes the nearest reconstructed function marker and the exact source line. Definitions, prop names, and call sites are all counted; inspect the full windows above before classifying a setting.",
        "",
    ]

    for token in TOKENS:
        hits = [index for index, line in enumerate(lines) if token in line]
        report += [
            f"### {token} — {len(hits)} exact line hit(s)",
            "",
        ]
        if not hits:
            report += ["No exact pseudo-source line hit.", ""]
            continue
        report += [
            "| Source line | Nearest function marker | Exact line |",
            "|---:|---|---|",
        ]
        for index in hits[:100]:
            exact = lines[index].strip().replace("|", "/")
            report.append(
                f"| {index + 1:,} | {nearest_marker(lines, index)} | {exact[:240]} |"
            )
        if len(hits) > 100:
            report.append(f"| … | … | {len(hits) - 100} further hits omitted from this table |")
        report.append("")

    report += [
        "## 3. Raw HBC CameraMask child",
        "",
        "CameraIcon passes a sampled interval and recording state to CameraMask. The raw compiled CameraMask body is reproduced here to establish whether it owns a capture timer and how it responds to changed props.",
        "",
    ]
    if HASM.is_file():
        try:
            raw_lines = read_source_assembly()
            for function_id, label in ((1570, "Config helper module factory"), (1322, "Native sensor manager module factory and dependency bindings"), (13674, "handleUrlOrScheme"), (13677, "getExportable"), (13678, "decodeConfig"), (13679, "restoreFromExported"), (13818, "getFileFormat"), (13820, "getFileName"), (15543, "handleUrl"), (18701, "Settings export/restore component"), (25676, "getExportable reducer"), (25677, "restore allowlist reducer"), (25678, "restore array cap reducer"), (25679, "sensorState availability filter"), (25680, "sensorState unavailable-key remover"), (32923, "promptNotificationsForConfig"), (36695, "Deep-link import async callback"), (37883, "Clipboard restore async callback"), (38385, "Deep-link restore/persist callback"), (39049, "Clipboard restore/persist callback"), (21591, "CameraIcon"), (21698, "CaptureCountdown"), (21770, "CameraMask")):
                starts = [i for i, line in enumerate(raw_lines) if line.startswith("=> [") and f"Function #{function_id}" in line]
                if not starts:
                    report += [f"Compiled {label} function #{function_id} was not found in the raw assembly dump.", ""]
                    continue
                start = starts[0]
                end = start + 1
                while end < len(raw_lines) and not (raw_lines[end].startswith("=> [") and "Function #" in raw_lines[end]):
                    end += 1
                report += [f"### {label} — function #{function_id}", "", "~~~text", *[f"{i + 1}: {raw_lines[i].rstrip()}" for i in range(start, end)], "~~~", ""]
            # Retain exact raw-HBC function bodies for the Bluetooth Device
            # Information producer and its scan/callback state. Pseudo-source
            # closure aliases are local names; raw environment slots are the
            # authority for proving shared-cell identity.
            report += [
                "## 3.1 Raw HBC Bluetooth Device Information candidates",
                "",
                "These are complete compiled function bodies selected from the 1.72 Hermes assembly because they contain Device Information identifiers or the startScan entry/helper names. They are retained to map the seventh startScan argument through actual environment-cell reads/writes.",
                "",
            ]
            target_function_ids = {
                # Device Information helper and UUID-based native bridge caller.
                32809, 32812, 15074, 26090, 36663, 36664, 36665, 36668,
                # Discovery scan generator, its peripheral callback and teardown.
                32813, 15062, 15060, 26081,
                # Normal Logger recording-start caller and the mode UI callbacks.
                35908, 35949, 35951,
            }
            starts = []
            for i, line in enumerate(raw_lines):
                match = re.search(r"Function #(\\d+)", line) if line.startswith("=> [") else None
                if match and int(match.group(1)) in target_function_ids:
                    starts.append(i)
            selected = []
            for n, start in enumerate(starts):
                end = starts[n + 1] if n + 1 < len(starts) else len(raw_lines)
                match = re.search(r"Function #(\\d+)", raw_lines[start])
                function_id = int(match.group(1)) if match else -1
                selected.append((function_id, start, end))
            report += [
                f"- Explicit raw-HBC function allowlist retained: {len(selected)}",
                f"- Function IDs: {', '.join(str(item[0]) for item in selected)}",
                "",
            ]
            for function_id, start, end in selected:
                header = raw_lines[start].strip()
                report += [
                    f"### {header}",
                    "",
                    "~~~text",
                    *[f"{i + 1}: {raw_lines[i].rstrip()}" for i in range(start, end)],
                    "~~~",
                    "",
                ]
        except (OSError, EOFError, UnicodeError) as exc:
            report += [f"Raw Hermes assembly unavailable: {type(exc).__name__}: {exc}", ""]
    else:
        report += ["Raw Hermes assembly dump is not checked in.", ""]

    report += [
        "## 4. Classification rules for the follow-up effects matrix",
        "",
        "- **Live reconfiguration:** a setting change reaches a callback that updates active bridge/manager state and causes active native providers or capture workers to be reconfigured.",
        "- **Next session / start snapshot:** the setting is read when runRecordingStart constructs descriptors or capture options, but no live update path is found.",
        "- **UI/persisted state only:** the control updates storage/render state, with no demonstrated active recording consumer or provider update.",
        "- **Disabled while recording:** the UI/handler explicitly guards the action using the active-recording state.",
        "- **Runtime open:** source does not establish exact observable effect or failure behavior; keep it separate from a positive or negative claim.",
        "",
        "Do not classify a setting as live merely because it writes to a shared state object. Conversely, do not classify it as next-session-only where an explicit adjustFrequency, camera reconfiguration, timer update, or active event-pipeline consumer is present.",
        "",
        "Product restrictions and app-imposed limits are outside the rebuild contract. Retain only real OS, permission, hardware/API, filesystem, process and data-integrity constraints.",
        "",
    ]

    OUTPUT.parent.mkdir(parents=True, exist_ok=True)
    OUTPUT.write_text("\n".join(report), encoding="utf-8")
    print(
        f"Wrote {OUTPUT}: {len(report):,} report lines; "
        f"scanned {len(lines):,} pseudo-source lines."
    )


if __name__ == "__main__":
    main()
