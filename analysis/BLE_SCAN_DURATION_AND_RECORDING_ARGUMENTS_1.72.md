# Bluetooth scan duration and recording/discovery call arguments — Android 1.72

**Target:** original Android Sensor Logger 1.72 only.  
**Status:** the Settings value and both `startScan` call-site argument vectors are statically distinguished. Raw HBC proves that `bleScan` forwards its first argument as the native `scan` call's second positional parameter. The alias from public `startScan` argument five to that nested helper argument remains unresolved; the exact native timeout behavior is not claimed.  
**Runtime:** no physical-device timing result is claimed.

## 1. Conclusion

The saved Bluetooth scanning-duration preference is **not** passed to `getBluetoothSensors`. It is passed as the **fifth positional argument** to the LoggerScreen discovery/list-refresh `startScan` call.

The normal recording-start coordinator makes a separate `startScan` call and passes **`0` as its fifth positional argument**. It does not read `getBluetoothScanningDuration` in the recovered startup function.

This closes the original attribution error and keeps the two scan paths separate. It does **not** yet prove that the manager interprets the fifth argument as milliseconds, seconds, a deadline, or a particular timeout policy.

## 2. Settings read and `getBluetoothSensors` arguments

The LoggerScreen Bluetooth-list/render helper performs these operations in order:

1. Calls `getRssiThreshold(state)`.
2. Calls `getBluetoothScanningDuration(state)`, parses the result with `parseInt`, and stores it in `_closure1_slot58`.
3. Calls `getDecodingEnabled(state)` and retains that result separately.
4. Calls `getBluetoothSensors(rssiThresholdValue, decodingEnabledValue)`.

The first argument to `getBluetoothSensors` is used in the helper's RSSI filter; the second controls decoding. The parsed scan-duration value is **not** either argument.

