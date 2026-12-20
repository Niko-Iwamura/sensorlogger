# JSON export native serialization — Sensor Logger 1.71

**Status:** the native JSON dispatcher, file selection, row writer and special-field conversions are statically reconstructed from the original APK's Smali. Output fixtures remain open.

**Primary evidence:** analysis/original-apk-1.71/native-export-smali-trace.txt
- ikb.smali, method a(ReadableMap, String, String): String, JSON branch around Smali lines 122–418.
- jkb.smali, method b(String, BufferedWriter, boolean): boolean, lines 2010–2452.
- z37.smali, filename stem and UTF-8 reader helpers, lines 52–189.
- xj8.smali, delimiter replacement helper p(String, String, String), lines 1709–1945.
- qx0.smali, UTF-8 charset constant.

> These line numbers are line labels in the extracted Smali evidence file, not original source Java/Kotlin lines. This report is a behavioural reconstruction from DEX disassembly, not recovered source code.

## 1. Native route and input file selection

The native export dispatcher receives a ReadableMap with format, source directory and destination file path. For format == "json" it:

1. Constructs a File from the source directory.
2. Enumerates its children with File.listFiles() (no sort is applied).
3. Opens the destination with FileOutputStream and an UTF-8 OutputStreamWriter; the file is therefore created/truncated, not appended.
4. Writes an opening square bracket.
5. Processes each accepted CSV file through jkb.b(absolutePath, writer, commaState).
6. Writes the closing square bracket and closes the output writer.

Selection is exact:
- the basename must end with the case-sensitive suffix .csv (xj8.k(name, ".csv", false));
- the basename is lowercased with Locale.ROOT for one further comparison;
- only manifest.csv is excluded by that comparison.

Consequences:
- Metadata.csv is included;
- Tags.csv is included when present (it is created by a successful earlier export, so repeated JSON exports can see it);
- Annotation.csv is included;
- Location.csv and other CSV streams are included;
- .CSV uppercase extension is rejected because the suffix check is case-sensitive;
- file order follows the platform's File.listFiles() enumeration order.

## 2. Source filename → sensor property

The JSON row writer derives the sensor value from the input path by:
1. taking the substring after the last / (or retaining the original string if no slash exists);
2. taking the substring before the last . (or retaining the original string if no dot exists).

It does not lowercase the first character: z37.a(path, false) is called. Thus the original filename stem is retained in its original case.

Every row object begins with:

~~~json
{"sensor":"<source filename stem>"}
~~~

The sensor property is inserted before CSV header/value pairs. If a CSV header itself contains the exact key sensor, the subsequent cell insertion overwrites the original filename-derived sensor value.

## 3. CSV row parsing and field mapping

The native writer:
- reads the file using a UTF-8 buffered reader;
- treats the first non-empty line as the header;
- skips empty lines;
- splits each non-empty line on literal commas;
- does not use a quote-aware CSV parser.

For each data row:
- each cell index that has a matching header index is assigned that header string as the JSON property name;
- if the data row has more cells than the header, each excess cell is assigned the key unknown;
- if the row has fewer cells than the header, the missing properties are simply absent (no null is inserted);
- ordinary cell values are stored as Java strings; numeric-looking, boolean-looking and empty cells are not converted to JSON numbers/booleans/null by this writer.

Because values are inserted through JSONObject.put(key, value):
- duplicate CSV header names overwrite earlier properties in the same row object;
- multiple excess cells share the key unknown, so later excess cells overwrite earlier ones;
- a header named sensor can overwrite the sensor filename stem.

The output is one flat JSON array of row objects, not a nested structure by sensor or by recording. The row objects are serialized with JSONObject.toString() and comma-separated in the array.

## 4. Special field: _decoded

The key _decoded is treated specially only when its cell value is non-empty.

The writer calls:

~~~java
String normalized = replaceAll(value, "|", ",");
JSONObject decoded = new JSONObject(normalized);
~~~

If parsing succeeds:
- it iterates every key in the parsed JSON object;
- copies each key/value into the current row object;
- the original _decoded property is not retained as a field on the successful path.

If parsing throws:
- the exception is caught;
- the original _decoded value is stored as a plain string under _decoded;
- processing continues with the remaining columns.

The pipe-to-comma replacement is literal and global. It is not a general escaping or decoding scheme. Since the replacement happens before JSON parsing, embedded literal pipe characters in a JSON string are also changed; preserve this quirk in strict compatibility mode.

When the _decoded value is empty, the normal string insertion path is taken and an empty _decoded property is stored.

## 5. Special field: serviceUUIDs

