#!/usr/bin/env bash
# Read-only ADB preflight for the original Sensor Logger 1.72 installation.
# Does not launch/stop the app, change settings/permissions, clear logs or read app-private data.
set -Eeuo pipefail
umask 077

PACKAGE="${ORIGINAL_PACKAGE:-com.kelvin.sensorapp}"
OUTPUT_DIR="${1:-./original-app-preflight}"
REFERENCE_BASE_SHA256="19e2c78bd4cfef3128c5523745ff69a3f0079ac9bf9541547af08116bedd3f87"

command -v adb >/dev/null 2>&1 || { echo "ERROR: adb not found." >&2; exit 127; }

if [[ -n "${ADB_SERIAL:-}" ]]; then
  ADB=(adb -s "$ADB_SERIAL")
else
  mapfile -t DEVICES < <(adb devices | awk 'NR > 1 && NF >= 2 && $2 == "device" {print $1}')
  if [[ ${#DEVICES[@]} -ne 1 ]]; then
    echo "ERROR: expected exactly one authorized ADB device; found ${#DEVICES[@]}." >&2
    adb devices | awk 'NR == 1 {print; next} NF >= 2 {printf "<serial hidden>\\t%s\\n", $2}' >&2
    exit 2
  fi
  ADB=(adb -s "${DEVICES[0]}")
fi
"${ADB[@]}" get-state >/dev/null

mapfile -t APK_PATHS < <("${ADB[@]}" shell pm path "$PACKAGE" 2>/dev/null | tr -d '\\r' | sed -n 's/^package://p')
if [[ ${#APK_PATHS[@]} -eq 0 ]]; then
  echo "ERROR: original package '$PACKAGE' is not installed." >&2
  echo "No package was installed, launched or modified by this script." >&2
  exit 3
fi

mkdir -p "$OUTPUT_DIR"
OUTPUT_DIR="$(cd "$OUTPUT_DIR" && pwd)"
REPORT="$OUTPUT_DIR/preflight.txt"

{
  echo "fixture=original-sensorlogger-runtime-preflight"
  echo "package=$PACKAGE"
  echo "capture_utc=$(date -u '+%Y-%m-%dT%H:%M:%S.%NZ')"
  echo "device_model=$("${ADB[@]}" shell getprop ro.product.model | tr -d '\\r')"
  echo "device_manufacturer=$("${ADB[@]}" shell getprop ro.product.manufacturer | tr -d '\\r')"
  echo "android_release=$("${ADB[@]}" shell getprop ro.build.version.release | tr -d '\\r')"
  echo "android_api=$("${ADB[@]}" shell getprop ro.build.version.sdk | tr -d '\\r')"
  echo "build_fingerprint=$("${ADB[@]}" shell getprop ro.build.fingerprint | tr -d '\\r')"
  echo "security_patch=$("${ADB[@]}" shell getprop ro.build.version.security_patch | tr -d '\\r')"
  echo "device_time=$("${ADB[@]}" shell date -Iseconds | tr -d '\\r')"
  echo "device_uptime=$("${ADB[@]}" shell cat /proc/uptime | tr -d '\\r')"
  echo "package_process_pid=$("${ADB[@]}" shell pidof "$PACKAGE" 2>/dev/null | tr -d '\\r' || true)"
  echo
  echo "[package version and install metadata]"
  "${ADB[@]}" shell dumpsys package "$PACKAGE" |
    grep -E 'versionCode=|versionName=|firstInstallTime=|lastUpdateTime=|installerPackageName=|codePath=|userId=' || true
  echo
  echo "[installed APK paths]"
  printf '%s\\n' "${APK_PATHS[@]}" | sed 's#^.*/#/#'
} > "$REPORT"

BASE_PATH=""
for remote in "${APK_PATHS[@]}"; do
  if [[ "$remote" == */base.apk ]]; then BASE_PATH="$remote"; break; fi
done
if [[ -z "$BASE_PATH" ]]; then
  echo "ERROR: pm path did not expose a base.apk path." >&2
  exit 4
fi

TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT
adb_path="${TMP_DIR}/base.apk"
"${ADB[@]}" pull "$BASE_PATH" "$adb_path" >/dev/null
INSTALLED_BASE_SHA256="$(sha256sum "$adb_path" | awk '{print $1}')"
{
  echo
  echo "[base APK identity]"
  echo "installed_base_sha256=$INSTALLED_BASE_SHA256"
  echo "reference_1_72_base_sha256=$REFERENCE_BASE_SHA256"
  if [[ "$INSTALLED_BASE_SHA256" == "$REFERENCE_BASE_SHA256" ]]; then
    echo "base_apk_match=EXACT"
  else
    echo "base_apk_match=DIFFERENT"
  fi
} >> "$REPORT"

"${ADB[@]}" shell dumpsys package "$PACKAGE" > "$OUTPUT_DIR/package-dump.txt" 2>&1
"${ADB[@]}" shell cmd appops get "$PACKAGE" > "$OUTPUT_DIR/appops.txt" 2>&1 || true
"${ADB[@]}" shell dumpsys sensorservice > "$OUTPUT_DIR/sensorservice.txt" 2>&1
"${ADB[@]}" shell dumpsys activity activities > "$OUTPUT_DIR/activity-activities.txt" 2>&1
"${ADB[@]}" shell dumpsys activity services > "$OUTPUT_DIR/activity-services.txt" 2>&1
"${ADB[@]}" shell dumpsys battery > "$OUTPUT_DIR/battery.txt" 2>&1
"${ADB[@]}" shell dumpsys power > "$OUTPUT_DIR/power.txt" 2>&1
"${ADB[@]}" shell df -h /data > "$OUTPUT_DIR/data-filesystem.txt" 2>&1

{
  echo
  echo "[foreground activity summary]"
  grep -E 'topResumedActivity|mResumedActivity|ResumedActivity' "$OUTPUT_DIR/activity-activities.txt" | tail -n 10 || true
  echo
  echo "[package service summary]"
  grep -F "$PACKAGE" "$OUTPUT_DIR/activity-services.txt" | head -n 30 || true
  echo
  echo "[battery/power summary]"
  grep -E 'level:|status:|mWakefulness=|mIsPowered=' "$OUTPUT_DIR/battery.txt" "$OUTPUT_DIR/power.txt" | head -n 30 || true
} >> "$REPORT"

(
  cd "$OUTPUT_DIR"
  find . -type f ! -name SHA256SUMS.txt -print0 | sort -z | xargs -0 -r sha256sum
) > "$OUTPUT_DIR/SHA256SUMS.txt"

cat "$REPORT"
echo
echo "Read-only preflight written to: $OUTPUT_DIR"
echo "The app was not launched, stopped, reconfigured, or cleared."
