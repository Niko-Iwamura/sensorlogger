# Bluetooth scan duration and recording/discovery call arguments — Android 1.72

**Target:** original Android Sensor Logger 1.72 only.  
**Status:** STATIC CLOSED for the saved-setting → public call → native BLE timeout path. Raw HBC closes the argument/closure chain; retained 1.72 native Smali closes the unit and timeout implementation. Physical-device scan timing remains runtime-open.  
**Runtime:** no physical-device timing result is claimed.

## 1. Conclusion

The saved Bluetooth scanning-duration preference is **not** passed to `getBluetoothSensors`. It is passed to the discovery/list-refresh `startScan` call as the **fourth explicit JavaScript argument (`a3`)**.

The low-level decompiler rendering includes an initial `undefined` receiver before the seven explicit values. That receiver is not a public `startScan` parameter. Counting it as argument one caused the earlier “fifth argument” description; the public parameter is `a3`, the fourth explicit argument.

The normal recording-start coordinator makes a separate `startScan` call and supplies **`0` in the same explicit `a3` position**. The native implementation treats positive values as seconds and schedules an automatic stop; zero skips the timeout thread and leaves the scan active until explicit teardown.

## 2. Settings read and `getBluetoothSensors` arguments

The LoggerScreen Bluetooth-list/render helper performs these operations in order:

1. Calls `getRssiThreshold(state)`.
2. Calls `getBluetoothScanningDuration(state)`, parses the result with `parseInt`, and stores it in `_closure1_slot58`.
3. Calls `getDecodingEnabled(state)` and retains that result separately.
4. Calls `getBluetoothSensors(rssiThresholdValue, decodingEnabledValue)`.

The first argument to `getBluetoothSensors` is used in the helper's RSSI filter; the second controls decoding. The parsed scan-duration value is **not** either argument.

