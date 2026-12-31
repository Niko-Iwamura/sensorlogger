# Sensor Logger Android 1.72 — background lifecycle and wake-lock contract

**Target:** original Android Sensor Logger 1.72 only.

**Purpose:** distinguish real Android foreground-service, sensor lifecycle, wake-lock and screen-awake requirements from UI preferences. This is static source reconstruction, not a physical-device runtime test.

**Implementation scope:** only real OS/permission, hardware/API, shell/process and filesystem constraints remain. Subscription tiers and app-imposed product restrictions are excluded.

## 1. Three separate "keep awake" mechanisms

Do not combine these into one generic boolean.

### A. Keep Awake — display awake and brightness

The LoggerScreen source defines:
- keepAwakeOn(mode, proximityLock) at HBC pseudo-source **1,440,056**.
- keepAwakeOff(mode) at **1,440,172**.
- On activation, the handler calls native setProximityLock(proximityLock), then—unless mode is Off—calls Expo Keep Awake activateKeepAwakeAsync().
- For modes other than simple On, it also calls Expo Brightness setBrightnessAsync(0).
- On deactivation, it turns Proximity Lock off, clears the outstanding interaction timeout if present, calls deactivateKeepAwake() unless mode is Off, and restores system brightness for non-On modes.
- UI values are Off, On, On & Dim, and On & Black; the setter persists the selected string.

The user-interaction handler handleUserInteraction is at **1,450,169** and is passed as the root View's onTouchStart callback at **1,450,246–1,450,250**. It checks a shared mode variable, restores system brightness on interaction, clears/replaces its timer, and after **5 seconds** sets brightness to zero for On & Dim / On & Black; the Black branch additionally enables a separate overlay/state flag. Exact rendered appearance remains a visual/runtime validation item.

**Static call wiring — both recording lifecycle callbacks are established against raw HBC:** the earlier slot assignment was wrong. In the enclosing LoggerScreen environment, `_closure0_slot131` is `disconnectMqtt`, `_closure0_slot143` is the shared Keep Awake mode state, `_closure0_slot144` is `keepAwakeOn`, and `_closure0_slot145` is `keepAwakeOff`.

- **Start:** `runRecordingStart` reads `getKeepAwake()` and `getProximityLock()`, loads environment slot **144**, then invokes that captured function with both values. Raw HBC generator **#35908** shows the slot-144 load and call at assembly lines **1,505,987–1,505,992**; the enclosing function stores compiled helper **#21608 (`keepAwakeOn`)** into slot 144 at raw assembly line **256,357**.
- **Stop:** the stop path reads `getKeepAwake()` and invokes a captured `_closure1_slot145` at pseudo-source **1,444,709–1,444,711**. Raw HBC resolves its async chain as **#35911 → #38117 → #39139 → #39638**. The inner generator **#39638** loads parent-environment slot **145** at raw assembly line **1,672,047**, loads the current Keep Awake mode at **1,672,048**, and invokes that captured function with **Call2** at **1,672,049**. The enclosing environment stores compiled helper **#21609 (`keepAwakeOff`)** at slot 145 at raw assembly line **256,359**. Thus the stop-side helper wiring is also statically established.

The earlier conclusion that the Keep Awake / Proximity Lock helpers were dead or unwired is withdrawn. LoggerScreen's render body is not itself the caller; the recording lifecycle coordinators invoke the helpers. Physical wake-lock support, successful acquire/release, dim/black rendering, brightness restoration and lifecycle cleanup remain runtime-validation items.

**Rebuild guidance:** the original 1.72 recording lifecycle statically wires both the Keep Awake activation and deactivation helpers. Preserve separate state and cleanup for display-awake, brightness/overlay behavior, Proximity Lock and the background CPU partial wake lock. Validate physical support and all success/failure/lifecycle paths on-device; no product-tier check belongs in these paths.

### B. Proximity Lock — screen-off proximity wake lock

Native file:
analysis/original-apk-1.72/native-smali/acquisition/smali/com/reactlibrary/ReactNativeBackgroundSensorsModule.smali

