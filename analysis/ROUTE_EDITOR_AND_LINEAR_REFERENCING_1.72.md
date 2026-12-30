# Sensor Logger Android 1.72 — Route Editor, GeoJSON import and linear referencing

**Target:** original Sensor Logger Android 1.72 only  
**Branch:** inspect-original-apks  
**Evidence:** Hermes v99 reconstructed pseudo-source and raw HBC excerpts from the 1.72 bundle.  
**Evidence class:** static component, codec, validation and processor reconstruction. No route-editor tap-through, GeoJSON import, GPS projection or map rendering fixture was performed.

## 1. Result

The Route screen is the editor for the **Location Sensor Zoo linear-referencing route**. A route is an ordered polyline whose points may carry numeric mileposts or categorical place labels. During recording, Location fixes can be projected onto that line to generate three additional Location values:

- `distance`: along-route distance in metres;
- `marker`: interpolated numeric route label, or the nearest categorical label;
- `offset`: perpendicular/cross-track distance in metres.

The route is stored in the Location Sensor Zoo settings, not as a separate recording file. The editor supports map-based point creation, moving and reordering points, labels, Undo, Clear, GeoJSON import and 17 bundled sample routes.

Two limits must be kept separate:

- **Route geometry:** at most **5,000 points**.
- **Text labels:** at most **32 JavaScript string code units**, with additional character restrictions.

This report also records an apparent original-app defect in the GeoJSON import size check: the comparison uses the currently selected label-point index state instead of an independent byte-size limit. Runtime confirmation remains required.

## 2. Route Editor screen and interaction contract

