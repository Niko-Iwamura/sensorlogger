#!/usr/bin/env python3
"""Extract subscription/entitlement evidence from the original Sensor Logger 1.72 HBC pseudo-source.

The input is reconstructed Hermes output, not original JavaScript. This script preserves
source windows and nearby decompiler function markers so each finding can be checked
against the raw 1.72 HBC disassembly.
"""
from __future__ import annotations

import gzip
import re
from collections import defaultdict
from pathlib import Path

SOURCE = Path("analysis/original-apk-1.72/original-app-pseudo-1.72.js.gz")
OUT = Path("analysis/SUBSCRIPTION_ENTITLEMENT_TRACE_1.72.md")

GROUPS = {
    "Subscription state and accessors": [
        r"subscription", r"subscriber", r"entitlement", r"isPaid", r"getSubscription",
        r"setSubscription", r"subscriptionNag", r"subscriptionStatus", r"subscriptionType",
        r"productId", r"subscriptionId",
    ],
    "Purchases and billing": [
        r"purchase", r"billing", r"restorePurchases", r"restorePurchase", r"RevenueCat",
        r"Purchases", r"in.?app.?purchase", r"StoreKit", r"IAP",
    ],
    "Tier labels and paid-feature gates": [
        r"proOnly", r"premium", r"paid tier", r"paid subscriber", r"paid features",
        r"upgrade", r"Subscribe", r"subscribeSubtext", r"subscriptionRequired",
        r"advancedExportFormats", r"customIconsMessage",
    ],
    "Local feature limits": [
        r"maxRecordings", r"Maximum Number of Stored Recordings",
        r"maxRecordingsReached", r"10 locally stored recordings",
        r"bluetoothUpgradeMessage", r"reservedColoursMessage",
    ],
}

FUNCTION_MARKER = re.compile(r"Original name:\s*([^,;]+)")
FUNCTION_HEADER = re.compile(r"=> \[(?:(?:Async|Generator) )?function #(\d+).*?\]")
HBC_LABEL = re.compile(r"^\s*(\d{5,7}):")

def clip(lines: list[str], index: int, before: int = 5, after: int = 9) -> str:
    lo, hi = max(0, index - before), min(len(lines), index + after + 1)
    return "\n".join(f"{i+1:>8}: {lines[i][:1800]}" for i in range(lo, hi))

def marker_context(lines: list[str], index: int, lookback: int = 250) -> str:
    lo = max(0, index - lookback)
    hits = []
    for i in range(lo, index + 1):
        m = FUNCTION_MARKER.search(lines[i])
        if m:
            hits.append((i + 1, m.group(1).strip()))
    if not hits:
        return "No nearby Original name marker found in the preceding 250 pseudo-source lines."
    return "; ".join(f"{name} (line {line_no})" for line_no, name in hits[-8:])

