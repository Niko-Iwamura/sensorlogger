# Filename preset and export-path audit — Sensor Logger 1.71

**Status:** static HBC path construction, all 18 preset sequences and UTC-formatted token provenance recovered; runtime output fixtures remain open.  
**Branch:** `inspect-original-apks`  
**Reference:** Sensor Logger Android 1.71  
**Evidence:** reconstructed Hermes HBC99 pseudo-source in `analysis/CONTINUED_CATALOGUE_NETWORK_TRACE.md`. This is decompiler output, not original JavaScript. Source line numbers below refer to that reconstructed pseudo-source.

## 1. What this closes

The previous catalogue/naming report listed 18 presets but left their complete sequence audit and date-token byte format as follow-up work. This pass re-read the HBC windows for:

- `makePath`: 1059249–1059407;
- `getFileName`: 569238–569255;
- `getFormatOptions` and the 18 preset records: 1065603–1065723;
- `prepareExport` date-token selection and device-ID retrieval: 1059725–1059743;
- export-row interaction and subscription/incompatibility branches: 1372139–1372303 (see existing trace anchors).

The exact 18 IDs and their actual `sequence` arrays are now inventoried below. The third preset is a real ID/sequence mismatch, not a reconstruction guess.

## 2. All 18 preset records

The left column is the preset's `id` (used for display/selection identity); the right column is the actual token sequence consumed by `makePath`.

| # | Preset ID | Actual sequence |
|---:|---|---|
| 1 | `RECORDING_NAME-DATETIME_LOCAL_FORMATTED` | `RECORDING_NAME → DATETIME_LOCAL_FORMATTED` |
| 2 | `RECORDING_NAME-DATETIME_UTC_FORMATTED` | `RECORDING_NAME → DATETIME_UTC_FORMATTED` |
| 3 | `RECORDING_NAME-DATETIME_UTC_FORMATTED-DEVICE_ID-PLATFORM` | `RECORDING_NAME → DATETIME_UTC_FORMATTED → DEVICE_ID` |
| 4 | `RECORDING_NAME-DATETIME_UTC_FORMATTED-PLATFORM` | `RECORDING_NAME → DATETIME_UTC_FORMATTED → PLATFORM` |
| 5 | `RECORDING_NAME-DATETIME_UTC_EPOCH` | `RECORDING_NAME → DATETIME_UTC_EPOCH` |
| 6 | `DATETIME_LOCAL_FORMATTED-RECORDING_NAME` | `DATETIME_LOCAL_FORMATTED → RECORDING_NAME` |
| 7 | `DATETIME_UTC_FORMATTED-RECORDING_NAME` | `DATETIME_UTC_FORMATTED → RECORDING_NAME` |
| 8 | `DATETIME_UTC_FORMATTED-RECORDING_NAME-DEVICE_ID` | `DATETIME_UTC_FORMATTED → RECORDING_NAME → DEVICE_ID` |
| 9 | `DATETIME_UTC_FORMATTED-RECORDING_NAME-PLATFORM` | `DATETIME_UTC_FORMATTED → RECORDING_NAME → PLATFORM` |
| 10 | `DATETIME_UTC_EPOCH-RECORDING_NAME` | `DATETIME_UTC_EPOCH → RECORDING_NAME` |
| 11 | `RECORDING_NAME` | `RECORDING_NAME` |
| 12 | `RECORDING_NAME-DEVICE_ID` | `RECORDING_NAME → DEVICE_ID` |
| 13 | `DEVICE_ID-RECORDING_NAME` | `DEVICE_ID → RECORDING_NAME` |
| 14 | `DATETIME_LOCAL_FORMATTED` | `DATETIME_LOCAL_FORMATTED` |
| 15 | `DATETIME_UTC_FORMATTED` | `DATETIME_UTC_FORMATTED` |
| 16 | `DATETIME_UTC_EPOCH` | `DATETIME_UTC_EPOCH` |
| 17 | `DATETIME_UTC_FORMATTED-AGGREGATION_OPTION` | `DATETIME_UTC_FORMATTED → AGGREGATION_OPTION` |
| 18 | `RECORDING_NAME-AGGREGATION_OPTION` | `RECORDING_NAME → AGGREGATION_OPTION` |

