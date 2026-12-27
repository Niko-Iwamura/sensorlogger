# Sensor Logger Android 1.72 — active-recording settings source trace

**Target:** original Android Sensor Logger 1.72 only.
**Evidence:** complete reconstructed Hermes pseudo-source from the original base APK.
**Purpose:** support the active-recording effects matrix. A setter or UI callback is not, by itself, evidence that the acquisition pipeline reconfigures live.
**Caution:** source line labels are navigational locators, not HBC byte offsets. Closure names are local to their compiled environment.

- Pseudo-source lines scanned: 1,552,155
- No 1.71 comparison is performed.
- No physical-device/runtime result is claimed.

## 1. Full source windows

The following windows are retained intact so that callers, guards, state setters, callback captures and downstream side effects can be read in their original surrounding context.

### Sensor enable controls and fusion checks — pseudo-source 1,168,180–1,168,440

~~~text
  1168180:                             r6 = function() { // Original name: onPress, environment: r6
  1168181:                                 r4 = _closure1_slot0;
  1168182:                                 r3 = r4.navigate;
  1168183:                                 r2 = {'logReason': null};
  1168184:                                 r6 = _closure2_slot0;
  1168185:                                 r1 = global;
  1168186:                                 r1 = r1.HermesInternal;
  1168187:                                 r5 = r1.concat;
  1168188:                                 r1 = 'Study size: ';
  1168189:                                 r1 = r5.bind(r1)(r6);
  1168190:                                 r2[0] = r1;
  1168191:                                 r1 = 'Subscribe';
  1168192:                                 r1 = r3.bind(r4)(r1, r2);
  1168193:                                 r0 = undefined;
  1168194:                                 return r0;
  1168195:                             };
  1168196:                             r1[1] = r6;
  1168197:                             r2[1] = r1;
  1168198:                             r1 = 'Subscription Required';
  1168199:                             r1 = r4.bind(r5)(r1, r3, r2);
  1168200:                             r0 = undefined;
  1168201:                             return r0;
  1168202:                         }
  1168203:                     };
  1168204:                     r12[2] = r20;
  1168205:                     r12[3] = r24;
  1168206:                     r12 = r17.bind(r2)(r15, r12);
  1168207:                     r11[1] = r12;
  1168208:                     r8[1] = r11;
  1168209:                     r8 = r10.bind(r2)(r9, r8);
  1168210:                     return r8;
  1168211: case 4647:
  1168212:                     r32 = _closure0_slot6;
  1168213:                     r9 = r32.getData;
  1168214:                     r8 = r33.sensors;
  1168215:                     r3 = true;
  1168216:                     r10 = r9.bind(r2)(r8, r3);
  1168217:                     r9 = r10.map;
  1168218:                     r8 = function(a0) {
  1168219:                         r0 = a0;
  1168220:                         r0 = r0.data;
  1168221:                         return r0;
  1168222:                     };
  1168223:                     r9 = r9.bind(r10)(r8);
  1168224:                     r8 = r9.flat;
  1168225:                     r10 = r8.bind(r9)();
  1168226:                     r9 = r10.map;
  1168227:                     r8 = function(a0) {
  1168228:                         r0 = a0;
  1168229:                         r0 = r0.title;
  1168230:                         return r0;
  1168231:                     };
  1168232:                     r8 = r9.bind(r10)(r8);
  1168233:                     _closure1_slot27 = r8;
  1168234:                     r8 = r32.getDATA;
  1168235:                     r10 = r8.bind(r2)();
  1168236:                     r9 = r10.map;
  1168237:                     r8 = function(a0) {
  1168238:                         r0 = a0;
  1168239:                         r0 = r0.data;
  1168240:                         return r0;
  1168241:                     };
  1168242:                     r10 = r9.bind(r10)(r8);
  1168243:                     r9 = r10.concat;
  1168244:                     r8 = _closure0_slot13;
  1168245:                     r8 = r8.bluetoothSensor;
  1168246:                     r8 = r8.bind(r2)();
  1168247:                     r9 = r9.bind(r10)(r8);
  1168248:                     r8 = r9.flat;
  1168249:                     r34 = r8.bind(r9)();
  1168250:                     r8 = global;
  1168251:                     r10 = r8.Object;
  1168252:                     r9 = r10.keys;
  1168253:                     r8 = r33.sensorState;
  1168254:                     r10 = r9.bind(r10)(r8);
  1168255:                     r9 = r10.filter;
  1168256:                     r8 = function(a0) { // Environment: r23
  1168257:                         _fun28753: for(var _fun28753_ip = 0; ; ) switch(_fun28753_ip) {
  1168258: case 0:
  1168259:                             r2 = _closure1_slot4;
  1168260:                             r3 = r2.sensorState;
  1168261:                             r2 = a0;
  1168262:                             r3 = r3[r2];
  1168263:                             r0 = null;
  1168264:                             r1 = r3 == r0;
  1168265:                             r2 = undefined;
  1168266:                             if(r1) { _fun28753_ip = 36; continue _fun28753 }
  1168267: case 31:
  1168268:                             r2 = r3.enabled;
  1168269: case 36:
  1168270:                             if(!(r2 == r0)) { _fun28753_ip = 42; continue _fun28753 }
  1168271: case 40:
  1168272:                             r2 = false;
  1168273: case 42:
  1168274:                             return r2;
  1168275:                         }
  1168276:                     };
  1168277:                     r10 = r9.bind(r10)(r8);
  1168278:                     r9 = r10.some;
  1168279:                     r8 = function(a0) {
  1168280:                         r2 = ['Accelerometer', 'Gravity', 'Gyroscope', 'Orientation'];
  1168281:                         r1 = r2.includes;
  1168282:                         r0 = a0;
  1168283:                         r0 = r1.bind(r2)(r0);
  1168284:                         return r0;
  1168285:                     };
  1168286:                     r17 = r9.bind(r10)(r8);
  1168287:                     r15 = _closure0_slot19;
  1168288:                     r10 = r15.jsxs;
  1168289:                     r12 = _closure0_slot4;
  1168290:                     r9 = r12.View;
  1168291:                     r8 = {'style': null, 'children': null};
  1168292:                     r11 = {'paddingBottom': 15, 'marginHorizontal': null};
  1168293:                     r3 = _closure0_slot21;
  1168294:                     r11[1] = r3;
  1168295:                     r8[0] = r11;
  1168296:                     r31 = r15.jsx;
  1168297:                     r20 = r12.Text;
  1168298:                     r11 = {'style': null, 'children': "Define the enabled sensors for this Study. If the participant's device does not support all, it will be a subset of what is being specified here."};
  1168299:                     r36 = {};
  1168300:                     r35 = _closure0_slot54;
  1168301:                     r67 = r35.bodyText;
  1168302:                     r68 = r36;
  1168303:                     r37 = copyDataProperties(r69, r68);
  1168304:                     r0 = 10;
  1168305:                     r36['marginBottom'] = r0;
  1168306:                     r11[0] = r36;
  1168307:                     r20 = r31.bind(r2)(r20, r11);
  1168308:                     r11 = new Array(4);
  1168309:                     r11[0] = r20;
  1168310:                     r31 = r34.map;
  1168311:                     r20 = function(a0) { // Environment: r23
  1168312:                         r1 = a0;
  1168313:                         var _closure2_slot0 = r1;
  1168314:                         r2 = _closure0_slot19;
  1168315:                         r4 = r2.jsx;
  1168316:                         r3 = _closure0_slot32;
  1168317:                         r2 = {'asterisk': null, 'item': null, 'isSensorEnabled': null, 'setSensorEnabled': null, 'accentColor': null};
  1168318:                         r10 = _closure1_slot27;
  1168319:                         r9 = r10.includes;
  1168320:                         r8 = r1.title;
  1168321:                         r8 = r9.bind(r10)(r8);
  1168322:                         r0 = !r8;
  1168323:                         r2[0] = r0;
  1168324:                         r2[1] = r1;
  1168325:                         r7 = _closure0_slot6;
  1168326:                         r9 = r7.getSensorEnabled;
  1168327:                         r8 = _closure1_slot4;
  1168328:                         r7 = r1.title;
  1168329:                         r0 = undefined;
  1168330:                         r7 = r9.bind(r0)(r8, r7);
  1168331:                         r2[2] = r7;
  1168332:                         r6 = function(a0) { // Original name: setSensorEnabled, environment: r6
  1168333:                             _fun35256: for(var _fun35256_ip = 0; ; ) switch(_fun35256_ip) {
  1168334: case 0:
  1168335:                                 r7 = a0;
  1168336:                                 var _closure3_slot0 = r7;
  1168337:                                 r6 = _closure0_slot6;
  1168338:                                 r10 = r6.isFusionGuardedSensor;
  1168339:                                 r5 = _closure1_slot4;
  1168340:                                 r2 = _closure2_slot0;
  1168341:                                 r9 = r2.title;
  1168342:                                 r0 = undefined;
  1168343:                                 r9 = r10.bind(r0)(r5, r9);
  1168344:                                 if(r9) { _fun35256_ip = 123; continue _fun35256 }
  1168345: case 53:
  1168346:                                 r10 = _closure1_slot5;
  1168347:                                 r9 = function(a0) { // Environment: r1
  1168348:                                     r1 = _closure0_slot6;
  1168349:                                     r4 = r1.setSensorEnabled;
  1168350:                                     r1 = _closure2_slot0;
  1168351:                                     r3 = r1.title;
  1168352:                                     r2 = _closure3_slot0;
  1168353:                                     r0 = undefined;
  1168354:                                     r1 = a0;
  1168355:                                     r1 = r4.bind(r0)(r1, r3, r2);
  1168356:                                     return r1;
  1168357:                                 };
  1168358:                                 r9 = r10.bind(r0)(r9);
  1168359:                                 if(!r7) { _fun35256_ip = 83; continue _fun35256 }
  1168360: case 70:
  1168361:                                 r10 = r2.title;
  1168362:                                 r9 = 'Bluetooth';
  1168363:                                 if(!(r10 !== r9)) { _fun35256_ip = 85; continue _fun35256 }
  1168364: case 83:
  1168365:                                 return r0;
  1168366: case 85:
  1168367:                                 r8 = _closure0_slot10;
  1168368:                                 r11 = r8.subscriptionNag;
  1168369:                                 r15 = _closure1_slot0;
  1168370:                                 r12 = 'Upgrade to unlock recording all Bluetooth sensors. Your Study participants will inherit this for free for recordings they perform for your Study.';
  1168371:                                 r13 = 'All Bluetooth Sensors';
  1168372:                                 r14 = function() { // Environment: r4
  1168373:                                     r2 = _closure1_slot5;
  1168374:                                     r0 = undefined;
  1168375:                                     r1 = function(a0) { // Environment: r1
  1168376:                                         r2 = _closure0_slot6;
  1168377:                                         r4 = r2.setSensorEnabled;
  1168378:                                         r2 = _closure2_slot0;
  1168379:                                         r3 = r2.title;
  1168380:                                         r0 = false;
  1168381:                                         r1 = undefined;
  1168382:                                         r2 = a0;
  1168383:                                         r2 = r4.bind(r1)(r2, r3, r0);
  1168384:                                         return r2;
  1168385:                                     };
  1168386:                                     r1 = r2.bind(r0)(r1);
  1168387:                                     return r1;
  1168388:                                 };
  1168389:                                 r17 = undefined;
  1168390:                                 r16 = r5;
  1168391:                                 r4 = r18[r11](r17, r16, r15, r14, r13, r12);
  1168392:                                 return r0;
  1168393: case 123:
  1168394:                                 r4 = r6.checkFusionRequirements;
  1168395:                                 r3 = _closure1_slot5;
  1168396:                                 r6 = r6.setSensorEnabled;
  1168397:                                 r2 = r2.title;
  1168398:                                 r14 = r6.bind(r0)(r5, r2, r7);
  1168399:                                 r13 = function() { // Environment: r1
  1168400:                                     r2 = _closure1_slot5;
  1168401:                                     r0 = undefined;
  1168402:                                     r1 = function(a0) { // Environment: r1
  1168403:                                         r1 = _closure0_slot6;
  1168404:                                         r4 = r1.setSensorEnabled;
  1168405:                                         r1 = _closure2_slot0;
  1168406:                                         r3 = r1.title;
  1168407:                                         r2 = _closure3_slot0;
  1168408:                                         r0 = undefined;
  1168409:                                         r1 = a0;
  1168410:                                         r1 = r4.bind(r0)(r1, r3, r2);
  1168411:                                         return r1;
  1168412:                                     };
  1168413:                                     r1 = r2.bind(r0)(r1);
  1168414:                                     return r1;
  1168415:                                 };
  1168416:                                 r17 = undefined;
  1168417:                                 r16 = r5;
  1168418:                                 r15 = r3;
  1168419:                                 r1 = r18[r4](r17, r16, r15, r14, r13);
  1168420:                                 return r0;
  1168421:                             }
  1168422:                         };
  1168423:                         r2[3] = r6;
  1168424:                         r5 = _closure1_slot3;
  1168425:                         r2[4] = r5;
  1168426:                         r1 = r1.title;
  1168427:                         r1 = r4.bind(r0)(r3, r2, r1);
  1168428:                         return r1;
  1168429:                     };
  1168430:                     r20 = r31.bind(r34)(r20);
  1168431:                     r11[1] = r20;
  1168432:                     r31 = r15.jsx;
  1168433:                     r20 = r12.Text;
  1168434:                     r12 = {'style': null, 'children': "*Unavailable on your phone, but could be available on your participants' devices."};
  1168435:                     r34 = {};
  1168436:                     r67 = r35.bodyText;
  1168437:                     r68 = r34;
  1168438:                     r35 = copyDataProperties(r69, r68);
  1168439:                     r34['marginVertical'] = r0;
  1168440:                     r0 = 12;
~~~

### Per-source sampling-frequency controls — pseudo-source 1,176,430–1,176,670

~~~text
  1176430:                 r12 = r1.isInStudy;
  1176431:                 r15 = r1.accentColor;
  1176432:                 r3 = r1.state;
  1176433:                 var _closure1_slot0 = r3;
  1176434:                 r1 = r1.setState;
  1176435:                 var _closure1_slot1 = r1;
  1176436:                 r1 = _closure0_slot26;
  1176437:                 r4 = r1.getSensorSpeed;
  1176438:                 r2 = 'Accelerometer';
  1176439:                 r0 = undefined;
  1176440:                 r7 = r4.bind(r0)(r3, r2);
  1176441:                 r4 = r1.getSensorSpeed;
  1176442:                 r2 = 'Barometer';
  1176443:                 r10 = r4.bind(r0)(r3, r2);
  1176444:                 r4 = r1.getSensorSpeed;
  1176445:                 r2 = 'Location';
  1176446:                 r9 = r4.bind(r0)(r3, r2);
  1176447:                 r4 = r1.getSensorSpeed;
  1176448:                 r2 = 'Camera';
  1176449:                 r8 = r4.bind(r0)(r3, r2);
  1176450:                 r2 = r1.getSensorSpeed;
  1176451:                 r1 = 'Bluetooth';
  1176452:                 r14 = r2.bind(r0)(r3, r1);
  1176453:                 r6 = _closure0_slot42;
  1176454:                 r3 = r6.jsxs;
  1176455:                 r2 = r6.Fragment;
  1176456:                 r1 = {'children': null};
  1176457:                 r5 = r6.jsx;
  1176458:                 r11 = _closure0_slot96;
  1176459:                 r4 = {'heading': 'Accelerometer, Gravity, Gyroscope, Compass, Orientation & Magnetometer', 'icon': null, 'accentColor': null, 'value': null, 'setValue': null, 'minValue': 2, 'options': null, 'maxValue': 1800000, 'isInStudy': null};
  1176460:                 r17 = _closure0_slot12;
  1176461:                 r17 = r17.default;
  1176462:                 r4[1] = r17;
  1176463:                 r4[2] = r15;
  1176464:                 r4[3] = r7;
  1176465:                 r7 = function(a0) { // Original name: setValue, environment: r13
  1176466:                     r7 = a0;
  1176467:                     var _closure2_slot0 = r7;
  1176468:                     r6 = ['Accelerometer', 'Gravity', 'Gyroscope', 'Orientation', 'Magnetometer'];
  1176469:                     var _closure2_slot1 = r6;
  1176470:                     r2 = _closure0_slot26;
  1176471:                     r5 = r2.checkFusionRequirements;
  1176472:                     r4 = _closure1_slot0;
  1176473:                     r3 = _closure1_slot1;
  1176474:                     r2 = r2.setSensorSpeed;
  1176475:                     r0 = undefined;
  1176476:                     r9 = r2.bind(r0)(r4, r6, r7);
  1176477:                     r8 = function() { // Environment: r1
  1176478:                         r2 = _closure1_slot1;
  1176479:                         r0 = undefined;
  1176480:                         r1 = function(a0) { // Environment: r1
  1176481:                             r2 = _closure0_slot26;
  1176482:                             r4 = r2.setSensorSpeed;
  1176483:                             r3 = _closure2_slot1;
  1176484:                             r2 = _closure2_slot0;
  1176485:                             r0 = undefined;
  1176486:                             r1 = a0;
  1176487:                             r1 = r4.bind(r0)(r1, r3, r2);
  1176488:                             return r1;
  1176489:                         };
  1176490:                         r1 = r2.bind(r0)(r1);
  1176491:                         return r1;
  1176492:                     };
  1176493:                     r12 = undefined;
  1176494:                     r11 = r4;
  1176495:                     r10 = r3;
  1176496:                     r1 = r13[r5](r12, r11, r10, r9, r8);
  1176497:                     return r0;
  1176498:                 };
  1176499:                 r4[4] = r7;
  1176500:                 r7 = [10, 50];
  1176501:                 r4[6] = r7;
  1176502:                 r4[8] = r12;
  1176503:                 r5 = r5.bind(r0)(r11, r4);
  1176504:                 r4 = new Array(7);
  1176505:                 r4[0] = r5;
  1176506:                 r7 = r6.jsx;
  1176507:                 r5 = {'heading': 'Barometer', 'icon': null, 'accentColor': null, 'value': null, 'setValue': null, 'minValue': 50, 'options': null, 'maxValue': 1800000, 'isInStudy': null};
  1176508:                 r17 = _closure0_slot13;
  1176509:                 r17 = r17.default;
  1176510:                 r5[1] = r17;
  1176511:                 r5[2] = r15;
  1176512:                 r5[3] = r10;
  1176513:                 r10 = function(a0) { // Original name: setValue, environment: r13
  1176514:                     r2 = a0;
  1176515:                     var _closure1_slot0 = r2;
  1176516:                     r2 = _closure1_slot1;
  1176517:                     r0 = undefined;
  1176518:                     r1 = function(a0) { // Environment: r1
  1176519:                         r1 = _closure0_slot26;
  1176520:                         r4 = r1.setSensorSpeed;
  1176521:                         r3 = _closure1_slot0;
  1176522:                         r0 = undefined;
  1176523:                         r2 = ['Barometer'];
  1176524:                         r1 = a0;
  1176525:                         r1 = r4.bind(r0)(r1, r2, r3);
  1176526:                         return r1;
  1176527:                     };
  1176528:                     r1 = r2.bind(r0)(r1);
  1176529:                     return r1;
  1176530:                 };
  1176531:                 r5[4] = r10;
  1176532:                 r10 = [1000, 10000];
  1176533:                 r5[6] = r10;
  1176534:                 r5[8] = r12;
  1176535:                 r5 = r7.bind(r0)(r11, r5);
  1176536:                 r4[1] = r5;
  1176537:                 r7 = r6.jsx;
  1176538:                 r5 = {'heading': 'Location', 'icon': null, 'accentColor': null, 'value': null, 'setValue': null, 'minValue': 50, 'options': null, 'maxValue': 1800000, 'isInStudy': null};
  1176539:                 r10 = _closure0_slot16;
  1176540:                 r10 = r10.default;
  1176541:                 r5[1] = r10;
  1176542:                 r5[2] = r15;
  1176543:                 r5[3] = r9;
  1176544:                 r9 = function(a0) { // Original name: setValue, environment: r13
  1176545:                     r2 = a0;
  1176546:                     var _closure1_slot0 = r2;
  1176547:                     r2 = _closure1_slot1;
  1176548:                     r0 = undefined;
  1176549:                     r1 = function(a0) { // Environment: r1
  1176550:                         r1 = _closure0_slot26;
  1176551:                         r4 = r1.setSensorSpeed;
  1176552:                         r3 = _closure1_slot0;
  1176553:                         r0 = undefined;
  1176554:                         r2 = ['Location'];
  1176555:                         r1 = a0;
  1176556:                         r1 = r4.bind(r0)(r1, r2, r3);
  1176557:                         return r1;
  1176558:                     };
  1176559:                     r1 = r2.bind(r0)(r1);
  1176560:                     return r1;
  1176561:                 };
  1176562:                 r5[4] = r9;
  1176563:                 r9 = [1000, 10000];
  1176564:                 r5[6] = r9;
  1176565:                 r5[8] = r12;
  1176566:                 r5 = r7.bind(r0)(r11, r5);
  1176567:                 r4[2] = r5;
  1176568:                 r7 = r6.jsx;
  1176569:                 r5 = {'heading': 'Camera', 'icon': null, 'accentColor': null, 'value': null, 'setValue': null, 'minValue': 500, 'options': null, 'maxValue': 1800000, 'isInStudy': null};
  1176570:                 r9 = _closure0_slot15;
  1176571:                 r9 = r9.default;
  1176572:                 r5[1] = r9;
  1176573:                 r5[2] = r15;
  1176574:                 r5[3] = r8;
  1176575:                 r8 = function(a0) { // Original name: setValue, environment: r13
  1176576:                     r2 = a0;
  1176577:                     var _closure1_slot0 = r2;
  1176578:                     r2 = _closure1_slot1;
  1176579:                     r0 = undefined;
  1176580:                     r1 = function(a0) { // Environment: r1
  1176581:                         r1 = _closure0_slot26;
  1176582:                         r4 = r1.setSensorSpeed;
  1176583:                         r3 = _closure1_slot0;
  1176584:                         r0 = undefined;
  1176585:                         r2 = ['Camera'];
  1176586:                         r1 = a0;
  1176587:                         r1 = r4.bind(r0)(r1, r2, r3);
  1176588:                         return r1;
  1176589:                     };
  1176590:                     r1 = r2.bind(r0)(r1);
  1176591:                     return r1;
  1176592:                 };
  1176593:                 r5[4] = r8;
  1176594:                 r8 = [1000, 10000];
  1176595:                 r5[6] = r8;
  1176596:                 r5[8] = r12;
  1176597:                 r5 = r7.bind(r0)(r11, r5);
  1176598:                 r4[3] = r5;
  1176599:                 r17 = r6.jsx;
  1176600:                 r5 = _closure0_slot6;
  1176601:                 r9 = r5.Text;
  1176602:                 r7 = {'style': null, 'children': null};
  1176603:                 r8 = {'fontSize': 14, 'color': null, 'fontFamily': null, 'marginVertical': 5};
  1176604:                 r10 = _closure0_slot19;
  1176605:                 r18 = r10.default;
  1176606:                 r18 = r18.grey5;
  1176607:                 r8[1] = r18;
  1176608:                 r18 = r10.default;
  1176609:                 r18 = r18.regularFont;
  1176610:                 r8[2] = r18;
  1176611:                 r7[0] = r8;
  1176612:                 r8 = _closure0_slot36;
  1176613:                 r20 = r8.i18n;
  1176614:                 r19 = r20.t;
  1176615:                 r18 = 'settings.samplingFrequencies.cameraWarning';
  1176616:                 r18 = r19.bind(r20)(r18);
  1176617:                 r7[1] = r18;
  1176618:                 r7 = r17.bind(r0)(r9, r7);
  1176619:                 r4[4] = r7;
  1176620:                 r9 = r6.jsx;
  1176621:                 r7 = {'heading': 'Bluetooth', 'icon': null, 'accentColor': null, 'value': null, 'setValue': null, 'minValue': 100, 'options': null, 'maxValue': 10000, 'isInStudy': null};
  1176622:                 r16 = _closure0_slot14;
  1176623:                 r16 = r16.default;
  1176624:                 r7[1] = r16;
  1176625:                 r7[2] = r15;
  1176626:                 r7[3] = r14;
  1176627:                 r13 = function(a0) { // Original name: setValue, environment: r13
  1176628:                     r2 = a0;
  1176629:                     var _closure1_slot0 = r2;
  1176630:                     r2 = _closure1_slot1;
  1176631:                     r0 = undefined;
  1176632:                     r1 = function(a0) { // Environment: r1
  1176633:                         r1 = _closure0_slot26;
  1176634:                         r4 = r1.setSensorSpeed;
  1176635:                         r3 = _closure1_slot0;
  1176636:                         r0 = undefined;
  1176637:                         r2 = ['Bluetooth'];
  1176638:                         r1 = a0;
  1176639:                         r1 = r4.bind(r0)(r1, r2, r3);
  1176640:                         return r1;
  1176641:                     };
  1176642:                     r1 = r2.bind(r0)(r1);
  1176643:                     return r1;
  1176644:                 };
  1176645:                 r7[4] = r13;
  1176646:                 r13 = [200, 1000];
  1176647:                 r7[6] = r13;
  1176648:                 r7[8] = r12;
  1176649:                 r7 = r9.bind(r0)(r11, r7);
  1176650:                 r4[5] = r7;
  1176651:                 r7 = r6.jsx;
  1176652:                 r6 = r5.Text;
  1176653:                 r5 = {'style': null, 'children': null};
  1176654:                 r9 = {'fontSize': 14, 'color': null, 'fontFamily': null, 'marginVertical': 5};
  1176655:                 r11 = r10.default;
  1176656:                 r11 = r11.grey5;
  1176657:                 r9[1] = r11;
  1176658:                 r10 = r10.default;
  1176659:                 r10 = r10.regularFont;
  1176660:                 r9[2] = r10;
  1176661:                 r5[0] = r9;
  1176662:                 r10 = r8.i18n;
  1176663:                 r9 = r10.t;
  1176664:                 r8 = 'settings.samplingFrequencies.bluetoothWarning';
  1176665:                 r8 = r9.bind(r10)(r8);
  1176666:                 r5[1] = r8;
  1176667:                 r5 = r7.bind(r0)(r6, r5);
  1176668:                 r4[6] = r5;
  1176669:                 r1[0] = r4;
  1176670:                 r1 = r3.bind(r0)(r2, r1);
~~~

### Camera capture settings — pseudo-source 1,184,290–1,185,000

~~~text
  1184290:                     r62 = r53.i18n;
  1184291:                     r61 = r62.t;
  1184292:                     r53 = 'settings.location.prewarmLocationSubtitle';
  1184293:                     r53 = r61.bind(r62)(r53);
  1184294:                     r4[1] = r53;
  1184295:                     r4[2] = r51;
  1184296:                     r51 = function(a0) { // Original name: setValue, environment: r12
  1184297:                         r1 = _closure0_slot26;
  1184298:                         r3 = r1.setLocationPrewarm;
  1184299:                         r2 = _closure1_slot5;
  1184300:                         r0 = undefined;
  1184301:                         r1 = a0;
  1184302:                         r1 = r3.bind(r0)(r2, r1);
  1184303:                         return r0;
  1184304:                     };
  1184305:                     r4[3] = r51;
  1184306:                     r4[5] = r11;
  1184307:                     r4[6] = r8;
  1184308:                     r38 = r49.bind(r3)(r40, r4);
  1184309: case 6112:
  1184310:                     r4 = {'children': null};
  1184311:                     r26[2] = r38;
  1184312:                     r4[0] = r26;
  1184313:                     r4 = r25.bind(r3)(r23, r4);
  1184314:                     return r4;
  1184315: case 6134:
  1184316:                     r38 = _closure0_slot42;
  1184317:                     r25 = r38.jsxs;
  1184318:                     r23 = r38.Fragment;
  1184319:                     r4 = {'children': null};
  1184320:                     r49 = r38.jsx;
  1184321:                     r40 = _closure0_slot47;
  1184322:                     r26 = {'title': null, 'subtitle': null, 'values': null, 'value': null, 'setValue': null, 'accentColor': null, 'navigation': null, 'subscription': null, 'pro': true, 'isInStudy': null};
  1184323:                     r51 = _closure0_slot36;
  1184324:                     r62 = r51.i18n;
  1184325:                     r61 = r62.t;
  1184326:                     r53 = 'settings.microphone.microphoneQuality';
  1184327:                     r53 = r61.bind(r62)(r53);
  1184328:                     r26[0] = r53;
  1184329:                     r62 = r51.i18n;
  1184330:                     r61 = r62.t;
  1184331:                     r53 = 'settings.microphone.microphoneQualitySubtitle';
  1184332:                     r53 = r61.bind(r62)(r53);
  1184333:                     r26[1] = r53;
  1184334:                     r53 = _closure0_slot55;
  1184335:                     r61 = 0;
  1184336:                     r53 = r53.bind(r61)();
  1184337:                     r26[2] = r53;
  1184338:                     r53 = _closure0_slot54;
  1184339:                     r53 = r53.bind(r61)();
  1184340:                     r53 = r53[r58];
  1184341:                     r26[3] = r53;
  1184342:                     r53 = function(a0) { // Original name: setValue, environment: r12
  1184343:                         r3 = a0;
  1184344:                         var _closure2_slot0 = r3;
  1184345:                         r3 = _closure1_slot5;
  1184346:                         r0 = undefined;
  1184347:                         r1 = function(a0) { // Environment: r1
  1184348:                             r1 = _closure0_slot26;
  1184349:                             r4 = r1.setSensorSpeed;
  1184350:                             r2 = _closure2_slot0;
  1184351:                             r1 = {'Lossless': 'lossless', 'Lossy': 'lossy', 'Loudness Only': 'disable'};
  1184352:                             r3 = r1[r2];
  1184353:                             r0 = undefined;
  1184354:                             r2 = ['Microphone'];
  1184355:                             r1 = a0;
  1184356:                             r1 = r4.bind(r0)(r1, r2, r3);
  1184357:                             return r1;
  1184358:                         };
  1184359:                         r1 = r3.bind(r0)(r1);
  1184360:                         r1 = _closure0_slot28;
  1184361:                         r5 = r1.subscriptionNag;
  1184362:                         r1 = _closure1_slot4;
  1184363:                         r10 = _closure1_slot0;
  1184364:                         r3 = _closure0_slot36;
  1184365:                         r7 = r3.i18n;
  1184366:                         r6 = r7.t;
  1184367:                         r3 = 'settings.microphone.microphoneQuality';
  1184368:                         r8 = r6.bind(r7)(r3);
  1184369:                         r9 = function() { // Environment: r2
  1184370:                             r2 = _closure1_slot5;
  1184371:                             r0 = undefined;
  1184372:                             r1 = function(a0) { // Environment: r1
  1184373:                                 r1 = _closure0_slot26;
  1184374:                                 r3 = r1.setSensorSpeed;
  1184375:                                 r0 = undefined;
  1184376:                                 r2 = ['Microphone'];
  1184377:                                 r1 = a0;
  1184378:                                 r1 = r3.bind(r0)(r1, r2, r0);
  1184379:                                 return r1;
  1184380:                             };
  1184381:                             r1 = r2.bind(r0)(r1);
  1184382:                             return r1;
  1184383:                         };
  1184384:                         r12 = undefined;
  1184385:                         r11 = r1;
  1184386:                         r2 = r13[r5](r12, r11, r10, r9, r8);
  1184387:                         return r1;
  1184388:                     };
  1184389:                     r26[4] = r53;
  1184390:                     r26[5] = r11;
  1184391:                     r26[6] = r10;
  1184392:                     r26[7] = r9;
  1184393:                     r26[9] = r8;
  1184394:                     r40 = r49.bind(r3)(r40, r26);
  1184395:                     r26 = new Array(2);
  1184396:                     r26[0] = r40;
  1184397:                     r49 = r38.jsx;
  1184398:                     r38 = _closure0_slot28;
  1184399:                     r40 = r38.InfoLink;
  1184400:                     r38 = {'link': null, 'text': null, 'style': null};
  1184401:                     r53 = _closure0_slot17;
  1184402:                     r53 = r53.sensorLoggerMicrophoneReference;
  1184403:                     r38[0] = r53;
  1184404:                     r58 = r51.i18n;
  1184405:                     r53 = r58.t;
  1184406:                     r51 = 'settings.microphone.viewMicrophoneReference';
  1184407:                     r51 = r53.bind(r58)(r51);
  1184408:                     r38[1] = r51;
  1184409:                     r51 = {'marginHorizontal': 20, 'marginTop': 4294967291, 'marginBottom': 10};
  1184410:                     r38[2] = r51;
  1184411:                     r38 = r49.bind(r3)(r40, r38);
  1184412:                     r26[1] = r38;
  1184413:                     r4[0] = r26;
  1184414:                     r4 = r25.bind(r3)(r23, r4);
  1184415:                     return r4;
  1184416: case 6387:
  1184417:                     r49 = _closure0_slot42;
  1184418:                     r23 = r49.jsxs;
  1184419:                     r4 = r49.Fragment;
  1184420:                     r38 = r49.jsx;
  1184421:                     r51 = _closure0_slot47;
  1184422:                     r25 = {'title': null, 'subtitle': null, 'values': null, 'value': null, 'setValue': null, 'accentColor': null, 'navigation': null, 'subscription': null, 'isInStudy': null};
  1184423:                     r26 = _closure0_slot36;
  1184424:                     r58 = r26.i18n;
  1184425:                     r53 = r58.t;
  1184426:                     r40 = 'settings.camera.cameraType';
  1184427:                     r40 = r53.bind(r58)(r40);
  1184428:                     r25[0] = r40;
  1184429:                     r58 = r26.i18n;
  1184430:                     r53 = r58.t;
  1184431:                     r40 = 'settings.camera.cameraTypeSubtitle';
  1184432:                     r40 = r53.bind(r58)(r40);
  1184433:                     r25[1] = r40;
  1184434:                     r40 = _closure0_slot75;
  1184435:                     r53 = 0;
  1184436:                     r40 = r40.bind(r53)();
  1184437:                     r25[2] = r40;
  1184438:                     r40 = _closure0_slot76;
  1184439:                     r40 = r40.bind(r53)();
  1184440:                     r40 = r40[r56];
  1184441:                     r25[3] = r40;
  1184442:                     r40 = function(a0) { // Original name: setValue, environment: r12
  1184443:                         r2 = _closure0_slot26;
  1184444:                         r3 = r2.setCamera;
  1184445:                         r2 = _closure1_slot5;
  1184446:                         r4 = {};
  1184447:                         r1 = _closure0_slot36;
  1184448:                         r7 = r1.i18n;
  1184449:                         r6 = r7.t;
  1184450:                         r5 = 'settings.camera.cameraTypeFront';
  1184451:                         r6 = r6.bind(r7)(r5);
  1184452:                         r5 = 'Front';
  1184453:                         r4[6] = r5;
  1184454:                         r6 = r1.i18n;
  1184455:                         r5 = r6.t;
  1184456:                         r1 = 'settings.camera.cameraTypeRear';
  1184457:                         r5 = r5.bind(r6)(r1);
  1184458:                         r1 = 'Rear';
  1184459:                         r4[5] = r1;
  1184460:                         r1 = a0;
  1184461:                         r1 = r4[r1];
  1184462:                         r0 = undefined;
  1184463:                         r1 = r3.bind(r0)(r2, r1);
  1184464:                         return r0;
  1184465:                     };
  1184466:                     r25[4] = r40;
  1184467:                     r25[5] = r11;
  1184468:                     r25[6] = r10;
  1184469:                     r25[7] = r9;
  1184470:                     r25[8] = r8;
  1184471:                     r38 = r38.bind(r3)(r51, r25);
  1184472:                     r25 = new Array(13);
  1184473:                     r25[0] = r38;
  1184474:                     r40 = r49.jsx;
  1184475:                     r38 = {'title': null, 'values': null, 'value': null, 'setValue': null, 'accentColor': null, 'navigation': null, 'subscription': null, 'pro': true, 'isInStudy': null};
  1184476:                     r62 = r26.i18n;
  1184477:                     r61 = r62.t;
  1184478:                     r58 = 'settings.camera.cameraFlash';
  1184479:                     r58 = r61.bind(r62)(r58);
  1184480:                     r38[0] = r58;
  1184481:                     r58 = _closure0_slot77;
  1184482:                     r58 = r58.bind(r53)();
  1184483:                     r38[1] = r58;
  1184484:                     r58 = _closure0_slot78;
  1184485:                     r58 = r58.bind(r53)();
  1184486:                     r58 = r58[r60];
  1184487:                     r38[2] = r58;
  1184488:                     r58 = function(a0) { // Original name: setValue, environment: r12
  1184489:                         r2 = _closure0_slot26;
  1184490:                         r6 = r2.setFlash;
  1184491:                         r5 = _closure1_slot5;
  1184492:                         r7 = {};
  1184493:                         r2 = _closure0_slot36;
  1184494:                         r9 = r2.i18n;
  1184495:                         r8 = r9.t;
  1184496:                         r4 = 'settings.camera.cameraFlashOn';
  1184497:                         r8 = r8.bind(r9)(r4);
  1184498:                         r4 = 'On';
  1184499:                         r7[8] = r4;
  1184500:                         r9 = r2.i18n;
  1184501:                         r8 = r9.t;
  1184502:                         r4 = 'settings.camera.cameraFlashOff';
  1184503:                         r8 = r8.bind(r9)(r4);
  1184504:                         r4 = 'Off';
  1184505:                         r7[8] = r4;
  1184506:                         r9 = r2.i18n;
  1184507:                         r8 = r9.t;
  1184508:                         r4 = 'settings.camera.cameraFlashAuto';
  1184509:                         r8 = r8.bind(r9)(r4);
  1184510:                         r4 = 'Auto';
  1184511:                         r7[8] = r4;
  1184512:                         r4 = a0;
  1184513:                         r4 = r7[r4];
  1184514:                         r0 = undefined;
  1184515:                         r4 = r6.bind(r0)(r5, r4);
  1184516:                         r3 = _closure0_slot28;
  1184517:                         r5 = r3.subscriptionNag;
  1184518:                         r4 = _closure1_slot4;
  1184519:                         r12 = _closure1_slot0;
  1184520:                         r7 = r2.i18n;
  1184521:                         r6 = r7.t;
  1184522:                         r2 = 'settings.camera.cameraFlash';
  1184523:                         r10 = r6.bind(r7)(r2);
  1184524:                         r11 = function() { // Environment: r1
  1184525:                             r1 = _closure0_slot26;
  1184526:                             r2 = r1.setFlash;
  1184527:                             r1 = _closure1_slot5;
  1184528:                             r0 = undefined;
  1184529:                             r1 = r2.bind(r0)(r1, r0);
  1184530:                             return r1;
  1184531:                         };
  1184532:                         r14 = undefined;
  1184533:                         r13 = r4;
  1184534:                         r1 = r15[r5](r14, r13, r12, r11, r10);
  1184535:                         return r0;
  1184536:                     };
  1184537:                     r38[3] = r58;
  1184538:                     r38[4] = r11;
  1184539:                     r38[5] = r10;
  1184540:                     r38[6] = r9;
  1184541:                     r38[8] = r8;
  1184542:                     r38 = r40.bind(r3)(r51, r38);
  1184543:                     r25[1] = r38;
  1184544:                     r40 = r49.jsx;
  1184545:                     r38 = {'title': null, 'subtitle': null, 'values': null, 'value': null, 'setValue': null, 'accentColor': null, 'navigation': null, 'subscription': null, 'pro': true, 'isInStudy': null};
  1184546:                     r61 = r26.i18n;
  1184547:                     r60 = r61.t;
  1184548:                     r58 = 'settings.camera.imageQuality';
  1184549:                     r58 = r60.bind(r61)(r58);
  1184550:                     r38[0] = r58;
  1184551:                     r61 = r26.i18n;
  1184552:                     r60 = r61.t;
  1184553:                     r58 = 'settings.camera.imageQualitySubtitle';
  1184554:                     r58 = r60.bind(r61)(r58);
  1184555:                     r38[1] = r58;
  1184556:                     r58 = _closure0_slot79;
  1184557:                     r58 = r58.bind(r53)();
  1184558:                     r38[2] = r58;
  1184559:                     r58 = _closure0_slot80;
  1184560:                     r58 = r58.bind(r53)();
  1184561:                     r58 = r58[r59];
  1184562:                     r38[3] = r58;
  1184563:                     r58 = function(a0) { // Original name: setValue, environment: r12
  1184564:                         r2 = _closure0_slot26;
  1184565:                         r6 = r2.setImageQuality;
  1184566:                         r5 = _closure1_slot5;
  1184567:                         r7 = {};
  1184568:                         r2 = _closure0_slot36;
  1184569:                         r9 = r2.i18n;
  1184570:                         r8 = r9.t;
  1184571:                         r4 = 'settings.camera.imageQualityLowest';
  1184572:                         r8 = r8.bind(r9)(r4);
  1184573:                         r4 = 'Lowest';
  1184574:                         r7[8] = r4;
  1184575:                         r9 = r2.i18n;
  1184576:                         r8 = r9.t;
  1184577:                         r4 = 'settings.camera.imageQualityLow';
  1184578:                         r8 = r8.bind(r9)(r4);
  1184579:                         r4 = 'Low';
  1184580:                         r7[8] = r4;
  1184581:                         r9 = r2.i18n;
  1184582:                         r8 = r9.t;
  1184583:                         r4 = 'settings.camera.imageQualityMedium';
  1184584:                         r8 = r8.bind(r9)(r4);
  1184585:                         r4 = 'Medium';
  1184586:                         r7[8] = r4;
  1184587:                         r9 = r2.i18n;
  1184588:                         r8 = r9.t;
  1184589:                         r4 = 'settings.camera.imageQualityHigh';
  1184590:                         r8 = r8.bind(r9)(r4);
  1184591:                         r4 = 'High';
  1184592:                         r7[8] = r4;
  1184593:                         r4 = a0;
  1184594:                         r4 = r7[r4];
  1184595:                         r0 = undefined;
  1184596:                         r4 = r6.bind(r0)(r5, r4);
  1184597:                         r3 = _closure0_slot28;
  1184598:                         r5 = r3.subscriptionNag;
  1184599:                         r4 = _closure1_slot4;
  1184600:                         r12 = _closure1_slot0;
  1184601:                         r7 = r2.i18n;
  1184602:                         r6 = r7.t;
  1184603:                         r2 = 'settings.camera.imageQuality';
  1184604:                         r10 = r6.bind(r7)(r2);
  1184605:                         r11 = function() { // Environment: r1
  1184606:                             r1 = _closure0_slot26;
  1184607:                             r2 = r1.setImageQuality;
  1184608:                             r1 = _closure1_slot5;
  1184609:                             r0 = undefined;
  1184610:                             r1 = r2.bind(r0)(r1, r0);
  1184611:                             return r1;
  1184612:                         };
  1184613:                         r14 = undefined;
  1184614:                         r13 = r4;
  1184615:                         r1 = r15[r5](r14, r13, r12, r11, r10);
  1184616:                         return r0;
  1184617:                     };
  1184618:                     r38[4] = r58;
  1184619:                     r38[5] = r11;
  1184620:                     r38[6] = r10;
  1184621:                     r38[7] = r9;
  1184622:                     r38[9] = r8;
  1184623:                     r38 = r40.bind(r3)(r51, r38);
  1184624:                     r25[2] = r38;
  1184625:                     r40 = r49.jsx;
  1184626:                     r38 = {'title': null, 'subtitle': null, 'values': null, 'value': null, 'setValue': null, 'accentColor': null, 'navigation': null, 'subscription': null, 'pro': true, 'isInStudy': null};
  1184627:                     r60 = r26.i18n;
  1184628:                     r59 = r60.t;
  1184629:                     r58 = 'settings.camera.cameraMode';
  1184630:                     r58 = r59.bind(r60)(r58);
  1184631:                     r38[0] = r58;
  1184632:                     r60 = r26.i18n;
  1184633:                     r59 = r60.t;
  1184634:                     r58 = 'settings.camera.cameraModeSubtitle';
  1184635:                     r58 = r59.bind(r60)(r58);
  1184636:                     r38[1] = r58;
  1184637:                     r58 = _closure0_slot81;
  1184638:                     r58 = r58.bind(r53)();
  1184639:                     r38[2] = r58;
  1184640:                     r58 = _closure0_slot82;
  1184641:                     r58 = r58.bind(r53)();
  1184642:                     r58 = r58[r55];
  1184643:                     r38[3] = r58;
  1184644:                     r58 = function(a0) { // Original name: setValue, environment: r12
  1184645:                         r2 = _closure0_slot26;
  1184646:                         r6 = r2.setCameraMode;
  1184647:                         r5 = _closure1_slot5;
  1184648:                         r7 = {};
  1184649:                         r2 = _closure0_slot36;
  1184650:                         r9 = r2.i18n;
  1184651:                         r8 = r9.t;
  1184652:                         r4 = 'settings.camera.cameraModeImages';
  1184653:                         r8 = r8.bind(r9)(r4);
  1184654:                         r4 = 'Images';
  1184655:                         r7[8] = r4;
  1184656:                         r9 = r2.i18n;
  1184657:                         r8 = r9.t;
  1184658:                         r4 = 'settings.camera.cameraModeSnapshot';
  1184659:                         r8 = r8.bind(r9)(r4);
  1184660:                         r4 = 'Snapshot';
  1184661:                         r7[8] = r4;
  1184662:                         r9 = r2.i18n;
  1184663:                         r8 = r9.t;
  1184664:                         r4 = 'settings.camera.cameraModeVideo';
  1184665:                         r8 = r8.bind(r9)(r4);
  1184666:                         r4 = 'Video';
  1184667:                         r7[8] = r4;
  1184668:                         r4 = a0;
  1184669:                         r4 = r7[r4];
  1184670:                         r0 = undefined;
  1184671:                         r4 = r6.bind(r0)(r5, r4);
  1184672:                         r3 = _closure0_slot28;
  1184673:                         r5 = r3.subscriptionNag;
  1184674:                         r4 = _closure1_slot4;
  1184675:                         r12 = _closure1_slot0;
  1184676:                         r7 = r2.i18n;
  1184677:                         r6 = r7.t;
  1184678:                         r2 = 'settings.camera.cameraMode';
  1184679:                         r10 = r6.bind(r7)(r2);
  1184680:                         r11 = function() { // Environment: r1
  1184681:                             r1 = _closure0_slot26;
  1184682:                             r2 = r1.setCameraMode;
  1184683:                             r1 = _closure1_slot5;
  1184684:                             r0 = undefined;
  1184685:                             r1 = r2.bind(r0)(r1, r0);
  1184686:                             return r1;
  1184687:                         };
  1184688:                         r14 = undefined;
  1184689:                         r13 = r4;
  1184690:                         r1 = r15[r5](r14, r13, r12, r11, r10);
  1184691:                         return r0;
  1184692:                     };
  1184693:                     r38[4] = r58;
  1184694:                     r38[5] = r11;
  1184695:                     r38[6] = r10;
  1184696:                     r38[7] = r9;
  1184697:                     r38[9] = r8;
  1184698:                     r38 = r40.bind(r3)(r51, r38);
  1184699:                     r25[3] = r38;
  1184700:                     r38 = r47;
  1184701:                     if(!r38) { _fun18701_ip = 6959; continue _fun18701 }
  1184702: case 6891:
  1184703:                     r59 = r49.jsx;
  1184704:                     r40 = _closure0_slot28;
  1184705:                     r58 = r40.InfoLink;
  1184706:                     r40 = {'link': 'https://github.com/tszheichoi/awesome-sensor-logger/blob/main/VIDEO.md', 'text': null, 'style': null};
  1184707:                     r62 = r26.i18n;
  1184708:                     r61 = r62.t;
  1184709:                     r60 = 'settings.camera.viewVideoReference';
  1184710:                     r60 = r61.bind(r62)(r60);
  1184711:                     r40[1] = r60;
  1184712:                     r60 = {'marginHorizontal': 20, 'marginTop': 4294967291, 'marginBottom': 25};
  1184713:                     r40[2] = r60;
  1184714:                     r38 = r59.bind(r3)(r58, r40);
  1184715: case 6959:
  1184716:                     r25[4] = r38;
  1184717:                     r40 = r49.jsx;
  1184718:                     r38 = {'disabled': null, 'title': null, 'subtitle': null, 'values': null, 'value': null, 'setValue': null, 'accentColor': null, 'navigation': null, 'subscription': null, 'pro': true, 'isInStudy': null};
  1184719:                     r57 = r55 !== r57;
  1184720:                     r38[0] = r57;
  1184721:                     r59 = r26.i18n;
  1184722:                     r58 = r59.t;
  1184723:                     r57 = 'settings.camera.maxVideoFps';
  1184724:                     r57 = r58.bind(r59)(r57);
  1184725:                     r38[1] = r57;
  1184726:                     r59 = r26.i18n;
  1184727:                     r58 = r59.t;
  1184728:                     if(r47) { _fun18701_ip = 7033; continue _fun18701 }
  1184729: case 7022:
  1184730:                     r47 = 'settings.camera.maxVideoFpsVideoOnly';
  1184731:                     r47 = r58.bind(r59)(r47);
  1184732:                     _fun18701_ip = 7042; continue _fun18701;
  1184733: case 7033:
  1184734:                     r57 = 'settings.camera.maxVideoFpsSubtitle';
  1184735:                     r47 = r58.bind(r59)(r57);
  1184736: case 7042:
  1184737:                     r38[2] = r47;
  1184738:                     r58 = r26.i18n;
  1184739:                     r57 = r58.t;
  1184740:                     r47 = 'settings.camera.maxVideoFps15';
  1184741:                     r57 = r57.bind(r58)(r47);
  1184742:                     r47 = new Array(3);
  1184743:                     r47[0] = r57;
  1184744:                     r59 = r26.i18n;
  1184745:                     r58 = r59.t;
  1184746:                     r57 = 'settings.camera.maxVideoFps30';
  1184747:                     r57 = r58.bind(r59)(r57);
  1184748:                     r47[1] = r57;
  1184749:                     r59 = r26.i18n;
  1184750:                     r58 = r59.t;
  1184751:                     r57 = 'settings.camera.maxVideoFps60';
  1184752:                     r57 = r58.bind(r59)(r57);
  1184753:                     r47[2] = r57;
  1184754:                     r38[3] = r47;
  1184755:                     r47 = _closure0_slot86;
  1184756:                     r47 = r47.bind(r53)(r52);
  1184757:                     r38[4] = r47;
  1184758:                     r47 = function(a0) { // Original name: setValue, environment: r12
  1184759:                         _fun28872: for(var _fun28872_ip = 0; ; ) switch(_fun28872_ip) {
  1184760: case 0:
  1184761:                             r6 = {};
  1184762:                             r4 = _closure0_slot36;
  1184763:                             r8 = r4.i18n;
  1184764:                             r7 = r8.t;
  1184765:                             r3 = 'settings.camera.maxVideoFps15';
  1184766:                             r3 = r7.bind(r8)(r3);
  1184767:                             r0 = 15;
  1184768:                             r6[3] = r0;
  1184769:                             r8 = r4.i18n;
  1184770:                             r7 = r8.t;
  1184771:                             r3 = 'settings.camera.maxVideoFps30';
  1184772:                             r3 = r7.bind(r8)(r3);
  1184773:                             r0 = 30;
  1184774:                             r6[3] = r0;
  1184775:                             r8 = r4.i18n;
  1184776:                             r7 = r8.t;
  1184777:                             r3 = 'settings.camera.maxVideoFps60';
  1184778:                             r3 = r7.bind(r8)(r3);
  1184779:                             r1 = 60;
  1184780:                             r6[3] = r1;
  1184781:                             r3 = a0;
  1184782:                             r8 = r6[r3];
  1184783:                             r2 = null;
  1184784:                             if(!(r8 == r2)) { _fun28872_ip = 106; continue _fun28872 }
  1184785: case 103:
  1184786:                             r8 = r0;
  1184787: case 106:
  1184788:                             r6 = _closure0_slot26;
  1184789:                             r7 = r6.setCameraFps;
  1184790:                             r6 = _closure1_slot5;
  1184791:                             r2 = undefined;
  1184792:                             r6 = r7.bind(r2)(r6, r8);
  1184793:                             r5 = _closure0_slot28;
  1184794:                             r7 = r5.subscriptionNag;
  1184795:                             r6 = _closure1_slot4;
  1184796:                             r12 = _closure1_slot0;
  1184797:                             r9 = r4.i18n;
  1184798:                             r8 = r9.t;
  1184799:                             r4 = 'settings.camera.maxVideoFps';
  1184800:                             r10 = r8.bind(r9)(r4);
  1184801:                             r11 = function() { // Environment: r3
  1184802:                                 r1 = _closure0_slot26;
  1184803:                                 r2 = r1.setCameraFps;
  1184804:                                 r1 = _closure1_slot5;
  1184805:                                 r0 = undefined;
  1184806:                                 r1 = r2.bind(r0)(r1, r0);
  1184807:                                 return r1;
  1184808:                             };
  1184809:                             r14 = undefined;
  1184810:                             r13 = r6;
  1184811:                             r3 = r15[r7](r14, r13, r12, r11, r10);
  1184812:                             return r2;
  1184813:                         }
  1184814:                     };
  1184815:                     r38[5] = r47;
  1184816:                     r38[6] = r11;
  1184817:                     r38[7] = r10;
  1184818:                     r38[8] = r9;
  1184819:                     r38[10] = r8;
  1184820:                     r38 = r40.bind(r3)(r51, r38);
  1184821:                     r25[5] = r38;
  1184822:                     r47 = _closure0_slot28;
  1184823:                     r40 = r47.renderIf;
  1184824:                     r57 = r49.jsx;
  1184825:                     r52 = r47.CalloutBox;
  1184826:                     r38 = {'icon': 'warning', 'text': null, 'style': null};
  1184827:                     r38[1] = r50;
  1184828:                     r58 = {'marginHorizontal': 20, 'marginBottom': 15, 'marginTop': 4294967291};
  1184829:                     r38[2] = r58;
  1184830:                     r38 = r57.bind(r3)(r52, r38);
  1184831:                     r38 = r40.bind(r3)(r50, r38);
  1184832:                     r25[6] = r38;
  1184833:                     r40 = r47.renderIf;
  1184834:                     r52 = r49.jsx;
  1184835:                     r50 = r47.CalloutBox;
  1184836:                     r38 = {'icon': 'information-circle', 'text': null, 'style': null};
  1184837:                     r38[1] = r44;
  1184838:                     r57 = {'marginHorizontal': 20, 'marginBottom': 15, 'marginTop': 4294967291};
  1184839:                     r38[2] = r57;
  1184840:                     r38 = r52.bind(r3)(r50, r38);
  1184841:                     r38 = r40.bind(r3)(r44, r38);
  1184842:                     r25[7] = r38;
  1184843:                     r40 = r47.renderIf;
  1184844:                     r50 = r49.jsx;
  1184845:                     r44 = r47.CalloutBox;
  1184846:                     r38 = {'icon': 'information-circle', 'text': null, 'style': null};
  1184847:                     r38[1] = r41;
  1184848:                     r52 = {'marginHorizontal': 20, 'marginBottom': 15, 'marginTop': 4294967291};
  1184849:                     r38[2] = r52;
  1184850:                     r38 = r50.bind(r3)(r44, r38);
  1184851:                     r38 = r40.bind(r3)(r41, r38);
  1184852:                     r25[8] = r38;
  1184853:                     r44 = r49.jsxs;
  1184854:                     r38 = _closure0_slot6;
  1184855:                     r41 = r38.View;
  1184856:                     r40 = {'style': null, 'children': null};
  1184857:                     r50 = {'flexDirection': 'row', 'alignItems': 'center'};
  1184858:                     r40[0] = r50;
  1184859:                     r57 = r49.jsx;
  1184860:                     r52 = r38.Text;
  1184861:                     r50 = {'style': null, 'children': null};
  1184862:                     r58 = _closure0_slot45;
  1184863:                     r50[0] = r58;
  1184864:                     r60 = r26.i18n;
  1184865:                     r59 = r60.t;
  1184866:                     r58 = 'settings.camera.cameraLensOrder';
  1184867:                     r58 = r59.bind(r60)(r58);
  1184868:                     r50[1] = r58;
  1184869:                     r52 = r57.bind(r3)(r52, r50);
  1184870:                     r50 = new Array(2);
  1184871:                     r50[0] = r52;
  1184872:                     r58 = r49.jsx;
  1184873:                     r57 = _closure0_slot48;
  1184874:                     r52 = {'accentColor': null, 'navigation': null, 'subscription': null, 'logReason': 'Upgrade button from Lens Preference'};
  1184875:                     r52[0] = r11;
  1184876:                     r52[1] = r10;
  1184877:                     r52[2] = r9;
  1184878:                     r52 = r58.bind(r3)(r57, r52);
  1184879:                     r50[1] = r52;
  1184880:                     r40[1] = r50;
  1184881:                     r40 = r44.bind(r3)(r41, r40);
  1184882:                     r25[9] = r40;
  1184883:                     r41 = r49.jsx;
  1184884:                     r40 = r38.Text;
  1184885:                     r38 = {'style': null, 'children': null};
  1184886:                     r44 = {};
  1184887:                     r80 = _closure0_slot44;
  1184888:                     r81 = r44;
  1184889:                     r50 = copyDataProperties(r82, r81);
  1184890:                     r50 = 10;
  1184891:                     r44['paddingTop'] = r50;
  1184892:                     r44['paddingBottom'] = r50;
  1184893:                     r38[0] = r44;
  1184894:                     r52 = r26.i18n;
  1184895:                     r50 = r52.t;
  1184896:                     r44 = 'settings.camera.cameraLensOrderSubtitle';
  1184897:                     r44 = r50.bind(r52)(r44);
  1184898:                     r38[1] = r44;
  1184899:                     r38 = r41.bind(r3)(r40, r38);
  1184900:                     r25[10] = r38;
  1184901:                     r41 = r49.jsx;
  1184902:                     r40 = _closure0_slot93;
  1184903:                     r38 = {'state': null, 'setState': null, 'accentColor': null, 'isInStudy': null, 'navigation': null};
  1184904:                     r38[0] = r15;
  1184905:                     r38[1] = r13;
  1184906:                     r38[2] = r11;
  1184907:                     r38[3] = r8;
  1184908:                     r38[4] = r10;
  1184909:                     r38 = r41.bind(r3)(r40, r38);
  1184910:                     r25[11] = r38;
  1184911:                     r38 = r47.renderIf;
  1184912:                     r41 = r49.jsxs;
  1184913:                     r40 = r49.Fragment;
  1184914:                     r50 = r49.jsx;
  1184915:                     r44 = {'title': null, 'subtitle': null, 'values': null, 'value': null, 'setValue': null, 'accentColor': null, 'navigation': null, 'subscription': null, 'pro': true, 'isInStudy': null};
  1184916:                     r58 = r26.i18n;
  1184917:                     r57 = r58.t;
  1184918:                     r52 = 'settings.camera.captureDepth';
  1184919:                     r52 = r57.bind(r58)(r52);
  1184920:                     r44[0] = r52;
  1184921:                     r52 = _closure0_slot89;
  1184922:                     r52 = r52.bind(r53)(r55, r56, r54);
  1184923:                     r44[1] = r52;
  1184924:                     r52 = _closure0_slot83;
  1184925:                     r52 = r52.bind(r53)();
  1184926:                     r44[2] = r52;
  1184927:                     r53 = r26.i18n;
  1184928:                     r26 = r53.t;
  1184929:                     if(r2) { _fun18701_ip = 7740; continue _fun18701 }
  1184930: case 7729:
  1184931:                     r2 = 'settings.camera.captureDepthImage';
  1184932:                     r52 = r26.bind(r53)(r2);
  1184933:                     _fun18701_ip = 7749; continue _fun18701;
  1184934: case 7740:
  1184935:                     r2 = 'settings.camera.captureDepthImageDepth';
  1184936:                     r52 = r26.bind(r53)(r2);
  1184937: case 7749:
  1184938:                     r2 = {'children': null};
  1184939:                     r26 = {'children': null};
  1184940:                     r44[3] = r52;
  1184941:                     r52 = function(a0) { // Original name: setValue, environment: r12
  1184942:                         r3 = _closure0_slot26;
  1184943:                         r6 = r3.setCameraDepth;
  1184944:                         r5 = _closure1_slot5;
  1184945:                         r3 = _closure0_slot36;
  1184946:                         r9 = r3.i18n;
  1184947:                         r8 = r9.t;
  1184948:                         r7 = 'settings.camera.captureDepthImageDepth';
  1184949:                         r8 = r8.bind(r9)(r7);
  1184950:                         r0 = undefined;
  1184951:                         r7 = a0;
  1184952:                         r1 = r7 === r8;
  1184953:                         r5 = r6.bind(r0)(r5, r1);
  1184954:                         r4 = _closure0_slot28;
  1184955:                         r6 = r4.subscriptionNag;
  1184956:                         r5 = _closure1_slot4;
  1184957:                         r12 = _closure1_slot0;
  1184958:                         r8 = r3.i18n;
  1184959:                         r7 = r8.t;
  1184960:                         r3 = 'settings.camera.captureDepth';
  1184961:                         r10 = r7.bind(r8)(r3);
  1184962:                         r11 = function() { // Environment: r2
  1184963:                             r1 = _closure0_slot26;
  1184964:                             r2 = r1.setCameraDepth;
  1184965:                             r1 = _closure1_slot5;
  1184966:                             r0 = undefined;
  1184967:                             r1 = r2.bind(r0)(r1, r0);
  1184968:                             return r1;
  1184969:                         };
  1184970:                         r14 = undefined;
  1184971:                         r13 = r5;
  1184972:                         r2 = r15[r6](r14, r13, r12, r11, r10);
  1184973:                         return r0;
  1184974:                     };
  1184975:                     r44[4] = r52;
  1184976:                     r44[5] = r11;
  1184977:                     r44[6] = r10;
  1184978:                     r44[7] = r9;
  1184979:                     r44[9] = r8;
  1184980:                     r50 = r50.bind(r3)(r51, r44);
  1184981:                     r44 = new Array(2);
  1184982:                     r44[0] = r50;
  1184983:                     r50 = r49.jsx;
  1184984:                     r49 = r47.InfoLink;
  1184985:                     r47 = {'link': null, 'text': 'Learn about depth data.', 'style': null};
  1184986:                     r51 = _closure0_slot17;
  1184987:                     r51 = r51.sensorLoggerDepthReference;
  1184988:                     r47[0] = r51;
  1184989:                     r51 = {'marginHorizontal': 20, 'marginTop': 4294967291, 'marginBottom': 10};
  1184990:                     r47[2] = r51;
  1184991:                     r47 = r50.bind(r3)(r49, r47);
  1184992:                     r44[1] = r47;
  1184993:                     r26[0] = r44;
  1184994:                     r26 = r41.bind(r3)(r40, r26);
  1184995:                     r26 = r38.bind(r3)(r20, r26);
  1184996:                     r25[12] = r26;
  1184997:                     r2[0] = r25;
  1184998:                     r2 = r23.bind(r3)(r4, r2);
  1184999:                     return r2;
  1185000: case 7895:
~~~

### Audio indicator and interval tone settings — pseudo-source 1,185,430–1,185,795

~~~text
  1185430:                         r0 = undefined;
  1185431:                         r1 = a0;
  1185432:                         r1 = r2.bind(r0)(r1);
  1185433:                         return r1;
  1185434:                     };
  1185435:                     r23[3] = r33;
  1185436:                     r41 = r42.i18n;
  1185437:                     r36 = r41.t;
  1185438:                     r33 = 'common.done';
  1185439:                     r33 = r36.bind(r41)(r33);
  1185440:                     r23[4] = r33;
  1185441:                     r41 = r42.i18n;
  1185442:                     r36 = r41.t;
  1185443:                     r33 = 'common.cancel';
  1185444:                     r33 = r36.bind(r41)(r33);
  1185445:                     r23[5] = r33;
  1185446:                     r33 = function(a0) { // Original name: onSubmit, environment: r12
  1185447:                         _fun28855: for(var _fun28855_ip = 0; ; ) switch(_fun28855_ip) {
  1185448: case 0:
  1185449:                             r2 = global;
  1185450:                             r4 = r2.parseInt;
  1185451:                             r0 = 10;
  1185452:                             r1 = undefined;
  1185453:                             r3 = a0;
  1185454:                             r4 = r4.bind(r1)(r3, r0);
  1185455:                             r2 = r2.isNaN;
  1185456:                             r2 = r2.bind(r1)(r4);
  1185457:                             if(r2) { _fun28855_ip = 81; continue _fun28855 }
  1185458: case 36:
  1185459:                             r0 = 1;
  1185460:                             if(!(!(r4 < r0))) { _fun28855_ip = 81; continue _fun28855 }
  1185461: case 43:
  1185462:                             r0 = 86400;
  1185463:                             if(!(!(r4 > r0))) { _fun28855_ip = 81; continue _fun28855 }
  1185464: case 53:
  1185465:                             r3 = _closure0_slot26;
  1185466:                             r3 = r3.setIntervalToneSeconds;
  1185467:                             r2 = _closure1_slot5;
  1185468:                             r2 = r3.bind(r1)(r2, r4);
  1185469:                             return r1;
  1185470: case 81:
  1185471:                             r3 = _closure0_slot6;
  1185472:                             r5 = r3.Alert;
  1185473:                             r4 = r5.alert;
  1185474:                             r2 = _closure0_slot36;
  1185475:                             r7 = r2.i18n;
  1185476:                             r6 = r7.t;
  1185477:                             r3 = 'settings.audioIndicator.invalidInterval';
  1185478:                             r3 = r6.bind(r7)(r3);
  1185479:                             r7 = r2.i18n;
  1185480:                             r6 = r7.t;
  1185481:                             r2 = 'settings.audioIndicator.invalidIntervalMessage';
  1185482:                             r2 = r6.bind(r7)(r2);
  1185483:                             r2 = r4.bind(r5)(r3, r2);
  1185484:                             return r1;
  1185485:                         }
  1185486:                     };
  1185487:                     r23[6] = r33;
  1185488:                     r23[7] = r11;
  1185489:                     r25 = r26.bind(r3)(r25, r23);
  1185490:                     r23 = new Array(8);
  1185491:                     r23[0] = r25;
  1185492:                     r26 = r38.jsx;
  1185493:                     r33 = _closure0_slot46;
  1185494:                     r25 = {'title': null, 'subtitle': null, 'value': null, 'setValue': null, 'accentColor': null, 'isInStudy': null};
  1185495:                     r47 = r42.i18n;
  1185496:                     r41 = r47.t;
  1185497:                     r36 = 'settings.audioIndicator.startStopTone';
  1185498:                     r36 = r41.bind(r47)(r36);
  1185499:                     r25[0] = r36;
  1185500:                     r47 = r42.i18n;
  1185501:                     r41 = r47.t;
  1185502:                     r36 = 'settings.audioIndicator.startStopToneSubtitle';
  1185503:                     r36 = r41.bind(r47)(r36);
  1185504:                     r25[1] = r36;
  1185505:                     r25[2] = r34;
  1185506:                     r34 = function(a0) { // Original name: setValue, environment: r12
  1185507:                         _fun28856: for(var _fun28856_ip = 0; ; ) switch(_fun28856_ip) {
  1185508: case 0:
  1185509:                             r3 = a0;
  1185510:                             r4 = _closure0_slot26;
  1185511:                             r5 = r4.setAudioIndicator;
  1185512:                             r4 = _closure1_slot5;
  1185513:                             r0 = undefined;
  1185514:                             r4 = r5.bind(r0)(r4, r3);
  1185515:                             if(!r3) { _fun28856_ip = 89; continue _fun28856 }
  1185516: case 34:
  1185517:                             r3 = _closure0_slot28;
  1185518:                             r5 = r3.subscriptionNag;
  1185519:                             r4 = _closure1_slot4;
  1185520:                             r10 = _closure1_slot0;
  1185521:                             r2 = _closure0_slot36;
  1185522:                             r7 = r2.i18n;
  1185523:                             r6 = r7.t;
  1185524:                             r2 = 'settings.audioIndicator.startStopTone';
  1185525:                             r8 = r6.bind(r7)(r2);
  1185526:                             r9 = function() { // Environment: r1
  1185527:                                 r1 = _closure0_slot26;
  1185528:                                 r2 = r1.setAudioIndicator;
  1185529:                                 r1 = _closure1_slot5;
  1185530:                                 r0 = undefined;
  1185531:                                 r1 = r2.bind(r0)(r1, r0);
  1185532:                                 return r1;
  1185533:                             };
  1185534:                             r12 = undefined;
  1185535:                             r11 = r4;
  1185536:                             r1 = r13[r5](r12, r11, r10, r9, r8);
  1185537: case 89:
  1185538:                             return r0;
  1185539:                         }
  1185540:                     };
  1185541:                     r25[3] = r34;
  1185542:                     r25[4] = r11;
  1185543:                     r25[5] = r8;
  1185544:                     r25 = r26.bind(r3)(r33, r25);
  1185545:                     r23[1] = r25;
  1185546:                     r47 = r38.jsxs;
  1185547:                     r34 = _closure0_slot6;
  1185548:                     r26 = r34.ScrollView;
  1185549:                     r25 = {'horizontal': true, 'showsHorizontalScrollIndicator': false, 'contentContainerStyle': null, 'style': null, 'children': null};
  1185550:                     r36 = {'gap': 10, 'paddingHorizontal': 20};
  1185551:                     r25[2] = r36;
  1185552:                     r36 = {'marginTop': 4294967291, 'marginBottom': 15};
  1185553:                     r25[3] = r36;
  1185554:                     r50 = r38.jsx;
  1185555:                     r36 = _closure0_slot28;
  1185556:                     r49 = r36.PillButton;
  1185557:                     r48 = {'icon': 'volume-up', 'text': null, 'backgroundColor': null, 'onPress': null};
  1185558:                     r52 = r42.i18n;
  1185559:                     r51 = r52.t;
  1185560:                     r41 = 'settings.audioIndicator.previewStart';
  1185561:                     r41 = r51.bind(r52)(r41);
  1185562:                     r48[1] = r41;
  1185563:                     r41 = _closure0_slot19;
  1185564:                     r51 = r41.default;
  1185565:                     r51 = r51.grey5;
  1185566:                     r48[2] = r51;
  1185567:                     r51 = function() { // Original name: onPress, environment: r14
  1185568:                         r1 = _closure0_slot31;
  1185569:                         r1 = r1.playStartTone;
  1185570:                         r0 = undefined;
  1185571:                         r1 = r1.bind(r0)();
  1185572:                         return r1;
  1185573:                     };
  1185574:                     r48[3] = r51;
  1185575:                     r49 = r50.bind(r3)(r49, r48);
  1185576:                     r48 = new Array(2);
  1185577:                     r48[0] = r49;
  1185578:                     r51 = r38.jsx;
  1185579:                     r50 = r36.PillButton;
  1185580:                     r49 = {'icon': 'volume-up', 'text': null, 'backgroundColor': null, 'onPress': null};
  1185581:                     r54 = r42.i18n;
  1185582:                     r53 = r54.t;
  1185583:                     r52 = 'settings.audioIndicator.previewStop';
  1185584:                     r52 = r53.bind(r54)(r52);
  1185585:                     r49[1] = r52;
  1185586:                     r52 = r41.default;
  1185587:                     r52 = r52.grey5;
  1185588:                     r49[2] = r52;
  1185589:                     r52 = function() { // Original name: onPress, environment: r14
  1185590:                         r1 = _closure0_slot31;
  1185591:                         r1 = r1.playStopTone;
  1185592:                         r0 = undefined;
  1185593:                         r1 = r1.bind(r0)();
  1185594:                         return r1;
  1185595:                     };
  1185596:                     r49[3] = r52;
  1185597:                     r49 = r51.bind(r3)(r50, r49);
  1185598:                     r48[1] = r49;
  1185599:                     r25[4] = r48;
  1185600:                     r25 = r47.bind(r3)(r26, r25);
  1185601:                     r23[2] = r25;
  1185602:                     r26 = r38.jsx;
  1185603:                     r25 = {'title': null, 'subtitle': null, 'value': null, 'setValue': null, 'paddingTop': 0, 'accentColor': null, 'isInStudy': null};
  1185604:                     r49 = r42.i18n;
  1185605:                     r48 = r49.t;
  1185606:                     r47 = 'settings.audioIndicator.intervalTone';
  1185607:                     r47 = r48.bind(r49)(r47);
  1185608:                     r25[0] = r47;
  1185609:                     r49 = r42.i18n;
  1185610:                     r48 = r49.t;
  1185611:                     r47 = 'settings.audioIndicator.intervalToneSubtitle';
  1185612:                     r47 = r48.bind(r49)(r47);
  1185613:                     r25[1] = r47;
  1185614:                     r25[2] = r46;
  1185615:                     r46 = function(a0) { // Original name: setValue, environment: r12
  1185616:                         _fun28859: for(var _fun28859_ip = 0; ; ) switch(_fun28859_ip) {
  1185617: case 0:
  1185618:                             r3 = a0;
  1185619:                             r4 = _closure0_slot26;
  1185620:                             r5 = r4.setIntervalTone;
  1185621:                             r4 = _closure1_slot5;
  1185622:                             r0 = undefined;
  1185623:                             r4 = r5.bind(r0)(r4, r3);
  1185624:                             if(!r3) { _fun28859_ip = 89; continue _fun28859 }
  1185625: case 34:
  1185626:                             r3 = _closure0_slot28;
  1185627:                             r5 = r3.subscriptionNag;
  1185628:                             r4 = _closure1_slot4;
  1185629:                             r10 = _closure1_slot0;
  1185630:                             r2 = _closure0_slot36;
  1185631:                             r7 = r2.i18n;
  1185632:                             r6 = r7.t;
  1185633:                             r2 = 'settings.audioIndicator.intervalTone';
  1185634:                             r8 = r6.bind(r7)(r2);
  1185635:                             r9 = function() { // Environment: r1
  1185636:                                 r1 = _closure0_slot26;
  1185637:                                 r2 = r1.setIntervalTone;
  1185638:                                 r1 = _closure1_slot5;
  1185639:                                 r0 = undefined;
  1185640:                                 r1 = r2.bind(r0)(r1, r0);
  1185641:                                 return r1;
  1185642:                             };
  1185643:                             r12 = undefined;
  1185644:                             r11 = r4;
  1185645:                             r1 = r13[r5](r12, r11, r10, r9, r8);
  1185646: case 89:
  1185647:                             return r0;
  1185648:                         }
  1185649:                     };
  1185650:                     r25[3] = r46;
  1185651:                     r25[5] = r11;
  1185652:                     r25[6] = r8;
  1185653:                     r25 = r26.bind(r3)(r33, r25);
  1185654:                     r23[3] = r25;
  1185655:                     r33 = r38.jsx;
  1185656:                     r26 = r34.View;
  1185657:                     r25 = {'style': null, 'children': null};
  1185658:                     r46 = {'flexDirection': 'row', 'marginTop': 4294967291, 'marginBottom': 10, 'marginHorizontal': 20};
  1185659:                     r25[0] = r46;
  1185660:                     r48 = r38.jsx;
  1185661:                     r47 = r36.PillButton;
  1185662:                     r46 = {'icon': 'volume-up', 'text': null, 'backgroundColor': null, 'onPress': null};
  1185663:                     r51 = r42.i18n;
  1185664:                     r50 = r51.t;
  1185665:                     r49 = 'settings.audioIndicator.preview';
  1185666:                     r49 = r50.bind(r51)(r49);
  1185667:                     r46[1] = r49;
  1185668:                     r49 = r41.default;
  1185669:                     r49 = r49.grey5;
  1185670:                     r46[2] = r49;
  1185671:                     r49 = function() { // Original name: onPress, environment: r12
  1185672:                         r1 = _closure0_slot31;
  1185673:                         r2 = r1.playIntervalTone;
  1185674:                         r1 = _closure1_slot11;
  1185675:                         r0 = undefined;
  1185676:                         r1 = r2.bind(r0)(r1);
  1185677:                         return r1;
  1185678:                     };
  1185679:                     r46[3] = r49;
  1185680:                     r46 = r48.bind(r3)(r47, r46);
  1185681:                     r25[1] = r46;
  1185682:                     r25 = r33.bind(r3)(r26, r25);
  1185683:                     r23[4] = r25;
  1185684:                     r33 = r38.jsx;
  1185685:                     r26 = _closure0_slot50;
  1185686:                     r25 = {'style': null, 'values': null, 'accentColor': null, 'value': null, 'isInStudy': null, 'setValue': null};
  1185687:                     r46 = {'marginTop': 0, 'marginBottom': 10};
  1185688:                     r25[0] = r46;
  1185689:                     r46 = _closure0_slot31;
  1185690:                     r46 = r46.INTERVAL_TONE_TYPES;
  1185691:                     r25[1] = r46;
  1185692:                     r25[2] = r11;
  1185693:                     r25[3] = r45;
  1185694:                     r25[4] = r8;
  1185695:                     r45 = function(a0) { // Original name: setValue, environment: r12
  1185696:                         r1 = _closure0_slot26;
  1185697:                         r3 = r1.setIntervalToneType;
  1185698:                         r2 = _closure1_slot5;
  1185699:                         r0 = undefined;
  1185700:                         r1 = a0;
  1185701:                         r1 = r3.bind(r0)(r2, r1);
  1185702:                         return r0;
  1185703:                     };
  1185704:                     r25[5] = r45;
  1185705:                     r25 = r33.bind(r3)(r26, r25);
  1185706:                     r23[5] = r25;
  1185707:                     r33 = r38.jsx;
  1185708:                     r25 = _closure0_slot25;
  1185709:                     r26 = r25.ScrollableSegmentedControl;
  1185710:                     r25 = {'values': null, 'style': null, 'accentColor': null, 'selectedIndex': null, 'onChange': null};
  1185711:                     r25[0] = r43;
  1185712:                     r43 = {'width': '90%', 'alignSelf': 'center', 'marginBottom': 0};
  1185713:                     r25[1] = r43;
  1185714:                     r25[2] = r11;
  1185715:                     r25[3] = r40;
  1185716:                     r40 = function(a0) { // Original name: onChange, environment: r12
  1185717:                         _fun28862: for(var _fun28862_ip = 0; ; ) switch(_fun28862_ip) {
  1185718: case 0:
  1185719:                             r5 = a0;
  1185720:                             r2 = _closure1_slot15;
  1185721:                             r4 = r2.length;
  1185722:                             if(!(!(r5 < r4))) { _fun28862_ip = 34; continue _fun28862 }
  1185723: case 19:
  1185724:                             r4 = _closure1_slot14;
  1185725:                             r1 = true;
  1185726:                             r0 = undefined;
  1185727:                             r4 = r4.bind(r0)(r1);
  1185728:                             _fun28862_ip = 63; continue _fun28862;
  1185729: case 34:
  1185730:                             r4 = _closure0_slot26;
  1185731:                             r4 = r4.setIntervalToneSeconds;
  1185732:                             r3 = _closure1_slot5;
  1185733:                             r2 = r2[r5];
  1185734:                             r0 = undefined;
  1185735:                             r2 = r4.bind(r0)(r3, r2);
  1185736: case 63:
  1185737:                             r0 = undefined;
  1185738:                             return r0;
  1185739:                         }
  1185740:                     };
  1185741:                     r25[4] = r40;
  1185742:                     r25 = r33.bind(r3)(r26, r25);
  1185743:                     r23[6] = r25;
  1185744:                     r33 = r38.jsxs;
  1185745:                     r26 = r34.View;
  1185746:                     r25 = {'style': null, 'children': null};
  1185747:                     r40 = {'flexDirection': 'row', 'alignItems': 'center', 'justifyContent': 'space-between', 'marginTop': 10, 'marginBottom': 10, 'marginHorizontal': 20};
  1185748:                     r25[0] = r40;
  1185749:                     r43 = r38.jsx;
  1185750:                     r40 = r34.Text;
  1185751:                     r34 = {'style': null, 'children': null};
  1185752:                     r45 = {'fontSize': 15, 'color': null, 'fontFamily': null};
  1185753:                     r46 = r41.default;
  1185754:                     r46 = r46.grey3;
  1185755:                     r45[1] = r46;
  1185756:                     r46 = r41.default;
  1185757:                     r46 = r46.regularFont;
  1185758:                     r45[2] = r46;
  1185759:                     r34[0] = r45;
  1185760:                     r34[1] = r44;
  1185761:                     r40 = r43.bind(r3)(r40, r34);
  1185762:                     r34 = new Array(2);
  1185763:                     r34[0] = r40;
  1185764:                     r40 = r38.jsx;
  1185765:                     r38 = r36.PillButton;
  1185766:                     r36 = {'text': null, 'icon': 'cog', 'backgroundColor': null, 'onPress': null};
  1185767:                     r44 = r42.i18n;
  1185768:                     r43 = r44.t;
  1185769:                     r42 = 'settings.audioIndicator.change';
  1185770:                     r42 = r43.bind(r44)(r42);
  1185771:                     r36[0] = r42;
  1185772:                     r41 = r41.default;
  1185773:                     r41 = r41.grey5;
  1185774:                     r36[2] = r41;
  1185775:                     r41 = function() { // Original name: onPress, environment: r12
  1185776:                         r2 = _closure1_slot14;
  1185777:                         r0 = true;
  1185778:                         r1 = undefined;
  1185779:                         r2 = r2.bind(r1)(r0);
  1185780:                         return r2;
  1185781:                     };
  1185782:                     r36[3] = r41;
  1185783:                     r36 = r40.bind(r3)(r38, r36);
  1185784:                     r34[1] = r36;
  1185785:                     r25[1] = r34;
  1185786:                     r25 = r33.bind(r3)(r26, r25);
  1185787:                     r23[7] = r25;
  1185788:                     r1[0] = r23;
  1185789:                     r1 = r4.bind(r3)(r2, r1);
  1185790:                     return r1;
  1185791: case 10280:
  1185792:                     r25 = _closure0_slot42;
  1185793:                     r4 = r25.jsxs;
  1185794:                     r2 = r25.Fragment;
  1185795:                     r1 = {'children': null};
~~~

### Checkpoint settings — pseudo-source 1,185,800–1,186,020

~~~text
  1185800:                     r40 = r34.i18n;
  1185801:                     r38 = r40.t;
  1185802:                     r36 = 'settings.checkpoint.checkpoint';
  1185803:                     r36 = r38.bind(r40)(r36);
  1185804:                     r23[0] = r36;
  1185805:                     r40 = r34.i18n;
  1185806:                     r38 = r40.t;
  1185807:                     r36 = 'settings.checkpoint.checkpointSubtitle';
  1185808:                     r36 = r38.bind(r40)(r36);
  1185809:                     r23[1] = r36;
  1185810:                     r23[2] = r35;
  1185811:                     r35 = function(a0) { // Original name: setValue, environment: r12
  1185812:                         r1 = _closure0_slot26;
  1185813:                         r3 = r1.setCheckpoint;
  1185814:                         r2 = _closure1_slot5;
  1185815:                         r0 = undefined;
  1185816:                         r1 = a0;
  1185817:                         r1 = r3.bind(r0)(r2, r1);
  1185818:                         return r0;
  1185819:                     };
  1185820:                     r23[3] = r35;
  1185821:                     r23[4] = r11;
  1185822:                     r23[5] = r8;
  1185823:                     r26 = r33.bind(r3)(r26, r23);
  1185824:                     r23 = new Array(4);
  1185825:                     r23[0] = r26;
  1185826:                     r33 = r25.jsx;
  1185827:                     r35 = _closure0_slot47;
  1185828:                     r26 = {'title': null, 'values': null, 'value': null, 'setValue': null, 'accentColor': null, 'navigation': null, 'subscription': null, 'pro': true, 'isInStudy': null};
  1185829:                     r40 = r34.i18n;
  1185830:                     r38 = r40.t;
  1185831:                     r36 = 'settings.checkpoint.interval';
  1185832:                     r36 = r38.bind(r40)(r36);
  1185833:                     r26[0] = r36;
  1185834:                     r36 = _closure0_slot70;
  1185835:                     r38 = 0;
  1185836:                     r36 = r36.bind(r38)();
  1185837:                     r26[1] = r36;
  1185838:                     r36 = _closure0_slot69;
  1185839:                     r36 = r36.bind(r3)(r39);
  1185840:                     r26[2] = r36;
  1185841:                     r36 = function(a0) { // Original name: setValue, environment: r12
  1185842:                         r3 = _closure0_slot26;
  1185843:                         r5 = r3.setCheckpointHours;
  1185844:                         r4 = _closure1_slot5;
  1185845:                         r6 = global;
  1185846:                         r7 = r6.Object;
  1185847:                         r6 = r7.fromEntries;
  1185848:                         r9 = r3.CHECKPOINT_HOUR_PRESETS;
  1185849:                         r8 = r9.map;
  1185850:                         r3 = function(a0) { // Environment: r2
  1185851:                             _fun28817: for(var _fun28817_ip = 0; ; ) switch(_fun28817_ip) {
  1185852: case 0:
  1185853:                                 r2 = a0;
  1185854:                                 r0 = 1;
  1185855:                                 if(!(r2 !== r0)) { _fun28817_ip = 49; continue _fun28817 }
  1185856: case 13:
  1185857:                                 r3 = _closure0_slot36;
  1185858:                                 r6 = r3.i18n;
  1185859:                                 r5 = r6.t;
  1185860:                                 r4 = {'value': null};
  1185861:                                 r4[0] = r2;
  1185862:                                 r3 = 'settings.checkpoint.hours';
  1185863:                                 r3 = r5.bind(r6)(r3, r4);
  1185864:                                 _fun28817_ip = 72; continue _fun28817;
  1185865: case 49:
  1185866:                                 r1 = _closure0_slot36;
  1185867:                                 r5 = r1.i18n;
  1185868:                                 r4 = r5.t;
  1185869:                                 r1 = 'settings.checkpoint.hour';
  1185870:                                 r3 = r4.bind(r5)(r1);
  1185871: case 72:
  1185872:                                 r1 = new Array(2);
  1185873:                                 r1[0] = r3;
  1185874:                                 r1[1] = r2;
  1185875:                                 return r1;
  1185876:                             }
  1185877:                         };
  1185878:                         r3 = r8.bind(r9)(r3);
  1185879:                         r6 = r6.bind(r7)(r3);
  1185880:                         r3 = a0;
  1185881:                         r3 = r6[r3];
  1185882:                         r0 = undefined;
  1185883:                         r3 = r5.bind(r0)(r4, r3);
  1185884:                         r3 = _closure0_slot28;
  1185885:                         r5 = r3.subscriptionNag;
  1185886:                         r4 = _closure1_slot4;
  1185887:                         r12 = _closure1_slot0;
  1185888:                         r2 = _closure0_slot36;
  1185889:                         r7 = r2.i18n;
  1185890:                         r6 = r7.t;
  1185891:                         r2 = 'settings.checkpoint.interval';
  1185892:                         r10 = r6.bind(r7)(r2);
  1185893:                         r11 = function() { // Environment: r1
  1185894:                             r1 = _closure0_slot26;
  1185895:                             r2 = r1.setCheckpointHours;
  1185896:                             r1 = _closure1_slot5;
  1185897:                             r0 = undefined;
  1185898:                             r1 = r2.bind(r0)(r1, r0);
  1185899:                             return r1;
  1185900:                         };
  1185901:                         r14 = undefined;
  1185902:                         r13 = r4;
  1185903:                         r1 = r15[r5](r14, r13, r12, r11, r10);
  1185904:                         return r0;
  1185905:                     };
  1185906:                     r26[3] = r36;
  1185907:                     r26[4] = r11;
  1185908:                     r26[5] = r10;
  1185909:                     r26[6] = r9;
  1185910:                     r26[8] = r8;
  1185911:                     r26 = r33.bind(r3)(r35, r26);
  1185912:                     r23[1] = r26;
  1185913:                     r33 = r25.jsx;
  1185914:                     r26 = {'title': null, 'subtitle': null, 'values': null, 'value': null, 'setValue': null, 'accentColor': null, 'navigation': null, 'subscription': null, 'pro': true, 'isInStudy': null};
  1185915:                     r40 = r34.i18n;
  1185916:                     r39 = r40.t;
  1185917:                     r36 = 'settings.checkpoint.mode';
  1185918:                     r36 = r39.bind(r40)(r36);
  1185919:                     r26[0] = r36;
  1185920:                     r40 = r34.i18n;
  1185921:                     r39 = r40.t;
  1185922:                     r36 = 'settings.checkpoint.modeSubtitle';
  1185923:                     r36 = r39.bind(r40)(r36);
  1185924:                     r26[1] = r36;
  1185925:                     r36 = _closure0_slot72;
  1185926:                     r36 = r36.bind(r38)();
  1185927:                     r26[2] = r36;
  1185928:                     r36 = _closure0_slot71;
  1185929:                     r36 = r36.bind(r3)(r37);
  1185930:                     r26[3] = r36;
  1185931:                     r36 = function(a0) { // Original name: setValue, environment: r12
  1185932:                         r3 = _closure0_slot26;
  1185933:                         r5 = r3.setCheckpointMode;
  1185934:                         r4 = _closure1_slot5;
  1185935:                         r6 = global;
  1185936:                         r7 = r6.Object;
  1185937:                         r6 = r7.fromEntries;
  1185938:                         r9 = r3.CHECKPOINT_MODES;
  1185939:                         r8 = r9.map;
  1185940:                         r3 = function(a0) { // Environment: r2
  1185941:                             _fun28818: for(var _fun28818_ip = 0; ; ) switch(_fun28818_ip) {
  1185942: case 0:
  1185943:                                 r1 = a0;
  1185944:                                 r2 = 'Time of Day';
  1185945:                                 if(!(r1 !== r2)) { _fun28818_ip = 39; continue _fun28818 }
  1185946: case 14:
  1185947:                                 r2 = _closure0_slot36;
  1185948:                                 r4 = r2.i18n;
  1185949:                                 r3 = r4.t;
  1185950:                                 r2 = 'settings.checkpoint.modeRelative';
  1185951:                                 r2 = r3.bind(r4)(r2);
  1185952:                                 _fun28818_ip = 62; continue _fun28818;
  1185953: case 39:
  1185954:                                 r0 = _closure0_slot36;
  1185955:                                 r4 = r0.i18n;
  1185956:                                 r3 = r4.t;
  1185957:                                 r0 = 'settings.checkpoint.modeTimeOfDay';
  1185958:                                 r2 = r3.bind(r4)(r0);
  1185959: case 62:
  1185960:                                 r0 = new Array(2);
  1185961:                                 r0[0] = r2;
  1185962:                                 r0[1] = r1;
  1185963:                                 return r0;
  1185964:                             }
  1185965:                         };
  1185966:                         r3 = r8.bind(r9)(r3);
  1185967:                         r6 = r6.bind(r7)(r3);
  1185968:                         r3 = a0;
  1185969:                         r3 = r6[r3];
  1185970:                         r0 = undefined;
  1185971:                         r3 = r5.bind(r0)(r4, r3);
  1185972:                         r3 = _closure0_slot28;
  1185973:                         r5 = r3.subscriptionNag;
  1185974:                         r4 = _closure1_slot4;
  1185975:                         r12 = _closure1_slot0;
  1185976:                         r2 = _closure0_slot36;
  1185977:                         r7 = r2.i18n;
  1185978:                         r6 = r7.t;
  1185979:                         r2 = 'settings.checkpoint.mode';
  1185980:                         r10 = r6.bind(r7)(r2);
  1185981:                         r11 = function() { // Environment: r1
  1185982:                             r1 = _closure0_slot26;
  1185983:                             r2 = r1.setCheckpointMode;
  1185984:                             r1 = _closure1_slot5;
  1185985:                             r0 = undefined;
  1185986:                             r1 = r2.bind(r0)(r1, r0);
  1185987:                             return r1;
  1185988:                         };
  1185989:                         r14 = undefined;
  1185990:                         r13 = r4;
  1185991:                         r1 = r15[r5](r14, r13, r12, r11, r10);
  1185992:                         return r0;
  1185993:                     };
  1185994:                     r26[4] = r36;
  1185995:                     r26[5] = r11;
  1185996:                     r26[6] = r10;
  1185997:                     r26[7] = r9;
  1185998:                     r26[9] = r8;
  1185999:                     r26 = r33.bind(r3)(r35, r26);
  1186000:                     r23[2] = r26;
  1186001:                     r33 = r25.jsx;
  1186002:                     r25 = _closure0_slot28;
  1186003:                     r26 = r25.CalloutBox;
  1186004:                     r25 = {'icon': 'cloud-upload', 'text': null, 'style': null};
  1186005:                     r36 = r34.i18n;
  1186006:                     r35 = r36.t;
  1186007:                     r34 = 'settings.checkpoint.backupCallout';
  1186008:                     r34 = r35.bind(r36)(r34);
  1186009:                     r25[1] = r34;
  1186010:                     r34 = {'marginHorizontal': 20, 'marginBottom': 15};
  1186011:                     r25[2] = r34;
  1186012:                     r25 = r33.bind(r3)(r26, r25);
  1186013:                     r23[3] = r25;
  1186014:                     r1[0] = r23;
  1186015:                     r1 = r4.bind(r3)(r2, r1);
  1186016:                     return r1;
  1186017: case 10710:
  1186018:                     r34 = _closure0_slot42;
  1186019:                     r4 = r34.jsxs;
  1186020:                     r2 = r34.Fragment;
~~~

### Timestamp format and NTP settings — pseudo-source 1,186,170–1,186,243

~~~text
  1186170:                     r25 = function() { // Environment: r12
  1186171:                         r1 = _closure0_slot42;
  1186172:                         r3 = r1.jsx;
  1186173:                         r2 = _closure0_slot47;
  1186174:                         r1 = {'title': null, 'subtitle': null, 'values': null, 'value': null, 'setValue': null, 'accentColor': null, 'navigation': null, 'subscription': null, 'isInStudy': null};
  1186175:                         r5 = _closure0_slot36;
  1186176:                         r8 = r5.i18n;
  1186177:                         r7 = r8.t;
  1186178:                         r6 = 'settings.timestamps.timestampFormat';
  1186179:                         r6 = r7.bind(r8)(r6);
  1186180:                         r1[0] = r6;
  1186181:                         r7 = r5.i18n;
  1186182:                         r6 = r7.t;
  1186183:                         r5 = 'settings.timestamps.timestampFormatSubtitle';
  1186184:                         r5 = r6.bind(r7)(r5);
  1186185:                         r1[1] = r5;
  1186186:                         r5 = ['UTC', 'Local'];
  1186187:                         r1[2] = r5;
  1186188:                         r6 = _closure1_slot9;
  1186189:                         r5 = {'UTC': 'UTC', 'Local': 'Local'};
  1186190:                         r5 = r5[r6];
  1186191:                         r1[3] = r5;
  1186192:                         r5 = function(a0) { // Original name: setValue, environment: r4
  1186193:                             r1 = _closure0_slot26;
  1186194:                             r3 = r1.setHumanReadableTimestampsFormat;
  1186195:                             r2 = _closure1_slot5;
  1186196:                             r4 = {'UTC': 'UTC', 'Local': 'Local'};
  1186197:                             r1 = a0;
  1186198:                             r1 = r4[r1];
  1186199:                             r0 = undefined;
  1186200:                             r1 = r3.bind(r0)(r2, r1);
  1186201:                             return r0;
  1186202:                         };
  1186203:                         r1[4] = r5;
  1186204:                         r5 = _closure1_slot6;
  1186205:                         r1[5] = r5;
  1186206:                         r5 = _closure1_slot0;
  1186207:                         r1[6] = r5;
  1186208:                         r5 = _closure1_slot8;
  1186209:                         r1[7] = r5;
  1186210:                         r4 = _closure1_slot1;
  1186211:                         r1[8] = r4;
  1186212:                         r0 = undefined;
  1186213:                         r1 = r3.bind(r0)(r2, r1);
  1186214:                         return r1;
  1186215:                     };
  1186216:                     r25 = r26.bind(r3)(r28, r25);
  1186217:                     r23[1] = r25;
  1186218:                     r1[0] = r23;
  1186219:                     r1 = r4.bind(r3)(r2, r1);
  1186220:                     return r1;
  1186221: case 11148:
  1186222:                     r1 = _closure0_slot42;
  1186223:                     r4 = r1.jsx;
  1186224:                     r2 = _closure0_slot103;
  1186225:                     r1 = {'ntp': null, 'setNtp': null, 'accentColor': null, 'isInStudy': null, 'navigation': null, 'state': null};
  1186226:                     r1[0] = r21;
  1186227:                     r21 = function(a0) { // Original name: setNtp, environment: r12
  1186228:                         r1 = _closure0_slot26;
  1186229:                         r3 = r1.setNtp;
  1186230:                         r2 = _closure1_slot5;
  1186231:                         r0 = undefined;
  1186232:                         r1 = a0;
  1186233:                         r1 = r3.bind(r0)(r2, r1);
  1186234:                         return r1;
  1186235:                     };
  1186236:                     r1[1] = r21;
  1186237:                     r1[2] = r11;
  1186238:                     r1[3] = r8;
  1186239:                     r1[4] = r10;
  1186240:                     r1[5] = r15;
  1186241:                     r1 = r4.bind(r3)(r2, r1);
  1186242:                     return r1;
  1186243: case 11204:
~~~

### Recording start/stop coordinator and capture-option construction — pseudo-source 1,440,000–1,443,500

~~~text
  1440000: case 362: // try_end0 // catch_target0
  1440001:                             CatchBlockStart(arg_register=5);
  1440002:                             r4 = _closure1_slot6;
  1440003:                             if(r4) { _fun30362_ip = 392; continue _fun30362 }
  1440004: case 371:
  1440005:                             r4 = true;
  1440006:                             _closure1_slot6 = r4;
  1440007:                             r4 = _closure0_slot4;
  1440008:                             r3 = r4.captureException;
  1440009:                             r3 = r3.bind(r4)(r5);
  1440010: case 392:
  1440011:                             r2 = _closure1_slot0;
  1440012:                             r2 = r2.skip;
  1440013:                             if(r2) { _fun30362_ip = 407; continue _fun30362 }
  1440014: case 405:
  1440015:                             return r1;
  1440016: case 407:
  1440017:                             return r0;
  1440018:                         }
  1440019:                     };
  1440020:                     return r6;
  1440021: case 445:
  1440022:                     r6 = function(a0) {
  1440023:                         r0 = a0;
  1440024:                         return r0;
  1440025:                     };
  1440026:                     return r6;
  1440027: case 452:
  1440028:                     r1 = undefined;
  1440029:                     r6 = function(a0) {
  1440030:                         r0 = a0;
  1440031:                         return r0;
  1440032:                     };
  1440033:                     return r6;
  1440034:                 }
  1440035:             };
  1440036:             var _closure0_slot130 = r7;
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
  1440211:             var _closure0_slot145 = r7;
  1440212:             r7 = async function(a0, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13) { // Original name: toggleRecording, environment: r6
  1440213:                 r0 = undefined;
  1440214:                 r2 = undefined;
  1440215:                 r2 = arguments;
  1440216:                 r4 = r2;
  1440217:                 r3 = makeAsyncIterator;
  1440218:                 r2 = function* (a0, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13) { // Original name: ?anon_0_toggleRecording, environment: r2
  1440219:                     r2 = a0;
  1440220:                     var _closure1_slot0 = r2;
  1440221:                     r2 = a1;
  1440222:                     var _closure1_slot1 = r2;
  1440223:                     r2 = a2;
  1440224:                     var _closure1_slot2 = r2;
  1440225:                     r2 = a3;
  1440226:                     var _closure1_slot3 = r2;
  1440227:                     r2 = a4;
  1440228:                     var _closure1_slot4 = r2;
  1440229:                     r2 = a5;
  1440230:                     var _closure1_slot5 = r2;
  1440231:                     r2 = a6;
  1440232:                     var _closure1_slot6 = r2;
  1440233:                     r2 = a7;
  1440234:                     var _closure1_slot7 = r2;
  1440235:                     r2 = a8;
  1440236:                     var _closure1_slot8 = r2;
  1440237:                     r2 = a9;
  1440238:                     var _closure1_slot9 = r2;
  1440239:                     r2 = a10;
  1440240:                     var _closure1_slot10 = r2;
  1440241:                     r2 = a11;
  1440242:                     var _closure1_slot11 = r2;
  1440243:                     r2 = a12;
  1440244:                     var _closure1_slot12 = r2;
  1440245:                     r2 = a13;
  1440246:                     var _closure1_slot13 = r2;
  1440247:                     r0 = 0;
  1440248:                     var _closure1_slot14 = r0;
  1440249:                     r1 = function* (a0, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13) { // Original name: ?anon_0_toggleRecording, environment: r1
  1440250:                         _fun35906: for(var _fun35906_ip = 0; ; ) switch(_fun35906_ip) {
  1440251: case 0:
  1440252:                             r0 = _closure1_slot14;
  1440253:                             r2 = r0;
  1440254:                             r4 = 2;
  1440255:                             if(!(r0 !== r4)) { _fun35906_ip = 294; continue _fun35906 }
  1440256: case 20:
  1440257:                             r0 = a1;
  1440258:                             r3 = a0;
  1440259:                             r5 = r2;
  1440260:                             r6 = 3;
  1440261:                             if(!(r5 !== r6)) { _fun35906_ip = 261; continue _fun35906 }
  1440262: case 39: // try_start_0
  1440263:                             r2 = r4;
  1440264:                             _closure1_slot14 = r4;
  1440265:                             r5 = 1;
  1440266:                             if(!(r3 !== r5)) { _fun35906_ip = 241; continue _fun35906 }
  1440267: case 56:
  1440268:                             if(!(r3 !== r4)) { _fun35906_ip = 222; continue _fun35906 }
  1440269: case 63:
  1440270:                             r14 = _closure1_slot0;
  1440271:                             r13 = _closure1_slot1;
  1440272:                             r12 = _closure1_slot2;
  1440273:                             r11 = _closure1_slot3;
  1440274:                             r10 = _closure1_slot4;
  1440275:                             r9 = _closure1_slot5;
  1440276:                             r20 = _closure1_slot6;
  1440277:                             r19 = _closure1_slot7;
  1440278:                             r18 = _closure1_slot8;
  1440279:                             r17 = _closure1_slot9;
  1440280:                             r8 = _closure1_slot10;
  1440281:                             r16 = _closure1_slot11;
  1440282:                             r22 = _closure1_slot12;
  1440283:                             r15 = _closure1_slot13;
  1440284:                             r21 = false;
  1440285:                             r7 = undefined;
  1440286:                             r21 = r22.bind(r7)(r21);
  1440287:                             if(r14) { _fun35906_ip = 179; continue _fun35906 }
  1440288: case 134:
  1440289:                             r14 = _closure0_slot148;
  1440290:                             r34 = undefined;
  1440291:                             r33 = r13;
  1440292:                             r32 = r12;
  1440293:                             r31 = r11;
  1440294:                             r30 = r20;
  1440295:                             r29 = r19;
  1440296:                             r28 = r18;
  1440297:                             r27 = r17;
  1440298:                             r26 = r8;
  1440299:                             r25 = r16;
  1440300:                             r24 = r9;
  1440301:                             r23 = r15;
  1440302:                             r14 = r35[r14](r34, r33, r32, r31, r30, r29, r28, r27, r26, r25, r24, r23);
  1440303:                             _fun35906_ip = 207; continue _fun35906;
  1440304: case 179:
  1440305:                             r5 = _closure0_slot155;
  1440306:                             r34 = undefined;
  1440307:                             r33 = r13;
  1440308:                             r32 = r12;
  1440309:                             r31 = r11;
  1440310:                             r30 = r10;
  1440311:                             r29 = r9;
  1440312:                             r28 = r8;
  1440313:                             r5 = r35[r5](r34, r33, r32, r31, r30, r29, r28);
  1440314: case 207:
  1440315:                             r2 = r6;
  1440316:                             _closure1_slot14 = r6;
  1440317: case 214: // try_end0
  1440318:                             r5 = {'value': undefined, 'done': true};
  1440319:                             return r5;
  1440320: case 222: // try_start_1
  1440321:                             r2 = r6;
  1440322:                             _closure1_slot14 = r6;
  1440323: case 229: // try_end1
  1440324:                             r5 = {'value': null, 'done': true};
  1440325:                             r5[0] = r0;
  1440326:                             return r5;
  1440327: case 241: // try_start_2
  1440328:                             r2 = r6;
  1440329:                             _closure1_slot14 = r6;
  1440330:                             throw r0;
  1440331: case 250: // try_end2 // catch_target0 // catch_target1 // catch_target2
  1440332:                             CatchBlockStart(arg_register=5);
  1440333:                             r2 = r6;
  1440334:                             _closure1_slot14 = r6;
  1440335:                             throw r5;
  1440336: case 261:
  1440337:                             r5 = 1;
  1440338:                             if(!(r3 !== r5)) { _fun35906_ip = 292; continue _fun35906 }
  1440339: case 268:
  1440340:                             if(!(r3 !== r4)) { _fun35906_ip = 280; continue _fun35906 }
  1440341: case 272:
  1440342:                             r3 = {'value': undefined, 'done': true};
  1440343:                             return r3;
  1440344: case 280:
  1440345:                             r3 = {'value': null, 'done': true};
  1440346:                             r3[0] = r0;
  1440347:                             return r3;
  1440348: case 292:
  1440349:                             throw r0;
  1440350: case 294:
  1440351:                             r0 = 3;
  1440352:                             r2 = r0;
  1440353:                             _closure1_slot14 = r0;
  1440354:                             r33 = 'Generator functions may not be called on executing generators';
  1440355:                             r0 = throwTypeError(r34);
  1440356:                         }
  1440357:                     };
  1440358:                     return r1;
  1440359:                 };
  1440360:                 r1 = this;
  1440361:                 r2 = r3.bind(r0)(r2, r1, r4);
  1440362:                 return r2;
  1440363:             };
  1440364:             var _closure0_slot146 = r7;
  1440365:             r7 = async function() { // Original name: toggleRecordingStart, environment: r6
  1440366:                 r0 = undefined;
  1440367:                 r2 = undefined;
  1440368:                 r2 = arguments;
  1440369:                 r4 = r2;
  1440370:                 r3 = makeAsyncIterator;
  1440371:                 r2 = function* () { // Original name: ?anon_0_toggleRecordingStart, environment: r2
  1440372:                     r0 = 0;
  1440373:                     r3 = 0;
  1440374:                     r2 = copyRestArgs(r4);
  1440375:                     var _closure1_slot0 = r2;
  1440376:                     var _closure1_slot5 = r0;
  1440377:                     var _closure1_slot6 = r0;
  1440378:                     var _closure1_slot4 = r0;
  1440379:                     r1 = function* () { // Original name: ?anon_0_toggleRecordingStart, environment: r1
  1440380:                         _fun35907: for(var _fun35907_ip = 0; ; ) switch(_fun35907_ip) {
  1440381: case 0:
  1440382:                             r0 = _closure1_slot6;
  1440383:                             r2 = r0;
  1440384:                             r4 = 2;
  1440385:                             if(!(r0 !== r4)) { _fun35907_ip = 445; continue _fun35907 }
  1440386: case 20:
  1440387:                             r0 = arguments[1];
  1440388:                             r3 = arguments[0];
  1440389:                             r13 = r2;
  1440390:                             r7 = 3;
  1440391:                             r12 = 0;
  1440392:                             r5 = 1;
  1440393:                             r10 = true;
  1440394:                             r8 = false;
  1440395:                             if(!(r13 !== r7)) { _fun35907_ip = 415; continue _fun35907 }
  1440396: case 51: // try_start_0
  1440397:                             r2 = r4;
  1440398:                             _closure1_slot6 = r4;
  1440399:                             r13 = _closure1_slot5;
  1440400:                             if(!(r12 !== r13)) { _fun35907_ip = 303; continue _fun35907 }
  1440401: case 69:
  1440402:                             if(!(r5 !== r13)) { _fun35907_ip = 173; continue _fun35907 }
  1440403: case 73:
  1440404:                             if(!(r4 !== r13)) { _fun35907_ip = 152; continue _fun35907 }
  1440405: case 77:
  1440406:                             if(!(r3 !== r5)) { _fun35907_ip = 143; continue _fun35907 }
  1440407: case 81:
  1440408:                             if(!(r3 !== r4)) { _fun35907_ip = 112; continue _fun35907 }
  1440409: case 85:
  1440410:                             _closure1_slot4 = r12;
  1440411:                             r13 = _closure1_slot2;
  1440412:                             _env_r13_slot147 = r8;
  1440413:                             r2 = r7;
  1440414:                             _closure1_slot6 = r7;
  1440415: case 104: // try_end0
  1440416:                             r13 = {'value': undefined, 'done': true};
  1440417:                             return r13;
  1440418: case 112: // try_start_1
  1440419:                             _closure1_slot4 = r12;
  1440420:                             r13 = _closure1_slot2;
  1440421:                             _env_r13_slot147 = r8;
  1440422:                             r2 = r7;
  1440423:                             _closure1_slot6 = r7;
  1440424: case 131: // try_end1
  1440425:                             r13 = {'value': null, 'done': true};
  1440426:                             r13[0] = r0;
  1440427:                             return r13;
  1440428: case 143: // try_start_2
  1440429:                             r2 = r7;
  1440430:                             _closure1_slot6 = r7;
  1440431:                             throw r0;
  1440432: case 152:
  1440433:                             r14 = _closure1_slot2;
  1440434:                             r13 = _closure1_slot3;
  1440435:                             r6 = r13;
  1440436:                             _closure1_slot4 = r12;
  1440437:                             _env_r14_slot147 = r8;
  1440438:                             throw r13;
  1440439: case 173:
  1440440:                             if(!(r3 !== r5)) { _fun35907_ip = 294; continue _fun35907 }
  1440441: case 177:
  1440442:                             if(!(r3 !== r4)) { _fun35907_ip = 275; continue _fun35907 }
  1440443: case 181:
  1440444:                             r14 = _closure1_slot2;
  1440445:                             r13 = _env_r14_slot147;
  1440446:                             if(r13) { _fun35907_ip = 260; continue _fun35907 }
  1440447: case 192:
  1440448:                             _env_r14_slot147 = r10;
  1440449:                             r13 = _closure1_slot1;
  1440450:                             _closure1_slot4 = r5;
  1440451:                             r14 = _env_r14_slot149;
  1440452:                             r17 = _env_r13_slot0;
  1440453:                             r13 = new Array(0);
  1440454:                             r18 = r13;
  1440455:                             r16 = 0;
  1440456:                             r15 = arraySpread(r19, r18, r17);
  1440457:                             r18 = r14;
  1440458:                             r17 = r13;
  1440459:                             r16 = undefined;
  1440460:                             r14 = apply(r19, r18, r17);
  1440461:                             _closure1_slot5 = r7;
  1440462:                             r2 = r5;
  1440463:                             _closure1_slot6 = r5;
  1440464: case 248: // try_end2
  1440465:                             r13 = {'value': null, 'done': false};
  1440466:                             r13[0] = r14;
  1440467:                             return r13;
  1440468: case 260: // try_start_3
  1440469:                             r2 = r7;
  1440470:                             _closure1_slot6 = r7;
  1440471: case 267: // try_end3
  1440472:                             r13 = {'value': undefined, 'done': true};
  1440473:                             return r13;
  1440474: case 275: // try_start_4
  1440475:                             r2 = r7;
  1440476:                             _closure1_slot6 = r7;
  1440477: case 282: // try_end4
  1440478:                             r13 = {'value': null, 'done': true};
  1440479:                             r13[0] = r0;
  1440480:                             return r13;
  1440481: case 294: // try_start_5
  1440482:                             r2 = r7;
  1440483:                             _closure1_slot6 = r7;
  1440484:                             throw r0;
  1440485: case 303:
  1440486:                             if(!(r3 !== r5)) { _fun35907_ip = 371; continue _fun35907 }
  1440487: case 307:
  1440488:                             if(!(r3 !== r4)) { _fun35907_ip = 352; continue _fun35907 }
  1440489: case 311:
  1440490:                             var _closure1_slot2 = r11;
  1440491:                             var _closure1_slot1 = r14;
  1440492:                             r13 = _closure1_slot0;
  1440493:                             var _closure2_slot0 = r13;
  1440494:                             _closure1_slot5 = r5;
  1440495:                             r2 = r5;
  1440496:                             _closure1_slot6 = r5;
  1440497: case 344: // try_end5
  1440498:                             r13 = {'value': undefined, 'done': false};
  1440499:                             return r13;
  1440500: case 352: // try_start_6
  1440501:                             r2 = r7;
  1440502:                             _closure1_slot6 = r7;
  1440503: case 359: // try_end6
  1440504:                             r13 = {'value': null, 'done': true};
  1440505:                             r13[0] = r0;
  1440506:                             return r13;
  1440507: case 371: // try_start_7
  1440508:                             r2 = r7;
  1440509:                             _closure1_slot6 = r7;
  1440510:                             throw r0;
  1440511: case 380: // try_end7 // catch_target0 // catch_target1 // catch_target2 // catch_target3 // catch_target4 // catch_target5 // catch_target6 // catch_target7
  1440512:                             CatchBlockStart(arg_register=13);
  1440513:                             r6 = r13;
  1440514:                             var _closure1_slot3 = r13;
  1440515:                             r13 = _closure1_slot4;
  1440516:                             if(!(r12 !== r13)) { _fun35907_ip = 406; continue _fun35907 }
  1440517: case 397:
  1440518:                             _closure1_slot5 = r4;
  1440519:                             _fun35907_ip = 51; continue _fun35907;
  1440520: case 406:
  1440521:                             r2 = r7;
  1440522:                             _closure1_slot6 = r7;
  1440523:                             throw r6;
  1440524: case 415:
  1440525:                             if(!(r3 !== r5)) { _fun35907_ip = 443; continue _fun35907 }
  1440526: case 419:
  1440527:                             if(!(r3 !== r4)) { _fun35907_ip = 431; continue _fun35907 }
  1440528: case 423:
  1440529:                             r3 = {'value': undefined, 'done': true};
  1440530:                             return r3;
  1440531: case 431:
  1440532:                             r3 = {'value': null, 'done': true};
  1440533:                             r3[0] = r0;
  1440534:                             return r3;
  1440535: case 443:
  1440536:                             throw r0;
  1440537: case 445:
  1440538:                             r0 = 3;
  1440539:                             r2 = r0;
  1440540:                             _closure1_slot6 = r0;
  1440541:                             r18 = 'Generator functions may not be called on executing generators';
  1440542:                             r0 = throwTypeError(r19);
  1440543:                         }
  1440544:                     };
  1440545:                     r2 = r1.next;
  1440546:                     r2 = r2.bind(r1)();
  1440547:                     return r1;
  1440548:                 };
  1440549:                 r1 = this;
  1440550:                 r2 = r3.bind(r0)(r2, r1, r4);
  1440551:                 return r2;
  1440552:             };
  1440553:             var _closure0_slot148 = r7;
  1440554:             r7 = async function(a0, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10) { // Original name: runRecordingStart, environment: r6
  1440555:                 r0 = undefined;
  1440556:                 r1 = undefined;
  1440557:                 r1 = arguments;
  1440558:                 r4 = r1;
  1440559:                 r3 = makeAsyncIterator;
  1440560:                 r2 = function* (a0, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10) { // Original name: ?anon_2_runRecordingStart, environment: r1
  1440561:                     r2 = a0;
  1440562:                     var _closure1_slot0 = r2;
  1440563:                     r2 = a1;
  1440564:                     var _closure1_slot1 = r2;
  1440565:                     r2 = a2;
  1440566:                     var _closure1_slot2 = r2;
  1440567:                     r2 = a3;
  1440568:                     var _closure1_slot3 = r2;
  1440569:                     r2 = a4;
  1440570:                     var _closure1_slot4 = r2;
  1440571:                     r2 = a5;
  1440572:                     var _closure1_slot5 = r2;
  1440573:                     r2 = a6;
  1440574:                     var _closure1_slot6 = r2;
  1440575:                     r2 = a7;
  1440576:                     var _closure1_slot7 = r2;
  1440577:                     r2 = a8;
  1440578:                     var _closure1_slot8 = r2;
  1440579:                     r2 = a9;
  1440580:                     var _closure1_slot9 = r2;
  1440581:                     r2 = a10;
  1440582:                     var _closure1_slot10 = r2;
  1440583:                     r0 = 0;
  1440584:                     var _closure1_slot23 = r0;
  1440585:                     var _closure1_slot24 = r0;
  1440586:                     var _closure1_slot22 = r0;
  1440587:                     r1 = function* (a0, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10) { // Original name: ?anon_2_runRecordingStart, environment: r1
  1440588:                         _fun35908: for(var _fun35908_ip = 0; ; ) switch(_fun35908_ip) {
  1440589: case 0:
  1440590:                             r0 = _closure1_slot24;
  1440591:                             r2 = r0;
  1440592:                             r4 = 2;
  1440593:                             if(!(r0 !== r4)) { _fun35908_ip = 7009; continue _fun35908 }
  1440594: case 20:
  1440595:                             r0 = a1;
  1440596:                             r3 = a0;
  1440597:                             r58 = r2;
  1440598:                             r7 = 3;
  1440599:                             r57 = 4;
  1440600:                             r5 = 1;
  1440601:                             r56 = 0;
  1440602:                             r55 = undefined;
  1440603:                             r54 = 'logger.watchDisconnected';
  1440604:                             r53 = 'logger.watchDisconnectedMessage';
  1440605:                             r52 = 'logger.maxRecordingsReached';
  1440606:                             r51 = 'logger.maxRecordingsMessage';
  1440607:                             r50 = 'common.cancel';
  1440608:                             r49 = 'common.upgrade';
  1440609:                             r47 = 'Invalid Sensor Zoo configuration. Please reset your filter settings.';
  1440610:                             r46 = 'Sensor Zoo';
  1440611:                             r45 = null;
  1440612:                             r44 = 6;
  1440613:                             r43 = 5;
  1440614:                             r42 = global;
  1440615:                             r41 = 'location';
  1440616:                             r40 = true;
  1440617:                             r39 = 100;
  1440618:                             r38 = false;
  1440619:                             r37 = 60;
  1440620:                             r36 = 1000;
  1440621:                             r35 = 'Time of Day';
  1440622:                             r34 = 'Orientation';
  1440623:                             r33 = 'gameorientation';
  1440624:                             r32 = -1;
  1440625:                             r31 = 'geomagneticorientation';
  1440626:                             r30 = 'active';
  1440627:                             r29 = 'Always';
  1440628:                             r28 = 'Bluetooth';
  1440629:                             r27 = 'Location';
  1440630:                             r26 = 'accelerometer';
  1440631:                             r25 = 'logger.noSensorsEnabled';
  1440632:                             r24 = 'logger.noSensorsMessage';
  1440633:                             r23 = 'Microphone';
  1440634:                             r22 = 'logger.lowStorageSpace';
  1440635:                             r21 = 'logger.lowStorageMessage';
  1440636:                             r20 = 1000000000;
  1440637:                             r19 = 'logger.batteryLevelLow';
  1440638:                             r18 = 'logger.batteryLevelMessage';
  1440639:                             r17 = 0.2;
  1440640:                             r16 = 7;
  1440641:                             r15 = '/Camera.csv';
  1440642:                             r14 = '/';
  1440643:                             r13 = '';
  1440644:                             r12 = 8;
  1440645:                             r11 = '/Camera';
  1440646:                             r10 = 9;
  1440647:                             r9 = 'Snapshot';
  1440648:                             r8 = 'Images';
  1440649:                             if(!(r58 !== r7)) { _fun35908_ip = 6979; continue _fun35908 }
  1440650: case 233: // try_start_0
  1440651:                             r2 = r4;
  1440652:                             _closure1_slot24 = r4;
  1440653:                             r58 = _closure1_slot23;
  1440654:                             if(!(r56 !== r58)) { _fun35908_ip = 6179; continue _fun35908 }
  1440655: case 251:
  1440656:                             if(!(r5 !== r58)) { _fun35908_ip = 1930; continue _fun35908 }
  1440657: case 258:
  1440658:                             if(!(r4 !== r58)) { _fun35908_ip = 1533; continue _fun35908 }
  1440659: case 265:
  1440660:                             if(!(r7 !== r58)) { _fun35908_ip = 1513; continue _fun35908 }
  1440661: case 272:
  1440662:                             if(!(r57 !== r58)) { _fun35908_ip = 1493; continue _fun35908 }
  1440663: case 279:
  1440664:                             if(!(r43 !== r58)) { _fun35908_ip = 1426; continue _fun35908 }
  1440665: case 286:
  1440666:                             if(!(r44 !== r58)) { _fun35908_ip = 972; continue _fun35908 }
  1440667: case 293:
  1440668:                             if(!(r16 !== r58)) { _fun35908_ip = 691; continue _fun35908 }
  1440669: case 300:
  1440670:                             if(!(r12 !== r58)) { _fun35908_ip = 564; continue _fun35908 }
  1440671: case 307:
  1440672:                             if(!(r3 !== r5)) { _fun35908_ip = 555; continue _fun35908 }
  1440673: case 314:
  1440674:                             if(!(r3 !== r4)) { _fun35908_ip = 536; continue _fun35908 }
  1440675: case 321:
  1440676:                             r58 = _closure1_slot19;
  1440677:                             r59 = _closure1_slot20;
  1440678:                             _env_r59_slot137 = r40;
  1440679:                             r59 = _env_r59_slot38;
  1440680:                             r60 = r59.getCameraMode;
  1440681:                             r59 = _env_r58_slot1;
  1440682:                             r59 = r60.bind(r55)(r59);
  1440683:                             _env_r58_slot73 = r59;
  1440684:                             r58 = _env_r58_slot73;
  1440685:                             if(!(r58 !== r8)) { _fun35908_ip = 411; continue _fun35908 }
  1440686: case 364:
  1440687:                             r58 = _closure1_slot19;
  1440688:                             r59 = _env_r58_slot73;
  1440689:                             if(!(r59 !== r9)) { _fun35908_ip = 411; continue _fun35908 }
  1440690: case 376:
  1440691:                             r59 = _closure1_slot20;
  1440692:                             r60 = _env_r58_slot5;
  1440693:                             r60 = r60.bind(r55)();
  1440694:                             r60 = _env_r59_slot132;
  1440695:                             r59 = r60.push;
  1440696:                             r58 = _env_r58_slot6;
  1440697:                             r58 = r59.bind(r60)(r58);
  1440698:                             _fun35908_ip = 739; continue _fun35908;
  1440699: case 411:
  1440700:                             r58 = _closure1_slot19;
  1440701:                             _env_r58_slot74 = r38;
  1440702:                             r60 = _env_r58_slot10;
  1440703:                             r61 = r42.Date;
  1440704:                             r59 = r61.now;
  1440705:                             r59 = r59.bind(r61)();
  1440706:                             r60['value'] = r59;
  1440707:                             r58 = _env_r58_slot73;
  1440708:                             if(!(r58 !== r9)) { _fun35908_ip = 462; continue _fun35908 }
  1440709: case 452:
  1440710:                             r58 = _closure1_slot19;
  1440711:                             r60 = _env_r58_slot3;
  1440712:                             _fun35908_ip = 473; continue _fun35908;
  1440713: case 462:
  1440714:                             r59 = _closure1_slot19;
  1440715:                             r60 = _env_r59_slot4;
  1440716:                             r58 = r59;
  1440717: case 473:
  1440718:                             r59 = _closure1_slot20;
  1440719:                             _env_r58_slot75 = r60;
  1440720:                             r62 = r42.setInterval;
  1440721:                             r60 = _env_r58_slot72;
  1440722:                             r61 = r60.sampleFrequencyMs;
  1440723:                             r60 = async function() { // Environment: r58
  1440724:                                 r0 = undefined;
  1440725:                                 r1 = undefined;
  1440726:                                 r1 = arguments;
  1440727:                                 r4 = r1;
  1440728:                                 r3 = makeAsyncIterator;
  1440729:                                 r2 = function* () { // Original name: ?anon_0_, environment: r1
  1440730:                                     r0 = 0;
  1440731:                                     var _closure0_slot4 = r0;
  1440732:                                     var _closure0_slot5 = r0;
  1440733:                                     var _closure0_slot3 = r0;
  1440734:                                     r1 = function* () { // Original name: ?anon_0_, environment: r1
  1440735:                                         _fun39637: for(var _fun39637_ip = 0; ; ) switch(_fun39637_ip) {
  1440736: case 0:
  1440737:                                             r0 = _closure0_slot5;
  1440738:                                             r2 = r0;
  1440739:                                             r4 = 2;
  1440740:                                             if(!(r0 !== r4)) { _fun39637_ip = 527; continue _fun39637 }
  1440741: case 20:
  1440742:                                             r0 = arguments[1];
  1440743:                                             r3 = arguments[0];
  1440744:                                             r16 = r2;
  1440745:                                             r7 = 3;
  1440746:                                             r5 = 1;
  1440747:                                             r15 = 0;
  1440748:                                             r14 = true;
  1440749:                                             r13 = global;
  1440750:                                             r12 = undefined;
  1440751:                                             r10 = false;
  1440752:                                             r9 = 1000000;
  1440753:                                             r8 = null;
  1440754:                                             if(!(r16 !== r7)) { _fun39637_ip = 497; continue _fun39637 }
  1440755: case 63: // try_start_0
  1440756:                                             r2 = r4;
  1440757:                                             _closure0_slot5 = r4;
  1440758:                                             r16 = _closure0_slot4;
  1440759:                                             if(!(r15 !== r16)) { _fun39637_ip = 337; continue _fun39637 }
  1440760: case 81:
  1440761:                                             if(!(r5 !== r16)) { _fun39637_ip = 275; continue _fun39637 }
  1440762: case 88:
  1440763:                                             if(!(r3 !== r5)) { _fun39637_ip = 266; continue _fun39637 }
  1440764: case 95:
  1440765:                                             if(!(r3 !== r4)) { _fun39637_ip = 243; continue _fun39637 }
  1440766: case 102:
  1440767:                                             r16 = _closure0_slot0;
  1440768:                                             _env_r16_slot0 = r0;
  1440769:                                             r17 = _env_r16_slot0;
  1440770:                                             r18 = r17 == r8;
  1440771:                                             r16 = undefined;
  1440772:                                             if(r18) { _fun39637_ip = 129; continue _fun39637 }
  1440773: case 123:
  1440774:                                             r16 = r17.base64;
  1440775: case 129:
  1440776:                                             if(!(r16 != r8)) { _fun39637_ip = 237; continue _fun39637 }
  1440777: case 133:
  1440778:                                             r18 = _closure0_slot0;
  1440779:                                             r16 = _closure0_slot1;
  1440780:                                             r17 = {'image': null, 'imageFormat': 'jpg'};
  1440781:                                             r19 = _env_r18_slot0;
  1440782:                                             r19 = r19.base64;
  1440783:                                             r17[0] = r19;
  1440784:                                             _env_r18_slot1 = r17;
  1440785:                                             r18 = _env_r16_slot15;
  1440786:                                             r17 = r18.recordNewData;
  1440787:                                             if(!(r17 != r8)) { _fun39637_ip = 237; continue _fun39637 }
  1440788: case 187:
  1440789:                                             r19 = _closure0_slot0;
  1440790:                                             r16 = {'name': 'camera', 'time': null, 'values': null};
  1440791:                                             r21 = r13.Date;
  1440792:                                             r20 = r21.now;
  1440793:                                             r20 = r20.bind(r21)();
  1440794:                                             r20 = r20 * r9;
  1440795:                                             r16[1] = r20;
  1440796:                                             r19 = _env_r19_slot1;
  1440797:                                             r16[2] = r19;
  1440798:                                             r16 = r17.bind(r18)(r16);
  1440799: case 237:
  1440800:                                             _closure0_slot3 = r15;
  1440801:                                             _fun39637_ip = 314; continue _fun39637;
  1440802: case 243:
  1440803:                                             _closure0_slot3 = r15;
  1440804:                                             r2 = r7;
  1440805:                                             _closure0_slot5 = r7;
  1440806: case 254: // try_end0
  1440807:                                             r16 = {'value': null, 'done': true};
  1440808:                                             r16[0] = r0;
  1440809:                                             return r16;
  1440810: case 266: // try_start_1
  1440811:                                             r2 = r7;
  1440812:                                             _closure0_slot5 = r7;
  1440813:                                             throw r0;
  1440814: case 275:
  1440815:                                             r16 = _closure0_slot0;
  1440816:                                             r17 = _closure0_slot2;
  1440817:                                             r6 = r17;
  1440818:                                             _closure0_slot3 = r15;
  1440819:                                             _env_r16_slot2 = r17;
  1440820:                                             r18 = r13.console;
  1440821:                                             r17 = r18.log;
  1440822:                                             r16 = _env_r16_slot2;
  1440823:                                             r16 = r17.bind(r18)(r16);
  1440824: case 314:
  1440825:                                             r16 = _closure0_slot1;
  1440826:                                             _env_r16_slot74 = r10;
  1440827:                                             r2 = r7;
  1440828:                                             _closure0_slot5 = r7;
  1440829: case 329: // try_end1
  1440830:                                             r16 = {'value': undefined, 'done': true};
  1440831:                                             return r16;
  1440832: case 337: // try_start_2
  1440833:                                             var _closure0_slot1 = r11;
  1440834:                                             var _closure0_slot0 = r16;
  1440835:                                             var _closure1_slot0 = r12;
  1440836:                                             var _closure1_slot1 = r12;
  1440837:                                             r16 = _env_r11_slot74;
  1440838:                                             if(r16) { _fun39637_ip = 447; continue _fun39637 }
  1440839: case 366:
  1440840:                                             r16 = _closure1_slot59;
  1440841:                                             r16 = r16.isPaused;
  1440842:                                             if(r16) { _fun39637_ip = 447; continue _fun39637 }
  1440843: case 383:
  1440844:                                             _env_r11_slot74 = r14;
  1440845:                                             r17 = _env_r11_slot10;
  1440846:                                             r18 = r13.Date;
  1440847:                                             r16 = r18.now;
  1440848:                                             r16 = r16.bind(r18)();
  1440849:                                             r17['value'] = r16;
  1440850:                                             _closure0_slot3 = r5;
  1440851:                                             r16 = _env_r11_slot75;
  1440852:                                             r17 = r16.bind(r12)();
  1440853:                                             _closure0_slot4 = r4;
  1440854:                                             r2 = r5;
  1440855:                                             _closure0_slot5 = r5;
  1440856: case 435: // try_end2
  1440857:                                             r16 = {'value': null, 'done': false};
  1440858:                                             r16[0] = r17;
  1440859:                                             return r16;
  1440860: case 447: // try_start_3
  1440861:                                             r2 = r7;
  1440862:                                             _closure0_slot5 = r7;
  1440863: case 454: // try_end3
  1440864:                                             r16 = {'value': undefined, 'done': true};
  1440865:                                             return r16;
  1440866: case 462: // catch_target0 // catch_target1 // catch_target2 // catch_target3
  1440867:                                             CatchBlockStart(arg_register=16);
  1440868:                                             r6 = r16;
  1440869:                                             var _closure0_slot2 = r16;
  1440870:                                             r16 = _closure0_slot3;
  1440871:                                             if(!(r15 !== r16)) { _fun39637_ip = 488; continue _fun39637 }
  1440872: case 479:
  1440873:                                             _closure0_slot4 = r5;
  1440874:                                             _fun39637_ip = 63; continue _fun39637;
  1440875: case 488:
  1440876:                                             r2 = r7;
  1440877:                                             _closure0_slot5 = r7;
  1440878:                                             throw r6;
  1440879: case 497:
  1440880:                                             if(!(r3 !== r5)) { _fun39637_ip = 525; continue _fun39637 }
  1440881: case 501:
  1440882:                                             if(!(r3 !== r4)) { _fun39637_ip = 513; continue _fun39637 }
  1440883: case 505:
  1440884:                                             r3 = {'value': undefined, 'done': true};
  1440885:                                             return r3;
  1440886: case 513:
  1440887:                                             r3 = {'value': null, 'done': true};
  1440888:                                             r3[0] = r0;
  1440889:                                             return r3;
  1440890: case 525:
  1440891:                                             throw r0;
  1440892: case 527:
  1440893:                                             r0 = 3;
  1440894:                                             r2 = r0;
  1440895:                                             _closure0_slot5 = r0;
  1440896:                                             r22 = 'Generator functions may not be called on executing generators';
  1440897:                                             r0 = throwTypeError(r23);
  1440898:                                         }
  1440899:                                     };
  1440900:                                     return r1;
  1440901:                                 };
  1440902:                                 r1 = this;
  1440903:                                 r1 = r3.bind(r0)(r2, r1, r4);
  1440904:                                 return r1;
  1440905:                             };
  1440906:                             r60 = r62.bind(r55)(r60, r61);
  1440907:                             _env_r58_slot76 = r60;
  1440908:                             r60 = _env_r59_slot132;
  1440909:                             r59 = r60.push;
  1440910:                             r58 = function() { // Environment: r58
  1440911:                                 r1 = global;
  1440912:                                 r2 = r1.clearInterval;
  1440913:                                 r1 = _env_r1_slot76;
  1440914:                                 r0 = undefined;
  1440915:                                 r1 = r2.bind(r0)(r1);
  1440916:                                 return r1;
  1440917:                             };
  1440918:                             r58 = r59.bind(r60)(r58);
  1440919:                             _fun35908_ip = 739; continue _fun35908;
  1440920: case 536:
  1440921:                             r2 = r7;
  1440922:                             _closure1_slot24 = r7;
  1440923: case 543: // try_end0
  1440924:                             r58 = {'value': null, 'done': true};
  1440925:                             r58[0] = r0;
  1440926:                             return r58;
  1440927: case 555: // try_start_1
  1440928:                             r2 = r7;
  1440929:                             _closure1_slot24 = r7;
  1440930:                             throw r0;
  1440931: case 564:
  1440932:                             if(!(r3 !== r5)) { _fun35908_ip = 682; continue _fun35908 }
  1440933: case 568:
  1440934:                             if(!(r3 !== r4)) { _fun35908_ip = 663; continue _fun35908 }
  1440935: case 572:
  1440936:                             r58 = _closure1_slot20;
  1440937:                             r59 = _env_r58_slot19;
  1440938:                             r59 = r59.default;
  1440939:                             r60 = r59.fs;
  1440940:                             r59 = r60.mkdir;
  1440941:                             r110 = _env_r58_slot71;
  1440942:                             r58 = _env_r58_slot15;
  1440943:                             r108 = r58.curFileDir;
  1440944:                             r58 = r42.HermesInternal;
  1440945:                             r58 = r58.concat;
  1440946:                             r111 = r13;
  1440947:                             r109 = r14;
  1440948:                             r107 = r11;
  1440949:                             r58 = r112[r58](r111, r110, r109, r108, r107);
  1440950:                             r59 = r59.bind(r60)(r58);
  1440951:                             _closure1_slot23 = r10;
  1440952:                             r2 = r5;
  1440953:                             _closure1_slot24 = r5;
  1440954: case 651: // try_end1
  1440955:                             r58 = {'value': null, 'done': false};
  1440956:                             r58[0] = r59;
  1440957:                             return r58;
  1440958: case 663: // try_start_2
  1440959:                             r2 = r7;
  1440960:                             _closure1_slot24 = r7;
  1440961: case 670: // try_end2
  1440962:                             r58 = {'value': null, 'done': true};
  1440963:                             r58[0] = r0;
  1440964:                             return r58;
  1440965: case 682: // try_start_3
  1440966:                             r2 = r7;
  1440967:                             _closure1_slot24 = r7;
  1440968:                             throw r0;
  1440969: case 691:
  1440970:                             if(!(r3 !== r5)) { _fun35908_ip = 963; continue _fun35908 }
  1440971: case 698:
  1440972:                             if(!(r3 !== r4)) { _fun35908_ip = 944; continue _fun35908 }
  1440973: case 705:
  1440974:                             r58 = _closure1_slot19;
  1440975:                             r61 = _env_r58_slot24;
  1440976:                             r60 = r61.find;
  1440977:                             r59 = function(a0) {
  1440978:                                 r1 = a0;
  1440979:                                 r2 = r1.name;
  1440980:                                 r1 = 'Camera';
  1440981:                                 r0 = r2 === r1;
  1440982:                                 return r0;
  1440983:                             };
  1440984:                             r59 = r60.bind(r61)(r59);
  1440985:                             _env_r58_slot72 = r59;
  1440986:                             r58 = _env_r58_slot72;
  1440987:                             if(r58) { _fun35908_ip = 853; continue _fun35908 }
  1440988: case 739:
  1440989:                             r59 = _closure1_slot19;
  1440990:                             r58 = _closure1_slot20;
  1440991:                             r60 = _env_r58_slot158;
  1440992:                             r59 = _env_r59_slot1;
  1440993:                             r59 = r60.bind(r56)(r40, r59);
  1440994:                             r58 = _env_r58_slot67;
  1440995:                             r58 = r58.isRecording;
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
  1441007:                             r60 = _closure1_slot19;
  1441008:                             r59 = _env_r60_slot2;
  1441009:                             r58 = {'recordingData': null};
  1441010:                             r60 = _env_r60_slot71;
  1441011:                             r58[0] = r60;
  1441012:                             r58 = r59.bind(r55)(r58);
  1441013:                             r2 = r7;
  1441014:                             _closure1_slot24 = r7;
  1441015: case 845: // try_end3
  1441016:                             r58 = {'value': undefined, 'done': true};
  1441017:                             return r58;
  1441018: case 853: // try_start_4
  1441019:                             r58 = _closure1_slot20;
  1441020:                             r59 = _env_r58_slot19;
  1441021:                             r59 = r59.default;
  1441022:                             r60 = r59.fs;
  1441023:                             r59 = r60.unlink;
  1441024:                             r110 = _env_r58_slot71;
  1441025:                             r58 = _env_r58_slot15;
  1441026:                             r108 = r58.curFileDir;
  1441027:                             r58 = r42.HermesInternal;
  1441028:                             r58 = r58.concat;
  1441029:                             r111 = r13;
  1441030:                             r109 = r14;
  1441031:                             r107 = r15;
  1441032:                             r58 = r112[r58](r111, r110, r109, r108, r107);
  1441033:                             r59 = r59.bind(r60)(r58);
  1441034:                             _closure1_slot23 = r12;
  1441035:                             r2 = r5;
  1441036:                             _closure1_slot24 = r5;
  1441037: case 932: // try_end4
  1441038:                             r58 = {'value': null, 'done': false};
  1441039:                             r58[0] = r59;
  1441040:                             return r58;
  1441041: case 944: // try_start_5
  1441042:                             r2 = r7;
  1441043:                             _closure1_slot24 = r7;
  1441044: case 951: // try_end5
  1441045:                             r58 = {'value': null, 'done': true};
  1441046:                             r58[0] = r0;
  1441047:                             return r58;
  1441048: case 963: // try_start_6
  1441049:                             r2 = r7;
  1441050:                             _closure1_slot24 = r7;
  1441051:                             throw r0;
  1441052: case 972:
  1441053:                             if(!(r3 !== r5)) { _fun35908_ip = 1417; continue _fun35908 }
  1441054: case 979:
  1441055:                             if(!(r3 !== r4)) { _fun35908_ip = 1398; continue _fun35908 }
  1441056: case 986:
  1441057:                             r59 = _closure1_slot19;
  1441058:                             r58 = _closure1_slot20;
  1441059:                             _env_r59_slot71 = r0;
  1441060:                             r60 = _env_r58_slot134;
  1441061:                             if(!(r60 != r45)) { _fun35908_ip = 1130; continue _fun35908 }
  1441062: case 1009:
  1441063:                             r61 = _closure1_slot19;
  1441064:                             r62 = _closure1_slot20;
  1441065:                             r59 = r60.start;
  1441066:                             r58 = {'userId': null, 'deviceId': null, 'enabledSensors': null, 'standardisation': null, 'start': null, 'name': null, 'studyId': null};
  1441067:                             r63 = _env_r61_slot38;
  1441068:                             r58[0] = r63;
  1441069:                             r63 = _env_r62_slot38;
  1441070:                             r64 = r63.getUniqueDeviceId;
  1441071:                             r63 = _env_r61_slot1;
  1441072:                             r63 = r64.bind(r55)(r63);
  1441073:                             r58[1] = r63;
  1441074:                             r63 = _env_r61_slot24;
  1441075:                             r58[2] = r63;
  1441076:                             r63 = _env_r61_slot40;
  1441077:                             r58[3] = r63;
  1441078:                             r63 = _env_r62_slot15;
  1441079:                             r63 = r63.start;
  1441080:                             r58[4] = r63;
  1441081:                             r62 = _env_r62_slot15;
  1441082:                             r62 = r62.curFileDir;
  1441083:                             r58[5] = r62;
  1441084:                             r62 = _env_r61_slot17;
  1441085:                             r63 = r62 == r45;
  1441086:                             r61 = undefined;
  1441087:                             if(r63) { _fun35908_ip = 1121; continue _fun35908 }
  1441088: case 1115:
  1441089:                             r61 = r62.studyId;
  1441090: case 1121:
  1441091:                             r58[6] = r61;
  1441092:                             r58 = r59.bind(r60)(r58);
  1441093: case 1130:
  1441094:                             r58 = _closure1_slot19;
  1441095:                             r58 = _env_r58_slot70;
  1441096:                             if(!(r58 != r45)) { _fun35908_ip = 1176; continue _fun35908 }
  1441097: case 1142:
  1441098:                             r58 = _closure1_slot20;
  1441099:                             r58 = _env_r58_slot67;
  1441100:                             r58 = r58.isRecording;
  1441101:                             if(!r58) { _fun35908_ip = 1176; continue _fun35908 }
  1441102: case 1159:
  1441103:                             r58 = _closure1_slot19;
  1441104:                             r59 = _env_r58_slot70;
  1441105:                             r58 = r59.start;
  1441106:                             r58 = r58.bind(r59)();
  1441107: case 1176:
  1441108:                             r61 = _closure1_slot19;
  1441109:                             r58 = _env_r61_slot64;
  1441110:                             if(!r58) { _fun35908_ip = 1260; continue _fun35908 }
  1441111: case 1187:
  1441112:                             r64 = _closure1_slot20;
  1441113:                             r60 = _env_r64_slot141;
  1441114:                             r59 = r60.push;
  1441115:                             r58 = {'name': 'SensorZoo.json', 'content': null};
  1441116:                             r63 = r42.JSON;
  1441117:                             r62 = r63.stringify;
  1441118:                             r64 = _env_r64_slot38;
  1441119:                             r65 = r64.getAllFusionModes;
  1441120:                             r64 = _env_r61_slot1;
  1441121:                             r61 = _env_r61_slot61;
  1441122:                             r61 = r65.bind(r55)(r64, r40, r61);
  1441123:                             r61 = r62.bind(r63)(r61);
  1441124:                             r58[1] = r61;
  1441125:                             r58 = r59.bind(r60)(r58);
  1441126: case 1260:
  1441127:                             r58 = _closure1_slot19;
  1441128:                             r59 = _env_r58_slot17;
  1441129:                             r60 = r59 == r45;
  1441130:                             r58 = undefined;
  1441131:                             if(r60) { _fun35908_ip = 1297; continue _fun35908 }
  1441132: case 1277:
  1441133:                             r59 = r59.questionnaire;
  1441134:                             r60 = r59 == r45;
  1441135:                             r58 = undefined;
  1441136:                             if(r60) { _fun35908_ip = 1297; continue _fun35908 }
  1441137: case 1292:
  1441138:                             r58 = r59.length;
  1441139: case 1297:
  1441140:                             if(!(r58 > r56)) { _fun35908_ip = 1363; continue _fun35908 }
  1441141: case 1301:
  1441142:                             r61 = _closure1_slot19;
  1441143:                             r58 = _closure1_slot20;
  1441144:                             r60 = _env_r58_slot141;
  1441145:                             r59 = r60.push;
  1441146:                             r58 = {'name': 'StudyMetadata.json', 'content': null};
  1441147:                             r63 = r42.JSON;
  1441148:                             r62 = r63.stringify;
  1441149:                             r61 = _env_r61_slot17;
  1441150:                             r61 = r61.questionnaire;
  1441151:                             r61 = r62.bind(r63)(r61);
  1441152:                             r58[1] = r61;
  1441153:                             r58 = r59.bind(r60)(r58);
  1441154: case 1363:
  1441155:                             r58 = _closure1_slot20;
  1441156:                             r58 = _env_r58_slot150;
  1441157:                             r59 = r58.bind(r56)();
  1441158:                             _closure1_slot23 = r16;
  1441159:                             r2 = r5;
  1441160:                             _closure1_slot24 = r5;
  1441161: case 1386: // try_end6
  1441162:                             r58 = {'value': null, 'done': false};
  1441163:                             r58[0] = r59;
  1441164:                             return r58;
  1441165: case 1398: // try_start_7
  1441166:                             r2 = r7;
  1441167:                             _closure1_slot24 = r7;
  1441168: case 1405: // try_end7
  1441169:                             r58 = {'value': null, 'done': true};
  1441170:                             r58[0] = r0;
  1441171:                             return r58;
  1441172: case 1417: // try_start_8
  1441173:                             r2 = r7;
  1441174:                             _closure1_slot24 = r7;
  1441175:                             throw r0;
  1441176: case 1426:
  1441177:                             if(!(r3 !== r5)) { _fun35908_ip = 1484; continue _fun35908 }
  1441178: case 1430:
  1441179:                             if(!(r3 !== r4)) { _fun35908_ip = 1443; continue _fun35908 }
  1441180: case 1434:
  1441181:                             _closure1_slot22 = r5;
  1441182:                             _fun35908_ip = 5283; continue _fun35908;
  1441183: case 1443:
  1441184:                             _closure1_slot22 = r5;
  1441185:                             r58 = _closure1_slot17;
  1441186:                             r58.return();
  1441187:                             _closure1_slot22 = r56;
  1441188:                             r58 = _closure1_slot13;
  1441189:                             r58.return();
  1441190:                             r2 = r7;
  1441191:                             _closure1_slot24 = r7;
  1441192: case 1472: // try_end8
  1441193:                             r58 = {'value': null, 'done': true};
  1441194:                             r58[0] = r0;
  1441195:                             return r58;
  1441196: case 1484: // try_start_9
  1441197:                             r2 = r7;
  1441198:                             _closure1_slot24 = r7;
  1441199:                             throw r0;
  1441200: case 1493:
  1441201:                             r58 = _closure1_slot21;
  1441202:                             r6 = r58;
  1441203:                             _closure1_slot22 = r5;
  1441204:                             r59 = _closure1_slot17;
  1441205:                             r59.return();
  1441206:                             throw r58;
  1441207: case 1513:
  1441208:                             r58 = _closure1_slot21;
  1441209:                             r6 = r58;
  1441210:                             _closure1_slot22 = r56;
  1441211:                             r59 = _closure1_slot13;
  1441212:                             r59.return();
  1441213:                             throw r58;
  1441214: case 1533:
  1441215:                             if(!(r3 !== r5)) { _fun35908_ip = 1921; continue _fun35908 }
  1441216: case 1540:
  1441217:                             if(!(r3 !== r4)) { _fun35908_ip = 1902; continue _fun35908 }
  1441218: case 1547:
  1441219:                             var _closure1_slot11 = r0;
  1441220:                             r58 = r0;
  1441221:                             r60 = r58[Symbol.iterator];
  1441222:                             r58 = r60().next;
  1441223:                             _closure1_slot11 = r58;
  1441224:                             var _closure1_slot12 = r55;
  1441225:                             r59 = r60;
  1441226:                             r58 = r58().value;
  1441227:                             r62 = r59;
  1441228:                             r59 = r62 === r55;
  1441229:                             if(r59) { _fun35908_ip = 1586; continue _fun35908 }
  1441230: case 1582:
  1441231:                             _closure1_slot12 = r58;
  1441232: case 1586:
  1441233:                             r60 = _closure1_slot19;
  1441234:                             r58 = _closure1_slot12;
  1441235:                             _env_r60_slot12 = r58;
  1441236:                             _closure1_slot12 = r55;
  1441237:                             r58 = r62;
  1441238:                             if(r59) { _fun35908_ip = 1642; continue _fun35908 }
  1441239: case 1608:
  1441240:                             r61 = _closure1_slot11;
  1441241:                             r60 = r62;
  1441242:                             r62 = r61().value;
  1441243:                             r61 = r60 === r55;
  1441244:                             r59 = r61;
  1441245:                             r58 = r60;
  1441246:                             if(r61) { _fun35908_ip = 1642; continue _fun35908 }
  1441247: case 1632:
  1441248:                             _closure1_slot12 = r62;
  1441249:                             r59 = r61;
  1441250:                             r58 = r60;
  1441251: case 1642:
  1441252:                             r61 = _closure1_slot19;
  1441253:                             r60 = _closure1_slot12;
  1441254:                             _env_r61_slot13 = r60;
  1441255:                             if(r59) { _fun35908_ip = 1660; continue _fun35908 }
  1441256: case 1657:
  1441257:                             r58.return();
  1441258: case 1660:
  1441259:                             r58 = _closure1_slot19;
  1441260:                             r58 = _env_r58_slot12;
  1441261:                             if(!(r58 < r17)) { _fun35908_ip = 1796; continue _fun35908 }
  1441262: case 1675:
  1441263:                             r58 = _closure1_slot19;
  1441264:                             r58 = _env_r58_slot12;
  1441265:                             if(!(r58 >= r56)) { _fun35908_ip = 1796; continue _fun35908 }
  1441266: case 1687:
  1441267:                             r64 = _closure1_slot19;
  1441268:                             r58 = _env_r64_slot13;
  1441269:                             if(!(r58 !== r4)) { _fun35908_ip = 1796; continue _fun35908 }
  1441270: case 1699:
  1441271:                             r58 = _closure1_slot20;
  1441272:                             r59 = _env_r58_slot13;
  1441273:                             r61 = r59.Alert;
  1441274:                             r60 = r61.alert;
  1441275:                             r59 = _env_r58_slot29;
  1441276:                             r62 = r59.i18n;
  1441277:                             r59 = r62.t;
  1441278:                             r59 = r59.bind(r62)(r19);
  1441279:                             r58 = _env_r58_slot29;
  1441280:                             r63 = r58.i18n;
  1441281:                             r62 = r63.t;
  1441282:                             r58 = {'level': null};
  1441283:                             r66 = r42.Math;
  1441284:                             r65 = r66.round;
  1441285:                             r64 = _env_r64_slot12;
  1441286:                             r64 = r64 * r39;
  1441287:                             r64 = r65.bind(r66)(r64);
  1441288:                             r58[0] = r64;
  1441289:                             r58 = r62.bind(r63)(r18, r58);
  1441290:                             r58 = r60.bind(r61)(r59, r58);
  1441291: case 1796:
  1441292:                             r58 = _closure1_slot19;
  1441293:                             r59 = _closure1_slot20;
  1441294:                             r59 = _env_r59_slot8;
  1441295:                             r59 = r59.Paths;
  1441296:                             r59 = r59.availableDiskSpace;
  1441297:                             _env_r58_slot14 = r59;
  1441298:                             r58 = _env_r58_slot14;
  1441299:                             if(!(r58 < r20)) { _fun35908_ip = 2039; continue _fun35908 }
  1441300: case 1835:
  1441301:                             r58 = _closure1_slot20;
  1441302:                             r59 = _env_r58_slot13;
  1441303:                             r61 = r59.Alert;
  1441304:                             r60 = r61.alert;
  1441305:                             r59 = _env_r58_slot29;
  1441306:                             r62 = r59.i18n;
  1441307:                             r59 = r62.t;
  1441308:                             r59 = r59.bind(r62)(r22);
  1441309:                             r58 = _env_r58_slot29;
  1441310:                             r62 = r58.i18n;
  1441311:                             r58 = r62.t;
  1441312:                             r58 = r58.bind(r62)(r21);
  1441313:                             r58 = r60.bind(r61)(r59, r58);
  1441314:                             _fun35908_ip = 2039; continue _fun35908;
  1441315: case 1902:
  1441316:                             r2 = r7;
  1441317:                             _closure1_slot24 = r7;
  1441318: case 1909: // try_end9
  1441319:                             r58 = {'value': null, 'done': true};
  1441320:                             r58[0] = r0;
  1441321:                             return r58;
  1441322: case 1921: // try_start_10
  1441323:                             r2 = r7;
  1441324:                             _closure1_slot24 = r7;
  1441325:                             throw r0;
  1441326: case 1930:
  1441327:                             if(!(r3 !== r5)) { _fun35908_ip = 6170; continue _fun35908 }
  1441328: case 1937:
  1441329:                             if(!(r3 !== r4)) { _fun35908_ip = 6151; continue _fun35908 }
  1441330: case 1944:
  1441331:                             r58 = _closure1_slot19;
  1441332:                             _env_r58_slot11 = r0;
  1441333:                             r58 = _env_r58_slot7;
  1441334:                             if(r58) { _fun35908_ip = 2039; continue _fun35908 }
  1441335: case 1959:
  1441336:                             r58 = _closure1_slot20;
  1441337:                             r60 = r42.Promise;
  1441338:                             r59 = r60.all;
  1441339:                             r62 = _env_r58_slot6;
  1441340:                             r58 = r62.getBatteryLevelAsync;
  1441341:                             r61 = r58.bind(r62)();
  1441342:                             r58 = new Array(2);
  1441343:                             r58[0] = r61;
  1441344:                             r61 = r62.getBatteryStateAsync;
  1441345:                             r61 = r61.bind(r62)();
  1441346:                             r58[1] = r61;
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
  1441374:                             r61 = r60.getDecodingEnabled;
  1441375:                             r60 = _env_r58_slot1;
  1441376:                             r60 = r61.bind(r55)(r60);
  1441377:                             _env_r58_slot18 = r60;
  1441378:                             r60 = _env_r59_slot38;
  1441379:                             r61 = r60.getGattMode;
  1441380:                             r60 = _env_r58_slot1;
  1441381:                             r60 = r61.bind(r55)(r60);
  1441382:                             _env_r58_slot19 = r60;
  1441383:                             r59 = _env_r59_slot38;
  1441384:                             r60 = r59.checkZooParams;
  1441385:                             r59 = _env_r58_slot1;
  1441386:                             r59 = r60.bind(r55)(r59);
  1441387:                             _env_r58_slot20 = r59;
  1441388:                             r58 = _env_r58_slot20;
  1441389:                             r58 = r58.length;
  1441390:                             if(!(!(r58 > r56))) { _fun35908_ip = 6112; continue _fun35908 }
  1441391: case 2201:
  1441392:                             r58 = _closure1_slot19;
  1441393:                             r59 = _closure1_slot20;
  1441394:                             r62 = _env_r59_slot144;
  1441395:                             r61 = _env_r58_slot15;
  1441396:                             r60 = _env_r58_slot16;
  1441397:                             r60 = r62.bind(r55)(r61, r60);
  1441398:                             r60 = _env_r58_slot0;
  1441399:                             r60 = r60.bind(r55)(r40);
  1441400:                             r60 = _env_r59_slot67;
  1441401:                             r60['isRecording'] = r40;
  1441402:                             r59 = _env_r59_slot38;
  1441403:                             r59 = r59.getAudioIndicator;
  1441404:                             r58 = _env_r58_slot1;
  1441405:                             r58 = r59.bind(r55)(r58);
  1441406:                             if(!r58) { _fun35908_ip = 2321; continue _fun35908 }
  1441407: case 2268:
  1441408:                             r60 = _closure1_slot19;
  1441409:                             r61 = _closure1_slot20;
  1441410:                             r58 = _env_r61_slot49;
  1441411:                             r59 = r58.playStartTone;
  1441412:                             r58 = {'allowsRecording': null};
  1441413:                             r61 = _env_r61_slot38;
  1441414:                             r61 = r61.getSensorEnabled;
  1441415:                             r60 = _env_r60_slot1;
  1441416:                             r60 = r61.bind(r55)(r60, r23);
  1441417:                             r58[0] = r60;
  1441418:                             r58 = r59.bind(r55)(r58);
  1441419: case 2321:
  1441420:                             r58 = _closure1_slot19;
  1441421:                             r59 = _closure1_slot20;
  1441422:                             r59 = _env_r59_slot38;
  1441423:                             r59 = r59.getIntervalTone;
  1441424:                             r58 = _env_r58_slot1;
  1441425:                             r58 = r59.bind(r55)(r58);
  1441426:                             if(!r58) { _fun35908_ip = 2479; continue _fun35908 }
  1441427: case 2354:
  1441428:                             r60 = _closure1_slot19;
  1441429:                             r58 = _closure1_slot20;
  1441430:                             r59 = _env_r58_slot38;
  1441431:                             r61 = r59.getIntervalToneSeconds;
  1441432:                             r59 = _env_r60_slot1;
  1441433:                             r59 = r61.bind(r55)(r59);
  1441434:                             _env_r60_slot21 = r59;
  1441435:                             r59 = _env_r58_slot38;
  1441436:                             r61 = r59.getIntervalToneType;
  1441437:                             r59 = _env_r60_slot1;
  1441438:                             r59 = r61.bind(r55)(r59);
  1441439:                             _env_r60_slot22 = r59;
  1441440:                             r58 = _env_r58_slot77;
  1441441:                             if(!r58) { _fun35908_ip = 2438; continue _fun35908 }
  1441442: case 2415:
  1441443:                             r58 = _closure1_slot20;
  1441444:                             r59 = _env_r58_slot14;
  1441445:                             r59 = r59.clearIntervalBg;
  1441446:                             r58 = _env_r58_slot77;
  1441447:                             r58 = r59.bind(r55)(r58);
  1441448: case 2438:
  1441449:                             r58 = _closure1_slot19;
  1441450:                             r59 = _closure1_slot20;
  1441451:                             r60 = _env_r59_slot14;
  1441452:                             r61 = r60.setIntervalBg;
  1441453:                             r60 = _env_r58_slot21;
  1441454:                             r60 = r60 * r36;
  1441455:                             r58 = function() { // Environment: r58
  1441456:                                 r1 = _env_r1_slot49;
  1441457:                                 r2 = r1.playIntervalTone;
  1441458:                                 r1 = _env_r1_slot22;
  1441459:                                 r0 = undefined;
  1441460:                                 r1 = r2.bind(r0)(r1);
  1441461:                                 return r1;
  1441462:                             };
  1441463:                             r58 = r61.bind(r55)(r58, r60);
  1441464:                             _env_r59_slot77 = r58;
  1441465: case 2479:
  1441466:                             r58 = _closure1_slot19;
  1441467:                             r59 = _closure1_slot20;
  1441468:                             r60 = new Array(0);
  1441469:                             _env_r58_slot23 = r60;
  1441470:                             r60 = _env_r59_slot38;
  1441471:                             r60 = r60.getDATA;
  1441472:                             r61 = r60.bind(r55)();
  1441473:                             r60 = r61.concat;
  1441474:                             r59 = _env_r59_slot42;
  1441475:                             r62 = r59.getBluetoothSensors;
  1441476:                             r59 = _env_r58_slot18;
  1441477:                             r59 = r62.bind(r55)(r45, r59);
  1441478:                             r61 = r60.bind(r61)(r59);
  1441479:                             r60 = r61.flatMap;
  1441480:                             r59 = function(a0) {
  1441481:                                 r0 = a0;
  1441482:                                 r0 = r0.data;
  1441483:                                 return r0;
  1441484:                             };
  1441485:                             r61 = r60.bind(r61)(r59);
  1441486:                             r60 = r61.filter;
  1441487:                             r59 = function(a0) { // Environment: r58
  1441488:                                 r1 = _env_r1_slot38;
  1441489:                                 r3 = r1.getSensorEnabled;
  1441490:                                 r2 = _env_r1_slot1;
  1441491:                                 r1 = a0;
  1441492:                                 r1 = r1.title;
  1441493:                                 r0 = undefined;
  1441494:                                 r1 = r3.bind(r0)(r2, r1);
  1441495:                                 return r1;
  1441496:                             };
  1441497:                             r61 = r60.bind(r61)(r59);
  1441498:                             r60 = r61.map;
  1441499:                             r59 = function(a0) { // Environment: r58
  1441500:                                 _fun38087: for(var _fun38087_ip = 0; ; ) switch(_fun38087_ip) {
  1441501: case 0:
  1441502:                                     r3 = a0;
  1441503:                                     r7 = r3.title;
  1441504:                                     r5 = r7.startsWith;
  1441505:                                     r4 = 'bluetooth';
  1441506:                                     r4 = r5.bind(r7)(r4);
  1441507:                                     if(r4) { _fun38087_ip = 122; continue _fun38087 }
  1441508: case 28:
  1441509:                                     r4 = 'Microphone';
  1441510:                                     if(!(r7 !== r4)) { _fun38087_ip = 77; continue _fun38087 }
  1441511: case 36:
  1441512:                                     r4 = {'name': null, 'sampleFrequencyMs': null};
  1441513:                                     r4[0] = r7;
  1441514:                                     r5 = _env_r5_slot38;
  1441515:                                     r6 = r5.getSensorSpeed;
  1441516:                                     r5 = _env_r2_slot1;
  1441517:                                     r1 = undefined;
  1441518:                                     r5 = r6.bind(r1)(r5, r7);
  1441519:                                     r4[1] = r5;
  1441520:                                     return r4;
  1441521: case 77:
  1441522:                                     r4 = {'name': null, 'quality': null, 'sampleFrequencyMs': 100};
  1441523:                                     r4[0] = r7;
  1441524:                                     r5 = _env_r5_slot38;
  1441525:                                     r6 = r5.getSensorSpeed;
  1441526:                                     r5 = _env_r2_slot1;
  1441527:                                     r1 = undefined;
  1441528:                                     r5 = r6.bind(r1)(r5, r7);
  1441529:                                     r4[1] = r5;
  1441530:                                     return r4;
  1441531: case 122:
  1441532:                                     r4 = r7.substring;
  1441533:                                     r0 = 10;
  1441534:                                     r5 = r4.bind(r7)(r0);
  1441535:                                     r4 = _env_r2_slot23;
  1441536:                                     r2 = r4.push;
  1441537:                                     r2 = r2.bind(r4)(r5);
  1441538:                                     r2 = {'name': null, 'decoderName': null};
  1441539:                                     r6 = r7.replaceAll;
  1441540:                                     r5 = '';
  1441541:                                     r4 = ':';
  1441542:                                     r4 = r6.bind(r7)(r4, r5);
  1441543:                                     r2[0] = r4;
  1441544:                                     r3 = r3.auxiliaryData;
  1441545:                                     r3 = r3.decoderName;
  1441546:                                     r2[1] = r3;
  1441547:                                     return r2;
  1441548:                                 }
  1441549:                             };
  1441550:                             r59 = r60.bind(r61)(r59);
  1441551:                             _env_r58_slot24 = r59;
  1441552:                             r58 = _env_r58_slot24;
  1441553:                             r58 = r58.length;
  1441554:                             if(!(r58 === r56)) { _fun35908_ip = 2687; continue _fun35908 }
  1441555: case 2602:
  1441556:                             r58 = _closure1_slot19;
  1441557:                             r58 = _env_r58_slot1;
  1441558:                             r58 = r58.recordings;
  1441559:                             r58 = r58.length;
  1441560:                             if(!(r58 <= r4)) { _fun35908_ip = 2687; continue _fun35908 }
  1441561: case 2625:
  1441562:                             r58 = _closure1_slot20;
  1441563:                             r59 = _env_r58_slot13;
  1441564:                             r61 = r59.Alert;
  1441565:                             r60 = r61.alert;
  1441566:                             r59 = _env_r58_slot29;
  1441567:                             r62 = r59.i18n;
  1441568:                             r59 = r62.t;
  1441569:                             r59 = r59.bind(r62)(r25);
  1441570:                             r58 = _env_r58_slot29;
  1441571:                             r62 = r58.i18n;
  1441572:                             r58 = r62.t;
  1441573:                             r58 = r58.bind(r62)(r24);
  1441574:                             r58 = r60.bind(r61)(r59, r58);
  1441575: case 2687:
  1441576:                             r58 = _closure1_slot19;
  1441577:                             r61 = _env_r58_slot24;
  1441578:                             r60 = r61.push;
  1441579:                             r59 = {'name': 'Annotation'};
  1441580:                             r59 = r60.bind(r61)(r59);
  1441581:                             r61 = _env_r58_slot24;
  1441582:                             r60 = r61.find;
  1441583:                             r59 = function(a0) {
  1441584:                                 r1 = a0;
  1441585:                                 r2 = r1.name;
  1441586:                                 r1 = 'Accelerometer';
  1441587:                                 r0 = r2 === r1;
  1441588:                                 return r0;
  1441589:                             };
  1441590:                             r59 = r60.bind(r61)(r59);
  1441591:                             _env_r58_slot25 = r59;
  1441592:                             r58 = _env_r58_slot25;
  1441593:                             if(!r58) { _fun35908_ip = 2787; continue _fun35908 }
  1441594: case 2745:
  1441595:                             r61 = _closure1_slot19;
  1441596:                             r60 = _env_r61_slot24;
  1441597:                             r59 = r60.push;
  1441598:                             r58 = {'name': 'TotalAcceleration', 'sampleFrequencyMs': null};
  1441599:                             r61 = _env_r61_slot25;
  1441600:                             r61 = r61.sampleFrequencyMs;
  1441601:                             r58[1] = r61;
  1441602:                             r58 = r59.bind(r60)(r58);
  1441603: case 2787:
  1441604:                             r58 = _closure1_slot19;
  1441605:                             r59 = _env_r58_slot25;
  1441606:                             if(!r59) { _fun35908_ip = 2849; continue _fun35908 }
  1441607: case 2798:
  1441608:                             r58 = _env_r58_slot1;
  1441609:                             r59 = r58.sensors;
  1441610:                             r58 = r59.indexOf;
  1441611:                             r58 = r58.bind(r59)(r26);
  1441612:                             if(!(r58 === r32)) { _fun35908_ip = 2849; continue _fun35908 }
  1441613: case 2822:
  1441614:                             r59 = _closure1_slot19;
  1441615:                             r61 = _env_r59_slot24;
  1441616:                             r60 = r61.filter;
  1441617:                             r58 = function(a0) {
  1441618:                                 r1 = a0;
  1441619:                                 r2 = r1.name;
  1441620:                                 r1 = 'Accelerometer';
  1441621:                                 r0 = r2 !== r1;
  1441622:                                 return r0;
  1441623:                             };
  1441624:                             r58 = r60.bind(r61)(r58);
  1441625:                             _env_r59_slot24 = r58;
  1441626: case 2849:
  1441627:                             r58 = _closure1_slot19;
  1441628:                             r61 = _env_r58_slot24;
  1441629:                             r60 = r61.find;
  1441630:                             r59 = function(a0) {
  1441631:                                 r1 = a0;
  1441632:                                 r2 = r1.name;
  1441633:                                 r1 = 'Location';
  1441634:                                 r0 = r2 === r1;
  1441635:                                 return r0;
  1441636:                             };
  1441637:                             r59 = r60.bind(r61)(r59);
  1441638:                             _env_r58_slot26 = r59;
  1441639:                             r58 = _env_r58_slot26;
  1441640:                             if(!r58) { _fun35908_ip = 3020; continue _fun35908 }
  1441641: case 2886:
  1441642:                             r58 = _closure1_slot19;
  1441643:                             r59 = _closure1_slot20;
  1441644:                             r59 = _env_r59_slot38;
  1441645:                             r59 = r59.getAdditionalLocation;
  1441646:                             r58 = _env_r58_slot1;
  1441647:                             r58 = r59.bind(r55)(r58);
  1441648:                             if(!r58) { _fun35908_ip = 3020; continue _fun35908 }
  1441649: case 2916:
  1441650:                             r61 = _closure1_slot19;
  1441651:                             r62 = _closure1_slot20;
  1441652:                             r60 = _env_r61_slot24;
  1441653:                             r59 = r60.push;
  1441654:                             r58 = {'name': 'LocationNetwork', 'sampleFrequencyMs': null};
  1441655:                             r63 = _env_r62_slot38;
  1441656:                             r64 = r63.getSensorSpeed;
  1441657:                             r63 = _env_r61_slot1;
  1441658:                             r63 = r64.bind(r55)(r63, r27);
  1441659:                             r58[1] = r63;
  1441660:                             r58 = r59.bind(r60)(r58);
  1441661:                             r60 = _env_r61_slot24;
  1441662:                             r59 = r60.push;
  1441663:                             r58 = {'name': 'LocationGps', 'sampleFrequencyMs': null};
  1441664:                             r62 = _env_r62_slot38;
  1441665:                             r62 = r62.getSensorSpeed;
  1441666:                             r61 = _env_r61_slot1;
  1441667:                             r61 = r62.bind(r55)(r61, r27);
  1441668:                             r58[1] = r61;
  1441669:                             r58 = r59.bind(r60)(r58);
  1441670: case 3020:
  1441671:                             r58 = _closure1_slot19;
  1441672:                             r59 = _env_r58_slot26;
  1441673:                             if(!r59) { _fun35908_ip = 3054; continue _fun35908 }
  1441674: case 3031:
  1441675:                             r59 = _closure1_slot20;
  1441676:                             r59 = _env_r59_slot38;
  1441677:                             r59 = r59.getLocationNavigation;
  1441678:                             r58 = _env_r58_slot1;
  1441679:                             r58 = r59.bind(r55)(r58);
  1441680: case 3054:
  1441681:                             r58 = _closure1_slot19;
  1441682:                             r61 = ['Battery', 'Battery Temp', 'Brightness', 'Network', 'WiFi'];
  1441683:                             r60 = r61.forEach;
  1441684:                             r59 = function(a0) { // Environment: r58
  1441685:                                 _fun38091: for(var _fun38091_ip = 0; ; ) switch(_fun38091_ip) {
  1441686: case 0:
  1441687:                                     NewInnerEnvironmentToken(dest_register=2, parent_register=1, number_of_slots=1);
  1441688:                                     r6 = a0;
  1441689:                                     _env_r2_slot0 = r6;
  1441690:                                     r4 = _env_r3_slot24;
  1441691:                                     r3 = r4.find;
  1441692:                                     r2 = function(a0) { // Environment: r2
  1441693:                                         r1 = a0;
  1441694:                                         r2 = r1.name;
  1441695:                                         r1 = _env_r1_slot0;
  1441696:                                         r0 = r2 === r1;
  1441697:                                         return r0;
  1441698:                                     };
  1441699:                                     r4 = r3.bind(r4)(r2);
  1441700:                                     if(!r4) { _fun38091_ip = 86; continue _fun38091 }
  1441701: case 42:
  1441702:                                     r3 = _env_r1_slot132;
  1441703:                                     r2 = r3.push;
  1441704:                                     r5 = _env_r1_slot34;
  1441705:                                     r5 = r5.getUpdates;
  1441706:                                     r4 = r4.sampleFrequencyMs;
  1441707:                                     r0 = undefined;
  1441708:                                     r1 = function(a0) { // Environment: r1
  1441709:                                         _fun39131: for(var _fun39131_ip = 0; ; ) switch(_fun39131_ip) {
  1441710: case 0:
  1441711:                                             r3 = _env_r1_slot15;
  1441712:                                             r2 = r3.recordNewData;
  1441713:                                             r0 = null;
  1441714:                                             if(!(r2 != r0)) { _fun39131_ip = 27; continue _fun39131 }
  1441715: case 19:
  1441716:                                             r1 = a0;
  1441717:                                             r1 = r2.bind(r3)(r1);
  1441718: case 27:
  1441719:                                             r0 = undefined;
  1441720:                                             return r0;
  1441721:                                         }
  1441722:                                     };
  1441723:                                     r1 = r5.bind(r0)(r6, r4, r1);
  1441724:                                     r1 = r2.bind(r3)(r1);
  1441725: case 86:
  1441726:                                     r0 = undefined;
  1441727:                                     return r0;
  1441728:                                 }
  1441729:                             };
  1441730:                             r59 = r60.bind(r61)(r59);
  1441731:                             r60 = _env_r58_slot24;
  1441732:                             r59 = r60.find;
  1441733:                             r58 = function(a0) {
  1441734:                                 r1 = a0;
  1441735:                                 r2 = r1.name;
  1441736:                                 r1 = 'Activity';
  1441737:                                 r0 = r2 === r1;
  1441738:                                 return r0;
  1441739:                             };
  1441740:                             r58 = r59.bind(r60)(r58);
  1441741:                             if(!r58) { _fun35908_ip = 3149; continue _fun35908 }
  1441742: case 3103:
  1441743:                             r58 = _closure1_slot19;
  1441744:                             r61 = _closure1_slot20;
  1441745:                             r60 = _env_r61_slot132;
  1441746:                             r59 = r60.push;
  1441747:                             r61 = _env_r61_slot40;
  1441748:                             r61 = r61.recordActivityData;
  1441749:                             r58 = function(a0) { // Environment: r58
  1441750:                                 _fun38093: for(var _fun38093_ip = 0; ; ) switch(_fun38093_ip) {
  1441751: case 0:
  1441752:                                     r2 = global;
  1441753:                                     r3 = r2.Date;
  1441754:                                     r2 = r3.now;
  1441755:                                     r2 = r2.bind(r3)();
  1441756:                                     r0 = 1000000;
  1441757:                                     r0 = r2 * r0;
  1441758:                                     r4 = _closure0_slot15;
  1441759:                                     r3 = r4.recordNewData;
  1441760:                                     r1 = null;
  1441761:                                     if(!(r3 != r1)) { _fun38093_ip = 88; continue _fun38093 }
  1441762: case 46:
  1441763:                                     r6 = a0;
  1441764:                                     r2 = {'name': 'activity', 'time': null, 'values': null};
  1441765:                                     r2[1] = r0;
  1441766:                                     r5 = {'activity': null};
  1441767:                                     r6 = r6.activity;
  1441768:                                     r5[0] = r6;
  1441769:                                     r2[2] = r5;
  1441770:                                     r2 = r3.bind(r4)(r2);
  1441771: case 88:
  1441772:                                     r1 = undefined;
  1441773:                                     return r1;
  1441774:                                 }
  1441775:                             };
  1441776:                             r58 = r61.bind(r55)(r58);
  1441777:                             r58 = r59.bind(r60)(r58);
  1441778: case 3149:
  1441779:                             r58 = _closure1_slot19;
  1441780:                             r61 = _closure0_slot24;
  1441781:                             r60 = r61.filter;
  1441782:                             r59 = function(a0) {
  1441783:                                 r1 = a0;
  1441784:                                 r1 = r1.decoderName;
  1441785:                                 r0 = null;
  1441786:                                 r0 = r1 != r0;
  1441787:                                 return r0;
  1441788:                             };
  1441789:                             r61 = r60.bind(r61)(r59);
  1441790:                             r60 = r61.map;
  1441791:                             r59 = function(a0) {
  1441792:                                 r1 = a0;
  1441793:                                 r0 = {};
  1441794:                                 r7 = r0;
  1441795:                                 r6 = r1;
  1441796:                                 r2 = copyDataProperties(r8, r7);
  1441797:                                 r4 = r1.name;
  1441798:                                 r3 = r4.replace;
  1441799:                                 r5 = r1.decoderName;
  1441800:                                 r1 = global;
  1441801:                                 r1 = r1.HermesInternal;
  1441802:                                 r2 = r1.concat;
  1441803:                                 r1 = 'bluetooth-data-';
  1441804:                                 r2 = r2.bind(r1)(r5);
  1441805:                                 r1 = 'bluetooth';
  1441806:                                 r1 = r3.bind(r4)(r1, r2);
  1441807:                                 r0['name'] = r1;
  1441808:                                 return r0;
  1441809:                             };
  1441810:                             r59 = r60.bind(r61)(r59);
  1441811:                             _closure0_slot27 = r59;
  1441812:                             r61 = _closure0_slot24;
  1441813:                             r60 = r61.find;
  1441814:                             r59 = function(a0) {
  1441815:                                 r1 = a0;
  1441816:                                 r2 = r1.name;
  1441817:                                 r1 = 'Bluetooth';
  1441818:                                 r0 = r2 === r1;
  1441819:                                 return r0;
  1441820:                             };
  1441821:                             r59 = r60.bind(r61)(r59);
  1441822:                             _closure0_slot28 = r59;
  1441823:                             r58 = _closure0_slot28;
  1441824:                             if(!r58) { _fun35908_ip = 3248; continue _fun35908 }
  1441825: case 3221:
  1441826:                             r59 = _closure1_slot19;
  1441827:                             r61 = _env_r59_slot24;
  1441828:                             r60 = r61.filter;
  1441829:                             r58 = function(a0) {
  1441830:                                 r1 = a0;
  1441831:                                 r3 = r1.name;
  1441832:                                 r2 = r3.startsWith;
  1441833:                                 r1 = 'bluetooth';
  1441834:                                 r1 = r2.bind(r3)(r1);
  1441835:                                 r0 = !r1;
  1441836:                                 return r0;
  1441837:                             };
  1441838:                             r58 = r60.bind(r61)(r58);
  1441839:                             _env_r59_slot24 = r58;
  1441840: case 3248:
  1441841:                             r58 = _closure1_slot19;
  1441842:                             r61 = _closure0_slot24;
  1441843:                             r60 = r61.concat;
  1441844:                             r59 = _closure0_slot27;
  1441845:                             r59 = r60.bind(r61)(r59);
  1441846:                             _closure0_slot24 = r59;
  1441847:                             r58 = _closure0_slot28;
  1441848:                             if(r58) { _fun35908_ip = 3301; continue _fun35908 }
  1441849: case 3281:
  1441850:                             r58 = _closure1_slot19;
  1441851:                             r58 = _closure0_slot23;
  1441852:                             r58 = r58.length;
  1441853:                             if(!(r58 > r56)) { _fun35908_ip = 3554; continue _fun35908 }
  1441854: case 3301:
  1441855:                             r58 = _closure1_slot19;
  1441856:                             r59 = _closure1_slot20;
  1441857:                             r62 = r42.Set;
  1441858:                             r110 = _closure0_slot23;
  1441859:                             r61 = Object.create(r62.prototype);
  1441860:                             r111 = r61;
  1441861:                             r60 = new r112[r62](r111, r110);
  1441862:                             r60 = r60 instanceof Object ? r60 : r61;
  1441863:                             _closure0_slot29 = r60;
  1441864:                             r60 = _env_r59_slot38;
  1441865:                             r61 = r60.getSensorSpeed;
  1441866:                             r60 = _closure0_slot1;
  1441867:                             r60 = r61.bind(r55)(r60, r28);
  1441868:                             _closure0_slot30 = r60;
  1441869:                             r62 = _closure0_slot24;
  1441870:                             r61 = r62.push;
  1441871:                             r60 = {'name': 'BluetoothMetadata', 'sampleFrequencyMs': 0};
  1441872:                             r60 = r61.bind(r62)(r60);
  1441873:                             r60 = {};
  1441874:                             _closure0_slot31 = r60;
  1441875:                             r60 = {};
  1441876:                             _closure0_slot32 = r60;
  1441877:                             r60 = function(a0, a1) { // Original name: makeDataCallback, environment: r58
  1441878:                             };
  1441879:                             _closure0_slot33 = r60;
  1441880:                             r60 = {};
  1441881:                             _closure0_slot34 = r60;
  1441882:                             r62 = _closure0_slot23;
  1441883:                             r61 = r62.forEach;
  1441884:                             r60 = function(a0) { // Environment: r58
  1441885:                                 _fun38099: for(var _fun38099_ip = 0; ; ) switch(_fun38099_ip) {
  1441886: case 0:
  1441887:                                     r5 = a0;
  1441888:                                     r4 = _env_r3_slot28;
  1441889:                                     r7 = r4.findDecoderForPeripheral;
  1441890:                                     r3 = _env_r3_slot42;
  1441891:                                     r4 = r3.getPeripheral;
  1441892:                                     r1 = undefined;
  1441893:                                     r6 = r4.bind(r1)(r5);
  1441894:                                     r4 = _closure0_slot18;
  1441895:                                     r4 = r7.bind(r1)(r6, r4);
  1441896:                                     r7 = _closure0_slot34;
  1441897:                                     r0 = null;
  1441898:                                     r6 = r4;
  1441899:                                     if(!(r6 == r0)) { _fun38099_ip = 61; continue _fun38099 }
  1441900: case 59:
  1441901:                                     r6 = null;
  1441902: case 61:
  1441903:                                     r7[r5] = r6;
  1441904:                                     if(!(r4 != r0)) { _fun38099_ip = 134; continue _fun38099 }
  1441905: case 69:
  1441906:                                     r6 = r4.start;
  1441907:                                     if(!(r6 != r0)) { _fun38099_ip = 134; continue _fun38099 }
  1441908: case 78:
  1441909:                                     r3 = r3.connectPeripheral;
  1441910:                                     r2 = _closure0_slot33;
  1441911:                                     if(!(typeof r2 !== 'object')) { _fun38099_ip = 104; continue _fun38099 }
  1441912: case 96:
  1441913:                                     r11 = 'Trying to call a non-function';
  1441914:                                     r2 = throwTypeError(r12);
  1441915: case 104:
  1441916:                                     var _closure1_slot0 = r5;
  1441917:                                     var _closure1_slot1 = r4;
  1441918:                                     r8 = false;
  1441919:                                     r9 = function(a0) { // Environment: r2
  1441920:                                         _fun39132: for(var _fun39132_ip = 0; ; ) switch(_fun39132_ip) {
  1441921: case 0:
  1441922:                                             r2 = _env_r2_slot15;
  1441923:                                             r3 = r2.recordNewData;
  1441924:                                             r1 = null;
  1441925:                                             if(!(r3 != r1)) { _fun39132_ip = 300; continue _fun39132 }
  1441926: case 22:
  1441927:                                             r8 = a0;
  1441928:                                             r3 = _closure0_slot32;
  1441929:                                             r9 = _closure1_slot0;
  1441930:                                             r3 = r3[r9];
  1441931:                                             if(!(r3 == r1)) { _fun39132_ip = 88; continue _fun39132 }
  1441932: case 47:
  1441933:                                             r3 = global;
  1441934:                                             r6 = r3.Date;
  1441935:                                             r3 = r6.now;
  1441936:                                             r7 = r3.bind(r6)();
  1441937:                                             r3 = r8.timestamp;
  1441938:                                             if(!(r3 == r1)) { _fun39132_ip = 76; continue _fun39132 }
  1441939: case 73:
  1441940:                                             r3 = r7;
  1441941: case 76:
  1441942:                                             r6 = _closure0_slot32;
  1441943:                                             r3 = r7 - r3;
  1441944:                                             r6[r9] = r3;
  1441945: case 88:
  1441946:                                             r7 = r8.timestamp;
  1441947:                                             if(!(r7 == r1)) { _fun39132_ip = 114; continue _fun39132 }
  1441948: case 97:
  1441949:                                             r3 = global;
  1441950:                                             r6 = r3.Date;
  1441951:                                             r3 = r6.now;
  1441952:                                             r7 = r3.bind(r6)();
  1441953: case 114:
  1441954:                                             r3 = r2.recordNewData;
  1441955:                                             r2 = {'name': null, 'time': null, 'values': null};
  1441956:                                             r4 = _closure1_slot1;
  1441957:                                             r13 = r4.decoderName;
  1441958:                                             r6 = global;
  1441959:                                             r10 = r6.HermesInternal;
  1441960:                                             r12 = r10.concat;
  1441961:                                             r11 = '-';
  1441962:                                             r10 = 'bluetooth-data-';
  1441963:                                             r11 = r12.bind(r10)(r13, r11);
  1441964:                                             r13 = r9.replaceAll;
  1441965:                                             r12 = '';
  1441966:                                             r10 = ':';
  1441967:                                             r12 = r13.bind(r9)(r10, r12);
  1441968:                                             r10 = r12.toLowerCase;
  1441969:                                             r10 = r10.bind(r12)();
  1441970:                                             r10 = r11 + r10;
  1441971:                                             r2[0] = r10;
  1441972:                                             r5 = _closure0_slot32;
  1441973:                                             r5 = r5[r9];
  1441974:                                             r5 = r7 + r5;
  1441975:                                             r0 = 1000000;
  1441976:                                             r0 = r5 * r0;
  1441977:                                             r2[1] = r0;
  1441978:                                             r5 = r4.variableFormat;
  1441979:                                             r4 = r8;
  1441980:                                             if(!r5) { _fun39132_ip = 287; continue _fun39132 }
  1441981: case 238:
  1441982:                                             r5 = {'_decoded': null};
  1441983:                                             r7 = r6.JSON;
  1441984:                                             r6 = r7.stringify;
  1441985:                                             r9 = r6.bind(r7)(r8);
  1441986:                                             r8 = r9.replaceAll;
  1441987:                                             r7 = '|';
  1441988:                                             r6 = ',';
  1441989:                                             r6 = r8.bind(r9)(r6, r7);
  1441990:                                             r5[0] = r6;
  1441991:                                             r4 = r5;
  1441992: case 287:
  1441993:                                             r2[2] = r4;
  1441994:                                             r1 = undefined;
  1441995:                                             r2 = r3.bind(r1)(r2);
  1441996:                                             return r1;
  1441997: case 300:
  1441998:                                             r1 = undefined;
  1441999:                                             return r1;
  1442000:                                         }
  1442001:                                     };
  1442002:                                     r12 = undefined;
  1442003:                                     r11 = r5;
  1442004:                                     r10 = r4;
  1442005:                                     r2 = r13[r3](r12, r11, r10, r9, r8);
  1442006: case 134:
  1442007:                                     return r1;
  1442008:                                 }
  1442009:                             };
  1442010:                             r60 = r61.bind(r62)(r60);
  1442011:                             r59 = _env_r59_slot42;
  1442012:                             r64 = r59.startScan;
  1442013:                             r58 = _closure0_slot28;
  1442014:                             if(r58) { _fun35908_ip = 3459; continue _fun35908 }
  1442015: case 3449:
  1442016:                             r58 = _closure1_slot19;
  1442017:                             r63 = _closure0_slot23;
  1442018:                             _fun35908_ip = 3463; continue _fun35908;
  1442019: case 3459:
  1442020:                             r63 = new Array(0);
  1442021: case 3463:
  1442022:                             r109 = function() {
  1442023:                                 r0 = undefined;
  1442024:                                 return r0;
  1442025:                             };
  1442026:                             r59 = _closure1_slot19;
  1442027:                             r58 = _closure1_slot20;
  1442028:                             r105 = _env_r59_slot30;
  1442029:                             r60 = _env_r59_slot19;
  1442030:                             r104 = r60 === r29;
  1442031:                             r106 = function(a0) {
  1442032:                                 _fun38101: for(var _fun38101_ip = 0; ; ) switch(_fun38101_ip) {
  1442033: case 0:
  1442034:                                     r9 = a0;
  1442035:                                     r13 = global;
  1442036:                                     r8 = r13.Date;
  1442037:                                     r7 = r8.now;
  1442038:                                     r7 = r7.bind(r8)();
  1442039:                                     r0 = 1000000;
  1442040:                                     r2 = r7 * r0;
  1442041:                                     r8 = _env_r6_slot31;
  1442042:                                     r7 = r9.id;
  1442043:                                     r10 = r8[r7];
  1442044:                                     r8 = _env_r7_slot15;
  1442045:                                     r11 = r8.recordNewData;
  1442046:                                     r4 = null;
  1442047:                                     if(!(r11 != r4)) { _fun38101_ip = 309; continue _fun38101 }
  1442048: case 68:
  1442049:                                     if(!(r10 != r4)) { _fun38101_ip = 94; continue _fun38101 }
  1442050: case 72:
  1442051:                                     r1 = 1;
  1442052:                                     if(!(r10 === r1)) { _fun38101_ip = 309; continue _fun38101 }
  1442053: case 82:
  1442054:                                     r10 = r9.hasDeviceInfo;
  1442055:                                     if(!r10) { _fun38101_ip = 309; continue _fun38101 }
  1442056: case 94:
  1442057:                                     r12 = r9.hasDeviceInfo;
  1442058:                                     r11 = _env_r6_slot31;
  1442059:                                     r10 = r9.id;
  1442060:                                     if(r12) { _fun38101_ip = 121; continue _fun38101 }
  1442061: case 112:
  1442062:                                     r1 = 1;
  1442063:                                     r11[r10] = r1;
  1442064:                                     _fun38101_ip = 128; continue _fun38101;
  1442065: case 121:
  1442066:                                     r1 = 2;
  1442067:                                     r11[r10] = r1;
  1442068: case 128:
  1442069:                                     r11 = r8.recordNewData;
  1442070:                                     r10 = {'name': 'bluetoothmetadata', 'time': null, 'values': null};
  1442071:                                     r10[1] = r2;
  1442072:                                     r12 = {'id': null, 'name': null, 'localName': null, 'isConnectable': null, 'serviceUUIDs': null, 'manufacturer': null, 'model': null};
  1442073:                                     r14 = r9.id;
  1442074:                                     r12[0] = r14;
  1442075:                                     r14 = r9.name;
  1442076:                                     r12[1] = r14;
  1442077:                                     r14 = r9.localName;
  1442078:                                     r12[2] = r14;
  1442079:                                     r14 = r9.isConnectable;
  1442080:                                     r12[3] = r14;
  1442081:                                     r14 = r9.serviceUUIDs;
  1442082:                                     r12[4] = r14;
  1442083:                                     r18 = r9.manufacturer;
  1442084:                                     r3 = r18 == r4;
  1442085:                                     r14 = null;
  1442086:                                     if(r3) { _fun38101_ip = 246; continue _fun38101 }
  1442087: case 217:
  1442088:                                     r17 = r18.replace;
  1442089:                                     r16 = '';
  1442090:                                     r15 = /[^a-zA-Z0-9 \-_\.\(\):+=&'\/\\"]/g;
  1442091:                                     r14 = r17.bind(r18)(r15, r16);
  1442092: case 246:
  1442093:                                     r12[5] = r14;
  1442094:                                     r18 = r9.model;
  1442095:                                     r3 = r18 == r4;
  1442096:                                     r14 = null;
  1442097:                                     if(r3) { _fun38101_ip = 294; continue _fun38101 }
  1442098: case 265:
  1442099:                                     r17 = r18.replace;
  1442100:                                     r16 = '';
  1442101:                                     r15 = /[^a-zA-Z0-9 \-_\.\(\):+=&'\/\\"]/g;
  1442102:                                     r14 = r17.bind(r18)(r15, r16);
  1442103: case 294:
  1442104:                                     r12[6] = r14;
  1442105:                                     r10[2] = r12;
  1442106:                                     r3 = undefined;
  1442107:                                     r10 = r11.bind(r3)(r10);
  1442108: case 309:
  1442109:                                     r12 = _env_r6_slot29;
  1442110:                                     r11 = r12.has;
  1442111:                                     r10 = r9.id;
  1442112:                                     r12 = r11.bind(r12)(r10);
  1442113:                                     r10 = r9.manufacturerData;
  1442114:                                     if(r10) { _fun38101_ip = 343; continue _fun38101 }
  1442115: case 337:
  1442116:                                     r10 = r9.serviceData;
  1442117: case 343:
  1442118:                                     if(r12) { _fun38101_ip = 351; continue _fun38101 }
  1442119: case 346:
  1442120:                                     r11 = null;
  1442121:                                     if(!r10) { _fun38101_ip = 373; continue _fun38101 }
  1442122: case 351:
  1442123:                                     r14 = _env_r7_slot28;
  1442124:                                     r15 = r14.findDecoderForPeripheral;
  1442125:                                     r14 = _env_r6_slot18;
  1442126:                                     r3 = undefined;
  1442127:                                     r11 = r15.bind(r3)(r9, r14);
  1442128: case 373:
  1442129:                                     if(!r12) { _fun38101_ip = 479; continue _fun38101 }
  1442130: case 376:
  1442131:                                     r16 = r11;
  1442132:                                     if(!(r16 == r4)) { _fun38101_ip = 396; continue _fun38101 }
  1442133: case 383:
  1442134:                                     r14 = _env_r6_slot34;
  1442135:                                     r12 = r9.id;
  1442136:                                     r16 = r14[r12];
  1442137: case 396:
  1442138:                                     if(!(r16 != r4)) { _fun38101_ip = 479; continue _fun38101 }
  1442139: case 400:
  1442140:                                     r12 = r16.start;
  1442141:                                     if(!(r12 != r4)) { _fun38101_ip = 479; continue _fun38101 }
  1442142: case 409:
  1442143:                                     r12 = _env_r7_slot42;
  1442144:                                     r15 = r12.connectPeripheral;
  1442145:                                     r14 = r9.id;
  1442146:                                     r12 = _env_r6_slot33;
  1442147:                                     r17 = r9.id;
  1442148:                                     if(!(typeof r12 !== 'object')) { _fun38101_ip = 449; continue _fun38101 }
  1442149: case 441:
  1442150:                                     r22 = 'Trying to call a non-function';
  1442151:                                     r12 = throwTypeError(r23);
  1442152: case 449:
  1442153:                                     var _closure0_slot0 = r17;
  1442154:                                     var _closure0_slot1 = r16;
  1442155:                                     r19 = false;
  1442156:                                     r23 = undefined;
  1442157:                                     r20 = /* fn#39132 already emitted */;
  1442158:                                     r22 = r14;
  1442159:                                     r21 = r16;
  1442160:                                     r12 = r24[r15](r23, r22, r21, r20, r19);
  1442161: case 479:
  1442162:                                     if(!r10) { _fun38101_ip = 715; continue _fun38101 }
  1442163: case 485:
  1442164:                                     if(!(r11 != r4)) { _fun38101_ip = 715; continue _fun38101 }
  1442165: case 492:
  1442166:                                     r10 = r11.advertisementDecode;
  1442167:                                     if(!(r10 != r4)) { _fun38101_ip = 715; continue _fun38101 }
  1442168: case 505:
  1442169:                                     r7 = _env_r7_slot42;
  1442170:                                     r7 = r7.advertisementDecode;
  1442171:                                     r3 = undefined;
  1442172:                                     r15 = r7.bind(r3)(r11, r9);
  1442173:                                     if(!(r15 != r4)) { _fun38101_ip = 715; continue _fun38101 }
  1442174: case 530:
  1442175:                                     r10 = r8.recordNewData;
  1442176:                                     if(!(r10 != r4)) { _fun38101_ip = 715; continue _fun38101 }
  1442177: case 543:
  1442178:                                     r7 = {'name': null, 'time': null, 'values': null};
  1442179:                                     r17 = r11.decoderName;
  1442180:                                     r12 = r13.HermesInternal;
  1442181:                                     r16 = r12.concat;
  1442182:                                     r14 = '-';
  1442183:                                     r12 = 'bluetooth-data-';
  1442184:                                     r14 = r16.bind(r12)(r17, r14);
  1442185:                                     r18 = r9.id;
  1442186:                                     r17 = r18.replaceAll;
  1442187:                                     r16 = '';
  1442188:                                     r12 = ':';
  1442189:                                     r16 = r17.bind(r18)(r12, r16);
  1442190:                                     r12 = r16.toLowerCase;
  1442191:                                     r12 = r12.bind(r16)();
  1442192:                                     r12 = r14 + r12;
  1442193:                                     r7[0] = r12;
  1442194:                                     r14 = r13.Date;
  1442195:                                     r12 = r14.now;
  1442196:                                     r12 = r12.bind(r14)();
  1442197:                                     r0 = r12 * r0;
  1442198:                                     r7[1] = r0;
  1442199:                                     r12 = r11.variableFormat;
  1442200:                                     r11 = r15;
  1442201:                                     if(!r12) { _fun38101_ip = 706; continue _fun38101 }
  1442202: case 657:
  1442203:                                     r12 = {'_decoded': null};
  1442204:                                     r14 = r13.JSON;
  1442205:                                     r13 = r14.stringify;
  1442206:                                     r16 = r13.bind(r14)(r15);
  1442207:                                     r15 = r16.replaceAll;
  1442208:                                     r14 = '|';
  1442209:                                     r13 = ',';
  1442210:                                     r13 = r15.bind(r16)(r13, r14);
  1442211:                                     r12[0] = r13;
  1442212:                                     r11 = r12;
  1442213: case 706:
  1442214:                                     r7[2] = r11;
  1442215:                                     r7 = r10.bind(r8)(r7);
  1442216: case 715:
  1442217:                                     r7 = 'name';
  1442218:                                     r3 = delete r9[r7];
  1442219:                                     r7 = 'localName';
  1442220:                                     r3 = delete r9[r7];
  1442221:                                     r7 = 'isConnectable';
  1442222:                                     r3 = delete r9[r7];
  1442223:                                     r7 = 'serviceUUIDs';
  1442224:                                     r3 = delete r9[r7];
  1442225:                                     r7 = 'manufacturer';
  1442226:                                     r3 = delete r9[r7];
  1442227:                                     r7 = 'model';
  1442228:                                     r3 = delete r9[r7];
  1442229:                                     r7 = 'hasDeviceInfo';
  1442230:                                     r3 = delete r9[r7];
  1442231:                                     r7 = r8.recordNewData;
  1442232:                                     if(!(r7 != r4)) { _fun38101_ip = 864; continue _fun38101 }
  1442233: case 788:
  1442234:                                     r6 = _env_r6_slot28;
  1442235:                                     r10 = 'bluetooth';
  1442236:                                     if(r6) { _fun38101_ip = 841; continue _fun38101 }
  1442237: case 799:
  1442238:                                     r13 = r9.id;
  1442239:                                     r12 = r13.replaceAll;
  1442240:                                     r11 = '';
  1442241:                                     r6 = ':';
  1442242:                                     r11 = r12.bind(r13)(r6, r11);
  1442243:                                     r6 = r11.toLowerCase;
  1442244:                                     r11 = r6.bind(r11)();
  1442245:                                     r6 = 'bluetooth-';
  1442246:                                     r10 = r6 + r11;
  1442247: case 841:
  1442248:                                     r6 = {'name': null, 'time': null, 'values': null};
  1442249:                                     r6[0] = r10;
  1442250:                                     r6[1] = r2;
  1442251:                                     r6[2] = r9;
  1442252:                                     r6 = r7.bind(r8)(r6);
  1442253: case 864:
  1442254:                                     r4 = undefined;
  1442255:                                     return r4;
  1442256:                                 }
  1442257:                             };
  1442258:                             r111 = undefined;
  1442259:                             r110 = false;
  1442260:                             r108 = r63;
  1442261:                             r107 = 0;
  1442262:                             r59 = r112[r64](r111, r110, r109, r108, r107, r106, r105, r104);
  1442263:                             r61 = _closure0_slot132;
  1442264:                             r60 = r61.push;
  1442265:                             r59 = _closure0_slot42;
  1442266:                             r59 = r59.stopScan;
  1442267:                             r59 = r60.bind(r61)(r59);
  1442268:                             r60 = _closure0_slot132;
  1442269:                             r59 = r60.push;
  1442270:                             r58 = _closure0_slot42;
  1442271:                             r58 = r58.disconnectAll;
  1442272:                             r58 = r59.bind(r60)(r58);
  1442273: case 3554:
  1442274:                             r58 = _closure1_slot19;
  1442275:                             r59 = _closure1_slot20;
  1442276:                             r60 = _env_r59_slot38;
  1442277:                             r61 = r60.getHttpPush;
  1442278:                             r60 = _closure0_slot1;
  1442279:                             r60 = r61.bind(r55)(r60);
  1442280:                             _closure0_slot35 = r60;
  1442281:                             r60 = _env_r59_slot38;
  1442282:                             r61 = r60.getMqtt;
  1442283:                             r60 = _closure0_slot1;
  1442284:                             r60 = r61.bind(r55)(r60);
  1442285:                             _closure0_slot36 = r60;
  1442286:                             r59 = _env_r59_slot38;
  1442287:                             r59 = r59.getPushInterruptions;
  1442288:                             r58 = _closure0_slot1;
  1442289:                             r58 = r59.bind(r55)(r58);
  1442290:                             r58 = r58.notify;
  1442291:                             if(!r58) { _fun35908_ip = 3788; continue _fun35908 }
  1442292: case 3639:
  1442293:                             r58 = _closure1_slot19;
  1442294:                             r59 = _closure1_slot20;
  1442295:                             r59 = _env_r59_slot38;
  1442296:                             r60 = r59.areNotificationsEnabledForStudy;
  1442297:                             r59 = _closure0_slot1;
  1442298:                             r61 = _closure0_slot17;
  1442299:                             r62 = r61 == r45;
  1442300:                             r58 = undefined;
  1442301:                             if(r62) { _fun35908_ip = 3680; continue _fun35908 }
  1442302: case 3674:
  1442303:                             r58 = r61.studyId;
  1442304: case 3680:
  1442305:                             r58 = r60.bind(r55)(r59, r58);
  1442306:                             if(!r58) { _fun35908_ip = 3788; continue _fun35908 }
  1442307: case 3689:
  1442308:                             r58 = _closure1_slot19;
  1442309:                             r58 = _closure0_slot35;
  1442310:                             r58 = r58.enabled;
  1442311:                             if(!(r58 !== r40)) { _fun35908_ip = 3723; continue _fun35908 }
  1442312: case 3706:
  1442313:                             r58 = _closure1_slot19;
  1442314:                             r58 = _closure0_slot36;
  1442315:                             r58 = r58.enabled;
  1442316:                             if(!(r58 === r40)) { _fun35908_ip = 3788; continue _fun35908 }
  1442317: case 3723:
  1442318:                             r58 = _closure1_slot20;
  1442319:                             r58 = _closure0_slot13;
  1442320:                             r58 = r58.AppState;
  1442321:                             r58 = r58.currentState;
  1442322:                             if(!(r58 === r30)) { _fun35908_ip = 3788; continue _fun35908 }
  1442323: case 3747:
  1442324:                             r58 = _closure1_slot19;
  1442325:                             r59 = _closure1_slot20;
  1442326:                             r59 = _env_r59_slot47;
  1442327:                             r59 = r59.requestNotificationPermissionsIfUnasked;
  1442328:                             r60 = r59.bind(r55)();
  1442329:                             r59 = r60.catch;
  1442330:                             r58 = function(a0) { // Environment: r58
  1442331:                                 r2 = _closure0_slot4;
  1442332:                                 r1 = r2.captureException;
  1442333:                                 r0 = a0;
  1442334:                                 r0 = r1.bind(r2)(r0);
  1442335:                                 return r0;
  1442336:                             };
  1442337:                             r58 = r59.bind(r60)(r58);
  1442338: case 3788:
  1442339:                             r58 = _closure1_slot19;
  1442340:                             r60 = _closure1_slot20;
  1442341:                             r59 = _env_r60_slot38;
  1442342:                             r61 = r59.getSubscription;
  1442343:                             r59 = _closure0_slot1;
  1442344:                             r59 = r61.bind(r55)(r59);
  1442345:                             _closure0_slot37 = r59;
  1442346:                             r59 = _env_r60_slot38;
  1442347:                             r61 = r59.getCustomerId;
  1442348:                             r59 = _closure0_slot1;
  1442349:                             r59 = r61.bind(r55)(r59);
  1442350:                             _closure0_slot38 = r59;
  1442351:                             r59 = _env_r60_slot38;
  1442352:                             r61 = r59.getCoordinatesCloaking;
  1442353:                             r59 = _closure0_slot1;
  1442354:                             r59 = r61.bind(r55)(r59);
  1442355:                             _closure0_slot39 = r59;
  1442356:                             r59 = _env_r60_slot38;
  1442357:                             r61 = r59.getStandardise;
  1442358:                             r59 = _closure0_slot1;
  1442359:                             r59 = r61.bind(r55)(r59);
  1442360:                             _closure0_slot40 = r59;
  1442361:                             _env_r60_slot133 = r45;
  1442362:                             _env_r60_slot136 = r45;
  1442363:                             _env_r60_slot137 = r38;
  1442364:                             _env_r60_slot138 = r56;
  1442365:                             r59 = new Array(0);
  1442366:                             _env_r60_slot139 = r59;
  1442367:                             r59 = new Array(0);
  1442368:                             _env_r60_slot141 = r59;
  1442369:                             r59 = _env_r60_slot38;
  1442370:                             r61 = r59.getEnableSmartName;
  1442371:                             r59 = _closure0_slot1;
  1442372:                             r59 = r61.bind(r55)(r59);
  1442373:                             _closure0_slot41 = r59;
  1442374:                             r59 = _env_r60_slot38;
  1442375:                             r61 = r59.getSmartNamePriority;
  1442376:                             r59 = _closure0_slot1;
  1442377:                             r59 = r61.bind(r55)(r59);
  1442378:                             _closure0_slot42 = r59;
  1442379:                             r59 = _env_r60_slot38;
  1442380:                             r61 = r59.getCachedNames;
  1442381:                             r59 = _closure0_slot1;
  1442382:                             r59 = r61.bind(r55)(r59);
  1442383:                             _closure0_slot43 = r59;
  1442384:                             r59 = _env_r60_slot38;
  1442385:                             r61 = r59.getGlobalRecordingEndingCount;
  1442386:                             r59 = _closure0_slot1;
  1442387:                             r59 = r61.bind(r55)(r59);
  1442388:                             _closure0_slot44 = r59;
  1442389:                             r59 = _env_r60_slot38;
  1442390:                             r61 = r59.getRulesEnabled;
  1442391:                             r59 = _closure0_slot1;
  1442392:                             r59 = r61.bind(r55)(r59);
  1442393:                             _closure0_slot45 = r59;
  1442394:                             r59 = _env_r60_slot38;
  1442395:                             r61 = r59.getRulesLogging;
  1442396:                             r59 = _closure0_slot1;
  1442397:                             r59 = r61.bind(r55)(r59);
  1442398:                             _closure0_slot46 = r59;
  1442399:                             r59 = _env_r60_slot38;
  1442400:                             r61 = r59.getRulesRateLimit;
  1442401:                             r59 = _closure0_slot1;
  1442402:                             r59 = r61.bind(r55)(r59);
  1442403:                             _closure0_slot47 = r59;
  1442404:                             r59 = _env_r60_slot55;
  1442405:                             r59 = r59.clearLogLines;
  1442406:                             r59 = r59.bind(r55)();
  1442407:                             r59 = _env_r60_slot59;
  1442408:                             r62 = r59.filterRulesToRelevantSensors;
  1442409:                             r60 = _env_r60_slot38;
  1442410:                             r61 = r60.getRules;
  1442411:                             r60 = _closure0_slot1;
  1442412:                             r61 = r61.bind(r55)(r60);
  1442413:                             r60 = function(a0) { // Environment: r58
  1442414:                                 r2 = _env_r1_slot38;
  1442415:                                 r3 = r2.getSensorEnabled;
  1442416:                                 r2 = _closure0_slot1;
  1442417:                                 r1 = _env_r1_slot51;
  1442418:                                 r4 = r1.camelCaseToSpacedTitleCase;
  1442419:                                 r0 = undefined;
  1442420:                                 r1 = a0;
  1442421:                                 r1 = r4.bind(r0)(r1);
  1442422:                                 r1 = r3.bind(r0)(r2, r1);
  1442423:                                 return r1;
  1442424:                             };
  1442425:                             r60 = r62.bind(r55)(r61, r60);
  1442426:                             _closure0_slot48 = r60;
  1442427:                             r60 = r59.formatRules;
  1442428:                             r59 = _closure0_slot48;
  1442429:                             r59 = r60.bind(r55)(r59);
  1442430:                             _closure0_slot48 = r59;
  1442431:                             r58 = _closure0_slot45;
  1442432:                             if(!r58) { _fun35908_ip = 4193; continue _fun35908 }
  1442433: case 4165:
  1442434:                             r58 = _closure1_slot19;
  1442435:                             r60 = _closure0_slot24;
  1442436:                             r59 = r60.push;
  1442437:                             r58 = {'name': 'Rules'};
  1442438:                             r58 = r59.bind(r60)(r58);
  1442439: case 4193:
  1442440:                             r58 = _closure1_slot19;
  1442441:                             r58 = _closure0_slot36;
  1442442:                             r58 = r58.subscribeEnabled;
  1442443:                             if(!r58) { _fun35908_ip = 4270; continue _fun35908 }
  1442444: case 4210:
  1442445:                             r58 = _closure1_slot19;
  1442446:                             r58 = _closure0_slot36;
  1442447:                             r59 = r58.subscribeTopics;
  1442448:                             r60 = r59 == r45;
  1442449:                             r58 = undefined;
  1442450:                             if(r60) { _fun35908_ip = 4238; continue _fun35908 }
  1442451: case 4233:
  1442452:                             r58 = r59.length;
  1442453: case 4238:
  1442454:                             if(!(r58 > r56)) { _fun35908_ip = 4270; continue _fun35908 }
  1442455: case 4242:
  1442456:                             r58 = _closure1_slot19;
  1442457:                             r60 = _closure0_slot24;
  1442458:                             r59 = r60.push;
  1442459:                             r58 = {'name': 'Mqtt'};
  1442460:                             r58 = r59.bind(r60)(r58);
  1442461: case 4270:
  1442462:                             r58 = _closure1_slot19;
  1442463:                             r59 = _closure1_slot20;
  1442464:                             r59 = _env_r59_slot38;
  1442465:                             r60 = r59.getAdditionalOrientation;
  1442466:                             r59 = _closure0_slot1;
  1442467:                             r59 = r60.bind(r55)(r59);
  1442468:                             _closure0_slot49 = r59;
  1442469:                             r58 = _closure0_slot49;
  1442470:                             if(!r58) { _fun35908_ip = 4526; continue _fun35908 }
  1442471: case 4311:
  1442472:                             r58 = _closure1_slot19;
  1442473:                             r60 = _closure0_slot24;
  1442474:                             r59 = r60.find;
  1442475:                             r58 = function(a0) {
  1442476:                                 r1 = a0;
  1442477:                                 r2 = r1.name;
  1442478:                                 r1 = 'Orientation';
  1442479:                                 r0 = r2 === r1;
  1442480:                                 return r0;
  1442481:                             };
  1442482:                             r58 = r59.bind(r60)(r58);
  1442483:                             if(!r58) { _fun35908_ip = 4526; continue _fun35908 }
  1442484: case 4340:
  1442485:                             r58 = _closure1_slot19;
  1442486:                             r59 = _closure0_slot1;
  1442487:                             r60 = r59.sensors;
  1442488:                             r59 = r60.indexOf;
  1442489:                             r59 = r59.bind(r60)(r33);
  1442490:                             r59 = r59 !== r32;
  1442491:                             _closure0_slot50 = r59;
  1442492:                             r59 = _closure0_slot1;
  1442493:                             r60 = r59.sensors;
  1442494:                             r59 = r60.indexOf;
  1442495:                             r59 = r59.bind(r60)(r31);
  1442496:                             r59 = r59 !== r32;
  1442497:                             _closure0_slot51 = r59;
  1442498:                             r58 = _closure0_slot50;
  1442499:                             if(!r58) { _fun35908_ip = 4463; continue _fun35908 }
  1442500: case 4407:
  1442501:                             r61 = _closure1_slot19;
  1442502:                             r62 = _closure1_slot20;
  1442503:                             r60 = _env_r61_slot24;
  1442504:                             r59 = r60.push;
  1442505:                             r58 = {'name': 'GameOrientation', 'sampleFrequencyMs': null};
  1442506:                             r62 = _env_r62_slot38;
  1442507:                             r62 = r62.getSensorSpeed;
  1442508:                             r61 = _env_r61_slot1;
  1442509:                             r61 = r62.bind(r55)(r61, r34);
  1442510:                             r58[1] = r61;
  1442511:                             r58 = r59.bind(r60)(r58);
  1442512: case 4463:
  1442513:                             r61 = _closure1_slot19;
  1442514:                             r58 = _env_r61_slot51;
  1442515:                             if(!r58) { _fun35908_ip = 4526; continue _fun35908 }
  1442516: case 4474:
  1442517:                             r62 = _closure1_slot20;
  1442518:                             r60 = _env_r61_slot24;
  1442519:                             r59 = r60.push;
  1442520:                             r58 = {'name': 'GeomagneticOrientation', 'sampleFrequencyMs': null};
  1442521:                             r62 = _env_r62_slot38;
  1442522:                             r62 = r62.getSensorSpeed;
  1442523:                             r61 = _env_r61_slot1;
  1442524:                             r61 = r62.bind(r55)(r61, r34);
  1442525:                             r58[1] = r61;
  1442526:                             r58 = r59.bind(r60)(r58);
  1442527: case 4526:
  1442528:                             r58 = _closure1_slot19;
  1442529:                             r59 = _closure1_slot20;
  1442530:                             r59 = _env_r59_slot38;
  1442531:                             r60 = r59.getCheckpoint;
  1442532:                             r59 = _closure0_slot1;
  1442533:                             r59 = r60.bind(r55)(r59);
  1442534:                             _closure0_slot52 = r59;
  1442535:                             r58 = _closure0_slot52;
  1442536:                             if(!r58) { _fun35908_ip = 4766; continue _fun35908 }
  1442537: case 4567:
  1442538:                             r58 = _closure1_slot19;
  1442539:                             r59 = _closure1_slot20;
  1442540:                             r60 = _env_r59_slot38;
  1442541:                             r61 = r60.getCheckpointHours;
  1442542:                             r60 = _closure0_slot1;
  1442543:                             r60 = r61.bind(r55)(r60);
  1442544:                             r60 = r60 * r37;
  1442545:                             r60 = r60 * r37;
  1442546:                             r60 = r60 * r36;
  1442547:                             _closure0_slot53 = r60;
  1442548:                             r59 = _env_r59_slot38;
  1442549:                             r59 = r59.getCheckpointMode;
  1442550:                             r58 = _closure0_slot1;
  1442551:                             r58 = r59.bind(r55)(r58);
  1442552:                             if(!(r58 !== r35)) { _fun35908_ip = 4691; continue _fun35908 }
  1442553: case 4633:
  1442554:                             r58 = _closure1_slot19;
  1442555:                             r59 = _closure1_slot20;
  1442556:                             r60 = _env_r59_slot14;
  1442557:                             r62 = r60.setIntervalBg;
  1442558:                             r61 = _closure0_slot53;
  1442559:                             r60 = function() { // Environment: r58
  1442560:                                 r4 = _env_r1_slot152;
  1442561:                                 r3 = _closure0_slot1;
  1442562:                                 r2 = _closure0_slot2;
  1442563:                                 r0 = undefined;
  1442564:                                 r3 = r4.bind(r0)(r3, r2);
  1442565:                                 r2 = r3.catch;
  1442566:                                 r1 = function(a0) { // Environment: r1
  1442567:                                     r2 = _env_r0_slot4;
  1442568:                                     r1 = r2.captureException;
  1442569:                                     r0 = a0;
  1442570:                                     r0 = r1.bind(r2)(r0);
  1442571:                                     return r0;
  1442572:                                 };
  1442573:                                 r1 = r2.bind(r3)(r1);
  1442574:                                 return r0;
  1442575:                             };
  1442576:                             r60 = r62.bind(r55)(r60, r61);
  1442577:                             _closure0_slot58 = r60;
  1442578:                             r60 = _env_r59_slot132;
  1442579:                             r59 = r60.push;
  1442580:                             r58 = function() { // Environment: r58
  1442581:                                 r1 = _env_r1_slot14;
  1442582:                                 r2 = r1.clearIntervalBg;
  1442583:                                 r1 = _closure0_slot58;
  1442584:                                 r0 = undefined;
  1442585:                                 r1 = r2.bind(r0)(r1);
  1442586:                                 return r1;
  1442587:                             };
  1442588:                             r58 = r59.bind(r60)(r58);
  1442589:                             _fun35908_ip = 4766; continue _fun35908;
  1442590: case 4691:
  1442591:                             r58 = _closure1_slot19;
  1442592:                             r59 = _closure1_slot20;
  1442593:                             r60 = _env_r59_slot38;
  1442594:                             r61 = r60.getCheckpointHours;
  1442595:                             r60 = _closure0_slot1;
  1442596:                             r60 = r61.bind(r55)(r60);
  1442597:                             _closure0_slot54 = r60;
  1442598:                             _closure0_slot55 = r45;
  1442599:                             _closure0_slot56 = r38;
  1442600:                             r60 = function() { // Original name: scheduleNext, environment: r58
  1442601:                                 _fun38105: for(var _fun38105_ip = 0; ; ) switch(_fun38105_ip) {
  1442602: case 0:
  1442603:                                     r3 = _closure0_slot56;
  1442604:                                     if(r3) { _fun38105_ip = 272; continue _fun38105 }
  1442605: case 13:
  1442606:                                     r4 = _env_r4_slot14;
  1442607:                                     r7 = r4.setIntervalBg;
  1442608:                                     r11 = _closure0_slot54;
  1442609:                                     r4 = global;
  1442610:                                     r9 = r4.Math;
  1442611:                                     r8 = r9.max;
  1442612:                                     r10 = r4.Math;
  1442613:                                     r6 = r10.round;
  1442614:                                     r6 = r6.bind(r10)(r11);
  1442615:                                     r0 = 1;
  1442616:                                     r9 = r8.bind(r9)(r0, r6);
  1442617:                                     r6 = r4.Date;
  1442618:                                     r8 = Object.create(r6.prototype);
  1442619:                                     r15 = r8;
  1442620:                                     r6 = new r16[r6](r15);
  1442621:                                     r8 = r6 instanceof Object ? r6 : r8;
  1442622:                                     r11 = r4.Math;
  1442623:                                     r10 = r11.floor;
  1442624:                                     r6 = r8.getHours;
  1442625:                                     r6 = r6.bind(r8)();
  1442626:                                     r6 = r6 / r9;
  1442627:                                     r6 = r10.bind(r11)(r6);
  1442628:                                     r6 = r6 + r0;
  1442629:                                     r1 = r6 * r9;
  1442630:                                     r6 = r4.Date;
  1442631:                                     r10 = Object.create(r6.prototype);
  1442632:                                     r15 = r10;
  1442633:                                     r14 = r8;
  1442634:                                     r6 = new r16[r6](r15, r14);
  1442635:                                     r6 = r6 instanceof Object ? r6 : r10;
  1442636:                                     r10 = r6.setMinutes;
  1442637:                                     r0 = 0;
  1442638:                                     r10 = r10.bind(r6)(r0, r0, r0);
  1442639:                                     r10 = r6.setHours;
  1442640:                                     r10 = r10.bind(r6)(r1);
  1442641:                                     r10 = r6 - r8;
  1442642:                                     r2 = 10000;
  1442643:                                     if(!(!(r10 < r2))) { _fun38105_ip = 197; continue _fun38105 }
  1442644: case 191:
  1442645:                                     r6 = r6 - r8;
  1442646:                                     _fun38105_ip = 253; continue _fun38105;
  1442647: case 197:
  1442648:                                     r10 = r1 + r9;
  1442649:                                     r4 = r4.Date;
  1442650:                                     r9 = Object.create(r4.prototype);
  1442651:                                     r15 = r9;
  1442652:                                     r14 = r8;
  1442653:                                     r4 = new r16[r4](r15, r14);
  1442654:                                     r4 = r4 instanceof Object ? r4 : r9;
  1442655:                                     r9 = r4.setMinutes;
  1442656:                                     r9 = r9.bind(r4)(r0, r0, r0);
  1442657:                                     r9 = r4.setHours;
  1442658:                                     r9 = r9.bind(r4)(r10);
  1442659:                                     r6 = r4 - r8;
  1442660: case 253:
  1442661:                                     r4 = function() { // Environment: r5
  1442662:                                         r5 = _env_r4_slot14;
  1442663:                                         r6 = r5.clearIntervalBg;
  1442664:                                         r5 = _closure0_slot55;
  1442665:                                         r1 = undefined;
  1442666:                                         r5 = r6.bind(r1)(r5);
  1442667:                                         r7 = _env_r4_slot152;
  1442668:                                         r6 = _closure0_slot1;
  1442669:                                         r5 = _closure0_slot2;
  1442670:                                         r6 = r7.bind(r1)(r6, r5);
  1442671:                                         r5 = r6.catch;
  1442672:                                         r4 = function(a0) { // Environment: r4
  1442673:                                             r2 = _env_r0_slot4;
  1442674:                                             r1 = r2.captureException;
  1442675:                                             r0 = a0;
  1442676:                                             r0 = r1.bind(r2)(r0);
  1442677:                                             return r0;
  1442678:                                         };
  1442679:                                         r4 = r5.bind(r6)(r4);
  1442680:                                         r3 = _closure0_slot57;
  1442681:                                         r0 = 0;
  1442682:                                         r2 = r3.bind(r0)();
  1442683:                                         return r1;
  1442684:                                     };
  1442685:                                     r3 = undefined;
  1442686:                                     r4 = r7.bind(r3)(r4, r6);
  1442687:                                     _closure0_slot55 = r4;
  1442688:                                     return r3;
  1442689: case 272:
  1442690:                                     r3 = undefined;
  1442691:                                     return r3;
  1442692:                                 }
  1442693:                             };
  1442694:                             _closure0_slot57 = r60;
  1442695:                             r60 = _closure0_slot57;
  1442696:                             r60 = r60.bind(r56)();
  1442697:                             r60 = _env_r59_slot132;
  1442698:                             r59 = r60.push;
  1442699:                             r58 = function() { // Environment: r58
  1442700:                                 r0 = true;
  1442701:                                 _closure0_slot56 = r0;
  1442702:                                 r2 = _env_r2_slot14;
  1442703:                                 r2 = r2.clearIntervalBg;
  1442704:                                 r1 = _closure0_slot55;
  1442705:                                 r0 = undefined;
  1442706:                                 r1 = r2.bind(r0)(r1);
  1442707:                                 return r0;
  1442708:                             };
  1442709:                             r58 = r59.bind(r60)(r58);
  1442710: case 4766:
  1442711:                             r58 = _closure1_slot19;
  1442712:                             r59 = _closure1_slot20;
  1442713:                             r59 = _env_r59_slot38;
  1442714:                             r60 = r59.getContributeSamplingReference;
  1442715:                             r59 = _closure0_slot1;
  1442716:                             r59 = r60.bind(r55)(r59);
  1442717:                             _closure0_slot59 = r59;
  1442718:                             r58 = _closure0_slot44;
  1442719:                             r58 = r58 % r43;
  1442720:                             r60 = r58 === r56;
  1442721:                             if(!(r58 === r56)) { _fun35908_ip = 4825; continue _fun35908 }
  1442722: case 4813:
  1442723:                             r58 = _closure1_slot19;
  1442724:                             r58 = _closure0_slot44;
  1442725:                             r60 = r58 < r39;
  1442726: case 4825:
  1442727:                             if(!r60) { _fun35908_ip = 4836; continue _fun35908 }
  1442728: case 4828:
  1442729:                             r58 = _closure1_slot19;
  1442730:                             r60 = _closure0_slot59;
  1442731: case 4836:
  1442732:                             r58 = _closure1_slot19;
  1442733:                             r59 = _closure1_slot20;
  1442734:                             _closure0_slot60 = r60;
  1442735:                             r60 = {};
  1442736:                             _env_r59_slot99 = r60;
  1442737:                             r59 = _env_r59_slot38;
  1442738:                             r60 = r59.getActiveFusionModes;
  1442739:                             r59 = _closure0_slot1;
  1442740:                             r59 = r60.bind(r55)(r59, r40);
  1442741:                             _closure0_slot61 = r59;
  1442742:                             r58 = _closure0_slot61;
  1442743:                             r58 = r58.location;
  1442744:                             if(!r58) { _fun35908_ip = 4975; continue _fun35908 }
  1442745: case 4890:
  1442746:                             r58 = _closure1_slot19;
  1442747:                             r59 = _closure1_slot20;
  1442748:                             r59 = _env_r59_slot31;
  1442749:                             r60 = r59.getRoute;
  1442750:                             r59 = _closure0_slot1;
  1442751:                             r59 = r60.bind(r55)(r59);
  1442752:                             r60 = r59.points;
  1442753:                             _closure0_slot62 = r60;
  1442754:                             r59 = r59.problem;
  1442755:                             _closure0_slot63 = r59;
  1442756:                             r58 = _closure0_slot63;
  1442757:                             if(!(r58 == r45)) { _fun35908_ip = 4962; continue _fun35908 }
  1442758: case 4945:
  1442759:                             r58 = _closure1_slot19;
  1442760:                             r58 = _closure0_slot62;
  1442761:                             r58 = r58.length;
  1442762:                             if(!(r58 === r56)) { _fun35908_ip = 4975; continue _fun35908 }
  1442763: case 4962:
  1442764:                             r58 = _closure1_slot19;
  1442765:                             r58 = _closure0_slot61;
  1442766:                             r58 = delete r58[r41];
  1442767: case 4975:
  1442768:                             r58 = _closure1_slot19;
  1442769:                             r59 = _closure1_slot20;
  1442770:                             r62 = r42.Object;
  1442771:                             r61 = r62.keys;
  1442772:                             r60 = _closure0_slot61;
  1442773:                             r60 = r61.bind(r62)(r60);
  1442774:                             r60 = r60.length;
  1442775:                             r60 = r60 > r56;
  1442776:                             _closure0_slot64 = r60;
  1442777:                             r59 = _env_r59_slot38;
  1442778:                             r60 = r59.getZooSystemBackup;
  1442779:                             r59 = _closure0_slot1;
  1442780:                             r59 = r60.bind(r55)(r59);
  1442781:                             _closure0_slot65 = r59;
  1442782:                             r60 = r42.Object;
  1442783:                             r59 = r60.entries;
  1442784:                             r58 = _closure0_slot61;
  1442785:                             r58 = r59.bind(r60)(r58);
  1442786:                             var _closure1_slot14 = r58;
  1442787:                             r59 = r58;
  1442788:                             r58 = r59[Symbol.iterator];
  1442789:                             r59 = r58().next;
  1442790:                             _closure1_slot14 = r59;
  1442791:                             var _closure1_slot13 = r58;
  1442792: case 5077:
  1442793:                             r59 = _closure1_slot14;
  1442794:                             r58 = _closure1_slot13;
  1442795:                             r59 = r59().value;
  1442796:                             _closure1_slot13 = r58;
  1442797:                             if(!(r58 !== r55)) { _fun35908_ip = 5360; continue _fun35908 }
  1442798: case 5100:
  1442799:                             _closure1_slot22 = r5;
  1442800:                             var _closure1_slot15 = r59;
  1442801:                             r58 = r59;
  1442802:                             r60 = r58[Symbol.iterator];
  1442803:                             r58 = r60().next;
  1442804:                             _closure1_slot15 = r58;
  1442805:                             var _closure1_slot16 = r55;
  1442806:                             r59 = r60;
  1442807:                             r58 = r58().value;
  1442808:                             r62 = r59;
  1442809:                             r59 = r62 === r55;
  1442810:                             if(r59) { _fun35908_ip = 5143; continue _fun35908 }
  1442811: case 5139:
  1442812:                             _closure1_slot16 = r58;
  1442813: case 5143:
  1442814:                             r60 = _closure1_slot19;
  1442815:                             r58 = _closure1_slot16;
  1442816:                             _env_r60_slot66 = r58;
  1442817:                             _closure1_slot16 = r55;
  1442818:                             r58 = r62;
  1442819:                             if(r59) { _fun35908_ip = 5199; continue _fun35908 }
  1442820: case 5165:
  1442821:                             r61 = _closure1_slot15;
  1442822:                             r60 = r62;
  1442823:                             r62 = r61().value;
  1442824:                             r61 = r60 === r55;
  1442825:                             r59 = r61;
  1442826:                             r58 = r60;
  1442827:                             if(r61) { _fun35908_ip = 5199; continue _fun35908 }
  1442828: case 5189:
  1442829:                             _closure1_slot16 = r62;
  1442830:                             r59 = r61;
  1442831:                             r58 = r60;
  1442832: case 5199:
  1442833:                             if(r59) { _fun35908_ip = 5205; continue _fun35908 }
  1442834: case 5202:
  1442835:                             r58.return();
  1442836: case 5205:
  1442837:                             r58 = _closure1_slot19;
  1442838:                             r59 = _closure1_slot20;
  1442839:                             r59 = _env_r59_slot30;
  1442840:                             r60 = r59.FUSION_CATEGORIES;
  1442841:                             r59 = _closure0_slot66;
  1442842:                             r59 = r60[r59];
  1442843:                             _closure0_slot67 = r59;
  1442844:                             r58 = _closure0_slot67;
  1442845:                             if(!r58) { _fun35908_ip = 5351; continue _fun35908 }
  1442846: case 5242:
  1442847:                             r58 = _closure1_slot19;
  1442848:                             r59 = async function(a0) { // Original name: _loop, environment: r58
  1442849:                                 r0 = undefined;
  1442850:                                 r2 = undefined;
  1442851:                                 r2 = arguments;
  1442852:                                 r4 = r2;
  1442853:                                 r3 = makeAsyncIterator;
  1442854:                                 r2 = function* (a0) { // Original name: ?anon_2__loop, environment: r2
  1442855:                                     r2 = a0;
  1442856:                                     var _closure1_slot0 = r2;
  1442857:                                     r0 = 0;
  1442858:                                     var _closure1_slot1 = r0;
  1442859:                                     r1 = function* (a0) { // Original name: ?anon_2__loop, environment: r1
  1442860:                                         _fun39636: for(var _fun39636_ip = 0; ; ) switch(_fun39636_ip) {
  1442861: case 0:
  1442862:                                             r0 = _closure1_slot1;
  1442863:                                             r2 = r0;
  1442864:                                             r4 = 2;
  1442865:                                             if(!(r0 !== r4)) { _fun39636_ip = 265; continue _fun39636 }
  1442866: case 20:
  1442867:                                             r0 = arguments[1];
  1442868:                                             r3 = a0;
  1442869:                                             r5 = r2;
  1442870:                                             r6 = 3;
  1442871:                                             if(!(r5 !== r6)) { _fun39636_ip = 232; continue _fun39636 }
  1442872: case 39: // try_start_0
  1442873:                                             r2 = r4;
  1442874:                                             _closure1_slot1 = r4;
  1442875:                                             r5 = 1;
  1442876:                                             if(!(r3 !== r5)) { _fun39636_ip = 212; continue _fun39636 }
  1442877: case 56:
  1442878:                                             if(!(r3 !== r4)) { _fun39636_ip = 193; continue _fun39636 }
  1442879: case 63:
  1442880:                                             r11 = _closure1_slot0;
  1442881:                                             var _closure2_slot0 = r11;
  1442882:                                             r8 = _closure0_slot65;
  1442883:                                             if(!r8) { _fun39636_ip = 178; continue _fun39636 }
  1442884: case 87:
  1442885:                                             r8 = r11.replaces;
  1442886:                                             if(!r8) { _fun39636_ip = 178; continue _fun39636 }
  1442887: case 96:
  1442888:                                             r9 = _closure0_slot24;
  1442889:                                             r8 = r9.find;
  1442890:                                             r7 = function(a0) { // Environment: r7
  1442891:                                                 r1 = a0;
  1442892:                                                 r2 = r1.name;
  1442893:                                                 r1 = _closure2_slot0;
  1442894:                                                 r1 = r1.replaces;
  1442895:                                                 r0 = r2 === r1;
  1442896:                                                 return r0;
  1442897:                                             };
  1442898:                                             r10 = r8.bind(r9)(r7);
  1442899:                                             r9 = null;
  1442900:                                             if(!(r10 != r9)) { _fun39636_ip = 178; continue _fun39636 }
  1442901: case 121:
  1442902:                                             r8 = _closure0_slot24;
  1442903:                                             r7 = r8.push;
  1442904:                                             r5 = {'name': null, 'sampleFrequencyMs': null};
  1442905:                                             r12 = r11.replaces;
  1442906:                                             r11 = 'System';
  1442907:                                             r11 = r11 + r12;
  1442908:                                             r5[0] = r11;
  1442909:                                             r11 = r10 == r9;
  1442910:                                             r9 = undefined;
  1442911:                                             if(r11) { _fun39636_ip = 169; continue _fun39636 }
  1442912: case 163:
  1442913:                                             r9 = r10.sampleFrequencyMs;
  1442914: case 169:
  1442915:                                             r5[1] = r9;
  1442916:                                             r5 = r7.bind(r8)(r5);
  1442917: case 178:
  1442918:                                             r2 = r6;
  1442919:                                             _closure1_slot1 = r6;
  1442920: case 185: // try_end0
  1442921:                                             r5 = {'value': undefined, 'done': true};
  1442922:                                             return r5;
  1442923: case 193: // try_start_1
  1442924:                                             r2 = r6;
  1442925:                                             _closure1_slot1 = r6;
  1442926: case 200: // try_end1
  1442927:                                             r5 = {'value': null, 'done': true};
  1442928:                                             r5[0] = r0;
  1442929:                                             return r5;
  1442930: case 212: // try_start_2
  1442931:                                             r2 = r6;
  1442932:                                             _closure1_slot1 = r6;
  1442933:                                             throw r0;
  1442934: case 221: // try_end2 // catch_target0 // catch_target1 // catch_target2
  1442935:                                             CatchBlockStart(arg_register=5);
  1442936:                                             r2 = r6;
  1442937:                                             _closure1_slot1 = r6;
  1442938:                                             throw r5;
  1442939: case 232:
  1442940:                                             r5 = 1;
  1442941:                                             if(!(r3 !== r5)) { _fun39636_ip = 263; continue _fun39636 }
  1442942: case 239:
  1442943:                                             if(!(r3 !== r4)) { _fun39636_ip = 251; continue _fun39636 }
  1442944: case 243:
  1442945:                                             r3 = {'value': undefined, 'done': true};
  1442946:                                             return r3;
  1442947: case 251:
  1442948:                                             r3 = {'value': null, 'done': true};
  1442949:                                             r3[0] = r0;
  1442950:                                             return r3;
  1442951: case 263:
  1442952:                                             throw r0;
  1442953: case 265:
  1442954:                                             r0 = 3;
  1442955:                                             r2 = r0;
  1442956:                                             _closure1_slot1 = r0;
  1442957:                                             r13 = 'Generator functions may not be called on executing generators';
  1442958:                                             r0 = throwTypeError(r14);
  1442959:                                         }
  1442960:                                     };
  1442961:                                     return r1;
  1442962:                                 };
  1442963:                                 r1 = this;
  1442964:                                 r2 = r3.bind(r0)(r2, r1, r4);
  1442965:                                 return r2;
  1442966:                             };
  1442967:                             _closure0_slot68 = r59;
  1442968:                             r58 = _closure0_slot67;
  1442969:                             r58 = r58.outputs;
  1442970:                             var _closure1_slot18 = r58;
  1442971:                             r59 = r58;
  1442972:                             r58 = r59[Symbol.iterator];
  1442973:                             r59 = r58().next;
  1442974:                             _closure1_slot18 = r59;
  1442975:                             var _closure1_slot17 = r58;
  1442976: case 5283:
  1442977:                             r59 = _closure1_slot18;
  1442978:                             r58 = _closure1_slot17;
  1442979:                             r59 = r59().value;
  1442980:                             _closure1_slot17 = r58;
  1442981:                             if(!(r58 !== r55)) { _fun35908_ip = 5351; continue _fun35908 }
  1442982: case 5303:
  1442983:                             r58 = _closure1_slot19;
  1442984:                             _closure1_slot22 = r4;
  1442985:                             _closure0_slot69 = r59;
  1442986:                             r59 = _closure0_slot68;
  1442987:                             r58 = _closure0_slot69;
  1442988:                             r59 = r59.bind(r55)(r58);
  1442989:                             _closure1_slot23 = r43;
  1442990:                             r2 = r5;
  1442991:                             _closure1_slot24 = r5;
  1442992: case 5339: // try_end11
  1442993:                             r58 = {'value': null, 'done': false};
  1442994:                             r58[0] = r59;
  1442995:                             return r58;
  1442996: case 5351: // try_start_12
  1442997:                             _closure1_slot22 = r56;
  1442998:                             _fun35908_ip = 5077; continue _fun35908;
  1442999: case 5360:
  1443000:                             r58 = _closure1_slot20;
  1443001:                             r59 = _closure0_slot135;
  1443002:                             r58 = r59.fn;
  1443003:                             if(!(r58 != r45)) { _fun35908_ip = 5382; continue _fun35908 }
  1443004: case 5377:
  1443005:                             r58 = r58.bind(r59)(r45);
  1443006: case 5382:
  1443007:                             r58 = _closure1_slot19;
  1443008:                             r59 = _closure1_slot20;
  1443009:                             r61 = _closure0_slot2;
  1443010:                             r60 = function(a0) {
  1443011:                                 _fun38110: for(var _fun38110_ip = 0; ; ) switch(_fun38110_ip) {
  1443012: case 0:
  1443013:                                     r3 = a0;
  1443014:                                     r2 = r3.recordingStream;
  1443015:                                     r0 = null;
  1443016:                                     r1 = r3;
  1443017:                                     if(!(r2 != r0)) { _fun38110_ip = 41; continue _fun38110 }
  1443018: case 18:
  1443019:                                     r2 = {};
  1443020:                                     r5 = r2;
  1443021:                                     r4 = r3;
  1443022:                                     r3 = copyDataProperties(r6, r5);
  1443023:                                     r0 = undefined;
  1443024:                                     r2['recordingStream'] = r0;
  1443025:                                     r1 = r2;
  1443026: case 41:
  1443027:                                     return r1;
  1443028:                                 }
  1443029:                             };
  1443030:                             r60 = r61.bind(r55)(r60);
  1443031:                             r60 = _env_r59_slot16;
  1443032:                             r62 = r60.createStream;
  1443033:                             r60 = _env_r59_slot38;
  1443034:                             r61 = r60.getStream;
  1443035:                             r60 = _closure0_slot1;
  1443036:                             r61 = r61.bind(r55)(r60);
  1443037:                             r60 = function(a0) { // Environment: r58
  1443038:                                 _fun38111: for(var _fun38111_ip = 0; ; ) switch(_fun38111_ip) {
  1443039: case 0:
  1443040:                                     NewInnerEnvironmentToken(dest_register=4, parent_register=3, number_of_slots=2);
  1443041:                                     r5 = a0;
  1443042:                                     _env_r4_slot0 = r5;
  1443043:                                     r7 = r5.state;
  1443044:                                     r6 = 'streaming';
  1443045:                                     if(!(r7 === r6)) { _fun38111_ip = 147; continue _fun38111 }
  1443046: case 30:
  1443047:                                     r7 = _env_r3_slot59;
  1443048:                                     r9 = r7.extraTags;
  1443049:                                     r8 = r9.add;
  1443050:                                     r7 = 'Stream';
  1443051:                                     r7 = r8.bind(r9)(r7);
  1443052:                                     r7 = r5.sessionId;
  1443053:                                     r1 = null;
  1443054:                                     if(!(r7 != r1)) { _fun38111_ip = 85; continue _fun38111 }
  1443055: case 69:
  1443056:                                     r8 = _closure0_slot2;
  1443057:                                     r2 = undefined;
  1443058:                                     r7 = function(a0) { // Environment: r4
  1443059:                                         _fun39136: for(var _fun39136_ip = 0; ; ) switch(_fun39136_ip) {
  1443060: case 0:
  1443061:                                             r3 = a0;
  1443062:                                             r1 = r3.recordingStream;
  1443063:                                             r0 = null;
  1443064:                                             r0 = r1 == r0;
  1443065:                                             r5 = undefined;
  1443066:                                             if(r0) { _fun39136_ip = 26; continue _fun39136 }
  1443067: case 20:
  1443068:                                             r5 = r1.sessionId;
  1443069: case 26:
  1443070:                                             r4 = _env_r1_slot0;
  1443071:                                             r2 = r4.sessionId;
  1443072:                                             r1 = r3;
  1443073:                                             if(!(r5 !== r2)) { _fun39136_ip = 83; continue _fun39136 }
  1443074: case 46:
  1443075:                                             r2 = {};
  1443076:                                             r7 = r2;
  1443077:                                             r6 = r3;
  1443078:                                             r3 = copyDataProperties(r8, r7);
  1443079:                                             r3 = {'sessionId': null};
  1443080:                                             r4 = r4.sessionId;
  1443081:                                             r3[0] = r4;
  1443082:                                             r2['recordingStream'] = r3;
  1443083:                                             r1 = r2;
  1443084: case 83:
  1443085:                                             return r1;
  1443086:                                         }
  1443087:                                     };
  1443088:                                     r7 = r8.bind(r2)(r7);
  1443089: case 85:
  1443090:                                     r7 = _env_r3_slot139;
  1443091:                                     r7 = r7.length;
  1443092:                                     r0 = 0;
  1443093:                                     if(!(r7 > r0)) { _fun38111_ip = 147; continue _fun38111 }
  1443094: case 100:
  1443095:                                     r7 = r5.sessionId;
  1443096:                                     if(!(r7 != r1)) { _fun38111_ip = 147; continue _fun38111 }
  1443097: case 110:
  1443098:                                     r11 = _env_r3_slot139;
  1443099:                                     r7 = new Array(0);
  1443100:                                     r12 = r7;
  1443101:                                     r10 = 0;
  1443102:                                     r0 = arraySpread(r13, r12, r11);
  1443103:                                     _env_r4_slot1 = r7;
  1443104:                                     r6 = _closure0_slot2;
  1443105:                                     r1 = undefined;
  1443106:                                     r4 = function(a0) { // Environment: r4
  1443107:                                         _fun39137: for(var _fun39137_ip = 0; ; ) switch(_fun39137_ip) {
  1443108: case 0:
  1443109:                                             r0 = a0;
  1443110:                                             r7 = undefined;
  1443111:                                             r10 = undefined;
  1443112:                                             r9 = undefined;
  1443113:                                             r8 = undefined;
  1443114:                                             r1 = _env_r11_slot1;
  1443115:                                             r6 = r1;
  1443116:                                             r2 = r6[Symbol.iterator];
  1443117:                                             r6 = r2().next;
  1443118:                                             r4 = 'Stream';
  1443119:                                             r3 = null;
  1443120: case 33:
  1443121:                                             r12 = r6;
  1443122:                                             r15 = r12().value;
  1443123:                                             r12 = r2;
  1443124:                                             if(!(r12 !== r7)) { _fun39137_ip = 234; continue _fun39137 }
  1443125: case 50: // try_start_0
  1443126:                                             r10 = r15;
  1443127:                                             r12 = _env_r1_slot38;
  1443128:                                             r14 = r12.getRecording;
  1443129:                                             r13 = r0;
  1443130:                                             r13 = r14.bind(r7)(r13, r15);
  1443131:                                             r9 = r13;
  1443132:                                             if(!(r13 != r3)) { _fun39137_ip = 222; continue _fun39137 }
  1443133: case 82:
  1443134:                                             r13 = r9;
  1443135:                                             r13 = r13.stream;
  1443136:                                             if(!(r13 == r3)) { _fun39137_ip = 222; continue _fun39137 }
  1443137: case 98:
  1443138:                                             r13 = r9;
  1443139:                                             r17 = r13.tags;
  1443140:                                             if(!(r17 == r3)) { _fun39137_ip = 114; continue _fun39137 }
  1443141: case 110:
  1443142:                                             r17 = new Array(0);
  1443143: case 114:
  1443144:                                             r8 = r17;
  1443145:                                             r15 = r12.updateRecording;
  1443146:                                             r14 = r0;
  1443147:                                             r13 = r10;
  1443148:                                             r12 = {};
  1443149:                                             r20 = r9;
  1443150:                                             r21 = r12;
  1443151:                                             r16 = copyDataProperties(r22, r21);
  1443152:                                             r16 = {'sessionId': null};
  1443153:                                             r18 = _env_r11_slot0;
  1443154:                                             r18 = r18.sessionId;
  1443155:                                             r16[0] = r18;
  1443156:                                             r12['stream'] = r16;
  1443157:                                             r16 = r17.includes;
  1443158:                                             r16 = r16.bind(r17)(r4);
  1443159:                                             r17 = r8;
  1443160:                                             if(r16) { _fun39137_ip = 206; continue _fun39137 }
  1443161: case 183:
  1443162:                                             r16 = new Array(1);
  1443163:                                             r21 = r16;
  1443164:                                             r20 = r17;
  1443165:                                             r19 = 0;
  1443166:                                             r18 = arraySpread(r22, r21, r20);
  1443167:                                             r16[18] = r4;
  1443168:                                             _fun39137_ip = 209; continue _fun39137;
  1443169: case 206:
  1443170:                                             r16 = r17;
  1443171: case 209:
  1443172:                                             r12['tags'] = r16;
  1443173:                                             r0 = r15.bind(r7)(r14, r13, r12);
  1443174: case 222:
  1443175:                                             _fun39137_ip = 33; continue _fun39137;
  1443176: case 227: // try_end0 // catch_target0
  1443177:                                             CatchBlockStart(arg_register=1);
  1443178:                                             r2.return();
  1443179:                                             throw r1;
  1443180: case 234:
  1443181:                                             return r0;
  1443182:                                         }
  1443183:                                     };
  1443184:                                     r4 = r6.bind(r1)(r4);
  1443185: case 147:
  1443186:                                     r4 = _env_r3_slot135;
  1443187:                                     r3 = r4.fn;
  1443188:                                     r1 = null;
  1443189:                                     if(!(r3 != r1)) { _fun38111_ip = 167; continue _fun38111 }
  1443190: case 162:
  1443191:                                     r3 = r3.bind(r4)(r5);
  1443192: case 167:
  1443193:                                     r1 = undefined;
  1443194:                                     return r1;
  1443195:                                 }
  1443196:                             };
  1443197:                             r60 = r62.bind(r55)(r61, r60);
  1443198:                             _env_r59_slot134 = r60;
  1443199:                             r60 = _env_r59_slot63;
  1443200:                             r60 = r60.createMeshtasticStreamer;
  1443201:                             r59 = _env_r59_slot38;
  1443202:                             r61 = r59.getMeshtastic;
  1443203:                             r59 = _closure0_slot1;
  1443204:                             r59 = r61.bind(r55)(r59);
  1443205:                             r59 = r60.bind(r55)(r59);
  1443206:                             _closure0_slot70 = r59;
  1443207:                             r58 = _closure0_slot70;
  1443208:                             if(!(r58 != r45)) { _fun35908_ip = 5521; continue _fun35908 }
  1443209: case 5494:
  1443210:                             r58 = _closure1_slot19;
  1443211:                             r59 = _closure1_slot20;
  1443212:                             r60 = _env_r59_slot132;
  1443213:                             r59 = r60.push;
  1443214:                             r58 = function() { // Environment: r58
  1443215:                                 r1 = _closure0_slot70;
  1443216:                                 r0 = r1.stop;
  1443217:                                 r0 = r0.bind(r1)();
  1443218:                                 return r0;
  1443219:                             };
  1443220:                             r58 = r59.bind(r60)(r58);
  1443221: case 5521:
  1443222:                             r58 = _closure1_slot19;
  1443223:                             r59 = _closure1_slot20;
  1443224:                             r60 = _env_r59_slot15;
  1443225:                             r64 = r60.internalStartRecording;
  1443226:                             r63 = _closure0_slot24;
  1443227:                             r60 = _env_r59_slot38;
  1443228:                             r61 = r60.getUniqueDeviceId;
  1443229:                             r60 = _closure0_slot1;
  1443230:                             r62 = r61.bind(r55)(r60);
  1443231:                             r60 = _env_r59_slot38;
  1443232:                             r61 = r60.getUncalibrated;
  1443233:                             r60 = _closure0_slot1;
  1443234:                             r61 = r61.bind(r55)(r60);
  1443235:                             r60 = _closure0_slot40;
  1443236:                             r87 = _env_r59_slot100;
  1443237:                             r86 = _closure0_slot35;
  1443238:                             r85 = _closure0_slot36;
  1443239:                             r59 = _env_r59_slot38;
  1443240:                             r65 = r59.getUniqueDeviceId;
  1443241:                             r59 = _closure0_slot1;
  1443242:                             r84 = r65.bind(r55)(r59);
  1443243:                             r83 = _closure0_slot39;
  1443244:                             r82 = _closure0_slot40;
  1443245:                             r81 = _closure0_slot41;
  1443246:                             r80 = _closure0_slot42;
  1443247:                             r79 = _closure0_slot43;
  1443248:                             r78 = _closure0_slot48;
  1443249:                             r77 = _closure0_slot45;
  1443250:                             if(!r77) { _fun35908_ip = 5664; continue _fun35908 }
  1443251: case 5647:
  1443252:                             r58 = _closure1_slot19;
  1443253:                             r58 = _closure0_slot48;
  1443254:                             r58 = r58.length;
  1443255:                             r77 = r58 > r56;
  1443256: case 5664:
  1443257:                             r65 = _closure1_slot19;
  1443258:                             r58 = _closure1_slot20;
  1443259:                             r58 = _closure0_slot38;
  1443260:                             r67 = r58.areNotificationsEnabledForStudy;
  1443261:                             r59 = _env_r65_slot1;
  1443262:                             r66 = _env_r65_slot17;
  1443263:                             r68 = r66 == r45;
  1443264:                             r58 = undefined;
  1443265:                             if(r68) { _fun35908_ip = 5705; continue _fun35908 }
  1443266: case 5699:
  1443267:                             r58 = r66.studyId;
  1443268: case 5705:
  1443269:                             r100 = function() {
  1443270:                                 r6 = _env_r3_slot155;
  1443271:                                 r12 = _env_r2_slot0;
  1443272:                                 r11 = _env_r2_slot1;
  1443273:                                 r10 = _env_r2_slot2;
  1443274:                                 r8 = _env_r2_slot9;
  1443275:                                 r13 = undefined;
  1443276:                                 r9 = false;
  1443277:                                 r7 = false;
  1443278:                                 r2 = r14[r6](r13, r12, r11, r10, r9, r8, r7);
  1443279:                                 return r2;
  1443280:                             };
  1443281:                             r65 = _closure1_slot19;
  1443282:                             r66 = _closure1_slot20;
  1443283:                             r99 = r67.bind(r55)(r59, r58);
  1443284:                             r98 = _env_r65_slot60;
  1443285:                             r58 = _env_r66_slot38;
  1443286:                             r59 = r58.getHumanReadableTimestampsFormat;
  1443287:                             r58 = _env_r65_slot1;
  1443288:                             r97 = r59.bind(r55)(r58);
  1443289:                             r96 = _env_r65_slot46;
  1443290:                             r95 = _env_r65_slot47;
  1443291:                             r93 = _env_r65_slot1;
  1443292:                             r92 = _env_r65_slot61;
  1443293:                             r91 = _env_r65_slot65;
  1443294:                             r90 = _env_r65_slot17;
  1443295:                             r89 = _env_r66_slot134;
  1443296:                             r88 = _env_r65_slot70;
  1443297:                             r111 = 0;
  1443298:                             r110 = r86;
  1443299:                             r109 = r85;
  1443300:                             r108 = r84;
  1443301:                             r107 = r83;
  1443302:                             r106 = r82;
  1443303:                             r105 = r81;
  1443304:                             r104 = r80;
  1443305:                             r103 = r79;
  1443306:                             r102 = r78;
  1443307:                             r101 = r77;
  1443308:                             r94 = 0;
  1443309:                             r59 = r112[r87](r111, r110, r109, r108, r107, r106, r105, r104, r103, r102, r101, r100, r99, r98, r97, r96, r95, r94, r93, r92, r91, r90, r89, r88);
  1443310:                             r58 = {'httpPush': null, 'stream': null, 'mqttPush': null, 'mqttSubscribe': null, 'subscription': null, 'customerId': null, 'rulesEnabled': null, 'numRules': null, 'numDecoders': null, 'startOnBoot': null, 'isInStudy': null, 'standardise': null, 'uncalibrated': null, 'sensorZoo': null, 'ignoringBatteryOptimizations': null};
  1443311:                             r67 = _env_r65_slot35;
  1443312:                             r67 = r67.enabled;
  1443313:                             r58[0] = r67;
  1443314:                             r66 = _env_r66_slot134;
  1443315:                             r66 = r66 != r45;
  1443316:                             r58[1] = r66;
  1443317:                             r66 = _env_r65_slot36;
  1443318:                             r66 = r66.enabled;
  1443319:                             r58[2] = r66;
  1443320:                             r65 = _env_r65_slot36;
  1443321:                             r67 = r65.subscribeEnabled;
  1443322:                             if(!r67) { _fun35908_ip = 5906; continue _fun35908 }
  1443323: case 5874:
  1443324:                             r65 = _closure1_slot19;
  1443325:                             r65 = _env_r65_slot36;
  1443326:                             r66 = r65.subscribeTopics;
  1443327:                             r68 = r66 == r45;
  1443328:                             r65 = undefined;
  1443329:                             if(r68) { _fun35908_ip = 5902; continue _fun35908 }
  1443330: case 5897:
  1443331:                             r65 = r66.length;
  1443332: case 5902:
  1443333:                             r67 = r65 > r56;
  1443334: case 5906:
  1443335:                             r65 = _closure1_slot19;
  1443336:                             r66 = _closure1_slot20;
  1443337:                             r58[3] = r67;
  1443338:                             r67 = _env_r65_slot37;
  1443339:                             r58[4] = r67;
  1443340:                             r67 = _env_r65_slot38;
  1443341:                             r58[5] = r67;
  1443342:                             r67 = _env_r65_slot45;
  1443343:                             r58[6] = r67;
  1443344:                             r67 = _env_r65_slot48;
  1443345:                             r67 = r67.length;
  1443346:                             r58[7] = r67;
  1443347:                             r67 = _env_r66_slot38;
  1443348:                             r68 = r67.getCustomDecoders;
  1443349:                             r67 = _env_r65_slot1;
  1443350:                             r67 = r68.bind(r55)(r67);
  1443351:                             r67 = r67.length;
  1443352:                             r58[8] = r67;
  1443353:                             r67 = _env_r66_slot38;
  1443354:                             r68 = r67.getRecordOnBoot;
  1443355:                             r67 = _env_r65_slot1;
  1443356:                             r67 = r68.bind(r55)(r67);
  1443357:                             r58[9] = r67;
  1443358:                             r67 = _env_r65_slot17;
  1443359:                             r67 = r67 != r45;
  1443360:                             r58[10] = r67;
  1443361:                             r67 = _env_r65_slot40;
  1443362:                             r58[11] = r67;
  1443363:                             r66 = _env_r66_slot38;
  1443364:                             r67 = r66.getUncalibrated;
  1443365:                             r66 = _env_r65_slot1;
  1443366:                             r66 = r67.bind(r55)(r66);
  1443367:                             r58[12] = r66;
  1443368:                             r66 = _env_r65_slot64;
  1443369:                             r58[13] = r66;
  1443370:                             r65 = _env_r65_slot11;
  1443371:                             r58[14] = r65;
  1443372:                             r111 = undefined;
  1443373:                             r110 = r63;
  1443374:                             r109 = r62;
  1443375:                             r108 = r61;
  1443376:                             r107 = r60;
  1443377:                             r106 = r59;
  1443378:                             r105 = r58;
  1443379:                             r59 = r112[r64](r111, r110, r109, r108, r107, r106, r105);
  1443380:                             _closure1_slot23 = r44;
  1443381:                             r2 = r5;
  1443382:                             _closure1_slot24 = r5;
  1443383: case 6100: // try_end12
  1443384:                             r58 = {'value': null, 'done': false};
  1443385:                             r58[0] = r59;
  1443386:                             return r58;
  1443387: case 6112: // try_start_13
  1443388:                             r58 = _closure1_slot20;
  1443389:                             r58 = _closure0_slot13;
  1443390:                             r59 = r58.Alert;
  1443391:                             r58 = r59.alert;
  1443392:                             r58 = r58.bind(r59)(r46, r47);
  1443393:                             r2 = r7;
  1443394:                             _closure1_slot24 = r7;
  1443395: case 6143: // try_end13
  1443396:                             r58 = {'value': undefined, 'done': true};
  1443397:                             return r58;
  1443398: case 6151: // try_start_14
  1443399:                             r2 = r7;
  1443400:                             _closure1_slot24 = r7;
  1443401: case 6158: // try_end14
  1443402:                             r58 = {'value': null, 'done': true};
  1443403:                             r58[0] = r0;
  1443404:                             return r58;
  1443405: case 6170: // try_start_15
  1443406:                             r2 = r7;
  1443407:                             _closure1_slot24 = r7;
  1443408:                             throw r0;
  1443409: case 6179:
  1443410:                             if(!(r3 !== r5)) { _fun35908_ip = 6922; continue _fun35908 }
  1443411: case 6186:
  1443412:                             if(!(r3 !== r4)) { _fun35908_ip = 6903; continue _fun35908 }
  1443413: case 6193:
  1443414:                             var _closure1_slot20 = r48;
  1443415:                             var _closure1_slot19 = r66;
  1443416:                             r58 = _closure1_slot0;
  1443417:                             var _closure1_slot0 = r58;
  1443418:                             r60 = _closure1_slot1;
  1443419:                             var _closure1_slot1 = r60;
  1443420:                             r58 = _closure1_slot2;
  1443421:                             var _closure1_slot2 = r58;
  1443422:                             r58 = _closure1_slot3;
  1443423:                             var _closure1_slot3 = r58;
  1443424:                             r58 = _closure1_slot4;
  1443425:                             var _closure1_slot4 = r58;
  1443426:                             r58 = _closure1_slot5;
  1443427:                             var _closure1_slot5 = r58;
  1443428:                             r58 = _closure1_slot6;
  1443429:                             var _closure1_slot6 = r58;
  1443430:                             r58 = _closure1_slot7;
  1443431:                             var _closure1_slot7 = r58;
  1443432:                             r59 = _closure1_slot8;
  1443433:                             var _closure1_slot8 = r59;
  1443434:                             r59 = _closure1_slot9;
  1443435:                             var _closure1_slot9 = r59;
  1443436:                             r59 = _closure1_slot10;
  1443437:                             var _closure1_slot10 = r59;
  1443438:                             var _closure1_slot11 = r55;
  1443439:                             var _closure1_slot12 = r55;
  1443440:                             var _closure1_slot13 = r55;
  1443441:                             var _closure1_slot14 = r55;
  1443442:                             var _closure1_slot15 = r55;
  1443443:                             var _closure1_slot16 = r55;
  1443444:                             var _closure1_slot17 = r55;
  1443445:                             var _closure1_slot18 = r55;
  1443446:                             var _closure1_slot19 = r55;
  1443447:                             var _closure1_slot20 = r55;
  1443448:                             var _closure1_slot21 = r55;
  1443449:                             var _closure1_slot22 = r55;
  1443450:                             var _closure1_slot23 = r55;
  1443451:                             var _closure1_slot24 = r55;
  1443452:                             var _closure1_slot25 = r55;
  1443453:                             var _closure1_slot26 = r55;
  1443454:                             var _closure1_slot27 = r55;
  1443455:                             var _closure1_slot28 = r55;
  1443456:                             var _closure1_slot29 = r55;
  1443457:                             var _closure1_slot30 = r55;
  1443458:                             var _closure1_slot31 = r55;
  1443459:                             var _closure1_slot32 = r55;
  1443460:                             var _closure1_slot33 = r55;
  1443461:                             var _closure1_slot34 = r55;
  1443462:                             var _closure1_slot35 = r55;
  1443463:                             var _closure1_slot36 = r55;
  1443464:                             var _closure1_slot37 = r55;
  1443465:                             var _closure1_slot38 = r55;
  1443466:                             var _closure1_slot39 = r55;
  1443467:                             var _closure1_slot40 = r55;
  1443468:                             var _closure1_slot41 = r55;
  1443469:                             var _closure1_slot42 = r55;
  1443470:                             var _closure1_slot43 = r55;
  1443471:                             var _closure1_slot44 = r55;
  1443472:                             var _closure1_slot45 = r55;
  1443473:                             var _closure1_slot46 = r55;
  1443474:                             var _closure1_slot47 = r55;
  1443475:                             var _closure1_slot48 = r55;
  1443476:                             var _closure1_slot49 = r55;
  1443477:                             var _closure1_slot50 = r55;
  1443478:                             var _closure1_slot51 = r55;
  1443479:                             var _closure1_slot52 = r55;
  1443480:                             var _closure1_slot53 = r55;
  1443481:                             var _closure1_slot54 = r55;
  1443482:                             var _closure1_slot55 = r55;
  1443483:                             var _closure1_slot56 = r55;
  1443484:                             var _closure1_slot57 = r55;
  1443485:                             var _closure1_slot58 = r55;
  1443486:                             var _closure1_slot59 = r55;
  1443487:                             var _closure1_slot60 = r55;
  1443488:                             var _closure1_slot61 = r55;
  1443489:                             var _closure1_slot62 = r55;
  1443490:                             var _closure1_slot63 = r55;
  1443491:                             var _closure1_slot64 = r55;
  1443492:                             var _closure1_slot65 = r55;
  1443493:                             var _closure1_slot66 = r55;
  1443494:                             var _closure1_slot67 = r55;
  1443495:                             var _closure1_slot68 = r55;
  1443496:                             var _closure1_slot69 = r55;
  1443497:                             var _closure1_slot70 = r55;
  1443498:                             var _closure1_slot71 = r55;
  1443499:                             var _closure1_slot72 = r55;
  1443500:                             var _closure1_slot73 = r55;
~~~

### Checkpoint scheduler and recording-state callback — pseudo-source 1,443,500–1,444,150

~~~text
  1443500:                             var _closure1_slot73 = r55;
  1443501:                             var _closure1_slot74 = r55;
  1443502:                             var _closure1_slot75 = r55;
  1443503:                             var _closure1_slot76 = r55;
  1443504:                             r59 = _closure0_slot175;
  1443505:                             r59 = r59.bind(r56)(r60);
  1443506:                             if(r59) { _fun35908_ip = 6793; continue _fun35908 }
  1443507: case 6575:
  1443508:                             if(!r58) { _fun35908_ip = 6588; continue _fun35908 }
  1443509: case 6578:
  1443510:                             r59 = _closure0_slot72;
  1443511:                             if(r59) { _fun35908_ip = 6753; continue _fun35908 }
  1443512: case 6588:
  1443513:                             r59 = _closure0_slot13;
  1443514:                             r65 = r59.Alert;
  1443515:                             r64 = r65.alert;
  1443516:                             r59 = _closure0_slot29;
  1443517:                             r61 = r59.i18n;
  1443518:                             r59 = r61.t;
  1443519:                             r63 = r59.bind(r61)(r52);
  1443520:                             r59 = _closure0_slot29;
  1443521:                             r61 = r59.i18n;
  1443522:                             r59 = r61.t;
  1443523:                             r109 = r59.bind(r61)(r51);
  1443524:                             r59 = {'text': null, 'style': 'cancel'};
  1443525:                             r61 = _closure0_slot29;
  1443526:                             r67 = r61.i18n;
  1443527:                             r61 = r67.t;
  1443528:                             r61 = r61.bind(r67)(r50);
  1443529:                             r59[0] = r61;
  1443530:                             r61 = new Array(2);
  1443531:                             r61[0] = r59;
  1443532:                             r59 = {'text': null, 'onPress': null};
  1443533:                             r67 = _closure0_slot29;
  1443534:                             r68 = r67.i18n;
  1443535:                             r67 = r68.t;
  1443536:                             r67 = r67.bind(r68)(r49);
  1443537:                             r59[0] = r67;
  1443538:                             r66 = function() { // Original name: onPress, environment: r66
  1443539:                                 r4 = _closure1_slot8;
  1443540:                                 r3 = r4.navigate;
  1443541:                                 r2 = 'Subscribe';
  1443542:                                 r1 = {'logReason': 'Clicked upgrade from recording limit reached'};
  1443543:                                 r1 = r3.bind(r4)(r2, r1);
  1443544:                                 r0 = undefined;
  1443545:                                 return r0;
  1443546:                             };
  1443547:                             r59[1] = r66;
  1443548:                             r61[1] = r59;
  1443549:                             r107 = {'cancelable': false};
  1443550:                             r111 = r65;
  1443551:                             r110 = r63;
  1443552:                             r108 = r61;
  1443553:                             r59 = r112[r64](r111, r110, r109, r108, r107);
  1443554:                             r2 = r7;
  1443555:                             _closure1_slot24 = r7;
  1443556: case 6745: // try_end15
  1443557:                             r59 = {'value': undefined, 'done': true};
  1443558:                             return r59;
  1443559: case 6753: // try_start_16
  1443560:                             r59 = _closure0_slot18;
  1443561:                             r61 = r59.sendMessage;
  1443562:                             r59 = {'alert': 'Maximum number of stored recordings, delete recordings or upgrade to paid.'};
  1443563:                             r59 = r61.bind(r55)(r59);
  1443564:                             r2 = r7;
  1443565:                             _closure1_slot24 = r7;
  1443566: case 6785: // try_end16
  1443567:                             r59 = {'value': undefined, 'done': true};
  1443568:                             return r59;
  1443569: case 6793: // try_start_17
  1443570:                             r59 = _closure0_slot172;
  1443571:                             r59 = r59.bind(r56)(r60);
  1443572:                             if(!r59) { _fun35908_ip = 6866; continue _fun35908 }
  1443573: case 6805:
  1443574:                             if(r58) { _fun35908_ip = 6866; continue _fun35908 }
  1443575: case 6808:
  1443576:                             r58 = _closure0_slot13;
  1443577:                             r61 = r58.Alert;
  1443578:                             r60 = r61.alert;
  1443579:                             r58 = _closure0_slot29;
  1443580:                             r59 = r58.i18n;
  1443581:                             r58 = r59.t;
  1443582:                             r59 = r58.bind(r59)(r54);
  1443583:                             r58 = _closure0_slot29;
  1443584:                             r62 = r58.i18n;
  1443585:                             r58 = r62.t;
  1443586:                             r58 = r58.bind(r62)(r53);
  1443587:                             r58 = r60.bind(r61)(r59, r58);
  1443588: case 6866:
  1443589:                             r58 = _closure0_slot14;
  1443590:                             r58 = r58.isIgnoringBatteryOptimizations;
  1443591:                             r59 = r58.bind(r55)();
  1443592:                             _closure1_slot23 = r5;
  1443593:                             r2 = r5;
  1443594:                             _closure1_slot24 = r5;
  1443595: case 6891: // try_end17
  1443596:                             r58 = {'value': null, 'done': false};
  1443597:                             r58[0] = r59;
  1443598:                             return r58;
  1443599: case 6903: // try_start_18
  1443600:                             r2 = r7;
  1443601:                             _closure1_slot24 = r7;
  1443602: case 6910: // try_end18
  1443603:                             r58 = {'value': null, 'done': true};
  1443604:                             r58[0] = r0;
  1443605:                             return r58;
  1443606: case 6922: // try_start_19
  1443607:                             r2 = r7;
  1443608:                             _closure1_slot24 = r7;
  1443609:                             throw r0;
  1443610: case 6931: // try_end19 // catch_target0 // catch_target1 // catch_target2 // catch_target3 // catch_target4 // catch_target5 // catch_target6 // catch_target7 // catch_target8 // catch_target9 // catch_target10 // catch_target11 // catch_target12 // catch_target13 // catch_target14 // catch_target15 // catch_target16 // catch_target17 // catch_target18 // catch_target19
  1443611:                             CatchBlockStart(arg_register=58);
  1443612:                             r6 = r58;
  1443613:                             var _closure1_slot21 = r58;
  1443614:                             r58 = _closure1_slot22;
  1443615:                             if(!(r56 !== r58)) { _fun35908_ip = 6970; continue _fun35908 }
  1443616: case 6948:
  1443617:                             if(!(r5 !== r58)) { _fun35908_ip = 6961; continue _fun35908 }
  1443618: case 6952:
  1443619:                             _closure1_slot23 = r57;
  1443620:                             _fun35908_ip = 233; continue _fun35908;
  1443621: case 6961:
  1443622:                             _closure1_slot23 = r7;
  1443623:                             _fun35908_ip = 233; continue _fun35908;
  1443624: case 6970:
  1443625:                             r2 = r7;
  1443626:                             _closure1_slot24 = r7;
  1443627:                             throw r6;
  1443628: case 6979:
  1443629:                             if(!(r3 !== r5)) { _fun35908_ip = 7007; continue _fun35908 }
  1443630: case 6983:
  1443631:                             if(!(r3 !== r4)) { _fun35908_ip = 6995; continue _fun35908 }
  1443632: case 6987:
  1443633:                             r3 = {'value': undefined, 'done': true};
  1443634:                             return r3;
  1443635: case 6995:
  1443636:                             r3 = {'value': null, 'done': true};
  1443637:                             r3[0] = r0;
  1443638:                             return r3;
  1443639: case 7007:
  1443640:                             throw r0;
  1443641: case 7009:
  1443642:                             r0 = 3;
  1443643:                             r2 = r0;
  1443644:                             _closure1_slot24 = r0;
  1443645:                             r110 = 'Generator functions may not be called on executing generators';
  1443646:                             r0 = throwTypeError(r111);
  1443647:                         }
  1443648:                     };
  1443649:                     return r1;
  1443650:                 };
  1443651:                 r1 = this;
  1443652:                 r1 = r3.bind(r0)(r2, r1, r4);
  1443653:                 return r1;
  1443654:             };
  1443655:             var _closure0_slot149 = r7;
  1443656:             r7 = function() { // Original name: writePerSegmentFiles, environment: r6
  1443657:                 r1 = global;
  1443658:                 r2 = r1.Promise;
  1443659:                 r1 = r2.all;
  1443660:                 r4 = _closure0_slot141;
  1443661:                 r3 = r4.map;
  1443662:                 r0 = function(a0) { // Environment: r0
  1443663:                     r0 = a0;
  1443664:                     r2 = _closure0_slot19;
  1443665:                     r2 = r2.default;
  1443666:                     r4 = r2.fs;
  1443667:                     r3 = r4.createFile;
  1443668:                     r13 = _closure0_slot71;
  1443669:                     r1 = _closure0_slot15;
  1443670:                     r11 = r1.curFileDir;
  1443671:                     r9 = r0.name;
  1443672:                     r1 = global;
  1443673:                     r1 = r1.HermesInternal;
  1443674:                     r5 = r1.concat;
  1443675:                     r2 = '/';
  1443676:                     r14 = '';
  1443677:                     r12 = r2;
  1443678:                     r10 = r2;
  1443679:                     r2 = r15[r5](r14, r13, r12, r11, r10, r9);
  1443680:                     r1 = r0.content;
  1443681:                     r0 = 'utf8';
  1443682:                     r0 = r3.bind(r4)(r2, r1, r0);
  1443683:                     return r0;
  1443684:                 };
  1443685:                 r0 = r3.bind(r4)(r0);
  1443686:                 r0 = r1.bind(r2)(r0);
  1443687:                 return r0;
  1443688:             };
  1443689:             var _closure0_slot150 = r7;
  1443690:             r7 = function(a0, a1) { // Original name: segmentTitle, environment: r6
  1443691:                 _fun21614: for(var _fun21614_ip = 0; ; ) switch(_fun21614_ip) {
  1443692: case 0:
  1443693:                     r1 = a0;
  1443694:                     r3 = r1.toString;
  1443695:                     r6 = r3.bind(r1)();
  1443696:                     r5 = r6.padStart;
  1443697:                     r3 = '0';
  1443698:                     r0 = 3;
  1443699:                     r7 = r5.bind(r6)(r0, r3);
  1443700:                     r6 = _closure0_slot133;
  1443701:                     r1 = null;
  1443702:                     if(!(r6 == r1)) { _fun21614_ip = 96; continue _fun21614 }
  1443703: case 44:
  1443704:                     r3 = a1;
  1443705:                     r4 = _closure0_slot38;
  1443706:                     r4 = r4.toDateString;
  1443707:                     r5 = global;
  1443708:                     r8 = r5.Date;
  1443709:                     r11 = r3.date;
  1443710:                     r5 = Object.create(r8.prototype);
  1443711:                     r12 = r5;
  1443712:                     r3 = new r13[r8](r12, r11);
  1443713:                     r2 = false;
  1443714:                     r1 = undefined;
  1443715:                     r3 = r3 instanceof Object ? r3 : r5;
  1443716:                     r6 = r4.bind(r1)(r3, r2);
  1443717: case 96:
  1443718:                     r3 = global;
  1443719:                     r3 = r3.HermesInternal;
  1443720:                     r5 = r3.concat;
  1443721:                     r4 = ' - ';
  1443722:                     r3 = '';
  1443723:                     r3 = r5.bind(r3)(r7, r4, r6);
  1443724:                     return r3;
  1443725:                 }
  1443726:             };
  1443727:             var _closure0_slot151 = r7;
  1443728:             r7 = async function(a0, a1) { // Original name: checkpoint, environment: r6
  1443729:                 r0 = undefined;
  1443730:                 r2 = undefined;
  1443731:                 r2 = arguments;
  1443732:                 r4 = r2;
  1443733:                 r3 = makeAsyncIterator;
  1443734:                 r2 = function* (a0, a1) { // Original name: ?anon_0_checkpoint, environment: r2
  1443735:                     r2 = a0;
  1443736:                     var _closure1_slot0 = r2;
  1443737:                     r2 = a1;
  1443738:                     var _closure1_slot1 = r2;
  1443739:                     r0 = 0;
  1443740:                     var _closure1_slot3 = r0;
  1443741:                     var _closure1_slot6 = r0;
  1443742:                     var _closure1_slot5 = r0;
  1443743:                     r1 = function* (a0, a1) { // Original name: ?anon_0_checkpoint, environment: r1
  1443744:                         _fun35909: for(var _fun35909_ip = 0; ; ) switch(_fun35909_ip) {
  1443745: case 0:
  1443746:                             r0 = _closure1_slot6;
  1443747:                             r2 = r0;
  1443748:                             r4 = 2;
  1443749:                             if(!(r0 !== r4)) { _fun35909_ip = 352; continue _fun35909 }
  1443750: case 20:
  1443751:                             r0 = a1;
  1443752:                             r3 = a0;
  1443753:                             r12 = r2;
  1443754:                             r7 = 3;
  1443755:                             r5 = 1;
  1443756:                             r11 = 0;
  1443757:                             r10 = undefined;
  1443758:                             r8 = null;
  1443759:                             if(!(r12 !== r7)) { _fun35909_ip = 322; continue _fun35909 }
  1443760: case 51: // try_start_0
  1443761:                             r2 = r4;
  1443762:                             _closure1_slot6 = r4;
  1443763:                             r12 = _closure1_slot3;
  1443764:                             if(!(r11 !== r12)) { _fun35909_ip = 166; continue _fun35909 }
  1443765: case 66:
  1443766:                             if(!(r5 !== r12)) { _fun35909_ip = 145; continue _fun35909 }
  1443767: case 70:
  1443768:                             if(!(r3 !== r5)) { _fun35909_ip = 136; continue _fun35909 }
  1443769: case 74:
  1443770:                             if(!(r3 !== r4)) { _fun35909_ip = 105; continue _fun35909 }
  1443771: case 78:
  1443772:                             _closure1_slot5 = r11;
  1443773:                             r12 = _closure1_slot2;
  1443774:                             _env_r12_slot140 = r8;
  1443775:                             r2 = r7;
  1443776:                             _closure1_slot6 = r7;
  1443777: case 97: // try_end0
  1443778:                             r12 = {'value': undefined, 'done': true};
  1443779:                             return r12;
  1443780: case 105: // try_start_1
  1443781:                             _closure1_slot5 = r11;
  1443782:                             r12 = _closure1_slot2;
  1443783:                             _env_r12_slot140 = r8;
  1443784:                             r2 = r7;
  1443785:                             _closure1_slot6 = r7;
  1443786: case 124: // try_end1
  1443787:                             r12 = {'value': null, 'done': true};
  1443788:                             r12[0] = r0;
  1443789:                             return r12;
  1443790: case 136: // try_start_2
  1443791:                             r2 = r7;
  1443792:                             _closure1_slot6 = r7;
  1443793:                             throw r0;
  1443794: case 145:
  1443795:                             r13 = _closure1_slot2;
  1443796:                             r12 = _closure1_slot4;
  1443797:                             r6 = r12;
  1443798:                             _closure1_slot5 = r11;
  1443799:                             _env_r13_slot140 = r8;
  1443800:                             throw r12;
  1443801: case 166:
  1443802:                             if(!(r3 !== r5)) { _fun35909_ip = 278; continue _fun35909 }
  1443803: case 170:
  1443804:                             if(!(r3 !== r4)) { _fun35909_ip = 259; continue _fun35909 }
  1443805: case 174:
  1443806:                             var _closure1_slot2 = r9;
  1443807:                             r14 = _closure1_slot0;
  1443808:                             r13 = _closure1_slot1;
  1443809:                             r12 = _closure0_slot67;
  1443810:                             r12 = r12.isRecording;
  1443811:                             if(r12) { _fun35909_ip = 214; continue _fun35909 }
  1443812: case 199:
  1443813:                             r2 = r7;
  1443814:                             _closure1_slot6 = r7;
  1443815: case 206: // try_end2
  1443816:                             r12 = {'value': undefined, 'done': true};
  1443817:                             return r12;
  1443818: case 214: // try_start_3
  1443819:                             r12 = _closure0_slot153;
  1443820:                             r12 = r12.bind(r10)(r14, r13);
  1443821:                             _closure0_slot140 = r12;
  1443822:                             _closure1_slot5 = r5;
  1443823:                             r13 = _closure0_slot140;
  1443824:                             _closure1_slot3 = r4;
  1443825:                             r2 = r5;
  1443826:                             _closure1_slot6 = r5;
  1443827: case 247: // try_end3
  1443828:                             r12 = {'value': null, 'done': false};
  1443829:                             r12[0] = r13;
  1443830:                             return r12;
  1443831: case 259: // try_start_4
  1443832:                             r2 = r7;
  1443833:                             _closure1_slot6 = r7;
  1443834: case 266: // try_end4
  1443835:                             r12 = {'value': null, 'done': true};
  1443836:                             r12[0] = r0;
  1443837:                             return r12;
  1443838: case 278: // try_start_5
  1443839:                             r2 = r7;
  1443840:                             _closure1_slot6 = r7;
  1443841:                             throw r0;
  1443842: case 287: // try_end5 // catch_target0 // catch_target1 // catch_target2 // catch_target3 // catch_target4 // catch_target5
  1443843:                             CatchBlockStart(arg_register=12);
  1443844:                             r6 = r12;
  1443845:                             var _closure1_slot4 = r12;
  1443846:                             r12 = _closure1_slot5;
  1443847:                             if(!(r11 !== r12)) { _fun35909_ip = 313; continue _fun35909 }
  1443848: case 304:
  1443849:                             _closure1_slot3 = r5;
  1443850:                             _fun35909_ip = 51; continue _fun35909;
  1443851: case 313:
  1443852:                             r2 = r7;
  1443853:                             _closure1_slot6 = r7;
  1443854:                             throw r6;
  1443855: case 322:
  1443856:                             if(!(r3 !== r5)) { _fun35909_ip = 350; continue _fun35909 }
  1443857: case 326:
  1443858:                             if(!(r3 !== r4)) { _fun35909_ip = 338; continue _fun35909 }
  1443859: case 330:
  1443860:                             r3 = {'value': undefined, 'done': true};
  1443861:                             return r3;
  1443862: case 338:
  1443863:                             r3 = {'value': null, 'done': true};
  1443864:                             r3[0] = r0;
  1443865:                             return r3;
  1443866: case 350:
  1443867:                             throw r0;
  1443868: case 352:
  1443869:                             r0 = 3;
  1443870:                             r2 = r0;
  1443871:                             _closure1_slot6 = r0;
  1443872:                             r16 = 'Generator functions may not be called on executing generators';
  1443873:                             r0 = throwTypeError(r17);
  1443874:                         }
  1443875:                     };
  1443876:                     return r1;
  1443877:                 };
  1443878:                 r1 = this;
  1443879:                 r2 = r3.bind(r0)(r2, r1, r4);
  1443880:                 return r2;
  1443881:             };
  1443882:             var _closure0_slot152 = r7;
  1443883:             r7 = async function(a0, a1) { // Original name: splitRecording, environment: r6
  1443884:                 r0 = undefined;
  1443885:                 r2 = undefined;
  1443886:                 r2 = arguments;
  1443887:                 r4 = r2;
  1443888:                 r3 = makeAsyncIterator;
  1443889:                 r2 = function* (a0, a1) { // Original name: ?anon_0_splitRecording, environment: r2
  1443890:                     r2 = a0;
  1443891:                     var _closure1_slot0 = r2;
  1443892:                     r2 = a1;
  1443893:                     var _closure1_slot1 = r2;
  1443894:                     r0 = 0;
  1443895:                     var _closure1_slot9 = r0;
  1443896:                     var _closure1_slot10 = r0;
  1443897:                     var _closure1_slot8 = r0;
  1443898:                     r1 = function* (a0, a1) { // Original name: ?anon_0_splitRecording, environment: r1
  1443899:                         _fun35910: for(var _fun35910_ip = 0; ; ) switch(_fun35910_ip) {
  1443900: case 0:
  1443901:                             r0 = _closure1_slot10;
  1443902:                             r2 = r0;
  1443903:                             r4 = 2;
  1443904:                             if(!(r0 !== r4)) { _fun35910_ip = 903; continue _fun35910 }
  1443905: case 20:
  1443906:                             r0 = a1;
  1443907:                             r3 = a0;
  1443908:                             r17 = r2;
  1443909:                             r7 = 3;
  1443910:                             r16 = 0;
  1443911:                             r14 = undefined;
  1443912:                             r5 = 1;
  1443913:                             r13 = global;
  1443914:                             r12 = '/Camera';
  1443915:                             r11 = '/';
  1443916:                             r10 = '';
  1443917:                             r9 = 4;
  1443918:                             r8 = null;
  1443919:                             if(!(r17 !== r7)) { _fun35910_ip = 873; continue _fun35910 }
  1443920: case 68: // try_start_0
  1443921:                             r2 = r4;
  1443922:                             _closure1_slot10 = r4;
  1443923:                             r17 = _closure1_slot9;
  1443924:                             if(!(r16 !== r17)) { _fun35910_ip = 728; continue _fun35910 }
  1443925: case 86:
  1443926:                             if(!(r5 !== r17)) { _fun35910_ip = 541; continue _fun35910 }
  1443927: case 93:
  1443928:                             if(!(r4 !== r17)) { _fun35910_ip = 190; continue _fun35910 }
  1443929: case 97:
  1443930:                             if(!(r7 !== r17)) { _fun35910_ip = 147; continue _fun35910 }
  1443931: case 101:
  1443932:                             if(!(r3 !== r5)) { _fun35910_ip = 138; continue _fun35910 }
  1443933: case 105:
  1443934:                             if(!(r3 !== r4)) { _fun35910_ip = 115; continue _fun35910 }
  1443935: case 109:
  1443936:                             _closure1_slot8 = r16;
  1443937:                             _fun35910_ip = 232; continue _fun35910;
  1443938: case 115:
  1443939:                             _closure1_slot8 = r16;
  1443940:                             r2 = r7;
  1443941:                             _closure1_slot10 = r7;
  1443942: case 126: // try_end0
  1443943:                             r17 = {'value': null, 'done': true};
  1443944:                             r17[0] = r0;
  1443945:                             return r17;
  1443946: case 138: // try_start_1
  1443947:                             r2 = r7;
  1443948:                             _closure1_slot10 = r7;
  1443949:                             throw r0;
  1443950: case 147:
  1443951:                             if(!(r3 !== r5)) { _fun35910_ip = 181; continue _fun35910 }
  1443952: case 151:
  1443953:                             if(!(r3 === r4)) { _fun35910_ip = 578; continue _fun35910 }
  1443954: case 158:
  1443955:                             _closure1_slot8 = r16;
  1443956:                             r2 = r7;
  1443957:                             _closure1_slot10 = r7;
  1443958: case 169: // try_end1
  1443959:                             r17 = {'value': null, 'done': true};
  1443960:                             r17[0] = r0;
  1443961:                             return r17;
  1443962: case 181: // try_start_2
  1443963:                             r2 = r7;
  1443964:                             _closure1_slot10 = r7;
  1443965:                             throw r0;
  1443966: case 190:
  1443967:                             r17 = _closure1_slot5;
  1443968:                             r18 = _closure1_slot6;
  1443969:                             r19 = _closure1_slot7;
  1443970:                             r6 = r19;
  1443971:                             _closure1_slot8 = r16;
  1443972:                             _env_r17_slot3 = r19;
  1443973:                             r19 = _env_r18_slot4;
  1443974:                             r18 = r19.captureException;
  1443975:                             r17 = _env_r17_slot3;
  1443976:                             r17 = r18.bind(r19)(r17);
  1443977: case 232:
  1443978:                             r18 = _closure1_slot5;
  1443979:                             r17 = _closure1_slot6;
  1443980:                             r19 = _env_r17_slot138;
  1443981:                             r19 = r19 + r5;
  1443982:                             _env_r17_slot138 = r19;
  1443983:                             r21 = _env_r17_slot139;
  1443984:                             r20 = r21.push;
  1443985:                             r19 = _env_r18_slot2;
  1443986:                             r19 = r19.path;
  1443987:                             r19 = r20.bind(r21)(r19);
  1443988:                             r19 = _env_r18_slot2;
  1443989:                             r21 = _env_r17_slot151;
  1443990:                             r20 = _env_r17_slot138;
  1443991:                             r18 = _env_r18_slot2;
  1443992:                             r18 = r21.bind(r16)(r20, r18);
  1443993:                             r19['title'] = r18;
  1443994:                             r17 = _env_r17_slot134;
  1443995:                             if(!(r17 != r8)) { _fun35910_ip = 359; continue _fun35910 }
  1443996: case 311:
  1443997:                             r18 = _closure1_slot5;
  1443998:                             r17 = _closure1_slot6;
  1443999:                             r18 = _env_r18_slot2;
  1444000:                             r19 = _env_r17_slot134;
  1444001:                             r17 = r19.info;
  1444002:                             r17 = r17.bind(r19)();
  1444003:                             var _closure1_slot2 = r17;
  1444004:                             if(!(r17 == r8)) { _fun35910_ip = 349; continue _fun35910 }
  1444005: case 345:
  1444006:                             _closure1_slot2 = r14;
  1444007: case 349:
  1444008:                             r17 = _closure1_slot2;
  1444009:                             r18['stream'] = r17;
  1444010: case 359:
  1444011:                             r17 = _closure1_slot5;
  1444012:                             r18 = _closure1_slot6;
  1444013:                             r21 = r13.Object;
  1444014:                             r20 = r21.assign;
  1444015:                             r19 = _env_r17_slot2;
  1444016:                             r18 = _env_r18_slot51;
  1444017:                             r22 = r18.getStudyMeta;
  1444018:                             r18 = _env_r17_slot0;
  1444019:                             r18 = r22.bind(r14)(r18);
  1444020:                             r18 = r20.bind(r21)(r19, r18);
  1444021:                             r20 = _env_r17_slot2;
  1444022:                             var _closure1_slot3 = r16;
  1444023:                             r17 = _env_r17_slot2;
  1444024:                             r17 = r17.tags;
  1444025:                             var _closure1_slot4 = r17;
  1444026:                             if(!(r17 == r8)) { _fun35910_ip = 440; continue _fun35910 }
  1444027: case 432:
  1444028:                             r17 = new Array(0);
  1444029:                             _closure1_slot4 = r17;
  1444030: case 440:
  1444031:                             r17 = _closure1_slot5;
  1444032:                             r18 = _closure1_slot6;
  1444033:                             r25 = _closure1_slot4;
  1444034:                             r19 = new Array(0);
  1444035:                             r24 = _closure1_slot3;
  1444036:                             r26 = r19;
  1444037:                             r21 = arraySpread(r27, r26, r25);
  1444038:                             _closure1_slot3 = r21;
  1444039:                             r21 = _env_r18_slot59;
  1444040:                             r25 = r21.extraTags;
  1444041:                             r24 = _closure1_slot3;
  1444042:                             r26 = r19;
  1444043:                             r21 = arraySpread(r27, r26, r25);
  1444044:                             _closure1_slot3 = r21;
  1444045:                             r20['tags'] = r19;
  1444046:                             r18 = _env_r18_slot38;
  1444047:                             r19 = r18.addRecording;
  1444048:                             r18 = _env_r17_slot1;
  1444049:                             r17 = _env_r17_slot2;
  1444050:                             r17 = r19.bind(r14)(r18, r17);
  1444051:                             r2 = r7;
  1444052:                             _closure1_slot10 = r7;
  1444053: case 533: // try_end2
  1444054:                             r17 = {'value': undefined, 'done': true};
  1444055:                             return r17;
  1444056: case 541: // try_start_3
  1444057:                             if(!(r3 !== r5)) { _fun35910_ip = 719; continue _fun35910 }
  1444058: case 548:
  1444059:                             if(!(r3 !== r4)) { _fun35910_ip = 700; continue _fun35910 }
  1444060: case 555:
  1444061:                             r17 = _closure1_slot5;
  1444062:                             _env_r17_slot2 = r0;
  1444063:                             r17 = _closure1_slot6;
  1444064:                             _closure1_slot8 = r5;
  1444065:                             r18 = _env_r17_slot137;
  1444066:                             if(r18) { _fun35910_ip = 613; continue _fun35910 }
  1444067: case 578:
  1444068:                             r18 = _closure1_slot6;
  1444069:                             r18 = _env_r18_slot150;
  1444070:                             r19 = r18.bind(r16)();
  1444071:                             _closure1_slot9 = r9;
  1444072:                             r2 = r5;
  1444073:                             _closure1_slot10 = r5;
  1444074: case 601: // try_end3
  1444075:                             r18 = {'value': null, 'done': false};
  1444076:                             r18[0] = r19;
  1444077:                             return r18;
  1444078: case 613: // try_start_4
  1444079:                             r18 = _env_r17_slot19;
  1444080:                             r18 = r18.default;
  1444081:                             r19 = r18.fs;
  1444082:                             r18 = r19.mkdir;
  1444083:                             r26 = _env_r17_slot71;
  1444084:                             r17 = _env_r17_slot15;
  1444085:                             r24 = r17.curFileDir;
  1444086:                             r17 = r13.HermesInternal;
  1444087:                             r17 = r17.concat;
  1444088:                             r27 = r10;
  1444089:                             r25 = r11;
  1444090:                             r23 = r12;
  1444091:                             r17 = r28[r17](r27, r26, r25, r24, r23);
  1444092:                             r18 = r18.bind(r19)(r17);
  1444093:                             _closure1_slot9 = r7;
  1444094:                             r2 = r5;
  1444095:                             _closure1_slot10 = r5;
  1444096: case 688: // try_end4
  1444097:                             r17 = {'value': null, 'done': false};
  1444098:                             r17[0] = r18;
  1444099:                             return r17;
  1444100: case 700: // try_start_5
  1444101:                             r2 = r7;
  1444102:                             _closure1_slot10 = r7;
  1444103: case 707: // try_end5
  1444104:                             r17 = {'value': null, 'done': true};
  1444105:                             r17[0] = r0;
  1444106:                             return r17;
  1444107: case 719: // try_start_6
  1444108:                             r2 = r7;
  1444109:                             _closure1_slot10 = r7;
  1444110:                             throw r0;
  1444111: case 728:
  1444112:                             if(!(r3 !== r5)) { _fun35910_ip = 829; continue _fun35910 }
  1444113: case 732:
  1444114:                             if(!(r3 !== r4)) { _fun35910_ip = 810; continue _fun35910 }
  1444115: case 736:
  1444116:                             var _closure1_slot6 = r15;
  1444117:                             var _closure1_slot5 = r17;
  1444118:                             r18 = _closure1_slot0;
  1444119:                             var _closure2_slot0 = r18;
  1444120:                             r18 = _closure1_slot1;
  1444121:                             var _closure2_slot1 = r18;
  1444122:                             var _closure2_slot2 = r14;
  1444123:                             r17 = _closure0_slot15;
  1444124:                             r18 = r17.checkpointRecording;
  1444125:                             r17 = {};
  1444126:                             r18 = r18.bind(r14)(r17);
  1444127:                             _closure1_slot9 = r5;
  1444128:                             r2 = r5;
  1444129:                             _closure1_slot10 = r5;
  1444130: case 798: // try_end6
  1444131:                             r17 = {'value': null, 'done': false};
  1444132:                             r17[0] = r18;
  1444133:                             return r17;
  1444134: case 810: // try_start_7
  1444135:                             r2 = r7;
  1444136:                             _closure1_slot10 = r7;
  1444137: case 817: // try_end7
  1444138:                             r17 = {'value': null, 'done': true};
  1444139:                             r17[0] = r0;
  1444140:                             return r17;
  1444141: case 829: // try_start_8
  1444142:                             r2 = r7;
  1444143:                             _closure1_slot10 = r7;
  1444144:                             throw r0;
  1444145: case 838: // try_end8 // catch_target0 // catch_target1 // catch_target2 // catch_target3 // catch_target4 // catch_target5 // catch_target6 // catch_target7 // catch_target8
  1444146:                             CatchBlockStart(arg_register=17);
  1444147:                             r6 = r17;
  1444148:                             var _closure1_slot7 = r17;
  1444149:                             r17 = _closure1_slot8;
  1444150:                             if(!(r16 !== r17)) { _fun35910_ip = 864; continue _fun35910 }
~~~

### NTP offset updater and corrected-timestamp getter — pseudo-source 1,434,700–1,435,180

~~~text
  1434700:                                 r1 = undefined;
  1434701:                                 r7 = a0;
  1434702:                                 r9 = undefined;
  1434703:                                 r6 = false;
  1434704:                                 r5 = false;
  1434705:                                 r2 = r10[r4](r9, r8, r7, r6, r5);
  1434706:                                 return r1;
  1434707:                             };
  1434708:                             r12 = undefined;
  1434709:                             r10 = r6;
  1434710:                             r2 = r13[r5](r12, r11, r10, r9, r8);
  1434711:                             return r1;
  1434712: case 70:
  1434713:                             r3 = _closure0_slot1;
  1434714:                             r5 = r3.Alert;
  1434715:                             r4 = r5.alert;
  1434716:                             r2 = _closure0_slot3;
  1434717:                             r7 = r2.i18n;
  1434718:                             r6 = r7.t;
  1434719:                             r3 = 'joinStudy.invalidCodeAlert.title';
  1434720:                             r3 = r6.bind(r7)(r3);
  1434721:                             r7 = r2.i18n;
  1434722:                             r6 = r7.t;
  1434723:                             r2 = 'joinStudy.invalidCodeAlert.message';
  1434724:                             r2 = r6.bind(r7)(r2);
  1434725:                             r2 = r4.bind(r5)(r3, r2);
  1434726:                             r1 = undefined;
  1434727:                             return r1;
  1434728:                         }
  1434729:                     };
  1434730:                     r10[1] = r13;
  1434731:                     r15 = r20.jsxs;
  1434732:                     r14 = r17.View;
  1434733:                     r13 = {'style': null, 'children': null};
  1434734:                     r18 = {'backgroundColor': null, 'borderRadius': 50, 'width': '100%', 'paddingVertical': 15, 'alignItems': 'center', 'justifyContent': 'center', 'alignSelf': 'center', 'marginTop': 30};
  1434735:                     r18[0] = r21;
  1434736:                     r13[0] = r18;
  1434737:                     r18 = _closure0_slot6;
  1434738:                     r21 = r18.renderIf;
  1434739:                     r0 = !r19;
  1434740:                     r24 = r20.jsx;
  1434741:                     r23 = r17.Text;
  1434742:                     r16 = {'style': null, 'children': null};
  1434743:                     r26 = {'fontSize': 20, 'color': null, 'fontFamily': null};
  1434744:                     r27 = r22.default;
  1434745:                     r27 = r27.white;
  1434746:                     r26[1] = r27;
  1434747:                     r27 = r22.default;
  1434748:                     r27 = r27.boldFont;
  1434749:                     r26[2] = r27;
  1434750:                     r16[0] = r26;
  1434751:                     r27 = r25.i18n;
  1434752:                     r26 = r27.t;
  1434753:                     r25 = 'joinStudy.viewStudy';
  1434754:                     r25 = r26.bind(r27)(r25);
  1434755:                     r16[1] = r25;
  1434756:                     r16 = r24.bind(r1)(r23, r16);
  1434757:                     r21 = r21.bind(r1)(r0, r16);
  1434758:                     r16 = new Array(2);
  1434759:                     r16[0] = r21;
  1434760:                     r18 = r18.renderIf;
  1434761:                     r21 = r20.jsx;
  1434762:                     r20 = r17.ActivityIndicator;
  1434763:                     r17 = {'size': 22, 'color': null};
  1434764:                     r22 = r22.default;
  1434765:                     r22 = r22.white;
  1434766:                     r17[1] = r22;
  1434767:                     r17 = r21.bind(r1)(r20, r17);
  1434768:                     r17 = r18.bind(r1)(r19, r17);
  1434769:                     r16[1] = r17;
  1434770:                     r13[1] = r16;
  1434771:                     r13 = r15.bind(r1)(r14, r13);
  1434772:                     r10[2] = r13;
  1434773:                     r10 = r12.bind(r1)(r11, r10);
  1434774:                     r7[1] = r10;
  1434775:                     r7 = r9.bind(r1)(r8, r7);
  1434776:                     r6[1] = r7;
  1434777:                     r3[0] = r6;
  1434778:                     r3 = r5.bind(r1)(r4, r3);
  1434779:                     return r3;
  1434780:                 }
  1434781:             };
  1434782:             var _closure0_slot16 = r4;
  1434783:             r4 = global;
  1434784:             r9 = r4.Object;
  1434785:             r7 = r9.defineProperty;
  1434786:             r6 = '__esModule';
  1434787:             r5 = {'value': true};
  1434788:             r5 = r7.bind(r9)(r8, r6, r5);
  1434789:             r7 = r4.Object;
  1434790:             r6 = r7.defineProperty;
  1434791:             r5 = {'enumerable': true, 'get': null};
  1434792:             r4 = function() { // Original name: get, environment: r2
  1434793:                 r0 = _closure0_slot14;
  1434794:                 return r0;
  1434795:             };
  1434796:             r5[1] = r4;
  1434797:             r4 = 'default';
  1434798:             r4 = r6.bind(r7)(r8, r4, r5);
  1434799:             r4 = r1[r0];
  1434800:             r0 = undefined;
  1434801:             r6 = r3.bind(r0)(r4);
  1434802:             if(!r6) { _fun3019_ip = 131; continue _fun3019 }
  1434803: case 120:
  1434804:             r5 = r6.__esModule;
  1434805:             r4 = r6;
  1434806:             if(r5) { _fun3019_ip = 144; continue _fun3019 }
  1434807: case 131:
  1434808:             r5 = {'default': null};
  1434809:             r5[0] = r6;
  1434810:             r4 = r5;
  1434811: case 144:
  1434812:             var _closure0_slot0 = r4;
  1434813:             r4 = r1[r1];
  1434814:             r4 = r3.bind(r0)(r4);
  1434815:             var _closure0_slot1 = r4;
  1434816:             r4 = r1[r2];
  1434817:             r6 = r3.bind(r0)(r4);
  1434818:             if(!r6) { _fun3019_ip = 184; continue _fun3019 }
  1434819: case 173:
  1434820:             r5 = r6.__esModule;
  1434821:             r4 = r6;
  1434822:             if(r5) { _fun3019_ip = 197; continue _fun3019 }
  1434823: case 184:
  1434824:             r5 = {'default': null};
  1434825:             r5[0] = r6;
  1434826:             r4 = r5;
  1434827: case 197:
  1434828:             var _closure0_slot2 = r4;
  1434829:             r4 = r1[r3];
  1434830:             r4 = r3.bind(r0)(r4);
  1434831:             var _closure0_slot3 = r4;
  1434832:             r4 = r1[r4];
  1434833:             r4 = r3.bind(r0)(r4);
  1434834:             var _closure0_slot4 = r4;
  1434835:             r4 = r1[r5];
  1434836:             r4 = r3.bind(r0)(r4);
  1434837:             var _closure0_slot5 = r4;
  1434838:             r4 = r1[r6];
  1434839:             r4 = r3.bind(r0)(r4);
  1434840:             var _closure0_slot6 = r4;
  1434841:             r4 = r1[r7];
  1434842:             r4 = r3.bind(r0)(r4);
  1434843:             var _closure0_slot7 = r4;
  1434844:             r4 = r1[r8];
  1434845:             r4 = r3.bind(r0)(r4);
  1434846:             var _closure0_slot8 = r4;
  1434847:             r4 = r1[r9];
  1434848:             r4 = r3.bind(r0)(r4);
  1434849:             var _closure0_slot9 = r4;
  1434850:             r4 = r1[r10];
  1434851:             r4 = r3.bind(r0)(r4);
  1434852:             var _closure0_slot10 = r4;
  1434853:             r4 = r1[r11];
  1434854:             r6 = r3.bind(r0)(r4);
  1434855:             if(!r6) { _fun3019_ip = 328; continue _fun3019 }
  1434856: case 317:
  1434857:             r5 = r6.__esModule;
  1434858:             r4 = r6;
  1434859:             if(r5) { _fun3019_ip = 341; continue _fun3019 }
  1434860: case 328:
  1434861:             r5 = {'default': null};
  1434862:             r5[0] = r6;
  1434863:             r4 = r5;
  1434864: case 341:
  1434865:             var _closure0_slot11 = r4;
  1434866:             r4 = r1[r12];
  1434867:             r4 = r3.bind(r0)(r4);
  1434868:             var _closure0_slot12 = r4;
  1434869:             r1 = r1[r13];
  1434870:             r1 = r3.bind(r0)(r1);
  1434871:             var _closure0_slot13 = r1;
  1434872:             return r0;
  1434873:         }
  1434874:     };
  1434875:     r3 = r8.bind(r2)(r3, r7, r6);
  1434876:     r8 = r0.__d;
  1434877:     r7 = 3013;
  1434878:     r6 = [1859, 1854, 1815, 616, 856, 1295, 3014, 3017, 1969, 2464, 2931, 53, 1312, 295, 1315, 1987, 2469, 3019, 2007, 1718, 2511, 2025, 2458, 2015, 2010, 2028, 3020, 1784, 1319, 1797, 1813, 2402, 615, 3021, 2459, 3023, 3024, 1563, 1943, 3025, 1717, 1775, 2668, 3029, 3036, 2670, 1882, 2790, 2792, 2404, 1853, 764, 2403, 2442, 2916, 2460, 2509, 2922, 3037, 2849, 3011, 2784, 2848, 230];
  1434879:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
  1434880:         _fun3020: for(var _fun3020_ip = 0; ; ) switch(_fun3020_ip) {
  1434881: case 0:
  1434882:             r15 = a1;
  1434883:             r8 = a5;
  1434884:             r14 = a6;
  1434885:             r5 = async function(a0, a1) { // Original name: updateNtpOffset, environment: r6
  1434886:                 r0 = undefined;
  1434887:                 r2 = undefined;
  1434888:                 r2 = arguments;
  1434889:                 r4 = r2;
  1434890:                 r3 = makeAsyncIterator;
  1434891:                 r2 = function* (a0, a1) { // Original name: ?anon_2_updateNtpOffset, environment: r2
  1434892:                     r2 = a0;
  1434893:                     var _closure1_slot0 = r2;
  1434894:                     r2 = a1;
  1434895:                     var _closure1_slot1 = r2;
  1434896:                     r0 = 0;
  1434897:                     var _closure1_slot6 = r0;
  1434898:                     var _closure1_slot7 = r0;
  1434899:                     var _closure1_slot5 = r0;
  1434900:                     r1 = function* (a0, a1) { // Original name: ?anon_2_updateNtpOffset, environment: r1
  1434901:                         _fun35884: for(var _fun35884_ip = 0; ; ) switch(_fun35884_ip) {
  1434902: case 0:
  1434903:                             r0 = _closure1_slot7;
  1434904:                             r2 = r0;
  1434905:                             r4 = 2;
  1434906:                             if(!(r0 !== r4)) { _fun35884_ip = 578; continue _fun35884 }
  1434907: case 20:
  1434908:                             r0 = a1;
  1434909:                             r3 = a0;
  1434910:                             r17 = r2;
  1434911:                             r7 = 3;
  1434912:                             r5 = 1;
  1434913:                             r16 = 0;
  1434914:                             r15 = undefined;
  1434915:                             r14 = 'time.google.com';
  1434916:                             r13 = global;
  1434917:                             r12 = 10800000;
  1434918:                             r10 = null;
  1434919:                             r9 = 'Failed to fetch NTP time:';
  1434920:                             r8 = 1000000;
  1434921:                             if(!(r17 !== r7)) { _fun35884_ip = 548; continue _fun35884 }
  1434922: case 73: // try_start_0
  1434923:                             r2 = r4;
  1434924:                             _closure1_slot7 = r4;
  1434925:                             r17 = _closure1_slot6;
  1434926:                             if(!(r16 !== r17)) { _fun35884_ip = 285; continue _fun35884 }
  1434927: case 91:
  1434928:                             if(!(r5 !== r17)) { _fun35884_ip = 230; continue _fun35884 }
  1434929: case 98:
  1434930:                             if(!(r3 !== r5)) { _fun35884_ip = 221; continue _fun35884 }
  1434931: case 102:
  1434932:                             if(!(r3 !== r4)) { _fun35884_ip = 198; continue _fun35884 }
  1434933: case 106:
  1434934:                             r17 = _closure1_slot2;
  1434935:                             r18 = _closure1_slot3;
  1434936:                             _env_r17_slot1 = r0;
  1434937:                             r20 = _env_r18_slot68;
  1434938:                             r19 = _env_r17_slot1;
  1434939:                             r19 = r19 * r8;
  1434940:                             r20['offsetNs'] = r19;
  1434941:                             r19 = _env_r18_slot68;
  1434942:                             r18 = r13.Date;
  1434943:                             r20 = Object.create(r18.prototype);
  1434944:                             r23 = r20;
  1434945:                             r18 = new r24[r18](r23);
  1434946:                             r18 = r18 instanceof Object ? r18 : r20;
  1434947:                             r19['lastUpdated'] = r18;
  1434948:                             r17 = _env_r17_slot0;
  1434949:                             if(!r17) { _fun35884_ip = 192; continue _fun35884 }
  1434950: case 174:
  1434951:                             r17 = _closure1_slot2;
  1434952:                             r18 = _env_r17_slot0;
  1434953:                             r17 = function(a0) {
  1434954:                                 r0 = 1;
  1434955:                                 r1 = a0;
  1434956:                                 r1 = r1 + r0;
  1434957:                                 return r1;
  1434958:                             };
  1434959:                             r17 = r18.bind(r15)(r17);
  1434960: case 192:
  1434961:                             _closure1_slot5 = r16;
  1434962:                             _fun35884_ip = 270; continue _fun35884;
  1434963: case 198:
  1434964:                             _closure1_slot5 = r16;
  1434965:                             r2 = r7;
  1434966:                             _closure1_slot7 = r7;
  1434967: case 209: // try_end0
  1434968:                             r17 = {'value': null, 'done': true};
  1434969:                             r17[0] = r0;
  1434970:                             return r17;
  1434971: case 221: // try_start_1
  1434972:                             r2 = r7;
  1434973:                             _closure1_slot7 = r7;
  1434974:                             throw r0;
  1434975: case 230:
  1434976:                             r17 = _closure1_slot2;
  1434977:                             r18 = _closure1_slot4;
  1434978:                             r6 = r18;
  1434979:                             _closure1_slot5 = r16;
  1434980:                             _env_r17_slot2 = r18;
  1434981:                             r19 = r13.console;
  1434982:                             r18 = r19.error;
  1434983:                             r17 = _env_r17_slot2;
  1434984:                             r17 = r18.bind(r19)(r9, r17);
  1434985: case 270:
  1434986:                             r2 = r7;
  1434987:                             _closure1_slot7 = r7;
  1434988: case 277: // try_end1
  1434989:                             r17 = {'value': undefined, 'done': true};
  1434990:                             return r17;
  1434991: case 285: // try_start_2
  1434992:                             if(!(r3 !== r5)) { _fun35884_ip = 504; continue _fun35884 }
  1434993: case 292:
  1434994:                             if(!(r3 !== r4)) { _fun35884_ip = 485; continue _fun35884 }
  1434995: case 299:
  1434996:                             var _closure1_slot3 = r11;
  1434997:                             var _closure1_slot2 = r18;
  1434998:                             r17 = _closure1_slot0;
  1434999:                             r19 = _closure1_slot1;
  1435000:                             var _closure2_slot0 = r19;
  1435001:                             var _closure2_slot1 = r15;
  1435002:                             r19 = r17 == r10;
  1435003:                             r18 = undefined;
  1435004:                             if(r19) { _fun35884_ip = 343; continue _fun35884 }
  1435005: case 338:
  1435006:                             r18 = r17.enabled;
  1435007: case 343:
  1435008:                             if(r18) { _fun35884_ip = 361; continue _fun35884 }
  1435009: case 346:
  1435010:                             r2 = r7;
  1435011:                             _closure1_slot7 = r7;
  1435012: case 353: // try_end2
  1435013:                             r18 = {'value': undefined, 'done': true};
  1435014:                             return r18;
  1435015: case 361: // try_start_3
  1435016:                             r18 = _closure0_slot68;
  1435017:                             r18 = r18.lastUpdated;
  1435018:                             if(!r18) { _fun35884_ip = 417; continue _fun35884 }
  1435019: case 374:
  1435020:                             r19 = r13.Date;
  1435021:                             r18 = r19.now;
  1435022:                             r19 = r18.bind(r19)();
  1435023:                             r18 = _closure0_slot68;
  1435024:                             r20 = r18.lastUpdated;
  1435025:                             r18 = r20.getTime;
  1435026:                             r18 = r18.bind(r20)();
  1435027:                             r18 = r19 - r18;
  1435028:                             if(!(!(r18 < r12))) { _fun35884_ip = 470; continue _fun35884 }
  1435029: case 417:
  1435030:                             _closure1_slot5 = r5;
  1435031:                             r18 = r17.url;
  1435032:                             if(r18) { _fun35884_ip = 432; continue _fun35884 }
  1435033: case 429:
  1435034:                             r18 = r14;
  1435035: case 432:
  1435036:                             r17 = _closure0_slot48;
  1435037:                             r17 = r17.getNetworkTimeMedian;
  1435038:                             r18 = r17.bind(r15)(r18);
  1435039:                             _closure1_slot6 = r4;
  1435040:                             r2 = r5;
  1435041:                             _closure1_slot7 = r5;
  1435042: case 458: // try_end3
  1435043:                             r17 = {'value': null, 'done': false};
  1435044:                             r17[0] = r18;
  1435045:                             return r17;
  1435046: case 470: // try_start_4
  1435047:                             r2 = r7;
  1435048:                             _closure1_slot7 = r7;
  1435049: case 477: // try_end4
  1435050:                             r17 = {'value': undefined, 'done': true};
  1435051:                             return r17;
  1435052: case 485: // try_start_5
  1435053:                             r2 = r7;
  1435054:                             _closure1_slot7 = r7;
  1435055: case 492: // try_end5
  1435056:                             r17 = {'value': null, 'done': true};
  1435057:                             r17[0] = r0;
  1435058:                             return r17;
  1435059: case 504: // try_start_6
  1435060:                             r2 = r7;
  1435061:                             _closure1_slot7 = r7;
  1435062:                             throw r0;
  1435063: case 513: // try_end6 // catch_target0 // catch_target1 // catch_target2 // catch_target3 // catch_target4 // catch_target5 // catch_target6
  1435064:                             CatchBlockStart(arg_register=17);
  1435065:                             r6 = r17;
  1435066:                             var _closure1_slot4 = r17;
  1435067:                             r17 = _closure1_slot5;
  1435068:                             if(!(r16 !== r17)) { _fun35884_ip = 539; continue _fun35884 }
  1435069: case 530:
  1435070:                             _closure1_slot6 = r5;
  1435071:                             _fun35884_ip = 73; continue _fun35884;
  1435072: case 539:
  1435073:                             r2 = r7;
  1435074:                             _closure1_slot7 = r7;
  1435075:                             throw r6;
  1435076: case 548:
  1435077:                             if(!(r3 !== r5)) { _fun35884_ip = 576; continue _fun35884 }
  1435078: case 552:
  1435079:                             if(!(r3 !== r4)) { _fun35884_ip = 564; continue _fun35884 }
  1435080: case 556:
  1435081:                             r3 = {'value': undefined, 'done': true};
  1435082:                             return r3;
  1435083: case 564:
  1435084:                             r3 = {'value': null, 'done': true};
  1435085:                             r3[0] = r0;
  1435086:                             return r3;
  1435087: case 576:
  1435088:                             throw r0;
  1435089: case 578:
  1435090:                             r0 = 3;
  1435091:                             r2 = r0;
  1435092:                             _closure1_slot7 = r0;
  1435093:                             r22 = 'Generator functions may not be called on executing generators';
  1435094:                             r0 = throwTypeError(r23);
  1435095:                         }
  1435096:                     };
  1435097:                     return r1;
  1435098:                 };
  1435099:                 r1 = this;
  1435100:                 r2 = r3.bind(r0)(r2, r1, r4);
  1435101:                 return r2;
  1435102:             };
  1435103:             var _closure0_slot69 = r5;
  1435104:             r5 = function() { // Original name: getNtpCorrectedTimestamp, environment: r6
  1435105:                 _fun21584: for(var _fun21584_ip = 0; ; ) switch(_fun21584_ip) {
  1435106: case 0:
  1435107:                     r4 = undefined;
  1435108:                     if(!(r4 === r4)) { _fun21584_ip = 29; continue _fun21584 }
  1435109: case 6:
  1435110:                     r2 = global;
  1435111:                     r2 = r2.Date;
  1435112:                     r3 = Object.create(r2.prototype);
  1435113:                     r6 = r3;
  1435114:                     r2 = new r7[r2](r6);
  1435115:                     r4 = r2 instanceof Object ? r2 : r3;
  1435116: case 29:
  1435117:                     r3 = r4.getTime;
  1435118:                     r3 = r3.bind(r4)();
  1435119:                     r4 = _closure0_slot68;
  1435120:                     r5 = r4.offsetNs;
  1435121:                     r1 = null;
  1435122:                     r2 = r3;
  1435123:                     if(!(r5 !== r1)) { _fun21584_ip = 81; continue _fun21584 }
  1435124: case 61:
  1435125:                     r4 = r4.offsetNs;
  1435126:                     r0 = 1000000;
  1435127:                     r0 = r4 / r0;
  1435128:                     r2 = r3 + r0;
  1435129: case 81:
  1435130:                     return r2;
  1435131:                 }
  1435132:             };
  1435133:             var _closure0_slot70 = r5;
  1435134:             r2 = undefined;
  1435135:             r5 = function(a0) { // Original name: captureOrientationOffset
  1435136:                 r1 = a0;
  1435137:                 r0 = {'yaw': null, 'pitch': null, 'roll': null, 'qw': null, 'qx': null, 'qy': null, 'qz': null};
  1435138:                 r2 = r1.yaw;
  1435139:                 r0[0] = r2;
  1435140:                 r2 = r1.pitch;
  1435141:                 r0[1] = r2;
  1435142:                 r2 = r1.roll;
  1435143:                 r0[2] = r2;
  1435144:                 r2 = r1.qw;
  1435145:                 r0[3] = r2;
  1435146:                 r2 = r1.qx;
  1435147:                 r0[4] = r2;
  1435148:                 r2 = r1.qy;
  1435149:                 r0[5] = r2;
  1435150:                 r1 = r1.qz;
  1435151:                 r0[6] = r1;
  1435152:                 return r0;
  1435153:             };
  1435154:             var _closure0_slot78 = r5;
  1435155:             r5 = function(a0, a1) { // Original name: applyOrientationOffset, environment: r6
  1435156:                 _fun21586: for(var _fun21586_ip = 0; ; ) switch(_fun21586_ip) {
  1435157: case 0:
  1435158:                     r6 = a0;
  1435159:                     r9 = a1;
  1435160:                     r7 = r6.yaw;
  1435161:                     r5 = r9.yaw;
  1435162:                     r5 = r7 - r5;
  1435163:                     r6['yaw'] = r5;
  1435164:                     r7 = r6.pitch;
  1435165:                     r5 = r9.pitch;
  1435166:                     r5 = r7 - r5;
  1435167:                     r6['pitch'] = r5;
  1435168:                     r7 = r6.roll;
  1435169:                     r5 = r9.roll;
  1435170:                     r5 = r7 - r5;
  1435171:                     r6['roll'] = r5;
  1435172:                     r5 = _closure0_slot30;
  1435173:                     r8 = r5.quaternionMultiply;
  1435174:                     r5 = r6.qw;
  1435175:                     r7 = new Array(4);
  1435176:                     r7[0] = r5;
  1435177:                     r5 = r6.qx;
  1435178:                     r7[1] = r5;
  1435179:                     r5 = r6.qy;
  1435180:                     r7[2] = r5;
~~~

### Sensor event normalization and timestamp path — pseudo-source 1,438,060–1,438,300

~~~text
  1438060:                             r4 = r3.offsetNs;
  1438061:                             r2 = null;
  1438062:                             if(!(r4 !== r2)) { _fun30345_ip = 87; continue _fun30345 }
  1438063: case 65:
  1438064:                             r4 = r0.time;
  1438065:                             r3 = r3.offsetNs;
  1438066:                             r3 = r4 + r3;
  1438067:                             r0['time'] = r3;
  1438068: case 87:
  1438069:                             r6 = r0.name;
  1438070:                             r4 = 'camera';
  1438071:                             if(!(r6 !== r4)) { _fun30345_ip = 1763; continue _fun30345 }
  1438072: case 106:
  1438073:                             r4 = _closure0_slot136;
  1438074:                             if(!(r4 == r2)) { _fun30345_ip = 432; continue _fun30345 }
  1438075: case 117:
  1438076:                             r6 = r0.name;
  1438077:                             r4 = 'location';
  1438078:                             if(!(r6 === r4)) { _fun30345_ip = 432; continue _fun30345 }
  1438079: case 133:
  1438080:                             r4 = r0.values;
  1438081:                             r4 = r4.latitude;
  1438082:                             if(!(r4 != r2)) { _fun30345_ip = 432; continue _fun30345 }
  1438083: case 151:
  1438084:                             r4 = r0.values;
  1438085:                             r4 = r4.longitude;
  1438086:                             if(!(r4 != r2)) { _fun30345_ip = 432; continue _fun30345 }
  1438087: case 169:
  1438088:                             r4 = global;
  1438089:                             r7 = r4.isNaN;
  1438090:                             r6 = r0.values;
  1438091:                             r6 = r6.latitude;
  1438092:                             r6 = r7.bind(r5)(r6);
  1438093:                             if(r6) { _fun30345_ip = 432; continue _fun30345 }
  1438094: case 199:
  1438095:                             r6 = r4.isNaN;
  1438096:                             r4 = r0.values;
  1438097:                             r4 = r4.longitude;
  1438098:                             r4 = r6.bind(r5)(r4);
  1438099:                             if(r4) { _fun30345_ip = 432; continue _fun30345 }
  1438100: case 227:
  1438101:                             r4 = {'latitude': null, 'longitude': null};
  1438102:                             r6 = r0.values;
  1438103:                             r6 = r6.latitude;
  1438104:                             r4[0] = r6;
  1438105:                             r6 = r0.values;
  1438106:                             r6 = r6.longitude;
  1438107:                             r4[1] = r6;
  1438108:                             _closure0_slot136 = r4;
  1438109:                             r4 = _closure1_slot20;
  1438110:                             if(!r4) { _fun30345_ip = 317; continue _fun30345 }
  1438111: case 274:
  1438112:                             r19 = _closure0_slot102;
  1438113:                             r4 = r0.values;
  1438114:                             r9 = r4.latitude;
  1438115:                             r4 = r0.values;
  1438116:                             r7 = r4.longitude;
  1438117:                             r6 = _closure1_slot4;
  1438118:                             r4 = 0;
  1438119:                             r4 = r19.bind(r4)(r9, r7, r6);
  1438120:                             _closure0_slot133 = r4;
  1438121: case 317:
  1438122:                             r4 = _closure0_slot133;
  1438123:                             if(!(r4 == r2)) { _fun30345_ip = 432; continue _fun30345 }
  1438124: case 325:
  1438125:                             r4 = _closure1_slot2;
  1438126:                             if(!r4) { _fun30345_ip = 432; continue _fun30345 }
  1438127: case 332:
  1438128:                             r6 = _closure0_slot57;
  1438129:                             r7 = r6.locationPriorityTemplates;
  1438130:                             r6 = _closure1_slot3;
  1438131:                             r6 = r7[r6];
  1438132:                             r6 = r6.value;
  1438133:                             var _closure1_slot0 = r6;
  1438134:                             r9 = _closure0_slot10;
  1438135:                             r7 = r9.reverseGeocodeAsync;
  1438136:                             r6 = {'latitude': null, 'longitude': null};
  1438137:                             r19 = r0.values;
  1438138:                             r19 = r19.latitude;
  1438139:                             r6[0] = r19;
  1438140:                             r19 = r0.values;
  1438141:                             r19 = r19.longitude;
  1438142:                             r6[1] = r19;
  1438143:                             r7 = r7.bind(r9)(r6);
  1438144:                             r6 = r7.then;
  1438145:                             r4 = function(a0) { // Environment: r4
  1438146:                                 _fun35896: for(var _fun35896_ip = 0; ; ) switch(_fun35896_ip) {
  1438147: case 0:
  1438148:                                     r9 = a0;
  1438149:                                     r6 = r9.length;
  1438150:                                     r3 = 0;
  1438151:                                     if(!(r6 > r3)) { _fun35896_ip = 141; continue _fun35896 }
  1438152: case 17:
  1438153:                                     r6 = _closure1_slot0;
  1438154:                                     r6 = r6.length;
  1438155:                                     r5 = r3 < r6;
  1438156:                                     r2 = 1;
  1438157:                                     r4 = null;
  1438158:                                     r0 = 0;
  1438159:                                     if(!r5) { _fun35896_ip = 141; continue _fun35896 }
  1438160: case 46:
  1438161:                                     r11 = r9[r0];
  1438162:                                     r6 = _closure1_slot0;
  1438163:                                     r10 = r6[r0];
  1438164:                                     r10 = r11[r10];
  1438165:                                     r1 = r0;
  1438166:                                     if(!(r10 != r4)) { _fun35896_ip = 128; continue _fun35896 }
  1438167: case 69:
  1438168:                                     r12 = _closure0_slot98;
  1438169:                                     r11 = r12.includes;
  1438170:                                     r11 = r11.bind(r12)(r10);
  1438171:                                     if(r11) { _fun35896_ip = 128; continue _fun35896 }
  1438172: case 86:
  1438173:                                     r12 = r10.match;
  1438174:                                     r11 = /^\d+$/;
  1438175:                                     r11 = r12.bind(r10)(r11);
  1438176:                                     if(r11) { _fun35896_ip = 128; continue _fun35896 }
  1438177: case 113:
  1438178:                                     r11 = r10.length;
  1438179:                                     if(!(r11 > r3)) { _fun35896_ip = 128; continue _fun35896 }
  1438180: case 122:
  1438181:                                     _closure0_slot133 = r10;
  1438182:                                     _fun35896_ip = 141; continue _fun35896;
  1438183: case 128:
  1438184:                                     r0 = r1 + r2;
  1438185:                                     r6 = r6.length;
  1438186:                                     if(r0 < r6) { _fun35896_ip = 46; continue _fun35896 }
  1438187: case 141:
  1438188:                                     r4 = undefined;
  1438189:                                     return r4;
  1438190:                                 }
  1438191:                             };
  1438192:                             r4 = r6.bind(r7)(r4);
  1438193: case 432:
  1438194:                             r4 = _closure1_slot13;
  1438195:                             r6 = r4.bind(r5)(r0);
  1438196:                             r4 = _closure1_slot14;
  1438197:                             r6 = r4.bind(r5)(r6);
  1438198:                             r4 = _closure1_slot12;
  1438199:                             r4 = r4.bind(r5)(r6);
  1438200:                             r6 = _closure1_slot22;
  1438201:                             r7 = r6;
  1438202:                             r9 = r7[Symbol.iterator];
  1438203:                             r7 = r9().next;
  1438204:                             r6 = global;
  1438205: case 471:
  1438206:                             r19 = r7;
  1438207:                             r19 = r19().value;
  1438208:                             r20 = r9;
  1438209:                             if(!(r20 !== r5)) { _fun30345_ip = 991; continue _fun30345 }
  1438210: case 488: // try_start_3
  1438211:                             r20 = r19.categoryKey;
  1438212:                             r18 = r19.category;
  1438213:                             r20 = r19.processor;
  1438214:                             r19 = r20.onData;
  1438215:                             r19 = r19.bind(r20)(r4);
  1438216:                             r17 = r19;
  1438217:                             if(!r19) { _fun30345_ip = 979; continue _fun30345 }
  1438218: case 526:
  1438219:                             r19 = r18;
  1438220:                             r21 = r19.outputs;
  1438221:                             r19 = r21;
  1438222:                             r20 = r19[Symbol.iterator];
  1438223:                             r19 = r20().next;
  1438224: case 541:
  1438225:                             r21 = r19;
  1438226:                             r21 = r21().value;
  1438227:                             r22 = r20;
  1438228:                             if(!(r22 !== r5)) { _fun30345_ip = 979; continue _fun30345 }
  1438229: case 558: // try_start_2
  1438230:                             r16 = r21;
  1438231:                             r21 = r21.appends;
  1438232:                             if(r21) { _fun30345_ip = 785; continue _fun30345 }
  1438233: case 573:
  1438234:                             r13 = {};
  1438235:                             r23 = r6.Object;
  1438236:                             r22 = r23.entries;
  1438237:                             r21 = r16;
  1438238:                             r21 = r21.resultMapping;
  1438239:                             r23 = r22.bind(r23)(r21);
  1438240:                             r21 = r23;
  1438241:                             r22 = r21[Symbol.iterator];
  1438242:                             r21 = r22().next;
  1438243: case 606:
  1438244:                             r23 = r21;
  1438245:                             r24 = r23().value;
  1438246:                             r23 = r22;
  1438247:                             if(!(r23 !== r5)) { _fun30345_ip = 719; continue _fun30345 }
  1438248: case 620: // try_start_0
  1438249:                             r26 = r24;
  1438250:                             r23 = r26[Symbol.iterator];
  1438251:                             r26 = r23().next;
  1438252:                             r24 = r26;
  1438253:                             r27 = r24().value;
  1438254:                             r24 = r23;
  1438255:                             r24 = r24 === r5;
  1438256:                             r25 = undefined;
  1438257:                             if(r24) { _fun30345_ip = 648; continue _fun30345 }
  1438258: case 645:
  1438259:                             r25 = r27;
  1438260: case 648:
  1438261:                             r11 = r25;
  1438262:                             r25 = undefined;
  1438263:                             if(r24) { _fun30345_ip = 681; continue _fun30345 }
  1438264: case 656:
  1438265:                             r27 = r26().value;
  1438266:                             r26 = r23;
  1438267:                             r26 = r26 === r5;
  1438268:                             r25 = undefined;
  1438269:                             r24 = r26;
  1438270:                             if(r26) { _fun30345_ip = 681; continue _fun30345 }
  1438271: case 675:
  1438272:                             r25 = r27;
  1438273:                             r24 = r26;
  1438274: case 681:
  1438275:                             r10 = r25;
  1438276:                             if(r24) { _fun30345_ip = 690; continue _fun30345 }
  1438277: case 687:
  1438278:                             r23.return();
  1438279: case 690:
  1438280:                             r25 = r13;
  1438281:                             r24 = r11;
  1438282:                             r26 = r17;
  1438283:                             r23 = r10;
  1438284:                             r23 = r26[r23];
  1438285:                             r25[r24] = r23;
  1438286:                             _fun30345_ip = 606; continue _fun30345;
  1438287: case 712: // try_end0 // catch_target0
  1438288:                             CatchBlockStart(arg_register=21);
  1438289:                             r22.return();
  1438290:                             throw r21;
  1438291: case 719:
  1438292:                             r21 = r16;
  1438293:                             r21 = r21.transformResult;
  1438294:                             if(!r21) { _fun30345_ip = 748; continue _fun30345 }
  1438295: case 731:
  1438296:                             r23 = r16;
  1438297:                             r22 = r23.transformResult;
  1438298:                             r21 = r13;
  1438299:                             r21 = r22.bind(r23)(r21);
  1438300: case 748:
~~~

### LoggerScreen NTP refresh effect — pseudo-source 1,447,800–1,447,950

~~~text
  1447800:                             r4 = undefined;
  1447801:                             if(r2) { _fun30397_ip = 201; continue _fun30397 }
  1447802: case 195:
  1447803:                             r4 = r7.promptToRename;
  1447804: case 201:
  1447805:                             r2 = false;
  1447806:                             r9 = r10;
  1447807:                             if(!(r4 === r2)) { _fun30397_ip = 233; continue _fun30397 }
  1447808: case 210:
  1447809:                             r4 = {};
  1447810:                             r15 = r4;
  1447811:                             r14 = r10;
  1447812:                             r10 = copyDataProperties(r16, r15);
  1447813:                             r2 = true;
  1447814:                             r4['autoSubmit'] = r2;
  1447815:                             r9 = r4;
  1447816: case 233:
  1447817:                             var _closure2_slot0 = r9;
  1447818:                             r6 = _closure0_slot47;
  1447819:                             r6 = r6.setupUploadReminder;
  1447820:                             r6 = r6.bind(r1)(r8, r7);
  1447821:                             r5 = r5.setTimeout;
  1447822:                             r0 = 500;
  1447823:                             r4 = function() { // Environment: r4
  1447824:                                 r2 = _closure0_slot13;
  1447825:                                 r6 = r2.Alert;
  1447826:                                 r5 = r6.alert;
  1447827:                                 r2 = _closure0_slot29;
  1447828:                                 r4 = r2.i18n;
  1447829:                                 r3 = r4.t;
  1447830:                                 r1 = 'logger.recoveredStudyTitle';
  1447831:                                 r4 = r3.bind(r4)(r1);
  1447832:                                 r7 = r2.i18n;
  1447833:                                 r3 = r7.t;
  1447834:                                 r1 = 'logger.recoveredStudyMessage';
  1447835:                                 r11 = r3.bind(r7)(r1);
  1447836:                                 r1 = {'text': null, 'onPress': null};
  1447837:                                 r8 = r2.i18n;
  1447838:                                 r7 = r8.t;
  1447839:                                 r2 = 'common.continue';
  1447840:                                 r2 = r7.bind(r8)(r2);
  1447841:                                 r1[0] = r2;
  1447842:                                 r2 = function() { // Original name: onPress, environment: r2
  1447843:                                     r2 = _closure1_slot7;
  1447844:                                     r1 = _closure2_slot0;
  1447845:                                     r0 = undefined;
  1447846:                                     r1 = r2.bind(r0)(r1);
  1447847:                                     return r0;
  1447848:                                 };
  1447849:                                 r1[1] = r2;
  1447850:                                 r2 = new Array(1);
  1447851:                                 r2[0] = r1;
  1447852:                                 r9 = {'cancelable': false};
  1447853:                                 r13 = r6;
  1447854:                                 r12 = r4;
  1447855:                                 r10 = r2;
  1447856:                                 r1 = r14[r5](r13, r12, r11, r10, r9);
  1447857:                                 r0 = undefined;
  1447858:                                 return r0;
  1447859:                             };
  1447860:                             r4 = r5.bind(r1)(r4, r0);
  1447861: case 279:
  1447862:                             return r1;
  1447863:                         }
  1447864:                     };
  1447865:                     r45 = r57.bind(r49)(r45, r56);
  1447866:                     r57 = r49.useEffect;
  1447867:                     r56 = new Array(1);
  1447868:                     r56[0] = r18;
  1447869:                     r45 = function() { // Environment: r22
  1447870:                         _fun30398: for(var _fun30398_ip = 0; ; ) switch(_fun30398_ip) {
  1447871: case 0:
  1447872:                             r6 = _closure1_slot33;
  1447873:                             r2 = null;
  1447874:                             r3 = r6 == r2;
  1447875:                             r1 = undefined;
  1447876:                             r4 = undefined;
  1447877:                             if(r3) { _fun30398_ip = 25; continue _fun30398 }
  1447878: case 20:
  1447879:                             r4 = r6.enabled;
  1447880: case 25:
  1447881:                             if(r4) { _fun30398_ip = 30; continue _fun30398 }
  1447882: case 28:
  1447883:                             return r1;
  1447884: case 30:
  1447885:                             r7 = _closure0_slot68;
  1447886:                             r7 = r7.lastUpdated;
  1447887:                             if(!(r7 == r2)) { _fun30398_ip = 56; continue _fun30398 }
  1447888: case 47:
  1447889:                             r4 = _closure0_slot69;
  1447890:                             r4 = r4.bind(r1)(r6);
  1447891: case 56:
  1447892:                             r6 = global;
  1447893:                             r6 = r6.setInterval;
  1447894:                             r0 = 10800000;
  1447895:                             r5 = function() { // Environment: r5
  1447896:                                 r2 = _closure0_slot69;
  1447897:                                 r1 = _closure1_slot33;
  1447898:                                 r0 = undefined;
  1447899:                                 r1 = r2.bind(r0)(r1);
  1447900:                                 return r0;
  1447901:                             };
  1447902:                             r5 = r6.bind(r1)(r5, r0);
  1447903:                             var _closure2_slot0 = r5;
  1447904:                             r4 = function() { // Environment: r4
  1447905:                                 r1 = global;
  1447906:                                 r2 = r1.clearInterval;
  1447907:                                 r1 = _closure2_slot0;
  1447908:                                 r0 = undefined;
  1447909:                                 r1 = r2.bind(r0)(r1);
  1447910:                                 return r1;
  1447911:                             };
  1447912:                             return r4;
  1447913:                         }
  1447914:                     };
  1447915:                     r45 = r57.bind(r49)(r45, r56);
  1447916:                     r45 = r3.getFlash;
  1447917:                     r45 = r45.bind(r4)(r2);
  1447918:                     _closure1_slot48 = r45;
  1447919:                     r57 = r49.useCallback;
  1447920:                     r56 = new Array(3);
  1447921:                     r56[0] = r55;
  1447922:                     r56[1] = r53;
  1447923:                     r54 = r54.sendPhotos;
  1447924:                     r56[2] = r54;
  1447925:                     r54 = async function(a0) { // Environment: r22
  1447926:                         r0 = undefined;
  1447927:                         r1 = undefined;
  1447928:                         r1 = arguments;
  1447929:                         r4 = r1;
  1447930:                         r3 = makeAsyncIterator;
  1447931:                         r2 = function* (a0) { // Original name: ?anon_0_, environment: r1
  1447932:                             r2 = a0;
  1447933:                             var _closure2_slot0 = r2;
  1447934:                             r0 = 0;
  1447935:                             var _closure2_slot3 = r0;
  1447936:                             var _closure2_slot4 = r0;
  1447937:                             r1 = function* (a0) { // Original name: ?anon_0_, environment: r1
  1447938:                                 _fun38127: for(var _fun38127_ip = 0; ; ) switch(_fun38127_ip) {
  1447939: case 0:
  1447940:                                     r0 = _closure2_slot4;
  1447941:                                     r2 = r0;
  1447942:                                     r4 = 2;
  1447943:                                     if(!(r0 !== r4)) { _fun38127_ip = 663; continue _fun38127 }
  1447944: case 20:
  1447945:                                     r0 = arguments[1];
  1447946:                                     r3 = a0;
  1447947:                                     r5 = r2;
  1447948:                                     r6 = 3;
  1447949:                                     if(!(r5 !== r6)) { _fun38127_ip = 630; continue _fun38127 }
  1447950: case 39: // try_start_0
~~~

### Sensor item parent render, recording-state capture and enable handler — pseudo-source 1,450,700–1,451,700

~~~text
  1450700:                             r3 = r4.recordNewData;
  1450701:                             r1 = null;
  1450702:                             if(!(r3 != r1)) { _fun30411_ip = 107; continue _fun30411 }
  1450703: case 19:
  1450704:                             r10 = a0;
  1450705:                             r2 = {'name': 'annotation', 'time': null, 'values': null};
  1450706:                             r6 = _closure1_slot4;
  1450707:                             r5 = r6.time;
  1450708:                             r0 = 1000000;
  1450709:                             r0 = r5 * r0;
  1450710:                             r2[1] = r0;
  1450711:                             r5 = {'text': null, 'millisecond_press_duration': null};
  1450712:                             r9 = r10.replaceAll;
  1450713:                             r8 = '';
  1450714:                             r7 = ',';
  1450715:                             r7 = r9.bind(r10)(r7, r8);
  1450716:                             r5[0] = r7;
  1450717:                             r6 = r6.duration;
  1450718:                             r5[1] = r6;
  1450719:                             r2[2] = r5;
  1450720:                             r2 = r3.bind(r4)(r2);
  1450721: case 107:
  1450722:                             r1 = undefined;
  1450723:                             return r1;
  1450724:                         }
  1450725:                     };
  1450726:                     r7[5] = r35;
  1450727:                     r7[6] = r28;
  1450728:                     r7 = r18.bind(r4)(r17, r7);
  1450729:                     r14[1] = r7;
  1450730:                     r35 = r9.jsxs;
  1450731:                     r18 = r15.View;
  1450732:                     r17 = {'onLayout': null, 'children': null};
  1450733:                     r7 = function(a0) { // Original name: onLayout, environment: r22
  1450734:                         r2 = _closure1_slot17;
  1450735:                         r1 = a0;
  1450736:                         r1 = r1.nativeEvent;
  1450737:                         r1 = r1.layout;
  1450738:                         r1 = r1.height;
  1450739:                         r0 = undefined;
  1450740:                         r1 = r2.bind(r0)(r1);
  1450741:                         return r0;
  1450742:                     };
  1450743:                     r17[0] = r7;
  1450744:                     r7 = _closure0_slot51;
  1450745:                     r41 = r7.renderIf;
  1450746:                     r40 = !r43;
  1450747:                     if(r43) { _fun21628_ip = 5269; continue _fun21628 }
  1450748: case 5266:
  1450749:                     r40 = !r42;
  1450750: case 5269:
  1450751:                     r45 = r9.jsx;
  1450752:                     r44 = r7.HintBarStack;
  1450753:                     r36 = {'accentColor': null, 'bars': null};
  1450754:                     r36[0] = r28;
  1450755:                     r47 = null;
  1450756:                     if(!r39) { _fun21628_ip = 5374; continue _fun21628 }
  1450757: case 5295:
  1450758:                     r49 = {'key': 'study', 'title': null, 'message': null, 'onPress': null};
  1450759:                     r55 = r21.i18n;
  1450760:                     r54 = r55.t;
  1450761:                     r53 = 'logger.hintBar.studyActive';
  1450762:                     r53 = r54.bind(r55)(r53);
  1450763:                     r49[1] = r53;
  1450764:                     r55 = r21.i18n;
  1450765:                     r54 = r55.t;
  1450766:                     r53 = {'studyName': null};
  1450767:                     r53[0] = r50;
  1450768:                     r50 = 'logger.hintBar.studyActiveMessage';
  1450769:                     r50 = r54.bind(r55)(r50, r53);
  1450770:                     r49[2] = r50;
  1450771:                     r50 = function() { // Original name: onPress, environment: r22
  1450772:                         r4 = _closure1_slot0;
  1450773:                         r3 = r4.navigate;
  1450774:                         r2 = {'fromScreen': null, 'study': null};
  1450775:                         r5 = _closure0_slot29;
  1450776:                         r7 = r5.i18n;
  1450777:                         r6 = r7.t;
  1450778:                         r5 = 'screenTitle.logger';
  1450779:                         r5 = r6.bind(r7)(r5);
  1450780:                         r2[0] = r5;
  1450781:                         r1 = _closure1_slot37;
  1450782:                         r2[1] = r1;
  1450783:                         r1 = 'Study Detail';
  1450784:                         r1 = r3.bind(r4)(r1, r2);
  1450785:                         r0 = undefined;
  1450786:                         return r0;
  1450787:                     };
  1450788:                     r49[3] = r50;
  1450789:                     r47 = r49;
  1450790: case 5374:
  1450791:                     r49 = new Array(2);
  1450792:                     r49[0] = r47;
  1450793:                     r47 = null;
  1450794:                     if(!r26) { _fun21628_ip = 5411; continue _fun21628 }
  1450795: case 5387:
  1450796:                     r50 = r51 != r27;
  1450797:                     r47 = null;
  1450798:                     if(!r50) { _fun21628_ip = 5411; continue _fun21628 }
  1450799: case 5396:
  1450800:                     r50 = _closure0_slot154;
  1450801:                     r48 = r48 != r27;
  1450802:                     r47 = r50.bind(r25)(r51, r52, r48);
  1450803: case 5411:
  1450804:                     r49[1] = r47;
  1450805:                     r48 = r49.filter;
  1450806:                     r47 = function(a0) {
  1450807:                         r0 = null;
  1450808:                         r1 = a0;
  1450809:                         r0 = r1 != r0;
  1450810:                         return r0;
  1450811:                     };
  1450812:                     r47 = r48.bind(r49)(r47);
  1450813:                     r36[1] = r47;
  1450814:                     r36 = r45.bind(r4)(r44, r36);
  1450815:                     r40 = r41.bind(r4)(r40, r36);
  1450816:                     r36 = new Array(3);
  1450817:                     r36[0] = r40;
  1450818:                     r41 = r7.renderIf;
  1450819:                     r45 = r9.jsx;
  1450820:                     r44 = r7.HintBar;
  1450821:                     r40 = {'title': null, 'accentColor': null, 'loading': true};
  1450822:                     r49 = r21.i18n;
  1450823:                     r48 = r49.t;
  1450824:                     r47 = 'logger.hintBar.exporting';
  1450825:                     r47 = r48.bind(r49)(r47);
  1450826:                     r40[0] = r47;
  1450827:                     r40[1] = r28;
  1450828:                     r40 = r45.bind(r4)(r44, r40);
  1450829:                     r40 = r41.bind(r4)(r43, r40);
  1450830:                     r36[1] = r40;
  1450831:                     r41 = r7.renderIf;
  1450832:                     r44 = r9.jsx;
  1450833:                     r43 = r7.HintBar;
  1450834:                     r40 = {'title': null, 'message': null, 'progress': null, 'accentColor': null};
  1450835:                     r50 = r21.i18n;
  1450836:                     r49 = r50.t;
  1450837:                     r48 = {'progress': null};
  1450838:                     r45 = 100;
  1450839:                     r51 = r46 * r45;
  1450840:                     r47 = r51.toFixed;
  1450841:                     r47 = r47.bind(r51)(r25);
  1450842:                     r48[0] = r47;
  1450843:                     r47 = 'logger.hintBar.uploading';
  1450844:                     r47 = r49.bind(r50)(r47, r48);
  1450845:                     r40[0] = r47;
  1450846:                     r49 = r21.i18n;
  1450847:                     r48 = r49.t;
  1450848:                     r47 = 'logger.hintBar.keepAppOpen';
  1450849:                     r47 = r48.bind(r49)(r47);
  1450850:                     r40[1] = r47;
  1450851:                     r46 = r46 * r45;
  1450852:                     r45 = r46.toFixed;
  1450853:                     r45 = r45.bind(r46)(r25);
  1450854:                     r40[2] = r45;
  1450855:                     r40[3] = r28;
  1450856:                     r40 = r44.bind(r4)(r43, r40);
  1450857:                     r40 = r41.bind(r4)(r42, r40);
  1450858:                     r36[2] = r40;
  1450859:                     r17[1] = r36;
  1450860:                     r17 = r35.bind(r4)(r18, r17);
  1450861:                     r14[2] = r17;
  1450862:                     r18 = r7.renderIf;
  1450863:                     r17 = r26;
  1450864:                     if(!r26) { _fun21628_ip = 5686; continue _fun21628 }
  1450865: case 5683:
  1450866:                     r17 = r16;
  1450867: case 5686:
  1450868:                     r36 = r9.jsx;
  1450869:                     r35 = _closure0_slot165;
  1450870:                     r40 = r5;
  1450871:                     if(r40) { _fun21628_ip = 5705; continue _fun21628 }
  1450872: case 5701:
  1450873:                     r40 = new Array(0);
  1450874: case 5705:
  1450875:                     r5 = {'children': null};
  1450876:                     r16 = {'annotationOptions': null, 'accentColor': null, 'isInStudy': null, 'setDialog': null, 'setShowAnnotationPanel': null};
  1450877:                     r16[0] = r40;
  1450878:                     r16[1] = r28;
  1450879:                     r16[2] = r39;
  1450880:                     r16[3] = r38;
  1450881:                     r16[4] = r37;
  1450882:                     r16 = r36.bind(r4)(r35, r16);
  1450883:                     r16 = r18.bind(r4)(r17, r16);
  1450884:                     r14[3] = r16;
  1450885:                     r18 = r9.jsx;
  1450886:                     r17 = r15.SectionList;
  1450887:                     r16 = {'contentContainerStyle': null, 'automaticallyAdjustsScrollIndicatorInsets': false, 'sections': null, 'keyExtractor': null, 'stickySectionHeadersEnabled': true, 'initialNumToRender': 10, 'renderItem': null, 'renderSectionFooter': null, 'renderSectionHeader': null, 'ListFooterComponent': null};
  1450888:                     r16[0] = r30;
  1450889:                     r30 = r34.concat;
  1450890:                     r30 = r30.bind(r34)(r33);
  1450891:                     r16[2] = r30;
  1450892:                     r30 = function(a0) { // Original name: keyExtractor
  1450893:                         r0 = a0;
  1450894:                         r0 = r0.title;
  1450895:                         return r0;
  1450896:                     };
  1450897:                     r16[3] = r30;
  1450898:                     r30 = function(a0) { // Original name: renderItem, environment: r22
  1450899:                         _fun30416: for(var _fun30416_ip = 0; ; ) switch(_fun30416_ip) {
  1450900: case 0:
  1450901:                             r4 = a0;
  1450902:                             r8 = r4.item;
  1450903:                             var _closure2_slot0 = r8;
  1450904:                             r4 = _closure0_slot64;
  1450905:                             r6 = r4.jsx;
  1450906:                             r5 = _closure0_slot82;
  1450907:                             r11 = _closure0_slot173;
  1450908:                             r7 = r11.indexOf;
  1450909:                             r4 = r8.title;
  1450910:                             r4 = r7.bind(r11)(r4);
  1450911:                             r0 = -1;
  1450912:                             r11 = r8;
  1450913:                             if(!(r4 !== r0)) { _fun30416_ip = 161; continue _fun30416 }
  1450914: case 64:
  1450915:                             r4 = {};
  1450916:                             r18 = r4;
  1450917:                             r17 = r8;
  1450918:                             r7 = copyDataProperties(r19, r18);
  1450919:                             r7 = _closure0_slot73;
  1450920:                             if(r7) { _fun30416_ip = 108; continue _fun30416 }
  1450921: case 83:
  1450922:                             r7 = _closure0_slot29;
  1450923:                             r13 = r7.i18n;
  1450924:                             r12 = r13.t;
  1450925:                             r7 = 'logger.installWearOSApp';
  1450926:                             r7 = r12.bind(r13)(r7);
  1450927:                             _fun30416_ip = 152; continue _fun30416;
  1450928: case 108:
  1450929:                             r12 = _closure0_slot72;
  1450930:                             r13 = _closure0_slot29;
  1450931:                             r15 = r13.i18n;
  1450932:                             r14 = r15.t;
  1450933:                             if(r12) { _fun30416_ip = 140; continue _fun30416 }
  1450934: case 129:
  1450935:                             r12 = 'logger.watchDisconnected';
  1450936:                             r12 = r14.bind(r15)(r12);
  1450937:                             _fun30416_ip = 149; continue _fun30416;
  1450938: case 140:
  1450939:                             r13 = 'logger.watchConnected';
  1450940:                             r12 = r14.bind(r15)(r13);
  1450941: case 149:
  1450942:                             r7 = r12;
  1450943: case 152:
  1450944:                             r4['subtitle'] = r7;
  1450945:                             r11 = r4;
  1450946: case 161:
  1450947:                             r4 = {'item': null, 'navigation': null, 'isSensorEnabled': null, 'disabled': null, 'setSensorEnabled': null, 'isRecording': null, 'hasPermission': null, 'requestPermission': null, 'samplingFrequency': null, 'accentColor': null, 'camera': null, 'isInStudy': null, 'showSparkline': null, 'sensorData': null, 'captureTimestamp': null};
  1450948:                             r4[0] = r11;
  1450949:                             r11 = _closure1_slot0;
  1450950:                             r4[1] = r11;
  1450951:                             r11 = _closure0_slot38;
  1450952:                             r14 = r11.getSensorEnabled;
  1450953:                             r12 = _closure1_slot23;
  1450954:                             r13 = r8.title;
  1450955:                             r1 = undefined;
  1450956:                             r13 = r14.bind(r1)(r12, r13);
  1450957:                             r4[2] = r13;
  1450958:                             r13 = _closure1_slot10;
  1450959:                             if(!r13) { _fun30416_ip = 248; continue _fun30416 }
  1450960: case 220:
  1450961:                             r15 = r8.title;
  1450962:                             r14 = r15.toLowerCase;
  1450963:                             r16 = r14.bind(r15)();
  1450964:                             r15 = r16.startsWith;
  1450965:                             r14 = 'bluetooth';
  1450966:                             r13 = r15.bind(r16)(r14);
  1450967: case 248:
  1450968:                             r4[3] = r13;
  1450969:                             r13 = function(a0) { // Original name: setSensorEnabled, environment: r10
  1450970:                                 _fun35947: for(var _fun35947_ip = 0; ; ) switch(_fun35947_ip) {
  1450971: case 0:
  1450972:                                     r8 = a0;
  1450973:                                     var _closure3_slot0 = r8;
  1450974:                                     r3 = _closure1_slot10;
  1450975:                                     if(!r3) { _fun35947_ip = 61; continue _fun35947 }
  1450976: case 23:
  1450977:                                     r3 = _closure2_slot0;
  1450978:                                     r6 = r3.title;
  1450979:                                     r3 = r6.toLowerCase;
  1450980:                                     r7 = r3.bind(r6)();
  1450981:                                     r6 = r7.startsWith;
  1450982:                                     r3 = 'bluetooth';
  1450983:                                     r3 = r6.bind(r7)(r3);
  1450984:                                     if(r3) { _fun35947_ip = 586; continue _fun35947 }
  1450985: case 61:
  1450986:                                     r7 = _closure0_slot38;
  1450987:                                     r11 = r7.isFusionGuardedSensor;
  1450988:                                     r6 = _closure1_slot23;
  1450989:                                     r3 = _closure2_slot0;
  1450990:                                     r10 = r3.title;
  1450991:                                     r1 = undefined;
  1450992:                                     r10 = r11.bind(r1)(r6, r10);
  1450993:                                     if(r10) { _fun35947_ip = 539; continue _fun35947 }
  1450994: case 101:
  1450995:                                     r11 = r3.title;
  1450996:                                     r10 = r11.startsWith;
  1450997:                                     r12 = 'bluetooth';
  1450998:                                     r11 = r10.bind(r11)(r12);
  1450999:                                     r10 = 0;
  1451000:                                     if(!r11) { _fun35947_ip = 158; continue _fun35947 }
  1451001: case 125:
  1451002:                                     r11 = _closure1_slot60;
  1451003:                                     r11 = r11[r0];
  1451004:                                     r14 = r11.data;
  1451005:                                     r13 = r14.filter;
  1451006:                                     r11 = function(a0) { // Environment: r4
  1451007:                                         _fun38136: for(var _fun38136_ip = 0; ; ) switch(_fun38136_ip) {
  1451008: case 0:
  1451009:                                             r2 = a0;
  1451010:                                             r1 = _closure0_slot38;
  1451011:                                             r4 = r1.getSensorEnabled;
  1451012:                                             r3 = _closure1_slot23;
  1451013:                                             r1 = r2.title;
  1451014:                                             r0 = undefined;
  1451015:                                             r1 = r4.bind(r0)(r3, r1);
  1451016:                                             if(!r1) { _fun38136_ip = 58; continue _fun38136 }
  1451017: case 39:
  1451018:                                             r4 = r2.title;
  1451019:                                             r3 = r4.startsWith;
  1451020:                                             r2 = 'bluetooth';
  1451021:                                             r1 = r3.bind(r4)(r2);
  1451022: case 58:
  1451023:                                             return r1;
  1451024:                                         }
  1451025:                                     };
  1451026:                                     r11 = r13.bind(r14)(r11);
  1451027:                                     r10 = r11.length;
  1451028: case 158:
  1451029:                                     r13 = _closure1_slot24;
  1451030:                                     r11 = function(a0) { // Environment: r2
  1451031:                                         _fun38137: for(var _fun38137_ip = 0; ; ) switch(_fun38137_ip) {
  1451032: case 0:
  1451033:                                             r5 = a0;
  1451034:                                             r2 = _closure2_slot0;
  1451035:                                             r4 = r2.title;
  1451036:                                             r3 = r4.startsWith;
  1451037:                                             r1 = 'bluetooth';
  1451038:                                             r1 = r3.bind(r4)(r1);
  1451039:                                             r4 = r5;
  1451040:                                             if(!r1) { _fun38137_ip = 134; continue _fun38137 }
  1451041: case 35:
  1451042:                                             r3 = {};
  1451043:                                             r10 = r5.sensorState;
  1451044:                                             r11 = r3;
  1451045:                                             r6 = copyDataProperties(r12, r11);
  1451046:                                             var _closure2_slot0 = r3;
  1451047:                                             r0 = false;
  1451048:                                             var _closure2_slot1 = r0;
  1451049:                                             r6 = global;
  1451050:                                             r7 = r6.Object;
  1451051:                                             r6 = r7.keys;
  1451052:                                             r8 = r6.bind(r7)(r3);
  1451053:                                             r7 = r8.forEach;
  1451054:                                             r6 = function(a0) { // Environment: r1
  1451055:                                                 _fun39152: for(var _fun39152_ip = 0; ; ) switch(_fun39152_ip) {
  1451056: case 0:
  1451057:                                                     r3 = a0;
  1451058:                                                     var _closure3_slot0 = r3;
  1451059:                                                     r4 = r3.startsWith;
  1451060:                                                     r2 = 'bluetooth';
  1451061:                                                     r2 = r4.bind(r3)(r2);
  1451062:                                                     if(!r2) { _fun39152_ip = 85; continue _fun39152 }
  1451063: case 30:
  1451064:                                                     r2 = _closure1_slot60;
  1451065:                                                     r2 = r2[r0];
  1451066:                                                     r4 = r2.data;
  1451067:                                                     r2 = r4.find;
  1451068:                                                     r1 = function(a0) { // Environment: r1
  1451069:                                                         r1 = a0;
  1451070:                                                         r2 = r1.title;
  1451071:                                                         r1 = _closure3_slot0;
  1451072:                                                         r0 = r2 === r1;
  1451073:                                                         return r0;
  1451074:                                                     };
  1451075:                                                     r1 = r2.bind(r4)(r1);
  1451076:                                                     r0 = null;
  1451077:                                                     if(!(r1 == r0)) { _fun39152_ip = 85; continue _fun39152 }
  1451078: case 67:
  1451079:                                                     r2 = _closure2_slot0;
  1451080:                                                     r0 = delete r2[r3];
  1451081:                                                     r0 = true;
  1451082:                                                     _closure2_slot1 = r0;
  1451083: case 85:
  1451084:                                                     r0 = undefined;
  1451085:                                                     return r0;
  1451086:                                                 }
  1451087:                                             };
  1451088:                                             r6 = r7.bind(r8)(r6);
  1451089:                                             r0 = _closure2_slot1;
  1451090:                                             r4 = r5;
  1451091:                                             if(!r0) { _fun38137_ip = 134; continue _fun38137 }
  1451092: case 113:
  1451093:                                             r1 = {};
  1451094:                                             r11 = r1;
  1451095:                                             r10 = r5;
  1451096:                                             r5 = copyDataProperties(r12, r11);
  1451097:                                             r1['sensorState'] = r3;
  1451098:                                             r4 = r1;
  1451099: case 134:
  1451100:                                             r3 = _closure0_slot38;
  1451101:                                             r3 = r3.setSensorEnabled;
  1451102:                                             r2 = r2.title;
  1451103:                                             r1 = _closure3_slot0;
  1451104:                                             r0 = undefined;
  1451105:                                             r1 = r3.bind(r0)(r4, r2, r1);
  1451106:                                             return r1;
  1451107:                                         }
  1451108:                                     };
  1451109:                                     r11 = r13.bind(r1)(r11);
  1451110:                                     if(!r8) { _fun35947_ip = 185; continue _fun35947 }
  1451111: case 175:
  1451112:                                     r0 = 4;
  1451113:                                     if(!(!(r10 > r0))) { _fun35947_ip = 501; continue _fun35947 }
  1451114: case 185:
  1451115:                                     if(!r8) { _fun35947_ip = 204; continue _fun35947 }
  1451116: case 188:
  1451117:                                     r11 = r3.title;
  1451118:                                     r10 = 'Bluetooth';
  1451119:                                     if(!(r11 !== r10)) { _fun35947_ip = 429; continue _fun35947 }
  1451120: case 204:
  1451121:                                     r11 = r3.title;
  1451122:                                     r10 = 'Camera';
  1451123:                                     if(!(r11 !== r10)) { _fun35947_ip = 251; continue _fun35947 }
  1451124: case 217:
  1451125:                                     r11 = r3.title;
  1451126:                                     r10 = 'Bluetooth';
  1451127:                                     if(!(r11 !== r10)) { _fun35947_ip = 251; continue _fun35947 }
  1451128: case 230:
  1451129:                                     r11 = r3.title;
  1451130:                                     r10 = r11.startsWith;
  1451131:                                     r10 = r10.bind(r11)(r12);
  1451132:                                     if(!r10) { _fun35947_ip = 427; continue _fun35947 }
  1451133: case 251:
  1451134:                                     if(!r8) { _fun35947_ip = 427; continue _fun35947 }
  1451135: case 257:
  1451136:                                     r11 = _closure1_slot38;
  1451137:                                     r10 = 'Off';
  1451138:                                     if(!(r11 === r10)) { _fun35947_ip = 427; continue _fun35947 }
  1451139: case 272:
  1451140:                                     r10 = _closure0_slot13;
  1451141:                                     r14 = r10.Alert;
  1451142:                                     r13 = r14.alert;
  1451143:                                     r16 = _closure0_slot29;
  1451144:                                     r12 = r16.i18n;
  1451145:                                     r11 = r12.t;
  1451146:                                     r10 = 'logger.keepAwakeAlert';
  1451147:                                     r12 = r11.bind(r12)(r10);
  1451148:                                     r15 = r16.i18n;
  1451149:                                     r11 = r15.t;
  1451150:                                     r10 = 'logger.keepAwakeAlertMessage';
  1451151:                                     r11 = r11.bind(r15)(r10);
  1451152:                                     r15 = {'text': null, 'onPress': null, 'style': 'cancel'};
  1451153:                                     r18 = r16.i18n;
  1451154:                                     r17 = r18.t;
  1451155:                                     r10 = 'logger.keepAwakeNo';
  1451156:                                     r10 = r17.bind(r18)(r10);
  1451157:                                     r15[0] = r10;
  1451158:                                     r10 = function() { // Original name: onPress
  1451159:                                         r0 = undefined;
  1451160:                                         return r0;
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
  1451188:                                     r22 = _closure1_slot0;
  1451189:                                     r10 = _closure0_slot29;
  1451190:                                     r15 = r10.i18n;
  1451191:                                     r12 = r15.t;
  1451192:                                     r11 = 'logger.allBluetoothSensors';
  1451193:                                     r20 = r12.bind(r15)(r11);
  1451194:                                     r15 = r10.i18n;
  1451195:                                     r11 = r15.t;
  1451196:                                     r10 = 'logger.bluetoothUpgradeMessage';
  1451197:                                     r19 = r11.bind(r15)(r10);
  1451198:                                     r21 = function() { // Environment: r5
  1451199:                                         r2 = _closure1_slot24;
  1451200:                                         r0 = undefined;
  1451201:                                         r1 = function(a0) { // Environment: r1
  1451202:                                             r2 = _closure0_slot38;
  1451203:                                             r4 = r2.setSensorEnabled;
  1451204:                                             r2 = _closure2_slot0;
  1451205:                                             r3 = r2.title;
  1451206:                                             r0 = false;
  1451207:                                             r1 = undefined;
  1451208:                                             r2 = a0;
  1451209:                                             r2 = r4.bind(r1)(r2, r3, r0);
  1451210:                                             return r2;
  1451211:                                         };
  1451212:                                         r1 = r2.bind(r0)(r1);
  1451213:                                         return r1;
  1451214:                                     };
  1451215:                                     r24 = undefined;
  1451216:                                     r23 = r6;
  1451217:                                     r10 = r25[r14](r24, r23, r22, r21, r20, r19);
  1451218:                                     return r1;
  1451219: case 501:
  1451220:                                     r9 = _closure0_slot51;
  1451221:                                     r12 = r9.subscriptionNag;
  1451222:                                     r22 = _closure1_slot0;
  1451223:                                     r19 = 'Upgrade to unlock more than 5 Bluetooth sensors at once.';
  1451224:                                     r20 = 'Maximum Bluetooth Sensors Reached';
  1451225:                                     r21 = function() { // Environment: r5
  1451226:                                         r2 = _closure1_slot24;
  1451227:                                         r0 = undefined;
  1451228:                                         r1 = function(a0) { // Environment: r1
  1451229:                                             r2 = _closure0_slot38;
  1451230:                                             r4 = r2.setSensorEnabled;
  1451231:                                             r2 = _closure2_slot0;
  1451232:                                             r3 = r2.title;
  1451233:                                             r0 = false;
  1451234:                                             r1 = undefined;
  1451235:                                             r2 = a0;
  1451236:                                             r2 = r4.bind(r1)(r2, r3, r0);
  1451237:                                             return r2;
  1451238:                                         };
  1451239:                                         r1 = r2.bind(r0)(r1);
  1451240:                                         return r1;
  1451241:                                     };
  1451242:                                     r24 = undefined;
  1451243:                                     r23 = r6;
  1451244:                                     r5 = r25[r12](r24, r23, r22, r21, r20, r19);
  1451245:                                     return r1;
  1451246: case 539:
  1451247:                                     r5 = r7.checkFusionRequirements;
  1451248:                                     r4 = _closure1_slot24;
  1451249:                                     r7 = r7.setSensorEnabled;
  1451250:                                     r3 = r3.title;
  1451251:                                     r21 = r7.bind(r1)(r6, r3, r8);
  1451252:                                     r20 = function() { // Environment: r2
  1451253:                                         r2 = _closure1_slot24;
  1451254:                                         r0 = undefined;
  1451255:                                         r1 = function(a0) { // Environment: r1
  1451256:                                             r1 = _closure0_slot38;
  1451257:                                             r4 = r1.setSensorEnabled;
  1451258:                                             r1 = _closure2_slot0;
  1451259:                                             r3 = r1.title;
  1451260:                                             r2 = _closure3_slot0;
  1451261:                                             r0 = undefined;
  1451262:                                             r1 = a0;
  1451263:                                             r1 = r4.bind(r0)(r1, r3, r2);
  1451264:                                             return r1;
  1451265:                                         };
  1451266:                                         r1 = r2.bind(r0)(r1);
  1451267:                                         return r1;
  1451268:                                     };
  1451269:                                     r24 = undefined;
  1451270:                                     r23 = r6;
  1451271:                                     r22 = r4;
  1451272:                                     r2 = r25[r5](r24, r23, r22, r21, r20);
  1451273:                                     return r1;
  1451274: case 586:
  1451275:                                     r1 = undefined;
  1451276:                                     return r1;
  1451277:                                 }
  1451278:                             };
  1451279:                             r4[4] = r13;
  1451280:                             r13 = _closure1_slot1;
  1451281:                             r4[5] = r13;
  1451282:                             r15 = _closure1_slot21;
  1451283:                             r3 = null;
  1451284:                             r2 = r15 == r3;
  1451285:                             r13 = undefined;
  1451286:                             if(r2) { _fun30416_ip = 293; continue _fun30416 }
  1451287: case 284:
  1451288:                             r14 = r8.title;
  1451289:                             r13 = r15[r14];
  1451290: case 293:
  1451291:                             r4[6] = r13;
  1451292:                             r10 = async function() { // Original name: requestPermission, environment: r10
  1451293:                                 r0 = undefined;
  1451294:                                 r1 = undefined;
  1451295:                                 r1 = arguments;
  1451296:                                 r4 = r1;
  1451297:                                 r3 = makeAsyncIterator;
  1451298:                                 r2 = function* () { // Original name: ?anon_0_requestPermission, environment: r1
  1451299:                                     r0 = 0;
  1451300:                                     var _closure3_slot2 = r0;
  1451301:                                     var _closure3_slot3 = r0;
  1451302:                                     r1 = function* () { // Original name: ?anon_0_requestPermission, environment: r1
  1451303:                                         _fun39155: for(var _fun39155_ip = 0; ; ) switch(_fun39155_ip) {
  1451304: case 0:
  1451305:                                             r0 = _closure3_slot3;
  1451306:                                             r2 = r0;
  1451307:                                             r4 = 2;
  1451308:                                             if(!(r0 !== r4)) { _fun39155_ip = 291; continue _fun39155 }
  1451309: case 20:
  1451310:                                             r0 = arguments[1];
  1451311:                                             r3 = arguments[0];
  1451312:                                             r5 = r2;
  1451313:                                             r6 = 3;
  1451314:                                             if(!(r5 !== r6)) { _fun39155_ip = 258; continue _fun39155 }
  1451315: case 39: // try_start_0
  1451316:                                             r2 = r4;
  1451317:                                             _closure3_slot3 = r4;
  1451318:                                             r5 = _closure3_slot2;
  1451319:                                             r8 = 0;
  1451320:                                             if(!(r8 !== r5)) { _fun39155_ip = 176; continue _fun39155 }
  1451321: case 56:
  1451322:                                             r5 = 1;
  1451323:                                             if(!(r3 !== r5)) { _fun39155_ip = 167; continue _fun39155 }
  1451324: case 63:
  1451325:                                             if(!(r3 !== r4)) { _fun39155_ip = 148; continue _fun39155 }
  1451326: case 67:
  1451327:                                             r5 = _closure3_slot0;
  1451328:                                             r7 = _closure3_slot1;
  1451329:                                             _env_r5_slot0 = r0;
  1451330:                                             r10 = _closure2_slot22;
  1451331:                                             r9 = {};
  1451332:                                             r12 = _closure2_slot21;
  1451333:                                             r13 = r9;
  1451334:                                             r11 = copyDataProperties(r14, r13);
  1451335:                                             r7 = _env_r7_slot0;
  1451336:                                             r11 = r7.title;
  1451337:                                             r7 = _env_r5_slot0;
  1451338:                                             r9[11] = r7;
  1451339:                                             r7 = undefined;
  1451340:                                             r7 = r10.bind(r7)(r9);
  1451341:                                             r7 = _env_r5_slot0;
  1451342:                                             r2 = r6;
  1451343:                                             _closure3_slot3 = r6;
  1451344: case 136: // try_end0
  1451345:                                             r5 = {'value': null, 'done': true};
  1451346:                                             r5[0] = r7;
  1451347:                                             return r5;
  1451348: case 148: // try_start_1
  1451349:                                             r2 = r6;
  1451350:                                             _closure3_slot3 = r6;
  1451351: case 155: // try_end1
  1451352:                                             r5 = {'value': null, 'done': true};
  1451353:                                             r5[0] = r0;
  1451354:                                             return r5;
  1451355: case 167: // try_start_2
  1451356:                                             r2 = r6;
  1451357:                                             _closure3_slot3 = r6;
  1451358:                                             throw r0;
  1451359: case 176:
  1451360:                                             var _closure3_slot1 = r5;
  1451361:                                             var _closure3_slot0 = r9;
  1451362:                                             r7 = undefined;
  1451363:                                             var _closure4_slot0 = r7;
  1451364:                                             r7 = _closure1_slot161;
  1451365:                                             r5 = _closure2_slot0;
  1451366:                                             r5 = r5.title;
  1451367:                                             r7 = r7.bind(r8)(r5);
  1451368:                                             r5 = 1;
  1451369:                                             _closure3_slot2 = r5;
  1451370:                                             r2 = r5;
  1451371:                                             _closure3_slot3 = r5;
  1451372: case 235: // try_end2
  1451373:                                             r5 = {'value': null, 'done': false};
  1451374:                                             r5[0] = r7;
  1451375:                                             return r5;
  1451376: case 247: // catch_target0 // catch_target1 // catch_target2
  1451377:                                             CatchBlockStart(arg_register=5);
  1451378:                                             r2 = r6;
  1451379:                                             _closure3_slot3 = r6;
  1451380:                                             throw r5;
  1451381: case 258:
  1451382:                                             r5 = 1;
  1451383:                                             if(!(r3 !== r5)) { _fun39155_ip = 289; continue _fun39155 }
  1451384: case 265:
  1451385:                                             if(!(r3 !== r4)) { _fun39155_ip = 277; continue _fun39155 }
  1451386: case 269:
  1451387:                                             r3 = {'value': undefined, 'done': true};
  1451388:                                             return r3;
  1451389: case 277:
  1451390:                                             r3 = {'value': null, 'done': true};
  1451391:                                             r3[0] = r0;
  1451392:                                             return r3;
  1451393: case 289:
  1451394:                                             throw r0;
  1451395: case 291:
  1451396:                                             r0 = 3;
  1451397:                                             r2 = r0;
  1451398:                                             _closure3_slot3 = r0;
  1451399:                                             r13 = 'Generator functions may not be called on executing generators';
  1451400:                                             r0 = throwTypeError(r14);
  1451401:                                         }
  1451402:                                     };
  1451403:                                     return r1;
  1451404:                                 };
  1451405:                                 r1 = this;
  1451406:                                 r1 = r3.bind(r0)(r2, r1, r4);
  1451407:                                 return r1;
  1451408:                             };
  1451409:                             r4[7] = r10;
  1451410:                             r13 = r11.getSensorSpeed;
  1451411:                             r10 = r8.title;
  1451412:                             r10 = r13.bind(r1)(r12, r10);
  1451413:                             r4[8] = r10;
  1451414:                             r10 = _closure1_slot29;
  1451415:                             r4[9] = r10;
  1451416:                             r10 = {'ref': null, 'flash': null, 'cameraType': null, 'isAudioEnabled': null, 'mode': null, 'quality': null, 'fps': null, 'depth': null, 'lensOrder': null};
  1451417:                             r13 = _closure1_slot34;
  1451418:                             r10[0] = r13;
  1451419:                             r13 = r11.getFlash;
  1451420:                             r15 = r13.bind(r1)(r12);
  1451421:                             r13 = r11.getCameraMode;
  1451422:                             r16 = r13.bind(r1)(r12);
  1451423:                             r14 = 'Video';
  1451424:                             r13 = r15;
  1451425:                             if(!(r16 === r14)) { _fun30416_ip = 397; continue _fun30416 }
  1451426: case 382:
  1451427:                             r14 = 'On';
  1451428:                             r13 = r15;
  1451429:                             if(!(r13 === r14)) { _fun30416_ip = 397; continue _fun30416 }
  1451430: case 393:
  1451431:                             r13 = 'Torch';
  1451432: case 397:
  1451433:                             r10[1] = r13;
  1451434:                             r13 = r11.getCameraType;
  1451435:                             r13 = r13.bind(r1)(r12);
  1451436:                             r10[2] = r13;
  1451437:                             r13 = _closure1_slot39;
  1451438:                             r10[3] = r13;
  1451439:                             r13 = r11.getCameraMode;
  1451440:                             r13 = r13.bind(r1)(r12);
  1451441:                             r10[4] = r13;
  1451442:                             r13 = _closure1_slot36;
  1451443:                             r10[5] = r13;
  1451444:                             r13 = r11.getCameraFps;
  1451445:                             r13 = r13.bind(r1)(r12);
  1451446:                             r10[6] = r13;
  1451447:                             r13 = r11.getCameraDepth;
  1451448:                             r13 = r13.bind(r1)(r12);
  1451449:                             r10[7] = r13;
  1451450:                             r11 = r11.getCameraLensOrder;
  1451451:                             r11 = r11.bind(r1)(r12);
  1451452:                             r10[8] = r11;
  1451453:                             r4[10] = r10;
  1451454:                             r2 = _closure1_slot43;
  1451455:                             r4[11] = r2;
  1451456:                             r10 = _closure1_slot25;
  1451457:                             r4[12] = r10;
  1451458:                             r9 = _closure0_slot105;
  1451459:                             r8 = r8.title;
  1451460:                             r8 = r9[r8];
  1451461:                             if(!(r8 == r3)) { _fun30416_ip = 533; continue _fun30416 }
  1451462: case 529:
  1451463:                             r8 = new Array(0);
  1451464: case 533:
  1451465:                             r4[13] = r8;
  1451466:                             r7 = _closure1_slot35;
  1451467:                             r4[14] = r7;
  1451468:                             r4 = r6.bind(r1)(r5, r4);
  1451469:                             return r4;
  1451470:                         }
  1451471:                     };
  1451472:                     r16[6] = r30;
  1451473:                     r30 = function(a0) { // Original name: renderSectionFooter, environment: r22
  1451474:                         _fun30417: for(var _fun30417_ip = 0; ; ) switch(_fun30417_ip) {
  1451475: case 0:
  1451476:                             r1 = a0;
  1451477:                             r1 = r1.section;
  1451478:                             r11 = r1.footer;
  1451479:                             if(!r11) { _fun30417_ip = 268; continue _fun30417 }
  1451480: case 21:
  1451481:                             r1 = _closure1_slot1;
  1451482:                             if(r1) { _fun30417_ip = 268; continue _fun30417 }
  1451483: case 34:
  1451484:                             r9 = _closure0_slot64;
  1451485:                             r3 = r9.jsx;
  1451486:                             r8 = _closure0_slot13;
  1451487:                             r2 = r8.View;
  1451488:                             r1 = {'style': null, 'children': null};
  1451489:                             r4 = _closure0_slot176;
  1451490:                             r1[0] = r4;
  1451491:                             r6 = r9.jsxs;
  1451492:                             r5 = r8.TouchableOpacity;
  1451493:                             r4 = {'style': null, 'onPress': null, 'disabled': null, 'children': null};
  1451494:                             r10 = {'flexDirection': 'row', 'alignItems': 'center', 'justifyContent': 'center', 'paddingVertical': 25};
  1451495:                             r4[0] = r10;
  1451496:                             r10 = function() { // Original name: onPress, environment: r7
  1451497:                                 r17 = _closure1_slot10;
  1451498:                                 r16 = _closure1_slot11;
  1451499:                                 r14 = _closure1_slot58;
  1451500:                                 r10 = _closure1_slot59;
  1451501:                                 r4 = _closure0_slot42;
  1451502:                                 r5 = r4.startScan;
  1451503:                                 r12 = 1000;
  1451504:                                 r13 = null;
  1451505:                                 r3 = undefined;
  1451506:                                 r15 = new Array(0);
  1451507:                                 r9 = 'Off';
  1451508:                                 r11 = r10 !== r9;
  1451509:                                 r18 = undefined;
  1451510:                                 r4 = r19[r5](r18, r17, r16, r15, r14, r13, r12, r11);
  1451511:                                 return r3;
  1451512:                             };
  1451513:                             r4[1] = r10;
  1451514:                             r7 = _closure1_slot10;
  1451515:                             r4[2] = r7;
  1451516:                             r12 = r9.jsx;
  1451517:                             r7 = _closure0_slot2;
  1451518:                             r10 = r7.default;
  1451519:                             r7 = {'name': 'bluetooth', 'size': 20, 'color': null};
  1451520:                             r13 = _closure0_slot33;
  1451521:                             r14 = r13.default;
  1451522:                             r14 = r14.grey3;
  1451523:                             r7[2] = r14;
  1451524:                             r0 = undefined;
  1451525:                             r10 = r12.bind(r0)(r10, r7);
  1451526:                             r7 = new Array(2);
  1451527:                             r7[0] = r10;
  1451528:                             r10 = r9.jsx;
  1451529:                             r9 = r8.Text;
  1451530:                             r8 = {'style': null, 'children': null};
  1451531:                             r12 = {'maxWidth': '80%', 'color': null, 'fontSize': 15, 'fontFamily': null, 'marginLeft': 5};
  1451532:                             r14 = r13.default;
  1451533:                             r14 = r14.grey3;
  1451534:                             r12[1] = r14;
  1451535:                             r13 = r13.default;
  1451536:                             r13 = r13.boldFont;
  1451537:                             r12[3] = r13;
  1451538:                             r8[0] = r12;
  1451539:                             r8[1] = r11;
  1451540:                             r8 = r10.bind(r0)(r9, r8);
  1451541:                             r7[1] = r8;
  1451542:                             r4[3] = r7;
  1451543:                             r4 = r6.bind(r0)(r5, r4);
  1451544:                             r1[1] = r4;
  1451545:                             r1 = r3.bind(r0)(r2, r1);
  1451546:                             return r1;
  1451547: case 268:
  1451548:                             r0 = null;
  1451549:                             return r0;
  1451550:                         }
  1451551:                     };
  1451552:                     r16[7] = r30;
  1451553:                     r30 = function(a0) { // Original name: renderSectionHeader, environment: r22
  1451554:                         _fun30418: for(var _fun30418_ip = 0; ; ) switch(_fun30418_ip) {
  1451555: case 0:
  1451556:                             r3 = a0;
  1451557:                             r3 = r3.section;
  1451558:                             r14 = r3.title;
  1451559:                             r9 = r3.refreshable;
  1451560:                             r18 = _closure0_slot64;
  1451561:                             r5 = r18.jsxs;
  1451562:                             r17 = _closure0_slot13;
  1451563:                             r4 = r17.View;
  1451564:                             r3 = {'style': null, 'children': null};
  1451565:                             r10 = _closure0_slot177;
  1451566:                             r6 = r10.headerView;
  1451567:                             r3[0] = r6;
  1451568:                             r8 = r18.jsx;
  1451569:                             r7 = r17.Text;
  1451570:                             r6 = {'style': null, 'children': null};
  1451571:                             r10 = r10.header;
  1451572:                             r6[0] = r10;
  1451573:                             r11 = _closure0_slot94;
  1451574:                             r12 = r11[r14];
  1451575:                             r10 = r14;
  1451576:                             if(!r12) { _fun30418_ip = 146; continue _fun30418 }
  1451577: case 101:
  1451578:                             r12 = _closure0_slot29;
  1451579:                             r13 = r12.i18n;
  1451580:                             r12 = r13.t;
  1451581:                             r15 = r11[r14];
  1451582:                             r11 = global;
  1451583:                             r11 = r11.HermesInternal;
  1451584:                             r14 = r11.concat;
  1451585:                             r11 = 'logger.sectionTitles.';
  1451586:                             r11 = r14.bind(r11)(r15);
  1451587:                             r10 = r12.bind(r13)(r11);
  1451588: case 146:
  1451589:                             r6[1] = r10;
  1451590:                             r1 = undefined;
  1451591:                             r7 = r8.bind(r1)(r7, r6);
  1451592:                             r6 = new Array(2);
  1451593:                             r6[0] = r7;
  1451594:                             r12 = _closure0_slot51;
  1451595:                             r8 = r12.renderIf;
  1451596:                             if(!r9) { _fun30418_ip = 189; continue _fun30418 }
  1451597: case 182:
  1451598:                             r7 = _closure1_slot1;
  1451599:                             r9 = !r7;
  1451600: case 189:
  1451601:                             r11 = r18.jsxs;
  1451602:                             r10 = r17.View;
  1451603:                             r7 = {'style': null, 'children': null};
  1451604:                             r13 = {'flexDirection': 'row'};
  1451605:                             r7[0] = r13;
  1451606:                             r13 = r12.renderIf;
  1451607:                             r12 = _closure1_slot60;
  1451608:                             r12 = r12[r0];
  1451609:                             r12 = r12.data;
  1451610:                             r12 = r12.length;
  1451611:                             r0 = 0;
  1451612:                             r2 = r12 > r0;
  1451613:                             r15 = r18.jsxs;
  1451614:                             r14 = r17.TouchableOpacity;
  1451615:                             r12 = {'style': null, 'onPressIn': null, 'children': null};
  1451616:                             r16 = {'marginRight': 20, 'flexDirection': 'row', 'alignItems': 'center'};
  1451617:                             r12[0] = r16;
  1451618:                             r16 = function() { // Original name: onPressIn, environment: r19
  1451619:                                 r3 = _closure0_slot42;
  1451620:                                 r3 = r3.clearSensors;
  1451621:                                 r1 = undefined;
  1451622:                                 r3 = r3.bind(r1)();
  1451623:                                 r3 = _closure1_slot16;
  1451624:                                 r2 = _closure1_slot15;
  1451625:                                 r0 = 1;
  1451626:                                 r2 = r2 + r0;
  1451627:                                 r2 = r3.bind(r1)(r2);
  1451628:                                 return r1;
  1451629:                             };
  1451630:                             r12[1] = r16;
  1451631:                             r24 = r18.jsx;
  1451632:                             r16 = _closure0_slot1;
  1451633:                             r22 = r16.default;
  1451634:                             r20 = {'name': 'eraser', 'size': 15, 'color': null};
  1451635:                             r23 = _closure0_slot33;
  1451636:                             r25 = r23.default;
  1451637:                             r25 = r25.grey3;
  1451638:                             r20[2] = r25;
  1451639:                             r22 = r24.bind(r1)(r22, r20);
  1451640:                             r20 = new Array(2);
  1451641:                             r20[0] = r22;
  1451642:                             r25 = r18.jsx;
  1451643:                             r24 = r17.Text;
  1451644:                             r22 = {'style': null, 'children': null};
  1451645:                             r26 = {'fontSize': 15, 'color': null, 'fontFamily': null, 'marginLeft': 5};
  1451646:                             r27 = r23.default;
  1451647:                             r27 = r27.grey3;
  1451648:                             r26[1] = r27;
  1451649:                             r27 = r23.default;
  1451650:                             r27 = r27.boldFont;
  1451651:                             r26[2] = r27;
  1451652:                             r22[0] = r26;
  1451653:                             r21 = _closure0_slot29;
  1451654:                             r28 = r21.i18n;
  1451655:                             r27 = r28.t;
  1451656:                             r26 = 'logger.clear';
  1451657:                             r26 = r27.bind(r28)(r26);
  1451658:                             r22[1] = r26;
  1451659:                             r22 = r25.bind(r1)(r24, r22);
  1451660:                             r20[1] = r22;
  1451661:                             r12[2] = r20;
  1451662:                             r12 = r15.bind(r1)(r14, r12);
  1451663:                             r13 = r13.bind(r1)(r2, r12);
  1451664:                             r12 = new Array(2);
  1451665:                             r12[0] = r13;
  1451666:                             r15 = r18.jsxs;
  1451667:                             r14 = r17.TouchableOpacity;
  1451668:                             r13 = {'style': null, 'onPressIn': null, 'children': null};
  1451669:                             r20 = {'marginRight': 10, 'flexDirection': 'row', 'alignItems': 'center'};
  1451670:                             r13[0] = r20;
  1451671:                             r20 = function() { // Original name: onPressIn, environment: r19
  1451672:                                 r17 = _closure1_slot10;
  1451673:                                 r16 = _closure1_slot11;
  1451674:                                 r14 = _closure1_slot58;
  1451675:                                 r10 = _closure1_slot59;
  1451676:                                 r4 = _closure0_slot42;
  1451677:                                 r5 = r4.startScan;
  1451678:                                 r12 = 1000;
  1451679:                                 r13 = null;
  1451680:                                 r3 = undefined;
  1451681:                                 r15 = new Array(0);
  1451682:                                 r9 = 'Off';
  1451683:                                 r11 = r10 !== r9;
  1451684:                                 r18 = undefined;
  1451685:                                 r4 = r19[r5](r18, r17, r16, r15, r14, r13, r12, r11);
  1451686:                                 return r3;
  1451687:                             };
  1451688:                             r13[1] = r20;
  1451689:                             r20 = _closure1_slot10;
  1451690:                             r24 = r18.jsx;
  1451691:                             if(r20) { _fun30418_ip = 543; continue _fun30418 }
  1451692: case 506:
  1451693:                             r19 = r16.default;
  1451694:                             r16 = {'name': 'sync', 'size': 15, 'color': null};
  1451695:                             r22 = r23.default;
  1451696:                             r22 = r22.grey3;
  1451697:                             r16[2] = r22;
  1451698:                             r19 = r24.bind(r1)(r19, r16);
  1451699:                             _fun30418_ip = 579; continue _fun30418;
  1451700: case 543:
~~~

### LoggerScreen recording-state and sensor-enabled asynchronous consumers — pseudo-source 1,449,300–1,450,100

~~~text
  1449300:                                     r2 = 'Startup catch-up failed:';
  1449301:                                     r2 = r3.bind(r4)(r2, r5);
  1449302: case 61:
  1449303:                                     return r0;
  1449304:                                 }
  1449305:                             };
  1449306:                             r5 = r6.bind(r7)(r5);
  1449307:                             r4 = _closure0_slot18;
  1449308:                             r8 = r4.watchEvents;
  1449309:                             r1 = null;
  1449310:                             r2 = r8 == r1;
  1449311:                             r5 = undefined;
  1449312:                             if(r2) { _fun30407_ip = 88; continue _fun30407 }
  1449313: case 73:
  1449314:                             r7 = r8.addListener;
  1449315:                             r6 = 'file-received';
  1449316:                             r5 = r7.bind(r8)(r6, r9);
  1449317: case 88:
  1449318:                             var _closure2_slot0 = r5;
  1449319:                             r8 = r4.watchEvents;
  1449320:                             r1 = r8 == r1;
  1449321:                             r4 = undefined;
  1449322:                             if(r1) { _fun30407_ip = 127; continue _fun30407 }
  1449323: case 107:
  1449324:                             r7 = r8.addListener;
  1449325:                             r6 = 'message';
  1449326:                             r5 = async function(a0, a1) { // Environment: r3
  1449327:                                 r0 = undefined;
  1449328:                                 r1 = undefined;
  1449329:                                 r1 = arguments;
  1449330:                                 r4 = r1;
  1449331:                                 r3 = makeAsyncIterator;
  1449332:                                 r2 = function* (a0, a1) { // Original name: ?anon_0_, environment: r1
  1449333:                                     r2 = a0;
  1449334:                                     var _closure3_slot0 = r2;
  1449335:                                     r2 = a1;
  1449336:                                     var _closure3_slot1 = r2;
  1449337:                                     r0 = 0;
  1449338:                                     var _closure3_slot3 = r0;
  1449339:                                     var _closure3_slot2 = r0;
  1449340:                                     r1 = function* (a0, a1) { // Original name: ?anon_0_, environment: r1
  1449341:                                         _fun39147: for(var _fun39147_ip = 0; ; ) switch(_fun39147_ip) {
  1449342: case 0:
  1449343:                                             r0 = _closure3_slot2;
  1449344:                                             r2 = r0;
  1449345:                                             r4 = 2;
  1449346:                                             if(!(r0 !== r4)) { _fun39147_ip = 670; continue _fun39147 }
  1449347: case 20:
  1449348:                                             r0 = a1;
  1449349:                                             r3 = a0;
  1449350:                                             r5 = r2;
  1449351:                                             r6 = 3;
  1449352:                                             if(!(r5 !== r6)) { _fun39147_ip = 637; continue _fun39147 }
  1449353: case 39: // try_start_0
  1449354:                                             r2 = r4;
  1449355:                                             _closure3_slot2 = r4;
  1449356:                                             r5 = _closure3_slot3;
  1449357:                                             r9 = 0;
  1449358:                                             if(!(r9 !== r5)) { _fun39147_ip = 110; continue _fun39147 }
  1449359: case 56:
  1449360:                                             r5 = 1;
  1449361:                                             if(!(r3 !== r5)) { _fun39147_ip = 101; continue _fun39147 }
  1449362: case 63:
  1449363:                                             if(!(r3 !== r4)) { _fun39147_ip = 82; continue _fun39147 }
  1449364: case 67:
  1449365:                                             r2 = r6;
  1449366:                                             _closure3_slot2 = r6;
  1449367: case 74: // try_end0
  1449368:                                             r5 = {'value': undefined, 'done': true};
  1449369:                                             return r5;
  1449370: case 82: // try_start_1
  1449371:                                             r2 = r6;
  1449372:                                             _closure3_slot2 = r6;
  1449373: case 89: // try_end1
  1449374:                                             r5 = {'value': null, 'done': true};
  1449375:                                             r5[0] = r0;
  1449376:                                             return r5;
  1449377: case 101: // try_start_2
  1449378:                                             r2 = r6;
  1449379:                                             _closure3_slot2 = r6;
  1449380:                                             throw r0;
  1449381: case 110:
  1449382:                                             r5 = _closure3_slot0;
  1449383:                                             r12 = _closure3_slot1;
  1449384:                                             r10 = r5.log;
  1449385:                                             r8 = null;
  1449386:                                             if(!(r10 == r8)) { _fun39147_ip = 558; continue _fun39147 }
  1449387: case 135:
  1449388:                                             r10 = r5.watch;
  1449389:                                             if(!(r10 != r8)) { _fun39147_ip = 611; continue _fun39147 }
  1449390: case 148:
  1449391:                                             r11 = r5.watch;
  1449392:                                             r10 = 'start';
  1449393:                                             if(!(r11 === r10)) { _fun39147_ip = 176; continue _fun39147 }
  1449394: case 162:
  1449395:                                             r10 = _closure2_slot1;
  1449396:                                             if(!r10) { _fun39147_ip = 459; continue _fun39147 }
  1449397: case 176:
  1449398:                                             r11 = r5.watch;
  1449399:                                             r10 = 'stop';
  1449400:                                             if(!(r11 === r10)) { _fun39147_ip = 204; continue _fun39147 }
  1449401: case 190:
  1449402:                                             r10 = _closure2_slot1;
  1449403:                                             if(r10) { _fun39147_ip = 459; continue _fun39147 }
  1449404: case 204:
  1449405:                                             r10 = r5.watch;
  1449406:                                             r11 = r10[r0];
  1449407:                                             r10 = 'A';
  1449408:                                             if(!(r11 !== r10)) { _fun39147_ip = 329; continue _fun39147 }
  1449409: case 222:
  1449410:                                             r11 = r5.watch;
  1449411:                                             r10 = 'ping';
  1449412:                                             if(!(r11 === r10)) { _fun39147_ip = 611; continue _fun39147 }
  1449413: case 239:
  1449414:                                             if(!(r12 != r8)) { _fun39147_ip = 281; continue _fun39147 }
  1449415: case 243:
  1449416:                                             r13 = _closure1_slot157;
  1449417:                                             r11 = _closure2_slot1;
  1449418:                                             r10 = _closure2_slot23;
  1449419:                                             r11 = r13.bind(r9)(r11, r10);
  1449420:                                             r10 = undefined;
  1449421:                                             r10 = r12.bind(r10)(r11);
  1449422:                                             _fun39147_ip = 611; continue _fun39147;
  1449423: case 281:
  1449424:                                             r11 = _closure1_slot18;
  1449425:                                             r12 = r11.sendMessage;
  1449426:                                             r13 = _closure1_slot157;
  1449427:                                             r11 = _closure2_slot1;
  1449428:                                             r10 = _closure2_slot23;
  1449429:                                             r11 = r13.bind(r9)(r11, r10);
  1449430:                                             r10 = undefined;
  1449431:                                             r10 = r12.bind(r10)(r11);
  1449432:                                             _fun39147_ip = 611; continue _fun39147;
  1449433: case 329:
  1449434:                                             r12 = r5.watch;
  1449435:                                             r11 = r12.substring;
  1449436:                                             r10 = 1;
  1449437:                                             r16 = r11.bind(r12)(r10);
  1449438:                                             r11 = _closure1_slot15;
  1449439:                                             r10 = r11.recordNewData;
  1449440:                                             if(!(r10 != r8)) { _fun39147_ip = 611; continue _fun39147 }
  1449441: case 370:
  1449442:                                             r8 = {'name': 'annotation', 'time': null, 'values': null};
  1449443:                                             r12 = global;
  1449444:                                             r13 = r12.Date;
  1449445:                                             r12 = r13.now;
  1449446:                                             r13 = r12.bind(r13)();
  1449447:                                             r12 = 1000000;
  1449448:                                             r12 = r13 * r12;
  1449449:                                             r8[1] = r12;
  1449450:                                             r12 = {'text': null, 'millisecond_press_duration': 0};
  1449451:                                             r15 = r16.replaceAll;
  1449452:                                             r14 = '';
  1449453:                                             r13 = ',';
  1449454:                                             r13 = r15.bind(r16)(r13, r14);
  1449455:                                             r12[0] = r13;
  1449456:                                             r8[2] = r12;
  1449457:                                             r8 = r10.bind(r11)(r8);
  1449458:                                             _fun39147_ip = 611; continue _fun39147;
  1449459: case 459:
  1449460:                                             r24 = _closure1_slot146;
  1449461:                                             r38 = _closure2_slot1;
  1449462:                                             r37 = _closure2_slot2;
  1449463:                                             r36 = _closure2_slot23;
  1449464:                                             r35 = _closure2_slot24;
  1449465:                                             r32 = _closure2_slot50;
  1449466:                                             r31 = _closure2_slot51;
  1449467:                                             r30 = _closure2_slot52;
  1449468:                                             r29 = _closure2_slot53;
  1449469:                                             r27 = _closure2_slot0;
  1449470:                                             r26 = _closure2_slot13;
  1449471:                                             r25 = _closure2_slot35;
  1449472:                                             r28 = true;
  1449473:                                             r34 = false;
  1449474:                                             r10 = undefined;
  1449475:                                             r33 = function() { // Environment: r10
  1449476:                                                 r0 = undefined;
  1449477:                                                 return r0;
  1449478:                                             };
  1449479:                                             r39 = undefined;
  1449480:                                             r10 = r40[r24](r39, r38, r37, r36, r35, r34, r33, r32, r31, r30, r29, r28, r27, r26, r25);
  1449481:                                             r8 = 1;
  1449482:                                             _closure3_slot3 = r8;
  1449483:                                             r2 = r8;
  1449484:                                             _closure3_slot2 = r8;
  1449485: case 546: // try_end2
  1449486:                                             r8 = {'value': null, 'done': false};
  1449487:                                             r8[0] = r10;
  1449488:                                             return r8;
  1449489: case 558: // try_start_3
  1449490:                                             r10 = _closure2_slot40;
  1449491:                                             if(!r10) { _fun39147_ip = 611; continue _fun39147 }
  1449492: case 569:
  1449493:                                             r8 = _closure2_slot41;
  1449494:                                             if(!(r8 === r9)) { _fun39147_ip = 611; continue _fun39147 }
  1449495: case 577:
  1449496:                                             r7 = _closure1_slot55;
  1449497:                                             r8 = r7.addLogLine;
  1449498:                                             r7 = r5.log;
  1449499:                                             r5 = 'watch: ';
  1449500:                                             r7 = r5 + r7;
  1449501:                                             r5 = undefined;
  1449502:                                             r5 = r8.bind(r5)(r7);
  1449503: case 611:
  1449504:                                             r2 = r6;
  1449505:                                             _closure3_slot2 = r6;
  1449506: case 618: // try_end3
  1449507:                                             r5 = {'value': undefined, 'done': true};
  1449508:                                             return r5;
  1449509: case 626: // catch_target0 // catch_target1 // catch_target2 // catch_target3
  1449510:                                             CatchBlockStart(arg_register=5);
  1449511:                                             r2 = r6;
  1449512:                                             _closure3_slot2 = r6;
  1449513:                                             throw r5;
  1449514: case 637:
  1449515:                                             r5 = 1;
  1449516:                                             if(!(r3 !== r5)) { _fun39147_ip = 668; continue _fun39147 }
  1449517: case 644:
  1449518:                                             if(!(r3 !== r4)) { _fun39147_ip = 656; continue _fun39147 }
  1449519: case 648:
  1449520:                                             r3 = {'value': undefined, 'done': true};
  1449521:                                             return r3;
  1449522: case 656:
  1449523:                                             r3 = {'value': null, 'done': true};
  1449524:                                             r3[0] = r0;
  1449525:                                             return r3;
  1449526: case 668:
  1449527:                                             throw r0;
  1449528: case 670:
  1449529:                                             r0 = 3;
  1449530:                                             r2 = r0;
  1449531:                                             _closure3_slot2 = r0;
  1449532:                                             r38 = 'Generator functions may not be called on executing generators';
  1449533:                                             r0 = throwTypeError(r39);
  1449534:                                         }
  1449535:                                     };
  1449536:                                     return r1;
  1449537:                                 };
  1449538:                                 r1 = this;
  1449539:                                 r1 = r3.bind(r0)(r2, r1, r4);
  1449540:                                 return r1;
  1449541:                             };
  1449542:                             r4 = r7.bind(r8)(r6, r5);
  1449543: case 127:
  1449544:                             var _closure2_slot1 = r4;
  1449545:                             r3 = function() { // Environment: r3
  1449546:                                 _fun35944: for(var _fun35944_ip = 0; ; ) switch(_fun35944_ip) {
  1449547: case 0:
  1449548:                                     r3 = _closure2_slot0;
  1449549:                                     r0 = null;
  1449550:                                     if(!(r3 != r0)) { _fun35944_ip = 19; continue _fun35944 }
  1449551: case 13:
  1449552:                                     r1 = undefined;
  1449553:                                     r3 = r3.bind(r1)();
  1449554: case 19:
  1449555:                                     r2 = _closure2_slot1;
  1449556:                                     if(!(r2 != r0)) { _fun35944_ip = 33; continue _fun35944 }
  1449557: case 27:
  1449558:                                     r0 = undefined;
  1449559:                                     r2 = r2.bind(r0)();
  1449560: case 33:
  1449561:                                     r0 = undefined;
  1449562:                                     return r0;
  1449563:                                 }
  1449564:                             };
  1449565:                             return r3;
  1449566:                         }
  1449567:                     };
  1449568:                     r7 = r31.bind(r49)(r7, r9);
  1449569:                     r9 = r3.getSensorEnabled;
  1449570:                     r7 = 'Heart Rate';
  1449571:                     r61 = r9.bind(r4)(r2, r7);
  1449572:                     r9 = r3.getSensorEnabled;
  1449573:                     r7 = 'Wrist Motion';
  1449574:                     r60 = r9.bind(r4)(r2, r7);
  1449575:                     r7 = r3.getSensorEnabled;
  1449576:                     r45 = 'Watch Location';
  1449577:                     r59 = r7.bind(r4)(r2, r45);
  1449578:                     r9 = r3.getSensorEnabled;
  1449579:                     r7 = 'Watch Barometer';
  1449580:                     r57 = r9.bind(r4)(r2, r7);
  1449581:                     r9 = r3.getSensorEnabled;
  1449582:                     r7 = 'Watch Magnetometer';
  1449583:                     r56 = r9.bind(r4)(r2, r7);
  1449584:                     r9 = r3.getSensorEnabled;
  1449585:                     r7 = 'Watch Compass';
  1449586:                     r54 = r9.bind(r4)(r2, r7);
  1449587:                     r9 = r3.getSensorEnabled;
  1449588:                     r7 = 'Watch Microphone';
  1449589:                     r7 = r9.bind(r4)(r2, r7);
  1449590:                     r31 = r49.useEffect;
  1449591:                     r62 = _closure0_slot72;
  1449592:                     r9 = new Array(10);
  1449593:                     r9[0] = r62;
  1449594:                     r9[1] = r61;
  1449595:                     r9[2] = r60;
  1449596:                     r9[3] = r59;
  1449597:                     r9[4] = r57;
  1449598:                     r9[5] = r56;
  1449599:                     r9[6] = r54;
  1449600:                     r9[7] = r7;
  1449601:                     r9[8] = r26;
  1449602:                     r9[9] = r2;
  1449603:                     r7 = function() { // Environment: r22
  1449604:                         _fun30408: for(var _fun30408_ip = 0; ; ) switch(_fun30408_ip) {
  1449605: case 0:
  1449606:                             r4 = _closure0_slot72;
  1449607:                             if(!r4) { _fun30408_ip = 42; continue _fun30408 }
  1449608: case 13:
  1449609:                             r4 = _closure0_slot73;
  1449610:                             if(r4) { _fun30408_ip = 42; continue _fun30408 }
  1449611: case 20:
  1449612:                             r1 = true;
  1449613:                             _closure0_slot73 = r1;
  1449614:                             r5 = _closure1_slot16;
  1449615:                             r1 = undefined;
  1449616:                             r4 = function(a0) {
  1449617:                                 r0 = 1;
  1449618:                                 r1 = a0;
  1449619:                                 r1 = r1 + r0;
  1449620:                                 return r1;
  1449621:                             };
  1449622:                             r4 = r5.bind(r1)(r4);
  1449623: case 42:
  1449624:                             r4 = _closure0_slot158;
  1449625:                             r3 = _closure1_slot1;
  1449626:                             r2 = _closure1_slot23;
  1449627:                             r0 = 0;
  1449628:                             r1 = r4.bind(r0)(r3, r2);
  1449629:                             r1 = undefined;
  1449630:                             return r1;
  1449631:                         }
  1449632:                     };
  1449633:                     r7 = r31.bind(r49)(r7, r9);
  1449634:                     r7 = _closure0_slot172;
  1449635:                     r9 = r7.bind(r25)(r2);
  1449636:                     r31 = r3.getSensorEnabled;
  1449637:                     r7 = 'Camera';
  1449638:                     r7 = r31.bind(r4)(r2, r7);
  1449639:                     if(!r7) { _fun21628_ip = 3044; continue _fun21628 }
  1449640: case 3021:
  1449641:                     r31 = r14 == r27;
  1449642:                     r49 = undefined;
  1449643:                     if(r31) { _fun21628_ip = 3036; continue _fun21628 }
  1449644: case 3030:
  1449645:                     r49 = r14.Camera;
  1449646: case 3036:
  1449647:                     r31 = 'denied';
  1449648:                     r7 = r49 === r31;
  1449649: case 3044:
  1449650:                     r31 = r3.getCoordinatesCloaking;
  1449651:                     r49 = r31.bind(r4)(r2);
  1449652:                     r31 = new Array(0);
  1449653:                     r54 = r3.getStream;
  1449654:                     r54 = r54.bind(r4)(r2);
  1449655:                     r54 = r54.enabled;
  1449656:                     if(!r54) { _fun21628_ip = 3111; continue _fun21628 }
  1449657: case 3078:
  1449658:                     r56 = r31.push;
  1449659:                     r54 = _closure0_slot29;
  1449660:                     r59 = r54.i18n;
  1449661:                     r57 = r59.t;
  1449662:                     r54 = 'stream.enabled';
  1449663:                     r54 = r57.bind(r59)(r54);
  1449664:                     r54 = r56.bind(r31)(r54);
  1449665: case 3111:
  1449666:                     r54 = r55.enabled;
  1449667:                     if(!r54) { _fun21628_ip = 3230; continue _fun21628 }
  1449668: case 3119:
  1449669:                     r57 = r31.push;
  1449670:                     if(!r26) { _fun21628_ip = 3136; continue _fun21628 }
  1449671: case 3127:
  1449672:                     r54 = r50.http;
  1449673:                     if(r54) { _fun21628_ip = 3161; continue _fun21628 }
  1449674: case 3136:
  1449675:                     r54 = _closure0_slot29;
  1449676:                     r60 = r54.i18n;
  1449677:                     r59 = r60.t;
  1449678:                     r56 = 'logger.httpPush';
  1449679:                     r56 = r59.bind(r60)(r56);
  1449680:                     _fun21628_ip = 3187; continue _fun21628;
  1449681: case 3161:
  1449682:                     r60 = _closure0_slot29;
  1449683:                     r62 = r60.i18n;
  1449684:                     r61 = r62.t;
  1449685:                     r59 = 'logger.httpPushDataDropped';
  1449686:                     r56 = r61.bind(r62)(r59);
  1449687:                     r54 = r60;
  1449688: case 3187:
  1449689:                     r56 = r57.bind(r31)(r56);
  1449690:                     r55 = r55.skip;
  1449691:                     if(!r55) { _fun21628_ip = 3230; continue _fun21628 }
  1449692: case 3201:
  1449693:                     r55 = r31.push;
  1449694:                     r57 = r54.i18n;
  1449695:                     r56 = r57.t;
  1449696:                     r54 = 'logger.skipWriting';
  1449697:                     r54 = r56.bind(r57)(r54);
  1449698:                     r54 = r55.bind(r31)(r54);
  1449699: case 3230:
  1449700:                     r54 = r53.enabled;
  1449701:                     if(!r54) { _fun21628_ip = 3308; continue _fun21628 }
  1449702: case 3238:
  1449703:                     r54 = r53.skip;
  1449704:                     if(!r54) { _fun21628_ip = 3308; continue _fun21628 }
  1449705: case 3247:
  1449706:                     r56 = r31.includes;
  1449707:                     r54 = _closure0_slot29;
  1449708:                     r59 = r54.i18n;
  1449709:                     r55 = r59.t;
  1449710:                     r57 = 'logger.skipWriting';
  1449711:                     r55 = r55.bind(r59)(r57);
  1449712:                     r55 = r56.bind(r31)(r55);
  1449713:                     if(r55) { _fun21628_ip = 3308; continue _fun21628 }
  1449714: case 3283:
  1449715:                     r55 = r31.push;
  1449716:                     r56 = r54.i18n;
  1449717:                     r54 = r56.t;
  1449718:                     r54 = r54.bind(r56)(r57);
  1449719:                     r54 = r55.bind(r31)(r54);
  1449720: case 3308:
  1449721:                     r54 = r53.enabled;
  1449722:                     if(!r54) { _fun21628_ip = 3331; continue _fun21628 }
  1449723: case 3316:
  1449724:                     if(!r26) { _fun21628_ip = 3331; continue _fun21628 }
  1449725: case 3319:
  1449726:                     r50 = r50.mqtt;
  1449727:                     if(r50) { _fun21628_ip = 3476; continue _fun21628 }
  1449728: case 3331:
  1449729:                     r50 = r53.enabled;
  1449730:                     if(!r50) { _fun21628_ip = 3348; continue _fun21628 }
  1449731: case 3339:
  1449732:                     r50 = r53.subscribeEnabled;
  1449733:                     if(r50) { _fun21628_ip = 3441; continue _fun21628 }
  1449734: case 3348:
  1449735:                     r50 = r53.enabled;
  1449736:                     if(r50) { _fun21628_ip = 3406; continue _fun21628 }
  1449737: case 3356:
  1449738:                     r50 = r53.subscribeEnabled;
  1449739:                     if(!r50) { _fun21628_ip = 3547; continue _fun21628 }
  1449740: case 3368:
  1449741:                     r54 = r31.push;
  1449742:                     r50 = _closure0_slot29;
  1449743:                     r56 = r50.i18n;
  1449744:                     r55 = r56.t;
  1449745:                     r50 = 'logger.mqttSubscribe';
  1449746:                     r50 = r55.bind(r56)(r50);
  1449747:                     r50 = r54.bind(r31)(r50);
  1449748:                     _fun21628_ip = 3547; continue _fun21628;
  1449749: case 3406:
  1449750:                     r54 = r31.push;
  1449751:                     r50 = _closure0_slot29;
  1449752:                     r56 = r50.i18n;
  1449753:                     r55 = r56.t;
  1449754:                     r50 = 'logger.mqttPush';
  1449755:                     r50 = r55.bind(r56)(r50);
  1449756:                     r50 = r54.bind(r31)(r50);
  1449757:                     _fun21628_ip = 3547; continue _fun21628;
  1449758: case 3441:
  1449759:                     r54 = r31.push;
  1449760:                     r50 = _closure0_slot29;
  1449761:                     r56 = r50.i18n;
  1449762:                     r55 = r56.t;
  1449763:                     r50 = 'logger.mqtt';
  1449764:                     r50 = r55.bind(r56)(r50);
  1449765:                     r50 = r54.bind(r31)(r50);
  1449766:                     _fun21628_ip = 3547; continue _fun21628;
  1449767: case 3476:
  1449768:                     r55 = r31.push;
  1449769:                     r50 = _closure0_slot29;
  1449770:                     r57 = r50.i18n;
  1449771:                     r56 = r57.t;
  1449772:                     r54 = 'logger.mqttPushDataDropped';
  1449773:                     r54 = r56.bind(r57)(r54);
  1449774:                     r54 = r55.bind(r31)(r54);
  1449775:                     r53 = r53.subscribeEnabled;
  1449776:                     if(!r53) { _fun21628_ip = 3547; continue _fun21628 }
  1449777: case 3518:
  1449778:                     r53 = r31.push;
  1449779:                     r55 = r50.i18n;
  1449780:                     r54 = r55.t;
  1449781:                     r50 = 'logger.mqttSubscribe';
  1449782:                     r50 = r54.bind(r55)(r50);
  1449783:                     r50 = r53.bind(r31)(r50);
  1449784: case 3547:
  1449785:                     r50 = r36.isMeshtasticReady;
  1449786:                     r36 = r3.getMeshtastic;
  1449787:                     r36 = r36.bind(r4)(r2);
  1449788:                     r36 = r50.bind(r4)(r36);
  1449789:                     if(!r36) { _fun21628_ip = 3703; continue _fun21628 }
  1449790: case 3575:
  1449791:                     r50 = r31.push;
  1449792:                     if(!r26) { _fun21628_ip = 3587; continue _fun21628 }
  1449793: case 3583:
  1449794:                     if(!(r58 == r27)) { _fun21628_ip = 3612; continue _fun21628 }
  1449795: case 3587:
  1449796:                     r36 = _closure0_slot29;
  1449797:                     r54 = r36.i18n;
  1449798:                     r53 = r54.t;
  1449799:                     r36 = 'logger.meshtasticPush';
  1449800:                     r36 = r53.bind(r54)(r36);
  1449801:                     _fun21628_ip = 3698; continue _fun21628;
  1449802: case 3612:
  1449803:                     r53 = _closure0_slot29;
  1449804:                     r56 = r53.i18n;
  1449805:                     r55 = r56.t;
  1449806:                     r54 = {'time': null};
  1449807:                     r53 = global;
  1449808:                     r53 = r53.Date;
  1449809:                     r57 = Object.create(r53.prototype);
  1449810:                     r80 = r57;
  1449811:                     r79 = r58;
  1449812:                     r53 = new r81[r53](r80, r79);
  1449813:                     r59 = r53 instanceof Object ? r53 : r57;
  1449814:                     r58 = r59.toLocaleTimeString;
  1449815:                     r57 = {'hour': '2-digit', 'minute': '2-digit'};
  1449816:                     r53 = new Array(0);
  1449817:                     r53 = r58.bind(r59)(r53, r57);
  1449818:                     r54[0] = r53;
  1449819:                     r53 = 'logger.meshtasticPushLastSent';
  1449820:                     r36 = r55.bind(r56)(r53, r54);
  1449821: case 3698:
  1449822:                     r36 = r50.bind(r31)(r36);
  1449823: case 3703:
  1449824:                     r36 = 'Precise';
  1449825:                     if(!(r49 !== r36)) { _fun21628_ip = 3774; continue _fun21628 }
  1449826: case 3711:
  1449827:                     r36 = r3.getSensorEnabled;
  1449828:                     r36 = r36.bind(r4)(r2, r47);
  1449829:                     if(r36) { _fun21628_ip = 3741; continue _fun21628 }
  1449830: case 3726:
  1449831:                     r36 = r3.getSensorEnabled;
  1449832:                     r36 = r36.bind(r4)(r2, r45);
  1449833:                     if(!r36) { _fun21628_ip = 3774; continue _fun21628 }
  1449834: case 3741:
  1449835:                     r45 = r31.push;
  1449836:                     r36 = _closure0_slot29;
  1449837:                     r49 = r36.i18n;
  1449838:                     r47 = r49.t;
  1449839:                     r36 = 'logger.coordinatesCloaked';
  1449840:                     r36 = r47.bind(r49)(r36);
  1449841:                     r36 = r45.bind(r31)(r36);
  1449842: case 3774:
  1449843:                     if(!r29) { _fun21628_ip = 3856; continue _fun21628 }
  1449844: case 3777:
  1449845:                     if(!r23) { _fun21628_ip = 3856; continue _fun21628 }
  1449846: case 3780:
  1449847:                     if(r26) { _fun21628_ip = 3856; continue _fun21628 }
  1449848: case 3783:
  1449849:                     r23 = r31.push;
  1449850:                     if(!(r21 != r27)) { _fun21628_ip = 3828; continue _fun21628 }
  1449851: case 3792:
  1449852:                     r29 = _closure0_slot29;
  1449853:                     r45 = r29.i18n;
  1449854:                     r36 = r45.t;
  1449855:                     r29 = {'accuracy': null};
  1449856:                     r29[0] = r21;
  1449857:                     r21 = 'logger.locationPrewarmingAccuracy';
  1449858:                     r21 = r36.bind(r45)(r21, r29);
  1449859:                     _fun21628_ip = 3851; continue _fun21628;
  1449860: case 3828:
  1449861:                     r29 = _closure0_slot29;
  1449862:                     r45 = r29.i18n;
  1449863:                     r36 = r45.t;
  1449864:                     r29 = 'logger.locationPrewarming';
  1449865:                     r21 = r36.bind(r45)(r29);
  1449866: case 3851:
  1449867:                     r21 = r23.bind(r31)(r21);
  1449868: case 3856:
  1449869:                     if(!r0) { _fun21628_ip = 4025; continue _fun21628 }
  1449870: case 3862:
  1449871:                     r0 = r3.getCheckpointHours;
  1449872:                     r0 = r0.bind(r4)(r2);
  1449873:                     r21 = r3.getCheckpointMode;
  1449874:                     r23 = r21.bind(r4)(r2);
  1449875:                     r21 = 'Time of Day';
  1449876:                     if(!(r23 !== r21)) { _fun21628_ip = 3970; continue _fun21628 }
  1449877: case 3892:
  1449878:                     r21 = r31.push;
  1449879:                     r23 = 1;
  1449880:                     if(!(r0 !== r23)) { _fun21628_ip = 3940; continue _fun21628 }
  1449881: case 3904:
  1449882:                     r23 = _closure0_slot29;
  1449883:                     r36 = r23.i18n;
  1449884:                     r29 = r36.t;
  1449885:                     r23 = {'value': null};
  1449886:                     r23[0] = r0;
  1449887:                     r0 = 'logger.checkpointEnabledHours';
  1449888:                     r0 = r29.bind(r36)(r0, r23);
  1449889:                     _fun21628_ip = 3963; continue _fun21628;
  1449890: case 3940:
  1449891:                     r23 = _closure0_slot29;
  1449892:                     r36 = r23.i18n;
  1449893:                     r29 = r36.t;
  1449894:                     r23 = 'logger.checkpointEnabledHour';
  1449895:                     r0 = r29.bind(r36)(r23);
  1449896: case 3963:
  1449897:                     r0 = r21.bind(r31)(r0);
  1449898:                     _fun21628_ip = 4025; continue _fun21628;
  1449899: case 3970:
  1449900:                     r21 = r31.push;
  1449901:                     r0 = _closure0_slot29;
  1449902:                     r36 = r0.i18n;
  1449903:                     r29 = r36.t;
  1449904:                     r23 = {'value': null};
  1449905:                     r0 = r3.getCheckpointScheduleLabel;
  1449906:                     r0 = r0.bind(r4)(r2);
  1449907:                     r23[0] = r0;
  1449908:                     r0 = 'logger.checkpointEnabledSchedule';
  1449909:                     r0 = r29.bind(r36)(r0, r23);
  1449910:                     r0 = r21.bind(r31)(r0);
  1449911: case 4025:
  1449912:                     r21 = r18 == r27;
  1449913:                     r0 = undefined;
  1449914:                     if(r21) { _fun21628_ip = 4039; continue _fun21628 }
  1449915: case 4034:
  1449916:                     r0 = r18.enabled;
  1449917: case 4039:
  1449918:                     if(!r0) { _fun21628_ip = 4075; continue _fun21628 }
  1449919: case 4042:
  1449920:                     r18 = r31.push;
  1449921:                     r0 = _closure0_slot29;
  1449922:                     r23 = r0.i18n;
  1449923:                     r21 = r23.t;
  1449924:                     r0 = 'logger.ntpEnabled';
  1449925:                     r0 = r21.bind(r23)(r0);
  1449926:                     r0 = r18.bind(r31)(r0);
  1449927: case 4075:
  1449928:                     r0 = new Array(0);
  1449929:                     _closure1_slot54 = r0;
  1449930:                     r18 = r3.getActiveFusionModes;
  1449931:                     r29 = r18.bind(r4)(r2);
  1449932:                     r18 = r3.getActiveFusionModes;
  1449933:                     r3 = true;
  1449934:                     r18 = r18.bind(r4)(r2, r3);
  1449935:                     r3 = global;
  1449936:                     r23 = r3.Object;
  1449937:                     r21 = r23.entries;
  1449938:                     r21 = r21.bind(r23)(r29);
  1449939:                     r29 = r21;
  1449940:                     r23 = r29[Symbol.iterator];
  1449941:                     r29 = r23().next;
  1449942:                     r21 = ' is selected but its sensor requirements are not met. It will not run during recording.';
  1449943:                     r36 = '';
  1449944: case 4140:
  1449945:                     r45 = r29;
  1449946:                     r47 = r45().value;
  1449947:                     r45 = r23;
  1449948:                     if(!(r45 !== r4)) { _fun21628_ip = 4327; continue _fun21628 }
  1449949: case 4157: // try_start_0
  1449950:                     r50 = r47;
  1449951:                     r45 = r50[Symbol.iterator];
  1449952:                     r50 = r45().next;
  1449953:                     r47 = r50;
  1449954:                     r53 = r47().value;
  1449955:                     r47 = r45;
  1449956:                     r47 = r47 === r4;
  1449957:                     r49 = undefined;
  1449958:                     if(r47) { _fun21628_ip = 4185; continue _fun21628 }
  1449959: case 4182:
  1449960:                     r49 = r53;
  1449961: case 4185:
  1449962:                     r44 = r49;
  1449963:                     r49 = undefined;
  1449964:                     if(r47) { _fun21628_ip = 4218; continue _fun21628 }
  1449965: case 4193:
  1449966:                     r53 = r50().value;
  1449967:                     r50 = r45;
  1449968:                     r50 = r50 === r4;
  1449969:                     r49 = undefined;
  1449970:                     r47 = r50;
  1449971:                     if(r50) { _fun21628_ip = 4218; continue _fun21628 }
  1449972: case 4212:
  1449973:                     r49 = r53;
  1449974:                     r47 = r50;
  1449975: case 4218:
  1449976:                     r34 = r49;
  1449977:                     if(r47) { _fun21628_ip = 4227; continue _fun21628 }
  1449978: case 4224:
  1449979:                     r45.return();
  1449980: case 4227:
  1449981:                     r45 = _closure0_slot30;
  1449982:                     r47 = r45.FUSION_FILTERS;
  1449983:                     r45 = r34;
  1449984:                     r45 = r47[r45];
  1449985:                     r33 = r45;
  1449986:                     if(!r45) { _fun21628_ip = 4315; continue _fun21628 }
  1449987: case 4250:
  1449988:                     r45 = r44;
  1449989:                     r45 = r18[r45];
  1449990:                     if(r45) { _fun21628_ip = 4297; continue _fun21628 }
  1449991: case 4260:
  1449992:                     r47 = r0.push;
  1449993:                     r45 = r33;
  1449994:                     r49 = r45.label;
  1449995:                     r45 = r3.HermesInternal;
  1449996:                     r45 = r45.concat;
  1449997:                     r45 = r45.bind(r36)(r49, r21);
  1449998:                     r45 = r47.bind(r0)(r45);
  1449999:                     _fun21628_ip = 4315; continue _fun21628;
  1450000: case 4297:
  1450001:                     r47 = r31.push;
  1450002:                     r45 = r33;
  1450003:                     r45 = r45.label;
  1450004:                     r45 = r47.bind(r31)(r45);
  1450005: case 4315:
  1450006:                     _fun21628_ip = 4140; continue _fun21628;
  1450007: case 4320: // try_end0 // catch_target0
  1450008:                     CatchBlockStart(arg_register=21);
  1450009:                     r23.return();
  1450010:                     throw r21;
  1450011: case 4327:
  1450012:                     r18 = r18.location;
  1450013:                     if(!(r18 != r27)) { _fun21628_ip = 4390; continue _fun21628 }
  1450014: case 4336:
  1450015:                     r18 = _closure0_slot31;
  1450016:                     r18 = r18.getRoute;
  1450017:                     r21 = r18.bind(r4)(r2);
  1450018:                     r18 = r21.points;
  1450019:                     r21 = r21.problem;
  1450020:                     if(!(r21 == r27)) { _fun21628_ip = 4376; continue _fun21628 }
  1450021: case 4367:
  1450022:                     r18 = r18.length;
  1450023:                     if(!(r18 === r25)) { _fun21628_ip = 4390; continue _fun21628 }
  1450024: case 4376:
  1450025:                     r21 = r0.push;
  1450026:                     r18 = 'Linear Referencing is selected but there is no usable route. It will not run during recording.';
  1450027:                     r18 = r21.bind(r0)(r18);
  1450028: case 4390:
  1450029:                     if(!r24) { _fun21628_ip = 4528; continue _fun21628 }
  1450030: case 4396:
  1450031:                     if(!(r17 > r25)) { _fun21628_ip = 4528; continue _fun21628 }
  1450032: case 4403:
  1450033:                     r18 = r31.push;
  1450034:                     r21 = 1;
  1450035:                     if(!(r17 !== r21)) { _fun21628_ip = 4451; continue _fun21628 }
  1450036: case 4415:
  1450037:                     r21 = _closure0_slot29;
  1450038:                     r29 = r21.i18n;
  1450039:                     r23 = r29.t;
  1450040:                     r21 = {'count': null};
  1450041:                     r21[0] = r17;
  1450042:                     r17 = 'logger.nRulesEnabled';
  1450043:                     r17 = r23.bind(r29)(r17, r21);
  1450044:                     _fun21628_ip = 4474; continue _fun21628;
  1450045: case 4451:
  1450046:                     r21 = _closure0_slot29;
  1450047:                     r29 = r21.i18n;
  1450048:                     r23 = r29.t;
  1450049:                     r21 = 'logger.oneRuleEnabled';
  1450050:                     r17 = r23.bind(r29)(r21);
  1450051: case 4474:
  1450052:                     r17 = r18.bind(r31)(r17);
  1450053:                     r17 = _closure0_slot59;
  1450054:                     r18 = r17.filterRulesToRelevantSensors;
  1450055:                     r17 = function(a0) { // Environment: r22
  1450056:                         r2 = _closure0_slot38;
  1450057:                         r3 = r2.getSensorEnabled;
  1450058:                         r2 = _closure1_slot23;
  1450059:                         r1 = _closure0_slot51;
  1450060:                         r4 = r1.camelCaseToSpacedTitleCase;
  1450061:                         r0 = undefined;
  1450062:                         r1 = a0;
  1450063:                         r1 = r4.bind(r0)(r1);
  1450064:                         r1 = r3.bind(r0)(r2, r1);
  1450065:                         return r1;
  1450066:                     };
  1450067:                     r17 = r18.bind(r4)(r15, r17);
  1450068:                     r17 = r17.length;
  1450069:                     r15 = r15.length;
  1450070:                     if(!(r17 !== r15)) { _fun21628_ip = 4528; continue _fun21628 }
  1450071: case 4514:
  1450072:                     r17 = r0.push;
  1450073:                     r15 = 'You have rules referring to sensors that are not enabled. As such, they will never be triggered.';
  1450074:                     r15 = r17.bind(r0)(r15);
  1450075: case 4528:
  1450076:                     r50 = undefined;
  1450077:                     if(!r39) { _fun21628_ip = 4559; continue _fun21628 }
  1450078: case 4533:
  1450079:                     r50 = r48.studyName;
  1450080:                     r17 = r48.deliveryMechanism;
  1450081:                     _closure1_slot55 = r17;
  1450082:                     r17 = r48.uploadInstructions;
  1450083:                     _closure1_slot56 = r17;
  1450084: case 4559:
  1450085:                     r17 = r14 == r27;
  1450086:                     r15 = undefined;
  1450087:                     if(r17) { _fun21628_ip = 4574; continue _fun21628 }
  1450088: case 4568:
  1450089:                     r15 = r14.Location;
  1450090: case 4574:
  1450091:                     if(!(r15 != r27)) { _fun21628_ip = 4615; continue _fun21628 }
  1450092: case 4578:
  1450093:                     r17 = r14 == r27;
  1450094:                     r15 = undefined;
  1450095:                     if(r17) { _fun21628_ip = 4593; continue _fun21628 }
  1450096: case 4587:
  1450097:                     r15 = r14.Location;
  1450098: case 4593:
  1450099:                     r14 = 'always';
  1450100:                     if(!(r15 !== r14)) { _fun21628_ip = 4615; continue _fun21628 }
~~~

### Sensor item render/consumer and disabled/recording control handling — pseudo-source 1,453,600–1,454,500

~~~text
  1453600: case 1479:
  1453601:             r10 = r11.__esModule;
  1453602:             r9 = r11;
  1453603:             if(r10) { _fun3020_ip = 1503; continue _fun3020 }
  1453604: case 1490:
  1453605:             r10 = {'default': null};
  1453606:             r10[0] = r11;
  1453607:             r9 = r10;
  1453608: case 1503:
  1453609:             var _closure0_slot23 = r9;
  1453610:             r9 = r14[r23];
  1453611:             r9 = r15.bind(r2)(r9);
  1453612:             var _closure0_slot24 = r9;
  1453613:             r10 = r14[r24];
  1453614:             r10 = r15.bind(r2)(r10);
  1453615:             var _closure0_slot25 = r10;
  1453616:             r10 = r14[r25];
  1453617:             r10 = r15.bind(r2)(r10);
  1453618:             var _closure0_slot26 = r10;
  1453619:             r10 = r14[r26];
  1453620:             r16 = r15.bind(r2)(r10);
  1453621:             if(!r16) { _fun3020_ip = 1569; continue _fun3020 }
  1453622: case 1558:
  1453623:             r11 = r16.__esModule;
  1453624:             r10 = r16;
  1453625:             if(r11) { _fun3020_ip = 1582; continue _fun3020 }
  1453626: case 1569:
  1453627:             r11 = {'default': null};
  1453628:             r11[0] = r16;
  1453629:             r10 = r11;
  1453630: case 1582:
  1453631:             var _closure0_slot27 = r10;
  1453632:             r10 = r14[r27];
  1453633:             r10 = r15.bind(r2)(r10);
  1453634:             var _closure0_slot28 = r10;
  1453635:             r10 = r14[r28];
  1453636:             r10 = r15.bind(r2)(r10);
  1453637:             var _closure0_slot29 = r10;
  1453638:             r10 = r14[r29];
  1453639:             r10 = r15.bind(r2)(r10);
  1453640:             var _closure0_slot30 = r10;
  1453641:             r10 = r14[r30];
  1453642:             r10 = r15.bind(r2)(r10);
  1453643:             var _closure0_slot31 = r10;
  1453644:             r10 = r14[r31];
  1453645:             r10 = r15.bind(r2)(r10);
  1453646:             var _closure0_slot32 = r10;
  1453647:             r10 = r14[r32];
  1453648:             r16 = r15.bind(r2)(r10);
  1453649:             if(!r16) { _fun3020_ip = 1674; continue _fun3020 }
  1453650: case 1663:
  1453651:             r11 = r16.__esModule;
  1453652:             r10 = r16;
  1453653:             if(r11) { _fun3020_ip = 1687; continue _fun3020 }
  1453654: case 1674:
  1453655:             r11 = {'default': null};
  1453656:             r11[0] = r16;
  1453657:             r10 = r11;
  1453658: case 1687:
  1453659:             r11 = function(a0) { // Original name: ItemInternal, environment: r6
  1453660:                 _fun21589: for(var _fun21589_ip = 0; ; ) switch(_fun21589_ip) {
  1453661: case 0:
  1453662:                     r8 = a0;
  1453663:                     r33 = r8.item;
  1453664:                     r31 = r8.navigation;
  1453665:                     r30 = r8.isSensorEnabled;
  1453666:                     r29 = r8.setSensorEnabled;
  1453667:                     r28 = r8.isRecording;
  1453668:                     r27 = r8.hasPermission;
  1453669:                     r26 = r8.requestPermission;
  1453670:                     r39 = r8.samplingFrequency;
  1453671:                     r25 = r8.accentColor;
  1453672:                     r45 = r8.camera;
  1453673:                     r23 = r8.isInStudy;
  1453674:                     r22 = r8.showSparkline;
  1453675:                     r21 = r8.sensorData;
  1453676:                     r40 = r8.captureTimestamp;
  1453677:                     r15 = r8.disabled;
  1453678:                     r4 = undefined;
  1453679:                     var _closure1_slot0 = r4;
  1453680:                     var _closure1_slot1 = r4;
  1453681:                     r32 = r33.title;
  1453682:                     r9 = r33.subtitle;
  1453683:                     r36 = r33.icon;
  1453684:                     r8 = r33.renderName;
  1453685:                     r35 = _closure0_slot11;
  1453686:                     r10 = r35.useState;
  1453687:                     r3 = false;
  1453688:                     r13 = r10.bind(r35)(r3);
  1453689:                     r11 = r13;
  1453690:                     r10 = r11[Symbol.iterator];
  1453691:                     r11 = r10().next;
  1453692:                     r13 = r11;
  1453693:                     r13 = r13().value;
  1453694:                     r14 = r10;
  1453695:                     r3 = r14 === r4;
  1453696:                     r14 = undefined;
  1453697:                     if(r3) { _fun21589_ip = 174; continue _fun21589 }
  1453698: case 171:
  1453699:                     r14 = r13;
  1453700: case 174:
  1453701:                     r18 = undefined;
  1453702:                     if(r3) { _fun21589_ip = 204; continue _fun21589 }
  1453703: case 179:
  1453704:                     r11 = r11().value;
  1453705:                     r13 = r10;
  1453706:                     r5 = r13 === r4;
  1453707:                     r18 = undefined;
  1453708:                     r3 = r5;
  1453709:                     if(r5) { _fun21589_ip = 204; continue _fun21589 }
  1453710: case 198:
  1453711:                     r18 = r11;
  1453712:                     r3 = r5;
  1453713: case 204:
  1453714:                     _closure1_slot0 = r18;
  1453715:                     if(r3) { _fun21589_ip = 214; continue _fun21589 }
  1453716: case 211:
  1453717:                     r10.return();
  1453718: case 214:
  1453719:                     r11 = r35.useState;
  1453720:                     r10 = 'small';
  1453721:                     r13 = r11.bind(r35)(r10);
  1453722:                     r11 = r13;
  1453723:                     r10 = r11[Symbol.iterator];
  1453724:                     r11 = r10().next;
  1453725:                     r13 = r11;
  1453726:                     r13 = r13().value;
  1453727:                     r16 = r10;
  1453728:                     r3 = r16 === r4;
  1453729:                     r20 = undefined;
  1453730:                     if(r3) { _fun21589_ip = 256; continue _fun21589 }
  1453731: case 253:
  1453732:                     r20 = r13;
  1453733: case 256:
  1453734:                     r19 = undefined;
  1453735:                     if(r3) { _fun21589_ip = 286; continue _fun21589 }
  1453736: case 261:
  1453737:                     r11 = r11().value;
  1453738:                     r13 = r10;
  1453739:                     r5 = r13 === r4;
  1453740:                     r19 = undefined;
  1453741:                     r3 = r5;
  1453742:                     if(r5) { _fun21589_ip = 286; continue _fun21589 }
  1453743: case 280:
  1453744:                     r19 = r11;
  1453745:                     r3 = r5;
  1453746: case 286:
  1453747:                     _closure1_slot1 = r19;
  1453748:                     if(r3) { _fun21589_ip = 296; continue _fun21589 }
  1453749: case 293:
  1453750:                     r10.return();
  1453751: case 296:
  1453752:                     r10 = r35.useState;
  1453753:                     r1 = 0.5;
  1453754:                     r13 = r10.bind(r35)(r1);
  1453755:                     r11 = r13;
  1453756:                     r10 = r11[Symbol.iterator];
  1453757:                     r11 = r10().next;
  1453758:                     r13 = r11;
  1453759:                     r13 = r13().value;
  1453760:                     r16 = r10;
  1453761:                     r3 = r16 === r4;
  1453762:                     r17 = undefined;
  1453763:                     if(r3) { _fun21589_ip = 344; continue _fun21589 }
  1453764: case 341:
  1453765:                     r17 = r13;
  1453766: case 344:
  1453767:                     r16 = undefined;
  1453768:                     if(r3) { _fun21589_ip = 374; continue _fun21589 }
  1453769: case 349:
  1453770:                     r11 = r11().value;
  1453771:                     r13 = r10;
  1453772:                     r5 = r13 === r4;
  1453773:                     r16 = undefined;
  1453774:                     r3 = r5;
  1453775:                     if(r5) { _fun21589_ip = 374; continue _fun21589 }
  1453776: case 368:
  1453777:                     r16 = r11;
  1453778:                     r3 = r5;
  1453779: case 374:
  1453780:                     if(r3) { _fun21589_ip = 380; continue _fun21589 }
  1453781: case 377:
  1453782:                     r10.return();
  1453783: case 380:
  1453784:                     r11 = r32.startsWith;
  1453785:                     r10 = 'bluetooth';
  1453786:                     r44 = r11.bind(r32)(r10);
  1453787:                     r42 = r8;
  1453788:                     r51 = r9;
  1453789:                     if(!r44) { _fun21589_ip = 409; continue _fun21589 }
  1453790: case 403:
  1453791:                     r42 = r9;
  1453792:                     r51 = r8;
  1453793: case 409:
  1453794:                     r9 = r33.title;
  1453795:                     r8 = 'Microphone';
  1453796:                     if(!(r9 !== r8)) { _fun21589_ip = 737; continue _fun21589 }
  1453797: case 425:
  1453798:                     r9 = r33.title;
  1453799:                     r8 = 'Camera';
  1453800:                     if(!(r9 === r8)) { _fun21589_ip = 465; continue _fun21589 }
  1453801: case 438:
  1453802:                     r3 = null;
  1453803:                     r3 = r45 == r3;
  1453804:                     r9 = undefined;
  1453805:                     if(r3) { _fun21589_ip = 454; continue _fun21589 }
  1453806: case 449:
  1453807:                     r9 = r45.mode;
  1453808: case 454:
  1453809:                     r8 = 'Video';
  1453810:                     if(!(r9 !== r8)) { _fun21589_ip = 645; continue _fun21589 }
  1453811: case 465:
  1453812:                     r8 = _closure0_slot64;
  1453813:                     r13 = r8.jsx;
  1453814:                     r9 = _closure0_slot13;
  1453815:                     r11 = r9.Text;
  1453816:                     r10 = {'style': null, 'children': null};
  1453817:                     r24 = {'marginLeft': 'auto'};
  1453818:                     r10[0] = r24;
  1453819:                     if(r30) { _fun21589_ip = 531; continue _fun21589 }
  1453820: case 506:
  1453821:                     r24 = _closure0_slot29;
  1453822:                     r37 = r24.i18n;
  1453823:                     r34 = r37.t;
  1453824:                     r24 = 'logger.sensorDisabled';
  1453825:                     r24 = r34.bind(r37)(r24);
  1453826:                     _fun21589_ip = 618; continue _fun21589;
  1453827: case 531:
  1453828:                     r34 = 'max sampling';
  1453829:                     r0 = 0;
  1453830:                     if(!(r39 !== r0)) { _fun21589_ip = 615; continue _fun21589 }
  1453831: case 541:
  1453832:                     r0 = 1000;
  1453833:                     if(!(!(r39 < r0))) { _fun21589_ip = 584; continue _fun21589 }
  1453834: case 551:
  1453835:                     r2 = r39 / r0;
  1453836:                     r37 = global;
  1453837:                     r37 = r37.HermesInternal;
  1453838:                     r41 = r37.concat;
  1453839:                     r38 = 's';
  1453840:                     r37 = 'every ';
  1453841:                     r34 = r41.bind(r37)(r2, r38);
  1453842:                     _fun21589_ip = 615; continue _fun21589;
  1453843: case 584:
  1453844:                     r0 = r0 / r39;
  1453845:                     r37 = global;
  1453846:                     r37 = r37.HermesInternal;
  1453847:                     r41 = r37.concat;
  1453848:                     r38 = 'Hz';
  1453849:                     r37 = '';
  1453850:                     r34 = r41.bind(r37)(r0, r38);
  1453851: case 615:
  1453852:                     r24 = r34;
  1453853: case 618:
  1453854:                     r10[1] = r24;
  1453855:                     r24 = r13.bind(r4)(r11, r10);
  1453856:                     r47 = r9;
  1453857:                     r48 = r8;
  1453858:                     r41 = r47;
  1453859:                     r13 = r48;
  1453860:                     _fun21589_ip = 843; continue _fun21589;
  1453861: case 645:
  1453862:                     r8 = _closure0_slot64;
  1453863:                     r34 = r8.jsx;
  1453864:                     r9 = _closure0_slot13;
  1453865:                     r11 = r9.Text;
  1453866:                     r10 = {'style': null, 'children': null};
  1453867:                     r37 = {'marginLeft': 'auto'};
  1453868:                     r10[0] = r37;
  1453869:                     r37 = 'continuous';
  1453870:                     if(r30) { _fun21589_ip = 713; continue _fun21589 }
  1453871: case 690:
  1453872:                     r38 = _closure0_slot29;
  1453873:                     r49 = r38.i18n;
  1453874:                     r46 = r49.t;
  1453875:                     r38 = 'logger.sensorDisabled';
  1453876:                     r37 = r46.bind(r49)(r38);
  1453877: case 713:
  1453878:                     r10[1] = r37;
  1453879:                     r24 = r34.bind(r4)(r11, r10);
  1453880:                     r47 = r9;
  1453881:                     r48 = r8;
  1453882:                     r41 = r47;
  1453883:                     r13 = r48;
  1453884:                     _fun21589_ip = 843; continue _fun21589;
  1453885: case 737:
  1453886:                     r8 = _closure0_slot64;
  1453887:                     r34 = r8.jsx;
  1453888:                     r9 = _closure0_slot13;
  1453889:                     r11 = r9.Text;
  1453890:                     r10 = {'style': null, 'children': null};
  1453891:                     r37 = {'marginLeft': 'auto'};
  1453892:                     r10[0] = r37;
  1453893:                     if(r30) { _fun21589_ip = 803; continue _fun21589 }
  1453894: case 778:
  1453895:                     r37 = _closure0_slot29;
  1453896:                     r46 = r37.i18n;
  1453897:                     r38 = r46.t;
  1453898:                     r37 = 'logger.sensorDisabled';
  1453899:                     r37 = r38.bind(r46)(r37);
  1453900:                     _fun21589_ip = 821; continue _fun21589;
  1453901: case 803:
  1453902:                     r38 = 'levels only';
  1453903:                     r46 = 'disable';
  1453904:                     if(!(r39 !== r46)) { _fun21589_ip = 818; continue _fun21589 }
  1453905: case 815:
  1453906:                     r38 = r39;
  1453907: case 818:
  1453908:                     r37 = r38;
  1453909: case 821:
  1453910:                     r10[1] = r37;
  1453911:                     r24 = r34.bind(r4)(r11, r10);
  1453912:                     r47 = r9;
  1453913:                     r48 = r8;
  1453914:                     r41 = r47;
  1453915:                     r13 = r48;
  1453916: case 843:
  1453917:                     r8 = 'large';
  1453918:                     r3 = r20 === r8;
  1453919:                     r10 = r13.jsxs;
  1453920:                     r9 = r41.View;
  1453921:                     r11 = {};
  1453922:                     r50 = _closure0_slot177;
  1453923:                     r57 = r50.item;
  1453924:                     r58 = r11;
  1453925:                     r8 = copyDataProperties(r59, r58);
  1453926:                     r8 = 'row';
  1453927:                     if(!r3) { _fun21589_ip = 891; continue _fun21589 }
  1453928: case 887:
  1453929:                     r8 = 'column';
  1453930: case 891:
  1453931:                     r11['flexDirection'] = r8;
  1453932:                     r0 = 1;
  1453933:                     if(!r15) { _fun21589_ip = 906; continue _fun21589 }
  1453934: case 903:
  1453935:                     r0 = r1;
  1453936: case 906:
  1453937:                     r8 = {'style': null, 'children': null};
  1453938:                     r11['opacity'] = r0;
  1453939:                     r8[0] = r11;
  1453940:                     if(!r30) { _fun21589_ip = 941; continue _fun21589 }
  1453941: case 925:
  1453942:                     r11 = 'Camera';
  1453943:                     if(!(r32 === r11)) { _fun21589_ip = 941; continue _fun21589 }
  1453944: case 933:
  1453945:                     r11 = 'denied';
  1453946:                     if(!(r27 === r11)) { _fun21589_ip = 972; continue _fun21589 }
  1453947: case 941:
  1453948:                     r34 = r35.createElement;
  1453949:                     r11 = {'width': 38, 'height': 38, 'fill': null};
  1453950:                     r11[2] = r25;
  1453951:                     r34 = r34.bind(r35)(r36, r11);
  1453952:                     _fun21589_ip = 1146; continue _fun21589;
  1453953: case 972:
  1453954:                     r36 = r48.jsxs;
  1453955:                     r35 = r47.View;
  1453956:                     r38 = 'auto';
  1453957:                     if(!r3) { _fun21589_ip = 993; continue _fun21589 }
  1453958: case 989:
  1453959:                     r38 = 'stretch';
  1453960: case 993:
  1453961:                     r11 = {'style': null, 'children': null};
  1453962:                     r37 = {'alignSelf': null};
  1453963:                     r37[0] = r38;
  1453964:                     r11[0] = r37;
  1453965:                     r39 = r48.jsx;
  1453966:                     r38 = _closure0_slot93;
  1453967:                     r37 = {'setHideTitle': null, 'camera': null, 'isRecording': null, 'viewFinderSize': null, 'setViewFinderSize': null, 'exposure': null, 'captureTimestamp': null};
  1453968:                     r37[0] = r18;
  1453969:                     r37[1] = r45;
  1453970:                     r37[2] = r28;
  1453971:                     r37[3] = r20;
  1453972:                     r37[4] = r19;
  1453973:                     r37[5] = r17;
  1453974:                     r37[6] = r40;
  1453975:                     r38 = r39.bind(r4)(r38, r37);
  1453976:                     r37 = new Array(2);
  1453977:                     r37[0] = r38;
  1453978:                     r38 = 'medium';
  1453979:                     r38 = r20 === r38;
  1453980:                     if(!r38) { _fun21589_ip = 1132; continue _fun21589 }
  1453981: case 1081:
  1453982:                     r45 = r48.jsx;
  1453983:                     r40 = _closure0_slot95;
  1453984:                     r39 = {'viewFinderSize': null, 'setViewFinderSize': null, 'exposure': null, 'setExposure': null, 'setHideTitle': null, 'styles': null};
  1453985:                     r39[0] = r20;
  1453986:                     r39[1] = r19;
  1453987:                     r39[2] = r17;
  1453988:                     r39[3] = r16;
  1453989:                     r39[4] = r18;
  1453990:                     r46 = {'marginTop': 10};
  1453991:                     r39[5] = r46;
  1453992:                     r38 = r45.bind(r4)(r40, r39);
  1453993: case 1132:
  1453994:                     r37[1] = r38;
  1453995:                     r11[1] = r37;
  1453996:                     r34 = r36.bind(r4)(r35, r11);
  1453997: case 1146:
  1453998:                     r11 = new Array(3);
  1453999:                     r11[0] = r34;
  1454000:                     r49 = _closure0_slot51;
  1454001:                     r34 = r49.renderIf;
  1454002:                     r5 = !r14;
  1454003:                     if(!r14) { _fun21589_ip = 1173; continue _fun21589 }
  1454004: case 1170:
  1454005:                     r5 = !r30;
  1454006: case 1173:
  1454007:                     r36 = r13.jsxs;
  1454008:                     r35 = r41.View;
  1454009:                     r14 = {'style': null, 'children': null};
  1454010:                     r37 = r50.itemText;
  1454011:                     r14[0] = r37;
  1454012:                     r39 = r13.jsx;
  1454013:                     r38 = r41.Text;
  1454014:                     r37 = {'style': null, 'children': null};
  1454015:                     r40 = {};
  1454016:                     r57 = r50.title;
  1454017:                     r58 = r40;
  1454018:                     r45 = copyDataProperties(r59, r58);
  1454019:                     r56 = _closure0_slot33;
  1454020:                     r45 = r56.default;
  1454021:                     r45 = r45.darkGrey5;
  1454022:                     r40['color'] = r45;
  1454023:                     r37[0] = r40;
  1454024:                     r6 = null;
  1454025:                     if(!(r42 == r6)) { _fun21589_ip = 1263; continue _fun21589 }
  1454026: case 1260:
  1454027:                     r42 = r32;
  1454028: case 1263:
  1454029:                     r40 = r42.substring;
  1454030:                     r0 = 15;
  1454031:                     r1 = 0;
  1454032:                     r40 = r40.bind(r42)(r1, r0);
  1454033:                     r37[1] = r40;
  1454034:                     r38 = r39.bind(r4)(r38, r37);
  1454035:                     r37 = new Array(2);
  1454036:                     r37[0] = r38;
  1454037:                     r40 = r13.jsxs;
  1454038:                     r39 = r41.View;
  1454039:                     r38 = {'style': null, 'children': null};
  1454040:                     r42 = {'flexDirection': 'row', 'alignItems': 'center'};
  1454041:                     r38[0] = r42;
  1454042:                     r42 = r44;
  1454043:                     if(!r42) { _fun21589_ip = 1530; continue _fun21589 }
  1454044: case 1337:
  1454045:                     r46 = r13.jsxs;
  1454046:                     r45 = r41.View;
  1454047:                     r41 = {'style': null, 'children': null};
  1454048:                     r52 = {'flexDirection': 'row', 'alignItems': 'center', 'marginRight': 3};
  1454049:                     r41[0] = r52;
  1454050:                     r52 = r49.renderIf;
  1454051:                     r53 = r33.auxiliaryData;
  1454052:                     r7 = r53 == r6;
  1454053:                     r49 = undefined;
  1454054:                     if(r7) { _fun21589_ip = 1394; continue _fun21589 }
  1454055: case 1388:
  1454056:                     r49 = r53.decoderName;
  1454057: case 1394:
  1454058:                     r7 = r49 != r6;
  1454059:                     r54 = r13.jsx;
  1454060:                     r49 = _closure0_slot2;
  1454061:                     r53 = r49.default;
  1454062:                     r49 = {'name': 'checkmark-circle', 'size': 12, 'style': null};
  1454063:                     r55 = {'color': null, 'marginRight': 3};
  1454064:                     r56 = r56.default;
  1454065:                     r56 = r56.grey3;
  1454066:                     r55[0] = r56;
  1454067:                     r49[2] = r55;
  1454068:                     r49 = r54.bind(r4)(r53, r49);
  1454069:                     r52 = r52.bind(r4)(r7, r49);
  1454070:                     r49 = new Array(2);
  1454071:                     r49[0] = r52;
  1454072:                     r54 = r13.jsx;
  1454073:                     r53 = _closure0_slot81;
  1454074:                     r52 = r33.auxiliaryData;
  1454075:                     r7 = r52 == r6;
  1454076:                     r55 = undefined;
  1454077:                     if(r7) { _fun21589_ip = 1500; continue _fun21589 }
  1454078: case 1494:
  1454079:                     r55 = r52.rssi;
  1454080: case 1500:
  1454081:                     r52 = {'level': null};
  1454082:                     r52[0] = r55;
  1454083:                     r52 = r54.bind(r4)(r53, r52);
  1454084:                     r49[1] = r52;
  1454085:                     r41[1] = r49;
  1454086:                     r42 = r46.bind(r4)(r45, r41);
  1454087: case 1530:
  1454088:                     r41 = new Array(2);
  1454089:                     r41[0] = r42;
  1454090:                     r42 = !r44;
  1454091:                     if(r44) { _fun21589_ip = 1724; continue _fun21589 }
  1454092: case 1547:
  1454093:                     r44 = 'Camera';
  1454094:                     r49 = null;
  1454095:                     if(!(r32 === r44)) { _fun21589_ip = 1577; continue _fun21589 }
  1454096: case 1557:
  1454097:                     r49 = null;
  1454098:                     if(!r30) { _fun21589_ip = 1577; continue _fun21589 }
  1454099: case 1562:
  1454100:                     r44 = 'denied';
  1454101:                     r49 = null;
  1454102:                     if(!(r27 !== r44)) { _fun21589_ip = 1577; continue _fun21589 }
  1454103: case 1572:
  1454104:                     r49 = function() { // Environment: r43
  1454105:                         r3 = _closure1_slot0;
  1454106:                         r1 = true;
  1454107:                         r0 = undefined;
  1454108:                         r3 = r3.bind(r0)(r1);
  1454109:                         r3 = _closure1_slot1;
  1454110:                         r2 = 'medium';
  1454111:                         r2 = r3.bind(r0)(r2);
  1454112:                         return r0;
  1454113:                     };
  1454114: case 1577:
  1454115:                     if(!(r49 == r6)) { _fun21589_ip = 1633; continue _fun21589 }
  1454116: case 1581:
  1454117:                     r45 = r48.jsx;
  1454118:                     r44 = r47.Text;
  1454119:                     r43 = {'style': null, 'children': null};
  1454120:                     r46 = r50.subtitle;
  1454121:                     r43[0] = r46;
  1454122:                     r46 = r51.substring;
  1454123:                     r0 = 20;
  1454124:                     r46 = r46.bind(r51)(r1, r0);
  1454125:                     r43[1] = r46;
  1454126:                     r43 = r45.bind(r4)(r44, r43);
  1454127:                     _fun21589_ip = 1721; continue _fun21589;
  1454128: case 1633:
  1454129:                     r46 = r48.jsx;
  1454130:                     r45 = r47.TouchableOpacity;
  1454131:                     r44 = {'onPress': null, 'children': null};
  1454132:                     r44[0] = r49;
  1454133:                     r49 = r48.jsx;
  1454134:                     r48 = r47.Text;
  1454135:                     r47 = {'style': null, 'children': null};
  1454136:                     r50 = r50.subtitle;
  1454137:                     r47[0] = r50;
  1454138:                     r50 = _closure0_slot29;
  1454139:                     r52 = r50.i18n;
  1454140:                     r51 = r52.t;
  1454141:                     r50 = 'logger.tapToExpand';
  1454142:                     r50 = r51.bind(r52)(r50);
  1454143:                     r47[1] = r50;
  1454144:                     r47 = r49.bind(r4)(r48, r47);
  1454145:                     r44[1] = r47;
  1454146:                     r43 = r46.bind(r4)(r45, r44);
  1454147: case 1721:
  1454148:                     r42 = r43;
  1454149: case 1724:
  1454150:                     r41[1] = r42;
  1454151:                     r38[1] = r41;
  1454152:                     r38 = r40.bind(r4)(r39, r38);
  1454153:                     r37[1] = r38;
  1454154:                     r14[1] = r37;
  1454155:                     r14 = r36.bind(r4)(r35, r14);
  1454156:                     r14 = r34.bind(r4)(r5, r14);
  1454157:                     r11[1] = r14;
  1454158:                     r14 = r13.jsx;
  1454159:                     r13 = _closure0_slot86;
  1454160:                     r12 = {'item': null, 'title': null, 'navigation': null, 'isSensorEnabled': null, 'setSensorEnabled': null, 'isRecording': null, 'hasPermission': null, 'requestPermission': null, 'accentColor': null, 'propText': null, 'isInStudy': null, 'showSparkline': null, 'sensorData': null, 'viewFinderSize': null, 'setViewFinderSize': null, 'setHideTitle': null, 'doubleRow': null, 'exposure': null, 'setExposure': null, 'disabled': null};
  1454161:                     r12[0] = r33;
  1454162:                     r12[1] = r32;
  1454163:                     r12[2] = r31;
  1454164:                     r12[3] = r30;
  1454165:                     r12[4] = r29;
  1454166:                     r12[5] = r28;
  1454167:                     r12[6] = r27;
  1454168:                     r12[7] = r26;
  1454169:                     r12[8] = r25;
  1454170:                     r12[9] = r24;
  1454171:                     r12[10] = r23;
  1454172:                     r12[11] = r22;
  1454173:                     r12[12] = r21;
  1454174:                     r12[13] = r20;
  1454175:                     r12[14] = r19;
  1454176:                     r12[15] = r18;
  1454177:                     r12[16] = r3;
  1454178:                     r12[17] = r17;
  1454179:                     r12[18] = r16;
  1454180:                     r12[19] = r15;
  1454181:                     r12 = r14.bind(r4)(r13, r12);
  1454182:                     r11[2] = r12;
  1454183:                     r8[1] = r11;
  1454184:                     r8 = r10.bind(r4)(r9, r8);
  1454185:                     return r8;
  1454186:                 }
  1454187:             };
  1454188:             var _closure0_slot33 = r10;
  1454189:             r16 = r14[r33];
  1454190:             r16 = r15.bind(r2)(r16);
  1454191:             var _closure0_slot34 = r16;
  1454192:             r16 = r14[r34];
  1454193:             r16 = r15.bind(r2)(r16);
  1454194:             var _closure0_slot35 = r16;
  1454195:             r16 = r14[r35];
  1454196:             r16 = r15.bind(r2)(r16);
  1454197:             var _closure0_slot36 = r16;
  1454198:             r16 = r14[r36];
  1454199:             r16 = r15.bind(r2)(r16);
  1454200:             var _closure0_slot37 = r16;
  1454201:             r16 = r14[r37];
  1454202:             r16 = r15.bind(r2)(r16);
  1454203:             var _closure0_slot38 = r16;
  1454204:             r16 = r14[r38];
  1454205:             r16 = r15.bind(r2)(r16);
  1454206:             var _closure0_slot39 = r16;
  1454207:             r16 = r14[r39];
  1454208:             r16 = r15.bind(r2)(r16);
  1454209:             var _closure0_slot40 = r16;
  1454210:             r16 = r14[r40];
  1454211:             r16 = r15.bind(r2)(r16);
  1454212:             var _closure0_slot41 = r16;
  1454213:             r16 = r14[r41];
  1454214:             r16 = r15.bind(r2)(r16);
  1454215:             var _closure0_slot42 = r16;
  1454216:             r16 = r14[r42];
  1454217:             r16 = r15.bind(r2)(r16);
  1454218:             var _closure0_slot43 = r16;
  1454219:             r16 = r14[r43];
  1454220:             r16 = r15.bind(r2)(r16);
  1454221:             var _closure0_slot44 = r16;
  1454222:             r16 = r14[r44];
  1454223:             r16 = r15.bind(r2)(r16);
  1454224:             var _closure0_slot45 = r16;
  1454225:             r16 = r14[r45];
  1454226:             r16 = r15.bind(r2)(r16);
  1454227:             var _closure0_slot46 = r16;
  1454228:             r16 = r14[r46];
  1454229:             r16 = r15.bind(r2)(r16);
  1454230:             var _closure0_slot47 = r16;
  1454231:             r16 = r14[r47];
  1454232:             r16 = r15.bind(r2)(r16);
  1454233:             var _closure0_slot48 = r16;
  1454234:             r16 = r14[r48];
  1454235:             r16 = r15.bind(r2)(r16);
  1454236:             var _closure0_slot49 = r16;
  1454237:             r16 = r14[r49];
  1454238:             r16 = r15.bind(r2)(r16);
  1454239:             var _closure0_slot50 = r16;
  1454240:             r16 = r14[r50];
  1454241:             r16 = r15.bind(r2)(r16);
  1454242:             var _closure0_slot51 = r16;
  1454243:             r16 = r14[r51];
  1454244:             r16 = r15.bind(r2)(r16);
  1454245:             var _closure0_slot52 = r16;
  1454246:             r16 = r14[r52];
  1454247:             r16 = r15.bind(r2)(r16);
  1454248:             var _closure0_slot53 = r16;
  1454249:             r16 = r14[r53];
  1454250:             r16 = r15.bind(r2)(r16);
  1454251:             var _closure0_slot54 = r16;
  1454252:             r16 = r14[r54];
  1454253:             r16 = r15.bind(r2)(r16);
  1454254:             var _closure0_slot55 = r16;
  1454255:             r16 = r14[r55];
  1454256:             r16 = r15.bind(r2)(r16);
  1454257:             var _closure0_slot56 = r16;
  1454258:             r16 = r14[r56];
  1454259:             r16 = r15.bind(r2)(r16);
  1454260:             var _closure0_slot57 = r16;
  1454261:             r16 = r14[r57];
  1454262:             r16 = r15.bind(r2)(r16);
  1454263:             var _closure0_slot58 = r16;
  1454264:             r16 = r14[r58];
  1454265:             r16 = r15.bind(r2)(r16);
  1454266:             var _closure0_slot59 = r16;
  1454267:             r16 = r14[r59];
  1454268:             r16 = r15.bind(r2)(r16);
  1454269:             var _closure0_slot60 = r16;
  1454270:             r16 = r14[r60];
  1454271:             r16 = r15.bind(r2)(r16);
  1454272:             var _closure0_slot61 = r16;
  1454273:             r16 = r14[r61];
  1454274:             r16 = r15.bind(r2)(r16);
  1454275:             var _closure0_slot62 = r16;
  1454276:             r16 = r14[r62];
  1454277:             r16 = r15.bind(r2)(r16);
  1454278:             var _closure0_slot63 = r16;
  1454279:             r14 = r14[r63];
  1454280:             r14 = r15.bind(r2)(r14);
  1454281:             var _closure0_slot64 = r14;
  1454282:             r14 = r13.default;
  1454283:             r13 = r14.createAnimatedComponent;
  1454284:             r9 = r9.Camera;
  1454285:             r9 = r13.bind(r14)(r9);
  1454286:             var _closure0_slot65 = r9;
  1454287:             r9 = {'small': null, 'medium': null};
  1454288:             r13 = {'width': 40, 'height': 40};
  1454289:             r9[0] = r13;
  1454290:             r13 = {'width': 175, 'height': 175};
  1454291:             r9[1] = r13;
  1454292:             var _closure0_slot66 = r9;
  1454293:             r9 = {'isRecording': false};
  1454294:             var _closure0_slot67 = r9;
  1454295:             r9 = {'offsetNs': null, 'lastUpdated': null};
  1454296:             var _closure0_slot68 = r9;
  1454297:             r8 = r8.default;
  1454298:             r8 = r8.fs;
  1454299:             r8 = r8.dirs;
  1454300:             r8 = r8.DocumentDir;
  1454301:             var _closure0_slot71 = r8;
  1454302:             r4 = false;
  1454303:             var _closure0_slot73 = r4;
  1454304:             r3 = null;
  1454305:             var _closure0_slot74 = r3;
  1454306:             var _closure0_slot75 = r3;
  1454307:             var _closure0_slot76 = r4;
  1454308:             var _closure0_slot77 = r3;
  1454309:             r8 = {'No Limit': 4294966297, '> -70dBm': 4294967226, '> -60dBm': 4294967236};
  1454310:             var _closure0_slot80 = r8;
  1454311:             r9 = r12.memo;
  1454312:             r8 = function(a0, a1) {
  1454313:                 r5 = a0;
  1454314:                 var _closure0_slot0 = r5;
  1454315:                 r3 = a1;
  1454316:                 var _closure0_slot1 = r3;
  1454317:                 r3 = global;
  1454318:                 r4 = r3.Object;
  1454319:                 r3 = r4.keys;
  1454320:                 r4 = r3.bind(r4)(r5);
  1454321:                 r3 = r4.filter;
  1454322:                 r2 = function(a0) { // Environment: r2
  1454323:                     _fun30429: for(var _fun30429_ip = 0; ; ) switch(_fun30429_ip) {
  1454324: case 0:
  1454325:                         r3 = a0;
  1454326:                         r4 = _closure0_slot0;
  1454327:                         r4 = r4[r3];
  1454328:                         r2 = _closure0_slot1;
  1454329:                         r2 = r2[r3];
  1454330:                         r0 = r4 !== r2;
  1454331:                         if(!r0) { _fun30429_ip = 37; continue _fun30429 }
  1454332: case 29:
  1454333:                         r2 = 'item';
  1454334:                         r0 = r3 !== r2;
  1454335: case 37:
  1454336:                         if(!r0) { _fun30429_ip = 48; continue _fun30429 }
  1454337: case 40:
  1454338:                         r2 = 'showSparkline';
  1454339:                         r0 = r3 !== r2;
  1454340: case 48:
  1454341:                         if(!r0) { _fun30429_ip = 59; continue _fun30429 }
  1454342: case 51:
  1454343:                         r2 = 'sensorData';
  1454344:                         r0 = r3 !== r2;
  1454345: case 59:
  1454346:                         return r0;
  1454347:                     }
  1454348:                 };
  1454349:                 r2 = r3.bind(r4)(r2);
  1454350:                 r2 = r2.length;
  1454351:                 r0 = 0;
  1454352:                 r1 = r2 === r0;
  1454353:                 return r1;
  1454354:             };
  1454355:             r8 = r9.bind(r12)(r11, r8);
  1454356:             var _closure0_slot82 = r8;
  1454357:             r8 = r7.Set;
  1454358:             r9 = Object.create(r8.prototype);
  1454359:             r20 = r9;
  1454360:             r8 = new r21[r8](r20);
  1454361:             r8 = r8 instanceof Object ? r8 : r9;
  1454362:             var _closure0_slot83 = r8;
  1454363:             var _closure0_slot84 = r3;
  1454364:             r8 = {'ready': false};
  1454365:             var _closure0_slot87 = r8;
  1454366:             r8 = {'code': '(function LoggerScreenJs1(){const[zoom]=this.__closure;var _zoom$value;return{zoom:(_zoom$value=zoom.value)!==null&&_zoom$value!==void 0?_zoom$value:1};})'};
  1454367:             var _closure0_slot88 = r8;
  1454368:             r8 = {'code': '(function LoggerScreenJs2(){const[startZoom,zoom]=this.__closure;startZoom.value=zoom.value;})'};
  1454369:             var _closure0_slot89 = r8;
  1454370:             r8 = {'code': '(function LoggerScreenJs3(event){const[startZoom,minZoom,maxZoom,zoom]=this.__closure;const zoomProgress=(startZoom.value-minZoom)/(maxZoom-minZoom);const sensitivityMultiplier=1+zoomProgress*1.5;const adjustedScale=1+(event.scale-1)*sensitivityMultiplier;const newZoom=startZoom.value*adjustedScale;zoom.value=Math.max(minZoom,Math.min(maxZoom,newZoom));})'};
  1454371:             var _closure0_slot90 = r8;
  1454372:             r8 = {'code': '(function LoggerScreenJs4({x:x,y:y}){const[scheduleOnRN,focus]=this.__closure;scheduleOnRN(focus,{x:x,y:y});})'};
  1454373:             var _closure0_slot91 = r8;
  1454374:             r8 = {'code': '(function LoggerScreenJs5(){const[focusX,focusY,focusOpacity,focusScale]=this.__closure;return{position:"absolute",left:focusX.value-35,top:focusY.value-35,width:70,height:70,borderWidth:2,borderColor:"#ffff00",borderRadius:4,opacity:focusOpacity.value,transform:[{scale:focusScale.value}],pointerEvents:"none"};})'};
  1454375:             var _closure0_slot92 = r8;
  1454376:             r8 = {'Inertial Sensors': 'inertialSensors', 'Non-inertial Sensors': 'nonInertialSensors', 'Vision': 'vision', 'Watch': 'watch', 'Other Sensors': 'otherSensors', 'Device Properties': 'deviceProperties', 'Bluetooth Beacons': 'bluetoothBeacons'};
  1454377:             var _closure0_slot94 = r8;
  1454378:             r8 = ['Unnamed Road', 'Unnamed Street'];
  1454379:             var _closure0_slot98 = r8;
  1454380:             r8 = {};
  1454381:             var _closure0_slot99 = r8;
  1454382:             r8 = {'wifi': 'Wi-Fi', 'cellular': 'Cellular', 'ethernet': 'Ethernet', 'bluetooth': 'Bluetooth', 'wimax': 'WiMAX', 'vpn': 'VPN', 'other': 'Other', 'none': 'None', 'unknown': 'Unknown'};
  1454383:             var _closure0_slot103 = r8;
  1454384:             r8 = {'accelerometer': null, 'gyroscope': null, 'magnetometer': null, 'gravity': null, 'orientation': null, 'barometer': null, 'location': null, 'microphone': null, 'network': null, 'pedometer': null, 'battery': null, 'battery temp': null, 'hinge': null, 'compass': null, 'brightness': null};
  1454385:             r9 = {'type': 'sparkline-multi', 'bufferField': null, 'name': 'Accelerometer'};
  1454386:             r11 = function(a0) { // Original name: bufferField
  1454387:                 r1 = a0;
  1454388:                 r0 = {'x': null, 'y': null, 'z': null};
  1454389:                 r2 = r1.x;
  1454390:                 r0[0] = r2;
  1454391:                 r2 = r1.y;
  1454392:                 r0[1] = r2;
  1454393:                 r1 = r1.z;
  1454394:                 r0[2] = r1;
  1454395:                 return r0;
  1454396:             };
  1454397:             r9[1] = r11;
  1454398:             r8[0] = r9;
  1454399:             r9 = {'type': 'sparkline-multi', 'bufferField': null, 'name': 'Gyroscope'};
  1454400:             r11 = function(a0) { // Original name: bufferField
  1454401:                 r1 = a0;
  1454402:                 r0 = {'x': null, 'y': null, 'z': null};
  1454403:                 r2 = r1.x;
  1454404:                 r0[0] = r2;
  1454405:                 r2 = r1.y;
  1454406:                 r0[1] = r2;
  1454407:                 r1 = r1.z;
  1454408:                 r0[2] = r1;
  1454409:                 return r0;
  1454410:             };
  1454411:             r9[1] = r11;
  1454412:             r8[1] = r9;
  1454413:             r9 = {'type': 'sparkline-multi', 'bufferField': null, 'name': 'Magnetometer'};
  1454414:             r11 = function(a0) { // Original name: bufferField
  1454415:                 r1 = a0;
  1454416:                 r0 = {'x': null, 'y': null, 'z': null};
  1454417:                 r2 = r1.x;
  1454418:                 r0[0] = r2;
  1454419:                 r2 = r1.y;
  1454420:                 r0[1] = r2;
  1454421:                 r1 = r1.z;
  1454422:                 r0[2] = r1;
  1454423:                 return r0;
  1454424:             };
  1454425:             r9[1] = r11;
  1454426:             r8[2] = r9;
  1454427:             r9 = {'type': 'sparkline-multi', 'bufferField': null, 'name': 'Gravity'};
  1454428:             r11 = function(a0) { // Original name: bufferField
  1454429:                 r1 = a0;
  1454430:                 r0 = {'x': null, 'y': null, 'z': null};
  1454431:                 r2 = r1.x;
  1454432:                 r0[0] = r2;
  1454433:                 r2 = r1.y;
  1454434:                 r0[1] = r2;
  1454435:                 r1 = r1.z;
  1454436:                 r0[2] = r1;
  1454437:                 return r0;
  1454438:             };
  1454439:             r9[1] = r11;
  1454440:             r8[3] = r9;
  1454441:             r9 = {'type': 'cube-3d', 'bufferField': null, 'name': 'Orientation'};
  1454442:             r11 = function(a0) { // Original name: bufferField
  1454443:                 r1 = a0;
  1454444:                 r0 = {'yaw': null, 'pitch': null, 'roll': null};
  1454445:                 r2 = r1.yaw;
  1454446:                 r0[0] = r2;
  1454447:                 r2 = r1.pitch;
  1454448:                 r0[1] = r2;
  1454449:                 r1 = r1.roll;
  1454450:                 r0[2] = r1;
  1454451:                 return r0;
  1454452:             };
  1454453:             r9[1] = r11;
  1454454:             r8[4] = r9;
  1454455:             r9 = {'type': 'value-single', 'bufferField': null, 'format': null, 'name': 'Barometer'};
  1454456:             r11 = function(a0) { // Original name: bufferField
  1454457:                 r0 = a0;
  1454458:                 r0 = r0.pressure;
  1454459:                 return r0;
  1454460:             };
  1454461:             r9[1] = r11;
  1454462:             r11 = function(a0) { // Original name: format
  1454463:                 r2 = a0;
  1454464:                 r1 = r2.toFixed;
  1454465:                 r0 = 2;
  1454466:                 r4 = r1.bind(r2)(r0);
  1454467:                 r1 = global;
  1454468:                 r1 = r1.HermesInternal;
  1454469:                 r3 = r1.concat;
  1454470:                 r2 = 'hPa';
  1454471:                 r1 = '';
  1454472:                 r1 = r3.bind(r1)(r4, r2);
  1454473:                 return r1;
  1454474:             };
  1454475:             r9[2] = r11;
  1454476:             r8[5] = r9;
  1454477:             r9 = {'type': 'value-triple', 'bufferField': null, 'format': null, 'name': 'Location'};
  1454478:             r11 = function(a0) { // Original name: bufferField
  1454479:                 _fun21646: for(var _fun21646_ip = 0; ; ) switch(_fun21646_ip) {
  1454480: case 0:
  1454481:                     r4 = a0;
  1454482:                     r2 = r4.latitude;
  1454483:                     r0 = null;
  1454484:                     r1 = r2 == r0;
  1454485:                     r2 = null;
  1454486:                     if(r1) { _fun21646_ip = 116; continue _fun21646 }
  1454487: case 20:
  1454488:                     r3 = r4.longitude;
  1454489:                     r1 = r3 == r0;
  1454490:                     r2 = null;
  1454491:                     if(r1) { _fun21646_ip = 116; continue _fun21646 }
  1454492: case 35:
  1454493:                     r3 = {'lat': null, 'lng': null, 'acc': null, 'route': null, 'alongTrack': null, 'routeValue': null, 'crossTrack': null};
  1454494:                     r5 = r4.latitude;
  1454495:                     r3[0] = r5;
  1454496:                     r5 = r4.longitude;
  1454497:                     r3[1] = r5;
  1454498:                     r5 = r4.horizontalAccuracy;
  1454499:                     r3[2] = r5;
  1454500:                     r5 = 'alongTrack';
~~~

### CameraIcon capture component and Camera hook props — pseudo-source 1,436,200–1,439,000

~~~text
  1436200:                     r19 = r29.bind(r3)(r28, r27);
  1436201:                     _fun21590_ip = 1984; continue _fun21590;
  1436202: case 1785:
  1436203:                     r22 = r22.jsx;
  1436204:                     if(r26) { _fun21590_ip = 1868; continue _fun21590 }
  1436205: case 1793:
  1436206:                     r27 = r21.Text;
  1436207:                     r26 = {'style': null, 'children': null};
  1436208:                     r28 = {'color': null};
  1436209:                     r29 = _closure0_slot33;
  1436210:                     r29 = r29.default;
  1436211:                     r29 = r29.grey5;
  1436212:                     r28[0] = r29;
  1436213:                     r26[0] = r28;
  1436214:                     r28 = _closure0_slot29;
  1436215:                     r30 = r28.i18n;
  1436216:                     r29 = r30.t;
  1436217:                     r28 = 'logger.sensorDisabled';
  1436218:                     r28 = r29.bind(r30)(r28);
  1436219:                     r26[1] = r28;
  1436220:                     r19 = r22.bind(r3)(r27, r26);
  1436221:                     _fun21590_ip = 1984; continue _fun21590;
  1436222: case 1868:
  1436223:                     if(r24) { _fun21590_ip = 1946; continue _fun21590 }
  1436224: case 1871:
  1436225:                     r24 = r21.Text;
  1436226:                     r21 = {'style': null, 'children': null};
  1436227:                     r26 = {'color': null};
  1436228:                     r27 = _closure0_slot33;
  1436229:                     r27 = r27.default;
  1436230:                     r27 = r27.grey5;
  1436231:                     r26[0] = r27;
  1436232:                     r21[0] = r26;
  1436233:                     r26 = _closure0_slot29;
  1436234:                     r28 = r26.i18n;
  1436235:                     r27 = r28.t;
  1436236:                     r26 = 'logger.sensorEnabled';
  1436237:                     r26 = r27.bind(r28)(r26);
  1436238:                     r21[1] = r26;
  1436239:                     r19 = r22.bind(r3)(r24, r21);
  1436240:                     _fun21590_ip = 1984; continue _fun21590;
  1436241: case 1946:
  1436242:                     r21 = _closure0_slot85;
  1436243:                     r20 = {'id': null, 'accentColor': null};
  1436244:                     r24 = r25.substring;
  1436245:                     r0 = 10;
  1436246:                     r24 = r24.bind(r25)(r0);
  1436247:                     r20[0] = r24;
  1436248:                     r20[1] = r23;
  1436249:                     r19 = r22.bind(r3)(r21, r20);
  1436250: case 1984:
  1436251:                     r18[1] = r19;
  1436252:                     r15[1] = r18;
  1436253:                     r14 = r17.bind(r3)(r16, r15);
  1436254: case 1998:
  1436255:                     r13[1] = r14;
  1436256:                     r10[1] = r13;
  1436257:                     r10 = r12.bind(r3)(r11, r10);
  1436258:                     r9[1] = r10;
  1436259:                     r6[1] = r9;
  1436260:                     r6 = r8.bind(r3)(r7, r6);
  1436261:                     return r6;
  1436262:                 }
  1436263:             };
  1436264:             var _closure0_slot86 = r5;
  1436265:             r5 = function(a0) { // Original name: CameraIcon, environment: r6
  1436266:                 _fun21591: for(var _fun21591_ip = 0; ; ) switch(_fun21591_ip) {
  1436267: case 0:
  1436268:                     r8 = a0;
  1436269:                     r9 = r8.setHideTitle;
  1436270:                     var _closure1_slot0 = r9;
  1436271:                     r21 = r8.camera;
  1436272:                     var _closure1_slot1 = r21;
  1436273:                     r20 = r8.isRecording;
  1436274:                     r35 = r8.viewFinderSize;
  1436275:                     r9 = r8.setViewFinderSize;
  1436276:                     var _closure1_slot2 = r9;
  1436277:                     r40 = r8.exposure;
  1436278:                     r24 = r8.captureTimestamp;
  1436279:                     r4 = undefined;
  1436280:                     var _closure1_slot3 = r4;
  1436281:                     var _closure1_slot4 = r4;
  1436282:                     var _closure1_slot5 = r4;
  1436283:                     var _closure1_slot6 = r4;
  1436284:                     var _closure1_slot7 = r4;
  1436285:                     var _closure1_slot8 = r4;
  1436286:                     var _closure1_slot9 = r4;
  1436287:                     var _closure1_slot10 = r4;
  1436288:                     r8 = _closure0_slot38;
  1436289:                     r9 = r8.useStore;
  1436290:                     r11 = r9.bind(r4)();
  1436291:                     r9 = r11;
  1436292:                     r10 = r9[Symbol.iterator];
  1436293:                     r9 = r10().next;
  1436294:                     r11 = r9().value;
  1436295:                     r9 = r10;
  1436296:                     r6 = r9 === r4;
  1436297:                     r9 = undefined;
  1436298:                     if(r6) { _fun21591_ip = 136; continue _fun21591 }
  1436299: case 133:
  1436300:                     r9 = r11;
  1436301: case 136:
  1436302:                     if(r6) { _fun21591_ip = 142; continue _fun21591 }
  1436303: case 139:
  1436304:                     r10.return();
  1436305: case 142:
  1436306:                     r11 = r8.getSensorSpeed;
  1436307:                     r10 = 'Camera';
  1436308:                     r23 = r11.bind(r4)(r9, r10);
  1436309:                     r8 = r8.getAccentColor;
  1436310:                     r19 = r8.bind(r4)(r9);
  1436311:                     r13 = _closure0_slot11;
  1436312:                     r8 = r13.useState;
  1436313:                     r6 = null;
  1436314:                     r9 = r8.bind(r13)(r6);
  1436315:                     r10 = r9;
  1436316:                     r8 = r10[Symbol.iterator];
  1436317:                     r10 = r8().next;
  1436318:                     r9 = r10;
  1436319:                     r9 = r9().value;
  1436320:                     r11 = r8;
  1436321:                     r3 = r11 === r4;
  1436322:                     r26 = undefined;
  1436323:                     if(r3) { _fun21591_ip = 213; continue _fun21591 }
  1436324: case 210:
  1436325:                     r26 = r9;
  1436326: case 213:
  1436327:                     r9 = undefined;
  1436328:                     if(r3) { _fun21591_ip = 243; continue _fun21591 }
  1436329: case 218:
  1436330:                     r10 = r10().value;
  1436331:                     r11 = r8;
  1436332:                     r5 = r11 === r4;
  1436333:                     r9 = undefined;
  1436334:                     r3 = r5;
  1436335:                     if(r5) { _fun21591_ip = 243; continue _fun21591 }
  1436336: case 237:
  1436337:                     r9 = r10;
  1436338:                     r3 = r5;
  1436339: case 243:
  1436340:                     _closure1_slot3 = r9;
  1436341:                     if(r3) { _fun21591_ip = 253; continue _fun21591 }
  1436342: case 250:
  1436343:                     r8.return();
  1436344: case 253:
  1436345:                     r8 = _closure0_slot51;
  1436346:                     r12 = r8.useCameraDevice;
  1436347:                     r11 = r21.cameraType;
  1436348:                     r10 = r21.depth;
  1436349:                     r9 = r21.lensOrder;
  1436350:                     r41 = r12.bind(r4)(r11, r10, r9);
  1436351:                     _closure1_slot4 = r41;
  1436352:                     r9 = r21.depth;
  1436353:                     r11 = r41;
  1436354:                     if(!r9) { _fun21591_ip = 363; continue _fun21591 }
  1436355: case 304:
  1436356:                     r8 = r8.supportsDepth;
  1436357:                     r8 = r8.bind(r4)(r41);
  1436358:                     r11 = r41;
  1436359:                     if(!r8) { _fun21591_ip = 363; continue _fun21591 }
  1436360: case 321:
  1436361:                     r8 = {};
  1436362:                     r51 = r8;
  1436363:                     r50 = r41;
  1436364:                     r9 = copyDataProperties(r52, r51);
  1436365:                     r12 = r41.formats;
  1436366:                     r10 = r12.filter;
  1436367:                     r9 = function(a0) {
  1436368:                         r0 = a0;
  1436369:                         r0 = r0.supportsDepthCapture;
  1436370:                         return r0;
  1436371:                     };
  1436372:                     r9 = r10.bind(r12)(r9);
  1436373:                     r8['formats'] = r9;
  1436374:                     r11 = r8;
  1436375: case 363:
  1436376:                     r8 = _closure0_slot24;
  1436377:                     r10 = r8.useCameraFormat;
  1436378:                     r9 = _closure0_slot43;
  1436379:                     r15 = r9.getFormatFilters;
  1436380:                     r14 = r21.quality;
  1436381:                     r12 = r21.mode;
  1436382:                     r9 = r21.fps;
  1436383:                     r9 = r15.bind(r4)(r14, r12, r9);
  1436384:                     r38 = r10.bind(r4)(r11, r9);
  1436385:                     r9 = _closure0_slot3;
  1436386:                     r9 = r9.useIsFocused;
  1436387:                     r9 = r9.bind(r4)();
  1436388:                     r11 = _closure0_slot21;
  1436389:                     r12 = r11.useSharedValue;
  1436390:                     r3 = r41 == r6;
  1436391:                     r10 = undefined;
  1436392:                     if(r3) { _fun21591_ip = 452; continue _fun21591 }
  1436393: case 446:
  1436394:                     r10 = r41.initialZoom;
  1436395: case 452:
  1436396:                     r17 = r12.bind(r4)(r10);
  1436397:                     _closure1_slot5 = r17;
  1436398:                     r12 = r11.useSharedValue;
  1436399:                     r3 = r41 == r6;
  1436400:                     r10 = undefined;
  1436401:                     if(r3) { _fun21591_ip = 482; continue _fun21591 }
  1436402: case 476:
  1436403:                     r10 = r41.initialZoom;
  1436404: case 482:
  1436405:                     r29 = r12.bind(r4)(r10);
  1436406:                     _closure1_slot6 = r29;
  1436407:                     r12 = r11.useAnimatedProps;
  1436408:                     r10 = _closure0_slot88;
  1436409:                     r14 = new Array(2);
  1436410:                     r14[0] = r10;
  1436411:                     r14[1] = r17;
  1436412:                     var _closure1_slot0 = r4;
  1436413:                     r18 = r14;
  1436414:                     r15 = r18[Symbol.iterator];
  1436415:                     r18 = r15().next;
  1436416:                     r14 = r18;
  1436417:                     r16 = r14().value;
  1436418:                     r14 = r15;
  1436419:                     r3 = r14 === r4;
  1436420:                     r14 = undefined;
  1436421:                     if(r3) { _fun21591_ip = 551; continue _fun21591 }
  1436422: case 548:
  1436423:                     r14 = r16;
  1436424: case 551:
  1436425:                     r16 = undefined;
  1436426:                     if(r3) { _fun21591_ip = 581; continue _fun21591 }
  1436427: case 556:
  1436428:                     r18 = r18().value;
  1436429:                     r22 = r15;
  1436430:                     r5 = r22 === r4;
  1436431:                     r16 = undefined;
  1436432:                     r3 = r5;
  1436433:                     if(r5) { _fun21591_ip = 581; continue _fun21591 }
  1436434: case 575:
  1436435:                     r16 = r18;
  1436436:                     r3 = r5;
  1436437: case 581:
  1436438:                     _closure1_slot0 = r16;
  1436439:                     if(r3) { _fun21591_ip = 591; continue _fun21591 }
  1436440: case 588:
  1436441:                     r15.return();
  1436442: case 591:
  1436443:                     r10 = function() { // Original name: LoggerScreenJs1, environment: r10
  1436444:                         _fun35889: for(var _fun35889_ip = 0; ; ) switch(_fun35889_ip) {
  1436445: case 0:
  1436446:                             r2 = _closure1_slot0;
  1436447:                             r3 = r2.value;
  1436448:                             r1 = null;
  1436449:                             if(!(r3 == r1)) { _fun35889_ip = 21; continue _fun35889 }
  1436450: case 18:
  1436451:                             r3 = 1;
  1436452: case 21:
  1436453:                             r2 = {'zoom': null};
  1436454:                             r2[0] = r3;
  1436455:                             return r2;
  1436456:                         }
  1436457:                     };
  1436458:                     r15 = new Array(1);
  1436459:                     r15[0] = r16;
  1436460:                     r10['__closure'] = r15;
  1436461:                     r0 = 9909088162681.0;
  1436462:                     r10['__workletHash'] = r0;
  1436463:                     r10['__initData'] = r14;
  1436464:                     r37 = r12.bind(r4)(r10);
  1436465:                     r3 = r41 == r6;
  1436466:                     r28 = undefined;
  1436467:                     if(r3) { _fun21591_ip = 652; continue _fun21591 }
  1436468: case 646:
  1436469:                     r28 = r41.minZoom;
  1436470: case 652:
  1436471:                     if(!(r28 == r6)) { _fun21591_ip = 659; continue _fun21591 }
  1436472: case 656:
  1436473:                     r28 = 1;
  1436474: case 659:
  1436475:                     r3 = r41 == r6;
  1436476:                     r27 = undefined;
  1436477:                     if(r3) { _fun21591_ip = 674; continue _fun21591 }
  1436478: case 668:
  1436479:                     r27 = r41.maxZoom;
  1436480: case 674:
  1436481:                     if(!(r27 == r6)) { _fun21591_ip = 681; continue _fun21591 }
  1436482: case 678:
  1436483:                     r27 = 10;
  1436484: case 681:
  1436485:                     r14 = r13.useEffect;
  1436486:                     r3 = r41 == r6;
  1436487:                     r10 = undefined;
  1436488:                     if(r3) { _fun21591_ip = 700; continue _fun21591 }
  1436489: case 695:
  1436490:                     r10 = r41.id;
  1436491: case 700:
  1436492:                     r12 = new Array(2);
  1436493:                     r12[0] = r10;
  1436494:                     r3 = r41 == r6;
  1436495:                     r15 = undefined;
  1436496:                     if(r3) { _fun21591_ip = 723; continue _fun21591 }
  1436497: case 717:
  1436498:                     r15 = r41.initialZoom;
  1436499: case 723:
  1436500:                     r10 = function() { // Environment: r31
  1436501:                         _fun30330: for(var _fun30330_ip = 0; ; ) switch(_fun30330_ip) {
  1436502: case 0:
  1436503:                             r3 = _closure1_slot4;
  1436504:                             r0 = null;
  1436505:                             r2 = r3 == r0;
  1436506:                             r1 = undefined;
  1436507:                             r5 = undefined;
  1436508:                             if(r2) { _fun30330_ip = 26; continue _fun30330 }
  1436509: case 20:
  1436510:                             r5 = r3.initialZoom;
  1436511: case 26:
  1436512:                             if(!(r5 != r0)) { _fun30330_ip = 62; continue _fun30330 }
  1436513: case 30:
  1436514:                             r6 = _closure1_slot5;
  1436515:                             r5 = r3.initialZoom;
  1436516:                             r6['value'] = r5;
  1436517:                             r4 = _closure1_slot6;
  1436518:                             r3 = r3.initialZoom;
  1436519:                             r4['value'] = r3;
  1436520: case 62:
  1436521:                             return r1;
  1436522:                         }
  1436523:                     };
  1436524:                     r12[1] = r15;
  1436525:                     r10 = r14.bind(r13)(r10, r12);
  1436526:                     r10 = r11.useSharedValue;
  1436527:                     r0 = 0;
  1436528:                     r16 = r10.bind(r4)(r0);
  1436529:                     _closure1_slot7 = r16;
  1436530:                     r10 = r11.useSharedValue;
  1436531:                     r15 = r10.bind(r4)(r0);
  1436532:                     _closure1_slot8 = r15;
  1436533:                     r10 = r11.useSharedValue;
  1436534:                     r14 = r10.bind(r4)(r0);
  1436535:                     _closure1_slot9 = r14;
  1436536:                     r10 = r11.useSharedValue;
  1436537:                     r0 = 1;
  1436538:                     r10 = r10.bind(r4)(r0);
  1436539:                     _closure1_slot10 = r10;
  1436540:                     r22 = r13.useCallback;
  1436541:                     r18 = new Array(5);
  1436542:                     r18[0] = r41;
  1436543:                     r18[1] = r16;
  1436544:                     r18[2] = r15;
  1436545:                     r18[3] = r14;
  1436546:                     r18[4] = r10;
  1436547:                     r12 = function(a0) { // Environment: r31
  1436548:                         _fun30331: for(var _fun30331_ip = 0; ; ) switch(_fun30331_ip) {
  1436549: case 0:
  1436550:                             r4 = _closure1_slot1;
  1436551:                             r4 = r4.ref;
  1436552:                             r6 = r4.current;
  1436553:                             r2 = null;
  1436554:                             if(!(r6 != r2)) { _fun30331_ip = 289; continue _fun30331 }
  1436555: case 26:
  1436556:                             r4 = _closure1_slot4;
  1436557:                             if(!(r4 != r2)) { _fun30331_ip = 289; continue _fun30331 }
  1436558: case 37:
  1436559:                             r4 = r4.supportsFocus;
  1436560:                             if(!r4) { _fun30331_ip = 289; continue _fun30331 }
  1436561: case 49:
  1436562:                             r4 = a0;
  1436563:                             r5 = r6.focus;
  1436564:                             r5 = r5.bind(r6)(r4);
  1436565:                             r6 = _closure1_slot7;
  1436566:                             r5 = r4.x;
  1436567:                             r6['value'] = r5;
  1436568:                             r5 = _closure1_slot8;
  1436569:                             r4 = r4.y;
  1436570:                             r5['value'] = r4;
  1436571:                             r4 = _closure1_slot10;
  1436572:                             r0 = 1.5;
  1436573:                             r4['value'] = r0;
  1436574:                             r6 = _closure1_slot9;
  1436575:                             r3 = _closure0_slot21;
  1436576:                             r8 = r3.withSequence;
  1436577:                             r7 = r3.withTiming;
  1436578:                             r0 = 1;
  1436579:                             r2 = undefined;
  1436580:                             r5 = {'duration': 100};
  1436581:                             r7 = r7.bind(r2)(r0, r5);
  1436582:                             r9 = r3.withDelay;
  1436583:                             r10 = r3.withTiming;
  1436584:                             r1 = 0;
  1436585:                             r5 = {'duration': 200};
  1436586:                             r5 = r10.bind(r2)(r1, r5);
  1436587:                             r1 = 1000;
  1436588:                             r5 = r9.bind(r2)(r1, r5);
  1436589:                             r5 = r8.bind(r2)(r7, r5);
  1436590:                             r6['value'] = r5;
  1436591:                             r6 = r3.withSequence;
  1436592:                             r7 = r3.withTiming;
  1436593:                             r5 = {'duration': 200};
  1436594:                             r5 = r7.bind(r2)(r0, r5);
  1436595:                             r7 = r3.withDelay;
  1436596:                             r8 = r3.withTiming;
  1436597:                             r3 = {'duration': 0};
  1436598:                             r3 = r8.bind(r2)(r0, r3);
  1436599:                             r0 = 800;
  1436600:                             r3 = r7.bind(r2)(r0, r3);
  1436601:                             r3 = r6.bind(r2)(r5, r3);
  1436602:                             r4['value'] = r3;
  1436603:                             return r2;
  1436604: case 289:
  1436605:                             r2 = undefined;
  1436606:                             return r2;
  1436607:                         }
  1436608:                     };
  1436609:                     r12 = r22.bind(r13)(r12, r18);
  1436610:                     r30 = _closure0_slot20;
  1436611:                     r22 = r30.Gesture;
  1436612:                     r18 = r22.Pinch;
  1436613:                     r25 = r18.bind(r22)();
  1436614:                     r22 = r25.onStart;
  1436615:                     r18 = _closure0_slot89;
  1436616:                     r32 = new Array(3);
  1436617:                     r32[0] = r18;
  1436618:                     r32[1] = r29;
  1436619:                     r32[2] = r17;
  1436620:                     var _closure1_slot0 = r4;
  1436621:                     var _closure1_slot1 = r4;
  1436622:                     r39 = r32;
  1436623:                     r33 = r39[Symbol.iterator];
  1436624:                     r39 = r33().next;
  1436625:                     r32 = r39;
  1436626:                     r34 = r32().value;
  1436627:                     r32 = r33;
  1436628:                     r3 = r32 === r4;
  1436629:                     r32 = undefined;
  1436630:                     if(r3) { _fun21591_ip = 931; continue _fun21591 }
  1436631: case 928:
  1436632:                     r32 = r34;
  1436633: case 931:
  1436634:                     r36 = undefined;
  1436635:                     if(r3) { _fun21591_ip = 964; continue _fun21591 }
  1436636: case 936:
  1436637:                     r34 = r39;
  1436638:                     r34 = r34().value;
  1436639:                     r42 = r33;
  1436640:                     r5 = r42 === r4;
  1436641:                     r36 = undefined;
  1436642:                     r3 = r5;
  1436643:                     if(r5) { _fun21591_ip = 964; continue _fun21591 }
  1436644: case 958:
  1436645:                     r36 = r34;
  1436646:                     r3 = r5;
  1436647: case 964:
  1436648:                     _closure1_slot0 = r36;
  1436649:                     r34 = undefined;
  1436650:                     if(r3) { _fun21591_ip = 998; continue _fun21591 }
  1436651: case 973:
  1436652:                     r39 = r39().value;
  1436653:                     r42 = r33;
  1436654:                     r5 = r42 === r4;
  1436655:                     r34 = undefined;
  1436656:                     r3 = r5;
  1436657:                     if(r5) { _fun21591_ip = 998; continue _fun21591 }
  1436658: case 992:
  1436659:                     r34 = r39;
  1436660:                     r3 = r5;
  1436661: case 998:
  1436662:                     _closure1_slot1 = r34;
  1436663:                     if(r3) { _fun21591_ip = 1008; continue _fun21591 }
  1436664: case 1005:
  1436665:                     r33.return();
  1436666: case 1008:
  1436667:                     r18 = function() { // Original name: LoggerScreenJs2, environment: r18
  1436668:                         r2 = _closure1_slot0;
  1436669:                         r1 = _closure1_slot1;
  1436670:                         r1 = r1.value;
  1436671:                         r2['value'] = r1;
  1436672:                         r0 = undefined;
  1436673:                         return r0;
  1436674:                     };
  1436675:                     r33 = new Array(2);
  1436676:                     r33[0] = r36;
  1436677:                     r33[1] = r34;
  1436678:                     r18['__closure'] = r33;
  1436679:                     r1 = 14093497978950.0;
  1436680:                     r18['__workletHash'] = r1;
  1436681:                     r18['__initData'] = r32;
  1436682:                     r22 = r22.bind(r25)(r18);
  1436683:                     r18 = r22.onUpdate;
  1436684:                     r32 = _closure0_slot90;
  1436685:                     r25 = new Array(5);
  1436686:                     r25[0] = r32;
  1436687:                     r25[1] = r29;
  1436688:                     r25[2] = r28;
  1436689:                     r25[3] = r27;
  1436690:                     r25[4] = r17;
  1436691:                     var _closure1_slot0 = r4;
  1436692:                     var _closure1_slot1 = r4;
  1436693:                     var _closure1_slot2 = r4;
  1436694:                     var _closure1_slot3 = r4;
  1436695:                     r34 = r25;
  1436696:                     r27 = r34[Symbol.iterator];
  1436697:                     r34 = r27().next;
  1436698:                     r25 = r34;
  1436699:                     r28 = r25().value;
  1436700:                     r25 = r27;
  1436701:                     r3 = r25 === r4;
  1436702:                     r25 = undefined;
  1436703:                     if(r3) { _fun21591_ip = 1142; continue _fun21591 }
  1436704: case 1139:
  1436705:                     r25 = r28;
  1436706: case 1142:
  1436707:                     r33 = undefined;
  1436708:                     if(r3) { _fun21591_ip = 1175; continue _fun21591 }
  1436709: case 1147:
  1436710:                     r28 = r34;
  1436711:                     r28 = r28().value;
  1436712:                     r29 = r27;
  1436713:                     r5 = r29 === r4;
  1436714:                     r33 = undefined;
  1436715:                     r3 = r5;
  1436716:                     if(r5) { _fun21591_ip = 1175; continue _fun21591 }
  1436717: case 1169:
  1436718:                     r33 = r28;
  1436719:                     r3 = r5;
  1436720: case 1175:
  1436721:                     _closure1_slot0 = r33;
  1436722:                     r32 = undefined;
  1436723:                     if(r3) { _fun21591_ip = 1212; continue _fun21591 }
  1436724: case 1184:
  1436725:                     r28 = r34;
  1436726:                     r28 = r28().value;
  1436727:                     r29 = r27;
  1436728:                     r5 = r29 === r4;
  1436729:                     r32 = undefined;
  1436730:                     r3 = r5;
  1436731:                     if(r5) { _fun21591_ip = 1212; continue _fun21591 }
  1436732: case 1206:
  1436733:                     r32 = r28;
  1436734:                     r3 = r5;
  1436735: case 1212:
  1436736:                     _closure1_slot1 = r32;
  1436737:                     r29 = undefined;
  1436738:                     if(r3) { _fun21591_ip = 1249; continue _fun21591 }
  1436739: case 1221:
  1436740:                     r28 = r34;
  1436741:                     r28 = r28().value;
  1436742:                     r36 = r27;
  1436743:                     r5 = r36 === r4;
  1436744:                     r29 = undefined;
  1436745:                     r3 = r5;
  1436746:                     if(r5) { _fun21591_ip = 1249; continue _fun21591 }
  1436747: case 1243:
  1436748:                     r29 = r28;
  1436749:                     r3 = r5;
  1436750: case 1249:
  1436751:                     _closure1_slot2 = r29;
  1436752:                     r28 = undefined;
  1436753:                     if(r3) { _fun21591_ip = 1283; continue _fun21591 }
  1436754: case 1258:
  1436755:                     r34 = r34().value;
  1436756:                     r36 = r27;
  1436757:                     r5 = r36 === r4;
  1436758:                     r28 = undefined;
  1436759:                     r3 = r5;
  1436760:                     if(r5) { _fun21591_ip = 1283; continue _fun21591 }
  1436761: case 1277:
  1436762:                     r28 = r34;
  1436763:                     r3 = r5;
  1436764: case 1283:
  1436765:                     _closure1_slot3 = r28;
  1436766:                     if(r3) { _fun21591_ip = 1293; continue _fun21591 }
  1436767: case 1290:
  1436768:                     r27.return();
  1436769: case 1293:
  1436770:                     r17 = function(a0) { // Original name: LoggerScreenJs3, environment: r17
  1436771:                         r5 = _closure1_slot0;
  1436772:                         r6 = r5.value;
  1436773:                         r8 = _closure1_slot1;
  1436774:                         r7 = r6 - r8;
  1436775:                         r10 = _closure1_slot2;
  1436776:                         r6 = r10 - r8;
  1436777:                         r6 = r7 / r6;
  1436778:                         r0 = 1.5;
  1436779:                         r0 = r6 * r0;
  1436780:                         r6 = a0;
  1436781:                         r6 = r6.scale;
  1436782:                         r1 = 1;
  1436783:                         r2 = r6 - r1;
  1436784:                         r5 = r5.value;
  1436785:                         r0 = r1 + r0;
  1436786:                         r0 = r2 * r0;
  1436787:                         r0 = r1 + r0;
  1436788:                         r0 = r5 * r0;
  1436789:                         r5 = _closure1_slot3;
  1436790:                         r4 = global;
  1436791:                         r7 = r4.Math;
  1436792:                         r6 = r7.max;
  1436793:                         r9 = r4.Math;
  1436794:                         r4 = r9.min;
  1436795:                         r4 = r4.bind(r9)(r10, r0);
  1436796:                         r4 = r6.bind(r7)(r8, r4);
  1436797:                         r5['value'] = r4;
  1436798:                         r3 = undefined;
  1436799:                         return r3;
  1436800:                     };
  1436801:                     r27 = new Array(4);
  1436802:                     r27[0] = r33;
  1436803:                     r27[1] = r32;
  1436804:                     r27[2] = r29;
  1436805:                     r27[3] = r28;
  1436806:                     r17['__closure'] = r27;
  1436807:                     r1 = 305219968876.0;
  1436808:                     r17['__workletHash'] = r1;
  1436809:                     r17['__initData'] = r25;
  1436810:                     r22 = r18.bind(r22)(r17);
  1436811:                     r18 = r30.Gesture;
  1436812:                     r17 = r18.Tap;
  1436813:                     r18 = r17.bind(r18)();
  1436814:                     r17 = r18.onEnd;
  1436815:                     r27 = _closure0_slot91;
  1436816:                     r25 = new Array(3);
  1436817:                     r25[0] = r27;
  1436818:                     r27 = _closure0_slot26;
  1436819:                     r27 = r27.scheduleOnRN;
  1436820:                     r25[1] = r27;
  1436821:                     r25[2] = r12;
  1436822:                     var _closure1_slot0 = r4;
  1436823:                     var _closure1_slot1 = r4;
  1436824:                     r32 = r25;
  1436825:                     r27 = r32[Symbol.iterator];
  1436826:                     r32 = r27().next;
  1436827:                     r25 = r32;
  1436828:                     r28 = r25().value;
  1436829:                     r25 = r27;
  1436830:                     r3 = r25 === r4;
  1436831:                     r25 = undefined;
  1436832:                     if(r3) { _fun21591_ip = 1445; continue _fun21591 }
  1436833: case 1442:
  1436834:                     r25 = r28;
  1436835: case 1445:
  1436836:                     r29 = undefined;
  1436837:                     if(r3) { _fun21591_ip = 1478; continue _fun21591 }
  1436838: case 1450:
  1436839:                     r28 = r32;
  1436840:                     r28 = r28().value;
  1436841:                     r33 = r27;
  1436842:                     r5 = r33 === r4;
  1436843:                     r29 = undefined;
  1436844:                     r3 = r5;
  1436845:                     if(r5) { _fun21591_ip = 1478; continue _fun21591 }
  1436846: case 1472:
  1436847:                     r29 = r28;
  1436848:                     r3 = r5;
  1436849: case 1478:
  1436850:                     _closure1_slot0 = r29;
  1436851:                     r28 = undefined;
  1436852:                     if(r3) { _fun21591_ip = 1512; continue _fun21591 }
  1436853: case 1487:
  1436854:                     r32 = r32().value;
  1436855:                     r33 = r27;
  1436856:                     r5 = r33 === r4;
  1436857:                     r28 = undefined;
  1436858:                     r3 = r5;
  1436859:                     if(r5) { _fun21591_ip = 1512; continue _fun21591 }
  1436860: case 1506:
  1436861:                     r28 = r32;
  1436862:                     r3 = r5;
  1436863: case 1512:
  1436864:                     _closure1_slot1 = r28;
  1436865:                     if(r3) { _fun21591_ip = 1522; continue _fun21591 }
  1436866: case 1519:
  1436867:                     r27.return();
  1436868: case 1522:
  1436869:                     r12 = function(a0) { // Original name: LoggerScreenJs4, environment: r12
  1436870:                         r2 = a0;
  1436871:                         r5 = r2.x;
  1436872:                         r4 = r2.y;
  1436873:                         r3 = _closure1_slot0;
  1436874:                         r2 = _closure1_slot1;
  1436875:                         r1 = {'x': null, 'y': null};
  1436876:                         r1[0] = r5;
  1436877:                         r1[1] = r4;
  1436878:                         r0 = undefined;
  1436879:                         r1 = r3.bind(r0)(r2, r1);
  1436880:                         return r0;
  1436881:                     };
  1436882:                     r27 = new Array(2);
  1436883:                     r27[0] = r29;
  1436884:                     r27[1] = r28;
  1436885:                     r12['__closure'] = r27;
  1436886:                     r1 = 2249229993776.0;
  1436887:                     r12['__workletHash'] = r1;
  1436888:                     r12['__initData'] = r25;
  1436889:                     r18 = r17.bind(r18)(r12);
  1436890:                     r17 = r30.Gesture;
  1436891:                     r12 = r17.Simultaneous;
  1436892:                     r22 = r12.bind(r17)(r22, r18);
  1436893:                     r17 = r30.Gesture;
  1436894:                     r12 = r17.Manual;
  1436895:                     r29 = r12.bind(r17)();
  1436896:                     r11 = r11.useAnimatedStyle;
  1436897:                     r17 = _closure0_slot92;
  1436898:                     r12 = new Array(5);
  1436899:                     r12[0] = r17;
  1436900:                     r12[1] = r16;
  1436901:                     r12[2] = r15;
  1436902:                     r12[3] = r14;
  1436903:                     r12[4] = r10;
  1436904:                     var _closure1_slot0 = r4;
  1436905:                     var _closure1_slot1 = r4;
  1436906:                     var _closure1_slot2 = r4;
  1436907:                     var _closure1_slot3 = r4;
  1436908:                     r25 = r12;
  1436909:                     r14 = r25[Symbol.iterator];
  1436910:                     r25 = r14().next;
  1436911:                     r12 = r25;
  1436912:                     r15 = r12().value;
  1436913:                     r12 = r14;
  1436914:                     r3 = r12 === r4;
  1436915:                     r12 = undefined;
  1436916:                     if(r3) { _fun21591_ip = 1690; continue _fun21591 }
  1436917: case 1687:
  1436918:                     r12 = r15;
  1436919: case 1690:
  1436920:                     r18 = undefined;
  1436921:                     if(r3) { _fun21591_ip = 1723; continue _fun21591 }
  1436922: case 1695:
  1436923:                     r15 = r25;
  1436924:                     r15 = r15().value;
  1436925:                     r16 = r14;
  1436926:                     r5 = r16 === r4;
  1436927:                     r18 = undefined;
  1436928:                     r3 = r5;
  1436929:                     if(r5) { _fun21591_ip = 1723; continue _fun21591 }
  1436930: case 1717:
  1436931:                     r18 = r15;
  1436932:                     r3 = r5;
  1436933: case 1723:
  1436934:                     _closure1_slot0 = r18;
  1436935:                     r17 = undefined;
  1436936:                     if(r3) { _fun21591_ip = 1760; continue _fun21591 }
  1436937: case 1732:
  1436938:                     r15 = r25;
  1436939:                     r15 = r15().value;
  1436940:                     r16 = r14;
  1436941:                     r5 = r16 === r4;
  1436942:                     r17 = undefined;
  1436943:                     r3 = r5;
  1436944:                     if(r5) { _fun21591_ip = 1760; continue _fun21591 }
  1436945: case 1754:
  1436946:                     r17 = r15;
  1436947:                     r3 = r5;
  1436948: case 1760:
  1436949:                     _closure1_slot1 = r17;
  1436950:                     r16 = undefined;
  1436951:                     if(r3) { _fun21591_ip = 1797; continue _fun21591 }
  1436952: case 1769:
  1436953:                     r15 = r25;
  1436954:                     r15 = r15().value;
  1436955:                     r27 = r14;
  1436956:                     r5 = r27 === r4;
  1436957:                     r16 = undefined;
  1436958:                     r3 = r5;
  1436959:                     if(r5) { _fun21591_ip = 1797; continue _fun21591 }
  1436960: case 1791:
  1436961:                     r16 = r15;
  1436962:                     r3 = r5;
  1436963: case 1797:
  1436964:                     _closure1_slot2 = r16;
  1436965:                     r15 = undefined;
  1436966:                     if(r3) { _fun21591_ip = 1831; continue _fun21591 }
  1436967: case 1806:
  1436968:                     r25 = r25().value;
  1436969:                     r27 = r14;
  1436970:                     r5 = r27 === r4;
  1436971:                     r15 = undefined;
  1436972:                     r3 = r5;
  1436973:                     if(r5) { _fun21591_ip = 1831; continue _fun21591 }
  1436974: case 1825:
  1436975:                     r15 = r25;
  1436976:                     r3 = r5;
  1436977: case 1831:
  1436978:                     _closure1_slot3 = r15;
  1436979:                     if(r3) { _fun21591_ip = 1841; continue _fun21591 }
  1436980: case 1838:
  1436981:                     r14.return();
  1436982: case 1841:
  1436983:                     r10 = function() { // Original name: LoggerScreenJs5, environment: r10
  1436984:                         r2 = {'position': 'absolute', 'left': null, 'top': null, 'width': 70, 'height': 70, 'borderWidth': 2, 'borderColor': '#ffff00', 'borderRadius': 4, 'opacity': null, 'transform': null, 'pointerEvents': 'none'};
  1436985:                         r4 = _closure1_slot0;
  1436986:                         r4 = r4.value;
  1436987:                         r0 = 35;
  1436988:                         r1 = r4 - r0;
  1436989:                         r2[1] = r1;
  1436990:                         r4 = _closure1_slot1;
  1436991:                         r4 = r4.value;
  1436992:                         r0 = r4 - r0;
  1436993:                         r2[2] = r0;
  1436994:                         r4 = _closure1_slot2;
  1436995:                         r4 = r4.value;
  1436996:                         r2[8] = r4;
  1436997:                         r4 = {'scale': null};
  1436998:                         r3 = _closure1_slot3;
  1436999:                         r3 = r3.value;
  1437000:                         r4[0] = r3;
  1437001:                         r3 = new Array(1);
  1437002:                         r3[0] = r4;
  1437003:                         r2[9] = r3;
  1437004:                         return r2;
  1437005:                     };
  1437006:                     r14 = new Array(4);
  1437007:                     r14[0] = r18;
  1437008:                     r14[1] = r17;
  1437009:                     r14[2] = r16;
  1437010:                     r14[3] = r15;
  1437011:                     r10['__closure'] = r14;
  1437012:                     r1 = 83287949342.0;
  1437013:                     r10['__workletHash'] = r1;
  1437014:                     r10['__initData'] = r12;
  1437015:                     r33 = r11.bind(r4)(r10);
  1437016:                     r12 = r13.useEffect;
  1437017:                     r11 = new Array(0);
  1437018:                     r10 = function() { // Environment: r7
  1437019:                         r0 = function() { // Environment: r0
  1437020:                             r1 = _closure0_slot87;
  1437021:                             r0 = false;
  1437022:                             r1['ready'] = r0;
  1437023:                             r0 = undefined;
  1437024:                             return r0;
  1437025:                         };
  1437026:                         return r0;
  1437027:                     };
  1437028:                     r10 = r12.bind(r13)(r10, r11);
  1437029:                     r10 = _closure0_slot13;
  1437030:                     r11 = r10.useWindowDimensions;
  1437031:                     r11 = r11.bind(r4)();
  1437032:                     r14 = r11.height;
  1437033:                     r11 = 'large';
  1437034:                     r3 = r35 === r11;
  1437035:                     if(r3) { _fun21591_ip = 1959; continue _fun21591 }
  1437036: case 1949:
  1437037:                     r11 = _closure0_slot66;
  1437038:                     r34 = r11[r35];
  1437039:                     _fun21591_ip = 2012; continue _fun21591;
  1437040: case 1959:
  1437041:                     r11 = {'width': '100%', 'height': null};
  1437042:                     r12 = global;
  1437043:                     r13 = r12.Math;
  1437044:                     r12 = r13.max;
  1437045:                     r1 = 0.45;
  1437046:                     r2 = r14 * r1;
  1437047:                     r1 = 250;
  1437048:                     r12 = r12.bind(r13)(r1, r2);
  1437049:                     r11[1] = r12;
  1437050:                     r34 = r11;
  1437051: case 2012:
  1437052:                     r11 = 'auto';
  1437053:                     if(!r3) { _fun21591_ip = 2023; continue _fun21591 }
  1437054: case 2019:
  1437055:                     r11 = 'stretch';
  1437056: case 2023:
  1437057:                     r12 = {'alignSelf': null};
  1437058:                     r12[0] = r11;
  1437059:                     r13 = {'borderRadius': 10, 'width': null, 'height': null};
  1437060:                     r11 = r34.width;
  1437061:                     r13[1] = r11;
  1437062:                     r11 = r34.height;
  1437063:                     r13[2] = r11;
  1437064:                     if(r9) { _fun21591_ip = 2129; continue _fun21591 }
  1437065: case 2064:
  1437066:                     if(r20) { _fun21591_ip = 2129; continue _fun21591 }
  1437067: case 2067:
  1437068:                     r15 = _closure0_slot64;
  1437069:                     r14 = r15.jsx;
  1437070:                     r11 = r10.View;
  1437071:                     r9 = {'style': null, 'children': null};
  1437072:                     r9[0] = r12;
  1437073:                     r17 = r15.jsx;
  1437074:                     r16 = r10.View;
  1437075:                     r15 = {'style': null};
  1437076:                     r15[0] = r13;
  1437077:                     r15 = r17.bind(r4)(r16, r15);
  1437078:                     r9[1] = r15;
  1437079:                     r9 = r14.bind(r4)(r11, r9);
  1437080:                     return r9;
  1437081: case 2129:
  1437082:                     r9 = r8.Camera;
  1437083:                     r8 = r9.getMicrophonePermissionStatus;
  1437084:                     r43 = r8.bind(r9)();
  1437085:                     if(!(r38 != r6)) { _fun21591_ip = 2915; continue _fun21591 }
  1437086: case 2152:
  1437087:                     r8 = r34.width;
  1437088:                     if(!(typeof r8 === 'bigint')) { _fun21591_ip = 2170; continue _fun21591 }
  1437089: case 2165:
  1437090:                     r26 = r34.width;
  1437091: case 2170:
  1437092:                     r25 = r34.height;
  1437093:                     r16 = _closure0_slot64;
  1437094:                     r11 = r16.jsxs;
  1437095:                     r9 = r10.View;
  1437096:                     r8 = {'style': null, 'pointerEvents': 'box-none', 'children': null};
  1437097:                     r8[0] = r12;
  1437098:                     r17 = r16.jsx;
  1437099:                     r15 = r10.View;
  1437100:                     r14 = {'style': null, 'onLayout': null, 'children': null};
  1437101:                     r18 = {'width': null, 'height': null, 'borderRadius': 10, 'overflow': 'hidden'};
  1437102:                     r27 = r34.width;
  1437103:                     r18[0] = r27;
  1437104:                     r27 = r34.height;
  1437105:                     r18[1] = r27;
  1437106:                     r14[0] = r18;
  1437107:                     r27 = r34.width;
  1437108:                     r18 = undefined;
  1437109:                     if(!(typeof r27 !== 'bigint')) { _fun21591_ip = 2271; continue _fun21591 }
  1437110: case 2266:
  1437111:                     r18 = function(a0) { // Environment: r31
  1437112:                         r2 = _closure1_slot3;
  1437113:                         r1 = a0;
  1437114:                         r1 = r1.nativeEvent;
  1437115:                         r1 = r1.layout;
  1437116:                         r1 = r1.width;
  1437117:                         r0 = undefined;
  1437118:                         r1 = r2.bind(r0)(r1);
  1437119:                         return r1;
  1437120:                     };
  1437121: case 2271:
  1437122:                     r14[1] = r18;
  1437123:                     r28 = r16.jsxs;
  1437124:                     r27 = r10.TouchableOpacity;
  1437125:                     r18 = {'disabled': null, 'onPress': null, 'children': null};
  1437126:                     r32 = 'small';
  1437127:                     r3 = r35 !== r32;
  1437128:                     r18[0] = r3;
  1437129:                     r31 = function() { // Original name: onPress, environment: r31
  1437130:                         r4 = _closure1_slot2;
  1437131:                         r3 = 'medium';
  1437132:                         r0 = undefined;
  1437133:                         r3 = r4.bind(r0)(r3);
  1437134:                         r2 = _closure1_slot0;
  1437135:                         r1 = true;
  1437136:                         r2 = r2.bind(r0)(r1);
  1437137:                         return r0;
  1437138:                     };
  1437139:                     r18[1] = r31;
  1437140:                     r31 = r16.jsx;
  1437141:                     r30 = r30.GestureDetector;
  1437142:                     if(!(r35 === r32)) { _fun21591_ip = 2330; continue _fun21591 }
  1437143: case 2327:
  1437144:                     r22 = r29;
  1437145: case 2330:
  1437146:                     r29 = {'gesture': null, 'children': null};
  1437147:                     r29[0] = r22;
  1437148:                     r36 = r16.jsx;
  1437149:                     r35 = _closure0_slot65;
  1437150:                     r32 = {'ref': null, 'format': null, 'style': null, 'device': null, 'onInitialized': null, 'photo': null, 'video': null, 'audio': null, 'isActive': true, 'fps': null, 'videoHdr': false, 'photoHdr': false, 'jpegQuality': null, 'enableDepthData': null, 'exposure': null, 'animatedProps': null};
  1437151:                     r22 = r21.ref;
  1437152:                     r32[0] = r22;
  1437153:                     r32[1] = r38;
  1437154:                     r22 = {'width': null, 'height': null};
  1437155:                     r39 = r34.width;
  1437156:                     r22[0] = r39;
  1437157:                     r39 = r34.height;
  1437158:                     r22[1] = r39;
  1437159:                     r32[2] = r22;
  1437160:                     r32[3] = r41;
  1437161:                     r22 = function() { // Original name: onInitialized, environment: r7
  1437162:                         r1 = _closure0_slot87;
  1437163:                         r0 = true;
  1437164:                         r1['ready'] = r0;
  1437165:                         r0 = undefined;
  1437166:                         return r0;
  1437167:                     };
  1437168:                     r32[4] = r22;
  1437169:                     r39 = r21.mode;
  1437170:                     r22 = 'Images';
  1437171:                     r3 = r39 === r22;
  1437172:                     r32[5] = r3;
  1437173:                     r39 = r21.mode;
  1437174:                     r22 = 'Video';
  1437175:                     r3 = r39 === r22;
  1437176:                     if(r3) { _fun21591_ip = 2459; continue _fun21591 }
  1437177: case 2446:
  1437178:                     r42 = r21.mode;
  1437179:                     r39 = 'Snapshot';
  1437180:                     r3 = r42 === r39;
  1437181: case 2459:
  1437182:                     r32[6] = r3;
  1437183:                     r39 = r21.isAudioEnabled;
  1437184:                     if(!r39) { _fun21591_ip = 2480; continue _fun21591 }
  1437185: case 2472:
  1437186:                     r42 = 'granted';
  1437187:                     r39 = r43 === r42;
  1437188: case 2480:
  1437189:                     r32[7] = r39;
  1437190:                     r48 = r21.fps;
  1437191:                     r42 = global;
  1437192:                     r44 = r42.Math;
  1437193:                     r43 = r44.max;
  1437194:                     r39 = r38.minFps;
  1437195:                     r45 = r43.bind(r44)(r0, r39);
  1437196:                     r39 = new Array(2);
  1437197:                     r39[0] = r45;
  1437198:                     r44 = r42.Math;
  1437199:                     r43 = r44.max;
  1437200:                     r47 = r42.Math;
  1437201:                     r46 = r47.min;
  1437202:                     r42 = r38.maxFps;
  1437203:                     r42 = r46.bind(r47)(r48, r42);
  1437204:                     r42 = r43.bind(r44)(r45, r42);
  1437205:                     r39[1] = r42;
  1437206:                     r32[9] = r39;
  1437207:                     r42 = _closure0_slot162;
  1437208:                     r39 = r21.quality;
  1437209:                     r39 = r42[r39];
  1437210:                     r1 = 100;
  1437211:                     r1 = r39 * r1;
  1437212:                     r32[12] = r1;
  1437213:                     r38 = r38.supportsDepthCapture;
  1437214:                     if(!r38) { _fun21591_ip = 2611; continue _fun21591 }
  1437215: case 2605:
  1437216:                     r38 = r21.depth;
  1437217: case 2611:
  1437218:                     r32[13] = r38;
  1437219:                     r38 = r0;
  1437220:                     if(!r41) { _fun21591_ip = 2674; continue _fun21591 }
  1437221: case 2621:
  1437222:                     r39 = r41.minExposure;
  1437223:                     r41 = r41.maxExposure;
  1437224:                     r41 = r41 - r39;
  1437225:                     r1 = 0.5;
  1437226:                     r0 = r41 * r1;
  1437227:                     r1 = r41 * r1;
  1437228:                     r0 = r40 * r0;
  1437229:                     r39 = r0 + r39;
  1437230:                     r0 = 2;
  1437231:                     r0 = r1 / r0;
  1437232:                     r38 = r39 + r0;
  1437233: case 2674:
  1437234:                     r32[14] = r38;
  1437235:                     r32[15] = r37;
  1437236:                     r32 = r36.bind(r4)(r35, r32);
  1437237:                     r29[1] = r32;
  1437238:                     r30 = r31.bind(r4)(r30, r29);
  1437239:                     r29 = new Array(3);
  1437240:                     r29[0] = r30;
  1437241:                     r32 = r16.jsx;
  1437242:                     r30 = _closure0_slot45;
  1437243:                     r31 = r30.CameraMask;
  1437244:                     r30 = {'width': null, 'height': null, 'borderRadius': 10, 'maskColor': '#fff'};
  1437245:                     r35 = r34.width;
  1437246:                     r30[0] = r35;
  1437247:                     r34 = r34.height;
  1437248:                     r30[1] = r34;
  1437249:                     r30 = r32.bind(r4)(r31, r30);
  1437250:                     r29[1] = r30;
  1437251:                     r32 = r16.jsx;
  1437252:                     r30 = _closure0_slot22;
  1437253:                     r30 = r30.default;
  1437254:                     r31 = r30.View;
  1437255:                     r30 = {'style': null};
  1437256:                     r30[0] = r33;
  1437257:                     r30 = r32.bind(r4)(r31, r30);
  1437258:                     r29[2] = r30;
  1437259:                     r18[2] = r29;
  1437260:                     r18 = r28.bind(r4)(r27, r18);
  1437261:                     r14[2] = r18;
  1437262:                     r15 = r17.bind(r4)(r15, r14);
  1437263:                     r14 = new Array(2);
  1437264:                     r14[0] = r15;
  1437265:                     r15 = r26 != r6;
  1437266:                     if(!r15) { _fun21591_ip = 2899; continue _fun21591 }
  1437267: case 2833:
  1437268:                     r18 = r16.jsx;
  1437269:                     r16 = _closure0_slot27;
  1437270:                     r17 = r16.default;
  1437271:                     r16 = {'width': null, 'height': null, 'borderRadius': 10, 'captureTimestamp': null, 'intervalMs': null, 'isRecording': null, 'accentColor': null};
  1437272:                     r16[0] = r26;
  1437273:                     r16[1] = r25;
  1437274:                     r16[3] = r24;
  1437275:                     r16[4] = r23;
  1437276:                     if(!r20) { _fun21591_ip = 2885; continue _fun21591 }
  1437277: case 2876:
  1437278:                     r21 = r21.mode;
  1437279:                     r20 = r21 !== r22;
  1437280: case 2885:
  1437281:                     r16[5] = r20;
  1437282:                     r16[6] = r19;
  1437283:                     r15 = r18.bind(r4)(r17, r16);
  1437284: case 2899:
  1437285:                     r14[1] = r15;
  1437286:                     r8[2] = r14;
  1437287:                     r8 = r11.bind(r4)(r9, r8);
  1437288:                     return r8;
  1437289: case 2915:
  1437290:                     r11 = _closure0_slot64;
  1437291:                     r9 = r11.jsx;
  1437292:                     r8 = r10.View;
  1437293:                     r7 = {'style': null, 'children': null};
  1437294:                     r7[0] = r12;
  1437295:                     r12 = r11.jsx;
  1437296:                     r11 = r10.View;
  1437297:                     r10 = {'style': null};
  1437298:                     r10[0] = r13;
  1437299:                     r10 = r12.bind(r4)(r11, r10);
  1437300:                     r7[1] = r10;
  1437301:                     r7 = r9.bind(r4)(r8, r7);
  1437302:                     return r7;
  1437303:                 }
  1437304:             };
  1437305:             var _closure0_slot93 = r5;
  1437306:             r5 = function(a0) { // Original name: CameraControls, environment: r6
  1437307:                 _fun21592: for(var _fun21592_ip = 0; ; ) switch(_fun21592_ip) {
  1437308: case 0:
  1437309:                     r2 = a0;
  1437310:                     r12 = r2.viewFinderSize;
  1437311:                     var _closure1_slot0 = r12;
  1437312:                     r3 = r2.setViewFinderSize;
  1437313:                     var _closure1_slot1 = r3;
  1437314:                     r20 = r2.exposure;
  1437315:                     r19 = r2.setExposure;
  1437316:                     r3 = r2.setHideTitle;
  1437317:                     var _closure1_slot2 = r3;
  1437318:                     r22 = r2.styles;
  1437319:                     r7 = _closure0_slot64;
  1437320:                     r4 = r7.jsxs;
  1437321:                     r10 = _closure0_slot13;
  1437322:                     r3 = r10.View;
  1437323:                     r2 = {'style': null, 'children': null};
  1437324:                     r5 = {'flexDirection': 'row', 'justifyContent': 'flex-start', 'marginTop': 2};
  1437325:                     r23 = r5;
  1437326:                     r8 = copyDataProperties(r24, r23);
  1437327:                     r2[0] = r5;
  1437328:                     r5 = 'medium';
  1437329:                     r11 = null;
  1437330:                     if(!(r12 === r5)) { _fun21592_ip = 148; continue _fun21592 }
  1437331: case 112:
  1437332:                     r14 = r7.jsx;
  1437333:                     r13 = _closure0_slot96;
  1437334:                     r5 = {'name': 'expand-arrows-alt', 'onPress': null};
  1437335:                     r15 = function() { // Original name: onPress, environment: r9
  1437336:                         r2 = _closure1_slot1;
  1437337:                         r1 = 'large';
  1437338:                         r0 = undefined;
  1437339:                         r1 = r2.bind(r0)(r1);
  1437340:                         return r0;
  1437341:                     };
  1437342:                     r5[1] = r15;
  1437343:                     r0 = undefined;
  1437344:                     r11 = r14.bind(r0)(r13, r5);
  1437345: case 148:
  1437346:                     r5 = new Array(4);
  1437347:                     r5[0] = r11;
  1437348:                     r11 = 'large';
  1437349:                     r0 = r12 === r11;
  1437350:                     r11 = null;
  1437351:                     if(!r0) { _fun21592_ip = 205; continue _fun21592 }
  1437352: case 169:
  1437353:                     r14 = r7.jsx;
  1437354:                     r13 = _closure0_slot96;
  1437355:                     r12 = {'name': 'compress-arrows-alt', 'onPress': null};
  1437356:                     r15 = function() { // Original name: onPress, environment: r9
  1437357:                         r3 = _closure1_slot2;
  1437358:                         r1 = false;
  1437359:                         r0 = undefined;
  1437360:                         r3 = r3.bind(r0)(r1);
  1437361:                         r3 = _closure1_slot1;
  1437362:                         r2 = 'small';
  1437363:                         r2 = r3.bind(r0)(r2);
  1437364:                         return r0;
  1437365:                     };
  1437366:                     r12[1] = r15;
  1437367:                     r1 = undefined;
  1437368:                     r11 = r14.bind(r1)(r13, r12);
  1437369: case 205:
  1437370:                     r5[1] = r11;
  1437371:                     r8 = null;
  1437372:                     if(!r0) { _fun21592_ip = 445; continue _fun21592 }
  1437373: case 217:
  1437374:                     r12 = r7.jsxs;
  1437375:                     r11 = r10.View;
  1437376:                     r10 = {'style': null, 'children': null};
  1437377:                     r13 = {'flexDirection': 'row', 'alignItems': 'center', 'borderRadius': 5, 'paddingHorizontal': 10, 'paddingVertical': 4, 'marginRight': 8, 'minWidth': 150};
  1437378:                     r10[0] = r13;
  1437379:                     r16 = r7.jsx;
  1437380:                     r14 = _closure0_slot1;
  1437381:                     r15 = r14.default;
  1437382:                     r13 = {'name': 'moon', 'size': 16, 'color': null};
  1437383:                     r17 = _closure0_slot33;
  1437384:                     r18 = r17.default;
  1437385:                     r18 = r18.grey3;
  1437386:                     r13[2] = r18;
  1437387:                     r0 = undefined;
  1437388:                     r15 = r16.bind(r0)(r15, r13);
  1437389:                     r13 = new Array(3);
  1437390:                     r13[0] = r15;
  1437391:                     r18 = r7.jsx;
  1437392:                     r15 = _closure0_slot0;
  1437393:                     r16 = r15.default;
  1437394:                     r15 = {'style': null, 'minimumValue': 0, 'maximumValue': 1, 'value': null, 'onValueChange': null, 'minimumTrackTintColor': null, 'maximumTrackTintColor': null};
  1437395:                     r21 = {'flex': 1, 'height': 20, 'marginHorizontal': 5};
  1437396:                     r15[0] = r21;
  1437397:                     r15[3] = r20;
  1437398:                     r15[4] = r19;
  1437399:                     r19 = r17.default;
  1437400:                     r19 = r19.darkGrey5;
  1437401:                     r15[5] = r19;
  1437402:                     r19 = r17.default;
  1437403:                     r19 = r19.grey5;
  1437404:                     r15[6] = r19;
  1437405:                     r15 = r18.bind(r0)(r16, r15);
  1437406:                     r13[1] = r15;
  1437407:                     r16 = r7.jsx;
  1437408:                     r15 = r14.default;
  1437409:                     r14 = {'name': 'sun', 'size': 16, 'color': null};
  1437410:                     r17 = r17.default;
  1437411:                     r17 = r17.grey3;
  1437412:                     r14[2] = r17;
  1437413:                     r14 = r16.bind(r0)(r15, r14);
  1437414:                     r13[2] = r14;
  1437415:                     r10[1] = r13;
  1437416:                     r8 = r12.bind(r0)(r11, r10);
  1437417: case 445:
  1437418:                     r5[2] = r8;
  1437419:                     r8 = r7.jsx;
  1437420:                     r7 = _closure0_slot96;
  1437421:                     r6 = {'name': 'info-circle', 'onPress': null};
  1437422:                     r9 = function() { // Original name: onPress, environment: r9
  1437423:                         _fun30338: for(var _fun30338_ip = 0; ; ) switch(_fun30338_ip) {
  1437424: case 0:
  1437425:                             r2 = _closure0_slot13;
  1437426:                             r4 = r2.Alert;
  1437427:                             r3 = r4.alert;
  1437428:                             r5 = _closure0_slot29;
  1437429:                             r6 = r5.i18n;
  1437430:                             r2 = r6.t;
  1437431:                             r1 = 'logger.cameraControls';
  1437432:                             r2 = r2.bind(r6)(r1);
  1437433:                             r6 = _closure1_slot0;
  1437434:                             r1 = 'large';
  1437435:                             if(!(r6 !== r1)) { _fun30338_ip = 76; continue _fun30338 }
  1437436: case 55:
  1437437:                             r7 = r5.i18n;
  1437438:                             r6 = r7.t;
  1437439:                             r1 = 'logger.cameraControlsSmall';
  1437440:                             r1 = r6.bind(r7)(r1);
  1437441:                             _fun30338_ip = 95; continue _fun30338;
  1437442: case 76:
  1437443:                             r7 = r5.i18n;
  1437444:                             r6 = r7.t;
  1437445:                             r5 = 'logger.cameraControlsLarge';
  1437446:                             r1 = r6.bind(r7)(r5);
  1437447: case 95:
  1437448:                             r1 = r3.bind(r4)(r2, r1);
  1437449:                             r0 = undefined;
  1437450:                             return r0;
  1437451:                         }
  1437452:                     };
  1437453:                     r6[1] = r9;
  1437454:                     r0 = undefined;
  1437455:                     r6 = r8.bind(r0)(r7, r6);
  1437456:                     r5[3] = r6;
  1437457:                     r2[1] = r5;
  1437458:                     r2 = r4.bind(r0)(r3, r2);
  1437459:                     return r2;
  1437460:                 }
  1437461:             };
  1437462:             var _closure0_slot95 = r5;
  1437463:             r5 = function(a0) { // Original name: CameraControlButton, environment: r6
  1437464:                 r1 = a0;
  1437465:                 r8 = r1.name;
  1437466:                 r6 = r1.onPress;
  1437467:                 r5 = _closure0_slot64;
  1437468:                 r3 = r5.jsx;
  1437469:                 r1 = _closure0_slot13;
  1437470:                 r2 = r1.TouchableOpacity;
  1437471:                 r1 = {'onPress': null, 'style': null, 'children': null};
  1437472:                 r1[0] = r6;
  1437473:                 r6 = {'marginRight': 8, 'backgroundColor': null, 'padding': 5, 'borderRadius': 5};
  1437474:                 r7 = _closure0_slot33;
  1437475:                 r9 = r7.default;
  1437476:                 r9 = r9.lightgrey5;
  1437477:                 r6[1] = r9;
  1437478:                 r1[1] = r6;
  1437479:                 r6 = r5.jsx;
  1437480:                 r4 = _closure0_slot1;
  1437481:                 r5 = r4.default;
  1437482:                 r4 = {'name': null, 'size': 20, 'color': null};
  1437483:                 r4[0] = r8;
  1437484:                 r7 = r7.default;
  1437485:                 r7 = r7.grey3;
  1437486:                 r4[2] = r7;
  1437487:                 r0 = undefined;
  1437488:                 r4 = r6.bind(r0)(r5, r4);
  1437489:                 r1[2] = r4;
  1437490:                 r1 = r3.bind(r0)(r2, r1);
  1437491:                 return r1;
  1437492:             };
  1437493:             var _closure0_slot96 = r5;
  1437494:             r5 = function(a0, a1) { // Original name: endRecording, environment: r6
  1437495:                 _fun21594: for(var _fun21594_ip = 0; ; ) switch(_fun21594_ip) {
  1437496: case 0:
  1437497:                     r1 = a1;
  1437498:                     var _closure1_slot0 = r1;
  1437499:                     r2 = a0;
  1437500:                     if(r2) { _fun21594_ip = 30; continue _fun21594 }
  1437501: case 19:
  1437502:                     r0 = undefined;
  1437503:                     r1 = r1.bind(r0)();
  1437504:                     _fun21594_ip = 175; continue _fun21594;
  1437505: case 30:
  1437506:                     r2 = _closure0_slot13;
  1437507:                     r5 = r2.Alert;
  1437508:                     r4 = r5.alert;
  1437509:                     r8 = _closure0_slot29;
  1437510:                     r3 = r8.i18n;
  1437511:                     r2 = r3.t;
  1437512:                     r1 = 'logger.endRecording';
  1437513:                     r3 = r2.bind(r3)(r1);
  1437514:                     r6 = r8.i18n;
  1437515:                     r2 = r6.t;
  1437516:                     r1 = 'logger.endRecordingConfirm';
  1437517:                     r2 = r2.bind(r6)(r1);
  1437518:                     r6 = {'text': null, 'style': 'cancel'};
  1437519:                     r10 = r8.i18n;
  1437520:                     r9 = r10.t;
  1437521:                     r1 = 'logger.continueRecording';
  1437522:                     r1 = r9.bind(r10)(r1);
  1437523:                     r6[0] = r1;
  1437524:                     r1 = new Array(2);
  1437525:                     r1[0] = r6;
  1437526:                     r6 = {'text': null, 'onPress': null};
  1437527:                     r10 = r8.i18n;
  1437528:                     r9 = r10.t;
  1437529:                     r8 = 'logger.endNow';
  1437530:                     r8 = r9.bind(r10)(r8);
  1437531:                     r6[0] = r8;
  1437532:                     r7 = async function() { // Original name: onPress, environment: r7
  1437533:                         r0 = undefined;
  1437534:                         r1 = undefined;
  1437535:                         r1 = arguments;
  1437536:                         r4 = r1;
  1437537:                         r3 = makeAsyncIterator;
  1437538:                         r2 = function* () { // Original name: ?anon_0_onPress, environment: r1
  1437539:                             r0 = 0;
  1437540:                             var _closure2_slot0 = r0;
  1437541:                             r1 = function* () { // Original name: ?anon_0_onPress, environment: r1
  1437542:                                 _fun38081: for(var _fun38081_ip = 0; ; ) switch(_fun38081_ip) {
  1437543: case 0:
  1437544:                                     r0 = _closure2_slot0;
  1437545:                                     r2 = r0;
  1437546:                                     r4 = 2;
  1437547:                                     if(!(r0 !== r4)) { _fun38081_ip = 112; continue _fun38081 }
  1437548: case 17:
  1437549:                                     r0 = r2;
  1437550:                                     r3 = 3;
  1437551:                                     if(!(r0 !== r3)) { _fun38081_ip = 73; continue _fun38081 }
  1437552: case 27: // try_start_0
  1437553:                                     r2 = r4;
  1437554:                                     _closure2_slot0 = r4;
  1437555:                                     r5 = _closure1_slot0;
  1437556:                                     r0 = undefined;
  1437557:                                     r0 = r5.bind(r0)();
  1437558:                                     r2 = r3;
  1437559:                                     _closure2_slot0 = r3;
  1437560: case 54: // try_end0
  1437561:                                     r0 = {'value': undefined, 'done': true};
  1437562:                                     return r0;
  1437563: case 62: // catch_target0
  1437564:                                     CatchBlockStart(arg_register=0);
  1437565:                                     r2 = r3;
  1437566:                                     _closure2_slot0 = r3;
  1437567:                                     throw r0;
  1437568: case 73:
  1437569:                                     r0 = arguments[1];
  1437570:                                     r3 = arguments[0];
  1437571:                                     r5 = 1;
  1437572:                                     if(!(r3 !== r5)) { _fun38081_ip = 110; continue _fun38081 }
  1437573: case 86:
  1437574:                                     if(!(r3 !== r4)) { _fun38081_ip = 98; continue _fun38081 }
  1437575: case 90:
  1437576:                                     r3 = {'value': undefined, 'done': true};
  1437577:                                     return r3;
  1437578: case 98:
  1437579:                                     r3 = {'value': null, 'done': true};
  1437580:                                     r3[0] = r0;
  1437581:                                     return r3;
  1437582: case 110:
  1437583:                                     throw r0;
  1437584: case 112:
  1437585:                                     r0 = 3;
  1437586:                                     r2 = r0;
  1437587:                                     _closure2_slot0 = r0;
  1437588:                                     r6 = 'Generator functions may not be called on executing generators';
  1437589:                                     r0 = throwTypeError(r7);
  1437590:                                 }
  1437591:                             };
  1437592:                             return r1;
  1437593:                         };
  1437594:                         r1 = this;
  1437595:                         r1 = r3.bind(r0)(r2, r1, r4);
  1437596:                         return r1;
  1437597:                     };
  1437598:                     r6[1] = r7;
  1437599:                     r1[1] = r6;
  1437600:                     r1 = r4.bind(r5)(r3, r2, r1);
  1437601: case 175:
  1437602:                     r0 = undefined;
  1437603:                     return r0;
  1437604:                 }
  1437605:             };
  1437606:             var _closure0_slot97 = r5;
  1437607:             r5 = function(a0, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20, a21, a22) { // Original name: gotData, environment: r6
  1437608:                 _fun21595: for(var _fun21595_ip = 0; ; ) switch(_fun21595_ip) {
  1437609: case 0:
  1437610:                     r26 = a0;
  1437611:                     var _closure1_slot0 = r26;
  1437612:                     r25 = a1;
  1437613:                     var _closure1_slot1 = r25;
  1437614:                     r1 = a5;
  1437615:                     var _closure1_slot2 = r1;
  1437616:                     r1 = a6;
  1437617:                     var _closure1_slot3 = r1;
  1437618:                     r1 = a7;
  1437619:                     var _closure1_slot4 = r1;
  1437620:                     r4 = a9;
  1437621:                     var _closure1_slot5 = r4;
  1437622:                     r17 = a11;
  1437623:                     r2 = a12;
  1437624:                     var _closure1_slot6 = r2;
  1437625:                     r3 = a13;
  1437626:                     r2 = a19;
  1437627:                     var _closure1_slot7 = r2;
  1437628:                     r2 = a21;
  1437629:                     var _closure1_slot8 = r2;
  1437630:                     r2 = a22;
  1437631:                     var _closure1_slot9 = r2;
  1437632:                     r6 = undefined;
  1437633:                     r21 = undefined;
  1437634:                     r20 = undefined;
  1437635:                     r19 = undefined;
  1437636:                     r14 = undefined;
  1437637:                     r13 = undefined;
  1437638:                     r12 = undefined;
  1437639:                     r11 = undefined;
  1437640:                     r10 = undefined;
  1437641:                     r9 = undefined;
  1437642:                     r8 = undefined;
  1437643:                     r7 = undefined;
  1437644:                     r2 = 'UTC';
  1437645:                     r2 = r3 === r2;
  1437646:                     var _closure1_slot10 = r2;
  1437647:                     r2 = 'Local';
  1437648:                     r2 = r3 === r2;
  1437649:                     var _closure1_slot11 = r2;
  1437650:                     r3 = _closure0_slot112;
  1437651:                     r2 = a4;
  1437652:                     r2 = r3.bind(r6)(r2);
  1437653:                     var _closure1_slot12 = r2;
  1437654:                     r2 = _closure0_slot111;
  1437655:                     r2 = r2.bind(r6)();
  1437656:                     var _closure1_slot13 = r2;
  1437657:                     r5 = _closure0_slot115;
  1437658:                     r2 = 0;
  1437659:                     r3 = a3;
  1437660:                     r3 = r5.bind(r2)(r3);
  1437661:                     var _closure1_slot14 = r3;
  1437662:                     r3 = _closure0_slot59;
  1437663:                     r5 = r3.resetRuleState;
  1437664:                     r5 = r5.bind(r6)();
  1437665:                     if(!r4) { _fun21595_ip = 320; continue _fun21595 }
  1437666: case 196:
  1437667:                     r35 = a8;
  1437668:                     r34 = a10;
  1437669:                     r32 = a14;
  1437670:                     r31 = a15;
  1437671:                     r18 = r3.rulesEngine;
  1437672:                     r28 = function(a0) { // Environment: r0
  1437673:                         _fun30342: for(var _fun30342_ip = 0; ; ) switch(_fun30342_ip) {
  1437674: case 0:
  1437675:                             r4 = _closure1_slot9;
  1437676:                             r0 = null;
  1437677:                             r0 = r4 == r0;
  1437678:                             r1 = undefined;
  1437679:                             if(r0) { _fun30342_ip = 32; continue _fun30342 }
  1437680: case 18:
  1437681:                             r3 = a0;
  1437682:                             r2 = r4.pushNotification;
  1437683:                             r1 = r2.bind(r4)(r3);
  1437684: case 32:
  1437685:                             return r1;
  1437686:                         }
  1437687:                     };
  1437688:                     r29 = function(a0) { // Environment: r15
  1437689:                         _fun30341: for(var _fun30341_ip = 0; ; ) switch(_fun30341_ip) {
  1437690: case 0:
  1437691:                             r3 = a0;
  1437692:                             r2 = _closure0_slot68;
  1437693:                             r4 = r2.offsetNs;
  1437694:                             r0 = null;
  1437695:                             r1 = r3;
  1437696:                             if(!(r4 !== r0)) { _fun30341_ip = 35; continue _fun30341 }
  1437697: case 25:
  1437698:                             r2 = r2.offsetNs;
  1437699:                             r1 = r3 - r2;
  1437700: case 35:
  1437701:                             return r1;
  1437702:                         }
  1437703:                     };
  1437704:                     r30 = function() { // Environment: r15
  1437705:                         _fun30340: for(var _fun30340_ip = 0; ; ) switch(_fun30340_ip) {
  1437706: case 0:
  1437707:                             r2 = global;
  1437708:                             r2 = r2.Date;
  1437709:                             r3 = Object.create(r2.prototype);
  1437710:                             r6 = r3;
  1437711:                             r2 = new r7[r2](r6);
  1437712:                             r3 = r2 instanceof Object ? r2 : r3;
  1437713:                             r2 = r3.getTime;
  1437714:                             r3 = r2.bind(r3)();
  1437715:                             r4 = _closure0_slot68;
  1437716:                             r5 = r4.offsetNs;
  1437717:                             r1 = null;
  1437718:                             r2 = r3;
  1437719:                             if(!(r5 !== r1)) { _fun30340_ip = 75; continue _fun30340 }
  1437720: case 55:
  1437721:                             r4 = r4.offsetNs;
  1437722:                             r0 = 1000000;
  1437723:                             r0 = r4 / r0;
  1437724:                             r2 = r3 + r0;
  1437725: case 75:
  1437726:                             r0 = 1000000;
  1437727:                             r0 = r2 * r0;
  1437728:                             return r0;
  1437729:                         }
  1437730:                     };
  1437731:                     r36 = undefined;
  1437732:                     r33 = r17;
  1437733:                     r3 = r37[r18](r36, r35, r34, r33, r32, r31, r30, r29, r28);
  1437734:                     r22 = r3;
  1437735:                     r4 = r22[Symbol.iterator];
  1437736:                     r22 = r4().next;
  1437737:                     r3 = r22;
  1437738:                     r18 = r3().value;
  1437739:                     r3 = r4;
  1437740:                     r5 = r3 === r6;
  1437741:                     r3 = undefined;
  1437742:                     if(r5) { _fun21595_ip = 266; continue _fun21595 }
  1437743: case 263:
  1437744:                     r3 = r18;
  1437745: case 266:
  1437746:                     r18 = undefined;
  1437747:                     if(r5) { _fun21595_ip = 296; continue _fun21595 }
  1437748: case 271:
  1437749:                     r23 = r22().value;
  1437750:                     r22 = r4;
  1437751:                     r22 = r22 === r6;
  1437752:                     r18 = undefined;
  1437753:                     r5 = r22;
  1437754:                     if(r22) { _fun21595_ip = 296; continue _fun21595 }
  1437755: case 290:
  1437756:                     r18 = r23;
  1437757:                     r5 = r22;
  1437758: case 296:
  1437759:                     if(r5) { _fun21595_ip = 302; continue _fun21595 }
  1437760: case 299:
  1437761:                     r4.return();
  1437762: case 302:
  1437763:                     r5 = _closure0_slot132;
  1437764:                     r4 = r5.push;
  1437765:                     r4 = r4.bind(r5)(r18);
  1437766:                     var _closure1_slot15 = r3;
  1437767: case 320:
  1437768:                     r3 = a20;
  1437769:                     r5 = null;
  1437770:                     r4 = r3 == r5;
  1437771:                     r24 = undefined;
  1437772:                     if(r4) { _fun21595_ip = 340; continue _fun21595 }
  1437773: case 334:
  1437774:                     r24 = r3.userId;
  1437775: case 340:
  1437776:                     r4 = a17;
  1437777:                     r3 = _closure0_slot38;
  1437778:                     r18 = r3.getPushInterruptions;
  1437779:                     r18 = r18.bind(r6)(r4);
  1437780:                     r18 = r18.notify;
  1437781:                     if(!r18) { _fun21595_ip = 370; continue _fun21595 }
  1437782: case 367:
  1437783:                     r18 = r17;
  1437784: case 370:
  1437785:                     r23 = a2;
  1437786:                     r17 = a18;
  1437787:                     var _closure1_slot16 = r18;
  1437788:                     r27 = _closure0_slot132;
  1437789:                     r22 = r27.push;
  1437790:                     r18 = function() { // Environment: r0
  1437791:                         r0 = false;
  1437792:                         _closure1_slot16 = r0;
  1437793:                         r0 = undefined;
  1437794:                         return r0;
  1437795:                     };
  1437796:                     r18 = r22.bind(r27)(r18);
  1437797:                     r22 = function() { // Original name: canNotifyInterruptions, environment: r0
  1437798:                         r0 = _closure1_slot16;
  1437799:                         return r0;
  1437800:                     };
  1437801:                     r18 = _closure0_slot125;
  1437802:                     r36 = 0;
  1437803:                     r35 = r26;
  1437804:                     r34 = r23;
  1437805:                     r33 = r24;
  1437806:                     r32 = r22;
  1437807:                     r18 = r37[r18](r36, r35, r34, r33, r32);
  1437808:                     var _closure1_slot17 = r18;
  1437809:                     r18 = _closure0_slot130;
  1437810:                     r35 = r25;
  1437811:                     r34 = r23;
  1437812:                     r33 = r24;
  1437813:                     r32 = r22;
  1437814:                     r18 = r37[r18](r36, r35, r34, r33, r32);
  1437815:                     var _closure1_slot18 = r18;
  1437816:                     r3 = r3.getStream;
  1437817:                     r3 = r3.bind(r6)(r4);
  1437818:                     var _closure1_slot19 = r3;
  1437819:                     r1 = r1.length;
  1437820:                     r1 = r1 > r2;
  1437821:                     var _closure1_slot20 = r1;
  1437822:                     _closure0_slot74 = r5;
  1437823:                     _closure0_slot75 = r5;
  1437824:                     r1 = false;
  1437825:                     _closure0_slot76 = r1;
  1437826:                     r1 = global;
  1437827:                     r2 = r1.Set;
  1437828:                     r3 = Object.create(r2.prototype);
  1437829:                     r36 = r3;
  1437830:                     r2 = new r37[r2](r36);
  1437831:                     r18 = r2 instanceof Object ? r2 : r3;
  1437832:                     var _closure1_slot21 = r18;
  1437833:                     r3 = r1.Object;
  1437834:                     r2 = r3.entries;
  1437835:                     r22 = r2.bind(r3)(r17);
  1437836:                     r2 = r22;
  1437837:                     r3 = r2[Symbol.iterator];
  1437838:                     r2 = r3().next;
  1437839: case 545:
  1437840:                     r22 = r2;
  1437841:                     r24 = r22().value;
  1437842:                     r22 = r3;
  1437843:                     if(!(r22 !== r6)) { _fun21595_ip = 712; continue _fun21595 }
  1437844: case 562: // try_start_2
  1437845:                     r23 = r24;
  1437846:                     r22 = r23[Symbol.iterator];
  1437847:                     r23 = r22().next;
  1437848:                     r25 = r23().value;
  1437849:                     r23 = r22;
  1437850:                     r23 = r23 === r6;
  1437851:                     r24 = undefined;
  1437852:                     if(r23) { _fun21595_ip = 587; continue _fun21595 }
  1437853: case 584:
  1437854:                     r24 = r25;
  1437855: case 587:
  1437856:                     r21 = r24;
  1437857:                     if(r23) { _fun21595_ip = 596; continue _fun21595 }
  1437858: case 593:
  1437859:                     r22.return();
  1437860: case 596:
  1437861:                     r22 = _closure0_slot30;
  1437862:                     r16 = r22;
  1437863:                     r23 = r22.FUSION_CATEGORIES;
  1437864:                     r22 = r21;
  1437865:                     r22 = r23[r22];
  1437866:                     r20 = r22;
  1437867:                     if(!r22) { _fun21595_ip = 700; continue _fun21595 }
  1437868: case 622:
  1437869:                     r22 = r20;
  1437870:                     r24 = r22.outputs;
  1437871:                     r22 = r24;
  1437872:                     r23 = r22[Symbol.iterator];
  1437873:                     r22 = r23().next;
  1437874: case 637:
  1437875:                     r24 = r22;
  1437876:                     r24 = r24().value;
  1437877:                     r25 = r23;
  1437878:                     if(!(r25 !== r6)) { _fun21595_ip = 700; continue _fun21595 }
  1437879: case 651: // try_start_0
  1437880:                     r19 = r24;
  1437881:                     r24 = r24.replaces;
  1437882:                     if(!r24) { _fun21595_ip = 691; continue _fun21595 }
  1437883: case 663:
  1437884:                     r25 = r18.add;
  1437885:                     r24 = r19;
  1437886:                     r26 = r24.replaces;
  1437887:                     r24 = r26.toLowerCase;
  1437888:                     r24 = r24.bind(r26)();
  1437889:                     r24 = r25.bind(r18)(r24);
  1437890: case 691:
  1437891:                     _fun21595_ip = 637; continue _fun21595;
  1437892: case 693: // try_end0 // catch_target0
  1437893:                     CatchBlockStart(arg_register=22);
  1437894:                     r23.return();
  1437895:                     throw r22;
  1437896: case 700:
  1437897:                     _fun21595_ip = 545; continue _fun21595;
  1437898: case 705: // try_end2 // catch_target2
  1437899:                     CatchBlockStart(arg_register=2);
  1437900:                     r3.return();
  1437901:                     throw r2;
  1437902: case 712:
  1437903:                     r3 = new Array(0);
  1437904:                     var _closure1_slot22 = r3;
  1437905:                     r2 = r1.Object;
  1437906:                     r1 = r2.entries;
  1437907:                     r17 = r1.bind(r2)(r17);
  1437908:                     r1 = r17;
  1437909:                     r2 = r1[Symbol.iterator];
  1437910:                     r1 = r2().next;
  1437911: case 742:
  1437912:                     r17 = r1;
  1437913:                     r18 = r17().value;
  1437914:                     r17 = r2;
  1437915:                     if(!(r17 !== r6)) { _fun21595_ip = 1090; continue _fun21595 }
  1437916: case 759: // try_start_3
  1437917:                     r20 = r18;
  1437918:                     r17 = r20[Symbol.iterator];
  1437919:                     r20 = r17().next;
  1437920:                     r18 = r20;
  1437921:                     r21 = r18().value;
  1437922:                     r18 = r17;
  1437923:                     r18 = r18 === r6;
  1437924:                     r19 = undefined;
  1437925:                     if(r18) { _fun21595_ip = 787; continue _fun21595 }
  1437926: case 784:
  1437927:                     r19 = r21;
  1437928: case 787:
  1437929:                     r14 = r19;
  1437930:                     r19 = undefined;
  1437931:                     if(r18) { _fun21595_ip = 820; continue _fun21595 }
  1437932: case 795:
  1437933:                     r21 = r20().value;
  1437934:                     r20 = r17;
  1437935:                     r20 = r20 === r6;
  1437936:                     r19 = undefined;
  1437937:                     r18 = r20;
  1437938:                     if(r20) { _fun21595_ip = 820; continue _fun21595 }
  1437939: case 814:
  1437940:                     r19 = r21;
  1437941:                     r18 = r20;
  1437942: case 820:
  1437943:                     r13 = r19;
  1437944:                     if(r18) { _fun21595_ip = 829; continue _fun21595 }
  1437945: case 826:
  1437946:                     r17.return();
  1437947: case 829:
  1437948:                     r17 = _closure0_slot30;
  1437949:                     r16 = r17;
  1437950:                     r18 = r17.FUSION_FILTERS;
  1437951:                     r17 = r13;
  1437952:                     r17 = r18[r17];
  1437953:                     r12 = r17;
  1437954:                     if(r17) { _fun21595_ip = 857; continue _fun21595 }
  1437955: case 855:
  1437956:                     _fun21595_ip = 742; continue _fun21595;
  1437957: case 857:
  1437958:                     r17 = r16;
  1437959:                     r18 = r17.FUSION_CATEGORIES;
  1437960:                     r17 = r14;
  1437961:                     r17 = r18[r17];
  1437962:                     r11 = r17;
  1437963:                     if(r17) { _fun21595_ip = 884; continue _fun21595 }
  1437964: case 879:
  1437965:                     _fun21595_ip = 742; continue _fun21595;
  1437966: case 884:
  1437967:                     r10 = {};
  1437968:                     r18 = r4 == r5;
  1437969:                     r17 = undefined;
  1437970:                     if(r18) { _fun21595_ip = 907; continue _fun21595 }
  1437971: case 895:
  1437972:                     r18 = r11;
  1437973:                     r18 = r18.key;
  1437974:                     r17 = r4[r18];
  1437975: case 907:
  1437976:                     r9 = r17;
  1437977:                     r17 = r12;
  1437978:                     r19 = r17.params;
  1437979:                     r17 = r19;
  1437980:                     r18 = r17[Symbol.iterator];
  1437981:                     r17 = r18().next;
  1437982: case 924:
  1437983:                     r19 = r17;
  1437984:                     r19 = r19().value;
  1437985:                     r20 = r18;
  1437986:                     if(!(r20 !== r6)) { _fun21595_ip = 1000; continue _fun21595 }
  1437987: case 938: // try_start_1
  1437988:                     r8 = r19;
  1437989:                     r21 = r10;
  1437990:                     r20 = r19.key;
  1437991:                     r23 = r9;
  1437992:                     r22 = r23 == r5;
  1437993:                     r19 = undefined;
  1437994:                     if(r22) { _fun21595_ip = 974; continue _fun21595 }
  1437995: case 961:
  1437996:                     r22 = r8;
  1437997:                     r22 = r22.stateKey;
  1437998:                     r19 = r23[r22];
  1437999: case 974:
  1438000:                     if(!(r19 == r5)) { _fun21595_ip = 987; continue _fun21595 }
  1438001: case 978:
  1438002:                     r22 = r8;
  1438003:                     r19 = r22.defaultValue;
  1438004: case 987:
  1438005:                     r21[r20] = r19;
  1438006:                     _fun21595_ip = 924; continue _fun21595;
  1438007: case 993: // try_end1 // catch_target1
  1438008:                     CatchBlockStart(arg_register=17);
  1438009:                     r18.return();
  1438010:                     throw r17;
  1438011: case 1000:
  1438012:                     r17 = r12;
  1438013:                     r19 = r17.createFilter;
  1438014:                     r18 = r10;
  1438015:                     r7 = r19.bind(r17)(r18);
  1438016:                     r20 = r17.createProcessor;
  1438017:                     if(!(r20 == r5)) { _fun21595_ip = 1036; continue _fun21595 }
  1438018: case 1027:
  1438019:                     r17 = r11;
  1438020:                     r20 = r17.createProcessor;
  1438021: case 1036:
  1438022:                     r18 = r3.push;
  1438023:                     r17 = {'categoryKey': null, 'category': null, 'processor': null};
  1438024:                     r19 = r14;
  1438025:                     r17[0] = r19;
  1438026:                     r19 = r11;
  1438027:                     r17[1] = r19;
  1438028:                     r19 = r7;
  1438029:                     r19 = r20.bind(r6)(r19);
  1438030:                     r17[2] = r19;
  1438031:                     r17 = r18.bind(r3)(r17);
  1438032:                     _fun21595_ip = 742; continue _fun21595;
  1438033: case 1083: // try_end3 // catch_target3
  1438034:                     CatchBlockStart(arg_register=1);
  1438035:                     r2.return();
  1438036:                     throw r1;
  1438037: case 1090:
  1438038:                     r1 = {};
  1438039:                     var _closure1_slot23 = r1;
  1438040:                     r0 = function(a0) { // Environment: r0
  1438041:                         _fun30345: for(var _fun30345_ip = 0; ; ) switch(_fun30345_ip) {
  1438042: case 0:
  1438043:                             r0 = a0;
  1438044:                             r5 = undefined;
  1438045:                             r18 = undefined;
  1438046:                             r17 = undefined;
  1438047:                             r16 = undefined;
  1438048:                             r15 = undefined;
  1438049:                             r14 = undefined;
  1438050:                             r13 = undefined;
  1438051:                             r11 = undefined;
  1438052:                             r10 = undefined;
  1438053:                             r3 = r0.name;
  1438054:                             r2 = r3.startsWith;
  1438055:                             r12 = 'system';
  1438056:                             r2 = r2.bind(r3)(r12);
  1438057:                             if(r2) { _fun30345_ip = 1840; continue _fun30345 }
  1438058: case 49:
  1438059:                             r3 = _closure0_slot68;
  1438060:                             r4 = r3.offsetNs;
  1438061:                             r2 = null;
  1438062:                             if(!(r4 !== r2)) { _fun30345_ip = 87; continue _fun30345 }
  1438063: case 65:
  1438064:                             r4 = r0.time;
  1438065:                             r3 = r3.offsetNs;
  1438066:                             r3 = r4 + r3;
  1438067:                             r0['time'] = r3;
  1438068: case 87:
  1438069:                             r6 = r0.name;
  1438070:                             r4 = 'camera';
  1438071:                             if(!(r6 !== r4)) { _fun30345_ip = 1763; continue _fun30345 }
  1438072: case 106:
  1438073:                             r4 = _closure0_slot136;
  1438074:                             if(!(r4 == r2)) { _fun30345_ip = 432; continue _fun30345 }
  1438075: case 117:
  1438076:                             r6 = r0.name;
  1438077:                             r4 = 'location';
  1438078:                             if(!(r6 === r4)) { _fun30345_ip = 432; continue _fun30345 }
  1438079: case 133:
  1438080:                             r4 = r0.values;
  1438081:                             r4 = r4.latitude;
  1438082:                             if(!(r4 != r2)) { _fun30345_ip = 432; continue _fun30345 }
  1438083: case 151:
  1438084:                             r4 = r0.values;
  1438085:                             r4 = r4.longitude;
  1438086:                             if(!(r4 != r2)) { _fun30345_ip = 432; continue _fun30345 }
  1438087: case 169:
  1438088:                             r4 = global;
  1438089:                             r7 = r4.isNaN;
  1438090:                             r6 = r0.values;
  1438091:                             r6 = r6.latitude;
  1438092:                             r6 = r7.bind(r5)(r6);
  1438093:                             if(r6) { _fun30345_ip = 432; continue _fun30345 }
  1438094: case 199:
  1438095:                             r6 = r4.isNaN;
  1438096:                             r4 = r0.values;
  1438097:                             r4 = r4.longitude;
  1438098:                             r4 = r6.bind(r5)(r4);
  1438099:                             if(r4) { _fun30345_ip = 432; continue _fun30345 }
  1438100: case 227:
  1438101:                             r4 = {'latitude': null, 'longitude': null};
  1438102:                             r6 = r0.values;
  1438103:                             r6 = r6.latitude;
  1438104:                             r4[0] = r6;
  1438105:                             r6 = r0.values;
  1438106:                             r6 = r6.longitude;
  1438107:                             r4[1] = r6;
  1438108:                             _closure0_slot136 = r4;
  1438109:                             r4 = _closure1_slot20;
  1438110:                             if(!r4) { _fun30345_ip = 317; continue _fun30345 }
  1438111: case 274:
  1438112:                             r19 = _closure0_slot102;
  1438113:                             r4 = r0.values;
  1438114:                             r9 = r4.latitude;
  1438115:                             r4 = r0.values;
  1438116:                             r7 = r4.longitude;
  1438117:                             r6 = _closure1_slot4;
  1438118:                             r4 = 0;
  1438119:                             r4 = r19.bind(r4)(r9, r7, r6);
  1438120:                             _closure0_slot133 = r4;
  1438121: case 317:
  1438122:                             r4 = _closure0_slot133;
  1438123:                             if(!(r4 == r2)) { _fun30345_ip = 432; continue _fun30345 }
  1438124: case 325:
  1438125:                             r4 = _closure1_slot2;
  1438126:                             if(!r4) { _fun30345_ip = 432; continue _fun30345 }
  1438127: case 332:
  1438128:                             r6 = _closure0_slot57;
  1438129:                             r7 = r6.locationPriorityTemplates;
  1438130:                             r6 = _closure1_slot3;
  1438131:                             r6 = r7[r6];
  1438132:                             r6 = r6.value;
  1438133:                             var _closure1_slot0 = r6;
  1438134:                             r9 = _closure0_slot10;
  1438135:                             r7 = r9.reverseGeocodeAsync;
  1438136:                             r6 = {'latitude': null, 'longitude': null};
  1438137:                             r19 = r0.values;
  1438138:                             r19 = r19.latitude;
  1438139:                             r6[0] = r19;
  1438140:                             r19 = r0.values;
  1438141:                             r19 = r19.longitude;
  1438142:                             r6[1] = r19;
  1438143:                             r7 = r7.bind(r9)(r6);
  1438144:                             r6 = r7.then;
  1438145:                             r4 = function(a0) { // Environment: r4
  1438146:                                 _fun35896: for(var _fun35896_ip = 0; ; ) switch(_fun35896_ip) {
  1438147: case 0:
  1438148:                                     r9 = a0;
  1438149:                                     r6 = r9.length;
  1438150:                                     r3 = 0;
  1438151:                                     if(!(r6 > r3)) { _fun35896_ip = 141; continue _fun35896 }
  1438152: case 17:
  1438153:                                     r6 = _closure1_slot0;
  1438154:                                     r6 = r6.length;
  1438155:                                     r5 = r3 < r6;
  1438156:                                     r2 = 1;
  1438157:                                     r4 = null;
  1438158:                                     r0 = 0;
  1438159:                                     if(!r5) { _fun35896_ip = 141; continue _fun35896 }
  1438160: case 46:
  1438161:                                     r11 = r9[r0];
  1438162:                                     r6 = _closure1_slot0;
  1438163:                                     r10 = r6[r0];
  1438164:                                     r10 = r11[r10];
  1438165:                                     r1 = r0;
  1438166:                                     if(!(r10 != r4)) { _fun35896_ip = 128; continue _fun35896 }
  1438167: case 69:
  1438168:                                     r12 = _closure0_slot98;
  1438169:                                     r11 = r12.includes;
  1438170:                                     r11 = r11.bind(r12)(r10);
  1438171:                                     if(r11) { _fun35896_ip = 128; continue _fun35896 }
  1438172: case 86:
  1438173:                                     r12 = r10.match;
  1438174:                                     r11 = /^\d+$/;
  1438175:                                     r11 = r12.bind(r10)(r11);
  1438176:                                     if(r11) { _fun35896_ip = 128; continue _fun35896 }
  1438177: case 113:
  1438178:                                     r11 = r10.length;
  1438179:                                     if(!(r11 > r3)) { _fun35896_ip = 128; continue _fun35896 }
  1438180: case 122:
  1438181:                                     _closure0_slot133 = r10;
  1438182:                                     _fun35896_ip = 141; continue _fun35896;
  1438183: case 128:
  1438184:                                     r0 = r1 + r2;
  1438185:                                     r6 = r6.length;
  1438186:                                     if(r0 < r6) { _fun35896_ip = 46; continue _fun35896 }
  1438187: case 141:
  1438188:                                     r4 = undefined;
  1438189:                                     return r4;
  1438190:                                 }
  1438191:                             };
  1438192:                             r4 = r6.bind(r7)(r4);
  1438193: case 432:
  1438194:                             r4 = _closure1_slot13;
  1438195:                             r6 = r4.bind(r5)(r0);
  1438196:                             r4 = _closure1_slot14;
  1438197:                             r6 = r4.bind(r5)(r6);
  1438198:                             r4 = _closure1_slot12;
  1438199:                             r4 = r4.bind(r5)(r6);
  1438200:                             r6 = _closure1_slot22;
  1438201:                             r7 = r6;
  1438202:                             r9 = r7[Symbol.iterator];
  1438203:                             r7 = r9().next;
  1438204:                             r6 = global;
  1438205: case 471:
  1438206:                             r19 = r7;
  1438207:                             r19 = r19().value;
  1438208:                             r20 = r9;
  1438209:                             if(!(r20 !== r5)) { _fun30345_ip = 991; continue _fun30345 }
  1438210: case 488: // try_start_3
  1438211:                             r20 = r19.categoryKey;
  1438212:                             r18 = r19.category;
  1438213:                             r20 = r19.processor;
  1438214:                             r19 = r20.onData;
  1438215:                             r19 = r19.bind(r20)(r4);
  1438216:                             r17 = r19;
  1438217:                             if(!r19) { _fun30345_ip = 979; continue _fun30345 }
  1438218: case 526:
  1438219:                             r19 = r18;
  1438220:                             r21 = r19.outputs;
  1438221:                             r19 = r21;
  1438222:                             r20 = r19[Symbol.iterator];
  1438223:                             r19 = r20().next;
  1438224: case 541:
  1438225:                             r21 = r19;
  1438226:                             r21 = r21().value;
  1438227:                             r22 = r20;
  1438228:                             if(!(r22 !== r5)) { _fun30345_ip = 979; continue _fun30345 }
  1438229: case 558: // try_start_2
  1438230:                             r16 = r21;
  1438231:                             r21 = r21.appends;
  1438232:                             if(r21) { _fun30345_ip = 785; continue _fun30345 }
  1438233: case 573:
  1438234:                             r13 = {};
  1438235:                             r23 = r6.Object;
  1438236:                             r22 = r23.entries;
  1438237:                             r21 = r16;
  1438238:                             r21 = r21.resultMapping;
  1438239:                             r23 = r22.bind(r23)(r21);
  1438240:                             r21 = r23;
  1438241:                             r22 = r21[Symbol.iterator];
  1438242:                             r21 = r22().next;
  1438243: case 606:
  1438244:                             r23 = r21;
  1438245:                             r24 = r23().value;
  1438246:                             r23 = r22;
  1438247:                             if(!(r23 !== r5)) { _fun30345_ip = 719; continue _fun30345 }
  1438248: case 620: // try_start_0
  1438249:                             r26 = r24;
  1438250:                             r23 = r26[Symbol.iterator];
  1438251:                             r26 = r23().next;
  1438252:                             r24 = r26;
  1438253:                             r27 = r24().value;
  1438254:                             r24 = r23;
  1438255:                             r24 = r24 === r5;
  1438256:                             r25 = undefined;
  1438257:                             if(r24) { _fun30345_ip = 648; continue _fun30345 }
  1438258: case 645:
  1438259:                             r25 = r27;
  1438260: case 648:
  1438261:                             r11 = r25;
  1438262:                             r25 = undefined;
  1438263:                             if(r24) { _fun30345_ip = 681; continue _fun30345 }
  1438264: case 656:
  1438265:                             r27 = r26().value;
  1438266:                             r26 = r23;
  1438267:                             r26 = r26 === r5;
  1438268:                             r25 = undefined;
  1438269:                             r24 = r26;
  1438270:                             if(r26) { _fun30345_ip = 681; continue _fun30345 }
  1438271: case 675:
  1438272:                             r25 = r27;
  1438273:                             r24 = r26;
  1438274: case 681:
  1438275:                             r10 = r25;
  1438276:                             if(r24) { _fun30345_ip = 690; continue _fun30345 }
  1438277: case 687:
  1438278:                             r23.return();
  1438279: case 690:
  1438280:                             r25 = r13;
  1438281:                             r24 = r11;
  1438282:                             r26 = r17;
  1438283:                             r23 = r10;
  1438284:                             r23 = r26[r23];
  1438285:                             r25[r24] = r23;
  1438286:                             _fun30345_ip = 606; continue _fun30345;
  1438287: case 712: // try_end0 // catch_target0
  1438288:                             CatchBlockStart(arg_register=21);
  1438289:                             r22.return();
  1438290:                             throw r21;
  1438291: case 719:
  1438292:                             r21 = r16;
  1438293:                             r21 = r21.transformResult;
  1438294:                             if(!r21) { _fun30345_ip = 748; continue _fun30345 }
  1438295: case 731:
  1438296:                             r23 = r16;
  1438297:                             r22 = r23.transformResult;
  1438298:                             r21 = r13;
  1438299:                             r21 = r22.bind(r23)(r21);
  1438300: case 748:
  1438301:                             r23 = _closure1_slot23;
  1438302:                             r8 = r23;
  1438303:                             r21 = r16;
  1438304:                             r22 = r21.replaces;
  1438305:                             r21 = r22.toLowerCase;
  1438306:                             r22 = r21.bind(r22)();
  1438307:                             r21 = r13;
  1438308:                             r23[r22] = r21;
  1438309:                             _fun30345_ip = 541; continue _fun30345;
  1438310: case 785:
  1438311:                             r22 = r4.name;
  1438312:                             r21 = r16;
  1438313:                             r23 = r21.appends;
  1438314:                             r21 = r23.toLowerCase;
  1438315:                             r21 = r21.bind(r23)();
  1438316:                             if(!(r22 === r21)) { _fun30345_ip = 967; continue _fun30345 }
  1438317: case 815:
  1438318:                             r23 = r6.Object;
  1438319:                             r22 = r23.entries;
  1438320:                             r21 = r16;
  1438321:                             r21 = r21.resultMapping;
  1438322:                             r23 = r22.bind(r23)(r21);
  1438323:                             r21 = r23;
  1438324:                             r22 = r21[Symbol.iterator];
  1438325:                             r21 = r22().next;
  1438326: case 846:
  1438327:                             r23 = r21;
  1438328:                             r24 = r23().value;
  1438329:                             r23 = r22;
  1438330:                             if(!(r23 !== r5)) { _fun30345_ip = 967; continue _fun30345 }
  1438331: case 860: // try_start_1
  1438332:                             r26 = r24;
  1438333:                             r23 = r26[Symbol.iterator];
  1438334:                             r26 = r23().next;
  1438335:                             r24 = r26;
  1438336:                             r27 = r24().value;
  1438337:                             r24 = r23;
  1438338:                             r24 = r24 === r5;
  1438339:                             r25 = undefined;
  1438340:                             if(r24) { _fun30345_ip = 888; continue _fun30345 }
  1438341: case 885:
  1438342:                             r25 = r27;
  1438343: case 888:
  1438344:                             r15 = r25;
  1438345:                             r25 = undefined;
  1438346:                             if(r24) { _fun30345_ip = 921; continue _fun30345 }
  1438347: case 896:
  1438348:                             r27 = r26().value;
  1438349:                             r26 = r23;
  1438350:                             r26 = r26 === r5;
  1438351:                             r25 = undefined;
  1438352:                             r24 = r26;
  1438353:                             if(r26) { _fun30345_ip = 921; continue _fun30345 }
  1438354: case 915:
  1438355:                             r25 = r27;
  1438356:                             r24 = r26;
  1438357: case 921:
  1438358:                             r14 = r25;
  1438359:                             if(r24) { _fun30345_ip = 930; continue _fun30345 }
  1438360: case 927:
  1438361:                             r23.return();
  1438362: case 930:
  1438363:                             r25 = r4.values;
  1438364:                             r24 = r15;
  1438365:                             r26 = r17;
  1438366:                             r23 = r14;
  1438367:                             r23 = r26[r23];
  1438368:                             if(!(r23 == r2)) { _fun30345_ip = 954; continue _fun30345 }
  1438369: case 952:
  1438370:                             r23 = null;
  1438371: case 954:
  1438372:                             r25[r24] = r23;
  1438373:                             _fun30345_ip = 846; continue _fun30345;
  1438374: case 960: // try_end1 // catch_target1
  1438375:                             CatchBlockStart(arg_register=21);
  1438376:                             r22.return();
  1438377:                             throw r21;
  1438378: case 967:
  1438379:                             _fun30345_ip = 541; continue _fun30345;
  1438380: case 972: // try_end2 // catch_target2
  1438381:                             CatchBlockStart(arg_register=19);
  1438382:                             r20.return();
  1438383:                             throw r19;
  1438384: case 979:
  1438385:                             _fun30345_ip = 471; continue _fun30345;
  1438386: case 984: // try_end3 // catch_target3
  1438387:                             CatchBlockStart(arg_register=7);
  1438388:                             r9.return();
  1438389:                             throw r7;
  1438390: case 991:
  1438391:                             r7 = _closure0_slot76;
  1438392:                             if(!r7) { _fun30345_ip = 1031; continue _fun30345 }
  1438393: case 998:
  1438394:                             r9 = r4.name;
  1438395:                             r7 = 'orientation';
  1438396:                             if(!(r9 === r7)) { _fun30345_ip = 1031; continue _fun30345 }
  1438397: case 1011:
  1438398:                             r10 = _closure0_slot78;
  1438399:                             r9 = r4.values;
  1438400:                             r7 = 0;
  1438401:                             r7 = r10.bind(r7)(r9);
  1438402:                             _closure0_slot75 = r7;
  1438403: case 1031:
  1438404:                             r10 = _closure1_slot21;
  1438405:                             r9 = r10.has;
  1438406:                             r7 = r4.name;
  1438407:                             r7 = r9.bind(r10)(r7);
  1438408:                             if(!r7) { _fun30345_ip = 1174; continue _fun30345 }
  1438409: case 1053:
  1438410:                             r9 = _closure1_slot23;
  1438411:                             r8 = r9;
  1438412:                             r7 = r4.name;
  1438413:                             r7 = r9[r7];
  1438414:                             if(r7) { _fun30345_ip = 1074; continue _fun30345 }
  1438415: case 1072:
  1438416:                             return r2;
  1438417: case 1074:
  1438418:                             r7 = _closure1_slot7;
  1438419:                             if(!r7) { _fun30345_ip = 1147; continue _fun30345 }
  1438420: case 1081:
  1438421:                             r10 = _closure0_slot15;
  1438422:                             r9 = r10.recordNewData;
  1438423:                             if(!(r9 != r2)) { _fun30345_ip = 1147; continue _fun30345 }
  1438424: case 1095:
  1438425:                             r7 = {'name': null, 'time': null, 'values': null};
  1438426:                             r11 = r4.name;
  1438427:                             r11 = r12 + r11;
  1438428:                             r7[0] = r11;
  1438429:                             r11 = r4.time;
  1438430:                             r7[1] = r11;
  1438431:                             r11 = {};
  1438432:                             r29 = r4.values;
  1438433:                             r30 = r11;
  1438434:                             r12 = copyDataProperties(r31, r30);
  1438435:                             r7[2] = r11;
  1438436:                             r7 = r9.bind(r10)(r7);
  1438437: case 1147:
  1438438:                             r7 = {};
  1438439:                             r9 = r8;
  1438440:                             r8 = r4.name;
  1438441:                             r29 = r9[r8];
  1438442:                             r30 = r7;
  1438443:                             r8 = copyDataProperties(r31, r30);
  1438444:                             r4['values'] = r7;
  1438445: case 1174:
  1438446:                             r7 = _closure0_slot76;
  1438447:                             if(!r7) { _fun30345_ip = 1292; continue _fun30345 }
  1438448: case 1181:
  1438449:                             r8 = r4.name;
  1438450:                             r7 = 'orientation';
  1438451:                             if(!(r8 === r7)) { _fun30345_ip = 1292; continue _fun30345 }
  1438452: case 1194:
  1438453:                             r9 = _closure0_slot78;
  1438454:                             r8 = r4.values;
  1438455:                             r7 = 0;
  1438456:                             r7 = r9.bind(r7)(r8);
  1438457:                             _closure0_slot74 = r7;
  1438458:                             r9 = _closure0_slot15;
  1438459:                             r8 = r9.recordNewData;
  1438460:                             if(!(r8 != r2)) { _fun30345_ip = 1286; continue _fun30345 }
  1438461: case 1228:
  1438462:                             r7 = {'name': 'annotation', 'time': null, 'values': null};
  1438463:                             r11 = r6.Date;
  1438464:                             r10 = r11.now;
  1438465:                             r11 = r10.bind(r11)();
  1438466:                             r10 = 1000000;
  1438467:                             r10 = r11 * r10;
  1438468:                             r7[1] = r10;
  1438469:                             r10 = {'text': 'Orientation has been reset.', 'millisecond_press_duration': 0};
  1438470:                             r7[2] = r10;
  1438471:                             r7 = r8.bind(r9)(r7);
  1438472: case 1286:
  1438473:                             r7 = false;
  1438474:                             _closure0_slot76 = r7;
  1438475: case 1292:
  1438476:                             r7 = _closure0_slot74;
  1438477:                             if(!(r7 != r2)) { _fun30345_ip = 1334; continue _fun30345 }
  1438478: case 1300:
  1438479:                             r8 = r4.name;
  1438480:                             r7 = 'orientation';
  1438481:                             if(!(r8 === r7)) { _fun30345_ip = 1334; continue _fun30345 }
  1438482: case 1313:
  1438483:                             r10 = _closure0_slot79;
  1438484:                             r9 = r4.values;
  1438485:                             r8 = _closure0_slot74;
  1438486:                             r7 = 0;
  1438487:                             r7 = r10.bind(r7)(r9, r8);
  1438488: case 1334:
  1438489:                             r7 = _closure0_slot109;
  1438490:                             r10 = 0;
  1438491:                             r7 = r7.bind(r10)(r4);
  1438492:                             r7 = _closure1_slot10;
  1438493:                             if(r7) { _fun30345_ip = 1418; continue _fun30345 }
  1438494: case 1352:
  1438495:                             r7 = _closure1_slot11;
  1438496:                             if(!r7) { _fun30345_ip = 1476; continue _fun30345 }
  1438497: case 1359:
  1438498:                             r8 = r4.values;
  1438499:                             r9 = _closure0_slot101;
  1438500:                             r12 = r6.Date;
  1438501:                             r11 = r4.time;
  1438502:                             r7 = 1000000;
  1438503:                             r30 = r11 / r7;
  1438504:                             r11 = Object.create(r12.prototype);
  1438505:                             r31 = r11;
  1438506:                             r7 = new r32[r12](r31, r30);
  1438507:                             r7 = r7 instanceof Object ? r7 : r11;
  1438508:                             r7 = r9.bind(r10)(r7);
  1438509:                             r8['local_time'] = r7;
  1438510:                             _fun30345_ip = 1476; continue _fun30345;
  1438511: case 1418:
  1438512:                             r7 = r4.values;
  1438513:                             r9 = r6.Date;
  1438514:                             r8 = r4.time;
  1438515:                             r6 = 1000000;
  1438516:                             r30 = r8 / r6;
  1438517:                             r8 = Object.create(r9.prototype);
  1438518:                             r31 = r8;
  1438519:                             r6 = new r32[r9](r31, r30);
  1438520:                             r8 = r6 instanceof Object ? r6 : r8;
  1438521:                             r6 = r8.toISOString;
  1438522:                             r6 = r6.bind(r8)();
  1438523:                             r7['utc_time'] = r6;
  1438524: case 1476:
  1438525:                             r6 = _closure1_slot6;
  1438526:                             if(!r6) { _fun30345_ip = 1574; continue _fun30345 }
  1438527: case 1483:
  1438528:                             r7 = _closure0_slot99;
  1438529:                             r6 = r4.name;
  1438530:                             r6 = r7[r6];
  1438531:                             if(!(r6 == r2)) { _fun30345_ip = 1517; continue _fun30345 }
  1438532: case 1500:
  1438533:                             r8 = _closure0_slot99;
  1438534:                             r7 = r4.name;
  1438535:                             r6 = new Array(0);
  1438536:                             r8[r7] = r6;
  1438537: case 1517:
  1438538:                             r7 = _closure0_slot99;
  1438539:                             r6 = r4.name;
  1438540:                             r6 = r7[r6];
  1438541:                             r7 = r6.length;
  1438542:                             r6 = 1000;
  1438543:                             if(!(r7 < r6)) { _fun30345_ip = 1574; continue _fun30345 }
  1438544: case 1545:
  1438545:                             r7 = _closure0_slot99;
  1438546:                             r6 = r4.name;
  1438547:                             r8 = r7[r6];
  1438548:                             r7 = r8.push;
  1438549:                             r6 = r4.time;
  1438550:                             r6 = r7.bind(r8)(r6);
  1438551: case 1574:
  1438552:                             r6 = _closure1_slot5;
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
  1438564:                             if(!r7) { _fun30345_ip = 1686; continue _fun30345 }
  1438565: case 1628:
  1438566:                             r8 = _closure0_slot51;
  1438567:                             r9 = r8.tickerBannerCallback;
  1438568:                             r8 = r9.fn;
  1438569:                             if(!(r8 != r2)) { _fun30345_ip = 1686; continue _fun30345 }
  1438570: case 1647:
  1438571:                             r10 = _closure0_slot29;
  1438572:                             r12 = r10.i18n;
  1438573:                             r11 = r12.t;
  1438574:                             r10 = {'text': null};
  1438575:                             r10[0] = r7;
  1438576:                             r7 = 'deepLinks.annotationBanner';
  1438577:                             r7 = r11.bind(r12)(r7, r10);
  1438578:                             r7 = r8.bind(r9)(r7);
  1438579: case 1686:
  1438580:                             r6 = r6.isPaused;
  1438581:                             if(r6) { _fun30345_ip = 1761; continue _fun30345 }
  1438582: case 1695:
  1438583:                             r7 = _closure1_slot8;
  1438584:                             if(!(r7 != r2)) { _fun30345_ip = 1713; continue _fun30345 }
  1438585: case 1703:
  1438586:                             r6 = r7.push;
  1438587:                             r6 = r6.bind(r7)(r4);
  1438588: case 1713:
  1438589:                             r7 = _closure1_slot9;
  1438590:                             if(!(r7 != r2)) { _fun30345_ip = 1731; continue _fun30345 }
  1438591: case 1721:
  1438592:                             r6 = r7.push;
  1438593:                             r6 = r6.bind(r7)(r4);
  1438594: case 1731:
  1438595:                             r6 = _closure1_slot17;
  1438596:                             r7 = r6.bind(r5)(r4);
  1438597:                             r6 = _closure1_slot18;
  1438598:                             r6 = r6.bind(r5)(r4);
  1438599:                             if(!(r7 != r2)) { _fun30345_ip = 1759; continue _fun30345 }
  1438600: case 1753:
  1438601:                             if(!(r6 != r2)) { _fun30345_ip = 1759; continue _fun30345 }
  1438602: case 1757:
  1438603:                             return r4;
  1438604: case 1759:
  1438605:                             return r2;
  1438606: case 1761:
  1438607:                             return r2;
  1438608: case 1763:
  1438609:                             r4 = _closure1_slot0;
  1438610:                             r4 = r4.sendPhotos;
  1438611:                             if(!r4) { _fun30345_ip = 1785; continue _fun30345 }
  1438612: case 1776:
  1438613:                             r4 = _closure1_slot17;
  1438614:                             r4 = r4.bind(r5)(r0);
  1438615: case 1785:
  1438616:                             r4 = _closure1_slot1;
  1438617:                             r4 = r4.sendPhotos;
  1438618:                             if(!r4) { _fun30345_ip = 1807; continue _fun30345 }
  1438619: case 1798:
  1438620:                             r4 = _closure1_slot18;
  1438621:                             r4 = r4.bind(r5)(r0);
  1438622: case 1807:
  1438623:                             r4 = _closure1_slot19;
  1438624:                             r4 = r4.sendPhotos;
  1438625:                             if(!r4) { _fun30345_ip = 1838; continue _fun30345 }
  1438626: case 1820:
  1438627:                             r4 = _closure1_slot8;
  1438628:                             if(!(r4 != r2)) { _fun30345_ip = 1838; continue _fun30345 }
  1438629: case 1828:
  1438630:                             r3 = r4.push;
  1438631:                             r3 = r3.bind(r4)(r0);
  1438632: case 1838:
  1438633:                             return r2;
  1438634: case 1840:
  1438635:                             r3 = r0.name;
  1438636:                             r2 = 'systemorientation';
  1438637:                             if(!(r3 === r2)) { _fun30345_ip = 1884; continue _fun30345 }
  1438638: case 1853:
  1438639:                             r3 = _closure0_slot75;
  1438640:                             r2 = null;
  1438641:                             if(!(r3 != r2)) { _fun30345_ip = 1884; continue _fun30345 }
  1438642: case 1863:
  1438643:                             r4 = _closure0_slot79;
  1438644:                             r3 = r0.values;
  1438645:                             r2 = _closure0_slot75;
  1438646:                             r1 = 0;
  1438647:                             r1 = r4.bind(r1)(r3, r2);
  1438648: case 1884:
  1438649:                             return r0;
  1438650:                         }
  1438651:                     };
  1438652:                     return r0;
  1438653:                 }
  1438654:             };
  1438655:             var _closure0_slot100 = r5;
  1438656:             r5 = function(a0) { // Original name: getLocalISOString
  1438657:                 _fun21596: for(var _fun21596_ip = 0; ; ) switch(_fun21596_ip) {
  1438658: case 0:
  1438659:                     r9 = a0;
  1438660:                     r4 = r9.getTimezoneOffset;
  1438661:                     r5 = r4.bind(r9)();
  1438662:                     r4 = global;
  1438663:                     r7 = r4.Math;
  1438664:                     r6 = r7.abs;
  1438665:                     r6 = r6.bind(r7)(r5);
  1438666:                     r7 = r4.Date;
  1438667:                     r8 = r9.getTime;
  1438668:                     r8 = r8.bind(r9)();
  1438669:                     r1 = 60;
  1438670:                     r2 = r5 * r1;
  1438671:                     r0 = 1000;
  1438672:                     r0 = r2 * r0;
  1438673:                     r15 = r8 - r0;
  1438674:                     r8 = Object.create(r7.prototype);
  1438675:                     r16 = r8;
  1438676:                     r7 = new r17[r7](r16, r15);
  1438677:                     r8 = r7 instanceof Object ? r7 : r8;
  1438678:                     r7 = r8.toISOString;
  1438679:                     r8 = r7.bind(r8)();
  1438680:                     r7 = r8.slice;
  1438681:                     r2 = -1;
  1438682:                     r0 = 0;
  1438683:                     r10 = r7.bind(r8)(r0, r2);
  1438684:                     r3 = r5 > r0;
  1438685:                     r9 = '+';
  1438686:                     if(!r3) { _fun21596_ip = 128; continue _fun21596 }
  1438687: case 124:
  1438688:                     r9 = '-';
  1438689: case 128:
  1438690:                     r7 = r4.String;
  1438691:                     r8 = r4.Math;
  1438692:                     r5 = r8.floor;
  1438693:                     r0 = r6 / r1;
  1438694:                     r5 = r5.bind(r8)(r0);
  1438695:                     r3 = undefined;
  1438696:                     r8 = r7.bind(r3)(r5);
  1438697:                     r5 = r8.padStart;
  1438698:                     r7 = '0';
  1438699:                     r0 = 2;
  1438700:                     r13 = r5.bind(r8)(r0, r7);
  1438701:                     r5 = r4.String;
  1438702:                     r1 = r6 % r1;
  1438703:                     r6 = r5.bind(r3)(r1);
  1438704:                     r5 = r6.padStart;
  1438705:                     r11 = r5.bind(r6)(r0, r7);
  1438706:                     r4 = r4.HermesInternal;
  1438707:                     r6 = r4.concat;
  1438708:                     r12 = ':';
  1438709:                     r16 = '';
  1438710:                     r15 = r10;
  1438711:                     r14 = r9;
  1438712:                     r4 = r17[r6](r16, r15, r14, r13, r12, r11);
  1438713:                     return r4;
  1438714:                 }
  1438715:             };
  1438716:             var _closure0_slot101 = r5;
  1438717:             r5 = function(a0, a1, a2) { // Original name: findClosestLocation
  1438718:                 _fun21597: for(var _fun21597_ip = 0; ; ) switch(_fun21597_ip) {
  1438719: case 0:
  1438720:                     r14 = a0;
  1438721:                     r13 = a1;
  1438722:                     r12 = a2;
  1438723:                     r6 = r12.length;
  1438724:                     r0 = 0;
  1438725:                     r5 = r0 < r6;
  1438726:                     r10 = 1e-06;
  1438727:                     r4 = null;
  1438728:                     r3 = 1;
  1438729:                     r11 = global;
  1438730:                     r1 = 2;
  1438731:                     r9 = null;
  1438732:                     r6 = r10;
  1438733:                     r7 = null;
  1438734:                     if(!r5) { _fun21597_ip = 158; continue _fun21597 }
  1438735: case 50:
  1438736:                     r8 = r12[r0];
  1438737:                     r17 = r11.Math;
  1438738:                     r16 = r17.pow;
  1438739:                     r15 = r8.latitude;
  1438740:                     r15 = r15 - r14;
  1438741:                     r16 = r16.bind(r17)(r15, r1);
  1438742:                     r18 = r11.Math;
  1438743:                     r17 = r18.pow;
  1438744:                     r15 = r8.longitude;
  1438745:                     r15 = r15 - r13;
  1438746:                     r15 = r17.bind(r18)(r15, r1);
  1438747:                     r17 = r16 + r15;
  1438748:                     r2 = r0;
  1438749:                     r16 = r10;
  1438750:                     r15 = r9;
  1438751:                     if(!(r17 <= r16)) { _fun21597_ip = 133; continue _fun21597 }
  1438752: case 127:
  1438753:                     r16 = r17;
  1438754:                     r15 = r8;
  1438755: case 133:
  1438756:                     r0 = r2 + r3;
  1438757:                     r8 = r12.length;
  1438758:                     r10 = r16;
  1438759:                     r9 = r15;
  1438760:                     r6 = r10;
  1438761:                     r7 = r9;
  1438762:                     if(r0 < r8) { _fun21597_ip = 50; continue _fun21597 }
  1438763: case 158:
  1438764:                     r1 = 10;
  1438765:                     if(!(!(r6 > r1))) { _fun21597_ip = 181; continue _fun21597 }
  1438766: case 165:
  1438767:                     r5 = r7 == r4;
  1438768:                     r6 = undefined;
  1438769:                     if(r5) { _fun21597_ip = 179; continue _fun21597 }
  1438770: case 174:
  1438771:                     r6 = r7.name;
  1438772: case 179:
  1438773:                     return r6;
  1438774: case 181:
  1438775:                     return r4;
  1438776:                 }
  1438777:             };
  1438778:             var _closure0_slot102 = r5;
  1438779:             r5 = function(a0) { // Original name: bufferSensorDataForSparkline, environment: r6
  1438780:                 _fun21598: for(var _fun21598_ip = 0; ; ) switch(_fun21598_ip) {
  1438781: case 0:
  1438782:                     r4 = _closure0_slot107;
  1438783:                     if(r4) { _fun21598_ip = 14; continue _fun21598 }
  1438784: case 10:
  1438785:                     r1 = undefined;
  1438786:                     return r1;
  1438787: case 14:
  1438788:                     r4 = _closure0_slot13;
  1438789:                     r4 = r4.AppState;
  1438790:                     r5 = r4.currentState;
  1438791:                     r4 = 'active';
  1438792:                     if(!(r5 === r4)) { _fun21598_ip = 333; continue _fun21598 }
  1438793: case 41:
  1438794:                     r5 = _closure0_slot143;
  1438795:                     r4 = 'On & Dim';
  1438796:                     r1 = r5 === r4;
  1438797:                     if(r1) { _fun21598_ip = 64; continue _fun21598 }
  1438798: case 56:
  1438799:                     r4 = 'On & Black';
  1438800:                     r1 = r5 === r4;
  1438801: case 64:
  1438802:                     if(!r1) { _fun21598_ip = 80; continue _fun21598 }
  1438803: case 67:
  1438804:                     r4 = _closure0_slot142;
  1438805:                     r1 = null;
  1438806:                     if(!(r4 != r1)) { _fun21598_ip = 329; continue _fun21598 }
  1438807: case 80:
  1438808:                     r5 = a0;
  1438809:                     r6 = _closure0_slot104;
  1438810:                     r4 = r5.name;
  1438811:                     r4 = r6[r4];
  1438812:                     if(r4) { _fun21598_ip = 103; continue _fun21598 }
  1438813: case 99:
  1438814:                     r1 = undefined;
  1438815:                     return r1;
  1438816: case 103:
  1438817:                     r6 = r4.bufferField;
  1438818:                     r5 = r5.values;
  1438819:                     r8 = r6.bind(r4)(r5);
  1438820:                     r1 = null;
  1438821:                     if(!(r8 != r1)) { _fun21598_ip = 325; continue _fun21598 }
  1438822: case 128:
  1438823:                     if(!(typeof r8 === 'bigint')) { _fun21598_ip = 160; continue _fun21598 }
  1438824: case 136:
  1438825:                     r5 = global;
  1438826:                     r6 = r5.Number;
  1438827:                     r5 = r6.isFinite;
  1438828:                     r5 = r5.bind(r6)(r8);
  1438829:                     if(!r5) { _fun21598_ip = 325; continue _fun21598 }
  1438830: case 160:
  1438831:                     r5 = r4.name;
  1438832:                     r4 = _closure0_slot105;
  1438833:                     r6 = r4[r5];
  1438834:                     if(r6) { _fun21598_ip = 184; continue _fun21598 }
  1438835: case 176:
  1438836:                     r6 = new Array(0);
  1438837:                     r4[r5] = r6;
  1438838: case 184:
  1438839:                     r7 = r4[r5];
  1438840:                     r6 = r7.push;
  1438841:                     r6 = r6.bind(r7)(r8);
  1438842:                     r6 = r4[r5];
  1438843:                     r7 = r6.length;
  1438844:                     r6 = _closure0_slot108;
  1438845:                     if(!(r7 > r6)) { _fun21598_ip = 229; continue _fun21598 }
  1438846: case 215:
  1438847:                     r5 = r4[r5];
  1438848:                     r4 = r5.shift;
  1438849:                     r4 = r4.bind(r5)();
  1438850: case 229:
  1438851:                     r4 = global;
  1438852:                     r5 = r4.Date;
  1438853:                     r4 = r5.now;
  1438854:                     r5 = r4.bind(r5)();
  1438855:                     r4 = _closure0_slot106;
  1438856:                     r6 = r4.global;
  1438857:                     if(r6) { _fun21598_ip = 261; continue _fun21598 }
  1438858: case 259:
  1438859:                     r6 = 0;
  1438860: case 261:
  1438861:                     r6 = r5 - r6;
  1438862:                     r0 = 150;
  1438863:                     if(!(r6 > r0)) { _fun21598_ip = 321; continue _fun21598 }
  1438864: case 272:
  1438865:                     r4['global'] = r5;
  1438866:                     r3 = _closure0_slot51;
  1438867:                     r4 = r3.autoStart;
  1438868:                     r4 = r4.internalClear;
  1438869:                     if(!r4) { _fun21598_ip = 321; continue _fun21598 }
  1438870: case 297:
  1438871:                     r5 = r3.autoStart;
  1438872:                     r4 = r5.internalClear;
  1438873:                     r1 = undefined;
  1438874:                     r3 = function(a0) {
  1438875:                         r0 = 1;
  1438876:                         r1 = a0;
  1438877:                         r1 = r1 + r0;
  1438878:                         return r1;
  1438879:                     };
  1438880:                     r3 = r4.bind(r5)(r3);
  1438881: case 321:
  1438882:                     r1 = undefined;
  1438883:                     return r1;
  1438884: case 325:
  1438885:                     r1 = undefined;
  1438886:                     return r1;
  1438887: case 329:
  1438888:                     r1 = undefined;
  1438889:                     return r1;
  1438890: case 333:
  1438891:                     r1 = undefined;
  1438892:                     return r1;
  1438893:                 }
  1438894:             };
  1438895:             var _closure0_slot109 = r5;
  1438896:             r5 = function() { // Original name: clearAllSparklineBuffers, environment: r6
  1438897:                 r3 = global;
  1438898:                 r5 = r3.Object;
  1438899:                 r4 = r5.keys;
  1438900:                 r3 = _closure0_slot105;
  1438901:                 r5 = r4.bind(r5)(r3);
  1438902:                 r4 = r5.forEach;
  1438903:                 r3 = function(a0) { // Environment: r2
  1438904:                     r2 = _closure0_slot105;
  1438905:                     r1 = a0;
  1438906:                     r0 = delete r2[r1];
  1438907:                     r0 = undefined;
  1438908:                     return r0;
  1438909:                 };
  1438910:                 r3 = r4.bind(r5)(r3);
  1438911:                 r2 = _closure0_slot106;
  1438912:                 r0 = 0;
  1438913:                 r2['global'] = r0;
  1438914:                 r1 = undefined;
  1438915:                 return r1;
  1438916:             };
  1438917:             var _closure0_slot110 = r5;
  1438918:             r9 = function() { // Original name: transformData
  1438919:                 r0 = undefined;
  1438920:                 r1 = function(a0) {
  1438921:                     _fun30348: for(var _fun30348_ip = 0; ; ) switch(_fun30348_ip) {
  1438922: case 0:
  1438923:                         r3 = a0;
  1438924:                         r5 = r3.name;
  1438925:                         r4 = 'compass';
  1438926:                         if(!(r5 === r4)) { _fun30348_ip = 237; continue _fun30348 }
  1438927: case 19:
  1438928:                         r4 = r3.values;
  1438929:                         r7 = r4.x;
  1438930:                         r4 = r3.values;
  1438931:                         r6 = r4.y;
  1438932:                         r4 = r3.values;
  1438933:                         r5 = r4.z;
  1438934:                         r4 = global;
  1438935:                         r9 = r4.Math;
  1438936:                         r8 = r9.sqrt;
  1438937:                         r11 = r7 * r7;
  1438938:                         r10 = r6 * r6;
  1438939:                         r10 = r11 + r10;
  1438940:                         r5 = r5 * r5;
  1438941:                         r5 = r10 + r5;
  1438942:                         r5 = r8.bind(r9)(r5);
  1438943:                         r9 = r4.Number;
  1438944:                         r8 = r9.isFinite;
  1438945:                         r8 = r8.bind(r9)(r5);
  1438946:                         if(!r8) { _fun30348_ip = 209; continue _fun30348 }
  1438947: case 108:
  1438948:                         r2 = 0;
  1438949:                         if(!(r5 !== r2)) { _fun30348_ip = 209; continue _fun30348 }
  1438950: case 114:
  1438951:                         r8 = r7 / r5;
  1438952:                         r7 = r6 / r5;
  1438953:                         r6 = r4.Math;
  1438954:                         r5 = r6.atan2;
  1438955:                         r5 = r5.bind(r6)(r8, r7);
  1438956:                         r6 = r4.Math;
  1438957:                         r6 = r6.PI;
  1438958:                         r0 = 180;
  1438959:                         r0 = r0 / r6;
  1438960:                         r1 = r5 * r0;
  1438961:                         r0 = r1;
  1438962:                         if(!(r2 < r0)) { _fun30348_ip = 180; continue _fun30348 }
  1438963: case 170:
  1438964:                         r2 = 360;
  1438965:                         r0 = r1 - r2;
  1438966: case 180:
  1438967:                         r5 = {'magneticBearing': null};
  1438968:                         r6 = r4.Math;
  1438969:                         r4 = r6.abs;
  1438970:                         r4 = r4.bind(r6)(r0);
  1438971:                         r5[0] = r4;
  1438972:                         _fun30348_ip = 215; continue _fun30348;
  1438973: case 209:
  1438974:                         r5 = {'magneticBearing': 0};
  1438975: case 215:
  1438976:                         r4 = {'magneticBearing': null};
  1438977:                         r5 = r5.magneticBearing;
  1438978:                         r4[0] = r5;
  1438979:                         r3['values'] = r4;
  1438980: case 237:
  1438981:                         return r3;
  1438982:                     }
  1438983:                 };
  1438984:                 return r1;
  1438985:             };
  1438986:             var _closure0_slot111 = r9;
  1438987:             r5 = function(a0) { // Original name: standardiseData
  1438988:                 r0 = undefined;
  1438989:                 r1 = function(a0) {
  1438990:                     r0 = a0;
  1438991:                     return r0;
  1438992:                 };
  1438993:                 return r1;
  1438994:             };
  1438995:             var _closure0_slot112 = r5;
  1438996:             r7 = function(a0) { // Original name: cloakData, environment: r6
  1438997:                 _fun21602: for(var _fun21602_ip = 0; ; ) switch(_fun21602_ip) {
  1438998: case 0:
  1438999:                     r4 = a0;
  1439000:                     r3 = _closure0_slot114;
~~~

### CaptureCountdown interval/timestamp consumer — pseudo-source 1,457,755–1,458,450

~~~text
  1457755:             r2 = function(a0) { // Original name: CaptureCountdown, environment: r3
  1457756:                 _fun21698: for(var _fun21698_ip = 0; ; ) switch(_fun21698_ip) {
  1457757: case 0:
  1457758:                     r19 = a0;
  1457759:                     r18 = r19.width;
  1457760:                     r17 = r19.height;
  1457761:                     r22 = r19.borderRadius;
  1457762:                     r30 = r19.captureTimestamp;
  1457763:                     r20 = r19.intervalMs;
  1457764:                     r24 = r19.isRecording;
  1457765:                     r27 = r19.accentColor;
  1457766:                     r32 = _closure0_slot0;
  1457767:                     r19 = r32.useSharedValue;
  1457768:                     r12 = 0;
  1457769:                     r14 = undefined;
  1457770:                     r21 = r19.bind(r14)(r12);
  1457771:                     r4 = 10;
  1457772:                     r29 = r18 + r4;
  1457773:                     r25 = r17 + r4;
  1457774:                     r16 = _closure0_slot5;
  1457775:                     r11 = r29 - r16;
  1457776:                     r0 = r25 - r16;
  1457777:                     r13 = _closure0_slot6;
  1457778:                     r19 = r22 + r13;
  1457779:                     r2 = 1.5;
  1457780:                     r1 = r19 - r2;
  1457781:                     r19 = global;
  1457782:                     r26 = r19.Math;
  1457783:                     r26 = r26.PI;
  1457784:                     r6 = 2;
  1457785:                     r4 = r6 * r26;
  1457786:                     r5 = r11 + r2;
  1457787:                     r7 = r0 + r2;
  1457788:                     r3 = r0 / r6;
  1457789:                     r8 = r3 + r2;
  1457790:                     r9 = r7 - r1;
  1457791:                     r10 = r5 - r1;
  1457792:                     r3 = r2 + r1;
  1457793:                     r26 = r19.HermesInternal;
  1457794:                     r36 = r26.concat;
  1457795:                     r41 = '\n    Z\n  ';
  1457796:                     r34 = ' ';
  1457797:                     r33 = '\n    L ';
  1457798:                     r31 = ' 0 0 1 ';
  1457799:                     r28 = '\n    A ';
  1457800:                     r97 = '\n    M ';
  1457801:                     r96 = r5;
  1457802:                     r95 = r34;
  1457803:                     r94 = r8;
  1457804:                     r93 = r33;
  1457805:                     r92 = r5;
  1457806:                     r91 = r34;
  1457807:                     r90 = r9;
  1457808:                     r89 = r28;
  1457809:                     r88 = r1;
  1457810:                     r87 = r34;
  1457811:                     r86 = r1;
  1457812:                     r85 = r31;
  1457813:                     r84 = r10;
  1457814:                     r83 = r34;
  1457815:                     r82 = r7;
  1457816:                     r81 = r33;
  1457817:                     r80 = r3;
  1457818:                     r79 = r34;
  1457819:                     r78 = r7;
  1457820:                     r77 = r28;
  1457821:                     r76 = r1;
  1457822:                     r75 = r34;
  1457823:                     r74 = r1;
  1457824:                     r73 = r31;
  1457825:                     r72 = r2;
  1457826:                     r71 = r34;
  1457827:                     r70 = r9;
  1457828:                     r69 = r33;
  1457829:                     r68 = r2;
  1457830:                     r67 = r34;
  1457831:                     r66 = r3;
  1457832:                     r65 = r28;
  1457833:                     r64 = r1;
  1457834:                     r63 = r34;
  1457835:                     r62 = r1;
  1457836:                     r61 = r31;
  1457837:                     r60 = r3;
  1457838:                     r59 = r34;
  1457839:                     r58 = r2;
  1457840:                     r57 = r33;
  1457841:                     r56 = r10;
  1457842:                     r55 = r34;
  1457843:                     r54 = r2;
  1457844:                     r53 = r28;
  1457845:                     r52 = r1;
  1457846:                     r51 = r34;
  1457847:                     r50 = r1;
  1457848:                     r49 = r31;
  1457849:                     r48 = r5;
  1457850:                     r47 = r34;
  1457851:                     r46 = r3;
  1457852:                     r45 = r33;
  1457853:                     r44 = r5;
  1457854:                     r43 = r34;
  1457855:                     r42 = r8;
  1457856:                     r28 = r98[r36](r97, r96, r95, r94, r93, r92, r91, r90, r89, r88, r87, r86, r85, r84, r83, r82, r81, r80, r79, r78, r77, r76, r75, r74, r73, r72, r71, r70, r69, r68, r67, r66, r65, r64, r63, r62, r61, r60, r59, r58, r57, r56, r55, r54, r53, r52, r51, r50, r49, r48, r47, r46, r45, r44, r43, r42, r41);
  1457857:                     r33 = r32.useAnimatedReaction;
  1457858:                     r31 = _closure0_slot7;
  1457859:                     r26 = new Array(2);
  1457860:                     r26[0] = r31;
  1457861:                     r26[1] = r30;
  1457862:                     var _closure1_slot0 = r14;
  1457863:                     r35 = r26;
  1457864:                     r31 = r35[Symbol.iterator];
  1457865:                     r35 = r31().next;
  1457866:                     r26 = r35;
  1457867:                     r34 = r26().value;
  1457868:                     r26 = r31;
  1457869:                     r13 = r26 === r14;
  1457870:                     r26 = undefined;
  1457871:                     if(r13) { _fun21698_ip = 421; continue _fun21698 }
  1457872: case 418:
  1457873:                     r26 = r34;
  1457874: case 421:
  1457875:                     r34 = undefined;
  1457876:                     if(r13) { _fun21698_ip = 451; continue _fun21698 }
  1457877: case 426:
  1457878:                     r35 = r35().value;
  1457879:                     r36 = r31;
  1457880:                     r15 = r36 === r14;
  1457881:                     r34 = undefined;
  1457882:                     r13 = r15;
  1457883:                     if(r15) { _fun21698_ip = 451; continue _fun21698 }
  1457884: case 445:
  1457885:                     r34 = r35;
  1457886:                     r13 = r15;
  1457887: case 451:
  1457888:                     _closure1_slot0 = r34;
  1457889:                     if(r13) { _fun21698_ip = 461; continue _fun21698 }
  1457890: case 458:
  1457891:                     r31.return();
  1457892: case 461:
  1457893:                     r31 = function() { // Original name: CaptureCountdownJs1, environment: r30
  1457894:                         r0 = _closure1_slot0;
  1457895:                         r0 = r0.value;
  1457896:                         return r0;
  1457897:                     };
  1457898:                     r30 = new Array(1);
  1457899:                     r30[0] = r34;
  1457900:                     r31['__closure'] = r30;
  1457901:                     r3 = 4459049291510.0;
  1457902:                     r31['__workletHash'] = r3;
  1457903:                     r31['__initData'] = r26;
  1457904:                     r30 = _closure0_slot8;
  1457905:                     r26 = new Array(5);
  1457906:                     r26[0] = r30;
  1457907:                     r26[1] = r21;
  1457908:                     r30 = r32.withTiming;
  1457909:                     r26[2] = r30;
  1457910:                     r26[3] = r20;
  1457911:                     r30 = r32.Easing;
  1457912:                     r26[4] = r30;
  1457913:                     var _closure1_slot0 = r14;
  1457914:                     var _closure1_slot1 = r14;
  1457915:                     var _closure1_slot2 = r14;
  1457916:                     var _closure1_slot3 = r14;
  1457917:                     r39 = r26;
  1457918:                     r34 = r39[Symbol.iterator];
  1457919:                     r39 = r34().next;
  1457920:                     r26 = r39;
  1457921:                     r35 = r26().value;
  1457922:                     r26 = r34;
  1457923:                     r13 = r26 === r14;
  1457924:                     r26 = undefined;
  1457925:                     if(r13) { _fun21698_ip = 592; continue _fun21698 }
  1457926: case 589:
  1457927:                     r26 = r35;
  1457928: case 592:
  1457929:                     r38 = undefined;
  1457930:                     if(r13) { _fun21698_ip = 625; continue _fun21698 }
  1457931: case 597:
  1457932:                     r35 = r39;
  1457933:                     r35 = r35().value;
  1457934:                     r36 = r34;
  1457935:                     r15 = r36 === r14;
  1457936:                     r38 = undefined;
  1457937:                     r13 = r15;
  1457938:                     if(r15) { _fun21698_ip = 625; continue _fun21698 }
  1457939: case 619:
  1457940:                     r38 = r35;
  1457941:                     r13 = r15;
  1457942: case 625:
  1457943:                     _closure1_slot0 = r38;
  1457944:                     r37 = undefined;
  1457945:                     if(r13) { _fun21698_ip = 662; continue _fun21698 }
  1457946: case 634:
  1457947:                     r35 = r39;
  1457948:                     r35 = r35().value;
  1457949:                     r36 = r34;
  1457950:                     r15 = r36 === r14;
  1457951:                     r37 = undefined;
  1457952:                     r13 = r15;
  1457953:                     if(r15) { _fun21698_ip = 662; continue _fun21698 }
  1457954: case 656:
  1457955:                     r37 = r35;
  1457956:                     r13 = r15;
  1457957: case 662:
  1457958:                     _closure1_slot1 = r37;
  1457959:                     r36 = undefined;
  1457960:                     if(r13) { _fun21698_ip = 699; continue _fun21698 }
  1457961: case 671:
  1457962:                     r35 = r39;
  1457963:                     r35 = r35().value;
  1457964:                     r40 = r34;
  1457965:                     r15 = r40 === r14;
  1457966:                     r36 = undefined;
  1457967:                     r13 = r15;
  1457968:                     if(r15) { _fun21698_ip = 699; continue _fun21698 }
  1457969: case 693:
  1457970:                     r36 = r35;
  1457971:                     r13 = r15;
  1457972: case 699:
  1457973:                     _closure1_slot2 = r36;
  1457974:                     r35 = undefined;
  1457975:                     if(r13) { _fun21698_ip = 733; continue _fun21698 }
  1457976: case 708:
  1457977:                     r39 = r39().value;
  1457978:                     r40 = r34;
  1457979:                     r15 = r40 === r14;
  1457980:                     r35 = undefined;
  1457981:                     r13 = r15;
  1457982:                     if(r15) { _fun21698_ip = 733; continue _fun21698 }
  1457983: case 727:
  1457984:                     r35 = r39;
  1457985:                     r13 = r15;
  1457986: case 733:
  1457987:                     _closure1_slot3 = r35;
  1457988:                     if(r13) { _fun21698_ip = 743; continue _fun21698 }
  1457989: case 740:
  1457990:                     r34.return();
  1457991: case 743:
  1457992:                     r0 = r11 + r0;
  1457993:                     r6 = r6 * r0;
  1457994:                     r0 = 8;
  1457995:                     r0 = r0 * r1;
  1457996:                     r0 = r6 - r0;
  1457997:                     r4 = r4 * r1;
  1457998:                     r4 = r0 + r4;
  1457999:                     r30 = function(a0, a1) { // Original name: CaptureCountdownJs2, environment: r30
  1458000:                         _fun35987: for(var _fun35987_ip = 0; ; ) switch(_fun35987_ip) {
  1458001: case 0:
  1458002:                             r2 = a0;
  1458003:                             r3 = a1;
  1458004:                             if(!(r2 !== r3)) { _fun35987_ip = 78; continue _fun35987 }
  1458005: case 10:
  1458006:                             r0 = 0;
  1458007:                             if(!(r2 !== r0)) { _fun35987_ip = 78; continue _fun35987 }
  1458008: case 16:
  1458009:                             r3 = _closure1_slot0;
  1458010:                             r3['value'] = r0;
  1458011:                             r4 = _closure1_slot1;
  1458012:                             r2 = {'duration': null, 'easing': null};
  1458013:                             r6 = _closure1_slot2;
  1458014:                             r2[0] = r6;
  1458015:                             r5 = _closure1_slot3;
  1458016:                             r5 = r5.linear;
  1458017:                             r2[1] = r5;
  1458018:                             r0 = 1;
  1458019:                             r1 = undefined;
  1458020:                             r2 = r4.bind(r1)(r0, r2);
  1458021:                             r3['value'] = r2;
  1458022: case 78:
  1458023:                             r1 = undefined;
  1458024:                             return r1;
  1458025:                         }
  1458026:                     };
  1458027:                     r34 = new Array(4);
  1458028:                     r34[0] = r38;
  1458029:                     r34[1] = r37;
  1458030:                     r34[2] = r36;
  1458031:                     r34[3] = r35;
  1458032:                     r30['__closure'] = r34;
  1458033:                     r0 = 8028413678481.0;
  1458034:                     r30['__workletHash'] = r0;
  1458035:                     r30['__initData'] = r26;
  1458036:                     r26 = new Array(1);
  1458037:                     r26[0] = r20;
  1458038:                     r26 = r33.bind(r14)(r31, r30, r26);
  1458039:                     r30 = r32.useAnimatedProps;
  1458040:                     r26 = _closure0_slot9;
  1458041:                     r31 = new Array(3);
  1458042:                     r31[0] = r26;
  1458043:                     r31[1] = r4;
  1458044:                     r31[2] = r21;
  1458045:                     var _closure1_slot0 = r14;
  1458046:                     var _closure1_slot1 = r14;
  1458047:                     r36 = r31;
  1458048:                     r33 = r36[Symbol.iterator];
  1458049:                     r36 = r33().next;
  1458050:                     r31 = r36;
  1458051:                     r34 = r31().value;
  1458052:                     r31 = r33;
  1458053:                     r13 = r31 === r14;
  1458054:                     r31 = undefined;
  1458055:                     if(r13) { _fun21698_ip = 906; continue _fun21698 }
  1458056: case 903:
  1458057:                     r31 = r34;
  1458058: case 906:
  1458059:                     r35 = undefined;
  1458060:                     if(r13) { _fun21698_ip = 939; continue _fun21698 }
  1458061: case 911:
  1458062:                     r34 = r36;
  1458063:                     r34 = r34().value;
  1458064:                     r37 = r33;
  1458065:                     r15 = r37 === r14;
  1458066:                     r35 = undefined;
  1458067:                     r13 = r15;
  1458068:                     if(r15) { _fun21698_ip = 939; continue _fun21698 }
  1458069: case 933:
  1458070:                     r35 = r34;
  1458071:                     r13 = r15;
  1458072: case 939:
  1458073:                     _closure1_slot0 = r35;
  1458074:                     r34 = undefined;
  1458075:                     if(r13) { _fun21698_ip = 973; continue _fun21698 }
  1458076: case 948:
  1458077:                     r36 = r36().value;
  1458078:                     r37 = r33;
  1458079:                     r15 = r37 === r14;
  1458080:                     r34 = undefined;
  1458081:                     r13 = r15;
  1458082:                     if(r15) { _fun21698_ip = 973; continue _fun21698 }
  1458083: case 967:
  1458084:                     r34 = r36;
  1458085:                     r13 = r15;
  1458086: case 973:
  1458087:                     _closure1_slot1 = r34;
  1458088:                     if(r13) { _fun21698_ip = 983; continue _fun21698 }
  1458089: case 980:
  1458090:                     r33.return();
  1458091: case 983:
  1458092:                     r26 = function() { // Original name: CaptureCountdownJs3, environment: r26
  1458093:                         r2 = {'strokeDashoffset': null};
  1458094:                         r3 = global;
  1458095:                         r4 = r3.Math;
  1458096:                         r3 = r4.max;
  1458097:                         r5 = _closure1_slot0;
  1458098:                         r6 = _closure1_slot1;
  1458099:                         r6 = r6.value;
  1458100:                         r0 = 1;
  1458101:                         r0 = r0 - r6;
  1458102:                         r1 = r5 * r0;
  1458103:                         r0 = 0.0001;
  1458104:                         r3 = r3.bind(r4)(r0, r1);
  1458105:                         r2[0] = r3;
  1458106:                         return r2;
  1458107:                     };
  1458108:                     r33 = new Array(2);
  1458109:                     r33[0] = r35;
  1458110:                     r33[1] = r34;
  1458111:                     r26['__closure'] = r33;
  1458112:                     r0 = 4502062078508.0;
  1458113:                     r26['__workletHash'] = r0;
  1458114:                     r26['__initData'] = r31;
  1458115:                     r26 = r30.bind(r14)(r26);
  1458116:                     r30 = r32.useAnimatedStyle;
  1458117:                     r33 = _closure0_slot10;
  1458118:                     r31 = new Array(3);
  1458119:                     r31[0] = r33;
  1458120:                     r32 = r32.interpolate;
  1458121:                     r31[1] = r32;
  1458122:                     r31[2] = r21;
  1458123:                     var _closure1_slot0 = r14;
  1458124:                     var _closure1_slot1 = r14;
  1458125:                     r35 = r31;
  1458126:                     r32 = r35[Symbol.iterator];
  1458127:                     r35 = r32().next;
  1458128:                     r31 = r35;
  1458129:                     r33 = r31().value;
  1458130:                     r31 = r32;
  1458131:                     r13 = r31 === r14;
  1458132:                     r31 = undefined;
  1458133:                     if(r13) { _fun21698_ip = 1107; continue _fun21698 }
  1458134: case 1104:
  1458135:                     r31 = r33;
  1458136: case 1107:
  1458137:                     r34 = undefined;
  1458138:                     if(r13) { _fun21698_ip = 1140; continue _fun21698 }
  1458139: case 1112:
  1458140:                     r33 = r35;
  1458141:                     r33 = r33().value;
  1458142:                     r36 = r32;
  1458143:                     r15 = r36 === r14;
  1458144:                     r34 = undefined;
  1458145:                     r13 = r15;
  1458146:                     if(r15) { _fun21698_ip = 1140; continue _fun21698 }
  1458147: case 1134:
  1458148:                     r34 = r33;
  1458149:                     r13 = r15;
  1458150: case 1140:
  1458151:                     _closure1_slot0 = r34;
  1458152:                     r33 = undefined;
  1458153:                     if(r13) { _fun21698_ip = 1174; continue _fun21698 }
  1458154: case 1149:
  1458155:                     r35 = r35().value;
  1458156:                     r36 = r32;
  1458157:                     r15 = r36 === r14;
  1458158:                     r33 = undefined;
  1458159:                     r13 = r15;
  1458160:                     if(r15) { _fun21698_ip = 1174; continue _fun21698 }
  1458161: case 1168:
  1458162:                     r33 = r35;
  1458163:                     r13 = r15;
  1458164: case 1174:
  1458165:                     _closure1_slot1 = r33;
  1458166:                     if(r13) { _fun21698_ip = 1184; continue _fun21698 }
  1458167: case 1181:
  1458168:                     r32.return();
  1458169: case 1184:
  1458170:                     r21 = function() { // Original name: CaptureCountdownJs4, environment: r21
  1458171:                         r1 = {'opacity': null};
  1458172:                         r5 = _closure1_slot0;
  1458173:                         r2 = _closure1_slot1;
  1458174:                         r4 = r2.value;
  1458175:                         r0 = undefined;
  1458176:                         r3 = [0, 1, 1, 0];
  1458177:                         r2 = [0, 0.05, 0.85, 1];
  1458178:                         r2 = r5.bind(r0)(r4, r2, r3);
  1458179:                         r1[0] = r2;
  1458180:                         return r1;
  1458181:                     };
  1458182:                     r32 = new Array(2);
  1458183:                     r32[0] = r34;
  1458184:                     r32[1] = r33;
  1458185:                     r21['__closure'] = r32;
  1458186:                     r0 = 3550065020850.0;
  1458187:                     r21['__workletHash'] = r0;
  1458188:                     r21['__initData'] = r31;
  1458189:                     r21 = r30.bind(r14)(r21);
  1458190:                     if(!r24) { _fun21698_ip = 1495; continue _fun21698 }
  1458191: case 1240:
  1458192:                     r0 = 1000;
  1458193:                     if(!(!(r20 <= r0))) { _fun21698_ip = 1495; continue _fun21698 }
  1458194: case 1253:
  1458195:                     r24 = r19.Number;
  1458196:                     r20 = r24.isFinite;
  1458197:                     r20 = r20.bind(r24)(r18);
  1458198:                     if(!r20) { _fun21698_ip = 1495; continue _fun21698 }
  1458199: case 1275:
  1458200:                     r24 = r19.Number;
  1458201:                     r20 = r24.isFinite;
  1458202:                     r20 = r20.bind(r24)(r17);
  1458203:                     if(!r20) { _fun21698_ip = 1495; continue _fun21698 }
  1458204: case 1297:
  1458205:                     r20 = r19.Number;
  1458206:                     r19 = r20.isFinite;
  1458207:                     r19 = r19.bind(r20)(r22);
  1458208:                     if(!r19) { _fun21698_ip = 1495; continue _fun21698 }
  1458209: case 1319:
  1458210:                     if(!(!(r18 <= r12))) { _fun21698_ip = 1495; continue _fun21698 }
  1458211: case 1326:
  1458212:                     if(!(!(r17 <= r12))) { _fun21698_ip = 1495; continue _fun21698 }
  1458213: case 1333:
  1458214:                     r24 = _closure0_slot3;
  1458215:                     r19 = r24.jsx;
  1458216:                     r17 = _closure0_slot1;
  1458217:                     r17 = r17.default;
  1458218:                     r18 = r17.View;
  1458219:                     r17 = {'style': null, 'pointerEvents': 'none', 'children': null};
  1458220:                     r22 = {'position': 'absolute', 'top': 4294967291, 'left': 4294967291, 'width': null, 'height': null};
  1458221:                     r22[3] = r29;
  1458222:                     r22[4] = r25;
  1458223:                     r20 = new Array(2);
  1458224:                     r20[0] = r22;
  1458225:                     r20[1] = r21;
  1458226:                     r17[0] = r20;
  1458227:                     r22 = r24.jsx;
  1458228:                     r20 = _closure0_slot2;
  1458229:                     r21 = r20.default;
  1458230:                     r20 = {'width': null, 'height': null, 'children': null};
  1458231:                     r20[0] = r29;
  1458232:                     r20[1] = r25;
  1458233:                     r25 = r24.jsx;
  1458234:                     r24 = _closure0_slot4;
  1458235:                     r23 = {'d': null, 'fill': 'none', 'stroke': null, 'strokeWidth': null, 'strokeDasharray': null, 'animatedProps': null, 'strokeLinecap': 'round'};
  1458236:                     r23[0] = r28;
  1458237:                     r23[2] = r27;
  1458238:                     r23[3] = r16;
  1458239:                     r23[4] = r4;
  1458240:                     r23[5] = r26;
  1458241:                     r23 = r25.bind(r14)(r24, r23);
  1458242:                     r20[2] = r23;
  1458243:                     r20 = r22.bind(r14)(r21, r20);
  1458244:                     r17[2] = r20;
  1458245:                     r17 = r19.bind(r14)(r18, r17);
  1458246:                     return r17;
  1458247: case 1495:
  1458248:                     r14 = null;
  1458249:                     return r14;
  1458250:                 }
  1458251:             };
  1458252:             var _closure0_slot11 = r2;
  1458253:             r2 = global;
  1458254:             r10 = r2.Object;
  1458255:             r8 = r10.defineProperty;
  1458256:             r7 = '__esModule';
  1458257:             r4 = {'value': true};
  1458258:             r4 = r8.bind(r10)(r9, r7, r4);
  1458259:             r8 = r2.Object;
  1458260:             r7 = r8.defineProperty;
  1458261:             r4 = {'enumerable': true, 'get': null};
  1458262:             r2 = function() { // Original name: get, environment: r3
  1458263:                 r0 = _closure0_slot11;
  1458264:                 return r0;
  1458265:             };
  1458266:             r4[1] = r2;
  1458267:             r2 = 'default';
  1458268:             r2 = r7.bind(r8)(r9, r2, r4);
  1458269:             r2 = r5[r0];
  1458270:             r1 = undefined;
  1458271:             r7 = r6.bind(r1)(r2);
  1458272:             var _closure0_slot0 = r7;
  1458273:             if(!r7) { _fun3027_ip = 117; continue _fun3027 }
  1458274: case 106:
  1458275:             r2 = r7.__esModule;
  1458276:             r4 = r7;
  1458277:             if(r2) { _fun3027_ip = 130; continue _fun3027 }
  1458278: case 117:
  1458279:             r2 = {'default': null};
  1458280:             r2[0] = r7;
  1458281:             r4 = r2;
  1458282: case 130:
  1458283:             var _closure0_slot1 = r4;
  1458284:             r2 = r5[r1];
  1458285:             r2 = r6.bind(r1)(r2);
  1458286:             if(!r2) { _fun3027_ip = 157; continue _fun3027 }
  1458287: case 146:
  1458288:             r8 = r2.__esModule;
  1458289:             r7 = r2;
  1458290:             if(r8) { _fun3027_ip = 170; continue _fun3027 }
  1458291: case 157:
  1458292:             r8 = {'default': null};
  1458293:             r8[0] = r2;
  1458294:             r7 = r8;
  1458295: case 170:
  1458296:             var _closure0_slot2 = r7;
  1458297:             r5 = r5[r2];
  1458298:             r5 = r6.bind(r1)(r5);
  1458299:             var _closure0_slot3 = r5;
  1458300:             r5 = r4.default;
  1458301:             r4 = r5.createAnimatedComponent;
  1458302:             r2 = r2.Path;
  1458303:             r2 = r4.bind(r5)(r2);
  1458304:             var _closure0_slot4 = r2;
  1458305:             r0 = 3;
  1458306:             var _closure0_slot5 = r0;
  1458307:             r0 = 5;
  1458308:             var _closure0_slot6 = r0;
  1458309:             r2 = {'code': '(function CaptureCountdownJs1(){const[captureTimestamp]=this.__closure;return captureTimestamp.value;})'};
  1458310:             var _closure0_slot7 = r2;
  1458311:             r2 = {'code': '(function CaptureCountdownJs2(current,previous){const[progress,withTiming,intervalMs,Easing]=this.__closure;if(current!==previous&&current!==0){progress.value=0;progress.value=withTiming(1,{duration:intervalMs,easing:Easing.linear});}})'};
  1458312:             var _closure0_slot8 = r2;
  1458313:             r2 = {'code': '(function CaptureCountdownJs3(){const[perimeter,progress]=this.__closure;return{strokeDashoffset:Math.max(0.0001,perimeter*(1-progress.value))};})'};
  1458314:             var _closure0_slot9 = r2;
  1458315:             r2 = {'code': '(function CaptureCountdownJs4(){const[interpolate,progress]=this.__closure;return{opacity:interpolate(progress.value,[0,0.05,0.85,1],[0,1,1,0])};})'};
  1458316:             var _closure0_slot10 = r2;
  1458317:             return r1;
  1458318:         }
  1458319:     };
  1458320:     r3 = r8.bind(r2)(r3, r7, r6);
  1458321:     r8 = r0.__d;
  1458322:     r7 = 3021;
  1458323:     r6 = [3014, 3017, 1765, 856, 1718, 3022, 295, 1315, 1988, 1853];
  1458324:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
  1458325:         _fun3028: for(var _fun3028_ip = 0; ; ) switch(_fun3028_ip) {
  1458326: case 0:
  1458327:             r4 = a1;
  1458328:             r6 = a5;
  1458329:             r3 = a6;
  1458330:             r5 = async function(a0) { // Original name: stopAndCleanupRecording, environment: r2
  1458331:                 r0 = undefined;
  1458332:                 r2 = undefined;
  1458333:                 r2 = arguments;
  1458334:                 r4 = r2;
  1458335:                 r3 = makeAsyncIterator;
  1458336:                 r2 = function* (a0) { // Original name: ?anon_2_stopAndCleanupRecording, environment: r2
  1458337:                     r2 = a0;
  1458338:                     var _closure1_slot0 = r2;
  1458339:                     r0 = 0;
  1458340:                     var _closure1_slot5 = r0;
  1458341:                     var _closure1_slot6 = r0;
  1458342:                     var _closure1_slot4 = r0;
  1458343:                     r1 = function* (a0) { // Original name: ?anon_2_stopAndCleanupRecording, environment: r1
  1458344:                         _fun35992: for(var _fun35992_ip = 0; ; ) switch(_fun35992_ip) {
  1458345: case 0:
  1458346:                             r0 = _closure1_slot6;
  1458347:                             r2 = r0;
  1458348:                             r4 = 2;
  1458349:                             if(!(r0 !== r4)) { _fun35992_ip = 471; continue _fun35992 }
  1458350: case 20:
  1458351:                             r0 = arguments[1];
  1458352:                             r3 = a0;
  1458353:                             r13 = r2;
  1458354:                             r7 = 3;
  1458355:                             r5 = 1;
  1458356:                             r12 = 0;
  1458357:                             r10 = undefined;
  1458358:                             r9 = 7;
  1458359:                             r8 = null;
  1458360:                             if(!(r13 !== r7)) { _fun35992_ip = 441; continue _fun35992 }
  1458361: case 54: // try_start_0
  1458362:                             r2 = r4;
  1458363:                             _closure1_slot6 = r4;
  1458364:                             r13 = _closure1_slot5;
  1458365:                             if(!(r12 !== r13)) { _fun35992_ip = 297; continue _fun35992 }
  1458366: case 72:
  1458367:                             if(!(r5 !== r13)) { _fun35992_ip = 274; continue _fun35992 }
  1458368: case 79:
  1458369:                             if(!(r4 !== r13)) { _fun35992_ip = 123; continue _fun35992 }
  1458370: case 83:
  1458371:                             if(!(r3 !== r5)) { _fun35992_ip = 114; continue _fun35992 }
  1458372: case 87:
  1458373:                             if(!(r3 === r4)) { _fun35992_ip = 146; continue _fun35992 }
  1458374: case 91:
  1458375:                             _closure1_slot4 = r12;
  1458376:                             r2 = r7;
  1458377:                             _closure1_slot6 = r7;
  1458378: case 102: // try_end0
  1458379:                             r13 = {'value': null, 'done': true};
  1458380:                             r13[0] = r0;
  1458381:                             return r13;
  1458382: case 114: // try_start_1
  1458383:                             r2 = r7;
  1458384:                             _closure1_slot6 = r7;
  1458385:                             throw r0;
  1458386: case 123:
  1458387:                             if(!(r3 !== r5)) { _fun35992_ip = 265; continue _fun35992 }
  1458388: case 130:
  1458389:                             if(!(r3 !== r4)) { _fun35992_ip = 242; continue _fun35992 }
  1458390: case 134:
  1458391:                             r13 = _closure1_slot1;
  1458392:                             r13 = _env_r13_slot0;
  1458393:                             if(!(r13 == r8)) { _fun35992_ip = 155; continue _fun35992 }
  1458394: case 146:
  1458395:                             _closure1_slot4 = r12;
  1458396:                             _fun35992_ip = 282; continue _fun35992;
  1458397: case 155:
  1458398:                             r13 = _closure1_slot1;
  1458399:                             r14 = _closure1_slot2;
  1458400:                             r14 = _env_r14_slot4;
  1458401:                             r14 = r14.default;
  1458402:                             r15 = r14.fs;
  1458403:                             r14 = r15.unlink;
  1458404:                             r16 = _env_r13_slot0;
  1458405:                             r13 = r16.substring;
  1458406:                             r13 = r13.bind(r16)(r9);
  1458407:                             r15 = r14.bind(r15)(r13);
  1458408:                             r14 = r15.catch;
  1458409:                             r13 = function() {
  1458410:                                 r0 = undefined;
  1458411:                                 return r0;
  1458412:                             };
  1458413:                             r14 = r14.bind(r15)(r13);
  1458414:                             _closure1_slot5 = r7;
  1458415:                             r2 = r5;
  1458416:                             _closure1_slot6 = r5;
  1458417: case 230: // try_end1
  1458418:                             r13 = {'value': null, 'done': false};
  1458419:                             r13[0] = r14;
  1458420:                             return r13;
  1458421: case 242: // try_start_2
  1458422:                             _closure1_slot4 = r12;
  1458423:                             r2 = r7;
  1458424:                             _closure1_slot6 = r7;
  1458425: case 253: // try_end2
  1458426:                             r13 = {'value': null, 'done': true};
  1458427:                             r13[0] = r0;
  1458428:                             return r13;
  1458429: case 265: // try_start_3
  1458430:                             r2 = r7;
  1458431:                             _closure1_slot6 = r7;
  1458432:                             throw r0;
  1458433: case 274:
  1458434:                             r6 = _closure1_slot3;
  1458435:                             _closure1_slot4 = r12;
  1458436: case 282:
  1458437:                             r2 = r7;
  1458438:                             _closure1_slot6 = r7;
  1458439: case 289: // try_end3
  1458440:                             r13 = {'value': undefined, 'done': true};
  1458441:                             return r13;
  1458442: case 297: // try_start_4
  1458443:                             if(!(r3 !== r5)) { _fun35992_ip = 397; continue _fun35992 }
  1458444: case 301:
  1458445:                             if(!(r3 !== r4)) { _fun35992_ip = 378; continue _fun35992 }
  1458446: case 305:
  1458447:                             var _closure1_slot2 = r11;
  1458448:                             var _closure1_slot1 = r15;
  1458449:                             r14 = _closure1_slot0;
  1458450:                             var _closure2_slot0 = r10;
~~~

### CameraMask component source — pseudo-source 1,468,905–1,469,250

~~~text
  1468905:             r4 = function() { // Original name: get, environment: r2
  1468906:                 r0 = _closure0_slot4;
  1468907:                 return r0;
  1468908:             };
  1468909:             r5[1] = r4;
  1468910:             r4 = 'CameraMask';
  1468911:             r4 = r6.bind(r7)(r8, r4, r5);
  1468912:             r4 = r1[r0];
  1468913:             r0 = undefined;
  1468914:             r4 = r3.bind(r0)(r4);
  1468915:             var _closure0_slot0 = r4;
  1468916:             r4 = r1[r1];
  1468917:             r6 = r3.bind(r0)(r4);
  1468918:             var _closure0_slot1 = r6;
  1468919:             if(!r6) { _fun3043_ip = 121; continue _fun3043 }
  1468920: case 110:
  1468921:             r5 = r6.__esModule;
  1468922:             r4 = r6;
  1468923:             if(r5) { _fun3043_ip = 134; continue _fun3043 }
  1468924: case 121:
  1468925:             r5 = {'default': null};
  1468926:             r5[0] = r6;
  1468927:             r4 = r5;
  1468928: case 134:
  1468929:             var _closure0_slot2 = r4;
  1468930:             r1 = r1[r2];
  1468931:             r1 = r3.bind(r0)(r1);
  1468932:             var _closure0_slot3 = r1;
  1468933:             r1 = function(a0) { // Original name: CameraMask, environment: r2
  1468934:                 r1 = a0;
  1468935:                 r22 = r1.width;
  1468936:                 r21 = r1.height;
  1468937:                 r20 = r1.borderRadius;
  1468938:                 r11 = r1.maskColor;
  1468939:                 r9 = _closure0_slot3;
  1468940:                 r3 = r9.jsx;
  1468941:                 r4 = _closure0_slot0;
  1468942:                 r2 = r4.View;
  1468943:                 r1 = {'style': null, 'pointerEvents': 'none', 'children': null};
  1468944:                 r4 = r4.StyleSheet;
  1468945:                 r4 = r4.absoluteFill;
  1468946:                 r1[0] = r4;
  1468947:                 r6 = r9.jsxs;
  1468948:                 r4 = _closure0_slot2;
  1468949:                 r5 = r4.default;
  1468950:                 r4 = {'width': null, 'height': null, 'children': null};
  1468951:                 r4[0] = r22;
  1468952:                 r4[1] = r21;
  1468953:                 r12 = r9.jsx;
  1468954:                 r8 = _closure0_slot1;
  1468955:                 r10 = r8.Defs;
  1468956:                 r7 = {'children': null};
  1468957:                 r15 = r9.jsxs;
  1468958:                 r14 = r8.Mask;
  1468959:                 r13 = {'id': 'hole', 'children': null};
  1468960:                 r18 = r9.jsx;
  1468961:                 r17 = r8.Rect;
  1468962:                 r0 = undefined;
  1468963:                 r16 = {'width': '100%', 'height': '100%', 'fill': 'white'};
  1468964:                 r17 = r18.bind(r0)(r17, r16);
  1468965:                 r16 = new Array(2);
  1468966:                 r16[0] = r17;
  1468967:                 r19 = r9.jsx;
  1468968:                 r18 = r8.Rect;
  1468969:                 r17 = {'x': '0', 'y': '0', 'width': null, 'height': null, 'rx': null, 'ry': null, 'fill': 'black'};
  1468970:                 r17[2] = r22;
  1468971:                 r17[3] = r21;
  1468972:                 r17[4] = r20;
  1468973:                 r17[5] = r20;
  1468974:                 r17 = r19.bind(r0)(r18, r17);
  1468975:                 r16[1] = r17;
  1468976:                 r13[1] = r16;
  1468977:                 r13 = r15.bind(r0)(r14, r13);
  1468978:                 r7[0] = r13;
  1468979:                 r10 = r12.bind(r0)(r10, r7);
  1468980:                 r7 = new Array(2);
  1468981:                 r7[0] = r10;
  1468982:                 r10 = r9.jsx;
  1468983:                 r9 = r8.Rect;
  1468984:                 r8 = {'width': '100%', 'height': '100%', 'fill': null, 'mask': 'url(#hole)'};
  1468985:                 r8[2] = r11;
  1468986:                 r8 = r10.bind(r0)(r9, r8);
  1468987:                 r7[1] = r8;
  1468988:                 r4[2] = r7;
  1468989:                 r4 = r6.bind(r0)(r5, r4);
  1468990:                 r1[2] = r4;
  1468991:                 r1 = r3.bind(r0)(r2, r1);
  1468992:                 return r1;
  1468993:             };
  1468994:             var _closure0_slot4 = r1;
  1468995:             return r0;
  1468996:         }
  1468997:     };
  1468998:     r3 = r8.bind(r2)(r3, r7, r6);
  1468999:     r8 = r0.__d;
  1469000:     r7 = 3037;
  1469001:     r6 = [295, 1315, 1987, 1882, 3038, 1853, 2792, 2916, 1570];
  1469002:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
  1469003:         r6 = a1;
  1469004:         r8 = a5;
  1469005:         r5 = a6;
  1469006:         r1 = undefined;
  1469007:         r4 = function(a0, a1, a2) { // Original name: isOperatorMet
  1469008:             _fun21772: for(var _fun21772_ip = 0; ; ) switch(_fun21772_ip) {
  1469009: case 0:
  1469010:                 r2 = a0;
  1469011:                 r1 = a1;
  1469012:                 r4 = a2;
  1469013:                 r3 = '>';
  1469014:                 if(!(r4 !== r3)) { _fun21772_ip = 380; continue _fun21772 }
  1469015: case 20:
  1469016:                 r3 = '≥';
  1469017:                 if(!(r4 !== r3)) { _fun21772_ip = 374; continue _fun21772 }
  1469018: case 31:
  1469019:                 r3 = '<';
  1469020:                 if(!(r4 !== r3)) { _fun21772_ip = 368; continue _fun21772 }
  1469021: case 42:
  1469022:                 r3 = '≤';
  1469023:                 if(!(r4 !== r3)) { _fun21772_ip = 362; continue _fun21772 }
  1469024: case 53:
  1469025:                 r3 = '=';
  1469026:                 if(!(r4 !== r3)) { _fun21772_ip = 271; continue _fun21772 }
  1469027: case 64:
  1469028:                 r3 = '≠';
  1469029:                 if(!(r4 !== r3)) { _fun21772_ip = 180; continue _fun21772 }
  1469030: case 72:
  1469031:                 r3 = 'inside';
  1469032:                 if(!(r4 !== r3)) { _fun21772_ip = 174; continue _fun21772 }
  1469033: case 80:
  1469034:                 r3 = 'outside';
  1469035:                 if(!(r4 !== r3)) { _fun21772_ip = 168; continue _fun21772 }
  1469036: case 88:
  1469037:                 r3 = 'before';
  1469038:                 if(!(r4 !== r3)) { _fun21772_ip = 162; continue _fun21772 }
  1469039: case 96:
  1469040:                 r3 = 'after';
  1469041:                 if(!(r4 !== r3)) { _fun21772_ip = 156; continue _fun21772 }
  1469042: case 104:
  1469043:                 r3 = 'message exactly matches';
  1469044:                 if(!(r4 !== r3)) { _fun21772_ip = 150; continue _fun21772 }
  1469045: case 112:
  1469046:                 r3 = 'message contains';
  1469047:                 if(!(r4 !== r3)) { _fun21772_ip = 138; continue _fun21772 }
  1469048: case 120:
  1469049:                 r3 = 'reported as';
  1469050:                 if(!(r4 !== r3)) { _fun21772_ip = 132; continue _fun21772 }
  1469051: case 128:
  1469052:                 r0 = undefined;
  1469053:                 return r0;
  1469054: case 132:
  1469055:                 r0 = r2 === r1;
  1469056:                 return r0;
  1469057: case 138:
  1469058:                 r3 = r2.includes;
  1469059:                 r3 = r3.bind(r2)(r1);
  1469060:                 return r3;
  1469061: case 150:
  1469062:                 r0 = r2 === r1;
  1469063:                 return r0;
  1469064: case 156:
  1469065:                 r0 = r2 > r1;
  1469066:                 return r0;
  1469067: case 162:
  1469068:                 r0 = r2 <= r1;
  1469069:                 return r0;
  1469070: case 168:
  1469071:                 r0 = r2 > r1;
  1469072:                 return r0;
  1469073: case 174:
  1469074:                 r0 = r2 <= r1;
  1469075:                 return r0;
  1469076: case 180:
  1469077:                 r3 = r1;
  1469078:                 if(!(typeof r2 === 'bigint')) { _fun21772_ip = 265; continue _fun21772 }
  1469079: case 191:
  1469080:                 r3 = r1;
  1469081:                 if(!(typeof r1 === 'boolean')) { _fun21772_ip = 265; continue _fun21772 }
  1469082: case 202:
  1469083:                 r4 = r1.trim;
  1469084:                 r5 = r4.bind(r1)();
  1469085:                 r4 = '';
  1469086:                 r3 = r1;
  1469087:                 if(!(r5 !== r4)) { _fun21772_ip = 265; continue _fun21772 }
  1469088: case 222:
  1469089:                 r4 = global;
  1469090:                 r6 = r4.isNaN;
  1469091:                 r5 = r4.Number;
  1469092:                 r0 = undefined;
  1469093:                 r5 = r5.bind(r0)(r1);
  1469094:                 r5 = r6.bind(r0)(r5);
  1469095:                 r3 = r1;
  1469096:                 if(r5) { _fun21772_ip = 265; continue _fun21772 }
  1469097: case 254:
  1469098:                 r4 = r4.Number;
  1469099:                 r3 = r4.bind(r0)(r1);
  1469100: case 265:
  1469101:                 r0 = r2 !== r3;
  1469102:                 return r0;
  1469103: case 271:
  1469104:                 r3 = r1;
  1469105:                 if(!(typeof r2 === 'bigint')) { _fun21772_ip = 356; continue _fun21772 }
  1469106: case 282:
  1469107:                 r3 = r1;
  1469108:                 if(!(typeof r1 === 'boolean')) { _fun21772_ip = 356; continue _fun21772 }
  1469109: case 293:
  1469110:                 r4 = r1.trim;
  1469111:                 r5 = r4.bind(r1)();
  1469112:                 r4 = '';
  1469113:                 r3 = r1;
  1469114:                 if(!(r5 !== r4)) { _fun21772_ip = 356; continue _fun21772 }
  1469115: case 313:
  1469116:                 r4 = global;
  1469117:                 r6 = r4.isNaN;
  1469118:                 r5 = r4.Number;
  1469119:                 r0 = undefined;
  1469120:                 r5 = r5.bind(r0)(r1);
  1469121:                 r5 = r6.bind(r0)(r5);
  1469122:                 r3 = r1;
  1469123:                 if(r5) { _fun21772_ip = 356; continue _fun21772 }
  1469124: case 345:
  1469125:                 r4 = r4.Number;
  1469126:                 r3 = r4.bind(r0)(r1);
  1469127: case 356:
  1469128:                 r0 = r2 === r3;
  1469129:                 return r0;
  1469130: case 362:
  1469131:                 r0 = r2 <= r1;
  1469132:                 return r0;
  1469133: case 368:
  1469134:                 r0 = r2 < r1;
  1469135:                 return r0;
  1469136: case 374:
  1469137:                 r0 = r2 >= r1;
  1469138:                 return r0;
  1469139: case 380:
  1469140:                 r0 = r2 > r1;
  1469141:                 return r0;
  1469142:             }
  1469143:         };
  1469144:         var _closure0_slot28 = r4;
  1469145:         r4 = function(a0, a1, a2, a3) { // Original name: evaluateRules, environment: r3
  1469146:             _fun21776: for(var _fun21776_ip = 0; ; ) switch(_fun21776_ip) {
  1469147: case 0:
  1469148:                 r3 = a1;
  1469149:                 var _closure1_slot0 = r3;
  1469150:                 r3 = a2;
  1469151:                 var _closure1_slot1 = r3;
  1469152:                 r3 = a3;
  1469153:                 var _closure1_slot2 = r3;
  1469154:                 r3 = arguments[4];
  1469155:                 r0 = undefined;
  1469156:                 if(!(r3 === r0)) { _fun21776_ip = 35; continue _fun21776 }
  1469157: case 33:
  1469158:                 r3 = null;
  1469159: case 35:
  1469160:                 r4 = a0;
  1469161:                 var _closure1_slot3 = r3;
  1469162:                 r3 = r4.forEach;
  1469163:                 r2 = function(a0, a1) { // Environment: r2
  1469164:                     _fun30503: for(var _fun30503_ip = 0; ; ) switch(_fun30503_ip) {
  1469165: case 0:
  1469166:                         r5 = a0;
  1469167:                         var _closure2_slot0 = r5;
  1469168:                         r6 = a1;
  1469169:                         var _closure2_slot1 = r6;
  1469170:                         r9 = r5.if;
  1469171:                         r8 = r9.every;
  1469172:                         r7 = function(a0) { // Environment: r7
  1469173:                             _fun36018: for(var _fun36018_ip = 0; ; ) switch(_fun36018_ip) {
  1469174: case 0:
  1469175:                                 r25 = _closure1_slot0;
  1469176:                                 r18 = _closure1_slot1;
  1469177:                                 r16 = _closure1_slot2;
  1469178:                                 r19 = _closure1_slot3;
  1469179:                                 r9 = undefined;
  1469180:                                 if(!(r19 === r9)) { _fun36018_ip = 27; continue _fun36018 }
  1469181: case 25:
  1469182:                                 r19 = null;
  1469183: case 27:
  1469184:                                 r20 = a0;
  1469185:                                 r21 = r20.operator;
  1469186:                                 r17 = 'reported as';
  1469187:                                 r5 = r21 === r17;
  1469188:                                 if(r5) { _fun36018_ip = 64; continue _fun36018 }
  1469189: case 50:
  1469190:                                 r21 = r20.messageWindow;
  1469191:                                 r17 = _closure0_slot10;
  1469192:                                 r5 = r21 === r17;
  1469193: case 64:
  1469194:                                 if(!r5) { _fun36018_ip = 81; continue _fun36018 }
  1469195: case 67:
  1469196:                                 r17 = r20.type;
  1469197:                                 r5 = undefined;
  1469198:                                 if(!(r19 === r17)) { _fun36018_ip = 3425; continue _fun36018 }
  1469199: case 81:
  1469200:                                 r19 = r20.type;
  1469201:                                 r17 = 'sensor';
  1469202:                                 if(!(r19 !== r17)) { _fun36018_ip = 2485; continue _fun36018 }
  1469203: case 97:
  1469204:                                 r19 = r20.type;
  1469205:                                 r17 = 'geofence';
  1469206:                                 if(!(r19 !== r17)) { _fun36018_ip = 1580; continue _fun36018 }
  1469207: case 113:
  1469208:                                 r19 = r20.type;
  1469209:                                 r17 = 'duration';
  1469210:                                 if(!(r19 !== r17)) { _fun36018_ip = 1433; continue _fun36018 }
  1469211: case 129:
  1469212:                                 r19 = r20.type;
  1469213:                                 r17 = 'time';
  1469214:                                 if(!(r19 !== r17)) { _fun36018_ip = 1098; continue _fun36018 }
  1469215: case 145:
  1469216:                                 r19 = r20.type;
  1469217:                                 r17 = 'weekday';
  1469218:                                 if(!(r19 !== r17)) { _fun36018_ip = 869; continue _fun36018 }
  1469219: case 161:
  1469220:                                 r19 = r20.type;
  1469221:                                 r17 = 'mqtt';
  1469222:                                 if(!(r19 !== r17)) { _fun36018_ip = 511; continue _fun36018 }
  1469223: case 177:
  1469224:                                 r19 = r20.type;
  1469225:                                 r17 = 'bluetooth';
  1469226:                                 r5 = undefined;
  1469227:                                 if(!(r19 === r17)) { _fun36018_ip = 3425; continue _fun36018 }
  1469228: case 195:
  1469229:                                 r17 = _closure0_slot29;
  1469230:                                 r17 = r17.bluetooth-data;
  1469231:                                 r12 = null;
  1469232:                                 r7 = r17 == r12;
  1469233:                                 r19 = undefined;
  1469234:                                 if(r7) { _fun36018_ip = 221; continue _fun36018 }
  1469235: case 216:
  1469236:                                 r19 = r17.values;
  1469237: case 221:
  1469238:                                 r7 = r19 == r12;
  1469239:                                 r5 = undefined;
  1469240:                                 if(r7) { _fun36018_ip = 3425; continue _fun36018 }
  1469241: case 233:
  1469242:                                 r19 = r17.receivedAt;
  1469243:                                 r0 = 30000000000.0;
  1469244:                                 r0 = r25 - r0;
  1469245:                                 r7 = r19 < r0;
  1469246:                                 r5 = undefined;
  1469247:                                 if(r7) { _fun36018_ip = 3425; continue _fun36018 }
  1469248: case 265:
  1469249:                                 r19 = r17.values;
  1469250:                                 r17 = r20.field;
~~~

### Secondary sensor sampling and timer update loop — pseudo-source 1,478,700–1,479,050

~~~text
  1478700:                                     r20 = _env_r18_slot5;
  1478701:                                     r18 = _env_r18_slot4;
  1478702:                                     r18 = r21.bind(r17)(r20, r18);
  1478703:                                     r18 = r19.bind(r16)(r18);
  1478704:                                     _fun38170_ip = 919; continue _fun38170;
  1478705: case 893:
  1478706:                                     r18 = _closure2_slot8;
  1478707:                                     r19 = _closure2_slot9;
  1478708:                                     r20 = _closure1_slot23;
  1478709:                                     r19 = _env_r18_slot5;
  1478710:                                     r18 = _env_r18_slot4;
  1478711:                                     r18 = r20.bind(r16)(r19, r18);
  1478712: case 919:
  1478713:                                     r20 = _closure2_slot8;
  1478714:                                     r18 = _closure2_slot9;
  1478715:                                     r19 = new Array(0);
  1478716:                                     _closure1_slot8 = r19;
  1478717:                                     r19 = async function(a0) { // Original name: _loop, environment: r20
  1478718:                                         r0 = undefined;
  1478719:                                         r2 = undefined;
  1478720:                                         r2 = arguments;
  1478721:                                         r4 = r2;
  1478722:                                         r3 = makeAsyncIterator;
  1478723:                                         r2 = function* (a0) { // Original name: ?anon_2__loop, environment: r2
  1478724:                                             r2 = a0;
  1478725:                                             var _closure2_slot0 = r2;
  1478726:                                             r0 = 0;
  1478727:                                             var _closure2_slot1 = r0;
  1478728:                                             r1 = function* (a0) { // Original name: ?anon_2__loop, environment: r1
  1478729:                                                 _fun39875: for(var _fun39875_ip = 0; ; ) switch(_fun39875_ip) {
  1478730: case 0:
  1478731:                                                     r0 = _closure2_slot1;
  1478732:                                                     r2 = r0;
  1478733:                                                     r4 = 2;
  1478734:                                                     if(!(r0 !== r4)) { _fun39875_ip = 247; continue _fun39875 }
  1478735: case 20:
  1478736:                                                     r0 = arguments[1];
  1478737:                                                     r3 = a0;
  1478738:                                                     r5 = r2;
  1478739:                                                     r6 = 3;
  1478740:                                                     if(!(r5 !== r6)) { _fun39875_ip = 214; continue _fun39875 }
  1478741: case 39: // try_start_0
  1478742:                                                     r2 = r4;
  1478743:                                                     _closure2_slot1 = r4;
  1478744:                                                     r5 = 1;
  1478745:                                                     if(!(r3 !== r5)) { _fun39875_ip = 194; continue _fun39875 }
  1478746: case 56:
  1478747:                                                     if(!(r3 !== r4)) { _fun39875_ip = 175; continue _fun39875 }
  1478748: case 60:
  1478749:                                                     r10 = _closure2_slot0;
  1478750:                                                     var _closure2_slot0 = r10;
  1478751:                                                     r9 = _closure1_slot4;
  1478752:                                                     r8 = r9.has;
  1478753:                                                     r8 = r8.bind(r9)(r10);
  1478754:                                                     if(!r8) { _fun39875_ip = 160; continue _fun39875 }
  1478755: case 99:
  1478756:                                                     r8 = _closure0_slot10;
  1478757:                                                     r11 = r8.getUpdates;
  1478758:                                                     r8 = _closure1_slot11;
  1478759:                                                     r10 = r8.name;
  1478760:                                                     r8 = _closure1_slot11;
  1478761:                                                     r9 = r8.intervalMs;
  1478762:                                                     r8 = undefined;
  1478763:                                                     r7 = function(a0) { // Environment: r7
  1478764:                                                         _fun39965: for(var _fun39965_ip = 0; ; ) switch(_fun39965_ip) {
  1478765: case 0:
  1478766:                                                             r5 = _closure1_slot12;
  1478767:                                                             r6 = r5.current;
  1478768:                                                             r5 = r6.has;
  1478769:                                                             r7 = _closure2_slot0;
  1478770:                                                             r5 = r5.bind(r6)(r7);
  1478771:                                                             r1 = undefined;
  1478772:                                                             if(r5) { _fun39965_ip = 36; continue _fun39965 }
  1478773: case 34:
  1478774:                                                             return r1;
  1478775: case 36:
  1478776:                                                             r11 = a0;
  1478777:                                                             r6 = _closure1_slot22;
  1478778:                                                             r2 = null;
  1478779:                                                             r3 = r11 == r2;
  1478780:                                                             r5 = undefined;
  1478781:                                                             if(r3) { _fun39965_ip = 59; continue _fun39965 }
  1478782: case 54:
  1478783:                                                             r5 = r11.values;
  1478784: case 59:
  1478785:                                                             r10 = global;
  1478786:                                                             r8 = r10.Math;
  1478787:                                                             r4 = r8.round;
  1478788:                                                             r3 = r11 == r2;
  1478789:                                                             r9 = undefined;
  1478790:                                                             if(r3) { _fun39965_ip = 87; continue _fun39965 }
  1478791: case 81:
  1478792:                                                             r9 = r11.time;
  1478793: case 87:
  1478794:                                                             if(!(r9 == r2)) { _fun39965_ip = 116; continue _fun39965 }
  1478795: case 91:
  1478796:                                                             r11 = r10.Date;
  1478797:                                                             r10 = r11.now;
  1478798:                                                             r10 = r10.bind(r11)();
  1478799:                                                             r0 = 1000000;
  1478800:                                                             r9 = r10 * r0;
  1478801: case 116:
  1478802:                                                             r0 = 1000000;
  1478803:                                                             r0 = r9 / r0;
  1478804:                                                             r4 = r4.bind(r8)(r0);
  1478805:                                                             r4 = r6.bind(r1)(r7, r5, r4);
  1478806:                                                             return r1;
  1478807:                                                         }
  1478808:                                                     };
  1478809:                                                     r8 = r11.bind(r8)(r10, r9, r7);
  1478810:                                                     r7 = _closure1_slot8;
  1478811:                                                     r5 = r7.push;
  1478812:                                                     r5 = r5.bind(r7)(r8);
  1478813: case 160:
  1478814:                                                     r2 = r6;
  1478815:                                                     _closure2_slot1 = r6;
  1478816: case 167: // try_end0
  1478817:                                                     r5 = {'value': undefined, 'done': true};
  1478818:                                                     return r5;
  1478819: case 175: // try_start_1
  1478820:                                                     r2 = r6;
  1478821:                                                     _closure2_slot1 = r6;
  1478822: case 182: // try_end1
  1478823:                                                     r5 = {'value': null, 'done': true};
  1478824:                                                     r5[0] = r0;
  1478825:                                                     return r5;
  1478826: case 194: // try_start_2
  1478827:                                                     r2 = r6;
  1478828:                                                     _closure2_slot1 = r6;
  1478829:                                                     throw r0;
  1478830: case 203: // try_end2 // catch_target0 // catch_target1 // catch_target2
  1478831:                                                     CatchBlockStart(arg_register=5);
  1478832:                                                     r2 = r6;
  1478833:                                                     _closure2_slot1 = r6;
  1478834:                                                     throw r5;
  1478835: case 214:
  1478836:                                                     r5 = 1;
  1478837:                                                     if(!(r3 !== r5)) { _fun39875_ip = 245; continue _fun39875 }
  1478838: case 221:
  1478839:                                                     if(!(r3 !== r4)) { _fun39875_ip = 233; continue _fun39875 }
  1478840: case 225:
  1478841:                                                     r3 = {'value': undefined, 'done': true};
  1478842:                                                     return r3;
  1478843: case 233:
  1478844:                                                     r3 = {'value': null, 'done': true};
  1478845:                                                     r3[0] = r0;
  1478846:                                                     return r3;
  1478847: case 245:
  1478848:                                                     throw r0;
  1478849: case 247:
  1478850:                                                     r0 = 3;
  1478851:                                                     r2 = r0;
  1478852:                                                     _closure2_slot1 = r0;
  1478853:                                                     r14 = 'Generator functions may not be called on executing generators';
  1478854:                                                     r0 = throwTypeError(r15);
  1478855:                                                 }
  1478856:                                             };
  1478857:                                             return r1;
  1478858:                                         };
  1478859:                                         r1 = this;
  1478860:                                         r2 = r3.bind(r0)(r2, r1, r4);
  1478861:                                         return r2;
  1478862:                                     };
  1478863:                                     _closure1_slot9 = r19;
  1478864:                                     r20 = r10.Object;
  1478865:                                     r19 = r20.entries;
  1478866:                                     r18 = _closure1_slot17;
  1478867:                                     r18 = r19.bind(r20)(r18);
  1478868:                                     var _closure2_slot5 = r18;
  1478869:                                     r19 = r18;
  1478870:                                     r18 = r19[Symbol.iterator];
  1478871:                                     r19 = r18().next;
  1478872:                                     _closure2_slot5 = r19;
  1478873:                                     var _closure2_slot4 = r18;
  1478874: case 986:
  1478875:                                     r19 = _closure2_slot5;
  1478876:                                     r18 = _closure2_slot4;
  1478877:                                     r19 = r19().value;
  1478878:                                     _closure2_slot4 = r18;
  1478879:                                     if(!(r18 !== r16)) { _fun38170_ip = 1166; continue _fun38170 }
  1478880: case 1009:
  1478881:                                     _closure2_slot11 = r4;
  1478882:                                     var _closure2_slot6 = r19;
  1478883:                                     r18 = r19;
  1478884:                                     r20 = r18[Symbol.iterator];
  1478885:                                     r18 = r20().next;
  1478886:                                     _closure2_slot6 = r18;
  1478887:                                     var _closure2_slot7 = r16;
  1478888:                                     r19 = r20;
  1478889:                                     r18 = r18().value;
  1478890:                                     r22 = r19;
  1478891:                                     r19 = r22 === r16;
  1478892:                                     if(r19) { _fun38170_ip = 1052; continue _fun38170 }
  1478893: case 1048:
  1478894:                                     _closure2_slot7 = r18;
  1478895: case 1052:
  1478896:                                     r20 = _closure2_slot8;
  1478897:                                     r18 = _closure2_slot7;
  1478898:                                     _closure1_slot10 = r18;
  1478899:                                     _closure2_slot7 = r16;
  1478900:                                     r18 = r22;
  1478901:                                     if(r19) { _fun38170_ip = 1108; continue _fun38170 }
  1478902: case 1074:
  1478903:                                     r21 = _closure2_slot6;
  1478904:                                     r20 = r22;
  1478905:                                     r22 = r21().value;
  1478906:                                     r21 = r20 === r16;
  1478907:                                     r19 = r21;
  1478908:                                     r18 = r20;
  1478909:                                     if(r21) { _fun38170_ip = 1108; continue _fun38170 }
  1478910: case 1098:
  1478911:                                     _closure2_slot7 = r22;
  1478912:                                     r19 = r21;
  1478913:                                     r18 = r20;
  1478914: case 1108:
  1478915:                                     r21 = _closure2_slot8;
  1478916:                                     r20 = _closure2_slot7;
  1478917:                                     _env_r21_slot11 = r20;
  1478918:                                     if(r19) { _fun38170_ip = 1126; continue _fun38170 }
  1478919: case 1123:
  1478920:                                     r18.return();
  1478921: case 1126:
  1478922:                                     r18 = _closure2_slot8;
  1478923:                                     r19 = _closure1_slot9;
  1478924:                                     r18 = _closure1_slot10;
  1478925:                                     r19 = r19.bind(r16)(r18);
  1478926:                                     _closure2_slot12 = r11;
  1478927:                                     r2 = r5;
  1478928:                                     _closure2_slot13 = r5;
  1478929: case 1154: // try_end4
  1478930:                                     r18 = {'value': null, 'done': false};
  1478931:                                     r18[0] = r19;
  1478932:                                     return r18;
  1478933: case 1166: // try_start_5
  1478934:                                     r18 = _closure2_slot8;
  1478935:                                     r19 = _closure1_slot4;
  1478936:                                     r18 = r19.has;
  1478937:                                     r18 = r18.bind(r19)(r12);
  1478938:                                     if(!r18) { _fun38170_ip = 1245; continue _fun38170 }
  1478939: case 1187:
  1478940:                                     r18 = _closure2_slot8;
  1478941:                                     r19 = _closure2_slot9;
  1478942:                                     r19 = _closure1_slot10;
  1478943:                                     r20 = r19.getAudioLoudness;
  1478944:                                     r19 = function(a0) { // Environment: r19
  1478945:                                         _fun39166: for(var _fun39166_ip = 0; ; ) switch(_fun39166_ip) {
  1478946: case 0:
  1478947:                                             r2 = _closure1_slot12;
  1478948:                                             r3 = r2.current;
  1478949:                                             r2 = r3.has;
  1478950:                                             r4 = 'microphone';
  1478951:                                             r2 = r2.bind(r3)(r4);
  1478952:                                             if(r2) { _fun39166_ip = 33; continue _fun39166 }
  1478953: case 29:
  1478954:                                             r0 = undefined;
  1478955:                                             return r0;
  1478956: case 33:
  1478957:                                             r3 = a0;
  1478958:                                             r2 = _closure1_slot22;
  1478959:                                             r1 = global;
  1478960:                                             r5 = r1.Date;
  1478961:                                             r1 = r5.now;
  1478962:                                             r1 = r1.bind(r5)();
  1478963:                                             r0 = undefined;
  1478964:                                             r1 = r2.bind(r0)(r4, r3, r1);
  1478965:                                             return r0;
  1478966:                                         }
  1478967:                                     };
  1478968:                                     r19 = r20.bind(r16)(r19);
  1478969:                                     _closure1_slot12 = r19;
  1478970:                                     r20 = _closure1_slot8;
  1478971:                                     r19 = r20.push;
  1478972:                                     r18 = _closure1_slot12;
  1478973:                                     r18 = r19.bind(r20)(r18);
  1478974: case 1245:
  1478975:                                     r18 = _closure2_slot8;
  1478976:                                     r19 = _closure1_slot4;
  1478977:                                     r18 = r19.has;
  1478978:                                     r18 = r18.bind(r19)(r13);
  1478979:                                     if(!r18) { _fun38170_ip = 1324; continue _fun38170 }
  1478980: case 1266:
  1478981:                                     r18 = _closure2_slot8;
  1478982:                                     r19 = _closure2_slot9;
  1478983:                                     r19 = _closure1_slot9;
  1478984:                                     r20 = r19.recordActivityData;
  1478985:                                     r19 = function(a0) { // Environment: r19
  1478986:                                         _fun39167: for(var _fun39167_ip = 0; ; ) switch(_fun39167_ip) {
  1478987: case 0:
  1478988:                                             r2 = _closure1_slot12;
  1478989:                                             r3 = r2.current;
  1478990:                                             r2 = r3.has;
  1478991:                                             r4 = 'activity';
  1478992:                                             r2 = r2.bind(r3)(r4);
  1478993:                                             if(r2) { _fun39167_ip = 33; continue _fun39167 }
  1478994: case 29:
  1478995:                                             r0 = undefined;
  1478996:                                             return r0;
  1478997: case 33:
  1478998:                                             r3 = a0;
  1478999:                                             r2 = _closure1_slot22;
  1479000:                                             r1 = global;
  1479001:                                             r5 = r1.Date;
  1479002:                                             r1 = r5.now;
  1479003:                                             r1 = r1.bind(r5)();
  1479004:                                             r0 = undefined;
  1479005:                                             r1 = r2.bind(r0)(r4, r3, r1);
  1479006:                                             return r0;
  1479007:                                         }
  1479008:                                     };
  1479009:                                     r19 = r20.bind(r16)(r19);
  1479010:                                     _closure1_slot13 = r19;
  1479011:                                     r20 = _closure1_slot8;
  1479012:                                     r19 = r20.push;
  1479013:                                     r18 = _closure1_slot13;
  1479014:                                     r18 = r19.bind(r20)(r18);
  1479015: case 1324:
  1479016:                                     r18 = _closure2_slot8;
  1479017:                                     r19 = _closure2_slot9;
  1479018:                                     r21 = _closure1_slot16;
  1479019:                                     r20 = _closure1_slot8;
  1479020:                                     r21['current'] = r20;
  1479021:                                     r19 = _closure1_slot3;
  1479022:                                     r18 = _closure1_slot1;
  1479023:                                     r18 = r18.length;
  1479024:                                     r20 = r18 > r17;
  1479025:                                     r18 = r14;
  1479026:                                     if(!r20) { _fun38170_ip = 1372; continue _fun38170 }
  1479027: case 1369:
  1479028:                                     r18 = r15;
  1479029: case 1372:
  1479030:                                     r18 = r19.bind(r16)(r18);
  1479031:                                     r2 = r7;
  1479032:                                     _closure2_slot13 = r7;
  1479033: case 1384: // try_end5
  1479034:                                     r18 = {'value': undefined, 'done': true};
  1479035:                                     return r18;
  1479036: case 1392: // try_start_6
  1479037:                                     r2 = r7;
  1479038:                                     _closure2_slot13 = r7;
  1479039: case 1399: // try_end6
  1479040:                                     r18 = {'value': undefined, 'done': true};
  1479041:                                     return r18;
  1479042: case 1407: // catch_target0 // catch_target1 // catch_target2 // catch_target3 // catch_target4 // catch_target5 // catch_target6
  1479043:                                     CatchBlockStart(arg_register=18);
  1479044:                                     r6 = r18;
  1479045:                                     var _closure2_slot10 = r18;
  1479046:                                     r18 = _closure2_slot11;
  1479047:                                     if(!(r17 !== r18)) { _fun38170_ip = 1446; continue _fun38170 }
  1479048: case 1424:
  1479049:                                     if(!(r5 !== r18)) { _fun38170_ip = 1437; continue _fun38170 }
  1479050: case 1428:
~~~

### Live sensor configuration-change dispatcher — pseudo-source 1,470,430–1,470,535

~~~text
  1470430:                                 r17 = r6.MAX_TAG_LENGTH;
  1470431:                                 r6 = global;
  1470432:                                 r6 = r6.HermesInternal;
  1470433:                                 r11 = r6.concat;
  1470434:                                 r16 = ' characters and was not added';
  1470435:                                 r18 = '" is longer than ';
  1470436:                                 r20 = 'Tag "';
  1470437:                                 r19 = r10;
  1470438:                                 r6 = r21[r11](r20, r19, r18, r17, r16);
  1470439:                                 r6 = r7.bind(r2)(r6);
  1470440:                                 return r2;
  1470441: case 1285:
  1470442:                                 r6 = _closure0_slot7;
  1470443:                                 r7 = r6.addLogLine;
  1470444:                                 r6 = global;
  1470445:                                 r6 = r6.HermesInternal;
  1470446:                                 r9 = r6.concat;
  1470447:                                 r8 = '" is reserved and was not added';
  1470448:                                 r6 = 'Tag "';
  1470449:                                 r6 = r9.bind(r6)(r10, r8);
  1470450:                                 r6 = r7.bind(r2)(r6);
  1470451:                                 return r2;
  1470452: case 1329:
  1470453:                                 return r2;
  1470454: case 1331:
  1470455:                                 r7 = r5.sensor;
  1470456:                                 r6 = 'accel, grav, gyro, orient & mag';
  1470457:                                 if(!(r7 !== r6)) { _fun36020_ip = 1401; continue _fun36020 }
  1470458: case 1345:
  1470459:                                 r7 = r5.sensor;
  1470460:                                 r6 = 'barometer';
  1470461:                                 if(!(r7 !== r6)) { _fun36020_ip = 1389; continue _fun36020 }
  1470462: case 1359:
  1470463:                                 r9 = new Array(0);
  1470464:                                 r7 = r5.sensor;
  1470465:                                 r6 = 'location';
  1470466:                                 if(!(r7 === r6)) { _fun36020_ip = 1411; continue _fun36020 }
  1470467: case 1377:
  1470468:                                 r9 = ['location', 'locationnetwork', 'locationgps'];
  1470469:                                 _fun36020_ip = 1411; continue _fun36020;
  1470470: case 1389:
  1470471:                                 r9 = ['barometer'];
  1470472:                                 _fun36020_ip = 1411; continue _fun36020;
  1470473: case 1401:
  1470474:                                 r9 = ['accelerometer', 'accelerometeruncalibrated', 'gravity', 'gyroscope', 'gyroscopeuncalibrated', 'orientation', 'totalacceleration', 'magnetometer', 'magnetometeruncalibrated'];
  1470475: case 1411:
  1470476:                                 r7 = r5.sensor;
  1470477:                                 r6 = 'microphone';
  1470478:                                 if(!(r7 !== r6)) { _fun36020_ip = 1492; continue _fun36020 }
  1470479: case 1425:
  1470480:                                 r7 = global;
  1470481:                                 r8 = r7.parseInt;
  1470482:                                 r7 = r5.sampling;
  1470483:                                 r2 = undefined;
  1470484:                                 r7 = r8.bind(r2)(r7);
  1470485:                                 var _closure1_slot0 = r7;
  1470486:                                 r7 = _closure0_slot1;
  1470487:                                 r7 = r7.adjustFrequency;
  1470488:                                 r8 = r9.map;
  1470489:                                 r6 = function(a0) { // Environment: r6
  1470490:                                     r0 = {'name': null, 'sampleFrequencyMs': null};
  1470491:                                     r1 = a0;
  1470492:                                     r0[0] = r1;
  1470493:                                     r1 = _closure1_slot0;
  1470494:                                     r0[1] = r1;
  1470495:                                     return r0;
  1470496:                                 };
  1470497:                                 r6 = r8.bind(r9)(r6);
  1470498:                                 r6 = r7.bind(r2)(r6);
  1470499:                                 _fun36020_ip = 1618; continue _fun36020;
  1470500: case 1492:
  1470501:                                 r7 = r5.sampling;
  1470502:                                 r6 = 'pause';
  1470503:                                 if(!(r7 !== r6)) { _fun36020_ip = 1570; continue _fun36020 }
  1470504: case 1506:
  1470505:                                 r6 = r5.sampling;
  1470506:                                 r5 = 'resume';
  1470507:                                 if(!(r6 === r5)) { _fun36020_ip = 1618; continue _fun36020 }
  1470508: case 1520:
  1470509:                                 r3 = _closure0_slot33;
  1470510:                                 r2 = true;
  1470511:                                 if(!(r3 === r2)) { _fun36020_ip = 1618; continue _fun36020 }
  1470512: case 1530:
  1470513:                                 r2 = false;
  1470514:                                 _closure0_slot33 = r2;
  1470515:                                 r5 = _closure0_slot2;
  1470516:                                 r6 = r5.recording;
  1470517:                                 r2 = null;
  1470518:                                 if(!(r6 != r2)) { _fun36020_ip = 1618; continue _fun36020 }
  1470519: case 1552:
  1470520:                                 r6 = r5.recording;
  1470521:                                 r5 = r6.record;
  1470522:                                 r5 = r5.bind(r6)();
  1470523:                                 _fun36020_ip = 1618; continue _fun36020;
  1470524: case 1570:
  1470525:                                 r3 = _closure0_slot33;
  1470526:                                 r2 = false;
  1470527:                                 if(!(r3 === r2)) { _fun36020_ip = 1618; continue _fun36020 }
  1470528: case 1580:
  1470529:                                 r2 = true;
  1470530:                                 _closure0_slot33 = r2;
  1470531:                                 r4 = _closure0_slot2;
  1470532:                                 r5 = r4.recording;
  1470533:                                 r2 = null;
  1470534:                                 if(!(r5 != r2)) { _fun36020_ip = 1618; continue _fun36020 }
  1470535: case 1602:
~~~

### Secondary sensor/camera configuration-change dispatchers — pseudo-source 1,478,330–1,478,760

~~~text
  1478330:                         r3 = r2.current;
  1478331:                         r1 = new Array(0);
  1478332:                         r2['current'] = r1;
  1478333:                         r2 = r3.forEach;
  1478334:                         r0 = undefined;
  1478335:                         r1 = function(a0) {
  1478336:                             _fun36043: for(var _fun36043_ip = 0; ; ) switch(_fun36043_ip) {
  1478337: case 0: // try_start_0
  1478338:                                 r1 = a0;
  1478339:                                 r0 = null;
  1478340:                                 if(!(r1 != r0)) { _fun36043_ip = 15; continue _fun36043 }
  1478341: case 9:
  1478342:                                 r0 = undefined;
  1478343:                                 r0 = r1.bind(r0)();
  1478344: case 15:
  1478345:                                 _fun36043_ip = 19; continue _fun36043;
  1478346: case 17: // try_end0 // catch_target0
  1478347:                                 CatchBlockStart(arg_register=0);
  1478348: case 19:
  1478349:                                 r0 = undefined;
  1478350:                                 return r0;
  1478351:                             }
  1478352:                         };
  1478353:                         r1 = r2.bind(r3)(r1);
  1478354:                         return r0;
  1478355:                     };
  1478356:                     r18 = r12.bind(r10)(r8, r9);
  1478357:                     _closure1_slot24 = r18;
  1478358:                     r12 = r10.useCallback;
  1478359:                     r9 = new Array(2);
  1478360:                     r9[0] = r18;
  1478361:                     r9[1] = r13;
  1478362:                     r8 = function() { // Environment: r19
  1478363:                         _fun30563: for(var _fun30563_ip = 0; ; ) switch(_fun30563_ip) {
  1478364: case 0:
  1478365:                             r5 = _closure1_slot17;
  1478366:                             r3 = r5.current;
  1478367:                             r0 = 1;
  1478368:                             r3 = r3 + r0;
  1478369:                             r5['current'] = r3;
  1478370:                             r3 = _closure1_slot12;
  1478371:                             r5 = global;
  1478372:                             r5 = r5.Set;
  1478373:                             r6 = Object.create(r5.prototype);
  1478374:                             r11 = r6;
  1478375:                             r5 = new r12[r5](r11);
  1478376:                             r5 = r5 instanceof Object ? r5 : r6;
  1478377:                             r3['current'] = r5;
  1478378:                             r6 = _closure1_slot7;
  1478379:                             r1 = undefined;
  1478380:                             r5 = new Array(0);
  1478381:                             r5 = r6.bind(r1)(r5);
  1478382:                             r5 = _closure1_slot24;
  1478383:                             r5 = r5.bind(r1)();
  1478384:                             r5 = _closure1_slot15;
  1478385:                             r5 = r5.current;
  1478386:                             r5 = r5.length;
  1478387:                             r0 = 0;
  1478388:                             if(!(!(r5 > r0))) { _fun30563_ip = 155; continue _fun30563 }
  1478389: case 101:
  1478390:                             r5 = _closure1_slot13;
  1478391:                             r5 = r5.current;
  1478392:                             r2 = null;
  1478393:                             if(!(r5 != r2)) { _fun30563_ip = 174; continue _fun30563 }
  1478394: case 116:
  1478395:                             r6 = _closure0_slot7;
  1478396:                             r6 = r6.adjustFrequency;
  1478397:                             r8 = _closure0_slot15;
  1478398:                             r7 = r8.map;
  1478399:                             r5 = function(a0) { // Environment: r5
  1478400:                                 r1 = {'name': null, 'sampleFrequencyMs': null};
  1478401:                                 r2 = a0;
  1478402:                                 r1[0] = r2;
  1478403:                                 r0 = _closure0_slot19;
  1478404:                                 r1[1] = r0;
  1478405:                                 return r1;
  1478406:                             };
  1478407:                             r5 = r7.bind(r8)(r5);
  1478408:                             r5 = r6.bind(r1)(r5);
  1478409:                             _fun30563_ip = 174; continue _fun30563;
  1478410: case 155:
  1478411:                             r5 = _closure1_slot23;
  1478412:                             r4 = r3.current;
  1478413:                             r3 = new Array(0);
  1478414:                             r3 = r5.bind(r1)(r3, r4);
  1478415: case 174:
  1478416:                             return r1;
  1478417:                         }
  1478418:                     };
  1478419:                     r12 = r12.bind(r10)(r8, r9);
  1478420:                     _closure1_slot25 = r12;
  1478421:                     r9 = r10.useCallback;
  1478422:                     r8 = new Array(3);
  1478423:                     r8[0] = r18;
  1478424:                     r8[1] = r7;
  1478425:                     r8[2] = r13;
  1478426:                     r7 = async function(a0) { // Environment: r19
  1478427:                         r0 = undefined;
  1478428:                         r1 = undefined;
  1478429:                         r1 = arguments;
  1478430:                         r4 = r1;
  1478431:                         r3 = makeAsyncIterator;
  1478432:                         r2 = function* (a0) { // Original name: ?anon_0_, environment: r1
  1478433:                             r2 = a0;
  1478434:                             var _closure2_slot0 = r2;
  1478435:                             r0 = 0;
  1478436:                             var _closure2_slot12 = r0;
  1478437:                             var _closure2_slot13 = r0;
  1478438:                             var _closure2_slot11 = r0;
  1478439:                             r1 = function* (a0) { // Original name: ?anon_0_, environment: r1
  1478440:                                 _fun38170: for(var _fun38170_ip = 0; ; ) switch(_fun38170_ip) {
  1478441: case 0:
  1478442:                                     r0 = _closure2_slot13;
  1478443:                                     r2 = r0;
  1478444:                                     r4 = 2;
  1478445:                                     if(!(r0 !== r4)) { _fun38170_ip = 1485; continue _fun38170 }
  1478446: case 20:
  1478447:                                     r0 = arguments[1];
  1478448:                                     r3 = a0;
  1478449:                                     r18 = r2;
  1478450:                                     r7 = 3;
  1478451:                                     r5 = 1;
  1478452:                                     r17 = 0;
  1478453:                                     r16 = undefined;
  1478454:                                     r15 = 'Connected - collecting sensor data';
  1478455:                                     r14 = 'Connected';
  1478456:                                     r13 = 'activity';
  1478457:                                     r12 = 'microphone';
  1478458:                                     r11 = 4;
  1478459:                                     r10 = global;
  1478460:                                     r9 = null;
  1478461:                                     if(!(r18 !== r7)) { _fun38170_ip = 1455; continue _fun38170 }
  1478462: case 72: // try_start_0
  1478463:                                     r2 = r4;
  1478464:                                     _closure2_slot13 = r4;
  1478465:                                     r18 = _closure2_slot12;
  1478466:                                     if(!(r17 !== r18)) { _fun38170_ip = 353; continue _fun38170 }
  1478467: case 90:
  1478468:                                     if(!(r5 !== r18)) { _fun38170_ip = 333; continue _fun38170 }
  1478469: case 97:
  1478470:                                     if(!(r4 !== r18)) { _fun38170_ip = 181; continue _fun38170 }
  1478471: case 101:
  1478472:                                     if(!(r7 !== r18)) { _fun38170_ip = 161; continue _fun38170 }
  1478473: case 105:
  1478474:                                     if(!(r3 !== r5)) { _fun38170_ip = 152; continue _fun38170 }
  1478475: case 109:
  1478476:                                     if(!(r3 !== r4)) { _fun38170_ip = 122; continue _fun38170 }
  1478477: case 113:
  1478478:                                     _closure2_slot11 = r17;
  1478479:                                     _fun38170_ip = 986; continue _fun38170;
  1478480: case 122:
  1478481:                                     _closure2_slot11 = r17;
  1478482:                                     r18 = _closure2_slot4;
  1478483:                                     r18.return();
  1478484:                                     r2 = r7;
  1478485:                                     _closure2_slot13 = r7;
  1478486: case 140: // try_end0
  1478487:                                     r18 = {'value': null, 'done': true};
  1478488:                                     r18[0] = r0;
  1478489:                                     return r18;
  1478490: case 152: // try_start_1
  1478491:                                     r2 = r7;
  1478492:                                     _closure2_slot13 = r7;
  1478493:                                     throw r0;
  1478494: case 161:
  1478495:                                     r18 = _closure2_slot10;
  1478496:                                     r6 = r18;
  1478497:                                     _closure2_slot11 = r17;
  1478498:                                     r19 = _closure2_slot4;
  1478499:                                     r19.return();
  1478500:                                     throw r18;
  1478501: case 181:
  1478502:                                     if(!(r3 !== r5)) { _fun38170_ip = 324; continue _fun38170 }
  1478503: case 188:
  1478504:                                     if(!(r3 !== r4)) { _fun38170_ip = 294; continue _fun38170 }
  1478505: case 192:
  1478506:                                     r19 = _closure2_slot8;
  1478507:                                     r18 = _closure2_slot9;
  1478508:                                     _env_r19_slot3 = r0;
  1478509:                                     r19 = _env_r19_slot0;
  1478510:                                     r18 = _env_r18_slot17;
  1478511:                                     r18 = r18.current;
  1478512:                                     if(!(r19 === r18)) { _fun38170_ip = 268; continue _fun38170 }
  1478513: case 221:
  1478514:                                     r18 = _closure2_slot8;
  1478515:                                     r19 = _env_r18_slot3;
  1478516:                                     if(r19) { _fun38170_ip = 241; continue _fun38170 }
  1478517: case 232:
  1478518:                                     _closure2_slot11 = r17;
  1478519:                                     _fun38170_ip = 515; continue _fun38170;
  1478520: case 241:
  1478521:                                     r20 = _env_r18_slot1;
  1478522:                                     r19 = r20.push;
  1478523:                                     r18 = _env_r18_slot2;
  1478524:                                     r18 = r19.bind(r20)(r18);
  1478525:                                     _closure2_slot11 = r17;
  1478526:                                     _fun38170_ip = 515; continue _fun38170;
  1478527: case 268:
  1478528:                                     _closure2_slot11 = r17;
  1478529:                                     r18 = _closure2_slot1;
  1478530:                                     r18.return();
  1478531:                                     r2 = r7;
  1478532:                                     _closure2_slot13 = r7;
  1478533: case 286: // try_end1
  1478534:                                     r18 = {'value': undefined, 'done': true};
  1478535:                                     return r18;
  1478536: case 294: // try_start_2
  1478537:                                     _closure2_slot11 = r17;
  1478538:                                     r18 = _closure2_slot1;
  1478539:                                     r18.return();
  1478540:                                     r2 = r7;
  1478541:                                     _closure2_slot13 = r7;
  1478542: case 312: // try_end2
  1478543:                                     r18 = {'value': null, 'done': true};
  1478544:                                     r18[0] = r0;
  1478545:                                     return r18;
  1478546: case 324: // try_start_3
  1478547:                                     r2 = r7;
  1478548:                                     _closure2_slot13 = r7;
  1478549:                                     throw r0;
  1478550: case 333:
  1478551:                                     r18 = _closure2_slot10;
  1478552:                                     r6 = r18;
  1478553:                                     _closure2_slot11 = r17;
  1478554:                                     r19 = _closure2_slot1;
  1478555:                                     r19.return();
  1478556:                                     throw r18;
  1478557: case 353:
  1478558:                                     var _closure2_slot9 = r8;
  1478559:                                     var _closure2_slot8 = r20;
  1478560:                                     r18 = _closure2_slot0;
  1478561:                                     var _closure2_slot0 = r16;
  1478562:                                     var _closure2_slot1 = r16;
  1478563:                                     var _closure2_slot2 = r16;
  1478564:                                     var _closure2_slot3 = r16;
  1478565:                                     var _closure2_slot4 = r16;
  1478566:                                     var _closure2_slot5 = r16;
  1478567:                                     var _closure2_slot6 = r16;
  1478568:                                     var _closure2_slot7 = r16;
  1478569:                                     var _closure2_slot8 = r16;
  1478570:                                     var _closure2_slot9 = r16;
  1478571:                                     var _closure2_slot10 = r16;
  1478572:                                     var _closure2_slot11 = r16;
  1478573:                                     var _closure2_slot12 = r16;
  1478574:                                     var _closure2_slot13 = r16;
  1478575:                                     r21 = _closure1_slot17;
  1478576:                                     r19 = r21.current;
  1478577:                                     r19 = r19 + 1;
  1478578:                                     r21['current'] = r19;
  1478579:                                     _closure2_slot0 = r19;
  1478580:                                     r21 = _closure1_slot12;
  1478581:                                     r19 = r10.Set;
  1478582:                                     r22 = Object.create(r19.prototype);
  1478583:                                     r26 = r22;
  1478584:                                     r19 = new r27[r19](r26);
  1478585:                                     r19 = r19 instanceof Object ? r19 : r22;
  1478586:                                     r21['current'] = r19;
  1478587:                                     r19 = _closure1_slot24;
  1478588:                                     r19 = r19.bind(r16)();
  1478589:                                     r19 = new Array(0);
  1478590:                                     _closure2_slot1 = r19;
  1478591:                                     var _closure2_slot2 = r18;
  1478592:                                     r19 = r18;
  1478593:                                     r18 = r19[Symbol.iterator];
  1478594:                                     r19 = r18().next;
  1478595:                                     _closure2_slot2 = r19;
  1478596:                                     var _closure2_slot1 = r18;
  1478597: case 515:
  1478598:                                     r19 = _closure2_slot2;
  1478599:                                     r18 = _closure2_slot1;
  1478600:                                     r20 = r19().value;
  1478601:                                     _closure2_slot1 = r18;
  1478602:                                     if(!(r18 !== r16)) { _fun38170_ip = 591; continue _fun38170 }
  1478603: case 535:
  1478604:                                     r18 = _closure2_slot8;
  1478605:                                     r19 = _closure2_slot9;
  1478606:                                     _closure2_slot11 = r5;
  1478607:                                     _env_r18_slot2 = r20;
  1478608:                                     r19 = _closure1_slot23;
  1478609:                                     r18 = _env_r18_slot2;
  1478610:                                     r19 = r19.bind(r16)(r18);
  1478611:                                     _closure2_slot12 = r4;
  1478612:                                     r2 = r5;
  1478613:                                     _closure2_slot13 = r5;
  1478614: case 579: // try_end3
  1478615:                                     r18 = {'value': null, 'done': false};
  1478616:                                     r18[0] = r19;
  1478617:                                     return r18;
  1478618: case 591: // try_start_4
  1478619:                                     r19 = _closure2_slot8;
  1478620:                                     r18 = _closure2_slot9;
  1478621:                                     r19 = _closure1_slot0;
  1478622:                                     r18 = _env_r18_slot17;
  1478623:                                     r18 = r18.current;
  1478624:                                     if(!(r19 === r18)) { _fun38170_ip = 1392; continue _fun38170 }
  1478625: case 619:
  1478626:                                     r18 = _closure2_slot8;
  1478627:                                     r19 = _closure2_slot9;
  1478628:                                     r22 = r10.Set;
  1478629:                                     r25 = _env_r18_slot1;
  1478630:                                     r21 = Object.create(r22.prototype);
  1478631:                                     r26 = r21;
  1478632:                                     r20 = new r27[r22](r26, r25);
  1478633:                                     r20 = r20 instanceof Object ? r20 : r21;
  1478634:                                     _env_r18_slot4 = r20;
  1478635:                                     r21 = _closure1_slot12;
  1478636:                                     r20 = _env_r18_slot4;
  1478637:                                     r21['current'] = r20;
  1478638:                                     r21 = _closure1_slot7;
  1478639:                                     r20 = _env_r18_slot1;
  1478640:                                     r20 = r21.bind(r16)(r20);
  1478641:                                     r22 = _env_r18_slot1;
  1478642:                                     r21 = r22.filter;
  1478643:                                     r20 = function(a0) { // Environment: r20
  1478644:                                         r2 = _closure0_slot16;
  1478645:                                         r1 = r2.has;
  1478646:                                         r0 = a0;
  1478647:                                         r0 = r1.bind(r2)(r0);
  1478648:                                         return r0;
  1478649:                                     };
  1478650:                                     r21 = r21.bind(r22)(r20);
  1478651:                                     r20 = r21.sort;
  1478652:                                     r20 = r20.bind(r21)();
  1478653:                                     _env_r18_slot5 = r20;
  1478654:                                     var _closure2_slot3 = r17;
  1478655:                                     r19 = _closure1_slot15;
  1478656:                                     r24 = r19.current;
  1478657:                                     r20 = new Array(0);
  1478658:                                     r23 = _closure2_slot3;
  1478659:                                     r25 = r20;
  1478660:                                     r19 = arraySpread(r26, r25, r24);
  1478661:                                     _closure2_slot3 = r19;
  1478662:                                     r19 = r20.sort;
  1478663:                                     r19 = r19.bind(r20)();
  1478664:                                     _env_r18_slot6 = r19;
  1478665:                                     r19 = _env_r18_slot5;
  1478666:                                     r19 = r19.length;
  1478667:                                     r18 = _env_r18_slot6;
  1478668:                                     r18 = r18.length;
  1478669:                                     r19 = r19 !== r18;
  1478670:                                     if(r19) { _fun38170_ip = 814; continue _fun38170 }
  1478671: case 791:
  1478672:                                     r18 = _closure2_slot8;
  1478673:                                     r21 = _env_r18_slot5;
  1478674:                                     r20 = r21.some;
  1478675:                                     r18 = function(a0, a1) { // Environment: r18
  1478676:                                         r2 = _env_r1_slot6;
  1478677:                                         r1 = a1;
  1478678:                                         r2 = r2[r1];
  1478679:                                         r1 = a0;
  1478680:                                         r0 = r1 !== r2;
  1478681:                                         return r0;
  1478682:                                     };
  1478683:                                     r19 = r20.bind(r21)(r18);
  1478684: case 814:
  1478685:                                     r18 = _closure2_slot8;
  1478686:                                     _env_r18_slot7 = r19;
  1478687:                                     r18 = _env_r18_slot7;
  1478688:                                     if(r18) { _fun38170_ip = 893; continue _fun38170 }
  1478689: case 829:
  1478690:                                     r18 = _closure2_slot9;
  1478691:                                     r18 = _env_r18_slot13;
  1478692:                                     r18 = r18.current;
  1478693:                                     if(!(r18 != r9)) { _fun38170_ip = 893; continue _fun38170 }
  1478694: case 846:
  1478695:                                     r18 = _closure2_slot8;
  1478696:                                     r19 = _closure2_slot9;
  1478697:                                     r19 = _closure1_slot7;
  1478698:                                     r19 = r19.adjustFrequency;
  1478699:                                     r21 = _closure1_slot24;
  1478700:                                     r20 = _env_r18_slot5;
  1478701:                                     r18 = _env_r18_slot4;
  1478702:                                     r18 = r21.bind(r17)(r20, r18);
  1478703:                                     r18 = r19.bind(r16)(r18);
  1478704:                                     _fun38170_ip = 919; continue _fun38170;
  1478705: case 893:
  1478706:                                     r18 = _closure2_slot8;
  1478707:                                     r19 = _closure2_slot9;
  1478708:                                     r20 = _closure1_slot23;
  1478709:                                     r19 = _env_r18_slot5;
  1478710:                                     r18 = _env_r18_slot4;
  1478711:                                     r18 = r20.bind(r16)(r19, r18);
  1478712: case 919:
  1478713:                                     r20 = _closure2_slot8;
  1478714:                                     r18 = _closure2_slot9;
  1478715:                                     r19 = new Array(0);
  1478716:                                     _closure1_slot8 = r19;
  1478717:                                     r19 = async function(a0) { // Original name: _loop, environment: r20
  1478718:                                         r0 = undefined;
  1478719:                                         r2 = undefined;
  1478720:                                         r2 = arguments;
  1478721:                                         r4 = r2;
  1478722:                                         r3 = makeAsyncIterator;
  1478723:                                         r2 = function* (a0) { // Original name: ?anon_2__loop, environment: r2
  1478724:                                             r2 = a0;
  1478725:                                             var _closure2_slot0 = r2;
  1478726:                                             r0 = 0;
  1478727:                                             var _closure2_slot1 = r0;
  1478728:                                             r1 = function* (a0) { // Original name: ?anon_2__loop, environment: r1
  1478729:                                                 _fun39875: for(var _fun39875_ip = 0; ; ) switch(_fun39875_ip) {
  1478730: case 0:
  1478731:                                                     r0 = _closure2_slot1;
  1478732:                                                     r2 = r0;
  1478733:                                                     r4 = 2;
  1478734:                                                     if(!(r0 !== r4)) { _fun39875_ip = 247; continue _fun39875 }
  1478735: case 20:
  1478736:                                                     r0 = arguments[1];
  1478737:                                                     r3 = a0;
  1478738:                                                     r5 = r2;
  1478739:                                                     r6 = 3;
  1478740:                                                     if(!(r5 !== r6)) { _fun39875_ip = 214; continue _fun39875 }
  1478741: case 39: // try_start_0
  1478742:                                                     r2 = r4;
  1478743:                                                     _closure2_slot1 = r4;
  1478744:                                                     r5 = 1;
  1478745:                                                     if(!(r3 !== r5)) { _fun39875_ip = 194; continue _fun39875 }
  1478746: case 56:
  1478747:                                                     if(!(r3 !== r4)) { _fun39875_ip = 175; continue _fun39875 }
  1478748: case 60:
  1478749:                                                     r10 = _closure2_slot0;
  1478750:                                                     var _closure2_slot0 = r10;
  1478751:                                                     r9 = _closure1_slot4;
  1478752:                                                     r8 = r9.has;
  1478753:                                                     r8 = r8.bind(r9)(r10);
  1478754:                                                     if(!r8) { _fun39875_ip = 160; continue _fun39875 }
  1478755: case 99:
  1478756:                                                     r8 = _closure0_slot10;
  1478757:                                                     r11 = r8.getUpdates;
  1478758:                                                     r8 = _closure1_slot11;
  1478759:                                                     r10 = r8.name;
  1478760:                                                     r8 = _closure1_slot11;
~~~

## 2. Whole-bundle reference census

These counts locate references throughout the bundle. Each row includes the nearest reconstructed function marker and the exact source line. Definitions, prop names, and call sites are all counted; inspect the full windows above before classifying a setting.

### adjustFrequency — 6 exact line hit(s)

| Source line | Nearest function marker | Exact line |
|---:|---|---|
| 530,579 | line 530579: r3 = function(a0) { // Original name: adjustFrequency, environment: r4 | r3 = function(a0) { // Original name: adjustFrequency, environment: r4 |
| 530,626 | line 530579: r3 = function(a0) { // Original name: adjustFrequency, environment: r4 | r1 = r2.adjustFrequency; |
| 530,633 | line 530579: r3 = function(a0) { // Original name: adjustFrequency, environment: r4 | r7['adjustFrequency'] = r3; |
| 1,470,487 | no nearby Original name marker | r7 = r7.adjustFrequency; |
| 1,478,396 | no nearby Original name marker | r6 = r6.adjustFrequency; |
| 1,478,698 | line 1478439: r1 = function* (a0) { // Original name: ?anon_0_, environment: r1 | r19 = r19.adjustFrequency; |

### setSensorEnabled — 19 exact line hit(s)

| Source line | Nearest function marker | Exact line |
|---:|---|---|
| 570,441 | line 570441: r11 = function(a0, a1, a2) { // Original name: setSensorEnabled, environment: r3 | r11 = function(a0, a1, a2) { // Original name: setSensorEnabled, environment: r3 |
| 570,528 | line 570441: r11 = function(a0, a1, a2) { // Original name: setSensorEnabled, environment: r3 | r6['setSensorEnabled'] = r11; |
| 1,165,999 | line 1165993: r2 = function(a0) { // Original name: SensorItem, environment: r3 | r4 = r2.setSensorEnabled; |
| 1,168,317 | line 1168180: r6 = function() { // Original name: onPress, environment: r6 | r2 = {'asterisk': null, 'item': null, 'isSensorEnabled': null, 'setSensorEnabled': null, 'accentColor': null}; |
| 1,168,332 | line 1168332: r6 = function(a0) { // Original name: setSensorEnabled, environment: r6 | r6 = function(a0) { // Original name: setSensorEnabled, environment: r6 |
| 1,168,349 | line 1168332: r6 = function(a0) { // Original name: setSensorEnabled, environment: r6 | r4 = r1.setSensorEnabled; |
| 1,168,377 | line 1168332: r6 = function(a0) { // Original name: setSensorEnabled, environment: r6 | r4 = r2.setSensorEnabled; |
| 1,168,396 | line 1168332: r6 = function(a0) { // Original name: setSensorEnabled, environment: r6 | r6 = r6.setSensorEnabled; |
| 1,168,404 | line 1168332: r6 = function(a0) { // Original name: setSensorEnabled, environment: r6 | r4 = r1.setSensorEnabled; |
| 1,435,497 | line 1435486: r5 = function(a0) { // Original name: ItemInternalRightElements, environment: r6 | r6 = r7.setSensorEnabled; |
| 1,450,947 | line 1450898: r30 = function(a0) { // Original name: renderItem, environment: r22 | r4 = {'item': null, 'navigation': null, 'isSensorEnabled': null, 'disabled': null, 'setSensorEnabled': null, 'isRecording': null, 'hasPermission': null, 'requestPermission': null, 'samplingFrequency': null, 'accentColor': null, 'camera': nu |
| 1,450,969 | line 1450969: r13 = function(a0) { // Original name: setSensorEnabled, environment: r10 | r13 = function(a0) { // Original name: setSensorEnabled, environment: r10 |
| 1,451,101 | line 1450969: r13 = function(a0) { // Original name: setSensorEnabled, environment: r10 | r3 = r3.setSensorEnabled; |
| 1,451,203 | line 1451171: r16 = function() { // Original name: onPress, environment: r4 | r4 = r2.setSensorEnabled; |
| 1,451,230 | line 1451171: r16 = function() { // Original name: onPress, environment: r4 | r4 = r2.setSensorEnabled; |
| 1,451,249 | line 1451171: r16 = function() { // Original name: onPress, environment: r4 | r7 = r7.setSensorEnabled; |
| 1,451,257 | line 1451171: r16 = function() { // Original name: onPress, environment: r4 | r4 = r1.setSensorEnabled; |
| 1,453,666 | line 1453659: r11 = function(a0) { // Original name: ItemInternal, environment: r6 | r29 = r8.setSensorEnabled; |
| 1,454,160 | no nearby Original name marker | r12 = {'item': null, 'title': null, 'navigation': null, 'isSensorEnabled': null, 'setSensorEnabled': null, 'isRecording': null, 'hasPermission': null, 'requestPermission': null, 'accentColor': null, 'propText': null, 'isInStudy': null, 'sho |

### getSensorEnabled — 48 exact line hit(s)

| Source line | Nearest function marker | Exact line |
|---:|---|---|
| 569,502 | line 569500: r13 = function() { // Original name: get, environment: r3 | r0 = r0.getSensorEnabled; |
| 569,506 | line 569500: r13 = function() { // Original name: get, environment: r3 | r13 = 'getSensorEnabled'; |
| 670,902 | line 670900: r2 = function(a0) { // Original name: check, environment: r2 | r3 = r1.getSensorEnabled; |
| 672,260 | line 672258: r3 = function() { // Original name: get, environment: r2 | r0 = r0.getSensorEnabled; |
| 672,264 | line 672258: r3 = function() { // Original name: get, environment: r2 | r3 = 'getSensorEnabled'; |
| 672,309 | line 672309: r1 = function(a0, a1) { // Original name: getSensorEnabled | r1 = function(a0, a1) { // Original name: getSensorEnabled |
| 672,330 | line 672309: r1 = function(a0, a1) { // Original name: getSensorEnabled | r2['getSensorEnabled'] = r1; |
| 1,168,326 | line 1168180: r6 = function() { // Original name: onPress, environment: r6 | r9 = r7.getSensorEnabled; |
| 1,185,174 | line 1185099: r41 = function(a0) { // Original name: setValue, environment: r12 | r40 = r36.getSensorEnabled; |
| 1,441,414 | no nearby Original name marker | r61 = r61.getSensorEnabled; |
| 1,441,489 | no nearby Original name marker | r3 = r1.getSensorEnabled; |
| 1,442,415 | no nearby Original name marker | r3 = r2.getSensorEnabled; |
| 1,445,203 | line 1445195: r7 = function(a0, a1) { // Original name: getWatchMessage, environment: r6 | r7 = r4.getSensorEnabled; |
| 1,445,208 | line 1445195: r7 = function(a0, a1) { // Original name: getWatchMessage, environment: r6 | r7 = r4.getSensorEnabled; |
| 1,445,212 | line 1445195: r7 = function(a0, a1) { // Original name: getWatchMessage, environment: r6 | r7 = r4.getSensorEnabled; |
| 1,445,216 | line 1445195: r7 = function(a0, a1) { // Original name: getWatchMessage, environment: r6 | r7 = r4.getSensorEnabled; |
| 1,445,220 | line 1445195: r7 = function(a0, a1) { // Original name: getWatchMessage, environment: r6 | r7 = r4.getSensorEnabled; |
| 1,445,224 | line 1445195: r7 = function(a0, a1) { // Original name: getWatchMessage, environment: r6 | r7 = r4.getSensorEnabled; |
| 1,445,228 | line 1445195: r7 = function(a0, a1) { // Original name: getWatchMessage, environment: r6 | r7 = r4.getSensorEnabled; |
| 1,445,280 | line 1445267: r7 = function(a0, a1) { // Original name: updateWatch, environment: r6 | r8 = r5.getSensorEnabled; |
| 1,445,285 | line 1445267: r7 = function(a0, a1) { // Original name: updateWatch, environment: r6 | r8 = r5.getSensorEnabled; |
| 1,445,289 | line 1445267: r7 = function(a0, a1) { // Original name: updateWatch, environment: r6 | r8 = r5.getSensorEnabled; |
| 1,445,293 | line 1445267: r7 = function(a0, a1) { // Original name: updateWatch, environment: r6 | r8 = r5.getSensorEnabled; |
| 1,445,297 | line 1445267: r7 = function(a0, a1) { // Original name: updateWatch, environment: r6 | r8 = r5.getSensorEnabled; |
| 1,445,301 | line 1445267: r7 = function(a0, a1) { // Original name: updateWatch, environment: r6 | r8 = r5.getSensorEnabled; |
| 1,445,305 | line 1445267: r7 = function(a0, a1) { // Original name: updateWatch, environment: r6 | r8 = r5.getSensorEnabled; |
| 1,447,225 | no nearby Original name marker | r0 = r3.getSensorEnabled; |
| 1,447,271 | no nearby Original name marker | r23 = r3.getSensorEnabled; |
| 1,449,569 | line 1449340: r1 = function* (a0, a1) { // Original name: ?anon_0_, environment: r1 | r9 = r3.getSensorEnabled; |
| 1,449,572 | line 1449340: r1 = function* (a0, a1) { // Original name: ?anon_0_, environment: r1 | r9 = r3.getSensorEnabled; |
| 1,449,575 | line 1449340: r1 = function* (a0, a1) { // Original name: ?anon_0_, environment: r1 | r7 = r3.getSensorEnabled; |
| 1,449,578 | line 1449340: r1 = function* (a0, a1) { // Original name: ?anon_0_, environment: r1 | r9 = r3.getSensorEnabled; |
| 1,449,581 | line 1449340: r1 = function* (a0, a1) { // Original name: ?anon_0_, environment: r1 | r9 = r3.getSensorEnabled; |
| 1,449,584 | line 1449340: r1 = function* (a0, a1) { // Original name: ?anon_0_, environment: r1 | r9 = r3.getSensorEnabled; |
| 1,449,587 | line 1449340: r1 = function* (a0, a1) { // Original name: ?anon_0_, environment: r1 | r9 = r3.getSensorEnabled; |
| 1,449,636 | line 1449340: r1 = function* (a0, a1) { // Original name: ?anon_0_, environment: r1 | r31 = r3.getSensorEnabled; |
| 1,449,827 | no nearby Original name marker | r36 = r3.getSensorEnabled; |
| 1,449,831 | no nearby Original name marker | r36 = r3.getSensorEnabled; |
| 1,450,057 | no nearby Original name marker | r3 = r2.getSensorEnabled; |
| 1,450,952 | line 1450898: r30 = function(a0) { // Original name: renderItem, environment: r22 | r14 = r11.getSensorEnabled; |
| 1,451,011 | line 1450969: r13 = function(a0) { // Original name: setSensorEnabled, environment: r10 | r4 = r1.getSensorEnabled; |
| 1,452,973 | line 1452968: r7 = function(a0) { // Original name: getWatchBadState, environment: r6 | r4 = r3.getSensorEnabled; |
| 1,452,979 | line 1452968: r7 = function(a0) { // Original name: getWatchBadState, environment: r6 | r6 = r3.getSensorEnabled; |
| 1,452,985 | line 1452968: r7 = function(a0) { // Original name: getWatchBadState, environment: r6 | r6 = r3.getSensorEnabled; |
| 1,452,991 | line 1452968: r7 = function(a0) { // Original name: getWatchBadState, environment: r6 | r6 = r3.getSensorEnabled; |
| 1,452,997 | line 1452968: r7 = function(a0) { // Original name: getWatchBadState, environment: r6 | r6 = r3.getSensorEnabled; |
| 1,453,003 | line 1452968: r7 = function(a0) { // Original name: getWatchBadState, environment: r6 | r6 = r3.getSensorEnabled; |
| 1,453,009 | line 1452968: r7 = function(a0) { // Original name: getWatchBadState, environment: r6 | r4 = r3.getSensorEnabled; |

### setSensorSpeed — 10 exact line hit(s)

| Source line | Nearest function marker | Exact line |
|---:|---|---|
| 570,529 | line 570529: r11 = function(a0, a1, a2) { // Original name: setSensorSpeed | r11 = function(a0, a1, a2) { // Original name: setSensorSpeed |
| 570,561 | line 570529: r11 = function(a0, a1, a2) { // Original name: setSensorSpeed | r6['setSensorSpeed'] = r11; |
| 1,176,474 | line 1176465: r7 = function(a0) { // Original name: setValue, environment: r13 | r2 = r2.setSensorSpeed; |
| 1,176,482 | line 1176465: r7 = function(a0) { // Original name: setValue, environment: r13 | r4 = r2.setSensorSpeed; |
| 1,176,520 | line 1176513: r10 = function(a0) { // Original name: setValue, environment: r13 | r4 = r1.setSensorSpeed; |
| 1,176,551 | line 1176544: r9 = function(a0) { // Original name: setValue, environment: r13 | r4 = r1.setSensorSpeed; |
| 1,176,582 | line 1176575: r8 = function(a0) { // Original name: setValue, environment: r13 | r4 = r1.setSensorSpeed; |
| 1,176,634 | line 1176627: r13 = function(a0) { // Original name: setValue, environment: r13 | r4 = r1.setSensorSpeed; |
| 1,184,349 | line 1184342: r53 = function(a0) { // Original name: setValue, environment: r12 | r4 = r1.setSensorSpeed; |
| 1,184,374 | line 1184342: r53 = function(a0) { // Original name: setValue, environment: r12 | r3 = r1.setSensorSpeed; |

### getSensorSpeed — 27 exact line hit(s)

| Source line | Nearest function marker | Exact line |
|---:|---|---|
| 569,513 | line 569511: r13 = function() { // Original name: get, environment: r3 | r0 = r0.getSensorSpeed; |
| 569,517 | line 569511: r13 = function() { // Original name: get, environment: r3 | r13 = 'getSensorSpeed'; |
| 570,408 | line 570379: r11 = function(a0) { // Original name: getAllSensorSpeeds, environment: r3 | r3 = r3.getSensorSpeed; |
| 670,957 | line 670955: r3 = function(a0) { // Original name: check, environment: r1 | r4 = r2.getSensorSpeed; |
| 670,971 | line 670967: r3 = function(a0) { // Original name: current, environment: r1 | r4 = r1.getSensorSpeed; |
| 670,984 | line 670982: r3 = function(a0) { // Original name: check, environment: r1 | r4 = r2.getSensorSpeed; |
| 670,998 | line 670994: r3 = function(a0) { // Original name: current, environment: r1 | r4 = r1.getSensorSpeed; |
| 672,271 | line 672269: r3 = function() { // Original name: get, environment: r2 | r0 = r0.getSensorSpeed; |
| 672,275 | line 672269: r3 = function() { // Original name: get, environment: r2 | r3 = 'getSensorSpeed'; |
| 672,331 | line 672331: r1 = function(a0, a1) { // Original name: getSensorSpeed | r1 = function(a0, a1) { // Original name: getSensorSpeed |
| 672,462 | line 672331: r1 = function(a0, a1) { // Original name: getSensorSpeed | r2['getSensorSpeed'] = r1; |
| 1,176,437 | line 1176428: r2 = function(a0) { // Original name: SamplingFrequencyView, environment: r3 | r4 = r1.getSensorSpeed; |
| 1,176,441 | line 1176428: r2 = function(a0) { // Original name: SamplingFrequencyView, environment: r3 | r4 = r1.getSensorSpeed; |
| 1,176,444 | line 1176428: r2 = function(a0) { // Original name: SamplingFrequencyView, environment: r3 | r4 = r1.getSensorSpeed; |
| 1,176,447 | line 1176428: r2 = function(a0) { // Original name: SamplingFrequencyView, environment: r3 | r4 = r1.getSensorSpeed; |
| 1,176,450 | line 1176428: r2 = function(a0) { // Original name: SamplingFrequencyView, environment: r3 | r2 = r1.getSensorSpeed; |
| 1,181,671 | line 1181634: r5 = function(a0) { // Original name: RenderSectionInternal, environment: r3 | r1 = r4.getSensorSpeed; |
| 1,436,306 | line 1436265: r5 = function(a0) { // Original name: CameraIcon, environment: r6 | r11 = r8.getSensorSpeed; |
| 1,441,515 | no nearby Original name marker | r6 = r5.getSensorSpeed; |
| 1,441,525 | no nearby Original name marker | r6 = r5.getSensorSpeed; |
| 1,441,656 | no nearby Original name marker | r64 = r63.getSensorSpeed; |
| 1,441,665 | no nearby Original name marker | r62 = r62.getSensorSpeed; |
| 1,441,865 | no nearby Original name marker | r61 = r60.getSensorSpeed; |
| 1,442,507 | no nearby Original name marker | r62 = r62.getSensorSpeed; |
| 1,442,522 | no nearby Original name marker | r62 = r62.getSensorSpeed; |
| 1,447,230 | no nearby Original name marker | r5 = r3.getSensorSpeed; |
| 1,451,410 | line 1451302: r1 = function* () { // Original name: ?anon_0_requestPermission, environment: r1 | r13 = r11.getSensorSpeed; |

### setCameraMode — 4 exact line hit(s)

| Source line | Nearest function marker | Exact line |
|---:|---|---|
| 571,844 | line 571844: r11 = function(a0, a1) { // Original name: setCameraMode | r11 = function(a0, a1) { // Original name: setCameraMode |
| 571,853 | line 571844: r11 = function(a0, a1) { // Original name: setCameraMode | r6['setCameraMode'] = r11; |
| 1,184,646 | line 1184644: r58 = function(a0) { // Original name: setValue, environment: r12 | r6 = r2.setCameraMode; |
| 1,184,682 | line 1184644: r58 = function(a0) { // Original name: setValue, environment: r12 | r2 = r1.setCameraMode; |

### setCameraFps — 4 exact line hit(s)

| Source line | Nearest function marker | Exact line |
|---:|---|---|
| 571,873 | line 571873: r11 = function(a0, a1) { // Original name: setCameraFps | r11 = function(a0, a1) { // Original name: setCameraFps |
| 571,882 | line 571873: r11 = function(a0, a1) { // Original name: setCameraFps | r6['setCameraFps'] = r11; |
| 1,184,789 | line 1184758: r47 = function(a0) { // Original name: setValue, environment: r12 | r7 = r6.setCameraFps; |
| 1,184,803 | line 1184758: r47 = function(a0) { // Original name: setValue, environment: r12 | r2 = r1.setCameraFps; |

### setCameraDepth — 4 exact line hit(s)

| Source line | Nearest function marker | Exact line |
|---:|---|---|
| 571,902 | line 571902: r11 = function(a0, a1) { // Original name: setCameraDepth | r11 = function(a0, a1) { // Original name: setCameraDepth |
| 571,911 | line 571902: r11 = function(a0, a1) { // Original name: setCameraDepth | r6['setCameraDepth'] = r11; |
| 1,184,943 | line 1184941: r52 = function(a0) { // Original name: setValue, environment: r12 | r6 = r3.setCameraDepth; |
| 1,184,964 | line 1184941: r52 = function(a0) { // Original name: setValue, environment: r12 | r2 = r1.setCameraDepth; |

### setImageQuality — 4 exact line hit(s)

| Source line | Nearest function marker | Exact line |
|---:|---|---|
| 571,815 | line 571815: r11 = function(a0, a1) { // Original name: setImageQuality | r11 = function(a0, a1) { // Original name: setImageQuality |
| 571,824 | line 571815: r11 = function(a0, a1) { // Original name: setImageQuality | r6['setImageQuality'] = r11; |
| 1,184,565 | line 1184563: r58 = function(a0) { // Original name: setValue, environment: r12 | r6 = r2.setImageQuality; |
| 1,184,607 | line 1184563: r58 = function(a0) { // Original name: setValue, environment: r12 | r2 = r1.setImageQuality; |

### setIntervalTone — 11 exact line hit(s)

| Source line | Nearest function marker | Exact line |
|---:|---|---|
| 571,699 | line 571699: r11 = function(a0, a1) { // Original name: setIntervalTone | r11 = function(a0, a1) { // Original name: setIntervalTone |
| 571,708 | line 571699: r11 = function(a0, a1) { // Original name: setIntervalTone | r6['setIntervalTone'] = r11; |
| 571,728 | line 571728: r11 = function(a0, a1) { // Original name: setIntervalToneSeconds | r11 = function(a0, a1) { // Original name: setIntervalToneSeconds |
| 571,737 | line 571728: r11 = function(a0, a1) { // Original name: setIntervalToneSeconds | r6['setIntervalToneSeconds'] = r11; |
| 571,757 | line 571757: r11 = function(a0, a1) { // Original name: setIntervalToneType | r11 = function(a0, a1) { // Original name: setIntervalToneType |
| 571,766 | line 571757: r11 = function(a0, a1) { // Original name: setIntervalToneType | r6['setIntervalToneType'] = r11; |
| 1,185,466 | line 1185446: r33 = function(a0) { // Original name: onSubmit, environment: r12 | r3 = r3.setIntervalToneSeconds; |
| 1,185,620 | line 1185615: r46 = function(a0) { // Original name: setValue, environment: r12 | r5 = r4.setIntervalTone; |
| 1,185,637 | line 1185615: r46 = function(a0) { // Original name: setValue, environment: r12 | r2 = r1.setIntervalTone; |
| 1,185,697 | line 1185695: r45 = function(a0) { // Original name: setValue, environment: r12 | r3 = r1.setIntervalToneType; |
| 1,185,731 | line 1185716: r40 = function(a0) { // Original name: onChange, environment: r12 | r4 = r4.setIntervalToneSeconds; |

### setIntervalToneSeconds — 4 exact line hit(s)

| Source line | Nearest function marker | Exact line |
|---:|---|---|
| 571,728 | line 571728: r11 = function(a0, a1) { // Original name: setIntervalToneSeconds | r11 = function(a0, a1) { // Original name: setIntervalToneSeconds |
| 571,737 | line 571728: r11 = function(a0, a1) { // Original name: setIntervalToneSeconds | r6['setIntervalToneSeconds'] = r11; |
| 1,185,466 | line 1185446: r33 = function(a0) { // Original name: onSubmit, environment: r12 | r3 = r3.setIntervalToneSeconds; |
| 1,185,731 | line 1185716: r40 = function(a0) { // Original name: onChange, environment: r12 | r4 = r4.setIntervalToneSeconds; |

### setIntervalToneType — 3 exact line hit(s)

| Source line | Nearest function marker | Exact line |
|---:|---|---|
| 571,757 | line 571757: r11 = function(a0, a1) { // Original name: setIntervalToneType | r11 = function(a0, a1) { // Original name: setIntervalToneType |
| 571,766 | line 571757: r11 = function(a0, a1) { // Original name: setIntervalToneType | r6['setIntervalToneType'] = r11; |
| 1,185,697 | line 1185695: r45 = function(a0) { // Original name: setValue, environment: r12 | r3 = r1.setIntervalToneType; |

### playIntervalTone — 6 exact line hit(s)

| Source line | Nearest function marker | Exact line |
|---:|---|---|
| 1,185,673 | line 1185671: r49 = function() { // Original name: onPress, environment: r12 | r2 = r1.playIntervalTone; |
| 1,319,845 | line 1319845: r3 = function(a0) { // Original name: playIntervalTone, environment: r2 | r3 = function(a0) { // Original name: playIntervalTone, environment: r2 |
| 1,319,862 | line 1319845: r3 = function(a0) { // Original name: playIntervalTone, environment: r2 | r6['playIntervalTone'] = r3; |
| 1,441,457 | no nearby Original name marker | r2 = r1.playIntervalTone; |
| 1,470,147 | no nearby Original name marker | r7 = r6.playIntervalTone; |
| 1,525,367 | line 1525364: r17 = function(a0) { // Original name: onChange, environment: r16 | r1 = r1.playIntervalTone; |

### getIntervalTone — 12 exact line hit(s)

| Source line | Nearest function marker | Exact line |
|---:|---|---|
| 571,680 | line 571680: r11 = function(a0) { // Original name: getIntervalTone | r11 = function(a0) { // Original name: getIntervalTone |
| 571,698 | line 571680: r11 = function(a0) { // Original name: getIntervalTone | r6['getIntervalTone'] = r11; |
| 571,709 | line 571709: r11 = function(a0) { // Original name: getIntervalToneSeconds | r11 = function(a0) { // Original name: getIntervalToneSeconds |
| 571,727 | line 571709: r11 = function(a0) { // Original name: getIntervalToneSeconds | r6['getIntervalToneSeconds'] = r11; |
| 571,738 | line 571738: r11 = function(a0) { // Original name: getIntervalToneType | r11 = function(a0) { // Original name: getIntervalToneType |
| 571,756 | line 571738: r11 = function(a0) { // Original name: getIntervalToneType | r6['getIntervalToneType'] = r11; |
| 1,181,760 | line 1181634: r5 = function(a0) { // Original name: RenderSectionInternal, environment: r3 | r1 = r4.getIntervalTone; |
| 1,181,762 | line 1181634: r5 = function(a0) { // Original name: RenderSectionInternal, environment: r3 | r1 = r4.getIntervalToneSeconds; |
| 1,181,765 | line 1181634: r5 = function(a0) { // Original name: RenderSectionInternal, environment: r3 | r6 = r4.getIntervalToneType; |
| 1,441,423 | no nearby Original name marker | r59 = r59.getIntervalTone; |
| 1,441,431 | no nearby Original name marker | r61 = r59.getIntervalToneSeconds; |
| 1,441,436 | no nearby Original name marker | r61 = r59.getIntervalToneType; |

### getIntervalToneSeconds — 4 exact line hit(s)

| Source line | Nearest function marker | Exact line |
|---:|---|---|
| 571,709 | line 571709: r11 = function(a0) { // Original name: getIntervalToneSeconds | r11 = function(a0) { // Original name: getIntervalToneSeconds |
| 571,727 | line 571709: r11 = function(a0) { // Original name: getIntervalToneSeconds | r6['getIntervalToneSeconds'] = r11; |
| 1,181,762 | line 1181634: r5 = function(a0) { // Original name: RenderSectionInternal, environment: r3 | r1 = r4.getIntervalToneSeconds; |
| 1,441,431 | no nearby Original name marker | r61 = r59.getIntervalToneSeconds; |

### getIntervalToneType — 4 exact line hit(s)

| Source line | Nearest function marker | Exact line |
|---:|---|---|
| 571,738 | line 571738: r11 = function(a0) { // Original name: getIntervalToneType | r11 = function(a0) { // Original name: getIntervalToneType |
| 571,756 | line 571738: r11 = function(a0) { // Original name: getIntervalToneType | r6['getIntervalToneType'] = r11; |
| 1,181,765 | line 1181634: r5 = function(a0) { // Original name: RenderSectionInternal, environment: r3 | r6 = r4.getIntervalToneType; |
| 1,441,436 | no nearby Original name marker | r61 = r59.getIntervalToneType; |

### getAudioIndicator — 5 exact line hit(s)

| Source line | Nearest function marker | Exact line |
|---:|---|---|
| 571,651 | line 571651: r11 = function(a0) { // Original name: getAudioIndicator | r11 = function(a0) { // Original name: getAudioIndicator |
| 571,669 | line 571651: r11 = function(a0) { // Original name: getAudioIndicator | r6['getAudioIndicator'] = r11; |
| 1,181,758 | line 1181634: r5 = function(a0) { // Original name: RenderSectionInternal, environment: r3 | r1 = r4.getAudioIndicator; |
| 1,441,403 | no nearby Original name marker | r59 = r59.getAudioIndicator; |
| 1,444,700 | line 1444412: r1 = function* () { // Original name: ?anon_0_, environment: r1 | r10 = r9.getAudioIndicator; |

### setAudioIndicator — 4 exact line hit(s)

| Source line | Nearest function marker | Exact line |
|---:|---|---|
| 571,670 | line 571670: r11 = function(a0, a1) { // Original name: setAudioIndicator | r11 = function(a0, a1) { // Original name: setAudioIndicator |
| 571,679 | line 571670: r11 = function(a0, a1) { // Original name: setAudioIndicator | r6['setAudioIndicator'] = r11; |
| 1,185,511 | line 1185506: r34 = function(a0) { // Original name: setValue, environment: r12 | r5 = r4.setAudioIndicator; |
| 1,185,528 | line 1185506: r34 = function(a0) { // Original name: setValue, environment: r12 | r2 = r1.setAudioIndicator; |

### getCheckpoint — 21 exact line hit(s)

| Source line | Nearest function marker | Exact line |
|---:|---|---|
| 573,019 | line 573019: r8 = function(a0) { // Original name: getCheckpoint | r8 = function(a0) { // Original name: getCheckpoint |
| 573,037 | line 573019: r8 = function(a0) { // Original name: getCheckpoint | r6['getCheckpoint'] = r8; |
| 573,058 | line 573058: r8 = function(a0) { // Original name: getCheckpointHours | r8 = function(a0) { // Original name: getCheckpointHours |
| 573,076 | line 573058: r8 = function(a0) { // Original name: getCheckpointHours | r6['getCheckpointHours'] = r8; |
| 573,097 | line 573097: r8 = function(a0) { // Original name: getCheckpointMode | r8 = function(a0) { // Original name: getCheckpointMode |
| 573,115 | line 573097: r8 = function(a0) { // Original name: getCheckpointMode | r6['getCheckpointMode'] = r8; |
| 573,126 | line 573126: r8 = function(a0) { // Original name: getCheckpointScheduleLabel, environment: r3 | r8 = function(a0) { // Original name: getCheckpointScheduleLabel, environment: r3 |
| 573,181 | line 573126: r8 = function(a0) { // Original name: getCheckpointScheduleLabel, environment: r3 | r6['getCheckpointScheduleLabel'] = r8; |
| 1,174,053 | line 1174053: r2 = function() { // Original name: getCheckpointIntervalOptions, environment: r3 | r2 = function() { // Original name: getCheckpointIntervalOptions, environment: r3 |
| 1,174,086 | line 1174086: r2 = function() { // Original name: getCheckpointModeOptions, environment: r3 | r2 = function() { // Original name: getCheckpointModeOptions, environment: r3 |
| 1,181,682 | line 1181634: r5 = function(a0) { // Original name: RenderSectionInternal, environment: r3 | r0 = r4.getCheckpoint; |
| 1,181,684 | line 1181634: r5 = function(a0) { // Original name: RenderSectionInternal, environment: r3 | r0 = r4.getCheckpointHours; |
| 1,181,686 | line 1181634: r5 = function(a0) { // Original name: RenderSectionInternal, environment: r3 | r0 = r4.getCheckpointMode; |
| 1,442,531 | no nearby Original name marker | r60 = r59.getCheckpoint; |
| 1,442,541 | no nearby Original name marker | r61 = r60.getCheckpointHours; |
| 1,442,549 | no nearby Original name marker | r59 = r59.getCheckpointMode; |
| 1,442,594 | no nearby Original name marker | r61 = r60.getCheckpointHours; |
| 1,447,245 | no nearby Original name marker | r0 = r3.getCheckpoint; |
| 1,449,871 | no nearby Original name marker | r0 = r3.getCheckpointHours; |
| 1,449,873 | no nearby Original name marker | r21 = r3.getCheckpointMode; |
| 1,449,905 | no nearby Original name marker | r0 = r3.getCheckpointScheduleLabel; |

### getCheckpointHours — 6 exact line hit(s)

| Source line | Nearest function marker | Exact line |
|---:|---|---|
| 573,058 | line 573058: r8 = function(a0) { // Original name: getCheckpointHours | r8 = function(a0) { // Original name: getCheckpointHours |
| 573,076 | line 573058: r8 = function(a0) { // Original name: getCheckpointHours | r6['getCheckpointHours'] = r8; |
| 1,181,684 | line 1181634: r5 = function(a0) { // Original name: RenderSectionInternal, environment: r3 | r0 = r4.getCheckpointHours; |
| 1,442,541 | no nearby Original name marker | r61 = r60.getCheckpointHours; |
| 1,442,594 | no nearby Original name marker | r61 = r60.getCheckpointHours; |
| 1,449,871 | no nearby Original name marker | r0 = r3.getCheckpointHours; |

### getCheckpointMode — 6 exact line hit(s)

| Source line | Nearest function marker | Exact line |
|---:|---|---|
| 573,097 | line 573097: r8 = function(a0) { // Original name: getCheckpointMode | r8 = function(a0) { // Original name: getCheckpointMode |
| 573,115 | line 573097: r8 = function(a0) { // Original name: getCheckpointMode | r6['getCheckpointMode'] = r8; |
| 1,174,086 | line 1174086: r2 = function() { // Original name: getCheckpointModeOptions, environment: r3 | r2 = function() { // Original name: getCheckpointModeOptions, environment: r3 |
| 1,181,686 | line 1181634: r5 = function(a0) { // Original name: RenderSectionInternal, environment: r3 | r0 = r4.getCheckpointMode; |
| 1,442,549 | no nearby Original name marker | r59 = r59.getCheckpointMode; |
| 1,449,873 | no nearby Original name marker | r21 = r3.getCheckpointMode; |

### getCameraMode — 8 exact line hit(s)

| Source line | Nearest function marker | Exact line |
|---:|---|---|
| 571,825 | line 571825: r11 = function(a0) { // Original name: getCameraMode | r11 = function(a0) { // Original name: getCameraMode |
| 571,843 | line 571825: r11 = function(a0) { // Original name: getCameraMode | r6['getCameraMode'] = r11; |
| 1,174,253 | line 1174253: r2 = function() { // Original name: getCameraModeOptions, environment: r3 | r2 = function() { // Original name: getCameraModeOptions, environment: r3 |
| 1,174,274 | line 1174274: r2 = function() { // Original name: getCameraModeValMap, environment: r3 | r2 = function() { // Original name: getCameraModeValMap, environment: r3 |
| 1,181,715 | line 1181634: r5 = function(a0) { // Original name: RenderSectionInternal, environment: r3 | r1 = r4.getCameraMode; |
| 1,440,680 | line 1440587: r1 = function* (a0, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10) { // Original name: ?anon_2_runRecordingStart, environment: r1 | r60 = r59.getCameraMode; |
| 1,451,421 | line 1451302: r1 = function* () { // Original name: ?anon_0_requestPermission, environment: r1 | r13 = r11.getCameraMode; |
| 1,451,439 | line 1451302: r1 = function* () { // Original name: ?anon_0_requestPermission, environment: r1 | r13 = r11.getCameraMode; |

### getCameraFps — 5 exact line hit(s)

| Source line | Nearest function marker | Exact line |
|---:|---|---|
| 571,854 | line 571854: r11 = function(a0) { // Original name: getCameraFps | r11 = function(a0) { // Original name: getCameraFps |
| 571,872 | line 571854: r11 = function(a0) { // Original name: getCameraFps | r6['getCameraFps'] = r11; |
| 1,174,311 | line 1174311: r2 = function(a0) { // Original name: getCameraFpsLabel, environment: r3 | r2 = function(a0) { // Original name: getCameraFpsLabel, environment: r3 |
| 1,181,718 | line 1181634: r5 = function(a0) { // Original name: RenderSectionInternal, environment: r3 | r1 = r4.getCameraFps; |
| 1,451,444 | line 1451302: r1 = function* () { // Original name: ?anon_0_requestPermission, environment: r1 | r13 = r11.getCameraFps; |

### getCameraDepth — 5 exact line hit(s)

| Source line | Nearest function marker | Exact line |
|---:|---|---|
| 571,883 | line 571883: r11 = function(a0) { // Original name: getCameraDepth | r11 = function(a0) { // Original name: getCameraDepth |
| 571,901 | line 571883: r11 = function(a0) { // Original name: getCameraDepth | r6['getCameraDepth'] = r11; |
| 1,181,720 | line 1181634: r5 = function(a0) { // Original name: RenderSectionInternal, environment: r3 | r1 = r4.getCameraDepth; |
| 1,451,447 | line 1451302: r1 = function* () { // Original name: ?anon_0_requestPermission, environment: r1 | r13 = r11.getCameraDepth; |
| 1,530,482 | line 1530066: r4 = function(a0) { // Original name: SensorSettings, environment: r2 | r8 = r6.getCameraDepth; |

### getImageQuality — 6 exact line hit(s)

| Source line | Nearest function marker | Exact line |
|---:|---|---|
| 571,796 | line 571796: r11 = function(a0) { // Original name: getImageQuality | r11 = function(a0) { // Original name: getImageQuality |
| 571,814 | line 571796: r11 = function(a0) { // Original name: getImageQuality | r6['getImageQuality'] = r11; |
| 1,174,201 | line 1174201: r2 = function() { // Original name: getImageQualityOptions, environment: r3 | r2 = function() { // Original name: getImageQualityOptions, environment: r3 |
| 1,174,227 | line 1174227: r2 = function() { // Original name: getImageQualityValMap, environment: r3 | r2 = function() { // Original name: getImageQualityValMap, environment: r3 |
| 1,181,713 | line 1181634: r5 = function(a0) { // Original name: RenderSectionInternal, environment: r3 | r1 = r4.getImageQuality; |
| 1,447,216 | no nearby Original name marker | r0 = r3.getImageQuality; |

### checkpoint — 118 exact line hit(s)

| Source line | Nearest function marker | Exact line |
|---:|---|---|
| 504,296 | line 504285: r1 = function(a0, a1) { // Original name: getOrCreate, environment: r2 | r1 = {'checkpoints': null, 'listeners': null, 'aggregateReady': false, 'pendingUpFlip': null, 'sticky': null}; |
| 504,349 | line 504345: r1 = function(a0) { // Original name: computeAggregate | r1 = r0.checkpoints; |
| 504,354 | line 504345: r1 = function(a0) { // Original name: computeAggregate | r1 = r0.checkpoints; |
| 504,509 | line 504499: r1 = function(a0, a1) { // Original name: isSoleBlocker | r1 = r0.checkpoints; |
| 504,515 | line 504499: r1 = function(a0, a1) { // Original name: isSoleBlocker | r6 = r0.checkpoints; |
| 504,523 | line 504499: r1 = function(a0, a1) { // Original name: isSoleBlocker | r6 = r0.checkpoints; |
| 504,631 | line 504604: r1 = function(a0, a1, a2, a3) { // Original name: registerCheckpoint, environment: r2 | r9 = r2.checkpoints; |
| 504,645 | line 504604: r1 = function(a0, a1, a2, a3) { // Original name: registerCheckpoint, environment: r2 | r6 = r2.checkpoints; |
| 504,672 | line 504604: r1 = function(a0, a1, a2, a3) { // Original name: registerCheckpoint, environment: r2 | r8 = r6.checkpoints; |
| 504,726 | line 504604: r1 = function(a0, a1, a2, a3) { // Original name: registerCheckpoint, environment: r2 | r7 = r6.checkpoints; |
| 504,758 | line 504604: r1 = function(a0, a1, a2, a3) { // Original name: registerCheckpoint, environment: r2 | r7 = r6.checkpoints; |
| 504,810 | line 504792: r1 = function(a0, a1, a2, a3) { // Original name: updateCheckpoint, environment: r2 | r8 = r4.checkpoints; |
| 504,903 | line 504890: r1 = function(a0, a1) { // Original name: hasAnyCheckpoints, environment: r2 | r3 = r3.checkpoints; |
| 504,927 | line 504912: r1 = function(a0, a1, a2) { // Original name: subscribe, environment: r2 | r2 = {'checkpoints': null, 'listeners': null, 'aggregateReady': false, 'pendingUpFlip': null, 'sticky': null}; |
| 504,972 | line 504912: r1 = function(a0, a1, a2) { // Original name: subscribe, environment: r2 | r7 = r6.checkpoints; |
| 565,330 | line 565207: r2 = function() { // Original name: get, environment: r3 | r1 = {'startRecording': 'Start Recording', 'end': 'End', 'endRecording': 'End Recording', 'paused': 'Paused', 'seconds': 'seconds', 'note': 'Note:', 'httpPush': 'HTTP Push', 'httpPushDataDropped': 'HTTP Push: Data Dropped', 'skipWriting': ' |
| 565,336 | line 565207: r2 = function() { // Original name: get, environment: r3 | r1 = {'language': 'Language', 'troubleshooting': 'For troubleshooting, tap to visit tszheichoi.com/sensorloggerhelp', 'resetToDefaults': 'Reset to Defaults', 'restoreSettingsTitle': 'Restore Settings to Defaults', 'restoreSettingsMessage':  |
| 565,339 | line 565207: r2 = function() { // Original name: get, environment: r3 | r3 = {'recordingMechanism': 'Recording Mechanism', 'recordingWorkflow': 'Recording Workflow', 'timestamps': 'Timestamps', 'clock': 'Clock', 'microphone': 'Microphone', 'location': 'Location', 'bluetooth': 'Bluetooth', 'customDecoders': 'Cus |
| 565,349 | line 565207: r2 = function() { // Original name: get, environment: r3 | r3 = {'checkpoint': 'Enable Checkpoint', 'checkpointSubtitle': 'Recordings will be automatically chunked at the specified interval, with no interruption.', 'interval': 'Interval', 'hour': '1 hour', 'hours': '{{value}} hours', 'backupCallout |
| 565,611 | line 565207: r2 = function() { // Original name: get, environment: r3 | r1 = {'startRecording': 'Iniciar Grabación', 'end': 'Fin', 'endRecording': 'Fin grabación', 'paused': 'Pausado', 'seconds': 'segundos', 'note': 'Nota:', 'httpPush': 'HTTP Push', 'httpPushDataDropped': 'HTTP Push: Datos descartados', 'skipWr |
| 565,617 | line 565207: r2 = function() { // Original name: get, environment: r3 | r1 = {'language': 'Idioma', 'troubleshooting': 'Para solucionar problemas, toca para visitar tszheichoi.com/sensorloggerhelp', 'resetToDefaults': 'Restablecer', 'restoreSettingsTitle': 'Restaurar ajustes predeterminados', 'restoreSettingsMe |
| 565,620 | line 565207: r2 = function() { // Original name: get, environment: r3 | r3 = {'recordingMechanism': 'Mecanismo de Grabación', 'recordingWorkflow': 'Flujo de Grabación', 'timestamps': 'Tiempo', 'clock': 'Reloj', 'microphone': 'Micrófono', 'location': 'Ubicación', 'bluetooth': 'Bluetooth', 'customDecoders': 'Deco |
| 565,630 | line 565207: r2 = function() { // Original name: get, environment: r3 | r3 = {'checkpoint': 'Activar Checkpoint', 'checkpointSubtitle': 'Las grabaciones se dividirán automáticamente en el intervalo especificado, sin interrupción.', 'interval': 'Intervalo', 'hour': '1 hora', 'hours': '{{value}} horas', 'backupCa |
| 565,896 | no nearby Original name marker | r1 = {'startRecording': '开始记录', 'end': '结束', 'endRecording': '结束记录', 'paused': '已暂停', 'seconds': '秒', 'note': '注意：', 'httpPush': 'HTTP 推送', 'httpPushDataDropped': 'HTTP 推送：数据已丢弃', 'skipWriting': '仅串流，不在本地保存记录', 'mqtt': 'MQTT', 'mqttPush': ' |
| 565,902 | no nearby Original name marker | r1 = {'language': '语言', 'troubleshooting': '如需故障排除，点击访问 tszheichoi.com/sensorloggerhelp', 'resetToDefaults': '重置为预设值', 'restoreSettingsTitle': '恢复默认设置', 'restoreSettingsMessage': '确定要将所有设置恢复为默认值吗？已收集的数据不会受到影响。', 'restore': '恢复', 'sendPhotos |
| 565,905 | no nearby Original name marker | r3 = {'recordingMechanism': '记录机制', 'recordingWorkflow': '记录工作流', 'timestamps': '时间戳', 'clock': '时钟', 'microphone': '麦克风', 'location': '位置', 'bluetooth': '蓝牙', 'customDecoders': '自定义解码器', 'additionalData': '附加数据', 'camera': '相机', 'watch': ' |
| 565,915 | no nearby Original name marker | r3 = {'checkpoint': '启用检查点', 'checkpointSubtitle': '记录将按指定间隔自动分段，不会中断。', 'interval': '间隔', 'hour': '1小时', 'hours': '{{value}}小时', 'backupCallout': '与备份一起使用，可自动分段并上传长时间记录，无需手动操作。', 'mode': '时机', 'modeRelative': '相对', 'modeTimeOfDay': '每日时刻', |
| 566,179 | no nearby Original name marker | r1 = {'startRecording': '開始記錄', 'end': '結束', 'endRecording': '結束記錄', 'paused': '已暫停', 'seconds': '秒', 'note': '注意：', 'httpPush': 'HTTP 推送', 'httpPushDataDropped': 'HTTP 推送：資料已丟棄', 'skipWriting': '僅串流，不儲存本機錄音', 'mqtt': 'MQTT', 'mqttPush': 'M |
| 566,185 | no nearby Original name marker | r1 = {'language': '語言', 'troubleshooting': '如需排除故障，點擊訪問 tszheichoi.com/sensorloggerhelp', 'resetToDefaults': '重置為預設值', 'restoreSettingsTitle': '恢復預設設定', 'restoreSettingsMessage': '確定要將所有設定恢復為預設值嗎？已收集的資料不會受到影響。', 'restore': '恢復', 'sendPhotos |
| 566,188 | no nearby Original name marker | r3 = {'recordingMechanism': '記錄機制', 'recordingWorkflow': '記錄工作流', 'timestamps': '時間戳', 'clock': '時鐘', 'microphone': '麥克風', 'location': '位置', 'bluetooth': '藍牙', 'customDecoders': '自訂解碼器', 'additionalData': '附加數據', 'camera': '相機', 'watch': 'A |
| 566,198 | no nearby Original name marker | r3 = {'checkpoint': '啟用檢查點', 'checkpointSubtitle': '記錄將依指定間隔自動分段，不會中斷。', 'interval': '間隔', 'hour': '1小時', 'hours': '{{value}}小時', 'backupCallout': '與備份一起使用，可自動分段並上傳長時間記錄，無需手動操作。', 'mode': '時機', 'modeRelative': '相對', 'modeTimeOfDay': '每日時刻', |
| 566,462 | no nearby Original name marker | r1 = {'startRecording': '記録開始', 'end': '終了', 'endRecording': '記録終了', 'paused': '一時停止中', 'seconds': '秒', 'note': '注意：', 'httpPush': 'HTTP プッシュ', 'httpPushDataDropped': 'HTTP プッシュ: データ破棄', 'skipWriting': 'ストリーミングのみ、ローカル録音なし', 'mqtt': 'MQTT',  |
| 566,468 | no nearby Original name marker | r1 = {'language': '言語', 'troubleshooting': 'トラブルシューティングについては、tszheichoi.com/sensorloggerhelpをタップして訪問してください', 'resetToDefaults': 'デフォルトにリセット', 'restoreSettingsTitle': '設定をデフォルトに戻す', 'restoreSettingsMessage': 'すべての設定をデフォルトに戻しますか？収集済みのデータには影響し |
| 566,471 | no nearby Original name marker | r3 = {'recordingMechanism': '記録メカニズム', 'recordingWorkflow': '記録ワークフロー', 'timestamps': 'タイムスタンプ', 'clock': '時計', 'microphone': 'マイク', 'location': '位置情報', 'bluetooth': 'Bluetooth', 'customDecoders': 'カスタムデコーダー', 'additionalData': '追加データ', 'ca |
| 566,481 | no nearby Original name marker | r3 = {'checkpoint': 'チェックポイントを有効にする', 'checkpointSubtitle': '記録は指定された間隔で、中断なく自動的に分割されます。', 'interval': '間隔', 'hour': '1時間', 'hours': '{{value}}時間', 'backupCallout': 'バックアップと併用すると、長時間の記録を自動的に分割してアップロードできます。手動の操作は不要です。', 'mode': 'タイミング', 'mod |
| 566,743 | no nearby Original name marker | r1 = {'startRecording': 'Aufnahme starten', 'end': 'Beenden', 'endRecording': 'Aufn. beenden', 'paused': 'Pausiert', 'seconds': 'Sekunden', 'note': 'Hinweis:', 'httpPush': 'HTTP Push', 'httpPushDataDropped': 'HTTP Push: Daten verworfen', 's |
| 566,749 | no nearby Original name marker | r1 = {'language': 'Sprache', 'troubleshooting': 'Zur Fehlerbehebung tippen Sie auf tszheichoi.com/sensorloggerhelp', 'resetToDefaults': 'Auf Standardwerte zurücksetzen', 'restoreSettingsTitle': 'Einstellungen auf Standardwerte zurücksetzen' |
| 566,752 | no nearby Original name marker | r3 = {'recordingMechanism': 'Aufnahmemechanismus', 'recordingWorkflow': 'Aufnahme-Workflow', 'timestamps': 'Zeitstempel', 'clock': 'Uhr', 'microphone': 'Mikrofon', 'location': 'Standort', 'bluetooth': 'Bluetooth', 'customDecoders': 'Benutze |
| 566,762 | no nearby Original name marker | r3 = {'checkpoint': 'Checkpoint aktivieren', 'checkpointSubtitle': 'Aufnahmen werden im angegebenen Intervall automatisch und ohne Unterbrechung aufgeteilt.', 'interval': 'Intervall', 'hour': '1 Stunde', 'hours': '{{value}} Stunden', 'backu |
| 567,026 | no nearby Original name marker | r1 = {'startRecording': "Démarrer l'enregistrement", 'end': 'Terminer', 'endRecording': 'Fin capture', 'paused': 'En pause', 'seconds': 'secondes', 'note': 'Note :', 'httpPush': 'HTTP Push', 'httpPushDataDropped': 'HTTP Push : Données perdu |
| 567,032 | no nearby Original name marker | r1 = {'language': 'Langue', 'troubleshooting': 'Pour le dépannage, appuyez pour visiter tszheichoi.com/sensorloggerhelp', 'resetToDefaults': 'Réinitialiser aux valeurs par défaut', 'restoreSettingsTitle': 'Restaurer les paramètres par défau |
| 567,035 | no nearby Original name marker | r3 = {'recordingMechanism': "Mécanisme d'enregistrement", 'recordingWorkflow': "Flux de travail d'enregistrement", 'timestamps': 'Horodatages', 'clock': 'Horloge', 'microphone': 'Microphone', 'location': 'Localisation', 'bluetooth': 'Blueto |
| 567,045 | no nearby Original name marker | r3 = {'checkpoint': 'Activer le point de contrôle', 'checkpointSubtitle': "Les enregistrements seront automatiquement découpés à l'intervalle spécifié, sans interruption.", 'interval': 'Intervalle', 'hour': '1 heure', 'hours': '{{value}} he |
| 567,309 | no nearby Original name marker | r1 = {'startRecording': 'Iniciar Gravação', 'end': 'Encerrar', 'endRecording': 'Fim gravação', 'paused': 'Pausado', 'seconds': 'segundos', 'note': 'Nota:', 'httpPush': 'HTTP Push', 'httpPushDataDropped': 'HTTP Push: Dados descartados', 'ski |
| 567,315 | no nearby Original name marker | r1 = {'language': 'Idioma', 'troubleshooting': 'Para solução de problemas, toque para visitar tszheichoi.com/sensorloggerhelp', 'resetToDefaults': 'Redefinir para Padrões', 'restoreSettingsTitle': 'Restaurar configurações padrão', 'restoreS |
| 567,318 | no nearby Original name marker | r3 = {'recordingMechanism': 'Mecanismo de Gravação', 'recordingWorkflow': 'Fluxo de Trabalho de Gravação', 'timestamps': 'Timestamps', 'clock': 'Relógio', 'microphone': 'Microfone', 'location': 'Localização', 'bluetooth': 'Bluetooth', 'cust |
| 567,328 | no nearby Original name marker | r3 = {'checkpoint': 'Ativar Ponto de Verificação', 'checkpointSubtitle': 'As gravações serão divididas automaticamente no intervalo especificado, sem interrupção.', 'interval': 'Intervalo', 'hour': '1 hora', 'hours': '{{value}} horas', 'bac |
| 567,594 | no nearby Original name marker | r1 = {'startRecording': '녹화 시작', 'end': '종료', 'endRecording': '녹화 종료', 'paused': '일시정지', 'seconds': '초', 'note': '참고:', 'httpPush': 'HTTP 푸시', 'httpPushDataDropped': 'HTTP 푸시: 데이터 누락됨', 'skipWriting': '스트리밍만, 로컬 녹음 없음', 'mqtt': 'MQTT', 'mqt |
| 567,600 | no nearby Original name marker | r1 = {'language': '언어', 'troubleshooting': '문제 해결을 위해 tszheichoi.com/sensorloggerhelp를 방문하세요', 'resetToDefaults': '기본값으로 재설정', 'restoreSettingsTitle': '설정을 기본값으로 복원', 'restoreSettingsMessage': '모든 설정을 기본값으로 복원하시겠습니까? 수집된 데이터에는 영향을 미치지 않습니다. |
| 567,603 | no nearby Original name marker | r3 = {'recordingMechanism': '녹화 메커니즘', 'recordingWorkflow': '녹화 워크플로', 'timestamps': '타임스탬프', 'clock': '시계', 'microphone': '마이크', 'location': '위치', 'bluetooth': '블루투스', 'customDecoders': '사용자 지정 디코더', 'additionalData': '추가 데이터', 'camera': ' |
| 567,613 | no nearby Original name marker | r3 = {'checkpoint': '체크포인트 활성화', 'checkpointSubtitle': '녹화는 지정된 간격으로 중단 없이 자동으로 분할됩니다.', 'interval': '간격', 'hour': '1시간', 'hours': '{{value}}시간', 'backupCallout': '백업과 함께 사용하면 긴 녹화를 자동으로 나누어 업로드하며, 수동 작업이 필요 없습니다.', 'mode': '시점', 'modeRelat |
| 567,877 | no nearby Original name marker | r1 = {'startRecording': 'रिकॉर्डिंग शुरू करें', 'end': 'समाप्त', 'endRecording': 'रेकॉर्ड बंद', 'paused': 'रुका हुआ', 'seconds': 'सेकंड', 'note': 'नोट:', 'httpPush': 'HTTP पुश', 'httpPushDataDropped': 'HTTP पुश: डेटा छूट गया', 'skipWriting' |
| 567,883 | no nearby Original name marker | r1 = {'language': 'भाषा', 'troubleshooting': 'समस्या निवारण के लिए, tszheichoi.com/sensorloggerhelp पर जाने के लिए टैप करें', 'resetToDefaults': 'डिफ़ॉल्ट पर रीसेट करें', 'restoreSettingsTitle': 'सेटिंग्स को डिफ़ॉल्ट पर पुनर्स्थापित करें',  |
| 567,886 | no nearby Original name marker | r3 = {'recordingMechanism': 'रिकॉर्डिंग तंत्र', 'recordingWorkflow': 'रिकॉर्डिंग वर्कफ़्लो', 'timestamps': 'टाइमस्टैम्प', 'clock': 'घड़ी', 'microphone': 'माइक्रोफोन', 'location': 'स्थान', 'bluetooth': 'ब्लूटूथ', 'customDecoders': 'कस्टम डिक |
| 567,896 | no nearby Original name marker | r3 = {'checkpoint': 'चेकपॉइंट सक्षम करें', 'checkpointSubtitle': 'रिकॉर्डिंग को निर्दिष्ट अंतराल पर बिना किसी रुकावट के स्वचालित रूप से विभाजित किया जाएगा।', 'interval': 'अंतराल', 'hour': '1 घंटा', 'hours': '{{value}} घंटे', 'backupCallout' |
| 568,160 | no nearby Original name marker | r1 = {'startRecording': 'Bắt đầu ghi', 'end': 'Kết thúc', 'endRecording': 'Kết thúc ghi', 'paused': 'Đã tạm dừng', 'seconds': 'giây', 'note': 'Ghi chú:', 'httpPush': 'HTTP Push', 'httpPushDataDropped': 'HTTP Push: Đã bỏ dữ liệu', 'skipWriti |
| 568,166 | no nearby Original name marker | r1 = {'language': 'Ngôn ngữ', 'troubleshooting': 'Để khắc phục sự cố, nhấn để truy cập tszheichoi.com/sensorloggerhelp', 'resetToDefaults': 'Đặt lại mặc định', 'restoreSettingsTitle': 'Khôi phục cài đặt mặc định', 'restoreSettingsMessage':  |
| 568,169 | no nearby Original name marker | r3 = {'recordingMechanism': 'Cơ chế ghi', 'recordingWorkflow': 'Quy trình ghi', 'timestamps': 'Dấu thời gian', 'clock': 'Đồng hồ', 'microphone': 'Micrô', 'location': 'Vị trí', 'bluetooth': 'Bluetooth', 'customDecoders': 'Bộ giải mã tùy chỉn |
| 568,179 | no nearby Original name marker | r3 = {'checkpoint': 'Bật điểm kiểm tra', 'checkpointSubtitle': 'Các bản ghi sẽ tự động được chia theo khoảng thời gian đã chỉ định, không gián đoạn.', 'interval': 'Khoảng thời gian', 'hour': '1 giờ', 'hours': '{{value}} giờ', 'backupCallout |
| 568,443 | no nearby Original name marker | r1 = {'startRecording': 'Kaydı Başlat', 'end': 'Bitir', 'endRecording': 'Kaydı Bitir', 'paused': 'Duraklatıldı', 'seconds': 'saniye', 'note': 'Not:', 'httpPush': 'HTTP Push', 'httpPushDataDropped': 'HTTP Push: Veri Kaybedildi', 'skipWriting |
| 568,449 | no nearby Original name marker | r1 = {'language': 'Dil', 'troubleshooting': 'Sorun giderme için tszheichoi.com/sensorloggerhelp adresini ziyaret etmek üzere dokunun', 'resetToDefaults': 'Varsayılanlara Sıfırla', 'restoreSettingsTitle': 'Ayarları Varsayılanlara Geri Yükle' |
| 568,452 | no nearby Original name marker | r3 = {'recordingMechanism': 'Kayıt Mekanizması', 'recordingWorkflow': 'Kayıt İş Akışı', 'timestamps': 'Zaman Damgaları', 'clock': 'Saat', 'microphone': 'Mikrofon', 'location': 'Konum', 'bluetooth': 'Bluetooth', 'customDecoders': 'Özel Kod Ç |
| 568,462 | no nearby Original name marker | r3 = {'checkpoint': 'Kontrol Noktasını Etkinleştir', 'checkpointSubtitle': 'Kayıtlar, belirtilen aralıkta kesintisiz ve otomatik olarak bölünecektir.', 'interval': 'Aralık', 'hour': '1 saat', 'hours': '{{value}} saat', 'backupCallout': 'Uzu |
| 568,726 | no nearby Original name marker | r1 = {'startRecording': 'Mulai Rekaman', 'end': 'Akhiri', 'endRecording': 'Akhiri Rekaman', 'paused': 'Dijeda', 'seconds': 'detik', 'note': 'Catatan:', 'httpPush': 'HTTP Push', 'httpPushDataDropped': 'HTTP Push: Data Terbuang', 'skipWriting |
| 568,732 | no nearby Original name marker | r1 = {'language': 'Bahasa', 'troubleshooting': 'Untuk pemecahan masalah, ketuk untuk mengunjungi tszheichoi.com/sensorloggerhelp', 'resetToDefaults': 'Atur Ulang ke Default', 'restoreSettingsTitle': 'Kembalikan Pengaturan ke Default', 'rest |
| 568,735 | no nearby Original name marker | r3 = {'recordingMechanism': 'Mekanisme Perekaman', 'recordingWorkflow': 'Alur Kerja Perekaman', 'timestamps': 'Tanda Waktu', 'clock': 'Jam', 'microphone': 'Mikrofon', 'location': 'Lokasi', 'bluetooth': 'Bluetooth', 'customDecoders': 'Dekode |
| 568,745 | no nearby Original name marker | r3 = {'checkpoint': 'Aktifkan Titik Periksa', 'checkpointSubtitle': 'Rekaman akan otomatis dibagi pada interval yang ditentukan, tanpa gangguan.', 'interval': 'Interval', 'hour': '1 jam', 'hours': '{{value}} jam', 'backupCallout': 'Gunakan  |
| 573,028 | line 573019: r8 = function(a0) { // Original name: getCheckpoint | r2 = r3.checkpoint; |
| 573,039 | line 573038: r8 = function(a0, a1) { // Original name: setCheckpoint | r2 = {'checkpoint': null}; |
| 573,067 | line 573058: r8 = function(a0) { // Original name: getCheckpointHours | r3 = r4.checkpointHours; |
| 573,078 | line 573077: r8 = function(a0, a1) { // Original name: setCheckpointHours | r2 = {'checkpointHours': null}; |
| 573,106 | line 573097: r8 = function(a0) { // Original name: getCheckpointMode | r2 = r3.checkpointMode; |
| 573,117 | line 573116: r8 = function(a0, a1) { // Original name: setCheckpointMode | r2 = {'checkpointMode': null}; |
| 573,135 | line 573126: r8 = function(a0) { // Original name: getCheckpointScheduleLabel, environment: r3 | r4 = r3.checkpointHours; |
| 573,155 | line 573126: r8 = function(a0) { // Original name: getCheckpointScheduleLabel, environment: r3 | r4 = 'settings.checkpoint.scheduleEvery'; |
| 573,162 | line 573126: r8 = function(a0) { // Original name: getCheckpointScheduleLabel, environment: r3 | r4 = 'settings.checkpoint.scheduleHour'; |
| 573,169 | line 573126: r8 = function(a0) { // Original name: getCheckpointScheduleLabel, environment: r3 | r4 = 'settings.checkpoint.scheduleHalfDay'; |
| 573,176 | line 573126: r8 = function(a0) { // Original name: getCheckpointScheduleLabel, environment: r3 | r3 = 'settings.checkpoint.scheduleDay'; |
| 575,799 | no nearby Original name marker | r2 = ['workflow', 'camera', 'sensorState', 'http', 'mqtt', 'meshtastic', 'pushInterruptions', 'stream', 'flash', 'imageQuality', 'additionalLocation', 'uncalibrated', 'watchHighRateMotion', 'checkpoint', 'checkpointHours', 'checkpointMode', |
| 575,801 | no nearby Original name marker | r2 = ['workflow', 'checkpointHours', 'checkpointMode', 'flash', 'imageQuality', 'rssiThreshold', 'cameraMode', 'cameraFps', 'cameraLensOrder', 'cameraDepth', 'audioIndicator', 'intervalTone', 'intervalToneSeconds', 'intervalToneType', 'mqtt |
| 933,604 | line 933604: r11 = async function(a0) { // Original name: checkpointRecording, environment: r5 | r11 = async function(a0) { // Original name: checkpointRecording, environment: r5 |
| 933,610 | line 933610: r2 = function* (a0) { // Original name: ?anon_2_checkpointRecording, environment: r1 | r2 = function* (a0) { // Original name: ?anon_2_checkpointRecording, environment: r1 |
| 933,616 | line 933616: r1 = function* (a0) { // Original name: ?anon_2_checkpointRecording, environment: r1 | r1 = function* (a0) { // Original name: ?anon_2_checkpointRecording, environment: r1 |
| 934,029 | line 933725: r1 = function* (a0) { // Original name: ?anon_0_, environment: r1 | r9['checkpointRecording'] = r11; |
| 1,174,027 | line 1174027: r2 = function(a0) { // Original name: checkpointIntervalLabel, environment: r3 | r2 = function(a0) { // Original name: checkpointIntervalLabel, environment: r3 |
| 1,174,039 | line 1174027: r2 = function(a0) { // Original name: checkpointIntervalLabel, environment: r3 | r1 = 'settings.checkpoint.hours'; |
| 1,174,046 | line 1174027: r2 = function(a0) { // Original name: checkpointIntervalLabel, environment: r3 | r2 = 'settings.checkpoint.hour'; |
| 1,174,062 | line 1174062: r2 = function(a0) { // Original name: checkpointModeLabel, environment: r3 | r2 = function(a0) { // Original name: checkpointModeLabel, environment: r3 |
| 1,174,072 | line 1174062: r2 = function(a0) { // Original name: checkpointModeLabel, environment: r3 | r0 = 'settings.checkpoint.modeRelative'; |
| 1,174,079 | line 1174062: r2 = function(a0) { // Original name: checkpointModeLabel, environment: r3 | r1 = 'settings.checkpoint.modeTimeOfDay'; |
| 1,177,781 | line 1177707: r6 = function() { // Original name: onPress, environment: r6 | r1['checkpoint'] = r0; |
| 1,177,782 | line 1177707: r6 = function() { // Original name: onPress, environment: r6 | r1['checkpointHours'] = r0; |
| 1,177,783 | line 1177707: r6 = function() { // Original name: onPress, environment: r6 | r1['checkpointMode'] = r0; |
| 1,182,116 | line 1181854: r25 = function(a0, a1) { // Original name: getFormatForQuality, environment: r12 | r4 = 'checkpoint'; |
| 1,185,802 | line 1185775: r41 = function() { // Original name: onPress, environment: r12 | r36 = 'settings.checkpoint.checkpoint'; |
| 1,185,807 | line 1185775: r41 = function() { // Original name: onPress, environment: r12 | r36 = 'settings.checkpoint.checkpointSubtitle'; |
| 1,185,831 | line 1185811: r35 = function(a0) { // Original name: setValue, environment: r12 | r36 = 'settings.checkpoint.interval'; |
| 1,185,862 | line 1185841: r36 = function(a0) { // Original name: setValue, environment: r12 | r3 = 'settings.checkpoint.hours'; |
| 1,185,869 | line 1185841: r36 = function(a0) { // Original name: setValue, environment: r12 | r1 = 'settings.checkpoint.hour'; |
| 1,185,891 | line 1185841: r36 = function(a0) { // Original name: setValue, environment: r12 | r2 = 'settings.checkpoint.interval'; |
| … | … | 18 further hits omitted from this table |

### checkpointHours — 6 exact line hit(s)

| Source line | Nearest function marker | Exact line |
|---:|---|---|
| 573,067 | line 573058: r8 = function(a0) { // Original name: getCheckpointHours | r3 = r4.checkpointHours; |
| 573,078 | line 573077: r8 = function(a0, a1) { // Original name: setCheckpointHours | r2 = {'checkpointHours': null}; |
| 573,135 | line 573126: r8 = function(a0) { // Original name: getCheckpointScheduleLabel, environment: r3 | r4 = r3.checkpointHours; |
| 575,799 | no nearby Original name marker | r2 = ['workflow', 'camera', 'sensorState', 'http', 'mqtt', 'meshtastic', 'pushInterruptions', 'stream', 'flash', 'imageQuality', 'additionalLocation', 'uncalibrated', 'watchHighRateMotion', 'checkpoint', 'checkpointHours', 'checkpointMode', |
| 575,801 | no nearby Original name marker | r2 = ['workflow', 'checkpointHours', 'checkpointMode', 'flash', 'imageQuality', 'rssiThreshold', 'cameraMode', 'cameraFps', 'cameraLensOrder', 'cameraDepth', 'audioIndicator', 'intervalTone', 'intervalToneSeconds', 'intervalToneType', 'mqtt |
| 1,177,782 | line 1177707: r6 = function() { // Original name: onPress, environment: r6 | r1['checkpointHours'] = r0; |

### setCheckpoint — 11 exact line hit(s)

| Source line | Nearest function marker | Exact line |
|---:|---|---|
| 573,038 | line 573038: r8 = function(a0, a1) { // Original name: setCheckpoint | r8 = function(a0, a1) { // Original name: setCheckpoint |
| 573,047 | line 573038: r8 = function(a0, a1) { // Original name: setCheckpoint | r6['setCheckpoint'] = r8; |
| 573,077 | line 573077: r8 = function(a0, a1) { // Original name: setCheckpointHours | r8 = function(a0, a1) { // Original name: setCheckpointHours |
| 573,086 | line 573077: r8 = function(a0, a1) { // Original name: setCheckpointHours | r6['setCheckpointHours'] = r8; |
| 573,116 | line 573116: r8 = function(a0, a1) { // Original name: setCheckpointMode | r8 = function(a0, a1) { // Original name: setCheckpointMode |
| 573,125 | line 573116: r8 = function(a0, a1) { // Original name: setCheckpointMode | r6['setCheckpointMode'] = r8; |
| 1,185,813 | line 1185811: r35 = function(a0) { // Original name: setValue, environment: r12 | r3 = r1.setCheckpoint; |
| 1,185,843 | line 1185841: r36 = function(a0) { // Original name: setValue, environment: r12 | r5 = r3.setCheckpointHours; |
| 1,185,895 | line 1185841: r36 = function(a0) { // Original name: setValue, environment: r12 | r2 = r1.setCheckpointHours; |
| 1,185,933 | line 1185931: r36 = function(a0) { // Original name: setValue, environment: r12 | r5 = r3.setCheckpointMode; |
| 1,185,983 | line 1185931: r36 = function(a0) { // Original name: setValue, environment: r12 | r2 = r1.setCheckpointMode; |

### setCheckpointHours — 4 exact line hit(s)

| Source line | Nearest function marker | Exact line |
|---:|---|---|
| 573,077 | line 573077: r8 = function(a0, a1) { // Original name: setCheckpointHours | r8 = function(a0, a1) { // Original name: setCheckpointHours |
| 573,086 | line 573077: r8 = function(a0, a1) { // Original name: setCheckpointHours | r6['setCheckpointHours'] = r8; |
| 1,185,843 | line 1185841: r36 = function(a0) { // Original name: setValue, environment: r12 | r5 = r3.setCheckpointHours; |
| 1,185,895 | line 1185841: r36 = function(a0) { // Original name: setValue, environment: r12 | r2 = r1.setCheckpointHours; |

### setCheckpointMode — 4 exact line hit(s)

| Source line | Nearest function marker | Exact line |
|---:|---|---|
| 573,116 | line 573116: r8 = function(a0, a1) { // Original name: setCheckpointMode | r8 = function(a0, a1) { // Original name: setCheckpointMode |
| 573,125 | line 573116: r8 = function(a0, a1) { // Original name: setCheckpointMode | r6['setCheckpointMode'] = r8; |
| 1,185,933 | line 1185931: r36 = function(a0) { // Original name: setValue, environment: r12 | r5 = r3.setCheckpointMode; |
| 1,185,983 | line 1185931: r36 = function(a0) { // Original name: setValue, environment: r12 | r2 = r1.setCheckpointMode; |

### getCheckpoint — 21 exact line hit(s)

| Source line | Nearest function marker | Exact line |
|---:|---|---|
| 573,019 | line 573019: r8 = function(a0) { // Original name: getCheckpoint | r8 = function(a0) { // Original name: getCheckpoint |
| 573,037 | line 573019: r8 = function(a0) { // Original name: getCheckpoint | r6['getCheckpoint'] = r8; |
| 573,058 | line 573058: r8 = function(a0) { // Original name: getCheckpointHours | r8 = function(a0) { // Original name: getCheckpointHours |
| 573,076 | line 573058: r8 = function(a0) { // Original name: getCheckpointHours | r6['getCheckpointHours'] = r8; |
| 573,097 | line 573097: r8 = function(a0) { // Original name: getCheckpointMode | r8 = function(a0) { // Original name: getCheckpointMode |
| 573,115 | line 573097: r8 = function(a0) { // Original name: getCheckpointMode | r6['getCheckpointMode'] = r8; |
| 573,126 | line 573126: r8 = function(a0) { // Original name: getCheckpointScheduleLabel, environment: r3 | r8 = function(a0) { // Original name: getCheckpointScheduleLabel, environment: r3 |
| 573,181 | line 573126: r8 = function(a0) { // Original name: getCheckpointScheduleLabel, environment: r3 | r6['getCheckpointScheduleLabel'] = r8; |
| 1,174,053 | line 1174053: r2 = function() { // Original name: getCheckpointIntervalOptions, environment: r3 | r2 = function() { // Original name: getCheckpointIntervalOptions, environment: r3 |
| 1,174,086 | line 1174086: r2 = function() { // Original name: getCheckpointModeOptions, environment: r3 | r2 = function() { // Original name: getCheckpointModeOptions, environment: r3 |
| 1,181,682 | line 1181634: r5 = function(a0) { // Original name: RenderSectionInternal, environment: r3 | r0 = r4.getCheckpoint; |
| 1,181,684 | line 1181634: r5 = function(a0) { // Original name: RenderSectionInternal, environment: r3 | r0 = r4.getCheckpointHours; |
| 1,181,686 | line 1181634: r5 = function(a0) { // Original name: RenderSectionInternal, environment: r3 | r0 = r4.getCheckpointMode; |
| 1,442,531 | no nearby Original name marker | r60 = r59.getCheckpoint; |
| 1,442,541 | no nearby Original name marker | r61 = r60.getCheckpointHours; |
| 1,442,549 | no nearby Original name marker | r59 = r59.getCheckpointMode; |
| 1,442,594 | no nearby Original name marker | r61 = r60.getCheckpointHours; |
| 1,447,245 | no nearby Original name marker | r0 = r3.getCheckpoint; |
| 1,449,871 | no nearby Original name marker | r0 = r3.getCheckpointHours; |
| 1,449,873 | no nearby Original name marker | r21 = r3.getCheckpointMode; |
| 1,449,905 | no nearby Original name marker | r0 = r3.getCheckpointScheduleLabel; |

### getCheckpointHours — 6 exact line hit(s)

| Source line | Nearest function marker | Exact line |
|---:|---|---|
| 573,058 | line 573058: r8 = function(a0) { // Original name: getCheckpointHours | r8 = function(a0) { // Original name: getCheckpointHours |
| 573,076 | line 573058: r8 = function(a0) { // Original name: getCheckpointHours | r6['getCheckpointHours'] = r8; |
| 1,181,684 | line 1181634: r5 = function(a0) { // Original name: RenderSectionInternal, environment: r3 | r0 = r4.getCheckpointHours; |
| 1,442,541 | no nearby Original name marker | r61 = r60.getCheckpointHours; |
| 1,442,594 | no nearby Original name marker | r61 = r60.getCheckpointHours; |
| 1,449,871 | no nearby Original name marker | r0 = r3.getCheckpointHours; |

### getCheckpointMode — 6 exact line hit(s)

| Source line | Nearest function marker | Exact line |
|---:|---|---|
| 573,097 | line 573097: r8 = function(a0) { // Original name: getCheckpointMode | r8 = function(a0) { // Original name: getCheckpointMode |
| 573,115 | line 573097: r8 = function(a0) { // Original name: getCheckpointMode | r6['getCheckpointMode'] = r8; |
| 1,174,086 | line 1174086: r2 = function() { // Original name: getCheckpointModeOptions, environment: r3 | r2 = function() { // Original name: getCheckpointModeOptions, environment: r3 |
| 1,181,686 | line 1181634: r5 = function(a0) { // Original name: RenderSectionInternal, environment: r3 | r0 = r4.getCheckpointMode; |
| 1,442,549 | no nearby Original name marker | r59 = r59.getCheckpointMode; |
| 1,449,873 | no nearby Original name marker | r21 = r3.getCheckpointMode; |

### setHumanReadableTimestampsFormat — 5 exact line hit(s)

| Source line | Nearest function marker | Exact line |
|---:|---|---|
| 574,295 | line 574295: r4 = function(a0, a1) { // Original name: setHumanReadableTimestampsFormat | r4 = function(a0, a1) { // Original name: setHumanReadableTimestampsFormat |
| 574,304 | line 574295: r4 = function(a0, a1) { // Original name: setHumanReadableTimestampsFormat | r6['setHumanReadableTimestampsFormat'] = r4; |
| 1,186,125 | line 1186121: r30 = function(a0) { // Original name: setValue, environment: r12 | r5 = r3.setHumanReadableTimestampsFormat; |
| 1,186,150 | line 1186121: r30 = function(a0) { // Original name: setValue, environment: r12 | r2 = r1.setHumanReadableTimestampsFormat; |
| 1,186,194 | line 1186192: r5 = function(a0) { // Original name: setValue, environment: r4 | r3 = r1.setHumanReadableTimestampsFormat; |

### getHumanReadableTimestampsFormat — 4 exact line hit(s)

| Source line | Nearest function marker | Exact line |
|---:|---|---|
| 574,247 | line 574247: r4 = function(a0) { // Original name: getHumanReadableTimestampsFormat | r4 = function(a0) { // Original name: getHumanReadableTimestampsFormat |
| 574,265 | line 574247: r4 = function(a0) { // Original name: getHumanReadableTimestampsFormat | r6['getHumanReadableTimestampsFormat'] = r4; |
| 1,181,745 | line 1181634: r5 = function(a0) { // Original name: RenderSectionInternal, environment: r3 | r1 = r4.getHumanReadableTimestampsFormat; |
| 1,443,286 | line 1442859: r1 = function* (a0) { // Original name: ?anon_2__loop, environment: r1 | r59 = r58.getHumanReadableTimestampsFormat; |

### updateNtpOffset — 3 exact line hit(s)

| Source line | Nearest function marker | Exact line |
|---:|---|---|
| 1,434,885 | line 1434885: r5 = async function(a0, a1) { // Original name: updateNtpOffset, environment: r6 | r5 = async function(a0, a1) { // Original name: updateNtpOffset, environment: r6 |
| 1,434,891 | line 1434891: r2 = function* (a0, a1) { // Original name: ?anon_2_updateNtpOffset, environment: r2 | r2 = function* (a0, a1) { // Original name: ?anon_2_updateNtpOffset, environment: r2 |
| 1,434,900 | line 1434900: r1 = function* (a0, a1) { // Original name: ?anon_2_updateNtpOffset, environment: r1 | r1 = function* (a0, a1) { // Original name: ?anon_2_updateNtpOffset, environment: r1 |

### getNtpCorrectedTimestamp — 1 exact line hit(s)

| Source line | Nearest function marker | Exact line |
|---:|---|---|
| 1,435,104 | line 1435104: r5 = function() { // Original name: getNtpCorrectedTimestamp, environment: r6 | r5 = function() { // Original name: getNtpCorrectedTimestamp, environment: r6 |

### getNtp — 5 exact line hit(s)

| Source line | Nearest function marker | Exact line |
|---:|---|---|
| 571,023 | line 571023: r11 = function(a0) { // Original name: getNtp | r11 = function(a0) { // Original name: getNtp |
| 571,041 | line 571023: r11 = function(a0) { // Original name: getNtp | r6['getNtp'] = r11; |
| 1,181,754 | line 1181634: r5 = function(a0) { // Original name: RenderSectionInternal, environment: r3 | r1 = r4.getNtp; |
| 1,435,104 | line 1435104: r5 = function() { // Original name: getNtpCorrectedTimestamp, environment: r6 | r5 = function() { // Original name: getNtpCorrectedTimestamp, environment: r6 |
| 1,447,206 | no nearby Original name marker | r0 = r3.getNtp; |

### setNtp — 6 exact line hit(s)

| Source line | Nearest function marker | Exact line |
|---:|---|---|
| 571,013 | line 571013: r11 = function(a0, a1) { // Original name: setNtp | r11 = function(a0, a1) { // Original name: setNtp |
| 571,022 | line 571013: r11 = function(a0, a1) { // Original name: setNtp | r6['setNtp'] = r11; |
| 1,179,325 | line 1179319: r2 = function(a0) { // Original name: NtpTime, environment: r3 | r6 = r5.setNtp; |
| 1,186,225 | line 1186192: r5 = function(a0) { // Original name: setValue, environment: r4 | r1 = {'ntp': null, 'setNtp': null, 'accentColor': null, 'isInStudy': null, 'navigation': null, 'state': null}; |
| 1,186,227 | line 1186227: r21 = function(a0) { // Original name: setNtp, environment: r12 | r21 = function(a0) { // Original name: setNtp, environment: r12 |
| 1,186,229 | line 1186227: r21 = function(a0) { // Original name: setNtp, environment: r12 | r3 = r1.setNtp; |

### getNtpCorrectedTimestamp — 1 exact line hit(s)

| Source line | Nearest function marker | Exact line |
|---:|---|---|
| 1,435,104 | line 1435104: r5 = function() { // Original name: getNtpCorrectedTimestamp, environment: r6 | r5 = function() { // Original name: getNtpCorrectedTimestamp, environment: r6 |

### onRecordingFinished — 5 exact line hit(s)

| Source line | Nearest function marker | Exact line |
|---:|---|---|
| 941,915 | line 941907: r5 = function(a0) { // Original name: startRecording, environment: r2 | r4 = r3.onRecordingFinished; |
| 941,919 | line 941907: r5 = function(a0) { // Original name: startRecording, environment: r2 | r8 = Object.assign(Object.create(r5), {'onRecordingError': 0, 'onRecordingFinished': 0}); |
| 941,986 | line 941934: r4 = function(a0, a1) { // Original name: onRecordCallback, environment: r2 | r9 = 'The onRecordingError or onRecordingFinished functions were not set!'; |
| 1,448,472 | line 1448443: r1 = function* () { // Original name: ?anon_0_, environment: r1 | r0 = {'flash': null, 'fileType': 'mp4', 'onRecordingFinished': null, 'onRecordingError': null}; |
| 1,448,474 | line 1448474: r8 = function(a0) { // Original name: onRecordingFinished, environment: r8 | r8 = function(a0) { // Original name: onRecordingFinished, environment: r8 |

### firstFrameTimestampMs — 2 exact line hit(s)

| Source line | Nearest function marker | Exact line |
|---:|---|---|
| 1,448,478 | line 1448474: r8 = function(a0) { // Original name: onRecordingFinished, environment: r8 | r4 = r3.firstFrameTimestampMs; |
| 1,448,487 | line 1448474: r8 = function(a0) { // Original name: onRecordingFinished, environment: r8 | r19 = r3.firstFrameTimestampMs; |

### isRecording — 42 exact line hit(s)

| Source line | Nearest function marker | Exact line |
|---:|---|---|
| 221,375 | line 221212: r5 = function(a0) { // Original name: onChange, environment: r6 | r9 = r3.isRecording; |
| 294,105 | line 294082: r3 = function(a0, a1) { // Original name: addChildSpanToSpan, environment: r4 | r6 = r3.isRecording; |
| 294,109 | line 294082: r3 = function(a0, a1) { // Original name: addChildSpanToSpan, environment: r4 | r6 = r7.isRecording; |
| 304,280 | line 304194: r2 = function(a0) { // Original name: onIdleSpanEnded, environment: r3 | r5 = r7.isRecording; |
| 305,640 | line 305635: r3 = function(a0) { // Original name: updateName | r4 = 'isRecording'; |
| 305,641 | line 305641: r3 = function() { // Original name: isRecording | r3 = function() { // Original name: isRecording |
| 306,175 | line 306120: r4 = function() { // Original name: getStreamedSpanJSON, environment: r3 | r5 = 'isRecording'; |
| 306,176 | line 306176: r4 = function() { // Original name: isRecording | r4 = function() { // Original name: isRecording |
| 309,461 | line 309213: r4 = function(a0, a1) { // Original name: startSpan, environment: r2 | r1 = r3.isRecording; |
| 309,695 | line 309504: r4 = function(a0, a1) { // Original name: startSpanManual, environment: r2 | r1 = r3.isRecording; |
| 358,765 | line 358761: r4 = function(a0, a1, a2) { // Original name: endStreamSpan, environment: r2 | r3 = r4.isRecording; |
| 425,814 | line 425709: r1 = function(a0) { // Original name: getHandleRecordingEmit, environment: r2 | r10 = r5.isRecordingCanvas; |
| 432,897 | line 432891: r4 = function() { // Original name: isPaused | r5 = 'isRecordingCanvas'; |
| 432,898 | line 432898: r4 = function() { // Original name: isRecordingCanvas | r4 = function() { // Original name: isRecordingCanvas |
| 442,457 | line 442288: r1 = function() { // Original name: setup, environment: r1 | r1 = r2.isRecording; |
| 446,647 | line 446640: r4 = function(a0) { // Original name: shouldProfileSpanLegacy, environment: r5 | r7 = r8.isRecording; |
| 447,982 | line 447949: r4 = function(a0) { // Original name: _setupTraceLifecycleListeners, environment: r3 | r4 = r5.isRecording; |
| 491,408 | line 491357: r1 = function() { // Original name: cancelSpan, environment: r2 | r10 = r11.isRecording; |
| 931,495 | line 931468: r4 = function(a0) { // Original name: onRecordingUpdate, environment: r5 | r3 = r5.isRecording; |
| 941,931 | line 941907: r5 = function(a0) { // Original name: startRecording, environment: r2 | r3 = {'isRecordingWithFlash': true}; |
| 941,939 | line 941934: r4 = function(a0, a1) { // Original name: onRecordCallback, environment: r2 | r2 = r2.isRecordingWithFlash; |
| 941,943 | line 941934: r4 = function(a0, a1) { // Original name: onRecordCallback, environment: r2 | r2 = {'isRecordingWithFlash': false}; |
| 943,632 | line 943606: r5 = function() { // Original name: render, environment: r2 | r7 = r7.isRecordingWithFlash; |
| 1,322,735 | line 1322633: r1 = function(a0) { // Original name: useAudioRecorderState, environment: r2 | r7 = r5.isRecording; |
| 1,322,736 | line 1322633: r1 = function(a0) { // Original name: useAudioRecorderState, environment: r2 | r6 = r4.isRecording; |
| 1,434,443 | line 1434369: r9 = function(a0) { // Original name: onCodeScanned, environment: r10 | r5 = r5.isRecording; |
| 1,435,499 | line 1435486: r5 = function(a0) { // Original name: ItemInternalRightElements, environment: r6 | r14 = r7.isRecording; |
| 1,436,273 | line 1436265: r5 = function(a0) { // Original name: CameraIcon, environment: r6 | r20 = r8.isRecording; |
| 1,437,271 | line 1437161: r22 = function() { // Original name: onInitialized, environment: r7 | r16 = {'width': null, 'height': null, 'borderRadius': 10, 'captureTimestamp': null, 'intervalMs': null, 'isRecording': null, 'accentColor': null}; |
| 1,440,995 | line 1440734: r1 = function* () { // Original name: ?anon_0_, environment: r1 | r58 = r58.isRecording; |
| 1,441,100 | line 1440734: r1 = function* () { // Original name: ?anon_0_, environment: r1 | r58 = r58.isRecording; |
| 1,441,401 | no nearby Original name marker | r60['isRecording'] = r40; |
| 1,443,810 | line 1443743: r1 = function* (a0, a1) { // Original name: ?anon_0_checkpoint, environment: r1 | r12 = r12.isRecording; |
| 1,444,716 | line 1444412: r1 = function* () { // Original name: ?anon_0_, environment: r1 | r8['isRecording'] = r9; |
| 1,450,947 | line 1450898: r30 = function(a0) { // Original name: renderItem, environment: r22 | r4 = {'item': null, 'navigation': null, 'isSensorEnabled': null, 'disabled': null, 'setSensorEnabled': null, 'isRecording': null, 'hasPermission': null, 'requestPermission': null, 'samplingFrequency': null, 'accentColor': null, 'camera': nu |
| 1,453,667 | line 1453659: r11 = function(a0) { // Original name: ItemInternal, environment: r6 | r28 = r8.isRecording; |
| 1,453,967 | line 1453659: r11 = function(a0) { // Original name: ItemInternal, environment: r6 | r37 = {'setHideTitle': null, 'camera': null, 'isRecording': null, 'viewFinderSize': null, 'setViewFinderSize': null, 'exposure': null, 'captureTimestamp': null}; |
| 1,454,160 | no nearby Original name marker | r12 = {'item': null, 'title': null, 'navigation': null, 'isSensorEnabled': null, 'setSensorEnabled': null, 'isRecording': null, 'hasPermission': null, 'requestPermission': null, 'accentColor': null, 'propText': null, 'isInStudy': null, 'sho |
| 1,454,293 | no nearby Original name marker | r9 = {'isRecording': false}; |
| 1,457,764 | line 1457755: r2 = function(a0) { // Original name: CaptureCountdown, environment: r3 | r24 = r19.isRecording; |
| 1,523,158 | line 1523091: r10 = function(a0) { // Original name: onCodeScanned, environment: r10 | r19 = r13.isRecording; |
| 1,523,186 | line 1523091: r10 = function(a0) { // Original name: onCodeScanned, environment: r10 | r6 = r6.isRecording; |

### samplingFrequency — 2 exact line hit(s)

| Source line | Nearest function marker | Exact line |
|---:|---|---|
| 1,450,947 | line 1450898: r30 = function(a0) { // Original name: renderItem, environment: r22 | r4 = {'item': null, 'navigation': null, 'isSensorEnabled': null, 'disabled': null, 'setSensorEnabled': null, 'isRecording': null, 'hasPermission': null, 'requestPermission': null, 'samplingFrequency': null, 'accentColor': null, 'camera': nu |
| 1,453,670 | line 1453659: r11 = function(a0) { // Original name: ItemInternal, environment: r6 | r39 = r8.samplingFrequency; |

### camera — 304 exact line hit(s)

| Source line | Nearest function marker | Exact line |
|---:|---|---|
| 565,326 | line 565207: r2 = function() { // Original name: get, environment: r3 | r1 = {'waitingForData': 'Waiting for Data', 'waitingForDataSubtitle': 'Waiting for values to be reported by the sensors.', 'noPlottableData': 'No Plottable Data', 'noPlottableDataSubtitle': 'This Bluetooth data does not contain any plottabl |
| 565,328 | line 565207: r2 = function() { // Original name: get, environment: r3 | r1 = {'annotationHint': 'To add annotations during a recording session, tap the pencil icon on the Logger screen. Press and hold to control the duration.', 'loadingData': 'Loading %{progress}%', 'samplingThinned': 'Showing all data. Samplin |
| 565,330 | line 565207: r2 = function() { // Original name: get, environment: r3 | r1 = {'startRecording': 'Start Recording', 'end': 'End', 'endRecording': 'End Recording', 'paused': 'Paused', 'seconds': 'seconds', 'note': 'Note:', 'httpPush': 'HTTP Push', 'httpPushDataDropped': 'HTTP Push: Data Dropped', 'skipWriting': ' |
| 565,336 | line 565207: r2 = function() { // Original name: get, environment: r3 | r1 = {'language': 'Language', 'troubleshooting': 'For troubleshooting, tap to visit tszheichoi.com/sensorloggerhelp', 'resetToDefaults': 'Reset to Defaults', 'restoreSettingsTitle': 'Restore Settings to Defaults', 'restoreSettingsMessage':  |
| 565,339 | line 565207: r2 = function() { // Original name: get, environment: r3 | r3 = {'recordingMechanism': 'Recording Mechanism', 'recordingWorkflow': 'Recording Workflow', 'timestamps': 'Timestamps', 'clock': 'Clock', 'microphone': 'Microphone', 'location': 'Location', 'bluetooth': 'Bluetooth', 'customDecoders': 'Cus |
| 565,357 | line 565207: r2 = function() { // Original name: get, environment: r3 | r3 = {'cameraType': 'Camera Type', 'cameraTypeSubtitle': 'Which camera to use when the camera sensor is enabled.', 'cameraTypeFront': 'Front', 'cameraTypeRear': 'Rear', 'cameraFlash': 'Camera Flash', 'cameraFlashSubtitle': 'Whether to use t |
| 565,369 | line 565207: r2 = function() { // Original name: get, environment: r3 | r3 = {'infoText': 'The sampling frequency for each sensor is device dependent. The true sampling rate may be slower than these values. It is recommended that you examine the output to determine the actual sampling frequency.', 'cameraWarnin |
| 565,391 | line 565207: r2 = function() { // Original name: get, environment: r3 | r3 = {'title': 'Sensor Configuration', 'description': 'Settings for cameras, microphones, GPS, bluetooth & uncalibrated data.'}; |
| 565,456 | line 565207: r2 = function() { // Original name: get, environment: r3 | r1 = {'instruction': 'Ask your Study investigator for an eight-digit or QR code to join a Study.', 'byCode': 'By Code', 'byQrCode': 'By QR Code', 'cameraPermissionsAlert': null, 'enterCode': 'Enter Code', 'scanAnotherQrCode': 'Scan Another  |
| 565,457 | line 565207: r2 = function() { // Original name: get, environment: r3 | r3 = {'title': 'Camera Permissions', 'message': 'You need to grant camera permissions in settings to scan QR codes.'}; |
| 565,462 | line 565207: r2 = function() { // Original name: get, environment: r3 | r1 = {'description': 'Play mini-games and physics experiments with real-time sensor data. Open the link below on another device, phone or computer, and scan the QR code here.', 'openInBrowser': 'Open in Browser', 'scanQrCode': 'Scan QR Code |
| 565,466 | line 565207: r2 = function() { // Original name: get, environment: r3 | r1 = {'stats': null, 'alerts': null, 'copiedTitle': 'Copied %{title}', 'modifyDescription': 'Modify Description', 'modifyContact': 'Modify Study Investigator Contact Details', 'modifyInvestigatorName': 'Modify Investigator Name', 'enabledSe |
| 565,482 | line 565207: r2 = function() { // Original name: get, environment: r3 | r1 = {'batteryWarning': 'High sampling frequency may drain battery quickly.', 'changeSamplingFrequency': 'Change Sampling Frequency', 'logAdditionalData': 'Log Additional Data', 'gpsConfiguration': 'GPS Configuration', 'cameraConfiguration' |
| 565,501 | line 565207: r2 = function() { // Original name: get, environment: r3 | r3 = {'subtitle': 'Images or Video', 'description': 'Captures images at set intervals or continuously as a video from the device camera, depending on the Camera Mode in settings. If the mode is set to Images, the captured images are timesta |
| 565,609 | line 565207: r2 = function() { // Original name: get, environment: r3 | r1 = {'waitingForData': 'Esperando Datos', 'waitingForDataSubtitle': 'Esperando valores de los sensores.', 'noPlottableData': 'Sin Datos Graficables', 'noPlottableDataSubtitle': 'Estos datos Bluetooth no contienen campos graficables.', 'sel |
| 565,611 | line 565207: r2 = function() { // Original name: get, environment: r3 | r1 = {'startRecording': 'Iniciar Grabación', 'end': 'Fin', 'endRecording': 'Fin grabación', 'paused': 'Pausado', 'seconds': 'segundos', 'note': 'Nota:', 'httpPush': 'HTTP Push', 'httpPushDataDropped': 'HTTP Push: Datos descartados', 'skipWr |
| 565,617 | line 565207: r2 = function() { // Original name: get, environment: r3 | r1 = {'language': 'Idioma', 'troubleshooting': 'Para solucionar problemas, toca para visitar tszheichoi.com/sensorloggerhelp', 'resetToDefaults': 'Restablecer', 'restoreSettingsTitle': 'Restaurar ajustes predeterminados', 'restoreSettingsMe |
| 565,620 | line 565207: r2 = function() { // Original name: get, environment: r3 | r3 = {'recordingMechanism': 'Mecanismo de Grabación', 'recordingWorkflow': 'Flujo de Grabación', 'timestamps': 'Tiempo', 'clock': 'Reloj', 'microphone': 'Micrófono', 'location': 'Ubicación', 'bluetooth': 'Bluetooth', 'customDecoders': 'Deco |
| 565,638 | line 565207: r2 = function() { // Original name: get, environment: r3 | r3 = {'cameraType': 'Tipo de Cámara', 'cameraTypeSubtitle': 'Qué cámara usar cuando el sensor está activo.', 'cameraTypeFront': 'Frontal', 'cameraTypeRear': 'Trasera', 'cameraFlash': 'Flash', 'cameraFlashSubtitle': 'Si usar el flash.', 'cam |
| 565,650 | line 565207: r2 = function() { // Original name: get, environment: r3 | r3 = {'infoText': 'La frecuencia de muestreo para cada sensor depende del dispositivo. La tasa de muestreo real puede ser más lenta que estos valores. Se recomienda examinar la salida para determinar la frecuencia de muestreo real.', 'camer |
| 565,737 | no nearby Original name marker | r1 = {'instruction': 'Pide a tu investigador de estudio un código de ocho dígitos o código QR para unirte a un estudio.', 'byCode': 'Por código', 'byQrCode': 'Por código QR', 'cameraPermissionsAlert': null, 'enterCode': 'Ingresar código', ' |
| 565,743 | no nearby Original name marker | r1 = {'description': 'Juega minijuegos y realiza experimentos de física con datos de sensores en tiempo real. Abre el enlace de abajo en otro dispositivo, teléfono u ordenador, y escanea el código QR aquí.', 'openInBrowser': 'Abrir en el na |
| 565,763 | no nearby Original name marker | r1 = {'batteryWarning': 'Una alta frecuencia de muestreo puede agotar la batería rápidamente.', 'changeSamplingFrequency': 'Cambiar frecuencia de muestreo', 'logAdditionalData': 'Registrar datos adicionales', 'gpsConfiguration': 'Configurac |
| 565,892 | no nearby Original name marker | r1 = {'waitingForData': '等待数据', 'waitingForDataSubtitle': '等待传感器报告数值。', 'noPlottableData': '无可绘制数据', 'noPlottableDataSubtitle': '此蓝牙数据不包含任何可绘制字段。', 'selectData': '选择数据', 'samples': '样本', 'connectingDevice': '正在连接设备以获取额外数据。', 'totalAccelerat |
| 565,896 | no nearby Original name marker | r1 = {'startRecording': '开始记录', 'end': '结束', 'endRecording': '结束记录', 'paused': '已暂停', 'seconds': '秒', 'note': '注意：', 'httpPush': 'HTTP 推送', 'httpPushDataDropped': 'HTTP 推送：数据已丢弃', 'skipWriting': '仅串流，不在本地保存记录', 'mqtt': 'MQTT', 'mqttPush': ' |
| 565,902 | no nearby Original name marker | r1 = {'language': '语言', 'troubleshooting': '如需故障排除，点击访问 tszheichoi.com/sensorloggerhelp', 'resetToDefaults': '重置为预设值', 'restoreSettingsTitle': '恢复默认设置', 'restoreSettingsMessage': '确定要将所有设置恢复为默认值吗？已收集的数据不会受到影响。', 'restore': '恢复', 'sendPhotos |
| 565,905 | no nearby Original name marker | r3 = {'recordingMechanism': '记录机制', 'recordingWorkflow': '记录工作流', 'timestamps': '时间戳', 'clock': '时钟', 'microphone': '麦克风', 'location': '位置', 'bluetooth': '蓝牙', 'customDecoders': '自定义解码器', 'additionalData': '附加数据', 'camera': '相机', 'watch': ' |
| 565,923 | no nearby Original name marker | r3 = {'cameraType': '相机类型', 'cameraTypeSubtitle': '启用相机传感器时使用哪个相机。', 'cameraTypeFront': '前置', 'cameraTypeRear': '后置', 'cameraFlash': '闪光灯', 'cameraFlashSubtitle': '是否使用闪光灯。', 'cameraFlashOn': '开启', 'cameraFlashOff': '关闭', 'cameraFlashAuto': |
| 565,935 | no nearby Original name marker | r3 = {'infoText': '每个传感器的采样频率取决于设备。实际采样率可能比这些值慢。建议检查输出以确定实际采样频率。', 'cameraWarning': '频繁的图像采样可能会导致性能问题。将图像质量设置为"最低"可能会有所帮助。或者，更改为视频模式，可以绕过采样限制。', 'bluetoothWarning': '当许多蓝牙设备处于活动状态时，频繁的蓝牙采样可能会导致性能问题。', 'ruleEngineCallout': '使用规则引擎在记录过程中动态更改采 |
| 566,022 | no nearby Original name marker | r1 = {'instruction': '向您的研究调查员索取八位数代码或二维码以加入研究。', 'byCode': '通过代码', 'byQrCode': '通过二维码', 'cameraPermissionsAlert': null, 'enterCode': '输入代码', 'scanAnotherQrCode': '扫描另一个二维码', 'invalidQrCode': '检测到无效的二维码。', 'invalidCodeAlert': null, 'viewStu |
| 566,028 | no nearby Original name marker | r1 = {'description': '使用实时传感器数据玩迷你游戏并进行物理实验。在另一台设备、手机或电脑上打开下方链接，然后在此扫描二维码。', 'openInBrowser': '在浏览器中打开', 'scanQrCode': '扫描二维码', 'scanQrCodeSubtext': '扫描 Sandbox 二维码以加入会话', 'makeYourOwn': '创建您自己的 Sandbox', 'makeYourOwnSubtext': '文档和示例代码', 'u |
| 566,048 | no nearby Original name marker | r1 = {'batteryWarning': '高采样频率可能会快速耗尽电池。', 'changeSamplingFrequency': '更改采样频率', 'logAdditionalData': '记录附加数据', 'gpsConfiguration': 'GPS配置', 'cameraConfiguration': '相机配置', 'microphoneConfiguration': '麦克风配置', 'accelerometer': null, 'gravity': |
| 566,175 | no nearby Original name marker | r1 = {'waitingForData': '等待數據', 'waitingForDataSubtitle': '等待感測器報告數值。', 'noPlottableData': '無可繪製數據', 'noPlottableDataSubtitle': '此藍牙數據不包含任何可繪製字段。', 'selectData': '選擇數據', 'samples': '樣本', 'connectingDevice': '正在連接裝置以獲取額外數據。', 'totalAccelerat |
| 566,179 | no nearby Original name marker | r1 = {'startRecording': '開始記錄', 'end': '結束', 'endRecording': '結束記錄', 'paused': '已暫停', 'seconds': '秒', 'note': '注意：', 'httpPush': 'HTTP 推送', 'httpPushDataDropped': 'HTTP 推送：資料已丟棄', 'skipWriting': '僅串流，不儲存本機錄音', 'mqtt': 'MQTT', 'mqttPush': 'M |
| 566,185 | no nearby Original name marker | r1 = {'language': '語言', 'troubleshooting': '如需排除故障，點擊訪問 tszheichoi.com/sensorloggerhelp', 'resetToDefaults': '重置為預設值', 'restoreSettingsTitle': '恢復預設設定', 'restoreSettingsMessage': '確定要將所有設定恢復為預設值嗎？已收集的資料不會受到影響。', 'restore': '恢復', 'sendPhotos |
| 566,188 | no nearby Original name marker | r3 = {'recordingMechanism': '記錄機制', 'recordingWorkflow': '記錄工作流', 'timestamps': '時間戳', 'clock': '時鐘', 'microphone': '麥克風', 'location': '位置', 'bluetooth': '藍牙', 'customDecoders': '自訂解碼器', 'additionalData': '附加數據', 'camera': '相機', 'watch': 'A |
| 566,206 | no nearby Original name marker | r3 = {'cameraType': '相機類型', 'cameraTypeSubtitle': '啟用相機感測器時使用哪個相機。', 'cameraTypeFront': '前置', 'cameraTypeRear': '後置', 'cameraFlash': '閃光燈', 'cameraFlashSubtitle': '是否使用閃光燈。', 'cameraFlashOn': '開啟', 'cameraFlashOff': '關閉', 'cameraFlashAuto': |
| 566,218 | no nearby Original name marker | r3 = {'infoText': '每個感測器的採樣頻率取決於裝置。實際採樣率可能比這些值慢。建議檢查輸出以確定實際採樣頻率。', 'cameraWarning': '頻繁的影像採樣可能會導致效能問題。將影像品質設定為"最低"可能會有所幫助。或者，更改為影片模式，可以繞過採樣限制。', 'bluetoothWarning': '當許多藍牙裝置處於活動狀態時，頻繁的藍牙採樣可能會導致效能問題。', 'ruleEngineCallout': '使用規則引擎在記錄過程中動態更改採 |
| 566,305 | no nearby Original name marker | r1 = {'instruction': '向您的研究調查員索取八位數代碼或二維碼以加入研究。', 'byCode': '通過代碼', 'byQrCode': '通過二維碼', 'cameraPermissionsAlert': null, 'enterCode': '輸入代碼', 'scanAnotherQrCode': '掃描另一個二維碼', 'invalidQrCode': '檢測到無效的二維碼。', 'invalidCodeAlert': null, 'viewStu |
| 566,311 | no nearby Original name marker | r1 = {'description': '使用即時感測器資料玩迷你遊戲並進行物理實驗。在另一台裝置、手機或電腦上開啟下方連結，然後在此掃描二維碼。', 'openInBrowser': '在瀏覽器中開啟', 'scanQrCode': '掃描二維碼', 'scanQrCodeSubtext': '掃描 Sandbox 二維碼以加入會話', 'makeYourOwn': '建立您自己的 Sandbox', 'makeYourOwnSubtext': '文件和範例程式碼', ' |
| 566,331 | no nearby Original name marker | r1 = {'batteryWarning': '高採樣頻率可能會快速耗盡電池。', 'changeSamplingFrequency': '更改採樣頻率', 'logAdditionalData': '記錄附加數據', 'gpsConfiguration': 'GPS配置', 'cameraConfiguration': '相機配置', 'microphoneConfiguration': '麥克風配置', 'accelerometer': null, 'gravity': |
| 566,458 | no nearby Original name marker | r1 = {'waitingForData': 'データ待機中', 'waitingForDataSubtitle': 'センサーからの値を待っています。', 'noPlottableData': 'プロット可能なデータなし', 'noPlottableDataSubtitle': 'このBluetoothデータにはプロット可能なフィールドが含まれていません。', 'selectData': 'データを選択', 'samples': 'サンプル', 'connectingDe |
| 566,462 | no nearby Original name marker | r1 = {'startRecording': '記録開始', 'end': '終了', 'endRecording': '記録終了', 'paused': '一時停止中', 'seconds': '秒', 'note': '注意：', 'httpPush': 'HTTP プッシュ', 'httpPushDataDropped': 'HTTP プッシュ: データ破棄', 'skipWriting': 'ストリーミングのみ、ローカル録音なし', 'mqtt': 'MQTT',  |
| 566,468 | no nearby Original name marker | r1 = {'language': '言語', 'troubleshooting': 'トラブルシューティングについては、tszheichoi.com/sensorloggerhelpをタップして訪問してください', 'resetToDefaults': 'デフォルトにリセット', 'restoreSettingsTitle': '設定をデフォルトに戻す', 'restoreSettingsMessage': 'すべての設定をデフォルトに戻しますか？収集済みのデータには影響し |
| 566,471 | no nearby Original name marker | r3 = {'recordingMechanism': '記録メカニズム', 'recordingWorkflow': '記録ワークフロー', 'timestamps': 'タイムスタンプ', 'clock': '時計', 'microphone': 'マイク', 'location': '位置情報', 'bluetooth': 'Bluetooth', 'customDecoders': 'カスタムデコーダー', 'additionalData': '追加データ', 'ca |
| 566,489 | no nearby Original name marker | r3 = {'cameraType': 'カメラタイプ', 'cameraTypeSubtitle': 'カメラセンサーが有効な場合に使用するカメラ。', 'cameraTypeFront': '前方', 'cameraTypeRear': '後方', 'cameraFlash': 'カメラフラッシュ', 'cameraFlashSubtitle': 'フラッシュを使用するかどうか。', 'cameraFlashOn': 'オン', 'cameraFlashOff': 'オフ |
| 566,501 | no nearby Original name marker | r3 = {'infoText': '各センサーのサンプリング周波数はデバイスに依存します。真のサンプリングレートはこれらの値よりも遅い場合があります。実際のサンプリング周波数を決定するために出力を調べることをお勧めします。', 'cameraWarning': '頻繁な画像サンプリングはパフォーマンスの問題を引き起こす可能性があります。画質を「最低」に設定すると役立つ場合があります。または、サンプリングの制限を回避するビデオモードに変更してください。', 'bluetoot |
| 566,588 | no nearby Original name marker | r1 = {'instruction': '研究に参加するには、研究調査員に8桁のコードまたはQRコードを尋ねてください。', 'byCode': 'コードで', 'byQrCode': 'QRコードで', 'cameraPermissionsAlert': null, 'enterCode': 'コードを入力', 'scanAnotherQrCode': '別のQRコードをスキャン', 'invalidQrCode': '無効なQRコードが検出されました。', 'inval |
| 566,594 | no nearby Original name marker | r1 = {'description': 'リアルタイムのセンサーデータでミニゲームや物理実験を楽しめます。下のリンクを別のデバイス、スマートフォン、またはパソコンで開き、ここでQRコードをスキャンしてください。', 'openInBrowser': 'ブラウザで開く', 'scanQrCode': 'QRコードをスキャン', 'scanQrCodeSubtext': 'SandboxのQRコードをスキャンしてセッションに参加', 'makeYourOwn': '自分だけのS |
| 566,614 | no nearby Original name marker | r1 = {'batteryWarning': '高いサンプリング周波数はバッテリーをすぐに消耗する可能性があります。', 'changeSamplingFrequency': 'サンプリング周波数を変更', 'logAdditionalData': '追加データをログに記録', 'gpsConfiguration': 'GPS構成', 'cameraConfiguration': 'カメラ構成', 'microphoneConfiguration': 'マイク構成', 'a |
| 566,741 | no nearby Original name marker | r1 = {'waitingForData': 'Warten auf Daten', 'waitingForDataSubtitle': 'Warten auf Werte von den Sensoren.', 'noPlottableData': 'Keine darstellbaren Daten', 'noPlottableDataSubtitle': 'Diese Bluetooth-Daten enthalten keine darstellbaren Feld |
| 566,743 | no nearby Original name marker | r1 = {'startRecording': 'Aufnahme starten', 'end': 'Beenden', 'endRecording': 'Aufn. beenden', 'paused': 'Pausiert', 'seconds': 'Sekunden', 'note': 'Hinweis:', 'httpPush': 'HTTP Push', 'httpPushDataDropped': 'HTTP Push: Daten verworfen', 's |
| 566,749 | no nearby Original name marker | r1 = {'language': 'Sprache', 'troubleshooting': 'Zur Fehlerbehebung tippen Sie auf tszheichoi.com/sensorloggerhelp', 'resetToDefaults': 'Auf Standardwerte zurücksetzen', 'restoreSettingsTitle': 'Einstellungen auf Standardwerte zurücksetzen' |
| 566,752 | no nearby Original name marker | r3 = {'recordingMechanism': 'Aufnahmemechanismus', 'recordingWorkflow': 'Aufnahme-Workflow', 'timestamps': 'Zeitstempel', 'clock': 'Uhr', 'microphone': 'Mikrofon', 'location': 'Standort', 'bluetooth': 'Bluetooth', 'customDecoders': 'Benutze |
| 566,770 | no nearby Original name marker | r3 = {'cameraType': 'Kameratyp', 'cameraTypeSubtitle': 'Welche Kamera verwendet werden soll, wenn der Kamerasensor aktiviert ist.', 'cameraTypeFront': 'Vorne', 'cameraTypeRear': 'Hinten', 'cameraFlash': 'Kamerablitz', 'cameraFlashSubtitle': |
| 566,782 | no nearby Original name marker | r3 = {'infoText': 'Die Abtastfrequenz für jeden Sensor ist geräteabhängig. Die tatsächliche Abtastrate kann langsamer als diese Werte sein. Es wird empfohlen, dass Sie die Ausgabe untersuchen, um die tatsächliche Abtastfrequenz zu bestimmen |
| 566,869 | no nearby Original name marker | r1 = {'instruction': 'Fragen Sie Ihren Studienforscher nach einem achtstelligen Code oder QR-Code, um einer Studie beizutreten.', 'byCode': 'Per Code', 'byQrCode': 'Per QR-Code', 'cameraPermissionsAlert': null, 'enterCode': 'Code eingeben', |
| 566,875 | no nearby Original name marker | r1 = {'description': 'Spielen Sie Minispiele und führen Sie Physik-Experimente mit Echtzeit-Sensordaten durch. Öffnen Sie den untenstehenden Link auf einem anderen Gerät, Telefon oder Computer, und scannen Sie den QR-Code hier.', 'openInBro |
| 566,895 | no nearby Original name marker | r1 = {'batteryWarning': 'Hohe Abtastfrequenz kann den Akku schnell entleeren.', 'changeSamplingFrequency': 'Abtastfrequenz ändern', 'logAdditionalData': 'Zusätzliche Daten protokollieren', 'gpsConfiguration': 'GPS-Konfiguration', 'cameraCon |
| 567,024 | no nearby Original name marker | r1 = {'waitingForData': 'En attente de données', 'waitingForDataSubtitle': 'En attente des valeurs rapportées par les capteurs.', 'noPlottableData': 'Aucune donnée traçable', 'noPlottableDataSubtitle': 'Ces données Bluetooth ne contiennent  |
| 567,026 | no nearby Original name marker | r1 = {'startRecording': "Démarrer l'enregistrement", 'end': 'Terminer', 'endRecording': 'Fin capture', 'paused': 'En pause', 'seconds': 'secondes', 'note': 'Note :', 'httpPush': 'HTTP Push', 'httpPushDataDropped': 'HTTP Push : Données perdu |
| 567,032 | no nearby Original name marker | r1 = {'language': 'Langue', 'troubleshooting': 'Pour le dépannage, appuyez pour visiter tszheichoi.com/sensorloggerhelp', 'resetToDefaults': 'Réinitialiser aux valeurs par défaut', 'restoreSettingsTitle': 'Restaurer les paramètres par défau |
| 567,035 | no nearby Original name marker | r3 = {'recordingMechanism': "Mécanisme d'enregistrement", 'recordingWorkflow': "Flux de travail d'enregistrement", 'timestamps': 'Horodatages', 'clock': 'Horloge', 'microphone': 'Microphone', 'location': 'Localisation', 'bluetooth': 'Blueto |
| 567,053 | no nearby Original name marker | r3 = {'cameraType': 'Type de caméra', 'cameraTypeSubtitle': 'Quelle caméra utiliser lorsque le capteur de caméra est activé.', 'cameraTypeFront': 'Avant', 'cameraTypeRear': 'Arrière', 'cameraFlash': 'Flash de la caméra', 'cameraFlashSubtitl |
| 567,065 | no nearby Original name marker | r3 = {'infoText': "La fréquence d'échantillonnage pour chaque capteur dépend de l'appareil. Le taux d'échantillonnage réel peut être plus lent que ces valeurs. Il est recommandé d'examiner la sortie pour déterminer la fréquence d'échantillo |
| 567,152 | no nearby Original name marker | r1 = {'instruction': "Demandez à l'investigateur de votre étude un code à huit chiffres ou un QR code pour rejoindre une étude.", 'byCode': 'Par code', 'byQrCode': 'Par QR code', 'cameraPermissionsAlert': null, 'enterCode': 'Entrer le code' |
| 567,158 | no nearby Original name marker | r1 = {'description': 'Jouez à des mini-jeux et réalisez des expériences de physique avec des données de capteurs en temps réel. Ouvrez le lien ci-dessous sur un autre appareil, téléphone ou ordinateur, et scannez le code QR ici.', 'openInBr |
| 567,178 | no nearby Original name marker | r1 = {'batteryWarning': "Une fréquence d'échantillonnage élevée peut vider rapidement la batterie.", 'changeSamplingFrequency': "Modifier la fréquence d'échantillonnage", 'logAdditionalData': 'Enregistrer des données supplémentaires', 'gpsC |
| 567,307 | no nearby Original name marker | r1 = {'waitingForData': 'Aguardando Dados', 'waitingForDataSubtitle': 'Aguardando valores serem reportados pelos sensores.', 'noPlottableData': 'Nenhum Dado Plotável', 'noPlottableDataSubtitle': 'Estes dados Bluetooth não contêm campos plot |
| 567,309 | no nearby Original name marker | r1 = {'startRecording': 'Iniciar Gravação', 'end': 'Encerrar', 'endRecording': 'Fim gravação', 'paused': 'Pausado', 'seconds': 'segundos', 'note': 'Nota:', 'httpPush': 'HTTP Push', 'httpPushDataDropped': 'HTTP Push: Dados descartados', 'ski |
| 567,315 | no nearby Original name marker | r1 = {'language': 'Idioma', 'troubleshooting': 'Para solução de problemas, toque para visitar tszheichoi.com/sensorloggerhelp', 'resetToDefaults': 'Redefinir para Padrões', 'restoreSettingsTitle': 'Restaurar configurações padrão', 'restoreS |
| 567,318 | no nearby Original name marker | r3 = {'recordingMechanism': 'Mecanismo de Gravação', 'recordingWorkflow': 'Fluxo de Trabalho de Gravação', 'timestamps': 'Timestamps', 'clock': 'Relógio', 'microphone': 'Microfone', 'location': 'Localização', 'bluetooth': 'Bluetooth', 'cust |
| 567,336 | no nearby Original name marker | r3 = {'cameraType': 'Tipo de Câmera', 'cameraTypeSubtitle': 'Qual câmera usar quando o sensor de câmera estiver habilitado.', 'cameraTypeFront': 'Frontal', 'cameraTypeRear': 'Traseira', 'cameraFlash': 'Flash da Câmera', 'cameraFlashSubtitle |
| 567,348 | no nearby Original name marker | r3 = {'infoText': 'A frequência de amostragem para cada sensor é dependente do dispositivo. A taxa de amostragem real pode ser mais lenta do que esses valores. É recomendado que você examine a saída para determinar a frequência de amostrage |
| 567,435 | no nearby Original name marker | r1 = {'instruction': 'Peça ao investigador do seu estudo um código de oito dígitos ou QR code para participar de um estudo.', 'byCode': 'Por Código', 'byQrCode': 'Por QR Code', 'cameraPermissionsAlert': null, 'enterCode': 'Inserir Código',  |
| 567,441 | no nearby Original name marker | r1 = {'description': 'Jogue minijogos e realize experimentos de física com dados de sensores em tempo real. Abra o link abaixo em outro dispositivo, celular ou computador, e escaneie o código QR aqui.', 'openInBrowser': 'Abrir no navegador' |
| 567,461 | no nearby Original name marker | r1 = {'batteryWarning': 'Alta frequência de amostragem pode drenar a bateria rapidamente.', 'changeSamplingFrequency': 'Alterar Frequência de Amostragem', 'logAdditionalData': 'Registrar Dados Adicionais', 'gpsConfiguration': 'Configuração  |
| 567,590 | no nearby Original name marker | r1 = {'waitingForData': '데이터 대기 중', 'waitingForDataSubtitle': '센서에서 값을 보고하기를 기다리고 있습니다.', 'noPlottableData': '플롯 가능한 데이터 없음', 'noPlottableDataSubtitle': '이 블루투스 데이터에는 플롯 가능한 필드가 포함되어 있지 않습니다.', 'selectData': '데이터 선택', 'samples': '샘플', 'conn |
| 567,594 | no nearby Original name marker | r1 = {'startRecording': '녹화 시작', 'end': '종료', 'endRecording': '녹화 종료', 'paused': '일시정지', 'seconds': '초', 'note': '참고:', 'httpPush': 'HTTP 푸시', 'httpPushDataDropped': 'HTTP 푸시: 데이터 누락됨', 'skipWriting': '스트리밍만, 로컬 녹음 없음', 'mqtt': 'MQTT', 'mqt |
| 567,600 | no nearby Original name marker | r1 = {'language': '언어', 'troubleshooting': '문제 해결을 위해 tszheichoi.com/sensorloggerhelp를 방문하세요', 'resetToDefaults': '기본값으로 재설정', 'restoreSettingsTitle': '설정을 기본값으로 복원', 'restoreSettingsMessage': '모든 설정을 기본값으로 복원하시겠습니까? 수집된 데이터에는 영향을 미치지 않습니다. |
| 567,603 | no nearby Original name marker | r3 = {'recordingMechanism': '녹화 메커니즘', 'recordingWorkflow': '녹화 워크플로', 'timestamps': '타임스탬프', 'clock': '시계', 'microphone': '마이크', 'location': '위치', 'bluetooth': '블루투스', 'customDecoders': '사용자 지정 디코더', 'additionalData': '추가 데이터', 'camera': ' |
| 567,621 | no nearby Original name marker | r3 = {'cameraType': '카메라 유형', 'cameraTypeSubtitle': '카메라 센서가 활성화될 때 사용할 카메라.', 'cameraTypeFront': '전면', 'cameraTypeRear': '후면', 'cameraFlash': '카메라 플래시', 'cameraFlashSubtitle': '플래시 사용 여부.', 'cameraFlashOn': '켜짐', 'cameraFlashOff': '꺼짐', 'c |
| 567,633 | no nearby Original name marker | r3 = {'infoText': '각 센서의 샘플링 주파수는 장치에 따라 다릅니다. 실제 샘플링 속도는 이러한 값보다 느릴 수 있습니다. 실제 샘플링 주파수를 확인하기 위해 출력을 검토하는 것이 좋습니다.', 'cameraWarning': "빈번한 이미지 샘플링은 성능 문제를 일으킬 수 있습니다. 이미지 품질을 '최저'로 설정하면 도움이 될 수 있습니다. 또는 샘플링 제한을 우회하는 비디오 모드로 변경하세요.", 'blueto |
| 567,720 | no nearby Original name marker | r1 = {'instruction': '연구에 참여하려면 연구 조사자에게 8자리 코드 또는 QR 코드를 요청하세요.', 'byCode': '코드로', 'byQrCode': 'QR 코드로', 'cameraPermissionsAlert': null, 'enterCode': '코드 입력', 'scanAnotherQrCode': '다른 QR 코드 스캔', 'invalidQrCode': '유효하지 않은 QR 코드가 감지되었습니다.',  |
| 567,726 | no nearby Original name marker | r1 = {'description': '실시간 센서 데이터로 미니 게임과 물리 실험을 즐기세요. 아래 링크를 다른 기기, 휴대폰 또는 컴퓨터에서 열고 여기서 QR 코드를 스캔하세요.', 'openInBrowser': '브라우저에서 열기', 'scanQrCode': 'QR 코드 스캔', 'scanQrCodeSubtext': 'Sandbox QR 코드를 스캔하여 세션에 참가', 'makeYourOwn': '나만의 Sandbox 만 |
| 567,746 | no nearby Original name marker | r1 = {'batteryWarning': '높은 샘플링 주파수는 배터리를 빠르게 소모할 수 있습니다.', 'changeSamplingFrequency': '샘플링 주파수 변경', 'logAdditionalData': '추가 데이터 기록', 'gpsConfiguration': 'GPS 구성', 'cameraConfiguration': '카메라 구성', 'microphoneConfiguration': '마이크 구성', 'acce |
| 567,873 | no nearby Original name marker | r1 = {'waitingForData': 'डेटा की प्रतीक्षा है', 'waitingForDataSubtitle': 'सेंसर द्वारा मानों की रिपोर्ट किए जाने की प्रतीक्षा है।', 'noPlottableData': 'कोई प्लॉट करने योग्य डेटा नहीं', 'noPlottableDataSubtitle': 'इस ब्लूटूथ डेटा में कोई प् |
| 567,877 | no nearby Original name marker | r1 = {'startRecording': 'रिकॉर्डिंग शुरू करें', 'end': 'समाप्त', 'endRecording': 'रेकॉर्ड बंद', 'paused': 'रुका हुआ', 'seconds': 'सेकंड', 'note': 'नोट:', 'httpPush': 'HTTP पुश', 'httpPushDataDropped': 'HTTP पुश: डेटा छूट गया', 'skipWriting' |
| 567,883 | no nearby Original name marker | r1 = {'language': 'भाषा', 'troubleshooting': 'समस्या निवारण के लिए, tszheichoi.com/sensorloggerhelp पर जाने के लिए टैप करें', 'resetToDefaults': 'डिफ़ॉल्ट पर रीसेट करें', 'restoreSettingsTitle': 'सेटिंग्स को डिफ़ॉल्ट पर पुनर्स्थापित करें',  |
| 567,886 | no nearby Original name marker | r3 = {'recordingMechanism': 'रिकॉर्डिंग तंत्र', 'recordingWorkflow': 'रिकॉर्डिंग वर्कफ़्लो', 'timestamps': 'टाइमस्टैम्प', 'clock': 'घड़ी', 'microphone': 'माइक्रोफोन', 'location': 'स्थान', 'bluetooth': 'ब्लूटूथ', 'customDecoders': 'कस्टम डिक |
| 567,904 | no nearby Original name marker | r3 = {'cameraType': 'कैमरा प्रकार', 'cameraTypeSubtitle': 'जब कैमरा सेंसर सक्षम हो तो किस कैमरे का उपयोग करना है।', 'cameraTypeFront': 'फ्रंट', 'cameraTypeRear': 'रियर', 'cameraFlash': 'कैमरा फ्लैश', 'cameraFlashSubtitle': 'क्या फ्लैश का उप |
| 567,916 | no nearby Original name marker | r3 = {'infoText': 'प्रत्येक सेंसर के लिए सैंपलिंग फ्रीक्वेंसी डिवाइस पर निर्भर होती है। वास्तविक सैंपलिंग दर इन मानों से धीमी हो सकती है। यह अनुशंसा की जाती है कि आप वास्तविक सैंपलिंग फ्रीक्वेंसी निर्धारित करने के लिए आउटपुट की जांच करें।', |
| 568,003 | no nearby Original name marker | r1 = {'instruction': 'अध्ययन में शामिल होने के लिए अपने अध्ययन अन्वेषक से आठ अंकों का कोड या QR कोड मांगें।', 'byCode': 'कोड द्वारा', 'byQrCode': 'QR कोड द्वारा', 'cameraPermissionsAlert': null, 'enterCode': 'कोड दर्ज करें', 'scanAnotherQrC |
| 568,009 | no nearby Original name marker | r1 = {'description': 'रियल-टाइम सेंसर डेटा के साथ मिनी-गेम खेलें और भौतिकी प्रयोग करें। नीचे दिए गए लिंक को किसी अन्य डिवाइस, फ़ोन या कंप्यूटर पर खोलें, और यहाँ QR कोड स्कैन करें।', 'openInBrowser': 'ब्राउज़र में खोलें', 'scanQrCode': 'QR क |
| 568,029 | no nearby Original name marker | r1 = {'batteryWarning': 'उच्च सैंपलिंग फ्रीक्वेंसी बैटरी को जल्दी खत्म कर सकती है।', 'changeSamplingFrequency': 'सैंपलिंग फ्रीक्वेंसी बदलें', 'logAdditionalData': 'अतिरिक्त डेटा लॉग करें', 'gpsConfiguration': 'GPS कॉन्फ़िगरेशन', 'cameraConf |
| 568,156 | no nearby Original name marker | r1 = {'waitingForData': 'Đang chờ dữ liệu', 'waitingForDataSubtitle': 'Đang chờ giá trị được báo cáo từ cảm biến.', 'noPlottableData': 'Không có dữ liệu để vẽ', 'noPlottableDataSubtitle': 'Dữ liệu Bluetooth này không chứa trường nào có thể  |
| 568,158 | no nearby Original name marker | r1 = {'annotationHint': 'Để thêm chú thích trong phiên ghi, nhấn biểu tượng bút chì trên màn hình Ghi dữ liệu. Nhấn và giữ để điều khiển thời lượng.', 'loadingData': 'Đang tải %{progress}%', 'samplingThinned': 'Đang hiển thị toàn bộ dữ liệu |
| 568,160 | no nearby Original name marker | r1 = {'startRecording': 'Bắt đầu ghi', 'end': 'Kết thúc', 'endRecording': 'Kết thúc ghi', 'paused': 'Đã tạm dừng', 'seconds': 'giây', 'note': 'Ghi chú:', 'httpPush': 'HTTP Push', 'httpPushDataDropped': 'HTTP Push: Đã bỏ dữ liệu', 'skipWriti |
| 568,166 | no nearby Original name marker | r1 = {'language': 'Ngôn ngữ', 'troubleshooting': 'Để khắc phục sự cố, nhấn để truy cập tszheichoi.com/sensorloggerhelp', 'resetToDefaults': 'Đặt lại mặc định', 'restoreSettingsTitle': 'Khôi phục cài đặt mặc định', 'restoreSettingsMessage':  |
| 568,169 | no nearby Original name marker | r3 = {'recordingMechanism': 'Cơ chế ghi', 'recordingWorkflow': 'Quy trình ghi', 'timestamps': 'Dấu thời gian', 'clock': 'Đồng hồ', 'microphone': 'Micrô', 'location': 'Vị trí', 'bluetooth': 'Bluetooth', 'customDecoders': 'Bộ giải mã tùy chỉn |
| … | … | 204 further hits omitted from this table |

### CameraMask — 3 exact line hit(s)

| Source line | Nearest function marker | Exact line |
|---:|---|---|
| 1,437,243 | line 1437161: r22 = function() { // Original name: onInitialized, environment: r7 | r31 = r30.CameraMask; |
| 1,468,910 | line 1468905: r4 = function() { // Original name: get, environment: r2 | r4 = 'CameraMask'; |
| 1,468,933 | line 1468933: r1 = function(a0) { // Original name: CameraMask, environment: r2 | r1 = function(a0) { // Original name: CameraMask, environment: r2 |

### CaptureCountdown — 9 exact line hit(s)

| Source line | Nearest function marker | Exact line |
|---:|---|---|
| 1,457,755 | line 1457755: r2 = function(a0) { // Original name: CaptureCountdown, environment: r3 | r2 = function(a0) { // Original name: CaptureCountdown, environment: r3 |
| 1,457,893 | line 1457893: r31 = function() { // Original name: CaptureCountdownJs1, environment: r30 | r31 = function() { // Original name: CaptureCountdownJs1, environment: r30 |
| 1,457,999 | line 1457999: r30 = function(a0, a1) { // Original name: CaptureCountdownJs2, environment: r30 | r30 = function(a0, a1) { // Original name: CaptureCountdownJs2, environment: r30 |
| 1,458,092 | line 1458092: r26 = function() { // Original name: CaptureCountdownJs3, environment: r26 | r26 = function() { // Original name: CaptureCountdownJs3, environment: r26 |
| 1,458,170 | line 1458170: r21 = function() { // Original name: CaptureCountdownJs4, environment: r21 | r21 = function() { // Original name: CaptureCountdownJs4, environment: r21 |
| 1,458,309 | line 1458262: r2 = function() { // Original name: get, environment: r3 | r2 = {'code': '(function CaptureCountdownJs1(){const[captureTimestamp]=this.__closure;return captureTimestamp.value;})'}; |
| 1,458,311 | line 1458262: r2 = function() { // Original name: get, environment: r3 | r2 = {'code': '(function CaptureCountdownJs2(current,previous){const[progress,withTiming,intervalMs,Easing]=this.__closure;if(current!==previous&&current!==0){progress.value=0;progress.value=withTiming(1,{duration:intervalMs,easing:Easing.l |
| 1,458,313 | line 1458262: r2 = function() { // Original name: get, environment: r3 | r2 = {'code': '(function CaptureCountdownJs3(){const[perimeter,progress]=this.__closure;return{strokeDashoffset:Math.max(0.0001,perimeter*(1-progress.value))};})'}; |
| 1,458,315 | line 1458262: r2 = function() { // Original name: get, environment: r3 | r2 = {'code': '(function CaptureCountdownJs4(){const[interpolate,progress]=this.__closure;return{opacity:interpolate(progress.value,[0,0.05,0.85,1],[0,1,1,0])};})'}; |

### captureTimestamp — 7 exact line hit(s)

| Source line | Nearest function marker | Exact line |
|---:|---|---|
| 1,436,278 | line 1436265: r5 = function(a0) { // Original name: CameraIcon, environment: r6 | r24 = r8.captureTimestamp; |
| 1,437,271 | line 1437161: r22 = function() { // Original name: onInitialized, environment: r7 | r16 = {'width': null, 'height': null, 'borderRadius': 10, 'captureTimestamp': null, 'intervalMs': null, 'isRecording': null, 'accentColor': null}; |
| 1,450,947 | line 1450898: r30 = function(a0) { // Original name: renderItem, environment: r22 | r4 = {'item': null, 'navigation': null, 'isSensorEnabled': null, 'disabled': null, 'setSensorEnabled': null, 'isRecording': null, 'hasPermission': null, 'requestPermission': null, 'samplingFrequency': null, 'accentColor': null, 'camera': nu |
| 1,453,676 | line 1453659: r11 = function(a0) { // Original name: ItemInternal, environment: r6 | r40 = r8.captureTimestamp; |
| 1,453,967 | line 1453659: r11 = function(a0) { // Original name: ItemInternal, environment: r6 | r37 = {'setHideTitle': null, 'camera': null, 'isRecording': null, 'viewFinderSize': null, 'setViewFinderSize': null, 'exposure': null, 'captureTimestamp': null}; |
| 1,457,762 | line 1457755: r2 = function(a0) { // Original name: CaptureCountdown, environment: r3 | r30 = r19.captureTimestamp; |
| 1,458,309 | line 1458262: r2 = function() { // Original name: get, environment: r3 | r2 = {'code': '(function CaptureCountdownJs1(){const[captureTimestamp]=this.__closure;return captureTimestamp.value;})'}; |

### intervalMs — 7 exact line hit(s)

| Source line | Nearest function marker | Exact line |
|---:|---|---|
| 1,437,271 | line 1437161: r22 = function() { // Original name: onInitialized, environment: r7 | r16 = {'width': null, 'height': null, 'borderRadius': 10, 'captureTimestamp': null, 'intervalMs': null, 'isRecording': null, 'accentColor': null}; |
| 1,457,763 | line 1457755: r2 = function(a0) { // Original name: CaptureCountdown, environment: r3 | r20 = r19.intervalMs; |
| 1,458,311 | line 1458262: r2 = function() { // Original name: get, environment: r3 | r2 = {'code': '(function CaptureCountdownJs2(current,previous){const[progress,withTiming,intervalMs,Easing]=this.__closure;if(current!==previous&&current!==0){progress.value=0;progress.value=withTiming(1,{duration:intervalMs,easing:Easing.l |
| 1,478,761 | line 1478728: r1 = function* (a0) { // Original name: ?anon_2__loop, environment: r1 | r9 = r8.intervalMs; |
| 1,480,464 | line 1480351: r7 = function() { // Original name: get, environment: r7 | r6 = {'name': 'Battery', 'intervalMs': 1000}; |
| 1,480,466 | line 1480351: r7 = function() { // Original name: get, environment: r7 | r6 = {'name': 'Battery Temp', 'intervalMs': 1000}; |
| 1,480,468 | line 1480351: r7 = function() { // Original name: get, environment: r7 | r6 = {'name': 'Brightness', 'intervalMs': 1000}; |

### frameProcessor — 24 exact line hit(s)

| Source line | Nearest function marker | Exact line |
|---:|---|---|
| 943,392 | line 943373: r5 = function(a0) { // Original name: onPreviewOrientationChanged | r4 = r4.frameProcessor; |
| 943,404 | line 943373: r5 = function(a0) { // Original name: onPreviewOrientationChanged | r2 = r2.frameProcessor; |
| 943,494 | line 943487: r5 = function() { // Original name: onViewReady | r1 = r1.frameProcessor; |
| 943,500 | line 943487: r5 = function() { // Original name: onViewReady | r1 = r1.frameProcessor; |
| 943,501 | line 943487: r5 = function() { // Original name: onViewReady | r1 = r1.frameProcessor; |
| 943,504 | line 943487: r5 = function() { // Original name: onViewReady | r1 = r1.frameProcessor; |
| 943,505 | line 943487: r5 = function() { // Original name: onViewReady | r1 = r1.frameProcessor; |
| 943,572 | line 943561: r5 = function() { // Original name: componentDidUpdate | r5 = r3.frameProcessor; |
| 943,578 | line 943561: r5 = function() { // Original name: componentDidUpdate | r6 = r5.frameProcessor; |
| 943,590 | line 943561: r5 = function() { // Original name: componentDidUpdate | r3 = r5.frameProcessor; |
| 943,597 | line 943561: r5 = function() { // Original name: componentDidUpdate | r3 = r5.frameProcessor; |
| 943,612 | line 943606: r5 = function() { // Original name: render, environment: r2 | r18 = r13.frameProcessor; |
| 943,619 | line 943606: r5 = function() { // Original name: render, environment: r2 | r25 = Object.assign(Object.create(r3), {'device': 0, 'frameProcessor': 0, 'codeScanner': 0, 'enableFpsGraph': 0, 'fps': 0, 'videoBitRate': 0}); |
| 1,048,800 | line 1048799: r4 = function(a0) { // Original name: createFrameProcessor, environment: r2 | r1 = {'frameProcessor': null, 'type': 'readonly'}; |
| 1,048,818 | line 1048810: r4 = function(a0, a1) { // Original name: useFrameProcessor, environment: r2 | r1 = {'frameProcessor': null, 'type': 'readonly'}; |
| 1,048,957 | line 1048911: r4 = function(a0) { // Original name: reactNativeVisionCamera_withFrameRefCountingTs1, environment: r4 | r1 = {'code': '(function reactNativeVisionCamera_withFrameRefCountingTs1(frame){const[frameProcessor,throwErrorOnJS]=this.__closure;const internal=frame;internal.incrementRefCount();try{frameProcessor(frame);}catch(e){throwErrorOnJS(e);}fin |
| 1,049,481 | line 1049473: r4 = function() { // Original name: get, environment: r5 | r4 = {'code': '(function getLastFrameProcessorCall_reactNativeVisionCamera_runAtTargetFpsTs1(frameProcessorFuncId){var _global$__frameProces,_global$__frameProces2;return(_global$__frameProces=(_global$__frameProces2=global.__frameProcessor |
| 1,049,503 | line 1049499: r7 = function(a0) { // Original name: getLastFrameProcessorCall, environment: r5 | r5 = r3.__frameProcessorRunAtTargetFpsMap; |
| 1,049,523 | line 1049499: r7 = function(a0) { // Original name: getLastFrameProcessorCall, environment: r5 | r4 = {'code': '(function setLastFrameProcessorCall_reactNativeVisionCamera_runAtTargetFpsTs2(frameProcessorFuncId,value){if(global.__frameProcessorRunAtTargetFpsMap==null)global.__frameProcessorRunAtTargetFpsMap={};global.__frameProcessorRu |
| 1,049,544 | line 1049540: r4 = function(a0, a1) { // Original name: setLastFrameProcessorCall, environment: r5 | r2 = r1.__frameProcessorRunAtTargetFpsMap; |
| 1,049,549 | line 1049540: r4 = function(a0, a1) { // Original name: setLastFrameProcessorCall, environment: r5 | r1['__frameProcessorRunAtTargetFpsMap'] = r2; |
| 1,049,553 | line 1049540: r4 = function(a0, a1) { // Original name: setLastFrameProcessorCall, environment: r5 | r1 = r1.__frameProcessorRunAtTargetFpsMap; |
| 1,050,281 | line 1050082: r5 = function(a0) { // Original name: reactNativeVisionCamera_useSkiaFrameProcessorTs7, environment: r5 | r4 = {'frameProcessor': null, 'type': 'drawable-skia', 'offscreenTextures': null, 'previewOrientation': null}; |
| 1,050,957 | line 1050910: r4 = function(a0) { // Original name: getSurfaceSize | r4 = {'code': "(function reactNativeVisionCamera_useSkiaFrameProcessorTs10(frame){const[getSkiaSurface,createDrawableProxy,Skia,withRotatedFrame,previewOrientation,frameProcessor,offscreenTextures]=this.__closure;const surface=getSkiaSurfac |

### takePhoto — 6 exact line hit(s)

| Source line | Nearest function marker | Exact line |
|---:|---|---|
| 941,544 | line 941514: r5 = function() { // Original name: get handle, environment: r2 | r6 = 'takePhoto'; |
| 941,545 | line 941545: r5 = async function(a0) { // Original name: takePhoto, environment: r2 | r5 = async function(a0) { // Original name: takePhoto, environment: r2 |
| 941,551 | line 941551: r2 = function* (a0) { // Original name: ?anon_0_takePhoto, environment: r1 | r2 = function* (a0) { // Original name: ?anon_0_takePhoto, environment: r1 |
| 941,560 | line 941560: r1 = function* (a0) { // Original name: ?anon_0_takePhoto, environment: r1 | r1 = function* (a0) { // Original name: ?anon_0_takePhoto, environment: r1 |
| 941,632 | line 941560: r1 = function* (a0) { // Original name: ?anon_0_takePhoto, environment: r1 | r14 = r15.takePhoto; |
| 1,448,235 | line 1448171: r1 = function* () { // Original name: ?anon_0_, environment: r1 | r7 = r8.takePhoto; |

### startRecording — 53 exact line hit(s)

| Source line | Nearest function marker | Exact line |
|---:|---|---|
| 433,243 | line 433149: r4 = function() { // Original name: startBuffering, environment: r2 | r5 = 'startRecording'; |
| 433,244 | line 433244: r4 = function() { // Original name: startRecording, environment: r2 | r4 = function() { // Original name: startRecording, environment: r2 |
| 433,683 | line 433667: r4 = function() { // Original name: resume, environment: r2 | r2 = r3.startRecording; |
| 433,788 | line 433713: r1 = function* () { // Original name: ?anon_0_sendBufferedReplayOrFlush, environment: r1 | r7 = r8.startRecording; |
| 434,400 | line 434321: r5 = function() { // Original name: _initializeRecording, environment: r2 | r4 = r3.startRecording; |
| 530,634 | line 530634: r3 = function(a0, a1, a2, a3) { // Original name: startRecordingBackground, environment: r4 | r3 = function(a0, a1, a2, a3) { // Original name: startRecordingBackground, environment: r4 |
| 530,940 | line 530634: r3 = function(a0, a1, a2, a3) { // Original name: startRecordingBackground, environment: r4 | r7 = r8.startRecordingBackground; |
| 531,012 | line 530979: r5 = function() { // Original name: remove, environment: r5 | r7['startRecordingBackground'] = r3; |
| 531,013 | line 531013: r3 = function(a0, a1) { // Original name: startRecording, environment: r4 | r3 = function(a0, a1) { // Original name: startRecording, environment: r4 |
| 531,064 | line 531013: r3 = function(a0, a1) { // Original name: startRecording, environment: r4 | r3 = r5.startRecording; |
| 531,118 | line 531085: r4 = function() { // Original name: remove, environment: r4 | r7['startRecording'] = r3; |
| 565,330 | line 565207: r2 = function() { // Original name: get, environment: r3 | r1 = {'startRecording': 'Start Recording', 'end': 'End', 'endRecording': 'End Recording', 'paused': 'Paused', 'seconds': 'seconds', 'note': 'Note:', 'httpPush': 'HTTP Push', 'httpPushDataDropped': 'HTTP Push: Data Dropped', 'skipWriting': ' |
| 565,341 | line 565207: r2 = function() { // Original name: get, environment: r3 | r3 = {'confirmBeforeEnding': 'Confirm Before Ending', 'confirmBeforeEndingSubtitle': 'Displays a dialogue when tapping the "End Recording" button to prevent accidental inputs.', 'smartName': 'Smart Name', 'smartNameSubtitle': 'Automatically |
| 565,611 | line 565207: r2 = function() { // Original name: get, environment: r3 | r1 = {'startRecording': 'Iniciar Grabación', 'end': 'Fin', 'endRecording': 'Fin grabación', 'paused': 'Pausado', 'seconds': 'segundos', 'note': 'Nota:', 'httpPush': 'HTTP Push', 'httpPushDataDropped': 'HTTP Push: Datos descartados', 'skipWr |
| 565,622 | line 565207: r2 = function() { // Original name: get, environment: r3 | r3 = {'confirmBeforeEnding': 'Confirmar Antes', 'confirmBeforeEndingSubtitle': 'Muestra un diálogo al tocar "Finalizar" para evitar entradas accidentales.', 'smartName': 'Nombre Inteligente', 'smartNameSubtitle': 'Nombra grabaciones automát |
| 565,896 | no nearby Original name marker | r1 = {'startRecording': '开始记录', 'end': '结束', 'endRecording': '结束记录', 'paused': '已暂停', 'seconds': '秒', 'note': '注意：', 'httpPush': 'HTTP 推送', 'httpPushDataDropped': 'HTTP 推送：数据已丢弃', 'skipWriting': '仅串流，不在本地保存记录', 'mqtt': 'MQTT', 'mqttPush': ' |
| 565,907 | no nearby Original name marker | r3 = {'confirmBeforeEnding': '结束前确认', 'confirmBeforeEndingSubtitle': '点击"结束记录"按钮时显示对话框，防止意外操作。', 'smartName': '智能命名', 'smartNameSubtitle': '如果启用位置传感器，根据位置自动命名数据记录。', 'keepAwake': '屏幕常亮', 'keepAwakeSubtitle': '保持屏幕开启，防止设备锁定。对于可能无法在后台工作的相机和蓝牙 |
| 566,179 | no nearby Original name marker | r1 = {'startRecording': '開始記錄', 'end': '結束', 'endRecording': '結束記錄', 'paused': '已暫停', 'seconds': '秒', 'note': '注意：', 'httpPush': 'HTTP 推送', 'httpPushDataDropped': 'HTTP 推送：資料已丟棄', 'skipWriting': '僅串流，不儲存本機錄音', 'mqtt': 'MQTT', 'mqttPush': 'M |
| 566,190 | no nearby Original name marker | r3 = {'confirmBeforeEnding': '結束前確認', 'confirmBeforeEndingSubtitle': '點擊"結束記錄"按鈕時顯示對話框，防止意外操作。', 'smartName': '智慧命名', 'smartNameSubtitle': '如果啟用位置感測器，根據位置自動命名數據記錄。', 'keepAwake': '螢幕常亮', 'keepAwakeSubtitle': '保持螢幕開啟，防止裝置鎖定。對於可能無法在後台工作的相機和藍牙 |
| 566,462 | no nearby Original name marker | r1 = {'startRecording': '記録開始', 'end': '終了', 'endRecording': '記録終了', 'paused': '一時停止中', 'seconds': '秒', 'note': '注意：', 'httpPush': 'HTTP プッシュ', 'httpPushDataDropped': 'HTTP プッシュ: データ破棄', 'skipWriting': 'ストリーミングのみ、ローカル録音なし', 'mqtt': 'MQTT',  |
| 566,473 | no nearby Original name marker | r3 = {'confirmBeforeEnding': '終了前に確認', 'confirmBeforeEndingSubtitle': '「記録終了」ボタンをタップしたときにダイアログを表示して、誤入力を防ぎます。', 'smartName': '自動命名', 'smartNameSubtitle': '位置情報センサーが有効な場合、位置に基づいてデータ記録に自動的に名前を付けます。', 'keepAwake': 'スリープ防止', 'keepAwakeSubtitle' |
| 566,743 | no nearby Original name marker | r1 = {'startRecording': 'Aufnahme starten', 'end': 'Beenden', 'endRecording': 'Aufn. beenden', 'paused': 'Pausiert', 'seconds': 'Sekunden', 'note': 'Hinweis:', 'httpPush': 'HTTP Push', 'httpPushDataDropped': 'HTTP Push: Daten verworfen', 's |
| 566,754 | no nearby Original name marker | r3 = {'confirmBeforeEnding': 'Vor Beendigung bestätigen', 'confirmBeforeEndingSubtitle': 'Zeigt einen Dialog beim Tippen auf die Schaltfläche "Aufnahme beenden" an, um versehentliche Eingaben zu verhindern.', 'smartName': 'Intelligenter Nam |
| 567,026 | no nearby Original name marker | r1 = {'startRecording': "Démarrer l'enregistrement", 'end': 'Terminer', 'endRecording': 'Fin capture', 'paused': 'En pause', 'seconds': 'secondes', 'note': 'Note :', 'httpPush': 'HTTP Push', 'httpPushDataDropped': 'HTTP Push : Données perdu |
| 567,037 | no nearby Original name marker | r3 = {'confirmBeforeEnding': 'Confirmer avant de terminer', 'confirmBeforeEndingSubtitle': 'Affiche une boîte de dialogue lors de l\'appui sur le bouton "Terminer l\'enregistrement" pour éviter les entrées accidentelles.', 'smartName': 'Nom |
| 567,309 | no nearby Original name marker | r1 = {'startRecording': 'Iniciar Gravação', 'end': 'Encerrar', 'endRecording': 'Fim gravação', 'paused': 'Pausado', 'seconds': 'segundos', 'note': 'Nota:', 'httpPush': 'HTTP Push', 'httpPushDataDropped': 'HTTP Push: Dados descartados', 'ski |
| 567,320 | no nearby Original name marker | r3 = {'confirmBeforeEnding': 'Confirmar Antes de Encerrar', 'confirmBeforeEndingSubtitle': 'Exibe um diálogo ao tocar no botão "Encerrar Gravação" para evitar entradas acidentais.', 'smartName': 'Nome Inteligente', 'smartNameSubtitle': 'Nom |
| 567,594 | no nearby Original name marker | r1 = {'startRecording': '녹화 시작', 'end': '종료', 'endRecording': '녹화 종료', 'paused': '일시정지', 'seconds': '초', 'note': '참고:', 'httpPush': 'HTTP 푸시', 'httpPushDataDropped': 'HTTP 푸시: 데이터 누락됨', 'skipWriting': '스트리밍만, 로컬 녹음 없음', 'mqtt': 'MQTT', 'mqt |
| 567,605 | no nearby Original name marker | r3 = {'confirmBeforeEnding': '종료 전 확인', 'confirmBeforeEndingSubtitle': "실수로 입력하는 것을 방지하기 위해 '녹화 종료' 버튼을 탭할 때 대화 상자를 표시합니다.", 'smartName': '스마트 이름', 'smartNameSubtitle': '위치 센서가 활성화된 경우 위치를 기반으로 녹화에 자동으로 이름을 지정합니다.', 'keepAwake': '화면 켜짐 유지', |
| 567,877 | no nearby Original name marker | r1 = {'startRecording': 'रिकॉर्डिंग शुरू करें', 'end': 'समाप्त', 'endRecording': 'रेकॉर्ड बंद', 'paused': 'रुका हुआ', 'seconds': 'सेकंड', 'note': 'नोट:', 'httpPush': 'HTTP पुश', 'httpPushDataDropped': 'HTTP पुश: डेटा छूट गया', 'skipWriting' |
| 567,888 | no nearby Original name marker | r3 = {'confirmBeforeEnding': 'समाप्त करने से पहले पुष्टि करें', 'confirmBeforeEndingSubtitle': 'आकस्मिक इनपुट को रोकने के लिए "रिकॉर्डिंग समाप्त करें" बटन टैप करते समय एक संवाद प्रदर्शित करता है।', 'smartName': 'स्मार्ट नाम', 'smartNameSubt |
| 568,160 | no nearby Original name marker | r1 = {'startRecording': 'Bắt đầu ghi', 'end': 'Kết thúc', 'endRecording': 'Kết thúc ghi', 'paused': 'Đã tạm dừng', 'seconds': 'giây', 'note': 'Ghi chú:', 'httpPush': 'HTTP Push', 'httpPushDataDropped': 'HTTP Push: Đã bỏ dữ liệu', 'skipWriti |
| 568,171 | no nearby Original name marker | r3 = {'confirmBeforeEnding': 'Xác nhận trước khi kết thúc', 'confirmBeforeEndingSubtitle': 'Hiển thị hộp thoại khi nhấn nút "Kết thúc ghi" để ngăn thao tác nhầm.', 'smartName': 'Đặt tên thông minh', 'smartNameSubtitle': 'Tự động đặt tên bản |
| 568,443 | no nearby Original name marker | r1 = {'startRecording': 'Kaydı Başlat', 'end': 'Bitir', 'endRecording': 'Kaydı Bitir', 'paused': 'Duraklatıldı', 'seconds': 'saniye', 'note': 'Not:', 'httpPush': 'HTTP Push', 'httpPushDataDropped': 'HTTP Push: Veri Kaybedildi', 'skipWriting |
| 568,454 | no nearby Original name marker | r3 = {'confirmBeforeEnding': 'Bitirmeden Önce Onayla', 'confirmBeforeEndingSubtitle': 'Yanlışlıkla girişleri önlemek için "Kaydı Bitir" düğmesine dokunulduğunda bir iletişim kutusu görüntüler.', 'smartName': 'Akıllı Ad', 'smartNameSubtitle' |
| 568,726 | no nearby Original name marker | r1 = {'startRecording': 'Mulai Rekaman', 'end': 'Akhiri', 'endRecording': 'Akhiri Rekaman', 'paused': 'Dijeda', 'seconds': 'detik', 'note': 'Catatan:', 'httpPush': 'HTTP Push', 'httpPushDataDropped': 'HTTP Push: Data Terbuang', 'skipWriting |
| 568,737 | no nearby Original name marker | r3 = {'confirmBeforeEnding': 'Konfirmasi Sebelum Mengakhiri', 'confirmBeforeEndingSubtitle': 'Menampilkan dialog saat mengetuk tombol "Akhiri Rekaman" untuk mencegah input yang tidak disengaja.', 'smartName': 'Nama Pintar', 'smartNameSubtit |
| 932,764 | line 932725: r10 = function(a0, a1, a2) { // Original name: subscribe, environment: r5 | r3 = r1.startRecording; |
| 932,769 | line 932725: r10 = function(a0, a1, a2) { // Original name: subscribe, environment: r5 | r4 = r1.startRecordingBackground; |
| 941,906 | line 941859: r5 = function(a0) { // Original name: getBitRateMultiplier | r6 = 'startRecording'; |
| 941,907 | line 941907: r5 = function(a0) { // Original name: startRecording, environment: r2 | r5 = function(a0) { // Original name: startRecording, environment: r2 |
| 941,969 | line 941934: r4 = function(a0, a1) { // Original name: onRecordCallback, environment: r2 | r2 = r3.startRecording; |
| 1,186,582 | line 1186540: r30 = function(a0) { // Original name: setValue, environment: r12 | r26 = 'settings.recordingMechanism.startRecordingOnBoot'; |
| 1,186,587 | line 1186540: r30 = function(a0) { // Original name: setValue, environment: r12 | r25 = 'settings.recordingMechanism.startRecordingOnBootSubtitle'; |
| 1,441,001 | line 1440734: r1 = function* () { // Original name: ?anon_0_, environment: r1 | r60 = r60.startRecordingActivity; |
| 1,448,463 | line 1448443: r1 = function* () { // Original name: ?anon_0_, environment: r1 | r5 = r6.startRecording; |
| 1,452,433 | line 1452424: r7 = function(a0, a1) { // Original name: getTitle, environment: r6 | r0 = 'logger.startRecording'; |
| 1,457,723 | line 1457723: r1 = function() { // Original name: startRecordingActivity | r1 = function() { // Original name: startRecordingActivity |
| 1,457,727 | line 1457723: r1 = function() { // Original name: startRecordingActivity | r2['startRecordingActivity'] = r1; |
| 1,458,516 | line 1458516: r5 = async function(a0, a1, a2) { // Original name: startRecording, environment: r2 | r5 = async function(a0, a1, a2) { // Original name: startRecording, environment: r2 |
| 1,458,522 | line 1458522: r2 = function* (a0, a1, a2) { // Original name: ?anon_2_startRecording, environment: r2 | r2 = function* (a0, a1, a2) { // Original name: ?anon_2_startRecording, environment: r2 |
| 1,458,533 | line 1458533: r1 = function* (a0, a1, a2) { // Original name: ?anon_2_startRecording, environment: r1 | r1 = function* (a0, a1, a2) { // Original name: ?anon_2_startRecording, environment: r1 |
| 1,478,251 | no nearby Original name marker | r6 = r0.startRecordingBackground; |

### stopRecording — 23 exact line hit(s)

| Source line | Nearest function marker | Exact line |
|---:|---|---|
| 433,321 | line 433244: r4 = function() { // Original name: startRecording, environment: r2 | r3['_stopRecording'] = r1; |
| 433,332 | line 433244: r4 = function() { // Original name: startRecording, environment: r2 | r5 = 'stopRecording'; |
| 433,333 | line 433333: r4 = function() { // Original name: stopRecording | r4 = function() { // Original name: stopRecording |
| 433,338 | line 433333: r4 = function() { // Original name: stopRecording | r0 = r2._stopRecording; |
| 433,341 | line 433333: r4 = function() { // Original name: stopRecording | r0 = r2._stopRecording; |
| 433,344 | line 433333: r4 = function() { // Original name: stopRecording | r2['_stopRecording'] = r0; |
| 433,503 | line 433373: r1 = function* () { // Original name: ?anon_0_stop, environment: r1 | r20 = r19.stopRecording; |
| 433,648 | line 433639: r4 = function() { // Original name: pause, environment: r2 | r2 = r3.stopRecording; |
| 433,742 | line 433713: r1 = function* () { // Original name: ?anon_0_sendBufferedReplayOrFlush, environment: r1 | r8 = r10.stopRecording; |
| 433,982 | line 433976: r4 = function() { // Original name: triggerUserActivity | r1 = r2._stopRecording; |
| 530,988 | line 530979: r5 = function() { // Original name: remove, environment: r5 | r3 = r4.stopRecordingBackground; |
| 531,094 | line 531085: r4 = function() { // Original name: remove, environment: r4 | r3 = r4.stopRecording; |
| 934,030 | line 934030: r11 = async function(a0) { // Original name: stopRecording, environment: r5 | r11 = async function(a0) { // Original name: stopRecording, environment: r5 |
| 934,036 | line 934036: r2 = function* (a0) { // Original name: ?anon_2_stopRecording, environment: r1 | r2 = function* (a0) { // Original name: ?anon_2_stopRecording, environment: r1 |
| 934,042 | line 934042: r1 = function* (a0) { // Original name: ?anon_2_stopRecording, environment: r1 | r1 = function* (a0) { // Original name: ?anon_2_stopRecording, environment: r1 |
| 934,380 | line 934184: r1 = function* (a0) { // Original name: ?anon_0_, environment: r1 | r9['stopRecording'] = r11; |
| 942,287 | line 942155: r1 = function* () { // Original name: ?anon_0_resumeRecording, environment: r1 | r6 = 'stopRecording'; |
| 942,288 | line 942288: r5 = async function() { // Original name: stopRecording, environment: r2 | r5 = async function() { // Original name: stopRecording, environment: r2 |
| 942,294 | line 942294: r2 = function* () { // Original name: ?anon_0_stopRecording, environment: r1 | r2 = function* () { // Original name: ?anon_0_stopRecording, environment: r1 |
| 942,301 | line 942301: r1 = function* () { // Original name: ?anon_0_stopRecording, environment: r1 | r1 = function* () { // Original name: ?anon_0_stopRecording, environment: r1 |
| 942,371 | line 942301: r1 = function* () { // Original name: ?anon_0_stopRecording, environment: r1 | r12 = r13.stopRecording; |
| 1,444,651 | line 1444412: r1 = function* () { // Original name: ?anon_0_, environment: r1 | r9 = r7.stopRecording; |
| 1,448,660 | line 1448612: r1 = function* () { // Original name: ?anon_0_stopVideo, environment: r1 | r5 = r7.stopRecording; |

### intervalMs — 7 exact line hit(s)

| Source line | Nearest function marker | Exact line |
|---:|---|---|
| 1,437,271 | line 1437161: r22 = function() { // Original name: onInitialized, environment: r7 | r16 = {'width': null, 'height': null, 'borderRadius': 10, 'captureTimestamp': null, 'intervalMs': null, 'isRecording': null, 'accentColor': null}; |
| 1,457,763 | line 1457755: r2 = function(a0) { // Original name: CaptureCountdown, environment: r3 | r20 = r19.intervalMs; |
| 1,458,311 | line 1458262: r2 = function() { // Original name: get, environment: r3 | r2 = {'code': '(function CaptureCountdownJs2(current,previous){const[progress,withTiming,intervalMs,Easing]=this.__closure;if(current!==previous&&current!==0){progress.value=0;progress.value=withTiming(1,{duration:intervalMs,easing:Easing.l |
| 1,478,761 | line 1478728: r1 = function* (a0) { // Original name: ?anon_2__loop, environment: r1 | r9 = r8.intervalMs; |
| 1,480,464 | line 1480351: r7 = function() { // Original name: get, environment: r7 | r6 = {'name': 'Battery', 'intervalMs': 1000}; |
| 1,480,466 | line 1480351: r7 = function() { // Original name: get, environment: r7 | r6 = {'name': 'Battery Temp', 'intervalMs': 1000}; |
| 1,480,468 | line 1480351: r7 = function() { // Original name: get, environment: r7 | r6 = {'name': 'Brightness', 'intervalMs': 1000}; |

### captureTimestamp — 7 exact line hit(s)

| Source line | Nearest function marker | Exact line |
|---:|---|---|
| 1,436,278 | line 1436265: r5 = function(a0) { // Original name: CameraIcon, environment: r6 | r24 = r8.captureTimestamp; |
| 1,437,271 | line 1437161: r22 = function() { // Original name: onInitialized, environment: r7 | r16 = {'width': null, 'height': null, 'borderRadius': 10, 'captureTimestamp': null, 'intervalMs': null, 'isRecording': null, 'accentColor': null}; |
| 1,450,947 | line 1450898: r30 = function(a0) { // Original name: renderItem, environment: r22 | r4 = {'item': null, 'navigation': null, 'isSensorEnabled': null, 'disabled': null, 'setSensorEnabled': null, 'isRecording': null, 'hasPermission': null, 'requestPermission': null, 'samplingFrequency': null, 'accentColor': null, 'camera': nu |
| 1,453,676 | line 1453659: r11 = function(a0) { // Original name: ItemInternal, environment: r6 | r40 = r8.captureTimestamp; |
| 1,453,967 | line 1453659: r11 = function(a0) { // Original name: ItemInternal, environment: r6 | r37 = {'setHideTitle': null, 'camera': null, 'isRecording': null, 'viewFinderSize': null, 'setViewFinderSize': null, 'exposure': null, 'captureTimestamp': null}; |
| 1,457,762 | line 1457755: r2 = function(a0) { // Original name: CaptureCountdown, environment: r3 | r30 = r19.captureTimestamp; |
| 1,458,309 | line 1458262: r2 = function() { // Original name: get, environment: r3 | r2 = {'code': '(function CaptureCountdownJs1(){const[captureTimestamp]=this.__closure;return captureTimestamp.value;})'}; |

### setIntervalBg — 12 exact line hit(s)

| Source line | Nearest function marker | Exact line |
|---:|---|---|
| 531,809 | line 531809: r3 = function(a0, a1) { // Original name: setIntervalBg, environment: r4 | r3 = function(a0, a1) { // Original name: setIntervalBg, environment: r4 |
| 531,825 | line 531809: r3 = function(a0, a1) { // Original name: setIntervalBg, environment: r4 | r7['setIntervalBg'] = r3; |
| 648,817 | line 648813: r1 = function(a0, a1) { // Original name: setTimeoutBg, environment: r2 | r4 = r1.setIntervalBg; |
| 935,380 | line 935368: r1 = function() { // Original name: _startPolling, environment: r2 | r4 = r1.setIntervalBg; |
| 1,074,147 | line 1074110: r5 = function(a0) { // Original name: start, environment: r4 | r7 = r6.setIntervalBg; |
| 1,338,817 | line 1338792: r5 = function() { // Original name: startTimers, environment: r6 | r5 = r2.setIntervalBg; |
| 1,338,839 | line 1338792: r5 = function() { // Original name: startTimers, environment: r6 | r4 = r2.setIntervalBg; |
| 1,344,101 | line 1344027: r8 = function() { // Original name: start, environment: r7 | r6 = r5.setIntervalBg; |
| 1,441,452 | no nearby Original name marker | r61 = r60.setIntervalBg; |
| 1,442,557 | no nearby Original name marker | r62 = r60.setIntervalBg; |
| 1,442,607 | line 1442600: r60 = function() { // Original name: scheduleNext, environment: r58 | r7 = r4.setIntervalBg; |
| 1,460,034 | line 1459869: r1 = function* () { // Original name: ?anon_2_getValue, environment: r1 | r3 = r3.setIntervalBg; |

### clearIntervalBg — 24 exact line hit(s)

| Source line | Nearest function marker | Exact line |
|---:|---|---|
| 531,826 | line 531826: r3 = function(a0) { // Original name: clearIntervalBg, environment: r4 | r3 = function(a0) { // Original name: clearIntervalBg, environment: r4 |
| 531,836 | line 531826: r3 = function(a0) { // Original name: clearIntervalBg, environment: r4 | r7['clearIntervalBg'] = r3; |
| 623,258 | line 623222: r1 = function* (a0, a1) { // Original name: ?anon_2_fetchWithTimeout, environment: r1 | r14 = r14.clearIntervalBg; |
| 623,272 | line 623222: r1 = function* (a0, a1) { // Original name: ?anon_2_fetchWithTimeout, environment: r1 | r14 = r14.clearIntervalBg; |
| 623,292 | line 623222: r1 = function* (a0, a1) { // Original name: ?anon_2_fetchWithTimeout, environment: r1 | r15 = r15.clearIntervalBg; |
| 648,826 | line 648813: r1 = function(a0, a1) { // Original name: setTimeoutBg, environment: r2 | r3 = r2.clearIntervalBg; |
| 935,410 | line 935394: r1 = function() { // Original name: _stopPolling, environment: r2 | r5 = r4.clearIntervalBg; |
| 1,072,754 | line 1072733: r3 = function(a0) { // Original name: stop, environment: r4 | r5 = r4.clearIntervalBg; |
| 1,072,843 | line 1072799: r3 = function(a0) { // Original name: stopForQuota, environment: r4 | r6 = r5.clearIntervalBg; |
| 1,074,531 | line 1074380: r1 = function* () { // Original name: ?anon_2_finish, environment: r1 | r12 = r9.clearIntervalBg; |
| 1,336,254 | line 1335949: r5 = function() { // Original name: ensureBleListeners, environment: r6 | r8 = r5.clearIntervalBg; |
| 1,336,264 | line 1335949: r5 = function() { // Original name: ensureBleListeners, environment: r6 | r8 = r5.clearIntervalBg; |
| 1,338,800 | line 1338792: r5 = function() { // Original name: startTimers, environment: r6 | r4 = r2.clearIntervalBg; |
| 1,338,810 | line 1338792: r5 = function() { // Original name: startTimers, environment: r6 | r4 = r2.clearIntervalBg; |
| 1,338,955 | line 1338947: r5 = function() { // Original name: stopTimers, environment: r6 | r4 = r3.clearIntervalBg; |
| 1,338,965 | line 1338947: r5 = function() { // Original name: stopTimers, environment: r6 | r4 = r3.clearIntervalBg; |
| 1,339,044 | line 1338976: r5 = function(a0, a1) { // Original name: connectWithTimeout, environment: r6 | r2 = r2.clearIntervalBg; |
| 1,344,756 | line 1344746: r7 = function() { // Original name: stop, environment: r7 | r4 = r3.clearIntervalBg; |
| 1,441,445 | no nearby Original name marker | r59 = r59.clearIntervalBg; |
| 1,442,582 | no nearby Original name marker | r2 = r1.clearIntervalBg; |
| 1,442,663 | line 1442600: r60 = function() { // Original name: scheduleNext, environment: r58 | r6 = r5.clearIntervalBg; |
| 1,442,703 | line 1442600: r60 = function() { // Original name: scheduleNext, environment: r58 | r2 = r2.clearIntervalBg; |
| 1,444,693 | line 1444412: r1 = function* () { // Original name: ?anon_0_, environment: r1 | r10 = r9.clearIntervalBg; |
| 1,460,039 | line 1459869: r1 = function* () { // Original name: ?anon_2_getValue, environment: r1 | r2 = r1.clearIntervalBg; |

### onFrame — 191 exact line hit(s)

| Source line | Nearest function marker | Exact line |
|---:|---|---|
| 102,257 | line 101922: r5 = function(a0, a1, a2) { // Original name: Handler | r6 = 'requestAnimationFrame'; |
| 102,261 | line 101922: r5 = function(a0, a1, a2) { // Original name: Handler | r6 = 'cancelAnimationFrame'; |
| 102,763 | line 102743: r8 = function() { // Original name: doCallTimer, environment: r8 | r1 = 'requestAnimationFrame'; |
| 102,929 | line 102872: r3 = function() { // Original name: get, environment: r4 | r5 = {'setTimeout': null, 'setInterval': null, 'queueReactNativeMicrotask': null, 'requestAnimationFrame': null, 'requestIdleCallback': null, 'cancelIdleCallback': null, 'clearTimeout': null, 'clearInterval': null, 'clearReactNativeMicrotas |
| 103,095 | line 103095: r8 = function(a0) { // Original name: requestAnimationFrame, environment: r4 | r8 = function(a0) { // Original name: requestAnimationFrame, environment: r4 |
| 103,117 | line 103095: r8 = function(a0) { // Original name: requestAnimationFrame, environment: r4 | r4 = 'requestAnimationFrame'; |
| 103,529 | line 103529: r8 = function(a0) { // Original name: cancelAnimationFrame, environment: r4 | r8 = function(a0) { // Original name: cancelAnimationFrame, environment: r4 |
| 162,437 | line 162406: r4 = function(a0, a1, a2, a3, a4) { // Original name: start, environment: r2 | r3 = r3.requestAnimationFrame; |
| 162,445 | line 162406: r4 = function(a0, a1, a2, a3, a4) { // Original name: start, environment: r2 | r2['_animationFrame'] = r1; |
| 162,493 | line 162452: r4 = function() { // Original name: onUpdate, environment: r2 | r5 = r4.requestAnimationFrame; |
| 162,498 | line 162452: r4 = function() { // Original name: onUpdate, environment: r2 | r6['_animationFrame'] = r4; |
| 162,518 | line 162510: r4 = function() { // Original name: stop, environment: r2 | r2 = r3._animationFrame; |
| 162,523 | line 162510: r4 = function() { // Original name: stop, environment: r2 | r2 = r4.cancelAnimationFrame; |
| 162,524 | line 162510: r4 = function() { // Original name: stop, environment: r2 | r1 = r3._animationFrame; |
| 165,873 | line 165683: r4 = function() { // Original name: onUpdate, environment: r2 | r11 = r10.requestAnimationFrame; |
| 165,878 | line 165683: r4 = function() { // Original name: onUpdate, environment: r2 | r12['_animationFrame'] = r10; |
| 165,912 | line 165899: r4 = function() { // Original name: stop, environment: r2 | r3 = r4._animationFrame; |
| 165,917 | line 165899: r4 = function() { // Original name: stop, environment: r2 | r3 = r5.cancelAnimationFrame; |
| 165,918 | line 165899: r4 = function() { // Original name: stop, environment: r2 | r2 = r4._animationFrame; |
| 166,945 | line 166897: r4 = function(a0, a1, a2, a3, a4) { // Original name: start, environment: r2 | r5 = r4.requestAnimationFrame; |
| 166,953 | line 166897: r4 = function(a0, a1, a2, a3, a4) { // Original name: start, environment: r2 | r3['_animationFrame'] = r4; |
| 166,983 | line 166964: r5 = function() { // Original name: start, environment: r2 | r3 = r3.requestAnimationFrame; |
| 166,986 | line 166964: r5 = function() { // Original name: start, environment: r2 | r4['_animationFrame'] = r2; |
| 167,043 | line 167012: r4 = function() { // Original name: onUpdate, environment: r2 | r3 = r2.requestAnimationFrame; |
| 167,048 | line 167012: r4 = function() { // Original name: onUpdate, environment: r2 | r4['_animationFrame'] = r2; |
| 167,094 | line 167081: r4 = function() { // Original name: stop, environment: r2 | r3 = r4._animationFrame; |
| 167,099 | line 167081: r4 = function() { // Original name: stop, environment: r2 | r3 = r5.cancelAnimationFrame; |
| 167,100 | line 167081: r4 = function() { // Original name: stop, environment: r2 | r2 = r4._animationFrame; |
| 259,008 | line 258929: r4 = function(a0) { // Original name: useScrollToTop, environment: r2 | r2 = r2.requestAnimationFrame; |
| 259,390 | line 259329: r1 = function(a0) { // Original name: NativeStackNavigator, environment: r2 | r5 = r3.cancelAnimationFrame; |
| 259,394 | line 259329: r1 = function(a0) { // Original name: NativeStackNavigator, environment: r2 | r3 = r3.requestAnimationFrame; |
| 259,465 | line 259329: r1 = function(a0) { // Original name: NativeStackNavigator, environment: r2 | r4 = r3.cancelAnimationFrame; |
| 271,855 | line 271848: r29 = function() { // Original name: handlePress, environment: r28 | r2 = r2.requestAnimationFrame; |
| 323,879 | no nearby Original name marker | r3 = {'brief': 'How a script was called in the browser.', 'type': 'string', 'applyScrubbing': null, 'isInOtel': false, 'visibility': 'public', 'example': 'Window.requestAnimationFrame', 'changelog': null}; |
| 375,048 | line 375037: r5 = function() { // Original name: r, environment: r4 | r5 = r3.cancelAnimationFrame; |
| 375,067 | line 375037: r5 = function() { // Original name: r, environment: r4 | r3 = r3.requestAnimationFrame; |
| 379,203 | line 379028: r9 = function(a0, a1) { // Original name: f$1 | r5 = r5.requestAnimationFrame; |
| 379,209 | line 379028: r9 = function(a0, a1) { // Original name: f$1 | r6 = r5.requestAnimationFrame; |
| 379,392 | line 379028: r9 = function(a0, a1) { // Original name: f$1 | r7 = r5.requestAnimationFrame; |
| 389,480 | line 389478: r5 = function() { // Original name: get, environment: r2 | r0 = r0.startTrackingLongAnimationFrames; |
| 389,484 | line 389478: r5 = function() { // Original name: get, environment: r2 | r5 = 'startTrackingLongAnimationFrames'; |
| 393,491 | line 393491: r5 = function() { // Original name: startTrackingLongAnimationFrames, environment: r3 | r5 = function() { // Original name: startTrackingLongAnimationFrames, environment: r3 |
| 395,135 | line 395130: r6 = function() { // Original name: get, environment: r3 | r6 = 'startTrackingLongAnimationFrames'; |
| 402,290 | line 402281: r1 = function(a0) { // Original name: _wrapRAF, environment: r2 | r1 = {'data': null, 'handled': false, 'type': 'auto.browser.browserapierrors.requestAnimationFrame'}; |
| 402,460 | line 402450: r1 = function() { // Original name: _browserApiErrorsIntegration, environment: r2 | r1 = {'XMLHttpRequest': true, 'eventTarget': true, 'requestAnimationFrame': true, 'setInterval': true, 'setTimeout': true, 'unregisterOriginalCallbacks': false}; |
| 402,496 | line 402468: r2 = function() { // Original name: setupOnce, environment: r2 | r3 = r2.requestAnimationFrame; |
| 402,504 | line 402468: r2 = function() { // Original name: setupOnce, environment: r2 | r3 = 'requestAnimationFrame'; |
| 411,298 | line 411298: r1 = function() { // Original name: onRequestAnimationFrame, environment: r2 | r1 = function() { // Original name: onRequestAnimationFrame, environment: r2 |
| 411,303 | line 411298: r1 = function() { // Original name: onRequestAnimationFrame, environment: r2 | r2 = 'requestAnimationFrame'; |
| 436,928 | line 436928: r1 = function() { // Original name: onRequestAnimationFrame, environment: r2 | r1 = function() { // Original name: onRequestAnimationFrame, environment: r2 |
| 436,933 | line 436928: r1 = function() { // Original name: onRequestAnimationFrame, environment: r2 | r2 = 'requestAnimationFrame'; |
| 438,513 | line 438499: r7 = function(a0, a1) { // Original name: snapshot, environment: r2 | r3 = r6.skipRequestAnimationFrame; |
| 438,673 | line 438646: r4 = function(a0) { // Original name: rafCallback, environment: r1 | r2 = r2.cancelAnimationFrame; |
| 440,940 | line 440886: r5 = function() { // Original name: get, environment: r3 | r4['enableLongAnimationFrame'] = r2; |
| 441,268 | line 441142: r5 = function(a0) { // Original name: beforeSpanEnd, environment: r11 | r6 = r5.enableLongAnimationFrame; |
| 441,381 | line 441338: r4 = function(a0) { // Original name: setup, environment: r3 | r5 = r5.startTrackingLongAnimationFrames; |
| 454,648 | line 454522: r3 = function(a0, a1, a2, a3, a4) { // Original name: setupRouterSubscription, environment: r4 | r9 = r12.cancelAnimationFrame; |
| 454,657 | line 454522: r3 = function(a0, a1, a2, a3, a4) { // Original name: setupRouterSubscription, environment: r4 | r6 = r9.cancelAnimationFrame; |
| 454,705 | line 454522: r3 = function(a0, a1, a2, a3, a4) { // Original name: setupRouterSubscription, environment: r4 | r7 = r10.cancelAnimationFrame; |
| 454,714 | line 454522: r3 = function(a0, a1, a2, a3, a4) { // Original name: setupRouterSubscription, environment: r4 | r6 = r7.cancelAnimationFrame; |
| 454,724 | line 454522: r3 = function(a0, a1, a2, a3, a4) { // Original name: setupRouterSubscription, environment: r4 | r7 = r9.requestAnimationFrame; |
| 454,771 | line 454726: r8 = function() { // Original name: navigationHandler, environment: r8 | r6 = r7.requestAnimationFrame; |
| 461,710 | line 461710: r1 = function(a0, a1) { // Original name: replaceExceptionFramesInException | r1 = function(a0, a1) { // Original name: replaceExceptionFramesInException |
| 742,398 | line 742103: r25 = function(a0, a1) { // Original name: yl, environment: r28 | r5 = r5.requestAnimationFrame; |
| 742,435 | line 742103: r25 = function(a0, a1) { // Original name: yl, environment: r28 | r2 = r2.cancelAnimationFrame; |
| 745,732 | line 745698: r12 = function() { // Original name: n, environment: r7 | r11 = r8.requestAnimationFrame; |
| 756,750 | no nearby Original name marker | r4 = r4.requestAnimationFrame; |
| 758,735 | no nearby Original name marker | r4 = r4.requestAnimationFrame; |
| 758,747 | no nearby Original name marker | r3 = r3.requestAnimationFrame; |
| 781,956 | line 781887: r14 = function(a0, a1) { // Original name: onButtonAction, environment: r13 | r2 = r1.requestAnimationFrame; |
| 790,487 | line 790173: r8 = function() { // Original name: _s7, environment: r3 | r11 = r8.requestAnimationFrame; |
| 871,013 | line 871011: r31 = function(a0) { // Original name: tick | r2 = r1.requestAnimationFrame; |
| 879,914 | line 879903: r4 = function(a0) { // Original name: a, environment: r2 | r4 = r2.requestAnimationFrame; |
| 879,923 | line 879903: r4 = function(a0) { // Original name: a, environment: r2 | r3 = r3.requestAnimationFrame; |
| 879,936 | line 879903: r4 = function(a0) { // Original name: a, environment: r2 | r2 = r2.cancelAnimationFrame; |
| 948,007 | line 947906: r4 = function() { // Original name: init, environment: r5 | r6 = r6.setupRequestAnimationFrame; |
| 948,654 | line 948637: r4 = function() { // Original name: setupSerializer, environment: r4 | r4 = {'code': '(function reactNativeWorklets_initializersNativeTs5(){const[setupConsole,runtimeBoundCapturableConsole,__DEV__,setupConsoleForwarding,setupQueueMicrotask,setupRequestAnimationFrame,setupSetTimeout,setupSetImmediate,setupSetIn |
| 954,887 | line 954866: r4 = function() { // Original name: get, environment: r5 | r12 = {'code': '(function setupRunLoop_reactNativeWorklets_indexTs1(animationQueuePollingRate){const[setupTaskQueue,setupQueueMicrotask,setupSetTimeout,setupRequestAnimationFrame,setupSetImmediate,setupSetInterval]=this.__closure;setupTaskQ |
| 954,895 | line 954866: r4 = function() { // Original name: get, environment: r5 | r8 = r8.setupRequestAnimationFrame; |
| 955,341 | line 955336: r3 = function() { // Original name: get, environment: r4 | r3 = 'setupRequestAnimationFrame'; |
| 955,344 | line 955336: r3 = function() { // Original name: get, environment: r4 | r3 = {'code': '(function setupRequestAnimationFrame_reactNativeWorklets_requestAnimationFramePolyfillTs1(animationQueuePollingRate){const timeoutInterval=animationQueuePollingRate;let queuedCallbacks=[];let queuedCallbacksBegin=0;let queued |
| 955,362 | line 955362: r3 = function(a0) { // Original name: setupRequestAnimationFrame | r3 = function(a0) { // Original name: setupRequestAnimationFrame |
| 955,363 | line 955363: r3 = function() { // Original name: flushAnimationFrame, environment: r2 | r3 = function() { // Original name: flushAnimationFrame, environment: r2 |
| 955,447 | line 955363: r3 = function() { // Original name: flushAnimationFrame, environment: r2 | r5['requestAnimationFrame'] = r4; |
| 955,490 | line 955363: r3 = function() { // Original name: flushAnimationFrame, environment: r2 | r3['cancelAnimationFrame'] = r2; |
| 960,798 | line 960793: r3 = function() { // Original name: get, environment: r4 | r3 = 'setupRequestAnimationFrame'; |
| 960,801 | line 960793: r3 = function() { // Original name: get, environment: r4 | r3 = {'code': '(function setupRequestAnimationFrame_reactNativeWorklets_requestAnimationFrameTs1(){let queuedCallbacks=[];let queuedCallbacksBegin=0;let queuedCallbacksEnd=0;let flushedCallbacks=queuedCallbacks;let flushedCallbacksBegin=0;l |
| 960,819 | line 960819: r3 = function() { // Original name: setupRequestAnimationFrame | r3 = function() { // Original name: setupRequestAnimationFrame |
| 960,903 | line 960891: r6 = function(a0) { // Original name: nativeFlushQueue, environment: r2 | r3 = r4.__nativeRequestAnimationFrame; |
| 960,921 | line 960921: r4 = function(a0) { // Original name: requestAnimationFrame, environment: r2 | r4 = function(a0) { // Original name: requestAnimationFrame, environment: r2 |
| 960,932 | line 960921: r4 = function(a0) { // Original name: requestAnimationFrame, environment: r2 | r5['requestAnimationFrame'] = r4; |
| 960,934 | line 960934: r4 = function(a0) { // Original name: cancelAnimationFrame, environment: r2 | r4 = function(a0) { // Original name: cancelAnimationFrame, environment: r2 |
| 960,975 | line 960934: r4 = function(a0) { // Original name: cancelAnimationFrame, environment: r2 | r5['cancelAnimationFrame'] = r4; |
| 960,985 | line 960934: r4 = function(a0) { // Original name: cancelAnimationFrame, environment: r2 | r5['requestAnimationFrameFinalizer'] = r4; |
| 960,987 | line 960934: r4 = function(a0) { // Original name: cancelAnimationFrame, environment: r2 | r4 = r5.__nativeRequestAnimationFrame; |
| 961,003 | line 960934: r4 = function(a0) { // Original name: cancelAnimationFrame, environment: r2 | r3['__flushAnimationFrame'] = r2; |
| 961,039 | line 961031: r3 = function() { // Original name: get, environment: r4 | r3 = {'code': '(function setupSetTimeout_reactNativeWorklets_setTimeoutPolyfillTs1(){const timeoutHandleToRafHandle=new Map();const setTimeoutPolyfill=function(callback,delay=0,...args){const start=performance.now();let timeoutHandle=0;cons |
| 961,103 | line 961091: r5 = function() { // Original name: rafCallback, environment: r4 | r4 = r3.requestAnimationFrame; |
| 961,133 | line 961091: r5 = function() { // Original name: rafCallback, environment: r4 | r2 = r2.requestAnimationFrame; |
| 961,152 | line 961144: r1 = function(a0) { // Original name: clearTimeoutPolyfill, environment: r1 | r1 = r1.cancelAnimationFrame; |
| … | … | 91 further hits omitted from this table |

## 3. Raw HBC CameraMask child

CameraIcon passes a sampled interval and recording state to CameraMask. The raw compiled CameraMask body is reproduced here to establish whether it owns a capture timer and how it responds to changed props.

~~~text
883724: => [Function #21770 "CameraMask" of 310 bytes]: 2 params, frame size=33, strict=1, exc handler=0, debug info=0  @ offset 0x006bf8b7
883725: 
883726: Bytecode listing:
883727: 
883728: ==> 00000000: <GetParentEnvironment>: <Reg8: 7, UInt8: 0>
883729: ==> 00000003: <LoadParam>: <Reg8: 1, UInt8: 1>
883730: ==> 00000006: <GetByIdShort>: <Reg8: 22, Reg8: 1, UInt8: 0, string_id: 91>  # String: 'width' (Identifier)
883731: ==> 0000000b: <GetByIdShort>: <Reg8: 21, Reg8: 1, UInt8: 1, string_id: 160>  # String: 'height' (Identifier)
883732: ==> 00000010: <GetByIdShort>: <Reg8: 20, Reg8: 1, UInt8: 2, string_id: 95>  # String: 'borderRadius' (Identifier)
883733: ==> 00000015: <GetById>: <Reg8: 11, Reg8: 1, UInt8: 3, string_id: 59556>  # String: 'maskColor' (Identifier)
883734: ==> 0000001b: <LoadFromEnvironment>: <Reg8: 9, Reg8: 7, UInt8: 3>
883735: ==> 0000001f: <GetByIdShort>: <Reg8: 3, Reg8: 9, UInt8: 4, string_id: 182>  # String: 'jsx' (Identifier)
883736: ==> 00000024: <LoadFromEnvironment>: <Reg8: 4, Reg8: 7, UInt8: 0>
883737: ==> 00000028: <GetByIdShort>: <Reg8: 2, Reg8: 4, UInt8: 5, string_id: 60>  # String: 'View' (Identifier)
883738: ==> 0000002d: <NewObjectWithBufferLong>: <Reg8: 1, UInt32: 1670, UInt32: 82789>  # Object: {'style': null, 'pointerEvents': 'none', 'children': null}
883739: ==> 00000037: <GetById>: <Reg8: 4, Reg8: 4, UInt8: 6, string_id: 58450>  # String: 'StyleSheet' (Identifier)
883740: ==> 0000003d: <GetById>: <Reg8: 4, Reg8: 4, UInt8: 7, string_id: 51556>  # String: 'absoluteFill' (Identifier)
883741: ==> 00000043: <PutOwnBySlotIdx>: <Reg8: 1, Reg8: 4, UInt8: 0>
883742: ==> 00000047: <GetByIdShort>: <Reg8: 6, Reg8: 9, UInt8: 8, string_id: 183>  # String: 'jsxs' (Identifier)
883743: ==> 0000004c: <LoadFromEnvironment>: <Reg8: 4, Reg8: 7, UInt8: 2>
883744: ==> 00000050: <GetByIdShort>: <Reg8: 5, Reg8: 4, UInt8: 9, string_id: 88>  # String: 'default' (Identifier)
883745: ==> 00000055: <NewObjectWithBuffer>: <Reg8: 4, UInt16: 3734, UInt16: 44266>  # Object: {'width': null, 'height': null, 'children': null}
883746: ==> 0000005b: <PutOwnBySlotIdx>: <Reg8: 4, Reg8: 22, UInt8: 0>
883747: ==> 0000005f: <PutOwnBySlotIdx>: <Reg8: 4, Reg8: 21, UInt8: 1>
883748: ==> 00000063: <GetByIdShort>: <Reg8: 12, Reg8: 9, UInt8: 4, string_id: 182>  # String: 'jsx' (Identifier)
883749: ==> 00000068: <LoadFromEnvironment>: <Reg8: 8, Reg8: 7, UInt8: 1>
883750: ==> 0000006c: <GetById>: <Reg8: 10, Reg8: 8, UInt8: 10, string_id: 58702>  # String: 'Defs' (Identifier)
883751: ==> 00000072: <NewObjectWithBuffer>: <Reg8: 7, UInt16: 1807, UInt16: 12859>  # Object: {'children': null}
883752: ==> 00000078: <GetByIdShort>: <Reg8: 15, Reg8: 9, UInt8: 8, string_id: 183>  # String: 'jsxs' (Identifier)
883753: ==> 0000007d: <GetById>: <Reg8: 14, Reg8: 8, UInt8: 11, string_id: 47733>  # String: 'Mask' (Identifier)
883754: ==> 00000083: <NewObjectWithBufferLong>: <Reg8: 13, UInt32: 2804, UInt32: 181550>  # Object: {'id': 'hole', 'children': null}
883755: ==> 0000008d: <GetByIdShort>: <Reg8: 18, Reg8: 9, UInt8: 4, string_id: 182>  # String: 'jsx' (Identifier)
883756: ==> 00000092: <GetById>: <Reg8: 17, Reg8: 8, UInt8: 12, string_id: 45149>  # String: 'Rect' (Identifier)
883757: ==> 00000098: <LoadConstUndefined>: <Reg8: 0>
883758: ==> 0000009a: <NewObjectWithBufferLong>: <Reg8: 16, UInt32: 2878, UInt32: 181554>  # Object: {'width': '100%', 'height': '100%', 'fill': 'white'}
883759: ==> 000000a4: <Call3>: <Reg8: 17, Reg8: 18, Reg8: 0, Reg8: 17, Reg8: 16>
883760: ==> 000000aa: <NewArray>: <Reg8: 16, UInt16: 2>
883761: ==> 000000ae: <DefineOwnInDenseArray>: <Reg8: 16, Reg8: 17, UInt8: 0>
883762: ==> 000000b2: <GetByIdShort>: <Reg8: 19, Reg8: 9, UInt8: 4, string_id: 182>  # String: 'jsx' (Identifier)
883763: ==> 000000b7: <GetById>: <Reg8: 18, Reg8: 8, UInt8: 12, string_id: 45149>  # String: 'Rect' (Identifier)
883764: ==> 000000bd: <NewObjectWithBufferLong>: <Reg8: 17, UInt32: 4166, UInt32: 181561>  # Object: {'x': '0', 'y': '0', 'width': null, 'height': null, 'rx': null, 'ry': null, 'fill': 'black'}
883765: ==> 000000c7: <PutOwnBySlotIdx>: <Reg8: 17, Reg8: 22, UInt8: 2>
883766: ==> 000000cb: <PutOwnBySlotIdx>: <Reg8: 17, Reg8: 21, UInt8: 3>
883767: ==> 000000cf: <PutOwnBySlotIdx>: <Reg8: 17, Reg8: 20, UInt8: 4>
883768: ==> 000000d3: <PutOwnBySlotIdx>: <Reg8: 17, Reg8: 20, UInt8: 5>
883769: ==> 000000d7: <Call3>: <Reg8: 17, Reg8: 19, Reg8: 0, Reg8: 18, Reg8: 17>
883770: ==> 000000dd: <DefineOwnInDenseArray>: <Reg8: 16, Reg8: 17, UInt8: 1>
883771: ==> 000000e1: <PutOwnBySlotIdx>: <Reg8: 13, Reg8: 16, UInt8: 1>
883772: ==> 000000e5: <Call3>: <Reg8: 13, Reg8: 15, Reg8: 0, Reg8: 14, Reg8: 13>
883773: ==> 000000eb: <PutOwnBySlotIdx>: <Reg8: 7, Reg8: 13, UInt8: 0>
883774: ==> 000000ef: <Call3>: <Reg8: 10, Reg8: 12, Reg8: 0, Reg8: 10, Reg8: 7>
883775: ==> 000000f5: <NewArray>: <Reg8: 7, UInt16: 2>
883776: ==> 000000f9: <DefineOwnInDenseArray>: <Reg8: 7, Reg8: 10, UInt8: 0>
883777: ==> 000000fd: <GetByIdShort>: <Reg8: 10, Reg8: 9, UInt8: 4, string_id: 182>  # String: 'jsx' (Identifier)
883778: ==> 00000102: <GetById>: <Reg8: 9, Reg8: 8, UInt8: 12, string_id: 45149>  # String: 'Rect' (Identifier)
883779: ==> 00000108: <NewObjectWithBufferLong>: <Reg8: 8, UInt32: 4167, UInt32: 69983>  # Object: {'width': '100%', 'height': '100%', 'fill': null, 'mask': 'url(#hole)'}
883780: ==> 00000112: <PutOwnBySlotIdx>: <Reg8: 8, Reg8: 11, UInt8: 2>
883781: ==> 00000116: <Call3>: <Reg8: 8, Reg8: 10, Reg8: 0, Reg8: 9, Reg8: 8>
883782: ==> 0000011c: <DefineOwnInDenseArray>: <Reg8: 7, Reg8: 8, UInt8: 1>
883783: ==> 00000120: <PutOwnBySlotIdx>: <Reg8: 4, Reg8: 7, UInt8: 2>
883784: ==> 00000124: <Call3>: <Reg8: 4, Reg8: 6, Reg8: 0, Reg8: 5, Reg8: 4>
883785: ==> 0000012a: <PutOwnBySlotIdx>: <Reg8: 1, Reg8: 4, UInt8: 2>
883786: ==> 0000012e: <Call3>: <Reg8: 1, Reg8: 3, Reg8: 0, Reg8: 2, Reg8: 1>
883787: ==> 00000134: <Ret>: <Reg8: 1>
883788: 
883789: 
883790: ===============
883791: 
~~~

## 4. Classification rules for the follow-up effects matrix

- **Live reconfiguration:** a setting change reaches a callback that updates active bridge/manager state and causes active native providers or capture workers to be reconfigured.
- **Next session / start snapshot:** the setting is read when runRecordingStart constructs descriptors or capture options, but no live update path is found.
- **UI/persisted state only:** the control updates storage/render state, with no demonstrated active recording consumer or provider update.
- **Disabled while recording:** the UI/handler explicitly guards the action using the active-recording state.
- **Runtime open:** source does not establish exact observable effect or failure behavior; keep it separate from a positive or negative claim.

Do not classify a setting as live merely because it writes to a shared state object. Conversely, do not classify it as next-session-only where an explicit adjustFrequency, camera reconfiguration, timer update, or active event-pipeline consumer is present.

Product restrictions and app-imposed limits are outside the rebuild contract. Retain only real OS, permission, hardware/API, filesystem, process and data-integrity constraints.
