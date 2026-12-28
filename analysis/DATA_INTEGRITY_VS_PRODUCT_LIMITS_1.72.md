# Data-integrity validation versus original-app product limits — 1.72

**Date:** 2026-12-29  
**Original target:** Sensor Logger Android 1.72 only  
**Evidence branch:** `inspect-original-apks`  
**Purpose:** define what validation the local rebuild must retain, what arbitrary app/UI limits it must deliberately discard, and how to handle real Android, filesystem, memory and serialization constraints.

## Executive rule

**Validate the data and the operation; do not cap the user's data just because the original UI did.**

The rebuild must preserve valid recording/export data, reject malformed structures that cannot be interpreted safely, keep internal namespaces from colliding, and surface actual Android/API/filesystem failures. It must not reproduce arbitrary app-side maxima for point counts, tag lengths, rule counts, conditions/actions, output rows, sampling ranges, route sizes, preset selections, or per-source buffer quotas.

A bounded implementation may still need resource management. Use backpressure, spill-to-disk, streaming conversion, cancellation and explicit failure state according to available memory/storage and actual API behavior—not a fixed copied application quota or a permanent silent drop state.

This report is a policy and source-evidence audit, not a claim that the rebuild has implemented these rules or that any runtime fixture was run.

## 1. Keep: integrity, validity and platform/API constraints

These are not product-plan restrictions. They protect the correctness of stored data or reflect an actual platform/format contract.

| Area | Keep this validation/behavior | Why |
|---|---|---|
| Recording lifecycle | One owner for each writer; serialized event/checkpoint/stop boundaries; await flush/close; retain write errors; do not report a complete recording after failed finalization | Prevents rows being lost, writers leaking and catalogue state claiming more than was persisted. See P0-A/P0-B/P0-D reports. |
| File operations | Check open/write/flush/close/move results; handle ENOSPC, EACCES, missing source and failed rename; never silently convert an I/O failure to success | Actual filesystem outcomes must determine whether data is complete. |
| Session paths | Keep output inside the selected recording/export root; normalize provider/URI paths; do not allow traversal or collision to replace another session's data | Path containment and identity are integrity/security concerns, not a maximum-path-length product rule. |
| CSV and metadata | Use a quote-aware CSV encoder/parser or a documented compatible codec; preserve headers, column identity, Unicode, commas, quotes and line breaks; validate row/schema shape without silently dropping valid fields | The original's literal-comma parsing is a compatibility defect, not a reason to reject otherwise valid text. |
| Recovery | Surface incomplete/orphan files as recovered/unverified; distinguish “found” from “validated” and “complete”; do not append/resume a writer unless explicit recovery semantics are designed | A file's existence or Metadata.csv presence does not establish row integrity. See P0-C. |
| Metadata/manifest | Preserve field identity and schema; write snapshots atomically where possible; await and report write failures; generate row/byte inventories only after producers/writers have stopped | Prevents a manifest or metadata snapshot from describing a moving target. |
| GeoJSON/route structure | Parse valid JSON and supported GeoJSON structures; require finite coordinate numbers in valid longitude/latitude domains; preserve geometry order; require a usable line geometry (at least two distinct points); check point/value/label array alignment where those arrays are paired | These are structural/geometric validity conditions, not arbitrary maximum counts. Preserve the current route if import/validation fails. Do not gate editing/storage on Study mode or the original Location-filter/System-mode UI state. |
| Rule objects | Validate that each persisted rule is structurally valid and uses supported condition/action types with typed, representable fields; reject corrupt/unknown structures with diagnostics | Prevents execution of malformed automation objects. It does not require limiting the number of rules/conditions/actions. |
| Tags/system metadata | Trim/normalize according to an explicit policy; reject empty identifiers and prevent collision with reserved internal tag namespaces where those names have defined system meaning; serialize arbitrary valid Unicode safely | Namespace integrity is separate from maximum string length. Do not copy the broken length guard or invent a 20-character cap. |
| Numeric/time values | Require finite numbers where arithmetic is performed; reject NaN/infinity, impossible coordinates, non-positive divisors/periods and values that cannot be represented by the underlying API or timer | This prevents invalid math, not broad user-input ceilings. |
| Hardware/permissions | Check actual sensor availability, accepted sampling behavior, runtime permissions, location-provider state, camera/microphone support, Bluetooth adapter/GATT state and lock-level support | These are genuine Android device/API constraints. |
| Memory/storage | Bound memory according to actual available resources; apply backpressure or spool; handle actual storage exhaustion and cancellation; expose data loss/failure explicitly | Resource limits are real, but a copied fixed app quota is not required. |
| Export formats | Respect actual format and library schema constraints; preserve unsupported Parquet input as CSV or report conversion failure; never truncate rows silently | Data must remain inspectable even when a particular serializer cannot represent it. |

### Route validity is not a route-size quota

A route with fewer than two distinct points cannot describe a line. Non-finite or out-of-domain coordinates cannot be used safely for geospatial calculations. These are semantic invariants.

