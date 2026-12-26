# Sensor Logger Android 1.72 — Map Selector and Rule Engine geofence contract

**Target:** original Android 1.72 only  
**Branch:** inspect-original-apks  
**Evidence:** Hermes v99 HBC pseudo-source and raw HBC disassembly for the 1.72 bundle.  
**Evidence class:** static component/evaluator reconstruction. No map interaction, live geocoding, GPS accuracy or geofence runtime fixture was performed.

## 1. Result

The Map Selector is a local Rule Engine editor for circle and polygon geofences. Its route data is returned to the calling rule-condition editor through an onChange callback when the screen is removed normally. The Rule Engine then evaluates the location condition using:

- Haversine distance for circles, using Earth radius **6,371,000 m** and a kilometre-valued saved radius;
- an even-odd ray-casting point-in-polygon calculation for polygon vertices;
- a per-source Location cache freshness threshold of **30 seconds**;
- explicit inside / outside comparisons.

The map preview and rule evaluator do not use identical geometry calculations: the circle drawn on the map is an approximate 64-vertex polygon, while the actual rule test uses Haversine distance. That is a UI approximation, not the evaluator's distance model.

## 2. Route and rule-condition wiring

- Root stack route: Map Selector, registered in the App stack at HBC **222219 onward**.
- Component module: **3040**, factory HBC function **#3047**.
- Component: MapSelectorScreen, HBC function **#21813**, raw bytecode offset 0x006c0581, 3,347 bytes.
- The Rule Condition editor navigates to Map Selector when the selected condition field has map type. It passes the existing onChange callback plus longitude, latitude, radius and polygon values (HBC **1524018–1524036**).

The geofence condition template is:

~~~javascript
{
  type: "geofence",
  operator: null,
  longitude: null,
  latitude: null,
  radius: null
}
~~~

The polygon field is optional and is added when a polygon shape is selected. HBC condition-template declaration: **1471515–1471541**.

## 3. Initial Map Selector state

The screen derives the initial shape from route params:

- Polygon mode is selected only when params.polygon is non-null and has at least one vertex.
- In polygon mode, initial map centre is the arithmetic mean of the vertices' longitude and latitude values. This is a simple average, not a geographic centroid.
- In circle mode, initial centre comes from params.longitude and params.latitude; falsey values fall back to London: longitude **−0.1278**, latitude **51.5074**.
- Circle radius uses params.radius when truthy; otherwise it defaults to **0.5 km**.
- Map type starts as standard.
- Shape starts as circle unless a non-empty polygon was supplied.
- Polygon vertices start from the supplied array, or an empty array in circle mode.

**Source anchors:** component state initialization HBC **1472706–1473134**; initial longitude/latitude fallback is visible around **1472798–1472860**; raw component function #21813 at offset 0x006c0581.

### Zero-coordinate default quirk

The circle centre initializer uses a truthiness test, not a nullish-presence test. A legitimate longitude of **0** is replaced with −0.1278, and a legitimate latitude of **0** is replaced with 51.5074. The geocoder's explicit coordinate parser accepts zero values; the defect is in loading an existing circle condition into the editor, not in parsing a valid coordinate string. Polygon centre calculation does not use this falsey fallback.

Similarly, a stored radius of numeric zero is treated as absent and displayed as **0.5 km**. The editor's minimum supported circle radius is **0.01 km**, so zero is not a valid normal UI-selected radius; this matters mainly for imported/malformed conditions.

## 4. Search Location behavior

The prompt is titled **Search Location** and asks for coordinates or an address. The search handler trims the input and tries a coordinate expression first:

~~~regex
^(-?\d+\.?\d*)\s*,\s*(-?\d+\.?\d*)$
~~~

The two captured values are interpreted as **latitude, longitude**, in that order. The handler parses both as floating-point values and accepts them only when:

- latitude is between **−90 and +90**, inclusive;
- longitude is between **−180 and +180**, inclusive.

A valid coordinate pair is applied directly; no geocoding request is required. The map is animated to the coordinate with latitude/longitude deltas **0.02**.

If the input is not a valid coordinate pair, the handler obtains foreground Location permission and uses Expo Location geocodeAsync(query). If permission is not granted, it requests it and checks the resulting status. A granted result with no geocoding matches displays:

- Alert title: **Not Found**
- Message: **Could not find a location for that search.**

If Location permission is denied, the prompt is:

- Alert title: **Permission Required**
- Message: **Location permission is required to search for places.**

Search/geocoding exceptions are logged with the prefix **Geocoding error:** and lead to the Not Found alert. The first result is used; its latitude/longitude update the centre and animate the map to the same **0.02 × 0.02** region.

**Source anchors:** handleSearch HBC **1473135–1473510**; inner async generator **#38166** at raw bytecode offset 0x009018b2, length 1,156 bytes.

## 5. Circle editor

Circle mode shows the map-centre marker and a radius editor.

