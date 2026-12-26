#!/usr/bin/env bash
# Capture reproducible original Sensor Logger APK runtime evidence.
# Usage:
#   PACKAGE=<installed.package.id> ./analysis/scripts/capture_original_apk_fixture.sh <output-dir> [adb-serial]
#
# This helper does not start/stop the app or alter its data. The operator performs
# each UI action at the prompts. Keep the output local: logcat/screenshots may
# contain private device, location or recording information.

set -Eeuo pipefail
umask 077

PACKAGE="${PACKAGE:-}"
OUTPUT_DIR="${1:-}"
ADB_SERIAL="${2:-${ADB_SERIAL:-}}"
CAPTURE_SCREENSHOTS="${CAPTURE_SCREENSHOTS:-0}"

usage() {
  cat >&2 <<'EOF'
Usage:
  PACKAGE=<installed.package.id> capture_original_apk_fixture.sh <output-dir> [adb-serial]

Optional:
  ADB_SERIAL=<serial>              Select one adb device.
  CAPTURE_SCREENSHOTS=1            Save a screenshot at every snapshot prompt.

Example:
  PACKAGE=com.example.sensorlogger CAPTURE_SCREENSHOTS=1 \
    ./analysis/scripts/capture_original_apk_fixture.sh ./fixture-RT01
EOF
}

if [[ -z "$PACKAGE" || -z "$OUTPUT_DIR" ]]; then
  usage
  exit 2
fi

if ! command -v adb >/dev/null 2>&1; then
  echo "ERROR: adb was not found on PATH." >&2
  exit 127
fi

ADB=(adb)
if [[ -n "$ADB_SERIAL" ]]; then
  ADB+=(-s "$ADB_SERIAL")