By contrast, the original's 5,000-point ceiling and 32 UTF-16-code-unit label ceiling are application maxima. The rebuild should accept larger valid routes/labels and let real memory, storage, GeoJSON, map-renderer or platform constraints determine when an operation must be rejected or split. The original importer's apparent `asset.size > selectedLabelIndex` state-slot collision is not a valid byte-size policy and must not be copied.

## 2. Discard: arbitrary product/UI limits and fixed quotas

These values are preserved in the reverse-engineering reports as source observations. They are **not** rebuild requirements.

| Original 1.72 observation | Rebuild decision |
|---|---|
| Route utility `MAX_POINTS = 5,000`, repeated in parser/setter/map-add UI | Do not enforce a fixed 5,000-point cap. Validate geometry and use memory/storage/rendering-aware handling. |
| Route label maximum of 32 JavaScript UTF-16 code units | Do not impose a character-count cap. Preserve Unicode and serialize safely. |
| GeoJSON “too large” importer branch comparing positive `asset.size` against a null-initialized point-selection state slot | Do not reproduce. It is not a genuine size check; use actual available resources and parse/read errors. |
| Tags/Rule Engine `MAX_TAG_LENGTH` export resolves to the i18n module namespace object, not a number | Do not reproduce the broken guard and do not infer 19/20 from localized copy. Do not invent a numeric replacement cap. |
| Rule editor max 100 rules, 50 conditions per rule, 50 actions per rule | Do not enforce count ceilings. Validate individual rule structure and manage resource use. |
| Rule Engine Default/Unrestricted notification and sound rate ceilings | Do not reproduce product-level throttles/plan tiers. The OS notification and audio APIs can still deny or fail. |
| Geofence UI radius range and polygon vertex cap | Do not copy arbitrary UI min/max or a fixed polygon-vertex ceiling. Validate finite geometry and actual map/geolocation semantics. |
| Study-mode/read-only editors and feature-availability controls | Do not copy Study/account/premium read-only gates into local editing or local feature availability. |
| Settings UI min/max sensor periods and audio-indicator 1–86,400 second range | Do not copy these UI ceilings. Require positive/finite/representable values and honor actual sensor/provider/timer capabilities. |
| Bluetooth sensor-count, “all Bluetooth sensors” or paid feature gates | Do not implement; enumerate available hardware/peripherals and handle real permission/adapter/GATT failures. |
| Original 50 MiB pending string per source, followed by permanent per-source data drop | Do not copy the 50 MiB threshold or permanent drop flag. Implement resource-aware buffering/backpressure/spooling. If the device truly cannot keep up or storage is exhausted, produce an explicit incomplete/error result rather than silently dropping a source forever. |
| XLSX wrapper's 10,000-line-per-sheet early stop | Do not truncate at 10,000 lines. Stream or chunk as appropriate and honor genuine XLSX/library constraints; surface failure rather than silently omit the tail. |
| Original `AGGREGATION_OPTION` naming preset rejection for non-Combined-CSV output | Do not block the user's naming choice. Use a deterministic non-blocking token rendering when an exporter has no aggregation argument. |
| Subscription/Pro/Ultimate gates, preset restrictions, premium formats, recording quotas and study/account-plan rules | Excluded outright. All supported local features remain available. |

## 3. Specific source evidence

### Recording writer and buffer

The original 1.72 writer has a reconstructed 52,428,800-byte (50 MiB) pending-buffer threshold. Once reached/exceeded, that source sets a drop flag and discards subsequent rows for the rest of the recording while other sources continue. This describes original behavior; it is not the rebuild policy.

The rebuild must avoid unbounded memory growth, but a fixed 50 MiB permanent-drop rule is not an acceptable substitute for resource management. Prefer a single recording coordinator, a bounded queue sized/adapted to actual memory, prompt write/flush, disk-backed staging where appropriate, and explicit backpressure or recording failure with diagnostics. Never claim a complete recording after silently dropping source rows.

**Evidence:** [RECORDING_FILE_WRITER_PERSISTENCE_1.71_1.72.md](RECORDING_FILE_WRITER_PERSISTENCE_1.71_1.72.md), [STREAM_OPEN_READINESS_AND_FAILURE_1.72.md](STREAM_OPEN_READINESS_AND_FAILURE_1.72.md), [P0-A writer cleanup/serialization audit](P0A_REBUILD_WRITER_CLEANUP_AND_SERIALIZATION_AUDIT_2026-12-29.md).

### Route, GeoJSON and labels

The original source defines MAX_POINTS=5,000 and a 32-code-unit label maximum. The line/route structure still needs a meaningful geometry: a valid imported line must have enough distinct finite points, supported geometry types and consistent paired values/labels. There is no reason to reject a valid larger geometry merely because it exceeds the original app's count ceiling.

The GeoJSON “too large” branch is especially important: raw HBC indicates it compares `asset.size` with a state slot initialized to null and later used for selected label-point index. It is not a trustworthy byte-limit implementation. The rebuild must use a real resource check or no arbitrary file cap.

**Evidence:** [ROUTE_EDITOR_AND_LINEAR_REFERENCING_1.72.md](ROUTE_EDITOR_AND_LINEAR_REFERENCING_1.72.md), [ROUTE_POSITION_FILTER_MAX_POINTS_1.71_1.72.md](ROUTE_POSITION_FILTER_MAX_POINTS_1.71_1.72.md).

