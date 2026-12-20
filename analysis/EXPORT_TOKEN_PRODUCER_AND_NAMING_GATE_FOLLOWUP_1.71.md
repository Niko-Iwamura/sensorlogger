# Export token producer and naming-gate follow-up — 1.71

**Reference:** Sensor Logger Android 1.71  
**Evidence source:** `analysis/CONTINUED_CATALOGUE_NETWORK_TRACE.md`, reconstructed Hermes HBC99 pseudo-source.  
**Scope:** close the previously open producer-side question for `DATETIME_UTC_FORMATTED` and tighten the export naming-pattern UI contract.

> **Evidence caveat:** the line numbers below are reconstructed Hermes pseudo-source anchors, not original JavaScript source line numbers. Register names and control-flow labels are decompiler output. The report describes only what the visible control flow establishes.

## 1. The UTC-formatted token is not formatted in `makePath`

The `makePath` helper is identified at HBC **1059249**. It maps the supplied naming sequence and dispatches each token in the inner function at **1059267–1059372**.

The token branches establish:

| Token | Observed operation | Evidence |
|---|---|---|
| `RECORDING_NAME` | Replaces every run of characters outside ASCII letters, digits and hyphen with underscore; only if the input name is truthy. | 1059281–1059282, 1059360–1059369 |
| `DATETIME_LOCAL_FORMATTED` | Calls `toLocaleDateString()` and `toLocaleTimeString()`, rearranges the date components, joins date/time with underscore, then replaces slash and colon with hyphens. | 1059285–1059286, 1059334–1059359 |
| `DATETIME_UTC_FORMATTED` | Jumps directly to the common return block without assigning a formatted value. The value returned is the current `r1`, which was initialized from `a0` at 1059278. Thus this branch passes through the first `makePath` argument; it does not call an observed UTC formatter. | 1059278, 1059288–1059289, 1059370–1059372 |
| `DATETIME_UTC_EPOCH` | Calls `getTime()` on the Date object constructed earlier in the mapper and returns that millisecond value. | 1059272–1059277, 1059291–1059292, 1059330–1059333 |
| `PLATFORM` | Returns the literal `android`. | 1059294–1059296 |
| `DEVICE_ID` | Removes all hyphens from the supplied device-ID value. | 1059298–1059299, 1059324–1059329 |
| `AGGREGATION_OPTION` | Builds a hyphen-separated string from resampling interval, numerical grouping, categorical grouping and upsampling; appends `-abs` when absolute grouping is enabled. | 1059302–1059303, 1059305–1059323 |

The key distinction is that `DATETIME_UTC_FORMATTED` is not equivalent to the local token and is not proven to be an ISO-8601 timestamp. The visible branch returns the first argument unchanged. The caller's exact semantic value for that argument must be followed before assigning a more specific interpretation to the resulting path component.

### Reconstructed token mapper

This is a behavioural summary, not recovered source code:

```javascript
function mapNameToken(token, {
  originalValue, date,
  deviceId, aggregation
}) {
  switch (token) {
    case "DATETIME_UTC_FORMATTED":
      // Observed: return the first makePath argument unchanged.
      return originalValue;

    case "DATETIME_UTC_EPOCH":
      return date.getTime();

    case "PLATFORM":
      return "android";

    case "DEVICE_ID":
      return deviceId.replace(/-/g, "");

    case "AGGREGATION_OPTION": {
      const suffix = [
        aggregation.resamplingInterval,
        aggregation.numericalGrouping,
        aggregation.categoricalGrouping,
        aggregation.upsampling
      ].join("-");
      return suffix + (aggregation.groupingAbsolute ? "-abs" : "");
    }

    // RECORDING_NAME and DATETIME_LOCAL_FORMATTED are described above.
  }
}
```

**Native rebuild implication:** do not implement `DATETIME_UTC_FORMATTED` as `Instant.toString()`, `DateTimeFormatter.ISO_INSTANT`, or `Date.toISOString()` on the strength of the token name. First resolve the first argument at every `makePath` call site. Preserve this as an explicit compatibility question until that caller trace is complete.

