# `makePath` argument contract and UTC-token caller boundary — 1.71

**Reference:** Sensor Logger Android 1.71  
**Evidence source:** `analysis/CONTINUED_EXPORT_TRACE.md`, reconstructed Hermes HBC99 pseudo-source.  
**Purpose:** Continue the UTC naming investigation by recovering the argument-to-token data flow inside `makePath`.

> The source excerpt is reconstructed Hermes pseudo-source. HBC anchors are source-bundle offsets/line labels in that reconstruction, not original JavaScript line numbers. The excerpt proves the helper's parameter mapping and token behaviour; it does not include the upstream expression that supplies argument 0.

## 1. Six-argument contract recovered

The helper is declared as `makePath(a0, a1, a2, a3, a4, a5)` at HBC **1059249**. It copies those arguments into closure slots before mapping the naming sequence:

| Parameter | Captured slot | How the token mapper uses it | Evidence |
|---|---|---|---|
| `a0` | `_closure1_slot0` | Initial value returned by the `DATETIME_UTC_FORMATTED` branch. | 1059256–1059258; 1059278; 1059288–1059289; 1059370–1059371 |
| `a1` | `_closure1_slot1` | Tested for truthiness and sanitized for `RECORDING_NAME`. | 1059258–1059259; 1059271; 1059281–1059282; 1059360–1059369 |
| `a2` | `_closure1_slot2` | Passed to the Date constructor used by local-formatted and epoch tokens. | 1059260–1059261; 1059273–1059277 |
| `a3` | local `r6` | Naming-token sequence; mapped, then filtered for undefined values. | 1059252; 1059266; 1059373–1059383 |
| `a4` | `_closure1_slot3` | Device-ID string used by `DEVICE_ID`. | 1059262–1059263; 1059279; 1059298–1059299; 1059324–1059329 |
| `a5` | `_closure1_slot4` | Aggregation object used by `AGGREGATION_OPTION`. | 1059264–1059265; 1059280; 1059302–1059322 |

The argument mapping is direct: no transformation of `a0` occurs before the token mapper. The UTC token returns that same value. Conversely, the local and epoch branches construct/use a Date from `a2`.

### Consequence

This resolves a subtle but important point: **the UTC-formatted component is caller-supplied to `makePath`; it is not derived from the Date object that `makePath` constructs from `a2`.**

It does not yet establish:
- the expression used to create `a0`;
- whether `a0` is produced from the recording timestamp, export timestamp, a UTC formatter, or a previously stored string;
- timezone conversion, precision, separators, locale independence, or null/undefined behaviour at the call site.

Do not infer those details from the token's name.

## 2. Date input is a separate argument

The mapper creates a Date from `a2` before dispatching tokens (1059272–1059277). It uses that Date for:
- `DATETIME_LOCAL_FORMATTED`: `toLocaleDateString()` and `toLocaleTimeString()` (1059334–1059358);
- `DATETIME_UTC_EPOCH`: `getTime()` (1059330–1059333).

The UTC-formatted branch does not call a Date method. Thus the local/epoch date source and the preformatted UTC component are independent inputs at this helper boundary. They may originate from the same underlying instant upstream, but the available call-site evidence has not proved that.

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
  firstPathComponentValue,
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
          return firstPathComponentValue;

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

## 5. Next source-tracing target

The next step is not to invent a formatter from the parameter name. It is to recover the caller that supplies `a0` and establish the expression and source value. The currently indexed export trace includes the `makePath` declaration and the `prepareExport` setup/worker excerpt, but the complete upstream call expression is not present in the recovered window. If the call site is in another bundle section, locate it by the closure/function identity rather than searching only for the string `makePath` (the function reference may be represented as a register/closure slot in Hermes).

Until that call expression is recovered, the correct native contract is:
- keep the UTC-formatted token as a distinct, preformatted input;
- do not reuse the `a2` Date formatter for it;
- do not hardcode ISO-8601;
- add a parity fixture once the producer is known.
