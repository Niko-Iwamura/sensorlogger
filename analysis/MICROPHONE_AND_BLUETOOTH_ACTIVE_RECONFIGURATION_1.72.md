# Microphone and Bluetooth — active-recording reconfiguration (Android 1.72)

**Target:** original Android Sensor Logger 1.72 only.  
**Status:** static startup, settings setter, checkpoint and stop paths cross-checked; live microphone/Bluetooth reconfiguration is not established. Runtime tests remain open.  
**Scope:** local MediaRecorder and BLE acquisition behavior. Subscription prompts, premium flags, count limits and other product restrictions are excluded from rebuild requirements.

## 1. Findings at a glance

| Control | What is captured at recording start | Active change path | Current-session conclusion |
|---|---|---|---|
| Microphone quality | Microphone descriptor contains quality = getSensorSpeed(state, 'Microphone'); descriptor is passed into recording-manager setup. setupAudioInner maps lossless to Expo HIGH_QUALITY; other values use LOW_QUALITY, while disable suppresses audio-file persistence but still prepares the recorder for metering. | Settings calls generic setSensorSpeed; no active MediaRecorder quality mutation/re-prepare call is linked to that setter. | Current recorder is not shown to change quality. Checkpoint restart receives the captured Microphone descriptor, so a changed preference is not statically shown to affect later segments in the same recording either. |
| Microphone enabled state | The global enabled sensor inventory is filtered once through getSensorEnabled; Microphone is included or omitted in the resulting descriptor list. | LoggerScreen setSensorEnabled is a store action; no live setupAudio, stopAudio or sensor-manager update call is in that handler. | Enabling/disabling Microphone while recording is not shown to start or stop audio for the current session. A later recording setup reads the new state. |
| Bluetooth sensor enabled state | getBluetoothSensors(...) contributes peripheral source entries; the entries are flattened and filtered through the normal getSensorEnabled accessor. | The recording start callback starts scanning, connects peripherals with matching decoders, and registers stopScan/disconnectAll cleanup. No active setter-to-scan/connect/disconnect reconfiguration path is established. | Active BLE source selection is snapshot-like in the recovered path. Mid-recording enable/disable is not shown to mutate current scan or GATT connections. |
| Bluetooth sampling speed | The recording startup code reads getSensorSpeed(state, 'Bluetooth'); it also adds a separate BluetoothMetadata event source with sampleFrequencyMs: 0. | No direct call from setSensorSpeed(['Bluetooth'], …) to a running BLE scanner/connection reconfiguration is established. The exact use of the captured Bluetooth speed value is not closed by this caller trace. | Do not assume this slider changes active BLE notification cadence. BLE notifications are received from the peripheral/decoder path; the app's rate-control semantics need further evidence/runtime verification. |
| Bluetooth scanning duration | LoggerScreen reads `getRssiThreshold`, then parses `getBluetoothScanningDuration` into `_closure1_slot58`, then reads `getDecodingEnabled`. `getBluetoothSensors` receives the RSSI-threshold value and decoding-enabled value; it does **not** receive the duration. | The discovery/list-refresh `startScan` callback passes `_closure1_slot58` as public `a3` (the **fourth explicit argument**); the lowered HBC call includes a leading undefined receiver, which is not an explicit parameter. The separate recording-start call passes literal `0` in that same `a3` position; it does not read the saved duration. The recording call's later `_env_r59_slot30` argument is accessed via `.FUSION_CATEGORIES` and is unrelated to the numeric duration. The raw-HBC alias and native timeout contract are closed in [the focused BLE trace](BLE_SCAN_DURATION_AND_RECORDING_ARGUMENTS_1.72.md). | **The discovery duration is statically wired to public `startScan(a3)` (the fourth explicit argument), not to `getBluetoothSensors` and not to the recording scan.** The leading undefined shown by the raw-HBC call is the lowered receiver, not an explicit parameter. The nested generator copies `a3` into slot 3 and forwards it to `bleScan`; the native helper passes it to `scan` argument 2. The exact native timeout contract is documented separately in [BLE_NATIVE_SCAN_TIMEOUT_1.72.md](BLE_NATIVE_SCAN_TIMEOUT_1.72.md). |

## 2. Microphone

### 2.1 Settings mapping

The Microphone Quality selector maps:
- Lossless → lossless
- Lossy → lossy
- Loudness Only → disable

It calls the shared setSensorSpeed(state, ['Microphone'], quality) action. The original component wraps that action in a subscription-nag callback. That wrapper is a product access gate and must not be copied; it is not part of the recorder or Android microphone API contract.

The underlying generic setSensorSpeed action iterates the supplied sensor names and patches their stored sensor-speed values. It does not call Expo Audio, MediaRecorder, setupAudio, stopAudio or the native sensor acquisition bridge.

