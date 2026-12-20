# Combined CSV resampling and aggregation — Sensor Logger 1.71

**Status:** native Combined CSV aggregation path statically reconstructed from the original base APK Smali. The implementation path is shared by the 1.71/1.72 native export module family; run-time output fixtures remain required before byte-for-byte parity is claimed.

**Primary evidence:** `analysis/original-apk-1.71/native-export-smali-trace.txt`
- `ikb.smali`, method `a(ReadableMap, String, String): String`, especially lines 7–1948 (export orchestration, input config, output grid).
- `cm1.smali`, constructor and `a(BigDecimal): String`, lines 25–466 and 614–2542 (per-file reader, time-window aggregation).
- `z37.smali`, lines 52–189 (CSV filename stem and UTF-8 reader).
- `pj8.smali`, lines 5648–5825 and 6106–6277 (last-slash / last-dot substring helpers).
- `qx0.smali` (UTF-8 charset constant).
- `om.smali`, `invoke(Object)` switch arm `0x0b` (blank string mapping).

> The line numbers above are line labels in the extracted Smali evidence file, not original Java/Kotlin source line numbers. The implementation below is behavioural pseudocode reconstructed from Dalvik instructions, not recovered source code.

## 1. Entry point and arguments

The native Combined CSV helper is:

```java
ikb.a(ReadableMap options, String sourceDirectory, String destinationFile)
```

It reads the following keys from the options map:
- `format`;
- `resamplingInterval` (read as a double, then converted to `BigDecimal`);
- `groupingAbsolute` (boolean);
- `numericalGrouping` (string);
- `categoricalGrouping` (string);
- `upsampling` (string).

For the CSV branch, it enumerates the source directory with `File.listFiles()`, then includes names ending in the exact case-sensitive suffix `.csv`. It lowercases each accepted name with `Locale.ROOT` and excludes `metadata.csv`, `tags.csv` and `manifest.csv` case-insensitively. `Annotation.csv` is therefore included. It opens a UTF-8 output writer for the destination file (truncate/create, not append), and builds one `cm1` parser per selected source CSV. The constructor call maps the config as follows:

| `cm1` constructor argument | Value |
|---|---|
| source file path | `File.getAbsolutePath()` |
| `a` | `numericalGrouping` |
| `b` | `categoricalGrouping` |
| `c` | `upsampling` |
| `d` | `groupingAbsolute` |

The per-file parser opens an UTF-8 buffered reader. Both input and output use the native `qx0.a` charset, which is explicitly `UTF-8`.

## 2. Column naming and source-file identity

For each source CSV, the parser reads the first line as the header, splits it on literal commas, and skips the first two fields. The remaining fields are treated as sensor columns.

The parser derives a prefix from the source file path:
1. take the substring after the last `/` (or the original string if no slash exists);
2. take the substring before the last `.` (or the original string if no dot exists);
3. lowercase only the first character using `Locale.ROOT`;
4. append `_` and the original source header field.

Thus the generated output column names have the form:

```text
<lowercase-first-character file stem>_<source column name>
```

Example: source file `Accelerometer.csv` with source columns `x,y,z` produces names of the form `accelerometer_x,accelerometer_y,accelerometer_z`.

The original source file's first two columns are omitted from this output schema. In the merged file, the first column is rebuilt as `seconds_elapsed`.

**Ordering caveat:** the orchestration uses the order returned by `File.listFiles()`; it does not sort the source files before building parsers. Consequently, the concatenated column order follows the platform's directory enumeration order rather than a canonical filename sort.

## 3. Input row parsing and time window

Each parser keeps one current line buffered in field `g`. A row is split on literal commas:
- rows with fewer than two fields are skipped;
- the second field is parsed as `BigDecimal` seconds elapsed;
- negative `seconds_elapsed` rows are skipped during initial reader setup;
- later rows are consumed in order until the current row's time is greater than or equal to the requested bucket boundary.

For an aggregation call with boundary `bucketEnd`, the parser consumes rows satisfying:

```text
seconds_elapsed < bucketEnd
```

The first row with `seconds_elapsed >= bucketEnd` is kept buffered for the next bucket. Given successive boundaries `0 + interval`, `interval + interval`, etc., this produces half-open windows:

```text
[0, interval), [interval, 2*interval), [2*interval, 3*interval), ...
```

The output timestamp is the **start** of the window, not its end.

## 4. Resampling grid and merged output

The orchestration initializes the current grid time as `BigDecimal.ZERO`. While at least one per-file reader still has a current row:
1. add `resamplingInterval` to the grid time using `BigDecimal.add()`;
2. call every `cm1.a(bucketEnd)` parser with that end boundary;
3. collect each parser's aggregated string for that window;
4. compute `rowTime = bucketEnd - resamplingInterval` using `BigDecimal.subtract()`;
5. write one CSV record containing `rowTime` followed by all per-file aggregated columns.

The header is explicitly constructed as:

```text
seconds_elapsed,<all per-file channel headers>
```

The writer joins fields with literal commas and appends a newline. There is no RFC-4180 quoting/escaping layer visible in this native path: parsing also splits on literal commas. Preserve that limitation for parity rather than silently treating quoted embedded commas as supported.

The grid uses `BigDecimal` for time boundaries. This avoids cumulative binary floating-point drift in the resampling clock even though the option is initially read from a double.

## 5. Per-column aggregation

For each bucket, `cm1.a(bucketEnd)`:
1. gathers all consumed rows into a list;
2. processes each data-column index starting at index 2 (the first two source fields are not output as sensor values);
3. collects the values for that column from the rows in the bucket;
4. attempts numeric parsing with `Double.parseDouble()`;
5. when numeric grouping is used and `groupingAbsolute=true`, applies `Math.abs()` to each parsed numeric value before reduction;
6. serializes each reduced result with Java `String.valueOf()`.

### Numeric grouping

The numeric selector is `numericalGrouping` and supports:

| Value | Native operation |
|---|---|
| `min` | Iterate numeric values and apply `Math.min` |
| `max` | Iterate numeric values and apply `Math.max` |
| `avg` | Sum as double and divide by count; returns string `NaN` if count is zero |
| `median` | Sort numeric values, then select index `size / 2` |

**Median parity trap:** for an even number of values, `size / 2` selects the upper middle element. The implementation does **not** average the two central values. For example, sorted values `[1, 3, 8, 10]` return `8`, not `5.5`.

The min/max reducers initialize from the first value and then iterate the rest. The median reducer uses the sorted list helper and chooses the element at integer division `size / 2`.

### Categorical grouping

The categorical selector is `categoricalGrouping` and supports:

| Value | Native operation |
|---|---|
| `first` | First value in the bucket's source-row order |
| `last` | Last value in the bucket's source-row order |
| `mode` | Count exact string values and choose a value with the highest frequency |

For `mode`, the implementation builds a `LinkedHashMap<String, count>`, obtains the maximum count, retains entries with that count, then selects the maximum key using natural `Comparable` ordering. Therefore ties are resolved by the **lexicographically greatest string**, not by first occurrence.

Unsupported categorical selectors throw `Exception("Invalid categorical grouping")`. Unsupported numeric selectors throw `Exception("Invalid numerical grouping")`.

The parser has separate numerical and categorical selectors. Values that cannot be parsed as doubles enter the categorical branch; preserve the distinction rather than coercing text to zero.

## 6. Empty buckets and upsampling

When a bucket contains no rows for a particular source file, the parser checks `upsampling`:

- If `upsampling == "forwardFill"`, it returns the previous bucket's per-column result list.
- Otherwise it joins one empty string per output column. The lambda used for this branch explicitly returns `""` for each input item.

The previous-result list is initialized to empty strings and updated after a non-empty aggregation result. Therefore the first empty bucket under `forwardFill` still yields blank cells; later empty buckets reuse the last computed values.

This is forward-fill at the **per-file, per-column aggregated row** level. It is not linear interpolation and does not create synthetic raw input samples.

