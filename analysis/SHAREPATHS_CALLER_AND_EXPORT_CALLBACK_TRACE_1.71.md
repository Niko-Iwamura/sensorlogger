# sharePaths caller and export callback trace — Sensor Logger 1.71

**Status:** static caller and callback role resolved. The UTC filename producer is closed in [EXPORT_UTC_TOKEN_PRODUCER_AND_WORKER_TRACE_1.71.md](EXPORT_UTC_TOKEN_PRODUCER_AND_WORKER_TRACE_1.71.md). Runtime output fixtures remain open.

**Evidence:** reconstructed Hermes pseudo-source in `analysis/CONTINUED_CATALOGUE_NETWORK_TRACE.md` and the HBC function table in `analysis/original-apk-1.71/hbc-file-parser.txt`.

> Numeric anchors below are line labels in the reconstructed pseudo-source, not raw HBC bytecode offsets or original JavaScript line numbers. HBC function IDs and actual byte offsets are called out separately.

## 1. LoggerScreen submit handler

The caller is `?anon_0_onSubmit` at pseudo-source lines 1448322–1448447, nested in `onSubmit` at 1448316 inside `LoggerScreen` (nearest enclosing component marker at 1444460).

The handler:
1. normalizes an empty submitted title to `undefined` (1448369–1448377);
2. creates a one-element array containing `{title: submittedTitle, path: currentRecording.path}` (1448425–1448431);
3. obtains aggregation from current state (1448432–1448435);
4. selects the naming preset ID `RECORDING_NAME-DATETIME_UTC_FORMATTED` and extension `.zip` (1448437–1448438);
5. calls `sharePaths` (1448423–1448443).

### Call operands and actual arguments

The call at 1448443 has eight operands. The first is the JavaScript `this` value (`undefined`); the remaining seven are the seven formal arguments of `sharePaths`:

```javascript
sharePaths(
  [{ title: submittedTitle, path: currentRecording.path }],
  ".zip",
  "RECORDING_NAME-DATETIME_UTC_FORMATTED",
  aggregation,
  getUniqueDeviceId,
  state,
  afterShare
);
```

This mapping is also consistent with HBC function metadata: Function #18346 `sharePaths` has 8 parameters including `this`, therefore 7 JavaScript formal arguments.

## 2. sharePaths → prepareExport

The helper functions are declared in the same reconstructed parent scope:

| Function | HBC function ID | Pseudo-source line | HBC function-table parameter count |
|---|---:|---:|---:|
| `makePath` | #18345 | 1059249 | 7 including `this` |
| `sharePaths` | #18346 | 1059411 | 8 including `this` |
| `prepareExport` | #18347 | 1059597 | 7 including `this` |

The parent assigns `makePath` to closure slot 35 at pseudo-source line 1059410, `sharePaths` to slot 36 at 1059596, and `prepareExport` to slot 37 at 1060574.

Inside `sharePaths`, the generator invokes the helper in closure slot 37 at 1059544. That is `prepareExport`, called with its six formal arguments (paths, extension, naming-preset ID, aggregation, device-ID provider, and state). The completion callback is retained separately and invoked after the export path completes at 1059495–1059500.

## 3. Completion callback is not the filename builder

The final callback supplied by the UI is a post-share recording-name/cache updater:
- it compares the submitted title with the current recording title;
- when appropriate, it calls `addCachedNamesValue` with the title and location coordinates;
- it calls `updateRecordingName` for the recording path (1448380–1448416).

It does **not** wrap or call `makePath`. The filename builder is invoked independently inside the per-recording worker in `prepareExport`, through the captured helper in closure slot 35 (pseudo-source line 1060465).

## 4. Resolved filename producer

The worker calls `makePath` with these six formal arguments:
1. `record.path`;
2. `record.title`;
3. `record.date`;
4. the selected preset's actual `sequence` array;
5. the unique device ID;
6. aggregation configuration.

The leading `0` visible in the reconstructed call is the `this` value, not an extra formal argument. Function #18345 has 7 HBC parameters including `this`, matching six JavaScript arguments.

The recording writer sets `record.path = curFileDir`; `curFileDir` is the UTC directory component `YYYY-MM-DD_HH-MM-SS`. Thus the `DATETIME_UTC_FORMATTED` token reuses that component unchanged. Full proof and the filename reconstruction are in [EXPORT_UTC_TOKEN_PRODUCER_AND_WORKER_TRACE_1.71.md](EXPORT_UTC_TOKEN_PRODUCER_AND_WORKER_TRACE_1.71.md).

## 5. Remaining validation

The static caller, callback role, and UTC-token producer chain are closed. Remaining work:
- compare generated ZIP filenames byte-for-byte on the original app;
- validate empty-title and non-ASCII/punctuation cases;
- test output collisions and cleanup of temporary ZIP files;
- verify the UI's progress-event subscription, if any;
- complete the ZIP archive-entry and metadata audit.
