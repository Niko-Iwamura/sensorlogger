# Export UTC token producer and worker trace — Sensor Logger 1.71

**Status:** producer-side data flow recovered statically for the traced LoggerScreen ZIP route. Runtime filename fixtures and relative temporary-path resolution remain open; native archive internals are documented in the linked ZIP report.  
**Evidence:** reconstructed Hermes pseudo-source in `analysis/CONTINUED_CATALOGUE_NETWORK_TRACE.md`, the HBC function table in `analysis/original-apk-1.71/hbc-file-parser.txt`, and the recording writer trace in `analysis/RECORDING_FILE_WRITER_PERSISTENCE_1.71_1.72.md`.

> **Line-number convention:** numbers such as 1059411 and 1448443 below are line labels in the reconstructed pseudo-source extraction, not raw HBC bytecode offsets. Where actual bytecode metadata is relevant, the HBC function ID and byte offset are stated separately.

## 1. Result: what DATETIME_UTC_FORMATTED actually receives

For the traced LoggerScreen ZIP route, `makePath` argument 0 is the selected recording object's `path` field. The recording writer defines that field as `curFileDir`, the UTC recording-directory component formatted as:

```text
YYYY-MM-DD_HH-MM-SS
```

Therefore, for this route, `DATETIME_UTC_FORMATTED` is **the recording's UTC folder-name component**, reused unchanged. It is not formatted inside `makePath`, and the caller does not pass the full `Date.toISOString()` value as this token.

Consequences:
- second precision only; milliseconds are absent;
- no trailing `Z`, timezone offset, or ISO `T` separator;
- the value is generated from UTC calendar/time fields when the recording directory is created;
- the separate `recording.date` value is the ISO timestamp and is used by the local-date and epoch tokens.

## 2. UI source object and callback role

The submit handler is nested in `LoggerScreen` (nearest enclosing component marker at reconstructed pseudo-source line 1444460; submit handler at 1448316).

The handler:
1. normalizes an empty submitted title to `undefined` (1448369–1448377);
2. creates a one-element array containing an object with `title` set to the submitted title and `path` set from the current recording object's `path` field (1448425–1448431);
3. obtains aggregation from the current state (1448432–1448435);
4. selects the naming preset ID `RECORDING_NAME-DATETIME_UTC_FORMATTED` and extension `.zip` (1448437–1448438);
5. invokes `sharePaths` (1448423–1448443).

The final callback supplied to `sharePaths` is **not** the filename builder. Its body compares the submitted title with the current recording title, optionally calls `addCachedNamesValue` with the title and location coordinates, and calls `updateRecordingName` for the recording path (1448380–1448416). It is a post-share recording-name/cache callback.

### Call-arity clarification

The call expression at 1448443 has eight call operands because the first is the JavaScript `this` value (`undefined`). The remaining seven are the seven formal arguments of `sharePaths`. The HBC function table reports:
- Function #18346 `sharePaths`: 8 parameters including `this`;
- Function #18347 `prepareExport`: 7 parameters including `this`;
- Function #18345 `makePath`: 7 parameters including `this`.

This resolves the apparent extra-argument mismatch in the pseudo-source call expressions. The first call operand is the receiver/`this` value, not a formal `a0`.

## 3. sharePaths → prepareExport → makePath

### sharePaths

The function is declared at pseudo-source line 1059411. Its seven formal arguments are:
1. selected path objects;
2. extension;
3. naming preset ID;
4. aggregation configuration;
5. device-ID provider;
6. state;
7. completion callback.

At 1059544 it invokes `prepareExport` with the first six arguments (and an explicit undefined `this`). The completion callback is retained separately and invoked after the export path completes at 1059495–1059500.

### prepareExport

The function starts at pseudo-source line 1059597. It:
- resolves the naming preset by comparing the supplied ID with preset `id` (1059716–1059726);
- takes the actual preset `sequence` array (1059726–1059727);
- obtains the unique device ID through the supplied provider (1059741–1059744);
- activates keep-awake for `export` (1059745–1059750);
- maps selected recording objects into export jobs and queues them through `queueExportTask` (1059757 onward; queue call at 1059919–1059921).

### makePath call site

Inside the per-recording worker, the captured helper at closure slot 35 is invoked at pseudo-source line 1060465. The enclosing scope assigned `makePath` to closure slot 35 at line 1059410; the function table identifies Function #18345 as `makePath` at byte offset `0x0063720e`.

The call operands are:
- `this`: `0`;
- formal `a0`: `record.path` (register r34);
- formal `a1`: `record.title` (r33);
- formal `a2`: `record.date` (r32);
- formal `a3`: selected preset sequence (r31);
- formal `a4`: unique device ID (r30);
- formal `a5`: aggregation configuration (r29).

The output of `makePath` is then extended with the selected extension at 1060466 and checked with `fs.exists` at 1060472–1060473.

## 4. Recording writer proves the meaning of record.path

The recording writer report traces `makeCurFileDir(date)` and `getRecordingMeta`:
- `makeCurFileDir` constructs the directory component from `getUTCFullYear()`, `getUTCMonth()+1`, `getUTCDate()`, `getUTCHours()`, `getUTCMinutes()`, and `getUTCSeconds()`, with zero-padding, producing `YYYY-MM-DD_HH-MM-SS`;
- `getRecordingMeta` returns `path = curFileDir`;
- the same metadata object returns `date = start.toISOString()`.