- Radius is expressed in **kilometres**.
- Minus button subtracts **0.01 km**, clamped to **0.01 km**.
- Plus button adds **0.01 km**, clamped to **10 km**.
- Slider minimum is **0.01 km**; maximum is **10 km**.
- The value is rendered with toPrecision(3) followed by km.
- Slider onValueChange calls the radius setter no more frequently than once every **100 ms**. onSlidingComplete commits the final slider value.
- Map region changes update centre longitude/latitude only in Circle mode.
- Circle mode exposes a search icon in the navigation header; Polygon mode removes it.

The circle preview is rendered as a 64-vertex Polygon approximation. For each bearing angle, it uses approximate kilometres per degree:

- longitude scale: 111.32 × cos(latitude) km/degree;
- latitude scale: 110.574 km/degree.

The preview closes the ring and fills it with a translucent overlay. The rule evaluator does **not** use these 64 preview vertices; it calculates the distance directly using Haversine.

**Source anchors:** Circle/Polygon segmented control and radius controls HBC **1473800–1474100**; slider throttling around **1473927–1473990**; map preview generation around **1474267–1474300**.

## 6. Polygon editor

Polygon mode provides map tap-to-add, draggable markers, Undo and Clear.

### Add vertices

- A MapView press reads nativeEvent.coordinate and appends {latitude, longitude} to the polygon array.
- The app stops appending when the current vertex count is **100**; it does not truncate earlier vertices.
- Tapping a vertex marker sets a ref flag. The next MapView press clears this flag and does not add a new point. This prevents a marker tap from also being interpreted as an add-vertex map tap.
- The map overlay draws the polygon as a filled/stroked shape once the relevant points are available.

### Move vertices

Each vertex renders as a draggable MapView Marker. Its onDragEnd callback reads the final native coordinate, copies the existing polygon array and replaces the vertex at the marker's index with the new {latitude, longitude} object, then passes the new array to the polygon state setter.