## 2. Local timestamp naming is export-time and locale-sensitive

The local token obtains its date and time through locale APIs with no explicit locale argument visible in this call. The report's broader export UI translation string says: “Local times are determined at the time of export, not at the time of recording.” This is consistent with the helper constructing a Date during path generation, rather than persisting a preformatted local timestamp in the recording name.

Observed transformation:
1. Construct a Date using the mapper's captured input.
2. Call `toLocaleDateString()`.
3. Split the result on `/` and reorder the three components as indexes 2, 1, 0.
4. Call `toLocaleTimeString()`.
5. Join date and time with `_`.
6. Replace remaining `/` and `:` with `-`.

Because the date is split on slash and indexes are assumed, locale output that uses another separator or a different component count may produce unexpected naming. Do not silently substitute a locale-independent format if strict output parity is the goal; add locale fixtures first.

## 3. Naming-pattern UI: two distinct rejection paths

The export-screen callback around HBC **1372232** contains a subscription-gated custom-name path and an incompatible-pattern alert. The captured excerpt establishes:

- A custom-name denial uses translation keys `exportScreen.customFileNames` and `exportScreen.customFileNamesMessage` (1372271–1372285).
- The incompatible-pattern denial uses `exportScreen.incompatibleNamingPattern` and `exportScreen.incompatibleNamingPatternMessage` (1372287–1372301).
- The UI translation catalogue describes custom filenames as paid-only and describes incompatible naming patterns as patterns containing aggregators selected with a format that performs no aggregation (translation catalogue around HBC 565327–565328).

The callback excerpt available in the trace is incomplete before the custom-name branch. Therefore this report does **not** claim a complete predicate, exact ordering of all guards, or exact subscription helper invocation. The translation strings and alert branches support the user-visible outcomes, but the complete callback still needs its contiguous HBC source window.

## 4. Follow-up pseudocode for a native naming implementation

Keep token resolution explicit and keep UI validation separate from path construction:

```kotlin
sealed interface NameToken {
    data object RecordingName : NameToken
    data object LocalDateTime : NameToken
    data object UtcFormatted : NameToken
    data object UtcEpoch : NameToken
    data object DeviceId : NameToken
    data object Platform : NameToken
    data object AggregationOption : NameToken
}

fun resolveToken(
    token: NameToken,
    context: NamingContext
): String? = when (token) {
    NameToken.RecordingName -> sanitizeRecordingName(context.recordingName)
    NameToken.LocalDateTime -> formatOriginalLocaleDateTime(context.exportInstant, context.locale)
    NameToken.UtcFormatted -> unresolvedUntilCallerTrace(context)
    NameToken.UtcEpoch -> context.exportInstant.toEpochMilli().toString()
    NameToken.DeviceId -> context.deviceId.replace("-", "")
    NameToken.Platform -> "android"
    NameToken.AggregationOption -> context.aggregation.toOriginalSuffix()
}
```

The `UtcFormatted` placeholder is intentional. Do not ship an invented format. The local token's locale assumptions and the exact Date construction also need tests against original outputs.

## 5. Updated investigation queue

1. **Resolve `makePath` argument 0 at all call sites.** This is now the decisive question for `DATETIME_UTC_FORMATTED`; the token branch itself is traced.
2. Recover the contiguous export-screen callback around HBC 1372232, including all guards and the actual paid-subscription check.
3. Add deterministic naming fixtures across locales, time zones, missing/empty recording names, device IDs with hyphens and every preset sequence.
4. Keep ZIP entry layout and repeated-export sidecar behavior as separate unresolved archive/output fixture work.

## Conclusion

The earlier uncertainty is narrowed: the UTC-formatted token's consumer is known, and its visible branch is a pass-through of `makePath` argument 0—not an observed UTC date formatter. This is a meaningful static finding, but the argument's producer/call-site meaning remains open. The local date token is demonstrably generated at export time using locale APIs, and its exact formatting is not locale-independent.
