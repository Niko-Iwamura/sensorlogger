# Sensor Logger Android 1.72 — Live Activity capability audit

**Target:** original Android APK 1.72 only.
**Method:** checked-in pseudo-source for module/export/caller navigation; raw HBC function bodies for implementation proof.
**Runtime validation:** none claimed.

## Result

**Android implementation: NO-OP SHIMS.** The four app-facing Live Activity methods resolve to raw-HBC bodies that each contain exactly LoadConstUndefined; Ret. They do not invoke an Android notification, foreground-service, lock-screen, or native Live Activity API.

The persisted liveActivity preference and its Settings row still exist. They are state/UI plumbing, not proof of an Android implementation. Its localized description refers to a lock-screen timer and Dynamic Island controls, an iOS presentation surface. Do not invent a fake Android Dynamic Island or port an unimplemented feature into the native rebuild.

## Raw-HBC implementation proof

### startRecordingActivity

Raw-HBC function: #21694.
Header: => [Function #21694 "startRecordingActivity" of 4 bytes]: 1 params, frame size=1, strict=1, exc handler=0, debug info=0  @ offset 0x003fff86

~~~text
==> 00000000: <LoadConstUndefined>: <Reg8: 0>
==> 00000002: <Ret>: <Reg8: 0>
~~~

### endRecordingActivity

Raw-HBC function: #21695.
Header: => [Function #21695 "endRecordingActivity" of 4 bytes]: 1 params, frame size=1, strict=1, exc handler=0, debug info=0  @ offset 0x003fff86

~~~text
==> 00000000: <LoadConstUndefined>: <Reg8: 0>
==> 00000002: <Ret>: <Reg8: 0>
~~~

### setRecordingActivityPaused

Raw-HBC function: #21696.
Header: => [Function #21696 "setRecordingActivityPaused" of 4 bytes]: 1 params, frame size=1, strict=1, exc handler=0, debug info=0  @ offset 0x003fff86

~~~text
==> 00000000: <LoadConstUndefined>: <Reg8: 0>
==> 00000002: <Ret>: <Reg8: 0>
~~~

### endStaleRecordingActivities

Raw-HBC function: #21697.
Header: => [Function #21697 "endStaleRecordingActivities" of 4 bytes]: 1 params, frame size=1, strict=1, exc handler=0, debug info=0  @ offset 0x003fff86

~~~text
==> 00000000: <LoadConstUndefined>: <Reg8: 0>
==> 00000002: <Ret>: <Reg8: 0>
~~~

## Pseudo-source module/export wiring

The following contexts are the module registration and property assignments for the JavaScript shim. Pseudo-source lines are navigational; the raw-HBC bodies above control the no-op conclusion.

~~~text
 1457688:         r3 = r5.bind(r7)(r6, r4, r3);
 1457689:         r5 = r1.Object;
 1457690:         r4 = r5.defineProperty;
 1457691:         r3 = {'enumerable': true, 'get': null};
 1457692:         r1 = function() { // Original name: get, environment: r2
 1457693:             r0 = _closure0_slot0;
 1457694:             return r0;
 1457695:         };
 1457696:         r3[1] = r1;
 1457697:         r1 = 'default';
 1457698:         r1 = r4.bind(r5)(r6, r1, r3);
 1457699:         r1 = a6;
 1457700:         r3 = r1[r0];
 1457701:         r0 = undefined;
 1457702:         r1 = a1;
 1457703:         r1 = r1.bind(r0)(r3);
 1457704:         r3 = r1.requireNativeModule;
 1457705:         r1 = 'ExpoBrightness';
 1457706:         r1 = r3.bind(r0)(r1);
 1457707:         var _closure0_slot0 = r1;
 1457708:         return r0;
 1457709:     };
 1457710:     r3 = r8.bind(r2)(r3, r7, r6);
 1457711:     r8 = r0.__d;
 1457712:     r7 = 3019;
 1457713:     r6 = new Array(0);
 1457714:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
 1457715:         r2 = a5;
 1457716:         r1 = global;
 1457717:         r5 = r1.Object;
 1457718:         r4 = r5.defineProperty;
 1457719:         r3 = '__esModule';
 1457720:         r1 = {'value': true};
 1457721:         r1 = r4.bind(r5)(r2, r3, r1);
 1457722:         r0 = undefined;
 1457723:         r1 = function() { // Original name: startRecordingActivity
 1457724:             r0 = undefined;
 1457725:             return r0;
 1457726:         };
 1457727:         r2['startRecordingActivity'] = r1;
 1457728:         r1 = function() { // Original name: endRecordingActivity
 1457729:             r0 = undefined;
 1457730:             return r0;
 1457731:         };
 1457732:         r2['endRecordingActivity'] = r1;
 1457733:         r1 = function() { // Original name: setRecordingActivityPaused
 1457734:             r0 = undefined;
 1457735:             return r0;
 1457736:         };
~~~

- Line 1457727 (startRecordingActivity): r2['startRecordingActivity'] = r1;
- Line 1457732 (endRecordingActivity): r2['endRecordingActivity'] = r1;
- Line 1457737 (setRecordingActivityPaused): r2['setRecordingActivityPaused'] = r1;
- Line 1457742 (endStaleRecordingActivities): r2['endStaleRecordingActivities'] = r1;

## Local call-site census

All pseudo-source lines matching the four public method names are retained below with their enclosing function marker.

### Pseudo-source line 1438558 — canNotifyInterruptions

~~~text
 1438553:                             if(!r6) { _fun30345_ip = 1695; continue _fun30345 }
 1438554: case 1581:
 1438555:                             r6 = _closure1_slot15;
 1438556:                             r6 = r6.bind(r5)(r4);
 1438557:                             r7 = _closure0_slot17;
 1438558:                             r8 = r7.setRecordingActivityPaused;
 1438559:                             r7 = r6.isPaused;
 1438560:                             r7 = r8.bind(r5)(r7);
 1438561:                             r7 = _closure0_slot59;
 1438562:                             r7 = r7.consumeLastAnnotation;
 1438563:                             r7 = r7.bind(r5)();
~~~

### Pseudo-source line 1441001 — ?anon_0_

~~~text
 1440996:                             if(!r58) { _fun35908_ip = 811; continue _fun35908 }
 1440997: case 774:
 1440998:                             r59 = _closure1_slot19;
 1440999:                             r58 = _closure1_slot20;
 1441000:                             r60 = _env_r58_slot17;
 1441001:                             r60 = r60.startRecordingActivity;
 1441002:                             r59 = _env_r59_slot1;
 1441003:                             r58 = _env_r58_slot15;
 1441004:                             r58 = r58.start;
 1441005:                             r58 = r60.bind(r55)(r59, r58);
 1441006: case 811:
~~~

### Pseudo-source line 1444718 — ?anon_0_

~~~text
 1444713:                                             r9 = false;
 1444714:                                             r8 = r8.bind(r5)(r9);
 1444715:                                             r8 = _closure1_slot67;
 1444716:                                             r8['isRecording'] = r9;
 1444717:                                             r8 = _closure1_slot17;
 1444718:                                             r8 = r8.endRecordingActivity;
 1444719:                                             r8 = r8.bind(r5)();
 1444720:                                             r10 = _closure1_slot132;
 1444721:                                             r9 = r10.forEach;
 1444722:                                             r8 = function(a0) {
 1444723:                                                 r0 = undefined;
~~~

### Pseudo-source line 1446586 — LoggerScreen

~~~text
 1446581:                     r32 = r0.bind(r4)(r10);
 1446582:                     r2 = r49.useEffect;
 1446583:                     r1 = new Array(0);
 1446584:                     r0 = function() { // Environment: r6
 1446585:                         r1 = _closure0_slot17;
 1446586:                         r1 = r1.endStaleRecordingActivities;
 1446587:                         r0 = undefined;
 1446588:                         r1 = r1.bind(r0)();
 1446589:                         return r0;
 1446590:                     };
 1446591:                     r0 = r2.bind(r49)(r0, r1);
~~~

### Pseudo-source line 1457723 — startRecordingActivity

~~~text
 1457718:         r4 = r5.defineProperty;
 1457719:         r3 = '__esModule';
 1457720:         r1 = {'value': true};
 1457721:         r1 = r4.bind(r5)(r2, r3, r1);
 1457722:         r0 = undefined;
 1457723:         r1 = function() { // Original name: startRecordingActivity
 1457724:             r0 = undefined;
 1457725:             return r0;
 1457726:         };
 1457727:         r2['startRecordingActivity'] = r1;
 1457728:         r1 = function() { // Original name: endRecordingActivity
~~~

### Pseudo-source line 1457727 — startRecordingActivity

~~~text
 1457722:         r0 = undefined;
 1457723:         r1 = function() { // Original name: startRecordingActivity
 1457724:             r0 = undefined;
 1457725:             return r0;
 1457726:         };
 1457727:         r2['startRecordingActivity'] = r1;
 1457728:         r1 = function() { // Original name: endRecordingActivity
 1457729:             r0 = undefined;
 1457730:             return r0;
 1457731:         };
 1457732:         r2['endRecordingActivity'] = r1;
~~~

### Pseudo-source line 1457728 — endRecordingActivity

~~~text
 1457723:         r1 = function() { // Original name: startRecordingActivity
 1457724:             r0 = undefined;
 1457725:             return r0;
 1457726:         };
 1457727:         r2['startRecordingActivity'] = r1;
 1457728:         r1 = function() { // Original name: endRecordingActivity
 1457729:             r0 = undefined;
 1457730:             return r0;
 1457731:         };
 1457732:         r2['endRecordingActivity'] = r1;
 1457733:         r1 = function() { // Original name: setRecordingActivityPaused
~~~

### Pseudo-source line 1457732 — endRecordingActivity

~~~text
 1457727:         r2['startRecordingActivity'] = r1;
 1457728:         r1 = function() { // Original name: endRecordingActivity
 1457729:             r0 = undefined;
 1457730:             return r0;
 1457731:         };
 1457732:         r2['endRecordingActivity'] = r1;
 1457733:         r1 = function() { // Original name: setRecordingActivityPaused
 1457734:             r0 = undefined;
 1457735:             return r0;
 1457736:         };
 1457737:         r2['setRecordingActivityPaused'] = r1;
~~~

### Pseudo-source line 1457733 — setRecordingActivityPaused

~~~text
 1457728:         r1 = function() { // Original name: endRecordingActivity
 1457729:             r0 = undefined;
 1457730:             return r0;
 1457731:         };
 1457732:         r2['endRecordingActivity'] = r1;
 1457733:         r1 = function() { // Original name: setRecordingActivityPaused
 1457734:             r0 = undefined;
 1457735:             return r0;
 1457736:         };
 1457737:         r2['setRecordingActivityPaused'] = r1;
 1457738:         r1 = function() { // Original name: endStaleRecordingActivities
~~~

### Pseudo-source line 1457737 — setRecordingActivityPaused

~~~text
 1457732:         r2['endRecordingActivity'] = r1;
 1457733:         r1 = function() { // Original name: setRecordingActivityPaused
 1457734:             r0 = undefined;
 1457735:             return r0;
 1457736:         };
 1457737:         r2['setRecordingActivityPaused'] = r1;
 1457738:         r1 = function() { // Original name: endStaleRecordingActivities
 1457739:             r0 = undefined;
 1457740:             return r0;
 1457741:         };
 1457742:         r2['endStaleRecordingActivities'] = r1;
~~~

### Pseudo-source line 1457738 — endStaleRecordingActivities

~~~text
 1457733:         r1 = function() { // Original name: setRecordingActivityPaused
 1457734:             r0 = undefined;
 1457735:             return r0;
 1457736:         };
 1457737:         r2['setRecordingActivityPaused'] = r1;
 1457738:         r1 = function() { // Original name: endStaleRecordingActivities
 1457739:             r0 = undefined;
 1457740:             return r0;
 1457741:         };
 1457742:         r2['endStaleRecordingActivities'] = r1;
 1457743:         return r0;
~~~

### Pseudo-source line 1457742 — endStaleRecordingActivities

~~~text
 1457737:         r2['setRecordingActivityPaused'] = r1;
 1457738:         r1 = function() { // Original name: endStaleRecordingActivities
 1457739:             r0 = undefined;
 1457740:             return r0;
 1457741:         };
 1457742:         r2['endStaleRecordingActivities'] = r1;
 1457743:         return r0;
 1457744:     };
 1457745:     r3 = r8.bind(r2)(r3, r7, r6);
 1457746:     r8 = r0.__d;
 1457747:     r7 = 3020;
~~~

## Preference state and UI

The getter reads state.liveActivity with a clean fallback of false; the setter patches the state object. The Settings row reads that getter and invokes the setter when toggled. These are persistence/UI paths only. The runRecordingStart and toggleRecordingEnd call sites invoke separate Android shim methods, not a platform Live Activity service.

573240: r8 = function(a0) { // Original name: getLiveActivity
573258: r6['getLiveActivity'] = r8;
573259: r8 = function(a0, a1) { // Original name: setLiveActivity
573268: r6['setLiveActivity'] = r8;
1181692: r0 = r4.getLiveActivity;
1186809: r3 = r1.setLiveActivity;

## Coordinator call bytecode

### Raw HBC function #35908 — startRecordingActivity

~~~text
==> 000002fd: <GetById>: <Reg8: 58, Reg8: 58, UInt8: 13, string_id: 48594>  # String: 'isRecording' (Identifier)
==> 00000303: <JmpFalse>: <Addr8: 40, Reg8: 58>  # Address: 0000032b
==> 00000306: <LoadFromEnvironment>: <Reg8: 59, Reg8: 1, UInt8: 19>
==> 0000030a: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 20>
==> 0000030e: <LoadFromEnvironment>: <Reg8: 60, Reg8: 58, UInt8: 17>
==> 00000312: <GetById>: <Reg8: 60, Reg8: 60, UInt8: 14, string_id: 57208>  # String: 'startRecordingActivity' (Identifier)
==> 00000318: <LoadFromEnvironment>: <Reg8: 59, Reg8: 59, UInt8: 1>
==> 0000031c: <LoadFromEnvironment>: <Reg8: 58, Reg8: 58, UInt8: 15>
==> 00000320: <GetByIdShort>: <Reg8: 58, Reg8: 58, UInt8: 15, string_id: 228>  # String: 'start' (Identifier)
==> 00000325: <Call3>: <Reg8: 58, Reg8: 60, Reg8: 55, Reg8: 59, Reg8: 58>
==> 0000032b: <LoadFromEnvironment>: <Reg8: 60, Reg8: 1, UInt8: 19>
~~~

### Raw HBC function #39638 — endRecordingActivity

~~~text
==> 000003d0: <LoadConstFalse>: <Reg8: 9>
==> 000003d2: <Call2>: <Reg8: 8, Reg8: 8, Reg8: 5, Reg8: 9>
==> 000003d7: <LoadFromEnvironment>: <Reg8: 8, Reg8: 7, UInt8: 67>
==> 000003db: <PutByIdStrict>: <Reg8: 8, Reg8: 9, UInt8: 4, string_id: 48594>  # String: 'isRecording' (Identifier)
==> 000003e1: <LoadFromEnvironment>: <Reg8: 8, Reg8: 7, UInt8: 17>
==> 000003e5: <GetById>: <Reg8: 8, Reg8: 8, UInt8: 17, string_id: 58434>  # String: 'endRecordingActivity' (Identifier)
==> 000003eb: <Call1>: <Reg8: 8, Reg8: 8, Reg8: 5>
==> 000003ef: <LoadFromEnvironment>: <Reg8: 10, Reg8: 7, UInt8: 132>
==> 000003f3: <GetByIdShort>: <Reg8: 9, Reg8: 10, UInt8: 18, string_id: 157>  # String: 'forEach' (Identifier)
==> 000003f8: <CreateClosure>: <Reg8: 8, Reg8: 5, function_id: 39863>  # Function: [#39863  of 11 bytes]: 2 params @ offset 0x0053e5eb
==> 000003fd: <Call2>: <Reg8: 8, Reg8: 9, Reg8: 10, Reg8: 8>
~~~

## Rebuild decision

- Do not implement Android Live Activity or imitate Dynamic Island/lock-screen controls from this setting.
- Omit the inert Android toggle from the native UI, or retain it only as clearly unsupported legacy state during migration; do not present it as functional.
- Keep actual Android recording notification and foreground-service behavior separate. Those are implemented by the sensor BackgroundService and are not this Live Activity API.
- This closes the Android shim/static-call question. It does not claim that iOS builds use the same no-op implementation.

