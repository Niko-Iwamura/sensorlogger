#!/usr/bin/env bash
# Guided ADB capture for the original Sensor Logger 1.72 RT-01 matrix.
# The operator performs every UI action. This script captures state and timing;
# it does not tap controls, change app settings, stop the app, or export app data.
#
# Usage:
#   PACKAGE=<installed.package.id> bash ./analysis/scripts/capture_rt01_matrix.sh <output-dir> [adb-serial]
#
# Optional:
#   ADB_SERIAL=<serial>              Select one adb device.
#   CAPTURE_SCREENSHOTS=1            Save a screenshot at each prompted stage.

set -Eeuo pipefail
umask 077

PACKAGE="${PACKAGE:-}"
OUTPUT_DIR="${1:-}"
ADB_SERIAL="${2:-${ADB_SERIAL:-}}"
CAPTURE_SCREENSHOTS="${CAPTURE_SCREENSHOTS:-0}"

usage() {
  cat >&2 <<'EOF'
Usage:
  PACKAGE=<installed.package.id> capture_rt01_matrix.sh <output-dir> [adb-serial]

Optional:
  ADB_SERIAL=<serial>              Select one adb device.
  CAPTURE_SCREENSHOTS=1            Save a screenshot at each prompted stage.

Example:
  PACKAGE=com.example.sensorlogger CAPTURE_SCREENSHOTS=1 \
    bash ./analysis/scripts/capture_rt01_matrix.sh ./fixture-RT01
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
mkdir -p "$OUTPUT_DIR/snapshots" "$OUTPUT_DIR/apks" "$OUTPUT_DIR/markers"
OUTPUT_DIR="$(cd "$OUTPUT_DIR" && pwd)"
LOGCAT_FILE="$OUTPUT_DIR/logcat-threadtime.txt"
TIMELINE_FILE="$OUTPUT_DIR/timeline.tsv"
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
  printf '\nCapture finished (exit status %s).\n' "$status"
  printf 'Output: %s\nManifest: %s\n' "$OUTPUT_DIR" "$OUTPUT_DIR/SHA256SUMS.txt"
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

mark() {
  local label="$1"
  local note="$2"
  local host_time device_time device_uptime marker_name
  host_time="$(date -u '+%Y-%m-%dT%H:%M:%S.%NZ')"
  device_time="$("${ADB[@]}" shell date -Iseconds 2>/dev/null | tr -d '\r' || true)"
  device_uptime="$("${ADB[@]}" shell cat /proc/uptime 2>/dev/null | tr -d '\r' || true)"
  marker_name="${label//\//_}"

  printf '%s\t%s\t%s\t%s\n' "$host_time" "$device_time" "$device_uptime" "$label" \
    >> "$TIMELINE_FILE"
  printf 'host_time=%s\ndevice_time=%s\ndevice_uptime=%s\nlabel=%s\nnote=%s\n' \
    "$host_time" "$device_time" "$device_uptime" "$label" "$note" \
    > "$OUTPUT_DIR/markers/$marker_name.txt"

  # Device log markers give the operator's action timeline a logcat anchor.
  "${ADB[@]}" shell log -t RT01_MARK "$label :: $note" >/dev/null 2>&1 || true
  printf 'Marked: %s\n' "$label"
}

snapshot() {
  local scenario="$1"
  local stage="$2"
  local target="$OUTPUT_DIR/snapshots/$scenario/$stage"
  mkdir -p "$target"

  {
    printf 'host_time_utc='
    date -u '+%Y-%m-%dT%H:%M:%S.%NZ'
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
    printf 'device_uptime='
    "${ADB[@]}" shell cat /proc/uptime | tr -d '\r'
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

  printf 'Captured snapshot: %s/%s\n' "$scenario" "$stage"
}

prompt_stage() {
  local scenario="$1"
  local stage="$2"
  local instruction="$3"
  printf '\n%s\n' "$instruction"
  read -r -p "Press Enter immediately after the action to mark '$scenario/$stage': " _
  mark "$scenario/$stage" "$instruction"
  snapshot "$scenario" "$stage"
}

prompt_note() {
  local prompt="$1"
  printf '\n%s\n' "$prompt"
  read -r -p "Press Enter when ready to continue (Ctrl+C to stop): " _
}

echo "Target package: $PACKAGE"
echo "Output directory: $OUTPUT_DIR"
echo "Device: $("${ADB[@]}" shell getprop ro.product.model | tr -d '\r')"
echo
echo "The helper does not tap controls, modify app settings, or clear logcat."
echo "Follow the prompts and perform actions in the original Sensor Logger app."
echo "Keep Microphone, Camera and checkpointing disabled for the 01-A to 01-D baseline."
echo "Export each completed recording folder separately after the scenarios."
echo "Logcat, screenshots and sensor recordings may contain private information."
echo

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

printf 'host_time_utc\tdevice_time\tdevice_uptime\tlabel\n' > "$TIMELINE_FILE"

# Preserve the current log buffer; marker entries delimit this capture session.
"${ADB[@]}" logcat -b all -v threadtime > "$LOGCAT_FILE" 2>&1 &
LOGCAT_PID=$!
sleep 1
if ! kill -0 "$LOGCAT_PID" 2>/dev/null; then
  echo "ERROR: logcat capture did not stay running." >&2
  exit 1
fi

snapshot "00-baseline" "before-matrix"
mark "matrix/begin" "RT-01 guided capture started"

# 01-A: normal start, first row, stable recording, normal stop.
prompt_stage "01-A-normal" "start-tap" \
  "From idle, tap Start once. Press Enter immediately after the tap."
prompt_stage "01-A-normal" "first-live-sample" \
  "Wait until the first live sample is displayed by LoggerScreen, then mark it. The persisted CSV row is identified after export."
prompt_note "Leave the recording running for about five more seconds."
mark "01-A-normal/stable-five-seconds" "Recording remained active for an additional five seconds"
snapshot "01-A-normal" "stable-five-seconds"
prompt_stage "01-A-normal" "stop-tap" \
  "Tap Stop once. Press Enter immediately after the tap."
prompt_stage "01-A-normal" "finalized" \
  "Wait until the UI has finished stopping/finalizing, then mark it."

# 01-B: immediate start/stop pair.
prompt_note "Return to the idle LoggerScreen. Prepare a separate immediate-stop recording."
prompt_stage "01-B-immediate-stop" "start-stop-pair" \
  "Tap Start and immediately tap Stop; press Enter immediately after the Stop tap."
prompt_stage "01-B-immediate-stop" "finalized" \
  "Wait until the app has finished its stop/finalization path, then mark it."

# 01-C: repeat the start action while the first transition is in progress.
prompt_note "Return to idle. The next case tests a rapid duplicate start action."
prompt_stage "01-C-duplicate-start" "repeated-start" \
  "Tap Start, then quickly repeat the start action while the first transition is still in progress. Mark after the second action."
prompt_stage "01-C-duplicate-start" "first-live-sample" \
  "When the resulting recording displays its first live sample, mark it. The persisted CSV row is identified after export."
prompt_stage "01-C-duplicate-start" "stop-tap" \
  "Tap Stop once and mark immediately after the tap."
prompt_stage "01-C-duplicate-start" "finalized" \
  "Wait for stop/finalization to complete, then mark it."

# 01-D: normal stop while a fast source is producing callbacks.
prompt_note "Return to idle. Keep the same fast source enabled for the stop-under-load case."
prompt_stage "01-D-stop-under-load" "start-tap" \
  "Tap Start once and mark immediately after the tap."
prompt_note "Wait until multiple rows are visible and the source is actively producing data."
prompt_stage "01-D-stop-under-load" "stop-tap" \
  "Tap Stop while the fast source is active; mark immediately after the tap."
prompt_stage "01-D-stop-under-load" "finalized" \
  "Wait until the UI has completed finalization, then mark it."

# 01-E: background/resume behavior.
prompt_note "Return to idle. Use the same source configuration; do not force-stop the app."
prompt_stage "01-E-background-resume" "start-tap" \
  "Tap Start once and mark immediately after the tap."
prompt_stage "01-E-background-resume" "background-screen-off" \
  "Press Home and turn the screen off. Mark immediately after the device is backgrounded."
prompt_note "Leave the device backgrounded for about 10 seconds, then wake it and return to Sensor Logger."
prompt_stage "01-E-background-resume" "foreground-resume" \
  "Return to the app without force-stopping it; mark when LoggerScreen is visible."
prompt_stage "01-E-background-resume" "stop-tap" \
  "Tap Stop and mark immediately after the tap."
prompt_stage "01-E-background-resume" "finalized" \
  "Wait until finalization completes, then mark it."

cat > "$OUTPUT_DIR/INSTRUMENTATION_CASES_NOT_RUN.txt" <<'EOF'
The following RT-01 cases are not safely or conclusively covered by ordinary retail-device interaction:
- 01-F: force SensorManager.registerListener to return false and, in a separate run, throw.
- 01-G: inject a selected per-source writer close rejection.
- 01-H: timestamp callbacks relative to native final-batch emission, JS listener removal and writer-map deletion.

Do not mark these cases PASS from a permission-denied test, a dumpsys snapshot, or an ordinary successful stop.
Use a controlled instrumented environment and preserve the injection point and monotonic call trace.
EOF

mark "matrix/end" "Guided RT-01 retail-device capture stages completed"
cat > "$OUTPUT_DIR/fixture-notes.txt" <<EOF
Package: $PACKAGE
Device serial: not recorded by this helper
Installed APK paths: see installed-apks.txt
Installed APK SHA-256: see installed-apk-sha256.txt
Capture screenshots: $CAPTURE_SCREENSHOTS

Operator must add:
- exact app version and source/sampling configuration;
- OS build, permissions, battery-optimization and Location state if relevant;
- one exported recording directory per case;
- recording file inventory and SHA-256 manifest per case;
- first 20 CSV rows and final 20 rows per source;
- UI observations, catalogue state and any errors;
- completed RT01 result worksheet from RT01_START_EVENT_STOP_VALIDATION_1.72.md.

Cases 01-F, 01-G and 01-H remain NOT RUN unless a controlled instrumented setup is used.
EOF

echo
echo "Retail-device capture stages completed."
echo "Export each recording folder separately and review all captured data for private information."
echo "Do not mark RT-01 complete until CSV/media artifacts and observations have been reviewed."