Evidence:
- initialize(), lines **8670–9347**, obtains Android PowerManager.
- It calls isWakeLockLevelSupported(0x20) at **8862**. Only when supported does it create newWakeLock(0x20, "sl:screenlock") at **8878** and retain it as proximityWakeLock at **8886**. Wake-lock level 0x20 is PROXIMITY_SCREEN_OFF_WAKE_LOCK.
- Native setProximityLock(boolean), **12259–12319**, is a no-op if the device did not expose a supported wake lock. Otherwise it acquires only when asked to enable and the lock is not already held; it releases only when asked to disable and the lock is held.
- The Settings row persists a separate proximityLock boolean. It is not the Keep Awake mode setter.

This is a genuine hardware/platform capability, not a paid feature or arbitrary product restriction.

**Rebuild guidance:** query platform support and handle unsupported devices as an unavailable capability. Make acquire/release idempotent and guarantee cleanup on end, cancellation, error and module/service teardown. No product-tier check belongs here.

### C. Background recording — CPU partial wake lock

The same native module:
- Checks isWakeLockLevelSupported(1) in initialize(), line **8891**.
- When supported, creates newWakeLock(1, "sl:cpulock") at **8907**, stored as cpuWakeLock at **8915**. Level 1 is PARTIAL_WAKE_LOCK.
- startRecordingBackground(...), **12648–13131**, acquires the CPU wake lock if available and not already held (**12669–12689**).
- stopRecordingBackground(), **13361–13468**, releases the lock if held (**13367–13387**) and stops the location/sensor callback layer and service.

This CPU lock is independent of screen awake and proximity lock: it prevents CPU sleep while the app intentionally runs background acquisition, but it does not keep the display on.

## 2. Foreground service and OS permission behavior

Native file:
analysis/original-apk-1.72/native-smali/acquisition/smali/com/reactlibrary/ReactNativeBackgroundSensorsModule.smali

### Starting the background path

startRecordingBackground(...) at **12648–13131**:
1. Acquires the partial CPU wake lock if supported and not already held.
2. Receives the interval/period argument as a double. A non-negative value is converted to a long; otherwise it falls back to **100 ms**. It stores both the corresponding interval in milliseconds and the period in milliseconds in native shared state.
3. Passes the requested sensor list into the native sensor module.
4. Checks location permissions through hasLocationPerms (**12763**). When that check fails, the code calls the ordinary in-process sensor-start path and returns without starting the background service. This branch is an OS permission decision, not a product quota.
5. Otherwise marks BackgroundService.b active and starts BackgroundService. API 26+ uses the foreground-service start helper (**12852**); older versions call startService (**12861**).
6. If service startup throws, it logs “Not allowed to start foreground service”, resets the service-active flag and falls back to the in-process sensor start path (**12871–12904**).

A subtle source-derived point: the CPU lock is acquired before the permission and service-start branches. The exact release path for every failed-start branch must be handled deliberately in the rewrite rather than copied blindly.

### Foreground notification and service type

Native file:
analysis/original-apk-1.72/native-smali/acquisition/smali/com/reactlibrary/BackgroundService.smali

onStartCommand(Intent, int, int) is at lines **143–867**:
- A null Intent returns integer **2** (START_NOT_STICKY).
- API 26+ creates/registers a notification channel before starting foreground.
- Notification title and description come from Intent extras, defaulting to Recording and Sensors are being recorded.
- It creates a PendingIntent to reopen MainActivity and builds an ongoing recording notification.
- It checks RECORD_AUDIO permission. When granted it requests foreground service types **0x88** (location + microphone); without it, **0x08** (location only).
- If Android rejects microphone foreground promotion with SecurityException, it logs the fallback and retries location-only. Other failures are logged.

The app therefore treats microphone FGS availability as conditional: location-only recording may continue when microphone permission/type promotion is unavailable. The rewrite must use the current OS's actual foreground-service permission/type requirements, not reproduce stale numeric policy across Android releases.

### Stop, process and Activity lifecycle

In ReactNativeBackgroundSensorsModule.smali:
- onHostPause(), **9853–9942**, pauses the native location/sensor loop only when the module believes it is recording and BackgroundService.b is not active. It sets didPause and calls Llz7.l().
- onHostResume(), **9944–9985**, calls Llz7.k() when didPause is true.
- onHostDestroy(), **9752–9825**, stops the native location/sensor loop and ends a stored headless task if present. This method does not itself call setProximityLock(false).
- stopRecordingBackground(), **13361–13468**, releases CPU lock, stops native acquisition, clears the foreground-service-active flag and calls stopService.