def main() -> None:
    if not SOURCE.is_file():
        raise SystemExit(f"missing 1.72 Hermes pseudo-source: {SOURCE}")
    with gzip.open(SOURCE, "rt", encoding="utf-8", errors="replace") as stream:
        lines = stream.read().splitlines()

    report = [
        "# Sensor Logger Android 1.72 — subscription and entitlement source trace",
        "",
        "**Target:** Sensor Logger Android 1.72 only.",
        "**Evidence:** full reconstructed Hermes pseudo-source extracted from the checked-in 1.72 bundle.",
        "**Important:** pseudo-source is decompiler output, not original JavaScript. Numeric labels identify reconstructed source positions, not raw HBC byte offsets. Use raw HBC disassembly as the controlling evidence for ambiguous control flow.",
        "",
        f"- Input: `{SOURCE.as_posix()}`",
        f"- Pseudo-source lines: {len(lines):,}",
        "",
        "## 1. Search inventory",
        "",
        "Counts below are source-line hits, not unique runtime call sites. Translation/resource tables are deliberately retained but must be distinguished from executable code.",
        "",
    ]

    all_hits: dict[str, list[int]] = {}
    seen: set[int] = set()
    for group, patterns in GROUPS.items():
        rx = re.compile("|".join(f"(?:{p})" for p in patterns), re.I)
        hits = [i for i, line in enumerate(lines) if rx.search(line)]
        all_hits[group] = hits
        seen.update(hits)
        report += [f"### {group}", "", f"Source lines matched: **{len(hits)}**", ""]
        by_function: dict[str, int] = defaultdict(int)
        for i in hits:
            markers = FUNCTION_MARKER.findall("\n".join(lines[max(0, i-250):i+1]))
            by_function[markers[-1].strip() if markers else "(no nearby function marker)"] += 1
        if by_function:
            report.append("Most frequent nearest function markers:")
            for name, count in sorted(by_function.items(), key=lambda item: (-item[1], item[0]))[:35]:
                report.append(f"- `{name}`: {count} matching line(s)")
            report.append("")

    report += [
        "## 2. Source windows",
        "",
        "Each match is labeled with nearby decompiler function markers. Adjacent matches within six source lines are coalesced to reduce duplicate excerpts.",
        "",
    ]

    for group, patterns in GROUPS.items():
        hits = all_hits[group]
        report += [f"### {group}", ""]
        if not hits:
            report += ["No matching source lines were found.", ""]
            continue
        clusters: list[list[int]] = []
        for i in hits:
            if clusters and i - clusters[-1][-1] <= 6:
                clusters[-1].append(i)
            else:
                clusters.append([i])
        report.append(f"Clusters: {len(clusters)}")
        report.append("")
        for n, cluster in enumerate(clusters[:120], 1):
            center = cluster[0]
            report += [
                f"#### Cluster {n}: source lines {cluster[0]+1}–{cluster[-1]+1}",
                "",
                f"Nearest function markers: {marker_context(lines, center)}",
                "",
                "~~~text",
                clip(lines, center, before=5, after=min(16, 9 + len(cluster))),
                "~~~",
                "",
            ]
        if len(clusters) > 120:
            report += [f"Omitted {len(clusters)-120} further clusters; see the full pseudo-source.", ""]

    report += [
        "## 3. Combined source-line index",
        "",
        "A compact index of every line matching at least one group. This helps locate additional callers and state mutations without relying on search-engine indexing.",
        "",
    ]
    for i in sorted(seen):
        labels = [name for name, hits in all_hits.items() if i in hits]
        report.append(f"- Line {i+1}: {', '.join(labels)} — `{lines[i][:320]}`")

    report += [
        "",
        "## 4. Static-analysis cautions",
        "",
        "- A translated string mentioning subscriptions is not proof that the corresponding gate is reachable or used by the local recording path.",
        "- A UI `proOnly` flag is not, by itself, proof of purchase validation or server-side entitlement.",
        "- State getter/setter behavior must be traced from executable call sites and module dependencies, not inferred from resource text.",
        "- A subscription value's default cannot be established from one helper; trace base-state construction, persisted-state hydration, remote/account hydration and every state mutation path.",
        "- Do not transplant 1.71 source offsets or function identities into this report.",
        "",
    ]


    # Targeted 1.72 executable function windows. These are selected from the full
    # bundle so the state/purchase call chain can be inspected beyond keyword hits.
    TARGET_FUNCTIONS = [
        ("getSubscription", 40),
        ("isPaidSubscriber", 55),
        ("setSubscription", 100),
        ("subscriptionNag", 130),
        ("setupPurchases", 160),
        ("useSubscriptions", 180),
        ("getPlan", 100),
        ("reloadRevenueCat", 180),
        ("useCustomerInfoSync", 180),
        ("ManageSubscriptionButton", 220),
        ("RestorePurchases", 220),
        ("CurrentSubscriptionState", 180),
        ("RestorePurchasesButton", 240),
        ("onPurchaseClicked", 180),
    ]
    report += ["## 3. Named 1.72 subscription and purchase functions", "",
               "The following windows are selected by the decompiler's Original name markers. Nested closures may extend beyond the excerpt; these are navigation windows, not reconstructed function boundaries.", ""]
    for name, after in TARGET_FUNCTIONS:
        hits = [i for i, line in enumerate(lines) if f"Original name: {name}" in line]
        report += [f"### Function marker: {name}", "", f"Occurrences: {len(hits)}", ""]
        if not hits:
            report += ["No matching marker found.", ""]
            continue
        for n, index in enumerate(hits[:4], 1):
            report += [f"#### Occurrence {n}: pseudo-source line {index+1}", "",
                       "~~~text", clip(lines, index, 10, after), "~~~", ""]


    report += [
        "## 4. Exact 1.72 shared-subscription call-site census",
        "",
        "This section narrows the search to the app's own `getSubscription`, `setSubscription`, `reloadRevenueCat`, `useCustomerInfoSync` and `subscriptionNag` symbols. RevenueCat SDK-internal `subscription` properties and unrelated React `setState` calls are not treated as writes to the app's shared state.",
        "",
    ]
    exact_terms = [
        "setSubscription", "reloadRevenueCat", "useCustomerInfoSync",
        "getSubscription", "subscriptionNag",
    ]
    exact_hits: dict[str, list[int]] = {}
    for term in exact_terms:
        hits = [i for i, line in enumerate(lines) if term in line]
        exact_hits[term] = hits
        report += [f"### `{term}`", "", f"Source-line hits: **{len(hits)}**", ""]
        for index in hits[:180]:
            report += [
                f"#### Source line {index+1}",
                "",
                f"Nearby function markers: {marker_context(lines, index)}",
                "",
                "~~~text",
                clip(lines, index, 7, 12),
                "~~~",
                "",
            ]

    report += [
        "## 5. Targeted 1.72 call-chain and feature-state windows",
        "",
        "The windows below are numeric locations in the reconstructed 1.72 pseudo-source. They are source-position locators, not raw HBC byte offsets. Each must be interpreted with the nearest function markers and checked against the raw HBC before treating register-level decompiler output as definitive.",
        "",
    ]
    TARGET_WINDOWS = [
        ("Entitlement state helpers", 573400, 573555),
        ("subscriptionNag definition", 685680, 685780),
        ("Purchases provider hooks and RevenueCat sync", 711420, 711675),
        ("Shared application state default with subscription/customerId fields", 1443250, 1443375),
        ("Application boot or settings path referencing reloadRevenueCat", 684575, 684640),
        ("Additional RevenueCat refresh call site", 1447710, 1447775),
        ("Restore purchase button and success/failure handling", 1366420, 1366755),
        ("Purchase screen and current product state", 1475080, 1476175),
        ("Manage subscription and current subscription presentation", 1476170, 1476520),
        ("Recording admission and maximum recordings feature gate", 1440320, 1440635),
        ("Allow-to-record decision and subscription state", 1453239, 1453420),
        ("Annotation preset free-tier cap", 1182350, 1182430),
        ("Bluetooth sensor selection and subscription prompts", 1450960, 1451260),
        ("Local recording and media settings entitlement prompt call sites", 1183800, 1186720),
        ("Storage location selector entitlement path", 1520217, 1520410),
        ("Bluetooth and subscription gates", 1451120, 1451245),
        ("Export format and filename subscription gates", 1374020, 1374685),
        ("Rule engine subscriber gate", 1526780, 1526860),
    ]
    for title, lo, hi in TARGET_WINDOWS:
        report += [f"### {title}", "", f"Pseudo-source positions: {lo:,}–{hi:,}", "", "~~~text"]
        report += [f"{i+1:>8}: {lines[i][:1800]}" for i in range(max(0, lo-1), min(len(lines), hi))]
        report += ["~~~", ""]

    report += [
        "## 6. Exact local-limit and recording-admission helper references",
        "",
        "These references are extracted across the full 1.72 pseudo-source. The surrounding function markers and call contexts are needed to separate definitions, callers and strings.",
        "",
    ]
    for term in ["allowToRecord", "getAnnotationPresets", "maxRecordingsReached", "freeTierLimits"]:
        hits = [i for i, line in enumerate(lines) if term in line]
        report += [f"### `{term}`", "", f"Source-line hits: **{len(hits)}**", ""]
        for index in hits[:80]:
            report += [
                f"#### Source line {index+1}",
                "",
                f"Nearby function markers: {marker_context(lines, index, lookback=400)}",
                "",
                "~~~text",
                clip(lines, index, before=10, after=18),
                "~~~",
                "",
            ]

    OUT.parent.mkdir(parents=True, exist_ok=True)
    OUT.write_text("\n".join(report), encoding="utf-8")
    print(f"Wrote {OUT} ({OUT.stat().st_size:,} bytes)")
    print(f"Pseudo-source lines: {len(lines):,}; distinct matched lines: {len(seen):,}")
    for group, hits in all_hits.items():
        print(f"{group}: {len(hits)} source-line hits")


