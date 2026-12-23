# Filename formatter and interrupted-recording recovery (1.71 / 1.72)

Date: 2026-12-15  
Evidence: Hermes pseudo-source from both original APKs; 1.72 full pseudo-source and Android source/Smali extraction.

## 1. Export filename formatter

### Version parity

The normalized Hermes pseudo-source for `makePath` is identical between 1.71 and 1.72. The only differences are generated function/register labels and source line offsets. No behavioural change to filename construction was introduced in 1.72.

### Recovered algorithm

The helper constructs a base path as the export document directory plus `/`, maps the selected token sequence to values, removes undefined entries, joins multiple values with `-`, and returns the base path plus the resulting name.

- One non-undefined token: use that value directly.
- Multiple tokens: join with hyphens.
- No non-undefined tokens: use the localized `detailsScreen.untitled` fallback.
- The helper itself does not append the export extension; extension selection belongs to the surrounding export flow.

Token behaviour in `makePath`:

| Token | Behaviour |
|---|---|
| `RECORDING_NAME` | If falsy, produces undefined. Otherwise replaces every run of characters outside ASCII letters, digits and hyphen with underscore. |
| `DATETIME_LOCAL_FORMATTED` | Constructs a JS Date from the supplied timestamp; calls `toLocaleDateString()` and `toLocaleTimeString()`; joins date and time with underscore; replaces slash and colon with hyphens. |
| `DATETIME_UTC_FORMATTED` | Returns the caller-supplied value. This helper does not itself call `toISOString()` or format UTC. |
| `DATETIME_UTC_EPOCH` | Calls `Date.getTime()`; unit is milliseconds. |
| `PLATFORM` | Literal `android`. |
| `DEVICE_ID` | Removes all hyphens from the supplied device identifier. |
| `AGGREGATION_OPTION` | Concatenates `resamplingInterval-numericalGrouping-categoricalGrouping-upsampling`; appends `-abs` when `groupingAbsolute` is truthy. |

### All 18 presets

The actual sequences are defined in the format-options table. The third preset's ID contains `DEVICE_ID-PLATFORM`, but its sequence is only:

```text
RECORDING_NAME
DATETIME_UTC_FORMATTED
DEVICE_ID
```

This mismatch is present in both 1.71 and 1.72. It is not a 1.72 regression.

The 18 presets are:

1. RECORDING_NAME + DATETIME_LOCAL_FORMATTED
2. RECORDING_NAME + DATETIME_UTC_FORMATTED
3. RECORDING_NAME + DATETIME_UTC_FORMATTED + DEVICE_ID (ID additionally claims PLATFORM)
4. RECORDING_NAME + DATETIME_UTC_FORMATTED + PLATFORM
5. RECORDING_NAME + DATETIME_UTC_EPOCH
6. DATETIME_LOCAL_FORMATTED + RECORDING_NAME
7. DATETIME_UTC_FORMATTED + RECORDING_NAME
8. DATETIME_UTC_FORMATTED + RECORDING_NAME + DEVICE_ID
9. DATETIME_UTC_FORMATTED + RECORDING_NAME + PLATFORM
10. DATETIME_UTC_EPOCH + RECORDING_NAME
11. RECORDING_NAME
12. RECORDING_NAME + DEVICE_ID
13. DEVICE_ID + RECORDING_NAME
14. DATETIME_LOCAL_FORMATTED
15. DATETIME_UTC_FORMATTED
16. DATETIME_UTC_EPOCH
17. DATETIME_UTC_FORMATTED + AGGREGATION_OPTION
18. RECORDING_NAME + AGGREGATION_OPTION

### Important limits on what is proven

The local date token depends on JavaScript locale formatting. Its output is therefore device-locale-dependent, not a fixed ISO date representation. The formatter's slash/colon replacements are confirmed, but a full set of outputs across Android locales still requires fixture execution.

The UTC formatted token is passed into `makePath` as `record.path`. The recording writer sets `record.path = curFileDir`, whose component is generated from UTC fields as `YYYY-MM-DD_HH-MM-SS`. It is therefore not the `record.date` ISO string. See [EXPORT_UTC_TOKEN_PRODUCER_AND_WORKER_TRACE_1.71.md](EXPORT_UTC_TOKEN_PRODUCER_AND_WORKER_TRACE_1.71.md).

The epoch token is unambiguous: JavaScript `Date.getTime()`, milliseconds since Unix epoch.

### Rebuild contract

- Preserve the 18 token sequences if strict UI preset parity is required.
- Decide deliberately whether to preserve the preset-ID mismatch. Recommended rebuild behaviour is to make the visible ID and actual sequence agree, while documenting the correction.
- Keep epoch units in milliseconds.
- Make local filename formatting deterministic if cross-device reproducibility matters; if strict parity matters more, use the device locale and test the original date/time output.
- Sanitize recording names exactly as above only if bug-compatible output is required. A more robust implementation should also handle reserved filesystem names, trailing dots/spaces and path traversal.
- Do not silently add an extension inside the token formatter; keep format extension handling in the export layer.

