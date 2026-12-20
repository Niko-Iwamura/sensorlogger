# Native KML export writer — Sensor Logger 1.71

**Status:** static KML route, file filter, required columns, coordinate order and XML template recovered from native Smali. Original-app KML fixtures remain open.

**Primary evidence:** `analysis/original-apk-1.71/native-export-smali-trace.txt`
- `ikb.smali`, method `a(ReadableMap, String, String): String`, KML branch around lines 426–999.
- `bm1.smali`, method `accept(File): boolean`, lines 10–42.
- `z37.smali`, UTF-8 reader helper, lines 137–189.
- `qj8.smali`, method `d(String): String`, lines 863–1176 (Kotlin-style margin stripping of multiline XML).
- `qx0.smali`, UTF-8 charset constant.

> Numbers above are line labels in the extracted Smali evidence file, not original Java/Kotlin source line numbers. This is a behavioural reconstruction from DEX disassembly.

## 1. Native dispatch and location-file selection

The native exporter dispatches on the exact format string `"kml"`. It creates a source directory `File`, then calls `listFiles(new bm1())`.

The `bm1.accept(File)` predicate is:

```java
return file.getName().endsWith("Location.csv");
```

The suffix check is case-sensitive and does not require the basename to equal `Location.csv` exactly. Consequences:
- `Location.csv` is accepted;
- `MyLocation.csv` is also accepted because it ends with the suffix;
- `LocationGps.csv` and `LocationNetwork.csv` are not accepted;
- `location.csv` and `LOCATION.csv` are not accepted;
- no other CSV file is considered.

The filter does not explicitly check `File.isFile()`. The file list order is the order returned by `File.listFiles(FileFilter)`; the exporter does not sort it.

If the filtered list is null or empty, the method takes its empty-input branch before opening the destination writer. Do not assume it creates a valid empty KML document for a recording with no matching Location.csv file.

## 2. Destination and encoding

For a non-empty filtered list, the native method creates/truncates the destination file using:
- `FileOutputStream(destination)`;
- `OutputStreamWriter(..., UTF-8)`;
- `BufferedWriter` with an 8192-character buffer.

The output encoding is explicitly UTF-8. Existing destination content is not appended.

## 3. KML document structure

The writer emits this KML 2.2 document skeleton:

```xml
<?xml version="1.0" encoding="UTF-8"?>
<kml xmlns="http://www.opengis.net/kml/2.2">
  <Document>
    <name>Sensor Logger</name>
    <Folder>
      <name>Route</name>
      ...placemarks...
    </Folder>
  </Document>
</kml>
```

There is one `Folder` named `Route` in a `Document` named `Sensor Logger`. It emits one `Placemark` for each accepted data row that has all four required fields available.

## 4. CSV header contract

Each accepted file is opened by the shared UTF-8 `z37.b(path)` reader. The first non-blank line is treated as the header and split on literal commas. The exporter looks up these exact, case-sensitive header labels:
- `latitude`;
- `longitude`;
- `time`;
- `altitude`.

It uses `List.indexOf` on those exact strings. There is no case-folding or alias mapping. A file with `Latitude`, `lon`, `timestamp`, or missing `altitude` does not satisfy the header contract.

For every data row, it splits on literal commas (not a quote-aware CSV parser). It computes the maximum of the four required column indexes and only emits the row if:
- the maximum index is non-negative (all four lookups found a column); and
- the split row has a cell at that maximum index.

Rows that are blank are skipped. The code does not parse the four selected cells into numbers or a date object before writing them.

## 5. Placemark field mapping

The native register flow maps the values as follows:

| KML field | CSV source header |
|---|---|
| `TimeStamp/when` | `time` |
| coordinates component 1 | `longitude` |
| coordinates component 2 | `latitude` |
| coordinates component 3 | `altitude` |

The resulting structure is equivalent to:

```xml
<Placemark>
  <TimeStamp>
    <when>{time}</when>
  </TimeStamp>
  <Point>
    <altitudeMode>absolute</altitudeMode>
    <coordinates>{longitude},{latitude},{altitude}</coordinates>
  </Point>
</Placemark>
```

