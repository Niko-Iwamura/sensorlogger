# ZIP temporary path — raw HBC closure proof (Sensor Logger 1.72)

**Target:** original Android Sensor Logger 1.72 only  
**Status:** the main per-record ZIP worker's temporary path, ZIP-writer destination, final destination and move operands are **statically linked** by raw HBC. The correct path is the final .zip path with .tmp appended (i.e. .zip.tmp) on the ZIP branch.  
**Evidence:** uncompressed HBC disassembly from Actions run [51321212670](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/51321212670), artifact ID 17658805313, file analysis/1.72.hasm. Function IDs are bundle-specific; offsets below are local instruction offsets within the named function.

## 1. Environment created for one export record

Generator body **#39578** begins at file offset 0x00927f7b.

Its environment setup creates a child environment E (size 6) and stores it in the generator's environment slot 1:

- 0x02c1: stores the surrounding export environment in the generator environment's slot 2.
- 0x02c5: CreateEnvironment creates E with that surrounding environment as its parent.
- 0x02cc: stores E in generator-environment slot 1.
- 0x02d0–0x02d4: initializes E.slot0 from the recording object.
- 0x02d8–0x02e4: initializes E.slot1 through E.slot4 before their values are populated.

The same generator later fills the target, source and temporary-path fields of this environment. It is a resumable generator; do not infer execution order solely from increasing instruction offsets.

## 2. Final target path and selected extension

In #39578:

- 0x030a: calls the captured makePath helper with the record/naming arguments.
- 0x030e: loads the selected extension from the surrounding export environment's slot 1.
- 0x0312: appends that extension to the makePath result.
- 0x0316: stores the resulting **final destination** into E.slot1.

The existing [ZIP path audit](ZIP_TEMP_PATH_AND_FINAL_MOVE_AUDIT_2026-12-29.md) traces makePath's base to default.fs.dirs.DocumentDir. On Android, the native RNBlobUtil adapter maps DocumentDir to Context.getFilesDir().getAbsolutePath(). Thus this destination is constructed under the app's absolute document/files directory, not as an unresolved relative Java path.

## 3. Temporary path is the exact final-path sibling

In #39578:

- 0x0197–0x01c2: the source folder is built from DocumentDir + "/" + recording.path and stored in E.slot3.
- 0x01c6: loads E.slot1, the already-built final destination.
- 0x01ca: appends the literal string .tmp.
- 0x01ce: stores that result in E.slot4.

So the worker does not invent an unrelated temp filename: it computes E.slot4 = E.slot1 + ".tmp".

On the ZIP format branch, the selected extension is .zip; therefore the per-record archive temp destination is exactly the final .zip destination plus .tmp, i.e. **.zip.tmp**. This is separate from the shared orchestrator's .dir.tmp working directory.

## 4. Same environment reaches the ZIP writer and finalizer

The queue handoff preserves environment identity:

1. #39578 loads E again from generator-environment slot 1 and creates closure **#39830** with E at local offset 0x01ec.
2. Async wrapper **#39830** (file offset 0x0093110b) obtains its parent environment and creates closure **#39957** with that same environment at local offset 0x000f.
3. Generator factory **#39957** (file offset 0x009358b5) creates generator body **#39997** with a function environment whose parent is E.
4. In #39997, GetParentEnvironment at 0x002e obtains the closure's captured parent environment E; the generator stores it in its own slot 8 at 0x0b86.

The ZIP writer call in #39997 uses that same captured environment:

- 0x0850–0x0858: loads E and the ZIP writer helper.
- 0x0862: loads E.slot3, the source recording folder.
- 0x0866: loads E.slot4, the .zip.tmp destination.
- 0x086a: calls the ZIP writer with those source and destination values.

The finalizer later retrieves the same E from generator slot 8:

- 0x095b–0x0967: obtains E and selects the format-specific branch.
- 0x096e: loads E.slot2.
- 0x0972: loads E.slot4; the equality guard checks these values before finalization.
- On the ZIP move branch, 0x0996 loads E.slot4 (source) and 0x099a loads E.slot1 (destination).
- 0x099e calls fs.mv(E.slot4, E.slot1).

This closes the earlier concern that matching slot numbers in unrelated functions might be coincidental: the closure-creation chain carries the actual environment object E from #39578 into #39997.

## 5. What is now closed, and what is not

**STATIC CLOSED**
- Per-record source folder: DocumentDir + "/" + recording.path.
- Final output path: makePath(...)+selectedExtension, under Android DocumentDir.
- Temporary archive path: final output path plus literal .tmp.
- ZIP branch writes to that temp path.
- Finalizer moves from the same temp path to the same final output path.
- For the ZIP format branch, the concrete suffix is .zip.tmp; this is not the shared .dir.tmp.

**RUNTIME STILL OPEN**
- Whether an existing final destination is replaced, retained or causes a failure under the complete native move/export sequence.
- ZIP creation failure, fs.mv failure, cleanup/retry and partial archive behavior.
- Exact produced ZIP contents and byte-level validity across formats/data cases.

No export was executed on a device for this report. These are raw-HBC static findings, not runtime observations.

## 6. Separate prepareZip helper

Function **#39851** (prepareZip) is a separate caller path. It strips a leading file://, passes a one-element path array to prepareExport, and supplies literal .zip as its format argument. Do not conflate that call with the per-record worker path proven above. The main per-record temp/final path proof is the #39578 → #39830 → #39957 → #39997 environment chain.

## 7. Source links

- [Earlier ZIP path audit](ZIP_TEMP_PATH_AND_FINAL_MOVE_AUDIT_2026-12-29.md)
- [Export preference/worker handoff](EXPORT_PREFERENCES_AND_HANDOFF_1.72.md)
- [Original ZIP native wrapper trace](ZIP_EXPORT_PATH_TRACE_1.72.md)
- [Android DocumentDir mapping and makePath proof](MAKEPATH_ARGUMENT_CONTRACT_AND_UTC_CALLER_BOUNDARY_1.71.md)
