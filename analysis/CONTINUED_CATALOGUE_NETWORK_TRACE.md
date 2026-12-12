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

### Function: RecordingsScreen
Occurrences: 1

#### Occurrence 1: line 1155426

~~~text
 1155418:     r7 = 2496;
 1155419:     r6 = [1752, 614, 1766, 1854, 1816, 616, 2497, 53, 295, 1719, 2402, 615, 1562, 1853, 2459, 2498, 1318, 2499, 2501, 2403, 230];
 1155420:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
 1155421:         _fun2503: for(var _fun2503_ip = 0; ; ) switch(_fun2503_ip) {
 1155422: case 0:
 1155423:             r5 = a1;
 1155424:             r3 = a5;
 1155425:             r4 = a6;
 1155426:             r1 = function(a0) { // Original name: RecordingsScreen, environment: r2
 1155427:                 _fun18565: for(var _fun18565_ip = 0; ; ) switch(_fun18565_ip) {
 1155428: case 0:
 1155429:                     r4 = a0;
 1155430:                     r14 = r4.navigation;
 1155431:                     var _closure1_slot0 = r14;
 1155432:                     r2 = undefined;
 1155433:                     var _closure1_slot1 = r2;
 1155434:                     var _closure1_slot2 = r2;
 1155435:                     var _closure1_slot3 = r2;
 1155436:                     var _closure1_slot4 = r2;
 1155437:                     var _closure1_slot5 = r2;
 1155438:                     var _closure1_slot6 = r2;
 1155439:                     var _closure1_slot7 = r2;
 1155440:                     var _closure1_slot8 = r2;
 1155441:                     var _closure1_slot9 = r2;
 1155442:                     var _closure1_slot10 = r2;
 1155443:                     var _closure1_slot11 = r2;
 1155444:                     r4 = _closure0_slot12;
 1155445:                     r5 = r4.useStore;
 1155446:                     r5 = r5.bind(r2)();
 1155447:                     r9 = r5;
 1155448:                     r6 = r9[Symbol.iterator];
 1155449:                     r9 = r6().next;
 1155450:                     r5 = r9;
 1155451:                     r7 = r5().value;
 1155452:                     r5 = r6;
 1155453:                     r1 = r5 === r2;
 1155454:                     r5 = undefined;
 1155455:                     if(r1) { _fun18565_ip = 106; continue _fun18565 }
 1155456: case 103:
 1155457:                     r5 = r7;
 1155458: case 106:
 1155459:                     _closure1_slot1 = r5;
 1155460:                     r7 = undefined;
 1155461:                     if(r1) { _fun18565_ip = 140; continue _fun18565 }
 1155462: case 115:
 1155463:                     r9 = r9().value;
 1155464:                     r10 = r6;
 1155465:                     r3 = r10 === r2;
 1155466:                     r7 = undefined;
 1155467:                     r1 = r3;
 1155468:                     if(r3) { _fun18565_ip = 140; continue _fun18565 }
 1155469: case 134:
 1155470:                     r7 = r9;
 1155471:                     r1 = r3;
 1155472: case 140:
 1155473:                     _closure1_slot2 = r7;
 1155474:                     if(r1) { _fun18565_ip = 150; continue _fun18565 }
 1155475: case 147:
 1155476:                     r6.return();
 1155477: case 150:
 1155478:                     r9 = _closure0_slot7;
 1155479:                     r7 = r9.useState;
 1155480:                     r6 = new Array(0);
 1155481:                     r10 = r7.bind(r9)(r6);
 1155482:                     r7 = r10;
 1155483:                     r6 = r7[Symbol.iterator];
 1155484:                     r7 = r6().next;
 1155485:                     r10 = r7;
 1155486:                     r10 = r10().value;
 1155487:                     r11 = r6;
 1155488:                     r1 = r11 === r2;
 1155489:                     r27 = undefined;
 1155490:                     if(r1) { _fun18565_ip = 196; continue _fun18565 }
 1155491: case 193:
 1155492:                     r27 = r10;
 1155493: case 196:
 1155494:                     _closure1_slot3 = r27;
 1155495:                     r13 = undefined;
 1155496:                     if(r1) { _fun18565_ip = 230; continue _fun18565 }
 1155497: case 205:
 1155498:                     r7 = r7().value;
 1155499:                     r10 = r6;
 1155500:                     r3 = r10 === r2;
 1155501:                     r13 = undefined;
 1155502:                     r1 = r3;
 1155503:                     if(r3) { _fun18565_ip = 230; continue _fun18565 }
 1155504: case 224:
 1155505:                     r13 = r7;
 1155506:                     r1 = r3;
 1155507: case 230:
 1155508:                     if(r1) { _fun18565_ip = 236; continue _fun18565 }
 1155509: case 233:
 1155510:                     r6.return();
 1155511: case 236:
 1155512:                     r6 = r9.useState;
 1155513:                     r1 = false;
 1155514:                     r10 = r6.bind(r9)(r1);
 1155515:                     r7 = r10;
 1155516:                     r6 = r7[Symbol.iterator];
 1155517:                     r7 = r6().next;
 1155518:                     r10 = r7;
 1155519:                     r10 = r10().value;
 1155520:                     r11 = r6;
 1155521:                     r1 = r11 === r2;
 1155522:                     r12 = undefined;
 1155523:                     if(r1) { _fun18565_ip = 276; continue _fun18565 }
 1155524: case 273:
 1155525:                     r12 = r10;
 1155526: case 276:
 1155527:                     r22 = undefined;
 1155528:                     if(r1) { _fun18565_ip = 306; continue _fun18565 }
 1155529: case 281:
 1155530:                     r7 = r7().value;
 1155531:                     r10 = r6;
 1155532:                     r3 = r10 === r2;
 1155533:                     r22 = undefined;
 1155534:                     r1 = r3;
 1155535:                     if(r3) { _fun18565_ip = 306; continue _fun18565 }
 1155536: case 300:
 1155537:                     r22 = r7;
 1155538:                     r1 = r3;
 1155539: case 306:
 1155540:                     _closure1_slot4 = r22;
 1155541:                     if(r1) { _fun18565_ip = 316; continue _fun18565 }
 1155542: case 313:
 1155543:                     r6.return();
 1155544: case 316:
 1155545:                     r6 = r9.useState;
 1155546:                     r0 = 0;
 1155547:                     r10 = r6.bind(r9)(r0);
 1155548:                     r7 = r10;
 1155549:                     r6 = r7[Symbol.iterator];
 1155550:                     r7 = r6().next;
 1155551:                     r10 = r7;
 1155552:                     r10 = r10().value;
 1155553:                     r11 = r6;
 1155554:                     r1 = r11 === r2;
 1155555:                     r19 = undefined;
 1155556:                     if(r1) { _fun18565_ip = 356; continue _fun18565 }
 1155557: case 353:
 1155558:                     r19 = r10;
 1155559: case 356:
 1155560:                     _closure1_slot5 = r19;
 1155561:                     r18 = undefined;
 1155562:                     if(r1) { _fun18565_ip = 390; continue _fun18565 }
 1155563: case 365:
 1155564:                     r7 = r7().value;
 1155565:                     r10 = r6;
 1155566:                     r3 = r10 === r2;
 1155567:                     r18 = undefined;
 1155568:                     r1 = r3;
 1155569:                     if(r3) { _fun18565_ip = 390; continue _fun18565 }
 1155570: case 384:
 1155571:                     r18 = r7;
 1155572:                     r1 = r3;
 1155573: case 390:
 1155574:                     if(r1) { _fun18565_ip = 396; continue _fun18565 }
 1155575: case 393:
 1155576:                     r6.return();
 1155577: case 396:
 1155578:                     r7 = r9.useState;
 1155579:                     r6 = new Array(0);
 1155580:                     r6 = r7.bind(r9)(r6);
 1155581:                     r10 = r6;
 1155582:                     r7 = r10[Symbol.iterator];
 1155583:                     r10 = r7().next;
 1155584:                     r6 = r10;
 1155585:                     r11 = r6().value;
 1155586:                     r6 = r7;
 1155587:                     r1 = r6 === r2;
 1155588:                     r6 = undefined;
 1155589:                     if(r1) { _fun18565_ip = 438; continue _fun18565 }
 1155590: case 435:
 1155591:                     r6 = r11;
 1155592: case 438:
 1155593:                     _closure1_slot6 = r6;
 1155594:                     r15 = undefined;
 1155595:                     if(r1) { _fun18565_ip = 472; continue _fun18565 }
 1155596: case 447:
 1155597:                     r10 = r10().value;
 1155598:                     r11 = r7;
 1155599:                     r3 = r11 === r2;
 1155600:                     r15 = undefined;
 1155601:                     r1 = r3;
 1155602:                     if(r3) { _fun18565_ip = 472; continue _fun18565 }
 1155603: case 466:
 1155604:                     r15 = r10;
 1155605:                     r1 = r3;
 1155606: case 472:
 1155607:                     if(r1) { _fun18565_ip = 478; continue _fun18565 }
 1155608: case 475:
 1155609:                     r7.return();
 1155610: case 478:
 1155611:                     r11 = r9.useMemo;
 1155612:                     r7 = r5.recordings;
 1155613:                     r10 = new Array(1);
 1155614:                     r10[0] = r7;
 1155615:                     r7 = function() { // Environment: r21
 1155616:                         r1 = global;
 1155617:                         r3 = r1.Object;
 1155618:                         r2 = r3.keys;
 1155619:                         r1 = _closure0_slot15;
 1155620:                         r4 = r1.calculateAllTags;
 1155621:                         r1 = _closure1_slot1;
 1155622:                         r1 = r1.recordings;
 1155623:                         r0 = undefined;
 1155624:                         r1 = r4.bind(r0)(r1);
 1155625:                         r2 = r2.bind(r3)(r1);
 1155626:                         r1 = r2.sort;
 1155627:                         r1 = r1.bind(r2)();
 1155628:                         return r1;
 1155629:                     };
 1155630:                     r17 = r11.bind(r9)(r7, r10);
 1155631:                     _closure1_slot7 = r17;
 1155632:                     r10 = r9.useMemo;
 1155633:                     r7 = new Array(2);
 1155634:                     r7[0] = r6;
 1155635:                     r7[1] = r17;
 1155636:                     r6 = function() { // Environment: r21
 1155637:                         _fun28657: for(var _fun28657_ip = 0; ; ) switch(_fun28657_ip) {
 1155638: case 0:
 1155639:                             r3 = _closure1_slot6;
 1155640:                             r2 = r3.filter;
 1155641:                             r1 = function(a0) { // Environment: r1
 1155642:                                 r2 = _closure1_slot7;
 1155643:                                 r1 = r2.includes;
 1155644:                                 r0 = a0;
 1155645:                                 r0 = r1.bind(r2)(r0);
 1155646:                                 return r0;
 1155647:                             };
 1155648:                             r1 = r2.bind(r3)(r1);
 1155649:                             r0 = null;
 1155650:                             if(!(r1 == r0)) { _fun28657_ip = 32; continue _fun28657 }
 1155651: case 28:
 1155652:                             r1 = new Array(0);
 1155653: case 32:
 1155654:                             return r1;
 1155655:                         }
 1155656:                     };
 1155657:                     r16 = r10.bind(r9)(r6, r7);
 1155658:                     _closure1_slot8 = r16;
 1155659:                     r6 = _closure0_slot1;
 1155660:                     r6 = r6.useActionSheet;
 1155661:                     r6 = r6.bind(r2)();
 1155662:                     r20 = r6.showActionSheetWithOptions;
 1155663:                     r23 = r5.recordings;
 1155664:                     _closure1_slot9 = r23;
 1155665:                     r4 = r4.getAccentColor;
 1155666:                     r7 = r4.bind(r2)(r5);
 1155667:                     _closure1_slot10 = r7;
 1155668:                     r6 = r9.useMemo;
 1155669:                     r5 = new Array(3);
 1155670:                     r5[0] = r23;
 1155671:                     r5[1] = r19;
 1155672:                     r5[2] = r16;
 1155673:                     r4 = function() { // Environment: r21
 1155674:                         _fun28658: for(var _fun28658_ip = 0; ; ) switch(_fun28658_ip) {
 1155675: case 0:
 1155676:                             r6 = _closure1_slot9;
 1155677:                             r3 = _closure1_slot8;
 1155678:                             r3 = r3.length;
 1155679:                             r0 = 0;
 1155680:                             r4 = r6;
 1155681:                             if(!(r3 > r0)) { _fun28658_ip = 40; continue _fun28658 }
 1155682: case 25:
 1155683:                             r5 = r6.filter;
 1155684:                             r3 = function(a0) { // Environment: r2
 1155685:                                 r1 = a0;
 1155686:                                 var _closure2_slot0 = r1;
 1155687:                                 r2 = _closure1_slot8;
 1155688:                                 r1 = r2.every;
 1155689:                                 r0 = function(a0) { // Environment: r0
 1155690:                                     _fun37782: for(var _fun37782_ip = 0; ; ) switch(_fun37782_ip) {
 1155691: case 0:
 1155692:                                         r2 = _closure2_slot0;
 1155693:                                         r0 = null;
 1155694:                                         r1 = r2 == r0;
 1155695:                                         r4 = undefined;
 1155696:                                         if(r1) { _fun37782_ip = 23; continue _fun37782 }
 1155697: case 18:
 1155698:                                         r4 = r2.tags;
 1155699: case 23:
 1155700:                                         if(!(r4 == r0)) { _fun37782_ip = 31; continue _fun37782 }
 1155701: case 27:
 1155702:                                         r4 = new Array(0);
 1155703: case 31:
 1155704:                                         r3 = a0;
 1155705:                                         r2 = r4.includes;
 1155706:                                         r2 = r2.bind(r4)(r3);
 1155707:                                         return r2;
 1155708:                                     }
 1155709:                                 };
 1155710:                                 r0 = r1.bind(r2)(r0);
 1155711:                                 return r0;
 1155712:                             };
 1155713:                             r4 = r5.bind(r6)(r3);
 1155714: case 40:
 1155715:                             r2 = _closure1_slot5;
 1155716:                             if(!(r0 !== r2)) { _fun28658_ip = 190; continue _fun28658 }
 1155717: case 51:
 1155718:                             r0 = 1;
 1155719:                             if(!(r0 !== r2)) { _fun28658_ip = 170; continue _fun28658 }
 1155720: case 58:
 1155721:                             r0 = 2;
 1155722:                             if(!(r0 !== r2)) { _fun28658_ip = 150; continue _fun28658 }
 1155723: case 65:
 1155724:                             r0 = 3;
 1155725:                             if(!(r0 !== r2)) { _fun28658_ip = 130; continue _fun28658 }
 1155726: case 72:
 1155727:                             r0 = 4;
 1155728:                             if(!(r0 !== r2)) { _fun28658_ip = 109; continue _fun28658 }
 1155729: case 79:
 1155730:                             r0 = 5;
 1155731:                             if(!(r0 !== r2)) { _fun28658_ip = 88; continue _fun28658 }
 1155732: case 86:
 1155733:                             return r4;
 1155734: case 88:
 1155735:                             r3 = r4.sort;
 1155736:                             r2 = function(a0, a1) { // Environment: r2
 1155737:                                 _fun35167: for(var _fun35167_ip = 0; ; ) switch(_fun35167_ip) {
 1155738: case 0:
 1155739:                                     r2 = a1;
 1155740:                                     r4 = r2.title;
 1155741:                                     r7 = global;
 1155742:                                     r6 = r7.Date;
 1155743:                                     r10 = r2.date;
 1155744:                                     r3 = Object.create(r6.prototype);
 1155745:                                     r11 = r3;
 1155746:                                     r2 = new r12[r6](r11, r10);
 1155747:                                     if(r4) { _fun35167_ip = 63; continue _fun35167 }
 1155748: case 39:
 1155749:                                     r3 = r2 instanceof Object ? r2 : r3;
 1155750:                                     r2 = _closure0_slot12;
 1155751:                                     r2 = r2.toDateString;
 1155752:                                     r0 = false;
 1155753:                                     r1 = undefined;
 1155754:                                     r4 = r2.bind(r1)(r3, r0);
 1155755: case 63:
 1155756:                                     r6 = a0;
 1155757:                                     r3 = r4.localeCompare;
 1155758:                                     r2 = r6.title;
 1155759:                                     r8 = r7.Date;
 1155760:                                     r10 = r6.date;
 1155761:                                     r7 = Object.create(r8.prototype);
 1155762:                                     r11 = r7;
 1155763:                                     r6 = new r12[r8](r11, r10);
 1155764:                                     if(r2) { _fun35167_ip = 127; continue _fun35167 }
 1155765: case 103:
 1155766:                                     r6 = r6 instanceof Object ? r6 : r7;
 1155767:                                     r5 = _closure0_slot12;
 1155768:                                     r5 = r5.toDateString;
 1155769:                                     r0 = false;
 1155770:                                     r1 = undefined;
 1155771:                                     r2 = r5.bind(r1)(r6, r0);
 1155772: case 127:
 1155773:                                     r2 = r3.bind(r4)(r2);
 1155774:                                     return r2;
 1155775:                                 }
 1155776:                             };
 1155777:                             r2 = r3.bind(r4)(r2);
 1155778:                             return r2;
 1155779: case 109:
 1155780:                             r3 = r4.sort;
 1155781:                             r2 = function(a0, a1) { // Environment: r2
 1155782:                                 _fun35166: for(var _fun35166_ip = 0; ; ) switch(_fun35166_ip) {
 1155783: case 0:
 1155784:                                     r2 = a0;
 1155785:                                     r4 = r2.title;
 1155786:                                     r7 = global;
 1155787:                                     r6 = r7.Date;
 1155788:                                     r10 = r2.date;
 1155789:                                     r3 = Object.create(r6.prototype);
 1155790:                                     r11 = r3;
 1155791:                                     r2 = new r12[r6](r11, r10);
 1155792:                                     if(r4) { _fun35166_ip = 63; continue _fun35166 }
 1155793: case 39:
 1155794:                                     r3 = r2 instanceof Object ? r2 : r3;
 1155795:                                     r2 = _closure0_slot12;
 1155796:                                     r2 = r2.toDateString;
 1155797:                                     r0 = false;
 1155798:                                     r1 = undefined;
 1155799:                                     r4 = r2.bind(r1)(r3, r0);
 1155800: case 63:
 1155801:                                     r6 = a1;
 1155802:                                     r3 = r4.localeCompare;
 1155803:                                     r2 = r6.title;
 1155804:                                     r8 = r7.Date;
 1155805:                                     r10 = r6.date;
 1155806:                                     r7 = Object.create(r8.prototype);
 1155807:                                     r11 = r7;
 1155808:                                     r6 = new r12[r8](r11, r10);
 1155809:                                     if(r2) { _fun35166_ip = 127; continue _fun35166 }
 1155810: case 103:
 1155811:                                     r6 = r6 instanceof Object ? r6 : r7;
 1155812:                                     r5 = _closure0_slot12;
 1155813:                                     r5 = r5.toDateString;
 1155814:                                     r0 = false;
 1155815:                                     r1 = undefined;
 1155816:                                     r2 = r5.bind(r1)(r6, r0);
 1155817: case 127:
 1155818:                                     r2 = r3.bind(r4)(r2);
 1155819:                                     return r2;
 1155820:                                 }
 1155821:                             };
 1155822:                             r2 = r3.bind(r4)(r2);
 1155823:                             return r2;
 1155824: case 130:
 1155825:                             r3 = r4.sort;
 1155826:                             r1 = undefined;
 1155827:                             r2 = function(a0, a1) {
 1155828:                                 r0 = a1;
 1155829:                                 r1 = r0.duration;
 1155830:                                 r0 = a0;
 1155831:                                 r0 = r0.duration;
 1155832:                                 r0 = r1 - r0;
 1155833:                                 return r0;
 1155834:                             };
 1155835:                             r2 = r3.bind(r4)(r2);
 1155836:                             return r2;
 1155837: case 150:
 1155838:                             r3 = r4.sort;
 1155839:                             r1 = undefined;
 1155840:                             r2 = function(a0, a1) {
 1155841:                                 r0 = a0;
 1155842:                                 r1 = r0.duration;
 1155843:                                 r0 = a1;
 1155844:                                 r0 = r0.duration;
 1155845:                                 r0 = r1 - r0;
 1155846:                                 return r0;
 1155847:                             };
 1155848:                             r2 = r3.bind(r4)(r2);
 1155849:                             return r2;
 1155850: case 170:
 1155851:                             r3 = r4.sort;
 1155852:                             r1 = undefined;
 1155853:                             r2 = function(a0, a1) {
 1155854:                                 r1 = global;
 1155855:                                 r3 = r1.Date;
 1155856:                                 r0 = a0;
 1155857:                                 r5 = r0.date;
 1155858:                                 r2 = Object.create(r3.prototype);
 1155859:                                 r6 = r2;
 1155860:                                 r0 = new r7[r3](r6, r5);
 1155861:                                 r4 = r1.Date;
 1155862:                                 r1 = a1;
 1155863:                                 r5 = r1.date;
 1155864:                                 r3 = Object.create(r4.prototype);
 1155865:                                 r6 = r3;
 1155866:                                 r1 = new r7[r4](r6, r5);
 1155867:                                 r1 = r1 instanceof Object ? r1 : r3;
 1155868:                                 r0 = r0 instanceof Object ? r0 : r2;
 1155869:                                 r0 = r0 - r1;
 1155870:                                 return r0;
 1155871:                             };
 1155872:                             r2 = r3.bind(r4)(r2);
 1155873:                             return r2;
 1155874: case 190:
 1155875:                             r3 = r4.sort;
 1155876:                             r1 = undefined;
 1155877:                             r2 = function(a0, a1) {
 1155878:                                 r1 = global;
 1155879:                                 r3 = r1.Date;
 1155880:                                 r0 = a1;
 1155881:                                 r5 = r0.date;
 1155882:                                 r2 = Object.create(r3.prototype);
 1155883:                                 r6 = r2;
 1155884:                                 r0 = new r7[r3](r6, r5);
 1155885:                                 r4 = r1.Date;
 1155886:                                 r1 = a0;
 1155887:                                 r5 = r1.date;
 1155888:                                 r3 = Object.create(r4.prototype);
 1155889:                                 r6 = r3;
 1155890:                                 r1 = new r7[r4](r6, r5);
 1155891:                                 r1 = r1 instanceof Object ? r1 : r3;
 1155892:                                 r0 = r0 instanceof Object ? r0 : r2;
 1155893:                                 r0 = r0 - r1;
 1155894:                                 return r0;
 1155895:                             };
 1155896:                             r2 = r3.bind(r4)(r2);
 1155897:                             return r2;
 1155898:                         }
 1155899:                     };
 1155900:                     r30 = r6.bind(r9)(r4, r5);
 1155901:                     _closure1_slot11 = r30;
 1155902:                     r4 = r23.length;
 1155903:                     if(!(r4 !== r0)) { _fun18565_ip = 1552; continue _fun18565 }
 1155904: case 637:
 1155905:                     r9 = _closure0_slot20;
 1155906:                     r6 = r9.jsx;
 1155907:                     r11 = _closure0_slot13;
 1155908:                     r5 = r11.ZeroState;
 1155909:                     r4 = {'iconName': 'list', 'title': null, 'subtitle': null, 'accentColor': null};
 1155910:                     r25 = _closure0_slot16;
 1155911:                     r26 = r25.i18n;
 1155912:                     r24 = r26.t;
 1155913:                     r10 = 'recordings.noRecordings';
 1155914:                     r10 = r24.bind(r26)(r10);
 1155915:                     r4[1] = r10;
 1155916:                     r26 = r25.i18n;
 1155917:                     r24 = r26.t;
 1155918:                     r10 = 'recordings.noMatchingTags';
 1155919:                     r10 = r24.bind(r26)(r10);
 1155920:                     r4[2] = r10;
 1155921:                     r4[3] = r7;
 1155922:                     r10 = r6.bind(r2)(r5, r4);
 1155923:                     r4 = r30.length;
 1155924:                     if(!(r4 !== r0)) { _fun18565_ip = 1443; continue _fun18565 }
 1155925: case 738:
 1155926:                     r6 = r9.jsxs;
 1155927:                     r5 = _closure0_slot23;
 1155928:                     r4 = {'accentColor': null, 'selectionEnabled': null, 'setSelectionEnabled': null, 'selectedIndexes': null, 'setSelectedIndexes': null, 'items': null, 'onItemPress': null, 'navigation': null, 'bottomActions': null, 'children': null};
 1155929:                     r4[0] = r7;
 1155930:                     r4[1] = r12;
 1155931:                     r4[2] = r22;
 1155932:                     r4[3] = r27;
 1155933:                     r4[4] = r13;
 1155934:                     r22 = r30.map;
 1155935:                     r13 = function(a0) { // Environment: r21
 1155936:                         r2 = _closure0_slot20;
 1155937:                         r3 = r2.jsx;
 1155938:                         r2 = _closure0_slot25;
 1155939:                         r1 = {'accentColor': null};
 1155940:                         r4 = _closure1_slot10;
 1155941:                         r1[0] = r4;
 1155942:                         r5 = a0;
 1155943:                         r6 = r1;
 1155944:                         r4 = copyDataProperties(r7, r6);
 1155945:                         r0 = undefined;
 1155946:                         r1 = r3.bind(r0)(r2, r1);
 1155947:                         return r1;
 1155948:                     };
 1155949:                     r13 = r22.bind(r30)(r13);
 1155950:                     r4[5] = r13;
 1155951:                     r13 = function(a0) { // Original name: onItemPress, environment: r21
 1155952:                         r4 = _closure1_slot0;
 1155953:                         r3 = r4.navigate;
 1155954:                         r2 = {'path': null, 'fromScreen': null};
 1155955:                         r5 = _closure1_slot11;
 1155956:                         r1 = a0;
 1155957:                         r1 = r5[r1];
 1155958:                         r1 = r1.path;
 1155959:                         r2[0] = r1;
 1155960:                         r1 = _closure0_slot16;
 1155961:                         r6 = r1.i18n;
 1155962:                         r5 = r6.t;
 1155963:                         r1 = 'screenTitle.recordings';
 1155964:                         r1 = r5.bind(r6)(r1);
 1155965:                         r2[1] = r1;
 1155966:                         r1 = 'Details';
 1155967:                         r1 = r3.bind(r4)(r1, r2);
 1155968:                         r0 = undefined;
 1155969:                         return r0;
 1155970:                     };
 1155971:                     r4[6] = r13;
 1155972:                     r4[7] = r14;
 1155973:                     r28 = r9.jsx;
 1155974:                     r22 = _closure0_slot14;
 1155975:                     r26 = r22.TouchIcon;
 1155976:                     r24 = {'iconName': 'trash', 'disabled': null, 'onPress': null, 'text': null, 'small': true, 'accentColor': null};
 1155977:                     r13 = r27.length;
 1155978:                     r1 = r13 === r0;
 1155979:                     r24[1] = r1;
 1155980:                     r13 = function() { // Original name: onPress, environment: r21
 1155981:                         _fun28661: for(var _fun28661_ip = 0; ; ) switch(_fun28661_ip) {
 1155982: case 0:
 1155983:                             r6 = _closure1_slot3;
 1155984:                             r5 = r6.length;
 1155985:                             r0 = 0;
 1155986:                             if(!(r5 !== r0)) { _fun28661_ip = 302; continue _fun28661 }
 1155987: case 21:
 1155988:                             r7 = r6.map;
 1155989:                             r5 = function(a0) { // Environment: r4
 1155990:                                 r1 = _closure1_slot11;
 1155991:                                 r0 = a0;
 1155992:                                 r0 = r1[r0];
 1155993:                                 return r0;
 1155994:                             };
 1155995:                             r8 = r7.bind(r6)(r5);
 1155996:                             r7 = r8.filter;
 1155997:                             r2 = undefined;
 1155998:                             r5 = function(a0) {
 1155999:                                 r1 = a0;
 1156000:                                 r1 = r1.backedUp;
 1156001:                                 r0 = !r1;
 1156002:                                 return r0;
 1156003:                             };
 1156004:                             r5 = r7.bind(r8)(r5);
 1156005:                             r7 = _closure1_slot1;
 1156006:                             r7 = r7.backupEnabled;
 1156007:                             r1 = !r7;
 1156008:                             r1 = !r1;
 1156009:                             if(!r1) { _fun28661_ip = 81; continue _fun28661 }
 1156010: case 72:
 1156011:                             r5 = r5.length;
 1156012:                             r1 = r5 > r0;
 1156013: case 81:
 1156014:                             r8 = 'Warning: Unbacked Up Data';
 1156015:                             if(r1) { _fun28661_ip = 114; continue _fun28661 }
 1156016: case 88:
 1156017:                             r5 = _closure0_slot16;
 1156018:                             r9 = r5.i18n;
 1156019:                             r7 = r9.t;
 1156020:                             r5 = 'recordings.confirmDeletion';
 1156021:                             r8 = r7.bind(r9)(r5);
 1156022: case 114:
 1156023:                             r7 = 'Some selected recordings have not been backed up to the cloud yet. Deleting them will permanently lose the data. Are you sure you want to delete?';
 1156024:                             if(r1) { _fun28661_ip = 163; continue _fun28661 }
 1156025: case 121:
 1156026:                             r5 = _closure0_slot16;
 1156027:                             r11 = r5.i18n;
 1156028:                             r10 = r11.t;
 1156029:                             r9 = {'count': null};
 1156030:                             r5 = r6.length;
 1156031:                             r9[0] = r5;
 1156032:                             r5 = 'recordings.deleteConfirmation';
 1156033:                             r7 = r10.bind(r11)(r5, r9);
 1156034: case 163:
 1156035:                             r5 = r6.map;
 1156036:                             r4 = function(a0) { // Environment: r4
 1156037:                                 r1 = _closure1_slot11;
 1156038:                                 r0 = a0;
 1156039:                                 r0 = r1[r0];
 1156040:                                 return r0;
 1156041:                             };
 1156042:                             r4 = r5.bind(r6)(r4);
 1156043:                             var _closure2_slot0 = r4;
 1156044:                             r4 = _closure0_slot8;
 1156045:                             r6 = r4.Alert;
 1156046:                             r5 = r6.alert;
 1156047:                             r9 = {'text': null, 'style': 'cancel'};
 1156048:                             r4 = _closure0_slot16;
 1156049:                             r13 = r4.i18n;
 1156050:                             r12 = r13.t;
 1156051:                             r4 = 'common.cancel';
 1156052:                             r4 = r12.bind(r13)(r4);
 1156053:                             r9[0] = r4;
 1156054:                             r4 = new Array(2);
 1156055:                             r4[0] = r9;
 1156056:                             r9 = {'text': null, 'style': 'destructive', 'onPress': null};
 1156057:                             r11 = _closure0_slot16;
 1156058:                             r13 = r11.i18n;
 1156059:                             r12 = r13.t;
 1156060:                             r11 = 'common.ok';
 1156061:                             r11 = r12.bind(r13)(r11);
 1156062:                             r9[0] = r11;
 1156063:                             r10 = function() { // Original name: deleteLocal, environment: r10
 1156064:                                 r3 = _closure1_slot4;
 1156065:                                 r1 = false;
 1156066:                                 r0 = undefined;
 1156067:                                 r3 = r3.bind(r0)(r1);
 1156068:                                 r3 = _closure1_slot2;
 1156069:                                 r2 = function(a0) { // Environment: r2
 1156070:                                     r1 = _closure0_slot14;
 1156071:                                     r3 = r1.deletePaths;
 1156072:                                     r4 = _closure2_slot0;
 1156073:                                     r2 = r4.map;
 1156074:                                     r0 = undefined;
 1156075:                                     r1 = function(a0) {
 1156076:                                         r0 = a0;
 1156077:                                         r0 = r0.path;
 1156078:                                         return r0;
 1156079:                                     };
 1156080:                                     r2 = r2.bind(r4)(r1);
 1156081:                                     r1 = a0;
 1156082:                                     r1 = r3.bind(r0)(r1, r2);
 1156083:                                     return r1;
 1156084:                                 };
 1156085:                                 r2 = r3.bind(r0)(r2);
 1156086:                                 return r0;
 1156087:                             };
 1156088:                             r9[2] = r10;
 1156089:                             r4[1] = r9;
 1156090:                             r4 = r5.bind(r6)(r8, r7, r4);
 1156091:                             return r2;
 1156092: case 302:
 1156093:                             r2 = undefined;
 1156094:                             return r2;
 1156095:                         }
 1156096:                     };
 1156097:                     r24[2] = r13;
 1156098:                     r31 = r25.i18n;
 1156099:                     r29 = r31.t;
 1156100:                     r13 = 'common.delete';
 1156101:                     r13 = r29.bind(r31)(r13);
 1156102:                     r24[3] = r13;
 1156103:                     r24[5] = r7;
 1156104:                     r13 = '1';
 1156105:                     r24 = r28.bind(r2)(r26, r24, r13);
 1156106:                     r13 = new Array(3);
 1156107:                     r13[0] = r24;
 1156108:                     r29 = r9.jsx;
 1156109:                     r28 = r22.TouchIcon;
 1156110:                     r26 = {'disabled': null, 'iconName': 'pricetags', 'onPress': null, 'text': null, 'small': true, 'accentColor': null};
 1156111:                     r24 = r27.length;
 1156112:                     r1 = r24 === r0;
 1156113:                     r26[0] = r1;
 1156114:                     r24 = function() { // Original name: onPress, environment: r21
 1156115:                         _fun28662: for(var _fun28662_ip = 0; ; ) switch(_fun28662_ip) {
 1156116: case 0:
 1156117:                             r8 = _closure1_slot3;
 1156118:                             r4 = r8.length;
 1156119:                             r0 = 0;
 1156120:                             if(!(r4 !== r0)) { _fun28662_ip = 78; continue _fun28662 }
 1156121: case 18:
 1156122:                             r4 = _closure1_slot4;
 1156123:                             r2 = false;
 1156124:                             r1 = undefined;
 1156125:                             r4 = r4.bind(r1)(r2);
 1156126:                             r6 = _closure1_slot0;
 1156127:                             r5 = r6.navigate;
 1156128:                             r4 = {'paths': null};
 1156129:                             r7 = r8.map;
 1156130:                             r3 = function(a0) { // Environment: r3
 1156131:                                 r1 = _closure1_slot11;
 1156132:                                 r0 = a0;
 1156133:                                 r0 = r1[r0];
 1156134:                                 r0 = r0.path;
 1156135:                                 return r0;
 1156136:                             };
 1156137:                             r3 = r7.bind(r8)(r3);
 1156138:                             r4[0] = r3;
 1156139:                             r3 = 'Tags';
 1156140:                             r3 = r5.bind(r6)(r3, r4);
 1156141:                             return r1;
 1156142: case 78:
 1156143:                             r1 = undefined;
 1156144:                             return r1;
 1156145:                         }
 1156146:                     };
 1156147:                     r26[2] = r24;
 1156148:                     r32 = r25.i18n;
 1156149:                     r31 = r32.t;
 1156150:                     r24 = 'common.tags';
 1156151:                     r24 = r31.bind(r32)(r24);
 1156152:                     r26[3] = r24;
 1156153:                     r26[5] = r7;
 1156154:                     r24 = '2';
 1156155:                     r24 = r29.bind(r2)(r28, r26, r24);
 1156156:                     r13[1] = r24;
 1156157:                     r26 = r9.jsx;
 1156158:                     r24 = r22.TouchIcon;
 1156159:                     r22 = {'disabled': null, 'iconName': 'arrow-redo', 'onPress': null, 'text': null, 'small': true, 'accentColor': null};
 1156160:                     r27 = r27.length;
 1156161:                     r1 = r27 === r0;
 1156162:                     r22[0] = r1;
 1156163:                     r21 = function() { // Original name: onPress, environment: r21
 1156164:                         _fun28663: for(var _fun28663_ip = 0; ; ) switch(_fun28663_ip) {
 1156165: case 0:
 1156166:                             r8 = _closure1_slot3;
 1156167:                             r4 = r8.length;
 1156168:                             r0 = 0;
 1156169:                             if(!(r4 !== r0)) { _fun28663_ip = 108; continue _fun28663 }
 1156170: case 18:
 1156171:                             r4 = _closure1_slot4;
 1156172:                             r2 = false;
 1156173:                             r1 = undefined;
 1156174:                             r4 = r4.bind(r1)(r2);
 1156175:                             r6 = _closure1_slot0;
 1156176:                             r5 = r6.navigate;
 1156177:                             r4 = {'recordings': null, 'fromScreen': null};
 1156178:                             r7 = r8.map;
 1156179:                             r3 = function(a0) { // Environment: r3
 1156180:                                 r1 = _closure1_slot11;
 1156181:                                 r0 = a0;
 1156182:                                 r0 = r1[r0];
 1156183:                                 return r0;
 1156184:                             };
 1156185:                             r3 = r7.bind(r8)(r3);
 1156186:                             r4[0] = r3;
 1156187:                             r3 = _closure0_slot16;
 1156188:                             r8 = r3.i18n;
 1156189:                             r7 = r8.t;
 1156190:                             r3 = 'screenTitle.recordings';
 1156191:                             r3 = r7.bind(r8)(r3);
 1156192:                             r4[1] = r3;
 1156193:                             r3 = 'Export';
 1156194:                             r3 = r5.bind(r6)(r3, r4);
 1156195:                             return r1;
 1156196: case 108:
 1156197:                             r1 = undefined;
 1156198:                             return r1;
 1156199:                         }
 1156200:                     };
 1156201:                     r22[2] = r21;
 1156202:                     r28 = r25.i18n;
 1156203:                     r27 = r28.t;
 1156204:                     r21 = 'common.export';
 1156205:                     r21 = r27.bind(r28)(r21);
 1156206:                     r22[3] = r21;
 1156207:                     r22[5] = r7;
 1156208:                     r21 = '3';
 1156209:                     r21 = r26.bind(r2)(r24, r22, r21);
 1156210:                     r13[2] = r21;
 1156211:                     r4[8] = r13;
 1156212:                     r22 = r9.jsx;
 1156213:                     r27 = _closure0_slot8;
 1156214:                     r21 = r27.Text;
 1156215:                     r13 = {'style': null, 'children': null};
 1156216:                     r24 = {'fontSize': 16, 'textAlign': 'center', 'color': null, 'paddingVertical': 20, 'fontFamily': null};
 1156217:                     r26 = _closure0_slot11;
 1156218:                     r28 = r26.default;
 1156219:                     r28 = r28.lightgrey1;
 1156220:                     r24[2] = r28;
 1156221:                     r28 = r26.default;
 1156222:                     r28 = r28.regularFont;
 1156223:                     r24[4] = r28;
 1156224:                     r13[0] = r24;
 1156225:                     r29 = r25.i18n;
 1156226:                     r28 = r29.t;
 1156227:                     r24 = {'filtered': null, 'total': null, 'plural': null};
 1156228:                     r30 = r30.length;
 1156229:                     r24[0] = r30;
 1156230:                     r30 = r23.length;
 1156231:                     r24[1] = r30;
 1156232:                     r30 = r23.length;
 1156233:                     r23 = '';
 1156234:                     r0 = 1;
 1156235:                     if(!(r30 !== r0)) { _fun18565_ip = 1193; continue _fun18565 }
 1156236: case 1189:
 1156237:                     r23 = 's';
 1156238: case 1193:
 1156239:                     r24[2] = r23;
 1156240:                     r23 = 'recordings.showingCount';
 1156241:                     r23 = r28.bind(r29)(r23, r24);
 1156242:                     r13[1] = r23;
 1156243:                     r21 = r22.bind(r2)(r21, r13);
 1156244:                     r13 = new Array(2);
 1156245:                     r13[0] = r21;
 1156246:                     r21 = !r12;
 1156247:                     if(r12) { _fun18565_ip = 1429; continue _fun18565 }
 1156248: case 1234:
 1156249:                     r24 = r9.jsx;
 1156250:                     r22 = _closure0_slot10;
 1156251:                     r23 = r22.Button;
 1156252:                     r22 = {'icon': null, 'buttonStyle': null, 'containerStyle': null, 'onPress': null, 'title': null, 'titleStyle': null};
 1156253:                     r29 = r9.jsx;
 1156254:                     r28 = r27.View;
 1156255:                     r27 = {'style': null, 'children': null};
 1156256:                     r30 = {'paddingHorizontal': 8};
 1156257:                     r27[0] = r30;
 1156258:                     r32 = r9.jsx;
 1156259:                     r30 = _closure0_slot3;
 1156260:                     r31 = r30.default;
 1156261:                     r30 = {'name': 'broom', 'size': 12, 'color': 'white', 'iconStyle': 'solid'};
 1156262:                     r30 = r32.bind(r2)(r31, r30);
 1156263:                     r27[1] = r30;
 1156264:                     r27 = r29.bind(r2)(r28, r27);
 1156265:                     r22[0] = r27;
 1156266:                     r27 = {'backgroundColor': null};
 1156267:                     r28 = r26.default;
 1156268:                     r28 = r28.grey5;
 1156269:                     r27[0] = r28;
 1156270:                     r22[1] = r27;
 1156271:                     r27 = _closure0_slot30;
 1156272:                     r27 = r27.button;
 1156273:                     r22[2] = r27;
 1156274:                     r27 = function() { // Original name: onPress, environment: r8
 1156275:                         r0 = true;
 1156276:                         var _closure1_slot0 = r0;
 1156277:                         r3 = _closure0_slot0;
 1156278:                         r5 = r3.default;
 1156279:                         r4 = r5.clearDiskCache;
 1156280:                         r4 = r4.bind(r5)();
 1156281:                         r4 = r3.default;
 1156282:                         r3 = r4.clearMemoryCache;
 1156283:                         r3 = r3.bind(r4)();
 1156284:                         r3 = _closure0_slot14;
 1156285:                         r3 = r3.getFormatOptions;
 1156286:                         r0 = undefined;
 1156287:                         r5 = r3.bind(r0)();
 1156288:                         r4 = r5.map;
 1156289:                         r3 = function(a0) {
 1156290:                             r0 = a0;
 1156291:                             r0 = r0.id;
 1156292:                             return r0;
 1156293:                         };
 1156294:                         r5 = r4.bind(r5)(r3);
 1156295:                         var _closure1_slot1 = r5;
 1156296:                         r4 = r5.push;
 1156297:                         r3 = '.png';
 1156298:                         r3 = r4.bind(r5)(r3);
 1156299:                         r3 = _closure0_slot9;
 1156300:                         r3 = r3.default;
 1156301:                         r4 = r3.fs;
 1156302:                         r3 = r4.ls;
 1156303:                         r2 = _closure0_slot21;
 1156304:                         r3 = r3.bind(r4)(r2);
 1156305:                         r2 = r3.then;
 1156306:                         r1 = async function(a0) { // Environment: r1
 1156307:                             r0 = undefined;
 1156308:                             r1 = undefined;
 1156309:                             r1 = arguments;
 1156310:                             r4 = r1;
 1156311:                             r3 = makeAsyncIterator;
 1156312:                             r2 = function* (a0) { // Original name: ?anon_0_, environment: r1
 1156313:                                 r2 = a0;
 1156314:                                 var _closure2_slot0 = r2;
 1156315:                                 r0 = 0;
 1156316:                                 var _closure2_slot3 = r0;
 1156317:                                 var _closure2_slot4 = r0;
 1156318:                                 r1 = function* (a0) { // Original name: ?anon_0_, environment: r1
 1156319:                                     _fun37784: for(var _fun37784_ip = 0; ; ) switch(_fun37784_ip) {
 1156320: case 0:
 1156321:                                         r0 = _closure2_slot4;
 1156322:                                         r2 = r0;
 1156323:                                         r4 = 2;
 1156324:                                         if(!(r0 !== r4)) { _fun37784_ip = 528; continue _fun37784 }
 1156325: case 20:
 1156326:                                         r0 = arguments[1];
~~~

### Function: SortByView
Occurrences: 1

#### Occurrence 1: line 1157505

~~~text
 1157497:                     r0 = undefined;
 1157498:                     r4 = r6.bind(r0)(r5, r4);
 1157499:                     r1[1] = r4;
 1157500:                     r1 = r3.bind(r0)(r2, r1);
 1157501:                     return r1;
 1157502:                 }
 1157503:             };
 1157504:             var _closure0_slot28 = r6;
 1157505:             r6 = function(a0) { // Original name: SortByView, environment: r2
 1157506:                 _fun18573: for(var _fun18573_ip = 0; ; ) switch(_fun18573_ip) {
 1157507: case 0:
 1157508:                     r6 = a0;
 1157509:                     r7 = r6.showActionSheetWithOptions;
 1157510:                     var _closure1_slot0 = r7;
 1157511:                     r32 = r6.sort;
 1157512:                     r7 = r6.setSort;
 1157513:                     var _closure1_slot1 = r7;
 1157514:                     r16 = r6.allTags;
 1157515:                     r19 = r6.selectedTags;
 1157516:                     var _closure1_slot2 = r19;
 1157517:                     r7 = r6.setSelectedTags;
 1157518:                     var _closure1_slot3 = r7;
 1157519:                     r22 = r6.accentColor;
 1157520:                     var _closure1_slot4 = r22;
 1157521:                     r6 = r6.navigation;
 1157522:                     var _closure1_slot5 = r6;
 1157523:                     r4 = undefined;
 1157524:                     var _closure1_slot6 = r4;
 1157525:                     var _closure1_slot7 = r4;
 1157526:                     var _closure1_slot8 = r4;
 1157527:                     r6 = _closure0_slot12;
 1157528:                     r6 = r6.useStore;
 1157529:                     r8 = r6.bind(r4)();
 1157530:                     r7 = r8;
 1157531:                     r6 = r7[Symbol.iterator];
 1157532:                     r7 = r6().next;
 1157533:                     r7 = r7().value;
 1157534:                     r8 = r6;
 1157535:                     r3 = r8 === r4;
 1157536:                     r9 = undefined;
 1157537:                     if(r3) { _fun18573_ip = 132; continue _fun18573 }
 1157538: case 129:
 1157539:                     r9 = r7;
 1157540: case 132:
 1157541:                     _closure1_slot6 = r9;
 1157542:                     if(r3) { _fun18573_ip = 142; continue _fun18573 }
 1157543: case 139:
 1157544:                     r6.return();
 1157545: case 142:
 1157546:                     r15 = _closure0_slot7;
 1157547:                     r6 = r15.useState;
 1157548:                     r3 = null;
 1157549:                     r6 = r6.bind(r15)(r3);
 1157550:                     r10 = r6;
 1157551:                     r7 = r10[Symbol.iterator];
 1157552:                     r10 = r7().next;
 1157553:                     r6 = r10;
 1157554:                     r8 = r6().value;
 1157555:                     r6 = r7;
 1157556:                     r3 = r6 === r4;
 1157557:                     r6 = undefined;
 1157558:                     if(r3) { _fun18573_ip = 186; continue _fun18573 }
 1157559: case 183:
 1157560:                     r6 = r8;
 1157561: case 186:
 1157562:                     _closure1_slot7 = r6;
 1157563:                     r8 = undefined;
 1157564:                     if(r3) { _fun18573_ip = 220; continue _fun18573 }
 1157565: case 195:
 1157566:                     r10 = r10().value;
 1157567:                     r11 = r7;
 1157568:                     r5 = r11 === r4;
 1157569:                     r8 = undefined;
 1157570:                     r3 = r5;
 1157571:                     if(r5) { _fun18573_ip = 220; continue _fun18573 }
 1157572: case 214:
 1157573:                     r8 = r10;
 1157574:                     r3 = r5;
 1157575: case 220:
 1157576:                     _closure1_slot8 = r8;
 1157577:                     if(r3) { _fun18573_ip = 230; continue _fun18573 }
 1157578: case 227:
 1157579:                     r7.return();
 1157580: case 230:
 1157581:                     r7 = _closure0_slot19;
 1157582:                     r7 = r7.useHorizontalSafePadding;
 1157583:                     r11 = r7.bind(r4)();
 1157584:                     r10 = r15.useEffect;
 1157585:                     r8 = new Array(0);
 1157586:                     r7 = function() { // Environment: r14
 1157587:                         r1 = _closure0_slot2;
 1157588:                         r3 = r1.default;
 1157589:                         r2 = r3.fetch;
 1157590:                         r4 = r2.bind(r3)();
 1157591:                         r3 = r4.then;
 1157592:                         r2 = function(a0) { // Environment: r0
 1157593:                             r2 = _closure1_slot8;
 1157594:                             r0 = undefined;
 1157595:                             r1 = a0;
 1157596:                             r1 = r2.bind(r0)(r1);
 1157597:                             return r0;
 1157598:                         };
 1157599:                         r2 = r3.bind(r4)(r2);
 1157600:                         r2 = r1.default;
 1157601:                         r1 = r2.addEventListener;
 1157602:                         r0 = function(a0) { // Environment: r0
 1157603:                             r2 = _closure1_slot8;
 1157604:                             r0 = undefined;
 1157605:                             r1 = a0;
 1157606:                             r1 = r2.bind(r0)(r1);
 1157607:                             return r0;
 1157608:                         };
 1157609:                         r0 = r1.bind(r2)(r0);
 1157610:                         return r0;
 1157611:                     };
 1157612:                     r7 = r10.bind(r15)(r7, r8);
 1157613:                     r10 = r15.useMemo;
 1157614:                     r7 = r9.recordings;
 1157615:                     r8 = new Array(1);
 1157616:                     r8[0] = r7;
 1157617:                     r7 = function() { // Environment: r14
 1157618:                         _fun28675: for(var _fun28675_ip = 0; ; ) switch(_fun28675_ip) {
 1157619: case 0:
 1157620:                             r0 = _closure1_slot6;
 1157621:                             r2 = r0.recordings;
 1157622:                             if(r2) { _fun28675_ip = 20; continue _fun28675 }
 1157623: case 16:
 1157624:                             r2 = new Array(0);
 1157625: case 20:
 1157626:                             r1 = r2.filter;
 1157627:                             r0 = _closure0_slot17;
 1157628:                             r0 = r0.isPendingBackup;
 1157629:                             r0 = r1.bind(r2)(r0);
 1157630:                             r0 = r0.length;
 1157631:                             return r0;
 1157632:                         }
 1157633:                     };
 1157634:                     r7 = r10.bind(r15)(r7, r8);
 1157635:                     r12 = r15.useMemo;
 1157636:                     r8 = r9.recordings;
 1157637:                     r10 = new Array(1);
 1157638:                     r10[0] = r8;
 1157639:                     r8 = function() { // Environment: r14
 1157640:                         _fun28676: for(var _fun28676_ip = 0; ; ) switch(_fun28676_ip) {
 1157641: case 0:
 1157642:                             r0 = _closure1_slot6;
 1157643:                             r2 = r0.recordings;
 1157644:                             if(r2) { _fun28676_ip = 20; continue _fun28676 }
 1157645: case 16:
 1157646:                             r2 = new Array(0);
 1157647: case 20:
 1157648:                             r1 = r2.some;
 1157649:                             r0 = function(a0) { // Environment: r0
 1157650:                                 _fun35181: for(var _fun35181_ip = 0; ; ) switch(_fun35181_ip) {
 1157651: case 0:
 1157652:                                     r3 = a0;
 1157653:                                     r2 = _closure0_slot17;
 1157654:                                     r1 = r2.isPendingBackup;
 1157655:                                     r0 = undefined;
 1157656:                                     r1 = r1.bind(r0)(r3);
 1157657:                                     if(!r1) { _fun35181_ip = 37; continue _fun35181 }
 1157658: case 26:
 1157659:                                     r2 = r2.isQuotaBlocked;
 1157660:                                     r1 = r2.bind(r0)(r3);
 1157661: case 37:
 1157662:                                     return r1;
 1157663:                                 }
 1157664:                             };
 1157665:                             r0 = r1.bind(r2)(r0);
 1157666:                             return r0;
 1157667:                         }
 1157668:                     };
 1157669:                     r8 = r12.bind(r15)(r8, r10);
 1157670:                     r12 = r15.useMemo;
 1157671:                     r10 = new Array(3);
 1157672:                     r10[0] = r6;
 1157673:                     r6 = r9.backupOnMobileData;
 1157674:                     r10[1] = r6;
 1157675:                     r6 = r9.emailVerified;
 1157676:                     r10[2] = r6;
 1157677:                     r6 = function() { // Environment: r14
 1157678:                         _fun28677: for(var _fun28677_ip = 0; ; ) switch(_fun28677_ip) {
 1157679: case 0:
 1157680:                             r1 = _closure1_slot6;
 1157681:                             r3 = r1.emailVerified;
 1157682:                             if(r3) { _fun28677_ip = 20; continue _fun28677 }
 1157683: case 16:
 1157684:                             r0 = false;
 1157685:                             return r0;
 1157686: case 20:
 1157687:                             r2 = _closure1_slot7;
 1157688:                             if(r2) { _fun28677_ip = 31; continue _fun28677 }
 1157689: case 27:
 1157690:                             r0 = true;
 1157691:                             return r0;
 1157692: case 31:
 1157693:                             r3 = r2.isConnected;
 1157694:                             if(!r3) { _fun28677_ip = 49; continue _fun28677 }
 1157695: case 40:
 1157696:                             r3 = r2.isInternetReachable;
 1157697:                             if(r3) { _fun28677_ip = 53; continue _fun28677 }
 1157698: case 49:
 1157699:                             r0 = false;
 1157700:                             return r0;
 1157701: case 53:
 1157702:                             r3 = r2.type;
 1157703:                             r2 = 'cellular';
 1157704:                             if(!(r3 === r2)) { _fun28677_ip = 79; continue _fun28677 }
 1157705: case 66:
 1157706:                             r1 = r1.backupOnMobileData;
 1157707:                             if(r1) { _fun28677_ip = 79; continue _fun28677 }
 1157708: case 75:
 1157709:                             r0 = false;
 1157710:                             return r0;
 1157711: case 79:
 1157712:                             r0 = true;
 1157713:                             return r0;
 1157714:                         }
 1157715:                     };
 1157716:                     r6 = r12.bind(r15)(r6, r10);
 1157717:                     r1 = 0;
 1157718:                     r3 = r32 !== r1;
 1157719:                     if(r3) { _fun18573_ip = 386; continue _fun18573 }
 1157720: case 377:
 1157721:                     r10 = r16.length;
 1157722:                     r3 = r10 === r1;
 1157723: case 386:
 1157724:                     r20 = _closure0_slot11;
 1157725:                     r10 = r20.default;
 1157726:                     r28 = r10.grey3;
 1157727:                     r9 = r9.backupEnabled;
 1157728:                     r27 = 'cloud-offline';
 1157729:                     if(!r9) { _fun18573_ip = 442; continue _fun18573 }
 1157730: case 413:
 1157731:                     r27 = 'alert-circle';
 1157732:                     if(r8) { _fun18573_ip = 442; continue _fun18573 }
 1157733: case 420:
 1157734:                     r5 = r7 > r1;
 1157735:                     r27 = 'cloud-done';
 1157736:                     if(!r5) { _fun18573_ip = 442; continue _fun18573 }
 1157737: case 431:
 1157738:                     r27 = 'cloud-upload';
 1157739:                     if(r6) { _fun18573_ip = 442; continue _fun18573 }
 1157740: case 438:
 1157741:                     r27 = 'cloud';
 1157742: case 442:
 1157743:                     r17 = _closure0_slot20;
 1157744:                     r8 = r17.jsxs;
 1157745:                     r10 = _closure0_slot8;
 1157746:                     r7 = r10.View;
 1157747:                     r6 = {'style': null, 'children': null};
 1157748:                     r9 = {'backgroundColor': null, 'borderBottomWidth': 1, 'borderBottomColor': null, 'flexDirection': 'row', 'alignItems': 'center'};
 1157749:                     r12 = r20.default;
 1157750:                     r12 = r12.white;
 1157751:                     r9[0] = r12;
 1157752:                     r12 = r20.default;
 1157753:                     r12 = r12.grey5;
 1157754:                     r9[2] = r12;
 1157755:                     r37 = r9;
 1157756:                     r36 = r11;
 1157757:                     r11 = copyDataProperties(r38, r37);
 1157758:                     r6[0] = r9;
 1157759:                     r12 = r17.jsx;
 1157760:                     r11 = r10.TouchableOpacity;
 1157761:                     r9 = {'onPress': null, 'children': null};
 1157762:                     r15 = function() { // Original name: onPress, environment: r14
 1157763:                         r3 = _closure1_slot5;
 1157764:                         r2 = r3.navigate;
 1157765:                         r1 = 'Cloud';
 1157766:                         r1 = r2.bind(r3)(r1);
 1157767:                         r0 = undefined;
 1157768:                         return r0;
 1157769:                     };
 1157770:                     r9[0] = r15;
 1157771:                     r21 = r17.jsx;
 1157772:                     r18 = r10.View;
 1157773:                     r15 = {'style': null, 'children': null};
 1157774:                     r23 = {'flexDirection': 'row', 'alignItems': 'center', 'paddingVertical': 12, 'paddingLeft': 12};
 1157775:                     r15[0] = r23;
 1157776:                     r26 = r17.jsx;
 1157777:                     r24 = _closure0_slot4;
 1157778:                     r25 = r24.default;
 1157779:                     r23 = {'name': null, 'size': 20, 'style': null};
 1157780:                     r23[0] = r27;
 1157781:                     r27 = {'color': null};
 1157782:                     r27[0] = r28;
 1157783:                     r23[2] = r27;
 1157784:                     r23 = r26.bind(r4)(r25, r23);
 1157785:                     r15[1] = r23;
 1157786:                     r15 = r21.bind(r4)(r18, r15);
 1157787:                     r9[1] = r15;
 1157788:                     r11 = r12.bind(r4)(r11, r9);
 1157789:                     r9 = new Array(4);
 1157790:                     r9[0] = r11;
 1157791:                     r15 = r17.jsx;
 1157792:                     r12 = r10.TouchableOpacity;
 1157793:                     r11 = {'onPress': null, 'children': null};
 1157794:                     r18 = function() { // Original name: onPress, environment: r14
 1157795:                         r3 = _closure1_slot5;
 1157796:                         r2 = r3.navigate;
 1157797:                         r1 = 'File Server';
 1157798:                         r1 = r2.bind(r3)(r1);
 1157799:                         r0 = undefined;
 1157800:                         return r0;
 1157801:                     };
 1157802:                     r11[0] = r18;
 1157803:                     r23 = r17.jsx;
 1157804:                     r21 = r10.View;
 1157805:                     r18 = {'style': null, 'children': null};
 1157806:                     r25 = {'flexDirection': 'row', 'alignItems': 'center', 'paddingVertical': 12, 'paddingLeft': 12};
 1157807:                     r18[0] = r25;
 1157808:                     r26 = r17.jsx;
 1157809:                     r25 = r24.default;
 1157810:                     r24 = {'name': 'wifi', 'size': 20, 'style': null};
 1157811:                     r27 = {'color': null};
 1157812:                     r28 = r20.default;
 1157813:                     r28 = r28.grey3;
 1157814:                     r27[0] = r28;
 1157815:                     r24[2] = r27;
 1157816:                     r24 = r26.bind(r4)(r25, r24);
 1157817:                     r18[1] = r24;
 1157818:                     r18 = r23.bind(r4)(r21, r18);
 1157819:                     r11[1] = r18;
 1157820:                     r11 = r15.bind(r4)(r12, r11);
 1157821:                     r9[1] = r11;
 1157822:                     r18 = r17.jsx;
 1157823:                     r12 = r10.TouchableOpacity;
 1157824:                     r11 = {'onPress': null, 'children': null};
 1157825:                     r15 = function() { // Original name: onPress, environment: r14
 1157826:                         r4 = _closure1_slot0;
 1157827:                         r5 = _closure1_slot4;
 1157828:                         r2 = _closure1_slot1;
 1157829:                         var _closure2_slot0 = r2;
 1157830:                         r2 = _closure0_slot13;
 1157831:                         r3 = r2.openActionSheet;
 1157832:                         r2 = {'options': null, 'cancelButtonIndex': 6, 'tintColor': null};
 1157833:                         r7 = _closure0_slot16;
 1157834:                         r9 = r7.i18n;
 1157835:                         r8 = r9.t;
 1157836:                         r6 = 'recordings.sortOptions.newest';
 1157837:                         r8 = r8.bind(r9)(r6);
 1157838:                         r6 = new Array(7);
 1157839:                         r6[0] = r8;
 1157840:                         r10 = r7.i18n;
 1157841:                         r9 = r10.t;
 1157842:                         r8 = 'recordings.sortOptions.oldest';
 1157843:                         r8 = r9.bind(r10)(r8);
 1157844:                         r6[1] = r8;
 1157845:                         r10 = r7.i18n;
 1157846:                         r9 = r10.t;
 1157847:                         r8 = 'recordings.sortOptions.longestDuration';
 1157848:                         r8 = r9.bind(r10)(r8);
 1157849:                         r6[2] = r8;
 1157850:                         r10 = r7.i18n;
 1157851:                         r9 = r10.t;
 1157852:                         r8 = 'recordings.sortOptions.shortestDuration';
 1157853:                         r8 = r9.bind(r10)(r8);
 1157854:                         r6[3] = r8;
 1157855:                         r10 = r7.i18n;
 1157856:                         r9 = r10.t;
 1157857:                         r8 = 'recordings.sortOptions.nameAZ';
 1157858:                         r8 = r9.bind(r10)(r8);
 1157859:                         r6[4] = r8;
 1157860:                         r10 = r7.i18n;
 1157861:                         r9 = r10.t;
 1157862:                         r8 = 'recordings.sortOptions.nameZA';
 1157863:                         r8 = r9.bind(r10)(r8);
 1157864:                         r6[5] = r8;
 1157865:                         r9 = r7.i18n;
 1157866:                         r8 = r9.t;
 1157867:                         r7 = 'common.cancel';
 1157868:                         r7 = r8.bind(r9)(r7);
 1157869:                         r6[6] = r7;
 1157870:                         r2[0] = r6;
 1157871:                         r2[2] = r5;
 1157872:                         r0 = undefined;
 1157873:                         r1 = function(a0) { // Environment: r1
 1157874:                             _fun28683: for(var _fun28683_ip = 0; ; ) switch(_fun28683_ip) {
 1157875: case 0:
 1157876:                                 r3 = a0;
 1157877:                                 r0 = 6;
 1157878:                                 if(!(r3 !== r0)) { _fun28683_ip = 26; continue _fun28683 }
 1157879: case 10:
 1157880:                                 r2 = _closure2_slot0;
 1157881:                                 r1 = undefined;
 1157882:                                 r2 = r2.bind(r1)(r3);
 1157883:                                 return r1;
 1157884: case 26:
 1157885:                                 r1 = undefined;
 1157886:                                 return r1;
 1157887:                             }
 1157888:                         };
 1157889:                         r1 = r3.bind(r0)(r4, r2, r1);
 1157890:                         return r0;
 1157891:                     };
 1157892:                     r11[0] = r15;
 1157893:                     r25 = r17.jsxs;
 1157894:                     r24 = r10.View;
 1157895:                     r23 = {'style': null, 'children': null};
 1157896:                     r15 = {'flexDirection': 'row', 'alignItems': 'center', 'paddingVertical': 12, 'paddingHorizontal': 12};
 1157897:                     r23[0] = r15;
 1157898:                     r26 = r17.jsx;
 1157899:                     r15 = _closure0_slot3;
 1157900:                     r21 = r15.default;
 1157901:                     r15 = r22;
 1157902:                     if(!(r32 === r1)) { _fun18573_ip = 867; continue _fun18573 }
 1157903: case 857:
 1157904:                     r27 = r20.default;
 1157905:                     r15 = r27.grey3;
 1157906: case 867:
 1157907:                     r27 = {'color': null, 'marginRight': null};
 1157908:                     r27[0] = r15;
 1157909:                     r0 = 0;
 1157910:                     if(!r3) { _fun18573_ip = 885; continue _fun18573 }
 1157911: case 882:
 1157912:                     r0 = 7;
 1157913: case 885:
 1157914:                     r15 = {'name': 'sort', 'size': 20, 'style': null, 'iconStyle': 'solid'};
 1157915:                     r27[1] = r0;
 1157916:                     r15[2] = r27;
 1157917:                     r15 = r26.bind(r4)(r21, r15);
 1157918:                     r26 = new Array(2);
 1157919:                     r26[0] = r15;
 1157920:                     r15 = _closure0_slot13;
 1157921:                     r28 = r15.renderIf;
 1157922:                     r30 = r17.jsx;
 1157923:                     r29 = r10.Text;
 1157924:                     r27 = {'style': null, 'children': null};
 1157925:                     r21 = {'fontSize': 16, 'color': null, 'fontFamily': null};
 1157926:                     r31 = r20.default;
 1157927:                     r31 = r31.grey3;
 1157928:                     r21[1] = r31;
 1157929:                     r31 = r20.default;
 1157930:                     r31 = r31.regularFont;
 1157931:                     r21[2] = r31;
 1157932:                     r27[0] = r21;
 1157933:                     r21 = _closure0_slot16;
 1157934:                     r34 = r21.i18n;
 1157935:                     r33 = r34.t;
 1157936:                     r31 = 'recordings.sortOptions.newest';
 1157937:                     r33 = r33.bind(r34)(r31);
 1157938:                     r31 = new Array(7);
 1157939:                     r31[0] = r33;
 1157940:                     r35 = r21.i18n;
 1157941:                     r34 = r35.t;
 1157942:                     r33 = 'recordings.sortOptions.oldest';
 1157943:                     r33 = r34.bind(r35)(r33);
 1157944:                     r31[1] = r33;
 1157945:                     r35 = r21.i18n;
 1157946:                     r34 = r35.t;
 1157947:                     r33 = 'recordings.sortOptions.longestDuration';
 1157948:                     r33 = r34.bind(r35)(r33);
 1157949:                     r31[2] = r33;
 1157950:                     r35 = r21.i18n;
 1157951:                     r34 = r35.t;
 1157952:                     r33 = 'recordings.sortOptions.shortestDuration';
 1157953:                     r33 = r34.bind(r35)(r33);
 1157954:                     r31[3] = r33;
 1157955:                     r35 = r21.i18n;
 1157956:                     r34 = r35.t;
 1157957:                     r33 = 'recordings.sortOptions.nameAZ';
 1157958:                     r33 = r34.bind(r35)(r33);
 1157959:                     r31[4] = r33;
 1157960:                     r35 = r21.i18n;
 1157961:                     r34 = r35.t;
 1157962:                     r33 = 'recordings.sortOptions.nameZA';
 1157963:                     r33 = r34.bind(r35)(r33);
 1157964:                     r31[5] = r33;
 1157965:                     r35 = r21.i18n;
 1157966:                     r34 = r35.t;
 1157967:                     r33 = 'common.cancel';
 1157968:                     r33 = r34.bind(r35)(r33);
 1157969:                     r31[6] = r33;
 1157970:                     r31 = r31[r32];
 1157971:                     r27[1] = r31;
 1157972:                     r27 = r30.bind(r4)(r29, r27);
 1157973:                     r27 = r28.bind(r4)(r3, r27);
 1157974:                     r26[1] = r27;
 1157975:                     r23[1] = r26;
 1157976:                     r23 = r25.bind(r4)(r24, r23);
 1157977:                     r11[1] = r23;
 1157978:                     r11 = r18.bind(r4)(r12, r11);
 1157979:                     r9[2] = r11;
 1157980:                     r12 = r17.jsxs;
 1157981:                     r11 = r10.ScrollView;
 1157982:                     r10 = {'horizontal': true, 'showsHorizontalScrollIndicator': false, 'contentContainerStyle': null, 'style': null, 'children': null};
 1157983:                     r18 = {'alignContent': 'center', 'alignItems': 'center'};
 1157984:                     r10[2] = r18;
 1157985:                     r18 = {'flex': 1};
 1157986:                     r10[3] = r18;
 1157987:                     r15 = r15.renderIf;
 1157988:                     r18 = r16.length;
 1157989:                     r3 = r18 > r1;
 1157990:                     r18 = r17.jsx;
 1157991:                     r17 = _closure0_slot27;
 1157992:                     r13 = {'text': null, 'fontSize': 17, 'marginBottom': 0, 'backgroundColor': null, 'borderWidth': null, 'textColor': null, 'onPress': null};
 1157993:                     r24 = r21.i18n;
 1157994:                     r23 = r24.t;
 1157995:                     r21 = 'recordings.showAll';
 1157996:                     r21 = r23.bind(r24)(r21);
 1157997:                     r13[0] = r21;
 1157998:                     r23 = r19.length;
 1157999:                     r21 = undefined;
 1158000:                     if(!(r23 === r1)) { _fun18573_ip = 1310; continue _fun18573 }
 1158001: case 1307:
 1158002:                     r21 = r22;
 1158003: case 1310:
 1158004:                     r13[3] = r21;
 1158005:                     r21 = r19.length;
 1158006:                     r0 = 1;
 1158007:                     if(!(r21 === r1)) { _fun18573_ip = 1328; continue _fun18573 }
 1158008: case 1326:
 1158009:                     r0 = 0;
 1158010: case 1328:
 1158011:                     r13[4] = r0;
 1158012:                     r19 = r19.length;
 1158013:                     if(!(r19 !== r1)) { _fun18573_ip = 1354; continue _fun18573 }
 1158014: case 1341:
 1158015:                     r19 = r20.default;
 1158016:                     r19 = r19.grey4;
 1158017:                     _fun18573_ip = 1364; continue _fun18573;
 1158018: case 1354:
 1158019:                     r20 = r20.default;
 1158020:                     r19 = r20.white;
 1158021: case 1364:
 1158022:                     r13[5] = r19;
 1158023:                     r19 = function() { // Original name: onPress, environment: r14
 1158024:                         r2 = _closure1_slot3;
 1158025:                         r0 = undefined;
 1158026:                         r1 = new Array(0);
 1158027:                         r1 = r2.bind(r0)(r1);
 1158028:                         return r0;
 1158029:                     };
 1158030:                     r13[6] = r19;
 1158031:                     r13 = r18.bind(r4)(r17, r13);
 1158032:                     r15 = r15.bind(r4)(r3, r13);
 1158033:                     r13 = new Array(2);
 1158034:                     r13[0] = r15;
 1158035:                     r15 = r16.map;
 1158036:                     r14 = function(a0, a1) { // Environment: r14
 1158037:                         _fun28682: for(var _fun28682_ip = 0; ; ) switch(_fun28682_ip) {
 1158038: case 0:
 1158039:                             r10 = a0;
 1158040:                             var _closure2_slot0 = r10;
 1158041:                             r4 = _closure0_slot20;
 1158042:                             r6 = r4.jsx;
 1158043:                             r5 = _closure0_slot27;
 1158044:                             r4 = {'text': null, 'fontSize': 17, 'marginBottom': 0, 'backgroundColor': null, 'borderWidth': null, 'textColor': null, 'onPress': null};
 1158045:                             r4[0] = r10;
 1158046:                             r9 = _closure1_slot2;
 1158047:                             r8 = r9.includes;
 1158048:                             r12 = r8.bind(r9)(r10);
 1158049:                             r2 = undefined;
 1158050:                             r8 = undefined;
 1158051:                             if(!r12) { _fun28682_ip = 68; continue _fun28682 }
 1158052: case 64:
 1158053:                             r8 = _closure1_slot4;
 1158054: case 68:
 1158055:                             r4[3] = r8;
 1158056:                             r8 = r9.includes;
 1158057:                             r8 = r8.bind(r9)(r10);
 1158058:                             r0 = 1;
 1158059:                             if(!r8) { _fun28682_ip = 90; continue _fun28682 }
 1158060: case 88:
 1158061:                             r0 = 0;
 1158062: case 90:
 1158063:                             r4[4] = r0;
 1158064:                             r8 = r9.includes;
 1158065:                             r8 = r8.bind(r9)(r10);
 1158066:                             r3 = _closure0_slot11;
 1158067:                             r3 = r3.default;
 1158068:                             if(r8) { _fun28682_ip = 124; continue _fun28682 }
 1158069: case 116:
 1158070:                             r8 = r3.grey4;
 1158071:                             _fun28682_ip = 129; continue _fun28682;
 1158072: case 124:
 1158073:                             r8 = r3.white;
 1158074: case 129:
 1158075:                             r3 = a1;
 1158076:                             r4[5] = r8;
 1158077:                             r7 = function() { // Original name: onPress, environment: r7
 1158078:                                 _fun35182: for(var _fun35182_ip = 0; ; ) switch(_fun35182_ip) {
 1158079: case 0:
 1158080:                                     r5 = _closure1_slot2;
 1158081:                                     r4 = r5.includes;
 1158082:                                     r6 = _closure2_slot0;
 1158083:                                     r4 = r4.bind(r5)(r6);
 1158084:                                     r3 = _closure1_slot3;
 1158085:                                     if(r4) { _fun35182_ip = 61; continue _fun35182 }
 1158086: case 31:
 1158087:                                     r4 = new Array(1);
 1158088:                                     r7 = 0;
 1158089:                                     r9 = r4;
 1158090:                                     r8 = r5;
 1158091:                                     r0 = arraySpread(r10, r9, r8);
 1158092:                                     r4[0] = r6;
 1158093:                                     r1 = undefined;
 1158094:                                     r4 = r3.bind(r1)(r4);
 1158095:                                     _fun35182_ip = 83; continue _fun35182;
 1158096: case 61:
 1158097:                                     r4 = r5.filter;
 1158098:                                     r2 = function(a0) { // Environment: r2
 1158099:                                         r2 = _closure2_slot0;
 1158100:                                         r1 = a0;
 1158101:                                         r0 = r1 !== r2;
 1158102:                                         return r0;
 1158103:                                     };
 1158104:                                     r2 = r4.bind(r5)(r2);
 1158105:                                     r1 = undefined;
 1158106:                                     r2 = r3.bind(r1)(r2);
 1158107: case 83:
 1158108:                                     r1 = undefined;
 1158109:                                     return r1;
 1158110:                                 }
 1158111:                             };
 1158112:                             r4[6] = r7;
 1158113:                             r3 = r6.bind(r2)(r5, r4, r3);
 1158114:                             return r3;
 1158115:                         }
 1158116:                     };
 1158117:                     r14 = r15.bind(r16)(r14);
 1158118:                     r13[1] = r14;
 1158119:                     r10[4] = r13;
 1158120:                     r10 = r12.bind(r4)(r11, r10);
 1158121:                     r9[3] = r10;
 1158122:                     r6[1] = r9;
 1158123:                     r6 = r8.bind(r4)(r7, r6);
 1158124:                     return r6;
 1158125:                 }
 1158126:             };
 1158127:             var _closure0_slot29 = r6;
 1158128:             r8 = global;
 1158129:             r10 = r8.Object;
 1158130:             r9 = r10.defineProperty;
 1158131:             r7 = '__esModule';
 1158132:             r6 = {'value': true};
 1158133:             r6 = r9.bind(r10)(r3, r7, r6);
 1158134:             r10 = r8.Object;
 1158135:             r9 = r10.defineProperty;
 1158136:             r7 = {'enumerable': true, 'get': null};
 1158137:             r6 = function() { // Original name: get, environment: r2
 1158138:                 r0 = _closure0_slot22;
 1158139:                 return r0;
 1158140:             };
 1158141:             r7[1] = r6;
 1158142:             r6 = 'default';
 1158143:             r6 = r9.bind(r10)(r3, r6, r7);
 1158144:             r6 = function(a0) { // Original name: clearExportCache, environment: r2
 1158145:                 r3 = a0;
 1158146:                 var _closure1_slot0 = r3;
 1158147:                 r0 = null;
 1158148:                 r0 = r3 == r0;
 1158149:                 r3 = _closure0_slot0;
 1158150:                 r5 = r3.default;
 1158151:                 r4 = r5.clearDiskCache;
 1158152:                 r4 = r4.bind(r5)();
 1158153:                 r4 = r3.default;
 1158154:                 r3 = r4.clearMemoryCache;
 1158155:                 r3 = r3.bind(r4)();
 1158156:                 r3 = _closure0_slot14;
 1158157:                 r3 = r3.getFormatOptions;
 1158158:                 r0 = undefined;
 1158159:                 r5 = r3.bind(r0)();
 1158160:                 r4 = r5.map;
 1158161:                 r3 = /* fn#28665 already emitted */;
 1158162:                 r5 = r4.bind(r5)(r3);
 1158163:                 var _closure1_slot1 = r5;
 1158164:                 r4 = r5.push;
 1158165:                 r3 = '.png';
 1158166:                 r3 = r4.bind(r5)(r3);
 1158167:                 r3 = _closure0_slot9;
 1158168:                 r3 = r3.default;
 1158169:                 r4 = r3.fs;
 1158170:                 r3 = r4.ls;
 1158171:                 r2 = _closure0_slot21;
 1158172:                 r3 = r3.bind(r4)(r2);
 1158173:                 r2 = r3.then;
 1158174:                 r1 = /* fn#28666 already emitted */;
 1158175:                 r1 = r2.bind(r3)(r1);
 1158176:                 return r0;
 1158177:             };
 1158178:             r3['clearExportCache'] = r6;
 1158179:             r3['Recording'] = r1;
 1158180:             r1 = r4[r0];
 1158181:             r0 = undefined;
 1158182:             r6 = r5.bind(r0)(r1);
 1158183:             if(!r6) { _fun2503_ip = 193; continue _fun2503 }
 1158184: case 182:
 1158185:             r3 = r6.__esModule;
~~~

### Function: TagsScreen
Occurrences: 1

#### Occurrence 1: line 1158811

~~~text
 1158803:     r7 = 2498;
 1158804:     r6 = [53, 295, 1562, 1816, 615, 1318, 1815, 2441, 1853, 2403, 230];
 1158805:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
 1158806:         _fun2505: for(var _fun2505_ip = 0; ; ) switch(_fun2505_ip) {
 1158807: case 0:
 1158808:             r4 = a1;
 1158809:             r8 = a5;
 1158810:             r3 = a6;
 1158811:             r1 = function(a0) { // Original name: TagsScreen, environment: r2
 1158812:                 _fun18586: for(var _fun18586_ip = 0; ; ) switch(_fun18586_ip) {
 1158813: case 0:
 1158814:                     r5 = a0;
 1158815:                     r4 = r5.route;
 1158816:                     r5 = r5.navigation;
 1158817:                     r2 = undefined;
 1158818:                     var _closure1_slot0 = r2;
 1158819:                     var _closure1_slot1 = r2;
 1158820:                     var _closure1_slot2 = r2;
 1158821:                     var _closure1_slot3 = r2;
 1158822:                     var _closure1_slot4 = r2;
 1158823:                     var _closure1_slot5 = r2;
 1158824:                     var _closure1_slot6 = r2;
 1158825:                     var _closure1_slot7 = r2;
 1158826:                     var _closure1_slot8 = r2;
 1158827:                     var _closure1_slot9 = r2;
 1158828:                     r4 = r4.params;
 1158829:                     r5 = r4.path;
 1158830:                     _closure1_slot0 = r5;
 1158831:                     r8 = r4.paths;
 1158832:                     r15 = r8;
 1158833:                     if(!r8) { _fun18586_ip = 97; continue _fun18586 }
 1158834: case 85:
 1158835:                     r4 = r8.length;
 1158836:                     r0 = 1;
 1158837:                     r15 = r4 > r0;
 1158838: case 97:
 1158839:                     _closure1_slot1 = r15;
 1158840:                     if(r15) { _fun18586_ip = 115; continue _fun18586 }
 1158841: case 104:
 1158842:                     r4 = new Array(1);
 1158843:                     r4[0] = r5;
 1158844:                     r8 = r4;
 1158845: case 115:
 1158846:                     _closure1_slot2 = r8;
 1158847:                     r4 = _closure0_slot2;
 1158848:                     r5 = r4.useStore;
 1158849:                     r5 = r5.bind(r2)();
 1158850:                     r9 = r5;
 1158851:                     r6 = r9[Symbol.iterator];
 1158852:                     r9 = r6().next;
 1158853:                     r5 = r9;
 1158854:                     r7 = r5().value;
 1158855:                     r5 = r6;
 1158856:                     r1 = r5 === r2;
 1158857:                     r5 = undefined;
 1158858:                     if(r1) { _fun18586_ip = 164; continue _fun18586 }
 1158859: case 161:
 1158860:                     r5 = r7;
 1158861: case 164:
 1158862:                     _closure1_slot3 = r5;
 1158863:                     r7 = undefined;
 1158864:                     if(r1) { _fun18586_ip = 198; continue _fun18586 }
 1158865: case 173:
 1158866:                     r9 = r9().value;
 1158867:                     r10 = r6;
 1158868:                     r3 = r10 === r2;
 1158869:                     r7 = undefined;
 1158870:                     r1 = r3;
 1158871:                     if(r3) { _fun18586_ip = 198; continue _fun18586 }
 1158872: case 192:
 1158873:                     r7 = r9;
 1158874:                     r1 = r3;
 1158875: case 198:
 1158876:                     _closure1_slot4 = r7;
 1158877:                     if(r1) { _fun18586_ip = 208; continue _fun18586 }
 1158878: case 205:
 1158879:                     r6.return();
 1158880: case 208:
 1158881:                     r7 = r8.map;
 1158882:                     r6 = function(a0) { // Environment: r14
 1158883:                         r1 = _closure0_slot2;
 1158884:                         r3 = r1.getRecording;
 1158885:                         r2 = _closure1_slot3;
 1158886:                         r0 = undefined;
 1158887:                         r1 = a0;
 1158888:                         r1 = r3.bind(r0)(r2, r1);
 1158889:                         return r1;
 1158890:                     };
 1158891:                     r7 = r7.bind(r8)(r6);
 1158892:                     _closure1_slot5 = r7;
 1158893:                     r9 = r5.recordings;
 1158894:                     r10 = {};
 1158895:                     var _closure1_slot0 = r10;
 1158896:                     r8 = r9.forEach;
 1158897:                     r6 = function(a0) { // Environment: r6
 1158898:                         _fun28686: for(var _fun28686_ip = 0; ; ) switch(_fun28686_ip) {
 1158899: case 0:
 1158900:                             r1 = a0;
 1158901:                             r0 = null;
 1158902:                             if(!(r1 != r0)) { _fun28686_ip = 36; continue _fun28686 }
 1158903: case 9:
 1158904:                             r3 = r1.tags;
 1158905:                             if(!(r3 != r0)) { _fun28686_ip = 36; continue _fun28686 }
 1158906: case 18:
 1158907:                             r2 = r3.forEach;
 1158908:                             r1 = function(a0) { // Environment: r1
 1158909:                                 _fun35183: for(var _fun35183_ip = 0; ; ) switch(_fun35183_ip) {
 1158910: case 0:
 1158911:                                     r4 = a0;
 1158912:                                     r3 = _closure1_slot0;
 1158913:                                     r2 = r3[r4];
 1158914:                                     r1 = null;
 1158915:                                     if(!(r2 == r1)) { _fun35183_ip = 22; continue _fun35183 }
 1158916: case 20:
 1158917:                                     r2 = 0;
 1158918: case 22:
 1158919:                                     r0 = 1;
 1158920:                                     r2 = r2 + r0;
 1158921:                                     r3[r4] = r2;
 1158922:                                     r1 = undefined;
 1158923:                                     return r1;
 1158924:                                 }
 1158925:                             };
 1158926:                             r1 = r2.bind(r3)(r1);
 1158927: case 36:
 1158928:                             r0 = undefined;
 1158929:                             return r0;
 1158930:                         }
 1158931:                     };
 1158932:                     r6 = r8.bind(r9)(r6);
 1158933:                     _closure1_slot6 = r10;
 1158934:                     r6 = _closure0_slot0;
 1158935:                     r13 = r6.default;
 1158936:                     r12 = r13.useMemo;
 1158937:                     r9 = new Array(3);
 1158938:                     r9[0] = r7;
 1158939:                     r9[1] = r10;
 1158940:                     r9[2] = r15;
 1158941:                     r8 = function() { // Environment: r14
 1158942:                         _fun28688: for(var _fun28688_ip = 0; ; ) switch(_fun28688_ip) {
 1158943: case 0:
 1158944:                             r1 = _closure1_slot1;
 1158945:                             if(r1) { _fun28688_ip = 14; continue _fun28688 }
 1158946: case 10:
 1158947:                             r0 = null;
 1158948:                             return r0;
 1158949: case 14:
 1158950:                             r1 = {};
 1158951:                             var _closure2_slot0 = r1;
 1158952:                             r4 = global;
 1158953:                             r5 = r4.Object;
 1158954:                             r4 = r5.keys;
 1158955:                             r3 = _closure1_slot6;
 1158956:                             r4 = r4.bind(r5)(r3);
 1158957:                             r3 = r4.forEach;
 1158958:                             r2 = function(a0) { // Environment: r2
 1158959:                                 _fun35184: for(var _fun35184_ip = 0; ; ) switch(_fun35184_ip) {
 1158960: case 0:
 1158961:                                     r4 = a0;
 1158962:                                     var _closure3_slot0 = r4;
 1158963:                                     r5 = _closure1_slot5;
 1158964:                                     r6 = r5.filter;
 1158965:                                     r3 = function(a0) { // Environment: r3
 1158966:                                         _fun37788: for(var _fun37788_ip = 0; ; ) switch(_fun37788_ip) {
 1158967: case 0:
 1158968:                                             r1 = a0;
 1158969:                                             r4 = r1.tags;
 1158970:                                             r0 = null;
 1158971:                                             r0 = r4 == r0;
 1158972:                                             r1 = undefined;
 1158973:                                             if(r0) { _fun37788_ip = 36; continue _fun37788 }
 1158974: case 19:
 1158975:                                             r3 = r4.includes;
 1158976:                                             r2 = _closure3_slot0;
 1158977:                                             r1 = r3.bind(r4)(r2);
 1158978: case 36:
 1158979:                                             return r1;
 1158980:                                         }
 1158981:                                     };
 1158982:                                     r3 = r6.bind(r5)(r3);
 1158983:                                     r6 = r3.length;
 1158984:                                     r5 = r5.length;
 1158985:                                     if(!(r6 !== r5)) { _fun35184_ip = 91; continue _fun35184 }
 1158986: case 52:
 1158987:                                     r3 = r3.length;
 1158988:                                     r0 = 0;
 1158989:                                     if(!(!(r3 > r0))) { _fun35184_ip = 77; continue _fun35184 }
 1158990: case 63:
 1158991:                                     r5 = _closure2_slot0;
 1158992:                                     r3 = 'none';
 1158993:                                     r5[r4] = r3;
 1158994:                                     _fun35184_ip = 103; continue _fun35184;
 1158995: case 77:
 1158996:                                     r5 = _closure2_slot0;
 1158997:                                     r3 = 'partial';
 1158998:                                     r5[r4] = r3;
 1158999:                                     _fun35184_ip = 103; continue _fun35184;
 1159000: case 91:
 1159001:                                     r3 = _closure2_slot0;
 1159002:                                     r2 = 'full';
 1159003:                                     r3[r4] = r2;
 1159004: case 103:
 1159005:                                     r1 = undefined;
 1159006:                                     return r1;
 1159007:                                 }
 1159008:                             };
 1159009:                             r2 = r3.bind(r4)(r2);
 1159010:                             return r1;
 1159011:                         }
 1159012:                     };
 1159013:                     r16 = r12.bind(r13)(r8, r9);
 1159014:                     _closure1_slot7 = r16;
 1159015:                     r8 = global;
 1159016:                     r9 = r8.Object;
 1159017:                     r8 = r9.keys;
 1159018:                     r9 = r8.bind(r9)(r10);
 1159019:                     r8 = r9.sort;
 1159020:                     r17 = r8.bind(r9)();
 1159021:                     r9 = r6.default;
 1159022:                     r8 = r9.useState;
 1159023:                     r6 = '';
 1159024:                     r9 = r8.bind(r9)(r6);
 1159025:                     r8 = r9;
 1159026:                     r6 = r8[Symbol.iterator];
 1159027:                     r8 = r6().next;
 1159028:                     r9 = r8;
 1159029:                     r10 = r9().value;
 1159030:                     r9 = r6;
 1159031:                     r1 = r9 === r2;
 1159032:                     r9 = undefined;
 1159033:                     if(r1) { _fun18586_ip = 384; continue _fun18586 }
 1159034: case 381:
 1159035:                     r9 = r10;
 1159036: case 384:
 1159037:                     _closure1_slot8 = r9;
 1159038:                     r22 = undefined;
 1159039:                     if(r1) { _fun18586_ip = 418; continue _fun18586 }
 1159040: case 393:
 1159041:                     r8 = r8().value;
 1159042:                     r9 = r6;
 1159043:                     r3 = r9 === r2;
 1159044:                     r22 = undefined;
 1159045:                     r1 = r3;
 1159046:                     if(r3) { _fun18586_ip = 418; continue _fun18586 }
 1159047: case 412:
 1159048:                     r22 = r8;
 1159049:                     r1 = r3;
 1159050: case 418:
 1159051:                     _closure1_slot9 = r22;
 1159052:                     if(r1) { _fun18586_ip = 428; continue _fun18586 }
 1159053: case 425:
 1159054:                     r6.return();
 1159055: case 428:
 1159056:                     r4 = r4.getAccentColor;
 1159057:                     r18 = r4.bind(r2)(r5);
 1159058:                     r4 = _closure0_slot9;
 1159059:                     r4 = r4.useHorizontalSafePadding;
 1159060:                     r8 = r4.bind(r2)();
 1159061:                     r12 = _closure0_slot10;
 1159062:                     r6 = r12.jsx;
 1159063:                     r13 = _closure0_slot1;
 1159064:                     r5 = r13.ScrollView;
 1159065:                     r4 = {'style': null, 'contentContainerStyle': null, 'children': null};
 1159066:                     r9 = {'backgroundColor': null};
 1159067:                     r24 = _closure0_slot4;
 1159068:                     r10 = r24.default;
 1159069:                     r10 = r10.white;
 1159070:                     r9[0] = r10;
 1159071:                     r4[0] = r9;
 1159072:                     r4[1] = r8;
 1159073:                     r9 = r12.jsxs;
 1159074:                     r8 = r13.View;
 1159075:                     r20 = r12.jsx;
 1159076:                     r19 = r13.Text;
 1159077:                     r10 = {'style': null, 'children': null};
 1159078:                     r21 = {};
 1159079:                     r26 = _closure0_slot14;
 1159080:                     r31 = r26.infoTextStyle;
 1159081:                     r32 = r21;
 1159082:                     r23 = copyDataProperties(r33, r32);
 1159083:                     r0 = 20;
 1159084:                     r21['marginHorizontal'] = r0;
 1159085:                     r10[0] = r21;
 1159086:                     r27 = _closure0_slot5;
 1159087:                     r30 = r27.i18n;
 1159088:                     r29 = r30.t;
 1159089:                     if(r15) { _fun18586_ip = 599; continue _fun18586 }
 1159090: case 585:
 1159091:                     r21 = 'tagsScreen.singleModeInstruction';
 1159092:                     r21 = r29.bind(r30)(r21);
 1159093:                     r25 = r27;
 1159094:                     _fun18586_ip = 627; continue _fun18586;
 1159095: case 599:
 1159096:                     r28 = {'count': null};
 1159097:                     r23 = r7.length;
 1159098:                     r28[0] = r23;
 1159099:                     r23 = 'tagsScreen.bulkModeInstruction';
 1159100:                     r21 = r29.bind(r30)(r23, r28);
 1159101:                     r25 = r27;
 1159102: case 627:
 1159103:                     r10[1] = r21;
 1159104:                     r19 = r20.bind(r2)(r19, r10);
 1159105:                     r10 = new Array(5);
 1159106:                     r10[0] = r19;
 1159107:                     r21 = r12.jsx;
 1159108:                     r20 = r13.TextInput;
 1159109:                     r19 = {'style': null, 'placeholder': null, 'value': null, 'onChangeText': null};
 1159110:                     r23 = {};
 1159111:                     r31 = r26.input;
 1159112:                     r32 = r23;
 1159113:                     r26 = copyDataProperties(r33, r32);
 1159114:                     r23['marginHorizontal'] = r0;
 1159115:                     r19[0] = r23;
 1159116:                     r27 = r25.i18n;
 1159117:                     r26 = r27.t;
 1159118:                     r23 = 'tagsScreen.enterNewTag';
 1159119:                     r23 = r26.bind(r27)(r23);
 1159120:                     r19[1] = r23;
 1159121:                     r23 = _closure1_slot8;
 1159122:                     r19[2] = r23;
 1159123:                     r19[3] = r22;
 1159124:                     r19 = r21.bind(r2)(r20, r19);
 1159125:                     r10[1] = r19;
 1159126:                     r20 = r12.jsx;
 1159127:                     r19 = r13.View;
 1159128:                     r13 = {'style': null, 'children': null};
 1159129:                     r21 = {'flexDirection': 'row', 'justifyContent': 'center'};
 1159130:                     r13[0] = r21;
 1159131:                     r23 = r12.jsx;
 1159132:                     r21 = _closure0_slot8;
 1159133:                     r22 = r21.PillButton;
 1159134:                     r21 = {'icon': 'plus', 'text': null, 'backgroundColor': null, 'onPress': null};
 1159135:                     r27 = r25.i18n;
 1159136:                     r26 = r27.t;
 1159137:                     r25 = 'tagsScreen.addTag';
 1159138:                     r25 = r26.bind(r27)(r25);
 1159139:                     r21[1] = r25;
 1159140:                     r24 = r24.default;
 1159141:                     r24 = r24.grey5;
 1159142:                     r21[2] = r24;
 1159143:                     r24 = function() { // Original name: onPress, environment: r14
 1159144:                         _fun28689: for(var _fun28689_ip = 0; ; ) switch(_fun28689_ip) {
 1159145: case 0:
 1159146:                             r4 = _closure1_slot8;
 1159147:                             r2 = r4.trim;
 1159148:                             r2 = r2.bind(r4)();
 1159149:                             _closure1_slot8 = r2;
 1159150:                             r2 = r2.length;
 1159151:                             r0 = 0;
 1159152:                             if(!(r2 !== r0)) { _fun28689_ip = 239; continue _fun28689 }
 1159153: case 34:
 1159154:                             r2 = _closure1_slot8;
 1159155:                             r6 = r2.length;
 1159156:                             r4 = _closure0_slot8;
 1159157:                             r5 = r4.MAX_TAG_LENGTH;
 1159158:                             if(!(!(r6 > r5))) { _fun28689_ip = 173; continue _fun28689 }
 1159159: case 60:
 1159160:                             r5 = r4.checkReserved;
 1159161:                             r4 = _closure1_slot8;
 1159162:                             r1 = undefined;
 1159163:                             r4 = r5.bind(r1)(r4);
 1159164:                             if(r4) { _fun28689_ip = 109; continue _fun28689 }
 1159165: case 80:
 1159166:                             r5 = _closure1_slot4;
 1159167:                             r4 = function(a0) { // Environment: r3
 1159168:                                 r1 = a0;
 1159169:                                 var _closure2_slot0 = r1;
 1159170:                                 r3 = _closure1_slot2;
 1159171:                                 r2 = r3.forEach;
 1159172:                                 r1 = function(a0) { // Environment: r0
 1159173:                                     _fun37789: for(var _fun37789_ip = 0; ; ) switch(_fun37789_ip) {
 1159174: case 0:
 1159175:                                         r7 = a0;
 1159176:                                         r3 = _closure0_slot2;
 1159177:                                         r6 = r3.getRecording;
 1159178:                                         r5 = _closure2_slot0;
 1159179:                                         r1 = undefined;
 1159180:                                         r9 = r6.bind(r1)(r5, r7);
 1159181:                                         r10 = r9.tags;
 1159182:                                         r2 = null;
 1159183:                                         r2 = r10 == r2;
 1159184:                                         r5 = undefined;
 1159185:                                         if(r2) { _fun37789_ip = 64; continue _fun37789 }
 1159186: case 47:
 1159187:                                         r8 = r10.includes;
 1159188:                                         r6 = _closure1_slot8;
 1159189:                                         r5 = r8.bind(r10)(r6);
 1159190: case 64:
 1159191:                                         if(r5) { _fun37789_ip = 146; continue _fun37789 }
 1159192: case 67:
 1159193:                                         r5 = r9.tags;
 1159194:                                         if(r5) { _fun37789_ip = 79; continue _fun37789 }
 1159195: case 75:
 1159196:                                         r5 = new Array(0);
 1159197: case 79:
 1159198:                                         r8 = new Array(1);
 1159199:                                         r11 = 0;
 1159200:                                         r13 = r8;
 1159201:                                         r12 = r5;
 1159202:                                         r0 = arraySpread(r14, r13, r12);
 1159203:                                         r5 = _closure1_slot8;
 1159204:                                         r8[0] = r5;
 1159205:                                         r6 = r3.updateRecording;
 1159206:                                         r5 = _closure2_slot0;
 1159207:                                         r3 = {};
 1159208:                                         r13 = r3;
 1159209:                                         r12 = r9;
 1159210:                                         r9 = copyDataProperties(r14, r13);
 1159211:                                         r3['tags'] = r8;
 1159212:                                         r3 = r6.bind(r1)(r5, r7, r3);
 1159213:                                         _closure2_slot0 = r3;
 1159214: case 146:
 1159215:                                         return r1;
 1159216:                                     }
 1159217:                                 };
 1159218:                                 r1 = r2.bind(r3)(r1);
 1159219:                                 r0 = _closure2_slot0;
 1159220:                                 return r0;
 1159221:                             };
 1159222:                             r4 = r5.bind(r1)(r4);
 1159223:                             r4 = _closure1_slot9;
 1159224:                             r3 = '';
 1159225:                             r3 = r4.bind(r1)(r3);
 1159226:                             return r1;
 1159227: case 109:
 1159228:                             r3 = _closure0_slot1;
 1159229:                             r6 = r3.Alert;
 1159230:                             r5 = r6.alert;
 1159231:                             r3 = _closure0_slot5;
 1159232:                             r8 = r3.i18n;
 1159233:                             r7 = r8.t;
 1159234:                             r4 = 'tagsScreen.invalidTag';
 1159235:                             r4 = r7.bind(r8)(r4);
 1159236:                             r8 = r3.i18n;
 1159237:                             r7 = r8.t;
 1159238:                             r3 = 'tagsScreen.invalidTagMessage';
 1159239:                             r3 = r7.bind(r8)(r3);
 1159240:                             r3 = r5.bind(r6)(r4, r3);
 1159241:                             return r1;
 1159242: case 173:
 1159243:                             r3 = _closure0_slot1;
 1159244:                             r5 = r3.Alert;
 1159245:                             r4 = r5.alert;
 1159246:                             r2 = _closure0_slot5;
 1159247:                             r7 = r2.i18n;
 1159248:                             r6 = r7.t;
 1159249:                             r3 = 'tagsScreen.tagTooLong';
 1159250:                             r3 = r6.bind(r7)(r3);
 1159251:                             r7 = r2.i18n;
 1159252:                             r6 = r7.t;
 1159253:                             r2 = 'tagsScreen.tagTooLongMessage';
 1159254:                             r2 = r6.bind(r7)(r2);
 1159255:                             r2 = r4.bind(r5)(r3, r2);
 1159256:                             r1 = undefined;
 1159257:                             return r1;
 1159258: case 239:
 1159259:                             r1 = undefined;
 1159260:                             return r1;
 1159261:                         }
 1159262:                     };
 1159263:                     r21[3] = r24;
 1159264:                     r21 = r23.bind(r2)(r22, r21);
 1159265:                     r13[1] = r21;
 1159266:                     r13 = r20.bind(r2)(r19, r13);
 1159267:                     r10[2] = r13;
 1159268:                     r20 = r12.jsx;
 1159269:                     r13 = _closure0_slot6;
 1159270:                     r19 = r13.Divider;
 1159271:                     r13 = {};
 1159272:                     r13 = r20.bind(r2)(r19, r13);
 1159273:                     r10[3] = r13;
 1159274:                     r13 = r12.jsx;
 1159275:                     r12 = _closure0_slot12;
 1159276:                     r11 = {'accentColor': null, 'allTags': null, 'selectedTags': null, 'tagStates': null, 'isBulkMode': null, 'onToggleTag': null};
 1159277:                     r11[0] = r18;
 1159278:                     r11[1] = r17;
 1159279:                     r17 = null;
 1159280:                     if(r15) { _fun18586_ip = 917; continue _fun18586 }
 1159281: case 908:
 1159282:                     r7 = r7[r0];
 1159283:                     r17 = r7.tags;
 1159284: case 917:
 1159285:                     r7 = {'children': null};
 1159286:                     r11[2] = r17;
 1159287:                     r11[3] = r16;
 1159288:                     r11[4] = r15;
 1159289:                     r14 = function(a0) { // Original name: onToggleTag, environment: r14
 1159290:                         _fun28690: for(var _fun28690_ip = 0; ; ) switch(_fun28690_ip) {
 1159291: case 0:
 1159292:                             r5 = a0;
 1159293:                             var _closure2_slot0 = r5;
 1159294:                             r4 = _closure1_slot1;
 1159295:                             if(r4) { _fun28690_ip = 294; continue _fun28690 }
 1159296: case 23:
 1159297:                             r4 = _closure1_slot5;
 1159298:                             r4 = r4[r0];
 1159299:                             var _closure2_slot1 = r4;
 1159300:                             r15 = r4.tags;
 1159301:                             r6 = new Array(0);
 1159302:                             r14 = 0;
 1159303:                             r16 = r6;
 1159304:                             r0 = arraySpread(r17, r16, r15);
 1159305:                             var _closure2_slot2 = r6;
 1159306:                             r4 = r6.includes;
 1159307:                             r4 = r4.bind(r6)(r5);
 1159308:                             if(r4) { _fun28690_ip = 86; continue _fun28690 }
 1159309: case 70:
 1159310:                             r6 = _closure2_slot2;
 1159311:                             r4 = r6.push;
 1159312:                             r4 = r4.bind(r6)(r5);
 1159313:                             _fun28690_ip = 124; continue _fun28690;
 1159314: case 86:
 1159315:                             r4 = _closure1_slot6;
 1159316:                             r4 = r4[r5];
 1159317:                             r0 = 1;
 1159318:                             if(!(r4 !== r0)) { _fun28690_ip = 145; continue _fun28690 }
 1159319: case 101:
 1159320:                             r7 = _closure2_slot2;
 1159321:                             r6 = r7.filter;
 1159322:                             r4 = function(a0) { // Environment: r2
 1159323:                                 r2 = _closure2_slot0;
 1159324:                                 r1 = a0;
 1159325:                                 r0 = r1 !== r2;
 1159326:                                 return r0;
 1159327:                             };
 1159328:                             r4 = r6.bind(r7)(r4);
 1159329:                             _closure2_slot2 = r4;
 1159330: case 124:
 1159331:                             r6 = _closure1_slot4;
 1159332:                             r1 = undefined;
 1159333:                             r4 = function(a0) { // Environment: r2
 1159334:                                 r2 = _closure0_slot2;
 1159335:                                 r4 = r2.updateRecording;
 1159336:                                 r3 = _closure1_slot0;
 1159337:                                 r2 = {};
 1159338:                                 r7 = _closure2_slot1;
 1159339:                                 r8 = r2;
 1159340:                                 r5 = copyDataProperties(r9, r8);
 1159341:                                 r1 = _closure2_slot2;
 1159342:                                 r2['tags'] = r1;
 1159343:                                 r0 = undefined;
 1159344:                                 r1 = a0;
 1159345:                                 r1 = r4.bind(r0)(r1, r3, r2);
 1159346:                                 return r1;
 1159347:                             };
 1159348:                             r4 = r6.bind(r1)(r4);
 1159349:                             _fun28690_ip = 351; continue _fun28690;
 1159350: case 145:
 1159351:                             r6 = _closure0_slot1;
 1159352:                             r9 = r6.Alert;
 1159353:                             r8 = r9.alert;
 1159354:                             r11 = _closure0_slot5;
 1159355:                             r7 = r11.i18n;
 1159356:                             r6 = r7.t;
 1159357:                             r4 = 'tagsScreen.deleteTag';
 1159358:                             r7 = r6.bind(r7)(r4);
 1159359:                             r10 = r11.i18n;
 1159360:                             r6 = r10.t;
 1159361:                             r4 = 'tagsScreen.deleteTagMessage';
 1159362:                             r6 = r6.bind(r10)(r4);
 1159363:                             r10 = {'text': null, 'style': 'cancel'};
 1159364:                             r13 = r11.i18n;
 1159365:                             r12 = r13.t;
 1159366:                             r4 = 'tagsScreen.keepTag';
 1159367:                             r4 = r12.bind(r13)(r4);
 1159368:                             r10[0] = r4;
 1159369:                             r4 = new Array(2);
 1159370:                             r4[0] = r10;
 1159371:                             r10 = {'text': null, 'onPress': null};
 1159372:                             r13 = r11.i18n;
 1159373:                             r12 = r13.t;
 1159374:                             r11 = 'tagsScreen.deleteTagButton';
 1159375:                             r11 = r12.bind(r13)(r11);
 1159376:                             r10[0] = r11;
 1159377:                             r11 = function() { // Original name: onPress, environment: r2
 1159378:                                 r4 = _closure2_slot2;
 1159379:                                 r3 = r4.filter;
 1159380:                                 r2 = function(a0) { // Environment: r1
 1159381:                                     r2 = _closure2_slot0;
 1159382:                                     r1 = a0;
 1159383:                                     r0 = r1 !== r2;
 1159384:                                     return r0;
 1159385:                                 };
 1159386:                                 r2 = r3.bind(r4)(r2);
 1159387:                                 _closure2_slot2 = r2;
 1159388:                                 r2 = _closure1_slot4;
 1159389:                                 r0 = undefined;
 1159390:                                 r1 = function(a0) { // Environment: r1
 1159391:                                     r2 = _closure0_slot2;
 1159392:                                     r4 = r2.updateRecording;
 1159393:                                     r3 = _closure1_slot0;
 1159394:                                     r2 = {};
 1159395:                                     r7 = _closure2_slot1;
 1159396:                                     r8 = r2;
 1159397:                                     r5 = copyDataProperties(r9, r8);
 1159398:                                     r1 = _closure2_slot2;
 1159399:                                     r2['tags'] = r1;
 1159400:                                     r0 = undefined;
 1159401:                                     r1 = a0;
 1159402:                                     r1 = r4.bind(r0)(r1, r3, r2);
 1159403:                                     return r1;
 1159404:                                 };
 1159405:                                 r1 = r2.bind(r0)(r1);
 1159406:                                 return r0;
 1159407:                             };
 1159408:                             r10[1] = r11;
 1159409:                             r4[1] = r10;
 1159410:                             r4 = r8.bind(r9)(r7, r6, r4);
 1159411:                             r1 = undefined;
 1159412:                             return r1;
 1159413: case 294:
 1159414:                             r4 = _closure1_slot7;
 1159415:                             r5 = r4[r5];
 1159416:                             if(r5) { _fun28690_ip = 309; continue _fun28690 }
 1159417: case 305:
 1159418:                             r5 = 'none';
 1159419: case 309:
 1159420:                             r4 = 'full';
 1159421:                             if(!(r5 !== r4)) { _fun28690_ip = 335; continue _fun28690 }
 1159422: case 317:
 1159423:                             r5 = _closure1_slot4;
 1159424:                             r1 = undefined;
 1159425:                             r4 = function(a0) { // Environment: r2
 1159426:                                 r1 = a0;
 1159427:                                 var _closure3_slot0 = r1;
 1159428:                                 r3 = _closure1_slot2;
 1159429:                                 r2 = r3.forEach;
 1159430:                                 r1 = function(a0) { // Environment: r0
 1159431:                                     _fun37791: for(var _fun37791_ip = 0; ; ) switch(_fun37791_ip) {
 1159432: case 0:
 1159433:                                         r7 = a0;
 1159434:                                         r3 = _closure0_slot2;
 1159435:                                         r6 = r3.getRecording;
 1159436:                                         r5 = _closure3_slot0;
 1159437:                                         r1 = undefined;
 1159438:                                         r9 = r6.bind(r1)(r5, r7);
 1159439:                                         r10 = r9.tags;
 1159440:                                         r2 = null;
 1159441:                                         r2 = r10 == r2;
 1159442:                                         r5 = undefined;
 1159443:                                         if(r2) { _fun37791_ip = 64; continue _fun37791 }
 1159444: case 47:
 1159445:                                         r8 = r10.includes;
 1159446:                                         r6 = _closure2_slot0;
 1159447:                                         r5 = r8.bind(r10)(r6);
 1159448: case 64:
 1159449:                                         if(r5) { _fun37791_ip = 146; continue _fun37791 }
 1159450: case 67:
 1159451:                                         r5 = r9.tags;
 1159452:                                         if(r5) { _fun37791_ip = 79; continue _fun37791 }
 1159453: case 75:
 1159454:                                         r5 = new Array(0);
 1159455: case 79:
 1159456:                                         r8 = new Array(1);
 1159457:                                         r11 = 0;
 1159458:                                         r13 = r8;
 1159459:                                         r12 = r5;
 1159460:                                         r0 = arraySpread(r14, r13, r12);
 1159461:                                         r5 = _closure2_slot0;
 1159462:                                         r8[0] = r5;
 1159463:                                         r6 = r3.updateRecording;
 1159464:                                         r5 = _closure3_slot0;
 1159465:                                         r3 = {};
 1159466:                                         r13 = r3;
 1159467:                                         r12 = r9;
 1159468:                                         r9 = copyDataProperties(r14, r13);
 1159469:                                         r3['tags'] = r8;
 1159470:                                         r3 = r6.bind(r1)(r5, r7, r3);
 1159471:                                         _closure3_slot0 = r3;
 1159472: case 146:
 1159473:                                         return r1;
 1159474:                                     }
 1159475:                                 };
 1159476:                                 r1 = r2.bind(r3)(r1);
 1159477:                                 r0 = _closure3_slot0;
 1159478:                                 return r0;
 1159479:                             };
 1159480:                             r4 = r5.bind(r1)(r4);
 1159481:                             _fun28690_ip = 351; continue _fun28690;
 1159482: case 335:
 1159483:                             r3 = _closure1_slot4;
 1159484:                             r1 = undefined;
 1159485:                             r2 = function(a0) { // Environment: r2
 1159486:                                 r1 = a0;
 1159487:                                 var _closure3_slot0 = r1;
 1159488:                                 r3 = _closure1_slot2;
 1159489:                                 r2 = r3.forEach;
 1159490:                                 r1 = function(a0) { // Environment: r0
 1159491:                                     r5 = a0;
 1159492:                                     r1 = _closure0_slot2;
 1159493:                                     r4 = r1.getRecording;
 1159494:                                     r3 = _closure3_slot0;
 1159495:                                     r0 = undefined;
 1159496:                                     r7 = r4.bind(r0)(r3, r5);
 1159497:                                     r6 = r7.tags;
 1159498:                                     r4 = r6.filter;
 1159499:                                     r3 = function(a0) { // Environment: r3
 1159500:                                         r2 = _closure2_slot0;
 1159501:                                         r1 = a0;
 1159502:                                         r0 = r1 !== r2;
 1159503:                                         return r0;
 1159504:                                     };
 1159505:                                     r6 = r4.bind(r6)(r3);
 1159506:                                     r4 = r1.updateRecording;
 1159507:                                     r3 = _closure3_slot0;
 1159508:                                     r1 = {};
 1159509:                                     r10 = r1;
 1159510:                                     r9 = r7;
 1159511:                                     r7 = copyDataProperties(r11, r10);
 1159512:                                     r1['tags'] = r6;
 1159513:                                     r1 = r4.bind(r0)(r3, r5, r1);
 1159514:                                     _closure3_slot0 = r1;
 1159515:                                     return r0;
 1159516:                                 };
 1159517:                                 r1 = r2.bind(r3)(r1);
 1159518:                                 r0 = _closure3_slot0;
 1159519:                                 return r0;
 1159520:                             };
 1159521:                             r2 = r3.bind(r1)(r2);
 1159522: case 351:
 1159523:                             r1 = undefined;
 1159524:                             return r1;
 1159525:                         }
 1159526:                     };
 1159527:                     r11[5] = r14;
 1159528:                     r11 = r13.bind(r2)(r12, r11);
 1159529:                     r10[4] = r11;
 1159530:                     r7[0] = r10;
 1159531:                     r7 = r9.bind(r2)(r8, r7);
 1159532:                     r4[2] = r7;
 1159533:                     r4 = r6.bind(r2)(r5, r4);
 1159534:                     return r4;
 1159535:                 }
 1159536:             };
 1159537:             var _closure0_slot11 = r1;
 1159538:             r1 = function(a0) { // Original name: TagView, environment: r2
 1159539:                 _fun18587: for(var _fun18587_ip = 0; ; ) switch(_fun18587_ip) {
 1159540: case 0:
 1159541:                     r2 = a0;
 1159542:                     r4 = r2.allTags;
 1159543:                     r3 = r2.selectedTags;
 1159544:                     var _closure1_slot0 = r3;
 1159545:                     r3 = r2.tagStates;
 1159546:                     var _closure1_slot1 = r3;
 1159547:                     r8 = r2.isBulkMode;
 1159548:                     var _closure1_slot2 = r8;
 1159549:                     r3 = r2.onToggleTag;
 1159550:                     var _closure1_slot3 = r3;
 1159551:                     r6 = r2.accentColor;
~~~

### Function: calculateAllTags
Occurrences: 1

#### Occurrence 1: line 1159840

~~~text
 1159832:             r6 = function() { // Original name: get, environment: r2
 1159833:                 r0 = _closure0_slot11;
 1159834:                 return r0;
 1159835:             };
 1159836:             r7[1] = r6;
 1159837:             r6 = 'default';
 1159838:             r6 = r9.bind(r10)(r8, r6, r7);
 1159839:             r0 = undefined;
 1159840:             r6 = function(a0) { // Original name: calculateAllTags
 1159841:                 r3 = a0;
 1159842:                 r0 = {};
 1159843:                 var _closure0_slot0 = r0;
 1159844:                 r2 = r3.forEach;
 1159845:                 r1 = /* fn#28686 already emitted */;
 1159846:                 r1 = r2.bind(r3)(r1);
 1159847:                 return r0;
 1159848:             };
 1159849:             r8['calculateAllTags'] = r6;
 1159850:             r8['Tag'] = r5;
 1159851:             r7 = r1.Object;
 1159852:             r6 = r7.defineProperty;
 1159853:             r5 = {'enumerable': true, 'get': null};
 1159854:             r1 = function() { // Original name: get, environment: r2
 1159855:                 r0 = _closure0_slot14;
 1159856:                 return r0;
 1159857:             };
 1159858:             r5[1] = r1;
 1159859:             r1 = 'styles';
 1159860:             r1 = r6.bind(r7)(r8, r1, r5);
 1159861:             r1 = r3[r0];
 1159862:             r6 = r4.bind(r0)(r1);
 1159863:             if(!r6) { _fun2505_ip = 185; continue _fun2505 }
 1159864: case 174:
 1159865:             r5 = r6.__esModule;
 1159866:             r1 = r6;
 1159867:             if(r5) { _fun2505_ip = 198; continue _fun2505 }
 1159868: case 185:
 1159869:             r5 = {'default': null};
 1159870:             r5[0] = r6;
 1159871:             r1 = r5;
 1159872: case 198:
 1159873:             var _closure0_slot0 = r1;
 1159874:             r1 = r3[r1];
 1159875:             r1 = r4.bind(r0)(r1);
 1159876:             var _closure0_slot1 = r1;
 1159877:             r5 = r3[r2];
 1159878:             r5 = r4.bind(r0)(r5);
 1159879:             var _closure0_slot2 = r5;
 1159880:             r5 = r3[r3];
 1159881:             r7 = r4.bind(r0)(r5);
 1159882:             if(!r7) { _fun2505_ip = 251; continue _fun2505 }
 1159883: case 240:
 1159884:             r6 = r7.__esModule;
 1159885:             r5 = r7;
 1159886:             if(r6) { _fun2505_ip = 264; continue _fun2505 }
 1159887: case 251:
 1159888:             r6 = {'default': null};
 1159889:             r6[0] = r7;
 1159890:             r5 = r6;
 1159891: case 264:
 1159892:             var _closure0_slot3 = r5;
 1159893:             r5 = r3[r4];
 1159894:             r7 = r4.bind(r0)(r5);
 1159895:             if(!r7) { _fun2505_ip = 291; continue _fun2505 }
 1159896: case 280:
 1159897:             r5 = r7.__esModule;
 1159898:             r6 = r7;
 1159899:             if(r5) { _fun2505_ip = 304; continue _fun2505 }
 1159900: case 291:
 1159901:             r5 = {'default': null};
 1159902:             r5[0] = r7;
 1159903:             r6 = r5;
 1159904: case 304:
 1159905:             var _closure0_slot4 = r6;
 1159906:             r5 = r3[r5];
 1159907:             r5 = r4.bind(r0)(r5);
 1159908:             var _closure0_slot5 = r5;
 1159909:             r5 = r3[r6];
 1159910:             r5 = r4.bind(r0)(r5);
~~~

### Function: onToggleTag
Occurrences: 1

#### Occurrence 1: line 1159289

~~~text
 1159281: case 908:
 1159282:                     r7 = r7[r0];
 1159283:                     r17 = r7.tags;
 1159284: case 917:
 1159285:                     r7 = {'children': null};
 1159286:                     r11[2] = r17;
 1159287:                     r11[3] = r16;
 1159288:                     r11[4] = r15;
 1159289:                     r14 = function(a0) { // Original name: onToggleTag, environment: r14
 1159290:                         _fun28690: for(var _fun28690_ip = 0; ; ) switch(_fun28690_ip) {
 1159291: case 0:
 1159292:                             r5 = a0;
 1159293:                             var _closure2_slot0 = r5;
 1159294:                             r4 = _closure1_slot1;
 1159295:                             if(r4) { _fun28690_ip = 294; continue _fun28690 }
 1159296: case 23:
 1159297:                             r4 = _closure1_slot5;
 1159298:                             r4 = r4[r0];
 1159299:                             var _closure2_slot1 = r4;
 1159300:                             r15 = r4.tags;
 1159301:                             r6 = new Array(0);
 1159302:                             r14 = 0;
 1159303:                             r16 = r6;
 1159304:                             r0 = arraySpread(r17, r16, r15);
 1159305:                             var _closure2_slot2 = r6;
 1159306:                             r4 = r6.includes;
 1159307:                             r4 = r4.bind(r6)(r5);
 1159308:                             if(r4) { _fun28690_ip = 86; continue _fun28690 }
 1159309: case 70:
 1159310:                             r6 = _closure2_slot2;
 1159311:                             r4 = r6.push;
 1159312:                             r4 = r4.bind(r6)(r5);
 1159313:                             _fun28690_ip = 124; continue _fun28690;
 1159314: case 86:
 1159315:                             r4 = _closure1_slot6;
 1159316:                             r4 = r4[r5];
 1159317:                             r0 = 1;
 1159318:                             if(!(r4 !== r0)) { _fun28690_ip = 145; continue _fun28690 }
 1159319: case 101:
 1159320:                             r7 = _closure2_slot2;
 1159321:                             r6 = r7.filter;
 1159322:                             r4 = function(a0) { // Environment: r2
 1159323:                                 r2 = _closure2_slot0;
 1159324:                                 r1 = a0;
 1159325:                                 r0 = r1 !== r2;
 1159326:                                 return r0;
 1159327:                             };
 1159328:                             r4 = r6.bind(r7)(r4);
 1159329:                             _closure2_slot2 = r4;
 1159330: case 124:
 1159331:                             r6 = _closure1_slot4;
 1159332:                             r1 = undefined;
 1159333:                             r4 = function(a0) { // Environment: r2
 1159334:                                 r2 = _closure0_slot2;
 1159335:                                 r4 = r2.updateRecording;
 1159336:                                 r3 = _closure1_slot0;
 1159337:                                 r2 = {};
 1159338:                                 r7 = _closure2_slot1;
 1159339:                                 r8 = r2;
 1159340:                                 r5 = copyDataProperties(r9, r8);
 1159341:                                 r1 = _closure2_slot2;
 1159342:                                 r2['tags'] = r1;
 1159343:                                 r0 = undefined;
 1159344:                                 r1 = a0;
 1159345:                                 r1 = r4.bind(r0)(r1, r3, r2);
 1159346:                                 return r1;
 1159347:                             };
 1159348:                             r4 = r6.bind(r1)(r4);
 1159349:                             _fun28690_ip = 351; continue _fun28690;
 1159350: case 145:
 1159351:                             r6 = _closure0_slot1;
 1159352:                             r9 = r6.Alert;
 1159353:                             r8 = r9.alert;
 1159354:                             r11 = _closure0_slot5;
 1159355:                             r7 = r11.i18n;
 1159356:                             r6 = r7.t;
 1159357:                             r4 = 'tagsScreen.deleteTag';
 1159358:                             r7 = r6.bind(r7)(r4);
 1159359:                             r10 = r11.i18n;
 1159360:                             r6 = r10.t;
 1159361:                             r4 = 'tagsScreen.deleteTagMessage';
 1159362:                             r6 = r6.bind(r10)(r4);
 1159363:                             r10 = {'text': null, 'style': 'cancel'};
 1159364:                             r13 = r11.i18n;
 1159365:                             r12 = r13.t;
 1159366:                             r4 = 'tagsScreen.keepTag';
 1159367:                             r4 = r12.bind(r13)(r4);
 1159368:                             r10[0] = r4;
 1159369:                             r4 = new Array(2);
 1159370:                             r4[0] = r10;
 1159371:                             r10 = {'text': null, 'onPress': null};
 1159372:                             r13 = r11.i18n;
 1159373:                             r12 = r13.t;
 1159374:                             r11 = 'tagsScreen.deleteTagButton';
 1159375:                             r11 = r12.bind(r13)(r11);
 1159376:                             r10[0] = r11;
 1159377:                             r11 = function() { // Original name: onPress, environment: r2
 1159378:                                 r4 = _closure2_slot2;
 1159379:                                 r3 = r4.filter;
 1159380:                                 r2 = function(a0) { // Environment: r1
 1159381:                                     r2 = _closure2_slot0;
 1159382:                                     r1 = a0;
 1159383:                                     r0 = r1 !== r2;
 1159384:                                     return r0;
 1159385:                                 };
 1159386:                                 r2 = r3.bind(r4)(r2);
 1159387:                                 _closure2_slot2 = r2;
 1159388:                                 r2 = _closure1_slot4;
 1159389:                                 r0 = undefined;
 1159390:                                 r1 = function(a0) { // Environment: r1
 1159391:                                     r2 = _closure0_slot2;
 1159392:                                     r4 = r2.updateRecording;
 1159393:                                     r3 = _closure1_slot0;
 1159394:                                     r2 = {};
 1159395:                                     r7 = _closure2_slot1;
 1159396:                                     r8 = r2;
 1159397:                                     r5 = copyDataProperties(r9, r8);
 1159398:                                     r1 = _closure2_slot2;
 1159399:                                     r2['tags'] = r1;
 1159400:                                     r0 = undefined;
 1159401:                                     r1 = a0;
 1159402:                                     r1 = r4.bind(r0)(r1, r3, r2);
 1159403:                                     return r1;
 1159404:                                 };
 1159405:                                 r1 = r2.bind(r0)(r1);
 1159406:                                 return r0;
 1159407:                             };
 1159408:                             r10[1] = r11;
 1159409:                             r4[1] = r10;
 1159410:                             r4 = r8.bind(r9)(r7, r6, r4);
 1159411:                             r1 = undefined;
 1159412:                             return r1;
 1159413: case 294:
 1159414:                             r4 = _closure1_slot7;
 1159415:                             r5 = r4[r5];
 1159416:                             if(r5) { _fun28690_ip = 309; continue _fun28690 }
 1159417: case 305:
 1159418:                             r5 = 'none';
 1159419: case 309:
 1159420:                             r4 = 'full';
 1159421:                             if(!(r5 !== r4)) { _fun28690_ip = 335; continue _fun28690 }
 1159422: case 317:
 1159423:                             r5 = _closure1_slot4;
 1159424:                             r1 = undefined;
 1159425:                             r4 = function(a0) { // Environment: r2
 1159426:                                 r1 = a0;
 1159427:                                 var _closure3_slot0 = r1;
 1159428:                                 r3 = _closure1_slot2;
 1159429:                                 r2 = r3.forEach;
 1159430:                                 r1 = function(a0) { // Environment: r0
 1159431:                                     _fun37791: for(var _fun37791_ip = 0; ; ) switch(_fun37791_ip) {
 1159432: case 0:
 1159433:                                         r7 = a0;
 1159434:                                         r3 = _closure0_slot2;
 1159435:                                         r6 = r3.getRecording;
 1159436:                                         r5 = _closure3_slot0;
 1159437:                                         r1 = undefined;
 1159438:                                         r9 = r6.bind(r1)(r5, r7);
 1159439:                                         r10 = r9.tags;
 1159440:                                         r2 = null;
 1159441:                                         r2 = r10 == r2;
 1159442:                                         r5 = undefined;
 1159443:                                         if(r2) { _fun37791_ip = 64; continue _fun37791 }
 1159444: case 47:
 1159445:                                         r8 = r10.includes;
 1159446:                                         r6 = _closure2_slot0;
 1159447:                                         r5 = r8.bind(r10)(r6);
 1159448: case 64:
 1159449:                                         if(r5) { _fun37791_ip = 146; continue _fun37791 }
 1159450: case 67:
 1159451:                                         r5 = r9.tags;
 1159452:                                         if(r5) { _fun37791_ip = 79; continue _fun37791 }
 1159453: case 75:
 1159454:                                         r5 = new Array(0);
 1159455: case 79:
 1159456:                                         r8 = new Array(1);
 1159457:                                         r11 = 0;
 1159458:                                         r13 = r8;
 1159459:                                         r12 = r5;
 1159460:                                         r0 = arraySpread(r14, r13, r12);
 1159461:                                         r5 = _closure2_slot0;
 1159462:                                         r8[0] = r5;
 1159463:                                         r6 = r3.updateRecording;
 1159464:                                         r5 = _closure3_slot0;
 1159465:                                         r3 = {};
 1159466:                                         r13 = r3;
 1159467:                                         r12 = r9;
 1159468:                                         r9 = copyDataProperties(r14, r13);
 1159469:                                         r3['tags'] = r8;
 1159470:                                         r3 = r6.bind(r1)(r5, r7, r3);
 1159471:                                         _closure3_slot0 = r3;
 1159472: case 146:
 1159473:                                         return r1;
 1159474:                                     }
 1159475:                                 };
 1159476:                                 r1 = r2.bind(r3)(r1);
 1159477:                                 r0 = _closure3_slot0;
 1159478:                                 return r0;
 1159479:                             };
 1159480:                             r4 = r5.bind(r1)(r4);
 1159481:                             _fun28690_ip = 351; continue _fun28690;
 1159482: case 335:
 1159483:                             r3 = _closure1_slot4;
 1159484:                             r1 = undefined;
 1159485:                             r2 = function(a0) { // Environment: r2
 1159486:                                 r1 = a0;
 1159487:                                 var _closure3_slot0 = r1;
 1159488:                                 r3 = _closure1_slot2;
 1159489:                                 r2 = r3.forEach;
 1159490:                                 r1 = function(a0) { // Environment: r0
 1159491:                                     r5 = a0;
 1159492:                                     r1 = _closure0_slot2;
 1159493:                                     r4 = r1.getRecording;
 1159494:                                     r3 = _closure3_slot0;
 1159495:                                     r0 = undefined;
 1159496:                                     r7 = r4.bind(r0)(r3, r5);
 1159497:                                     r6 = r7.tags;
 1159498:                                     r4 = r6.filter;
 1159499:                                     r3 = function(a0) { // Environment: r3
 1159500:                                         r2 = _closure2_slot0;
 1159501:                                         r1 = a0;
 1159502:                                         r0 = r1 !== r2;
 1159503:                                         return r0;
 1159504:                                     };
 1159505:                                     r6 = r4.bind(r6)(r3);
 1159506:                                     r4 = r1.updateRecording;
 1159507:                                     r3 = _closure3_slot0;
 1159508:                                     r1 = {};
 1159509:                                     r10 = r1;
 1159510:                                     r9 = r7;
 1159511:                                     r7 = copyDataProperties(r11, r10);
 1159512:                                     r1['tags'] = r6;
 1159513:                                     r1 = r4.bind(r0)(r3, r5, r1);
 1159514:                                     _closure3_slot0 = r1;
 1159515:                                     return r0;
 1159516:                                 };
 1159517:                                 r1 = r2.bind(r3)(r1);
 1159518:                                 r0 = _closure3_slot0;
 1159519:                                 return r0;
 1159520:                             };
 1159521:                             r2 = r3.bind(r1)(r2);
 1159522: case 351:
 1159523:                             r1 = undefined;
 1159524:                             return r1;
 1159525:                         }
 1159526:                     };
 1159527:                     r11[5] = r14;
 1159528:                     r11 = r13.bind(r2)(r12, r11);
 1159529:                     r10[4] = r11;
 1159530:                     r7[0] = r10;
 1159531:                     r7 = r9.bind(r2)(r8, r7);
 1159532:                     r4[2] = r7;
 1159533:                     r4 = r6.bind(r2)(r5, r4);
 1159534:                     return r4;
 1159535:                 }
 1159536:             };
 1159537:             var _closure0_slot11 = r1;
 1159538:             r1 = function(a0) { // Original name: TagView, environment: r2
 1159539:                 _fun18587: for(var _fun18587_ip = 0; ; ) switch(_fun18587_ip) {
 1159540: case 0:
 1159541:                     r2 = a0;
 1159542:                     r4 = r2.allTags;
 1159543:                     r3 = r2.selectedTags;
 1159544:                     var _closure1_slot0 = r3;
 1159545:                     r3 = r2.tagStates;
 1159546:                     var _closure1_slot1 = r3;
 1159547:                     r8 = r2.isBulkMode;
 1159548:                     var _closure1_slot2 = r8;
 1159549:                     r3 = r2.onToggleTag;
 1159550:                     var _closure1_slot3 = r3;
 1159551:                     r6 = r2.accentColor;
 1159552:                     var _closure1_slot4 = r6;
 1159553:                     r3 = r4.filter;
 1159554:                     r2 = function(a0) { // Environment: r5
 1159555:                         r1 = _closure0_slot8;
 1159556:                         r2 = r1.checkReserved;
 1159557:                         r0 = undefined;
 1159558:                         r1 = a0;
 1159559:                         r1 = r2.bind(r0)(r1);
 1159560:                         r0 = !r1;
 1159561:                         return r0;
 1159562:                     };
 1159563:                     r11 = r3.bind(r4)(r2);
 1159564:                     r2 = r11.length;
 1159565:                     r0 = 0;
 1159566:                     if(!(r2 !== r0)) { _fun18587_ip = 244; continue _fun18587 }
 1159567: case 93:
 1159568:                     r9 = _closure0_slot10;
 1159569:                     r4 = r9.jsxs;
~~~

### Function: gotData
Occurrences: 1

#### Occurrence 1: line 1435631

~~~text
 1435623:                     r1[1] = r6;
 1435624:                     r1 = r4.bind(r5)(r3, r2, r1);
 1435625: case 175:
 1435626:                     r0 = undefined;
 1435627:                     return r0;
 1435628:                 }
 1435629:             };
 1435630:             var _closure0_slot97 = r5;
 1435631:             r5 = function(a0, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20, a21, a22) { // Original name: gotData, environment: r6
 1435632:                 _fun21580: for(var _fun21580_ip = 0; ; ) switch(_fun21580_ip) {
 1435633: case 0:
 1435634:                     r26 = a0;
 1435635:                     var _closure1_slot0 = r26;
 1435636:                     r25 = a1;
 1435637:                     var _closure1_slot1 = r25;
 1435638:                     r1 = a5;
 1435639:                     var _closure1_slot2 = r1;
 1435640:                     r1 = a6;
 1435641:                     var _closure1_slot3 = r1;
 1435642:                     r1 = a7;
 1435643:                     var _closure1_slot4 = r1;
 1435644:                     r4 = a9;
 1435645:                     var _closure1_slot5 = r4;
 1435646:                     r17 = a11;
 1435647:                     r2 = a12;
 1435648:                     var _closure1_slot6 = r2;
 1435649:                     r3 = a13;
 1435650:                     r2 = a19;
 1435651:                     var _closure1_slot7 = r2;
 1435652:                     r2 = a21;
 1435653:                     var _closure1_slot8 = r2;
 1435654:                     r2 = a22;
 1435655:                     var _closure1_slot9 = r2;
 1435656:                     r6 = undefined;
 1435657:                     r21 = undefined;
 1435658:                     r20 = undefined;
 1435659:                     r19 = undefined;
 1435660:                     r14 = undefined;
 1435661:                     r13 = undefined;
 1435662:                     r12 = undefined;
 1435663:                     r11 = undefined;
 1435664:                     r10 = undefined;
 1435665:                     r9 = undefined;
 1435666:                     r8 = undefined;
 1435667:                     r7 = undefined;
 1435668:                     r2 = 'UTC';
 1435669:                     r2 = r3 === r2;
 1435670:                     var _closure1_slot10 = r2;
 1435671:                     r2 = 'Local';
 1435672:                     r2 = r3 === r2;
 1435673:                     var _closure1_slot11 = r2;
 1435674:                     r3 = _closure0_slot112;
 1435675:                     r2 = a4;
 1435676:                     r2 = r3.bind(r6)(r2);
 1435677:                     var _closure1_slot12 = r2;
 1435678:                     r2 = _closure0_slot111;
 1435679:                     r2 = r2.bind(r6)();
 1435680:                     var _closure1_slot13 = r2;
 1435681:                     r5 = _closure0_slot115;
 1435682:                     r2 = 0;
 1435683:                     r3 = a3;
 1435684:                     r3 = r5.bind(r2)(r3);
 1435685:                     var _closure1_slot14 = r3;
 1435686:                     r3 = _closure0_slot59;
 1435687:                     r5 = r3.resetRuleState;
 1435688:                     r5 = r5.bind(r6)();
 1435689:                     if(!r4) { _fun21580_ip = 320; continue _fun21580 }
 1435690: case 196:
 1435691:                     r35 = a8;
 1435692:                     r34 = a10;
 1435693:                     r32 = a14;
 1435694:                     r31 = a15;
 1435695:                     r18 = r3.rulesEngine;
 1435696:                     r28 = function(a0) { // Environment: r0
 1435697:                         _fun30311: for(var _fun30311_ip = 0; ; ) switch(_fun30311_ip) {
 1435698: case 0:
 1435699:                             r4 = _closure1_slot9;
 1435700:                             r0 = null;
 1435701:                             r0 = r4 == r0;
 1435702:                             r1 = undefined;
 1435703:                             if(r0) { _fun30311_ip = 32; continue _fun30311 }
 1435704: case 18:
 1435705:                             r3 = a0;
 1435706:                             r2 = r4.pushNotification;
 1435707:                             r1 = r2.bind(r4)(r3);
 1435708: case 32:
 1435709:                             return r1;
 1435710:                         }
 1435711:                     };
 1435712:                     r29 = function(a0) { // Environment: r15
 1435713:                         _fun30310: for(var _fun30310_ip = 0; ; ) switch(_fun30310_ip) {
 1435714: case 0:
 1435715:                             r3 = a0;
 1435716:                             r2 = _closure0_slot68;
 1435717:                             r4 = r2.offsetNs;
 1435718:                             r0 = null;
 1435719:                             r1 = r3;
 1435720:                             if(!(r4 !== r0)) { _fun30310_ip = 35; continue _fun30310 }
 1435721: case 25:
 1435722:                             r2 = r2.offsetNs;
 1435723:                             r1 = r3 - r2;
 1435724: case 35:
 1435725:                             return r1;
 1435726:                         }
 1435727:                     };
 1435728:                     r30 = function() { // Environment: r15
 1435729:                         _fun30309: for(var _fun30309_ip = 0; ; ) switch(_fun30309_ip) {
 1435730: case 0:
 1435731:                             r2 = global;
 1435732:                             r2 = r2.Date;
 1435733:                             r3 = Object.create(r2.prototype);
 1435734:                             r6 = r3;
 1435735:                             r2 = new r7[r2](r6);
 1435736:                             r3 = r2 instanceof Object ? r2 : r3;
 1435737:                             r2 = r3.getTime;
 1435738:                             r3 = r2.bind(r3)();
 1435739:                             r4 = _closure0_slot68;
 1435740:                             r5 = r4.offsetNs;
 1435741:                             r1 = null;
 1435742:                             r2 = r3;
 1435743:                             if(!(r5 !== r1)) { _fun30309_ip = 75; continue _fun30309 }
 1435744: case 55:
 1435745:                             r4 = r4.offsetNs;
 1435746:                             r0 = 1000000;
 1435747:                             r0 = r4 / r0;
 1435748:                             r2 = r3 + r0;
 1435749: case 75:
 1435750:                             r0 = 1000000;
 1435751:                             r0 = r2 * r0;
 1435752:                             return r0;
 1435753:                         }
 1435754:                     };
 1435755:                     r36 = undefined;
 1435756:                     r33 = r17;
 1435757:                     r3 = r37[r18](r36, r35, r34, r33, r32, r31, r30, r29, r28);
 1435758:                     r22 = r3;
 1435759:                     r4 = r22[Symbol.iterator];
 1435760:                     r22 = r4().next;
 1435761:                     r3 = r22;
 1435762:                     r18 = r3().value;
 1435763:                     r3 = r4;
 1435764:                     r5 = r3 === r6;
 1435765:                     r3 = undefined;
 1435766:                     if(r5) { _fun21580_ip = 266; continue _fun21580 }
 1435767: case 263:
 1435768:                     r3 = r18;
 1435769: case 266:
 1435770:                     r18 = undefined;
 1435771:                     if(r5) { _fun21580_ip = 296; continue _fun21580 }
 1435772: case 271:
 1435773:                     r23 = r22().value;
 1435774:                     r22 = r4;
 1435775:                     r22 = r22 === r6;
 1435776:                     r18 = undefined;
 1435777:                     r5 = r22;
 1435778:                     if(r22) { _fun21580_ip = 296; continue _fun21580 }
 1435779: case 290:
 1435780:                     r18 = r23;
 1435781:                     r5 = r22;
 1435782: case 296:
 1435783:                     if(r5) { _fun21580_ip = 302; continue _fun21580 }
 1435784: case 299:
 1435785:                     r4.return();
 1435786: case 302:
 1435787:                     r5 = _closure0_slot132;
 1435788:                     r4 = r5.push;
 1435789:                     r4 = r4.bind(r5)(r18);
 1435790:                     var _closure1_slot15 = r3;
 1435791: case 320:
 1435792:                     r3 = a20;
 1435793:                     r5 = null;
 1435794:                     r4 = r3 == r5;
 1435795:                     r24 = undefined;
 1435796:                     if(r4) { _fun21580_ip = 340; continue _fun21580 }
 1435797: case 334:
 1435798:                     r24 = r3.userId;
 1435799: case 340:
 1435800:                     r4 = a17;
 1435801:                     r3 = _closure0_slot38;
 1435802:                     r18 = r3.getPushInterruptions;
 1435803:                     r18 = r18.bind(r6)(r4);
 1435804:                     r18 = r18.notify;
 1435805:                     if(!r18) { _fun21580_ip = 370; continue _fun21580 }
 1435806: case 367:
 1435807:                     r18 = r17;
 1435808: case 370:
 1435809:                     r23 = a2;
 1435810:                     r17 = a18;
 1435811:                     var _closure1_slot16 = r18;
 1435812:                     r27 = _closure0_slot132;
 1435813:                     r22 = r27.push;
 1435814:                     r18 = function() { // Environment: r0
 1435815:                         r0 = false;
 1435816:                         _closure1_slot16 = r0;
 1435817:                         r0 = undefined;
 1435818:                         return r0;
 1435819:                     };
 1435820:                     r18 = r22.bind(r27)(r18);
 1435821:                     r22 = function() { // Original name: canNotifyInterruptions, environment: r0
 1435822:                         r0 = _closure1_slot16;
 1435823:                         return r0;
 1435824:                     };
 1435825:                     r18 = _closure0_slot125;
 1435826:                     r36 = 0;
 1435827:                     r35 = r26;
 1435828:                     r34 = r23;
 1435829:                     r33 = r24;
 1435830:                     r32 = r22;
 1435831:                     r18 = r37[r18](r36, r35, r34, r33, r32);
 1435832:                     var _closure1_slot17 = r18;
 1435833:                     r18 = _closure0_slot130;
 1435834:                     r35 = r25;
 1435835:                     r34 = r23;
 1435836:                     r33 = r24;
 1435837:                     r32 = r22;
 1435838:                     r18 = r37[r18](r36, r35, r34, r33, r32);
 1435839:                     var _closure1_slot18 = r18;
 1435840:                     r3 = r3.getStream;
 1435841:                     r3 = r3.bind(r6)(r4);
 1435842:                     var _closure1_slot19 = r3;
 1435843:                     r1 = r1.length;
 1435844:                     r1 = r1 > r2;
 1435845:                     var _closure1_slot20 = r1;
 1435846:                     _closure0_slot74 = r5;
 1435847:                     _closure0_slot75 = r5;
 1435848:                     r1 = false;
 1435849:                     _closure0_slot76 = r1;
 1435850:                     r1 = global;
 1435851:                     r2 = r1.Set;
 1435852:                     r3 = Object.create(r2.prototype);
 1435853:                     r36 = r3;
 1435854:                     r2 = new r37[r2](r36);
 1435855:                     r18 = r2 instanceof Object ? r2 : r3;
 1435856:                     var _closure1_slot21 = r18;
 1435857:                     r3 = r1.Object;
 1435858:                     r2 = r3.entries;
 1435859:                     r22 = r2.bind(r3)(r17);
 1435860:                     r2 = r22;
 1435861:                     r3 = r2[Symbol.iterator];
 1435862:                     r2 = r3().next;
 1435863: case 545:
 1435864:                     r22 = r2;
 1435865:                     r24 = r22().value;
 1435866:                     r22 = r3;
 1435867:                     if(!(r22 !== r6)) { _fun21580_ip = 712; continue _fun21580 }
 1435868: case 562: // try_start_2
 1435869:                     r23 = r24;
 1435870:                     r22 = r23[Symbol.iterator];
 1435871:                     r23 = r22().next;
 1435872:                     r25 = r23().value;
 1435873:                     r23 = r22;
 1435874:                     r23 = r23 === r6;
 1435875:                     r24 = undefined;
 1435876:                     if(r23) { _fun21580_ip = 587; continue _fun21580 }
 1435877: case 584:
 1435878:                     r24 = r25;
 1435879: case 587:
 1435880:                     r21 = r24;
 1435881:                     if(r23) { _fun21580_ip = 596; continue _fun21580 }
 1435882: case 593:
 1435883:                     r22.return();
 1435884: case 596:
 1435885:                     r22 = _closure0_slot30;
 1435886:                     r16 = r22;
 1435887:                     r23 = r22.FUSION_CATEGORIES;
 1435888:                     r22 = r21;
 1435889:                     r22 = r23[r22];
 1435890:                     r20 = r22;
 1435891:                     if(!r22) { _fun21580_ip = 700; continue _fun21580 }
 1435892: case 622:
 1435893:                     r22 = r20;
 1435894:                     r24 = r22.outputs;
 1435895:                     r22 = r24;
 1435896:                     r23 = r22[Symbol.iterator];
 1435897:                     r22 = r23().next;
 1435898: case 637:
 1435899:                     r24 = r22;
 1435900:                     r24 = r24().value;
 1435901:                     r25 = r23;
 1435902:                     if(!(r25 !== r6)) { _fun21580_ip = 700; continue _fun21580 }
 1435903: case 651: // try_start_0
 1435904:                     r19 = r24;
 1435905:                     r24 = r24.replaces;
 1435906:                     if(!r24) { _fun21580_ip = 691; continue _fun21580 }
 1435907: case 663:
 1435908:                     r25 = r18.add;
 1435909:                     r24 = r19;
 1435910:                     r26 = r24.replaces;
 1435911:                     r24 = r26.toLowerCase;
 1435912:                     r24 = r24.bind(r26)();
 1435913:                     r24 = r25.bind(r18)(r24);
 1435914: case 691:
 1435915:                     _fun21580_ip = 637; continue _fun21580;
 1435916: case 693: // try_end0 // catch_target0
 1435917:                     CatchBlockStart(arg_register=22);
 1435918:                     r23.return();
 1435919:                     throw r22;
 1435920: case 700:
 1435921:                     _fun21580_ip = 545; continue _fun21580;
 1435922: case 705: // try_end2 // catch_target2
 1435923:                     CatchBlockStart(arg_register=2);
 1435924:                     r3.return();
 1435925:                     throw r2;
 1435926: case 712:
 1435927:                     r3 = new Array(0);
 1435928:                     var _closure1_slot22 = r3;
 1435929:                     r2 = r1.Object;
 1435930:                     r1 = r2.entries;
 1435931:                     r17 = r1.bind(r2)(r17);
 1435932:                     r1 = r17;
 1435933:                     r2 = r1[Symbol.iterator];
 1435934:                     r1 = r2().next;
 1435935: case 742:
 1435936:                     r17 = r1;
 1435937:                     r18 = r17().value;
 1435938:                     r17 = r2;
 1435939:                     if(!(r17 !== r6)) { _fun21580_ip = 1090; continue _fun21580 }
 1435940: case 759: // try_start_3
 1435941:                     r20 = r18;
 1435942:                     r17 = r20[Symbol.iterator];
 1435943:                     r20 = r17().next;
 1435944:                     r18 = r20;
 1435945:                     r21 = r18().value;
 1435946:                     r18 = r17;
 1435947:                     r18 = r18 === r6;
 1435948:                     r19 = undefined;
 1435949:                     if(r18) { _fun21580_ip = 787; continue _fun21580 }
 1435950: case 784:
 1435951:                     r19 = r21;
 1435952: case 787:
 1435953:                     r14 = r19;
 1435954:                     r19 = undefined;
 1435955:                     if(r18) { _fun21580_ip = 820; continue _fun21580 }
 1435956: case 795:
 1435957:                     r21 = r20().value;
 1435958:                     r20 = r17;
 1435959:                     r20 = r20 === r6;
 1435960:                     r19 = undefined;
 1435961:                     r18 = r20;
 1435962:                     if(r20) { _fun21580_ip = 820; continue _fun21580 }
 1435963: case 814:
 1435964:                     r19 = r21;
 1435965:                     r18 = r20;
 1435966: case 820:
 1435967:                     r13 = r19;
 1435968:                     if(r18) { _fun21580_ip = 829; continue _fun21580 }
 1435969: case 826:
 1435970:                     r17.return();
 1435971: case 829:
 1435972:                     r17 = _closure0_slot30;
 1435973:                     r16 = r17;
 1435974:                     r18 = r17.FUSION_FILTERS;
 1435975:                     r17 = r13;
 1435976:                     r17 = r18[r17];
 1435977:                     r12 = r17;
 1435978:                     if(r17) { _fun21580_ip = 857; continue _fun21580 }
 1435979: case 855:
 1435980:                     _fun21580_ip = 742; continue _fun21580;
 1435981: case 857:
 1435982:                     r17 = r16;
 1435983:                     r18 = r17.FUSION_CATEGORIES;
 1435984:                     r17 = r14;
 1435985:                     r17 = r18[r17];
 1435986:                     r11 = r17;
 1435987:                     if(r17) { _fun21580_ip = 884; continue _fun21580 }
 1435988: case 879:
 1435989:                     _fun21580_ip = 742; continue _fun21580;
 1435990: case 884:
 1435991:                     r10 = {};
 1435992:                     r18 = r4 == r5;
 1435993:                     r17 = undefined;
 1435994:                     if(r18) { _fun21580_ip = 907; continue _fun21580 }
 1435995: case 895:
 1435996:                     r18 = r11;
 1435997:                     r18 = r18.key;
 1435998:                     r17 = r4[r18];
 1435999: case 907:
 1436000:                     r9 = r17;
 1436001:                     r17 = r12;
 1436002:                     r19 = r17.params;
 1436003:                     r17 = r19;
 1436004:                     r18 = r17[Symbol.iterator];
 1436005:                     r17 = r18().next;
 1436006: case 924:
 1436007:                     r19 = r17;
 1436008:                     r19 = r19().value;
 1436009:                     r20 = r18;
 1436010:                     if(!(r20 !== r6)) { _fun21580_ip = 1000; continue _fun21580 }
 1436011: case 938: // try_start_1
 1436012:                     r8 = r19;
 1436013:                     r21 = r10;
 1436014:                     r20 = r19.key;
 1436015:                     r23 = r9;
 1436016:                     r22 = r23 == r5;
 1436017:                     r19 = undefined;
 1436018:                     if(r22) { _fun21580_ip = 974; continue _fun21580 }
 1436019: case 961:
 1436020:                     r22 = r8;
 1436021:                     r22 = r22.stateKey;
 1436022:                     r19 = r23[r22];
 1436023: case 974:
 1436024:                     if(!(r19 == r5)) { _fun21580_ip = 987; continue _fun21580 }
 1436025: case 978:
 1436026:                     r22 = r8;
 1436027:                     r19 = r22.defaultValue;
 1436028: case 987:
 1436029:                     r21[r20] = r19;
 1436030:                     _fun21580_ip = 924; continue _fun21580;
 1436031: case 993: // try_end1 // catch_target1
 1436032:                     CatchBlockStart(arg_register=17);
 1436033:                     r18.return();
 1436034:                     throw r17;
 1436035: case 1000:
 1436036:                     r17 = r12;
 1436037:                     r19 = r17.createFilter;
 1436038:                     r18 = r10;
 1436039:                     r7 = r19.bind(r17)(r18);
 1436040:                     r20 = r17.createProcessor;
 1436041:                     if(!(r20 == r5)) { _fun21580_ip = 1036; continue _fun21580 }
 1436042: case 1027:
 1436043:                     r17 = r11;
 1436044:                     r20 = r17.createProcessor;
 1436045: case 1036:
 1436046:                     r18 = r3.push;
 1436047:                     r17 = {'categoryKey': null, 'category': null, 'processor': null};
 1436048:                     r19 = r14;
 1436049:                     r17[0] = r19;
 1436050:                     r19 = r11;
 1436051:                     r17[1] = r19;
 1436052:                     r19 = r7;
 1436053:                     r19 = r20.bind(r6)(r19);
 1436054:                     r17[2] = r19;
 1436055:                     r17 = r18.bind(r3)(r17);
 1436056:                     _fun21580_ip = 742; continue _fun21580;
 1436057: case 1083: // try_end3 // catch_target3
 1436058:                     CatchBlockStart(arg_register=1);
 1436059:                     r2.return();
 1436060:                     throw r1;
 1436061: case 1090:
 1436062:                     r1 = {};
 1436063:                     var _closure1_slot23 = r1;
 1436064:                     r0 = function(a0) { // Environment: r0
 1436065:                         _fun30314: for(var _fun30314_ip = 0; ; ) switch(_fun30314_ip) {
 1436066: case 0:
 1436067:                             r0 = a0;
 1436068:                             r5 = undefined;
 1436069:                             r18 = undefined;
 1436070:                             r17 = undefined;
 1436071:                             r16 = undefined;
 1436072:                             r15 = undefined;
 1436073:                             r14 = undefined;
 1436074:                             r13 = undefined;
 1436075:                             r11 = undefined;
 1436076:                             r10 = undefined;
 1436077:                             r3 = r0.name;
 1436078:                             r2 = r3.startsWith;
 1436079:                             r12 = 'system';
 1436080:                             r2 = r2.bind(r3)(r12);
 1436081:                             if(r2) { _fun30314_ip = 1840; continue _fun30314 }
 1436082: case 49:
 1436083:                             r3 = _closure0_slot68;
 1436084:                             r4 = r3.offsetNs;
 1436085:                             r2 = null;
 1436086:                             if(!(r4 !== r2)) { _fun30314_ip = 87; continue _fun30314 }
 1436087: case 65:
 1436088:                             r4 = r0.time;
 1436089:                             r3 = r3.offsetNs;
 1436090:                             r3 = r4 + r3;
 1436091:                             r0['time'] = r3;
 1436092: case 87:
 1436093:                             r6 = r0.name;
 1436094:                             r4 = 'camera';
 1436095:                             if(!(r6 !== r4)) { _fun30314_ip = 1763; continue _fun30314 }
 1436096: case 106:
 1436097:                             r4 = _closure0_slot136;
 1436098:                             if(!(r4 == r2)) { _fun30314_ip = 432; continue _fun30314 }
 1436099: case 117:
 1436100:                             r6 = r0.name;
 1436101:                             r4 = 'location';
 1436102:                             if(!(r6 === r4)) { _fun30314_ip = 432; continue _fun30314 }
 1436103: case 133:
 1436104:                             r4 = r0.values;
 1436105:                             r4 = r4.latitude;
 1436106:                             if(!(r4 != r2)) { _fun30314_ip = 432; continue _fun30314 }
 1436107: case 151:
 1436108:                             r4 = r0.values;
 1436109:                             r4 = r4.longitude;
 1436110:                             if(!(r4 != r2)) { _fun30314_ip = 432; continue _fun30314 }
 1436111: case 169:
 1436112:                             r4 = global;
 1436113:                             r7 = r4.isNaN;
 1436114:                             r6 = r0.values;
 1436115:                             r6 = r6.latitude;
 1436116:                             r6 = r7.bind(r5)(r6);
 1436117:                             if(r6) { _fun30314_ip = 432; continue _fun30314 }
 1436118: case 199:
 1436119:                             r6 = r4.isNaN;
 1436120:                             r4 = r0.values;
 1436121:                             r4 = r4.longitude;
 1436122:                             r4 = r6.bind(r5)(r4);
 1436123:                             if(r4) { _fun30314_ip = 432; continue _fun30314 }
 1436124: case 227:
 1436125:                             r4 = {'latitude': null, 'longitude': null};
 1436126:                             r6 = r0.values;
 1436127:                             r6 = r6.latitude;
 1436128:                             r4[0] = r6;
 1436129:                             r6 = r0.values;
 1436130:                             r6 = r6.longitude;
 1436131:                             r4[1] = r6;
 1436132:                             _closure0_slot136 = r4;
 1436133:                             r4 = _closure1_slot20;
 1436134:                             if(!r4) { _fun30314_ip = 317; continue _fun30314 }
 1436135: case 274:
 1436136:                             r19 = _closure0_slot102;
 1436137:                             r4 = r0.values;
 1436138:                             r9 = r4.latitude;
 1436139:                             r4 = r0.values;
 1436140:                             r7 = r4.longitude;
 1436141:                             r6 = _closure1_slot4;
 1436142:                             r4 = 0;
 1436143:                             r4 = r19.bind(r4)(r9, r7, r6);
 1436144:                             _closure0_slot133 = r4;
 1436145: case 317:
 1436146:                             r4 = _closure0_slot133;
 1436147:                             if(!(r4 == r2)) { _fun30314_ip = 432; continue _fun30314 }
 1436148: case 325:
 1436149:                             r4 = _closure1_slot2;
 1436150:                             if(!r4) { _fun30314_ip = 432; continue _fun30314 }
 1436151: case 332:
 1436152:                             r6 = _closure0_slot57;
 1436153:                             r7 = r6.locationPriorityTemplates;
 1436154:                             r6 = _closure1_slot3;
 1436155:                             r6 = r7[r6];
 1436156:                             r6 = r6.value;
 1436157:                             var _closure1_slot0 = r6;
 1436158:                             r9 = _closure0_slot10;
 1436159:                             r7 = r9.reverseGeocodeAsync;
 1436160:                             r6 = {'latitude': null, 'longitude': null};
 1436161:                             r19 = r0.values;
 1436162:                             r19 = r19.latitude;
 1436163:                             r6[0] = r19;
 1436164:                             r19 = r0.values;
 1436165:                             r19 = r19.longitude;
 1436166:                             r6[1] = r19;
 1436167:                             r7 = r7.bind(r9)(r6);
 1436168:                             r6 = r7.then;
 1436169:                             r4 = function(a0) { // Environment: r4
 1436170:                                 _fun35848: for(var _fun35848_ip = 0; ; ) switch(_fun35848_ip) {
 1436171: case 0:
 1436172:                                     r9 = a0;
 1436173:                                     r6 = r9.length;
 1436174:                                     r3 = 0;
 1436175:                                     if(!(r6 > r3)) { _fun35848_ip = 141; continue _fun35848 }
 1436176: case 17:
 1436177:                                     r6 = _closure1_slot0;
 1436178:                                     r6 = r6.length;
 1436179:                                     r5 = r3 < r6;
 1436180:                                     r2 = 1;
 1436181:                                     r4 = null;
 1436182:                                     r0 = 0;
 1436183:                                     if(!r5) { _fun35848_ip = 141; continue _fun35848 }
 1436184: case 46:
 1436185:                                     r11 = r9[r0];
 1436186:                                     r6 = _closure1_slot0;
 1436187:                                     r10 = r6[r0];
 1436188:                                     r10 = r11[r10];
 1436189:                                     r1 = r0;
 1436190:                                     if(!(r10 != r4)) { _fun35848_ip = 128; continue _fun35848 }
 1436191: case 69:
 1436192:                                     r12 = _closure0_slot98;
 1436193:                                     r11 = r12.includes;
 1436194:                                     r11 = r11.bind(r12)(r10);
 1436195:                                     if(r11) { _fun35848_ip = 128; continue _fun35848 }
 1436196: case 86:
 1436197:                                     r12 = r10.match;
 1436198:                                     r11 = /^\d+$/;
 1436199:                                     r11 = r12.bind(r10)(r11);
 1436200:                                     if(r11) { _fun35848_ip = 128; continue _fun35848 }
 1436201: case 113:
 1436202:                                     r11 = r10.length;
 1436203:                                     if(!(r11 > r3)) { _fun35848_ip = 128; continue _fun35848 }
 1436204: case 122:
 1436205:                                     _closure0_slot133 = r10;
 1436206:                                     _fun35848_ip = 141; continue _fun35848;
 1436207: case 128:
 1436208:                                     r0 = r1 + r2;
 1436209:                                     r6 = r6.length;
 1436210:                                     if(r0 < r6) { _fun35848_ip = 46; continue _fun35848 }
 1436211: case 141:
 1436212:                                     r4 = undefined;
 1436213:                                     return r4;
 1436214:                                 }
 1436215:                             };
 1436216:                             r4 = r6.bind(r7)(r4);
 1436217: case 432:
 1436218:                             r4 = _closure1_slot13;
 1436219:                             r6 = r4.bind(r5)(r0);
 1436220:                             r4 = _closure1_slot14;
 1436221:                             r6 = r4.bind(r5)(r6);
 1436222:                             r4 = _closure1_slot12;
 1436223:                             r4 = r4.bind(r5)(r6);
 1436224:                             r6 = _closure1_slot22;
 1436225:                             r7 = r6;
 1436226:                             r9 = r7[Symbol.iterator];
 1436227:                             r7 = r9().next;
 1436228:                             r6 = global;
 1436229: case 471:
 1436230:                             r19 = r7;
 1436231:                             r19 = r19().value;
 1436232:                             r20 = r9;
 1436233:                             if(!(r20 !== r5)) { _fun30314_ip = 991; continue _fun30314 }
 1436234: case 488: // try_start_3
 1436235:                             r20 = r19.categoryKey;
 1436236:                             r18 = r19.category;
 1436237:                             r20 = r19.processor;
 1436238:                             r19 = r20.onData;
 1436239:                             r19 = r19.bind(r20)(r4);
 1436240:                             r17 = r19;
 1436241:                             if(!r19) { _fun30314_ip = 979; continue _fun30314 }
 1436242: case 526:
 1436243:                             r19 = r18;
 1436244:                             r21 = r19.outputs;
 1436245:                             r19 = r21;
 1436246:                             r20 = r19[Symbol.iterator];
 1436247:                             r19 = r20().next;
 1436248: case 541:
 1436249:                             r21 = r19;
 1436250:                             r21 = r21().value;
 1436251:                             r22 = r20;
 1436252:                             if(!(r22 !== r5)) { _fun30314_ip = 979; continue _fun30314 }
 1436253: case 558: // try_start_2
 1436254:                             r16 = r21;
 1436255:                             r21 = r21.appends;
 1436256:                             if(r21) { _fun30314_ip = 785; continue _fun30314 }
 1436257: case 573:
 1436258:                             r13 = {};
 1436259:                             r23 = r6.Object;
 1436260:                             r22 = r23.entries;
 1436261:                             r21 = r16;
 1436262:                             r21 = r21.resultMapping;
 1436263:                             r23 = r22.bind(r23)(r21);
 1436264:                             r21 = r23;
 1436265:                             r22 = r21[Symbol.iterator];
 1436266:                             r21 = r22().next;
 1436267: case 606:
 1436268:                             r23 = r21;
 1436269:                             r24 = r23().value;
 1436270:                             r23 = r22;
 1436271:                             if(!(r23 !== r5)) { _fun30314_ip = 719; continue _fun30314 }
 1436272: case 620: // try_start_0
 1436273:                             r26 = r24;
 1436274:                             r23 = r26[Symbol.iterator];
 1436275:                             r26 = r23().next;
 1436276:                             r24 = r26;
 1436277:                             r27 = r24().value;
 1436278:                             r24 = r23;
 1436279:                             r24 = r24 === r5;
 1436280:                             r25 = undefined;
 1436281:                             if(r24) { _fun30314_ip = 648; continue _fun30314 }
 1436282: case 645:
 1436283:                             r25 = r27;
 1436284: case 648:
 1436285:                             r11 = r25;
 1436286:                             r25 = undefined;
 1436287:                             if(r24) { _fun30314_ip = 681; continue _fun30314 }
 1436288: case 656:
 1436289:                             r27 = r26().value;
 1436290:                             r26 = r23;
 1436291:                             r26 = r26 === r5;
 1436292:                             r25 = undefined;
 1436293:                             r24 = r26;
 1436294:                             if(r26) { _fun30314_ip = 681; continue _fun30314 }
 1436295: case 675:
 1436296:                             r25 = r27;
 1436297:                             r24 = r26;
 1436298: case 681:
 1436299:                             r10 = r25;
 1436300:                             if(r24) { _fun30314_ip = 690; continue _fun30314 }
 1436301: case 687:
 1436302:                             r23.return();
 1436303: case 690:
 1436304:                             r25 = r13;
 1436305:                             r24 = r11;
 1436306:                             r26 = r17;
 1436307:                             r23 = r10;
 1436308:                             r23 = r26[r23];
 1436309:                             r25[r24] = r23;
 1436310:                             _fun30314_ip = 606; continue _fun30314;
 1436311: case 712: // try_end0 // catch_target0
 1436312:                             CatchBlockStart(arg_register=21);
 1436313:                             r22.return();
 1436314:                             throw r21;
 1436315: case 719:
 1436316:                             r21 = r16;
 1436317:                             r21 = r21.transformResult;
 1436318:                             if(!r21) { _fun30314_ip = 748; continue _fun30314 }
 1436319: case 731:
 1436320:                             r23 = r16;
 1436321:                             r22 = r23.transformResult;
 1436322:                             r21 = r13;
 1436323:                             r21 = r22.bind(r23)(r21);
 1436324: case 748:
 1436325:                             r23 = _closure1_slot23;
 1436326:                             r8 = r23;
 1436327:                             r21 = r16;
 1436328:                             r22 = r21.replaces;
 1436329:                             r21 = r22.toLowerCase;
 1436330:                             r22 = r21.bind(r22)();
 1436331:                             r21 = r13;
 1436332:                             r23[r22] = r21;
 1436333:                             _fun30314_ip = 541; continue _fun30314;
 1436334: case 785:
 1436335:                             r22 = r4.name;
 1436336:                             r21 = r16;
 1436337:                             r23 = r21.appends;
 1436338:                             r21 = r23.toLowerCase;
 1436339:                             r21 = r21.bind(r23)();
 1436340:                             if(!(r22 === r21)) { _fun30314_ip = 967; continue _fun30314 }
 1436341: case 815:
 1436342:                             r23 = r6.Object;
 1436343:                             r22 = r23.entries;
 1436344:                             r21 = r16;
 1436345:                             r21 = r21.resultMapping;
 1436346:                             r23 = r22.bind(r23)(r21);
 1436347:                             r21 = r23;
 1436348:                             r22 = r21[Symbol.iterator];
 1436349:                             r21 = r22().next;
 1436350: case 846:
 1436351:                             r23 = r21;
 1436352:                             r24 = r23().value;
 1436353:                             r23 = r22;
 1436354:                             if(!(r23 !== r5)) { _fun30314_ip = 967; continue _fun30314 }
 1436355: case 860: // try_start_1
 1436356:                             r26 = r24;
 1436357:                             r23 = r26[Symbol.iterator];
 1436358:                             r26 = r23().next;
 1436359:                             r24 = r26;
 1436360:                             r27 = r24().value;
 1436361:                             r24 = r23;
 1436362:                             r24 = r24 === r5;
 1436363:                             r25 = undefined;
 1436364:                             if(r24) { _fun30314_ip = 888; continue _fun30314 }
 1436365: case 885:
 1436366:                             r25 = r27;
 1436367: case 888:
 1436368:                             r15 = r25;
 1436369:                             r25 = undefined;
 1436370:                             if(r24) { _fun30314_ip = 921; continue _fun30314 }
 1436371: case 896:
 1436372:                             r27 = r26().value;
 1436373:                             r26 = r23;
 1436374:                             r26 = r26 === r5;
 1436375:                             r25 = undefined;
 1436376:                             r24 = r26;
 1436377:                             if(r26) { _fun30314_ip = 921; continue _fun30314 }
 1436378: case 915:
 1436379:                             r25 = r27;
 1436380:                             r24 = r26;
 1436381: case 921:
 1436382:                             r14 = r25;
 1436383:                             if(r24) { _fun30314_ip = 930; continue _fun30314 }
 1436384: case 927:
 1436385:                             r23.return();
 1436386: case 930:
 1436387:                             r25 = r4.values;
 1436388:                             r24 = r15;
 1436389:                             r26 = r17;
 1436390:                             r23 = r14;
 1436391:                             r23 = r26[r23];
 1436392:                             if(!(r23 == r2)) { _fun30314_ip = 954; continue _fun30314 }
 1436393: case 952:
 1436394:                             r23 = null;
 1436395: case 954:
 1436396:                             r25[r24] = r23;
 1436397:                             _fun30314_ip = 846; continue _fun30314;
 1436398: case 960: // try_end1 // catch_target1
 1436399:                             CatchBlockStart(arg_register=21);
 1436400:                             r22.return();
 1436401:                             throw r21;
 1436402: case 967:
 1436403:                             _fun30314_ip = 541; continue _fun30314;
 1436404: case 972: // try_end2 // catch_target2
 1436405:                             CatchBlockStart(arg_register=19);
 1436406:                             r20.return();
 1436407:                             throw r19;
 1436408: case 979:
 1436409:                             _fun30314_ip = 471; continue _fun30314;
 1436410: case 984: // try_end3 // catch_target3
 1436411:                             CatchBlockStart(arg_register=7);
 1436412:                             r9.return();
 1436413:                             throw r7;
 1436414: case 991:
 1436415:                             r7 = _closure0_slot76;
 1436416:                             if(!r7) { _fun30314_ip = 1031; continue _fun30314 }
 1436417: case 998:
 1436418:                             r9 = r4.name;
 1436419:                             r7 = 'orientation';
 1436420:                             if(!(r9 === r7)) { _fun30314_ip = 1031; continue _fun30314 }
 1436421: case 1011:
 1436422:                             r10 = _closure0_slot78;
 1436423:                             r9 = r4.values;
 1436424:                             r7 = 0;
 1436425:                             r7 = r10.bind(r7)(r9);
 1436426:                             _closure0_slot75 = r7;
 1436427: case 1031:
 1436428:                             r10 = _closure1_slot21;
 1436429:                             r9 = r10.has;
 1436430:                             r7 = r4.name;
 1436431:                             r7 = r9.bind(r10)(r7);
 1436432:                             if(!r7) { _fun30314_ip = 1174; continue _fun30314 }
 1436433: case 1053:
 1436434:                             r9 = _closure1_slot23;
 1436435:                             r8 = r9;
 1436436:                             r7 = r4.name;
 1436437:                             r7 = r9[r7];
 1436438:                             if(r7) { _fun30314_ip = 1074; continue _fun30314 }
 1436439: case 1072:
 1436440:                             return r2;
 1436441: case 1074:
 1436442:                             r7 = _closure1_slot7;
 1436443:                             if(!r7) { _fun30314_ip = 1147; continue _fun30314 }
 1436444: case 1081:
 1436445:                             r10 = _closure0_slot15;
 1436446:                             r9 = r10.recordNewData;
 1436447:                             if(!(r9 != r2)) { _fun30314_ip = 1147; continue _fun30314 }
 1436448: case 1095:
 1436449:                             r7 = {'name': null, 'time': null, 'values': null};
 1436450:                             r11 = r4.name;
 1436451:                             r11 = r12 + r11;
~~~

### Function: ExportScreen
Occurrences: 1

#### Occurrence 1: line 1372720

~~~text
 1372712:                 r2 = r10 === r9;
 1372713:                 r7 = r8.bind(r1)(r2, r7);
 1372714:                 r6[2] = r7;
 1372715:                 r3[1] = r6;
 1372716:                 r3 = r5.bind(r1)(r4, r3);
 1372717:                 return r3;
 1372718:             };
 1372719:             var _closure0_slot21 = r5;
 1372720:             r5 = function(a0) { // Original name: ExportScreen, environment: r3
 1372721:                 _fun20972: for(var _fun20972_ip = 0; ; ) switch(_fun20972_ip) {
 1372722: case 0:
 1372723:                     r7 = a0;
 1372724:                     r9 = r7.route;
 1372725:                     r7 = r7.navigation;
 1372726:                     var _closure1_slot0 = r7;
 1372727:                     r2 = undefined;
 1372728:                     var _closure1_slot1 = r2;
 1372729:                     var _closure1_slot2 = r2;
 1372730:                     var _closure1_slot3 = r2;
 1372731:                     var _closure1_slot4 = r2;
 1372732:                     var _closure1_slot5 = r2;
 1372733:                     var _closure1_slot6 = r2;
 1372734:                     var _closure1_slot7 = r2;
 1372735:                     var _closure1_slot8 = r2;
 1372736:                     var _closure1_slot9 = r2;
 1372737:                     var _closure1_slot10 = r2;
 1372738:                     r14 = _closure0_slot7;
 1372739:                     r8 = r14.useStore;
 1372740:                     r8 = r8.bind(r2)();
 1372741:                     r11 = r8;
 1372742:                     r10 = r11[Symbol.iterator];
 1372743:                     r11 = r10().next;
 1372744:                     r8 = r11;
 1372745:                     r8 = r8().value;
 1372746:                     r12 = r10;
 1372747:                     r1 = r12 === r2;
 1372748:                     r13 = undefined;
 1372749:                     if(r1) { _fun20972_ip = 108; continue _fun20972 }
 1372750: case 105:
 1372751:                     r13 = r8;
 1372752: case 108:
 1372753:                     _closure1_slot1 = r13;
 1372754:                     r8 = undefined;
 1372755:                     if(r1) { _fun20972_ip = 142; continue _fun20972 }
 1372756: case 117:
 1372757:                     r11 = r11().value;
 1372758:                     r12 = r10;
 1372759:                     r4 = r12 === r2;
 1372760:                     r8 = undefined;
 1372761:                     r1 = r4;
 1372762:                     if(r4) { _fun20972_ip = 142; continue _fun20972 }
 1372763: case 136:
 1372764:                     r8 = r11;
 1372765:                     r1 = r4;
 1372766: case 142:
 1372767:                     _closure1_slot2 = r8;
 1372768:                     if(r1) { _fun20972_ip = 152; continue _fun20972 }
 1372769: case 149:
 1372770:                     r10.return();
 1372771: case 152:
 1372772:                     r10 = r14.getAccentColor;
 1372773:                     r29 = r10.bind(r2)(r13);
 1372774:                     _closure1_slot3 = r29;
 1372775:                     r10 = _closure0_slot3;
 1372776:                     r11 = r10.useState;
 1372777:                     r4 = false;
 1372778:                     r12 = r11.bind(r10)(r4);
 1372779:                     r15 = r12;
 1372780:                     r11 = r15[Symbol.iterator];
 1372781:                     r15 = r11().next;
 1372782:                     r12 = r15;
 1372783:                     r12 = r12().value;
 1372784:                     r16 = r11;
 1372785:                     r1 = r16 === r2;
 1372786:                     r26 = undefined;
 1372787:                     if(r1) { _fun20972_ip = 211; continue _fun20972 }
 1372788: case 208:
 1372789:                     r26 = r12;
 1372790: case 211:
 1372791:                     _closure1_slot4 = r26;
 1372792:                     r12 = undefined;
 1372793:                     if(r1) { _fun20972_ip = 245; continue _fun20972 }
 1372794: case 220:
 1372795:                     r15 = r15().value;
 1372796:                     r16 = r11;
 1372797:                     r3 = r16 === r2;
 1372798:                     r12 = undefined;
 1372799:                     r1 = r3;
 1372800:                     if(r3) { _fun20972_ip = 245; continue _fun20972 }
 1372801: case 239:
 1372802:                     r12 = r15;
 1372803:                     r1 = r3;
 1372804: case 245:
 1372805:                     _closure1_slot5 = r12;
 1372806:                     if(r1) { _fun20972_ip = 255; continue _fun20972 }
 1372807: case 252:
 1372808:                     r11.return();
 1372809: case 255:
 1372810:                     r12 = r10.useState;
 1372811:                     r11 = {'name': null, 'format': null};
 1372812:                     r15 = r14.getFileName;
 1372813:                     r15 = r15.bind(r2)(r13);
 1372814:                     r11[0] = r15;
 1372815:                     r14 = r14.getFileFormat;
 1372816:                     r14 = r14.bind(r2)(r13);
 1372817:                     r11[1] = r14;
 1372818:                     r12 = r12.bind(r10)(r11);
 1372819:                     r15 = r12;
 1372820:                     r11 = r15[Symbol.iterator];
 1372821:                     r15 = r11().next;
 1372822:                     r12 = r15;
 1372823:                     r14 = r12().value;
 1372824:                     r12 = r11;
 1372825:                     r1 = r12 === r2;
 1372826:                     r12 = undefined;
 1372827:                     if(r1) { _fun20972_ip = 329; continue _fun20972 }
 1372828: case 326:
 1372829:                     r12 = r14;
 1372830: case 329:
 1372831:                     _closure1_slot6 = r12;
 1372832:                     r14 = undefined;
 1372833:                     if(r1) { _fun20972_ip = 363; continue _fun20972 }
 1372834: case 338:
 1372835:                     r15 = r15().value;
 1372836:                     r16 = r11;
 1372837:                     r3 = r16 === r2;
 1372838:                     r14 = undefined;
 1372839:                     r1 = r3;
 1372840:                     if(r3) { _fun20972_ip = 363; continue _fun20972 }
 1372841: case 357:
 1372842:                     r14 = r15;
 1372843:                     r1 = r3;
 1372844: case 363:
 1372845:                     _closure1_slot7 = r14;
 1372846:                     if(r1) { _fun20972_ip = 373; continue _fun20972 }
 1372847: case 370:
 1372848:                     r11.return();
 1372849: case 373:
 1372850:                     r11 = r9.params;
 1372851:                     r27 = r11.recordings;
 1372852:                     _closure1_slot8 = r27;
 1372853:                     r21 = r11.hintTitle;
 1372854:                     r20 = r11.hintMessage;
 1372855:                     r1 = null;
 1372856:                     r3 = r9 == r1;
 1372857:                     r14 = undefined;
 1372858:                     if(r3) { _fun20972_ip = 431; continue _fun20972 }
 1372859: case 411:
 1372860:                     r9 = r9.params;
 1372861:                     r1 = r9 == r1;
 1372862:                     r14 = undefined;
 1372863:                     if(r1) { _fun20972_ip = 431; continue _fun20972 }
 1372864: case 425:
 1372865:                     r14 = r9.fromScreen;
 1372866: case 431:
 1372867:                     r11 = r27.reduce;
 1372868:                     r0 = 0;
 1372869:                     r9 = function(a0, a1) {
 1372870:                         _fun29950: for(var _fun29950_ip = 0; ; ) switch(_fun29950_ip) {
 1372871: case 0:
 1372872:                             r2 = global;
 1372873:                             r5 = r2.Math;
 1372874:                             r4 = r5.abs;
 1372875:                             r2 = a1;
 1372876:                             r2 = r2.duration;
 1372877:                             r1 = null;
 1372878:                             if(!(r2 == r1)) { _fun29950_ip = 30; continue _fun29950 }
 1372879: case 28:
 1372880:                             r2 = 0;
 1372881: case 30:
 1372882:                             r3 = a0;
 1372883:                             r2 = r4.bind(r5)(r2);
 1372884:                             r2 = r3 + r2;
 1372885:                             return r2;
 1372886:                         }
 1372887:                     };
 1372888:                     r9 = r11.bind(r27)(r9, r0);
 1372889:                     r1 = _closure0_slot16;
 1372890:                     r6 = r9 > r1;
 1372891:                     _closure1_slot9 = r6;
 1372892:                     r9 = _closure0_slot13;
 1372893:                     r9 = r9.useSafeAreaInsets;
 1372894:                     r16 = r9.bind(r2)();
 1372895:                     r9 = global;
 1372896:                     r15 = r9.Math;
 1372897:                     r11 = r15.max;
 1372898:                     r9 = r16.bottom;
 1372899:                     r0 = 30;
 1372900:                     r17 = r11.bind(r15)(r0, r9);
 1372901:                     _closure1_slot10 = r17;
 1372902:                     r11 = r10.useEffect;
 1372903:                     r9 = new Array(4);
 1372904:                     r9[0] = r7;
 1372905:                     r9[1] = r13;
 1372906:                     r9[2] = r12;
 1372907:                     r9[3] = r8;
 1372908:                     r8 = function() { // Environment: r19
 1372909:                         r3 = _closure1_slot0;
 1372910:                         r2 = r3.addListener;
 1372911:                         r1 = 'beforeRemove';
 1372912:                         r0 = function(a0) { // Environment: r0
 1372913:                             _fun35694: for(var _fun35694_ip = 0; ; ) switch(_fun35694_ip) {
 1372914: case 0:
 1372915:                                 r2 = a0;
 1372916:                                 r2 = r2.data;
 1372917:                                 r2 = r2.action;
 1372918:                                 r3 = r2.type;
 1372919:                                 r2 = 'RESET';
 1372920:                                 if(!(r3 !== r2)) { _fun35694_ip = 56; continue _fun35694 }
 1372921: case 27:
 1372922:                                 r3 = global;
 1372923:                                 r3 = r3.setTimeout;
 1372924:                                 r0 = 1;
 1372925:                                 r1 = undefined;
 1372926:                                 r2 = function() { // Environment: r2
 1372927:                                     r2 = _closure1_slot2;
 1372928:                                     r0 = undefined;
 1372929:                                     r1 = function(a0) { // Environment: r1
 1372930:                                         r2 = _closure0_slot7;
 1372931:                                         r5 = r2.setFileFormat;
 1372932:                                         r1 = _closure1_slot6;
 1372933:                                         r4 = r1.format;
 1372934:                                         r0 = undefined;
 1372935:                                         r3 = a0;
 1372936:                                         r3 = r5.bind(r0)(r3, r4);
 1372937:                                         r2 = r2.setFileName;
 1372938:                                         r1 = r1.name;
 1372939:                                         r1 = r2.bind(r0)(r3, r1);
 1372940:                                         return r1;
 1372941:                                     };
 1372942:                                     r1 = r2.bind(r0)(r1);
 1372943:                                     return r0;
 1372944:                                 };
 1372945:                                 r2 = r3.bind(r1)(r2, r0);
 1372946:                                 return r1;
 1372947: case 56:
 1372948:                                 r1 = undefined;
 1372949:                                 return r1;
 1372950:                             }
 1372951:                         };
 1372952:                         r0 = r2.bind(r3)(r1, r0);
 1372953:                         return r0;
 1372954:                     };
 1372955:                     r8 = r11.bind(r10)(r8, r9);
 1372956:                     r9 = r10.useLayoutEffect;
 1372957:                     r8 = new Array(2);
 1372958:                     r8[0] = r7;
 1372959:                     r8[1] = r29;
 1372960:                     r7 = function() { // Environment: r19
 1372961:                         r3 = _closure1_slot0;
 1372962:                         r2 = r3.setOptions;
 1372963:                         r1 = {'headerRight': null};
 1372964:                         r4 = function() { // Original name: headerRight, environment: r4
 1372965:                             r5 = _closure0_slot15;
 1372966:                             r3 = r5.jsx;
 1372967:                             r4 = _closure0_slot4;
 1372968:                             r2 = r4.TouchableOpacity;
 1372969:                             r1 = {'style': null, 'onPress': null, 'children': null};
 1372970:                             r6 = {'minHeight': 32, 'justifyContent': 'center', 'alignItems': 'center'};
 1372971:                             r1[0] = r6;
 1372972:                             r6 = function() { // Original name: onPress, environment: r7
 1372973:                                 r3 = _closure0_slot2;
 1372974:                                 r2 = r3.openBrowserAsync;
 1372975:                                 r1 = _closure0_slot9;
 1372976:                                 r1 = r1.sensorLoggerResources;
 1372977:                                 r1 = r2.bind(r3)(r1);
 1372978:                                 r0 = undefined;
 1372979:                                 return r0;
 1372980:                             };
 1372981:                             r1[1] = r6;
 1372982:                             r6 = r5.jsx;
 1372983:                             r5 = r4.Text;
 1372984:                             r4 = {'style': null, 'children': null};
 1372985:                             r8 = {'fontSize': 16, 'color': null, 'fontFamily': null, 'marginHorizontal': 10};
 1372986:                             r9 = _closure1_slot3;
 1372987:                             r8[1] = r9;
 1372988:                             r9 = _closure0_slot5;
 1372989:                             r9 = r9.default;
 1372990:                             r9 = r9.regularFont;
 1372991:                             r8[2] = r9;
 1372992:                             r4[0] = r8;
 1372993:                             r7 = _closure0_slot6;
 1372994:                             r9 = r7.i18n;
 1372995:                             r8 = r9.t;
 1372996:                             r7 = 'exportScreen.help';
 1372997:                             r7 = r8.bind(r9)(r7);
 1372998:                             r4[1] = r7;
 1372999:                             r0 = undefined;
 1373000:                             r4 = r6.bind(r0)(r5, r4);
 1373001:                             r1[2] = r4;
 1373002:                             r1 = r3.bind(r0)(r2, r1);
 1373003:                             return r1;
 1373004:                         };
 1373005:                         r1[0] = r4;
 1373006:                         r1 = r2.bind(r3)(r1);
 1373007:                         r0 = undefined;
 1373008:                         return r0;
 1373009:                     };
 1373010:                     r7 = r9.bind(r10)(r7, r8);
 1373011:                     r24 = _closure0_slot15;
 1373012:                     r9 = r24.jsxs;
 1373013:                     r22 = _closure0_slot4;
 1373014:                     r8 = r22.View;
 1373015:                     r7 = {'style': null, 'children': null};
 1373016:                     r10 = {'backgroundColor': null};
 1373017:                     r30 = _closure0_slot5;
 1373018:                     r11 = r30.default;
 1373019:                     r11 = r11.white;
 1373020:                     r10[0] = r11;
 1373021:                     r7[0] = r10;
 1373022:                     r15 = _closure0_slot8;
 1373023:                     r12 = r15.renderIf;
 1373024:                     r11 = r21;
 1373025:                     if(!r11) { _fun20972_ip = 643; continue _fun20972 }
 1373026: case 640:
 1373027:                     r11 = r20;
 1373028: case 643:
 1373029:                     r18 = r24.jsx;
 1373030:                     r13 = r15.HintBar;
 1373031:                     r10 = {'title': null, 'message': null, 'accentColor': null};
 1373032:                     r10[0] = r21;
 1373033:                     r10[1] = r20;
 1373034:                     r10[2] = r29;
 1373035:                     r10 = r18.bind(r2)(r13, r10);
 1373036:                     r11 = r12.bind(r2)(r11, r10);
 1373037:                     r10 = new Array(3);
 1373038:                     r10[0] = r11;
 1373039:                     r13 = r24.jsx;
 1373040:                     r12 = r22.SectionList;
 1373041:                     r11 = _closure0_slot17;
 1373042:                     if(!(typeof r11 !== 'object')) { _fun20972_ip = 723; continue _fun20972 }
 1373043: case 715:
 1373044:                     r42 = 'Trying to call a non-function';
 1373045:                     r11 = throwTypeError(r43);
 1373046: case 723:
 1373047:                     r11 = 'Create Study';
 1373048:                     r5 = r14 === r11;
 1373049:                     r11 = {'automaticallyAdjustsScrollIndicatorInsets': false, 'sections': null, 'style': null, 'contentContainerStyle': null, 'stickySectionHeadersEnabled': true, 'keyExtractor': null, 'renderSectionHeader': null, 'renderItem': null, 'renderSectionFooter': null, 'ListFooterComponent': null};
 1373050:                     r18 = {'title': null, 'icon': 'document', 'data': null};
 1373051:                     r28 = _closure0_slot6;
 1373052:                     r21 = r28.i18n;
 1373053:                     r20 = r21.t;
 1373054:                     r14 = 'exportScreen.fileFormat';
 1373055:                     r14 = r20.bind(r21)(r14);
 1373056:                     r18[0] = r14;
 1373057:                     r14 = ['fileFormat'];
 1373058:                     r18[2] = r14;
 1373059:                     r14 = new Array(2);
 1373060:                     r14[0] = r18;
 1373061:                     r18 = {'title': null, 'icon': 'pencil', 'data': null};
 1373062:                     r25 = r28.i18n;
 1373063:                     r21 = r25.t;
 1373064:                     r20 = 'exportScreen.namingPattern';
 1373065:                     r20 = r21.bind(r25)(r20);
 1373066:                     r18[0] = r20;
 1373067:                     r20 = ['fileNaming'];
 1373068:                     r18[2] = r20;
 1373069:                     r14[1] = r18;
 1373070:                     r11[1] = r14;
 1373071:                     r14 = {'backgroundColor': null, 'height': '100%'};
 1373072:                     r18 = r30.default;
 1373073:                     r18 = r18.white;
 1373074:                     r14[0] = r18;
 1373075:                     r11[2] = r14;
 1373076:                     r14 = {'paddingLeft': null, 'paddingRight': null};
 1373077:                     r18 = r16.left;
 1373078:                     r14[0] = r18;
 1373079:                     r18 = r16.right;
 1373080:                     r14[1] = r18;
 1373081:                     r11[3] = r14;
 1373082:                     r14 = function(a0, a1) { // Original name: keyExtractor
 1373083:                         r1 = a1;
 1373084:                         r0 = a0;
 1373085:                         r0 = r0 + r1;
 1373086:                         return r0;
 1373087:                     };
 1373088:                     r11[5] = r14;
 1373089:                     r14 = function(a0) { // Original name: renderSectionHeader, environment: r19
 1373090:                         r1 = a0;
 1373091:                         r1 = r1.section;
 1373092:                         r6 = r1.title;
 1373093:                         r5 = r1.icon;
 1373094:                         r2 = _closure0_slot15;
 1373095:                         r3 = r2.jsx;
 1373096:                         r2 = _closure0_slot21;
 1373097:                         r1 = {'title': null, 'icon': null, 'navigation': null, 'state': null};
 1373098:                         r1[0] = r6;
 1373099:                         r1[1] = r5;
 1373100:                         r5 = _closure1_slot0;
 1373101:                         r1[2] = r5;
 1373102:                         r4 = _closure1_slot1;
 1373103:                         r1[3] = r4;
 1373104:                         r0 = undefined;
 1373105:                         r1 = r3.bind(r0)(r2, r1);
 1373106:                         return r1;
 1373107:                     };
 1373108:                     r11[6] = r14;
 1373109:                     r14 = function(a0) { // Original name: renderItem, environment: r19
 1373110:                         r1 = a0;
 1373111:                         r5 = r1.item;
 1373112:                         r2 = _closure0_slot15;
 1373113:                         r3 = r2.jsx;
 1373114:                         r2 = _closure0_slot18;
 1373115:                         r1 = {'sectionName': null, 'navigation': null, 'state': null, 'setState': null, 'exporting': null, 'internalFileOptions': null, 'setInternalFileOptions': null};
 1373116:                         r1[0] = r5;
 1373117:                         r5 = _closure1_slot0;
 1373118:                         r1[1] = r5;
 1373119:                         r5 = _closure1_slot1;
 1373120:                         r1[2] = r5;
 1373121:                         r5 = _closure1_slot2;
 1373122:                         r1[3] = r5;
 1373123:                         r5 = _closure1_slot4;
 1373124:                         r1[4] = r5;
 1373125:                         r5 = _closure1_slot6;
 1373126:                         r1[5] = r5;
 1373127:                         r4 = _closure1_slot7;
 1373128:                         r1[6] = r4;
 1373129:                         r0 = undefined;
 1373130:                         r1 = r3.bind(r0)(r2, r1);
 1373131:                         return r1;
 1373132:                     };
 1373133:                     r11[7] = r14;
 1373134:                     r14 = function() { // Original name: renderSectionFooter, environment: r23
 1373135:                         r2 = _closure0_slot15;
 1373136:                         r3 = r2.jsx;
 1373137:                         r1 = _closure0_slot9;
 1373138:                         r2 = r1.Divider;
 1373139:                         r1 = {'style': null};
 1373140:                         r4 = {'marginVertical': 5};
 1373141:                         r1[0] = r4;
 1373142:                         r0 = undefined;
 1373143:                         r1 = r3.bind(r0)(r2, r1);
 1373144:                         return r1;
 1373145:                     };
 1373146:                     r11[8] = r14;
 1373147:                     r14 = function() { // Original name: ListFooterComponent, environment: r19
 1373148:                         _fun29957: for(var _fun29957_ip = 0; ; ) switch(_fun29957_ip) {
 1373149: case 0:
 1373150:                             r7 = _closure0_slot15;
 1373151:                             r5 = r7.jsx;
 1373152:                             r6 = _closure0_slot4;
 1373153:                             r4 = r6.View;
 1373154:                             r8 = _closure1_slot10;
 1373155:                             r0 = 80;
 1373156:                             r10 = r0 + r8;
 1373157:                             r2 = _closure1_slot9;
 1373158:                             r0 = 0;
 1373159:                             if(!r2) { _fun29957_ip = 47; continue _fun29957 }
 1373160: case 44:
 1373161:                             r0 = 30;
 1373162: case 47:
 1373163:                             r3 = {'style': null, 'children': null};
 1373164:                             r8 = {'marginBottom': null};
 1373165:                             r10 = r10 + r0;
 1373166:                             r8[0] = r10;
 1373167:                             r3[0] = r8;
 1373168:                             r8 = r7.jsx;
 1373169:                             r7 = r6.Text;
 1373170:                             r6 = {'style': null, 'children': null};
 1373171:                             r10 = {'fontSize': 15, 'textAlign': 'center', 'color': null, 'paddingTop': 15, 'fontFamily': null, 'paddingHorizontal': 20};
 1373172:                             r11 = _closure0_slot5;
 1373173:                             r12 = r11.default;
 1373174:                             r12 = r12.lightgrey1;
 1373175:                             r10[2] = r12;
 1373176:                             r11 = r11.default;
 1373177:                             r11 = r11.regularFont;
 1373178:                             r10[4] = r11;
 1373179:                             r6[0] = r10;
 1373180:                             r9 = _closure0_slot6;
 1373181:                             r11 = r9.i18n;
 1373182:                             r10 = r11.t;
 1373183:                             r9 = 'exportScreen.footerNote';
 1373184:                             r9 = r10.bind(r11)(r9);
 1373185:                             r6[1] = r9;
 1373186:                             r2 = undefined;
 1373187:                             r6 = r8.bind(r2)(r7, r6);
 1373188:                             r3[1] = r6;
 1373189:                             r3 = r5.bind(r2)(r4, r3);
 1373190:                             return r3;
 1373191:                         }
 1373192:                     };
 1373193:                     r11[9] = r14;
 1373194:                     r11 = r13.bind(r2)(r12, r11);
 1373195:                     r10[1] = r11;
 1373196:                     r13 = r24.jsxs;
 1373197:                     r12 = r22.View;
 1373198:                     r11 = {'style': null, 'children': null};
 1373199:                     r14 = {'position': 'absolute', 'bottom': 0, 'width': '100%', 'backgroundColor': null, 'paddingBottom': null, 'paddingTop': 15, 'paddingLeft': null, 'paddingRight': null};
 1373200:                     r18 = r30.default;
 1373201:                     r18 = r18.white;
 1373202:                     r14[3] = r18;
 1373203:                     r14[4] = r17;
 1373204:                     r17 = r16.left;
 1373205:                     r14[6] = r17;
 1373206:                     r16 = r16.right;
 1373207:                     r14[7] = r16;
 1373208:                     r11[0] = r14;
 1373209:                     r16 = r15.renderIf;
 1373210:                     r1 = !r5;
 1373211:                     r3 = r1;
 1373212:                     if(r5) { _fun20972_ip = 1054; continue _fun20972 }
 1373213: case 1051:
 1373214:                     r3 = r6;
 1373215: case 1054:
 1373216:                     r18 = r24.jsx;
 1373217:                     r17 = r22.TouchableOpacity;
 1373218:                     r14 = {'disabled': null, 'onPress': null, 'children': null};
 1373219:                     r4 = r26 !== r4;
 1373220:                     r14[0] = r4;
 1373221:                     r20 = function() { // Original name: onPress, environment: r19
 1373222:                         r2 = _closure1_slot0;
 1373223:                         r1 = r2.navigate;
 1373224:                         r0 = 'File Server';
 1373225:                         r0 = r1.bind(r2)(r0);
 1373226:                         return r0;
 1373227:                     };
 1373228:                     r14[1] = r20;
 1373229:                     r25 = r24.jsxs;
 1373230:                     r21 = r22.View;
 1373231:                     r20 = {'style': null, 'children': null};
 1373232:                     r31 = {'flexDirection': 'row', 'alignItems': 'center', 'justifyContent': 'center', 'width': '90%', 'alignSelf': 'center', 'marginBottom': 10};
 1373233:                     r20[0] = r31;
 1373234:                     r33 = r24.jsx;
 1373235:                     r31 = _closure0_slot1;
 1373236:                     r32 = r31.default;
 1373237:                     r31 = {'name': 'information-circle-outline', 'size': 16, 'color': null, 'style': null};
 1373238:                     r34 = r30.default;
 1373239:                     r34 = r34.grey3;
 1373240:                     r31[2] = r34;
~~~

### Function: RenderSection
Occurrences: 5

#### Occurrence 1: line 1164639

~~~text
 1164631:                 };
 1164632:                 r4 = r5.bind(r6)(r4);
 1164633:                 r1[1] = r4;
 1164634:                 r0 = undefined;
 1164635:                 r1 = r3.bind(r0)(r2, r1);
 1164636:                 return r1;
 1164637:             };
 1164638:             var _closure0_slot35 = r7;
 1164639:             r7 = function(a0) { // Original name: RenderSection, environment: r3
 1164640:                 _fun18614: for(var _fun18614_ip = 0; ; ) switch(_fun18614_ip) {
 1164641: case 0:
 1164642:                     r8 = a0;
 1164643:                     r9 = r8.sectionName;
 1164644:                     r10 = r8.navigation;
 1164645:                     var _closure1_slot0 = r10;
 1164646:                     r10 = r8.studyState;
 1164647:                     var _closure1_slot1 = r10;
 1164648:                     r11 = r8.setStudyState;
 1164649:                     var _closure1_slot2 = r11;
 1164650:                     r24 = r8.accentColor;
 1164651:                     var _closure1_slot3 = r24;
 1164652:                     r33 = r8.state;
 1164653:                     var _closure1_slot4 = r33;
 1164654:                     r11 = r8.setState;
 1164655:                     var _closure1_slot5 = r11;
 1164656:                     r46 = r8.byobTested;
 1164657:                     r45 = r8.setByobTested;
 1164658:                     r57 = r8.webhookTested;
 1164659:                     r55 = r8.setWebhookTested;
 1164660:                     r18 = r8.isEditMode;
 1164661:                     var _closure1_slot6 = r18;
 1164662:                     r2 = undefined;
 1164663:                     var _closure1_slot22 = r2;
 1164664:                     var _closure1_slot23 = r2;
 1164665:                     var _closure1_slot24 = r2;
 1164666:                     var _closure1_slot25 = r2;
 1164667:                     var _closure1_slot26 = r2;
 1164668:                     var _closure1_slot27 = r2;
 1164669:                     var _closure1_slot28 = r2;
 1164670:                     var _closure1_slot29 = r2;
 1164671:                     r11 = 'studyName';
 1164672:                     var _closure2_slot0 = r11;
 1164673:                     r13 = function(a0) { // Environment: r8
 1164674:                         r2 = _closure1_slot2;
 1164675:                         r1 = {};
 1164676:                         r5 = _closure1_slot1;
 1164677:                         r6 = r1;
 1164678:                         r3 = copyDataProperties(r7, r6);
 1164679:                         r4 = _closure2_slot0;
 1164680:                         r3 = a0;
 1164681:                         r1[4] = r3;
 1164682:                         r0 = undefined;
 1164683:                         r1 = r2.bind(r0)(r1);
 1164684:                         return r1;
 1164685:                     };
 1164686:                     var _closure1_slot7 = r13;
 1164687:                     r8 = 'contact';
 1164688:                     var _closure2_slot0 = r8;
 1164689:                     r11 = 'description';
 1164690:                     var _closure2_slot0 = r11;
 1164691:                     r21 = /* fn#35206 already emitted */;
 1164692:                     var _closure1_slot8 = r21;
 1164693:                     r11 = 'privacy';
 1164694:                     var _closure2_slot0 = r11;
 1164695:                     r16 = /* fn#35206 already emitted */;
 1164696:                     var _closure1_slot9 = r16;
 1164697:                     r11 = 'studySize';
 1164698:                     var _closure2_slot0 = r11;
 1164699:                     r8 = /* fn#35206 already emitted */;
 1164700:                     var _closure1_slot10 = r8;
 1164701:                     r8 = 'deliveryMechanism';
 1164702:                     var _closure2_slot0 = r8;
 1164703:                     r11 = 'uploadInstructions';
 1164704:                     var _closure2_slot0 = r11;
 1164705:                     r43 = /* fn#35206 already emitted */;
 1164706:                     var _closure1_slot11 = r43;
 1164707:                     r11 = 'investigatorName';
 1164708:                     var _closure2_slot0 = r11;
 1164709:                     r28 = /* fn#35206 already emitted */;
 1164710:                     var _closure1_slot12 = r28;
 1164711:                     r8 = 'duration';
 1164712:                     var _closure2_slot0 = r8;
 1164713:                     r11 = /* fn#35206 already emitted */;
 1164714:                     var _closure1_slot13 = r11;
 1164715:                     r12 = 'questionnaire';
 1164716:                     var _closure2_slot0 = r12;
 1164717:                     r11 = /* fn#35206 already emitted */;
 1164718:                     var _closure1_slot14 = r11;
 1164719:                     r12 = 'reminders';
 1164720:                     var _closure2_slot0 = r12;
 1164721:                     r11 = /* fn#35206 already emitted */;
 1164722:                     var _closure1_slot15 = r11;
 1164723:                     r12 = 'uploadReminder';
 1164724:                     var _closure2_slot0 = r12;
 1164725:                     r11 = /* fn#35206 already emitted */;
 1164726:                     var _closure1_slot16 = r11;
 1164727:                     r12 = 'deleteAfterUpload';
 1164728:                     var _closure2_slot0 = r12;
 1164729:                     r11 = /* fn#35206 already emitted */;
 1164730:                     var _closure1_slot17 = r11;
 1164731:                     r12 = 'studyId';
 1164732:                     var _closure2_slot0 = r12;
 1164733:                     r11 = /* fn#35206 already emitted */;
 1164734:                     var _closure1_slot18 = r11;
 1164735:                     r12 = 'promptToRename';
 1164736:                     var _closure2_slot0 = r12;
 1164737:                     r11 = /* fn#35206 already emitted */;
 1164738:                     var _closure1_slot19 = r11;
 1164739:                     r11 = 's3BucketUrl';
 1164740:                     var _closure2_slot0 = r11;
 1164741:                     r11 = 'accessKeyId';
 1164742:                     var _closure2_slot0 = r11;
 1164743:                     r11 = 'secretAccessKey';
 1164744:                     var _closure2_slot0 = r11;
 1164745:                     r11 = 'webhookMode';
 1164746:                     var _closure2_slot0 = r11;
 1164747:                     r11 = 'webhookUrl';
 1164748:                     var _closure2_slot0 = r11;
 1164749:                     r12 = 'info';
 1164750:                     var _closure2_slot0 = r12;
 1164751:                     r11 = /* fn#35206 already emitted */;
 1164752:                     var _closure1_slot20 = r11;
 1164753:                     r12 = 'logo';
 1164754:                     var _closure2_slot0 = r12;
 1164755:                     r11 = /* fn#35206 already emitted */;
 1164756:                     var _closure1_slot21 = r11;
 1164757:                     r30 = r10.studyName;
 1164758:                     r27 = r10.contact;
 1164759:                     r22 = r10.description;
 1164760:                     r19 = r10.privacy;
 1164761:                     r25 = r10.info;
 1164762:                     _closure1_slot22 = r25;
 1164763:                     r20 = r10.studySize;
 1164764:                     r40 = r10.deliveryMechanism;
 1164765:                     r56 = r10.storageRegion;
 1164766:                     r4 = null;
 1164767:                     if(!(r56 == r4)) { _fun18614_ip = 661; continue _fun18614 }
 1164768: case 659:
 1164769:                     r56 = null;
 1164770: case 661:
 1164771:                     _closure1_slot23 = r56;
 1164772:                     r44 = r10.uploadInstructions;
 1164773:                     r29 = r10.investigatorName;
 1164774:                     r52 = r10.duration;
 1164775:                     r51 = r10.questionnaire;
 1164776:                     _closure1_slot24 = r51;
 1164777:                     r59 = r10.reminders;
 1164778:                     _closure1_slot25 = r59;
 1164779:                     r54 = r10.uploadReminder;
 1164780:                     r35 = r10.deleteAfterUpload;
 1164781:                     r53 = r10.studyId;
 1164782:                     r31 = r10.promptToRename;
 1164783:                     if(!(r31 == r4)) { _fun18614_ip = 732; continue _fun18614 }
 1164784: case 730:
 1164785:                     r31 = true;
 1164786: case 732:
 1164787:                     r49 = r10.s3BucketUrl;
 1164788:                     r48 = r10.accessKeyId;
 1164789:                     r47 = r10.secretAccessKey;
 1164790:                     r42 = r10.webhookMode;
 1164791:                     r58 = r10.webhookUrl;
 1164792:                     r65 = r10.logo;
 1164793:                     if(!(r65 == r4)) { _fun18614_ip = 774; continue _fun18614 }
 1164794: case 772:
 1164795:                     r65 = null;
 1164796: case 774:
 1164797:                     r10 = _closure0_slot3;
 1164798:                     r11 = r10.default;
 1164799:                     r10 = r11.useState;
 1164800:                     r3 = false;
 1164801:                     r11 = r10.bind(r11)(r3);
 1164802:                     r15 = r11;
 1164803:                     r10 = r15[Symbol.iterator];
 1164804:                     r15 = r10().next;
 1164805:                     r11 = r15;
 1164806:                     r11 = r11().value;
 1164807:                     r12 = r10;
 1164808:                     r3 = r12 === r2;
 1164809:                     r12 = undefined;
 1164810:                     if(r3) { _fun18614_ip = 826; continue _fun18614 }
 1164811: case 823:
 1164812:                     r12 = r11;
 1164813: case 826:
 1164814:                     r11 = undefined;
 1164815:                     if(r3) { _fun18614_ip = 856; continue _fun18614 }
 1164816: case 831:
 1164817:                     r15 = r15().value;
 1164818:                     r32 = r10;
 1164819:                     r5 = r32 === r2;
 1164820:                     r11 = undefined;
 1164821:                     r3 = r5;
 1164822:                     if(r5) { _fun18614_ip = 856; continue _fun18614 }
 1164823: case 850:
 1164824:                     r11 = r15;
 1164825:                     r3 = r5;
 1164826: case 856:
 1164827:                     _closure1_slot26 = r11;
 1164828:                     if(r3) { _fun18614_ip = 866; continue _fun18614 }
 1164829: case 863:
 1164830:                     r10.return();
 1164831: case 866:
 1164832:                     r10 = 'whatAreStudies';
 1164833:                     if(!(r9 !== r10)) { _fun18614_ip = 5905; continue _fun18614 }
 1164834: case 877:
 1164835:                     r10 = 'basicInformation';
 1164836:                     if(!(r9 !== r10)) { _fun18614_ip = 5252; continue _fun18614 }
 1164837: case 888:
 1164838:                     r10 = 'sensorSelection';
 1164839:                     if(!(r9 !== r10)) { _fun18614_ip = 4658; continue _fun18614 }
 1164840: case 899:
 1164841:                     r10 = 'studyParticipants';
 1164842:                     if(!(r9 !== r10)) { _fun18614_ip = 4464; continue _fun18614 }
 1164843: case 910:
 1164844:                     r10 = 'configuration';
 1164845:                     if(!(r9 !== r10)) { _fun18614_ip = 4143; continue _fun18614 }
 1164846: case 921:
 1164847:                     r10 = 'dataDeliveryMechanism';
 1164848:                     if(!(r9 !== r10)) { _fun18614_ip = 3179; continue _fun18614 }
 1164849: case 932:
 1164850:                     r10 = 'webhook';
 1164851:                     if(!(r9 !== r10)) { _fun18614_ip = 2721; continue _fun18614 }
 1164852: case 943:
 1164853:                     r10 = 'participantQuestionnaire';
 1164854:                     if(!(r9 !== r10)) { _fun18614_ip = 2450; continue _fun18614 }
 1164855: case 954:
 1164856:                     if(!(r9 !== r8)) { _fun18614_ip = 2196; continue _fun18614 }
 1164857: case 961:
 1164858:                     r8 = 'customId';
 1164859:                     if(!(r9 !== r8)) { _fun18614_ip = 1332; continue _fun18614 }
 1164860: case 972:
 1164861:                     r8 = 'notifications';
 1164862:                     if(!(r9 !== r8)) { _fun18614_ip = 982; continue _fun18614 }
 1164863: case 980:
 1164864:                     return r4;
 1164865: case 982:
 1164866:                     r32 = _closure0_slot19;
 1164867:                     r10 = r32.jsxs;
 1164868:                     r15 = _closure0_slot4;
 1164869:                     r9 = r15.View;
 1164870:                     r8 = {'style': null, 'children': null};
 1164871:                     r11 = {'paddingBottom': 15, 'marginHorizontal': null};
 1164872:                     r3 = _closure0_slot21;
 1164873:                     r11[1] = r3;
 1164874:                     r8[0] = r11;
 1164875:                     r50 = r32.jsx;
 1164876:                     r34 = r15.Text;
 1164877:                     r11 = {'style': null, 'children': 'Send reminders to participants to start a recording if they opt-into notifications.'};
 1164878:                     r60 = {};
 1164879:                     r61 = _closure0_slot54;
 1164880:                     r67 = r61.bodyText;
 1164881:                     r68 = r60;
 1164882:                     r61 = copyDataProperties(r69, r68);
 1164883:                     r0 = 15;
 1164884:                     r60['marginBottom'] = r0;
 1164885:                     r11[0] = r60;
 1164886:                     r34 = r50.bind(r2)(r34, r11);
 1164887:                     r11 = new Array(4);
 1164888:                     r11[0] = r34;
 1164889:                     r50 = r59.map;
 1164890:                     r34 = function(a0, a1) { // Environment: r23
 1164891:                         r5 = a1;
 1164892:                         r3 = _closure0_slot19;
 1164893:                         r4 = r3.jsx;
 1164894:                         r3 = _closure0_slot51;
 1164895:                         r2 = {'index': null, 'reminders': null, 'setReminders': null, 'accentColor': null};
 1164896:                         r2[0] = r5;
 1164897:                         r6 = _closure1_slot25;
 1164898:                         r2[1] = r6;
 1164899:                         r6 = _closure1_slot15;
 1164900:                         r2[2] = r6;
 1164901:                         r1 = _closure1_slot3;
 1164902:                         r2[3] = r1;
 1164903:                         r1 = r5.toString;
 1164904:                         r1 = r1.bind(r5)();
 1164905:                         r0 = undefined;
 1164906:                         r1 = r4.bind(r0)(r3, r2, r1);
 1164907:                         return r1;
 1164908:                     };
 1164909:                     r34 = r50.bind(r59)(r34);
 1164910:                     r11[1] = r34;
 1164911:                     r50 = r32.jsx;
 1164912:                     r34 = r15.View;
 1164913:                     r15 = {'style': null, 'children': null};
 1164914:                     r59 = {'marginLeft': 'auto', 'marginBottom': 5};
 1164915:                     r15[0] = r59;
 1164916:                     r61 = r32.jsx;
 1164917:                     r59 = _closure0_slot10;
 1164918:                     r60 = r59.PillButton;
 1164919:                     r59 = {'icon': 'plus', 'backgroundColor': null, 'text': 'Add Reminder', 'onPress': null};
 1164920:                     r59[1] = r24;
 1164921:                     r62 = function() { // Original name: onPress, environment: r23
 1164922:                         _fun28743: for(var _fun28743_ip = 0; ; ) switch(_fun28743_ip) {
 1164923: case 0:
 1164924:                             r6 = _closure1_slot25;
 1164925:                             r12 = _closure1_slot4;
 1164926:                             r11 = _closure1_slot0;
 1164927:                             r8 = _closure0_slot6;
 1164928:                             r8 = r8.getSubscription;
 1164929:                             r3 = undefined;
 1164930:                             r9 = r8.bind(r3)(r12);
 1164931:                             r8 = r6.length;
 1164932:                             r0 = 0;
 1164933:                             if(!(r8 > r0)) { _fun28743_ip = 62; continue _fun28743 }
 1164934: case 46:
 1164935:                             r8 = 'ultimate';
 1164936:                             if(!(r9 !== r8)) { _fun28743_ip = 62; continue _fun28743 }
 1164937: case 54:
 1164938:                             r8 = 'pro';
 1164939:                             if(!(r9 === r8)) { _fun28743_ip = 111; continue _fun28743 }
 1164940: case 62:
 1164941:                             r8 = r6.length;
 1164942:                             r1 = 4;
 1164943:                             r4 = r8 >= r1;
 1164944:                             r2 = true;
 1164945:                             if(!r4) { _fun28743_ip = 150; continue _fun28743 }
 1164946: case 79:
 1164947:                             r8 = _closure0_slot4;
 1164948:                             r13 = r8.Alert;
 1164949:                             r10 = r13.alert;
~~~

#### Occurrence 2: line 1179723

~~~text
 1179715:             r5 = r12.__esModule;
 1179716:             r11 = r12;
 1179717:             if(r5) { _fun2515_ip = 1684; continue _fun2515 }
 1179718: case 1671:
 1179719:             r5 = {'default': null};
 1179720:             r5[0] = r12;
 1179721:             r11 = r5;
 1179722: case 1684:
 1179723:             r5 = function(a0) { // Original name: RenderSectionInternal, environment: r3
 1179724:                 _fun18686: for(var _fun18686_ip = 0; ; ) switch(_fun18686_ip) {
 1179725: case 0:
 1179726:                     r0 = a0;
 1179727:                     r40 = r0.sectionId;
 1179728:                     r10 = r0.navigation;
 1179729:                     var _closure1_slot0 = r10;
 1179730:                     r8 = r0.isInStudy;
 1179731:                     var _closure1_slot1 = r8;
 1179732:                     r1 = r0.hintTitle;
 1179733:                     var _closure1_slot2 = r1;
 1179734:                     r1 = r0.hintMessage;
 1179735:                     var _closure1_slot3 = r1;
 1179736:                     r15 = r0.state;
 1179737:                     var _closure1_slot4 = r15;
 1179738:                     r13 = r0.setState;
 1179739:                     var _closure1_slot5 = r13;
 1179740:                     r5 = r0.decoderLink;
 1179741:                     r3 = undefined;
 1179742:                     var _closure1_slot6 = r3;
 1179743:                     var _closure1_slot7 = r3;
 1179744:                     var _closure1_slot8 = r3;
 1179745:                     var _closure1_slot9 = r3;
 1179746:                     var _closure1_slot10 = r3;
 1179747:                     var _closure1_slot11 = r3;
 1179748:                     var _closure1_slot12 = r3;
 1179749:                     r68 = undefined;
 1179750:                     r64 = undefined;
 1179751:                     var _closure1_slot13 = r3;
 1179752:                     var _closure1_slot14 = r3;
 1179753:                     var _closure1_slot15 = r3;
 1179754:                     var _closure1_slot16 = r3;
 1179755:                     var _closure1_slot17 = r3;
 1179756:                     var _closure1_slot18 = r3;
 1179757:                     var _closure1_slot19 = r3;
 1179758:                     var _closure1_slot20 = r3;
 1179759:                     r4 = _closure0_slot26;
 1179760:                     r1 = r4.getSensorSpeed;
 1179761:                     r0 = 'Microphone';
 1179762:                     r58 = r1.bind(r3)(r15, r0);
 1179763:                     r0 = r4.getAdditionalLocation;
 1179764:                     r43 = r0.bind(r3)(r15);
 1179765:                     r0 = r4.getAdditionalOrientation;
 1179766:                     r48 = r0.bind(r3)(r15);
 1179767:                     r0 = r4.getUncalibrated;
 1179768:                     r36 = r0.bind(r3)(r15);
 1179769:                     r0 = r4.getWatchHighRateMotion;
 1179770:                     r42 = r0.bind(r3)(r15);
 1179771:                     r0 = r4.getCheckpoint;
 1179772:                     r35 = r0.bind(r3)(r15);
 1179773:                     r0 = r4.getCheckpointHours;
 1179774:                     r39 = r0.bind(r3)(r15);
 1179775:                     r0 = r4.getCheckpointMode;
 1179776:                     r37 = r0.bind(r3)(r15);
 1179777:                     r0 = r4.getConfirmEnding;
 1179778:                     r16 = r0.bind(r3)(r15);
 1179779:                     r0 = r4.getInlinePreview;
 1179780:                     r27 = r0.bind(r3)(r15);
 1179781:                     r0 = r4.getLiveActivity;
 1179782:                     r22 = r0.bind(r3)(r15);
 1179783:                     r0 = r4.getInlinePreviewHistory;
 1179784:                     r31 = r0.bind(r3)(r15);
 1179785:                     r0 = r4.getHttpPush;
 1179786:                     r26 = r0.bind(r3)(r15);
 1179787:                     r0 = r4.getMqtt;
 1179788:                     r38 = r0.bind(r3)(r15);
 1179789:                     r0 = r4.getAccentColor;
 1179790:                     r11 = r0.bind(r3)(r15);
 1179791:                     _closure1_slot6 = r11;
 1179792:                     r0 = r4.getWorkflow;
 1179793:                     r32 = r0.bind(r3)(r15);
 1179794:                     r0 = r4.getCamera;
 1179795:                     r56 = r0.bind(r3)(r15);
 1179796:                     r0 = r4.getKeepAwake;
 1179797:                     r18 = r0.bind(r3)(r15);
 1179798:                     r0 = r4.getProximityLock;
 1179799:                     r0 = r0.bind(r3)(r15);
 1179800:                     r1 = r4.getFlash;
 1179801:                     r60 = r1.bind(r3)(r15);
 1179802:                     r1 = r4.getImageQuality;
 1179803:                     r59 = r1.bind(r3)(r15);
 1179804:                     r1 = r4.getCameraMode;
 1179805:                     r55 = r1.bind(r3)(r15);
 1179806:                     _closure1_slot7 = r55;
 1179807:                     r1 = r4.getCameraFps;
 1179808:                     r52 = r1.bind(r3)(r15);
 1179809:                     r1 = r4.getCameraDepth;
 1179810:                     r2 = r1.bind(r3)(r15);
 1179811:                     r1 = r4.getSubscription;
 1179812:                     r9 = r1.bind(r3)(r15);
 1179813:                     _closure1_slot8 = r9;
 1179814:                     r1 = r4.getCoordinatesCloaking;
 1179815:                     r61 = r1.bind(r3)(r15);
 1179816:                     r1 = r4.getLocationNavigation;
 1179817:                     r1 = r1.bind(r3)(r15);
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
 1179851:                     r1 = r4.getIntervalToneSeconds;
 1179852:                     r1 = r1.bind(r3)(r15);
 1179853:                     _closure1_slot10 = r1;
 1179854:                     r6 = r4.getIntervalToneType;
 1179855:                     r45 = r6.bind(r3)(r15);
 1179856:                     _closure1_slot11 = r45;
 1179857:                     r6 = r4.getCameraType;
 1179858:                     r23 = r6.bind(r3)(r56);
 1179859:                     r4 = r4.getCameraLensOrder;
 1179860:                     r20 = r4.bind(r3)(r15);
 1179861:                     r4 = _closure0_slot28;
 1179862:                     r6 = r4.useCameraDevice;
 1179863:                     r17 = true;
 1179864:                     r6 = r6.bind(r3)(r23, r17, r20);
 1179865:                     r4 = r4.supportsDepth;
 1179866:                     r54 = r4.bind(r3)(r6);
 1179867:                     r23 = r6;
 1179868:                     if(!r2) { _fun18686_ip = 779; continue _fun18686 }
 1179869: case 731:
 1179870:                     r23 = r6;
 1179871:                     if(!r23) { _fun18686_ip = 779; continue _fun18686 }
 1179872: case 737:
 1179873:                     r4 = {};
 1179874:                     r81 = r4;
 1179875:                     r80 = r6;
 1179876:                     r20 = copyDataProperties(r82, r81);
 1179877:                     r25 = r6.formats;
 1179878:                     r20 = r25.filter;
 1179879:                     r6 = function(a0) {
 1179880:                         r0 = a0;
 1179881:                         r0 = r0.supportsDepthCapture;
 1179882:                         return r0;
 1179883:                     };
 1179884:                     r6 = r20.bind(r25)(r6);
 1179885:                     r4['formats'] = r6;
 1179886:                     r23 = r4;
 1179887: case 779:
 1179888:                     _closure1_slot12 = r23;
 1179889:                     r20 = _closure0_slot20;
 1179890:                     r4 = r20.qualityMap;
 1179891:                     r6 = r4[r59];
 1179892:                     r4 = 'Medium';
 1179893:                     if(!r6) { _fun18686_ip = 807; continue _fun18686 }
 1179894: case 804:
 1179895:                     r4 = r59;
 1179896: case 807:
 1179897:                     r25 = _closure0_slot5;
 1179898:                     r33 = r25.useCameraFormat;
 1179899:                     r6 = r20.getFormatFilters;
 1179900:                     r6 = r6.bind(r3)(r4, r55, r52);
 1179901:                     r33 = r33.bind(r3)(r23, r6);
 1179902:                     r57 = 'Video';
 1179903:                     r47 = r55 === r57;
 1179904:                     r6 = null;
 1179905:                     r44 = r4;
 1179906:                     r4 = null;
 1179907:                     if(!r47) { _fun18686_ip = 891; continue _fun18686 }
 1179908: case 854:
 1179909:                     r4 = null;
 1179910:                     if(!r23) { _fun18686_ip = 891; continue _fun18686 }
 1179911: case 859:
 1179912:                     r41 = r25.getCameraFormat;
 1179913:                     r25 = r20.getResolutionFilter;
 1179914:                     r44 = r25.bind(r3)(r44, r55);
 1179915:                     r25 = new Array(1);
 1179916:                     r25[0] = r44;
 1179917:                     r4 = r41.bind(r3)(r23, r25);
 1179918: case 891:
 1179919:                     r41 = null;
 1179920:                     r44 = null;
 1179921:                     r50 = null;
 1179922:                     if(!r47) { _fun18686_ip = 1396; continue _fun18686 }
 1179923: case 903:
 1179924:                     r41 = null;
 1179925:                     r44 = null;
 1179926:                     r50 = null;
 1179927:                     if(!r23) { _fun18686_ip = 1396; continue _fun18686 }
 1179928: case 915:
 1179929:                     r41 = null;
 1179930:                     r44 = null;
 1179931:                     r50 = null;
 1179932:                     if(!r33) { _fun18686_ip = 1396; continue _fun18686 }
 1179933: case 927:
 1179934:                     r23 = r33.minFps;
 1179935:                     r23 = r52 >= r23;
 1179936:                     if(!r23) { _fun18686_ip = 950; continue _fun18686 }
 1179937: case 940:
 1179938:                     r25 = r33.maxFps;
 1179939:                     r23 = r52 <= r25;
 1179940: case 950:
 1179941:                     if(r23) { _fun18686_ip = 1254; continue _fun18686 }
 1179942: case 956:
 1179943:                     r25 = function(a0, a1) { // Original name: getFormatForQuality, environment: r12
 1179944:                         r2 = _closure0_slot5;
 1179945:                         r3 = r2.getCameraFormat;
 1179946:                         r2 = _closure1_slot12;
 1179947:                         r4 = _closure0_slot20;
 1179948:                         r6 = r4.getFormatFilters;
 1179949:                         r5 = _closure1_slot7;
 1179950:                         r0 = undefined;
 1179951:                         r4 = a1;
 1179952:                         r1 = a0;
 1179953:                         r1 = r6.bind(r0)(r1, r5, r4);
 1179954:                         r1 = r3.bind(r0)(r2, r1);
 1179955:                         return r1;
 1179956:                     };
 1179957:                     r62 = new Array(0);
 1179958:                     r23 = global;
 1179959:                     r53 = r23.Object;
 1179960:                     r23 = r53.keys;
 1179961:                     r20 = r20.qualityMap;
 1179962:                     r53 = r23.bind(r53)(r20);
 1179963:                     r20 = r53;
 1179964:                     r23 = r20[Symbol.iterator];
 1179965:                     r20 = r23().next;
 1179966:                     r53 = 0;
 1179967: case 997:
 1179968:                     r69 = r20;
 1179969:                     r69 = r69().value;
 1179970:                     r70 = r23;
 1179971:                     if(!(r70 !== r3)) { _fun18686_ip = 1083; continue _fun18686 }
 1179972: case 1011: // try_start_0
 1179973:                     r68 = r69;
 1179974:                     if(!(r69 !== r59)) { _fun18686_ip = 1074; continue _fun18686 }
 1179975: case 1018:
 1179976:                     r69 = r68;
 1179977:                     r69 = r25.bind(r53)(r69, r52);
 1179978:                     r64 = r69;
 1179979:                     if(!r69) { _fun18686_ip = 1072; continue _fun18686 }
 1179980: case 1033:
 1179981:                     r69 = r64;
 1179982:                     r69 = r69.minFps;
 1179983:                     if(!(r52 >= r69)) { _fun18686_ip = 1072; continue _fun18686 }
 1179984: case 1046:
 1179985:                     r69 = r64;
 1179986:                     r69 = r69.maxFps;
 1179987:                     if(!(r52 <= r69)) { _fun18686_ip = 1072; continue _fun18686 }
 1179988: case 1059:
 1179989:                     r70 = r62.push;
 1179990:                     r69 = r68;
 1179991:                     r69 = r70.bind(r62)(r69);
 1179992: case 1072:
 1179993:                     _fun18686_ip = 997; continue _fun18686;
 1179994: case 1074:
 1179995:                     _fun18686_ip = 997; continue _fun18686;
 1179996: case 1076: // try_end0 // catch_target0
 1179997:                     CatchBlockStart(arg_register=20);
 1179998:                     r23.return();
 1179999:                     throw r20;
 1180000: case 1083:
 1180001:                     r20 = _closure0_slot80;
 1180002:                     r20 = r20.bind(r53)();
 1180003:                     r20 = r20[r59];
 1180004:                     if(r20) { _fun18686_ip = 1101; continue _fun18686 }
 1180005: case 1098:
 1180006:                     r20 = r59;
 1180007: case 1101:
 1180008:                     r25 = _closure0_slot36;
 1180009:                     r68 = r25.i18n;
 1180010:                     r64 = r68.t;
 1180011:                     r23 = {'fps': null, 'quality': null, 'min': null, 'max': null};
 1180012:                     r23[0] = r52;
 1180013:                     r23[1] = r20;
 1180014:                     r20 = r33.minFps;
 1180015:                     r23[2] = r20;
 1180016:                     r20 = r33.maxFps;
 1180017:                     r23[3] = r20;
 1180018:                     r20 = 'settings.camera.maxVideoFpsWarning';
 1180019:                     r20 = r64.bind(r68)(r20, r23);
 1180020:                     r23 = r62.length;
 1180021:                     r23 = r23 > r53;
 1180022:                     r41 = null;
 1180023:                     r44 = null;
 1180024:                     r50 = r20;
 1180025:                     if(!r23) { _fun18686_ip = 1396; continue _fun18686 }
 1180026: case 1181:
 1180027:                     r53 = r62.map;
 1180028:                     r23 = function(a0) { // Environment: r14
 1180029:                         _fun28798: for(var _fun28798_ip = 0; ; ) switch(_fun28798_ip) {
 1180030: case 0:
 1180031:                             r1 = a0;
 1180032:                             r0 = {'Lowest': null, 'Low': null, 'Medium': null, 'High': null};
 1180033:                             r2 = _closure0_slot36;
~~~

#### Occurrence 3: line 1369218

~~~text
 1369210:                     r7 = r9.bind(r1)(r8, r7);
 1369211:                     r6[1] = r7;
 1369212:                     r3[3] = r6;
 1369213:                     r3 = r5.bind(r1)(r4, r3);
 1369214:                     return r3;
 1369215:                 }
 1369216:             };
 1369217:             var _closure0_slot15 = r1;
 1369218:             r1 = function(a0) { // Original name: RenderSection, environment: r2
 1369219:                 _fun20956: for(var _fun20956_ip = 0; ; ) switch(_fun20956_ip) {
 1369220: case 0:
 1369221:                     r3 = a0;
 1369222:                     r4 = r3.navigation;
 1369223:                     r4 = r3.sectionName;
 1369224:                     r5 = r3.recordings;
 1369225:                     r21 = r3.accentColor;
 1369226:                     r23 = r3.title;
 1369227:                     var _closure1_slot0 = r23;
 1369228:                     r22 = r3.setTitle;
 1369229:                     var _closure1_slot1 = r22;
 1369230:                     r20 = r3.description;
 1369231:                     var _closure1_slot2 = r20;
 1369232:                     r19 = r3.setDescription;
 1369233:                     var _closure1_slot3 = r19;
 1369234:                     r12 = r3.emoji;
 1369235:                     r13 = r3.setEmoji;
 1369236:                     r5 = r3.selectedRecordingId;
 1369237:                     r5 = r3.setSelectedRecordingId;
 1369238:                     r15 = r3.templateCode;
 1369239:                     var _closure1_slot4 = r15;
 1369240:                     r5 = r3.setTemplateCode;
 1369241:                     var _closure1_slot5 = r5;
 1369242:                     r11 = r3.storyToDuplicate;
 1369243:                     r3 = r3.setStoryToDuplicate;
 1369244:                     var _closure1_slot6 = r3;
 1369245:                     r3 = 'whatAreStories';
 1369246:                     if(!(r4 !== r3)) { _fun20956_ip = 1498; continue _fun20956 }
 1369247: case 140:
 1369248:                     r3 = 'template';
 1369249:                     if(!(r4 !== r3)) { _fun20956_ip = 1385; continue _fun20956 }
 1369250: case 151:
 1369251:                     r3 = 'duplicate';
 1369252:                     if(!(r4 !== r3)) { _fun20956_ip = 935; continue _fun20956 }
 1369253: case 162:
 1369254:                     r3 = 'overview';
 1369255:                     if(!(r4 !== r3)) { _fun20956_ip = 445; continue _fun20956 }
 1369256: case 173:
 1369257:                     r3 = 'goodToKnow';
 1369258:                     if(!(r4 !== r3)) { _fun20956_ip = 185; continue _fun20956 }
 1369259: case 181:
 1369260:                     r1 = undefined;
 1369261:                     return r1;
 1369262: case 185:
 1369263:                     r3 = _closure0_slot14;
 1369264:                     r5 = r3.jsx;
 1369265:                     r3 = _closure0_slot3;
 1369266:                     r4 = r3.View;
 1369267:                     r3 = {'style': null, 'children': null};
 1369268:                     r6 = {'marginHorizontal': 20, 'marginBottom': 10};
 1369269:                     r3[0] = r6;
 1369270:                     r6 = {'icon': 'play-circle', 'text': null};
 1369271:                     r7 = _closure0_slot6;
 1369272:                     r14 = r7.i18n;
 1369273:                     r10 = r14.t;
 1369274:                     r8 = 'createStory.tipManaged';
 1369275:                     r8 = r10.bind(r14)(r8);
 1369276:                     r6[1] = r8;
 1369277:                     r8 = new Array(5);
 1369278:                     r8[0] = r6;
 1369279:                     r6 = {'icon': 'phone-portrait', 'text': null};
 1369280:                     r16 = r7.i18n;
 1369281:                     r14 = r16.t;
 1369282:                     r10 = 'createStory.tipDesktop';
 1369283:                     r10 = r14.bind(r16)(r10);
 1369284:                     r6[1] = r10;
 1369285:                     r8[1] = r6;
 1369286:                     r6 = {'icon': 'warning', 'text': null};
 1369287:                     r16 = r7.i18n;
 1369288:                     r14 = r16.t;
 1369289:                     r10 = 'createStory.tipLink';
 1369290:                     r10 = r14.bind(r16)(r10);
 1369291:                     r6[1] = r10;
 1369292:                     r8[2] = r6;
 1369293:                     r6 = {'icon': 'lock-closed', 'text': null};
 1369294:                     r16 = r7.i18n;
 1369295:                     r14 = r16.t;
 1369296:                     r10 = 'createStory.tipLock';
 1369297:                     r10 = r14.bind(r16)(r10);
 1369298:                     r6[1] = r10;
 1369299:                     r8[3] = r6;
 1369300:                     r6 = {'icon': 'copy', 'text': null};
 1369301:                     r14 = r7.i18n;
 1369302:                     r10 = r14.t;
 1369303:                     r7 = 'createStory.tipTemplate';
 1369304:                     r7 = r10.bind(r14)(r7);
 1369305:                     r6[1] = r7;
 1369306:                     r8[4] = r6;
 1369307:                     r7 = r8.map;
 1369308:                     r6 = function(a0, a1) { // Environment: r9
 1369309:                         r8 = a0;
 1369310:                         r6 = _closure0_slot14;
 1369311:                         r4 = r6.jsxs;
 1369312:                         r5 = _closure0_slot3;
 1369313:                         r3 = r5.View;
 1369314:                         r2 = {'style': null, 'children': null};
 1369315:                         r1 = {'flexDirection': 'row', 'alignItems': 'center', 'paddingVertical': 5, 'flex': 1};
 1369316:                         r2[0] = r1;
 1369317:                         r9 = r6.jsx;
 1369318:                         r1 = _closure0_slot1;
 1369319:                         r7 = r1.default;
 1369320:                         r1 = {'name': null, 'size': 35, 'color': null};
 1369321:                         r11 = r8.icon;
 1369322:                         r1[0] = r11;
 1369323:                         r10 = _closure0_slot5;
 1369324:                         r11 = r10.default;
 1369325:                         r11 = r11.grey3;
 1369326:                         r1[2] = r11;
 1369327:                         r0 = undefined;
 1369328:                         r7 = r9.bind(r0)(r7, r1);
 1369329:                         r1 = new Array(2);
 1369330:                         r1[0] = r7;
 1369331:                         r7 = r6.jsx;
 1369332:                         r6 = r5.Text;
 1369333:                         r5 = {'style': null, 'children': null};
 1369334:                         r9 = {'marginTop': 5, 'fontSize': 15, 'color': null, 'fontFamily': null, 'paddingLeft': 10, 'paddingRight': 20, 'flex': 1};
 1369335:                         r11 = r10.default;
 1369336:                         r11 = r11.grey3;
 1369337:                         r9[2] = r11;
 1369338:                         r10 = r10.default;
 1369339:                         r10 = r10.regularFont;
 1369340:                         r9[3] = r10;
 1369341:                         r5[0] = r9;
 1369342:                         r8 = r8.text;
 1369343:                         r5[1] = r8;
 1369344:                         r5 = r7.bind(r0)(r6, r5);
 1369345:                         r1[1] = r5;
 1369346:                         r2[1] = r1;
 1369347:                         r1 = a1;
 1369348:                         r1 = r4.bind(r0)(r3, r2, r1);
 1369349:                         return r1;
 1369350:                     };
 1369351:                     r6 = r7.bind(r8)(r6);
 1369352:                     r3[1] = r6;
 1369353:                     r1 = undefined;
 1369354:                     r3 = r5.bind(r1)(r4, r3);
 1369355:                     return r3;
 1369356: case 445:
 1369357:                     r7 = _closure0_slot14;
 1369358:                     r5 = r7.jsxs;
 1369359:                     r8 = _closure0_slot3;
 1369360:                     r4 = r8.View;
 1369361:                     r3 = {'style': null, 'children': null};
 1369362:                     r6 = {'paddingBottom': 15, 'marginHorizontal': 20};
 1369363:                     r3[0] = r6;
 1369364:                     r18 = r7.jsx;
 1369365:                     r10 = _closure0_slot12;
 1369366:                     r14 = r10.TextInputField;
 1369367:                     r6 = {'title': null, 'placeholder': null, 'description': null, 'generatingFunc': null, 'value': null, 'onChangeText': null, 'multiline': false, 'accentColor': null};
 1369368:                     r16 = _closure0_slot6;
 1369369:                     r26 = r16.i18n;
 1369370:                     r25 = r26.t;
 1369371:                     r24 = 'createStory.titleLabel';
 1369372:                     r24 = r25.bind(r26)(r24);
 1369373:                     r6[0] = r24;
 1369374:                     r26 = r16.i18n;
 1369375:                     r25 = r26.t;
 1369376:                     r24 = 'createStory.titlePlaceholder';
 1369377:                     r24 = r25.bind(r26)(r24);
 1369378:                     r6[1] = r24;
 1369379:                     r26 = r16.i18n;
 1369380:                     r25 = r26.t;
 1369381:                     r24 = 'createStory.titleDescription';
 1369382:                     r24 = r25.bind(r26)(r24);
 1369383:                     r6[2] = r24;
 1369384:                     r24 = function() { // Original name: generatingFunc, environment: r17
 1369385:                         r2 = _closure1_slot1;
 1369386:                         r1 = _closure0_slot8;
 1369387:                         r3 = r1.StoryTitles;
 1369388:                         r6 = global;
 1369389:                         r5 = r6.Math;
 1369390:                         r4 = r5.floor;
 1369391:                         r7 = r6.Math;
 1369392:                         r6 = r7.random;
 1369393:                         r6 = r6.bind(r7)();
 1369394:                         r1 = r1.StoryTitles;
 1369395:                         r1 = r1.length;
 1369396:                         r1 = r6 * r1;
 1369397:                         r1 = r4.bind(r5)(r1);
 1369398:                         r1 = r3[r1];
 1369399:                         r0 = undefined;
 1369400:                         r1 = r2.bind(r0)(r1);
 1369401:                         return r0;
 1369402:                     };
 1369403:                     r6[3] = r24;
 1369404:                     r6[4] = r23;
 1369405:                     r6[5] = r22;
 1369406:                     r6[7] = r21;
 1369407:                     r1 = undefined;
 1369408:                     r14 = r18.bind(r1)(r14, r6);
 1369409:                     r6 = new Array(5);
 1369410:                     r6[0] = r14;
 1369411:                     r18 = r7.jsx;
 1369412:                     r14 = r10.TextInputField;
 1369413:                     r10 = {'title': null, 'placeholder': null, 'description': null, 'generatingFunc': null, 'value': null, 'onChangeText': null, 'multiline': true, 'accentColor': null};
 1369414:                     r24 = r16.i18n;
 1369415:                     r23 = r24.t;
 1369416:                     r22 = 'createStory.descriptionLabel';
 1369417:                     r22 = r23.bind(r24)(r22);
 1369418:                     r10[0] = r22;
 1369419:                     r24 = r16.i18n;
 1369420:                     r23 = r24.t;
 1369421:                     r22 = 'createStory.descriptionPlaceholder';
 1369422:                     r22 = r23.bind(r24)(r22);
 1369423:                     r10[1] = r22;
 1369424:                     r24 = r16.i18n;
 1369425:                     r23 = r24.t;
 1369426:                     r22 = 'createStory.descriptionDescription';
 1369427:                     r22 = r23.bind(r24)(r22);
 1369428:                     r10[2] = r22;
 1369429:                     r22 = function() { // Original name: generatingFunc, environment: r17
 1369430:                         r2 = _closure1_slot3;
 1369431:                         r1 = _closure0_slot8;
 1369432:                         r3 = r1.StoryDescriptions;
 1369433:                         r6 = global;
 1369434:                         r5 = r6.Math;
 1369435:                         r4 = r5.floor;
 1369436:                         r7 = r6.Math;
 1369437:                         r6 = r7.random;
 1369438:                         r6 = r6.bind(r7)();
 1369439:                         r1 = r1.StoryDescriptions;
 1369440:                         r1 = r1.length;
 1369441:                         r1 = r6 * r1;
 1369442:                         r1 = r4.bind(r5)(r1);
 1369443:                         r1 = r3[r1];
 1369444:                         r0 = undefined;
 1369445:                         r1 = r2.bind(r0)(r1);
 1369446:                         return r0;
 1369447:                     };
 1369448:                     r10[3] = r22;
 1369449:                     r10[4] = r20;
 1369450:                     r10[5] = r19;
 1369451:                     r10[7] = r21;
 1369452:                     r10 = r18.bind(r1)(r14, r10);
 1369453:                     r6[1] = r10;
 1369454:                     r19 = r7.jsx;
 1369455:                     r14 = r8.Text;
 1369456:                     r10 = {'style': null, 'children': null};
 1369457:                     r20 = {};
 1369458:                     r18 = _closure0_slot19;
 1369459:                     r27 = r18.subtitle;
 1369460:                     r28 = r20;
 1369461:                     r22 = copyDataProperties(r29, r28);
 1369462:                     r0 = 8;
 1369463:                     r20['paddingBottom'] = r0;
 1369464:                     r20['color'] = r21;
 1369465:                     r20['paddingTop'] = r0;
 1369466:                     r10[0] = r20;
 1369467:                     r22 = r16.i18n;
 1369468:                     r21 = r22.t;
 1369469:                     r20 = 'createStory.emojiLabel';
 1369470:                     r20 = r21.bind(r22)(r20);
 1369471:                     r10[1] = r20;
 1369472:                     r10 = r19.bind(r1)(r14, r10);
 1369473:                     r6[2] = r10;
 1369474:                     r14 = r7.jsx;
 1369475:                     r10 = r8.Text;
 1369476:                     r8 = {'style': null, 'children': null};
 1369477:                     r18 = r18.bodyText;
 1369478:                     r8[0] = r18;
 1369479:                     r19 = r16.i18n;
 1369480:                     r18 = r19.t;
 1369481:                     r16 = 'createStory.emojiDescription';
 1369482:                     r16 = r18.bind(r19)(r16);
 1369483:                     r8[1] = r16;
 1369484:                     r8 = r14.bind(r1)(r10, r8);
 1369485:                     r6[3] = r8;
 1369486:                     r10 = r7.jsx;
 1369487:                     r8 = _closure0_slot17;
 1369488:                     r7 = {'setEmoji': null, 'emoji': null};
 1369489:                     r7[0] = r13;
 1369490:                     r7[1] = r12;
 1369491:                     r7 = r10.bind(r1)(r8, r7);
 1369492:                     r6[4] = r7;
 1369493:                     r3[1] = r6;
 1369494:                     r3 = r5.bind(r1)(r4, r3);
 1369495:                     return r3;
 1369496: case 935:
 1369497:                     r8 = _closure0_slot14;
 1369498:                     r5 = r8.jsxs;
 1369499:                     r7 = _closure0_slot3;
 1369500:                     r4 = r7.View;
 1369501:                     r3 = {'style': null, 'children': null};
 1369502:                     r6 = {'paddingBottom': 15, 'marginHorizontal': 20};
 1369503:                     r3[0] = r6;
 1369504:                     r12 = r8.jsx;
 1369505:                     r10 = r7.Text;
 1369506:                     r6 = {'style': null, 'children': null};
 1369507:                     r13 = {};
 1369508:                     r14 = _closure0_slot19;
 1369509:                     r27 = r14.bodyText;
 1369510:                     r28 = r13;
 1369511:                     r14 = copyDataProperties(r29, r28);
 1369512:                     r0 = 15;
 1369513:                     r13['paddingBottom'] = r0;
 1369514:                     r6[0] = r13;
 1369515:                     r13 = _closure0_slot6;
 1369516:                     r18 = r13.i18n;
 1369517:                     r16 = r18.t;
 1369518:                     r14 = 'createStory.duplicateDescription';
 1369519:                     r14 = r16.bind(r18)(r14);
 1369520:                     r6[1] = r14;
 1369521:                     r1 = undefined;
 1369522:                     r10 = r12.bind(r1)(r10, r6);
 1369523:                     r6 = new Array(4);
 1369524:                     r6[0] = r10;
 1369525:                     r14 = r8.jsx;
 1369526:                     r12 = r7.TextInput;
 1369527:                     r10 = {'style': null, 'onChangeText': null, 'placeholder': null, 'value': null, 'autoCapitalize': 'characters', 'autoComplete': 'off', 'autoCorrect': false, 'maxLength': 10, 'readOnly': false};
 1369528:                     r16 = {'height': 70, 'borderColor': null, 'borderWidth': 1.5, 'borderRadius': 5, 'padding': 10, 'fontFamily': null, 'fontSize': 35, 'color': null, 'textAlign': 'center'};
~~~

### Function: NamingPatternToken
Occurrences: 1

#### Occurrence 1: line 1373433

~~~text
 1373425:                     r7 = r9.bind(r2)(r8, r7);
 1373426:                     r6[1] = r7;
 1373427:                     r3[1] = r6;
 1373428:                     r3 = r5.bind(r2)(r4, r3);
 1373429:                     return r3;
 1373430:                 }
 1373431:             };
 1373432:             var _closure0_slot23 = r5;
 1373433:             r5 = function(a0) { // Original name: NamingPatternToken, environment: r3
 1373434:                 _fun20974: for(var _fun20974_ip = 0; ; ) switch(_fun20974_ip) {
 1373435: case 0:
 1373436:                     r1 = a0;
 1373437:                     r9 = r1.tokenTitle;
 1373438:                     r1 = _closure0_slot25;
 1373439:                     if(!(typeof r1 !== 'object')) { _fun20974_ip = 32; continue _fun20974 }
 1373440: case 24:
 1373441:                     r14 = 'Trying to call a non-function';
 1373442:                     r1 = throwTypeError(r15);
 1373443: case 32:
 1373444:                     r8 = {'RECORDING_NAME': null, 'DATETIME_LOCAL_FORMATTED': null, 'DATETIME_UTC_FORMATTED': null, 'DEVICE_ID': null, 'PLATFORM': null, 'DATETIME_UTC_EPOCH': null, 'AGGREGATION_OPTION': null};
 1373445:                     r1 = _closure0_slot6;
 1373446:                     r5 = r1.i18n;
 1373447:                     r3 = r5.t;
 1373448:                     r2 = 'exportScreen.tokens.name';
 1373449:                     r2 = r3.bind(r5)(r2);
 1373450:                     r8[0] = r2;
 1373451:                     r5 = r1.i18n;
 1373452:                     r3 = r5.t;
 1373453:                     r2 = 'exportScreen.tokens.local';
 1373454:                     r2 = r3.bind(r5)(r2);
 1373455:                     r8[1] = r2;
 1373456:                     r5 = r1.i18n;
 1373457:                     r3 = r5.t;
 1373458:                     r2 = 'exportScreen.tokens.utc';
 1373459:                     r2 = r3.bind(r5)(r2);
 1373460:                     r8[2] = r2;
 1373461:                     r5 = r1.i18n;
 1373462:                     r3 = r5.t;
 1373463:                     r2 = 'exportScreen.tokens.device';
 1373464:                     r2 = r3.bind(r5)(r2);
 1373465:                     r8[3] = r2;
 1373466:                     r5 = r1.i18n;
 1373467:                     r3 = r5.t;
 1373468:                     r2 = 'exportScreen.tokens.platform';
 1373469:                     r2 = r3.bind(r5)(r2);
 1373470:                     r8[4] = r2;
 1373471:                     r5 = r1.i18n;
 1373472:                     r3 = r5.t;
 1373473:                     r2 = 'exportScreen.tokens.epoch';
 1373474:                     r2 = r3.bind(r5)(r2);
 1373475:                     r8[5] = r2;
 1373476:                     r3 = r1.i18n;
 1373477:                     r2 = r3.t;
 1373478:                     r1 = 'exportScreen.tokens.aggregators';
 1373479:                     r1 = r2.bind(r3)(r1);
 1373480:                     r8[6] = r1;
 1373481:                     r6 = _closure0_slot15;
 1373482:                     r3 = r6.jsxs;
 1373483:                     r5 = _closure0_slot4;
 1373484:                     r2 = r5.View;
 1373485:                     r1 = {'style': null, 'children': null};
 1373486:                     r7 = {'flexDirection': 'row', 'alignItems': 'center', 'backgroundColor': null, 'borderRadius': 100, 'paddingVertical': 5, 'paddingHorizontal': 7, 'marginVertical': 5};
 1373487:                     r11 = _closure0_slot5;
 1373488:                     r10 = r11.default;
 1373489:                     r10 = r10.lightgrey5;
 1373490:                     r7[2] = r10;
 1373491:                     r1[0] = r7;
 1373492:                     r10 = r6.jsx;
 1373493:                     r7 = _closure0_slot0;
 1373494:                     r7 = r7.default;
 1373495:                     r4 = _closure0_slot26;
 1373496:                     r12 = r4[r9];
 1373497:                     if(r12) { _fun20974_ip = 289; continue _fun20974 }
 1373498: case 285:
 1373499:                     r12 = 'file';
 1373500: case 289:
 1373501:                     r4 = {'name': null, 'size': 16, 'color': null, 'style': null};
 1373502:                     r4[0] = r12;
 1373503:                     r12 = r11.default;
 1373504:                     r12 = r12.grey3;
 1373505:                     r4[2] = r12;
 1373506:                     r12 = {'marginRight': 5};
 1373507:                     r4[3] = r12;
 1373508:                     r0 = undefined;
 1373509:                     r7 = r10.bind(r0)(r7, r4);
 1373510:                     r4 = new Array(2);
 1373511:                     r4[0] = r7;
 1373512:                     r7 = r6.jsx;
 1373513:                     r6 = r5.Text;
 1373514:                     r5 = {'style': null, 'children': null};
 1373515:                     r10 = {'fontSize': 15, 'color': null, 'fontFamily': null};
 1373516:                     r12 = r11.default;
 1373517:                     r12 = r12.grey3;
 1373518:                     r10[1] = r12;
 1373519:                     r11 = r11.default;
 1373520:                     r11 = r11.boldFont;
 1373521:                     r10[2] = r11;
 1373522:                     r5[0] = r10;
 1373523:                     r8 = r8[r9];
 1373524:                     r5[1] = r8;
 1373525:                     r5 = r7.bind(r0)(r6, r5);
 1373526:                     r4[1] = r5;
 1373527:                     r1[1] = r4;
 1373528:                     r1 = r3.bind(r0)(r2, r1);
 1373529:                     return r1;
 1373530:                 }
 1373531:             };
 1373532:             var _closure0_slot27 = r5;
 1373533:             r9 = global;
 1373534:             r8 = r9.Object;
 1373535:             r7 = r8.defineProperty;
 1373536:             r6 = '__esModule';
 1373537:             r5 = {'value': true};
 1373538:             r5 = r7.bind(r8)(r10, r6, r5);
 1373539:             r8 = r9.Object;
 1373540:             r7 = r8.defineProperty;
 1373541:             r6 = {'enumerable': true, 'get': null};
 1373542:             r5 = function() { // Original name: get, environment: r3
 1373543:                 r0 = _closure0_slot22;
 1373544:                 return r0;
 1373545:             };
 1373546:             r6[1] = r5;
 1373547:             r5 = 'default';
 1373548:             r5 = r7.bind(r8)(r10, r5, r6);
 1373549:             r5 = r2[r0];
 1373550:             r1 = undefined;
 1373551:             r7 = r4.bind(r1)(r5);
 1373552:             if(!r7) { _fun2926_ip = 158; continue _fun2926 }
 1373553: case 147:
 1373554:             r6 = r7.__esModule;
 1373555:             r5 = r7;
 1373556:             if(r6) { _fun2926_ip = 171; continue _fun2926 }
 1373557: case 158:
 1373558:             r6 = {'default': null};
 1373559:             r6[0] = r7;
 1373560:             r5 = r6;
 1373561: case 171:
 1373562:             var _closure0_slot0 = r5;
 1373563:             r5 = r2[r1];
 1373564:             r7 = r4.bind(r1)(r5);
 1373565:             if(!r7) { _fun2926_ip = 198; continue _fun2926 }
 1373566: case 187:
 1373567:             r6 = r7.__esModule;
 1373568:             r5 = r7;
 1373569:             if(r6) { _fun2926_ip = 211; continue _fun2926 }
 1373570: case 198:
 1373571:             r6 = {'default': null};
 1373572:             r6[0] = r7;
 1373573:             r5 = r6;
 1373574: case 211:
 1373575:             var _closure0_slot1 = r5;
 1373576:             r5 = r2[r2];
 1373577:             r7 = r4.bind(r1)(r5);
 1373578:             var _closure0_slot0 = r7;
 1373579:             var _closure0_slot1 = r1;
 1373580:             if(!r7) { _fun2926_ip = 249; continue _fun2926 }
 1373581: case 238:
 1373582:             r6 = r7.__esModule;
 1373583:             r5 = r7;
~~~

### Function: getSubscription
Occurrences: 1

#### Occurrence 1: line 573178

~~~text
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
  573232:                     r5 = r4.bind(r5)(r1);
  573233:                     r8 = r10.i18n;
  573234:                     r4 = r8.t;
  573235:                     r1 = 'stateAlerts.feedbackMessage';
  573236:                     r4 = r4.bind(r8)(r1);
  573237:                     r8 = {'text': null, 'style': 'cancel'};
  573238:                     r12 = r10.i18n;
  573239:                     r11 = r12.t;
  573240:                     r1 = 'stateAlerts.noThanks';
  573241:                     r1 = r11.bind(r12)(r1);
  573242:                     r8[0] = r1;
  573243:                     r1 = new Array(2);
  573244:                     r1[0] = r8;
  573245:                     r8 = {'text': null, 'onPress': null};
  573246:                     r12 = r10.i18n;
  573247:                     r11 = r12.t;
  573248:                     r10 = 'stateAlerts.provideFeedback';
  573249:                     r10 = r11.bind(r12)(r10);
  573250:                     r8[0] = r10;
  573251:                     r9 = function() { // Original name: onPress, environment: r9
  573252:                         r3 = _closure0_slot3;
  573253:                         r2 = r3.openBrowserAsync;
  573254:                         r1 = 'https://www.tszheichoi.com/sensor-logger-unsubscribe-feedback';
  573255:                         r1 = r2.bind(r3)(r1);
  573256:                         r0 = undefined;
  573257:                         return r0;
  573258:                     };
  573259:                     r8[1] = r9;
  573260:                     r1[1] = r8;
  573261:                     r1 = r6.bind(r7)(r5, r4, r1);
  573262: case 173:
  573263:                     r1 = {};
~~~

### Function: isPaidSubscriber
Occurrences: 1

#### Occurrence 1: line 573193

~~~text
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
  573232:                     r5 = r4.bind(r5)(r1);
  573233:                     r8 = r10.i18n;
  573234:                     r4 = r8.t;
  573235:                     r1 = 'stateAlerts.feedbackMessage';
  573236:                     r4 = r4.bind(r8)(r1);
  573237:                     r8 = {'text': null, 'style': 'cancel'};
  573238:                     r12 = r10.i18n;
  573239:                     r11 = r12.t;
  573240:                     r1 = 'stateAlerts.noThanks';
  573241:                     r1 = r11.bind(r12)(r1);
  573242:                     r8[0] = r1;
  573243:                     r1 = new Array(2);
  573244:                     r1[0] = r8;
  573245:                     r8 = {'text': null, 'onPress': null};
  573246:                     r12 = r10.i18n;
  573247:                     r11 = r12.t;
  573248:                     r10 = 'stateAlerts.provideFeedback';
  573249:                     r10 = r11.bind(r12)(r10);
  573250:                     r8[0] = r10;
  573251:                     r9 = function() { // Original name: onPress, environment: r9
  573252:                         r3 = _closure0_slot3;
  573253:                         r2 = r3.openBrowserAsync;
  573254:                         r1 = 'https://www.tszheichoi.com/sensor-logger-unsubscribe-feedback';
  573255:                         r1 = r2.bind(r3)(r1);
  573256:                         r0 = undefined;
  573257:                         return r0;
  573258:                     };
  573259:                     r8[1] = r9;
  573260:                     r1[1] = r8;
  573261:                     r1 = r6.bind(r7)(r5, r4, r1);
  573262: case 173:
  573263:                     r1 = {};
  573264:                     r15 = r1;
  573265:                     r14 = r3;
  573266:                     r3 = copyDataProperties(r16, r15);
  573267:                     r1['subscription'] = r2;
  573268:                     return r1;
  573269:                 }
  573270:             };
  573271:             r6['setSubscription'] = r8;
  573272:             r8 = function(a0) { // Original name: getPrevConfig
  573273:                 _fun13805: for(var _fun13805_ip = 0; ; ) switch(_fun13805_ip) {
  573274: case 0:
  573275:                     r2 = a0;
  573276:                     r0 = null;
  573277:                     r0 = r2 == r0;
  573278:                     r1 = undefined;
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
  573232:                     r5 = r4.bind(r5)(r1);
  573233:                     r8 = r10.i18n;
  573234:                     r4 = r8.t;
  573235:                     r1 = 'stateAlerts.feedbackMessage';
  573236:                     r4 = r4.bind(r8)(r1);
  573237:                     r8 = {'text': null, 'style': 'cancel'};
  573238:                     r12 = r10.i18n;
  573239:                     r11 = r12.t;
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
 1448497: case 66:
 1448498:                                                     if(!(r3 !== r5)) { _fun39812_ip = 112; continue _fun39812 }
 1448499: case 70:
 1448500:                                                     if(!(r3 !== r4)) { _fun39812_ip = 93; continue _fun39812 }
 1448501: case 74:
 1448502:                                                     r2 = r6;
 1448503:                                                     _closure3_slot3 = r6;
 1448504: case 81: // try_end0
 1448505:                                                     r7 = {'value': undefined, 'done': true};
 1448506:                                                     return r7;
 1448507: case 93: // try_start_1
 1448508:                                                     r2 = r6;
 1448509:                                                     _closure3_slot3 = r6;
 1448510: case 100: // try_end1
 1448511:                                                     r7 = {'value': null, 'done': true};
 1448512:                                                     r7[0] = r0;
 1448513:                                                     return r7;
 1448514: case 112: // try_start_2
 1448515:                                                     r2 = r6;
 1448516:                                                     _closure3_slot3 = r6;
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

### Anchor: recordings.noMatchingTags
Occurrences: 1

First source locations: 1155918

#### Match 1: line 1155918 (near RecordingsScreen (line 1155426))

~~~text
 1155912:                     r24 = r26.t;
 1155913:                     r10 = 'recordings.noRecordings';
 1155914:                     r10 = r24.bind(r26)(r10);
 1155915:                     r4[1] = r10;
 1155916:                     r26 = r25.i18n;
 1155917:                     r24 = r26.t;
 1155918:                     r10 = 'recordings.noMatchingTags';
 1155919:                     r10 = r24.bind(r26)(r10);
 1155920:                     r4[2] = r10;
 1155921:                     r4[3] = r7;
 1155922:                     r10 = r6.bind(r2)(r5, r4);
 1155923:                     r4 = r30.length;
 1155924:                     if(!(r4 !== r0)) { _fun18565_ip = 1443; continue _fun18565 }
 1155925: case 738:
 1155926:                     r6 = r9.jsxs;
 1155927:                     r5 = _closure0_slot23;
 1155928:                     r4 = {'accentColor': null, 'selectionEnabled': null, 'setSelectionEnabled': null, 'selectedIndexes': null, 'setSelectedIndexes': null, 'items': null, 'onItemPress': null, 'navigation': null, 'bottomActions': null, 'children': null};
 1155929:                     r4[0] = r7;
 1155930:                     r4[1] = r12;
 1155931:                     r4[2] = r22;
 1155932:                     r4[3] = r27;
 1155933:                     r4[4] = r13;
 1155934:                     r22 = r30.map;
 1155935:                     r13 = function(a0) { // Environment: r21
 1155936:                         r2 = _closure0_slot20;
 1155937:                         r3 = r2.jsx;
 1155938:                         r2 = _closure0_slot25;
 1155939:                         r1 = {'accentColor': null};
 1155940:                         r4 = _closure1_slot10;
 1155941:                         r1[0] = r4;
 1155942:                         r5 = a0;
 1155943:                         r6 = r1;
 1155944:                         r4 = copyDataProperties(r7, r6);
~~~

### Anchor: recordings.showingCount
Occurrences: 1

First source locations: 1156240

#### Match 1: line 1156240 (near onPress (line 1156163))

~~~text
 1156234:                     r0 = 1;
 1156235:                     if(!(r30 !== r0)) { _fun18565_ip = 1193; continue _fun18565 }
 1156236: case 1189:
 1156237:                     r23 = 's';
 1156238: case 1193:
 1156239:                     r24[2] = r23;
 1156240:                     r23 = 'recordings.showingCount';
 1156241:                     r23 = r28.bind(r29)(r23, r24);
 1156242:                     r13[1] = r23;
 1156243:                     r21 = r22.bind(r2)(r21, r13);
 1156244:                     r13 = new Array(2);
 1156245:                     r13[0] = r21;
 1156246:                     r21 = !r12;
 1156247:                     if(r12) { _fun18565_ip = 1429; continue _fun18565 }
 1156248: case 1234:
 1156249:                     r24 = r9.jsx;
 1156250:                     r22 = _closure0_slot10;
 1156251:                     r23 = r22.Button;
 1156252:                     r22 = {'icon': null, 'buttonStyle': null, 'containerStyle': null, 'onPress': null, 'title': null, 'titleStyle': null};
 1156253:                     r29 = r9.jsx;
 1156254:                     r28 = r27.View;
 1156255:                     r27 = {'style': null, 'children': null};
 1156256:                     r30 = {'paddingHorizontal': 8};
 1156257:                     r27[0] = r30;
 1156258:                     r32 = r9.jsx;
 1156259:                     r30 = _closure0_slot3;
 1156260:                     r31 = r30.default;
 1156261:                     r30 = {'name': 'broom', 'size': 12, 'color': 'white', 'iconStyle': 'solid'};
 1156262:                     r30 = r32.bind(r2)(r31, r30);
 1156263:                     r27[1] = r30;
 1156264:                     r27 = r29.bind(r2)(r28, r27);
 1156265:                     r22[0] = r27;
 1156266:                     r27 = {'backgroundColor': null};
~~~

### Anchor: recordings.sortOptions.longestDuration
Occurrences: 2

First source locations: 1157847, 1157947

#### Match 1: line 1157847 (near onPress (line 1157825))

~~~text
 1157841:                         r9 = r10.t;
 1157842:                         r8 = 'recordings.sortOptions.oldest';
 1157843:                         r8 = r9.bind(r10)(r8);
 1157844:                         r6[1] = r8;
 1157845:                         r10 = r7.i18n;
 1157846:                         r9 = r10.t;
 1157847:                         r8 = 'recordings.sortOptions.longestDuration';
 1157848:                         r8 = r9.bind(r10)(r8);
 1157849:                         r6[2] = r8;
 1157850:                         r10 = r7.i18n;
 1157851:                         r9 = r10.t;
 1157852:                         r8 = 'recordings.sortOptions.shortestDuration';
 1157853:                         r8 = r9.bind(r10)(r8);
 1157854:                         r6[3] = r8;
 1157855:                         r10 = r7.i18n;
 1157856:                         r9 = r10.t;
 1157857:                         r8 = 'recordings.sortOptions.nameAZ';
 1157858:                         r8 = r9.bind(r10)(r8);
 1157859:                         r6[4] = r8;
 1157860:                         r10 = r7.i18n;
 1157861:                         r9 = r10.t;
 1157862:                         r8 = 'recordings.sortOptions.nameZA';
 1157863:                         r8 = r9.bind(r10)(r8);
 1157864:                         r6[5] = r8;
 1157865:                         r9 = r7.i18n;
 1157866:                         r8 = r9.t;
 1157867:                         r7 = 'common.cancel';
 1157868:                         r7 = r8.bind(r9)(r7);
 1157869:                         r6[6] = r7;
 1157870:                         r2[0] = r6;
 1157871:                         r2[2] = r5;
 1157872:                         r0 = undefined;
 1157873:                         r1 = function(a0) { // Environment: r1
 1157874:                             _fun28683: for(var _fun28683_ip = 0; ; ) switch(_fun28683_ip) {
 1157875: case 0:
 1157876:                                 r3 = a0;
 1157877:                                 r0 = 6;
 1157878:                                 if(!(r3 !== r0)) { _fun28683_ip = 26; continue _fun28683 }
 1157879: case 10:
 1157880:                                 r2 = _closure2_slot0;
 1157881:                                 r1 = undefined;
 1157882:                                 r2 = r2.bind(r1)(r3);
 1157883:                                 return r1;
 1157884: case 26:
 1157885:                                 r1 = undefined;
 1157886:                                 return r1;
 1157887:                             }
 1157888:                         };
 1157889:                         r1 = r3.bind(r0)(r4, r2, r1);
 1157890:                         return r0;
 1157891:                     };
 1157892:                     r11[0] = r15;
 1157893:                     r25 = r17.jsxs;
 1157894:                     r24 = r10.View;
 1157895:                     r23 = {'style': null, 'children': null};
 1157896:                     r15 = {'flexDirection': 'row', 'alignItems': 'center', 'paddingVertical': 12, 'paddingHorizontal': 12};
 1157897:                     r23[0] = r15;
 1157898:                     r26 = r17.jsx;
 1157899:                     r15 = _closure0_slot3;
 1157900:                     r21 = r15.default;
 1157901:                     r15 = r22;
 1157902:                     if(!(r32 === r1)) { _fun18573_ip = 867; continue _fun18573 }
 1157903: case 857:
 1157904:                     r27 = r20.default;
 1157905:                     r15 = r27.grey3;
 1157906: case 867:
 1157907:                     r27 = {'color': null, 'marginRight': null};
 1157908:                     r27[0] = r15;
 1157909:                     r0 = 0;
 1157910:                     if(!r3) { _fun18573_ip = 885; continue _fun18573 }
 1157911: case 882:
 1157912:                     r0 = 7;
 1157913: case 885:
 1157914:                     r15 = {'name': 'sort', 'size': 20, 'style': null, 'iconStyle': 'solid'};
 1157915:                     r27[1] = r0;
 1157916:                     r15[2] = r27;
 1157917:                     r15 = r26.bind(r4)(r21, r15);
 1157918:                     r26 = new Array(2);
 1157919:                     r26[0] = r15;
 1157920:                     r15 = _closure0_slot13;
 1157921:                     r28 = r15.renderIf;
 1157922:                     r30 = r17.jsx;
 1157923:                     r29 = r10.Text;
 1157924:                     r27 = {'style': null, 'children': null};
 1157925:                     r21 = {'fontSize': 16, 'color': null, 'fontFamily': null};
 1157926:                     r31 = r20.default;
 1157927:                     r31 = r31.grey3;
~~~

#### Match 2: line 1157947 (near onPress (line 1157825))

~~~text
 1157941:                     r34 = r35.t;
 1157942:                     r33 = 'recordings.sortOptions.oldest';
 1157943:                     r33 = r34.bind(r35)(r33);
 1157944:                     r31[1] = r33;
 1157945:                     r35 = r21.i18n;
 1157946:                     r34 = r35.t;
 1157947:                     r33 = 'recordings.sortOptions.longestDuration';
 1157948:                     r33 = r34.bind(r35)(r33);
 1157949:                     r31[2] = r33;
 1157950:                     r35 = r21.i18n;
 1157951:                     r34 = r35.t;
 1157952:                     r33 = 'recordings.sortOptions.shortestDuration';
 1157953:                     r33 = r34.bind(r35)(r33);
 1157954:                     r31[3] = r33;
 1157955:                     r35 = r21.i18n;
 1157956:                     r34 = r35.t;
 1157957:                     r33 = 'recordings.sortOptions.nameAZ';
 1157958:                     r33 = r34.bind(r35)(r33);
 1157959:                     r31[4] = r33;
 1157960:                     r35 = r21.i18n;
 1157961:                     r34 = r35.t;
 1157962:                     r33 = 'recordings.sortOptions.nameZA';
 1157963:                     r33 = r34.bind(r35)(r33);
 1157964:                     r31[5] = r33;
 1157965:                     r35 = r21.i18n;
 1157966:                     r34 = r35.t;
 1157967:                     r33 = 'common.cancel';
 1157968:                     r33 = r34.bind(r35)(r33);
 1157969:                     r31[6] = r33;
 1157970:                     r31 = r31[r32];
 1157971:                     r27[1] = r31;
 1157972:                     r27 = r30.bind(r4)(r29, r27);
 1157973:                     r27 = r28.bind(r4)(r3, r27);
 1157974:                     r26[1] = r27;
 1157975:                     r23[1] = r26;
 1157976:                     r23 = r25.bind(r4)(r24, r23);
 1157977:                     r11[1] = r23;
 1157978:                     r11 = r18.bind(r4)(r12, r11);
 1157979:                     r9[2] = r11;
 1157980:                     r12 = r17.jsxs;
 1157981:                     r11 = r10.ScrollView;
 1157982:                     r10 = {'horizontal': true, 'showsHorizontalScrollIndicator': false, 'contentContainerStyle': null, 'style': null, 'children': null};
 1157983:                     r18 = {'alignContent': 'center', 'alignItems': 'center'};
 1157984:                     r10[2] = r18;
 1157985:                     r18 = {'flex': 1};
 1157986:                     r10[3] = r18;
 1157987:                     r15 = r15.renderIf;
 1157988:                     r18 = r16.length;
 1157989:                     r3 = r18 > r1;
 1157990:                     r18 = r17.jsx;
 1157991:                     r17 = _closure0_slot27;
 1157992:                     r13 = {'text': null, 'fontSize': 17, 'marginBottom': 0, 'backgroundColor': null, 'borderWidth': null, 'textColor': null, 'onPress': null};
 1157993:                     r24 = r21.i18n;
 1157994:                     r23 = r24.t;
 1157995:                     r21 = 'recordings.showAll';
 1157996:                     r21 = r23.bind(r24)(r21);
 1157997:                     r13[0] = r21;
 1157998:                     r23 = r19.length;
 1157999:                     r21 = undefined;
 1158000:                     if(!(r23 === r1)) { _fun18573_ip = 1310; continue _fun18573 }
 1158001: case 1307:
 1158002:                     r21 = r22;
 1158003: case 1310:
 1158004:                     r13[3] = r21;
 1158005:                     r21 = r19.length;
 1158006:                     r0 = 1;
 1158007:                     if(!(r21 === r1)) { _fun18573_ip = 1328; continue _fun18573 }
 1158008: case 1326:
 1158009:                     r0 = 0;
 1158010: case 1328:
 1158011:                     r13[4] = r0;
 1158012:                     r19 = r19.length;
 1158013:                     if(!(r19 !== r1)) { _fun18573_ip = 1354; continue _fun18573 }
 1158014: case 1341:
 1158015:                     r19 = r20.default;
 1158016:                     r19 = r19.grey4;
 1158017:                     _fun18573_ip = 1364; continue _fun18573;
 1158018: case 1354:
 1158019:                     r20 = r20.default;
 1158020:                     r19 = r20.white;
 1158021: case 1364:
 1158022:                     r13[5] = r19;
 1158023:                     r19 = function() { // Original name: onPress, environment: r14
 1158024:                         r2 = _closure1_slot3;
 1158025:                         r0 = undefined;
 1158026:                         r1 = new Array(0);
 1158027:                         r1 = r2.bind(r0)(r1);
~~~

### Anchor: recordings.sortOptions.shortestDuration
Occurrences: 2

First source locations: 1157852, 1157952

#### Match 1: line 1157852 (near onPress (line 1157825))

~~~text
 1157846:                         r9 = r10.t;
 1157847:                         r8 = 'recordings.sortOptions.longestDuration';
 1157848:                         r8 = r9.bind(r10)(r8);
 1157849:                         r6[2] = r8;
 1157850:                         r10 = r7.i18n;
 1157851:                         r9 = r10.t;
 1157852:                         r8 = 'recordings.sortOptions.shortestDuration';
 1157853:                         r8 = r9.bind(r10)(r8);
 1157854:                         r6[3] = r8;
 1157855:                         r10 = r7.i18n;
 1157856:                         r9 = r10.t;
 1157857:                         r8 = 'recordings.sortOptions.nameAZ';
 1157858:                         r8 = r9.bind(r10)(r8);
 1157859:                         r6[4] = r8;
 1157860:                         r10 = r7.i18n;
 1157861:                         r9 = r10.t;
 1157862:                         r8 = 'recordings.sortOptions.nameZA';
 1157863:                         r8 = r9.bind(r10)(r8);
 1157864:                         r6[5] = r8;
 1157865:                         r9 = r7.i18n;
 1157866:                         r8 = r9.t;
 1157867:                         r7 = 'common.cancel';
 1157868:                         r7 = r8.bind(r9)(r7);
 1157869:                         r6[6] = r7;
 1157870:                         r2[0] = r6;
 1157871:                         r2[2] = r5;
 1157872:                         r0 = undefined;
 1157873:                         r1 = function(a0) { // Environment: r1
 1157874:                             _fun28683: for(var _fun28683_ip = 0; ; ) switch(_fun28683_ip) {
 1157875: case 0:
 1157876:                                 r3 = a0;
 1157877:                                 r0 = 6;
 1157878:                                 if(!(r3 !== r0)) { _fun28683_ip = 26; continue _fun28683 }
 1157879: case 10:
 1157880:                                 r2 = _closure2_slot0;
 1157881:                                 r1 = undefined;
 1157882:                                 r2 = r2.bind(r1)(r3);
 1157883:                                 return r1;
 1157884: case 26:
 1157885:                                 r1 = undefined;
 1157886:                                 return r1;
 1157887:                             }
 1157888:                         };
 1157889:                         r1 = r3.bind(r0)(r4, r2, r1);
 1157890:                         return r0;
 1157891:                     };
 1157892:                     r11[0] = r15;
 1157893:                     r25 = r17.jsxs;
 1157894:                     r24 = r10.View;
 1157895:                     r23 = {'style': null, 'children': null};
 1157896:                     r15 = {'flexDirection': 'row', 'alignItems': 'center', 'paddingVertical': 12, 'paddingHorizontal': 12};
 1157897:                     r23[0] = r15;
 1157898:                     r26 = r17.jsx;
 1157899:                     r15 = _closure0_slot3;
 1157900:                     r21 = r15.default;
 1157901:                     r15 = r22;
 1157902:                     if(!(r32 === r1)) { _fun18573_ip = 867; continue _fun18573 }
 1157903: case 857:
 1157904:                     r27 = r20.default;
 1157905:                     r15 = r27.grey3;
 1157906: case 867:
 1157907:                     r27 = {'color': null, 'marginRight': null};
 1157908:                     r27[0] = r15;
 1157909:                     r0 = 0;
 1157910:                     if(!r3) { _fun18573_ip = 885; continue _fun18573 }
 1157911: case 882:
 1157912:                     r0 = 7;
 1157913: case 885:
 1157914:                     r15 = {'name': 'sort', 'size': 20, 'style': null, 'iconStyle': 'solid'};
 1157915:                     r27[1] = r0;
 1157916:                     r15[2] = r27;
 1157917:                     r15 = r26.bind(r4)(r21, r15);
 1157918:                     r26 = new Array(2);
 1157919:                     r26[0] = r15;
 1157920:                     r15 = _closure0_slot13;
 1157921:                     r28 = r15.renderIf;
 1157922:                     r30 = r17.jsx;
 1157923:                     r29 = r10.Text;
 1157924:                     r27 = {'style': null, 'children': null};
 1157925:                     r21 = {'fontSize': 16, 'color': null, 'fontFamily': null};
 1157926:                     r31 = r20.default;
 1157927:                     r31 = r31.grey3;
 1157928:                     r21[1] = r31;
 1157929:                     r31 = r20.default;
 1157930:                     r31 = r31.regularFont;
 1157931:                     r21[2] = r31;
 1157932:                     r27[0] = r21;
~~~

#### Match 2: line 1157952 (near onPress (line 1157825))

~~~text
 1157946:                     r34 = r35.t;
 1157947:                     r33 = 'recordings.sortOptions.longestDuration';
 1157948:                     r33 = r34.bind(r35)(r33);
 1157949:                     r31[2] = r33;
 1157950:                     r35 = r21.i18n;
 1157951:                     r34 = r35.t;
 1157952:                     r33 = 'recordings.sortOptions.shortestDuration';
 1157953:                     r33 = r34.bind(r35)(r33);
 1157954:                     r31[3] = r33;
 1157955:                     r35 = r21.i18n;
 1157956:                     r34 = r35.t;
 1157957:                     r33 = 'recordings.sortOptions.nameAZ';
 1157958:                     r33 = r34.bind(r35)(r33);
 1157959:                     r31[4] = r33;
 1157960:                     r35 = r21.i18n;
 1157961:                     r34 = r35.t;
 1157962:                     r33 = 'recordings.sortOptions.nameZA';
 1157963:                     r33 = r34.bind(r35)(r33);
 1157964:                     r31[5] = r33;
 1157965:                     r35 = r21.i18n;
 1157966:                     r34 = r35.t;
 1157967:                     r33 = 'common.cancel';
 1157968:                     r33 = r34.bind(r35)(r33);
 1157969:                     r31[6] = r33;
 1157970:                     r31 = r31[r32];
 1157971:                     r27[1] = r31;
 1157972:                     r27 = r30.bind(r4)(r29, r27);
 1157973:                     r27 = r28.bind(r4)(r3, r27);
 1157974:                     r26[1] = r27;
 1157975:                     r23[1] = r26;
 1157976:                     r23 = r25.bind(r4)(r24, r23);
 1157977:                     r11[1] = r23;
 1157978:                     r11 = r18.bind(r4)(r12, r11);
 1157979:                     r9[2] = r11;
 1157980:                     r12 = r17.jsxs;
 1157981:                     r11 = r10.ScrollView;
 1157982:                     r10 = {'horizontal': true, 'showsHorizontalScrollIndicator': false, 'contentContainerStyle': null, 'style': null, 'children': null};
 1157983:                     r18 = {'alignContent': 'center', 'alignItems': 'center'};
 1157984:                     r10[2] = r18;
 1157985:                     r18 = {'flex': 1};
 1157986:                     r10[3] = r18;
 1157987:                     r15 = r15.renderIf;
 1157988:                     r18 = r16.length;
 1157989:                     r3 = r18 > r1;
 1157990:                     r18 = r17.jsx;
 1157991:                     r17 = _closure0_slot27;
 1157992:                     r13 = {'text': null, 'fontSize': 17, 'marginBottom': 0, 'backgroundColor': null, 'borderWidth': null, 'textColor': null, 'onPress': null};
 1157993:                     r24 = r21.i18n;
 1157994:                     r23 = r24.t;
 1157995:                     r21 = 'recordings.showAll';
 1157996:                     r21 = r23.bind(r24)(r21);
 1157997:                     r13[0] = r21;
 1157998:                     r23 = r19.length;
 1157999:                     r21 = undefined;
 1158000:                     if(!(r23 === r1)) { _fun18573_ip = 1310; continue _fun18573 }
 1158001: case 1307:
 1158002:                     r21 = r22;
 1158003: case 1310:
 1158004:                     r13[3] = r21;
 1158005:                     r21 = r19.length;
 1158006:                     r0 = 1;
 1158007:                     if(!(r21 === r1)) { _fun18573_ip = 1328; continue _fun18573 }
 1158008: case 1326:
 1158009:                     r0 = 0;
 1158010: case 1328:
 1158011:                     r13[4] = r0;
 1158012:                     r19 = r19.length;
 1158013:                     if(!(r19 !== r1)) { _fun18573_ip = 1354; continue _fun18573 }
 1158014: case 1341:
 1158015:                     r19 = r20.default;
 1158016:                     r19 = r19.grey4;
 1158017:                     _fun18573_ip = 1364; continue _fun18573;
 1158018: case 1354:
 1158019:                     r20 = r20.default;
 1158020:                     r19 = r20.white;
 1158021: case 1364:
 1158022:                     r13[5] = r19;
 1158023:                     r19 = function() { // Original name: onPress, environment: r14
 1158024:                         r2 = _closure1_slot3;
 1158025:                         r0 = undefined;
 1158026:                         r1 = new Array(0);
 1158027:                         r1 = r2.bind(r0)(r1);
 1158028:                         return r0;
 1158029:                     };
 1158030:                     r13[6] = r19;
 1158031:                     r13 = r18.bind(r4)(r17, r13);
 1158032:                     r15 = r15.bind(r4)(r3, r13);
~~~

### Anchor: recordings.showAll
Occurrences: 1

First source locations: 1157995

#### Match 1: line 1157995 (near onPress (line 1157825))

~~~text
 1157989:                     r3 = r18 > r1;
 1157990:                     r18 = r17.jsx;
 1157991:                     r17 = _closure0_slot27;
 1157992:                     r13 = {'text': null, 'fontSize': 17, 'marginBottom': 0, 'backgroundColor': null, 'borderWidth': null, 'textColor': null, 'onPress': null};
 1157993:                     r24 = r21.i18n;
 1157994:                     r23 = r24.t;
 1157995:                     r21 = 'recordings.showAll';
 1157996:                     r21 = r23.bind(r24)(r21);
 1157997:                     r13[0] = r21;
 1157998:                     r23 = r19.length;
 1157999:                     r21 = undefined;
 1158000:                     if(!(r23 === r1)) { _fun18573_ip = 1310; continue _fun18573 }
 1158001: case 1307:
 1158002:                     r21 = r22;
 1158003: case 1310:
 1158004:                     r13[3] = r21;
 1158005:                     r21 = r19.length;
 1158006:                     r0 = 1;
 1158007:                     if(!(r21 === r1)) { _fun18573_ip = 1328; continue _fun18573 }
 1158008: case 1326:
 1158009:                     r0 = 0;
 1158010: case 1328:
 1158011:                     r13[4] = r0;
 1158012:                     r19 = r19.length;
 1158013:                     if(!(r19 !== r1)) { _fun18573_ip = 1354; continue _fun18573 }
 1158014: case 1341:
 1158015:                     r19 = r20.default;
 1158016:                     r19 = r19.grey4;
 1158017:                     _fun18573_ip = 1364; continue _fun18573;
 1158018: case 1354:
 1158019:                     r20 = r20.default;
 1158020:                     r19 = r20.white;
 1158021: case 1364:
~~~

### Anchor: tagsScreen.enterNewTag
Occurrences: 1

First source locations: 1159118

#### Match 1: line 1159118 (near TagsScreen (line 1158811))

~~~text
 1159112:                     r32 = r23;
 1159113:                     r26 = copyDataProperties(r33, r32);
 1159114:                     r23['marginHorizontal'] = r0;
 1159115:                     r19[0] = r23;
 1159116:                     r27 = r25.i18n;
 1159117:                     r26 = r27.t;
 1159118:                     r23 = 'tagsScreen.enterNewTag';
 1159119:                     r23 = r26.bind(r27)(r23);
 1159120:                     r19[1] = r23;
 1159121:                     r23 = _closure1_slot8;
 1159122:                     r19[2] = r23;
 1159123:                     r19[3] = r22;
 1159124:                     r19 = r21.bind(r2)(r20, r19);
 1159125:                     r10[1] = r19;
 1159126:                     r20 = r12.jsx;
 1159127:                     r19 = r13.View;
 1159128:                     r13 = {'style': null, 'children': null};
 1159129:                     r21 = {'flexDirection': 'row', 'justifyContent': 'center'};
 1159130:                     r13[0] = r21;
 1159131:                     r23 = r12.jsx;
 1159132:                     r21 = _closure0_slot8;
 1159133:                     r22 = r21.PillButton;
 1159134:                     r21 = {'icon': 'plus', 'text': null, 'backgroundColor': null, 'onPress': null};
 1159135:                     r27 = r25.i18n;
 1159136:                     r26 = r27.t;
 1159137:                     r25 = 'tagsScreen.addTag';
 1159138:                     r25 = r26.bind(r27)(r25);
 1159139:                     r21[1] = r25;
 1159140:                     r24 = r24.default;
 1159141:                     r24 = r24.grey5;
 1159142:                     r21[2] = r24;
 1159143:                     r24 = function() { // Original name: onPress, environment: r14
 1159144:                         _fun28689: for(var _fun28689_ip = 0; ; ) switch(_fun28689_ip) {
 1159145: case 0:
 1159146:                             r4 = _closure1_slot8;
 1159147:                             r2 = r4.trim;
 1159148:                             r2 = r2.bind(r4)();
 1159149:                             _closure1_slot8 = r2;
 1159150:                             r2 = r2.length;
 1159151:                             r0 = 0;
 1159152:                             if(!(r2 !== r0)) { _fun28689_ip = 239; continue _fun28689 }
 1159153: case 34:
 1159154:                             r2 = _closure1_slot8;
 1159155:                             r6 = r2.length;
 1159156:                             r4 = _closure0_slot8;
 1159157:                             r5 = r4.MAX_TAG_LENGTH;
 1159158:                             if(!(!(r6 > r5))) { _fun28689_ip = 173; continue _fun28689 }
 1159159: case 60:
 1159160:                             r5 = r4.checkReserved;
 1159161:                             r4 = _closure1_slot8;
 1159162:                             r1 = undefined;
 1159163:                             r4 = r5.bind(r1)(r4);
 1159164:                             if(r4) { _fun28689_ip = 109; continue _fun28689 }
 1159165: case 80:
 1159166:                             r5 = _closure1_slot4;
 1159167:                             r4 = function(a0) { // Environment: r3
 1159168:                                 r1 = a0;
 1159169:                                 var _closure2_slot0 = r1;
 1159170:                                 r3 = _closure1_slot2;
 1159171:                                 r2 = r3.forEach;
 1159172:                                 r1 = function(a0) { // Environment: r0
 1159173:                                     _fun37789: for(var _fun37789_ip = 0; ; ) switch(_fun37789_ip) {
 1159174: case 0:
 1159175:                                         r7 = a0;
 1159176:                                         r3 = _closure0_slot2;
 1159177:                                         r6 = r3.getRecording;
 1159178:                                         r5 = _closure2_slot0;
 1159179:                                         r1 = undefined;
 1159180:                                         r9 = r6.bind(r1)(r5, r7);
 1159181:                                         r10 = r9.tags;
 1159182:                                         r2 = null;
 1159183:                                         r2 = r10 == r2;
 1159184:                                         r5 = undefined;
 1159185:                                         if(r2) { _fun37789_ip = 64; continue _fun37789 }
 1159186: case 47:
 1159187:                                         r8 = r10.includes;
 1159188:                                         r6 = _closure1_slot8;
 1159189:                                         r5 = r8.bind(r10)(r6);
 1159190: case 64:
 1159191:                                         if(r5) { _fun37789_ip = 146; continue _fun37789 }
 1159192: case 67:
 1159193:                                         r5 = r9.tags;
 1159194:                                         if(r5) { _fun37789_ip = 79; continue _fun37789 }
 1159195: case 75:
 1159196:                                         r5 = new Array(0);
 1159197: case 79:
 1159198:                                         r8 = new Array(1);
~~~

### Anchor: tagsScreen.tagTooLong
Occurrences: 2

First source locations: 1159249, 1159253

#### Match 1: line 1159249 (near onPress (line 1159143))

~~~text
 1159243:                             r3 = _closure0_slot1;
 1159244:                             r5 = r3.Alert;
 1159245:                             r4 = r5.alert;
 1159246:                             r2 = _closure0_slot5;
 1159247:                             r7 = r2.i18n;
 1159248:                             r6 = r7.t;
 1159249:                             r3 = 'tagsScreen.tagTooLong';
 1159250:                             r3 = r6.bind(r7)(r3);
 1159251:                             r7 = r2.i18n;
 1159252:                             r6 = r7.t;
 1159253:                             r2 = 'tagsScreen.tagTooLongMessage';
 1159254:                             r2 = r6.bind(r7)(r2);
 1159255:                             r2 = r4.bind(r5)(r3, r2);
 1159256:                             r1 = undefined;
 1159257:                             return r1;
 1159258: case 239:
 1159259:                             r1 = undefined;
 1159260:                             return r1;
 1159261:                         }
 1159262:                     };
 1159263:                     r21[3] = r24;
 1159264:                     r21 = r23.bind(r2)(r22, r21);
 1159265:                     r13[1] = r21;
 1159266:                     r13 = r20.bind(r2)(r19, r13);
 1159267:                     r10[2] = r13;
 1159268:                     r20 = r12.jsx;
 1159269:                     r13 = _closure0_slot6;
 1159270:                     r19 = r13.Divider;
 1159271:                     r13 = {};
 1159272:                     r13 = r20.bind(r2)(r19, r13);
 1159273:                     r10[3] = r13;
 1159274:                     r13 = r12.jsx;
 1159275:                     r12 = _closure0_slot12;
 1159276:                     r11 = {'accentColor': null, 'allTags': null, 'selectedTags': null, 'tagStates': null, 'isBulkMode': null, 'onToggleTag': null};
 1159277:                     r11[0] = r18;
 1159278:                     r11[1] = r17;
 1159279:                     r17 = null;
 1159280:                     if(r15) { _fun18586_ip = 917; continue _fun18586 }
 1159281: case 908:
 1159282:                     r7 = r7[r0];
 1159283:                     r17 = r7.tags;
 1159284: case 917:
 1159285:                     r7 = {'children': null};
 1159286:                     r11[2] = r17;
 1159287:                     r11[3] = r16;
 1159288:                     r11[4] = r15;
 1159289:                     r14 = function(a0) { // Original name: onToggleTag, environment: r14
 1159290:                         _fun28690: for(var _fun28690_ip = 0; ; ) switch(_fun28690_ip) {
 1159291: case 0:
 1159292:                             r5 = a0;
 1159293:                             var _closure2_slot0 = r5;
 1159294:                             r4 = _closure1_slot1;
 1159295:                             if(r4) { _fun28690_ip = 294; continue _fun28690 }
 1159296: case 23:
 1159297:                             r4 = _closure1_slot5;
 1159298:                             r4 = r4[r0];
 1159299:                             var _closure2_slot1 = r4;
 1159300:                             r15 = r4.tags;
 1159301:                             r6 = new Array(0);
 1159302:                             r14 = 0;
 1159303:                             r16 = r6;
 1159304:                             r0 = arraySpread(r17, r16, r15);
 1159305:                             var _closure2_slot2 = r6;
 1159306:                             r4 = r6.includes;
 1159307:                             r4 = r4.bind(r6)(r5);
 1159308:                             if(r4) { _fun28690_ip = 86; continue _fun28690 }
 1159309: case 70:
 1159310:                             r6 = _closure2_slot2;
 1159311:                             r4 = r6.push;
 1159312:                             r4 = r4.bind(r6)(r5);
 1159313:                             _fun28690_ip = 124; continue _fun28690;
 1159314: case 86:
 1159315:                             r4 = _closure1_slot6;
 1159316:                             r4 = r4[r5];
 1159317:                             r0 = 1;
 1159318:                             if(!(r4 !== r0)) { _fun28690_ip = 145; continue _fun28690 }
 1159319: case 101:
 1159320:                             r7 = _closure2_slot2;
 1159321:                             r6 = r7.filter;
 1159322:                             r4 = function(a0) { // Environment: r2
 1159323:                                 r2 = _closure2_slot0;
 1159324:                                 r1 = a0;
 1159325:                                 r0 = r1 !== r2;
 1159326:                                 return r0;
 1159327:                             };
 1159328:                             r4 = r6.bind(r7)(r4);
 1159329:                             _closure2_slot2 = r4;
~~~

#### Match 2: line 1159253 (near onPress (line 1159143))

~~~text
 1159247:                             r7 = r2.i18n;
 1159248:                             r6 = r7.t;
 1159249:                             r3 = 'tagsScreen.tagTooLong';
 1159250:                             r3 = r6.bind(r7)(r3);
 1159251:                             r7 = r2.i18n;
 1159252:                             r6 = r7.t;
 1159253:                             r2 = 'tagsScreen.tagTooLongMessage';
 1159254:                             r2 = r6.bind(r7)(r2);
 1159255:                             r2 = r4.bind(r5)(r3, r2);
 1159256:                             r1 = undefined;
 1159257:                             return r1;
 1159258: case 239:
 1159259:                             r1 = undefined;
 1159260:                             return r1;
 1159261:                         }
 1159262:                     };
 1159263:                     r21[3] = r24;
 1159264:                     r21 = r23.bind(r2)(r22, r21);
 1159265:                     r13[1] = r21;
 1159266:                     r13 = r20.bind(r2)(r19, r13);
 1159267:                     r10[2] = r13;
 1159268:                     r20 = r12.jsx;
 1159269:                     r13 = _closure0_slot6;
 1159270:                     r19 = r13.Divider;
 1159271:                     r13 = {};
 1159272:                     r13 = r20.bind(r2)(r19, r13);
 1159273:                     r10[3] = r13;
 1159274:                     r13 = r12.jsx;
 1159275:                     r12 = _closure0_slot12;
 1159276:                     r11 = {'accentColor': null, 'allTags': null, 'selectedTags': null, 'tagStates': null, 'isBulkMode': null, 'onToggleTag': null};
 1159277:                     r11[0] = r18;
 1159278:                     r11[1] = r17;
 1159279:                     r17 = null;
 1159280:                     if(r15) { _fun18586_ip = 917; continue _fun18586 }
 1159281: case 908:
 1159282:                     r7 = r7[r0];
 1159283:                     r17 = r7.tags;
 1159284: case 917:
 1159285:                     r7 = {'children': null};
 1159286:                     r11[2] = r17;
 1159287:                     r11[3] = r16;
 1159288:                     r11[4] = r15;
 1159289:                     r14 = function(a0) { // Original name: onToggleTag, environment: r14
 1159290:                         _fun28690: for(var _fun28690_ip = 0; ; ) switch(_fun28690_ip) {
 1159291: case 0:
 1159292:                             r5 = a0;
 1159293:                             var _closure2_slot0 = r5;
 1159294:                             r4 = _closure1_slot1;
 1159295:                             if(r4) { _fun28690_ip = 294; continue _fun28690 }
 1159296: case 23:
 1159297:                             r4 = _closure1_slot5;
 1159298:                             r4 = r4[r0];
 1159299:                             var _closure2_slot1 = r4;
 1159300:                             r15 = r4.tags;
 1159301:                             r6 = new Array(0);
 1159302:                             r14 = 0;
 1159303:                             r16 = r6;
 1159304:                             r0 = arraySpread(r17, r16, r15);
 1159305:                             var _closure2_slot2 = r6;
 1159306:                             r4 = r6.includes;
 1159307:                             r4 = r4.bind(r6)(r5);
 1159308:                             if(r4) { _fun28690_ip = 86; continue _fun28690 }
 1159309: case 70:
 1159310:                             r6 = _closure2_slot2;
 1159311:                             r4 = r6.push;
 1159312:                             r4 = r4.bind(r6)(r5);
 1159313:                             _fun28690_ip = 124; continue _fun28690;
 1159314: case 86:
 1159315:                             r4 = _closure1_slot6;
 1159316:                             r4 = r4[r5];
 1159317:                             r0 = 1;
 1159318:                             if(!(r4 !== r0)) { _fun28690_ip = 145; continue _fun28690 }
 1159319: case 101:
 1159320:                             r7 = _closure2_slot2;
 1159321:                             r6 = r7.filter;
 1159322:                             r4 = function(a0) { // Environment: r2
 1159323:                                 r2 = _closure2_slot0;
 1159324:                                 r1 = a0;
 1159325:                                 r0 = r1 !== r2;
 1159326:                                 return r0;
 1159327:                             };
 1159328:                             r4 = r6.bind(r7)(r4);
 1159329:                             _closure2_slot2 = r4;
 1159330: case 124:
 1159331:                             r6 = _closure1_slot4;
 1159332:                             r1 = undefined;
 1159333:                             r4 = function(a0) { // Environment: r2
~~~

### Anchor: tagsScreen.invalidTag
Occurrences: 2

First source locations: 1159234, 1159238

#### Match 1: line 1159234 (near onPress (line 1159143))

~~~text
 1159228:                             r3 = _closure0_slot1;
 1159229:                             r6 = r3.Alert;
 1159230:                             r5 = r6.alert;
 1159231:                             r3 = _closure0_slot5;
 1159232:                             r8 = r3.i18n;
 1159233:                             r7 = r8.t;
 1159234:                             r4 = 'tagsScreen.invalidTag';
 1159235:                             r4 = r7.bind(r8)(r4);
 1159236:                             r8 = r3.i18n;
 1159237:                             r7 = r8.t;
 1159238:                             r3 = 'tagsScreen.invalidTagMessage';
 1159239:                             r3 = r7.bind(r8)(r3);
 1159240:                             r3 = r5.bind(r6)(r4, r3);
 1159241:                             return r1;
 1159242: case 173:
 1159243:                             r3 = _closure0_slot1;
 1159244:                             r5 = r3.Alert;
 1159245:                             r4 = r5.alert;
 1159246:                             r2 = _closure0_slot5;
 1159247:                             r7 = r2.i18n;
 1159248:                             r6 = r7.t;
 1159249:                             r3 = 'tagsScreen.tagTooLong';
 1159250:                             r3 = r6.bind(r7)(r3);
 1159251:                             r7 = r2.i18n;
 1159252:                             r6 = r7.t;
 1159253:                             r2 = 'tagsScreen.tagTooLongMessage';
 1159254:                             r2 = r6.bind(r7)(r2);
 1159255:                             r2 = r4.bind(r5)(r3, r2);
 1159256:                             r1 = undefined;
 1159257:                             return r1;
 1159258: case 239:
 1159259:                             r1 = undefined;
 1159260:                             return r1;
 1159261:                         }
 1159262:                     };
 1159263:                     r21[3] = r24;
 1159264:                     r21 = r23.bind(r2)(r22, r21);
 1159265:                     r13[1] = r21;
 1159266:                     r13 = r20.bind(r2)(r19, r13);
 1159267:                     r10[2] = r13;
 1159268:                     r20 = r12.jsx;
 1159269:                     r13 = _closure0_slot6;
 1159270:                     r19 = r13.Divider;
 1159271:                     r13 = {};
 1159272:                     r13 = r20.bind(r2)(r19, r13);
 1159273:                     r10[3] = r13;
 1159274:                     r13 = r12.jsx;
 1159275:                     r12 = _closure0_slot12;
 1159276:                     r11 = {'accentColor': null, 'allTags': null, 'selectedTags': null, 'tagStates': null, 'isBulkMode': null, 'onToggleTag': null};
 1159277:                     r11[0] = r18;
 1159278:                     r11[1] = r17;
 1159279:                     r17 = null;
 1159280:                     if(r15) { _fun18586_ip = 917; continue _fun18586 }
 1159281: case 908:
 1159282:                     r7 = r7[r0];
 1159283:                     r17 = r7.tags;
 1159284: case 917:
 1159285:                     r7 = {'children': null};
 1159286:                     r11[2] = r17;
 1159287:                     r11[3] = r16;
 1159288:                     r11[4] = r15;
 1159289:                     r14 = function(a0) { // Original name: onToggleTag, environment: r14
 1159290:                         _fun28690: for(var _fun28690_ip = 0; ; ) switch(_fun28690_ip) {
 1159291: case 0:
 1159292:                             r5 = a0;
 1159293:                             var _closure2_slot0 = r5;
 1159294:                             r4 = _closure1_slot1;
 1159295:                             if(r4) { _fun28690_ip = 294; continue _fun28690 }
 1159296: case 23:
 1159297:                             r4 = _closure1_slot5;
 1159298:                             r4 = r4[r0];
 1159299:                             var _closure2_slot1 = r4;
 1159300:                             r15 = r4.tags;
 1159301:                             r6 = new Array(0);
 1159302:                             r14 = 0;
 1159303:                             r16 = r6;
 1159304:                             r0 = arraySpread(r17, r16, r15);
 1159305:                             var _closure2_slot2 = r6;
 1159306:                             r4 = r6.includes;
 1159307:                             r4 = r4.bind(r6)(r5);
 1159308:                             if(r4) { _fun28690_ip = 86; continue _fun28690 }
 1159309: case 70:
 1159310:                             r6 = _closure2_slot2;
 1159311:                             r4 = r6.push;
 1159312:                             r4 = r4.bind(r6)(r5);
 1159313:                             _fun28690_ip = 124; continue _fun28690;
 1159314: case 86:
~~~

#### Match 2: line 1159238 (near onPress (line 1159143))

~~~text
 1159232:                             r8 = r3.i18n;
 1159233:                             r7 = r8.t;
 1159234:                             r4 = 'tagsScreen.invalidTag';
 1159235:                             r4 = r7.bind(r8)(r4);
 1159236:                             r8 = r3.i18n;
 1159237:                             r7 = r8.t;
 1159238:                             r3 = 'tagsScreen.invalidTagMessage';
 1159239:                             r3 = r7.bind(r8)(r3);
 1159240:                             r3 = r5.bind(r6)(r4, r3);
 1159241:                             return r1;
 1159242: case 173:
 1159243:                             r3 = _closure0_slot1;
 1159244:                             r5 = r3.Alert;
 1159245:                             r4 = r5.alert;
 1159246:                             r2 = _closure0_slot5;
 1159247:                             r7 = r2.i18n;
 1159248:                             r6 = r7.t;
 1159249:                             r3 = 'tagsScreen.tagTooLong';
 1159250:                             r3 = r6.bind(r7)(r3);
 1159251:                             r7 = r2.i18n;
 1159252:                             r6 = r7.t;
 1159253:                             r2 = 'tagsScreen.tagTooLongMessage';
 1159254:                             r2 = r6.bind(r7)(r2);
 1159255:                             r2 = r4.bind(r5)(r3, r2);
 1159256:                             r1 = undefined;
 1159257:                             return r1;
 1159258: case 239:
 1159259:                             r1 = undefined;
 1159260:                             return r1;
 1159261:                         }
 1159262:                     };
 1159263:                     r21[3] = r24;
 1159264:                     r21 = r23.bind(r2)(r22, r21);
 1159265:                     r13[1] = r21;
 1159266:                     r13 = r20.bind(r2)(r19, r13);
 1159267:                     r10[2] = r13;
 1159268:                     r20 = r12.jsx;
 1159269:                     r13 = _closure0_slot6;
 1159270:                     r19 = r13.Divider;
 1159271:                     r13 = {};
 1159272:                     r13 = r20.bind(r2)(r19, r13);
 1159273:                     r10[3] = r13;
 1159274:                     r13 = r12.jsx;
 1159275:                     r12 = _closure0_slot12;
 1159276:                     r11 = {'accentColor': null, 'allTags': null, 'selectedTags': null, 'tagStates': null, 'isBulkMode': null, 'onToggleTag': null};
 1159277:                     r11[0] = r18;
 1159278:                     r11[1] = r17;
 1159279:                     r17 = null;
 1159280:                     if(r15) { _fun18586_ip = 917; continue _fun18586 }
 1159281: case 908:
 1159282:                     r7 = r7[r0];
 1159283:                     r17 = r7.tags;
 1159284: case 917:
 1159285:                     r7 = {'children': null};
 1159286:                     r11[2] = r17;
 1159287:                     r11[3] = r16;
 1159288:                     r11[4] = r15;
 1159289:                     r14 = function(a0) { // Original name: onToggleTag, environment: r14
 1159290:                         _fun28690: for(var _fun28690_ip = 0; ; ) switch(_fun28690_ip) {
 1159291: case 0:
 1159292:                             r5 = a0;
 1159293:                             var _closure2_slot0 = r5;
 1159294:                             r4 = _closure1_slot1;
 1159295:                             if(r4) { _fun28690_ip = 294; continue _fun28690 }
 1159296: case 23:
 1159297:                             r4 = _closure1_slot5;
 1159298:                             r4 = r4[r0];
 1159299:                             var _closure2_slot1 = r4;
 1159300:                             r15 = r4.tags;
 1159301:                             r6 = new Array(0);
 1159302:                             r14 = 0;
 1159303:                             r16 = r6;
 1159304:                             r0 = arraySpread(r17, r16, r15);
 1159305:                             var _closure2_slot2 = r6;
 1159306:                             r4 = r6.includes;
 1159307:                             r4 = r4.bind(r6)(r5);
 1159308:                             if(r4) { _fun28690_ip = 86; continue _fun28690 }
 1159309: case 70:
 1159310:                             r6 = _closure2_slot2;
 1159311:                             r4 = r6.push;
 1159312:                             r4 = r4.bind(r6)(r5);
 1159313:                             _fun28690_ip = 124; continue _fun28690;
 1159314: case 86:
 1159315:                             r4 = _closure1_slot6;
 1159316:                             r4 = r4[r5];
 1159317:                             r0 = 1;
 1159318:                             if(!(r4 !== r0)) { _fun28690_ip = 145; continue _fun28690 }
~~~

### Anchor: tagsScreen.deleteTag
Occurrences: 3

First source locations: 1159357, 1159361, 1159374

#### Match 1: line 1159357 (near onToggleTag (line 1159289))

~~~text
 1159351:                             r6 = _closure0_slot1;
 1159352:                             r9 = r6.Alert;
 1159353:                             r8 = r9.alert;
 1159354:                             r11 = _closure0_slot5;
 1159355:                             r7 = r11.i18n;
 1159356:                             r6 = r7.t;
 1159357:                             r4 = 'tagsScreen.deleteTag';
 1159358:                             r7 = r6.bind(r7)(r4);
 1159359:                             r10 = r11.i18n;
 1159360:                             r6 = r10.t;
 1159361:                             r4 = 'tagsScreen.deleteTagMessage';
 1159362:                             r6 = r6.bind(r10)(r4);
 1159363:                             r10 = {'text': null, 'style': 'cancel'};
 1159364:                             r13 = r11.i18n;
 1159365:                             r12 = r13.t;
 1159366:                             r4 = 'tagsScreen.keepTag';
 1159367:                             r4 = r12.bind(r13)(r4);
 1159368:                             r10[0] = r4;
 1159369:                             r4 = new Array(2);
 1159370:                             r4[0] = r10;
 1159371:                             r10 = {'text': null, 'onPress': null};
 1159372:                             r13 = r11.i18n;
 1159373:                             r12 = r13.t;
 1159374:                             r11 = 'tagsScreen.deleteTagButton';
 1159375:                             r11 = r12.bind(r13)(r11);
 1159376:                             r10[0] = r11;
 1159377:                             r11 = function() { // Original name: onPress, environment: r2
 1159378:                                 r4 = _closure2_slot2;
 1159379:                                 r3 = r4.filter;
 1159380:                                 r2 = function(a0) { // Environment: r1
 1159381:                                     r2 = _closure2_slot0;
 1159382:                                     r1 = a0;
 1159383:                                     r0 = r1 !== r2;
 1159384:                                     return r0;
 1159385:                                 };
 1159386:                                 r2 = r3.bind(r4)(r2);
 1159387:                                 _closure2_slot2 = r2;
 1159388:                                 r2 = _closure1_slot4;
 1159389:                                 r0 = undefined;
 1159390:                                 r1 = function(a0) { // Environment: r1
 1159391:                                     r2 = _closure0_slot2;
 1159392:                                     r4 = r2.updateRecording;
 1159393:                                     r3 = _closure1_slot0;
 1159394:                                     r2 = {};
 1159395:                                     r7 = _closure2_slot1;
 1159396:                                     r8 = r2;
 1159397:                                     r5 = copyDataProperties(r9, r8);
 1159398:                                     r1 = _closure2_slot2;
 1159399:                                     r2['tags'] = r1;
 1159400:                                     r0 = undefined;
 1159401:                                     r1 = a0;
 1159402:                                     r1 = r4.bind(r0)(r1, r3, r2);
 1159403:                                     return r1;
 1159404:                                 };
 1159405:                                 r1 = r2.bind(r0)(r1);
 1159406:                                 return r0;
 1159407:                             };
 1159408:                             r10[1] = r11;
 1159409:                             r4[1] = r10;
 1159410:                             r4 = r8.bind(r9)(r7, r6, r4);
 1159411:                             r1 = undefined;
 1159412:                             return r1;
 1159413: case 294:
 1159414:                             r4 = _closure1_slot7;
 1159415:                             r5 = r4[r5];
 1159416:                             if(r5) { _fun28690_ip = 309; continue _fun28690 }
 1159417: case 305:
 1159418:                             r5 = 'none';
 1159419: case 309:
 1159420:                             r4 = 'full';
 1159421:                             if(!(r5 !== r4)) { _fun28690_ip = 335; continue _fun28690 }
 1159422: case 317:
 1159423:                             r5 = _closure1_slot4;
 1159424:                             r1 = undefined;
 1159425:                             r4 = function(a0) { // Environment: r2
 1159426:                                 r1 = a0;
 1159427:                                 var _closure3_slot0 = r1;
 1159428:                                 r3 = _closure1_slot2;
 1159429:                                 r2 = r3.forEach;
 1159430:                                 r1 = function(a0) { // Environment: r0
 1159431:                                     _fun37791: for(var _fun37791_ip = 0; ; ) switch(_fun37791_ip) {
 1159432: case 0:
 1159433:                                         r7 = a0;
 1159434:                                         r3 = _closure0_slot2;
 1159435:                                         r6 = r3.getRecording;
 1159436:                                         r5 = _closure3_slot0;
 1159437:                                         r1 = undefined;
~~~

#### Match 2: line 1159361 (near onToggleTag (line 1159289))

~~~text
 1159355:                             r7 = r11.i18n;
 1159356:                             r6 = r7.t;
 1159357:                             r4 = 'tagsScreen.deleteTag';
 1159358:                             r7 = r6.bind(r7)(r4);
 1159359:                             r10 = r11.i18n;
 1159360:                             r6 = r10.t;
 1159361:                             r4 = 'tagsScreen.deleteTagMessage';
 1159362:                             r6 = r6.bind(r10)(r4);
 1159363:                             r10 = {'text': null, 'style': 'cancel'};
 1159364:                             r13 = r11.i18n;
 1159365:                             r12 = r13.t;
 1159366:                             r4 = 'tagsScreen.keepTag';
 1159367:                             r4 = r12.bind(r13)(r4);
 1159368:                             r10[0] = r4;
 1159369:                             r4 = new Array(2);
 1159370:                             r4[0] = r10;
 1159371:                             r10 = {'text': null, 'onPress': null};
 1159372:                             r13 = r11.i18n;
 1159373:                             r12 = r13.t;
 1159374:                             r11 = 'tagsScreen.deleteTagButton';
 1159375:                             r11 = r12.bind(r13)(r11);
 1159376:                             r10[0] = r11;
 1159377:                             r11 = function() { // Original name: onPress, environment: r2
 1159378:                                 r4 = _closure2_slot2;
 1159379:                                 r3 = r4.filter;
 1159380:                                 r2 = function(a0) { // Environment: r1
 1159381:                                     r2 = _closure2_slot0;
 1159382:                                     r1 = a0;
 1159383:                                     r0 = r1 !== r2;
 1159384:                                     return r0;
 1159385:                                 };
 1159386:                                 r2 = r3.bind(r4)(r2);
 1159387:                                 _closure2_slot2 = r2;
 1159388:                                 r2 = _closure1_slot4;
 1159389:                                 r0 = undefined;
 1159390:                                 r1 = function(a0) { // Environment: r1
 1159391:                                     r2 = _closure0_slot2;
 1159392:                                     r4 = r2.updateRecording;
 1159393:                                     r3 = _closure1_slot0;
 1159394:                                     r2 = {};
 1159395:                                     r7 = _closure2_slot1;
 1159396:                                     r8 = r2;
 1159397:                                     r5 = copyDataProperties(r9, r8);
 1159398:                                     r1 = _closure2_slot2;
 1159399:                                     r2['tags'] = r1;
 1159400:                                     r0 = undefined;
 1159401:                                     r1 = a0;
 1159402:                                     r1 = r4.bind(r0)(r1, r3, r2);
 1159403:                                     return r1;
 1159404:                                 };
 1159405:                                 r1 = r2.bind(r0)(r1);
 1159406:                                 return r0;
 1159407:                             };
 1159408:                             r10[1] = r11;
 1159409:                             r4[1] = r10;
 1159410:                             r4 = r8.bind(r9)(r7, r6, r4);
 1159411:                             r1 = undefined;
 1159412:                             return r1;
 1159413: case 294:
 1159414:                             r4 = _closure1_slot7;
 1159415:                             r5 = r4[r5];
 1159416:                             if(r5) { _fun28690_ip = 309; continue _fun28690 }
 1159417: case 305:
 1159418:                             r5 = 'none';
 1159419: case 309:
 1159420:                             r4 = 'full';
 1159421:                             if(!(r5 !== r4)) { _fun28690_ip = 335; continue _fun28690 }
 1159422: case 317:
 1159423:                             r5 = _closure1_slot4;
 1159424:                             r1 = undefined;
 1159425:                             r4 = function(a0) { // Environment: r2
 1159426:                                 r1 = a0;
 1159427:                                 var _closure3_slot0 = r1;
 1159428:                                 r3 = _closure1_slot2;
 1159429:                                 r2 = r3.forEach;
 1159430:                                 r1 = function(a0) { // Environment: r0
 1159431:                                     _fun37791: for(var _fun37791_ip = 0; ; ) switch(_fun37791_ip) {
 1159432: case 0:
 1159433:                                         r7 = a0;
 1159434:                                         r3 = _closure0_slot2;
 1159435:                                         r6 = r3.getRecording;
 1159436:                                         r5 = _closure3_slot0;
 1159437:                                         r1 = undefined;
 1159438:                                         r9 = r6.bind(r1)(r5, r7);
 1159439:                                         r10 = r9.tags;
 1159440:                                         r2 = null;
 1159441:                                         r2 = r10 == r2;
~~~

#### Match 3: line 1159374 (near onToggleTag (line 1159289))

~~~text
 1159368:                             r10[0] = r4;
 1159369:                             r4 = new Array(2);
 1159370:                             r4[0] = r10;
 1159371:                             r10 = {'text': null, 'onPress': null};
 1159372:                             r13 = r11.i18n;
 1159373:                             r12 = r13.t;
 1159374:                             r11 = 'tagsScreen.deleteTagButton';
 1159375:                             r11 = r12.bind(r13)(r11);
 1159376:                             r10[0] = r11;
 1159377:                             r11 = function() { // Original name: onPress, environment: r2
 1159378:                                 r4 = _closure2_slot2;
 1159379:                                 r3 = r4.filter;
 1159380:                                 r2 = function(a0) { // Environment: r1
 1159381:                                     r2 = _closure2_slot0;
 1159382:                                     r1 = a0;
 1159383:                                     r0 = r1 !== r2;
 1159384:                                     return r0;
 1159385:                                 };
 1159386:                                 r2 = r3.bind(r4)(r2);
 1159387:                                 _closure2_slot2 = r2;
 1159388:                                 r2 = _closure1_slot4;
 1159389:                                 r0 = undefined;
 1159390:                                 r1 = function(a0) { // Environment: r1
 1159391:                                     r2 = _closure0_slot2;
 1159392:                                     r4 = r2.updateRecording;
 1159393:                                     r3 = _closure1_slot0;
 1159394:                                     r2 = {};
 1159395:                                     r7 = _closure2_slot1;
 1159396:                                     r8 = r2;
 1159397:                                     r5 = copyDataProperties(r9, r8);
 1159398:                                     r1 = _closure2_slot2;
 1159399:                                     r2['tags'] = r1;
 1159400:                                     r0 = undefined;
 1159401:                                     r1 = a0;
 1159402:                                     r1 = r4.bind(r0)(r1, r3, r2);
 1159403:                                     return r1;
 1159404:                                 };
 1159405:                                 r1 = r2.bind(r0)(r1);
 1159406:                                 return r0;
 1159407:                             };
 1159408:                             r10[1] = r11;
 1159409:                             r4[1] = r10;
 1159410:                             r4 = r8.bind(r9)(r7, r6, r4);
 1159411:                             r1 = undefined;
 1159412:                             return r1;
 1159413: case 294:
 1159414:                             r4 = _closure1_slot7;
 1159415:                             r5 = r4[r5];
 1159416:                             if(r5) { _fun28690_ip = 309; continue _fun28690 }
 1159417: case 305:
 1159418:                             r5 = 'none';
 1159419: case 309:
 1159420:                             r4 = 'full';
 1159421:                             if(!(r5 !== r4)) { _fun28690_ip = 335; continue _fun28690 }
 1159422: case 317:
 1159423:                             r5 = _closure1_slot4;
 1159424:                             r1 = undefined;
 1159425:                             r4 = function(a0) { // Environment: r2
 1159426:                                 r1 = a0;
 1159427:                                 var _closure3_slot0 = r1;
 1159428:                                 r3 = _closure1_slot2;
 1159429:                                 r2 = r3.forEach;
 1159430:                                 r1 = function(a0) { // Environment: r0
 1159431:                                     _fun37791: for(var _fun37791_ip = 0; ; ) switch(_fun37791_ip) {
 1159432: case 0:
 1159433:                                         r7 = a0;
 1159434:                                         r3 = _closure0_slot2;
 1159435:                                         r6 = r3.getRecording;
 1159436:                                         r5 = _closure3_slot0;
 1159437:                                         r1 = undefined;
 1159438:                                         r9 = r6.bind(r1)(r5, r7);
 1159439:                                         r10 = r9.tags;
 1159440:                                         r2 = null;
 1159441:                                         r2 = r10 == r2;
 1159442:                                         r5 = undefined;
 1159443:                                         if(r2) { _fun37791_ip = 64; continue _fun37791 }
 1159444: case 47:
 1159445:                                         r8 = r10.includes;
 1159446:                                         r6 = _closure2_slot0;
 1159447:                                         r5 = r8.bind(r10)(r6);
 1159448: case 64:
 1159449:                                         if(r5) { _fun37791_ip = 146; continue _fun37791 }
 1159450: case 67:
 1159451:                                         r5 = r9.tags;
 1159452:                                         if(r5) { _fun37791_ip = 79; continue _fun37791 }
 1159453: case 75:
 1159454:                                         r5 = new Array(0);
~~~

### Anchor: MAX_TAG_LENGTH
Occurrences: 4

First source locations: 684447, 1159157, 1468443, 1468454

#### Match 1: line 684447 (near get (line 684442))

~~~text
  684441:             r18 = {'enumerable': true, 'get': null};
  684442:             r17 = function() { // Original name: get, environment: r4
  684443:                 r0 = _closure0_slot29;
  684444:                 return r0;
  684445:             };
  684446:             r18[1] = r17;
  684447:             r17 = 'MAX_TAG_LENGTH';
  684448:             r17 = r19.bind(r20)(r6, r17, r18);
  684449:             r17 = function(a0) { // Original name: checkReserved
  684450:                 _fun15483: for(var _fun15483_ip = 0; ; ) switch(_fun15483_ip) {
  684451: case 0:
  684452:                     r3 = a0;
  684453:                     r2 = r3.startsWith;
  684454:                     r1 = 'studyName:';
  684455:                     r1 = r2.bind(r3)(r1);
  684456:                     if(r1) { _fun15483_ip = 28; continue _fun15483 }
  684457: case 20:
  684458:                     r2 = 'To Upload';
  684459:                     r1 = r3 === r2;
  684460: case 28:
  684461:                     if(r1) { _fun15483_ip = 39; continue _fun15483 }
  684462: case 31:
  684463:                     r2 = 'Uploaded';
  684464:                     r1 = r3 === r2;
  684465: case 39:
  684466:                     if(r1) { _fun15483_ip = 50; continue _fun15483 }
  684467: case 42:
  684468:                     r2 = 'Story';
  684469:                     r1 = r3 === r2;
  684470: case 50:
  684471:                     if(r1) { _fun15483_ip = 61; continue _fun15483 }
  684472: case 53:
  684473:                     r2 = 'Stream';
  684474:                     r1 = r3 === r2;
  684475: case 61:
  684476:                     if(r1) { _fun15483_ip = 72; continue _fun15483 }
  684477: case 64:
  684478:                     r2 = 'Result';
  684479:                     r1 = r3 === r2;
  684480: case 72:
  684481:                     return r1;
  684482:                 }
  684483:             };
  684484:             r6['checkReserved'] = r17;
  684485:             r17 = async function(a0, a1) { // Original name: writeTagsCsv, environment: r4
  684486:                 r0 = undefined;
  684487:                 r1 = undefined;
  684488:                 r1 = arguments;
  684489:                 r4 = r1;
  684490:                 r3 = makeAsyncIterator;
  684491:                 r2 = function* (a0, a1) { // Original name: ?anon_2_writeTagsCsv, environment: r1
  684492:                     r2 = a0;
  684493:                     var _closure1_slot0 = r2;
  684494:                     r2 = a1;
  684495:                     var _closure1_slot1 = r2;
  684496:                     r0 = 0;
  684497:                     var _closure1_slot4 = r0;
  684498:                     var _closure1_slot3 = r0;
  684499:                     r1 = function* (a0, a1) { // Original name: ?anon_2_writeTagsCsv, environment: r1
  684500:                         _fun32832: for(var _fun32832_ip = 0; ; ) switch(_fun32832_ip) {
  684501: case 0:
  684502:                             r0 = _closure1_slot3;
  684503:                             r2 = r0;
  684504:                             r4 = 2;
  684505:                             if(!(r0 !== r4)) { _fun32832_ip = 375; continue _fun32832 }
  684506: case 20:
  684507:                             r0 = a1;
  684508:                             r3 = a0;
  684509:                             r5 = r2;
  684510:                             r6 = 3;
  684511:                             if(!(r5 !== r6)) { _fun32832_ip = 338; continue _fun32832 }
  684512: case 39: // try_start_0
  684513:                             r2 = r4;
  684514:                             _closure1_slot3 = r4;
  684515:                             r5 = _closure1_slot4;
  684516:                             r8 = 0;
  684517:                             if(!(r8 !== r5)) { _fun32832_ip = 95; continue _fun32832 }
  684518: case 56:
  684519:                             r5 = 1;
  684520:                             if(!(r3 !== r5)) { _fun32832_ip = 86; continue _fun32832 }
  684521: case 63:
  684522:                             if(!(r3 === r4)) { _fun32832_ip = 173; continue _fun32832 }
  684523: case 67:
  684524:                             r2 = r6;
  684525:                             _closure1_slot3 = r6;
  684526: case 74: // try_end0
  684527:                             r5 = {'value': null, 'done': true};
  684528:                             r5[0] = r0;
  684529:                             return r5;
  684530: case 86: // try_start_1
  684531:                             r2 = r6;
  684532:                             _closure1_slot3 = r6;
  684533:                             throw r0;
  684534: case 95:
  684535:                             r5 = 1;
  684536:                             if(!(r3 !== r5)) { _fun32832_ip = 318; continue _fun32832 }
  684537: case 105:
  684538:                             if(!(r3 !== r4)) { _fun32832_ip = 299; continue _fun32832 }
  684539: case 112:
  684540:                             r7 = _closure1_slot0;
  684541:                             r13 = _closure1_slot1;
  684542:                             r9 = r7.tags;
  684543:                             var _closure1_slot2 = r9;
  684544:                             r7 = null;
  684545:                             if(!(r9 == r7)) { _fun32832_ip = 143; continue _fun32832 }
  684546: case 135:
  684547:                             r7 = new Array(0);
  684548:                             _closure1_slot2 = r7;
  684549: case 143:
  684550:                             r10 = _closure1_slot2;
  684551:                             r9 = r10.filter;
  684552:                             r7 = undefined;
  684553:                             r7 = function(a0) { // Environment: r7
  684554:                                 _fun36624: for(var _fun36624_ip = 0; ; ) switch(_fun36624_ip) {
  684555: case 0:
  684556:                                     r3 = a0;
  684557:                                     r2 = r3.startsWith;
  684558:                                     r1 = 'studyName:';
  684559:                                     r1 = r2.bind(r3)(r1);
  684560:                                     if(r1) { _fun36624_ip = 28; continue _fun36624 }
  684561: case 20:
  684562:                                     r2 = 'To Upload';
  684563:                                     r1 = r3 === r2;
  684564: case 28:
  684565:                                     if(r1) { _fun36624_ip = 39; continue _fun36624 }
  684566: case 31:
  684567:                                     r2 = 'Uploaded';
~~~

#### Match 2: line 1159157 (near onPress (line 1159143))

~~~text
 1159151:                             r0 = 0;
 1159152:                             if(!(r2 !== r0)) { _fun28689_ip = 239; continue _fun28689 }
 1159153: case 34:
 1159154:                             r2 = _closure1_slot8;
 1159155:                             r6 = r2.length;
 1159156:                             r4 = _closure0_slot8;
 1159157:                             r5 = r4.MAX_TAG_LENGTH;
 1159158:                             if(!(!(r6 > r5))) { _fun28689_ip = 173; continue _fun28689 }
 1159159: case 60:
 1159160:                             r5 = r4.checkReserved;
 1159161:                             r4 = _closure1_slot8;
 1159162:                             r1 = undefined;
 1159163:                             r4 = r5.bind(r1)(r4);
 1159164:                             if(r4) { _fun28689_ip = 109; continue _fun28689 }
 1159165: case 80:
 1159166:                             r5 = _closure1_slot4;
 1159167:                             r4 = function(a0) { // Environment: r3
 1159168:                                 r1 = a0;
 1159169:                                 var _closure2_slot0 = r1;
 1159170:                                 r3 = _closure1_slot2;
 1159171:                                 r2 = r3.forEach;
 1159172:                                 r1 = function(a0) { // Environment: r0
 1159173:                                     _fun37789: for(var _fun37789_ip = 0; ; ) switch(_fun37789_ip) {
 1159174: case 0:
 1159175:                                         r7 = a0;
 1159176:                                         r3 = _closure0_slot2;
 1159177:                                         r6 = r3.getRecording;
 1159178:                                         r5 = _closure2_slot0;
 1159179:                                         r1 = undefined;
 1159180:                                         r9 = r6.bind(r1)(r5, r7);
 1159181:                                         r10 = r9.tags;
 1159182:                                         r2 = null;
 1159183:                                         r2 = r10 == r2;
 1159184:                                         r5 = undefined;
 1159185:                                         if(r2) { _fun37789_ip = 64; continue _fun37789 }
 1159186: case 47:
 1159187:                                         r8 = r10.includes;
 1159188:                                         r6 = _closure1_slot8;
 1159189:                                         r5 = r8.bind(r10)(r6);
 1159190: case 64:
 1159191:                                         if(r5) { _fun37789_ip = 146; continue _fun37789 }
 1159192: case 67:
 1159193:                                         r5 = r9.tags;
 1159194:                                         if(r5) { _fun37789_ip = 79; continue _fun37789 }
 1159195: case 75:
 1159196:                                         r5 = new Array(0);
 1159197: case 79:
 1159198:                                         r8 = new Array(1);
 1159199:                                         r11 = 0;
 1159200:                                         r13 = r8;
 1159201:                                         r12 = r5;
 1159202:                                         r0 = arraySpread(r14, r13, r12);
 1159203:                                         r5 = _closure1_slot8;
 1159204:                                         r8[0] = r5;
 1159205:                                         r6 = r3.updateRecording;
 1159206:                                         r5 = _closure2_slot0;
 1159207:                                         r3 = {};
 1159208:                                         r13 = r3;
 1159209:                                         r12 = r9;
 1159210:                                         r9 = copyDataProperties(r14, r13);
 1159211:                                         r3['tags'] = r8;
 1159212:                                         r3 = r6.bind(r1)(r5, r7, r3);
 1159213:                                         _closure2_slot0 = r3;
 1159214: case 146:
 1159215:                                         return r1;
 1159216:                                     }
 1159217:                                 };
 1159218:                                 r1 = r2.bind(r3)(r1);
 1159219:                                 r0 = _closure2_slot0;
 1159220:                                 return r0;
 1159221:                             };
 1159222:                             r4 = r5.bind(r1)(r4);
 1159223:                             r4 = _closure1_slot9;
 1159224:                             r3 = '';
 1159225:                             r3 = r4.bind(r1)(r3);
 1159226:                             return r1;
 1159227: case 109:
 1159228:                             r3 = _closure0_slot1;
 1159229:                             r6 = r3.Alert;
 1159230:                             r5 = r6.alert;
 1159231:                             r3 = _closure0_slot5;
 1159232:                             r8 = r3.i18n;
 1159233:                             r7 = r8.t;
 1159234:                             r4 = 'tagsScreen.invalidTag';
 1159235:                             r4 = r7.bind(r8)(r4);
 1159236:                             r8 = r3.i18n;
 1159237:                             r7 = r8.t;
 1159238:                             r3 = 'tagsScreen.invalidTagMessage';
 1159239:                             r3 = r7.bind(r8)(r3);
 1159240:                             r3 = r5.bind(r6)(r4, r3);
 1159241:                             return r1;
 1159242: case 173:
 1159243:                             r3 = _closure0_slot1;
 1159244:                             r5 = r3.Alert;
 1159245:                             r4 = r5.alert;
 1159246:                             r2 = _closure0_slot5;
 1159247:                             r7 = r2.i18n;
 1159248:                             r6 = r7.t;
 1159249:                             r3 = 'tagsScreen.tagTooLong';
 1159250:                             r3 = r6.bind(r7)(r3);
 1159251:                             r7 = r2.i18n;
 1159252:                             r6 = r7.t;
 1159253:                             r2 = 'tagsScreen.tagTooLongMessage';
 1159254:                             r2 = r6.bind(r7)(r2);
 1159255:                             r2 = r4.bind(r5)(r3, r2);
 1159256:                             r1 = undefined;
 1159257:                             return r1;
 1159258: case 239:
 1159259:                             r1 = undefined;
 1159260:                             return r1;
 1159261:                         }
 1159262:                     };
 1159263:                     r21[3] = r24;
 1159264:                     r21 = r23.bind(r2)(r22, r21);
 1159265:                     r13[1] = r21;
 1159266:                     r13 = r20.bind(r2)(r19, r13);
 1159267:                     r10[2] = r13;
 1159268:                     r20 = r12.jsx;
 1159269:                     r13 = _closure0_slot6;
 1159270:                     r19 = r13.Divider;
 1159271:                     r13 = {};
 1159272:                     r13 = r20.bind(r2)(r19, r13);
 1159273:                     r10[3] = r13;
 1159274:                     r13 = r12.jsx;
 1159275:                     r12 = _closure0_slot12;
 1159276:                     r11 = {'accentColor': null, 'allTags': null, 'selectedTags': null, 'tagStates': null, 'isBulkMode': null, 'onToggleTag': null};
 1159277:                     r11[0] = r18;
~~~

#### Match 3: line 1468443 (near no nearby Original name marker)

~~~text
 1468437:                                 r6 = _closure0_slot5;
 1468438:                                 r7 = r6.checkReserved;
 1468439:                                 r7 = r7.bind(r2)(r10);
 1468440:                                 if(r7) { _fun35972_ip = 1285; continue _fun35972 }
 1468441: case 1193:
 1468442:                                 r8 = r10.length;
 1468443:                                 r7 = r6.MAX_TAG_LENGTH;
 1468444:                                 r9 = r10;
 1468445:                                 if(!(!(r8 > r7))) { _fun35972_ip = 1230; continue _fun35972 }
 1468446: case 1211:
 1468447:                                 r8 = _closure0_slot38;
 1468448:                                 r7 = r8.add;
 1468449:                                 r7 = r7.bind(r8)(r9);
 1468450:                                 _fun35972_ip = 1618; continue _fun35972;
 1468451: case 1230:
 1468452:                                 r7 = _closure0_slot7;
 1468453:                                 r7 = r7.addLogLine;
 1468454:                                 r17 = r6.MAX_TAG_LENGTH;
 1468455:                                 r6 = global;
 1468456:                                 r6 = r6.HermesInternal;
 1468457:                                 r11 = r6.concat;
 1468458:                                 r16 = ' characters and was not added';
 1468459:                                 r18 = '" is longer than ';
 1468460:                                 r20 = 'Tag "';
 1468461:                                 r19 = r10;
 1468462:                                 r6 = r21[r11](r20, r19, r18, r17, r16);
 1468463:                                 r6 = r7.bind(r2)(r6);
 1468464:                                 return r2;
 1468465: case 1285:
 1468466:                                 r6 = _closure0_slot7;
 1468467:                                 r7 = r6.addLogLine;
 1468468:                                 r6 = global;
 1468469:                                 r6 = r6.HermesInternal;
 1468470:                                 r9 = r6.concat;
 1468471:                                 r8 = '" is reserved and was not added';
 1468472:                                 r6 = 'Tag "';
 1468473:                                 r6 = r9.bind(r6)(r10, r8);
 1468474:                                 r6 = r7.bind(r2)(r6);
 1468475:                                 return r2;
 1468476: case 1329:
 1468477:                                 return r2;
 1468478: case 1331:
 1468479:                                 r7 = r5.sensor;
 1468480:                                 r6 = 'accel, grav, gyro, orient & mag';
 1468481:                                 if(!(r7 !== r6)) { _fun35972_ip = 1401; continue _fun35972 }
 1468482: case 1345:
 1468483:                                 r7 = r5.sensor;
 1468484:                                 r6 = 'barometer';
 1468485:                                 if(!(r7 !== r6)) { _fun35972_ip = 1389; continue _fun35972 }
 1468486: case 1359:
 1468487:                                 r9 = new Array(0);
 1468488:                                 r7 = r5.sensor;
 1468489:                                 r6 = 'location';
 1468490:                                 if(!(r7 === r6)) { _fun35972_ip = 1411; continue _fun35972 }
 1468491: case 1377:
 1468492:                                 r9 = ['location', 'locationnetwork', 'locationgps'];
 1468493:                                 _fun35972_ip = 1411; continue _fun35972;
 1468494: case 1389:
 1468495:                                 r9 = ['barometer'];
 1468496:                                 _fun35972_ip = 1411; continue _fun35972;
 1468497: case 1401:
 1468498:                                 r9 = ['accelerometer', 'accelerometeruncalibrated', 'gravity', 'gyroscope', 'gyroscopeuncalibrated', 'orientation', 'totalacceleration', 'magnetometer', 'magnetometeruncalibrated'];
 1468499: case 1411:
 1468500:                                 r7 = r5.sensor;
 1468501:                                 r6 = 'microphone';
 1468502:                                 if(!(r7 !== r6)) { _fun35972_ip = 1492; continue _fun35972 }
 1468503: case 1425:
 1468504:                                 r7 = global;
 1468505:                                 r8 = r7.parseInt;
 1468506:                                 r7 = r5.sampling;
 1468507:                                 r2 = undefined;
 1468508:                                 r7 = r8.bind(r2)(r7);
 1468509:                                 var _closure1_slot0 = r7;
 1468510:                                 r7 = _closure0_slot1;
 1468511:                                 r7 = r7.adjustFrequency;
 1468512:                                 r8 = r9.map;
 1468513:                                 r6 = function(a0) { // Environment: r6
 1468514:                                     r0 = {'name': null, 'sampleFrequencyMs': null};
 1468515:                                     r1 = a0;
 1468516:                                     r0[0] = r1;
 1468517:                                     r1 = _closure1_slot0;
 1468518:                                     r0[1] = r1;
 1468519:                                     return r0;
 1468520:                                 };
 1468521:                                 r6 = r8.bind(r9)(r6);
 1468522:                                 r6 = r7.bind(r2)(r6);
 1468523:                                 _fun35972_ip = 1618; continue _fun35972;
 1468524: case 1492:
 1468525:                                 r7 = r5.sampling;
 1468526:                                 r6 = 'pause';
 1468527:                                 if(!(r7 !== r6)) { _fun35972_ip = 1570; continue _fun35972 }
 1468528: case 1506:
 1468529:                                 r6 = r5.sampling;
 1468530:                                 r5 = 'resume';
 1468531:                                 if(!(r6 === r5)) { _fun35972_ip = 1618; continue _fun35972 }
 1468532: case 1520:
 1468533:                                 r3 = _closure0_slot33;
 1468534:                                 r2 = true;
 1468535:                                 if(!(r3 === r2)) { _fun35972_ip = 1618; continue _fun35972 }
 1468536: case 1530:
 1468537:                                 r2 = false;
 1468538:                                 _closure0_slot33 = r2;
 1468539:                                 r5 = _closure0_slot2;
 1468540:                                 r6 = r5.recording;
 1468541:                                 r2 = null;
 1468542:                                 if(!(r6 != r2)) { _fun35972_ip = 1618; continue _fun35972 }
 1468543: case 1552:
 1468544:                                 r6 = r5.recording;
 1468545:                                 r5 = r6.record;
 1468546:                                 r5 = r5.bind(r6)();
 1468547:                                 _fun35972_ip = 1618; continue _fun35972;
 1468548: case 1570:
 1468549:                                 r3 = _closure0_slot33;
 1468550:                                 r2 = false;
 1468551:                                 if(!(r3 === r2)) { _fun35972_ip = 1618; continue _fun35972 }
 1468552: case 1580:
 1468553:                                 r2 = true;
 1468554:                                 _closure0_slot33 = r2;
 1468555:                                 r4 = _closure0_slot2;
 1468556:                                 r5 = r4.recording;
 1468557:                                 r2 = null;
 1468558:                                 if(!(r5 != r2)) { _fun35972_ip = 1618; continue _fun35972 }
 1468559: case 1602:
 1468560:                                 r5 = r4.recording;
 1468561:                                 r4 = r5.pause;
 1468562:                                 r4 = r4.bind(r5)();
 1468563: case 1618:
~~~

#### Match 4: line 1468454 (near no nearby Original name marker)

~~~text
 1468448:                                 r7 = r8.add;
 1468449:                                 r7 = r7.bind(r8)(r9);
 1468450:                                 _fun35972_ip = 1618; continue _fun35972;
 1468451: case 1230:
 1468452:                                 r7 = _closure0_slot7;
 1468453:                                 r7 = r7.addLogLine;
 1468454:                                 r17 = r6.MAX_TAG_LENGTH;
 1468455:                                 r6 = global;
 1468456:                                 r6 = r6.HermesInternal;
 1468457:                                 r11 = r6.concat;
 1468458:                                 r16 = ' characters and was not added';
 1468459:                                 r18 = '" is longer than ';
 1468460:                                 r20 = 'Tag "';
 1468461:                                 r19 = r10;
 1468462:                                 r6 = r21[r11](r20, r19, r18, r17, r16);
 1468463:                                 r6 = r7.bind(r2)(r6);
 1468464:                                 return r2;
 1468465: case 1285:
 1468466:                                 r6 = _closure0_slot7;
 1468467:                                 r7 = r6.addLogLine;
 1468468:                                 r6 = global;
 1468469:                                 r6 = r6.HermesInternal;
 1468470:                                 r9 = r6.concat;
 1468471:                                 r8 = '" is reserved and was not added';
 1468472:                                 r6 = 'Tag "';
 1468473:                                 r6 = r9.bind(r6)(r10, r8);
 1468474:                                 r6 = r7.bind(r2)(r6);
 1468475:                                 return r2;
 1468476: case 1329:
 1468477:                                 return r2;
 1468478: case 1331:
 1468479:                                 r7 = r5.sensor;
 1468480:                                 r6 = 'accel, grav, gyro, orient & mag';
 1468481:                                 if(!(r7 !== r6)) { _fun35972_ip = 1401; continue _fun35972 }
 1468482: case 1345:
 1468483:                                 r7 = r5.sensor;
 1468484:                                 r6 = 'barometer';
 1468485:                                 if(!(r7 !== r6)) { _fun35972_ip = 1389; continue _fun35972 }
 1468486: case 1359:
 1468487:                                 r9 = new Array(0);
 1468488:                                 r7 = r5.sensor;
 1468489:                                 r6 = 'location';
 1468490:                                 if(!(r7 === r6)) { _fun35972_ip = 1411; continue _fun35972 }
 1468491: case 1377:
 1468492:                                 r9 = ['location', 'locationnetwork', 'locationgps'];
 1468493:                                 _fun35972_ip = 1411; continue _fun35972;
 1468494: case 1389:
 1468495:                                 r9 = ['barometer'];
 1468496:                                 _fun35972_ip = 1411; continue _fun35972;
 1468497: case 1401:
 1468498:                                 r9 = ['accelerometer', 'accelerometeruncalibrated', 'gravity', 'gyroscope', 'gyroscopeuncalibrated', 'orientation', 'totalacceleration', 'magnetometer', 'magnetometeruncalibrated'];
 1468499: case 1411:
 1468500:                                 r7 = r5.sensor;
 1468501:                                 r6 = 'microphone';
 1468502:                                 if(!(r7 !== r6)) { _fun35972_ip = 1492; continue _fun35972 }
 1468503: case 1425:
 1468504:                                 r7 = global;
 1468505:                                 r8 = r7.parseInt;
 1468506:                                 r7 = r5.sampling;
 1468507:                                 r2 = undefined;
 1468508:                                 r7 = r8.bind(r2)(r7);
 1468509:                                 var _closure1_slot0 = r7;
 1468510:                                 r7 = _closure0_slot1;
 1468511:                                 r7 = r7.adjustFrequency;
 1468512:                                 r8 = r9.map;
 1468513:                                 r6 = function(a0) { // Environment: r6
 1468514:                                     r0 = {'name': null, 'sampleFrequencyMs': null};
 1468515:                                     r1 = a0;
 1468516:                                     r0[0] = r1;
 1468517:                                     r1 = _closure1_slot0;
 1468518:                                     r0[1] = r1;
 1468519:                                     return r0;
 1468520:                                 };
 1468521:                                 r6 = r8.bind(r9)(r6);
 1468522:                                 r6 = r7.bind(r2)(r6);
 1468523:                                 _fun35972_ip = 1618; continue _fun35972;
 1468524: case 1492:
 1468525:                                 r7 = r5.sampling;
 1468526:                                 r6 = 'pause';
 1468527:                                 if(!(r7 !== r6)) { _fun35972_ip = 1570; continue _fun35972 }
 1468528: case 1506:
 1468529:                                 r6 = r5.sampling;
 1468530:                                 r5 = 'resume';
 1468531:                                 if(!(r6 === r5)) { _fun35972_ip = 1618; continue _fun35972 }
 1468532: case 1520:
 1468533:                                 r3 = _closure0_slot33;
 1468534:                                 r2 = true;
 1468535:                                 if(!(r3 === r2)) { _fun35972_ip = 1618; continue _fun35972 }
 1468536: case 1530:
 1468537:                                 r2 = false;
 1468538:                                 _closure0_slot33 = r2;
 1468539:                                 r5 = _closure0_slot2;
 1468540:                                 r6 = r5.recording;
 1468541:                                 r2 = null;
 1468542:                                 if(!(r6 != r2)) { _fun35972_ip = 1618; continue _fun35972 }
 1468543: case 1552:
 1468544:                                 r6 = r5.recording;
 1468545:                                 r5 = r6.record;
 1468546:                                 r5 = r5.bind(r6)();
 1468547:                                 _fun35972_ip = 1618; continue _fun35972;
 1468548: case 1570:
 1468549:                                 r3 = _closure0_slot33;
 1468550:                                 r2 = false;
 1468551:                                 if(!(r3 === r2)) { _fun35972_ip = 1618; continue _fun35972 }
 1468552: case 1580:
 1468553:                                 r2 = true;
 1468554:                                 _closure0_slot33 = r2;
 1468555:                                 r4 = _closure0_slot2;
 1468556:                                 r5 = r4.recording;
 1468557:                                 r2 = null;
 1468558:                                 if(!(r5 != r2)) { _fun35972_ip = 1618; continue _fun35972 }
 1468559: case 1602:
 1468560:                                 r5 = r4.recording;
 1468561:                                 r4 = r5.pause;
 1468562:                                 r4 = r4.bind(r5)();
 1468563: case 1618:
 1468564:                                 r2 = undefined;
 1468565:                                 return r2;
 1468566:                             }
 1468567:                         };
 1468568:                         r4 = r5.bind(r6)(r4);
 1468569: case 184:
 1468570:                         r2 = undefined;
 1468571:                         return r2;
 1468572: case 188:
 1468573:                         r2 = undefined;
 1468574:                         return r2;
~~~

### Anchor: checkReserved
Occurrences: 7

First source locations: 684449, 684484, 1159160, 1159556, 1159695, 1468438, 1522576

#### Match 1: line 684449 (near checkReserved (line 684449))

~~~text
  684443:                 r0 = _closure0_slot29;
  684444:                 return r0;
  684445:             };
  684446:             r18[1] = r17;
  684447:             r17 = 'MAX_TAG_LENGTH';
  684448:             r17 = r19.bind(r20)(r6, r17, r18);
  684449:             r17 = function(a0) { // Original name: checkReserved
  684450:                 _fun15483: for(var _fun15483_ip = 0; ; ) switch(_fun15483_ip) {
  684451: case 0:
  684452:                     r3 = a0;
  684453:                     r2 = r3.startsWith;
  684454:                     r1 = 'studyName:';
  684455:                     r1 = r2.bind(r3)(r1);
  684456:                     if(r1) { _fun15483_ip = 28; continue _fun15483 }
  684457: case 20:
  684458:                     r2 = 'To Upload';
  684459:                     r1 = r3 === r2;
  684460: case 28:
  684461:                     if(r1) { _fun15483_ip = 39; continue _fun15483 }
  684462: case 31:
  684463:                     r2 = 'Uploaded';
  684464:                     r1 = r3 === r2;
  684465: case 39:
  684466:                     if(r1) { _fun15483_ip = 50; continue _fun15483 }
  684467: case 42:
  684468:                     r2 = 'Story';
  684469:                     r1 = r3 === r2;
  684470: case 50:
  684471:                     if(r1) { _fun15483_ip = 61; continue _fun15483 }
  684472: case 53:
  684473:                     r2 = 'Stream';
  684474:                     r1 = r3 === r2;
  684475: case 61:
  684476:                     if(r1) { _fun15483_ip = 72; continue _fun15483 }
  684477: case 64:
  684478:                     r2 = 'Result';
  684479:                     r1 = r3 === r2;
  684480: case 72:
  684481:                     return r1;
  684482:                 }
  684483:             };
  684484:             r6['checkReserved'] = r17;
  684485:             r17 = async function(a0, a1) { // Original name: writeTagsCsv, environment: r4
  684486:                 r0 = undefined;
  684487:                 r1 = undefined;
  684488:                 r1 = arguments;
  684489:                 r4 = r1;
  684490:                 r3 = makeAsyncIterator;
  684491:                 r2 = function* (a0, a1) { // Original name: ?anon_2_writeTagsCsv, environment: r1
  684492:                     r2 = a0;
  684493:                     var _closure1_slot0 = r2;
  684494:                     r2 = a1;
  684495:                     var _closure1_slot1 = r2;
  684496:                     r0 = 0;
  684497:                     var _closure1_slot4 = r0;
  684498:                     var _closure1_slot3 = r0;
  684499:                     r1 = function* (a0, a1) { // Original name: ?anon_2_writeTagsCsv, environment: r1
  684500:                         _fun32832: for(var _fun32832_ip = 0; ; ) switch(_fun32832_ip) {
  684501: case 0:
  684502:                             r0 = _closure1_slot3;
  684503:                             r2 = r0;
  684504:                             r4 = 2;
  684505:                             if(!(r0 !== r4)) { _fun32832_ip = 375; continue _fun32832 }
  684506: case 20:
  684507:                             r0 = a1;
  684508:                             r3 = a0;
  684509:                             r5 = r2;
  684510:                             r6 = 3;
  684511:                             if(!(r5 !== r6)) { _fun32832_ip = 338; continue _fun32832 }
  684512: case 39: // try_start_0
  684513:                             r2 = r4;
  684514:                             _closure1_slot3 = r4;
  684515:                             r5 = _closure1_slot4;
  684516:                             r8 = 0;
  684517:                             if(!(r8 !== r5)) { _fun32832_ip = 95; continue _fun32832 }
  684518: case 56:
  684519:                             r5 = 1;
  684520:                             if(!(r3 !== r5)) { _fun32832_ip = 86; continue _fun32832 }
  684521: case 63:
  684522:                             if(!(r3 === r4)) { _fun32832_ip = 173; continue _fun32832 }
  684523: case 67:
  684524:                             r2 = r6;
  684525:                             _closure1_slot3 = r6;
  684526: case 74: // try_end0
  684527:                             r5 = {'value': null, 'done': true};
  684528:                             r5[0] = r0;
  684529:                             return r5;
  684530: case 86: // try_start_1
  684531:                             r2 = r6;
  684532:                             _closure1_slot3 = r6;
  684533:                             throw r0;
  684534: case 95:
  684535:                             r5 = 1;
  684536:                             if(!(r3 !== r5)) { _fun32832_ip = 318; continue _fun32832 }
  684537: case 105:
  684538:                             if(!(r3 !== r4)) { _fun32832_ip = 299; continue _fun32832 }
  684539: case 112:
  684540:                             r7 = _closure1_slot0;
  684541:                             r13 = _closure1_slot1;
  684542:                             r9 = r7.tags;
  684543:                             var _closure1_slot2 = r9;
  684544:                             r7 = null;
  684545:                             if(!(r9 == r7)) { _fun32832_ip = 143; continue _fun32832 }
  684546: case 135:
  684547:                             r7 = new Array(0);
  684548:                             _closure1_slot2 = r7;
  684549: case 143:
  684550:                             r10 = _closure1_slot2;
  684551:                             r9 = r10.filter;
  684552:                             r7 = undefined;
  684553:                             r7 = function(a0) { // Environment: r7
  684554:                                 _fun36624: for(var _fun36624_ip = 0; ; ) switch(_fun36624_ip) {
  684555: case 0:
  684556:                                     r3 = a0;
  684557:                                     r2 = r3.startsWith;
  684558:                                     r1 = 'studyName:';
  684559:                                     r1 = r2.bind(r3)(r1);
  684560:                                     if(r1) { _fun36624_ip = 28; continue _fun36624 }
  684561: case 20:
  684562:                                     r2 = 'To Upload';
  684563:                                     r1 = r3 === r2;
  684564: case 28:
  684565:                                     if(r1) { _fun36624_ip = 39; continue _fun36624 }
  684566: case 31:
  684567:                                     r2 = 'Uploaded';
  684568:                                     r1 = r3 === r2;
  684569: case 39:
~~~

#### Match 2: line 684484 (near checkReserved (line 684449))

~~~text
  684478:                     r2 = 'Result';
  684479:                     r1 = r3 === r2;
  684480: case 72:
  684481:                     return r1;
  684482:                 }
  684483:             };
  684484:             r6['checkReserved'] = r17;
  684485:             r17 = async function(a0, a1) { // Original name: writeTagsCsv, environment: r4
  684486:                 r0 = undefined;
  684487:                 r1 = undefined;
  684488:                 r1 = arguments;
  684489:                 r4 = r1;
  684490:                 r3 = makeAsyncIterator;
  684491:                 r2 = function* (a0, a1) { // Original name: ?anon_2_writeTagsCsv, environment: r1
  684492:                     r2 = a0;
  684493:                     var _closure1_slot0 = r2;
  684494:                     r2 = a1;
  684495:                     var _closure1_slot1 = r2;
  684496:                     r0 = 0;
  684497:                     var _closure1_slot4 = r0;
  684498:                     var _closure1_slot3 = r0;
  684499:                     r1 = function* (a0, a1) { // Original name: ?anon_2_writeTagsCsv, environment: r1
  684500:                         _fun32832: for(var _fun32832_ip = 0; ; ) switch(_fun32832_ip) {
  684501: case 0:
  684502:                             r0 = _closure1_slot3;
  684503:                             r2 = r0;
  684504:                             r4 = 2;
  684505:                             if(!(r0 !== r4)) { _fun32832_ip = 375; continue _fun32832 }
  684506: case 20:
  684507:                             r0 = a1;
  684508:                             r3 = a0;
  684509:                             r5 = r2;
  684510:                             r6 = 3;
  684511:                             if(!(r5 !== r6)) { _fun32832_ip = 338; continue _fun32832 }
  684512: case 39: // try_start_0
  684513:                             r2 = r4;
  684514:                             _closure1_slot3 = r4;
  684515:                             r5 = _closure1_slot4;
  684516:                             r8 = 0;
  684517:                             if(!(r8 !== r5)) { _fun32832_ip = 95; continue _fun32832 }
  684518: case 56:
  684519:                             r5 = 1;
  684520:                             if(!(r3 !== r5)) { _fun32832_ip = 86; continue _fun32832 }
  684521: case 63:
  684522:                             if(!(r3 === r4)) { _fun32832_ip = 173; continue _fun32832 }
  684523: case 67:
  684524:                             r2 = r6;
  684525:                             _closure1_slot3 = r6;
  684526: case 74: // try_end0
  684527:                             r5 = {'value': null, 'done': true};
  684528:                             r5[0] = r0;
  684529:                             return r5;
  684530: case 86: // try_start_1
  684531:                             r2 = r6;
  684532:                             _closure1_slot3 = r6;
  684533:                             throw r0;
  684534: case 95:
  684535:                             r5 = 1;
  684536:                             if(!(r3 !== r5)) { _fun32832_ip = 318; continue _fun32832 }
  684537: case 105:
  684538:                             if(!(r3 !== r4)) { _fun32832_ip = 299; continue _fun32832 }
  684539: case 112:
  684540:                             r7 = _closure1_slot0;
  684541:                             r13 = _closure1_slot1;
  684542:                             r9 = r7.tags;
  684543:                             var _closure1_slot2 = r9;
  684544:                             r7 = null;
  684545:                             if(!(r9 == r7)) { _fun32832_ip = 143; continue _fun32832 }
  684546: case 135:
  684547:                             r7 = new Array(0);
  684548:                             _closure1_slot2 = r7;
  684549: case 143:
  684550:                             r10 = _closure1_slot2;
  684551:                             r9 = r10.filter;
  684552:                             r7 = undefined;
  684553:                             r7 = function(a0) { // Environment: r7
  684554:                                 _fun36624: for(var _fun36624_ip = 0; ; ) switch(_fun36624_ip) {
  684555: case 0:
  684556:                                     r3 = a0;
  684557:                                     r2 = r3.startsWith;
  684558:                                     r1 = 'studyName:';
  684559:                                     r1 = r2.bind(r3)(r1);
  684560:                                     if(r1) { _fun36624_ip = 28; continue _fun36624 }
  684561: case 20:
  684562:                                     r2 = 'To Upload';
  684563:                                     r1 = r3 === r2;
  684564: case 28:
  684565:                                     if(r1) { _fun36624_ip = 39; continue _fun36624 }
  684566: case 31:
  684567:                                     r2 = 'Uploaded';
  684568:                                     r1 = r3 === r2;
  684569: case 39:
  684570:                                     if(r1) { _fun36624_ip = 50; continue _fun36624 }
  684571: case 42:
  684572:                                     r2 = 'Story';
  684573:                                     r1 = r3 === r2;
  684574: case 50:
  684575:                                     if(r1) { _fun36624_ip = 61; continue _fun36624 }
  684576: case 53:
  684577:                                     r2 = 'Stream';
  684578:                                     r1 = r3 === r2;
  684579: case 61:
  684580:                                     if(r1) { _fun36624_ip = 72; continue _fun36624 }
  684581: case 64:
  684582:                                     r2 = 'Result';
  684583:                                     r1 = r3 === r2;
  684584: case 72:
  684585:                                     r0 = !r1;
  684586:                                     return r0;
  684587:                                 }
  684588:                             };
  684589:                             r12 = r9.bind(r10)(r7);
  684590:                             r7 = r12.length;
  684591:                             if(!(!(r7 > r8))) { _fun32832_ip = 192; continue _fun32832 }
  684592: case 173:
  684593:                             r2 = r6;
  684594:                             _closure1_slot3 = r6;
  684595: case 180: // try_end1
  684596:                             r7 = {'value': undefined, 'done': true};
  684597:                             return r7;
  684598: case 192: // try_start_2
  684599:                             r7 = _closure0_slot16;
  684600:                             r7 = r7.default;
  684601:                             r11 = r7.fs;
  684602:                             r10 = r11.writeFile;
  684603:                             r7 = global;
  684604:                             r7 = r7.HermesInternal;
~~~

#### Match 3: line 1159160 (near onPress (line 1159143))

~~~text
 1159154:                             r2 = _closure1_slot8;
 1159155:                             r6 = r2.length;
 1159156:                             r4 = _closure0_slot8;
 1159157:                             r5 = r4.MAX_TAG_LENGTH;
 1159158:                             if(!(!(r6 > r5))) { _fun28689_ip = 173; continue _fun28689 }
 1159159: case 60:
 1159160:                             r5 = r4.checkReserved;
 1159161:                             r4 = _closure1_slot8;
 1159162:                             r1 = undefined;
 1159163:                             r4 = r5.bind(r1)(r4);
 1159164:                             if(r4) { _fun28689_ip = 109; continue _fun28689 }
 1159165: case 80:
 1159166:                             r5 = _closure1_slot4;
 1159167:                             r4 = function(a0) { // Environment: r3
 1159168:                                 r1 = a0;
 1159169:                                 var _closure2_slot0 = r1;
 1159170:                                 r3 = _closure1_slot2;
 1159171:                                 r2 = r3.forEach;
 1159172:                                 r1 = function(a0) { // Environment: r0
 1159173:                                     _fun37789: for(var _fun37789_ip = 0; ; ) switch(_fun37789_ip) {
 1159174: case 0:
 1159175:                                         r7 = a0;
 1159176:                                         r3 = _closure0_slot2;
 1159177:                                         r6 = r3.getRecording;
 1159178:                                         r5 = _closure2_slot0;
 1159179:                                         r1 = undefined;
 1159180:                                         r9 = r6.bind(r1)(r5, r7);
 1159181:                                         r10 = r9.tags;
 1159182:                                         r2 = null;
 1159183:                                         r2 = r10 == r2;
 1159184:                                         r5 = undefined;
 1159185:                                         if(r2) { _fun37789_ip = 64; continue _fun37789 }
 1159186: case 47:
 1159187:                                         r8 = r10.includes;
 1159188:                                         r6 = _closure1_slot8;
 1159189:                                         r5 = r8.bind(r10)(r6);
 1159190: case 64:
 1159191:                                         if(r5) { _fun37789_ip = 146; continue _fun37789 }
 1159192: case 67:
 1159193:                                         r5 = r9.tags;
 1159194:                                         if(r5) { _fun37789_ip = 79; continue _fun37789 }
 1159195: case 75:
 1159196:                                         r5 = new Array(0);
 1159197: case 79:
 1159198:                                         r8 = new Array(1);
 1159199:                                         r11 = 0;
 1159200:                                         r13 = r8;
 1159201:                                         r12 = r5;
 1159202:                                         r0 = arraySpread(r14, r13, r12);
 1159203:                                         r5 = _closure1_slot8;
 1159204:                                         r8[0] = r5;
 1159205:                                         r6 = r3.updateRecording;
 1159206:                                         r5 = _closure2_slot0;
 1159207:                                         r3 = {};
 1159208:                                         r13 = r3;
 1159209:                                         r12 = r9;
 1159210:                                         r9 = copyDataProperties(r14, r13);
 1159211:                                         r3['tags'] = r8;
 1159212:                                         r3 = r6.bind(r1)(r5, r7, r3);
 1159213:                                         _closure2_slot0 = r3;
 1159214: case 146:
 1159215:                                         return r1;
 1159216:                                     }
 1159217:                                 };
 1159218:                                 r1 = r2.bind(r3)(r1);
 1159219:                                 r0 = _closure2_slot0;
 1159220:                                 return r0;
 1159221:                             };
 1159222:                             r4 = r5.bind(r1)(r4);
 1159223:                             r4 = _closure1_slot9;
 1159224:                             r3 = '';
 1159225:                             r3 = r4.bind(r1)(r3);
 1159226:                             return r1;
 1159227: case 109:
 1159228:                             r3 = _closure0_slot1;
 1159229:                             r6 = r3.Alert;
 1159230:                             r5 = r6.alert;
 1159231:                             r3 = _closure0_slot5;
 1159232:                             r8 = r3.i18n;
 1159233:                             r7 = r8.t;
 1159234:                             r4 = 'tagsScreen.invalidTag';
 1159235:                             r4 = r7.bind(r8)(r4);
 1159236:                             r8 = r3.i18n;
 1159237:                             r7 = r8.t;
 1159238:                             r3 = 'tagsScreen.invalidTagMessage';
 1159239:                             r3 = r7.bind(r8)(r3);
 1159240:                             r3 = r5.bind(r6)(r4, r3);
 1159241:                             return r1;
 1159242: case 173:
 1159243:                             r3 = _closure0_slot1;
 1159244:                             r5 = r3.Alert;
 1159245:                             r4 = r5.alert;
 1159246:                             r2 = _closure0_slot5;
 1159247:                             r7 = r2.i18n;
 1159248:                             r6 = r7.t;
 1159249:                             r3 = 'tagsScreen.tagTooLong';
 1159250:                             r3 = r6.bind(r7)(r3);
 1159251:                             r7 = r2.i18n;
 1159252:                             r6 = r7.t;
 1159253:                             r2 = 'tagsScreen.tagTooLongMessage';
 1159254:                             r2 = r6.bind(r7)(r2);
 1159255:                             r2 = r4.bind(r5)(r3, r2);
 1159256:                             r1 = undefined;
 1159257:                             return r1;
 1159258: case 239:
 1159259:                             r1 = undefined;
 1159260:                             return r1;
 1159261:                         }
 1159262:                     };
 1159263:                     r21[3] = r24;
 1159264:                     r21 = r23.bind(r2)(r22, r21);
 1159265:                     r13[1] = r21;
 1159266:                     r13 = r20.bind(r2)(r19, r13);
 1159267:                     r10[2] = r13;
 1159268:                     r20 = r12.jsx;
 1159269:                     r13 = _closure0_slot6;
 1159270:                     r19 = r13.Divider;
 1159271:                     r13 = {};
 1159272:                     r13 = r20.bind(r2)(r19, r13);
 1159273:                     r10[3] = r13;
 1159274:                     r13 = r12.jsx;
 1159275:                     r12 = _closure0_slot12;
 1159276:                     r11 = {'accentColor': null, 'allTags': null, 'selectedTags': null, 'tagStates': null, 'isBulkMode': null, 'onToggleTag': null};
 1159277:                     r11[0] = r18;
 1159278:                     r11[1] = r17;
 1159279:                     r17 = null;
 1159280:                     if(r15) { _fun18586_ip = 917; continue _fun18586 }
~~~

#### Match 4: line 1159556 (near TagView (line 1159538))

~~~text
 1159550:                     var _closure1_slot3 = r3;
 1159551:                     r6 = r2.accentColor;
 1159552:                     var _closure1_slot4 = r6;
 1159553:                     r3 = r4.filter;
 1159554:                     r2 = function(a0) { // Environment: r5
 1159555:                         r1 = _closure0_slot8;
 1159556:                         r2 = r1.checkReserved;
 1159557:                         r0 = undefined;
 1159558:                         r1 = a0;
 1159559:                         r1 = r2.bind(r0)(r1);
 1159560:                         r0 = !r1;
 1159561:                         return r0;
 1159562:                     };
 1159563:                     r11 = r3.bind(r4)(r2);
 1159564:                     r2 = r11.length;
 1159565:                     r0 = 0;
 1159566:                     if(!(r2 !== r0)) { _fun18587_ip = 244; continue _fun18587 }
 1159567: case 93:
 1159568:                     r9 = _closure0_slot10;
 1159569:                     r4 = r9.jsxs;
 1159570:                     r2 = _closure0_slot1;
 1159571:                     r3 = r2.View;
 1159572:                     r2 = {'style': null, 'children': null};
 1159573:                     r10 = {'flexDirection': 'row', 'justifyContent': 'center', 'marginTop': 20, 'marginHorizontal': 20, 'flexWrap': 'wrap', 'alignItems': 'center'};
 1159574:                     r2[0] = r10;
 1159575:                     r10 = r11.map;
 1159576:                     r7 = function(a0, a1) { // Environment: r7
 1159577:                         _fun28692: for(var _fun28692_ip = 0; ; ) switch(_fun28692_ip) {
 1159578: case 0:
 1159579:                             r8 = a0;
 1159580:                             var _closure2_slot0 = r8;
 1159581:                             r4 = _closure0_slot10;
 1159582:                             r5 = r4.jsx;
 1159583:                             r4 = _closure0_slot13;
 1159584:                             r3 = {'text': null, 'onToggle': null, 'enabled': null, 'state': null, 'accentColor': null};
 1159585:                             r3[0] = r8;
 1159586:                             r2 = function() { // Original name: onToggle, environment: r2
 1159587:                                 r2 = _closure1_slot3;
 1159588:                                 r1 = _closure2_slot0;
 1159589:                                 r0 = undefined;
 1159590:                                 r1 = r2.bind(r0)(r1);
 1159591:                                 return r1;
 1159592:                             };
 1159593:                             r3[1] = r2;
 1159594:                             r2 = _closure1_slot2;
 1159595:                             r0 = undefined;
 1159596:                             r7 = undefined;
 1159597:                             if(r2) { _fun28692_ip = 87; continue _fun28692 }
 1159598: case 59:
 1159599:                             r11 = _closure1_slot0;
 1159600:                             r1 = null;
 1159601:                             r1 = r11 == r1;
 1159602:                             r9 = undefined;
 1159603:                             if(r1) { _fun28692_ip = 84; continue _fun28692 }
 1159604: case 74:
 1159605:                             r10 = r11.includes;
 1159606:                             r9 = r10.bind(r11)(r8);
 1159607: case 84:
 1159608:                             r7 = r9;
 1159609: case 87:
 1159610:                             r3[2] = r7;
 1159611:                             r7 = undefined;
 1159612:                             if(!r2) { _fun28692_ip = 114; continue _fun28692 }
 1159613: case 96:
 1159614:                             r2 = _closure1_slot1;
 1159615:                             r2 = r2[r8];
 1159616:                             if(r2) { _fun28692_ip = 111; continue _fun28692 }
 1159617: case 107:
 1159618:                             r2 = 'none';
 1159619: case 111:
 1159620:                             r7 = r2;
 1159621: case 114:
 1159622:                             r2 = a1;
 1159623:                             r3[3] = r7;
 1159624:                             r6 = _closure1_slot4;
 1159625:                             r3[4] = r6;
 1159626:                             r2 = r5.bind(r0)(r4, r3, r2);
 1159627:                             return r2;
 1159628:                         }
 1159629:                     };
 1159630:                     r10 = r10.bind(r11)(r7);
 1159631:                     r7 = new Array(2);
 1159632:                     r7[0] = r10;
 1159633:                     r10 = r9.jsx;
 1159634:                     r9 = _closure0_slot7;
 1159635:                     r9 = r9.TipFootnote;
 1159636:                     r11 = _closure0_slot5;
 1159637:                     r13 = r11.i18n;
 1159638:                     r12 = r13.t;
 1159639:                     if(r8) { _fun18587_ip = 197; continue _fun18587 }
 1159640: case 186:
 1159641:                     r8 = 'tagsScreen.singleModeTip';
 1159642:                     r11 = r12.bind(r13)(r8);
 1159643:                     _fun18587_ip = 206; continue _fun18587;
 1159644: case 197:
 1159645:                     r8 = 'tagsScreen.bulkModeTip';
 1159646:                     r11 = r12.bind(r13)(r8);
 1159647: case 206:
 1159648:                     r8 = {'hideDivider': true, 'marginTop': 10, 'text': null};
 1159649:                     r8[2] = r11;
 1159650:                     r1 = undefined;
 1159651:                     r8 = r10.bind(r1)(r9, r8);
 1159652:                     r7[1] = r8;
 1159653:                     r2[1] = r7;
 1159654:                     r2 = r4.bind(r1)(r3, r2);
 1159655:                     return r2;
 1159656: case 244:
 1159657:                     r2 = _closure0_slot10;
 1159658:                     r4 = r2.jsx;
 1159659:                     r2 = _closure0_slot8;
 1159660:                     r3 = r2.ZeroState;
 1159661:                     r2 = {'iconName': 'pricetags', 'title': null, 'subtitle': null, 'accentColor': null, 'additionalStyles': null};
 1159662:                     r7 = _closure0_slot5;
 1159663:                     r10 = r7.i18n;
 1159664:                     r9 = r10.t;
 1159665:                     r8 = 'tagsScreen.noTags';
 1159666:                     r8 = r9.bind(r10)(r8);
 1159667:                     r2[1] = r8;
 1159668:                     r9 = r7.i18n;
 1159669:                     r8 = r9.t;
 1159670:                     r7 = 'tagsScreen.noTagsSubtitle';
 1159671:                     r7 = r8.bind(r9)(r7);
 1159672:                     r2[2] = r7;
 1159673:                     r2[3] = r6;
 1159674:                     r5 = _closure0_slot14;
 1159675:                     r5 = r5.nullTags;
 1159676:                     r2[4] = r5;
~~~

#### Match 5: line 1159695 (near Tag (line 1159683))

~~~text
 1159689:                     r15 = r4.enabled;
 1159690:                     r14 = r4.accentColor;
 1159691:                     r18 = r4.state;
 1159692:                     r9 = r4.iconColor;
 1159693:                     r10 = r4.textColor;
 1159694:                     r4 = _closure0_slot8;
 1159695:                     r4 = r4.checkReserved;
 1159696:                     r3 = undefined;
 1159697:                     r4 = r4.bind(r3)(r17);
 1159698:                     if(r4) { _fun18588_ip = 517; continue _fun18588 }
 1159699: case 67:
 1159700:                     r4 = _closure0_slot4;
 1159701:                     r5 = r4.default;
 1159702:                     r6 = r5.lightgrey1;
 1159703:                     if(r9) { _fun18588_ip = 96; continue _fun18588 }
 1159704: case 85:
 1159705:                     r5 = r4.default;
 1159706:                     r9 = r5.lightgrey5;
 1159707: case 96:
 1159708:                     if(r10) { _fun18588_ip = 110; continue _fun18588 }
 1159709: case 99:
 1159710:                     r5 = r4.default;
 1159711:                     r10 = r5.lightgrey5;
 1159712: case 110:
 1159713:                     r8 = 'solid';
 1159714:                     r16 = 'checkmark-circle';
 1159715:                     r5 = 'full';
 1159716:                     r19 = r10;
 1159717:                     r22 = r9;
 1159718:                     r11 = r8;
 1159719:                     r12 = r6;
 1159720:                     r0 = 0;
 1159721:                     r13 = r14;
 1159722:                     r21 = r16;
 1159723:                     if(!(r18 !== r5)) { _fun18588_ip = 261; continue _fun18588 }
 1159724: case 146:
 1159725:                     r11 = 'dashed';
 1159726:                     r0 = 2;
 1159727:                     r13 = 'transparent';
 1159728:                     r21 = 'ellipse-outline';
 1159729:                     r5 = 'partial';
 1159730:                     r19 = r14;
 1159731:                     r22 = r19;
 1159732:                     r12 = r22;
 1159733:                     if(!(r18 !== r5)) { _fun18588_ip = 261; continue _fun18588 }
 1159734: case 178:
 1159735:                     r5 = 'none';
 1159736:                     if(!(r18 !== r5)) { _fun18588_ip = 232; continue _fun18588 }
 1159737: case 186:
 1159738:                     r5 = 'add-circle-sharp';
 1159739:                     if(!r15) { _fun18588_ip = 196; continue _fun18588 }
 1159740: case 193:
 1159741:                     r5 = r16;
 1159742: case 196:
 1159743:                     if(r15) { _fun18588_ip = 210; continue _fun18588 }
 1159744: case 199:
 1159745:                     r15 = r4.default;
 1159746:                     r14 = r15.lightgrey1;
 1159747: case 210:
 1159748:                     r13 = r14;
 1159749:                     r19 = r10;
 1159750:                     r22 = r9;
 1159751:                     r11 = r8;
 1159752:                     r12 = r6;
 1159753:                     r0 = 0;
 1159754:                     r21 = r5;
 1159755:                     _fun18588_ip = 261; continue _fun18588;
 1159756: case 232:
 1159757:                     r4 = r4.default;
 1159758:                     r13 = r4.lightgrey1;
 1159759:                     r21 = 'add-circle-sharp';
 1159760:                     r19 = r10;
 1159761:                     r22 = r9;
 1159762:                     r11 = r8;
 1159763:                     r12 = r6;
 1159764:                     r0 = 0;
 1159765: case 261:
 1159766:                     r15 = _closure0_slot10;
 1159767:                     r6 = r15.jsx;
 1159768:                     r14 = _closure0_slot1;
 1159769:                     r5 = r14.TouchableOpacity;
 1159770:                     r4 = {'onPress': null, 'children': null};
 1159771:                     r4[0] = r7;
 1159772:                     r9 = r15.jsx;
 1159773:                     r8 = r14.View;
 1159774:                     r7 = {'style': null, 'children': null};
 1159775:                     r10 = {'backgroundColor': null, 'borderRadius': 1000, 'paddingHorizontal': 15, 'paddingVertical': 5, 'marginHorizontal': 5, 'marginVertical': 5, 'borderWidth': null, 'borderColor': null, 'borderStyle': null};
 1159776:                     r10[0] = r13;
 1159777:                     r10[6] = r0;
 1159778:                     r10[7] = r12;
 1159779:                     r10[8] = r11;
 1159780:                     r7[0] = r10;
 1159781:                     r12 = r15.jsxs;
 1159782:                     r11 = r14.View;
 1159783:                     r10 = {'style': null, 'children': null};
 1159784:                     r13 = {'flexDirection': 'row', 'alignItems': 'center'};
 1159785:                     r10[0] = r13;
 1159786:                     r18 = r15.jsx;
 1159787:                     r13 = _closure0_slot3;
 1159788:                     r16 = r13.default;
 1159789:                     r13 = {'name': null, 'size': 18, 'style': null};
 1159790:                     r13[0] = r21;
 1159791:                     r21 = {'color': null, 'padding': 5, 'paddingLeft': 0};
 1159792:                     r21[0] = r22;
 1159793:                     r13[2] = r21;
 1159794:                     r16 = r18.bind(r3)(r16, r13);
 1159795:                     r13 = new Array(2);
 1159796:                     r13[0] = r16;
 1159797:                     r16 = r15.jsx;
 1159798:                     r15 = r14.Text;
 1159799:                     r14 = {'style': null, 'children': null};
 1159800:                     r18 = {};
 1159801:                     r20 = _closure0_slot14;
 1159802:                     r26 = r20.tagText;
 1159803:                     r27 = r18;
 1159804:                     r20 = copyDataProperties(r28, r27);
 1159805:                     r18['color'] = r19;
 1159806:                     r14[0] = r18;
 1159807:                     r14[1] = r17;
 1159808:                     r14 = r16.bind(r3)(r15, r14);
 1159809:                     r13[1] = r14;
 1159810:                     r10[1] = r13;
 1159811:                     r10 = r12.bind(r3)(r11, r10);
 1159812:                     r7[1] = r10;
 1159813:                     r7 = r9.bind(r3)(r8, r7);
 1159814:                     r4[1] = r7;
 1159815:                     r4 = r6.bind(r3)(r5, r4);
~~~

### Anchor: selectedTags
Occurrences: 5

First source locations: 1156671, 1157515, 1157517, 1159276, 1159543

#### Match 1: line 1156671 (near ?anon_0_ (line 1156440))

~~~text
 1156665:                     r5 = r9.Fragment;
 1156666:                     r4 = {'children': null};
 1156667:                     r11 = r11.renderIf;
 1156668:                     r1 = !r12;
 1156669:                     r13 = r9.jsx;
 1156670:                     r12 = _closure0_slot29;
 1156671:                     r9 = {'accentColor': null, 'showActionSheetWithOptions': null, 'sort': null, 'setSort': null, 'allTags': null, 'selectedTags': null, 'setSelectedTags': null, 'navigation': null};
 1156672:                     r9[0] = r7;
 1156673:                     r9[1] = r20;
 1156674:                     r9[2] = r19;
 1156675:                     r9[3] = r18;
 1156676:                     r9[4] = r17;
 1156677:                     r9[5] = r16;
 1156678:                     r9[6] = r15;
 1156679:                     r9[7] = r14;
 1156680:                     r9 = r13.bind(r2)(r12, r9);
 1156681:                     r11 = r11.bind(r2)(r1, r9);
 1156682:                     r9 = new Array(2);
 1156683:                     r9[0] = r11;
 1156684:                     r9[1] = r10;
 1156685:                     r4[0] = r9;
 1156686:                     r4 = r6.bind(r2)(r5, r4);
 1156687:                     return r4;
 1156688: case 1552:
 1156689:                     r4 = _closure0_slot20;
 1156690:                     r6 = r4.jsx;
 1156691:                     r4 = _closure0_slot13;
 1156692:                     r5 = r4.ZeroState;
 1156693:                     r4 = {'iconName': 'list', 'title': null, 'subtitle': null, 'accentColor': null};
 1156694:                     r8 = _closure0_slot16;
 1156695:                     r11 = r8.i18n;
 1156696:                     r10 = r11.t;
 1156697:                     r9 = 'recordings.noRecordings';
~~~

#### Match 2: line 1157515 (near SortByView (line 1157505))

~~~text
 1157509:                     r7 = r6.showActionSheetWithOptions;
 1157510:                     var _closure1_slot0 = r7;
 1157511:                     r32 = r6.sort;
 1157512:                     r7 = r6.setSort;
 1157513:                     var _closure1_slot1 = r7;
 1157514:                     r16 = r6.allTags;
 1157515:                     r19 = r6.selectedTags;
 1157516:                     var _closure1_slot2 = r19;
 1157517:                     r7 = r6.setSelectedTags;
 1157518:                     var _closure1_slot3 = r7;
 1157519:                     r22 = r6.accentColor;
 1157520:                     var _closure1_slot4 = r22;
 1157521:                     r6 = r6.navigation;
 1157522:                     var _closure1_slot5 = r6;
 1157523:                     r4 = undefined;
 1157524:                     var _closure1_slot6 = r4;
 1157525:                     var _closure1_slot7 = r4;
 1157526:                     var _closure1_slot8 = r4;
 1157527:                     r6 = _closure0_slot12;
 1157528:                     r6 = r6.useStore;
 1157529:                     r8 = r6.bind(r4)();
 1157530:                     r7 = r8;
 1157531:                     r6 = r7[Symbol.iterator];
 1157532:                     r7 = r6().next;
 1157533:                     r7 = r7().value;
 1157534:                     r8 = r6;
 1157535:                     r3 = r8 === r4;
 1157536:                     r9 = undefined;
 1157537:                     if(r3) { _fun18573_ip = 132; continue _fun18573 }
 1157538: case 129:
 1157539:                     r9 = r7;
 1157540: case 132:
 1157541:                     _closure1_slot6 = r9;
~~~

#### Match 3: line 1157517 (near SortByView (line 1157505))

~~~text
 1157511:                     r32 = r6.sort;
 1157512:                     r7 = r6.setSort;
 1157513:                     var _closure1_slot1 = r7;
 1157514:                     r16 = r6.allTags;
 1157515:                     r19 = r6.selectedTags;
 1157516:                     var _closure1_slot2 = r19;
 1157517:                     r7 = r6.setSelectedTags;
 1157518:                     var _closure1_slot3 = r7;
 1157519:                     r22 = r6.accentColor;
 1157520:                     var _closure1_slot4 = r22;
 1157521:                     r6 = r6.navigation;
 1157522:                     var _closure1_slot5 = r6;
 1157523:                     r4 = undefined;
 1157524:                     var _closure1_slot6 = r4;
 1157525:                     var _closure1_slot7 = r4;
 1157526:                     var _closure1_slot8 = r4;
 1157527:                     r6 = _closure0_slot12;
 1157528:                     r6 = r6.useStore;
 1157529:                     r8 = r6.bind(r4)();
 1157530:                     r7 = r8;
 1157531:                     r6 = r7[Symbol.iterator];
 1157532:                     r7 = r6().next;
 1157533:                     r7 = r7().value;
 1157534:                     r8 = r6;
 1157535:                     r3 = r8 === r4;
 1157536:                     r9 = undefined;
 1157537:                     if(r3) { _fun18573_ip = 132; continue _fun18573 }
 1157538: case 129:
 1157539:                     r9 = r7;
 1157540: case 132:
 1157541:                     _closure1_slot6 = r9;
 1157542:                     if(r3) { _fun18573_ip = 142; continue _fun18573 }
 1157543: case 139:
~~~

#### Match 4: line 1159276 (near onPress (line 1159143))

~~~text
 1159270:                     r19 = r13.Divider;
 1159271:                     r13 = {};
 1159272:                     r13 = r20.bind(r2)(r19, r13);
 1159273:                     r10[3] = r13;
 1159274:                     r13 = r12.jsx;
 1159275:                     r12 = _closure0_slot12;
 1159276:                     r11 = {'accentColor': null, 'allTags': null, 'selectedTags': null, 'tagStates': null, 'isBulkMode': null, 'onToggleTag': null};
 1159277:                     r11[0] = r18;
 1159278:                     r11[1] = r17;
 1159279:                     r17 = null;
 1159280:                     if(r15) { _fun18586_ip = 917; continue _fun18586 }
 1159281: case 908:
 1159282:                     r7 = r7[r0];
 1159283:                     r17 = r7.tags;
 1159284: case 917:
 1159285:                     r7 = {'children': null};
 1159286:                     r11[2] = r17;
 1159287:                     r11[3] = r16;
 1159288:                     r11[4] = r15;
 1159289:                     r14 = function(a0) { // Original name: onToggleTag, environment: r14
 1159290:                         _fun28690: for(var _fun28690_ip = 0; ; ) switch(_fun28690_ip) {
 1159291: case 0:
 1159292:                             r5 = a0;
 1159293:                             var _closure2_slot0 = r5;
 1159294:                             r4 = _closure1_slot1;
 1159295:                             if(r4) { _fun28690_ip = 294; continue _fun28690 }
 1159296: case 23:
 1159297:                             r4 = _closure1_slot5;
 1159298:                             r4 = r4[r0];
 1159299:                             var _closure2_slot1 = r4;
 1159300:                             r15 = r4.tags;
 1159301:                             r6 = new Array(0);
 1159302:                             r14 = 0;
~~~

#### Match 5: line 1159543 (near TagView (line 1159538))

~~~text
 1159537:             var _closure0_slot11 = r1;
 1159538:             r1 = function(a0) { // Original name: TagView, environment: r2
 1159539:                 _fun18587: for(var _fun18587_ip = 0; ; ) switch(_fun18587_ip) {
 1159540: case 0:
 1159541:                     r2 = a0;
 1159542:                     r4 = r2.allTags;
 1159543:                     r3 = r2.selectedTags;
 1159544:                     var _closure1_slot0 = r3;
 1159545:                     r3 = r2.tagStates;
 1159546:                     var _closure1_slot1 = r3;
 1159547:                     r8 = r2.isBulkMode;
 1159548:                     var _closure1_slot2 = r8;
 1159549:                     r3 = r2.onToggleTag;
 1159550:                     var _closure1_slot3 = r3;
 1159551:                     r6 = r2.accentColor;
 1159552:                     var _closure1_slot4 = r6;
 1159553:                     r3 = r4.filter;
 1159554:                     r2 = function(a0) { // Environment: r5
 1159555:                         r1 = _closure0_slot8;
 1159556:                         r2 = r1.checkReserved;
 1159557:                         r0 = undefined;
 1159558:                         r1 = a0;
 1159559:                         r1 = r2.bind(r0)(r1);
 1159560:                         r0 = !r1;
 1159561:                         return r0;
 1159562:                     };
 1159563:                     r11 = r3.bind(r4)(r2);
 1159564:                     r2 = r11.length;
 1159565:                     r0 = 0;
 1159566:                     if(!(r2 !== r0)) { _fun18587_ip = 244; continue _fun18587 }
 1159567: case 93:
 1159568:                     r9 = _closure0_slot10;
 1159569:                     r4 = r9.jsxs;
~~~

### Anchor: locationPriorityTemplates
Occurrences: 2

First source locations: 1179404, 1436153

#### Match 1: line 1179404 (near get (line 1179399))

~~~text
 1179398:             r8 = {'enumerable': true, 'get': null};
 1179399:             r5 = function() { // Original name: get, environment: r3
 1179400:                 r0 = _closure0_slot85;
 1179401:                 return r0;
 1179402:             };
 1179403:             r8[1] = r5;
 1179404:             r5 = 'locationPriorityTemplates';
 1179405:             r5 = r12.bind(r13)(r4, r5, r8);
 1179406:             r13 = r11.Object;
 1179407:             r12 = r13.defineProperty;
 1179408:             r8 = {'enumerable': true, 'get': null};
 1179409:             r5 = function() { // Original name: get, environment: r3
 1179410:                 r0 = _closure0_slot97;
 1179411:                 return r0;
 1179412:             };
 1179413:             r8[1] = r5;
 1179414:             r5 = 'SETTINGS';
 1179415:             r5 = r12.bind(r13)(r4, r5, r8);
 1179416:             r4['getHeaders'] = r2;
 1179417:             r2 = r9[r0];
 1179418:             r5 = r10.bind(r1)(r2);
 1179419:             if(!r5) { _fun2515_ip = 792; continue _fun2515 }
 1179420: case 781:
 1179421:             r4 = r5.__esModule;
 1179422:             r2 = r5;
 1179423:             if(r4) { _fun2515_ip = 805; continue _fun2515 }
 1179424: case 792:
 1179425:             r4 = {'default': null};
 1179426:             r4[0] = r5;
 1179427:             r2 = r4;
 1179428: case 805:
 1179429:             var _closure0_slot0 = r2;
 1179430:             r2 = r9[r1];
~~~

#### Match 2: line 1436153 (near canNotifyInterruptions (line 1435821))

~~~text
 1436147:                             if(!(r4 == r2)) { _fun30314_ip = 432; continue _fun30314 }
 1436148: case 325:
 1436149:                             r4 = _closure1_slot2;
 1436150:                             if(!r4) { _fun30314_ip = 432; continue _fun30314 }
 1436151: case 332:
 1436152:                             r6 = _closure0_slot57;
 1436153:                             r7 = r6.locationPriorityTemplates;
 1436154:                             r6 = _closure1_slot3;
 1436155:                             r6 = r7[r6];
 1436156:                             r6 = r6.value;
 1436157:                             var _closure1_slot0 = r6;
 1436158:                             r9 = _closure0_slot10;
 1436159:                             r7 = r9.reverseGeocodeAsync;
 1436160:                             r6 = {'latitude': null, 'longitude': null};
 1436161:                             r19 = r0.values;
 1436162:                             r19 = r19.latitude;
 1436163:                             r6[0] = r19;
 1436164:                             r19 = r0.values;
 1436165:                             r19 = r19.longitude;
 1436166:                             r6[1] = r19;
 1436167:                             r7 = r7.bind(r9)(r6);
 1436168:                             r6 = r7.then;
 1436169:                             r4 = function(a0) { // Environment: r4
 1436170:                                 _fun35848: for(var _fun35848_ip = 0; ; ) switch(_fun35848_ip) {
 1436171: case 0:
 1436172:                                     r9 = a0;
 1436173:                                     r6 = r9.length;
 1436174:                                     r3 = 0;
 1436175:                                     if(!(r6 > r3)) { _fun35848_ip = 141; continue _fun35848 }
 1436176: case 17:
 1436177:                                     r6 = _closure1_slot0;
 1436178:                                     r6 = r6.length;
 1436179:                                     r5 = r3 < r6;
~~~

### Anchor: reverseGeocodeAsync
Occurrences: 7

First source locations: 1377865, 1388981, 1388987, 1388993, 1389050, 1389112, 1436159

#### Match 1: line 1377865 (near ?anon_0_ (line 1377403))

~~~text
 1377859: case 156:
 1377860:                             r3 = r3.isNaN;
 1377861:                             r3 = r3.bind(r1)(r5);
 1377862:                             if(r3) { _fun30002_ip = 217; continue _fun30002 }
 1377863: case 170:
 1377864:                             r3 = _closure0_slot9;
 1377865:                             r4 = r3.reverseGeocodeAsync;
 1377866:                             r3 = {'longitude': null, 'latitude': null};
 1377867:                             r3[0] = r6;
 1377868:                             r3[1] = r5;
 1377869:                             r4 = r4.bind(r1)(r3);
 1377870:                             r3 = r4.then;
 1377871:                             r2 = function(a0) { // Environment: r2
 1377872:                                 r2 = _closure2_slot0;
 1377873:                                 r1 = a0;
 1377874:                                 r1 = r1[r0];
 1377875:                                 r0 = undefined;
 1377876:                                 r1 = r2.bind(r0)(r1);
 1377877:                                 return r0;
 1377878:                             };
 1377879:                             r2 = r3.bind(r4)(r2);
 1377880: case 217:
 1377881:                             return r1;
 1377882:                         }
 1377883:                     };
 1377884:                     r9 = r19.bind(r22)(r9, r18);
 1377885:                     if(!(r20 != r5)) { _fun20990_ip = 2297; continue _fun20990 }
 1377886: case 716:
 1377887:                     r18 = _closure0_slot44;
 1377888:                     r9 = r18.includes;
 1377889:                     r18 = r9.bind(r18)(r11);
 1377890:                     r9 = r20.value;
 1377891:                     r9 = r9.length;
~~~

#### Match 2: line 1388981 (near reverseGeocodeAsync (line 1388981))

~~~text
 1388975:                 };
 1388976:                 r1 = this;
 1388977:                 r1 = r3.bind(r0)(r2, r1, r4);
 1388978:                 return r1;
 1388979:             };
 1388980:             r12['geocodeAsync'] = r14;
 1388981:             r14 = async function(a0) { // Original name: reverseGeocodeAsync, environment: r3
 1388982:                 r0 = undefined;
 1388983:                 r1 = undefined;
 1388984:                 r1 = arguments;
 1388985:                 r4 = r1;
 1388986:                 r3 = makeAsyncIterator;
 1388987:                 r2 = function* (a0) { // Original name: ?anon_0_reverseGeocodeAsync, environment: r1
 1388988:                     r2 = a0;
 1388989:                     var _closure1_slot0 = r2;
 1388990:                     r0 = 0;
 1388991:                     var _closure1_slot2 = r0;
 1388992:                     var _closure1_slot1 = r0;
 1388993:                     r1 = function* (a0) { // Original name: ?anon_0_reverseGeocodeAsync, environment: r1
 1388994:                         _fun35739: for(var _fun35739_ip = 0; ; ) switch(_fun35739_ip) {
 1388995: case 0:
 1388996:                             r0 = _closure1_slot1;
 1388997:                             r2 = r0;
 1388998:                             r4 = 2;
 1388999:                             if(!(r0 !== r4)) { _fun35739_ip = 311; continue _fun35739 }
 1389000: case 20:
 1389001:                             r0 = arguments[1];
 1389002:                             r3 = a0;
 1389003:                             r5 = r2;
 1389004:                             r6 = 3;
 1389005:                             if(!(r5 !== r6)) { _fun35739_ip = 274; continue _fun35739 }
 1389006: case 39: // try_start_0
 1389007:                             r2 = r4;
~~~

#### Match 3: line 1388987 (near ?anon_0_reverseGeocodeAsync (line 1388987))

~~~text
 1388981:             r14 = async function(a0) { // Original name: reverseGeocodeAsync, environment: r3
 1388982:                 r0 = undefined;
 1388983:                 r1 = undefined;
 1388984:                 r1 = arguments;
 1388985:                 r4 = r1;
 1388986:                 r3 = makeAsyncIterator;
 1388987:                 r2 = function* (a0) { // Original name: ?anon_0_reverseGeocodeAsync, environment: r1
 1388988:                     r2 = a0;
 1388989:                     var _closure1_slot0 = r2;
 1388990:                     r0 = 0;
 1388991:                     var _closure1_slot2 = r0;
 1388992:                     var _closure1_slot1 = r0;
 1388993:                     r1 = function* (a0) { // Original name: ?anon_0_reverseGeocodeAsync, environment: r1
 1388994:                         _fun35739: for(var _fun35739_ip = 0; ; ) switch(_fun35739_ip) {
 1388995: case 0:
 1388996:                             r0 = _closure1_slot1;
 1388997:                             r2 = r0;
 1388998:                             r4 = 2;
 1388999:                             if(!(r0 !== r4)) { _fun35739_ip = 311; continue _fun35739 }
 1389000: case 20:
 1389001:                             r0 = arguments[1];
 1389002:                             r3 = a0;
 1389003:                             r5 = r2;
 1389004:                             r6 = 3;
 1389005:                             if(!(r5 !== r6)) { _fun35739_ip = 274; continue _fun35739 }
 1389006: case 39: // try_start_0
 1389007:                             r2 = r4;
 1389008:                             _closure1_slot1 = r4;
 1389009:                             r7 = _closure1_slot2;
 1389010:                             r5 = 0;
 1389011:                             if(!(r5 !== r7)) { _fun35739_ip = 114; continue _fun35739 }
 1389012: case 56:
 1389013:                             r5 = 1;
~~~

#### Match 4: line 1388993 (near ?anon_0_reverseGeocodeAsync (line 1388993))

~~~text
 1388987:                 r2 = function* (a0) { // Original name: ?anon_0_reverseGeocodeAsync, environment: r1
 1388988:                     r2 = a0;
 1388989:                     var _closure1_slot0 = r2;
 1388990:                     r0 = 0;
 1388991:                     var _closure1_slot2 = r0;
 1388992:                     var _closure1_slot1 = r0;
 1388993:                     r1 = function* (a0) { // Original name: ?anon_0_reverseGeocodeAsync, environment: r1
 1388994:                         _fun35739: for(var _fun35739_ip = 0; ; ) switch(_fun35739_ip) {
 1388995: case 0:
 1388996:                             r0 = _closure1_slot1;
 1388997:                             r2 = r0;
 1388998:                             r4 = 2;
 1388999:                             if(!(r0 !== r4)) { _fun35739_ip = 311; continue _fun35739 }
 1389000: case 20:
 1389001:                             r0 = arguments[1];
 1389002:                             r3 = a0;
 1389003:                             r5 = r2;
 1389004:                             r6 = 3;
 1389005:                             if(!(r5 !== r6)) { _fun35739_ip = 274; continue _fun35739 }
 1389006: case 39: // try_start_0
 1389007:                             r2 = r4;
 1389008:                             _closure1_slot1 = r4;
 1389009:                             r7 = _closure1_slot2;
 1389010:                             r5 = 0;
 1389011:                             if(!(r5 !== r7)) { _fun35739_ip = 114; continue _fun35739 }
 1389012: case 56:
 1389013:                             r5 = 1;
 1389014:                             if(!(r3 !== r5)) { _fun35739_ip = 105; continue _fun35739 }
 1389015: case 63:
 1389016:                             if(!(r3 !== r4)) { _fun35739_ip = 86; continue _fun35739 }
 1389017: case 67:
 1389018:                             r2 = r6;
 1389019:                             _closure1_slot1 = r6;
~~~

#### Match 5: line 1389050 (near ?anon_0_reverseGeocodeAsync (line 1388993))

~~~text
 1389044: case 146:
 1389045:                             r7 = r9.longitude;
 1389046:                             if(!(typeof r7 === 'bigint')) { _fun35739_ip = 206; continue _fun35739 }
 1389047: case 160:
 1389048:                             r7 = _closure0_slot1;
 1389049:                             r8 = r7.default;
 1389050:                             r7 = r8.reverseGeocodeAsync;
 1389051:                             r7 = r7.bind(r8)(r9);
 1389052:                             _closure1_slot2 = r5;
 1389053:                             r2 = r5;
 1389054:                             _closure1_slot1 = r5;
 1389055: case 194: // try_end2
 1389056:                             r5 = {'value': null, 'done': false};
 1389057:                             r5[0] = r7;
 1389058:                             return r5;
 1389059: case 206: // try_start_3
 1389060:                             r5 = global;
 1389061:                             r8 = r5.TypeError;
 1389062:                             r7 = Object.create(r8.prototype);
 1389063:                             r10 = 'Location to reverse-geocode must be an object with number properties `latitude` and `longitude`.';
 1389064:                             r11 = r7;
 1389065:                             r5 = new r12[r8](r11, r10);
 1389066:                             r5 = r5 instanceof Object ? r5 : r7;
 1389067:                             throw r5;
 1389068: case 235:
 1389069:                             r2 = r6;
 1389070:                             _closure1_slot1 = r6;
 1389071: case 242: // try_end3
 1389072:                             r5 = {'value': null, 'done': true};
 1389073:                             r5[0] = r0;
 1389074:                             return r5;
 1389075: case 254: // try_start_4
 1389076:                             r2 = r6;
~~~

### Anchor: exportScreen.customFileNames
Occurrences: 2

First source locations: 1372274, 1372279

#### Match 1: line 1372274 (near onPress (line 1372232))

~~~text
 1372268:                                     r7 = r5.subscriptionNag;
 1372269:                                     r6 = _closure1_slot1;
 1372270:                                     r13 = _closure1_slot0;
 1372271:                                     r4 = _closure0_slot6;
 1372272:                                     r9 = r4.i18n;
 1372273:                                     r8 = r9.t;
 1372274:                                     r4 = 'exportScreen.customFileNames';
 1372275:                                     r11 = r8.bind(r9)(r4);
 1372276:                                     r3 = _closure0_slot6;
 1372277:                                     r9 = r3.i18n;
 1372278:                                     r8 = r9.t;
 1372279:                                     r3 = 'exportScreen.customFileNamesMessage';
 1372280:                                     r10 = r8.bind(r9)(r3);
 1372281:                                     r1 = undefined;
 1372282:                                     r15 = undefined;
 1372283:                                     r14 = r6;
 1372284:                                     r12 = null;
 1372285:                                     r3 = r16[r7](r15, r14, r13, r12, r11, r10);
 1372286:                                     return r1;
 1372287: case 170:
 1372288:                                     r4 = _closure0_slot4;
 1372289:                                     r6 = r4.Alert;
 1372290:                                     r5 = r6.alert;
 1372291:                                     r4 = _closure0_slot6;
 1372292:                                     r8 = r4.i18n;
 1372293:                                     r7 = r8.t;
 1372294:                                     r4 = 'exportScreen.incompatibleNamingPattern';
 1372295:                                     r4 = r7.bind(r8)(r4);
 1372296:                                     r3 = _closure0_slot6;
 1372297:                                     r8 = r3.i18n;
 1372298:                                     r7 = r8.t;
 1372299:                                     r3 = 'exportScreen.incompatibleNamingPatternMessage';
 1372300:                                     r3 = r7.bind(r8)(r3);
~~~

#### Match 2: line 1372279 (near onPress (line 1372232))

~~~text
 1372273:                                     r8 = r9.t;
 1372274:                                     r4 = 'exportScreen.customFileNames';
 1372275:                                     r11 = r8.bind(r9)(r4);
 1372276:                                     r3 = _closure0_slot6;
 1372277:                                     r9 = r3.i18n;
 1372278:                                     r8 = r9.t;
 1372279:                                     r3 = 'exportScreen.customFileNamesMessage';
 1372280:                                     r10 = r8.bind(r9)(r3);
 1372281:                                     r1 = undefined;
 1372282:                                     r15 = undefined;
 1372283:                                     r14 = r6;
 1372284:                                     r12 = null;
 1372285:                                     r3 = r16[r7](r15, r14, r13, r12, r11, r10);
 1372286:                                     return r1;
 1372287: case 170:
 1372288:                                     r4 = _closure0_slot4;
 1372289:                                     r6 = r4.Alert;
 1372290:                                     r5 = r6.alert;
 1372291:                                     r4 = _closure0_slot6;
 1372292:                                     r8 = r4.i18n;
 1372293:                                     r7 = r8.t;
 1372294:                                     r4 = 'exportScreen.incompatibleNamingPattern';
 1372295:                                     r4 = r7.bind(r8)(r4);
 1372296:                                     r3 = _closure0_slot6;
 1372297:                                     r8 = r3.i18n;
 1372298:                                     r7 = r8.t;
 1372299:                                     r3 = 'exportScreen.incompatibleNamingPatternMessage';
 1372300:                                     r3 = r7.bind(r8)(r3);
 1372301:                                     r3 = r5.bind(r6)(r4, r3);
 1372302:                                     r1 = undefined;
 1372303:                                     return r1;
 1372304:                                 }
 1372305:                             };
~~~

### Anchor: exportScreen.customFileNamesMessage
Occurrences: 1

First source locations: 1372279

#### Match 1: line 1372279 (near onPress (line 1372232))

~~~text
 1372273:                                     r8 = r9.t;
 1372274:                                     r4 = 'exportScreen.customFileNames';
 1372275:                                     r11 = r8.bind(r9)(r4);
 1372276:                                     r3 = _closure0_slot6;
 1372277:                                     r9 = r3.i18n;
 1372278:                                     r8 = r9.t;
 1372279:                                     r3 = 'exportScreen.customFileNamesMessage';
 1372280:                                     r10 = r8.bind(r9)(r3);
 1372281:                                     r1 = undefined;
 1372282:                                     r15 = undefined;
 1372283:                                     r14 = r6;
 1372284:                                     r12 = null;
 1372285:                                     r3 = r16[r7](r15, r14, r13, r12, r11, r10);
 1372286:                                     return r1;
 1372287: case 170:
 1372288:                                     r4 = _closure0_slot4;
 1372289:                                     r6 = r4.Alert;
 1372290:                                     r5 = r6.alert;
 1372291:                                     r4 = _closure0_slot6;
 1372292:                                     r8 = r4.i18n;
 1372293:                                     r7 = r8.t;
 1372294:                                     r4 = 'exportScreen.incompatibleNamingPattern';
 1372295:                                     r4 = r7.bind(r8)(r4);
 1372296:                                     r3 = _closure0_slot6;
 1372297:                                     r8 = r3.i18n;
 1372298:                                     r7 = r8.t;
 1372299:                                     r3 = 'exportScreen.incompatibleNamingPatternMessage';
 1372300:                                     r3 = r7.bind(r8)(r3);
 1372301:                                     r3 = r5.bind(r6)(r4, r3);
 1372302:                                     r1 = undefined;
 1372303:                                     return r1;
 1372304:                                 }
 1372305:                             };
~~~

### Anchor: exportScreen.incompatibleNamingPattern
Occurrences: 2

First source locations: 1372294, 1372299

#### Match 1: line 1372294 (near onPress (line 1372232))

~~~text
 1372288:                                     r4 = _closure0_slot4;
 1372289:                                     r6 = r4.Alert;
 1372290:                                     r5 = r6.alert;
 1372291:                                     r4 = _closure0_slot6;
 1372292:                                     r8 = r4.i18n;
 1372293:                                     r7 = r8.t;
 1372294:                                     r4 = 'exportScreen.incompatibleNamingPattern';
 1372295:                                     r4 = r7.bind(r8)(r4);
 1372296:                                     r3 = _closure0_slot6;
 1372297:                                     r8 = r3.i18n;
 1372298:                                     r7 = r8.t;
 1372299:                                     r3 = 'exportScreen.incompatibleNamingPatternMessage';
 1372300:                                     r3 = r7.bind(r8)(r3);
 1372301:                                     r3 = r5.bind(r6)(r4, r3);
 1372302:                                     r1 = undefined;
 1372303:                                     return r1;
 1372304:                                 }
 1372305:                             };
 1372306:                             r2[1] = r6;
 1372307:                             r7 = r10.jsxs;
 1372308:                             r6 = r5.View;
 1372309:                             r5 = {'style': null, 'children': null};
 1372310:                             r8 = {'flexDirection': 'row', 'alignItems': 'center', 'marginBottom': 5};
 1372311:                             r5[0] = r8;
 1372312:                             r13 = r10.jsx;
 1372313:                             r8 = _closure0_slot1;
 1372314:                             r11 = r8.default;
 1372315:                             r8 = {'style': null, 'name': null, 'size': 36, 'color': null};
 1372316:                             r14 = {'marginRight': 10};
 1372317:                             r8[0] = r14;
 1372318:                             r14 = _closure1_slot3;
 1372319:                             r17 = r14.name;
 1372320:                             r16 = r12.id;
~~~

#### Match 2: line 1372299 (near onPress (line 1372232))

~~~text
 1372293:                                     r7 = r8.t;
 1372294:                                     r4 = 'exportScreen.incompatibleNamingPattern';
 1372295:                                     r4 = r7.bind(r8)(r4);
 1372296:                                     r3 = _closure0_slot6;
 1372297:                                     r8 = r3.i18n;
 1372298:                                     r7 = r8.t;
 1372299:                                     r3 = 'exportScreen.incompatibleNamingPatternMessage';
 1372300:                                     r3 = r7.bind(r8)(r3);
 1372301:                                     r3 = r5.bind(r6)(r4, r3);
 1372302:                                     r1 = undefined;
 1372303:                                     return r1;
 1372304:                                 }
 1372305:                             };
 1372306:                             r2[1] = r6;
 1372307:                             r7 = r10.jsxs;
 1372308:                             r6 = r5.View;
 1372309:                             r5 = {'style': null, 'children': null};
 1372310:                             r8 = {'flexDirection': 'row', 'alignItems': 'center', 'marginBottom': 5};
 1372311:                             r5[0] = r8;
 1372312:                             r13 = r10.jsx;
 1372313:                             r8 = _closure0_slot1;
 1372314:                             r11 = r8.default;
 1372315:                             r8 = {'style': null, 'name': null, 'size': 36, 'color': null};
 1372316:                             r14 = {'marginRight': 10};
 1372317:                             r8[0] = r14;
 1372318:                             r14 = _closure1_slot3;
 1372319:                             r17 = r14.name;
 1372320:                             r16 = r12.id;
 1372321:                             r15 = 'ellipse-outline';
 1372322:                             if(!(r17 === r16)) { _fun29947_ip = 154; continue _fun29947 }
 1372323: case 150:
 1372324:                             r15 = 'checkmark-circle';
 1372325: case 154:
~~~