def write_local_feature_gate_audit() -> None:
    """Emit a focused call-site audit for local features in the 1.72 app."""
    with gzip.open(SOURCE, "rt", encoding="utf-8", errors="replace") as stream:
        lines = stream.read().splitlines()

    out = [
        "# Sensor Logger Android 1.72 — local-feature entitlement gate audit",
        "",
        "**Scope:** recording admission, stored-recording limits, sensor/Bluetooth selection, local filters/Rule Engine, and local export options.",
        "**Target:** original Android Sensor Logger 1.72 only. No 1.71 offsets or evidence are used.",
        "**Method:** scan the complete reconstructed 1.72 Hermes pseudo-source for executable-looking references to the app's entitlement helpers and local limit fields. This is a navigation/extraction report, not a claim that every keyword hit is an executed feature gate.",
        "**Caution:** reconstructed pseudo-source is not original JavaScript. Line labels are source positions, not raw HBC byte offsets. Check ambiguous branches against raw HBC before treating decompiler register flow as definitive.",
        "",
        f"- Input: {SOURCE.as_posix()}",
        f"- Pseudo-source lines: {len(lines):,}",
        "",
        "## 1. Gate-call-site census",
        "",
        "The groups below distinguish helper definitions from references/call sites. Function markers are nearby decompiler labels and may describe an enclosing closure rather than the complete logical React component.",
        "",
    ]

    groups = [
        ("subscriptionNag property references", re.compile(r"\.subscriptionNag\b")),
        ("getSubscription property references", re.compile(r"\.getSubscription\b")),
        ("isPaidSubscriber property references", re.compile(r"\.isPaidSubscriber\b")),
        ("freeTierLimits property references", re.compile(r"\.freeTierLimits\b")),
        ("Recording-limit symbols and strings", re.compile(r"maxRecordings|Maximum Number of Stored Recordings|logger\.maxRecordings")),
        ("Bluetooth entitlement/limit symbols and strings", re.compile(r"bluetoothUpgradeMessage|Maximum Bluetooth Sensors|more than 5 Bluetooth|allBluetoothSensors")),
        ("Paid/Ultimate UI metadata and predicate symbols", re.compile(r"proOnly|isPaidSubscriber|ultimate")),
    ]

    for title, rx in groups:
        hits = [i for i, line in enumerate(lines) if rx.search(line)]
        out += [f"### {title}", "", f"Matches: {len(hits)}", ""]
        if not hits:
            out += ["No matching source lines found.", ""]
            continue
        clusters: list[list[int]] = []
        for i in hits:
            if clusters and i - clusters[-1][-1] <= 4:
                clusters[-1].append(i)
            else:
                clusters.append([i])
        for n, cluster in enumerate(clusters[:240], 1):
            center = cluster[0]
            lo, hi = max(0, center - 7), min(len(lines), cluster[-1] + 10)
            out += [
                f"#### Hit cluster {n}: pseudo-source lines {center+1}–{cluster[-1]+1}",
                "",
                f"Nearby function markers: {marker_context(lines, center)}",
                "",
                "~~~text",
            ]
            for j in range(lo, hi):
                out.append(f"{j+1:>8}: {lines[j][:900]}")
            out += ["~~~", ""]
        if len(clusters) > 240:
            out += [f"Omitted {len(clusters)-240} further clusters in this group.", ""]

    state_patterns = [
        re.compile(r"\.subscription\b"),
        re.compile(r"""['"]subscription['"]"""),
        re.compile(r"freeTierLimits"),
        re.compile(r"subscriptionNag"),
    ]
    state_hits = sorted({i for i, line in enumerate(lines) if any(rx.search(line) for rx in state_patterns)})
    out += [
        "## 2. Subscription-state and limit-field index",
        "",
        "Compact index of likely local state/property checks. Resource strings and SDK internals are retained as candidates but are not automatically treated as executable gates.",
        "",
    ]
    for i in state_hits[:1600]:
        markers = marker_context(lines, i, lookback=400)
        out.append(f"- Line {i+1}: {markers} — {lines[i][:420]}")
    if len(state_hits) > 1600:
        out.append(f"- Omitted {len(state_hits)-1600} further hits.")

    out += [
        "",
        "## 3. Interpretation rules",
        "",
        "- A call to subscriptionNag is a UI prompt; its presence alone does not prove that the underlying feature is inaccessible.",
        "- A proOnly prop/label is UI metadata unless the event handler or feature operation independently blocks execution.",
        "- getSubscription and isPaidSubscriber must be read with their actual branch predicates. Null, free, an unknown tier string, and ultimate must not be conflated.",
        "- A free-tier count limit is a real local gate only where it is compared against current state and the action is prevented, capped, or rolled back.",
        "- Do not infer cloud/server enforcement from local UI code.",
        "- No purchase/restore lifecycle is in scope for this audit.",
        "",
    ]
    target = Path("analysis/LOCAL_FEATURE_ENTITLEMENT_GATE_AUDIT_1.72.md")
    target.write_text("\n".join(out), encoding="utf-8")
    print(f"Wrote {target} ({target.stat().st_size:,} bytes)")
    print(f"Pseudo-source lines: {len(lines):,}; indexed state/property hits: {len(state_hits):,}")




