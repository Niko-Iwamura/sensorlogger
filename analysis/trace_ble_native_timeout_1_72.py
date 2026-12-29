#!/usr/bin/env python3
"""Build a 1.72-only BLE native scan-timeout contract from retained Smali."""
from __future__ import annotations

from pathlib import Path

ROOT = Path("analysis/original-apk-1.72/native-smali/acquisition")
OUTPUT = Path("analysis/BLE_NATIVE_SCAN_TIMEOUT_1.72.md")

MANAGER = ROOT / "smali_classes2/it/innove/BleManager.smali"
TIMER = ROOT / "smali_classes2/dv1.smali"
DISPATCH = ROOT / "smali/si7.smali"

SCAN_SIGNATURE = (
    ".method public scan(Lcom/facebook/react/bridge/ReadableArray;"
    "DZLcom/facebook/react/bridge/ReadableMap;"
    "Lcom/facebook/react/bridge/Callback;)V"
)


def read(path: Path) -> str:
    if not path.is_file():
        raise FileNotFoundError(f"Missing retained 1.72 Smali source: {path}")
    return path.read_text(encoding="utf-8", errors="replace")


def method_block(source: str, signature: str) -> str:
    lines = source.splitlines()
    start = next((i for i, line in enumerate(lines) if line.startswith(signature)), None)
    if start is None:
        raise ValueError(f"Method not found: {signature}")
    end = next((i for i in range(start + 1, len(lines)) if lines[i].strip() == ".end method"), None)
    if end is None:
        raise ValueError(f"Unterminated method: {signature}")
    return "\n".join(lines[start : end + 1])


def section(text: str, title: str) -> list[str]:
    return [f"## {title}", "", "~~~smali", text.rstrip(), "~~~", ""]


def main() -> None:
    manager = read(MANAGER)
    timer = read(TIMER)
    dispatcher = read(DISPATCH)

    scan = method_block(manager, SCAN_SIGNATURE)
    timer_ctor = method_block(timer, ".method public constructor <init>(Lit/innove/e;I)V")
    timer_run = method_block(timer, ".method public final run()V")
    dispatcher_run = method_block(dispatcher, ".method public final run()V")

    run_lines = dispatcher_run.splitlines()
    dispatch_header = "\n".join(run_lines[:24])
    case_start = next(
        (i for i, line in enumerate(run_lines) if line.strip() == ":pswitch_10"),
        None,
    )
    if case_start is None:
        raise ValueError("BLE timeout Runnable dispatch case :pswitch_10 not found")
    case_end = next(
        (i for i in range(case_start + 1, len(run_lines))
         if run_lines[i].strip() == ":pswitch_11"),
        None,
    )
    if case_end is None:
        raise ValueError("Could not bound BLE timeout Runnable dispatch case")
    timeout_dispatch = "\n".join(run_lines[case_start:case_end])

    switch_start = next(
        (i for i, line in enumerate(run_lines) if line.strip() == ":pswitch_data_0"),
        None,
    )
    if switch_start is None:
        raise ValueError("Runnable switch table :pswitch_data_0 not found")
    switch_end = next(
        (i for i in range(switch_start + 1, len(run_lines))
         if run_lines[i].strip() == ".end packed-switch"),
        None,
    )
    if switch_end is None:
        raise ValueError("Could not bound Runnable switch table")
    switch_table = "\n".join(run_lines[switch_start:switch_end + 1])

    report = [
        "# Bluetooth native scan timeout — Android 1.72",
        "",
        "**Target:** original Sensor Logger Android 1.72 base APK only.",
        "**Evidence:** apktool DEX/Smali disassembly generated from the 1.72 base APK by GitHub Actions and retained under analysis/original-apk-1.72/native-smali/acquisition/.",
        "**Status:** the native timeout contract is statically closed. Physical Bluetooth scan timing and OEM/platform behavior remain runtime-open.",
        "",
        "## Findings",
        "",
        "1. BleManager.scan has the exact bridge signature scan(ReadableArray, double, boolean, ReadableMap, Callback). The second argument is a double, not a millisecond value supplied directly to Android.",
        "2. The method converts that double to an integer with double-to-int, starts the Android BluetoothLeScanner.startScan(...), and then tests the converted integer. A positive integer creates and starts a dv1 timeout thread. Zero or a negative integer skips creation of the timeout thread.",
        "3. dv1.run multiplies the integer by 1000, converts it to a long, and calls Thread.sleep. The timeout is therefore measured in whole seconds by this implementation (fractional values are truncated before the timer is created).",
        "4. After the sleep, dv1 dispatches si7 Runnable case 12 onto the UI thread. The dispatcher's packed-switch table maps value 12 to :pswitch_10, the BLE stop handler.",
        "5. The stop handler compares the scan manager's current AtomicInteger generation with the token captured by dv1. A stale timer from an earlier scan does not stop a newer scan. For the current generation, it checks that Bluetooth is ON, obtains the scanner, calls BluetoothLeScanner.stopScan(callback) when available, marks the manager's scanning state, and emits onStopScan with status 10.",
        "6. The InterruptedException catch in dv1.run falls through to the UI-thread dispatch; interruption does not cancel the stop path in this implementation.",
        "7. Combining this native contract with the raw-HBC argument audit, the discovery setting reaches BleManager.scan as the second positional argument: discovery startScan explicit argument a3 → HBC bleScan(a0) → native scan(..., double, ...). The recording-start call supplies 0 in the same position, so it does not schedule an automatic timeout and is stopped by recording teardown.",
        "",
        "**Rebuild implication:** preserve the useful distinction between a bounded discovery scan and a recording scan that remains active until explicit teardown. Do not copy the original app's input range as a product limit; only validate that the value is representable and compatible with the platform timer implementation.",
        "",
        "**Runtime boundary:** static source proves the code path and its requested delay. It does not prove that Android/OEM Bluetooth scanning begins immediately, runs continuously for the full requested period, or emits the stop event at an exact wall-clock instant. Verify with a physical-device fixture, including Bluetooth toggles and a second scan starting before an older timeout expires.",
        "",
        "## Source provenance",
        "",
        f"- {MANAGER.relative_to(ROOT)} — BleManager.scan bridge method.",
        f"- {TIMER.relative_to(ROOT)} — timeout-thread constructor and run().",
        f"- {DISPATCH.relative_to(ROOT)} — UI-thread timeout dispatch and scan-generation guard.",
        "",
        *section(scan, "BleManager.scan — exact bridge signature and complete method body"),
        *section(timer_ctor, "dv1 constructor — scan-generation token"),
        *section(timer_run, "dv1.run — seconds-to-milliseconds sleep and UI dispatch"),
        *section(dispatch_header, "si7.run — Runnable switch dispatch"),
        *section(timeout_dispatch, "si7.run :pswitch_10 — guarded BLE stop and event"),
        *section(switch_table, "si7.run packed-switch table — case 12 mapping"),
    ]
    OUTPUT.write_text("\n".join(report) + "\n", encoding="utf-8")
    print(f"Wrote {OUTPUT} ({OUTPUT.stat().st_size} bytes)")


if __name__ == "__main__":
    main()
