# Android activity-recognition pipeline — 1.71 / 1.72

**Status:** core live event path statically traced; no runtime validation.  
**Evidence:** DEX method/code-item analysis of base APK classes2.dex, cross-checked against classes.dex and binary AndroidManifest.xml for both versions.  
**Version comparison:** normalized instruction streams and referenced symbols match for the traced module, receivers, and event-store methods.

## 1. Main result

Sensor Logger's Android Activity source is not an Android SensorManager sensor. It uses Google Play services Activity Recognition:

MotionActivityTrackerModule → ActivityRecognitionClient.requestActivityUpdates(3000 ms, PendingIntent) → dynamic BroadcastReceiver → sendEvent("onMotionStateChange", event) → JS subscriber

The module's active receiver emits one event from the first probable activity in each ActivityRecognitionResult. It does not emit a true ENTER/EXIT pair: the native code always sets TransitionType.ENTER.

A second, manifest-declared receiver writes a simplified event to MotionEventStore JSONL files, but that path is not demonstrated to be reachable from the module's PendingIntent: the manifest receiver has no intent-filter, the PendingIntent is package-scoped but implicit (action + setPackage, no explicit component), and no DEX code references the receiver class directly. MotionEventStore.readAllAndClear also has no direct invocation in either DEX. Treat this store as dormant/legacy until runtime evidence proves otherwise; do not make it the rebuild's primary Activity event source.

## 2. Source anchors

The APK's R8-obfuscated class names are stable between 1.71 and 1.72. The following are exact DEX code-item anchors (offsets are byte offsets in the respective classes2.dex files; code-unit counts are instruction counts):

| Class / method | 1.71 code offset | 1.72 code offset | Code units |
|---|---:|---:|---:|
| MotionActivityTrackerModule.checkPermissions | 0x2d085c | 0x2d091c | 26 |
| MotionActivityTrackerModule.startActivityMonitoring | 0x2d08d8 | 0x2d0998 | 74 |
| MotionActivityTrackerModule.stopActivityMonitoring | 0x2d097c | 0x2d0a3c | 72 |
| MotionActivityTrackerModule.registerReceiver | 0x2d0a98 | 0x2d0b58 | 55 |
| MotionActivityTrackerModule$registerReceiver$1.onReceive | 0x2d00a8 | 0x2d0168 | 185 |
| MotionActivityUpdatesReceiver.onReceive | 0x2d0b90 | 0x2d0c50 | 110 |
| MotionEventStore.append | 0x2d1064 | 0x2d1124 | 77 |
| MotionEventStore.readAllAndClear | 0x2d0e34 | 0x2d0ef4 | 232 |
| MotionActivityTrackerModule.definition | 0x2d03e4 | 0x2d04a4 | 392 |

The module also contains MotionActivityTrackerModule$definition$lambda$8$$inlined$Function$5.invoke([Object]), which builds and sends the JS event. Its normalized code is identical in both APKs.

The workflow has been updated to retain the package's complete Smali in a future extraction artifact. The current report uses DEX code-item offsets because the earlier P1 artifact did not include these package files.

## 3. Permission and lifecycle

- Manifest declares android.permission.ACTIVITY_RECOGNITION and com.google.android.gms.permission.ACTIVITY_RECOGNITION.
- checkPermissions() returns granted on Android API levels below 29 without requiring the runtime permission.
- On API 29+, it checks android.permission.ACTIVITY_RECOGNITION; the module's permission-status mapping distinguishes authorized, denied, unavailable and not-yet-determined states.
- startActivityMonitoring() returns an unauthorized result if the permission check is not granted.
- The module checks Google Play services availability as part of its availability path.
- OnCreate registers the dynamic receiver; OnDestroy unregisters it; OnActivityEntersForeground re-registers it if the receiver is absent.
- registerReceiver() creates an IntentFilter for com.motionactivitytracker.ACTIVITY_TRANSITION. It uses a compatibility helper on newer Android versions and the platform registration path on older versions.
- unregisterReceiver() removes the registered receiver and clears the stored receiver reference.

### Request and stop

getPendingIntent() constructs an Intent with action com.motionactivitytracker.ACTIVITY_TRANSITION, scopes it with setPackage(context.packageName), and wraps it in PendingIntent.getBroadcast.

startActivityMonitoring() obtains the Google Play services ActivityRecognition client and calls the API shape corresponding to:

    requestActivityUpdates(3000L, pendingIntent)

The 3000 ms value is a fixed native constant, not the user-configured CSV sample frequency. Success and failure task listeners log registration outcomes.

stopActivityMonitoring() calls the corresponding:

    removeActivityUpdates(pendingIntent)

Despite the action's name containing ACTIVITY_TRANSITION, this is the periodic ActivityRecognitionResult API, not the ActivityTransitionRequest API.

## 4. Live event payload and classification

MotionActivityTrackerModule$registerReceiver$1.onReceive:

1. Checks that the intent contains com.google.android.location.internal.EXTRA_ACTIVITY_RESULT.
2. Extracts ActivityRecognitionResult and checks that its probable-activity list is non-empty.
3. Reads only element zero — the most probable DetectedActivity.
4. Reads its activity type and confidence.
5. Reads the result timestamp.
6. Builds the event and calls the Expo event emitter with onMotionStateChange.

The event fields are:

| Field | Value |
|---|---|
| state | lower-case ActivityType enum name |
| transitionType | ordinal of TransitionType.ENTER; always 0 |
| confidence | ordinal of Confidence enum |
| timestamp | ActivityRecognitionResult timestamp, milliseconds |