### Tags and Rule Engine

The original shared `MAX_TAG_LENGTH` getter resolves to module 1319, the i18n namespace object. JavaScript coercion makes the `input.length > MAX_TAG_LENGTH` check ineffective. The intended numeric boundary is not established by code; English/Japanese translations are not a specification. Do not add a maximum string length. Retain non-empty/reserved-namespace semantics where they protect the internal tag model, but accept arbitrary text and encode it safely.

Likewise, the Rules Editor's 100/50/50 counts and the Rule Engine's plan/rate ceilings are original UI/business limits. Validate the structure and execution types without hard-coded count restrictions.

**Evidence:** [TAGS_SCREEN_AND_RECORDING_TAG_SEMANTICS_1.72.md](TAGS_SCREEN_AND_RECORDING_TAG_SEMANTICS_1.72.md), [RULE_ENGINE_RUNTIME_AND_UI_1.72.md](RULE_ENGINE_RUNTIME_AND_UI_1.72.md).

### Export and serialization

The 1.72 XLSX wrapper stops reading a sheet once 10,000 CSV lines have been collected, including the header. This is a fixed JavaScript wrapper cap, not an inherent worksheet row limit. Do not truncate export data at that number.

Several original export routes split CSV text on literal commas and do not implement quote-aware parsing. This can corrupt valid data containing quoted commas, quotes or embedded line breaks. The rebuild should use a correct CSV parser/encoder (or a strictly documented compatibility codec), not reject those cells because the original parser was simplistic.

The original 1.5× free-space preflight is a heuristic rather than a reservation. The rebuild should estimate storage reasonably, but still handle actual ENOSPC/errors at every write and final move.

**Evidence:** [XLSX_EXPORT_SHEETSJS_1.71_1.72.md](XLSX_EXPORT_SHEETSJS_1.71_1.72.md), [EXPORT_FORMAT_MATRIX_1.71_1.72.md](EXPORT_FORMAT_MATRIX_1.71_1.72.md), [EXPORT_PREFERENCES_AND_HANDOFF_1.72.md](EXPORT_PREFERENCES_AND_HANDOFF_1.72.md).

## 4. Validation matrix for the rebuild

| Test family | Accept/reject rule |
|---|---|
| Route geometry | Accept valid routes above 5,000 points; reject malformed GeoJSON, non-finite/out-of-domain coordinates, a line with fewer than two distinct points or inconsistent paired arrays. |
| Route/tag text | Accept long Unicode, commas, quotes and line breaks; preserve round-trip through persistence/export. Reject only empty/invalid identifiers or an actual reserved system namespace collision. |
| Rule collections | Accept more than 100 rules and more than 50 conditions/actions when resources permit; reject malformed objects, unsupported action/condition schemas and unrepresentable fields. |
| Recording buffers | Exercise slow storage and large streams beyond 50 MiB without source-local permanent silent drop. Verify backpressure/spooling or explicit incomplete failure and preserve all accepted events. |
| CSV serialization | Round-trip commas, double quotes, CR/LF, Unicode, empty/null values, headers and uneven rows through parser/writer. Do not silently drop extra columns or truncate lines. |
| XLSX export | Export more than 10,000 lines in a sheet; verify no wrapper-imposed truncation, stable sheet names and output readability; fail explicitly at actual library/format/resource limits. |
| Parquet export | Verify typed schema, precision exceptions, malformed/unsupported CSV fallback and media preservation; no arbitrary per-file or row quota. |
| Sensor/timer input | Reject NaN, infinity, non-positive or API-unrepresentable periods; test actual device/provider acceptance beyond original UI slider ranges. |
| Filesystem | Inject permission denial, ENOSPC, short/partial write, close/move/rename failure; preserve partial evidence and report incomplete status. |
| Path safety | Confirm all generated/resolved paths stay inside the intended app/export root except explicit user-selected destinations. Test separator, traversal and URI cases. |

These cases have not been executed during this static audit. They are acceptance criteria for implementation and later host/device testing.

## 5. Policy for future static findings

Every recovered limit must be classified before it is carried into Kotlin:

1. **Schema/semantic invariant** — required to interpret the data correctly (keep).
2. **Platform/API/format constraint** — imposed by Android, hardware, a filesystem or a file-format specification (honor and report).
3. **Resource protection** — needed to keep the process within real memory/storage/throughput constraints (implement adaptively and fail explicitly; do not copy arbitrary fixed product thresholds).
4. **Product/UI restriction** — count caps, max lengths, preset lists, subscription gates, fixed UI sliders and naming-format rejection (discard).
5. **Original bug/decompiler ambiguity** — do not reproduce; resolve or document uncertainty.

Do not infer a required numeric limit from translated strings, UI sliders, marketing copy, a source bug or a coincidentally shared state slot.

**Static conclusion:** the local rebuild needs correctness validation and resource-aware behavior, not the original app's count/length/truncation restrictions. All source limits remain useful forensic observations but are not automatically implementation contracts.