## 7. Absolute-value behaviour

`groupingAbsolute` is applied to successfully parsed numeric values before numeric reduction. For example, a numeric bucket `[-4, 2]` becomes `[4, 2]` and then goes through the configured numeric reducer. It is not an output-format-only transform.

Categorical text values are not changed by `groupingAbsolute`.

## 8. Behavioural pseudocode

```java
CombinedCsv exportCombinedCsv(options, sourceDir, destination) {
    BigDecimal interval = BigDecimal.valueOf(options.resamplingInterval);
    List<CsvBucketReader> readers = new ArrayList<>();

    for (File file : new File(sourceDir).listFiles()) {
        readers.add(new CsvBucketReader(
            file,
            options.numericalGrouping,
            options.categoricalGrouping,
            options.upsampling,
            options.groupingAbsolute
        ));
    }

    try (Writer out = utf8Writer(destination)) {
        List<String> headers = concat(readers.map(CsvBucketReader::headers));
        out.write("seconds_elapsed," + join(headers, ",") + "\n");

        BigDecimal gridEnd = BigDecimal.ZERO;
        while (anyReaderHasBufferedRow(readers)) {
            gridEnd = gridEnd.add(interval);
            List<String> columns = new ArrayList<>();

            for (CsvBucketReader reader : readers) {
                columns.addAll(split(reader.aggregateBefore(gridEnd), ","));
            }

            BigDecimal rowStart = gridEnd.subtract(interval);
            out.write(rowStart + "," + join(columns, ",") + "\n");
        }
    }

    return destination;
}

String aggregateBefore(BigDecimal bucketEnd) {
    List<Row> bucket = consumeRowsWhile(
        row => row.secondsElapsed.compareTo(bucketEnd) < 0
    );

    if (bucket.isEmpty()) {
        if (upsampling.equals("forwardFill")) return previousAggregatedValues;
        return blankStringForEachOutputColumn();
    }

    List<String> result = new ArrayList<>();
    for (int column = 2; column < sourceHeader.size(); column++) {
        List<String> values = bucket.map(row => row[column]);
        List<Double> numbers = parseNumericValues(values);

        if (numeric path is selected) {
            if (groupingAbsolute) numbers = numbers.map(Math.abs);
            result.add(reduceNumeric(numbers, numericalGrouping));
        } else {
            result.add(reduceCategorical(values, categoricalGrouping));
        }
    }

    previousAggregatedValues = result;
    return join(result, ",");
}
```

This pseudocode is a readable contract summary, not a verbatim transcription. The native method has additional malformed-row and exception paths; those are described above where established by the bytecode.

## 9. Native call-site and file format boundaries

The Combined CSV method is selected by the native exporter when `format == "csv"`. The same helper method also contains other format branches, so do not attribute its KML-specific `Location.csv` FileFilter to Combined CSV. That filter is used only by the KML branch and checks a case-sensitive filename suffix.

Combined CSV reads the source recording directory's file listing directly. The per-file parser expects the first line to have at least two comma-separated fields and expects subsequent rows to carry `seconds_elapsed` in the second field.

## 10. Remaining runtime fixtures

Static behaviour is now recovered for the reducer and resampling path. Still required:
- execute the original APK on controlled CSV fixtures to confirm exact output bytes and boundary inclusion;
- test values exactly equal to a bucket boundary (they should be deferred to the next bucket because the comparison is strict `<`);
- test duplicate source basenames and verify generated column-name collisions;
- test numeric/categorical mixed columns, empty cells, NaN and Infinity;
- test mode ties and verify lexicographically greatest tie-break;
- test even-length median to confirm upper-middle selection;
- test first and subsequent empty buckets with `forwardFill`;
- test non-forward-fill empty buckets and confirm blank cells;
- test file enumeration order and whether it is stable on the target Android devices;
- test decimal intervals and final partial-window behaviour.

No original-app fixture was run as part of this static reverse-engineering pass. Do not mark byte-for-byte output parity as verified until these tests are performed.