See [RECORDING_FILE_WRITER_PERSISTENCE_1.71_1.72.md](RECORDING_FILE_WRITER_PERSISTENCE_1.71_1.72.md), especially the “Recording directory name” section and the `getRecordingMeta` / `makeCurFileDir` source windows (1.71 pseudo-source around 930434 onward and 930724 onward).

The UI passes the current recording object's `path` into the one-item object; `sharePaths` forwards that object to `prepareExport`; the worker forwards `record.path` as `makePath` argument 0. This closes the producer chain.

## 5. Reconstructed filename for this route

The selected preset ID `RECORDING_NAME-DATETIME_UTC_FORMATTED` resolves to the sequence:

```javascript
["RECORDING_NAME", "DATETIME_UTC_FORMATTED"]
```

The resulting path is therefore equivalent to:

```text
<DocumentDir>/<sanitized submitted title>-<recording UTC directory component>.zip
```

For example, if the submitted title is `Walking Test` and the recording directory component is `2026-12-20_10-15-30`, the static reconstruction predicts:

```text
<DocumentDir>/Walking_Test-2026-12-20_10-15-30.zip
```

If the title is empty, the handler passes `undefined`; `makePath` filters undefined token values, so the timestamp component remains without a leading separator. The example is a deterministic illustration of the recovered transformations, not an observed runtime fixture.

The `RECORDING_NAME` sanitizer replaces every run of characters outside `[a-zA-Z0-9-]` with `_`. The UTC folder component already contains only digits, hyphens and underscores.

## 6. Important distinction between three time tokens

| Token | Source | Result |
|---|---|---|
| `DATETIME_UTC_FORMATTED` | `record.path` → `curFileDir` | UTC folder component `YYYY-MM-DD_HH-MM-SS`; pass-through |
| `DATETIME_LOCAL_FORMATTED` | `new Date(record.date)` | Locale-dependent date/time string with slash/colon replacements |
| `DATETIME_UTC_EPOCH` | `new Date(record.date).getTime()` | Unix epoch milliseconds |

This means the UTC-formatted token is intentionally tied to the recording's directory identity and second-level creation time, while the epoch token preserves millisecond precision.

## 7. Pseudocode reconstruction

```javascript
async function submitRecordingName(submittedTitle, recording, state) {
  const title = submittedTitle === "" ? undefined : submittedTitle;

  const afterShare = async (result, ...rest) => {
    // The traced callback updates cached naming data and the recording title.
    // It is not responsible for constructing the export filename.
    await updateRecordingName(/* traced recording/name arguments */);
  };

  await sharePaths(
    [{ title, path: recording.path }],
    ".zip",
    "RECORDING_NAME-DATETIME_UTC_FORMATTED",
    getAggregationFromState(state),
    getUniqueDeviceId,
    state,
    afterShare
  );
}

async function prepareExport(paths, extension, presetId, aggregation, getDeviceId, state) {
  const preset = filenamePresets.find(item => item.id === presetId);
  const sequence = preset.sequence;
  const deviceId = await getDeviceId(state);

  for (const recording of paths) {
    const baseName = makePath(
      recording.path,       // UTC token input
      recording.title,      // RECORDING_NAME input
      recording.date,       // Date input for local/epoch tokens
      sequence,
      deviceId,
      aggregation
    );
    const outputPath = baseName + extension;
    // Continue through the queued format-specific export worker.
  }
}
```

This is behavioural pseudocode, not original source code. The exact callback parameter names and native ZIP archive-entry implementation are not inferred here.

## 8. Remaining validation / boundaries

**Static producer chain recovered.** The previous open question “what supplies makePath argument 0?” is closed for this route.

Still open:
- run an original-app fixture to compare the exact output filename byte-for-byte;
- validate the empty-title path and non-ASCII/punctuation sanitization on-device;
- runtime-resolve the relative `.zip.tmp` base directory and confirm the temp-to-final move and collision/cleanup behaviour; see [EXPORT_TEMP_PATH_AND_FINAL_MOVE_TRACE_1.71.md](EXPORT_TEMP_PATH_AND_FINAL_MOVE_TRACE_1.71.md) and [ZIP_WRAPPER_AND_EXPORT_HANDOFF_1.71.md](ZIP_WRAPPER_AND_EXPORT_HANDOFF_1.71.md);
- verify collision handling when the output file already exists;
- test multiple selected recordings and aggregation configurations;
- compare 1.72 runtime output, although the writer report and makePath report show the relevant static logic is unchanged.

Use [ZIP_WRAPPER_AND_EXPORT_HANDOFF_1.71.md](ZIP_WRAPPER_AND_EXPORT_HANDOFF_1.71.md) for the statically traced archive contract and [EXPORT_TEMP_PATH_AND_FINAL_MOVE_TRACE_1.71.md](EXPORT_TEMP_PATH_AND_FINAL_MOVE_TRACE_1.71.md) for the temporary-file hand-off. Do not claim runtime output equivalence until original-app fixtures confirm the remaining path and collision details.