**Confirmed defect:** preset 3's ID advertises both `DEVICE_ID` and `PLATFORM`, but its actual sequence contains only `DEVICE_ID`. The resulting filename omits the platform token. Preserve this distinction in compatibility tests; do not silently “correct” the original sequence without recording the intentional deviation.

Source: HBC 1065651–1065723.

## 3. Token transformation contract

### `RECORDING_NAME`

- If the supplied recording name is falsy, the token resolves to `undefined`.
- Otherwise, replace each run of characters outside ASCII letters, digits and hyphen with one underscore: `/[^a-zA-Z0-9\-]+/g → "_"`.
- This is not a Unicode-preserving sanitizer. Non-ASCII letters are replaced.
- It does not explicitly trim leading/trailing underscores or hyphens.

Source: HBC 1059360–1059369.

### `DATETIME_LOCAL_FORMATTED`

The token is built from `new Date(timestamp)` using the device's default locale/time zone:

1. Call `toLocaleDateString()`.
2. Split the returned string on `/`.
3. Reassemble as component 3, component 2, component 1, separated by hyphens.
4. Call `toLocaleTimeString()`.
5. Join date and time with an underscore.
6. Replace remaining `/` and `:` characters with hyphens.

Source: HBC 1059335–1059358.

**Important compatibility consequence:** this is not a locale-independent ISO formatter. The code assumes a three-component slash-separated date and reverses/reorders those components. For example, an `MM/DD/YYYY` locale yields `YYYY-DD-MM`, whereas a `DD/MM/YYYY` locale yields `YYYY-MM-DD`. The time portion is whatever the default `toLocaleTimeString()` returns after slash/colon replacement; the code does not force 24-hour time, remove AM/PM, normalize whitespace, or zero-pad components itself. Locale and time-zone changes can therefore change the generated path.

### `DATETIME_UTC_FORMATTED`

Inside `makePath`, this token is returned directly from the first supplied argument. No UTC formatting, timezone conversion, punctuation replacement or validation is performed in this token branch.

Source: HBC 1059270–1059289.

**Producer resolved:** the per-recording worker passes `record.path` as argument 0. The recording writer defines `record.path = curFileDir`, a UTC directory component formatted `YYYY-MM-DD_HH-MM-SS`. This is not `record.date` (`start.toISOString()`). See [EXPORT_UTC_TOKEN_PRODUCER_AND_WORKER_TRACE_1.71.md](EXPORT_UTC_TOKEN_PRODUCER_AND_WORKER_TRACE_1.71.md).

### `DATETIME_UTC_EPOCH`

Construct a JavaScript `Date` from the supplied timestamp and return `Date.getTime()`, i.e. epoch milliseconds, not seconds.

Source: HBC 1059270–1059277 and 1059330–1059333.

### `DEVICE_ID` and `PLATFORM`

- `DEVICE_ID`: use the supplied device identifier after removing hyphens only (`/-/g → ""`). No other sanitization is visible in this token branch.
- `PLATFORM`: hard-coded literal `android`.

Source: HBC 1059293–1059299 and 1059324–1059329.

### `AGGREGATION_OPTION`

Build the token in this exact order:

`resamplingInterval-numericalGrouping-categoricalGrouping-upsampling`

Append `-abs` only when `groupingAbsolute` is truthy.

Source: HBC 1059302–1059323.

## 4. Sequence assembly and path behavior

For each token in the selected sequence, `makePath` maps it to a value, then removes entries whose value is exactly `undefined`.

- Zero remaining values: use the localized `detailsScreen.untitled` fallback.
- One remaining value: use it unchanged.
- Multiple remaining values: join them with a literal hyphen.
- Prefix the result with the configured `DocumentDir` and a slash.

Source: HBC 1059252–1059266 and 1059370–1059407.

This means an unavailable token is omitted rather than represented by the string `undefined`. The code filters `undefined` specifically; it does not explicitly filter `null`. JavaScript `Array.join("-")` turns nullish array members into empty fields, so do not generalize this to “all empty values are removed.”

