# Export naming entitlement and preparation audit — Sensor Logger 1.71

**Status:** static state-helper, preparation path and UTC token producer documented; runtime entitlement and filename fixtures remain open.  
**Branch:** `inspect-original-apks`  
**Evidence:** reconstructed Hermes HBC99 pseudo-source in `analysis/CONTINUED_CATALOGUE_NETWORK_TRACE.md` and `analysis/CONTINUED_EXPORT_TRACE.md`. These are decompiler reconstructions, not original JavaScript. HBC line numbers below refer to the reconstructed source.

## 1. Findings

This pass follows up the open items in `FILENAME_PRESET_AND_EXPORT_PATH_AUDIT_1.71.md`. It establishes the exact subscription helper semantics and the export preparation work that occurs after the selected filename preset is resolved.

### 1.1 Subscription helper contract

The app-state helper `getSubscription(state)` returns:

- `undefined` when the state argument is nullish;
- otherwise `state.subscription` as-is.

The helper `isPaidSubscriber(state)` is exactly equivalent to:

```javascript
function isPaidSubscriber(state) {
  const subscription = state == null ? undefined : state.subscription;
  return subscription != null && subscription !== "free";
}
```

This is a nullish check followed by a literal string comparison. It does **not** validate a product identifier, expiration, entitlement list, billing status, or a particular paid SKU. Any non-null value other than the exact string `"free"` returns true.

Evidence: HBC 573178–573213.

### 1.2 Subscription setter side effect

`setSubscription(state, nextSubscription)` has a feedback prompt branch when the current subscription is non-null and the next value is nullish. It then returns a shallow copy of the state with `subscription` replaced by the supplied value.

Behavioural pseudocode:

```javascript
function setSubscription(state, nextSubscription) {
  if (state.subscription != null && nextSubscription == null) {
    showUnsubscribeFeedbackAlert();
  }
  return { ...state, subscription: nextSubscription };
}
```

The prompt is a side effect; it is not evidence that the state transition is blocked. The setter does not normalize `undefined` to `"free"`, and does not normalize arbitrary subscription objects/strings.

Evidence: HBC 573214–573271.

### 1.3 Export format availability metadata

The 1.71 format list declares:

| Format | Extension | `proOnly` |
|---|---|---:|
| CSV in ZIP | `.zip` | false |
| JSON | `.json` | false |
| Combined CSV | `.csv` | true |
| Excel Sheets | `.xlsx` | true |
| KML | `.kml` | true |
| SQLite | `.sqlite` | true |

This is UI metadata. It must not be conflated with the independent subscription helper or with proof of server-side entitlement enforcement.

Evidence: HBC 1065603–1065648.

### 1.4 Export preparation after preset selection

The traced `prepareExport` path:

1. Finds the selected naming-preset object by matching its `id`.
2. Reads the object's actual `sequence` array; it does not reconstruct the sequence from the ID string.
3. Computes whether every token is outside the three date-token names: `DATETIME_LOCAL_FORMATTED`, `DATETIME_UTC_FORMATTED`, and `DATETIME_UTC_EPOCH`.
4. Calls the device-ID provider's `getUniqueDeviceId`.
5. Activates the keep-awake facility for the `export` activity.
6. Maps the selected recordings into export jobs. The shared queue helper serializes actual work even though the caller can aggregate job promises.

Evidence: HBC 1059597 onward; the preset lookup/sequence/date-token test/device-ID call are at 1059716–1059744. Keep-awake activation is at 1059745–1059750. Queue semantics are documented in `CONTINUED_EXPORT_IMPLEMENTATION_ANALYSIS.md` (queueExportTask 684411–684438; processQueue 681307–681487).

**Follow-up resolution:** the per-recording worker passes `record.path` as `makePath` argument 0. The recording writer defines `record.path = curFileDir`, and `makeCurFileDir` produces the UTC folder component `YYYY-MM-DD_HH-MM-SS`. The UTC token is therefore a stored recording-directory component, not a call-time `toISOString()` result. Full chain: [EXPORT_UTC_TOKEN_PRODUCER_AND_WORKER_TRACE_1.71.md](EXPORT_UTC_TOKEN_PRODUCER_AND_WORKER_TRACE_1.71.md).

### 1.5 Storage preflight and ZIP branch

The traced export worker obtains `Paths.availableDiskSpace`, compares it with the estimated output size multiplied by `1.5`, and follows the insufficient-space alert branch when the available amount is lower. The check is only a preflight heuristic; it does not reserve storage.

The ZIP branch calls the ZIP wrapper with the selected source and output arguments. The wrapper's internal archive-entry ordering, hidden-file policy and compression configuration are not established by this call site.

Evidence: HBC 1060117–1060128 (space check) and 1060132–1060136 (ZIP wrapper invocation).

## 2. Important distinction: UI metadata versus entitlement

Do not implement the following as if they were one unified rule:

- `proOnly` is a boolean attached to each export-format row.
- `isPaidSubscriber` is a state helper that considers any non-null subscription other than literal `"free"` paid.
- `setSubscription` stores the supplied value as-is, with an unsubscribe-feedback prompt on a non-null → nullish transition.
- The export naming-preset row also has its own interaction callback and subscription-nag branch. The current trace excerpts do not establish the entire normalized subscription lifecycle feeding that callback.