## 2. Interrupted-recording discovery and recovery

### Recovery is catalogue reconstruction, not demonstrated file repair

The 1.72 `recoverMissingRecordings` routine compares the filesystem's root-level directory entries with the recording paths already present in the in-memory catalogue.

Recovered flow:

1. Read the root directory listing.
2. Keep entries whose filesystem type is `directory`.
3. Extract their filenames and compare them against the paths already in the recordings catalogue.
4. For each directory not already represented, list its contents.
5. Ignore the directory if no child filename ends with `.csv`.
6. Parse the directory name as a timestamp-like string split around `_` and `-`.
7. Construct a Date, adjust its minutes by subtracting the local timezone offset, then convert it to ISO with `toISOString()`.
8. Build a recording entry containing the directory path, reconstructed date and an initially empty tags array.
9. Merge study metadata via `getStudyMeta`.
10. If a recording stream session ID exists, add stream metadata to the reconstructed entry.
11. Add the `FilesReceived` tag when the recovered path is the special FilesReceived directory; otherwise the recovery code appends its recovery/stream tag according to the recovered branch.

The routine also handles an in-memory recording object with missing `recordingData` / `audioPaths`: it checks the associated audio paths and invokes the audio recovery helper when appropriate.

### Consequences

- A directory is not recovered merely because it exists; it must contain at least one child ending in `.csv`.
- Recovery is based on directory path identity, not a title match.
- The date is reconstructed from the directory name, then normalized to UTC ISO format.
- Study metadata and stream session metadata are reattached when available.
- The visible code reconstructs catalogue objects. It does not show a general rewrite of damaged sensor CSV files or regeneration of their missing rows.
- An empty or damaged CSV can still satisfy the filename existence check; this is not a content-integrity check.
- A recording directory with only non-CSV assets is not recovered by this path.
- Recovery errors are caught/logged per item; a failure for one directory does not necessarily abort the entire directory scan.

### Interrupted-session reporting

`reportInterruptedRecordings` obtains the last exit reasons through `getLastExitReasons()`. If recovered entries exist, it sends a warning-level telemetry event named `Recovered interrupted recording`, including the recovered paths and exit reasons. A separate catch logs `failed to report interrupted recording`.

This is telemetry/reporting; it is not evidence that the app can repair arbitrary incomplete sensor files.

### Remaining recording-recovery tests

- Orphan directory with valid CSV and valid metadata.
- Orphan directory with CSV but missing/corrupt metadata.
- Orphan directory with only audio or image files.
- Directory with zero-byte CSV.
- Directory name with invalid date fields, timezone/DST boundaries and locale-independent parsing.
- Existing catalogue entry whose directory has disappeared.
- Recording with missing audioPaths and interrupted audio sidecars.
- Multiple simultaneous orphan directories, including one unreadable directory.
- Crash before the first CSV flush, during a write, during checkpoint rotation, and after the new segment directory is created but before metadata/catalogue state is committed.

## 3. Evidence and interpretation notes

- 1.71 `CONTINUED_CATALOGUE_NETWORK_TRACE.md`: `makePath` at pseudo-source 1059249; preset table at 1065651–1065723.
- 1.71 `CONTINUED_RECORDING_TRACE.md`: `recoverMissingRecordings` begins at pseudo-source 1462225; `reportInterruptedRecordings` begins at 1462804.
- 1.72 `analysis/1.72-pseudo.js`: `makePath` begins at 1060597; `recoverMissingRecordings` begins at 1464201; `reportInterruptedRecordings` begins at 1464780.
- The normalized 1.71 and 1.72 `makePath` bodies compare identical. The existing 1.71 recording trace is an excerpt, so this report does not claim a complete byte-for-byte recovery-function comparison between versions.


## 4. Clarification: recovery does not continue the previous recording

The 1.72 recovery path is catalogue reconstruction only. It adds a recovered directory to the recordings catalogue when the directory has an immediate `.csv` child; it does not recreate the recording engine, reopen the previous CSV writers, append to those files, or restart sensor acquisition into the old directory.

This matches the observed S21 UX reported during the project analysis: the interrupted data can be treated as an existing recording, while the user starts a new recording rather than continuing the old one. The static APK trace does not show a “continue previous recording” workflow.

See [INTERRUPTED_RECOVERY_AND_METADATA_LIFECYCLE_1.72.md](INTERRUPTED_RECOVERY_AND_METADATA_LIFECYCLE_1.72.md) for the full recovery predicate, reconstructed fields, telemetry path and metadata contract.