def write_local_settings_control_trace() -> None:
    """Extract 1.72 source proof for local capture, persistence and export settings."""
    with gzip.open(SOURCE, "rt", encoding="utf-8", errors="replace") as stream:
        lines = stream.read().splitlines()

    windows = [
        ("Sampling frequency editor and validation", 1176428, 1177250,
         "SamplingFrequencyView/SamplingSelector: Max, presets, custom frequency/period conversion, validation and source-specific setter calls."),
        ("Sensor, Location, Microphone and Camera setting rows", 1183956, 1185000,
         "Local device controls. Ignore subscription/proOnly row flags; inspect actual state callbacks, setters and OS/hardware-dependent options."),
        ("Recording, checkpoint, audio and timestamp settings", 1185314, 1186373,
         "Audio Indicator, checkpoint controls, timestamp format and workflow-adjacent handlers."),
        ("Device Settings and Recording Mechanism", 1186483, 1187344,
         "Boot-start OS path, inline preview/history, confirm-before-ending, Live Activity, Smart Name, Keep Awake and Proximity Lock."),
        ("Combined CSV aggregation settings screen", 1054490, 1055555,
         "Draft state, aggregation option choices/defaults, beforeRemove persistence branch and worker argument mapping."),
        ("Parquet settings screen", 1056940, 1057385,
         "Draft state, precision/compression options, beforeRemove persistence branch and worker option mapping."),
        ("Export format option producer", 1067481, 1067585,
         "Format IDs and option metadata. Product access flags are evidence only and must not be copied."),
        ("ExportScreen format and naming handlers", 1373963, 1374450,
         "Local filename/format selection handlers, compatibility checks and prompt branches; identify the unrestricted underlying option mutation."),
        ("Settings and export preference getters", 573706, 573838,
         "Getter fallbacks for file format, naming and Parquet/aggregation preferences."),
        ("Recording and capture preference getters", 573000, 573706,
         "Shared state getters/setters around recording, checkpoint, annotations and capture preferences."),
    ]

    out = [
        "# Sensor Logger Android 1.72 — local settings control trace",
        "",
        "**Target:** original Android Sensor Logger 1.72 only.",
        "**Purpose:** connect important local settings UI controls to their callbacks, state setters, input conversions and side effects.",
        "**Implementation scope:** all app-imposed subscription/tier/product restrictions, count quotas and premium export flags are intentionally ignored. Preserve only actual OS/permission, hardware/API, shell/process and filesystem constraints.",
        "**Evidence warning:** this is reconstructed Hermes pseudo-source, not original JavaScript. The numeric labels below are pseudo-source line locators, not raw HBC byte offsets. Verify ambiguous control flow against raw HBC/Smali.",
        "",
        f"- Input: {SOURCE.as_posix()}",
        f"- Pseudo-source lines: {len(lines):,}",
        "",
        "## 1. Targeted source windows",
        "",
    ]

    for title, start, end, purpose in windows:
        lo = max(0, start - 1)
        hi = min(len(lines), end)
        out += [
            f"### {title}",
            "",
            f"Pseudo-source range: {start:,}–{end:,}",
            "",
            f"Why this window matters: {purpose}",
            "",
            f"Function markers near range start: {marker_context(lines, lo)}",
            "",
            "~~~text",
        ]
        for i in range(lo, hi):
            out.append(f"{i+1:>8}: {lines[i][:1100]}")
        out += ["~~~", ""]

    setter_names = [
        "setSensorSpeed", "setCoordinatesCloaking", "setLocationPrewarm",
        "setRssiThreshold", "setMicrophoneQuality", "setSensorEnabled",
        "setCameraFacing", "setFlash", "setImageQuality", "setCameraMode",
        "setCameraFps", "setCameraDepth", "setKeepAwake", "setProximityLock",
        "setSmartName", "setCacheNames", "setRecordingWorkflow",
        "setConfirmBeforeEnding", "setLiveActivity", "setCheckpointEnabled",
        "setCheckpointInterval", "setCheckpointMode", "setStartStopTone",
        "setIntervalTone", "setIntervalToneInterval", "setHumanReadable",
        "setTimestampFormat", "setNtp", "setFileFormat", "setFileName",
        "setResampling", "setNumericDownsampling", "setCategoricalDownsampling",
        "setUpsampling", "setNumericDownsamplingAbs", "setParquetPrecision",
        "setParquetCompression",
    ]
    out += [
        "## 2. Setter-reference census",
        "",
        "This index locates exact state setter references in the full 1.72 pseudo-source. A reference does not by itself prove an immediate runtime side effect; read its caller and state-provider implementation.",
        "",
    ]
    for name in setter_names:
        hits = [i for i, line in enumerate(lines) if name in line]
        out += [f"### {name}", "", f"Source-line hits: {len(hits)}", ""]
        for i in hits[:30]:
            out += [
                f"#### Source line {i+1}",
                "",
                f"Nearby function markers: {marker_context(lines, i)}",
                "",
                "~~~text",
                clip(lines, i, before=5, after=10),
                "~~~",
                "",
            ]
        if len(hits) > 30:
            out += [f"Omitted {len(hits)-30} further hits.", ""]

    out += [
        "## 3. Interpretation rules for the local rebuild",
        "",
        "- UI labels and option metadata must be separated from executable setter behavior.",
        "- Ignore product-tier, premium, paywall and app-defined quota branches even when they are enforced in the original UI.",
        "- Keep correctness validation (for example, rejecting nonnumeric input where a numeric interval is required) distinct from product caps.",
        "- A persisted setting change is not proof of an immediate effect on an active recording. Trace re-registration/reconfiguration or classify as future-session-only/unknown.",
        "- For screens with draft state, compare back/pop, RESET and beforeRemove handlers independently; do not assume they save identically.",
        "- Device capability, Android permission, service lifecycle, storage and filesystem failures remain in scope.",
        "",
    ]
    target = Path("analysis/LOCAL_SETTINGS_CONTROL_TRACE_1.72.md")
    target.write_text("\n".join(out), encoding="utf-8")
    print(f"Wrote {target} ({target.stat().st_size:,} bytes)")
    print(f"Pseudo-source lines: {len(lines):,}; windows: {len(windows)}; setter names: {len(setter_names)}")