else
  mapfile -t ONLINE_DEVICES < <(adb devices | awk 'NR > 1 && $2 == "device" {print $1}')
  if [[ ${#ONLINE_DEVICES[@]} -ne 1 ]]; then
    echo "ERROR: expected exactly one online adb device; found ${#ONLINE_DEVICES[@]}." >&2
    echo "Set ADB_SERIAL or pass the device serial as the second argument." >&2
    adb devices -l >&2
    exit 2
  fi
  ADB+=(-s "${ONLINE_DEVICES[0]}")
fi

"${ADB[@]}" get-state >/dev/null

mkdir -p "$OUTPUT_DIR/snapshots" "$OUTPUT_DIR/apks"
OUTPUT_DIR="$(cd "$OUTPUT_DIR" && pwd)"
LOGCAT_FILE="$OUTPUT_DIR/logcat-threadtime.txt"
LOGCAT_PID=""

finish() {
  local status=$?
  if [[ -n "$LOGCAT_PID" ]]; then
    kill "$LOGCAT_PID" 2>/dev/null || true
    wait "$LOGCAT_PID" 2>/dev/null || true
  fi
  (
    cd "$OUTPUT_DIR"
    find . -type f ! -name SHA256SUMS.txt -print0 |
      sort -z |
      xargs -0 -r sha256sum
  ) > "$OUTPUT_DIR/SHA256SUMS.txt"
  echo
  echo "Fixture capture finished (exit status $status)."
  echo "Output: $OUTPUT_DIR"
  echo "Manifest: $OUTPUT_DIR/SHA256SUMS.txt"
  exit "$status"
}
trap finish EXIT
trap 'exit 130' INT
trap 'exit 143' TERM

capture_file() {
  local remote_path="$1"
  local local_path="$2"
  "${ADB[@]}" pull "$remote_path" "$local_path" >/dev/null
}

snapshot() {
  local label="$1"
  local target="$OUTPUT_DIR/snapshots/$label"
  mkdir -p "$target"

  {
    printf 'host_time='
    date --iso-8601=ns 2>/dev/null || date
    printf 'package=%s\n' "$PACKAGE"
    printf 'device_model='
    "${ADB[@]}" shell getprop ro.product.model | tr -d '\r'
    printf 'android_release='
    "${ADB[@]}" shell getprop ro.build.version.release | tr -d '\r'
    printf 'build_fingerprint='
    "${ADB[@]}" shell getprop ro.build.fingerprint | tr -d '\r'
    printf 'security_patch='
    "${ADB[@]}" shell getprop ro.build.version.security_patch | tr -d '\r'
    printf 'device_time='
    "${ADB[@]}" shell date -Iseconds | tr -d '\r'
  } > "$target/environment.txt"

  "${ADB[@]}" shell dumpsys sensorservice > "$target/sensorservice.txt" 2>&1
  "${ADB[@]}" shell dumpsys activity services > "$target/activity-services.txt" 2>&1
  "${ADB[@]}" shell dumpsys package "$PACKAGE" > "$target/package-state.txt" 2>&1
  "${ADB[@]}" shell dumpsys battery > "$target/battery.txt" 2>&1
  "${ADB[@]}" shell df -h /data > "$target/data-filesystem.txt" 2>&1

  if [[ "$CAPTURE_SCREENSHOTS" == "1" ]]; then
    "${ADB[@]}" exec-out screencap -p > "$target/screen.png" 2>"$target/screencap.stderr" ||
      rm -f "$target/screen.png"
  fi

  echo "Captured snapshot: $label"
}

prompt_snapshot() {
  local label="$1"
  local instruction="$2"
  printf '\n%s\n' "$instruction"
  read -r -p "Press Enter to capture '$label' (Ctrl+C to stop): " _
  snapshot "$label"
}

optional_snapshot() {
  local label="$1"
  local instruction="$2"
  local answer=""
  printf '\n%s\n' "$instruction"
  read -r -p "Press Enter to capture '$label', or type 's' to skip it: " answer
  if [[ "$answer" == "s" || "$answer" == "S" ]]; then
    mkdir -p "$OUTPUT_DIR/snapshots/$label"
    printf 'skipped by operator at %s\n' "$(date --iso-8601=seconds 2>/dev/null || date)" \
      > "$OUTPUT_DIR/snapshots/$label/SKIPPED.txt"
    echo "Skipped snapshot: $label"
  else
    snapshot "$label"
  fi
}

echo "Target package: $PACKAGE"
echo "Output directory: $OUTPUT_DIR"
echo "Device: $("${ADB[@]}" shell getprop ro.product.model | tr -d '\r')"
echo
echo "The helper does not start or stop recording. Follow the prompts and perform"
echo "the requested actions in the original app. Export the complete recording"
echo "folder separately and copy it into this fixture directory after capture."
echo "Logcat and screenshots may contain sensitive data; do not commit them blindly."
echo

# Preserve exact installed base/split APK inputs where Package Manager exposes them.
mapfile -t APK_PATHS < <(
  "${ADB[@]}" shell pm path "$PACKAGE" 2>/dev/null |
    tr -d '\r' |
    sed -n 's/^package://p'
)
if [[ ${#APK_PATHS[@]} -eq 0 ]]; then
  echo "ERROR: package '$PACKAGE' is not installed or pm path returned no APK paths." >&2
  exit 1
fi

: > "$OUTPUT_DIR/installed-apks.txt"
: > "$OUTPUT_DIR/installed-apk-sha256.txt"
for remote in "${APK_PATHS[@]}"; do
  name="$(basename "$remote")"
  local_file="$OUTPUT_DIR/apks/$name"
  printf '%s\n' "$remote" >> "$OUTPUT_DIR/installed-apks.txt"
  capture_file "$remote" "$local_file"
  sha256sum "$local_file" >> "$OUTPUT_DIR/installed-apk-sha256.txt"
done

{
  printf 'package=%s\n' "$PACKAGE"
  "${ADB[@]}" shell dumpsys package "$PACKAGE"
} > "$OUTPUT_DIR/package-before.txt" 2>&1

# Start from the current log buffer position without clearing system logs.
"${ADB[@]}" logcat -b all -v threadtime > "$LOGCAT_FILE" 2>&1 &
LOGCAT_PID=$!
sleep 1
if ! kill -0 "$LOGCAT_PID" 2>/dev/null; then
  echo "ERROR: logcat capture did not stay running." >&2
  exit 1
fi

snapshot "before-recording"

prompt_snapshot "recording-started" \
  "Start a normal LoggerScreen recording. Wait until the UI indicates recording has begun."
prompt_snapshot "first-data-visible" \
  "Wait until the first source row/file is visible or otherwise confirmable, then capture."
optional_snapshot "checkpoint-1" \
  "Allow checkpoint 1 to complete. Skip this snapshot if checkpointing is not configured."
optional_snapshot "checkpoint-2" \
  "Allow checkpoint 2 to complete. Skip this snapshot if a second checkpoint is not part of this fixture."
prompt_snapshot "after-stop" \
  "Stop recording normally and wait for finalization to finish."
snapshot "post-stop"

cat > "$OUTPUT_DIR/fixture-notes.txt" <<EOF
Package: $PACKAGE
Device serial: not recorded by this helper
Installed APK paths: see installed-apks.txt
Installed APK SHA-256: see installed-apk-sha256.txt
Capture screenshots: $CAPTURE_SCREENSHOTS

Operator must add:
- exact app version and selected source/settings configuration;
- checkpoint mode/interval and whether Microphone was actively recording;
- action timestamps and any prompt skipped;
- the complete exported recording folder;
- file inventory and hash manifest for exported recording files;
- observed differences from the static expectation.
EOF

echo
echo "Capture prompts completed. Export the complete recording folder separately."
echo "Do not mark a fixture PASS until the exported files and observed behavior are reviewed."
