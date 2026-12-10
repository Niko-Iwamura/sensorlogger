# Sensor Logger 1.71 — UI tree parity work

Reference target: Sensor Logger 1.71 (`com.kelvin.sensorapp`), using the captured hierarchy in [UI_tree.txt](UI_tree.txt) and [UI_LAYOUT_original.md](UI_LAYOUT_original.md).

## Implementation added

The branch now contains `ui-tree-parity-overlay.zip`, a source overlay for the Android project archived in this repository. It includes Kotlin replacements and Android layouts/resources for:

- **Logger:** seven reference groups (Inertial, Non-inertial, Vision, Watch, Other, Device Properties and Bluetooth Beacons), separate warning/switch/eye row controls, a pinned settings/recording bar, and a configuration warning.
- **View Sensor:** live sample-history chart, expand action, warning, Description, Important Notes, Setting Shortcuts, Units and reference placeholder.
- **Settings:** a distinct gear destination with the full top-level settings tree, instead of reusing About.
- **Recordings:** Select, Cloud, WiFi and Sort toolbar actions, timestamp/folder rows, multi-select controls, footer and export-cache action. The prior footer initialization issue is fixed.
- **Studies and Stories:** participant/investigator and stories/recordings toggles with empty-state layouts.
- **About:** app/version/quote header and the Customise, Upgrades, Resources, References, Support and Info sections.

The overlay is applied by extracting the archived Android project, then copying the overlay's `app/src/main/` directory over the extracted project's matching directory. See the overlay README.

## Compatibility patch

After applying the ZIP, apply [ui-tree-parity-compat.patch](ui-tree-parity-compat.patch) from the repository root to retain the legacy `SensorCatalog.GROUP_ROOT`, `GROUP_SENSORS` and `GROUP_ADDITIONAL` names referenced by other Kotlin source files.

## Deliberate scope limits

Cloud, WearOS, camera, microphone, activity and Bluetooth beacon functionality is not implemented by the archived rebuild. Those rows are visible for hierarchy parity but disabled as recording sources; related actions explain that the backend is absent. This is UI-tree parity, not full backend parity.

## Verification

The source overlay and its file tree are committed. A Gradle/Android build has **not** been run in this environment, so this PR remains a draft pending an Android Studio build and device-side visual comparison.
