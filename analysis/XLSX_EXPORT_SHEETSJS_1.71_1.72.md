# XLSX export and streaming CSV reader — Sensor Logger 1.71 / 1.72

**Status:** static JavaScript/Hermes export path and streaming reader reconstructed. Runtime workbook fixtures remain open.

**Primary evidence:** `analysis/CONTINUED_EXPORT_TRACE.md`
- `xlsx` helper at reconstructed pseudo-source lines 1062732–1063148.
- `readLines2` helper at 1061376–1061650.
- `makePath`/export worker invocation evidence is documented separately in [EXPORT_TEMP_PATH_AND_FINAL_MOVE_TRACE_1.71.md](EXPORT_TEMP_PATH_AND_FINAL_MOVE_TRACE_1.71.md).

> Numeric anchors are reconstructed pseudo-source line labels, not original JS source lines or raw HBC byte offsets. This report is reconstructed from Hermes pseudo-source and is not the original JavaScript source.

## 1. Dispatcher and file selection

The exporter selects the XLSX helper for extension `.xlsx`. The helper receives the source recording directory and final output path.

It:
1. calls `RNFS.fs.ls(sourceDirectory)`;
2. filters names with the case-sensitive predicate `filename.endsWith(".csv")`;
3. sorts the filtered filenames;
4. creates a new workbook with SheetJS `utils.book_new()`.

The order differs between releases:

| Version | Sort implementation | Resulting priority |
|---|---|---|
| 1.71 | Default JavaScript `.sort()` followed by `.reverse()` | Descending lexical filename order. |
| 1.72 | Custom comparator, then normal ascending sort order | Filenames containing `Result` first; then names containing `Metadata`; then remaining names by `localeCompare` ascending. |

The 1.72 comparator is reconstructed at pseudo-source lines 1065294–1065339. It checks whether each compared name contains the case-sensitive substrings `Result` and `Metadata`, then returns -1/1 to put the matching name first; when neither priority separates the pair it returns `a.localeCompare(b)`. This is a genuine legacy XLSX behaviour change, not merely a function-size or register-allocation difference.

There is no explicit exclusion of `Metadata.csv`, `Tags.csv`, `manifest.csv`, or `Annotation.csv` in this XLSX filter. Any present filename with the exact lowercase `.csv` suffix is eligible. Uppercase `.CSV` is rejected. The helper does not preserve the raw `fs.ls` enumeration order. It explicitly sorts: descending lexical order in 1.71, and the Result/Metadata-priority comparator in 1.72.

The generated worksheet order follows the version-specific order above. Each file retains its own filename-stem sheet name.

## 2. Worksheet names

For each CSV filename, the helper removes the last four characters (`.csv`) and uses the remaining stem as the sheet name.

Examples:
- `Accelerometer.csv` → `Accelerometer`
- `Bluetooth.csv` → `Bluetooth`
- `Metadata.csv` → `Metadata`

The wrapper does not show a custom sheet-name sanitizer, collision resolver, or shortening rule. Invalid/duplicate/overlength sheet-name handling is left to the bundled SheetJS implementation and must be fixture-tested rather than invented.

## 3. CSV-to-worksheet data shape

The helper accumulates a two-dimensional array (array-of-arrays) for each file:
- each input line is split on a literal comma;
- the resulting cell strings are appended as one row;
- the first CSV line is not removed by the wrapper; it remains the first worksheet row and therefore normally becomes the Excel header row;
- no typed conversion is visible in this wrapper: values are supplied to SheetJS as strings.

This is not a quote-aware CSV parser. Quoted commas are still split into separate cells. The wrapper does not run JSON decoding for `_decoded`, convert `serviceUUIDs`, or resample/aggregate rows. XLSX is a raw per-CSV-sheet export path, distinct from Combined CSV and JSON.

## 4. Per-sheet row cap

The row-collector callback holds a growing array and checks its length against **10,000** before appending each incoming line.

- It appends rows while the current array length is below 10,000.
- Once the array reaches 10,000 rows, it returns a truthy stop signal to the streaming reader.
- The first CSV line is included in this count.

Therefore a worksheet contains at most 10,000 CSV lines total, including the header. For a conventional one-header CSV, this means at most 9,999 data rows are retained. The rest of the source file is not included in that sheet.

This is a fixed cap in the JavaScript wrapper, not Excel's own maximum row count.

## 5. Streaming reader: readLines2

The bundled `readLines2(path, false, callback)` helper does not load the entire CSV file into one string.

It:
1. converts the path to a file URI using the Expo FileSystem helper;
2. constructs and opens an Expo File object;
3. reads the file through `readBytesSync(262144)` calls (256 KiB chunks);
4. decodes each chunk with `TextDecoder("utf-8")` using streaming mode;
5. appends decoded text to a carry-over string;
6. splits on newline;
7. retains the unfinished trailing fragment between chunks;
8. invokes the supplied callback with completed line batches and file progress information;
9. stops early when the callback signals that the row cap has been reached;
10. closes the opened file on its normal completion path.

