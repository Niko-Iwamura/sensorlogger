# Continued original-source trace — catalogue, naming and network

Generated from original-app-pseudo.js.gz (Hermes HBC99 reconstructed pseudo-source).
This is navigation evidence, not original JavaScript; decompiler closure/register names may be imperfect.
Source lines: 1549052

## Function marker search

### Function: updateRecording
Occurrences: 3

#### Occurrence 1: line 570366

~~~text
  570358:                 r2 = a0;
  570359:                 r3 = r0;
  570360:                 r1 = copyDataProperties(r4, r3);
  570361:                 r1 = a1;
  570362:                 r0['stories'] = r1;
  570363:                 return r0;
  570364:             };
  570365:             r6['setStories'] = r11;
  570366:             r11 = function(a0, a1, a2) { // Original name: updateRecording
  570367:                 _fun13684: for(var _fun13684_ip = 0; ; ) switch(_fun13684_ip) {
  570368: case 0:
  570369:                     r2 = a0;
  570370:                     r4 = a1;
  570371:                     var _closure0_slot0 = r4;
  570372:                     r5 = r2.recordings;
  570373:                     r4 = r5.findIndex;
  570374:                     r3 = function(a0) { // Environment: r3
  570375:                         r1 = a0;
  570376:                         r2 = r1.path;
  570377:                         r1 = _closure0_slot0;
  570378:                         r0 = r2 === r1;
  570379:                         return r0;
  570380:                     };
  570381:                     r5 = r4.bind(r5)(r3);
  570382:                     r0 = -1;
  570383:                     if(!(r5 !== r0)) { _fun13684_ip = 219; continue _fun13684 }
  570384: case 48:
  570385:                     r13 = a2;
  570386:                     r3 = r2.recordings;
  570387:                     r6 = r3[r5];
  570388:                     r3 = {};
  570389:                     r14 = r3;
  570390:                     r4 = copyDataProperties(r15, r14);
  570391:                     r4 = r6.backedUp;
  570392:                     if(!r4) { _fun13684_ip = 176; continue _fun13684 }
  570393: case 79:
  570394:                     r4 = r6.imported;
  570395:                     if(r4) { _fun13684_ip = 176; continue _fun13684 }
  570396: case 88:
  570397:                     r8 = r6.title;
  570398:                     r7 = r3.title;
  570399:                     r4 = global;
  570400:                     r10 = r4.JSON;
  570401:                     r9 = r10.stringify;
  570402:                     r6 = r6.tags;
  570403:                     r1 = null;
  570404:                     if(!(r6 == r1)) { _fun13684_ip = 126; continue _fun13684 }
  570405: case 122:
  570406:                     r6 = new Array(0);
  570407: case 126:
  570408:                     r6 = r9.bind(r10)(r6);
  570409:                     r10 = r4.JSON;
  570410:                     r9 = r10.stringify;
  570411:                     r4 = r3.tags;
  570412:                     if(!(r4 == r1)) { _fun13684_ip = 155; continue _fun13684 }
  570413: case 151:
  570414:                     r4 = new Array(0);
  570415: case 155:
  570416:                     r4 = r9.bind(r10)(r4);
  570417:                     if(!(r8 === r7)) { _fun13684_ip = 168; continue _fun13684 }
  570418: case 164:
  570419:                     if(!(r6 !== r4)) { _fun13684_ip = 176; continue _fun13684 }
  570420: case 168:
  570421:                     r1 = false;
  570422:                     r3['metadataSynced'] = r1;
  570423: case 176:
  570424:                     r13 = r2.recordings;
  570425:                     r4 = new Array(0);
  570426:                     r12 = 0;
  570427:                     r14 = r4;
  570428:                     r0 = arraySpread(r15, r14, r13);
  570429:                     r4[r5] = r3;
  570430:                     r3 = {};
  570431:                     r14 = r3;
  570432:                     r13 = r2;
  570433:                     r5 = copyDataProperties(r15, r14);
  570434:                     r3['recordings'] = r4;
  570435:                     return r3;
  570436: case 219:
  570437:                     return r2;
  570438:                 }
  570439:             };
  570440:             r6['updateRecording'] = r11;
  570441:             r11 = function(a0, a1, a2, a3) { // Original name: updateRecordingName
  570442:                 _fun13685: for(var _fun13685_ip = 0; ; ) switch(_fun13685_ip) {
  570443: case 0:
  570444:                     r3 = a0;
  570445:                     r6 = a2;
  570446:                     r2 = a3;
  570447:                     r4 = r6.title;
  570448:                     if(!(r4 !== r3)) { _fun13685_ip = 261; continue _fun13685 }
  570449: case 21:
  570450:                     r4 = a1;
  570451:                     r5 = {};
  570452:                     r15 = r5;
  570453:                     r14 = r6;
  570454:                     r6 = copyDataProperties(r16, r15);
  570455:                     r5['title'] = r3;
  570456:                     var _closure0_slot0 = r4;
  570457:                     r6 = r2.recordings;
  570458:                     r4 = r6.findIndex;
~~~

#### Occurrence 2: line 570441

~~~text
  570433:                     r5 = copyDataProperties(r15, r14);
  570434:                     r3['recordings'] = r4;
  570435:                     return r3;
  570436: case 219:
  570437:                     return r2;
  570438:                 }
  570439:             };
  570440:             r6['updateRecording'] = r11;
  570441:             r11 = function(a0, a1, a2, a3) { // Original name: updateRecordingName
  570442:                 _fun13685: for(var _fun13685_ip = 0; ; ) switch(_fun13685_ip) {
  570443: case 0:
  570444:                     r3 = a0;
  570445:                     r6 = a2;
  570446:                     r2 = a3;
  570447:                     r4 = r6.title;
  570448:                     if(!(r4 !== r3)) { _fun13685_ip = 261; continue _fun13685 }
  570449: case 21:
  570450:                     r4 = a1;
  570451:                     r5 = {};
  570452:                     r15 = r5;
  570453:                     r14 = r6;
  570454:                     r6 = copyDataProperties(r16, r15);
  570455:                     r5['title'] = r3;
  570456:                     var _closure0_slot0 = r4;
  570457:                     r6 = r2.recordings;
  570458:                     r4 = r6.findIndex;
  570459:                     r3 = /* fn#25664 already emitted */;
  570460:                     r6 = r4.bind(r6)(r3);
  570461:                     r0 = -1;
  570462:                     r3 = r2;
  570463:                     if(!(r6 !== r0)) { _fun13685_ip = 259; continue _fun13685 }
  570464: case 87:
  570465:                     r4 = r2.recordings;
  570466:                     r7 = r4[r6];
  570467:                     r4 = {};
  570468:                     r15 = r4;
  570469:                     r14 = r5;
  570470:                     r5 = copyDataProperties(r16, r15);
  570471:                     r5 = r7.backedUp;
  570472:                     if(!r5) { _fun13685_ip = 215; continue _fun13685 }
  570473: case 118:
  570474:                     r5 = r7.imported;
  570475:                     if(r5) { _fun13685_ip = 215; continue _fun13685 }
  570476: case 127:
  570477:                     r9 = r7.title;
  570478:                     r8 = r4.title;
  570479:                     r5 = global;
  570480:                     r11 = r5.JSON;
  570481:                     r10 = r11.stringify;
  570482:                     r7 = r7.tags;
  570483:                     r1 = null;
  570484:                     if(!(r7 == r1)) { _fun13685_ip = 165; continue _fun13685 }
  570485: case 161:
  570486:                     r7 = new Array(0);
  570487: case 165:
  570488:                     r7 = r10.bind(r11)(r7);
  570489:                     r11 = r5.JSON;
  570490:                     r10 = r11.stringify;
  570491:                     r5 = r4.tags;
  570492:                     if(!(r5 == r1)) { _fun13685_ip = 194; continue _fun13685 }
  570493: case 190:
  570494:                     r5 = new Array(0);
  570495: case 194:
  570496:                     r5 = r10.bind(r11)(r5);
  570497:                     if(!(r9 === r8)) { _fun13685_ip = 207; continue _fun13685 }
  570498: case 203:
  570499:                     if(!(r7 !== r5)) { _fun13685_ip = 215; continue _fun13685 }
  570500: case 207:
  570501:                     r1 = false;
  570502:                     r4['metadataSynced'] = r1;
  570503: case 215:
  570504:                     r14 = r2.recordings;
  570505:                     r5 = new Array(0);
  570506:                     r13 = 0;
  570507:                     r15 = r5;
  570508:                     r0 = arraySpread(r16, r15, r14);
  570509:                     r5[r6] = r4;
  570510:                     r4 = {};
  570511:                     r15 = r4;
  570512:                     r14 = r2;
  570513:                     r6 = copyDataProperties(r16, r15);
  570514:                     r4['recordings'] = r5;
  570515:                     r3 = r4;
  570516: case 259:
  570517:                     return r3;
  570518: case 261:
  570519:                     return r2;
  570520:                 }
  570521:             };
  570522:             r6['updateRecordingName'] = r11;
  570523:             r11 = function(a0, a1) { // Original name: addRecording
  570524:                 r2 = a1;
  570525:                 var _closure0_slot0 = r2;
  570526:                 r0 = undefined;
  570527:                 r2 = function(a0) { // Environment: r1
  570528:                     _fun25665: for(var _fun25665_ip = 0; ; ) switch(_fun25665_ip) {
  570529: case 0:
  570530:                         r1 = a0;
  570531:                         r5 = r1.recordings;
  570532:                         r4 = r5.find;
  570533:                         r2 = function(a0) { // Environment: r3
~~~

#### Occurrence 3: line 1160061

~~~text
 1160053:                     r3['current'] = r1;
 1160054: case 57:
 1160055:                     r1 = a1;
 1160056:                     r1 = r1.bind(r0)(r2);
 1160057:                     return r0;
 1160058:                 }
 1160059:             };
 1160060:             var _closure0_slot18 = r2;
 1160061:             r2 = function(a0, a1, a2, a3) { // Original name: updateRecordingState
 1160062:                 _fun18596: for(var _fun18596_ip = 0; ; ) switch(_fun18596_ip) {
 1160063: case 0:
 1160064:                     r4 = a0;
 1160065:                     r3 = a2;
 1160066:                     var _closure0_slot0 = r3;
 1160067:                     r8 = a3;
 1160068:                     var _closure0_slot1 = r8;
 1160069:                     r6 = r4.current;
 1160070:                     r7 = r6.recordings;
 1160071:                     r5 = r7.findIndex;
 1160072:                     r3 = function(a0) { // Environment: r2
 1160073:                         r1 = a0;
 1160074:                         r2 = r1.path;
 1160075:                         r1 = _closure0_slot0;
 1160076:                         r0 = r2 === r1;
 1160077:                         return r0;
 1160078:                     };
 1160079:                     r7 = r5.bind(r7)(r3);
 1160080:                     r0 = -1;
 1160081:                     r5 = r6;
 1160082:                     if(!(r7 !== r0)) { _fun18596_ip = 119; continue _fun18596 }
 1160083: case 60:
 1160084:                     r3 = r6.recordings;
 1160085:                     r3 = r3[r7];
 1160086:                     r1 = undefined;
 1160087:                     r3 = r8.bind(r1)(r3);
 1160088:                     r5 = r6;
 1160089:                     if(!r3) { _fun18596_ip = 119; continue _fun18596 }
 1160090: case 83:
 1160091:                     r10 = r6.recordings;
 1160092:                     r6 = new Array(0);
 1160093:                     r9 = 0;
 1160094:                     r11 = r6;
 1160095:                     r0 = arraySpread(r12, r11, r10);
 1160096:                     r6[r7] = r3;
 1160097:                     r3 = {'recordings': null};
 1160098:                     r3[0] = r6;
 1160099:                     r5 = r3;
 1160100: case 119:
 1160101:                     r3 = r4.current;
 1160102:                     if(!(r5 !== r3)) { _fun18596_ip = 158; continue _fun18596 }
 1160103: case 128:
 1160104:                     r3 = {};
 1160105:                     r10 = r4.current;
 1160106:                     r11 = r3;
 1160107:                     r6 = copyDataProperties(r12, r11);
 1160108:                     r11 = r3;
 1160109:                     r10 = r5;
 1160110:                     r5 = copyDataProperties(r12, r11);
 1160111:                     r4['current'] = r3;
 1160112: case 158:
 1160113:                     r3 = a1;
 1160114:                     r2 = function(a0) { // Environment: r2
 1160115:                         _fun28694: for(var _fun28694_ip = 0; ; ) switch(_fun28694_ip) {
 1160116: case 0:
 1160117:                             r2 = a0;
 1160118:                             r6 = r2.recordings;
 1160119:                             r5 = r6.findIndex;
 1160120:                             r4 = /* fn#35192 already emitted */;
 1160121:                             r5 = r5.bind(r6)(r4);
 1160122:                             r0 = -1;
 1160123:                             if(!(r5 !== r0)) { _fun28694_ip = 99; continue _fun28694 }
 1160124: case 38:
 1160125:                             r4 = r2.recordings;
 1160126:                             r4 = r4[r5];
 1160127:                             r3 = _closure0_slot1;
 1160128:                             r1 = undefined;
 1160129:                             r3 = r3.bind(r1)(r4);
 1160130:                             if(r3) { _fun28694_ip = 64; continue _fun28694 }
 1160131: case 62:
 1160132:                             return r2;
 1160133: case 64:
 1160134:                             r8 = r2.recordings;
 1160135:                             r4 = new Array(0);
 1160136:                             r7 = 0;
 1160137:                             r9 = r4;
 1160138:                             r0 = arraySpread(r10, r9, r8);
 1160139:                             r4[r5] = r3;
 1160140:                             r3 = {'recordings': null};
 1160141:                             r3[0] = r4;
 1160142:                             return r3;
 1160143: case 99:
 1160144:                             return r2;
 1160145:                         }
 1160146:                     };
 1160147:                     r1 = undefined;
 1160148:                     r2 = r3.bind(r1)(r2);
 1160149:                     return r1;
 1160150:                 }
 1160151:             };
 1160152:             var _closure0_slot19 = r2;
 1160153:             r2 = function(a0, a1) { // Original name: scheduleRetry
~~~

### Function: updateRecordingName
Occurrences: 1

#### Occurrence 1: line 570441

~~~text
  570433:                     r5 = copyDataProperties(r15, r14);
  570434:                     r3['recordings'] = r4;
  570435:                     return r3;
  570436: case 219:
  570437:                     return r2;
  570438:                 }
  570439:             };
  570440:             r6['updateRecording'] = r11;
  570441:             r11 = function(a0, a1, a2, a3) { // Original name: updateRecordingName
  570442:                 _fun13685: for(var _fun13685_ip = 0; ; ) switch(_fun13685_ip) {
  570443: case 0:
  570444:                     r3 = a0;
  570445:                     r6 = a2;
  570446:                     r2 = a3;
  570447:                     r4 = r6.title;
  570448:                     if(!(r4 !== r3)) { _fun13685_ip = 261; continue _fun13685 }
  570449: case 21:
  570450:                     r4 = a1;
  570451:                     r5 = {};
  570452:                     r15 = r5;
  570453:                     r14 = r6;
  570454:                     r6 = copyDataProperties(r16, r15);
  570455:                     r5['title'] = r3;
  570456:                     var _closure0_slot0 = r4;
  570457:                     r6 = r2.recordings;
  570458:                     r4 = r6.findIndex;
  570459:                     r3 = /* fn#25664 already emitted */;
  570460:                     r6 = r4.bind(r6)(r3);
  570461:                     r0 = -1;
  570462:                     r3 = r2;
  570463:                     if(!(r6 !== r0)) { _fun13685_ip = 259; continue _fun13685 }
  570464: case 87:
  570465:                     r4 = r2.recordings;
  570466:                     r7 = r4[r6];
  570467:                     r4 = {};
  570468:                     r15 = r4;
  570469:                     r14 = r5;
  570470:                     r5 = copyDataProperties(r16, r15);
  570471:                     r5 = r7.backedUp;
  570472:                     if(!r5) { _fun13685_ip = 215; continue _fun13685 }
  570473: case 118:
  570474:                     r5 = r7.imported;
  570475:                     if(r5) { _fun13685_ip = 215; continue _fun13685 }
  570476: case 127:
  570477:                     r9 = r7.title;
  570478:                     r8 = r4.title;
  570479:                     r5 = global;
  570480:                     r11 = r5.JSON;
  570481:                     r10 = r11.stringify;
  570482:                     r7 = r7.tags;
  570483:                     r1 = null;
  570484:                     if(!(r7 == r1)) { _fun13685_ip = 165; continue _fun13685 }
  570485: case 161:
  570486:                     r7 = new Array(0);
  570487: case 165:
  570488:                     r7 = r10.bind(r11)(r7);
  570489:                     r11 = r5.JSON;
  570490:                     r10 = r11.stringify;
  570491:                     r5 = r4.tags;
  570492:                     if(!(r5 == r1)) { _fun13685_ip = 194; continue _fun13685 }
  570493: case 190:
  570494:                     r5 = new Array(0);
  570495: case 194:
  570496:                     r5 = r10.bind(r11)(r5);
  570497:                     if(!(r9 === r8)) { _fun13685_ip = 207; continue _fun13685 }
  570498: case 203:
  570499:                     if(!(r7 !== r5)) { _fun13685_ip = 215; continue _fun13685 }
  570500: case 207:
  570501:                     r1 = false;
  570502:                     r4['metadataSynced'] = r1;
  570503: case 215:
  570504:                     r14 = r2.recordings;
  570505:                     r5 = new Array(0);
  570506:                     r13 = 0;
  570507:                     r15 = r5;
  570508:                     r0 = arraySpread(r16, r15, r14);
  570509:                     r5[r6] = r4;
  570510:                     r4 = {};
  570511:                     r15 = r4;
  570512:                     r14 = r2;
  570513:                     r6 = copyDataProperties(r16, r15);
  570514:                     r4['recordings'] = r5;
  570515:                     r3 = r4;
  570516: case 259:
  570517:                     return r3;
  570518: case 261:
  570519:                     return r2;
  570520:                 }
  570521:             };
  570522:             r6['updateRecordingName'] = r11;
  570523:             r11 = function(a0, a1) { // Original name: addRecording
  570524:                 r2 = a1;
  570525:                 var _closure0_slot0 = r2;
  570526:                 r0 = undefined;
  570527:                 r2 = function(a0) { // Environment: r1
  570528:                     _fun25665: for(var _fun25665_ip = 0; ; ) switch(_fun25665_ip) {
  570529: case 0:
  570530:                         r1 = a0;
  570531:                         r5 = r1.recordings;
  570532:                         r4 = r5.find;
  570533:                         r2 = function(a0) { // Environment: r3
~~~

### Function: addRecording
Occurrences: 1

#### Occurrence 1: line 570523

~~~text
  570515:                     r3 = r4;
  570516: case 259:
  570517:                     return r3;
  570518: case 261:
  570519:                     return r2;
  570520:                 }
  570521:             };
  570522:             r6['updateRecordingName'] = r11;
  570523:             r11 = function(a0, a1) { // Original name: addRecording
  570524:                 r2 = a1;
  570525:                 var _closure0_slot0 = r2;
  570526:                 r0 = undefined;
  570527:                 r2 = function(a0) { // Environment: r1
  570528:                     _fun25665: for(var _fun25665_ip = 0; ; ) switch(_fun25665_ip) {
  570529: case 0:
  570530:                         r1 = a0;
  570531:                         r5 = r1.recordings;
  570532:                         r4 = r5.find;
  570533:                         r2 = function(a0) { // Environment: r3
  570534:                             r1 = a0;
  570535:                             r2 = r1.path;
  570536:                             r1 = _closure0_slot0;
  570537:                             r1 = r1.path;
  570538:                             r0 = r2 === r1;
  570539:                             return r0;
  570540:                         };
  570541:                         r2 = r4.bind(r5)(r2);
  570542:                         if(r2) { _fun25665_ip = 70; continue _fun25665 }
  570543: case 30:
  570544:                         r2 = {'recordings': null};
  570545:                         r4 = _closure0_slot0;
  570546:                         r3 = new Array(1);
  570547:                         r3[0] = r4;
  570548:                         r7 = r1.recordings;
  570549:                         r6 = 1;
  570550:                         r8 = r3;
  570551:                         r0 = arraySpread(r9, r8, r7);
  570552:                         r2[0] = r3;
  570553:                         return r2;
  570554: case 70:
  570555:                         return r1;
  570556:                     }
  570557:                 };
  570558:                 r1 = a0;
  570559:                 r1 = r1.bind(r0)(r2);
  570560:                 return r1;
  570561:             };
  570562:             r6['addRecording'] = r11;
  570563:             r11 = function(a0, a1) { // Original name: removeRecordings
  570564:                 r2 = a0;
  570565:                 r0 = a1;
  570566:                 var _closure0_slot0 = r0;
  570567:                 r0 = {};
  570568:                 r5 = r0;
  570569:                 r4 = r2;
  570570:                 r3 = copyDataProperties(r6, r5);
  570571:                 r3 = r2.recordings;
  570572:                 r2 = r3.filter;
  570573:                 r1 = function(a0) { // Environment: r1
  570574:                     r4 = _closure0_slot0;
  570575:                     r3 = r4.indexOf;
  570576:                     r2 = a0;
  570577:                     r2 = r2.path;
  570578:                     r2 = r3.bind(r4)(r2);
  570579:                     r0 = -1;
  570580:                     r1 = r2 === r0;
  570581:                     return r1;
  570582:                 };
  570583:                 r1 = r2.bind(r3)(r1);
  570584:                 r0['recordings'] = r1;
  570585:                 return r0;
  570586:             };
  570587:             r6['removeRecordings'] = r11;
  570588:             r11 = function(a0, a1) { // Original name: getRecording
  570589:                 _fun13688: for(var _fun13688_ip = 0; ; ) switch(_fun13688_ip) {
  570590: case 0:
  570591:                     r2 = a1;
  570592:                     var _closure0_slot0 = r2;
  570593:                     r2 = a0;
  570594:                     r3 = r2.recordings;
  570595:                     r2 = r3.find;
  570596:                     r1 = function(a0) { // Environment: r1
  570597:                         r1 = a0;
  570598:                         r2 = r1.path;
  570599:                         r1 = _closure0_slot0;
  570600:                         r0 = r2 === r1;
  570601:                         return r0;
  570602:                     };
  570603:                     r2 = r2.bind(r3)(r1);
  570604:                     r0 = undefined;
  570605:                     if(!(r2 !== r0)) { _fun13688_ip = 75; continue _fun13688 }
  570606: case 40:
  570607:                     r1 = r2.tags;
  570608:                     if(!(r1 !== r0)) { _fun13688_ip = 51; continue _fun13688 }
  570609: case 49:
  570610:                     return r2;
  570611: case 51:
  570612:                     r1 = {};
  570613:                     r5 = r1;
  570614:                     r4 = r2;
  570615:                     r2 = copyDataProperties(r6, r5);
~~~

### Function: removeRecordings
Occurrences: 1

#### Occurrence 1: line 570563

~~~text
  570555:                         return r1;
  570556:                     }
  570557:                 };
  570558:                 r1 = a0;
  570559:                 r1 = r1.bind(r0)(r2);
  570560:                 return r1;
  570561:             };
  570562:             r6['addRecording'] = r11;
  570563:             r11 = function(a0, a1) { // Original name: removeRecordings
  570564:                 r2 = a0;
  570565:                 r0 = a1;
  570566:                 var _closure0_slot0 = r0;
  570567:                 r0 = {};
  570568:                 r5 = r0;
  570569:                 r4 = r2;
  570570:                 r3 = copyDataProperties(r6, r5);
  570571:                 r3 = r2.recordings;
  570572:                 r2 = r3.filter;
  570573:                 r1 = function(a0) { // Environment: r1
  570574:                     r4 = _closure0_slot0;
  570575:                     r3 = r4.indexOf;
  570576:                     r2 = a0;
  570577:                     r2 = r2.path;
  570578:                     r2 = r3.bind(r4)(r2);
  570579:                     r0 = -1;
  570580:                     r1 = r2 === r0;
  570581:                     return r1;
  570582:                 };
  570583:                 r1 = r2.bind(r3)(r1);
  570584:                 r0['recordings'] = r1;
  570585:                 return r0;
  570586:             };
  570587:             r6['removeRecordings'] = r11;
  570588:             r11 = function(a0, a1) { // Original name: getRecording
  570589:                 _fun13688: for(var _fun13688_ip = 0; ; ) switch(_fun13688_ip) {
  570590: case 0:
  570591:                     r2 = a1;
  570592:                     var _closure0_slot0 = r2;
  570593:                     r2 = a0;
  570594:                     r3 = r2.recordings;
  570595:                     r2 = r3.find;
  570596:                     r1 = function(a0) { // Environment: r1
  570597:                         r1 = a0;
  570598:                         r2 = r1.path;
  570599:                         r1 = _closure0_slot0;
  570600:                         r0 = r2 === r1;
  570601:                         return r0;
  570602:                     };
  570603:                     r2 = r2.bind(r3)(r1);
  570604:                     r0 = undefined;
  570605:                     if(!(r2 !== r0)) { _fun13688_ip = 75; continue _fun13688 }
  570606: case 40:
  570607:                     r1 = r2.tags;
  570608:                     if(!(r1 !== r0)) { _fun13688_ip = 51; continue _fun13688 }
  570609: case 49:
  570610:                     return r2;
  570611: case 51:
  570612:                     r1 = {};
  570613:                     r5 = r1;
  570614:                     r4 = r2;
  570615:                     r2 = copyDataProperties(r6, r5);
  570616:                     r2 = new Array(0);
  570617:                     r1['tags'] = r2;
  570618:                     return r1;
  570619: case 75:
  570620:                     return r0;
  570621:                 }
  570622:             };
  570623:             r6['getRecording'] = r11;
  570624:             r11 = function(a0) { // Original name: findSensor, environment: r3
  570625:                 r3 = a0;
  570626:                 var _closure1_slot0 = r3;
  570627:                 r3 = _closure0_slot45;
  570628:                 r0 = undefined;
  570629:                 r4 = r3.bind(r0)();
  570630:                 r3 = r4.concat;
  570631:                 r2 = _closure0_slot38;
  570632:                 r2 = r2.getBluetoothSensors;
  570633:                 r2 = r2.bind(r0)();
  570634:                 r4 = r3.bind(r4)(r2);
  570635:                 r3 = r4.flatMap;
  570636:                 r2 = function(a0) {
  570637:                     r0 = a0;
  570638:                     r0 = r0.data;
  570639:                     return r0;
  570640:                 };
  570641:                 r3 = r3.bind(r4)(r2);
  570642:                 r2 = r3.find;
  570643:                 r1 = function(a0) { // Environment: r1
  570644:                     r1 = a0;
  570645:                     r2 = r1.title;
  570646:                     r1 = _closure1_slot0;
  570647:                     r0 = r2 === r1;
  570648:                     return r0;
  570649:                 };
  570650:                 r1 = r2.bind(r3)(r1);
  570651:                 return r1;
  570652:             };
  570653:             r6['findSensor'] = r11;
  570654:             r11 = function(a0, a1) { // Original name: toDateString
  570655:                 _fun13690: for(var _fun13690_ip = 0; ; ) switch(_fun13690_ip) {
~~~

### Function: getRecording
Occurrences: 6

#### Occurrence 1: line 425583

~~~text
  425575:                 r3[0] = r6;
  425576:                 r3[1] = r5;
  425577:                 r3[2] = r4;
  425578:                 r2[0] = r3;
  425579:                 r1[4] = r2;
  425580:                 return r1;
  425581:             };
  425582:             var _closure0_slot243 = r1;
  425583:             r1 = function() { // Original name: getRecordingSamplingOptions, environment: r2
  425584:                 _fun11349: for(var _fun11349_ip = 0; ; ) switch(_fun11349_ip) {
  425585: case 0:
  425586:                     r7 = /iPhone|iPad|iPod/i;
  425587:                     r6 = r7.test;
  425588:                     r4 = _closure0_slot244;
  425589:                     r1 = null;
  425590:                     r2 = r4 == r1;
  425591:                     r5 = undefined;
  425592:                     if(r2) { _fun11349_ip = 43; continue _fun11349 }
  425593: case 37:
  425594:                     r5 = r4.userAgent;
  425595: case 43:
  425596:                     if(!(r5 == r1)) { _fun11349_ip = 51; continue _fun11349 }
  425597: case 47:
  425598:                     r5 = '';
  425599: case 51:
  425600:                     r5 = r6.bind(r7)(r5);
  425601:                     if(r5) { _fun11349_ip = 153; continue _fun11349 }
  425602: case 59:
  425603:                     r7 = /Macintosh/i;
  425604:                     r6 = r7.test;
  425605:                     r2 = r4 == r1;
  425606:                     r5 = undefined;
  425607:                     if(r2) { _fun11349_ip = 93; continue _fun11349 }
  425608: case 87:
  425609:                     r5 = r4.userAgent;
  425610: case 93:
  425611:                     if(!(r5 == r1)) { _fun11349_ip = 101; continue _fun11349 }
  425612: case 97:
  425613:                     r5 = '';
  425614: case 101:
  425615:                     r5 = r6.bind(r7)(r5);
  425616:                     if(!r5) { _fun11349_ip = 149; continue _fun11349 }
  425617: case 109:
  425618:                     r2 = r4 == r1;
  425619:                     r5 = undefined;
  425620:                     if(r2) { _fun11349_ip = 124; continue _fun11349 }
  425621: case 118:
  425622:                     r5 = r4.maxTouchPoints;
  425623: case 124:
  425624:                     if(!r5) { _fun11349_ip = 149; continue _fun11349 }
  425625: case 127:
  425626:                     r1 = r4 == r1;
  425627:                     r3 = undefined;
  425628:                     if(r1) { _fun11349_ip = 142; continue _fun11349 }
  425629: case 136:
  425630:                     r3 = r4.maxTouchPoints;
  425631: case 142:
  425632:                     r0 = 1;
  425633:                     if(!(!(r3 > r0))) { _fun11349_ip = 153; continue _fun11349 }
  425634: case 149:
  425635:                     r3 = {};
  425636:                     return r3;
  425637: case 153:
  425638:                     r3 = {'sampling': null};
  425639:                     r4 = {'mousemove': false};
  425640:                     r3[0] = r4;
  425641:                     return r3;
  425642:                 }
  425643:             };
  425644:             var _closure0_slot245 = r1;
  425645:             r1 = function(a0) { // Original name: getHandleRecordingEmit, environment: r2
  425646:                 r2 = a0;
  425647:                 var _closure1_slot0 = r2;
  425648:                 r0 = false;
  425649:                 var _closure1_slot1 = r0;
  425650:                 r1 = function(a0, a1) { // Environment: r1
  425651:                     _fun24888: for(var _fun24888_ip = 0; ; ) switch(_fun24888_ip) {
  425652: case 0:
  425653:                         r6 = a0;
  425654:                         var _closure2_slot0 = r6;
  425655: case 13: // try_start_0
  425656:                         r4 = _closure1_slot0;
  425657:                         r0 = r4;
  425658:                         r3 = r4.checkAndHandleExpiredSession;
  425659:                         r3 = r3.bind(r4)();
  425660:                         if(r3) { _fun24888_ip = 65; continue _fun24888 }
  425661: case 33:
  425662:                         r4 = _closure0_slot180;
  425663:                         if(!r4) { _fun24888_ip = 61; continue _fun24888 }
  425664: case 43:
  425665:                         r5 = _closure0_slot184;
  425666:                         r4 = r5.warn;
  425667:                         r3 = 'Received replay event after session expired.';
  425668:                         r3 = r4.bind(r5)(r3);
  425669: case 61: // try_end0
  425670:                         r3 = undefined;
  425671:                         return r3;
  425672: case 65: // try_start_1
  425673:                         r3 = a1;
  425674:                         if(r3) { _fun24888_ip = 78; continue _fun24888 }
  425675: case 71:
~~~

#### Occurrence 2: line 436180

~~~text
  436172:                     r3 = r2._replay;
  436173:                     r2 = r3.getSessionId;
  436174:                     r2 = r2.bind(r3)(r4);
  436175:                     return r2;
  436176:                 }
  436177:             };
  436178:             r5[4] = r3;
  436179:             r4 = 'getRecordingMode';
  436180:             r3 = function() { // Original name: getRecordingMode
  436181:                 _fun11585: for(var _fun11585_ip = 0; ; ) switch(_fun11585_ip) {
  436182: case 0:
  436183:                     r2 = this;
  436184:                     r5 = r2._replay;
  436185:                     r0 = null;
  436186:                     r1 = r5 == r0;
  436187:                     r0 = undefined;
  436188:                     r3 = undefined;
  436189:                     if(r1) { _fun11585_ip = 32; continue _fun11585 }
  436190: case 22:
  436191:                     r4 = r5.isEnabled;
  436192:                     r3 = r4.bind(r5)();
  436193: case 32:
  436194:                     if(r3) { _fun11585_ip = 37; continue _fun11585 }
  436195: case 35:
  436196:                     return r0;
  436197: case 37:
  436198:                     r2 = r2._replay;
  436199:                     r2 = r2.recordingMode;
  436200:                     return r2;
  436201:                 }
  436202:             };
  436203:             r5[4] = r3;
  436204:             r4 = 'processSpan';
  436205:             r3 = function(a0) { // Original name: processSpan, environment: r2
  436206:                 _fun11586: for(var _fun11586_ip = 0; ; ) switch(_fun11586_ip) {
  436207: case 0:
  436208:                     r4 = this;
  436209:                     r1 = r4.getReplayId;
  436210:                     r0 = true;
  436211:                     r6 = r1.bind(r4)(r0);
  436212:                     if(!r6) { _fun11586_ip = 89; continue _fun11586 }
  436213: case 19:
  436214:                     r3 = a0;
  436215:                     r1 = _closure0_slot0;
  436216:                     r5 = r1.safeSetSpanJSONAttributes;
  436217:                     r2 = {'sentry.replay_id': null};
  436218:                     r2[0] = r6;
  436219:                     r0 = undefined;
  436220:                     r2 = r5.bind(r0)(r3, r2);
  436221:                     r2 = r4.getRecordingMode;
  436222:                     r4 = r2.bind(r4)();
  436223:                     r2 = 'buffer';
  436224:                     if(!(r4 === r2)) { _fun11586_ip = 89; continue _fun11586 }
  436225: case 71:
  436226:                     r2 = r1.safeSetSpanJSONAttributes;
  436227:                     r1 = {'sentry._internal.replay_is_buffering': true};
  436228:                     r1 = r2.bind(r0)(r3, r1);
  436229: case 89:
  436230:                     r0 = undefined;
  436231:                     return r0;
  436232:                 }
  436233:             };
  436234:             r5[4] = r3;
  436235:             r4 = '_initialize';
  436236:             r3 = function(a0) { // Original name: _initialize
  436237:                 _fun11587: for(var _fun11587_ip = 0; ; ) switch(_fun11587_ip) {
  436238: case 0:
  436239:                     r1 = this;
  436240:                     r2 = r1._replay;
  436241:                     if(r2) { _fun11587_ip = 16; continue _fun11587 }
  436242: case 12:
  436243:                     r0 = undefined;
  436244:                     return r0;
  436245: case 16:
  436246:                     r3 = a0;
  436247:                     r2 = r1._maybeLoadFromReplayCanvasIntegration;
  436248:                     r2 = r2.bind(r1)(r3);
  436249:                     r2 = r1._replay;
  436250:                     r1 = r2.initializeSampling;
  436251:                     r1 = r1.bind(r2)();
  436252:                     r0 = undefined;
  436253:                     return r0;
  436254:                 }
  436255:             };
  436256:             r5[4] = r3;
  436257:             r4 = '_setup';
  436258:             r3 = function(a0) { // Original name: _setup, environment: r2
  436259:                 _fun11588: for(var _fun11588_ip = 0; ; ) switch(_fun11588_ip) {
  436260: case 0:
  436261:                     r3 = this;
  436262:                     r5 = a0;
  436263:                     r9 = r3._initialOptions;
  436264:                     r4 = r5.getOptions;
  436265:                     r4 = r4.bind(r5)();
  436266:                     r5 = {'sessionSampleRate': 0, 'errorSampleRate': 0};
  436267:                     r10 = r5;
  436268:                     r6 = copyDataProperties(r11, r10);
  436269:                     r7 = _closure0_slot0;
  436270:                     r8 = r7.parseSampleRate;
  436271:                     r6 = r4.replaysSessionSampleRate;
  436272:                     r0 = undefined;
~~~

#### Occurrence 3: line 570588

~~~text
  570580:                     r1 = r2 === r0;
  570581:                     return r1;
  570582:                 };
  570583:                 r1 = r2.bind(r3)(r1);
  570584:                 r0['recordings'] = r1;
  570585:                 return r0;
  570586:             };
  570587:             r6['removeRecordings'] = r11;
  570588:             r11 = function(a0, a1) { // Original name: getRecording
  570589:                 _fun13688: for(var _fun13688_ip = 0; ; ) switch(_fun13688_ip) {
  570590: case 0:
  570591:                     r2 = a1;
  570592:                     var _closure0_slot0 = r2;
  570593:                     r2 = a0;
  570594:                     r3 = r2.recordings;
  570595:                     r2 = r3.find;
  570596:                     r1 = function(a0) { // Environment: r1
  570597:                         r1 = a0;
  570598:                         r2 = r1.path;
  570599:                         r1 = _closure0_slot0;
  570600:                         r0 = r2 === r1;
  570601:                         return r0;
  570602:                     };
  570603:                     r2 = r2.bind(r3)(r1);
  570604:                     r0 = undefined;
  570605:                     if(!(r2 !== r0)) { _fun13688_ip = 75; continue _fun13688 }
  570606: case 40:
  570607:                     r1 = r2.tags;
  570608:                     if(!(r1 !== r0)) { _fun13688_ip = 51; continue _fun13688 }
  570609: case 49:
  570610:                     return r2;
  570611: case 51:
  570612:                     r1 = {};
  570613:                     r5 = r1;
  570614:                     r4 = r2;
  570615:                     r2 = copyDataProperties(r6, r5);
  570616:                     r2 = new Array(0);
  570617:                     r1['tags'] = r2;
  570618:                     return r1;
  570619: case 75:
  570620:                     return r0;
  570621:                 }
  570622:             };
  570623:             r6['getRecording'] = r11;
  570624:             r11 = function(a0) { // Original name: findSensor, environment: r3
  570625:                 r3 = a0;
  570626:                 var _closure1_slot0 = r3;
  570627:                 r3 = _closure0_slot45;
  570628:                 r0 = undefined;
  570629:                 r4 = r3.bind(r0)();
  570630:                 r3 = r4.concat;
  570631:                 r2 = _closure0_slot38;
  570632:                 r2 = r2.getBluetoothSensors;
  570633:                 r2 = r2.bind(r0)();
  570634:                 r4 = r3.bind(r4)(r2);
  570635:                 r3 = r4.flatMap;
  570636:                 r2 = function(a0) {
  570637:                     r0 = a0;
  570638:                     r0 = r0.data;
  570639:                     return r0;
  570640:                 };
  570641:                 r3 = r3.bind(r4)(r2);
  570642:                 r2 = r3.find;
  570643:                 r1 = function(a0) { // Environment: r1
  570644:                     r1 = a0;
  570645:                     r2 = r1.title;
  570646:                     r1 = _closure1_slot0;
  570647:                     r0 = r2 === r1;
  570648:                     return r0;
  570649:                 };
  570650:                 r1 = r2.bind(r3)(r1);
  570651:                 return r1;
  570652:             };
  570653:             r6['findSensor'] = r11;
  570654:             r11 = function(a0, a1) { // Original name: toDateString
  570655:                 _fun13690: for(var _fun13690_ip = 0; ; ) switch(_fun13690_ip) {
  570656: case 0:
  570657:                     r2 = a0;
  570658:                     r1 = r2.toDateString;
  570659:                     r3 = r1.bind(r2)();
  570660:                     r1 = r3.split;
  570661:                     r7 = ' ';
  570662:                     r3 = r1.bind(r3)(r7);
  570663:                     r1 = r3.slice;
  570664:                     r0 = 1;
  570665:                     r3 = r1.bind(r3)(r0);
  570666:                     r1 = a1;
  570667:                     if(r1) { _fun13690_ip = 55; continue _fun13690 }
  570668: case 46:
  570669:                     r1 = r3.pop;
  570670:                     r1 = r1.bind(r3)();
  570671: case 55:
  570672:                     r1 = r3.join;
  570673:                     r6 = r1.bind(r3)(r7);
  570674:                     r1 = r2.getHours;
  570675:                     r3 = r1.bind(r2)();
  570676:                     r1 = r3.toString;
  570677:                     r4 = r1.bind(r3)();
  570678:                     r1 = r4.length;
  570679:                     r0 = 2;
  570680:                     r5 = r4;
~~~

### Function: getCachedNames
Occurrences: 2

#### Occurrence 1: line 573054

~~~text
  573046:                 r1 = a1;
  573047:                 r2[0] = r1;
  573048:                 r0 = undefined;
  573049:                 r1 = a0;
  573050:                 r1 = r1.bind(r0)(r2);
  573051:                 return r1;
  573052:             };
  573053:             r6['setInlinePreviewHistory'] = r8;
  573054:             r8 = function(a0) { // Original name: getCachedNames
  573055:                 _fun13796: for(var _fun13796_ip = 0; ; ) switch(_fun13796_ip) {
  573056: case 0:
  573057:                     r2 = a0;
  573058:                     r0 = null;
  573059:                     r1 = r2 == r0;
  573060:                     r3 = undefined;
  573061:                     if(r1) { _fun13796_ip = 20; continue _fun13796 }
  573062: case 14:
  573063:                     r3 = r2.cachedNames;
  573064: case 20:
  573065:                     if(!(r3 == r0)) { _fun13796_ip = 26; continue _fun13796 }
  573066: case 24:
  573067:                     r3 = false;
  573068: case 26:
  573069:                     if(r3) { _fun13796_ip = 35; continue _fun13796 }
  573070: case 29:
  573071:                     r3 = new Array(0);
  573072:                     return r3;
  573073: case 35:
  573074:                     r2 = r2.cachedNamesValues;
  573075:                     if(!(r2 == r0)) { _fun13796_ip = 49; continue _fun13796 }
  573076: case 45:
  573077:                     r2 = new Array(0);
  573078: case 49:
  573079:                     return r2;
  573080:                 }
  573081:             };
  573082:             r6['getCachedNames'] = r8;
  573083:             r8 = function(a0, a1) { // Original name: addCachedNamesValue
  573084:                 _fun13797: for(var _fun13797_ip = 0; ; ) switch(_fun13797_ip) {
  573085: case 0:
  573086:                     r3 = a0;
  573087:                     r4 = r3.cachedNamesValues;
  573088:                     r1 = null;
  573089:                     if(!(r4 == r1)) { _fun13797_ip = 19; continue _fun13797 }
  573090: case 15:
  573091:                     r4 = new Array(0);
  573092: case 19:
  573093:                     r2 = r4.length;
  573094:                     r0 = 20;
  573095:                     r5 = r4;
  573096:                     if(!(r2 >= r0)) { _fun13797_ip = 56; continue _fun13797 }
  573097: case 34:
  573098:                     r2 = r4.slice;
  573099:                     r6 = r4.length;
  573100:                     r0 = 19;
  573101:                     r0 = r6 - r0;
  573102:                     r5 = r2.bind(r4)(r0);
  573103: case 56:
  573104:                     r4 = a1;
  573105:                     r2 = {};
  573106:                     r9 = r2;
  573107:                     r8 = r3;
  573108:                     r3 = copyDataProperties(r10, r9);
  573109:                     r3 = new Array(1);
  573110:                     r7 = 0;
  573111:                     r9 = r3;
  573112:                     r8 = r5;
  573113:                     r0 = arraySpread(r10, r9, r8);
  573114:                     r3[0] = r4;
  573115:                     r2['cachedNamesValues'] = r3;
  573116:                     return r2;
  573117:                 }
  573118:             };
  573119:             r6['addCachedNamesValue'] = r8;
  573120:             r8 = function(a0) { // Original name: getCachedNamesEnabled
  573121:                 _fun13798: for(var _fun13798_ip = 0; ; ) switch(_fun13798_ip) {
  573122: case 0:
  573123:                     r3 = a0;
  573124:                     r0 = null;
  573125:                     r1 = r3 == r0;
  573126:                     r2 = undefined;
  573127:                     if(r1) { _fun13798_ip = 20; continue _fun13798 }
  573128: case 14:
  573129:                     r2 = r3.cachedNames;
  573130: case 20:
  573131:                     if(!(r2 == r0)) { _fun13798_ip = 26; continue _fun13798 }
  573132: case 24:
  573133:                     r2 = false;
  573134: case 26:
  573135:                     return r2;
  573136:                 }
  573137:             };
  573138:             r6['getCachedNamesEnabled'] = r8;
  573139:             r8 = function(a0, a1) { // Original name: setCachedNamesEnabled
  573140:                 r2 = {'cachedNames': null};
  573141:                 r1 = a1;
  573142:                 r2[0] = r1;
  573143:                 r0 = undefined;
  573144:                 r1 = a0;
  573145:                 r1 = r1.bind(r0)(r2);
  573146:                 return r1;
~~~

#### Occurrence 2: line 573120

~~~text
  573112:                     r8 = r5;
  573113:                     r0 = arraySpread(r10, r9, r8);
  573114:                     r3[0] = r4;
  573115:                     r2['cachedNamesValues'] = r3;
  573116:                     return r2;
  573117:                 }
  573118:             };
  573119:             r6['addCachedNamesValue'] = r8;
  573120:             r8 = function(a0) { // Original name: getCachedNamesEnabled
  573121:                 _fun13798: for(var _fun13798_ip = 0; ; ) switch(_fun13798_ip) {
  573122: case 0:
  573123:                     r3 = a0;
  573124:                     r0 = null;
  573125:                     r1 = r3 == r0;
  573126:                     r2 = undefined;
  573127:                     if(r1) { _fun13798_ip = 20; continue _fun13798 }
  573128: case 14:
  573129:                     r2 = r3.cachedNames;
  573130: case 20:
  573131:                     if(!(r2 == r0)) { _fun13798_ip = 26; continue _fun13798 }
  573132: case 24:
  573133:                     r2 = false;
  573134: case 26:
  573135:                     return r2;
  573136:                 }
  573137:             };
  573138:             r6['getCachedNamesEnabled'] = r8;
  573139:             r8 = function(a0, a1) { // Original name: setCachedNamesEnabled
  573140:                 r2 = {'cachedNames': null};
  573141:                 r1 = a1;
  573142:                 r2[0] = r1;
  573143:                 r0 = undefined;
  573144:                 r1 = a0;
  573145:                 r1 = r1.bind(r0)(r2);
  573146:                 return r1;
  573147:             };
  573148:             r6['setCachedNamesEnabled'] = r8;
  573149:             r8 = function(a0) { // Original name: getWhatsNewVersion
  573150:                 _fun13800: for(var _fun13800_ip = 0; ; ) switch(_fun13800_ip) {
  573151: case 0:
  573152:                     r4 = a0;
  573153:                     r1 = null;
  573154:                     r2 = r4 == r1;
  573155:                     r3 = undefined;
  573156:                     if(r2) { _fun13800_ip = 20; continue _fun13800 }
  573157: case 14:
  573158:                     r3 = r4.whatsNewVersion;
  573159: case 20:
  573160:                     if(!(r3 == r1)) { _fun13800_ip = 26; continue _fun13800 }
  573161: case 24:
  573162:                     r3 = 0;
  573163: case 26:
  573164:                     return r3;
  573165:                 }
  573166:             };
  573167:             r6['getWhatsNewVersion'] = r8;
  573168:             r8 = function(a0, a1) { // Original name: setWhatsNewVersion
  573169:                 r2 = {'whatsNewVersion': null};
  573170:                 r1 = a1;
  573171:                 r2[0] = r1;
  573172:                 r0 = undefined;
  573173:                 r1 = a0;
  573174:                 r1 = r1.bind(r0)(r2);
  573175:                 return r1;
  573176:             };
  573177:             r6['setWhatsNewVersion'] = r8;
  573178:             r8 = function(a0) { // Original name: getSubscription
  573179:                 _fun13802: for(var _fun13802_ip = 0; ; ) switch(_fun13802_ip) {
  573180: case 0:
  573181:                     r2 = a0;
  573182:                     r0 = null;
  573183:                     r0 = r2 == r0;
  573184:                     r1 = undefined;
  573185:                     if(r0) { _fun13802_ip = 20; continue _fun13802 }
  573186: case 14:
  573187:                     r1 = r2.subscription;
  573188: case 20:
  573189:                     return r1;
  573190:                 }
  573191:             };
  573192:             r6['getSubscription'] = r8;
  573193:             r8 = function(a0) { // Original name: isPaidSubscriber
  573194:                 _fun13803: for(var _fun13803_ip = 0; ; ) switch(_fun13803_ip) {
  573195: case 0:
  573196:                     r2 = a0;
  573197:                     r0 = null;
  573198:                     r1 = r2 == r0;
  573199:                     r3 = undefined;
  573200:                     if(r1) { _fun13803_ip = 20; continue _fun13803 }
  573201: case 14:
  573202:                     r3 = r2.subscription;
  573203: case 20:
  573204:                     r0 = r3 != r0;
  573205:                     if(!r0) { _fun13803_ip = 35; continue _fun13803 }
  573206: case 27:
  573207:                     r2 = 'free';
  573208:                     r0 = r3 !== r2;
  573209: case 35:
  573210:                     return r0;
  573211:                 }
  573212:             };
~~~

### Function: addCachedNamesValue
Occurrences: 1

#### Occurrence 1: line 573083

~~~text
  573075:                     if(!(r2 == r0)) { _fun13796_ip = 49; continue _fun13796 }
  573076: case 45:
  573077:                     r2 = new Array(0);
  573078: case 49:
  573079:                     return r2;
  573080:                 }
  573081:             };
  573082:             r6['getCachedNames'] = r8;
  573083:             r8 = function(a0, a1) { // Original name: addCachedNamesValue
  573084:                 _fun13797: for(var _fun13797_ip = 0; ; ) switch(_fun13797_ip) {
  573085: case 0:
  573086:                     r3 = a0;
  573087:                     r4 = r3.cachedNamesValues;
  573088:                     r1 = null;
  573089:                     if(!(r4 == r1)) { _fun13797_ip = 19; continue _fun13797 }
  573090: case 15:
  573091:                     r4 = new Array(0);
  573092: case 19:
  573093:                     r2 = r4.length;
  573094:                     r0 = 20;
  573095:                     r5 = r4;
  573096:                     if(!(r2 >= r0)) { _fun13797_ip = 56; continue _fun13797 }
  573097: case 34:
  573098:                     r2 = r4.slice;
  573099:                     r6 = r4.length;
  573100:                     r0 = 19;
  573101:                     r0 = r6 - r0;
  573102:                     r5 = r2.bind(r4)(r0);
  573103: case 56:
  573104:                     r4 = a1;
  573105:                     r2 = {};
  573106:                     r9 = r2;
  573107:                     r8 = r3;
  573108:                     r3 = copyDataProperties(r10, r9);
  573109:                     r3 = new Array(1);
  573110:                     r7 = 0;
  573111:                     r9 = r3;
  573112:                     r8 = r5;
  573113:                     r0 = arraySpread(r10, r9, r8);
  573114:                     r3[0] = r4;
  573115:                     r2['cachedNamesValues'] = r3;
  573116:                     return r2;
  573117:                 }
  573118:             };
  573119:             r6['addCachedNamesValue'] = r8;
  573120:             r8 = function(a0) { // Original name: getCachedNamesEnabled
  573121:                 _fun13798: for(var _fun13798_ip = 0; ; ) switch(_fun13798_ip) {
  573122: case 0:
  573123:                     r3 = a0;
  573124:                     r0 = null;
  573125:                     r1 = r3 == r0;
  573126:                     r2 = undefined;
  573127:                     if(r1) { _fun13798_ip = 20; continue _fun13798 }
  573128: case 14:
  573129:                     r2 = r3.cachedNames;
  573130: case 20:
  573131:                     if(!(r2 == r0)) { _fun13798_ip = 26; continue _fun13798 }
  573132: case 24:
  573133:                     r2 = false;
  573134: case 26:
  573135:                     return r2;
  573136:                 }
  573137:             };
  573138:             r6['getCachedNamesEnabled'] = r8;
  573139:             r8 = function(a0, a1) { // Original name: setCachedNamesEnabled
  573140:                 r2 = {'cachedNames': null};
  573141:                 r1 = a1;
  573142:                 r2[0] = r1;
  573143:                 r0 = undefined;
  573144:                 r1 = a0;
  573145:                 r1 = r1.bind(r0)(r2);
  573146:                 return r1;
  573147:             };
  573148:             r6['setCachedNamesEnabled'] = r8;
  573149:             r8 = function(a0) { // Original name: getWhatsNewVersion
  573150:                 _fun13800: for(var _fun13800_ip = 0; ; ) switch(_fun13800_ip) {
  573151: case 0:
  573152:                     r4 = a0;
  573153:                     r1 = null;
  573154:                     r2 = r4 == r1;
  573155:                     r3 = undefined;
  573156:                     if(r2) { _fun13800_ip = 20; continue _fun13800 }
  573157: case 14:
  573158:                     r3 = r4.whatsNewVersion;
  573159: case 20:
  573160:                     if(!(r3 == r1)) { _fun13800_ip = 26; continue _fun13800 }
  573161: case 24:
  573162:                     r3 = 0;
  573163: case 26:
  573164:                     return r3;
  573165:                 }
  573166:             };
  573167:             r6['getWhatsNewVersion'] = r8;
  573168:             r8 = function(a0, a1) { // Original name: setWhatsNewVersion
  573169:                 r2 = {'whatsNewVersion': null};
  573170:                 r1 = a1;
  573171:                 r2[0] = r1;
  573172:                 r0 = undefined;
  573173:                 r1 = a0;
  573174:                 r1 = r1.bind(r0)(r2);
  573175:                 return r1;
~~~

### Function: getCachedNamesEnabled
Occurrences: 1

#### Occurrence 1: line 573120

~~~text
  573112:                     r8 = r5;
  573113:                     r0 = arraySpread(r10, r9, r8);
  573114:                     r3[0] = r4;
  573115:                     r2['cachedNamesValues'] = r3;
  573116:                     return r2;
  573117:                 }
  573118:             };
  573119:             r6['addCachedNamesValue'] = r8;
  573120:             r8 = function(a0) { // Original name: getCachedNamesEnabled
  573121:                 _fun13798: for(var _fun13798_ip = 0; ; ) switch(_fun13798_ip) {
  573122: case 0:
  573123:                     r3 = a0;
  573124:                     r0 = null;
  573125:                     r1 = r3 == r0;
  573126:                     r2 = undefined;
  573127:                     if(r1) { _fun13798_ip = 20; continue _fun13798 }
  573128: case 14:
  573129:                     r2 = r3.cachedNames;
  573130: case 20:
  573131:                     if(!(r2 == r0)) { _fun13798_ip = 26; continue _fun13798 }
  573132: case 24:
  573133:                     r2 = false;
  573134: case 26:
  573135:                     return r2;
  573136:                 }
  573137:             };
  573138:             r6['getCachedNamesEnabled'] = r8;
  573139:             r8 = function(a0, a1) { // Original name: setCachedNamesEnabled
  573140:                 r2 = {'cachedNames': null};
  573141:                 r1 = a1;
  573142:                 r2[0] = r1;
  573143:                 r0 = undefined;
  573144:                 r1 = a0;
  573145:                 r1 = r1.bind(r0)(r2);
  573146:                 return r1;
  573147:             };
  573148:             r6['setCachedNamesEnabled'] = r8;
  573149:             r8 = function(a0) { // Original name: getWhatsNewVersion
  573150:                 _fun13800: for(var _fun13800_ip = 0; ; ) switch(_fun13800_ip) {
  573151: case 0:
  573152:                     r4 = a0;
  573153:                     r1 = null;
  573154:                     r2 = r4 == r1;
  573155:                     r3 = undefined;
  573156:                     if(r2) { _fun13800_ip = 20; continue _fun13800 }
  573157: case 14:
  573158:                     r3 = r4.whatsNewVersion;
  573159: case 20:
  573160:                     if(!(r3 == r1)) { _fun13800_ip = 26; continue _fun13800 }
  573161: case 24:
  573162:                     r3 = 0;
  573163: case 26:
  573164:                     return r3;
  573165:                 }
  573166:             };
  573167:             r6['getWhatsNewVersion'] = r8;
  573168:             r8 = function(a0, a1) { // Original name: setWhatsNewVersion
  573169:                 r2 = {'whatsNewVersion': null};
  573170:                 r1 = a1;
  573171:                 r2[0] = r1;
  573172:                 r0 = undefined;
  573173:                 r1 = a0;
  573174:                 r1 = r1.bind(r0)(r2);
  573175:                 return r1;
  573176:             };
  573177:             r6['setWhatsNewVersion'] = r8;
  573178:             r8 = function(a0) { // Original name: getSubscription
  573179:                 _fun13802: for(var _fun13802_ip = 0; ; ) switch(_fun13802_ip) {
  573180: case 0:
  573181:                     r2 = a0;
  573182:                     r0 = null;
  573183:                     r0 = r2 == r0;
  573184:                     r1 = undefined;
  573185:                     if(r0) { _fun13802_ip = 20; continue _fun13802 }
  573186: case 14:
  573187:                     r1 = r2.subscription;
  573188: case 20:
  573189:                     return r1;
  573190:                 }
  573191:             };
  573192:             r6['getSubscription'] = r8;
  573193:             r8 = function(a0) { // Original name: isPaidSubscriber
  573194:                 _fun13803: for(var _fun13803_ip = 0; ; ) switch(_fun13803_ip) {
  573195: case 0:
  573196:                     r2 = a0;
  573197:                     r0 = null;
  573198:                     r1 = r2 == r0;
  573199:                     r3 = undefined;
  573200:                     if(r1) { _fun13803_ip = 20; continue _fun13803 }
  573201: case 14:
  573202:                     r3 = r2.subscription;
  573203: case 20:
  573204:                     r0 = r3 != r0;
  573205:                     if(!r0) { _fun13803_ip = 35; continue _fun13803 }
  573206: case 27:
  573207:                     r2 = 'free';
  573208:                     r0 = r3 !== r2;
  573209: case 35:
  573210:                     return r0;
  573211:                 }
  573212:             };
~~~

### Function: setCachedNamesEnabled
Occurrences: 1

#### Occurrence 1: line 573139

~~~text
  573131:                     if(!(r2 == r0)) { _fun13798_ip = 26; continue _fun13798 }
  573132: case 24:
  573133:                     r2 = false;
  573134: case 26:
  573135:                     return r2;
  573136:                 }
  573137:             };
  573138:             r6['getCachedNamesEnabled'] = r8;
  573139:             r8 = function(a0, a1) { // Original name: setCachedNamesEnabled
  573140:                 r2 = {'cachedNames': null};
  573141:                 r1 = a1;
  573142:                 r2[0] = r1;
  573143:                 r0 = undefined;
  573144:                 r1 = a0;
  573145:                 r1 = r1.bind(r0)(r2);
  573146:                 return r1;
  573147:             };
  573148:             r6['setCachedNamesEnabled'] = r8;
  573149:             r8 = function(a0) { // Original name: getWhatsNewVersion
  573150:                 _fun13800: for(var _fun13800_ip = 0; ; ) switch(_fun13800_ip) {
  573151: case 0:
  573152:                     r4 = a0;
  573153:                     r1 = null;
  573154:                     r2 = r4 == r1;
  573155:                     r3 = undefined;
  573156:                     if(r2) { _fun13800_ip = 20; continue _fun13800 }
  573157: case 14:
  573158:                     r3 = r4.whatsNewVersion;
  573159: case 20:
  573160:                     if(!(r3 == r1)) { _fun13800_ip = 26; continue _fun13800 }
  573161: case 24:
  573162:                     r3 = 0;
  573163: case 26:
  573164:                     return r3;
  573165:                 }
  573166:             };
  573167:             r6['getWhatsNewVersion'] = r8;
  573168:             r8 = function(a0, a1) { // Original name: setWhatsNewVersion
  573169:                 r2 = {'whatsNewVersion': null};
  573170:                 r1 = a1;
  573171:                 r2[0] = r1;
  573172:                 r0 = undefined;
  573173:                 r1 = a0;
  573174:                 r1 = r1.bind(r0)(r2);
  573175:                 return r1;
  573176:             };
  573177:             r6['setWhatsNewVersion'] = r8;
  573178:             r8 = function(a0) { // Original name: getSubscription
  573179:                 _fun13802: for(var _fun13802_ip = 0; ; ) switch(_fun13802_ip) {
  573180: case 0:
  573181:                     r2 = a0;
  573182:                     r0 = null;
  573183:                     r0 = r2 == r0;
  573184:                     r1 = undefined;
  573185:                     if(r0) { _fun13802_ip = 20; continue _fun13802 }
  573186: case 14:
  573187:                     r1 = r2.subscription;
  573188: case 20:
  573189:                     return r1;
  573190:                 }
  573191:             };
  573192:             r6['getSubscription'] = r8;
  573193:             r8 = function(a0) { // Original name: isPaidSubscriber
  573194:                 _fun13803: for(var _fun13803_ip = 0; ; ) switch(_fun13803_ip) {
  573195: case 0:
  573196:                     r2 = a0;
  573197:                     r0 = null;
  573198:                     r1 = r2 == r0;
  573199:                     r3 = undefined;
  573200:                     if(r1) { _fun13803_ip = 20; continue _fun13803 }
  573201: case 14:
  573202:                     r3 = r2.subscription;
  573203: case 20:
  573204:                     r0 = r3 != r0;
  573205:                     if(!r0) { _fun13803_ip = 35; continue _fun13803 }
  573206: case 27:
  573207:                     r2 = 'free';
  573208:                     r0 = r3 !== r2;
  573209: case 35:
  573210:                     return r0;
  573211:                 }
  573212:             };
  573213:             r6['isPaidSubscriber'] = r8;
  573214:             r8 = function(a0, a1) { // Original name: setSubscription, environment: r3
  573215:                 _fun13804: for(var _fun13804_ip = 0; ; ) switch(_fun13804_ip) {
  573216: case 0:
  573217:                     r3 = a0;
  573218:                     r2 = a1;
  573219:                     r1 = r3.subscription;
  573220:                     r0 = null;
  573221:                     if(!(r1 != r0)) { _fun13804_ip = 173; continue _fun13804 }
  573222: case 21:
  573223:                     if(!(r2 == r0)) { _fun13804_ip = 173; continue _fun13804 }
  573224: case 28:
  573225:                     r1 = _closure0_slot35;
  573226:                     r7 = r1.Alert;
  573227:                     r6 = r7.alert;
  573228:                     r10 = _closure0_slot36;
  573229:                     r5 = r10.i18n;
  573230:                     r4 = r5.t;
  573231:                     r1 = 'stateAlerts.feedback';
~~~

### Function: getEnableSmartName
Occurrences: 1

#### Occurrence 1: line 571176

~~~text
  571168:                 r1 = a1;
  571169:                 r2[0] = r1;
  571170:                 r0 = undefined;
  571171:                 r1 = a0;
  571172:                 r1 = r1.bind(r0)(r2);
  571173:                 return r1;
  571174:             };
  571175:             r6['setWorkflow'] = r11;
  571176:             r11 = function(a0) { // Original name: getEnableSmartName
  571177:                 _fun13711: for(var _fun13711_ip = 0; ; ) switch(_fun13711_ip) {
  571178: case 0:
  571179:                     r3 = a0;
  571180:                     r0 = null;
  571181:                     r1 = r3 == r0;
  571182:                     r2 = undefined;
  571183:                     if(r1) { _fun13711_ip = 20; continue _fun13711 }
  571184: case 14:
  571185:                     r2 = r3.enableSmartName;
  571186: case 20:
  571187:                     if(!(r2 == r0)) { _fun13711_ip = 26; continue _fun13711 }
  571188: case 24:
  571189:                     r2 = true;
  571190: case 26:
  571191:                     return r2;
  571192:                 }
  571193:             };
  571194:             r6['getEnableSmartName'] = r11;
  571195:             r11 = function(a0, a1) { // Original name: setEnableSmartName
  571196:                 r2 = {'enableSmartName': null};
  571197:                 r1 = a1;
  571198:                 r2[0] = r1;
  571199:                 r0 = undefined;
  571200:                 r1 = a0;
  571201:                 r1 = r1.bind(r0)(r2);
  571202:                 return r1;
  571203:             };
  571204:             r6['setEnableSmartName'] = r11;
  571205:             r11 = function(a0) { // Original name: getSmartNamePriority
  571206:                 _fun13713: for(var _fun13713_ip = 0; ; ) switch(_fun13713_ip) {
  571207: case 0:
  571208:                     r3 = a0;
  571209:                     r0 = null;
  571210:                     r1 = r3 == r0;
  571211:                     r2 = undefined;
  571212:                     if(r1) { _fun13713_ip = 20; continue _fun13713 }
  571213: case 14:
  571214:                     r2 = r3.smartNamePriority;
  571215: case 20:
  571216:                     if(!(r2 == r0)) { _fun13713_ip = 28; continue _fun13713 }
  571217: case 24:
  571218:                     r2 = 'default';
  571219: case 28:
  571220:                     return r2;
  571221:                 }
  571222:             };
  571223:             r6['getSmartNamePriority'] = r11;
  571224:             r11 = function(a0, a1) { // Original name: setSmartNamePriority
  571225:                 r2 = {'smartNamePriority': null};
  571226:                 r1 = a1;
  571227:                 r2[0] = r1;
  571228:                 r0 = undefined;
  571229:                 r1 = a0;
  571230:                 r1 = r1.bind(r0)(r2);
  571231:                 return r1;
  571232:             };
  571233:             r6['setSmartNamePriority'] = r11;
  571234:             r11 = function(a0) { // Original name: getRecordOnBoot
  571235:                 _fun13715: for(var _fun13715_ip = 0; ; ) switch(_fun13715_ip) {
  571236: case 0:
  571237:                     r3 = a0;
  571238:                     r0 = null;
  571239:                     r1 = r3 == r0;
  571240:                     r2 = undefined;
  571241:                     if(r1) { _fun13715_ip = 20; continue _fun13715 }
  571242: case 14:
  571243:                     r2 = r3.recordOnBoot;
  571244: case 20:
  571245:                     if(!(r2 == r0)) { _fun13715_ip = 26; continue _fun13715 }
  571246: case 24:
  571247:                     r2 = false;
  571248: case 26:
  571249:                     return r2;
  571250:                 }
  571251:             };
  571252:             r6['getRecordOnBoot'] = r11;
  571253:             r11 = function(a0, a1) { // Original name: setRecordOnBoot
  571254:                 r2 = {'recordOnBoot': null};
  571255:                 r1 = a1;
  571256:                 r2[0] = r1;
  571257:                 r0 = undefined;
  571258:                 r1 = a0;
  571259:                 r1 = r1.bind(r0)(r2);
  571260:                 return r1;
  571261:             };
  571262:             r6['setRecordOnBoot'] = r11;
  571263:             r11 = function(a0) { // Original name: getStorageLocation
  571264:                 _fun13717: for(var _fun13717_ip = 0; ; ) switch(_fun13717_ip) {
  571265: case 0:
  571266:                     r2 = a0;
  571267:                     r0 = null;
  571268:                     r0 = r2 == r0;
~~~

### Function: setEnableSmartName
Occurrences: 1

#### Occurrence 1: line 571195

~~~text
  571187:                     if(!(r2 == r0)) { _fun13711_ip = 26; continue _fun13711 }
  571188: case 24:
  571189:                     r2 = true;
  571190: case 26:
  571191:                     return r2;
  571192:                 }
  571193:             };
  571194:             r6['getEnableSmartName'] = r11;
  571195:             r11 = function(a0, a1) { // Original name: setEnableSmartName
  571196:                 r2 = {'enableSmartName': null};
  571197:                 r1 = a1;
  571198:                 r2[0] = r1;
  571199:                 r0 = undefined;
  571200:                 r1 = a0;
  571201:                 r1 = r1.bind(r0)(r2);
  571202:                 return r1;
  571203:             };
  571204:             r6['setEnableSmartName'] = r11;
  571205:             r11 = function(a0) { // Original name: getSmartNamePriority
  571206:                 _fun13713: for(var _fun13713_ip = 0; ; ) switch(_fun13713_ip) {
  571207: case 0:
  571208:                     r3 = a0;
  571209:                     r0 = null;
  571210:                     r1 = r3 == r0;
  571211:                     r2 = undefined;
  571212:                     if(r1) { _fun13713_ip = 20; continue _fun13713 }
  571213: case 14:
  571214:                     r2 = r3.smartNamePriority;
  571215: case 20:
  571216:                     if(!(r2 == r0)) { _fun13713_ip = 28; continue _fun13713 }
  571217: case 24:
  571218:                     r2 = 'default';
  571219: case 28:
  571220:                     return r2;
  571221:                 }
  571222:             };
  571223:             r6['getSmartNamePriority'] = r11;
  571224:             r11 = function(a0, a1) { // Original name: setSmartNamePriority
  571225:                 r2 = {'smartNamePriority': null};
  571226:                 r1 = a1;
  571227:                 r2[0] = r1;
  571228:                 r0 = undefined;
  571229:                 r1 = a0;
  571230:                 r1 = r1.bind(r0)(r2);
  571231:                 return r1;
  571232:             };
  571233:             r6['setSmartNamePriority'] = r11;
  571234:             r11 = function(a0) { // Original name: getRecordOnBoot
  571235:                 _fun13715: for(var _fun13715_ip = 0; ; ) switch(_fun13715_ip) {
  571236: case 0:
  571237:                     r3 = a0;
  571238:                     r0 = null;
  571239:                     r1 = r3 == r0;
  571240:                     r2 = undefined;
  571241:                     if(r1) { _fun13715_ip = 20; continue _fun13715 }
  571242: case 14:
  571243:                     r2 = r3.recordOnBoot;
  571244: case 20:
  571245:                     if(!(r2 == r0)) { _fun13715_ip = 26; continue _fun13715 }
  571246: case 24:
  571247:                     r2 = false;
  571248: case 26:
  571249:                     return r2;
  571250:                 }
  571251:             };
  571252:             r6['getRecordOnBoot'] = r11;
  571253:             r11 = function(a0, a1) { // Original name: setRecordOnBoot
  571254:                 r2 = {'recordOnBoot': null};
  571255:                 r1 = a1;
  571256:                 r2[0] = r1;
  571257:                 r0 = undefined;
  571258:                 r1 = a0;
  571259:                 r1 = r1.bind(r0)(r2);
  571260:                 return r1;
  571261:             };
  571262:             r6['setRecordOnBoot'] = r11;
  571263:             r11 = function(a0) { // Original name: getStorageLocation
  571264:                 _fun13717: for(var _fun13717_ip = 0; ; ) switch(_fun13717_ip) {
  571265: case 0:
  571266:                     r2 = a0;
  571267:                     r0 = null;
  571268:                     r0 = r2 == r0;
  571269:                     r1 = undefined;
  571270:                     if(r0) { _fun13717_ip = 20; continue _fun13717 }
  571271: case 14:
  571272:                     r1 = r2.storageLocation;
  571273: case 20:
  571274:                     return r1;
  571275:                 }
  571276:             };
  571277:             r6['getStorageLocation'] = r11;
  571278:             r11 = function(a0, a1) { // Original name: setStorageLocation
  571279:                 r2 = {'storageLocation': null};
  571280:                 r1 = a1;
  571281:                 r2[0] = r1;
  571282:                 r0 = undefined;
  571283:                 r1 = a0;
  571284:                 r1 = r1.bind(r0)(r2);
  571285:                 return r1;
  571286:             };
  571287:             r6['setStorageLocation'] = r11;
~~~

### Function: getSmartNamePriority
Occurrences: 1

#### Occurrence 1: line 571205

~~~text
  571197:                 r1 = a1;
  571198:                 r2[0] = r1;
  571199:                 r0 = undefined;
  571200:                 r1 = a0;
  571201:                 r1 = r1.bind(r0)(r2);
  571202:                 return r1;
  571203:             };
  571204:             r6['setEnableSmartName'] = r11;
  571205:             r11 = function(a0) { // Original name: getSmartNamePriority
  571206:                 _fun13713: for(var _fun13713_ip = 0; ; ) switch(_fun13713_ip) {
  571207: case 0:
  571208:                     r3 = a0;
  571209:                     r0 = null;
  571210:                     r1 = r3 == r0;
  571211:                     r2 = undefined;
  571212:                     if(r1) { _fun13713_ip = 20; continue _fun13713 }
  571213: case 14:
  571214:                     r2 = r3.smartNamePriority;
  571215: case 20:
  571216:                     if(!(r2 == r0)) { _fun13713_ip = 28; continue _fun13713 }
  571217: case 24:
  571218:                     r2 = 'default';
  571219: case 28:
  571220:                     return r2;
  571221:                 }
  571222:             };
  571223:             r6['getSmartNamePriority'] = r11;
  571224:             r11 = function(a0, a1) { // Original name: setSmartNamePriority
  571225:                 r2 = {'smartNamePriority': null};
  571226:                 r1 = a1;
  571227:                 r2[0] = r1;
  571228:                 r0 = undefined;
  571229:                 r1 = a0;
  571230:                 r1 = r1.bind(r0)(r2);
  571231:                 return r1;
  571232:             };
  571233:             r6['setSmartNamePriority'] = r11;
  571234:             r11 = function(a0) { // Original name: getRecordOnBoot
  571235:                 _fun13715: for(var _fun13715_ip = 0; ; ) switch(_fun13715_ip) {
  571236: case 0:
  571237:                     r3 = a0;
  571238:                     r0 = null;
  571239:                     r1 = r3 == r0;
  571240:                     r2 = undefined;
  571241:                     if(r1) { _fun13715_ip = 20; continue _fun13715 }
  571242: case 14:
  571243:                     r2 = r3.recordOnBoot;
  571244: case 20:
  571245:                     if(!(r2 == r0)) { _fun13715_ip = 26; continue _fun13715 }
  571246: case 24:
  571247:                     r2 = false;
  571248: case 26:
  571249:                     return r2;
  571250:                 }
  571251:             };
  571252:             r6['getRecordOnBoot'] = r11;
  571253:             r11 = function(a0, a1) { // Original name: setRecordOnBoot
  571254:                 r2 = {'recordOnBoot': null};
  571255:                 r1 = a1;
  571256:                 r2[0] = r1;
  571257:                 r0 = undefined;
  571258:                 r1 = a0;
  571259:                 r1 = r1.bind(r0)(r2);
  571260:                 return r1;
  571261:             };
  571262:             r6['setRecordOnBoot'] = r11;
  571263:             r11 = function(a0) { // Original name: getStorageLocation
  571264:                 _fun13717: for(var _fun13717_ip = 0; ; ) switch(_fun13717_ip) {
  571265: case 0:
  571266:                     r2 = a0;
  571267:                     r0 = null;
  571268:                     r0 = r2 == r0;
  571269:                     r1 = undefined;
  571270:                     if(r0) { _fun13717_ip = 20; continue _fun13717 }
  571271: case 14:
  571272:                     r1 = r2.storageLocation;
  571273: case 20:
  571274:                     return r1;
  571275:                 }
  571276:             };
  571277:             r6['getStorageLocation'] = r11;
  571278:             r11 = function(a0, a1) { // Original name: setStorageLocation
  571279:                 r2 = {'storageLocation': null};
  571280:                 r1 = a1;
  571281:                 r2[0] = r1;
  571282:                 r0 = undefined;
  571283:                 r1 = a0;
  571284:                 r1 = r1.bind(r0)(r2);
  571285:                 return r1;
  571286:             };
  571287:             r6['setStorageLocation'] = r11;
  571288:             r11 = function(a0) { // Original name: getCamera
  571289:                 _fun13719: for(var _fun13719_ip = 0; ; ) switch(_fun13719_ip) {
  571290: case 0:
  571291:                     r3 = a0;
  571292:                     r0 = null;
  571293:                     r1 = r3 == r0;
  571294:                     r2 = undefined;
  571295:                     if(r1) { _fun13719_ip = 20; continue _fun13719 }
  571296: case 14:
  571297:                     r2 = r3.camera;
~~~

### Function: setSmartNamePriority
Occurrences: 1

#### Occurrence 1: line 571224

~~~text
  571216:                     if(!(r2 == r0)) { _fun13713_ip = 28; continue _fun13713 }
  571217: case 24:
  571218:                     r2 = 'default';
  571219: case 28:
  571220:                     return r2;
  571221:                 }
  571222:             };
  571223:             r6['getSmartNamePriority'] = r11;
  571224:             r11 = function(a0, a1) { // Original name: setSmartNamePriority
  571225:                 r2 = {'smartNamePriority': null};
  571226:                 r1 = a1;
  571227:                 r2[0] = r1;
  571228:                 r0 = undefined;
  571229:                 r1 = a0;
  571230:                 r1 = r1.bind(r0)(r2);
  571231:                 return r1;
  571232:             };
  571233:             r6['setSmartNamePriority'] = r11;
  571234:             r11 = function(a0) { // Original name: getRecordOnBoot
  571235:                 _fun13715: for(var _fun13715_ip = 0; ; ) switch(_fun13715_ip) {
  571236: case 0:
  571237:                     r3 = a0;
  571238:                     r0 = null;
  571239:                     r1 = r3 == r0;
  571240:                     r2 = undefined;
  571241:                     if(r1) { _fun13715_ip = 20; continue _fun13715 }
  571242: case 14:
  571243:                     r2 = r3.recordOnBoot;
  571244: case 20:
  571245:                     if(!(r2 == r0)) { _fun13715_ip = 26; continue _fun13715 }
  571246: case 24:
  571247:                     r2 = false;
  571248: case 26:
  571249:                     return r2;
  571250:                 }
  571251:             };
  571252:             r6['getRecordOnBoot'] = r11;
  571253:             r11 = function(a0, a1) { // Original name: setRecordOnBoot
  571254:                 r2 = {'recordOnBoot': null};
  571255:                 r1 = a1;
  571256:                 r2[0] = r1;
  571257:                 r0 = undefined;
  571258:                 r1 = a0;
  571259:                 r1 = r1.bind(r0)(r2);
  571260:                 return r1;
  571261:             };
  571262:             r6['setRecordOnBoot'] = r11;
  571263:             r11 = function(a0) { // Original name: getStorageLocation
  571264:                 _fun13717: for(var _fun13717_ip = 0; ; ) switch(_fun13717_ip) {
  571265: case 0:
  571266:                     r2 = a0;
  571267:                     r0 = null;
  571268:                     r0 = r2 == r0;
  571269:                     r1 = undefined;
  571270:                     if(r0) { _fun13717_ip = 20; continue _fun13717 }
  571271: case 14:
  571272:                     r1 = r2.storageLocation;
  571273: case 20:
  571274:                     return r1;
  571275:                 }
  571276:             };
  571277:             r6['getStorageLocation'] = r11;
  571278:             r11 = function(a0, a1) { // Original name: setStorageLocation
  571279:                 r2 = {'storageLocation': null};
  571280:                 r1 = a1;
  571281:                 r2[0] = r1;
  571282:                 r0 = undefined;
  571283:                 r1 = a0;
  571284:                 r1 = r1.bind(r0)(r2);
  571285:                 return r1;
  571286:             };
  571287:             r6['setStorageLocation'] = r11;
  571288:             r11 = function(a0) { // Original name: getCamera
  571289:                 _fun13719: for(var _fun13719_ip = 0; ; ) switch(_fun13719_ip) {
  571290: case 0:
  571291:                     r3 = a0;
  571292:                     r0 = null;
  571293:                     r1 = r3 == r0;
  571294:                     r2 = undefined;
  571295:                     if(r1) { _fun13719_ip = 20; continue _fun13719 }
  571296: case 14:
  571297:                     r2 = r3.camera;
  571298: case 20:
  571299:                     if(!(r2 == r0)) { _fun13719_ip = 28; continue _fun13719 }
  571300: case 24:
  571301:                     r2 = 'Rear';
  571302: case 28:
  571303:                     return r2;
  571304:                 }
  571305:             };
  571306:             r6['getCamera'] = r11;
  571307:             r11 = function(a0) { // Original name: getCameraType
  571308:                 _fun13720: for(var _fun13720_ip = 0; ; ) switch(_fun13720_ip) {
  571309: case 0:
  571310:                     r2 = a0;
  571311:                     r0 = null;
  571312:                     r1 = r2 == r0;
  571313:                     r3 = undefined;
  571314:                     if(r1) { _fun13720_ip = 20; continue _fun13720 }
  571315: case 14:
  571316:                     r3 = r2.camera;
~~~

### Function: getFileName
Occurrences: 1

#### Occurrence 1: line 569238

~~~text
  569230:                     if(!(r2 == r0)) { _fun13813_ip = 28; continue _fun13813 }
  569231: case 24:
  569232:                     r2 = '.zip';
  569233: case 28:
  569234:                     return r2;
  569235:                 }
  569236:             };
  569237:             var _closure0_slot66 = r7;
  569238:             r4 = function(a0) { // Original name: getFileName
  569239:                 _fun13815: for(var _fun13815_ip = 0; ; ) switch(_fun13815_ip) {
  569240: case 0:
  569241:                     r3 = a0;
  569242:                     r0 = null;
  569243:                     r1 = r3 == r0;
  569244:                     r2 = undefined;
  569245:                     if(r1) { _fun13815_ip = 20; continue _fun13815 }
  569246: case 14:
  569247:                     r2 = r3.fileName;
  569248: case 20:
  569249:                     if(!(r2 == r0)) { _fun13815_ip = 28; continue _fun13815 }
  569250: case 24:
  569251:                     r2 = 'RECORDING_NAME-DATETIME_UTC_FORMATTED';
  569252: case 28:
  569253:                     return r2;
  569254:                 }
  569255:             };
  569256:             var _closure0_slot67 = r4;
  569257:             r9 = global;
  569258:             r16 = r9.Object;
  569259:             r15 = r16.defineProperty;
  569260:             r14 = '__esModule';
  569261:             r13 = {'value': true};
  569262:             r13 = r15.bind(r16)(r6, r14, r13);
  569263:             r16 = r9.Object;
  569264:             r15 = r16.defineProperty;
  569265:             r14 = {'enumerable': true, 'get': null};
  569266:             r13 = function() { // Original name: get, environment: r3
  569267:                 r0 = _closure0_slot41;
  569268:                 r0 = r0.getSensorEnabled;
  569269:                 return r0;
  569270:             };
  569271:             r14[1] = r13;
  569272:             r13 = 'getSensorEnabled';
  569273:             r13 = r15.bind(r16)(r6, r13, r14);
  569274:             r16 = r9.Object;
  569275:             r15 = r16.defineProperty;
  569276:             r14 = {'enumerable': true, 'get': null};
  569277:             r13 = function() { // Original name: get, environment: r3
  569278:                 r0 = _closure0_slot41;
  569279:                 r0 = r0.getSensorSpeed;
  569280:                 return r0;
  569281:             };
  569282:             r14[1] = r13;
  569283:             r13 = 'getSensorSpeed';
  569284:             r13 = r15.bind(r16)(r6, r13, r14);
  569285:             r16 = r9.Object;
  569286:             r15 = r16.defineProperty;
  569287:             r14 = {'enumerable': true, 'get': null};
  569288:             r13 = function() { // Original name: get, environment: r3
  569289:                 r0 = _closure0_slot41;
  569290:                 r0 = r0.getUncalibrated;
  569291:                 return r0;
  569292:             };
  569293:             r14[1] = r13;
  569294:             r13 = 'getUncalibrated';
  569295:             r13 = r15.bind(r16)(r6, r13, r14);
  569296:             r16 = r9.Object;
  569297:             r15 = r16.defineProperty;
  569298:             r14 = {'enumerable': true, 'get': null};
  569299:             r13 = function() { // Original name: get, environment: r3
  569300:                 r0 = _closure0_slot41;
  569301:                 r0 = r0.getStandardise;
  569302:                 return r0;
  569303:             };
  569304:             r14[1] = r13;
  569305:             r13 = 'getStandardise';
  569306:             r13 = r15.bind(r16)(r6, r13, r14);
  569307:             r16 = r9.Object;
  569308:             r15 = r16.defineProperty;
  569309:             r14 = {'enumerable': true, 'get': null};
  569310:             r13 = function() { // Original name: get, environment: r3
  569311:                 r0 = _closure0_slot41;
  569312:                 r0 = r0.getCoordinatesCloaking;
  569313:                 return r0;
  569314:             };
  569315:             r14[1] = r13;
  569316:             r13 = 'getCoordinatesCloaking';
  569317:             r13 = r15.bind(r16)(r6, r13, r14);
  569318:             r16 = r9.Object;
  569319:             r15 = r16.defineProperty;
  569320:             r14 = {'enumerable': true, 'get': null};
  569321:             r13 = function() { // Original name: get, environment: r3
  569322:                 r0 = _closure0_slot41;
  569323:                 r0 = r0.recordsUncalibrated;
  569324:                 return r0;
  569325:             };
  569326:             r14[1] = r13;
  569327:             r13 = 'recordsUncalibrated';
  569328:             r13 = r15.bind(r16)(r6, r13, r14);
  569329:             r16 = r9.Object;
  569330:             r15 = r16.defineProperty;
~~~

### Function: setFileFormat
Occurrences: 1

#### Occurrence 1: line 573431

~~~text
  573423:                 r3 = r0;
  573424:                 r1 = copyDataProperties(r4, r3);
  573425:                 r1 = a1;
  573426:                 r0['customerId'] = r1;
  573427:                 return r0;
  573428:             };
  573429:             r6['setCustomerId'] = r8;
  573430:             r6['getFileFormat'] = r7;
  573431:             r7 = function(a0, a1) { // Original name: setFileFormat
  573432:                 r0 = {};
  573433:                 r2 = a0;
  573434:                 r3 = r0;
  573435:                 r1 = copyDataProperties(r4, r3);
  573436:                 r1 = a1;
  573437:                 r0['fileFormat'] = r1;
  573438:                 return r0;
  573439:             };
  573440:             r6['setFileFormat'] = r7;
  573441:             r6['getFileName'] = r4;
  573442:             r4 = function(a0, a1) { // Original name: setFileName
  573443:                 r0 = {};
  573444:                 r2 = a0;
  573445:                 r3 = r0;
  573446:                 r1 = copyDataProperties(r4, r3);
  573447:                 r1 = a1;
  573448:                 r0['fileName'] = r1;
  573449:                 return r0;
  573450:             };
  573451:             r6['setFileName'] = r4;
  573452:             r4 = function(a0) { // Original name: getResampling
  573453:                 _fun13817: for(var _fun13817_ip = 0; ; ) switch(_fun13817_ip) {
  573454: case 0:
  573455:                     r3 = a0;
  573456:                     r0 = null;
  573457:                     r1 = r3 == r0;
  573458:                     r2 = undefined;
  573459:                     if(r1) { _fun13817_ip = 20; continue _fun13817 }
  573460: case 14:
  573461:                     r2 = r3.resampling;
  573462: case 20:
  573463:                     if(!(r2 == r0)) { _fun13817_ip = 28; continue _fun13817 }
  573464: case 24:
  573465:                     r2 = '1s';
  573466: case 28:
  573467:                     return r2;
  573468:                 }
  573469:             };
  573470:             r6['getResampling'] = r4;
  573471:             r4 = function(a0) { // Original name: getNumericDownsampling
  573472:                 _fun13818: for(var _fun13818_ip = 0; ; ) switch(_fun13818_ip) {
  573473: case 0:
  573474:                     r3 = a0;
  573475:                     r0 = null;
  573476:                     r1 = r3 == r0;
  573477:                     r2 = undefined;
  573478:                     if(r1) { _fun13818_ip = 20; continue _fun13818 }
  573479: case 14:
  573480:                     r2 = r3.numericDownsampling;
  573481: case 20:
  573482:                     if(!(r2 == r0)) { _fun13818_ip = 28; continue _fun13818 }
  573483: case 24:
  573484:                     r2 = 'avg';
  573485: case 28:
  573486:                     return r2;
  573487:                 }
  573488:             };
  573489:             r6['getNumericDownsampling'] = r4;
  573490:             r4 = function(a0) { // Original name: getNumericDownsamplingAbs
  573491:                 _fun13819: for(var _fun13819_ip = 0; ; ) switch(_fun13819_ip) {
  573492: case 0:
  573493:                     r3 = a0;
  573494:                     r0 = null;
  573495:                     r1 = r3 == r0;
  573496:                     r2 = undefined;
  573497:                     if(r1) { _fun13819_ip = 20; continue _fun13819 }
  573498: case 14:
  573499:                     r2 = r3.numericDownsamplingAbs;
  573500: case 20:
  573501:                     if(!(r2 == r0)) { _fun13819_ip = 28; continue _fun13819 }
  573502: case 24:
  573503:                     r2 = 'no';
  573504: case 28:
  573505:                     return r2;
  573506:                 }
  573507:             };
  573508:             r6['getNumericDownsamplingAbs'] = r4;
  573509:             r4 = function(a0) { // Original name: getCategoricalDownsampling
  573510:                 _fun13820: for(var _fun13820_ip = 0; ; ) switch(_fun13820_ip) {
  573511: case 0:
  573512:                     r3 = a0;
  573513:                     r0 = null;
  573514:                     r1 = r3 == r0;
  573515:                     r2 = undefined;
  573516:                     if(r1) { _fun13820_ip = 20; continue _fun13820 }
  573517: case 14:
  573518:                     r2 = r3.categoricalDownsampling;
  573519: case 20:
  573520:                     if(!(r2 == r0)) { _fun13820_ip = 28; continue _fun13820 }
  573521: case 24:
  573522:                     r2 = 'mode';
  573523: case 28:
~~~

### Function: setFileName
Occurrences: 1

#### Occurrence 1: line 573442

~~~text
  573434:                 r3 = r0;
  573435:                 r1 = copyDataProperties(r4, r3);
  573436:                 r1 = a1;
  573437:                 r0['fileFormat'] = r1;
  573438:                 return r0;
  573439:             };
  573440:             r6['setFileFormat'] = r7;
  573441:             r6['getFileName'] = r4;
  573442:             r4 = function(a0, a1) { // Original name: setFileName
  573443:                 r0 = {};
  573444:                 r2 = a0;
  573445:                 r3 = r0;
  573446:                 r1 = copyDataProperties(r4, r3);
  573447:                 r1 = a1;
  573448:                 r0['fileName'] = r1;
  573449:                 return r0;
  573450:             };
  573451:             r6['setFileName'] = r4;
  573452:             r4 = function(a0) { // Original name: getResampling
  573453:                 _fun13817: for(var _fun13817_ip = 0; ; ) switch(_fun13817_ip) {
  573454: case 0:
  573455:                     r3 = a0;
  573456:                     r0 = null;
  573457:                     r1 = r3 == r0;
  573458:                     r2 = undefined;
  573459:                     if(r1) { _fun13817_ip = 20; continue _fun13817 }
  573460: case 14:
  573461:                     r2 = r3.resampling;
  573462: case 20:
  573463:                     if(!(r2 == r0)) { _fun13817_ip = 28; continue _fun13817 }
  573464: case 24:
  573465:                     r2 = '1s';
  573466: case 28:
  573467:                     return r2;
  573468:                 }
  573469:             };
  573470:             r6['getResampling'] = r4;
  573471:             r4 = function(a0) { // Original name: getNumericDownsampling
  573472:                 _fun13818: for(var _fun13818_ip = 0; ; ) switch(_fun13818_ip) {
  573473: case 0:
  573474:                     r3 = a0;
  573475:                     r0 = null;
  573476:                     r1 = r3 == r0;
  573477:                     r2 = undefined;
  573478:                     if(r1) { _fun13818_ip = 20; continue _fun13818 }
  573479: case 14:
  573480:                     r2 = r3.numericDownsampling;
  573481: case 20:
  573482:                     if(!(r2 == r0)) { _fun13818_ip = 28; continue _fun13818 }
  573483: case 24:
  573484:                     r2 = 'avg';
  573485: case 28:
  573486:                     return r2;
  573487:                 }
  573488:             };
  573489:             r6['getNumericDownsampling'] = r4;
  573490:             r4 = function(a0) { // Original name: getNumericDownsamplingAbs
  573491:                 _fun13819: for(var _fun13819_ip = 0; ; ) switch(_fun13819_ip) {
  573492: case 0:
  573493:                     r3 = a0;
  573494:                     r0 = null;
  573495:                     r1 = r3 == r0;
  573496:                     r2 = undefined;
  573497:                     if(r1) { _fun13819_ip = 20; continue _fun13819 }
  573498: case 14:
  573499:                     r2 = r3.numericDownsamplingAbs;
  573500: case 20:
  573501:                     if(!(r2 == r0)) { _fun13819_ip = 28; continue _fun13819 }
  573502: case 24:
  573503:                     r2 = 'no';
  573504: case 28:
  573505:                     return r2;
  573506:                 }
  573507:             };
  573508:             r6['getNumericDownsamplingAbs'] = r4;
  573509:             r4 = function(a0) { // Original name: getCategoricalDownsampling
  573510:                 _fun13820: for(var _fun13820_ip = 0; ; ) switch(_fun13820_ip) {
  573511: case 0:
  573512:                     r3 = a0;
  573513:                     r0 = null;
  573514:                     r1 = r3 == r0;
  573515:                     r2 = undefined;
  573516:                     if(r1) { _fun13820_ip = 20; continue _fun13820 }
  573517: case 14:
  573518:                     r2 = r3.categoricalDownsampling;
  573519: case 20:
  573520:                     if(!(r2 == r0)) { _fun13820_ip = 28; continue _fun13820 }
  573521: case 24:
  573522:                     r2 = 'mode';
  573523: case 28:
  573524:                     return r2;
  573525:                 }
  573526:             };
  573527:             r6['getCategoricalDownsampling'] = r4;
  573528:             r4 = function(a0) { // Original name: getUpsampling
  573529:                 _fun13821: for(var _fun13821_ip = 0; ; ) switch(_fun13821_ip) {
  573530: case 0:
  573531:                     r3 = a0;
  573532:                     r0 = null;
  573533:                     r1 = r3 == r0;
  573534:                     r2 = undefined;
~~~

### Function: getFormatOptions
Occurrences: 1

#### Occurrence 1: line 1065603

~~~text
 1065595:             r5 = r4.bind(r0)(r5);
 1065596:             var _closure0_slot28 = r5;
 1065597:             r5 = r3[r29];
 1065598:             r5 = r4.bind(r0)(r5);
 1065599:             var _closure0_slot29 = r5;
 1065600:             r3 = r3[r30];
 1065601:             r3 = r4.bind(r0)(r3);
 1065602:             var _closure0_slot30 = r3;
 1065603:             r3 = function() { // Original name: getFormatOptions, environment: r2
 1065604:                 r1 = {'title': 'CSV in Zip File', 'description': null, 'proOnly': false, 'id': '.zip'};
 1065605:                 r2 = _closure0_slot28;
 1065606:                 r4 = r2.i18n;
 1065607:                 r3 = r4.t;
 1065608:                 r0 = 'exportFormats.csvZip.description';
 1065609:                 r0 = r3.bind(r4)(r0);
 1065610:                 r1[1] = r0;
 1065611:                 r0 = new Array(6);
 1065612:                 r0[0] = r1;
 1065613:                 r1 = {'title': 'JSON', 'description': null, 'proOnly': false, 'id': '.json'};
 1065614:                 r5 = r2.i18n;
 1065615:                 r4 = r5.t;
 1065616:                 r3 = 'exportFormats.json.description';
 1065617:                 r3 = r4.bind(r5)(r3);
 1065618:                 r1[1] = r3;
 1065619:                 r0[1] = r1;
 1065620:                 r1 = {'title': 'Combined CSV', 'description': null, 'proOnly': true, 'id': '.csv'};
 1065621:                 r5 = r2.i18n;
 1065622:                 r4 = r5.t;
 1065623:                 r3 = 'exportFormats.combinedCsv.description';
 1065624:                 r3 = r4.bind(r5)(r3);
 1065625:                 r1[1] = r3;
 1065626:                 r0[2] = r1;
 1065627:                 r1 = {'title': 'Excel Sheets', 'description': null, 'proOnly': true, 'id': '.xlsx'};
 1065628:                 r5 = r2.i18n;
 1065629:                 r4 = r5.t;
 1065630:                 r3 = 'exportFormats.excelSheets.description';
 1065631:                 r3 = r4.bind(r5)(r3);
 1065632:                 r1[1] = r3;
 1065633:                 r0[3] = r1;
 1065634:                 r1 = {'title': 'KML', 'description': null, 'proOnly': true, 'id': '.kml'};
 1065635:                 r5 = r2.i18n;
 1065636:                 r4 = r5.t;
 1065637:                 r3 = 'exportFormats.kml.description';
 1065638:                 r3 = r4.bind(r5)(r3);
 1065639:                 r1[1] = r3;
 1065640:                 r0[4] = r1;
 1065641:                 r1 = {'title': 'SQLite', 'description': null, 'proOnly': true, 'id': '.sqlite'};
 1065642:                 r4 = r2.i18n;
 1065643:                 r3 = r4.t;
 1065644:                 r2 = 'exportFormats.sqlite.description';
 1065645:                 r2 = r3.bind(r4)(r2);
 1065646:                 r1[1] = r2;
 1065647:                 r0[5] = r1;
 1065648:                 return r0;
 1065649:             };
 1065650:             var _closure0_slot31 = r3;
 1065651:             r4 = {'sequence': null, 'id': 'RECORDING_NAME-DATETIME_LOCAL_FORMATTED'};
 1065652:             r3 = ['RECORDING_NAME', 'DATETIME_LOCAL_FORMATTED'];
 1065653:             r4[0] = r3;
 1065654:             r3 = new Array(18);
 1065655:             r3[0] = r4;
 1065656:             r4 = {'sequence': null, 'id': 'RECORDING_NAME-DATETIME_UTC_FORMATTED'};
 1065657:             r5 = ['RECORDING_NAME', 'DATETIME_UTC_FORMATTED'];
 1065658:             r4[0] = r5;
 1065659:             r3[1] = r4;
 1065660:             r4 = {'sequence': null, 'id': 'RECORDING_NAME-DATETIME_UTC_FORMATTED-DEVICE_ID-PLATFORM'};
 1065661:             r5 = ['RECORDING_NAME', 'DATETIME_UTC_FORMATTED', 'DEVICE_ID'];
 1065662:             r4[0] = r5;
 1065663:             r3[2] = r4;
 1065664:             r4 = {'sequence': null, 'id': 'RECORDING_NAME-DATETIME_UTC_FORMATTED-PLATFORM'};
 1065665:             r5 = ['RECORDING_NAME', 'DATETIME_UTC_FORMATTED', 'PLATFORM'];
 1065666:             r4[0] = r5;
 1065667:             r3[3] = r4;
 1065668:             r4 = {'sequence': null, 'id': 'RECORDING_NAME-DATETIME_UTC_EPOCH'};
 1065669:             r5 = ['RECORDING_NAME', 'DATETIME_UTC_EPOCH'];
 1065670:             r4[0] = r5;
 1065671:             r3[4] = r4;
 1065672:             r4 = {'sequence': null, 'id': 'DATETIME_LOCAL_FORMATTED-RECORDING_NAME'};
 1065673:             r5 = ['DATETIME_LOCAL_FORMATTED', 'RECORDING_NAME'];
 1065674:             r4[0] = r5;
 1065675:             r3[5] = r4;
 1065676:             r4 = {'sequence': null, 'id': 'DATETIME_UTC_FORMATTED-RECORDING_NAME'};
 1065677:             r5 = ['DATETIME_UTC_FORMATTED', 'RECORDING_NAME'];
 1065678:             r4[0] = r5;
 1065679:             r3[6] = r4;
 1065680:             r4 = {'sequence': null, 'id': 'DATETIME_UTC_FORMATTED-RECORDING_NAME-DEVICE_ID'};
 1065681:             r5 = ['DATETIME_UTC_FORMATTED', 'RECORDING_NAME', 'DEVICE_ID'];
 1065682:             r4[0] = r5;
 1065683:             r3[7] = r4;
 1065684:             r4 = {'sequence': null, 'id': 'DATETIME_UTC_FORMATTED-RECORDING_NAME-PLATFORM'};
 1065685:             r5 = ['DATETIME_UTC_FORMATTED', 'RECORDING_NAME', 'PLATFORM'];
 1065686:             r4[0] = r5;
 1065687:             r3[8] = r4;
 1065688:             r4 = {'sequence': null, 'id': 'DATETIME_UTC_EPOCH-RECORDING_NAME'};
 1065689:             r5 = ['DATETIME_UTC_EPOCH', 'RECORDING_NAME'];
 1065690:             r4[0] = r5;
 1065691:             r3[9] = r4;
 1065692:             r4 = {'sequence': null, 'id': 'RECORDING_NAME'};
 1065693:             r5 = ['RECORDING_NAME'];
 1065694:             r4[0] = r5;
 1065695:             r3[10] = r4;
 1065696:             r4 = {'sequence': null, 'id': 'RECORDING_NAME-DEVICE_ID'};
 1065697:             r5 = ['RECORDING_NAME', 'DEVICE_ID'];
 1065698:             r4[0] = r5;
 1065699:             r3[11] = r4;
 1065700:             r4 = {'sequence': null, 'id': 'DEVICE_ID-RECORDING_NAME'};
 1065701:             r5 = ['DEVICE_ID', 'RECORDING_NAME'];
 1065702:             r4[0] = r5;
 1065703:             r3[12] = r4;
 1065704:             r4 = {'sequence': null, 'id': 'DATETIME_LOCAL_FORMATTED'};
 1065705:             r5 = ['DATETIME_LOCAL_FORMATTED'];
 1065706:             r4[0] = r5;
 1065707:             r3[13] = r4;
 1065708:             r4 = {'sequence': null, 'id': 'DATETIME_UTC_FORMATTED'};
 1065709:             r5 = ['DATETIME_UTC_FORMATTED'];
 1065710:             r4[0] = r5;
 1065711:             r3[14] = r4;
 1065712:             r4 = {'sequence': null, 'id': 'DATETIME_UTC_EPOCH'};
 1065713:             r5 = ['DATETIME_UTC_EPOCH'];
 1065714:             r4[0] = r5;
 1065715:             r3[15] = r4;
 1065716:             r4 = {'sequence': null, 'id': 'DATETIME_UTC_FORMATTED-AGGREGATION_OPTION'};
 1065717:             r5 = ['DATETIME_UTC_FORMATTED', 'AGGREGATION_OPTION'];
 1065718:             r4[0] = r5;
 1065719:             r3[16] = r4;
 1065720:             r4 = {'sequence': null, 'id': 'RECORDING_NAME-AGGREGATION_OPTION'};
 1065721:             r5 = ['RECORDING_NAME', 'AGGREGATION_OPTION'];
 1065722:             r4[0] = r5;
 1065723:             r3[17] = r4;
 1065724:             var _closure0_slot32 = r3;
 1065725:             r1 = r1.default;
 1065726:             r1 = r1.fs;
 1065727:             r1 = r1.dirs;
 1065728:             r1 = r1.DocumentDir;
 1065729:             var _closure0_slot33 = r1;
 1065730:             r1 = {};
 1065731:             var _closure0_slot45 = r1;
 1065732:             return r0;
 1065733:         }
 1065734:     };
 1065735:     r3 = r8.bind(r2)(r3, r7, r6);
 1065736:     r8 = r0.__d;
 1065737:     r7 = 2460;
 1065738:     r6 = [295, 2461, 2462];
 1065739:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
 1065740:         _fun2467: for(var _fun2467_ip = 0; ; ) switch(_fun2467_ip) {
 1065741: case 0:
 1065742:             r4 = a1;
 1065743:             r9 = a5;
 1065744:             var _closure0_slot0 = r9;
 1065745:             r1 = a6;
 1065746:             r5 = global;
 1065747:             r8 = r5.Object;
 1065748:             r7 = r8.defineProperty;
 1065749:             r6 = '__esModule';
 1065750:             r3 = {'value': true};
 1065751:             r3 = r7.bind(r8)(r9, r6, r3);
 1065752:             r8 = r5.Object;
 1065753:             r7 = r8.defineProperty;
 1065754:             r6 = {'enumerable': true, 'get': null};
 1065755:             r3 = function() { // Original name: get, environment: r2
 1065756:                 r0 = _closure0_slot2;
 1065757:                 r0 = r0.Storage;
 1065758:                 return r0;
 1065759:             };
 1065760:             r6[1] = r3;
 1065761:             r3 = 'Storage';
 1065762:             r3 = r7.bind(r8)(r9, r3, r6);
 1065763:             r8 = r5.Object;
 1065764:             r7 = r8.defineProperty;
 1065765:             r6 = {'enumerable': true, 'get': null};
 1065766:             r3 = function() { // Original name: get, environment: r2
 1065767:                 r0 = _closure0_slot3;
 1065768:                 return r0;
 1065769:             };
 1065770:             r6[1] = r3;
 1065771:             r3 = 'IOS_DOCUMENT_PATH';
 1065772:             r3 = r7.bind(r8)(r9, r3, r6);
 1065773:             r8 = r5.Object;
 1065774:             r7 = r8.defineProperty;
 1065775:             r6 = {'enumerable': true, 'get': null};
 1065776:             r3 = function() { // Original name: get, environment: r2
 1065777:                 r0 = _closure0_slot4;
 1065778:                 return r0;
 1065779:             };
 1065780:             r6[1] = r3;
 1065781:             r3 = 'IOS_LIBRARY_PATH';
 1065782:             r3 = r7.bind(r8)(r9, r3, r6);
 1065783:             r8 = r5.Object;
 1065784:             r7 = r8.defineProperty;
 1065785:             r6 = {'enumerable': true, 'get': null};
 1065786:             r3 = function() { // Original name: get, environment: r2
 1065787:                 r0 = _closure0_slot5;
 1065788:                 return r0;
 1065789:             };
 1065790:             r6[1] = r3;
 1065791:             r3 = 'ANDROID_DATABASE_PATH';
 1065792:             r3 = r7.bind(r8)(r9, r3, r6);
 1065793:             r8 = r5.Object;
 1065794:             r7 = r8.defineProperty;
 1065795:             r6 = {'enumerable': true, 'get': null};
 1065796:             r3 = function() { // Original name: get, environment: r2
 1065797:                 r0 = _closure0_slot6;
 1065798:                 return r0;
 1065799:             };
 1065800:             r6[1] = r3;
 1065801:             r3 = 'ANDROID_FILES_PATH';
 1065802:             r3 = r7.bind(r8)(r9, r3, r6);
 1065803:             r8 = r5.Object;
 1065804:             r7 = r8.defineProperty;
 1065805:             r6 = {'enumerable': true, 'get': null};
 1065806:             r3 = function() { // Original name: get, environment: r2
 1065807:                 r0 = _closure0_slot7;
 1065808:                 return r0;
 1065809:             };
 1065810:             r6[1] = r3;
 1065811:             r3 = 'ANDROID_EXTERNAL_FILES_PATH';
 1065812:             r3 = r7.bind(r8)(r9, r3, r6);
 1065813:             r3 = r1[r0];
 1065814:             r0 = undefined;
 1065815:             r3 = r4.bind(r0)(r3);
 1065816:             r6 = r1[r1];
 1065817:             r7 = r4.bind(r0)(r6);
 1065818:             var _closure0_slot1 = r7;
 1065819:             r6 = r5.Object;
 1065820:             r5 = r6.keys;
 1065821:             r7 = r5.bind(r6)(r7);
 1065822:             r6 = r7.forEach;
 1065823:             r5 = function(a0) { // Environment: r2
~~~

### Function: makePath
Occurrences: 1

#### Occurrence 1: line 1059249

~~~text
 1059241:                     r7[1] = r10;
 1059242:                     r7 = r9.bind(r2)(r8, r7);
 1059243:                     r4[3] = r7;
 1059244:                     r4 = r6.bind(r2)(r5, r4);
 1059245:                     return r4;
 1059246:                 }
 1059247:             };
 1059248:             var _closure0_slot34 = r11;
 1059249:             r1 = function(a0, a1, a2, a3, a4, a5) { // Original name: makePath, environment: r2
 1059250:                 _fun18345: for(var _fun18345_ip = 0; ; ) switch(_fun18345_ip) {
 1059251: case 0:
 1059252:                     r6 = a3;
 1059253:                     r3 = _closure0_slot33;
 1059254:                     r2 = '/';
 1059255:                     r3 = r3 + r2;
 1059256:                     r4 = a0;
 1059257:                     var _closure1_slot0 = r4;
 1059258:                     r4 = a1;
 1059259:                     var _closure1_slot1 = r4;
 1059260:                     r4 = a2;
 1059261:                     var _closure1_slot2 = r4;
 1059262:                     r4 = a4;
 1059263:                     var _closure1_slot3 = r4;
 1059264:                     r4 = a5;
 1059265:                     var _closure1_slot4 = r4;
 1059266:                     r4 = r6.map;
 1059267:                     r2 = function(a0) { // Environment: r2
 1059268:                         _fun28235: for(var _fun28235_ip = 0; ; ) switch(_fun28235_ip) {
 1059269: case 0:
 1059270:                             r5 = a0;
 1059271:                             r6 = _closure1_slot1;
 1059272:                             r1 = global;
 1059273:                             r3 = r1.Date;
 1059274:                             r10 = _closure1_slot2;
 1059275:                             r4 = Object.create(r3.prototype);
 1059276:                             r11 = r4;
 1059277:                             r3 = new r12[r3](r11, r10);
 1059278:                             r1 = _closure1_slot0;
 1059279:                             r7 = _closure1_slot3;
 1059280:                             r2 = _closure1_slot4;
 1059281:                             r8 = 'RECORDING_NAME';
 1059282:                             if(!(r5 !== r8)) { _fun28235_ip = 386; continue _fun28235 }
 1059283: case 56:
 1059284:                             r3 = r3 instanceof Object ? r3 : r4;
 1059285:                             r4 = 'DATETIME_LOCAL_FORMATTED';
 1059286:                             if(!(r5 !== r4)) { _fun28235_ip = 256; continue _fun28235 }
 1059287: case 71:
 1059288:                             r4 = 'DATETIME_UTC_FORMATTED';
 1059289:                             if(!(r5 !== r4)) { _fun28235_ip = 423; continue _fun28235 }
 1059290: case 82:
 1059291:                             r4 = 'DATETIME_UTC_EPOCH';
 1059292:                             if(!(r5 !== r4)) { _fun28235_ip = 241; continue _fun28235 }
 1059293: case 93:
 1059294:                             r1 = 'android';
 1059295:                             r4 = 'PLATFORM';
 1059296:                             if(!(r5 !== r4)) { _fun28235_ip = 423; continue _fun28235 }
 1059297: case 108:
 1059298:                             r4 = 'DEVICE_ID';
 1059299:                             if(!(r5 !== r4)) { _fun28235_ip = 207; continue _fun28235 }
 1059300: case 116:
 1059301:                             r1 = undefined;
 1059302:                             r4 = 'AGGREGATION_OPTION';
 1059303:                             if(!(r5 === r4)) { _fun28235_ip = 423; continue _fun28235 }
 1059304: case 129:
 1059305:                             r4 = r2.resamplingInterval;
 1059306:                             r8 = '-';
 1059307:                             r5 = r4 + r8;
 1059308:                             r4 = r2.numericalGrouping;
 1059309:                             r4 = r5 + r4;
 1059310:                             r5 = r2.categoricalGrouping;
 1059311:                             r4 = r4 + r8;
 1059312:                             r4 = r4 + r5;
 1059313:                             r5 = r2.upsampling;
 1059314:                             r4 = r4 + r8;
 1059315:                             r4 = r4 + r5;
 1059316:                             r5 = r2.groupingAbsolute;
 1059317:                             r2 = '';
 1059318:                             if(!r5) { _fun28235_ip = 198; continue _fun28235 }
 1059319: case 194:
 1059320:                             r2 = '-abs';
 1059321: case 198:
 1059322:                             r1 = r4 + r2;
 1059323:                             _fun28235_ip = 423; continue _fun28235;
 1059324: case 207:
 1059325:                             r5 = r7.replace;
 1059326:                             r4 = '';
 1059327:                             r2 = /-/g;
 1059328:                             r1 = r5.bind(r7)(r2, r4);
 1059329:                             _fun28235_ip = 423; continue _fun28235;
 1059330: case 241:
 1059331:                             r2 = r3.getTime;
 1059332:                             r1 = r2.bind(r3)();
 1059333:                             _fun28235_ip = 423; continue _fun28235;
 1059334: case 256:
 1059335:                             r2 = r3.toLocaleDateString;
 1059336:                             r5 = r2.bind(r3)();
 1059337:                             r4 = r5.split;
 1059338:                             r2 = '/';
 1059339:                             r4 = r4.bind(r5)(r2);
 1059340:                             r2 = r4[r2];
 1059341:                             r7 = r4[r1];
~~~

### Function: prepareExport
Occurrences: 1

#### Occurrence 1: line 1059597

~~~text
 1059589:                     };
 1059590:                     return r1;
 1059591:                 };
 1059592:                 r1 = this;
 1059593:                 r1 = r3.bind(r0)(r2, r1, r4);
 1059594:                 return r1;
 1059595:             };
 1059596:             var _closure0_slot36 = r10;
 1059597:             r9 = async function(a0, a1, a2, a3, a4, a5) { // Original name: prepareExport, environment: r2
 1059598:                 r0 = undefined;
 1059599:                 r1 = undefined;
 1059600:                 r1 = arguments;
 1059601:                 r4 = r1;
 1059602:                 r3 = makeAsyncIterator;
 1059603:                 r2 = function* (a0, a1, a2, a3, a4, a5) { // Original name: ?anon_2_prepareExport, environment: r1
 1059604:                     r2 = a0;
 1059605:                     var _closure1_slot0 = r2;
 1059606:                     r2 = a1;
 1059607:                     var _closure1_slot1 = r2;
 1059608:                     r2 = a2;
 1059609:                     var _closure1_slot2 = r2;
 1059610:                     r2 = a3;
 1059611:                     var _closure1_slot3 = r2;
 1059612:                     r2 = a4;
 1059613:                     var _closure1_slot4 = r2;
 1059614:                     r2 = a5;
 1059615:                     var _closure1_slot5 = r2;
 1059616:                     r0 = 0;
 1059617:                     var _closure1_slot8 = r0;
 1059618:                     var _closure1_slot9 = r0;
 1059619:                     r1 = function* (a0, a1, a2, a3, a4, a5) { // Original name: ?anon_2_prepareExport, environment: r1
 1059620:                         _fun34868: for(var _fun34868_ip = 0; ; ) switch(_fun34868_ip) {
 1059621: case 0:
 1059622:                             r0 = _closure1_slot9;
 1059623:                             r2 = r0;
 1059624:                             r4 = 2;
 1059625:                             if(!(r0 !== r4)) { _fun34868_ip = 604; continue _fun34868 }
 1059626: case 20:
 1059627:                             r0 = a1;
 1059628:                             r3 = a0;
 1059629:                             r5 = r2;
 1059630:                             r6 = 3;
 1059631:                             if(!(r5 !== r6)) { _fun34868_ip = 567; continue _fun34868 }
 1059632: case 39: // try_start_0
 1059633:                             r2 = r4;
 1059634:                             _closure1_slot9 = r4;
 1059635:                             r7 = _closure1_slot8;
 1059636:                             r5 = 0;
 1059637:                             if(!(r5 !== r7)) { _fun34868_ip = 158; continue _fun34868 }
 1059638: case 56:
 1059639:                             r5 = 1;
 1059640:                             if(!(r3 !== r5)) { _fun34868_ip = 149; continue _fun34868 }
 1059641: case 63:
 1059642:                             if(!(r3 !== r4)) { _fun34868_ip = 130; continue _fun34868 }
 1059643: case 67:
 1059644:                             r5 = _closure1_slot6;
 1059645:                             r7 = _closure1_slot7;
 1059646:                             r7 = _env_r7_slot5;
 1059647:                             r8 = r7.deactivateKeepAwake;
 1059648:                             r7 = 'export';
 1059649:                             r9 = undefined;
 1059650:                             r7 = r8.bind(r9)(r7);
 1059651:                             r8 = _env_r5_slot4;
 1059652:                             r7 = false;
 1059653:                             r7 = r8.bind(r9)(r7);
 1059654:                             r7 = _env_r5_slot9;
 1059655:                             r2 = r6;
 1059656:                             _closure1_slot9 = r6;
 1059657: case 118: // try_end0
 1059658:                             r5 = {'value': null, 'done': true};
 1059659:                             r5[0] = r7;
 1059660:                             return r5;
 1059661: case 130: // try_start_1
 1059662:                             r2 = r6;
 1059663:                             _closure1_slot9 = r6;
 1059664: case 137: // try_end1
 1059665:                             r5 = {'value': null, 'done': true};
 1059666:                             r5[0] = r0;
 1059667:                             return r5;
 1059668: case 149: // try_start_2
 1059669:                             r2 = r6;
 1059670:                             _closure1_slot9 = r6;
 1059671:                             throw r0;
 1059672: case 158:
 1059673:                             r5 = 1;
 1059674:                             if(!(r3 !== r5)) { _fun34868_ip = 547; continue _fun34868 }
 1059675: case 168:
 1059676:                             if(!(r3 !== r4)) { _fun34868_ip = 528; continue _fun34868 }
 1059677: case 175:
 1059678:                             var _closure1_slot7 = r8;
 1059679:                             var _closure1_slot6 = r7;
 1059680:                             r11 = _closure1_slot0;
 1059681:                             var _closure1_slot0 = r11;
 1059682:                             r19 = _closure1_slot1;
 1059683:                             var _closure1_slot1 = r19;
 1059684:                             r18 = _closure1_slot2;
 1059685:                             var _closure1_slot2 = r18;
 1059686:                             r17 = _closure1_slot3;
 1059687:                             var _closure1_slot3 = r17;
 1059688:                             r10 = _closure1_slot4;
 1059689:                             var _closure1_slot4 = r10;
~~~

### Function: getNetworkUpdates
Occurrences: 1

#### Occurrence 1: line 1457520

~~~text
 1457512:                     };
 1457513:                     return r1;
 1457514:                 };
 1457515:                 r1 = this;
 1457516:                 r1 = r3.bind(r0)(r2, r1, r4);
 1457517:                 return r1;
 1457518:             };
 1457519:             var _closure0_slot15 = r5;
 1457520:             r5 = async function() { // Original name: getNetworkUpdates, environment: r2
 1457521:                 r0 = undefined;
 1457522:                 r1 = undefined;
 1457523:                 r1 = arguments;
 1457524:                 r4 = r1;
 1457525:                 r3 = makeAsyncIterator;
 1457526:                 r2 = function* () { // Original name: ?anon_0_getNetworkUpdates, environment: r1
 1457527:                     r0 = 0;
 1457528:                     var _closure1_slot15 = r0;
 1457529:                     var _closure1_slot16 = r0;
 1457530:                     r1 = function* () { // Original name: ?anon_0_getNetworkUpdates, environment: r1
 1457531:                         _fun35951: for(var _fun35951_ip = 0; ; ) switch(_fun35951_ip) {
 1457532: case 0:
 1457533:                             r0 = _closure1_slot16;
 1457534:                             r2 = r0;
 1457535:                             r4 = 2;
 1457536:                             if(!(r0 !== r4)) { _fun35951_ip = 766; continue _fun35951 }
 1457537: case 20:
 1457538:                             r0 = arguments[1];
 1457539:                             r3 = arguments[0];
 1457540:                             r5 = r2;
 1457541:                             r6 = 3;
 1457542:                             if(!(r5 !== r6)) { _fun35951_ip = 729; continue _fun35951 }
 1457543: case 39: // try_start_0
 1457544:                             r2 = r4;
 1457545:                             _closure1_slot16 = r4;
 1457546:                             r7 = _closure1_slot15;
 1457547:                             r5 = 0;
 1457548:                             if(!(r5 !== r7)) { _fun35951_ip = 606; continue _fun35951 }
 1457549: case 59:
 1457550:                             r5 = 1;
 1457551:                             if(!(r3 !== r5)) { _fun35951_ip = 597; continue _fun35951 }
 1457552: case 69:
 1457553:                             if(!(r3 !== r4)) { _fun35951_ip = 578; continue _fun35951 }
 1457554: case 76:
 1457555:                             r5 = _closure1_slot13;
 1457556:                             _env_r5_slot0 = r0;
 1457557:                             r5 = _env_r5_slot0;
 1457558:                             r7 = r5.details;
 1457559:                             var _closure1_slot0 = r7;
 1457560:                             r5 = null;
 1457561:                             if(!(r7 == r5)) { _fun35951_ip = 110; continue _fun35951 }
 1457562: case 104:
 1457563:                             r7 = {};
 1457564:                             _closure1_slot0 = r7;
 1457565: case 110:
 1457566:                             r7 = _closure1_slot13;
 1457567:                             r8 = _closure1_slot0;
 1457568:                             _env_r7_slot1 = r8;
 1457569:                             r8 = _env_r7_slot1;
 1457570:                             r8 = r8.ssid;
 1457571:                             _env_r7_slot2 = r8;
 1457572:                             r7 = _env_r7_slot0;
 1457573:                             r7 = r7.type;
 1457574:                             var _closure1_slot1 = r7;
 1457575:                             if(!(r7 == r5)) { _fun35951_ip = 157; continue _fun35951 }
 1457576: case 153:
 1457577:                             _closure1_slot1 = r5;
 1457578: case 157:
 1457579:                             r7 = {'type': null, 'isConnected': null, 'isInternetReachable': null, 'isWifiEnabled': null, 'isConnectionExpensive': null, 'ssid': null, 'bssid': null, 'strength': null, 'ipAddress': null, 'frequency': null, 'cellularGeneration': null, 'carrier': null};
 1457580:                             r8 = _closure1_slot13;
 1457581:                             r9 = _closure1_slot1;
 1457582:                             r7[0] = r9;
 1457583:                             r8 = _env_r8_slot0;
 1457584:                             r8 = r8.isConnected;
 1457585:                             var _closure1_slot2 = r8;
 1457586:                             if(!(r8 == r5)) { _fun35951_ip = 197; continue _fun35951 }
 1457587: case 193:
 1457588:                             _closure1_slot2 = r5;
 1457589: case 197:
 1457590:                             r8 = _closure1_slot13;
 1457591:                             r9 = _closure1_slot2;
 1457592:                             r7[1] = r9;
 1457593:                             r8 = _env_r8_slot0;
 1457594:                             r8 = r8.isInternetReachable;
 1457595:                             var _closure1_slot3 = r8;
 1457596:                             if(!(r8 == r5)) { _fun35951_ip = 231; continue _fun35951 }
 1457597: case 227:
 1457598:                             _closure1_slot3 = r5;
 1457599: case 231:
 1457600:                             r8 = _closure1_slot13;
 1457601:                             r9 = _closure1_slot3;
 1457602:                             r7[2] = r9;
 1457603:                             r8 = _env_r8_slot0;
 1457604:                             r8 = r8.isWifiEnabled;
 1457605:                             var _closure1_slot4 = r8;
 1457606:                             if(!(r8 == r5)) { _fun35951_ip = 265; continue _fun35951 }
 1457607: case 261:
 1457608:                             _closure1_slot4 = r5;
 1457609: case 265:
 1457610:                             r8 = _closure1_slot13;
 1457611:                             r9 = _closure1_slot4;
 1457612:                             r7[3] = r9;
 1457613:                             r8 = _env_r8_slot1;
 1457614:                             r8 = r8.isConnectionExpensive;
 1457615:                             var _closure1_slot5 = r8;
 1457616:                             if(!(r8 == r5)) { _fun35951_ip = 299; continue _fun35951 }
 1457617: case 295:
 1457618:                             _closure1_slot5 = r5;
 1457619: case 299:
 1457620:                             r8 = _closure1_slot13;
 1457621:                             r9 = _closure1_slot14;
 1457622:                             r10 = _closure1_slot5;
 1457623:                             r7[4] = r10;
 1457624:                             r9 = _env_r9_slot8;
 1457625:                             r10 = r9.encodeSsid;
 1457626:                             r9 = _env_r8_slot2;
 1457627:                             r8 = undefined;
 1457628:                             r8 = r10.bind(r8)(r9);
 1457629:                             var _closure1_slot6 = r8;
 1457630:                             if(!(r8 == r5)) { _fun35951_ip = 348; continue _fun35951 }
 1457631: case 344:
 1457632:                             _closure1_slot6 = r5;
 1457633: case 348:
 1457634:                             r8 = _closure1_slot13;
 1457635:                             r9 = _closure1_slot6;
 1457636:                             r7[5] = r9;
 1457637:                             r8 = _env_r8_slot1;
 1457638:                             r8 = r8.bssid;
 1457639:                             var _closure1_slot7 = r8;
 1457640:                             if(!(r8 == r5)) { _fun35951_ip = 382; continue _fun35951 }
 1457641: case 378:
 1457642:                             _closure1_slot7 = r5;
 1457643: case 382:
 1457644:                             r8 = _closure1_slot13;
 1457645:                             r9 = _closure1_slot7;
 1457646:                             r7[6] = r9;
 1457647:                             r8 = _env_r8_slot1;
 1457648:                             r8 = r8.strength;
 1457649:                             var _closure1_slot8 = r8;
 1457650:                             if(!(r8 == r5)) { _fun35951_ip = 416; continue _fun35951 }
 1457651: case 412:
 1457652:                             _closure1_slot8 = r5;
 1457653: case 416:
 1457654:                             r8 = _closure1_slot13;
 1457655:                             r9 = _closure1_slot8;
 1457656:                             r7[7] = r9;
 1457657:                             r8 = _env_r8_slot1;
 1457658:                             r8 = r8.ipAddress;
 1457659:                             var _closure1_slot9 = r8;
 1457660:                             if(!(r8 == r5)) { _fun35951_ip = 450; continue _fun35951 }
 1457661: case 446:
 1457662:                             _closure1_slot9 = r5;
 1457663: case 450:
 1457664:                             r8 = _closure1_slot13;
 1457665:                             r9 = _closure1_slot9;
 1457666:                             r7[8] = r9;
 1457667:                             r8 = _env_r8_slot1;
 1457668:                             r8 = r8.frequency;
 1457669:                             var _closure1_slot10 = r8;
 1457670:                             if(!(r8 == r5)) { _fun35951_ip = 483; continue _fun35951 }
 1457671: case 479:
 1457672:                             _closure1_slot10 = r5;
 1457673: case 483:
 1457674:                             r8 = _closure1_slot13;
 1457675:                             r9 = _closure1_slot10;
 1457676:                             r7[9] = r9;
 1457677:                             r8 = _env_r8_slot1;
 1457678:                             r8 = r8.cellularGeneration;
 1457679:                             var _closure1_slot11 = r8;
 1457680:                             if(!(r8 == r5)) { _fun35951_ip = 517; continue _fun35951 }
 1457681: case 513:
 1457682:                             _closure1_slot11 = r5;
 1457683: case 517:
 1457684:                             r8 = _closure1_slot13;
 1457685:                             r9 = _closure1_slot11;
 1457686:                             r7[10] = r9;
 1457687:                             r8 = _env_r8_slot1;
 1457688:                             r8 = r8.carrier;
 1457689:                             var _closure1_slot12 = r8;
 1457690:                             if(!(r8 == r5)) { _fun35951_ip = 551; continue _fun35951 }
 1457691: case 547:
 1457692:                             _closure1_slot12 = r5;
 1457693: case 551:
 1457694:                             r5 = _closure1_slot12;
 1457695:                             r7[11] = r5;
 1457696:                             r2 = r6;
 1457697:                             _closure1_slot16 = r6;
 1457698: case 566: // try_end0
 1457699:                             r5 = {'value': null, 'done': true};
 1457700:                             r5[0] = r7;
 1457701:                             return r5;
 1457702: case 578: // try_start_1
 1457703:                             r2 = r6;
 1457704:                             _closure1_slot16 = r6;
 1457705: case 585: // try_end1
 1457706:                             r5 = {'value': null, 'done': true};
 1457707:                             r5[0] = r0;
 1457708:                             return r5;
 1457709: case 597: // try_start_2
 1457710:                             r2 = r6;
 1457711:                             _closure1_slot16 = r6;
 1457712:                             throw r0;
 1457713: case 606:
 1457714:                             r5 = 1;
 1457715:                             if(!(r3 !== r5)) { _fun35951_ip = 709; continue _fun35951 }
 1457716: case 613:
 1457717:                             if(!(r3 !== r4)) { _fun35951_ip = 690; continue _fun35951 }
 1457718: case 617:
 1457719:                             var _closure1_slot14 = r7;
 1457720:                             var _closure1_slot13 = r9;
 1457721:                             r8 = undefined;
 1457722:                             var _closure2_slot0 = r8;
 1457723:                             var _closure2_slot1 = r8;
 1457724:                             var _closure2_slot2 = r8;
 1457725:                             r7 = _closure0_slot2;
 1457726:                             r8 = r7.default;
 1457727:                             r7 = r8.fetch;
 1457728:                             r7 = r7.bind(r8)();
 1457729:                             _closure1_slot15 = r5;
 1457730:                             r2 = r5;
 1457731:                             _closure1_slot16 = r5;
 1457732: case 678: // try_end2
 1457733:                             r5 = {'value': null, 'done': false};
 1457734:                             r5[0] = r7;
 1457735:                             return r5;
 1457736: case 690: // try_start_3
 1457737:                             r2 = r6;
 1457738:                             _closure1_slot16 = r6;
 1457739: case 697: // try_end3
 1457740:                             r5 = {'value': null, 'done': true};
 1457741:                             r5[0] = r0;
 1457742:                             return r5;
 1457743: case 709: // try_start_4
 1457744:                             r2 = r6;
 1457745:                             _closure1_slot16 = r6;
 1457746:                             throw r0;
 1457747: case 718: // try_end4 // catch_target0 // catch_target1 // catch_target2 // catch_target3 // catch_target4
 1457748:                             CatchBlockStart(arg_register=5);
 1457749:                             r2 = r6;
 1457750:                             _closure1_slot16 = r6;
 1457751:                             throw r5;
 1457752: case 729:
 1457753:                             r5 = 1;
 1457754:                             if(!(r3 !== r5)) { _fun35951_ip = 764; continue _fun35951 }
 1457755: case 736:
 1457756:                             if(!(r3 !== r4)) { _fun35951_ip = 752; continue _fun35951 }
 1457757: case 740:
 1457758:                             r3 = {'value': undefined, 'done': true};
 1457759:                             return r3;
 1457760: case 752:
~~~

### Function: getWifiUpdates
Occurrences: 0

No matching Original name marker found.

### Function: getWiFiUpdates
Occurrences: 1

#### Occurrence 1: line 1456877

~~~text
 1456869:                     };
 1456870:                     return r1;
 1456871:                 };
 1456872:                 r1 = this;
 1456873:                 r2 = r3.bind(r0)(r2, r1, r4);
 1456874:                 return r2;
 1456875:             };
 1456876:             var _closure0_slot10 = r5;
 1456877:             r5 = async function() { // Original name: getWiFiUpdates, environment: r2
 1456878:                 r0 = undefined;
 1456879:                 r1 = undefined;
 1456880:                 r1 = arguments;
 1456881:                 r4 = r1;
 1456882:                 r3 = makeAsyncIterator;
 1456883:                 r2 = function* () { // Original name: ?anon_2_getWiFiUpdates, environment: r1
 1456884:                     r0 = 0;
 1456885:                     var _closure1_slot1 = r0;
 1456886:                     var _closure1_slot2 = r0;
 1456887:                     r1 = function* () { // Original name: ?anon_2_getWiFiUpdates, environment: r1
 1456888:                         _fun35947: for(var _fun35947_ip = 0; ; ) switch(_fun35947_ip) {
 1456889: case 0:
 1456890:                             r0 = _closure1_slot2;
 1456891:                             r2 = r0;
 1456892:                             r4 = 2;
 1456893:                             if(!(r0 !== r4)) { _fun35947_ip = 321; continue _fun35947 }
 1456894: case 20:
 1456895:                             r0 = arguments[1];
 1456896:                             r3 = arguments[0];
 1456897:                             r5 = r2;
 1456898:                             r6 = 3;
 1456899:                             if(!(r5 !== r6)) { _fun35947_ip = 284; continue _fun35947 }
 1456900: case 39: // try_start_0
 1456901:                             r2 = r4;
 1456902:                             _closure1_slot2 = r4;
 1456903:                             r7 = _closure1_slot1;
 1456904:                             r5 = 0;
 1456905:                             if(!(r5 !== r7)) { _fun35947_ip = 172; continue _fun35947 }
 1456906: case 56:
 1456907:                             r5 = 1;
 1456908:                             if(!(r3 !== r5)) { _fun35947_ip = 163; continue _fun35947 }
 1456909: case 63:
 1456910:                             if(!(r3 !== r4)) { _fun35947_ip = 144; continue _fun35947 }
 1456911: case 67:
 1456912:                             r5 = _closure1_slot0;
 1456913:                             _env_r5_slot0 = r0;
 1456914:                             r7 = _env_r5_slot0;
 1456915:                             if(!(typeof r7 !== 'boolean')) { _fun35947_ip = 129; continue _fun35947 }
 1456916: case 87:
 1456917:                             r8 = _env_r5_slot0;
 1456918:                             r7 = r8.map;
 1456919:                             r5 = function(a0) { // Environment: r5
 1456920:                                 r1 = a0;
 1456921:                                 r2 = 'timestamp';
 1456922:                                 r0 = delete r1[r2];
 1456923:                                 r2 = _closure0_slot8;
 1456924:                                 r3 = r2.encodeSsid;
 1456925:                                 r2 = r1.SSID;
 1456926:                                 r0 = undefined;
 1456927:                                 r2 = r3.bind(r0)(r2);
 1456928:                                 r1['SSID'] = r2;
 1456929:                                 return r1;
 1456930:                             };
 1456931:                             r7 = r7.bind(r8)(r5);
 1456932:                             r2 = r6;
 1456933:                             _closure1_slot2 = r6;
 1456934: case 117: // try_end0
 1456935:                             r5 = {'value': null, 'done': true};
 1456936:                             r5[0] = r7;
 1456937:                             return r5;
 1456938: case 129: // try_start_1
 1456939:                             r2 = r6;
 1456940:                             _closure1_slot2 = r6;
 1456941: case 136: // try_end1
 1456942:                             r5 = {'value': null, 'done': true};
 1456943:                             return r5;
 1456944: case 144: // try_start_2
 1456945:                             r2 = r6;
 1456946:                             _closure1_slot2 = r6;
 1456947: case 151: // try_end2
 1456948:                             r5 = {'value': null, 'done': true};
 1456949:                             r5[0] = r0;
 1456950:                             return r5;
 1456951: case 163: // try_start_3
 1456952:                             r2 = r6;
 1456953:                             _closure1_slot2 = r6;
 1456954:                             throw r0;
 1456955: case 172:
 1456956:                             r5 = 1;
 1456957:                             if(!(r3 !== r5)) { _fun35947_ip = 264; continue _fun35947 }
 1456958: case 179:
 1456959:                             if(!(r3 !== r4)) { _fun35947_ip = 245; continue _fun35947 }
 1456960: case 183:
 1456961:                             var _closure1_slot0 = r9;
 1456962:                             r8 = undefined;
 1456963:                             var _closure1_slot0 = r8;
 1456964:                             r7 = _closure0_slot5;
 1456965:                             r8 = r7.default;
 1456966:                             r7 = r8.reScanAndLoadWifiList;
 1456967:                             r7 = r7.bind(r8)();
 1456968:                             _closure1_slot1 = r5;
 1456969:                             r2 = r5;
~~~

### Function: ?anon_2_getWiFiUpdates
Occurrences: 2

#### Occurrence 1: line 1456883

~~~text
 1456875:             };
 1456876:             var _closure0_slot10 = r5;
 1456877:             r5 = async function() { // Original name: getWiFiUpdates, environment: r2
 1456878:                 r0 = undefined;
 1456879:                 r1 = undefined;
 1456880:                 r1 = arguments;
 1456881:                 r4 = r1;
 1456882:                 r3 = makeAsyncIterator;
 1456883:                 r2 = function* () { // Original name: ?anon_2_getWiFiUpdates, environment: r1
 1456884:                     r0 = 0;
 1456885:                     var _closure1_slot1 = r0;
 1456886:                     var _closure1_slot2 = r0;
 1456887:                     r1 = function* () { // Original name: ?anon_2_getWiFiUpdates, environment: r1
 1456888:                         _fun35947: for(var _fun35947_ip = 0; ; ) switch(_fun35947_ip) {
 1456889: case 0:
 1456890:                             r0 = _closure1_slot2;
 1456891:                             r2 = r0;
 1456892:                             r4 = 2;
 1456893:                             if(!(r0 !== r4)) { _fun35947_ip = 321; continue _fun35947 }
 1456894: case 20:
 1456895:                             r0 = arguments[1];
 1456896:                             r3 = arguments[0];
 1456897:                             r5 = r2;
 1456898:                             r6 = 3;
 1456899:                             if(!(r5 !== r6)) { _fun35947_ip = 284; continue _fun35947 }
 1456900: case 39: // try_start_0
 1456901:                             r2 = r4;
 1456902:                             _closure1_slot2 = r4;
 1456903:                             r7 = _closure1_slot1;
 1456904:                             r5 = 0;
 1456905:                             if(!(r5 !== r7)) { _fun35947_ip = 172; continue _fun35947 }
 1456906: case 56:
 1456907:                             r5 = 1;
 1456908:                             if(!(r3 !== r5)) { _fun35947_ip = 163; continue _fun35947 }
 1456909: case 63:
 1456910:                             if(!(r3 !== r4)) { _fun35947_ip = 144; continue _fun35947 }
 1456911: case 67:
 1456912:                             r5 = _closure1_slot0;
 1456913:                             _env_r5_slot0 = r0;
 1456914:                             r7 = _env_r5_slot0;
 1456915:                             if(!(typeof r7 !== 'boolean')) { _fun35947_ip = 129; continue _fun35947 }
 1456916: case 87:
 1456917:                             r8 = _env_r5_slot0;
 1456918:                             r7 = r8.map;
 1456919:                             r5 = function(a0) { // Environment: r5
 1456920:                                 r1 = a0;
 1456921:                                 r2 = 'timestamp';
 1456922:                                 r0 = delete r1[r2];
 1456923:                                 r2 = _closure0_slot8;
 1456924:                                 r3 = r2.encodeSsid;
 1456925:                                 r2 = r1.SSID;
 1456926:                                 r0 = undefined;
 1456927:                                 r2 = r3.bind(r0)(r2);
 1456928:                                 r1['SSID'] = r2;
 1456929:                                 return r1;
 1456930:                             };
 1456931:                             r7 = r7.bind(r8)(r5);
 1456932:                             r2 = r6;
 1456933:                             _closure1_slot2 = r6;
 1456934: case 117: // try_end0
 1456935:                             r5 = {'value': null, 'done': true};
 1456936:                             r5[0] = r7;
 1456937:                             return r5;
 1456938: case 129: // try_start_1
 1456939:                             r2 = r6;
 1456940:                             _closure1_slot2 = r6;
 1456941: case 136: // try_end1
 1456942:                             r5 = {'value': null, 'done': true};
 1456943:                             return r5;
 1456944: case 144: // try_start_2
 1456945:                             r2 = r6;
 1456946:                             _closure1_slot2 = r6;
 1456947: case 151: // try_end2
 1456948:                             r5 = {'value': null, 'done': true};
 1456949:                             r5[0] = r0;
 1456950:                             return r5;
 1456951: case 163: // try_start_3
 1456952:                             r2 = r6;
 1456953:                             _closure1_slot2 = r6;
 1456954:                             throw r0;
 1456955: case 172:
 1456956:                             r5 = 1;
 1456957:                             if(!(r3 !== r5)) { _fun35947_ip = 264; continue _fun35947 }
 1456958: case 179:
 1456959:                             if(!(r3 !== r4)) { _fun35947_ip = 245; continue _fun35947 }
 1456960: case 183:
 1456961:                             var _closure1_slot0 = r9;
 1456962:                             r8 = undefined;
 1456963:                             var _closure1_slot0 = r8;
 1456964:                             r7 = _closure0_slot5;
 1456965:                             r8 = r7.default;
 1456966:                             r7 = r8.reScanAndLoadWifiList;
 1456967:                             r7 = r7.bind(r8)();
 1456968:                             _closure1_slot1 = r5;
 1456969:                             r2 = r5;
 1456970:                             _closure1_slot2 = r5;
 1456971: case 233: // try_end3
 1456972:                             r5 = {'value': null, 'done': false};
 1456973:                             r5[0] = r7;
 1456974:                             return r5;
 1456975: case 245: // try_start_4
 1456976:                             r2 = r6;
 1456977:                             _closure1_slot2 = r6;
 1456978: case 252: // try_end4
 1456979:                             r5 = {'value': null, 'done': true};
 1456980:                             r5[0] = r0;
 1456981:                             return r5;
 1456982: case 264: // try_start_5
 1456983:                             r2 = r6;
 1456984:                             _closure1_slot2 = r6;
 1456985:                             throw r0;
 1456986: case 273: // try_end5 // catch_target0 // catch_target1 // catch_target2 // catch_target3 // catch_target4 // catch_target5
 1456987:                             CatchBlockStart(arg_register=5);
 1456988:                             r2 = r6;
 1456989:                             _closure1_slot2 = r6;
 1456990:                             throw r5;
 1456991: case 284:
 1456992:                             r5 = 1;
 1456993:                             if(!(r3 !== r5)) { _fun35947_ip = 319; continue _fun35947 }
 1456994: case 291:
 1456995:                             if(!(r3 !== r4)) { _fun35947_ip = 307; continue _fun35947 }
 1456996: case 295:
 1456997:                             r3 = {'value': undefined, 'done': true};
 1456998:                             return r3;
 1456999: case 307:
 1457000:                             r3 = {'value': null, 'done': true};
 1457001:                             r3[0] = r0;
 1457002:                             return r3;
 1457003: case 319:
 1457004:                             throw r0;
 1457005: case 321:
 1457006:                             r0 = 3;
 1457007:                             r2 = r0;
 1457008:                             _closure1_slot2 = r0;
 1457009:                             r10 = 'Generator functions may not be called on executing generators';
 1457010:                             r0 = throwTypeError(r11);
 1457011:                         }
 1457012:                     };
 1457013:                     return r1;
 1457014:                 };
 1457015:                 r1 = this;
 1457016:                 r1 = r3.bind(r0)(r2, r1, r4);
 1457017:                 return r1;
 1457018:             };
 1457019:             var _closure0_slot11 = r5;
 1457020:             r5 = async function() { // Original name: getBatteryTemperatureUpdates, environment: r2
 1457021:                 r0 = undefined;
 1457022:                 r1 = undefined;
 1457023:                 r1 = arguments;
 1457024:                 r4 = r1;
 1457025:                 r3 = makeAsyncIterator;
 1457026:                 r2 = function* () { // Original name: ?anon_0_getBatteryTemperatureUpdates, environment: r1
 1457027:                     r0 = 0;
 1457028:                     var _closure1_slot1 = r0;
 1457029:                     var _closure1_slot2 = r0;
 1457030:                     r1 = function* () { // Original name: ?anon_0_getBatteryTemperatureUpdates, environment: r1
 1457031:                         _fun35948: for(var _fun35948_ip = 0; ; ) switch(_fun35948_ip) {
 1457032: case 0:
 1457033:                             r0 = _closure1_slot2;
 1457034:                             r2 = r0;
 1457035:                             r4 = 2;
 1457036:                             if(!(r0 !== r4)) { _fun35948_ip = 314; continue _fun35948 }
 1457037: case 20:
 1457038:                             r0 = arguments[1];
 1457039:                             r3 = arguments[0];
 1457040:                             r5 = r2;
 1457041:                             r6 = 3;
 1457042:                             if(!(r5 !== r6)) { _fun35948_ip = 277; continue _fun35948 }
 1457043: case 39: // try_start_0
 1457044:                             r2 = r4;
 1457045:                             _closure1_slot2 = r4;
 1457046:                             r7 = _closure1_slot1;
 1457047:                             r5 = 0;
 1457048:                             if(!(r5 !== r7)) { _fun35948_ip = 171; continue _fun35948 }
 1457049: case 56:
 1457050:                             r5 = 1;
 1457051:                             if(!(r3 !== r5)) { _fun35948_ip = 162; continue _fun35948 }
 1457052: case 63:
 1457053:                             if(!(r3 !== r4)) { _fun35948_ip = 143; continue _fun35948 }
 1457054: case 67:
 1457055:                             r5 = _closure1_slot0;
 1457056:                             _env_r5_slot0 = r0;
 1457057:                             r7 = _env_r5_slot0;
 1457058:                             r5 = null;
 1457059:                             if(!(r7 != r5)) { _fun35948_ip = 128; continue _fun35948 }
 1457060: case 85:
 1457061:                             r5 = _closure1_slot0;
 1457062:                             r7 = {'temperature': null};
 1457063:                             r5 = _env_r5_slot0;
 1457064:                             r5 = r5.temperature;
 1457065:                             r7[0] = r5;
 1457066:                             r2 = r6;
 1457067:                             _closure1_slot2 = r6;
 1457068: case 116: // try_end0
 1457069:                             r5 = {'value': null, 'done': true};
 1457070:                             r5[0] = r7;
 1457071:                             return r5;
 1457072: case 128: // try_start_1
 1457073:                             r2 = r6;
 1457074:                             _closure1_slot2 = r6;
 1457075: case 135: // try_end1
 1457076:                             r5 = {'value': null, 'done': true};
 1457077:                             return r5;
 1457078: case 143: // try_start_2
 1457079:                             r2 = r6;
 1457080:                             _closure1_slot2 = r6;
 1457081: case 150: // try_end2
 1457082:                             r5 = {'value': null, 'done': true};
 1457083:                             r5[0] = r0;
 1457084:                             return r5;
 1457085: case 162: // try_start_3
 1457086:                             r2 = r6;
 1457087:                             _closure1_slot2 = r6;
 1457088:                             throw r0;
 1457089: case 171:
 1457090:                             r5 = 1;
 1457091:                             if(!(r3 !== r5)) { _fun35948_ip = 257; continue _fun35948 }
 1457092: case 178:
 1457093:                             if(!(r3 !== r4)) { _fun35948_ip = 238; continue _fun35948 }
 1457094: case 182:
 1457095:                             var _closure1_slot0 = r7;
 1457096:                             r8 = undefined;
 1457097:                             var _closure2_slot0 = r8;
 1457098:                             r7 = _closure0_slot6;
 1457099:                             r7 = r7.getBatteryTemperature;
 1457100:                             r7 = r7.bind(r8)();
 1457101:                             _closure1_slot1 = r5;
 1457102:                             r2 = r5;
 1457103:                             _closure1_slot2 = r5;
~~~

#### Occurrence 2: line 1456887

~~~text
 1456879:                 r1 = undefined;
 1456880:                 r1 = arguments;
 1456881:                 r4 = r1;
 1456882:                 r3 = makeAsyncIterator;
 1456883:                 r2 = function* () { // Original name: ?anon_2_getWiFiUpdates, environment: r1
 1456884:                     r0 = 0;
 1456885:                     var _closure1_slot1 = r0;
 1456886:                     var _closure1_slot2 = r0;
 1456887:                     r1 = function* () { // Original name: ?anon_2_getWiFiUpdates, environment: r1
 1456888:                         _fun35947: for(var _fun35947_ip = 0; ; ) switch(_fun35947_ip) {
 1456889: case 0:
 1456890:                             r0 = _closure1_slot2;
 1456891:                             r2 = r0;
 1456892:                             r4 = 2;
 1456893:                             if(!(r0 !== r4)) { _fun35947_ip = 321; continue _fun35947 }
 1456894: case 20:
 1456895:                             r0 = arguments[1];
 1456896:                             r3 = arguments[0];
 1456897:                             r5 = r2;
 1456898:                             r6 = 3;
 1456899:                             if(!(r5 !== r6)) { _fun35947_ip = 284; continue _fun35947 }
 1456900: case 39: // try_start_0
 1456901:                             r2 = r4;
 1456902:                             _closure1_slot2 = r4;
 1456903:                             r7 = _closure1_slot1;
 1456904:                             r5 = 0;
 1456905:                             if(!(r5 !== r7)) { _fun35947_ip = 172; continue _fun35947 }
 1456906: case 56:
 1456907:                             r5 = 1;
 1456908:                             if(!(r3 !== r5)) { _fun35947_ip = 163; continue _fun35947 }
 1456909: case 63:
 1456910:                             if(!(r3 !== r4)) { _fun35947_ip = 144; continue _fun35947 }
 1456911: case 67:
 1456912:                             r5 = _closure1_slot0;
 1456913:                             _env_r5_slot0 = r0;
 1456914:                             r7 = _env_r5_slot0;
 1456915:                             if(!(typeof r7 !== 'boolean')) { _fun35947_ip = 129; continue _fun35947 }
 1456916: case 87:
 1456917:                             r8 = _env_r5_slot0;
 1456918:                             r7 = r8.map;
 1456919:                             r5 = function(a0) { // Environment: r5
 1456920:                                 r1 = a0;
 1456921:                                 r2 = 'timestamp';
 1456922:                                 r0 = delete r1[r2];
 1456923:                                 r2 = _closure0_slot8;
 1456924:                                 r3 = r2.encodeSsid;
 1456925:                                 r2 = r1.SSID;
 1456926:                                 r0 = undefined;
 1456927:                                 r2 = r3.bind(r0)(r2);
 1456928:                                 r1['SSID'] = r2;
 1456929:                                 return r1;
 1456930:                             };
 1456931:                             r7 = r7.bind(r8)(r5);
 1456932:                             r2 = r6;
 1456933:                             _closure1_slot2 = r6;
 1456934: case 117: // try_end0
 1456935:                             r5 = {'value': null, 'done': true};
 1456936:                             r5[0] = r7;
 1456937:                             return r5;
 1456938: case 129: // try_start_1
 1456939:                             r2 = r6;
 1456940:                             _closure1_slot2 = r6;
 1456941: case 136: // try_end1
 1456942:                             r5 = {'value': null, 'done': true};
 1456943:                             return r5;
 1456944: case 144: // try_start_2
 1456945:                             r2 = r6;
 1456946:                             _closure1_slot2 = r6;
 1456947: case 151: // try_end2
 1456948:                             r5 = {'value': null, 'done': true};
 1456949:                             r5[0] = r0;
 1456950:                             return r5;
 1456951: case 163: // try_start_3
 1456952:                             r2 = r6;
 1456953:                             _closure1_slot2 = r6;
 1456954:                             throw r0;
 1456955: case 172:
 1456956:                             r5 = 1;
 1456957:                             if(!(r3 !== r5)) { _fun35947_ip = 264; continue _fun35947 }
 1456958: case 179:
 1456959:                             if(!(r3 !== r4)) { _fun35947_ip = 245; continue _fun35947 }
 1456960: case 183:
 1456961:                             var _closure1_slot0 = r9;
 1456962:                             r8 = undefined;
 1456963:                             var _closure1_slot0 = r8;
 1456964:                             r7 = _closure0_slot5;
 1456965:                             r8 = r7.default;
 1456966:                             r7 = r8.reScanAndLoadWifiList;
 1456967:                             r7 = r7.bind(r8)();
 1456968:                             _closure1_slot1 = r5;
 1456969:                             r2 = r5;
 1456970:                             _closure1_slot2 = r5;
 1456971: case 233: // try_end3
 1456972:                             r5 = {'value': null, 'done': false};
 1456973:                             r5[0] = r7;
 1456974:                             return r5;
 1456975: case 245: // try_start_4
 1456976:                             r2 = r6;
 1456977:                             _closure1_slot2 = r6;
 1456978: case 252: // try_end4
 1456979:                             r5 = {'value': null, 'done': true};
 1456980:                             r5[0] = r0;
 1456981:                             return r5;
 1456982: case 264: // try_start_5
 1456983:                             r2 = r6;
 1456984:                             _closure1_slot2 = r6;
 1456985:                             throw r0;
 1456986: case 273: // try_end5 // catch_target0 // catch_target1 // catch_target2 // catch_target3 // catch_target4 // catch_target5
 1456987:                             CatchBlockStart(arg_register=5);
 1456988:                             r2 = r6;
 1456989:                             _closure1_slot2 = r6;
 1456990:                             throw r5;
 1456991: case 284:
 1456992:                             r5 = 1;
 1456993:                             if(!(r3 !== r5)) { _fun35947_ip = 319; continue _fun35947 }
 1456994: case 291:
 1456995:                             if(!(r3 !== r4)) { _fun35947_ip = 307; continue _fun35947 }
 1456996: case 295:
 1456997:                             r3 = {'value': undefined, 'done': true};
 1456998:                             return r3;
 1456999: case 307:
 1457000:                             r3 = {'value': null, 'done': true};
 1457001:                             r3[0] = r0;
 1457002:                             return r3;
 1457003: case 319:
 1457004:                             throw r0;
 1457005: case 321:
 1457006:                             r0 = 3;
 1457007:                             r2 = r0;
 1457008:                             _closure1_slot2 = r0;
 1457009:                             r10 = 'Generator functions may not be called on executing generators';
 1457010:                             r0 = throwTypeError(r11);
 1457011:                         }
 1457012:                     };
 1457013:                     return r1;
 1457014:                 };
 1457015:                 r1 = this;
 1457016:                 r1 = r3.bind(r0)(r2, r1, r4);
 1457017:                 return r1;
 1457018:             };
 1457019:             var _closure0_slot11 = r5;
 1457020:             r5 = async function() { // Original name: getBatteryTemperatureUpdates, environment: r2
 1457021:                 r0 = undefined;
 1457022:                 r1 = undefined;
 1457023:                 r1 = arguments;
 1457024:                 r4 = r1;
 1457025:                 r3 = makeAsyncIterator;
 1457026:                 r2 = function* () { // Original name: ?anon_0_getBatteryTemperatureUpdates, environment: r1
 1457027:                     r0 = 0;
 1457028:                     var _closure1_slot1 = r0;
 1457029:                     var _closure1_slot2 = r0;
 1457030:                     r1 = function* () { // Original name: ?anon_0_getBatteryTemperatureUpdates, environment: r1
 1457031:                         _fun35948: for(var _fun35948_ip = 0; ; ) switch(_fun35948_ip) {
 1457032: case 0:
 1457033:                             r0 = _closure1_slot2;
 1457034:                             r2 = r0;
 1457035:                             r4 = 2;
 1457036:                             if(!(r0 !== r4)) { _fun35948_ip = 314; continue _fun35948 }
 1457037: case 20:
 1457038:                             r0 = arguments[1];
 1457039:                             r3 = arguments[0];
 1457040:                             r5 = r2;
 1457041:                             r6 = 3;
 1457042:                             if(!(r5 !== r6)) { _fun35948_ip = 277; continue _fun35948 }
 1457043: case 39: // try_start_0
 1457044:                             r2 = r4;
 1457045:                             _closure1_slot2 = r4;
 1457046:                             r7 = _closure1_slot1;
 1457047:                             r5 = 0;
 1457048:                             if(!(r5 !== r7)) { _fun35948_ip = 171; continue _fun35948 }
 1457049: case 56:
 1457050:                             r5 = 1;
 1457051:                             if(!(r3 !== r5)) { _fun35948_ip = 162; continue _fun35948 }
 1457052: case 63:
 1457053:                             if(!(r3 !== r4)) { _fun35948_ip = 143; continue _fun35948 }
 1457054: case 67:
 1457055:                             r5 = _closure1_slot0;
 1457056:                             _env_r5_slot0 = r0;
 1457057:                             r7 = _env_r5_slot0;
 1457058:                             r5 = null;
 1457059:                             if(!(r7 != r5)) { _fun35948_ip = 128; continue _fun35948 }
 1457060: case 85:
 1457061:                             r5 = _closure1_slot0;
 1457062:                             r7 = {'temperature': null};
 1457063:                             r5 = _env_r5_slot0;
 1457064:                             r5 = r5.temperature;
 1457065:                             r7[0] = r5;
 1457066:                             r2 = r6;
 1457067:                             _closure1_slot2 = r6;
 1457068: case 116: // try_end0
 1457069:                             r5 = {'value': null, 'done': true};
 1457070:                             r5[0] = r7;
 1457071:                             return r5;
 1457072: case 128: // try_start_1
 1457073:                             r2 = r6;
 1457074:                             _closure1_slot2 = r6;
 1457075: case 135: // try_end1
 1457076:                             r5 = {'value': null, 'done': true};
 1457077:                             return r5;
 1457078: case 143: // try_start_2
 1457079:                             r2 = r6;
 1457080:                             _closure1_slot2 = r6;
 1457081: case 150: // try_end2
 1457082:                             r5 = {'value': null, 'done': true};
 1457083:                             r5[0] = r0;
 1457084:                             return r5;
 1457085: case 162: // try_start_3
 1457086:                             r2 = r6;
 1457087:                             _closure1_slot2 = r6;
 1457088:                             throw r0;
 1457089: case 171:
 1457090:                             r5 = 1;
 1457091:                             if(!(r3 !== r5)) { _fun35948_ip = 257; continue _fun35948 }
 1457092: case 178:
 1457093:                             if(!(r3 !== r4)) { _fun35948_ip = 238; continue _fun35948 }
 1457094: case 182:
 1457095:                             var _closure1_slot0 = r7;
 1457096:                             r8 = undefined;
 1457097:                             var _closure2_slot0 = r8;
 1457098:                             r7 = _closure0_slot6;
 1457099:                             r7 = r7.getBatteryTemperature;
 1457100:                             r7 = r7.bind(r8)();
 1457101:                             _closure1_slot1 = r5;
 1457102:                             r2 = r5;
 1457103:                             _closure1_slot2 = r5;
 1457104: case 226: // try_end3
 1457105:                             r5 = {'value': null, 'done': false};
 1457106:                             r5[0] = r7;
 1457107:                             return r5;
~~~

### Function: getNetworkData
Occurrences: 0

No matching Original name marker found.

### Function: getWifiData
Occurrences: 0

No matching Original name marker found.

### Function: getWiFiData
Occurrences: 0

No matching Original name marker found.

### Function: getNetworkState
Occurrences: 0

No matching Original name marker found.

### Function: getUpdates
Occurrences: 1

#### Occurrence 1: line 1457825

~~~text
 1457817:             };
 1457818:             var _closure0_slot17 = r5;
 1457819:             r9 = global;
 1457820:             r10 = r9.Object;
 1457821:             r8 = r10.defineProperty;
 1457822:             r7 = '__esModule';
 1457823:             r5 = {'value': true};
 1457824:             r5 = r8.bind(r10)(r6, r7, r5);
 1457825:             r5 = function(a0, a1, a2) { // Original name: getUpdates, environment: r2
 1457826:                 _fun21685: for(var _fun21685_ip = 0; ; ) switch(_fun21685_ip) {
 1457827: case 0:
 1457828:                     r5 = a0;
 1457829:                     r2 = a1;
 1457830:                     r4 = r5.toLowerCase;
 1457831:                     r7 = r4.bind(r5)();
 1457832:                     r4 = 'battery';
 1457833:                     if(!(r7 !== r4)) { _fun21685_ip = 144; continue _fun21685 }
 1457834: case 26:
 1457835:                     r4 = 'battery temp';
 1457836:                     if(!(r7 !== r4)) { _fun21685_ip = 135; continue _fun21685 }
 1457837: case 34:
 1457838:                     r4 = 'brightness';
 1457839:                     if(!(r7 !== r4)) { _fun21685_ip = 126; continue _fun21685 }
 1457840: case 42:
 1457841:                     r4 = 'network';
 1457842:                     if(!(r7 !== r4)) { _fun21685_ip = 91; continue _fun21685 }
 1457843: case 50:
 1457844:                     r6 = 'wifi';
 1457845:                     r4 = undefined;
 1457846:                     r5 = r2;
 1457847:                     if(!(r7 === r6)) { _fun21685_ip = 151; continue _fun21685 }
 1457848: case 63:
 1457849:                     r6 = _closure0_slot11;
 1457850:                     r0 = 31000;
 1457851:                     r4 = r6;
 1457852:                     r5 = r2;
 1457853:                     if(!(r2 < r0)) { _fun21685_ip = 151; continue _fun21685 }
 1457854: case 83:
 1457855:                     r4 = r6;
 1457856:                     r5 = r0;
 1457857:                     _fun21685_ip = 151; continue _fun21685;
 1457858: case 91:
 1457859:                     r4 = _closure0_slot16;
 1457860:                     r8 = _closure0_slot2;
 1457861:                     r10 = r8.default;
 1457862:                     r9 = r10.configure;
 1457863:                     r8 = {'shouldFetchWiFiSSID': true};
 1457864:                     r8 = r9.bind(r10)(r8);
 1457865:                     r5 = r2;
 1457866:                     _fun21685_ip = 151; continue _fun21685;
 1457867: case 126:
 1457868:                     r4 = _closure0_slot15;
 1457869:                     r5 = r2;
 1457870:                     _fun21685_ip = 151; continue _fun21685;
 1457871: case 135:
 1457872:                     r4 = _closure0_slot12;
 1457873:                     r5 = r2;
 1457874:                     _fun21685_ip = 151; continue _fun21685;
 1457875: case 144:
 1457876:                     r4 = _closure0_slot13;
 1457877:                     r5 = r2;
 1457878: case 151:
 1457879:                     r6 = a2;
 1457880:                     var _closure1_slot0 = r7;
 1457881:                     var _closure1_slot1 = r6;
 1457882:                     var _closure1_slot2 = r4;
 1457883:                     r4 = async function() { // Original name: getValue, environment: r2
 1457884:                         r0 = undefined;
 1457885:                         r1 = undefined;
 1457886:                         r1 = arguments;
 1457887:                         r4 = r1;
 1457888:                         r3 = makeAsyncIterator;
 1457889:                         r2 = function* () { // Original name: ?anon_2_getValue, environment: r1
 1457890:                             r0 = 0;
 1457891:                             var _closure2_slot2 = r0;
 1457892:                             var _closure2_slot3 = r0;
 1457893:                             r1 = function* () { // Original name: ?anon_2_getValue, environment: r1
 1457894:                                 _fun38092: for(var _fun38092_ip = 0; ; ) switch(_fun38092_ip) {
 1457895: case 0:
 1457896:                                     r0 = _closure2_slot3;
 1457897:                                     r2 = r0;
 1457898:                                     r4 = 2;
 1457899:                                     if(!(r0 !== r4)) { _fun38092_ip = 432; continue _fun38092 }
 1457900: case 20:
 1457901:                                     r0 = arguments[1];
 1457902:                                     r3 = arguments[0];
 1457903:                                     r5 = r2;
 1457904:                                     r6 = 3;
 1457905:                                     if(!(r5 !== r6)) { _fun38092_ip = 395; continue _fun38092 }
 1457906: case 39: // try_start_0
 1457907:                                     r2 = r4;
 1457908:                                     _closure2_slot3 = r4;
 1457909:                                     r7 = _closure2_slot2;
 1457910:                                     r5 = 0;
 1457911:                                     if(!(r5 !== r7)) { _fun38092_ip = 255; continue _fun38092 }
 1457912: case 59:
 1457913:                                     r5 = 1;
 1457914:                                     if(!(r3 !== r5)) { _fun38092_ip = 246; continue _fun38092 }
 1457915: case 69:
 1457916:                                     if(!(r3 !== r4)) { _fun38092_ip = 227; continue _fun38092 }
 1457917: case 76:
 1457918:                                     r5 = _closure2_slot0;
 1457919:                                     _env_r5_slot1 = r0;
 1457920:                                     r8 = _env_r5_slot1;
 1457921:                                     r7 = null;
 1457922:                                     if(!(r8 !== r7)) { _fun38092_ip = 208; continue _fun38092 }
 1457923: case 94:
 1457924:                                     r7 = global;
 1457925:                                     r8 = r7.Array;
 1457926:                                     r7 = r8.isArray;
 1457927:                                     r5 = _env_r5_slot1;
 1457928:                                     r7 = r7.bind(r8)(r5);
 1457929:                                     r5 = _closure2_slot0;
 1457930:                                     if(r7) { _fun38092_ip = 170; continue _fun38092 }
 1457931: case 123:
 1457932:                                     r7 = _closure2_slot1;
 1457933:                                     r9 = _env_r7_slot1;
 1457934:                                     r8 = {'name': null, 'time': null, 'values': null};
 1457935:                                     r7 = _env_r7_slot0;
 1457936:                                     r8[0] = r7;
 1457937:                                     r7 = _env_r5_slot0;
 1457938:                                     r8[1] = r7;
 1457939:                                     r7 = _env_r5_slot1;
 1457940:                                     r8[2] = r7;
 1457941:                                     r7 = undefined;
 1457942:                                     r7 = r9.bind(r7)(r8);
 1457943:                                     _fun38092_ip = 189; continue _fun38092;
 1457944: case 170:
 1457945:                                     r8 = _env_r5_slot1;
 1457946:                                     r7 = r8.forEach;
 1457947:                                     r5 = function(a0) {
 1457948:                                         r2 = _env_r3_slot1;
 1457949:                                         r1 = {'name': null, 'time': null, 'values': null};
 1457950:                                         r3 = _env_r3_slot0;
 1457951:                                         r1[0] = r3;
 1457952:                                         r0 = _env_r3_slot0;
 1457953:                                         r1[1] = r0;
 1457954:                                         r3 = a0;
 1457955:                                         r1[2] = r3;
 1457956:                                         r0 = undefined;
 1457957:                                         r1 = r2.bind(r0)(r1);
 1457958:                                         return r0;
 1457959:                                     };
 1457960:                                     r5 = r7.bind(r8)(r5);
 1457961: case 189:
 1457962:                                     r2 = r6;
 1457963:                                     _closure2_slot3 = r6;
 1457964: case 196: // try_end0
 1457965:                                     r5 = {'value': undefined, 'done': true};
 1457966:                                     return r5;
 1457967: case 208: // try_start_1
 1457968:                                     r2 = r6;
 1457969:                                     _closure2_slot3 = r6;
 1457970: case 215: // try_end1
 1457971:                                     r5 = {'value': undefined, 'done': true};
 1457972:                                     return r5;
 1457973: case 227: // try_start_2
 1457974:                                     r2 = r6;
 1457975:                                     _closure2_slot3 = r6;
 1457976: case 234: // try_end2
 1457977:                                     r5 = {'value': null, 'done': true};
 1457978:                                     r5[0] = r0;
 1457979:                                     return r5;
 1457980: case 246: // try_start_3
 1457981:                                     r2 = r6;
 1457982:                                     _closure2_slot3 = r6;
 1457983:                                     throw r0;
 1457984: case 255:
 1457985:                                     r5 = 1;
 1457986:                                     if(!(r3 !== r5)) { _fun38092_ip = 375; continue _fun38092 }
 1457987: case 262:
 1457988:                                     if(!(r3 !== r4)) { _fun38092_ip = 356; continue _fun38092 }
 1457989: case 266:
 1457990:                                     var _closure2_slot1 = r7;
 1457991:                                     var _closure2_slot0 = r10;
 1457992:                                     r8 = undefined;
 1457993:                                     var _closure2_slot0 = r8;
 1457994:                                     var _closure2_slot1 = r8;
 1457995:                                     r9 = global;
 1457996:                                     r11 = r9.Date;
 1457997:                                     r9 = r11.now;
 1457998:                                     r11 = r9.bind(r11)();
 1457999:                                     r9 = 1000000;
 1458000:                                     r9 = r11 * r9;
 1458001:                                     _closure2_slot0 = r9;
 1458002:                                     r7 = _closure1_slot2;
 1458003:                                     r7 = r7.bind(r8)();
 1458004:                                     _closure2_slot2 = r5;
 1458005:                                     r2 = r5;
 1458006:                                     _closure2_slot3 = r5;
 1458007: case 344: // try_end3
 1458008:                                     r5 = {'value': null, 'done': false};
 1458009:                                     r5[0] = r7;
 1458010:                                     return r5;
 1458011: case 356: // try_start_4
 1458012:                                     r2 = r6;
 1458013:                                     _closure2_slot3 = r6;
 1458014: case 363: // try_end4
 1458015:                                     r5 = {'value': null, 'done': true};
 1458016:                                     r5[0] = r0;
 1458017:                                     return r5;
 1458018: case 375: // try_start_5
 1458019:                                     r2 = r6;
 1458020:                                     _closure2_slot3 = r6;
 1458021:                                     throw r0;
 1458022: case 384: // try_end5 // catch_target0 // catch_target1 // catch_target2 // catch_target3 // catch_target4 // catch_target5
 1458023:                                     CatchBlockStart(arg_register=5);
 1458024:                                     r2 = r6;
 1458025:                                     _closure2_slot3 = r6;
 1458026:                                     throw r5;
 1458027: case 395:
 1458028:                                     r5 = 1;
 1458029:                                     if(!(r3 !== r5)) { _fun38092_ip = 430; continue _fun38092 }
 1458030: case 402:
 1458031:                                     if(!(r3 !== r4)) { _fun38092_ip = 418; continue _fun38092 }
 1458032: case 406:
 1458033:                                     r3 = {'value': undefined, 'done': true};
 1458034:                                     return r3;
 1458035: case 418:
 1458036:                                     r3 = {'value': null, 'done': true};
 1458037:                                     r3[0] = r0;
 1458038:                                     return r3;
 1458039: case 430:
 1458040:                                     throw r0;
 1458041: case 432:
 1458042:                                     r0 = 3;
 1458043:                                     r2 = r0;
 1458044:                                     _closure2_slot3 = r0;
 1458045:                                     r12 = 'Generator functions may not be called on executing generators';
~~~

### Function: useNetInfo
Occurrences: 2

#### Occurrence 1: line 647268

~~~text
  647260: case 28:
  647261:                             r0 = undefined;
  647262:                             return r0;
  647263:                         }
  647264:                     };
  647265:                     return r0;
  647266:                 }
  647267:             };
  647268:             r5 = function(a0) { // Original name: useNetInfo, environment: r3
  647269:                 _fun14997: for(var _fun14997_ip = 0; ; ) switch(_fun14997_ip) {
  647270: case 0:
  647271:                     r4 = a0;
  647272:                     if(!r4) { _fun14997_ip = 110; continue _fun14997 }
  647273: case 9:
  647274:                     r3 = {};
  647275:                     r5 = _closure0_slot2;
  647276:                     r9 = r5.default;
  647277:                     r10 = r3;
  647278:                     r5 = copyDataProperties(r11, r10);
  647279:                     r10 = r3;
  647280:                     r9 = r4;
  647281:                     r4 = copyDataProperties(r11, r10);
  647282:                     _closure0_slot6 = r3;
  647283:                     r4 = _closure0_slot7;
  647284:                     if(!r4) { _fun14997_ip = 110; continue _fun14997 }
  647285: case 48:
  647286:                     r3 = r4.tearDown;
  647287:                     r3 = r3.bind(r4)();
  647288:                     r3 = _closure0_slot8;
  647289:                     if(!(typeof r3 !== 'object')) { _fun14997_ip = 78; continue _fun14997 }
  647290: case 70:
  647291:                     r10 = 'Trying to call a non-function';
  647292:                     r3 = throwTypeError(r11);
  647293: case 78:
  647294:                     r3 = _closure0_slot3;
  647295:                     r5 = r3.default;
  647296:                     r10 = _closure0_slot6;
  647297:                     r4 = Object.create(r5.prototype);
  647298:                     r11 = r4;
  647299:                     r3 = new r12[r5](r11, r10);
  647300:                     r3 = r3 instanceof Object ? r3 : r4;
  647301:                     _closure0_slot7 = r3;
  647302: case 110:
  647303:                     r5 = _closure0_slot1;
  647304:                     r4 = r5.useState;
  647305:                     r3 = {'type': null, 'isConnected': null, 'isInternetReachable': null, 'details': null};
  647306:                     r6 = _closure0_slot5;
  647307:                     r6 = r6.NetInfoStateType;
  647308:                     r6 = r6.unknown;
  647309:                     r3[0] = r6;
  647310:                     r1 = undefined;
  647311:                     r3 = r4.bind(r1)(r3);
  647312:                     r4 = r3;
  647313:                     r6 = r4[Symbol.iterator];
  647314:                     r4 = r6().next;
  647315:                     r3 = r4;
  647316:                     r7 = r3().value;
  647317:                     r3 = r6;
  647318:                     r0 = r3 === r1;
  647319:                     r3 = undefined;
  647320:                     if(r0) { _fun14997_ip = 180; continue _fun14997 }
  647321: case 177:
  647322:                     r3 = r7;
  647323: case 180:
  647324:                     r7 = undefined;
  647325:                     if(r0) { _fun14997_ip = 210; continue _fun14997 }
  647326: case 185:
  647327:                     r4 = r4().value;
  647328:                     r8 = r6;
  647329:                     r2 = r8 === r1;
  647330:                     r7 = undefined;
  647331:                     r0 = r2;
  647332:                     if(r2) { _fun14997_ip = 210; continue _fun14997 }
  647333: case 204:
  647334:                     r7 = r4;
  647335:                     r0 = r2;
  647336: case 210:
  647337:                     var _closure1_slot0 = r7;
  647338:                     if(r0) { _fun14997_ip = 223; continue _fun14997 }
  647339: case 220:
  647340:                     r6.return();
  647341: case 223:
  647342:                     r6 = r5.useEffect;
  647343:                     r5 = new Array(0);
  647344:                     r4 = function() { // Environment: r4
  647345:                         _fun26023: for(var _fun26023_ip = 0; ; ) switch(_fun26023_ip) {
  647346: case 0:
  647347:                             r4 = _closure1_slot0;
  647348:                             var _closure1_slot0 = r4;
  647349:                             r3 = _closure0_slot7;
  647350:                             if(r3) { _fun26023_ip = 83; continue _fun26023 }
  647351: case 28:
  647352:                             r0 = _closure0_slot8;
  647353:                             if(!(typeof r0 !== 'object')) { _fun26023_ip = 48; continue _fun26023 }
  647354: case 40:
  647355:                             r7 = 'Trying to call a non-function';
  647356:                             r0 = throwTypeError(r8);
  647357: case 48:
  647358:                             r0 = _closure0_slot3;
  647359:                             r6 = r0.default;
  647360:                             r7 = _closure0_slot6;
~~~

#### Occurrence 2: line 647399

~~~text
  647391:                             };
  647392:                             return r0;
  647393:                         }
  647394:                     };
  647395:                     r4 = r6.bind(r1)(r4, r5);
  647396:                     return r3;
  647397:                 }
  647398:             };
  647399:             r4 = function() { // Original name: useNetInfoInstance, environment: r3
  647400:                 _fun14998: for(var _fun14998_ip = 0; ; ) switch(_fun14998_ip) {
  647401: case 0:
  647402:                     r10 = arguments[0];
  647403:                     r1 = undefined;
  647404:                     if(!(r10 === r1)) { _fun14998_ip = 11; continue _fun14998 }
  647405: case 9:
  647406:                     r10 = false;
  647407: case 11:
  647408:                     var _closure1_slot0 = r10;
  647409:                     r6 = arguments[1];
  647410:                     var _closure1_slot1 = r6;
  647411:                     var _closure1_slot2 = r1;
  647412:                     var _closure1_slot3 = r1;
  647413:                     var _closure1_slot4 = r1;
  647414:                     r4 = _closure0_slot1;
  647415:                     r5 = r4.useState;
  647416:                     r7 = r5.bind(r1)();
  647417:                     r11 = r7;
  647418:                     r5 = r11[Symbol.iterator];
  647419:                     r11 = r5().next;
  647420:                     r7 = r11;
  647421:                     r8 = r7().value;
  647422:                     r7 = r5;
  647423:                     r0 = r7 === r1;
  647424:                     r7 = undefined;
  647425:                     if(r0) { _fun14998_ip = 81; continue _fun14998 }
  647426: case 78:
  647427:                     r7 = r8;
  647428: case 81:
  647429:                     _closure1_slot2 = r7;
  647430:                     r8 = undefined;
  647431:                     if(r0) { _fun14998_ip = 115; continue _fun14998 }
  647432: case 90:
  647433:                     r11 = r11().value;
  647434:                     r12 = r5;
  647435:                     r2 = r12 === r1;
  647436:                     r8 = undefined;
  647437:                     r0 = r2;
  647438:                     if(r2) { _fun14998_ip = 115; continue _fun14998 }
  647439: case 109:
  647440:                     r8 = r11;
  647441:                     r0 = r2;
  647442: case 115:
  647443:                     _closure1_slot3 = r8;
  647444:                     if(r0) { _fun14998_ip = 125; continue _fun14998 }
  647445: case 122:
  647446:                     r5.return();
  647447: case 125:
  647448:                     r8 = r4.useState;
  647449:                     r5 = {'type': null, 'isConnected': null, 'isInternetReachable': null, 'details': null};
  647450:                     r9 = _closure0_slot5;
  647451:                     r9 = r9.NetInfoStateType;
  647452:                     r9 = r9.unknown;
  647453:                     r5[0] = r9;
  647454:                     r5 = r8.bind(r1)(r5);
  647455:                     r11 = r5;
  647456:                     r8 = r11[Symbol.iterator];
  647457:                     r11 = r8().next;
  647458:                     r5 = r11;
  647459:                     r9 = r5().value;
  647460:                     r5 = r8;
  647461:                     r0 = r5 === r1;
  647462:                     r5 = undefined;
  647463:                     if(r0) { _fun14998_ip = 189; continue _fun14998 }
  647464: case 186:
  647465:                     r5 = r9;
  647466: case 189:
  647467:                     r9 = undefined;
  647468:                     if(r0) { _fun14998_ip = 219; continue _fun14998 }
  647469: case 194:
  647470:                     r11 = r11().value;
  647471:                     r12 = r8;
  647472:                     r2 = r12 === r1;
  647473:                     r9 = undefined;
  647474:                     r0 = r2;
  647475:                     if(r2) { _fun14998_ip = 219; continue _fun14998 }
  647476: case 213:
  647477:                     r9 = r11;
  647478:                     r0 = r2;
  647479: case 219:
  647480:                     _closure1_slot4 = r9;
  647481:                     if(r0) { _fun14998_ip = 229; continue _fun14998 }
  647482: case 226:
  647483:                     r8.return();
  647484: case 229:
  647485:                     r9 = r4.useEffect;
  647486:                     r8 = new Array(2);
  647487:                     r8[0] = r10;
  647488:                     r8[1] = r6;
  647489:                     r6 = function() { // Environment: r3
  647490:                         _fun26024: for(var _fun26024_ip = 0; ; ) switch(_fun26024_ip) {
  647491: case 0:
~~~

### Function: reScanAndLoadWifiList
Occurrences: 0

No matching Original name marker found.

### Function: startScan
Occurrences: 1

#### Occurrence 1: line 651861

~~~text
  651853:             var _closure0_slot24 = r7;
  651854:             r7 = function() { // Original name: clearSensors, environment: r6
  651855:                 r2 = {};
  651856:                 _closure0_slot18 = r2;
  651857:                 r0 = undefined;
  651858:                 return r0;
  651859:             };
  651860:             var _closure0_slot25 = r7;
  651861:             r7 = async function(a0, a1, a2, a3, a4, a5) { // Original name: startScan, environment: r6
  651862:                 r0 = undefined;
  651863:                 r1 = undefined;
  651864:                 r1 = arguments;
  651865:                 r4 = r1;
  651866:                 r3 = makeAsyncIterator;
  651867:                 r2 = function* (a0, a1, a2, a3, a4, a5) { // Original name: ?anon_0_startScan, environment: r1
  651868:                     r2 = a0;
  651869:                     var _closure1_slot0 = r2;
  651870:                     r2 = a1;
  651871:                     var _closure1_slot1 = r2;
  651872:                     r2 = a2;
  651873:                     var _closure1_slot2 = r2;
  651874:                     r2 = a3;
  651875:                     var _closure1_slot3 = r2;
  651876:                     r2 = a4;
  651877:                     var _closure1_slot4 = r2;
  651878:                     r2 = a5;
  651879:                     var _closure1_slot5 = r2;
  651880:                     r2 = arguments[6];
  651881:                     var _closure1_slot6 = r2;
  651882:                     r0 = 0;
  651883:                     var _closure1_slot11 = r0;
  651884:                     var _closure1_slot12 = r0;
  651885:                     var _closure1_slot10 = r0;
  651886:                     r1 = function* (a0, a1, a2, a3, a4, a5) { // Original name: ?anon_0_startScan, environment: r1
  651887:                         _fun32767: for(var _fun32767_ip = 0; ; ) switch(_fun32767_ip) {
  651888: case 0:
  651889:                             r0 = _closure1_slot12;
  651890:                             r2 = r0;
  651891:                             r4 = 2;
  651892:                             if(!(r0 !== r4)) { _fun32767_ip = 773; continue _fun32767 }
  651893: case 20:
  651894:                             r0 = a1;
  651895:                             r3 = a0;
  651896:                             r18 = r2;
  651897:                             r7 = 3;
  651898:                             r17 = 0;
  651899:                             r16 = undefined;
  651900:                             r5 = 1;
  651901:                             r15 = false;
  651902:                             r13 = global;
  651903:                             r12 = '[startScan] ble error thrown';
  651904:                             r11 = null;
  651905:                             r10 = true;
  651906:                             r9 = 4;
  651907:                             r8 = 100;
  651908:                             if(!(r18 !== r7)) { _fun32767_ip = 739; continue _fun32767 }
  651909: case 67: // try_start_0
  651910:                             r2 = r4;
  651911:                             _closure1_slot12 = r4;
  651912:                             r18 = _closure1_slot11;
  651913:                             if(!(r17 !== r18)) { _fun32767_ip = 597; continue _fun32767 }
  651914: case 85:
  651915:                             if(!(r5 !== r18)) { _fun32767_ip = 522; continue _fun32767 }
  651916: case 92:
  651917:                             if(!(r4 !== r18)) { _fun32767_ip = 442; continue _fun32767 }
  651918: case 99:
  651919:                             if(!(r7 !== r18)) { _fun32767_ip = 146; continue _fun32767 }
  651920: case 103:
  651921:                             if(!(r3 !== r5)) { _fun32767_ip = 137; continue _fun32767 }
  651922: case 107:
  651923:                             if(!(r3 === r4)) { _fun32767_ip = 404; continue _fun32767 }
  651924: case 114:
  651925:                             _closure1_slot10 = r17;
  651926:                             r2 = r7;
  651927:                             _closure1_slot12 = r7;
  651928: case 125: // try_end0
  651929:                             r18 = {'value': null, 'done': true};
  651930:                             r18[0] = r0;
  651931:                             return r18;
  651932: case 137: // try_start_1
  651933:                             r2 = r7;
  651934:                             _closure1_slot12 = r7;
  651935:                             throw r0;
  651936: case 146:
  651937:                             if(!(r3 !== r5)) { _fun32767_ip = 433; continue _fun32767 }
  651938: case 153:
  651939:                             if(!(r3 !== r4)) { _fun32767_ip = 410; continue _fun32767 }
  651940: case 160:
  651941:                             r18 = _closure1_slot7;
  651942:                             _env_r18_slot7 = r0;
  651943:                             r19 = _env_r18_slot7;
  651944:                             if(r19) { _fun32767_ip = 211; continue _fun32767 }
  651945: case 175:
  651946:                             r19 = _env_r18_slot1;
  651947:                             if(!(r19 != r11)) { _fun32767_ip = 188; continue _fun32767 }
  651948: case 183:
  651949:                             r19 = r19.bind(r16)(r15);
  651950: case 188:
  651951:                             _closure1_slot10 = r17;
  651952:                             r2 = r7;
  651953:                             _closure1_slot12 = r7;
  651954: case 199: // try_end1
  651955:                             r19 = {'value': undefined, 'done': true};
  651956:                             return r19;
  651957: case 211: // try_start_2
  651958:                             r19 = _env_r18_slot0;
  651959:                             if(r19) { _fun32767_ip = 404; continue _fun32767 }
  651960: case 221:
  651961:                             r18 = _env_r18_slot5;
  651962:                             if(!(!(r18 < r8))) { _fun32767_ip = 247; continue _fun32767 }
  651963: case 229:
  651964:                             r19 = _closure1_slot7;
  651965:                             r18 = _closure1_slot8;
  651966:                             r19 = _env_r19_slot5;
  651967:                             _env_r18_slot51 = r19;
  651968:                             _fun32767_ip = 258; continue _fun32767;
  651969: case 247:
  651970:                             r19 = _closure1_slot8;
  651971:                             _env_r19_slot51 = r8;
  651972:                             r18 = r19;
  651973: case 258:
  651974:                             r18 = _env_r18_slot11;
  651975:                             if(!(r18 != r11)) { _fun32767_ip = 295; continue _fun32767 }
  651976: case 266:
  651977:                             r19 = _closure1_slot7;
  651978:                             r18 = _closure1_slot8;
  651979:                             r20 = _env_r18_slot11;
  651980:                             r19 = _env_r19_slot1;
  651981:                             if(!(r20 !== r19)) { _fun32767_ip = 295; continue _fun32767 }
  651982: case 286:
  651983:                             r18 = _env_r18_slot11;
  651984:                             r18 = r18.bind(r16)(r15);
  651985: case 295:
  651986:                             r18 = _closure1_slot7;
  651987:                             r19 = _closure1_slot8;
  651988:                             r20 = _env_r18_slot1;
  651989:                             _env_r19_slot11 = r20;
  651990:                             r20 = _env_r18_slot4;
  651991:                             _env_r19_slot10 = r20;
  651992:                             r20 = _env_r18_slot2;
  651993:                             _env_r19_slot16 = r20;
  651994:                             r20 = _env_r18_slot6;
  651995:                             _env_r19_slot17 = r20;
  651996:                             r20 = _env_r18_slot3;
  651997:                             _env_r19_slot22 = r20;
  651998:                             r20 = _env_r18_slot4;
  651999:                             r20 = r20 != r11;
  652000:                             _env_r19_slot20 = r20;
  652001:                             _env_r19_slot21 = r10;
  652002:                             r20 = _env_r18_slot1;
  652003:                             r20 = r20.bind(r16)(r10);
  652004:                             r19 = _env_r19_slot30;
  652005:                             r18 = _env_r18_slot3;
  652006:                             r19 = r19.bind(r17)(r18);
  652007:                             _closure1_slot11 = r9;
  652008:                             r2 = r5;
  652009:                             _closure1_slot12 = r5;
  652010: case 392: // try_end2
  652011:                             r18 = {'value': null, 'done': false};
  652012:                             r18[0] = r19;
  652013:                             return r18;
  652014: case 404: // try_start_3
  652015:                             _closure1_slot10 = r17;
  652016:                             _fun32767_ip = 503; continue _fun32767;
  652017: case 410:
  652018:                             _closure1_slot10 = r17;
  652019:                             r2 = r7;
  652020:                             _closure1_slot12 = r7;
  652021: case 421: // try_end3
  652022:                             r18 = {'value': null, 'done': true};
  652023:                             r18[0] = r0;
  652024:                             return r18;
  652025: case 433: // try_start_4
  652026:                             r2 = r7;
  652027:                             _closure1_slot12 = r7;
  652028:                             throw r0;
  652029: case 442:
  652030:                             r18 = _closure1_slot7;
  652031:                             r19 = _closure1_slot8;
  652032:                             r20 = _closure1_slot9;
  652033:                             r6 = r20;
  652034:                             _closure1_slot10 = r17;
  652035:                             _env_r18_slot8 = r20;
  652036:                             r22 = r13.console;
  652037:                             r21 = r22.error;
  652038:                             r20 = _env_r18_slot8;
  652039:                             r20 = r21.bind(r22)(r12, r20);
  652040:                             _env_r19_slot20 = r15;
  652041:                             _env_r19_slot21 = r15;
  652042:                             r18 = _env_r18_slot1;
  652043:                             r18 = r18.bind(r16)(r15);
  652044: case 503:
  652045:                             r2 = r7;
  652046:                             _closure1_slot12 = r7;
  652047: case 510: // try_end4
  652048:                             r18 = {'value': undefined, 'done': true};
  652049:                             return r18;
  652050: case 522: // try_start_5
  652051:                             if(!(r3 !== r5)) { _fun32767_ip = 588; continue _fun32767 }
~~~

### Function: setSensorEnabled
Occurrences: 3

#### Occurrence 1: line 570197

~~~text
  570189:                     if(!(r3 == r1)) { _fun13677_ip = 38; continue _fun13677 }
  570190: case 36:
  570191:                     r3 = 0;
  570192: case 38:
  570193:                     return r3;
  570194:                 }
  570195:             };
  570196:             r6['getSensorUnits'] = r11;
  570197:             r11 = function(a0, a1, a2) { // Original name: setSensorEnabled, environment: r3
  570198:                 _fun13678: for(var _fun13678_ip = 0; ; ) switch(_fun13678_ip) {
  570199: case 0:
  570200:                     r8 = a0;
  570201:                     r7 = a1;
  570202:                     r2 = a2;
  570203:                     r4 = r7.startsWith;
  570204:                     r3 = 'bluetooth-';
  570205:                     r3 = r4.bind(r7)(r3);
  570206:                     if(r3) { _fun13678_ip = 83; continue _fun13678 }
  570207: case 26:
  570208:                     r3 = {'sensorState': null};
  570209:                     r4 = {};
  570210:                     r9 = r8.sensorState;
  570211:                     r10 = r4;
  570212:                     r5 = copyDataProperties(r11, r10);
  570213:                     r5 = {};
  570214:                     r6 = r8.sensorState;
  570215:                     r9 = r6[r7];
  570216:                     r10 = r5;
  570217:                     r6 = copyDataProperties(r11, r10);
  570218:                     r5['enabled'] = r2;
  570219:                     r4[7] = r5;
  570220:                     r3[0] = r4;
  570221:                     return r3;
  570222: case 83:
  570223:                     r3 = r7.substring;
  570224:                     r0 = 10;
  570225:                     r5 = r3.bind(r7)(r0);
  570226:                     r4 = {};
  570227:                     r6 = r8.persistedBluetoothPeripherals;
  570228:                     if(r2) { _fun13678_ip = 167; continue _fun13678 }
  570229: case 108:
  570230:                     r2 = r6;
  570231:                     if(r6) { _fun13678_ip = 116; continue _fun13678 }
  570232: case 114:
  570233:                     r2 = {};
  570234: case 116:
  570235:                     r10 = r4;
  570236:                     r9 = r2;
  570237:                     r2 = copyDataProperties(r11, r10);
  570238:                     r1 = delete r4[r5];
  570239:                     r3 = {};
  570240:                     r9 = r8.sensorState;
  570241:                     r10 = r3;
  570242:                     r2 = copyDataProperties(r11, r10);
  570243:                     r1 = delete r3[r7];
  570244:                     r2 = {'sensorState': null, 'persistedBluetoothPeripherals': null};
  570245:                     r2[0] = r3;
  570246:                     r2[1] = r4;
  570247:                     _fun13678_ip = 273; continue _fun13678;
  570248: case 167:
  570249:                     if(r6) { _fun13678_ip = 172; continue _fun13678 }
  570250: case 170:
  570251:                     r6 = {};
  570252: case 172:
  570253:                     r10 = r4;
  570254:                     r9 = r6;
  570255:                     r6 = copyDataProperties(r11, r10);
  570256:                     r3 = _closure0_slot38;
  570257:                     r3 = r3.getPeripheral;
  570258:                     r1 = undefined;
  570259:                     r3 = r3.bind(r1)(r5);
  570260:                     if(!r3) { _fun13678_ip = 209; continue _fun13678 }
  570261: case 205:
  570262:                     r4[r5] = r3;
  570263: case 209:
  570264:                     r3 = {'sensorState': null, 'persistedBluetoothPeripherals': null};
  570265:                     r5 = {};
  570266:                     r9 = r8.sensorState;
  570267:                     r10 = r5;
  570268:                     r6 = copyDataProperties(r11, r10);
  570269:                     r6 = {};
  570270:                     r8 = r8.sensorState;
  570271:                     r9 = r8[r7];
  570272:                     r10 = r6;
  570273:                     r8 = copyDataProperties(r11, r10);
  570274:                     r1 = true;
  570275:                     r6['enabled'] = r1;
  570276:                     r5[7] = r6;
  570277:                     r3[0] = r5;
  570278:                     r3[1] = r4;
  570279:                     r2 = r3;
  570280: case 273:
  570281:                     return r2;
  570282:                 }
  570283:             };
  570284:             r6['setSensorEnabled'] = r11;
  570285:             r11 = function(a0, a1, a2) { // Original name: setSensorSpeed
  570286:                 r1 = a0;
  570287:                 var _closure0_slot0 = r1;
  570288:                 r3 = a1;
  570289:                 r1 = a2;
~~~

#### Occurrence 2: line 1166423

~~~text
 1166415:                         r2[1] = r1;
 1166416:                         r7 = _closure0_slot6;
 1166417:                         r9 = r7.getSensorEnabled;
 1166418:                         r8 = _closure1_slot4;
 1166419:                         r7 = r1.title;
 1166420:                         r0 = undefined;
 1166421:                         r7 = r9.bind(r0)(r8, r7);
 1166422:                         r2[2] = r7;
 1166423:                         r6 = function(a0) { // Original name: setSensorEnabled, environment: r6
 1166424:                             _fun35208: for(var _fun35208_ip = 0; ; ) switch(_fun35208_ip) {
 1166425: case 0:
 1166426:                                 r7 = a0;
 1166427:                                 var _closure3_slot0 = r7;
 1166428:                                 r6 = _closure0_slot6;
 1166429:                                 r10 = r6.isFusionGuardedSensor;
 1166430:                                 r5 = _closure1_slot4;
 1166431:                                 r2 = _closure2_slot0;
 1166432:                                 r9 = r2.title;
 1166433:                                 r0 = undefined;
 1166434:                                 r9 = r10.bind(r0)(r5, r9);
 1166435:                                 if(r9) { _fun35208_ip = 123; continue _fun35208 }
 1166436: case 53:
 1166437:                                 r10 = _closure1_slot5;
 1166438:                                 r9 = function(a0) { // Environment: r1
 1166439:                                     r1 = _closure0_slot6;
 1166440:                                     r4 = r1.setSensorEnabled;
 1166441:                                     r1 = _closure2_slot0;
 1166442:                                     r3 = r1.title;
 1166443:                                     r2 = _closure3_slot0;
 1166444:                                     r0 = undefined;
 1166445:                                     r1 = a0;
 1166446:                                     r1 = r4.bind(r0)(r1, r3, r2);
 1166447:                                     return r1;
 1166448:                                 };
 1166449:                                 r9 = r10.bind(r0)(r9);
 1166450:                                 if(!r7) { _fun35208_ip = 83; continue _fun35208 }
 1166451: case 70:
 1166452:                                 r10 = r2.title;
 1166453:                                 r9 = 'Bluetooth';
 1166454:                                 if(!(r10 !== r9)) { _fun35208_ip = 85; continue _fun35208 }
 1166455: case 83:
 1166456:                                 return r0;
 1166457: case 85:
 1166458:                                 r8 = _closure0_slot10;
 1166459:                                 r11 = r8.subscriptionNag;
 1166460:                                 r15 = _closure1_slot0;
 1166461:                                 r12 = 'Upgrade to unlock recording all Bluetooth sensors. Your Study participants will inherit this for free for recordings they perform for your Study.';
 1166462:                                 r13 = 'All Bluetooth Sensors';
 1166463:                                 r14 = function() { // Environment: r4
 1166464:                                     r2 = _closure1_slot5;
 1166465:                                     r0 = undefined;
 1166466:                                     r1 = function(a0) { // Environment: r1
 1166467:                                         r2 = _closure0_slot6;
 1166468:                                         r4 = r2.setSensorEnabled;
 1166469:                                         r2 = _closure2_slot0;
 1166470:                                         r3 = r2.title;
 1166471:                                         r0 = false;
 1166472:                                         r1 = undefined;
 1166473:                                         r2 = a0;
 1166474:                                         r2 = r4.bind(r1)(r2, r3, r0);
 1166475:                                         return r2;
 1166476:                                     };
 1166477:                                     r1 = r2.bind(r0)(r1);
 1166478:                                     return r1;
 1166479:                                 };
 1166480:                                 r17 = undefined;
 1166481:                                 r16 = r5;
 1166482:                                 r4 = r18[r11](r17, r16, r15, r14, r13, r12);
 1166483:                                 return r0;
 1166484: case 123:
 1166485:                                 r4 = r6.checkFusionRequirements;
 1166486:                                 r3 = _closure1_slot5;
 1166487:                                 r6 = r6.setSensorEnabled;
 1166488:                                 r2 = r2.title;
 1166489:                                 r14 = r6.bind(r0)(r5, r2, r7);
 1166490:                                 r13 = function() { // Environment: r1
 1166491:                                     r2 = _closure1_slot5;
 1166492:                                     r0 = undefined;
 1166493:                                     r1 = function(a0) { // Environment: r1
 1166494:                                         r1 = _closure0_slot6;
 1166495:                                         r4 = r1.setSensorEnabled;
 1166496:                                         r1 = _closure2_slot0;
 1166497:                                         r3 = r1.title;
 1166498:                                         r2 = _closure3_slot0;
 1166499:                                         r0 = undefined;
 1166500:                                         r1 = a0;
 1166501:                                         r1 = r4.bind(r0)(r1, r3, r2);
 1166502:                                         return r1;
 1166503:                                     };
 1166504:                                     r1 = r2.bind(r0)(r1);
 1166505:                                     return r1;
 1166506:                                 };
 1166507:                                 r17 = undefined;
 1166508:                                 r16 = r5;
 1166509:                                 r15 = r3;
 1166510:                                 r1 = r18[r4](r17, r16, r15, r14, r13);
 1166511:                                 return r0;
 1166512:                             }
 1166513:                         };
 1166514:                         r2[3] = r6;
 1166515:                         r5 = _closure1_slot3;
~~~

#### Occurrence 3: line 1448993

~~~text
 1448985:                             r15 = r8.title;
 1448986:                             r14 = r15.toLowerCase;
 1448987:                             r16 = r14.bind(r15)();
 1448988:                             r15 = r16.startsWith;
 1448989:                             r14 = 'bluetooth';
 1448990:                             r13 = r15.bind(r16)(r14);
 1448991: case 248:
 1448992:                             r4[3] = r13;
 1448993:                             r13 = function(a0) { // Original name: setSensorEnabled, environment: r10
 1448994:                                 _fun35899: for(var _fun35899_ip = 0; ; ) switch(_fun35899_ip) {
 1448995: case 0:
 1448996:                                     r8 = a0;
 1448997:                                     var _closure3_slot0 = r8;
 1448998:                                     r3 = _closure1_slot10;
 1448999:                                     if(!r3) { _fun35899_ip = 61; continue _fun35899 }
 1449000: case 23:
 1449001:                                     r3 = _closure2_slot0;
 1449002:                                     r6 = r3.title;
 1449003:                                     r3 = r6.toLowerCase;
 1449004:                                     r7 = r3.bind(r6)();
 1449005:                                     r6 = r7.startsWith;
 1449006:                                     r3 = 'bluetooth';
 1449007:                                     r3 = r6.bind(r7)(r3);
 1449008:                                     if(r3) { _fun35899_ip = 586; continue _fun35899 }
 1449009: case 61:
 1449010:                                     r7 = _closure0_slot38;
 1449011:                                     r11 = r7.isFusionGuardedSensor;
 1449012:                                     r6 = _closure1_slot23;
 1449013:                                     r3 = _closure2_slot0;
 1449014:                                     r10 = r3.title;
 1449015:                                     r1 = undefined;
 1449016:                                     r10 = r11.bind(r1)(r6, r10);
 1449017:                                     if(r10) { _fun35899_ip = 539; continue _fun35899 }
 1449018: case 101:
 1449019:                                     r11 = r3.title;
 1449020:                                     r10 = r11.startsWith;
 1449021:                                     r12 = 'bluetooth';
 1449022:                                     r11 = r10.bind(r11)(r12);
 1449023:                                     r10 = 0;
 1449024:                                     if(!r11) { _fun35899_ip = 158; continue _fun35899 }
 1449025: case 125:
 1449026:                                     r11 = _closure1_slot60;
 1449027:                                     r11 = r11[r0];
 1449028:                                     r14 = r11.data;
 1449029:                                     r13 = r14.filter;
 1449030:                                     r11 = function(a0) { // Environment: r4
 1449031:                                         _fun38079: for(var _fun38079_ip = 0; ; ) switch(_fun38079_ip) {
 1449032: case 0:
 1449033:                                             r2 = a0;
 1449034:                                             r1 = _closure0_slot38;
 1449035:                                             r4 = r1.getSensorEnabled;
 1449036:                                             r3 = _closure1_slot23;
 1449037:                                             r1 = r2.title;
 1449038:                                             r0 = undefined;
 1449039:                                             r1 = r4.bind(r0)(r3, r1);
 1449040:                                             if(!r1) { _fun38079_ip = 58; continue _fun38079 }
 1449041: case 39:
 1449042:                                             r4 = r2.title;
 1449043:                                             r3 = r4.startsWith;
 1449044:                                             r2 = 'bluetooth';
 1449045:                                             r1 = r3.bind(r4)(r2);
 1449046: case 58:
 1449047:                                             return r1;
 1449048:                                         }
 1449049:                                     };
 1449050:                                     r11 = r13.bind(r14)(r11);
 1449051:                                     r10 = r11.length;
 1449052: case 158:
 1449053:                                     r13 = _closure1_slot24;
 1449054:                                     r11 = function(a0) { // Environment: r2
 1449055:                                         _fun38080: for(var _fun38080_ip = 0; ; ) switch(_fun38080_ip) {
 1449056: case 0:
 1449057:                                             r5 = a0;
 1449058:                                             r2 = _closure2_slot0;
 1449059:                                             r4 = r2.title;
 1449060:                                             r3 = r4.startsWith;
 1449061:                                             r1 = 'bluetooth';
 1449062:                                             r1 = r3.bind(r4)(r1);
 1449063:                                             r4 = r5;
 1449064:                                             if(!r1) { _fun38080_ip = 134; continue _fun38080 }
 1449065: case 35:
 1449066:                                             r3 = {};
 1449067:                                             r10 = r5.sensorState;
 1449068:                                             r11 = r3;
 1449069:                                             r6 = copyDataProperties(r12, r11);
 1449070:                                             var _closure2_slot0 = r3;
 1449071:                                             r0 = false;
 1449072:                                             var _closure2_slot1 = r0;
 1449073:                                             r6 = global;
 1449074:                                             r7 = r6.Object;
 1449075:                                             r6 = r7.keys;
 1449076:                                             r8 = r6.bind(r7)(r3);
 1449077:                                             r7 = r8.forEach;
 1449078:                                             r6 = function(a0) { // Environment: r1
 1449079:                                                 _fun39094: for(var _fun39094_ip = 0; ; ) switch(_fun39094_ip) {
 1449080: case 0:
 1449081:                                                     r3 = a0;
 1449082:                                                     var _closure3_slot0 = r3;
 1449083:                                                     r4 = r3.startsWith;
 1449084:                                                     r2 = 'bluetooth';
 1449085:                                                     r2 = r4.bind(r3)(r2);
~~~

### Function: setSensorSpeed
Occurrences: 1

#### Occurrence 1: line 570285

~~~text
  570277:                     r3[0] = r5;
  570278:                     r3[1] = r4;
  570279:                     r2 = r3;
  570280: case 273:
  570281:                     return r2;
  570282:                 }
  570283:             };
  570284:             r6['setSensorEnabled'] = r11;
  570285:             r11 = function(a0, a1, a2) { // Original name: setSensorSpeed
  570286:                 r1 = a0;
  570287:                 var _closure0_slot0 = r1;
  570288:                 r3 = a1;
  570289:                 r1 = a2;
  570290:                 var _closure0_slot1 = r1;
  570291:                 r2 = r3.forEach;
  570292:                 r1 = function(a0) { // Environment: r0
  570293:                     r5 = a0;
  570294:                     r7 = _closure0_slot0;
  570295:                     r6 = _closure0_slot1;
  570296:                     r1 = {'sensorState': null};
  570297:                     r3 = {};
  570298:                     r8 = r7.sensorState;
  570299:                     r9 = r3;
  570300:                     r4 = copyDataProperties(r10, r9);
  570301:                     r4 = {};
  570302:                     r7 = r7.sensorState;
  570303:                     r8 = r7[r5];
  570304:                     r9 = r4;
  570305:                     r7 = copyDataProperties(r10, r9);
  570306:                     r4['speed'] = r6;
  570307:                     r3[5] = r4;
  570308:                     r1[0] = r3;
  570309:                     _closure0_slot0 = r1;
  570310:                     r0 = undefined;
  570311:                     return r0;
  570312:                 };
  570313:                 r1 = r2.bind(r3)(r1);
  570314:                 r0 = _closure0_slot0;
  570315:                 return r0;
  570316:             };
  570317:             r6['setSensorSpeed'] = r11;
  570318:             r11 = function(a0) { // Original name: getStoryRecordings
  570319:                 _fun13680: for(var _fun13680_ip = 0; ; ) switch(_fun13680_ip) {
  570320: case 0:
  570321:                     r1 = a0;
  570322:                     r1 = r1.storyRecordings;
  570323:                     r0 = null;
  570324:                     if(!(r1 == r0)) { _fun13680_ip = 19; continue _fun13680 }
  570325: case 15:
  570326:                     r1 = new Array(0);
  570327: case 19:
  570328:                     return r1;
  570329:                 }
  570330:             };
  570331:             r6['getStoryRecordings'] = r11;
  570332:             r11 = function(a0, a1) { // Original name: setStoryRecordings
  570333:                 r0 = {};
  570334:                 r2 = a0;
  570335:                 r3 = r0;
  570336:                 r1 = copyDataProperties(r4, r3);
  570337:                 r1 = a1;
  570338:                 r0['storyRecordings'] = r1;
  570339:                 return r0;
  570340:             };
  570341:             r6['setStoryRecordings'] = r11;
  570342:             r11 = function(a0) { // Original name: getStories
  570343:                 _fun13682: for(var _fun13682_ip = 0; ; ) switch(_fun13682_ip) {
  570344: case 0:
  570345:                     r1 = a0;
  570346:                     r1 = r1.stories;
  570347:                     r0 = null;
  570348:                     if(!(r1 == r0)) { _fun13682_ip = 19; continue _fun13682 }
  570349: case 15:
  570350:                     r1 = new Array(0);
  570351: case 19:
  570352:                     return r1;
  570353:                 }
  570354:             };
  570355:             r6['getStories'] = r11;
  570356:             r11 = function(a0, a1) { // Original name: setStories
  570357:                 r0 = {};
  570358:                 r2 = a0;
  570359:                 r3 = r0;
  570360:                 r1 = copyDataProperties(r4, r3);
  570361:                 r1 = a1;
  570362:                 r0['stories'] = r1;
  570363:                 return r0;
  570364:             };
  570365:             r6['setStories'] = r11;
  570366:             r11 = function(a0, a1, a2) { // Original name: updateRecording
  570367:                 _fun13684: for(var _fun13684_ip = 0; ; ) switch(_fun13684_ip) {
  570368: case 0:
  570369:                     r2 = a0;
  570370:                     r4 = a1;
  570371:                     var _closure0_slot0 = r4;
  570372:                     r5 = r2.recordings;
  570373:                     r4 = r5.findIndex;
  570374:                     r3 = function(a0) { // Environment: r3
  570375:                         r1 = a0;
  570376:                         r2 = r1.path;
  570377:                         r1 = _closure0_slot0;
~~~

### Function: getSensorEnabled
Occurrences: 1

#### Occurrence 1: line 671711

~~~text
  671703:         r2 = a5;
  671704:         r1 = global;
  671705:         r5 = r1.Object;
  671706:         r4 = r5.defineProperty;
  671707:         r3 = '__esModule';
  671708:         r1 = {'value': true};
  671709:         r1 = r4.bind(r5)(r2, r3, r1);
  671710:         r0 = undefined;
  671711:         r1 = function(a0, a1) { // Original name: getSensorEnabled
  671712:             _fun15321: for(var _fun15321_ip = 0; ; ) switch(_fun15321_ip) {
  671713: case 0:
  671714:                 r2 = a0;
  671715:                 r3 = r2.sensorState;
  671716:                 r2 = a1;
  671717:                 r3 = r3[r2];
  671718:                 r0 = null;
  671719:                 r1 = r3 == r0;
  671720:                 r2 = undefined;
  671721:                 if(r1) { _fun15321_ip = 32; continue _fun15321 }
  671722: case 27:
  671723:                 r2 = r3.enabled;
  671724: case 32:
  671725:                 if(!(r2 == r0)) { _fun15321_ip = 38; continue _fun15321 }
  671726: case 36:
  671727:                 r2 = false;
  671728: case 38:
  671729:                 return r2;
  671730:             }
  671731:         };
  671732:         r2['getSensorEnabled'] = r1;
  671733:         r1 = function(a0, a1) { // Original name: getSensorSpeed
  671734:             _fun15322: for(var _fun15322_ip = 0; ; ) switch(_fun15322_ip) {
  671735: case 0:
  671736:                 r4 = a1;
  671737:                 r5 = r4.startsWith;
  671738:                 r3 = 'bluetooth';
  671739:                 r3 = r5.bind(r4)(r3);
  671740:                 r5 = r4;
  671741:                 if(!r3) { _fun15322_ip = 27; continue _fun15322 }
  671742: case 23:
  671743:                 r5 = 'Bluetooth';
  671744: case 27:
  671745:                 r3 = 'Compass';
  671746:                 if(!(r5 === r3)) { _fun15322_ip = 39; continue _fun15322 }
  671747: case 35:
  671748:                 r5 = 'Magnetometer';
  671749: case 39:
  671750:                 r3 = 'Watch Compass';
  671751:                 if(!(r5 === r3)) { _fun15322_ip = 51; continue _fun15322 }
  671752: case 47:
  671753:                 r5 = 'Watch Magnetometer';
  671754: case 51:
  671755:                 r3 = a0;
  671756:                 r3 = r3.sensorState;
  671757:                 r4 = r3[r5];
  671758:                 r1 = null;
  671759:                 r2 = r4 == r1;
  671760:                 r1 = undefined;
  671761:                 r3 = undefined;
  671762:                 if(r2) { _fun15322_ip = 83; continue _fun15322 }
  671763: case 77:
  671764:                 r3 = r4.speed;
  671765: case 83:
  671766:                 if(!(r3 !== r1)) { _fun15322_ip = 113; continue _fun15322 }
  671767: case 87:
  671768:                 r4 = 'Microphone';
  671769:                 if(!(r5 !== r4)) { _fun15322_ip = 105; continue _fun15322 }
  671770: case 95:
  671771:                 if(!(typeof r3 === 'bigint')) { _fun15322_ip = 113; continue _fun15322 }
  671772: case 103:
  671773:                 return r3;
  671774: case 105:
  671775:                 if(!(typeof r3 !== 'boolean')) { _fun15322_ip = 349; continue _fun15322 }
  671776: case 113:
  671777:                 r4 = 'Barometer';
  671778:                 if(!(r5 !== r4)) { _fun15322_ip = 345; continue _fun15322 }
  671779: case 124:
  671780:                 r4 = 'Location';
  671781:                 if(!(r5 !== r4)) { _fun15322_ip = 345; continue _fun15322 }
  671782: case 135:
  671783:                 r4 = 'Light';
  671784:                 if(!(r5 !== r4)) { _fun15322_ip = 345; continue _fun15322 }
  671785: case 146:
  671786:                 r4 = 'Hinge';
  671787:                 if(!(r5 !== r4)) { _fun15322_ip = 345; continue _fun15322 }
  671788: case 157:
  671789:                 r4 = 'Activity';
  671790:                 if(!(r5 !== r4)) { _fun15322_ip = 345; continue _fun15322 }
  671791: case 168:
  671792:                 r4 = 'Microphone';
  671793:                 if(!(r5 !== r4)) { _fun15322_ip = 339; continue _fun15322 }
  671794: case 179:
  671795:                 r4 = 'Network';
  671796:                 if(!(r5 !== r4)) { _fun15322_ip = 331; continue _fun15322 }
  671797: case 190:
  671798:                 r4 = 'WiFi';
  671799:                 if(!(r5 !== r4)) { _fun15322_ip = 323; continue _fun15322 }
  671800: case 201:
  671801:                 r4 = 'Battery';
  671802:                 if(!(r5 !== r4)) { _fun15322_ip = 315; continue _fun15322 }
  671803: case 209:
~~~

### Function: getSensorSpeed
Occurrences: 1

#### Occurrence 1: line 671733

~~~text
  671725:                 if(!(r2 == r0)) { _fun15321_ip = 38; continue _fun15321 }
  671726: case 36:
  671727:                 r2 = false;
  671728: case 38:
  671729:                 return r2;
  671730:             }
  671731:         };
  671732:         r2['getSensorEnabled'] = r1;
  671733:         r1 = function(a0, a1) { // Original name: getSensorSpeed
  671734:             _fun15322: for(var _fun15322_ip = 0; ; ) switch(_fun15322_ip) {
  671735: case 0:
  671736:                 r4 = a1;
  671737:                 r5 = r4.startsWith;
  671738:                 r3 = 'bluetooth';
  671739:                 r3 = r5.bind(r4)(r3);
  671740:                 r5 = r4;
  671741:                 if(!r3) { _fun15322_ip = 27; continue _fun15322 }
  671742: case 23:
  671743:                 r5 = 'Bluetooth';
  671744: case 27:
  671745:                 r3 = 'Compass';
  671746:                 if(!(r5 === r3)) { _fun15322_ip = 39; continue _fun15322 }
  671747: case 35:
  671748:                 r5 = 'Magnetometer';
  671749: case 39:
  671750:                 r3 = 'Watch Compass';
  671751:                 if(!(r5 === r3)) { _fun15322_ip = 51; continue _fun15322 }
  671752: case 47:
  671753:                 r5 = 'Watch Magnetometer';
  671754: case 51:
  671755:                 r3 = a0;
  671756:                 r3 = r3.sensorState;
  671757:                 r4 = r3[r5];
  671758:                 r1 = null;
  671759:                 r2 = r4 == r1;
  671760:                 r1 = undefined;
  671761:                 r3 = undefined;
  671762:                 if(r2) { _fun15322_ip = 83; continue _fun15322 }
  671763: case 77:
  671764:                 r3 = r4.speed;
  671765: case 83:
  671766:                 if(!(r3 !== r1)) { _fun15322_ip = 113; continue _fun15322 }
  671767: case 87:
  671768:                 r4 = 'Microphone';
  671769:                 if(!(r5 !== r4)) { _fun15322_ip = 105; continue _fun15322 }
  671770: case 95:
  671771:                 if(!(typeof r3 === 'bigint')) { _fun15322_ip = 113; continue _fun15322 }
  671772: case 103:
  671773:                 return r3;
  671774: case 105:
  671775:                 if(!(typeof r3 !== 'boolean')) { _fun15322_ip = 349; continue _fun15322 }
  671776: case 113:
  671777:                 r4 = 'Barometer';
  671778:                 if(!(r5 !== r4)) { _fun15322_ip = 345; continue _fun15322 }
  671779: case 124:
  671780:                 r4 = 'Location';
  671781:                 if(!(r5 !== r4)) { _fun15322_ip = 345; continue _fun15322 }
  671782: case 135:
  671783:                 r4 = 'Light';
  671784:                 if(!(r5 !== r4)) { _fun15322_ip = 345; continue _fun15322 }
  671785: case 146:
  671786:                 r4 = 'Hinge';
  671787:                 if(!(r5 !== r4)) { _fun15322_ip = 345; continue _fun15322 }
  671788: case 157:
  671789:                 r4 = 'Activity';
  671790:                 if(!(r5 !== r4)) { _fun15322_ip = 345; continue _fun15322 }
  671791: case 168:
  671792:                 r4 = 'Microphone';
  671793:                 if(!(r5 !== r4)) { _fun15322_ip = 339; continue _fun15322 }
  671794: case 179:
  671795:                 r4 = 'Network';
  671796:                 if(!(r5 !== r4)) { _fun15322_ip = 331; continue _fun15322 }
  671797: case 190:
  671798:                 r4 = 'WiFi';
  671799:                 if(!(r5 !== r4)) { _fun15322_ip = 323; continue _fun15322 }
  671800: case 201:
  671801:                 r4 = 'Battery';
  671802:                 if(!(r5 !== r4)) { _fun15322_ip = 315; continue _fun15322 }
  671803: case 209:
  671804:                 r4 = 'Battery Temp';
  671805:                 if(!(r5 !== r4)) { _fun15322_ip = 315; continue _fun15322 }
  671806: case 217:
  671807:                 r4 = 'Brightness';
  671808:                 if(!(r5 !== r4)) { _fun15322_ip = 315; continue _fun15322 }
  671809: case 225:
  671810:                 r4 = 'Camera';
  671811:                 if(!(r5 !== r4)) { _fun15322_ip = 307; continue _fun15322 }
  671812: case 233:
  671813:                 r4 = 'Bluetooth';
  671814:                 if(!(r5 !== r4)) { _fun15322_ip = 299; continue _fun15322 }
  671815: case 241:
  671816:                 r4 = 'Heart Rate';
  671817:                 if(!(r5 !== r4)) { _fun15322_ip = 294; continue _fun15322 }
  671818: case 249:
  671819:                 r4 = 'Wrist Motion';
  671820:                 if(!(r5 !== r4)) { _fun15322_ip = 294; continue _fun15322 }
  671821: case 257:
  671822:                 r4 = 'Watch Location';
  671823:                 if(!(r5 !== r4)) { _fun15322_ip = 294; continue _fun15322 }
  671824: case 265:
  671825:                 r4 = 'Watch Barometer';
~~~

## String / operation anchors

### Anchor: enableSmartName
Occurrences: 11

First source locations: 571176, 571185, 571194, 571195, 571196, 571204, 575507, 1175897, 1179824, 1184926, 1440394

#### Match 1: line 571176 (near getEnableSmartName (line 571176))

~~~text
  571170:                 r0 = undefined;
  571171:                 r1 = a0;
  571172:                 r1 = r1.bind(r0)(r2);
  571173:                 return r1;
  571174:             };
  571175:             r6['setWorkflow'] = r11;
  571176:             r11 = function(a0) { // Original name: getEnableSmartName
  571177:                 _fun13711: for(var _fun13711_ip = 0; ; ) switch(_fun13711_ip) {
  571178: case 0:
  571179:                     r3 = a0;
  571180:                     r0 = null;
  571181:                     r1 = r3 == r0;
  571182:                     r2 = undefined;
  571183:                     if(r1) { _fun13711_ip = 20; continue _fun13711 }
  571184: case 14:
  571185:                     r2 = r3.enableSmartName;
  571186: case 20:
  571187:                     if(!(r2 == r0)) { _fun13711_ip = 26; continue _fun13711 }
  571188: case 24:
  571189:                     r2 = true;
  571190: case 26:
  571191:                     return r2;
  571192:                 }
  571193:             };
  571194:             r6['getEnableSmartName'] = r11;
  571195:             r11 = function(a0, a1) { // Original name: setEnableSmartName
  571196:                 r2 = {'enableSmartName': null};
  571197:                 r1 = a1;
  571198:                 r2[0] = r1;
  571199:                 r0 = undefined;
  571200:                 r1 = a0;
  571201:                 r1 = r1.bind(r0)(r2);
  571202:                 return r1;
~~~

#### Match 2: line 571185 (near getEnableSmartName (line 571176))

~~~text
  571179:                     r3 = a0;
  571180:                     r0 = null;
  571181:                     r1 = r3 == r0;
  571182:                     r2 = undefined;
  571183:                     if(r1) { _fun13711_ip = 20; continue _fun13711 }
  571184: case 14:
  571185:                     r2 = r3.enableSmartName;
  571186: case 20:
  571187:                     if(!(r2 == r0)) { _fun13711_ip = 26; continue _fun13711 }
  571188: case 24:
  571189:                     r2 = true;
  571190: case 26:
  571191:                     return r2;
  571192:                 }
  571193:             };
  571194:             r6['getEnableSmartName'] = r11;
  571195:             r11 = function(a0, a1) { // Original name: setEnableSmartName
  571196:                 r2 = {'enableSmartName': null};
  571197:                 r1 = a1;
  571198:                 r2[0] = r1;
  571199:                 r0 = undefined;
  571200:                 r1 = a0;
  571201:                 r1 = r1.bind(r0)(r2);
  571202:                 return r1;
  571203:             };
  571204:             r6['setEnableSmartName'] = r11;
  571205:             r11 = function(a0) { // Original name: getSmartNamePriority
  571206:                 _fun13713: for(var _fun13713_ip = 0; ; ) switch(_fun13713_ip) {
  571207: case 0:
  571208:                     r3 = a0;
  571209:                     r0 = null;
  571210:                     r1 = r3 == r0;
  571211:                     r2 = undefined;
~~~

#### Match 3: line 571194 (near getEnableSmartName (line 571176))

~~~text
  571188: case 24:
  571189:                     r2 = true;
  571190: case 26:
  571191:                     return r2;
  571192:                 }
  571193:             };
  571194:             r6['getEnableSmartName'] = r11;
  571195:             r11 = function(a0, a1) { // Original name: setEnableSmartName
  571196:                 r2 = {'enableSmartName': null};
  571197:                 r1 = a1;
  571198:                 r2[0] = r1;
  571199:                 r0 = undefined;
  571200:                 r1 = a0;
  571201:                 r1 = r1.bind(r0)(r2);
  571202:                 return r1;
  571203:             };
  571204:             r6['setEnableSmartName'] = r11;
  571205:             r11 = function(a0) { // Original name: getSmartNamePriority
  571206:                 _fun13713: for(var _fun13713_ip = 0; ; ) switch(_fun13713_ip) {
  571207: case 0:
  571208:                     r3 = a0;
  571209:                     r0 = null;
  571210:                     r1 = r3 == r0;
  571211:                     r2 = undefined;
  571212:                     if(r1) { _fun13713_ip = 20; continue _fun13713 }
  571213: case 14:
  571214:                     r2 = r3.smartNamePriority;
  571215: case 20:
  571216:                     if(!(r2 == r0)) { _fun13713_ip = 28; continue _fun13713 }
  571217: case 24:
  571218:                     r2 = 'default';
  571219: case 28:
  571220:                     return r2;
~~~

#### Match 4: line 571195 (near setEnableSmartName (line 571195))

~~~text
  571189:                     r2 = true;
  571190: case 26:
  571191:                     return r2;
  571192:                 }
  571193:             };
  571194:             r6['getEnableSmartName'] = r11;
  571195:             r11 = function(a0, a1) { // Original name: setEnableSmartName
  571196:                 r2 = {'enableSmartName': null};
  571197:                 r1 = a1;
  571198:                 r2[0] = r1;
  571199:                 r0 = undefined;
  571200:                 r1 = a0;
  571201:                 r1 = r1.bind(r0)(r2);
  571202:                 return r1;
  571203:             };
  571204:             r6['setEnableSmartName'] = r11;
  571205:             r11 = function(a0) { // Original name: getSmartNamePriority
  571206:                 _fun13713: for(var _fun13713_ip = 0; ; ) switch(_fun13713_ip) {
  571207: case 0:
  571208:                     r3 = a0;
  571209:                     r0 = null;
  571210:                     r1 = r3 == r0;
  571211:                     r2 = undefined;
  571212:                     if(r1) { _fun13713_ip = 20; continue _fun13713 }
  571213: case 14:
  571214:                     r2 = r3.smartNamePriority;
  571215: case 20:
  571216:                     if(!(r2 == r0)) { _fun13713_ip = 28; continue _fun13713 }
  571217: case 24:
  571218:                     r2 = 'default';
  571219: case 28:
  571220:                     return r2;
  571221:                 }
~~~

#### Match 5: line 571196 (near setEnableSmartName (line 571195))

~~~text
  571190: case 26:
  571191:                     return r2;
  571192:                 }
  571193:             };
  571194:             r6['getEnableSmartName'] = r11;
  571195:             r11 = function(a0, a1) { // Original name: setEnableSmartName
  571196:                 r2 = {'enableSmartName': null};
  571197:                 r1 = a1;
  571198:                 r2[0] = r1;
  571199:                 r0 = undefined;
  571200:                 r1 = a0;
  571201:                 r1 = r1.bind(r0)(r2);
  571202:                 return r1;
  571203:             };
  571204:             r6['setEnableSmartName'] = r11;
  571205:             r11 = function(a0) { // Original name: getSmartNamePriority
  571206:                 _fun13713: for(var _fun13713_ip = 0; ; ) switch(_fun13713_ip) {
  571207: case 0:
  571208:                     r3 = a0;
  571209:                     r0 = null;
  571210:                     r1 = r3 == r0;
  571211:                     r2 = undefined;
  571212:                     if(r1) { _fun13713_ip = 20; continue _fun13713 }
  571213: case 14:
  571214:                     r2 = r3.smartNamePriority;
  571215: case 20:
  571216:                     if(!(r2 == r0)) { _fun13713_ip = 28; continue _fun13713 }
  571217: case 24:
  571218:                     r2 = 'default';
  571219: case 28:
  571220:                     return r2;
  571221:                 }
  571222:             };
~~~

### Anchor: getEnableSmartName
Occurrences: 4

First source locations: 571176, 571194, 1179824, 1440394

#### Match 1: line 571176 (near getEnableSmartName (line 571176))

~~~text
  571170:                 r0 = undefined;
  571171:                 r1 = a0;
  571172:                 r1 = r1.bind(r0)(r2);
  571173:                 return r1;
  571174:             };
  571175:             r6['setWorkflow'] = r11;
  571176:             r11 = function(a0) { // Original name: getEnableSmartName
  571177:                 _fun13711: for(var _fun13711_ip = 0; ; ) switch(_fun13711_ip) {
  571178: case 0:
  571179:                     r3 = a0;
  571180:                     r0 = null;
  571181:                     r1 = r3 == r0;
  571182:                     r2 = undefined;
  571183:                     if(r1) { _fun13711_ip = 20; continue _fun13711 }
  571184: case 14:
  571185:                     r2 = r3.enableSmartName;
  571186: case 20:
  571187:                     if(!(r2 == r0)) { _fun13711_ip = 26; continue _fun13711 }
  571188: case 24:
  571189:                     r2 = true;
  571190: case 26:
  571191:                     return r2;
  571192:                 }
  571193:             };
  571194:             r6['getEnableSmartName'] = r11;
  571195:             r11 = function(a0, a1) { // Original name: setEnableSmartName
  571196:                 r2 = {'enableSmartName': null};
  571197:                 r1 = a1;
  571198:                 r2[0] = r1;
  571199:                 r0 = undefined;
  571200:                 r1 = a0;
  571201:                 r1 = r1.bind(r0)(r2);
  571202:                 return r1;
~~~

#### Match 2: line 571194 (near getEnableSmartName (line 571176))

~~~text
  571188: case 24:
  571189:                     r2 = true;
  571190: case 26:
  571191:                     return r2;
  571192:                 }
  571193:             };
  571194:             r6['getEnableSmartName'] = r11;
  571195:             r11 = function(a0, a1) { // Original name: setEnableSmartName
  571196:                 r2 = {'enableSmartName': null};
  571197:                 r1 = a1;
  571198:                 r2[0] = r1;
  571199:                 r0 = undefined;
  571200:                 r1 = a0;
  571201:                 r1 = r1.bind(r0)(r2);
  571202:                 return r1;
  571203:             };
  571204:             r6['setEnableSmartName'] = r11;
  571205:             r11 = function(a0) { // Original name: getSmartNamePriority
  571206:                 _fun13713: for(var _fun13713_ip = 0; ; ) switch(_fun13713_ip) {
  571207: case 0:
  571208:                     r3 = a0;
  571209:                     r0 = null;
  571210:                     r1 = r3 == r0;
  571211:                     r2 = undefined;
  571212:                     if(r1) { _fun13713_ip = 20; continue _fun13713 }
  571213: case 14:
  571214:                     r2 = r3.smartNamePriority;
  571215: case 20:
  571216:                     if(!(r2 == r0)) { _fun13713_ip = 28; continue _fun13713 }
  571217: case 24:
  571218:                     r2 = 'default';
  571219: case 28:
  571220:                     return r2;
~~~

#### Match 3: line 1179824 (near RenderSectionInternal (line 1179723))

~~~text
 1179818:                     r1 = r4.getLocationPrewarm;
 1179819:                     r51 = r1.bind(r3)(r15);
 1179820:                     r1 = r4.getRssiThreshold;
 1179821:                     r67 = r1.bind(r3)(r15);
 1179822:                     r1 = r4.getBluetoothScanningDuration;
 1179823:                     r49 = r1.bind(r3)(r15);
 1179824:                     r1 = r4.getEnableSmartName;
 1179825:                     r7 = r1.bind(r3)(r15);
 1179826:                     r1 = r4.getCachedNamesEnabled;
 1179827:                     r29 = r1.bind(r3)(r15);
 1179828:                     r1 = r4.getRecordOnBoot;
 1179829:                     r24 = r1.bind(r3)(r15);
 1179830:                     r1 = r4.getStandardise;
 1179831:                     r66 = r1.bind(r3)(r15);
 1179832:                     r1 = r4.getSmartNamePriority;
 1179833:                     r19 = r1.bind(r3)(r15);
 1179834:                     r1 = r4.getHumanReadableTimestampsFormat;
 1179835:                     r30 = r1.bind(r3)(r15);
 1179836:                     _closure1_slot9 = r30;
 1179837:                     r1 = r4.getContributeSamplingReference;
 1179838:                     r28 = r1.bind(r3)(r15);
 1179839:                     r1 = r4.getDecodingEnabled;
 1179840:                     r63 = r1.bind(r3)(r15);
 1179841:                     r1 = r4.getGattMode;
 1179842:                     r65 = r1.bind(r3)(r15);
 1179843:                     r1 = r4.getNtp;
 1179844:                     r21 = r1.bind(r3)(r15);
 1179845:                     r1 = r4.getStorageLocation;
 1179846:                     r1 = r1.bind(r3)(r15);
 1179847:                     r1 = r4.getAudioIndicator;
 1179848:                     r34 = r1.bind(r3)(r15);
 1179849:                     r1 = r4.getIntervalTone;
 1179850:                     r46 = r1.bind(r3)(r15);
~~~

#### Match 4: line 1440394 (near makeDataCallback (line 1439901))

~~~text
 1440388:                             _env_r60_slot138 = r56;
 1440389:                             r59 = new Array(0);
 1440390:                             _env_r60_slot139 = r59;
 1440391:                             r59 = new Array(0);
 1440392:                             _env_r60_slot141 = r59;
 1440393:                             r59 = _env_r60_slot38;
 1440394:                             r61 = r59.getEnableSmartName;
 1440395:                             r59 = _closure0_slot1;
 1440396:                             r59 = r61.bind(r55)(r59);
 1440397:                             _closure0_slot41 = r59;
 1440398:                             r59 = _env_r60_slot38;
 1440399:                             r61 = r59.getSmartNamePriority;
 1440400:                             r59 = _closure0_slot1;
 1440401:                             r59 = r61.bind(r55)(r59);
 1440402:                             _closure0_slot42 = r59;
 1440403:                             r59 = _env_r60_slot38;
 1440404:                             r61 = r59.getCachedNames;
 1440405:                             r59 = _closure0_slot1;
 1440406:                             r59 = r61.bind(r55)(r59);
 1440407:                             _closure0_slot43 = r59;
 1440408:                             r59 = _env_r60_slot38;
 1440409:                             r61 = r59.getGlobalRecordingEndingCount;
 1440410:                             r59 = _closure0_slot1;
 1440411:                             r59 = r61.bind(r55)(r59);
 1440412:                             _closure0_slot44 = r59;
 1440413:                             r59 = _env_r60_slot38;
 1440414:                             r61 = r59.getRulesEnabled;
 1440415:                             r59 = _closure0_slot1;
 1440416:                             r59 = r61.bind(r55)(r59);
 1440417:                             _closure0_slot45 = r59;
 1440418:                             r59 = _env_r60_slot38;
 1440419:                             r61 = r59.getRulesLogging;
 1440420:                             r59 = _closure0_slot1;
~~~

### Anchor: setEnableSmartName
Occurrences: 3

First source locations: 571195, 571204, 1184926

#### Match 1: line 571195 (near setEnableSmartName (line 571195))

~~~text
  571189:                     r2 = true;
  571190: case 26:
  571191:                     return r2;
  571192:                 }
  571193:             };
  571194:             r6['getEnableSmartName'] = r11;
  571195:             r11 = function(a0, a1) { // Original name: setEnableSmartName
  571196:                 r2 = {'enableSmartName': null};
  571197:                 r1 = a1;
  571198:                 r2[0] = r1;
  571199:                 r0 = undefined;
  571200:                 r1 = a0;
  571201:                 r1 = r1.bind(r0)(r2);
  571202:                 return r1;
  571203:             };
  571204:             r6['setEnableSmartName'] = r11;
  571205:             r11 = function(a0) { // Original name: getSmartNamePriority
  571206:                 _fun13713: for(var _fun13713_ip = 0; ; ) switch(_fun13713_ip) {
  571207: case 0:
  571208:                     r3 = a0;
  571209:                     r0 = null;
  571210:                     r1 = r3 == r0;
  571211:                     r2 = undefined;
  571212:                     if(r1) { _fun13713_ip = 20; continue _fun13713 }
  571213: case 14:
  571214:                     r2 = r3.smartNamePriority;
  571215: case 20:
  571216:                     if(!(r2 == r0)) { _fun13713_ip = 28; continue _fun13713 }
  571217: case 24:
  571218:                     r2 = 'default';
  571219: case 28:
  571220:                     return r2;
  571221:                 }
~~~

#### Match 2: line 571204 (near setEnableSmartName (line 571195))

~~~text
  571198:                 r2[0] = r1;
  571199:                 r0 = undefined;
  571200:                 r1 = a0;
  571201:                 r1 = r1.bind(r0)(r2);
  571202:                 return r1;
  571203:             };
  571204:             r6['setEnableSmartName'] = r11;
  571205:             r11 = function(a0) { // Original name: getSmartNamePriority
  571206:                 _fun13713: for(var _fun13713_ip = 0; ; ) switch(_fun13713_ip) {
  571207: case 0:
  571208:                     r3 = a0;
  571209:                     r0 = null;
  571210:                     r1 = r3 == r0;
  571211:                     r2 = undefined;
  571212:                     if(r1) { _fun13713_ip = 20; continue _fun13713 }
  571213: case 14:
  571214:                     r2 = r3.smartNamePriority;
  571215: case 20:
  571216:                     if(!(r2 == r0)) { _fun13713_ip = 28; continue _fun13713 }
  571217: case 24:
  571218:                     r2 = 'default';
  571219: case 28:
  571220:                     return r2;
  571221:                 }
  571222:             };
  571223:             r6['getSmartNamePriority'] = r11;
  571224:             r11 = function(a0, a1) { // Original name: setSmartNamePriority
  571225:                 r2 = {'smartNamePriority': null};
  571226:                 r1 = a1;
  571227:                 r2[0] = r1;
  571228:                 r0 = undefined;
  571229:                 r1 = a0;
  571230:                 r1 = r1.bind(r0)(r2);
~~~

#### Match 3: line 1184926 (near setValue (line 1184924))

~~~text
 1184920:                     r20 = 'settings.recordingMechanism.smartNameSubtitle';
 1184921:                     r20 = r21.bind(r22)(r20);
 1184922:                     r15[1] = r20;
 1184923:                     r15[2] = r7;
 1184924:                     r20 = function(a0) { // Original name: setValue, environment: r12
 1184925:                         r1 = _closure0_slot26;
 1184926:                         r3 = r1.setEnableSmartName;
 1184927:                         r2 = _closure1_slot5;
 1184928:                         r0 = undefined;
 1184929:                         r1 = a0;
 1184930:                         r1 = r3.bind(r0)(r2, r1);
 1184931:                         return r0;
 1184932:                     };
 1184933:                     r15[3] = r20;
 1184934:                     r15[5] = r11;
 1184935:                     r15[6] = r8;
 1184936:                     r15 = r16.bind(r3)(r17, r15);
 1184937:                     r4[2] = r15;
 1184938:                     r6 = null;
 1184939:                     if(!r7) { _fun18686_ip = 12734; continue _fun18686 }
 1184940: case 12628:
 1184941:                     r16 = r5.jsx;
 1184942:                     r15 = _closure0_slot50;
 1184943:                     r7 = {'style': null, 'values': null, 'accentColor': null, 'value': null, 'isInStudy': null, 'setValue': null};
 1184944:                     r17 = {'marginTop': 0, 'marginBottom': 15};
 1184945:                     r7[0] = r17;
 1184946:                     r17 = global;
 1184947:                     r21 = r17.Object;
 1184948:                     r20 = r21.values;
 1184949:                     r17 = _closure0_slot85;
 1184950:                     r22 = r20.bind(r21)(r17);
 1184951:                     r21 = r22.map;
 1184952:                     r20 = function(a0) {
~~~

### Anchor: smartNamePriority
Occurrences: 11

First source locations: 571205, 571214, 571223, 571224, 571225, 571233, 575507, 1175929, 1179832, 1184968, 1440399

#### Match 1: line 571205 (near getSmartNamePriority (line 571205))

~~~text
  571199:                 r0 = undefined;
  571200:                 r1 = a0;
  571201:                 r1 = r1.bind(r0)(r2);
  571202:                 return r1;
  571203:             };
  571204:             r6['setEnableSmartName'] = r11;
  571205:             r11 = function(a0) { // Original name: getSmartNamePriority
  571206:                 _fun13713: for(var _fun13713_ip = 0; ; ) switch(_fun13713_ip) {
  571207: case 0:
  571208:                     r3 = a0;
  571209:                     r0 = null;
  571210:                     r1 = r3 == r0;
  571211:                     r2 = undefined;
  571212:                     if(r1) { _fun13713_ip = 20; continue _fun13713 }
  571213: case 14:
  571214:                     r2 = r3.smartNamePriority;
  571215: case 20:
  571216:                     if(!(r2 == r0)) { _fun13713_ip = 28; continue _fun13713 }
  571217: case 24:
  571218:                     r2 = 'default';
  571219: case 28:
  571220:                     return r2;
  571221:                 }
  571222:             };
  571223:             r6['getSmartNamePriority'] = r11;
  571224:             r11 = function(a0, a1) { // Original name: setSmartNamePriority
  571225:                 r2 = {'smartNamePriority': null};
  571226:                 r1 = a1;
  571227:                 r2[0] = r1;
  571228:                 r0 = undefined;
  571229:                 r1 = a0;
  571230:                 r1 = r1.bind(r0)(r2);
  571231:                 return r1;
~~~

#### Match 2: line 571214 (near getSmartNamePriority (line 571205))

~~~text
  571208:                     r3 = a0;
  571209:                     r0 = null;
  571210:                     r1 = r3 == r0;
  571211:                     r2 = undefined;
  571212:                     if(r1) { _fun13713_ip = 20; continue _fun13713 }
  571213: case 14:
  571214:                     r2 = r3.smartNamePriority;
  571215: case 20:
  571216:                     if(!(r2 == r0)) { _fun13713_ip = 28; continue _fun13713 }
  571217: case 24:
  571218:                     r2 = 'default';
  571219: case 28:
  571220:                     return r2;
  571221:                 }
  571222:             };
  571223:             r6['getSmartNamePriority'] = r11;
  571224:             r11 = function(a0, a1) { // Original name: setSmartNamePriority
  571225:                 r2 = {'smartNamePriority': null};
  571226:                 r1 = a1;
  571227:                 r2[0] = r1;
  571228:                 r0 = undefined;
  571229:                 r1 = a0;
  571230:                 r1 = r1.bind(r0)(r2);
  571231:                 return r1;
  571232:             };
  571233:             r6['setSmartNamePriority'] = r11;
  571234:             r11 = function(a0) { // Original name: getRecordOnBoot
  571235:                 _fun13715: for(var _fun13715_ip = 0; ; ) switch(_fun13715_ip) {
  571236: case 0:
  571237:                     r3 = a0;
  571238:                     r0 = null;
  571239:                     r1 = r3 == r0;
  571240:                     r2 = undefined;
~~~

#### Match 3: line 571223 (near getSmartNamePriority (line 571205))

~~~text
  571217: case 24:
  571218:                     r2 = 'default';
  571219: case 28:
  571220:                     return r2;
  571221:                 }
  571222:             };
  571223:             r6['getSmartNamePriority'] = r11;
  571224:             r11 = function(a0, a1) { // Original name: setSmartNamePriority
  571225:                 r2 = {'smartNamePriority': null};
  571226:                 r1 = a1;
  571227:                 r2[0] = r1;
  571228:                 r0 = undefined;
  571229:                 r1 = a0;
  571230:                 r1 = r1.bind(r0)(r2);
  571231:                 return r1;
  571232:             };
  571233:             r6['setSmartNamePriority'] = r11;
  571234:             r11 = function(a0) { // Original name: getRecordOnBoot
  571235:                 _fun13715: for(var _fun13715_ip = 0; ; ) switch(_fun13715_ip) {
  571236: case 0:
  571237:                     r3 = a0;
  571238:                     r0 = null;
  571239:                     r1 = r3 == r0;
  571240:                     r2 = undefined;
  571241:                     if(r1) { _fun13715_ip = 20; continue _fun13715 }
  571242: case 14:
  571243:                     r2 = r3.recordOnBoot;
  571244: case 20:
  571245:                     if(!(r2 == r0)) { _fun13715_ip = 26; continue _fun13715 }
  571246: case 24:
  571247:                     r2 = false;
  571248: case 26:
  571249:                     return r2;
~~~

#### Match 4: line 571224 (near setSmartNamePriority (line 571224))

~~~text
  571218:                     r2 = 'default';
  571219: case 28:
  571220:                     return r2;
  571221:                 }
  571222:             };
  571223:             r6['getSmartNamePriority'] = r11;
  571224:             r11 = function(a0, a1) { // Original name: setSmartNamePriority
  571225:                 r2 = {'smartNamePriority': null};
  571226:                 r1 = a1;
  571227:                 r2[0] = r1;
  571228:                 r0 = undefined;
  571229:                 r1 = a0;
  571230:                 r1 = r1.bind(r0)(r2);
  571231:                 return r1;
  571232:             };
  571233:             r6['setSmartNamePriority'] = r11;
  571234:             r11 = function(a0) { // Original name: getRecordOnBoot
  571235:                 _fun13715: for(var _fun13715_ip = 0; ; ) switch(_fun13715_ip) {
  571236: case 0:
  571237:                     r3 = a0;
  571238:                     r0 = null;
  571239:                     r1 = r3 == r0;
  571240:                     r2 = undefined;
  571241:                     if(r1) { _fun13715_ip = 20; continue _fun13715 }
  571242: case 14:
  571243:                     r2 = r3.recordOnBoot;
  571244: case 20:
  571245:                     if(!(r2 == r0)) { _fun13715_ip = 26; continue _fun13715 }
  571246: case 24:
  571247:                     r2 = false;
  571248: case 26:
  571249:                     return r2;
  571250:                 }
~~~

#### Match 5: line 571225 (near setSmartNamePriority (line 571224))

~~~text
  571219: case 28:
  571220:                     return r2;
  571221:                 }
  571222:             };
  571223:             r6['getSmartNamePriority'] = r11;
  571224:             r11 = function(a0, a1) { // Original name: setSmartNamePriority
  571225:                 r2 = {'smartNamePriority': null};
  571226:                 r1 = a1;
  571227:                 r2[0] = r1;
  571228:                 r0 = undefined;
  571229:                 r1 = a0;
  571230:                 r1 = r1.bind(r0)(r2);
  571231:                 return r1;
  571232:             };
  571233:             r6['setSmartNamePriority'] = r11;
  571234:             r11 = function(a0) { // Original name: getRecordOnBoot
  571235:                 _fun13715: for(var _fun13715_ip = 0; ; ) switch(_fun13715_ip) {
  571236: case 0:
  571237:                     r3 = a0;
  571238:                     r0 = null;
  571239:                     r1 = r3 == r0;
  571240:                     r2 = undefined;
  571241:                     if(r1) { _fun13715_ip = 20; continue _fun13715 }
  571242: case 14:
  571243:                     r2 = r3.recordOnBoot;
  571244: case 20:
  571245:                     if(!(r2 == r0)) { _fun13715_ip = 26; continue _fun13715 }
  571246: case 24:
  571247:                     r2 = false;
  571248: case 26:
  571249:                     return r2;
  571250:                 }
  571251:             };
~~~

### Anchor: cachedNames
Occurrences: 21

First source locations: 573054, 573063, 573074, 573082, 573083, 573087, 573115, 573119, 573120, 573129, 573138, 573139, 573140, 573148, 575507, 1175898, 1175899, 1179826, 1184428, 1440404, 1448396

#### Match 1: line 573054 (near getCachedNames (line 573054))

~~~text
  573048:                 r0 = undefined;
  573049:                 r1 = a0;
  573050:                 r1 = r1.bind(r0)(r2);
  573051:                 return r1;
  573052:             };
  573053:             r6['setInlinePreviewHistory'] = r8;
  573054:             r8 = function(a0) { // Original name: getCachedNames
  573055:                 _fun13796: for(var _fun13796_ip = 0; ; ) switch(_fun13796_ip) {
  573056: case 0:
  573057:                     r2 = a0;
  573058:                     r0 = null;
  573059:                     r1 = r2 == r0;
  573060:                     r3 = undefined;
  573061:                     if(r1) { _fun13796_ip = 20; continue _fun13796 }
  573062: case 14:
  573063:                     r3 = r2.cachedNames;
  573064: case 20:
  573065:                     if(!(r3 == r0)) { _fun13796_ip = 26; continue _fun13796 }
  573066: case 24:
  573067:                     r3 = false;
  573068: case 26:
  573069:                     if(r3) { _fun13796_ip = 35; continue _fun13796 }
  573070: case 29:
  573071:                     r3 = new Array(0);
  573072:                     return r3;
  573073: case 35:
  573074:                     r2 = r2.cachedNamesValues;
  573075:                     if(!(r2 == r0)) { _fun13796_ip = 49; continue _fun13796 }
  573076: case 45:
  573077:                     r2 = new Array(0);
  573078: case 49:
  573079:                     return r2;
  573080:                 }
~~~

#### Match 2: line 573063 (near getCachedNames (line 573054))

~~~text
  573057:                     r2 = a0;
  573058:                     r0 = null;
  573059:                     r1 = r2 == r0;
  573060:                     r3 = undefined;
  573061:                     if(r1) { _fun13796_ip = 20; continue _fun13796 }
  573062: case 14:
  573063:                     r3 = r2.cachedNames;
  573064: case 20:
  573065:                     if(!(r3 == r0)) { _fun13796_ip = 26; continue _fun13796 }
  573066: case 24:
  573067:                     r3 = false;
  573068: case 26:
  573069:                     if(r3) { _fun13796_ip = 35; continue _fun13796 }
  573070: case 29:
  573071:                     r3 = new Array(0);
  573072:                     return r3;
  573073: case 35:
  573074:                     r2 = r2.cachedNamesValues;
  573075:                     if(!(r2 == r0)) { _fun13796_ip = 49; continue _fun13796 }
  573076: case 45:
  573077:                     r2 = new Array(0);
  573078: case 49:
  573079:                     return r2;
  573080:                 }
  573081:             };
  573082:             r6['getCachedNames'] = r8;
  573083:             r8 = function(a0, a1) { // Original name: addCachedNamesValue
  573084:                 _fun13797: for(var _fun13797_ip = 0; ; ) switch(_fun13797_ip) {
  573085: case 0:
  573086:                     r3 = a0;
  573087:                     r4 = r3.cachedNamesValues;
  573088:                     r1 = null;
  573089:                     if(!(r4 == r1)) { _fun13797_ip = 19; continue _fun13797 }
~~~

#### Match 3: line 573074 (near getCachedNames (line 573054))

~~~text
  573068: case 26:
  573069:                     if(r3) { _fun13796_ip = 35; continue _fun13796 }
  573070: case 29:
  573071:                     r3 = new Array(0);
  573072:                     return r3;
  573073: case 35:
  573074:                     r2 = r2.cachedNamesValues;
  573075:                     if(!(r2 == r0)) { _fun13796_ip = 49; continue _fun13796 }
  573076: case 45:
  573077:                     r2 = new Array(0);
  573078: case 49:
  573079:                     return r2;
  573080:                 }
  573081:             };
  573082:             r6['getCachedNames'] = r8;
  573083:             r8 = function(a0, a1) { // Original name: addCachedNamesValue
  573084:                 _fun13797: for(var _fun13797_ip = 0; ; ) switch(_fun13797_ip) {
  573085: case 0:
  573086:                     r3 = a0;
  573087:                     r4 = r3.cachedNamesValues;
  573088:                     r1 = null;
  573089:                     if(!(r4 == r1)) { _fun13797_ip = 19; continue _fun13797 }
  573090: case 15:
  573091:                     r4 = new Array(0);
  573092: case 19:
  573093:                     r2 = r4.length;
  573094:                     r0 = 20;
  573095:                     r5 = r4;
  573096:                     if(!(r2 >= r0)) { _fun13797_ip = 56; continue _fun13797 }
  573097: case 34:
  573098:                     r2 = r4.slice;
  573099:                     r6 = r4.length;
  573100:                     r0 = 19;
~~~

#### Match 4: line 573082 (near getCachedNames (line 573054))

~~~text
  573076: case 45:
  573077:                     r2 = new Array(0);
  573078: case 49:
  573079:                     return r2;
  573080:                 }
  573081:             };
  573082:             r6['getCachedNames'] = r8;
  573083:             r8 = function(a0, a1) { // Original name: addCachedNamesValue
  573084:                 _fun13797: for(var _fun13797_ip = 0; ; ) switch(_fun13797_ip) {
  573085: case 0:
  573086:                     r3 = a0;
  573087:                     r4 = r3.cachedNamesValues;
  573088:                     r1 = null;
  573089:                     if(!(r4 == r1)) { _fun13797_ip = 19; continue _fun13797 }
  573090: case 15:
  573091:                     r4 = new Array(0);
  573092: case 19:
  573093:                     r2 = r4.length;
  573094:                     r0 = 20;
  573095:                     r5 = r4;
  573096:                     if(!(r2 >= r0)) { _fun13797_ip = 56; continue _fun13797 }
  573097: case 34:
  573098:                     r2 = r4.slice;
  573099:                     r6 = r4.length;
  573100:                     r0 = 19;
  573101:                     r0 = r6 - r0;
  573102:                     r5 = r2.bind(r4)(r0);
  573103: case 56:
  573104:                     r4 = a1;
  573105:                     r2 = {};
  573106:                     r9 = r2;
  573107:                     r8 = r3;
  573108:                     r3 = copyDataProperties(r10, r9);
~~~

#### Match 5: line 573083 (near addCachedNamesValue (line 573083))

~~~text
  573077:                     r2 = new Array(0);
  573078: case 49:
  573079:                     return r2;
  573080:                 }
  573081:             };
  573082:             r6['getCachedNames'] = r8;
  573083:             r8 = function(a0, a1) { // Original name: addCachedNamesValue
  573084:                 _fun13797: for(var _fun13797_ip = 0; ; ) switch(_fun13797_ip) {
  573085: case 0:
  573086:                     r3 = a0;
  573087:                     r4 = r3.cachedNamesValues;
  573088:                     r1 = null;
  573089:                     if(!(r4 == r1)) { _fun13797_ip = 19; continue _fun13797 }
  573090: case 15:
  573091:                     r4 = new Array(0);
  573092: case 19:
  573093:                     r2 = r4.length;
  573094:                     r0 = 20;
  573095:                     r5 = r4;
  573096:                     if(!(r2 >= r0)) { _fun13797_ip = 56; continue _fun13797 }
  573097: case 34:
  573098:                     r2 = r4.slice;
  573099:                     r6 = r4.length;
  573100:                     r0 = 19;
  573101:                     r0 = r6 - r0;
  573102:                     r5 = r2.bind(r4)(r0);
  573103: case 56:
  573104:                     r4 = a1;
  573105:                     r2 = {};
  573106:                     r9 = r2;
  573107:                     r8 = r3;
  573108:                     r3 = copyDataProperties(r10, r9);
  573109:                     r3 = new Array(1);
~~~

### Anchor: cachedNamesValues
Occurrences: 4

First source locations: 573074, 573087, 573115, 1175899

#### Match 1: line 573074 (near getCachedNames (line 573054))

~~~text
  573068: case 26:
  573069:                     if(r3) { _fun13796_ip = 35; continue _fun13796 }
  573070: case 29:
  573071:                     r3 = new Array(0);
  573072:                     return r3;
  573073: case 35:
  573074:                     r2 = r2.cachedNamesValues;
  573075:                     if(!(r2 == r0)) { _fun13796_ip = 49; continue _fun13796 }
  573076: case 45:
  573077:                     r2 = new Array(0);
  573078: case 49:
  573079:                     return r2;
  573080:                 }
  573081:             };
  573082:             r6['getCachedNames'] = r8;
  573083:             r8 = function(a0, a1) { // Original name: addCachedNamesValue
  573084:                 _fun13797: for(var _fun13797_ip = 0; ; ) switch(_fun13797_ip) {
  573085: case 0:
  573086:                     r3 = a0;
  573087:                     r4 = r3.cachedNamesValues;
  573088:                     r1 = null;
  573089:                     if(!(r4 == r1)) { _fun13797_ip = 19; continue _fun13797 }
  573090: case 15:
  573091:                     r4 = new Array(0);
  573092: case 19:
  573093:                     r2 = r4.length;
  573094:                     r0 = 20;
  573095:                     r5 = r4;
  573096:                     if(!(r2 >= r0)) { _fun13797_ip = 56; continue _fun13797 }
  573097: case 34:
  573098:                     r2 = r4.slice;
  573099:                     r6 = r4.length;
  573100:                     r0 = 19;
~~~

#### Match 2: line 573087 (near addCachedNamesValue (line 573083))

~~~text
  573081:             };
  573082:             r6['getCachedNames'] = r8;
  573083:             r8 = function(a0, a1) { // Original name: addCachedNamesValue
  573084:                 _fun13797: for(var _fun13797_ip = 0; ; ) switch(_fun13797_ip) {
  573085: case 0:
  573086:                     r3 = a0;
  573087:                     r4 = r3.cachedNamesValues;
  573088:                     r1 = null;
  573089:                     if(!(r4 == r1)) { _fun13797_ip = 19; continue _fun13797 }
  573090: case 15:
  573091:                     r4 = new Array(0);
  573092: case 19:
  573093:                     r2 = r4.length;
  573094:                     r0 = 20;
  573095:                     r5 = r4;
  573096:                     if(!(r2 >= r0)) { _fun13797_ip = 56; continue _fun13797 }
  573097: case 34:
  573098:                     r2 = r4.slice;
  573099:                     r6 = r4.length;
  573100:                     r0 = 19;
  573101:                     r0 = r6 - r0;
  573102:                     r5 = r2.bind(r4)(r0);
  573103: case 56:
  573104:                     r4 = a1;
  573105:                     r2 = {};
  573106:                     r9 = r2;
  573107:                     r8 = r3;
  573108:                     r3 = copyDataProperties(r10, r9);
  573109:                     r3 = new Array(1);
  573110:                     r7 = 0;
  573111:                     r9 = r3;
  573112:                     r8 = r5;
  573113:                     r0 = arraySpread(r10, r9, r8);
~~~

#### Match 3: line 573115 (near addCachedNamesValue (line 573083))

~~~text
  573109:                     r3 = new Array(1);
  573110:                     r7 = 0;
  573111:                     r9 = r3;
  573112:                     r8 = r5;
  573113:                     r0 = arraySpread(r10, r9, r8);
  573114:                     r3[0] = r4;
  573115:                     r2['cachedNamesValues'] = r3;
  573116:                     return r2;
  573117:                 }
  573118:             };
  573119:             r6['addCachedNamesValue'] = r8;
  573120:             r8 = function(a0) { // Original name: getCachedNamesEnabled
  573121:                 _fun13798: for(var _fun13798_ip = 0; ; ) switch(_fun13798_ip) {
  573122: case 0:
  573123:                     r3 = a0;
  573124:                     r0 = null;
  573125:                     r1 = r3 == r0;
  573126:                     r2 = undefined;
  573127:                     if(r1) { _fun13798_ip = 20; continue _fun13798 }
  573128: case 14:
  573129:                     r2 = r3.cachedNames;
  573130: case 20:
  573131:                     if(!(r2 == r0)) { _fun13798_ip = 26; continue _fun13798 }
  573132: case 24:
  573133:                     r2 = false;
  573134: case 26:
  573135:                     return r2;
  573136:                 }
  573137:             };
  573138:             r6['getCachedNamesEnabled'] = r8;
  573139:             r8 = function(a0, a1) { // Original name: setCachedNamesEnabled
  573140:                 r2 = {'cachedNames': null};
  573141:                 r1 = a1;
~~~

#### Match 4: line 1175899 (near onPress (line 1175798))

~~~text
 1175893:                                             r1['unlockedFeatureFlags'] = r0;
 1175894:                                             r1['additionalLocation'] = r0;
 1175895:                                             r1['additionalOrientation'] = r0;
 1175896:                                             r1['rssiThreshold'] = r0;
 1175897:                                             r1['enableSmartName'] = r0;
 1175898:                                             r1['cachedNames'] = r0;
 1175899:                                             r1['cachedNamesValues'] = r0;
 1175900:                                             r1['cameraMode'] = r0;
 1175901:                                             r1['cameraFps'] = r0;
 1175902:                                             r1['cameraDepth'] = r0;
 1175903:                                             r1['cameraLensOrder'] = r0;
 1175904:                                             r1['bluetoothScanningDuration'] = r0;
 1175905:                                             r1['keepAwake'] = r0;
 1175906:                                             r1['proximityLock'] = r0;
 1175907:                                             r1['humanReadableTimestampsFormat'] = r0;
 1175908:                                             r1['ntp'] = r0;
 1175909:                                             r1['language'] = r0;
 1175910:                                             r2 = _closure0_slot36;
 1175911:                                             r2 = r2.setLocaleToDevice;
 1175912:                                             r2 = r2.bind(r0)();
 1175913:                                             r1['upsampling'] = r0;
 1175914:                                             r1['resampling'] = r0;
 1175915:                                             r1['numericDownsampling'] = r0;
 1175916:                                             r1['numericDownsamplingAbs'] = r0;
 1175917:                                             r1['categoricalDownsampling'] = r0;
 1175918:                                             r1['fileName'] = r0;
 1175919:                                             r1['fileFormat'] = r0;
 1175920:                                             r1['rulesEnabled'] = r0;
 1175921:                                             r1['rulesLogging'] = r0;
 1175922:                                             r1['rulesRateLimit'] = r0;
 1175923:                                             r1['standardise'] = r0;
 1175924:                                             r1['zooOrientation'] = r0;
 1175925:                                             r1['zooStepCounter'] = r0;
~~~

### Anchor: addCachedNamesValue
Occurrences: 3

First source locations: 573083, 573119, 1448396

#### Match 1: line 573083 (near addCachedNamesValue (line 573083))

~~~text
  573077:                     r2 = new Array(0);
  573078: case 49:
  573079:                     return r2;
  573080:                 }
  573081:             };
  573082:             r6['getCachedNames'] = r8;
  573083:             r8 = function(a0, a1) { // Original name: addCachedNamesValue
  573084:                 _fun13797: for(var _fun13797_ip = 0; ; ) switch(_fun13797_ip) {
  573085: case 0:
  573086:                     r3 = a0;
  573087:                     r4 = r3.cachedNamesValues;
  573088:                     r1 = null;
  573089:                     if(!(r4 == r1)) { _fun13797_ip = 19; continue _fun13797 }
  573090: case 15:
  573091:                     r4 = new Array(0);
  573092: case 19:
  573093:                     r2 = r4.length;
  573094:                     r0 = 20;
  573095:                     r5 = r4;
  573096:                     if(!(r2 >= r0)) { _fun13797_ip = 56; continue _fun13797 }
  573097: case 34:
  573098:                     r2 = r4.slice;
  573099:                     r6 = r4.length;
  573100:                     r0 = 19;
  573101:                     r0 = r6 - r0;
  573102:                     r5 = r2.bind(r4)(r0);
  573103: case 56:
  573104:                     r4 = a1;
  573105:                     r2 = {};
  573106:                     r9 = r2;
  573107:                     r8 = r3;
  573108:                     r3 = copyDataProperties(r10, r9);
  573109:                     r3 = new Array(1);
  573110:                     r7 = 0;
  573111:                     r9 = r3;
  573112:                     r8 = r5;
  573113:                     r0 = arraySpread(r10, r9, r8);
  573114:                     r3[0] = r4;
  573115:                     r2['cachedNamesValues'] = r3;
  573116:                     return r2;
  573117:                 }
  573118:             };
  573119:             r6['addCachedNamesValue'] = r8;
  573120:             r8 = function(a0) { // Original name: getCachedNamesEnabled
  573121:                 _fun13798: for(var _fun13798_ip = 0; ; ) switch(_fun13798_ip) {
  573122: case 0:
  573123:                     r3 = a0;
  573124:                     r0 = null;
  573125:                     r1 = r3 == r0;
  573126:                     r2 = undefined;
  573127:                     if(r1) { _fun13798_ip = 20; continue _fun13798 }
  573128: case 14:
  573129:                     r2 = r3.cachedNames;
  573130: case 20:
  573131:                     if(!(r2 == r0)) { _fun13798_ip = 26; continue _fun13798 }
  573132: case 24:
  573133:                     r2 = false;
  573134: case 26:
  573135:                     return r2;
  573136:                 }
  573137:             };
  573138:             r6['getCachedNamesEnabled'] = r8;
  573139:             r8 = function(a0, a1) { // Original name: setCachedNamesEnabled
  573140:                 r2 = {'cachedNames': null};
  573141:                 r1 = a1;
  573142:                 r2[0] = r1;
  573143:                 r0 = undefined;
  573144:                 r1 = a0;
  573145:                 r1 = r1.bind(r0)(r2);
  573146:                 return r1;
  573147:             };
  573148:             r6['setCachedNamesEnabled'] = r8;
  573149:             r8 = function(a0) { // Original name: getWhatsNewVersion
  573150:                 _fun13800: for(var _fun13800_ip = 0; ; ) switch(_fun13800_ip) {
  573151: case 0:
  573152:                     r4 = a0;
  573153:                     r1 = null;
  573154:                     r2 = r4 == r1;
  573155:                     r3 = undefined;
  573156:                     if(r2) { _fun13800_ip = 20; continue _fun13800 }
  573157: case 14:
  573158:                     r3 = r4.whatsNewVersion;
  573159: case 20:
  573160:                     if(!(r3 == r1)) { _fun13800_ip = 26; continue _fun13800 }
  573161: case 24:
  573162:                     r3 = 0;
  573163: case 26:
  573164:                     return r3;
  573165:                 }
  573166:             };
  573167:             r6['getWhatsNewVersion'] = r8;
  573168:             r8 = function(a0, a1) { // Original name: setWhatsNewVersion
  573169:                 r2 = {'whatsNewVersion': null};
  573170:                 r1 = a1;
  573171:                 r2[0] = r1;
  573172:                 r0 = undefined;
  573173:                 r1 = a0;
  573174:                 r1 = r1.bind(r0)(r2);
  573175:                 return r1;
  573176:             };
  573177:             r6['setWhatsNewVersion'] = r8;
  573178:             r8 = function(a0) { // Original name: getSubscription
  573179:                 _fun13802: for(var _fun13802_ip = 0; ; ) switch(_fun13802_ip) {
  573180: case 0:
  573181:                     r2 = a0;
  573182:                     r0 = null;
  573183:                     r0 = r2 == r0;
~~~

#### Match 2: line 573119 (near addCachedNamesValue (line 573083))

~~~text
  573113:                     r0 = arraySpread(r10, r9, r8);
  573114:                     r3[0] = r4;
  573115:                     r2['cachedNamesValues'] = r3;
  573116:                     return r2;
  573117:                 }
  573118:             };
  573119:             r6['addCachedNamesValue'] = r8;
  573120:             r8 = function(a0) { // Original name: getCachedNamesEnabled
  573121:                 _fun13798: for(var _fun13798_ip = 0; ; ) switch(_fun13798_ip) {
  573122: case 0:
  573123:                     r3 = a0;
  573124:                     r0 = null;
  573125:                     r1 = r3 == r0;
  573126:                     r2 = undefined;
  573127:                     if(r1) { _fun13798_ip = 20; continue _fun13798 }
  573128: case 14:
  573129:                     r2 = r3.cachedNames;
  573130: case 20:
  573131:                     if(!(r2 == r0)) { _fun13798_ip = 26; continue _fun13798 }
  573132: case 24:
  573133:                     r2 = false;
  573134: case 26:
  573135:                     return r2;
  573136:                 }
  573137:             };
  573138:             r6['getCachedNamesEnabled'] = r8;
  573139:             r8 = function(a0, a1) { // Original name: setCachedNamesEnabled
  573140:                 r2 = {'cachedNames': null};
  573141:                 r1 = a1;
  573142:                 r2[0] = r1;
  573143:                 r0 = undefined;
  573144:                 r1 = a0;
  573145:                 r1 = r1.bind(r0)(r2);
  573146:                 return r1;
  573147:             };
  573148:             r6['setCachedNamesEnabled'] = r8;
  573149:             r8 = function(a0) { // Original name: getWhatsNewVersion
  573150:                 _fun13800: for(var _fun13800_ip = 0; ; ) switch(_fun13800_ip) {
  573151: case 0:
  573152:                     r4 = a0;
  573153:                     r1 = null;
  573154:                     r2 = r4 == r1;
  573155:                     r3 = undefined;
  573156:                     if(r2) { _fun13800_ip = 20; continue _fun13800 }
  573157: case 14:
  573158:                     r3 = r4.whatsNewVersion;
  573159: case 20:
  573160:                     if(!(r3 == r1)) { _fun13800_ip = 26; continue _fun13800 }
  573161: case 24:
  573162:                     r3 = 0;
  573163: case 26:
  573164:                     return r3;
  573165:                 }
  573166:             };
  573167:             r6['getWhatsNewVersion'] = r8;
  573168:             r8 = function(a0, a1) { // Original name: setWhatsNewVersion
  573169:                 r2 = {'whatsNewVersion': null};
  573170:                 r1 = a1;
  573171:                 r2[0] = r1;
  573172:                 r0 = undefined;
  573173:                 r1 = a0;
  573174:                 r1 = r1.bind(r0)(r2);
  573175:                 return r1;
  573176:             };
  573177:             r6['setWhatsNewVersion'] = r8;
  573178:             r8 = function(a0) { // Original name: getSubscription
  573179:                 _fun13802: for(var _fun13802_ip = 0; ; ) switch(_fun13802_ip) {
  573180: case 0:
  573181:                     r2 = a0;
  573182:                     r0 = null;
  573183:                     r0 = r2 == r0;
  573184:                     r1 = undefined;
  573185:                     if(r0) { _fun13802_ip = 20; continue _fun13802 }
  573186: case 14:
  573187:                     r1 = r2.subscription;
  573188: case 20:
  573189:                     return r1;
  573190:                 }
  573191:             };
  573192:             r6['getSubscription'] = r8;
  573193:             r8 = function(a0) { // Original name: isPaidSubscriber
  573194:                 _fun13803: for(var _fun13803_ip = 0; ; ) switch(_fun13803_ip) {
  573195: case 0:
  573196:                     r2 = a0;
  573197:                     r0 = null;
  573198:                     r1 = r2 == r0;
  573199:                     r3 = undefined;
  573200:                     if(r1) { _fun13803_ip = 20; continue _fun13803 }
  573201: case 14:
  573202:                     r3 = r2.subscription;
  573203: case 20:
  573204:                     r0 = r3 != r0;
  573205:                     if(!r0) { _fun13803_ip = 35; continue _fun13803 }
  573206: case 27:
  573207:                     r2 = 'free';
  573208:                     r0 = r3 !== r2;
  573209: case 35:
  573210:                     return r0;
  573211:                 }
  573212:             };
  573213:             r6['isPaidSubscriber'] = r8;
  573214:             r8 = function(a0, a1) { // Original name: setSubscription, environment: r3
  573215:                 _fun13804: for(var _fun13804_ip = 0; ; ) switch(_fun13804_ip) {
  573216: case 0:
  573217:                     r3 = a0;
  573218:                     r2 = a1;
  573219:                     r1 = r3.subscription;
~~~

#### Match 3: line 1448396 (near ?anon_0_onSubmit (line 1448328))

~~~text
 1448390:                                             r2 = _closure0_slot136;
 1448391:                                             r0 = null;
 1448392:                                             r4 = r6;
 1448393:                                             if(!(r2 != r0)) { _fun39090_ip = 101; continue _fun39090 }
 1448394: case 45:
 1448395:                                             r2 = _closure0_slot38;
 1448396:                                             r3 = r2.addCachedNamesValue;
 1448397:                                             r2 = {'name': null, 'latitude': null, 'longitude': null};
 1448398:                                             r2[0] = r8;
 1448399:                                             r8 = _closure0_slot136;
 1448400:                                             r8 = r8.latitude;
 1448401:                                             r2[1] = r8;
 1448402:                                             r7 = _closure0_slot136;
 1448403:                                             r7 = r7.longitude;
 1448404:                                             r2[2] = r7;
 1448405:                                             r0 = undefined;
 1448406:                                             r4 = r3.bind(r0)(r6, r2);
 1448407: case 101:
 1448408:                                             r2 = _closure0_slot38;
 1448409:                                             r3 = r2.updateRecordingName;
 1448410:                                             r12 = _closure2_slot1;
 1448411:                                             r11 = r5.path;
 1448412:                                             r13 = undefined;
 1448413:                                             r10 = r5;
 1448414:                                             r9 = r4;
 1448415:                                             r1 = r14[r3](r13, r12, r11, r10, r9);
 1448416:                                             return r1;
 1448417:                                         }
 1448418:                                     };
 1448419:                                     r7 = r17.bind(r8)(r7);
 1448420:                                     r7 = _closure1_slot43;
 1448421:                                     if(r7) { _fun38077_ip = 279; continue _fun38077 }
 1448422: case 169:
 1448423:                                     r10 = _closure1_slot56;
 1448424:                                     r16 = r10.sharePaths;
 1448425:                                     r10 = {'title': null, 'path': null};
 1448426:                                     r10[0] = r12;
 1448427:                                     r12 = _closure1_slot6;
 1448428:                                     r12 = r12.path;
 1448429:                                     r10[1] = r12;
 1448430:                                     r15 = new Array(1);
 1448431:                                     r15[0] = r10;
 1448432:                                     r7 = _closure1_slot54;
 1448433:                                     r7 = r7.getAggregationFromState;
 1448434:                                     r14 = _closure1_slot23;
 1448435:                                     r21 = r7.bind(r8)(r14);
 1448436:                                     r20 = _closure1_slot8;
 1448437:                                     r22 = 'RECORDING_NAME-DATETIME_UTC_FORMATTED';
 1448438:                                     r23 = '.zip';
 1448439:                                     r25 = undefined;
 1448440:                                     r24 = r15;
 1448441:                                     r19 = r14;
 1448442:                                     r18 = r17;
 1448443:                                     r7 = r26[r16](r25, r24, r23, r22, r21, r20, r19, r18);
 1448444:                                     r2 = r6;
 1448445:                                     _closure2_slot1 = r6;
 1448446: case 267: // try_end2
 1448447:                                     r7 = {'value': undefined, 'done': true};
 1448448:                                     return r7;
 1448449: case 279: // try_start_3
 1448450:                                     r10 = _closure1_slot37;
 1448451:                                     r13 = null;
 1448452:                                     r12 = r10 == r13;
 1448453:                                     r7 = undefined;
 1448454:                                     if(r12) { _fun38077_ip = 314; continue _fun38077 }
 1448455: case 294:
 1448456:                                     r12 = r10.questionnaire;
 1448457:                                     r13 = r12 == r13;
 1448458:                                     r7 = undefined;
 1448459:                                     if(r13) { _fun38077_ip = 314; continue _fun38077 }
 1448460: case 309:
 1448461:                                     r7 = r12.length;
 1448462: case 314:
 1448463:                                     r5 = async function(a0) { // Original name: next, environment: r5
 1448464:                                         r0 = undefined;
 1448465:                                         r1 = undefined;
 1448466:                                         r1 = arguments;
 1448467:                                         r4 = r1;
 1448468:                                         r3 = makeAsyncIterator;
 1448469:                                         r2 = function* (a0) { // Original name: ?anon_0_next, environment: r1
 1448470:                                             r2 = a0;
 1448471:                                             var _closure3_slot0 = r2;
 1448472:                                             r0 = 0;
 1448473:                                             var _closure3_slot2 = r0;
 1448474:                                             var _closure3_slot3 = r0;
 1448475:                                             r1 = function* (a0) { // Original name: ?anon_0_next, environment: r1
 1448476:                                                 _fun39812: for(var _fun39812_ip = 0; ; ) switch(_fun39812_ip) {
 1448477: case 0:
 1448478:                                                     r0 = _closure3_slot3;
 1448479:                                                     r2 = r0;
 1448480:                                                     r4 = 2;
 1448481:                                                     if(!(r0 !== r4)) { _fun39812_ip = 367; continue _fun39812 }
 1448482: case 20:
 1448483:                                                     r0 = arguments[1];
 1448484:                                                     r3 = a0;
 1448485:                                                     r5 = r2;
 1448486:                                                     r6 = 3;
 1448487:                                                     if(!(r5 !== r6)) { _fun39812_ip = 330; continue _fun39812 }
 1448488: case 39: // try_start_0
 1448489:                                                     r2 = r4;
 1448490:                                                     _closure3_slot3 = r4;
 1448491:                                                     r7 = _closure3_slot2;
 1448492:                                                     r5 = 0;
 1448493:                                                     if(!(r5 !== r7)) { _fun39812_ip = 247; continue _fun39812 }
 1448494: case 59:
 1448495:                                                     r5 = 1;
 1448496:                                                     if(!(r5 !== r7)) { _fun39812_ip = 121; continue _fun39812 }
~~~

### Anchor: Custom File Names
Occurrences: 1

First source locations: 565327

#### Match 1: line 565327 (near get (line 565066))

~~~text
  565321:         r1[0] = r3;
  565322:         r3 = {'deleteStudyTitle': 'Delete Study', 'deleteStudyMessage': 'Are you sure you want to delete this Study? This action cannot be undone and all data collected will be deleted.', 'studyActive': 'Study Active', 'activeStudyDuplicateMessage': 'You currently have an active Study. You must first deactivate it before duplicating a Study.', 'activeStudyEditMessage': 'You currently have an active Study. You must first deactivate it before editing a Study.', 'studyEnded': 'Study Ended', 'studyEndedEditMessage': 'This Study has ended and can no longer be edited. You can reactivate it to make changes.', 'studyTooOld': 'Study Too Old', 'studyTooOldMessage': "This Study has been inactive for more than 90 days. In accordance with Sensor Logger's data privacy and retention policy, data associated with this Study has already been purged. You will need to create a new Study.", 'subscriptionRequired': 'Subscription Required', 'reactivateSubscriptionMessage': "You need to be subscribed to any one of the paid tiers to reactivate a Study. Otherwise, you can duplicate this Study under 'Manage'.", 'joinedStudy': 'Joined Study'};
  565323:         r1[1] = r3;
  565324:         r3 = {'studyEnded': 'Study Ended', 'studyEndedMessage1': 'Participants can no longer join or contribute. This Study and uploaded recordings will be deleted 90 days after it ended.', 'studyEndedMessage2': 'Contact the investigator or leave the Study.', 'studyEndedMessage3': 'Contact the investigator for more information.', 'studyEndedMessage4': 'It cannot be joined. Contact the Study investigator.', 'studyEndedMessage5': 'Participants can no longer contribute. You may extend the Study duration or delete the Study.', 'viewingAsInvestigator': 'Viewing as Investigator', 'viewingAsInvestigatorMessage': 'You can view the Study as a participant from the Studies screen.', 'viewingAsParticipant': 'Viewing as Participant', 'viewingAsParticipantMessage': 'You own this Study. View it as an investigator from the Studies screen.'};
  565325:         r1[105] = r3;
  565326:         r2[26] = r1;
  565327:         r1 = {'fileFormat': 'File Format', 'namingPattern': 'Naming Pattern', 'resample': 'Resample', 'downsample': 'Downsample', 'upsample': 'Upsample', 'namingPatternReset': 'Naming Pattern Reset', 'namingPatternResetMessage': 'Because you have selected a file format that does not perform any aggregation, the naming pattern has been reset to the default.', 'advancedExportFormats': 'Advanced Export Formats', 'advancedExportFormatsMessage': 'Exporting Combined CSV, Excel, KML or SQLite is only available to paying subscribers.', 'incompatibleNamingPattern': 'Incompatible Naming Pattern', 'incompatibleNamingPatternMessage': 'Because you have selected a file format that does not perform any aggregation, you cannot select a naming pattern that includes aggregators.', 'customFileNames': 'Custom File Names', 'customFileNamesMessage': 'Custom file name is only available to paying subscribers.', 'help': 'Help', 'footerNote': 'Local times are determined at the time of export, not at the time of recording. Exports are cached. Reduce the storage usage by periodically using the "Clear Export Cache" button on the Recordings screen, without any risk of data loss.', 'exportRecording': 'Export Recording', 'exportRecordings': 'Export %{count} Recordings', 'fileServerTip': 'Large Export? Try Local File Server.', 'tokens': null};
  565328:         r3 = {'name': 'Name', 'local': 'Local', 'utc': 'UTC', 'device': 'Device', 'platform': 'Platform', 'epoch': 'Epoch', 'aggregators': 'Aggregators'};
  565329:         r1[18] = r3;
  565330:         r2[27] = r1;
  565331:         r1 = {'bulkModeInstruction': 'Adding tags to %{count} recordings. Create new tags or tap to assign/unassign tags across all selected recordings.', 'singleModeInstruction': 'Add tags to recordings to help you better organise and filter them. Create new tags, tap to assign and unassign tags.', 'enterNewTag': 'Enter a New Tag', 'addTag': 'Add Tag', 'tagTooLong': 'Tag Too Long', 'tagTooLongMessage': 'Tags must be less than 20 characters long.', 'invalidTag': 'Invalid Tag', 'invalidTagMessage': 'This tag is reserved for internal use. Please choose another tag.', 'deleteTag': 'Delete Tag?', 'deleteTagMessage': 'This tag is not associated with any other recordings. Would you like to delete it?', 'keepTag': 'Keep Tag', 'deleteTagButton': 'Delete Tag', 'noTags': 'No Tags', 'noTagsSubtitle': 'Add a tag to a recording to help you better organise and filter them.', 'bulkModeTip': 'Tags with a checkmark are applied to all selected recordings. Tags with a dashed border are partially applied. Tap any tag to toggle across all selected recordings.', 'singleModeTip': 'Once a tag has been disassociated from all recordings, it will be deleted.'};
  565332:         r2[28] = r1;
  565333:         r1 = {'asParticipant': 'As Participant', 'asInvestigator': 'As Investigator', 'by': 'By %{investigatorName}', 'createJoin': 'Create / Join', 'joinStudy': 'Join a Study', 'joinStudySubtitle': 'Contribute your recordings to other researchers easily and securely.', 'createStudy': 'Create Study', 'createStudySubtitle': 'Request data from other Sensor Logger users seamlessly.', 'whatAreStudies': 'What are Studies?', 'bullet1': 'Collect data for research in a group', 'bullet2': 'Gather recordings from friends for hobbies', 'bullet3': 'Record consistently across devices', 'foundStudies': 'Found %{count} Studies.%{activeText}', 'activeText': ' One Study active.', 'cloudStorageExplanation': 'Cloud storage across all your Studies, Stories, Backups & Streams. Upgrade subscription to increase.'};
  565334:         r2[29] = r1;
  565335:         r1 = {'batteryWarning': 'High sampling frequency may drain battery quickly.', 'changeSamplingFrequency': 'Change Sampling Frequency', 'logAdditionalData': 'Log Additional Data', 'gpsConfiguration': 'GPS Configuration', 'cameraConfiguration': 'Camera Configuration', 'microphoneConfiguration': 'Microphone Configuration', 'accelerometer': null, 'gravity': null, 'gyroscope': null, 'orientation': null, 'magnetometer': null, 'compass': null, 'barometer': null, 'bluetooth': null, 'location': null, 'camera': null, 'heartRate': null, 'wristMotion': null, 'watchLocation': null, 'watchBarometer': null, 'watchMagnetometer': null, 'watchCompass': null, 'watchMicrophone': null, 'microphone': null, 'light': null, 'hinge': null, 'pedometer': null, 'headphone': null, 'battery': null, 'batteryTemp': null, 'brightness': null, 'network': null, 'wifi': null, 'activity': null};
  565336:         r3 = {'subtitle': 'Linear Acceleration', 'description': "Measures the acceleration in the device's coordinate system. The influence of the gravity has been removed. This post-processing is performed by the operating system, not by this app. When available, an additional file named TotalAcceleration is recorded, containing the sum of the linear acceleration and the gravitational acceleration vector.", 'units': "Reports in m/s². Always in the device's coordinate system (x, y, z). Assumes g to be 9.80665m/s²."};
  565337:         r1[6] = r3;
  565338:         r3 = {'subtitle': 'Gravity Vector', 'description': 'Measures the acceleration due to gravity. This is the contribution of the gravitational acceleration vector to the total acceleration vector.', 'units': "Reports in m/s². Always in the device's coordinate system (x, y, z). Assumes g to be 9.80665m/s²."};
  565339:         r1[7] = r3;
  565340:         r3 = {'subtitle': 'Rotation Rate', 'description': "Measures the device rotation rate in the device's coordinate system.", 'units': 'Angular velocity is reported in radians per second in (x, y, z).'};
  565341:         r1[8] = r3;
  565342:         r3 = {'subtitle': 'Device Orientation', 'description': "Measures the pitch, roll and yaw of the device with respect to the device's coordinate system. When available, the quaternions are also recorded.", 'units': 'Pitch, roll and yaw are reported in radians. Quaternions are reported in the form of (qx, qy, qz, qw).', 'warning': 'When available, it is recommended that you should use quaternions instead of the pitch, roll and yaw.'};
  565343:         r1[9] = r3;
  565344:         r3 = {'subtitle': 'Magnetic Field', 'description': "Measures the vector of the local magnetic field in the device's coordinate system.", 'units': 'Reports in microteslas.', 'warning': 'Readings can be influenced by any strong local magnetic field.'};
  565345:         r1[10] = r3;
  565346:         r3 = {'subtitle': 'Magnetic Bearing', 'description': 'Measures the compass heading with respect to the device, derived from the local magnetic field. Does not support device tilt compensation, so the device must be held flat.', 'units': 'Reports in degrees.', 'warning': 'Readings can be influenced by any strong local magnetic field.'};
  565347:         r1[11] = r3;
  565348:         r3 = {'subtitle': 'Altitude & Pressure', 'description': 'Measures atmospheric pressure and relative altitude changes.', 'units': 'Pressure is reported in mbar, and relative altitude is reported in meters since the start of the recording.'};
  565349:         r1[12] = r3;
  565350:         r3 = {'subtitle': 'All Nearby Devices', 'description': 'Bluetooth is a wireless technology standard used for exchanging data between fixed and mobile devices over short distances.', 'frequency': 'Dependent on bluetooth device, usually as frequently as the device advertises itself.', 'units': "The Received Signal Strength Indicator (RSSI) is measured in dBm. A greater negative value indicates a weaker signal. The manufacturer's data is logged raw to maximise compatibility. You have to decode it yourself.", 'warning': 'Bluetooth data is recorded only when the app is open and the screen is on. Some information is only available from bluetooth devices which are paired to your phone. All commas in the names are replaced with dashes; In CSV exports, comma separated lists are delimited by pipes.', 'configuration': 'Bluetooth Configuration', 'deviceDescription': '%{name} is a nearby Bluetooth device. This device %{connectableStatus}. The full device ID is %{id}.', 'thisDevice': 'This', 'connectable': 'is connectable', 'notConnectable': 'is not connectable', 'deviceWarning': "Bluetooth data is recorded only when the app is open and the screen is on. You may have to pair this device in your phone's settings to view more information, such as its name. All commas in the names are replaced with dashes; In CSV exports, comma separated lists are delimited by pipes.", 'statusActive': 'Active', 'statusIdle': 'Idle', 'statusOffline': 'Offline', 'missingPermissions': 'Missing Permissions', 'bluetoothPermissionMessage': 'You need to grant Bluetooth permissions in settings to use this feature.'};
  565351:         r1[13] = r3;
  565352:         r3 = {'subtitle': 'GPS Coordinates', 'description': 'Measures the GPS coordinates and altitude. Longitude and latitude are reported in degrees. Unless otherwise stated in the exported data, altitude refers to the ellipsoidal altitude (WGS84). In some cases, the altitude above mean sea level is also reported. Also logs speed and bearing.', 'units': 'Latitude is in degrees, with positive values indicating locations north of the equator (within -90 to 90 degrees), while longitude, also in degrees, uses positive values to denote locations east of the meridian line (within -180 to 180 degrees). Altitude is in meters, and is the height above the WGS84 ellipsoid. Bearing, in degrees from 0 to 360, is the direction relative to due north, with negative values indicating invalid data. Bearing accuracy, also in degrees, represents the accuracy of the bearing measurement, with negative values denoting invalid data. Horizontal and vertical accuracies are in meters. Speed and Speed accuracy are both in meters per second.', 'warning': 'The accuracy of the GPS sensor is dependent on the signal strength.'};
  565353:         r1[14] = r3;
~~~

### Anchor: DATETIME_LOCAL_FORMATTED
Occurrences: 10

First source locations: 1059285, 1059728, 1065651, 1065652, 1065672, 1065673, 1065704, 1065705, 1373444, 1373925

#### Match 1: line 1059285 (near makePath (line 1059249))

~~~text
 1059279:                             r7 = _closure1_slot3;
 1059280:                             r2 = _closure1_slot4;
 1059281:                             r8 = 'RECORDING_NAME';
 1059282:                             if(!(r5 !== r8)) { _fun28235_ip = 386; continue _fun28235 }
 1059283: case 56:
 1059284:                             r3 = r3 instanceof Object ? r3 : r4;
 1059285:                             r4 = 'DATETIME_LOCAL_FORMATTED';
 1059286:                             if(!(r5 !== r4)) { _fun28235_ip = 256; continue _fun28235 }
 1059287: case 71:
 1059288:                             r4 = 'DATETIME_UTC_FORMATTED';
 1059289:                             if(!(r5 !== r4)) { _fun28235_ip = 423; continue _fun28235 }
 1059290: case 82:
 1059291:                             r4 = 'DATETIME_UTC_EPOCH';
 1059292:                             if(!(r5 !== r4)) { _fun28235_ip = 241; continue _fun28235 }
 1059293: case 93:
 1059294:                             r1 = 'android';
 1059295:                             r4 = 'PLATFORM';
 1059296:                             if(!(r5 !== r4)) { _fun28235_ip = 423; continue _fun28235 }
 1059297: case 108:
 1059298:                             r4 = 'DEVICE_ID';
 1059299:                             if(!(r5 !== r4)) { _fun28235_ip = 207; continue _fun28235 }
 1059300: case 116:
 1059301:                             r1 = undefined;
 1059302:                             r4 = 'AGGREGATION_OPTION';
 1059303:                             if(!(r5 === r4)) { _fun28235_ip = 423; continue _fun28235 }
 1059304: case 129:
 1059305:                             r4 = r2.resamplingInterval;
 1059306:                             r8 = '-';
 1059307:                             r5 = r4 + r8;
 1059308:                             r4 = r2.numericalGrouping;
 1059309:                             r4 = r5 + r4;
 1059310:                             r5 = r2.categoricalGrouping;
 1059311:                             r4 = r4 + r8;
~~~

#### Match 2: line 1059728 (near ?anon_2_prepareExport (line 1059619))

~~~text
 1059722:                                 r0 = r2 === r1;
 1059723:                                 return r0;
 1059724:                             };
 1059725:                             r12 = r14.bind(r15)(r12);
 1059726:                             r15 = r12.sequence;
 1059727:                             _closure1_slot5 = r15;
 1059728:                             r12 = ['DATETIME_LOCAL_FORMATTED', 'DATETIME_UTC_FORMATTED', 'DATETIME_UTC_EPOCH'];
 1059729:                             _closure1_slot6 = r12;
 1059730:                             r14 = r15.every;
 1059731:                             r12 = function(a0) { // Environment: r7
 1059732:                                 r3 = _closure1_slot6;
 1059733:                                 r2 = r3.includes;
 1059734:                                 r1 = a0;
 1059735:                                 r1 = r2.bind(r3)(r1);
 1059736:                                 r0 = !r1;
 1059737:                                 return r0;
 1059738:                             };
 1059739:                             r12 = r14.bind(r15)(r12);
 1059740:                             _closure1_slot7 = r12;
 1059741:                             r12 = _closure0_slot18;
 1059742:                             r12 = r12.getUniqueDeviceId;
 1059743:                             r12 = r12.bind(r9)(r13);
 1059744:                             _closure1_slot8 = r12;
 1059745:                             r8 = _closure0_slot5;
 1059746:                             r12 = r8.activateKeepAwakeAsync;
 1059747:                             r8 = 'export';
 1059748:                             r8 = r12.bind(r9)(r8);
 1059749:                             r8 = true;
 1059750:                             r8 = r10.bind(r9)(r8);
 1059751:                             r8 = new Array(0);
 1059752:                             _closure1_slot9 = r8;
 1059753:                             r8 = global;
 1059754:                             r9 = r8.Promise;
~~~

#### Match 3: line 1065651 (near getFormatOptions (line 1065603))

~~~text
 1065645:                 r2 = r3.bind(r4)(r2);
 1065646:                 r1[1] = r2;
 1065647:                 r0[5] = r1;
 1065648:                 return r0;
 1065649:             };
 1065650:             var _closure0_slot31 = r3;
 1065651:             r4 = {'sequence': null, 'id': 'RECORDING_NAME-DATETIME_LOCAL_FORMATTED'};
 1065652:             r3 = ['RECORDING_NAME', 'DATETIME_LOCAL_FORMATTED'];
 1065653:             r4[0] = r3;
 1065654:             r3 = new Array(18);
 1065655:             r3[0] = r4;
 1065656:             r4 = {'sequence': null, 'id': 'RECORDING_NAME-DATETIME_UTC_FORMATTED'};
 1065657:             r5 = ['RECORDING_NAME', 'DATETIME_UTC_FORMATTED'];
 1065658:             r4[0] = r5;
 1065659:             r3[1] = r4;
 1065660:             r4 = {'sequence': null, 'id': 'RECORDING_NAME-DATETIME_UTC_FORMATTED-DEVICE_ID-PLATFORM'};
 1065661:             r5 = ['RECORDING_NAME', 'DATETIME_UTC_FORMATTED', 'DEVICE_ID'];
 1065662:             r4[0] = r5;
 1065663:             r3[2] = r4;
 1065664:             r4 = {'sequence': null, 'id': 'RECORDING_NAME-DATETIME_UTC_FORMATTED-PLATFORM'};
 1065665:             r5 = ['RECORDING_NAME', 'DATETIME_UTC_FORMATTED', 'PLATFORM'];
 1065666:             r4[0] = r5;
 1065667:             r3[3] = r4;
 1065668:             r4 = {'sequence': null, 'id': 'RECORDING_NAME-DATETIME_UTC_EPOCH'};
 1065669:             r5 = ['RECORDING_NAME', 'DATETIME_UTC_EPOCH'];
 1065670:             r4[0] = r5;
 1065671:             r3[4] = r4;
 1065672:             r4 = {'sequence': null, 'id': 'DATETIME_LOCAL_FORMATTED-RECORDING_NAME'};
 1065673:             r5 = ['DATETIME_LOCAL_FORMATTED', 'RECORDING_NAME'];
 1065674:             r4[0] = r5;
 1065675:             r3[5] = r4;
 1065676:             r4 = {'sequence': null, 'id': 'DATETIME_UTC_FORMATTED-RECORDING_NAME'};
 1065677:             r5 = ['DATETIME_UTC_FORMATTED', 'RECORDING_NAME'];
~~~

#### Match 4: line 1065652 (near getFormatOptions (line 1065603))

~~~text
 1065646:                 r1[1] = r2;
 1065647:                 r0[5] = r1;
 1065648:                 return r0;
 1065649:             };
 1065650:             var _closure0_slot31 = r3;
 1065651:             r4 = {'sequence': null, 'id': 'RECORDING_NAME-DATETIME_LOCAL_FORMATTED'};
 1065652:             r3 = ['RECORDING_NAME', 'DATETIME_LOCAL_FORMATTED'];
 1065653:             r4[0] = r3;
 1065654:             r3 = new Array(18);
 1065655:             r3[0] = r4;
 1065656:             r4 = {'sequence': null, 'id': 'RECORDING_NAME-DATETIME_UTC_FORMATTED'};
 1065657:             r5 = ['RECORDING_NAME', 'DATETIME_UTC_FORMATTED'];
 1065658:             r4[0] = r5;
 1065659:             r3[1] = r4;
 1065660:             r4 = {'sequence': null, 'id': 'RECORDING_NAME-DATETIME_UTC_FORMATTED-DEVICE_ID-PLATFORM'};
 1065661:             r5 = ['RECORDING_NAME', 'DATETIME_UTC_FORMATTED', 'DEVICE_ID'];
 1065662:             r4[0] = r5;
 1065663:             r3[2] = r4;
 1065664:             r4 = {'sequence': null, 'id': 'RECORDING_NAME-DATETIME_UTC_FORMATTED-PLATFORM'};
 1065665:             r5 = ['RECORDING_NAME', 'DATETIME_UTC_FORMATTED', 'PLATFORM'];
 1065666:             r4[0] = r5;
 1065667:             r3[3] = r4;
 1065668:             r4 = {'sequence': null, 'id': 'RECORDING_NAME-DATETIME_UTC_EPOCH'};
 1065669:             r5 = ['RECORDING_NAME', 'DATETIME_UTC_EPOCH'];
 1065670:             r4[0] = r5;
 1065671:             r3[4] = r4;
 1065672:             r4 = {'sequence': null, 'id': 'DATETIME_LOCAL_FORMATTED-RECORDING_NAME'};
 1065673:             r5 = ['DATETIME_LOCAL_FORMATTED', 'RECORDING_NAME'];
 1065674:             r4[0] = r5;
 1065675:             r3[5] = r4;
 1065676:             r4 = {'sequence': null, 'id': 'DATETIME_UTC_FORMATTED-RECORDING_NAME'};
 1065677:             r5 = ['DATETIME_UTC_FORMATTED', 'RECORDING_NAME'];
 1065678:             r4[0] = r5;
~~~

#### Match 5: line 1065672 (near getFormatOptions (line 1065603))

~~~text
 1065666:             r4[0] = r5;
 1065667:             r3[3] = r4;
 1065668:             r4 = {'sequence': null, 'id': 'RECORDING_NAME-DATETIME_UTC_EPOCH'};
 1065669:             r5 = ['RECORDING_NAME', 'DATETIME_UTC_EPOCH'];
 1065670:             r4[0] = r5;
 1065671:             r3[4] = r4;
 1065672:             r4 = {'sequence': null, 'id': 'DATETIME_LOCAL_FORMATTED-RECORDING_NAME'};
 1065673:             r5 = ['DATETIME_LOCAL_FORMATTED', 'RECORDING_NAME'];
 1065674:             r4[0] = r5;
 1065675:             r3[5] = r4;
 1065676:             r4 = {'sequence': null, 'id': 'DATETIME_UTC_FORMATTED-RECORDING_NAME'};
 1065677:             r5 = ['DATETIME_UTC_FORMATTED', 'RECORDING_NAME'];
 1065678:             r4[0] = r5;
 1065679:             r3[6] = r4;
 1065680:             r4 = {'sequence': null, 'id': 'DATETIME_UTC_FORMATTED-RECORDING_NAME-DEVICE_ID'};
 1065681:             r5 = ['DATETIME_UTC_FORMATTED', 'RECORDING_NAME', 'DEVICE_ID'];
 1065682:             r4[0] = r5;
 1065683:             r3[7] = r4;
 1065684:             r4 = {'sequence': null, 'id': 'DATETIME_UTC_FORMATTED-RECORDING_NAME-PLATFORM'};
 1065685:             r5 = ['DATETIME_UTC_FORMATTED', 'RECORDING_NAME', 'PLATFORM'];
 1065686:             r4[0] = r5;
 1065687:             r3[8] = r4;
 1065688:             r4 = {'sequence': null, 'id': 'DATETIME_UTC_EPOCH-RECORDING_NAME'};
 1065689:             r5 = ['DATETIME_UTC_EPOCH', 'RECORDING_NAME'];
 1065690:             r4[0] = r5;
 1065691:             r3[9] = r4;
 1065692:             r4 = {'sequence': null, 'id': 'RECORDING_NAME'};
 1065693:             r5 = ['RECORDING_NAME'];
 1065694:             r4[0] = r5;
 1065695:             r3[10] = r4;
 1065696:             r4 = {'sequence': null, 'id': 'RECORDING_NAME-DEVICE_ID'};
 1065697:             r5 = ['RECORDING_NAME', 'DEVICE_ID'];
 1065698:             r4[0] = r5;
~~~

### Anchor: DATETIME_UTC_FORMATTED
Occurrences: 23

First source locations: 569251, 1059288, 1059728, 1065656, 1065657, 1065660, 1065661, 1065664, 1065665, 1065676, 1065677, 1065680, 1065681, 1065684, 1065685, 1065708, 1065709, 1065716, 1065717, 1372408, 1373444, 1373925, 1448437

#### Match 1: line 569251 (near getFileName (line 569238))

~~~text
  569245:                     if(r1) { _fun13815_ip = 20; continue _fun13815 }
  569246: case 14:
  569247:                     r2 = r3.fileName;
  569248: case 20:
  569249:                     if(!(r2 == r0)) { _fun13815_ip = 28; continue _fun13815 }
  569250: case 24:
  569251:                     r2 = 'RECORDING_NAME-DATETIME_UTC_FORMATTED';
  569252: case 28:
  569253:                     return r2;
  569254:                 }
  569255:             };
  569256:             var _closure0_slot67 = r4;
  569257:             r9 = global;
  569258:             r16 = r9.Object;
  569259:             r15 = r16.defineProperty;
  569260:             r14 = '__esModule';
  569261:             r13 = {'value': true};
  569262:             r13 = r15.bind(r16)(r6, r14, r13);
  569263:             r16 = r9.Object;
  569264:             r15 = r16.defineProperty;
  569265:             r14 = {'enumerable': true, 'get': null};
  569266:             r13 = function() { // Original name: get, environment: r3
  569267:                 r0 = _closure0_slot41;
  569268:                 r0 = r0.getSensorEnabled;
  569269:                 return r0;
  569270:             };
  569271:             r14[1] = r13;
  569272:             r13 = 'getSensorEnabled';
  569273:             r13 = r15.bind(r16)(r6, r13, r14);
  569274:             r16 = r9.Object;
  569275:             r15 = r16.defineProperty;
  569276:             r14 = {'enumerable': true, 'get': null};
  569277:             r13 = function() { // Original name: get, environment: r3
~~~

#### Match 2: line 1059288 (near makePath (line 1059249))

~~~text
 1059282:                             if(!(r5 !== r8)) { _fun28235_ip = 386; continue _fun28235 }
 1059283: case 56:
 1059284:                             r3 = r3 instanceof Object ? r3 : r4;
 1059285:                             r4 = 'DATETIME_LOCAL_FORMATTED';
 1059286:                             if(!(r5 !== r4)) { _fun28235_ip = 256; continue _fun28235 }
 1059287: case 71:
 1059288:                             r4 = 'DATETIME_UTC_FORMATTED';
 1059289:                             if(!(r5 !== r4)) { _fun28235_ip = 423; continue _fun28235 }
 1059290: case 82:
 1059291:                             r4 = 'DATETIME_UTC_EPOCH';
 1059292:                             if(!(r5 !== r4)) { _fun28235_ip = 241; continue _fun28235 }
 1059293: case 93:
 1059294:                             r1 = 'android';
 1059295:                             r4 = 'PLATFORM';
 1059296:                             if(!(r5 !== r4)) { _fun28235_ip = 423; continue _fun28235 }
 1059297: case 108:
 1059298:                             r4 = 'DEVICE_ID';
 1059299:                             if(!(r5 !== r4)) { _fun28235_ip = 207; continue _fun28235 }
 1059300: case 116:
 1059301:                             r1 = undefined;
 1059302:                             r4 = 'AGGREGATION_OPTION';
 1059303:                             if(!(r5 === r4)) { _fun28235_ip = 423; continue _fun28235 }
 1059304: case 129:
 1059305:                             r4 = r2.resamplingInterval;
 1059306:                             r8 = '-';
 1059307:                             r5 = r4 + r8;
 1059308:                             r4 = r2.numericalGrouping;
 1059309:                             r4 = r5 + r4;
 1059310:                             r5 = r2.categoricalGrouping;
 1059311:                             r4 = r4 + r8;
 1059312:                             r4 = r4 + r5;
 1059313:                             r5 = r2.upsampling;
 1059314:                             r4 = r4 + r8;
~~~

#### Match 3: line 1059728 (near ?anon_2_prepareExport (line 1059619))

~~~text
 1059722:                                 r0 = r2 === r1;
 1059723:                                 return r0;
 1059724:                             };
 1059725:                             r12 = r14.bind(r15)(r12);
 1059726:                             r15 = r12.sequence;
 1059727:                             _closure1_slot5 = r15;
 1059728:                             r12 = ['DATETIME_LOCAL_FORMATTED', 'DATETIME_UTC_FORMATTED', 'DATETIME_UTC_EPOCH'];
 1059729:                             _closure1_slot6 = r12;
 1059730:                             r14 = r15.every;
 1059731:                             r12 = function(a0) { // Environment: r7
 1059732:                                 r3 = _closure1_slot6;
 1059733:                                 r2 = r3.includes;
 1059734:                                 r1 = a0;
 1059735:                                 r1 = r2.bind(r3)(r1);
 1059736:                                 r0 = !r1;
 1059737:                                 return r0;
 1059738:                             };
 1059739:                             r12 = r14.bind(r15)(r12);
 1059740:                             _closure1_slot7 = r12;
 1059741:                             r12 = _closure0_slot18;
 1059742:                             r12 = r12.getUniqueDeviceId;
 1059743:                             r12 = r12.bind(r9)(r13);
 1059744:                             _closure1_slot8 = r12;
 1059745:                             r8 = _closure0_slot5;
 1059746:                             r12 = r8.activateKeepAwakeAsync;
 1059747:                             r8 = 'export';
 1059748:                             r8 = r12.bind(r9)(r8);
 1059749:                             r8 = true;
 1059750:                             r8 = r10.bind(r9)(r8);
 1059751:                             r8 = new Array(0);
 1059752:                             _closure1_slot9 = r8;
 1059753:                             r8 = global;
 1059754:                             r9 = r8.Promise;
~~~

#### Match 4: line 1065656 (near getFormatOptions (line 1065603))

~~~text
 1065650:             var _closure0_slot31 = r3;
 1065651:             r4 = {'sequence': null, 'id': 'RECORDING_NAME-DATETIME_LOCAL_FORMATTED'};
 1065652:             r3 = ['RECORDING_NAME', 'DATETIME_LOCAL_FORMATTED'];
 1065653:             r4[0] = r3;
 1065654:             r3 = new Array(18);
 1065655:             r3[0] = r4;
 1065656:             r4 = {'sequence': null, 'id': 'RECORDING_NAME-DATETIME_UTC_FORMATTED'};
 1065657:             r5 = ['RECORDING_NAME', 'DATETIME_UTC_FORMATTED'];
 1065658:             r4[0] = r5;
 1065659:             r3[1] = r4;
 1065660:             r4 = {'sequence': null, 'id': 'RECORDING_NAME-DATETIME_UTC_FORMATTED-DEVICE_ID-PLATFORM'};
 1065661:             r5 = ['RECORDING_NAME', 'DATETIME_UTC_FORMATTED', 'DEVICE_ID'];
 1065662:             r4[0] = r5;
 1065663:             r3[2] = r4;
 1065664:             r4 = {'sequence': null, 'id': 'RECORDING_NAME-DATETIME_UTC_FORMATTED-PLATFORM'};
 1065665:             r5 = ['RECORDING_NAME', 'DATETIME_UTC_FORMATTED', 'PLATFORM'];
 1065666:             r4[0] = r5;
 1065667:             r3[3] = r4;
 1065668:             r4 = {'sequence': null, 'id': 'RECORDING_NAME-DATETIME_UTC_EPOCH'};
 1065669:             r5 = ['RECORDING_NAME', 'DATETIME_UTC_EPOCH'];
 1065670:             r4[0] = r5;
 1065671:             r3[4] = r4;
 1065672:             r4 = {'sequence': null, 'id': 'DATETIME_LOCAL_FORMATTED-RECORDING_NAME'};
 1065673:             r5 = ['DATETIME_LOCAL_FORMATTED', 'RECORDING_NAME'];
 1065674:             r4[0] = r5;
 1065675:             r3[5] = r4;
 1065676:             r4 = {'sequence': null, 'id': 'DATETIME_UTC_FORMATTED-RECORDING_NAME'};
 1065677:             r5 = ['DATETIME_UTC_FORMATTED', 'RECORDING_NAME'];
 1065678:             r4[0] = r5;
 1065679:             r3[6] = r4;
 1065680:             r4 = {'sequence': null, 'id': 'DATETIME_UTC_FORMATTED-RECORDING_NAME-DEVICE_ID'};
 1065681:             r5 = ['DATETIME_UTC_FORMATTED', 'RECORDING_NAME', 'DEVICE_ID'];
 1065682:             r4[0] = r5;
~~~

#### Match 5: line 1065657 (near getFormatOptions (line 1065603))

~~~text
 1065651:             r4 = {'sequence': null, 'id': 'RECORDING_NAME-DATETIME_LOCAL_FORMATTED'};
 1065652:             r3 = ['RECORDING_NAME', 'DATETIME_LOCAL_FORMATTED'];
 1065653:             r4[0] = r3;
 1065654:             r3 = new Array(18);
 1065655:             r3[0] = r4;
 1065656:             r4 = {'sequence': null, 'id': 'RECORDING_NAME-DATETIME_UTC_FORMATTED'};
 1065657:             r5 = ['RECORDING_NAME', 'DATETIME_UTC_FORMATTED'];
 1065658:             r4[0] = r5;
 1065659:             r3[1] = r4;
 1065660:             r4 = {'sequence': null, 'id': 'RECORDING_NAME-DATETIME_UTC_FORMATTED-DEVICE_ID-PLATFORM'};
 1065661:             r5 = ['RECORDING_NAME', 'DATETIME_UTC_FORMATTED', 'DEVICE_ID'];
 1065662:             r4[0] = r5;
 1065663:             r3[2] = r4;
 1065664:             r4 = {'sequence': null, 'id': 'RECORDING_NAME-DATETIME_UTC_FORMATTED-PLATFORM'};
 1065665:             r5 = ['RECORDING_NAME', 'DATETIME_UTC_FORMATTED', 'PLATFORM'];
 1065666:             r4[0] = r5;
 1065667:             r3[3] = r4;
 1065668:             r4 = {'sequence': null, 'id': 'RECORDING_NAME-DATETIME_UTC_EPOCH'};
 1065669:             r5 = ['RECORDING_NAME', 'DATETIME_UTC_EPOCH'];
 1065670:             r4[0] = r5;
 1065671:             r3[4] = r4;
 1065672:             r4 = {'sequence': null, 'id': 'DATETIME_LOCAL_FORMATTED-RECORDING_NAME'};
 1065673:             r5 = ['DATETIME_LOCAL_FORMATTED', 'RECORDING_NAME'];
 1065674:             r4[0] = r5;
 1065675:             r3[5] = r4;
 1065676:             r4 = {'sequence': null, 'id': 'DATETIME_UTC_FORMATTED-RECORDING_NAME'};
 1065677:             r5 = ['DATETIME_UTC_FORMATTED', 'RECORDING_NAME'];
 1065678:             r4[0] = r5;
 1065679:             r3[6] = r4;
 1065680:             r4 = {'sequence': null, 'id': 'DATETIME_UTC_FORMATTED-RECORDING_NAME-DEVICE_ID'};
 1065681:             r5 = ['DATETIME_UTC_FORMATTED', 'RECORDING_NAME', 'DEVICE_ID'];
 1065682:             r4[0] = r5;
 1065683:             r3[7] = r4;
~~~

### Anchor: AGGREGATION_OPTION
Occurrences: 9

First source locations: 1059302, 1065716, 1065717, 1065720, 1065721, 1372238, 1372391, 1373444, 1373925

#### Match 1: line 1059302 (near makePath (line 1059249))

~~~text
 1059296:                             if(!(r5 !== r4)) { _fun28235_ip = 423; continue _fun28235 }
 1059297: case 108:
 1059298:                             r4 = 'DEVICE_ID';
 1059299:                             if(!(r5 !== r4)) { _fun28235_ip = 207; continue _fun28235 }
 1059300: case 116:
 1059301:                             r1 = undefined;
 1059302:                             r4 = 'AGGREGATION_OPTION';
 1059303:                             if(!(r5 === r4)) { _fun28235_ip = 423; continue _fun28235 }
 1059304: case 129:
 1059305:                             r4 = r2.resamplingInterval;
 1059306:                             r8 = '-';
 1059307:                             r5 = r4 + r8;
 1059308:                             r4 = r2.numericalGrouping;
 1059309:                             r4 = r5 + r4;
 1059310:                             r5 = r2.categoricalGrouping;
 1059311:                             r4 = r4 + r8;
 1059312:                             r4 = r4 + r5;
 1059313:                             r5 = r2.upsampling;
 1059314:                             r4 = r4 + r8;
 1059315:                             r4 = r4 + r5;
 1059316:                             r5 = r2.groupingAbsolute;
 1059317:                             r2 = '';
 1059318:                             if(!r5) { _fun28235_ip = 198; continue _fun28235 }
 1059319: case 194:
 1059320:                             r2 = '-abs';
 1059321: case 198:
 1059322:                             r1 = r4 + r2;
 1059323:                             _fun28235_ip = 423; continue _fun28235;
 1059324: case 207:
 1059325:                             r5 = r7.replace;
 1059326:                             r4 = '';
 1059327:                             r2 = /-/g;
 1059328:                             r1 = r5.bind(r7)(r2, r4);
~~~

#### Match 2: line 1065716 (near getFormatOptions (line 1065603))

~~~text
 1065710:             r4[0] = r5;
 1065711:             r3[14] = r4;
 1065712:             r4 = {'sequence': null, 'id': 'DATETIME_UTC_EPOCH'};
 1065713:             r5 = ['DATETIME_UTC_EPOCH'];
 1065714:             r4[0] = r5;
 1065715:             r3[15] = r4;
 1065716:             r4 = {'sequence': null, 'id': 'DATETIME_UTC_FORMATTED-AGGREGATION_OPTION'};
 1065717:             r5 = ['DATETIME_UTC_FORMATTED', 'AGGREGATION_OPTION'];
 1065718:             r4[0] = r5;
 1065719:             r3[16] = r4;
 1065720:             r4 = {'sequence': null, 'id': 'RECORDING_NAME-AGGREGATION_OPTION'};
 1065721:             r5 = ['RECORDING_NAME', 'AGGREGATION_OPTION'];
 1065722:             r4[0] = r5;
 1065723:             r3[17] = r4;
 1065724:             var _closure0_slot32 = r3;
 1065725:             r1 = r1.default;
 1065726:             r1 = r1.fs;
 1065727:             r1 = r1.dirs;
 1065728:             r1 = r1.DocumentDir;
 1065729:             var _closure0_slot33 = r1;
 1065730:             r1 = {};
 1065731:             var _closure0_slot45 = r1;
 1065732:             return r0;
 1065733:         }
 1065734:     };
 1065735:     r3 = r8.bind(r2)(r3, r7, r6);
 1065736:     r8 = r0.__d;
 1065737:     r7 = 2460;
 1065738:     r6 = [295, 2461, 2462];
 1065739:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
 1065740:         _fun2467: for(var _fun2467_ip = 0; ; ) switch(_fun2467_ip) {
 1065741: case 0:
 1065742:             r4 = a1;
~~~

#### Match 3: line 1065717 (near getFormatOptions (line 1065603))

~~~text
 1065711:             r3[14] = r4;
 1065712:             r4 = {'sequence': null, 'id': 'DATETIME_UTC_EPOCH'};
 1065713:             r5 = ['DATETIME_UTC_EPOCH'];
 1065714:             r4[0] = r5;
 1065715:             r3[15] = r4;
 1065716:             r4 = {'sequence': null, 'id': 'DATETIME_UTC_FORMATTED-AGGREGATION_OPTION'};
 1065717:             r5 = ['DATETIME_UTC_FORMATTED', 'AGGREGATION_OPTION'];
 1065718:             r4[0] = r5;
 1065719:             r3[16] = r4;
 1065720:             r4 = {'sequence': null, 'id': 'RECORDING_NAME-AGGREGATION_OPTION'};
 1065721:             r5 = ['RECORDING_NAME', 'AGGREGATION_OPTION'];
 1065722:             r4[0] = r5;
 1065723:             r3[17] = r4;
 1065724:             var _closure0_slot32 = r3;
 1065725:             r1 = r1.default;
 1065726:             r1 = r1.fs;
 1065727:             r1 = r1.dirs;
 1065728:             r1 = r1.DocumentDir;
 1065729:             var _closure0_slot33 = r1;
 1065730:             r1 = {};
 1065731:             var _closure0_slot45 = r1;
 1065732:             return r0;
 1065733:         }
 1065734:     };
 1065735:     r3 = r8.bind(r2)(r3, r7, r6);
 1065736:     r8 = r0.__d;
 1065737:     r7 = 2460;
 1065738:     r6 = [295, 2461, 2462];
 1065739:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
 1065740:         _fun2467: for(var _fun2467_ip = 0; ; ) switch(_fun2467_ip) {
 1065741: case 0:
 1065742:             r4 = a1;
 1065743:             r9 = a5;
~~~

#### Match 4: line 1065720 (near getFormatOptions (line 1065603))

~~~text
 1065714:             r4[0] = r5;
 1065715:             r3[15] = r4;
 1065716:             r4 = {'sequence': null, 'id': 'DATETIME_UTC_FORMATTED-AGGREGATION_OPTION'};
 1065717:             r5 = ['DATETIME_UTC_FORMATTED', 'AGGREGATION_OPTION'];
 1065718:             r4[0] = r5;
 1065719:             r3[16] = r4;
 1065720:             r4 = {'sequence': null, 'id': 'RECORDING_NAME-AGGREGATION_OPTION'};
 1065721:             r5 = ['RECORDING_NAME', 'AGGREGATION_OPTION'];
 1065722:             r4[0] = r5;
 1065723:             r3[17] = r4;
 1065724:             var _closure0_slot32 = r3;
 1065725:             r1 = r1.default;
 1065726:             r1 = r1.fs;
 1065727:             r1 = r1.dirs;
 1065728:             r1 = r1.DocumentDir;
 1065729:             var _closure0_slot33 = r1;
 1065730:             r1 = {};
 1065731:             var _closure0_slot45 = r1;
 1065732:             return r0;
 1065733:         }
 1065734:     };
 1065735:     r3 = r8.bind(r2)(r3, r7, r6);
 1065736:     r8 = r0.__d;
 1065737:     r7 = 2460;
 1065738:     r6 = [295, 2461, 2462];
 1065739:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
 1065740:         _fun2467: for(var _fun2467_ip = 0; ; ) switch(_fun2467_ip) {
 1065741: case 0:
 1065742:             r4 = a1;
 1065743:             r9 = a5;
 1065744:             var _closure0_slot0 = r9;
 1065745:             r1 = a6;
 1065746:             r5 = global;
~~~

#### Match 5: line 1065721 (near getFormatOptions (line 1065603))

~~~text
 1065715:             r3[15] = r4;
 1065716:             r4 = {'sequence': null, 'id': 'DATETIME_UTC_FORMATTED-AGGREGATION_OPTION'};
 1065717:             r5 = ['DATETIME_UTC_FORMATTED', 'AGGREGATION_OPTION'];
 1065718:             r4[0] = r5;
 1065719:             r3[16] = r4;
 1065720:             r4 = {'sequence': null, 'id': 'RECORDING_NAME-AGGREGATION_OPTION'};
 1065721:             r5 = ['RECORDING_NAME', 'AGGREGATION_OPTION'];
 1065722:             r4[0] = r5;
 1065723:             r3[17] = r4;
 1065724:             var _closure0_slot32 = r3;
 1065725:             r1 = r1.default;
 1065726:             r1 = r1.fs;
 1065727:             r1 = r1.dirs;
 1065728:             r1 = r1.DocumentDir;
 1065729:             var _closure0_slot33 = r1;
 1065730:             r1 = {};
 1065731:             var _closure0_slot45 = r1;
 1065732:             return r0;
 1065733:         }
 1065734:     };
 1065735:     r3 = r8.bind(r2)(r3, r7, r6);
 1065736:     r8 = r0.__d;
 1065737:     r7 = 2460;
 1065738:     r6 = [295, 2461, 2462];
 1065739:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
 1065740:         _fun2467: for(var _fun2467_ip = 0; ; ) switch(_fun2467_ip) {
 1065741: case 0:
 1065742:             r4 = a1;
 1065743:             r9 = a5;
 1065744:             var _closure0_slot0 = r9;
 1065745:             r1 = a6;
 1065746:             r5 = global;
 1065747:             r8 = r5.Object;
~~~

### Anchor: isInternetReachable
Occurrences: 19

First source locations: 625613, 625619, 625623, 628512, 647305, 647449, 684113, 1050950, 1157696, 1160296, 1163098, 1365293, 1383681, 1383685, 1383687, 1450938, 1457579, 1457594, 1469803

#### Match 1: line 625613 (near isInternetReachable (line 625613))

~~~text
  625607:                     return r0;
  625608: case 32:
  625609:                     return r1;
  625610:                 }
  625611:             };
  625612:             var _closure0_slot58 = r5;
  625613:             r5 = async function() { // Original name: isInternetReachable, environment: r2
  625614:                 r0 = undefined;
  625615:                 r1 = undefined;
  625616:                 r1 = arguments;
  625617:                 r4 = r1;
  625618:                 r3 = makeAsyncIterator;
  625619:                 r2 = function* () { // Original name: ?anon_0_isInternetReachable, environment: r1
  625620:                     r0 = 0;
  625621:                     var _closure1_slot2 = r0;
  625622:                     var _closure1_slot3 = r0;
  625623:                     r1 = function* () { // Original name: ?anon_0_isInternetReachable, environment: r1
  625624:                         _fun32649: for(var _fun32649_ip = 0; ; ) switch(_fun32649_ip) {
  625625: case 0:
  625626:                             r0 = _closure1_slot3;
  625627:                             r2 = r0;
  625628:                             r4 = 2;
  625629:                             if(!(r0 !== r4)) { _fun32649_ip = 291; continue _fun32649 }
  625630: case 20:
  625631:                             r0 = arguments[1];
  625632:                             r3 = arguments[0];
  625633:                             r5 = r2;
  625634:                             r6 = 3;
  625635:                             if(!(r5 !== r6)) { _fun32649_ip = 254; continue _fun32649 }
  625636: case 39: // try_start_0
  625637:                             r2 = r4;
  625638:                             _closure1_slot3 = r4;
  625639:                             r5 = _closure1_slot2;
~~~

#### Match 2: line 625619 (near ?anon_0_isInternetReachable (line 625619))

~~~text
  625613:             r5 = async function() { // Original name: isInternetReachable, environment: r2
  625614:                 r0 = undefined;
  625615:                 r1 = undefined;
  625616:                 r1 = arguments;
  625617:                 r4 = r1;
  625618:                 r3 = makeAsyncIterator;
  625619:                 r2 = function* () { // Original name: ?anon_0_isInternetReachable, environment: r1
  625620:                     r0 = 0;
  625621:                     var _closure1_slot2 = r0;
  625622:                     var _closure1_slot3 = r0;
  625623:                     r1 = function* () { // Original name: ?anon_0_isInternetReachable, environment: r1
  625624:                         _fun32649: for(var _fun32649_ip = 0; ; ) switch(_fun32649_ip) {
  625625: case 0:
  625626:                             r0 = _closure1_slot3;
  625627:                             r2 = r0;
  625628:                             r4 = 2;
  625629:                             if(!(r0 !== r4)) { _fun32649_ip = 291; continue _fun32649 }
  625630: case 20:
  625631:                             r0 = arguments[1];
  625632:                             r3 = arguments[0];
  625633:                             r5 = r2;
  625634:                             r6 = 3;
  625635:                             if(!(r5 !== r6)) { _fun32649_ip = 254; continue _fun32649 }
  625636: case 39: // try_start_0
  625637:                             r2 = r4;
  625638:                             _closure1_slot3 = r4;
  625639:                             r5 = _closure1_slot2;
  625640:                             r8 = 0;
  625641:                             if(!(r8 !== r5)) { _fun32649_ip = 139; continue _fun32649 }
  625642: case 56:
  625643:                             r5 = 1;
  625644:                             if(!(r3 !== r5)) { _fun32649_ip = 130; continue _fun32649 }
  625645: case 63:
~~~

#### Match 3: line 625623 (near ?anon_0_isInternetReachable (line 625623))

~~~text
  625617:                 r4 = r1;
  625618:                 r3 = makeAsyncIterator;
  625619:                 r2 = function* () { // Original name: ?anon_0_isInternetReachable, environment: r1
  625620:                     r0 = 0;
  625621:                     var _closure1_slot2 = r0;
  625622:                     var _closure1_slot3 = r0;
  625623:                     r1 = function* () { // Original name: ?anon_0_isInternetReachable, environment: r1
  625624:                         _fun32649: for(var _fun32649_ip = 0; ; ) switch(_fun32649_ip) {
  625625: case 0:
  625626:                             r0 = _closure1_slot3;
  625627:                             r2 = r0;
  625628:                             r4 = 2;
  625629:                             if(!(r0 !== r4)) { _fun32649_ip = 291; continue _fun32649 }
  625630: case 20:
  625631:                             r0 = arguments[1];
  625632:                             r3 = arguments[0];
  625633:                             r5 = r2;
  625634:                             r6 = 3;
  625635:                             if(!(r5 !== r6)) { _fun32649_ip = 254; continue _fun32649 }
  625636: case 39: // try_start_0
  625637:                             r2 = r4;
  625638:                             _closure1_slot3 = r4;
  625639:                             r5 = _closure1_slot2;
  625640:                             r8 = 0;
  625641:                             if(!(r8 !== r5)) { _fun32649_ip = 139; continue _fun32649 }
  625642: case 56:
  625643:                             r5 = 1;
  625644:                             if(!(r3 !== r5)) { _fun32649_ip = 130; continue _fun32649 }
  625645: case 63:
  625646:                             if(!(r3 !== r4)) { _fun32649_ip = 111; continue _fun32649 }
  625647: case 67:
  625648:                             r5 = _closure1_slot0;
  625649:                             r7 = _closure1_slot1;
~~~

#### Match 4: line 628512 (near urlEncodeJson (line 628500))

~~~text
  628506:                 r1 = r3.bind(r4)(r1);
  628507:                 r0 = undefined;
  628508:                 r1 = r2.bind(r0)(r1);
  628509:                 return r1;
  628510:             };
  628511:             r6['urlEncodeJson'] = r7;
  628512:             r6['isInternetReachable'] = r5;
  628513:             r5 = function() { // Original name: useConnected, environment: r2
  628514:                 _fun14701: for(var _fun14701_ip = 0; ; ) switch(_fun14701_ip) {
  628515: case 0:
  628516:                     r7 = _closure0_slot4;
  628517:                     r3 = r7.useState;
  628518:                     r0 = true;
  628519:                     r3 = r3.bind(r7)(r0);
  628520:                     r4 = r3;
  628521:                     r5 = r4[Symbol.iterator];
  628522:                     r4 = r5().next;
  628523:                     r3 = r4;
  628524:                     r6 = r3().value;
  628525:                     r3 = r5;
  628526:                     r1 = undefined;
  628527:                     r0 = r3 === r1;
  628528:                     r3 = undefined;
  628529:                     if(r0) { _fun14701_ip = 49; continue _fun14701 }
  628530: case 46:
  628531:                     r3 = r6;
  628532: case 49:
  628533:                     r6 = undefined;
  628534:                     if(r0) { _fun14701_ip = 79; continue _fun14701 }
  628535: case 54:
  628536:                     r4 = r4().value;
  628537:                     r8 = r5;
  628538:                     r2 = r8 === r1;
~~~

#### Match 5: line 647305 (near useNetInfo (line 647268))

~~~text
  647299:                     r3 = new r12[r5](r11, r10);
  647300:                     r3 = r3 instanceof Object ? r3 : r4;
  647301:                     _closure0_slot7 = r3;
  647302: case 110:
  647303:                     r5 = _closure0_slot1;
  647304:                     r4 = r5.useState;
  647305:                     r3 = {'type': null, 'isConnected': null, 'isInternetReachable': null, 'details': null};
  647306:                     r6 = _closure0_slot5;
  647307:                     r6 = r6.NetInfoStateType;
  647308:                     r6 = r6.unknown;
  647309:                     r3[0] = r6;
  647310:                     r1 = undefined;
  647311:                     r3 = r4.bind(r1)(r3);
  647312:                     r4 = r3;
  647313:                     r6 = r4[Symbol.iterator];
  647314:                     r4 = r6().next;
  647315:                     r3 = r4;
  647316:                     r7 = r3().value;
  647317:                     r3 = r6;
  647318:                     r0 = r3 === r1;
  647319:                     r3 = undefined;
  647320:                     if(r0) { _fun14997_ip = 180; continue _fun14997 }
  647321: case 177:
  647322:                     r3 = r7;
  647323: case 180:
  647324:                     r7 = undefined;
  647325:                     if(r0) { _fun14997_ip = 210; continue _fun14997 }
  647326: case 185:
  647327:                     r4 = r4().value;
  647328:                     r8 = r6;
  647329:                     r2 = r8 === r1;
  647330:                     r7 = undefined;
  647331:                     r0 = r2;
~~~

### Anchor: shouldFetchWiFiSSID
Occurrences: 2

First source locations: 647766, 1457863

#### Match 1: line 647766 (near get (line 647759))

~~~text
  647760:             r0 = _closure0_slot0;
  647761:             return r0;
  647762:         };
  647763:         r3[1] = r1;
  647764:         r1 = 'default';
  647765:         r1 = r4.bind(r5)(r6, r1, r3);
  647766:         r1 = {'reachabilityUrl': 'https://clients3.google.com/generate_204', 'reachabilityMethod': 'HEAD', 'reachabilityHeaders': null, 'reachabilityTest': null, 'reachabilityShortTimeout': 5000, 'reachabilityLongTimeout': 60000, 'reachabilityRequestTimeout': 15000, 'reachabilityShouldRun': null, 'shouldFetchWiFiSSID': false, 'useNativeReachability': true};
  647767:         r3 = {};
  647768:         r1[2] = r3;
  647769:         r0 = undefined;
  647770:         r3 = function(a0) { // Original name: reachabilityTest
  647771:             r2 = global;
  647772:             r3 = r2.Promise;
  647773:             r2 = r3.resolve;
  647774:             r4 = a0;
  647775:             r4 = r4.status;
  647776:             r0 = 204;
  647777:             r1 = r4 === r0;
  647778:             r2 = r2.bind(r3)(r1);
  647779:             return r2;
  647780:         };
  647781:         r1[3] = r3;
  647782:         r3 = function() { // Original name: reachabilityShouldRun
  647783:             r0 = true;
  647784:             return r0;
  647785:         };
  647786:         r1[7] = r3;
  647787:         var _closure0_slot0 = r1;
  647788:         return r0;
  647789:     };
  647790:     r3 = r8.bind(r2)(r3, r7, r6);
  647791:     r8 = r0.__d;
  647792:     r7 = 1768;
~~~

#### Match 2: line 1457863 (near getUpdates (line 1457825))

~~~text
 1457857:                     _fun21685_ip = 151; continue _fun21685;
 1457858: case 91:
 1457859:                     r4 = _closure0_slot16;
 1457860:                     r8 = _closure0_slot2;
 1457861:                     r10 = r8.default;
 1457862:                     r9 = r10.configure;
 1457863:                     r8 = {'shouldFetchWiFiSSID': true};
 1457864:                     r8 = r9.bind(r10)(r8);
 1457865:                     r5 = r2;
 1457866:                     _fun21685_ip = 151; continue _fun21685;
 1457867: case 126:
 1457868:                     r4 = _closure0_slot15;
 1457869:                     r5 = r2;
 1457870:                     _fun21685_ip = 151; continue _fun21685;
 1457871: case 135:
 1457872:                     r4 = _closure0_slot12;
 1457873:                     r5 = r2;
 1457874:                     _fun21685_ip = 151; continue _fun21685;
 1457875: case 144:
 1457876:                     r4 = _closure0_slot13;
 1457877:                     r5 = r2;
 1457878: case 151:
 1457879:                     r6 = a2;
 1457880:                     var _closure1_slot0 = r7;
 1457881:                     var _closure1_slot1 = r6;
 1457882:                     var _closure1_slot2 = r4;
 1457883:                     r4 = async function() { // Original name: getValue, environment: r2
 1457884:                         r0 = undefined;
 1457885:                         r1 = undefined;
 1457886:                         r1 = arguments;
 1457887:                         r4 = r1;
 1457888:                         r3 = makeAsyncIterator;
 1457889:                         r2 = function* () { // Original name: ?anon_2_getValue, environment: r1
~~~

### Anchor: cellularGeneration
Occurrences: 4

First source locations: 648168, 1457579, 1457678, 1469819

#### Match 1: line 648168 (near get (line 648163))

~~~text
  648162:         r3 = {'enumerable': true, 'get': null};
  648163:         r1 = function() { // Original name: get, environment: r2
  648164:             r0 = _closure0_slot1;
  648165:             return r0;
  648166:         };
  648167:         r3[1] = r1;
  648168:         r1 = 'NetInfoCellularGeneration';
  648169:         r1 = r4.bind(r5)(r6, r1, r3);
  648170:         r1 = {};
  648171:         r3 = 'unknown';
  648172:         r1['unknown'] = r3;
  648173:         r3 = 'none';
  648174:         r1['none'] = r3;
  648175:         r3 = 'cellular';
  648176:         r1['cellular'] = r3;
  648177:         r3 = 'wifi';
  648178:         r1['wifi'] = r3;
  648179:         r3 = 'bluetooth';
  648180:         r1['bluetooth'] = r3;
  648181:         r3 = 'ethernet';
  648182:         r1['ethernet'] = r3;
  648183:         r3 = 'wimax';
  648184:         r1['wimax'] = r3;
  648185:         r3 = 'vpn';
  648186:         r1['vpn'] = r3;
  648187:         r3 = 'other';
  648188:         r1['other'] = r3;
  648189:         var _closure0_slot0 = r1;
  648190:         r1 = {};
  648191:         r3 = '2g';
  648192:         r1['2g'] = r3;
  648193:         r3 = '3g';
  648194:         r1['3g'] = r3;
~~~

#### Match 2: line 1457579 (near ?anon_0_getNetworkUpdates (line 1457530))

~~~text
 1457573:                             r7 = r7.type;
 1457574:                             var _closure1_slot1 = r7;
 1457575:                             if(!(r7 == r5)) { _fun35951_ip = 157; continue _fun35951 }
 1457576: case 153:
 1457577:                             _closure1_slot1 = r5;
 1457578: case 157:
 1457579:                             r7 = {'type': null, 'isConnected': null, 'isInternetReachable': null, 'isWifiEnabled': null, 'isConnectionExpensive': null, 'ssid': null, 'bssid': null, 'strength': null, 'ipAddress': null, 'frequency': null, 'cellularGeneration': null, 'carrier': null};
 1457580:                             r8 = _closure1_slot13;
 1457581:                             r9 = _closure1_slot1;
 1457582:                             r7[0] = r9;
 1457583:                             r8 = _env_r8_slot0;
 1457584:                             r8 = r8.isConnected;
 1457585:                             var _closure1_slot2 = r8;
 1457586:                             if(!(r8 == r5)) { _fun35951_ip = 197; continue _fun35951 }
 1457587: case 193:
 1457588:                             _closure1_slot2 = r5;
 1457589: case 197:
 1457590:                             r8 = _closure1_slot13;
 1457591:                             r9 = _closure1_slot2;
 1457592:                             r7[1] = r9;
 1457593:                             r8 = _env_r8_slot0;
 1457594:                             r8 = r8.isInternetReachable;
 1457595:                             var _closure1_slot3 = r8;
 1457596:                             if(!(r8 == r5)) { _fun35951_ip = 231; continue _fun35951 }
 1457597: case 227:
 1457598:                             _closure1_slot3 = r5;
 1457599: case 231:
 1457600:                             r8 = _closure1_slot13;
 1457601:                             r9 = _closure1_slot3;
 1457602:                             r7[2] = r9;
 1457603:                             r8 = _env_r8_slot0;
 1457604:                             r8 = r8.isWifiEnabled;
 1457605:                             var _closure1_slot4 = r8;
~~~

#### Match 3: line 1457678 (near ?anon_0_getNetworkUpdates (line 1457530))

~~~text
 1457672:                             _closure1_slot10 = r5;
 1457673: case 483:
 1457674:                             r8 = _closure1_slot13;
 1457675:                             r9 = _closure1_slot10;
 1457676:                             r7[9] = r9;
 1457677:                             r8 = _env_r8_slot1;
 1457678:                             r8 = r8.cellularGeneration;
 1457679:                             var _closure1_slot11 = r8;
 1457680:                             if(!(r8 == r5)) { _fun35951_ip = 517; continue _fun35951 }
 1457681: case 513:
 1457682:                             _closure1_slot11 = r5;
 1457683: case 517:
 1457684:                             r8 = _closure1_slot13;
 1457685:                             r9 = _closure1_slot11;
 1457686:                             r7[10] = r9;
 1457687:                             r8 = _env_r8_slot1;
 1457688:                             r8 = r8.carrier;
 1457689:                             var _closure1_slot12 = r8;
 1457690:                             if(!(r8 == r5)) { _fun35951_ip = 551; continue _fun35951 }
 1457691: case 547:
 1457692:                             _closure1_slot12 = r5;
 1457693: case 551:
 1457694:                             r5 = _closure1_slot12;
 1457695:                             r7[11] = r5;
 1457696:                             r2 = r6;
 1457697:                             _closure1_slot16 = r6;
 1457698: case 566: // try_end0
 1457699:                             r5 = {'value': null, 'done': true};
 1457700:                             r5[0] = r7;
 1457701:                             return r5;
 1457702: case 578: // try_start_1
 1457703:                             r2 = r6;
 1457704:                             _closure1_slot16 = r6;
~~~

#### Match 4: line 1469819 (near filterRulesToRelevantSensors (line 1469419))

~~~text
 1469813:         r7 = {'measurement': 'strength', 'type': 'float'};
 1469814:         r6[7] = r7;
 1469815:         r7 = {'measurement': 'ipAddress', 'type': 'text'};
 1469816:         r6[8] = r7;
 1469817:         r7 = {'measurement': 'frequency', 'type': 'float'};
 1469818:         r6[9] = r7;
 1469819:         r7 = {'measurement': 'cellularGeneration', 'type': 'text'};
 1469820:         r6[10] = r7;
 1469821:         r7 = {'measurement': 'carrier', 'type': 'text'};
 1469822:         r6[11] = r7;
 1469823:         r5[16] = r6;
 1469824:         r6 = new Array(1);
 1469825:         r7 = {'measurement': 'activity', 'type': 'text'};
 1469826:         r6[0] = r7;
 1469827:         r5[17] = r6;
 1469828:         var _closure0_slot16 = r5;
 1469829:         r5 = ['>', '≥', '<', '≤', '=', '≠'];
 1469830:         var _closure0_slot17 = r5;
 1469831:         r5 = ['=', '≠'];
 1469832:         var _closure0_slot18 = r5;
 1469833:         r5 = ['before', 'after'];
 1469834:         var _closure0_slot19 = r5;
 1469835:         r5 = ['sunday', 'monday', 'tuesday', 'wednesday', 'thursday', 'friday', 'saturday'];
 1469836:         var _closure0_slot20 = r5;
 1469837:         r5 = ['>', '≥', '<', '≤', '=', '≠', 'reported as'];
 1469838:         var _closure0_slot21 = r5;
 1469839:         r5 = ['inside', 'outside'];
 1469840:         var _closure0_slot22 = r5;
 1469841:         r5 = ['local', 'utc'];
 1469842:         var _closure0_slot23 = r5;
 1469843:         r5 = {'conditionTriggered': 'Condition Triggered', 'launchSensorLogger': 'Launch to Stop Recording', 'recordingRunning': 'Recording Is Still Running', 'recordingPaused': 'Recording Is Paused', 'recordingResumed': 'Recording Is Resumed', 'recordingEnded': 'Recording Ended', 'recordingEndedView': 'Recording Ended, Tap to View', 'recordingEndedUpload': 'Recording Ended, Tap to Upload', 'largeAcceleration': 'Large Acceleration Is Detected', 'largeChange': 'Large Change Is Detected', 'highSpeed': 'High Speed Is Detected', 'lowBattery': 'Low Battery Is Detected', 'exitedGeofence': "You've Exited the Geofence", 'enteredGeofence': "You've Entered the Geofence", 'addAnnotation': 'Launch to Add an Annotation'};
 1469844:         var _closure0_slot24 = r5;
 1469845:         r6 = {'label': 'Sensor', 'value': 'sensor', 'default': null};
~~~

### Anchor: Network.csv
Occurrences: 0

No literal occurrence found.

### Anchor: WiFi.csv
Occurrences: 1

First source locations: 1383219

#### Match 1: line 1383219 (near get (line 1382948))

~~~text
 1383213:             r0 = 10000;
 1383214:             var _closure0_slot41 = r0;
 1383215:             r0 = 50000;
 1383216:             var _closure0_slot42 = r0;
 1383217:             r0 = 104857600;
 1383218:             var _closure0_slot43 = r0;
 1383219:             r5 = ['Bluetooth.csv', 'WiFi.csv', 'Mqtt.csv'];
 1383220:             var _closure0_slot44 = r5;
 1383221:             r0 = 100;
 1383222:             var _closure0_slot45 = r0;
 1383223:             r5 = {'fontSize': 15, 'color': null, 'fontFamily': null, 'lineHeight': 20, 'marginVertical': 10};
 1383224:             r6 = r8.default;
 1383225:             r6 = r6.grey3;
 1383226:             r5[1] = r6;
 1383227:             r6 = r8.default;
 1383228:             r6 = r6.regularFont;
 1383229:             r5[2] = r6;
 1383230:             var _closure0_slot46 = r5;
 1383231:             r5 = {'width': '90%', 'alignItems': 'center'};
 1383232:             var _closure0_slot49 = r5;
 1383233:             r0 = 350;
 1383234:             var _closure0_slot50 = r0;
 1383235:             r2 = null;
 1383236:             var _closure0_slot56 = r2;
 1383237:             r6 = r7.memo;
 1383238:             r5 = function(a0) { // Original name: Plots, environment: r4
 1383239:                 _fun21015: for(var _fun21015_ip = 0; ; ) switch(_fun21015_ip) {
 1383240: case 0:
 1383241:                     r6 = a0;
 1383242:                     r15 = r6.data;
 1383243:                     r17 = r6.name;
 1383244:                     var _closure1_slot0 = r17;
 1383245:                     r9 = r6.accentColor;
~~~

### Anchor: reScanAndLoadWifiList
Occurrences: 1

First source locations: 1456966

#### Match 1: line 1456966 (near ?anon_2_getWiFiUpdates (line 1456887))

~~~text
 1456960: case 183:
 1456961:                             var _closure1_slot0 = r9;
 1456962:                             r8 = undefined;
 1456963:                             var _closure1_slot0 = r8;
 1456964:                             r7 = _closure0_slot5;
 1456965:                             r8 = r7.default;
 1456966:                             r7 = r8.reScanAndLoadWifiList;
 1456967:                             r7 = r7.bind(r8)();
 1456968:                             _closure1_slot1 = r5;
 1456969:                             r2 = r5;
 1456970:                             _closure1_slot2 = r5;
 1456971: case 233: // try_end3
 1456972:                             r5 = {'value': null, 'done': false};
 1456973:                             r5[0] = r7;
 1456974:                             return r5;
 1456975: case 245: // try_start_4
 1456976:                             r2 = r6;
 1456977:                             _closure1_slot2 = r6;
 1456978: case 252: // try_end4
 1456979:                             r5 = {'value': null, 'done': true};
 1456980:                             r5[0] = r0;
 1456981:                             return r5;
 1456982: case 264: // try_start_5
 1456983:                             r2 = r6;
 1456984:                             _closure1_slot2 = r6;
 1456985:                             throw r0;
 1456986: case 273: // try_end5 // catch_target0 // catch_target1 // catch_target2 // catch_target3 // catch_target4 // catch_target5
 1456987:                             CatchBlockStart(arg_register=5);
 1456988:                             r2 = r6;
 1456989:                             _closure1_slot2 = r6;
 1456990:                             throw r5;
 1456991: case 284:
 1456992:                             r5 = 1;
 1456993:                             if(!(r3 !== r5)) { _fun35947_ip = 319; continue _fun35947 }
 1456994: case 291:
 1456995:                             if(!(r3 !== r4)) { _fun35947_ip = 307; continue _fun35947 }
 1456996: case 295:
 1456997:                             r3 = {'value': undefined, 'done': true};
 1456998:                             return r3;
 1456999: case 307:
 1457000:                             r3 = {'value': null, 'done': true};
 1457001:                             r3[0] = r0;
 1457002:                             return r3;
 1457003: case 319:
 1457004:                             throw r0;
 1457005: case 321:
 1457006:                             r0 = 3;
 1457007:                             r2 = r0;
 1457008:                             _closure1_slot2 = r0;
 1457009:                             r10 = 'Generator functions may not be called on executing generators';
 1457010:                             r0 = throwTypeError(r11);
 1457011:                         }
 1457012:                     };
 1457013:                     return r1;
 1457014:                 };
 1457015:                 r1 = this;
 1457016:                 r1 = r3.bind(r0)(r2, r1, r4);
 1457017:                 return r1;
 1457018:             };
 1457019:             var _closure0_slot11 = r5;
 1457020:             r5 = async function() { // Original name: getBatteryTemperatureUpdates, environment: r2
 1457021:                 r0 = undefined;
 1457022:                 r1 = undefined;
 1457023:                 r1 = arguments;
 1457024:                 r4 = r1;
 1457025:                 r3 = makeAsyncIterator;
 1457026:                 r2 = function* () { // Original name: ?anon_0_getBatteryTemperatureUpdates, environment: r1
 1457027:                     r0 = 0;
 1457028:                     var _closure1_slot1 = r0;
 1457029:                     var _closure1_slot2 = r0;
 1457030:                     r1 = function* () { // Original name: ?anon_0_getBatteryTemperatureUpdates, environment: r1
 1457031:                         _fun35948: for(var _fun35948_ip = 0; ; ) switch(_fun35948_ip) {
 1457032: case 0:
 1457033:                             r0 = _closure1_slot2;
 1457034:                             r2 = r0;
 1457035:                             r4 = 2;
 1457036:                             if(!(r0 !== r4)) { _fun35948_ip = 314; continue _fun35948 }
 1457037: case 20:
 1457038:                             r0 = arguments[1];
 1457039:                             r3 = arguments[0];
 1457040:                             r5 = r2;
 1457041:                             r6 = 3;
 1457042:                             if(!(r5 !== r6)) { _fun35948_ip = 277; continue _fun35948 }
 1457043: case 39: // try_start_0
 1457044:                             r2 = r4;
 1457045:                             _closure1_slot2 = r4;
 1457046:                             r7 = _closure1_slot1;
 1457047:                             r5 = 0;
 1457048:                             if(!(r5 !== r7)) { _fun35948_ip = 171; continue _fun35948 }
 1457049: case 56:
 1457050:                             r5 = 1;
 1457051:                             if(!(r3 !== r5)) { _fun35948_ip = 162; continue _fun35948 }
 1457052: case 63:
 1457053:                             if(!(r3 !== r4)) { _fun35948_ip = 143; continue _fun35948 }
 1457054: case 67:
 1457055:                             r5 = _closure1_slot0;
 1457056:                             _env_r5_slot0 = r0;
 1457057:                             r7 = _env_r5_slot0;
 1457058:                             r5 = null;
 1457059:                             if(!(r7 != r5)) { _fun35948_ip = 128; continue _fun35948 }
 1457060: case 85:
 1457061:                             r5 = _closure1_slot0;
 1457062:                             r7 = {'temperature': null};
 1457063:                             r5 = _env_r5_slot0;
 1457064:                             r5 = r5.temperature;
 1457065:                             r7[0] = r5;
 1457066:                             r2 = r6;
~~~

### Anchor: getScanResults
Occurrences: 0

No literal occurrence found.

### Anchor: startScan
Occurrences: 9

First source locations: 650273, 651861, 651867, 651886, 651903, 1440036, 1449526, 1449701, 1527590

#### Match 1: line 650273 (near get (line 650268))

~~~text
  650267:             r12 = {'enumerable': true, 'get': null};
  650268:             r9 = function() { // Original name: get, environment: r6
  650269:                 r0 = _closure0_slot27;
  650270:                 return r0;
  650271:             };
  650272:             r12[1] = r9;
  650273:             r9 = 'startScan';
  650274:             r9 = r13.bind(r14)(r8, r9, r12);
  650275:             r14 = r5.Object;
  650276:             r13 = r14.defineProperty;
  650277:             r12 = {'enumerable': true, 'get': null};
  650278:             r9 = function() { // Original name: get, environment: r6
  650279:                 r0 = _closure0_slot31;
  650280:                 return r0;
  650281:             };
  650282:             r12[1] = r9;
  650283:             r9 = 'isBluetoothSensorScanning';
  650284:             r9 = r13.bind(r14)(r8, r9, r12);
  650285:             r14 = r5.Object;
  650286:             r13 = r14.defineProperty;
  650287:             r12 = {'enumerable': true, 'get': null};
  650288:             r9 = function() { // Original name: get, environment: r6
  650289:                 r0 = _closure0_slot32;
  650290:                 return r0;
  650291:             };
  650292:             r12[1] = r9;
  650293:             r9 = 'stopScan';
  650294:             r9 = r13.bind(r14)(r8, r9, r12);
  650295:             r9 = function(a0) { // Original name: getBluetoothSensorStatus, environment: r6
  650296:                 _fun15031: for(var _fun15031_ip = 0; ; ) switch(_fun15031_ip) {
  650297: case 0:
  650298:                     r7 = a0;
  650299:                     if(r7) { _fun15031_ip = 12; continue _fun15031 }
~~~

#### Match 2: line 651861 (near startScan (line 651861))

~~~text
  651855:                 r2 = {};
  651856:                 _closure0_slot18 = r2;
  651857:                 r0 = undefined;
  651858:                 return r0;
  651859:             };
  651860:             var _closure0_slot25 = r7;
  651861:             r7 = async function(a0, a1, a2, a3, a4, a5) { // Original name: startScan, environment: r6
  651862:                 r0 = undefined;
  651863:                 r1 = undefined;
  651864:                 r1 = arguments;
  651865:                 r4 = r1;
  651866:                 r3 = makeAsyncIterator;
  651867:                 r2 = function* (a0, a1, a2, a3, a4, a5) { // Original name: ?anon_0_startScan, environment: r1
  651868:                     r2 = a0;
  651869:                     var _closure1_slot0 = r2;
  651870:                     r2 = a1;
  651871:                     var _closure1_slot1 = r2;
  651872:                     r2 = a2;
  651873:                     var _closure1_slot2 = r2;
  651874:                     r2 = a3;
  651875:                     var _closure1_slot3 = r2;
  651876:                     r2 = a4;
  651877:                     var _closure1_slot4 = r2;
  651878:                     r2 = a5;
  651879:                     var _closure1_slot5 = r2;
  651880:                     r2 = arguments[6];
  651881:                     var _closure1_slot6 = r2;
  651882:                     r0 = 0;
  651883:                     var _closure1_slot11 = r0;
  651884:                     var _closure1_slot12 = r0;
  651885:                     var _closure1_slot10 = r0;
  651886:                     r1 = function* (a0, a1, a2, a3, a4, a5) { // Original name: ?anon_0_startScan, environment: r1
  651887:                         _fun32767: for(var _fun32767_ip = 0; ; ) switch(_fun32767_ip) {
~~~

#### Match 3: line 651867 (near ?anon_0_startScan (line 651867))

~~~text
  651861:             r7 = async function(a0, a1, a2, a3, a4, a5) { // Original name: startScan, environment: r6
  651862:                 r0 = undefined;
  651863:                 r1 = undefined;
  651864:                 r1 = arguments;
  651865:                 r4 = r1;
  651866:                 r3 = makeAsyncIterator;
  651867:                 r2 = function* (a0, a1, a2, a3, a4, a5) { // Original name: ?anon_0_startScan, environment: r1
  651868:                     r2 = a0;
  651869:                     var _closure1_slot0 = r2;
  651870:                     r2 = a1;
  651871:                     var _closure1_slot1 = r2;
  651872:                     r2 = a2;
  651873:                     var _closure1_slot2 = r2;
  651874:                     r2 = a3;
  651875:                     var _closure1_slot3 = r2;
  651876:                     r2 = a4;
  651877:                     var _closure1_slot4 = r2;
  651878:                     r2 = a5;
  651879:                     var _closure1_slot5 = r2;
  651880:                     r2 = arguments[6];
  651881:                     var _closure1_slot6 = r2;
  651882:                     r0 = 0;
  651883:                     var _closure1_slot11 = r0;
  651884:                     var _closure1_slot12 = r0;
  651885:                     var _closure1_slot10 = r0;
  651886:                     r1 = function* (a0, a1, a2, a3, a4, a5) { // Original name: ?anon_0_startScan, environment: r1
  651887:                         _fun32767: for(var _fun32767_ip = 0; ; ) switch(_fun32767_ip) {
  651888: case 0:
  651889:                             r0 = _closure1_slot12;
  651890:                             r2 = r0;
  651891:                             r4 = 2;
  651892:                             if(!(r0 !== r4)) { _fun32767_ip = 773; continue _fun32767 }
  651893: case 20:
~~~

#### Match 4: line 651886 (near ?anon_0_startScan (line 651886))

~~~text
  651880:                     r2 = arguments[6];
  651881:                     var _closure1_slot6 = r2;
  651882:                     r0 = 0;
  651883:                     var _closure1_slot11 = r0;
  651884:                     var _closure1_slot12 = r0;
  651885:                     var _closure1_slot10 = r0;
  651886:                     r1 = function* (a0, a1, a2, a3, a4, a5) { // Original name: ?anon_0_startScan, environment: r1
  651887:                         _fun32767: for(var _fun32767_ip = 0; ; ) switch(_fun32767_ip) {
  651888: case 0:
  651889:                             r0 = _closure1_slot12;
  651890:                             r2 = r0;
  651891:                             r4 = 2;
  651892:                             if(!(r0 !== r4)) { _fun32767_ip = 773; continue _fun32767 }
  651893: case 20:
  651894:                             r0 = a1;
  651895:                             r3 = a0;
  651896:                             r18 = r2;
  651897:                             r7 = 3;
  651898:                             r17 = 0;
  651899:                             r16 = undefined;
  651900:                             r5 = 1;
  651901:                             r15 = false;
  651902:                             r13 = global;
  651903:                             r12 = '[startScan] ble error thrown';
  651904:                             r11 = null;
  651905:                             r10 = true;
  651906:                             r9 = 4;
  651907:                             r8 = 100;
  651908:                             if(!(r18 !== r7)) { _fun32767_ip = 739; continue _fun32767 }
  651909: case 67: // try_start_0
  651910:                             r2 = r4;
  651911:                             _closure1_slot12 = r4;
  651912:                             r18 = _closure1_slot11;
~~~

#### Match 5: line 651903 (near ?anon_0_startScan (line 651886))

~~~text
  651897:                             r7 = 3;
  651898:                             r17 = 0;
  651899:                             r16 = undefined;
  651900:                             r5 = 1;
  651901:                             r15 = false;
  651902:                             r13 = global;
  651903:                             r12 = '[startScan] ble error thrown';
  651904:                             r11 = null;
  651905:                             r10 = true;
  651906:                             r9 = 4;
  651907:                             r8 = 100;
  651908:                             if(!(r18 !== r7)) { _fun32767_ip = 739; continue _fun32767 }
  651909: case 67: // try_start_0
  651910:                             r2 = r4;
  651911:                             _closure1_slot12 = r4;
  651912:                             r18 = _closure1_slot11;
  651913:                             if(!(r17 !== r18)) { _fun32767_ip = 597; continue _fun32767 }
  651914: case 85:
  651915:                             if(!(r5 !== r18)) { _fun32767_ip = 522; continue _fun32767 }
  651916: case 92:
  651917:                             if(!(r4 !== r18)) { _fun32767_ip = 442; continue _fun32767 }
  651918: case 99:
  651919:                             if(!(r7 !== r18)) { _fun32767_ip = 146; continue _fun32767 }
  651920: case 103:
  651921:                             if(!(r3 !== r5)) { _fun32767_ip = 137; continue _fun32767 }
  651922: case 107:
  651923:                             if(!(r3 === r4)) { _fun32767_ip = 404; continue _fun32767 }
  651924: case 114:
  651925:                             _closure1_slot10 = r17;
  651926:                             r2 = r7;
  651927:                             _closure1_slot12 = r7;
  651928: case 125: // try_end0
  651929:                             r18 = {'value': null, 'done': true};
~~~

### Anchor: BSSID
Occurrences: 16

First source locations: 565388, 565661, 565940, 566217, 566494, 566769, 567046, 567323, 567602, 567879, 568158, 568435, 568712, 1457579, 1457638, 1469811

#### Match 1: line 565388 (near get (line 565066))

~~~text
  565382:         r3 = {'subtitle': 'Battery Temperature', 'description': 'Measures the battery temperature of the device.', 'frequency': 'Samples at 1Hz, not configurable.', 'units': 'Reports in celsius.'};
  565383:         r1[29] = r3;
  565384:         r3 = {'subtitle': 'Screen Brightness', 'description': "Measures the brightness of the device's screen. This is useful for determining if the screen is on or off. If auto-brightness is enabled, on supported devices, these values can also act as a proxy for the ambient brightness.", 'frequency': 'Samples at 1Hz, not configurable.', 'units': 'Reports in fraction, e.g. 0.5 is 50%.'};
  565385:         r1[30] = r3;
  565386:         r3 = {'subtitle': 'Type & Quality', 'description': "Reports information about the type of network connection and its quality. This includes the type of network (e.g. WiFi, cellular) and more. This could also be used as a proxy for the device's location, especially if the GPS sensor is not available.", 'frequency': 'Samples at 2Hz, not configurable.', 'units': 'Type can be one of none, unknown, cellular, wifi, bluetooth, ethernet, wimax, vpn or other. Strength is a number between 0 and 100. IP address is the external IP address. Can be IPv4 or IPv6. Frequency is the network frequency. For example, 2.4GHz will return 2457. Cellular generation can be one of 2g, 3g, 4g, 5g or null.'};
  565387:         r1[31] = r3;
  565388:         r3 = {'subtitle': 'Nearby Networks', 'description': 'Reports information about nearby WiFi networks. This includes the SSID & frequency.', 'frequency': 'Scans WiFi networks every 40 seconds.', 'units': 'SSID is the name of the WiFi network. BSSID is the MAC address. Frequency is the network frequency. For example, 2.4GHz will return 2457. Capabilities is a list of capabilities of the network. Level is the signal strength in dBm.'};
  565389:         r1[32] = r3;
  565390:         r3 = {'subtitle': 'Walk, Run, Drive', 'description': 'Tracks motion activity such as walking, running, cycling or driving since the start of the recording session. This is estimated by the operating system, not by Sensor Logger.', 'frequency': 'Event driven, meaning that new data is only recorded when there is a change in activity. Not configurable.', 'units': 'Activity type can be one of walking, running, cycling, automotive, stationary, tilting or unknown. Confidence can be one of low, medium, high or unknown.'};
  565391:         r1[33] = r3;
  565392:         r2[30] = r1;
  565393:         r1 = {'error': 'Error', 'invalidConfiguration': 'Invalid configuration: it has no sensor settings (sensorState).', 'sensorsUnavailable': 'Sensors Unavailable', 'sensorsUnavailableMessage': 'The following sensors are unavailable and were not set: %{sensors}.', 'incompleteRestoration': 'Incomplete Restoration', 'incompleteRestorationMessage': 'Some settings were not restored because the configuration contains features that are only available in the pro version. Please consider upgrading to the pro version to restore the full configuration.', 'feedback': 'Feedback', 'feedbackMessage': "We noticed that you have unsubscribed from Sensor Logger. We'd love to hear your feedback on how we can improve Sensor Logger. Would you like to provide feedback?", 'noThanks': 'No Thanks', 'provideFeedback': 'Provide Feedback', 'notificationPermissions': 'Notification Permissions Required', 'notificationPermissionsMessage': 'Notifications have been disabled, to re-enable they must be allowed in Settings.'};
  565394:         r2[31] = r1;
  565395:         r1 = {'annotationTitle': 'Annotation', 'notRecording': 'No active recording. Start a recording before annotating.', 'annotationBanner': 'Annotation Added: %{text}', 'featureEnabledTitle': 'Feature Enabled', 'featureEnabledMessage': "The '%{flag}' feature has been enabled.", 'unknownFlagTitle': 'Unknown Feature Flag', 'unknownFlagMessage': "The feature flag '%{flag}' is not supported by this version of Sensor Logger."};
  565396:         r2[32] = r1;
  565397:         r1 = {'notVerifiedYet': 'Not Verified Yet', 'notVerifiedYetMessage': 'Your email has not been verified yet. Click the link in your inbox first, then try again.', 'upgradeStorage': 'Upgrade Storage', 'cloudStorage': 'Cloud Storage', 'bannerDescription': 'A companion cloud service to Sensor Logger to host Studies, Stories & Backups.', 'cloudStorageDescription': 'Securely host your Studies (i.e. recordings your participants upload), Stories, Backups & Streams (i.e. recordings you upload yourself).', 'backups': 'Backups', 'enableBackups': 'Enable Backups', 'enableBackupsDescription': 'Automatically backup your recordings and download them later on the web or another device. You can also re-import previously backed up recordings onto this device.', 'storageFull': 'Storage Full', 'storageFullMessage': 'You have reached your cloud storage limit. Please upgrade your storage subscription to enable backups.', 'emailNotVerified': 'Email Not Verified', 'emailNotVerifiedMessage': 'Please verify your email address before enabling backups. You will use this email to access your backups from other devices.', 'checkingEmail': 'Checking email verification status...', 'verificationSent': 'Verification code sent to %{email}. Check your inbox and enter the 6-digit code below to verify.', 'checkVerification': 'Verify Code', 'changeEmail': 'Change Email', 'emailForBackups': 'Email For Backups', 'enterEmail': 'Enter your email', 'sendVerification': 'Send Verification Code', 'verificationCode': 'Verification Code', 'enterVerificationCode': 'Enter 6-digit code', 'invalidCode': 'Invalid Code', 'invalidCodeMessage': 'Please enter a valid 6-digit verification code.', 'freshInstallInfo': 'If you have already purchased Sensor Logger and this is a fresh install, you may need to restore your purchases to see your previous backups.', 'manageBackups': 'Manage Backups', 'useMobileData': 'Use Mobile Data', 'useMobileDataDescription': 'Allow backups to use mobile data when Wi-Fi is not available.', 'missingEmail': 'Missing Email', 'missingEmailMessage': 'Please enter a backup email address first.', 'accessBackupsOnWeb': 'Access your recordings anywhere by visiting sensorlogger.app/account with your email.', 'connectedTo': 'Connected to %{email}', 'accessStreamsOnWeb': "Manage each Stream from its recording's details, or see all your Streams by visiting sensorlogger.app/account with your email.", 'viewStreamsOnline': 'View All Streams Online', 'accessBackupsOnWebFull': 'Access your recordings anywhere online, via API or agent, by visiting sensorlogger.app/account with your email.'};
  565398:         r2[33] = r1;
  565399:         r1 = {'downloadIncomplete': 'Download incomplete. Please check your connection and try again.', 'fetchFailedTitle': 'Couldn’t Load Backups', 'fetchFailedSubtitle': 'Check your connection and tap refresh to try again.', 'keepAppOpen': 'Keep Sensor Logger open to finish backing up.', 'wifiOnlyNote': 'Backups only upload over Wi-Fi.', 'waitingForWifi': "You're on mobile data, so backups are paused. They'll resume automatically on Wi-Fi.", 'waitingForConnection': "No internet connection. Backups will resume automatically once you're back online.", 'storageFull': 'Not enough cloud storage. Backups are paused until you free up space or upgrade.', 'sortOptions': null, 'downloadFailed': 'Download Failed', 'invalidLocalPath': 'Invalid backup local path.', 'genericDownloadError': 'An error occurred while downloading the recording.', 'deleteBackup': 'Delete Backup', 'deleteBackupConfirmation': 'Are you sure you want to permanently delete "%{name}" from the cloud? This action cannot be undone.', 'fromThisDevice': 'From This Device', 'fromAnotherDevice': 'From Another Device', 'pendingUpload': 'Pending Upload', 'quotaExceeded': 'Storage Quota Exceeded', 'uploadingStatus': 'Uploading...', 'syncingMetadata': 'Syncing Metadata', 'backedUp': 'Backed Up', 'activityQueue': 'Activity Queue', 'activityQueueWithCount': 'Activity Queue (%{count})', 'loadingBackups': 'Loading Backups', 'fetchingBackups': 'Fetching your backups...', 'noBackupsFound': 'No Backups Found', 'noBackupsFoundSubtitle': 'Your backups will appear here once uploaded.', 'backupsDisabled': 'Backups Disabled', 'backupsDisabledSubtitle': 'Enable backups in the Cloud tab to see your pending upload queue and automatically sync recordings.', 'everythingBackedUp': 'Everything Backed Up', 'everythingBackedUpSubtitle': 'All your local recordings have been successfully uploaded and synced.'};
  565400:         r3 = {'largest': 'Largest', 'smallest': 'Smallest', 'thisDeviceFirst': 'This Device First', 'otherDevicesFirst': 'Other Devices First'};
  565401:         r1[8] = r3;
  565402:         r2[34] = r1;
  565403:         r1 = {'title': 'Health Check', 'locationTitle': 'Background Location', 'locationStatusAlways': 'Granted', 'locationStatusWarning': 'Restricted', 'locationDescription': "Location access must be set to 'Always Allow' for the app to record data while in the background.", 'storageTitle': 'Storage', 'storageStatusOk': 'Sufficient', 'storageStatusWarning': 'Low', 'storageDescription': 'Ensures there is enough space on your device (>2GB free) for long recording sessions.', 'batteryOptTitle': 'Battery Optimization', 'batteryOptStatusOk': 'Unrestricted', 'batteryOptStatusWarning': 'Optimized', 'batteryOptDescription': "Setting Battery Optimizations to 'Unrestricted' prevents the system from stopping recordings prematurely in the background.", 'batteryTitle': 'Battery Level', 'batteryStatusOk': 'Healthy', 'batteryStatusWarning': 'Low', 'batteryStatusCharging': 'Charging', 'batteryDescription': 'Ensure your battery level is high or plug in your device to ensure continuous operation.', 'keepAwakeTitle': 'Keep Screen Awake', 'keepAwakeDescription': 'Certain sensors (like Bluetooth and Camera) require the screen to remain active to log data continuously.', 'keepAwakeStatusEnabled': 'Enabled', 'keepAwakeStatusDisabled': 'Disabled (Required)', 'keepAwakeStatusNotRequired': 'Disabled (Not Required)', 'lowPowerTitle': 'Low Power Mode', 'lowPowerDescription': 'Low Power Mode restricts background processes and sensor logging. Turn it off in system settings for best results.', 'lowPowerStatusOn': 'Enabled', 'lowPowerStatusOff': 'Disabled', 'fixButton': 'Fix', 'grantButton': 'Grant', 'enableButton': 'Enable', 'openSettingsButton': 'Open Settings', 'checking': 'Checking...', 'unknown': 'Unknown', 'freeSpace': '{{size}} free'};
  565404:         r2[35] = r1;
  565405:         r1 = {'intro': 'Skills teach AI coding agents how to get and read your Sensor Logger data, run Studies and write Bluetooth decoders.', 'claudeCode': 'In Claude Code, run both commands in this order.', 'otherAgents': 'For Codex, Grok and other agents, run this command in a terminal on your computer.'};
  565406:         r2[36] = r1;
  565407:         r1 = {'intro': 'Browse and download your recordings from a computer on the same network. Data goes straight from this phone to your computer.', 'start': 'Start Local Server', 'stop': 'Stop Server', 'port': 'Port', 'portPromptMessage': 'Enter a port between %{min} and %{max}.', 'invalidPortTitle': 'Invalid Port', 'stats': '%{requests} Requests · %{sent} Sent · %{connections} Connected', 'noWifi': 'Connect this phone to Wi-Fi, or turn on its hotspot and connect your computer to it.', 'address_wifi': 'Wi-Fi', 'address_hotspot': 'Hotspot', 'address_usb': 'USB', 'address_ethernet': 'Ethernet', 'startError': 'Could not start the server.', 'stoppedInBackground': 'The server stopped when the app went to the background.', 'ipChanged': "This phone's network address changed. Restart the server for a new link.", 'goodToKnow': 'Good to Know', 'tipSameNetwork': 'Your computer must be on the same network as this phone.', 'tipPrivateLink': 'The link contains a private code. It changes every time you start the server.', 'tipForeground': 'Keep this screen open while transferring. The screen stays awake automatically.', 'tipIsolation': "Some guest and office networks stop devices talking to each other. Use this phone's hotspot instead.", 'starting': 'Starting…'};
  565408:         r2[37] = r1;
  565409:         r1 = {'stop': 'Stop', 'staleTitle': 'Recording May Have Stopped', 'staleSubtitle': 'Open Sensor Logger to check', 'timeLimitTitle': '8-Hour Limit Reached', 'timeLimitSubtitle': 'Open Sensor Logger to confirm recording status'};
  565410:         r2[38] = r1;
  565411:         r1 = {'title': 'Stream', 'starting': 'Starting Stream...', 'reconnecting': 'Stream Reconnecting...', 'streaming': 'Streaming', 'stopped': 'Streaming Stopped', 'tapToManage': 'Tap to view, share or manage the Stream.', 'stillSaving': '%{message} Your recording is still being saved on this device.', 'manageTitle': 'Manage Stream', 'loadFailed': "Couldn't Load Stream", 'missionControlInfo': 'Monitor and visualise the live Stream in Mission Control, in any browser, while the recording is active. Anyone with the link can view and access the data. Reset to revoke the previous link.', 'openMissionControl': 'Open Mission Control', 'resetLink': 'Reset Link', 'resetLinkMessage': "Anyone using the current link, including people you've shared it with, will lose access. You can then share the new link.", 'reset': 'Reset', 'deleteStream': 'Delete Stream', 'deleteMessage': 'This permanently deletes the Stream and its files from Sensor Logger Cloud, and frees up that storage. The recording on this device is not affected.', 'deleteAfterEnd': 'You can delete this Stream once the recording has ended.', 'storageFull': "Stopped: storage full. Your cloud storage filled up, so this Stream stopped and its last file wasn't saved to the cloud. The full recording is still on this device. Tap to manage storage.", 'quota': 'Your cloud storage is full, so streaming has stopped. Free up space by deleting backups or Streams, or upgrade your subscription.', 'quotaAtStart': "Your cloud storage is full, so this recording isn't being streamed. Free up space by deleting backups or Streams, or upgrade your subscription.", 'studyQuota': "This Study's cloud storage is full, so streaming has stopped. The investigator can free up space.", 'studyStorageFull': "Stopped: storage full. This Study's cloud storage filled up, so this Stream stopped and its last file wasn't saved to the cloud. The full recording is still on this device. The investigator can free up space.", 'tapToManageStorage': 'Tap to manage storage.', 'storageAlmostFull': 'Storage Almost Full', 'storageAlmostFullMessage': 'Your cloud storage is %{percent}% full. If it fills up, streaming stops but your recording continues. Free up space by deleting backups or Streams, or upgrade your subscription.', 'bufferFull': "Can't reach the Stream server and this device's buffer is full, so the oldest data is being dropped from the Stream. Your recording is unaffected.", 'networkBlocked': 'This network is blocking the Stream (for example a Wi-Fi login page or firewall). Data is buffered on this device and will be sent when it can.', 'cantReach': "Can't reach the Stream server. Data is buffered on this device and will be sent when the connection returns.", 'rejected': 'The Stream server rejected the data (%{status}).', 'unavailable': "Streaming isn't available right now.", 'couldNotStart': 'Streaming could not be started.', 'cantReachServers': "Can't reach Sensor Logger's servers.", 'stillTrying': '%{reason} Still trying; data is buffered on this device meanwhile.', 'enabled': 'Stream Enabled', 'requestFailed': "Couldn't reach Sensor Logger. Check your connection and try again.", 'linkFailed': 'Could not get the link for this Stream.', 'resetFailed': 'Could not reset the link for this Stream.', 'deleteFailed': 'Could not delete this Stream.'};
  565412:         r2[39] = r1;
  565413:         r1 = {'title': 'Select Emoji', 'categories': null};
  565414:         r3 = {'sensors': 'Sensors, Activities & Motion', 'smileys': 'Smileys & Emotion', 'people': 'People & Body', 'animals': 'Animals & Nature', 'food': 'Food & Drink', 'travel': 'Travel & Places', 'activities': 'Activities', 'objects': 'Objects', 'symbols': 'Symbols', 'flags': 'Flags'};
~~~

#### Match 2: line 565661 (near get (line 565066))

~~~text
  565655:         r3 = {'subtitle': 'Temperatura de la batería', 'description': 'Mide la temperatura de la batería del dispositivo.', 'frequency': 'Muestras a 1Hz, no configurable.', 'units': 'Reportado en grados Celsius.'};
  565656:         r1[28] = r3;
  565657:         r3 = {'subtitle': 'Brillo de pantalla', 'description': 'Mide el brillo de la pantalla del dispositivo. Esto es útil para determinar si la pantalla está encendida o apagada. Si el brillo automático está habilitado, en dispositivos compatibles, estos valores también pueden actuar como un proxy para el brillo ambiental.', 'frequency': 'Muestras a 1Hz, no configurable.', 'units': 'Se reporta en fracción, por ejemplo, 0.5 es 50%.'};
  565658:         r1[29] = r3;
  565659:         r3 = {'subtitle': 'Tipo y calidad de red', 'description': 'Reporta información sobre el tipo de conexión de red y su calidad. Esto incluye el tipo de red (por ejemplo, WiFi, celular) y más. Esto también podría usarse como un proxy para la ubicación del dispositivo, especialmente si el sensor GPS no está disponible.', 'frequency': 'Muestras a 2Hz, no configurable.', 'units': 'El tipo puede ser uno de none, unknown, cellular, wifi, bluetooth, ethernet, wimax, vpn u other. La fuerza es un número entre 0 y 100. La dirección IP es la dirección IP externa. Puede ser IPv4 o IPv6. La frecuencia es la frecuencia de red. Por ejemplo, 2.4GHz devolverá 2457. La generación celular puede ser una de 2g, 3g, 4g, 5g o null.'};
  565660:         r1[30] = r3;
  565661:         r3 = {'subtitle': 'Redes cercanas', 'description': 'Reporta información sobre redes WiFi cercanas. Esto incluye el SSID y la frecuencia.', 'frequency': 'Escanea redes WiFi cada 40 segundos.', 'units': 'SSID es el nombre de la red WiFi. BSSID es la dirección MAC. La frecuencia es la frecuencia de red. Por ejemplo, 2.4GHz devolverá 2457. Las capacidades son una lista de capacidades de la red. El nivel es la intensidad de la señal en dBm.'};
  565662:         r1[31] = r3;
  565663:         r3 = {'subtitle': 'Caminar, Correr, Conducir', 'description': 'Rastrea la actividad de movimiento como caminar, correr, andar en bicicleta o conducir desde el inicio de la sesión de grabación. Esto es estimado por el sistema operativo, no por Sensor Logger.', 'frequency': 'Impulsado por eventos, lo que significa que solo se registran nuevos datos cuando hay un cambio en la actividad. No configurable.', 'units': 'El tipo de actividad puede ser uno de walking, running, cycling, automotive, stationary, tilting o unknown. La confianza puede ser una de low, medium, high o unknown.'};
  565664:         r1[32] = r3;
  565665:         r3 = {'subtitle': 'Todos los dispositivos cercanos', 'description': 'Bluetooth es un estándar de tecnología inalámbrica utilizado para intercambiar datos entre dispositivos fijos y móviles a cortas distancias.', 'frequency': 'Depende del dispositivo Bluetooth, generalmente tan frecuente como el dispositivo se anuncia.', 'units': 'El Indicador de Intensidad de Señal Recibida (RSSI) se mide en dBm. Un valor negativo mayor indica una señal más débil. Los datos del fabricante se registran en bruto para maximizar la compatibilidad. Debes decodificarlos tú mismo.', 'warning': 'Los datos de Bluetooth solo se graban cuando la aplicación está abierta y la pantalla encendida. Alguna información solo está disponible de dispositivos Bluetooth emparejados con tu teléfono. Todas las comas en los nombres se reemplazan con guiones; en las exportaciones CSV, las listas separadas por comas se delimitan con barras verticales.', 'configuration': 'Configuración de Bluetooth', 'deviceDescription': '%{name} es un dispositivo Bluetooth cercano. Este dispositivo %{connectableStatus}. El ID completo del dispositivo es %{id}.', 'thisDevice': 'Este', 'connectable': 'es conectable', 'notConnectable': 'no es conectable', 'deviceWarning': 'Los datos de Bluetooth solo se graban cuando la aplicación está abierta y la pantalla encendida. Es posible que debas emparejar este dispositivo en la configuración de tu teléfono para ver más información, como su nombre. Todas las comas en los nombres se reemplazan con guiones; en las exportaciones CSV, las listas separadas por comas se delimitan con barras verticales.', 'statusActive': 'Activo', 'statusIdle': 'Inactivo', 'statusOffline': 'Sin conexión', 'missingPermissions': 'Permisos faltantes', 'bluetoothPermissionMessage': 'Necesitas otorgar permisos de Bluetooth en la configuración para usar esta función.'};
  565666:         r1[33] = r3;
  565667:         r2[29] = r1;
  565668:         r1 = {'error': 'Error', 'invalidConfiguration': 'Configuración no válida: no contiene ajustes de sensores (sensorState).', 'sensorsUnavailable': 'Sensores no disponibles', 'sensorsUnavailableMessage': 'Los siguientes sensores no están disponibles y no se configuraron: %{sensors}.', 'incompleteRestoration': 'Restauración incompleta', 'incompleteRestorationMessage': 'Algunos ajustes no se restauraron porque la configuración contiene características que solo están disponibles en la versión pro. Considera actualizar a la versión pro para restaurar la configuración completa.', 'feedback': 'Comentarios', 'feedbackMessage': 'Hemos notado que te has dado de baja de Sensor Logger. Nos encantaría escuchar tus comentarios sobre cómo podemos mejorar Sensor Logger. ¿Te gustaría proporcionar comentarios?', 'noThanks': 'No gracias', 'provideFeedback': 'Proporcionar comentarios', 'notificationPermissions': 'Se requiere permiso de notificaciones', 'notificationPermissionsMessage': 'Las notificaciones están desactivadas. Para volver a activarlas, permítelas en Ajustes.'};
  565669:         r2[30] = r1;
  565670:         r1 = {'annotationHint': 'Para agregar anotaciones durante una sesión de grabación, toca el icono de lápiz en la pantalla del Logger. Mantén presionado para controlar la duración.', 'loadingData': 'Cargando %{progress}%', 'samplingThinned': 'Mostrando todos los datos. Muestreo 1:%{stride}.', 'samplingCutOff': 'Mostrando el primer %{percent}% de los datos.', 'samplingCutOffThinned': 'Mostrando el primer %{percent}% de los datos. Muestreo 1:%{stride}.', 'samplingInfoTitle': 'Datos muestreados', 'samplingInfo': 'Para que los gráficos sean rápidos, el gráfico muestra 1 de cada %{stride} muestras. Exporta la grabación para obtener todas las muestras.', 'samplingLoadAll': 'Toca para cargar todo.', 'samplingMetricsFootnote': 'Estas métricas se calculan a partir de las muestras mostradas.', 'exportPlot': 'Exportar gráfico', 'secondsElapsed': 'Segundos transcurridos', 'buildDashboard': 'Crear historia', 'stopPlaying': 'Detener reproducción', 'startPlaying': 'Iniciar reproducción', 'noImages': 'Sin imágenes', 'noImagesSubtitle': 'No se grabaron imágenes durante esta sesión. Para capturar una imagen, el visor de la cámara debe ser visible en la pantalla y la pantalla del teléfono debe estar encendida.', 'tapToExpand': 'Toca las imágenes para ampliar', 'showingFiles': 'Mostrando %{count} archivos', 'imageN': 'Imagen %{n}', 'noData': 'Sin datos', 'noMqttData': 'No se grabaron mensajes MQTT durante esta sesión, esto podría deberse a que no se enviaron mensajes o a un fallo en la conexión con el broker.', 'noSensorData': 'Este sensor no reportó datos. Esto podría deberse a la falta de permisos del sensor o a una frecuencia de muestreo baja.', 'noSensorDataExtended': 'Este sensor no reportó datos. Esto podría deberse a la falta de permisos, una frecuencia de muestreo baja o un sensor no compatible en este dispositivo.', 'noAnnotation': 'Sin anotaciones', 'nothingTriggered': 'Sin reglas activadas o registro desactivado', 'nothingTriggeredSubtitle': 'No se activaron reglas durante esta sesión de grabación. Las reglas se evalúan en cada nuevo punto de datos, y al menos una vez por minuto. También es posible que hayas desactivado el registro de reglas -- Consulta la configuración avanzada en el Motor de Reglas.', 'showingUpTo100': 'Mostrando hasta 100 elementos, exporta para ver todos.', 'copied': 'Copiado', 'noPlottableData': 'Sin datos graficables', 'noPlottableDataSubtitle': 'Estos datos Bluetooth no contienen campos graficables.', 'selectData': 'Seleccionar datos', 'displayInDegrees': 'Mostrar en grados', 'proportionalScale': 'Escala proporcional', 'location': 'Ubicación', 'noLocation': 'No se grabaron datos de ubicación durante esta sesión.', 'neverOnRoute': 'Nunca en la ruta', 'neverOnRouteSubtitle': 'Ninguna posición de esta grabación estuvo dentro de la distancia máxima a la ruta.', 'loadingMap': 'Cargando mapa, se requiere conexión a internet.', 'reverseGeocoding': 'Geocodificación inversa', 'reverseGeocodingNotReady': 'Aún no está listo, se requiere conexión a internet.', 'reverseGeocodingFootnote': 'La geocodificación inversa se basa en las primeras coordenadas de la grabación.', 'noComment': 'Sin comentarios', 'maxRate': 'Tasa máxima', 'rulesHint': 'Cada vez que se activa una regla, se registra aquí. Las reglas se evalúan en cada nuevo punto de datos, y al menos una vez por minuto.', 'bluetoothSensorsFootnote': '%{count} sensores Bluetooth. Si un sensor activado no aparece aquí, es posible que no haya emitido durante la sesión de grabación.', 'mapStandard': 'Estándar', 'mapHybrid': 'Híbrido', 'mapSatellite': 'Satélite', 'mapTerrain': 'Terreno', 'mapMuted': 'Suave', 'speed': 'Veloc.', 'altitude': 'Altitud', 'map': 'Mapa', 'coords': 'Coord.', 'address': 'Dirección', 'linearReferencing': 'Ref. lineal', 'route': 'Ruta', 'wkbrewEncoding': 'Creando enlace', 'wkbrewEncodingNotReady': 'Codificando la ruta, puede tardar un momento.', 'wkbrewExplanation': 'WKBrew es una herramienta gratuita para ver, compartir y convertir geometría. El enlace de abajo codifica la ruta GPS de esta grabación completamente dentro de la URL, sin almacenar nada en ningún otro lugar. Ábrelo en cualquier navegador para ver la ruta o convertirla a GeoJSON, WKT y más.', 'wkbrewCopyLink': 'Copiar enlace', 'wkbrewOpen': 'Abrir', 'wkbrewSimplified': 'Para ajustarse al límite de longitud de URL de WKBrew, el enlace codifica una ruta simplificada de %{used} de %{total} puntos grabados.', 'wkbrewSampledFootnote': 'El enlace codifica la ruta muestreada y no todos los puntos grabados.', 'summary': 'Resumen', 'variableFormatTitle': 'Datos de Formato Variable', 'variableFormatSubtitle': 'Este sensor reporta campos variables que no se pueden graficar. Por favor, exporte como JSON para ver los datos.'};
  565671:         r2[31] = r1;
  565672:         r1 = {'annotationTitle': 'Anotación', 'notRecording': 'No hay registro activo. Inicia un registro antes de anotar.', 'annotationBanner': 'Anotación añadida: %{text}', 'featureEnabledTitle': 'Función activada', 'featureEnabledMessage': "La función '%{flag}' ha sido activada.", 'unknownFlagTitle': 'Función desconocida', 'unknownFlagMessage': "La función '%{flag}' no es compatible con esta versión de Sensor Logger."};
  565673:         r2[32] = r1;
  565674:         r1 = {'notVerifiedYet': 'Aún sin verificar', 'notVerifiedYetMessage': 'Tu correo aún no está verificado. Primero haz clic en el enlace de tu bandeja de entrada y vuelve a intentarlo.', 'upgradeStorage': 'Mejorar almacenamiento', 'cloudStorage': 'Almacenamiento en la nube', 'bannerDescription': 'Un servicio en la nube complementario para Sensor Logger para alojar Studies, Stories y Respaldos.', 'cloudStorageDescription': 'Aloja de forma segura tus Studies (es decir, grabaciones que suben tus participantes), Stories, Respaldos y Streams (es decir, grabaciones que subes tú mismo).', 'backups': 'Respaldos', 'enableBackups': 'Activar respaldos', 'enableBackupsDescription': 'Respalda tus grabaciones automáticamente y descárgalas más tarde en la web o en otro dispositivo. También puedes volver a importar grabaciones respaldadas anteriormente en este dispositivo.', 'storageFull': 'Almacenamiento lleno', 'storageFullMessage': 'Has alcanzado el límite de tu almacenamiento en la nube. Mejora tu suscripción de almacenamiento para activar los respaldos.', 'emailNotVerified': 'Correo electrónico no verificado', 'emailNotVerifiedMessage': 'Verifica tu dirección de correo electrónico antes de activar los respaldos. Usarás este correo para acceder a tus respaldos desde otros dispositivos.', 'checkingEmail': 'Comprobando el estado de verificación del correo electrónico...', 'verificationSent': 'Código de verificación enviado a %{email}. Revisa tu bandeja de entrada e ingresa el código de 6 dígitos a continuación para verificar.', 'checkVerification': 'Verificar código', 'changeEmail': 'Cambiar email', 'emailForBackups': 'Correo electrónico para respaldos', 'enterEmail': 'Introduce tu correo electrónico', 'sendVerification': 'Enviar código de verificación', 'freshInstallInfo': 'Si ya compraste Sensor Logger y esta es una instalación nueva, es posible que debas restaurar tus compras para ver tus respaldos anteriores.', 'manageBackups': 'Gestionar respaldos', 'useMobileData': 'Usar datos móviles', 'useMobileDataDescription': 'Permitir que los respaldos usen datos móviles cuando el Wi-Fi no esté disponible.', 'missingEmail': 'Correo electrónico faltante', 'missingEmailMessage': 'Introduce primero una dirección de correo electrónico para respaldos.', 'accessBackupsOnWeb': 'Accede a tus grabaciones desde cualquier lugar visitando sensorlogger.app/account con tu correo electrónico.', 'connectedTo': 'Conectado a %{email}', 'accessStreamsOnWeb': 'Gestiona cada Stream desde los detalles de su grabación, o consulta todos tus Streams visitando sensorlogger.app/account con tu correo electrónico.', 'viewStreamsOnline': 'Ver todos los Streams en línea', 'accessBackupsOnWebFull': 'Accede a tus grabaciones desde cualquier lugar en línea, mediante API o agente, visitando sensorlogger.app/account con tu correo electrónico.', 'verificationCode': 'Código de verificación', 'enterVerificationCode': 'Ingresar código de 6 dígitos', 'invalidCode': 'Código inválido', 'invalidCodeMessage': 'Por favor, ingresa un código de verificación válido de 6 dígitos.'};
  565675:         r2[33] = r1;
  565676:         r1 = {'downloadIncomplete': 'Descarga incompleta. Comprueba tu conexión e inténtalo de nuevo.', 'fetchFailedTitle': 'No se pudieron cargar las copias', 'fetchFailedSubtitle': 'Comprueba tu conexión y toca actualizar para reintentar.', 'keepAppOpen': 'Mantén Sensor Logger abierto para completar la copia de seguridad.', 'wifiOnlyNote': 'Las copias de seguridad solo se suben por Wi-Fi.', 'waitingForWifi': 'Estás usando datos móviles, así que las copias de seguridad están en pausa. Se reanudarán automáticamente con Wi-Fi.', 'waitingForConnection': 'Sin conexión a internet. Las copias de seguridad se reanudarán automáticamente cuando vuelvas a estar en línea.', 'storageFull': 'Almacenamiento en la nube insuficiente. Las copias de seguridad están en pausa hasta que liberes espacio o mejores tu plan.', 'sortOptions': null, 'downloadFailed': 'Descarga fallida', 'invalidLocalPath': 'Ruta local de respaldo no válida.', 'genericDownloadError': 'Ocurrió un error al descargar la grabación.', 'deleteBackup': 'Eliminar respaldo', 'deleteBackupConfirmation': '¿Seguro que quieres eliminar permanentemente "%{name}" de la nube? Esta acción no se puede deshacer.', 'fromThisDevice': 'Desde este dispositivo', 'fromAnotherDevice': 'Desde otro dispositivo', 'pendingUpload': 'Subida pendiente', 'quotaExceeded': 'Límite de almacenamiento excedido', 'uploadingStatus': 'Subiendo...', 'syncingMetadata': 'Sincronizando metadatos', 'backedUp': 'Respaldado', 'activityQueue': 'Cola de actividad', 'activityQueueWithCount': 'Cola de actividad (%{count})', 'loadingBackups': 'Cargando respaldos', 'fetchingBackups': 'Obteniendo tus respaldos...', 'noBackupsFound': 'No se encontraron respaldos', 'noBackupsFoundSubtitle': 'Tus respaldos aparecerán aquí una vez subidos.', 'backupsDisabled': 'Respaldos desactivados', 'backupsDisabledSubtitle': 'Activa los respaldos en la pestaña Nube para ver tu cola de subidas pendientes y sincronizar las grabaciones automáticamente.', 'everythingBackedUp': 'Todo respaldado', 'everythingBackedUpSubtitle': 'Todas tus grabaciones locales se han subido y sincronizado correctamente.'};
  565677:         r3 = {'largest': 'Más grande', 'smallest': 'Más pequeño', 'thisDeviceFirst': 'Este dispositivo primero', 'otherDevicesFirst': 'Otros dispositivos primero'};
  565678:         r1[8] = r3;
  565679:         r2[34] = r1;
  565680:         r1 = {'title': 'Chequeo de salud', 'locationTitle': 'Ubicación en segundo plano', 'locationStatusAlways': 'Permitido', 'locationStatusWarning': 'Restringido', 'locationDescription': "El acceso a la ubicación debe estar configurado en 'Permitir siempre' para que la aplicación registre datos en segundo plano.", 'storageTitle': 'Almacenamiento', 'storageStatusOk': 'Suficiente', 'storageStatusWarning': 'Bajo', 'storageDescription': 'Garantiza que haya suficiente espacio en su dispositivo (>2 GB libres) para sesiones de grabación largas.', 'batteryOptTitle': 'Optimización de batería', 'batteryOptStatusOk': 'Sin restricciones', 'batteryOptStatusWarning': 'Optimizado', 'batteryOptDescription': "Establecer la optimización de la batería en 'Sin restricciones' evita que el sistema detenga las grabaciones prematuramente en segundo plano.", 'batteryTitle': 'Nivel de batería', 'batteryStatusOk': 'Bueno', 'batteryStatusWarning': 'Bajo', 'batteryStatusCharging': 'Cargando', 'batteryDescription': 'Asegúrese de que el nivel de batería sea alto o conecte su dispositivo para garantizar un funcionamiento continuo.', 'keepAwakeTitle': 'Mantener pantalla encendida', 'keepAwakeDescription': 'Ciertos sensores (como Bluetooth y Cámara) requieren que la pantalla permanezca activa para registrar datos continuamente.', 'keepAwakeStatusEnabled': 'Habilitado', 'keepAwakeStatusDisabled': 'Deshabilitado (Requerido)', 'keepAwakeStatusNotRequired': 'Deshabilitado (No requerido)', 'lowPowerTitle': 'Modo de bajo consumo', 'lowPowerDescription': 'El modo de bajo consumo restringe los procesos en segundo plano y el registro de sensores. Desactívelo en los ajustes del sistema para obtener mejores resultados.', 'lowPowerStatusOn': 'Habilitado', 'lowPowerStatusOff': 'Deshabilitado', 'fixButton': 'Corregir', 'grantButton': 'Conceder', 'enableButton': 'Habilitar', 'openSettingsButton': 'Abrir Ajustes', 'checking': 'Comprobando...', 'unknown': 'Desconocido', 'freeSpace': '{{size}} libre'};
  565681:         r2[35] = r1;
  565682:         r1 = {'intro': 'Las Skills enseñan a los agentes de programación con IA a obtener y leer tus datos de Sensor Logger, gestionar Estudios y escribir decodificadores Bluetooth.', 'claudeCode': 'En Claude Code, ejecuta ambos comandos en este orden.', 'otherAgents': 'Para Codex, Grok y otros agentes, ejecuta este comando en una terminal de tu computadora.'};
  565683:         r2[36] = r1;
  565684:         r1 = {'intro': 'Explora y descarga tus registros desde una computadora en la misma red. Los datos van directamente de este teléfono a tu computadora.', 'start': 'Iniciar Servidor Local', 'stop': 'Detener Servidor', 'port': 'Puerto', 'portPromptMessage': 'Introduce un puerto entre %{min} y %{max}.', 'invalidPortTitle': 'Puerto no válido', 'stats': '%{requests} solicitudes · %{sent} enviados · %{connections} conectados', 'noWifi': 'Conecta este teléfono a Wi-Fi, o activa su zona activa y conecta tu ordenador a ella.', 'address_wifi': 'Wi-Fi', 'address_hotspot': 'Zona activa', 'address_usb': 'USB', 'address_ethernet': 'Ethernet', 'startError': 'No se pudo iniciar el servidor.', 'stoppedInBackground': 'El servidor se detuvo cuando la app pasó a segundo plano.', 'ipChanged': 'La dirección de red de este teléfono cambió. Reinicia el servidor para obtener un nuevo enlace.', 'goodToKnow': 'Bueno Saberlo', 'tipSameNetwork': 'Tu computadora debe estar en la misma red que este teléfono.', 'tipPrivateLink': 'El enlace contiene un código privado. Cambia cada vez que inicias el servidor.', 'tipForeground': 'Mantén esta pantalla abierta durante la transferencia. Permanece encendida automáticamente.', 'tipIsolation': 'Algunas redes de invitados y oficinas impiden que los dispositivos se comuniquen. Usa mejor el punto de acceso de este teléfono.', 'starting': 'Iniciando…'};
  565685:         r2[37] = r1;
  565686:         r1 = {'stop': 'Detener', 'staleTitle': 'La grabación puede haberse detenido', 'staleSubtitle': 'Abre Sensor Logger para comprobarlo', 'timeLimitTitle': 'Límite de 8 horas alcanzado', 'timeLimitSubtitle': 'Abre Sensor Logger para confirmar el estado de la grabación'};
  565687:         r2[38] = r1;
~~~

#### Match 3: line 565940 (near no nearby Original name marker)

~~~text
  565934:         r3 = {'subtitle': '电池温度', 'description': '测量设备的电池温度。', 'frequency': '以1Hz采样，不可配置。', 'units': '以摄氏度报告。'};
  565935:         r1[28] = r3;
  565936:         r3 = {'subtitle': '屏幕亮度', 'description': '测量设备屏幕的亮度。这对于确定屏幕是开启还是关闭很有用。如果启用了自动亮度，在支持的设备上，这些值也可以作为环境亮度的代理。', 'frequency': '以1Hz采样，不可配置。', 'units': '以分数报告，例如0.5为50%。'};
  565937:         r1[29] = r3;
  565938:         r3 = {'subtitle': '网络类型和质量', 'description': '报告有关网络连接类型及其质量的信息。这包括网络类型(例如WiFi、蜂窝)等。如果GPS传感器不可用，这也可用作设备位置的代理。', 'frequency': '以2Hz采样，不可配置。', 'units': '类型可以是none、unknown、cellular、wifi、bluetooth、ethernet、wimax、vpn或other之一。强度是0到100之间的数字。IP地址是外部IP地址。可以是IPv4或IPv6。频率是网络频率。例如，2.4GHz将返回2457。蜂窝代数可以是2g、3g、4g、5g或null之一。'};
  565939:         r1[30] = r3;
  565940:         r3 = {'subtitle': '附近网络', 'description': '报告有关附近WiFi网络的信息。这包括SSID和频率。', 'frequency': '每40秒扫描一次WiFi网络。', 'units': 'SSID是WiFi网络的名称。BSSID是MAC地址。频率是网络频率。例如，2.4GHz将返回2457。功能是网络功能列表。Level是信号强度，以dBm为单位。'};
  565941:         r1[31] = r3;
  565942:         r3 = {'subtitle': '步行、跑步、驾驶', 'description': '跟踪自记录会话开始以来的运动活动，如步行、跑步、骑自行车或驾驶。这是由操作系统估算的，而不是Sensor Logger。', 'frequency': '事件驱动，这意味着只有在活动发生变化时才会记录新数据。不可配置。', 'units': '活动类型可以是 walking、running、cycling、automotive、stationary、tilting 或 unknown 之一。置信度可以是 low、medium、high 或 unknown 之一。'};
  565943:         r1[32] = r3;
  565944:         r3 = {'subtitle': '所有附近设备', 'description': '蓝牙是一种无线技术标准，用于在短距离内在固定和移动设备之间交换数据。', 'frequency': '取决于蓝牙设备，通常与设备广播频率相同。', 'units': '接收信号强度指示器（RSSI）以dBm为单位。负值越大表示信号越弱。制造商数据以原始格式记录以最大化兼容性。您需要自行解码。', 'warning': '蓝牙数据仅在应用打开且屏幕亮起时记录。某些信息仅可从与手机配对的蓝牙设备获取。名称中的所有逗号都替换为破折号；在CSV导出中，逗号分隔的列表用竖线分隔。', 'configuration': '蓝牙配置', 'deviceDescription': '%{name}是附近的蓝牙设备。此设备%{connectableStatus}。完整设备ID为%{id}。', 'thisDevice': '这', 'connectable': '可连接', 'notConnectable': '不可连接', 'deviceWarning': '蓝牙数据仅在应用打开且屏幕亮起时记录。您可能需要在手机设置中配对此设备才能查看更多信息，例如其名称。名称中的所有逗号都替换为破折号；在CSV导出中，逗号分隔的列表用竖线分隔。', 'statusActive': '活跃', 'statusIdle': '空闲', 'statusOffline': '离线', 'missingPermissions': '缺少权限', 'bluetoothPermissionMessage': '您需要在设置中授予蓝牙权限才能使用此功能。'};
  565945:         r1[33] = r3;
  565946:         r2[30] = r1;
  565947:         r1 = {'error': '错误', 'invalidConfiguration': '配置无效：缺少传感器设置 (sensorState)。', 'sensorsUnavailable': '传感器不可用', 'sensorsUnavailableMessage': '以下传感器不可用，未被设置：%{sensors}。', 'incompleteRestoration': '恢复不完整', 'incompleteRestorationMessage': '某些设置未恢复，因为配置包含仅在Pro中可用的功能。请考虑升级到Pro以恢复完整配置。', 'feedback': '反馈', 'feedbackMessage': '我们注意到您已取消订阅Sensor Logger。我们很想听听您对如何改进Sensor Logger的反馈。您愿意提供反馈吗？', 'noThanks': '不用了，谢谢', 'provideFeedback': '提供反馈', 'notificationPermissions': '需要通知权限', 'notificationPermissionsMessage': '通知已关闭。如需重新开启，请在设置中允许通知。'};
  565948:         r2[31] = r1;
  565949:         r1 = {'annotationTitle': '注释', 'notRecording': '没有正在进行的记录。请先开始记录再添加标注。', 'annotationBanner': '已添加注释: %{text}', 'featureEnabledTitle': '功能已启用', 'featureEnabledMessage': '已启用“%{flag}”功能。', 'unknownFlagTitle': '未知功能', 'unknownFlagMessage': '此版本的 Sensor Logger 不支持“%{flag}”功能。'};
  565950:         r2[32] = r1;
  565951:         r1 = {'notVerifiedYet': '尚未验证', 'notVerifiedYetMessage': '您的邮箱尚未验证。请先点击收件箱中的链接，然后重试。', 'upgradeStorage': '升级存储空间', 'cloudStorage': '云存储', 'bannerDescription': 'Sensor Logger 的配套云服务，用于托管 Studies、Stories 和备份。', 'cloudStorageDescription': '安全托管您的 Studies（即参与者上传的数据记录）、Stories、备份和 Streams（即您自己上传的数据记录）。', 'backups': '备份', 'enableBackups': '启用备份', 'enableBackupsDescription': '自动备份您的数据记录，稍后可在网页端或其他设备上下载。您还可以将之前备份的数据记录重新导入此设备。', 'storageFull': '存储空间已满', 'storageFullMessage': '您的云存储空间已达上限。请升级您的存储订阅以启用备份。', 'emailNotVerified': '邮箱未验证', 'emailNotVerifiedMessage': '启用备份前请先验证您的邮箱地址。您将使用此邮箱在其他设备上访问您的备份。', 'checkingEmail': '正在检查邮箱验证状态...', 'verificationSent': '验证码已发送到 %{email}。请检查您的收件箱并在下方输入 6 位数验证码进行验证。', 'checkVerification': '验证此验证码', 'changeEmail': '更改邮箱', 'emailForBackups': '用于备份的邮箱', 'enterEmail': '输入您的邮箱', 'sendVerification': '发送验证码', 'freshInstallInfo': '如果您已购买过 Sensor Logger 并且这是全新安装，您可能需要恢复购买才能查看之前的备份。', 'manageBackups': '管理备份', 'useMobileData': '使用移动数据', 'useMobileDataDescription': '允许在没有 Wi-Fi 时使用移动数据进行备份。', 'missingEmail': '缺少邮箱', 'missingEmailMessage': '请先输入备份邮箱地址。', 'accessBackupsOnWeb': '使用您的邮箱访问 sensorlogger.app/account，即可在任何地方存取您的数据记录。', 'connectedTo': '已关联到 %{email}', 'accessStreamsOnWeb': '从数据记录的详情中管理每个 Stream，或使用您的邮箱访问 sensorlogger.app/account 查看所有 Stream。', 'viewStreamsOnline': '在线查看所有 Stream', 'accessBackupsOnWebFull': '使用您的邮箱访问 sensorlogger.app/account，即可在任何地方通过网页、API 或智能体存取您的数据记录。', 'verificationCode': '验证码', 'enterVerificationCode': '输入 6 位数验证码', 'invalidCode': '无效的验证码', 'invalidCodeMessage': '请输入有效的 6 位数验证码。'};
  565952:         r2[33] = r1;
  565953:         r1 = {'downloadIncomplete': '下载不完整。请检查网络连接后重试。', 'fetchFailedTitle': '无法加载备份', 'fetchFailedSubtitle': '请检查网络连接，然后点击刷新重试。', 'keepAppOpen': '请保持 Sensor Logger 处于打开状态以完成备份。', 'wifiOnlyNote': '备份仅在 Wi-Fi 下上传。', 'waitingForWifi': '当前使用移动数据，备份已暂停。连接 Wi-Fi 后将自动继续。', 'waitingForConnection': '无网络连接。恢复联网后备份将自动继续。', 'storageFull': '云端存储空间不足。在您释放空间或升级之前，备份将暂停。', 'sortOptions': null, 'downloadFailed': '下载失败', 'invalidLocalPath': '备份本地路径无效。', 'genericDownloadError': '下载数据记录时出错。', 'deleteBackup': '删除备份', 'deleteBackupConfirmation': '您确定要从云端永久删除“%{name}”吗？此操作无法撤销。', 'fromThisDevice': '来自此设备', 'fromAnotherDevice': '来自其他设备', 'pendingUpload': '等待上传', 'quotaExceeded': '已超过存储空间配额', 'uploadingStatus': '正在上传...', 'syncingMetadata': '正在同步元数据', 'backedUp': '已备份', 'activityQueue': '传输列表', 'activityQueueWithCount': '传输列表 (%{count})', 'loadingBackups': '正在加载备份', 'fetchingBackups': '正在获取您的备份...', 'noBackupsFound': '未找到备份', 'noBackupsFoundSubtitle': '上传后，您的备份将显示在这里。', 'backupsDisabled': '备份已禁用', 'backupsDisabledSubtitle': '在“云端”标签页中启用备份，以查看等待上传队列并自动同步数据记录。', 'everythingBackedUp': '全部已备份', 'everythingBackedUpSubtitle': '您的所有本地数据记录已成功上传并同步。'};
  565954:         r3 = {'largest': '从大到小', 'smallest': '从小到大', 'thisDeviceFirst': '本设备优先', 'otherDevicesFirst': '其他设备优先'};
  565955:         r1[8] = r3;
  565956:         r2[34] = r1;
  565957:         r1 = {'title': '健康检查', 'locationTitle': '后台定位', 'locationStatusAlways': '已允许', 'locationStatusWarning': '受限', 'locationDescription': '定位权限必须设置为“始终允许”，应用才能在后台记录数据。', 'storageTitle': '存储空间', 'storageStatusOk': '充足', 'storageStatusWarning': '不足', 'storageDescription': '确保您的设备有足够的空间（>2GB 可用空间）以进行长时间的记录。', 'batteryOptTitle': '电池优化', 'batteryOptStatusOk': '未受限', 'batteryOptStatusWarning': '已优化', 'batteryOptDescription': '将电池优化设置为“未受限”，可防止系统在后台提前停止记录。', 'batteryTitle': '电量水平', 'batteryStatusOk': '良好', 'batteryStatusWarning': '偏低', 'batteryStatusCharging': '充电中', 'batteryDescription': '确保您的电量充足，或将设备接上电源以确保连续运行。', 'keepAwakeTitle': '屏幕常亮', 'keepAwakeDescription': '某些传感器（如蓝牙和相机）需要保持屏幕常亮才能持续记录数据。', 'keepAwakeStatusEnabled': '已启用', 'keepAwakeStatusDisabled': '已禁用（需要）', 'keepAwakeStatusNotRequired': '已禁用（不需要）', 'lowPowerTitle': '低电量模式', 'lowPowerDescription': '低电量模式会限制后台进程和传感器记录。请在系统设置中将其关闭以获得最佳效果。', 'lowPowerStatusOn': '已启用', 'lowPowerStatusOff': '已禁用', 'fixButton': '修复', 'grantButton': '授权', 'enableButton': '启用', 'openSettingsButton': '打开设置', 'checking': '检查中...', 'unknown': '未知', 'freeSpace': '剩余 {{size}}'};
  565958:         r2[35] = r1;
  565959:         r1 = {'intro': '技能可让 AI 编程智能体学会获取和读取您的 Sensor Logger 数据、开展研究以及编写蓝牙解码器。', 'claudeCode': '在 Claude Code 中，按此顺序运行这两条命令。', 'otherAgents': '对于 Codex、Grok 及其他智能体，请在电脑的终端中运行此命令。'};
  565960:         r2[36] = r1;
  565961:         r1 = {'intro': '从同一网络上的电脑浏览和下载您的数据记录。数据直接由此手机传送到您的电脑。', 'start': '启动本地服务器', 'stop': '停止服务器', 'port': '端口', 'portPromptMessage': '请输入 %{min} 到 %{max} 之间的端口号。', 'invalidPortTitle': '端口无效', 'stats': '%{requests} 个请求 · 已发送 %{sent} · %{connections} 个连接', 'noWifi': '请将此手机连接 Wi-Fi，或开启热点并将电脑连接到该热点。', 'address_wifi': 'Wi-Fi', 'address_hotspot': '热点', 'address_usb': 'USB', 'address_ethernet': '以太网', 'startError': '无法启动服务器。', 'stoppedInBackground': '应用进入后台时服务器已停止。', 'ipChanged': '此手机的网络地址已更改。请重新启动服务器以获取新链接。', 'goodToKnow': '须知事项', 'tipSameNetwork': '您的电脑必须与此手机连接同一个网络。', 'tipPrivateLink': '链接包含一组私密代码，每次启动服务器都会更改。', 'tipForeground': '传输期间请保持此屏幕打开，屏幕会自动保持常亮。', 'tipIsolation': '部分访客和办公网络会阻止设备相互通信，此时请改用此手机的个人热点。', 'starting': '启动中…'};
  565962:         r2[37] = r1;
  565963:         r1 = {'stop': '停止', 'staleTitle': '记录可能已停止', 'staleSubtitle': '打开 Sensor Logger 查看', 'timeLimitTitle': '已达 8 小时上限', 'timeLimitSubtitle': '打开 Sensor Logger 确认记录状态'};
  565964:         r2[38] = r1;
  565965:         r1 = {'title': 'Stream', 'starting': '正在启动 Stream...', 'reconnecting': 'Stream 正在重新连接...', 'streaming': '正在流式传输', 'stopped': '流式传输已停止', 'tapToManage': '点击以查看、分享或管理 Stream。', 'stillSaving': '%{message} 您的数据记录仍在保存到此设备。', 'manageTitle': '管理 Stream', 'loadFailed': '无法加载 Stream', 'missionControlInfo': '记录进行期间，可在任意浏览器中通过 Mission Control 监控并可视化实时 Stream。任何拥有链接的人都可以查看和访问数据。重置链接即可撤销之前的链接。', 'openMissionControl': '打开 Mission Control', 'resetLink': '重置链接', 'resetLinkMessage': '正在使用当前链接的所有人（包括您分享过的人）都将失去访问权限。之后您可以分享新链接。', 'reset': '重置', 'deleteStream': '删除 Stream', 'deleteMessage': '此操作将从 Sensor Logger Cloud 永久删除该 Stream 及其文件，并释放相应存储空间。此设备上的数据记录不受影响。', 'deleteAfterEnd': '记录结束后即可删除此 Stream。', 'storageFull': '已停止：存储空间已满。您的云存储空间已满，因此此 Stream 已停止，最后一个文件未保存到云端。完整的数据记录仍在此设备上。点击以管理存储空间。', 'quota': '您的云存储空间已满，因此流式传输已停止。请删除备份或 Stream 以释放空间，或升级您的订阅。', 'quotaAtStart': '您的云存储空间已满，因此这次数据记录不会进行流式传输。请删除备份或 Stream 以释放空间，或升级您的订阅。', 'studyQuota': '此研究的云存储空间已满，因此流式传输已停止。调查员可以释放空间。', 'studyStorageFull': '已停止：存储空间已满。此研究的云存储空间已满，因此此 Stream 已停止，最后一个文件未保存到云端。完整的数据记录仍在此设备上。调查员可以释放空间。', 'tapToManageStorage': '点击以管理存储空间。', 'storageAlmostFull': '存储空间即将用完', 'storageAlmostFullMessage': '您的云存储空间已使用 %{percent}%。如果用完，流式传输会停止，但您的数据记录会继续。请删除备份或 Stream 以释放空间，或升级您的订阅。', 'bufferFull': '无法连接 Stream 服务器，且此设备的缓冲区已满，因此最早的数据正在从 Stream 中丢弃。您的数据记录不受影响。', 'networkBlocked': '此网络正在阻止 Stream（例如 Wi-Fi 登录页面或防火墙）。数据会缓存在此设备上，并在可以时发送。', 'cantReach': '无法连接 Stream 服务器。数据会缓存在此设备上，并在连接恢复后发送。', 'rejected': 'Stream 服务器拒绝了数据（%{status}）。', 'unavailable': '目前无法使用流式传输功能。', 'couldNotStart': '无法开始流式传输。', 'cantReachServers': '无法连接 Sensor Logger 服务器。', 'stillTrying': '%{reason} 正在继续尝试，在此期间数据会缓存在此设备上。', 'enabled': 'Stream 已启用', 'requestFailed': '无法连接 Sensor Logger。请检查您的网络连接后重试。', 'linkFailed': '无法获取此 Stream 的链接。', 'resetFailed': '无法重置此 Stream 的链接。', 'deleteFailed': '无法删除此 Stream。'};
  565966:         r2[39] = r1;
~~~

#### Match 4: line 566217 (near no nearby Original name marker)

~~~text
  566211:         r3 = {'subtitle': '電池溫度', 'description': '測量裝置的電池溫度。', 'frequency': '以1Hz採樣，不可配置。', 'units': '以攝氏度報告。'};
  566212:         r1[28] = r3;
  566213:         r3 = {'subtitle': '螢幕亮度', 'description': '測量裝置螢幕的亮度。這對於確定螢幕是開啟還是關閉很有用。如果啟用了自動亮度，在支援的裝置上，這些值也可以作為環境亮度的代理。', 'frequency': '以1Hz採樣，不可配置。', 'units': '以分數報告，例如0.5為50%。'};
  566214:         r1[29] = r3;
  566215:         r3 = {'subtitle': '網絡類型和品質', 'description': '報告有關網絡連接類型及其品質的資訊。這包括網絡類型(例如WiFi、蜂窩)等。如果GPS感測器不可用，這也可用作裝置位置的代理。', 'frequency': '以2Hz採樣，不可配置。', 'units': '類型可以是none、unknown、cellular、wifi、bluetooth、ethernet、wimax、vpn或other之一。強度是0到100之間的數字。IP地址是外部IP地址。可以是IPv4或IPv6。頻率是網絡頻率。例如，2.4GHz將返回2457。蜂窩代數可以是2g、3g、4g、5g或null之一。'};
  566216:         r1[30] = r3;
  566217:         r3 = {'subtitle': '附近網絡', 'description': '報告有關附近WiFi網絡的資訊。這包括SSID和頻率。', 'frequency': '每40秒掃描一次WiFi網絡。', 'units': 'SSID是WiFi網絡的名稱。BSSID是MAC地址。頻率是網絡頻率。例如，2.4GHz將返回2457。功能是網絡功能列表。Level是信號強度，以dBm為單位。'};
  566218:         r1[31] = r3;
  566219:         r3 = {'subtitle': '步行、跑步、駕駛', 'description': '追蹤自記錄會話開始以來的運動活動，如步行、跑步、騎自行車或駕駛。這是由作業系統估算的，而不是Sensor Logger。', 'frequency': '事件驅動，這意味著只有在活動發生變化時才會記錄新數據。不可配置。', 'units': '活動類型可以是 walking、running、cycling、automotive、stationary、tilting 或 unknown 之一。信賴度可以是 low、medium、high 或 unknown 之一。'};
  566220:         r1[32] = r3;
  566221:         r3 = {'subtitle': '所有附近裝置', 'description': '藍牙是一種無線技術標準，用於在短距離內在固定和移動裝置之間交換數據。', 'frequency': '取決於藍牙裝置，通常與裝置廣播頻率相同。', 'units': '接收訊號強度指示器（RSSI）以dBm為單位。負值越大表示訊號越弱。製造商數據以原始格式記錄以最大化相容性。您需要自行解碼。', 'warning': '藍牙數據僅在應用程式開啟且螢幕亮起時記錄。某些資訊僅可從與手機配對的藍牙裝置獲取。名稱中的所有逗號都替換為破折號；在CSV匯出中，逗號分隔的列表用豎線分隔。', 'configuration': '藍牙配置', 'deviceDescription': '%{name}是附近的藍牙裝置。此裝置%{connectableStatus}。完整裝置ID為%{id}。', 'thisDevice': '這', 'connectable': '可連線', 'notConnectable': '不可連線', 'deviceWarning': '藍牙數據僅在應用程式開啟且螢幕亮起時記錄。您可能需要在手機設定中配對此裝置才能查看更多資訊，例如其名稱。名稱中的所有逗號都替換為破折號；在CSV匯出中，逗號分隔的列表用豎線分隔。', 'statusActive': '活躍', 'statusIdle': '閒置', 'statusOffline': '離線', 'missingPermissions': '缺少權限', 'bluetoothPermissionMessage': '您需要在設定中授予藍牙權限才能使用此功能。'};
  566222:         r1[33] = r3;
  566223:         r2[30] = r1;
  566224:         r1 = {'error': '錯誤', 'invalidConfiguration': '配置無效：缺少感測器設定 (sensorState)。', 'sensorsUnavailable': '感測器不可用', 'sensorsUnavailableMessage': '以下感測器不可用，未被設定：%{sensors}。', 'incompleteRestoration': '恢復不完整', 'incompleteRestorationMessage': '某些設定未恢復，因為配置包含僅在Pro中可用的功能。請考慮升級到Pro以恢復完整配置。', 'feedback': '反饋', 'feedbackMessage': '我們注意到您已取消訂閱Sensor Logger。我們很想聽聽您對如何改進Sensor Logger的反饋。您願意提供反饋嗎？', 'noThanks': '不用了，謝謝', 'provideFeedback': '提供反饋', 'notificationPermissions': '需要通知權限', 'notificationPermissionsMessage': '通知已停用。如要重新啟用，請在設定中允許通知。'};
  566225:         r2[31] = r1;
  566226:         r1 = {'annotationTitle': '標註', 'notRecording': '沒有正在進行的記錄。請先開始記錄再新增標註。', 'annotationBanner': '已新增標註: %{text}', 'featureEnabledTitle': '功能已啟用', 'featureEnabledMessage': '已啟用「%{flag}」功能。', 'unknownFlagTitle': '未知功能', 'unknownFlagMessage': '此版本的 Sensor Logger 不支援「%{flag}」功能。'};
  566227:         r2[32] = r1;
  566228:         r1 = {'notVerifiedYet': '尚未驗證', 'notVerifiedYetMessage': '您的電子郵件尚未驗證。請先點擊收件匣中的連結，然後再試一次。', 'upgradeStorage': '升級儲存空間', 'cloudStorage': '雲端儲存', 'bannerDescription': 'Sensor Logger 的配套雲端服務，用於託管 Studies、Stories 和備份。', 'cloudStorageDescription': '安全託管您的 Studies（即參與者上傳的數據記錄）、Stories、備份和 Streams（即您自己上傳的數據記錄）。', 'backups': '備份', 'enableBackups': '啟用備份', 'enableBackupsDescription': '自動備份您的數據記錄，稍後可在網頁或其他裝置上下載。您還可以將先前備份的數據記錄重新匯入此裝置。', 'storageFull': '儲存空間已滿', 'storageFullMessage': '您的雲端儲存空間已達上限。請升級您的儲存訂閱以啟用備份。', 'emailNotVerified': '電子郵件未驗證', 'emailNotVerifiedMessage': '啟用備份前請先驗證您的電子郵件地址。您將使用此電子郵件在其他裝置上存取您的備份。', 'checkingEmail': '正在檢查電子郵件驗證狀態...', 'verificationSent': '驗證碼已發送到 %{email}。請檢查您的收件匣並在下方輸入 6 位數驗證碼進行驗證。', 'checkVerification': '驗證此驗證碼', 'changeEmail': '更改信箱', 'emailForBackups': '用於備份的電子郵件', 'enterEmail': '輸入您的電子郵件', 'sendVerification': '傳送驗證碼', 'freshInstallInfo': '如果您已購買過 Sensor Logger 並且這是全新安裝，您可能需要恢復購買才能查看先前的備份。', 'manageBackups': '管理備份', 'useMobileData': '使用流動數據', 'useMobileDataDescription': '允許在沒有 Wi-Fi 時使用流動數據進行備份。', 'missingEmail': '缺少電子郵件', 'missingEmailMessage': '請先輸入備份電子郵件地址。', 'accessBackupsOnWeb': '使用您的電子郵件存取 sensorlogger.app/account，即可在任何地方存取您的數據記錄。', 'connectedTo': '已連結至 %{email}', 'accessStreamsOnWeb': '從數據記錄的詳細資料管理每個 Stream，或使用您的電子郵件前往 sensorlogger.app/account 查看所有 Stream。', 'viewStreamsOnline': '線上查看所有 Stream', 'accessBackupsOnWebFull': '使用您的電子郵件存取 sensorlogger.app/account，即可在任何地方透過網頁、API 或智慧代理存取您的數據記錄。', 'verificationCode': '驗證碼', 'enterVerificationCode': '輸入 6 位數驗證碼', 'invalidCode': '無效的驗證碼', 'invalidCodeMessage': '請輸入有效的 6 位數驗證碼。'};
  566229:         r2[33] = r1;
  566230:         r1 = {'downloadIncomplete': '下載不完整。請檢查網絡連線後再試一次。', 'fetchFailedTitle': '無法載入備份', 'fetchFailedSubtitle': '請檢查網絡連線，然後點擊重新整理再試一次。', 'keepAppOpen': '請保持 Sensor Logger 開啟以完成備份。', 'wifiOnlyNote': '備份僅在 Wi-Fi 下上傳。', 'waitingForWifi': '目前使用流動數據，備份已暫停。連接 Wi-Fi 後將自動繼續。', 'waitingForConnection': '無網絡連線。恢復連線後備份將自動繼續。', 'storageFull': '雲端儲存空間不足。在您釋出空間或升級之前，備份將暫停。', 'sortOptions': null, 'downloadFailed': '下載失敗', 'invalidLocalPath': '備份本地路徑無效。', 'genericDownloadError': '下載數據記錄時出錯。', 'deleteBackup': '刪除備份', 'deleteBackupConfirmation': '您確定要從雲端永久刪除「%{name}」嗎？此操作無法撤銷。', 'fromThisDevice': '來自此裝置', 'fromAnotherDevice': '來自其他裝置', 'pendingUpload': '等待上傳', 'quotaExceeded': '已超過儲存空間配額', 'uploadingStatus': '正在上傳...', 'syncingMetadata': '正在同步中繼資料', 'backedUp': '已備份', 'activityQueue': '傳輸清單', 'activityQueueWithCount': '傳輸清單 (%{count})', 'loadingBackups': '正在載入備份', 'fetchingBackups': '正在獲取您的備份...', 'noBackupsFound': '未找到備份', 'noBackupsFoundSubtitle': '上傳後，您的備份將顯示在這裡。', 'backupsDisabled': '備份已停用', 'backupsDisabledSubtitle': '在「雲端」分頁中啟用備份，以查看等待上傳佇列並自動同步數據記錄。', 'everythingBackedUp': '全部已備份', 'everythingBackedUpSubtitle': '您的所有本地數據記錄已成功上傳並同步。'};
  566231:         r3 = {'largest': '從大到小', 'smallest': '從小到大', 'thisDeviceFirst': '本裝置優先', 'otherDevicesFirst': '其他裝置優先'};
  566232:         r1[8] = r3;
  566233:         r2[34] = r1;
  566234:         r1 = {'title': '健康檢查', 'locationTitle': '背景定位', 'locationStatusAlways': '已允許', 'locationStatusWarning': '受限', 'locationDescription': '定位權限必須設定為「一律允許」，應用程式才能在背景記錄資料。', 'storageTitle': '儲存空間', 'storageStatusOk': '充足', 'storageStatusWarning': '不足', 'storageDescription': '確保您的裝置有足夠的空間（>2GB 可用空間）進行長時間的記錄。', 'batteryOptTitle': '電池最佳化', 'batteryOptStatusOk': '未受限', 'batteryOptStatusWarning': '已最佳化', 'batteryOptDescription': '將電池最佳化設定為「未受限」，可防止系統在背景提前停止記錄。', 'batteryTitle': '電量水準', 'batteryStatusOk': '良好', 'batteryStatusWarning': '偏低', 'batteryStatusCharging': '充電中', 'batteryDescription': '確保您的電量充足，或將裝置接上電源以確保連續運作。', 'keepAwakeTitle': '螢幕常亮', 'keepAwakeDescription': '某些感測器（如藍牙和相機）需要保持螢幕常亮才能持續記錄數據。', 'keepAwakeStatusEnabled': '已啟用', 'keepAwakeStatusDisabled': '已停用（需要）', 'keepAwakeStatusNotRequired': '已停用（不需要）', 'lowPowerTitle': '低電量模式', 'lowPowerDescription': '低電量模式會限制背景程式和感測器記錄。請在系統設定中將其關閉以獲得最佳效果。', 'lowPowerStatusOn': '已啟用', 'lowPowerStatusOff': '已停用', 'fixButton': '修復', 'grantButton': '授權', 'enableButton': '啟用', 'openSettingsButton': '開啟設定', 'checking': '檢查中...', 'unknown': '未知', 'freeSpace': '剩餘 {{size}}'};
  566235:         r2[35] = r1;
  566236:         r1 = {'intro': '技能可讓 AI 編程代理學會獲取和讀取您的 Sensor Logger 數據、進行研究以及編寫藍牙解碼器。', 'claudeCode': '在 Claude Code 中，按此順序執行這兩條指令。', 'otherAgents': '對於 Codex、Grok 及其他代理，請在電腦的終端機中執行此指令。'};
  566237:         r2[36] = r1;
  566238:         r1 = {'intro': '從同一網絡上的電腦瀏覽和下載您的數據記錄。數據直接由此手機傳送到您的電腦。', 'start': '啟動本機伺服器', 'stop': '停止伺服器', 'port': '連接埠', 'portPromptMessage': '請輸入 %{min} 到 %{max} 之間的連接埠號碼。', 'invalidPortTitle': '連接埠無效', 'stats': '%{requests} 個請求 · 已傳送 %{sent} · %{connections} 個連線', 'noWifi': '請將此手機連接 Wi-Fi，或開啟熱點並將電腦連接到該熱點。', 'address_wifi': 'Wi-Fi', 'address_hotspot': '熱點', 'address_usb': 'USB', 'address_ethernet': '以太網', 'startError': '無法啟動伺服器。', 'stoppedInBackground': '應用程式進入背景時伺服器已停止。', 'ipChanged': '此手機的網絡地址已變更。請重新啟動伺服器以取得新連結。', 'goodToKnow': '須知事項', 'tipSameNetwork': '您的電腦必須與此手機連接同一個網絡。', 'tipPrivateLink': '連結包含一組私人代碼，每次啟動伺服器都會變更。', 'tipForeground': '傳輸期間請保持此螢幕開啟，螢幕會自動保持喚醒。', 'tipIsolation': '部分訪客和辦公室網絡會阻止裝置互相通訊，此時請改用此手機的個人熱點。', 'starting': '啟動中…'};
  566239:         r2[37] = r1;
  566240:         r1 = {'stop': '停止', 'staleTitle': '記錄可能已停止', 'staleSubtitle': '開啟 Sensor Logger 查看', 'timeLimitTitle': '已達 8 小時上限', 'timeLimitSubtitle': '開啟 Sensor Logger 確認記錄狀態'};
  566241:         r2[38] = r1;
  566242:         r1 = {'title': 'Stream', 'starting': '正在啟動 Stream...', 'reconnecting': 'Stream 正在重新連線...', 'streaming': '正在串流傳輸', 'stopped': '串流傳輸已停止', 'tapToManage': '點擊以查看、分享或管理 Stream。', 'stillSaving': '%{message} 您的數據記錄仍在儲存到此裝置。', 'manageTitle': '管理 Stream', 'loadFailed': '無法載入 Stream', 'missionControlInfo': '記錄進行期間，可在任何瀏覽器中透過 Mission Control 監控並視覺化即時 Stream。任何擁有連結的人都可以查看和存取數據。重設連結即可撤銷先前的連結。', 'openMissionControl': '開啟 Mission Control', 'resetLink': '重設連結', 'resetLinkMessage': '正在使用目前連結的所有人（包括您分享過的人）都將失去存取權。之後您可以分享新連結。', 'reset': '重設', 'deleteStream': '刪除 Stream', 'deleteMessage': '此操作將從 Sensor Logger Cloud 永久刪除該 Stream 及其檔案，並釋出相應儲存空間。此裝置上的數據記錄不受影響。', 'deleteAfterEnd': '記錄結束後即可刪除此 Stream。', 'storageFull': '已停止：儲存空間已滿。您的雲端儲存空間已滿，因此這個 Stream 已停止，最後一個檔案未儲存到雲端。完整的數據記錄仍在此裝置上。點擊以管理儲存空間。', 'quota': '您的雲端儲存空間已滿，因此串流傳輸已停止。請刪除備份或 Stream 以釋出空間，或升級您的訂閱。', 'quotaAtStart': '您的雲端儲存空間已滿，因此這次數據記錄不會進行串流傳輸。請刪除備份或 Stream 以釋出空間，或升級您的訂閱。', 'studyQuota': '此研究的雲端儲存空間已滿，因此串流傳輸已停止。調查員可以釋出空間。', 'studyStorageFull': '已停止：儲存空間已滿。此研究的雲端儲存空間已滿，因此這個 Stream 已停止，最後一個檔案未儲存到雲端。完整的數據記錄仍在此裝置上。調查員可以釋出空間。', 'tapToManageStorage': '點擊以管理儲存空間。', 'storageAlmostFull': '儲存空間即將用完', 'storageAlmostFullMessage': '您的雲端儲存空間已使用 %{percent}%。如果用完，串流傳輸會停止，但您的數據記錄會繼續。請刪除備份或 Stream 以釋出空間，或升級您的訂閱。', 'bufferFull': '無法連接 Stream 伺服器，且此裝置的緩衝區已滿，因此最早的數據正從 Stream 中捨棄。您的數據記錄不受影響。', 'networkBlocked': '此網絡正在封鎖 Stream（例如 Wi-Fi 登入頁面或防火牆）。數據會暫存在此裝置上，並在可以時傳送。', 'cantReach': '無法連接 Stream 伺服器。數據會暫存在此裝置上，並在連線恢復後傳送。', 'rejected': 'Stream 伺服器拒絕了數據（%{status}）。', 'unavailable': '目前無法使用串流傳輸功能。', 'couldNotStart': '無法開始串流傳輸。', 'cantReachServers': '無法連接 Sensor Logger 伺服器。', 'stillTrying': '%{reason} 正在繼續嘗試，在此期間數據會暫存在此裝置上。', 'enabled': 'Stream 已啟用', 'requestFailed': '無法連接 Sensor Logger。請檢查您的連線後再試一次。', 'linkFailed': '無法取得此 Stream 的連結。', 'resetFailed': '無法重設此 Stream 的連結。', 'deleteFailed': '無法刪除此 Stream。'};
  566243:         r2[39] = r1;
~~~

#### Match 5: line 566494 (near no nearby Original name marker)

~~~text
  566488:         r3 = {'subtitle': 'バッテリー温度', 'description': 'デバイスのバッテリー温度を測定します。', 'frequency': '1Hzでサンプリング、構成できません。', 'units': '摂氏で報告されます。'};
  566489:         r1[28] = r3;
  566490:         r3 = {'subtitle': '画面の明るさ', 'description': 'デバイスの画面の明るさを測定します。これは画面がオンかオフかを判断するのに便利です。自動輝度が有効な場合、サポートされているデバイスでは、これらの値は周囲の明るさの代用としても機能します。', 'frequency': '1Hzでサンプリング、構成できません。', 'units': '分数で報告されます。例：0.5は50%です。'};
  566491:         r1[29] = r3;
  566492:         r3 = {'subtitle': 'ネットワークの種類と品質', 'description': 'ネットワーク接続のタイプとその品質に関する情報を報告します。これには、ネットワークのタイプ（例：WiFi、セルラー）などが含まれます。これは、特にGPSセンサーが利用できない場合、デバイスの位置の代用としても使用できます。', 'frequency': '2Hzでサンプリング、構成できません。', 'units': 'タイプはnone、unknown、cellular、wifi、bluetooth、ethernet、wimax、vpn、otherのいずれかです。強度は0から100の間の数値です。IPアドレスは外部IPアドレスです。IPv4またはIPv6の場合があります。周波数はネットワーク周波数です。例えば、2.4GHzは2457を返します。セルラー世代は2g、3g、4g、5g、nullのいずれかです。'};
  566493:         r1[30] = r3;
  566494:         r3 = {'subtitle': '近くのネットワーク', 'description': '近くのWiFiネットワークに関する情報を報告します。これには、SSIDと周波数が含まれます。', 'frequency': '40秒ごとにWiFiネットワークをスキャンします。', 'units': 'SSIDはWiFiネットワークの名前です。BSSIDはMACアドレスです。周波数はネットワーク周波数です。例えば、2.4GHzは2457を返します。機能はネットワークの機能のリストです。レベルはdBmでの信号強度です。'};
  566495:         r1[31] = r3;
  566496:         r3 = {'subtitle': '歩く、走る、運転する', 'description': '記録セッションの開始以降の、歩行、走行、サイクリング、運転などの動作活動を追跡します。これはSensor Loggerではなく、オペレーティングシステムによって推定されます。', 'frequency': 'イベント駆動型であり、活動に変化があった場合にのみ新しいデータが記録されます。構成できません。', 'units': '活動タイプは walking、running、cycling、automotive、stationary、tilting、unknown のいずれかです。信頼度は low、medium、high、unknown のいずれかです。'};
  566497:         r1[32] = r3;
  566498:         r3 = {'subtitle': '近くのすべてのデバイス', 'description': 'Bluetoothは、短距離で固定デバイスとモバイルデバイス間でデータを交換するための無線技術規格です。', 'frequency': 'Bluetoothデバイスに依存し、通常はデバイスがアドバタイズする頻度で更新されます。', 'units': '受信信号強度インジケーター（RSSI）はdBmで測定されます。負の値が大きいほど信号が弱いことを示します。メーカーデータは互換性を最大化するために生データとして記録されます。ご自身でデコードする必要があります。', 'warning': 'Bluetoothデータはアプリが開いていて画面がオンのときにのみ記録されます。一部の情報は、スマートフォンとペアリングされたBluetoothデバイスからのみ利用可能です。名前内のすべてのカンマはダッシュに置き換えられます。CSVエクスポートでは、カンマ区切りのリストはパイプで区切られます。', 'configuration': 'Bluetooth設定', 'deviceDescription': '%{name}は近くのBluetoothデバイスです。このデバイスは%{connectableStatus}。完全なデバイスIDは%{id}です。', 'thisDevice': 'これ', 'connectable': '接続可能です', 'notConnectable': '接続できません', 'deviceWarning': 'Bluetoothデータはアプリが開いていて画面がオンのときにのみ記録されます。このデバイスの名前などの詳細情報を表示するには、スマートフォンの設定でこのデバイスをペアリングする必要がある場合があります。名前内のすべてのカンマはダッシュに置き換えられます。CSVエクスポートでは、カンマ区切りのリストはパイプで区切られます。', 'statusActive': '受信中', 'statusIdle': '待機中', 'statusOffline': 'オフライン', 'missingPermissions': '権限がありません', 'bluetoothPermissionMessage': 'この機能を使用するには、設定でBluetooth権限を許可する必要があります。'};
  566499:         r1[33] = r3;
  566500:         r2[30] = r1;
  566501:         r1 = {'error': 'エラー', 'invalidConfiguration': '無効な構成です。センサー設定 (sensorState) が含まれていません。', 'sensorsUnavailable': 'センサーが利用できません', 'sensorsUnavailableMessage': '次のセンサーは利用できないため、設定されませんでした: %{sensors}。', 'incompleteRestoration': '不完全な復元', 'incompleteRestorationMessage': '構成にProでのみ利用可能な機能が含まれているため、一部の設定は復元されませんでした。完全な構成を復元するには、Proへのアップグレードをご検討ください。', 'feedback': 'フィードバック', 'feedbackMessage': 'Sensor Loggerのサブスクリプションを解除したことに気付きました。Sensor Loggerを改善する方法についてフィードバックをお聞かせください。フィードバックを提供しますか？', 'noThanks': 'いいえ、結構です', 'provideFeedback': 'フィードバックを提供', 'notificationPermissions': '通知の許可が必要です', 'notificationPermissionsMessage': '通知がオフになっています。再びオンにするには、設定で通知を許可してください。'};
  566502:         r2[31] = r1;
  566503:         r1 = {'annotationTitle': '注釈', 'notRecording': '記録中ではありません。アノテーションを追加する前に記録を開始してください。', 'annotationBanner': '注釈を追加: %{text}', 'featureEnabledTitle': '機能を有効化しました', 'featureEnabledMessage': '「%{flag}」機能が有効になりました。', 'unknownFlagTitle': '不明な機能フラグ', 'unknownFlagMessage': '機能フラグ「%{flag}」はこのバージョンのSensor Loggerではサポートされていません。'};
  566504:         r2[32] = r1;
  566505:         r1 = {'notVerifiedYet': 'まだ認証されていません', 'notVerifiedYetMessage': 'メールはまだ認証されていません。受信トレイのリンクをクリックしてから、もう一度お試しください。', 'upgradeStorage': 'ストレージをアップグレード', 'cloudStorage': 'クラウドストレージ', 'bannerDescription': 'Studies、Stories、およびバックアップをホストするための、Sensor Loggerのコンパニオンクラウドサービス。', 'cloudStorageDescription': 'Studies（参加者がアップロードした記録）、Stories、バックアップ、およびStreams（ご自身でアップロードした記録）を安全にホストします。', 'backups': 'バックアップ', 'enableBackups': 'バックアップを有効にする', 'enableBackupsDescription': '記録を自動的にバックアップし、後でウェブや別のデバイスでダウンロードできます。また、以前にバックアップされた記録をこのデバイスに再インポートすることもできます。', 'storageFull': 'ストレージが一杯です', 'storageFullMessage': 'クラウドストレージの上限に達しました。バックアップを有効にするには、ストレージサブスクリプションをアップグレードしてください。', 'emailNotVerified': 'メール未認証', 'emailNotVerifiedMessage': 'バックアップを有効にする前に、メールアドレスを認証してください。他のデバイスからバックアップにアクセスする際に、このメールアドレスを使用します。', 'checkingEmail': 'メールの認証状況を確認中...', 'verificationSent': '確認コードが %{email} に送信されました。受信トレイを確認し、以下の6桁のコードを入力して確認してください。', 'checkVerification': 'コードを確認', 'changeEmail': 'メール変更', 'emailForBackups': 'バックアップ用メールアドレス', 'enterEmail': 'メールアドレスを入力', 'sendVerification': '確認コードを送信', 'freshInstallInfo': 'すでに Sensor Logger を購入済みで、これが新規インストールの場合は、以前のバックアップを表示するために購入を復元する必要がある場合があります。', 'manageBackups': 'バックアップを管理', 'useMobileData': 'モバイルデータを使用', 'useMobileDataDescription': 'Wi-Fiが利用できない場合に、バックアップでのモバイルデータの使用を許可します。', 'missingEmail': 'メールアドレスがありません', 'missingEmailMessage': '最初にバックアップ用メールアドレスを入力してください。', 'accessBackupsOnWeb': 'メールアドレスを使用して sensorlogger.app/account にアクセスすると、どこからでも記録にアクセスできます。', 'connectedTo': '%{email} に接続済み', 'accessStreamsOnWeb': '各Streamは記録の詳細から管理できます。すべてのStreamを確認するには、メールアドレスでsensorlogger.app/accountにアクセスしてください。', 'viewStreamsOnline': 'すべてのStreamをオンラインで見る', 'accessBackupsOnWebFull': 'メールアドレスを使用して sensorlogger.app/account にアクセスすると、どこからでもオンラインで、API やエージェント経由で記録にアクセスできます。', 'verificationCode': '確認コード', 'enterVerificationCode': '6桁のコードを入力', 'invalidCode': '無効なコード', 'invalidCodeMessage': '有効な6桁の確認コードを入力してください。'};
  566506:         r2[33] = r1;
  566507:         r1 = {'downloadIncomplete': 'ダウンロードが不完全です。接続を確認して、もう一度お試しください。', 'fetchFailedTitle': 'バックアップを読み込めませんでした', 'fetchFailedSubtitle': '接続を確認し、更新をタップして再試行してください。', 'keepAppOpen': 'バックアップを完了するには Sensor Logger を開いたままにしてください。', 'wifiOnlyNote': 'バックアップは Wi-Fi 接続時のみアップロードされます。', 'waitingForWifi': 'モバイルデータ通信中のため、バックアップは一時停止しています。Wi-Fi に接続すると自動的に再開します。', 'waitingForConnection': 'インターネットに接続されていません。オンラインに戻ると、バックアップは自動的に再開します。', 'storageFull': 'クラウドストレージの空き容量が足りません。空き容量を作るかアップグレードするまで、バックアップは一時停止します。', 'sortOptions': null, 'downloadFailed': 'ダウンロード失敗', 'invalidLocalPath': 'バックアップのローカルパスが無効です。', 'genericDownloadError': '記録のダウンロード中にエラーが発生しました。', 'deleteBackup': 'バックアップを削除', 'deleteBackupConfirmation': 'クラウドから「%{name}」を完全に削除してもよろしいですか？この操作は取り消せません。', 'fromThisDevice': 'このデバイスから', 'fromAnotherDevice': '別のデバイスから', 'pendingUpload': 'アップロード待ち', 'quotaExceeded': 'ストレージ容量制限を超過', 'uploadingStatus': 'アップロード中...', 'syncingMetadata': 'メタデータを同期中', 'backedUp': 'バックアップ済み', 'activityQueue': 'アクティビティキュー', 'activityQueueWithCount': 'アクティビティキュー (%{count})', 'loadingBackups': 'バックアップを読み込み中', 'fetchingBackups': 'バックアップを取得中...', 'noBackupsFound': 'バックアップが見つかりません', 'noBackupsFoundSubtitle': 'アップロードされると、バックアップがここに表示されます。', 'backupsDisabled': 'バックアップが無効です', 'backupsDisabledSubtitle': '保留中のアップロードキューを表示し、記録を自動的に同期するには、「クラウド」タブでバックアップを有効にしてください。', 'everythingBackedUp': 'すべてバックアップ済み', 'everythingBackedUpSubtitle': 'すべてのローカル記録が正常にアップロードされ、同期されました。'};
  566508:         r3 = {'largest': 'サイズの大きい順', 'smallest': 'サイズの小さい順', 'thisDeviceFirst': 'このデバイスを優先', 'otherDevicesFirst': '他のデバイスを優先'};
  566509:         r1[8] = r3;
  566510:         r2[34] = r1;
  566511:         r1 = {'title': 'ヘルスチェック', 'locationTitle': 'バックグラウンドの位置情報', 'locationStatusAlways': '許可', 'locationStatusWarning': '制限あり', 'locationDescription': 'アプリがバックグラウンドでデータを記録するには、位置情報のアクセスを「常に許可」に設定する必要があります。', 'storageTitle': 'ストレージ', 'storageStatusOk': '十分', 'storageStatusWarning': '残りわずか', 'storageDescription': '長時間の記録セッションに十分な空き容量（2GB以上）がデバイスにあることを確認します。', 'batteryOptTitle': 'バッテリー最適化', 'batteryOptStatusOk': '制限なし', 'batteryOptStatusWarning': '最適化中', 'batteryOptDescription': 'バッテリー最適化を「制限なし」に設定すると、システムがバックグラウンドでの記録を途中で停止するのを防ぎます。', 'batteryTitle': 'バッテリー残量', 'batteryStatusOk': '良好', 'batteryStatusWarning': '低下', 'batteryStatusCharging': '充電中', 'batteryDescription': 'バッテリー残量が十分であることを確認するか、デバイスを電源に接続して連続動作を確保してください。', 'keepAwakeTitle': '画面のスリープ防止', 'keepAwakeDescription': '一部のセンサー（Bluetoothやカメラなど）は、継続的にデータを記録するために画面をアクティブにしておく必要があります。', 'keepAwakeStatusEnabled': '有効', 'keepAwakeStatusDisabled': '無効（必須）', 'keepAwakeStatusNotRequired': '無効（不要）', 'lowPowerTitle': '低電力モード', 'lowPowerDescription': '低電力モードはバックグラウンド処理やセンサーの記録を制限します。最適な結果を得るために、システム設定でオフにしてください。', 'lowPowerStatusOn': '有効', 'lowPowerStatusOff': '無効', 'fixButton': '修正', 'grantButton': '許可する', 'enableButton': '有効にする', 'openSettingsButton': '設定を開く', 'checking': '確認中...', 'unknown': '不明', 'freeSpace': '空き{{size}}'};
  566512:         r2[35] = r1;
  566513:         r1 = {'intro': 'スキルは、AI コーディングエージェントに Sensor Logger のデータの取得と読み込み、研究の実施、Bluetooth デコーダーの作成方法を教えます。', 'claudeCode': 'Claude Code では、両方のコマンドをこの順に実行してください。', 'otherAgents': 'Codex、Grok などのエージェントでは、このコマンドをコンピューターのターミナルで実行してください。'};
  566514:         r2[36] = r1;
  566515:         r1 = {'intro': '同じネットワークに接続されたコンピューターから記録を閲覧・ダウンロードできます。データはこのスマートフォンから直接コンピューターへ送られます。', 'start': 'ローカルサーバーを開始', 'stop': 'サーバーを停止', 'port': 'ポート', 'portPromptMessage': '%{min} から %{max} の間のポート番号を入力してください。', 'invalidPortTitle': '無効なポート', 'stats': '%{requests}件のリクエスト · %{sent} 送信済み · %{connections}件接続中', 'noWifi': 'このスマートフォンを Wi-Fi に接続するか、インターネット共有をオンにしてパソコンを接続してください。', 'address_wifi': 'Wi-Fi', 'address_hotspot': 'インターネット共有', 'address_usb': 'USB', 'address_ethernet': 'イーサネット', 'startError': 'サーバーを開始できませんでした。', 'stoppedInBackground': 'アプリがバックグラウンドに移動したため、サーバーは停止しました。', 'ipChanged': 'このスマートフォンのネットワークアドレスが変わりました。新しいリンクを取得するにはサーバーを再起動してください。', 'goodToKnow': '知っておくと便利', 'tipSameNetwork': 'コンピューターはこのスマートフォンと同じネットワークに接続されている必要があります。', 'tipPrivateLink': 'リンクにはプライベートコードが含まれます。サーバーを開始するたびに変わります。', 'tipForeground': '転送中はこの画面を開いたままにしてください。画面は自動的にオンのままになります。', 'tipIsolation': 'ゲスト用やオフィスのネットワークでは、デバイス同士の通信が制限されることがあります。その場合はこのスマートフォンのテザリングをご利用ください。', 'starting': '開始しています…'};
  566516:         r2[37] = r1;
  566517:         r1 = {'stop': '停止', 'staleTitle': '記録が停止した可能性があります', 'staleSubtitle': 'Sensor Loggerを開いて確認してください', 'timeLimitTitle': '8時間の上限に達しました', 'timeLimitSubtitle': 'Sensor Loggerを開いて記録の状態を確認してください'};
  566518:         r2[38] = r1;
  566519:         r1 = {'title': 'Stream', 'starting': 'Streamを開始中...', 'reconnecting': 'Streamを再接続中...', 'streaming': 'ストリーミング中', 'stopped': 'ストリーミングが停止しました', 'tapToManage': 'タップしてStreamを表示、共有、管理します。', 'stillSaving': '%{message} 記録は引き続きこのデバイスに保存されています。', 'manageTitle': 'Streamを管理', 'loadFailed': 'Streamを読み込めませんでした', 'missionControlInfo': '記録中は、任意のブラウザでMission Controlを開いてライブのStreamを監視・可視化できます。リンクを知っている人は誰でもデータを閲覧・利用できます。以前のリンクを無効にするにはリセットしてください。', 'openMissionControl': 'Mission Controlを開く', 'resetLink': 'リンクをリセット', 'resetLinkMessage': '現在のリンクを使っている人は、共有した相手も含めてアクセスできなくなります。その後、新しいリンクを共有できます。', 'reset': 'リセット', 'deleteStream': 'Streamを削除', 'deleteMessage': 'StreamとそのファイルをSensor Logger Cloudから完全に削除し、その分のストレージを解放します。このデバイス上の記録には影響しません。', 'deleteAfterEnd': 'このStreamは記録の終了後に削除できます。', 'storageFull': '停止：ストレージがいっぱいです。クラウドストレージがいっぱいになったため、このStreamは停止し、最後のファイルはクラウドに保存されませんでした。記録全体はこのデバイスに残っています。タップしてストレージを管理します。', 'quota': 'クラウドストレージがいっぱいのため、ストリーミングは停止しました。バックアップやStreamを削除して空き容量を作るか、サブスクリプションをアップグレードしてください。', 'quotaAtStart': 'クラウドストレージがいっぱいのため、この記録はストリーミングされていません。バックアップやStreamを削除して空き容量を作るか、サブスクリプションをアップグレードしてください。', 'studyQuota': 'この研究のクラウドストレージがいっぱいのため、ストリーミングは停止しました。調査員が空き容量を作ることができます。', 'studyStorageFull': '停止：ストレージがいっぱいです。この研究のクラウドストレージがいっぱいになったため、このStreamは停止し、最後のファイルはクラウドに保存されませんでした。記録全体はこのデバイスに残っています。調査員が空き容量を作ることができます。', 'tapToManageStorage': 'タップしてストレージを管理します。', 'storageAlmostFull': 'ストレージの空きがわずかです', 'storageAlmostFullMessage': 'クラウドストレージの%{percent}%を使用中です。いっぱいになるとストリーミングは停止しますが、記録は続きます。バックアップやStreamを削除して空き容量を作るか、サブスクリプションをアップグレードしてください。', 'bufferFull': 'Streamサーバーに接続できず、このデバイスのバッファがいっぱいのため、最も古いデータがStreamから破棄されています。記録には影響しません。', 'networkBlocked': 'このネットワークがStreamをブロックしています（Wi-Fiのログインページやファイアウォールなど）。データはこのデバイスにバッファされ、送信できるようになり次第送信されます。', 'cantReach': 'Streamサーバーに接続できません。データはこのデバイスにバッファされ、接続が回復したら送信されます。', 'rejected': 'Streamサーバーがデータを拒否しました（%{status}）。', 'unavailable': '現在ストリーミングは利用できません。', 'couldNotStart': 'ストリーミングを開始できませんでした。', 'cantReachServers': 'Sensor Loggerのサーバーに接続できません。', 'stillTrying': '%{reason} 再試行中です。その間、データはこのデバイスにバッファされます。', 'enabled': 'Stream 有効', 'requestFailed': 'Sensor Loggerに接続できませんでした。接続を確認して、もう一度お試しください。', 'linkFailed': 'このStreamのリンクを取得できませんでした。', 'resetFailed': 'このStreamのリンクをリセットできませんでした。', 'deleteFailed': 'このStreamを削除できませんでした。'};
  566520:         r2[39] = r1;
~~~

### Anchor: SSID
Occurrences: 55

First source locations: 342577, 526312, 526318, 526322, 526372, 526378, 526386, 526439, 565177, 565388, 565454, 565661, 565731, 565940, 566008, 566217, 566285, 566494, 566562, 566769, 566839, 567046, 567116, 567323, 567393, 567602, 567670, 567879, 567947, 568158

#### Match 1: line 342577 (near get (line 342564))

~~~text
  342571:         r1 = '[Filtered]';
  342572:         var _closure0_slot0 = r1;
  342573:         r1 = ['forwarded', '-ip', 'remote-', 'via', '-user'];
  342574:         var _closure0_slot1 = r1;
  342575:         r1 = ['auth', 'token', 'secret', 'session', 'password', 'passwd', 'pwd', 'key', 'jwt', 'bearer', 'sso', 'saml', 'csrf', 'xsrf', 'credentials', 'sid', 'identity', 'set-cookie', 'cookie'];
  342576:         var _closure0_slot2 = r1;
  342577:         r1 = ['.sid', 'sessid', 'remember', 'oidc', 'pkce', 'nonce', '__secure-', '__host-', 'awsalb', 'awselb', 'akamai', '__stripe', 'cognito', 'firebase', 'supabase', 'sb-', 'mfa', '2fa'];
  342578:         var _closure0_slot3 = r1;
  342579:         r0 = undefined;
  342580:         return r0;
  342581:     };
  342582:     r3 = r8.bind(r2)(r3, r7, r6);
  342583:     r8 = r0.__d;
  342584:     r7 = 952;
  342585:     r6 = [888, 859, 863];
  342586:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
  342587:         r3 = a1;
  342588:         r8 = a5;
  342589:         r1 = a6;
  342590:         r4 = function(a0, a1) { // Original name: initAndBind, environment: r2
  342591:             _fun9667: for(var _fun9667_ip = 0; ; ) switch(_fun9667_ip) {
  342592: case 0:
  342593:                 r4 = a1;
  342594:                 r1 = r4.debug;
  342595:                 r0 = true;
  342596:                 if(!(r1 === r0)) { _fun9667_ip = 68; continue _fun9667 }
  342597: case 17:
  342598:                 r1 = _closure0_slot1;
  342599:                 r3 = r1.DEBUG_BUILD;
  342600:                 r1 = _closure0_slot2;
  342601:                 if(r3) { _fun9667_ip = 53; continue _fun9667 }
  342602: case 33:
  342603:                 r5 = r1.consoleSandbox;
~~~

#### Match 2: line 526312 (near isSideLoadingEnabledAsync (line 526312))

~~~text
  526306:                 };
  526307:                 r1 = this;
  526308:                 r1 = r3.bind(r0)(r2, r1, r4);
  526309:                 return r1;
  526310:             };
  526311:             r5['isRootedExperimentalAsync'] = r4;
  526312:             r4 = async function() { // Original name: isSideLoadingEnabledAsync, environment: r2
  526313:                 r0 = undefined;
  526314:                 r1 = undefined;
  526315:                 r1 = arguments;
  526316:                 r4 = r1;
  526317:                 r3 = makeAsyncIterator;
  526318:                 r2 = function* () { // Original name: ?anon_0_isSideLoadingEnabledAsync, environment: r1
  526319:                     r0 = 0;
  526320:                     var _closure1_slot1 = r0;
  526321:                     var _closure1_slot0 = r0;
  526322:                     r1 = function* () { // Original name: ?anon_0_isSideLoadingEnabledAsync, environment: r1
  526323:                         _fun32479: for(var _fun32479_ip = 0; ; ) switch(_fun32479_ip) {
  526324: case 0:
  526325:                             r0 = _closure1_slot0;
  526326:                             r2 = r0;
  526327:                             r4 = 2;
  526328:                             if(!(r0 !== r4)) { _fun32479_ip = 295; continue _fun32479 }
  526329: case 20:
  526330:                             r0 = arguments[1];
  526331:                             r3 = arguments[0];
  526332:                             r5 = r2;
  526333:                             r6 = 3;
  526334:                             if(!(r5 !== r6)) { _fun32479_ip = 258; continue _fun32479 }
  526335: case 39: // try_start_0
  526336:                             r2 = r4;
  526337:                             _closure1_slot0 = r4;
  526338:                             r7 = _closure1_slot1;
~~~

#### Match 3: line 526318 (near ?anon_0_isSideLoadingEnabledAsync (line 526318))

~~~text
  526312:             r4 = async function() { // Original name: isSideLoadingEnabledAsync, environment: r2
  526313:                 r0 = undefined;
  526314:                 r1 = undefined;
  526315:                 r1 = arguments;
  526316:                 r4 = r1;
  526317:                 r3 = makeAsyncIterator;
  526318:                 r2 = function* () { // Original name: ?anon_0_isSideLoadingEnabledAsync, environment: r1
  526319:                     r0 = 0;
  526320:                     var _closure1_slot1 = r0;
  526321:                     var _closure1_slot0 = r0;
  526322:                     r1 = function* () { // Original name: ?anon_0_isSideLoadingEnabledAsync, environment: r1
  526323:                         _fun32479: for(var _fun32479_ip = 0; ; ) switch(_fun32479_ip) {
  526324: case 0:
  526325:                             r0 = _closure1_slot0;
  526326:                             r2 = r0;
  526327:                             r4 = 2;
  526328:                             if(!(r0 !== r4)) { _fun32479_ip = 295; continue _fun32479 }
  526329: case 20:
  526330:                             r0 = arguments[1];
  526331:                             r3 = arguments[0];
  526332:                             r5 = r2;
  526333:                             r6 = 3;
  526334:                             if(!(r5 !== r6)) { _fun32479_ip = 258; continue _fun32479 }
  526335: case 39: // try_start_0
  526336:                             r2 = r4;
  526337:                             _closure1_slot0 = r4;
  526338:                             r7 = _closure1_slot1;
  526339:                             r5 = 0;
  526340:                             if(!(r5 !== r7)) { _fun32479_ip = 114; continue _fun32479 }
  526341: case 56:
  526342:                             r5 = 1;
  526343:                             if(!(r3 !== r5)) { _fun32479_ip = 105; continue _fun32479 }
  526344: case 63:
~~~

#### Match 4: line 526322 (near ?anon_0_isSideLoadingEnabledAsync (line 526322))

~~~text
  526316:                 r4 = r1;
  526317:                 r3 = makeAsyncIterator;
  526318:                 r2 = function* () { // Original name: ?anon_0_isSideLoadingEnabledAsync, environment: r1
  526319:                     r0 = 0;
  526320:                     var _closure1_slot1 = r0;
  526321:                     var _closure1_slot0 = r0;
  526322:                     r1 = function* () { // Original name: ?anon_0_isSideLoadingEnabledAsync, environment: r1
  526323:                         _fun32479: for(var _fun32479_ip = 0; ; ) switch(_fun32479_ip) {
  526324: case 0:
  526325:                             r0 = _closure1_slot0;
  526326:                             r2 = r0;
  526327:                             r4 = 2;
  526328:                             if(!(r0 !== r4)) { _fun32479_ip = 295; continue _fun32479 }
  526329: case 20:
  526330:                             r0 = arguments[1];
  526331:                             r3 = arguments[0];
  526332:                             r5 = r2;
  526333:                             r6 = 3;
  526334:                             if(!(r5 !== r6)) { _fun32479_ip = 258; continue _fun32479 }
  526335: case 39: // try_start_0
  526336:                             r2 = r4;
  526337:                             _closure1_slot0 = r4;
  526338:                             r7 = _closure1_slot1;
  526339:                             r5 = 0;
  526340:                             if(!(r5 !== r7)) { _fun32479_ip = 114; continue _fun32479 }
  526341: case 56:
  526342:                             r5 = 1;
  526343:                             if(!(r3 !== r5)) { _fun32479_ip = 105; continue _fun32479 }
  526344: case 63:
  526345:                             if(!(r3 !== r4)) { _fun32479_ip = 86; continue _fun32479 }
  526346: case 67:
  526347:                             r2 = r6;
  526348:                             _closure1_slot0 = r6;
~~~

#### Match 5: line 526372 (near ?anon_0_isSideLoadingEnabledAsync (line 526322))

~~~text
  526366:                             if(!(r3 !== r5)) { _fun32479_ip = 238; continue _fun32479 }
  526367: case 121:
  526368:                             if(!(r3 !== r4)) { _fun32479_ip = 219; continue _fun32479 }
  526369: case 125:
  526370:                             r7 = _closure0_slot2;
  526371:                             r9 = r7.default;
  526372:                             r9 = r9.isSideLoadingEnabledAsync;
  526373:                             if(r9) { _fun32479_ip = 181; continue _fun32479 }
  526374: case 146:
  526375:                             r8 = _closure0_slot0;
  526376:                             r11 = r8.UnavailabilityError;
  526377:                             r9 = Object.create(r11.prototype);
  526378:                             r12 = 'isSideLoadingEnabledAsync';
  526379:                             r13 = 'expo-device';
  526380:                             r14 = r9;
  526381:                             r8 = new r15[r11](r14, r13, r12);
  526382:                             r8 = r8 instanceof Object ? r8 : r9;
  526383:                             throw r8;
  526384: case 181:
  526385:                             r8 = r7.default;
  526386:                             r7 = r8.isSideLoadingEnabledAsync;
  526387:                             r7 = r7.bind(r8)();
  526388:                             _closure1_slot1 = r5;
  526389:                             r2 = r5;
  526390:                             _closure1_slot0 = r5;
  526391: case 207: // try_end2
  526392:                             r5 = {'value': null, 'done': false};
  526393:                             r5[0] = r7;
  526394:                             return r5;
  526395: case 219: // try_start_3
  526396:                             r2 = r6;
  526397:                             _closure1_slot0 = r6;
  526398: case 226: // try_end3
~~~

### Anchor: capabilities
Occurrences: 11

First source locations: 565388, 567879, 568712, 1481774, 1481775, 1490656, 1490657, 1490659, 1491237, 1491238, 1491240

#### Match 1: line 565388 (near get (line 565066))

~~~text
  565382:         r3 = {'subtitle': 'Battery Temperature', 'description': 'Measures the battery temperature of the device.', 'frequency': 'Samples at 1Hz, not configurable.', 'units': 'Reports in celsius.'};
  565383:         r1[29] = r3;
  565384:         r3 = {'subtitle': 'Screen Brightness', 'description': "Measures the brightness of the device's screen. This is useful for determining if the screen is on or off. If auto-brightness is enabled, on supported devices, these values can also act as a proxy for the ambient brightness.", 'frequency': 'Samples at 1Hz, not configurable.', 'units': 'Reports in fraction, e.g. 0.5 is 50%.'};
  565385:         r1[30] = r3;
  565386:         r3 = {'subtitle': 'Type & Quality', 'description': "Reports information about the type of network connection and its quality. This includes the type of network (e.g. WiFi, cellular) and more. This could also be used as a proxy for the device's location, especially if the GPS sensor is not available.", 'frequency': 'Samples at 2Hz, not configurable.', 'units': 'Type can be one of none, unknown, cellular, wifi, bluetooth, ethernet, wimax, vpn or other. Strength is a number between 0 and 100. IP address is the external IP address. Can be IPv4 or IPv6. Frequency is the network frequency. For example, 2.4GHz will return 2457. Cellular generation can be one of 2g, 3g, 4g, 5g or null.'};
  565387:         r1[31] = r3;
  565388:         r3 = {'subtitle': 'Nearby Networks', 'description': 'Reports information about nearby WiFi networks. This includes the SSID & frequency.', 'frequency': 'Scans WiFi networks every 40 seconds.', 'units': 'SSID is the name of the WiFi network. BSSID is the MAC address. Frequency is the network frequency. For example, 2.4GHz will return 2457. Capabilities is a list of capabilities of the network. Level is the signal strength in dBm.'};
  565389:         r1[32] = r3;
  565390:         r3 = {'subtitle': 'Walk, Run, Drive', 'description': 'Tracks motion activity such as walking, running, cycling or driving since the start of the recording session. This is estimated by the operating system, not by Sensor Logger.', 'frequency': 'Event driven, meaning that new data is only recorded when there is a change in activity. Not configurable.', 'units': 'Activity type can be one of walking, running, cycling, automotive, stationary, tilting or unknown. Confidence can be one of low, medium, high or unknown.'};
  565391:         r1[33] = r3;
  565392:         r2[30] = r1;
  565393:         r1 = {'error': 'Error', 'invalidConfiguration': 'Invalid configuration: it has no sensor settings (sensorState).', 'sensorsUnavailable': 'Sensors Unavailable', 'sensorsUnavailableMessage': 'The following sensors are unavailable and were not set: %{sensors}.', 'incompleteRestoration': 'Incomplete Restoration', 'incompleteRestorationMessage': 'Some settings were not restored because the configuration contains features that are only available in the pro version. Please consider upgrading to the pro version to restore the full configuration.', 'feedback': 'Feedback', 'feedbackMessage': "We noticed that you have unsubscribed from Sensor Logger. We'd love to hear your feedback on how we can improve Sensor Logger. Would you like to provide feedback?", 'noThanks': 'No Thanks', 'provideFeedback': 'Provide Feedback', 'notificationPermissions': 'Notification Permissions Required', 'notificationPermissionsMessage': 'Notifications have been disabled, to re-enable they must be allowed in Settings.'};
  565394:         r2[31] = r1;
  565395:         r1 = {'annotationTitle': 'Annotation', 'notRecording': 'No active recording. Start a recording before annotating.', 'annotationBanner': 'Annotation Added: %{text}', 'featureEnabledTitle': 'Feature Enabled', 'featureEnabledMessage': "The '%{flag}' feature has been enabled.", 'unknownFlagTitle': 'Unknown Feature Flag', 'unknownFlagMessage': "The feature flag '%{flag}' is not supported by this version of Sensor Logger."};
  565396:         r2[32] = r1;
  565397:         r1 = {'notVerifiedYet': 'Not Verified Yet', 'notVerifiedYetMessage': 'Your email has not been verified yet. Click the link in your inbox first, then try again.', 'upgradeStorage': 'Upgrade Storage', 'cloudStorage': 'Cloud Storage', 'bannerDescription': 'A companion cloud service to Sensor Logger to host Studies, Stories & Backups.', 'cloudStorageDescription': 'Securely host your Studies (i.e. recordings your participants upload), Stories, Backups & Streams (i.e. recordings you upload yourself).', 'backups': 'Backups', 'enableBackups': 'Enable Backups', 'enableBackupsDescription': 'Automatically backup your recordings and download them later on the web or another device. You can also re-import previously backed up recordings onto this device.', 'storageFull': 'Storage Full', 'storageFullMessage': 'You have reached your cloud storage limit. Please upgrade your storage subscription to enable backups.', 'emailNotVerified': 'Email Not Verified', 'emailNotVerifiedMessage': 'Please verify your email address before enabling backups. You will use this email to access your backups from other devices.', 'checkingEmail': 'Checking email verification status...', 'verificationSent': 'Verification code sent to %{email}. Check your inbox and enter the 6-digit code below to verify.', 'checkVerification': 'Verify Code', 'changeEmail': 'Change Email', 'emailForBackups': 'Email For Backups', 'enterEmail': 'Enter your email', 'sendVerification': 'Send Verification Code', 'verificationCode': 'Verification Code', 'enterVerificationCode': 'Enter 6-digit code', 'invalidCode': 'Invalid Code', 'invalidCodeMessage': 'Please enter a valid 6-digit verification code.', 'freshInstallInfo': 'If you have already purchased Sensor Logger and this is a fresh install, you may need to restore your purchases to see your previous backups.', 'manageBackups': 'Manage Backups', 'useMobileData': 'Use Mobile Data', 'useMobileDataDescription': 'Allow backups to use mobile data when Wi-Fi is not available.', 'missingEmail': 'Missing Email', 'missingEmailMessage': 'Please enter a backup email address first.', 'accessBackupsOnWeb': 'Access your recordings anywhere by visiting sensorlogger.app/account with your email.', 'connectedTo': 'Connected to %{email}', 'accessStreamsOnWeb': "Manage each Stream from its recording's details, or see all your Streams by visiting sensorlogger.app/account with your email.", 'viewStreamsOnline': 'View All Streams Online', 'accessBackupsOnWebFull': 'Access your recordings anywhere online, via API or agent, by visiting sensorlogger.app/account with your email.'};
  565398:         r2[33] = r1;
  565399:         r1 = {'downloadIncomplete': 'Download incomplete. Please check your connection and try again.', 'fetchFailedTitle': 'Couldn’t Load Backups', 'fetchFailedSubtitle': 'Check your connection and tap refresh to try again.', 'keepAppOpen': 'Keep Sensor Logger open to finish backing up.', 'wifiOnlyNote': 'Backups only upload over Wi-Fi.', 'waitingForWifi': "You're on mobile data, so backups are paused. They'll resume automatically on Wi-Fi.", 'waitingForConnection': "No internet connection. Backups will resume automatically once you're back online.", 'storageFull': 'Not enough cloud storage. Backups are paused until you free up space or upgrade.', 'sortOptions': null, 'downloadFailed': 'Download Failed', 'invalidLocalPath': 'Invalid backup local path.', 'genericDownloadError': 'An error occurred while downloading the recording.', 'deleteBackup': 'Delete Backup', 'deleteBackupConfirmation': 'Are you sure you want to permanently delete "%{name}" from the cloud? This action cannot be undone.', 'fromThisDevice': 'From This Device', 'fromAnotherDevice': 'From Another Device', 'pendingUpload': 'Pending Upload', 'quotaExceeded': 'Storage Quota Exceeded', 'uploadingStatus': 'Uploading...', 'syncingMetadata': 'Syncing Metadata', 'backedUp': 'Backed Up', 'activityQueue': 'Activity Queue', 'activityQueueWithCount': 'Activity Queue (%{count})', 'loadingBackups': 'Loading Backups', 'fetchingBackups': 'Fetching your backups...', 'noBackupsFound': 'No Backups Found', 'noBackupsFoundSubtitle': 'Your backups will appear here once uploaded.', 'backupsDisabled': 'Backups Disabled', 'backupsDisabledSubtitle': 'Enable backups in the Cloud tab to see your pending upload queue and automatically sync recordings.', 'everythingBackedUp': 'Everything Backed Up', 'everythingBackedUpSubtitle': 'All your local recordings have been successfully uploaded and synced.'};
  565400:         r3 = {'largest': 'Largest', 'smallest': 'Smallest', 'thisDeviceFirst': 'This Device First', 'otherDevicesFirst': 'Other Devices First'};
  565401:         r1[8] = r3;
  565402:         r2[34] = r1;
  565403:         r1 = {'title': 'Health Check', 'locationTitle': 'Background Location', 'locationStatusAlways': 'Granted', 'locationStatusWarning': 'Restricted', 'locationDescription': "Location access must be set to 'Always Allow' for the app to record data while in the background.", 'storageTitle': 'Storage', 'storageStatusOk': 'Sufficient', 'storageStatusWarning': 'Low', 'storageDescription': 'Ensures there is enough space on your device (>2GB free) for long recording sessions.', 'batteryOptTitle': 'Battery Optimization', 'batteryOptStatusOk': 'Unrestricted', 'batteryOptStatusWarning': 'Optimized', 'batteryOptDescription': "Setting Battery Optimizations to 'Unrestricted' prevents the system from stopping recordings prematurely in the background.", 'batteryTitle': 'Battery Level', 'batteryStatusOk': 'Healthy', 'batteryStatusWarning': 'Low', 'batteryStatusCharging': 'Charging', 'batteryDescription': 'Ensure your battery level is high or plug in your device to ensure continuous operation.', 'keepAwakeTitle': 'Keep Screen Awake', 'keepAwakeDescription': 'Certain sensors (like Bluetooth and Camera) require the screen to remain active to log data continuously.', 'keepAwakeStatusEnabled': 'Enabled', 'keepAwakeStatusDisabled': 'Disabled (Required)', 'keepAwakeStatusNotRequired': 'Disabled (Not Required)', 'lowPowerTitle': 'Low Power Mode', 'lowPowerDescription': 'Low Power Mode restricts background processes and sensor logging. Turn it off in system settings for best results.', 'lowPowerStatusOn': 'Enabled', 'lowPowerStatusOff': 'Disabled', 'fixButton': 'Fix', 'grantButton': 'Grant', 'enableButton': 'Enable', 'openSettingsButton': 'Open Settings', 'checking': 'Checking...', 'unknown': 'Unknown', 'freeSpace': '{{size}} free'};
  565404:         r2[35] = r1;
  565405:         r1 = {'intro': 'Skills teach AI coding agents how to get and read your Sensor Logger data, run Studies and write Bluetooth decoders.', 'claudeCode': 'In Claude Code, run both commands in this order.', 'otherAgents': 'For Codex, Grok and other agents, run this command in a terminal on your computer.'};
  565406:         r2[36] = r1;
  565407:         r1 = {'intro': 'Browse and download your recordings from a computer on the same network. Data goes straight from this phone to your computer.', 'start': 'Start Local Server', 'stop': 'Stop Server', 'port': 'Port', 'portPromptMessage': 'Enter a port between %{min} and %{max}.', 'invalidPortTitle': 'Invalid Port', 'stats': '%{requests} Requests · %{sent} Sent · %{connections} Connected', 'noWifi': 'Connect this phone to Wi-Fi, or turn on its hotspot and connect your computer to it.', 'address_wifi': 'Wi-Fi', 'address_hotspot': 'Hotspot', 'address_usb': 'USB', 'address_ethernet': 'Ethernet', 'startError': 'Could not start the server.', 'stoppedInBackground': 'The server stopped when the app went to the background.', 'ipChanged': "This phone's network address changed. Restart the server for a new link.", 'goodToKnow': 'Good to Know', 'tipSameNetwork': 'Your computer must be on the same network as this phone.', 'tipPrivateLink': 'The link contains a private code. It changes every time you start the server.', 'tipForeground': 'Keep this screen open while transferring. The screen stays awake automatically.', 'tipIsolation': "Some guest and office networks stop devices talking to each other. Use this phone's hotspot instead.", 'starting': 'Starting…'};
  565408:         r2[37] = r1;
  565409:         r1 = {'stop': 'Stop', 'staleTitle': 'Recording May Have Stopped', 'staleSubtitle': 'Open Sensor Logger to check', 'timeLimitTitle': '8-Hour Limit Reached', 'timeLimitSubtitle': 'Open Sensor Logger to confirm recording status'};
  565410:         r2[38] = r1;
  565411:         r1 = {'title': 'Stream', 'starting': 'Starting Stream...', 'reconnecting': 'Stream Reconnecting...', 'streaming': 'Streaming', 'stopped': 'Streaming Stopped', 'tapToManage': 'Tap to view, share or manage the Stream.', 'stillSaving': '%{message} Your recording is still being saved on this device.', 'manageTitle': 'Manage Stream', 'loadFailed': "Couldn't Load Stream", 'missionControlInfo': 'Monitor and visualise the live Stream in Mission Control, in any browser, while the recording is active. Anyone with the link can view and access the data. Reset to revoke the previous link.', 'openMissionControl': 'Open Mission Control', 'resetLink': 'Reset Link', 'resetLinkMessage': "Anyone using the current link, including people you've shared it with, will lose access. You can then share the new link.", 'reset': 'Reset', 'deleteStream': 'Delete Stream', 'deleteMessage': 'This permanently deletes the Stream and its files from Sensor Logger Cloud, and frees up that storage. The recording on this device is not affected.', 'deleteAfterEnd': 'You can delete this Stream once the recording has ended.', 'storageFull': "Stopped: storage full. Your cloud storage filled up, so this Stream stopped and its last file wasn't saved to the cloud. The full recording is still on this device. Tap to manage storage.", 'quota': 'Your cloud storage is full, so streaming has stopped. Free up space by deleting backups or Streams, or upgrade your subscription.', 'quotaAtStart': "Your cloud storage is full, so this recording isn't being streamed. Free up space by deleting backups or Streams, or upgrade your subscription.", 'studyQuota': "This Study's cloud storage is full, so streaming has stopped. The investigator can free up space.", 'studyStorageFull': "Stopped: storage full. This Study's cloud storage filled up, so this Stream stopped and its last file wasn't saved to the cloud. The full recording is still on this device. The investigator can free up space.", 'tapToManageStorage': 'Tap to manage storage.', 'storageAlmostFull': 'Storage Almost Full', 'storageAlmostFullMessage': 'Your cloud storage is %{percent}% full. If it fills up, streaming stops but your recording continues. Free up space by deleting backups or Streams, or upgrade your subscription.', 'bufferFull': "Can't reach the Stream server and this device's buffer is full, so the oldest data is being dropped from the Stream. Your recording is unaffected.", 'networkBlocked': 'This network is blocking the Stream (for example a Wi-Fi login page or firewall). Data is buffered on this device and will be sent when it can.', 'cantReach': "Can't reach the Stream server. Data is buffered on this device and will be sent when the connection returns.", 'rejected': 'The Stream server rejected the data (%{status}).', 'unavailable': "Streaming isn't available right now.", 'couldNotStart': 'Streaming could not be started.', 'cantReachServers': "Can't reach Sensor Logger's servers.", 'stillTrying': '%{reason} Still trying; data is buffered on this device meanwhile.', 'enabled': 'Stream Enabled', 'requestFailed': "Couldn't reach Sensor Logger. Check your connection and try again.", 'linkFailed': 'Could not get the link for this Stream.', 'resetFailed': 'Could not reset the link for this Stream.', 'deleteFailed': 'Could not delete this Stream.'};
  565412:         r2[39] = r1;
  565413:         r1 = {'title': 'Select Emoji', 'categories': null};
  565414:         r3 = {'sensors': 'Sensors, Activities & Motion', 'smileys': 'Smileys & Emotion', 'people': 'People & Body', 'animals': 'Animals & Nature', 'food': 'Food & Drink', 'travel': 'Travel & Places', 'activities': 'Activities', 'objects': 'Objects', 'symbols': 'Symbols', 'flags': 'Flags'};
~~~

#### Match 2: line 567879 (near no nearby Original name marker)

~~~text
  567873:         r3 = {'subtitle': 'बैटरी तापमान', 'description': 'डिवाइस की बैटरी के तापमान को मापता है।', 'frequency': '1Hz पर नमूना लेता है, कॉन्फ़िगर करने योग्य नहीं है।', 'units': 'सेल्सियस में रिपोर्ट।'};
  567874:         r1[28] = r3;
  567875:         r3 = {'subtitle': 'स्क्रीन की चमक', 'description': 'डिवाइस की स्क्रीन की चमक को मापता है। यह यह निर्धारित करने के लिए उपयोगी है कि स्क्रीन चालू है या बंद। यदि ऑटो-ब्राइटनेस सक्षम है, तो समर्थित उपकरणों पर, ये मान परिवेशी चमक के प्रतिनिधि के रूप में भी कार्य कर सकते हैं।', 'frequency': '1Hz पर नमूना लेता है, कॉन्फ़िगर करने योग्य नहीं है।', 'units': 'अंश में रिपोर्ट करता है, उदाहरण के लिए 0.5 का मतलब 50% है।'};
  567876:         r1[29] = r3;
  567877:         r3 = {'subtitle': 'नेटवर्क प्रकार और गुणवत्ता', 'description': 'नेटवर्क कनेक्शन के प्रकार और उसकी गुणवत्ता के बारे में जानकारी रिपोर्ट करता है। इसमें नेटवर्क का प्रकार (जैसे WiFi, सेलुलर) और बहुत कुछ शामिल है। इसका उपयोग डिवाइस के स्थान के प्रतिनिधि के रूप में भी किया जा सकता है, खासकर यदि GPS सेंसर उपलब्ध नहीं है।', 'frequency': '2Hz पर नमूना लेता है, कॉन्फ़िगर करने योग्य नहीं है।', 'units': 'प्रकार none, unknown, cellular, wifi, bluetooth, ethernet, wimax, vpn या other में से एक हो सकता है। शक्ति 0 और 100 के बीच की संख्या है। IP पता बाहरी IP पता है। IPv4 या IPv6 हो सकता है। फ्रीक्वेंसी नेटवर्क फ्रीक्वेंसी है। उदाहरण के लिए, 2.4GHz 2457 लौटाएगा। सेलुलर पीढ़ी 2g, 3g, 4g, 5g या null में से एक हो सकती है।'};
  567878:         r1[30] = r3;
  567879:         r3 = {'subtitle': 'नजदीकी नेटवर्क', 'description': 'नजदीकी WiFi नेटवर्क के बारे में जानकारी रिपोर्ट करता है। इसमें SSID और फ्रीक्वेंसी शामिल है।', 'frequency': 'हर 40 सेकंड में WiFi नेटवर्क को स्कैन करता है।', 'units': 'SSID WiFi नेटवर्क का नाम है। BSSID MAC पता है। फ्रीक्वेंसी नेटवर्क फ्रीक्वेंसी है। उदाहरण के लिए, 2.4GHz 2457 लौटाएगा। Capabilities नेटवर्क की क्षमताओं की एक सूची है। Level dBm में सिग्नल शक्ति है।'};
  567880:         r1[31] = r3;
  567881:         r3 = {'subtitle': 'चलना, दौड़ना, गाड़ी चलाना', 'description': 'रिकॉर्डिंग सत्र की शुरुआत से चलने, दौड़ने, साइकिल चलाने या गाड़ी चलाने जैसी गति गतिविधि को ट्रैक करता है। यह ऑपरेटिंग सिस्टम द्वारा अनुमानित है, Sensor Logger द्वारा नहीं।', 'frequency': 'इवेंट संचालित (Event driven), जिसका अर्थ है कि नया डेटा तभी रिकॉर्ड किया जाता है जब गतिविधि में कोई परिवर्तन होता है। कॉन्फ़िगर करने योग्य नहीं है।', 'units': 'गतिविधि प्रकार walking, running, cycling, automotive, stationary, tilting या unknown में से एक हो सकता है। कॉन्फिडेंस low, medium, high या unknown में से एक हो सकता है।'};
  567882:         r1[32] = r3;
  567883:         r3 = {'subtitle': 'सभी पास के डिवाइस', 'description': 'Bluetooth एक वायरलेस तकनीक मानक है जिसका उपयोग छोटी दूरी पर स्थिर और मोबाइल डिवाइस के बीच डेटा का आदान-प्रदान करने के लिए किया जाता है।', 'frequency': 'Bluetooth डिवाइस पर निर्भर करता है, आमतौर पर जितनी बार डिवाइस खुद को विज्ञापित करता है।', 'units': 'प्राप्त सिग्नल शक्ति संकेतक (RSSI) dBm में मापा जाता है। एक बड़ा नकारात्मक मान कमजोर सिग्नल को इंगित करता है। निर्माता डेटा अधिकतम संगतता के लिए कच्चे रूप में लॉग किया जाता है। आपको इसे स्वयं डीकोड करना होगा।', 'warning': 'Bluetooth डेटा केवल तब रिकॉर्ड किया जाता है जब ऐप खुला हो और स्क्रीन चालू हो। कुछ जानकारी केवल आपके फोन के साथ पेयर किए गए Bluetooth डिवाइस से उपलब्ध है। नामों में सभी कॉमा को डैश से बदल दिया जाता है; CSV निर्यात में, कॉमा से अलग की गई सूचियों को पाइप से सीमांकित किया जाता है।', 'configuration': 'Bluetooth कॉन्फ़िगरेशन', 'deviceDescription': '%{name} एक निकटवर्ती Bluetooth डिवाइस है। यह डिवाइस %{connectableStatus}। पूर्ण डिवाइस ID %{id} है।', 'thisDevice': 'यह', 'connectable': 'कनेक्ट करने योग्य है', 'notConnectable': 'कनेक्ट करने योग्य नहीं है', 'deviceWarning': 'Bluetooth डेटा केवल तभी रिकॉर्ड किया जाता है जब ऐप खुला हो और स्क्रीन चालू हो। अधिक जानकारी जैसे नाम देखने के लिए आपको अपने फ़ोन की सेटिंग्स में इस डिवाइस को पेयर करना पड़ सकता है। नामों में सभी अल्पविरामों को डैश से बदल दिया जाता है; CSV निर्यात में, अल्पविराम से अलग की गई सूचियों को पाइप से सीमांकित किया जाता है।', 'statusActive': 'सक्रिय', 'statusIdle': 'निष्क्रिय', 'statusOffline': 'ऑफ़लाइन', 'missingPermissions': 'अनुमतियाँ अनुपलब्ध', 'bluetoothPermissionMessage': 'इस सुविधा का उपयोग करने के लिए आपको सेटिंग्स में Bluetooth अनुमतियाँ प्रदान करनी होंगी।'};
  567884:         r1[33] = r3;
  567885:         r2[30] = r1;
  567886:         r1 = {'error': 'त्रुटि', 'invalidConfiguration': 'अमान्य कॉन्फ़िगरेशन: इसमें कोई सेंसर सेटिंग नहीं है (sensorState)।', 'sensorsUnavailable': 'सेंसर अनुपलब्ध', 'sensorsUnavailableMessage': 'निम्नलिखित सेंसर अनुपलब्ध हैं और सेट नहीं किए गए थे: %{sensors}।', 'incompleteRestoration': 'अपूर्ण बहाली', 'incompleteRestorationMessage': 'कुछ सेटिंग्स पुनर्स्थापित नहीं की गईं क्योंकि कॉन्फ़िगरेशन में ऐसी विशेषताएं शामिल हैं जो केवल प्रो संस्करण में उपलब्ध हैं। कृपया पूर्ण कॉन्फ़िगरेशन को पुनर्स्थापित करने के लिए प्रो संस्करण में अपग्रेड करने पर विचार करें।', 'feedback': 'फीडबैक', 'feedbackMessage': 'हमने देखा कि आपने Sensor Logger की सदस्यता समाप्त कर दी है। हम यह जानना चाहेंगे कि हम Sensor Logger को कैसे बेहतर बना सकते हैं। क्या आप फीडबैक देना चाहेंगे?', 'noThanks': 'नहीं, धन्यवाद', 'provideFeedback': 'फीडबैक दें', 'notificationPermissions': 'सूचना अनुमति आवश्यक है', 'notificationPermissionsMessage': 'सूचनाएं बंद हैं। उन्हें फिर से चालू करने के लिए, सेटिंग्स में उन्हें अनुमति दें।'};
  567887:         r2[31] = r1;
  567888:         r1 = {'annotationTitle': 'एनोटेशन', 'notRecording': 'कोई सक्रिय रिकॉर्ड नहीं। एनोटेट करने से पहले रिकॉर्ड शुरू करें।', 'annotationBanner': 'एनोटेशन जोड़ा गया: %{text}', 'featureEnabledTitle': 'सुविधा सक्षम की गई', 'featureEnabledMessage': "'%{flag}' सुविधा सक्षम कर दी गई है।", 'unknownFlagTitle': 'अज्ञात फ़ीचर फ़्लैग', 'unknownFlagMessage': "फ़ीचर फ़्लैग '%{flag}' Sensor Logger के इस संस्करण में समर्थित नहीं है।"};
  567889:         r2[32] = r1;
  567890:         r1 = {'notVerifiedYet': 'अभी सत्यापित नहीं', 'notVerifiedYetMessage': 'आपका ईमेल अभी सत्यापित नहीं हुआ है। पहले अपने इनबॉक्स में लिंक पर क्लिक करें, फिर दोबारा कोशिश करें।', 'upgradeStorage': 'स्टोरेज अपग्रेड करें', 'cloudStorage': 'क्लाउड स्टोरेज', 'bannerDescription': 'Studies, Stories और बैकअप को होस्ट करने के लिए Sensor Logger की एक साथी क्लाउड सेवा।', 'cloudStorageDescription': 'अपने Studies (यानी वे रिकॉर्डिंग जो आपके प्रतिभागी अपलोड करते हैं), Stories, बैकअप और Streams (यानी वे रिकॉर्डिंग जो आप स्वयं अपलोड करते हैं) को सुरक्षित रूप से होस्ट करें।', 'backups': 'बैकअप', 'enableBackups': 'बैकअप सक्षम करें', 'enableBackupsDescription': 'अपनी रिकॉर्डिंग का स्वचालित रूप से बैकअप लें और उन्हें बाद में वेब या किसी अन्य डिवाइस पर डाउनलोड करें। आप इस डिवाइस पर पहले से बैकअप ली गई रिकॉर्डिंग को फिर से इम्पोर्ट भी कर सकते हैं।', 'storageFull': 'स्टोरेज फुल', 'storageFullMessage': 'आप अपनी क्लाउड स्टोरेज सीमा तक पहुँच चुके हैं। कृपया बैकअप सक्षम करने के लिए अपनी स्टोरेज सदस्यता को अपग्रेड करें।', 'emailNotVerified': 'ईमेल सत्यापित नहीं है', 'emailNotVerifiedMessage': 'कृपया बैकअप सक्षम करने से पहले अपना ईमेल पता सत्यापित करें। आप अन्य डिवाइस से अपने बैकअप तक पहुँचने के लिए इस ईमेल का उपयोग करेंगे।', 'checkingEmail': 'ईमेल सत्यापन स्थिति की जाँच की जा रही है...', 'verificationSent': 'सत्यापन कोड %{email} पर भेजा गया। कृपया अपना इनबॉक्स जांचें और सत्यापित करने के लिए नीचे 6-अंकीय कोड दर्ज करें।', 'checkVerification': 'कोड सत्यापित करें', 'changeEmail': 'ईमेल बदलें', 'emailForBackups': 'बैकअप के लिए ईमेल', 'enterEmail': 'अपना ईमेल दर्ज करें', 'sendVerification': 'सत्यापन कोड भेजें', 'freshInstallInfo': 'यदि आपने पहले ही Sensor Logger खरीदा है और यह एक नया इंस्टॉलेशन है, तो आपको अपने पिछले बैकअप देखने के लिए अपनी खरीदारी को रीस्टोर करने की आवश्यकता हो सकती है।', 'manageBackups': 'बैकअप प्रबंधित करें', 'useMobileData': 'मोबाइल डेटा का उपयोग करें', 'useMobileDataDescription': 'वाई-फ़ाई उपलब्ध न होने पर बैकअप को मोबाइल डेटा का उपयोग करने की अनुमति दें।', 'missingEmail': 'ईमेल गायब है', 'missingEmailMessage': 'कृपया पहले एक बैकअप ईमेल पता दर्ज करें।', 'accessBackupsOnWeb': 'अपने ईमेल के साथ sensorlogger.app/account पर जाकर कहीं भी अपनी रिकॉर्डिंग एक्सेस करें।', 'connectedTo': '%{email} से कनेक्टेड', 'accessStreamsOnWeb': 'हर Stream को उसकी रिकॉर्डिंग के विवरण से प्रबंधित करें, या अपने ईमेल के साथ sensorlogger.app/account पर जाकर अपने सभी Streams देखें।', 'viewStreamsOnline': 'सभी Streams ऑनलाइन देखें', 'accessBackupsOnWebFull': 'अपने ईमेल के साथ sensorlogger.app/account पर जाकर कहीं भी ऑनलाइन, API या एजेंट के माध्यम से अपनी रिकॉर्डिंग एक्सेस करें।', 'verificationCode': 'सत्यापन कोड', 'enterVerificationCode': '6-अंकीय कोड दर्ज करें', 'invalidCode': 'अमान्य कोड', 'invalidCodeMessage': 'कृपया एक मान्य 6-अंकीय सत्यापन कोड दर्ज करें।'};
  567891:         r2[33] = r1;
  567892:         r1 = {'downloadIncomplete': 'डाउनलोड अधूरा है। कृपया अपना कनेक्शन जांचें और फिर से कोशिश करें।', 'fetchFailedTitle': 'बैकअप लोड नहीं हो सके', 'fetchFailedSubtitle': 'अपना कनेक्शन जांचें और पुनः प्रयास के लिए रिफ़्रेश पर टैप करें।', 'keepAppOpen': 'बैकअप पूरा करने के लिए Sensor Logger को खुला रखें।', 'wifiOnlyNote': 'बैकअप केवल Wi-Fi पर अपलोड होते हैं।', 'waitingForWifi': 'आप मोबाइल डेटा पर हैं, इसलिए बैकअप रुका हुआ है। Wi-Fi पर यह अपने आप फिर से शुरू हो जाएगा।', 'waitingForConnection': 'कोई इंटरनेट कनेक्शन नहीं है। ऑनलाइन होते ही बैकअप अपने आप फिर से शुरू हो जाएगा।', 'storageFull': 'क्लाउड स्टोरेज पर्याप्त नहीं है। जब तक आप जगह खाली नहीं करते या अपग्रेड नहीं करते, बैकअप रुके रहेंगे।', 'sortOptions': null, 'downloadFailed': 'डाउनलोड विफल', 'invalidLocalPath': 'बैकअप का स्थानीय पथ अमान्य है।', 'genericDownloadError': 'रिकॉर्डिंग डाउनलोड करते समय एक त्रुटि हुई।', 'deleteBackup': 'बैकअप हटाएं', 'deleteBackupConfirmation': 'क्या आप वाकई क्लाउड से "%{name}" को स्थायी रूप से हटाना चाहते हैं? यह क्रिया पूर्ववत नहीं की जा सकती।', 'fromThisDevice': 'इस डिवाइस से', 'fromAnotherDevice': 'दूसरे डिवाइस से', 'pendingUpload': 'लंबित अपलोड', 'quotaExceeded': 'स्टोरेज सीमा समाप्त', 'uploadingStatus': 'अपलोड हो रहा है...', 'syncingMetadata': 'मेटाडेटा सिंक किया जा रहा है', 'backedUp': 'बैकअप लिया गया', 'activityQueue': 'गतिविधि कतार', 'activityQueueWithCount': 'गतिविधि कतार (%{count})', 'loadingBackups': 'बैकअप लोड हो रहा है', 'fetchingBackups': 'आपके बैकअप प्राप्त किए जा रहे हैं...', 'noBackupsFound': 'कोई बैकअप नहीं मिला', 'noBackupsFoundSubtitle': 'अपलोड होने के बाद आपके बैकअप यहाँ दिखाई देंगे।', 'backupsDisabled': 'बैकअप अक्षम है', 'backupsDisabledSubtitle': 'अपनी लंबित अपलोड कतार देखने और रिकॉर्डिंग को स्वचालित रूप से सिंक करने के लिए क्लाउड टैब में बैकअप सक्षम करें।', 'everythingBackedUp': 'सभी बैकअप ले लिए गए हैं', 'everythingBackedUpSubtitle': 'आपकी सभी स्थानीय रिकॉर्डिंग सफलतापूर्वक अपलोड और सिंक कर दी गई हैं।'};
  567893:         r3 = {'largest': 'सबसे बड़ा', 'smallest': 'सबसे छोटा', 'thisDeviceFirst': 'यह डिवाइस पहले', 'otherDevicesFirst': 'अन्य डिवाइस पहले'};
  567894:         r1[8] = r3;
  567895:         r2[34] = r1;
  567896:         r1 = {'title': 'हेल्थ चेक', 'locationTitle': 'बैकग्राउंड लोकेशन', 'locationStatusAlways': 'स्वीकृत', 'locationStatusWarning': 'प्रतिबंधित', 'locationDescription': "बैकग्राउंड में डेटा रिकॉर्ड करने के लिए स्थान पहुंच को 'हमेशा अनुमति दें' पर सेट किया जाना चाहिए।", 'storageTitle': 'स्टोरेज', 'storageStatusOk': 'पर्याप्त', 'storageStatusWarning': 'कम', 'storageDescription': 'सुनिश्चित करता है कि लंबे रिकॉर्डिंग सत्रों के लिए आपके डिवाइस पर पर्याप्त स्थान (>2GB खाली) है।', 'batteryOptTitle': 'बैटरी ऑप्टिमाइज़ेशन', 'batteryOptStatusOk': 'अप्रतिबंधित', 'batteryOptStatusWarning': 'ऑप्टिमाइज़्ड', 'batteryOptDescription': "बैटरी ऑप्टिमाइज़ेशन को 'अप्रतिबंधित' पर सेट करने से सिस्टम बैकग्राउंड में रिकॉर्डिंग को समय से पहले रोकने से बचता है।", 'batteryTitle': 'बैटरी स्तर', 'batteryStatusOk': 'अच्छा', 'batteryStatusWarning': 'कम', 'batteryStatusCharging': 'चार्ज हो रहा है', 'batteryDescription': 'सुनिश्चित करें कि आपका बैटरी स्तर उच्च है या निरंतर संचालन सुनिश्चित करने के लिए अपने डिवाइस को प्लग इन करें।', 'keepAwakeTitle': 'स्क्रीन चालू रखें', 'keepAwakeDescription': 'डेटा रिकॉर्ड करने के लिए कुछ सेंसर (जैसे ब्लूटूथ और कैमरा) को स्क्रीन को सक्रिय रखने की आवश्यकता होती है।', 'keepAwakeStatusEnabled': 'सक्षम', 'keepAwakeStatusDisabled': 'अक्षम (आवश्यक)', 'keepAwakeStatusNotRequired': 'अक्षम (आवश्यक नहीं)', 'lowPowerTitle': 'लो पावर मोड', 'lowPowerDescription': 'लो पावर मोड बैकग्राउंड प्रक्रियाओं और सेंसर लॉगिंग को प्रतिबंधित करता है। सर्वोत्तम परिणामों के लिए इसे सिस्टम सेटिंग्स में बंद करें।', 'lowPowerStatusOn': 'सक्षम', 'lowPowerStatusOff': 'अक्षम', 'fixButton': 'ठीक करें', 'grantButton': 'अनुमति दें', 'enableButton': 'सक्षम करें', 'openSettingsButton': 'सेटिंग्स खोलें', 'checking': 'जाँच की जा रही है...', 'unknown': 'अज्ञात', 'freeSpace': '{{size}} खाली'};
  567897:         r2[35] = r1;
  567898:         r1 = {'intro': 'स्किल्स AI कोडिंग एजेंट को आपका Sensor Logger डेटा प्राप्त करना और पढ़ना, अध्ययन चलाना और Bluetooth डिकोडर लिखना सिखाती हैं।', 'claudeCode': 'Claude Code में, दोनों कमांड इसी क्रम में चलाएँ।', 'otherAgents': 'Codex, Grok और अन्य एजेंट के लिए, यह कमांड अपने कंप्यूटर के टर्मिनल में चलाएँ।'};
  567899:         r2[36] = r1;
  567900:         r1 = {'intro': 'उसी नेटवर्क पर मौजूद कंप्यूटर से अपने रिकॉर्ड ब्राउज़ और डाउनलोड करें। डेटा सीधे इस फ़ोन से आपके कंप्यूटर तक जाता है।', 'start': 'लोकल सर्वर शुरू करें', 'stop': 'सर्वर बंद करें', 'port': 'पोर्ट', 'portPromptMessage': '%{min} और %{max} के बीच एक पोर्ट दर्ज करें।', 'invalidPortTitle': 'अमान्य पोर्ट', 'stats': '%{requests} अनुरोध · %{sent} भेजा गया · %{connections} कनेक्टेड', 'noWifi': 'इस फ़ोन को Wi-Fi से कनेक्ट करें, या इसका हॉटस्पॉट चालू करके अपना कंप्यूटर उससे कनेक्ट करें।', 'address_wifi': 'Wi-Fi', 'address_hotspot': 'हॉटस्पॉट', 'address_usb': 'USB', 'address_ethernet': 'ईथरनेट', 'startError': 'सर्वर शुरू नहीं हो सका।', 'stoppedInBackground': 'ऐप बैकग्राउंड में जाने पर सर्वर बंद हो गया।', 'ipChanged': 'इस फ़ोन का नेटवर्क पता बदल गया। नया लिंक पाने के लिए सर्वर फिर से शुरू करें।', 'goodToKnow': 'जानने योग्य बातें', 'tipSameNetwork': 'आपका कंप्यूटर इस फ़ोन के समान नेटवर्क पर होना चाहिए।', 'tipPrivateLink': 'लिंक में एक निजी कोड होता है। हर बार सर्वर शुरू करने पर यह बदल जाता है।', 'tipForeground': 'ट्रांसफ़र के दौरान इस स्क्रीन को खुला रखें। स्क्रीन अपने आप चालू रहती है।', 'tipIsolation': 'कुछ गेस्ट और ऑफ़िस नेटवर्क डिवाइसों को आपस में बात करने से रोकते हैं। इसके बजाय इस फ़ोन का हॉटस्पॉट इस्तेमाल करें।', 'starting': 'शुरू हो रहा है…'};
  567901:         r2[37] = r1;
  567902:         r1 = {'stop': 'रोकें', 'staleTitle': 'रिकॉर्डिंग शायद रुक गई है', 'staleSubtitle': 'जाँचने के लिए Sensor Logger खोलें', 'timeLimitTitle': '8 घंटे की सीमा पूरी हुई', 'timeLimitSubtitle': 'रिकॉर्डिंग की स्थिति जाँचने के लिए Sensor Logger खोलें'};
  567903:         r2[38] = r1;
  567904:         r1 = {'title': 'Stream', 'starting': 'Stream शुरू हो रहा है...', 'reconnecting': 'Stream फिर से कनेक्ट हो रहा है...', 'streaming': 'स्ट्रीमिंग हो रही है', 'stopped': 'स्ट्रीमिंग रुक गई', 'tapToManage': 'Stream देखने, शेयर करने या प्रबंधित करने के लिए टैप करें।', 'stillSaving': '%{message} आपकी रिकॉर्डिंग अब भी इस डिवाइस पर सेव हो रही है।', 'manageTitle': 'Stream प्रबंधित करें', 'loadFailed': 'Stream लोड नहीं हो सका', 'missionControlInfo': 'रिकॉर्डिंग चालू रहने तक किसी भी ब्राउज़र में Mission Control पर लाइव Stream देखें और उसका विज़ुअलाइज़ेशन करें। लिंक वाला कोई भी व्यक्ति डेटा देख और एक्सेस कर सकता है। पिछले लिंक की पहुँच हटाने के लिए उसे रीसेट करें।', 'openMissionControl': 'Mission Control खोलें', 'resetLink': 'लिंक रीसेट करें', 'resetLinkMessage': 'मौजूदा लिंक इस्तेमाल करने वाले सभी लोग, जिनमें वे लोग भी शामिल हैं जिनके साथ आपने इसे शेयर किया है, पहुँच खो देंगे। इसके बाद आप नया लिंक शेयर कर सकते हैं।', 'reset': 'रीसेट करें', 'deleteStream': 'Stream हटाएं', 'deleteMessage': 'इससे Stream और उसकी फ़ाइलें Sensor Logger Cloud से हमेशा के लिए हट जाएंगी और वह स्टोरेज खाली हो जाएगा। इस डिवाइस पर मौजूद रिकॉर्डिंग पर कोई असर नहीं पड़ेगा।', 'deleteAfterEnd': 'रिकॉर्डिंग खत्म होने के बाद आप यह Stream हटा सकते हैं।', 'storageFull': 'रुका हुआ: स्टोरेज भर गया। आपका क्लाउड स्टोरेज भर गया, इसलिए यह Stream रुक गया और इसकी आख़िरी फ़ाइल क्लाउड में सेव नहीं हुई। पूरी रिकॉर्डिंग अब भी इस डिवाइस पर है। स्टोरेज प्रबंधित करने के लिए टैप करें।', 'quota': 'आपका क्लाउड स्टोरेज भर गया है, इसलिए स्ट्रीमिंग रुक गई है। बैकअप या Streams हटाकर जगह खाली करें, या अपनी सदस्यता अपग्रेड करें।', 'quotaAtStart': 'आपका क्लाउड स्टोरेज भर गया है, इसलिए यह रिकॉर्डिंग स्ट्रीम नहीं हो रही है। बैकअप या Streams हटाकर जगह खाली करें, या अपनी सदस्यता अपग्रेड करें।', 'studyQuota': 'इस अध्ययन का क्लाउड स्टोरेज भर गया है, इसलिए स्ट्रीमिंग रुक गई है। अन्वेषक जगह खाली कर सकते हैं।', 'studyStorageFull': 'रुका हुआ: स्टोरेज भर गया। इस अध्ययन का क्लाउड स्टोरेज भर गया, इसलिए यह Stream रुक गया और इसकी आख़िरी फ़ाइल क्लाउड में सेव नहीं हुई। पूरी रिकॉर्डिंग अब भी इस डिवाइस पर है। अन्वेषक जगह खाली कर सकते हैं।', 'tapToManageStorage': 'स्टोरेज प्रबंधित करने के लिए टैप करें।', 'storageAlmostFull': 'स्टोरेज लगभग भर गया', 'storageAlmostFullMessage': 'आपका क्लाउड स्टोरेज %{percent}% भर चुका है। भर जाने पर स्ट्रीमिंग रुक जाती है, लेकिन आपकी रिकॉर्डिंग जारी रहती है। बैकअप या Streams हटाकर जगह खाली करें, या अपनी सदस्यता अपग्रेड करें।', 'bufferFull': 'Stream सर्वर तक नहीं पहुँचा जा सका और इस डिवाइस का बफ़र भर गया है, इसलिए सबसे पुराना डेटा Stream से हटाया जा रहा है। आपकी रिकॉर्डिंग पर कोई असर नहीं पड़ा है।', 'networkBlocked': 'यह नेटवर्क Stream को ब्लॉक कर रहा है (उदाहरण के लिए Wi-Fi लॉगिन पेज या फ़ायरवॉल)। डेटा इस डिवाइस पर बफ़र किया जा रहा है और संभव होते ही भेजा जाएगा।', 'cantReach': 'Stream सर्वर तक नहीं पहुँचा जा सका। डेटा इस डिवाइस पर बफ़र किया जा रहा है और कनेक्शन लौटने पर भेजा जाएगा।', 'rejected': 'Stream सर्वर ने डेटा अस्वीकार कर दिया (%{status})।', 'unavailable': 'स्ट्रीमिंग अभी उपलब्ध नहीं है।', 'couldNotStart': 'स्ट्रीमिंग शुरू नहीं हो सकी।', 'cantReachServers': 'Sensor Logger के सर्वर तक नहीं पहुँचा जा सका।', 'stillTrying': '%{reason} कोशिश जारी है; तब तक डेटा इस डिवाइस पर बफ़र किया जा रहा है।', 'enabled': 'Stream सक्षम', 'requestFailed': 'Sensor Logger तक नहीं पहुँचा जा सका। अपना कनेक्शन जाँचें और फिर से कोशिश करें।', 'linkFailed': 'इस Stream का लिंक नहीं मिल सका।', 'resetFailed': 'इस Stream का लिंक रीसेट नहीं हो सका।', 'deleteFailed': 'यह Stream हटाया नहीं जा सका।'};
  567905:         r2[39] = r1;
~~~

#### Match 3: line 568712 (near no nearby Original name marker)

~~~text
  568706:         r3 = {'subtitle': 'Suhu Baterai', 'description': 'Mengukur suhu baterai perangkat.', 'frequency': 'Sampling pada 1Hz, tidak dapat dikonfigurasi.', 'units': 'Dilaporkan dalam celsius.'};
  568707:         r1[29] = r3;
  568708:         r3 = {'subtitle': 'Kecerahan Layar', 'description': 'Mengukur kecerahan layar perangkat. Ini berguna untuk menentukan apakah layar menyala atau mati. Jika kecerahan otomatis diaktifkan, pada perangkat yang didukung, nilai ini juga dapat berfungsi sebagai proksi untuk kecerahan sekitar.', 'frequency': 'Sampling pada 1Hz, tidak dapat dikonfigurasi.', 'units': 'Dilaporkan dalam fraksi, misalnya 0,5 adalah 50%.'};
  568709:         r1[30] = r3;
  568710:         r3 = {'subtitle': 'Tipe & Kualitas', 'description': 'Melaporkan informasi tentang tipe koneksi jaringan dan kualitasnya. Ini termasuk tipe jaringan (misalnya WiFi, seluler) dan lainnya. Ini juga dapat digunakan sebagai proksi untuk lokasi perangkat, terutama jika sensor GPS tidak tersedia.', 'frequency': 'Sampling pada 2Hz, tidak dapat dikonfigurasi.', 'units': 'Tipe dapat berupa none, unknown, cellular, wifi, bluetooth, ethernet, wimax, vpn atau other. Kekuatan adalah angka antara 0 dan 100. Alamat IP adalah alamat IP eksternal. Dapat berupa IPv4 atau IPv6. Frekuensi adalah frekuensi jaringan. Misalnya, 2,4GHz akan mengembalikan 2457. Generasi seluler dapat berupa 2g, 3g, 4g, 5g atau null.'};
  568711:         r1[31] = r3;
  568712:         r3 = {'subtitle': 'Jaringan Terdekat', 'description': 'Melaporkan informasi tentang jaringan WiFi terdekat. Ini termasuk SSID & frekuensi.', 'frequency': 'Memindai jaringan WiFi setiap 40 detik.', 'units': 'SSID adalah nama jaringan WiFi. BSSID adalah alamat MAC. Frekuensi adalah frekuensi jaringan. Misalnya, 2,4GHz akan mengembalikan 2457. Capabilities adalah daftar kemampuan jaringan. Level adalah kekuatan sinyal dalam dBm.'};
  568713:         r1[32] = r3;
  568714:         r3 = {'subtitle': 'Berjalan, Berlari, Berkendara', 'description': 'Melacak aktivitas gerakan seperti berjalan, berlari, bersepeda atau berkendara sejak awal sesi perekaman. Ini diperkirakan oleh sistem operasi, bukan oleh Sensor Logger.', 'frequency': 'Berbasis peristiwa, artinya data baru hanya direkam ketika ada perubahan aktivitas. Tidak dapat dikonfigurasi.', 'units': 'Tipe aktivitas dapat berupa walking, running, cycling, automotive, stationary, tilting atau unknown. Tingkat keyakinan dapat berupa low, medium, high atau unknown.'};
  568715:         r1[33] = r3;
  568716:         r2[30] = r1;
  568717:         r1 = {'error': 'Kesalahan', 'invalidConfiguration': 'Konfigurasi tidak valid: tidak ada pengaturan sensor (sensorState).', 'sensorsUnavailable': 'Sensor Tidak Tersedia', 'sensorsUnavailableMessage': 'Sensor berikut tidak tersedia dan tidak diatur: %{sensors}.', 'incompleteRestoration': 'Pemulihan Tidak Lengkap', 'incompleteRestorationMessage': 'Beberapa pengaturan tidak dipulihkan karena konfigurasi mengandung fitur yang hanya tersedia di versi pro. Silakan pertimbangkan untuk meningkatkan ke versi pro untuk memulihkan konfigurasi lengkap.', 'feedback': 'Umpan Balik', 'feedbackMessage': 'Kami melihat bahwa Anda telah berhenti berlangganan Sensor Logger. Kami ingin mendengar umpan balik Anda tentang bagaimana kami dapat meningkatkan Sensor Logger. Apakah Anda ingin memberikan umpan balik?', 'noThanks': 'Tidak, Terima Kasih', 'provideFeedback': 'Berikan Umpan Balik', 'notificationPermissions': 'Izin Notifikasi Diperlukan', 'notificationPermissionsMessage': 'Notifikasi dinonaktifkan. Untuk mengaktifkannya kembali, izinkan di Pengaturan.'};
  568718:         r2[31] = r1;
  568719:         r1 = {'annotationTitle': 'Anotasi', 'notRecording': 'Tidak ada rekaman aktif. Mulai rekaman sebelum membuat anotasi.', 'annotationBanner': 'Anotasi ditambahkan: %{text}', 'featureEnabledTitle': 'Fitur Diaktifkan', 'featureEnabledMessage': "Fitur '%{flag}' telah diaktifkan.", 'unknownFlagTitle': 'Fitur Tidak Dikenal', 'unknownFlagMessage': "Fitur '%{flag}' tidak didukung oleh versi Sensor Logger ini."};
  568720:         r2[32] = r1;
  568721:         r1 = {'notVerifiedYet': 'Belum Terverifikasi', 'notVerifiedYetMessage': 'Email Anda belum terverifikasi. Klik tautan di kotak masuk Anda terlebih dahulu, lalu coba lagi.', 'upgradeStorage': 'Tingkatkan Penyimpanan', 'cloudStorage': 'Penyimpanan Cloud', 'bannerDescription': 'Layanan cloud pendamping Sensor Logger untuk menghosting Studies, Stories & Backup.', 'cloudStorageDescription': 'Simpan dengan aman Studies Anda (yaitu rekaman yang diunggah peserta Anda), Stories, Backup & Streams (yaitu rekaman yang Anda unggah sendiri).', 'backups': 'Backup', 'enableBackups': 'Aktifkan Backup', 'enableBackupsDescription': 'Cadangkan rekaman Anda secara otomatis dan unduh nanti di web atau perangkat lain. Anda juga dapat mengimpor kembali rekaman yang telah dicadangkan sebelumnya ke perangkat ini.', 'storageFull': 'Penyimpanan Penuh', 'storageFullMessage': 'Anda telah mencapai batas penyimpanan cloud Anda. Silakan tingkatkan langganan penyimpanan Anda untuk mengaktifkan backup.', 'emailNotVerified': 'Email Belum Diverifikasi', 'emailNotVerifiedMessage': 'Silakan verifikasi alamat email Anda sebelum mengaktifkan backup. Anda akan menggunakan email ini untuk mengakses backup Anda dari perangkat lain.', 'checkingEmail': 'Memeriksa status verifikasi email...', 'verificationSent': 'Kode verifikasi dikirim ke %{email}. Silakan periksa kotak masuk Anda dan masukkan 6 digit kode di bawah ini untuk memverifikasi.', 'checkVerification': 'Verifikasi Kode', 'changeEmail': 'Ubah Email', 'emailForBackups': 'Email untuk Backup', 'enterEmail': 'Masukkan email Anda', 'sendVerification': 'Kirim Kode Verifikasi', 'freshInstallInfo': 'Jika Anda telah membeli Sensor Logger dan ini adalah penginstalan baru, Anda mungkin perlu memulihkan pembelian Anda untuk melihat backup Anda sebelumnya.', 'manageBackups': 'Kelola Backup', 'useMobileData': 'Gunakan Data Seluler', 'useMobileDataDescription': 'Izinkan backup menggunakan data seluler saat Wi-Fi tidak tersedia.', 'missingEmail': 'Email Belum Diisi', 'missingEmailMessage': 'Silakan masukkan alamat email backup terlebih dahulu.', 'accessBackupsOnWeb': 'Akses rekaman Anda di mana saja dengan mengunjungi sensorlogger.app/account menggunakan email Anda.', 'connectedTo': 'Terhubung ke %{email}', 'accessStreamsOnWeb': 'Kelola setiap Stream dari detail rekamannya, atau lihat semua Stream Anda dengan mengunjungi sensorlogger.app/account menggunakan email Anda.', 'viewStreamsOnline': 'Lihat Semua Stream Secara Online', 'accessBackupsOnWebFull': 'Akses rekaman Anda di mana saja secara online, melalui API atau agen, dengan mengunjungi sensorlogger.app/account menggunakan email Anda.', 'verificationCode': 'Kode Verifikasi', 'enterVerificationCode': 'Masukkan 6 digit kode', 'invalidCode': 'Kode tidak valid', 'invalidCodeMessage': 'Silakan masukkan kode verifikasi 6 digit yang valid.'};
  568722:         r2[33] = r1;
  568723:         r1 = {'downloadIncomplete': 'Unduhan tidak lengkap. Periksa koneksi Anda dan coba lagi.', 'fetchFailedTitle': 'Tidak dapat memuat pencadangan', 'fetchFailedSubtitle': 'Periksa koneksi Anda dan ketuk segarkan untuk mencoba lagi.', 'keepAppOpen': 'Biarkan Sensor Logger tetap terbuka untuk menyelesaikan pencadangan.', 'wifiOnlyNote': 'Pencadangan hanya diunggah melalui Wi-Fi.', 'waitingForWifi': 'Anda menggunakan data seluler, jadi pencadangan dijeda. Pencadangan akan dilanjutkan otomatis di Wi-Fi.', 'waitingForConnection': 'Tidak ada koneksi internet. Pencadangan akan dilanjutkan otomatis setelah Anda kembali online.', 'storageFull': 'Penyimpanan cloud tidak cukup. Pencadangan dijeda sampai Anda mengosongkan ruang atau meningkatkan langganan.', 'sortOptions': null, 'downloadFailed': 'Unduhan Gagal', 'invalidLocalPath': 'Jalur lokal backup tidak valid.', 'genericDownloadError': 'Terjadi kesalahan saat mengunduh rekaman.', 'deleteBackup': 'Hapus Backup', 'deleteBackupConfirmation': 'Apakah Anda yakin ingin menghapus "%{name}" secara permanen dari cloud? Tindakan ini tidak dapat dibatalkan.', 'fromThisDevice': 'Dari Perangkat Ini', 'fromAnotherDevice': 'Dari Perangkat Lain', 'pendingUpload': 'Unggahan Tertunda', 'quotaExceeded': 'Kuota Penyimpanan Terlampaui', 'uploadingStatus': 'Mengunggah...', 'syncingMetadata': 'Menyinkronkan Metadata', 'backedUp': 'Telah Dicadangkan', 'activityQueue': 'Antrean Aktivitas', 'activityQueueWithCount': 'Antrean Aktivitas (%{count})', 'loadingBackups': 'Memuat Backup', 'fetchingBackups': 'Mengambil backup Anda...', 'noBackupsFound': 'Backup Tidak Ditemukan', 'noBackupsFoundSubtitle': 'Backup Anda akan muncul di sini setelah diunggah.', 'backupsDisabled': 'Backup Dinonaktifkan', 'backupsDisabledSubtitle': 'Aktifkan backup di tab Cloud untuk melihat antrean unggahan tertunda Anda dan menyinkronkan rekaman secara otomatis.', 'everythingBackedUp': 'Semua Telah Dicadangkan', 'everythingBackedUpSubtitle': 'Semua rekaman lokal Anda telah berhasil diunggah dan disinkronkan.'};
  568724:         r3 = {'largest': 'Terbesar', 'smallest': 'Terkecil', 'thisDeviceFirst': 'Perangkat ini dulu', 'otherDevicesFirst': 'Perangkat lain dulu'};
  568725:         r1[8] = r3;
  568726:         r2[34] = r1;
  568727:         r1 = {'title': 'Health Check', 'locationTitle': 'Lokasi Latar Belakang', 'locationStatusAlways': 'Diizinkan', 'locationStatusWarning': 'Dibatasi', 'locationDescription': "Akses lokasi harus disetel ke 'Selalu Izinkan' agar aplikasi dapat merekam data saat berada di latar belakang.", 'storageTitle': 'Penyimpanan', 'storageStatusOk': 'Cukup', 'storageStatusWarning': 'Rendah', 'storageDescription': 'Memastikan ada cukup ruang pada perangkat Anda (>2GB bebas) untuk sesi perekaman yang lama.', 'batteryOptTitle': 'Optimalisasi Baterai', 'batteryOptStatusOk': 'Tidak Dibatasi', 'batteryOptStatusWarning': 'Dioptimalkan', 'batteryOptDescription': "Mengatur Pengoptimalan Baterai ke 'Tidak Dibatasi' mencegah sistem menghentikan perekaman secara prematur di latar belakang.", 'batteryTitle': 'Tingkat Baterai', 'batteryStatusOk': 'Baik', 'batteryStatusWarning': 'Rendah', 'batteryStatusCharging': 'Mengisi Daya', 'batteryDescription': 'Pastikan tingkat baterai Anda tinggi atau hubungkan perangkat Anda ke pengisi daya untuk memastikan pengoperasian terus-menerus.', 'keepAwakeTitle': 'Layar Tetap Menyala', 'keepAwakeDescription': 'Beberapa sensor tertentu (seperti Bluetooth dan Kamera) mengharuskan layar tetap aktif untuk mencatat data secara terus-menerus.', 'keepAwakeStatusEnabled': 'Aktif', 'keepAwakeStatusDisabled': 'Nonaktif (Diperlukan)', 'keepAwakeStatusNotRequired': 'Nonaktif (Tidak Diperlukan)', 'lowPowerTitle': 'Mode Hemat Daya', 'lowPowerDescription': 'Mode Hemat Daya membatasi proses latar belakang dan pencatatan sensor. Matikan di pengaturan sistem untuk hasil terbaik.', 'lowPowerStatusOn': 'Aktif', 'lowPowerStatusOff': 'Nonaktif', 'fixButton': 'Perbaiki', 'grantButton': 'Izinkan', 'enableButton': 'Aktifkan', 'openSettingsButton': 'Buka Pengaturan', 'checking': 'Memeriksa...', 'unknown': 'Tidak diketahui', 'freeSpace': '{{size}} tersedia'};
  568728:         r2[35] = r1;
  568729:         r1 = {'intro': 'Skills mengajari agen coding AI cara mengambil dan membaca data Sensor Logger Anda, menjalankan Studi, dan menulis dekoder Bluetooth.', 'claudeCode': 'Di Claude Code, jalankan kedua perintah sesuai urutan ini.', 'otherAgents': 'Untuk Codex, Grok, dan agen lainnya, jalankan perintah ini di terminal komputer Anda.'};
  568730:         r2[36] = r1;
  568731:         r1 = {'intro': 'Jelajahi dan unduh rekaman Anda dari komputer di jaringan yang sama. Data dikirim langsung dari ponsel ini ke komputer Anda.', 'start': 'Mulai Server Lokal', 'stop': 'Hentikan Server', 'port': 'Port', 'portPromptMessage': 'Masukkan port antara %{min} dan %{max}.', 'invalidPortTitle': 'Port Tidak Valid', 'stats': '%{requests} permintaan · %{sent} terkirim · %{connections} terhubung', 'noWifi': 'Hubungkan ponsel ini ke Wi-Fi, atau aktifkan hotspot-nya dan hubungkan komputer Anda ke sana.', 'address_wifi': 'Wi-Fi', 'address_hotspot': 'Hotspot', 'address_usb': 'USB', 'address_ethernet': 'Ethernet', 'startError': 'Tidak dapat memulai server.', 'stoppedInBackground': 'Server berhenti saat aplikasi berpindah ke latar belakang.', 'ipChanged': 'Alamat jaringan ponsel ini berubah. Mulai ulang server untuk mendapatkan tautan baru.', 'goodToKnow': 'Perlu Diketahui', 'tipSameNetwork': 'Komputer Anda harus berada di jaringan yang sama dengan ponsel ini.', 'tipPrivateLink': 'Tautan berisi kode pribadi. Kode berubah setiap kali server dimulai.', 'tipForeground': 'Biarkan layar ini terbuka selama transfer. Layar tetap menyala otomatis.', 'tipIsolation': 'Beberapa jaringan tamu dan kantor mencegah perangkat saling terhubung. Gunakan hotspot ponsel ini sebagai gantinya.', 'starting': 'Memulai…'};
  568732:         r2[37] = r1;
  568733:         r1 = {'stop': 'Berhenti', 'staleTitle': 'Perekaman mungkin berhenti', 'staleSubtitle': 'Buka Sensor Logger untuk memeriksa', 'timeLimitTitle': 'Batas 8 jam tercapai', 'timeLimitSubtitle': 'Buka Sensor Logger untuk memastikan status perekaman'};
  568734:         r2[38] = r1;
  568735:         r1 = {'title': 'Stream', 'starting': 'Memulai Stream...', 'reconnecting': 'Menyambungkan Ulang Stream...', 'streaming': 'Streaming', 'stopped': 'Streaming Dihentikan', 'tapToManage': 'Ketuk untuk melihat, membagikan, atau mengelola Stream.', 'stillSaving': '%{message} Rekaman Anda tetap disimpan di perangkat ini.', 'manageTitle': 'Kelola Stream', 'loadFailed': 'Gagal Memuat Stream', 'missionControlInfo': 'Pantau dan visualisasikan Stream langsung di Mission Control, di browser apa pun, selama rekaman berjalan. Siapa pun yang memiliki tautan dapat melihat dan mengakses datanya. Atur ulang untuk mencabut tautan sebelumnya.', 'openMissionControl': 'Buka Mission Control', 'resetLink': 'Atur Ulang Tautan', 'resetLinkMessage': 'Siapa pun yang menggunakan tautan saat ini, termasuk orang yang telah Anda bagikan, akan kehilangan akses. Setelah itu Anda dapat membagikan tautan baru.', 'reset': 'Atur Ulang', 'deleteStream': 'Hapus Stream', 'deleteMessage': 'Ini akan menghapus Stream dan file-filenya secara permanen dari Sensor Logger Cloud, dan mengosongkan penyimpanan tersebut. Rekaman di perangkat ini tidak terpengaruh.', 'deleteAfterEnd': 'Anda dapat menghapus Stream ini setelah rekaman selesai.', 'storageFull': 'Dihentikan: penyimpanan penuh. Penyimpanan cloud Anda penuh, sehingga Stream ini berhenti dan file terakhirnya tidak tersimpan di cloud. Rekaman lengkap masih ada di perangkat ini. Ketuk untuk mengelola penyimpanan.', 'quota': 'Penyimpanan cloud Anda penuh, sehingga streaming berhenti. Kosongkan ruang dengan menghapus backup atau Stream, atau tingkatkan langganan Anda.', 'quotaAtStart': 'Penyimpanan cloud Anda penuh, sehingga rekaman ini tidak di-streaming. Kosongkan ruang dengan menghapus backup atau Stream, atau tingkatkan langganan Anda.', 'studyQuota': 'Penyimpanan cloud studi ini penuh, sehingga streaming berhenti. Peneliti dapat mengosongkan ruang.', 'studyStorageFull': 'Dihentikan: penyimpanan penuh. Penyimpanan cloud studi ini penuh, sehingga Stream ini berhenti dan file terakhirnya tidak tersimpan di cloud. Rekaman lengkap masih ada di perangkat ini. Peneliti dapat mengosongkan ruang.', 'tapToManageStorage': 'Ketuk untuk mengelola penyimpanan.', 'storageAlmostFull': 'Penyimpanan Hampir Penuh', 'storageAlmostFullMessage': 'Penyimpanan cloud Anda terisi %{percent}%. Jika penuh, streaming berhenti tetapi perekaman Anda tetap berlanjut. Kosongkan ruang dengan menghapus backup atau Stream, atau tingkatkan langganan Anda.', 'bufferFull': 'Server Stream tidak dapat dijangkau dan buffer perangkat ini penuh, sehingga data terlama dibuang dari Stream. Rekaman Anda tidak terpengaruh.', 'networkBlocked': 'Jaringan ini memblokir Stream (misalnya halaman login Wi-Fi atau firewall). Data disimpan sementara di perangkat ini dan akan dikirim bila memungkinkan.', 'cantReach': 'Server Stream tidak dapat dijangkau. Data disimpan sementara di perangkat ini dan akan dikirim saat koneksi kembali.', 'rejected': 'Server Stream menolak data (%{status}).', 'unavailable': 'Streaming sedang tidak tersedia.', 'couldNotStart': 'Streaming tidak dapat dimulai.', 'cantReachServers': 'Server Sensor Logger tidak dapat dijangkau.', 'stillTrying': '%{reason} Masih mencoba; sementara itu data disimpan di perangkat ini.', 'enabled': 'Stream Aktif', 'requestFailed': 'Sensor Logger tidak dapat dijangkau. Periksa koneksi Anda dan coba lagi.', 'linkFailed': 'Tautan untuk Stream ini tidak dapat diambil.', 'resetFailed': 'Tautan untuk Stream ini tidak dapat diatur ulang.', 'deleteFailed': 'Stream ini tidak dapat dihapus.'};
  568736:         r2[39] = r1;
  568737:         r1 = {'title': 'Pilih Emoji', 'categories': null};
  568738:         r3 = {'sensors': 'Sensor, Aktivitas & Gerak', 'smileys': 'Smiley & Emosi', 'people': 'Orang & Tubuh', 'animals': 'Hewan & Alam', 'food': 'Makanan & Minuman', 'travel': 'Perjalanan & Tempat', 'activities': 'Aktivitas', 'objects': 'Objek', 'symbols': 'Simbol', 'flags': 'Bendera'};
~~~

#### Match 4: line 1481774 (near clone (line 1481763))

~~~text
 1481768:                 r4 = r1;
 1481769:                 r0 = new r5[r2](r4, r3);
 1481770:                 r0 = r0 instanceof Object ? r0 : r1;
 1481771:                 throw r0;
 1481772:             };
 1481773:             r5[4] = r3;
 1481774:             r4 = 'getCapabilities';
 1481775:             r3 = function() { // Original name: getCapabilities
 1481776:                 r0 = global;
 1481777:                 r2 = r0.Error;
 1481778:                 r1 = Object.create(r2.prototype);
 1481779:                 r3 = 'Not implemented.';
 1481780:                 r4 = r1;
 1481781:                 r0 = new r5[r2](r4, r3);
 1481782:                 r0 = r0 instanceof Object ? r0 : r1;
 1481783:                 throw r0;
 1481784:             };
 1481785:             r5[4] = r3;
 1481786:             r4 = 'getConstraints';
 1481787:             r3 = function() { // Original name: getConstraints, environment: r2
 1481788:                 r1 = _closure0_slot1;
 1481789:                 r2 = r1.deepClone;
 1481790:                 r1 = this;
 1481791:                 r1 = r1._constraints;
 1481792:                 r0 = undefined;
 1481793:                 r1 = r2.bind(r0)(r1);
 1481794:                 return r1;
 1481795:             };
 1481796:             r5[4] = r3;
 1481797:             r4 = 'getSettings';
 1481798:             r3 = function() { // Original name: getSettings, environment: r2
 1481799:                 r1 = _closure0_slot1;
 1481800:                 r2 = r1.deepClone;
~~~

#### Match 5: line 1481775 (near getCapabilities (line 1481775))

~~~text
 1481769:                 r0 = new r5[r2](r4, r3);
 1481770:                 r0 = r0 instanceof Object ? r0 : r1;
 1481771:                 throw r0;
 1481772:             };
 1481773:             r5[4] = r3;
 1481774:             r4 = 'getCapabilities';
 1481775:             r3 = function() { // Original name: getCapabilities
 1481776:                 r0 = global;
 1481777:                 r2 = r0.Error;
 1481778:                 r1 = Object.create(r2.prototype);
 1481779:                 r3 = 'Not implemented.';
 1481780:                 r4 = r1;
 1481781:                 r0 = new r5[r2](r4, r3);
 1481782:                 r0 = r0 instanceof Object ? r0 : r1;
 1481783:                 throw r0;
 1481784:             };
 1481785:             r5[4] = r3;
 1481786:             r4 = 'getConstraints';
 1481787:             r3 = function() { // Original name: getConstraints, environment: r2
 1481788:                 r1 = _closure0_slot1;
 1481789:                 r2 = r1.deepClone;
 1481790:                 r1 = this;
 1481791:                 r1 = r1._constraints;
 1481792:                 r0 = undefined;
 1481793:                 r1 = r2.bind(r0)(r1);
 1481794:                 return r1;
 1481795:             };
 1481796:             r5[4] = r3;
 1481797:             r4 = 'getSettings';
 1481798:             r3 = function() { // Original name: getSettings, environment: r2
 1481799:                 r1 = _closure0_slot1;
 1481800:                 r2 = r1.deepClone;
 1481801:                 r1 = this;
~~~

