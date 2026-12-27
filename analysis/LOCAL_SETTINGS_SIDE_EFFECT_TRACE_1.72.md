# Sensor Logger Android 1.72 — local settings side-effect trace

**Target:** original Android Sensor Logger 1.72 only.
**Scope:** genuine OS/platform behavior and local setting effects; no app-imposed entitlement or product restrictions.
**Evidence warning:** reconstructed Hermes pseudo-source is navigational evidence, not original JavaScript. Line labels are not raw HBC byte offsets. Resolve ambiguous closure/register flow against raw HBC/Smali.

- Input: analysis/original-apk-1.72/original-app-pseudo-1.72.js.gz
- Pseudo-source lines: 1,552,155

## LoggerScreen Keep Awake mode application and restoration

Pseudo-source range: 1,440,037–1,440,210

The exact keepAwakeOn/keepAwakeOff functions, their mode dispatch, Proximity Lock bridge call, ExpoKeepAwake calls and system brightness operations.

Function markers near range start: disconnectMqtt (line 1440037)

~~~text
 1440037:             r7 = function() { // Original name: disconnectMqtt, environment: r6
 1440038:                 _fun21607: for(var _fun21607_ip = 0; ; ) switch(_fun21607_ip) {
 1440039: case 0:
 1440040:                     r3 = _closure0_slot126;
 1440041:                     r1 = null;
 1440042:                     if(!(r3 != r1)) { _fun21607_ip = 38; continue _fun21607 }
 1440043: case 13:
 1440044:                     r3 = _closure0_slot46;
 1440045:                     r4 = r3.disconnect;
 1440046:                     r3 = _closure0_slot126;
 1440047:                     r0 = undefined;
 1440048:                     r3 = r4.bind(r0)(r3);
 1440049:                     _closure0_slot126 = r1;
 1440050: case 38:
 1440051:                     r1 = undefined;
 1440052:                     return r1;
 1440053:                 }
 1440054:             };
 1440055:             var _closure0_slot131 = r7;
 1440056:             r7 = async function(a0, a1) { // Original name: keepAwakeOn, environment: r6
 1440057:                 r0 = undefined;
 1440058:                 r2 = undefined;
 1440059:                 r2 = arguments;
 1440060:                 r4 = r2;
 1440061:                 r3 = makeAsyncIterator;
 1440062:                 r2 = function* (a0, a1) { // Original name: ?anon_0_keepAwakeOn, environment: r2
 1440063:                     r2 = a0;
 1440064:                     var _closure1_slot0 = r2;
 1440065:                     r2 = a1;
 1440066:                     var _closure1_slot1 = r2;
 1440067:                     r0 = 0;
 1440068:                     var _closure1_slot2 = r0;
 1440069:                     r1 = function* (a0, a1) { // Original name: ?anon_0_keepAwakeOn, environment: r1
 1440070:                         _fun35905: for(var _fun35905_ip = 0; ; ) switch(_fun35905_ip) {
 1440071: case 0:
 1440072:                             r0 = _closure1_slot2;
 1440073:                             r2 = r0;
 1440074:                             r4 = 2;
 1440075:                             if(!(r0 !== r4)) { _fun35905_ip = 259; continue _fun35905 }
 1440076: case 20:
 1440077:                             r0 = a1;
 1440078:                             r3 = a0;
 1440079:                             r5 = r2;
 1440080:                             r6 = 3;
 1440081:                             if(!(r5 !== r6)) { _fun35905_ip = 226; continue _fun35905 }
 1440082: case 39: // try_start_0
 1440083:                             r2 = r4;
 1440084:                             _closure1_slot2 = r4;
 1440085:                             r5 = 1;
 1440086:                             if(!(r3 !== r5)) { _fun35905_ip = 206; continue _fun35905 }
 1440087: case 56:
 1440088:                             if(!(r3 !== r4)) { _fun35905_ip = 187; continue _fun35905 }
 1440089: case 63:
 1440090:                             r8 = _closure1_slot0;
 1440091:                             r10 = _closure1_slot1;
 1440092:                             r7 = _closure0_slot14;
 1440093:                             r7 = r7.setProximityLock;
 1440094:                             r9 = undefined;
 1440095:                             r7 = r7.bind(r9)(r10);
 1440096:                             _closure0_slot143 = r8;
 1440097:                             r7 = 'Off';
 1440098:                             if(!(r8 !== r7)) { _fun35905_ip = 172; continue _fun35905 }
 1440099: case 103:
 1440100:                             r7 = _closure0_slot9;
 1440101:                             r7 = r7.activateKeepAwakeAsync;
 1440102:                             r7 = r7.bind(r9)();
 1440103:                             r7 = 'On';
 1440104:                             if(!(r8 !== r7)) { _fun35905_ip = 157; continue _fun35905 }
 1440105: case 125:
 1440106:                             r8 = _closure0_slot7;
 1440107:                             r7 = r8.setBrightnessAsync;
 1440108:                             r5 = 0;
 1440109:                             r5 = r7.bind(r8)(r5);
 1440110:                             r2 = r6;
 1440111:                             _closure1_slot2 = r6;
 1440112: case 149: // try_end0
 1440113:                             r5 = {'value': undefined, 'done': true};
 1440114:                             return r5;
 1440115: case 157: // try_start_1
 1440116:                             r2 = r6;
 1440117:                             _closure1_slot2 = r6;
 1440118: case 164: // try_end1
 1440119:                             r5 = {'value': undefined, 'done': true};
 1440120:                             return r5;
 1440121: case 172: // try_start_2
 1440122:                             r2 = r6;
 1440123:                             _closure1_slot2 = r6;
 1440124: case 179: // try_end2
 1440125:                             r5 = {'value': undefined, 'done': true};
 1440126:                             return r5;
 1440127: case 187: // try_start_3
 1440128:                             r2 = r6;
 1440129:                             _closure1_slot2 = r6;
 1440130: case 194: // try_end3
 1440131:                             r5 = {'value': null, 'done': true};
 1440132:                             r5[0] = r0;
 1440133:                             return r5;
 1440134: case 206: // try_start_4
 1440135:                             r2 = r6;
 1440136:                             _closure1_slot2 = r6;
 1440137:                             throw r0;
 1440138: case 215: // try_end4 // catch_target0 // catch_target1 // catch_target2 // catch_target3 // catch_target4
 1440139:                             CatchBlockStart(arg_register=5);
 1440140:                             r2 = r6;
 1440141:                             _closure1_slot2 = r6;
 1440142:                             throw r5;
 1440143: case 226:
 1440144:                             r5 = 1;
 1440145:                             if(!(r3 !== r5)) { _fun35905_ip = 257; continue _fun35905 }
 1440146: case 233:
 1440147:                             if(!(r3 !== r4)) { _fun35905_ip = 245; continue _fun35905 }
 1440148: case 237:
 1440149:                             r3 = {'value': undefined, 'done': true};
 1440150:                             return r3;
 1440151: case 245:
 1440152:                             r3 = {'value': null, 'done': true};
 1440153:                             r3[0] = r0;
 1440154:                             return r3;
 1440155: case 257:
 1440156:                             throw r0;
 1440157: case 259:
 1440158:                             r0 = 3;
 1440159:                             r2 = r0;
 1440160:                             _closure1_slot2 = r0;
 1440161:                             r11 = 'Generator functions may not be called on executing generators';
 1440162:                             r0 = throwTypeError(r12);
 1440163:                         }
 1440164:                     };
 1440165:                     return r1;
 1440166:                 };
 1440167:                 r1 = this;
 1440168:                 r2 = r3.bind(r0)(r2, r1, r4);
 1440169:                 return r2;
 1440170:             };
 1440171:             var _closure0_slot144 = r7;
 1440172:             r7 = function(a0) { // Original name: keepAwakeOff, environment: r6
 1440173:                 _fun21609: for(var _fun21609_ip = 0; ; ) switch(_fun21609_ip) {
 1440174: case 0:
 1440175:                     r3 = _closure0_slot14;
 1440176:                     r3 = r3.setProximityLock;
 1440177:                     r1 = false;
 1440178:                     r0 = undefined;
 1440179:                     r3 = r3.bind(r0)(r1);
 1440180:                     r1 = null;
 1440181:                     _closure0_slot143 = r1;
 1440182:                     r3 = _closure0_slot142;
 1440183:                     if(!r3) { _fun21609_ip = 56; continue _fun21609 }
 1440184: case 35:
 1440185:                     r3 = global;
 1440186:                     r4 = r3.clearTimeout;
 1440187:                     r3 = _closure0_slot142;
 1440188:                     r3 = r4.bind(r0)(r3);
 1440189:                     _closure0_slot142 = r1;
 1440190: case 56:
 1440191:                     r4 = a0;
 1440192:                     r3 = 'Off';
 1440193:                     if(!(r4 !== r3)) { _fun21609_ip = 107; continue _fun21609 }
 1440194: case 67:
 1440195:                     r3 = _closure0_slot9;
 1440196:                     r3 = r3.deactivateKeepAwake;
 1440197:                     r3 = r3.bind(r0)();
 1440198:                     r3 = 'On';
 1440199:                     if(!(r4 !== r3)) { _fun21609_ip = 105; continue _fun21609 }
 1440200: case 89:
 1440201:                     r3 = _closure0_slot7;
 1440202:                     r2 = r3.restoreSystemBrightnessAsync;
 1440203:                     r2 = r2.bind(r3)();
 1440204:                     return r0;
 1440205: case 105:
 1440206:                     return r0;
 1440207: case 107:
 1440208:                     return r0;
 1440209:                 }
 1440210:             };
~~~

## LoggerScreen recording-end and Keep Awake state capture

Pseudo-source range: 1,444,324–1,444,450

The recording-end handler captures the saved Keep Awake mode and its active-study context. Check where keepAwakeOff is invoked during stop/cleanup.

Function markers near range start: getStreamHintBar (line 1444186); onPress (line 1444257); onPress (line 1444279); toggleRecordingEnd (line 1444324)

~~~text
 1444324:             r7 = async function(a0, a1, a2, a3, a4, a5) { // Original name: toggleRecordingEnd, environment: r6
 1444325:                 r0 = undefined;
 1444326:                 r2 = undefined;
 1444327:                 r2 = arguments;
 1444328:                 r4 = r2;
 1444329:                 r3 = makeAsyncIterator;
 1444330:                 r2 = function* (a0, a1, a2, a3, a4, a5) { // Original name: ?anon_2_toggleRecordingEnd, environment: r2
 1444331:                     r2 = a0;
 1444332:                     var _closure1_slot0 = r2;
 1444333:                     r2 = a1;
 1444334:                     var _closure1_slot1 = r2;
 1444335:                     r2 = a2;
 1444336:                     var _closure1_slot2 = r2;
 1444337:                     r2 = a3;
 1444338:                     var _closure1_slot3 = r2;
 1444339:                     r2 = a4;
 1444340:                     var _closure1_slot4 = r2;
 1444341:                     r2 = a5;
 1444342:                     var _closure1_slot5 = r2;
 1444343:                     r0 = 0;
 1444344:                     var _closure1_slot6 = r0;
 1444345:                     r1 = function* (a0, a1, a2, a3, a4, a5) { // Original name: ?anon_2_toggleRecordingEnd, environment: r1
 1444346:                         _fun35911: for(var _fun35911_ip = 0; ; ) switch(_fun35911_ip) {
 1444347: case 0:
 1444348:                             r0 = _closure1_slot6;
 1444349:                             r2 = r0;
 1444350:                             r4 = 2;
 1444351:                             if(!(r0 !== r4)) { _fun35911_ip = 309; continue _fun35911 }
 1444352: case 20:
 1444353:                             r0 = a1;
 1444354:                             r3 = a0;
 1444355:                             r5 = r2;
 1444356:                             r6 = 3;
 1444357:                             if(!(r5 !== r6)) { _fun35911_ip = 276; continue _fun35911 }
 1444358: case 39: // try_start_0
 1444359:                             r2 = r4;
 1444360:                             _closure1_slot6 = r4;
 1444361:                             r5 = 1;
 1444362:                             if(!(r3 !== r5)) { _fun35911_ip = 256; continue _fun35911 }
 1444363: case 56:
 1444364:                             if(!(r3 !== r4)) { _fun35911_ip = 237; continue _fun35911 }
 1444365: case 63:
 1444366:                             r8 = _closure1_slot0;
 1444367:                             var _closure1_slot0 = r8;
 1444368:                             r12 = _closure1_slot1;
 1444369:                             var _closure1_slot1 = r12;
 1444370:                             r8 = _closure1_slot2;
 1444371:                             var _closure1_slot2 = r8;
 1444372:                             r9 = _closure1_slot3;
 1444373:                             r8 = _closure1_slot4;
 1444374:                             var _closure1_slot3 = r8;
 1444375:                             r8 = _closure1_slot5;
 1444376:                             r10 = _closure0_slot38;
 1444377:                             r13 = r10.getWorkflow;
 1444378:                             r11 = undefined;
 1444379:                             r13 = r13.bind(r11)(r12);
 1444380:                             var _closure1_slot4 = r13;
 1444381:                             r13 = r10.getKeepAwake;
 1444382:                             r13 = r13.bind(r11)(r12);
 1444383:                             var _closure1_slot5 = r13;
 1444384:                             r10 = r10.getActiveStudy;
 1444385:                             r10 = r10.bind(r11)(r12);
 1444386:                             var _closure1_slot6 = r10;
 1444387:                             if(!r8) { _fun35911_ip = 205; continue _fun35911 }
 1444388: case 167:
 1444389:                             r8 = null;
 1444390:                             if(!(r10 != r8)) { _fun35911_ip = 205; continue _fun35911 }
 1444391: case 173:
 1444392:                             r8 = _closure0_slot72;
 1444393:                             if(!r8) { _fun35911_ip = 205; continue _fun35911 }
 1444394: case 180:
 1444395:                             r8 = _closure0_slot18;
 1444396:                             r10 = r8.sendMessage;
 1444397:                             r8 = {'alert': 'Recording saved. Upload it from your phone to contribute to the study.'};
 1444398:                             r8 = r10.bind(r11)(r8);
 1444399: case 205:
 1444400:                             r8 = _closure0_slot97;
 1444401:                             r7 = 0;
 1444402:                             r5 = async function() { // Environment: r5
 1444403:                                 r0 = undefined;
 1444404:                                 r1 = undefined;
 1444405:                                 r1 = arguments;
 1444406:                                 r4 = r1;
 1444407:                                 r3 = makeAsyncIterator;
 1444408:                                 r2 = function* () { // Original name: ?anon_0_, environment: r1
 1444409:                                     r0 = 0;
 1444410:                                     var _closure2_slot5 = r0;
 1444411:                                     var _closure2_slot6 = r0;
 1444412:                                     r1 = function* () { // Original name: ?anon_0_, environment: r1
 1444413:                                         _fun39638: for(var _fun39638_ip = 0; ; ) switch(_fun39638_ip) {
 1444414: case 0:
 1444415:                                             r0 = _closure2_slot6;
 1444416:                                             r2 = r0;
 1444417:                                             r4 = 2;
 1444418:                                             if(!(r0 !== r4)) { _fun39638_ip = 1134; continue _fun39638 }
 1444419: case 20:
 1444420:                                             r0 = arguments[1];
 1444421:                                             r3 = arguments[0];
 1444422:                                             r5 = r2;
 1444423:                                             r6 = 3;
 1444424:                                             if(!(r5 !== r6)) { _fun39638_ip = 1101; continue _fun39638 }
 1444425: case 39: // try_start_0
 1444426:                                             r2 = r4;
 1444427:                                             _closure2_slot6 = r4;
 1444428:                                             r7 = _closure2_slot5;
 1444429:                                             r11 = 0;
 1444430:                                             if(!(r11 !== r7)) { _fun39638_ip = 859; continue _fun39638 }
 1444431: case 59:
 1444432:                                             r5 = 1;
 1444433:                                             if(!(r5 !== r7)) { _fun39638_ip = 691; continue _fun39638 }
 1444434: case 69:
 1444435:                                             if(!(r3 !== r5)) { _fun39638_ip = 682; continue _fun39638 }
 1444436: case 76:
 1444437:                                             if(!(r3 !== r4)) { _fun39638_ip = 663; continue _fun39638 }
 1444438: case 83:
 1444439:                                             r7 = _closure2_slot3;
 1444440:                                             _env_r7_slot1 = r0;
 1444441:                                             r10 = _env_r7_slot0;
 1444442:                                             r8 = null;
 1444443:                                             if(!(r10 != r8)) { _fun39638_ip = 134; continue _fun39638 }
 1444444: case 101:
 1444445:                                             r7 = _closure2_slot3;
 1444446:                                             r9 = r10.finish;
 1444447:                                             r10 = r9.bind(r10)();
 1444448:                                             r9 = r10.catch;
 1444449:                                             r7 = function(a0) { // Environment: r7
 1444450:                                                 r2 = _closure1_slot4;
~~~

## Recording-screen Keep Awake state read and related capture setup

Pseudo-source range: 1,447,140–1,447,260

A second consumer of the Keep Awake state near the recording UI; identify whether it affects microphone/camera preview or recording lifecycle.

Function markers near range start: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
 1447140:                             r3 = _closure0_slot105;
 1447141:                             r5 = r4.bind(r5)(r3);
 1447142:                             r4 = r5.forEach;
 1447143:                             r3 = /* fn#30347 already emitted */;
 1447144:                             r3 = r4.bind(r5)(r3);
 1447145:                             r2 = _closure0_slot106;
 1447146:                             r0 = 0;
 1447147:                             r2['global'] = r0;
 1447148: case 66:
 1447149:                             r1 = undefined;
 1447150:                             return r1;
 1447151:                         }
 1447152:                     };
 1447153:                     r5 = r11.bind(r49)(r5, r7);
 1447154:                     r7 = r49.useEffect;
 1447155:                     r5 = new Array(1);
 1447156:                     r5[0] = r0;
 1447157:                     r0 = function() { // Environment: r22
 1447158:                         r3 = _closure1_slot26;
 1447159:                         _closure0_slot108 = r3;
 1447160:                         r3 = global;
 1447161:                         r4 = r3.Object;
 1447162:                         r3 = r4.keys;
 1447163:                         r2 = _closure0_slot105;
 1447164:                         r3 = r3.bind(r4)(r2);
 1447165:                         r2 = r3.forEach;
 1447166:                         r1 = function(a0) { // Environment: r1
 1447167:                             _fun35921: for(var _fun35921_ip = 0; ; ) switch(_fun35921_ip) {
 1447168: case 0:
 1447169:                                 r3 = a0;
 1447170:                                 r2 = _closure0_slot105;
 1447171:                                 r1 = r2[r3];
 1447172:                                 r4 = r1.length;
 1447173:                                 r1 = _closure1_slot26;
 1447174:                                 if(!(r4 > r1)) { _fun35921_ip = 51; continue _fun35921 }
 1447175: case 30:
 1447176:                                 r5 = r2[r3];
 1447177:                                 r4 = r5.slice;
 1447178:                                 r1 = -r1;
 1447179:                                 r1 = r4.bind(r5)(r1);
 1447180:                                 r2[r3] = r1;
 1447181: case 51:
 1447182:                                 r0 = undefined;
 1447183:                                 return r0;
 1447184:                             }
 1447185:                         };
 1447186:                         r1 = r2.bind(r3)(r1);
 1447187:                         r0 = undefined;
 1447188:                         return r0;
 1447189:                     };
 1447190:                     r0 = r7.bind(r49)(r0, r5);
 1447191:                     r0 = r3.getConfirmEnding;
 1447192:                     r0 = r0.bind(r4)(r2);
 1447193:                     _closure1_slot28 = r0;
 1447194:                     r0 = r3.getAccentColor;
 1447195:                     r28 = r0.bind(r4)(r2);
 1447196:                     _closure1_slot29 = r28;
 1447197:                     r0 = r3.getHttpPush;
 1447198:                     r55 = r0.bind(r4)(r2);
 1447199:                     _closure1_slot30 = r55;
 1447200:                     r0 = r3.getMqtt;
 1447201:                     r53 = r0.bind(r4)(r2);
 1447202:                     _closure1_slot31 = r53;
 1447203:                     r0 = r3.getStream;
 1447204:                     r54 = r0.bind(r4)(r2);
 1447205:                     _closure1_slot32 = r54;
 1447206:                     r0 = r3.getNtp;
 1447207:                     r18 = r0.bind(r4)(r2);
 1447208:                     _closure1_slot33 = r18;
 1447209:                     r0 = r49.useRef;
 1447210:                     r0 = r0.bind(r49)(r27);
 1447211:                     _closure1_slot34 = r0;
 1447212:                     r0 = _closure0_slot21;
 1447213:                     r0 = r0.useSharedValue;
 1447214:                     r59 = r0.bind(r4)(r25);
 1447215:                     _closure1_slot35 = r59;
 1447216:                     r0 = r3.getImageQuality;
 1447217:                     r63 = r0.bind(r4)(r2);
 1447218:                     _closure1_slot36 = r63;
 1447219:                     r0 = r3.getActiveStudy;
 1447220:                     r48 = r0.bind(r4)(r2);
 1447221:                     _closure1_slot37 = r48;
 1447222:                     r0 = r3.getKeepAwake;
 1447223:                     r0 = r0.bind(r4)(r2);
 1447224:                     _closure1_slot38 = r0;
 1447225:                     r0 = r3.getSensorEnabled;
 1447226:                     r7 = 'Microphone';
 1447227:                     r0 = r0.bind(r4)(r2, r7);
 1447228:                     if(!r0) { _fun21628_ip = 1960; continue _fun21628 }
 1447229: case 1940:
 1447230:                     r5 = r3.getSensorSpeed;
 1447231:                     r7 = r5.bind(r4)(r2, r7);
 1447232:                     r5 = 'disable';
 1447233:                     r0 = r7 !== r5;
 1447234: case 1960:
 1447235:                     _closure1_slot39 = r0;
 1447236:                     r0 = r3.getRulesEnabled;
 1447237:                     r24 = r0.bind(r4)(r2);
 1447238:                     _closure1_slot40 = r24;
 1447239:                     r0 = r3.getRules;
 1447240:                     r15 = r0.bind(r4)(r2);
 1447241:                     r17 = r15.length;
 1447242:                     _closure1_slot41 = r17;
 1447243:                     r0 = r3.getSensorSectionOrder;
 1447244:                     r11 = r0.bind(r4)(r2);
 1447245:                     r0 = r3.getCheckpoint;
 1447246:                     r0 = r0.bind(r4)(r2);
 1447247:                     r5 = r3.getAnnotationPresets;
 1447248:                     r5 = r5.bind(r4)(r2);
 1447249:                     r7 = r3.getCustomerId;
 1447250:                     r45 = r7.bind(r4)(r2);
 1447251:                     _closure1_slot42 = r45;
 1447252:                     r39 = r48 != r27;
 1447253:                     _closure1_slot43 = r39;
 1447254:                     r23 = r14 == r27;
 1447255:                     r7 = undefined;
 1447256:                     if(r23) { _fun21628_ip = 2070; continue _fun21628 }
 1447257: case 2064:
 1447258:                     r7 = r14.Watch;
 1447259: case 2070:
 1447260:                     var _closure0_slot72 = r7;
~~~

## Settings renderer setup and boot helper closure environment

Pseudo-source range: 1,181,634–1,181,755

The parent Settings renderer and captured helper environment surrounding the Start Recording on Boot state. Use this to identify the closure called after the subscription branch (which will be ignored).

Function markers near range start: get (line 1181392); RenderSectionInternal (line 1181634)

~~~text
 1181634:             r5 = function(a0) { // Original name: RenderSectionInternal, environment: r3
 1181635:                 _fun18701: for(var _fun18701_ip = 0; ; ) switch(_fun18701_ip) {
 1181636: case 0:
 1181637:                     r0 = a0;
 1181638:                     r40 = r0.sectionId;
 1181639:                     r10 = r0.navigation;
 1181640:                     var _closure1_slot0 = r10;
 1181641:                     r8 = r0.isInStudy;
 1181642:                     var _closure1_slot1 = r8;
 1181643:                     r1 = r0.hintTitle;
 1181644:                     var _closure1_slot2 = r1;
 1181645:                     r1 = r0.hintMessage;
 1181646:                     var _closure1_slot3 = r1;
 1181647:                     r15 = r0.state;
 1181648:                     var _closure1_slot4 = r15;
 1181649:                     r13 = r0.setState;
 1181650:                     var _closure1_slot5 = r13;
 1181651:                     r5 = r0.decoderLink;
 1181652:                     r3 = undefined;
 1181653:                     var _closure1_slot6 = r3;
 1181654:                     var _closure1_slot7 = r3;
 1181655:                     var _closure1_slot8 = r3;
 1181656:                     var _closure1_slot9 = r3;
 1181657:                     var _closure1_slot10 = r3;
 1181658:                     var _closure1_slot11 = r3;
 1181659:                     var _closure1_slot12 = r3;
 1181660:                     r68 = undefined;
 1181661:                     r64 = undefined;
 1181662:                     var _closure1_slot13 = r3;
 1181663:                     var _closure1_slot14 = r3;
 1181664:                     var _closure1_slot15 = r3;
 1181665:                     var _closure1_slot16 = r3;
 1181666:                     var _closure1_slot17 = r3;
 1181667:                     var _closure1_slot18 = r3;
 1181668:                     var _closure1_slot19 = r3;
 1181669:                     var _closure1_slot20 = r3;
 1181670:                     r4 = _closure0_slot26;
 1181671:                     r1 = r4.getSensorSpeed;
 1181672:                     r0 = 'Microphone';
 1181673:                     r58 = r1.bind(r3)(r15, r0);
 1181674:                     r0 = r4.getAdditionalLocation;
 1181675:                     r43 = r0.bind(r3)(r15);
 1181676:                     r0 = r4.getAdditionalOrientation;
 1181677:                     r48 = r0.bind(r3)(r15);
 1181678:                     r0 = r4.getUncalibrated;
 1181679:                     r36 = r0.bind(r3)(r15);
 1181680:                     r0 = r4.getWatchHighRateMotion;
 1181681:                     r42 = r0.bind(r3)(r15);
 1181682:                     r0 = r4.getCheckpoint;
 1181683:                     r35 = r0.bind(r3)(r15);
 1181684:                     r0 = r4.getCheckpointHours;
 1181685:                     r39 = r0.bind(r3)(r15);
 1181686:                     r0 = r4.getCheckpointMode;
 1181687:                     r37 = r0.bind(r3)(r15);
 1181688:                     r0 = r4.getConfirmEnding;
 1181689:                     r16 = r0.bind(r3)(r15);
 1181690:                     r0 = r4.getInlinePreview;
 1181691:                     r27 = r0.bind(r3)(r15);
 1181692:                     r0 = r4.getLiveActivity;
 1181693:                     r22 = r0.bind(r3)(r15);
 1181694:                     r0 = r4.getInlinePreviewHistory;
 1181695:                     r31 = r0.bind(r3)(r15);
 1181696:                     r0 = r4.getHttpPush;
 1181697:                     r26 = r0.bind(r3)(r15);
 1181698:                     r0 = r4.getMqtt;
 1181699:                     r38 = r0.bind(r3)(r15);
 1181700:                     r0 = r4.getAccentColor;
 1181701:                     r11 = r0.bind(r3)(r15);
 1181702:                     _closure1_slot6 = r11;
 1181703:                     r0 = r4.getWorkflow;
 1181704:                     r32 = r0.bind(r3)(r15);
 1181705:                     r0 = r4.getCamera;
 1181706:                     r56 = r0.bind(r3)(r15);
 1181707:                     r0 = r4.getKeepAwake;
 1181708:                     r18 = r0.bind(r3)(r15);
 1181709:                     r0 = r4.getProximityLock;
 1181710:                     r0 = r0.bind(r3)(r15);
 1181711:                     r1 = r4.getFlash;
 1181712:                     r60 = r1.bind(r3)(r15);
 1181713:                     r1 = r4.getImageQuality;
 1181714:                     r59 = r1.bind(r3)(r15);
 1181715:                     r1 = r4.getCameraMode;
 1181716:                     r55 = r1.bind(r3)(r15);
 1181717:                     _closure1_slot7 = r55;
 1181718:                     r1 = r4.getCameraFps;
 1181719:                     r52 = r1.bind(r3)(r15);
 1181720:                     r1 = r4.getCameraDepth;
 1181721:                     r2 = r1.bind(r3)(r15);
 1181722:                     r1 = r4.getSubscription;
 1181723:                     r9 = r1.bind(r3)(r15);
 1181724:                     _closure1_slot8 = r9;
 1181725:                     r1 = r4.getCoordinatesCloaking;
 1181726:                     r61 = r1.bind(r3)(r15);
 1181727:                     r1 = r4.getLocationNavigation;
 1181728:                     r1 = r1.bind(r3)(r15);
 1181729:                     r1 = r4.getLocationPrewarm;
 1181730:                     r51 = r1.bind(r3)(r15);
 1181731:                     r1 = r4.getRssiThreshold;
 1181732:                     r67 = r1.bind(r3)(r15);
 1181733:                     r1 = r4.getBluetoothScanningDuration;
 1181734:                     r49 = r1.bind(r3)(r15);
 1181735:                     r1 = r4.getEnableSmartName;
 1181736:                     r7 = r1.bind(r3)(r15);
 1181737:                     r1 = r4.getCachedNamesEnabled;
 1181738:                     r29 = r1.bind(r3)(r15);
 1181739:                     r1 = r4.getRecordOnBoot;
 1181740:                     r24 = r1.bind(r3)(r15);
 1181741:                     r1 = r4.getStandardise;
 1181742:                     r66 = r1.bind(r3)(r15);
 1181743:                     r1 = r4.getSmartNamePriority;
 1181744:                     r19 = r1.bind(r3)(r15);
 1181745:                     r1 = r4.getHumanReadableTimestampsFormat;
 1181746:                     r30 = r1.bind(r3)(r15);
 1181747:                     _closure1_slot9 = r30;
 1181748:                     r1 = r4.getContributeSamplingReference;
 1181749:                     r28 = r1.bind(r3)(r15);
 1181750:                     r1 = r4.getDecodingEnabled;
 1181751:                     r63 = r1.bind(r3)(r15);
 1181752:                     r1 = r4.getGattMode;
 1181753:                     r65 = r1.bind(r3)(r15);
 1181754:                     r1 = r4.getNtp;
 1181755:                     r21 = r1.bind(r3)(r15);
~~~

## Record on Boot and boot-marker state

The Settings callback stores recordOnBoot, removes DocumentDirectory/boot when disabled, and delegates enabled behavior through a captured closure. The closure must be identified before specifying the rebuild boot integration.

Matched source lines: **7**

### Hit 1: pseudo-source line 1186641

Nearby function markers: setValue (line 1186272); setValue (line 1186337); setSelected (line 1186403); setValue (line 1186503); setValue (line 1186540); setValue (line 1186591); ?anon_0_setValue (line 1186597); ?anon_0_setValue (line 1186603)

~~~text
 1186629:                                     _closure2_slot2 = r6;
 1186630: case 77: // try_end0
 1186631:                                     r5 = {'value': null, 'done': true};
 1186632:                                     r5[0] = r0;
 1186633:                                     return r5;
 1186634: case 89: // try_start_1
 1186635:                                     r2 = r6;
 1186636:                                     _closure2_slot2 = r6;
 1186637:                                     throw r0;
 1186638: case 98:
 1186639:                                     r11 = _closure2_slot0;
 1186640:                                     r10 = _closure1_slot26;
 1186641:                                     r12 = r10.setRecordOnBoot;
 1186642:                                     r8 = _closure1_slot5;
 1186643:                                     r7 = undefined;
 1186644:                                     r12 = r12.bind(r7)(r8, r11);
 1186645:                                     if(r11) { _fun37880_ip = 179; continue _fun37880 }
 1186646: case 134:
 1186647:                                     r11 = _closure1_slot28;
 1186648:                                     r12 = r11.safeUnlink;
 1186649:                                     r11 = _closure1_slot43;
 1186650:                                     r12 = r12.bind(r7)(r11);
 1186651:                                     r11 = 1;
 1186652:                                     _closure2_slot3 = r11;
 1186653:                                     r2 = r11;
 1186654:                                     _closure2_slot2 = r11;
 1186655: case 167: // try_end1
~~~

### Hit 2: pseudo-source line 1186648

Nearby function markers: setValue (line 1186272); setValue (line 1186337); setSelected (line 1186403); setValue (line 1186503); setValue (line 1186540); setValue (line 1186591); ?anon_0_setValue (line 1186597); ?anon_0_setValue (line 1186603)

~~~text
 1186636:                                     _closure2_slot2 = r6;
 1186637:                                     throw r0;
 1186638: case 98:
 1186639:                                     r11 = _closure2_slot0;
 1186640:                                     r10 = _closure1_slot26;
 1186641:                                     r12 = r10.setRecordOnBoot;
 1186642:                                     r8 = _closure1_slot5;
 1186643:                                     r7 = undefined;
 1186644:                                     r12 = r12.bind(r7)(r8, r11);
 1186645:                                     if(r11) { _fun37880_ip = 179; continue _fun37880 }
 1186646: case 134:
 1186647:                                     r11 = _closure1_slot28;
 1186648:                                     r12 = r11.safeUnlink;
 1186649:                                     r11 = _closure1_slot43;
 1186650:                                     r12 = r12.bind(r7)(r11);
 1186651:                                     r11 = 1;
 1186652:                                     _closure2_slot3 = r11;
 1186653:                                     r2 = r11;
 1186654:                                     _closure2_slot2 = r11;
 1186655: case 167: // try_end1
 1186656:                                     r11 = {'value': null, 'done': false};
 1186657:                                     r11[0] = r12;
 1186658:                                     return r11;
 1186659: case 179: // try_start_2
 1186660:                                     r10 = r10.getActiveStudy;
 1186661:                                     r15 = _closure1_slot4;
 1186662:                                     r11 = r10.bind(r7)(r15);
~~~

### Hit 3: pseudo-source line 1186698

Nearby function markers: setValue (line 1186337); setSelected (line 1186403); setValue (line 1186503); setValue (line 1186540); setValue (line 1186591); ?anon_0_setValue (line 1186597); ?anon_0_setValue (line 1186603)

~~~text
 1186686:                                     r10 = _closure1_slot28;
 1186687:                                     r14 = r10.subscriptionNag;
 1186688:                                     r20 = _closure1_slot0;
 1186689:                                     r10 = _closure1_slot36;
 1186690:                                     r12 = r10.i18n;
 1186691:                                     r11 = r12.t;
 1186692:                                     r10 = 'settings.subscribersOnly';
 1186693:                                     r17 = r11.bind(r12)(r10);
 1186694:                                     r16 = false;
 1186695:                                     r18 = 'Start Recording on Boot';
 1186696:                                     r19 = function() { // Environment: r9
 1186697:                                         r1 = _closure0_slot26;
 1186698:                                         r2 = r1.setRecordOnBoot;
 1186699:                                         r1 = _closure1_slot5;
 1186700:                                         r0 = undefined;
 1186701:                                         r1 = r2.bind(r0)(r1, r0);
 1186702:                                         return r1;
 1186703:                                     };
 1186704:                                     r22 = undefined;
 1186705:                                     r21 = r15;
 1186706:                                     r9 = r23[r14](r22, r21, r20, r19, r18, r17, r16);
 1186707:                                     _fun37880_ip = 322; continue _fun37880;
 1186708: case 313:
 1186709:                                     r5 = _closure1_slot53;
 1186710:                                     r5 = r5.bind(r7)(r8);
 1186711: case 322:
 1186712:                                     r2 = r6;
~~~

### Hit 4: pseudo-source line 1186709

Nearby function markers: setValue (line 1186337); setSelected (line 1186403); setValue (line 1186503); setValue (line 1186540); setValue (line 1186591); ?anon_0_setValue (line 1186597); ?anon_0_setValue (line 1186603)

~~~text
 1186697:                                         r1 = _closure0_slot26;
 1186698:                                         r2 = r1.setRecordOnBoot;
 1186699:                                         r1 = _closure1_slot5;
 1186700:                                         r0 = undefined;
 1186701:                                         r1 = r2.bind(r0)(r1, r0);
 1186702:                                         return r1;
 1186703:                                     };
 1186704:                                     r22 = undefined;
 1186705:                                     r21 = r15;
 1186706:                                     r9 = r23[r14](r22, r21, r20, r19, r18, r17, r16);
 1186707:                                     _fun37880_ip = 322; continue _fun37880;
 1186708: case 313:
 1186709:                                     r5 = _closure1_slot53;
 1186710:                                     r5 = r5.bind(r7)(r8);
 1186711: case 322:
 1186712:                                     r2 = r6;
 1186713:                                     _closure2_slot2 = r6;
 1186714: case 329: // try_end2
 1186715:                                     r5 = {'value': undefined, 'done': true};
 1186716:                                     return r5;
 1186717: case 337: // catch_target0 // catch_target1 // catch_target2
 1186718:                                     CatchBlockStart(arg_register=5);
 1186719:                                     r2 = r6;
 1186720:                                     _closure2_slot2 = r6;
 1186721:                                     throw r5;
 1186722: case 348:
 1186723:                                     r5 = 1;
~~~

### Hit 5: pseudo-source line 1187058

Nearby function markers: setValue (line 1186777); setValue (line 1186807); setValue (line 1186835); setValue (line 1186875); setValue (line 1186926); setValue (line 1186997)

~~~text
 1187046:             r11 = r9[r39];
 1187047:             r11 = r10.bind(r1)(r11);
 1187048:             var _closure0_slot40 = r11;
 1187049:             r11 = r9[r40];
 1187050:             r11 = r10.bind(r1)(r11);
 1187051:             var _closure0_slot41 = r11;
 1187052:             r9 = r9[r41];
 1187053:             r9 = r10.bind(r1)(r9);
 1187054:             var _closure0_slot42 = r9;
 1187055:             r4 = r4.default;
 1187056:             r4 = r4.fs;
 1187057:             r4 = r4.dirs;
 1187058:             r9 = r4.DocumentDir;
 1187059:             r4 = '/boot';
 1187060:             r4 = r9 + r4;
 1187061:             var _closure0_slot43 = r4;
 1187062:             r4 = {'paddingHorizontal': 20, 'fontSize': 15, 'color': null, 'fontFamily': null, 'lineHeight': 20};
 1187063:             r9 = r8.default;
 1187064:             r9 = r9.grey3;
 1187065:             r4[2] = r9;
 1187066:             r9 = r8.default;
 1187067:             r9 = r9.regularFont;
 1187068:             r4[3] = r9;
 1187069:             var _closure0_slot44 = r4;
 1187070:             r4 = {'paddingLeft': 20, 'marginRight': 10, 'fontSize': 17, 'color': null, 'fontFamily': null};
 1187071:             r9 = r8.default;
 1187072:             r9 = r9.grey3;
~~~

### Hit 6: pseudo-source line 1187059

Nearby function markers: setValue (line 1186777); setValue (line 1186807); setValue (line 1186835); setValue (line 1186875); setValue (line 1186926); setValue (line 1186997)

~~~text
 1187047:             r11 = r10.bind(r1)(r11);
 1187048:             var _closure0_slot40 = r11;
 1187049:             r11 = r9[r40];
 1187050:             r11 = r10.bind(r1)(r11);
 1187051:             var _closure0_slot41 = r11;
 1187052:             r9 = r9[r41];
 1187053:             r9 = r10.bind(r1)(r9);
 1187054:             var _closure0_slot42 = r9;
 1187055:             r4 = r4.default;
 1187056:             r4 = r4.fs;
 1187057:             r4 = r4.dirs;
 1187058:             r9 = r4.DocumentDir;
 1187059:             r4 = '/boot';
 1187060:             r4 = r9 + r4;
 1187061:             var _closure0_slot43 = r4;
 1187062:             r4 = {'paddingHorizontal': 20, 'fontSize': 15, 'color': null, 'fontFamily': null, 'lineHeight': 20};
 1187063:             r9 = r8.default;
 1187064:             r9 = r9.grey3;
 1187065:             r4[2] = r9;
 1187066:             r9 = r8.default;
 1187067:             r9 = r9.regularFont;
 1187068:             r4[3] = r9;
 1187069:             var _closure0_slot44 = r4;
 1187070:             r4 = {'paddingLeft': 20, 'marginRight': 10, 'fontSize': 17, 'color': null, 'fontFamily': null};
 1187071:             r9 = r8.default;
 1187072:             r9 = r9.grey3;
 1187073:             r4[3] = r9;
~~~

### Hit 7: pseudo-source line 1189341

Nearby function markers: onLayout (line 1189162); onContentSizeChange (line 1189190); onScroll (line 1189215); DraggableFlatList (line 1189258)

~~~text
 1189329:                     var _closure1_slot41 = r1;
 1189330:                     var _closure1_slot42 = r1;
 1189331:                     var _closure1_slot43 = r1;
 1189332:                     var _closure1_slot44 = r1;
 1189333:                     var _closure1_slot45 = r1;
 1189334:                     var _closure1_slot46 = r1;
 1189335:                     var _closure1_slot47 = r1;
 1189336:                     var _closure1_slot48 = r1;
 1189337:                     var _closure1_slot49 = r1;
 1189338:                     var _closure1_slot50 = r1;
 1189339:                     var _closure1_slot51 = r1;
 1189340:                     var _closure1_slot52 = r1;
 1189341:                     var _closure1_slot53 = r1;
 1189342:                     var _closure1_slot54 = r1;
 1189343:                     var _closure1_slot55 = r1;
 1189344:                     var _closure1_slot56 = r1;
 1189345:                     var _closure1_slot57 = r1;
 1189346:                     var _closure1_slot58 = r1;
 1189347:                     var _closure1_slot59 = r1;
 1189348:                     var _closure1_slot60 = r1;
 1189349:                     var _closure1_slot61 = r1;
 1189350:                     var _closure1_slot8 = r22;
 1189351:                     r8 = _closure0_slot0;
 1189352:                     r10 = r8.useState;
 1189353:                     r13 = r10.bind(r1)(r4);
 1189354:                     r14 = r13;
 1189355:                     r10 = r14[Symbol.iterator];
~~~

## Keep Awake and Proximity Lock state consumers

Separate the persisted UI value from any actual Android screen-on/wake-lock operation. Do not equate Keep Awake and Proximity Lock.

Matched source lines: **93**

### Hit 1: pseudo-source line 531198

Nearby function markers: getSensors (line 531128); hasHeadphonePermission (line 531135); hasLocationPermission (line 531140); requestLocationPermission (line 531150); exportRecording (line 531161); compress (line 531171); decompress (line 531189); setProximityLock (line 531198)

~~~text
  531186:                 }
  531187:             };
  531188:             r7['compress'] = r3;
  531189:             r3 = function(a0) { // Original name: decompress, environment: r4
  531190:                 r0 = _closure0_slot0;
  531191:                 r2 = r0.default;
  531192:                 r1 = r2.decompress;
  531193:                 r0 = a0;
  531194:                 r0 = r1.bind(r2)(r0);
  531195:                 return r0;
  531196:             };
  531197:             r7['decompress'] = r3;
  531198:             r3 = function(a0) { // Original name: setProximityLock, environment: r4
  531199:                 r2 = _closure0_slot1;
  531200:                 r1 = r2.setProximityLock;
  531201:                 r0 = a0;
  531202:                 r0 = r1.bind(r2)(r0);
  531203:                 return r0;
  531204:             };
  531205:             r7['setProximityLock'] = r3;
  531206:             r3 = function() { // Original name: requestOverlayPermission, environment: r4
  531207:                 r1 = _closure0_slot1;
  531208:                 r0 = r1.requestOverlayPermission;
  531209:                 r0 = r0.bind(r1)();
  531210:                 return r0;
  531211:             };
  531212:             r7['requestOverlayPermission'] = r3;
~~~

### Hit 2: pseudo-source line 531200

Nearby function markers: getSensors (line 531128); hasHeadphonePermission (line 531135); hasLocationPermission (line 531140); requestLocationPermission (line 531150); exportRecording (line 531161); compress (line 531171); decompress (line 531189); setProximityLock (line 531198)

~~~text
  531188:             r7['compress'] = r3;
  531189:             r3 = function(a0) { // Original name: decompress, environment: r4
  531190:                 r0 = _closure0_slot0;
  531191:                 r2 = r0.default;
  531192:                 r1 = r2.decompress;
  531193:                 r0 = a0;
  531194:                 r0 = r1.bind(r2)(r0);
  531195:                 return r0;
  531196:             };
  531197:             r7['decompress'] = r3;
  531198:             r3 = function(a0) { // Original name: setProximityLock, environment: r4
  531199:                 r2 = _closure0_slot1;
  531200:                 r1 = r2.setProximityLock;
  531201:                 r0 = a0;
  531202:                 r0 = r1.bind(r2)(r0);
  531203:                 return r0;
  531204:             };
  531205:             r7['setProximityLock'] = r3;
  531206:             r3 = function() { // Original name: requestOverlayPermission, environment: r4
  531207:                 r1 = _closure0_slot1;
  531208:                 r0 = r1.requestOverlayPermission;
  531209:                 r0 = r0.bind(r1)();
  531210:                 return r0;
  531211:             };
  531212:             r7['requestOverlayPermission'] = r3;
  531213:             r3 = function() { // Original name: hasOverlayPermission, environment: r4
  531214:                 r1 = _closure0_slot1;
~~~

### Hit 3: pseudo-source line 531205

Nearby function markers: getSensors (line 531128); hasHeadphonePermission (line 531135); hasLocationPermission (line 531140); requestLocationPermission (line 531150); exportRecording (line 531161); compress (line 531171); decompress (line 531189); setProximityLock (line 531198)

~~~text
  531193:                 r0 = a0;
  531194:                 r0 = r1.bind(r2)(r0);
  531195:                 return r0;
  531196:             };
  531197:             r7['decompress'] = r3;
  531198:             r3 = function(a0) { // Original name: setProximityLock, environment: r4
  531199:                 r2 = _closure0_slot1;
  531200:                 r1 = r2.setProximityLock;
  531201:                 r0 = a0;
  531202:                 r0 = r1.bind(r2)(r0);
  531203:                 return r0;
  531204:             };
  531205:             r7['setProximityLock'] = r3;
  531206:             r3 = function() { // Original name: requestOverlayPermission, environment: r4
  531207:                 r1 = _closure0_slot1;
  531208:                 r0 = r1.requestOverlayPermission;
  531209:                 r0 = r0.bind(r1)();
  531210:                 return r0;
  531211:             };
  531212:             r7['requestOverlayPermission'] = r3;
  531213:             r3 = function() { // Original name: hasOverlayPermission, environment: r4
  531214:                 r1 = _closure0_slot1;
  531215:                 r0 = r1.hasOverlayPermission;
  531216:                 r0 = r0.bind(r1)();
  531217:                 return r0;
  531218:             };
  531219:             r7['hasOverlayPermission'] = r3;
~~~

### Hit 4: pseudo-source line 565341

Nearby function markers: useCalendars (line 564971); get (line 565099); get (line 565137); addLocaleListener (line 565144); addCalendarListener (line 565153); removeSubscription (line 565163); get (line 565197); get (line 565207)

~~~text
  565329:         r2[17] = r1;
  565330:         r1 = {'startRecording': 'Start Recording', 'end': 'End', 'endRecording': 'End Recording', 'paused': 'Paused', 'seconds': 'seconds', 'note': 'Note:', 'httpPush': 'HTTP Push', 'httpPushDataDropped': 'HTTP Push: Data Dropped', 'skipWriting': 'Stream Only, No Local Recording', 'mqtt': 'MQTT', 'mqttPush': 'MQTT Push', 'mqttPushDataDropped': 'MQTT Push: Data Dropped', 'pushInterruptionNotificationBody': 'Data is not getting through. Check your connection and server.', 'mqttSubscribe': 'MQTT Subscribe', 'meshtasticPush': 'Meshtastic Push', 'meshtasticPushLastSent': 'Meshtastic Push (Last Sent %{time})', 'coordinatesCloaked': 'Coordinates Cloaked', 'checkpointEnabledHour': 'Checkpoint Enabled Every Hour', 'checkpointEnabledHours': 'Checkpoint Enabled Every %{value} Hours', 'checkpointEnabledSchedule': 'Checkpoint Enabled: %{value}', 'ntpEnabled': 'NTP Enabled', 'locationPrewarming': 'Location Pre-Warming (Waiting)', 'locationPrewarmingAccuracy': 'Location Pre-Warming (±%{accuracy} m)', 'oneRuleEnabled': '1 Rule Enabled', 'nRulesEnabled': '%{count} Rules Enabled', 'endRecordingConfirm
  565331:         r3 = {'studyActive': 'Study Active', 'studyActiveMessage': 'Participating in "%{studyName}". Settings are prescribed. Tap for more.', 'studySettingsLocked': 'The configuration here is prescribed by the investigator. Leave the Study to change these.', 'exporting': 'Exporting Recording...', 'uploading': 'Uploading Recording: %{progress}%', 'keepAppOpen': 'Keep the app open until the upload is complete.'};
  565332:         r1[93] = r3;
  565333:         r3 = {'inertialSensors': 'Inertial Sensors', 'nonInertialSensors': 'Non-inertial Sensors', 'vision': 'Vision', 'watch': 'Watch', 'otherSensors': 'Other Sensors', 'deviceProperties': 'Device Properties', 'bluetoothBeacons': 'Bluetooth Beacons'};
  565334:         r1[94] = r3;
  565335:         r2[18] = r1;
  565336:         r1 = {'language': 'Language', 'troubleshooting': 'For troubleshooting, tap to visit tszheichoi.com/sensorloggerhelp', 'resetToDefaults': 'Reset to Defaults', 'restoreSettingsTitle': 'Restore Settings to Defaults', 'restoreSettingsMessage': 'Are you sure you want to restore all settings to their defaults? This will not affect any data you have collected.', 'restore': 'Restore', 'sendPhotos': 'Send Images', 'sendPhotosSubtitle': 'Include images in the payload when Camera enabled. Images encoded in base64 string of the JPEG bytes. Video mode not supported.', 'streamDescription': 'During recording, data is streamed to Sensor Logger Cloud, where you can watch it live in Mission Control and download it as hourly zip files, during and after the recording.', 'streamEnableSubtitle': 'Each recording gets a private link to its Stream. Anyone with the link can see it, and it counts towards your cloud storage.', 'streamSendImagesSubtitle': 'Include images in the Stream when Camera is enabled. Video mode not supported.', 'manageStreamsDescription': "Open a recording's details to view, shar
  565337:         r3 = {'enable': 'Enable Stream', 'storageExplanation': 'Stored Streams count towards your cloud storage.', 'tipAccess': 'Watch live online in Mission Control. Download hourly files or access everything with an API.', 'tipPrivacy': 'Streams are private, but anyone with the link can view them, both during and after. Reset the link to revoke access.', 'tipStorage': 'If your cloud storage fills up, streaming stops but your recording continues.', 'tipConnection': 'If the connection drops, a few minutes of data is buffered and sent when it returns. The local copy is always complete.', 'learnMore': 'Learn More About Streams'};
  565338:         r1[12] = r3;
  565339:         r3 = {'recordingMechanism': 'Recording Mechanism', 'recordingWorkflow': 'Recording Workflow', 'timestamps': 'Timestamps', 'clock': 'Clock', 'microphone': 'Microphone', 'location': 'Location', 'bluetooth': 'Bluetooth', 'customDecoders': 'Custom Decoders', 'additionalData': 'Additional Data', 'camera': 'Camera', 'watch': 'Apple Watch', 'checkpoint': 'Checkpoint', 'standardisation': 'Standardisation', 'httpPush': 'HTTP Push', 'mqttPublishing': 'MQTT Publishing', 'mqttSubscription': 'MQTT Subscription', 'pushInterruptions': 'Interruptions', 'meshtastic': 'Meshtastic', 'samplingFrequencies': 'Sampling Frequencies', 'samplingReference': 'Sampling Reference', 'sensorSections': 'Sensor Sections', 'annotationPresets': 'Annotation Presets', 'exportShareRestore': 'Export, Share & Restore', 'deviceSettings': 'Device Settings', 'language': 'Language', 'manageStreams': 'Manage Streams', 'streamTips': 'Stream Tips', 'audioIndicator': 'Audio Indicator'};
  565340:         r1[16] = r3;
  565341:         r3 = {'confirmBeforeEnding': 'Confirm Before Ending', 'confirmBeforeEndingSubtitle': 'Displays a dialogue when tapping the "End Recording" button to prevent accidental inputs.', 'smartName': 'Smart Name', 'smartNameSubtitle': 'Automatically name recordings based on location, if the Location sensor is enabled.', 'keepAwake': 'Keep Awake', 'keepAwakeSubtitle': 'Keeps the screen on and prevents the device from locking. Useful for Camera and Bluetooth recordings which may not work in the background.', 'keepAwakeOff': 'Off', 'keepAwakeOn': 'On', 'keepAwakeOnDim': 'On & Dim', 'keepAwakeOnBlack': 'On & Black', 'proximityLock': 'Proximity Lock', 'proximityLockSubtitle': 'Turns the screen off, even if Keep Awake is on, during recording when the proximity sensor is triggered. Avoid accidental inputs and save battery when the phone is in pocket. Otherwise behaves as if the screen is on.', 'inlinePreview': 'Inline Preview', 'inlinePreviewSubtitle': 'Display live sensor data during recording. May impact performance on resource-constrained devices.', 'liveActivity': 'Live Activity', 'liveA
  565342:         r1[17] = r3;
  565343:         r3 = {'workflow': 'Workflow', 'workflowSubtitle': "In classic mode, data is saved in the background for management and exporting when a recording ends. In integrated mode, you'll be prompted to rename and export. Data is always saved regardless. Recordings ended on the watch app always follow the classic workflow.", 'workflowClassic': 'Classic', 'workflowIntegrated': 'Integrated', 'cacheNames': 'Cache Names', 'cacheNamesSubtitle': 'When a recording is named in the Integrated workflow, cache the name and location so that future recordings made within ~100m default to it.', 'cannotChangeInStudy': 'You cannot change workflow settings whilst in a Study.'};
  565344:         r1[18] = r3;
  565345:         r3 = {'humanReadable': 'Human Readable', 'humanReadableSubtitle': 'Epoch nanosecond and seconds elapsed are always logged. Additionally log timestamps in human readable format.', 'humanReadableSubscription': 'You need a paid subscription to enable human readable timestamps. Alternatively, you can parse the epoch timestamps in post-processing yourself.', 'timestampFormat': 'Timestamp Format', 'timestampFormatSubtitle': 'Whether the timestamp column should be in local time or UTC.'};
  565346:         r1[19] = r3;
  565347:         r3 = {'infoText': 'Choose how timestamps are generated for measurements.', 'deviceClockSubtitle': 'Use the device clock for timestamps. May drift over time or vary between devices.', 'networkTimeProtocolSubtitle': 'Synchronise timestamps to a Network Time Protocol (NTP) server. Useful for aligning measurements across devices.', 'ntpSubscription': 'You need a paid subscription to enable NTP Time synchronisation.'};
  565348:         r1[20] = r3;
  565349:         r3 = {'checkpoint': 'Enable Checkpoint', 'checkpointSubtitle': 'Recordings will be automatically chunked at the specified interval, with no interruption.', 'interval': 'Interval', 'hour': '1 hour', 'hours': '{{value}} hours', 'backupCallout': 'Use together with Backup to chunk and upload long recordings automatically, with no manual steps.', 'mode': 'Timing', 'modeRelative': 'Relative', 'modeTimeOfDay': 'Time of Day', 'modeSubtitle': "In Relative, the interval counts from the moment the recording starts. In Time of Day, the interval counts from midnight in this device's local time.", 'scheduleDay': 'At Midnight', 'scheduleHalfDay': 'At Midnight and Noon', 'scheduleHour': 'On the Hour', 'scheduleEvery': 'Every {{value}} Hours Starting at Midnight'};
  565350:         r1[21] = r3;
  565351:         r3 = {'startStopTone': 'Start & Stop Tone', 'startStopToneSubtitle': 'Plays a chime when recording starts and stops.', 'previewStart': 'Recording Start', 'previewStop': 'Recording End', 'intervalTone': 'Interval Reminder', 'intervalToneSubtitle': 'Plays a periodic tone during recording as a reminder. May interfere with the Microphone sensor.', 'toneType': 'Tone Type', 'preview': 'Preview Tone', 'sec': '{{value}}s', 'min': '{{value}}m', 'custom': 'Custom', 'change': 'Change', 'everySeconds': 'Every {{value}} seconds', 'everyMinutes': 'Every {{value}} minutes', 'intervalPromptTitle': 'Interval (seconds)', 'intervalPromptMessage': 'Enter an interval between 1 and 86,400 seconds (24 hours).', 'invalidInterval': 'Invalid Interval', 'invalidIntervalMessage': 'Please enter a whole number between 1 and 86,400.'};
  565352:         r1[22] = r3;
  565353:         r3 = {'uncalibratedValues': 'Uncalibrated Values', 'uncalibratedValuesSubtitle': 'Choose which accelerometer, gyroscope and magnetometer streams are saved. Uncalibrated logs raw values for low-level post-processing or custom fusion. Other sensors and fused streams like orientation and gravity are unaffected.', 'calibratedOnly': 'Calibrated Only', 'both': 'Both', 'uncalibratedOnly': 'Uncalibrated Only', 'uncalibratedOnlyWarning': 'Calibrated streams are not saved. Most tools expect these files.', 'uncalibratedUnavailableWarning': 'This device has no uncalibrated accelerometer, so no accelerometer data will be recorded at all. Choose Both or Calibrated Only.', 'additionalLocationData': 'Additional Location Data', 'additionalLocationDataSubtitle': 'By default, only fused location is logged. Log additional measurements from GPS-only and from network-only.', 'learnMoreLocation': 'Learn More About Location Data', 'additionalOrientationData': 'Additional Orientation Data', 'additionalOrientationDataSubtitle': 'When enabled, the following orientation sensors are recorded:', 'learnMor
  565354:         r1[23] = r3;
  565355:         r3 = {'highRateMotion': 'High-Rate Wrist Motion', 'highRateMotionSubtitle': 'Latest Apple Watch models only. Higher-rate wrist motion and even higher-rate uncalibrated data. Larger files and more battery use.', 'learnMoreHighRateMotion': 'Learn More About High-Rate Wrist Motion'};
~~~

### Hit 5: pseudo-source line 565622

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
  565610:         r2[16] = r1;
  565611:         r1 = {'startRecording': 'Iniciar Grabación', 'end': 'Fin', 'endRecording': 'Fin grabación', 'paused': 'Pausado', 'seconds': 'segundos', 'note': 'Nota:', 'httpPush': 'HTTP Push', 'httpPushDataDropped': 'HTTP Push: Datos descartados', 'skipWriting': 'Solo Transmitir, Sin Grabación Local', 'mqtt': 'MQTT', 'mqttPush': 'MQTT Push', 'mqttPushDataDropped': 'MQTT Push: Datos descartados', 'pushInterruptionNotificationBody': 'Los datos no están llegando. Revisa tu conexión y tu servidor.', 'mqttSubscribe': 'MQTT Subscribe', 'meshtasticPush': 'Meshtastic Push', 'meshtasticPushLastSent': 'Meshtastic Push (último envío %{time})', 'coordinatesCloaked': 'Coordenadas ocultas', 'checkpointEnabledHour': 'Checkpoint activado cada hora', 'checkpointEnabledHours': 'Checkpoint activado cada %{value} horas', 'checkpointEnabledSchedule': 'Checkpoint activado: %{value}', 'ntpEnabled': 'NTP activado', 'locationPrewarming': 'Precalentamiento de Location (Esperando)', 'locationPrewarmingAccuracy': 'Precalentamiento de Location (±%{accuracy} m)', 'oneRuleEnabled': '1 regla activada', 'nRulesEnabled': '%
  565612:         r3 = {'studyActive': 'Estudio activo', 'studyActiveMessage': 'Participando en "%{studyName}". La configuración está prescrita. Toca para más.', 'studySettingsLocked': 'La configuración aquí está prescrita por el investigador. Abandona el estudio para cambiarla.', 'exporting': 'Exportando grabación...', 'uploading': 'Subiendo grabación: %{progress}%', 'keepAppOpen': 'Mantén la aplicación abierta hasta que se complete la carga.'};
  565613:         r1[93] = r3;
  565614:         r3 = {'inertialSensors': 'Sensores inerciales', 'nonInertialSensors': 'Sensores no inerciales', 'vision': 'Visión', 'watch': 'Reloj', 'otherSensors': 'Otros sensores', 'deviceProperties': 'Propiedades del dispositivo', 'bluetoothBeacons': 'Balizas Bluetooth'};
  565615:         r1[94] = r3;
  565616:         r2[17] = r1;
  565617:         r1 = {'language': 'Idioma', 'troubleshooting': 'Para solucionar problemas, toca para visitar tszheichoi.com/sensorloggerhelp', 'resetToDefaults': 'Restablecer', 'restoreSettingsTitle': 'Restaurar ajustes predeterminados', 'restoreSettingsMessage': '¿Está seguro de que desea restaurar todos los ajustes a sus valores predeterminados? Los datos recopilados no se verán afectados.', 'restore': 'Restaurar', 'sendPhotos': 'Enviar imágenes', 'sendPhotosSubtitle': 'Incluir imágenes en los datos cuando la cámara está activada. Imágenes codificadas en cadena base64 de los bytes JPEG. El modo de vídeo no es compatible.', 'streamDescription': 'Durante la grabación, los datos se transmiten a Sensor Logger Cloud, donde puedes verlos en directo en Mission Control y descargarlos como archivos zip por horas, durante y después de la grabación.', 'streamEnableSubtitle': 'Cada grabación recibe un enlace privado a su Stream. Cualquiera con el enlace puede verlo, y cuenta para tu almacenamiento en la nube.', 'streamSendImagesSubtitle': 'Incluye imágenes en el Stream cuando la cámara está activada. 
  565618:         r3 = {'enable': 'Activar Stream', 'storageExplanation': 'Los Streams guardados cuentan para tu almacenamiento en la nube.', 'tipAccess': 'Mira en directo en línea en Mission Control. Descarga los archivos por hora o accede a todo con una API.', 'tipPrivacy': 'Los Streams son privados, pero cualquiera con el enlace puede verlos, durante y después. Restablece el enlace para revocar el acceso.', 'tipStorage': 'Si tu almacenamiento en la nube se llena, la transmisión se detiene, pero tu grabación continúa.', 'tipConnection': 'Si se pierde la conexión, se guardan unos minutos de datos y se envían cuando vuelve. La copia local siempre está completa.', 'learnMore': 'Más información sobre Streams'};
  565619:         r1[12] = r3;
  565620:         r3 = {'recordingMechanism': 'Mecanismo de Grabación', 'recordingWorkflow': 'Flujo de Grabación', 'timestamps': 'Tiempo', 'clock': 'Reloj', 'microphone': 'Micrófono', 'location': 'Ubicación', 'bluetooth': 'Bluetooth', 'customDecoders': 'Decodificadores personalizados', 'additionalData': 'Datos Adicionales', 'camera': 'Cámara', 'watch': 'Apple Watch', 'checkpoint': 'Checkpoint', 'standardisation': 'Estandarización', 'httpPush': 'Envío HTTP', 'mqttPublishing': 'Publicación MQTT', 'mqttSubscription': 'Suscripción MQTT', 'pushInterruptions': 'Interrupciones', 'meshtastic': 'Meshtastic', 'samplingFrequencies': 'Frec. de Muestreo', 'samplingReference': 'Ref. de Muestreo', 'sensorSections': 'Sensores', 'annotationPresets': 'Anotaciones', 'exportShareRestore': 'Exportar y Restaurar', 'deviceSettings': 'Dispositivo', 'language': 'Idioma', 'manageStreams': 'Gestionar Streams', 'streamTips': 'Consejos de Stream', 'audioIndicator': 'Indicador de Audio'};
  565621:         r1[16] = r3;
  565622:         r3 = {'confirmBeforeEnding': 'Confirmar Antes', 'confirmBeforeEndingSubtitle': 'Muestra un diálogo al tocar "Finalizar" para evitar entradas accidentales.', 'smartName': 'Nombre Inteligente', 'smartNameSubtitle': 'Nombra grabaciones automáticamente según ubicación si el sensor está activo.', 'keepAwake': 'Mantener Activo', 'keepAwakeSubtitle': 'Mantiene la pantalla encendida. Útil para cámara y Bluetooth que pueden no funcionar en segundo plano.', 'keepAwakeOff': 'Apagado', 'keepAwakeOn': 'Encendido', 'keepAwakeOnDim': 'Encendido y Atenuado', 'keepAwakeOnBlack': 'Encendido y Negro', 'proximityLock': 'Bloqueo por Proximidad', 'proximityLockSubtitle': 'Apaga la pantalla durante grabación cuando se activa el sensor de proximidad. Evita entradas accidentales.', 'inlinePreview': 'Vista en Vivo', 'inlinePreviewSubtitle': 'Muestra datos en tiempo real. Puede afectar rendimiento en dispositivos limitados.', 'liveActivity': 'Actividad en vivo', 'liveActivitySubtitle': 'Muestra el temporizador de grabación en la pantalla de bloqueo y la Dynamic Island, con botones para anotar o detener
  565623:         r1[17] = r3;
  565624:         r3 = {'workflow': 'Flujo de Trabajo', 'workflowSubtitle': 'En modo clásico, datos se guardan en segundo plano. En modo integrado, se te pedirá renombrar y exportar. Los datos siempre se guardan.', 'workflowClassic': 'Clásico', 'workflowIntegrated': 'Integrado', 'cacheNames': 'Guardar Nombres', 'cacheNamesSubtitle': 'Guarda el nombre y ubicación en modo integrado para futuras grabaciones en ~100m.', 'cannotChangeInStudy': 'No puedes cambiar la configuración del flujo de trabajo mientras estás en un estudio.'};
  565625:         r1[18] = r3;
  565626:         r3 = {'humanReadable': 'Legible', 'humanReadableSubtitle': 'Los nanosegundos de época y los segundos transcurridos siempre se registran. Registrar además marcas de tiempo en formato legible.', 'humanReadableSubscription': 'Necesita una suscripción de pago para habilitar las marcas de tiempo legibles. Alternativamente, puede analizar las marcas de tiempo de época en el posprocesamiento por su cuenta.', 'timestampFormat': 'Formato de marca de tiempo', 'timestampFormatSubtitle': 'Si la columna de marca de tiempo debe estar en hora local o UTC.'};
  565627:         r1[19] = r3;
  565628:         r3 = {'infoText': 'Elija cómo se generan las marcas de tiempo para las mediciones.', 'deviceClockSubtitle': 'Usar el reloj del dispositivo para las marcas de tiempo. Puede desviarse con el tiempo o variar entre dispositivos.', 'networkTimeProtocolSubtitle': 'Sincronizar las marcas de tiempo con un servidor Network Time Protocol (NTP). Útil para alinear mediciones entre dispositivos.', 'ntpSubscription': 'Necesita una suscripción de pago para habilitar la sincronización de tiempo NTP.'};
  565629:         r1[20] = r3;
  565630:         r3 = {'checkpoint': 'Activar Checkpoint', 'checkpointSubtitle': 'Las grabaciones se dividirán automáticamente en el intervalo especificado, sin interrupción.', 'interval': 'Intervalo', 'hour': '1 hora', 'hours': '{{value}} horas', 'backupCallout': 'Úsalo junto con Respaldo para dividir y subir grabaciones largas automáticamente, sin pasos manuales.', 'mode': 'Momento', 'modeRelative': 'Relativo', 'modeTimeOfDay': 'Hora del día', 'modeSubtitle': 'En Relativo, el intervalo se cuenta desde que empieza la grabación. En Hora del día, el intervalo se cuenta desde la medianoche en la hora local de este dispositivo.', 'scheduleDay': 'a medianoche', 'scheduleHalfDay': 'a medianoche y al mediodía', 'scheduleHour': 'cada hora en punto', 'scheduleEvery': 'cada {{value}} horas a partir de la medianoche'};
  565631:         r1[21] = r3;
  565632:         r3 = {'startStopTone': 'Tono de Inicio y Parada', 'startStopToneSubtitle': 'Reproduce un sonido cuando la grabación comienza y se detiene.', 'previewStart': 'Inicio de Grabación', 'previewStop': 'Fin de Grabación', 'intervalTone': 'Recordatorio de Intervalo', 'intervalToneSubtitle': 'Reproduce un tono periódico durante la grabación como recordatorio. Puede interferir con el sensor de micrófono.', 'toneType': 'Tipo de Tono', 'preview': 'Vista Previa del Tono', 'sec': '{{value}}s', 'min': '{{value}}m', 'custom': 'Personalizado', 'change': 'Cambiar', 'everySeconds': 'Cada {{value}} segundos', 'everyMinutes': 'Cada {{value}} minutos', 'intervalPromptTitle': 'Intervalo (segundos)', 'intervalPromptMessage': 'Ingrese un intervalo entre 1 y 86.400 segundos (24 horas).', 'invalidInterval': 'Intervalo Inválido', 'invalidIntervalMessage': 'Ingrese un número entero entre 1 y 86.400.'};
  565633:         r1[22] = r3;
  565634:         r3 = {'uncalibratedValues': 'Valores Sin Calibrar', 'uncalibratedValuesSubtitle': 'Elige qué flujos del acelerómetro, giroscopio y magnetómetro se guardan. Sin Calibrar registra valores brutos para post-procesamiento de bajo nivel o fusión personalizada. Los demás sensores y los flujos fusionados como orientación y gravedad no se ven afectados.', 'calibratedOnly': 'Solo Calibrado', 'both': 'Ambos', 'uncalibratedOnly': 'Solo Sin Calibrar', 'uncalibratedOnlyWarning': 'Los flujos calibrados no se guardan. La mayoría de las herramientas esperan estos archivos.', 'uncalibratedUnavailableWarning': 'Este dispositivo no tiene acelerómetro sin calibrar, por lo que no se registrará ningún dato de acelerómetro. Elige Ambos o Solo Calibrado.', 'additionalLocationData': 'Datos Adicionales de Ubicación', 'additionalLocationDataSubtitle': 'Por defecto, solo se registra ubicación fusionada. Registra mediciones adicionales de GPS y red.', 'learnMoreLocation': 'Más Sobre Datos de Ubicación', 'additionalOrientationData': 'Datos Adicionales de Orientación', 'additionalOrientationDataSubtitle': '
  565635:         r1[23] = r3;
  565636:         r3 = {'highRateMotion': 'Movimiento de la Muñeca de Alta Frecuencia', 'highRateMotionSubtitle': 'Solo en los modelos más recientes de Apple Watch. Movimiento de la muñeca a mayor frecuencia y datos sin calibrar a una frecuencia aún mayor. Archivos más grandes y mayor consumo de batería.', 'learnMoreHighRateMotion': 'Más Sobre Movimiento de la Muñeca de Alta Frecuencia'};
~~~

### Hit 6: pseudo-source line 565907

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
  565895:         r2[17] = r1;
  565896:         r1 = {'startRecording': '开始记录', 'end': '结束', 'endRecording': '结束记录', 'paused': '已暂停', 'seconds': '秒', 'note': '注意：', 'httpPush': 'HTTP 推送', 'httpPushDataDropped': 'HTTP 推送：数据已丢弃', 'skipWriting': '仅串流，不在本地保存记录', 'mqtt': 'MQTT', 'mqttPush': 'MQTT 推送', 'mqttPushDataDropped': 'MQTT 推送：数据已丢弃', 'pushInterruptionNotificationBody': '数据未能送达。请检查你的网络连接和服务器。', 'mqttSubscribe': 'MQTT 订阅', 'meshtasticPush': 'Meshtastic 推送', 'meshtasticPushLastSent': 'Meshtastic 推送（上次发送 %{time}）', 'coordinatesCloaked': '坐标已隐藏', 'checkpointEnabledHour': '检查点已启用（每小时）', 'checkpointEnabledHours': '检查点已启用（每%{value}小时）', 'checkpointEnabledSchedule': '检查点已启用（%{value}触发）', 'ntpEnabled': 'NTP 已启用', 'locationPrewarming': 'Location 预热（等待中）', 'locationPrewarmingAccuracy': 'Location 预热 (±%{accuracy} m)', 'oneRuleEnabled': '1 条规则已启用', 'nRulesEnabled': '%{count} 条规则已启用', 'endRecordingConfirm': '确定要结束此记录吗？', 'continueRecording': '继续记录', 'recordingTapToWake': '记录中（点击唤醒）', 'endNow': '立即结束', 'renameRecording': '重新命名数据记录', 'saveAndExport': '保存并导出', 'annotations': '注释', 'annotationPanelHint': '点击预设以记录带有时间戳的注释，或输入自定义注释。', 'annot
  565897:         r3 = {'studyActive': '研究活动中', 'studyActiveMessage': '参与“%{studyName}”。设置已规定。点击了解更多。', 'studySettingsLocked': '此处的配置由研究者指定。退出研究以更改这些设置。', 'exporting': '正在导出记录...', 'uploading': '正在上传记录：%{progress}%', 'keepAppOpen': '保持应用程序打开，直到上传完成。'};
  565898:         r1[93] = r3;
  565899:         r3 = {'inertialSensors': '惯性传感器', 'nonInertialSensors': '非惯性传感器', 'vision': '视觉', 'watch': '手表', 'otherSensors': '其他传感器', 'deviceProperties': '设备属性', 'bluetoothBeacons': '蓝牙设备'};
  565900:         r1[94] = r3;
  565901:         r2[18] = r1;
  565902:         r1 = {'language': '语言', 'troubleshooting': '如需故障排除，点击访问 tszheichoi.com/sensorloggerhelp', 'resetToDefaults': '重置为预设值', 'restoreSettingsTitle': '恢复默认设置', 'restoreSettingsMessage': '确定要将所有设置恢复为默认值吗？已收集的数据不会受到影响。', 'restore': '恢复', 'sendPhotos': '发送图像', 'sendPhotosSubtitle': '启用相机时将图像包含在数据中。图像以 JPEG 字节的 base64 字符串编码。不支持录像模式。', 'streamDescription': '数据记录期间，数据会传输到 Sensor Logger Cloud，您可以在 Mission Control 中实时观看，并在记录期间和结束后以每小时的 zip 文件下载。', 'streamEnableSubtitle': '每条数据记录都会获得一个指向其 Stream 的私密链接。任何拥有该链接的人都可以查看，并且会计入您的云存储空间。', 'streamSendImagesSubtitle': '启用相机时，在 Stream 中包含图像。不支持视频模式。', 'manageStreamsDescription': '打开数据记录详情即可查看、分享或删除其 Stream。如需查看您的所有 Stream（包括已从本设备删除的数据记录的 Stream），请在 Sensor Logger Cloud 中验证一个邮箱，然后使用该邮箱访问 sensorlogger.app/account。', 'stream': null, 'skipWritingTitle': '不保存到本地', 'skipWritingSubtitle': '不将数据保存到设备以节省空间，仅串流至服务器。若传输失败，数据将会丢失。', 'paid': '付费', 'sectionTitle': null, 'recordingMechanism': null, 'workflow': null, 'timestamps': null, 'clock': null, 'checkpoint': null, 'audioIndicator': null, 'additionalData': null, 'watch': null, 'camera': null, 'microphone': null,
  565903:         r3 = {'enable': '启用 Stream', 'storageExplanation': '已存储的 Stream 会计入您的云存储空间。', 'tipAccess': '在 Mission Control 在线实时观看。下载每小时的文件，或通过 API 访问所有数据。', 'tipPrivacy': 'Stream 是私密的，但任何拥有链接的人都可以在记录期间和之后查看。重置链接即可撤销访问权限。', 'tipStorage': '如果云存储空间已满，流式传输会停止，但您的数据记录会继续。', 'tipConnection': '如果连接中断，几分钟的数据会先缓存，待连接恢复后发送。本地副本始终是完整的。', 'learnMore': '了解有关 Streams 的更多信息'};
  565904:         r1[12] = r3;
  565905:         r3 = {'recordingMechanism': '记录机制', 'recordingWorkflow': '记录工作流', 'timestamps': '时间戳', 'clock': '时钟', 'microphone': '麦克风', 'location': '位置', 'bluetooth': '蓝牙', 'customDecoders': '自定义解码器', 'additionalData': '附加数据', 'camera': '相机', 'watch': 'Apple Watch', 'checkpoint': '检查点', 'standardisation': '标准化', 'httpPush': 'HTTP推送', 'mqttPublishing': 'MQTT发布', 'mqttSubscription': 'MQTT订阅', 'pushInterruptions': '中断', 'meshtastic': 'Meshtastic', 'samplingFrequencies': '采样频率', 'samplingReference': '采样参考', 'sensorSections': '传感器部分', 'annotationPresets': '注释预设', 'exportShareRestore': '导出、分享和恢复', 'deviceSettings': '设备设置', 'language': '语言', 'manageStreams': '管理 Stream', 'streamTips': 'Stream 提示', 'audioIndicator': '音频指示器'};
  565906:         r1[16] = r3;
  565907:         r3 = {'confirmBeforeEnding': '结束前确认', 'confirmBeforeEndingSubtitle': '点击"结束记录"按钮时显示对话框，防止意外操作。', 'smartName': '智能命名', 'smartNameSubtitle': '如果启用位置传感器，根据位置自动命名数据记录。', 'keepAwake': '屏幕常亮', 'keepAwakeSubtitle': '保持屏幕开启，防止设备锁定。对于可能无法在后台工作的相机和蓝牙数据记录很有用。', 'keepAwakeOff': '关闭', 'keepAwakeOn': '开启', 'keepAwakeOnDim': '开启并调暗', 'keepAwakeOnBlack': '开启并全黑', 'proximityLock': '接近锁定', 'proximityLockSubtitle': '记录期间触发接近传感器时关闭屏幕，即使保持唤醒已启用。避免意外操作并节省电量。', 'inlinePreview': '实时预览', 'inlinePreviewSubtitle': '记录期间显示实时传感器数据。可能影响资源有限设备的性能。', 'liveActivity': '实时活动', 'liveActivitySubtitle': '在锁定屏幕和灵动岛显示记录计时器，并提供注释或停止按钮。按钮会打开 App。', 'inlinePreviewHistory': '预览历史', 'inlinePreviewHistorySubtitle': '控制内联预览中显示的数据量。较长的历史记录可能会降低性能。', 'inlinePreviewHistory50': '短', 'inlinePreviewHistory100': '中', 'inlinePreviewHistory200': '长', 'startRecordingOnBoot': '启动时开始记录', 'startRecordingOnBootSubtitle': '设备启动时开始记录。适用于长期数据收集。', 'extraPermissionRequired': '需要额外权限', 'extraPermissionMessage': '要启动时开始记录，必须授予"显示在顶部"权限。请在下一个屏幕上授予权限。'};
  565908:         r1[17] = r3;
  565909:         r3 = {'workflow': '工作流', 'workflowSubtitle': '经典模式下，数据在后台保存。集成模式下，将提示重新命名和导出。数据始终会保存。', 'workflowClassic': '经典', 'workflowIntegrated': '集成', 'cacheNames': '缓存名称', 'cacheNamesSubtitle': '在集成工作流中命名数据记录时，缓存名称和位置，以便在约100米内的未来数据记录预设使用它。', 'cannotChangeInStudy': '在研究中时无法更改工作流设置。'};
  565910:         r1[18] = r3;
  565911:         r3 = {'humanReadable': '易读格式', 'humanReadableSubtitle': '纪元时间（纳秒）和经过秒数始终会被记录。额外以易读格式记录时间戳。', 'humanReadableSubscription': '您需要付费订阅才能启用易读时间戳。或者，您可以自行在后处理中解析纪元时间戳。', 'timestampFormat': '时间戳格式', 'timestampFormatSubtitle': '时间戳列应使用本地时间还是 UTC。'};
  565912:         r1[19] = r3;
  565913:         r3 = {'infoText': '选择如何为测量生成时间戳。', 'deviceClockSubtitle': '使用设备时钟生成时间戳。可能随时间漂移或因设备而异。', 'networkTimeProtocolSubtitle': '将时间戳同步到 Network Time Protocol (NTP) 服务器。适用于跨设备对齐测量。', 'ntpSubscription': '您需要付费订阅才能启用 NTP 时间同步。'};
  565914:         r1[20] = r3;
  565915:         r3 = {'checkpoint': '启用检查点', 'checkpointSubtitle': '记录将按指定间隔自动分段，不会中断。', 'interval': '间隔', 'hour': '1小时', 'hours': '{{value}}小时', 'backupCallout': '与备份一起使用，可自动分段并上传长时间记录，无需手动操作。', 'mode': '时机', 'modeRelative': '相对', 'modeTimeOfDay': '每日时刻', 'modeSubtitle': '在相对模式下，间隔从记录开始的时刻起算。在每日时刻模式下，间隔从本设备本地时间的午夜起算。', 'scheduleDay': '在午夜', 'scheduleHalfDay': '在午夜和正午', 'scheduleHour': '在每个整点', 'scheduleEvery': '从午夜起每{{value}}小时'};
  565916:         r1[21] = r3;
  565917:         r3 = {'startStopTone': '开始与停止提示音', 'startStopToneSubtitle': '录制开始和停止时播放提示音。', 'previewStart': '录制开始', 'previewStop': '录制结束', 'intervalTone': '间隔提醒', 'intervalToneSubtitle': '录制期间定期播放提示音作为提醒。可能会干扰麦克风传感器。', 'toneType': '提示音类型', 'preview': '预览提示音', 'sec': '{{value}}秒', 'min': '{{value}}分', 'custom': '自定义', 'change': '更改', 'everySeconds': '每 {{value}} 秒', 'everyMinutes': '每 {{value}} 分钟', 'intervalPromptTitle': '间隔（秒）', 'intervalPromptMessage': '请输入 1 到 86,400 秒（24 小时）之间的间隔。', 'invalidInterval': '无效的间隔', 'invalidIntervalMessage': '请输入 1 到 86,400 之间的整数。'};
  565918:         r1[22] = r3;
  565919:         r3 = {'uncalibratedValues': '未校准值', 'uncalibratedValuesSubtitle': '选择保存加速度计、陀螺仪和磁力计的哪些数据流。未校准记录原始值，适用于底层后处理或自定义融合。其他传感器以及方向、重力等融合数据流不受影响。', 'calibratedOnly': '仅已校准', 'both': '两者', 'uncalibratedOnly': '仅未校准', 'uncalibratedOnlyWarning': '已校准数据流将不会保存。大多数工具需要这些文件。', 'uncalibratedUnavailableWarning': '此设备没有未校准的加速度计，因此不会记录任何加速度计数据。请选择两者或仅已校准。', 'additionalLocationData': '额外位置数据', 'additionalLocationDataSubtitle': '预设情况下，仅记录融合位置。记录来自仅GPS和仅网络的额外测量。', 'learnMoreLocation': '了解更多位置数据', 'additionalOrientationData': '额外方向数据', 'additionalOrientationDataSubtitle': '启用后，将记录以下方向传感器：', 'learnMoreOrientation': '了解更多方向数据'};
  565920:         r1[23] = r3;
  565921:         r3 = {'highRateMotion': '高频率手腕动作', 'highRateMotionSubtitle': '仅限最新的 Apple Watch 机型。以更高频率记录手腕动作，未校准数据的频率更高。文件更大，耗电量也会增加。', 'learnMoreHighRateMotion': '了解更多高频率手腕动作'};
~~~

### Hit 7: pseudo-source line 566190

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
  566178:         r2[17] = r1;
  566179:         r1 = {'startRecording': '開始記錄', 'end': '結束', 'endRecording': '結束記錄', 'paused': '已暫停', 'seconds': '秒', 'note': '注意：', 'httpPush': 'HTTP 推送', 'httpPushDataDropped': 'HTTP 推送：資料已丟棄', 'skipWriting': '僅串流，不儲存本機錄音', 'mqtt': 'MQTT', 'mqttPush': 'MQTT 推送', 'mqttPushDataDropped': 'MQTT 推送：資料已丟棄', 'pushInterruptionNotificationBody': '資料未能送達。請檢查你的連線和伺服器。', 'mqttSubscribe': 'MQTT 訂閱', 'meshtasticPush': 'Meshtastic 推送', 'meshtasticPushLastSent': 'Meshtastic 推送（上次傳送 %{time}）', 'coordinatesCloaked': '座標已隱藏', 'checkpointEnabledHour': '檢查點已啟用（每小時）', 'checkpointEnabledHours': '檢查點已啟用（每%{value}小時）', 'checkpointEnabledSchedule': '檢查點已啟用（%{value}觸發）', 'ntpEnabled': 'NTP 已啟用', 'locationPrewarming': 'Location 預熱（等待中）', 'locationPrewarmingAccuracy': 'Location 預熱 (±%{accuracy} m)', 'oneRuleEnabled': '1 條規則已啟用', 'nRulesEnabled': '%{count} 條規則已啟用', 'endRecordingConfirm': '確定要結束此記錄嗎？', 'continueRecording': '繼續記錄', 'recordingTapToWake': '記錄中（點擊喚醒）', 'endNow': '立即結束', 'renameRecording': '重新命名數據記錄', 'saveAndExport': '保存並匯出', 'annotations': '標註', 'annotationPanelHint': '點擊預設以記錄帶有時間戳的標註，或輸入自定義標註。', 'annotati
  566180:         r3 = {'studyActive': '研究活動中', 'studyActiveMessage': '參與 %{studyName}。點擊瞭解更多相關設定。', 'studySettingsLocked': '此處的設定由研究者指定。退出研究以變更這些設定。', 'exporting': '正在匯出記錄...', 'uploading': '正在上傳記錄：%{progress}%', 'keepAppOpen': '保持應用程式打開，直到上傳完成。'};
  566181:         r1[93] = r3;
  566182:         r3 = {'inertialSensors': '慣性感測器', 'nonInertialSensors': '非慣性感測器', 'vision': '視覺', 'watch': '手錶', 'otherSensors': '其他感測器', 'deviceProperties': '裝置屬性', 'bluetoothBeacons': '藍牙裝置'};
  566183:         r1[94] = r3;
  566184:         r2[18] = r1;
  566185:         r1 = {'language': '語言', 'troubleshooting': '如需排除故障，點擊訪問 tszheichoi.com/sensorloggerhelp', 'resetToDefaults': '重置為預設值', 'restoreSettingsTitle': '恢復預設設定', 'restoreSettingsMessage': '確定要將所有設定恢復為預設值嗎？已收集的資料不會受到影響。', 'restore': '恢復', 'sendPhotos': '傳送影像', 'sendPhotosSubtitle': '啟用相機時將影像包含在資料中。影像以 JPEG 位元組的 base64 字串編碼。不支援錄影模式。', 'streamDescription': '數據記錄期間，數據會傳送到 Sensor Logger Cloud，您可以在 Mission Control 中即時觀看，並在記錄期間及結束後以每小時的 zip 檔案下載。', 'streamEnableSubtitle': '每個數據記錄都會獲得一條指向其 Stream 的私人連結。任何擁有該連結的人都可以查看，並會計入您的雲端儲存空間。', 'streamSendImagesSubtitle': '啟用相機時，在 Stream 中包含影像。不支援影片模式。', 'manageStreamsDescription': '開啟數據記錄詳情即可查看、分享或刪除其 Stream。如要查看您的所有 Stream（包括已從本裝置刪除的數據記錄的 Stream），請在 Sensor Logger Cloud 中驗證一個電子郵件，然後使用該電子郵件前往 sensorlogger.app/account。', 'stream': null, 'skipWritingTitle': '不儲存至本機', 'skipWritingSubtitle': '不將資料儲存至裝置以節省空間，僅串流至伺服器。若傳輸失敗，資料將會遺失。', 'paid': '付費', 'sectionTitle': null, 'recordingMechanism': null, 'workflow': null, 'timestamps': null, 'clock': null, 'checkpoint': null, 'audioIndicator': null, 'additionalData': null, 'watch': null, 'camera': null, 'microphone': n
  566186:         r3 = {'enable': '啟用 Stream', 'storageExplanation': '已儲存的 Stream 會計入您的雲端儲存空間。', 'tipAccess': '在 Mission Control 線上即時觀看。下載每小時的檔案，或透過 API 存取所有數據。', 'tipPrivacy': 'Stream 是私密的，但任何擁有連結的人都可以在記錄期間和之後觀看。重設連結即可撤銷存取權。', 'tipStorage': '如果雲端儲存空間已滿，串流傳輸會停止，但您的數據記錄會繼續。', 'tipConnection': '如果連線中斷，幾分鐘的數據會先暫存，待連線恢復後傳送。本機副本永遠是完整的。', 'learnMore': '進一步了解 Streams'};
  566187:         r1[12] = r3;
  566188:         r3 = {'recordingMechanism': '記錄機制', 'recordingWorkflow': '記錄工作流', 'timestamps': '時間戳', 'clock': '時鐘', 'microphone': '麥克風', 'location': '位置', 'bluetooth': '藍牙', 'customDecoders': '自訂解碼器', 'additionalData': '附加數據', 'camera': '相機', 'watch': 'Apple Watch', 'checkpoint': '檢查點', 'standardisation': '標準化', 'httpPush': 'HTTP推送', 'mqttPublishing': 'MQTT發佈', 'mqttSubscription': 'MQTT訂閱', 'pushInterruptions': '中斷', 'meshtastic': 'Meshtastic', 'samplingFrequencies': '採樣頻率', 'samplingReference': '採樣參考', 'sensorSections': '感測器部分', 'annotationPresets': '預設標註', 'exportShareRestore': '匯出、分享和恢復', 'deviceSettings': '裝置設定', 'language': '語言', 'manageStreams': '管理 Stream', 'streamTips': 'Stream 提示', 'audioIndicator': '音訊指示器'};
  566189:         r1[16] = r3;
  566190:         r3 = {'confirmBeforeEnding': '結束前確認', 'confirmBeforeEndingSubtitle': '點擊"結束記錄"按鈕時顯示對話框，防止意外操作。', 'smartName': '智慧命名', 'smartNameSubtitle': '如果啟用位置感測器，根據位置自動命名數據記錄。', 'keepAwake': '螢幕常亮', 'keepAwakeSubtitle': '保持螢幕開啟，防止裝置鎖定。對於可能無法在後台工作的相機和藍牙數據記錄很有用。', 'keepAwakeOff': '關閉', 'keepAwakeOn': '開啟', 'keepAwakeOnDim': '開啟並調暗', 'keepAwakeOnBlack': '開啟並全黑', 'proximityLock': '接近鎖定', 'proximityLockSubtitle': '記錄期間觸發接近感測器時關閉螢幕，即使保持喚醒已啟用。避免意外操作並節省電量。', 'inlinePreview': '即時預覽', 'inlinePreviewSubtitle': '記錄期間顯示即時感測器數據。可能影響資源有限裝置的效能。', 'liveActivity': '即時動態', 'liveActivitySubtitle': '在鎖定畫面和動態島顯示記錄計時器，並提供註解或停止按鈕。按鈕會開啟 App。', 'inlinePreviewHistory': '預覽歷史', 'inlinePreviewHistorySubtitle': '控制內聯預覽中顯示的資料量。較長的歷史記錄可能會降低效能。', 'inlinePreviewHistory50': '短', 'inlinePreviewHistory100': '中', 'inlinePreviewHistory200': '長', 'startRecordingOnBoot': '啟動時開始記錄', 'startRecordingOnBootSubtitle': '裝置啟動時開始記錄。適用於長期數據收集。', 'extraPermissionRequired': '需要額外權限', 'extraPermissionMessage': '要啟動時開始記錄，必須授予"顯示在頂部"權限。請在下一個螢幕上授予權限。'};
  566191:         r1[17] = r3;
  566192:         r3 = {'workflow': '工作流', 'workflowSubtitle': '經典模式下，數據在後台保存。整合模式下，將提示重新命名和匯出。數據始終會保存。', 'workflowClassic': '經典', 'workflowIntegrated': '整合', 'cacheNames': '暫存名稱', 'cacheNamesSubtitle': '在整合工作流中命名數據記錄時，暫存名稱和位置，以便在約100米內的未來數據記錄預設使用它。', 'cannotChangeInStudy': '在研究中時無法更改工作流設定。'};
  566193:         r1[18] = r3;
  566194:         r3 = {'humanReadable': '易讀格式', 'humanReadableSubtitle': '紀元時間（奈秒）和經過秒數始終會被記錄。額外以易讀格式記錄時間戳。', 'humanReadableSubscription': '您需要付費訂閱才能啟用易讀時間戳。或者，您可以自行在後處理中解析紀元時間戳。', 'timestampFormat': '時間戳格式', 'timestampFormatSubtitle': '時間戳欄位應使用本地時間還是 UTC。'};
  566195:         r1[19] = r3;
  566196:         r3 = {'infoText': '選擇如何為測量生成時間戳。', 'deviceClockSubtitle': '使用裝置時鐘生成時間戳。可能隨時間偏移或因裝置而異。', 'networkTimeProtocolSubtitle': '將時間戳同步到 Network Time Protocol (NTP) 伺服器。適用於跨裝置對齊測量。', 'ntpSubscription': '您需要付費訂閱才能啟用 NTP 時間同步。'};
  566197:         r1[20] = r3;
  566198:         r3 = {'checkpoint': '啟用檢查點', 'checkpointSubtitle': '記錄將依指定間隔自動分段，不會中斷。', 'interval': '間隔', 'hour': '1小時', 'hours': '{{value}}小時', 'backupCallout': '與備份一起使用，可自動分段並上傳長時間記錄，無需手動操作。', 'mode': '時機', 'modeRelative': '相對', 'modeTimeOfDay': '每日時刻', 'modeSubtitle': '在相對模式下，間隔從記錄開始的時刻起算。在每日時刻模式下，間隔從本裝置本地時間的午夜起算。', 'scheduleDay': '在午夜', 'scheduleHalfDay': '在午夜和正午', 'scheduleHour': '在每個整點', 'scheduleEvery': '從午夜起每{{value}}小時'};
  566199:         r1[21] = r3;
  566200:         r3 = {'startStopTone': '開始與停止提示音', 'startStopToneSubtitle': '錄製開始和停止時播放提示音。', 'previewStart': '錄製開始', 'previewStop': '錄製結束', 'intervalTone': '間隔提醒', 'intervalToneSubtitle': '錄製期間定期播放提示音作為提醒。可能會干擾麥克風感測器。', 'toneType': '提示音類型', 'preview': '預覽提示音', 'sec': '{{value}}秒', 'min': '{{value}}分', 'custom': '自訂', 'change': '變更', 'everySeconds': '每 {{value}} 秒', 'everyMinutes': '每 {{value}} 分鐘', 'intervalPromptTitle': '間隔（秒）', 'intervalPromptMessage': '請輸入 1 到 86,400 秒（24 小時）之間的間隔。', 'invalidInterval': '無效的間隔', 'invalidIntervalMessage': '請輸入 1 到 86,400 之間的整數。'};
  566201:         r1[22] = r3;
  566202:         r3 = {'uncalibratedValues': '未校準值', 'uncalibratedValuesSubtitle': '選擇儲存加速度計、陀螺儀和磁力計的哪些資料流。未校準記錄原始值，適用於底層後處理或自訂融合。其他感測器以及方向、重力等融合資料流不受影響。', 'calibratedOnly': '僅已校準', 'both': '兩者', 'uncalibratedOnly': '僅未校準', 'uncalibratedOnlyWarning': '已校準資料流將不會儲存。大多數工具需要這些檔案。', 'uncalibratedUnavailableWarning': '此裝置沒有未校準的加速度計，因此不會記錄任何加速度計資料。請選擇兩者或僅已校準。', 'additionalLocationData': '額外位置數據', 'additionalLocationDataSubtitle': '預設情況下，僅記錄融合位置。記錄來自僅GPS和僅網絡的額外測量。', 'learnMoreLocation': '瞭解更多位置數據', 'additionalOrientationData': '額外方向數據', 'additionalOrientationDataSubtitle': '啟用後，將記錄以下方向感測器：', 'learnMoreOrientation': '瞭解更多方向數據'};
  566203:         r1[23] = r3;
  566204:         r3 = {'highRateMotion': '高頻率手腕動作', 'highRateMotionSubtitle': '僅限最新的 Apple Watch 機型。以更高頻率記錄手腕動作，未校準資料的頻率更高。檔案更大，耗電量也會增加。', 'learnMoreHighRateMotion': '瞭解更多高頻率手腕動作'};
~~~

### Hit 8: pseudo-source line 566473

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
  566461:         r2[17] = r1;
  566462:         r1 = {'startRecording': '記録開始', 'end': '終了', 'endRecording': '記録終了', 'paused': '一時停止中', 'seconds': '秒', 'note': '注意：', 'httpPush': 'HTTP プッシュ', 'httpPushDataDropped': 'HTTP プッシュ: データ破棄', 'skipWriting': 'ストリーミングのみ、ローカル録音なし', 'mqtt': 'MQTT', 'mqttPush': 'MQTT プッシュ', 'mqttPushDataDropped': 'MQTT プッシュ: データ破棄', 'pushInterruptionNotificationBody': 'データが届いていません。接続とサーバーを確認してください。', 'mqttSubscribe': 'MQTT サブスクライブ', 'meshtasticPush': 'Meshtastic プッシュ', 'meshtasticPushLastSent': 'Meshtastic プッシュ（最終送信 %{time}）', 'coordinatesCloaked': '座標を隠蔽', 'checkpointEnabledHour': 'チェックポイント有効（1時間ごと）', 'checkpointEnabledHours': 'チェックポイント有効（%{value}時間ごと）', 'checkpointEnabledSchedule': 'チェックポイント有効（%{value}）', 'ntpEnabled': 'NTP 有効', 'locationPrewarming': 'Location ウォームアップ（待機中）', 'locationPrewarmingAccuracy': 'Location ウォームアップ (±%{accuracy} m)', 'oneRuleEnabled': '1件のルール有効', 'nRulesEnabled': '%{count}件のルール有効', 'endRecordingConfirm': 'この記録セッションを終了してもよろしいですか？', 'continueRecording': '記録を続ける', 'recordingTapToWake': '記録中（タップで復帰）', 'endNow': '今すぐ終了', 'renameRecording': 'データ記録名を変更', 'saveAndExport': '保存してエクスポート'
  566463:         r3 = {'studyActive': '研究アクティブ', 'studyActiveMessage': '「%{studyName}」に参加中。設定は規定されています。詳細についてはタップしてください。', 'studySettingsLocked': 'ここの設定は研究者によって指定されています。変更するには研究から退出してください。', 'exporting': '記録をエクスポート中...', 'uploading': '記録をアップロード中: %{progress}%', 'keepAppOpen': 'アップロードが完了するまでアプリを開いたままにしてください。'};
  566464:         r1[93] = r3;
  566465:         r3 = {'inertialSensors': '慣性センサー', 'nonInertialSensors': '非慣性センサー', 'vision': 'ビジョン', 'watch': 'ウォッチ', 'otherSensors': 'その他のセンサー', 'deviceProperties': 'デバイスプロパティ', 'bluetoothBeacons': 'Bluetoothデバイス'};
  566466:         r1[94] = r3;
  566467:         r2[18] = r1;
  566468:         r1 = {'language': '言語', 'troubleshooting': 'トラブルシューティングについては、tszheichoi.com/sensorloggerhelpをタップして訪問してください', 'resetToDefaults': 'デフォルトにリセット', 'restoreSettingsTitle': '設定をデフォルトに戻す', 'restoreSettingsMessage': 'すべての設定をデフォルトに戻しますか？収集済みのデータには影響しません。', 'restore': '復元', 'sendPhotos': '画像を送信', 'sendPhotosSubtitle': 'カメラ有効時にペイロードに画像を含めます。画像はJPEGバイトのbase64文字列としてエンコードされます。動画モードには対応していません。', 'streamDescription': '記録中、データはSensor Logger Cloudにストリーミングされ、Mission Controlでライブで確認できます。記録中も記録後も、1時間ごとのzipファイルとしてダウンロードできます。', 'streamEnableSubtitle': '各記録には、そのStreamへの非公開リンクが付与されます。リンクを知っている人は誰でも閲覧でき、クラウドストレージの使用量に含まれます。', 'streamSendImagesSubtitle': 'カメラが有効なとき、画像をStreamに含めます。ビデオモードには対応していません。', 'manageStreamsDescription': '記録の詳細を開くと、そのStreamを表示、共有、削除できます。このデバイスから削除した記録のものも含め、すべてのStreamを確認するには、Sensor Logger Cloudでメールアドレスを認証し、そのメールアドレスでsensorlogger.app/accountにアクセスしてください。', 'stream': null, 'skipWritingTitle': 'ローカル保存をスキップ', 'skipWritingSubtitle': '容量を節約するためデバイスにデータを保存せず、サーバーにのみストリーミングします。転送に失敗した場合、データは失われます。', 'paid': '有料', 'sectionTitle': null, 'recordingMechanism': null, 'workflow': null, 'timestamp
  566469:         r3 = {'enable': 'Streamを有効にする', 'storageExplanation': '保存されたStreamはクラウドストレージの使用量に含まれます。', 'tipAccess': 'Mission Controlでオンラインでライブ視聴できます。1時間ごとのファイルをダウンロードしたり、APIですべてにアクセスしたりできます。', 'tipPrivacy': 'Streamは非公開ですが、リンクを知っている人は誰でも、記録中も記録後も閲覧できます。リンクをリセットするとアクセスを取り消せます。', 'tipStorage': 'クラウドストレージがいっぱいになるとストリーミングは停止しますが、記録は続きます。', 'tipConnection': '接続が切れた場合、数分間のデータがバッファされ、接続が戻ると送信されます。ローカルのコピーは常に完全です。', 'learnMore': 'Streamsの詳細'};
  566470:         r1[12] = r3;
  566471:         r3 = {'recordingMechanism': '記録メカニズム', 'recordingWorkflow': '記録ワークフロー', 'timestamps': 'タイムスタンプ', 'clock': '時計', 'microphone': 'マイク', 'location': '位置情報', 'bluetooth': 'Bluetooth', 'customDecoders': 'カスタムデコーダー', 'additionalData': '追加データ', 'camera': 'カメラ', 'watch': 'Apple Watch', 'checkpoint': 'チェックポイント', 'standardisation': '標準化', 'httpPush': 'HTTPプッシュ', 'mqttPublishing': 'MQTT公開', 'mqttSubscription': 'MQTTサブスクリプション', 'pushInterruptions': '中断', 'meshtastic': 'Meshtastic', 'samplingFrequencies': 'サンプリング周波数', 'samplingReference': 'サンプリングリファレンス', 'sensorSections': 'センサーセクション', 'annotationPresets': '注釈プリセット', 'exportShareRestore': 'エクスポート、共有、復元', 'deviceSettings': 'デバイス設定', 'language': '言語', 'manageStreams': 'Streamの管理', 'streamTips': 'Streamのヒント', 'audioIndicator': 'オーディオインジケーター'};
  566472:         r1[16] = r3;
  566473:         r3 = {'confirmBeforeEnding': '終了前に確認', 'confirmBeforeEndingSubtitle': '「記録終了」ボタンをタップしたときにダイアログを表示して、誤入力を防ぎます。', 'smartName': '自動命名', 'smartNameSubtitle': '位置情報センサーが有効な場合、位置に基づいてデータ記録に自動的に名前を付けます。', 'keepAwake': 'スリープ防止', 'keepAwakeSubtitle': '画面をオンに保ち、デバイスのロックを防ぎます。バックグラウンドで動作しない可能性があるカメラとBluetoothデータ記録に便利です。', 'keepAwakeOff': 'オフ', 'keepAwakeOn': 'オン', 'keepAwakeOnDim': 'オン＆ディム', 'keepAwakeOnBlack': 'オン＆ブラック', 'proximityLock': '近接ロック', 'proximityLockSubtitle': '記録中に近接センサーがトリガーされると、スリープ防止がオンの場合でも画面をオフにします。ポケットに入れているときの誤入力を避け、バッテリーを節約します。それ以外の場合は、画面がオンであるかのように動作します。', 'inlinePreview': 'インラインプレビュー', 'inlinePreviewSubtitle': '記録中にライブセンサーデータを表示します。リソースが限られたデバイスではパフォーマンスに影響を与える可能性があります。', 'liveActivity': 'ライブアクティビティ', 'liveActivitySubtitle': 'ロック画面とDynamic Islandに記録タイマーを表示し、注釈や停止のボタンを表示します。ボタンを押すとアプリが開きます。', 'inlinePreviewHistory': 'プレビュー履歴', 'inlinePreviewHistorySubtitle': 'インラインプレビューに表示されるデータ量を制御します。履歴が長いとパフォーマンスが低下する場合があります。', 'inlinePreviewHistory50': '短い', 'inlinePreviewHistory100': '中程度', 'inlinePreviewHistory200': '長い', 'startRecordingOnBoot': '起動時に記録開始', 'startRecordingOnB
  566474:         r1[17] = r3;
  566475:         r3 = {'workflow': 'ワークフロー', 'workflowSubtitle': 'クラシックモードでは、記録が終了したときにバックグラウンドでデータが保存され、管理とエクスポートが行われます。統合モードでは、名前の変更とエクスポートを求められます。データは常に保存されます。ウォッチアプリで終了したデータ記録は常にクラシックワークフローに従います。', 'workflowClassic': 'クラシック', 'workflowIntegrated': '統合', 'cacheNames': '名前をキャッシュ', 'cacheNamesSubtitle': '統合ワークフローでデータ記録に名前が付けられた場合、名前と位置をキャッシュして、約100m以内で行われた今後のデータ記録がデフォルトでそれを使用するようにします。', 'cannotChangeInStudy': '研究中はワークフロー設定を変更できません。'};
  566476:         r1[18] = r3;
  566477:         r3 = {'humanReadable': '人間が読める形式', 'humanReadableSubtitle': 'エポックナノ秒と経過秒数は常に記録されます。さらに、人間が読める形式でタイムスタンプを記録します。', 'humanReadableSubscription': '人間が読めるタイムスタンプを有効にするには、有料サブスクリプションが必要です。または、エポックタイムスタンプを自分で後処理で解析することもできます。', 'timestampFormat': 'タイムスタンプ形式', 'timestampFormatSubtitle': 'タイムスタンプ列をローカル時間とUTCのどちらにするか。'};
  566478:         r1[19] = r3;
  566479:         r3 = {'infoText': '測定のタイムスタンプの生成方法を選択します。', 'deviceClockSubtitle': 'タイムスタンプにデバイスクロックを使用します。時間の経過とともにずれたり、デバイス間で異なる場合があります。', 'networkTimeProtocolSubtitle': 'タイムスタンプを Network Time Protocol (NTP) サーバーに同期します。デバイス間で測定を揃えるのに便利です。', 'ntpSubscription': 'NTP時間同期を有効にするには、有料サブスクリプションが必要です。'};
  566480:         r1[20] = r3;
  566481:         r3 = {'checkpoint': 'チェックポイントを有効にする', 'checkpointSubtitle': '記録は指定された間隔で、中断なく自動的に分割されます。', 'interval': '間隔', 'hour': '1時間', 'hours': '{{value}}時間', 'backupCallout': 'バックアップと併用すると、長時間の記録を自動的に分割してアップロードできます。手動の操作は不要です。', 'mode': 'タイミング', 'modeRelative': '相対', 'modeTimeOfDay': '時刻', 'modeSubtitle': '相対では、間隔は記録を開始した時点から数えます。時刻では、間隔はこのデバイスの現地時間の午前0時から数えます。', 'scheduleDay': '午前0時', 'scheduleHalfDay': '午前0時と正午', 'scheduleHour': '毎正時', 'scheduleEvery': '午前0時から{{value}}時間ごと'};
  566482:         r1[21] = r3;
  566483:         r3 = {'startStopTone': '開始・停止トーン', 'startStopToneSubtitle': '録音の開始時と停止時にチャイムを再生します。', 'previewStart': '録音開始', 'previewStop': '録音終了', 'intervalTone': 'インターバルリマインダー', 'intervalToneSubtitle': '録音中にリマインダーとして定期的にトーンを再生します。マイクセンサーに干渉する場合があります。', 'toneType': 'トーンタイプ', 'preview': 'トーンを試聴', 'sec': '{{value}}秒', 'min': '{{value}}分', 'custom': 'カスタム', 'change': '変更', 'everySeconds': '{{value}}秒ごと', 'everyMinutes': '{{value}}分ごと', 'intervalPromptTitle': 'インターバル（秒）', 'intervalPromptMessage': '1〜86,400秒（24時間）の間隔を入力してください。', 'invalidInterval': '無効なインターバル', 'invalidIntervalMessage': '1〜86,400の整数を入力してください。'};
  566484:         r1[22] = r3;
  566485:         r3 = {'uncalibratedValues': '未校正値', 'uncalibratedValuesSubtitle': '加速度計・ジャイロスコープ・磁力計のどのストリームを保存するかを選択します。未校正は低レベルの後処理や独自のフュージョン向けの生の値を記録します。他のセンサーや、姿勢・重力などのフュージョンストリームには影響しません。', 'calibratedOnly': '校正済みのみ', 'both': '両方', 'uncalibratedOnly': '未校正のみ', 'uncalibratedOnlyWarning': '校正済みストリームは保存されません。多くのツールはこれらのファイルを前提としています。', 'uncalibratedUnavailableWarning': 'このデバイスには未校正の加速度センサーがないため、加速度データはまったく記録されません。両方または校正済みのみを選択してください。', 'additionalLocationData': '追加の位置情報データ', 'additionalLocationDataSubtitle': 'デフォルトでは、融合された位置情報のみが記録されます。GPS専用とネットワーク専用からの追加測定を記録します。', 'learnMoreLocation': '位置情報データの詳細', 'additionalOrientationData': '追加の向きデータ', 'additionalOrientationDataSubtitle': '有効にすると、次の方向センサーが記録されます：', 'learnMoreOrientation': '向きデータの詳細'};
  566486:         r1[23] = r3;
  566487:         r3 = {'highRateMotion': '手首モーションの高レート記録', 'highRateMotionSubtitle': '最新のApple Watchモデルのみ。手首の動きをより高いレートで、未校正データをさらに高いレートで記録します。ファイルサイズとバッテリー消費が増えます。', 'learnMoreHighRateMotion': '手首モーションの高レート記録の詳細'};
~~~

### Hit 9: pseudo-source line 566754

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
  566742:         r2[16] = r1;
  566743:         r1 = {'startRecording': 'Aufnahme starten', 'end': 'Beenden', 'endRecording': 'Aufn. beenden', 'paused': 'Pausiert', 'seconds': 'Sekunden', 'note': 'Hinweis:', 'httpPush': 'HTTP Push', 'httpPushDataDropped': 'HTTP Push: Daten verworfen', 'skipWriting': 'Nur Streamen, keine lokale Aufnahme', 'mqtt': 'MQTT', 'mqttPush': 'MQTT Push', 'mqttPushDataDropped': 'MQTT Push: Daten verworfen', 'pushInterruptionNotificationBody': 'Daten kommen nicht an. Prüfe deine Verbindung und deinen Server.', 'mqttSubscribe': 'MQTT Subscribe', 'meshtasticPush': 'Meshtastic Push', 'meshtasticPushLastSent': 'Meshtastic Push (zuletzt gesendet %{time})', 'coordinatesCloaked': 'Koordinaten verborgen', 'checkpointEnabledHour': 'Checkpoint jede Stunde aktiviert', 'checkpointEnabledHours': 'Checkpoint alle %{value} Stunden aktiviert', 'checkpointEnabledSchedule': 'Checkpoint aktiviert: %{value}', 'ntpEnabled': 'NTP aktiviert', 'locationPrewarming': 'Location-Vorwärmung (Wartet)', 'locationPrewarmingAccuracy': 'Location-Vorwärmung (±%{accuracy} m)', 'oneRuleEnabled': '1 Regel aktiviert', 'nRulesEnabled': '%{c
  566744:         r3 = {'studyActive': 'Studie aktiv', 'studyActiveMessage': 'Teilnahme an "%{studyName}". Einstellungen sind vorgeschrieben. Tippen für mehr.', 'studySettingsLocked': 'Die Konfiguration hier wird vom Studienleiter vorgegeben. Verlassen Sie die Studie, um diese zu ändern.', 'exporting': 'Aufnahme wird exportiert...', 'uploading': 'Aufnahme wird hochgeladen: %{progress}%', 'keepAppOpen': 'Halten Sie die App geöffnet, bis der Upload abgeschlossen ist.'};
  566745:         r1[93] = r3;
  566746:         r3 = {'inertialSensors': 'Inertialsensoren', 'nonInertialSensors': 'Nicht-Inertialsensoren', 'vision': 'Vision', 'watch': 'Uhr', 'otherSensors': 'Andere Sensoren', 'deviceProperties': 'Geräteeigenschaften', 'bluetoothBeacons': 'Bluetooth-Beacons'};
  566747:         r1[94] = r3;
  566748:         r2[17] = r1;
  566749:         r1 = {'language': 'Sprache', 'troubleshooting': 'Zur Fehlerbehebung tippen Sie auf tszheichoi.com/sensorloggerhelp', 'resetToDefaults': 'Auf Standardwerte zurücksetzen', 'restoreSettingsTitle': 'Einstellungen auf Standardwerte zurücksetzen', 'restoreSettingsMessage': 'Möchten Sie wirklich alle Einstellungen auf die Standardwerte zurücksetzen? Ihre gesammelten Daten werden davon nicht beeinflusst.', 'restore': 'Zurücksetzen', 'sendPhotos': 'Bilder senden', 'sendPhotosSubtitle': 'Bilder in die Nutzdaten einschließen, wenn die Kamera aktiviert ist. Bilder werden als base64-String der JPEG-Bytes kodiert. Videomodus wird nicht unterstützt.', 'streamDescription': 'Während der Aufnahme werden die Daten an die Sensor Logger Cloud gestreamt. Dort können Sie sie live in Mission Control verfolgen und während und nach der Aufnahme als stündliche ZIP-Dateien herunterladen.', 'streamEnableSubtitle': 'Jede Aufnahme erhält einen privaten Link zu ihrem Stream. Jeder mit dem Link kann ihn sehen, und er zählt zu Ihrem Cloud-Speicher.', 'streamSendImagesSubtitle': 'Bilder in den Stream aufnehmen
  566750:         r3 = {'enable': 'Stream aktivieren', 'storageExplanation': 'Gespeicherte Streams zählen zu Ihrem Cloud-Speicher.', 'tipAccess': 'Live online in Mission Control ansehen. Stündliche Dateien herunterladen oder über eine API auf alles zugreifen.', 'tipPrivacy': 'Streams sind privat, aber jeder mit dem Link kann sie ansehen, während und nach der Aufnahme. Setzen Sie den Link zurück, um den Zugriff zu entziehen.', 'tipStorage': 'Wenn Ihr Cloud-Speicher voll ist, stoppt das Streaming, aber Ihre Aufnahme läuft weiter.', 'tipConnection': 'Bricht die Verbindung ab, werden einige Minuten an Daten zwischengespeichert und gesendet, sobald sie wieder besteht. Die lokale Kopie ist immer vollständig.', 'learnMore': 'Mehr über Streams erfahren'};
  566751:         r1[12] = r3;
  566752:         r3 = {'recordingMechanism': 'Aufnahmemechanismus', 'recordingWorkflow': 'Aufnahme-Workflow', 'timestamps': 'Zeitstempel', 'clock': 'Uhr', 'microphone': 'Mikrofon', 'location': 'Standort', 'bluetooth': 'Bluetooth', 'customDecoders': 'Benutzerdefinierte Decoder', 'additionalData': 'Zusätzliche Daten', 'camera': 'Kamera', 'watch': 'Apple Watch', 'checkpoint': 'Checkpoint', 'standardisation': 'Standardisierung', 'httpPush': 'HTTP-Push', 'mqttPublishing': 'MQTT-Veröffentlichung', 'mqttSubscription': 'MQTT-Abonnement', 'pushInterruptions': 'Unterbrechungen', 'meshtastic': 'Meshtastic', 'samplingFrequencies': 'Abtastfrequenzen', 'samplingReference': 'Abtast-Referenz', 'sensorSections': 'Sensor-Sektionen', 'annotationPresets': 'Anmerkungs-Voreinstellungen', 'exportShareRestore': 'Export, Teilen & Wiederherstellen', 'deviceSettings': 'Geräteeinstellungen', 'language': 'Sprache', 'manageStreams': 'Streams verwalten', 'streamTips': 'Stream-Tipps', 'audioIndicator': 'Audio-Indikator'};
  566753:         r1[16] = r3;
  566754:         r3 = {'confirmBeforeEnding': 'Vor Beendigung bestätigen', 'confirmBeforeEndingSubtitle': 'Zeigt einen Dialog beim Tippen auf die Schaltfläche "Aufnahme beenden" an, um versehentliche Eingaben zu verhindern.', 'smartName': 'Intelligenter Name', 'smartNameSubtitle': 'Benennt Aufnahmen automatisch basierend auf dem Standort, wenn der Standortsensor aktiviert ist.', 'keepAwake': 'Wach halten', 'keepAwakeSubtitle': 'Hält den Bildschirm an und verhindert, dass das Gerät gesperrt wird. Nützlich für Kamera- und Bluetooth-Aufnahmen, die möglicherweise nicht im Hintergrund funktionieren.', 'keepAwakeOff': 'Aus', 'keepAwakeOn': 'Ein', 'keepAwakeOnDim': 'Ein & Abdunkeln', 'keepAwakeOnBlack': 'Ein & Schwarz', 'proximityLock': 'Näherungssperre', 'proximityLockSubtitle': 'Schaltet den Bildschirm aus, auch wenn Wach halten aktiviert ist, während der Aufnahme, wenn der Näherungssensor ausgelöst wird. Vermeiden Sie versehentliche Eingaben und sparen Sie Batterie, wenn das Telefon in der Tasche ist. Verhält sich ansonsten, als ob der Bildschirm eingeschaltet wäre.', 'inlinePreview': 'Inline-Vor
  566755:         r1[17] = r3;
  566756:         r3 = {'workflow': 'Workflow', 'workflowSubtitle': 'Im klassischen Modus werden Daten im Hintergrund gespeichert, um sie zu verwalten und zu exportieren, wenn eine Aufnahme endet. Im integrierten Modus werden Sie aufgefordert, umzubenennen und zu exportieren. Daten werden immer gespeichert. Aufnahmen, die in der Watch-App beendet wurden, folgen immer dem klassischen Workflow.', 'workflowClassic': 'Klassisch', 'workflowIntegrated': 'Integriert', 'cacheNames': 'Namen zwischenspeichern', 'cacheNamesSubtitle': 'Wenn einer Aufnahme im integrierten Workflow ein Name gegeben wird, speichert das System den Namen und den Standort zwischen, sodass zukünftige Aufnahmen innerhalb von ~100m standardmäßig darauf zurückgreifen.', 'cannotChangeInStudy': 'Sie können die Workflow-Einstellungen nicht ändern, während Sie in einer Studie sind.'};
  566757:         r1[18] = r3;
  566758:         r3 = {'humanReadable': 'Lesbar', 'humanReadableSubtitle': 'Epochen-Nanosekunden und verstrichene Sekunden werden immer protokolliert. Zusätzlich Zeitstempel im lesbaren Format protokollieren.', 'humanReadableSubscription': 'Sie benötigen ein kostenpflichtiges Abonnement, um lesbare Zeitstempel zu aktivieren. Alternativ können Sie die Epochen-Zeitstempel in der Nachbearbeitung selbst parsen.', 'timestampFormat': 'Zeitstempel-Format', 'timestampFormatSubtitle': 'Ob die Zeitstempelspalte in Ortszeit oder UTC sein soll.'};
  566759:         r1[19] = r3;
  566760:         r3 = {'infoText': 'Wählen Sie, wie Zeitstempel für Messungen erzeugt werden.', 'deviceClockSubtitle': 'Verwenden Sie die Geräteuhr für Zeitstempel. Kann im Laufe der Zeit abweichen oder zwischen Geräten variieren.', 'networkTimeProtocolSubtitle': 'Synchronisieren Sie Zeitstempel mit einem Network Time Protocol (NTP) Server. Nützlich für die Ausrichtung von Messungen über Geräte hinweg.', 'ntpSubscription': 'Sie benötigen ein kostenpflichtiges Abonnement, um die NTP-Zeitsynchronisation zu aktivieren.'};
  566761:         r1[20] = r3;
  566762:         r3 = {'checkpoint': 'Checkpoint aktivieren', 'checkpointSubtitle': 'Aufnahmen werden im angegebenen Intervall automatisch und ohne Unterbrechung aufgeteilt.', 'interval': 'Intervall', 'hour': '1 Stunde', 'hours': '{{value}} Stunden', 'backupCallout': 'Zusammen mit Backup verwenden, um lange Aufnahmen automatisch aufzuteilen und hochzuladen, ohne manuelle Schritte.', 'mode': 'Zeitpunkt', 'modeRelative': 'Relativ', 'modeTimeOfDay': 'Uhrzeit', 'modeSubtitle': 'Bei Relativ wird das Intervall ab dem Start der Aufnahme gezählt. Bei Uhrzeit wird das Intervall ab Mitternacht in der lokalen Zeit dieses Geräts gezählt.', 'scheduleDay': 'um Mitternacht', 'scheduleHalfDay': 'um Mitternacht und um 12 Uhr mittags', 'scheduleHour': 'zu jeder vollen Stunde', 'scheduleEvery': 'alle {{value}} Stunden ab Mitternacht'};
  566763:         r1[21] = r3;
  566764:         r3 = {'startStopTone': 'Start- & Stopp-Ton', 'startStopToneSubtitle': 'Spielt einen Klang ab, wenn die Aufnahme startet und stoppt.', 'previewStart': 'Aufnahmestart', 'previewStop': 'Aufnahmeende', 'intervalTone': 'Intervall-Erinnerung', 'intervalToneSubtitle': 'Spielt während der Aufnahme regelmäßig einen Ton als Erinnerung ab. Kann den Mikrofonsensor beeinträchtigen.', 'toneType': 'Tonart', 'preview': 'Ton anhören', 'sec': '{{value}}s', 'min': '{{value}}m', 'custom': 'Benutzerdefiniert', 'change': 'Ändern', 'everySeconds': 'Alle {{value}} Sekunden', 'everyMinutes': 'Alle {{value}} Minuten', 'intervalPromptTitle': 'Intervall (Sekunden)', 'intervalPromptMessage': 'Geben Sie ein Intervall zwischen 1 und 86.400 Sekunden (24 Stunden) ein.', 'invalidInterval': 'Ungültiges Intervall', 'invalidIntervalMessage': 'Bitte geben Sie eine ganze Zahl zwischen 1 und 86.400 ein.'};
  566765:         r1[22] = r3;
  566766:         r3 = {'uncalibratedValues': 'Unkalibrierte Werte', 'uncalibratedValuesSubtitle': 'Wählen Sie, welche Datenströme von Beschleunigungsmesser, Gyroskop und Magnetometer gespeichert werden. Unkalibriert protokolliert Rohwerte für Low-Level-Nachverarbeitung oder eigene Sensorfusion. Andere Sensoren und fusionierte Datenströme wie Orientierung und Schwerkraft sind nicht betroffen.', 'calibratedOnly': 'Nur Kalibriert', 'both': 'Beide', 'uncalibratedOnly': 'Nur Unkalibriert', 'uncalibratedOnlyWarning': 'Kalibrierte Datenströme werden nicht gespeichert. Die meisten Tools erwarten diese Dateien.', 'uncalibratedUnavailableWarning': 'Dieses Gerät hat keinen unkalibrierten Beschleunigungssensor, daher werden gar keine Beschleunigungsdaten aufgezeichnet. Wählen Sie Beide oder Nur Kalibriert.', 'additionalLocationData': 'Zusätzliche Standortdaten', 'additionalLocationDataSubtitle': 'Standardmäßig wird nur die fusionierte Position protokolliert. Protokollieren Sie zusätzliche Messungen nur von GPS und nur vom Netzwerk.', 'learnMoreLocation': 'Mehr über Standortdaten erfahren', 'additionalOri
  566767:         r1[23] = r3;
  566768:         r3 = {'highRateMotion': 'Hochfrequente Handgelenksbewegung', 'highRateMotionSubtitle': 'Nur auf den neuesten Apple Watch Modellen. Handgelenksbewegung mit höherer Rate und unkalibrierte Daten mit noch höherer Rate. Größere Dateien und höherer Akkuverbrauch.', 'learnMoreHighRateMotion': 'Mehr über hochfrequente Handgelenksbewegung erfahren'};
~~~

### Hit 10: pseudo-source line 567037

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
  567025:         r2[16] = r1;
  567026:         r1 = {'startRecording': "Démarrer l'enregistrement", 'end': 'Terminer', 'endRecording': 'Fin capture', 'paused': 'En pause', 'seconds': 'secondes', 'note': 'Note :', 'httpPush': 'HTTP Push', 'httpPushDataDropped': 'HTTP Push : Données perdues', 'skipWriting': "Diffusion Uniquement, Pas d'Enregistrement Local", 'mqtt': 'MQTT', 'mqttPush': 'MQTT Push', 'mqttPushDataDropped': 'MQTT Push : Données perdues', 'pushInterruptionNotificationBody': 'Les données ne passent pas. Vérifiez votre connexion et votre serveur.', 'mqttSubscribe': 'MQTT Subscribe', 'meshtasticPush': 'Meshtastic Push', 'meshtasticPushLastSent': 'Meshtastic Push (dernier envoi %{time})', 'coordinatesCloaked': 'Coordonnées masquées', 'checkpointEnabledHour': 'Checkpoint activé toutes les heures', 'checkpointEnabledHours': 'Checkpoint activé toutes les %{value} heures', 'checkpointEnabledSchedule': 'Checkpoint activé : %{value}', 'ntpEnabled': 'NTP activé', 'locationPrewarming': 'Préchauffage de Location (En attente)', 'locationPrewarmingAccuracy': 'Préchauffage de Location (±%{accuracy} m)', 'oneRuleEnabled': '1 rè
  567027:         r3 = {'studyActive': 'Étude active', 'studyActiveMessage': 'Participation à "%{studyName}". Les paramètres sont prescrits. Appuyez pour plus d\'informations.', 'studySettingsLocked': "La configuration ici est prescrite par l'investigateur. Quittez l'étude pour modifier ces paramètres.", 'exporting': "Exportation de l'enregistrement...", 'uploading': "Téléchargement de l'enregistrement : %{progress}%", 'keepAppOpen': "Gardez l'application ouverte jusqu'à ce que le téléchargement soit terminé."};
  567028:         r1[93] = r3;
  567029:         r3 = {'inertialSensors': 'Capteurs inertiels', 'nonInertialSensors': 'Capteurs non inertiels', 'vision': 'Vision', 'watch': 'Montre', 'otherSensors': 'Autres capteurs', 'deviceProperties': "Propriétés de l'appareil", 'bluetoothBeacons': 'Balises Bluetooth'};
  567030:         r1[94] = r3;
  567031:         r2[17] = r1;
  567032:         r1 = {'language': 'Langue', 'troubleshooting': 'Pour le dépannage, appuyez pour visiter tszheichoi.com/sensorloggerhelp', 'resetToDefaults': 'Réinitialiser aux valeurs par défaut', 'restoreSettingsTitle': 'Restaurer les paramètres par défaut', 'restoreSettingsMessage': 'Voulez-vous vraiment restaurer tous les paramètres par défaut ? Les données collectées ne seront pas affectées.', 'restore': 'Restaurer', 'sendPhotos': 'Envoyer les images', 'sendPhotosSubtitle': "Inclure les images dans les données lorsque la caméra est activée. Images encodées en chaîne base64 des octets JPEG. Le mode vidéo n'est pas pris en charge.", 'streamDescription': "Pendant l'enregistrement, les données sont diffusées vers Sensor Logger Cloud, où vous pouvez les suivre en direct dans Mission Control et les télécharger sous forme de fichiers zip horaires, pendant et après l'enregistrement.", 'streamEnableSubtitle': 'Chaque enregistrement obtient un lien privé vers son Stream. Toute personne disposant du lien peut le voir, et il est décompté de votre stockage cloud.', 'streamSendImagesSubtitle': "Inclur
  567033:         r3 = {'enable': 'Activer Stream', 'storageExplanation': 'Les Streams stockés sont décomptés de votre stockage cloud.', 'tipAccess': 'Regardez en direct en ligne dans Mission Control. Téléchargez les fichiers horaires ou accédez à tout avec une API.', 'tipPrivacy': "Les Streams sont privés, mais toute personne disposant du lien peut les voir, pendant et après. Réinitialisez le lien pour révoquer l'accès.", 'tipStorage': "Si votre stockage cloud est plein, la diffusion s'arrête mais votre enregistrement continue.", 'tipConnection': 'Si la connexion est perdue, quelques minutes de données sont mises en tampon et envoyées à son retour. La copie locale est toujours complète.', 'learnMore': 'En savoir plus sur les Streams'};
  567034:         r1[12] = r3;
  567035:         r3 = {'recordingMechanism': "Mécanisme d'enregistrement", 'recordingWorkflow': "Flux de travail d'enregistrement", 'timestamps': 'Horodatages', 'clock': 'Horloge', 'microphone': 'Microphone', 'location': 'Localisation', 'bluetooth': 'Bluetooth', 'customDecoders': 'Décodeurs personnalisés', 'additionalData': 'Données supplémentaires', 'camera': 'Caméra', 'watch': 'Apple Watch', 'checkpoint': 'Point de contrôle', 'standardisation': 'Standardisation', 'httpPush': 'HTTP Push', 'mqttPublishing': 'Publication MQTT', 'mqttSubscription': 'Abonnement MQTT', 'pushInterruptions': 'Interruptions', 'meshtastic': 'Meshtastic', 'samplingFrequencies': "Fréquences d'échantillonnage", 'samplingReference': "Référence d'échantillonnage", 'sensorSections': 'Sections de capteurs', 'annotationPresets': "Préréglages d'annotations", 'exportShareRestore': 'Exporter, partager et restaurer', 'deviceSettings': "Paramètres de l'appareil", 'language': 'Langue', 'manageStreams': 'Gérer les Streams', 'streamTips': 'Conseils Stream', 'audioIndicator': 'Indicateur Audio'};
  567036:         r1[16] = r3;
  567037:         r3 = {'confirmBeforeEnding': 'Confirmer avant de terminer', 'confirmBeforeEndingSubtitle': 'Affiche une boîte de dialogue lors de l\'appui sur le bouton "Terminer l\'enregistrement" pour éviter les entrées accidentelles.', 'smartName': 'Nom intelligent', 'smartNameSubtitle': "Nomme automatiquement les enregistrements en fonction de l'emplacement, si le capteur de localisation est activé.", 'keepAwake': 'Garder actif', 'keepAwakeSubtitle': "Garde l'écran allumé et empêche le verrouillage de l'appareil. Utile pour les enregistrements de caméra et Bluetooth qui peuvent ne pas fonctionner en arrière-plan.", 'keepAwakeOff': 'Désactivé', 'keepAwakeOn': 'Activé', 'keepAwakeOnDim': 'Activé et atténué', 'keepAwakeOnBlack': 'Activé et noir', 'proximityLock': 'Verrouillage de proximité', 'proximityLockSubtitle': "Éteint l'écran, même si Garder actif est activé, pendant l'enregistrement lorsque le capteur de proximité est déclenché. Évitez les entrées accidentelles et économisez la batterie lorsque le téléphone est dans la poche. Se comporte sinon comme si l'écran était allumé.", 'inline
  567038:         r1[17] = r3;
  567039:         r3 = {'workflow': 'Flux de travail', 'workflowSubtitle': "En mode classique, les données sont enregistrées en arrière-plan pour la gestion et l'exportation à la fin d'un enregistrement. En mode intégré, vous serez invité à renommer et exporter. Les données sont toujours enregistrées. Les enregistrements terminés sur l'application de la montre suivent toujours le flux de travail classique.", 'workflowClassic': 'Classique', 'workflowIntegrated': 'Intégré', 'cacheNames': 'Mettre en cache les noms', 'cacheNamesSubtitle': "Lorsqu'un enregistrement est nommé dans le flux de travail intégré, met en cache le nom et l'emplacement afin que les futurs enregistrements effectués dans un rayon d'environ 100 m l'utilisent par défaut.", 'cannotChangeInStudy': 'Vous ne pouvez pas modifier les paramètres de flux de travail pendant une étude.'};
  567040:         r1[18] = r3;
  567041:         r3 = {'humanReadable': 'Lisible', 'humanReadableSubtitle': "Les nanosecondes d'époque et les secondes écoulées sont toujours enregistrées. Enregistrer également les horodatages dans un format lisible.", 'humanReadableSubscription': "Vous avez besoin d'un abonnement payant pour activer les horodatages lisibles. Sinon, vous pouvez analyser les horodatages d'époque en post-traitement vous-même.", 'timestampFormat': "Format d'horodatage", 'timestampFormatSubtitle': "Si la colonne d'horodatage doit être en heure locale ou UTC."};
  567042:         r1[19] = r3;
  567043:         r3 = {'infoText': 'Choisissez comment les horodatages sont générés pour les mesures.', 'deviceClockSubtitle': "Utiliser l'horloge de l'appareil pour les horodatages. Peut dériver au fil du temps ou varier entre les appareils.", 'networkTimeProtocolSubtitle': 'Synchroniser les horodatages avec un serveur Network Time Protocol (NTP). Utile pour aligner les mesures entre les appareils.', 'ntpSubscription': "Vous avez besoin d'un abonnement payant pour activer la synchronisation NTP."};
  567044:         r1[20] = r3;
  567045:         r3 = {'checkpoint': 'Activer le point de contrôle', 'checkpointSubtitle': "Les enregistrements seront automatiquement découpés à l'intervalle spécifié, sans interruption.", 'interval': 'Intervalle', 'hour': '1 heure', 'hours': '{{value}} heures', 'backupCallout': 'À utiliser avec Sauvegarde pour découper et téléverser automatiquement les longs enregistrements, sans aucune étape manuelle.', 'mode': 'Moment', 'modeRelative': 'Relatif', 'modeTimeOfDay': 'Heure de la journée', 'modeSubtitle': "Dans Relatif, l'intervalle est compté à partir du début de l'enregistrement. Dans Heure de la journée, l'intervalle est compté à partir de minuit à l'heure locale de cet appareil.", 'scheduleDay': 'à minuit', 'scheduleHalfDay': 'à minuit et à midi', 'scheduleHour': 'à chaque heure pile', 'scheduleEvery': 'toutes les {{value}} heures à partir de minuit'};
  567046:         r1[21] = r3;
  567047:         r3 = {'startStopTone': 'Tonalité Début & Fin', 'startStopToneSubtitle': "Joue un son lorsque l'enregistrement commence et s'arrête.", 'previewStart': "Début d'Enregistrement", 'previewStop': "Fin d'Enregistrement", 'intervalTone': "Rappel d'Intervalle", 'intervalToneSubtitle': "Joue un son périodique pendant l'enregistrement comme rappel. Peut interférer avec le capteur microphone.", 'toneType': 'Type de Tonalité', 'preview': 'Aperçu du Son', 'sec': '{{value}}s', 'min': '{{value}}m', 'custom': 'Personnalisé', 'change': 'Modifier', 'everySeconds': 'Toutes les {{value}} secondes', 'everyMinutes': 'Toutes les {{value}} minutes', 'intervalPromptTitle': 'Intervalle (secondes)', 'intervalPromptMessage': 'Entrez un intervalle entre 1 et 86 400 secondes (24 heures).', 'invalidInterval': 'Intervalle Invalide', 'invalidIntervalMessage': 'Veuillez entrer un nombre entier entre 1 et 86 400.'};
  567048:         r1[22] = r3;
  567049:         r3 = {'uncalibratedValues': 'Valeurs non calibrées', 'uncalibratedValuesSubtitle': "Choisissez quels flux de l'accéléromètre, du gyroscope et du magnétomètre sont enregistrés. Non Calibré enregistre les valeurs brutes pour le post-traitement de bas niveau ou la fusion personnalisée. Les autres capteurs et les flux fusionnés comme l'orientation et la gravité ne sont pas affectés.", 'calibratedOnly': 'Calibré Seul', 'both': 'Les Deux', 'uncalibratedOnly': 'Non Calibré Seul', 'uncalibratedOnlyWarning': 'Les flux calibrés ne sont pas enregistrés. La plupart des outils attendent ces fichiers.', 'uncalibratedUnavailableWarning': "Cet appareil n'a pas d'accéléromètre non calibré, donc aucune donnée d'accéléromètre ne sera enregistrée. Choisissez Les Deux ou Calibré Seul.", 'additionalLocationData': 'Données de localisation supplémentaires', 'additionalLocationDataSubtitle': 'Par défaut, seule la localisation fusionnée est enregistrée. Enregistre des mesures supplémentaires uniquement GPS et uniquement réseau.', 'learnMoreLocation': 'En savoir plus sur les données de localisation', '
  567050:         r1[23] = r3;
  567051:         r3 = {'highRateMotion': 'Mouvement du poignet haute fréquence', 'highRateMotionSubtitle': "Uniquement sur les modèles d'Apple Watch les plus récents. Mouvement du poignet à fréquence plus élevée et données non calibrées à fréquence encore plus élevée. Fichiers plus volumineux et consommation de batterie accrue.", 'learnMoreHighRateMotion': 'En savoir plus sur le mouvement du poignet haute fréquence'};
~~~

### Hit 11: pseudo-source line 567320

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
  567308:         r2[16] = r1;
  567309:         r1 = {'startRecording': 'Iniciar Gravação', 'end': 'Encerrar', 'endRecording': 'Fim gravação', 'paused': 'Pausado', 'seconds': 'segundos', 'note': 'Nota:', 'httpPush': 'HTTP Push', 'httpPushDataDropped': 'HTTP Push: Dados descartados', 'skipWriting': 'Apenas Transmitir, Sem Gravação Local', 'mqtt': 'MQTT', 'mqttPush': 'MQTT Push', 'mqttPushDataDropped': 'MQTT Push: Dados descartados', 'pushInterruptionNotificationBody': 'Os dados não estão chegando. Verifique sua conexão e seu servidor.', 'mqttSubscribe': 'MQTT Subscribe', 'meshtasticPush': 'Meshtastic Push', 'meshtasticPushLastSent': 'Meshtastic Push (último envio %{time})', 'coordinatesCloaked': 'Coordenadas ocultas', 'checkpointEnabledHour': 'Checkpoint ativado a cada hora', 'checkpointEnabledHours': 'Checkpoint ativado a cada %{value} horas', 'checkpointEnabledSchedule': 'Checkpoint ativado: %{value}', 'ntpEnabled': 'NTP ativado', 'locationPrewarming': 'Pré-aquecimento de Location (Aguardando)', 'locationPrewarmingAccuracy': 'Pré-aquecimento de Location (±%{accuracy} m)', 'oneRuleEnabled': '1 regra ativada', 'nRulesEnable
  567310:         r3 = {'studyActive': 'Estudo Ativo', 'studyActiveMessage': 'Participando em "%{studyName}". As configurações são prescritas. Toque para mais.', 'studySettingsLocked': 'A configuração aqui é prescrita pelo investigador. Saia do estudo para alterar estas definições.', 'exporting': 'Exportando Gravação...', 'uploading': 'Enviando Gravação: %{progress}%', 'keepAppOpen': 'Mantenha o app aberto até que o upload seja concluído.'};
  567311:         r1[93] = r3;
  567312:         r3 = {'inertialSensors': 'Sensores Inerciais', 'nonInertialSensors': 'Sensores Não Inerciais', 'vision': 'Visão', 'watch': 'Relógio', 'otherSensors': 'Outros Sensores', 'deviceProperties': 'Propriedades do Dispositivo', 'bluetoothBeacons': 'Beacons Bluetooth'};
  567313:         r1[94] = r3;
  567314:         r2[17] = r1;
  567315:         r1 = {'language': 'Idioma', 'troubleshooting': 'Para solução de problemas, toque para visitar tszheichoi.com/sensorloggerhelp', 'resetToDefaults': 'Redefinir para Padrões', 'restoreSettingsTitle': 'Restaurar configurações padrão', 'restoreSettingsMessage': 'Tem certeza de que deseja restaurar todas as configurações para os padrões? Os dados coletados não serão afetados.', 'restore': 'Restaurar', 'sendPhotos': 'Enviar imagens', 'sendPhotosSubtitle': 'Incluir imagens nos dados quando a câmera estiver ativada. Imagens codificadas em string base64 dos bytes JPEG. O modo de vídeo não é suportado.', 'streamDescription': 'Durante a gravação, os dados são transmitidos para o Sensor Logger Cloud, onde você pode acompanhá-los ao vivo no Mission Control e baixá-los como arquivos zip por hora, durante e depois da gravação.', 'streamEnableSubtitle': 'Cada gravação recebe um link privado para seu Stream. Qualquer pessoa com o link pode vê-lo, e ele conta para o seu armazenamento em nuvem.', 'streamSendImagesSubtitle': 'Incluir imagens no Stream quando a câmera estiver ativada. O modo de ví
  567316:         r3 = {'enable': 'Ativar Stream', 'storageExplanation': 'Os Streams armazenados contam para o seu armazenamento em nuvem.', 'tipAccess': 'Assista ao vivo online no Mission Control. Baixe os arquivos por hora ou acesse tudo com uma API.', 'tipPrivacy': 'Os Streams são privados, mas qualquer pessoa com o link pode vê-los, durante e depois. Redefina o link para revogar o acesso.', 'tipStorage': 'Se o seu armazenamento em nuvem encher, a transmissão para, mas sua gravação continua.', 'tipConnection': 'Se a conexão cair, alguns minutos de dados ficam em buffer e são enviados quando ela voltar. A cópia local está sempre completa.', 'learnMore': 'Saiba mais sobre Streams'};
  567317:         r1[12] = r3;
  567318:         r3 = {'recordingMechanism': 'Mecanismo de Gravação', 'recordingWorkflow': 'Fluxo de Trabalho de Gravação', 'timestamps': 'Timestamps', 'clock': 'Relógio', 'microphone': 'Microfone', 'location': 'Localização', 'bluetooth': 'Bluetooth', 'customDecoders': 'Decodificadores Personalizados', 'additionalData': 'Dados Adicionais', 'camera': 'Câmera', 'watch': 'Apple Watch', 'checkpoint': 'Ponto de Verificação', 'standardisation': 'Padronização', 'httpPush': 'HTTP Push', 'mqttPublishing': 'Publicação MQTT', 'mqttSubscription': 'Assinatura MQTT', 'pushInterruptions': 'Interrupções', 'meshtastic': 'Meshtastic', 'samplingFrequencies': 'Frequências de Amostragem', 'samplingReference': 'Referência de Amostragem', 'sensorSections': 'Seções de Sensores', 'annotationPresets': 'Predefinições de Anotações', 'exportShareRestore': 'Exportar, Compartilhar e Restaurar', 'deviceSettings': 'Configurações do Dispositivo', 'language': 'Idioma', 'manageStreams': 'Gerenciar Streams', 'streamTips': 'Dicas de Stream', 'audioIndicator': 'Indicador de Áudio'};
  567319:         r1[16] = r3;
  567320:         r3 = {'confirmBeforeEnding': 'Confirmar Antes de Encerrar', 'confirmBeforeEndingSubtitle': 'Exibe um diálogo ao tocar no botão "Encerrar Gravação" para evitar entradas acidentais.', 'smartName': 'Nome Inteligente', 'smartNameSubtitle': 'Nomeia automaticamente as gravações com base na localização, se o sensor de Localização estiver habilitado.', 'keepAwake': 'Manter Ativo', 'keepAwakeSubtitle': 'Mantém a tela ligada e evita que o dispositivo bloqueie. Útil para gravações de Câmera e Bluetooth que podem não funcionar em segundo plano.', 'keepAwakeOff': 'Desligado', 'keepAwakeOn': 'Ligado', 'keepAwakeOnDim': 'Ligado e Escurecido', 'keepAwakeOnBlack': 'Ligado e Preto', 'proximityLock': 'Bloqueio de Proximidade', 'proximityLockSubtitle': 'Desliga a tela, mesmo que Manter Ativo esteja ligado, durante a gravação quando o sensor de proximidade é acionado. Evita entradas acidentais e economiza bateria quando o telefone está no bolso. Caso contrário, se comporta como se a tela estivesse ligada.', 'inlinePreview': 'Visualização Inline', 'inlinePreviewSubtitle': 'Exibe dados do sensor ao
  567321:         r1[17] = r3;
  567322:         r3 = {'workflow': 'Fluxo de Trabalho', 'workflowSubtitle': 'No modo clássico, os dados são salvos em segundo plano para gerenciamento e exportação quando uma gravação termina. No modo integrado, você será solicitado a renomear e exportar. Os dados são sempre salvos independentemente. Gravações encerradas no app do relógio sempre seguem o fluxo de trabalho clássico.', 'workflowClassic': 'Clássico', 'workflowIntegrated': 'Integrado', 'cacheNames': 'Armazenar Nomes em Cache', 'cacheNamesSubtitle': 'Quando uma gravação é nomeada no fluxo de trabalho Integrado, armazena o nome e localização em cache para que futuras gravações feitas dentro de ~100m usem-no como padrão.', 'cannotChangeInStudy': 'Você não pode alterar as configurações de fluxo de trabalho enquanto estiver em um estudo.'};
  567323:         r1[18] = r3;
  567324:         r3 = {'humanReadable': 'Legível', 'humanReadableSubtitle': 'Nanossegundos de época e segundos decorridos são sempre registrados. Registrar adicionalmente carimbos de data/hora em formato legível.', 'humanReadableSubscription': 'Você precisa de uma assinatura paga para habilitar carimbos de data/hora legíveis. Alternativamente, você pode analisar os carimbos de data/hora de época no pós-processamento por conta própria.', 'timestampFormat': 'Formato do carimbo de data/hora', 'timestampFormatSubtitle': 'Se a coluna de carimbo de data/hora deve estar em hora local ou UTC.'};
  567325:         r1[19] = r3;
  567326:         r3 = {'infoText': 'Escolha como os carimbos de data/hora são gerados para as medições.', 'deviceClockSubtitle': 'Usar o relógio do dispositivo para carimbos de data/hora. Pode apresentar desvios ao longo do tempo ou variar entre dispositivos.', 'networkTimeProtocolSubtitle': 'Sincronizar carimbos de data/hora com um servidor Network Time Protocol (NTP). Útil para alinhar medições entre dispositivos.', 'ntpSubscription': 'Você precisa de uma assinatura paga para habilitar a sincronização de tempo NTP.'};
  567327:         r1[20] = r3;
  567328:         r3 = {'checkpoint': 'Ativar Ponto de Verificação', 'checkpointSubtitle': 'As gravações serão divididas automaticamente no intervalo especificado, sem interrupção.', 'interval': 'Intervalo', 'hour': '1 hora', 'hours': '{{value}} horas', 'backupCallout': 'Use junto com Backup para dividir e enviar gravações longas automaticamente, sem etapas manuais.', 'mode': 'Momento', 'modeRelative': 'Relativo', 'modeTimeOfDay': 'Hora do Dia', 'modeSubtitle': 'Em Relativo, o intervalo é contado a partir do início da gravação. Em Hora do Dia, o intervalo é contado a partir da meia-noite no horário local deste dispositivo.', 'scheduleDay': 'à meia-noite', 'scheduleHalfDay': 'à meia-noite e ao meio-dia', 'scheduleHour': 'a cada hora em ponto', 'scheduleEvery': 'a cada {{value}} horas a partir da meia-noite'};
  567329:         r1[21] = r3;
  567330:         r3 = {'startStopTone': 'Tom de Início e Parada', 'startStopToneSubtitle': 'Toca um som quando a gravação começa e para.', 'previewStart': 'Início da Gravação', 'previewStop': 'Fim da Gravação', 'intervalTone': 'Lembrete de Intervalo', 'intervalToneSubtitle': 'Toca um tom periódico durante a gravação como lembrete. Pode interferir com o sensor de microfone.', 'toneType': 'Tipo de Tom', 'preview': 'Pré-visualizar Tom', 'sec': '{{value}}s', 'min': '{{value}}m', 'custom': 'Personalizado', 'change': 'Alterar', 'everySeconds': 'A cada {{value}} segundos', 'everyMinutes': 'A cada {{value}} minutos', 'intervalPromptTitle': 'Intervalo (segundos)', 'intervalPromptMessage': 'Insira um intervalo entre 1 e 86.400 segundos (24 horas).', 'invalidInterval': 'Intervalo Inválido', 'invalidIntervalMessage': 'Insira um número inteiro entre 1 e 86.400.'};
  567331:         r1[22] = r3;
  567332:         r3 = {'uncalibratedValues': 'Valores Não Calibrados', 'uncalibratedValuesSubtitle': 'Escolha quais fluxos do acelerómetro, giroscópio e magnetómetro são guardados. Não Calibrado regista valores brutos para pós-processamento de baixo nível ou fusão personalizada. Os outros sensores e fluxos fundidos como orientação e gravidade não são afetados.', 'calibratedOnly': 'Só Calibrado', 'both': 'Ambos', 'uncalibratedOnly': 'Só Não Calibrado', 'uncalibratedOnlyWarning': 'Os fluxos calibrados não são guardados. A maioria das ferramentas espera estes ficheiros.', 'uncalibratedUnavailableWarning': 'Este dispositivo não tem acelerómetro não calibrado, por isso não serão gravados quaisquer dados do acelerómetro. Escolha Ambos ou Só Calibrado.', 'additionalLocationData': 'Dados de Localização Adicionais', 'additionalLocationDataSubtitle': 'Por padrão, apenas a localização fundida é registrada. Registra medições adicionais apenas do GPS e apenas da rede.', 'learnMoreLocation': 'Saiba Mais Sobre Dados de Localização', 'additionalOrientationData': 'Dados de Orientação Adicionais', 'additionalO
  567333:         r1[23] = r3;
  567334:         r3 = {'highRateMotion': 'Movimento do Pulso de Alta Frequência', 'highRateMotionSubtitle': 'Apenas nos modelos mais recentes do Apple Watch. Movimento do pulso a uma frequência mais alta e dados não calibrados a uma frequência ainda mais alta. Ficheiros maiores e maior consumo de bateria.', 'learnMoreHighRateMotion': 'Saiba Mais Sobre Movimento do Pulso de Alta Frequência'};
~~~

### Hit 12: pseudo-source line 567605

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
  567593:         r2[17] = r1;
  567594:         r1 = {'startRecording': '녹화 시작', 'end': '종료', 'endRecording': '녹화 종료', 'paused': '일시정지', 'seconds': '초', 'note': '참고:', 'httpPush': 'HTTP 푸시', 'httpPushDataDropped': 'HTTP 푸시: 데이터 누락됨', 'skipWriting': '스트리밍만, 로컬 녹음 없음', 'mqtt': 'MQTT', 'mqttPush': 'MQTT 푸시', 'mqttPushDataDropped': 'MQTT 푸시: 데이터 누락됨', 'pushInterruptionNotificationBody': '데이터가 전달되지 않고 있습니다. 연결과 서버를 확인하세요.', 'mqttSubscribe': 'MQTT 구독', 'meshtasticPush': 'Meshtastic 푸시', 'meshtasticPushLastSent': 'Meshtastic 푸시 (마지막 전송 %{time})', 'coordinatesCloaked': '좌표 숨김', 'checkpointEnabledHour': '체크포인트 활성화 (매시간)', 'checkpointEnabledHours': '체크포인트 활성화 (%{value}시간마다)', 'checkpointEnabledSchedule': '%{value} 체크포인트 활성화', 'ntpEnabled': 'NTP 활성화', 'locationPrewarming': 'Location 예열 (대기 중)', 'locationPrewarmingAccuracy': 'Location 예열 (±%{accuracy} m)', 'oneRuleEnabled': '1개 규칙 활성화', 'nRulesEnabled': '%{count}개 규칙 활성화', 'endRecordingConfirm': '이 녹화 세션을 종료하시겠습니까?', 'continueRecording': '녹화 계속', 'recordingTapToWake': '녹화 중 (탭하여 깨우기)', 'endNow': '지금 종료', 'renameRecording': '녹화 이름 변경', 'saveAndExport': '저장 및 내보내기', 'annotations': '주석',
  567595:         r3 = {'studyActive': '연구 활성', 'studyActiveMessage': '"%{studyName}"에 참여 중. 설정이 지정되었습니다. 자세히 알아보려면 탭하세요.', 'studySettingsLocked': '이 설정은 연구자가 지정한 것입니다. 변경하려면 연구를 탈퇴하세요.', 'exporting': '녹화 내보내는 중...', 'uploading': '녹화 업로드 중: %{progress}%', 'keepAppOpen': '업로드가 완료될 때까지 앱을 열어 두세요.'};
  567596:         r1[93] = r3;
  567597:         r3 = {'inertialSensors': '관성 센서', 'nonInertialSensors': '비관성 센서', 'vision': '비전', 'watch': '워치', 'otherSensors': '기타 센서', 'deviceProperties': '장치 속성', 'bluetoothBeacons': '블루투스 기기'};
  567598:         r1[94] = r3;
  567599:         r2[18] = r1;
  567600:         r1 = {'language': '언어', 'troubleshooting': '문제 해결을 위해 tszheichoi.com/sensorloggerhelp를 방문하세요', 'resetToDefaults': '기본값으로 재설정', 'restoreSettingsTitle': '설정을 기본값으로 복원', 'restoreSettingsMessage': '모든 설정을 기본값으로 복원하시겠습니까? 수집된 데이터에는 영향을 미치지 않습니다.', 'restore': '복원', 'sendPhotos': '이미지 전송', 'sendPhotosSubtitle': '카메라 활성화 시 페이로드에 이미지를 포함합니다. 이미지는 JPEG 바이트의 base64 문자열로 인코딩됩니다. 동영상 모드는 지원되지 않습니다.', 'streamDescription': '녹화 중 데이터가 Sensor Logger Cloud로 스트리밍되며, Mission Control에서 실시간으로 확인하고 녹화 중과 녹화 후에 시간별 zip 파일로 다운로드할 수 있습니다.', 'streamEnableSubtitle': '각 녹화에는 해당 Stream으로 연결되는 비공개 링크가 생성됩니다. 링크가 있는 사람은 누구나 볼 수 있으며, 클라우드 저장 공간에 포함됩니다.', 'streamSendImagesSubtitle': '카메라가 활성화되어 있으면 이미지를 Stream에 포함합니다. 비디오 모드는 지원되지 않습니다.', 'manageStreamsDescription': '녹화의 세부 정보를 열어 해당 Stream을 보거나 공유하거나 삭제할 수 있습니다. 이 기기에서 삭제한 녹화의 Stream을 포함해 모든 Stream을 보려면 Sensor Logger Cloud에서 이메일을 인증한 다음, 해당 이메일로 sensorlogger.app/account에 접속하세요.', 'stream': null, 'skipWritingTitle': '로컬 저장 건너뛰기', 'skipWritingSubtitle': '공간을 절약하기 위해 기기에 데이터를 저장하지 않고 서버로만 스트리밍합니다. 전송에 실패하면 데이터가 손실됩니다.', 'paid': '유료', 'sectionTitle': null, 'reco
  567601:         r3 = {'enable': 'Stream 활성화', 'storageExplanation': '저장된 Stream은 클라우드 저장 공간에 포함됩니다.', 'tipAccess': 'Mission Control에서 온라인으로 실시간 시청하세요. 시간별 파일을 다운로드하거나 API로 모든 데이터에 접근할 수 있습니다.', 'tipPrivacy': 'Stream은 비공개이지만 링크가 있는 사람은 누구나 녹화 중과 녹화 후에 볼 수 있습니다. 접근을 취소하려면 링크를 재설정하세요.', 'tipStorage': '클라우드 저장 공간이 가득 차면 스트리밍은 중지되지만 녹화는 계속됩니다.', 'tipConnection': '연결이 끊기면 몇 분 분량의 데이터가 버퍼에 저장되었다가 연결이 돌아오면 전송됩니다. 로컬 사본은 항상 완전합니다.', 'learnMore': 'Streams 자세히 알아보기'};
  567602:         r1[12] = r3;
  567603:         r3 = {'recordingMechanism': '녹화 메커니즘', 'recordingWorkflow': '녹화 워크플로', 'timestamps': '타임스탬프', 'clock': '시계', 'microphone': '마이크', 'location': '위치', 'bluetooth': '블루투스', 'customDecoders': '사용자 지정 디코더', 'additionalData': '추가 데이터', 'camera': '카메라', 'watch': 'Apple Watch', 'checkpoint': '체크포인트', 'standardisation': '표준화', 'httpPush': 'HTTP Push', 'mqttPublishing': 'MQTT 게시', 'mqttSubscription': 'MQTT 구독', 'pushInterruptions': '중단', 'meshtastic': 'Meshtastic', 'samplingFrequencies': '샘플링 주파수', 'samplingReference': '샘플링 참조', 'sensorSections': '센서 섹션', 'annotationPresets': '주석 프리셋', 'exportShareRestore': '내보내기, 공유 및 복원', 'deviceSettings': '장치 설정', 'language': '언어', 'manageStreams': 'Stream 관리', 'streamTips': 'Stream 팁', 'audioIndicator': '오디오 표시기'};
  567604:         r1[16] = r3;
  567605:         r3 = {'confirmBeforeEnding': '종료 전 확인', 'confirmBeforeEndingSubtitle': "실수로 입력하는 것을 방지하기 위해 '녹화 종료' 버튼을 탭할 때 대화 상자를 표시합니다.", 'smartName': '스마트 이름', 'smartNameSubtitle': '위치 센서가 활성화된 경우 위치를 기반으로 녹화에 자동으로 이름을 지정합니다.', 'keepAwake': '화면 켜짐 유지', 'keepAwakeSubtitle': '화면을 켜진 상태로 유지하고 장치가 잠기는 것을 방지합니다. 백그라운드에서 작동하지 않을 수 있는 카메라 및 블루투스 녹화에 유용합니다.', 'keepAwakeOff': '꺼짐', 'keepAwakeOn': '켜짐', 'keepAwakeOnDim': '켜짐 및 어둡게', 'keepAwakeOnBlack': '켜짐 및 검은 화면', 'proximityLock': '근접 잠금', 'proximityLockSubtitle': '화면 켜짐 유지가 켜져 있어도 녹화 중 근접 센서가 트리거되면 화면을 끕니다. 휴대폰이 주머니에 있을 때 실수로 입력하는 것을 방지하고 배터리를 절약합니다. 그렇지 않으면 화면이 켜져 있는 것처럼 동작합니다.', 'inlinePreview': '인라인 미리보기', 'inlinePreviewSubtitle': '녹화 중 실시간 센서 데이터를 표시합니다. 리소스가 제한된 장치에서는 성능에 영향을 줄 수 있습니다.', 'liveActivity': '실시간 현황', 'liveActivitySubtitle': '잠금 화면과 Dynamic Island에 녹화 타이머를 표시하고 주석 추가 또는 중지 버튼을 제공합니다. 버튼을 누르면 앱이 열립니다.', 'inlinePreviewHistory': '미리보기 기록', 'inlinePreviewHistorySubtitle': '인라인 미리보기에 표시되는 데이터 양을 제어합니다. 기록이 길수록 성능이 저하될 수 있습니다.', 'inlinePreviewHistory50': '짧게', 'inlinePreviewHistory100': '보통', 'inlinePreviewHistory200': '길게', 'startRe
  567606:         r1[17] = r3;
  567607:         r3 = {'workflow': '워크플로', 'workflowSubtitle': '클래식 모드에서는 녹화가 종료될 때 백그라운드에서 데이터가 저장되어 관리 및 내보내기가 수행됩니다. 통합 모드에서는 이름을 변경하고 내보내도록 메시지가 표시됩니다. 데이터는 항상 저장됩니다. 워치 앱에서 종료된 녹화는 항상 클래식 워크플로를 따릅니다.', 'workflowClassic': '클래식', 'workflowIntegrated': '통합', 'cacheNames': '이름 캐시', 'cacheNamesSubtitle': '통합 워크플로에서 녹화에 이름이 지정되면 이름과 위치를 캐시하여 향후 ~100m 이내에서 수행된 녹화가 기본적으로 사용하도록 합니다.', 'cannotChangeInStudy': '연구 중에는 워크플로 설정을 변경할 수 없습니다.'};
  567608:         r1[18] = r3;
  567609:         r3 = {'humanReadable': '읽기 쉬운 형식', 'humanReadableSubtitle': '에포크 나노초와 경과 초는 항상 기록됩니다. 추가로 읽기 쉬운 형식으로 타임스탬프를 기록합니다.', 'humanReadableSubscription': '읽기 쉬운 타임스탬프를 활성화하려면 유료 구독이 필요합니다. 또는 에포크 타임스탬프를 직접 후처리에서 파싱할 수 있습니다.', 'timestampFormat': '타임스탬프 형식', 'timestampFormatSubtitle': '타임스탬프 열이 현지 시간 또는 UTC여야 하는지 여부.'};
  567610:         r1[19] = r3;
  567611:         r3 = {'infoText': '측정에 대한 타임스탬프 생성 방법을 선택하세요.', 'deviceClockSubtitle': '타임스탬프에 기기 시계를 사용합니다. 시간이 지남에 따라 오차가 생기거나 기기마다 다를 수 있습니다.', 'networkTimeProtocolSubtitle': 'Network Time Protocol (NTP) 서버와 타임스탬프를 동기화합니다. 기기 간 측정을 정렬하는 데 유용합니다.', 'ntpSubscription': 'NTP 시간 동기화를 활성화하려면 유료 구독이 필요합니다.'};
  567612:         r1[20] = r3;
  567613:         r3 = {'checkpoint': '체크포인트 활성화', 'checkpointSubtitle': '녹화는 지정된 간격으로 중단 없이 자동으로 분할됩니다.', 'interval': '간격', 'hour': '1시간', 'hours': '{{value}}시간', 'backupCallout': '백업과 함께 사용하면 긴 녹화를 자동으로 나누어 업로드하며, 수동 작업이 필요 없습니다.', 'mode': '시점', 'modeRelative': '상대', 'modeTimeOfDay': '시각', 'modeSubtitle': '상대에서는 녹화가 시작된 시점부터 간격이 계산됩니다. 시각에서는 이 기기의 현지 시간으로 자정부터 간격이 계산됩니다.', 'scheduleDay': '자정에', 'scheduleHalfDay': '자정과 정오에', 'scheduleHour': '매 정시에', 'scheduleEvery': '자정부터 {{value}}시간마다'};
  567614:         r1[21] = r3;
  567615:         r3 = {'startStopTone': '시작 및 종료 톤', 'startStopToneSubtitle': '녹음이 시작되고 멈출 때 차임을 재생합니다.', 'previewStart': '녹음 시작', 'previewStop': '녹음 종료', 'intervalTone': '간격 알림', 'intervalToneSubtitle': '녹음 중 알림으로 주기적으로 톤을 재생합니다. 마이크 센서에 간섭할 수 있습니다.', 'toneType': '톤 유형', 'preview': '톤 미리듣기', 'sec': '{{value}}초', 'min': '{{value}}분', 'custom': '사용자 지정', 'change': '변경', 'everySeconds': '{{value}}초마다', 'everyMinutes': '{{value}}분마다', 'intervalPromptTitle': '간격 (초)', 'intervalPromptMessage': '1에서 86,400초 (24시간) 사이의 간격을 입력하세요.', 'invalidInterval': '잘못된 간격', 'invalidIntervalMessage': '1에서 86,400 사이의 정수를 입력하세요.'};
  567616:         r1[22] = r3;
  567617:         r3 = {'uncalibratedValues': '보정되지 않은 값', 'uncalibratedValuesSubtitle': '가속도계, 자이로스코프, 자기계의 어떤 스트림을 저장할지 선택하세요. 미보정은 저수준 후처리나 커스텀 퓨전을 위한 원시 값을 기록합니다. 다른 센서와 방향, 중력 등 퓨전 스트림에는 영향이 없습니다.', 'calibratedOnly': '보정만', 'both': '둘 다', 'uncalibratedOnly': '미보정만', 'uncalibratedOnlyWarning': '보정된 스트림은 저장되지 않습니다. 대부분의 도구는 이 파일을 필요로 합니다.', 'uncalibratedUnavailableWarning': '이 기기에는 미보정 가속도계가 없어 가속도계 데이터가 전혀 기록되지 않습니다. 둘 다 또는 보정만을 선택하세요.', 'additionalLocationData': '추가 위치 데이터', 'additionalLocationDataSubtitle': '기본적으로 융합된 위치만 기록됩니다. GPS 전용 및 네트워크 전용의 추가 측정을 기록합니다.', 'learnMoreLocation': '위치 데이터에 대해 자세히 알아보기', 'additionalOrientationData': '추가 방향 데이터', 'additionalOrientationDataSubtitle': '활성화하면 다음 방향 센서가 기록됩니다:', 'learnMoreOrientation': '방향 데이터에 대해 자세히 알아보기'};
  567618:         r1[23] = r3;
  567619:         r3 = {'highRateMotion': '고속 손목 모션', 'highRateMotionSubtitle': '최신 Apple Watch 모델 전용. 손목 모션을 더 높은 속도로, 보정되지 않은 데이터를 그보다 더 높은 속도로 기록합니다. 파일이 커지고 배터리 사용량이 늘어납니다.', 'learnMoreHighRateMotion': '고속 손목 모션에 대해 자세히 알아보기'};
~~~

### Hit 13: pseudo-source line 567888

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
  567876:         r2[17] = r1;
  567877:         r1 = {'startRecording': 'रिकॉर्डिंग शुरू करें', 'end': 'समाप्त', 'endRecording': 'रेकॉर्ड बंद', 'paused': 'रुका हुआ', 'seconds': 'सेकंड', 'note': 'नोट:', 'httpPush': 'HTTP पुश', 'httpPushDataDropped': 'HTTP पुश: डेटा छूट गया', 'skipWriting': 'केवल स्ट्रीम, स्थानीय रिकॉर्डिंग नहीं', 'mqtt': 'MQTT', 'mqttPush': 'MQTT पुश', 'mqttPushDataDropped': 'MQTT पुश: डेटा छूट गया', 'pushInterruptionNotificationBody': 'डेटा नहीं पहुंच रहा है। अपना कनेक्शन और सर्वर जांचें।', 'mqttSubscribe': 'MQTT सब्सक्राइब', 'meshtasticPush': 'Meshtastic पुश', 'meshtasticPushLastSent': 'Meshtastic पुश (अंतिम बार भेजा गया %{time})', 'coordinatesCloaked': 'निर्देशांक छिपाए गए', 'checkpointEnabledHour': 'चेकपॉइंट सक्षम (हर घंटे)', 'checkpointEnabledHours': 'चेकपॉइंट सक्षम (हर %{value} घंटे)', 'checkpointEnabledSchedule': 'चेकपॉइंट सक्षम (%{value})', 'ntpEnabled': 'NTP सक्षम', 'locationPrewarming': 'Location प्री-वार्मिंग (प्रतीक्षा में)', 'locationPrewarmingAccuracy': 'Location प्री-वार्मिंग (±%{accuracy} m)', 'oneRuleEnabled': '1 नियम सक्षम', 'nRulesEnabled': '%{count} नियम सक्षम', 'endRecordingConfirm': 'क
  567878:         r3 = {'studyActive': 'अध्ययन सक्रिय है', 'studyActiveMessage': '"%{studyName}" में भाग ले रहे हैं। सेटिंग्स निर्धारित हैं। अधिक जानकारी के लिए टैप करें।', 'studySettingsLocked': 'यहाँ की सेटिंग्स शोधकर्ता द्वारा निर्धारित हैं। इन्हें बदलने के लिए अध्ययन छोड़ें।', 'exporting': 'रिकॉर्डिंग निर्यात की जा रही है...', 'uploading': 'रिकॉर्डिंग अपलोड की जा रही है: %{progress}%', 'keepAppOpen': 'अपलोड पूरा होने तक ऐप खुला रखें।'};
  567879:         r1[93] = r3;
  567880:         r3 = {'inertialSensors': 'जड़त्वीय सेंसर', 'nonInertialSensors': 'गैर-जड़त्वीय सेंसर', 'vision': 'विज़न', 'watch': 'वॉच', 'otherSensors': 'अन्य सेंसर', 'deviceProperties': 'डिवाइस गुण', 'bluetoothBeacons': 'ब्लूटूथ डिवाइस'};
  567881:         r1[94] = r3;
  567882:         r2[18] = r1;
  567883:         r1 = {'language': 'भाषा', 'troubleshooting': 'समस्या निवारण के लिए, tszheichoi.com/sensorloggerhelp पर जाने के लिए टैप करें', 'resetToDefaults': 'डिफ़ॉल्ट पर रीसेट करें', 'restoreSettingsTitle': 'सेटिंग्स को डिफ़ॉल्ट पर पुनर्स्थापित करें', 'restoreSettingsMessage': 'क्या आप वाकई सभी सेटिंग्स को डिफ़ॉल्ट पर पुनर्स्थापित करना चाहते हैं? आपके एकत्रित डेटा पर कोई प्रभाव नहीं पड़ेगा।', 'restore': 'पुनर्स्थापित करें', 'sendPhotos': 'छवियाँ भेजें', 'sendPhotosSubtitle': 'कैमरा सक्षम होने पर पेलोड में छवियाँ शामिल करें। छवियाँ JPEG बाइट्स की base64 स्ट्रिंग में एन्कोड की जाती हैं। वीडियो मोड समर्थित नहीं है।', 'streamDescription': 'रिकॉर्डिंग के दौरान डेटा Sensor Logger Cloud पर स्ट्रीम होता है, जहाँ आप इसे Mission Control में लाइव देख सकते हैं और रिकॉर्डिंग के दौरान और बाद में प्रति घंटे की zip फ़ाइलों के रूप में डाउनलोड कर सकते हैं।', 'streamEnableSubtitle': 'हर रिकॉर्डिंग को उसके Stream का एक निजी लिंक मिलता है। लिंक वाला कोई भी व्यक्ति इसे देख सकता है, और यह आपके क्लाउड स्टोरेज में गिना जाता है।', 'streamSendImagesSubtitle': 'कैमरा सक्षम होने पर Stream में छवियाँ शामिल करें। वीडि
  567884:         r3 = {'enable': 'Stream सक्षम करें', 'storageExplanation': 'संग्रहीत Streams आपके क्लाउड स्टोरेज में गिने जाते हैं।', 'tipAccess': 'Mission Control में ऑनलाइन लाइव देखें। हर घंटे की फ़ाइलें डाउनलोड करें या API से सब कुछ एक्सेस करें।', 'tipPrivacy': 'Streams निजी हैं, लेकिन लिंक वाला कोई भी व्यक्ति उन्हें रिकॉर्डिंग के दौरान और बाद में देख सकता है। एक्सेस हटाने के लिए लिंक रीसेट करें।', 'tipStorage': 'अगर आपका क्लाउड स्टोरेज भर जाता है, तो स्ट्रीमिंग रुक जाती है, लेकिन आपकी रिकॉर्डिंग जारी रहती है।', 'tipConnection': 'कनेक्शन टूटने पर कुछ मिनट का डेटा बफ़र होता है और कनेक्शन लौटने पर भेजा जाता है। लोकल कॉपी हमेशा पूरी रहती है।', 'learnMore': 'Streams के बारे में और जानें'};
  567885:         r1[12] = r3;
  567886:         r3 = {'recordingMechanism': 'रिकॉर्डिंग तंत्र', 'recordingWorkflow': 'रिकॉर्डिंग वर्कफ़्लो', 'timestamps': 'टाइमस्टैम्प', 'clock': 'घड़ी', 'microphone': 'माइक्रोफोन', 'location': 'स्थान', 'bluetooth': 'ब्लूटूथ', 'customDecoders': 'कस्टम डिकोडर', 'additionalData': 'अतिरिक्त डेटा', 'camera': 'कैमरा', 'watch': 'Apple Watch', 'checkpoint': 'चेकपॉइंट', 'standardisation': 'मानकीकरण', 'httpPush': 'HTTP पुश', 'mqttPublishing': 'MQTT पब्लिशिंग', 'mqttSubscription': 'MQTT सब्सक्रिप्शन', 'pushInterruptions': 'रुकावटें', 'meshtastic': 'Meshtastic', 'samplingFrequencies': 'सैंपलिंग फ्रीक्वेंसी', 'samplingReference': 'सैंपलिंग संदर्भ', 'sensorSections': 'सेंसर अनुभाग', 'annotationPresets': 'एनोटेशन प्रीसेट', 'exportShareRestore': 'निर्यात, साझा करें और पुनर्स्थापित करें', 'deviceSettings': 'डिवाइस सेटिंग्स', 'language': 'भाषा', 'manageStreams': 'Streams प्रबंधित करें', 'streamTips': 'Stream सुझाव', 'audioIndicator': 'ऑडियो संकेतक'};
  567887:         r1[16] = r3;
  567888:         r3 = {'confirmBeforeEnding': 'समाप्त करने से पहले पुष्टि करें', 'confirmBeforeEndingSubtitle': 'आकस्मिक इनपुट को रोकने के लिए "रिकॉर्डिंग समाप्त करें" बटन टैप करते समय एक संवाद प्रदर्शित करता है।', 'smartName': 'स्मार्ट नाम', 'smartNameSubtitle': 'यदि स्थान सेंसर सक्षम है, तो स्थान के आधार पर रिकॉर्डिंग का नाम स्वचालित रूप से दें।', 'keepAwake': 'स्क्रीन चालू रखें', 'keepAwakeSubtitle': 'स्क्रीन को चालू रखता है और डिवाइस को लॉक होने से रोकता है। कैमरा और ब्लूटूथ रिकॉर्डिंग के लिए उपयोगी है जो पृष्ठभूमि में काम नहीं कर सकते हैं।', 'keepAwakeOff': 'बंद', 'keepAwakeOn': 'चालू', 'keepAwakeOnDim': 'चालू और मंद', 'keepAwakeOnBlack': 'चालू और काला', 'proximityLock': 'प्रॉक्सिमिटी लॉक', 'proximityLockSubtitle': "रिकॉर्डिंग के दौरान प्रॉक्सिमिटी सेंसर ट्रिगर होने पर स्क्रीन को बंद कर देता है, भले ही 'स्क्रीन चालू रखें' सक्रिय हो। फोन जेब में होने पर आकस्मिक इनपुट से बचें और बैटरी बचाएं। अन्यथा ऐसा व्यवहार करता है जैसे स्क्रीन चालू हो।", 'inlinePreview': 'इनलाइन पूर्वावलोकन', 'inlinePreviewSubtitle': 'रिकॉर्डिंग के दौरान लाइव सेंसर डेटा प्रदर्शित करें। संसाधन-बाधित उपकरणों पर प्रदर्शन 
  567889:         r1[17] = r3;
  567890:         r3 = {'workflow': 'वर्कफ़्लो', 'workflowSubtitle': 'क्लासिक मोड में, रिकॉर्डिंग समाप्त होने पर प्रबंधन और निर्यात के लिए डेटा पृष्ठभूमि में सहेजा जाता है। एकीकृत मोड में, आपको नाम बदलने और निर्यात करने के लिए प्रेरित किया जाएगा। डेटा हमेशा सहेजा जाता है। वॉच ऐप पर समाप्त होने वाली रिकॉर्डिंग हमेशा क्लासिक वर्कफ़्लो का पालन करती हैं।', 'workflowClassic': 'क्लासिक', 'workflowIntegrated': 'एकीकृत', 'cacheNames': 'नामों को कैश करें', 'cacheNamesSubtitle': 'जब एकीकृत वर्कफ़्लो में रिकॉर्डिंग का नाम दिया जाता है, तो नाम और स्थान को कैश करें ताकि ~100 मीटर के भीतर भविष्य की रिकॉर्डिंग डिफ़ॉल्ट रूप से उसी पर सेट हो जाएं।', 'cannotChangeInStudy': 'अध्ययन के दौरान आप वर्कफ़्लो सेटिंग्स नहीं बदल सकते।'};
  567891:         r1[18] = r3;
  567892:         r3 = {'humanReadable': 'पठनीय प्रारूप', 'humanReadableSubtitle': 'एपोक नैनोसेकंड और बीता हुआ समय हमेशा लॉग किया जाता है। इसके अतिरिक्त पठनीय प्रारूप में टाइमस्टैम्प लॉग करें।', 'humanReadableSubscription': 'पठनीय टाइमस्टैम्प सक्षम करने के लिए आपको सशुल्क सदस्यता की आवश्यकता है। वैकल्पिक रूप से, आप स्वयं पोस्ट-प्रोसेसिंग में एपोक टाइमस्टैम्प पार्स कर सकते हैं।', 'timestampFormat': 'टाइमस्टैम्प प्रारूप', 'timestampFormatSubtitle': 'टाइमस्टैम्प कॉलम स्थानीय समय में होना चाहिए या UTC में।'};
  567893:         r1[19] = r3;
  567894:         r3 = {'infoText': 'माप के लिए टाइमस्टैम्प कैसे उत्पन्न किए जाएं, यह चुनें।', 'deviceClockSubtitle': 'टाइमस्टैम्प के लिए डिवाइस की घड़ी का उपयोग करें। समय के साथ बदल सकती है या उपकरणों के बीच भिन्न हो सकती है।', 'networkTimeProtocolSubtitle': 'Network Time Protocol (NTP) सर्वर के साथ टाइमस्टैम्प सिंक्रोनाइज़ करें। उपकरणों के बीच माप को संरेखित करने के लिए उपयोगी।', 'ntpSubscription': 'NTP समय सिंक्रोनाइज़ेशन सक्षम करने के लिए आपको सशुल्क सदस्यता की आवश्यकता है।'};
  567895:         r1[20] = r3;
  567896:         r3 = {'checkpoint': 'चेकपॉइंट सक्षम करें', 'checkpointSubtitle': 'रिकॉर्डिंग को निर्दिष्ट अंतराल पर बिना किसी रुकावट के स्वचालित रूप से विभाजित किया जाएगा।', 'interval': 'अंतराल', 'hour': '1 घंटा', 'hours': '{{value}} घंटे', 'backupCallout': 'लंबी रिकॉर्डिंग को स्वचालित रूप से विभाजित और अपलोड करने के लिए बैकअप के साथ उपयोग करें, बिना किसी मैनुअल चरण के।', 'mode': 'समय', 'modeRelative': 'सापेक्ष', 'modeTimeOfDay': 'दिन का समय', 'modeSubtitle': 'सापेक्ष में, अंतराल रिकॉर्डिंग शुरू होने के क्षण से गिना जाता है। दिन का समय में, अंतराल इस डिवाइस के स्थानीय समय में आधी रात से गिना जाता है।', 'scheduleDay': 'आधी रात को', 'scheduleHalfDay': 'आधी रात और दोपहर को', 'scheduleHour': 'हर घंटे की शुरुआत में', 'scheduleEvery': 'आधी रात से हर {{value}} घंटे पर'};
  567897:         r1[21] = r3;
  567898:         r3 = {'startStopTone': 'शुरू और बंद टोन', 'startStopToneSubtitle': 'रिकॉर्डिंग शुरू और बंद होने पर ध्वनि बजाता है।', 'previewStart': 'रिकॉर्डिंग शुरू', 'previewStop': 'रिकॉर्डिंग समाप्त', 'intervalTone': 'अंतराल अनुस्मारक', 'intervalToneSubtitle': 'रिकॉर्डिंग के दौरान अनुस्मारक के रूप में समय-समय पर टोन बजाता है। माइक्रोफ़ोन सेंसर में हस्तक्षेप कर सकता है।', 'toneType': 'टोन प्रकार', 'preview': 'टोन सुनें', 'sec': '{{value}}s', 'min': '{{value}}m', 'custom': 'कस्टम', 'change': 'बदलें', 'everySeconds': 'हर {{value}} सेकंड', 'everyMinutes': 'हर {{value}} मिनट', 'intervalPromptTitle': 'अंतराल (सेकंड)', 'intervalPromptMessage': '1 और 86,400 सेकंड (24 घंटे) के बीच अंतराल दर्ज करें।', 'invalidInterval': 'अमान्य अंतराल', 'invalidIntervalMessage': 'कृपया 1 और 86,400 के बीच पूर्ण संख्या दर्ज करें।'};
  567899:         r1[22] = r3;
  567900:         r3 = {'uncalibratedValues': 'अनकैलिब्रेटेड मान', 'uncalibratedValuesSubtitle': 'चुनें कि एक्सेलेरोमीटर, जायरोस्कोप और मैग्नेटोमीटर की कौन सी धाराएँ सहेजी जाएँ। अनकैलिब्रेटेड निम्न-स्तरीय पोस्ट-प्रोसेसिंग या कस्टम फ़्यूज़न के लिए कच्चे मान लॉग करता है। अन्य सेंसर और ओरिएंटेशन व ग्रेविटी जैसी फ़्यूज़्ड धाराएँ प्रभावित नहीं होतीं।', 'calibratedOnly': 'केवल कैलिब्रेटेड', 'both': 'दोनों', 'uncalibratedOnly': 'केवल अनकैलिब्रेटेड', 'uncalibratedOnlyWarning': 'कैलिब्रेटेड धाराएँ सहेजी नहीं जाएँगी। अधिकांश टूल इन फ़ाइलों की अपेक्षा करते हैं।', 'uncalibratedUnavailableWarning': 'इस डिवाइस में अनकैलिब्रेटेड एक्सेलेरोमीटर नहीं है, इसलिए एक्सेलेरोमीटर का कोई भी डेटा रिकॉर्ड नहीं होगा। दोनों या केवल कैलिब्रेटेड चुनें।', 'additionalLocationData': 'अतिरिक्त स्थान डेटा', 'additionalLocationDataSubtitle': 'डिफ़ॉल्ट रूप से, केवल फ़्यूज्ड स्थान लॉग किया जाता है। केवल GPS और केवल नेटवर्क से अतिरिक्त मापन लॉग करें।', 'learnMoreLocation': 'स्थान डेटा के बारे में अधिक जानें', 'additionalOrientationData': 'अतिरिक्त ओरिएंटेशन डेटा', 'additionalOrientationDataSubtitle': 'सक्षम होने पर, निम्नलिखित ओरिएं
  567901:         r1[23] = r3;
  567902:         r3 = {'highRateMotion': 'हाई-रेट रिस्ट मोशन', 'highRateMotionSubtitle': 'केवल नवीनतम Apple Watch मॉडल पर। कलाई की गति ज़्यादा दर पर और अनकैलिब्रेटेड डेटा उससे भी ज़्यादा दर पर। फ़ाइलें बड़ी होती हैं और बैटरी की खपत बढ़ती है।', 'learnMoreHighRateMotion': 'हाई-रेट रिस्ट मोशन के बारे में अधिक जानें'};
~~~

### Hit 14: pseudo-source line 568171

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
  568159:         r2[17] = r1;
  568160:         r1 = {'startRecording': 'Bắt đầu ghi', 'end': 'Kết thúc', 'endRecording': 'Kết thúc ghi', 'paused': 'Đã tạm dừng', 'seconds': 'giây', 'note': 'Ghi chú:', 'httpPush': 'HTTP Push', 'httpPushDataDropped': 'HTTP Push: Đã bỏ dữ liệu', 'skipWriting': 'Chỉ Truyền Phát, Không Lưu Bản Ghi Cục Bộ', 'mqtt': 'MQTT', 'mqttPush': 'MQTT Push', 'mqttPushDataDropped': 'MQTT Push: Đã bỏ dữ liệu', 'pushInterruptionNotificationBody': 'Dữ liệu không đến được. Hãy kiểm tra kết nối và máy chủ của bạn.', 'mqttSubscribe': 'MQTT Subscribe', 'meshtasticPush': 'Meshtastic Push', 'meshtasticPushLastSent': 'Meshtastic Push (gửi lần cuối %{time})', 'coordinatesCloaked': 'Tọa độ đã che', 'checkpointEnabledHour': 'Đã bật điểm kiểm tra mỗi giờ', 'checkpointEnabledHours': 'Đã bật điểm kiểm tra mỗi %{value} giờ', 'checkpointEnabledSchedule': 'Đã bật điểm kiểm tra %{value}', 'ntpEnabled': 'Đã bật NTP', 'locationPrewarming': 'Làm nóng trước Location (Đang chờ)', 'locationPrewarmingAccuracy': 'Làm nóng trước Location (±%{accuracy} m)', 'oneRuleEnabled': '1 quy tắc đã bật', 'nRulesEnabled': '%{count} quy tắc đã bật
  568161:         r3 = {'studyActive': 'Nghiên cứu đang hoạt động', 'studyActiveMessage': 'Đang tham gia "%{studyName}". Cài đặt được quy định. Nhấn để biết thêm.', 'studySettingsLocked': 'Cấu hình ở đây được quy định bởi người nghiên cứu. Rời khỏi nghiên cứu để thay đổi.', 'exporting': 'Đang xuất bản ghi...', 'uploading': 'Đang tải bản ghi lên: %{progress}%', 'keepAppOpen': 'Giữ ứng dụng mở cho đến khi tải lên hoàn tất.'};
  568162:         r1[93] = r3;
  568163:         r3 = {'inertialSensors': 'Cảm biến quán tính', 'nonInertialSensors': 'Cảm biến phi quán tính', 'vision': 'Thị giác', 'watch': 'Đồng hồ', 'otherSensors': 'Cảm biến khác', 'deviceProperties': 'Thuộc tính thiết bị', 'bluetoothBeacons': 'Beacon Bluetooth'};
  568164:         r1[94] = r3;
  568165:         r2[18] = r1;
  568166:         r1 = {'language': 'Ngôn ngữ', 'troubleshooting': 'Để khắc phục sự cố, nhấn để truy cập tszheichoi.com/sensorloggerhelp', 'resetToDefaults': 'Đặt lại mặc định', 'restoreSettingsTitle': 'Khôi phục cài đặt mặc định', 'restoreSettingsMessage': 'Bạn có chắc chắn muốn khôi phục tất cả cài đặt về mặc định không? Dữ liệu đã thu thập sẽ không bị ảnh hưởng.', 'restore': 'Khôi phục', 'sendPhotos': 'Gửi hình ảnh', 'sendPhotosSubtitle': 'Bao gồm hình ảnh trong gói tin khi Camera được bật. Hình ảnh được mã hóa dưới dạng chuỗi base64 của byte JPEG. Chế độ video không được hỗ trợ.', 'streamDescription': 'Trong khi ghi, dữ liệu được truyền đến Sensor Logger Cloud, nơi bạn có thể xem trực tiếp trong Mission Control và tải xuống dưới dạng tệp zip theo giờ, trong và sau khi ghi.', 'streamEnableSubtitle': 'Mỗi bản ghi có một liên kết riêng tư đến Stream của nó. Bất kỳ ai có liên kết đều có thể xem, và Stream được tính vào dung lượng đám mây của bạn.', 'streamSendImagesSubtitle': 'Đưa hình ảnh vào Stream khi Camera được bật. Không hỗ trợ chế độ video.', 'manageStreamsDescription': 'Mở chi tiết của
  568167:         r3 = {'enable': 'Bật Stream', 'storageExplanation': 'Các Stream đã lưu được tính vào dung lượng đám mây của bạn.', 'tipAccess': 'Xem trực tiếp trực tuyến trong Mission Control. Tải xuống các tệp theo giờ hoặc truy cập mọi thứ bằng API.', 'tipPrivacy': 'Stream là riêng tư, nhưng bất kỳ ai có liên kết đều có thể xem, cả trong và sau khi ghi. Đặt lại liên kết để thu hồi quyền truy cập.', 'tipStorage': 'Nếu dung lượng đám mây đầy, việc truyền dữ liệu sẽ dừng nhưng bản ghi của bạn vẫn tiếp tục.', 'tipConnection': 'Nếu mất kết nối, vài phút dữ liệu sẽ được lưu đệm và gửi khi có kết nối trở lại. Bản sao cục bộ luôn đầy đủ.', 'learnMore': 'Tìm hiểu thêm về Streams'};
  568168:         r1[12] = r3;
  568169:         r3 = {'recordingMechanism': 'Cơ chế ghi', 'recordingWorkflow': 'Quy trình ghi', 'timestamps': 'Dấu thời gian', 'clock': 'Đồng hồ', 'microphone': 'Micrô', 'location': 'Vị trí', 'bluetooth': 'Bluetooth', 'customDecoders': 'Bộ giải mã tùy chỉnh', 'additionalData': 'Dữ liệu bổ sung', 'camera': 'Camera', 'watch': 'Apple Watch', 'checkpoint': 'Điểm kiểm tra', 'standardisation': 'Chuẩn hóa', 'httpPush': 'HTTP Push', 'mqttPublishing': 'MQTT Publishing', 'mqttSubscription': 'MQTT Subscription', 'pushInterruptions': 'Gián đoạn', 'meshtastic': 'Meshtastic', 'samplingFrequencies': 'Tần số lấy mẫu', 'samplingReference': 'Tham chiếu lấy mẫu', 'sensorSections': 'Phần cảm biến', 'annotationPresets': 'Mẫu chú thích', 'exportShareRestore': 'Xuất, Chia sẻ & Khôi phục', 'deviceSettings': 'Cài đặt thiết bị', 'language': 'Ngôn ngữ', 'manageStreams': 'Quản lý Stream', 'streamTips': 'Mẹo về Stream', 'audioIndicator': 'Chỉ báo Âm thanh'};
  568170:         r1[16] = r3;
  568171:         r3 = {'confirmBeforeEnding': 'Xác nhận trước khi kết thúc', 'confirmBeforeEndingSubtitle': 'Hiển thị hộp thoại khi nhấn nút "Kết thúc ghi" để ngăn thao tác nhầm.', 'smartName': 'Đặt tên thông minh', 'smartNameSubtitle': 'Tự động đặt tên bản ghi dựa trên vị trí, nếu cảm biến Vị trí được bật.', 'keepAwake': 'Giữ màn hình bật', 'keepAwakeSubtitle': 'Giữ màn hình bật và ngăn thiết bị khóa. Hữu ích cho bản ghi Camera và Bluetooth có thể không hoạt động trong nền.', 'keepAwakeOff': 'Tắt', 'keepAwakeOn': 'Bật', 'keepAwakeOnDim': 'Bật & Làm mờ', 'keepAwakeOnBlack': 'Bật & Màn hình đen', 'proximityLock': 'Khóa cận kề', 'proximityLockSubtitle': 'Tắt màn hình, ngay cả khi Giữ màn hình bật đang bật, trong khi ghi khi cảm biến cận kề được kích hoạt. Tránh thao tác nhầm và tiết kiệm pin khi điện thoại trong túi. Nếu không thì hoạt động như màn hình đang bật.', 'inlinePreview': 'Xem trước trực tiếp', 'inlinePreviewSubtitle': 'Hiển thị dữ liệu cảm biến trực tiếp trong khi ghi. Có thể ảnh hưởng hiệu suất trên thiết bị hạn chế tài nguyên.', 'liveActivity': 'Hoạt động trực tiếp', 'liveActivityS
  568172:         r1[17] = r3;
  568173:         r3 = {'workflow': 'Quy trình', 'workflowSubtitle': 'Trong chế độ cổ điển, dữ liệu được lưu trong nền để quản lý và xuất khi bản ghi kết thúc. Trong chế độ tích hợp, bạn sẽ được nhắc đổi tên và xuất. Dữ liệu luôn được lưu bất kể. Bản ghi kết thúc trên ứng dụng đồng hồ luôn theo quy trình cổ điển.', 'workflowClassic': 'Cổ điển', 'workflowIntegrated': 'Tích hợp', 'cacheNames': 'Lưu đệm tên', 'cacheNamesSubtitle': 'Khi bản ghi được đặt tên trong quy trình Tích hợp, lưu đệm tên và vị trí để các bản ghi trong tương lai được tạo trong phạm vi ~100m sẽ mặc định sử dụng nó.', 'cannotChangeInStudy': 'Bạn không thể thay đổi cài đặt quy trình khi đang trong nghiên cứu.'};
  568174:         r1[18] = r3;
  568175:         r3 = {'humanReadable': 'Dễ đọc', 'humanReadableSubtitle': 'Epoch nano giây và giây đã trôi qua luôn được ghi. Ngoài ra, ghi dấu thời gian ở định dạng dễ đọc.', 'humanReadableSubscription': 'Bạn cần đăng ký trả phí để bật dấu thời gian dễ đọc. Ngoài ra, bạn có thể tự phân tích dấu thời gian epoch trong xử lý hậu kỳ.', 'timestampFormat': 'Định dạng dấu thời gian', 'timestampFormatSubtitle': 'Cột dấu thời gian nên theo giờ địa phương hay UTC.'};
  568176:         r1[19] = r3;
  568177:         r3 = {'infoText': 'Chọn cách tạo dấu thời gian cho các phép đo.', 'deviceClockSubtitle': 'Sử dụng đồng hồ thiết bị cho dấu thời gian. Có thể trôi theo thời gian hoặc khác nhau giữa các thiết bị.', 'networkTimeProtocolSubtitle': 'Đồng bộ dấu thời gian với máy chủ Network Time Protocol (NTP). Hữu ích để căn chỉnh phép đo giữa các thiết bị.', 'ntpSubscription': 'Bạn cần đăng ký trả phí để bật đồng bộ NTP Time.'};
  568178:         r1[20] = r3;
  568179:         r3 = {'checkpoint': 'Bật điểm kiểm tra', 'checkpointSubtitle': 'Các bản ghi sẽ tự động được chia theo khoảng thời gian đã chỉ định, không gián đoạn.', 'interval': 'Khoảng thời gian', 'hour': '1 giờ', 'hours': '{{value}} giờ', 'backupCallout': 'Dùng cùng Sao lưu để tự động chia và tải lên các bản ghi dài mà không cần thao tác thủ công.', 'mode': 'Cách tính', 'modeRelative': 'Tương đối', 'modeTimeOfDay': 'Thời gian trong ngày', 'modeSubtitle': 'Ở Tương đối, khoảng thời gian được tính từ khi bắt đầu ghi. Ở Thời gian trong ngày, khoảng thời gian được tính từ nửa đêm theo giờ địa phương của thiết bị này.', 'scheduleDay': 'vào nửa đêm', 'scheduleHalfDay': 'vào nửa đêm và giữa trưa', 'scheduleHour': 'vào đầu mỗi giờ', 'scheduleEvery': 'mỗi {{value}} giờ tính từ nửa đêm'};
  568180:         r1[21] = r3;
  568181:         r3 = {'startStopTone': 'Âm Bắt đầu & Dừng', 'startStopToneSubtitle': 'Phát âm thanh khi bắt đầu và dừng ghi.', 'previewStart': 'Bắt đầu Ghi', 'previewStop': 'Kết thúc Ghi', 'intervalTone': 'Nhắc nhở Khoảng thời gian', 'intervalToneSubtitle': 'Phát âm thanh định kỳ trong khi ghi như một lời nhắc. Có thể ảnh hưởng đến cảm biến micrô.', 'toneType': 'Loại Âm', 'preview': 'Nghe thử Âm', 'sec': '{{value}}s', 'min': '{{value}}m', 'custom': 'Tùy chỉnh', 'change': 'Thay đổi', 'everySeconds': 'Mỗi {{value}} giây', 'everyMinutes': 'Mỗi {{value}} phút', 'intervalPromptTitle': 'Khoảng thời gian (giây)', 'intervalPromptMessage': 'Nhập khoảng thời gian từ 1 đến 86.400 giây (24 giờ).', 'invalidInterval': 'Khoảng thời gian Không hợp lệ', 'invalidIntervalMessage': 'Vui lòng nhập số nguyên từ 1 đến 86.400.'};
  568182:         r1[22] = r3;
  568183:         r3 = {'uncalibratedValues': 'Giá trị chưa hiệu chuẩn', 'uncalibratedValuesSubtitle': 'Chọn luồng dữ liệu nào của gia tốc kế, con quay hồi chuyển và từ kế được lưu. Chưa Hiệu Chuẩn ghi giá trị thô cho hậu xử lý cấp thấp hoặc tự kết hợp cảm biến. Các cảm biến khác và các luồng kết hợp như hướng và trọng lực không bị ảnh hưởng.', 'calibratedOnly': 'Chỉ Đã Hiệu Chuẩn', 'both': 'Cả Hai', 'uncalibratedOnly': 'Chỉ Chưa Hiệu Chuẩn', 'uncalibratedOnlyWarning': 'Các luồng đã hiệu chuẩn sẽ không được lưu. Hầu hết công cụ cần các tệp này.', 'uncalibratedUnavailableWarning': 'Thiết bị này không có gia tốc kế chưa hiệu chuẩn, nên sẽ không có dữ liệu gia tốc kế nào được ghi. Hãy chọn Cả Hai hoặc Chỉ Đã Hiệu Chuẩn.', 'additionalLocationData': 'Dữ liệu vị trí bổ sung', 'additionalLocationDataSubtitle': 'Theo mặc định, chỉ vị trí kết hợp được ghi. Ghi thêm phép đo chỉ từ GPS và chỉ từ mạng.', 'learnMoreLocation': 'Tìm hiểu thêm về dữ liệu vị trí', 'additionalOrientationData': 'Dữ liệu hướng bổ sung', 'additionalOrientationDataSubtitle': 'Khi bật, các cảm biến hướng sau được ghi:', 'learnMoreOr
  568184:         r1[23] = r3;
  568185:         r3 = {'highRateMotion': 'Chuyển động cổ tay tần số cao', 'highRateMotionSubtitle': 'Chỉ trên các mẫu Apple Watch mới nhất. Chuyển động cổ tay ở tần số cao hơn và dữ liệu chưa hiệu chuẩn ở tần số còn cao hơn nữa. Tệp lớn hơn và tốn pin hơn.', 'learnMoreHighRateMotion': 'Tìm hiểu thêm về chuyển động cổ tay tần số cao'};
~~~

### Hit 15: pseudo-source line 568454

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
  568442:         r2[17] = r1;
  568443:         r1 = {'startRecording': 'Kaydı Başlat', 'end': 'Bitir', 'endRecording': 'Kaydı Bitir', 'paused': 'Duraklatıldı', 'seconds': 'saniye', 'note': 'Not:', 'httpPush': 'HTTP Push', 'httpPushDataDropped': 'HTTP Push: Veri Kaybedildi', 'skipWriting': 'Yalnızca Akış, Yerel Kayıt Yok', 'mqtt': 'MQTT', 'mqttPush': 'MQTT Push', 'mqttPushDataDropped': 'MQTT Push: Veri Kaybedildi', 'pushInterruptionNotificationBody': 'Veriler ulaşmıyor. Bağlantınızı ve sunucunuzu kontrol edin.', 'mqttSubscribe': 'MQTT Abone Ol', 'meshtasticPush': 'Meshtastic Push', 'meshtasticPushLastSent': 'Meshtastic Push (son gönderim %{time})', 'coordinatesCloaked': 'Koordinatlar Gizlendi', 'checkpointEnabledHour': 'Kontrol Noktası Etkin (Saatte Bir)', 'checkpointEnabledHours': 'Kontrol Noktası Etkin (%{value} Saatte Bir)', 'checkpointEnabledSchedule': 'Kontrol Noktası Etkin (%{value})', 'ntpEnabled': 'NTP Etkin', 'locationPrewarming': 'Location Ön Isıtma (Bekleniyor)', 'locationPrewarmingAccuracy': 'Location Ön Isıtma (±%{accuracy} m)', 'oneRuleEnabled': '1 Kural Etkin', 'nRulesEnabled': '%{count} Kural Etkin', 'endRe
  568444:         r3 = {'studyActive': 'Çalışma Aktif', 'studyActiveMessage': '"%{studyName}" çalışmasına katılım. Ayarlar belirlenmiş. Daha fazlası için dokunun.', 'studySettingsLocked': 'Buradaki yapılandırma araştırmacı tarafından belirlenmiştir. Bunları değiştirmek için çalışmadan ayrılın.', 'exporting': 'Kayıt Dışa Aktarılıyor...', 'uploading': 'Kayıt Yükleniyor: %{progress}%', 'keepAppOpen': 'Yükleme tamamlanana kadar uygulamayı açık tutun.'};
  568445:         r1[93] = r3;
  568446:         r3 = {'inertialSensors': 'Atalet Sensörleri', 'nonInertialSensors': 'Atalet Dışı Sensörler', 'vision': 'Görüntü', 'watch': 'Saat', 'otherSensors': 'Diğer Sensörler', 'deviceProperties': 'Cihaz Özellikleri', 'bluetoothBeacons': 'Bluetooth İşaretçileri'};
  568447:         r1[94] = r3;
  568448:         r2[18] = r1;
  568449:         r1 = {'language': 'Dil', 'troubleshooting': 'Sorun giderme için tszheichoi.com/sensorloggerhelp adresini ziyaret etmek üzere dokunun', 'resetToDefaults': 'Varsayılanlara Sıfırla', 'restoreSettingsTitle': 'Ayarları Varsayılanlara Geri Yükle', 'restoreSettingsMessage': 'Tüm ayarları varsayılan değerlerine geri yüklemek istediğinizden emin misiniz? Topladığınız veriler bundan etkilenmeyecektir.', 'restore': 'Geri Yükle', 'sendPhotos': 'Görüntü Gönder', 'sendPhotosSubtitle': 'Kamera etkinken yüke görüntüleri dahil edin. Görüntüler JPEG baytlarının base64 dizesi olarak kodlanır. Video modu desteklenmez.', 'streamDescription': "Kayıt sırasında veriler Sensor Logger Cloud'a aktarılır; burada verileri Mission Control'de canlı izleyebilir, kayıt sırasında ve sonrasında saatlik zip dosyaları olarak indirebilirsiniz.", 'streamEnableSubtitle': "Her kayıt, Stream'ine özel bir bağlantı alır. Bağlantıya sahip herkes onu görebilir ve bulut depolama alanınızdan düşülür.", 'streamSendImagesSubtitle': "Kamera etkinken görüntüleri Stream'e dahil et. Video modu desteklenmez.", 'manageStreamsDescr
  568450:         r3 = {'enable': "Stream'i Etkinleştir", 'storageExplanation': "Saklanan Stream'ler bulut depolama alanınızdan düşülür.", 'tipAccess': "Mission Control'de çevrimiçi canlı izleyin. Saatlik dosyaları indirin veya bir API ile her şeye erişin.", 'tipPrivacy': "Stream'ler özeldir, ancak bağlantıya sahip herkes kayıt sırasında ve sonrasında görüntüleyebilir. Erişimi iptal etmek için bağlantıyı sıfırlayın.", 'tipStorage': 'Bulut depolama alanınız dolarsa veri akışı durur ama kaydınız devam eder.', 'tipConnection': 'Bağlantı kesilirse birkaç dakikalık veri arabelleğe alınır ve bağlantı geri geldiğinde gönderilir. Yerel kopya her zaman eksiksizdir.', 'learnMore': 'Streams hakkında daha fazla bilgi'};
  568451:         r1[12] = r3;
  568452:         r3 = {'recordingMechanism': 'Kayıt Mekanizması', 'recordingWorkflow': 'Kayıt İş Akışı', 'timestamps': 'Zaman Damgaları', 'clock': 'Saat', 'microphone': 'Mikrofon', 'location': 'Konum', 'bluetooth': 'Bluetooth', 'customDecoders': 'Özel Kod Çözücüler', 'additionalData': 'Ek Veri', 'camera': 'Kamera', 'watch': 'Apple Watch', 'checkpoint': 'Kontrol Noktası', 'standardisation': 'Standardizasyon', 'httpPush': 'HTTP Push', 'mqttPublishing': 'MQTT Yayınlama', 'mqttSubscription': 'MQTT Aboneliği', 'pushInterruptions': 'Kesintiler', 'meshtastic': 'Meshtastic', 'samplingFrequencies': 'Örnekleme Frekansları', 'samplingReference': 'Örnekleme Referansı', 'sensorSections': 'Sensör Bölümleri', 'annotationPresets': 'Açıklama Ön Ayarları', 'exportShareRestore': 'Dışa Aktar, Paylaş ve Geri Yükle', 'deviceSettings': 'Cihaz Ayarları', 'language': 'Dil', 'manageStreams': "Stream'leri Yönet", 'streamTips': 'Stream İpuçları', 'audioIndicator': 'Ses Göstergesi'};
  568453:         r1[16] = r3;
  568454:         r3 = {'confirmBeforeEnding': 'Bitirmeden Önce Onayla', 'confirmBeforeEndingSubtitle': 'Yanlışlıkla girişleri önlemek için "Kaydı Bitir" düğmesine dokunulduğunda bir iletişim kutusu görüntüler.', 'smartName': 'Akıllı Ad', 'smartNameSubtitle': 'Konum sensörü etkinse kayıtları konuma göre otomatik olarak adlandırır.', 'keepAwake': 'Uyanık Tut', 'keepAwakeSubtitle': 'Ekranı açık tutar ve cihazın kilitlenmesini engeller. Arka planda çalışmayabilecek Kamera ve Bluetooth kayıtları için faydalıdır.', 'keepAwakeOff': 'Kapalı', 'keepAwakeOn': 'Açık', 'keepAwakeOnDim': 'Açık ve Kısık', 'keepAwakeOnBlack': 'Açık ve Siyah', 'proximityLock': 'Yakınlık Kilidi', 'proximityLockSubtitle': 'Yakınlık sensörü tetiklendiğinde kayıt sırasında, Uyanık Tut açık olsa bile, ekranı kapatır. Telefon cepteyken yanlışlıkla girişleri önler ve pil tasarrufu sağlar. Aksi takdirde ekran açıkmış gibi davranır.', 'inlinePreview': 'Satır İçi Önizleme', 'inlinePreviewSubtitle': 'Kayıt sırasında canlı sensör verilerini görüntüleyin. Kaynak kısıtlı cihazlarda performansı etkileyebilir.', 'liveActivity': 'Canlı Etkin
  568455:         r1[17] = r3;
  568456:         r3 = {'workflow': 'İş Akışı', 'workflowSubtitle': 'Klasik modda, bir kayıt sona erdiğinde veri arka planda yönetim ve dışa aktarma için kaydedilir. Entegre modda, yeniden adlandırma ve dışa aktarma istenir. Veri her durumda kaydedilir. Saat uygulamasında sonlandırılan kayıtlar her zaman klasik iş akışını izler.', 'workflowClassic': 'Klasik', 'workflowIntegrated': 'Entegre', 'cacheNames': 'Adları Önbelleğe Al', 'cacheNamesSubtitle': 'Entegre iş akışında bir kayıt adlandırıldığında, ad ve konum önbelleğe alınır, böylece ~100m içinde yapılan gelecekteki kayıtlar varsayılan olarak bunu kullanır.', 'cannotChangeInStudy': 'Bir çalışma sırasında iş akışı ayarlarını değiştiremezsiniz.'};
  568457:         r1[18] = r3;
  568458:         r3 = {'humanReadable': 'Okunabilir', 'humanReadableSubtitle': 'Epoch nanosaniye ve geçen saniye her zaman kaydedilir. Ek olarak okunabilir formatta zaman damgaları da kaydeder.', 'humanReadableSubscription': 'Okunabilir zaman damgalarını etkinleştirmek için ücretli abonelik gereklidir. Alternatif olarak, epoch zaman damgalarını kendiniz sonradan işleyebilirsiniz.', 'timestampFormat': 'Zaman Damgası Formatı', 'timestampFormatSubtitle': 'Zaman damgası sütununun yerel saat mi yoksa UTC mi olması gerektiği.'};
  568459:         r1[19] = r3;
  568460:         r3 = {'infoText': 'Ölçümler için zaman damgalarının nasıl oluşturulacağını seçin.', 'deviceClockSubtitle': 'Zaman damgaları için cihaz saatini kullanır. Zamanla kayabilir veya cihazlar arasında farklılık gösterebilir.', 'networkTimeProtocolSubtitle': 'Zaman damgalarını bir Network Time Protocol (NTP) sunucusuyla senkronize edin. Cihazlar arasındaki ölçümleri hizalamak için faydalıdır.', 'ntpSubscription': 'NTP Zaman senkronizasyonunu etkinleştirmek için ücretli abonelik gereklidir.'};
  568461:         r1[20] = r3;
  568462:         r3 = {'checkpoint': 'Kontrol Noktasını Etkinleştir', 'checkpointSubtitle': 'Kayıtlar, belirtilen aralıkta kesintisiz ve otomatik olarak bölünecektir.', 'interval': 'Aralık', 'hour': '1 saat', 'hours': '{{value}} saat', 'backupCallout': 'Uzun kayıtları otomatik olarak bölüp yüklemek için Yedekleme ile birlikte kullanın; manuel adım gerekmez.', 'mode': 'Zamanlama', 'modeRelative': 'Göreceli', 'modeTimeOfDay': 'Günün Saati', 'modeSubtitle': 'Göreceli modunda aralık kaydın başladığı andan itibaren sayılır. Günün Saati modunda aralık bu cihazın yerel saatiyle gece yarısından itibaren sayılır.', 'scheduleDay': 'gece yarısında', 'scheduleHalfDay': 'gece yarısında ve öğlen', 'scheduleHour': 'her saat başında', 'scheduleEvery': 'gece yarısından itibaren her {{value}} saatte bir'};
  568463:         r1[21] = r3;
  568464:         r3 = {'startStopTone': 'Başlatma ve Durdurma Sesi', 'startStopToneSubtitle': 'Kayıt başladığında ve durduğunda bir ses çalar.', 'previewStart': 'Kayıt Başlangıcı', 'previewStop': 'Kayıt Sonu', 'intervalTone': 'Aralık Hatırlatıcı', 'intervalToneSubtitle': 'Kayıt sırasında hatırlatıcı olarak periyodik bir ton çalar. Mikrofon sensörüne müdahale edebilir.', 'toneType': 'Ton Türü', 'preview': 'Tonu Önizle', 'sec': '{{value}}s', 'min': '{{value}}m', 'custom': 'Özel', 'change': 'Değiştir', 'everySeconds': 'Her {{value}} saniyede', 'everyMinutes': 'Her {{value}} dakikada', 'intervalPromptTitle': 'Aralık (saniye)', 'intervalPromptMessage': '1 ile 86.400 saniye (24 saat) arasında bir aralık girin.', 'invalidInterval': 'Geçersiz Aralık', 'invalidIntervalMessage': 'Lütfen 1 ile 86.400 arasında bir tam sayı girin.'};
  568465:         r1[22] = r3;
  568466:         r3 = {'uncalibratedValues': 'Kalibre Edilmemiş Değerler', 'uncalibratedValuesSubtitle': 'İvmeölçer, jiroskop ve manyetometrenin hangi akışlarının kaydedileceğini seçin. Kalibre Edilmemiş, düşük seviyeli son işleme veya özel füzyon için ham değerleri kaydeder. Diğer sensörler ve yönelim ile yerçekimi gibi füzyon akışları etkilenmez.', 'calibratedOnly': 'Yalnız Kalibre', 'both': 'Her İkisi', 'uncalibratedOnly': 'Yalnız Kalibre Edilmemiş', 'uncalibratedOnlyWarning': 'Kalibre akışlar kaydedilmez. Çoğu araç bu dosyaları bekler.', 'uncalibratedUnavailableWarning': 'Bu cihazda kalibre edilmemiş ivmeölçer yok, bu nedenle hiç ivmeölçer verisi kaydedilmez. Her İkisi veya Yalnız Kalibre seçin.', 'additionalLocationData': 'Ek Konum Verisi', 'additionalLocationDataSubtitle': "Varsayılan olarak yalnızca birleştirilmiş konum kaydedilir. Yalnızca GPS'den ve yalnızca ağdan ek ölçümler kaydeder.", 'learnMoreLocation': 'Konum Verisi Hakkında Daha Fazla Bilgi', 'additionalOrientationData': 'Ek Yönelim Verisi', 'additionalOrientationDataSubtitle': 'Etkinleştirildiğinde, aşağıdaki yönelim sensörle
  568467:         r1[23] = r3;
  568468:         r3 = {'highRateMotion': 'Yüksek Hızlı Bilek Hareketi', 'highRateMotionSubtitle': 'Yalnızca en yeni Apple Watch modellerinde. Bilek hareketi daha yüksek hızda, kalibre edilmemiş veriler ise daha da yüksek hızda kaydedilir. Dosyalar büyür ve pil kullanımı artar.', 'learnMoreHighRateMotion': 'Yüksek Hızlı Bilek Hareketi Hakkında Daha Fazla Bilgi'};
~~~

### Hit 16: pseudo-source line 568737

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
  568725:         r2[17] = r1;
  568726:         r1 = {'startRecording': 'Mulai Rekaman', 'end': 'Akhiri', 'endRecording': 'Akhiri Rekaman', 'paused': 'Dijeda', 'seconds': 'detik', 'note': 'Catatan:', 'httpPush': 'HTTP Push', 'httpPushDataDropped': 'HTTP Push: Data Terbuang', 'skipWriting': 'Hanya Streaming, Tanpa Rekaman Lokal', 'mqtt': 'MQTT', 'mqttPush': 'MQTT Push', 'mqttPushDataDropped': 'MQTT Push: Data Terbuang', 'pushInterruptionNotificationBody': 'Data tidak sampai. Periksa koneksi dan server Anda.', 'mqttSubscribe': 'MQTT Subscribe', 'meshtasticPush': 'Meshtastic Push', 'meshtasticPushLastSent': 'Meshtastic Push (terakhir dikirim %{time})', 'coordinatesCloaked': 'Koordinat Disamarkan', 'checkpointEnabledHour': 'Titik Periksa Aktif Setiap Jam', 'checkpointEnabledHours': 'Titik Periksa Aktif Setiap %{value} Jam', 'checkpointEnabledSchedule': 'Titik Periksa Aktif (%{value})', 'ntpEnabled': 'NTP Aktif', 'locationPrewarming': 'Pemanasan Awal Location (Menunggu)', 'locationPrewarmingAccuracy': 'Pemanasan Awal Location (±%{accuracy} m)', 'oneRuleEnabled': '1 Aturan Aktif', 'nRulesEnabled': '%{count} Aturan Aktif', 'endRe
  568727:         r3 = {'studyActive': 'Studi Aktif', 'studyActiveMessage': 'Berpartisipasi dalam "%{studyName}". Pengaturan ditentukan. Ketuk untuk info lebih lanjut.', 'studySettingsLocked': 'Konfigurasi di sini ditentukan oleh peneliti. Keluar dari studi untuk mengubahnya.', 'exporting': 'Mengekspor Rekaman...', 'uploading': 'Mengunggah Rekaman: %{progress}%', 'keepAppOpen': 'Biarkan aplikasi terbuka sampai unggahan selesai.'};
  568728:         r1[93] = r3;
  568729:         r3 = {'inertialSensors': 'Sensor Inersia', 'nonInertialSensors': 'Sensor Non-inersia', 'vision': 'Penglihatan', 'watch': 'Jam Tangan', 'otherSensors': 'Sensor Lainnya', 'deviceProperties': 'Properti Perangkat', 'bluetoothBeacons': 'Beacon Bluetooth'};
  568730:         r1[94] = r3;
  568731:         r2[18] = r1;
  568732:         r1 = {'language': 'Bahasa', 'troubleshooting': 'Untuk pemecahan masalah, ketuk untuk mengunjungi tszheichoi.com/sensorloggerhelp', 'resetToDefaults': 'Atur Ulang ke Default', 'restoreSettingsTitle': 'Kembalikan Pengaturan ke Default', 'restoreSettingsMessage': 'Apakah Anda yakin ingin mengembalikan semua pengaturan ke default? Data yang telah dikumpulkan tidak akan terpengaruh.', 'restore': 'Kembalikan', 'sendPhotos': 'Kirim Gambar', 'sendPhotosSubtitle': 'Sertakan gambar dalam payload saat Kamera aktif. Gambar dikodekan dalam string base64 dari byte JPEG. Mode video tidak didukung.', 'streamDescription': 'Selama perekaman, data dialirkan ke Sensor Logger Cloud, tempat Anda dapat menontonnya secara langsung di Mission Control dan mengunduhnya sebagai file zip per jam, selama dan setelah perekaman.', 'streamEnableSubtitle': 'Setiap rekaman mendapat tautan pribadi ke Stream-nya. Siapa pun yang memiliki tautan dapat melihatnya, dan itu dihitung dalam penyimpanan cloud Anda.', 'streamSendImagesSubtitle': 'Sertakan gambar dalam Stream saat Kamera diaktifkan. Mode video tidak diduk
  568733:         r3 = {'enable': 'Aktifkan Stream', 'storageExplanation': 'Stream yang tersimpan dihitung dalam penyimpanan cloud Anda.', 'tipAccess': 'Tonton langsung secara online di Mission Control. Unduh file per jam atau akses semuanya dengan API.', 'tipPrivacy': 'Stream bersifat pribadi, tetapi siapa pun yang memiliki tautan dapat melihatnya, selama dan setelah perekaman. Reset tautan untuk mencabut akses.', 'tipStorage': 'Jika penyimpanan cloud Anda penuh, streaming berhenti tetapi perekaman Anda tetap berjalan.', 'tipConnection': 'Jika koneksi terputus, beberapa menit data disimpan sementara dan dikirim saat koneksi kembali. Salinan lokal selalu lengkap.', 'learnMore': 'Pelajari lebih lanjut tentang Streams'};
  568734:         r1[12] = r3;
  568735:         r3 = {'recordingMechanism': 'Mekanisme Perekaman', 'recordingWorkflow': 'Alur Kerja Perekaman', 'timestamps': 'Tanda Waktu', 'clock': 'Jam', 'microphone': 'Mikrofon', 'location': 'Lokasi', 'bluetooth': 'Bluetooth', 'customDecoders': 'Dekoder Kustom', 'additionalData': 'Data Tambahan', 'camera': 'Kamera', 'watch': 'Apple Watch', 'checkpoint': 'Titik Periksa', 'standardisation': 'Standardisasi', 'httpPush': 'HTTP Push', 'mqttPublishing': 'MQTT Publishing', 'mqttSubscription': 'MQTT Subscription', 'pushInterruptions': 'Gangguan', 'meshtastic': 'Meshtastic', 'samplingFrequencies': 'Frekuensi Sampling', 'samplingReference': 'Referensi Sampling', 'sensorSections': 'Bagian Sensor', 'annotationPresets': 'Preset Anotasi', 'exportShareRestore': 'Ekspor, Bagikan & Pulihkan', 'deviceSettings': 'Pengaturan Perangkat', 'language': 'Bahasa', 'manageStreams': 'Kelola Stream', 'streamTips': 'Tips Stream', 'audioIndicator': 'Indikator Audio'};
  568736:         r1[16] = r3;
  568737:         r3 = {'confirmBeforeEnding': 'Konfirmasi Sebelum Mengakhiri', 'confirmBeforeEndingSubtitle': 'Menampilkan dialog saat mengetuk tombol "Akhiri Rekaman" untuk mencegah input yang tidak disengaja.', 'smartName': 'Nama Pintar', 'smartNameSubtitle': 'Secara otomatis memberi nama rekaman berdasarkan lokasi, jika sensor Lokasi diaktifkan.', 'keepAwake': 'Tetap Terjaga', 'keepAwakeSubtitle': 'Menjaga layar tetap menyala dan mencegah perangkat terkunci. Berguna untuk rekaman Kamera dan Bluetooth yang mungkin tidak berfungsi di latar belakang.', 'keepAwakeOff': 'Mati', 'keepAwakeOn': 'Nyala', 'keepAwakeOnDim': 'Nyala & Redup', 'keepAwakeOnBlack': 'Nyala & Hitam', 'proximityLock': 'Kunci Sensor Jarak', 'proximityLockSubtitle': 'Mematikan layar, bahkan jika Tetap Terjaga menyala, selama perekaman saat sensor jarak dipicu. Mencegah input yang tidak disengaja dan menghemat baterai saat ponsel di saku. Jika tidak, berperilaku seolah layar menyala.', 'inlinePreview': 'Pratinjau Inline', 'inlinePreviewSubtitle': 'Menampilkan data sensor langsung selama perekaman. Dapat mempengaruhi kinerja pa
  568738:         r1[17] = r3;
  568739:         r3 = {'workflow': 'Alur Kerja', 'workflowSubtitle': 'Dalam mode klasik, data disimpan di latar belakang untuk pengelolaan dan ekspor saat rekaman berakhir. Dalam mode terintegrasi, Anda akan diminta untuk mengubah nama dan mengekspor. Data selalu disimpan bagaimanapun. Rekaman yang diakhiri di aplikasi jam tangan selalu mengikuti alur kerja klasik.', 'workflowClassic': 'Klasik', 'workflowIntegrated': 'Terintegrasi', 'cacheNames': 'Cache Nama', 'cacheNamesSubtitle': 'Saat rekaman diberi nama dalam alur kerja Terintegrasi, cache nama dan lokasi sehingga rekaman selanjutnya yang dibuat dalam ~100m akan menggunakannya secara default.', 'cannotChangeInStudy': 'Anda tidak dapat mengubah pengaturan alur kerja saat dalam studi.'};
  568740:         r1[18] = r3;
  568741:         r3 = {'humanReadable': 'Mudah Dibaca', 'humanReadableSubtitle': 'Epoch nanodetik dan detik berlalu selalu dicatat. Selain itu, catat tanda waktu dalam format yang mudah dibaca.', 'humanReadableSubscription': 'Anda memerlukan langganan berbayar untuk mengaktifkan tanda waktu yang mudah dibaca. Sebagai alternatif, Anda dapat mengurai tanda waktu epoch sendiri dalam pasca-pemrosesan.', 'timestampFormat': 'Format Tanda Waktu', 'timestampFormatSubtitle': 'Apakah kolom tanda waktu harus dalam waktu lokal atau UTC.'};
  568742:         r1[19] = r3;
  568743:         r3 = {'infoText': 'Pilih cara tanda waktu dihasilkan untuk pengukuran.', 'deviceClockSubtitle': 'Gunakan jam perangkat untuk tanda waktu. Dapat bergeser seiring waktu atau bervariasi antar perangkat.', 'networkTimeProtocolSubtitle': 'Sinkronisasi tanda waktu ke server Network Time Protocol (NTP). Berguna untuk menyelaraskan pengukuran antar perangkat.', 'ntpSubscription': 'Anda memerlukan langganan berbayar untuk mengaktifkan sinkronisasi NTP Time.'};
  568744:         r1[20] = r3;
  568745:         r3 = {'checkpoint': 'Aktifkan Titik Periksa', 'checkpointSubtitle': 'Rekaman akan otomatis dibagi pada interval yang ditentukan, tanpa gangguan.', 'interval': 'Interval', 'hour': '1 jam', 'hours': '{{value}} jam', 'backupCallout': 'Gunakan bersama Backup untuk membagi dan mengunggah rekaman panjang secara otomatis, tanpa langkah manual.', 'mode': 'Waktu', 'modeRelative': 'Relatif', 'modeTimeOfDay': 'Jam Tertentu', 'modeSubtitle': 'Pada Relatif, interval dihitung sejak perekaman dimulai. Pada Jam Tertentu, interval dihitung dari tengah malam dalam waktu lokal perangkat ini.', 'scheduleDay': 'pada tengah malam', 'scheduleHalfDay': 'pada tengah malam dan tengah hari', 'scheduleHour': 'pada awal setiap jam', 'scheduleEvery': 'setiap {{value}} jam mulai dari tengah malam'};
  568746:         r1[21] = r3;
  568747:         r3 = {'startStopTone': 'Nada Mulai & Berhenti', 'startStopToneSubtitle': 'Memutar suara saat perekaman dimulai dan berhenti.', 'previewStart': 'Mulai Rekaman', 'previewStop': 'Akhir Rekaman', 'intervalTone': 'Pengingat Interval', 'intervalToneSubtitle': 'Memutar nada berkala selama perekaman sebagai pengingat. Dapat mengganggu sensor mikrofon.', 'toneType': 'Jenis Nada', 'preview': 'Pratinjau Nada', 'sec': '{{value}}s', 'min': '{{value}}m', 'custom': 'Kustom', 'change': 'Ubah', 'everySeconds': 'Setiap {{value}} detik', 'everyMinutes': 'Setiap {{value}} menit', 'intervalPromptTitle': 'Interval (detik)', 'intervalPromptMessage': 'Masukkan interval antara 1 dan 86.400 detik (24 jam).', 'invalidInterval': 'Interval Tidak Valid', 'invalidIntervalMessage': 'Silakan masukkan bilangan bulat antara 1 dan 86.400.'};
  568748:         r1[22] = r3;
  568749:         r3 = {'uncalibratedValues': 'Nilai Tidak Terkalibrasi', 'uncalibratedValuesSubtitle': 'Pilih aliran data akselerometer, giroskop, dan magnetometer yang disimpan. Tak Terkalibrasi mencatat nilai mentah untuk pasca-pemrosesan tingkat rendah atau fusi kustom. Sensor lain dan aliran fusi seperti orientasi dan gravitasi tidak terpengaruh.', 'calibratedOnly': 'Hanya Terkalibrasi', 'both': 'Keduanya', 'uncalibratedOnly': 'Hanya Tak Terkalibrasi', 'uncalibratedOnlyWarning': 'Aliran terkalibrasi tidak disimpan. Sebagian besar alat mengharapkan berkas ini.', 'uncalibratedUnavailableWarning': 'Perangkat ini tidak memiliki akselerometer tak terkalibrasi, sehingga tidak ada data akselerometer yang akan direkam. Pilih Keduanya atau Hanya Terkalibrasi.', 'additionalLocationData': 'Data Lokasi Tambahan', 'additionalLocationDataSubtitle': 'Secara default, hanya lokasi gabungan yang dicatat. Catat pengukuran tambahan dari GPS saja dan dari jaringan saja.', 'learnMoreLocation': 'Pelajari Lebih Lanjut tentang Data Lokasi', 'additionalOrientationData': 'Data Orientasi Tambahan', 'additionalOrient
  568750:         r1[23] = r3;
  568751:         r3 = {'highRateMotion': 'Gerakan Pergelangan Laju Tinggi', 'highRateMotionSubtitle': 'Hanya di model Apple Watch terbaru. Gerakan pergelangan dengan laju lebih tinggi dan data tidak terkalibrasi dengan laju yang lebih tinggi lagi. File lebih besar dan penggunaan baterai lebih tinggi.', 'learnMoreHighRateMotion': 'Pelajari Lebih Lanjut tentang Gerakan Pergelangan Laju Tinggi'};
~~~

### Hit 17: pseudo-source line 571593

Nearby function markers: getRecordOnBoot (line 571478); setRecordOnBoot (line 571497); getStorageLocation (line 571507); setStorageLocation (line 571522); getCamera (line 571532); getCameraType (line 571551); setCamera (line 571583); getKeepAwake (line 571593)

~~~text
  571581:             };
  571582:             r6['getCameraType'] = r11;
  571583:             r11 = function(a0, a1) { // Original name: setCamera
  571584:                 r2 = {'camera': null};
  571585:                 r1 = a1;
  571586:                 r2[0] = r1;
  571587:                 r0 = undefined;
  571588:                 r1 = a0;
  571589:                 r1 = r1.bind(r0)(r2);
  571590:                 return r1;
  571591:             };
  571592:             r6['setCamera'] = r11;
  571593:             r11 = function(a0) { // Original name: getKeepAwake
  571594:                 _fun13727: for(var _fun13727_ip = 0; ; ) switch(_fun13727_ip) {
  571595: case 0:
  571596:                     r3 = a0;
  571597:                     r0 = null;
  571598:                     r1 = r3 == r0;
  571599:                     r2 = undefined;
  571600:                     if(r1) { _fun13727_ip = 20; continue _fun13727 }
  571601: case 14:
  571602:                     r2 = r3.keepAwake;
  571603: case 20:
  571604:                     if(!(r2 == r0)) { _fun13727_ip = 28; continue _fun13727 }
  571605: case 24:
  571606:                     r2 = 'Off';
  571607: case 28:
~~~

### Hit 18: pseudo-source line 571611

Nearby function markers: getRecordOnBoot (line 571478); setRecordOnBoot (line 571497); getStorageLocation (line 571507); setStorageLocation (line 571522); getCamera (line 571532); getCameraType (line 571551); setCamera (line 571583); getKeepAwake (line 571593)

~~~text
  571599:                     r2 = undefined;
  571600:                     if(r1) { _fun13727_ip = 20; continue _fun13727 }
  571601: case 14:
  571602:                     r2 = r3.keepAwake;
  571603: case 20:
  571604:                     if(!(r2 == r0)) { _fun13727_ip = 28; continue _fun13727 }
  571605: case 24:
  571606:                     r2 = 'Off';
  571607: case 28:
  571608:                     return r2;
  571609:                 }
  571610:             };
  571611:             r6['getKeepAwake'] = r11;
  571612:             r11 = function(a0, a1) { // Original name: setKeepAwake
  571613:                 r2 = {'keepAwake': null};
  571614:                 r1 = a1;
  571615:                 r2[0] = r1;
  571616:                 r0 = undefined;
  571617:                 r1 = a0;
  571618:                 r1 = r1.bind(r0)(r2);
  571619:                 return r1;
  571620:             };
  571621:             r6['setKeepAwake'] = r11;
  571622:             r11 = function(a0) { // Original name: getProximityLock
  571623:                 _fun13729: for(var _fun13729_ip = 0; ; ) switch(_fun13729_ip) {
  571624: case 0:
  571625:                     r3 = a0;
~~~

### Hit 19: pseudo-source line 571612

Nearby function markers: setRecordOnBoot (line 571497); getStorageLocation (line 571507); setStorageLocation (line 571522); getCamera (line 571532); getCameraType (line 571551); setCamera (line 571583); getKeepAwake (line 571593); setKeepAwake (line 571612)

~~~text
  571600:                     if(r1) { _fun13727_ip = 20; continue _fun13727 }
  571601: case 14:
  571602:                     r2 = r3.keepAwake;
  571603: case 20:
  571604:                     if(!(r2 == r0)) { _fun13727_ip = 28; continue _fun13727 }
  571605: case 24:
  571606:                     r2 = 'Off';
  571607: case 28:
  571608:                     return r2;
  571609:                 }
  571610:             };
  571611:             r6['getKeepAwake'] = r11;
  571612:             r11 = function(a0, a1) { // Original name: setKeepAwake
  571613:                 r2 = {'keepAwake': null};
  571614:                 r1 = a1;
  571615:                 r2[0] = r1;
  571616:                 r0 = undefined;
  571617:                 r1 = a0;
  571618:                 r1 = r1.bind(r0)(r2);
  571619:                 return r1;
  571620:             };
  571621:             r6['setKeepAwake'] = r11;
  571622:             r11 = function(a0) { // Original name: getProximityLock
  571623:                 _fun13729: for(var _fun13729_ip = 0; ; ) switch(_fun13729_ip) {
  571624: case 0:
  571625:                     r3 = a0;
  571626:                     r0 = null;
~~~

### Hit 20: pseudo-source line 571621

Nearby function markers: setRecordOnBoot (line 571497); getStorageLocation (line 571507); setStorageLocation (line 571522); getCamera (line 571532); getCameraType (line 571551); setCamera (line 571583); getKeepAwake (line 571593); setKeepAwake (line 571612)

~~~text
  571609:                 }
  571610:             };
  571611:             r6['getKeepAwake'] = r11;
  571612:             r11 = function(a0, a1) { // Original name: setKeepAwake
  571613:                 r2 = {'keepAwake': null};
  571614:                 r1 = a1;
  571615:                 r2[0] = r1;
  571616:                 r0 = undefined;
  571617:                 r1 = a0;
  571618:                 r1 = r1.bind(r0)(r2);
  571619:                 return r1;
  571620:             };
  571621:             r6['setKeepAwake'] = r11;
  571622:             r11 = function(a0) { // Original name: getProximityLock
  571623:                 _fun13729: for(var _fun13729_ip = 0; ; ) switch(_fun13729_ip) {
  571624: case 0:
  571625:                     r3 = a0;
  571626:                     r0 = null;
  571627:                     r1 = r3 == r0;
  571628:                     r2 = undefined;
  571629:                     if(r1) { _fun13729_ip = 20; continue _fun13729 }
  571630: case 14:
  571631:                     r2 = r3.proximityLock;
  571632: case 20:
  571633:                     if(!(r2 == r0)) { _fun13729_ip = 26; continue _fun13729 }
  571634: case 24:
  571635:                     r2 = false;
~~~

### Hit 21: pseudo-source line 571622

Nearby function markers: getStorageLocation (line 571507); setStorageLocation (line 571522); getCamera (line 571532); getCameraType (line 571551); setCamera (line 571583); getKeepAwake (line 571593); setKeepAwake (line 571612); getProximityLock (line 571622)

~~~text
  571610:             };
  571611:             r6['getKeepAwake'] = r11;
  571612:             r11 = function(a0, a1) { // Original name: setKeepAwake
  571613:                 r2 = {'keepAwake': null};
  571614:                 r1 = a1;
  571615:                 r2[0] = r1;
  571616:                 r0 = undefined;
  571617:                 r1 = a0;
  571618:                 r1 = r1.bind(r0)(r2);
  571619:                 return r1;
  571620:             };
  571621:             r6['setKeepAwake'] = r11;
  571622:             r11 = function(a0) { // Original name: getProximityLock
  571623:                 _fun13729: for(var _fun13729_ip = 0; ; ) switch(_fun13729_ip) {
  571624: case 0:
  571625:                     r3 = a0;
  571626:                     r0 = null;
  571627:                     r1 = r3 == r0;
  571628:                     r2 = undefined;
  571629:                     if(r1) { _fun13729_ip = 20; continue _fun13729 }
  571630: case 14:
  571631:                     r2 = r3.proximityLock;
  571632: case 20:
  571633:                     if(!(r2 == r0)) { _fun13729_ip = 26; continue _fun13729 }
  571634: case 24:
  571635:                     r2 = false;
  571636: case 26:
~~~

### Hit 22: pseudo-source line 571640

Nearby function markers: getStorageLocation (line 571507); setStorageLocation (line 571522); getCamera (line 571532); getCameraType (line 571551); setCamera (line 571583); getKeepAwake (line 571593); setKeepAwake (line 571612); getProximityLock (line 571622)

~~~text
  571628:                     r2 = undefined;
  571629:                     if(r1) { _fun13729_ip = 20; continue _fun13729 }
  571630: case 14:
  571631:                     r2 = r3.proximityLock;
  571632: case 20:
  571633:                     if(!(r2 == r0)) { _fun13729_ip = 26; continue _fun13729 }
  571634: case 24:
  571635:                     r2 = false;
  571636: case 26:
  571637:                     return r2;
  571638:                 }
  571639:             };
  571640:             r6['getProximityLock'] = r11;
  571641:             r11 = function(a0, a1) { // Original name: setProximityLock
  571642:                 r2 = {'proximityLock': null};
  571643:                 r1 = a1;
  571644:                 r2[0] = r1;
  571645:                 r0 = undefined;
  571646:                 r1 = a0;
  571647:                 r1 = r1.bind(r0)(r2);
  571648:                 return r1;
  571649:             };
  571650:             r6['setProximityLock'] = r11;
  571651:             r11 = function(a0) { // Original name: getAudioIndicator
  571652:                 _fun13731: for(var _fun13731_ip = 0; ; ) switch(_fun13731_ip) {
  571653: case 0:
  571654:                     r3 = a0;
~~~

### Hit 23: pseudo-source line 571641

Nearby function markers: setStorageLocation (line 571522); getCamera (line 571532); getCameraType (line 571551); setCamera (line 571583); getKeepAwake (line 571593); setKeepAwake (line 571612); getProximityLock (line 571622); setProximityLock (line 571641)

~~~text
  571629:                     if(r1) { _fun13729_ip = 20; continue _fun13729 }
  571630: case 14:
  571631:                     r2 = r3.proximityLock;
  571632: case 20:
  571633:                     if(!(r2 == r0)) { _fun13729_ip = 26; continue _fun13729 }
  571634: case 24:
  571635:                     r2 = false;
  571636: case 26:
  571637:                     return r2;
  571638:                 }
  571639:             };
  571640:             r6['getProximityLock'] = r11;
  571641:             r11 = function(a0, a1) { // Original name: setProximityLock
  571642:                 r2 = {'proximityLock': null};
  571643:                 r1 = a1;
  571644:                 r2[0] = r1;
  571645:                 r0 = undefined;
  571646:                 r1 = a0;
  571647:                 r1 = r1.bind(r0)(r2);
  571648:                 return r1;
  571649:             };
  571650:             r6['setProximityLock'] = r11;
  571651:             r11 = function(a0) { // Original name: getAudioIndicator
  571652:                 _fun13731: for(var _fun13731_ip = 0; ; ) switch(_fun13731_ip) {
  571653: case 0:
  571654:                     r3 = a0;
  571655:                     r0 = null;
~~~

### Hit 24: pseudo-source line 571650

Nearby function markers: setStorageLocation (line 571522); getCamera (line 571532); getCameraType (line 571551); setCamera (line 571583); getKeepAwake (line 571593); setKeepAwake (line 571612); getProximityLock (line 571622); setProximityLock (line 571641)

~~~text
  571638:                 }
  571639:             };
  571640:             r6['getProximityLock'] = r11;
  571641:             r11 = function(a0, a1) { // Original name: setProximityLock
  571642:                 r2 = {'proximityLock': null};
  571643:                 r1 = a1;
  571644:                 r2[0] = r1;
  571645:                 r0 = undefined;
  571646:                 r1 = a0;
  571647:                 r1 = r1.bind(r0)(r2);
  571648:                 return r1;
  571649:             };
  571650:             r6['setProximityLock'] = r11;
  571651:             r11 = function(a0) { // Original name: getAudioIndicator
  571652:                 _fun13731: for(var _fun13731_ip = 0; ; ) switch(_fun13731_ip) {
  571653: case 0:
  571654:                     r3 = a0;
  571655:                     r0 = null;
  571656:                     r1 = r3 == r0;
  571657:                     r2 = undefined;
  571658:                     if(r1) { _fun13731_ip = 20; continue _fun13731 }
  571659: case 14:
  571660:                     r2 = r3.audioIndicator;
  571661: case 20:
  571662:                     if(!(r2 == r0)) { _fun13731_ip = 26; continue _fun13731 }
  571663: case 24:
  571664:                     r2 = false;
~~~

### Hit 25: pseudo-source line 1060995

Nearby function markers: makePath (line 1060597); sharePaths (line 1060759); ?anon_0_sharePaths (line 1060765); ?anon_0_sharePaths (line 1060783); prepareExport (line 1060945); ?anon_2_prepareExport (line 1060951); ?anon_2_prepareExport (line 1060967)

~~~text
 1060983:                             r5 = _closure1_slot8;
 1060984:                             r7 = 0;
 1060985:                             if(!(r7 !== r5)) { _fun34916_ip = 283; continue _fun34916 }
 1060986: case 59:
 1060987:                             r5 = 1;
 1060988:                             if(!(r3 !== r5)) { _fun34916_ip = 274; continue _fun34916 }
 1060989: case 69:
 1060990:                             if(!(r3 !== r4)) { _fun34916_ip = 255; continue _fun34916 }
 1060991: case 76:
 1060992:                             r5 = _closure1_slot6;
 1060993:                             r8 = _closure1_slot7;
 1060994:                             r8 = _env_r8_slot5;
 1060995:                             r9 = r8.deactivateKeepAwake;
 1060996:                             r8 = 'export';
 1060997:                             r10 = undefined;
 1060998:                             r8 = r9.bind(r10)(r8);
 1060999:                             r9 = _env_r5_slot4;
 1061000:                             r8 = false;
 1061001:                             r8 = r9.bind(r10)(r8);
 1061002:                             r5 = _env_r5_slot10;
 1061003:                             r5 = r5.length;
 1061004:                             if(!(r5 > r7)) { _fun34916_ip = 228; continue _fun34916 }
 1061005: case 129:
 1061006:                             r5 = _closure1_slot6;
 1061007:                             r7 = _closure1_slot7;
 1061008:                             r8 = _env_r7_slot10;
 1061009:                             r9 = r8.Alert;
~~~

### Hit 26: pseudo-source line 1061122

Nearby function markers: sharePaths (line 1060759); ?anon_0_sharePaths (line 1060765); ?anon_0_sharePaths (line 1060783); prepareExport (line 1060945); ?anon_2_prepareExport (line 1060951); ?anon_2_prepareExport (line 1060967)

~~~text
 1061110:                                 r1 = a0;
 1061111:                                 r1 = r2.bind(r3)(r1);
 1061112:                                 r0 = !r1;
 1061113:                                 return r0;
 1061114:                             };
 1061115:                             r12 = r14.bind(r15)(r12);
 1061116:                             _closure1_slot7 = r12;
 1061117:                             r12 = _closure0_slot18;
 1061118:                             r12 = r12.getUniqueDeviceId;
 1061119:                             r12 = r12.bind(r9)(r13);
 1061120:                             _closure1_slot8 = r12;
 1061121:                             r8 = _closure0_slot5;
 1061122:                             r12 = r8.activateKeepAwakeAsync;
 1061123:                             r8 = 'export';
 1061124:                             r8 = r12.bind(r9)(r8);
 1061125:                             r8 = true;
 1061126:                             r8 = r10.bind(r9)(r8);
 1061127:                             r8 = new Array(0);
 1061128:                             _closure1_slot9 = r8;
 1061129:                             r8 = new Array(0);
 1061130:                             _closure1_slot10 = r8;
 1061131:                             r8 = global;
 1061132:                             r9 = r8.Promise;
 1061133:                             r8 = r9.all;
 1061134:                             r10 = r11.map;
 1061135:                             r7 = async function(a0) { // Environment: r7
 1061136:                                 r0 = undefined;
~~~

### Hit 27: pseudo-source line 1062507

Nearby function markers: exportRecordingToServer (line 1062449); ?anon_2_exportRecordingToServer (line 1062455); ?anon_2_exportRecordingToServer (line 1062473)

~~~text
 1062495: case 69:
 1062496:                             if(!(r4 !== r7)) { _fun34917_ip = 265; continue _fun34917 }
 1062497: case 76:
 1062498:                             if(!(r6 !== r7)) { _fun34917_ip = 171; continue _fun34917 }
 1062499: case 80:
 1062500:                             if(!(r3 !== r5)) { _fun34917_ip = 162; continue _fun34917 }
 1062501: case 84:
 1062502:                             if(!(r3 !== r4)) { _fun34917_ip = 143; continue _fun34917 }
 1062503: case 88:
 1062504:                             r7 = _closure1_slot7;
 1062505:                             r9 = _closure1_slot8;
 1062506:                             r9 = _env_r9_slot5;
 1062507:                             r11 = r9.deactivateKeepAwake;
 1062508:                             r9 = _env_r7_slot15;
 1062509:                             r10 = undefined;
 1062510:                             r9 = r11.bind(r10)(r9);
 1062511:                             r9 = _env_r7_slot2;
 1062512:                             r7 = false;
 1062513:                             r7 = r9.bind(r10)(r7);
 1062514:                             r2 = r6;
 1062515:                             _closure1_slot10 = r6;
 1062516: case 135: // try_end0
 1062517:                             r7 = {'value': undefined, 'done': true};
 1062518:                             return r7;
 1062519: case 143: // try_start_1
 1062520:                             r2 = r6;
 1062521:                             _closure1_slot10 = r6;
~~~

### Hit 28: pseudo-source line 1062612

Nearby function markers: exportRecordingToServer (line 1062449); ?anon_2_exportRecordingToServer (line 1062455); ?anon_2_exportRecordingToServer (line 1062473)

~~~text
 1062600: case 377:
 1062601:                             r11 = r9.deleteAfterUpload;
 1062602: case 383:
 1062603:                             r9 = _closure1_slot7;
 1062604:                             r10 = _closure1_slot8;
 1062605:                             _env_r9_slot14 = r11;
 1062606:                             r11 = _env_r9_slot7;
 1062607:                             r12 = r11[r0];
 1062608:                             r11 = 'upload';
 1062609:                             r11 = r11 + r12;
 1062610:                             _env_r9_slot15 = r11;
 1062611:                             r11 = _env_r10_slot5;
 1062612:                             r12 = r11.activateKeepAwakeAsync;
 1062613:                             r11 = _env_r9_slot15;
 1062614:                             r11 = r12.bind(r17)(r11);
 1062615:                             r10 = _env_r10_slot19;
 1062616:                             r16 = r10.uploadFile;
 1062617:                             r10 = _env_r9_slot13;
 1062618:                             r15 = 'study';
 1062619:                             r9 = 'Bring Your Own Bucket';
 1062620:                             if(!(r10 === r9)) { _fun34917_ip = 464; continue _fun34917 }
 1062621: case 460:
 1062622:                             r15 = 'byob';
 1062623: case 464:
 1062624:                             r9 = _closure1_slot7;
 1062625:                             r10 = _closure1_slot8;
 1062626:                             r11 = _env_r10_slot18;
~~~

### Hit 29: pseudo-source line 1070896

Nearby function markers: clearSync (line 1070717); getAllKeys (line 1070728); delete (line 1070747); close (line 1070757); ?anon_0_close (line 1070763); ?anon_0_close (line 1070769); closeSync (line 1070873); activateKeepAwakeAsync (line 1070896)

~~~text
 1070884:     };
 1070885:     r3 = r8.bind(r2)(r3, r7, r6);
 1070886:     r8 = r0.__d;
 1070887:     r7 = 2464;
 1070888:     r6 = [543, 53, 2465, 2466];
 1070889:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
 1070890:         _fun2471: for(var _fun2471_ip = 0; ; ) switch(_fun2471_ip) {
 1070891: case 0:
 1070892:             r4 = a1;
 1070893:             r6 = a5;
 1070894:             var _closure0_slot0 = r6;
 1070895:             r3 = a6;
 1070896:             r7 = async function() { // Original name: activateKeepAwakeAsync, environment: r2
 1070897:                 r0 = undefined;
 1070898:                 r1 = undefined;
 1070899:                 r1 = arguments;
 1070900:                 r4 = r1;
 1070901:                 r3 = makeAsyncIterator;
 1070902:                 r2 = function* () { // Original name: ?anon_0_activateKeepAwakeAsync, environment: r1
 1070903:                     r2 = arguments[0];
 1070904:                     var _closure1_slot0 = r2;
 1070905:                     r0 = 0;
 1070906:                     var _closure1_slot3 = r0;
 1070907:                     var _closure1_slot4 = r0;
 1070908:                     r1 = function* () { // Original name: ?anon_0_activateKeepAwakeAsync, environment: r1
 1070909:                         _fun34954: for(var _fun34954_ip = 0; ; ) switch(_fun34954_ip) {
 1070910: case 0:
~~~

### Hit 30: pseudo-source line 1070902

Nearby function markers: getAllKeys (line 1070728); delete (line 1070747); close (line 1070757); ?anon_0_close (line 1070763); ?anon_0_close (line 1070769); closeSync (line 1070873); activateKeepAwakeAsync (line 1070896); ?anon_0_activateKeepAwakeAsync (line 1070902)

~~~text
 1070890:         _fun2471: for(var _fun2471_ip = 0; ; ) switch(_fun2471_ip) {
 1070891: case 0:
 1070892:             r4 = a1;
 1070893:             r6 = a5;
 1070894:             var _closure0_slot0 = r6;
 1070895:             r3 = a6;
 1070896:             r7 = async function() { // Original name: activateKeepAwakeAsync, environment: r2
 1070897:                 r0 = undefined;
 1070898:                 r1 = undefined;
 1070899:                 r1 = arguments;
 1070900:                 r4 = r1;
 1070901:                 r3 = makeAsyncIterator;
 1070902:                 r2 = function* () { // Original name: ?anon_0_activateKeepAwakeAsync, environment: r1
 1070903:                     r2 = arguments[0];
 1070904:                     var _closure1_slot0 = r2;
 1070905:                     r0 = 0;
 1070906:                     var _closure1_slot3 = r0;
 1070907:                     var _closure1_slot4 = r0;
 1070908:                     r1 = function* () { // Original name: ?anon_0_activateKeepAwakeAsync, environment: r1
 1070909:                         _fun34954: for(var _fun34954_ip = 0; ; ) switch(_fun34954_ip) {
 1070910: case 0:
 1070911:                             r0 = _closure1_slot4;
 1070912:                             r2 = r0;
 1070913:                             r4 = 2;
 1070914:                             if(!(r0 !== r4)) { _fun34954_ip = 360; continue _fun34954 }
 1070915: case 20:
 1070916:                             r0 = arguments[1];
~~~

### Hit 31: pseudo-source line 1070908

Nearby function markers: delete (line 1070747); close (line 1070757); ?anon_0_close (line 1070763); ?anon_0_close (line 1070769); closeSync (line 1070873); activateKeepAwakeAsync (line 1070896); ?anon_0_activateKeepAwakeAsync (line 1070902); ?anon_0_activateKeepAwakeAsync (line 1070908)

~~~text
 1070896:             r7 = async function() { // Original name: activateKeepAwakeAsync, environment: r2
 1070897:                 r0 = undefined;
 1070898:                 r1 = undefined;
 1070899:                 r1 = arguments;
 1070900:                 r4 = r1;
 1070901:                 r3 = makeAsyncIterator;
 1070902:                 r2 = function* () { // Original name: ?anon_0_activateKeepAwakeAsync, environment: r1
 1070903:                     r2 = arguments[0];
 1070904:                     var _closure1_slot0 = r2;
 1070905:                     r0 = 0;
 1070906:                     var _closure1_slot3 = r0;
 1070907:                     var _closure1_slot4 = r0;
 1070908:                     r1 = function* () { // Original name: ?anon_0_activateKeepAwakeAsync, environment: r1
 1070909:                         _fun34954: for(var _fun34954_ip = 0; ; ) switch(_fun34954_ip) {
 1070910: case 0:
 1070911:                             r0 = _closure1_slot4;
 1070912:                             r2 = r0;
 1070913:                             r4 = 2;
 1070914:                             if(!(r0 !== r4)) { _fun34954_ip = 360; continue _fun34954 }
 1070915: case 20:
 1070916:                             r0 = arguments[1];
 1070917:                             r3 = arguments[0];
 1070918:                             r5 = r2;
 1070919:                             r6 = 3;
 1070920:                             if(!(r5 !== r6)) { _fun34954_ip = 327; continue _fun34954 }
 1070921: case 39: // try_start_0
 1070922:                             r2 = r4;
~~~

### Hit 32: pseudo-source line 1071056

Nearby function markers: close (line 1070757); ?anon_0_close (line 1070763); ?anon_0_close (line 1070769); closeSync (line 1070873); activateKeepAwakeAsync (line 1070896); ?anon_0_activateKeepAwakeAsync (line 1070902); ?anon_0_activateKeepAwakeAsync (line 1070908); deactivateKeepAwake (line 1071056)

~~~text
 1071044:                             r0 = throwTypeError(r12);
 1071045:                         }
 1071046:                     };
 1071047:                     r2 = r1.next;
 1071048:                     r2 = r2.bind(r1)();
 1071049:                     return r1;
 1071050:                 };
 1071051:                 r1 = this;
 1071052:                 r1 = r3.bind(r0)(r2, r1, r4);
 1071053:                 return r1;
 1071054:             };
 1071055:             var _closure0_slot6 = r7;
 1071056:             r5 = async function() { // Original name: deactivateKeepAwake, environment: r2
 1071057:                 r0 = undefined;
 1071058:                 r1 = undefined;
 1071059:                 r1 = arguments;
 1071060:                 r4 = r1;
 1071061:                 r3 = makeAsyncIterator;
 1071062:                 r2 = function* () { // Original name: ?anon_0_deactivateKeepAwake, environment: r1
 1071063:                     r2 = arguments[0];
 1071064:                     var _closure1_slot0 = r2;
 1071065:                     r0 = 0;
 1071066:                     var _closure1_slot3 = r0;
 1071067:                     var _closure1_slot4 = r0;
 1071068:                     r1 = function* () { // Original name: ?anon_0_deactivateKeepAwake, environment: r1
 1071069:                         _fun34955: for(var _fun34955_ip = 0; ; ) switch(_fun34955_ip) {
 1071070: case 0:
~~~

### Hit 33: pseudo-source line 1071062

Nearby function markers: ?anon_0_close (line 1070763); ?anon_0_close (line 1070769); closeSync (line 1070873); activateKeepAwakeAsync (line 1070896); ?anon_0_activateKeepAwakeAsync (line 1070902); ?anon_0_activateKeepAwakeAsync (line 1070908); deactivateKeepAwake (line 1071056); ?anon_0_deactivateKeepAwake (line 1071062)

~~~text
 1071050:                 };
 1071051:                 r1 = this;
 1071052:                 r1 = r3.bind(r0)(r2, r1, r4);
 1071053:                 return r1;
 1071054:             };
 1071055:             var _closure0_slot6 = r7;
 1071056:             r5 = async function() { // Original name: deactivateKeepAwake, environment: r2
 1071057:                 r0 = undefined;
 1071058:                 r1 = undefined;
 1071059:                 r1 = arguments;
 1071060:                 r4 = r1;
 1071061:                 r3 = makeAsyncIterator;
 1071062:                 r2 = function* () { // Original name: ?anon_0_deactivateKeepAwake, environment: r1
 1071063:                     r2 = arguments[0];
 1071064:                     var _closure1_slot0 = r2;
 1071065:                     r0 = 0;
 1071066:                     var _closure1_slot3 = r0;
 1071067:                     var _closure1_slot4 = r0;
 1071068:                     r1 = function* () { // Original name: ?anon_0_deactivateKeepAwake, environment: r1
 1071069:                         _fun34955: for(var _fun34955_ip = 0; ; ) switch(_fun34955_ip) {
 1071070: case 0:
 1071071:                             r0 = _closure1_slot4;
 1071072:                             r2 = r0;
 1071073:                             r4 = 2;
 1071074:                             if(!(r0 !== r4)) { _fun34955_ip = 360; continue _fun34955 }
 1071075: case 20:
 1071076:                             r0 = arguments[1];
~~~

### Hit 34: pseudo-source line 1071068

Nearby function markers: ?anon_0_close (line 1070769); closeSync (line 1070873); activateKeepAwakeAsync (line 1070896); ?anon_0_activateKeepAwakeAsync (line 1070902); ?anon_0_activateKeepAwakeAsync (line 1070908); deactivateKeepAwake (line 1071056); ?anon_0_deactivateKeepAwake (line 1071062); ?anon_0_deactivateKeepAwake (line 1071068)

~~~text
 1071056:             r5 = async function() { // Original name: deactivateKeepAwake, environment: r2
 1071057:                 r0 = undefined;
 1071058:                 r1 = undefined;
 1071059:                 r1 = arguments;
 1071060:                 r4 = r1;
 1071061:                 r3 = makeAsyncIterator;
 1071062:                 r2 = function* () { // Original name: ?anon_0_deactivateKeepAwake, environment: r1
 1071063:                     r2 = arguments[0];
 1071064:                     var _closure1_slot0 = r2;
 1071065:                     r0 = 0;
 1071066:                     var _closure1_slot3 = r0;
 1071067:                     var _closure1_slot4 = r0;
 1071068:                     r1 = function* () { // Original name: ?anon_0_deactivateKeepAwake, environment: r1
 1071069:                         _fun34955: for(var _fun34955_ip = 0; ; ) switch(_fun34955_ip) {
 1071070: case 0:
 1071071:                             r0 = _closure1_slot4;
 1071072:                             r2 = r0;
 1071073:                             r4 = 2;
 1071074:                             if(!(r0 !== r4)) { _fun34955_ip = 360; continue _fun34955 }
 1071075: case 20:
 1071076:                             r0 = arguments[1];
 1071077:                             r3 = arguments[0];
 1071078:                             r5 = r2;
 1071079:                             r6 = 3;
 1071080:                             if(!(r5 !== r6)) { _fun34955_ip = 327; continue _fun34955 }
 1071081: case 39: // try_start_0
 1071082:                             r2 = r4;
~~~

### Hit 35: pseudo-source line 1071230

Nearby function markers: closeSync (line 1070873); activateKeepAwakeAsync (line 1070896); ?anon_0_activateKeepAwakeAsync (line 1070902); ?anon_0_activateKeepAwakeAsync (line 1070908); deactivateKeepAwake (line 1071056); ?anon_0_deactivateKeepAwake (line 1071062); ?anon_0_deactivateKeepAwake (line 1071068); get (line 1071225)

~~~text
 1071218:             r10 = r11.defineProperty;
 1071219:             r9 = '__esModule';
 1071220:             r8 = {'value': true};
 1071221:             r8 = r10.bind(r11)(r6, r9, r8);
 1071222:             r11 = r1.Object;
 1071223:             r10 = r11.defineProperty;
 1071224:             r9 = {'enumerable': true, 'get': null};
 1071225:             r8 = function() { // Original name: get, environment: r2
 1071226:                 r0 = _closure0_slot5;
 1071227:                 return r0;
 1071228:             };
 1071229:             r9[1] = r8;
 1071230:             r8 = 'ExpoKeepAwakeTag';
 1071231:             r8 = r10.bind(r11)(r6, r8, r9);
 1071232:             r8 = async function() { // Original name: isAvailableAsync, environment: r2
 1071233:                 r0 = undefined;
 1071234:                 r1 = undefined;
 1071235:                 r1 = arguments;
 1071236:                 r4 = r1;
 1071237:                 r3 = makeAsyncIterator;
 1071238:                 r2 = function* () { // Original name: ?anon_0_isAvailableAsync, environment: r1
 1071239:                     r0 = 0;
 1071240:                     var _closure1_slot1 = r0;
 1071241:                     var _closure1_slot0 = r0;
 1071242:                     r1 = function* () { // Original name: ?anon_0_isAvailableAsync, environment: r1
 1071243:                         _fun34950: for(var _fun34950_ip = 0; ; ) switch(_fun34950_ip) {
 1071244: case 0:
~~~

### Hit 36: pseudo-source line 1071356

Nearby function markers: deactivateKeepAwake (line 1071056); ?anon_0_deactivateKeepAwake (line 1071062); ?anon_0_deactivateKeepAwake (line 1071068); get (line 1071225); isAvailableAsync (line 1071232); ?anon_0_isAvailableAsync (line 1071238); ?anon_0_isAvailableAsync (line 1071242); useKeepAwake (line 1071356)

~~~text
 1071344:                             _closure1_slot0 = r0;
 1071345:                             r9 = 'Generator functions may not be called on executing generators';
 1071346:                             r0 = throwTypeError(r10);
 1071347:                         }
 1071348:                     };
 1071349:                     return r1;
 1071350:                 };
 1071351:                 r1 = this;
 1071352:                 r1 = r3.bind(r0)(r2, r1, r4);
 1071353:                 return r1;
 1071354:             };
 1071355:             r6['isAvailableAsync'] = r8;
 1071356:             r8 = function(a0, a1) { // Original name: useKeepAwake, environment: r2
 1071357:                 _fun18426: for(var _fun18426_ip = 0; ; ) switch(_fun18426_ip) {
 1071358: case 0:
 1071359:                     r5 = a0;
 1071360:                     r3 = a1;
 1071361:                     var _closure1_slot0 = r3;
 1071362:                     r3 = _closure0_slot2;
 1071363:                     r4 = r3.useId;
 1071364:                     r0 = undefined;
 1071365:                     r4 = r4.bind(r0)();
 1071366:                     r1 = null;
 1071367:                     if(!(r5 == r1)) { _fun18426_ip = 41; continue _fun18426 }
 1071368: case 38:
 1071369:                     r5 = r4;
 1071370: case 41:
~~~

### Hit 37: pseudo-source line 1071414

Nearby function markers: deactivateKeepAwake (line 1071056); ?anon_0_deactivateKeepAwake (line 1071062); ?anon_0_deactivateKeepAwake (line 1071068); get (line 1071225); isAvailableAsync (line 1071232); ?anon_0_isAvailableAsync (line 1071238); ?anon_0_isAvailableAsync (line 1071242); useKeepAwake (line 1071356)

~~~text
 1071402:                                 if(!r4) { _fun34951_ip = 166; continue _fun34951 }
 1071403: case 64:
 1071404:                                 r2 = _closure1_slot1;
 1071405:                                 r4 = r3.listener;
 1071406:                                 r3 = r1.default;
 1071407:                                 r3 = r3.addListenerForTag;
 1071408:                                 if(r3) { _fun34951_ip = 123; continue _fun34951 }
 1071409: case 88:
 1071410:                                 r3 = _closure0_slot1;
 1071411:                                 r8 = r3.UnavailabilityError;
 1071412:                                 r6 = Object.create(r8.prototype);
 1071413:                                 r9 = 'addListenerForTag';
 1071414:                                 r10 = 'ExpoKeepAwake';
 1071415:                                 r11 = r6;
 1071416:                                 r3 = new r12[r8](r11, r10, r9);
 1071417:                                 r3 = r3 instanceof Object ? r3 : r6;
 1071418:                                 throw r3;
 1071419: case 123:
 1071420:                                 r3 = r2;
 1071421:                                 if(!(typeof r2 !== 'boolean')) { _fun34951_ip = 138; continue _fun34951 }
 1071422: case 134:
 1071423:                                 r3 = _closure0_slot5;
 1071424: case 138:
 1071425:                                 if(!(typeof r2 === 'object')) { _fun34951_ip = 149; continue _fun34951 }
 1071426: case 146:
 1071427:                                 r4 = r2;
 1071428: case 149:
~~~

### Hit 38: pseudo-source line 1071481

Nearby function markers: get (line 1071225); isAvailableAsync (line 1071232); ?anon_0_isAvailableAsync (line 1071238); ?anon_0_isAvailableAsync (line 1071242); useKeepAwake (line 1071356)

~~~text
 1071469:                                 };
 1071470:                                 r2 = r3.bind(r4)(r2);
 1071471: case 71:
 1071472:                                 return r0;
 1071473:                             }
 1071474:                         };
 1071475:                         return r1;
 1071476:                     };
 1071477:                     r2 = r4.bind(r0)(r2, r3);
 1071478:                     return r0;
 1071479:                 }
 1071480:             };
 1071481:             r6['useKeepAwake'] = r8;
 1071482:             r8 = function() { // Original name: activateKeepAwake, environment: r2
 1071483:                 _fun18427: for(var _fun18427_ip = 0; ; ) switch(_fun18427_ip) {
 1071484: case 0:
 1071485:                     r2 = arguments[0];
 1071486:                     r0 = undefined;
 1071487:                     if(!(r2 === r0)) { _fun18427_ip = 16; continue _fun18427 }
 1071488: case 12:
 1071489:                     r2 = _closure0_slot5;
 1071490: case 16:
 1071491:                     r3 = global;
 1071492:                     r5 = r3.console;
 1071493:                     r4 = r5.warn;
 1071494:                     r3 = '`activateKeepAwake` is deprecated. Use `activateKeepAwakeAsync` instead.';
 1071495:                     r3 = r4.bind(r5)(r3);
~~~

### Hit 39: pseudo-source line 1071482

Nearby function markers: get (line 1071225); isAvailableAsync (line 1071232); ?anon_0_isAvailableAsync (line 1071238); ?anon_0_isAvailableAsync (line 1071242); useKeepAwake (line 1071356); activateKeepAwake (line 1071482)

~~~text
 1071470:                                 r2 = r3.bind(r4)(r2);
 1071471: case 71:
 1071472:                                 return r0;
 1071473:                             }
 1071474:                         };
 1071475:                         return r1;
 1071476:                     };
 1071477:                     r2 = r4.bind(r0)(r2, r3);
 1071478:                     return r0;
 1071479:                 }
 1071480:             };
 1071481:             r6['useKeepAwake'] = r8;
 1071482:             r8 = function() { // Original name: activateKeepAwake, environment: r2
 1071483:                 _fun18427: for(var _fun18427_ip = 0; ; ) switch(_fun18427_ip) {
 1071484: case 0:
 1071485:                     r2 = arguments[0];
 1071486:                     r0 = undefined;
 1071487:                     if(!(r2 === r0)) { _fun18427_ip = 16; continue _fun18427 }
 1071488: case 12:
 1071489:                     r2 = _closure0_slot5;
 1071490: case 16:
 1071491:                     r3 = global;
 1071492:                     r5 = r3.console;
 1071493:                     r4 = r5.warn;
 1071494:                     r3 = '`activateKeepAwake` is deprecated. Use `activateKeepAwakeAsync` instead.';
 1071495:                     r3 = r4.bind(r5)(r3);
 1071496:                     r1 = _closure0_slot6;
~~~

### Hit 40: pseudo-source line 1071494

Nearby function markers: get (line 1071225); isAvailableAsync (line 1071232); ?anon_0_isAvailableAsync (line 1071238); ?anon_0_isAvailableAsync (line 1071242); useKeepAwake (line 1071356); activateKeepAwake (line 1071482)

~~~text
 1071482:             r8 = function() { // Original name: activateKeepAwake, environment: r2
 1071483:                 _fun18427: for(var _fun18427_ip = 0; ; ) switch(_fun18427_ip) {
 1071484: case 0:
 1071485:                     r2 = arguments[0];
 1071486:                     r0 = undefined;
 1071487:                     if(!(r2 === r0)) { _fun18427_ip = 16; continue _fun18427 }
 1071488: case 12:
 1071489:                     r2 = _closure0_slot5;
 1071490: case 16:
 1071491:                     r3 = global;
 1071492:                     r5 = r3.console;
 1071493:                     r4 = r5.warn;
 1071494:                     r3 = '`activateKeepAwake` is deprecated. Use `activateKeepAwakeAsync` instead.';
 1071495:                     r3 = r4.bind(r5)(r3);
 1071496:                     r1 = _closure0_slot6;
 1071497:                     r1 = r1.bind(r0)(r2);
 1071498:                     return r1;
 1071499:                 }
 1071500:             };
 1071501:             r6['activateKeepAwake'] = r8;
 1071502:             r6['activateKeepAwakeAsync'] = r7;
 1071503:             r6['deactivateKeepAwake'] = r5;
 1071504:             r5 = function(a0, a1) { // Original name: addListener, environment: r2
 1071505:                 _fun18430: for(var _fun18430_ip = 0; ; ) switch(_fun18430_ip) {
 1071506: case 0:
 1071507:                     r0 = _closure0_slot3;
 1071508:                     r1 = r0.default;
~~~

### Hit 41: pseudo-source line 1071501

Nearby function markers: get (line 1071225); isAvailableAsync (line 1071232); ?anon_0_isAvailableAsync (line 1071238); ?anon_0_isAvailableAsync (line 1071242); useKeepAwake (line 1071356); activateKeepAwake (line 1071482)

~~~text
 1071489:                     r2 = _closure0_slot5;
 1071490: case 16:
 1071491:                     r3 = global;
 1071492:                     r5 = r3.console;
 1071493:                     r4 = r5.warn;
 1071494:                     r3 = '`activateKeepAwake` is deprecated. Use `activateKeepAwakeAsync` instead.';
 1071495:                     r3 = r4.bind(r5)(r3);
 1071496:                     r1 = _closure0_slot6;
 1071497:                     r1 = r1.bind(r0)(r2);
 1071498:                     return r1;
 1071499:                 }
 1071500:             };
 1071501:             r6['activateKeepAwake'] = r8;
 1071502:             r6['activateKeepAwakeAsync'] = r7;
 1071503:             r6['deactivateKeepAwake'] = r5;
 1071504:             r5 = function(a0, a1) { // Original name: addListener, environment: r2
 1071505:                 _fun18430: for(var _fun18430_ip = 0; ; ) switch(_fun18430_ip) {
 1071506: case 0:
 1071507:                     r0 = _closure0_slot3;
 1071508:                     r1 = r0.default;
 1071509:                     r1 = r1.addListenerForTag;
 1071510:                     if(r1) { _fun18430_ip = 56; continue _fun18430 }
 1071511: case 21:
 1071512:                     r1 = _closure0_slot1;
 1071513:                     r5 = r1.UnavailabilityError;
 1071514:                     r3 = Object.create(r5.prototype);
 1071515:                     r6 = 'addListenerForTag';
~~~

### Hit 42: pseudo-source line 1071502

Nearby function markers: get (line 1071225); isAvailableAsync (line 1071232); ?anon_0_isAvailableAsync (line 1071238); ?anon_0_isAvailableAsync (line 1071242); useKeepAwake (line 1071356); activateKeepAwake (line 1071482)

~~~text
 1071490: case 16:
 1071491:                     r3 = global;
 1071492:                     r5 = r3.console;
 1071493:                     r4 = r5.warn;
 1071494:                     r3 = '`activateKeepAwake` is deprecated. Use `activateKeepAwakeAsync` instead.';
 1071495:                     r3 = r4.bind(r5)(r3);
 1071496:                     r1 = _closure0_slot6;
 1071497:                     r1 = r1.bind(r0)(r2);
 1071498:                     return r1;
 1071499:                 }
 1071500:             };
 1071501:             r6['activateKeepAwake'] = r8;
 1071502:             r6['activateKeepAwakeAsync'] = r7;
 1071503:             r6['deactivateKeepAwake'] = r5;
 1071504:             r5 = function(a0, a1) { // Original name: addListener, environment: r2
 1071505:                 _fun18430: for(var _fun18430_ip = 0; ; ) switch(_fun18430_ip) {
 1071506: case 0:
 1071507:                     r0 = _closure0_slot3;
 1071508:                     r1 = r0.default;
 1071509:                     r1 = r1.addListenerForTag;
 1071510:                     if(r1) { _fun18430_ip = 56; continue _fun18430 }
 1071511: case 21:
 1071512:                     r1 = _closure0_slot1;
 1071513:                     r5 = r1.UnavailabilityError;
 1071514:                     r3 = Object.create(r5.prototype);
 1071515:                     r6 = 'addListenerForTag';
 1071516:                     r7 = 'ExpoKeepAwake';
~~~

### Hit 43: pseudo-source line 1071503

Nearby function markers: get (line 1071225); isAvailableAsync (line 1071232); ?anon_0_isAvailableAsync (line 1071238); ?anon_0_isAvailableAsync (line 1071242); useKeepAwake (line 1071356); activateKeepAwake (line 1071482)

~~~text
 1071491:                     r3 = global;
 1071492:                     r5 = r3.console;
 1071493:                     r4 = r5.warn;
 1071494:                     r3 = '`activateKeepAwake` is deprecated. Use `activateKeepAwakeAsync` instead.';
 1071495:                     r3 = r4.bind(r5)(r3);
 1071496:                     r1 = _closure0_slot6;
 1071497:                     r1 = r1.bind(r0)(r2);
 1071498:                     return r1;
 1071499:                 }
 1071500:             };
 1071501:             r6['activateKeepAwake'] = r8;
 1071502:             r6['activateKeepAwakeAsync'] = r7;
 1071503:             r6['deactivateKeepAwake'] = r5;
 1071504:             r5 = function(a0, a1) { // Original name: addListener, environment: r2
 1071505:                 _fun18430: for(var _fun18430_ip = 0; ; ) switch(_fun18430_ip) {
 1071506: case 0:
 1071507:                     r0 = _closure0_slot3;
 1071508:                     r1 = r0.default;
 1071509:                     r1 = r1.addListenerForTag;
 1071510:                     if(r1) { _fun18430_ip = 56; continue _fun18430 }
 1071511: case 21:
 1071512:                     r1 = _closure0_slot1;
 1071513:                     r5 = r1.UnavailabilityError;
 1071514:                     r3 = Object.create(r5.prototype);
 1071515:                     r6 = 'addListenerForTag';
 1071516:                     r7 = 'ExpoKeepAwake';
 1071517:                     r8 = r3;
~~~

### Hit 44: pseudo-source line 1071516

Nearby function markers: get (line 1071225); isAvailableAsync (line 1071232); ?anon_0_isAvailableAsync (line 1071238); ?anon_0_isAvailableAsync (line 1071242); useKeepAwake (line 1071356); activateKeepAwake (line 1071482); addListener (line 1071504)

~~~text
 1071504:             r5 = function(a0, a1) { // Original name: addListener, environment: r2
 1071505:                 _fun18430: for(var _fun18430_ip = 0; ; ) switch(_fun18430_ip) {
 1071506: case 0:
 1071507:                     r0 = _closure0_slot3;
 1071508:                     r1 = r0.default;
 1071509:                     r1 = r1.addListenerForTag;
 1071510:                     if(r1) { _fun18430_ip = 56; continue _fun18430 }
 1071511: case 21:
 1071512:                     r1 = _closure0_slot1;
 1071513:                     r5 = r1.UnavailabilityError;
 1071514:                     r3 = Object.create(r5.prototype);
 1071515:                     r6 = 'addListenerForTag';
 1071516:                     r7 = 'ExpoKeepAwake';
 1071517:                     r8 = r3;
 1071518:                     r1 = new r9[r5](r8, r7, r6);
 1071519:                     r1 = r1 instanceof Object ? r1 : r3;
 1071520:                     throw r1;
 1071521: case 56:
 1071522:                     r1 = a0;
 1071523:                     r3 = r1;
 1071524:                     if(!(typeof r1 !== 'boolean')) { _fun18430_ip = 74; continue _fun18430 }
 1071525: case 70:
 1071526:                     r3 = _closure0_slot5;
 1071527: case 74:
 1071528:                     r2 = a1;
 1071529:                     if(!(typeof r1 === 'object')) { _fun18430_ip = 88; continue _fun18430 }
 1071530: case 85:
~~~

### Hit 45: pseudo-source line 1071607

Nearby function markers: get (line 1071225); isAvailableAsync (line 1071232); ?anon_0_isAvailableAsync (line 1071238); ?anon_0_isAvailableAsync (line 1071242); useKeepAwake (line 1071356); activateKeepAwake (line 1071482); addListener (line 1071504); get (line 1071593)

~~~text
 1071595:                         r0 = _closure1_slot0;
 1071596:                         r0 = r1[r0];
 1071597:                         return r0;
 1071598:                     };
 1071599:                     r1[1] = r6;
 1071600:                     r1 = r2.bind(r3)(r4, r5, r1);
 1071601: case 101:
 1071602:                     r0 = undefined;
 1071603:                     return r0;
 1071604:                 }
 1071605:             };
 1071606:             r1 = r3.bind(r4)(r1);
 1071607:             r1 = 'ExpoKeepAwakeDefaultTag';
 1071608:             var _closure0_slot5 = r1;
 1071609:             return r0;
 1071610:         }
 1071611:     };
 1071612:     r3 = r8.bind(r2)(r3, r7, r6);
 1071613:     r8 = r0.__d;
 1071614:     r7 = 2465;
 1071615:     r6 = [543];
 1071616:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
 1071617:         r6 = a5;
 1071618:         r1 = global;
 1071619:         r7 = r1.Object;
 1071620:         r5 = r7.defineProperty;
 1071621:         r4 = '__esModule';
~~~

### Hit 46: pseudo-source line 1071640

Nearby function markers: ?anon_0_isAvailableAsync (line 1071242); useKeepAwake (line 1071356); activateKeepAwake (line 1071482); addListener (line 1071504); get (line 1071593); get (line 1071627)

~~~text
 1071628:             r0 = _closure0_slot0;
 1071629:             return r0;
 1071630:         };
 1071631:         r3[1] = r1;
 1071632:         r1 = 'default';
 1071633:         r1 = r4.bind(r5)(r6, r1, r3);
 1071634:         r1 = a6;
 1071635:         r3 = r1[r0];
 1071636:         r0 = undefined;
 1071637:         r1 = a1;
 1071638:         r1 = r1.bind(r0)(r3);
 1071639:         r3 = r1.requireNativeModule;
 1071640:         r1 = 'ExpoKeepAwake';
 1071641:         r1 = r3.bind(r0)(r1);
 1071642:         var _closure0_slot0 = r1;
 1071643:         return r0;
 1071644:     };
 1071645:     r3 = r8.bind(r2)(r3, r7, r6);
 1071646:     r8 = r0.__d;
 1071647:     r7 = 2466;
 1071648:     r6 = new Array(0);
 1071649:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
 1071650:         r6 = a5;
 1071651:         r1 = global;
 1071652:         r7 = r1.Object;
 1071653:         r5 = r7.defineProperty;
 1071654:         r4 = '__esModule';
~~~

### Hit 47: pseudo-source line 1071665

Nearby function markers: useKeepAwake (line 1071356); activateKeepAwake (line 1071482); addListener (line 1071504); get (line 1071593); get (line 1071627); get (line 1071660)

~~~text
 1071653:         r5 = r7.defineProperty;
 1071654:         r4 = '__esModule';
 1071655:         r3 = {'value': true};
 1071656:         r3 = r5.bind(r7)(r6, r4, r3);
 1071657:         r5 = r1.Object;
 1071658:         r4 = r5.defineProperty;
 1071659:         r3 = {'enumerable': true, 'get': null};
 1071660:         r1 = function() { // Original name: get, environment: r2
 1071661:             r0 = _closure0_slot0;
 1071662:             return r0;
 1071663:         };
 1071664:         r3[1] = r1;
 1071665:         r1 = 'KeepAwakeEventState';
 1071666:         r1 = r4.bind(r5)(r6, r1, r3);
 1071667:         r1 = {};
 1071668:         r3 = 'release';
 1071669:         r1['RELEASE'] = r3;
 1071670:         var _closure0_slot0 = r1;
 1071671:         r0 = undefined;
 1071672:         return r0;
 1071673:     };
 1071674:     r3 = r8.bind(r2)(r3, r7, r6);
 1071675:     r8 = r0.__d;
 1071676:     r7 = 2467;
 1071677:     r6 = [2, 598, 295, 2468];
 1071678:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
 1071679:         _fun2474: for(var _fun2474_ip = 0; ; ) switch(_fun2474_ip) {
~~~

### Hit 48: pseudo-source line 1173875

Nearby function markers: getMicOptions (line 1173734); getLocPrecisionOption (line 1173739); getCoordinatesValMap (line 1173765); getUncalibratedOption (line 1173791); getUncalibratedValMap (line 1173812); getRssiThresholdOption (line 1173833); getRssiValMap (line 1173854); getKeepAwakeOptions (line 1173875)

~~~text
 1173863:                 r3 = r4.t;
 1173864:                 r2 = 'settings.bluetooth.rssiAbove70';
 1173865:                 r2 = r3.bind(r4)(r2);
 1173866:                 r0[1] = r2;
 1173867:                 r3 = r1.i18n;
 1173868:                 r2 = r3.t;
 1173869:                 r1 = 'settings.bluetooth.rssiAbove60';
 1173870:                 r1 = r2.bind(r3)(r1);
 1173871:                 r0[2] = r1;
 1173872:                 return r0;
 1173873:             };
 1173874:             var _closure0_slot61 = r2;
 1173875:             r2 = function() { // Original name: getKeepAwakeOptions, environment: r3
 1173876:                 r1 = _closure0_slot36;
 1173877:                 r3 = r1.i18n;
 1173878:                 r2 = r3.t;
 1173879:                 r0 = 'settings.recordingMechanism.keepAwakeOff';
 1173880:                 r2 = r2.bind(r3)(r0);
 1173881:                 r0 = new Array(4);
 1173882:                 r0[0] = r2;
 1173883:                 r4 = r1.i18n;
 1173884:                 r3 = r4.t;
 1173885:                 r2 = 'settings.recordingMechanism.keepAwakeOn';
 1173886:                 r2 = r3.bind(r4)(r2);
 1173887:                 r0[1] = r2;
 1173888:                 r4 = r1.i18n;
 1173889:                 r3 = r4.t;
~~~

### Hit 49: pseudo-source line 1173879

Nearby function markers: getMicOptions (line 1173734); getLocPrecisionOption (line 1173739); getCoordinatesValMap (line 1173765); getUncalibratedOption (line 1173791); getUncalibratedValMap (line 1173812); getRssiThresholdOption (line 1173833); getRssiValMap (line 1173854); getKeepAwakeOptions (line 1173875)

~~~text
 1173867:                 r3 = r1.i18n;
 1173868:                 r2 = r3.t;
 1173869:                 r1 = 'settings.bluetooth.rssiAbove60';
 1173870:                 r1 = r2.bind(r3)(r1);
 1173871:                 r0[2] = r1;
 1173872:                 return r0;
 1173873:             };
 1173874:             var _closure0_slot61 = r2;
 1173875:             r2 = function() { // Original name: getKeepAwakeOptions, environment: r3
 1173876:                 r1 = _closure0_slot36;
 1173877:                 r3 = r1.i18n;
 1173878:                 r2 = r3.t;
 1173879:                 r0 = 'settings.recordingMechanism.keepAwakeOff';
 1173880:                 r2 = r2.bind(r3)(r0);
 1173881:                 r0 = new Array(4);
 1173882:                 r0[0] = r2;
 1173883:                 r4 = r1.i18n;
 1173884:                 r3 = r4.t;
 1173885:                 r2 = 'settings.recordingMechanism.keepAwakeOn';
 1173886:                 r2 = r3.bind(r4)(r2);
 1173887:                 r0[1] = r2;
 1173888:                 r4 = r1.i18n;
 1173889:                 r3 = r4.t;
 1173890:                 r2 = 'settings.recordingMechanism.keepAwakeOnDim';
 1173891:                 r2 = r3.bind(r4)(r2);
 1173892:                 r0[2] = r2;
 1173893:                 r3 = r1.i18n;
~~~

### Hit 50: pseudo-source line 1173885

Nearby function markers: getMicOptions (line 1173734); getLocPrecisionOption (line 1173739); getCoordinatesValMap (line 1173765); getUncalibratedOption (line 1173791); getUncalibratedValMap (line 1173812); getRssiThresholdOption (line 1173833); getRssiValMap (line 1173854); getKeepAwakeOptions (line 1173875)

~~~text
 1173873:             };
 1173874:             var _closure0_slot61 = r2;
 1173875:             r2 = function() { // Original name: getKeepAwakeOptions, environment: r3
 1173876:                 r1 = _closure0_slot36;
 1173877:                 r3 = r1.i18n;
 1173878:                 r2 = r3.t;
 1173879:                 r0 = 'settings.recordingMechanism.keepAwakeOff';
 1173880:                 r2 = r2.bind(r3)(r0);
 1173881:                 r0 = new Array(4);
 1173882:                 r0[0] = r2;
 1173883:                 r4 = r1.i18n;
 1173884:                 r3 = r4.t;
 1173885:                 r2 = 'settings.recordingMechanism.keepAwakeOn';
 1173886:                 r2 = r3.bind(r4)(r2);
 1173887:                 r0[1] = r2;
 1173888:                 r4 = r1.i18n;
 1173889:                 r3 = r4.t;
 1173890:                 r2 = 'settings.recordingMechanism.keepAwakeOnDim';
 1173891:                 r2 = r3.bind(r4)(r2);
 1173892:                 r0[2] = r2;
 1173893:                 r3 = r1.i18n;
 1173894:                 r2 = r3.t;
 1173895:                 r1 = 'settings.recordingMechanism.keepAwakeOnBlack';
 1173896:                 r1 = r2.bind(r3)(r1);
 1173897:                 r0[3] = r1;
 1173898:                 return r0;
 1173899:             };
~~~

### Hit 51: pseudo-source line 1173890

Nearby function markers: getMicOptions (line 1173734); getLocPrecisionOption (line 1173739); getCoordinatesValMap (line 1173765); getUncalibratedOption (line 1173791); getUncalibratedValMap (line 1173812); getRssiThresholdOption (line 1173833); getRssiValMap (line 1173854); getKeepAwakeOptions (line 1173875)

~~~text
 1173878:                 r2 = r3.t;
 1173879:                 r0 = 'settings.recordingMechanism.keepAwakeOff';
 1173880:                 r2 = r2.bind(r3)(r0);
 1173881:                 r0 = new Array(4);
 1173882:                 r0[0] = r2;
 1173883:                 r4 = r1.i18n;
 1173884:                 r3 = r4.t;
 1173885:                 r2 = 'settings.recordingMechanism.keepAwakeOn';
 1173886:                 r2 = r3.bind(r4)(r2);
 1173887:                 r0[1] = r2;
 1173888:                 r4 = r1.i18n;
 1173889:                 r3 = r4.t;
 1173890:                 r2 = 'settings.recordingMechanism.keepAwakeOnDim';
 1173891:                 r2 = r3.bind(r4)(r2);
 1173892:                 r0[2] = r2;
 1173893:                 r3 = r1.i18n;
 1173894:                 r2 = r3.t;
 1173895:                 r1 = 'settings.recordingMechanism.keepAwakeOnBlack';
 1173896:                 r1 = r2.bind(r3)(r1);
 1173897:                 r0[3] = r1;
 1173898:                 return r0;
 1173899:             };
 1173900:             var _closure0_slot62 = r2;
 1173901:             r2 = function() { // Original name: getKeepAwakeValMap, environment: r3
 1173902:                 r0 = {'Off': null, 'On': null, 'On & Dim': null, 'On & Black': null};
 1173903:                 r1 = _closure0_slot36;
 1173904:                 r4 = r1.i18n;
~~~

### Hit 52: pseudo-source line 1173895

Nearby function markers: getMicOptions (line 1173734); getLocPrecisionOption (line 1173739); getCoordinatesValMap (line 1173765); getUncalibratedOption (line 1173791); getUncalibratedValMap (line 1173812); getRssiThresholdOption (line 1173833); getRssiValMap (line 1173854); getKeepAwakeOptions (line 1173875)

~~~text
 1173883:                 r4 = r1.i18n;
 1173884:                 r3 = r4.t;
 1173885:                 r2 = 'settings.recordingMechanism.keepAwakeOn';
 1173886:                 r2 = r3.bind(r4)(r2);
 1173887:                 r0[1] = r2;
 1173888:                 r4 = r1.i18n;
 1173889:                 r3 = r4.t;
 1173890:                 r2 = 'settings.recordingMechanism.keepAwakeOnDim';
 1173891:                 r2 = r3.bind(r4)(r2);
 1173892:                 r0[2] = r2;
 1173893:                 r3 = r1.i18n;
 1173894:                 r2 = r3.t;
 1173895:                 r1 = 'settings.recordingMechanism.keepAwakeOnBlack';
 1173896:                 r1 = r2.bind(r3)(r1);
 1173897:                 r0[3] = r1;
 1173898:                 return r0;
 1173899:             };
 1173900:             var _closure0_slot62 = r2;
 1173901:             r2 = function() { // Original name: getKeepAwakeValMap, environment: r3
 1173902:                 r0 = {'Off': null, 'On': null, 'On & Dim': null, 'On & Black': null};
 1173903:                 r1 = _closure0_slot36;
 1173904:                 r4 = r1.i18n;
 1173905:                 r3 = r4.t;
 1173906:                 r2 = 'settings.recordingMechanism.keepAwakeOff';
 1173907:                 r2 = r3.bind(r4)(r2);
 1173908:                 r0[0] = r2;
 1173909:                 r4 = r1.i18n;
~~~

### Hit 53: pseudo-source line 1173901

Nearby function markers: getLocPrecisionOption (line 1173739); getCoordinatesValMap (line 1173765); getUncalibratedOption (line 1173791); getUncalibratedValMap (line 1173812); getRssiThresholdOption (line 1173833); getRssiValMap (line 1173854); getKeepAwakeOptions (line 1173875); getKeepAwakeValMap (line 1173901)

~~~text
 1173889:                 r3 = r4.t;
 1173890:                 r2 = 'settings.recordingMechanism.keepAwakeOnDim';
 1173891:                 r2 = r3.bind(r4)(r2);
 1173892:                 r0[2] = r2;
 1173893:                 r3 = r1.i18n;
 1173894:                 r2 = r3.t;
 1173895:                 r1 = 'settings.recordingMechanism.keepAwakeOnBlack';
 1173896:                 r1 = r2.bind(r3)(r1);
 1173897:                 r0[3] = r1;
 1173898:                 return r0;
 1173899:             };
 1173900:             var _closure0_slot62 = r2;
 1173901:             r2 = function() { // Original name: getKeepAwakeValMap, environment: r3
 1173902:                 r0 = {'Off': null, 'On': null, 'On & Dim': null, 'On & Black': null};
 1173903:                 r1 = _closure0_slot36;
 1173904:                 r4 = r1.i18n;
 1173905:                 r3 = r4.t;
 1173906:                 r2 = 'settings.recordingMechanism.keepAwakeOff';
 1173907:                 r2 = r3.bind(r4)(r2);
 1173908:                 r0[0] = r2;
 1173909:                 r4 = r1.i18n;
 1173910:                 r3 = r4.t;
 1173911:                 r2 = 'settings.recordingMechanism.keepAwakeOn';
 1173912:                 r2 = r3.bind(r4)(r2);
 1173913:                 r0[1] = r2;
 1173914:                 r4 = r1.i18n;
 1173915:                 r3 = r4.t;
~~~

### Hit 54: pseudo-source line 1173906

Nearby function markers: getLocPrecisionOption (line 1173739); getCoordinatesValMap (line 1173765); getUncalibratedOption (line 1173791); getUncalibratedValMap (line 1173812); getRssiThresholdOption (line 1173833); getRssiValMap (line 1173854); getKeepAwakeOptions (line 1173875); getKeepAwakeValMap (line 1173901)

~~~text
 1173894:                 r2 = r3.t;
 1173895:                 r1 = 'settings.recordingMechanism.keepAwakeOnBlack';
 1173896:                 r1 = r2.bind(r3)(r1);
 1173897:                 r0[3] = r1;
 1173898:                 return r0;
 1173899:             };
 1173900:             var _closure0_slot62 = r2;
 1173901:             r2 = function() { // Original name: getKeepAwakeValMap, environment: r3
 1173902:                 r0 = {'Off': null, 'On': null, 'On & Dim': null, 'On & Black': null};
 1173903:                 r1 = _closure0_slot36;
 1173904:                 r4 = r1.i18n;
 1173905:                 r3 = r4.t;
 1173906:                 r2 = 'settings.recordingMechanism.keepAwakeOff';
 1173907:                 r2 = r3.bind(r4)(r2);
 1173908:                 r0[0] = r2;
 1173909:                 r4 = r1.i18n;
 1173910:                 r3 = r4.t;
 1173911:                 r2 = 'settings.recordingMechanism.keepAwakeOn';
 1173912:                 r2 = r3.bind(r4)(r2);
 1173913:                 r0[1] = r2;
 1173914:                 r4 = r1.i18n;
 1173915:                 r3 = r4.t;
 1173916:                 r2 = 'settings.recordingMechanism.keepAwakeOnDim';
 1173917:                 r2 = r3.bind(r4)(r2);
 1173918:                 r0[2] = r2;
 1173919:                 r3 = r1.i18n;
 1173920:                 r2 = r3.t;
~~~

### Hit 55: pseudo-source line 1173911

Nearby function markers: getLocPrecisionOption (line 1173739); getCoordinatesValMap (line 1173765); getUncalibratedOption (line 1173791); getUncalibratedValMap (line 1173812); getRssiThresholdOption (line 1173833); getRssiValMap (line 1173854); getKeepAwakeOptions (line 1173875); getKeepAwakeValMap (line 1173901)

~~~text
 1173899:             };
 1173900:             var _closure0_slot62 = r2;
 1173901:             r2 = function() { // Original name: getKeepAwakeValMap, environment: r3
 1173902:                 r0 = {'Off': null, 'On': null, 'On & Dim': null, 'On & Black': null};
 1173903:                 r1 = _closure0_slot36;
 1173904:                 r4 = r1.i18n;
 1173905:                 r3 = r4.t;
 1173906:                 r2 = 'settings.recordingMechanism.keepAwakeOff';
 1173907:                 r2 = r3.bind(r4)(r2);
 1173908:                 r0[0] = r2;
 1173909:                 r4 = r1.i18n;
 1173910:                 r3 = r4.t;
 1173911:                 r2 = 'settings.recordingMechanism.keepAwakeOn';
 1173912:                 r2 = r3.bind(r4)(r2);
 1173913:                 r0[1] = r2;
 1173914:                 r4 = r1.i18n;
 1173915:                 r3 = r4.t;
 1173916:                 r2 = 'settings.recordingMechanism.keepAwakeOnDim';
 1173917:                 r2 = r3.bind(r4)(r2);
 1173918:                 r0[2] = r2;
 1173919:                 r3 = r1.i18n;
 1173920:                 r2 = r3.t;
 1173921:                 r1 = 'settings.recordingMechanism.keepAwakeOnBlack';
 1173922:                 r1 = r2.bind(r3)(r1);
 1173923:                 r0[3] = r1;
 1173924:                 return r0;
 1173925:             };
~~~

### Hit 56: pseudo-source line 1173916

Nearby function markers: getLocPrecisionOption (line 1173739); getCoordinatesValMap (line 1173765); getUncalibratedOption (line 1173791); getUncalibratedValMap (line 1173812); getRssiThresholdOption (line 1173833); getRssiValMap (line 1173854); getKeepAwakeOptions (line 1173875); getKeepAwakeValMap (line 1173901)

~~~text
 1173904:                 r4 = r1.i18n;
 1173905:                 r3 = r4.t;
 1173906:                 r2 = 'settings.recordingMechanism.keepAwakeOff';
 1173907:                 r2 = r3.bind(r4)(r2);
 1173908:                 r0[0] = r2;
 1173909:                 r4 = r1.i18n;
 1173910:                 r3 = r4.t;
 1173911:                 r2 = 'settings.recordingMechanism.keepAwakeOn';
 1173912:                 r2 = r3.bind(r4)(r2);
 1173913:                 r0[1] = r2;
 1173914:                 r4 = r1.i18n;
 1173915:                 r3 = r4.t;
 1173916:                 r2 = 'settings.recordingMechanism.keepAwakeOnDim';
 1173917:                 r2 = r3.bind(r4)(r2);
 1173918:                 r0[2] = r2;
 1173919:                 r3 = r1.i18n;
 1173920:                 r2 = r3.t;
 1173921:                 r1 = 'settings.recordingMechanism.keepAwakeOnBlack';
 1173922:                 r1 = r2.bind(r3)(r1);
 1173923:                 r0[3] = r1;
 1173924:                 return r0;
 1173925:             };
 1173926:             var _closure0_slot63 = r2;
 1173927:             r2 = function() { // Original name: getGattDeviceInfoOptions, environment: r3
 1173928:                 r1 = _closure0_slot36;
 1173929:                 r3 = r1.i18n;
 1173930:                 r2 = r3.t;
~~~

### Hit 57: pseudo-source line 1173921

Nearby function markers: getLocPrecisionOption (line 1173739); getCoordinatesValMap (line 1173765); getUncalibratedOption (line 1173791); getUncalibratedValMap (line 1173812); getRssiThresholdOption (line 1173833); getRssiValMap (line 1173854); getKeepAwakeOptions (line 1173875); getKeepAwakeValMap (line 1173901)

~~~text
 1173909:                 r4 = r1.i18n;
 1173910:                 r3 = r4.t;
 1173911:                 r2 = 'settings.recordingMechanism.keepAwakeOn';
 1173912:                 r2 = r3.bind(r4)(r2);
 1173913:                 r0[1] = r2;
 1173914:                 r4 = r1.i18n;
 1173915:                 r3 = r4.t;
 1173916:                 r2 = 'settings.recordingMechanism.keepAwakeOnDim';
 1173917:                 r2 = r3.bind(r4)(r2);
 1173918:                 r0[2] = r2;
 1173919:                 r3 = r1.i18n;
 1173920:                 r2 = r3.t;
 1173921:                 r1 = 'settings.recordingMechanism.keepAwakeOnBlack';
 1173922:                 r1 = r2.bind(r3)(r1);
 1173923:                 r0[3] = r1;
 1173924:                 return r0;
 1173925:             };
 1173926:             var _closure0_slot63 = r2;
 1173927:             r2 = function() { // Original name: getGattDeviceInfoOptions, environment: r3
 1173928:                 r1 = _closure0_slot36;
 1173929:                 r3 = r1.i18n;
 1173930:                 r2 = r3.t;
 1173931:                 r0 = 'settings.bluetooth.gattDeviceInfoOff';
 1173932:                 r2 = r2.bind(r3)(r0);
 1173933:                 r0 = new Array(3);
 1173934:                 r0[0] = r2;
 1173935:                 r4 = r1.i18n;
~~~

### Hit 58: pseudo-source line 1174015

Nearby function markers: getRssiValMap (line 1173854); getKeepAwakeOptions (line 1173875); getKeepAwakeValMap (line 1173901); getGattDeviceInfoOptions (line 1173927); getGattDeviceInfoValMap (line 1173948); getInlinePreviewHistoryOptions (line 1173969); getInlinePreviewHistoryValMap (line 1173990); getOnOffOptions (line 1174011)

~~~text
 1174003:                 r3 = r1.i18n;
 1174004:                 r2 = r3.t;
 1174005:                 r1 = 'settings.recordingMechanism.inlinePreviewHistory200';
 1174006:                 r1 = r2.bind(r3)(r1);
 1174007:                 r0[200] = r1;
 1174008:                 return r0;
 1174009:             };
 1174010:             var _closure0_slot67 = r2;
 1174011:             r2 = function() { // Original name: getOnOffOptions, environment: r3
 1174012:                 r1 = _closure0_slot36;
 1174013:                 r3 = r1.i18n;
 1174014:                 r2 = r3.t;
 1174015:                 r0 = 'settings.recordingMechanism.keepAwakeOff';
 1174016:                 r2 = r2.bind(r3)(r0);
 1174017:                 r0 = new Array(2);
 1174018:                 r0[0] = r2;
 1174019:                 r3 = r1.i18n;
 1174020:                 r2 = r3.t;
 1174021:                 r1 = 'settings.recordingMechanism.keepAwakeOn';
 1174022:                 r1 = r2.bind(r3)(r1);
 1174023:                 r0[1] = r1;
 1174024:                 return r0;
 1174025:             };
 1174026:             var _closure0_slot68 = r2;
 1174027:             r2 = function(a0) { // Original name: checkpointIntervalLabel, environment: r3
 1174028:                 _fun18684: for(var _fun18684_ip = 0; ; ) switch(_fun18684_ip) {
 1174029: case 0:
~~~

### Hit 59: pseudo-source line 1174021

Nearby function markers: getRssiValMap (line 1173854); getKeepAwakeOptions (line 1173875); getKeepAwakeValMap (line 1173901); getGattDeviceInfoOptions (line 1173927); getGattDeviceInfoValMap (line 1173948); getInlinePreviewHistoryOptions (line 1173969); getInlinePreviewHistoryValMap (line 1173990); getOnOffOptions (line 1174011)

~~~text
 1174009:             };
 1174010:             var _closure0_slot67 = r2;
 1174011:             r2 = function() { // Original name: getOnOffOptions, environment: r3
 1174012:                 r1 = _closure0_slot36;
 1174013:                 r3 = r1.i18n;
 1174014:                 r2 = r3.t;
 1174015:                 r0 = 'settings.recordingMechanism.keepAwakeOff';
 1174016:                 r2 = r2.bind(r3)(r0);
 1174017:                 r0 = new Array(2);
 1174018:                 r0[0] = r2;
 1174019:                 r3 = r1.i18n;
 1174020:                 r2 = r3.t;
 1174021:                 r1 = 'settings.recordingMechanism.keepAwakeOn';
 1174022:                 r1 = r2.bind(r3)(r1);
 1174023:                 r0[1] = r1;
 1174024:                 return r0;
 1174025:             };
 1174026:             var _closure0_slot68 = r2;
 1174027:             r2 = function(a0) { // Original name: checkpointIntervalLabel, environment: r3
 1174028:                 _fun18684: for(var _fun18684_ip = 0; ; ) switch(_fun18684_ip) {
 1174029: case 0:
 1174030:                     r1 = a0;
 1174031:                     r0 = 1;
 1174032:                     if(!(r1 !== r0)) { _fun18684_ip = 49; continue _fun18684 }
 1174033: case 13:
 1174034:                     r3 = _closure0_slot36;
 1174035:                     r5 = r3.i18n;
~~~

### Hit 60: pseudo-source line 1181707

Nearby function markers: get (line 1181310); get (line 1181320); get (line 1181392); RenderSectionInternal (line 1181634)

~~~text
 1181695:                     r31 = r0.bind(r3)(r15);
 1181696:                     r0 = r4.getHttpPush;
 1181697:                     r26 = r0.bind(r3)(r15);
 1181698:                     r0 = r4.getMqtt;
 1181699:                     r38 = r0.bind(r3)(r15);
 1181700:                     r0 = r4.getAccentColor;
 1181701:                     r11 = r0.bind(r3)(r15);
 1181702:                     _closure1_slot6 = r11;
 1181703:                     r0 = r4.getWorkflow;
 1181704:                     r32 = r0.bind(r3)(r15);
 1181705:                     r0 = r4.getCamera;
 1181706:                     r56 = r0.bind(r3)(r15);
 1181707:                     r0 = r4.getKeepAwake;
 1181708:                     r18 = r0.bind(r3)(r15);
 1181709:                     r0 = r4.getProximityLock;
 1181710:                     r0 = r0.bind(r3)(r15);
 1181711:                     r1 = r4.getFlash;
 1181712:                     r60 = r1.bind(r3)(r15);
 1181713:                     r1 = r4.getImageQuality;
 1181714:                     r59 = r1.bind(r3)(r15);
 1181715:                     r1 = r4.getCameraMode;
 1181716:                     r55 = r1.bind(r3)(r15);
 1181717:                     _closure1_slot7 = r55;
 1181718:                     r1 = r4.getCameraFps;
 1181719:                     r52 = r1.bind(r3)(r15);
 1181720:                     r1 = r4.getCameraDepth;
 1181721:                     r2 = r1.bind(r3)(r15);
~~~

### Hit 61: pseudo-source line 1181709

Nearby function markers: get (line 1181310); get (line 1181320); get (line 1181392); RenderSectionInternal (line 1181634)

~~~text
 1181697:                     r26 = r0.bind(r3)(r15);
 1181698:                     r0 = r4.getMqtt;
 1181699:                     r38 = r0.bind(r3)(r15);
 1181700:                     r0 = r4.getAccentColor;
 1181701:                     r11 = r0.bind(r3)(r15);
 1181702:                     _closure1_slot6 = r11;
 1181703:                     r0 = r4.getWorkflow;
 1181704:                     r32 = r0.bind(r3)(r15);
 1181705:                     r0 = r4.getCamera;
 1181706:                     r56 = r0.bind(r3)(r15);
 1181707:                     r0 = r4.getKeepAwake;
 1181708:                     r18 = r0.bind(r3)(r15);
 1181709:                     r0 = r4.getProximityLock;
 1181710:                     r0 = r0.bind(r3)(r15);
 1181711:                     r1 = r4.getFlash;
 1181712:                     r60 = r1.bind(r3)(r15);
 1181713:                     r1 = r4.getImageQuality;
 1181714:                     r59 = r1.bind(r3)(r15);
 1181715:                     r1 = r4.getCameraMode;
 1181716:                     r55 = r1.bind(r3)(r15);
 1181717:                     _closure1_slot7 = r55;
 1181718:                     r1 = r4.getCameraFps;
 1181719:                     r52 = r1.bind(r3)(r15);
 1181720:                     r1 = r4.getCameraDepth;
 1181721:                     r2 = r1.bind(r3)(r15);
 1181722:                     r1 = r4.getSubscription;
 1181723:                     r9 = r1.bind(r3)(r15);
~~~

### Hit 62: pseudo-source line 1186928

Nearby function markers: setValue (line 1186591); ?anon_0_setValue (line 1186597); ?anon_0_setValue (line 1186603); setValue (line 1186777); setValue (line 1186807); setValue (line 1186835); setValue (line 1186875); setValue (line 1186926)

~~~text
 1186916:                     r15 = r17.bind(r19)(r15);
 1186917:                     r6[1] = r15;
 1186918:                     r17 = _closure0_slot62;
 1186919:                     r15 = 0;
 1186920:                     r17 = r17.bind(r15)();
 1186921:                     r6[2] = r17;
 1186922:                     r17 = _closure0_slot63;
 1186923:                     r17 = r17.bind(r15)();
 1186924:                     r17 = r17[r18];
 1186925:                     r6[3] = r17;
 1186926:                     r17 = function(a0) { // Original name: setValue, environment: r12
 1186927:                         r2 = _closure0_slot26;
 1186928:                         r3 = r2.setKeepAwake;
 1186929:                         r2 = _closure1_slot5;
 1186930:                         r4 = {};
 1186931:                         r1 = _closure0_slot36;
 1186932:                         r7 = r1.i18n;
 1186933:                         r6 = r7.t;
 1186934:                         r5 = 'settings.recordingMechanism.keepAwakeOff';
 1186935:                         r6 = r6.bind(r7)(r5);
 1186936:                         r5 = 'Off';
 1186937:                         r4[6] = r5;
 1186938:                         r7 = r1.i18n;
 1186939:                         r6 = r7.t;
 1186940:                         r5 = 'settings.recordingMechanism.keepAwakeOn';
 1186941:                         r6 = r6.bind(r7)(r5);
 1186942:                         r5 = 'On';
~~~

### Hit 63: pseudo-source line 1186934

Nearby function markers: setValue (line 1186591); ?anon_0_setValue (line 1186597); ?anon_0_setValue (line 1186603); setValue (line 1186777); setValue (line 1186807); setValue (line 1186835); setValue (line 1186875); setValue (line 1186926)

~~~text
 1186922:                     r17 = _closure0_slot63;
 1186923:                     r17 = r17.bind(r15)();
 1186924:                     r17 = r17[r18];
 1186925:                     r6[3] = r17;
 1186926:                     r17 = function(a0) { // Original name: setValue, environment: r12
 1186927:                         r2 = _closure0_slot26;
 1186928:                         r3 = r2.setKeepAwake;
 1186929:                         r2 = _closure1_slot5;
 1186930:                         r4 = {};
 1186931:                         r1 = _closure0_slot36;
 1186932:                         r7 = r1.i18n;
 1186933:                         r6 = r7.t;
 1186934:                         r5 = 'settings.recordingMechanism.keepAwakeOff';
 1186935:                         r6 = r6.bind(r7)(r5);
 1186936:                         r5 = 'Off';
 1186937:                         r4[6] = r5;
 1186938:                         r7 = r1.i18n;
 1186939:                         r6 = r7.t;
 1186940:                         r5 = 'settings.recordingMechanism.keepAwakeOn';
 1186941:                         r6 = r6.bind(r7)(r5);
 1186942:                         r5 = 'On';
 1186943:                         r4[6] = r5;
 1186944:                         r7 = r1.i18n;
 1186945:                         r6 = r7.t;
 1186946:                         r5 = 'settings.recordingMechanism.keepAwakeOnDim';
 1186947:                         r6 = r6.bind(r7)(r5);
 1186948:                         r5 = 'On & Dim';
~~~

### Hit 64: pseudo-source line 1186940

Nearby function markers: setValue (line 1186591); ?anon_0_setValue (line 1186597); ?anon_0_setValue (line 1186603); setValue (line 1186777); setValue (line 1186807); setValue (line 1186835); setValue (line 1186875); setValue (line 1186926)

~~~text
 1186928:                         r3 = r2.setKeepAwake;
 1186929:                         r2 = _closure1_slot5;
 1186930:                         r4 = {};
 1186931:                         r1 = _closure0_slot36;
 1186932:                         r7 = r1.i18n;
 1186933:                         r6 = r7.t;
 1186934:                         r5 = 'settings.recordingMechanism.keepAwakeOff';
 1186935:                         r6 = r6.bind(r7)(r5);
 1186936:                         r5 = 'Off';
 1186937:                         r4[6] = r5;
 1186938:                         r7 = r1.i18n;
 1186939:                         r6 = r7.t;
 1186940:                         r5 = 'settings.recordingMechanism.keepAwakeOn';
 1186941:                         r6 = r6.bind(r7)(r5);
 1186942:                         r5 = 'On';
 1186943:                         r4[6] = r5;
 1186944:                         r7 = r1.i18n;
 1186945:                         r6 = r7.t;
 1186946:                         r5 = 'settings.recordingMechanism.keepAwakeOnDim';
 1186947:                         r6 = r6.bind(r7)(r5);
 1186948:                         r5 = 'On & Dim';
 1186949:                         r4[6] = r5;
 1186950:                         r6 = r1.i18n;
 1186951:                         r5 = r6.t;
 1186952:                         r1 = 'settings.recordingMechanism.keepAwakeOnBlack';
 1186953:                         r5 = r5.bind(r6)(r1);
 1186954:                         r1 = 'On & Black';
~~~

### Hit 65: pseudo-source line 1186946

Nearby function markers: setValue (line 1186591); ?anon_0_setValue (line 1186597); ?anon_0_setValue (line 1186603); setValue (line 1186777); setValue (line 1186807); setValue (line 1186835); setValue (line 1186875); setValue (line 1186926)

~~~text
 1186934:                         r5 = 'settings.recordingMechanism.keepAwakeOff';
 1186935:                         r6 = r6.bind(r7)(r5);
 1186936:                         r5 = 'Off';
 1186937:                         r4[6] = r5;
 1186938:                         r7 = r1.i18n;
 1186939:                         r6 = r7.t;
 1186940:                         r5 = 'settings.recordingMechanism.keepAwakeOn';
 1186941:                         r6 = r6.bind(r7)(r5);
 1186942:                         r5 = 'On';
 1186943:                         r4[6] = r5;
 1186944:                         r7 = r1.i18n;
 1186945:                         r6 = r7.t;
 1186946:                         r5 = 'settings.recordingMechanism.keepAwakeOnDim';
 1186947:                         r6 = r6.bind(r7)(r5);
 1186948:                         r5 = 'On & Dim';
 1186949:                         r4[6] = r5;
 1186950:                         r6 = r1.i18n;
 1186951:                         r5 = r6.t;
 1186952:                         r1 = 'settings.recordingMechanism.keepAwakeOnBlack';
 1186953:                         r5 = r5.bind(r6)(r1);
 1186954:                         r1 = 'On & Black';
 1186955:                         r4[5] = r1;
 1186956:                         r1 = a0;
 1186957:                         r1 = r4[r1];
 1186958:                         r0 = undefined;
 1186959:                         r1 = r3.bind(r0)(r2, r1);
 1186960:                         return r0;
~~~

### Hit 66: pseudo-source line 1186952

Nearby function markers: setValue (line 1186591); ?anon_0_setValue (line 1186597); ?anon_0_setValue (line 1186603); setValue (line 1186777); setValue (line 1186807); setValue (line 1186835); setValue (line 1186875); setValue (line 1186926)

~~~text
 1186940:                         r5 = 'settings.recordingMechanism.keepAwakeOn';
 1186941:                         r6 = r6.bind(r7)(r5);
 1186942:                         r5 = 'On';
 1186943:                         r4[6] = r5;
 1186944:                         r7 = r1.i18n;
 1186945:                         r6 = r7.t;
 1186946:                         r5 = 'settings.recordingMechanism.keepAwakeOnDim';
 1186947:                         r6 = r6.bind(r7)(r5);
 1186948:                         r5 = 'On & Dim';
 1186949:                         r4[6] = r5;
 1186950:                         r6 = r1.i18n;
 1186951:                         r5 = r6.t;
 1186952:                         r1 = 'settings.recordingMechanism.keepAwakeOnBlack';
 1186953:                         r5 = r5.bind(r6)(r1);
 1186954:                         r1 = 'On & Black';
 1186955:                         r4[5] = r1;
 1186956:                         r1 = a0;
 1186957:                         r1 = r4[r1];
 1186958:                         r0 = undefined;
 1186959:                         r1 = r3.bind(r0)(r2, r1);
 1186960:                         return r0;
 1186961:                     };
 1186962:                     r6[4] = r17;
 1186963:                     r6[5] = r11;
 1186964:                     r6[6] = r10;
 1186965:                     r6[7] = r9;
 1186966:                     r6[8] = r8;
~~~

### Hit 67: pseudo-source line 1186988

Nearby function markers: setValue (line 1186591); ?anon_0_setValue (line 1186597); ?anon_0_setValue (line 1186603); setValue (line 1186777); setValue (line 1186807); setValue (line 1186835); setValue (line 1186875); setValue (line 1186926)

~~~text
 1186976:                     r18 = r13.i18n;
 1186977:                     r17 = r18.t;
 1186978:                     r16 = 'settings.recordingMechanism.proximityLockSubtitle';
 1186979:                     r16 = r17.bind(r18)(r16);
 1186980:                     r5[1] = r16;
 1186981:                     r14 = _closure0_slot68;
 1186982:                     r14 = r14.bind(r15)();
 1186983:                     r5[2] = r14;
 1186984:                     r15 = r13.i18n;
 1186985:                     r14 = r15.t;
 1186986:                     if(r0) { _fun18701_ip = 12939; continue _fun18701 }
 1186987: case 12928:
 1186988:                     r0 = 'settings.recordingMechanism.keepAwakeOff';
 1186989:                     r13 = r14.bind(r15)(r0);
 1186990:                     _fun18701_ip = 12948; continue _fun18701;
 1186991: case 12939:
 1186992:                     r0 = 'settings.recordingMechanism.keepAwakeOn';
 1186993:                     r13 = r14.bind(r15)(r0);
 1186994: case 12948:
 1186995:                     r0 = {'children': null};
 1186996:                     r5[3] = r13;
 1186997:                     r12 = function(a0) { // Original name: setValue, environment: r12
 1186998:                         r2 = _closure0_slot26;
 1186999:                         r3 = r2.setProximityLock;
 1187000:                         r2 = _closure1_slot5;
 1187001:                         r4 = _closure0_slot36;
 1187002:                         r6 = r4.i18n;
~~~

### Hit 68: pseudo-source line 1186992

Nearby function markers: ?anon_0_setValue (line 1186597); ?anon_0_setValue (line 1186603); setValue (line 1186777); setValue (line 1186807); setValue (line 1186835); setValue (line 1186875); setValue (line 1186926)

~~~text
 1186980:                     r5[1] = r16;
 1186981:                     r14 = _closure0_slot68;
 1186982:                     r14 = r14.bind(r15)();
 1186983:                     r5[2] = r14;
 1186984:                     r15 = r13.i18n;
 1186985:                     r14 = r15.t;
 1186986:                     if(r0) { _fun18701_ip = 12939; continue _fun18701 }
 1186987: case 12928:
 1186988:                     r0 = 'settings.recordingMechanism.keepAwakeOff';
 1186989:                     r13 = r14.bind(r15)(r0);
 1186990:                     _fun18701_ip = 12948; continue _fun18701;
 1186991: case 12939:
 1186992:                     r0 = 'settings.recordingMechanism.keepAwakeOn';
 1186993:                     r13 = r14.bind(r15)(r0);
 1186994: case 12948:
 1186995:                     r0 = {'children': null};
 1186996:                     r5[3] = r13;
 1186997:                     r12 = function(a0) { // Original name: setValue, environment: r12
 1186998:                         r2 = _closure0_slot26;
 1186999:                         r3 = r2.setProximityLock;
 1187000:                         r2 = _closure1_slot5;
 1187001:                         r4 = _closure0_slot36;
 1187002:                         r6 = r4.i18n;
 1187003:                         r5 = r6.t;
 1187004:                         r4 = 'settings.recordingMechanism.keepAwakeOn';
 1187005:                         r5 = r5.bind(r6)(r4);
 1187006:                         r1 = undefined;
~~~

### Hit 69: pseudo-source line 1186999

Nearby function markers: ?anon_0_setValue (line 1186603); setValue (line 1186777); setValue (line 1186807); setValue (line 1186835); setValue (line 1186875); setValue (line 1186926); setValue (line 1186997)

~~~text
 1186987: case 12928:
 1186988:                     r0 = 'settings.recordingMechanism.keepAwakeOff';
 1186989:                     r13 = r14.bind(r15)(r0);
 1186990:                     _fun18701_ip = 12948; continue _fun18701;
 1186991: case 12939:
 1186992:                     r0 = 'settings.recordingMechanism.keepAwakeOn';
 1186993:                     r13 = r14.bind(r15)(r0);
 1186994: case 12948:
 1186995:                     r0 = {'children': null};
 1186996:                     r5[3] = r13;
 1186997:                     r12 = function(a0) { // Original name: setValue, environment: r12
 1186998:                         r2 = _closure0_slot26;
 1186999:                         r3 = r2.setProximityLock;
 1187000:                         r2 = _closure1_slot5;
 1187001:                         r4 = _closure0_slot36;
 1187002:                         r6 = r4.i18n;
 1187003:                         r5 = r6.t;
 1187004:                         r4 = 'settings.recordingMechanism.keepAwakeOn';
 1187005:                         r5 = r5.bind(r6)(r4);
 1187006:                         r1 = undefined;
 1187007:                         r4 = a0;
 1187008:                         r0 = r4 === r5;
 1187009:                         r2 = r3.bind(r1)(r2, r0);
 1187010:                         return r1;
 1187011:                     };
 1187012:                     r5[4] = r12;
 1187013:                     r5[5] = r11;
~~~

### Hit 70: pseudo-source line 1187004

Nearby function markers: setValue (line 1186777); setValue (line 1186807); setValue (line 1186835); setValue (line 1186875); setValue (line 1186926); setValue (line 1186997)

~~~text
 1186992:                     r0 = 'settings.recordingMechanism.keepAwakeOn';
 1186993:                     r13 = r14.bind(r15)(r0);
 1186994: case 12948:
 1186995:                     r0 = {'children': null};
 1186996:                     r5[3] = r13;
 1186997:                     r12 = function(a0) { // Original name: setValue, environment: r12
 1186998:                         r2 = _closure0_slot26;
 1186999:                         r3 = r2.setProximityLock;
 1187000:                         r2 = _closure1_slot5;
 1187001:                         r4 = _closure0_slot36;
 1187002:                         r6 = r4.i18n;
 1187003:                         r5 = r6.t;
 1187004:                         r4 = 'settings.recordingMechanism.keepAwakeOn';
 1187005:                         r5 = r5.bind(r6)(r4);
 1187006:                         r1 = undefined;
 1187007:                         r4 = a0;
 1187008:                         r0 = r4 === r5;
 1187009:                         r2 = r3.bind(r1)(r2, r0);
 1187010:                         return r1;
 1187011:                     };
 1187012:                     r5[4] = r12;
 1187013:                     r5[5] = r11;
 1187014:                     r5[6] = r10;
 1187015:                     r5[7] = r9;
 1187016:                     r5[8] = r8;
 1187017:                     r5 = r6.bind(r3)(r7, r5);
 1187018:                     r4[5] = r5;
~~~

### Hit 71: pseudo-source line 1348895

Nearby function markers: ?anon_0_ (line 1348864); ?anon_0_ (line 1348868)

~~~text
 1348883:                                     _closure2_slot3 = r4;
 1348884:                                     r7 = _closure2_slot2;
 1348885:                                     r5 = 0;
 1348886:                                     if(!(r5 !== r7)) { _fun37989_ip = 188; continue _fun37989 }
 1348887: case 59:
 1348888:                                     r5 = 1;
 1348889:                                     if(!(r3 !== r5)) { _fun37989_ip = 179; continue _fun37989 }
 1348890: case 66:
 1348891:                                     if(!(r3 !== r4)) { _fun37989_ip = 160; continue _fun37989 }
 1348892: case 70:
 1348893:                                     r5 = _closure2_slot1;
 1348894:                                     r8 = _closure1_slot4;
 1348895:                                     r9 = r8.deactivateKeepAwake;
 1348896:                                     r7 = _closure1_slot19;
 1348897:                                     r8 = undefined;
 1348898:                                     r10 = r9.bind(r8)(r7);
 1348899:                                     r9 = r10.catch;
 1348900:                                     r7 = function() {
 1348901:                                         r0 = undefined;
 1348902:                                         return r0;
 1348903:                                     };
 1348904:                                     r7 = r9.bind(r10)(r7);
 1348905:                                     r9 = _env_r5_slot4;
 1348906:                                     r7 = false;
 1348907:                                     r7 = r9.bind(r8)(r7);
 1348908:                                     r9 = _env_r5_slot5;
 1348909:                                     r7 = null;
~~~

### Hit 72: pseudo-source line 1349059

Nearby function markers: ?anon_0_ (line 1348864); ?anon_0_ (line 1348868); onStats (line 1349016); onServerError (line 1349024); onStopped (line 1349048)

~~~text
 1349047:                         var _closure2_slot2 = r7;
 1349048:                         r5 = function() { // Original name: onStopped, environment: r3
 1349049:                             _fun35657: for(var _fun35657_ip = 0; ; ) switch(_fun35657_ip) {
 1349050: case 0:
 1349051:                                 r2 = _closure0_slot16;
 1349052:                                 r2 = r2.getFileServerStatus;
 1349053:                                 r0 = undefined;
 1349054:                                 r2 = r2.bind(r0)();
 1349055:                                 r2 = r2.running;
 1349056:                                 if(r2) { _fun35657_ip = 96; continue _fun35657 }
 1349057: case 28:
 1349058:                                 r4 = _closure0_slot4;
 1349059:                                 r4 = r4.deactivateKeepAwake;
 1349060:                                 r3 = _closure0_slot19;
 1349061:                                 r5 = r4.bind(r0)(r3);
 1349062:                                 r4 = r5.catch;
 1349063:                                 r3 = function() {
 1349064:                                     r0 = undefined;
 1349065:                                     return r0;
 1349066:                                 };
 1349067:                                 r3 = r4.bind(r5)(r3);
 1349068:                                 r3 = _closure1_slot4;
 1349069:                                 r1 = false;
 1349070:                                 r3 = r3.bind(r0)(r1);
 1349071:                                 r3 = _closure1_slot5;
 1349072:                                 r1 = null;
 1349073:                                 r3 = r3.bind(r0)(r1);
~~~

### Hit 73: pseudo-source line 1349901

Nearby function markers: onPress (line 1349524); startServer (line 1349837); ?anon_0_startServer (line 1349843); ?anon_0_startServer (line 1349848)

~~~text
 1349889:                                     r18 = _closure2_slot1;
 1349890:                                     r18 = _env_r18_slot18;
 1349891:                                     r18 = r18.current;
 1349892:                                     if(!r18) { _fun37992_ip = 156; continue _fun37992 }
 1349893: case 140:
 1349894:                                     r18 = _closure2_slot1;
 1349895:                                     r18 = _env_r18_slot17;
 1349896:                                     r18 = r18.current;
 1349897:                                     if(r18) { _fun37992_ip = 198; continue _fun37992 }
 1349898: case 156:
 1349899:                                     r18 = _closure2_slot1;
 1349900:                                     r19 = _closure1_slot4;
 1349901:                                     r19 = r19.deactivateKeepAwake;
 1349902:                                     r18 = _closure1_slot19;
 1349903:                                     r20 = r19.bind(r15)(r18);
 1349904:                                     r19 = r20.catch;
 1349905:                                     r18 = function() {
 1349906:                                         r0 = undefined;
 1349907:                                         return r0;
 1349908:                                     };
 1349909:                                     r18 = r19.bind(r20)(r18);
 1349910: case 198:
 1349911:                                     _closure2_slot3 = r5;
 1349912:                                     _fun37992_ip = 818; continue _fun37992;
 1349913: case 207:
 1349914:                                     _closure2_slot3 = r17;
 1349915:                                     r18 = _closure2_slot1;
~~~

### Hit 74: pseudo-source line 1350021

Nearby function markers: startServer (line 1349837); ?anon_0_startServer (line 1349843); ?anon_0_startServer (line 1349848)

~~~text
 1350009:                                     r18 = _closure2_slot1;
 1350010:                                     r20 = _closure1_slot5;
 1350011:                                     r19 = _env_r19_slot0;
 1350012:                                     r19 = r20.bind(r15)(r19);
 1350013:                                     r20 = _closure1_slot7;
 1350014:                                     r19 = _closure1_slot21;
 1350015:                                     r19 = r20.bind(r15)(r19);
 1350016:                                     r19 = _closure1_slot4;
 1350017:                                     r19 = r19.bind(r15)(r13);
 1350018:                                     r19 = _closure1_slot17;
 1350019:                                     r19['current'] = r13;
 1350020:                                     r19 = _closure1_slot4;
 1350021:                                     r19 = r19.activateKeepAwakeAsync;
 1350022:                                     r18 = _closure1_slot19;
 1350023:                                     r20 = r19.bind(r15)(r18);
 1350024:                                     r19 = r20.catch;
 1350025:                                     r18 = function() {
 1350026:                                         r0 = undefined;
 1350027:                                         return r0;
 1350028:                                     };
 1350029:                                     r19 = r19.bind(r20)(r18);
 1350030:                                     _closure2_slot4 = r9;
 1350031:                                     r2 = r5;
 1350032:                                     _closure2_slot5 = r5;
 1350033: case 618: // try_end3
 1350034:                                     r18 = {'value': null, 'done': false};
 1350035:                                     r18[0] = r19;
~~~

### Hit 75: pseudo-source line 1361183

Nearby function markers: createDismissEvtParams (line 1360815); createNeutralEvtParams (line 1360835); CloudRecordingUploadScreen (line 1360867); Recordings (line 1360970); getTags (line 1361098); uploadItem (line 1361112); ?anon_2_uploadItem (line 1361118); ?anon_2_uploadItem (line 1361137)

~~~text
 1361171:                             if(!(r5 !== r23)) { _fun35690_ip = 310; continue _fun35690 }
 1361172: case 118:
 1361173:                             if(!(r4 !== r23)) { _fun35690_ip = 270; continue _fun35690 }
 1361174: case 125:
 1361175:                             if(!(r3 !== r5)) { _fun35690_ip = 261; continue _fun35690 }
 1361176: case 132:
 1361177:                             if(!(r3 !== r4)) { _fun35690_ip = 211; continue _fun35690 }
 1361178: case 136:
 1361179:                             _closure1_slot10 = r22;
 1361180:                             r23 = _closure1_slot7;
 1361181:                             r24 = _closure1_slot8;
 1361182:                             r24 = _env_r24_slot3;
 1361183:                             r24 = r24.deactivateKeepAwake;
 1361184:                             r23 = _env_r23_slot7;
 1361185:                             r23 = r24.bind(r16)(r23);
 1361186:                             r23 = _closure1_slot7;
 1361187:                             r24 = _closure1_slot8;
 1361188:                             r23 = _env_r23_slot3;
 1361189:                             r23 = r23.bind(r16)(r10);
 1361190:                             r23 = _env_r24_slot21;
 1361191:                             r23 = r23 - r5;
 1361192:                             _env_r24_slot21 = r23;
 1361193:                             r2 = r7;
 1361194:                             _closure1_slot12 = r7;
 1361195: case 203: // try_end0
 1361196:                             r23 = {'value': undefined, 'done': true};
 1361197:                             return r23;
~~~

### Hit 76: pseudo-source line 1361203

Nearby function markers: createDismissEvtParams (line 1360815); createNeutralEvtParams (line 1360835); CloudRecordingUploadScreen (line 1360867); Recordings (line 1360970); getTags (line 1361098); uploadItem (line 1361112); ?anon_2_uploadItem (line 1361118); ?anon_2_uploadItem (line 1361137)

~~~text
 1361191:                             r23 = r23 - r5;
 1361192:                             _env_r24_slot21 = r23;
 1361193:                             r2 = r7;
 1361194:                             _closure1_slot12 = r7;
 1361195: case 203: // try_end0
 1361196:                             r23 = {'value': undefined, 'done': true};
 1361197:                             return r23;
 1361198: case 211: // try_start_1
 1361199:                             _closure1_slot10 = r22;
 1361200:                             r23 = _closure1_slot7;
 1361201:                             r24 = _closure1_slot8;
 1361202:                             r24 = _env_r24_slot3;
 1361203:                             r24 = r24.deactivateKeepAwake;
 1361204:                             r23 = _env_r23_slot7;
 1361205:                             r23 = r24.bind(r16)(r23);
 1361206:                             r2 = r7;
 1361207:                             _closure1_slot12 = r7;
 1361208: case 249: // try_end1
 1361209:                             r23 = {'value': null, 'done': true};
 1361210:                             r23[0] = r0;
 1361211:                             return r23;
 1361212: case 261: // try_start_2
 1361213:                             r2 = r7;
 1361214:                             _closure1_slot12 = r7;
 1361215:                             throw r0;
 1361216: case 270:
 1361217:                             r24 = _closure1_slot7;
~~~

### Hit 77: pseudo-source line 1361223

Nearby function markers: createNeutralEvtParams (line 1360835); CloudRecordingUploadScreen (line 1360867); Recordings (line 1360970); getTags (line 1361098); uploadItem (line 1361112); ?anon_2_uploadItem (line 1361118); ?anon_2_uploadItem (line 1361137)

~~~text
 1361211:                             return r23;
 1361212: case 261: // try_start_2
 1361213:                             r2 = r7;
 1361214:                             _closure1_slot12 = r7;
 1361215:                             throw r0;
 1361216: case 270:
 1361217:                             r24 = _closure1_slot7;
 1361218:                             r25 = _closure1_slot8;
 1361219:                             r23 = _closure1_slot9;
 1361220:                             r6 = r23;
 1361221:                             _closure1_slot10 = r22;
 1361222:                             r25 = _env_r25_slot3;
 1361223:                             r25 = r25.deactivateKeepAwake;
 1361224:                             r24 = _env_r24_slot7;
 1361225:                             r24 = r25.bind(r16)(r24);
 1361226:                             throw r23;
 1361227: case 310:
 1361228:                             if(!(r3 !== r5)) { _fun35690_ip = 657; continue _fun35690 }
 1361229: case 317:
 1361230:                             if(!(r3 !== r4)) { _fun35690_ip = 638; continue _fun35690 }
 1361231: case 324:
 1361232:                             r23 = _closure1_slot7;
 1361233:                             _env_r23_slot6 = r0;
 1361234:                             r23 = _env_r23_slot6;
 1361235:                             r23 = r23.length;
 1361236:                             if(!(r23 !== r22)) { _fun35690_ip = 536; continue _fun35690 }
 1361237: case 348:
~~~

### Hit 78: pseudo-source line 1361245

Nearby function markers: CloudRecordingUploadScreen (line 1360867); Recordings (line 1360970); getTags (line 1361098); uploadItem (line 1361112); ?anon_2_uploadItem (line 1361118); ?anon_2_uploadItem (line 1361137)

~~~text
 1361233:                             _env_r23_slot6 = r0;
 1361234:                             r23 = _env_r23_slot6;
 1361235:                             r23 = r23.length;
 1361236:                             if(!(r23 !== r22)) { _fun35690_ip = 536; continue _fun35690 }
 1361237: case 348:
 1361238:                             r23 = _closure1_slot7;
 1361239:                             r24 = _closure1_slot8;
 1361240:                             r25 = _env_r23_slot0;
 1361241:                             r25 = r25.path;
 1361242:                             r25 = r9 + r25;
 1361243:                             _env_r23_slot7 = r25;
 1361244:                             r24 = _env_r24_slot3;
 1361245:                             r24 = r24.activateKeepAwakeAsync;
 1361246:                             r23 = _env_r23_slot7;
 1361247:                             r23 = r24.bind(r16)(r23);
 1361248:                             r23 = _closure1_slot7;
 1361249:                             r24 = _closure1_slot8;
 1361250:                             _closure1_slot10 = r5;
 1361251:                             r25 = _env_r24_slot8;
 1361252:                             r29 = r25.uploadFile;
 1361253:                             r26 = _env_r24_slot7;
 1361254:                             r27 = r26.getCustomerId;
 1361255:                             r26 = _env_r23_slot1;
 1361256:                             r35 = r27.bind(r16)(r26);
 1361257:                             r27 = {'createdOn': null, 'tags': null};
 1361258:                             r26 = _env_r23_slot0;
 1361259:                             r26 = r26.date;
~~~

### Hit 79: pseudo-source line 1440056

Nearby function markers: mqttPushData (line 1439661); disconnectMqtt (line 1440037); keepAwakeOn (line 1440056)

~~~text
 1440044:                     r3 = _closure0_slot46;
 1440045:                     r4 = r3.disconnect;
 1440046:                     r3 = _closure0_slot126;
 1440047:                     r0 = undefined;
 1440048:                     r3 = r4.bind(r0)(r3);
 1440049:                     _closure0_slot126 = r1;
 1440050: case 38:
 1440051:                     r1 = undefined;
 1440052:                     return r1;
 1440053:                 }
 1440054:             };
 1440055:             var _closure0_slot131 = r7;
 1440056:             r7 = async function(a0, a1) { // Original name: keepAwakeOn, environment: r6
 1440057:                 r0 = undefined;
 1440058:                 r2 = undefined;
 1440059:                 r2 = arguments;
 1440060:                 r4 = r2;
 1440061:                 r3 = makeAsyncIterator;
 1440062:                 r2 = function* (a0, a1) { // Original name: ?anon_0_keepAwakeOn, environment: r2
 1440063:                     r2 = a0;
 1440064:                     var _closure1_slot0 = r2;
 1440065:                     r2 = a1;
 1440066:                     var _closure1_slot1 = r2;
 1440067:                     r0 = 0;
 1440068:                     var _closure1_slot2 = r0;
 1440069:                     r1 = function* (a0, a1) { // Original name: ?anon_0_keepAwakeOn, environment: r1
 1440070:                         _fun35905: for(var _fun35905_ip = 0; ; ) switch(_fun35905_ip) {
~~~

### Hit 80: pseudo-source line 1440062

Nearby function markers: disconnectMqtt (line 1440037); keepAwakeOn (line 1440056); ?anon_0_keepAwakeOn (line 1440062)

~~~text
 1440050: case 38:
 1440051:                     r1 = undefined;
 1440052:                     return r1;
 1440053:                 }
 1440054:             };
 1440055:             var _closure0_slot131 = r7;
 1440056:             r7 = async function(a0, a1) { // Original name: keepAwakeOn, environment: r6
 1440057:                 r0 = undefined;
 1440058:                 r2 = undefined;
 1440059:                 r2 = arguments;
 1440060:                 r4 = r2;
 1440061:                 r3 = makeAsyncIterator;
 1440062:                 r2 = function* (a0, a1) { // Original name: ?anon_0_keepAwakeOn, environment: r2
 1440063:                     r2 = a0;
 1440064:                     var _closure1_slot0 = r2;
 1440065:                     r2 = a1;
 1440066:                     var _closure1_slot1 = r2;
 1440067:                     r0 = 0;
 1440068:                     var _closure1_slot2 = r0;
 1440069:                     r1 = function* (a0, a1) { // Original name: ?anon_0_keepAwakeOn, environment: r1
 1440070:                         _fun35905: for(var _fun35905_ip = 0; ; ) switch(_fun35905_ip) {
 1440071: case 0:
 1440072:                             r0 = _closure1_slot2;
 1440073:                             r2 = r0;
 1440074:                             r4 = 2;
 1440075:                             if(!(r0 !== r4)) { _fun35905_ip = 259; continue _fun35905 }
 1440076: case 20:
~~~

### Hit 81: pseudo-source line 1440069

Nearby function markers: disconnectMqtt (line 1440037); keepAwakeOn (line 1440056); ?anon_0_keepAwakeOn (line 1440062); ?anon_0_keepAwakeOn (line 1440069)

~~~text
 1440057:                 r0 = undefined;
 1440058:                 r2 = undefined;
 1440059:                 r2 = arguments;
 1440060:                 r4 = r2;
 1440061:                 r3 = makeAsyncIterator;
 1440062:                 r2 = function* (a0, a1) { // Original name: ?anon_0_keepAwakeOn, environment: r2
 1440063:                     r2 = a0;
 1440064:                     var _closure1_slot0 = r2;
 1440065:                     r2 = a1;
 1440066:                     var _closure1_slot1 = r2;
 1440067:                     r0 = 0;
 1440068:                     var _closure1_slot2 = r0;
 1440069:                     r1 = function* (a0, a1) { // Original name: ?anon_0_keepAwakeOn, environment: r1
 1440070:                         _fun35905: for(var _fun35905_ip = 0; ; ) switch(_fun35905_ip) {
 1440071: case 0:
 1440072:                             r0 = _closure1_slot2;
 1440073:                             r2 = r0;
 1440074:                             r4 = 2;
 1440075:                             if(!(r0 !== r4)) { _fun35905_ip = 259; continue _fun35905 }
 1440076: case 20:
 1440077:                             r0 = a1;
 1440078:                             r3 = a0;
 1440079:                             r5 = r2;
 1440080:                             r6 = 3;
 1440081:                             if(!(r5 !== r6)) { _fun35905_ip = 226; continue _fun35905 }
 1440082: case 39: // try_start_0
 1440083:                             r2 = r4;
~~~

### Hit 82: pseudo-source line 1440093

Nearby function markers: disconnectMqtt (line 1440037); keepAwakeOn (line 1440056); ?anon_0_keepAwakeOn (line 1440062); ?anon_0_keepAwakeOn (line 1440069)

~~~text
 1440081:                             if(!(r5 !== r6)) { _fun35905_ip = 226; continue _fun35905 }
 1440082: case 39: // try_start_0
 1440083:                             r2 = r4;
 1440084:                             _closure1_slot2 = r4;
 1440085:                             r5 = 1;
 1440086:                             if(!(r3 !== r5)) { _fun35905_ip = 206; continue _fun35905 }
 1440087: case 56:
 1440088:                             if(!(r3 !== r4)) { _fun35905_ip = 187; continue _fun35905 }
 1440089: case 63:
 1440090:                             r8 = _closure1_slot0;
 1440091:                             r10 = _closure1_slot1;
 1440092:                             r7 = _closure0_slot14;
 1440093:                             r7 = r7.setProximityLock;
 1440094:                             r9 = undefined;
 1440095:                             r7 = r7.bind(r9)(r10);
 1440096:                             _closure0_slot143 = r8;
 1440097:                             r7 = 'Off';
 1440098:                             if(!(r8 !== r7)) { _fun35905_ip = 172; continue _fun35905 }
 1440099: case 103:
 1440100:                             r7 = _closure0_slot9;
 1440101:                             r7 = r7.activateKeepAwakeAsync;
 1440102:                             r7 = r7.bind(r9)();
 1440103:                             r7 = 'On';
 1440104:                             if(!(r8 !== r7)) { _fun35905_ip = 157; continue _fun35905 }
 1440105: case 125:
 1440106:                             r8 = _closure0_slot7;
 1440107:                             r7 = r8.setBrightnessAsync;
~~~

### Hit 83: pseudo-source line 1440101

Nearby function markers: disconnectMqtt (line 1440037); keepAwakeOn (line 1440056); ?anon_0_keepAwakeOn (line 1440062); ?anon_0_keepAwakeOn (line 1440069)

~~~text
 1440089: case 63:
 1440090:                             r8 = _closure1_slot0;
 1440091:                             r10 = _closure1_slot1;
 1440092:                             r7 = _closure0_slot14;
 1440093:                             r7 = r7.setProximityLock;
 1440094:                             r9 = undefined;
 1440095:                             r7 = r7.bind(r9)(r10);
 1440096:                             _closure0_slot143 = r8;
 1440097:                             r7 = 'Off';
 1440098:                             if(!(r8 !== r7)) { _fun35905_ip = 172; continue _fun35905 }
 1440099: case 103:
 1440100:                             r7 = _closure0_slot9;
 1440101:                             r7 = r7.activateKeepAwakeAsync;
 1440102:                             r7 = r7.bind(r9)();
 1440103:                             r7 = 'On';
 1440104:                             if(!(r8 !== r7)) { _fun35905_ip = 157; continue _fun35905 }
 1440105: case 125:
 1440106:                             r8 = _closure0_slot7;
 1440107:                             r7 = r8.setBrightnessAsync;
 1440108:                             r5 = 0;
 1440109:                             r5 = r7.bind(r8)(r5);
 1440110:                             r2 = r6;
 1440111:                             _closure1_slot2 = r6;
 1440112: case 149: // try_end0
 1440113:                             r5 = {'value': undefined, 'done': true};
 1440114:                             return r5;
 1440115: case 157: // try_start_1
~~~

### Hit 84: pseudo-source line 1440172

Nearby function markers: disconnectMqtt (line 1440037); keepAwakeOn (line 1440056); ?anon_0_keepAwakeOn (line 1440062); ?anon_0_keepAwakeOn (line 1440069); keepAwakeOff (line 1440172)

~~~text
 1440160:                             _closure1_slot2 = r0;
 1440161:                             r11 = 'Generator functions may not be called on executing generators';
 1440162:                             r0 = throwTypeError(r12);
 1440163:                         }
 1440164:                     };
 1440165:                     return r1;
 1440166:                 };
 1440167:                 r1 = this;
 1440168:                 r2 = r3.bind(r0)(r2, r1, r4);
 1440169:                 return r2;
 1440170:             };
 1440171:             var _closure0_slot144 = r7;
 1440172:             r7 = function(a0) { // Original name: keepAwakeOff, environment: r6
 1440173:                 _fun21609: for(var _fun21609_ip = 0; ; ) switch(_fun21609_ip) {
 1440174: case 0:
 1440175:                     r3 = _closure0_slot14;
 1440176:                     r3 = r3.setProximityLock;
 1440177:                     r1 = false;
 1440178:                     r0 = undefined;
 1440179:                     r3 = r3.bind(r0)(r1);
 1440180:                     r1 = null;
 1440181:                     _closure0_slot143 = r1;
 1440182:                     r3 = _closure0_slot142;
 1440183:                     if(!r3) { _fun21609_ip = 56; continue _fun21609 }
 1440184: case 35:
 1440185:                     r3 = global;
 1440186:                     r4 = r3.clearTimeout;
~~~

### Hit 85: pseudo-source line 1440176

Nearby function markers: disconnectMqtt (line 1440037); keepAwakeOn (line 1440056); ?anon_0_keepAwakeOn (line 1440062); ?anon_0_keepAwakeOn (line 1440069); keepAwakeOff (line 1440172)

~~~text
 1440164:                     };
 1440165:                     return r1;
 1440166:                 };
 1440167:                 r1 = this;
 1440168:                 r2 = r3.bind(r0)(r2, r1, r4);
 1440169:                 return r2;
 1440170:             };
 1440171:             var _closure0_slot144 = r7;
 1440172:             r7 = function(a0) { // Original name: keepAwakeOff, environment: r6
 1440173:                 _fun21609: for(var _fun21609_ip = 0; ; ) switch(_fun21609_ip) {
 1440174: case 0:
 1440175:                     r3 = _closure0_slot14;
 1440176:                     r3 = r3.setProximityLock;
 1440177:                     r1 = false;
 1440178:                     r0 = undefined;
 1440179:                     r3 = r3.bind(r0)(r1);
 1440180:                     r1 = null;
 1440181:                     _closure0_slot143 = r1;
 1440182:                     r3 = _closure0_slot142;
 1440183:                     if(!r3) { _fun21609_ip = 56; continue _fun21609 }
 1440184: case 35:
 1440185:                     r3 = global;
 1440186:                     r4 = r3.clearTimeout;
 1440187:                     r3 = _closure0_slot142;
 1440188:                     r3 = r4.bind(r0)(r3);
 1440189:                     _closure0_slot142 = r1;
 1440190: case 56:
~~~

### Hit 86: pseudo-source line 1440196

Nearby function markers: disconnectMqtt (line 1440037); keepAwakeOn (line 1440056); ?anon_0_keepAwakeOn (line 1440062); ?anon_0_keepAwakeOn (line 1440069); keepAwakeOff (line 1440172)

~~~text
 1440184: case 35:
 1440185:                     r3 = global;
 1440186:                     r4 = r3.clearTimeout;
 1440187:                     r3 = _closure0_slot142;
 1440188:                     r3 = r4.bind(r0)(r3);
 1440189:                     _closure0_slot142 = r1;
 1440190: case 56:
 1440191:                     r4 = a0;
 1440192:                     r3 = 'Off';
 1440193:                     if(!(r4 !== r3)) { _fun21609_ip = 107; continue _fun21609 }
 1440194: case 67:
 1440195:                     r3 = _closure0_slot9;
 1440196:                     r3 = r3.deactivateKeepAwake;
 1440197:                     r3 = r3.bind(r0)();
 1440198:                     r3 = 'On';
 1440199:                     if(!(r4 !== r3)) { _fun21609_ip = 105; continue _fun21609 }
 1440200: case 89:
 1440201:                     r3 = _closure0_slot7;
 1440202:                     r2 = r3.restoreSystemBrightnessAsync;
 1440203:                     r2 = r2.bind(r3)();
 1440204:                     return r0;
 1440205: case 105:
 1440206:                     return r0;
 1440207: case 107:
 1440208:                     return r0;
 1440209:                 }
 1440210:             };
~~~

### Hit 87: pseudo-source line 1441359

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
 1441347:                             r59 = r59.bind(r60)(r58);
 1441348:                             _closure1_slot23 = r4;
 1441349:                             r2 = r5;
 1441350:                             _closure1_slot24 = r5;
 1441351: case 2027: // try_end10
 1441352:                             r58 = {'value': null, 'done': false};
 1441353:                             r58[0] = r59;
 1441354:                             return r58;
 1441355: case 2039: // try_start_11
 1441356:                             r58 = _closure1_slot19;
 1441357:                             r59 = _closure1_slot20;
 1441358:                             r60 = _env_r59_slot38;
 1441359:                             r61 = r60.getKeepAwake;
 1441360:                             r60 = _env_r58_slot1;
 1441361:                             r60 = r61.bind(r55)(r60);
 1441362:                             _env_r58_slot15 = r60;
 1441363:                             r60 = _env_r59_slot38;
 1441364:                             r61 = r60.getProximityLock;
 1441365:                             r60 = _env_r58_slot1;
 1441366:                             r60 = r61.bind(r55)(r60);
 1441367:                             _env_r58_slot16 = r60;
 1441368:                             r60 = _env_r59_slot38;
 1441369:                             r61 = r60.getActiveStudy;
 1441370:                             r60 = _env_r58_slot1;
 1441371:                             r60 = r61.bind(r55)(r60);
 1441372:                             _env_r58_slot17 = r60;
 1441373:                             r60 = _env_r59_slot38;
~~~

### Hit 88: pseudo-source line 1441364

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
 1441352:                             r58 = {'value': null, 'done': false};
 1441353:                             r58[0] = r59;
 1441354:                             return r58;
 1441355: case 2039: // try_start_11
 1441356:                             r58 = _closure1_slot19;
 1441357:                             r59 = _closure1_slot20;
 1441358:                             r60 = _env_r59_slot38;
 1441359:                             r61 = r60.getKeepAwake;
 1441360:                             r60 = _env_r58_slot1;
 1441361:                             r60 = r61.bind(r55)(r60);
 1441362:                             _env_r58_slot15 = r60;
 1441363:                             r60 = _env_r59_slot38;
 1441364:                             r61 = r60.getProximityLock;
 1441365:                             r60 = _env_r58_slot1;
 1441366:                             r60 = r61.bind(r55)(r60);
 1441367:                             _env_r58_slot16 = r60;
 1441368:                             r60 = _env_r59_slot38;
 1441369:                             r61 = r60.getActiveStudy;
 1441370:                             r60 = _env_r58_slot1;
 1441371:                             r60 = r61.bind(r55)(r60);
 1441372:                             _env_r58_slot17 = r60;
 1441373:                             r60 = _env_r59_slot38;
 1441374:                             r61 = r60.getDecodingEnabled;
 1441375:                             r60 = _env_r58_slot1;
 1441376:                             r60 = r61.bind(r55)(r60);
 1441377:                             _env_r58_slot18 = r60;
 1441378:                             r60 = _env_r59_slot38;
~~~

### Hit 89: pseudo-source line 1444381

Nearby function markers: getStreamHintBar (line 1444186); onPress (line 1444257); onPress (line 1444279); toggleRecordingEnd (line 1444324); ?anon_2_toggleRecordingEnd (line 1444330); ?anon_2_toggleRecordingEnd (line 1444345)

~~~text
 1444369:                             var _closure1_slot1 = r12;
 1444370:                             r8 = _closure1_slot2;
 1444371:                             var _closure1_slot2 = r8;
 1444372:                             r9 = _closure1_slot3;
 1444373:                             r8 = _closure1_slot4;
 1444374:                             var _closure1_slot3 = r8;
 1444375:                             r8 = _closure1_slot5;
 1444376:                             r10 = _closure0_slot38;
 1444377:                             r13 = r10.getWorkflow;
 1444378:                             r11 = undefined;
 1444379:                             r13 = r13.bind(r11)(r12);
 1444380:                             var _closure1_slot4 = r13;
 1444381:                             r13 = r10.getKeepAwake;
 1444382:                             r13 = r13.bind(r11)(r12);
 1444383:                             var _closure1_slot5 = r13;
 1444384:                             r10 = r10.getActiveStudy;
 1444385:                             r10 = r10.bind(r11)(r12);
 1444386:                             var _closure1_slot6 = r10;
 1444387:                             if(!r8) { _fun35911_ip = 205; continue _fun35911 }
 1444388: case 167:
 1444389:                             r8 = null;
 1444390:                             if(!(r10 != r8)) { _fun35911_ip = 205; continue _fun35911 }
 1444391: case 173:
 1444392:                             r8 = _closure0_slot72;
 1444393:                             if(!r8) { _fun35911_ip = 205; continue _fun35911 }
 1444394: case 180:
 1444395:                             r8 = _closure0_slot18;
~~~

### Hit 90: pseudo-source line 1447222

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
 1447210:                     r0 = r0.bind(r49)(r27);
 1447211:                     _closure1_slot34 = r0;
 1447212:                     r0 = _closure0_slot21;
 1447213:                     r0 = r0.useSharedValue;
 1447214:                     r59 = r0.bind(r4)(r25);
 1447215:                     _closure1_slot35 = r59;
 1447216:                     r0 = r3.getImageQuality;
 1447217:                     r63 = r0.bind(r4)(r2);
 1447218:                     _closure1_slot36 = r63;
 1447219:                     r0 = r3.getActiveStudy;
 1447220:                     r48 = r0.bind(r4)(r2);
 1447221:                     _closure1_slot37 = r48;
 1447222:                     r0 = r3.getKeepAwake;
 1447223:                     r0 = r0.bind(r4)(r2);
 1447224:                     _closure1_slot38 = r0;
 1447225:                     r0 = r3.getSensorEnabled;
 1447226:                     r7 = 'Microphone';
 1447227:                     r0 = r0.bind(r4)(r2, r7);
 1447228:                     if(!r0) { _fun21628_ip = 1960; continue _fun21628 }
 1447229: case 1940:
 1447230:                     r5 = r3.getSensorSpeed;
 1447231:                     r7 = r5.bind(r4)(r2, r7);
 1447232:                     r5 = 'disable';
 1447233:                     r0 = r7 !== r5;
 1447234: case 1960:
 1447235:                     _closure1_slot39 = r0;
 1447236:                     r0 = r3.getRulesEnabled;
~~~

### Hit 91: pseudo-source line 1451173

Nearby function markers: keyExtractor (line 1450892); renderItem (line 1450898); setSensorEnabled (line 1450969); onPress (line 1451158); onPress (line 1451171)

~~~text
 1451161:                                     };
 1451162:                                     r15[1] = r10;
 1451163:                                     r10 = new Array(2);
 1451164:                                     r10[0] = r15;
 1451165:                                     r15 = {'text': null, 'onPress': null};
 1451166:                                     r18 = r16.i18n;
 1451167:                                     r17 = r18.t;
 1451168:                                     r16 = 'logger.keepAwakeYes';
 1451169:                                     r16 = r17.bind(r18)(r16);
 1451170:                                     r15[0] = r16;
 1451171:                                     r16 = function() { // Original name: onPress, environment: r4
 1451172:                                         r1 = _closure0_slot38;
 1451173:                                         r3 = r1.setKeepAwake;
 1451174:                                         r2 = _closure1_slot24;
 1451175:                                         r1 = 'On & Dim';
 1451176:                                         r0 = undefined;
 1451177:                                         r1 = r3.bind(r0)(r2, r1);
 1451178:                                         return r0;
 1451179:                                     };
 1451180:                                     r15[1] = r16;
 1451181:                                     r10[1] = r15;
 1451182:                                     r10 = r13.bind(r14)(r12, r11, r10);
 1451183: case 427:
 1451184:                                     return r1;
 1451185: case 429:
 1451186:                                     r10 = _closure0_slot51;
 1451187:                                     r14 = r10.subscriptionNag;
~~~

### Hit 92: pseudo-source line 1534289

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
 1534277:                             return r2;
 1534278:                         }
 1534279:                     };
 1534280:                     r16 = r21.bind(r22)(r16);
 1534281:                     if(r13) { _fun22651_ip = 980; continue _fun22651 }
 1534282: case 977:
 1534283:                     r13 = r17;
 1534284: case 980:
 1534285:                     if(r13) { _fun22651_ip = 986; continue _fun22651 }
 1534286: case 983:
 1534287:                     r13 = r16;
 1534288: case 986:
 1534289:                     r14 = r14.getKeepAwake;
 1534290:                     r15 = r14.bind(r5)(r15);
 1534291:                     r14 = 'Off';
 1534292:                     r9 = r15 === r14;
 1534293:                     r7 = !r13;
 1534294:                     if(!r13) { _fun22651_ip = 1014; continue _fun22651 }
 1534295: case 1011:
 1534296:                     r7 = !r9;
 1534297: case 1014:
 1534298:                     r16 = r23.i18n;
 1534299:                     r15 = r16.t;
 1534300:                     if(r9) { _fun22651_ip = 1038; continue _fun22651 }
 1534301: case 1027:
 1534302:                     r14 = 'healthCheck.keepAwakeStatusEnabled';
 1534303:                     r32 = r15.bind(r16)(r14);
~~~

### Hit 93: pseudo-source line 1534623

Nearby function markers: handleRequestLocation (line 1534369); ?anon_0_handleRequestLocation (line 1534375); ?anon_0_handleRequestLocation (line 1534379); onButtonPress (line 1534621)

~~~text
 1534611:                     r33 = 'healthCheck.keepAwakeDescription';
 1534612:                     r33 = r34.bind(r35)(r33);
 1534613:                     r18[1] = r33;
 1534614:                     r18[2] = r32;
 1534615:                     r18[3] = r7;
 1534616:                     r34 = r23.i18n;
 1534617:                     r33 = r34.t;
 1534618:                     r32 = 'healthCheck.enableButton';
 1534619:                     r32 = r33.bind(r34)(r32);
 1534620:                     r18[5] = r32;
 1534621:                     r31 = function() { // Original name: onButtonPress, environment: r31
 1534622:                         r2 = _closure0_slot8;
 1534623:                         r4 = r2.setKeepAwake;
 1534624:                         r3 = _closure1_slot0;
 1534625:                         r2 = 'On & Dim';
 1534626:                         r0 = undefined;
 1534627:                         r2 = r4.bind(r0)(r3, r2);
 1534628:                         r1 = _closure1_slot6;
 1534629:                         r1 = r1.bind(r0)();
 1534630:                         return r0;
 1534631:                     };
 1534632:                     r18[7] = r31;
 1534633:                     r18[8] = r24;
 1534634:                     r18 = r19.bind(r5)(r22, r18);
 1534635:                     r16[2] = r18;
 1534636:                     r19 = r21.jsx;
 1534637:                     r18 = {'title': null, 'description': null, 'statusText': null, 'isHealthy': null, 'iconName': 'flash', 'buttonText': null, 'buttonIcon': 'cog', 'onButtonPress': null, 'accentColor': null};
~~~

## Live Activity/platform capability references

Determine whether the UI preference maps to a meaningful Android local operation or is an iOS-only presentation setting.

Matched source lines: **38**

### Hit 1: pseudo-source line 565291

Nearby function markers: useCalendars (line 564971); get (line 565099); get (line 565137); addLocaleListener (line 565144); addCalendarListener (line 565153); removeSubscription (line 565163); get (line 565197); get (line 565207)

~~~text
  565279:         r2['PERSIAN'] = r4;
  565280:         r4 = 'roc';
  565281:         r2['ROC'] = r4;
  565282:         var _closure0_slot1 = r2;
  565283:         r1 = undefined;
  565284:         return r1;
  565285:     };
  565286:     r3 = r8.bind(r2)(r3, r7, r6);
  565287:     r8 = r0.__d;
  565288:     r7 = 1550;
  565289:     r6 = new Array(0);
  565290:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
  565291:         r2 = {'screenTitle': null, 'quickActions': null, 'common': null, 'license': null, 'validation': null, 'api': null, 'stories': null, 'addStory': null, 'storyTemplate': null, 'storyWizard': null, 'createStory': null, 'cloudUpload': null, 'appIconScreen': null, 'storyDetails': null, 'recordings': null, 'about': null, 'sensorSettings': null, 'plotsScreen': null, 'logger': null, 'settings': null, 'settingsSections': null, 'exportFormats': null, 'detailsScreen': null, 'addStudy': null, 'joinStudy': null, 'sandbox': null, 'citations': null, 'studyDetail': null, 'exportScreen': null, 'tagsScreen': null, 'studiesScreen': null, 'sensors': null, 'stateAlerts': null, 'deepLinks': null, 'cloudScreen': null, 'backupsScreen': null, 'healthCheck': null, 'skills': null, 'fileServer': null, 'liveActivity': null, 'stream': null, 'emojiPicker': null};
  565292:         r1 = {'logger': 'Logger', 'recordings': 'Recordings', 'studies': 'Studies', 'stories': 'Stories', 'about': 'About', 'settings': 'Settings', 'viewSensor': 'View Sensor', 'details': 'Details', 'settingsPreview': 'Settings Preview', 'questionnaire': 'Questionnaire', 'whatsNew': "What's New", 'healthCheck': 'Health Check', 'plot': 'Plot', 'tags': 'Tags', 'subscribe': 'Subscribe', 'appIcon': 'App Icon', 'export': 'Export', 'addStudy': 'Add Study', 'studyDetail': 'Study Detail', 'aggregationSettings': 'Aggregation Settings', 'parquetSettings': 'Parquet Settings', 'joinStudy': 'Join Study', 'allSettings': 'All Settings', 'mapSelector': 'Map Selector', 'console': 'Console', 'cloud': 'Cloud', 'cloudRecording': 'Cloud Recording', 'cloudRecordingUpload': 'Cloud Recording Upload', 'storyDetails': 'Story Details', 'addStory': 'Add Story', 'createStory': 'Create Story', 'storyTemplate': 'Story Template', 'storyTemplateDetails': 'Story Template Details', 'storyWizard': 'Story Wizard', 'infoEditor': 'Info Editor', 'update': 'Update', 'createStudy': 'Create Study', 'rulesEditor': 'Rules Edito
  565293:         r2[0] = r1;
  565294:         r1 = {'toggleRecording': 'Toggle Recording', 'toggleRecordingSubtitle': 'Start or End Recording', 'joinStudy': 'Join Study', 'joinStudySubtitle': 'With Code or QR Code', 'dontDeleteMe': "Wait! Don't Delete Me!", 'problemsHelp': 'Problems? We Can Help!', 'hereToHelp': "We're Here to Help"};
  565295:         r2[1] = r1;
  565296:         r1 = {'saveAsImage': 'Save as Image', 'cancel': 'Cancel', 'ok': 'OK', 'delete': 'Delete', 'done': 'Done', 'tags': 'Tags', 'export': 'Export', 'select': 'Select', 'selectAll': 'All', 'add': 'Add', 'later': 'Later', 'continue': 'Continue', 'continueToApp': 'Continue to App', 'openSettings': 'Open Settings', 'upgrade': 'Upgrade', 'error': 'Error', 'success': 'Success', 'discard': 'Discard', 'upload': 'Upload'};
  565297:         r2[2] = r1;
  565298:         r1 = {'activated': 'License Activated', 'activatedMessage': 'Your license has been activated'};
  565299:         r2[3] = r1;
  565300:         r1 = {'requiredField': 'This field is required and cannot be empty.'};
  565301:         r2[4] = r1;
  565302:         r1 = {'noInternet': 'You are not connected to the internet.', 'genericError': 'There was an error. Please try again later.', 'uploadError': 'There was an error during upload: %{error}'};
  565303:         r2[5] = r1;
  565304:         r1 = {'storiesTab': 'Stories', 'recordingsTab': 'Recordings', 'create': 'Create', 'upload': 'Upload', 'connectToInternet': 'Connect to the Internet', 'noConnectionSubtitle': 'Unable to load stories and recordings without a connection.', 'whatAreStories': 'What are Stories?', 'whatBullet1': 'Dashboard visualisations of recordings', 'whatBullet2': 'Hosted on the web for easy sharing', 'whatBullet3': 'Data processing with minimal coding', 'tellStoriesWithData': 'Tell Stories with Data', 'tellStoriesSubtitle': 'Create data-driven stories with your recordings and share them on the web.', 'foundStories': 'Found %{count} %{noun} you own. Create more from scratch, duplicate an existing Story or start from a template.', 'storyNounSingular': 'Story', 'storyNounPlural': 'Stories', 'learnTo': 'Learn to:', 'uploadRecordings': 'Upload Recordings', 'uploadRecordingsSubtitle': 'Upload recordings to Sensor Logger Cloud to be used in Stories.', 'uploaded': 'Uploaded %{date}', 'recorded': 'Recorded %{date}'};
  565305:         r2[6] = r1;
~~~

### Hit 2: pseudo-source line 565341

Nearby function markers: useCalendars (line 564971); get (line 565099); get (line 565137); addLocaleListener (line 565144); addCalendarListener (line 565153); removeSubscription (line 565163); get (line 565197); get (line 565207)

~~~text
  565329:         r2[17] = r1;
  565330:         r1 = {'startRecording': 'Start Recording', 'end': 'End', 'endRecording': 'End Recording', 'paused': 'Paused', 'seconds': 'seconds', 'note': 'Note:', 'httpPush': 'HTTP Push', 'httpPushDataDropped': 'HTTP Push: Data Dropped', 'skipWriting': 'Stream Only, No Local Recording', 'mqtt': 'MQTT', 'mqttPush': 'MQTT Push', 'mqttPushDataDropped': 'MQTT Push: Data Dropped', 'pushInterruptionNotificationBody': 'Data is not getting through. Check your connection and server.', 'mqttSubscribe': 'MQTT Subscribe', 'meshtasticPush': 'Meshtastic Push', 'meshtasticPushLastSent': 'Meshtastic Push (Last Sent %{time})', 'coordinatesCloaked': 'Coordinates Cloaked', 'checkpointEnabledHour': 'Checkpoint Enabled Every Hour', 'checkpointEnabledHours': 'Checkpoint Enabled Every %{value} Hours', 'checkpointEnabledSchedule': 'Checkpoint Enabled: %{value}', 'ntpEnabled': 'NTP Enabled', 'locationPrewarming': 'Location Pre-Warming (Waiting)', 'locationPrewarmingAccuracy': 'Location Pre-Warming (±%{accuracy} m)', 'oneRuleEnabled': '1 Rule Enabled', 'nRulesEnabled': '%{count} Rules Enabled', 'endRecordingConfirm
  565331:         r3 = {'studyActive': 'Study Active', 'studyActiveMessage': 'Participating in "%{studyName}". Settings are prescribed. Tap for more.', 'studySettingsLocked': 'The configuration here is prescribed by the investigator. Leave the Study to change these.', 'exporting': 'Exporting Recording...', 'uploading': 'Uploading Recording: %{progress}%', 'keepAppOpen': 'Keep the app open until the upload is complete.'};
  565332:         r1[93] = r3;
  565333:         r3 = {'inertialSensors': 'Inertial Sensors', 'nonInertialSensors': 'Non-inertial Sensors', 'vision': 'Vision', 'watch': 'Watch', 'otherSensors': 'Other Sensors', 'deviceProperties': 'Device Properties', 'bluetoothBeacons': 'Bluetooth Beacons'};
  565334:         r1[94] = r3;
  565335:         r2[18] = r1;
  565336:         r1 = {'language': 'Language', 'troubleshooting': 'For troubleshooting, tap to visit tszheichoi.com/sensorloggerhelp', 'resetToDefaults': 'Reset to Defaults', 'restoreSettingsTitle': 'Restore Settings to Defaults', 'restoreSettingsMessage': 'Are you sure you want to restore all settings to their defaults? This will not affect any data you have collected.', 'restore': 'Restore', 'sendPhotos': 'Send Images', 'sendPhotosSubtitle': 'Include images in the payload when Camera enabled. Images encoded in base64 string of the JPEG bytes. Video mode not supported.', 'streamDescription': 'During recording, data is streamed to Sensor Logger Cloud, where you can watch it live in Mission Control and download it as hourly zip files, during and after the recording.', 'streamEnableSubtitle': 'Each recording gets a private link to its Stream. Anyone with the link can see it, and it counts towards your cloud storage.', 'streamSendImagesSubtitle': 'Include images in the Stream when Camera is enabled. Video mode not supported.', 'manageStreamsDescription': "Open a recording's details to view, shar
  565337:         r3 = {'enable': 'Enable Stream', 'storageExplanation': 'Stored Streams count towards your cloud storage.', 'tipAccess': 'Watch live online in Mission Control. Download hourly files or access everything with an API.', 'tipPrivacy': 'Streams are private, but anyone with the link can view them, both during and after. Reset the link to revoke access.', 'tipStorage': 'If your cloud storage fills up, streaming stops but your recording continues.', 'tipConnection': 'If the connection drops, a few minutes of data is buffered and sent when it returns. The local copy is always complete.', 'learnMore': 'Learn More About Streams'};
  565338:         r1[12] = r3;
  565339:         r3 = {'recordingMechanism': 'Recording Mechanism', 'recordingWorkflow': 'Recording Workflow', 'timestamps': 'Timestamps', 'clock': 'Clock', 'microphone': 'Microphone', 'location': 'Location', 'bluetooth': 'Bluetooth', 'customDecoders': 'Custom Decoders', 'additionalData': 'Additional Data', 'camera': 'Camera', 'watch': 'Apple Watch', 'checkpoint': 'Checkpoint', 'standardisation': 'Standardisation', 'httpPush': 'HTTP Push', 'mqttPublishing': 'MQTT Publishing', 'mqttSubscription': 'MQTT Subscription', 'pushInterruptions': 'Interruptions', 'meshtastic': 'Meshtastic', 'samplingFrequencies': 'Sampling Frequencies', 'samplingReference': 'Sampling Reference', 'sensorSections': 'Sensor Sections', 'annotationPresets': 'Annotation Presets', 'exportShareRestore': 'Export, Share & Restore', 'deviceSettings': 'Device Settings', 'language': 'Language', 'manageStreams': 'Manage Streams', 'streamTips': 'Stream Tips', 'audioIndicator': 'Audio Indicator'};
  565340:         r1[16] = r3;
  565341:         r3 = {'confirmBeforeEnding': 'Confirm Before Ending', 'confirmBeforeEndingSubtitle': 'Displays a dialogue when tapping the "End Recording" button to prevent accidental inputs.', 'smartName': 'Smart Name', 'smartNameSubtitle': 'Automatically name recordings based on location, if the Location sensor is enabled.', 'keepAwake': 'Keep Awake', 'keepAwakeSubtitle': 'Keeps the screen on and prevents the device from locking. Useful for Camera and Bluetooth recordings which may not work in the background.', 'keepAwakeOff': 'Off', 'keepAwakeOn': 'On', 'keepAwakeOnDim': 'On & Dim', 'keepAwakeOnBlack': 'On & Black', 'proximityLock': 'Proximity Lock', 'proximityLockSubtitle': 'Turns the screen off, even if Keep Awake is on, during recording when the proximity sensor is triggered. Avoid accidental inputs and save battery when the phone is in pocket. Otherwise behaves as if the screen is on.', 'inlinePreview': 'Inline Preview', 'inlinePreviewSubtitle': 'Display live sensor data during recording. May impact performance on resource-constrained devices.', 'liveActivity': 'Live Activity', 'liveA
  565342:         r1[17] = r3;
  565343:         r3 = {'workflow': 'Workflow', 'workflowSubtitle': "In classic mode, data is saved in the background for management and exporting when a recording ends. In integrated mode, you'll be prompted to rename and export. Data is always saved regardless. Recordings ended on the watch app always follow the classic workflow.", 'workflowClassic': 'Classic', 'workflowIntegrated': 'Integrated', 'cacheNames': 'Cache Names', 'cacheNamesSubtitle': 'When a recording is named in the Integrated workflow, cache the name and location so that future recordings made within ~100m default to it.', 'cannotChangeInStudy': 'You cannot change workflow settings whilst in a Study.'};
  565344:         r1[18] = r3;
  565345:         r3 = {'humanReadable': 'Human Readable', 'humanReadableSubtitle': 'Epoch nanosecond and seconds elapsed are always logged. Additionally log timestamps in human readable format.', 'humanReadableSubscription': 'You need a paid subscription to enable human readable timestamps. Alternatively, you can parse the epoch timestamps in post-processing yourself.', 'timestampFormat': 'Timestamp Format', 'timestampFormatSubtitle': 'Whether the timestamp column should be in local time or UTC.'};
  565346:         r1[19] = r3;
  565347:         r3 = {'infoText': 'Choose how timestamps are generated for measurements.', 'deviceClockSubtitle': 'Use the device clock for timestamps. May drift over time or vary between devices.', 'networkTimeProtocolSubtitle': 'Synchronise timestamps to a Network Time Protocol (NTP) server. Useful for aligning measurements across devices.', 'ntpSubscription': 'You need a paid subscription to enable NTP Time synchronisation.'};
  565348:         r1[20] = r3;
  565349:         r3 = {'checkpoint': 'Enable Checkpoint', 'checkpointSubtitle': 'Recordings will be automatically chunked at the specified interval, with no interruption.', 'interval': 'Interval', 'hour': '1 hour', 'hours': '{{value}} hours', 'backupCallout': 'Use together with Backup to chunk and upload long recordings automatically, with no manual steps.', 'mode': 'Timing', 'modeRelative': 'Relative', 'modeTimeOfDay': 'Time of Day', 'modeSubtitle': "In Relative, the interval counts from the moment the recording starts. In Time of Day, the interval counts from midnight in this device's local time.", 'scheduleDay': 'At Midnight', 'scheduleHalfDay': 'At Midnight and Noon', 'scheduleHour': 'On the Hour', 'scheduleEvery': 'Every {{value}} Hours Starting at Midnight'};
  565350:         r1[21] = r3;
  565351:         r3 = {'startStopTone': 'Start & Stop Tone', 'startStopToneSubtitle': 'Plays a chime when recording starts and stops.', 'previewStart': 'Recording Start', 'previewStop': 'Recording End', 'intervalTone': 'Interval Reminder', 'intervalToneSubtitle': 'Plays a periodic tone during recording as a reminder. May interfere with the Microphone sensor.', 'toneType': 'Tone Type', 'preview': 'Preview Tone', 'sec': '{{value}}s', 'min': '{{value}}m', 'custom': 'Custom', 'change': 'Change', 'everySeconds': 'Every {{value}} seconds', 'everyMinutes': 'Every {{value}} minutes', 'intervalPromptTitle': 'Interval (seconds)', 'intervalPromptMessage': 'Enter an interval between 1 and 86,400 seconds (24 hours).', 'invalidInterval': 'Invalid Interval', 'invalidIntervalMessage': 'Please enter a whole number between 1 and 86,400.'};
  565352:         r1[22] = r3;
  565353:         r3 = {'uncalibratedValues': 'Uncalibrated Values', 'uncalibratedValuesSubtitle': 'Choose which accelerometer, gyroscope and magnetometer streams are saved. Uncalibrated logs raw values for low-level post-processing or custom fusion. Other sensors and fused streams like orientation and gravity are unaffected.', 'calibratedOnly': 'Calibrated Only', 'both': 'Both', 'uncalibratedOnly': 'Uncalibrated Only', 'uncalibratedOnlyWarning': 'Calibrated streams are not saved. Most tools expect these files.', 'uncalibratedUnavailableWarning': 'This device has no uncalibrated accelerometer, so no accelerometer data will be recorded at all. Choose Both or Calibrated Only.', 'additionalLocationData': 'Additional Location Data', 'additionalLocationDataSubtitle': 'By default, only fused location is logged. Log additional measurements from GPS-only and from network-only.', 'learnMoreLocation': 'Learn More About Location Data', 'additionalOrientationData': 'Additional Orientation Data', 'additionalOrientationDataSubtitle': 'When enabled, the following orientation sensors are recorded:', 'learnMor
  565354:         r1[23] = r3;
  565355:         r3 = {'highRateMotion': 'High-Rate Wrist Motion', 'highRateMotionSubtitle': 'Latest Apple Watch models only. Higher-rate wrist motion and even higher-rate uncalibrated data. Larger files and more battery use.', 'learnMoreHighRateMotion': 'Learn More About High-Rate Wrist Motion'};
~~~

### Hit 3: pseudo-source line 565574

Nearby function markers: get (line 565197); get (line 565207)

~~~text
  565562:         r1[1] = r3;
  565563:         r2[41] = r1;
  565564:         r1 = a4;
  565565:         r1['exports'] = r2;
  565566:         r0 = undefined;
  565567:         return r0;
  565568:     };
  565569:     r3 = r8.bind(r2)(r3, r7, r6);
  565570:     r8 = r0.__d;
  565571:     r7 = 1551;
  565572:     r6 = new Array(0);
  565573:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
  565574:         r2 = {'screenTitle': null, 'quickActions': null, 'common': null, 'license': null, 'validation': null, 'api': null, 'stories': null, 'addStory': null, 'storyTemplate': null, 'storyWizard': null, 'createStory': null, 'cloudUpload': null, 'appIconScreen': null, 'storyDetails': null, 'recordings': null, 'about': null, 'sensorSettings': null, 'logger': null, 'settings': null, 'settingsSections': null, 'exportFormats': null, 'detailsScreen': null, 'addStudy': null, 'joinStudy': null, 'sandbox': null, 'citations': null, 'studyDetail': null, 'exportScreen': null, 'tagsScreen': null, 'studiesScreen': null, 'sensors': null, 'stateAlerts': null, 'plotsScreen': null, 'deepLinks': null, 'cloudScreen': null, 'backupsScreen': null, 'healthCheck': null, 'skills': null, 'fileServer': null, 'liveActivity': null, 'stream': null, 'emojiPicker': null};
  565575:         r1 = {'logger': 'Registrador', 'recordings': 'Registros', 'studies': 'Estudios', 'stories': 'Historias', 'about': 'Acerca de', 'settings': 'Ajustes', 'viewSensor': 'Ver Sensor', 'details': 'Detalles', 'settingsPreview': 'Vista de Ajustes', 'questionnaire': 'Cuestionario', 'whatsNew': 'Novedades', 'plot': 'Gráfico', 'tags': 'Etiquetas', 'subscribe': 'Suscribirse', 'appIcon': 'Icono de App', 'export': 'Exportar', 'addStudy': 'Agregar Estudio', 'studyDetail': 'Detalle del Estudio', 'aggregationSettings': 'Configuración de Agregación', 'parquetSettings': 'Configuración de Parquet', 'joinStudy': 'Unirse a Estudio', 'allSettings': 'Todos los Ajustes', 'mapSelector': 'Selector de Mapa', 'console': 'Consola', 'cloud': 'Nube', 'cloudRecording': 'Grabación en la nube', 'cloudRecordingUpload': 'Subida a Nube', 'storyDetails': 'Detalles de Historia', 'addStory': 'Agregar Historia', 'createStory': 'Crear Historia', 'storyTemplate': 'Plantilla de Historia', 'storyTemplateDetails': 'Detalles de Plantilla', 'storyWizard': 'Asistente de Historia', 'infoEditor': 'Editor de Información', 'updat
  565576:         r2[0] = r1;
  565577:         r1 = {'toggleRecording': 'Alternar Grabación', 'toggleRecordingSubtitle': 'Iniciar o Finalizar', 'joinStudy': 'Unirse a Estudio', 'joinStudySubtitle': 'Con Código o QR', 'dontDeleteMe': '¡Espera! ¡No me borres!', 'problemsHelp': '¿Problemas? ¡Ayudamos!', 'hereToHelp': 'Estamos para Ayudar'};
  565578:         r2[1] = r1;
  565579:         r1 = {'saveAsImage': 'Guardar como imagen', 'cancel': 'Cancelar', 'ok': 'OK', 'delete': 'Eliminar', 'done': 'Hecho', 'tags': 'Etiquetas', 'export': 'Exportar', 'select': 'Seleccionar', 'selectAll': 'Todo', 'add': 'Agregar', 'later': 'Más tarde', 'continue': 'Continuar', 'continueToApp': 'Continuar a la app', 'openSettings': 'Abrir Ajustes', 'upgrade': 'Actualizar', 'error': 'Error', 'discard': 'Descartar', 'upload': 'Subir', 'success': 'Éxito'};
  565580:         r2[2] = r1;
  565581:         r1 = {'activated': 'Licencia activada', 'activatedMessage': 'Tu licencia ha sido activada'};
  565582:         r2[3] = r1;
  565583:         r1 = {'requiredField': 'Este campo es obligatorio y no puede estar vacío.'};
  565584:         r2[4] = r1;
  565585:         r1 = {'noInternet': 'No estás conectado a Internet.', 'genericError': 'Ocurrió un error. Por favor, inténtalo de nuevo más tarde.', 'uploadError': 'Hubo un error durante la carga: %{error}'};
  565586:         r2[5] = r1;
  565587:         r1 = {'storiesTab': 'Historias', 'recordingsTab': 'Registros', 'create': 'Crear', 'upload': 'Subir', 'connectToInternet': 'Conectar a Internet', 'noConnectionSubtitle': 'No se pueden cargar historias y grabaciones sin conexión.', 'whatAreStories': '¿Qué son las Historias?', 'whatBullet1': 'Visualiza grabaciones como gráficos', 'whatBullet2': 'Comparte fácilmente desde la web', 'whatBullet3': 'Procesa datos con mínima programación', 'tellStoriesWithData': 'Cuenta Historias con Datos', 'tellStoriesSubtitle': 'Crea historias basadas en datos con tus grabaciones y compártelas en la web.', 'foundStories': 'Se encontraron %{count} %{noun} que posees. Crea más desde cero, duplica una existente o comienza con una plantilla.', 'storyNounSingular': 'Historia', 'storyNounPlural': 'Historias', 'learnTo': 'Aprende a:', 'uploadRecordings': 'Subir Grabaciones', 'uploadRecordingsSubtitle': 'Sube grabaciones a Sensor Logger Cloud para usarlas en Historias.', 'uploaded': 'Subida %{date}', 'recorded': 'Grabada %{date}'};
  565588:         r2[6] = r1;
~~~

### Hit 4: pseudo-source line 565622

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
  565610:         r2[16] = r1;
  565611:         r1 = {'startRecording': 'Iniciar Grabación', 'end': 'Fin', 'endRecording': 'Fin grabación', 'paused': 'Pausado', 'seconds': 'segundos', 'note': 'Nota:', 'httpPush': 'HTTP Push', 'httpPushDataDropped': 'HTTP Push: Datos descartados', 'skipWriting': 'Solo Transmitir, Sin Grabación Local', 'mqtt': 'MQTT', 'mqttPush': 'MQTT Push', 'mqttPushDataDropped': 'MQTT Push: Datos descartados', 'pushInterruptionNotificationBody': 'Los datos no están llegando. Revisa tu conexión y tu servidor.', 'mqttSubscribe': 'MQTT Subscribe', 'meshtasticPush': 'Meshtastic Push', 'meshtasticPushLastSent': 'Meshtastic Push (último envío %{time})', 'coordinatesCloaked': 'Coordenadas ocultas', 'checkpointEnabledHour': 'Checkpoint activado cada hora', 'checkpointEnabledHours': 'Checkpoint activado cada %{value} horas', 'checkpointEnabledSchedule': 'Checkpoint activado: %{value}', 'ntpEnabled': 'NTP activado', 'locationPrewarming': 'Precalentamiento de Location (Esperando)', 'locationPrewarmingAccuracy': 'Precalentamiento de Location (±%{accuracy} m)', 'oneRuleEnabled': '1 regla activada', 'nRulesEnabled': '%
  565612:         r3 = {'studyActive': 'Estudio activo', 'studyActiveMessage': 'Participando en "%{studyName}". La configuración está prescrita. Toca para más.', 'studySettingsLocked': 'La configuración aquí está prescrita por el investigador. Abandona el estudio para cambiarla.', 'exporting': 'Exportando grabación...', 'uploading': 'Subiendo grabación: %{progress}%', 'keepAppOpen': 'Mantén la aplicación abierta hasta que se complete la carga.'};
  565613:         r1[93] = r3;
  565614:         r3 = {'inertialSensors': 'Sensores inerciales', 'nonInertialSensors': 'Sensores no inerciales', 'vision': 'Visión', 'watch': 'Reloj', 'otherSensors': 'Otros sensores', 'deviceProperties': 'Propiedades del dispositivo', 'bluetoothBeacons': 'Balizas Bluetooth'};
  565615:         r1[94] = r3;
  565616:         r2[17] = r1;
  565617:         r1 = {'language': 'Idioma', 'troubleshooting': 'Para solucionar problemas, toca para visitar tszheichoi.com/sensorloggerhelp', 'resetToDefaults': 'Restablecer', 'restoreSettingsTitle': 'Restaurar ajustes predeterminados', 'restoreSettingsMessage': '¿Está seguro de que desea restaurar todos los ajustes a sus valores predeterminados? Los datos recopilados no se verán afectados.', 'restore': 'Restaurar', 'sendPhotos': 'Enviar imágenes', 'sendPhotosSubtitle': 'Incluir imágenes en los datos cuando la cámara está activada. Imágenes codificadas en cadena base64 de los bytes JPEG. El modo de vídeo no es compatible.', 'streamDescription': 'Durante la grabación, los datos se transmiten a Sensor Logger Cloud, donde puedes verlos en directo en Mission Control y descargarlos como archivos zip por horas, durante y después de la grabación.', 'streamEnableSubtitle': 'Cada grabación recibe un enlace privado a su Stream. Cualquiera con el enlace puede verlo, y cuenta para tu almacenamiento en la nube.', 'streamSendImagesSubtitle': 'Incluye imágenes en el Stream cuando la cámara está activada. 
  565618:         r3 = {'enable': 'Activar Stream', 'storageExplanation': 'Los Streams guardados cuentan para tu almacenamiento en la nube.', 'tipAccess': 'Mira en directo en línea en Mission Control. Descarga los archivos por hora o accede a todo con una API.', 'tipPrivacy': 'Los Streams son privados, pero cualquiera con el enlace puede verlos, durante y después. Restablece el enlace para revocar el acceso.', 'tipStorage': 'Si tu almacenamiento en la nube se llena, la transmisión se detiene, pero tu grabación continúa.', 'tipConnection': 'Si se pierde la conexión, se guardan unos minutos de datos y se envían cuando vuelve. La copia local siempre está completa.', 'learnMore': 'Más información sobre Streams'};
  565619:         r1[12] = r3;
  565620:         r3 = {'recordingMechanism': 'Mecanismo de Grabación', 'recordingWorkflow': 'Flujo de Grabación', 'timestamps': 'Tiempo', 'clock': 'Reloj', 'microphone': 'Micrófono', 'location': 'Ubicación', 'bluetooth': 'Bluetooth', 'customDecoders': 'Decodificadores personalizados', 'additionalData': 'Datos Adicionales', 'camera': 'Cámara', 'watch': 'Apple Watch', 'checkpoint': 'Checkpoint', 'standardisation': 'Estandarización', 'httpPush': 'Envío HTTP', 'mqttPublishing': 'Publicación MQTT', 'mqttSubscription': 'Suscripción MQTT', 'pushInterruptions': 'Interrupciones', 'meshtastic': 'Meshtastic', 'samplingFrequencies': 'Frec. de Muestreo', 'samplingReference': 'Ref. de Muestreo', 'sensorSections': 'Sensores', 'annotationPresets': 'Anotaciones', 'exportShareRestore': 'Exportar y Restaurar', 'deviceSettings': 'Dispositivo', 'language': 'Idioma', 'manageStreams': 'Gestionar Streams', 'streamTips': 'Consejos de Stream', 'audioIndicator': 'Indicador de Audio'};
  565621:         r1[16] = r3;
  565622:         r3 = {'confirmBeforeEnding': 'Confirmar Antes', 'confirmBeforeEndingSubtitle': 'Muestra un diálogo al tocar "Finalizar" para evitar entradas accidentales.', 'smartName': 'Nombre Inteligente', 'smartNameSubtitle': 'Nombra grabaciones automáticamente según ubicación si el sensor está activo.', 'keepAwake': 'Mantener Activo', 'keepAwakeSubtitle': 'Mantiene la pantalla encendida. Útil para cámara y Bluetooth que pueden no funcionar en segundo plano.', 'keepAwakeOff': 'Apagado', 'keepAwakeOn': 'Encendido', 'keepAwakeOnDim': 'Encendido y Atenuado', 'keepAwakeOnBlack': 'Encendido y Negro', 'proximityLock': 'Bloqueo por Proximidad', 'proximityLockSubtitle': 'Apaga la pantalla durante grabación cuando se activa el sensor de proximidad. Evita entradas accidentales.', 'inlinePreview': 'Vista en Vivo', 'inlinePreviewSubtitle': 'Muestra datos en tiempo real. Puede afectar rendimiento en dispositivos limitados.', 'liveActivity': 'Actividad en vivo', 'liveActivitySubtitle': 'Muestra el temporizador de grabación en la pantalla de bloqueo y la Dynamic Island, con botones para anotar o detener
  565623:         r1[17] = r3;
  565624:         r3 = {'workflow': 'Flujo de Trabajo', 'workflowSubtitle': 'En modo clásico, datos se guardan en segundo plano. En modo integrado, se te pedirá renombrar y exportar. Los datos siempre se guardan.', 'workflowClassic': 'Clásico', 'workflowIntegrated': 'Integrado', 'cacheNames': 'Guardar Nombres', 'cacheNamesSubtitle': 'Guarda el nombre y ubicación en modo integrado para futuras grabaciones en ~100m.', 'cannotChangeInStudy': 'No puedes cambiar la configuración del flujo de trabajo mientras estás en un estudio.'};
  565625:         r1[18] = r3;
  565626:         r3 = {'humanReadable': 'Legible', 'humanReadableSubtitle': 'Los nanosegundos de época y los segundos transcurridos siempre se registran. Registrar además marcas de tiempo en formato legible.', 'humanReadableSubscription': 'Necesita una suscripción de pago para habilitar las marcas de tiempo legibles. Alternativamente, puede analizar las marcas de tiempo de época en el posprocesamiento por su cuenta.', 'timestampFormat': 'Formato de marca de tiempo', 'timestampFormatSubtitle': 'Si la columna de marca de tiempo debe estar en hora local o UTC.'};
  565627:         r1[19] = r3;
  565628:         r3 = {'infoText': 'Elija cómo se generan las marcas de tiempo para las mediciones.', 'deviceClockSubtitle': 'Usar el reloj del dispositivo para las marcas de tiempo. Puede desviarse con el tiempo o variar entre dispositivos.', 'networkTimeProtocolSubtitle': 'Sincronizar las marcas de tiempo con un servidor Network Time Protocol (NTP). Útil para alinear mediciones entre dispositivos.', 'ntpSubscription': 'Necesita una suscripción de pago para habilitar la sincronización de tiempo NTP.'};
  565629:         r1[20] = r3;
  565630:         r3 = {'checkpoint': 'Activar Checkpoint', 'checkpointSubtitle': 'Las grabaciones se dividirán automáticamente en el intervalo especificado, sin interrupción.', 'interval': 'Intervalo', 'hour': '1 hora', 'hours': '{{value}} horas', 'backupCallout': 'Úsalo junto con Respaldo para dividir y subir grabaciones largas automáticamente, sin pasos manuales.', 'mode': 'Momento', 'modeRelative': 'Relativo', 'modeTimeOfDay': 'Hora del día', 'modeSubtitle': 'En Relativo, el intervalo se cuenta desde que empieza la grabación. En Hora del día, el intervalo se cuenta desde la medianoche en la hora local de este dispositivo.', 'scheduleDay': 'a medianoche', 'scheduleHalfDay': 'a medianoche y al mediodía', 'scheduleHour': 'cada hora en punto', 'scheduleEvery': 'cada {{value}} horas a partir de la medianoche'};
  565631:         r1[21] = r3;
  565632:         r3 = {'startStopTone': 'Tono de Inicio y Parada', 'startStopToneSubtitle': 'Reproduce un sonido cuando la grabación comienza y se detiene.', 'previewStart': 'Inicio de Grabación', 'previewStop': 'Fin de Grabación', 'intervalTone': 'Recordatorio de Intervalo', 'intervalToneSubtitle': 'Reproduce un tono periódico durante la grabación como recordatorio. Puede interferir con el sensor de micrófono.', 'toneType': 'Tipo de Tono', 'preview': 'Vista Previa del Tono', 'sec': '{{value}}s', 'min': '{{value}}m', 'custom': 'Personalizado', 'change': 'Cambiar', 'everySeconds': 'Cada {{value}} segundos', 'everyMinutes': 'Cada {{value}} minutos', 'intervalPromptTitle': 'Intervalo (segundos)', 'intervalPromptMessage': 'Ingrese un intervalo entre 1 y 86.400 segundos (24 horas).', 'invalidInterval': 'Intervalo Inválido', 'invalidIntervalMessage': 'Ingrese un número entero entre 1 y 86.400.'};
  565633:         r1[22] = r3;
  565634:         r3 = {'uncalibratedValues': 'Valores Sin Calibrar', 'uncalibratedValuesSubtitle': 'Elige qué flujos del acelerómetro, giroscopio y magnetómetro se guardan. Sin Calibrar registra valores brutos para post-procesamiento de bajo nivel o fusión personalizada. Los demás sensores y los flujos fusionados como orientación y gravedad no se ven afectados.', 'calibratedOnly': 'Solo Calibrado', 'both': 'Ambos', 'uncalibratedOnly': 'Solo Sin Calibrar', 'uncalibratedOnlyWarning': 'Los flujos calibrados no se guardan. La mayoría de las herramientas esperan estos archivos.', 'uncalibratedUnavailableWarning': 'Este dispositivo no tiene acelerómetro sin calibrar, por lo que no se registrará ningún dato de acelerómetro. Elige Ambos o Solo Calibrado.', 'additionalLocationData': 'Datos Adicionales de Ubicación', 'additionalLocationDataSubtitle': 'Por defecto, solo se registra ubicación fusionada. Registra mediciones adicionales de GPS y red.', 'learnMoreLocation': 'Más Sobre Datos de Ubicación', 'additionalOrientationData': 'Datos Adicionales de Orientación', 'additionalOrientationDataSubtitle': '
  565635:         r1[23] = r3;
  565636:         r3 = {'highRateMotion': 'Movimiento de la Muñeca de Alta Frecuencia', 'highRateMotionSubtitle': 'Solo en los modelos más recientes de Apple Watch. Movimiento de la muñeca a mayor frecuencia y datos sin calibrar a una frecuencia aún mayor. Archivos más grandes y mayor consumo de batería.', 'learnMoreHighRateMotion': 'Más Sobre Movimiento de la Muñeca de Alta Frecuencia'};
~~~

### Hit 5: pseudo-source line 565857

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
  565845:         r1[1] = r3;
  565846:         r2[41] = r1;
  565847:         r1 = a4;
  565848:         r1['exports'] = r2;
  565849:         r0 = undefined;
  565850:         return r0;
  565851:     };
  565852:     r3 = r8.bind(r2)(r3, r7, r6);
  565853:     r8 = r0.__d;
  565854:     r7 = 1552;
  565855:     r6 = new Array(0);
  565856:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
  565857:         r2 = {'screenTitle': null, 'quickActions': null, 'common': null, 'license': null, 'validation': null, 'api': null, 'stories': null, 'addStory': null, 'storyTemplate': null, 'storyWizard': null, 'createStory': null, 'cloudUpload': null, 'appIconScreen': null, 'storyDetails': null, 'recordings': null, 'about': null, 'sensorSettings': null, 'plotsScreen': null, 'logger': null, 'settings': null, 'settingsSections': null, 'exportFormats': null, 'detailsScreen': null, 'addStudy': null, 'joinStudy': null, 'sandbox': null, 'citations': null, 'studyDetail': null, 'exportScreen': null, 'tagsScreen': null, 'studiesScreen': null, 'sensors': null, 'stateAlerts': null, 'deepLinks': null, 'cloudScreen': null, 'backupsScreen': null, 'healthCheck': null, 'skills': null, 'fileServer': null, 'liveActivity': null, 'stream': null, 'emojiPicker': null};
  565858:         r1 = {'logger': '记录器', 'recordings': '数据记录', 'studies': '研究', 'stories': '故事', 'about': '关于', 'settings': '设置', 'viewSensor': '查看传感器', 'details': '详情', 'settingsPreview': '设置预览', 'questionnaire': '问卷', 'whatsNew': '新功能', 'plot': '图表', 'tags': '标签', 'subscribe': '订阅', 'appIcon': '应用图标', 'export': '导出', 'addStudy': '添加研究', 'studyDetail': '研究详情', 'aggregationSettings': '聚合设置', 'parquetSettings': 'Parquet设置', 'joinStudy': '加入研究', 'allSettings': '所有设置', 'mapSelector': '地图选择器', 'console': '控制台', 'cloud': '云', 'cloudRecording': '云端记录', 'cloudRecordingUpload': '上传到云', 'storyDetails': '故事详情', 'addStory': '添加故事', 'createStory': '创建故事', 'storyTemplate': '故事模板', 'storyTemplateDetails': '模板详情', 'storyWizard': '故事向导', 'infoEditor': '信息编辑器', 'update': '更新', 'createStudy': '创建研究', 'rulesEditor': '规则编辑器', 'rulesGallery': '规则库', 'rulesHelp': '规则帮助', 'rulesSettings': '规则设置', 'ruleTrigger': '规则触发器', 'notificationEditor': '通知编辑器', 'healthCheck': '健康检查', 'fileServer': '文件服务器', 'skills': 'AI 与 MCP', 'citations': '引用'};
  565859:         r2[0] = r1;
  565860:         r1 = {'toggleRecording': '切换记录', 'toggleRecordingSubtitle': '开始或结束记录', 'joinStudy': '加入研究', 'joinStudySubtitle': '使用代码或二维码', 'dontDeleteMe': '等等！别删我！', 'problemsHelp': '有问题？我们能帮忙！', 'hereToHelp': '我们随时提供帮助'};
  565861:         r2[1] = r1;
  565862:         r1 = {'saveAsImage': '保存为图片', 'cancel': '取消', 'ok': '确定', 'delete': '删除', 'done': '完成', 'tags': '标签', 'export': '导出', 'select': '选择', 'selectAll': '全选', 'add': '添加', 'later': '稍后', 'continue': '继续', 'continueToApp': '继续前往 App', 'openSettings': '打开设置', 'upgrade': '升级', 'error': '错误', 'discard': '放弃', 'upload': '上传', 'success': '成功'};
  565863:         r2[2] = r1;
  565864:         r1 = {'activated': '许可证已激活', 'activatedMessage': '您的许可证已激活'};
  565865:         r2[3] = r1;
  565866:         r1 = {'requiredField': '此字段为必填项，不能为空。'};
  565867:         r2[4] = r1;
  565868:         r1 = {'noInternet': '您未连接到互联网。', 'genericError': '发生错误。请稍后再试。', 'uploadError': '上传过程中发生错误：%{error}'};
  565869:         r2[5] = r1;
  565870:         r1 = {'storiesTab': '故事', 'recordingsTab': '数据记录', 'create': '新增', 'upload': '上传', 'connectToInternet': '连接到互联网', 'noConnectionSubtitle': '没有网络连接无法加载故事和数据记录。', 'whatAreStories': '什么是故事？', 'whatBullet1': '将数据记录以图表方式呈现', 'whatBullet2': '通过网页轻松分享', 'whatBullet3': '几乎不需要写代码即可处理数据', 'tellStoriesWithData': '用数据讲述故事', 'tellStoriesSubtitle': '使用您的数据记录创建数据驱动的故事，并在网络上分享。', 'foundStories': '找到您拥有的 %{count} 个%{noun}。从头创建、复制现有故事或从模板开始。', 'storyNounSingular': '故事', 'storyNounPlural': '故事', 'learnTo': '学习：', 'uploadRecordings': '上传数据记录', 'uploadRecordingsSubtitle': '将数据记录上传到 Sensor Logger Cloud 以在故事中使用。', 'uploaded': '已上传 %{date}', 'recorded': '已记录 %{date}'};
  565871:         r2[6] = r1;
~~~

### Hit 6: pseudo-source line 565907

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
  565895:         r2[17] = r1;
  565896:         r1 = {'startRecording': '开始记录', 'end': '结束', 'endRecording': '结束记录', 'paused': '已暂停', 'seconds': '秒', 'note': '注意：', 'httpPush': 'HTTP 推送', 'httpPushDataDropped': 'HTTP 推送：数据已丢弃', 'skipWriting': '仅串流，不在本地保存记录', 'mqtt': 'MQTT', 'mqttPush': 'MQTT 推送', 'mqttPushDataDropped': 'MQTT 推送：数据已丢弃', 'pushInterruptionNotificationBody': '数据未能送达。请检查你的网络连接和服务器。', 'mqttSubscribe': 'MQTT 订阅', 'meshtasticPush': 'Meshtastic 推送', 'meshtasticPushLastSent': 'Meshtastic 推送（上次发送 %{time}）', 'coordinatesCloaked': '坐标已隐藏', 'checkpointEnabledHour': '检查点已启用（每小时）', 'checkpointEnabledHours': '检查点已启用（每%{value}小时）', 'checkpointEnabledSchedule': '检查点已启用（%{value}触发）', 'ntpEnabled': 'NTP 已启用', 'locationPrewarming': 'Location 预热（等待中）', 'locationPrewarmingAccuracy': 'Location 预热 (±%{accuracy} m)', 'oneRuleEnabled': '1 条规则已启用', 'nRulesEnabled': '%{count} 条规则已启用', 'endRecordingConfirm': '确定要结束此记录吗？', 'continueRecording': '继续记录', 'recordingTapToWake': '记录中（点击唤醒）', 'endNow': '立即结束', 'renameRecording': '重新命名数据记录', 'saveAndExport': '保存并导出', 'annotations': '注释', 'annotationPanelHint': '点击预设以记录带有时间戳的注释，或输入自定义注释。', 'annot
  565897:         r3 = {'studyActive': '研究活动中', 'studyActiveMessage': '参与“%{studyName}”。设置已规定。点击了解更多。', 'studySettingsLocked': '此处的配置由研究者指定。退出研究以更改这些设置。', 'exporting': '正在导出记录...', 'uploading': '正在上传记录：%{progress}%', 'keepAppOpen': '保持应用程序打开，直到上传完成。'};
  565898:         r1[93] = r3;
  565899:         r3 = {'inertialSensors': '惯性传感器', 'nonInertialSensors': '非惯性传感器', 'vision': '视觉', 'watch': '手表', 'otherSensors': '其他传感器', 'deviceProperties': '设备属性', 'bluetoothBeacons': '蓝牙设备'};
  565900:         r1[94] = r3;
  565901:         r2[18] = r1;
  565902:         r1 = {'language': '语言', 'troubleshooting': '如需故障排除，点击访问 tszheichoi.com/sensorloggerhelp', 'resetToDefaults': '重置为预设值', 'restoreSettingsTitle': '恢复默认设置', 'restoreSettingsMessage': '确定要将所有设置恢复为默认值吗？已收集的数据不会受到影响。', 'restore': '恢复', 'sendPhotos': '发送图像', 'sendPhotosSubtitle': '启用相机时将图像包含在数据中。图像以 JPEG 字节的 base64 字符串编码。不支持录像模式。', 'streamDescription': '数据记录期间，数据会传输到 Sensor Logger Cloud，您可以在 Mission Control 中实时观看，并在记录期间和结束后以每小时的 zip 文件下载。', 'streamEnableSubtitle': '每条数据记录都会获得一个指向其 Stream 的私密链接。任何拥有该链接的人都可以查看，并且会计入您的云存储空间。', 'streamSendImagesSubtitle': '启用相机时，在 Stream 中包含图像。不支持视频模式。', 'manageStreamsDescription': '打开数据记录详情即可查看、分享或删除其 Stream。如需查看您的所有 Stream（包括已从本设备删除的数据记录的 Stream），请在 Sensor Logger Cloud 中验证一个邮箱，然后使用该邮箱访问 sensorlogger.app/account。', 'stream': null, 'skipWritingTitle': '不保存到本地', 'skipWritingSubtitle': '不将数据保存到设备以节省空间，仅串流至服务器。若传输失败，数据将会丢失。', 'paid': '付费', 'sectionTitle': null, 'recordingMechanism': null, 'workflow': null, 'timestamps': null, 'clock': null, 'checkpoint': null, 'audioIndicator': null, 'additionalData': null, 'watch': null, 'camera': null, 'microphone': null,
  565903:         r3 = {'enable': '启用 Stream', 'storageExplanation': '已存储的 Stream 会计入您的云存储空间。', 'tipAccess': '在 Mission Control 在线实时观看。下载每小时的文件，或通过 API 访问所有数据。', 'tipPrivacy': 'Stream 是私密的，但任何拥有链接的人都可以在记录期间和之后查看。重置链接即可撤销访问权限。', 'tipStorage': '如果云存储空间已满，流式传输会停止，但您的数据记录会继续。', 'tipConnection': '如果连接中断，几分钟的数据会先缓存，待连接恢复后发送。本地副本始终是完整的。', 'learnMore': '了解有关 Streams 的更多信息'};
  565904:         r1[12] = r3;
  565905:         r3 = {'recordingMechanism': '记录机制', 'recordingWorkflow': '记录工作流', 'timestamps': '时间戳', 'clock': '时钟', 'microphone': '麦克风', 'location': '位置', 'bluetooth': '蓝牙', 'customDecoders': '自定义解码器', 'additionalData': '附加数据', 'camera': '相机', 'watch': 'Apple Watch', 'checkpoint': '检查点', 'standardisation': '标准化', 'httpPush': 'HTTP推送', 'mqttPublishing': 'MQTT发布', 'mqttSubscription': 'MQTT订阅', 'pushInterruptions': '中断', 'meshtastic': 'Meshtastic', 'samplingFrequencies': '采样频率', 'samplingReference': '采样参考', 'sensorSections': '传感器部分', 'annotationPresets': '注释预设', 'exportShareRestore': '导出、分享和恢复', 'deviceSettings': '设备设置', 'language': '语言', 'manageStreams': '管理 Stream', 'streamTips': 'Stream 提示', 'audioIndicator': '音频指示器'};
  565906:         r1[16] = r3;
  565907:         r3 = {'confirmBeforeEnding': '结束前确认', 'confirmBeforeEndingSubtitle': '点击"结束记录"按钮时显示对话框，防止意外操作。', 'smartName': '智能命名', 'smartNameSubtitle': '如果启用位置传感器，根据位置自动命名数据记录。', 'keepAwake': '屏幕常亮', 'keepAwakeSubtitle': '保持屏幕开启，防止设备锁定。对于可能无法在后台工作的相机和蓝牙数据记录很有用。', 'keepAwakeOff': '关闭', 'keepAwakeOn': '开启', 'keepAwakeOnDim': '开启并调暗', 'keepAwakeOnBlack': '开启并全黑', 'proximityLock': '接近锁定', 'proximityLockSubtitle': '记录期间触发接近传感器时关闭屏幕，即使保持唤醒已启用。避免意外操作并节省电量。', 'inlinePreview': '实时预览', 'inlinePreviewSubtitle': '记录期间显示实时传感器数据。可能影响资源有限设备的性能。', 'liveActivity': '实时活动', 'liveActivitySubtitle': '在锁定屏幕和灵动岛显示记录计时器，并提供注释或停止按钮。按钮会打开 App。', 'inlinePreviewHistory': '预览历史', 'inlinePreviewHistorySubtitle': '控制内联预览中显示的数据量。较长的历史记录可能会降低性能。', 'inlinePreviewHistory50': '短', 'inlinePreviewHistory100': '中', 'inlinePreviewHistory200': '长', 'startRecordingOnBoot': '启动时开始记录', 'startRecordingOnBootSubtitle': '设备启动时开始记录。适用于长期数据收集。', 'extraPermissionRequired': '需要额外权限', 'extraPermissionMessage': '要启动时开始记录，必须授予"显示在顶部"权限。请在下一个屏幕上授予权限。'};
  565908:         r1[17] = r3;
  565909:         r3 = {'workflow': '工作流', 'workflowSubtitle': '经典模式下，数据在后台保存。集成模式下，将提示重新命名和导出。数据始终会保存。', 'workflowClassic': '经典', 'workflowIntegrated': '集成', 'cacheNames': '缓存名称', 'cacheNamesSubtitle': '在集成工作流中命名数据记录时，缓存名称和位置，以便在约100米内的未来数据记录预设使用它。', 'cannotChangeInStudy': '在研究中时无法更改工作流设置。'};
  565910:         r1[18] = r3;
  565911:         r3 = {'humanReadable': '易读格式', 'humanReadableSubtitle': '纪元时间（纳秒）和经过秒数始终会被记录。额外以易读格式记录时间戳。', 'humanReadableSubscription': '您需要付费订阅才能启用易读时间戳。或者，您可以自行在后处理中解析纪元时间戳。', 'timestampFormat': '时间戳格式', 'timestampFormatSubtitle': '时间戳列应使用本地时间还是 UTC。'};
  565912:         r1[19] = r3;
  565913:         r3 = {'infoText': '选择如何为测量生成时间戳。', 'deviceClockSubtitle': '使用设备时钟生成时间戳。可能随时间漂移或因设备而异。', 'networkTimeProtocolSubtitle': '将时间戳同步到 Network Time Protocol (NTP) 服务器。适用于跨设备对齐测量。', 'ntpSubscription': '您需要付费订阅才能启用 NTP 时间同步。'};
  565914:         r1[20] = r3;
  565915:         r3 = {'checkpoint': '启用检查点', 'checkpointSubtitle': '记录将按指定间隔自动分段，不会中断。', 'interval': '间隔', 'hour': '1小时', 'hours': '{{value}}小时', 'backupCallout': '与备份一起使用，可自动分段并上传长时间记录，无需手动操作。', 'mode': '时机', 'modeRelative': '相对', 'modeTimeOfDay': '每日时刻', 'modeSubtitle': '在相对模式下，间隔从记录开始的时刻起算。在每日时刻模式下，间隔从本设备本地时间的午夜起算。', 'scheduleDay': '在午夜', 'scheduleHalfDay': '在午夜和正午', 'scheduleHour': '在每个整点', 'scheduleEvery': '从午夜起每{{value}}小时'};
  565916:         r1[21] = r3;
  565917:         r3 = {'startStopTone': '开始与停止提示音', 'startStopToneSubtitle': '录制开始和停止时播放提示音。', 'previewStart': '录制开始', 'previewStop': '录制结束', 'intervalTone': '间隔提醒', 'intervalToneSubtitle': '录制期间定期播放提示音作为提醒。可能会干扰麦克风传感器。', 'toneType': '提示音类型', 'preview': '预览提示音', 'sec': '{{value}}秒', 'min': '{{value}}分', 'custom': '自定义', 'change': '更改', 'everySeconds': '每 {{value}} 秒', 'everyMinutes': '每 {{value}} 分钟', 'intervalPromptTitle': '间隔（秒）', 'intervalPromptMessage': '请输入 1 到 86,400 秒（24 小时）之间的间隔。', 'invalidInterval': '无效的间隔', 'invalidIntervalMessage': '请输入 1 到 86,400 之间的整数。'};
  565918:         r1[22] = r3;
  565919:         r3 = {'uncalibratedValues': '未校准值', 'uncalibratedValuesSubtitle': '选择保存加速度计、陀螺仪和磁力计的哪些数据流。未校准记录原始值，适用于底层后处理或自定义融合。其他传感器以及方向、重力等融合数据流不受影响。', 'calibratedOnly': '仅已校准', 'both': '两者', 'uncalibratedOnly': '仅未校准', 'uncalibratedOnlyWarning': '已校准数据流将不会保存。大多数工具需要这些文件。', 'uncalibratedUnavailableWarning': '此设备没有未校准的加速度计，因此不会记录任何加速度计数据。请选择两者或仅已校准。', 'additionalLocationData': '额外位置数据', 'additionalLocationDataSubtitle': '预设情况下，仅记录融合位置。记录来自仅GPS和仅网络的额外测量。', 'learnMoreLocation': '了解更多位置数据', 'additionalOrientationData': '额外方向数据', 'additionalOrientationDataSubtitle': '启用后，将记录以下方向传感器：', 'learnMoreOrientation': '了解更多方向数据'};
  565920:         r1[23] = r3;
  565921:         r3 = {'highRateMotion': '高频率手腕动作', 'highRateMotionSubtitle': '仅限最新的 Apple Watch 机型。以更高频率记录手腕动作，未校准数据的频率更高。文件更大，耗电量也会增加。', 'learnMoreHighRateMotion': '了解更多高频率手腕动作'};
~~~

### Hit 7: pseudo-source line 566140

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
  566128:         r1[1] = r3;
  566129:         r2[41] = r1;
  566130:         r1 = a4;
  566131:         r1['exports'] = r2;
  566132:         r0 = undefined;
  566133:         return r0;
  566134:     };
  566135:     r3 = r8.bind(r2)(r3, r7, r6);
  566136:     r8 = r0.__d;
  566137:     r7 = 1553;
  566138:     r6 = new Array(0);
  566139:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
  566140:         r2 = {'screenTitle': null, 'quickActions': null, 'common': null, 'license': null, 'validation': null, 'api': null, 'stories': null, 'addStory': null, 'storyTemplate': null, 'storyWizard': null, 'createStory': null, 'cloudUpload': null, 'appIconScreen': null, 'storyDetails': null, 'recordings': null, 'about': null, 'sensorSettings': null, 'plotsScreen': null, 'logger': null, 'settings': null, 'settingsSections': null, 'exportFormats': null, 'detailsScreen': null, 'addStudy': null, 'joinStudy': null, 'sandbox': null, 'citations': null, 'studyDetail': null, 'exportScreen': null, 'tagsScreen': null, 'studiesScreen': null, 'sensors': null, 'stateAlerts': null, 'deepLinks': null, 'cloudScreen': null, 'backupsScreen': null, 'healthCheck': null, 'skills': null, 'fileServer': null, 'liveActivity': null, 'stream': null, 'emojiPicker': null};
  566141:         r1 = {'logger': '記錄器', 'recordings': '數據記錄', 'studies': '研究', 'stories': '故事', 'about': '關於', 'settings': '設定', 'viewSensor': '查看感測器', 'details': '詳情', 'settingsPreview': '設定預覽', 'questionnaire': '問卷', 'whatsNew': '新功能', 'plot': '圖表', 'tags': '標籤', 'subscribe': '訂閱', 'appIcon': '應用圖標', 'export': '匯出', 'addStudy': '新增研究', 'studyDetail': '研究詳情', 'aggregationSettings': '設定彙整', 'parquetSettings': 'Parquet設定', 'joinStudy': '加入研究', 'allSettings': '所有設定', 'mapSelector': '選擇地圖', 'console': '主控台', 'cloud': '雲端', 'cloudRecording': '雲端記錄', 'cloudRecordingUpload': '上傳雲端', 'storyDetails': '故事詳情', 'addStory': '新增故事', 'createStory': '建立故事', 'storyTemplate': '故事範本', 'storyTemplateDetails': '範本詳情', 'storyWizard': '故事嚮導', 'infoEditor': '編輯資訊', 'update': '更新', 'createStudy': '建立研究', 'rulesEditor': '編輯規則', 'rulesGallery': '規則庫', 'rulesHelp': '有關規則的幫助', 'rulesSettings': '設定規則', 'ruleTrigger': '規則觸發器', 'notificationEditor': '通知編輯器', 'healthCheck': '健康檢查', 'fileServer': '檔案伺服器', 'skills': 'AI 與 MCP', 'citations': '引用'};
  566142:         r2[0] = r1;
  566143:         r1 = {'toggleRecording': '切換記錄', 'toggleRecordingSubtitle': '開始或結束記錄', 'joinStudy': '加入研究', 'joinStudySubtitle': '使用代碼或二維碼', 'dontDeleteMe': '等等！別刪我！', 'problemsHelp': '有問題？我們能幫忙！', 'hereToHelp': '我們隨時提供幫助'};
  566144:         r2[1] = r1;
  566145:         r1 = {'saveAsImage': '儲存為圖片', 'cancel': '取消', 'ok': '確定', 'delete': '刪除', 'done': '完成', 'tags': '標籤', 'export': '匯出', 'select': '選擇', 'selectAll': '全選', 'add': '新增', 'later': '稍後', 'continue': '繼續', 'continueToApp': '繼續前往 App', 'openSettings': '打開設定', 'upgrade': '升級', 'error': '錯誤', 'discard': '放棄', 'upload': '上傳', 'success': '成功'};
  566146:         r2[2] = r1;
  566147:         r1 = {'activated': '許可證已啟動', 'activatedMessage': '您的許可證已啟動'};
  566148:         r2[3] = r1;
  566149:         r1 = {'requiredField': '此欄必需填寫，不能留空'};
  566150:         r2[4] = r1;
  566151:         r1 = {'noInternet': '您未連接到網際網絡。', 'genericError': '發生錯誤。請稍後再試。', 'uploadError': '上傳過程中發生錯誤：%{error}'};
  566152:         r2[5] = r1;
  566153:         r1 = {'storiesTab': '故事', 'recordingsTab': '數據記錄', 'create': '新增', 'upload': '上傳', 'connectToInternet': '連接到網際網絡', 'noConnectionSubtitle': '沒有網絡連線無法載入故事和數據記錄。', 'whatAreStories': '什麼是故事？', 'whatBullet1': '將數據記錄以圖表方式呈現', 'whatBullet2': '透過網頁輕鬆分享', 'whatBullet3': '幾乎不需要寫程式即可處理資料', 'tellStoriesWithData': '用資料講述故事', 'tellStoriesSubtitle': '使用您的數據記錄建立故事，並在網頁上分享。', 'foundStories': '找到您擁有的 %{count} 個%{noun}。可從頭建立、複製現有故事或從範本開始。', 'storyNounSingular': '故事', 'storyNounPlural': '故事', 'learnTo': '學習：', 'uploadRecordings': '上傳數據記錄', 'uploadRecordingsSubtitle': '將數據記錄上傳到 Sensor Logger Cloud 以在故事中使用。', 'uploaded': '已上傳 %{date}', 'recorded': '已記錄 %{date}'};
  566154:         r2[6] = r1;
~~~

### Hit 8: pseudo-source line 566190

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
  566178:         r2[17] = r1;
  566179:         r1 = {'startRecording': '開始記錄', 'end': '結束', 'endRecording': '結束記錄', 'paused': '已暫停', 'seconds': '秒', 'note': '注意：', 'httpPush': 'HTTP 推送', 'httpPushDataDropped': 'HTTP 推送：資料已丟棄', 'skipWriting': '僅串流，不儲存本機錄音', 'mqtt': 'MQTT', 'mqttPush': 'MQTT 推送', 'mqttPushDataDropped': 'MQTT 推送：資料已丟棄', 'pushInterruptionNotificationBody': '資料未能送達。請檢查你的連線和伺服器。', 'mqttSubscribe': 'MQTT 訂閱', 'meshtasticPush': 'Meshtastic 推送', 'meshtasticPushLastSent': 'Meshtastic 推送（上次傳送 %{time}）', 'coordinatesCloaked': '座標已隱藏', 'checkpointEnabledHour': '檢查點已啟用（每小時）', 'checkpointEnabledHours': '檢查點已啟用（每%{value}小時）', 'checkpointEnabledSchedule': '檢查點已啟用（%{value}觸發）', 'ntpEnabled': 'NTP 已啟用', 'locationPrewarming': 'Location 預熱（等待中）', 'locationPrewarmingAccuracy': 'Location 預熱 (±%{accuracy} m)', 'oneRuleEnabled': '1 條規則已啟用', 'nRulesEnabled': '%{count} 條規則已啟用', 'endRecordingConfirm': '確定要結束此記錄嗎？', 'continueRecording': '繼續記錄', 'recordingTapToWake': '記錄中（點擊喚醒）', 'endNow': '立即結束', 'renameRecording': '重新命名數據記錄', 'saveAndExport': '保存並匯出', 'annotations': '標註', 'annotationPanelHint': '點擊預設以記錄帶有時間戳的標註，或輸入自定義標註。', 'annotati
  566180:         r3 = {'studyActive': '研究活動中', 'studyActiveMessage': '參與 %{studyName}。點擊瞭解更多相關設定。', 'studySettingsLocked': '此處的設定由研究者指定。退出研究以變更這些設定。', 'exporting': '正在匯出記錄...', 'uploading': '正在上傳記錄：%{progress}%', 'keepAppOpen': '保持應用程式打開，直到上傳完成。'};
  566181:         r1[93] = r3;
  566182:         r3 = {'inertialSensors': '慣性感測器', 'nonInertialSensors': '非慣性感測器', 'vision': '視覺', 'watch': '手錶', 'otherSensors': '其他感測器', 'deviceProperties': '裝置屬性', 'bluetoothBeacons': '藍牙裝置'};
  566183:         r1[94] = r3;
  566184:         r2[18] = r1;
  566185:         r1 = {'language': '語言', 'troubleshooting': '如需排除故障，點擊訪問 tszheichoi.com/sensorloggerhelp', 'resetToDefaults': '重置為預設值', 'restoreSettingsTitle': '恢復預設設定', 'restoreSettingsMessage': '確定要將所有設定恢復為預設值嗎？已收集的資料不會受到影響。', 'restore': '恢復', 'sendPhotos': '傳送影像', 'sendPhotosSubtitle': '啟用相機時將影像包含在資料中。影像以 JPEG 位元組的 base64 字串編碼。不支援錄影模式。', 'streamDescription': '數據記錄期間，數據會傳送到 Sensor Logger Cloud，您可以在 Mission Control 中即時觀看，並在記錄期間及結束後以每小時的 zip 檔案下載。', 'streamEnableSubtitle': '每個數據記錄都會獲得一條指向其 Stream 的私人連結。任何擁有該連結的人都可以查看，並會計入您的雲端儲存空間。', 'streamSendImagesSubtitle': '啟用相機時，在 Stream 中包含影像。不支援影片模式。', 'manageStreamsDescription': '開啟數據記錄詳情即可查看、分享或刪除其 Stream。如要查看您的所有 Stream（包括已從本裝置刪除的數據記錄的 Stream），請在 Sensor Logger Cloud 中驗證一個電子郵件，然後使用該電子郵件前往 sensorlogger.app/account。', 'stream': null, 'skipWritingTitle': '不儲存至本機', 'skipWritingSubtitle': '不將資料儲存至裝置以節省空間，僅串流至伺服器。若傳輸失敗，資料將會遺失。', 'paid': '付費', 'sectionTitle': null, 'recordingMechanism': null, 'workflow': null, 'timestamps': null, 'clock': null, 'checkpoint': null, 'audioIndicator': null, 'additionalData': null, 'watch': null, 'camera': null, 'microphone': n
  566186:         r3 = {'enable': '啟用 Stream', 'storageExplanation': '已儲存的 Stream 會計入您的雲端儲存空間。', 'tipAccess': '在 Mission Control 線上即時觀看。下載每小時的檔案，或透過 API 存取所有數據。', 'tipPrivacy': 'Stream 是私密的，但任何擁有連結的人都可以在記錄期間和之後觀看。重設連結即可撤銷存取權。', 'tipStorage': '如果雲端儲存空間已滿，串流傳輸會停止，但您的數據記錄會繼續。', 'tipConnection': '如果連線中斷，幾分鐘的數據會先暫存，待連線恢復後傳送。本機副本永遠是完整的。', 'learnMore': '進一步了解 Streams'};
  566187:         r1[12] = r3;
  566188:         r3 = {'recordingMechanism': '記錄機制', 'recordingWorkflow': '記錄工作流', 'timestamps': '時間戳', 'clock': '時鐘', 'microphone': '麥克風', 'location': '位置', 'bluetooth': '藍牙', 'customDecoders': '自訂解碼器', 'additionalData': '附加數據', 'camera': '相機', 'watch': 'Apple Watch', 'checkpoint': '檢查點', 'standardisation': '標準化', 'httpPush': 'HTTP推送', 'mqttPublishing': 'MQTT發佈', 'mqttSubscription': 'MQTT訂閱', 'pushInterruptions': '中斷', 'meshtastic': 'Meshtastic', 'samplingFrequencies': '採樣頻率', 'samplingReference': '採樣參考', 'sensorSections': '感測器部分', 'annotationPresets': '預設標註', 'exportShareRestore': '匯出、分享和恢復', 'deviceSettings': '裝置設定', 'language': '語言', 'manageStreams': '管理 Stream', 'streamTips': 'Stream 提示', 'audioIndicator': '音訊指示器'};
  566189:         r1[16] = r3;
  566190:         r3 = {'confirmBeforeEnding': '結束前確認', 'confirmBeforeEndingSubtitle': '點擊"結束記錄"按鈕時顯示對話框，防止意外操作。', 'smartName': '智慧命名', 'smartNameSubtitle': '如果啟用位置感測器，根據位置自動命名數據記錄。', 'keepAwake': '螢幕常亮', 'keepAwakeSubtitle': '保持螢幕開啟，防止裝置鎖定。對於可能無法在後台工作的相機和藍牙數據記錄很有用。', 'keepAwakeOff': '關閉', 'keepAwakeOn': '開啟', 'keepAwakeOnDim': '開啟並調暗', 'keepAwakeOnBlack': '開啟並全黑', 'proximityLock': '接近鎖定', 'proximityLockSubtitle': '記錄期間觸發接近感測器時關閉螢幕，即使保持喚醒已啟用。避免意外操作並節省電量。', 'inlinePreview': '即時預覽', 'inlinePreviewSubtitle': '記錄期間顯示即時感測器數據。可能影響資源有限裝置的效能。', 'liveActivity': '即時動態', 'liveActivitySubtitle': '在鎖定畫面和動態島顯示記錄計時器，並提供註解或停止按鈕。按鈕會開啟 App。', 'inlinePreviewHistory': '預覽歷史', 'inlinePreviewHistorySubtitle': '控制內聯預覽中顯示的資料量。較長的歷史記錄可能會降低效能。', 'inlinePreviewHistory50': '短', 'inlinePreviewHistory100': '中', 'inlinePreviewHistory200': '長', 'startRecordingOnBoot': '啟動時開始記錄', 'startRecordingOnBootSubtitle': '裝置啟動時開始記錄。適用於長期數據收集。', 'extraPermissionRequired': '需要額外權限', 'extraPermissionMessage': '要啟動時開始記錄，必須授予"顯示在頂部"權限。請在下一個螢幕上授予權限。'};
  566191:         r1[17] = r3;
  566192:         r3 = {'workflow': '工作流', 'workflowSubtitle': '經典模式下，數據在後台保存。整合模式下，將提示重新命名和匯出。數據始終會保存。', 'workflowClassic': '經典', 'workflowIntegrated': '整合', 'cacheNames': '暫存名稱', 'cacheNamesSubtitle': '在整合工作流中命名數據記錄時，暫存名稱和位置，以便在約100米內的未來數據記錄預設使用它。', 'cannotChangeInStudy': '在研究中時無法更改工作流設定。'};
  566193:         r1[18] = r3;
  566194:         r3 = {'humanReadable': '易讀格式', 'humanReadableSubtitle': '紀元時間（奈秒）和經過秒數始終會被記錄。額外以易讀格式記錄時間戳。', 'humanReadableSubscription': '您需要付費訂閱才能啟用易讀時間戳。或者，您可以自行在後處理中解析紀元時間戳。', 'timestampFormat': '時間戳格式', 'timestampFormatSubtitle': '時間戳欄位應使用本地時間還是 UTC。'};
  566195:         r1[19] = r3;
  566196:         r3 = {'infoText': '選擇如何為測量生成時間戳。', 'deviceClockSubtitle': '使用裝置時鐘生成時間戳。可能隨時間偏移或因裝置而異。', 'networkTimeProtocolSubtitle': '將時間戳同步到 Network Time Protocol (NTP) 伺服器。適用於跨裝置對齊測量。', 'ntpSubscription': '您需要付費訂閱才能啟用 NTP 時間同步。'};
  566197:         r1[20] = r3;
  566198:         r3 = {'checkpoint': '啟用檢查點', 'checkpointSubtitle': '記錄將依指定間隔自動分段，不會中斷。', 'interval': '間隔', 'hour': '1小時', 'hours': '{{value}}小時', 'backupCallout': '與備份一起使用，可自動分段並上傳長時間記錄，無需手動操作。', 'mode': '時機', 'modeRelative': '相對', 'modeTimeOfDay': '每日時刻', 'modeSubtitle': '在相對模式下，間隔從記錄開始的時刻起算。在每日時刻模式下，間隔從本裝置本地時間的午夜起算。', 'scheduleDay': '在午夜', 'scheduleHalfDay': '在午夜和正午', 'scheduleHour': '在每個整點', 'scheduleEvery': '從午夜起每{{value}}小時'};
  566199:         r1[21] = r3;
  566200:         r3 = {'startStopTone': '開始與停止提示音', 'startStopToneSubtitle': '錄製開始和停止時播放提示音。', 'previewStart': '錄製開始', 'previewStop': '錄製結束', 'intervalTone': '間隔提醒', 'intervalToneSubtitle': '錄製期間定期播放提示音作為提醒。可能會干擾麥克風感測器。', 'toneType': '提示音類型', 'preview': '預覽提示音', 'sec': '{{value}}秒', 'min': '{{value}}分', 'custom': '自訂', 'change': '變更', 'everySeconds': '每 {{value}} 秒', 'everyMinutes': '每 {{value}} 分鐘', 'intervalPromptTitle': '間隔（秒）', 'intervalPromptMessage': '請輸入 1 到 86,400 秒（24 小時）之間的間隔。', 'invalidInterval': '無效的間隔', 'invalidIntervalMessage': '請輸入 1 到 86,400 之間的整數。'};
  566201:         r1[22] = r3;
  566202:         r3 = {'uncalibratedValues': '未校準值', 'uncalibratedValuesSubtitle': '選擇儲存加速度計、陀螺儀和磁力計的哪些資料流。未校準記錄原始值，適用於底層後處理或自訂融合。其他感測器以及方向、重力等融合資料流不受影響。', 'calibratedOnly': '僅已校準', 'both': '兩者', 'uncalibratedOnly': '僅未校準', 'uncalibratedOnlyWarning': '已校準資料流將不會儲存。大多數工具需要這些檔案。', 'uncalibratedUnavailableWarning': '此裝置沒有未校準的加速度計，因此不會記錄任何加速度計資料。請選擇兩者或僅已校準。', 'additionalLocationData': '額外位置數據', 'additionalLocationDataSubtitle': '預設情況下，僅記錄融合位置。記錄來自僅GPS和僅網絡的額外測量。', 'learnMoreLocation': '瞭解更多位置數據', 'additionalOrientationData': '額外方向數據', 'additionalOrientationDataSubtitle': '啟用後，將記錄以下方向感測器：', 'learnMoreOrientation': '瞭解更多方向數據'};
  566203:         r1[23] = r3;
  566204:         r3 = {'highRateMotion': '高頻率手腕動作', 'highRateMotionSubtitle': '僅限最新的 Apple Watch 機型。以更高頻率記錄手腕動作，未校準資料的頻率更高。檔案更大，耗電量也會增加。', 'learnMoreHighRateMotion': '瞭解更多高頻率手腕動作'};
~~~

### Hit 9: pseudo-source line 566423

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
  566411:         r1[1] = r3;
  566412:         r2[41] = r1;
  566413:         r1 = a4;
  566414:         r1['exports'] = r2;
  566415:         r0 = undefined;
  566416:         return r0;
  566417:     };
  566418:     r3 = r8.bind(r2)(r3, r7, r6);
  566419:     r8 = r0.__d;
  566420:     r7 = 1554;
  566421:     r6 = new Array(0);
  566422:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
  566423:         r2 = {'screenTitle': null, 'quickActions': null, 'common': null, 'license': null, 'validation': null, 'api': null, 'stories': null, 'addStory': null, 'storyTemplate': null, 'storyWizard': null, 'createStory': null, 'cloudUpload': null, 'appIconScreen': null, 'storyDetails': null, 'recordings': null, 'about': null, 'sensorSettings': null, 'plotsScreen': null, 'logger': null, 'settings': null, 'settingsSections': null, 'exportFormats': null, 'detailsScreen': null, 'addStudy': null, 'joinStudy': null, 'sandbox': null, 'citations': null, 'studyDetail': null, 'exportScreen': null, 'tagsScreen': null, 'studiesScreen': null, 'sensors': null, 'stateAlerts': null, 'deepLinks': null, 'cloudScreen': null, 'backupsScreen': null, 'healthCheck': null, 'skills': null, 'fileServer': null, 'liveActivity': null, 'stream': null, 'emojiPicker': null};
  566424:         r1 = {'logger': 'ロガー', 'recordings': '記録', 'studies': '研究', 'stories': 'ストーリー', 'about': 'について', 'settings': '設定', 'viewSensor': 'センサー表示', 'details': '詳細', 'settingsPreview': '設定プレビュー', 'questionnaire': 'アンケート', 'whatsNew': '新機能', 'plot': 'グラフ', 'tags': 'タグ', 'subscribe': '購読', 'appIcon': 'アプリアイコン', 'export': 'エクスポート', 'addStudy': '研究を追加', 'studyDetail': '研究の詳細', 'aggregationSettings': '集約設定', 'parquetSettings': 'Parquet設定', 'joinStudy': '研究に参加', 'allSettings': 'すべての設定', 'mapSelector': 'マップセレクター', 'console': 'コンソール', 'cloud': 'クラウド', 'cloudRecording': 'クラウド記録', 'cloudRecordingUpload': 'クラウドアップロード', 'storyDetails': 'ストーリーの詳細', 'addStory': 'ストーリーを追加', 'createStory': 'ストーリーを作成', 'storyTemplate': 'ストーリーテンプレート', 'storyTemplateDetails': 'テンプレートの詳細', 'storyWizard': 'ストーリーウィザード', 'infoEditor': '情報エディタ', 'update': '更新', 'createStudy': '研究を作成', 'rulesEditor': 'ルールエディタ', 'rulesGallery': 'ルールギャラリー', 'rulesHelp': 'ルールヘルプ', 'rulesSettings': 'ルール設定', 'ruleTrigger': 'ルールトリガー', 'notificationEditor': '通知エディター', 'healthCheck': 'ヘルスチェック', 'fileServer': 'ファイルサーバー', 'skills': 'AI・MCP', 'citations'
  566425:         r2[0] = r1;
  566426:         r1 = {'toggleRecording': '記録切替', 'toggleRecordingSubtitle': '記録開始または終了', 'joinStudy': '研究に参加', 'joinStudySubtitle': 'コードまたはQRコード', 'dontDeleteMe': '削除しないで！', 'problemsHelp': '問題がありますか？', 'hereToHelp': 'サポートします'};
  566427:         r2[1] = r1;
  566428:         r1 = {'saveAsImage': '画像として保存', 'cancel': 'キャンセル', 'ok': 'OK', 'delete': '削除', 'done': '完了', 'tags': 'タグ', 'export': 'エクスポート', 'select': '選択', 'selectAll': 'すべて選択', 'add': '追加', 'later': '後で', 'continue': '続ける', 'continueToApp': 'アプリへ進む', 'openSettings': '設定を開く', 'upgrade': 'アップグレード', 'error': 'エラー', 'discard': '破棄', 'upload': 'アップロード', 'success': '成功'};
  566429:         r2[2] = r1;
  566430:         r1 = {'activated': 'ライセンス認証完了', 'activatedMessage': 'ライセンスが認証されました'};
  566431:         r2[3] = r1;
  566432:         r1 = {'requiredField': 'このフィールドは必須です。'};
  566433:         r2[4] = r1;
  566434:         r1 = {'noInternet': 'インターネットに接続されていません。', 'genericError': 'エラーが発生しました。後でもう一度お試しください。', 'uploadError': 'アップロード中にエラーが発生しました: %{error}'};
  566435:         r2[5] = r1;
  566436:         r1 = {'storiesTab': 'ストーリー', 'recordingsTab': '記録', 'create': '作成', 'upload': 'アップロード', 'connectToInternet': 'インターネットに接続', 'noConnectionSubtitle': '接続なしではストーリーと記録を読み込めません。', 'whatAreStories': 'ストーリーとは？', 'whatBullet1': '記録をグラフで視覚的に表示', 'whatBullet2': 'ウェブ上で簡単に共有', 'whatBullet3': '最小限のコードでデータを処理', 'tellStoriesWithData': 'データでストーリーを伝える', 'tellStoriesSubtitle': '記録を使ってデータ駆動のストーリーを作成し、ウェブで共有しましょう。', 'foundStories': '所有する%{count}件の%{noun}が見つかりました。新規作成、既存の複製、またはテンプレートから開始できます。', 'storyNounSingular': 'ストーリー', 'storyNounPlural': 'ストーリー', 'learnTo': '学ぶ：', 'uploadRecordings': '記録をアップロード', 'uploadRecordingsSubtitle': 'ストーリーで使用するために記録をSensor Logger Cloudにアップロードします。', 'uploaded': 'アップロード日: %{date}', 'recorded': '記録日: %{date}'};
  566437:         r2[6] = r1;
~~~

### Hit 10: pseudo-source line 566473

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
  566461:         r2[17] = r1;
  566462:         r1 = {'startRecording': '記録開始', 'end': '終了', 'endRecording': '記録終了', 'paused': '一時停止中', 'seconds': '秒', 'note': '注意：', 'httpPush': 'HTTP プッシュ', 'httpPushDataDropped': 'HTTP プッシュ: データ破棄', 'skipWriting': 'ストリーミングのみ、ローカル録音なし', 'mqtt': 'MQTT', 'mqttPush': 'MQTT プッシュ', 'mqttPushDataDropped': 'MQTT プッシュ: データ破棄', 'pushInterruptionNotificationBody': 'データが届いていません。接続とサーバーを確認してください。', 'mqttSubscribe': 'MQTT サブスクライブ', 'meshtasticPush': 'Meshtastic プッシュ', 'meshtasticPushLastSent': 'Meshtastic プッシュ（最終送信 %{time}）', 'coordinatesCloaked': '座標を隠蔽', 'checkpointEnabledHour': 'チェックポイント有効（1時間ごと）', 'checkpointEnabledHours': 'チェックポイント有効（%{value}時間ごと）', 'checkpointEnabledSchedule': 'チェックポイント有効（%{value}）', 'ntpEnabled': 'NTP 有効', 'locationPrewarming': 'Location ウォームアップ（待機中）', 'locationPrewarmingAccuracy': 'Location ウォームアップ (±%{accuracy} m)', 'oneRuleEnabled': '1件のルール有効', 'nRulesEnabled': '%{count}件のルール有効', 'endRecordingConfirm': 'この記録セッションを終了してもよろしいですか？', 'continueRecording': '記録を続ける', 'recordingTapToWake': '記録中（タップで復帰）', 'endNow': '今すぐ終了', 'renameRecording': 'データ記録名を変更', 'saveAndExport': '保存してエクスポート'
  566463:         r3 = {'studyActive': '研究アクティブ', 'studyActiveMessage': '「%{studyName}」に参加中。設定は規定されています。詳細についてはタップしてください。', 'studySettingsLocked': 'ここの設定は研究者によって指定されています。変更するには研究から退出してください。', 'exporting': '記録をエクスポート中...', 'uploading': '記録をアップロード中: %{progress}%', 'keepAppOpen': 'アップロードが完了するまでアプリを開いたままにしてください。'};
  566464:         r1[93] = r3;
  566465:         r3 = {'inertialSensors': '慣性センサー', 'nonInertialSensors': '非慣性センサー', 'vision': 'ビジョン', 'watch': 'ウォッチ', 'otherSensors': 'その他のセンサー', 'deviceProperties': 'デバイスプロパティ', 'bluetoothBeacons': 'Bluetoothデバイス'};
  566466:         r1[94] = r3;
  566467:         r2[18] = r1;
  566468:         r1 = {'language': '言語', 'troubleshooting': 'トラブルシューティングについては、tszheichoi.com/sensorloggerhelpをタップして訪問してください', 'resetToDefaults': 'デフォルトにリセット', 'restoreSettingsTitle': '設定をデフォルトに戻す', 'restoreSettingsMessage': 'すべての設定をデフォルトに戻しますか？収集済みのデータには影響しません。', 'restore': '復元', 'sendPhotos': '画像を送信', 'sendPhotosSubtitle': 'カメラ有効時にペイロードに画像を含めます。画像はJPEGバイトのbase64文字列としてエンコードされます。動画モードには対応していません。', 'streamDescription': '記録中、データはSensor Logger Cloudにストリーミングされ、Mission Controlでライブで確認できます。記録中も記録後も、1時間ごとのzipファイルとしてダウンロードできます。', 'streamEnableSubtitle': '各記録には、そのStreamへの非公開リンクが付与されます。リンクを知っている人は誰でも閲覧でき、クラウドストレージの使用量に含まれます。', 'streamSendImagesSubtitle': 'カメラが有効なとき、画像をStreamに含めます。ビデオモードには対応していません。', 'manageStreamsDescription': '記録の詳細を開くと、そのStreamを表示、共有、削除できます。このデバイスから削除した記録のものも含め、すべてのStreamを確認するには、Sensor Logger Cloudでメールアドレスを認証し、そのメールアドレスでsensorlogger.app/accountにアクセスしてください。', 'stream': null, 'skipWritingTitle': 'ローカル保存をスキップ', 'skipWritingSubtitle': '容量を節約するためデバイスにデータを保存せず、サーバーにのみストリーミングします。転送に失敗した場合、データは失われます。', 'paid': '有料', 'sectionTitle': null, 'recordingMechanism': null, 'workflow': null, 'timestamp
  566469:         r3 = {'enable': 'Streamを有効にする', 'storageExplanation': '保存されたStreamはクラウドストレージの使用量に含まれます。', 'tipAccess': 'Mission Controlでオンラインでライブ視聴できます。1時間ごとのファイルをダウンロードしたり、APIですべてにアクセスしたりできます。', 'tipPrivacy': 'Streamは非公開ですが、リンクを知っている人は誰でも、記録中も記録後も閲覧できます。リンクをリセットするとアクセスを取り消せます。', 'tipStorage': 'クラウドストレージがいっぱいになるとストリーミングは停止しますが、記録は続きます。', 'tipConnection': '接続が切れた場合、数分間のデータがバッファされ、接続が戻ると送信されます。ローカルのコピーは常に完全です。', 'learnMore': 'Streamsの詳細'};
  566470:         r1[12] = r3;
  566471:         r3 = {'recordingMechanism': '記録メカニズム', 'recordingWorkflow': '記録ワークフロー', 'timestamps': 'タイムスタンプ', 'clock': '時計', 'microphone': 'マイク', 'location': '位置情報', 'bluetooth': 'Bluetooth', 'customDecoders': 'カスタムデコーダー', 'additionalData': '追加データ', 'camera': 'カメラ', 'watch': 'Apple Watch', 'checkpoint': 'チェックポイント', 'standardisation': '標準化', 'httpPush': 'HTTPプッシュ', 'mqttPublishing': 'MQTT公開', 'mqttSubscription': 'MQTTサブスクリプション', 'pushInterruptions': '中断', 'meshtastic': 'Meshtastic', 'samplingFrequencies': 'サンプリング周波数', 'samplingReference': 'サンプリングリファレンス', 'sensorSections': 'センサーセクション', 'annotationPresets': '注釈プリセット', 'exportShareRestore': 'エクスポート、共有、復元', 'deviceSettings': 'デバイス設定', 'language': '言語', 'manageStreams': 'Streamの管理', 'streamTips': 'Streamのヒント', 'audioIndicator': 'オーディオインジケーター'};
  566472:         r1[16] = r3;
  566473:         r3 = {'confirmBeforeEnding': '終了前に確認', 'confirmBeforeEndingSubtitle': '「記録終了」ボタンをタップしたときにダイアログを表示して、誤入力を防ぎます。', 'smartName': '自動命名', 'smartNameSubtitle': '位置情報センサーが有効な場合、位置に基づいてデータ記録に自動的に名前を付けます。', 'keepAwake': 'スリープ防止', 'keepAwakeSubtitle': '画面をオンに保ち、デバイスのロックを防ぎます。バックグラウンドで動作しない可能性があるカメラとBluetoothデータ記録に便利です。', 'keepAwakeOff': 'オフ', 'keepAwakeOn': 'オン', 'keepAwakeOnDim': 'オン＆ディム', 'keepAwakeOnBlack': 'オン＆ブラック', 'proximityLock': '近接ロック', 'proximityLockSubtitle': '記録中に近接センサーがトリガーされると、スリープ防止がオンの場合でも画面をオフにします。ポケットに入れているときの誤入力を避け、バッテリーを節約します。それ以外の場合は、画面がオンであるかのように動作します。', 'inlinePreview': 'インラインプレビュー', 'inlinePreviewSubtitle': '記録中にライブセンサーデータを表示します。リソースが限られたデバイスではパフォーマンスに影響を与える可能性があります。', 'liveActivity': 'ライブアクティビティ', 'liveActivitySubtitle': 'ロック画面とDynamic Islandに記録タイマーを表示し、注釈や停止のボタンを表示します。ボタンを押すとアプリが開きます。', 'inlinePreviewHistory': 'プレビュー履歴', 'inlinePreviewHistorySubtitle': 'インラインプレビューに表示されるデータ量を制御します。履歴が長いとパフォーマンスが低下する場合があります。', 'inlinePreviewHistory50': '短い', 'inlinePreviewHistory100': '中程度', 'inlinePreviewHistory200': '長い', 'startRecordingOnBoot': '起動時に記録開始', 'startRecordingOnB
  566474:         r1[17] = r3;
  566475:         r3 = {'workflow': 'ワークフロー', 'workflowSubtitle': 'クラシックモードでは、記録が終了したときにバックグラウンドでデータが保存され、管理とエクスポートが行われます。統合モードでは、名前の変更とエクスポートを求められます。データは常に保存されます。ウォッチアプリで終了したデータ記録は常にクラシックワークフローに従います。', 'workflowClassic': 'クラシック', 'workflowIntegrated': '統合', 'cacheNames': '名前をキャッシュ', 'cacheNamesSubtitle': '統合ワークフローでデータ記録に名前が付けられた場合、名前と位置をキャッシュして、約100m以内で行われた今後のデータ記録がデフォルトでそれを使用するようにします。', 'cannotChangeInStudy': '研究中はワークフロー設定を変更できません。'};
  566476:         r1[18] = r3;
  566477:         r3 = {'humanReadable': '人間が読める形式', 'humanReadableSubtitle': 'エポックナノ秒と経過秒数は常に記録されます。さらに、人間が読める形式でタイムスタンプを記録します。', 'humanReadableSubscription': '人間が読めるタイムスタンプを有効にするには、有料サブスクリプションが必要です。または、エポックタイムスタンプを自分で後処理で解析することもできます。', 'timestampFormat': 'タイムスタンプ形式', 'timestampFormatSubtitle': 'タイムスタンプ列をローカル時間とUTCのどちらにするか。'};
  566478:         r1[19] = r3;
  566479:         r3 = {'infoText': '測定のタイムスタンプの生成方法を選択します。', 'deviceClockSubtitle': 'タイムスタンプにデバイスクロックを使用します。時間の経過とともにずれたり、デバイス間で異なる場合があります。', 'networkTimeProtocolSubtitle': 'タイムスタンプを Network Time Protocol (NTP) サーバーに同期します。デバイス間で測定を揃えるのに便利です。', 'ntpSubscription': 'NTP時間同期を有効にするには、有料サブスクリプションが必要です。'};
  566480:         r1[20] = r3;
  566481:         r3 = {'checkpoint': 'チェックポイントを有効にする', 'checkpointSubtitle': '記録は指定された間隔で、中断なく自動的に分割されます。', 'interval': '間隔', 'hour': '1時間', 'hours': '{{value}}時間', 'backupCallout': 'バックアップと併用すると、長時間の記録を自動的に分割してアップロードできます。手動の操作は不要です。', 'mode': 'タイミング', 'modeRelative': '相対', 'modeTimeOfDay': '時刻', 'modeSubtitle': '相対では、間隔は記録を開始した時点から数えます。時刻では、間隔はこのデバイスの現地時間の午前0時から数えます。', 'scheduleDay': '午前0時', 'scheduleHalfDay': '午前0時と正午', 'scheduleHour': '毎正時', 'scheduleEvery': '午前0時から{{value}}時間ごと'};
  566482:         r1[21] = r3;
  566483:         r3 = {'startStopTone': '開始・停止トーン', 'startStopToneSubtitle': '録音の開始時と停止時にチャイムを再生します。', 'previewStart': '録音開始', 'previewStop': '録音終了', 'intervalTone': 'インターバルリマインダー', 'intervalToneSubtitle': '録音中にリマインダーとして定期的にトーンを再生します。マイクセンサーに干渉する場合があります。', 'toneType': 'トーンタイプ', 'preview': 'トーンを試聴', 'sec': '{{value}}秒', 'min': '{{value}}分', 'custom': 'カスタム', 'change': '変更', 'everySeconds': '{{value}}秒ごと', 'everyMinutes': '{{value}}分ごと', 'intervalPromptTitle': 'インターバル（秒）', 'intervalPromptMessage': '1〜86,400秒（24時間）の間隔を入力してください。', 'invalidInterval': '無効なインターバル', 'invalidIntervalMessage': '1〜86,400の整数を入力してください。'};
  566484:         r1[22] = r3;
  566485:         r3 = {'uncalibratedValues': '未校正値', 'uncalibratedValuesSubtitle': '加速度計・ジャイロスコープ・磁力計のどのストリームを保存するかを選択します。未校正は低レベルの後処理や独自のフュージョン向けの生の値を記録します。他のセンサーや、姿勢・重力などのフュージョンストリームには影響しません。', 'calibratedOnly': '校正済みのみ', 'both': '両方', 'uncalibratedOnly': '未校正のみ', 'uncalibratedOnlyWarning': '校正済みストリームは保存されません。多くのツールはこれらのファイルを前提としています。', 'uncalibratedUnavailableWarning': 'このデバイスには未校正の加速度センサーがないため、加速度データはまったく記録されません。両方または校正済みのみを選択してください。', 'additionalLocationData': '追加の位置情報データ', 'additionalLocationDataSubtitle': 'デフォルトでは、融合された位置情報のみが記録されます。GPS専用とネットワーク専用からの追加測定を記録します。', 'learnMoreLocation': '位置情報データの詳細', 'additionalOrientationData': '追加の向きデータ', 'additionalOrientationDataSubtitle': '有効にすると、次の方向センサーが記録されます：', 'learnMoreOrientation': '向きデータの詳細'};
  566486:         r1[23] = r3;
  566487:         r3 = {'highRateMotion': '手首モーションの高レート記録', 'highRateMotionSubtitle': '最新のApple Watchモデルのみ。手首の動きをより高いレートで、未校正データをさらに高いレートで記録します。ファイルサイズとバッテリー消費が増えます。', 'learnMoreHighRateMotion': '手首モーションの高レート記録の詳細'};
~~~

### Hit 11: pseudo-source line 566706

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
  566694:         r1[1] = r3;
  566695:         r2[41] = r1;
  566696:         r1 = a4;
  566697:         r1['exports'] = r2;
  566698:         r0 = undefined;
  566699:         return r0;
  566700:     };
  566701:     r3 = r8.bind(r2)(r3, r7, r6);
  566702:     r8 = r0.__d;
  566703:     r7 = 1555;
  566704:     r6 = new Array(0);
  566705:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
  566706:         r2 = {'screenTitle': null, 'quickActions': null, 'common': null, 'license': null, 'validation': null, 'api': null, 'stories': null, 'addStory': null, 'storyTemplate': null, 'storyWizard': null, 'createStory': null, 'cloudUpload': null, 'appIconScreen': null, 'storyDetails': null, 'recordings': null, 'about': null, 'sensorSettings': null, 'logger': null, 'settings': null, 'settingsSections': null, 'exportFormats': null, 'detailsScreen': null, 'addStudy': null, 'joinStudy': null, 'sandbox': null, 'citations': null, 'studyDetail': null, 'exportScreen': null, 'tagsScreen': null, 'studiesScreen': null, 'sensors': null, 'stateAlerts': null, 'plotsScreen': null, 'deepLinks': null, 'cloudScreen': null, 'backupsScreen': null, 'healthCheck': null, 'skills': null, 'fileServer': null, 'liveActivity': null, 'stream': null, 'emojiPicker': null};
  566707:         r1 = {'logger': 'Logger', 'recordings': 'Aufnahmen', 'studies': 'Studien', 'stories': 'Geschichten', 'about': 'Über', 'settings': 'Einstellungen', 'viewSensor': 'Sensor anzeigen', 'details': 'Details', 'settingsPreview': 'Einstellungsvorschau', 'questionnaire': 'Fragebogen', 'whatsNew': 'Neuigkeiten', 'plot': 'Diagramm', 'tags': 'Tags', 'subscribe': 'Abonnieren', 'appIcon': 'App-Symbol', 'export': 'Export', 'addStudy': 'Studie hinzufügen', 'studyDetail': 'Studiendetails', 'aggregationSettings': 'Aggregationseinstellungen', 'parquetSettings': 'Parquet-Einstellungen', 'joinStudy': 'Studie beitreten', 'allSettings': 'Alle Einstellungen', 'mapSelector': 'Kartenauswahl', 'console': 'Konsole', 'cloud': 'Cloud', 'cloudRecording': 'Cloud-Aufnahme', 'cloudRecordingUpload': 'Cloud-Upload', 'storyDetails': 'Story-Details', 'addStory': 'Story hinzufügen', 'createStory': 'Story erstellen', 'storyTemplate': 'Story-Vorlage', 'storyTemplateDetails': 'Vorlagendetails', 'storyWizard': 'Story-Assistent', 'infoEditor': 'Info-Editor', 'update': 'Aktualisieren', 'createStudy': 'Studie erstellen', 
  566708:         r2[0] = r1;
  566709:         r1 = {'toggleRecording': 'Aufnahme umschalten', 'toggleRecordingSubtitle': 'Aufnahme starten oder beenden', 'joinStudy': 'Studie beitreten', 'joinStudySubtitle': 'Mit Code oder QR-Code', 'dontDeleteMe': 'Warte! Lösche mich nicht!', 'problemsHelp': 'Probleme? Wir können helfen!', 'hereToHelp': 'Wir sind für Sie da'};
  566710:         r2[1] = r1;
  566711:         r1 = {'saveAsImage': 'Als Bild speichern', 'cancel': 'Abbrechen', 'ok': 'OK', 'delete': 'Löschen', 'done': 'Fertig', 'tags': 'Tags', 'export': 'Export', 'select': 'Auswählen', 'selectAll': 'Alle', 'add': 'Hinzufügen', 'later': 'Später', 'continue': 'Fortfahren', 'continueToApp': 'Weiter zur App', 'openSettings': 'Einstellungen öffnen', 'upgrade': 'Upgrade', 'error': 'Fehler', 'discard': 'Verwerfen', 'upload': 'Hochladen', 'success': 'Erfolg'};
  566712:         r2[2] = r1;
  566713:         r1 = {'activated': 'Lizenz aktiviert', 'activatedMessage': 'Ihre Lizenz wurde aktiviert'};
  566714:         r2[3] = r1;
  566715:         r1 = {'requiredField': 'Dieses Feld ist erforderlich und darf nicht leer sein.'};
  566716:         r2[4] = r1;
  566717:         r1 = {'noInternet': 'Sie sind nicht mit dem Internet verbunden.', 'genericError': 'Es ist ein Fehler aufgetreten. Bitte versuchen Sie es später erneut.', 'uploadError': 'Beim Hochladen ist ein Fehler aufgetreten: %{error}'};
  566718:         r2[5] = r1;
  566719:         r1 = {'storiesTab': 'Geschichten', 'recordingsTab': 'Aufnahmen', 'create': 'Erstellen', 'upload': 'Hochladen', 'connectToInternet': 'Mit dem Internet verbinden', 'noConnectionSubtitle': 'Geschichten und Aufnahmen können ohne Internetverbindung nicht geladen werden.', 'whatAreStories': 'Was sind Geschichten?', 'whatBullet1': 'Aufnahmen als Diagramme darstellen', 'whatBullet2': 'Einfach über das Web teilen', 'whatBullet3': 'Daten mit wenig Code verarbeiten', 'tellStoriesWithData': 'Erzählen Sie Geschichten mit Daten', 'tellStoriesSubtitle': 'Erstellen Sie datengetriebene Geschichten mit Ihren Aufnahmen und teilen Sie sie im Web.', 'foundStories': '%{count} %{noun} gefunden, die Ihnen gehören. Erstellen Sie neue, duplizieren Sie eine bestehende oder starten Sie mit einer Vorlage.', 'storyNounSingular': 'Geschichte', 'storyNounPlural': 'Geschichten', 'learnTo': 'Lernen Sie:', 'uploadRecordings': 'Aufnahmen hochladen', 'uploadRecordingsSubtitle': 'Laden Sie Aufnahmen in die Sensor Logger Cloud hoch, um sie in Geschichten zu verwenden.', 'uploaded': 'Hochgeladen %{date}', 'recorded
  566720:         r2[6] = r1;
~~~

### Hit 12: pseudo-source line 566754

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
  566742:         r2[16] = r1;
  566743:         r1 = {'startRecording': 'Aufnahme starten', 'end': 'Beenden', 'endRecording': 'Aufn. beenden', 'paused': 'Pausiert', 'seconds': 'Sekunden', 'note': 'Hinweis:', 'httpPush': 'HTTP Push', 'httpPushDataDropped': 'HTTP Push: Daten verworfen', 'skipWriting': 'Nur Streamen, keine lokale Aufnahme', 'mqtt': 'MQTT', 'mqttPush': 'MQTT Push', 'mqttPushDataDropped': 'MQTT Push: Daten verworfen', 'pushInterruptionNotificationBody': 'Daten kommen nicht an. Prüfe deine Verbindung und deinen Server.', 'mqttSubscribe': 'MQTT Subscribe', 'meshtasticPush': 'Meshtastic Push', 'meshtasticPushLastSent': 'Meshtastic Push (zuletzt gesendet %{time})', 'coordinatesCloaked': 'Koordinaten verborgen', 'checkpointEnabledHour': 'Checkpoint jede Stunde aktiviert', 'checkpointEnabledHours': 'Checkpoint alle %{value} Stunden aktiviert', 'checkpointEnabledSchedule': 'Checkpoint aktiviert: %{value}', 'ntpEnabled': 'NTP aktiviert', 'locationPrewarming': 'Location-Vorwärmung (Wartet)', 'locationPrewarmingAccuracy': 'Location-Vorwärmung (±%{accuracy} m)', 'oneRuleEnabled': '1 Regel aktiviert', 'nRulesEnabled': '%{c
  566744:         r3 = {'studyActive': 'Studie aktiv', 'studyActiveMessage': 'Teilnahme an "%{studyName}". Einstellungen sind vorgeschrieben. Tippen für mehr.', 'studySettingsLocked': 'Die Konfiguration hier wird vom Studienleiter vorgegeben. Verlassen Sie die Studie, um diese zu ändern.', 'exporting': 'Aufnahme wird exportiert...', 'uploading': 'Aufnahme wird hochgeladen: %{progress}%', 'keepAppOpen': 'Halten Sie die App geöffnet, bis der Upload abgeschlossen ist.'};
  566745:         r1[93] = r3;
  566746:         r3 = {'inertialSensors': 'Inertialsensoren', 'nonInertialSensors': 'Nicht-Inertialsensoren', 'vision': 'Vision', 'watch': 'Uhr', 'otherSensors': 'Andere Sensoren', 'deviceProperties': 'Geräteeigenschaften', 'bluetoothBeacons': 'Bluetooth-Beacons'};
  566747:         r1[94] = r3;
  566748:         r2[17] = r1;
  566749:         r1 = {'language': 'Sprache', 'troubleshooting': 'Zur Fehlerbehebung tippen Sie auf tszheichoi.com/sensorloggerhelp', 'resetToDefaults': 'Auf Standardwerte zurücksetzen', 'restoreSettingsTitle': 'Einstellungen auf Standardwerte zurücksetzen', 'restoreSettingsMessage': 'Möchten Sie wirklich alle Einstellungen auf die Standardwerte zurücksetzen? Ihre gesammelten Daten werden davon nicht beeinflusst.', 'restore': 'Zurücksetzen', 'sendPhotos': 'Bilder senden', 'sendPhotosSubtitle': 'Bilder in die Nutzdaten einschließen, wenn die Kamera aktiviert ist. Bilder werden als base64-String der JPEG-Bytes kodiert. Videomodus wird nicht unterstützt.', 'streamDescription': 'Während der Aufnahme werden die Daten an die Sensor Logger Cloud gestreamt. Dort können Sie sie live in Mission Control verfolgen und während und nach der Aufnahme als stündliche ZIP-Dateien herunterladen.', 'streamEnableSubtitle': 'Jede Aufnahme erhält einen privaten Link zu ihrem Stream. Jeder mit dem Link kann ihn sehen, und er zählt zu Ihrem Cloud-Speicher.', 'streamSendImagesSubtitle': 'Bilder in den Stream aufnehmen
  566750:         r3 = {'enable': 'Stream aktivieren', 'storageExplanation': 'Gespeicherte Streams zählen zu Ihrem Cloud-Speicher.', 'tipAccess': 'Live online in Mission Control ansehen. Stündliche Dateien herunterladen oder über eine API auf alles zugreifen.', 'tipPrivacy': 'Streams sind privat, aber jeder mit dem Link kann sie ansehen, während und nach der Aufnahme. Setzen Sie den Link zurück, um den Zugriff zu entziehen.', 'tipStorage': 'Wenn Ihr Cloud-Speicher voll ist, stoppt das Streaming, aber Ihre Aufnahme läuft weiter.', 'tipConnection': 'Bricht die Verbindung ab, werden einige Minuten an Daten zwischengespeichert und gesendet, sobald sie wieder besteht. Die lokale Kopie ist immer vollständig.', 'learnMore': 'Mehr über Streams erfahren'};
  566751:         r1[12] = r3;
  566752:         r3 = {'recordingMechanism': 'Aufnahmemechanismus', 'recordingWorkflow': 'Aufnahme-Workflow', 'timestamps': 'Zeitstempel', 'clock': 'Uhr', 'microphone': 'Mikrofon', 'location': 'Standort', 'bluetooth': 'Bluetooth', 'customDecoders': 'Benutzerdefinierte Decoder', 'additionalData': 'Zusätzliche Daten', 'camera': 'Kamera', 'watch': 'Apple Watch', 'checkpoint': 'Checkpoint', 'standardisation': 'Standardisierung', 'httpPush': 'HTTP-Push', 'mqttPublishing': 'MQTT-Veröffentlichung', 'mqttSubscription': 'MQTT-Abonnement', 'pushInterruptions': 'Unterbrechungen', 'meshtastic': 'Meshtastic', 'samplingFrequencies': 'Abtastfrequenzen', 'samplingReference': 'Abtast-Referenz', 'sensorSections': 'Sensor-Sektionen', 'annotationPresets': 'Anmerkungs-Voreinstellungen', 'exportShareRestore': 'Export, Teilen & Wiederherstellen', 'deviceSettings': 'Geräteeinstellungen', 'language': 'Sprache', 'manageStreams': 'Streams verwalten', 'streamTips': 'Stream-Tipps', 'audioIndicator': 'Audio-Indikator'};
  566753:         r1[16] = r3;
  566754:         r3 = {'confirmBeforeEnding': 'Vor Beendigung bestätigen', 'confirmBeforeEndingSubtitle': 'Zeigt einen Dialog beim Tippen auf die Schaltfläche "Aufnahme beenden" an, um versehentliche Eingaben zu verhindern.', 'smartName': 'Intelligenter Name', 'smartNameSubtitle': 'Benennt Aufnahmen automatisch basierend auf dem Standort, wenn der Standortsensor aktiviert ist.', 'keepAwake': 'Wach halten', 'keepAwakeSubtitle': 'Hält den Bildschirm an und verhindert, dass das Gerät gesperrt wird. Nützlich für Kamera- und Bluetooth-Aufnahmen, die möglicherweise nicht im Hintergrund funktionieren.', 'keepAwakeOff': 'Aus', 'keepAwakeOn': 'Ein', 'keepAwakeOnDim': 'Ein & Abdunkeln', 'keepAwakeOnBlack': 'Ein & Schwarz', 'proximityLock': 'Näherungssperre', 'proximityLockSubtitle': 'Schaltet den Bildschirm aus, auch wenn Wach halten aktiviert ist, während der Aufnahme, wenn der Näherungssensor ausgelöst wird. Vermeiden Sie versehentliche Eingaben und sparen Sie Batterie, wenn das Telefon in der Tasche ist. Verhält sich ansonsten, als ob der Bildschirm eingeschaltet wäre.', 'inlinePreview': 'Inline-Vor
  566755:         r1[17] = r3;
  566756:         r3 = {'workflow': 'Workflow', 'workflowSubtitle': 'Im klassischen Modus werden Daten im Hintergrund gespeichert, um sie zu verwalten und zu exportieren, wenn eine Aufnahme endet. Im integrierten Modus werden Sie aufgefordert, umzubenennen und zu exportieren. Daten werden immer gespeichert. Aufnahmen, die in der Watch-App beendet wurden, folgen immer dem klassischen Workflow.', 'workflowClassic': 'Klassisch', 'workflowIntegrated': 'Integriert', 'cacheNames': 'Namen zwischenspeichern', 'cacheNamesSubtitle': 'Wenn einer Aufnahme im integrierten Workflow ein Name gegeben wird, speichert das System den Namen und den Standort zwischen, sodass zukünftige Aufnahmen innerhalb von ~100m standardmäßig darauf zurückgreifen.', 'cannotChangeInStudy': 'Sie können die Workflow-Einstellungen nicht ändern, während Sie in einer Studie sind.'};
  566757:         r1[18] = r3;
  566758:         r3 = {'humanReadable': 'Lesbar', 'humanReadableSubtitle': 'Epochen-Nanosekunden und verstrichene Sekunden werden immer protokolliert. Zusätzlich Zeitstempel im lesbaren Format protokollieren.', 'humanReadableSubscription': 'Sie benötigen ein kostenpflichtiges Abonnement, um lesbare Zeitstempel zu aktivieren. Alternativ können Sie die Epochen-Zeitstempel in der Nachbearbeitung selbst parsen.', 'timestampFormat': 'Zeitstempel-Format', 'timestampFormatSubtitle': 'Ob die Zeitstempelspalte in Ortszeit oder UTC sein soll.'};
  566759:         r1[19] = r3;
  566760:         r3 = {'infoText': 'Wählen Sie, wie Zeitstempel für Messungen erzeugt werden.', 'deviceClockSubtitle': 'Verwenden Sie die Geräteuhr für Zeitstempel. Kann im Laufe der Zeit abweichen oder zwischen Geräten variieren.', 'networkTimeProtocolSubtitle': 'Synchronisieren Sie Zeitstempel mit einem Network Time Protocol (NTP) Server. Nützlich für die Ausrichtung von Messungen über Geräte hinweg.', 'ntpSubscription': 'Sie benötigen ein kostenpflichtiges Abonnement, um die NTP-Zeitsynchronisation zu aktivieren.'};
  566761:         r1[20] = r3;
  566762:         r3 = {'checkpoint': 'Checkpoint aktivieren', 'checkpointSubtitle': 'Aufnahmen werden im angegebenen Intervall automatisch und ohne Unterbrechung aufgeteilt.', 'interval': 'Intervall', 'hour': '1 Stunde', 'hours': '{{value}} Stunden', 'backupCallout': 'Zusammen mit Backup verwenden, um lange Aufnahmen automatisch aufzuteilen und hochzuladen, ohne manuelle Schritte.', 'mode': 'Zeitpunkt', 'modeRelative': 'Relativ', 'modeTimeOfDay': 'Uhrzeit', 'modeSubtitle': 'Bei Relativ wird das Intervall ab dem Start der Aufnahme gezählt. Bei Uhrzeit wird das Intervall ab Mitternacht in der lokalen Zeit dieses Geräts gezählt.', 'scheduleDay': 'um Mitternacht', 'scheduleHalfDay': 'um Mitternacht und um 12 Uhr mittags', 'scheduleHour': 'zu jeder vollen Stunde', 'scheduleEvery': 'alle {{value}} Stunden ab Mitternacht'};
  566763:         r1[21] = r3;
  566764:         r3 = {'startStopTone': 'Start- & Stopp-Ton', 'startStopToneSubtitle': 'Spielt einen Klang ab, wenn die Aufnahme startet und stoppt.', 'previewStart': 'Aufnahmestart', 'previewStop': 'Aufnahmeende', 'intervalTone': 'Intervall-Erinnerung', 'intervalToneSubtitle': 'Spielt während der Aufnahme regelmäßig einen Ton als Erinnerung ab. Kann den Mikrofonsensor beeinträchtigen.', 'toneType': 'Tonart', 'preview': 'Ton anhören', 'sec': '{{value}}s', 'min': '{{value}}m', 'custom': 'Benutzerdefiniert', 'change': 'Ändern', 'everySeconds': 'Alle {{value}} Sekunden', 'everyMinutes': 'Alle {{value}} Minuten', 'intervalPromptTitle': 'Intervall (Sekunden)', 'intervalPromptMessage': 'Geben Sie ein Intervall zwischen 1 und 86.400 Sekunden (24 Stunden) ein.', 'invalidInterval': 'Ungültiges Intervall', 'invalidIntervalMessage': 'Bitte geben Sie eine ganze Zahl zwischen 1 und 86.400 ein.'};
  566765:         r1[22] = r3;
  566766:         r3 = {'uncalibratedValues': 'Unkalibrierte Werte', 'uncalibratedValuesSubtitle': 'Wählen Sie, welche Datenströme von Beschleunigungsmesser, Gyroskop und Magnetometer gespeichert werden. Unkalibriert protokolliert Rohwerte für Low-Level-Nachverarbeitung oder eigene Sensorfusion. Andere Sensoren und fusionierte Datenströme wie Orientierung und Schwerkraft sind nicht betroffen.', 'calibratedOnly': 'Nur Kalibriert', 'both': 'Beide', 'uncalibratedOnly': 'Nur Unkalibriert', 'uncalibratedOnlyWarning': 'Kalibrierte Datenströme werden nicht gespeichert. Die meisten Tools erwarten diese Dateien.', 'uncalibratedUnavailableWarning': 'Dieses Gerät hat keinen unkalibrierten Beschleunigungssensor, daher werden gar keine Beschleunigungsdaten aufgezeichnet. Wählen Sie Beide oder Nur Kalibriert.', 'additionalLocationData': 'Zusätzliche Standortdaten', 'additionalLocationDataSubtitle': 'Standardmäßig wird nur die fusionierte Position protokolliert. Protokollieren Sie zusätzliche Messungen nur von GPS und nur vom Netzwerk.', 'learnMoreLocation': 'Mehr über Standortdaten erfahren', 'additionalOri
  566767:         r1[23] = r3;
  566768:         r3 = {'highRateMotion': 'Hochfrequente Handgelenksbewegung', 'highRateMotionSubtitle': 'Nur auf den neuesten Apple Watch Modellen. Handgelenksbewegung mit höherer Rate und unkalibrierte Daten mit noch höherer Rate. Größere Dateien und höherer Akkuverbrauch.', 'learnMoreHighRateMotion': 'Mehr über hochfrequente Handgelenksbewegung erfahren'};
~~~

### Hit 13: pseudo-source line 566989

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
  566977:         r1[1] = r3;
  566978:         r2[41] = r1;
  566979:         r1 = a4;
  566980:         r1['exports'] = r2;
  566981:         r0 = undefined;
  566982:         return r0;
  566983:     };
  566984:     r3 = r8.bind(r2)(r3, r7, r6);
  566985:     r8 = r0.__d;
  566986:     r7 = 1556;
  566987:     r6 = new Array(0);
  566988:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
  566989:         r2 = {'screenTitle': null, 'quickActions': null, 'common': null, 'license': null, 'validation': null, 'api': null, 'stories': null, 'addStory': null, 'storyTemplate': null, 'storyWizard': null, 'createStory': null, 'cloudUpload': null, 'appIconScreen': null, 'storyDetails': null, 'recordings': null, 'about': null, 'sensorSettings': null, 'logger': null, 'settings': null, 'settingsSections': null, 'exportFormats': null, 'detailsScreen': null, 'addStudy': null, 'joinStudy': null, 'sandbox': null, 'citations': null, 'studyDetail': null, 'exportScreen': null, 'tagsScreen': null, 'studiesScreen': null, 'sensors': null, 'stateAlerts': null, 'plotsScreen': null, 'deepLinks': null, 'cloudScreen': null, 'backupsScreen': null, 'healthCheck': null, 'skills': null, 'fileServer': null, 'liveActivity': null, 'stream': null, 'emojiPicker': null};
  566990:         r1 = {'logger': 'Enregistreur', 'recordings': 'Captures', 'studies': 'Études', 'stories': 'Histoires', 'about': 'À propos', 'settings': 'Paramètres', 'viewSensor': 'Voir le capteur', 'details': 'Détails', 'settingsPreview': 'Aperçu des paramètres', 'questionnaire': 'Questionnaire', 'whatsNew': 'Nouveautés', 'plot': 'Graphique', 'tags': 'Tags', 'subscribe': "S'abonner", 'appIcon': "Icône de l'application", 'export': 'Exporter', 'addStudy': 'Ajouter une étude', 'studyDetail': "Détails de l'étude", 'aggregationSettings': "Paramètres d'agrégation", 'parquetSettings': 'Paramètres Parquet', 'joinStudy': 'Rejoindre une étude', 'allSettings': 'Tous les paramètres', 'mapSelector': 'Sélecteur de carte', 'console': 'Console', 'cloud': 'Cloud', 'cloudRecording': 'Enregistrement Cloud', 'cloudRecordingUpload': "Téléchargement d'enregistrement Cloud", 'storyDetails': "Détails de l'histoire", 'addStory': 'Ajouter une histoire', 'createStory': 'Créer une histoire', 'storyTemplate': "Modèle d'histoire", 'storyTemplateDetails': "Détails du modèle d'histoire", 'storyWizard': "Assistant d'histoi
  566991:         r2[0] = r1;
  566992:         r1 = {'toggleRecording': "Basculer l'enregistrement", 'toggleRecordingSubtitle': "Démarrer ou arrêter l'enregistrement", 'joinStudy': 'Rejoindre une étude', 'joinStudySubtitle': 'Avec un code ou un QR code', 'dontDeleteMe': 'Attendez ! Ne me supprimez pas !', 'problemsHelp': 'Des problèmes ? Nous pouvons aider !', 'hereToHelp': 'Nous sommes là pour vous aider'};
  566993:         r2[1] = r1;
  566994:         r1 = {'saveAsImage': 'Enregistrer en image', 'cancel': 'Annuler', 'ok': 'OK', 'delete': 'Supprimer', 'done': 'Terminé', 'tags': 'Tags', 'export': 'Exporter', 'select': 'Sélectionner', 'selectAll': 'Tout', 'add': 'Ajouter', 'later': 'Plus tard', 'continue': 'Continuer', 'continueToApp': "Continuer vers l'app", 'openSettings': 'Ouvrir les paramètres', 'upgrade': 'Mettre à niveau', 'error': 'Erreur', 'discard': 'Abandonner', 'upload': 'Télécharger', 'success': 'Succès'};
  566995:         r2[2] = r1;
  566996:         r1 = {'activated': 'Licence activée', 'activatedMessage': 'Votre licence a été activée'};
  566997:         r2[3] = r1;
  566998:         r1 = {'requiredField': 'Ce champ est obligatoire et ne peut pas être vide.'};
  566999:         r2[4] = r1;
  567000:         r1 = {'noInternet': "Vous n'êtes pas connecté à Internet.", 'genericError': "Une erreur s'est produite. Veuillez réessayer plus tard.", 'uploadError': "Une erreur s'est produite lors du téléchargement : %{error}"};
  567001:         r2[5] = r1;
  567002:         r1 = {'storiesTab': 'Histoires', 'recordingsTab': 'Captures', 'create': 'Créer', 'upload': 'Envoyer', 'connectToInternet': 'Se connecter à Internet', 'noConnectionSubtitle': 'Impossible de charger les histoires et enregistrements sans connexion.', 'whatAreStories': 'Que sont les Histoires ?', 'whatBullet1': 'Visualisez vos enregistrements sous forme de graphiques', 'whatBullet2': 'Partagez facilement via le web', 'whatBullet3': 'Traitez vos données avec un minimum de code', 'tellStoriesWithData': 'Racontez des Histoires avec des Données', 'tellStoriesSubtitle': 'Créez des histoires basées sur les données avec vos enregistrements et partagez-les sur le web.', 'foundStories': "%{count} %{noun} trouvée(s) que vous possédez. Créez-en d'autres, dupliquez une existante ou commencez avec un modèle.", 'storyNounSingular': 'Histoire', 'storyNounPlural': 'Histoires', 'learnTo': 'Apprenez à :', 'uploadRecordings': 'Télécharger des Enregistrements', 'uploadRecordingsSubtitle': 'Téléchargez des enregistrements vers Sensor Logger Cloud pour les utiliser dans les Histoires.', 'uploaded': 'T
  567003:         r2[6] = r1;
~~~

### Hit 14: pseudo-source line 567037

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
  567025:         r2[16] = r1;
  567026:         r1 = {'startRecording': "Démarrer l'enregistrement", 'end': 'Terminer', 'endRecording': 'Fin capture', 'paused': 'En pause', 'seconds': 'secondes', 'note': 'Note :', 'httpPush': 'HTTP Push', 'httpPushDataDropped': 'HTTP Push : Données perdues', 'skipWriting': "Diffusion Uniquement, Pas d'Enregistrement Local", 'mqtt': 'MQTT', 'mqttPush': 'MQTT Push', 'mqttPushDataDropped': 'MQTT Push : Données perdues', 'pushInterruptionNotificationBody': 'Les données ne passent pas. Vérifiez votre connexion et votre serveur.', 'mqttSubscribe': 'MQTT Subscribe', 'meshtasticPush': 'Meshtastic Push', 'meshtasticPushLastSent': 'Meshtastic Push (dernier envoi %{time})', 'coordinatesCloaked': 'Coordonnées masquées', 'checkpointEnabledHour': 'Checkpoint activé toutes les heures', 'checkpointEnabledHours': 'Checkpoint activé toutes les %{value} heures', 'checkpointEnabledSchedule': 'Checkpoint activé : %{value}', 'ntpEnabled': 'NTP activé', 'locationPrewarming': 'Préchauffage de Location (En attente)', 'locationPrewarmingAccuracy': 'Préchauffage de Location (±%{accuracy} m)', 'oneRuleEnabled': '1 rè
  567027:         r3 = {'studyActive': 'Étude active', 'studyActiveMessage': 'Participation à "%{studyName}". Les paramètres sont prescrits. Appuyez pour plus d\'informations.', 'studySettingsLocked': "La configuration ici est prescrite par l'investigateur. Quittez l'étude pour modifier ces paramètres.", 'exporting': "Exportation de l'enregistrement...", 'uploading': "Téléchargement de l'enregistrement : %{progress}%", 'keepAppOpen': "Gardez l'application ouverte jusqu'à ce que le téléchargement soit terminé."};
  567028:         r1[93] = r3;
  567029:         r3 = {'inertialSensors': 'Capteurs inertiels', 'nonInertialSensors': 'Capteurs non inertiels', 'vision': 'Vision', 'watch': 'Montre', 'otherSensors': 'Autres capteurs', 'deviceProperties': "Propriétés de l'appareil", 'bluetoothBeacons': 'Balises Bluetooth'};
  567030:         r1[94] = r3;
  567031:         r2[17] = r1;
  567032:         r1 = {'language': 'Langue', 'troubleshooting': 'Pour le dépannage, appuyez pour visiter tszheichoi.com/sensorloggerhelp', 'resetToDefaults': 'Réinitialiser aux valeurs par défaut', 'restoreSettingsTitle': 'Restaurer les paramètres par défaut', 'restoreSettingsMessage': 'Voulez-vous vraiment restaurer tous les paramètres par défaut ? Les données collectées ne seront pas affectées.', 'restore': 'Restaurer', 'sendPhotos': 'Envoyer les images', 'sendPhotosSubtitle': "Inclure les images dans les données lorsque la caméra est activée. Images encodées en chaîne base64 des octets JPEG. Le mode vidéo n'est pas pris en charge.", 'streamDescription': "Pendant l'enregistrement, les données sont diffusées vers Sensor Logger Cloud, où vous pouvez les suivre en direct dans Mission Control et les télécharger sous forme de fichiers zip horaires, pendant et après l'enregistrement.", 'streamEnableSubtitle': 'Chaque enregistrement obtient un lien privé vers son Stream. Toute personne disposant du lien peut le voir, et il est décompté de votre stockage cloud.', 'streamSendImagesSubtitle': "Inclur
  567033:         r3 = {'enable': 'Activer Stream', 'storageExplanation': 'Les Streams stockés sont décomptés de votre stockage cloud.', 'tipAccess': 'Regardez en direct en ligne dans Mission Control. Téléchargez les fichiers horaires ou accédez à tout avec une API.', 'tipPrivacy': "Les Streams sont privés, mais toute personne disposant du lien peut les voir, pendant et après. Réinitialisez le lien pour révoquer l'accès.", 'tipStorage': "Si votre stockage cloud est plein, la diffusion s'arrête mais votre enregistrement continue.", 'tipConnection': 'Si la connexion est perdue, quelques minutes de données sont mises en tampon et envoyées à son retour. La copie locale est toujours complète.', 'learnMore': 'En savoir plus sur les Streams'};
  567034:         r1[12] = r3;
  567035:         r3 = {'recordingMechanism': "Mécanisme d'enregistrement", 'recordingWorkflow': "Flux de travail d'enregistrement", 'timestamps': 'Horodatages', 'clock': 'Horloge', 'microphone': 'Microphone', 'location': 'Localisation', 'bluetooth': 'Bluetooth', 'customDecoders': 'Décodeurs personnalisés', 'additionalData': 'Données supplémentaires', 'camera': 'Caméra', 'watch': 'Apple Watch', 'checkpoint': 'Point de contrôle', 'standardisation': 'Standardisation', 'httpPush': 'HTTP Push', 'mqttPublishing': 'Publication MQTT', 'mqttSubscription': 'Abonnement MQTT', 'pushInterruptions': 'Interruptions', 'meshtastic': 'Meshtastic', 'samplingFrequencies': "Fréquences d'échantillonnage", 'samplingReference': "Référence d'échantillonnage", 'sensorSections': 'Sections de capteurs', 'annotationPresets': "Préréglages d'annotations", 'exportShareRestore': 'Exporter, partager et restaurer', 'deviceSettings': "Paramètres de l'appareil", 'language': 'Langue', 'manageStreams': 'Gérer les Streams', 'streamTips': 'Conseils Stream', 'audioIndicator': 'Indicateur Audio'};
  567036:         r1[16] = r3;
  567037:         r3 = {'confirmBeforeEnding': 'Confirmer avant de terminer', 'confirmBeforeEndingSubtitle': 'Affiche une boîte de dialogue lors de l\'appui sur le bouton "Terminer l\'enregistrement" pour éviter les entrées accidentelles.', 'smartName': 'Nom intelligent', 'smartNameSubtitle': "Nomme automatiquement les enregistrements en fonction de l'emplacement, si le capteur de localisation est activé.", 'keepAwake': 'Garder actif', 'keepAwakeSubtitle': "Garde l'écran allumé et empêche le verrouillage de l'appareil. Utile pour les enregistrements de caméra et Bluetooth qui peuvent ne pas fonctionner en arrière-plan.", 'keepAwakeOff': 'Désactivé', 'keepAwakeOn': 'Activé', 'keepAwakeOnDim': 'Activé et atténué', 'keepAwakeOnBlack': 'Activé et noir', 'proximityLock': 'Verrouillage de proximité', 'proximityLockSubtitle': "Éteint l'écran, même si Garder actif est activé, pendant l'enregistrement lorsque le capteur de proximité est déclenché. Évitez les entrées accidentelles et économisez la batterie lorsque le téléphone est dans la poche. Se comporte sinon comme si l'écran était allumé.", 'inline
  567038:         r1[17] = r3;
  567039:         r3 = {'workflow': 'Flux de travail', 'workflowSubtitle': "En mode classique, les données sont enregistrées en arrière-plan pour la gestion et l'exportation à la fin d'un enregistrement. En mode intégré, vous serez invité à renommer et exporter. Les données sont toujours enregistrées. Les enregistrements terminés sur l'application de la montre suivent toujours le flux de travail classique.", 'workflowClassic': 'Classique', 'workflowIntegrated': 'Intégré', 'cacheNames': 'Mettre en cache les noms', 'cacheNamesSubtitle': "Lorsqu'un enregistrement est nommé dans le flux de travail intégré, met en cache le nom et l'emplacement afin que les futurs enregistrements effectués dans un rayon d'environ 100 m l'utilisent par défaut.", 'cannotChangeInStudy': 'Vous ne pouvez pas modifier les paramètres de flux de travail pendant une étude.'};
  567040:         r1[18] = r3;
  567041:         r3 = {'humanReadable': 'Lisible', 'humanReadableSubtitle': "Les nanosecondes d'époque et les secondes écoulées sont toujours enregistrées. Enregistrer également les horodatages dans un format lisible.", 'humanReadableSubscription': "Vous avez besoin d'un abonnement payant pour activer les horodatages lisibles. Sinon, vous pouvez analyser les horodatages d'époque en post-traitement vous-même.", 'timestampFormat': "Format d'horodatage", 'timestampFormatSubtitle': "Si la colonne d'horodatage doit être en heure locale ou UTC."};
  567042:         r1[19] = r3;
  567043:         r3 = {'infoText': 'Choisissez comment les horodatages sont générés pour les mesures.', 'deviceClockSubtitle': "Utiliser l'horloge de l'appareil pour les horodatages. Peut dériver au fil du temps ou varier entre les appareils.", 'networkTimeProtocolSubtitle': 'Synchroniser les horodatages avec un serveur Network Time Protocol (NTP). Utile pour aligner les mesures entre les appareils.', 'ntpSubscription': "Vous avez besoin d'un abonnement payant pour activer la synchronisation NTP."};
  567044:         r1[20] = r3;
  567045:         r3 = {'checkpoint': 'Activer le point de contrôle', 'checkpointSubtitle': "Les enregistrements seront automatiquement découpés à l'intervalle spécifié, sans interruption.", 'interval': 'Intervalle', 'hour': '1 heure', 'hours': '{{value}} heures', 'backupCallout': 'À utiliser avec Sauvegarde pour découper et téléverser automatiquement les longs enregistrements, sans aucune étape manuelle.', 'mode': 'Moment', 'modeRelative': 'Relatif', 'modeTimeOfDay': 'Heure de la journée', 'modeSubtitle': "Dans Relatif, l'intervalle est compté à partir du début de l'enregistrement. Dans Heure de la journée, l'intervalle est compté à partir de minuit à l'heure locale de cet appareil.", 'scheduleDay': 'à minuit', 'scheduleHalfDay': 'à minuit et à midi', 'scheduleHour': 'à chaque heure pile', 'scheduleEvery': 'toutes les {{value}} heures à partir de minuit'};
  567046:         r1[21] = r3;
  567047:         r3 = {'startStopTone': 'Tonalité Début & Fin', 'startStopToneSubtitle': "Joue un son lorsque l'enregistrement commence et s'arrête.", 'previewStart': "Début d'Enregistrement", 'previewStop': "Fin d'Enregistrement", 'intervalTone': "Rappel d'Intervalle", 'intervalToneSubtitle': "Joue un son périodique pendant l'enregistrement comme rappel. Peut interférer avec le capteur microphone.", 'toneType': 'Type de Tonalité', 'preview': 'Aperçu du Son', 'sec': '{{value}}s', 'min': '{{value}}m', 'custom': 'Personnalisé', 'change': 'Modifier', 'everySeconds': 'Toutes les {{value}} secondes', 'everyMinutes': 'Toutes les {{value}} minutes', 'intervalPromptTitle': 'Intervalle (secondes)', 'intervalPromptMessage': 'Entrez un intervalle entre 1 et 86 400 secondes (24 heures).', 'invalidInterval': 'Intervalle Invalide', 'invalidIntervalMessage': 'Veuillez entrer un nombre entier entre 1 et 86 400.'};
  567048:         r1[22] = r3;
  567049:         r3 = {'uncalibratedValues': 'Valeurs non calibrées', 'uncalibratedValuesSubtitle': "Choisissez quels flux de l'accéléromètre, du gyroscope et du magnétomètre sont enregistrés. Non Calibré enregistre les valeurs brutes pour le post-traitement de bas niveau ou la fusion personnalisée. Les autres capteurs et les flux fusionnés comme l'orientation et la gravité ne sont pas affectés.", 'calibratedOnly': 'Calibré Seul', 'both': 'Les Deux', 'uncalibratedOnly': 'Non Calibré Seul', 'uncalibratedOnlyWarning': 'Les flux calibrés ne sont pas enregistrés. La plupart des outils attendent ces fichiers.', 'uncalibratedUnavailableWarning': "Cet appareil n'a pas d'accéléromètre non calibré, donc aucune donnée d'accéléromètre ne sera enregistrée. Choisissez Les Deux ou Calibré Seul.", 'additionalLocationData': 'Données de localisation supplémentaires', 'additionalLocationDataSubtitle': 'Par défaut, seule la localisation fusionnée est enregistrée. Enregistre des mesures supplémentaires uniquement GPS et uniquement réseau.', 'learnMoreLocation': 'En savoir plus sur les données de localisation', '
  567050:         r1[23] = r3;
  567051:         r3 = {'highRateMotion': 'Mouvement du poignet haute fréquence', 'highRateMotionSubtitle': "Uniquement sur les modèles d'Apple Watch les plus récents. Mouvement du poignet à fréquence plus élevée et données non calibrées à fréquence encore plus élevée. Fichiers plus volumineux et consommation de batterie accrue.", 'learnMoreHighRateMotion': 'En savoir plus sur le mouvement du poignet haute fréquence'};
~~~

### Hit 15: pseudo-source line 567272

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
  567260:         r1[1] = r3;
  567261:         r2[41] = r1;
  567262:         r1 = a4;
  567263:         r1['exports'] = r2;
  567264:         r0 = undefined;
  567265:         return r0;
  567266:     };
  567267:     r3 = r8.bind(r2)(r3, r7, r6);
  567268:     r8 = r0.__d;
  567269:     r7 = 1557;
  567270:     r6 = new Array(0);
  567271:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
  567272:         r2 = {'screenTitle': null, 'quickActions': null, 'common': null, 'license': null, 'validation': null, 'api': null, 'stories': null, 'addStory': null, 'storyTemplate': null, 'storyWizard': null, 'createStory': null, 'cloudUpload': null, 'appIconScreen': null, 'storyDetails': null, 'recordings': null, 'about': null, 'sensorSettings': null, 'logger': null, 'settings': null, 'settingsSections': null, 'exportFormats': null, 'detailsScreen': null, 'addStudy': null, 'joinStudy': null, 'sandbox': null, 'citations': null, 'studyDetail': null, 'exportScreen': null, 'tagsScreen': null, 'studiesScreen': null, 'sensors': null, 'stateAlerts': null, 'plotsScreen': null, 'deepLinks': null, 'cloudScreen': null, 'backupsScreen': null, 'healthCheck': null, 'skills': null, 'fileServer': null, 'liveActivity': null, 'stream': null, 'emojiPicker': null};
  567273:         r1 = {'logger': 'Registrador', 'recordings': 'Gravações', 'studies': 'Estudos', 'stories': 'Histórias', 'about': 'Sobre', 'settings': 'Configurações', 'viewSensor': 'Visualizar Sensor', 'details': 'Detalhes', 'settingsPreview': 'Visualização de Configurações', 'questionnaire': 'Questionário', 'whatsNew': 'Novidades', 'plot': 'Gráfico', 'tags': 'Tags', 'subscribe': 'Assinar', 'appIcon': 'Ícone do App', 'export': 'Exportar', 'addStudy': 'Adicionar Estudo', 'studyDetail': 'Detalhes do Estudo', 'aggregationSettings': 'Configurações de Agregação', 'parquetSettings': 'Configurações do Parquet', 'joinStudy': 'Participar de Estudo', 'allSettings': 'Todas as Configurações', 'mapSelector': 'Seletor de Mapa', 'console': 'Console', 'cloud': 'Nuvem', 'cloudRecording': 'Gravação em Nuvem', 'cloudRecordingUpload': 'Upload de Gravação em Nuvem', 'storyDetails': 'Detalhes da História', 'addStory': 'Adicionar História', 'createStory': 'Criar História', 'storyTemplate': 'Modelo de História', 'storyTemplateDetails': 'Detalhes do Modelo de História', 'storyWizard': 'Assistente de História', 'info
  567274:         r2[0] = r1;
  567275:         r1 = {'toggleRecording': 'Alternar Gravação', 'toggleRecordingSubtitle': 'Iniciar ou Encerrar Gravação', 'joinStudy': 'Participar de Estudo', 'joinStudySubtitle': 'Com Código ou QR Code', 'dontDeleteMe': 'Espere! Não Me Exclua!', 'problemsHelp': 'Problemas? Podemos Ajudar!', 'hereToHelp': 'Estamos Aqui Para Ajudar'};
  567276:         r2[1] = r1;
  567277:         r1 = {'saveAsImage': 'Salvar como imagem', 'cancel': 'Cancelar', 'ok': 'OK', 'delete': 'Excluir', 'done': 'Concluído', 'tags': 'Tags', 'export': 'Exportar', 'select': 'Selecionar', 'selectAll': 'Tudo', 'add': 'Adicionar', 'later': 'Depois', 'continue': 'Continuar', 'continueToApp': 'Continuar para o app', 'openSettings': 'Abrir Configurações', 'upgrade': 'Atualizar', 'error': 'Erro', 'discard': 'Descartar', 'upload': 'Enviar', 'success': 'Sucesso'};
  567278:         r2[2] = r1;
  567279:         r1 = {'activated': 'Licença Ativada', 'activatedMessage': 'Sua licença foi ativada'};
  567280:         r2[3] = r1;
  567281:         r1 = {'requiredField': 'Este campo é obrigatório e não pode estar vazio.'};
  567282:         r2[4] = r1;
  567283:         r1 = {'noInternet': 'Você não está conectado à internet.', 'genericError': 'Ocorreu um erro. Por favor, tente novamente mais tarde.', 'uploadError': 'Ocorreu um erro durante o upload: %{error}'};
  567284:         r2[5] = r1;
  567285:         r1 = {'storiesTab': 'Histórias', 'recordingsTab': 'Gravações', 'create': 'Criar', 'upload': 'Fazer Upload', 'connectToInternet': 'Conectar à Internet', 'noConnectionSubtitle': 'Não é possível carregar histórias e gravações sem conexão.', 'whatAreStories': 'O que são Histórias?', 'whatBullet1': 'Visualize gravações como gráficos', 'whatBullet2': 'Compartilhe facilmente pela web', 'whatBullet3': 'Processe dados com mínima programação', 'tellStoriesWithData': 'Conte Histórias com Dados', 'tellStoriesSubtitle': 'Crie histórias baseadas em dados com suas gravações e compartilhe-as na web.', 'foundStories': 'Encontradas %{count} %{noun} que você possui. Crie mais do zero, duplique uma existente ou comece com um modelo.', 'storyNounSingular': 'História', 'storyNounPlural': 'Histórias', 'learnTo': 'Aprenda a:', 'uploadRecordings': 'Fazer Upload das Gravações', 'uploadRecordingsSubtitle': 'Faça upload das gravações para o Sensor Logger Cloud para usar em Histórias.', 'uploaded': 'Upload feito %{date}', 'recorded': 'Gravado %{date}'};
  567286:         r2[6] = r1;
~~~

### Hit 16: pseudo-source line 567320

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
  567308:         r2[16] = r1;
  567309:         r1 = {'startRecording': 'Iniciar Gravação', 'end': 'Encerrar', 'endRecording': 'Fim gravação', 'paused': 'Pausado', 'seconds': 'segundos', 'note': 'Nota:', 'httpPush': 'HTTP Push', 'httpPushDataDropped': 'HTTP Push: Dados descartados', 'skipWriting': 'Apenas Transmitir, Sem Gravação Local', 'mqtt': 'MQTT', 'mqttPush': 'MQTT Push', 'mqttPushDataDropped': 'MQTT Push: Dados descartados', 'pushInterruptionNotificationBody': 'Os dados não estão chegando. Verifique sua conexão e seu servidor.', 'mqttSubscribe': 'MQTT Subscribe', 'meshtasticPush': 'Meshtastic Push', 'meshtasticPushLastSent': 'Meshtastic Push (último envio %{time})', 'coordinatesCloaked': 'Coordenadas ocultas', 'checkpointEnabledHour': 'Checkpoint ativado a cada hora', 'checkpointEnabledHours': 'Checkpoint ativado a cada %{value} horas', 'checkpointEnabledSchedule': 'Checkpoint ativado: %{value}', 'ntpEnabled': 'NTP ativado', 'locationPrewarming': 'Pré-aquecimento de Location (Aguardando)', 'locationPrewarmingAccuracy': 'Pré-aquecimento de Location (±%{accuracy} m)', 'oneRuleEnabled': '1 regra ativada', 'nRulesEnable
  567310:         r3 = {'studyActive': 'Estudo Ativo', 'studyActiveMessage': 'Participando em "%{studyName}". As configurações são prescritas. Toque para mais.', 'studySettingsLocked': 'A configuração aqui é prescrita pelo investigador. Saia do estudo para alterar estas definições.', 'exporting': 'Exportando Gravação...', 'uploading': 'Enviando Gravação: %{progress}%', 'keepAppOpen': 'Mantenha o app aberto até que o upload seja concluído.'};
  567311:         r1[93] = r3;
  567312:         r3 = {'inertialSensors': 'Sensores Inerciais', 'nonInertialSensors': 'Sensores Não Inerciais', 'vision': 'Visão', 'watch': 'Relógio', 'otherSensors': 'Outros Sensores', 'deviceProperties': 'Propriedades do Dispositivo', 'bluetoothBeacons': 'Beacons Bluetooth'};
  567313:         r1[94] = r3;
  567314:         r2[17] = r1;
  567315:         r1 = {'language': 'Idioma', 'troubleshooting': 'Para solução de problemas, toque para visitar tszheichoi.com/sensorloggerhelp', 'resetToDefaults': 'Redefinir para Padrões', 'restoreSettingsTitle': 'Restaurar configurações padrão', 'restoreSettingsMessage': 'Tem certeza de que deseja restaurar todas as configurações para os padrões? Os dados coletados não serão afetados.', 'restore': 'Restaurar', 'sendPhotos': 'Enviar imagens', 'sendPhotosSubtitle': 'Incluir imagens nos dados quando a câmera estiver ativada. Imagens codificadas em string base64 dos bytes JPEG. O modo de vídeo não é suportado.', 'streamDescription': 'Durante a gravação, os dados são transmitidos para o Sensor Logger Cloud, onde você pode acompanhá-los ao vivo no Mission Control e baixá-los como arquivos zip por hora, durante e depois da gravação.', 'streamEnableSubtitle': 'Cada gravação recebe um link privado para seu Stream. Qualquer pessoa com o link pode vê-lo, e ele conta para o seu armazenamento em nuvem.', 'streamSendImagesSubtitle': 'Incluir imagens no Stream quando a câmera estiver ativada. O modo de ví
  567316:         r3 = {'enable': 'Ativar Stream', 'storageExplanation': 'Os Streams armazenados contam para o seu armazenamento em nuvem.', 'tipAccess': 'Assista ao vivo online no Mission Control. Baixe os arquivos por hora ou acesse tudo com uma API.', 'tipPrivacy': 'Os Streams são privados, mas qualquer pessoa com o link pode vê-los, durante e depois. Redefina o link para revogar o acesso.', 'tipStorage': 'Se o seu armazenamento em nuvem encher, a transmissão para, mas sua gravação continua.', 'tipConnection': 'Se a conexão cair, alguns minutos de dados ficam em buffer e são enviados quando ela voltar. A cópia local está sempre completa.', 'learnMore': 'Saiba mais sobre Streams'};
  567317:         r1[12] = r3;
  567318:         r3 = {'recordingMechanism': 'Mecanismo de Gravação', 'recordingWorkflow': 'Fluxo de Trabalho de Gravação', 'timestamps': 'Timestamps', 'clock': 'Relógio', 'microphone': 'Microfone', 'location': 'Localização', 'bluetooth': 'Bluetooth', 'customDecoders': 'Decodificadores Personalizados', 'additionalData': 'Dados Adicionais', 'camera': 'Câmera', 'watch': 'Apple Watch', 'checkpoint': 'Ponto de Verificação', 'standardisation': 'Padronização', 'httpPush': 'HTTP Push', 'mqttPublishing': 'Publicação MQTT', 'mqttSubscription': 'Assinatura MQTT', 'pushInterruptions': 'Interrupções', 'meshtastic': 'Meshtastic', 'samplingFrequencies': 'Frequências de Amostragem', 'samplingReference': 'Referência de Amostragem', 'sensorSections': 'Seções de Sensores', 'annotationPresets': 'Predefinições de Anotações', 'exportShareRestore': 'Exportar, Compartilhar e Restaurar', 'deviceSettings': 'Configurações do Dispositivo', 'language': 'Idioma', 'manageStreams': 'Gerenciar Streams', 'streamTips': 'Dicas de Stream', 'audioIndicator': 'Indicador de Áudio'};
  567319:         r1[16] = r3;
  567320:         r3 = {'confirmBeforeEnding': 'Confirmar Antes de Encerrar', 'confirmBeforeEndingSubtitle': 'Exibe um diálogo ao tocar no botão "Encerrar Gravação" para evitar entradas acidentais.', 'smartName': 'Nome Inteligente', 'smartNameSubtitle': 'Nomeia automaticamente as gravações com base na localização, se o sensor de Localização estiver habilitado.', 'keepAwake': 'Manter Ativo', 'keepAwakeSubtitle': 'Mantém a tela ligada e evita que o dispositivo bloqueie. Útil para gravações de Câmera e Bluetooth que podem não funcionar em segundo plano.', 'keepAwakeOff': 'Desligado', 'keepAwakeOn': 'Ligado', 'keepAwakeOnDim': 'Ligado e Escurecido', 'keepAwakeOnBlack': 'Ligado e Preto', 'proximityLock': 'Bloqueio de Proximidade', 'proximityLockSubtitle': 'Desliga a tela, mesmo que Manter Ativo esteja ligado, durante a gravação quando o sensor de proximidade é acionado. Evita entradas acidentais e economiza bateria quando o telefone está no bolso. Caso contrário, se comporta como se a tela estivesse ligada.', 'inlinePreview': 'Visualização Inline', 'inlinePreviewSubtitle': 'Exibe dados do sensor ao
  567321:         r1[17] = r3;
  567322:         r3 = {'workflow': 'Fluxo de Trabalho', 'workflowSubtitle': 'No modo clássico, os dados são salvos em segundo plano para gerenciamento e exportação quando uma gravação termina. No modo integrado, você será solicitado a renomear e exportar. Os dados são sempre salvos independentemente. Gravações encerradas no app do relógio sempre seguem o fluxo de trabalho clássico.', 'workflowClassic': 'Clássico', 'workflowIntegrated': 'Integrado', 'cacheNames': 'Armazenar Nomes em Cache', 'cacheNamesSubtitle': 'Quando uma gravação é nomeada no fluxo de trabalho Integrado, armazena o nome e localização em cache para que futuras gravações feitas dentro de ~100m usem-no como padrão.', 'cannotChangeInStudy': 'Você não pode alterar as configurações de fluxo de trabalho enquanto estiver em um estudo.'};
  567323:         r1[18] = r3;
  567324:         r3 = {'humanReadable': 'Legível', 'humanReadableSubtitle': 'Nanossegundos de época e segundos decorridos são sempre registrados. Registrar adicionalmente carimbos de data/hora em formato legível.', 'humanReadableSubscription': 'Você precisa de uma assinatura paga para habilitar carimbos de data/hora legíveis. Alternativamente, você pode analisar os carimbos de data/hora de época no pós-processamento por conta própria.', 'timestampFormat': 'Formato do carimbo de data/hora', 'timestampFormatSubtitle': 'Se a coluna de carimbo de data/hora deve estar em hora local ou UTC.'};
  567325:         r1[19] = r3;
  567326:         r3 = {'infoText': 'Escolha como os carimbos de data/hora são gerados para as medições.', 'deviceClockSubtitle': 'Usar o relógio do dispositivo para carimbos de data/hora. Pode apresentar desvios ao longo do tempo ou variar entre dispositivos.', 'networkTimeProtocolSubtitle': 'Sincronizar carimbos de data/hora com um servidor Network Time Protocol (NTP). Útil para alinhar medições entre dispositivos.', 'ntpSubscription': 'Você precisa de uma assinatura paga para habilitar a sincronização de tempo NTP.'};
  567327:         r1[20] = r3;
  567328:         r3 = {'checkpoint': 'Ativar Ponto de Verificação', 'checkpointSubtitle': 'As gravações serão divididas automaticamente no intervalo especificado, sem interrupção.', 'interval': 'Intervalo', 'hour': '1 hora', 'hours': '{{value}} horas', 'backupCallout': 'Use junto com Backup para dividir e enviar gravações longas automaticamente, sem etapas manuais.', 'mode': 'Momento', 'modeRelative': 'Relativo', 'modeTimeOfDay': 'Hora do Dia', 'modeSubtitle': 'Em Relativo, o intervalo é contado a partir do início da gravação. Em Hora do Dia, o intervalo é contado a partir da meia-noite no horário local deste dispositivo.', 'scheduleDay': 'à meia-noite', 'scheduleHalfDay': 'à meia-noite e ao meio-dia', 'scheduleHour': 'a cada hora em ponto', 'scheduleEvery': 'a cada {{value}} horas a partir da meia-noite'};
  567329:         r1[21] = r3;
  567330:         r3 = {'startStopTone': 'Tom de Início e Parada', 'startStopToneSubtitle': 'Toca um som quando a gravação começa e para.', 'previewStart': 'Início da Gravação', 'previewStop': 'Fim da Gravação', 'intervalTone': 'Lembrete de Intervalo', 'intervalToneSubtitle': 'Toca um tom periódico durante a gravação como lembrete. Pode interferir com o sensor de microfone.', 'toneType': 'Tipo de Tom', 'preview': 'Pré-visualizar Tom', 'sec': '{{value}}s', 'min': '{{value}}m', 'custom': 'Personalizado', 'change': 'Alterar', 'everySeconds': 'A cada {{value}} segundos', 'everyMinutes': 'A cada {{value}} minutos', 'intervalPromptTitle': 'Intervalo (segundos)', 'intervalPromptMessage': 'Insira um intervalo entre 1 e 86.400 segundos (24 horas).', 'invalidInterval': 'Intervalo Inválido', 'invalidIntervalMessage': 'Insira um número inteiro entre 1 e 86.400.'};
  567331:         r1[22] = r3;
  567332:         r3 = {'uncalibratedValues': 'Valores Não Calibrados', 'uncalibratedValuesSubtitle': 'Escolha quais fluxos do acelerómetro, giroscópio e magnetómetro são guardados. Não Calibrado regista valores brutos para pós-processamento de baixo nível ou fusão personalizada. Os outros sensores e fluxos fundidos como orientação e gravidade não são afetados.', 'calibratedOnly': 'Só Calibrado', 'both': 'Ambos', 'uncalibratedOnly': 'Só Não Calibrado', 'uncalibratedOnlyWarning': 'Os fluxos calibrados não são guardados. A maioria das ferramentas espera estes ficheiros.', 'uncalibratedUnavailableWarning': 'Este dispositivo não tem acelerómetro não calibrado, por isso não serão gravados quaisquer dados do acelerómetro. Escolha Ambos ou Só Calibrado.', 'additionalLocationData': 'Dados de Localização Adicionais', 'additionalLocationDataSubtitle': 'Por padrão, apenas a localização fundida é registrada. Registra medições adicionais apenas do GPS e apenas da rede.', 'learnMoreLocation': 'Saiba Mais Sobre Dados de Localização', 'additionalOrientationData': 'Dados de Orientação Adicionais', 'additionalO
  567333:         r1[23] = r3;
  567334:         r3 = {'highRateMotion': 'Movimento do Pulso de Alta Frequência', 'highRateMotionSubtitle': 'Apenas nos modelos mais recentes do Apple Watch. Movimento do pulso a uma frequência mais alta e dados não calibrados a uma frequência ainda mais alta. Ficheiros maiores e maior consumo de bateria.', 'learnMoreHighRateMotion': 'Saiba Mais Sobre Movimento do Pulso de Alta Frequência'};
~~~

### Hit 17: pseudo-source line 567555

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
  567543:         r1[1] = r3;
  567544:         r2[41] = r1;
  567545:         r1 = a4;
  567546:         r1['exports'] = r2;
  567547:         r0 = undefined;
  567548:         return r0;
  567549:     };
  567550:     r3 = r8.bind(r2)(r3, r7, r6);
  567551:     r8 = r0.__d;
  567552:     r7 = 1558;
  567553:     r6 = new Array(0);
  567554:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
  567555:         r2 = {'screenTitle': null, 'quickActions': null, 'common': null, 'license': null, 'validation': null, 'api': null, 'stories': null, 'addStory': null, 'storyTemplate': null, 'storyWizard': null, 'createStory': null, 'cloudUpload': null, 'appIconScreen': null, 'storyDetails': null, 'recordings': null, 'about': null, 'sensorSettings': null, 'plotsScreen': null, 'logger': null, 'settings': null, 'settingsSections': null, 'exportFormats': null, 'detailsScreen': null, 'addStudy': null, 'joinStudy': null, 'sandbox': null, 'citations': null, 'studyDetail': null, 'exportScreen': null, 'tagsScreen': null, 'studiesScreen': null, 'sensors': null, 'stateAlerts': null, 'deepLinks': null, 'cloudScreen': null, 'backupsScreen': null, 'healthCheck': null, 'skills': null, 'fileServer': null, 'liveActivity': null, 'stream': null, 'emojiPicker': null};
  567556:         r1 = {'logger': '로거', 'recordings': '녹화', 'studies': '연구', 'stories': '스토리', 'about': '정보', 'settings': '설정', 'viewSensor': '센서 보기', 'details': '세부정보', 'settingsPreview': '설정 미리보기', 'questionnaire': '설문조사', 'whatsNew': '새로운 기능', 'plot': '그래프', 'tags': '태그', 'subscribe': '구독', 'appIcon': '앱 아이콘', 'export': '내보내기', 'addStudy': '연구 추가', 'studyDetail': '연구 상세정보', 'aggregationSettings': '집계 설정', 'parquetSettings': 'Parquet 설정', 'joinStudy': '연구 참여', 'allSettings': '모든 설정', 'mapSelector': '지도 선택기', 'console': '콘솔', 'cloud': '클라우드', 'cloudRecording': '클라우드 녹화', 'cloudRecordingUpload': '클라우드 업로드', 'storyDetails': '스토리 상세정보', 'addStory': '스토리 추가', 'createStory': '스토리 생성', 'storyTemplate': '스토리 템플릿', 'storyTemplateDetails': '템플릿 상세정보', 'storyWizard': '스토리 마법사', 'infoEditor': '정보 편집기', 'update': '업데이트', 'createStudy': '연구 만들기', 'rulesEditor': '규칙 편집기', 'rulesGallery': '규칙 갤러리', 'rulesHelp': '규칙 도움말', 'rulesSettings': '규칙 설정', 'ruleTrigger': '규칙 트리거', 'notificationEditor': '알림 편집기', 'healthCheck': '헬스 체크', 'fileServer': '파일 서버', 'skills': 'AI 및 MCP', 'citations': '인용'};
  567557:         r2[0] = r1;
  567558:         r1 = {'toggleRecording': '녹화 전환', 'toggleRecordingSubtitle': '녹화 시작 또는 종료', 'joinStudy': '연구 참여', 'joinStudySubtitle': '코드 또는 QR 코드로', 'dontDeleteMe': '기다려! 삭제하지 마세요!', 'problemsHelp': '문제가 있나요? 도와드릴게요!', 'hereToHelp': '언제든 도와드립니다'};
  567559:         r2[1] = r1;
  567560:         r1 = {'saveAsImage': '이미지로 저장', 'cancel': '취소', 'ok': '확인', 'delete': '삭제', 'done': '완료', 'tags': '태그', 'export': '내보내기', 'select': '선택', 'selectAll': '모두 선택', 'add': '추가', 'later': '나중에', 'continue': '계속', 'continueToApp': '앱으로 계속', 'openSettings': '설정 열기', 'upgrade': '업그레이드', 'error': '오류', 'discard': '폐기', 'upload': '업로드', 'success': '성공'};
  567561:         r2[2] = r1;
  567562:         r1 = {'activated': '라이선스 활성화됨', 'activatedMessage': '라이선스가 활성화되었습니다'};
  567563:         r2[3] = r1;
  567564:         r1 = {'requiredField': '이 필드는 필수이며 비워둘 수 없습니다.'};
  567565:         r2[4] = r1;
  567566:         r1 = {'noInternet': '인터넷에 연결되어 있지 않습니다.', 'genericError': '오류가 발생했습니다. 나중에 다시 시도해 주세요.', 'uploadError': '업로드 중 오류가 발생했습니다: %{error}'};
  567567:         r2[5] = r1;
  567568:         r1 = {'storiesTab': '스토리', 'recordingsTab': '녹화', 'create': '만들기', 'upload': '업로드', 'connectToInternet': '인터넷에 연결', 'noConnectionSubtitle': '연결 없이는 스토리와 녹화를 불러올 수 없습니다.', 'whatAreStories': '스토리란?', 'whatBullet1': '녹화를 차트로 시각화', 'whatBullet2': '웹에서 간편하게 공유', 'whatBullet3': '최소한의 코딩으로 데이터 처리', 'tellStoriesWithData': '데이터로 스토리 만들기', 'tellStoriesSubtitle': '녹화로 데이터 기반 스토리를 만들고 웹에서 공유하세요.', 'foundStories': '소유한 %{count}개의 %{noun}을(를) 찾았습니다. 새로 만들거나, 기존 것을 복제하거나, 템플릿으로 시작하세요.', 'storyNounSingular': '스토리', 'storyNounPlural': '스토리', 'learnTo': '배우기:', 'uploadRecordings': '녹화 업로드', 'uploadRecordingsSubtitle': '스토리에서 사용하기 위해 녹화를 Sensor Logger Cloud에 업로드합니다.', 'uploaded': '업로드됨 %{date}', 'recorded': '녹화됨 %{date}'};
  567569:         r2[6] = r1;
~~~

### Hit 18: pseudo-source line 567605

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
  567593:         r2[17] = r1;
  567594:         r1 = {'startRecording': '녹화 시작', 'end': '종료', 'endRecording': '녹화 종료', 'paused': '일시정지', 'seconds': '초', 'note': '참고:', 'httpPush': 'HTTP 푸시', 'httpPushDataDropped': 'HTTP 푸시: 데이터 누락됨', 'skipWriting': '스트리밍만, 로컬 녹음 없음', 'mqtt': 'MQTT', 'mqttPush': 'MQTT 푸시', 'mqttPushDataDropped': 'MQTT 푸시: 데이터 누락됨', 'pushInterruptionNotificationBody': '데이터가 전달되지 않고 있습니다. 연결과 서버를 확인하세요.', 'mqttSubscribe': 'MQTT 구독', 'meshtasticPush': 'Meshtastic 푸시', 'meshtasticPushLastSent': 'Meshtastic 푸시 (마지막 전송 %{time})', 'coordinatesCloaked': '좌표 숨김', 'checkpointEnabledHour': '체크포인트 활성화 (매시간)', 'checkpointEnabledHours': '체크포인트 활성화 (%{value}시간마다)', 'checkpointEnabledSchedule': '%{value} 체크포인트 활성화', 'ntpEnabled': 'NTP 활성화', 'locationPrewarming': 'Location 예열 (대기 중)', 'locationPrewarmingAccuracy': 'Location 예열 (±%{accuracy} m)', 'oneRuleEnabled': '1개 규칙 활성화', 'nRulesEnabled': '%{count}개 규칙 활성화', 'endRecordingConfirm': '이 녹화 세션을 종료하시겠습니까?', 'continueRecording': '녹화 계속', 'recordingTapToWake': '녹화 중 (탭하여 깨우기)', 'endNow': '지금 종료', 'renameRecording': '녹화 이름 변경', 'saveAndExport': '저장 및 내보내기', 'annotations': '주석',
  567595:         r3 = {'studyActive': '연구 활성', 'studyActiveMessage': '"%{studyName}"에 참여 중. 설정이 지정되었습니다. 자세히 알아보려면 탭하세요.', 'studySettingsLocked': '이 설정은 연구자가 지정한 것입니다. 변경하려면 연구를 탈퇴하세요.', 'exporting': '녹화 내보내는 중...', 'uploading': '녹화 업로드 중: %{progress}%', 'keepAppOpen': '업로드가 완료될 때까지 앱을 열어 두세요.'};
  567596:         r1[93] = r3;
  567597:         r3 = {'inertialSensors': '관성 센서', 'nonInertialSensors': '비관성 센서', 'vision': '비전', 'watch': '워치', 'otherSensors': '기타 센서', 'deviceProperties': '장치 속성', 'bluetoothBeacons': '블루투스 기기'};
  567598:         r1[94] = r3;
  567599:         r2[18] = r1;
  567600:         r1 = {'language': '언어', 'troubleshooting': '문제 해결을 위해 tszheichoi.com/sensorloggerhelp를 방문하세요', 'resetToDefaults': '기본값으로 재설정', 'restoreSettingsTitle': '설정을 기본값으로 복원', 'restoreSettingsMessage': '모든 설정을 기본값으로 복원하시겠습니까? 수집된 데이터에는 영향을 미치지 않습니다.', 'restore': '복원', 'sendPhotos': '이미지 전송', 'sendPhotosSubtitle': '카메라 활성화 시 페이로드에 이미지를 포함합니다. 이미지는 JPEG 바이트의 base64 문자열로 인코딩됩니다. 동영상 모드는 지원되지 않습니다.', 'streamDescription': '녹화 중 데이터가 Sensor Logger Cloud로 스트리밍되며, Mission Control에서 실시간으로 확인하고 녹화 중과 녹화 후에 시간별 zip 파일로 다운로드할 수 있습니다.', 'streamEnableSubtitle': '각 녹화에는 해당 Stream으로 연결되는 비공개 링크가 생성됩니다. 링크가 있는 사람은 누구나 볼 수 있으며, 클라우드 저장 공간에 포함됩니다.', 'streamSendImagesSubtitle': '카메라가 활성화되어 있으면 이미지를 Stream에 포함합니다. 비디오 모드는 지원되지 않습니다.', 'manageStreamsDescription': '녹화의 세부 정보를 열어 해당 Stream을 보거나 공유하거나 삭제할 수 있습니다. 이 기기에서 삭제한 녹화의 Stream을 포함해 모든 Stream을 보려면 Sensor Logger Cloud에서 이메일을 인증한 다음, 해당 이메일로 sensorlogger.app/account에 접속하세요.', 'stream': null, 'skipWritingTitle': '로컬 저장 건너뛰기', 'skipWritingSubtitle': '공간을 절약하기 위해 기기에 데이터를 저장하지 않고 서버로만 스트리밍합니다. 전송에 실패하면 데이터가 손실됩니다.', 'paid': '유료', 'sectionTitle': null, 'reco
  567601:         r3 = {'enable': 'Stream 활성화', 'storageExplanation': '저장된 Stream은 클라우드 저장 공간에 포함됩니다.', 'tipAccess': 'Mission Control에서 온라인으로 실시간 시청하세요. 시간별 파일을 다운로드하거나 API로 모든 데이터에 접근할 수 있습니다.', 'tipPrivacy': 'Stream은 비공개이지만 링크가 있는 사람은 누구나 녹화 중과 녹화 후에 볼 수 있습니다. 접근을 취소하려면 링크를 재설정하세요.', 'tipStorage': '클라우드 저장 공간이 가득 차면 스트리밍은 중지되지만 녹화는 계속됩니다.', 'tipConnection': '연결이 끊기면 몇 분 분량의 데이터가 버퍼에 저장되었다가 연결이 돌아오면 전송됩니다. 로컬 사본은 항상 완전합니다.', 'learnMore': 'Streams 자세히 알아보기'};
  567602:         r1[12] = r3;
  567603:         r3 = {'recordingMechanism': '녹화 메커니즘', 'recordingWorkflow': '녹화 워크플로', 'timestamps': '타임스탬프', 'clock': '시계', 'microphone': '마이크', 'location': '위치', 'bluetooth': '블루투스', 'customDecoders': '사용자 지정 디코더', 'additionalData': '추가 데이터', 'camera': '카메라', 'watch': 'Apple Watch', 'checkpoint': '체크포인트', 'standardisation': '표준화', 'httpPush': 'HTTP Push', 'mqttPublishing': 'MQTT 게시', 'mqttSubscription': 'MQTT 구독', 'pushInterruptions': '중단', 'meshtastic': 'Meshtastic', 'samplingFrequencies': '샘플링 주파수', 'samplingReference': '샘플링 참조', 'sensorSections': '센서 섹션', 'annotationPresets': '주석 프리셋', 'exportShareRestore': '내보내기, 공유 및 복원', 'deviceSettings': '장치 설정', 'language': '언어', 'manageStreams': 'Stream 관리', 'streamTips': 'Stream 팁', 'audioIndicator': '오디오 표시기'};
  567604:         r1[16] = r3;
  567605:         r3 = {'confirmBeforeEnding': '종료 전 확인', 'confirmBeforeEndingSubtitle': "실수로 입력하는 것을 방지하기 위해 '녹화 종료' 버튼을 탭할 때 대화 상자를 표시합니다.", 'smartName': '스마트 이름', 'smartNameSubtitle': '위치 센서가 활성화된 경우 위치를 기반으로 녹화에 자동으로 이름을 지정합니다.', 'keepAwake': '화면 켜짐 유지', 'keepAwakeSubtitle': '화면을 켜진 상태로 유지하고 장치가 잠기는 것을 방지합니다. 백그라운드에서 작동하지 않을 수 있는 카메라 및 블루투스 녹화에 유용합니다.', 'keepAwakeOff': '꺼짐', 'keepAwakeOn': '켜짐', 'keepAwakeOnDim': '켜짐 및 어둡게', 'keepAwakeOnBlack': '켜짐 및 검은 화면', 'proximityLock': '근접 잠금', 'proximityLockSubtitle': '화면 켜짐 유지가 켜져 있어도 녹화 중 근접 센서가 트리거되면 화면을 끕니다. 휴대폰이 주머니에 있을 때 실수로 입력하는 것을 방지하고 배터리를 절약합니다. 그렇지 않으면 화면이 켜져 있는 것처럼 동작합니다.', 'inlinePreview': '인라인 미리보기', 'inlinePreviewSubtitle': '녹화 중 실시간 센서 데이터를 표시합니다. 리소스가 제한된 장치에서는 성능에 영향을 줄 수 있습니다.', 'liveActivity': '실시간 현황', 'liveActivitySubtitle': '잠금 화면과 Dynamic Island에 녹화 타이머를 표시하고 주석 추가 또는 중지 버튼을 제공합니다. 버튼을 누르면 앱이 열립니다.', 'inlinePreviewHistory': '미리보기 기록', 'inlinePreviewHistorySubtitle': '인라인 미리보기에 표시되는 데이터 양을 제어합니다. 기록이 길수록 성능이 저하될 수 있습니다.', 'inlinePreviewHistory50': '짧게', 'inlinePreviewHistory100': '보통', 'inlinePreviewHistory200': '길게', 'startRe
  567606:         r1[17] = r3;
  567607:         r3 = {'workflow': '워크플로', 'workflowSubtitle': '클래식 모드에서는 녹화가 종료될 때 백그라운드에서 데이터가 저장되어 관리 및 내보내기가 수행됩니다. 통합 모드에서는 이름을 변경하고 내보내도록 메시지가 표시됩니다. 데이터는 항상 저장됩니다. 워치 앱에서 종료된 녹화는 항상 클래식 워크플로를 따릅니다.', 'workflowClassic': '클래식', 'workflowIntegrated': '통합', 'cacheNames': '이름 캐시', 'cacheNamesSubtitle': '통합 워크플로에서 녹화에 이름이 지정되면 이름과 위치를 캐시하여 향후 ~100m 이내에서 수행된 녹화가 기본적으로 사용하도록 합니다.', 'cannotChangeInStudy': '연구 중에는 워크플로 설정을 변경할 수 없습니다.'};
  567608:         r1[18] = r3;
  567609:         r3 = {'humanReadable': '읽기 쉬운 형식', 'humanReadableSubtitle': '에포크 나노초와 경과 초는 항상 기록됩니다. 추가로 읽기 쉬운 형식으로 타임스탬프를 기록합니다.', 'humanReadableSubscription': '읽기 쉬운 타임스탬프를 활성화하려면 유료 구독이 필요합니다. 또는 에포크 타임스탬프를 직접 후처리에서 파싱할 수 있습니다.', 'timestampFormat': '타임스탬프 형식', 'timestampFormatSubtitle': '타임스탬프 열이 현지 시간 또는 UTC여야 하는지 여부.'};
  567610:         r1[19] = r3;
  567611:         r3 = {'infoText': '측정에 대한 타임스탬프 생성 방법을 선택하세요.', 'deviceClockSubtitle': '타임스탬프에 기기 시계를 사용합니다. 시간이 지남에 따라 오차가 생기거나 기기마다 다를 수 있습니다.', 'networkTimeProtocolSubtitle': 'Network Time Protocol (NTP) 서버와 타임스탬프를 동기화합니다. 기기 간 측정을 정렬하는 데 유용합니다.', 'ntpSubscription': 'NTP 시간 동기화를 활성화하려면 유료 구독이 필요합니다.'};
  567612:         r1[20] = r3;
  567613:         r3 = {'checkpoint': '체크포인트 활성화', 'checkpointSubtitle': '녹화는 지정된 간격으로 중단 없이 자동으로 분할됩니다.', 'interval': '간격', 'hour': '1시간', 'hours': '{{value}}시간', 'backupCallout': '백업과 함께 사용하면 긴 녹화를 자동으로 나누어 업로드하며, 수동 작업이 필요 없습니다.', 'mode': '시점', 'modeRelative': '상대', 'modeTimeOfDay': '시각', 'modeSubtitle': '상대에서는 녹화가 시작된 시점부터 간격이 계산됩니다. 시각에서는 이 기기의 현지 시간으로 자정부터 간격이 계산됩니다.', 'scheduleDay': '자정에', 'scheduleHalfDay': '자정과 정오에', 'scheduleHour': '매 정시에', 'scheduleEvery': '자정부터 {{value}}시간마다'};
  567614:         r1[21] = r3;
  567615:         r3 = {'startStopTone': '시작 및 종료 톤', 'startStopToneSubtitle': '녹음이 시작되고 멈출 때 차임을 재생합니다.', 'previewStart': '녹음 시작', 'previewStop': '녹음 종료', 'intervalTone': '간격 알림', 'intervalToneSubtitle': '녹음 중 알림으로 주기적으로 톤을 재생합니다. 마이크 센서에 간섭할 수 있습니다.', 'toneType': '톤 유형', 'preview': '톤 미리듣기', 'sec': '{{value}}초', 'min': '{{value}}분', 'custom': '사용자 지정', 'change': '변경', 'everySeconds': '{{value}}초마다', 'everyMinutes': '{{value}}분마다', 'intervalPromptTitle': '간격 (초)', 'intervalPromptMessage': '1에서 86,400초 (24시간) 사이의 간격을 입력하세요.', 'invalidInterval': '잘못된 간격', 'invalidIntervalMessage': '1에서 86,400 사이의 정수를 입력하세요.'};
  567616:         r1[22] = r3;
  567617:         r3 = {'uncalibratedValues': '보정되지 않은 값', 'uncalibratedValuesSubtitle': '가속도계, 자이로스코프, 자기계의 어떤 스트림을 저장할지 선택하세요. 미보정은 저수준 후처리나 커스텀 퓨전을 위한 원시 값을 기록합니다. 다른 센서와 방향, 중력 등 퓨전 스트림에는 영향이 없습니다.', 'calibratedOnly': '보정만', 'both': '둘 다', 'uncalibratedOnly': '미보정만', 'uncalibratedOnlyWarning': '보정된 스트림은 저장되지 않습니다. 대부분의 도구는 이 파일을 필요로 합니다.', 'uncalibratedUnavailableWarning': '이 기기에는 미보정 가속도계가 없어 가속도계 데이터가 전혀 기록되지 않습니다. 둘 다 또는 보정만을 선택하세요.', 'additionalLocationData': '추가 위치 데이터', 'additionalLocationDataSubtitle': '기본적으로 융합된 위치만 기록됩니다. GPS 전용 및 네트워크 전용의 추가 측정을 기록합니다.', 'learnMoreLocation': '위치 데이터에 대해 자세히 알아보기', 'additionalOrientationData': '추가 방향 데이터', 'additionalOrientationDataSubtitle': '활성화하면 다음 방향 센서가 기록됩니다:', 'learnMoreOrientation': '방향 데이터에 대해 자세히 알아보기'};
  567618:         r1[23] = r3;
  567619:         r3 = {'highRateMotion': '고속 손목 모션', 'highRateMotionSubtitle': '최신 Apple Watch 모델 전용. 손목 모션을 더 높은 속도로, 보정되지 않은 데이터를 그보다 더 높은 속도로 기록합니다. 파일이 커지고 배터리 사용량이 늘어납니다.', 'learnMoreHighRateMotion': '고속 손목 모션에 대해 자세히 알아보기'};
~~~

### Hit 19: pseudo-source line 567838

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
  567826:         r1[1] = r3;
  567827:         r2[41] = r1;
  567828:         r1 = a4;
  567829:         r1['exports'] = r2;
  567830:         r0 = undefined;
  567831:         return r0;
  567832:     };
  567833:     r3 = r8.bind(r2)(r3, r7, r6);
  567834:     r8 = r0.__d;
  567835:     r7 = 1559;
  567836:     r6 = new Array(0);
  567837:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
  567838:         r2 = {'screenTitle': null, 'quickActions': null, 'common': null, 'license': null, 'validation': null, 'api': null, 'stories': null, 'addStory': null, 'storyTemplate': null, 'storyWizard': null, 'createStory': null, 'cloudUpload': null, 'appIconScreen': null, 'storyDetails': null, 'recordings': null, 'about': null, 'sensorSettings': null, 'plotsScreen': null, 'logger': null, 'settings': null, 'settingsSections': null, 'exportFormats': null, 'detailsScreen': null, 'addStudy': null, 'joinStudy': null, 'sandbox': null, 'citations': null, 'studyDetail': null, 'exportScreen': null, 'tagsScreen': null, 'studiesScreen': null, 'sensors': null, 'stateAlerts': null, 'deepLinks': null, 'cloudScreen': null, 'backupsScreen': null, 'healthCheck': null, 'skills': null, 'fileServer': null, 'liveActivity': null, 'stream': null, 'emojiPicker': null};
  567839:         r1 = {'logger': 'लॉगर', 'recordings': 'रिकॉर्ड', 'studies': 'अध्ययन', 'stories': 'कहानियाँ', 'about': 'परिचय', 'settings': 'सेटिंग्स', 'viewSensor': 'सेंसर देखें', 'details': 'विवरण', 'settingsPreview': 'सेटिंग्स पूर्वावलोकन', 'questionnaire': 'प्रश्नावली', 'whatsNew': 'नया क्या है', 'plot': 'प्लॉट', 'tags': 'टैग', 'subscribe': 'सदस्यता लें', 'appIcon': 'ऐप आइकन', 'export': 'निर्यात करें', 'addStudy': 'अध्ययन जोड़ें', 'studyDetail': 'अध्ययन विवरण', 'aggregationSettings': 'एकत्रीकरण सेटिंग्स', 'parquetSettings': 'Parquet सेटिंग्स', 'joinStudy': 'अध्ययन में शामिल हों', 'allSettings': 'सभी सेटिंग्स', 'mapSelector': 'मानचित्र चयनकर्ता', 'console': 'कंसोल', 'cloud': 'क्लाउड', 'cloudRecording': 'क्लाउड रिकॉर्डिंग', 'cloudRecordingUpload': 'क्लाउड रिकॉर्डिंग अपलोड', 'storyDetails': 'स्टोरी विवरण', 'addStory': 'स्टोरी जोड़ें', 'createStory': 'स्टोरी बनाएँ', 'storyTemplate': 'स्टोरी टेम्पलेट', 'storyTemplateDetails': 'स्टोरी टेम्पलेट विवरण', 'storyWizard': 'स्टोरी विज़ार्ड', 'infoEditor': 'सूचना संपादक', 'update': 'अपडेट', 'createStudy': 'अध्ययन बनाएं', 'rulesEditor': 'नियम संपादक', '
  567840:         r2[0] = r1;
  567841:         r1 = {'toggleRecording': 'रिकॉर्डिंग टॉगल करें', 'toggleRecordingSubtitle': 'रिकॉर्डिंग शुरू या समाप्त करें', 'joinStudy': 'अध्ययन में शामिल हों', 'joinStudySubtitle': 'कोड या QR कोड के साथ', 'dontDeleteMe': 'रुकें! मुझे डिलीट न करें!', 'problemsHelp': 'समस्याएं? हम मदद कर सकते हैं!', 'hereToHelp': 'हम आपकी मदद के लिए यहाँ हैं'};
  567842:         r2[1] = r1;
  567843:         r1 = {'saveAsImage': 'छवि के रूप में सहेजें', 'cancel': 'रद्द करें', 'ok': 'ठीक है', 'delete': 'डिलीट करें', 'done': 'हो गया', 'tags': 'टैग', 'export': 'निर्यात', 'select': 'चुनें', 'selectAll': 'सभी', 'add': 'जोड़ें', 'later': 'बाद में', 'continue': 'जारी रखें', 'continueToApp': 'ऐप पर जारी रखें', 'openSettings': 'सेटिंग्स खोलें', 'upgrade': 'अपग्रेड करें', 'error': 'त्रुटि', 'discard': 'खारिज करें', 'upload': 'अपलोड करें', 'success': 'सफलता'};
  567844:         r2[2] = r1;
  567845:         r1 = {'activated': 'लाइसेंस सक्रिय हो गया', 'activatedMessage': 'आपका लाइसेंस सक्रिय कर दिया गया है'};
  567846:         r2[3] = r1;
  567847:         r1 = {'requiredField': 'यह फ़ील्ड अनिवार्य है और इसे खाली नहीं छोड़ा जा सकता।'};
  567848:         r2[4] = r1;
  567849:         r1 = {'noInternet': 'आप इंटरनेट से जुड़े नहीं हैं।', 'genericError': 'एक त्रुटि हुई। कृपया बाद में पुनः प्रयास करें।', 'uploadError': 'अपलोड के दौरान त्रुटि हुई: %{error}'};
  567850:         r2[5] = r1;
  567851:         r1 = {'storiesTab': 'कहानियाँ', 'recordingsTab': 'रिकॉर्ड', 'create': 'बनाएं', 'upload': 'अपलोड', 'connectToInternet': 'इंटरनेट से कनेक्ट करें', 'noConnectionSubtitle': 'कनेक्शन के बिना कहानियाँ और रिकॉर्डिंग लोड नहीं की जा सकतीं।', 'whatAreStories': 'कहानियाँ क्या हैं?', 'whatBullet1': 'रिकॉर्डिंग को चार्ट के रूप में देखें', 'whatBullet2': 'वेब के ज़रिए आसानी से शेयर करें', 'whatBullet3': 'कम से कम कोडिंग से डेटा प्रोसेस करें', 'tellStoriesWithData': 'डेटा से कहानियाँ बताएं', 'tellStoriesSubtitle': 'अपनी रिकॉर्डिंग के साथ डेटा-संचालित कहानियाँ बनाएं और उन्हें वेब पर साझा करें।', 'foundStories': 'आपके स्वामित्व वाली %{count} %{noun} मिलीं। शुरू से बनाएं, मौजूदा को डुप्लिकेट करें या टेम्पलेट से शुरू करें।', 'storyNounSingular': 'कहानी', 'storyNounPlural': 'कहानियाँ', 'learnTo': 'सीखें:', 'uploadRecordings': 'रिकॉर्डिंग अपलोड करें', 'uploadRecordingsSubtitle': 'कहानियों में उपयोग के लिए Sensor Logger Cloud पर रिकॉर्डिंग अपलोड करें।', 'uploaded': 'अपलोड किया %{date}', 'recorded': 'रिकॉर्ड किया %{date}'};
  567852:         r2[6] = r1;
~~~

### Hit 20: pseudo-source line 567888

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
  567876:         r2[17] = r1;
  567877:         r1 = {'startRecording': 'रिकॉर्डिंग शुरू करें', 'end': 'समाप्त', 'endRecording': 'रेकॉर्ड बंद', 'paused': 'रुका हुआ', 'seconds': 'सेकंड', 'note': 'नोट:', 'httpPush': 'HTTP पुश', 'httpPushDataDropped': 'HTTP पुश: डेटा छूट गया', 'skipWriting': 'केवल स्ट्रीम, स्थानीय रिकॉर्डिंग नहीं', 'mqtt': 'MQTT', 'mqttPush': 'MQTT पुश', 'mqttPushDataDropped': 'MQTT पुश: डेटा छूट गया', 'pushInterruptionNotificationBody': 'डेटा नहीं पहुंच रहा है। अपना कनेक्शन और सर्वर जांचें।', 'mqttSubscribe': 'MQTT सब्सक्राइब', 'meshtasticPush': 'Meshtastic पुश', 'meshtasticPushLastSent': 'Meshtastic पुश (अंतिम बार भेजा गया %{time})', 'coordinatesCloaked': 'निर्देशांक छिपाए गए', 'checkpointEnabledHour': 'चेकपॉइंट सक्षम (हर घंटे)', 'checkpointEnabledHours': 'चेकपॉइंट सक्षम (हर %{value} घंटे)', 'checkpointEnabledSchedule': 'चेकपॉइंट सक्षम (%{value})', 'ntpEnabled': 'NTP सक्षम', 'locationPrewarming': 'Location प्री-वार्मिंग (प्रतीक्षा में)', 'locationPrewarmingAccuracy': 'Location प्री-वार्मिंग (±%{accuracy} m)', 'oneRuleEnabled': '1 नियम सक्षम', 'nRulesEnabled': '%{count} नियम सक्षम', 'endRecordingConfirm': 'क
  567878:         r3 = {'studyActive': 'अध्ययन सक्रिय है', 'studyActiveMessage': '"%{studyName}" में भाग ले रहे हैं। सेटिंग्स निर्धारित हैं। अधिक जानकारी के लिए टैप करें।', 'studySettingsLocked': 'यहाँ की सेटिंग्स शोधकर्ता द्वारा निर्धारित हैं। इन्हें बदलने के लिए अध्ययन छोड़ें।', 'exporting': 'रिकॉर्डिंग निर्यात की जा रही है...', 'uploading': 'रिकॉर्डिंग अपलोड की जा रही है: %{progress}%', 'keepAppOpen': 'अपलोड पूरा होने तक ऐप खुला रखें।'};
  567879:         r1[93] = r3;
  567880:         r3 = {'inertialSensors': 'जड़त्वीय सेंसर', 'nonInertialSensors': 'गैर-जड़त्वीय सेंसर', 'vision': 'विज़न', 'watch': 'वॉच', 'otherSensors': 'अन्य सेंसर', 'deviceProperties': 'डिवाइस गुण', 'bluetoothBeacons': 'ब्लूटूथ डिवाइस'};
  567881:         r1[94] = r3;
  567882:         r2[18] = r1;
  567883:         r1 = {'language': 'भाषा', 'troubleshooting': 'समस्या निवारण के लिए, tszheichoi.com/sensorloggerhelp पर जाने के लिए टैप करें', 'resetToDefaults': 'डिफ़ॉल्ट पर रीसेट करें', 'restoreSettingsTitle': 'सेटिंग्स को डिफ़ॉल्ट पर पुनर्स्थापित करें', 'restoreSettingsMessage': 'क्या आप वाकई सभी सेटिंग्स को डिफ़ॉल्ट पर पुनर्स्थापित करना चाहते हैं? आपके एकत्रित डेटा पर कोई प्रभाव नहीं पड़ेगा।', 'restore': 'पुनर्स्थापित करें', 'sendPhotos': 'छवियाँ भेजें', 'sendPhotosSubtitle': 'कैमरा सक्षम होने पर पेलोड में छवियाँ शामिल करें। छवियाँ JPEG बाइट्स की base64 स्ट्रिंग में एन्कोड की जाती हैं। वीडियो मोड समर्थित नहीं है।', 'streamDescription': 'रिकॉर्डिंग के दौरान डेटा Sensor Logger Cloud पर स्ट्रीम होता है, जहाँ आप इसे Mission Control में लाइव देख सकते हैं और रिकॉर्डिंग के दौरान और बाद में प्रति घंटे की zip फ़ाइलों के रूप में डाउनलोड कर सकते हैं।', 'streamEnableSubtitle': 'हर रिकॉर्डिंग को उसके Stream का एक निजी लिंक मिलता है। लिंक वाला कोई भी व्यक्ति इसे देख सकता है, और यह आपके क्लाउड स्टोरेज में गिना जाता है।', 'streamSendImagesSubtitle': 'कैमरा सक्षम होने पर Stream में छवियाँ शामिल करें। वीडि
  567884:         r3 = {'enable': 'Stream सक्षम करें', 'storageExplanation': 'संग्रहीत Streams आपके क्लाउड स्टोरेज में गिने जाते हैं।', 'tipAccess': 'Mission Control में ऑनलाइन लाइव देखें। हर घंटे की फ़ाइलें डाउनलोड करें या API से सब कुछ एक्सेस करें।', 'tipPrivacy': 'Streams निजी हैं, लेकिन लिंक वाला कोई भी व्यक्ति उन्हें रिकॉर्डिंग के दौरान और बाद में देख सकता है। एक्सेस हटाने के लिए लिंक रीसेट करें।', 'tipStorage': 'अगर आपका क्लाउड स्टोरेज भर जाता है, तो स्ट्रीमिंग रुक जाती है, लेकिन आपकी रिकॉर्डिंग जारी रहती है।', 'tipConnection': 'कनेक्शन टूटने पर कुछ मिनट का डेटा बफ़र होता है और कनेक्शन लौटने पर भेजा जाता है। लोकल कॉपी हमेशा पूरी रहती है।', 'learnMore': 'Streams के बारे में और जानें'};
  567885:         r1[12] = r3;
  567886:         r3 = {'recordingMechanism': 'रिकॉर्डिंग तंत्र', 'recordingWorkflow': 'रिकॉर्डिंग वर्कफ़्लो', 'timestamps': 'टाइमस्टैम्प', 'clock': 'घड़ी', 'microphone': 'माइक्रोफोन', 'location': 'स्थान', 'bluetooth': 'ब्लूटूथ', 'customDecoders': 'कस्टम डिकोडर', 'additionalData': 'अतिरिक्त डेटा', 'camera': 'कैमरा', 'watch': 'Apple Watch', 'checkpoint': 'चेकपॉइंट', 'standardisation': 'मानकीकरण', 'httpPush': 'HTTP पुश', 'mqttPublishing': 'MQTT पब्लिशिंग', 'mqttSubscription': 'MQTT सब्सक्रिप्शन', 'pushInterruptions': 'रुकावटें', 'meshtastic': 'Meshtastic', 'samplingFrequencies': 'सैंपलिंग फ्रीक्वेंसी', 'samplingReference': 'सैंपलिंग संदर्भ', 'sensorSections': 'सेंसर अनुभाग', 'annotationPresets': 'एनोटेशन प्रीसेट', 'exportShareRestore': 'निर्यात, साझा करें और पुनर्स्थापित करें', 'deviceSettings': 'डिवाइस सेटिंग्स', 'language': 'भाषा', 'manageStreams': 'Streams प्रबंधित करें', 'streamTips': 'Stream सुझाव', 'audioIndicator': 'ऑडियो संकेतक'};
  567887:         r1[16] = r3;
  567888:         r3 = {'confirmBeforeEnding': 'समाप्त करने से पहले पुष्टि करें', 'confirmBeforeEndingSubtitle': 'आकस्मिक इनपुट को रोकने के लिए "रिकॉर्डिंग समाप्त करें" बटन टैप करते समय एक संवाद प्रदर्शित करता है।', 'smartName': 'स्मार्ट नाम', 'smartNameSubtitle': 'यदि स्थान सेंसर सक्षम है, तो स्थान के आधार पर रिकॉर्डिंग का नाम स्वचालित रूप से दें।', 'keepAwake': 'स्क्रीन चालू रखें', 'keepAwakeSubtitle': 'स्क्रीन को चालू रखता है और डिवाइस को लॉक होने से रोकता है। कैमरा और ब्लूटूथ रिकॉर्डिंग के लिए उपयोगी है जो पृष्ठभूमि में काम नहीं कर सकते हैं।', 'keepAwakeOff': 'बंद', 'keepAwakeOn': 'चालू', 'keepAwakeOnDim': 'चालू और मंद', 'keepAwakeOnBlack': 'चालू और काला', 'proximityLock': 'प्रॉक्सिमिटी लॉक', 'proximityLockSubtitle': "रिकॉर्डिंग के दौरान प्रॉक्सिमिटी सेंसर ट्रिगर होने पर स्क्रीन को बंद कर देता है, भले ही 'स्क्रीन चालू रखें' सक्रिय हो। फोन जेब में होने पर आकस्मिक इनपुट से बचें और बैटरी बचाएं। अन्यथा ऐसा व्यवहार करता है जैसे स्क्रीन चालू हो।", 'inlinePreview': 'इनलाइन पूर्वावलोकन', 'inlinePreviewSubtitle': 'रिकॉर्डिंग के दौरान लाइव सेंसर डेटा प्रदर्शित करें। संसाधन-बाधित उपकरणों पर प्रदर्शन 
  567889:         r1[17] = r3;
  567890:         r3 = {'workflow': 'वर्कफ़्लो', 'workflowSubtitle': 'क्लासिक मोड में, रिकॉर्डिंग समाप्त होने पर प्रबंधन और निर्यात के लिए डेटा पृष्ठभूमि में सहेजा जाता है। एकीकृत मोड में, आपको नाम बदलने और निर्यात करने के लिए प्रेरित किया जाएगा। डेटा हमेशा सहेजा जाता है। वॉच ऐप पर समाप्त होने वाली रिकॉर्डिंग हमेशा क्लासिक वर्कफ़्लो का पालन करती हैं।', 'workflowClassic': 'क्लासिक', 'workflowIntegrated': 'एकीकृत', 'cacheNames': 'नामों को कैश करें', 'cacheNamesSubtitle': 'जब एकीकृत वर्कफ़्लो में रिकॉर्डिंग का नाम दिया जाता है, तो नाम और स्थान को कैश करें ताकि ~100 मीटर के भीतर भविष्य की रिकॉर्डिंग डिफ़ॉल्ट रूप से उसी पर सेट हो जाएं।', 'cannotChangeInStudy': 'अध्ययन के दौरान आप वर्कफ़्लो सेटिंग्स नहीं बदल सकते।'};
  567891:         r1[18] = r3;
  567892:         r3 = {'humanReadable': 'पठनीय प्रारूप', 'humanReadableSubtitle': 'एपोक नैनोसेकंड और बीता हुआ समय हमेशा लॉग किया जाता है। इसके अतिरिक्त पठनीय प्रारूप में टाइमस्टैम्प लॉग करें।', 'humanReadableSubscription': 'पठनीय टाइमस्टैम्प सक्षम करने के लिए आपको सशुल्क सदस्यता की आवश्यकता है। वैकल्पिक रूप से, आप स्वयं पोस्ट-प्रोसेसिंग में एपोक टाइमस्टैम्प पार्स कर सकते हैं।', 'timestampFormat': 'टाइमस्टैम्प प्रारूप', 'timestampFormatSubtitle': 'टाइमस्टैम्प कॉलम स्थानीय समय में होना चाहिए या UTC में।'};
  567893:         r1[19] = r3;
  567894:         r3 = {'infoText': 'माप के लिए टाइमस्टैम्प कैसे उत्पन्न किए जाएं, यह चुनें।', 'deviceClockSubtitle': 'टाइमस्टैम्प के लिए डिवाइस की घड़ी का उपयोग करें। समय के साथ बदल सकती है या उपकरणों के बीच भिन्न हो सकती है।', 'networkTimeProtocolSubtitle': 'Network Time Protocol (NTP) सर्वर के साथ टाइमस्टैम्प सिंक्रोनाइज़ करें। उपकरणों के बीच माप को संरेखित करने के लिए उपयोगी।', 'ntpSubscription': 'NTP समय सिंक्रोनाइज़ेशन सक्षम करने के लिए आपको सशुल्क सदस्यता की आवश्यकता है।'};
  567895:         r1[20] = r3;
  567896:         r3 = {'checkpoint': 'चेकपॉइंट सक्षम करें', 'checkpointSubtitle': 'रिकॉर्डिंग को निर्दिष्ट अंतराल पर बिना किसी रुकावट के स्वचालित रूप से विभाजित किया जाएगा।', 'interval': 'अंतराल', 'hour': '1 घंटा', 'hours': '{{value}} घंटे', 'backupCallout': 'लंबी रिकॉर्डिंग को स्वचालित रूप से विभाजित और अपलोड करने के लिए बैकअप के साथ उपयोग करें, बिना किसी मैनुअल चरण के।', 'mode': 'समय', 'modeRelative': 'सापेक्ष', 'modeTimeOfDay': 'दिन का समय', 'modeSubtitle': 'सापेक्ष में, अंतराल रिकॉर्डिंग शुरू होने के क्षण से गिना जाता है। दिन का समय में, अंतराल इस डिवाइस के स्थानीय समय में आधी रात से गिना जाता है।', 'scheduleDay': 'आधी रात को', 'scheduleHalfDay': 'आधी रात और दोपहर को', 'scheduleHour': 'हर घंटे की शुरुआत में', 'scheduleEvery': 'आधी रात से हर {{value}} घंटे पर'};
  567897:         r1[21] = r3;
  567898:         r3 = {'startStopTone': 'शुरू और बंद टोन', 'startStopToneSubtitle': 'रिकॉर्डिंग शुरू और बंद होने पर ध्वनि बजाता है।', 'previewStart': 'रिकॉर्डिंग शुरू', 'previewStop': 'रिकॉर्डिंग समाप्त', 'intervalTone': 'अंतराल अनुस्मारक', 'intervalToneSubtitle': 'रिकॉर्डिंग के दौरान अनुस्मारक के रूप में समय-समय पर टोन बजाता है। माइक्रोफ़ोन सेंसर में हस्तक्षेप कर सकता है।', 'toneType': 'टोन प्रकार', 'preview': 'टोन सुनें', 'sec': '{{value}}s', 'min': '{{value}}m', 'custom': 'कस्टम', 'change': 'बदलें', 'everySeconds': 'हर {{value}} सेकंड', 'everyMinutes': 'हर {{value}} मिनट', 'intervalPromptTitle': 'अंतराल (सेकंड)', 'intervalPromptMessage': '1 और 86,400 सेकंड (24 घंटे) के बीच अंतराल दर्ज करें।', 'invalidInterval': 'अमान्य अंतराल', 'invalidIntervalMessage': 'कृपया 1 और 86,400 के बीच पूर्ण संख्या दर्ज करें।'};
  567899:         r1[22] = r3;
  567900:         r3 = {'uncalibratedValues': 'अनकैलिब्रेटेड मान', 'uncalibratedValuesSubtitle': 'चुनें कि एक्सेलेरोमीटर, जायरोस्कोप और मैग्नेटोमीटर की कौन सी धाराएँ सहेजी जाएँ। अनकैलिब्रेटेड निम्न-स्तरीय पोस्ट-प्रोसेसिंग या कस्टम फ़्यूज़न के लिए कच्चे मान लॉग करता है। अन्य सेंसर और ओरिएंटेशन व ग्रेविटी जैसी फ़्यूज़्ड धाराएँ प्रभावित नहीं होतीं।', 'calibratedOnly': 'केवल कैलिब्रेटेड', 'both': 'दोनों', 'uncalibratedOnly': 'केवल अनकैलिब्रेटेड', 'uncalibratedOnlyWarning': 'कैलिब्रेटेड धाराएँ सहेजी नहीं जाएँगी। अधिकांश टूल इन फ़ाइलों की अपेक्षा करते हैं।', 'uncalibratedUnavailableWarning': 'इस डिवाइस में अनकैलिब्रेटेड एक्सेलेरोमीटर नहीं है, इसलिए एक्सेलेरोमीटर का कोई भी डेटा रिकॉर्ड नहीं होगा। दोनों या केवल कैलिब्रेटेड चुनें।', 'additionalLocationData': 'अतिरिक्त स्थान डेटा', 'additionalLocationDataSubtitle': 'डिफ़ॉल्ट रूप से, केवल फ़्यूज्ड स्थान लॉग किया जाता है। केवल GPS और केवल नेटवर्क से अतिरिक्त मापन लॉग करें।', 'learnMoreLocation': 'स्थान डेटा के बारे में अधिक जानें', 'additionalOrientationData': 'अतिरिक्त ओरिएंटेशन डेटा', 'additionalOrientationDataSubtitle': 'सक्षम होने पर, निम्नलिखित ओरिएं
  567901:         r1[23] = r3;
  567902:         r3 = {'highRateMotion': 'हाई-रेट रिस्ट मोशन', 'highRateMotionSubtitle': 'केवल नवीनतम Apple Watch मॉडल पर। कलाई की गति ज़्यादा दर पर और अनकैलिब्रेटेड डेटा उससे भी ज़्यादा दर पर। फ़ाइलें बड़ी होती हैं और बैटरी की खपत बढ़ती है।', 'learnMoreHighRateMotion': 'हाई-रेट रिस्ट मोशन के बारे में अधिक जानें'};
~~~

### Hit 21: pseudo-source line 568121

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
  568109:         r1[1] = r3;
  568110:         r2[41] = r1;
  568111:         r1 = a4;
  568112:         r1['exports'] = r2;
  568113:         r0 = undefined;
  568114:         return r0;
  568115:     };
  568116:     r3 = r8.bind(r2)(r3, r7, r6);
  568117:     r8 = r0.__d;
  568118:     r7 = 1560;
  568119:     r6 = new Array(0);
  568120:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
  568121:         r2 = {'screenTitle': null, 'quickActions': null, 'common': null, 'license': null, 'validation': null, 'api': null, 'stories': null, 'addStory': null, 'storyTemplate': null, 'storyWizard': null, 'createStory': null, 'cloudUpload': null, 'appIconScreen': null, 'storyDetails': null, 'recordings': null, 'about': null, 'sensorSettings': null, 'plotsScreen': null, 'logger': null, 'settings': null, 'settingsSections': null, 'exportFormats': null, 'detailsScreen': null, 'addStudy': null, 'joinStudy': null, 'sandbox': null, 'citations': null, 'studyDetail': null, 'exportScreen': null, 'tagsScreen': null, 'studiesScreen': null, 'sensors': null, 'stateAlerts': null, 'deepLinks': null, 'cloudScreen': null, 'backupsScreen': null, 'healthCheck': null, 'skills': null, 'fileServer': null, 'liveActivity': null, 'stream': null, 'emojiPicker': null};
  568122:         r1 = {'logger': 'Ghi dữ liệu', 'recordings': 'Bản ghi', 'studies': 'Nghiên cứu', 'stories': 'Câu chuyện', 'about': 'Giới thiệu', 'settings': 'Cài đặt', 'viewSensor': 'Xem cảm biến', 'details': 'Chi tiết', 'settingsPreview': 'Xem trước cài đặt', 'questionnaire': 'Bảng câu hỏi', 'whatsNew': 'Có gì mới', 'plot': 'Biểu đồ', 'tags': 'Nhãn', 'subscribe': 'Đăng ký', 'appIcon': 'Biểu tượng ứng dụng', 'export': 'Xuất dữ liệu', 'addStudy': 'Thêm nghiên cứu', 'studyDetail': 'Chi tiết nghiên cứu', 'aggregationSettings': 'Cài đặt tổng hợp', 'parquetSettings': 'Cài đặt Parquet', 'joinStudy': 'Tham gia nghiên cứu', 'allSettings': 'Tất cả cài đặt', 'mapSelector': 'Chọn bản đồ', 'console': 'Bảng điều khiển', 'cloud': 'Đám mây', 'cloudRecording': 'Bản ghi đám mây', 'cloudRecordingUpload': 'Tải bản ghi lên đám mây', 'storyDetails': 'Chi tiết câu chuyện', 'addStory': 'Thêm câu chuyện', 'createStory': 'Tạo câu chuyện', 'storyTemplate': 'Mẫu câu chuyện', 'storyTemplateDetails': 'Chi tiết mẫu câu chuyện', 'storyWizard': 'Trình hướng dẫn câu chuyện', 'infoEditor': 'Trình chỉnh sửa thông tin', 'updat
  568123:         r2[0] = r1;
  568124:         r1 = {'toggleRecording': 'Bật/Tắt ghi', 'toggleRecordingSubtitle': 'Bắt đầu hoặc kết thúc ghi', 'joinStudy': 'Tham gia nghiên cứu', 'joinStudySubtitle': 'Bằng mã hoặc mã QR', 'dontDeleteMe': 'Khoan! Đừng xóa tôi!', 'problemsHelp': 'Gặp vấn đề? Chúng tôi có thể giúp!', 'hereToHelp': 'Chúng tôi sẵn sàng giúp đỡ'};
  568125:         r2[1] = r1;
  568126:         r1 = {'saveAsImage': 'Lưu dưới dạng ảnh', 'cancel': 'Hủy', 'ok': 'OK', 'delete': 'Xóa', 'done': 'Xong', 'tags': 'Nhãn', 'export': 'Xuất', 'select': 'Chọn', 'selectAll': 'Tất cả', 'add': 'Thêm', 'later': 'Để sau', 'continue': 'Tiếp tục', 'continueToApp': 'Tiếp tục vào ứng dụng', 'openSettings': 'Mở cài đặt', 'upgrade': 'Nâng cấp', 'error': 'Lỗi', 'discard': 'Hủy bỏ', 'upload': 'Tải lên', 'success': 'Thành công'};
  568127:         r2[2] = r1;
  568128:         r1 = {'activated': 'Đã kích hoạt giấy phép', 'activatedMessage': 'Giấy phép của bạn đã được kích hoạt'};
  568129:         r2[3] = r1;
  568130:         r1 = {'requiredField': 'Trường này là bắt buộc và không được để trống.'};
  568131:         r2[4] = r1;
  568132:         r1 = {'noInternet': 'Bạn chưa kết nối internet.', 'genericError': 'Đã xảy ra lỗi. Vui lòng thử lại sau.', 'uploadError': 'Đã xảy ra lỗi trong quá trình tải lên: %{error}'};
  568133:         r2[5] = r1;
  568134:         r1 = {'storiesTab': 'Câu chuyện', 'recordingsTab': 'Bản ghi', 'create': 'Tạo', 'upload': 'Tải lên', 'connectToInternet': 'Kết nối Internet', 'noConnectionSubtitle': 'Không thể tải câu chuyện và bản ghi khi không có kết nối.', 'whatAreStories': 'Câu chuyện là gì?', 'whatBullet1': 'Trực quan hóa bảng điều khiển của bản ghi', 'whatBullet2': 'Lưu trữ trên web để dễ chia sẻ', 'whatBullet3': 'Xử lý dữ liệu với lập trình tối thiểu', 'tellStoriesWithData': 'Kể chuyện bằng dữ liệu', 'tellStoriesSubtitle': 'Tạo câu chuyện dựa trên dữ liệu với bản ghi của bạn và chia sẻ chúng trên web.', 'foundStories': 'Tìm thấy %{count} %{noun} bạn sở hữu. Tạo thêm từ đầu, sao chép câu chuyện hiện có hoặc bắt đầu từ mẫu.', 'storyNounSingular': 'câu chuyện', 'storyNounPlural': 'câu chuyện', 'learnTo': 'Tìm hiểu cách:', 'uploadRecordings': 'Tải lên bản ghi', 'uploadRecordingsSubtitle': 'Tải bản ghi lên Sensor Logger Cloud để sử dụng trong Câu chuyện.', 'uploaded': 'Đã tải lên %{date}', 'recorded': 'Đã ghi %{date}'};
  568135:         r2[6] = r1;
~~~

### Hit 22: pseudo-source line 568171

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
  568159:         r2[17] = r1;
  568160:         r1 = {'startRecording': 'Bắt đầu ghi', 'end': 'Kết thúc', 'endRecording': 'Kết thúc ghi', 'paused': 'Đã tạm dừng', 'seconds': 'giây', 'note': 'Ghi chú:', 'httpPush': 'HTTP Push', 'httpPushDataDropped': 'HTTP Push: Đã bỏ dữ liệu', 'skipWriting': 'Chỉ Truyền Phát, Không Lưu Bản Ghi Cục Bộ', 'mqtt': 'MQTT', 'mqttPush': 'MQTT Push', 'mqttPushDataDropped': 'MQTT Push: Đã bỏ dữ liệu', 'pushInterruptionNotificationBody': 'Dữ liệu không đến được. Hãy kiểm tra kết nối và máy chủ của bạn.', 'mqttSubscribe': 'MQTT Subscribe', 'meshtasticPush': 'Meshtastic Push', 'meshtasticPushLastSent': 'Meshtastic Push (gửi lần cuối %{time})', 'coordinatesCloaked': 'Tọa độ đã che', 'checkpointEnabledHour': 'Đã bật điểm kiểm tra mỗi giờ', 'checkpointEnabledHours': 'Đã bật điểm kiểm tra mỗi %{value} giờ', 'checkpointEnabledSchedule': 'Đã bật điểm kiểm tra %{value}', 'ntpEnabled': 'Đã bật NTP', 'locationPrewarming': 'Làm nóng trước Location (Đang chờ)', 'locationPrewarmingAccuracy': 'Làm nóng trước Location (±%{accuracy} m)', 'oneRuleEnabled': '1 quy tắc đã bật', 'nRulesEnabled': '%{count} quy tắc đã bật
  568161:         r3 = {'studyActive': 'Nghiên cứu đang hoạt động', 'studyActiveMessage': 'Đang tham gia "%{studyName}". Cài đặt được quy định. Nhấn để biết thêm.', 'studySettingsLocked': 'Cấu hình ở đây được quy định bởi người nghiên cứu. Rời khỏi nghiên cứu để thay đổi.', 'exporting': 'Đang xuất bản ghi...', 'uploading': 'Đang tải bản ghi lên: %{progress}%', 'keepAppOpen': 'Giữ ứng dụng mở cho đến khi tải lên hoàn tất.'};
  568162:         r1[93] = r3;
  568163:         r3 = {'inertialSensors': 'Cảm biến quán tính', 'nonInertialSensors': 'Cảm biến phi quán tính', 'vision': 'Thị giác', 'watch': 'Đồng hồ', 'otherSensors': 'Cảm biến khác', 'deviceProperties': 'Thuộc tính thiết bị', 'bluetoothBeacons': 'Beacon Bluetooth'};
  568164:         r1[94] = r3;
  568165:         r2[18] = r1;
  568166:         r1 = {'language': 'Ngôn ngữ', 'troubleshooting': 'Để khắc phục sự cố, nhấn để truy cập tszheichoi.com/sensorloggerhelp', 'resetToDefaults': 'Đặt lại mặc định', 'restoreSettingsTitle': 'Khôi phục cài đặt mặc định', 'restoreSettingsMessage': 'Bạn có chắc chắn muốn khôi phục tất cả cài đặt về mặc định không? Dữ liệu đã thu thập sẽ không bị ảnh hưởng.', 'restore': 'Khôi phục', 'sendPhotos': 'Gửi hình ảnh', 'sendPhotosSubtitle': 'Bao gồm hình ảnh trong gói tin khi Camera được bật. Hình ảnh được mã hóa dưới dạng chuỗi base64 của byte JPEG. Chế độ video không được hỗ trợ.', 'streamDescription': 'Trong khi ghi, dữ liệu được truyền đến Sensor Logger Cloud, nơi bạn có thể xem trực tiếp trong Mission Control và tải xuống dưới dạng tệp zip theo giờ, trong và sau khi ghi.', 'streamEnableSubtitle': 'Mỗi bản ghi có một liên kết riêng tư đến Stream của nó. Bất kỳ ai có liên kết đều có thể xem, và Stream được tính vào dung lượng đám mây của bạn.', 'streamSendImagesSubtitle': 'Đưa hình ảnh vào Stream khi Camera được bật. Không hỗ trợ chế độ video.', 'manageStreamsDescription': 'Mở chi tiết của
  568167:         r3 = {'enable': 'Bật Stream', 'storageExplanation': 'Các Stream đã lưu được tính vào dung lượng đám mây của bạn.', 'tipAccess': 'Xem trực tiếp trực tuyến trong Mission Control. Tải xuống các tệp theo giờ hoặc truy cập mọi thứ bằng API.', 'tipPrivacy': 'Stream là riêng tư, nhưng bất kỳ ai có liên kết đều có thể xem, cả trong và sau khi ghi. Đặt lại liên kết để thu hồi quyền truy cập.', 'tipStorage': 'Nếu dung lượng đám mây đầy, việc truyền dữ liệu sẽ dừng nhưng bản ghi của bạn vẫn tiếp tục.', 'tipConnection': 'Nếu mất kết nối, vài phút dữ liệu sẽ được lưu đệm và gửi khi có kết nối trở lại. Bản sao cục bộ luôn đầy đủ.', 'learnMore': 'Tìm hiểu thêm về Streams'};
  568168:         r1[12] = r3;
  568169:         r3 = {'recordingMechanism': 'Cơ chế ghi', 'recordingWorkflow': 'Quy trình ghi', 'timestamps': 'Dấu thời gian', 'clock': 'Đồng hồ', 'microphone': 'Micrô', 'location': 'Vị trí', 'bluetooth': 'Bluetooth', 'customDecoders': 'Bộ giải mã tùy chỉnh', 'additionalData': 'Dữ liệu bổ sung', 'camera': 'Camera', 'watch': 'Apple Watch', 'checkpoint': 'Điểm kiểm tra', 'standardisation': 'Chuẩn hóa', 'httpPush': 'HTTP Push', 'mqttPublishing': 'MQTT Publishing', 'mqttSubscription': 'MQTT Subscription', 'pushInterruptions': 'Gián đoạn', 'meshtastic': 'Meshtastic', 'samplingFrequencies': 'Tần số lấy mẫu', 'samplingReference': 'Tham chiếu lấy mẫu', 'sensorSections': 'Phần cảm biến', 'annotationPresets': 'Mẫu chú thích', 'exportShareRestore': 'Xuất, Chia sẻ & Khôi phục', 'deviceSettings': 'Cài đặt thiết bị', 'language': 'Ngôn ngữ', 'manageStreams': 'Quản lý Stream', 'streamTips': 'Mẹo về Stream', 'audioIndicator': 'Chỉ báo Âm thanh'};
  568170:         r1[16] = r3;
  568171:         r3 = {'confirmBeforeEnding': 'Xác nhận trước khi kết thúc', 'confirmBeforeEndingSubtitle': 'Hiển thị hộp thoại khi nhấn nút "Kết thúc ghi" để ngăn thao tác nhầm.', 'smartName': 'Đặt tên thông minh', 'smartNameSubtitle': 'Tự động đặt tên bản ghi dựa trên vị trí, nếu cảm biến Vị trí được bật.', 'keepAwake': 'Giữ màn hình bật', 'keepAwakeSubtitle': 'Giữ màn hình bật và ngăn thiết bị khóa. Hữu ích cho bản ghi Camera và Bluetooth có thể không hoạt động trong nền.', 'keepAwakeOff': 'Tắt', 'keepAwakeOn': 'Bật', 'keepAwakeOnDim': 'Bật & Làm mờ', 'keepAwakeOnBlack': 'Bật & Màn hình đen', 'proximityLock': 'Khóa cận kề', 'proximityLockSubtitle': 'Tắt màn hình, ngay cả khi Giữ màn hình bật đang bật, trong khi ghi khi cảm biến cận kề được kích hoạt. Tránh thao tác nhầm và tiết kiệm pin khi điện thoại trong túi. Nếu không thì hoạt động như màn hình đang bật.', 'inlinePreview': 'Xem trước trực tiếp', 'inlinePreviewSubtitle': 'Hiển thị dữ liệu cảm biến trực tiếp trong khi ghi. Có thể ảnh hưởng hiệu suất trên thiết bị hạn chế tài nguyên.', 'liveActivity': 'Hoạt động trực tiếp', 'liveActivityS
  568172:         r1[17] = r3;
  568173:         r3 = {'workflow': 'Quy trình', 'workflowSubtitle': 'Trong chế độ cổ điển, dữ liệu được lưu trong nền để quản lý và xuất khi bản ghi kết thúc. Trong chế độ tích hợp, bạn sẽ được nhắc đổi tên và xuất. Dữ liệu luôn được lưu bất kể. Bản ghi kết thúc trên ứng dụng đồng hồ luôn theo quy trình cổ điển.', 'workflowClassic': 'Cổ điển', 'workflowIntegrated': 'Tích hợp', 'cacheNames': 'Lưu đệm tên', 'cacheNamesSubtitle': 'Khi bản ghi được đặt tên trong quy trình Tích hợp, lưu đệm tên và vị trí để các bản ghi trong tương lai được tạo trong phạm vi ~100m sẽ mặc định sử dụng nó.', 'cannotChangeInStudy': 'Bạn không thể thay đổi cài đặt quy trình khi đang trong nghiên cứu.'};
  568174:         r1[18] = r3;
  568175:         r3 = {'humanReadable': 'Dễ đọc', 'humanReadableSubtitle': 'Epoch nano giây và giây đã trôi qua luôn được ghi. Ngoài ra, ghi dấu thời gian ở định dạng dễ đọc.', 'humanReadableSubscription': 'Bạn cần đăng ký trả phí để bật dấu thời gian dễ đọc. Ngoài ra, bạn có thể tự phân tích dấu thời gian epoch trong xử lý hậu kỳ.', 'timestampFormat': 'Định dạng dấu thời gian', 'timestampFormatSubtitle': 'Cột dấu thời gian nên theo giờ địa phương hay UTC.'};
  568176:         r1[19] = r3;
  568177:         r3 = {'infoText': 'Chọn cách tạo dấu thời gian cho các phép đo.', 'deviceClockSubtitle': 'Sử dụng đồng hồ thiết bị cho dấu thời gian. Có thể trôi theo thời gian hoặc khác nhau giữa các thiết bị.', 'networkTimeProtocolSubtitle': 'Đồng bộ dấu thời gian với máy chủ Network Time Protocol (NTP). Hữu ích để căn chỉnh phép đo giữa các thiết bị.', 'ntpSubscription': 'Bạn cần đăng ký trả phí để bật đồng bộ NTP Time.'};
  568178:         r1[20] = r3;
  568179:         r3 = {'checkpoint': 'Bật điểm kiểm tra', 'checkpointSubtitle': 'Các bản ghi sẽ tự động được chia theo khoảng thời gian đã chỉ định, không gián đoạn.', 'interval': 'Khoảng thời gian', 'hour': '1 giờ', 'hours': '{{value}} giờ', 'backupCallout': 'Dùng cùng Sao lưu để tự động chia và tải lên các bản ghi dài mà không cần thao tác thủ công.', 'mode': 'Cách tính', 'modeRelative': 'Tương đối', 'modeTimeOfDay': 'Thời gian trong ngày', 'modeSubtitle': 'Ở Tương đối, khoảng thời gian được tính từ khi bắt đầu ghi. Ở Thời gian trong ngày, khoảng thời gian được tính từ nửa đêm theo giờ địa phương của thiết bị này.', 'scheduleDay': 'vào nửa đêm', 'scheduleHalfDay': 'vào nửa đêm và giữa trưa', 'scheduleHour': 'vào đầu mỗi giờ', 'scheduleEvery': 'mỗi {{value}} giờ tính từ nửa đêm'};
  568180:         r1[21] = r3;
  568181:         r3 = {'startStopTone': 'Âm Bắt đầu & Dừng', 'startStopToneSubtitle': 'Phát âm thanh khi bắt đầu và dừng ghi.', 'previewStart': 'Bắt đầu Ghi', 'previewStop': 'Kết thúc Ghi', 'intervalTone': 'Nhắc nhở Khoảng thời gian', 'intervalToneSubtitle': 'Phát âm thanh định kỳ trong khi ghi như một lời nhắc. Có thể ảnh hưởng đến cảm biến micrô.', 'toneType': 'Loại Âm', 'preview': 'Nghe thử Âm', 'sec': '{{value}}s', 'min': '{{value}}m', 'custom': 'Tùy chỉnh', 'change': 'Thay đổi', 'everySeconds': 'Mỗi {{value}} giây', 'everyMinutes': 'Mỗi {{value}} phút', 'intervalPromptTitle': 'Khoảng thời gian (giây)', 'intervalPromptMessage': 'Nhập khoảng thời gian từ 1 đến 86.400 giây (24 giờ).', 'invalidInterval': 'Khoảng thời gian Không hợp lệ', 'invalidIntervalMessage': 'Vui lòng nhập số nguyên từ 1 đến 86.400.'};
  568182:         r1[22] = r3;
  568183:         r3 = {'uncalibratedValues': 'Giá trị chưa hiệu chuẩn', 'uncalibratedValuesSubtitle': 'Chọn luồng dữ liệu nào của gia tốc kế, con quay hồi chuyển và từ kế được lưu. Chưa Hiệu Chuẩn ghi giá trị thô cho hậu xử lý cấp thấp hoặc tự kết hợp cảm biến. Các cảm biến khác và các luồng kết hợp như hướng và trọng lực không bị ảnh hưởng.', 'calibratedOnly': 'Chỉ Đã Hiệu Chuẩn', 'both': 'Cả Hai', 'uncalibratedOnly': 'Chỉ Chưa Hiệu Chuẩn', 'uncalibratedOnlyWarning': 'Các luồng đã hiệu chuẩn sẽ không được lưu. Hầu hết công cụ cần các tệp này.', 'uncalibratedUnavailableWarning': 'Thiết bị này không có gia tốc kế chưa hiệu chuẩn, nên sẽ không có dữ liệu gia tốc kế nào được ghi. Hãy chọn Cả Hai hoặc Chỉ Đã Hiệu Chuẩn.', 'additionalLocationData': 'Dữ liệu vị trí bổ sung', 'additionalLocationDataSubtitle': 'Theo mặc định, chỉ vị trí kết hợp được ghi. Ghi thêm phép đo chỉ từ GPS và chỉ từ mạng.', 'learnMoreLocation': 'Tìm hiểu thêm về dữ liệu vị trí', 'additionalOrientationData': 'Dữ liệu hướng bổ sung', 'additionalOrientationDataSubtitle': 'Khi bật, các cảm biến hướng sau được ghi:', 'learnMoreOr
  568184:         r1[23] = r3;
  568185:         r3 = {'highRateMotion': 'Chuyển động cổ tay tần số cao', 'highRateMotionSubtitle': 'Chỉ trên các mẫu Apple Watch mới nhất. Chuyển động cổ tay ở tần số cao hơn và dữ liệu chưa hiệu chuẩn ở tần số còn cao hơn nữa. Tệp lớn hơn và tốn pin hơn.', 'learnMoreHighRateMotion': 'Tìm hiểu thêm về chuyển động cổ tay tần số cao'};
~~~

### Hit 23: pseudo-source line 568404

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
  568392:         r1[1] = r3;
  568393:         r2[41] = r1;
  568394:         r1 = a4;
  568395:         r1['exports'] = r2;
  568396:         r0 = undefined;
  568397:         return r0;
  568398:     };
  568399:     r3 = r8.bind(r2)(r3, r7, r6);
  568400:     r8 = r0.__d;
  568401:     r7 = 1561;
  568402:     r6 = new Array(0);
  568403:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
  568404:         r2 = {'screenTitle': null, 'quickActions': null, 'common': null, 'license': null, 'validation': null, 'api': null, 'stories': null, 'addStory': null, 'storyTemplate': null, 'storyWizard': null, 'createStory': null, 'cloudUpload': null, 'appIconScreen': null, 'storyDetails': null, 'recordings': null, 'about': null, 'sensorSettings': null, 'plotsScreen': null, 'logger': null, 'settings': null, 'settingsSections': null, 'exportFormats': null, 'detailsScreen': null, 'addStudy': null, 'joinStudy': null, 'sandbox': null, 'citations': null, 'studyDetail': null, 'exportScreen': null, 'tagsScreen': null, 'studiesScreen': null, 'sensors': null, 'stateAlerts': null, 'deepLinks': null, 'cloudScreen': null, 'backupsScreen': null, 'healthCheck': null, 'skills': null, 'fileServer': null, 'liveActivity': null, 'stream': null, 'emojiPicker': null};
  568405:         r1 = {'logger': 'Kaydedici', 'recordings': 'Kayıtlar', 'studies': 'Çalışmalar', 'stories': 'Hikayeler', 'about': 'Hakkında', 'settings': 'Ayarlar', 'viewSensor': 'Sensörü Görüntüle', 'details': 'Detaylar', 'settingsPreview': 'Ayar Önizleme', 'questionnaire': 'Anket', 'whatsNew': 'Yenilikler', 'plot': 'Grafik', 'tags': 'Etiketler', 'subscribe': 'Abone Ol', 'appIcon': 'Uygulama Simgesi', 'export': 'Dışa Aktar', 'addStudy': 'Çalışma Ekle', 'studyDetail': 'Çalışma Detayı', 'aggregationSettings': 'Toplama Ayarları', 'parquetSettings': 'Parquet Ayarları', 'joinStudy': 'Çalışmaya Katıl', 'allSettings': 'Tüm Ayarlar', 'mapSelector': 'Harita Seçici', 'console': 'Konsol', 'cloud': 'Bulut', 'cloudRecording': 'Bulut Kaydı', 'cloudRecordingUpload': 'Bulut Kaydı Yükleme', 'storyDetails': 'Hikaye Detayları', 'addStory': 'Hikaye Ekle', 'createStory': 'Hikaye Oluştur', 'storyTemplate': 'Hikaye Şablonu', 'storyTemplateDetails': 'Hikaye Şablonu Detayları', 'storyWizard': 'Hikaye Sihirbazı', 'infoEditor': 'Bilgi Düzenleyici', 'update': 'Güncelle', 'createStudy': 'Çalışma Oluştur', 'rulesEditor':
  568406:         r2[0] = r1;
  568407:         r1 = {'toggleRecording': 'Kaydı Aç/Kapat', 'toggleRecordingSubtitle': 'Kaydı Başlat veya Bitir', 'joinStudy': 'Çalışmaya Katıl', 'joinStudySubtitle': 'Kod veya QR Kodu ile', 'dontDeleteMe': 'Dur! Beni Silme!', 'problemsHelp': 'Sorun mu var? Yardımcı Olabiliriz!', 'hereToHelp': 'Yardıma Hazırız'};
  568408:         r2[1] = r1;
  568409:         r1 = {'saveAsImage': 'Resim olarak kaydet', 'cancel': 'İptal', 'ok': 'Tamam', 'delete': 'Sil', 'done': 'Bitti', 'tags': 'Etiketler', 'export': 'Dışa Aktar', 'select': 'Seç', 'selectAll': 'Tümü', 'add': 'Ekle', 'later': 'Daha Sonra', 'continue': 'Devam', 'continueToApp': 'Uygulamaya Devam Et', 'openSettings': 'Ayarları Aç', 'upgrade': 'Yükselt', 'error': 'Hata', 'discard': 'Vazgeç', 'upload': 'Yükle', 'success': 'Başarılı'};
  568410:         r2[2] = r1;
  568411:         r1 = {'activated': 'Lisans Etkinleştirildi', 'activatedMessage': 'Lisansınız etkinleştirildi'};
  568412:         r2[3] = r1;
  568413:         r1 = {'requiredField': 'Bu alan zorunludur ve boş bırakılamaz.'};
  568414:         r2[4] = r1;
  568415:         r1 = {'noInternet': 'İnternete bağlı değilsiniz.', 'genericError': 'Bir hata oluştu. Lütfen daha sonra tekrar deneyin.', 'uploadError': 'Yükleme sırasında bir hata oluştu: %{error}'};
  568416:         r2[5] = r1;
  568417:         r1 = {'storiesTab': 'Hikayeler', 'recordingsTab': 'Kayıtlar', 'create': 'Oluştur', 'upload': 'Yükle', 'connectToInternet': 'İnternete Bağlan', 'noConnectionSubtitle': 'Bağlantı olmadan hikayeler ve kayıtlar yüklenemez.', 'whatAreStories': 'Hikayeler Nedir?', 'whatBullet1': 'Kayıtların pano görselleştirmeleri', 'whatBullet2': "Kolay paylaşım için web'de barındırılır", 'whatBullet3': 'Minimum kodlama ile veri işleme', 'tellStoriesWithData': 'Verilerle Hikaye Anlat', 'tellStoriesSubtitle': "Kayıtlarınızla veri odaklı hikayeler oluşturun ve web'de paylaşın.", 'foundStories': 'Size ait %{count} %{noun} bulundu. Sıfırdan oluşturun, mevcut bir Hikayeyi kopyalayın veya şablondan başlayın.', 'storyNounSingular': 'Hikaye', 'storyNounPlural': 'Hikaye', 'learnTo': 'Öğrenin:', 'uploadRecordings': 'Kayıtları Yükle', 'uploadRecordingsSubtitle': "Hikayelerde kullanılmak üzere kayıtları Sensor Logger Cloud'a yükleyin.", 'uploaded': '%{date} tarihinde yüklendi', 'recorded': '%{date} tarihinde kaydedildi'};
  568418:         r2[6] = r1;
~~~

### Hit 24: pseudo-source line 568454

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
  568442:         r2[17] = r1;
  568443:         r1 = {'startRecording': 'Kaydı Başlat', 'end': 'Bitir', 'endRecording': 'Kaydı Bitir', 'paused': 'Duraklatıldı', 'seconds': 'saniye', 'note': 'Not:', 'httpPush': 'HTTP Push', 'httpPushDataDropped': 'HTTP Push: Veri Kaybedildi', 'skipWriting': 'Yalnızca Akış, Yerel Kayıt Yok', 'mqtt': 'MQTT', 'mqttPush': 'MQTT Push', 'mqttPushDataDropped': 'MQTT Push: Veri Kaybedildi', 'pushInterruptionNotificationBody': 'Veriler ulaşmıyor. Bağlantınızı ve sunucunuzu kontrol edin.', 'mqttSubscribe': 'MQTT Abone Ol', 'meshtasticPush': 'Meshtastic Push', 'meshtasticPushLastSent': 'Meshtastic Push (son gönderim %{time})', 'coordinatesCloaked': 'Koordinatlar Gizlendi', 'checkpointEnabledHour': 'Kontrol Noktası Etkin (Saatte Bir)', 'checkpointEnabledHours': 'Kontrol Noktası Etkin (%{value} Saatte Bir)', 'checkpointEnabledSchedule': 'Kontrol Noktası Etkin (%{value})', 'ntpEnabled': 'NTP Etkin', 'locationPrewarming': 'Location Ön Isıtma (Bekleniyor)', 'locationPrewarmingAccuracy': 'Location Ön Isıtma (±%{accuracy} m)', 'oneRuleEnabled': '1 Kural Etkin', 'nRulesEnabled': '%{count} Kural Etkin', 'endRe
  568444:         r3 = {'studyActive': 'Çalışma Aktif', 'studyActiveMessage': '"%{studyName}" çalışmasına katılım. Ayarlar belirlenmiş. Daha fazlası için dokunun.', 'studySettingsLocked': 'Buradaki yapılandırma araştırmacı tarafından belirlenmiştir. Bunları değiştirmek için çalışmadan ayrılın.', 'exporting': 'Kayıt Dışa Aktarılıyor...', 'uploading': 'Kayıt Yükleniyor: %{progress}%', 'keepAppOpen': 'Yükleme tamamlanana kadar uygulamayı açık tutun.'};
  568445:         r1[93] = r3;
  568446:         r3 = {'inertialSensors': 'Atalet Sensörleri', 'nonInertialSensors': 'Atalet Dışı Sensörler', 'vision': 'Görüntü', 'watch': 'Saat', 'otherSensors': 'Diğer Sensörler', 'deviceProperties': 'Cihaz Özellikleri', 'bluetoothBeacons': 'Bluetooth İşaretçileri'};
  568447:         r1[94] = r3;
  568448:         r2[18] = r1;
  568449:         r1 = {'language': 'Dil', 'troubleshooting': 'Sorun giderme için tszheichoi.com/sensorloggerhelp adresini ziyaret etmek üzere dokunun', 'resetToDefaults': 'Varsayılanlara Sıfırla', 'restoreSettingsTitle': 'Ayarları Varsayılanlara Geri Yükle', 'restoreSettingsMessage': 'Tüm ayarları varsayılan değerlerine geri yüklemek istediğinizden emin misiniz? Topladığınız veriler bundan etkilenmeyecektir.', 'restore': 'Geri Yükle', 'sendPhotos': 'Görüntü Gönder', 'sendPhotosSubtitle': 'Kamera etkinken yüke görüntüleri dahil edin. Görüntüler JPEG baytlarının base64 dizesi olarak kodlanır. Video modu desteklenmez.', 'streamDescription': "Kayıt sırasında veriler Sensor Logger Cloud'a aktarılır; burada verileri Mission Control'de canlı izleyebilir, kayıt sırasında ve sonrasında saatlik zip dosyaları olarak indirebilirsiniz.", 'streamEnableSubtitle': "Her kayıt, Stream'ine özel bir bağlantı alır. Bağlantıya sahip herkes onu görebilir ve bulut depolama alanınızdan düşülür.", 'streamSendImagesSubtitle': "Kamera etkinken görüntüleri Stream'e dahil et. Video modu desteklenmez.", 'manageStreamsDescr
  568450:         r3 = {'enable': "Stream'i Etkinleştir", 'storageExplanation': "Saklanan Stream'ler bulut depolama alanınızdan düşülür.", 'tipAccess': "Mission Control'de çevrimiçi canlı izleyin. Saatlik dosyaları indirin veya bir API ile her şeye erişin.", 'tipPrivacy': "Stream'ler özeldir, ancak bağlantıya sahip herkes kayıt sırasında ve sonrasında görüntüleyebilir. Erişimi iptal etmek için bağlantıyı sıfırlayın.", 'tipStorage': 'Bulut depolama alanınız dolarsa veri akışı durur ama kaydınız devam eder.', 'tipConnection': 'Bağlantı kesilirse birkaç dakikalık veri arabelleğe alınır ve bağlantı geri geldiğinde gönderilir. Yerel kopya her zaman eksiksizdir.', 'learnMore': 'Streams hakkında daha fazla bilgi'};
  568451:         r1[12] = r3;
  568452:         r3 = {'recordingMechanism': 'Kayıt Mekanizması', 'recordingWorkflow': 'Kayıt İş Akışı', 'timestamps': 'Zaman Damgaları', 'clock': 'Saat', 'microphone': 'Mikrofon', 'location': 'Konum', 'bluetooth': 'Bluetooth', 'customDecoders': 'Özel Kod Çözücüler', 'additionalData': 'Ek Veri', 'camera': 'Kamera', 'watch': 'Apple Watch', 'checkpoint': 'Kontrol Noktası', 'standardisation': 'Standardizasyon', 'httpPush': 'HTTP Push', 'mqttPublishing': 'MQTT Yayınlama', 'mqttSubscription': 'MQTT Aboneliği', 'pushInterruptions': 'Kesintiler', 'meshtastic': 'Meshtastic', 'samplingFrequencies': 'Örnekleme Frekansları', 'samplingReference': 'Örnekleme Referansı', 'sensorSections': 'Sensör Bölümleri', 'annotationPresets': 'Açıklama Ön Ayarları', 'exportShareRestore': 'Dışa Aktar, Paylaş ve Geri Yükle', 'deviceSettings': 'Cihaz Ayarları', 'language': 'Dil', 'manageStreams': "Stream'leri Yönet", 'streamTips': 'Stream İpuçları', 'audioIndicator': 'Ses Göstergesi'};
  568453:         r1[16] = r3;
  568454:         r3 = {'confirmBeforeEnding': 'Bitirmeden Önce Onayla', 'confirmBeforeEndingSubtitle': 'Yanlışlıkla girişleri önlemek için "Kaydı Bitir" düğmesine dokunulduğunda bir iletişim kutusu görüntüler.', 'smartName': 'Akıllı Ad', 'smartNameSubtitle': 'Konum sensörü etkinse kayıtları konuma göre otomatik olarak adlandırır.', 'keepAwake': 'Uyanık Tut', 'keepAwakeSubtitle': 'Ekranı açık tutar ve cihazın kilitlenmesini engeller. Arka planda çalışmayabilecek Kamera ve Bluetooth kayıtları için faydalıdır.', 'keepAwakeOff': 'Kapalı', 'keepAwakeOn': 'Açık', 'keepAwakeOnDim': 'Açık ve Kısık', 'keepAwakeOnBlack': 'Açık ve Siyah', 'proximityLock': 'Yakınlık Kilidi', 'proximityLockSubtitle': 'Yakınlık sensörü tetiklendiğinde kayıt sırasında, Uyanık Tut açık olsa bile, ekranı kapatır. Telefon cepteyken yanlışlıkla girişleri önler ve pil tasarrufu sağlar. Aksi takdirde ekran açıkmış gibi davranır.', 'inlinePreview': 'Satır İçi Önizleme', 'inlinePreviewSubtitle': 'Kayıt sırasında canlı sensör verilerini görüntüleyin. Kaynak kısıtlı cihazlarda performansı etkileyebilir.', 'liveActivity': 'Canlı Etkin
  568455:         r1[17] = r3;
  568456:         r3 = {'workflow': 'İş Akışı', 'workflowSubtitle': 'Klasik modda, bir kayıt sona erdiğinde veri arka planda yönetim ve dışa aktarma için kaydedilir. Entegre modda, yeniden adlandırma ve dışa aktarma istenir. Veri her durumda kaydedilir. Saat uygulamasında sonlandırılan kayıtlar her zaman klasik iş akışını izler.', 'workflowClassic': 'Klasik', 'workflowIntegrated': 'Entegre', 'cacheNames': 'Adları Önbelleğe Al', 'cacheNamesSubtitle': 'Entegre iş akışında bir kayıt adlandırıldığında, ad ve konum önbelleğe alınır, böylece ~100m içinde yapılan gelecekteki kayıtlar varsayılan olarak bunu kullanır.', 'cannotChangeInStudy': 'Bir çalışma sırasında iş akışı ayarlarını değiştiremezsiniz.'};
  568457:         r1[18] = r3;
  568458:         r3 = {'humanReadable': 'Okunabilir', 'humanReadableSubtitle': 'Epoch nanosaniye ve geçen saniye her zaman kaydedilir. Ek olarak okunabilir formatta zaman damgaları da kaydeder.', 'humanReadableSubscription': 'Okunabilir zaman damgalarını etkinleştirmek için ücretli abonelik gereklidir. Alternatif olarak, epoch zaman damgalarını kendiniz sonradan işleyebilirsiniz.', 'timestampFormat': 'Zaman Damgası Formatı', 'timestampFormatSubtitle': 'Zaman damgası sütununun yerel saat mi yoksa UTC mi olması gerektiği.'};
  568459:         r1[19] = r3;
  568460:         r3 = {'infoText': 'Ölçümler için zaman damgalarının nasıl oluşturulacağını seçin.', 'deviceClockSubtitle': 'Zaman damgaları için cihaz saatini kullanır. Zamanla kayabilir veya cihazlar arasında farklılık gösterebilir.', 'networkTimeProtocolSubtitle': 'Zaman damgalarını bir Network Time Protocol (NTP) sunucusuyla senkronize edin. Cihazlar arasındaki ölçümleri hizalamak için faydalıdır.', 'ntpSubscription': 'NTP Zaman senkronizasyonunu etkinleştirmek için ücretli abonelik gereklidir.'};
  568461:         r1[20] = r3;
  568462:         r3 = {'checkpoint': 'Kontrol Noktasını Etkinleştir', 'checkpointSubtitle': 'Kayıtlar, belirtilen aralıkta kesintisiz ve otomatik olarak bölünecektir.', 'interval': 'Aralık', 'hour': '1 saat', 'hours': '{{value}} saat', 'backupCallout': 'Uzun kayıtları otomatik olarak bölüp yüklemek için Yedekleme ile birlikte kullanın; manuel adım gerekmez.', 'mode': 'Zamanlama', 'modeRelative': 'Göreceli', 'modeTimeOfDay': 'Günün Saati', 'modeSubtitle': 'Göreceli modunda aralık kaydın başladığı andan itibaren sayılır. Günün Saati modunda aralık bu cihazın yerel saatiyle gece yarısından itibaren sayılır.', 'scheduleDay': 'gece yarısında', 'scheduleHalfDay': 'gece yarısında ve öğlen', 'scheduleHour': 'her saat başında', 'scheduleEvery': 'gece yarısından itibaren her {{value}} saatte bir'};
  568463:         r1[21] = r3;
  568464:         r3 = {'startStopTone': 'Başlatma ve Durdurma Sesi', 'startStopToneSubtitle': 'Kayıt başladığında ve durduğunda bir ses çalar.', 'previewStart': 'Kayıt Başlangıcı', 'previewStop': 'Kayıt Sonu', 'intervalTone': 'Aralık Hatırlatıcı', 'intervalToneSubtitle': 'Kayıt sırasında hatırlatıcı olarak periyodik bir ton çalar. Mikrofon sensörüne müdahale edebilir.', 'toneType': 'Ton Türü', 'preview': 'Tonu Önizle', 'sec': '{{value}}s', 'min': '{{value}}m', 'custom': 'Özel', 'change': 'Değiştir', 'everySeconds': 'Her {{value}} saniyede', 'everyMinutes': 'Her {{value}} dakikada', 'intervalPromptTitle': 'Aralık (saniye)', 'intervalPromptMessage': '1 ile 86.400 saniye (24 saat) arasında bir aralık girin.', 'invalidInterval': 'Geçersiz Aralık', 'invalidIntervalMessage': 'Lütfen 1 ile 86.400 arasında bir tam sayı girin.'};
  568465:         r1[22] = r3;
  568466:         r3 = {'uncalibratedValues': 'Kalibre Edilmemiş Değerler', 'uncalibratedValuesSubtitle': 'İvmeölçer, jiroskop ve manyetometrenin hangi akışlarının kaydedileceğini seçin. Kalibre Edilmemiş, düşük seviyeli son işleme veya özel füzyon için ham değerleri kaydeder. Diğer sensörler ve yönelim ile yerçekimi gibi füzyon akışları etkilenmez.', 'calibratedOnly': 'Yalnız Kalibre', 'both': 'Her İkisi', 'uncalibratedOnly': 'Yalnız Kalibre Edilmemiş', 'uncalibratedOnlyWarning': 'Kalibre akışlar kaydedilmez. Çoğu araç bu dosyaları bekler.', 'uncalibratedUnavailableWarning': 'Bu cihazda kalibre edilmemiş ivmeölçer yok, bu nedenle hiç ivmeölçer verisi kaydedilmez. Her İkisi veya Yalnız Kalibre seçin.', 'additionalLocationData': 'Ek Konum Verisi', 'additionalLocationDataSubtitle': "Varsayılan olarak yalnızca birleştirilmiş konum kaydedilir. Yalnızca GPS'den ve yalnızca ağdan ek ölçümler kaydeder.", 'learnMoreLocation': 'Konum Verisi Hakkında Daha Fazla Bilgi', 'additionalOrientationData': 'Ek Yönelim Verisi', 'additionalOrientationDataSubtitle': 'Etkinleştirildiğinde, aşağıdaki yönelim sensörle
  568467:         r1[23] = r3;
  568468:         r3 = {'highRateMotion': 'Yüksek Hızlı Bilek Hareketi', 'highRateMotionSubtitle': 'Yalnızca en yeni Apple Watch modellerinde. Bilek hareketi daha yüksek hızda, kalibre edilmemiş veriler ise daha da yüksek hızda kaydedilir. Dosyalar büyür ve pil kullanımı artar.', 'learnMoreHighRateMotion': 'Yüksek Hızlı Bilek Hareketi Hakkında Daha Fazla Bilgi'};
~~~

### Hit 25: pseudo-source line 568687

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
  568675:         r1[1] = r3;
  568676:         r2[41] = r1;
  568677:         r1 = a4;
  568678:         r1['exports'] = r2;
  568679:         r0 = undefined;
  568680:         return r0;
  568681:     };
  568682:     r3 = r8.bind(r2)(r3, r7, r6);
  568683:     r8 = r0.__d;
  568684:     r7 = 1562;
  568685:     r6 = new Array(0);
  568686:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
  568687:         r2 = {'screenTitle': null, 'quickActions': null, 'common': null, 'license': null, 'validation': null, 'api': null, 'stories': null, 'addStory': null, 'storyTemplate': null, 'storyWizard': null, 'createStory': null, 'cloudUpload': null, 'appIconScreen': null, 'storyDetails': null, 'recordings': null, 'about': null, 'sensorSettings': null, 'plotsScreen': null, 'logger': null, 'settings': null, 'settingsSections': null, 'exportFormats': null, 'detailsScreen': null, 'addStudy': null, 'joinStudy': null, 'sandbox': null, 'citations': null, 'studyDetail': null, 'exportScreen': null, 'tagsScreen': null, 'studiesScreen': null, 'sensors': null, 'stateAlerts': null, 'deepLinks': null, 'cloudScreen': null, 'backupsScreen': null, 'healthCheck': null, 'skills': null, 'fileServer': null, 'liveActivity': null, 'stream': null, 'emojiPicker': null};
  568688:         r1 = {'logger': 'Perekam', 'recordings': 'Rekaman', 'studies': 'Studi', 'stories': 'Cerita', 'about': 'Tentang', 'settings': 'Pengaturan', 'viewSensor': 'Lihat Sensor', 'details': 'Detail', 'settingsPreview': 'Pratinjau Pengaturan', 'questionnaire': 'Kuesioner', 'whatsNew': 'Yang Baru', 'plot': 'Grafik', 'tags': 'Label', 'subscribe': 'Berlangganan', 'appIcon': 'Ikon Aplikasi', 'export': 'Ekspor', 'addStudy': 'Tambah Studi', 'studyDetail': 'Detail Studi', 'aggregationSettings': 'Pengaturan Agregasi', 'parquetSettings': 'Pengaturan Parquet', 'joinStudy': 'Gabung Studi', 'allSettings': 'Semua Pengaturan', 'mapSelector': 'Pemilih Peta', 'console': 'Konsol', 'cloud': 'Cloud', 'cloudRecording': 'Rekaman Cloud', 'cloudRecordingUpload': 'Unggah Rekaman Cloud', 'storyDetails': 'Detail Cerita', 'addStory': 'Tambah Cerita', 'createStory': 'Buat Cerita', 'storyTemplate': 'Template Cerita', 'storyTemplateDetails': 'Detail Template Cerita', 'storyWizard': 'Panduan Cerita', 'infoEditor': 'Editor Info', 'update': 'Perbarui', 'createStudy': 'Buat Studi', 'rulesEditor': 'Editor Aturan', 'rules
  568689:         r2[0] = r1;
  568690:         r1 = {'toggleRecording': 'Aktifkan/Nonaktifkan Rekaman', 'toggleRecordingSubtitle': 'Mulai atau Akhiri Rekaman', 'joinStudy': 'Gabung Studi', 'joinStudySubtitle': 'Dengan Kode atau Kode QR', 'dontDeleteMe': 'Tunggu! Jangan Hapus Saya!', 'problemsHelp': 'Ada Masalah? Kami Bisa Bantu!', 'hereToHelp': 'Kami Siap Membantu'};
  568691:         r2[1] = r1;
  568692:         r1 = {'saveAsImage': 'Simpan sebagai gambar', 'cancel': 'Batal', 'ok': 'OK', 'delete': 'Hapus', 'done': 'Selesai', 'tags': 'Label', 'export': 'Ekspor', 'select': 'Pilih', 'selectAll': 'Semua', 'add': 'Tambah', 'later': 'Nanti', 'continue': 'Lanjutkan', 'continueToApp': 'Lanjutkan ke Aplikasi', 'openSettings': 'Buka Pengaturan', 'upgrade': 'Tingkatkan', 'error': 'Kesalahan', 'discard': 'Buang', 'upload': 'Unggah', 'success': 'Berhasil'};
  568693:         r2[2] = r1;
  568694:         r1 = {'activated': 'Lisensi Diaktifkan', 'activatedMessage': 'Lisensi Anda telah diaktifkan'};
  568695:         r2[3] = r1;
  568696:         r1 = {'requiredField': 'Kolom ini wajib diisi dan tidak boleh kosong.'};
  568697:         r2[4] = r1;
  568698:         r1 = {'noInternet': 'Anda tidak terhubung ke internet.', 'genericError': 'Terjadi kesalahan. Silakan coba lagi nanti.', 'uploadError': 'Terjadi kesalahan saat mengunggah: %{error}'};
  568699:         r2[5] = r1;
  568700:         r1 = {'storiesTab': 'Cerita', 'recordingsTab': 'Rekaman', 'create': 'Buat', 'upload': 'Unggah', 'connectToInternet': 'Hubungkan ke Internet', 'noConnectionSubtitle': 'Tidak dapat memuat cerita dan rekaman tanpa koneksi.', 'whatAreStories': 'Apa itu Cerita?', 'whatBullet1': 'Visualisasi dasbor dari rekaman', 'whatBullet2': 'Dihosting di web untuk berbagi mudah', 'whatBullet3': 'Pemrosesan data dengan coding minimal', 'tellStoriesWithData': 'Ceritakan Kisah dengan Data', 'tellStoriesSubtitle': 'Buat cerita berbasis data dengan rekaman Anda dan bagikan di web.', 'foundStories': 'Ditemukan %{count} %{noun} milik Anda. Buat lagi dari awal, duplikasi Cerita yang ada atau mulai dari template.', 'storyNounSingular': 'Cerita', 'storyNounPlural': 'Cerita', 'learnTo': 'Pelajari cara:', 'uploadRecordings': 'Unggah Rekaman', 'uploadRecordingsSubtitle': 'Unggah rekaman ke Sensor Logger Cloud untuk digunakan dalam Cerita.', 'uploaded': 'Diunggah %{date}', 'recorded': 'Direkam %{date}'};
  568701:         r2[6] = r1;
~~~

### Hit 26: pseudo-source line 568737

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
  568725:         r2[17] = r1;
  568726:         r1 = {'startRecording': 'Mulai Rekaman', 'end': 'Akhiri', 'endRecording': 'Akhiri Rekaman', 'paused': 'Dijeda', 'seconds': 'detik', 'note': 'Catatan:', 'httpPush': 'HTTP Push', 'httpPushDataDropped': 'HTTP Push: Data Terbuang', 'skipWriting': 'Hanya Streaming, Tanpa Rekaman Lokal', 'mqtt': 'MQTT', 'mqttPush': 'MQTT Push', 'mqttPushDataDropped': 'MQTT Push: Data Terbuang', 'pushInterruptionNotificationBody': 'Data tidak sampai. Periksa koneksi dan server Anda.', 'mqttSubscribe': 'MQTT Subscribe', 'meshtasticPush': 'Meshtastic Push', 'meshtasticPushLastSent': 'Meshtastic Push (terakhir dikirim %{time})', 'coordinatesCloaked': 'Koordinat Disamarkan', 'checkpointEnabledHour': 'Titik Periksa Aktif Setiap Jam', 'checkpointEnabledHours': 'Titik Periksa Aktif Setiap %{value} Jam', 'checkpointEnabledSchedule': 'Titik Periksa Aktif (%{value})', 'ntpEnabled': 'NTP Aktif', 'locationPrewarming': 'Pemanasan Awal Location (Menunggu)', 'locationPrewarmingAccuracy': 'Pemanasan Awal Location (±%{accuracy} m)', 'oneRuleEnabled': '1 Aturan Aktif', 'nRulesEnabled': '%{count} Aturan Aktif', 'endRe
  568727:         r3 = {'studyActive': 'Studi Aktif', 'studyActiveMessage': 'Berpartisipasi dalam "%{studyName}". Pengaturan ditentukan. Ketuk untuk info lebih lanjut.', 'studySettingsLocked': 'Konfigurasi di sini ditentukan oleh peneliti. Keluar dari studi untuk mengubahnya.', 'exporting': 'Mengekspor Rekaman...', 'uploading': 'Mengunggah Rekaman: %{progress}%', 'keepAppOpen': 'Biarkan aplikasi terbuka sampai unggahan selesai.'};
  568728:         r1[93] = r3;
  568729:         r3 = {'inertialSensors': 'Sensor Inersia', 'nonInertialSensors': 'Sensor Non-inersia', 'vision': 'Penglihatan', 'watch': 'Jam Tangan', 'otherSensors': 'Sensor Lainnya', 'deviceProperties': 'Properti Perangkat', 'bluetoothBeacons': 'Beacon Bluetooth'};
  568730:         r1[94] = r3;
  568731:         r2[18] = r1;
  568732:         r1 = {'language': 'Bahasa', 'troubleshooting': 'Untuk pemecahan masalah, ketuk untuk mengunjungi tszheichoi.com/sensorloggerhelp', 'resetToDefaults': 'Atur Ulang ke Default', 'restoreSettingsTitle': 'Kembalikan Pengaturan ke Default', 'restoreSettingsMessage': 'Apakah Anda yakin ingin mengembalikan semua pengaturan ke default? Data yang telah dikumpulkan tidak akan terpengaruh.', 'restore': 'Kembalikan', 'sendPhotos': 'Kirim Gambar', 'sendPhotosSubtitle': 'Sertakan gambar dalam payload saat Kamera aktif. Gambar dikodekan dalam string base64 dari byte JPEG. Mode video tidak didukung.', 'streamDescription': 'Selama perekaman, data dialirkan ke Sensor Logger Cloud, tempat Anda dapat menontonnya secara langsung di Mission Control dan mengunduhnya sebagai file zip per jam, selama dan setelah perekaman.', 'streamEnableSubtitle': 'Setiap rekaman mendapat tautan pribadi ke Stream-nya. Siapa pun yang memiliki tautan dapat melihatnya, dan itu dihitung dalam penyimpanan cloud Anda.', 'streamSendImagesSubtitle': 'Sertakan gambar dalam Stream saat Kamera diaktifkan. Mode video tidak diduk
  568733:         r3 = {'enable': 'Aktifkan Stream', 'storageExplanation': 'Stream yang tersimpan dihitung dalam penyimpanan cloud Anda.', 'tipAccess': 'Tonton langsung secara online di Mission Control. Unduh file per jam atau akses semuanya dengan API.', 'tipPrivacy': 'Stream bersifat pribadi, tetapi siapa pun yang memiliki tautan dapat melihatnya, selama dan setelah perekaman. Reset tautan untuk mencabut akses.', 'tipStorage': 'Jika penyimpanan cloud Anda penuh, streaming berhenti tetapi perekaman Anda tetap berjalan.', 'tipConnection': 'Jika koneksi terputus, beberapa menit data disimpan sementara dan dikirim saat koneksi kembali. Salinan lokal selalu lengkap.', 'learnMore': 'Pelajari lebih lanjut tentang Streams'};
  568734:         r1[12] = r3;
  568735:         r3 = {'recordingMechanism': 'Mekanisme Perekaman', 'recordingWorkflow': 'Alur Kerja Perekaman', 'timestamps': 'Tanda Waktu', 'clock': 'Jam', 'microphone': 'Mikrofon', 'location': 'Lokasi', 'bluetooth': 'Bluetooth', 'customDecoders': 'Dekoder Kustom', 'additionalData': 'Data Tambahan', 'camera': 'Kamera', 'watch': 'Apple Watch', 'checkpoint': 'Titik Periksa', 'standardisation': 'Standardisasi', 'httpPush': 'HTTP Push', 'mqttPublishing': 'MQTT Publishing', 'mqttSubscription': 'MQTT Subscription', 'pushInterruptions': 'Gangguan', 'meshtastic': 'Meshtastic', 'samplingFrequencies': 'Frekuensi Sampling', 'samplingReference': 'Referensi Sampling', 'sensorSections': 'Bagian Sensor', 'annotationPresets': 'Preset Anotasi', 'exportShareRestore': 'Ekspor, Bagikan & Pulihkan', 'deviceSettings': 'Pengaturan Perangkat', 'language': 'Bahasa', 'manageStreams': 'Kelola Stream', 'streamTips': 'Tips Stream', 'audioIndicator': 'Indikator Audio'};
  568736:         r1[16] = r3;
  568737:         r3 = {'confirmBeforeEnding': 'Konfirmasi Sebelum Mengakhiri', 'confirmBeforeEndingSubtitle': 'Menampilkan dialog saat mengetuk tombol "Akhiri Rekaman" untuk mencegah input yang tidak disengaja.', 'smartName': 'Nama Pintar', 'smartNameSubtitle': 'Secara otomatis memberi nama rekaman berdasarkan lokasi, jika sensor Lokasi diaktifkan.', 'keepAwake': 'Tetap Terjaga', 'keepAwakeSubtitle': 'Menjaga layar tetap menyala dan mencegah perangkat terkunci. Berguna untuk rekaman Kamera dan Bluetooth yang mungkin tidak berfungsi di latar belakang.', 'keepAwakeOff': 'Mati', 'keepAwakeOn': 'Nyala', 'keepAwakeOnDim': 'Nyala & Redup', 'keepAwakeOnBlack': 'Nyala & Hitam', 'proximityLock': 'Kunci Sensor Jarak', 'proximityLockSubtitle': 'Mematikan layar, bahkan jika Tetap Terjaga menyala, selama perekaman saat sensor jarak dipicu. Mencegah input yang tidak disengaja dan menghemat baterai saat ponsel di saku. Jika tidak, berperilaku seolah layar menyala.', 'inlinePreview': 'Pratinjau Inline', 'inlinePreviewSubtitle': 'Menampilkan data sensor langsung selama perekaman. Dapat mempengaruhi kinerja pa
  568738:         r1[17] = r3;
  568739:         r3 = {'workflow': 'Alur Kerja', 'workflowSubtitle': 'Dalam mode klasik, data disimpan di latar belakang untuk pengelolaan dan ekspor saat rekaman berakhir. Dalam mode terintegrasi, Anda akan diminta untuk mengubah nama dan mengekspor. Data selalu disimpan bagaimanapun. Rekaman yang diakhiri di aplikasi jam tangan selalu mengikuti alur kerja klasik.', 'workflowClassic': 'Klasik', 'workflowIntegrated': 'Terintegrasi', 'cacheNames': 'Cache Nama', 'cacheNamesSubtitle': 'Saat rekaman diberi nama dalam alur kerja Terintegrasi, cache nama dan lokasi sehingga rekaman selanjutnya yang dibuat dalam ~100m akan menggunakannya secara default.', 'cannotChangeInStudy': 'Anda tidak dapat mengubah pengaturan alur kerja saat dalam studi.'};
  568740:         r1[18] = r3;
  568741:         r3 = {'humanReadable': 'Mudah Dibaca', 'humanReadableSubtitle': 'Epoch nanodetik dan detik berlalu selalu dicatat. Selain itu, catat tanda waktu dalam format yang mudah dibaca.', 'humanReadableSubscription': 'Anda memerlukan langganan berbayar untuk mengaktifkan tanda waktu yang mudah dibaca. Sebagai alternatif, Anda dapat mengurai tanda waktu epoch sendiri dalam pasca-pemrosesan.', 'timestampFormat': 'Format Tanda Waktu', 'timestampFormatSubtitle': 'Apakah kolom tanda waktu harus dalam waktu lokal atau UTC.'};
  568742:         r1[19] = r3;
  568743:         r3 = {'infoText': 'Pilih cara tanda waktu dihasilkan untuk pengukuran.', 'deviceClockSubtitle': 'Gunakan jam perangkat untuk tanda waktu. Dapat bergeser seiring waktu atau bervariasi antar perangkat.', 'networkTimeProtocolSubtitle': 'Sinkronisasi tanda waktu ke server Network Time Protocol (NTP). Berguna untuk menyelaraskan pengukuran antar perangkat.', 'ntpSubscription': 'Anda memerlukan langganan berbayar untuk mengaktifkan sinkronisasi NTP Time.'};
  568744:         r1[20] = r3;
  568745:         r3 = {'checkpoint': 'Aktifkan Titik Periksa', 'checkpointSubtitle': 'Rekaman akan otomatis dibagi pada interval yang ditentukan, tanpa gangguan.', 'interval': 'Interval', 'hour': '1 jam', 'hours': '{{value}} jam', 'backupCallout': 'Gunakan bersama Backup untuk membagi dan mengunggah rekaman panjang secara otomatis, tanpa langkah manual.', 'mode': 'Waktu', 'modeRelative': 'Relatif', 'modeTimeOfDay': 'Jam Tertentu', 'modeSubtitle': 'Pada Relatif, interval dihitung sejak perekaman dimulai. Pada Jam Tertentu, interval dihitung dari tengah malam dalam waktu lokal perangkat ini.', 'scheduleDay': 'pada tengah malam', 'scheduleHalfDay': 'pada tengah malam dan tengah hari', 'scheduleHour': 'pada awal setiap jam', 'scheduleEvery': 'setiap {{value}} jam mulai dari tengah malam'};
  568746:         r1[21] = r3;
  568747:         r3 = {'startStopTone': 'Nada Mulai & Berhenti', 'startStopToneSubtitle': 'Memutar suara saat perekaman dimulai dan berhenti.', 'previewStart': 'Mulai Rekaman', 'previewStop': 'Akhir Rekaman', 'intervalTone': 'Pengingat Interval', 'intervalToneSubtitle': 'Memutar nada berkala selama perekaman sebagai pengingat. Dapat mengganggu sensor mikrofon.', 'toneType': 'Jenis Nada', 'preview': 'Pratinjau Nada', 'sec': '{{value}}s', 'min': '{{value}}m', 'custom': 'Kustom', 'change': 'Ubah', 'everySeconds': 'Setiap {{value}} detik', 'everyMinutes': 'Setiap {{value}} menit', 'intervalPromptTitle': 'Interval (detik)', 'intervalPromptMessage': 'Masukkan interval antara 1 dan 86.400 detik (24 jam).', 'invalidInterval': 'Interval Tidak Valid', 'invalidIntervalMessage': 'Silakan masukkan bilangan bulat antara 1 dan 86.400.'};
  568748:         r1[22] = r3;
  568749:         r3 = {'uncalibratedValues': 'Nilai Tidak Terkalibrasi', 'uncalibratedValuesSubtitle': 'Pilih aliran data akselerometer, giroskop, dan magnetometer yang disimpan. Tak Terkalibrasi mencatat nilai mentah untuk pasca-pemrosesan tingkat rendah atau fusi kustom. Sensor lain dan aliran fusi seperti orientasi dan gravitasi tidak terpengaruh.', 'calibratedOnly': 'Hanya Terkalibrasi', 'both': 'Keduanya', 'uncalibratedOnly': 'Hanya Tak Terkalibrasi', 'uncalibratedOnlyWarning': 'Aliran terkalibrasi tidak disimpan. Sebagian besar alat mengharapkan berkas ini.', 'uncalibratedUnavailableWarning': 'Perangkat ini tidak memiliki akselerometer tak terkalibrasi, sehingga tidak ada data akselerometer yang akan direkam. Pilih Keduanya atau Hanya Terkalibrasi.', 'additionalLocationData': 'Data Lokasi Tambahan', 'additionalLocationDataSubtitle': 'Secara default, hanya lokasi gabungan yang dicatat. Catat pengukuran tambahan dari GPS saja dan dari jaringan saja.', 'learnMoreLocation': 'Pelajari Lebih Lanjut tentang Data Lokasi', 'additionalOrientationData': 'Data Orientasi Tambahan', 'additionalOrient
  568750:         r1[23] = r3;
  568751:         r3 = {'highRateMotion': 'Gerakan Pergelangan Laju Tinggi', 'highRateMotionSubtitle': 'Hanya di model Apple Watch terbaru. Gerakan pergelangan dengan laju lebih tinggi dan data tidak terkalibrasi dengan laju yang lebih tinggi lagi. File lebih besar dan penggunaan baterai lebih tinggi.', 'learnMoreHighRateMotion': 'Pelajari Lebih Lanjut tentang Gerakan Pergelangan Laju Tinggi'};
~~~

### Hit 27: pseudo-source line 573240

Nearby function markers: getCheckpointMode (line 573097); setCheckpointMode (line 573116); getCheckpointScheduleLabel (line 573126); getConfirmEnding (line 573182); setConfirmEnding (line 573201); getInlinePreview (line 573211); setInlinePreview (line 573230); getLiveActivity (line 573240)

~~~text
  573228:             };
  573229:             r6['getInlinePreview'] = r8;
  573230:             r8 = function(a0, a1) { // Original name: setInlinePreview
  573231:                 r2 = {'inlinePreview': null};
  573232:                 r1 = a1;
  573233:                 r2[0] = r1;
  573234:                 r0 = undefined;
  573235:                 r1 = a0;
  573236:                 r1 = r1.bind(r0)(r2);
  573237:                 return r1;
  573238:             };
  573239:             r6['setInlinePreview'] = r8;
  573240:             r8 = function(a0) { // Original name: getLiveActivity
  573241:                 _fun13797: for(var _fun13797_ip = 0; ; ) switch(_fun13797_ip) {
  573242: case 0:
  573243:                     r3 = a0;
  573244:                     r0 = null;
  573245:                     r1 = r3 == r0;
  573246:                     r2 = undefined;
  573247:                     if(r1) { _fun13797_ip = 20; continue _fun13797 }
  573248: case 14:
  573249:                     r2 = r3.liveActivity;
  573250: case 20:
  573251:                     if(!(r2 == r0)) { _fun13797_ip = 26; continue _fun13797 }
  573252: case 24:
  573253:                     r2 = false;
  573254: case 26:
~~~

### Hit 28: pseudo-source line 573249

Nearby function markers: getCheckpointMode (line 573097); setCheckpointMode (line 573116); getCheckpointScheduleLabel (line 573126); getConfirmEnding (line 573182); setConfirmEnding (line 573201); getInlinePreview (line 573211); setInlinePreview (line 573230); getLiveActivity (line 573240)

~~~text
  573237:                 return r1;
  573238:             };
  573239:             r6['setInlinePreview'] = r8;
  573240:             r8 = function(a0) { // Original name: getLiveActivity
  573241:                 _fun13797: for(var _fun13797_ip = 0; ; ) switch(_fun13797_ip) {
  573242: case 0:
  573243:                     r3 = a0;
  573244:                     r0 = null;
  573245:                     r1 = r3 == r0;
  573246:                     r2 = undefined;
  573247:                     if(r1) { _fun13797_ip = 20; continue _fun13797 }
  573248: case 14:
  573249:                     r2 = r3.liveActivity;
  573250: case 20:
  573251:                     if(!(r2 == r0)) { _fun13797_ip = 26; continue _fun13797 }
  573252: case 24:
  573253:                     r2 = false;
  573254: case 26:
  573255:                     return r2;
  573256:                 }
  573257:             };
  573258:             r6['getLiveActivity'] = r8;
  573259:             r8 = function(a0, a1) { // Original name: setLiveActivity
  573260:                 r2 = {'liveActivity': null};
  573261:                 r1 = a1;
  573262:                 r2[0] = r1;
  573263:                 r0 = undefined;
~~~

### Hit 29: pseudo-source line 573258

Nearby function markers: getCheckpointMode (line 573097); setCheckpointMode (line 573116); getCheckpointScheduleLabel (line 573126); getConfirmEnding (line 573182); setConfirmEnding (line 573201); getInlinePreview (line 573211); setInlinePreview (line 573230); getLiveActivity (line 573240)

~~~text
  573246:                     r2 = undefined;
  573247:                     if(r1) { _fun13797_ip = 20; continue _fun13797 }
  573248: case 14:
  573249:                     r2 = r3.liveActivity;
  573250: case 20:
  573251:                     if(!(r2 == r0)) { _fun13797_ip = 26; continue _fun13797 }
  573252: case 24:
  573253:                     r2 = false;
  573254: case 26:
  573255:                     return r2;
  573256:                 }
  573257:             };
  573258:             r6['getLiveActivity'] = r8;
  573259:             r8 = function(a0, a1) { // Original name: setLiveActivity
  573260:                 r2 = {'liveActivity': null};
  573261:                 r1 = a1;
  573262:                 r2[0] = r1;
  573263:                 r0 = undefined;
  573264:                 r1 = a0;
  573265:                 r1 = r1.bind(r0)(r2);
  573266:                 return r1;
  573267:             };
  573268:             r6['setLiveActivity'] = r8;
  573269:             r8 = function(a0) { // Original name: getInlinePreviewHistory
  573270:                 _fun13799: for(var _fun13799_ip = 0; ; ) switch(_fun13799_ip) {
  573271: case 0:
  573272:                     r4 = a0;
~~~

### Hit 30: pseudo-source line 573259

Nearby function markers: setCheckpointMode (line 573116); getCheckpointScheduleLabel (line 573126); getConfirmEnding (line 573182); setConfirmEnding (line 573201); getInlinePreview (line 573211); setInlinePreview (line 573230); getLiveActivity (line 573240); setLiveActivity (line 573259)

~~~text
  573247:                     if(r1) { _fun13797_ip = 20; continue _fun13797 }
  573248: case 14:
  573249:                     r2 = r3.liveActivity;
  573250: case 20:
  573251:                     if(!(r2 == r0)) { _fun13797_ip = 26; continue _fun13797 }
  573252: case 24:
  573253:                     r2 = false;
  573254: case 26:
  573255:                     return r2;
  573256:                 }
  573257:             };
  573258:             r6['getLiveActivity'] = r8;
  573259:             r8 = function(a0, a1) { // Original name: setLiveActivity
  573260:                 r2 = {'liveActivity': null};
  573261:                 r1 = a1;
  573262:                 r2[0] = r1;
  573263:                 r0 = undefined;
  573264:                 r1 = a0;
  573265:                 r1 = r1.bind(r0)(r2);
  573266:                 return r1;
  573267:             };
  573268:             r6['setLiveActivity'] = r8;
  573269:             r8 = function(a0) { // Original name: getInlinePreviewHistory
  573270:                 _fun13799: for(var _fun13799_ip = 0; ; ) switch(_fun13799_ip) {
  573271: case 0:
  573272:                     r4 = a0;
  573273:                     r1 = null;
~~~

### Hit 31: pseudo-source line 573260

Nearby function markers: setCheckpointMode (line 573116); getCheckpointScheduleLabel (line 573126); getConfirmEnding (line 573182); setConfirmEnding (line 573201); getInlinePreview (line 573211); setInlinePreview (line 573230); getLiveActivity (line 573240); setLiveActivity (line 573259)

~~~text
  573248: case 14:
  573249:                     r2 = r3.liveActivity;
  573250: case 20:
  573251:                     if(!(r2 == r0)) { _fun13797_ip = 26; continue _fun13797 }
  573252: case 24:
  573253:                     r2 = false;
  573254: case 26:
  573255:                     return r2;
  573256:                 }
  573257:             };
  573258:             r6['getLiveActivity'] = r8;
  573259:             r8 = function(a0, a1) { // Original name: setLiveActivity
  573260:                 r2 = {'liveActivity': null};
  573261:                 r1 = a1;
  573262:                 r2[0] = r1;
  573263:                 r0 = undefined;
  573264:                 r1 = a0;
  573265:                 r1 = r1.bind(r0)(r2);
  573266:                 return r1;
  573267:             };
  573268:             r6['setLiveActivity'] = r8;
  573269:             r8 = function(a0) { // Original name: getInlinePreviewHistory
  573270:                 _fun13799: for(var _fun13799_ip = 0; ; ) switch(_fun13799_ip) {
  573271: case 0:
  573272:                     r4 = a0;
  573273:                     r1 = null;
  573274:                     r2 = r4 == r1;
~~~

### Hit 32: pseudo-source line 573268

Nearby function markers: setCheckpointMode (line 573116); getCheckpointScheduleLabel (line 573126); getConfirmEnding (line 573182); setConfirmEnding (line 573201); getInlinePreview (line 573211); setInlinePreview (line 573230); getLiveActivity (line 573240); setLiveActivity (line 573259)

~~~text
  573256:                 }
  573257:             };
  573258:             r6['getLiveActivity'] = r8;
  573259:             r8 = function(a0, a1) { // Original name: setLiveActivity
  573260:                 r2 = {'liveActivity': null};
  573261:                 r1 = a1;
  573262:                 r2[0] = r1;
  573263:                 r0 = undefined;
  573264:                 r1 = a0;
  573265:                 r1 = r1.bind(r0)(r2);
  573266:                 return r1;
  573267:             };
  573268:             r6['setLiveActivity'] = r8;
  573269:             r8 = function(a0) { // Original name: getInlinePreviewHistory
  573270:                 _fun13799: for(var _fun13799_ip = 0; ; ) switch(_fun13799_ip) {
  573271: case 0:
  573272:                     r4 = a0;
  573273:                     r1 = null;
  573274:                     r2 = r4 == r1;
  573275:                     r3 = undefined;
  573276:                     if(r2) { _fun13799_ip = 20; continue _fun13799 }
  573277: case 14:
  573278:                     r3 = r4.inlinePreviewHistory;
  573279: case 20:
  573280:                     if(!(r3 == r1)) { _fun13799_ip = 27; continue _fun13799 }
  573281: case 24:
  573282:                     r3 = 50;
~~~

### Hit 33: pseudo-source line 575799

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
  575787:                 return r2;
  575788:             };
  575789:             var _closure0_slot45 = r2;
  575790:             r5 = r2.bind(r1)();
  575791:             r4 = r5.map;
  575792:             r2 = function(a0) {
  575793:                 r0 = a0;
  575794:                 r0 = r0.title;
  575795:                 return r0;
  575796:             };
  575797:             r2 = r4.bind(r5)(r2);
  575798:             var _closure0_slot46 = r2;
  575799:             r2 = ['workflow', 'camera', 'sensorState', 'http', 'mqtt', 'meshtastic', 'pushInterruptions', 'stream', 'flash', 'imageQuality', 'additionalLocation', 'uncalibrated', 'watchHighRateMotion', 'checkpoint', 'checkpointHours', 'checkpointMode', 'confirmEnding', 'liveActivity', 'fileFormat', 'fileName', 'coordinatesCloaking', 'rssiThreshold', 'enableSmartName', 'cameraDepth', 'cameraMode', 'cameraFps', 'cameraLensOrder', 'bluetoothScanningDuration', 'keepAwake', 'proximityLock', 'resampling', 'numericDownsampling', 'numericDownsamplingAbs', 'categoricalDownsampling', 'upsampling', 'parquetPrecision', 'parquetCompression', 'rulesEnabled', 'rulesLogging', 'rulesRateLimit', 'rules', 'standardise', 'locationNavigation', 'cachedNames', 'smartNamePriority', 'contributeSamplingReference', 'annotationPresets', 'humanReadableTimestampsFormat', 'decodingEnabled', 'gattMode', 'ntp', 'zooOrientation', 'zooStepCounter', 'zooCompass', 'zooLocation', 'zooSystemBackup', 'audioIndicator', 'intervalTone', 'intervalToneSeconds', 'intervalToneType'];
  575800:             var _closure0_slot47 = r2;
  575801:             r2 = ['workflow', 'checkpointHours', 'checkpointMode', 'flash', 'imageQuality', 'rssiThreshold', 'cameraMode', 'cameraFps', 'cameraLensOrder', 'cameraDepth', 'audioIndicator', 'intervalTone', 'intervalToneSeconds', 'intervalToneType', 'mqtt', 'meshtastic', 'pushInterruptions', 'humanReadableTimestampsFormat', 'ntp'];
  575802:             var _closure0_slot48 = r2;
  575803:             r2 = {'rules': 1, 'annotationPresets': 3};
  575804:             var _closure0_slot49 = r2;
  575805:             r2 = ['fileFormat', 'fileName', 'resampling', 'numericDownsampling', 'numericDownsamplingAbs', 'categoricalDownsampling', 'upsampling', 'parquetPrecision', 'parquetCompression'];
  575806:             var _closure0_slot50 = r2;
  575807:             r0 = 2331;
  575808:             var _closure0_slot52 = r0;
  575809:             r2 = {'value': null, 'result': true};
  575810:             var _closure0_slot53 = r2;
  575811:             r2 = 'keepAwakeBlack';
  575812:             var _closure0_slot54 = r2;
  575813:             r2 = 'fileFormatParquet';
~~~

### Hit 34: pseudo-source line 1177786

Nearby function markers: keyExtractor (line 1177493); renderItem (line 1177500); renderSectionHeader (line 1177542); renderSectionFooter (line 1177599); ListFooterComponent (line 1177615); onPress (line 1177625); onPress (line 1177680); onPress (line 1177707)

~~~text
 1177774:                                             };
 1177775:                                             r3 = r6.bind(r7)(r3);
 1177776:                                             r3 = r4.bind(r5)(r3);
 1177777:                                             r1['sensorState'] = r3;
 1177778:                                             r1['recordOnBoot'] = r0;
 1177779:                                             r1['uncalibrated'] = r0;
 1177780:                                             r1['watchHighRateMotion'] = r0;
 1177781:                                             r1['checkpoint'] = r0;
 1177782:                                             r1['checkpointHours'] = r0;
 1177783:                                             r1['checkpointMode'] = r0;
 1177784:                                             r1['confirmEnding'] = r0;
 1177785:                                             r1['inlinePreview'] = r0;
 1177786:                                             r1['liveActivity'] = r0;
 1177787:                                             r1['inlinePreviewHistory'] = r0;
 1177788:                                             r1['http'] = r0;
 1177789:                                             r1['mqtt'] = r0;
 1177790:                                             r1['pushInterruptions'] = r0;
 1177791:                                             r1['meshtastic'] = r0;
 1177792:                                             r1['meshtasticRadio'] = r0;
 1177793:                                             r1['fileServer'] = r0;
 1177794:                                             r1['stream'] = r0;
 1177795:                                             r1['workflow'] = r0;
 1177796:                                             r1['camera'] = r0;
 1177797:                                             r1['flash'] = r0;
 1177798:                                             r1['imageQuality'] = r0;
 1177799:                                             r1['coordinatesCloaking'] = r0;
 1177800:                                             r1['locationNavigation'] = r0;
~~~

### Hit 35: pseudo-source line 1181692

Nearby function markers: get (line 1181300); get (line 1181310); get (line 1181320); get (line 1181392); RenderSectionInternal (line 1181634)

~~~text
 1181680:                     r0 = r4.getWatchHighRateMotion;
 1181681:                     r42 = r0.bind(r3)(r15);
 1181682:                     r0 = r4.getCheckpoint;
 1181683:                     r35 = r0.bind(r3)(r15);
 1181684:                     r0 = r4.getCheckpointHours;
 1181685:                     r39 = r0.bind(r3)(r15);
 1181686:                     r0 = r4.getCheckpointMode;
 1181687:                     r37 = r0.bind(r3)(r15);
 1181688:                     r0 = r4.getConfirmEnding;
 1181689:                     r16 = r0.bind(r3)(r15);
 1181690:                     r0 = r4.getInlinePreview;
 1181691:                     r27 = r0.bind(r3)(r15);
 1181692:                     r0 = r4.getLiveActivity;
 1181693:                     r22 = r0.bind(r3)(r15);
 1181694:                     r0 = r4.getInlinePreviewHistory;
 1181695:                     r31 = r0.bind(r3)(r15);
 1181696:                     r0 = r4.getHttpPush;
 1181697:                     r26 = r0.bind(r3)(r15);
 1181698:                     r0 = r4.getMqtt;
 1181699:                     r38 = r0.bind(r3)(r15);
 1181700:                     r0 = r4.getAccentColor;
 1181701:                     r11 = r0.bind(r3)(r15);
 1181702:                     _closure1_slot6 = r11;
 1181703:                     r0 = r4.getWorkflow;
 1181704:                     r32 = r0.bind(r3)(r15);
 1181705:                     r0 = r4.getCamera;
 1181706:                     r56 = r0.bind(r3)(r15);
~~~

### Hit 36: pseudo-source line 1186798

Nearby function markers: setSelected (line 1186403); setValue (line 1186503); setValue (line 1186540); setValue (line 1186591); ?anon_0_setValue (line 1186597); ?anon_0_setValue (line 1186603); setValue (line 1186777)

~~~text
 1186786:                     r4[3] = r16;
 1186787:                     r4[4] = r11;
 1186788:                     r4[5] = r8;
 1186789:                     r15 = r15.bind(r3)(r17, r4);
 1186790:                     r4 = new Array(6);
 1186791:                     r4[0] = r15;
 1186792:                     r15 = _closure0_slot28;
 1186793:                     r16 = r15.renderIf;
 1186794:                     r21 = r5.jsx;
 1186795:                     r15 = {'title': null, 'subtitle': null, 'value': null, 'setValue': null, 'accentColor': null, 'isInStudy': null};
 1186796:                     r25 = r13.i18n;
 1186797:                     r24 = r25.t;
 1186798:                     r23 = 'settings.recordingMechanism.liveActivity';
 1186799:                     r23 = r24.bind(r25)(r23);
 1186800:                     r15[0] = r23;
 1186801:                     r25 = r13.i18n;
 1186802:                     r24 = r25.t;
 1186803:                     r23 = 'settings.recordingMechanism.liveActivitySubtitle';
 1186804:                     r23 = r24.bind(r25)(r23);
 1186805:                     r15[1] = r23;
 1186806:                     r15[2] = r22;
 1186807:                     r22 = function(a0) { // Original name: setValue, environment: r12
 1186808:                         r1 = _closure0_slot26;
 1186809:                         r3 = r1.setLiveActivity;
 1186810:                         r2 = _closure1_slot5;
 1186811:                         r0 = undefined;
 1186812:                         r1 = a0;
~~~

### Hit 37: pseudo-source line 1186803

Nearby function markers: setSelected (line 1186403); setValue (line 1186503); setValue (line 1186540); setValue (line 1186591); ?anon_0_setValue (line 1186597); ?anon_0_setValue (line 1186603); setValue (line 1186777)

~~~text
 1186791:                     r4[0] = r15;
 1186792:                     r15 = _closure0_slot28;
 1186793:                     r16 = r15.renderIf;
 1186794:                     r21 = r5.jsx;
 1186795:                     r15 = {'title': null, 'subtitle': null, 'value': null, 'setValue': null, 'accentColor': null, 'isInStudy': null};
 1186796:                     r25 = r13.i18n;
 1186797:                     r24 = r25.t;
 1186798:                     r23 = 'settings.recordingMechanism.liveActivity';
 1186799:                     r23 = r24.bind(r25)(r23);
 1186800:                     r15[0] = r23;
 1186801:                     r25 = r13.i18n;
 1186802:                     r24 = r25.t;
 1186803:                     r23 = 'settings.recordingMechanism.liveActivitySubtitle';
 1186804:                     r23 = r24.bind(r25)(r23);
 1186805:                     r15[1] = r23;
 1186806:                     r15[2] = r22;
 1186807:                     r22 = function(a0) { // Original name: setValue, environment: r12
 1186808:                         r1 = _closure0_slot26;
 1186809:                         r3 = r1.setLiveActivity;
 1186810:                         r2 = _closure1_slot5;
 1186811:                         r0 = undefined;
 1186812:                         r1 = a0;
 1186813:                         r1 = r3.bind(r0)(r2, r1);
 1186814:                         return r0;
 1186815:                     };
 1186816:                     r15[3] = r22;
 1186817:                     r15[4] = r11;
~~~

### Hit 38: pseudo-source line 1186809

Nearby function markers: setValue (line 1186503); setValue (line 1186540); setValue (line 1186591); ?anon_0_setValue (line 1186597); ?anon_0_setValue (line 1186603); setValue (line 1186777); setValue (line 1186807)

~~~text
 1186797:                     r24 = r25.t;
 1186798:                     r23 = 'settings.recordingMechanism.liveActivity';
 1186799:                     r23 = r24.bind(r25)(r23);
 1186800:                     r15[0] = r23;
 1186801:                     r25 = r13.i18n;
 1186802:                     r24 = r25.t;
 1186803:                     r23 = 'settings.recordingMechanism.liveActivitySubtitle';
 1186804:                     r23 = r24.bind(r25)(r23);
 1186805:                     r15[1] = r23;
 1186806:                     r15[2] = r22;
 1186807:                     r22 = function(a0) { // Original name: setValue, environment: r12
 1186808:                         r1 = _closure0_slot26;
 1186809:                         r3 = r1.setLiveActivity;
 1186810:                         r2 = _closure1_slot5;
 1186811:                         r0 = undefined;
 1186812:                         r1 = a0;
 1186813:                         r1 = r3.bind(r0)(r2, r1);
 1186814:                         return r0;
 1186815:                     };
 1186816:                     r15[3] = r22;
 1186817:                     r15[4] = r11;
 1186818:                     r15[5] = r8;
 1186819:                     r15 = r21.bind(r3)(r17, r15);
 1186820:                     r15 = r16.bind(r3)(r20, r15);
 1186821:                     r4[1] = r15;
 1186822:                     r16 = r5.jsx;
 1186823:                     r15 = {'title': null, 'subtitle': null, 'value': null, 'setValue': null, 'paddingTop': 0, 'accentColor': null, 'isInStudy': null};
~~~

## Interpretation boundary

- A persisted \`recordOnBoot\` preference is not, on its own, proof that Android will start the app or a recording after boot.
- A file marker under the app's document directory is application state, not an Android boot permission. Trace the actual receiver/service/boot-completed path separately.
- A Keep Awake setting and a Proximity Lock setting are distinct preferences; trace their consumers before assigning Android behavior.
- iOS-only Live Activity behavior must not be ported as a fake Android feature.
- Any actual Android permission, boot receiver restriction, foreground-service requirement, wake-lock requirement, hardware capability or filesystem error remains in scope.
