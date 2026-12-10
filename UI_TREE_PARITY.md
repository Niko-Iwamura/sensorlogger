# Sensor Logger 1.71 — UI tree parity work

Reference target: Sensor Logger 1.71 (`com.kelvin.sensorapp`), using the
captured hierarchy in [UI_tree.txt](UI_tree.txt) and
[UI_LAYOUT_original.md](UI_LAYOUT_original.md).

## Rebuild differences confirmed from the archived Kotlin/XML project

- Logger had only three sections (Sensors / Log Additional Data / Root
  Interface), rather than Inertial, Non-inertial, Vision, Watch, Other,
  Device Properties and Bluetooth Beacons.
- Logger rows had no separate warning affordance or eye/preview action.
- Sampling chips and the circular record button were inside the scrollable
  logger content; the original keeps gear and record controls pinned at the
  bottom.
- View Sensor was numeric-only, with no sample-history chart, Description,
  Important Notes or Setting Shortcuts hierarchy.
- The About screen was being used as a settings destination. The original
  has a distinct About information tree and a separate Settings screen.
- Stories used a template/upload gallery instead of the Stories / Recordings
  toggle and empty-state view.
- Recordings lacked the original Select / Cloud / WiFi / Sort toolbar model.
  The source also declared a footer view but did not initialise it before
  using it from `reload()`.

## Proposed parity implementation map

| Screen | Target UI hierarchy |
|---|---|
| Logger | Seven original sensor groups, icon/name/subtitle/warning/switch/eye rows, bottom-pinned gear and Start/End Recording |
| View Sensor | Live X/Y/Z chart, expand action, warning, Description, Important Notes, Setting Shortcuts, Units and reference |
| Recordings | Select, Cloud, WiFi and Sort toolbar actions; timestamp/folder rows; count footer; details stack |
| Stories | Stories / Recordings switch, empty-state content and Create action |
| About | App/version/quote header; Customise, Upgrades, Resources, References, Support and Info |
| Settings | Separate child screen with Recording Workflow, Rule Engine, Data Streaming, Sensor Configuration, Standardisation, Sensor Zoo, Sampling Frequencies, Timestamps, Sensor Sections, Annotations, Device Settings, Language and Export/Share/Restore |

## Important scope note

The original's cloud, paid, WearOS, camera, microphone, activity and Bluetooth
beacon features are not implemented by the archived rebuild. They should be
shown as disabled or explanatory placeholders; visual parity must not be
presented as functional parity.