The coordinate order is **longitude, latitude, altitude**, as required by KML coordinate tuples. The altitude mode is always the literal `absolute`; it is not read from the CSV.

The timestamp string is copied directly from the `time` column. This method does not parse, normalize, or convert it to ISO 8601. Likewise, longitude, latitude and altitude are copied as source strings; this method does not validate numeric ranges or replace missing/invalid numeric strings with nulls.

## 6. XML formatting helper and escaping boundary

The writer calls `qj8.d(placemarkString)` before writing. That method is a Kotlin-style multiline-string margin processor:
- it splits the string on newline;
- ignores blank first/last lines;
- finds the first non-whitespace character on each line;
- when that character is the margin prefix `|`, it removes the leading indentation and the `|`;
- joins the surviving lines with newline characters.

The `|` characters visible in the Smali string literals are therefore source indentation markers, not literal characters intended for the final KML document.

**This helper is not an XML escaper.** No XML escaping of the interpolated CSV values is visible in the traced KML route. Values containing XML metacharacters such as `&`, `<` or `>` may therefore make the resulting XML malformed. Preserve this distinction in compatibility tests; do not describe `qj8.d` as XML sanitization.

## 7. Error behaviour and limits of the trace

The native KML route catches `IOException`, prints the stack trace and follows its error return path. It does not expose a detailed structured parse error for malformed CSV rows in this excerpt.

The trace establishes the output skeleton, required field names, literal-comma parsing, direct string interpolation and coordinate ordering. It does not establish:
- exact runtime result when every row is malformed or missing a required field;
- exact file/reader cleanup behaviour on each exception branch;
- whether a partial KML file remains after a read/write failure;
- behaviour for duplicate `Location.csv`-suffix files or a directory with that suffix;
- output bytes and interoperability on real device-generated Location.csv files.

## 8. Behavioural pseudocode

```java
String exportKml(File sourceDir, File destination) {
    File[] inputs = sourceDir.listFiles(
        file -> file.getName().endsWith("Location.csv")
    );
    if (inputs == null || inputs.length == 0) return null;

    try (Writer out = utf8BufferedWriter(destination)) {
        out.write(KML_HEADER);

        for (File input : inputs) {
            BufferedReader reader = utf8Reader(input.getAbsolutePath());
            List<String> header = null;

            for (String line; (line = reader.readLine()) != null; ) {
                if (line.isBlank()) continue;
                List<String> cells = splitLiteralComma(line);

                if (header == null) {
                    header = cells;
                    continue;
                }

                int lat = header.indexOf("latitude");
                int lon = header.indexOf("longitude");
                int time = header.indexOf("time");
                int altitude = header.indexOf("altitude");
                int maxIndex = max(lat, lon, time, altitude);

                if (maxIndex < 0 || maxIndex >= cells.size()) continue;

                String placemark =
                    "<Placemark><TimeStamp><when>" + cells.get(time) +
                    "</when></TimeStamp><Point>" +
                    "<altitudeMode>absolute</altitudeMode><coordinates>" +
                    cells.get(lon) + "," + cells.get(lat) + "," +
                    cells.get(altitude) +
                    "</coordinates></Point></Placemark>";

                out.write(trimMarginLikeKotlin(placemark));
            }
        }

        out.write(KML_FOOTER);
        return destination.getPath();
    } catch (IOException error) {
        error.printStackTrace();
        return null;
    }
}
```

This pseudocode is a readable summary, not verbatim recovered source. The actual implementation streams the file and uses the exact string template described above.

## 9. Remaining original-app fixtures

Static route analysis is complete. Runtime fixtures are still needed for:
- exact Location.csv column header and data-row examples;
- malformed/missing/duplicate headers;
- blank lines and short rows;
- non-numeric coordinates and non-ISO timestamps;
- XML metacharacters in source fields;
- multiple suffix-matching input files and ordering;
- no matching file and zero-row files;
- file cleanup and partial-output state after I/O errors.

No original-app KML fixture was executed in this static reverse-engineering pass.