def write_local_settings_side_effect_trace() -> None:
    """Locate boot-marker and Keep Awake/Proximity Lock consumers in the full 1.72 bundle."""
    with gzip.open(SOURCE, "rt", encoding="utf-8", errors="replace") as stream:
        lines = stream.read().splitlines()

    groups = [
        (
            "Record on Boot and boot-marker state",
            re.compile(r"recordOnBoot|setRecordOnBoot|safeUnlink|/boot|_closure[01]_slot53|DocumentDir"),
            1180000,
            1190000,
            80,
            "The Settings callback stores recordOnBoot, removes DocumentDirectory/boot when disabled, and delegates enabled behavior through a captured closure. The closure must be identified before specifying the rebuild boot integration.",
        ),
        (
            "Keep Awake and Proximity Lock state consumers",
            re.compile(r"getKeepAwake|setKeepAwake|keepAwakeOn|keepAwakeOff|getProximityLock|setProximityLock|activateKeepAwakeAsync|deactivateKeepAwake|KeepAwake|ProximityLock|FLAG_KEEP_SCREEN_ON|WakeLock"),
            None,
            None,
            100,
            "Separate the persisted UI value from any actual Android screen-on/wake-lock operation. Do not equate Keep Awake and Proximity Lock.",
        ),
        (
            "Live Activity/platform capability references",
            re.compile(r"getLiveActivity|setLiveActivity|liveActivity|ActivityKit|LiveActivities|Platform\\.OS|Platform\\.isPad"),
            None,
            None,
            80,
            "Determine whether the UI preference maps to a meaningful Android local operation or is an iOS-only presentation setting.",
        ),
    ]

    out = [
        "# Sensor Logger Android 1.72 — local settings side-effect trace",
        "",
        "**Target:** original Android Sensor Logger 1.72 only.",
        "**Scope:** genuine OS/platform behavior and local setting effects; no app-imposed entitlement or product restrictions.",
        "**Evidence warning:** reconstructed Hermes pseudo-source is navigational evidence, not original JavaScript. Line labels are not raw HBC byte offsets. Resolve ambiguous closure/register flow against raw HBC/Smali.",
        "",
        f"- Input: {SOURCE.as_posix()}",
        f"- Pseudo-source lines: {len(lines):,}",
        "",
    ]

    windows = [
        (
            "LoggerScreen Keep Awake mode application and restoration",
            1440037,
            1440250,
            "The exact keepAwakeOn/keepAwakeOff function definitions and closure variables. Include the following code to identify the caller-facing closure slots.",
        ),
        (
            "LoggerScreen Keep Awake mode and user-interaction timeout",
            1450169,
            1450250,
            "The screen's touch handler schedules a 5-second callback. It distinguishes On & Dim from On & Black, changes display brightness and changes a follow-on state for Black mode.",
        ),
        (
            "LoggerScreen recording-end and Keep Awake state capture",
            1444324,
            1444620,
            "The recording-end handler reads the configured Keep Awake mode and may call the captured mode-off helper during stop/cleanup.",
        ),
        (
            "LoggerScreen Keep Awake consumers and effect lifecycle",
            1446436,
            1450460,
            "LoggerScreen lifecycle/effect handlers after helper definitions. Locate actual invocation of keepAwakeOn/keepAwakeOff and the touch/timeout/overlay behavior.",
        ),
        (
            "LoggerScreen Keep Awake closure references",
            1440000,
            1450500,
            "All direct references to the closures that hold keepAwakeOn/keepAwakeOff, plus related brightness and proximity operations.",
        ),
        (
            "Recording-screen Keep Awake state read and related capture setup",
            1447140,
            1447260,
            "A second consumer of the Keep Awake state near the recording UI; identify whether it affects microphone/camera preview or recording lifecycle.",
        ),
        (
            "Settings renderer setup and boot helper closure environment",
            1181634,
            1181755,
            "The parent Settings renderer and captured helper environment surrounding the Start Recording on Boot state. Use this to identify the closure called after the subscription branch (which will be ignored).",
        ),
        (
            "setupRecordOnBoot helper implementation and callback context",
            1173550,
            1173750,
            "The named 1.72 helper's full local branch and captured environment: it clears recordOnBoot or writes the sensorlogger://boot marker. Compare its capture environment with the Settings component's enabled-path closure call; do not equate synthetic closure-slot numbers across modules.",
        ),
    ]
    for title, start, end, purpose in windows:
        lo, hi = max(0, start - 1), min(len(lines), end)
        out += [
            f"## {title}",
            "",
            f"Pseudo-source range: {start:,}–{end:,}",
            "",
            purpose,
            "",
            f"Function markers near range start: {marker_context(lines, lo)}",
            "",
            "~~~text",
        ]
        for j in range(lo, hi):
            out.append(f"{j+1:>8}: {lines[j][:1100]}")
        out += ["~~~", ""]

    out += [
        "## Exact Keep Awake and boot-handler symbol/reference census",
        "",
        "These names/closure slots are indexed across the entire reconstructed bundle. Definitions are separated from other references so that the component that actually invokes the behavior can be located.",
        "",
    ]
    exact_symbols = [
        "keepAwakeOn",
        "keepAwakeOff",
        "_closure0_slot144",
        "_closure0_slot145",
        "setBrightnessAsync",
        "restoreSystemBrightnessAsync",
        "activateKeepAwakeAsync",
        "deactivateKeepAwake",
        "_closure1_slot53",
        "setupRecordOnBoot",
        "setRecordOnBoot",
        "safeUnlink",
        "DocumentDir",
    ]
    for symbol in exact_symbols:
        hits = [i for i, line in enumerate(lines) if symbol in line]
        out += [f"### \`{symbol}\`", "", f"Source-line hits: **{len(hits)}**", ""]
        for n, i in enumerate(hits[:60], 1):
            lo, hi = max(0, i - 14), min(len(lines), i + 19)
            out += [
                f"#### Hit {n}: pseudo-source line {i+1}",
                "",
                f"Nearby function markers: {marker_context(lines, i, lookback=600)}",
                "",
                "~~~text",
            ]
            for j in range(lo, hi):
                out.append(f"{j+1:>8}: {lines[j][:1100]}")
            out += ["~~~", ""]
        if len(hits) > 60:
            out += [f"Omitted {len(hits)-60} further hits.", ""]

    out += [
        "## LoggerScreen Keep Awake closure references (restricted range)",
        "",
        "Only references within the LoggerScreen module range are shown here; the scan extends through the entire component and its event handlers. The same synthetic closure-slot numbers are reused in other modules and must not be joined across module boundaries.",
        "",
    ]
    for symbol in ["_closure0_slot144", "_closure0_slot145", "_closure0_slot142", "_closure0_slot143", "keepAwakeOn", "keepAwakeOff", "setBrightnessAsync", "restoreSystemBrightnessAsync"]:
        hits = [
            i for i, line in enumerate(lines)
            if 1_440_000 <= i + 1 <= 1_460_000 and symbol in line
        ]
        out += [f"### \`{symbol}\`", "", f"Source-line hits: **{len(hits)}**", ""]
        for n, i in enumerate(hits, 1):
            lo, hi = max(0, i - 10), min(len(lines), i + 16)
            out += [
                f"#### Hit {n}: pseudo-source line {i+1}",
                "",
                f"Nearby function markers: {marker_context(lines, i, lookback=600)}",
                "",
                "~~~text",
            ]
            for j in range(lo, hi):
                out.append(f"{j+1:>8}: {lines[j][:1100]}")
            out += ["~~~", ""]

    out += [
        "## Start Recording on Boot closure references (restricted Settings range)",
        "",
        "Closure slot IDs are only meaningful inside their enclosing function/module. These windows retain the parent and callback context; a same-numbered closure in another module is unrelated.",
        "",
    ]
    for symbol in ["_closure1_slot53", "_closure0_slot53", "_closure1_slot43", "setRecordOnBoot", "safeUnlink", "DocumentDir"]:
        hits = [
            i for i, line in enumerate(lines)
            if 1_181_600 <= i + 1 <= 1_187_300 and symbol in line
        ]
        out += [f"### \`{symbol}\`", "", f"Source-line hits: **{len(hits)}**", ""]
        for n, i in enumerate(hits, 1):
            lo, hi = max(0, i - 12), min(len(lines), i + 20)
            out += [
                f"#### Hit {n}: pseudo-source line {i+1}",
                "",
                f"Nearby function markers: {marker_context(lines, i, lookback=600)}",
                "",
                "~~~text",
            ]
            for j in range(lo, hi):
                out.append(f"{j+1:>8}: {lines[j][:1100]}")
            out += ["~~~", ""]

    for title, rx, start, end, limit, purpose in groups:
        hits = [
            i for i, line in enumerate(lines)
            if rx.search(line)
            and (start is None or start <= i + 1 <= end)
        ]
        out += [
            f"## {title}",
            "",
            purpose,
            "",
            f"Matched source lines: **{len(hits)}**",
            "",
        ]
        for n, i in enumerate(hits[:limit], 1):
            lo, hi = max(0, i - 12), min(len(lines), i + 15)
            out += [
                f"### Hit {n}: pseudo-source line {i+1}",
                "",
                f"Nearby function markers: {marker_context(lines, i, lookback=400)}",
                "",
                "~~~text",
            ]
            for j in range(lo, hi):
                out.append(f"{j+1:>8}: {lines[j][:1100]}")
            out += ["~~~", ""]
        if len(hits) > limit:
            out += [f"Omitted {len(hits)-limit} further matches.", ""]

    out += [
        "## Interpretation boundary",
        "",
        "- A persisted \`recordOnBoot\` preference is not, on its own, proof that Android will start the app or a recording after boot.",
        "- A file marker under the app's document directory is application state, not an Android boot permission. Trace the actual receiver/service/boot-completed path separately.",
        "- A Keep Awake setting and a Proximity Lock setting are distinct preferences; trace their consumers before assigning Android behavior.",
        "- iOS-only Live Activity behavior must not be ported as a fake Android feature.",
        "- Any actual Android permission, boot receiver restriction, foreground-service requirement, wake-lock requirement, hardware capability or filesystem error remains in scope.",
        "",
    ]
    target = Path("analysis/LOCAL_SETTINGS_SIDE_EFFECT_TRACE_1.72.md")
    target.write_text("\n".join(out), encoding="utf-8")
    print(f"Wrote {target} ({target.stat().st_size:,} bytes)")
    print(f"Pseudo-source lines: {len(lines):,}; grouped searches: {len(groups)}")




if __name__ == "__main__":
    main()
    write_local_feature_gate_audit()
    write_local_settings_control_trace()
    write_local_settings_side_effect_trace()