In BackgroundService.smali:
- onDestroy(), **111–141**, calls the native stop hook Llz7.l().
- onTaskRemoved(), **869–968**, also calls Llz7.l(), stops its own service, and explicitly kills the application process. This is original-app task-removal behavior, not an Android requirement. Do not mistake the explicit process kill for a required foreground-service rule; choose interrupted-recording behavior separately.
- onStartCommand returns START_NOT_STICKY. The service asks Android not to automatically recreate it after process loss.

The native Llz7.k() method (**3409–3550**) initializes recording timestamp bases, resets native event buffers/state, marks acquisition active and registers the configured sensor set. Llz7.l() (**3685–4472**) removes location updates, unregisters the sensor listener, flushes pending event data where bridge state permits, removes scheduled callbacks and quits its HandlerThread.

## 3. Start Recording on Boot — Android receiver and deep-link path documented statically

The original 1.72 chain is now established across Settings/Hermes, the decoded manifest, the custom receiver Smali and the application deep-link handler.

1. **Settings state and marker writer**
   - The Settings switch persists `recordOnBoot` through `setRecordOnBoot` around pseudo-source lines **1,186,641–1,186,644**.
   - When disabled, it calls `safeUnlink` on `DocumentDir + "/boot"` (lines **1,186,648–1,186,650**, path construction **1,187,058–1,187,061**).
   - The named `setupRecordOnBoot` routine begins around **1,173,587**. Its clear branch calls `setRecordOnBoot(..., undefined)` around **1,173,631–1,173,634**; its write branch calls filesystem `writeFile` with UTF-8 payload `sensorlogger://boot` around **1,173,639–1,173,644**.
   - The enabled Settings path invokes captured `_closure1_slot53` around **1,186,709–1,186,710**, after an original Study/subscription branch. That product gate is outside rebuild scope. The raw-HBC proof closes the binding: Settings component #2516 stores helper #18668 in parent slot 53, renderer #18701 captures the same environment, and callback chain #28839 → #35287 → #37880 loads ancestor slot 53 and invokes it. See [Record-on-Boot closure proof](RECORD_ON_BOOT_CLOSURE_CHAIN_1.72.md).

2. **Manifest registration**
   - The decoded original **1.72** manifest declares `android.permission.RECEIVE_BOOT_COMPLETED`.
   - It declares `com.reactlibrary.SenBootReceiver` as enabled and exported, with an `android.intent.action.BOOT_COMPLETED` filter.
   - This is the app-specific Sensor Logger receiver. The other boot-action receivers in the manifest belong to notification and WorkManager dependencies.

3. **Receiver behavior**
   - `SenBootReceiver.onReceive()` checks the received action for `BOOT_COMPLETED`.
   - It constructs `File(context.getFilesDir(), "boot")`; if absent, it returns.
   - If present, it reads the file text through `d23.n(File)`, parses it as a URI, creates an `ACTION_VIEW` Intent, adds `FLAG_ACTIVITY_NEW_TASK`, and calls `context.startActivity()`.
   - The receiver does not itself start the foreground service or register sensors. Its role is boot-broadcast → marker read → Activity/deep-link launch.

4. **JavaScript deep-link behavior and LoggerScreen action consumer**
   - The app URL handler at pseudo-source **689,360** recognizes the `sensorlogger://boot` prefix.
   - That branch calls the parent-scope function named `setAutoStart` with the literal action `"toggle"`, then navigates to `TopLevelTabBar` / `Logger`.
   - Sibling `sensorlogger://start` and `sensorlogger://stop` branches call the same `setAutoStart` function with `"start"` and `"stop"` respectively.
   - `setAutoStart` writes the supplied string to a shared object’s `action` field, then calls the object’s `internalClear` method with an updater that increments its value. This publishes the pending action; it does not itself call recording start/stop.
   - LoggerScreen's first state hook initializes the current-recording Boolean to `false` at pseudo-source **1,446,507–1,446,522**. Its action consumer at **1,448,798–1,448,843** reads and clears `autoStart.action`.
   - The consumer is idempotent for explicit actions: `"start"` is ignored when already recording; `"stop"` is ignored when not recording. `"toggle"` proceeds regardless of current state.
   - The effect dispatches to `toggleRecording` with the current-recording Boolean. That helper at **1,440,212–1,440,364** routes `false` to `runRecordingStart` (helper slot `_closure0_slot148`, named at **1,440,554**) and `true` to `toggleRecordingEnd` (helper slot `_closure0_slot155`, declared at **1,444,324** and assigned at **1,444,835**).
   - Therefore the boot URI reaches the normal recording-start coordinator when LoggerScreen is inactive/not recording. If the screen state is already recording, the same `"toggle"` action routes to its normal end path. The receiver itself still does not start the foreground service or register sensors.