The default selected pattern is `RECORDING_NAME-DATETIME_UTC_FORMATTED`; null/missing `fileName` falls back to that value (HBC 569238–569255).

## 5. UI and format gating

- The format list is ZIP, JSON, Combined CSV, Excel Sheets, KML and SQLite. ZIP and JSON have `proOnly=false`; the other four have `proOnly=true` (HBC 1065603–1065648).
- The Export UI exposes the 18 records as preset rows. The traced path is preset selection, not evidence of a free-form token composer.
- A preset whose ID contains `AGGREGATION_OPTION` is rejected with the incompatible-naming-pattern alert unless the selected format is `.csv` (HBC around 1372232–1372303; see generated trace anchors).
- The shared `isPaidSubscriber` helper returns true only for a non-null subscription that is not literal `"free"`; the preset-row callback's immediate gate checks only for a non-null subscription. Those are different predicates. The precise store normalization of the free-tier subscription remains unresolved; do not infer that the UI callback itself is a complete entitlement check from the helper's name.

The local rebuild excludes cloud/publishing features; these findings concern local export filename selection only.

## 6. Implementation and validation implications

### Compatibility contract to implement

- Store preset ID and token sequence separately; never reconstruct the sequence by splitting the ID.
- Preserve the preset-3 mismatch as a documented original defect if strict output compatibility is required.
- Preserve the UTC folder component as a distinct producer-owned value; do not regenerate it from `record.date`.
- Keep epoch units in milliseconds.
- Make the local token's locale/time-zone dependence explicit in tests.

### Recommended native rebuild policy

For a deterministic native filename format, use a fixed locale and explicit time zone/formatter rather than the device-default `toLocaleDateString()` / `toLocaleTimeString()` behavior. This is a deliberate compatibility correction, not a claim about what the original does. If exact legacy output is required, provide a compatibility mode that reproduces the observed locale-dependent ordering and time-string behavior.

### Remaining fixtures / source work

- [x] Trace the producer of `DATETIME_UTC_FORMATTED`: `record.path` / `curFileDir` / UTC `YYYY-MM-DD_HH-MM-SS`. Runtime output fixtures remain open.
- [ ] Resolve how the app store normalizes a free-tier subscription before the preset-row callback checks non-null.
- [ ] Run all 18 presets against a fixed recording title, timestamp, device ID and aggregation configuration; capture actual output paths.
- [ ] Repeat local-date tests under at least one `MM/DD/YYYY` and one `DD/MM/YYYY` locale, 12-hour and 24-hour clocks, and time-zone/DST transitions.
- [ ] Verify missing/falsy recording name, missing device ID, and unknown token behavior.
- [ ] Compare the original and native rebuild output paths byte-for-byte; keep static expectations separate from runtime observations.

## 7. Pseudocode contract

```text
makePath(utcFormatted, recordingName, timestamp, sequence, deviceId, aggregation):
    values = sequence.map(token =>
        switch token:
            RECORDING_NAME:
                if recordingName is falsy: undefined
                else replace runs of [^A-Za-z0-9-] with "_"
            DATETIME_LOCAL_FORMATTED:
                date = Date(timestamp)
                parts = date.toLocaleDateString().split("/")
                datePart = parts[2] + "-" + parts[1] + "-" + parts[0]
                timePart = date.toLocaleTimeString()
                replace "/" and ":" in datePart + "_" + timePart with "-"
            DATETIME_UTC_FORMATTED:
                record.path                  // curFileDir: UTC YYYY-MM-DD_HH-MM-SS
            DATETIME_UTC_EPOCH:
                Date(timestamp).getTime()    // milliseconds
            DEVICE_ID:
                deviceId.replace(/-/g, "")
            PLATFORM:
                "android"
            AGGREGATION_OPTION:
                interval + "-" + numerical + "-" + categorical + "-" + upsampling
                + (groupingAbsolute ? "-abs" : "")
            otherwise:
                undefined
    )
    values = values.filter(value !== undefined)
    filename =
        values.length == 0 ? localizedUntitled :
        values.length == 1 ? values[0] :
        values.join("-")
    return DocumentDir + "/" + filename
```

This pseudocode is a behavioural reconstruction of the traced HBC path, not original source code.