**Evidence:** [LoggerScreen setting reads](LOCAL_SETTINGS_SIDE_EFFECT_TRACE_1.72.md#L4342-L4349) and [the `getBluetoothSensors` call](LOCAL_SETTINGS_SIDE_EFFECT_TRACE_1.72.md#L1450145-L1450150). The helper itself begins at pseudo-source 652,081 in [the retained BleManager trace](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L20958).

## 3. Discovery/list-refresh `startScan` call

The LoggerScreen discovery callbacks #35949 and #35951 load the saved value into register `r14` and invoke the manager call in this order:

```text
startScan(
  undefined,                  // lowered receiver / this, not a formal argument
  r17,                        // a0
  r16,                        // a1
  [],                         // a2
  _closure1_slot58,           // a3: parsed getBluetoothScanningDuration
  null,                       // a4
  1000,                       // a5
  r11                         // arguments[6]: seventh explicit value
)
```

Thus the saved duration is the **fourth explicit argument, a3**. The same mapping appears in both discovery callbacks.

**Evidence:** raw HBC callers #35949 and #35951 in [the generated raw-HBC alias audit](BLE_SCAN_DURATION_RAW_HBC_ALIAS_AUDIT_1.72.md); pseudo-source windows 1,451,496–1,451,511 and 1,451,671–1,451,686 in [the retained source trace](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L7775).

## 4. Recording-start `startScan` call

The normal recording coordinator builds its BLE inventory and calls `startScan` separately. Its low-level call has the same receiver-plus-seven-values shape:

```text
startScan(
  undefined,                  // lowered receiver / this
  false,                      // a0
  noop,                       // a1
  bluetoothItems,              // a2
  0,                           // a3
  peripheralCallback,          // a4
  _env_r59_slot30,             // a5
  sameGattModeFlag             // arguments[6]
)
```

The recording call supplies literal **0 in a3**. The captured object and GATT-mode flag are separate later arguments; neither is the saved numeric scanning-duration getter.

**Evidence:** recording coordinator pseudo-source 1,442,011–1,442,012 obtains the manager method; the invocation is at 1,442,262, with values assigned immediately above it at 1,442,258–1,442,261. The later `FUSION_CATEGORIES` access is at 1,442,839–1,442,842. See [the recording call and argument setup](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L3935) and [the captured-object use](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L4760).

## 5. Raw-HBC closure proof

The checked-in HBC evidence closes the full identity chain:

1. Discovery callers #35949 and #35951 load the saved preference into `r14`, then invoke `startScan` with an undefined receiver plus seven explicit values. The saved value is `a3).
2. Async wrapper #15056 reifies its arguments and passes the receiver separately into the async-iterator machinery.
3. Generator factory #26078 copies explicit arguments `a0`–`a5` into environment slots 0–5, and carries the seventh explicit value from `arguments[6]` into slot 6.
4. On first execution, generator #32813 creates a nested environment and copies parent slots 0–6 one-to-one. At offsets `0x016c`–`0x0174`, it loads the captured helper from environment slot 30 and supplies nested-environment slot 3 as the helper's first explicit argument.
5. The copied slot 3 is the caller's `a3`, i.e. the saved duration. This closes the earlier apparent slot-3/slot-4 mismatch, which came from counting the lowered receiver as an explicit parameter.
6. Helper #15058 (`bleScan`) loads its first explicit parameter and calls native `scan([], a0, true, options)`. The saved discovery duration therefore reaches native `scan` argument two.

**Static HBC conclusion: CLOSED.** See [BLE scan-duration raw-HBC alias audit](BLE_SCAN_DURATION_RAW_HBC_ALIAS_AUDIT_1.72.md) for the complete caller, wrapper, generator and helper bytecode windows.

## 6. Native 1.72 timeout implementation

The exact 1.72 base-APK Smali is retained in [the native BLE timeout report](BLE_NATIVE_SCAN_TIMEOUT_1.72.md):

- `BleManager.scan` has the bridge signature `scan(ReadableArray, double, boolean, ReadableMap, Callback)`. Its second argument is the duration value.
- The method converts the double to an integer using `double-to-int`. After starting Android's `BluetoothLeScanner.startScan(...)`, it creates a `dv1` timeout thread only when the converted integer is positive.
- `dv1.run()` multiplies the integer by 1000 and passes the result to `Thread.sleep`. The duration is therefore interpreted as **whole seconds** by the native implementation; fractional input is truncated before the timer is started.
- When the sleep ends, the thread dispatches the stop operation to the UI thread. The handler checks that its scan-generation token is still current and Bluetooth is ON; it then calls Android `BluetoothLeScanner.stopScan(callback)` when the scanner exists, updates scan state and emits `onStopScan` with status 10.
- A zero or negative value does not create the timeout thread. The scan remains active until an explicit `stopScan` call. The normal recording path's `a3 = 0` therefore deliberately has no native auto-stop timer and relies on recording teardown.
- An interrupted timeout thread still falls through to the UI-thread stop dispatch. A stale timeout is ignored when a newer scan has advanced the generation token.

**Static native conclusion: CLOSED.** The APK itself establishes the unit and stop mechanism; no inference from a historical third-party package signature is needed.

## 7. Rebuild and validation contract

- Keep discovery scan and recording BLE scan as separate operations.
- Preserve the native semantic distinction: positive seconds request a bounded scan; zero leaves it running until explicit teardown.
- Do not pass the stored discovery duration to `getBluetoothSensors`; its arguments remain RSSI threshold and decode enablement.
- Do not copy the original app's input range as a product limit. Apply representability and real platform/resource constraints only.
- Make timeout cancellation/generation handling explicit so an older timeout cannot stop a newer scan.
- Runtime-test discovery scan timing, recording scan lifetime and stop behavior independently. Record device, Android version, configured value, observed elapsed time and explicit stop invocation.
- Keep Android Bluetooth permissions, adapter state, OS scan restrictions and GATT failure handling in scope; do not reproduce product entitlement/count restrictions.

## 8. Source index

- [Settings reads and `getBluetoothSensors` arguments](LOCAL_SETTINGS_SIDE_EFFECT_TRACE_1.72.md#L4342-L4359)
- [BleManager `getBluetoothSensors` and `startScan` implementation](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L20958)
- [Recording `startScan` call](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L3935)
- [Discovery button `startScan` calls](ACTIVE_RECORDING_SETTINGS_SOURCE_TRACE_1.72.md#L7775)
- [Raw-HBC public-argument-to-helper proof](BLE_SCAN_DURATION_RAW_HBC_ALIAS_AUDIT_1.72.md)
- [Native `BleManager.scan`, timer and guarded stop implementation](BLE_NATIVE_SCAN_TIMEOUT_1.72.md)