There is also a separately named handleVertexDrag closure (**#30517**) whose raw HBC function body is **zero bytes**. Do **not** mistake that helper alone for proof that dragging is unimplemented: the actual Marker onDragEnd callback (**#36034**, raw offset 0x008b2597, 92 bytes) performs the array-copy and indexed replacement itself. The callback has a JmpTypeOfIs guard on the helper reference followed by a “Trying to call a non-function” error path; the decompiler renders the type comparison confusingly. The raw body nevertheless shows the actual polygon state update after the guard. Whether the guard succeeds in the original Hermes runtime is a narrow validation item, not a reason to assert the feature is broken from the empty helper alone.

### Undo and Clear

- **Undo** removes the final vertex with slice(0, -1); it is disabled when the polygon is empty.
- **Clear** replaces the polygon with an empty array; it is disabled when the polygon is empty.
- The Undo/Clear controls are available in Polygon mode.

**Source anchors:** handleMapPress **#30516**, raw offset 0x007ee69b, 101 bytes; vertex-marker onDragEnd **#36034**, offset 0x008b2597; helper handleVertexDrag **#30517**, offset 0x0050938f, zero-byte body; Undo/Clear controls HBC **1474117–1474266**.

### Shape switching and incomplete polygons

The segmented selector has **Circle** and **Polygon**:

- Switching to Polygon changes the selected shape directly.
- Switching from Polygon to Circle while at least one vertex exists shows **Discard Polygon?** with **Cancel** and destructive **Discard** choices.
- Discard clears all polygon vertices and then selects Circle.
- Selecting Circle when there are no vertices does not show the confirmation.
- The screen regards a Polygon with fewer than **3 vertices** as incomplete.
- usePreventBackIfChanges is called with title **Incomplete Polygon** and message **A polygon requires at least 3 vertices. Discard and go back?**

**Source anchors:** shape-selector handler HBC **1473800–1473880**; incomplete-polygon guard and back-prevention hook **1473511–1473650**.

## 7. Map type and offline state

The map-type segmented control offers:

- **Standard** → standard
- **Satellite** → satellite

The MapView receives the current map type and initial centre. If the map view cannot be rendered, the fallback ZeroState says:

- Title: **Location**
- Subtitle: **Loading map, internet connection required.**

This map editor therefore depends on an online map tile provider for its visual backdrop, even though a valid circle coordinate can be typed and retained without geocoding.

**Source anchors:** map-type selector HBC **1474100–1474170**; MapView props and null-view fallback **1474170–1474266**.

## 8. Save/return contract

A beforeRemove listener saves the current shape through the route's onChange callback:

- If the navigation action is RESET, it returns without calling onChange.
- If the polygon is incomplete, it returns without calling onChange; the incomplete-polygon back-prevention hook is responsible for preventing accidental loss.
- If the selected shape is Circle, it calls onChange({longitude, latitude, radius}).
- If the selected shape is Polygon, it calls onChange({polygon}).

The Rule Condition editor receives that object and stores circle fields or polygon vertices for the geofence condition. It does not merge both geometries: the chosen shape determines which geometry fields are returned.

**Source anchors:** beforeRemove listener HBC **1473577–1473650**; rule condition editor navigation **1524018–1524036**.

## 9. Rule Engine geofence evaluator

The Rule Engine condition evaluator is the callback nested inside evaluateRules (HBC **1469145 onward**), at inner function **#36018**. Its raw HBC function is 3,427 bytes at offset 0x008b0f04. It reads the latest Location source from the engine's per-source cache.

### Location freshness gate

Before geometry is evaluated:

- Missing/null cached location causes the condition to fail.
- If receivedAt is older than the current engine time minus **30,000,000,000** timestamp units (30 seconds in the engine's nanosecond time basis), the condition fails.
- The rule engine does not reuse an old Location fix for an outside result. Stale or missing Location means neither inside nor outside is satisfied.

This matches the global Rule Engine help description: latest values are cached up to 30 seconds.

### Circle: Haversine distance

For a circle condition, the evaluator reads latest location.values.latitude/longitude and the condition's latitude, longitude and radius.

It converts coordinate differences to radians and calculates:

\[
a = \sin^2(\Delta\varphi/2) +
\cos(\varphi_1)\cos(\varphi_2)\sin^2(\Delta\lambda/2)
\]

\[
d = 2R\operatorname{atan2}(\sqrt a,\sqrt{1-a})
\]

with \(R = 6{,}371{,}000\) metres.

The saved radius is in kilometres and is multiplied by **1,000** before comparison. The shared isOperatorMet helper implements:

- inside: distance **≤** radius;
- outside: distance **>** radius.

The boundary is therefore inclusive for Inside and exclusive for Outside. Equal-to-radius belongs to Inside.

**HBC anchors:** geofence freshness, circle and polygon branches in evaluator #36018 at **1469596–1469764**; Earth radius literal **6,371,000** and radius × **1,000** at **1469669–1469675**; operator helper #21772 at raw offset 0x006bfa2a, with Inside/Outside comparison cases at bytecode offsets 0x00a8–0x00b2.

### Polygon: even-odd ray casting

When condition.polygon is truthy, the evaluator takes the polygon branch instead of reading the circle centre/radius.

- It first checks Array.isArray(polygon).
- The array must contain at least **3** vertices to produce an Inside match.
- It iterates each edge using the current vertex and the previous vertex (wrapping the first vertex to the final one).
- If the test point's latitude lies on different sides of the two edge latitudes, it calculates the edge's longitude intersection at that latitude.
- If the test point longitude is left of that intersection, it toggles the inside flag.
- The final Boolean is the even-odd ray-casting result.

For an array of fewer than three vertices or a non-array truthy polygon, the initialized inside flag remains false. The operator then maps:

- inside → false;
- outside → true.

This creates a malformed-data edge case: a fresh Location fix plus a truthy but invalid/short polygon can satisfy an Outside condition. The Map Selector prevents ordinary users from returning a polygon with fewer than three vertices, but imported or otherwise malformed rule data can still reach the evaluator.

**HBC anchors:** polygon array/length validation and ray-casting loop **1469602–1469764**; inside/outside inversion in the same evaluator branch.

### Rule logs

When a geofence condition passes and Rules Logging is enabled, the evaluator writes a rules event into the recording:

- Circle log includes the calculated distance in kilometres and selected radius.
- Polygon log identifies the condition as a polygon and includes the number of vertices.

The logging formatter is generate_sentence, helper #21780 (HBC **1470568 onward**).

## 10. Rebuild contract and validation

1. Preserve circle radius units in the UI/state as kilometres, but use metres internally for the Haversine comparison.
2. Keep the map-preview circle approximation separate from the evaluator's Haversine calculation.
3. Preserve the 30-second Location-cache freshness check; stale values must not accidentally satisfy Outside.
4. Use the same even-odd polygon containment rule and decide explicitly how to handle malformed polygons. A safer rebuild should reject invalid polygons before evaluation rather than letting an invalid polygon satisfy Outside.
5. Preserve the three-vertex minimum and 100-vertex UI cap, unless the rebuild deliberately changes those limits.
6. Fix the circle-centre falsey default so a valid coordinate of zero is not replaced by London. Record this as an original-app defect, not as intended geofence behavior.
7. Keep the RESET navigation behavior and incomplete-polygon save guard explicit; decide whether rebuild navigation should persist drafts on reset.
8. Test dragging, tap-to-add, selection/tap suppression, Undo, Clear, 100-vertex cap, Circle/Polygon discard prompt, coordinate/address search, permission denial, geocoder error, map offline, save on back, RESET navigation, circle boundary equality, antimeridian, polar latitudes, polygon edges/vertices and malformed polygon data.
9. Confirm the marker onDragEnd type guard on a live Hermes runtime; the empty helper #30517 should not be treated as evidence that the actual callback does nothing, because #36034 contains the direct indexed polygon update.

**Static conclusion:** Map Selector route wiring, initialization, search input/permission/geocoding, circle radius/preview, polygon editing controls, save/return callback, Haversine and ray-cast geofence evaluation, 30-second cache gate, inside/outside boundaries and logging are now traced. Runtime map rendering, geocoding, marker dragging, location quality and boundary fixtures remain open.
