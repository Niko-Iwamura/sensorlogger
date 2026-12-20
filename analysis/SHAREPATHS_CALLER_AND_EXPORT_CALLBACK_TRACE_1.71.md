# sharePaths caller and export callback trace — Sensor Logger 1.71

**Status:** partial static trace; callback identity and UTC value producer remain unresolved.  
**Evidence source:** `analysis/CONTINUED_CATALOGUE_NETWORK_TRACE.md`, generated from `original-app-pseudo.js.gz` (Hermes HBC99 reconstructed pseudo-source).  
**Caution:** reconstructed register/closure names are not original JavaScript identifiers. The conclusions below are limited to the visible data flow.

## Findings

### 1. Export UI invokes sharePaths with eight explicit arguments

The reconstructed caller is `?anon_0_onSubmit` at pseudo-source lines 1448322–1448447, nested in `onSubmit` (1448316) inside `LoggerScreen` (1444460). These are reconstructed pseudo-source line labels, not raw HBC bytecode offsets. It obtains `sharePaths` from `_closure1_slot56.sharePaths` (1448423–1448424), constructs a one-item array containing `{title, path}` (1448425–1448431), obtains aggregation from state (1448432–1448435), and sets:

- naming sequence: `RECORDING_NAME-DATETIME_UTC_FORMATTED` (1448437);
- extension: `.zip` (1448438);
- path array: the one-item array above (1448440);
- state and callback-like values from the surrounding closure (1448441–1448442).

The call at 1448443 supplies eight explicit arguments in this order:
`undefined, paths, ".zip", namingSequence, aggregation, deviceId-related value, state, final callback-like value`.

This is a ZIP export path initiated by the local export UI. Do not infer the final two values' semantics from register names alone.

### 2. sharePaths delegates to prepareExport and invokes its final callback-like argument

The function boundaries are adjacent in the reconstructed parent scope. Their HBC function-table entries also confirm parameter counts including `this`: #18345 `makePath` = 7, #18346 `sharePaths` = 8, #18347 `prepareExport` = 7. Thus their JavaScript formal-argument counts are 6, 7 and 6 respectively. This explains why call expressions show one extra leading operand for the receiver:

- `makePath`: HBC 1059249; assigned to `_closure0_slot35` at 1059410.
- `sharePaths`: HBC 1059411; assigned to `_closure0_slot36` at 1059596.
- `prepareExport`: HBC 1059597; assigned to `_closure0_slot37` at 1060574.
- `exportRecordingToServer`: HBC 1060575; assigned to `_closure0_slot38` at 1061088.

Within `sharePaths`, the generator calls the helper held in `_closure0_slot37` at HBC 1059544, passing seven arguments assembled from its own arguments and an explicit `undefined`. This is the `prepareExport` helper, not a direct `makePath` invocation.

The same `sharePaths` generator reads a callback-like value from environment slot `_env_r7_slot39` and invokes it with three arguments at HBC 1059495–1059500. This is the completion callback supplied by the UI. Its body compares the submitted title with the current recording title, optionally calls `addCachedNamesValue` with the title and location coordinates, and calls `updateRecordingName` for the recording path (1448380–1448416). It is a post-share name/cache callback, not the filename builder. The filename builder is called separately inside the per-recording worker in `prepareExport`.

### 3. prepareExport is the export-job coordinator, not the visible makePath caller

The expanded `prepareExport` excerpt spans HBC 1059597–1060574. It:

- resolves the selected naming preset by matching its `id` against the supplied selection (1059716–1059726);
- obtains the preset's `sequence` (1059726–1059727);
- classifies whether the sequence is entirely free of the three date tokens (1059728–1059740);
- calls the unique-device-ID provider (1059741–1059744);
- activates keep-awake for `export` (1059745–1059750);
- maps recordings into jobs and sends work through `queueExportTask` (1059757 onward; queue call at 1059919–1059921).

No literal `makePath`, Date constructor, `getTime`, `toISOString`, or UTC formatter appears in this expanded `prepareExport` excerpt. The worker's filename construction therefore remains outside the currently identified call sites.

### 4. exportRecordingToServer is not the ZIP naming path in this trace

The expanded `exportRecordingToServer` function (HBC 1060575 onward) contains no `makePath`, date-token, or Date operation in the extracted function window. It is a separate helper and should not be mistaken for the ZIP export worker solely because of its name.

## What is proven vs. unresolved

**Proven by the current pseudo-source:**
- the export UI selects the literal sequence `RECORDING_NAME-DATETIME_UTC_FORMATTED` for this ZIP path;
- the UI calls `sharePaths` with eight explicit arguments;
- `sharePaths` delegates to `prepareExport`;
- `prepareExport` resolves the selected preset sequence and queues per-recording export work;
- `sharePaths` invokes a callback-like value obtained from its environment.

**Now resolved by the follow-up producer trace:**
- the final callback is the post-share recording-name/cache updater, not `makePath`;
- the worker calls the captured `makePath` helper separately;
- `makePath` argument 0 is `record.path`, which the recording writer defines as `curFileDir`;
- `curFileDir` is the UTC folder component `YYYY-MM-DD_HH-MM-SS` (second precision).

**Still requires runtime validation:** exact output bytes for real recordings, empty-title and collision cases, and ZIP archive internals..

## Next trace

Recover the enclosing component/function that creates `onSubmit` at HBC 1448316 and initializes the closure slot passed as the eighth `sharePaths` argument. Then follow that callback's body to determine whether and how it calls `makePath`. Do not implement the UTC token until argument 0 is traced to its producer and validated with a fixture.


## Follow-up closure

The producer chain is completed in [EXPORT_UTC_TOKEN_PRODUCER_AND_WORKER_TRACE_1.71.md](EXPORT_UTC_TOKEN_PRODUCER_AND_WORKER_TRACE_1.71.md). That report also clarifies HBC function parameter counts (including `this`) and resolves the apparent call-arity discrepancy.


## UTC producer resolution

The worker's captured helper call is resolved in [EXPORT_UTC_TOKEN_PRODUCER_AND_WORKER_TRACE_1.71.md](EXPORT_UTC_TOKEN_PRODUCER_AND_WORKER_TRACE_1.71.md): `makePath` receives `record.path` as argument 0. The recording writer defines this as `curFileDir`, the UTC directory component `YYYY-MM-DD_HH-MM-SS`. This closes the previously open UTC-token producer question for the traced route.
