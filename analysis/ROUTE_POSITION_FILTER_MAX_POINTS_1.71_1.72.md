# Route Position Filter: MAX_POINTS and route-length enforcement — Sensor Logger 1.71 / 1.72

**Status:** the route point cap is recovered from both Hermes bundles. The public Route utility exports MAX_POINTS = 5000; the same cap is enforced by GeoJSON import, the shared route setter, and both map-editor point-add paths.

**Primary evidence**
- 1.71 HBC function table: analysis/original-apk-1.71/hbc-file-parser.txt.
- 1.72 HBC function table: analysis/original-apk-1.72/hbc-file-parser-1.72.txt.
- 1.72 reconstructed Hermes pseudo-source: full generated pseudo-source retained in the 1.72 inspection artifact and the relevant route module window inspected from that source.
- 1.71/1.72 Sensor Zoo contract and route implementation notes: analysis/SENSOR_ZOO_FILTER_CATALOGUE_AND_CONFIGURATION_1.71_1.72.md.

> Hermes numeric labels are reconstructed pseudo-source positions, not original JS source lines or raw HBC byte offsets. Pseudocode below describes reconstructed behaviour, not recovered source.

## 1. Constant recovered

The Route utility module initializes two adjacent numeric constants:

~~~javascript
const POLYLINE_COORDINATE_SCALE = 1_000_000;
const MAX_POINTS = 5_000;
~~~

The module exposes MAX_POINTS through a getter. This is not a guessed value from a UI message; it is the numeric literal stored into the closure environment backing the exported property.

The 1_000_000 value is the coordinate scale used by the encoded-polyline implementation. It is not the point cap. The separate 5_000 value backs MAX_POINTS.

### Version evidence

The HBC function table retains the same Route Position Filter and route-helper function sizes in both versions, with shifted function IDs and offsets:

| Function | 1.71 ID / size | 1.72 ID / size |
|---|---:|---:|
| RoutePositionFilter | #15274 / 730 B | #15281 / 730 B |
| encodeRoute | #15280 / 81 B | #15287 / 81 B |
| decodeRoutePoints | #15281 / 457 B | #15288 / 457 B |
| routeToGeoJSON | #15282 / 132 B | #15289 / 132 B |
| isPlace | #15283 / 69 B | #15290 / 69 B |
| routeProblem | #15284 / 533 B | #15291 / 533 B |
| parseGeoJSONPoints | #15331 / 496 B | #15338 / 496 B |
| setRoutePoints | #15336 / 330 B | #15343 / 330 B |

The 1.71 route-module initializer stores 1_000_000 and 5_000; the 1.72 initializer has the same two values. The exported MAX_POINTS getter and the route parser/setter function sizes are unchanged. Function IDs and byte offsets move between bundles, but the inspected route contract does not.

## 2. Enforcement sites

### GeoJSON import

The parseGeoJSONPoints helper accepts GeoJSON containing:
- a LineString;
- a MultiLineString (flattened into one point sequence);
- or point features, which are mapped to their coordinates.

After extracting the coordinate sequence, it compares coordinates.length to MAX_POINTS. If the count is greater than 5,000, it throws an error whose message includes both the imported point count and the maximum:

~~~text
That route has <count> points; the most a route holds is 5000. Simplify it and try again.
~~~

This is a strict greater-than comparison:
- 5,000 coordinates pass this cap check;
- 5,001 coordinates fail it.

The parser then maps valid coordinate pairs into route point objects and validates their coordinates/labels through the route utility helpers. The cap is applied to the flattened final coordinate list, not independently to each component of a MultiLineString.

### Shared route setter

The setRoutePoints(recordingState, update, points) helper independently checks the incoming points.length. If the length exceeds 5,000, it throws an error with the message:

~~~text
Route: at most 5000 points
~~~

For a permitted length, it proceeds to the remaining validation:
- a one-point/place input is handled separately;
- a route with all points at the same coordinate is rejected;
- the Location filter must be enabled;
- accepted points are encoded and stored in the zooLocation.Route state.

This means the route cap is not enforced only at import time. The shared setter also prevents an oversized route from being stored through the settings/editor path.

### Map-editor point addition

The route editor's addPoint handler checks the current point count before appending. If the current count is already greater than or equal to 5,000, it does not append another point and shows:

- title: Maximum Points Reached;
- message: A route holds at most 5000 points, far more than the projection needs to follow it accurately.

The map-press handler performs the same currentPoints.length >= MAX_POINTS guard before attempting to add a coordinate. This is a UI guard; the shared setter and GeoJSON parser have their own independent caps.

## 3. Behavioural pseudocode

~~~javascript
const POLYLINE_COORDINATE_SCALE = 1_000_000;
const MAX_POINTS = 5_000;

function parseGeoJSONPoints(jsonText) {
  const geojson = JSON.parse(jsonText);
  const feature = findLineStringOrMultiLineStringFeature(geojson);

  let coordinates;
  if (feature.geometry.type === "LineString") {
    coordinates = feature.geometry.coordinates;
  } else if (feature.geometry.type === "MultiLineString") {
    coordinates = feature.geometry.coordinates.flat();
  } else {
    coordinates = extractPointFeatureCoordinates(geojson);
  }

  if (coordinates.length > MAX_POINTS) {
    throw new Error(
      "That route has " + coordinates.length +
      " points; the most a route holds is " + MAX_POINTS +
      ". Simplify it and try again."
    );
  }

  return coordinates.map(toValidatedRoutePoint);
}

function setRoutePoints(state, update, points) {
  if (points.length > MAX_POINTS) {
    throw new Error("Route: at most " + MAX_POINTS + " points");
  }

  validatePlaceOrRoute(points);
  validateLocationFilterEnabled(state);
  update({
    zooLocation: {
      Route: encodeRoute(points)
    }
  });
}

function addPoint(currentPoints, point) {
  if (currentPoints.length >= MAX_POINTS) {
    showAlert(
      "Maximum Points Reached",
      "A route holds at most " + MAX_POINTS +
      " points, far more than the projection needs to follow it accurately."
    );
    return;
  }

  appendPoint(point);
}
~~~

This is a readable contract reconstruction. It omits secondary validation and state-copy details that are documented in the Sensor Zoo report.

## 4. Native rebuild contract

For strict parity:
- expose a shared route limit of exactly 5,000 points;
- count the flattened coordinate list when importing MultiLineString data;
- reject 5,001 or more imported/setter points, while allowing exactly 5,000 through the cap predicate;
- guard map/editor additions when the existing list has 5,000 points;
- preserve the distinct user-facing error messages for GeoJSON import, shared route setter and map-editor overflow;
- keep the 1,000,000 polyline coordinate scale separate from MAX_POINTS.

A native implementation may centralize the numeric constant to prevent inconsistent limits, but the three observable error/alert paths should remain distinct if exact UI parity is required.

## 5. Remaining fixtures

The static cap and enforcement sites are recovered. Runtime fixtures remain useful to verify:
- exactly 5,000 versus 5,001 points in GeoJSON LineString;
- MultiLineString whose individual segments are each below 5,000 but whose flattened total exceeds it;
- exactly 5,000 versus 5,001 points passed to the shared setter;
- map-editor additions at 4,999 and 5,000 current points;
- imported Point features and mixed geometry collections;
- route state persistence after each rejected input.

No original-app route-import/editor fixture was run during this static pass.
