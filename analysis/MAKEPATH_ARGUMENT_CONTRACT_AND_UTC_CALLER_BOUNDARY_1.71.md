# `makePath` argument contract and UTC-token caller boundary — 1.71

**Reference:** Sensor Logger Android 1.71  
**Evidence source:** `analysis/CONTINUED_CATALOGUE_NETWORK_TRACE.md`, reconstructed Hermes HBC99 pseudo-source, plus `analysis/original-apk-1.71/hbc-file-parser.txt` and `analysis/RECORDING_FILE_WRITER_PERSISTENCE_1.71_1.72.md`.  
**Purpose:** Continue the UTC naming investigation by recovering the argument-to-token data flow inside `makePath`.

> The source excerpt is reconstructed Hermes pseudo-source. Numeric anchors below are line labels in that reconstruction, not raw HBC bytecode offsets or original JavaScript line numbers. The producer chain for argument 0 is now recovered in `EXPORT_UTC_TOKEN_PRODUCER_AND_WORKER_TRACE_1.71.md`.

## 1. Six-argument contract and producer recovered

The helper is declared as `makePath(a0, a1, a2, a3, a4, a5)` at reconstructed pseudo-source line **1059249**. HBC Function #18345 is `makePath`, has 7 parameters including `this`, and begins at byte offset `0x0063720e`. It copies the six JavaScript arguments into closure slots before mapping the naming sequence:

| Parameter | Captured slot | How the token mapper uses it | Evidence |
|---|---|---|---|
| `a0` | `_closure1_slot0` | `record.path`; returned unchanged by the `DATETIME_UTC_FORMATTED` branch. | makePath: 1059256–1059258, 1059278, 1059288–1059289; caller: 1060457–1060465 |
| `a1` | `_closure1_slot1` | Tested for truthiness and sanitized for `RECORDING_NAME`. | 1059258–1059259; 1059271; 1059281–1059282; 1059360–1059369 |
| `a2` | `_closure1_slot2` | Passed to the Date constructor used by local-formatted and epoch tokens. | 1059260–1059261; 1059273–1059277 |
| `a3` | local `r6` | Naming-token sequence; mapped, then filtered for undefined values. | 1059252; 1059266; 1059373–1059383 |
| `a4` | `_closure1_slot3` | Device-ID string used by `DEVICE_ID`. | 1059262–1059263; 1059279; 1059298–1059299; 1059324–1059329 |
| `a5` | `_closure1_slot4` | Aggregation object used by `AGGREGATION_OPTION`. | 1059264–1059265; 1059280; 1059302–1059322 |

The argument mapping is direct: no transformation of `a0` occurs before the token mapper. The UTC token returns that same value. Conversely, the local and epoch branches construct/use a Date from `a2`.

### Consequence and producer

**The UTC-formatted component is caller-supplied to `makePath`; it is not derived from the Date object that `makePath` constructs from `a2`.** The worker calls the captured `makePath` helper with `record.path` as `a0`, `record.title` as `a1`, `record.date` as `a2`, followed by the sequence, device ID and aggregation. The HBC function table's parameter count (7 including `this`) resolves the apparent extra call operand: the leading `0` in the reconstructed call is the `this` value, not a seventh JavaScript argument.

The recording writer sets `record.path = curFileDir`. `makeCurFileDir` builds `curFileDir` from UTC date/time fields as `YYYY-MM-DD_HH-MM-SS`; `record.date` is separately `start.toISOString()`. Therefore the UTC token is the existing UTC folder-name component, second precision, with no milliseconds, `T`, offset, or trailing `Z`. It is not a call-time `toISOString()` result.

## 2. Date input is a separate argument

The mapper creates a Date from `a2` before dispatching tokens (1059272–1059277). It uses that Date for:
- `DATETIME_LOCAL_FORMATTED`: `toLocaleDateString()` and `toLocaleTimeString()` (1059334–1059358);
- `DATETIME_UTC_EPOCH`: `getTime()` (1059330–1059333).

The UTC-formatted branch does not call a Date method. Thus the local/epoch date source and the preformatted UTC component are independent inputs at this helper boundary, but the recording writer proves they originate from the same `start` Date: it derives `curFileDir` from that Date's UTC fields and `record.date` from `start.toISOString()`.

## 3. Path assembly contract

The helper prefixes the generated name with the captured export-directory prefix plus `/` (1059253–1059255). It maps the supplied sequence (1059266–1059374), filters out `undefined` results (1059375–1059383), then:
- joins multiple components with `-` (1059384–1059395);
- uses the translated `detailsScreen.untitled` fallback when no components remain (1059396–1059402);
- uses the single component directly when exactly one remains (1059403–1059405);
- concatenates the directory prefix and resulting name (1059406–1059407).

This means an undefined token result is omitted, not converted to the string `undefined`. The no-component fallback is a translated UI string, so it may be locale-dependent.

## 4. Behavioural pseudocode

```javascript
function makePath(
  recordingPath,
  recordingName,
  dateInput,
  sequence,
  deviceId,
  aggregation
) {
  const date = new Date(dateInput);

  const components = sequence
    .map(token => {
      switch (token) {
        case "DATETIME_UTC_FORMATTED":
          return recordingPath;

        case "DATETIME_LOCAL_FORMATTED":
          return formatUsingOriginalLocaleDateAndTime(date);

        case "DATETIME_UTC_EPOCH":
          return date.getTime();

        case "RECORDING_NAME":
          return recordingName
            ? recordingName.replace(/[^a-zA-Z0-9-]+/g, "_")
            : undefined;

        case "PLATFORM":
          return "android";

        case "DEVICE_ID":
          return deviceId.replace(/-/g, "");

        case "AGGREGATION_OPTION":
          return formatAggregationSuffix(aggregation);
      }
    })
    .filter(value => value !== undefined);

  const name =
    components.length === 0 ? translatedUntitled :
    components.length === 1 ? components[0] :
    components.join("-");

  return exportDirectoryPrefix + "/" + name;
}
```

This is a behavioural reconstruction. It intentionally leaves the caller's first argument unresolved.

## 5. Remaining validation

The static producer chain is closed. Remaining work is runtime validation, not source discovery:
- compare output filenames byte-for-byte on the original app;
- validate empty titles and punctuation/non-ASCII title sanitization;
- test recordings across UTC midnight and same-second directory collisions;
- confirm the 1.72 runtime output remains equivalent;
- keep the UTC folder component separate from the ISO `record.date` and millisecond epoch value in the native model.


**Follow-up evidence:** [EXPORT_UTC_TOKEN_PRODUCER_AND_WORKER_TRACE_1.71.md](EXPORT_UTC_TOKEN_PRODUCER_AND_WORKER_TRACE_1.71.md) closes the upstream argument-0 producer chain and documents the exact worker call and filename reconstruction.
