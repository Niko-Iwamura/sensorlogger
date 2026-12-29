# Record-on-Boot Settings closure chain — Android 1.72

**Target:** original Android Sensor Logger 1.72 only  
**Status:** Settings callback → `setupRecordOnBoot` helper binding is now **statically closed** using raw Hermes bytecode. Android boot broadcast / Activity / recording behavior remains runtime-open.  
**Evidence:** raw 1.72 HBC disassembly from GitHub Actions run [51321212670](https://github.com/Niko-Iwamura/sensorlogger/actions/runs/51321212670), artifact \`sensorlogger-1.72-export-analysis\` (artifact ID \`17658805313\`). HBC instruction offsets below are bytecode offsets; function IDs are bundle-specific.

## Conclusion

The Settings row titled **Start Recording on Boot** does call the \`setupRecordOnBoot\` helper stored in the same captured parent environment. The prior pseudo-source-only status “\`_closure1_slot53\` alias unresolved” is withdrawn.

This conclusion does **not** establish that the receiver starts a recording successfully on a physical device. Manifest receiver behavior, marker read, URI dispatch and LoggerScreen's \`autoStart\` consumer are separately traced in [LOCAL_ANDROID_BOOT_START_TRACE_1.72.md](LOCAL_ANDROID_BOOT_START_TRACE_1.72.md); device/OS delivery and end-to-end recording still require runtime fixtures.

## Raw HBC closure proof

### 1. Settings component stores the helper in parent-environment slot 53

Function **#2516** begins at HBC offset \`0x004d105e\` and creates a 114-slot function environment.

At local instruction offsets:

- \`0x00000039\`: \`CreateClosure\` for function **#18668 \`setupRecordOnBoot\`**.
- \`0x0000003e\`: stores that closure into environment **slot 53**.
- \`0x00000694\`: creates **#18701 \`RenderSectionInternal\`** using the same environment register \`r3\`.

The order matters: the helper is stored before the Settings-section renderer is created, and the renderer captures that same environment. This is direct closure-construction evidence, not an inference from equal slot numbers.

### 2. The Start Recording on Boot row creates the setter callback

Function **#18701 \`RenderSectionInternal\`** begins at \`0x0064d3f4\`. Its bytecode around local offset \`0x00002fdd\`:

- creates function **#28839 \`setValue\`** using the Settings renderer's local environment;
- places that callback in the setting-row object whose title is translated from \`settings.recordingMechanism.startRecordingOnBoot\` and whose subtitle comes from \`settings.recordingMechanism.startRecordingOnBootSubtitle\`.

Function **#28839** begins at \`0x007c570d\`. It obtains its parent environment and creates the generator-factory closure **#35287**.

Function **#35287** begins at \`0x00892e00\`; its \`CreateGenerator\` instruction creates generator body **#37880 \`?anon_0_setValue\`**.

### 3. The callback reaches slot 53 and invokes it

Generator body **#37880** begins at HBC offset \`0x008f6b07\`.

Its environment operations include:

- \`0x00000062\`: obtains the ancestor environment at depth 1;
- \`0x00000069\`: walks one more environment level;
- \`0x00000139\`: loads **slot 53** from that ancestor environment;
- \`0x0000013d\`: invokes the loaded value with \`Call2\`.

The traversed ancestor is the environment captured from the Settings component in step 1. Slot 53 there is the **#18668 \`setupRecordOnBoot\`** closure. The alias is therefore proven across the actual closure-creation chain:

\`#2516 slot53 ← #18668 setupRecordOnBoot\`  
\`#2516 environment → #18701 RenderSectionInternal → #28839 setValue → #35287 → #37880\`  
\`#37880 ancestor slot53 → Call2(setupRecordOnBoot)\`

### 4. Helper implementation and marker

Function **#18668 \`setupRecordOnBoot\`** begins at \`0x0064c76e\`; it creates inner closure **#28816**, which in turn creates generator body **#35280 \`?anon_0_setupRecordOnBoot\`** at \`0x00892ae4\`.

The generator's enabled branch obtains \`fs.writeFile\`, reads the captured marker path, and writes the UTF-8 string \`sensorlogger://boot\`. Its disabled/clear branch reaches \`safeUnlink\`. The higher-level boot trace documents the corresponding \`DocumentDir/boot\` marker and the receiver's \`filesDir/boot\` read; native \`DocumentDir\` mapping and receiver path identity are covered there.

## Original-app gate — not a rebuild requirement

Before invoking slot 53, #37880 contains the original app's Study/subscription branch and a \`subscriptionNag\` path. That is an app-imposed business restriction. It must not be copied into the local rebuild. The static closure proof only establishes which helper the Settings callback invokes when its source branch proceeds; it does not endorse the branch's entitlement policy.

## Status and remaining tests

**Static:** closed for the Settings row → \`setupRecordOnBoot\` helper binding and marker write/delete dispatch.

**Still runtime-open:**
- deliver \`BOOT_COMPLETED\` on supported Android versions and verify receiver execution;
- verify the \`ACTION_VIEW\` / \`sensorlogger://boot\` Activity launch;
- verify LoggerScreen consumes and clears the action exactly once;
- verify the idle-state \`toggle\` reaches normal recording start and that permission/service failure is handled;
- verify disabled state removes the marker and prevents automatic launch.

Do not reopen this static alias question unless a contradictory raw-HBC or manifest artifact appears. Continue with device/runtime validation, not more pseudo-source searches.