**Root route:** `Route` (route #52 in the 53 registered root-stack routes).  
**Component:** `RouteEditorScreen`, HBC component body beginning around pseudo-source **1542280** and continuing through the bundled sample declarations at approximately **1546900**.

### Loading the saved route

The component reads the current Location Sensor Zoo route through the shared `getRoute(state)` helper. It receives:

- decoded route points;
- a route validation problem, if one is found.

The editor creates stable point IDs for its list/marker state. If an imported/saved point lacks a usable ID or contains duplicate IDs, the editor generates/reassigns IDs so list operations and marker edits can target an individual point.

A corrupt saved route is not silently replaced by an empty route: when the parser returns a problem and no valid points, the editor presents **Could Not Read the Route**.

### Editing and save state

- Map press adds a point at the native map coordinate.
- A map marker can be dragged to change a point's coordinate.
- A separate draggable list reorders points; point identity is retained while order changes.
- A tap on a point marker sets a suppression flag so the same gesture is not also handled as a map press that adds a new point.
- The header exposes Undo when history exists.
- Save is offered only when the editor is not in study mode and the route is not the invalid single-point state.
- The editor tracks changes against the original points and uses a **Discard Changes?** back-prevention prompt when leaving with unsaved edits.
- Study mode disables route editing and saving; the displayed copy explains that the study's route is the one against which the study records.

The shared setter remains the final authority: a one-point route is rejected, a route with every point at exactly the same coordinate is rejected, labels are validated, and the Location filter must be enabled and not in System mode.

### Point labels

Tapping a point's pencil opens the **Label** prompt:

> A number, such as a milepost, which positions between labels are interpolated from. Or a name, which makes the whole route categorical: every fix reports its nearest label instead.

The current label is prefilled. The submit handler normalizes the string using `toLabel`, checks it using `isLabel` and `labelProblem`, then updates only the selected point's `value`. Invalid labels show **Label Not Usable**.

### Delete, Clear and Undo

- Deleting one point opens **Delete Point N?** with copy explaining that points after it move up one place.
- **Clear the Route?** confirms removing all points.
- Undo restores the previous point-array snapshot.
- Deleting, clearing and reordering remain editor-state operations until Save commits the encoded route to settings.

**Source anchors:** RouteEditor component around **1542280–1545622**; shared route codec/validation module 1808 around **670107–670659** and **670364–670659**; label utility module 1813 around **672900–673410**; shared settings setter around **673499–673624**.

## 3. Route geometry storage and codec

The persisted route object has two fields:

~~~javascript
{
  p: "<encoded polyline>",
  v: [<label-or-null>, ...]
}
~~~

- `p` is the encoded route geometry.
- `v` is an optional per-point value/label array. A missing label is stored as null.
- The coordinate encoding scale is **1,000,000**. This is the precision scale for integer-encoded longitude/latitude deltas, **not** the route point cap.
- The encoded geometry is delta-based: the decoder accumulates the encoded latitude/longitude steps and divides by 1,000,000.
- The encoder builds the same route object, with `v` populated from each point's `value` or null.

`routeToGeoJSON` returns a FeatureCollection with one LineString. GeoJSON coordinate order is **[longitude, latitude]**; the route point model and editor objects use named `latitude` and `longitude` properties. The line feature's properties include the route role and the point-value array.

The shared helpers are:

| Helper | Recovered behavior |
|---|---|
| `encodeRoute(points)` | Encodes coordinate deltas and stores the per-point label array. |
| `decodeRoutePoints(route)` | Decodes the polyline and reattaches values by point index. |
| `routeToGeoJSON(route)` | Converts the stored route to a FeatureCollection containing a LineString. |
| `routeProblem(route)` | Validates route object shape, geometry, point count, label count and coordinate ranges. |
| `getRoute(state)` | Returns `{points, problem}`; empty route returns an empty points array. |
| `inspectRoute(route)` | Validates and decodes an arbitrary route object without reading settings. |
| `setRoutePoints(state, update, points)` | Enforces route invariants and writes encoded geometry into `zooLocation.Route`. |

**Source anchors:** codec and GeoJSON conversion HBC around **670107–670487**; route validation **670489–670659**; label codec helpers **672900–673410**; get/inspect/set helpers **673411–673624**.

## 4. Validation limits — route points versus labels

### Route point cap

The shared Route utility captures:

~~~javascript
const POLYLINE_COORDINATE_SCALE = 1_000_000;
const MAX_POINTS = 5_000;
~~~

The 5,000-point limit has independent enforcement at three layers:

1. **GeoJSON parser:** after extracting/flattening the coordinate sequence, rejects when `coordinates.length > MAX_POINTS`.
2. **Shared settings setter:** rejects when `points.length > MAX_POINTS`.
3. **Map editor add handler:** when the existing list has `length >= MAX_POINTS`, it refuses the next point and shows **Maximum Points Reached**.

Thus exactly **5,000** points pass the strict cap predicate; a 5,001st imported/setter point fails. The map editor blocks adding a 5,001st point before appending it.

The GeoJSON error says:

~~~text
That route has <count> points; the most a route holds is 5000. Simplify it and try again.
~~~

The shared setter error is:

~~~text
Route: at most 5000 points
~~~

The map-editor alert says a route holds at most 5000 points, “far more than the projection needs to follow it accurately.”

**Evidence:** [Route MAX_POINTS source audit](ROUTE_POSITION_FILTER_MAX_POINTS_1.71_1.72.md).

### Label limit and validation

The label utility captures a separate **32**-unit limit. The limit is checked using JavaScript string `.length`, so it counts UTF-16 code units rather than user-perceived grapheme clusters.

`toLabel(value)`:
- null becomes an empty string;
- commas, carriage returns and line feeds are replaced by spaces;
- repeated whitespace is collapsed;
- leading/trailing whitespace is trimmed;
- strings matching the numeric pattern `^[+-]?(\d+\.?\d*|\.\d+)([eE][+-]?\d+)?$` are converted to Number when the result is finite;
- other non-empty text remains a string.

`isLabel(value)` accepts finite numeric labels, or non-empty text that:
- is at most 32 UTF-16 code units;
- contains no comma, carriage return or line feed;
- does not begin (after trimming) with `=`, `+`, `-` or `@`.

The leading-character restriction prevents common spreadsheet-formula prefixes from being stored as route labels. Error messages include:

- `A label is a number, or text of up to 32 characters with no commas.`
- `A label cannot start with =, +, - or @.`

Do not confuse this label-length validation with MAX_POINTS. The route has a 5,000-point maximum, while each textual point label has a 32-code-unit maximum.

**Source anchors:** utility module 1813 closure captures the label limit as 32 near **673631**; `isLabel`, `firstLabelProblem`, `labelProblem` and `toLabel` around **672900–672989** and **6731xx–673410**.

## 5. GeoJSON import

The editor opens Android's document picker with supported MIME types including:

- `application/geo+json`
- `application/json`
- `text/plain`
- `*/*`

It requests `copyToCacheDirectory: true`. A cancelled selection, missing asset or absent URI does not change the route. The importer reads the selected URI as UTF-8 through ReactNativeBlobUtil and passes the text to `parseGeoJSONPoints`.

### Accepted GeoJSON structures

The parser handles:

- FeatureCollection;
- Feature;
- bare geometry;
- GeometryCollection;
- LineString;
- MultiLineString;
- Point features.

For a LineString, its coordinate list becomes the route. For a MultiLineString, component line coordinate arrays are flattened into one ordered point list. If no line geometry is selected, Point features can provide the points. GeoJSON coordinate pairs are read in standard **[longitude, latitude]** order and converted to route point objects.

The parser reads a `properties.values` label array when supplied. If labels are present, the value count must match the coordinate count. Null entries remain unlabelled points. If the file contains only Point features and no route labels, those point values are null.

Validation includes:
- at least two route points;
- no more than 5,000 points after flattening;
- finite longitude/latitude values;
- longitude between −180 and +180;
- latitude between −90 and +90;
- label-array length matching the point count;
- valid label values.

Unsupported input reports **No LineString, MultiLineString or Point found in that file.** Invalid JSON reports **That file is not JSON.**

### Import confirmation and failures

After successful parsing, the importer constructs an **Import This Route?** confirmation. The summary includes the filename, point count, number of labelled points and approximate total route length in kilometres. If labels are absent or sparse, the copy invites the user to label two or more points to record positions in their own units.

Picker failure shows **Could Not Open the File Picker**. File-read or parse failure shows **Could Not Read That Route**. A successful import then goes through the same **Use This Sample? / Replace** confirmation logic as bundled routes when replacing an existing route.

**Source anchors:** RouteEditor `importGeoJSON` async generator around **1543740–1544255**; `parseGeoJSONPoints` helper module 1813 around **672992–673410**.

### Apparent file-size state-slot defect

The importer also contains a “That File Is Too Large” branch. Its warning text computes a KB display value and refers to the maximum route point count, but the actual comparison is not against an independent byte-limit constant.

The importer checks that `asset.size` is not nullish and compares it with the outer closure state `_closure1_slot24`. The same RouteEditor state slot is initialized with **null**, holds the index of the point whose label prompt is open, and is cleared back to **null** when the prompt is submitted or cancelled:

- Initial component state: `useState(null)`.
- Tapping a point's label editor sets the state to that point's index.
- Label prompt submit/cancel sets the state back to null.
- `importGeoJSON` compares `asset.size > _closure1_slot24`.

JavaScript comparison consequences:

- **Initial null:** a positive `asset.size` compares greater than null (null converts to 0), so any non-empty file with a reported size is sent to the “too large” branch.
- **Selected point index:** a normal GeoJSON byte size is also greater than the small selected point index.
- **After the prompt closes:** the state is null again, so any positive size is still rejected.

Therefore this is not merely a post-label-editor regression: the visible code predicts that a non-empty GeoJSON with a reported positive size is rejected as “too large” from a fresh editor as well. Native APK 1.72 confirms that a provider row with an existing `_size` column whose value is SQL-null yields `DocumentInfo.size = null`, so the JS nullish guard skips the comparison in that case. A provider that omits `_size` entirely is different: the native module calls `Cursor.isNull(-1)` without first checking the column index, so asset construction may fail before the JS importer runs. The native size-population and serialization chain is detailed below. This closure-state reuse is not a meaningful maximum file-size policy. **No independent numeric byte cap was recovered in this path.**

This is a strong static defect candidate because the raw component bytecode initializes state slot 24 from a register explicitly loaded with null, the label-button handler writes the selected index through state setter slot 25, the label submit handler clears it to null, and the importer reads the same captured slot for the size comparison. The native 1.72 implementation confirms that positive provider-reported sizes reach the JS property as a boxed Long value; SQL-null metadata follows a separate skip path. A device fixture should still confirm which picker/provider behavior is observed and whether the generic record bridge represents nullable `size` as JS null or omits it.

### Native DocumentPicker size path

The bundled Android implementation is retained in [the native DocumentPicker trace](DOCUMENT_PICKER_ASSET_SIZE_NATIVE_TRACE_1.72.md) and its source classes under `original-apk-1.72/native-smali/document-picker/cross-package/`:

- `m72.smali#L530-L616` queries the selected content URI through `ContentResolver`, obtains `_size`, calls `Cursor.isNull(index)`, and, for a non-null row value, reads it with `Cursor.getLong` and boxes it using `Long.valueOf`.
- If that `_size` value is SQL-null, the method passes a null `java.lang.Long` into `DocumentInfo` (`DocumentInfo.smali#L87-L128`); `getSize()` returns that reference (`DocumentInfo.smali#L2676-L2684`).
- `k72.smali#L91-L108` registers the `size` field in the DocumentInfo record schema; `k72.smali#L691-L739` maps the property getter to `DocumentInfo.getSize()`. The record bridge therefore reads the nullable value; the shared generic null-to-JavaScript representation is not inferred here.
- Unlike its `last_modified` branch (`m72.smali#L655-L690`), the `_size` path does not compare the column index with `-1` before `Cursor.isNull`. If `_size` is missing entirely, the native path does not convert it to a null size; it passes the missing-column index into the cursor call and can fail before returning an asset.
- When the picker copies the file into cache, `m72.smali#L1265` uses `DocumentInfo.copy$default` to replace the URI while defaulting the other metadata values. The code does not calculate a fresh byte length from the copied cache file. Retained source links: [m72.smali — DocumentPicker query and metadata population](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/original-apk-1.72/native-smali/document-picker/cross-package/smali_classes2/m72.smali#L530-L690), [DocumentInfo.smali — nullable model field and getter](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/original-apk-1.72/native-smali/document-picker/smali_classes2/expo/modules/documentpicker/DocumentInfo.smali#L87-L128), and [k72.smali — record schema and size property bridge](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/original-apk-1.72/native-smali/document-picker/cross-package/smali_classes2/k72.smali#L91-L108). The all-DEX constructor/property callsite index is retained in [DOCUMENT_PICKER_GLOBAL_REFERENCE_INDEX.txt](https://github.com/Niko-Iwamura/sensorlogger/blob/inspect-original-apks/analysis/original-apk-1.72/native-smali/document-picker/DOCUMENT_PICKER_GLOBAL_REFERENCE_INDEX.txt).

This means the route-import candidate has three distinct native cases: positive `_size` reaches the faulty JS comparison; a present-but-SQL-null `_size` skips it; and a missing `_size` column can fail during native asset construction. Do not collapse the latter two into a single “size absent” case.

**Raw HBC proof:**

- RouteEditor function **#22686**, base offset `0x006e0404`: `LoadConstNull` at function-relative `0x012a`; `useState` receives that null at `0x03dc`; returned state is stored in environment slot 24 at `0x03fd`.
- Point-label button closure **#36282**, offset `0x008b9d62`: loads the setter from parent environment slot 25 and selected point index from parent environment slot 0, then calls the setter with the index.
- Label submit closure **#31069**, offset `0x007f9aef`: loads current selection from slot 24 and setter from slot 25, then calls the setter with null.
- Importer generator **#38246**, base offset `0x0090488f`: obtains `asset.size` at function-relative `0x046f`, loads captured slot 24 at `0x0478`, then applies `JGreaterLong` at `0x047c`.

Pseudo-source anchors: RouteEditor initial state around **1542710–1542726**; label button around **1544744–1544756**; label prompt submit/clear around **1543530 onward**; importer around **1543740–1544255**.

## 6. Bundled sample routes

The 1.72 bundle contains **17** sample routes. Their geometry and labels are embedded in the application bundle; selecting a sample does not require the user to import a remote route.

| Sample | Region | Label mode | Intended route |
|---|---|---|---|
| Flam Railway | Norway | Ends in km | Flåm to Myrdal |
| West Highland Line | Scotland | Ends in km | Fort William to Mallaig |
| Bernina Railway | Switzerland | Ends in km | St Moritz to Tirano |
| Settle to Carlisle Line | England | Ends in km | Settle to Carlisle |
| Big Sur Coast Highway | California | Ends in km | Carmel to San Simeon |
| Great Ocean Road | Australia | Ends in km | Torquay to Port Campbell |
| Stelvio Pass | Italy | Ends in km | Bormio to Prato allo Stelvio |
| Alpe d'Huez | France | Numeric | Milepost/turn labels 21 down to 1 |
| Caen Hill Locks | England | Numeric | Labels 21 through 50 |
| Streif | Austria | Named | Mausefalle, Steilhang, Seidlalmsprung, Oberhausberg, Hausbergkante, Hausbergtal |
| Circuit de Monaco | Monte Carlo | Ends in km | One lap |
| Boat Race Course | London | Named | Putney, Craven Cottage, Hammersmith, Chiswick Eyot, Barnes Bridge, Mortlake |
| M4 Chainage | London | Numeric | Chainage labels 0 through 15 |
| Victoria Line | London | Named | Brixton, Stockwell, Vauxhall, Pimlico, Victoria, Green Park, Oxford Circus |
| L Train | New York | Named | 8 Av to Bedford Av and intermediate stops |
| Piccadilly Line | London | Named | Earl's Court, Barons Court, Hammersmith, Acton Town, South Ealing, Northfields, Boston Manor, Osterley, Hounslow East/Central/West, Hatton Cross, Heathrow T2&3, T5 |
| Heathrow 09R/27L | London | None | Southern runway; no point labels |

Sample conversion rules:
- Coordinates are embedded as `[longitude, latitude]` and become point objects with null values initially.
- `labels: "none"` preserves null labels.
- `labels: "ends-km"` assigns 0 to the first point and total route length (km, rounded to two decimals) to the last point.
- An explicit labels array must have the same length as the coordinate array. Null label entries remain null.

The sample chooser offers Random, the named sample routes and Cancel. Random selection excludes the currently selected sample where another sample is available. The prompt says the sample is a rough trace, not a survey, and that it replaces the current route.

**Source anchors:** sample catalog and `sampleToPoints` helper around **1545623–1546900**; sample length helper uses a Haversine sum and returns kilometres.

## 7. Linear-referencing processor and recorded values

The route is consumed by the Location Sensor Zoo processor, which projects each accepted Location fix onto the route.

### Projection model

The processor precomputes:

- route segments between adjacent points;
- per-segment lengths;
- cumulative distance from the route start;
- label values associated with points.

For projection it converts local longitude/latitude differences into approximate metres using latitude-dependent metres-per-degree functions, calculates the dot-product projection fraction along each segment, clamps the fraction to [0, 1], and computes cross-track offset. The best segment is the valid candidate with the smallest cross-track offset.

To avoid jumping arbitrarily to a distant part of a looping route, the search is constrained around the previous along-route position using the configured maximum-speed and offset envelope. The bound is based on `maxSpeed × max(dt, 1 second) + maxOffset`. The processor then uses the cumulative segment lengths to locate the projected along-route distance.

If no valid projection is found, or the nearest cross-track offset exceeds `maxOffset`, the result is null for distance, marker and offset.

### Numeric and named labels

- If every non-null route label is numeric, the output marker is interpolated between adjacent labels using along-route distance.
- If any route label is text, the route becomes categorical: the closest route marker's label is used instead of numeric interpolation.

The resulting fields are appended to Location event values:
- `distance`: along-route distance in metres;
- `marker`: numeric interpolated marker or nearest categorical marker label;
- `offset`: cross-track distance in metres.

The Location processor derives `dt` from event timestamp differences in nanoseconds and clamps it to the supported interval before updating the projection filter. The route marker value is sanitized before it enters the Location record: commas, carriage returns and line feeds are replaced by spaces so the value remains compatible with CSV output.

**Source anchors:** RoutePositionFilter HBC pseudo-source around **669518–669849**; route codec and geometry validation around **670107–670659**; Location route output mapping is also summarized in [the Sensor Zoo pipeline report](SENSOR_ZOO_FILTER_CATALOGUE_AND_CONFIGURATION_1.71_1.72.md).

The processor tuning defaults are recovered in the Location Sensor Zoo settings contract: **Maximum Offset = 50 m** (range 5–500 m, step 5 m) and **Maximum Speed = 90 m/s** (range 1–150 m/s, step 1 m/s). These values define the projection search envelope and maximum accepted cross-track offset; they are not the route point cap or the Location sensor sampling interval. See the Location section of [the Sensor Zoo filter catalogue](SENSOR_ZOO_FILTER_CATALOGUE_AND_CONFIGURATION_1.71_1.72.md).

## 8. Shared route setter and final validation

The shared `setRoutePoints` helper does not persist arbitrary editor state. Before encoding, it enforces:

1. exactly one point is invalid: `Route: a route needs at least two points`;
2. greater than 5,000 points is invalid: `Route: at most 5000 points`;
3. all points at the same coordinate are invalid: `Route: every point is in the same place`;
4. the point labels pass `firstLabelProblem`;
5. Location Sensor Zoo mode must be enabled and not equal to `system`, otherwise: `Route: the Location filter is not switched on`.

On success, it updates the Location Sensor Zoo settings with `zooLocation.Route = encodeRoute(points)`.

The editor's Save handler catches setter errors and presents **Could Not Save the Route** with the corresponding error text. Saving an empty route removes/clears the route value through the encoder's empty-route behavior rather than writing a zero- or one-point polyline.

## 9. Rebuild implications and validation

1. Keep route geometry and labels as separate data structures. Do not reproduce the original 5,000-point or 32-UTF-16-code-unit maxima.
2. Keep the 1,000,000 polyline coordinate encoding scale separate from any collection-size or resource policy.
3. Preserve [longitude, latitude] order at GeoJSON boundaries and named latitude/longitude fields in app models.
4. Preserve route labels as numeric or categorical. If all labels are numeric, interpolate; if any is textual, return the nearest categorical label. Use a safe serializer rather than rejecting text because it contains delimiters or line breaks.
5. Flatten supported MultiLineString inputs without imposing an arbitrary point-count cap. Bound memory by streaming/chunking or actual resource availability, not a copied fixed point quota.
6. Reject unsupported/malformed GeoJSON without replacing the current route. Validate finite coordinates, coordinate domains, supported geometry types, paired-array consistency and the semantic minimum of two distinct points.
7. Treat the apparent GeoJSON file-size closure-slot collision as an original-app bug candidate. Do not copy it into the rebuild and do not infer a maximum file size from it; use resource-aware reads and handle actual memory/storage/provider failures.
8. Keep route editing/import/storage available regardless of Study mode, Location-filter enablement or the original `System` mode restriction; those are app/UI gates, not OS or hardware constraints. Applying a route to live Location processing naturally requires a compatible active local filter, but that must not prevent the user from editing or preserving route data.
9. Preserve the 17 bundled sample routes and their label modes if the sample gallery is retained; they are embedded resources, not remotely downloaded content.
10. Validate projection at route start/end, sharp corners, loops, repeated points, off-route positions, backwards timestamps, long gaps, high speeds, GPS jumps and antimeridian/high-latitude routes. Verify all-null, numeric-only, mixed and categorical labels.
11. Test valid routes larger than 5,000 points and long Unicode labels. Also test malformed geometry, non-finite/out-of-domain coordinates, mismatched paired arrays, one-point and all-identical-coordinate routes; do not assert the original count/label ceilings.
12. Confirm importer behavior on the original app using separate DocumentPicker provider cases: (a) positive `_size` value, (b) `_size` column present with SQL-null, (c) `_size` column absent, and (d) import after selecting a label point. Compare native asset construction, `asset.size` null/omitted behavior, “too large” alert, read/parse behavior and route state.
13. Confirm Save, Undo, Clear, point deletion, list reorder, marker drag, sample replacement and back-discard interactions on the original app.

**Static conclusion:** Route Editor screen/interaction structure, persisted polyline codec, 5,000-point cap, 32-unit label validation, GeoJSON import formats and validation, 17 bundled routes, sample label conversion, route setter invariants, Location linear-referencing projection/output model and tuning defaults (50 m maximum offset / 90 m/s maximum speed) are now documented. Raw HBC plus the native DocumentPicker path predict that any GeoJSON asset with a positive provider-reported `_size` is sent to the “too large” branch because the importer compares against a null-initialized point-selection state slot. A present-but-SQL-null `_size` skips that comparison; an absent `_size` column is not guarded before `Cursor.isNull` and may fail native asset construction. Provider behavior and visible alerts still need device confirmation. Map/GPS behavior, import interactions and projection output fixtures remain runtime-open.
