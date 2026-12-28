# Bluetooth scan duration and recording/discovery call arguments — Android 1.72

**Target:** original Android Sensor Logger 1.72 only.  
**Status:** the Settings value and both `startScan` call-site argument vectors are statically distinguished. The manager's exact fifth-argument unit/timeout implementation remains partial; native scan options and explicit stop path are separately traced.  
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

The manager exposes an async `startScan(a0, a1, a2, a3, a4, a5)` wrapper and reads `arguments[6]` separately (pseudo-source 652,459–652,479). The fifth formal argument `a4` is copied into its closure. In the retained nested generator, the corresponding value is copied into the nested environment and a non-null branch is evaluated (pseudo-source 652,584–652,604). This proves the wrapper consumes the supplied value, but not how that value affects scan timing.

The recovered `startScan` body does **not** show a direct `setTimeout`/timer call using that fifth argument. The nearby `setTimeout` at pseudo-source 649,624 belongs to the separate `connectPeripheral` flow; it must not be attributed to scan duration.

The separate `bleScan` helper builds Android scan options (`Sticky`, `Balanced`, `AllMatches`, `ALL_SUPPORTED`, `legacy:false`) and calls the native BLE `scan` API (pseudo-source 652,959–652,983). No duration field is included in that native options object. The manager's `stopScan` method explicitly resets local scan state and calls the native `stopScan` (pseudo-source 652,991–653,014).

**Static boundary:** the discovery preference reaches the discovery manager's fifth argument; recording supplies zero in the same position; the manager captures/checks the value but the exact time unit and stop-deadline behavior are not closed by the retained implementation window. Do not copy a presumed timeout into the rebuild until it is proven or measured.

## 6. Rebuild and validation contract

- Keep the discovery scan and recording BLE scan as separate operations.
- Do not pass the stored discovery duration to `getBluetoothSensors`; its first arguments are RSSI threshold and decode enablement.
- Do not silently substitute the discovery duration for the recording call's fifth argument, which is statically `0`.
- Do not infer the meaning of the recording call's seventh object argument from the discovery duration.
- Runtime-test discovery scan timing, recording scan lifetime and stop behavior independently. Record device, Android version, configured value, observed elapsed time and explicit stop invocation.
- Keep Android Bluetooth permissions, adapter state, OS scan restrictions and GATT failure handling in scope; do not reproduce product entitlement/count restrictions.

## 7. Source index

- [Settings reads and `getBluetoothSensors` arguments](LOCAL_SETTINGS_SIDE_EFFECT_TRACE_1.72.md#L4342-L4359)
- [BleManager `getBluetoothSensors` and `startScan` implementation](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L20958)
- [Recording `startScan` call](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L3935)
- [Discovery button `startScan` call](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L7775)
- [Second discovery callback](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L7950)
- [BleManager `bleScan` and `stopScan`](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L21840)
