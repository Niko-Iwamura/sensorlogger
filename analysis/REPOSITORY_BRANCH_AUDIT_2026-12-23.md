# Repository branch audit — 2026-12-23

## Scope and method

Inspected every branch returned by GitHub's repository branch API (100-item page; four branches present), recursively enumerated each branch tree, checked branch heads and recent commits, read branch-specific status/specification files, inspected representative Kotlin implementation files, checked workflow definitions and recent Actions runs, and compared branch histories where GitHub could calculate a merge base.

This is a repository-state audit, not a claim that every source file in every branch received a line-by-line code review. The APK reverse-engineering work remains scoped to Sensor Logger 1.72 on `inspect-original-apks`; older 1.71 evidence in the repository is retained as historical reference.

## Current branch inventory

| Branch | HEAD (2026-12-23 check) | Last commit | Files | Role / assessment |
|---|---|---|---:|---|
| `inspect-original-apks` | `4615203684796abcd75175e200dea174e0c2eb43` | 2026-12-23 11:42:58Z | 251 | Current reverse-engineering/evidence branch. Most complete analysis set, including dedicated 1.72 Hermes/Smali evidence, reproducible trace scripts, Smart Name/cache and StepWindow reports, and analysis TODO/status. |
| `main` | `aeaa54925f3fb8ec506cb004872bc76d2097bd3a` | 2026-12-20 16:11:55Z | 225 | Published analysis snapshot and source/archive collection. Contains substantial 1.71/1.72 analysis, but is behind the active analysis branch for the newest 1.72-only reports and tracking updates. |
| `rebuild-v3.1-parity` | `2ef8a1b2a667cdcb515436e9d62e0ee2f375d668` | 2026-12-12 08:30:13Z | 122 | Separate Kotlin/Android Views implementation, not just documentation. Contains app source, XML/resources, unit tests, Gradle build, and a parity TODO. Its stated reference target is original Sensor Logger 1.71. |
| `ui-tree-parity-2026-12-10` | `d0e0464869931082cd28dc18a301cd56eb86b9d0` | 2026-12-11 08:25:10Z | 13 | UI-tree overlay package and application instructions. It contains a compatibility patch and overlay ZIP, but no directly expanded Android app source tree. It is a UI reference/delivery artifact, not the current implementation branch. |

All four branches are unprotected.

## Branch-by-branch findings

### 1. inspect-original-apks — authoritative current reverse-engineering branch

The branch contains:
- Original 1.71 and 1.72 APK/Hermes evidence inventories and retained compressed pseudo-source/disassembly.
- Human-readable recording, writer persistence, checkpoint/segment, annotation, Bluetooth, native acquisition, media, Network/Wi-Fi, Sensor Zoo, filtering and export reports.
- Dedicated 1.72 reports for StepWindow capacity/ring-buffer semantics and Smart Name/cached-location naming.
- Reproducible bounded trace scripts and GitHub Actions workflows, including a dedicated 1.72-only StepWindow trace.
- Current 1.72-only `ANALYSIS_TODO.md` and `ANALYSIS_STATUS.md`.

Latest verified analysis commits include:
- `0e509ed470` — Smart Name title-persistence boundary trace.
- `0fd655ea9e` — refined remaining Smart Name hand-off TODO.
- `4615203684` — status clarification.

The 1.72 StepWindow workflow run `51321524191` completed successfully. The broad 1.72 extraction run `51320931877` also completed successfully. Two older dual-version StepWindow workflow attempts failed; they are historical failures and do not invalidate the later dedicated 1.72-only run.

Remaining work is explicitly static-analysis/runtime-fixture work, not an excuse to claim runtime parity. Current TODOs include step-filter runtime fixtures, acquisition timing/permission/restart fixtures, Network/Wi-Fi/cellular edge validation, and unresolved Smart Name segment-title consumer plus geocoder/cache fallback fixtures.

### 2. main — published but not the freshest analysis state

The branch contains 225 files and a broad copy of the reverse-engineering reports and APK evidence. Its `analysis/README.md` documents the evidence map and correctly warns that Hermes pseudo-source is imperfect reconstructed output, not original JavaScript. It also documents the local-only rebuild boundary and excludes cloud/MQTT/HTTP streaming/external sharing from the intended target.

Its `analysis/ANALYSIS_STATUS.md` is dated 2026-12-20 and already points to `inspect-original-apks` as the working branch. It does not contain the newest 1.72-only Smart Name and StepWindow reports present on the active analysis branch. Treat `main` as a published snapshot, not the place to continue reverse-engineering without first reconciling its divergence.

The root `UI_LAYOUT_original.md` is a valuable 1.71 device-observation record. It explicitly lists unexplored UI areas, including the active recording screen, several subpages and dialogs. It also records observed differences in the older rebuild.

### 3. rebuild-v3.1-parity — real native implementation and the key branch not to overlook

This branch is materially different from the two analysis/UI branches. It contains a complete Android Gradle project with Kotlin source under `app/src/main/java/com/zcode/sensorlogger/`, layouts/resources, a debug APK, and tests.

Representative implementation inspected:
- `MainActivity.kt`: five-tab shell and child-screen stack navigation.
- `LoggerFragment.kt`: sensor list, warning state, recording controls, permissions and annotation action.
- `RecordingService.kt`: foreground service, Android sensor/location callbacks, CSV writers, periodic flush and stop-on-I/O-error path.
- `RecordingWriter.kt`: buffered CSV writer and timestamp fields.
- `RecordingsRepository.kt`: catalogue load/sort, Metadata.csv reading, local sidecar rename/tags, recursive delete and manifest handling.
- `ExportUtils.kt`: ZIP, JSON, SQLite, SpreadsheetML-style Excel output and KML helpers.
- `SettingsFragment.kt`: some settings are functional, while many rows explicitly display “not implemented”.
- `LocationCloakingTest.kt`: JVM tests for precise/rounded/dropped coordinates and JavaScript-style negative rounding.