Sources: [Microphone Quality UI mapping](LOCAL_SETTINGS_CONTROL_TRACE_1.72.md#L1218), [generic setSensorSpeed action](LOCAL_SETTINGS_CONTROL_TRACE_1.72.md#L6876), and [Settings side-effect trace](LOCAL_SETTINGS_SIDE_EFFECT_TRACE_1.72.md#L14500).

### 2.2 Recording-start snapshot

The recording-start source obtains getDATA(), appends the Bluetooth sensor inventory, flattens the returned data arrays, and filters entries using getSensorEnabled(state, entry.title). The mapper creates a special Microphone descriptor:

    { name: 'Microphone', quality: getSensorSpeed(state, 'Microphone'), sampleFrequencyMs: 100 }

All other ordinary sensor descriptors use {name, sampleFrequencyMs}. The resulting descriptor array is supplied to internalStartRecording and becomes the recording manager's enabled-source inventory.

This establishes that Microphone enablement and quality are read at recording start and carried as a descriptor, rather than continuously looked up from the settings store by the active audio recorder.

Sources: [recording-start source inventory and enabled filter](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L3398), [Microphone descriptor construction](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L3425), and [internalStartRecording handoff](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L5145).

### 2.3 Recorder quality is a creation-time option

The recording-manager audio helper uses Expo Audio.Recording:
- creates a recording object;
- configures the progress/status callback;
- chooses the Expo audio preset from the descriptor's quality;
- calls prepareToRecordAsync();
- then calls startAsync().

lossless selects HIGH_QUALITY; the other quality values select LOW_QUALITY. audioFileEnabled is true unless the selected quality is disable; in the latter case the recorder still exists for metering, but the temporary audio file is not retained as a recording output.

The quality therefore configures recorder creation. The recovered path exposes stop/unload and re-prepare helpers, but not a live MediaRecorder quality/bitrate setter.

Source: [MEDIA_FILE_PERSISTENCE_1.72.md](MEDIA_FILE_PERSISTENCE_1.72.md#L34) and [MICROPHONE_CHECKPOINT_PERSISTENCE_1.72.md](MICROPHONE_CHECKPOINT_PERSISTENCE_1.72.md#L121).

### 2.4 Checkpoint restart retains the startup descriptor

When checkpoint rotation finds an active microphone URI, it calls stopAudio({keepSessionActive:true}), finds the Microphone entry in the captured enabledSensors list, and calls setupAudio(microphoneDescriptor) again. That descriptor is the one built by the recording-start inventory. The checkpoint closure does not rebuild it by calling the current getSensorSpeed or getSensorEnabled store getters.

Therefore changing microphone quality or enabled state in Settings during the current recording is not shown to change the next checkpoint's recorder configuration. A subsequent recording start rebuilds the descriptor inventory from current stored state.

Source: [MICROPHONE_CHECKPOINT_PERSISTENCE_1.72.md — checkpoint active-audio branch and setupAudio wrapper](MICROPHONE_CHECKPOINT_PERSISTENCE_1.72.md#L55).

### 2.5 Stop ordering is a separate concern

Normal stopRecording stops the native sensor subscription, waits 50 ms, then awaits all CSV writer closes. It reaches stopAudio() only after that Promise.all succeeds. A writer-close rejection is rethrown before microphone finalization. A failure to move/unlink the temporary audio file is handled inside stopAudio and may be logged without propagating to the outer stop operation.

This is not evidence that a microphone quality change can reconfigure a running recorder; it is the separate stop-resource lifecycle that the rebuild must handle safely.

Source: [STOP_FAILURE_ORDERING_AND_AUDIO_CLEANUP_1.72.md](STOP_FAILURE_ORDERING_AND_AUDIO_CLEANUP_1.72.md#L1).

## 3. Bluetooth

### 3.1 Enabled-source inventory is assembled at recording start

The 1.72 recording-start coordinator:
1. calls getDATA();
2. appends the result of getBluetoothSensors(...);
3. flattens their data arrays;
4. filters the resulting entries through getSensorEnabled(state, entry.title);
5. converts the selected entries to the recording descriptor inventory.

For Bluetooth titles, the coordinator also derives the raw stream name and decoder name. It adds BluetoothMetadata with sampleFrequencyMs: 0 as a separate metadata event stream.

The recovered path therefore selects the active Bluetooth source set before the scan/GATT setup phase. It does not continually query the enabled-state store while dispatching each BLE notification.

Source: [BLUETOOTH_RECORDING_PIPELINE_1.72.md — recording setup and raw/decoded stream identity](BLUETOOTH_RECORDING_PIPELINE_1.72.md#L1), plus [recording-start BLE inventory and enabled filter](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L3398).

### 3.2 Scan and GATT connection setup

The recorder starts the BLE scan with callbacks for discovered peripherals. For each discovered peripheral it:
- obtains the peripheral object from the Bluetooth manager;
- calls findDecoderForPeripheral(peripheral, decoderRegistry);
- if the matching decoder has a start handler, calls connectPeripheral;
- passes decoded notification data to recordNewData;
- handles advertisement decoding through the separate advertisementDecode callback.

The raw peripheral, metadata and decoder notification/advertisement outputs are distinct streams. The existing Bluetooth pipeline report documents timestamp alignment, variable-format handling and naming.

Source: [BLUETOOTH_RECORDING_PIPELINE_1.72.md — decoder connection and event paths](BLUETOOTH_RECORDING_PIPELINE_1.72.md#L20), and [active scan callback / GATT connection trace](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L3800).

### 3.3 Cleanup is part of recording teardown

After starting the scan, the recording coordinator pushes both stopScan and disconnectAll callbacks into the recording cleanup array. These are explicit recording-owned resources, not just screen-component cleanup.

The stop path later iterates the cleanup array on its success path. If an earlier awaited writer close rejects, the larger end cleanup may be skipped; this is separately documented in [STOP_FAILURE_ORDERING_AND_AUDIO_CLEANUP_1.72.md](STOP_FAILURE_ORDERING_AND_AUDIO_CLEANUP_1.72.md#L140).

Source: [BLUETOOTH_RECORDING_PIPELINE_1.72.md — shutdown](BLUETOOTH_RECORDING_PIPELINE_1.72.md#L85) and [recording-start cleanup callback registration](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L4186).

### 3.4 Bluetooth settings do not prove active scan reconfiguration

The Bluetooth section includes:
- a Bluetooth sampling-speed row that calls generic setSensorSpeed;
- a Bluetooth scanning-duration control that calls setBluetoothScanningDuration;
- RSSI threshold, decoding and GATT-mode settings.

The LoggerScreen Bluetooth-list/render helper reads `getRssiThreshold`, parses `getBluetoothScanningDuration` into `_closure1_slot58`, then reads `getDecodingEnabled`. It calls `getBluetoothSensors(rssiThresholdValue, decodingEnabledValue)`; the saved duration is **not** an argument to that list helper. Instead, the nearby-device discovery button passes `_closure1_slot58` as public `startScan(a3)` (the fourth explicit argument; pseudo-source 1,451,496–1,451,511); the second discovery callback uses the same argument order (1,451,671–1,451,686). The leading undefined shown by the decompiler is the lowered receiver, not an explicit `startScan` argument.

The active recording coordinator is separate. Its recovered startup window reads `getDecodingEnabled`, `getGattMode` and `checkZooParams`, builds the enabled source inventory, then calls its own `startScan`. In that invocation public `a3` (the fourth explicit argument) is literal `0` (pseudo-source 1,442,258–1,442,262), not `_closure1_slot58`. The later `_env_r59_slot30` argument is an object accessed via `.FUSION_CATEGORIES`; it is not the saved numeric duration.

The shared BleManager `startScan(a0, a1, a2, a3, a4, a5)` wrapper's `a3` receives the discovery duration. In raw HBC the async wrapper also has a hidden/lowered `this` parameter; the caller's initial undefined value belongs to that receiver, while the subsequent values are the explicit arguments. Generator factory #26078 copies explicit `a0`–`a5` into environment slots 0–5 and takes the seventh explicit value from `arguments[6]`; generator #32813 copies parent slots 0–6 one-to-one. The captured helper call passes nested slot 3 to `bleScan(a0)`, proving `startScan(a3) → bleScan(a0)` (see [the raw-HBC alias audit](BLE_SCAN_DURATION_RAW_HBC_ALIAS_AUDIT_1.72.md)). The `bleScan` helper calls native `scan([], a0, true, options)`, so the setting reaches native `scan` argument 2. Exact 1.72 Smali now closes the unit and timeout behavior: positive values are truncated to whole seconds and schedule a guarded stop; zero/negative do not schedule an automatic stop. See [BLE native scan timeout](BLE_NATIVE_SCAN_TIMEOUT_1.72.md).

Similarly, the active recording code reads the Bluetooth sampling-speed setting during setup but the retained caller path does not prove that setSensorSpeed(['Bluetooth'], …) changes an already-running scanner, GATT connection or notification stream. Do not transplant the Android SensorManager.adjustFrequency semantics to BLE: BLE notification cadence is controlled by peripheral/GATT behavior unless the decoder protocol explicitly configures it.

Static conclusion: **the saved duration is passed to discovery `startScan(a3)`; the recording scan supplies `a3=0`.** These are the fourth explicit arguments; the lowered undefined receiver is not counted. The raw-HBC environment-copy chain and native 1.72 Smali now close the setting-to-timeout mapping. Positive values are truncated to whole seconds and schedule a guarded stop; zero/negative do not schedule an automatic stop. The duration is not passed to `getBluetoothSensors`, and the recording coordinator does not read the saved discovery-duration getter. No mid-recording Settings-to-current-scan/GATT reconfiguration path is established. Runtime scan timing and adapter behavior remain open. See [BLE scan duration and recording/discovery arguments](BLE_SCAN_DURATION_AND_RECORDING_ARGUMENTS_1.72.md) and [BLE native scan timeout](BLE_NATIVE_SCAN_TIMEOUT_1.72.md).

Sources: [Bluetooth sampling-speed UI and callback](LOCAL_SETTINGS_CONTROL_TRACE_1.72.md#L200), [Bluetooth scan-duration UI setter](LOCAL_SETTINGS_CONTROL_TRACE_1.72.md#L880), [separate RSSI/duration/decoding reads and `getBluetoothSensors` arguments](LOCAL_SETTINGS_SIDE_EFFECT_TRACE_1.72.md#L4342-L4359), [discovery `startScan(a3)` call](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L7775), [recording `startScan(a3=0)` call](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L4177), and [BleManager `startScan` wrapper](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L21336). The exact lowered-call argument/receiver mapping is retained in [the raw-HBC alias audit](BLE_SCAN_DURATION_RAW_HBC_ALIAS_AUDIT_1.72.md).

## 4. Rebuild implications

- Treat Microphone quality as a recorder-creation option, not an Android sensor sampling period.
- Build the Microphone descriptor from current Settings once when starting a session; do not claim that generic setSensorSpeed reconfigures an active Expo Audio recorder.
- If the native application offers live microphone changes, implement them as an explicit audio segment transition: stop/finalize current media, create a recorder using the new quality, start a new segment and maintain monotonic metadata/file naming.
- Distinguish Microphone source enablement from microphone quality. Both are captured by the startup descriptor; no live path is proven for either.
- Build the active BLE source set at recording start, connect only discovered peripherals with valid decoders and preserve separate raw, metadata and decoded streams.
- Own BLE scan and connection handles in a recording-scoped resource registry. Stop scanning and disconnect GATT connections on every stop/error path, independent of CSV writer close success.
- Keep BLE notification cadence separate from Android SensorManager sampling periods. A generic app-side setting is not sufficient to change a peripheral's notification rate.
- Keep OS-level Bluetooth permissions, adapter state, scan limits, GATT failures and background execution behavior in scope; exclude original subscription/count restrictions.
- Keep the discovery and recording `startScan` calls separate: discovery passes the saved duration as explicit `a3`, while recording passes `a3=0`. Do not pass the duration to `getBluetoothSensors`; use the native 1.72 timeout contract rather than inferring units from the setting label.

Argument details and exact caller vectors are in [BLE_SCAN_DURATION_AND_RECORDING_ARGUMENTS_1.72.md](BLE_SCAN_DURATION_AND_RECORDING_ARGUMENTS_1.72.md). Discovery receives the saved duration as explicit `a3`; recording uses `a3=0`. The unit and auto-stop implementation are statically closed in [BLE_NATIVE_SCAN_TIMEOUT_1.72.md](BLE_NATIVE_SCAN_TIMEOUT_1.72.md); only physical-device timing remains open.

## 5. Runtime fixtures still required

| Fixture | Action during active recording | Observe |
|---|---|---|
| Microphone quality | Switch Lossy/Lossless/Loudness Only | Current recorder format/bitrate, current file, next checkpoint segment and next recording |
| Microphone enablement | Enable a disabled Microphone; disable an active one | Current audio recorder lifecycle, checkpoint continuation and next session |
| BLE source enablement | Enable a previously disabled peripheral stream; disable an active one | Current scan results, GATT connections, stream events and next session |
| BLE sampling speed | Change Bluetooth sampling-speed setting | Whether any GATT command/scan parameter changes and whether notification cadence changes |
| BLE scan duration | Run the nearby-device discovery scan with different saved durations; separately begin recording (whose `startScan(a3)` value is `0`) | Elapsed discovery scan behavior, recording scan lifetime and whether either scan is explicitly stopped; do not assume the settings value controls the recording scan |
| Stop/error | Stop with active BLE devices; inject a writer-close failure | stopScan and disconnectAll invocation/order, completion and any orphaned connections |

Static Hermes/Smali findings do not substitute for these physical-device observations.