A rebuild should model entitlement as a typed, explicit domain state rather than copying the original's permissive truth test. For strict compatibility tests, however, preserve the original helper's truth table separately.

## 3. Compatibility truth table

| `state` | `state.subscription` | `isPaidSubscriber` |
|---|---|---:|
| null | — | false |
| object | null | false |
| object | undefined | false |
| object | `"free"` | false |
| object | `"pro"` | true |
| object | `"lifetime"` | true |
| object | `{}` | true |
| object | `false` | true |
| object | `0` | true |

The final three rows are deliberate consequences of the observed implementation, not recommendations for the native app's entitlement design.

## 4. Native implementation guidance

For the local-only rebuild:

- Keep format capability/availability metadata separate from subscription or purchase state.
- Represent entitlement with an explicit sealed/domain type (for example `Free`, `Paid(activeProduct, expiry)`, `Unknown`) and define the local feature policy independently.
- Keep the original `isPaidSubscriber` truth table in a compatibility test helper if reproducing original UI behavior matters.
- Do not silently treat an arbitrary non-null value as proof of purchase.
- Preserve the exact filename preset `id` and `sequence` as separate fields.
- Make the export queue single-worker/serial; do not infer concurrency from an outer `Promise.all`.
- Treat the 1.5× free-space check as a warning/preflight, not a reservation or guarantee.
- Do not claim ZIP byte parity until entry layout, ordering, timestamps, compression and path normalization are fixture-tested.

## 5. Pseudocode: preparation contract

This is a behavioural summary of the observed path, not original source code. The exact data arguments passed into every downstream worker are not reconstructed here.

```text
prepareExport(selectedPresetId, selectedRecordings, format, aggregation):
    preset = namingPresets.find(item => item.id == selectedPresetId)
    sequence = preset.sequence

    dateTokens = {
        DATETIME_LOCAL_FORMATTED,
        DATETIME_UTC_FORMATTED,
        DATETIME_UTC_EPOCH
    }
    sequenceHasNoDateTokens = sequence.every(token => token not in dateTokens)

    deviceId = getUniqueDeviceId(...)
    activateKeepAwake("export")

    jobs = selectedRecordings.map(recording =>
        enqueueExportTask(() =>
            prepareAndRunOneExport(recording, format, sequence, deviceId, aggregation)
        )
    )
    await Promise.all(jobs)
    deactivateKeepAwake("export")
```

The `finally`/failure behaviour must be taken from the full worker path before implementation; this pseudocode intentionally does not invent cleanup guarantees.

## 6. Remaining work — ordered

### P0 — finish filename producer and entitlement call path

- [x] Recover the `prepareExport` argument/data flow and producer of `DATETIME_UTC_FORMATTED`: `record.path` → `curFileDir` → UTC `YYYY-MM-DD_HH-MM-SS`. [Runtime filename/output fixtures](EXPORT_UTC_TOKEN_PRODUCER_AND_WORKER_TRACE_1.71.md) remain open.
- [ ] Trace the subscription source/store initialization and every write path; establish whether the normal free-tier state is `"free"`, nullish, or another representation.
- [ ] Recover the complete export preset-row callback around HBC 1372232, including the exact subscription-nag predicate and the `AGGREGATION_OPTION`/format compatibility condition.
- [ ] Add truth-table tests for `isPaidSubscriber` and transition tests for `setSubscription`.

### P1 — ZIP structure and output fixtures

- [ ] Trace the RNZipArchive wrapper and Android ZIP implementation/configuration.
- [ ] Capture archive entry names, ordering, timestamps, compression method/level, directory entries, hidden files and symlink behaviour on a controlled recording.
- [ ] Test folder-source versus file-list-source ZIP paths.
- [ ] Test first export versus repeated export after `Tags.csv` is created.
- [ ] Compare ZIP contents structurally first, then compare bytes only if timestamps/metadata are deterministic.

### P1 — general export fixture suite

- [ ] Run each format against the same controlled recording with empty, ordinary, quoted-comma, Unicode, malformed and >10,000-row inputs.
- [ ] Record exact source file selection, generated output path, sidecars and failure cleanup.
- [ ] Validate the 1.5× storage preflight boundary and insufficient-space UI on-device.
- [ ] Keep static expectations, original runtime observations and intentional native rebuild corrections in separate columns.

## 7. Source navigation

- Subscription state helpers: `CONTINUED_CATALOGUE_NETWORK_TRACE.md`, HBC 573178–573271.
- Format metadata: same trace, HBC 1065603–1065648.
- Naming preset resolution/date-token classification/device ID: `CONTINUED_EXPORT_TRACE.md`, HBC 1059716–1059750.
- Disk-space preflight and ZIP dispatch: same trace, HBC 1060117–1060136.
- Filename token consumer: `CONTINUED_CATALOGUE_NETWORK_TRACE.md`, HBC 1059249–1059407.
- Export queue and format-specific implementations: `CONTINUED_EXPORT_IMPLEMENTATION_ANALYSIS.md` and `EXPORT_FORMAT_MATRIX_1.71_1.72.md`.