**Directory mapping is now statically confirmed:** original 1.72 RNBlobUtil helper `Ll37.d(ReactApplicationContext)` calls `Context.getFilesDir()`, takes its absolute path and inserts it in the directory map under `DocumentDir` (retained in `native-smali/boot-support/l37.smali`). Thus Settings `DocumentDir/boot` and receiver `File(context.getFilesDir(), "boot")` are the same app-private path. The complete reconstructed static chain is now recovered through the LoggerScreen start/end coordinator. Together with the raw-HBC closure proof, the complete Settings → marker → receiver → deep-link → LoggerScreen start/end coordinator is now statically closed. Static source analysis does not prove runtime boot delivery, Android Activity-launch eligibility or successful recording start on a physical device.

**Rebuild scope:** do not reproduce the original Study/subscription gate. Any boot-start feature should be implemented as a local opt-in using current Android OS rules, permission/state restoration and failure-safe acquisition startup; do not copy the original receiver's exported state or launch behavior without a separate platform/security review.

## 4. Rebuild decisions

| Concern | Treatment |
|---|---|
| Keep screen awake during capture | Original 1.72 recording start and stop both statically invoke the captured `keepAwakeOn` / `keepAwakeOff` helpers. Actual display behavior and device support remain runtime-open. |
| Dim/black after inactivity | Helper wiring is statically established; the touch handler restores brightness on interaction and schedules the five-second dim/black path. Validate visual rendering, timing and restoration at runtime. |
| Proximity Lock | Recording start passes the persisted `proximityLock` value to `keepAwakeOn`; recording stop calls `keepAwakeOff`, which releases it. Native support is conditional on `isWakeLockLevelSupported(0x20)`; actual device support/acquire/release remain runtime-open. |
| CPU wake lock during background acquisition | Use a partial wake lock only while the background acquisition service requires it; release on stop/failure/destroy. |
| Foreground service | Use current Android service types, notification/channel and permission checks; distinguish location-only from microphone capture. |
| Process death / task swipe | Do not copy the original explicit process-kill as an OS requirement. Decide interrupted-recording recovery independently. |
| Start Recording on Boot | Static path closed: Settings callback → `setupRecordOnBoot` → marker → enabled/exported `SenBootReceiver` on BOOT_COMPLETED → same `DocumentDir/filesDir` marker → ACTION_VIEW deep link → `setAutoStart(toggle)` → LoggerScreen action consumer → `runRecordingStart` when idle. Physical broadcast/launch/permission/service behavior remains runtime-open. |
| Paid/free or quota logic | Never implement. It is entirely outside this rebuild contract. |

## 5. Static evidence references

- [1.72 ReactNativeBackgroundSensorsModule Smali](original-apk-1.72/native-smali/acquisition/smali/com/reactlibrary/ReactNativeBackgroundSensorsModule.smali)
- [1.72 BackgroundService Smali](original-apk-1.72/native-smali/acquisition/smali/com/reactlibrary/BackgroundService.smali)
- [1.72 native acquisition manager Smali](original-apk-1.72/native-smali/acquisition/smali/lz7.smali)
- [1.72 local settings side-effect trace](LOCAL_SETTINGS_SIDE_EFFECT_TRACE_1.72.md)
- [1.72 local settings control trace](LOCAL_SETTINGS_CONTROL_TRACE_1.72.md)

The Hermes positions above are reconstructed pseudo-source locations; the Smali line ranges refer to checked-in decompiler text files. No device runtime result is claimed.
