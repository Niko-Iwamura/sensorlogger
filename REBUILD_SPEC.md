# Rebuild spec

Stack: our native Kotlin app (not React Native). Behaviour follows the original
Sensor Logger 1.71; design stack follows CardNest 1.5.0-alpha9.

## Design stack (from CardNest)
- Kotlin, Android Views, XML layouts, RecyclerView. No Compose.
- Theme.MaterialComponents.DayNight.NoActionBar (rebuild may need migration from its current theme).
- Named color tokens. CardNest light values: primary #135a7a, primary_dark #0c4058,
  surface #fafbfc, card #ffffff, ink #17202a, muted #63717a, outline #ccd5db,
  secondary #e8f3f7, danger #b3261e.
- System sans font, light/dark via DayNight.

## Same as the original
- Sensors: groups and rows as in UI_tree.txt; unavailable hardware handled visibly.
  Accelerometer falls back to total acceleration when linear is missing.
- UI: five tabs, switch + eye per row, pinned gear + Start Recording, View Sensor chart,
  settings rows with icon, description, arrow.
- Filtering: recordings sort/filter/select; location precision; Bluetooth RSSI filter;
  calibrated/uncalibrated choice; standardisation and Sensor Zoo filters.
- Sampling: per sensor, including custom rate.
- Export: formats and options of the original (see ORIGINAL_APK_FINDINGS.md); verify against real exports.

## Status (2026-12-11)
- Done: Recording Workflow (confirm before ending, keep awake).
- In progress, uncommitted: per-sensor sampling presets.
- Everything else above: verify or implement.