The stream decoder is important: multi-byte UTF-8 characters may cross chunk boundaries. A native rewrite should not independently decode each byte chunk as a complete UTF-8 string; it should use a stateful decoder or equivalent carry-over strategy.

The reader passes its file offset and total file size to the callback as progress metadata. The XLSX row collector ignores those values for worksheet content; it uses only the lines argument and its own 10,000-row count.

The `false` second argument is passed unchanged into the reader and is stored in its internal closure. The reconstructed excerpt does not justify assigning it a user-facing option name; preserve the call contract rather than inventing semantics for this flag.

## 6. Workbook construction and output encoding

For each CSV:
1. `readLines2` feeds the row collector;
2. SheetJS `utils.aoa_to_sheet(rows)` converts the array-of-arrays to a worksheet;
3. `utils.book_append_sheet(workbook, sheet, sheetName)` appends it.

After the per-file loop:
- SheetJS `write(workbook, {type:"base64", bookType:"xlsx"})` serializes the workbook;
- the result is written to the final path with `RNFS.fs.writeFile(destination, base64, "base64")`.

Thus the XLSX file is produced through a base64 string intermediate, not a direct streaming ZIP writer. Large workbooks may require significant memory for the row arrays, workbook representation and base64 output string. The 10,000-row-per-sheet cap bounds row count but does not bound the number of source files or total workbook size.

## 7. Behavioural pseudocode

The shared pseudocode below shows the 1.71 ordering branch. In 1.72, replace the final `.sort().reverse()` with the custom comparator described in Section 1.

```javascript
async function exportXlsx(sourceDirectory, destination) {
  const names = (await fs.ls(sourceDirectory))
    .filter(name => name.endsWith(".csv"))
    .sort()
    .reverse();

  const workbook = XLSX.utils.book_new();

  for (const filename of names) {
    const sheetName = filename.substring(0, filename.length - 4);
    const rows = [];

    await readLines2(
      sourceDirectory + "/" + filename,
      false,
      (lines, progress) => {
        for (const line of lines) {
          if (rows.length >= 10_000) return true;
          rows.push(line.split(","));
        }
        return rows.length >= 10_000;
      }
    );

    const sheet = XLSX.utils.aoa_to_sheet(rows);
    XLSX.utils.book_append_sheet(workbook, sheet, sheetName);
  }

  const base64 = XLSX.write(workbook, {
    type: "base64",
    bookType: "xlsx"
  });

  await fs.writeFile(destination, base64, "base64");
}
```

This is behavioural pseudocode, not verbatim recovered source. The actual row collector runs inside the asynchronous chunk callback and returns a stop signal to the reader once the 10,000-row cap is reached.

## 8. Rebuild implications and deliberate corrections

Retain the data/worker semantics that do not lose valid content:
- exact lowercase `.csv` suffix filter unless the rebuild deliberately supports case-insensitive extensions;
- no explicit sidecar exclusions;
- the 1.72 Result-first / Metadata-second / `localeCompare` ascending order;
- sheet names from filename stem, with deterministic collision/invalid-name handling;
- first CSV line retained as the first worksheet row;
- string cell values as fed to SheetJS where that is the intended output model;
- SheetJS worksheet/workbook construction and the required output encoding.

**Do not copy two original data-loss behaviors:** replace literal-comma splitting with a quote-aware CSV parser, and do not stop after 10,000 lines. Export every valid row, using streaming/chunking or resource-aware conversion as needed. Honor genuine XLSX/SheetJS limits and report actual memory/storage/conversion failures; do not invent a lower application row cap.

Do not reuse the Combined CSV aggregation path or JSON writer for XLSX; their filters, type handling and row shapes differ.

## 9. Remaining runtime fixtures

Static logic is recovered. Run original-app fixtures for:
- files with spaces, punctuation, duplicate stems, invalid Excel sheet names and sheet names longer than Excel's constraints;
- 1.71 descending lexical order versus 1.72 Result/Metadata priority and localeCompare ordering, including case variants;
- Metadata.csv / Tags.csv / Annotation.csv presence and repeated export;
- empty file, header-only file, blank lines, trailing newline, CRLF and carriage-return retention;
- quoted commas, quotes and embedded newline content;
- 10,001 lines and substantially larger sheets to verify the rebuild does not truncate at the original 10,000-line wrapper cap;
- UTF-8 code points split across 256 KiB boundaries;
- large multi-file recordings and memory pressure;
- exact XLSX cell types, workbook metadata, sheet visibility/order, and byte-level output.

The 1.71/1.72 source-level order difference is statically recovered, but no original-app workbook fixture was executed in this pass; byte-for-byte XLSX parity is not yet verified.