For the exact key serviceUUIDs:
1. the original string value is first inserted into the row object;
2. if the string is non-empty and contains |, it is split on the literal pipe delimiter;
3. the resulting list is written back under serviceUUIDs, replacing the original string.

Thus:
- "uuid1|uuid2" becomes a JSON array ["uuid1","uuid2"];
- a value without | remains a string;
- an empty value remains an empty string;
- consecutive, leading or trailing delimiters follow the native Kotlin/Java split helper's delimiter semantics and require a fixture before edge behaviour is frozen.

This conversion is specific to serviceUUIDs; other pipe-containing fields remain strings unless they are _decoded.

## 6. Pseudocode reconstruction

~~~java
boolean writeCsvRowsAsJson(String sourcePath, Writer out, boolean hasPriorObject) {
    String sensorStem = substringAfterLastSlashThenBeforeLastDot(sourcePath);
    BufferedReader reader = utf8Reader(sourcePath);
    List<String> headers = null;

    for (String line; (line = reader.readLine()) != null; ) {
        if (line.isEmpty()) continue;

        List<String> cells = splitLiteralComma(line);
        if (headers == null) {
            headers = cells;
            continue;
        }

        JSONObject row = new JSONObject();
        row.put("sensor", sensorStem);

        for (int i = 0; i < cells.size(); i++) {
            String key = i < headers.size() ? headers.get(i) : "unknown";
            String value = cells.get(i);

            if (key.equals("_decoded") && !value.isEmpty()) {
                try {
                    JSONObject decoded = new JSONObject(replaceAll(value, "|", ","));
                    for (String decodedKey : decoded.keys()) {
                        row.put(decodedKey, decoded.get(decodedKey));
                    }
                } catch (Exception ignored) {
                    row.put("_decoded", value);
                }
            } else if (key.equals("serviceUUIDs")
                       && !value.isEmpty()
                       && value.contains("|")) {
                row.put(key, splitLiteralPipe(value));
            } else {
                row.put(key, value);
            }
        }

        if (hasPriorObject) out.append(",");
        out.append(row.toString());
        hasPriorObject = true;
    }

    return hasPriorObject;
}
~~~

This is behavioural pseudocode, not verbatim recovered source. The helper also has Java exception paths for read/write errors; the caller prints caught I/O exceptions and may return an incomplete JSON document rather than a structured bridge error.

## 7. Error and document-integrity behaviour

The dispatcher catches I/O exceptions in the JSON file loop, prints the stack trace and continues to the closing bracket path. An array-index-out-of-bounds exception while advancing the source-file array is converted to a NoSuchElementException and thrown. The inner row writer catches malformed _decoded JSON separately and degrades that field to its original string value.

The row writer returns the updated “already wrote a row” boolean to the dispatcher. It does not show a validation pass over every source CSV before opening/truncating the output file.

The method creates a buffered reader but the traced JSON row-writer method does not show an explicit BufferedReader.close() on its normal EOF return. Do not silently interpret the absence of close in this particular method as a guarantee that the runtime leaks the file descriptor; it may be managed elsewhere, but no such close is proven in this excerpt.

## 8. Parity pseudocode and deliberate rebuild choices

For strict output compatibility, preserve:
- source order from File.listFiles();
- inclusion of Metadata.csv and Tags.csv, exclusion of manifest.csv only;
- case-sensitive .csv selection;
- original filename case in sensor;
- flat array of row objects;
- string values for ordinary cells;
- _decoded flatten-on-valid / retain-string-on-invalid behaviour;
- serviceUUIDs pipe-to-array conversion;
- missing-cell omission and excess-cell unknown key behaviour;
- literal-comma parsing.

A more robust native rewrite should still use a quote-aware CSV parser internally, but should serialize the original cell strings and retain the output schema quirks above in a compatibility mode. Do not silently fix duplicate headers, unknown-cell overwrites or metadata sidecar inclusion if strict parity is the goal.

## 9. Remaining runtime fixtures

Static behavior is recovered; these still need original-app fixtures and exact output comparisons:
- empty directory, no CSV files, header-only CSV, zero-byte CSV and empty-line handling;
- source ordering and repeated exports after Metadata.csv / Tags.csv are present;
- .csv versus .CSV names;
- duplicate headers, header named sensor, extra cells, fewer cells and multiple excess cells;
- numeric/boolean/empty values to confirm they remain strings;
- _decoded valid JSON, invalid JSON, empty values, nested JSON, repeated pipes, and decoded keys colliding with existing columns;
- serviceUUIDs with no separator, one separator, consecutive/leading/trailing separators and empty string;
- malformed input rows and output I/O failure to confirm whether the output array remains parseable.

No original-app fixture was run in this static pass. Byte-for-byte JSON output parity has not been runtime-verified.