The README is unusually candid about backend limitations. Implemented local sources include several phone sensors, location, light, step counter, battery, brightness and optional root-interface channels. Camera, microphone, activity recognition, WearOS and Bluetooth beacon scanning/decoding are not implemented. Combined CSV is not implemented. The export README claims Excel Sheets support, but the inspected helper describes SpreadsheetML XML written as `.xls`; the active TODO correctly flags replacing it with a genuine `.xlsx`.

The branch's `docs/PARITY_TODO.md` is the most detailed implementation backlog. It already contains a large amount of prior original-app analysis that should not be repeated from scratch. It marks some recording metadata, annotation, catalogue, sort, tags, location cloaking and system-compass work as implemented, but many parity-critical items remain open:
- Exact Metadata.csv fixtures, annotation semantics, checkpoint rotation, crash durability and segment accounting.
- Smart Name and Cached Names parity.
- Per-sensor sampling periods/custom validation, uncalibrated sensor selection, additional location streams, TotalAcceleration, Orientation quaternion/radian format, barometer relative altitude, pedometer baseline and battery-current units.
- Ordinary Network.csv, WiFi.csv and Bluetooth capture; root-interface channels are explicitly not substitutes.
- Sensor Zoo AHRS/step/compass/route algorithms and event throttling.
- Combined CSV aggregation, genuine XLSX, filename token/preset parity, export staging/queue/cache/Tags.csv side effects and local SAF save.
- Fixture tests and physical-device validation.

**Build evidence:** the Android Actions workflow runs `clean testDebugUnitTest assembleDebug`. The latest run for HEAD, `48952571024`, completed successfully. This is evidence that the branch's unit-test task and debug assembly passed in CI at that commit; it is not evidence of physical-device correctness or full parity. The branch README warns that the APK committed in the tree predates later source fixes and should not be installed as if it were the current build.

The branch's last commit is 2026-12-12. Its declared target is original 1.71, while the active reverse-engineering effort is now explicitly 1.72-only. Before implementation resumes, its assumptions should be reconciled against the 1.72 evidence reports rather than silently treating old TODO claims as verified 1.72 behaviour.

### 4. ui-tree-parity-2026-12-10 — separate UI overlay package

This branch contains 13 files, including `UI_TREE_PARITY.md`, `ui-tree-parity-overlay.zip`, and `ui-tree-parity-compat.patch`. The documentation says the overlay provides Kotlin/XML UI replacements for Logger, View Sensor, Settings, Recordings, Studies, Stories and About. The compatibility patch adds aliases in `SensorCatalog.kt`.

The documentation gives manual steps to extract the archived rebuild source, apply the overlay ZIP, apply the compatibility patch, and build. It explicitly says the overlay is UI-tree parity only: cloud/WearOS/camera/microphone/activity/Bluetooth functionality is not implemented, and the branch's verification section says no Gradle/Android build or device-side visual comparison was run for this overlay.

This branch is therefore a UI reference artifact. It is not a newer or more complete implementation than `rebuild-v3.1-parity`, and the archive has to be applied to the separate source archive before it becomes a buildable project.

## Branch history / integration findings

GitHub compare results:
- `main...inspect-original-apks`: diverged; analysis branch is 472 commits ahead and 21 behind main (GitHub compare reports 472 commits in the ahead direction).
- `main...ui-tree-parity-2026-12-10`: diverged; UI branch is 8 commits ahead and 21 behind main.
- `main...rebuild-v3.1-parity`: GitHub reports no common ancestor.
- `rebuild-v3.1-parity...ui-tree-parity-2026-12-10`: GitHub reports no common ancestor.

The independent history of `rebuild-v3.1-parity` is a significant integration hazard: do not assume a normal merge/rebase against `main` or the UI overlay branch will be straightforward. Treat it as a separate project lineage until a deliberate import/cherry-pick or source-level reconciliation is planned.

No merge or branch mutation was performed during this audit.

## Recommended project map

- **Reverse engineering / source of truth for current 1.72 behaviour:** `inspect-original-apks`.
- **Existing native app implementation and unfinished feature backlog:** `rebuild-v3.1-parity`.
- **UI hierarchy and visual overlay reference:** `ui-tree-parity-2026-12-10`.
- **Published snapshot / default branch:** `main`.

Do not duplicate the work already captured in `docs/PARITY_TODO.md` or the analysis reports. The next meaningful integration task is to map the 1.72 evidence contracts onto the existing Kotlin implementation and identify where the rebuild diverges, starting with recording persistence and capture, then filters/Sensor Zoo, network/Bluetooth and exports. Keep runtime/device fixtures as separate validation gates.

## Verification limits

- All four branch refs and recursive trees were retrieved from GitHub during this audit.
- Branch-specific documents and representative implementation files were read; not every file in the 122-file Android source tree or every archived binary was individually inspected.
- CI status was checked for the latest rebuild branch head and relevant analysis workflow runs. No recent workflow runs were returned for `main` or the UI overlay branch.
- No code was changed on the implementation or UI branches. No build was run locally and no physical Android device was tested during this audit.