Activity type mapping from Google DetectedActivity integer codes:

| DetectedActivity code | ActivityType |
|---:|---|
| 0 | AUTOMOTIVE |
| 1 | CYCLING |
| 2 | WALKING |
| 3 | STATIONARY |
| 4 | UNKNOWN |
| 5 | TILTING |
| 7 | WALKING |
| 8 | RUNNING |
| Other | UNKNOWN |

Confidence is bucketed from the raw DetectedActivity confidence percentage:

- HIGH when confidence >= 80
- MEDIUM when confidence is 60–79
- LOW when confidence < 60

The enum also defines UNKNOWN, but this receiver's observed classification path uses the three thresholds above.

**Parity implications:** preserve the first-probable-activity selection, millisecond timestamp, lower-case state, confidence buckets and the always-ENTER transition value if strict behavioural compatibility is required. Do not silently replace this with a modern ActivityTransition API that emits real ENTER and EXIT transitions.

### JS subscription and CSV projection

The Hermes wrapper subscribes through addMotionStateChangeListener, starts tracking, and removes the subscription/stops tracking during cleanup. It maps the native state and confidence bucket into the JS activity callback. The recorder callback then creates:

    {
      "name": "activity",
      "time": Date.now() * 1_000_000,
      "values": { "activity": <mapped state> }
    }

The persisted row therefore does **not** use ActivityRecognitionResult.timestamp. The native event timestamp is milliseconds, but the JS recorder replaces it with callback-time wall-clock epoch-like nanoseconds. The native transitionType and confidence are also omitted from the CSV row; confidence is mapped by the JS wrapper but then discarded by the recording callback.

This is a two-layer contract:

- Native event API: state, transitionType, confidence, timestamp(ms).
- Persisted recording row: name=activity, time=Date.now()*1e6, values.activity only.

For strict CSV parity, preserve the latter. Retaining native timestamp/confidence in a new format would be an intentional schema/behaviour extension.

## 5. Separate manifest receiver and MotionEventStore

The APK also contains expo.modules.motionactivitytracker.MotionActivityUpdatesReceiver, declared in AndroidManifest.xml with android:exported="false". In both 1.71 and 1.72 it has no intent-filter.

Its onReceive method independently extracts the first probable activity and builds a compact record:

    {
      "ts": <ActivityRecognitionResult timestamp>,
      "type": "AUTO" | "BIKE" | "WALK" | "STILL" | "RUN" | "UNK",
      "conf": <raw integer confidence>
    }

Mapping is code 0→AUTO, 1→BIKE, 2/7→WALK, 3→STILL, 8→RUN, other→UNK. Unlike the live receiver, this compact mapping does not preserve TILTING as a separate type.

It calls MotionEventStore.append(record). The store uses segmented JSONL persistence and has a readAllAndClear method. However:

- the normal PendingIntent contains only an action and package, not an explicit receiver component;
- the manifest receiver has no matching intent-filter;
- no DEX type reference or explicit component construction targets MotionActivityUpdatesReceiver;
- the only direct call to MotionEventStore.append is from that receiver;
- no direct DEX caller of MotionEventStore.readAllAndClear was found in either DEX.

Therefore, the JSONL store is not proven to participate in the live Sensor Logger Activity stream. It may be stale code or a dormant persistence path. Runtime instrumentation is required before implementing it.

The manifest receiver also lacks the live receiver's explicit empty-list check before selecting element zero, so an empty probable-activity list is a potential failure case if it is ever invoked.

## 6. 1.71 versus 1.72

The following methods were normalized across both DEX files by resolving method, field and string references rather than comparing raw indices:

- checkPermissions
- getPendingIntent and PendingIntent construction
- startActivityMonitoring / stopActivityMonitoring
- registerReceiver / unregisterReceiver
- dynamic receiver onReceive
- manifest receiver onReceive
- MotionEventStore.append / readAllAndClear
- module definition and event-emitter closure

The normalized instruction streams, referenced symbols and string constants match. The DEX offsets and method IDs shift, but no behavioural change was found in this pipeline.

## 7. Kotlin rebuild contract

Implement Activity recognition as a distinct Android adapter, not as a SensorManager sensor:

- request Google Play services ActivityRecognition updates at the original 3000 ms interval;
- use a package-scoped PendingIntent and explicit lifecycle registration for the event receiver;
- preserve API 29+ ACTIVITY_RECOGNITION permission handling;
- model Play services unavailable, permission denied, registration failure and stop failure separately;
- emit the original onMotionStateChange contract and timestamp units;
- preserve the first-probable-activity selection and confidence thresholds for parity;
- preserve the always-ENTER transition behaviour only if bug-compatible output is required; document any intentional correction;
- do not implement MotionEventStore JSONL persistence until its reachability and intended consumer are proven.

## 8. Runtime fixtures still required

- API 28 versus API 29+ permission behaviour;
- Google Play services missing/outdated;
- denied and later-granted ACTIVITY_RECOGNITION;
- activity result with empty probable-activity list;
- multiple probable activities with different confidence scores;
- every supported DetectedActivity code and unknown codes;
- confidence boundaries 59/60/79/80;
- dynamic receiver registration across create, pause, foreground and destroy;
- repeated start/stop and request failure;
- process death while Activity updates are requested;
- verify whether the manifest MotionActivityUpdatesReceiver ever receives a broadcast and whether MotionEventStore files are created or read.