**Evidence:** [LoggerScreen setting reads](LOCAL_SETTINGS_SIDE_EFFECT_TRACE_1.72.md#L4342-L4349) and [the `getBluetoothSensors` call](LOCAL_SETTINGS_SIDE_EFFECT_TRACE_1.72.md#L1450145-L1450150). The helper itself begins at pseudo-source 652,081 in [the retained BleManager trace](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L20958).

## 3. Discovery/list-refresh `startScan` call

The LoggerScreen discovery button callback reads `_closure1_slot58` and invokes the manager in this order:

```text
startScan(
  undefined,                  // arg 1
  r17,                        // arg 2
  r16,                        // arg 3
  [],                         // arg 4
  _closure1_slot58,           // arg 5: parsed getBluetoothScanningDuration
  null,                       // arg 6
  1000,                       // arg 7 (arguments[6] in BleManager)
  r11                         // arg 8 (not referenced in recovered startScan body)
)
```

The same positional pattern appears in the second discovery callback. Thus the user-selected duration reaches **argument five**, not argument seven.

**Evidence:** discovery callback #1, pseudo-source 1,451,496–1,451,511; discovery callback #2, pseudo-source 1,451,671–1,451,686. See [the retained source windows](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L7775) and [the second callback](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L7950).

## 4. Recording-start `startScan` call

The normal recording coordinator builds its BLE inventory and calls `startScan` separately:

```text
startScan(
  undefined,                  // arg 1
  false,                      // arg 2
  noop,                       // arg 3
  bluetoothItems,              // arg 4
  0,                           // arg 5
  peripheralCallback,          // arg 6
  _env_r59_slot30,             // arg 7 (arguments[6] in BleManager)
  sameGattModeFlag             // arg 8
)
```

The fifth argument is the literal **0**. The seventh argument is the captured `_env_r59_slot30` object, which the recording coordinator later reads through its `FUSION_CATEGORIES` property. They are separate arguments and neither is the saved numeric scanning-duration getter.

**Evidence:** recording coordinator pseudo-source 1,442,011–1,442,012 obtains the manager method; the invocation is at 1,442,262, with the values assigned immediately above it at 1,442,258–1,442,261. The later `FUSION_CATEGORIES` access is at 1,442,839–1,442,842. See [the recording call and argument setup](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L3935) and [the captured-object use](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L4760).

## 5. What the retained `BleManager.startScan` body proves

The manager exposes an async `startScan(a0, a1, a2, a3, a4, a5)` wrapper and reads `arguments[6]` separately (pseudo-source 652,459–652,479). The fifth formal argument `a4` is copied into closure slot 4; the nested generator also retains it in a nested closure and evaluates a non-null branch (pseudo-source 652,584–652,604 and 652,675–652,700). That establishes capture/presence handling, but not yet the final helper argument identity.

The nested generator invokes its environment's slot-30 helper with `_env_r18_slot3` (pseudo-source 652,602–652,604). That helper resolves to the local `bleScan` function defined at pseudo-source 652,959–652,985. **The recovered pseudo-source does not expose a proven alias from the captured public `a4` value to `_env_r18_slot3`.** The value passed into `bleScan` is therefore known, but its identity relative to discovery argument five remains unresolved in the available decompilation. Do not infer the identity from matching closure-slot numbers.

The separate `bleScan(a0)` helper builds Android scan options (`Sticky`, `Balanced`, `AllMatches`, `ALL_SUPPORTED`, `legacy:false`) and calls `BleManager.default.scan([], a0, true, options)` (pseudo-source 652,959–652,983). It does not place a duration field in the Android options object. Historical `react-native-ble-manager` wrappers expose the signature `scan(serviceUUIDs, seconds, allowDuplicates, scanningOptions)`; both the 6.2.4 and 6.6.5 wrapper sources forward the second positional argument as `seconds` to the native module ([6.2.4 BleManager.js](https://app.unpkg.com/react-native-ble-manager@6.2.4/files/BleManager.js), [6.6.5 BleManager.js](https://app.unpkg.com/react-native-ble-manager@6.6.5/files/BleManager.js)). This establishes the library-level meaning of `a0` **if** the APK bundles that wrapper contract; the exact package version is not independently identified in the checked-in evidence.

Raw-HBC confirmation from Actions artifact 17658805313: async `startScan` wrapper **#15056** is at `0x005f6cdd`; its generator factory **#26078** is at `0x00739a89`, and generator body **#32813** is at `0x008387ed`. The wrapper stores its public fifth argument (`a4`) in its own environment slot 4. In #32813, the eventual `bleScan` call loads the helper from module-environment slot 30 and supplies a value loaded from an intermediate nested environment's slot 3; the available captured-environment chain does not prove that intermediate slot 3 is the wrapper's slot 4. The helper **#15058** at `0x005f6d1d` loads the native `scan` function, reads its first explicit argument with `LoadParam position 1`, then calls `scan([], firstArgument, true, options)`. This settles the helper-to-native positional forwarding but not the public-argument-to-helper alias. Do not equate slot 3 and slot 4 by name or by coincidental slot numbering.

The current upstream API documentation describes `seconds` as scan duration and says zero/unset scans until `stopScan()` is called ([current methods reference](https://innoveit.github.io/react-native-ble-manager/methods/#scan-scanningoptions)). Treat this as corroborating library documentation, not direct proof of Sensor Logger 1.72 runtime behavior or of the unresolved `a4 → _env_r18_slot3` alias.

The recovered `startScan` body does **not** show a direct `setTimeout`/timer call using the fifth argument. The nearby `setTimeout` at pseudo-source 649,624 belongs to the separate `connectPeripheral` flow; it must not be attributed to scan duration. The manager's separate `stopScan` method explicitly resets local scan state and calls the native `stopScan` (pseudo-source 652,991–653,014).

**Static boundary:** discovery passes the saved setting as public argument five; recording passes literal zero in that same position. The local scan helper passes a value as the library's positional seconds parameter, but the retained pseudo-source does not prove that this value is the public fifth argument. Therefore the unit can be described at the library boundary, but the setting-to-native-duration alias and the APK's actual finite/indefinite timeout behavior remain partial. Do not implement a presumed deadline until raw HBC closure metadata or a runtime measurement closes it.

## 6. Rebuild and validation contract

- Keep the discovery scan and recording BLE scan as separate operations.
- Do not pass the stored discovery duration to `getBluetoothSensors`; its first arguments are RSSI threshold and decode enablement.
- Do not silently substitute the discovery duration for the recording call's fifth argument, which is statically `0`.
- Do not infer the meaning of the recording call's seventh object argument from the discovery duration.
- Resolve the `a4 → _env_r18_slot3` closure alias from raw HBC environment metadata if available; otherwise keep it explicitly unresolved.
- Runtime-test discovery scan timing, recording scan lifetime and stop behavior independently. Record device, Android version, configured value, observed elapsed time and explicit stop invocation.
- Keep Android Bluetooth permissions, adapter state, OS scan restrictions and GATT failure handling in scope; do not reproduce product entitlement/count restrictions.

## 7. Source index

- [Settings reads and `getBluetoothSensors` arguments](LOCAL_SETTINGS_SIDE_EFFECT_TRACE_1.72.md#L4342-L4359)
- [BleManager `getBluetoothSensors` and `startScan` implementation](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L20958)
- [Recording `startScan` call](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L3935)
- [Discovery button `startScan` call](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L7775)
- [Second discovery callback](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L7950)
- [BleManager `bleScan` and `stopScan`](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L21840)
