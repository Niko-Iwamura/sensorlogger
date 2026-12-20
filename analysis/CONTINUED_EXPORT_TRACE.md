# Continued original export source trace (Sensor Logger 1.71)

Generated from analysis/original-apk-1.71/original-app-pseudo.js.gz.
This is reconstructed Hermes pseudo-source, not original JavaScript. Treat closure/register naming as imperfect.

Source lines: 1549052

## Function: processQueue

Occurrences: 681307

### Occurrence 1 (source line 681307)

SOURCE EXCERPT
  681299:     r7 = 1853;
  681300:     r6 = [1854, 1816, 1859, 616, 1876, 1573, 1033, 53, 295, 1562, 615, 1318, 1882, 1718, 1943, 1944, 1719, 1969, 1987, 2008, 2015, 2402, 764, 2403, 230, 1811];
  681301:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
  681302:         _fun1860: for(var _fun1860_ip = 0; ; ) switch(_fun1860_ip) {
  681303: case 0:
  681304:             r8 = a1;
  681305:             r6 = a5;
  681306:             r7 = a6;
  681307:             r3 = async function() { // Original name: processQueue, environment: r4
  681308:                 r0 = undefined;
  681309:                 r2 = undefined;
  681310:                 r2 = arguments;
  681311:                 r4 = r2;
  681312:                 r3 = makeAsyncIterator;
  681313:                 r2 = function* () { // Original name: ?anon_0_processQueue, environment: r2
  681314:                     r0 = 0;
  681315:                     var _closure1_slot4 = r0;
  681316:                     var _closure1_slot5 = r0;
  681317:                     var _closure1_slot3 = r0;
  681318:                     r1 = function* () { // Original name: ?anon_0_processQueue, environment: r1
  681319:                         _fun32831: for(var _fun32831_ip = 0; ; ) switch(_fun32831_ip) {
  681320: case 0:
  681321:                             r0 = _closure1_slot5;
  681322:                             r2 = r0;
  681323:                             r4 = 2;
  681324:                             if(!(r0 !== r4)) { _fun32831_ip = 486; continue _fun32831 }
  681325: case 20:
  681326:                             r0 = arguments[1];
  681327:                             r3 = arguments[0];
  681328:                             r13 = r2;
  681329:                             r7 = 3;
  681330:                             r5 = 1;
  681331:                             r12 = 0;
  681332:                             r11 = undefined;
  681333:                             r10 = false;
  681334:                             r9 = true;
  681335:                             if(!(r13 !== r7)) { _fun32831_ip = 452; continue _fun32831 }
  681336: case 53: // try_start_0
  681337:                             r2 = r4;
  681338:                             _closure1_slot5 = r4;
  681339:                             r13 = _closure1_slot4;
  681340:                             if(!(r12 !== r13)) { _fun32831_ip = 182; continue _fun32831 }
  681341: case 68:
  681342:                             if(!(r5 !== r13)) { _fun32831_ip = 139; continue _fun32831 }
  681343: case 72:
  681344:                             if(!(r3 !== r5)) { _fun32831_ip = 130; continue _fun32831 }
  681345: case 76:
  681346:                             if(!(r3 !== r4)) { _fun32831_ip = 107; continue _fun32831 }
  681347: case 80:
  681348:                             r13 = _closure1_slot0;
  681349:                             _env_r13_slot3 = r0;
  681350:                             r14 = _env_r13_slot1;
  681351:                             r13 = _env_r13_slot3;
  681352:                             r13 = r14.bind(r11)(r13);
  681353:                             _closure1_slot3 = r12;
  681354:                             _fun32831_ip = 163; continue _fun32831;
  681355: case 107:
  681356:                             _closure1_slot3 = r12;
  681357:                             r2 = r7;
  681358:                             _closure1_slot5 = r7;
  681359: case 118: // try_end0
  681360:                             r13 = {'value': null, 'done': true};
  681361:                             r13[0] = r0;
  681362:                             return r13;
  681363: case 130: // try_start_1
  681364:                             r2 = r7;
  681365:                             _closure1_slot5 = r7;
  681366:                             throw r0;
  681367: case 139:
  681368:                             r13 = _closure1_slot0;
  681369:                             r14 = _closure1_slot2;
  681370:                             r6 = r14;
  681371:                             _closure1_slot3 = r12;
  681372:                             r13 = _env_r13_slot2;
  681373:                             r13 = r13.bind(r11)(r14);
  681374: case 163:
  681375:                             r13 = _closure1_slot1;
  681376:                             r13 = _env_r13_slot26;
  681377:                             r13 = r13.length;
  681378:                             if(!(!(r13 > r12))) { _fun32831_ip = 280; continue _fun32831 }
  681379: case 180:
  681380:                             _fun32831_ip = 253; continue _fun32831;
  681381: case 182:
  681382:                             if(!(r3 !== r5)) { _fun32831_ip = 408; continue _fun32831 }
  681383: case 189:
  681384:                             if(!(r3 !== r4)) { _fun32831_ip = 389; continue _fun32831 }
  681385: case 196:
  681386:                             var _closure1_slot1 = r8;
  681387:                             var _closure1_slot0 = r13;
  681388:                             var _closure2_slot0 = r11;
  681389:                             var _closure2_slot1 = r11;
  681390:                             var _closure2_slot2 = r11;
  681391:                             var _closure2_slot3 = r11;
  681392:                             r13 = _closure0_slot27;
  681393:                             if(r13) { _fun32831_ip = 370; continue _fun32831 }
  681394: case 236:
  681395:                             _closure0_slot27 = r9;
  681396:                             r13 = _closure0_slot26;
  681397:                             r13 = r13.length;
  681398:                             if(!(!(r13 > r12))) { _fun32831_ip = 280; continue _fun32831 }
  681399: case 253:
  681400:                             r13 = _closure1_slot1;
  681401:                             var _closure2_slot27 = r10;
  681402:                             r2 = r7;
  681403:                             _closure1_slot5 = r7;
  681404: case 268: // try_end1
  681405:                             r13 = {'value': undefined, 'done': true};
  681406:                             return r13;
  681407: case 280: // try_start_2
  681408:                             r14 = _closure1_slot0;
  681409:                             r13 = _closure1_slot1;
  681410:                             r15 = _closure2_slot26;
  681411:                             r13 = r15.shift;
  681412:                             r13 = r13.bind(r15)();
  681413:                             r15 = r13.task;
  681414:                             _env_r14_slot0 = r15;
  681415:                             r15 = r13.resolve;
  681416:                             _env_r14_slot1 = r15;
  681417:                             r13 = r13.reject;
  681418:                             _env_r14_slot2 = r13;
  681419:                             r13 = _closure1_slot0;
  681420:                             _closure1_slot3 = r5;
  681421:                             r13 = _closure2_slot0;
  681422:                             r14 = r13.bind(r11)();
  681423:                             _closure1_slot4 = r4;
  681424:                             r2 = r5;
  681425:                             _closure1_slot5 = r5;
  681426: case 358: // try_end2
  681427:                             r13 = {'value': null, 'done': false};
  681428:                             r13[0] = r14;
  681429:                             return r13;
  681430: case 370: // try_start_3
  681431:                             r2 = r7;
  681432:                             _closure1_slot5 = r7;
  681433: case 377: // try_end3
  681434:                             r13 = {'value': undefined, 'done': true};
  681435:                             return r13;
  681436: case 389: // try_start_4
  681437:                             r2 = r7;
  681438:                             _closure1_slot5 = r7;
  681439: case 396: // try_end4
  681440:                             r13 = {'value': null, 'done': true};
  681441:                             r13[0] = r0;
  681442:                             return r13;
  681443: case 408: // try_start_5
  681444:                             r2 = r7;
  681445:                             _closure1_slot5 = r7;
  681446:                             throw r0;
  681447: case 417: // try_end5 // catch_target0 // catch_target1 // catch_target2 // catch_target3 // catch_target4 // catch_target5
  681448:                             CatchBlockStart(arg_register=13);
  681449:                             r6 = r13;
  681450:                             var _closure1_slot2 = r13;
  681451:                             r13 = _closure1_slot3;
  681452:                             if(!(r12 !== r13)) { _fun32831_ip = 443; continue _fun32831 }
  681453: case 434:
  681454:                             _closure1_slot4 = r5;
  681455:                             _fun32831_ip = 53; continue _fun32831;
  681456: case 443:
  681457:                             r2 = r7;
  681458:                             _closure1_slot5 = r7;
  681459:                             throw r6;
  681460: case 452:
  681461:                             if(!(r3 !== r5)) { _fun32831_ip = 484; continue _fun32831 }
  681462: case 456:
  681463:                             if(!(r3 !== r4)) { _fun32831_ip = 472; continue _fun32831 }
  681464: case 460:
  681465:                             r3 = {'value': undefined, 'done': true};
  681466:                             return r3;
  681467: case 472:
  681468:                             r3 = {'value': null, 'done': true};
  681469:                             r3[0] = r0;
  681470:                             return r3;
  681471: case 484:
  681472:                             throw r0;
  681473: case 486:
  681474:                             r0 = 3;
  681475:                             r2 = r0;
  681476:                             _closure1_slot5 = r0;
  681477:                             r16 = 'Generator functions may not be called on executing generators';
  681478:                             r0 = throwTypeError(r17);
  681479:                         }
  681480:                     };
  681481:                     return r1;
  681482:                 };
  681483:                 r1 = this;
  681484:                 r2 = r3.bind(r0)(r2, r1, r4);
  681485:                 return r2;
  681486:             };
  681487:             var _closure0_slot28 = r3;
  681488:             r16 = async function(a0) { // Original name: safeUnlink, environment: r4
  681489:                 r0 = undefined;
  681490:                 r1 = undefined;
  681491:                 r1 = arguments;
  681492:                 r4 = r1;
  681493:                 r3 = makeAsyncIterator;
  681494:                 r2 = function* (a0) { // Original name: ?anon_0_safeUnlink, environment: r1
  681495:                     r2 = a0;
  681496:                     var _closure1_slot0 = r2;
  681497:                     r0 = 0;
  681498:                     var _closure1_slot5 = r0;
  681499:                     var _closure1_slot6 = r0;
  681500:                     var _closure1_slot4 = r0;
  681501:                     r1 = function* (a0) { // Original name: ?anon_0_safeUnlink, environment: r1
  681502:                         _fun32833: for(var _fun32833_ip = 0; ; ) switch(_fun32833_ip) {
  681503: case 0:
  681504:                             r0 = _closure1_slot6;
  681505:                             r2 = r0;
  681506:                             r4 = 2;
  681507:                             if(!(r0 !== r4)) { _fun32833_ip = 433; continue _fun32833 }
  681508: case 20:
  681509:                             r0 = arguments[1];
  681510:                             r3 = a0;
  681511:                             r10 = r2;
  681512:                             r7 = 3;
  681513:                             r5 = 1;
  681514:                             r9 = 0;
  681515:                             if(!(r10 !== r7)) { _fun32833_ip = 399; continue _fun32833 }
  681516: case 47: // try_start_0
  681517:                             r2 = r4;
  681518:                             _closure1_slot6 = r4;
  681519:                             r10 = _closure1_slot5;
  681520:                             if(!(r9 !== r10)) { _fun32833_ip = 253; continue _fun32833 }
  681521: case 65:
  681522:                             if(!(r5 !== r10)) { _fun32833_ip = 226; continue _fun32833 }
  681523: case 72:
  681524:                             if(!(r4 !== r10)) { _fun32833_ip = 116; continue _fun32833 }
  681525: case 76:
  681526:                             if(!(r3 !== r5)) { _fun32833_ip = 107; continue _fun32833 }
  681527: case 80:
  681528:                             if(!(r3 === r4)) { _fun32833_ip = 127; continue _fun32833 }
  681529: case 84:
  681530:                             _closure1_slot4 = r9;
  681531:                             r2 = r7;
  681532:                             _closure1_slot6 = r7;
  681533: case 95: // try_end0
  681534:                             r10 = {'value': null, 'done': true};
  681535:                             r10[0] = r0;
  681536:                             return r10;
  681537: case 107: // try_start_1
  681538:                             r2 = r7;
  681539:                             _closure1_slot6 = r7;
  681540:                             throw r0;
  681541: case 116:
  681542:                             if(!(r3 !== r5)) { _fun32833_ip = 217; continue _fun32833 }
  681543: case 120:
  681544:                             if(!(r3 !== r4)) { _fun32833_ip = 194; continue _fun32833 }
  681545: case 124:
  681546:                             if(r0) { _fun32833_ip = 133; continue _fun32833 }
  681547: case 127:
END SOURCE EXCERPT

## Function: queueExportTask

Occurrences: 684411

### Occurrence 1 (source line 684411)

SOURCE EXCERPT
  684403:             r17 = function() { // Original name: get, environment: r4
  684404:                 r0 = _closure0_slot24;
  684405:                 r0 = r0.formatSpeed;
  684406:                 return r0;
  684407:             };
  684408:             r18[1] = r17;
  684409:             r17 = 'formatSpeed';
  684410:             r17 = r19.bind(r20)(r6, r17, r18);
  684411:             r17 = function(a0) { // Original name: queueExportTask, environment: r4
  684412:                 r1 = a0;
  684413:                 var _closure1_slot0 = r1;
  684414:                 r1 = global;
  684415:                 r2 = r1.Promise;
  684416:                 r1 = Object.create(r2.prototype);
  684417:                 r3 = function(a0, a1) { // Environment: r0
  684418:                     r4 = _closure0_slot26;
  684419:                     r3 = r4.push;
  684420:                     r2 = {'task': null, 'resolve': null, 'reject': null};
  684421:                     r5 = _closure1_slot0;
  684422:                     r2[0] = r5;
  684423:                     r5 = a0;
  684424:                     r2[1] = r5;
  684425:                     r5 = a1;
  684426:                     r2[2] = r5;
  684427:                     r2 = r3.bind(r4)(r2);
  684428:                     r1 = _closure0_slot28;
  684429:                     r0 = undefined;
  684430:                     r1 = r1.bind(r0)();
  684431:                     return r0;
  684432:                 };
  684433:                 r4 = r1;
  684434:                 r0 = new r5[r2](r4, r3);
  684435:                 r0 = r0 instanceof Object ? r0 : r1;
  684436:                 return r0;
  684437:             };
  684438:             r6['queueExportTask'] = r17;
  684439:             r20 = r3.Object;
  684440:             r19 = r20.defineProperty;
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
END SOURCE EXCERPT

## Function: zip

Occurrences: 562965, 1075953, 1076083

### Occurrence 1 (source line 562965)

SOURCE EXCERPT
  562957:         r2 = a6;
  562958:         r4 = r2[r0];
  562959:         r0 = undefined;
  562960:         r4 = r3.bind(r0)(r4);
  562961:         var _closure0_slot0 = r4;
  562962:         r2 = r2[r1];
  562963:         r2 = r3.bind(r0)(r2);
  562964:         var _closure0_slot1 = r2;
  562965:         r2 = function(a0, a1) { // Original name: zipObject, environment: r1
  562966:             _fun13645: for(var _fun13645_ip = 0; ; ) switch(_fun13645_ip) {
  562967: case 0:
  562968:                 r4 = a0;
  562969:                 r3 = _closure0_slot1;
  562970:                 if(r4) { _fun13645_ip = 17; continue _fun13645 }
  562971: case 13:
  562972:                 r4 = new Array(0);
  562973: case 17:
  562974:                 r2 = a1;
  562975:                 if(r2) { _fun13645_ip = 27; continue _fun13645 }
  562976: case 23:
  562977:                 r2 = new Array(0);
  562978: case 27:
  562979:                 r1 = _closure0_slot0;
  562980:                 r0 = undefined;
  562981:                 r1 = r3.bind(r0)(r4, r2, r1);
  562982:                 return r1;
  562983:             }
  562984:         };
  562985:         r1 = a4;
  562986:         r1['exports'] = r2;
  562987:         return r0;
  562988:     };
  562989:     r3 = r8.bind(r2)(r3, r7, r6);
  562990:     r8 = r0.__d;
  562991:     r7 = 1536;
  562992:     r6 = new Array(0);
  562993:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
  562994:         r0 = undefined;
  562995:         r2 = function(a0, a1, a2) { // Original name: baseZipObject
  562996:             _fun13646: for(var _fun13646_ip = 0; ; ) switch(_fun13646_ip) {
  562997: case 0:
  562998:                 r10 = a0;
  562999:                 r9 = a1;
  563000:                 r8 = a2;
  563001:                 r7 = r10.length;
  563002:                 r6 = r9.length;
  563003:                 r5 = {};
  563004:                 r0 = 0;
  563005:                 r4 = r0 < r7;
  563006:                 r3 = undefined;
  563007:                 r2 = 1;
  563008:                 if(!r4) { _fun13646_ip = 70; continue _fun13646 }
  563009: case 35:
  563010:                 r4 = r0 < r6;
  563011:                 r1 = r0;
  563012:                 r12 = undefined;
  563013:                 if(!r4) { _fun13646_ip = 51; continue _fun13646 }
  563014: case 47:
  563015:                 r12 = r9[r1];
  563016: case 51:
  563017:                 r11 = r10[r1];
  563018:                 r11 = r8.bind(r3)(r5, r11, r12);
  563019:                 r0 = r1 + r2;
  563020:                 if(r0 < r7) { _fun13646_ip = 35; continue _fun13646 }
  563021: case 70:
  563022:                 return r5;
  563023:             }
  563024:         };
  563025:         r1 = a4;
  563026:         r1['exports'] = r2;
  563027:         return r0;
  563028:     };
  563029:     r3 = r8.bind(r2)(r3, r7, r6);
  563030:     r8 = r0.__d;
  563031:     r7 = 1537;
  563032:     r6 = [1476, 1485, 1475];
  563033:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
  563034:         r4 = a1;
  563035:         r2 = a5;
  563036:         r3 = a6;
  563037:         r5 = global;
  563038:         r8 = r5.Object;
  563039:         r7 = r8.defineProperty;
  563040:         r6 = '__esModule';
  563041:         r5 = {'value': true};
  563042:         r5 = r7.bind(r8)(r2, r6, r5);
  563043:         r0 = undefined;
  563044:         r2['numberToHumanSize'] = r0;
  563045:         r5 = r3[r0];
  563046:         r5 = r4.bind(r0)(r5);
  563047:         var _closure0_slot0 = r5;
  563048:         r5 = r3[r1];
  563049:         r5 = r4.bind(r0)(r5);
  563050:         var _closure0_slot1 = r5;
  563051:         r3 = r3[r2];
  563052:         r3 = r4.bind(r0)(r3);
  563053:         var _closure0_slot2 = r3;
  563054:         r3 = ['byte', 'kb', 'mb', 'gb', 'tb', 'pb', 'eb'];
  563055:         var _closure0_slot3 = r3;
  563056:         r1 = function(a0, a1, a2) { // Original name: numberToHumanSize, environment: r1
  563057:             _fun13647: for(var _fun13647_ip = 0; ; ) switch(_fun13647_ip) {
  563058: case 0:
  563059:                 r3 = a2;
  563060:                 r4 = _closure0_slot2;
  563061:                 r5 = r4.expandRoundMode;
  563062:                 r4 = r3.roundMode;
  563063:                 r2 = undefined;
  563064:                 r9 = r5.bind(r2)(r4);
  563065:                 r7 = _closure0_slot0;
  563066:                 r8 = r7.BigNumber;
  563067:                 r5 = Object.create(r8.prototype);
  563068:                 r16 = a1;
  563069:                 r17 = r5;
  563070:                 r4 = new r18[r8](r17, r16);
  563071:                 r5 = r4 instanceof Object ? r4 : r5;
  563072:                 r4 = r5.abs;
  563073:                 r12 = r4.bind(r5)();
  563074:                 r4 = r12.lt;
  563075:                 r1 = 1024;
  563076:                 r14 = r4.bind(r12)(r1);
  563077:                 r13 = _closure0_slot3;
  563078:                 r4 = r13.length;
  563079:                 r0 = 1;
  563080:                 r0 = r4 - r0;
  563081:                 r10 = r7.BigNumber;
  563082:                 r4 = global;
  563083:                 r11 = r4.Math;
  563084:                 r8 = r11.log;
  563085:                 r5 = r12.toNumber;
  563086:                 r5 = r5.bind(r12)();
  563087:                 r16 = r8.bind(r11)(r5);
  563088:                 r8 = Object.create(r10.prototype);
  563089:                 r17 = r8;
  563090:                 r5 = new r18[r10](r17, r16);
  563091:                 r10 = r5 instanceof Object ? r5 : r8;
  563092:                 r8 = r10.div;
  563093:                 r11 = r4.Math;
  563094:                 r5 = r11.log;
  563095:                 r5 = r5.bind(r11)(r1);
  563096:                 r10 = r8.bind(r10)(r5);
  563097:                 r8 = r10.integerValue;
  563098:                 r5 = r7.BigNumber;
  563099:                 r5 = r5.ROUND_DOWN;
  563100:                 r8 = r8.bind(r10)(r5);
  563101:                 r5 = r8.toNumber;
  563102:                 r10 = r5.bind(r8)();
  563103:                 r8 = r4.Math;
  563104:                 r5 = r8.min;
  563105:                 r5 = r5.bind(r8)(r0, r10);
  563106:                 if(r14) { _fun13647_ip = 333; continue _fun13647 }
  563107: case 229:
  563108:                 r8 = r7.BigNumber;
  563109:                 r6 = _closure0_slot1;
  563110:                 r10 = r6.roundNumber;
  563111:                 r7 = r12.div;
  563112:                 r11 = r4.Math;
  563113:                 r6 = r11.pow;
  563114:                 r6 = r6.bind(r11)(r1, r5);
  563115:                 r7 = r7.bind(r12)(r6);
  563116:                 r6 = {'significant': null, 'precision': null, 'roundMode': null};
  563117:                 r11 = r3.significant;
  563118:                 r6[0] = r11;
  563119:                 r11 = r3.precision;
  563120:                 r6[1] = r11;
  563121:                 r11 = r3.roundMode;
  563122:                 r6[2] = r11;
  563123:                 r16 = r10.bind(r2)(r7, r6);
  563124:                 r7 = Object.create(r8.prototype);
  563125:                 r17 = r7;
  563126:                 r6 = new r18[r8](r17, r16);
  563127:                 r8 = r6 instanceof Object ? r6 : r7;
  563128:                 _fun13647_ip = 343; continue _fun13647;
  563129: case 333:
  563130:                 r6 = r12.integerValue;
  563131:                 r8 = r6.bind(r12)();
  563132: case 343:
  563133:                 r10 = a0;
  563134:                 r11 = r10.translate;
  563135:                 r7 = 'number.human.storage_units.format';
  563136:                 r6 = {'defaultValue': '%n %u'};
  563137:                 r7 = r11.bind(r10)(r7, r6);
  563138:                 r6 = r10.translate;
  563139:                 r11 = 'byte';
  563140:                 if(r14) { _fun13647_ip = 389; continue _fun13647 }
  563141: case 385:
  563142:                 r11 = r13[r5];
  563143: case 389:
  563144:                 r4 = r4.HermesInternal;
  563145:                 r5 = r4.concat;
END SOURCE EXCERPT

### Occurrence 2 (source line 1075953)

SOURCE EXCERPT
 1075945:                 r2 = r1.bind(r6)(r0);
 1075946: case 235:
 1075947:                 r1 = a2;
 1075948:                 r1 = r4.bind(r5)(r3, r2, r1);
 1075949:                 return r1;
 1075950:             }
 1075951:         };
 1075952:         var _closure0_slot11 = r3;
 1075953:         r3 = function(a0, a1, a2) { // Original name: zipWithPassword, environment: r4
 1075954:             _fun18481: for(var _fun18481_ip = 0; ; ) switch(_fun18481_ip) {
 1075955: case 0:
 1075956:                 r9 = arguments[3];
 1075957:                 r1 = undefined;
 1075958:                 if(!(r9 === r1)) { _fun18481_ip = 13; continue _fun18481 }
 1075959: case 9:
 1075960:                 r9 = '';
 1075961: case 13:
 1075962:                 r8 = arguments[4];
 1075963:                 if(!(r8 === r1)) { _fun18481_ip = 27; continue _fun18481 }
 1075964: case 23:
 1075965:                 r8 = _closure0_slot5;
 1075966: case 27:
 1075967:                 r2 = _closure0_slot1;
 1075968:                 if(r2) { _fun18481_ip = 145; continue _fun18481 }
 1075969: case 34:
 1075970:                 r2 = _closure0_slot0;
 1075971:                 r6 = r2.TurboModuleRegistry;
 1075972:                 r5 = r6.get;
 1075973:                 r4 = 'RNZipArchive';
 1075974:                 r4 = r5.bind(r6)(r4);
 1075975:                 _closure0_slot1 = r4;
 1075976:                 if(r4) { _fun18481_ip = 84; continue _fun18481 }
 1075977: case 65:
 1075978:                 r5 = r2.NativeModules;
 1075979:                 r5 = r5.RNZipArchive;
 1075980:                 _closure0_slot1 = r5;
 1075981:                 r4 = r5;
 1075982: case 84:
 1075983:                 if(r4) { _fun18481_ip = 116; continue _fun18481 }
 1075984: case 87:
 1075985:                 r4 = global;
 1075986:                 r6 = r4.Error;
 1075987:                 r5 = Object.create(r6.prototype);
 1075988:                 r18 = 'react-native-zip-archive: Native module not found. Please ensure the library is properly linked and you are using React Native >= 0.70.0';
 1075989:                 r19 = r5;
 1075990:                 r4 = new r20[r6](r19, r18);
 1075991:                 r4 = r4 instanceof Object ? r4 : r5;
 1075992:                 throw r4;
 1075993: case 116:
 1075994:                 r5 = r2.NativeEventEmitter;
 1075995:                 r18 = _closure0_slot1;
 1075996:                 r4 = Object.create(r5.prototype);
 1075997:                 r19 = r4;
 1075998:                 r2 = new r20[r5](r19, r18);
 1075999:                 r2 = r2 instanceof Object ? r2 : r4;
 1076000:                 _closure0_slot2 = r2;
 1076001: case 145:
 1076002:                 r10 = a0;
 1076003:                 r11 = a1;
 1076004:                 r7 = a2;
 1076005:                 r6 = _closure0_slot1;
 1076006:                 r2 = global;
 1076007:                 r4 = r2.Array;
 1076008:                 r2 = r4.isArray;
 1076009:                 r2 = r2.bind(r4)(r10);
 1076010:                 if(r2) { _fun18481_ip = 310; continue _fun18481 }
 1076011: case 182:
 1076012:                 r5 = r6.zipFolderWithPassword;
 1076013:                 r2 = _closure0_slot3;
 1076014:                 if(!(typeof r2 !== 'object')) { _fun18481_ip = 208; continue _fun18481 }
 1076015: case 200:
 1076016:                 r18 = 'Trying to call a non-function';
 1076017:                 r4 = throwTypeError(r19);
 1076018: case 208:
 1076019:                 r4 = r10.startsWith;
 1076020:                 r12 = 'file://';
 1076021:                 r13 = r4.bind(r10)(r12);
 1076022:                 r4 = r10;
 1076023:                 if(!r13) { _fun18481_ip = 241; continue _fun18481 }
 1076024: case 228:
 1076025:                 r13 = r10.slice;
 1076026:                 r0 = 7;
 1076027:                 r4 = r13.bind(r10)(r0);
 1076028: case 241:
 1076029:                 if(!(typeof r2 !== 'object')) { _fun18481_ip = 257; continue _fun18481 }
 1076030: case 249:
 1076031:                 r18 = 'Trying to call a non-function';
 1076032:                 r2 = throwTypeError(r19);
 1076033: case 257:
 1076034:                 r2 = r11.startsWith;
 1076035:                 r12 = r2.bind(r11)(r12);
 1076036:                 r2 = r11;
 1076037:                 if(!r12) { _fun18481_ip = 286; continue _fun18481 }
 1076038: case 273:
 1076039:                 r12 = r11.slice;
 1076040:                 r0 = 7;
 1076041:                 r2 = r12.bind(r11)(r0);
 1076042: case 286:
 1076043:                 r19 = r6;
 1076044:                 r18 = r4;
 1076045:                 r17 = r2;
 1076046:                 r16 = r7;
 1076047:                 r15 = r9;
 1076048:                 r14 = r8;
 1076049:                 r2 = r20[r5](r19, r18, r17, r16, r15, r14);
 1076050:                 _fun18481_ip = 401; continue _fun18481;
 1076051: case 310:
 1076052:                 r5 = r6.zipFilesWithPassword;
 1076053:                 r4 = r10.map;
 1076054:                 r3 = _closure0_slot3;
 1076055:                 r4 = r4.bind(r10)(r3);
 1076056:                 if(!(typeof r3 !== 'object')) { _fun18481_ip = 346; continue _fun18481 }
 1076057: case 338:
 1076058:                 r18 = 'Trying to call a non-function';
 1076059:                 r3 = throwTypeError(r19);
 1076060: case 346:
 1076061:                 r10 = r11.startsWith;
 1076062:                 r3 = 'file://';
 1076063:                 r10 = r10.bind(r11)(r3);
 1076064:                 r3 = r11;
 1076065:                 if(!r10) { _fun18481_ip = 379; continue _fun18481 }
 1076066: case 366:
 1076067:                 r10 = r11.slice;
 1076068:                 r0 = 7;
 1076069:                 r3 = r10.bind(r11)(r0);
 1076070: case 379:
 1076071:                 r19 = r6;
 1076072:                 r18 = r4;
 1076073:                 r17 = r3;
 1076074:                 r16 = r7;
 1076075:                 r15 = r9;
 1076076:                 r14 = r8;
 1076077:                 r2 = r20[r5](r19, r18, r17, r16, r15, r14);
 1076078: case 401:
 1076079:                 return r2;
 1076080:             }
 1076081:         };
 1076082:         var _closure0_slot12 = r3;
 1076083:         r3 = function(a0, a1) { // Original name: zip, environment: r4
 1076084:             _fun18482: for(var _fun18482_ip = 0; ; ) switch(_fun18482_ip) {
 1076085: case 0:
 1076086:                 r7 = arguments[2];
 1076087:                 r1 = undefined;
 1076088:                 if(!(r7 === r1)) { _fun18482_ip = 16; continue _fun18482 }
 1076089: case 12:
 1076090:                 r7 = _closure0_slot5;
 1076091: case 16:
 1076092:                 r2 = _closure0_slot1;
 1076093:                 if(r2) { _fun18482_ip = 134; continue _fun18482 }
 1076094: case 23:
 1076095:                 r2 = _closure0_slot0;
 1076096:                 r6 = r2.TurboModuleRegistry;
 1076097:                 r5 = r6.get;
 1076098:                 r4 = 'RNZipArchive';
 1076099:                 r4 = r5.bind(r6)(r4);
 1076100:                 _closure0_slot1 = r4;
 1076101:                 if(r4) { _fun18482_ip = 73; continue _fun18482 }
 1076102: case 54:
 1076103:                 r5 = r2.NativeModules;
 1076104:                 r5 = r5.RNZipArchive;
 1076105:                 _closure0_slot1 = r5;
 1076106:                 r4 = r5;
 1076107: case 73:
 1076108:                 if(r4) { _fun18482_ip = 105; continue _fun18482 }
 1076109: case 76:
 1076110:                 r4 = global;
 1076111:                 r6 = r4.Error;
 1076112:                 r5 = Object.create(r6.prototype);
 1076113:                 r14 = 'react-native-zip-archive: Native module not found. Please ensure the library is properly linked and you are using React Native >= 0.70.0';
 1076114:                 r15 = r5;
 1076115:                 r4 = new r16[r6](r15, r14);
 1076116:                 r4 = r4 instanceof Object ? r4 : r5;
 1076117:                 throw r4;
 1076118: case 105:
 1076119:                 r5 = r2.NativeEventEmitter;
 1076120:                 r14 = _closure0_slot1;
 1076121:                 r4 = Object.create(r5.prototype);
 1076122:                 r15 = r4;
 1076123:                 r2 = new r16[r5](r15, r14);
 1076124:                 r2 = r2 instanceof Object ? r2 : r4;
 1076125:                 _closure0_slot2 = r2;
 1076126: case 134:
 1076127:                 r8 = a0;
 1076128:                 r9 = a1;
 1076129:                 r6 = _closure0_slot1;
 1076130:                 r2 = global;
 1076131:                 r4 = r2.Array;
 1076132:                 r2 = r4.isArray;
 1076133:                 r2 = r2.bind(r4)(r8);
END SOURCE EXCERPT

### Occurrence 3 (source line 1076083)

SOURCE EXCERPT
 1076075:                 r15 = r9;
 1076076:                 r14 = r8;
 1076077:                 r2 = r20[r5](r19, r18, r17, r16, r15, r14);
 1076078: case 401:
 1076079:                 return r2;
 1076080:             }
 1076081:         };
 1076082:         var _closure0_slot12 = r3;
 1076083:         r3 = function(a0, a1) { // Original name: zip, environment: r4
 1076084:             _fun18482: for(var _fun18482_ip = 0; ; ) switch(_fun18482_ip) {
 1076085: case 0:
 1076086:                 r7 = arguments[2];
 1076087:                 r1 = undefined;
 1076088:                 if(!(r7 === r1)) { _fun18482_ip = 16; continue _fun18482 }
 1076089: case 12:
 1076090:                 r7 = _closure0_slot5;
 1076091: case 16:
 1076092:                 r2 = _closure0_slot1;
 1076093:                 if(r2) { _fun18482_ip = 134; continue _fun18482 }
 1076094: case 23:
 1076095:                 r2 = _closure0_slot0;
 1076096:                 r6 = r2.TurboModuleRegistry;
 1076097:                 r5 = r6.get;
 1076098:                 r4 = 'RNZipArchive';
 1076099:                 r4 = r5.bind(r6)(r4);
 1076100:                 _closure0_slot1 = r4;
 1076101:                 if(r4) { _fun18482_ip = 73; continue _fun18482 }
 1076102: case 54:
 1076103:                 r5 = r2.NativeModules;
 1076104:                 r5 = r5.RNZipArchive;
 1076105:                 _closure0_slot1 = r5;
 1076106:                 r4 = r5;
 1076107: case 73:
 1076108:                 if(r4) { _fun18482_ip = 105; continue _fun18482 }
 1076109: case 76:
 1076110:                 r4 = global;
 1076111:                 r6 = r4.Error;
 1076112:                 r5 = Object.create(r6.prototype);
 1076113:                 r14 = 'react-native-zip-archive: Native module not found. Please ensure the library is properly linked and you are using React Native >= 0.70.0';
 1076114:                 r15 = r5;
 1076115:                 r4 = new r16[r6](r15, r14);
 1076116:                 r4 = r4 instanceof Object ? r4 : r5;
 1076117:                 throw r4;
 1076118: case 105:
 1076119:                 r5 = r2.NativeEventEmitter;
 1076120:                 r14 = _closure0_slot1;
 1076121:                 r4 = Object.create(r5.prototype);
 1076122:                 r15 = r4;
 1076123:                 r2 = new r16[r5](r15, r14);
 1076124:                 r2 = r2 instanceof Object ? r2 : r4;
 1076125:                 _closure0_slot2 = r2;
 1076126: case 134:
 1076127:                 r8 = a0;
 1076128:                 r9 = a1;
 1076129:                 r6 = _closure0_slot1;
 1076130:                 r2 = global;
 1076131:                 r4 = r2.Array;
 1076132:                 r2 = r4.isArray;
 1076133:                 r2 = r2.bind(r4)(r8);
 1076134:                 if(r2) { _fun18482_ip = 278; continue _fun18482 }
 1076135: case 165:
 1076136:                 r5 = r6.zipFolder;
 1076137:                 r2 = _closure0_slot3;
 1076138:                 if(!(typeof r2 !== 'object')) { _fun18482_ip = 191; continue _fun18482 }
 1076139: case 183:
 1076140:                 r14 = 'Trying to call a non-function';
 1076141:                 r4 = throwTypeError(r15);
 1076142: case 191:
 1076143:                 r4 = r8.startsWith;
 1076144:                 r10 = 'file://';
 1076145:                 r11 = r4.bind(r8)(r10);
 1076146:                 r4 = r8;
 1076147:                 if(!r11) { _fun18482_ip = 224; continue _fun18482 }
 1076148: case 211:
 1076149:                 r11 = r8.slice;
 1076150:                 r0 = 7;
 1076151:                 r4 = r11.bind(r8)(r0);
 1076152: case 224:
 1076153:                 if(!(typeof r2 !== 'object')) { _fun18482_ip = 240; continue _fun18482 }
 1076154: case 232:
 1076155:                 r14 = 'Trying to call a non-function';
 1076156:                 r2 = throwTypeError(r15);
 1076157: case 240:
 1076158:                 r2 = r9.startsWith;
 1076159:                 r10 = r2.bind(r9)(r10);
 1076160:                 r2 = r9;
 1076161:                 if(!r10) { _fun18482_ip = 269; continue _fun18482 }
 1076162: case 256:
 1076163:                 r10 = r9.slice;
 1076164:                 r0 = 7;
 1076165:                 r2 = r10.bind(r9)(r0);
 1076166: case 269:
 1076167:                 r2 = r5.bind(r6)(r4, r2, r7);
 1076168:                 _fun18482_ip = 354; continue _fun18482;
 1076169: case 278:
 1076170:                 r5 = r6.zipFiles;
 1076171:                 r4 = r8.map;
 1076172:                 r3 = _closure0_slot3;
 1076173:                 r4 = r4.bind(r8)(r3);
 1076174:                 if(!(typeof r3 !== 'object')) { _fun18482_ip = 314; continue _fun18482 }
 1076175: case 306:
 1076176:                 r14 = 'Trying to call a non-function';
 1076177:                 r3 = throwTypeError(r15);
 1076178: case 314:
 1076179:                 r8 = r9.startsWith;
 1076180:                 r3 = 'file://';
 1076181:                 r8 = r8.bind(r9)(r3);
 1076182:                 r3 = r9;
 1076183:                 if(!r8) { _fun18482_ip = 347; continue _fun18482 }
 1076184: case 334:
 1076185:                 r8 = r9.slice;
 1076186:                 r0 = 7;
 1076187:                 r3 = r8.bind(r9)(r0);
 1076188: case 347:
 1076189:                 r2 = r5.bind(r6)(r4, r3, r7);
 1076190: case 354:
 1076191:                 return r2;
 1076192:             }
 1076193:         };
 1076194:         var _closure0_slot13 = r3;
 1076195:         r3 = function(a0, a1) { // Original name: unzipAssets, environment: r4
 1076196:             _fun18483: for(var _fun18483_ip = 0; ; ) switch(_fun18483_ip) {
 1076197: case 0:
 1076198:                 r2 = _closure0_slot1;
 1076199:                 if(r2) { _fun18483_ip = 121; continue _fun18483 }
 1076200: case 10:
 1076201:                 r2 = _closure0_slot0;
 1076202:                 r5 = r2.TurboModuleRegistry;
 1076203:                 r4 = r5.get;
 1076204:                 r3 = 'RNZipArchive';
 1076205:                 r3 = r4.bind(r5)(r3);
 1076206:                 _closure0_slot1 = r3;
 1076207:                 if(r3) { _fun18483_ip = 60; continue _fun18483 }
 1076208: case 41:
 1076209:                 r4 = r2.NativeModules;
 1076210:                 r4 = r4.RNZipArchive;
 1076211:                 _closure0_slot1 = r4;
 1076212:                 r3 = r4;
 1076213: case 60:
 1076214:                 if(r3) { _fun18483_ip = 92; continue _fun18483 }
 1076215: case 63:
 1076216:                 r3 = global;
 1076217:                 r5 = r3.Error;
 1076218:                 r4 = Object.create(r5.prototype);
 1076219:                 r9 = 'react-native-zip-archive: Native module not found. Please ensure the library is properly linked and you are using React Native >= 0.70.0';
 1076220:                 r10 = r4;
 1076221:                 r3 = new r11[r5](r10, r9);
 1076222:                 r3 = r3 instanceof Object ? r3 : r4;
 1076223:                 throw r3;
 1076224: case 92:
 1076225:                 r4 = r2.NativeEventEmitter;
 1076226:                 r9 = _closure0_slot1;
 1076227:                 r3 = Object.create(r4.prototype);
 1076228:                 r10 = r3;
 1076229:                 r2 = new r11[r4](r10, r9);
 1076230:                 r2 = r2 instanceof Object ? r2 : r3;
 1076231:                 _closure0_slot2 = r2;
 1076232: case 121:
 1076233:                 r4 = _closure0_slot1;
 1076234:                 r2 = r4.unzipAssets;
 1076235:                 if(r2) { _fun18483_ip = 163; continue _fun18483 }
 1076236: case 134:
 1076237:                 r2 = global;
 1076238:                 r5 = r2.Error;
 1076239:                 r3 = Object.create(r5.prototype);
 1076240:                 r9 = 'unzipAssets not supported on this platform';
 1076241:                 r10 = r3;
 1076242:                 r2 = new r11[r5](r10, r9);
 1076243:                 r2 = r2 instanceof Object ? r2 : r3;
 1076244:                 throw r2;
 1076245: case 163:
 1076246:                 r3 = r4.unzipAssets;
 1076247:                 r1 = _closure0_slot3;
 1076248:                 if(!(typeof r1 !== 'object')) { _fun18483_ip = 189; continue _fun18483 }
 1076249: case 181:
 1076250:                 r9 = 'Trying to call a non-function';
 1076251:                 r2 = throwTypeError(r10);
 1076252: case 189:
 1076253:                 r7 = a0;
 1076254:                 r2 = r7.startsWith;
 1076255:                 r5 = 'file://';
 1076256:                 r6 = r2.bind(r7)(r5);
 1076257:                 r2 = r7;
 1076258:                 if(!r6) { _fun18483_ip = 225; continue _fun18483 }
 1076259: case 212:
 1076260:                 r6 = r7.slice;
 1076261:                 r0 = 7;
 1076262:                 r2 = r6.bind(r7)(r0);
 1076263: case 225:
END SOURCE EXCERPT

## Function: writeTagsCsv

Occurrences: 684485

### Occurrence 1 (source line 684485)

SOURCE EXCERPT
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
  684605:                             r9 = r7.concat;
  684606:                             r8 = '/Tags.csv';
  684607:                             r7 = '';
  684608:                             r9 = r9.bind(r7)(r13, r8);
  684609:                             r8 = r12.join;
  684610:                             r7 = '\n';
  684611:                             r8 = r8.bind(r12)(r7);
  684612:                             r7 = 'tag\n';
  684613:                             r8 = r7 + r8;
  684614:                             r7 = 'utf8';
  684615:                             r7 = r10.bind(r11)(r9, r8, r7);
  684616:                             _closure1_slot4 = r5;
  684617:                             r2 = r5;
  684618:                             _closure1_slot3 = r5;
  684619: case 287: // try_end2
  684620:                             r5 = {'value': null, 'done': false};
  684621:                             r5[0] = r7;
  684622:                             return r5;
  684623: case 299: // try_start_3
  684624:                             r2 = r6;
  684625:                             _closure1_slot3 = r6;
  684626: case 306: // try_end3
  684627:                             r5 = {'value': null, 'done': true};
  684628:                             r5[0] = r0;
  684629:                             return r5;
  684630: case 318: // try_start_4
  684631:                             r2 = r6;
  684632:                             _closure1_slot3 = r6;
  684633:                             throw r0;
  684634: case 327: // try_end4 // catch_target0 // catch_target1 // catch_target2 // catch_target3 // catch_target4
  684635:                             CatchBlockStart(arg_register=5);
  684636:                             r2 = r6;
  684637:                             _closure1_slot3 = r6;
  684638:                             throw r5;
  684639: case 338:
  684640:                             r5 = 1;
  684641:                             if(!(r3 !== r5)) { _fun32832_ip = 373; continue _fun32832 }
  684642: case 345:
  684643:                             if(!(r3 !== r4)) { _fun32832_ip = 361; continue _fun32832 }
  684644: case 349:
  684645:                             r3 = {'value': undefined, 'done': true};
  684646:                             return r3;
  684647: case 361:
  684648:                             r3 = {'value': null, 'done': true};
  684649:                             r3[0] = r0;
  684650:                             return r3;
  684651: case 373:
  684652:                             throw r0;
  684653: case 375:
  684654:                             r0 = 3;
  684655:                             r2 = r0;
  684656:                             _closure1_slot3 = r0;
  684657:                             r16 = 'Generator functions may not be called on executing generators';
  684658:                             r0 = throwTypeError(r17);
  684659:                         }
  684660:                     };
  684661:                     return r1;
  684662:                 };
  684663:                 r1 = this;
  684664:                 r1 = r3.bind(r0)(r2, r1, r4);
  684665:                 return r1;
  684666:             };
  684667:             r6['writeTagsCsv'] = r17;
  684668:             r6['safeUnlink'] = r16;
  684669:             r6['alertInStudy'] = r15;
  684670:             r18 = r3.Object;
  684671:             r17 = r18.defineProperty;
  684672:             r16 = {'enumerable': true, 'get': null};
  684673:             r15 = function() { // Original name: get, environment: r4
  684674:                 r0 = _closure0_slot32;
  684675:                 return r0;
  684676:             };
  684677:             r16[1] = r15;
  684678:             r15 = 'titleTextStyle';
  684679:             r15 = r17.bind(r18)(r6, r15, r16);
  684680:             r6['BetaBadge'] = r14;
  684681:             r14 = function() { // Original name: OffBadge, environment: r4
  684682:                 r1 = _closure0_slot23;
  684683:                 r3 = r1.jsx;
  684684:                 r2 = _closure0_slot34;
  684685:                 r1 = {'accentColor': null, 'text': 'Off'};
  684686:                 r4 = _closure0_slot10;
  684687:                 r4 = r4.default;
  684688:                 r4 = r4.lightgrey1;
  684689:                 r1[0] = r4;
  684690:                 r0 = undefined;
  684691:                 r1 = r3.bind(r0)(r2, r1);
  684692:                 return r1;
  684693:             };
  684694:             r6['OffBadge'] = r14;
  684695:             r14 = function() { // Original name: OnBadge, environment: r4
  684696:                 r1 = _closure0_slot23;
  684697:                 r3 = r1.jsx;
  684698:                 r2 = _closure0_slot34;
  684699:                 r1 = {'accentColor': null, 'text': 'On'};
  684700:                 r4 = _closure0_slot10;
  684701:                 r4 = r4.default;
  684702:                 r4 = r4.lightgrey1;
  684703:                 r1[0] = r4;
  684704:                 r0 = undefined;
  684705:                 r1 = r3.bind(r0)(r2, r1);
  684706:                 return r1;
  684707:             };
  684708:             r6['OnBadge'] = r14;
  684709:             r14 = function(a0) { // Original name: SectionHeader, environment: r4
  684710:                 _fun15490: for(var _fun15490_ip = 0; ; ) switch(_fun15490_ip) {
  684711: case 0:
  684712:                     r2 = a0;
  684713:                     r16 = r2.title;
  684714:                     r17 = r2.icon;
  684715:                     r13 = r2.accentColor;
  684716:                     r12 = r2.beta;
  684717:                     r10 = r2.proBadge;
  684718:                     r9 = r2.onBadge;
  684719:                     r7 = r2.offBadge;
  684720:                     r19 = r2.style;
  684721:                     r8 = _closure0_slot23;
  684722:                     r4 = r8.jsxs;
  684723:                     r11 = _closure0_slot8;
  684724:                     r3 = r11.View;
  684725:                     r2 = {'style': null, 'children': null};
  684726:                     r5 = {'flexDirection': 'row', 'alignItems': 'center', 'paddingLeft': 20, 'paddingVertical': 15, 'backgroundColor': null};
  684727:                     r15 = _closure0_slot10;
  684728:                     r15 = r15.default;
  684729:                     r15 = r15.white;
  684730:                     r5[4] = r15;
  684731:                     r20 = r5;
  684732:                     r14 = copyDataProperties(r21, r20);
  684733:                     r2[0] = r5;
  684734:                     r15 = r8.jsx;
  684735:                     r5 = _closure0_slot1;
  684736:                     r14 = r5.default;
  684737:                     r5 = {'name': null, 'size': 20, 'color': null};
  684738:                     r5[0] = r17;
  684739:                     r5[2] = r13;
  684740:                     r1 = undefined;
  684741:                     r14 = r15.bind(r1)(r14, r5);
  684742:                     r5 = new Array(6);
  684743:                     r5[0] = r14;
  684744:                     r15 = r8.jsx;
  684745:                     r14 = r11.Text;
END SOURCE EXCERPT

## Function: prepareExport

Occurrences: 1059597

### Occurrence 1 (source line 1059597)

SOURCE EXCERPT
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
 1059690:                             r13 = _closure1_slot5;
 1059691:                             r9 = undefined;
 1059692:                             var _closure1_slot5 = r9;
 1059693:                             var _closure1_slot6 = r9;
 1059694:                             var _closure1_slot7 = r9;
 1059695:                             var _closure1_slot8 = r9;
 1059696:                             var _closure1_slot9 = r9;
 1059697:                             r16 = _closure0_slot4;
 1059698:                             r15 = r16.captureMessage;
 1059699:                             r14 = {'level': 'info', 'extra': null};
 1059700:                             r12 = {'deviceId': null, 'customerId': null, 'exportType': null, 'exportName': null, 'agg': null, 'numRecordings': null, 'numRecordingsShared': null};
 1059701:                             r20 = r13.uniqueId;
 1059702:                             r12[0] = r20;
 1059703:                             r20 = r13.customerId;
 1059704:                             r12[1] = r20;
 1059705:                             r12[2] = r19;
 1059706:                             r12[3] = r18;
 1059707:                             r12[4] = r17;
 1059708:                             r17 = r13.recordings;
 1059709:                             r17 = r17.length;
 1059710:                             r12[5] = r17;
 1059711:                             r17 = r11.length;
 1059712:                             r12[6] = r17;
 1059713:                             r14[1] = r12;
 1059714:                             r12 = 'Exporting recordings';
 1059715:                             r12 = r15.bind(r16)(r12, r14);
 1059716:                             r15 = _closure0_slot32;
 1059717:                             r14 = r15.find;
 1059718:                             r12 = function(a0) { // Environment: r7
 1059719:                                 r1 = a0;
 1059720:                                 r2 = r1.id;
 1059721:                                 r1 = _closure1_slot2;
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
 1059755:                             r8 = r9.all;
 1059756:                             r10 = r11.map;
 1059757:                             r7 = async function(a0) { // Environment: r7
 1059758:                                 r0 = undefined;
 1059759:                                 r1 = undefined;
 1059760:                                 r1 = arguments;
 1059761:                                 r4 = r1;
 1059762:                                 r3 = makeAsyncIterator;
 1059763:                                 r2 = function* (a0) { // Original name: ?anon_0_, environment: r1
 1059764:                                     r2 = a0;
 1059765:                                     var _closure2_slot0 = r2;
 1059766:                                     r0 = 0;
 1059767:                                     var _closure2_slot5 = r0;
 1059768:                                     var _closure2_slot6 = r0;
 1059769:                                     var _closure2_slot4 = r0;
 1059770:                                     r1 = function* (a0) { // Original name: ?anon_0_, environment: r1
 1059771:                                         _fun39519: for(var _fun39519_ip = 0; ; ) switch(_fun39519_ip) {
 1059772: case 0:
 1059773:                                             r0 = _closure2_slot6;
 1059774:                                             r2 = r0;
 1059775:                                             r4 = 2;
 1059776:                                             if(!(r0 !== r4)) { _fun39519_ip = 890; continue _fun39519 }
 1059777: case 20:
 1059778:                                             r0 = arguments[1];
 1059779:                                             r3 = a0;
 1059780:                                             r21 = r2;
 1059781:                                             r7 = 3;
 1059782:                                             r20 = 0;
 1059783:                                             r18 = undefined;
 1059784:                                             r5 = 1;
 1059785:                                             r16 = global;
 1059786:                                             r15 = 'file://';
 1059787:                                             r14 = '.csv';
 1059788:                                             r13 = '/';
 1059789:                                             r12 = '';
 1059790:                                             r11 = '.tmp';
 1059791:                                             r10 = 5;
 1059792:                                             r9 = 4;
 1059793:                                             r8 = null;
 1059794:                                             if(!(r21 !== r7)) { _fun39519_ip = 856; continue _fun39519 }
 1059795: case 83: // try_start_0
 1059796:                                             r2 = r4;
 1059797:                                             _closure2_slot6 = r4;
 1059798:                                             r21 = _closure2_slot5;
 1059799:                                             if(!(r20 !== r21)) { _fun39519_ip = 683; continue _fun39519 }
 1059800: case 101:
 1059801:                                             if(!(r5 !== r21)) { _fun39519_ip = 394; continue _fun39519 }
 1059802: case 108:
 1059803:                                             if(!(r4 !== r21)) { _fun39519_ip = 325; continue _fun39519 }
 1059804: case 115:
 1059805:                                             if(!(r7 !== r21)) { _fun39519_ip = 289; continue _fun39519 }
 1059806: case 122:
 1059807:                                             if(!(r9 !== r21)) { _fun39519_ip = 243; continue _fun39519 }
 1059808: case 126:
 1059809:                                             if(!(r3 !== r5)) { _fun39519_ip = 234; continue _fun39519 }
 1059810: case 130:
 1059811:                                             if(!(r3 !== r4)) { _fun39519_ip = 211; continue _fun39519 }
 1059812: case 134:
 1059813:                                             _closure2_slot4 = r20;
 1059814:                                             r21 = _closure2_slot1;
 1059815:                                             r21 = _env_r21_slot2;
 1059816:                                             if(!(r21 != r8)) { _fun39519_ip = 192; continue _fun39519 }
 1059817: case 150:
 1059818:                                             r21 = _closure2_slot1;
 1059819:                                             r22 = _closure2_slot2;
 1059820:                                             r23 = _env_r22_slot9;
 1059821:                                             r22 = r23.push;
 1059822:                                             r24 = _env_r21_slot2;
 1059823:                                             r21 = r16.HermesInternal;
 1059824:                                             r21 = r21.concat;
 1059825:                                             r21 = r21.bind(r15)(r24);
 1059826:                                             r21 = r22.bind(r23)(r21);
 1059827: case 192:
 1059828:                                             r2 = r7;
 1059829:                                             _closure2_slot6 = r7;
 1059830: case 199: // try_end0
 1059831:                                             r21 = {'value': undefined, 'done': true};
 1059832:                                             return r21;
 1059833: case 211: // try_start_1
 1059834:                                             _closure2_slot4 = r20;
 1059835:                                             r2 = r7;
 1059836:                                             _closure2_slot6 = r7;
 1059837: case 222: // try_end1
 1059838:                                             r21 = {'value': null, 'done': true};
 1059839:                                             r21[0] = r0;
 1059840:                                             return r21;
 1059841: case 234: // try_start_2
 1059842:                                             r2 = r7;
 1059843:                                             _closure2_slot6 = r7;
 1059844:                                             throw r0;
 1059845: case 243:
 1059846:                                             if(!(r3 !== r5)) { _fun39519_ip = 280; continue _fun39519 }
 1059847: case 247:
 1059848:                                             if(!(r3 !== r4)) { _fun39519_ip = 261; continue _fun39519 }
 1059849: case 251:
 1059850:                                             r21 = _closure2_slot1;
 1059851:                                             r21 = _env_r21_slot5;
 1059852:                                             throw r21;
 1059853: case 261:
 1059854:                                             r2 = r7;
 1059855:                                             _closure2_slot6 = r7;
 1059856: case 268: // try_end2
 1059857:                                             r21 = {'value': null, 'done': true};
 1059858:                                             r21[0] = r0;
 1059859:                                             return r21;
 1059860: case 280: // try_start_3
 1059861:                                             r2 = r7;
 1059862:                                             _closure2_slot6 = r7;
 1059863:                                             throw r0;
 1059864: case 289:
 1059865:                                             if(!(r3 !== r5)) { _fun39519_ip = 316; continue _fun39519 }
 1059866: case 293:
 1059867:                                             if(!(r3 === r4)) { _fun39519_ip = 411; continue _fun39519 }
 1059868: case 297:
 1059869:                                             r2 = r7;
 1059870:                                             _closure2_slot6 = r7;
 1059871: case 304: // try_end3
 1059872:                                             r21 = {'value': null, 'done': true};
 1059873:                                             r21[0] = r0;
 1059874:                                             return r21;
 1059875: case 316: // try_start_4
 1059876:                                             r2 = r7;
 1059877:                                             _closure2_slot6 = r7;
 1059878:                                             throw r0;
 1059879: case 325:
 1059880:                                             r21 = _closure2_slot1;
 1059881:                                             r22 = _closure2_slot2;
 1059882:                                             r23 = _closure2_slot3;
 1059883:                                             r6 = r23;
 1059884:                                             _closure2_slot4 = r20;
 1059885:                                             _env_r21_slot5 = r23;
 1059886:                                             r22 = _closure1_slot21;
 1059887:                                             r22 = r22.safeUnlink;
 1059888:                                             r21 = _env_r21_slot4;
 1059889:                                             r22 = r22.bind(r18)(r21);
 1059890:                                             _closure2_slot5 = r9;
 1059891:                                             r2 = r5;
 1059892:                                             _closure2_slot6 = r5;
 1059893: case 382: // try_end4
 1059894:                                             r21 = {'value': null, 'done': false};
 1059895:                                             r21[0] = r22;
 1059896:                                             return r21;
 1059897: case 394: // try_start_5
 1059898:                                             if(!(r3 !== r5)) { _fun39519_ip = 674; continue _fun39519 }
 1059899: case 401:
 1059900:                                             if(!(r3 !== r4)) { _fun39519_ip = 655; continue _fun39519 }
 1059901: case 408:
 1059902:                                             if(r0) { _fun39519_ip = 529; continue _fun39519 }
 1059903: case 411:
 1059904:                                             r22 = _closure2_slot1;
 1059905:                                             r21 = _closure2_slot2;
 1059906:                                             r24 = _closure1_slot33;
 1059907:                                             r21 = _closure1_slot0;
 1059908:                                             r23 = r21.path;
 1059909:                                             r21 = r16.HermesInternal;
 1059910:                                             r21 = r21.concat;
 1059911:                                             r21 = r21.bind(r12)(r24, r13, r23);
 1059912:                                             _closure1_slot3 = r21;
 1059913:                                             r21 = _closure1_slot1;
 1059914:                                             r21 = r21 + r11;
 1059915:                                             _closure1_slot4 = r21;
 1059916:                                             r21 = _closure2_slot1;
 1059917:                                             r22 = _closure2_slot2;
 1059918:                                             _closure2_slot4 = r5;
 1059919:                                             r22 = _closure1_slot21;
 1059920:                                             r22 = r22.queueExportTask;
 1059921:                                             r21 = async function() { // Environment: r21
 1059922:                                                 r0 = undefined;
 1059923:                                                 r1 = undefined;
 1059924:                                                 r1 = arguments;
 1059925:                                                 r4 = r1;
 1059926:                                                 r3 = makeAsyncIterator;
 1059927:                                                 r2 = function* () { // Original name: ?anon_0_, environment: r1
 1059928:                                                     r0 = 0;
 1059929:                                                     var _closure2_slot2 = r0;
 1059930:                                                     var _closure2_slot3 = r0;
 1059931:                                                     r1 = function* () { // Original name: ?anon_0_, environment: r1
 1059932:                                                         _fun39938: for(var _fun39938_ip = 0; ; ) switch(_fun39938_ip) {
 1059933: case 0:
 1059934:                                                             r0 = _closure2_slot3;
 1059935:                                                             r2 = r0;
 1059936:                                                             r4 = 2;
 1059937:                                                             if(!(r0 !== r4)) { _fun39938_ip = 1495; continue _fun39938 }
 1059938: case 20:
 1059939:                                                             r0 = arguments[1];
 1059940:                                                             r3 = arguments[0];
 1059941:                                                             r5 = r2;
 1059942:                                                             r6 = 3;
 1059943:                                                             if(!(r5 !== r6)) { _fun39938_ip = 1458; continue _fun39938 }
 1059944: case 39: // try_start_0
 1059945:                                                             r2 = r4;
 1059946:                                                             _closure2_slot3 = r4;
 1059947:                                                             r8 = _closure2_slot2;
 1059948:                                                             r5 = 0;
 1059949:                                                             if(!(r5 !== r8)) { _fun39938_ip = 1366; continue _fun39938 }
 1059950: case 59:
 1059951:                                                             r5 = 1;
 1059952:                                                             if(!(r5 !== r8)) { _fun39938_ip = 744; continue _fun39938 }
 1059953: case 69:
 1059954:                                                             if(!(r4 !== r8)) { _fun39938_ip = 493; continue _fun39938 }
 1059955: case 76:
 1059956:                                                             if(!(r6 !== r8)) { _fun39938_ip = 437; continue _fun39938 }
 1059957: case 83:
 1059958:                                                             r7 = 4;
 1059959:                                                             if(!(r7 !== r8)) { _fun39938_ip = 385; continue _fun39938 }
 1059960: case 93:
 1059961:                                                             r7 = 5;
 1059962:                                                             if(!(r7 !== r8)) { _fun39938_ip = 333; continue _fun39938 }
 1059963: case 103:
 1059964:                                                             r7 = 6;
 1059965:                                                             if(!(r7 !== r8)) { _fun39938_ip = 281; continue _fun39938 }
 1059966: case 113:
 1059967:                                                             r7 = 7;
 1059968:                                                             if(!(r7 !== r8)) { _fun39938_ip = 229; continue _fun39938 }
 1059969: case 120:
 1059970:                                                             r7 = 8;
 1059971:                                                             if(!(r7 !== r8)) { _fun39938_ip = 180; continue _fun39938 }
 1059972: case 127:
 1059973:                                                             if(!(r3 !== r5)) { _fun39938_ip = 171; continue _fun39938 }
 1059974: case 131:
 1059975:                                                             if(!(r3 !== r4)) { _fun39938_ip = 152; continue _fun39938 }
 1059976: case 135:
 1059977:                                                             r8 = _closure2_slot1;
 1059978:                                                             r7 = _env_r8_slot1;
 1059979:                                                             _env_r8_slot2 = r7;
 1059980:                                                             _fun39938_ip = 848; continue _fun39938;
 1059981: case 152:
 1059982:                                                             r2 = r6;
 1059983:                                                             _closure2_slot3 = r6;
 1059984: case 159: // try_end0
 1059985:                                                             r7 = {'value': null, 'done': true};
 1059986:                                                             r7[0] = r0;
 1059987:                                                             return r7;
 1059988: case 171: // try_start_1
 1059989:                                                             r2 = r6;
 1059990:                                                             _closure2_slot3 = r6;
 1059991:                                                             throw r0;
 1059992: case 180:
 1059993:                                                             if(!(r3 !== r5)) { _fun39938_ip = 220; continue _fun39938 }
 1059994: case 184:
 1059995:                                                             if(!(r3 !== r4)) { _fun39938_ip = 201; continue _fun39938 }
 1059996: case 188:
 1059997:                                                             r9 = _closure2_slot1;
 1059998:                                                             _env_r9_slot2 = r0;
 1059999:                                                             _fun39938_ip = 836; continue _fun39938;
 1060000: case 201:
 1060001:                                                             r2 = r6;
 1060002:                                                             _closure2_slot3 = r6;
 1060003: case 208: // try_end1
 1060004:                                                             r7 = {'value': null, 'done': true};
 1060005:                                                             r7[0] = r0;
 1060006:                                                             return r7;
 1060007: case 220: // try_start_2
 1060008:                                                             r2 = r6;
 1060009:                                                             _closure2_slot3 = r6;
 1060010:                                                             throw r0;
 1060011: case 229:
 1060012:                                                             if(!(r3 !== r5)) { _fun39938_ip = 272; continue _fun39938 }
 1060013: case 233:
 1060014:                                                             if(!(r3 !== r4)) { _fun39938_ip = 253; continue _fun39938 }
 1060015: case 237:
 1060016:                                                             r7 = _closure2_slot1;
 1060017:                                                             _env_r7_slot2 = r0;
END SOURCE EXCERPT

## Function: sqlite

Occurrences: 1061651

### Occurrence 1 (source line 1061651)

SOURCE EXCERPT
 1061643:                     };
 1061644:                     return r1;
 1061645:                 };
 1061646:                 r1 = this;
 1061647:                 r1 = r3.bind(r0)(r2, r1, r4);
 1061648:                 return r1;
 1061649:             };
 1061650:             var _closure0_slot40 = r6;
 1061651:             r1 = async function(a0, a1, a2, a3) { // Original name: sqlite, environment: r2
 1061652:                 r0 = undefined;
 1061653:                 r2 = undefined;
 1061654:                 r2 = arguments;
 1061655:                 r4 = r2;
 1061656:                 r3 = makeAsyncIterator;
 1061657:                 r2 = function* (a0, a1, a2, a3) { // Original name: ?anon_2_sqlite, environment: r2
 1061658:                     r2 = a0;
 1061659:                     var _closure1_slot0 = r2;
 1061660:                     r2 = a1;
 1061661:                     var _closure1_slot1 = r2;
 1061662:                     r2 = a2;
 1061663:                     var _closure1_slot2 = r2;
 1061664:                     r2 = a3;
 1061665:                     var _closure1_slot3 = r2;
 1061666:                     r0 = 0;
 1061667:                     var _closure1_slot8 = r0;
 1061668:                     var _closure1_slot9 = r0;
 1061669:                     var _closure1_slot7 = r0;
 1061670:                     r1 = function* (a0, a1, a2, a3) { // Original name: ?anon_2_sqlite, environment: r1
 1061671:                         _fun34872: for(var _fun34872_ip = 0; ; ) switch(_fun34872_ip) {
 1061672: case 0:
 1061673:                             r0 = _closure1_slot9;
 1061674:                             r2 = r0;
 1061675:                             r4 = 2;
 1061676:                             if(!(r0 !== r4)) { _fun34872_ip = 1691; continue _fun34872 }
 1061677: case 20:
 1061678:                             r0 = a1;
 1061679:                             r3 = a0;
 1061680:                             r29 = r2;
 1061681:                             r7 = 3;
 1061682:                             r5 = 1;
 1061683:                             r28 = 0;
 1061684:                             r26 = undefined;
 1061685:                             r25 = 'PRAGMA mmap_size=268435456;';
 1061686:                             r24 = 4;
 1061687:                             r23 = global;
 1061688:                             r22 = 'failed sqlite';
 1061689:                             r21 = 'detailsScreen.alerts.failedToExport.title';
 1061690:                             r20 = 'detailsScreen.alerts.failedToExport.message';
 1061691:                             r19 = 5;
 1061692:                             r18 = 'CREATE TABLE IF NOT EXISTS StudyMetadata (title TEXT, description TEXT, asked TEXT, optional BOOLEAN, value TEXT);';
 1061693:                             r17 = '/';
 1061694:                             r16 = 'utf8';
 1061695:                             r15 = 6;
 1061696:                             r14 = 7;
 1061697:                             r13 = ', ';
 1061698:                             r12 = ';';
 1061699:                             r11 = 'INSERT INTO Tags VALUES ';
 1061700:                             r10 = 'CREATE TABLE IF NOT EXISTS Tags (tag TEXT);';
 1061701:                             r9 = null;
 1061702:                             r8 = 'INSERT INTO StudyMetadata VALUES ';
 1061703:                             if(!(r29 !== r7)) { _fun34872_ip = 1657; continue _fun34872 }
 1061704: case 113: // try_start_0
 1061705:                             r2 = r4;
 1061706:                             _closure1_slot9 = r4;
 1061707:                             r29 = _closure1_slot8;
 1061708:                             if(!(r28 !== r29)) { _fun34872_ip = 1348; continue _fun34872 }
 1061709: case 131:
 1061710:                             if(!(r5 !== r29)) { _fun34872_ip = 1317; continue _fun34872 }
 1061711: case 138:
 1061712:                             if(!(r4 !== r29)) { _fun34872_ip = 1158; continue _fun34872 }
 1061713: case 145:
 1061714:                             if(!(r7 !== r29)) { _fun34872_ip = 1063; continue _fun34872 }
 1061715: case 152:
 1061716:                             if(!(r24 !== r29)) { _fun34872_ip = 568; continue _fun34872 }
 1061717: case 159:
 1061718:                             if(!(r19 !== r29)) { _fun34872_ip = 470; continue _fun34872 }
 1061719: case 166:
 1061720:                             if(!(r15 !== r29)) { _fun34872_ip = 277; continue _fun34872 }
 1061721: case 170:
 1061722:                             if(!(r3 !== r5)) { _fun34872_ip = 268; continue _fun34872 }
 1061723: case 174:
 1061724:                             if(!(r3 !== r4)) { _fun34872_ip = 227; continue _fun34872 }
 1061725: case 178:
 1061726:                             _closure1_slot7 = r28;
 1061727:                             r29 = _closure1_slot4;
 1061728:                             r30 = _env_r29_slot4;
 1061729:                             r29 = r30.close;
 1061730:                             r29 = r29.bind(r30)();
 1061731:                             r29 = _closure1_slot4;
 1061732:                             r30 = _env_r29_slot1;
 1061733:                             r2 = r7;
 1061734:                             _closure1_slot9 = r7;
 1061735: case 215: // try_end0
 1061736:                             r29 = {'value': null, 'done': true};
 1061737:                             r29[0] = r30;
 1061738:                             return r29;
 1061739: case 227: // try_start_1
 1061740:                             _closure1_slot7 = r28;
 1061741:                             r29 = _closure1_slot4;
 1061742:                             r30 = _env_r29_slot4;
 1061743:                             r29 = r30.close;
 1061744:                             r29 = r29.bind(r30)();
 1061745:                             r2 = r7;
 1061746:                             _closure1_slot9 = r7;
 1061747: case 256: // try_end1
 1061748:                             r29 = {'value': null, 'done': true};
 1061749:                             r29[0] = r0;
 1061750:                             return r29;
 1061751: case 268: // try_start_2
 1061752:                             r2 = r7;
 1061753:                             _closure1_slot9 = r7;
 1061754:                             throw r0;
 1061755: case 277:
 1061756:                             if(!(r3 !== r5)) { _fun34872_ip = 461; continue _fun34872 }
 1061757: case 284:
 1061758:                             if(!(r3 !== r4)) { _fun34872_ip = 420; continue _fun34872 }
 1061759: case 291:
 1061760:                             r29 = _closure1_slot4;
 1061761:                             r32 = _closure1_slot5;
 1061762:                             _env_r29_slot14 = r0;
 1061763:                             r33 = r23.JSON;
 1061764:                             r31 = r33.parse;
 1061765:                             r30 = _env_r29_slot14;
 1061766:                             r30 = r31.bind(r33)(r30);
 1061767:                             _env_r29_slot15 = r30;
 1061768:                             r33 = _env_r29_slot15;
 1061769:                             r31 = r33.map;
 1061770:                             r30 = function(a0) {
 1061771:                                 _fun37708: for(var _fun37708_ip = 0; ; ) switch(_fun37708_ip) {
 1061772: case 0:
 1061773:                                     r2 = a0;
 1061774:                                     r6 = r2.title;
 1061775:                                     r0 = null;
 1061776:                                     r1 = r6 == r0;
 1061777:                                     r10 = 'NULL';
 1061778:                                     r9 = r10;
 1061779:                                     if(r1) { _fun37708_ip = 105; continue _fun37708 }
 1061780: case 24:
 1061781:                                     r3 = global;
 1061782:                                     r5 = r3.Array;
 1061783:                                     r4 = r5.isArray;
 1061784:                                     r4 = r4.bind(r5)(r6);
 1061785:                                     if(r4) { _fun37708_ip = 68; continue _fun37708 }
 1061786: case 45:
 1061787:                                     r4 = r3.HermesInternal;
 1061788:                                     r5 = r4.concat;
 1061789:                                     r4 = '"';
 1061790:                                     r9 = r5.bind(r4)(r6, r4);
 1061791:                                     _fun37708_ip = 105; continue _fun37708;
 1061792: case 68:
 1061793:                                     r5 = r3.JSON;
 1061794:                                     r4 = r5.stringify;
 1061795:                                     r5 = r4.bind(r5)(r6);
 1061796:                                     r3 = r3.HermesInternal;
 1061797:                                     r4 = r3.concat;
 1061798:                                     r3 = '"';
 1061799:                                     r9 = r4.bind(r3)(r5, r3);
 1061800: case 105:
 1061801:                                     r6 = r2.description;
 1061802:                                     r1 = r6 == r0;
 1061803:                                     r8 = r10;
 1061804:                                     if(r1) { _fun37708_ip = 201; continue _fun37708 }
 1061805: case 120:
 1061806:                                     r3 = global;
 1061807:                                     r5 = r3.Array;
 1061808:                                     r4 = r5.isArray;
 1061809:                                     r4 = r4.bind(r5)(r6);
 1061810:                                     if(r4) { _fun37708_ip = 164; continue _fun37708 }
 1061811: case 141:
 1061812:                                     r4 = r3.HermesInternal;
 1061813:                                     r5 = r4.concat;
 1061814:                                     r4 = '"';
 1061815:                                     r8 = r5.bind(r4)(r6, r4);
 1061816:                                     _fun37708_ip = 201; continue _fun37708;
 1061817: case 164:
 1061818:                                     r5 = r3.JSON;
 1061819:                                     r4 = r5.stringify;
 1061820:                                     r5 = r4.bind(r5)(r6);
 1061821:                                     r3 = r3.HermesInternal;
 1061822:                                     r4 = r3.concat;
 1061823:                                     r3 = '"';
 1061824:                                     r8 = r4.bind(r3)(r5, r3);
 1061825: case 201:
 1061826:                                     r6 = r2.asked;
 1061827:                                     r1 = r6 == r0;
 1061828:                                     r7 = r10;
 1061829:                                     if(r1) { _fun37708_ip = 298; continue _fun37708 }
 1061830: case 217:
 1061831:                                     r3 = global;
 1061832:                                     r5 = r3.Array;
 1061833:                                     r4 = r5.isArray;
 1061834:                                     r4 = r4.bind(r5)(r6);
 1061835:                                     if(r4) { _fun37708_ip = 261; continue _fun37708 }
 1061836: case 238:
 1061837:                                     r4 = r3.HermesInternal;
 1061838:                                     r5 = r4.concat;
 1061839:                                     r4 = '"';
 1061840:                                     r7 = r5.bind(r4)(r6, r4);
 1061841:                                     _fun37708_ip = 298; continue _fun37708;
 1061842: case 261:
 1061843:                                     r5 = r3.JSON;
 1061844:                                     r4 = r5.stringify;
 1061845:                                     r5 = r4.bind(r5)(r6);
 1061846:                                     r3 = r3.HermesInternal;
 1061847:                                     r4 = r3.concat;
 1061848:                                     r3 = '"';
 1061849:                                     r7 = r4.bind(r3)(r5, r3);
 1061850: case 298:
 1061851:                                     r6 = r2.optional;
 1061852:                                     r5 = r2.value;
 1061853:                                     r0 = r5 == r0;
 1061854:                                     if(r0) { _fun37708_ip = 397; continue _fun37708 }
 1061855: case 316:
 1061856:                                     r2 = global;
 1061857:                                     r4 = r2.Array;
 1061858:                                     r3 = r4.isArray;
 1061859:                                     r3 = r3.bind(r4)(r5);
 1061860:                                     if(r3) { _fun37708_ip = 360; continue _fun37708 }
 1061861: case 337:
 1061862:                                     r3 = r2.HermesInternal;
 1061863:                                     r4 = r3.concat;
 1061864:                                     r3 = '"';
 1061865:                                     r10 = r4.bind(r3)(r5, r3);
 1061866:                                     _fun37708_ip = 397; continue _fun37708;
 1061867: case 360:
 1061868:                                     r4 = r2.JSON;
 1061869:                                     r3 = r4.stringify;
 1061870:                                     r4 = r3.bind(r4)(r5);
 1061871:                                     r2 = r2.HermesInternal;
 1061872:                                     r3 = r2.concat;
 1061873:                                     r2 = '"';
 1061874:                                     r10 = r3.bind(r2)(r4, r2);
 1061875: case 397:
 1061876:                                     r2 = global;
 1061877:                                     r2 = r2.HermesInternal;
 1061878:                                     r5 = r2.concat;
 1061879:                                     r11 = ')';
 1061880:                                     r3 = ', ';
 1061881:                                     r21 = '(';
 1061882:                                     r20 = r9;
 1061883:                                     r19 = r3;
 1061884:                                     r18 = r8;
 1061885:                                     r17 = r3;
 1061886:                                     r16 = r7;
 1061887:                                     r15 = r3;
 1061888:                                     r14 = r6;
 1061889:                                     r13 = r3;
 1061890:                                     r12 = r10;
 1061891:                                     r2 = r22[r5](r21, r20, r19, r18, r17, r16, r15, r14, r13, r12, r11);
 1061892:                                     return r2;
 1061893:                                 }
 1061894:                             };
 1061895:                             r31 = r31.bind(r33)(r30);
 1061896:                             r30 = r31.join;
 1061897:                             r31 = r30.bind(r31)(r13);
 1061898:                             r30 = r23.HermesInternal;
 1061899:                             r30 = r30.concat;
 1061900:                             r30 = r30.bind(r8)(r31, r12);
 1061901:                             _env_r29_slot16 = r30;
 1061902:                             r31 = _env_r29_slot10;
 1061903:                             r30 = r31.push;
 1061904:                             r34 = _env_r32_slot43;
 1061905:                             r33 = _env_r29_slot4;
 1061906:                             r32 = _env_r29_slot16;
 1061907:                             r29 = new Array(0);
 1061908:                             r29 = r34.bind(r28)(r33, r32, r29);
 1061909:                             r29 = r30.bind(r31)(r29);
 1061910:                             _fun34872_ip = 838; continue _fun34872;
 1061911: case 420:
 1061912:                             _closure1_slot7 = r28;
 1061913:                             r29 = _closure1_slot4;
 1061914:                             r30 = _env_r29_slot4;
 1061915:                             r29 = r30.close;
 1061916:                             r29 = r29.bind(r30)();
 1061917:                             r2 = r7;
 1061918:                             _closure1_slot9 = r7;
 1061919: case 449: // try_end2
 1061920:                             r29 = {'value': null, 'done': true};
 1061921:                             r29[0] = r0;
 1061922:                             return r29;
 1061923: case 461: // try_start_3
 1061924:                             r2 = r7;
 1061925:                             _closure1_slot9 = r7;
 1061926:                             throw r0;
 1061927: case 470:
 1061928:                             if(!(r3 !== r5)) { _fun34872_ip = 559; continue _fun34872 }
 1061929: case 474:
 1061930:                             if(!(r3 !== r4)) { _fun34872_ip = 518; continue _fun34872 }
 1061931: case 478:
 1061932:                             r29 = _closure1_slot4;
 1061933:                             r30 = _env_r29_slot9;
 1061934:                             r30 = r30 + 1;
 1061935:                             _env_r29_slot9 = r30;
 1061936:                             r30 = _env_r29_slot9;
 1061937:                             r29 = _env_r29_slot6;
 1061938:                             r29 = r29.length;
 1061939:                             if(!(!(r30 < r29))) { _fun34872_ip = 978; continue _fun34872 }
 1061940: case 513:
 1061941:                             _fun34872_ip = 669; continue _fun34872;
 1061942: case 518:
 1061943:                             _closure1_slot7 = r28;
 1061944:                             r29 = _closure1_slot4;
 1061945:                             r30 = _env_r29_slot4;
 1061946:                             r29 = r30.close;
 1061947:                             r29 = r29.bind(r30)();
 1061948:                             r2 = r7;
 1061949:                             _closure1_slot9 = r7;
 1061950: case 547: // try_end3
 1061951:                             r29 = {'value': null, 'done': true};
 1061952:                             r29[0] = r0;
 1061953:                             return r29;
 1061954: case 559: // try_start_4
 1061955:                             r2 = r7;
 1061956:                             _closure1_slot9 = r7;
 1061957:                             throw r0;
 1061958: case 568:
 1061959:                             if(!(r3 !== r5)) { _fun34872_ip = 1054; continue _fun34872 }
 1061960: case 575:
 1061961:                             if(!(r3 !== r4)) { _fun34872_ip = 1013; continue _fun34872 }
 1061962: case 582:
 1061963:                             r29 = _closure1_slot4;
 1061964:                             _env_r29_slot5 = r0;
 1061965:                             r32 = _env_r29_slot5;
 1061966:                             r31 = r32.filter;
 1061967:                             r30 = function(a0) {
 1061968:                                 r2 = a0;
 1061969:                                 r1 = r2.endsWith;
 1061970:                                 r0 = '.csv';
 1061971:                                 r0 = r1.bind(r2)(r0);
 1061972:                                 return r0;
 1061973:                             };
 1061974:                             r30 = r31.bind(r32)(r30);
 1061975:                             _env_r29_slot6 = r30;
 1061976:                             r32 = _env_r29_slot5;
 1061977:                             r31 = r32.find;
 1061978:                             r30 = function(a0) {
 1061979:                                 r2 = 'StudyMetadata.json';
 1061980:                                 r1 = a0;
 1061981:                                 r0 = r1 === r2;
 1061982:                                 return r0;
 1061983:                             };
 1061984:                             r30 = r31.bind(r32)(r30);
 1061985:                             _env_r29_slot7 = r30;
 1061986:                             r30 = async function() { // Original name: _loop, environment: r29
 1061987:                                 r0 = undefined;
 1061988:                                 r2 = undefined;
 1061989:                                 r2 = arguments;
 1061990:                                 r4 = r2;
 1061991:                                 r3 = makeAsyncIterator;
 1061992:                                 r2 = function* () { // Original name: ?anon_2__loop, environment: r2
 1061993:                                     r0 = 0;
 1061994:                                     var _closure0_slot1 = r0;
 1061995:                                     var _closure0_slot2 = r0;
 1061996:                                     r1 = function* () { // Original name: ?anon_2__loop, environment: r1
 1061997:                                         _fun39521: for(var _fun39521_ip = 0; ; ) switch(_fun39521_ip) {
 1061998: case 0:
 1061999:                                             r0 = _closure0_slot2;
 1062000:                                             r2 = r0;
 1062001:                                             r4 = 2;
 1062002:                                             if(!(r0 !== r4)) { _fun39521_ip = 375; continue _fun39521 }
 1062003: case 20:
 1062004:                                             r0 = arguments[1];
 1062005:                                             r3 = arguments[0];
 1062006:                                             r5 = r2;
 1062007:                                             r6 = 3;
 1062008:                                             if(!(r5 !== r6)) { _fun39521_ip = 338; continue _fun39521 }
 1062009: case 39: // try_start_0
 1062010:                                             r2 = r4;
 1062011:                                             _closure0_slot2 = r4;
 1062012:                                             r5 = _closure0_slot1;
 1062013:                                             r13 = 0;
 1062014:                                             if(!(r13 !== r5)) { _fun39521_ip = 153; continue _fun39521 }
 1062015: case 56:
 1062016:                                             r9 = 1;
 1062017:                                             if(!(r3 !== r9)) { _fun39521_ip = 144; continue _fun39521 }
 1062018: case 63:
 1062019:                                             if(!(r3 !== r4)) { _fun39521_ip = 125; continue _fun39521 }
 1062020: case 67:
 1062021:                                             r7 = _closure0_slot0;
 1062022:                                             r8 = _env_r7_slot3;
 1062023:                                             if(!r8) { _fun39521_ip = 106; continue _fun39521 }
 1062024: case 78:
 1062025:                                             r5 = _env_r7_slot9;
 1062026:                                             r7 = _env_r7_slot6;
 1062027:                                             r7 = r7.length;
 1062028:                                             r5 = r5 + r9;
 1062029:                                             r7 = r5 / r7;
 1062030:                                             r5 = undefined;
 1062031:                                             r5 = r8.bind(r5)(r7);
 1062032: case 106:
 1062033:                                             r2 = r6;
 1062034:                                             _closure0_slot2 = r6;
 1062035: case 113: // try_end0
 1062036:                                             r5 = {'value': undefined, 'done': true};
 1062037:                                             return r5;
 1062038: case 125: // try_start_1
 1062039:                                             r2 = r6;
 1062040:                                             _closure0_slot2 = r6;
 1062041: case 132: // try_end1
 1062042:                                             r5 = {'value': null, 'done': true};
 1062043:                                             r5[0] = r0;
 1062044:                                             return r5;
 1062045: case 144: // try_start_2
 1062046:                                             r2 = r6;
 1062047:                                             _closure0_slot2 = r6;
 1062048:                                             throw r0;
 1062049: case 153:
 1062050:                                             r5 = 1;
 1062051:                                             if(!(r3 !== r5)) { _fun39521_ip = 318; continue _fun39521 }
 1062052: case 163:
 1062053:                                             if(!(r3 !== r4)) { _fun39521_ip = 299; continue _fun39521 }
 1062054: case 170:
 1062055:                                             var _closure0_slot0 = r8;
 1062056:                                             NewInnerEnvironmentToken(dest_register=7, parent_register=8, number_of_slots=3);
 1062057:                                             r11 = undefined;
 1062058:                                             _env_r7_slot0 = r11;
 1062059:                                             _env_r7_slot1 = r11;
 1062060:                                             _env_r7_slot2 = r11;
 1062061:                                             r10 = _env_r8_slot6;
 1062062:                                             r9 = _env_r8_slot9;
 1062063:                                             r9 = r10[r9];
 1062064:                                             r12 = r9.substring;
 1062065:                                             r14 = r9.length;
 1062066:                                             r10 = 4;
 1062067:                                             r10 = r14 - r10;
 1062068:                                             r10 = r12.bind(r9)(r13, r10);
 1062069:                                             _env_r7_slot0 = r10;
 1062070:                                             r10 = _env_r10_slot40;
 1062071:                                             r12 = _env_r8_slot0;
 1062072:                                             r8 = '/';
 1062073:                                             r8 = r12 + r8;
 1062074:                                             r9 = r8 + r9;
 1062075:                                             r8 = false;
 1062076:                                             r7 = async function(a0) { // Environment: r7
 1062077:                                                 r0 = undefined;
 1062078:                                                 r1 = undefined;
 1062079:                                                 r1 = arguments;
 1062080:                                                 r4 = r1;
 1062081:                                                 r3 = makeAsyncIterator;
 1062082:                                                 r2 = function* (a0) { // Original name: ?anon_0_, environment: r1
 1062083:                                                     r2 = a0;
 1062084:                                                     var _closure0_slot0 = r2;
 1062085:                                                     r0 = 0;
 1062086:                                                     var _closure0_slot3 = r0;
 1062087:                                                     var _closure0_slot2 = r0;
 1062088:                                                     r1 = function* (a0) { // Original name: ?anon_0_, environment: r1
 1062089:                                                         _fun39939: for(var _fun39939_ip = 0; ; ) switch(_fun39939_ip) {
 1062090: case 0:
 1062091:                                                             r0 = _closure0_slot2;
 1062092:                                                             r2 = r0;
 1062093:                                                             r4 = 2;
 1062094:                                                             if(!(r0 !== r4)) { _fun39939_ip = 690; continue _fun39939 }
 1062095: case 20:
 1062096:                                                             r0 = arguments[1];
 1062097:                                                             r3 = a0;
 1062098:                                                             r5 = r2;
 1062099:                                                             r6 = 3;
 1062100:                                                             if(!(r5 !== r6)) { _fun39939_ip = 653; continue _fun39939 }
 1062101: case 39: // try_start_0
 1062102:                                                             r2 = r4;
 1062103:                                                             _closure0_slot2 = r4;
 1062104:                                                             r5 = _closure0_slot3;
 1062105:                                                             r17 = 0;
 1062106:                                                             if(!(r17 !== r5)) { _fun39939_ip = 98; continue _fun39939 }
 1062107: case 56:
 1062108:                                                             r5 = 1;
 1062109:                                                             if(!(r3 !== r5)) { _fun39939_ip = 89; continue _fun39939 }
 1062110: case 63:
 1062111:                                                             if(!(r3 === r4)) { _fun39939_ip = 361; continue _fun39939 }
 1062112: case 70:
 1062113:                                                             r2 = r6;
 1062114:                                                             _closure0_slot2 = r6;
 1062115: case 77: // try_end0
 1062116:                                                             r5 = {'value': null, 'done': true};
 1062117:                                                             r5[0] = r0;
 1062118:                                                             return r5;
 1062119: case 89: // try_start_1
 1062120:                                                             r2 = r6;
 1062121:                                                             _closure0_slot2 = r6;
 1062122:                                                             throw r0;
 1062123: case 98:
 1062124:                                                             r16 = _closure0_slot0;
 1062125:                                                             r9 = new Array(0);
 1062126:                                                             r5 = _env_r7_slot2;
 1062127:                                                             r10 = null;
 1062128:                                                             if(!(r5 == r10)) { _fun39939_ip = 352; continue _fun39939 }
 1062129: case 122:
 1062130:                                                             r8 = r16[r0];
 1062131:                                                             r5 = r8.split;
 1062132:                                                             r12 = ',';
 1062133:                                                             r8 = r5.bind(r8)(r12);
 1062134:                                                             r11 = r16[r1];
 1062135:                                                             r5 = r11.split;
 1062136:                                                             r5 = r5.bind(r11)(r12);
 1062137:                                                             var _closure0_slot1 = r5;
 1062138:                                                             if(!(r5 == r10)) { _fun39939_ip = 166; continue _fun39939 }
 1062139: case 162:
 1062140:                                                             _closure0_slot1 = r8;
 1062141: case 166:
 1062142:                                                             r10 = _closure0_slot1;
 1062143:                                                             var _closure1_slot0 = r10;
 1062144:                                                             r18 = _env_r7_slot0;
 1062145:                                                             r10 = r8.map;
 1062146:                                                             r5 = function(a0, a1) { // Environment: r5
 1062147:                                                                 _fun39969: for(var _fun39969_ip = 0; ; ) switch(_fun39969_ip) {
 1062148: case 0:
 1062149:                                                                     r4 = a0;
 1062150:                                                                     r3 = r4.replace;
 1062151:                                                                     r2 = '_';
 1062152:                                                                     r1 = / /g;
 1062153:                                                                     r5 = r3.bind(r4)(r1, r2);
 1062154:                                                                     r2 = _closure1_slot0;
 1062155:                                                                     r1 = a1;
 1062156:                                                                     r3 = r2[r1];
 1062157:                                                                     r1 = global;
 1062158:                                                                     r2 = r1.isNaN;
 1062159:                                                                     r0 = undefined;
 1062160:                                                                     r2 = r2.bind(r0)(r3);
 1062161:                                                                     if(r2) { _fun39969_ip = 125; continue _fun39969 }
 1062162: case 64:
 1062163:                                                                     r4 = r3.includes;
 1062164:                                                                     r2 = '.';
 1062165:                                                                     r2 = r4.bind(r3)(r2);
 1062166:                                                                     if(r2) { _fun39969_ip = 119; continue _fun39969 }
 1062167: case 81:
 1062168:                                                                     r4 = r3.includes;
 1062169:                                                                     r2 = 'e';
 1062170:                                                                     r2 = r4.bind(r3)(r2);
 1062171:                                                                     if(r2) { _fun39969_ip = 119; continue _fun39969 }
 1062172: case 98:
 1062173:                                                                     r4 = r3.includes;
 1062174:                                                                     r2 = 'E';
 1062175:                                                                     r2 = r4.bind(r3)(r2);
 1062176:                                                                     r4 = 'INTEGER';
 1062177:                                                                     if(!r2) { _fun39969_ip = 167; continue _fun39969 }
 1062178: case 119:
 1062179:                                                                     r4 = 'REAL';
 1062180:                                                                     _fun39969_ip = 167; continue _fun39969;
 1062181: case 125:
 1062182:                                                                     r2 = r3.toLowerCase;
 1062183:                                                                     r6 = r2.bind(r3)();
 1062184:                                                                     r2 = 'true';
 1062185:                                                                     if(!(r6 !== r2)) { _fun39969_ip = 163; continue _fun39969 }
 1062186: case 142:
 1062187:                                                                     r2 = r3.toLowerCase;
 1062188:                                                                     r3 = r2.bind(r3)();
 1062189:                                                                     r4 = 'TEXT';
 1062190:                                                                     r2 = 'false';
 1062191:                                                                     if(!(r3 === r2)) { _fun39969_ip = 167; continue _fun39969 }
 1062192: case 163:
 1062193:                                                                     r4 = 'BOOLEAN';
 1062194: case 167:
 1062195:                                                                     r1 = r1.HermesInternal;
 1062196:                                                                     r3 = r1.concat;
 1062197:                                                                     r2 = ' ';
 1062198:                                                                     r1 = '';
 1062199:                                                                     r1 = r3.bind(r1)(r5, r2, r4);
 1062200:                                                                     return r1;
 1062201:                                                                 }
 1062202:                                                             };
 1062203:                                                             r10 = r10.bind(r8)(r5);
 1062204:                                                             r5 = r10.join;
 1062205:                                                             r12 = ', ';
 1062206:                                                             r25 = r5.bind(r10)(r12);
 1062207:                                                             r5 = global;
 1062208:                                                             r10 = r5.HermesInternal;
 1062209:                                                             r14 = r10.concat;
 1062210:                                                             r24 = ');';
 1062211:                                                             r26 = '" (';
 1062212:                                                             r28 = 'CREATE TABLE IF NOT EXISTS "';
 1062213:                                                             r27 = r18;
 1062214:                                                             r10 = r29[r14](r28, r27, r26, r25, r24);
 1062215:                                                             r8 = r8.length;
 1062216:                                                             _env_r7_slot1 = r8;
 1062217:                                                             r13 = r5.Array;
 1062218:                                                             r11 = _env_r7_slot1;
 1062219:                                                             r8 = undefined;
 1062220:                                                             r13 = r13.bind(r8)(r11);
 1062221:                                                             r11 = r13.fill;
 1062222:                                                             r8 = '?';
 1062223:                                                             r11 = r11.bind(r13)(r8);
 1062224:                                                             r8 = r11.join;
 1062225:                                                             r12 = r8.bind(r11)(r12);
 1062226:                                                             r5 = r5.HermesInternal;
 1062227:                                                             r11 = r5.concat;
 1062228:                                                             r8 = ')';
 1062229:                                                             r5 = '(';
 1062230:                                                             r5 = r11.bind(r5)(r12, r8);
 1062231:                                                             _env_r7_slot2 = r5;
 1062232:                                                             r8 = r9.push;
 1062233:                                                             r5 = new Array(1);
 1062234:                                                             r5[0] = r10;
 1062235:                                                             r5 = r8.bind(r9)(r5);
 1062236:                                                             r5 = r16.shift;
 1062237:                                                             r5 = r5.bind(r16)();
 1062238: case 352:
 1062239:                                                             r5 = r16.length;
 1062240:                                                             if(!(!(r5 > r17))) { _fun39939_ip = 380; continue _fun39939 }
 1062241: case 361:
 1062242:                                                             r2 = r6;
 1062243:                                                             _closure0_slot2 = r6;
 1062244: case 368: // try_end1
 1062245:                                                             r5 = {'value': undefined, 'done': true};
 1062246:                                                             return r5;
 1062247: case 380: // try_start_2
 1062248:                                                             r11 = _env_r7_slot0;
 1062249:                                                             r5 = global;
 1062250:                                                             r5 = r5.HermesInternal;
 1062251:                                                             r10 = r5.concat;
 1062252:                                                             r8 = '" VALUES ';
 1062253:                                                             r5 = 'INSERT INTO "';
 1062254:                                                             r12 = r10.bind(r5)(r11, r8);
 1062255:                                                             r11 = new Array(0);
 1062256:                                                             r5 = r16.length;
 1062257:                                                             r8 = r17 < r5;
 1062258:                                                             r5 = 1;
 1062259:                                                             r15 = '';
 1062260:                                                             r14 = ',';
 1062261:                                                             r13 = 0;
 1062262:                                                             r10 = r12;
 1062263:                                                             if(!r8) { _fun39939_ip = 570; continue _fun39939 }
 1062264: case 446:
 1062265:                                                             r18 = r16[r13];
 1062266:                                                             r8 = r18.split;
 1062267:                                                             r22 = r8.bind(r18)(r14);
 1062268:                                                             r21 = r22.length;
 1062269:                                                             r18 = _env_r7_slot1;
 1062270:                                                             r8 = r13;
 1062271:                                                             r20 = r12;
 1062272:                                                             r19 = r20;
 1062273:                                                             if(!(r21 === r18)) { _fun39939_ip = 551; continue _fun39939 }
 1062274: case 482:
 1062275:                                                             r21 = r14;
 1062276:                                                             if(!(r8 === r17)) { _fun39939_ip = 492; continue _fun39939 }
 1062277: case 489:
 1062278:                                                             r21 = r15;
 1062279: case 492:
 1062280:                                                             r18 = _env_r7_slot2;
 1062281:                                                             r18 = r21 + r18;
 1062282:                                                             r21 = r20 + r18;
 1062283:                                                             r18 = r22.length;
 1062284:                                                             r18 = r17 < r18;
 1062285:                                                             r20 = 0;
 1062286:                                                             r19 = r21;
 1062287:                                                             if(!r18) { _fun39939_ip = 551; continue _fun39939 }
 1062288: case 521:
 1062289:                                                             r23 = r11.push;
 1062290:                                                             r18 = r22[r20];
 1062291:                                                             r18 = r23.bind(r11)(r18);
 1062292:                                                             r20 = r20 + r5;
 1062293:                                                             r18 = r22.length;
 1062294:                                                             r19 = r21;
 1062295:                                                             if(r20 < r18) { _fun39939_ip = 521; continue _fun39939 }
 1062296: case 551:
 1062297:                                                             r13 = r8 + r5;
 1062298:                                                             r8 = r16.length;
 1062299:                                                             r12 = r19;
 1062300:                                                             r10 = r12;
 1062301:                                                             if(r13 < r8) { _fun39939_ip = 446; continue _fun39939 }
 1062302: case 570:
 1062303:                                                             r8 = ';';
 1062304:                                                             r12 = r10 + r8;
 1062305:                                                             r10 = r9.push;
 1062306:                                                             r8 = new Array(2);
 1062307:                                                             r8[0] = r12;
 1062308:                                                             r8[1] = r11;
 1062309:                                                             r8 = r10.bind(r9)(r8);
 1062310:                                                             r8 = _env_r7_slot4;
 1062311:                                                             r7 = r8.executeBatch;
 1062312:                                                             r7 = r7.bind(r8)(r9);
 1062313:                                                             _closure0_slot3 = r5;
 1062314:                                                             r2 = r5;
 1062315:                                                             _closure0_slot2 = r5;
 1062316: case 630: // try_end2
 1062317:                                                             r5 = {'value': null, 'done': false};
 1062318:                                                             r5[0] = r7;
 1062319:                                                             return r5;
 1062320: case 642: // catch_target0 // catch_target1 // catch_target2
 1062321:                                                             CatchBlockStart(arg_register=5);
 1062322:                                                             r2 = r6;
 1062323:                                                             _closure0_slot2 = r6;
 1062324:                                                             throw r5;
 1062325: case 653:
 1062326:                                                             r5 = 1;
 1062327:                                                             if(!(r3 !== r5)) { _fun39939_ip = 688; continue _fun39939 }
 1062328: case 660:
 1062329:                                                             if(!(r3 !== r4)) { _fun39939_ip = 676; continue _fun39939 }
 1062330: case 664:
 1062331:                                                             r3 = {'value': undefined, 'done': true};
 1062332:                                                             return r3;
 1062333: case 676:
 1062334:                                                             r3 = {'value': null, 'done': true};
 1062335:                                                             r3[0] = r0;
 1062336:                                                             return r3;
 1062337: case 688:
 1062338:                                                             throw r0;
 1062339: case 690:
 1062340:                                                             r0 = 3;
 1062341:                                                             r2 = r0;
 1062342:                                                             _closure0_slot2 = r0;
 1062343:                                                             r27 = 'Generator functions may not be called on executing generators';
 1062344:                                                             r0 = throwTypeError(r28);
 1062345:                                                         }
 1062346:                                                     };
 1062347:                                                     return r1;
 1062348:                                                 };
 1062349:                                                 r1 = this;
 1062350:                                                 r1 = r3.bind(r0)(r2, r1, r4);
 1062351:                                                 return r1;
 1062352:                                             };
 1062353:                                             r7 = r10.bind(r11)(r9, r8, r7);
 1062354:                                             _closure0_slot1 = r5;
 1062355:                                             r2 = r5;
 1062356:                                             _closure0_slot2 = r5;
 1062357: case 287: // try_end2
 1062358:                                             r5 = {'value': null, 'done': false};
 1062359:                                             r5[0] = r7;
 1062360:                                             return r5;
 1062361: case 299: // try_start_3
 1062362:                                             r2 = r6;
 1062363:                                             _closure0_slot2 = r6;
 1062364: case 306: // try_end3
 1062365:                                             r5 = {'value': null, 'done': true};
 1062366:                                             r5[0] = r0;
 1062367:                                             return r5;
 1062368: case 318: // try_start_4
 1062369:                                             r2 = r6;
 1062370:                                             _closure0_slot2 = r6;
 1062371:                                             throw r0;
 1062372: case 327: // try_end4 // catch_target0 // catch_target1 // catch_target2 // catch_target3 // catch_target4
 1062373:                                             CatchBlockStart(arg_register=5);
 1062374:                                             r2 = r6;
 1062375:                                             _closure0_slot2 = r6;
 1062376:                                             throw r5;
 1062377: case 338:
 1062378:                                             r5 = 1;
 1062379:                                             if(!(r3 !== r5)) { _fun39521_ip = 373; continue _fun39521 }
 1062380: case 345:
 1062381:                                             if(!(r3 !== r4)) { _fun39521_ip = 361; continue _fun39521 }
 1062382: case 349:
 1062383:                                             r3 = {'value': undefined, 'done': true};
 1062384:                                             return r3;
 1062385: case 361:
 1062386:                                             r3 = {'value': null, 'done': true};
 1062387:                                             r3[0] = r0;
 1062388:                                             return r3;
 1062389: case 373:
 1062390:                                             throw r0;
 1062391: case 375:
 1062392:                                             r0 = 3;
 1062393:                                             r2 = r0;
 1062394:                                             _closure0_slot2 = r0;
 1062395:                                             r17 = 'Generator functions may not be called on executing generators';
 1062396:                                             r0 = throwTypeError(r18);
 1062397:                                         }
 1062398:                                     };
 1062399:                                     return r1;
 1062400:                                 };
 1062401:                                 r1 = this;
 1062402:                                 r2 = r3.bind(r0)(r2, r1, r4);
 1062403:                                 return r2;
 1062404:                             };
 1062405:                             _env_r29_slot8 = r30;
 1062406:                             _env_r29_slot9 = r28;
 1062407:                             r30 = _env_r29_slot9;
 1062408:                             r29 = _env_r29_slot6;
 1062409:                             r29 = r29.length;
 1062410:                             if(!(!(r30 < r29))) { _fun34872_ip = 978; continue _fun34872 }
 1062411: case 669:
 1062412:                             r29 = _closure1_slot4;
 1062413:                             r30 = _closure1_slot5;
 1062414:                             r31 = new Array(0);
 1062415:                             _env_r29_slot10 = r31;
 1062416:                             _env_r29_slot11 = r10;
 1062417:                             r32 = _env_r30_slot42;
 1062418:                             r31 = _env_r29_slot4;
 1062419:                             r30 = _env_r29_slot11;
 1062420:                             r30 = r32.bind(r28)(r31, r30);
 1062421:                             r29 = _env_r29_slot2;
 1062422:                             if(!(r29 != r9)) { _fun34872_ip = 827; continue _fun34872 }
 1062423: case 715:
 1062424:                             r29 = _closure1_slot4;
 1062425:                             r29 = _env_r29_slot2;
 1062426:                             r29 = r29.length;
 1062427:                             if(!(r29 > r28)) { _fun34872_ip = 827; continue _fun34872 }
 1062428: case 732:
 1062429:                             r29 = _closure1_slot4;
 1062430:                             r32 = _closure1_slot5;
 1062431:                             r33 = _env_r29_slot2;
 1062432:                             r31 = r33.map;
 1062433:                             r30 = function(a0) {
 1062434:                                 r0 = global;
 1062435:                                 r0 = r0.HermesInternal;
 1062436:                                 r3 = r0.concat;
 1062437:                                 r2 = '")';
 1062438:                                 r1 = '("';
 1062439:                                 r0 = a0;
 1062440:                                 r0 = r3.bind(r1)(r0, r2);
 1062441:                                 return r0;
 1062442:                             };
 1062443:                             r31 = r31.bind(r33)(r30);
 1062444:                             r30 = r31.join;
 1062445:                             r31 = r30.bind(r31)(r13);
 1062446:                             r30 = r23.HermesInternal;
 1062447:                             r30 = r30.concat;
 1062448:                             r30 = r30.bind(r11)(r31, r12);
 1062449:                             _env_r29_slot12 = r30;
 1062450:                             r31 = _env_r29_slot10;
 1062451:                             r30 = r31.push;
 1062452:                             r34 = _env_r32_slot43;
 1062453:                             r33 = _env_r29_slot4;
 1062454:                             r32 = _env_r29_slot12;
 1062455:                             r29 = new Array(0);
 1062456:                             r29 = r34.bind(r28)(r33, r32, r29);
 1062457:                             r29 = r30.bind(r31)(r29);
 1062458: case 827:
 1062459:                             r29 = _closure1_slot4;
 1062460:                             r30 = _env_r29_slot7;
 1062461:                             if(r30) { _fun34872_ip = 886; continue _fun34872 }
 1062462: case 838:
 1062463:                             r30 = _closure1_slot4;
 1062464:                             r32 = r23.Promise;
 1062465:                             r31 = r32.all;
 1062466:                             r30 = _env_r30_slot10;
 1062467:                             r31 = r31.bind(r32)(r30);
 1062468:                             _closure1_slot8 = r14;
 1062469:                             r2 = r5;
 1062470:                             _closure1_slot9 = r5;
 1062471: case 874: // try_end4
 1062472:                             r30 = {'value': null, 'done': false};
 1062473:                             r30[0] = r31;
 1062474:                             return r30;
 1062475: case 886: // try_start_5
 1062476:                             r30 = _closure1_slot5;
 1062477:                             _env_r29_slot13 = r18;
 1062478:                             r33 = _env_r30_slot42;
 1062479:                             r32 = _env_r29_slot4;
 1062480:                             r31 = _env_r29_slot13;
 1062481:                             r31 = r33.bind(r28)(r32, r31);
 1062482:                             r30 = _env_r30_slot12;
 1062483:                             r30 = r30.default;
 1062484:                             r31 = r30.fs;
 1062485:                             r30 = r31.readFile;
 1062486:                             r32 = _env_r29_slot0;
 1062487:                             r32 = r32 + r17;
 1062488:                             r29 = _env_r29_slot7;
 1062489:                             r29 = r32 + r29;
 1062490:                             r30 = r30.bind(r31)(r29, r16);
 1062491:                             _closure1_slot8 = r15;
 1062492:                             r2 = r5;
 1062493:                             _closure1_slot9 = r5;
 1062494: case 966: // try_end5
 1062495:                             r29 = {'value': null, 'done': false};
 1062496:                             r29[0] = r30;
 1062497:                             return r29;
 1062498: case 978: // try_start_6
 1062499:                             r29 = _closure1_slot4;
 1062500:                             r29 = _env_r29_slot8;
 1062501:                             r30 = r29.bind(r26)();
 1062502:                             _closure1_slot8 = r19;
 1062503:                             r2 = r5;
 1062504:                             _closure1_slot9 = r5;
 1062505: case 1001: // try_end6
 1062506:                             r29 = {'value': null, 'done': false};
 1062507:                             r29[0] = r30;
 1062508:                             return r29;
 1062509: case 1013: // try_start_7
 1062510:                             _closure1_slot7 = r28;
 1062511:                             r29 = _closure1_slot4;
 1062512:                             r30 = _env_r29_slot4;
 1062513:                             r29 = r30.close;
 1062514:                             r29 = r29.bind(r30)();
 1062515:                             r2 = r7;
 1062516:                             _closure1_slot9 = r7;
 1062517: case 1042: // try_end7
 1062518:                             r29 = {'value': null, 'done': true};
 1062519:                             r29[0] = r0;
 1062520:                             return r29;
 1062521: case 1054: // try_start_8
 1062522:                             r2 = r7;
 1062523:                             _closure1_slot9 = r7;
 1062524:                             throw r0;
 1062525: case 1063:
 1062526:                             if(!(r3 !== r5)) { _fun34872_ip = 1149; continue _fun34872 }
 1062527: case 1067:
 1062528:                             if(!(r3 !== r4)) { _fun34872_ip = 1108; continue _fun34872 }
 1062529: case 1071:
 1062530:                             _closure1_slot7 = r28;
 1062531:                             r29 = _closure1_slot4;
 1062532:                             r30 = _env_r29_slot4;
 1062533:                             r29 = r30.close;
 1062534:                             r29 = r29.bind(r30)();
 1062535:                             r2 = r7;
 1062536:                             _closure1_slot9 = r7;
 1062537: case 1100: // try_end8
 1062538:                             r29 = {'value': null, 'done': true};
 1062539:                             return r29;
 1062540: case 1108: // try_start_9
 1062541:                             _closure1_slot7 = r28;
 1062542:                             r29 = _closure1_slot4;
 1062543:                             r30 = _env_r29_slot4;
 1062544:                             r29 = r30.close;
 1062545:                             r29 = r29.bind(r30)();
 1062546:                             r2 = r7;
 1062547:                             _closure1_slot9 = r7;
 1062548: case 1137: // try_end9
 1062549:                             r29 = {'value': null, 'done': true};
 1062550:                             r29[0] = r0;
 1062551:                             return r29;
 1062552: case 1149: // try_start_10
 1062553:                             r2 = r7;
 1062554:                             _closure1_slot9 = r7;
 1062555:                             throw r0;
 1062556: case 1158:
 1062557:                             r29 = _closure1_slot4;
 1062558:                             r30 = _closure1_slot5;
 1062559:                             r31 = _closure1_slot6;
 1062560:                             r6 = r31;
 1062561:                             _closure1_slot7 = r5;
 1062562:                             _env_r29_slot17 = r31;
 1062563:                             r33 = r23.console;
 1062564:                             r32 = r33.error;
 1062565:                             r31 = _env_r29_slot17;
 1062566:                             r31 = r32.bind(r33)(r22, r31);
 1062567:                             r33 = _env_r30_slot4;
 1062568:                             r32 = r33.captureException;
 1062569:                             r31 = _env_r29_slot17;
 1062570:                             r31 = r32.bind(r33)(r31);
 1062571:                             r31 = _env_r30_slot10;
 1062572:                             r34 = r31.Alert;
 1062573:                             r33 = r34.alert;
 1062574:                             r31 = _env_r30_slot28;
 1062575:                             r35 = r31.i18n;
 1062576:                             r32 = r35.t;
 1062577:                             r32 = r32.bind(r35)(r21);
 1062578:                             r35 = r31.i18n;
 1062579:                             r31 = r35.t;
 1062580:                             r31 = r31.bind(r35)(r20);
 1062581:                             r31 = r33.bind(r34)(r32, r31);
 1062582:                             r30 = _env_r30_slot21;
 1062583:                             r30 = r30.safeUnlink;
 1062584:                             r29 = _env_r29_slot1;
 1062585:                             r30 = r30.bind(r26)(r29);
 1062586:                             _closure1_slot8 = r7;
 1062587:                             r2 = r5;
 1062588:                             _closure1_slot9 = r5;
 1062589: case 1305: // try_end10
 1062590:                             r29 = {'value': null, 'done': false};
 1062591:                             r29[0] = r30;
 1062592:                             return r29;
 1062593: case 1317: // try_start_11
 1062594:                             r30 = _closure1_slot4;
 1062595:                             r29 = _closure1_slot6;
 1062596:                             r6 = r29;
 1062597:                             _closure1_slot7 = r28;
 1062598:                             r31 = _env_r30_slot4;
 1062599:                             r30 = r31.close;
 1062600:                             r30 = r30.bind(r31)();
 1062601:                             throw r29;
 1062602: case 1348:
 1062603:                             if(!(r3 !== r5)) { _fun34872_ip = 1600; continue _fun34872 }
 1062604: case 1355:
 1062605:                             if(!(r3 !== r4)) { _fun34872_ip = 1581; continue _fun34872 }
 1062606: case 1362:
 1062607:                             var _closure1_slot5 = r27;
 1062608:                             var _closure1_slot4 = r29;
 1062609:                             r31 = _closure1_slot0;
 1062610:                             var _closure1_slot0 = r31;
 1062611:                             r34 = _closure1_slot1;
 1062612:                             var _closure1_slot1 = r34;
 1062613:                             r30 = _closure1_slot2;
 1062614:                             var _closure1_slot2 = r30;
 1062615:                             r30 = _closure1_slot3;
 1062616:                             var _closure1_slot3 = r30;
 1062617:                             var _closure1_slot4 = r26;
 1062618:                             var _closure1_slot5 = r26;
 1062619:                             var _closure1_slot6 = r26;
 1062620:                             var _closure1_slot7 = r26;
 1062621:                             var _closure1_slot8 = r26;
 1062622:                             var _closure1_slot9 = r26;
 1062623:                             var _closure1_slot10 = r26;
 1062624:                             var _closure1_slot11 = r26;
 1062625:                             var _closure1_slot12 = r26;
 1062626:                             var _closure1_slot13 = r26;
 1062627:                             var _closure1_slot14 = r26;
 1062628:                             var _closure1_slot15 = r26;
 1062629:                             var _closure1_slot16 = r26;
 1062630:                             r32 = r34.substring;
 1062631:                             r33 = _closure0_slot33;
 1062632:                             r30 = r33.length;
 1062633:                             r30 = r30 + r5;
 1062634:                             r34 = r32.bind(r34)(r30);
 1062635:                             r30 = _closure0_slot3;
 1062636:                             r32 = r30.open;
 1062637:                             r30 = {'name': null, 'location': null};
 1062638:                             r30[0] = r34;
 1062639:                             r30[1] = r33;
 1062640:                             r30 = r32.bind(r26)(r30);
 1062641:                             _closure1_slot4 = r30;
 1062642:                             _closure1_slot7 = r4;
 1062643:                             r29 = _closure0_slot42;
 1062644:                             r29 = r29.bind(r28)(r30, r25);
 1062645:                             r29 = _closure0_slot12;
 1062646:                             r29 = r29.default;
 1062647:                             r30 = r29.fs;
 1062648:                             r29 = r30.ls;
 1062649:                             r30 = r29.bind(r30)(r31);
 1062650:                             _closure1_slot8 = r24;
 1062651:                             r2 = r5;
 1062652:                             _closure1_slot9 = r5;
 1062653: case 1569: // try_end11
 1062654:                             r29 = {'value': null, 'done': false};
 1062655:                             r29[0] = r30;
 1062656:                             return r29;
 1062657: case 1581: // try_start_12
 1062658:                             r2 = r7;
 1062659:                             _closure1_slot9 = r7;
 1062660: case 1588: // try_end12
 1062661:                             r29 = {'value': null, 'done': true};
 1062662:                             r29[0] = r0;
 1062663:                             return r29;
 1062664: case 1600: // try_start_13
 1062665:                             r2 = r7;
 1062666:                             _closure1_slot9 = r7;
 1062667:                             throw r0;
 1062668: case 1609: // try_end13 // catch_target0 // catch_target1 // catch_target2 // catch_target3 // catch_target4 // catch_target5 // catch_target6 // catch_target7 // catch_target8 // catch_target9 // catch_target10 // catch_target11 // catch_target12 // catch_target13
 1062669:                             CatchBlockStart(arg_register=29);
 1062670:                             r6 = r29;
 1062671:                             var _closure1_slot6 = r29;
 1062672:                             r29 = _closure1_slot7;
 1062673:                             if(!(r28 !== r29)) { _fun34872_ip = 1648; continue _fun34872 }
 1062674: case 1626:
 1062675:                             if(!(r5 !== r29)) { _fun34872_ip = 1639; continue _fun34872 }
 1062676: case 1630:
 1062677:                             _closure1_slot8 = r4;
 1062678:                             _fun34872_ip = 113; continue _fun34872;
 1062679: case 1639:
 1062680:                             _closure1_slot8 = r5;
 1062681:                             _fun34872_ip = 113; continue _fun34872;
 1062682: case 1648:
 1062683:                             r2 = r7;
 1062684:                             _closure1_slot9 = r7;
 1062685:                             throw r6;
 1062686: case 1657:
 1062687:                             if(!(r3 !== r5)) { _fun34872_ip = 1689; continue _fun34872 }
 1062688: case 1661:
 1062689:                             if(!(r3 !== r4)) { _fun34872_ip = 1677; continue _fun34872 }
 1062690: case 1665:
 1062691:                             r3 = {'value': undefined, 'done': true};
 1062692:                             return r3;
 1062693: case 1677:
 1062694:                             r3 = {'value': null, 'done': true};
 1062695:                             r3[0] = r0;
 1062696:                             return r3;
 1062697: case 1689:
 1062698:                             throw r0;
 1062699: case 1691:
 1062700:                             r0 = 3;
 1062701:                             r2 = r0;
 1062702:                             _closure1_slot9 = r0;
 1062703:                             r38 = 'Generator functions may not be called on executing generators';
 1062704:                             r0 = throwTypeError(r39);
 1062705:                         }
 1062706:                     };
 1062707:                     return r1;
 1062708:                 };
 1062709:                 r1 = this;
 1062710:                 r2 = r3.bind(r0)(r2, r1, r4);
 1062711:                 return r2;
 1062712:             };
 1062713:             var _closure0_slot41 = r1;
 1062714:             r0 = undefined;
 1062715:             r1 = function(a0, a1) { // Original name: runSqlSync
 1062716:                 r2 = a0;
 1062717:                 r1 = r2.executeRawSync;
 1062718:                 r0 = a1;
 1062719:                 r0 = r1.bind(r2)(r0);
 1062720:                 return r0;
 1062721:             };
 1062722:             var _closure0_slot42 = r1;
 1062723:             r1 = function(a0, a1, a2) { // Original name: runSql
 1062724:                 r3 = a0;
 1062725:                 r2 = r3.executeRaw;
 1062726:                 r1 = a2;
 1062727:                 r0 = a1;
 1062728:                 r0 = r2.bind(r3)(r0, r1);
 1062729:                 return r0;
 1062730:             };
 1062731:             var _closure0_slot43 = r1;
 1062732:             r1 = async function(a0, a1) { // Original name: xlsx, environment: r2
 1062733:                 r0 = undefined;
 1062734:                 r2 = undefined;
 1062735:                 r2 = arguments;
 1062736:                 r4 = r2;
 1062737:                 r3 = makeAsyncIterator;
 1062738:                 r2 = function* (a0, a1) { // Original name: ?anon_2_xlsx, environment: r2
 1062739:                     r2 = a0;
 1062740:                     var _closure1_slot0 = r2;
 1062741:                     r2 = a1;
 1062742:                     var _closure1_slot1 = r2;
 1062743:                     r0 = 0;
 1062744:                     var _closure1_slot4 = r0;
 1062745:                     var _closure1_slot5 = r0;
 1062746:                     r1 = function* (a0, a1) { // Original name: ?anon_2_xlsx, environment: r1
 1062747:                         _fun34873: for(var _fun34873_ip = 0; ; ) switch(_fun34873_ip) {
 1062748: case 0:
 1062749:                             r0 = _closure1_slot5;
 1062750:                             r2 = r0;
 1062751:                             r4 = 2;
 1062752:                             if(!(r0 !== r4)) { _fun34873_ip = 691; continue _fun34873 }
 1062753: case 20:
 1062754:                             r0 = a1;
 1062755:                             r3 = a0;
 1062756:                             r5 = r2;
 1062757:                             r6 = 3;
 1062758:                             if(!(r5 !== r6)) { _fun34873_ip = 654; continue _fun34873 }
 1062759: case 39: // try_start_0
 1062760:                             r2 = r4;
 1062761:                             _closure1_slot5 = r4;
 1062762:                             r7 = _closure1_slot4;
 1062763:                             r8 = 0;
 1062764:                             if(!(r8 !== r7)) { _fun34873_ip = 500; continue _fun34873 }
 1062765: case 59:
 1062766:                             r5 = 1;
 1062767:                             if(!(r5 !== r7)) { _fun34873_ip = 212; continue _fun34873 }
 1062768: case 69:
 1062769:                             if(!(r4 !== r7)) { _fun34873_ip = 136; continue _fun34873 }
 1062770: case 73:
 1062771:                             if(!(r3 !== r5)) { _fun34873_ip = 127; continue _fun34873 }
 1062772: case 77:
 1062773:                             if(!(r3 !== r4)) { _fun34873_ip = 108; continue _fun34873 }
 1062774: case 81:
 1062775:                             r7 = _closure1_slot2;
 1062776:                             r9 = _env_r7_slot1;
 1062777:                             r2 = r6;
 1062778:                             _closure1_slot5 = r6;
 1062779: case 96: // try_end0
 1062780:                             r7 = {'value': null, 'done': true};
 1062781:                             r7[0] = r9;
 1062782:                             return r7;
 1062783: case 108: // try_start_1
 1062784:                             r2 = r6;
 1062785:                             _closure1_slot5 = r6;
 1062786: case 115: // try_end1
 1062787:                             r7 = {'value': null, 'done': true};
 1062788:                             r7[0] = r0;
 1062789:                             return r7;
 1062790: case 127: // try_start_2
 1062791:                             r2 = r6;
 1062792:                             _closure1_slot5 = r6;
 1062793:                             throw r0;
 1062794: case 136:
 1062795:                             if(!(r3 !== r5)) { _fun34873_ip = 203; continue _fun34873 }
 1062796: case 140:
 1062797:                             if(!(r3 !== r4)) { _fun34873_ip = 184; continue _fun34873 }
 1062798: case 144:
 1062799:                             r7 = _closure1_slot2;
 1062800:                             r9 = _env_r7_slot5;
 1062801:                             r9 = r9 + 1;
 1062802:                             _env_r7_slot5 = r9;
 1062803:                             r9 = _env_r7_slot5;
 1062804:                             r7 = _env_r7_slot2;
 1062805:                             r7 = r7.length;
 1062806:                             if(!(!(r9 < r7))) { _fun34873_ip = 435; continue _fun34873 }
 1062807: case 179:
 1062808:                             _fun34873_ip = 334; continue _fun34873;
 1062809: case 184:
 1062810:                             r2 = r6;
 1062811:                             _closure1_slot5 = r6;
 1062812: case 191: // try_end2
 1062813:                             r7 = {'value': null, 'done': true};
 1062814:                             r7[0] = r0;
 1062815:                             return r7;
 1062816: case 203: // try_start_3
 1062817:                             r2 = r6;
 1062818:                             _closure1_slot5 = r6;
 1062819:                             throw r0;
 1062820: case 212:
 1062821:                             if(!(r3 !== r5)) { _fun34873_ip = 491; continue _fun34873 }
 1062822: case 219:
 1062823:                             if(!(r3 !== r4)) { _fun34873_ip = 472; continue _fun34873 }
 1062824: case 226:
 1062825:                             r7 = _closure1_slot2;
 1062826:                             r9 = _closure1_slot3;
 1062827:                             r11 = r0.filter;
 1062828:                             r10 = undefined;
 1062829:                             r10 = function(a0) { // Environment: r10
 1062830:                                 r2 = a0;
 1062831:                                 r1 = r2.endsWith;
 1062832:                                 r0 = '.csv';
 1062833:                                 r0 = r1.bind(r2)(r0);
 1062834:                                 return r0;
 1062835:                             };
 1062836:                             r11 = r11.bind(r0)(r10);
 1062837:                             r10 = r11.sort;
 1062838:                             r11 = r10.bind(r11)();
 1062839:                             r10 = r11.reverse;
 1062840:                             r10 = r10.bind(r11)();
 1062841:                             _env_r7_slot2 = r10;
 1062842:                             r9 = _env_r9_slot23;
 1062843:                             r9 = r9.default;
 1062844:                             r10 = r9.utils;
 1062845:                             r9 = r10.book_new;
 1062846:                             r9 = r9.bind(r10)();
 1062847:                             _env_r7_slot3 = r9;
 1062848:                             r9 = async function() { // Original name: _loop2, environment: r7
 1062849:                                 r0 = undefined;
 1062850:                                 r2 = undefined;
 1062851:                                 r2 = arguments;
 1062852:                                 r4 = r2;
 1062853:                                 r3 = makeAsyncIterator;
 1062854:                                 r2 = function* () { // Original name: ?anon_2__loop2, environment: r2
 1062855:                                     r0 = 0;
 1062856:                                     var _closure0_slot2 = r0;
 1062857:                                     var _closure0_slot3 = r0;
 1062858:                                     r1 = function* () { // Original name: ?anon_2__loop2, environment: r1
 1062859:                                         _fun39522: for(var _fun39522_ip = 0; ; ) switch(_fun39522_ip) {
 1062860: case 0:
 1062861:                                             r0 = _closure0_slot3;
 1062862:                                             r2 = r0;
 1062863:                                             r4 = 2;
 1062864:                                             if(!(r0 !== r4)) { _fun39522_ip = 435; continue _fun39522 }
 1062865: case 20:
 1062866:                                             r0 = arguments[1];
 1062867:                                             r3 = arguments[0];
 1062868:                                             r5 = r2;
 1062869:                                             r6 = 3;
 1062870:                                             if(!(r5 !== r6)) { _fun39522_ip = 398; continue _fun39522 }
 1062871: case 39: // try_start_0
 1062872:                                             r2 = r4;
 1062873:                                             _closure0_slot3 = r4;
 1062874:                                             r5 = _closure0_slot2;
 1062875:                                             r13 = 0;
 1062876:                                             if(!(r13 !== r5)) { _fun39522_ip = 202; continue _fun39522 }
 1062877: case 59:
 1062878:                                             r5 = 1;
 1062879:                                             if(!(r3 !== r5)) { _fun39522_ip = 193; continue _fun39522 }
 1062880: case 69:
 1062881:                                             if(!(r3 !== r4)) { _fun39522_ip = 174; continue _fun39522 }
 1062882: case 73:
 1062883:                                             r5 = _closure0_slot0;
 1062884:                                             r7 = _closure0_slot1;
 1062885:                                             r8 = _env_r8_slot23;
 1062886:                                             r9 = r8.default;
 1062887:                                             r11 = r9.utils;
 1062888:                                             r10 = r11.aoa_to_sheet;
 1062889:                                             r9 = _env_r5_slot1;
 1062890:                                             r9 = r10.bind(r11)(r9);
 1062891:                                             _env_r5_slot2 = r9;
 1062892:                                             r8 = r8.default;
 1062893:                                             r10 = r8.utils;
 1062894:                                             r9 = r10.book_append_sheet;
 1062895:                                             r8 = _env_r7_slot3;
 1062896:                                             r7 = _env_r5_slot2;
 1062897:                                             r5 = _env_r5_slot0;
 1062898:                                             r5 = r9.bind(r10)(r8, r7, r5);
 1062899:                                             r2 = r6;
 1062900:                                             _closure0_slot3 = r6;
 1062901: case 162: // try_end0
 1062902:                                             r5 = {'value': undefined, 'done': true};
 1062903:                                             return r5;
 1062904: case 174: // try_start_1
 1062905:                                             r2 = r6;
 1062906:                                             _closure0_slot3 = r6;
 1062907: case 181: // try_end1
 1062908:                                             r5 = {'value': null, 'done': true};
 1062909:                                             r5[0] = r0;
 1062910:                                             return r5;
 1062911: case 193: // try_start_2
 1062912:                                             r2 = r6;
 1062913:                                             _closure0_slot3 = r6;
 1062914:                                             throw r0;
 1062915: case 202:
 1062916:                                             r5 = 1;
 1062917:                                             if(!(r3 !== r5)) { _fun39522_ip = 378; continue _fun39522 }
 1062918: case 212:
 1062919:                                             if(!(r3 !== r4)) { _fun39522_ip = 359; continue _fun39522 }
 1062920: case 219:
 1062921:                                             var _closure0_slot1 = r8;
 1062922:                                             var _closure0_slot0 = r7;
 1062923:                                             r11 = undefined;
 1062924:                                             var _closure1_slot0 = r11;
 1062925:                                             var _closure1_slot1 = r11;
 1062926:                                             var _closure1_slot2 = r11;
 1062927:                                             r10 = _env_r8_slot2;
 1062928:                                             r9 = _env_r8_slot5;
 1062929:                                             r9 = r10[r9];
 1062930:                                             r12 = r9.substring;
 1062931:                                             r14 = r9.length;
 1062932:                                             r10 = 4;
 1062933:                                             r10 = r14 - r10;
 1062934:                                             r10 = r12.bind(r9)(r13, r10);
 1062935:                                             _closure1_slot0 = r10;
 1062936:                                             r10 = new Array(0);
 1062937:                                             _closure1_slot1 = r10;
 1062938:                                             r10 = _env_r10_slot40;
 1062939:                                             r12 = _env_r8_slot0;
 1062940:                                             r8 = '/';
 1062941:                                             r8 = r12 + r8;
 1062942:                                             r9 = r8 + r9;
 1062943:                                             r8 = false;
 1062944:                                             r7 = function(a0) { // Environment: r7
 1062945:                                                 _fun39773: for(var _fun39773_ip = 0; ; ) switch(_fun39773_ip) {
 1062946: case 0:
 1062947:                                                     r8 = a0;
 1062948:                                                     r6 = r8.length;
 1062949:                                                     r0 = 0;
 1062950:                                                     if(!(r0 < r6)) { _fun39773_ip = 101; continue _fun39773 }
 1062951: case 17:
 1062952:                                                     r6 = _closure1_slot1;
 1062953:                                                     r6 = r6.length;
 1062954:                                                     r3 = 10000;
 1062955:                                                     r4 = r6 < r3;
 1062956:                                                     r7 = ',';
 1062957:                                                     r2 = 1;
 1062958:                                                     r0 = 0;
 1062959:                                                     if(!r4) { _fun39773_ip = 101; continue _fun39773 }
 1062960: case 48:
 1062961:                                                     r6 = _closure1_slot1;
 1062962:                                                     r10 = r6.push;
 1062963:                                                     r11 = r8[r0];
 1062964:                                                     r9 = r11.split;
 1062965:                                                     r9 = r9.bind(r11)(r7);
 1062966:                                                     r9 = r10.bind(r6)(r9);
 1062967:                                                     r1 = r0 + r2;
 1062968:                                                     r9 = r8.length;
 1062969:                                                     if(!(r1 < r9)) { _fun39773_ip = 101; continue _fun39773 }
 1062970: case 89:
 1062971:                                                     r6 = r6.length;
 1062972:                                                     r0 = r1;
 1062973:                                                     if(r6 < r3) { _fun39773_ip = 48; continue _fun39773 }
 1062974: case 101:
 1062975:                                                     r5 = _closure1_slot1;
 1062976:                                                     r5 = r5.length;
 1062977:                                                     r2 = 10000;
 1062978:                                                     if(!(!(r5 >= r2))) { _fun39773_ip = 124; continue _fun39773 }
 1062979: case 120:
 1062980:                                                     r4 = undefined;
 1062981:                                                     return r4;
 1062982: case 124:
 1062983:                                                     r4 = true;
 1062984:                                                     return r4;
 1062985:                                                 }
 1062986:                                             };
 1062987:                                             r7 = r10.bind(r11)(r9, r8, r7);
 1062988:                                             _closure0_slot2 = r5;
 1062989:                                             r2 = r5;
 1062990:                                             _closure0_slot3 = r5;
 1062991: case 347: // try_end2
 1062992:                                             r5 = {'value': null, 'done': false};
 1062993:                                             r5[0] = r7;
 1062994:                                             return r5;
 1062995: case 359: // try_start_3
 1062996:                                             r2 = r6;
 1062997:                                             _closure0_slot3 = r6;
 1062998: case 366: // try_end3
 1062999:                                             r5 = {'value': null, 'done': true};
 1063000:                                             r5[0] = r0;
 1063001:                                             return r5;
END SOURCE EXCERPT

## Function: xlsx

Occurrences: 1062732

### Occurrence 1 (source line 1062732)

SOURCE EXCERPT
 1062724:                 r3 = a0;
 1062725:                 r2 = r3.executeRaw;
 1062726:                 r1 = a2;
 1062727:                 r0 = a1;
 1062728:                 r0 = r2.bind(r3)(r0, r1);
 1062729:                 return r0;
 1062730:             };
 1062731:             var _closure0_slot43 = r1;
 1062732:             r1 = async function(a0, a1) { // Original name: xlsx, environment: r2
 1062733:                 r0 = undefined;
 1062734:                 r2 = undefined;
 1062735:                 r2 = arguments;
 1062736:                 r4 = r2;
 1062737:                 r3 = makeAsyncIterator;
 1062738:                 r2 = function* (a0, a1) { // Original name: ?anon_2_xlsx, environment: r2
 1062739:                     r2 = a0;
 1062740:                     var _closure1_slot0 = r2;
 1062741:                     r2 = a1;
 1062742:                     var _closure1_slot1 = r2;
 1062743:                     r0 = 0;
 1062744:                     var _closure1_slot4 = r0;
 1062745:                     var _closure1_slot5 = r0;
 1062746:                     r1 = function* (a0, a1) { // Original name: ?anon_2_xlsx, environment: r1
 1062747:                         _fun34873: for(var _fun34873_ip = 0; ; ) switch(_fun34873_ip) {
 1062748: case 0:
 1062749:                             r0 = _closure1_slot5;
 1062750:                             r2 = r0;
 1062751:                             r4 = 2;
 1062752:                             if(!(r0 !== r4)) { _fun34873_ip = 691; continue _fun34873 }
 1062753: case 20:
 1062754:                             r0 = a1;
 1062755:                             r3 = a0;
 1062756:                             r5 = r2;
 1062757:                             r6 = 3;
 1062758:                             if(!(r5 !== r6)) { _fun34873_ip = 654; continue _fun34873 }
 1062759: case 39: // try_start_0
 1062760:                             r2 = r4;
 1062761:                             _closure1_slot5 = r4;
 1062762:                             r7 = _closure1_slot4;
 1062763:                             r8 = 0;
 1062764:                             if(!(r8 !== r7)) { _fun34873_ip = 500; continue _fun34873 }
 1062765: case 59:
 1062766:                             r5 = 1;
 1062767:                             if(!(r5 !== r7)) { _fun34873_ip = 212; continue _fun34873 }
 1062768: case 69:
 1062769:                             if(!(r4 !== r7)) { _fun34873_ip = 136; continue _fun34873 }
 1062770: case 73:
 1062771:                             if(!(r3 !== r5)) { _fun34873_ip = 127; continue _fun34873 }
 1062772: case 77:
 1062773:                             if(!(r3 !== r4)) { _fun34873_ip = 108; continue _fun34873 }
 1062774: case 81:
 1062775:                             r7 = _closure1_slot2;
 1062776:                             r9 = _env_r7_slot1;
 1062777:                             r2 = r6;
 1062778:                             _closure1_slot5 = r6;
 1062779: case 96: // try_end0
 1062780:                             r7 = {'value': null, 'done': true};
 1062781:                             r7[0] = r9;
 1062782:                             return r7;
 1062783: case 108: // try_start_1
 1062784:                             r2 = r6;
 1062785:                             _closure1_slot5 = r6;
 1062786: case 115: // try_end1
 1062787:                             r7 = {'value': null, 'done': true};
 1062788:                             r7[0] = r0;
 1062789:                             return r7;
 1062790: case 127: // try_start_2
 1062791:                             r2 = r6;
 1062792:                             _closure1_slot5 = r6;
 1062793:                             throw r0;
 1062794: case 136:
 1062795:                             if(!(r3 !== r5)) { _fun34873_ip = 203; continue _fun34873 }
 1062796: case 140:
 1062797:                             if(!(r3 !== r4)) { _fun34873_ip = 184; continue _fun34873 }
 1062798: case 144:
 1062799:                             r7 = _closure1_slot2;
 1062800:                             r9 = _env_r7_slot5;
 1062801:                             r9 = r9 + 1;
 1062802:                             _env_r7_slot5 = r9;
 1062803:                             r9 = _env_r7_slot5;
 1062804:                             r7 = _env_r7_slot2;
 1062805:                             r7 = r7.length;
 1062806:                             if(!(!(r9 < r7))) { _fun34873_ip = 435; continue _fun34873 }
 1062807: case 179:
 1062808:                             _fun34873_ip = 334; continue _fun34873;
 1062809: case 184:
 1062810:                             r2 = r6;
 1062811:                             _closure1_slot5 = r6;
 1062812: case 191: // try_end2
 1062813:                             r7 = {'value': null, 'done': true};
 1062814:                             r7[0] = r0;
 1062815:                             return r7;
 1062816: case 203: // try_start_3
 1062817:                             r2 = r6;
 1062818:                             _closure1_slot5 = r6;
 1062819:                             throw r0;
 1062820: case 212:
 1062821:                             if(!(r3 !== r5)) { _fun34873_ip = 491; continue _fun34873 }
 1062822: case 219:
 1062823:                             if(!(r3 !== r4)) { _fun34873_ip = 472; continue _fun34873 }
 1062824: case 226:
 1062825:                             r7 = _closure1_slot2;
 1062826:                             r9 = _closure1_slot3;
 1062827:                             r11 = r0.filter;
 1062828:                             r10 = undefined;
 1062829:                             r10 = function(a0) { // Environment: r10
 1062830:                                 r2 = a0;
 1062831:                                 r1 = r2.endsWith;
 1062832:                                 r0 = '.csv';
 1062833:                                 r0 = r1.bind(r2)(r0);
 1062834:                                 return r0;
 1062835:                             };
 1062836:                             r11 = r11.bind(r0)(r10);
 1062837:                             r10 = r11.sort;
 1062838:                             r11 = r10.bind(r11)();
 1062839:                             r10 = r11.reverse;
 1062840:                             r10 = r10.bind(r11)();
 1062841:                             _env_r7_slot2 = r10;
 1062842:                             r9 = _env_r9_slot23;
 1062843:                             r9 = r9.default;
 1062844:                             r10 = r9.utils;
 1062845:                             r9 = r10.book_new;
 1062846:                             r9 = r9.bind(r10)();
 1062847:                             _env_r7_slot3 = r9;
 1062848:                             r9 = async function() { // Original name: _loop2, environment: r7
 1062849:                                 r0 = undefined;
 1062850:                                 r2 = undefined;
 1062851:                                 r2 = arguments;
 1062852:                                 r4 = r2;
 1062853:                                 r3 = makeAsyncIterator;
 1062854:                                 r2 = function* () { // Original name: ?anon_2__loop2, environment: r2
 1062855:                                     r0 = 0;
 1062856:                                     var _closure0_slot2 = r0;
 1062857:                                     var _closure0_slot3 = r0;
 1062858:                                     r1 = function* () { // Original name: ?anon_2__loop2, environment: r1
 1062859:                                         _fun39522: for(var _fun39522_ip = 0; ; ) switch(_fun39522_ip) {
 1062860: case 0:
 1062861:                                             r0 = _closure0_slot3;
 1062862:                                             r2 = r0;
 1062863:                                             r4 = 2;
 1062864:                                             if(!(r0 !== r4)) { _fun39522_ip = 435; continue _fun39522 }
 1062865: case 20:
 1062866:                                             r0 = arguments[1];
 1062867:                                             r3 = arguments[0];
 1062868:                                             r5 = r2;
 1062869:                                             r6 = 3;
 1062870:                                             if(!(r5 !== r6)) { _fun39522_ip = 398; continue _fun39522 }
 1062871: case 39: // try_start_0
 1062872:                                             r2 = r4;
 1062873:                                             _closure0_slot3 = r4;
 1062874:                                             r5 = _closure0_slot2;
 1062875:                                             r13 = 0;
 1062876:                                             if(!(r13 !== r5)) { _fun39522_ip = 202; continue _fun39522 }
 1062877: case 59:
 1062878:                                             r5 = 1;
 1062879:                                             if(!(r3 !== r5)) { _fun39522_ip = 193; continue _fun39522 }
 1062880: case 69:
 1062881:                                             if(!(r3 !== r4)) { _fun39522_ip = 174; continue _fun39522 }
 1062882: case 73:
 1062883:                                             r5 = _closure0_slot0;
 1062884:                                             r7 = _closure0_slot1;
 1062885:                                             r8 = _env_r8_slot23;
 1062886:                                             r9 = r8.default;
 1062887:                                             r11 = r9.utils;
 1062888:                                             r10 = r11.aoa_to_sheet;
 1062889:                                             r9 = _env_r5_slot1;
 1062890:                                             r9 = r10.bind(r11)(r9);
 1062891:                                             _env_r5_slot2 = r9;
 1062892:                                             r8 = r8.default;
 1062893:                                             r10 = r8.utils;
 1062894:                                             r9 = r10.book_append_sheet;
 1062895:                                             r8 = _env_r7_slot3;
 1062896:                                             r7 = _env_r5_slot2;
 1062897:                                             r5 = _env_r5_slot0;
 1062898:                                             r5 = r9.bind(r10)(r8, r7, r5);
 1062899:                                             r2 = r6;
 1062900:                                             _closure0_slot3 = r6;
 1062901: case 162: // try_end0
 1062902:                                             r5 = {'value': undefined, 'done': true};
 1062903:                                             return r5;
 1062904: case 174: // try_start_1
 1062905:                                             r2 = r6;
 1062906:                                             _closure0_slot3 = r6;
 1062907: case 181: // try_end1
 1062908:                                             r5 = {'value': null, 'done': true};
 1062909:                                             r5[0] = r0;
 1062910:                                             return r5;
 1062911: case 193: // try_start_2
 1062912:                                             r2 = r6;
 1062913:                                             _closure0_slot3 = r6;
 1062914:                                             throw r0;
 1062915: case 202:
 1062916:                                             r5 = 1;
 1062917:                                             if(!(r3 !== r5)) { _fun39522_ip = 378; continue _fun39522 }
 1062918: case 212:
 1062919:                                             if(!(r3 !== r4)) { _fun39522_ip = 359; continue _fun39522 }
 1062920: case 219:
 1062921:                                             var _closure0_slot1 = r8;
 1062922:                                             var _closure0_slot0 = r7;
 1062923:                                             r11 = undefined;
 1062924:                                             var _closure1_slot0 = r11;
 1062925:                                             var _closure1_slot1 = r11;
 1062926:                                             var _closure1_slot2 = r11;
 1062927:                                             r10 = _env_r8_slot2;
 1062928:                                             r9 = _env_r8_slot5;
 1062929:                                             r9 = r10[r9];
 1062930:                                             r12 = r9.substring;
 1062931:                                             r14 = r9.length;
 1062932:                                             r10 = 4;
 1062933:                                             r10 = r14 - r10;
 1062934:                                             r10 = r12.bind(r9)(r13, r10);
 1062935:                                             _closure1_slot0 = r10;
 1062936:                                             r10 = new Array(0);
 1062937:                                             _closure1_slot1 = r10;
 1062938:                                             r10 = _env_r10_slot40;
 1062939:                                             r12 = _env_r8_slot0;
 1062940:                                             r8 = '/';
 1062941:                                             r8 = r12 + r8;
 1062942:                                             r9 = r8 + r9;
 1062943:                                             r8 = false;
 1062944:                                             r7 = function(a0) { // Environment: r7
 1062945:                                                 _fun39773: for(var _fun39773_ip = 0; ; ) switch(_fun39773_ip) {
 1062946: case 0:
 1062947:                                                     r8 = a0;
 1062948:                                                     r6 = r8.length;
 1062949:                                                     r0 = 0;
 1062950:                                                     if(!(r0 < r6)) { _fun39773_ip = 101; continue _fun39773 }
 1062951: case 17:
 1062952:                                                     r6 = _closure1_slot1;
 1062953:                                                     r6 = r6.length;
 1062954:                                                     r3 = 10000;
 1062955:                                                     r4 = r6 < r3;
 1062956:                                                     r7 = ',';
 1062957:                                                     r2 = 1;
 1062958:                                                     r0 = 0;
 1062959:                                                     if(!r4) { _fun39773_ip = 101; continue _fun39773 }
 1062960: case 48:
 1062961:                                                     r6 = _closure1_slot1;
 1062962:                                                     r10 = r6.push;
 1062963:                                                     r11 = r8[r0];
 1062964:                                                     r9 = r11.split;
 1062965:                                                     r9 = r9.bind(r11)(r7);
 1062966:                                                     r9 = r10.bind(r6)(r9);
 1062967:                                                     r1 = r0 + r2;
 1062968:                                                     r9 = r8.length;
 1062969:                                                     if(!(r1 < r9)) { _fun39773_ip = 101; continue _fun39773 }
 1062970: case 89:
 1062971:                                                     r6 = r6.length;
 1062972:                                                     r0 = r1;
 1062973:                                                     if(r6 < r3) { _fun39773_ip = 48; continue _fun39773 }
 1062974: case 101:
 1062975:                                                     r5 = _closure1_slot1;
 1062976:                                                     r5 = r5.length;
 1062977:                                                     r2 = 10000;
 1062978:                                                     if(!(!(r5 >= r2))) { _fun39773_ip = 124; continue _fun39773 }
 1062979: case 120:
 1062980:                                                     r4 = undefined;
 1062981:                                                     return r4;
 1062982: case 124:
 1062983:                                                     r4 = true;
 1062984:                                                     return r4;
 1062985:                                                 }
 1062986:                                             };
 1062987:                                             r7 = r10.bind(r11)(r9, r8, r7);
 1062988:                                             _closure0_slot2 = r5;
 1062989:                                             r2 = r5;
 1062990:                                             _closure0_slot3 = r5;
 1062991: case 347: // try_end2
 1062992:                                             r5 = {'value': null, 'done': false};
 1062993:                                             r5[0] = r7;
 1062994:                                             return r5;
 1062995: case 359: // try_start_3
 1062996:                                             r2 = r6;
 1062997:                                             _closure0_slot3 = r6;
 1062998: case 366: // try_end3
 1062999:                                             r5 = {'value': null, 'done': true};
 1063000:                                             r5[0] = r0;
 1063001:                                             return r5;
 1063002: case 378: // try_start_4
 1063003:                                             r2 = r6;
 1063004:                                             _closure0_slot3 = r6;
 1063005:                                             throw r0;
 1063006: case 387: // try_end4 // catch_target0 // catch_target1 // catch_target2 // catch_target3 // catch_target4
 1063007:                                             CatchBlockStart(arg_register=5);
 1063008:                                             r2 = r6;
 1063009:                                             _closure0_slot3 = r6;
 1063010:                                             throw r5;
 1063011: case 398:
 1063012:                                             r5 = 1;
 1063013:                                             if(!(r3 !== r5)) { _fun39522_ip = 433; continue _fun39522 }
 1063014: case 405:
 1063015:                                             if(!(r3 !== r4)) { _fun39522_ip = 421; continue _fun39522 }
 1063016: case 409:
 1063017:                                             r3 = {'value': undefined, 'done': true};
 1063018:                                             return r3;
 1063019: case 421:
 1063020:                                             r3 = {'value': null, 'done': true};
 1063021:                                             r3[0] = r0;
 1063022:                                             return r3;
 1063023: case 433:
 1063024:                                             throw r0;
 1063025: case 435:
 1063026:                                             r0 = 3;
 1063027:                                             r2 = r0;
 1063028:                                             _closure0_slot3 = r0;
 1063029:                                             r17 = 'Generator functions may not be called on executing generators';
 1063030:                                             r0 = throwTypeError(r18);
 1063031:                                         }
 1063032:                                     };
 1063033:                                     return r1;
 1063034:                                 };
 1063035:                                 r1 = this;
 1063036:                                 r2 = r3.bind(r0)(r2, r1, r4);
 1063037:                                 return r2;
 1063038:                             };
 1063039:                             _env_r7_slot4 = r9;
 1063040:                             _env_r7_slot5 = r8;
 1063041:                             r8 = _env_r7_slot5;
 1063042:                             r7 = _env_r7_slot2;
 1063043:                             r7 = r7.length;
 1063044:                             if(!(!(r8 < r7))) { _fun34873_ip = 435; continue _fun34873 }
 1063045: case 334:
 1063046:                             r7 = _closure1_slot2;
 1063047:                             r8 = _closure1_slot3;
 1063048:                             r9 = _env_r8_slot12;
 1063049:                             r9 = r9.default;
 1063050:                             r11 = r9.fs;
 1063051:                             r10 = r11.writeFile;
 1063052:                             r9 = _env_r7_slot1;
 1063053:                             r8 = _env_r8_slot23;
 1063054:                             r13 = r8.default;
 1063055:                             r12 = r13.write;
 1063056:                             r8 = _env_r7_slot3;
 1063057:                             r7 = {'type': 'base64', 'bookType': 'xlsx'};
 1063058:                             r8 = r12.bind(r13)(r8, r7);
 1063059:                             r7 = 'base64';
 1063060:                             r8 = r10.bind(r11)(r9, r8, r7);
 1063061:                             _closure1_slot4 = r6;
 1063062:                             r2 = r5;
 1063063:                             _closure1_slot5 = r5;
 1063064: case 423: // try_end3
 1063065:                             r7 = {'value': null, 'done': false};
 1063066:                             r7[0] = r8;
 1063067:                             return r7;
 1063068: case 435: // try_start_4
 1063069:                             r7 = _closure1_slot2;
 1063070:                             r8 = _env_r7_slot4;
 1063071:                             r7 = undefined;
 1063072:                             r7 = r8.bind(r7)();
 1063073:                             _closure1_slot4 = r4;
 1063074:                             r2 = r5;
 1063075:                             _closure1_slot5 = r5;
 1063076: case 460: // try_end4
 1063077:                             r5 = {'value': null, 'done': false};
 1063078:                             r5[0] = r7;
 1063079:                             return r5;
 1063080: case 472: // try_start_5
 1063081:                             r2 = r6;
 1063082:                             _closure1_slot5 = r6;
 1063083: case 479: // try_end5
 1063084:                             r5 = {'value': null, 'done': true};
 1063085:                             r5[0] = r0;
 1063086:                             return r5;
 1063087: case 491: // try_start_6
 1063088:                             r2 = r6;
 1063089:                             _closure1_slot5 = r6;
 1063090:                             throw r0;
 1063091: case 500:
 1063092:                             r5 = 1;
 1063093:                             if(!(r3 !== r5)) { _fun34873_ip = 634; continue _fun34873 }
 1063094: case 510:
 1063095:                             if(!(r3 !== r4)) { _fun34873_ip = 615; continue _fun34873 }
 1063096: case 514:
 1063097:                             var _closure1_slot3 = r7;
 1063098:                             var _closure1_slot2 = r10;
 1063099:                             r9 = _closure1_slot0;
 1063100:                             var _closure1_slot0 = r9;
 1063101:                             r8 = _closure1_slot1;
 1063102:                             var _closure1_slot1 = r8;
 1063103:                             r8 = undefined;
 1063104:                             var _closure1_slot2 = r8;
 1063105:                             var _closure1_slot3 = r8;
 1063106:                             var _closure1_slot4 = r8;
 1063107:                             var _closure1_slot5 = r8;
 1063108:                             r7 = _closure0_slot12;
 1063109:                             r7 = r7.default;
 1063110:                             r8 = r7.fs;
 1063111:                             r7 = r8.ls;
 1063112:                             r7 = r7.bind(r8)(r9);
 1063113:                             _closure1_slot4 = r5;
 1063114:                             r2 = r5;
 1063115:                             _closure1_slot5 = r5;
 1063116: case 603: // try_end6
 1063117:                             r5 = {'value': null, 'done': false};
 1063118:                             r5[0] = r7;
 1063119:                             return r5;
 1063120: case 615: // try_start_7
 1063121:                             r2 = r6;
 1063122:                             _closure1_slot5 = r6;
 1063123: case 622: // try_end7
 1063124:                             r5 = {'value': null, 'done': true};
 1063125:                             r5[0] = r0;
 1063126:                             return r5;
 1063127: case 634: // try_start_8
 1063128:                             r2 = r6;
 1063129:                             _closure1_slot5 = r6;
 1063130:                             throw r0;
 1063131: case 643: // try_end8 // catch_target0 // catch_target1 // catch_target2 // catch_target3 // catch_target4 // catch_target5 // catch_target6 // catch_target7 // catch_target8
 1063132:                             CatchBlockStart(arg_register=5);
 1063133:                             r2 = r6;
 1063134:                             _closure1_slot5 = r6;
 1063135:                             throw r5;
 1063136: case 654:
 1063137:                             r5 = 1;
 1063138:                             if(!(r3 !== r5)) { _fun34873_ip = 689; continue _fun34873 }
 1063139: case 661:
 1063140:                             if(!(r3 !== r4)) { _fun34873_ip = 677; continue _fun34873 }
 1063141: case 665:
 1063142:                             r3 = {'value': undefined, 'done': true};
 1063143:                             return r3;
 1063144: case 677:
 1063145:                             r3 = {'value': null, 'done': true};
 1063146:                             r3[0] = r0;
 1063147:                             return r3;
 1063148: case 689:
 1063149:                             throw r0;
 1063150: case 691:
 1063151:                             r0 = 3;
 1063152:                             r2 = r0;
 1063153:                             _closure1_slot5 = r0;
 1063154:                             r16 = 'Generator functions may not be called on executing generators';
 1063155:                             r0 = throwTypeError(r17);
 1063156:                         }
 1063157:                     };
 1063158:                     return r1;
 1063159:                 };
 1063160:                 r1 = this;
 1063161:                 r2 = r3.bind(r0)(r2, r1, r4);
 1063162:                 return r2;
 1063163:             };
 1063164:             var _closure0_slot44 = r1;
 1063165:             r1 = function(a0) { // Original name: DetailsScreen, environment: r2
 1063166:                 _fun18356: for(var _fun18356_ip = 0; ; ) switch(_fun18356_ip) {
 1063167: case 0:
 1063168:                     r13 = a0;
 1063169:                     r12 = r13.route;
 1063170:                     r24 = r13.navigation;
 1063171:                     var _closure1_slot0 = r24;
 1063172:                     r4 = undefined;
 1063173:                     var _closure1_slot1 = r4;
 1063174:                     var _closure1_slot2 = r4;
 1063175:                     var _closure1_slot3 = r4;
 1063176:                     var _closure1_slot4 = r4;
 1063177:                     var _closure1_slot5 = r4;
 1063178:                     var _closure1_slot6 = r4;
 1063179:                     var _closure1_slot7 = r4;
 1063180:                     var _closure1_slot8 = r4;
 1063181:                     var _closure1_slot9 = r4;
 1063182:                     var _closure1_slot10 = r4;
 1063183:                     var _closure1_slot11 = r4;
 1063184:                     var _closure1_slot12 = r4;
 1063185:                     var _closure1_slot13 = r4;
 1063186:                     var _closure1_slot14 = r4;
 1063187:                     r12 = r12.params;
 1063188:                     r25 = r12.path;
 1063189:                     _closure1_slot1 = r25;
 1063190:                     r14 = _closure0_slot18;
 1063191:                     r12 = r14.useStore;
 1063192:                     r13 = r12.bind(r4)();
 1063193:                     r15 = r13;
 1063194:                     r12 = r15[Symbol.iterator];
 1063195:                     r15 = r12().next;
 1063196:                     r13 = r15;
 1063197:                     r13 = r13().value;
 1063198:                     r16 = r12;
 1063199:                     r3 = r16 === r4;
 1063200:                     r17 = undefined;
 1063201:                     if(r3) { _fun18356_ip = 138; continue _fun18356 }
 1063202: case 135:
 1063203:                     r17 = r13;
 1063204: case 138:
 1063205:                     _closure1_slot2 = r17;
 1063206:                     r13 = undefined;
 1063207:                     if(r3) { _fun18356_ip = 172; continue _fun18356 }
 1063208: case 147:
 1063209:                     r15 = r15().value;
 1063210:                     r16 = r12;
 1063211:                     r5 = r16 === r4;
 1063212:                     r13 = undefined;
 1063213:                     r3 = r5;
 1063214:                     if(r5) { _fun18356_ip = 172; continue _fun18356 }
 1063215: case 166:
 1063216:                     r13 = r15;
 1063217:                     r3 = r5;
 1063218: case 172:
 1063219:                     _closure1_slot3 = r13;
 1063220:                     if(r3) { _fun18356_ip = 182; continue _fun18356 }
 1063221: case 179:
 1063222:                     r12.return();
 1063223: case 182:
 1063224:                     r21 = _closure0_slot9;
 1063225:                     r12 = r21.useState;
 1063226:                     r6 = false;
 1063227:                     r15 = r12.bind(r21)(r6);
 1063228:                     r13 = r15;
 1063229:                     r12 = r13[Symbol.iterator];
 1063230:                     r13 = r12().next;
 1063231:                     r15 = r13;
 1063232:                     r15 = r15().value;
 1063233:                     r16 = r12;
 1063234:                     r3 = r16 === r4;
 1063235:                     r29 = undefined;
 1063236:                     if(r3) { _fun18356_ip = 226; continue _fun18356 }
 1063237: case 223:
 1063238:                     r29 = r15;
 1063239: case 226:
 1063240:                     r28 = undefined;
 1063241:                     if(r3) { _fun18356_ip = 256; continue _fun18356 }
 1063242: case 231:
 1063243:                     r13 = r13().value;
 1063244:                     r15 = r12;
 1063245:                     r5 = r15 === r4;
 1063246:                     r28 = undefined;
 1063247:                     r3 = r5;
 1063248:                     if(r5) { _fun18356_ip = 256; continue _fun18356 }
 1063249: case 250:
 1063250:                     r28 = r13;
 1063251:                     r3 = r5;
 1063252: case 256:
 1063253:                     _closure1_slot4 = r28;
 1063254:                     if(r3) { _fun18356_ip = 266; continue _fun18356 }
 1063255: case 263:
 1063256:                     r12.return();
 1063257: case 266:
 1063258:                     r12 = r21.useState;
 1063259:                     r13 = r12.bind(r21)();
 1063260:                     r15 = r13;
 1063261:                     r12 = r15[Symbol.iterator];
 1063262:                     r15 = r12().next;
 1063263:                     r13 = r15;
 1063264:                     r13 = r13().value;
 1063265:                     r16 = r12;
 1063266:                     r3 = r16 === r4;
 1063267:                     r26 = undefined;
 1063268:                     if(r3) { _fun18356_ip = 303; continue _fun18356 }
 1063269: case 300:
 1063270:                     r26 = r13;
 1063271: case 303:
 1063272:                     r13 = undefined;
 1063273:                     if(r3) { _fun18356_ip = 333; continue _fun18356 }
 1063274: case 308:
 1063275:                     r15 = r15().value;
 1063276:                     r16 = r12;
 1063277:                     r5 = r16 === r4;
 1063278:                     r13 = undefined;
 1063279:                     r3 = r5;
 1063280:                     if(r5) { _fun18356_ip = 333; continue _fun18356 }
 1063281: case 327:
 1063282:                     r13 = r15;
 1063283:                     r3 = r5;
 1063284: case 333:
 1063285:                     _closure1_slot5 = r13;
 1063286:                     if(r3) { _fun18356_ip = 343; continue _fun18356 }
 1063287: case 340:
 1063288:                     r12.return();
 1063289: case 343:
 1063290:                     r12 = r21.useState;
 1063291:                     r13 = r12.bind(r21)(r6);
 1063292:                     r15 = r13;
 1063293:                     r12 = r15[Symbol.iterator];
 1063294:                     r15 = r12().next;
 1063295:                     r13 = r15;
 1063296:                     r13 = r13().value;
 1063297:                     r16 = r12;
 1063298:                     r3 = r16 === r4;
 1063299:                     r35 = undefined;
 1063300:                     if(r3) { _fun18356_ip = 381; continue _fun18356 }
 1063301: case 378:
 1063302:                     r35 = r13;
 1063303: case 381:
 1063304:                     r13 = undefined;
 1063305:                     if(r3) { _fun18356_ip = 411; continue _fun18356 }
 1063306: case 386:
 1063307:                     r15 = r15().value;
 1063308:                     r16 = r12;
 1063309:                     r5 = r16 === r4;
 1063310:                     r13 = undefined;
 1063311:                     r3 = r5;
 1063312:                     if(r5) { _fun18356_ip = 411; continue _fun18356 }
 1063313: case 405:
 1063314:                     r13 = r15;
 1063315:                     r3 = r5;
 1063316: case 411:
 1063317:                     _closure1_slot6 = r13;
 1063318:                     if(r3) { _fun18356_ip = 421; continue _fun18356 }
 1063319: case 418:
 1063320:                     r12.return();
 1063321: case 421:
 1063322:                     r12 = r21.useState;
 1063323:                     r13 = r12.bind(r21)(r6);
 1063324:                     r15 = r13;
 1063325:                     r12 = r15[Symbol.iterator];
 1063326:                     r15 = r12().next;
 1063327:                     r13 = r15;
 1063328:                     r13 = r13().value;
 1063329:                     r16 = r12;
 1063330:                     r3 = r16 === r4;
 1063331:                     r42 = undefined;
 1063332:                     if(r3) { _fun18356_ip = 459; continue _fun18356 }
 1063333: case 456:
 1063334:                     r42 = r13;
 1063335: case 459:
 1063336:                     r13 = undefined;
 1063337:                     if(r3) { _fun18356_ip = 489; continue _fun18356 }
 1063338: case 464:
 1063339:                     r15 = r15().value;
 1063340:                     r16 = r12;
 1063341:                     r5 = r16 === r4;
 1063342:                     r13 = undefined;
 1063343:                     r3 = r5;
 1063344:                     if(r5) { _fun18356_ip = 489; continue _fun18356 }
 1063345: case 483:
 1063346:                     r13 = r15;
 1063347:                     r3 = r5;
 1063348: case 489:
 1063349:                     _closure1_slot7 = r13;
 1063350:                     if(r3) { _fun18356_ip = 499; continue _fun18356 }
 1063351: case 496:
 1063352:                     r12.return();
 1063353: case 499:
 1063354:                     r12 = r21.useState;
 1063355:                     r1 = 0;
 1063356:                     r13 = r12.bind(r21)(r1);
 1063357:                     r15 = r13;
 1063358:                     r12 = r15[Symbol.iterator];
 1063359:                     r15 = r12().next;
 1063360:                     r13 = r15;
 1063361:                     r13 = r13().value;
 1063362:                     r16 = r12;
 1063363:                     r3 = r16 === r4;
 1063364:                     r44 = undefined;
 1063365:                     if(r3) { _fun18356_ip = 539; continue _fun18356 }
 1063366: case 536:
 1063367:                     r44 = r13;
 1063368: case 539:
 1063369:                     r13 = undefined;
 1063370:                     if(r3) { _fun18356_ip = 569; continue _fun18356 }
 1063371: case 544:
 1063372:                     r15 = r15().value;
 1063373:                     r16 = r12;
 1063374:                     r5 = r16 === r4;
 1063375:                     r13 = undefined;
 1063376:                     r3 = r5;
 1063377:                     if(r5) { _fun18356_ip = 569; continue _fun18356 }
 1063378: case 563:
 1063379:                     r13 = r15;
 1063380:                     r3 = r5;
 1063381: case 569:
 1063382:                     _closure1_slot8 = r13;
END SOURCE EXCERPT

## Function: readLines2

Occurrences: 1061376

### Occurrence 1 (source line 1061376)

SOURCE EXCERPT
 1061368:                     };
 1061369:                     return r1;
 1061370:                 };
 1061371:                 r1 = this;
 1061372:                 r2 = r3.bind(r0)(r2, r1, r4);
 1061373:                 return r2;
 1061374:             };
 1061375:             var _closure0_slot39 = r1;
 1061376:             r6 = async function(a0, a1, a2) { // Original name: readLines2, environment: r2
 1061377:                 r0 = undefined;
 1061378:                 r1 = undefined;
 1061379:                 r1 = arguments;
 1061380:                 r4 = r1;
 1061381:                 r3 = makeAsyncIterator;
 1061382:                 r2 = function* (a0, a1, a2) { // Original name: ?anon_0_readLines2, environment: r1
 1061383:                     r2 = a0;
 1061384:                     var _closure1_slot0 = r2;
 1061385:                     r2 = a1;
 1061386:                     var _closure1_slot1 = r2;
 1061387:                     r2 = a2;
 1061388:                     var _closure1_slot2 = r2;
 1061389:                     r0 = 0;
 1061390:                     var _closure1_slot5 = r0;
 1061391:                     var _closure1_slot8 = r0;
 1061392:                     var _closure1_slot7 = r0;
 1061393:                     r1 = function* (a0, a1, a2) { // Original name: ?anon_0_readLines2, environment: r1
 1061394:                         _fun34871: for(var _fun34871_ip = 0; ; ) switch(_fun34871_ip) {
 1061395: case 0:
 1061396:                             r0 = _closure1_slot8;
 1061397:                             r2 = r0;
 1061398:                             r4 = 2;
 1061399:                             if(!(r0 !== r4)) { _fun34871_ip = 848; continue _fun34871 }
 1061400: case 20:
 1061401:                             r0 = a1;
 1061402:                             r3 = a0;
 1061403:                             r19 = r2;
 1061404:                             r7 = 3;
 1061405:                             r5 = 1;
 1061406:                             r18 = 0;
 1061407:                             r17 = undefined;
 1061408:                             r16 = false;
 1061409:                             r15 = '';
 1061410:                             r14 = null;
 1061411:                             r13 = '\n';
 1061412:                             r11 = 262144;
 1061413:                             r10 = global;
 1061414:                             r9 = 'utf-8';
 1061415:                             r8 = true;
 1061416:                             if(!(r19 !== r7)) { _fun34871_ip = 814; continue _fun34871 }
 1061417: case 75: // try_start_0
 1061418:                             r2 = r4;
 1061419:                             _closure1_slot8 = r4;
 1061420:                             r19 = _closure1_slot5;
 1061421:                             if(!(r18 !== r19)) { _fun34871_ip = 230; continue _fun34871 }
 1061422: case 93:
 1061423:                             if(!(r5 !== r19)) { _fun34871_ip = 199; continue _fun34871 }
 1061424: case 97:
 1061425:                             if(!(r3 !== r5)) { _fun34871_ip = 190; continue _fun34871 }
 1061426: case 101:
 1061427:                             if(!(r3 !== r4)) { _fun34871_ip = 149; continue _fun34871 }
 1061428: case 105:
 1061429:                             r19 = _closure1_slot4;
 1061430:                             _env_r19_slot11 = r0;
 1061431:                             r20 = _env_r19_slot11;
 1061432:                             if(r20) { _fun34871_ip = 710; continue _fun34871 }
 1061433: case 123:
 1061434:                             r20 = _env_r19_slot2;
 1061435:                             r20 = r20.offset;
 1061436:                             r19 = _env_r19_slot3;
 1061437:                             if(!(!(r20 < r19))) { _fun34871_ip = 434; continue _fun34871 }
 1061438: case 144:
 1061439:                             _fun34871_ip = 710; continue _fun34871;
 1061440: case 149:
 1061441:                             _closure1_slot7 = r18;
 1061442:                             r19 = _closure1_slot4;
 1061443:                             r20 = _env_r19_slot2;
 1061444:                             r19 = r20.close;
 1061445:                             r19 = r19.bind(r20)();
 1061446:                             r2 = r7;
 1061447:                             _closure1_slot8 = r7;
 1061448: case 178: // try_end0
 1061449:                             r19 = {'value': null, 'done': true};
 1061450:                             r19[0] = r0;
 1061451:                             return r19;
 1061452: case 190: // try_start_1
 1061453:                             r2 = r7;
 1061454:                             _closure1_slot8 = r7;
 1061455:                             throw r0;
 1061456: case 199:
 1061457:                             r20 = _closure1_slot4;
 1061458:                             r19 = _closure1_slot6;
 1061459:                             r6 = r19;
 1061460:                             _closure1_slot7 = r18;
 1061461:                             r21 = _env_r20_slot2;
 1061462:                             r20 = r21.close;
 1061463:                             r20 = r20.bind(r21)();
 1061464:                             throw r19;
 1061465: case 230:
 1061466:                             if(!(r3 !== r5)) { _fun34871_ip = 770; continue _fun34871 }
 1061467: case 237:
 1061468:                             if(!(r3 !== r4)) { _fun34871_ip = 751; continue _fun34871 }
 1061469: case 244:
 1061470:                             var _closure1_slot4 = r21;
 1061471:                             r20 = _closure1_slot0;
 1061472:                             r19 = _closure1_slot1;
 1061473:                             var _closure2_slot0 = r19;
 1061474:                             r19 = _closure1_slot2;
 1061475:                             var _closure2_slot1 = r19;
 1061476:                             var _closure2_slot2 = r17;
 1061477:                             var _closure2_slot3 = r17;
 1061478:                             var _closure2_slot4 = r17;
 1061479:                             var _closure2_slot5 = r17;
 1061480:                             var _closure2_slot6 = r17;
 1061481:                             var _closure2_slot7 = r17;
 1061482:                             var _closure2_slot8 = r17;
 1061483:                             var _closure2_slot9 = r17;
 1061484:                             var _closure2_slot10 = r17;
 1061485:                             var _closure2_slot11 = r17;
 1061486:                             r19 = _closure0_slot27;
 1061487:                             r22 = r19.File;
 1061488:                             r19 = _closure0_slot21;
 1061489:                             r19 = r19.toFileUri;
 1061490:                             r25 = r19.bind(r17)(r20);
 1061491:                             r20 = Object.create(r22.prototype);
 1061492:                             r26 = r20;
 1061493:                             r19 = new r27[r22](r26, r25);
 1061494:                             r20 = r19 instanceof Object ? r19 : r20;
 1061495:                             r19 = r20.open;
 1061496:                             r19 = r19.bind(r20)();
 1061497:                             _closure2_slot2 = r19;
 1061498:                             _closure1_slot7 = r5;
 1061499:                             r20 = r19.size;
 1061500:                             _closure2_slot3 = r20;
 1061501:                             _closure2_slot4 = r11;
 1061502:                             _closure2_slot5 = r15;
 1061503:                             r22 = r10.TextDecoder;
 1061504:                             r23 = Object.create(r22.prototype);
 1061505:                             r26 = r23;
 1061506:                             r25 = r9;
 1061507:                             r22 = new r27[r22](r26, r25);
 1061508:                             r22 = r22 instanceof Object ? r22 : r23;
 1061509:                             _closure2_slot6 = r22;
 1061510:                             _closure2_slot7 = r8;
 1061511:                             r19 = r19.offset;
 1061512:                             if(!(r19 < r20)) { _fun34871_ip = 710; continue _fun34871 }
 1061513: case 434:
 1061514:                             r19 = _closure1_slot4;
 1061515:                             r22 = _env_r19_slot2;
 1061516:                             r21 = r22.readBytesSync;
 1061517:                             r20 = _env_r19_slot4;
 1061518:                             r20 = r21.bind(r22)(r20);
 1061519:                             _env_r19_slot8 = r20;
 1061520:                             r19 = _env_r19_slot8;
 1061521:                             r19 = r19.length;
 1061522:                             if(!(r19 !== r18)) { _fun34871_ip = 710; continue _fun34871 }
 1061523: case 477:
 1061524:                             r19 = _closure1_slot4;
 1061525:                             r23 = _env_r19_slot6;
 1061526:                             r22 = r23.decode;
 1061527:                             r21 = _env_r19_slot8;
 1061528:                             r20 = {'stream': true};
 1061529:                             r20 = r22.bind(r23)(r21, r20);
 1061530:                             _env_r19_slot9 = r20;
 1061531:                             r21 = _env_r19_slot5;
 1061532:                             r20 = _env_r19_slot9;
 1061533:                             r21 = r21 + r20;
 1061534:                             r20 = r21.split;
 1061535:                             r20 = r20.bind(r21)(r13);
 1061536:                             _env_r19_slot10 = r20;
 1061537:                             r20 = _env_r19_slot2;
 1061538:                             r20 = r20.offset;
 1061539:                             r19 = _env_r19_slot3;
 1061540:                             if(!(r20 !== r19)) { _fun34871_ip = 598; continue _fun34871 }
 1061541: case 555:
 1061542:                             r19 = _closure1_slot4;
 1061543:                             r20 = _env_r19_slot10;
 1061544:                             r19 = r20.pop;
 1061545:                             r19 = r19.bind(r20)();
 1061546:                             var _closure1_slot3 = r19;
 1061547:                             if(!(r19 == r14)) { _fun34871_ip = 584; continue _fun34871 }
 1061548: case 580:
 1061549:                             _closure1_slot3 = r15;
 1061550: case 584:
 1061551:                             r19 = _closure1_slot4;
 1061552:                             r20 = _closure1_slot3;
 1061553:                             _env_r19_slot5 = r20;
 1061554:                             _fun34871_ip = 609; continue _fun34871;
 1061555: case 598:
 1061556:                             r20 = _closure1_slot4;
 1061557:                             _env_r20_slot5 = r15;
 1061558:                             r19 = r20;
 1061559: case 609:
 1061560:                             r20 = _env_r19_slot0;
 1061561:                             if(!r20) { _fun34871_ip = 641; continue _fun34871 }
 1061562: case 616:
 1061563:                             r20 = _env_r19_slot7;
 1061564:                             if(!r20) { _fun34871_ip = 641; continue _fun34871 }
 1061565: case 623:
 1061566:                             _env_r19_slot7 = r16;
 1061567:                             r20 = _env_r19_slot10;
 1061568:                             r19 = r20.shift;
 1061569:                             r19 = r19.bind(r20)();
 1061570: case 641:
 1061571:                             r22 = _closure1_slot4;
 1061572:                             r21 = _env_r22_slot1;
 1061573:                             r20 = _env_r22_slot10;
 1061574:                             r19 = {'offset': null, 'size': null};
 1061575:                             r23 = _env_r22_slot2;
 1061576:                             r23 = r23.offset;
 1061577:                             r19[0] = r23;
 1061578:                             r22 = _env_r22_slot3;
 1061579:                             r19[1] = r22;
 1061580:                             r20 = r21.bind(r17)(r20, r19);
 1061581:                             _closure1_slot5 = r4;
 1061582:                             r2 = r5;
 1061583:                             _closure1_slot8 = r5;
 1061584: case 698: // try_end1
 1061585:                             r19 = {'value': null, 'done': false};
 1061586:                             r19[0] = r20;
 1061587:                             return r19;
 1061588: case 710: // try_start_2
 1061589:                             _closure1_slot7 = r18;
 1061590:                             r19 = _closure1_slot4;
 1061591:                             r20 = _env_r19_slot2;
 1061592:                             r19 = r20.close;
 1061593:                             r19 = r19.bind(r20)();
 1061594:                             r2 = r7;
 1061595:                             _closure1_slot8 = r7;
 1061596: case 739: // try_end2
 1061597:                             r19 = {'value': undefined, 'done': true};
 1061598:                             return r19;
 1061599: case 751: // try_start_3
 1061600:                             r2 = r7;
 1061601:                             _closure1_slot8 = r7;
 1061602: case 758: // try_end3
 1061603:                             r19 = {'value': null, 'done': true};
 1061604:                             r19[0] = r0;
 1061605:                             return r19;
 1061606: case 770: // try_start_4
 1061607:                             r2 = r7;
 1061608:                             _closure1_slot8 = r7;
 1061609:                             throw r0;
 1061610: case 779: // try_end4 // catch_target0 // catch_target1 // catch_target2 // catch_target3 // catch_target4
 1061611:                             CatchBlockStart(arg_register=19);
 1061612:                             r6 = r19;
 1061613:                             var _closure1_slot6 = r19;
 1061614:                             r19 = _closure1_slot7;
 1061615:                             if(!(r18 !== r19)) { _fun34871_ip = 805; continue _fun34871 }
 1061616: case 796:
 1061617:                             _closure1_slot5 = r5;
 1061618:                             _fun34871_ip = 75; continue _fun34871;
 1061619: case 805:
 1061620:                             r2 = r7;
 1061621:                             _closure1_slot8 = r7;
 1061622:                             throw r6;
 1061623: case 814:
 1061624:                             if(!(r3 !== r5)) { _fun34871_ip = 846; continue _fun34871 }
 1061625: case 818:
 1061626:                             if(!(r3 !== r4)) { _fun34871_ip = 834; continue _fun34871 }
 1061627: case 822:
 1061628:                             r3 = {'value': undefined, 'done': true};
 1061629:                             return r3;
 1061630: case 834:
 1061631:                             r3 = {'value': null, 'done': true};
 1061632:                             r3[0] = r0;
 1061633:                             return r3;
 1061634: case 846:
 1061635:                             throw r0;
 1061636: case 848:
 1061637:                             r0 = 3;
 1061638:                             r2 = r0;
 1061639:                             _closure1_slot8 = r0;
 1061640:                             r25 = 'Generator functions may not be called on executing generators';
 1061641:                             r0 = throwTypeError(r26);
 1061642:                         }
 1061643:                     };
 1061644:                     return r1;
 1061645:                 };
 1061646:                 r1 = this;
 1061647:                 r1 = r3.bind(r0)(r2, r1, r4);
 1061648:                 return r1;
 1061649:             };
 1061650:             var _closure0_slot40 = r6;
 1061651:             r1 = async function(a0, a1, a2, a3) { // Original name: sqlite, environment: r2
 1061652:                 r0 = undefined;
 1061653:                 r2 = undefined;
 1061654:                 r2 = arguments;
 1061655:                 r4 = r2;
 1061656:                 r3 = makeAsyncIterator;
 1061657:                 r2 = function* (a0, a1, a2, a3) { // Original name: ?anon_2_sqlite, environment: r2
 1061658:                     r2 = a0;
 1061659:                     var _closure1_slot0 = r2;
 1061660:                     r2 = a1;
 1061661:                     var _closure1_slot1 = r2;
 1061662:                     r2 = a2;
 1061663:                     var _closure1_slot2 = r2;
 1061664:                     r2 = a3;
 1061665:                     var _closure1_slot3 = r2;
 1061666:                     r0 = 0;
 1061667:                     var _closure1_slot8 = r0;
 1061668:                     var _closure1_slot9 = r0;
 1061669:                     var _closure1_slot7 = r0;
 1061670:                     r1 = function* (a0, a1, a2, a3) { // Original name: ?anon_2_sqlite, environment: r1
 1061671:                         _fun34872: for(var _fun34872_ip = 0; ; ) switch(_fun34872_ip) {
 1061672: case 0:
 1061673:                             r0 = _closure1_slot9;
 1061674:                             r2 = r0;
 1061675:                             r4 = 2;
 1061676:                             if(!(r0 !== r4)) { _fun34872_ip = 1691; continue _fun34872 }
 1061677: case 20:
 1061678:                             r0 = a1;
 1061679:                             r3 = a0;
 1061680:                             r29 = r2;
 1061681:                             r7 = 3;
 1061682:                             r5 = 1;
 1061683:                             r28 = 0;
 1061684:                             r26 = undefined;
 1061685:                             r25 = 'PRAGMA mmap_size=268435456;';
 1061686:                             r24 = 4;
 1061687:                             r23 = global;
 1061688:                             r22 = 'failed sqlite';
 1061689:                             r21 = 'detailsScreen.alerts.failedToExport.title';
 1061690:                             r20 = 'detailsScreen.alerts.failedToExport.message';
 1061691:                             r19 = 5;
 1061692:                             r18 = 'CREATE TABLE IF NOT EXISTS StudyMetadata (title TEXT, description TEXT, asked TEXT, optional BOOLEAN, value TEXT);';
 1061693:                             r17 = '/';
 1061694:                             r16 = 'utf8';
 1061695:                             r15 = 6;
 1061696:                             r14 = 7;
 1061697:                             r13 = ', ';
 1061698:                             r12 = ';';
 1061699:                             r11 = 'INSERT INTO Tags VALUES ';
 1061700:                             r10 = 'CREATE TABLE IF NOT EXISTS Tags (tag TEXT);';
 1061701:                             r9 = null;
 1061702:                             r8 = 'INSERT INTO StudyMetadata VALUES ';
 1061703:                             if(!(r29 !== r7)) { _fun34872_ip = 1657; continue _fun34872 }
 1061704: case 113: // try_start_0
 1061705:                             r2 = r4;
 1061706:                             _closure1_slot9 = r4;
 1061707:                             r29 = _closure1_slot8;
 1061708:                             if(!(r28 !== r29)) { _fun34872_ip = 1348; continue _fun34872 }
 1061709: case 131:
 1061710:                             if(!(r5 !== r29)) { _fun34872_ip = 1317; continue _fun34872 }
 1061711: case 138:
 1061712:                             if(!(r4 !== r29)) { _fun34872_ip = 1158; continue _fun34872 }
 1061713: case 145:
 1061714:                             if(!(r7 !== r29)) { _fun34872_ip = 1063; continue _fun34872 }
 1061715: case 152:
 1061716:                             if(!(r24 !== r29)) { _fun34872_ip = 568; continue _fun34872 }
 1061717: case 159:
 1061718:                             if(!(r19 !== r29)) { _fun34872_ip = 470; continue _fun34872 }
 1061719: case 166:
 1061720:                             if(!(r15 !== r29)) { _fun34872_ip = 277; continue _fun34872 }
 1061721: case 170:
 1061722:                             if(!(r3 !== r5)) { _fun34872_ip = 268; continue _fun34872 }
 1061723: case 174:
 1061724:                             if(!(r3 !== r4)) { _fun34872_ip = 227; continue _fun34872 }
 1061725: case 178:
 1061726:                             _closure1_slot7 = r28;
END SOURCE EXCERPT

## RNZipArchive wrapper and module-initializer context

zip wrapper source line: 1076083
SOURCE EXCERPT
 1075383:         r4 = r5.defineProperty;
 1075384:         r3 = {'enumerable': true, 'get': null};
 1075385:         r1 = function() { // Original name: get, environment: r2
 1075386:             r0 = _closure0_slot1;
 1075387:             return r0;
 1075388:         };
 1075389:         r3[1] = r1;
 1075390:         r1 = 'ShareAsset';
 1075391:         r1 = r4.bind(r5)(r6, r1, r3);
 1075392:         r1 = {};
 1075393:         r3 = 'facebook';
 1075394:         r1['Facebook'] = r3;
 1075395:         r3 = 'facebookstories';
 1075396:         r1['FacebookStories'] = r3;
 1075397:         r3 = 'pagesmanager';
 1075398:         r1['Pagesmanager'] = r3;
 1075399:         r3 = 'twitter';
 1075400:         r1['Twitter'] = r3;
 1075401:         r3 = 'whatsapp';
 1075402:         r1['Whatsapp'] = r3;
 1075403:         r3 = 'whatsappbusiness';
 1075404:         r1['Whatsappbusiness'] = r3;
 1075405:         r3 = 'instagram';
 1075406:         r1['Instagram'] = r3;
 1075407:         r3 = 'instagramstories';
 1075408:         r1['InstagramStories'] = r3;
 1075409:         r3 = 'googleplus';
 1075410:         r1['Googleplus'] = r3;
 1075411:         r3 = 'email';
 1075412:         r1['Email'] = r3;
 1075413:         r3 = 'pinterest';
 1075414:         r1['Pinterest'] = r3;
 1075415:         r3 = 'linkedin';
 1075416:         r1['Linkedin'] = r3;
 1075417:         r3 = 'sms';
 1075418:         r1['Sms'] = r3;
 1075419:         r3 = 'telegram';
 1075420:         r1['Telegram'] = r3;
 1075421:         r3 = 'snapchat';
 1075422:         r1['Snapchat'] = r3;
 1075423:         r3 = 'messenger';
 1075424:         r1['Messenger'] = r3;
 1075425:         r3 = 'viber';
 1075426:         r1['Viber'] = r3;
 1075427:         r3 = 'discord';
 1075428:         r1['Discord'] = r3;
 1075429:         var _closure0_slot0 = r1;
 1075430:         r1 = {};
 1075431:         r3 = 'shareBackgroundImage';
 1075432:         r1['BackgroundImage'] = r3;
 1075433:         r3 = 'shareBackgroundVideo';
 1075434:         r1['BackgroundVideo'] = r3;
 1075435:         r3 = 'shareStickerImage';
 1075436:         r1['StickerImage'] = r3;
 1075437:         r3 = 'shareBackgroundAndStickerImage';
 1075438:         r1['BackgroundAndStickerImage'] = r3;
 1075439:         var _closure0_slot1 = r1;
 1075440:         r0 = undefined;
 1075441:         return r0;
 1075442:     };
 1075443:     r3 = r8.bind(r2)(r3, r7, r6);
 1075444:     r8 = r0.__d;
 1075445:     r7 = 2479;
 1075446:     r6 = [2477];
 1075447:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
 1075448:         r3 = a5;
 1075449:         r1 = global;
 1075450:         r6 = r1.Object;
 1075451:         r5 = r6.defineProperty;
 1075452:         r4 = '__esModule';
 1075453:         r1 = {'value': true};
 1075454:         r1 = r5.bind(r6)(r3, r4, r1);
 1075455:         r1 = function(a0) { // Original name: normalizeShareOpenOptions, environment: r2
 1075456:             _fun18462: for(var _fun18462_ip = 0; ; ) switch(_fun18462_ip) {
 1075457: case 0:
 1075458:                 r4 = a0;
 1075459:                 r1 = null;
 1075460:                 if(!(r4 != r1)) { _fun18462_ip = 148; continue _fun18462 }
 1075461: case 12:
 1075462:                 r0 = undefined;
 1075463:                 r7 = {};
 1075464:                 r6 = r4;
 1075465:                 r5 = undefined;
 1075466:                 r2 = copyDataProperties(r8, r7, r6);
 1075467:                 r3 = _closure0_slot0;
 1075468:                 r3 = r3.isIOS;
 1075469:                 r3 = r3.bind(r0)();
 1075470:                 if(!r3) { _fun18462_ip = 128; continue _fun18462 }
 1075471: case 45:
 1075472:                 r3 = r2.url;
 1075473:                 if(!r3) { _fun18462_ip = 128; continue _fun18462 }
 1075474: case 53:
 1075475:                 r3 = r2.urls;
 1075476:                 if(r3) { _fun18462_ip = 128; continue _fun18462 }
 1075477: case 62:
 1075478:                 r4 = r2.url;
 1075479:                 r3 = new Array(1);
 1075480:                 r3[0] = r4;
 1075481:                 r2['urls'] = r3;
 1075482:                 r3 = 'url';
 1075483:                 r0 = delete r2[r3];
 1075484:                 r3 = r2.filename;
 1075485:                 if(!r3) { _fun18462_ip = 128; continue _fun18462 }
 1075486: case 99:
 1075487:                 r3 = r2.filenames;
 1075488:                 if(r3) { _fun18462_ip = 128; continue _fun18462 }
 1075489: case 108:
 1075490:                 r4 = r2.filename;
 1075491:                 r3 = new Array(1);
 1075492:                 r3[0] = r4;
 1075493:                 r2['filenames'] = r3;
 1075494: case 128:
 1075495:                 r3 = r2.failOnCancel;
 1075496:                 if(!(r3 == r1)) { _fun18462_ip = 140; continue _fun18462 }
 1075497: case 138:
 1075498:                 r3 = true;
 1075499: case 140:
 1075500:                 r2['failOnCancel'] = r3;
 1075501:                 return r2;
 1075502: case 148:
 1075503:                 r7 = "Cannot destructure 'undefined' or 'null'.";
 1075504:                 r2 = throwTypeError(r8);
 1075505:             }
 1075506:         };
 1075507:         r3['normalizeShareOpenOptions'] = r1;
 1075508:         r0 = undefined;
 1075509:         r1 = function(a0) { // Original name: normalizeSingleShareOptions
 1075510:             _fun18463: for(var _fun18463_ip = 0; ; ) switch(_fun18463_ip) {
 1075511: case 0:
 1075512:                 r2 = a0;
 1075513:                 r0 = null;
 1075514:                 if(!(r2 != r0)) { _fun18463_ip = 49; continue _fun18463 }
 1075515: case 9:
 1075516:                 r4 = undefined;
 1075517:                 r6 = {};
 1075518:                 r5 = r2;
 1075519:                 r1 = copyDataProperties(r7, r6, r5);
 1075520:                 r2 = r1.url;
 1075521:                 if(!r2) { _fun18463_ip = 47; continue _fun18463 }
 1075522: case 28:
 1075523:                 r3 = r1.url;
 1075524:                 r2 = new Array(1);
 1075525:                 r2[0] = r3;
 1075526:                 r1['urls'] = r2;
 1075527: case 47:
 1075528:                 return r1;
 1075529: case 49:
 1075530:                 r6 = "Cannot destructure 'undefined' or 'null'.";
 1075531:                 r1 = throwTypeError(r7);
 1075532:             }
 1075533:         };
 1075534:         r3['normalizeSingleShareOptions'] = r1;
 1075535:         r1 = a6;
 1075536:         r3 = r1[r0];
 1075537:         r1 = a1;
 1075538:         r1 = r1.bind(r0)(r3);
 1075539:         var _closure0_slot0 = r1;
 1075540:         return r0;
 1075541:     };
 1075542:     r3 = r8.bind(r2)(r3, r7, r6);
 1075543:     r8 = r0.__d;
 1075544:     r7 = 2480;
 1075545:     r6 = [295];
 1075546:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
 1075547:         r8 = a5;
 1075548:         r3 = global;
 1075549:         r9 = r3.Object;
 1075550:         r7 = r9.defineProperty;
 1075551:         r6 = '__esModule';
 1075552:         r5 = {'value': true};
 1075553:         r5 = r7.bind(r9)(r8, r6, r5);
 1075554:         r9 = r3.Object;
 1075555:         r7 = r9.defineProperty;
 1075556:         r6 = {'enumerable': true, 'get': null};
 1075557:         r5 = function() { // Original name: get, environment: r4
 1075558:             r0 = _closure0_slot4;
 1075559:             return r0;
 1075560:         };
 1075561:         r6[1] = r5;
 1075562:         r5 = 'EncryptionMethods';
 1075563:         r5 = r7.bind(r9)(r8, r5, r6);
 1075564:         r9 = r3.Object;
 1075565:         r7 = r9.defineProperty;
 1075566:         r6 = {'enumerable': true, 'get': null};
 1075567:         r5 = function() { // Original name: get, environment: r4
 1075568:             r0 = _closure0_slot5;
 1075569:             return r0;
 1075570:         };
 1075571:         r6[1] = r5;
 1075572:         r5 = 'DEFAULT_COMPRESSION';
 1075573:         r5 = r7.bind(r9)(r8, r5, r6);
 1075574:         r9 = r3.Object;
 1075575:         r7 = r9.defineProperty;
 1075576:         r6 = {'enumerable': true, 'get': null};
 1075577:         r5 = function() { // Original name: get, environment: r4
 1075578:             r0 = _closure0_slot6;
 1075579:             return r0;
 1075580:         };
 1075581:         r6[1] = r5;
 1075582:         r5 = 'NO_COMPRESSION';
 1075583:         r5 = r7.bind(r9)(r8, r5, r6);
 1075584:         r9 = r3.Object;
 1075585:         r7 = r9.defineProperty;
 1075586:         r6 = {'enumerable': true, 'get': null};
 1075587:         r5 = function() { // Original name: get, environment: r4
 1075588:             r0 = _closure0_slot7;
 1075589:             return r0;
 1075590:         };
 1075591:         r6[1] = r5;
 1075592:         r5 = 'BEST_SPEED';
 1075593:         r5 = r7.bind(r9)(r8, r5, r6);
 1075594:         r9 = r3.Object;
 1075595:         r7 = r9.defineProperty;
 1075596:         r6 = {'enumerable': true, 'get': null};
 1075597:         r5 = function() { // Original name: get, environment: r4
 1075598:             r0 = _closure0_slot8;
 1075599:             return r0;
 1075600:         };
 1075601:         r6[1] = r5;
 1075602:         r5 = 'BEST_COMPRESSION';
 1075603:         r5 = r7.bind(r9)(r8, r5, r6);
 1075604:         r9 = r3.Object;
 1075605:         r7 = r9.defineProperty;
 1075606:         r6 = {'enumerable': true, 'get': null};
 1075607:         r5 = function() { // Original name: get, environment: r4
 1075608:             r0 = _closure0_slot9;
 1075609:             return r0;
 1075610:         };
 1075611:         r6[1] = r5;
 1075612:         r5 = 'unzip';
 1075613:         r5 = r7.bind(r9)(r8, r5, r6);
 1075614:         r9 = r3.Object;
 1075615:         r7 = r9.defineProperty;
 1075616:         r6 = {'enumerable': true, 'get': null};
 1075617:         r5 = function() { // Original name: get, environment: r4
 1075618:             r0 = _closure0_slot10;
 1075619:             return r0;
 1075620:         };
 1075621:         r6[1] = r5;
 1075622:         r5 = 'isPasswordProtected';
 1075623:         r5 = r7.bind(r9)(r8, r5, r6);
 1075624:         r9 = r3.Object;
 1075625:         r7 = r9.defineProperty;
 1075626:         r6 = {'enumerable': true, 'get': null};
 1075627:         r5 = function() { // Original name: get, environment: r4
 1075628:             r0 = _closure0_slot11;
 1075629:             return r0;
 1075630:         };
 1075631:         r6[1] = r5;
 1075632:         r5 = 'unzipWithPassword';
 1075633:         r5 = r7.bind(r9)(r8, r5, r6);
 1075634:         r9 = r3.Object;
 1075635:         r7 = r9.defineProperty;
 1075636:         r6 = {'enumerable': true, 'get': null};
 1075637:         r5 = function() { // Original name: get, environment: r4
 1075638:             r0 = _closure0_slot12;
 1075639:             return r0;
 1075640:         };
 1075641:         r6[1] = r5;
 1075642:         r5 = 'zipWithPassword';
 1075643:         r5 = r7.bind(r9)(r8, r5, r6);
 1075644:         r9 = r3.Object;
 1075645:         r7 = r9.defineProperty;
 1075646:         r6 = {'enumerable': true, 'get': null};
 1075647:         r5 = function() { // Original name: get, environment: r4
 1075648:             r0 = _closure0_slot13;
 1075649:             return r0;
 1075650:         };
 1075651:         r6[1] = r5;
 1075652:         r5 = 'zip';
 1075653:         r5 = r7.bind(r9)(r8, r5, r6);
 1075654:         r9 = r3.Object;
 1075655:         r7 = r9.defineProperty;
 1075656:         r6 = {'enumerable': true, 'get': null};
 1075657:         r5 = function() { // Original name: get, environment: r4
 1075658:             r0 = _closure0_slot14;
 1075659:             return r0;
 1075660:         };
 1075661:         r6[1] = r5;
 1075662:         r5 = 'unzipAssets';
 1075663:         r5 = r7.bind(r9)(r8, r5, r6);
 1075664:         r9 = r3.Object;
 1075665:         r7 = r9.defineProperty;
 1075666:         r6 = {'enumerable': true, 'get': null};
 1075667:         r5 = function() { // Original name: get, environment: r4
 1075668:             r0 = _closure0_slot15;
 1075669:             return r0;
 1075670:         };
 1075671:         r6[1] = r5;
 1075672:         r5 = 'subscribe';
 1075673:         r5 = r7.bind(r9)(r8, r5, r6);
 1075674:         r7 = r3.Object;
 1075675:         r6 = r7.defineProperty;
 1075676:         r5 = {'enumerable': true, 'get': null};
 1075677:         r3 = function() { // Original name: get, environment: r4
 1075678:             r0 = _closure0_slot16;
 1075679:             return r0;
 1075680:         };
 1075681:         r5[1] = r3;
 1075682:         r3 = 'getUncompressedSize';
 1075683:         r3 = r6.bind(r7)(r8, r3, r5);
 1075684:         r3 = a6;
 1075685:         r5 = r3[r0];
 1075686:         r1 = undefined;
 1075687:         r3 = a1;
 1075688:         r3 = r3.bind(r1)(r5);
 1075689:         var _closure0_slot0 = r3;
 1075690:         r2 = null;
 1075691:         var _closure0_slot1 = r2;
 1075692:         var _closure0_slot2 = r2;
 1075693:         r3 = function(a0) { // Original name: normalizeFilePath
 1075694:             _fun18477: for(var _fun18477_ip = 0; ; ) switch(_fun18477_ip) {
 1075695: case 0:
 1075696:                 r3 = a0;
 1075697:                 r2 = r3.startsWith;
 1075698:                 r1 = 'file://';
 1075699:                 r2 = r2.bind(r3)(r1);
 1075700:                 r1 = r3;
 1075701:                 if(!r2) { _fun18477_ip = 36; continue _fun18477 }
 1075702: case 23:
 1075703:                 r2 = r3.slice;
 1075704:                 r0 = 7;
 1075705:                 r1 = r2.bind(r3)(r0);
 1075706: case 36:
 1075707:                 return r1;
 1075708:             }
 1075709:         };
 1075710:         var _closure0_slot3 = r3;
 1075711:         r3 = {'STANDARD': 'STANDARD', 'AES_128': 'AES-128', 'AES_256': 'AES-256'};
 1075712:         var _closure0_slot4 = r3;
 1075713:         r0 = -1;
 1075714:         var _closure0_slot5 = r0;
 1075715:         r0 = 0;
 1075716:         var _closure0_slot6 = r0;
 1075717:         r0 = 1;
 1075718:         var _closure0_slot7 = r0;
 1075719:         r0 = 9;
 1075720:         var _closure0_slot8 = r0;
 1075721:         r3 = function(a0, a1) { // Original name: unzip, environment: r4
 1075722:             _fun18478: for(var _fun18478_ip = 0; ; ) switch(_fun18478_ip) {
 1075723: case 0:
 1075724:                 r6 = arguments[2];
 1075725:                 r1 = undefined;
 1075726:                 if(!(r6 === r1)) { _fun18478_ip = 13; continue _fun18478 }
 1075727: case 9:
 1075728:                 r6 = 'UTF-8';
 1075729: case 13:
 1075730:                 r3 = _closure0_slot1;
 1075731:                 if(r3) { _fun18478_ip = 134; continue _fun18478 }
 1075732: case 23:
 1075733:                 r3 = _closure0_slot0;
 1075734:                 r7 = r3.TurboModuleRegistry;
 1075735:                 r5 = r7.get;
 1075736:                 r4 = 'RNZipArchive';
 1075737:                 r4 = r5.bind(r7)(r4);
 1075738:                 _closure0_slot1 = r4;
 1075739:                 if(r4) { _fun18478_ip = 73; continue _fun18478 }
 1075740: case 54:
 1075741:                 r5 = r3.NativeModules;
 1075742:                 r5 = r5.RNZipArchive;
 1075743:                 _closure0_slot1 = r5;
 1075744:                 r4 = r5;
 1075745: case 73:
 1075746:                 if(r4) { _fun18478_ip = 105; continue _fun18478 }
 1075747: case 76:
 1075748:                 r4 = global;
 1075749:                 r7 = r4.Error;
 1075750:                 r5 = Object.create(r7.prototype);
 1075751:                 r12 = 'react-native-zip-archive: Native module not found. Please ensure the library is properly linked and you are using React Native >= 0.70.0';
 1075752:                 r13 = r5;
 1075753:                 r4 = new r14[r7](r13, r12);
 1075754:                 r4 = r4 instanceof Object ? r4 : r5;
 1075755:                 throw r4;
 1075756: case 105:
 1075757:                 r5 = r3.NativeEventEmitter;
 1075758:                 r12 = _closure0_slot1;
 1075759:                 r4 = Object.create(r5.prototype);
 1075760:                 r13 = r4;
 1075761:                 r3 = new r14[r5](r13, r12);
 1075762:                 r3 = r3 instanceof Object ? r3 : r4;
 1075763:                 _closure0_slot2 = r3;
 1075764: case 134:
 1075765:                 r5 = _closure0_slot1;
 1075766:                 r4 = r5.unzip;
 1075767:                 r2 = _closure0_slot3;
 1075768:                 if(!(typeof r2 !== 'object')) { _fun18478_ip = 164; continue _fun18478 }
 1075769: case 156:
 1075770:                 r12 = 'Trying to call a non-function';
 1075771:                 r3 = throwTypeError(r13);
 1075772: case 164:
 1075773:                 r9 = a0;
 1075774:                 r3 = r9.startsWith;
 1075775:                 r7 = 'file://';
 1075776:                 r8 = r3.bind(r9)(r7);
 1075777:                 r3 = r9;
 1075778:                 if(!r8) { _fun18478_ip = 200; continue _fun18478 }
 1075779: case 187:
 1075780:                 r8 = r9.slice;
 1075781:                 r0 = 7;
 1075782:                 r3 = r8.bind(r9)(r0);
 1075783: case 200:
 1075784:                 if(!(typeof r2 !== 'object')) { _fun18478_ip = 216; continue _fun18478 }
 1075785: case 208:
 1075786:                 r12 = 'Trying to call a non-function';
 1075787:                 r2 = throwTypeError(r13);
 1075788: case 216:
 1075789:                 r8 = a1;
 1075790:                 r2 = r8.startsWith;
 1075791:                 r7 = r2.bind(r8)(r7);
 1075792:                 r2 = r8;
 1075793:                 if(!r7) { _fun18478_ip = 248; continue _fun18478 }
 1075794: case 235:
 1075795:                 r7 = r8.slice;
 1075796:                 r0 = 7;
 1075797:                 r2 = r7.bind(r8)(r0);
 1075798: case 248:
 1075799:                 r2 = r4.bind(r5)(r3, r2, r6);
 1075800:                 return r2;
 1075801:             }
 1075802:         };
 1075803:         var _closure0_slot9 = r3;
 1075804:         r3 = function(a0) { // Original name: isPasswordProtected, environment: r4
 1075805:             _fun18479: for(var _fun18479_ip = 0; ; ) switch(_fun18479_ip) {
 1075806: case 0:
 1075807:                 r3 = _closure0_slot1;
 1075808:                 if(r3) { _fun18479_ip = 121; continue _fun18479 }
 1075809: case 10:
 1075810:                 r3 = _closure0_slot0;
 1075811:                 r6 = r3.TurboModuleRegistry;
 1075812:                 r5 = r6.get;
 1075813:                 r4 = 'RNZipArchive';
 1075814:                 r4 = r5.bind(r6)(r4);
 1075815:                 _closure0_slot1 = r4;
 1075816:                 if(r4) { _fun18479_ip = 60; continue _fun18479 }
 1075817: case 41:
 1075818:                 r5 = r3.NativeModules;
 1075819:                 r5 = r5.RNZipArchive;
 1075820:                 _closure0_slot1 = r5;
 1075821:                 r4 = r5;
 1075822: case 60:
 1075823:                 if(r4) { _fun18479_ip = 92; continue _fun18479 }
 1075824: case 63:
 1075825:                 r4 = global;
 1075826:                 r6 = r4.Error;
 1075827:                 r5 = Object.create(r6.prototype);
 1075828:                 r7 = 'react-native-zip-archive: Native module not found. Please ensure the library is properly linked and you are using React Native >= 0.70.0';
 1075829:                 r8 = r5;
 1075830:                 r4 = new r9[r6](r8, r7);
 1075831:                 r4 = r4 instanceof Object ? r4 : r5;
 1075832:                 throw r4;
 1075833: case 92:
 1075834:                 r5 = r3.NativeEventEmitter;
 1075835:                 r7 = _closure0_slot1;
 1075836:                 r4 = Object.create(r5.prototype);
 1075837:                 r8 = r4;
 1075838:                 r3 = new r9[r5](r8, r7);
 1075839:                 r3 = r3 instanceof Object ? r3 : r4;
 1075840:                 _closure0_slot2 = r3;
 1075841: case 121:
 1075842:                 r4 = _closure0_slot1;
 1075843:                 r3 = r4.isPasswordProtected;
 1075844:                 r2 = _closure0_slot3;
 1075845:                 if(!(typeof r2 !== 'object')) { _fun18479_ip = 151; continue _fun18479 }
 1075846: case 143:
 1075847:                 r7 = 'Trying to call a non-function';
 1075848:                 r2 = throwTypeError(r8);
 1075849: case 151:
 1075850:                 r6 = a0;
 1075851:                 r5 = r6.startsWith;
 1075852:                 r2 = 'file://';
 1075853:                 r5 = r5.bind(r6)(r2);
 1075854:                 r2 = r6;
 1075855:                 if(!r5) { _fun18479_ip = 187; continue _fun18479 }
 1075856: case 174:
 1075857:                 r5 = r6.slice;
 1075858:                 r0 = 7;
 1075859:                 r2 = r5.bind(r6)(r0);
 1075860: case 187:
 1075861:                 r4 = r3.bind(r4)(r2);
 1075862:                 r3 = r4.then;
 1075863:                 r1 = undefined;
 1075864:                 r2 = function(a0) {
 1075865:                     r1 = a0;
 1075866:                     r0 = !r1;
 1075867:                     r0 = !r0;
 1075868:                     return r0;
 1075869:                 };
 1075870:                 r2 = r3.bind(r4)(r2);
 1075871:                 return r2;
 1075872:             }
 1075873:         };
 1075874:         var _closure0_slot10 = r3;
 1075875:         r3 = function(a0, a1, a2) { // Original name: unzipWithPassword, environment: r4
 1075876:             _fun18480: for(var _fun18480_ip = 0; ; ) switch(_fun18480_ip) {
 1075877: case 0:
 1075878:                 r2 = _closure0_slot1;
 1075879:                 if(r2) { _fun18480_ip = 121; continue _fun18480 }
 1075880: case 10:
 1075881:                 r2 = _closure0_slot0;
 1075882:                 r5 = r2.TurboModuleRegistry;
 1075883:                 r4 = r5.get;
 1075884:                 r3 = 'RNZipArchive';
 1075885:                 r3 = r4.bind(r5)(r3);
 1075886:                 _closure0_slot1 = r3;
 1075887:                 if(r3) { _fun18480_ip = 60; continue _fun18480 }
 1075888: case 41:
 1075889:                 r4 = r2.NativeModules;
 1075890:                 r4 = r4.RNZipArchive;
 1075891:                 _closure0_slot1 = r4;
 1075892:                 r3 = r4;
 1075893: case 60:
 1075894:                 if(r3) { _fun18480_ip = 92; continue _fun18480 }
 1075895: case 63:
 1075896:                 r3 = global;
 1075897:                 r5 = r3.Error;
 1075898:                 r4 = Object.create(r5.prototype);
 1075899:                 r10 = 'react-native-zip-archive: Native module not found. Please ensure the library is properly linked and you are using React Native >= 0.70.0';
 1075900:                 r11 = r4;
 1075901:                 r3 = new r12[r5](r11, r10);
 1075902:                 r3 = r3 instanceof Object ? r3 : r4;
 1075903:                 throw r3;
 1075904: case 92:
 1075905:                 r4 = r2.NativeEventEmitter;
 1075906:                 r10 = _closure0_slot1;
 1075907:                 r3 = Object.create(r4.prototype);
 1075908:                 r11 = r3;
 1075909:                 r2 = new r12[r4](r11, r10);
 1075910:                 r2 = r2 instanceof Object ? r2 : r3;
 1075911:                 _closure0_slot2 = r2;
 1075912: case 121:
 1075913:                 r5 = _closure0_slot1;
 1075914:                 r4 = r5.unzipWithPassword;
 1075915:                 r1 = _closure0_slot3;
 1075916:                 if(!(typeof r1 !== 'object')) { _fun18480_ip = 151; continue _fun18480 }
 1075917: case 143:
 1075918:                 r10 = 'Trying to call a non-function';
 1075919:                 r2 = throwTypeError(r11);
 1075920: case 151:
 1075921:                 r7 = a0;
 1075922:                 r3 = r7.startsWith;
 1075923:                 r2 = 'file://';
 1075924:                 r6 = r3.bind(r7)(r2);
 1075925:                 r3 = r7;
 1075926:                 if(!r6) { _fun18480_ip = 187; continue _fun18480 }
 1075927: case 174:
 1075928:                 r6 = r7.slice;
 1075929:                 r0 = 7;
 1075930:                 r3 = r6.bind(r7)(r0);
 1075931: case 187:
 1075932:                 if(!(typeof r1 !== 'object')) { _fun18480_ip = 203; continue _fun18480 }
 1075933: case 195:
 1075934:                 r10 = 'Trying to call a non-function';
 1075935:                 r1 = throwTypeError(r11);
 1075936: case 203:
 1075937:                 r6 = a1;
 1075938:                 r1 = r6.startsWith;
 1075939:                 r1 = r1.bind(r6)(r2);
 1075940:                 r2 = r6;
 1075941:                 if(!r1) { _fun18480_ip = 235; continue _fun18480 }
 1075942: case 222:
 1075943:                 r1 = r6.slice;
 1075944:                 r0 = 7;
 1075945:                 r2 = r1.bind(r6)(r0);
 1075946: case 235:
 1075947:                 r1 = a2;
 1075948:                 r1 = r4.bind(r5)(r3, r2, r1);
 1075949:                 return r1;
 1075950:             }
 1075951:         };
 1075952:         var _closure0_slot11 = r3;
 1075953:         r3 = function(a0, a1, a2) { // Original name: zipWithPassword, environment: r4
 1075954:             _fun18481: for(var _fun18481_ip = 0; ; ) switch(_fun18481_ip) {
 1075955: case 0:
 1075956:                 r9 = arguments[3];
 1075957:                 r1 = undefined;
 1075958:                 if(!(r9 === r1)) { _fun18481_ip = 13; continue _fun18481 }
 1075959: case 9:
 1075960:                 r9 = '';
 1075961: case 13:
 1075962:                 r8 = arguments[4];
 1075963:                 if(!(r8 === r1)) { _fun18481_ip = 27; continue _fun18481 }
 1075964: case 23:
 1075965:                 r8 = _closure0_slot5;
 1075966: case 27:
 1075967:                 r2 = _closure0_slot1;
 1075968:                 if(r2) { _fun18481_ip = 145; continue _fun18481 }
 1075969: case 34:
 1075970:                 r2 = _closure0_slot0;
 1075971:                 r6 = r2.TurboModuleRegistry;
 1075972:                 r5 = r6.get;
 1075973:                 r4 = 'RNZipArchive';
 1075974:                 r4 = r5.bind(r6)(r4);
 1075975:                 _closure0_slot1 = r4;
 1075976:                 if(r4) { _fun18481_ip = 84; continue _fun18481 }
 1075977: case 65:
 1075978:                 r5 = r2.NativeModules;
 1075979:                 r5 = r5.RNZipArchive;
 1075980:                 _closure0_slot1 = r5;
 1075981:                 r4 = r5;
 1075982: case 84:
 1075983:                 if(r4) { _fun18481_ip = 116; continue _fun18481 }
 1075984: case 87:
 1075985:                 r4 = global;
 1075986:                 r6 = r4.Error;
 1075987:                 r5 = Object.create(r6.prototype);
 1075988:                 r18 = 'react-native-zip-archive: Native module not found. Please ensure the library is properly linked and you are using React Native >= 0.70.0';
 1075989:                 r19 = r5;
 1075990:                 r4 = new r20[r6](r19, r18);
 1075991:                 r4 = r4 instanceof Object ? r4 : r5;
 1075992:                 throw r4;
 1075993: case 116:
 1075994:                 r5 = r2.NativeEventEmitter;
 1075995:                 r18 = _closure0_slot1;
 1075996:                 r4 = Object.create(r5.prototype);
 1075997:                 r19 = r4;
 1075998:                 r2 = new r20[r5](r19, r18);
 1075999:                 r2 = r2 instanceof Object ? r2 : r4;
 1076000:                 _closure0_slot2 = r2;
 1076001: case 145:
 1076002:                 r10 = a0;
 1076003:                 r11 = a1;
 1076004:                 r7 = a2;
 1076005:                 r6 = _closure0_slot1;
 1076006:                 r2 = global;
 1076007:                 r4 = r2.Array;
 1076008:                 r2 = r4.isArray;
 1076009:                 r2 = r2.bind(r4)(r10);
 1076010:                 if(r2) { _fun18481_ip = 310; continue _fun18481 }
 1076011: case 182:
 1076012:                 r5 = r6.zipFolderWithPassword;
 1076013:                 r2 = _closure0_slot3;
 1076014:                 if(!(typeof r2 !== 'object')) { _fun18481_ip = 208; continue _fun18481 }
 1076015: case 200:
 1076016:                 r18 = 'Trying to call a non-function';
 1076017:                 r4 = throwTypeError(r19);
 1076018: case 208:
 1076019:                 r4 = r10.startsWith;
 1076020:                 r12 = 'file://';
 1076021:                 r13 = r4.bind(r10)(r12);
 1076022:                 r4 = r10;
 1076023:                 if(!r13) { _fun18481_ip = 241; continue _fun18481 }
 1076024: case 228:
 1076025:                 r13 = r10.slice;
 1076026:                 r0 = 7;
 1076027:                 r4 = r13.bind(r10)(r0);
 1076028: case 241:
 1076029:                 if(!(typeof r2 !== 'object')) { _fun18481_ip = 257; continue _fun18481 }
 1076030: case 249:
 1076031:                 r18 = 'Trying to call a non-function';
 1076032:                 r2 = throwTypeError(r19);
 1076033: case 257:
 1076034:                 r2 = r11.startsWith;
 1076035:                 r12 = r2.bind(r11)(r12);
 1076036:                 r2 = r11;
 1076037:                 if(!r12) { _fun18481_ip = 286; continue _fun18481 }
 1076038: case 273:
 1076039:                 r12 = r11.slice;
 1076040:                 r0 = 7;
 1076041:                 r2 = r12.bind(r11)(r0);
 1076042: case 286:
 1076043:                 r19 = r6;
 1076044:                 r18 = r4;
 1076045:                 r17 = r2;
 1076046:                 r16 = r7;
 1076047:                 r15 = r9;
 1076048:                 r14 = r8;
 1076049:                 r2 = r20[r5](r19, r18, r17, r16, r15, r14);
 1076050:                 _fun18481_ip = 401; continue _fun18481;
 1076051: case 310:
 1076052:                 r5 = r6.zipFilesWithPassword;
 1076053:                 r4 = r10.map;
 1076054:                 r3 = _closure0_slot3;
 1076055:                 r4 = r4.bind(r10)(r3);
 1076056:                 if(!(typeof r3 !== 'object')) { _fun18481_ip = 346; continue _fun18481 }
 1076057: case 338:
 1076058:                 r18 = 'Trying to call a non-function';
 1076059:                 r3 = throwTypeError(r19);
 1076060: case 346:
 1076061:                 r10 = r11.startsWith;
 1076062:                 r3 = 'file://';
 1076063:                 r10 = r10.bind(r11)(r3);
 1076064:                 r3 = r11;
 1076065:                 if(!r10) { _fun18481_ip = 379; continue _fun18481 }
 1076066: case 366:
 1076067:                 r10 = r11.slice;
 1076068:                 r0 = 7;
 1076069:                 r3 = r10.bind(r11)(r0);
 1076070: case 379:
 1076071:                 r19 = r6;
 1076072:                 r18 = r4;
 1076073:                 r17 = r3;
 1076074:                 r16 = r7;
 1076075:                 r15 = r9;
 1076076:                 r14 = r8;
 1076077:                 r2 = r20[r5](r19, r18, r17, r16, r15, r14);
 1076078: case 401:
 1076079:                 return r2;
 1076080:             }
 1076081:         };
 1076082:         var _closure0_slot12 = r3;
 1076083:         r3 = function(a0, a1) { // Original name: zip, environment: r4
 1076084:             _fun18482: for(var _fun18482_ip = 0; ; ) switch(_fun18482_ip) {
 1076085: case 0:
 1076086:                 r7 = arguments[2];
 1076087:                 r1 = undefined;
 1076088:                 if(!(r7 === r1)) { _fun18482_ip = 16; continue _fun18482 }
 1076089: case 12:
 1076090:                 r7 = _closure0_slot5;
 1076091: case 16:
 1076092:                 r2 = _closure0_slot1;
 1076093:                 if(r2) { _fun18482_ip = 134; continue _fun18482 }
 1076094: case 23:
 1076095:                 r2 = _closure0_slot0;
 1076096:                 r6 = r2.TurboModuleRegistry;
 1076097:                 r5 = r6.get;
 1076098:                 r4 = 'RNZipArchive';
 1076099:                 r4 = r5.bind(r6)(r4);
 1076100:                 _closure0_slot1 = r4;
 1076101:                 if(r4) { _fun18482_ip = 73; continue _fun18482 }
 1076102: case 54:
 1076103:                 r5 = r2.NativeModules;
 1076104:                 r5 = r5.RNZipArchive;
 1076105:                 _closure0_slot1 = r5;
 1076106:                 r4 = r5;
 1076107: case 73:
 1076108:                 if(r4) { _fun18482_ip = 105; continue _fun18482 }
 1076109: case 76:
 1076110:                 r4 = global;
 1076111:                 r6 = r4.Error;
 1076112:                 r5 = Object.create(r6.prototype);
 1076113:                 r14 = 'react-native-zip-archive: Native module not found. Please ensure the library is properly linked and you are using React Native >= 0.70.0';
 1076114:                 r15 = r5;
 1076115:                 r4 = new r16[r6](r15, r14);
 1076116:                 r4 = r4 instanceof Object ? r4 : r5;
 1076117:                 throw r4;
 1076118: case 105:
 1076119:                 r5 = r2.NativeEventEmitter;
 1076120:                 r14 = _closure0_slot1;
 1076121:                 r4 = Object.create(r5.prototype);
 1076122:                 r15 = r4;
 1076123:                 r2 = new r16[r5](r15, r14);
 1076124:                 r2 = r2 instanceof Object ? r2 : r4;
 1076125:                 _closure0_slot2 = r2;
 1076126: case 134:
 1076127:                 r8 = a0;
 1076128:                 r9 = a1;
 1076129:                 r6 = _closure0_slot1;
 1076130:                 r2 = global;
 1076131:                 r4 = r2.Array;
 1076132:                 r2 = r4.isArray;
 1076133:                 r2 = r2.bind(r4)(r8);
 1076134:                 if(r2) { _fun18482_ip = 278; continue _fun18482 }
 1076135: case 165:
 1076136:                 r5 = r6.zipFolder;
 1076137:                 r2 = _closure0_slot3;
 1076138:                 if(!(typeof r2 !== 'object')) { _fun18482_ip = 191; continue _fun18482 }
 1076139: case 183:
 1076140:                 r14 = 'Trying to call a non-function';
 1076141:                 r4 = throwTypeError(r15);
 1076142: case 191:
 1076143:                 r4 = r8.startsWith;
 1076144:                 r10 = 'file://';
 1076145:                 r11 = r4.bind(r8)(r10);
 1076146:                 r4 = r8;
 1076147:                 if(!r11) { _fun18482_ip = 224; continue _fun18482 }
 1076148: case 211:
 1076149:                 r11 = r8.slice;
 1076150:                 r0 = 7;
 1076151:                 r4 = r11.bind(r8)(r0);
 1076152: case 224:
 1076153:                 if(!(typeof r2 !== 'object')) { _fun18482_ip = 240; continue _fun18482 }
 1076154: case 232:
 1076155:                 r14 = 'Trying to call a non-function';
 1076156:                 r2 = throwTypeError(r15);
 1076157: case 240:
 1076158:                 r2 = r9.startsWith;
 1076159:                 r10 = r2.bind(r9)(r10);
 1076160:                 r2 = r9;
 1076161:                 if(!r10) { _fun18482_ip = 269; continue _fun18482 }
 1076162: case 256:
 1076163:                 r10 = r9.slice;
 1076164:                 r0 = 7;
 1076165:                 r2 = r10.bind(r9)(r0);
 1076166: case 269:
 1076167:                 r2 = r5.bind(r6)(r4, r2, r7);
 1076168:                 _fun18482_ip = 354; continue _fun18482;
 1076169: case 278:
 1076170:                 r5 = r6.zipFiles;
 1076171:                 r4 = r8.map;
 1076172:                 r3 = _closure0_slot3;
 1076173:                 r4 = r4.bind(r8)(r3);
 1076174:                 if(!(typeof r3 !== 'object')) { _fun18482_ip = 314; continue _fun18482 }
 1076175: case 306:
 1076176:                 r14 = 'Trying to call a non-function';
 1076177:                 r3 = throwTypeError(r15);
 1076178: case 314:
 1076179:                 r8 = r9.startsWith;
 1076180:                 r3 = 'file://';
 1076181:                 r8 = r8.bind(r9)(r3);
 1076182:                 r3 = r9;
 1076183:                 if(!r8) { _fun18482_ip = 347; continue _fun18482 }
 1076184: case 334:
 1076185:                 r8 = r9.slice;
 1076186:                 r0 = 7;
 1076187:                 r3 = r8.bind(r9)(r0);
 1076188: case 347:
 1076189:                 r2 = r5.bind(r6)(r4, r3, r7);
 1076190: case 354:
 1076191:                 return r2;
 1076192:             }
 1076193:         };
 1076194:         var _closure0_slot13 = r3;
 1076195:         r3 = function(a0, a1) { // Original name: unzipAssets, environment: r4
 1076196:             _fun18483: for(var _fun18483_ip = 0; ; ) switch(_fun18483_ip) {
 1076197: case 0:
 1076198:                 r2 = _closure0_slot1;
 1076199:                 if(r2) { _fun18483_ip = 121; continue _fun18483 }
 1076200: case 10:
 1076201:                 r2 = _closure0_slot0;
 1076202:                 r5 = r2.TurboModuleRegistry;
 1076203:                 r4 = r5.get;
 1076204:                 r3 = 'RNZipArchive';
 1076205:                 r3 = r4.bind(r5)(r3);
 1076206:                 _closure0_slot1 = r3;
 1076207:                 if(r3) { _fun18483_ip = 60; continue _fun18483 }
 1076208: case 41:
 1076209:                 r4 = r2.NativeModules;
 1076210:                 r4 = r4.RNZipArchive;
 1076211:                 _closure0_slot1 = r4;
 1076212:                 r3 = r4;
 1076213: case 60:
 1076214:                 if(r3) { _fun18483_ip = 92; continue _fun18483 }
 1076215: case 63:
 1076216:                 r3 = global;
 1076217:                 r5 = r3.Error;
 1076218:                 r4 = Object.create(r5.prototype);
 1076219:                 r9 = 'react-native-zip-archive: Native module not found. Please ensure the library is properly linked and you are using React Native >= 0.70.0';
 1076220:                 r10 = r4;
 1076221:                 r3 = new r11[r5](r10, r9);
 1076222:                 r3 = r3 instanceof Object ? r3 : r4;
 1076223:                 throw r3;
 1076224: case 92:
 1076225:                 r4 = r2.NativeEventEmitter;
 1076226:                 r9 = _closure0_slot1;
 1076227:                 r3 = Object.create(r4.prototype);
 1076228:                 r10 = r3;
 1076229:                 r2 = new r11[r4](r10, r9);
 1076230:                 r2 = r2 instanceof Object ? r2 : r3;
 1076231:                 _closure0_slot2 = r2;
 1076232: case 121:
 1076233:                 r4 = _closure0_slot1;
 1076234:                 r2 = r4.unzipAssets;
 1076235:                 if(r2) { _fun18483_ip = 163; continue _fun18483 }
 1076236: case 134:
 1076237:                 r2 = global;
 1076238:                 r5 = r2.Error;
 1076239:                 r3 = Object.create(r5.prototype);
 1076240:                 r9 = 'unzipAssets not supported on this platform';
 1076241:                 r10 = r3;
 1076242:                 r2 = new r11[r5](r10, r9);
 1076243:                 r2 = r2 instanceof Object ? r2 : r3;
 1076244:                 throw r2;
 1076245: case 163:
 1076246:                 r3 = r4.unzipAssets;
 1076247:                 r1 = _closure0_slot3;
 1076248:                 if(!(typeof r1 !== 'object')) { _fun18483_ip = 189; continue _fun18483 }
 1076249: case 181:
 1076250:                 r9 = 'Trying to call a non-function';
 1076251:                 r2 = throwTypeError(r10);
 1076252: case 189:
 1076253:                 r7 = a0;
 1076254:                 r2 = r7.startsWith;
 1076255:                 r5 = 'file://';
 1076256:                 r6 = r2.bind(r7)(r5);
 1076257:                 r2 = r7;
 1076258:                 if(!r6) { _fun18483_ip = 225; continue _fun18483 }
 1076259: case 212:
 1076260:                 r6 = r7.slice;
 1076261:                 r0 = 7;
 1076262:                 r2 = r6.bind(r7)(r0);
 1076263: case 225:
 1076264:                 if(!(typeof r1 !== 'object')) { _fun18483_ip = 241; continue _fun18483 }
 1076265: case 233:
 1076266:                 r9 = 'Trying to call a non-function';
 1076267:                 r1 = throwTypeError(r10);
 1076268: case 241:
 1076269:                 r6 = a1;
 1076270:                 r1 = r6.startsWith;
 1076271:                 r5 = r1.bind(r6)(r5);
 1076272:                 r1 = r6;
 1076273:                 if(!r5) { _fun18483_ip = 273; continue _fun18483 }
END SOURCE EXCERPT

## Anchor: RNZipArchive

Occurrences: 16; source lines: 1075736, 1075742, 1075813, 1075819, 1075884, 1075890, 1075973, 1075979, 1076098, 1076104, 1076204, 1076210, 1076293, 1076299, 1076346, 1076352

### Match 1 (source line 1075736)

SOURCE EXCERPT
 1075731:                 if(r3) { _fun18478_ip = 134; continue _fun18478 }
 1075732: case 23:
 1075733:                 r3 = _closure0_slot0;
 1075734:                 r7 = r3.TurboModuleRegistry;
 1075735:                 r5 = r7.get;
 1075736:                 r4 = 'RNZipArchive';
 1075737:                 r4 = r5.bind(r7)(r4);
 1075738:                 _closure0_slot1 = r4;
 1075739:                 if(r4) { _fun18478_ip = 73; continue _fun18478 }
 1075740: case 54:
 1075741:                 r5 = r3.NativeModules;
 1075742:                 r5 = r5.RNZipArchive;
 1075743:                 _closure0_slot1 = r5;
 1075744:                 r4 = r5;
 1075745: case 73:
 1075746:                 if(r4) { _fun18478_ip = 105; continue _fun18478 }
 1075747: case 76:
 1075748:                 r4 = global;
 1075749:                 r7 = r4.Error;
 1075750:                 r5 = Object.create(r7.prototype);
 1075751:                 r12 = 'react-native-zip-archive: Native module not found. Please ensure the library is properly linked and you are using React Native >= 0.70.0';
 1075752:                 r13 = r5;
 1075753:                 r4 = new r14[r7](r13, r12);
 1075754:                 r4 = r4 instanceof Object ? r4 : r5;
 1075755:                 throw r4;
 1075756: case 105:
 1075757:                 r5 = r3.NativeEventEmitter;
 1075758:                 r12 = _closure0_slot1;
 1075759:                 r4 = Object.create(r5.prototype);
 1075760:                 r13 = r4;
 1075761:                 r3 = new r14[r5](r13, r12);
 1075762:                 r3 = r3 instanceof Object ? r3 : r4;
 1075763:                 _closure0_slot2 = r3;
 1075764: case 134:
END SOURCE EXCERPT

### Match 2 (source line 1075742)

SOURCE EXCERPT
 1075737:                 r4 = r5.bind(r7)(r4);
 1075738:                 _closure0_slot1 = r4;
 1075739:                 if(r4) { _fun18478_ip = 73; continue _fun18478 }
 1075740: case 54:
 1075741:                 r5 = r3.NativeModules;
 1075742:                 r5 = r5.RNZipArchive;
 1075743:                 _closure0_slot1 = r5;
 1075744:                 r4 = r5;
 1075745: case 73:
 1075746:                 if(r4) { _fun18478_ip = 105; continue _fun18478 }
 1075747: case 76:
 1075748:                 r4 = global;
 1075749:                 r7 = r4.Error;
 1075750:                 r5 = Object.create(r7.prototype);
 1075751:                 r12 = 'react-native-zip-archive: Native module not found. Please ensure the library is properly linked and you are using React Native >= 0.70.0';
 1075752:                 r13 = r5;
 1075753:                 r4 = new r14[r7](r13, r12);
 1075754:                 r4 = r4 instanceof Object ? r4 : r5;
 1075755:                 throw r4;
 1075756: case 105:
 1075757:                 r5 = r3.NativeEventEmitter;
 1075758:                 r12 = _closure0_slot1;
 1075759:                 r4 = Object.create(r5.prototype);
 1075760:                 r13 = r4;
 1075761:                 r3 = new r14[r5](r13, r12);
 1075762:                 r3 = r3 instanceof Object ? r3 : r4;
 1075763:                 _closure0_slot2 = r3;
 1075764: case 134:
 1075765:                 r5 = _closure0_slot1;
 1075766:                 r4 = r5.unzip;
 1075767:                 r2 = _closure0_slot3;
 1075768:                 if(!(typeof r2 !== 'object')) { _fun18478_ip = 164; continue _fun18478 }
 1075769: case 156:
 1075770:                 r12 = 'Trying to call a non-function';
END SOURCE EXCERPT

### Match 3 (source line 1075813)

SOURCE EXCERPT
 1075808:                 if(r3) { _fun18479_ip = 121; continue _fun18479 }
 1075809: case 10:
 1075810:                 r3 = _closure0_slot0;
 1075811:                 r6 = r3.TurboModuleRegistry;
 1075812:                 r5 = r6.get;
 1075813:                 r4 = 'RNZipArchive';
 1075814:                 r4 = r5.bind(r6)(r4);
 1075815:                 _closure0_slot1 = r4;
 1075816:                 if(r4) { _fun18479_ip = 60; continue _fun18479 }
 1075817: case 41:
 1075818:                 r5 = r3.NativeModules;
 1075819:                 r5 = r5.RNZipArchive;
 1075820:                 _closure0_slot1 = r5;
 1075821:                 r4 = r5;
 1075822: case 60:
 1075823:                 if(r4) { _fun18479_ip = 92; continue _fun18479 }
 1075824: case 63:
 1075825:                 r4 = global;
 1075826:                 r6 = r4.Error;
 1075827:                 r5 = Object.create(r6.prototype);
 1075828:                 r7 = 'react-native-zip-archive: Native module not found. Please ensure the library is properly linked and you are using React Native >= 0.70.0';
 1075829:                 r8 = r5;
 1075830:                 r4 = new r9[r6](r8, r7);
 1075831:                 r4 = r4 instanceof Object ? r4 : r5;
 1075832:                 throw r4;
 1075833: case 92:
 1075834:                 r5 = r3.NativeEventEmitter;
 1075835:                 r7 = _closure0_slot1;
 1075836:                 r4 = Object.create(r5.prototype);
 1075837:                 r8 = r4;
 1075838:                 r3 = new r9[r5](r8, r7);
 1075839:                 r3 = r3 instanceof Object ? r3 : r4;
 1075840:                 _closure0_slot2 = r3;
 1075841: case 121:
END SOURCE EXCERPT

### Match 4 (source line 1075819)

SOURCE EXCERPT
 1075814:                 r4 = r5.bind(r6)(r4);
 1075815:                 _closure0_slot1 = r4;
 1075816:                 if(r4) { _fun18479_ip = 60; continue _fun18479 }
 1075817: case 41:
 1075818:                 r5 = r3.NativeModules;
 1075819:                 r5 = r5.RNZipArchive;
 1075820:                 _closure0_slot1 = r5;
 1075821:                 r4 = r5;
 1075822: case 60:
 1075823:                 if(r4) { _fun18479_ip = 92; continue _fun18479 }
 1075824: case 63:
 1075825:                 r4 = global;
 1075826:                 r6 = r4.Error;
 1075827:                 r5 = Object.create(r6.prototype);
 1075828:                 r7 = 'react-native-zip-archive: Native module not found. Please ensure the library is properly linked and you are using React Native >= 0.70.0';
 1075829:                 r8 = r5;
 1075830:                 r4 = new r9[r6](r8, r7);
 1075831:                 r4 = r4 instanceof Object ? r4 : r5;
 1075832:                 throw r4;
 1075833: case 92:
 1075834:                 r5 = r3.NativeEventEmitter;
 1075835:                 r7 = _closure0_slot1;
 1075836:                 r4 = Object.create(r5.prototype);
 1075837:                 r8 = r4;
 1075838:                 r3 = new r9[r5](r8, r7);
 1075839:                 r3 = r3 instanceof Object ? r3 : r4;
 1075840:                 _closure0_slot2 = r3;
 1075841: case 121:
 1075842:                 r4 = _closure0_slot1;
 1075843:                 r3 = r4.isPasswordProtected;
 1075844:                 r2 = _closure0_slot3;
 1075845:                 if(!(typeof r2 !== 'object')) { _fun18479_ip = 151; continue _fun18479 }
 1075846: case 143:
 1075847:                 r7 = 'Trying to call a non-function';
END SOURCE EXCERPT

### Match 5 (source line 1075884)

SOURCE EXCERPT
 1075879:                 if(r2) { _fun18480_ip = 121; continue _fun18480 }
 1075880: case 10:
 1075881:                 r2 = _closure0_slot0;
 1075882:                 r5 = r2.TurboModuleRegistry;
 1075883:                 r4 = r5.get;
 1075884:                 r3 = 'RNZipArchive';
 1075885:                 r3 = r4.bind(r5)(r3);
 1075886:                 _closure0_slot1 = r3;
 1075887:                 if(r3) { _fun18480_ip = 60; continue _fun18480 }
 1075888: case 41:
 1075889:                 r4 = r2.NativeModules;
 1075890:                 r4 = r4.RNZipArchive;
 1075891:                 _closure0_slot1 = r4;
 1075892:                 r3 = r4;
 1075893: case 60:
 1075894:                 if(r3) { _fun18480_ip = 92; continue _fun18480 }
 1075895: case 63:
 1075896:                 r3 = global;
 1075897:                 r5 = r3.Error;
 1075898:                 r4 = Object.create(r5.prototype);
 1075899:                 r10 = 'react-native-zip-archive: Native module not found. Please ensure the library is properly linked and you are using React Native >= 0.70.0';
 1075900:                 r11 = r4;
 1075901:                 r3 = new r12[r5](r11, r10);
 1075902:                 r3 = r3 instanceof Object ? r3 : r4;
 1075903:                 throw r3;
 1075904: case 92:
 1075905:                 r4 = r2.NativeEventEmitter;
 1075906:                 r10 = _closure0_slot1;
 1075907:                 r3 = Object.create(r4.prototype);
 1075908:                 r11 = r3;
 1075909:                 r2 = new r12[r4](r11, r10);
 1075910:                 r2 = r2 instanceof Object ? r2 : r3;
 1075911:                 _closure0_slot2 = r2;
 1075912: case 121:
END SOURCE EXCERPT

## Anchor: zipFolder

Occurrences: 2; source lines: 1076012, 1076136

### Match 1 (source line 1076012)

SOURCE EXCERPT
 1076007:                 r4 = r2.Array;
 1076008:                 r2 = r4.isArray;
 1076009:                 r2 = r2.bind(r4)(r10);
 1076010:                 if(r2) { _fun18481_ip = 310; continue _fun18481 }
 1076011: case 182:
 1076012:                 r5 = r6.zipFolderWithPassword;
 1076013:                 r2 = _closure0_slot3;
 1076014:                 if(!(typeof r2 !== 'object')) { _fun18481_ip = 208; continue _fun18481 }
 1076015: case 200:
 1076016:                 r18 = 'Trying to call a non-function';
 1076017:                 r4 = throwTypeError(r19);
 1076018: case 208:
 1076019:                 r4 = r10.startsWith;
 1076020:                 r12 = 'file://';
 1076021:                 r13 = r4.bind(r10)(r12);
 1076022:                 r4 = r10;
 1076023:                 if(!r13) { _fun18481_ip = 241; continue _fun18481 }
 1076024: case 228:
 1076025:                 r13 = r10.slice;
 1076026:                 r0 = 7;
 1076027:                 r4 = r13.bind(r10)(r0);
 1076028: case 241:
 1076029:                 if(!(typeof r2 !== 'object')) { _fun18481_ip = 257; continue _fun18481 }
 1076030: case 249:
 1076031:                 r18 = 'Trying to call a non-function';
 1076032:                 r2 = throwTypeError(r19);
 1076033: case 257:
 1076034:                 r2 = r11.startsWith;
 1076035:                 r12 = r2.bind(r11)(r12);
 1076036:                 r2 = r11;
 1076037:                 if(!r12) { _fun18481_ip = 286; continue _fun18481 }
 1076038: case 273:
 1076039:                 r12 = r11.slice;
 1076040:                 r0 = 7;
END SOURCE EXCERPT

### Match 2 (source line 1076136)

SOURCE EXCERPT
 1076131:                 r4 = r2.Array;
 1076132:                 r2 = r4.isArray;
 1076133:                 r2 = r2.bind(r4)(r8);
 1076134:                 if(r2) { _fun18482_ip = 278; continue _fun18482 }
 1076135: case 165:
 1076136:                 r5 = r6.zipFolder;
 1076137:                 r2 = _closure0_slot3;
 1076138:                 if(!(typeof r2 !== 'object')) { _fun18482_ip = 191; continue _fun18482 }
 1076139: case 183:
 1076140:                 r14 = 'Trying to call a non-function';
 1076141:                 r4 = throwTypeError(r15);
 1076142: case 191:
 1076143:                 r4 = r8.startsWith;
 1076144:                 r10 = 'file://';
 1076145:                 r11 = r4.bind(r8)(r10);
 1076146:                 r4 = r8;
 1076147:                 if(!r11) { _fun18482_ip = 224; continue _fun18482 }
 1076148: case 211:
 1076149:                 r11 = r8.slice;
 1076150:                 r0 = 7;
 1076151:                 r4 = r11.bind(r8)(r0);
 1076152: case 224:
 1076153:                 if(!(typeof r2 !== 'object')) { _fun18482_ip = 240; continue _fun18482 }
 1076154: case 232:
 1076155:                 r14 = 'Trying to call a non-function';
 1076156:                 r2 = throwTypeError(r15);
 1076157: case 240:
 1076158:                 r2 = r9.startsWith;
 1076159:                 r10 = r2.bind(r9)(r10);
 1076160:                 r2 = r9;
 1076161:                 if(!r10) { _fun18482_ip = 269; continue _fun18482 }
 1076162: case 256:
 1076163:                 r10 = r9.slice;
 1076164:                 r0 = 7;
END SOURCE EXCERPT

## Anchor: zipFiles

Occurrences: 2; source lines: 1076052, 1076170

### Match 1 (source line 1076052)

SOURCE EXCERPT
 1076047:                 r15 = r9;
 1076048:                 r14 = r8;
 1076049:                 r2 = r20[r5](r19, r18, r17, r16, r15, r14);
 1076050:                 _fun18481_ip = 401; continue _fun18481;
 1076051: case 310:
 1076052:                 r5 = r6.zipFilesWithPassword;
 1076053:                 r4 = r10.map;
 1076054:                 r3 = _closure0_slot3;
 1076055:                 r4 = r4.bind(r10)(r3);
 1076056:                 if(!(typeof r3 !== 'object')) { _fun18481_ip = 346; continue _fun18481 }
 1076057: case 338:
 1076058:                 r18 = 'Trying to call a non-function';
 1076059:                 r3 = throwTypeError(r19);
 1076060: case 346:
 1076061:                 r10 = r11.startsWith;
 1076062:                 r3 = 'file://';
 1076063:                 r10 = r10.bind(r11)(r3);
 1076064:                 r3 = r11;
 1076065:                 if(!r10) { _fun18481_ip = 379; continue _fun18481 }
 1076066: case 366:
 1076067:                 r10 = r11.slice;
 1076068:                 r0 = 7;
 1076069:                 r3 = r10.bind(r11)(r0);
 1076070: case 379:
 1076071:                 r19 = r6;
 1076072:                 r18 = r4;
 1076073:                 r17 = r3;
 1076074:                 r16 = r7;
 1076075:                 r15 = r9;
 1076076:                 r14 = r8;
 1076077:                 r2 = r20[r5](r19, r18, r17, r16, r15, r14);
 1076078: case 401:
 1076079:                 return r2;
 1076080:             }
END SOURCE EXCERPT

### Match 2 (source line 1076170)

SOURCE EXCERPT
 1076165:                 r2 = r10.bind(r9)(r0);
 1076166: case 269:
 1076167:                 r2 = r5.bind(r6)(r4, r2, r7);
 1076168:                 _fun18482_ip = 354; continue _fun18482;
 1076169: case 278:
 1076170:                 r5 = r6.zipFiles;
 1076171:                 r4 = r8.map;
 1076172:                 r3 = _closure0_slot3;
 1076173:                 r4 = r4.bind(r8)(r3);
 1076174:                 if(!(typeof r3 !== 'object')) { _fun18482_ip = 314; continue _fun18482 }
 1076175: case 306:
 1076176:                 r14 = 'Trying to call a non-function';
 1076177:                 r3 = throwTypeError(r15);
 1076178: case 314:
 1076179:                 r8 = r9.startsWith;
 1076180:                 r3 = 'file://';
 1076181:                 r8 = r8.bind(r9)(r3);
 1076182:                 r3 = r9;
 1076183:                 if(!r8) { _fun18482_ip = 347; continue _fun18482 }
 1076184: case 334:
 1076185:                 r8 = r9.slice;
 1076186:                 r0 = 7;
 1076187:                 r3 = r8.bind(r9)(r0);
 1076188: case 347:
 1076189:                 r2 = r5.bind(r6)(r4, r3, r7);
 1076190: case 354:
 1076191:                 return r2;
 1076192:             }
 1076193:         };
 1076194:         var _closure0_slot13 = r3;
 1076195:         r3 = function(a0, a1) { // Original name: unzipAssets, environment: r4
 1076196:             _fun18483: for(var _fun18483_ip = 0; ; ) switch(_fun18483_ip) {
 1076197: case 0:
 1076198:                 r2 = _closure0_slot1;
END SOURCE EXCERPT

## Anchor: .tmp

Occurrences: 5; source lines: 627489, 1059790, 1161790, 1461754, 1461873

### Match 1 (source line 627489)

SOURCE EXCERPT
  627484:                             r28 = 'sha256';
  627485:                             r27 = 7;
  627486:                             r26 = global;
  627487:                             r25 = 36;
  627488:                             r24 = 15;
  627489:                             r23 = '.tmp';
  627490:                             r22 = '/upload_';
  627491:                             r21 = 4;
  627492:                             r20 = 19;
  627493:                             r19 = 10;
  627494:                             r18 = 9;
  627495:                             r17 = 12;
  627496:                             r16 = 8;
  627497:                             r15 = 14;
  627498:                             r14 = 13;
  627499:                             r13 = 11;
  627500:                             r12 = 16;
  627501:                             r11 = 'api.uploadError';
  627502:                             r10 = 17;
  627503:                             r9 = 'backup';
  627504:                             r8 = 18;
  627505:                             if(!(r42 !== r7)) { _fun32647_ip = 3059; continue _fun32647 }
  627506: case 150: // try_start_0
  627507:                             r2 = r4;
  627508:                             _closure1_slot19 = r4;
  627509:                             r42 = _closure1_slot18;
  627510:                             SwitchImm(value_reg=42, jump_table_address=3111, default_jump_address=2956, unsigned_min_value=0, unsigned_max_value=18) // Switch table: [2760, 2403, 1915, 1856, 1814, 1670, 1509, 1387, 1270, 1188, 1129, 1070, 1011, 483, 424, 365, 310, 238, 179];
  627511: case 179:
  627512:                             if(!(r3 !== r5)) { _fun32647_ip = 229; continue _fun32647 }
  627513: case 183:
  627514:                             if(!(r3 !== r4)) { _fun32647_ip = 210; continue _fun32647 }
  627515: case 187:
  627516:                             r2 = r7;
  627517:                             _closure1_slot19 = r7;
END SOURCE EXCERPT

### Match 2 (source line 1059790)

SOURCE EXCERPT
 1059785:                                             r16 = global;
 1059786:                                             r15 = 'file://';
 1059787:                                             r14 = '.csv';
 1059788:                                             r13 = '/';
 1059789:                                             r12 = '';
 1059790:                                             r11 = '.tmp';
 1059791:                                             r10 = 5;
 1059792:                                             r9 = 4;
 1059793:                                             r8 = null;
 1059794:                                             if(!(r21 !== r7)) { _fun39519_ip = 856; continue _fun39519 }
 1059795: case 83: // try_start_0
 1059796:                                             r2 = r4;
 1059797:                                             _closure2_slot6 = r4;
 1059798:                                             r21 = _closure2_slot5;
 1059799:                                             if(!(r20 !== r21)) { _fun39519_ip = 683; continue _fun39519 }
 1059800: case 101:
 1059801:                                             if(!(r5 !== r21)) { _fun39519_ip = 394; continue _fun39519 }
 1059802: case 108:
 1059803:                                             if(!(r4 !== r21)) { _fun39519_ip = 325; continue _fun39519 }
 1059804: case 115:
 1059805:                                             if(!(r7 !== r21)) { _fun39519_ip = 289; continue _fun39519 }
 1059806: case 122:
 1059807:                                             if(!(r9 !== r21)) { _fun39519_ip = 243; continue _fun39519 }
 1059808: case 126:
 1059809:                                             if(!(r3 !== r5)) { _fun39519_ip = 234; continue _fun39519 }
 1059810: case 130:
 1059811:                                             if(!(r3 !== r4)) { _fun39519_ip = 211; continue _fun39519 }
 1059812: case 134:
 1059813:                                             _closure2_slot4 = r20;
 1059814:                                             r21 = _closure2_slot1;
 1059815:                                             r21 = _env_r21_slot2;
 1059816:                                             if(!(r21 != r8)) { _fun39519_ip = 192; continue _fun39519 }
 1059817: case 150:
 1059818:                                             r21 = _closure2_slot1;
END SOURCE EXCERPT

### Match 3 (source line 1161790)

SOURCE EXCERPT
 1161785:                             r30 = 4;
 1161786:                             r28 = undefined;
 1161787:                             r27 = '.zip';
 1161788:                             r26 = '/';
 1161789:                             r25 = '';
 1161790:                             r24 = '.tmp';
 1161791:                             r23 = 17;
 1161792:                             r22 = ':';
 1161793:                             r21 = 'Error packing/uploading backup for ';
 1161794:                             r20 = 14;
 1161795:                             r19 = 13;
 1161796:                             r18 = 5;
 1161797:                             r17 = 7;
 1161798:                             r16 = 6;
 1161799:                             r15 = 8;
 1161800:                             r14 = 9;
 1161801:                             r13 = -1;
 1161802:                             r12 = 10;
 1161803:                             r11 = 11;
 1161804:                             r10 = 12;
 1161805:                             r9 = 15;
 1161806:                             r8 = 16;
 1161807:                             if(!(r38 !== r7)) { _fun35196_ip = 2851; continue _fun35196 }
 1161808: case 145: // try_start_0
 1161809:                             r2 = r4;
 1161810:                             _closure1_slot19 = r4;
 1161811:                             r38 = _closure1_slot18;
 1161812:                             SwitchImm(value_reg=38, jump_table_address=2903, default_jump_address=2761, unsigned_min_value=0, unsigned_max_value=16) // Switch table: [2396, 2295, 2188, 2004, 1754, 1715, 1578, 942, 903, 864, 605, 566, 527, 291, 252, 213, 174];
 1161813: case 174:
 1161814:                             if(!(r3 !== r5)) { _fun35196_ip = 204; continue _fun35196 }
 1161815: case 178:
 1161816:                             if(!(r3 === r4)) { _fun35196_ip = 347; continue _fun35196 }
 1161817: case 185:
 1161818:                             r2 = r7;
END SOURCE EXCERPT

### Match 4 (source line 1461754)

SOURCE EXCERPT
 1461749:                                         r53 = _closure1_slot4;
 1461750:                                         r52 = r53.filter;
 1461751:                                         r51 = function(a0) {
 1461752:                                             r2 = a0;
 1461753:                                             r1 = r2.endsWith;
 1461754:                                             r0 = '.tmp';
 1461755:                                             r0 = r1.bind(r2)(r0);
 1461756:                                             return r0;
 1461757:                                         };
 1461758:                                         r52 = r52.bind(r53)(r51);
 1461759:                                         r51 = r52.map;
 1461760:                                         r48 = function(a0) { // Environment: r48
 1461761:                                             r1 = _closure0_slot6;
 1461762:                                             r1 = r1.default;
 1461763:                                             r3 = r1.fs;
 1461764:                                             r2 = r3.unlink;
 1461765:                                             r7 = _closure1_slot3;
 1461766:                                             r1 = global;
 1461767:                                             r1 = r1.HermesInternal;
 1461768:                                             r6 = r1.concat;
 1461769:                                             r5 = '/';
 1461770:                                             r4 = '';
 1461771:                                             r1 = a0;
 1461772:                                             r1 = r6.bind(r4)(r7, r5, r1);
 1461773:                                             r3 = r2.bind(r3)(r1);
 1461774:                                             r2 = r3.catch;
 1461775:                                             r0 = undefined;
 1461776:                                             r1 = function() {
 1461777:                                                 r0 = undefined;
 1461778:                                                 return r0;
 1461779:                                             };
 1461780:                                             r1 = r2.bind(r3)(r1);
 1461781:                                             return r1;
 1461782:                                         };
END SOURCE EXCERPT

### Match 5 (source line 1461873)

SOURCE EXCERPT
 1461868:                                         r51 = function(a0) {
 1461869:                                             _fun39591: for(var _fun39591_ip = 0; ; ) switch(_fun39591_ip) {
 1461870: case 0:
 1461871:                                                 r3 = a0;
 1461872:                                                 r1 = r3.endsWith;
 1461873:                                                 r0 = '.tmp';
 1461874:                                                 r0 = r1.bind(r3)(r0);
 1461875:                                                 if(r0) { _fun39591_ip = 36; continue _fun39591 }
 1461876: case 21:
 1461877:                                                 r2 = r3.endsWith;
 1461878:                                                 r1 = '.zip';
 1461879:                                                 r0 = r2.bind(r3)(r1);
 1461880: case 36:
 1461881:                                                 return r0;
 1461882:                                             }
 1461883:                                         };
 1461884:                                         r52 = r52.bind(r53)(r51);
 1461885:                                         r51 = r52.map;
 1461886:                                         r48 = function(a0) { // Environment: r48
 1461887:                                             r1 = _closure0_slot6;
 1461888:                                             r1 = r1.default;
 1461889:                                             r3 = r1.fs;
 1461890:                                             r2 = r3.unlink;
 1461891:                                             r7 = _closure1_slot1;
 1461892:                                             r1 = global;
 1461893:                                             r1 = r1.HermesInternal;
 1461894:                                             r6 = r1.concat;
 1461895:                                             r5 = '/';
 1461896:                                             r4 = '';
 1461897:                                             r1 = a0;
 1461898:                                             r1 = r6.bind(r4)(r7, r5, r1);
 1461899:                                             r3 = r2.bind(r3)(r1);
 1461900:                                             r2 = r3.catch;
 1461901:                                             r0 = undefined;
END SOURCE EXCERPT

## Anchor: availableDiskSpace

Occurrences: 7; source lines: 920989, 920990, 920993, 1060122, 1162897, 1439320, 1530878

### Match 1 (source line 920989)

SOURCE EXCERPT
  920984:                 r0 = r0.default;
  920985:                 r0 = r0.totalDiskSpace;
  920986:                 return r0;
  920987:             };
  920988:             Object.defineProperty(r1, r4, {get: r3, set: r0, enumerable: false});
  920989:             r4 = 'availableDiskSpace';
  920990:             r3 = function() { // Original name: get availableDiskSpace, environment: r2
  920991:                 r0 = _closure0_slot1;
  920992:                 r0 = r0.default;
  920993:                 r0 = r0.availableDiskSpace;
  920994:                 return r0;
  920995:             };
  920996:             Object.defineProperty(r1, r4, {get: r3, set: r0, enumerable: false});
  920997:             r4 = 'info';
  920998:             r3 = function() { // Original name: info, environment: r2
  920999:                 r6 = 0;
  921000:                 r5 = copyRestArgs(r7);
  921001:                 r1 = _closure0_slot1;
  921002:                 r3 = r1.default;
  921003:                 r2 = r3.info;
  921004:                 r4 = r5.join;
  921005:                 r1 = '/';
  921006:                 r1 = r4.bind(r5)(r1);
  921007:                 r1 = r2.bind(r3)(r1);
  921008:                 return r1;
  921009:             };
  921010:             r1[4] = r3;
  921011:             var _closure0_slot3 = r1;
  921012:             var _closure0_slot2 = r1;
  921013:             return r0;
  921014:         }
  921015:     };
  921016:     r3 = r8.bind(r2)(r3, r7, r6);
  921017:     r8 = r0.__d;
END SOURCE EXCERPT

### Match 2 (source line 920990)

SOURCE EXCERPT
  920985:                 r0 = r0.totalDiskSpace;
  920986:                 return r0;
  920987:             };
  920988:             Object.defineProperty(r1, r4, {get: r3, set: r0, enumerable: false});
  920989:             r4 = 'availableDiskSpace';
  920990:             r3 = function() { // Original name: get availableDiskSpace, environment: r2
  920991:                 r0 = _closure0_slot1;
  920992:                 r0 = r0.default;
  920993:                 r0 = r0.availableDiskSpace;
  920994:                 return r0;
  920995:             };
  920996:             Object.defineProperty(r1, r4, {get: r3, set: r0, enumerable: false});
  920997:             r4 = 'info';
  920998:             r3 = function() { // Original name: info, environment: r2
  920999:                 r6 = 0;
  921000:                 r5 = copyRestArgs(r7);
  921001:                 r1 = _closure0_slot1;
  921002:                 r3 = r1.default;
  921003:                 r2 = r3.info;
  921004:                 r4 = r5.join;
  921005:                 r1 = '/';
  921006:                 r1 = r4.bind(r5)(r1);
  921007:                 r1 = r2.bind(r3)(r1);
  921008:                 return r1;
  921009:             };
  921010:             r1[4] = r3;
  921011:             var _closure0_slot3 = r1;
  921012:             var _closure0_slot2 = r1;
  921013:             return r0;
  921014:         }
  921015:     };
  921016:     r3 = r8.bind(r2)(r3, r7, r6);
  921017:     r8 = r0.__d;
  921018:     r7 = 1971;
END SOURCE EXCERPT

### Match 3 (source line 920993)

SOURCE EXCERPT
  920988:             Object.defineProperty(r1, r4, {get: r3, set: r0, enumerable: false});
  920989:             r4 = 'availableDiskSpace';
  920990:             r3 = function() { // Original name: get availableDiskSpace, environment: r2
  920991:                 r0 = _closure0_slot1;
  920992:                 r0 = r0.default;
  920993:                 r0 = r0.availableDiskSpace;
  920994:                 return r0;
  920995:             };
  920996:             Object.defineProperty(r1, r4, {get: r3, set: r0, enumerable: false});
  920997:             r4 = 'info';
  920998:             r3 = function() { // Original name: info, environment: r2
  920999:                 r6 = 0;
  921000:                 r5 = copyRestArgs(r7);
  921001:                 r1 = _closure0_slot1;
  921002:                 r3 = r1.default;
  921003:                 r2 = r3.info;
  921004:                 r4 = r5.join;
  921005:                 r1 = '/';
  921006:                 r1 = r4.bind(r5)(r1);
  921007:                 r1 = r2.bind(r3)(r1);
  921008:                 return r1;
  921009:             };
  921010:             r1[4] = r3;
  921011:             var _closure0_slot3 = r1;
  921012:             var _closure0_slot2 = r1;
  921013:             return r0;
  921014:         }
  921015:     };
  921016:     r3 = r8.bind(r2)(r3, r7, r6);
  921017:     r8 = r0.__d;
  921018:     r7 = 1971;
  921019:     r6 = [1972, 1973, 1970, 1976];
  921020:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
  921021:         _fun1978: for(var _fun1978_ip = 0; ; ) switch(_fun1978_ip) {
END SOURCE EXCERPT

### Match 4 (source line 1060122)

SOURCE EXCERPT
 1060117:                                                             r7 = _closure2_slot0;
 1060118:                                                             r8 = _closure2_slot1;
 1060119:                                                             _env_r7_slot0 = r0;
 1060120:                                                             r8 = _closure0_slot27;
 1060121:                                                             r8 = r8.Paths;
 1060122:                                                             r8 = r8.availableDiskSpace;
 1060123:                                                             _env_r7_slot1 = r8;
 1060124:                                                             r8 = _env_r7_slot1;
 1060125:                                                             r10 = _env_r7_slot0;
 1060126:                                                             r7 = 1.5;
 1060127:                                                             r7 = r10 * r7;
 1060128:                                                             if(!(!(r8 < r7))) { _fun39938_ip = 627; continue _fun39938 }
 1060129: case 569:
 1060130:                                                             r7 = _closure2_slot1;
 1060131:                                                             r8 = _closure0_slot15;
 1060132:                                                             r11 = r8.zip;
 1060133:                                                             r10 = _env_r7_slot3;
 1060134:                                                             r8 = _env_r7_slot4;
 1060135:                                                             r7 = undefined;
 1060136:                                                             r8 = r11.bind(r7)(r10, r8, r4);
 1060137:                                                             _closure2_slot2 = r6;
 1060138:                                                             r2 = r5;
 1060139:                                                             _closure2_slot3 = r5;
 1060140: case 615: // try_end7
 1060141:                                                             r7 = {'value': null, 'done': false};
 1060142:                                                             r7[0] = r8;
 1060143:                                                             return r7;
 1060144: case 627: // try_start_8
 1060145:                                                             r7 = _closure2_slot1;
 1060146:                                                             r8 = _closure0_slot10;
 1060147:                                                             r11 = r8.Alert;
 1060148:                                                             r10 = r11.alert;
 1060149:                                                             r7 = _closure0_slot28;
 1060150:                                                             r13 = r7.i18n;
END SOURCE EXCERPT

### Match 5 (source line 1162897)

SOURCE EXCERPT
 1162892:                             _closure1_slot6 = r41;
 1162893:                             r42 = r41 + r24;
 1162894:                             _closure1_slot7 = r42;
 1162895:                             r42 = _closure0_slot4;
 1162896:                             r42 = r42.Paths;
 1162897:                             r42 = r42.availableDiskSpace;
 1162898:                             r43 = r38 * r35;
 1162899:                             if(!(!(r42 < r43))) { _fun35196_ip = 2680; continue _fun35196 }
 1162900: case 2623:
 1162901:                             _closure1_slot8 = r32;
 1162902:                             _closure1_slot9 = r31;
 1162903:                             _closure1_slot16 = r4;
 1162904:                             r39 = r39.default;
 1162905:                             r40 = r39.fs;
 1162906:                             r39 = r40.exists;
 1162907:                             r40 = r39.bind(r40)(r41);
 1162908:                             _closure1_slot18 = r30;
 1162909:                             r2 = r5;
 1162910:                             _closure1_slot19 = r5;
 1162911: case 2668: // try_end30
 1162912:                             r39 = {'value': null, 'done': false};
 1162913:                             r39[0] = r40;
 1162914:                             return r39;
 1162915: case 2680: // try_start_31
 1162916:                             r40 = r36.console;
 1162917:                             r39 = r40.warn;
 1162918:                             r41 = r38 * r35;
 1162919:                             r38 = r36.HermesInternal;
 1162920:                             r38 = r38.concat;
 1162921:                             r38 = r38.bind(r33)(r42, r34, r41);
 1162922:                             r38 = r39.bind(r40)(r38);
 1162923:                             r2 = r7;
 1162924:                             _closure1_slot19 = r7;
 1162925: case 2725: // try_end31
END SOURCE EXCERPT

## Anchor: StudyMetadata

Occurrences: 14; source lines: 1060944, 1061692, 1061702, 1061979, 1375465, 1376993, 1377175, 1378810, 1378873, 1378953, 1382806, 1382827, 1439170, 1520400

### Match 1 (source line 1060944)

SOURCE EXCERPT
 1060939:                             r9 = _env_r7_slot0;
 1060940:                             r22 = r9.path;
 1060941:                             r9 = global;
 1060942:                             r9 = r9.HermesInternal;
 1060943:                             r12 = r9.concat;
 1060944:                             r21 = '/StudyMetadata.json';
 1060945:                             r23 = '/';
 1060946:                             r25 = '';
 1060947:                             r9 = r26[r12](r25, r24, r23, r22, r21);
 1060948:                             _env_r7_slot9 = r9;
 1060949:                             r8 = _env_r8_slot12;
 1060950:                             r8 = r8.default;
 1060951:                             r9 = r8.fs;
 1060952:                             r8 = r9.exists;
 1060953:                             r7 = _env_r7_slot9;
 1060954:                             r7 = r8.bind(r9)(r7);
 1060955:                             _closure1_slot9 = r4;
 1060956:                             r2 = r5;
 1060957:                             _closure1_slot10 = r5;
 1060958: case 830: // try_end6
 1060959:                             r5 = {'value': null, 'done': false};
 1060960:                             r5[0] = r7;
 1060961:                             return r5;
 1060962: case 842: // try_start_7
 1060963:                             r5 = _closure1_slot7;
 1060964:                             r8 = _env_r5_slot2;
 1060965:                             r7 = false;
 1060966:                             r5 = undefined;
 1060967:                             r5 = r8.bind(r5)(r7);
 1060968:                             r2 = r6;
 1060969:                             _closure1_slot10 = r6;
 1060970: case 866: // try_end7
 1060971:                             r5 = {'value': undefined, 'done': true};
 1060972:                             return r5;
END SOURCE EXCERPT

### Match 2 (source line 1061692)

SOURCE EXCERPT
 1061687:                             r23 = global;
 1061688:                             r22 = 'failed sqlite';
 1061689:                             r21 = 'detailsScreen.alerts.failedToExport.title';
 1061690:                             r20 = 'detailsScreen.alerts.failedToExport.message';
 1061691:                             r19 = 5;
 1061692:                             r18 = 'CREATE TABLE IF NOT EXISTS StudyMetadata (title TEXT, description TEXT, asked TEXT, optional BOOLEAN, value TEXT);';
 1061693:                             r17 = '/';
 1061694:                             r16 = 'utf8';
 1061695:                             r15 = 6;
 1061696:                             r14 = 7;
 1061697:                             r13 = ', ';
 1061698:                             r12 = ';';
 1061699:                             r11 = 'INSERT INTO Tags VALUES ';
 1061700:                             r10 = 'CREATE TABLE IF NOT EXISTS Tags (tag TEXT);';
 1061701:                             r9 = null;
 1061702:                             r8 = 'INSERT INTO StudyMetadata VALUES ';
 1061703:                             if(!(r29 !== r7)) { _fun34872_ip = 1657; continue _fun34872 }
 1061704: case 113: // try_start_0
 1061705:                             r2 = r4;
 1061706:                             _closure1_slot9 = r4;
 1061707:                             r29 = _closure1_slot8;
 1061708:                             if(!(r28 !== r29)) { _fun34872_ip = 1348; continue _fun34872 }
 1061709: case 131:
 1061710:                             if(!(r5 !== r29)) { _fun34872_ip = 1317; continue _fun34872 }
 1061711: case 138:
 1061712:                             if(!(r4 !== r29)) { _fun34872_ip = 1158; continue _fun34872 }
 1061713: case 145:
 1061714:                             if(!(r7 !== r29)) { _fun34872_ip = 1063; continue _fun34872 }
 1061715: case 152:
 1061716:                             if(!(r24 !== r29)) { _fun34872_ip = 568; continue _fun34872 }
 1061717: case 159:
 1061718:                             if(!(r19 !== r29)) { _fun34872_ip = 470; continue _fun34872 }
 1061719: case 166:
 1061720:                             if(!(r15 !== r29)) { _fun34872_ip = 277; continue _fun34872 }
END SOURCE EXCERPT

### Match 3 (source line 1061702)

SOURCE EXCERPT
 1061697:                             r13 = ', ';
 1061698:                             r12 = ';';
 1061699:                             r11 = 'INSERT INTO Tags VALUES ';
 1061700:                             r10 = 'CREATE TABLE IF NOT EXISTS Tags (tag TEXT);';
 1061701:                             r9 = null;
 1061702:                             r8 = 'INSERT INTO StudyMetadata VALUES ';
 1061703:                             if(!(r29 !== r7)) { _fun34872_ip = 1657; continue _fun34872 }
 1061704: case 113: // try_start_0
 1061705:                             r2 = r4;
 1061706:                             _closure1_slot9 = r4;
 1061707:                             r29 = _closure1_slot8;
 1061708:                             if(!(r28 !== r29)) { _fun34872_ip = 1348; continue _fun34872 }
 1061709: case 131:
 1061710:                             if(!(r5 !== r29)) { _fun34872_ip = 1317; continue _fun34872 }
 1061711: case 138:
 1061712:                             if(!(r4 !== r29)) { _fun34872_ip = 1158; continue _fun34872 }
 1061713: case 145:
 1061714:                             if(!(r7 !== r29)) { _fun34872_ip = 1063; continue _fun34872 }
 1061715: case 152:
 1061716:                             if(!(r24 !== r29)) { _fun34872_ip = 568; continue _fun34872 }
 1061717: case 159:
 1061718:                             if(!(r19 !== r29)) { _fun34872_ip = 470; continue _fun34872 }
 1061719: case 166:
 1061720:                             if(!(r15 !== r29)) { _fun34872_ip = 277; continue _fun34872 }
 1061721: case 170:
 1061722:                             if(!(r3 !== r5)) { _fun34872_ip = 268; continue _fun34872 }
 1061723: case 174:
 1061724:                             if(!(r3 !== r4)) { _fun34872_ip = 227; continue _fun34872 }
 1061725: case 178:
 1061726:                             _closure1_slot7 = r28;
 1061727:                             r29 = _closure1_slot4;
 1061728:                             r30 = _env_r29_slot4;
 1061729:                             r29 = r30.close;
 1061730:                             r29 = r29.bind(r30)();
END SOURCE EXCERPT

### Match 4 (source line 1061979)

SOURCE EXCERPT
 1061974:                             r30 = r31.bind(r32)(r30);
 1061975:                             _env_r29_slot6 = r30;
 1061976:                             r32 = _env_r29_slot5;
 1061977:                             r31 = r32.find;
 1061978:                             r30 = function(a0) {
 1061979:                                 r2 = 'StudyMetadata.json';
 1061980:                                 r1 = a0;
 1061981:                                 r0 = r1 === r2;
 1061982:                                 return r0;
 1061983:                             };
 1061984:                             r30 = r31.bind(r32)(r30);
 1061985:                             _env_r29_slot7 = r30;
 1061986:                             r30 = async function() { // Original name: _loop, environment: r29
 1061987:                                 r0 = undefined;
 1061988:                                 r2 = undefined;
 1061989:                                 r2 = arguments;
 1061990:                                 r4 = r2;
 1061991:                                 r3 = makeAsyncIterator;
 1061992:                                 r2 = function* () { // Original name: ?anon_2__loop, environment: r2
 1061993:                                     r0 = 0;
 1061994:                                     var _closure0_slot1 = r0;
 1061995:                                     var _closure0_slot2 = r0;
 1061996:                                     r1 = function* () { // Original name: ?anon_2__loop, environment: r1
 1061997:                                         _fun39521: for(var _fun39521_ip = 0; ; ) switch(_fun39521_ip) {
 1061998: case 0:
 1061999:                                             r0 = _closure0_slot2;
 1062000:                                             r2 = r0;
 1062001:                                             r4 = 2;
 1062002:                                             if(!(r0 !== r4)) { _fun39521_ip = 375; continue _fun39521 }
 1062003: case 20:
 1062004:                                             r0 = arguments[1];
 1062005:                                             r3 = arguments[0];
 1062006:                                             r5 = r2;
 1062007:                                             r6 = 3;
END SOURCE EXCERPT

### Match 5 (source line 1375465)

SOURCE EXCERPT
 1375460:                 r1[1] = r4;
 1375461:                 r1 = r3.bind(r0)(r2, r1);
 1375462:                 return r1;
 1375463:             };
 1375464:             var _closure0_slot53 = r3;
 1375465:             r11 = function(a0) { // Original name: StudyMetadataView, environment: r4
 1375466:                 _fun20987: for(var _fun20987_ip = 0; ; ) switch(_fun20987_ip) {
 1375467: case 0:
 1375468:                     r5 = a0;
 1375469:                     r20 = r5.text;
 1375470:                     r4 = r5.navigation;
 1375471:                     var _closure1_slot0 = r4;
 1375472:                     r6 = r5.action;
 1375473:                     var _closure1_slot1 = r6;
 1375474:                     r6 = r5.isEditable;
 1375475:                     var _closure1_slot2 = r6;
 1375476:                     r6 = r5.askedType;
 1375477:                     var _closure1_slot3 = r6;
 1375478:                     r17 = r5.initialMetadata;
 1375479:                     r10 = r5.showContinueButton;
 1375480:                     r2 = undefined;
 1375481:                     if(!(r10 === r2)) { _fun20987_ip = 70; continue _fun20987 }
 1375482: case 68:
 1375483:                     r10 = true;
 1375484: case 70:
 1375485:                     r9 = r5.showReadOnlyStudyQuestionnaire;
 1375486:                     if(!(r9 === r2)) { _fun20987_ip = 82; continue _fun20987 }
 1375487: case 80:
 1375488:                     r9 = true;
 1375489: case 82:
 1375490:                     var _closure1_slot4 = r2;
 1375491:                     var _closure1_slot5 = r2;
 1375492:                     var _closure1_slot6 = r2;
 1375493:                     var _closure1_slot7 = r2;
END SOURCE EXCERPT

## Anchor: mmap_size

Occurrences: 1; source lines: 1061685

### Match 1 (source line 1061685)

SOURCE EXCERPT
 1061680:                             r29 = r2;
 1061681:                             r7 = 3;
 1061682:                             r5 = 1;
 1061683:                             r28 = 0;
 1061684:                             r26 = undefined;
 1061685:                             r25 = 'PRAGMA mmap_size=268435456;';
 1061686:                             r24 = 4;
 1061687:                             r23 = global;
 1061688:                             r22 = 'failed sqlite';
 1061689:                             r21 = 'detailsScreen.alerts.failedToExport.title';
 1061690:                             r20 = 'detailsScreen.alerts.failedToExport.message';
 1061691:                             r19 = 5;
 1061692:                             r18 = 'CREATE TABLE IF NOT EXISTS StudyMetadata (title TEXT, description TEXT, asked TEXT, optional BOOLEAN, value TEXT);';
 1061693:                             r17 = '/';
 1061694:                             r16 = 'utf8';
 1061695:                             r15 = 6;
 1061696:                             r14 = 7;
 1061697:                             r13 = ', ';
 1061698:                             r12 = ';';
 1061699:                             r11 = 'INSERT INTO Tags VALUES ';
 1061700:                             r10 = 'CREATE TABLE IF NOT EXISTS Tags (tag TEXT);';
 1061701:                             r9 = null;
 1061702:                             r8 = 'INSERT INTO StudyMetadata VALUES ';
 1061703:                             if(!(r29 !== r7)) { _fun34872_ip = 1657; continue _fun34872 }
 1061704: case 113: // try_start_0
 1061705:                             r2 = r4;
 1061706:                             _closure1_slot9 = r4;
 1061707:                             r29 = _closure1_slot8;
 1061708:                             if(!(r28 !== r29)) { _fun34872_ip = 1348; continue _fun34872 }
 1061709: case 131:
 1061710:                             if(!(r5 !== r29)) { _fun34872_ip = 1317; continue _fun34872 }
 1061711: case 138:
 1061712:                             if(!(r4 !== r29)) { _fun34872_ip = 1158; continue _fun34872 }
 1061713: case 145:
END SOURCE EXCERPT

## Anchor: bookType

Occurrences: 38; source lines: 1063057, 1090861, 1090903, 1090971, 1095282, 1103841, 1103851, 1106043, 1106662, 1106718, 1111151, 1111337, 1111752, 1111765, 1112078, 1112711, 1114861, 1114862, 1130925, 1133527, 1134821, 1142137, 1144565, 1144798, 1144818, 1144821, 1144825, 1144827, 1144848, 1144868, 1144871, 1144875, 1144877, 1144899, 1144919, 1144922, 1144926, 1144928

### Match 1 (source line 1063057)

SOURCE EXCERPT
 1063052:                             r9 = _env_r7_slot1;
 1063053:                             r8 = _env_r8_slot23;
 1063054:                             r13 = r8.default;
 1063055:                             r12 = r13.write;
 1063056:                             r8 = _env_r7_slot3;
 1063057:                             r7 = {'type': 'base64', 'bookType': 'xlsx'};
 1063058:                             r8 = r12.bind(r13)(r8, r7);
 1063059:                             r7 = 'base64';
 1063060:                             r8 = r10.bind(r11)(r9, r8, r7);
 1063061:                             _closure1_slot4 = r6;
 1063062:                             r2 = r5;
 1063063:                             _closure1_slot5 = r5;
 1063064: case 423: // try_end3
 1063065:                             r7 = {'value': null, 'done': false};
 1063066:                             r7[0] = r8;
 1063067:                             return r7;
 1063068: case 435: // try_start_4
 1063069:                             r7 = _closure1_slot2;
 1063070:                             r8 = _env_r7_slot4;
 1063071:                             r7 = undefined;
 1063072:                             r7 = r8.bind(r7)();
 1063073:                             _closure1_slot4 = r4;
 1063074:                             r2 = r5;
 1063075:                             _closure1_slot5 = r5;
 1063076: case 460: // try_end4
 1063077:                             r5 = {'value': null, 'done': false};
 1063078:                             r5[0] = r7;
 1063079:                             return r5;
 1063080: case 472: // try_start_5
 1063081:                             r2 = r6;
 1063082:                             _closure1_slot5 = r6;
 1063083: case 479: // try_end5
 1063084:                             r5 = {'value': null, 'done': true};
 1063085:                             r5[0] = r0;
END SOURCE EXCERPT

### Match 2 (source line 1090861)

SOURCE EXCERPT
 1090856:                             r16 = _closure2_slot4;
 1090857:                             r16 = r17 + r16;
 1090858:                             r13[0] = r16;
 1090859:                             r15 = _closure1_slot175;
 1090860:                             r16 = r15.workbooks;
 1090861:                             r10 = r10.bookType;
 1090862:                             r10 = r16[r10];
 1090863:                             if(r10) { _fun28415_ip = 712; continue _fun28415 }
 1090864: case 700:
 1090865:                             r15 = r15.workbooks;
 1090866:                             r10 = r15.xlsx;
 1090867: case 712:
 1090868:                             r13[1] = r10;
 1090869:                             r10 = 'Override';
 1090870:                             r4 = undefined;
 1090871:                             r10 = r14.bind(r4)(r10, r5, r13);
 1090872:                             r12[r11] = r10;
 1090873: case 733:
 1090874:                             r11 = 'sheets';
 1090875:                             var _closure3_slot0 = r11;
 1090876:                             r12 = r9.sheets;
 1090877:                             if(r12) { _fun28415_ip = 761; continue _fun28415 }
 1090878: case 757:
 1090879:                             r12 = new Array(0);
 1090880: case 761:
 1090881:                             r11 = r12.forEach;
 1090882:                             r10 = function(a0) { // Environment: r10
 1090883:                                 _fun37727: for(var _fun37727_ip = 0; ; ) switch(_fun37727_ip) {
 1090884: case 0:
 1090885:                                     r10 = a0;
 1090886:                                     r4 = _closure2_slot3;
 1090887:                                     r3 = r4.length;
 1090888:                                     r6 = _closure1_slot120;
 1090889:                                     r5 = r10[r0];
END SOURCE EXCERPT

### Match 3 (source line 1090903)

SOURCE EXCERPT
 1090898:                                     r5[0] = r9;
 1090899:                                     r8 = _closure1_slot175;
 1090900:                                     r7 = _closure3_slot0;
 1090901:                                     r9 = r8[r7];
 1090902:                                     r2 = _closure2_slot1;
 1090903:                                     r2 = r2.bookType;
 1090904:                                     r2 = r9[r2];
 1090905:                                     if(r2) { _fun37727_ip = 97; continue _fun37727 }
 1090906: case 87:
 1090907:                                     r7 = r8[r7];
 1090908:                                     r2 = r7.xlsx;
 1090909: case 97:
 1090910:                                     r5[1] = r2;
 1090911:                                     r1 = null;
 1090912:                                     r2 = 'Override';
 1090913:                                     r0 = undefined;
 1090914:                                     r2 = r6.bind(r0)(r2, r1, r5);
 1090915:                                     r4[r3] = r2;
 1090916:                                     return r0;
 1090917:                                 }
 1090918:                             };
 1090919:                             r10 = r11.bind(r12)(r10);
 1090920:                             r11 = 'charts';
 1090921:                             var _closure3_slot0 = r11;
 1090922:                             r12 = r9.charts;
 1090923:                             if(r12) { _fun28415_ip = 804; continue _fun28415 }
 1090924: case 800:
 1090925:                             r12 = new Array(0);
 1090926: case 804:
 1090927:                             r11 = r12.forEach;
 1090928:                             r10 = /* fn#37727 already emitted */;
 1090929:                             r10 = r11.bind(r12)(r10);
 1090930:                             r11 = 'themes';
 1090931:                             var _closure3_slot0 = r11;
END SOURCE EXCERPT

### Match 4 (source line 1090971)

SOURCE EXCERPT
 1090966:                                     r10 = r11 + r10;
 1090967:                                     r6[0] = r10;
 1090968:                                     r8 = _closure1_slot175;
 1090969:                                     r10 = r8[r9];
 1090970:                                     r3 = _closure2_slot1;
 1090971:                                     r3 = r3.bookType;
 1090972:                                     r3 = r10[r3];
 1090973:                                     if(r3) { _fun34968_ip = 142; continue _fun34968 }
 1090974: case 132:
 1090975:                                     r8 = r8[r9];
 1090976:                                     r3 = r8.xlsx;
 1090977: case 142:
 1090978:                                     r6[1] = r3;
 1090979:                                     r2 = null;
 1090980:                                     r3 = 'Override';
 1090981:                                     r1 = undefined;
 1090982:                                     r3 = r7.bind(r1)(r3, r2, r6);
 1090983:                                     r5[r4] = r3;
 1090984: case 165:
 1090985:                                     r1 = undefined;
 1090986:                                     return r1;
 1090987:                                 }
 1090988:                             };
 1090989:                             r12 = function(a0) { // Original name: o, environment: r7
 1090990:                                 _fun34969: for(var _fun34969_ip = 0; ; ) switch(_fun34969_ip) {
 1090991: case 0:
 1090992:                                     r3 = a0;
 1090993:                                     var _closure3_slot0 = r3;
 1090994:                                     r2 = _closure2_slot0;
 1090995:                                     r3 = r2[r3];
 1090996:                                     if(r3) { _fun34969_ip = 28; continue _fun34969 }
 1090997: case 24:
 1090998:                                     r3 = new Array(0);
 1090999: case 28:
END SOURCE EXCERPT

### Match 5 (source line 1095282)

SOURCE EXCERPT
 1095277: case 0:
 1095278:                             r0 = undefined;
 1095279:                             r3 = undefined;
 1095280:                             r6 = {};
 1095281:                             r2 = a3;
 1095282:                             r5 = r2.bookType;
 1095283:                             r4 = 'xlsx';
 1095284:                             r2 = false;
 1095285:                             if(!(r5 !== r4)) { _fun28441_ip = 125; continue _fun28441 }
 1095286: case 28:
 1095287:                             r4 = a1;
 1095288:                             r5 = r4.vbaraw;
 1095289:                             r2 = false;
 1095290:                             if(!r5) { _fun28441_ip = 125; continue _fun28441 }
 1095291: case 42:
 1095292:                             r5 = a2;
 1095293:                             r7 = r4.SheetNames;
 1095294:                             r3 = r7[r5];
 1095295: case 55: // try_start_0
 1095296:                             r7 = r4.Workbook;
 1095297:                             if(!r7) { _fun28441_ip = 95; continue _fun28441 }
 1095298: case 64:
 1095299:                             r4 = r4.Workbook;
 1095300:                             r4 = r4.Sheets;
 1095301:                             r4 = r4[r5];
 1095302:                             r4 = r4.CodeName;
 1095303:                             if(r4) { _fun28441_ip = 92; continue _fun28441 }
 1095304: case 89:
 1095305:                             r4 = r3;
 1095306: case 92:
 1095307:                             r3 = r4;
 1095308: case 95:
 1095309:                             _fun28441_ip = 99; continue _fun28441;
 1095310: case 97: // try_end0 // catch_target0
END SOURCE EXCERPT

## Anchor: book_append_sheet

Occurrences: 2; source lines: 1062894, 1144588

### Match 1 (source line 1062894)

SOURCE EXCERPT
 1062889:                                             r9 = _env_r5_slot1;
 1062890:                                             r9 = r10.bind(r11)(r9);
 1062891:                                             _env_r5_slot2 = r9;
 1062892:                                             r8 = r8.default;
 1062893:                                             r10 = r8.utils;
 1062894:                                             r9 = r10.book_append_sheet;
 1062895:                                             r8 = _env_r7_slot3;
 1062896:                                             r7 = _env_r5_slot2;
 1062897:                                             r5 = _env_r5_slot0;
 1062898:                                             r5 = r9.bind(r10)(r8, r7, r5);
 1062899:                                             r2 = r6;
 1062900:                                             _closure0_slot3 = r6;
 1062901: case 162: // try_end0
 1062902:                                             r5 = {'value': undefined, 'done': true};
 1062903:                                             return r5;
 1062904: case 174: // try_start_1
 1062905:                                             r2 = r6;
 1062906:                                             _closure0_slot3 = r6;
 1062907: case 181: // try_end1
 1062908:                                             r5 = {'value': null, 'done': true};
 1062909:                                             r5[0] = r0;
 1062910:                                             return r5;
 1062911: case 193: // try_start_2
 1062912:                                             r2 = r6;
 1062913:                                             _closure0_slot3 = r6;
 1062914:                                             throw r0;
 1062915: case 202:
 1062916:                                             r5 = 1;
 1062917:                                             if(!(r3 !== r5)) { _fun39522_ip = 378; continue _fun39522 }
 1062918: case 212:
 1062919:                                             if(!(r3 !== r4)) { _fun39522_ip = 359; continue _fun39522 }
 1062920: case 219:
 1062921:                                             var _closure0_slot1 = r8;
 1062922:                                             var _closure0_slot0 = r7;
END SOURCE EXCERPT

### Match 2 (source line 1144588)

SOURCE EXCERPT
 1144583:                     };
 1144584:                     r10 = r10.bind(r0)();
 1144585:                     var _closure1_slot278 = r10;
 1144586:                     r10 = /"/g;
 1144587:                     var _closure1_slot296 = r10;
 1144588:                     r10 = {'encode_col': null, 'encode_row': null, 'encode_cell': null, 'encode_range': null, 'decode_col': null, 'decode_row': null, 'split_cell': null, 'decode_cell': null, 'decode_range': null, 'format_cell': null, 'sheet_new': null, 'sheet_add_aoa': null, 'sheet_add_json': null, 'sheet_add_dom': null, 'aoa_to_sheet': null, 'json_to_sheet': null, 'table_to_sheet': null, 'table_to_book': null, 'sheet_to_csv': null, 'sheet_to_txt': null, 'sheet_to_json': null, 'sheet_to_html': null, 'sheet_to_formulae': null, 'sheet_to_row_object_array': null, 'sheet_get_cell': null, 'book_new': null, 'book_append_sheet': null, 'book_set_sheet_visibility': null, 'cell_set_number_format': null, 'cell_set_hyperlink': null, 'cell_set_internal_link': null, 'cell_add_comment': null, 'sheet_set_array_formula': null, 'consts': null};
 1144589:                     r10[0] = r42;
 1144590:                     r10[1] = r41;
 1144591:                     r10[2] = r40;
 1144592:                     r10[3] = r39;
 1144593:                     r10[4] = r38;
 1144594:                     r10[5] = r37;
 1144595:                     r10[6] = r36;
 1144596:                     r10[7] = r35;
 1144597:                     r10[8] = r34;
 1144598:                     r10[9] = r33;
 1144599:                     r10[10] = r32;
 1144600:                     r10[11] = r31;
 1144601:                     r10[12] = r30;
 1144602:                     r10[13] = r29;
 1144603:                     r10[14] = r28;
 1144604:                     r10[15] = r27;
 1144605:                     r10[16] = r26;
 1144606:                     r10[17] = r25;
 1144607:                     r10[18] = r24;
 1144608:                     r10[19] = r23;
 1144609:                     r10[20] = r20;
 1144610:                     r10[21] = r22;
 1144611:                     r10[22] = r21;
 1144612:                     r10[23] = r20;
 1144613:                     r10[24] = r19;
 1144614:                     r10[25] = r18;
 1144615:                     r10[26] = r17;
 1144616:                     r10[27] = r14;
END SOURCE EXCERPT

## Anchor: zipArchiveProgressEvent

Occurrences: 1; source lines: 1076325

### Match 1 (source line 1076325)

SOURCE EXCERPT
 1076320:                 _closure0_slot2 = r1;
 1076321: case 121:
 1076322:                 r3 = a0;
 1076323:                 r2 = _closure0_slot2;
 1076324:                 r1 = r2.addListener;
 1076325:                 r0 = 'zipArchiveProgressEvent';
 1076326:                 r0 = r1.bind(r2)(r0, r3);
 1076327:                 return r0;
 1076328:             }
 1076329:         };
 1076330:         var _closure0_slot15 = r3;
 1076331:         r3 = function(a0) { // Original name: getUncompressedSize, environment: r4
 1076332:             _fun18485: for(var _fun18485_ip = 0; ; ) switch(_fun18485_ip) {
 1076333: case 0:
 1076334:                 r5 = arguments[1];
 1076335:                 r1 = undefined;
 1076336:                 if(!(r5 === r1)) { _fun18485_ip = 13; continue _fun18485 }
 1076337: case 9:
 1076338:                 r5 = 'UTF-8';
 1076339: case 13:
 1076340:                 r3 = _closure0_slot1;
 1076341:                 if(r3) { _fun18485_ip = 134; continue _fun18485 }
 1076342: case 23:
 1076343:                 r3 = _closure0_slot0;
 1076344:                 r7 = r3.TurboModuleRegistry;
 1076345:                 r6 = r7.get;
 1076346:                 r4 = 'RNZipArchive';
 1076347:                 r4 = r6.bind(r7)(r4);
 1076348:                 _closure0_slot1 = r4;
 1076349:                 if(r4) { _fun18485_ip = 73; continue _fun18485 }
 1076350: case 54:
 1076351:                 r6 = r3.NativeModules;
 1076352:                 r6 = r6.RNZipArchive;
 1076353:                 _closure0_slot1 = r6;
END SOURCE EXCERPT

## Anchor: DEFAULT_COMPRESSION

Occurrences: 4; source lines: 1075572, 1417875, 1417997, 1424969

### Match 1 (source line 1075572)

SOURCE EXCERPT
 1075567:         r5 = function() { // Original name: get, environment: r4
 1075568:             r0 = _closure0_slot5;
 1075569:             return r0;
 1075570:         };
 1075571:         r6[1] = r5;
 1075572:         r5 = 'DEFAULT_COMPRESSION';
 1075573:         r5 = r7.bind(r9)(r8, r5, r6);
 1075574:         r9 = r3.Object;
 1075575:         r7 = r9.defineProperty;
 1075576:         r6 = {'enumerable': true, 'get': null};
 1075577:         r5 = function() { // Original name: get, environment: r4
 1075578:             r0 = _closure0_slot6;
 1075579:             return r0;
 1075580:         };
 1075581:         r6[1] = r5;
 1075582:         r5 = 'NO_COMPRESSION';
 1075583:         r5 = r7.bind(r9)(r8, r5, r6);
 1075584:         r9 = r3.Object;
 1075585:         r7 = r9.defineProperty;
 1075586:         r6 = {'enumerable': true, 'get': null};
 1075587:         r5 = function() { // Original name: get, environment: r4
 1075588:             r0 = _closure0_slot7;
 1075589:             return r0;
 1075590:         };
 1075591:         r6[1] = r5;
 1075592:         r5 = 'BEST_SPEED';
 1075593:         r5 = r7.bind(r9)(r8, r5, r6);
 1075594:         r9 = r3.Object;
 1075595:         r7 = r9.defineProperty;
 1075596:         r6 = {'enumerable': true, 'get': null};
 1075597:         r5 = function() { // Original name: get, environment: r4
 1075598:             r0 = _closure0_slot8;
 1075599:             return r0;
 1075600:         };
END SOURCE EXCERPT

### Match 2 (source line 1417875)

SOURCE EXCERPT
 1417870:             r3 = function(a0, a1, a2, a3) { // Original name: crc32, environment: r2
 1417871:             };
 1417872:             var _closure0_slot55 = r3;
 1417873:             r3 = {2: 'need dictionary', 1: 'stream end', 0: '', '-1': 'file error', '-2': 'stream error', '-3': 'data error', '-4': 'insufficient memory', '-5': 'buffer error', '-6': 'incompatible version'};
 1417874:             var _closure0_slot56 = r3;
 1417875:             r3 = {'Z_NO_FLUSH': 0, 'Z_PARTIAL_FLUSH': 1, 'Z_SYNC_FLUSH': 2, 'Z_FULL_FLUSH': 3, 'Z_FINISH': 4, 'Z_BLOCK': 5, 'Z_TREES': 6, 'Z_OK': 0, 'Z_STREAM_END': 1, 'Z_NEED_DICT': 2, 'Z_ERRNO': 4294967295, 'Z_STREAM_ERROR': 4294967294, 'Z_DATA_ERROR': 4294967293, 'Z_MEM_ERROR': 4294967292, 'Z_BUF_ERROR': 4294967291, 'Z_NO_COMPRESSION': 0, 'Z_BEST_SPEED': 1, 'Z_BEST_COMPRESSION': 9, 'Z_DEFAULT_COMPRESSION': 4294967295, 'Z_FILTERED': 1, 'Z_HUFFMAN_ONLY': 2, 'Z_RLE': 3, 'Z_FIXED': 4, 'Z_DEFAULT_STRATEGY': 0, 'Z_BINARY': 0, 'Z_TEXT': 1, 'Z_UNKNOWN': 2, 'Z_DEFLATED': 8};
 1417876:             r7 = function(a0) { // Original name: _tr_init$1, environment: r2
 1417877:             };
 1417878:             var _closure0_slot57 = r7;
 1417879:             var _closure0_slot58 = r5;
 1417880:             r5 = function(a0, a1, a2, a3) { // Original name: _tr_flush_block$1, environment: r2
 1417881:             };
 1417882:             var _closure0_slot59 = r5;
 1417883:             r5 = function(a0, a1, a2) { // Original name: _tr_tally$1, environment: r2
 1417884:                 _fun21499: for(var _fun21499_ip = 0; ; ) switch(_fun21499_ip) {
 1417885: case 0:
 1417886:                     r4 = a0;
 1417887:                     r6 = a1;
 1417888:                     r5 = a2;
 1417889:                     r8 = r4.pending_buf;
 1417890:                     r9 = r4.sym_buf;
 1417891:                     r7 = r4.sym_next;
 1417892:                     r7 = parseFloat(r7);
 1417893:                     r10 = r7 + 1;
 1417894:                     r4['sym_next'] = r10;
 1417895:                     r7 = r9 + r7;
 1417896:                     r8[r7] = r6;
 1417897:                     r8 = r4.pending_buf;
 1417898:                     r9 = r4.sym_buf;
 1417899:                     r7 = r4.sym_next;
 1417900:                     r7 = parseFloat(r7);
 1417901:                     r10 = r7 + 1;
 1417902:                     r4['sym_next'] = r10;
 1417903:                     r7 = r9 + r7;
END SOURCE EXCERPT

### Match 3 (source line 1417997)

SOURCE EXCERPT
 1417992:             var _closure0_slot69 = r5;
 1417993:             r5 = r3.Z_DATA_ERROR;
 1417994:             var _closure0_slot70 = r5;
 1417995:             r5 = r3.Z_BUF_ERROR;
 1417996:             var _closure0_slot71 = r5;
 1417997:             r5 = r3.Z_DEFAULT_COMPRESSION;
 1417998:             var _closure0_slot72 = r5;
 1417999:             r5 = r3.Z_FILTERED;
 1418000:             var _closure0_slot73 = r5;
 1418001:             r5 = r3.Z_HUFFMAN_ONLY;
 1418002:             var _closure0_slot74 = r5;
 1418003:             r5 = r3.Z_RLE;
 1418004:             var _closure0_slot75 = r5;
 1418005:             r5 = r3.Z_FIXED;
 1418006:             var _closure0_slot76 = r5;
 1418007:             r5 = r3.Z_DEFAULT_STRATEGY;
 1418008:             var _closure0_slot77 = r5;
 1418009:             r5 = r3.Z_UNKNOWN;
 1418010:             var _closure0_slot78 = r5;
 1418011:             r5 = r3.Z_DEFLATED;
 1418012:             var _closure0_slot79 = r5;
 1418013:             r5 = 9;
 1418014:             var _closure0_slot80 = r5;
 1418015:             var _closure0_slot81 = r13;
 1418016:             r8 = 8;
 1418017:             var _closure0_slot82 = r8;
 1418018:             r17 = 3;
 1418019:             var _closure0_slot83 = r17;
 1418020:             r12 = 258;
 1418021:             var _closure0_slot84 = r12;
 1418022:             r5 = 262;
 1418023:             var _closure0_slot85 = r5;
 1418024:             r11 = 32;
 1418025:             var _closure0_slot86 = r11;
END SOURCE EXCERPT

### Match 4 (source line 1424969)

SOURCE EXCERPT
 1424964:             var _closure0_slot135 = r14;
 1424965:             r14 = r3.Z_OK;
 1424966:             var _closure0_slot136 = r14;
 1424967:             r14 = r3.Z_STREAM_END;
 1424968:             var _closure0_slot137 = r14;
 1424969:             r17 = r3.Z_DEFAULT_COMPRESSION;
 1424970:             r15 = r3.Z_DEFAULT_STRATEGY;
 1424971:             r16 = r3.Z_DEFLATED;
 1424972:             r14 = {'level': null, 'method': null, 'chunkSize': 16384, 'windowBits': 15, 'memLevel': 8, 'strategy': null, 'legacyHash': true};
 1424973:             r14[0] = r17;
 1424974:             r14[1] = r16;
 1424975:             r14[5] = r15;
 1424976:             var _closure0_slot138 = r14;
 1424977:             r15 = r10.prototype;
 1424978:             r14 = function(a0, a1) { // Environment: r2
 1424979:                 _fun21538: for(var _fun21538_ip = 0; ; ) switch(_fun21538_ip) {
 1424980: case 0:
 1424981:                     r8 = this;
 1424982:                     r7 = r8.strm;
 1424983:                     r3 = r8.options;
 1424984:                     r6 = r3.chunkSize;
 1424985:                     r3 = r8.ended;
 1424986:                     if(r3) { _fun21538_ip = 557; continue _fun21538 }
 1424987: case 32:
 1424988:                     r3 = a1;
 1424989:                     r4 = ~r3;
 1424990:                     r9 = ~r4;
 1424991:                     r4 = r3;
 1424992:                     if(!(r4 !== r9)) { _fun21538_ip = 70; continue _fun21538 }
 1424993: case 51:
 1424994:                     r2 = true;
 1424995:                     if(!(r3 !== r2)) { _fun21538_ip = 63; continue _fun21538 }
 1424996: case 57:
 1424997:                     r3 = _closure0_slot132;
END SOURCE EXCERPT

## Anchor: BEST_SPEED

Occurrences: 2; source lines: 1075592, 1417875

### Match 1 (source line 1075592)

SOURCE EXCERPT
 1075587:         r5 = function() { // Original name: get, environment: r4
 1075588:             r0 = _closure0_slot7;
 1075589:             return r0;
 1075590:         };
 1075591:         r6[1] = r5;
 1075592:         r5 = 'BEST_SPEED';
 1075593:         r5 = r7.bind(r9)(r8, r5, r6);
 1075594:         r9 = r3.Object;
 1075595:         r7 = r9.defineProperty;
 1075596:         r6 = {'enumerable': true, 'get': null};
 1075597:         r5 = function() { // Original name: get, environment: r4
 1075598:             r0 = _closure0_slot8;
 1075599:             return r0;
 1075600:         };
 1075601:         r6[1] = r5;
 1075602:         r5 = 'BEST_COMPRESSION';
 1075603:         r5 = r7.bind(r9)(r8, r5, r6);
 1075604:         r9 = r3.Object;
 1075605:         r7 = r9.defineProperty;
 1075606:         r6 = {'enumerable': true, 'get': null};
 1075607:         r5 = function() { // Original name: get, environment: r4
 1075608:             r0 = _closure0_slot9;
 1075609:             return r0;
 1075610:         };
 1075611:         r6[1] = r5;
 1075612:         r5 = 'unzip';
 1075613:         r5 = r7.bind(r9)(r8, r5, r6);
 1075614:         r9 = r3.Object;
 1075615:         r7 = r9.defineProperty;
 1075616:         r6 = {'enumerable': true, 'get': null};
 1075617:         r5 = function() { // Original name: get, environment: r4
 1075618:             r0 = _closure0_slot10;
 1075619:             return r0;
 1075620:         };
END SOURCE EXCERPT

### Match 2 (source line 1417875)

SOURCE EXCERPT
 1417870:             r3 = function(a0, a1, a2, a3) { // Original name: crc32, environment: r2
 1417871:             };
 1417872:             var _closure0_slot55 = r3;
 1417873:             r3 = {2: 'need dictionary', 1: 'stream end', 0: '', '-1': 'file error', '-2': 'stream error', '-3': 'data error', '-4': 'insufficient memory', '-5': 'buffer error', '-6': 'incompatible version'};
 1417874:             var _closure0_slot56 = r3;
 1417875:             r3 = {'Z_NO_FLUSH': 0, 'Z_PARTIAL_FLUSH': 1, 'Z_SYNC_FLUSH': 2, 'Z_FULL_FLUSH': 3, 'Z_FINISH': 4, 'Z_BLOCK': 5, 'Z_TREES': 6, 'Z_OK': 0, 'Z_STREAM_END': 1, 'Z_NEED_DICT': 2, 'Z_ERRNO': 4294967295, 'Z_STREAM_ERROR': 4294967294, 'Z_DATA_ERROR': 4294967293, 'Z_MEM_ERROR': 4294967292, 'Z_BUF_ERROR': 4294967291, 'Z_NO_COMPRESSION': 0, 'Z_BEST_SPEED': 1, 'Z_BEST_COMPRESSION': 9, 'Z_DEFAULT_COMPRESSION': 4294967295, 'Z_FILTERED': 1, 'Z_HUFFMAN_ONLY': 2, 'Z_RLE': 3, 'Z_FIXED': 4, 'Z_DEFAULT_STRATEGY': 0, 'Z_BINARY': 0, 'Z_TEXT': 1, 'Z_UNKNOWN': 2, 'Z_DEFLATED': 8};
 1417876:             r7 = function(a0) { // Original name: _tr_init$1, environment: r2
 1417877:             };
 1417878:             var _closure0_slot57 = r7;
 1417879:             var _closure0_slot58 = r5;
 1417880:             r5 = function(a0, a1, a2, a3) { // Original name: _tr_flush_block$1, environment: r2
 1417881:             };
 1417882:             var _closure0_slot59 = r5;
 1417883:             r5 = function(a0, a1, a2) { // Original name: _tr_tally$1, environment: r2
 1417884:                 _fun21499: for(var _fun21499_ip = 0; ; ) switch(_fun21499_ip) {
 1417885: case 0:
 1417886:                     r4 = a0;
 1417887:                     r6 = a1;
 1417888:                     r5 = a2;
 1417889:                     r8 = r4.pending_buf;
 1417890:                     r9 = r4.sym_buf;
 1417891:                     r7 = r4.sym_next;
 1417892:                     r7 = parseFloat(r7);
 1417893:                     r10 = r7 + 1;
 1417894:                     r4['sym_next'] = r10;
 1417895:                     r7 = r9 + r7;
 1417896:                     r8[r7] = r6;
 1417897:                     r8 = r4.pending_buf;
 1417898:                     r9 = r4.sym_buf;
 1417899:                     r7 = r4.sym_next;
 1417900:                     r7 = parseFloat(r7);
 1417901:                     r10 = r7 + 1;
 1417902:                     r4['sym_next'] = r10;
 1417903:                     r7 = r9 + r7;
END SOURCE EXCERPT

## Anchor: BEST_COMPRESSION

Occurrences: 2; source lines: 1075602, 1417875

### Match 1 (source line 1075602)

SOURCE EXCERPT
 1075597:         r5 = function() { // Original name: get, environment: r4
 1075598:             r0 = _closure0_slot8;
 1075599:             return r0;
 1075600:         };
 1075601:         r6[1] = r5;
 1075602:         r5 = 'BEST_COMPRESSION';
 1075603:         r5 = r7.bind(r9)(r8, r5, r6);
 1075604:         r9 = r3.Object;
 1075605:         r7 = r9.defineProperty;
 1075606:         r6 = {'enumerable': true, 'get': null};
 1075607:         r5 = function() { // Original name: get, environment: r4
 1075608:             r0 = _closure0_slot9;
 1075609:             return r0;
 1075610:         };
 1075611:         r6[1] = r5;
 1075612:         r5 = 'unzip';
 1075613:         r5 = r7.bind(r9)(r8, r5, r6);
 1075614:         r9 = r3.Object;
 1075615:         r7 = r9.defineProperty;
 1075616:         r6 = {'enumerable': true, 'get': null};
 1075617:         r5 = function() { // Original name: get, environment: r4
 1075618:             r0 = _closure0_slot10;
 1075619:             return r0;
 1075620:         };
 1075621:         r6[1] = r5;
 1075622:         r5 = 'isPasswordProtected';
 1075623:         r5 = r7.bind(r9)(r8, r5, r6);
 1075624:         r9 = r3.Object;
 1075625:         r7 = r9.defineProperty;
 1075626:         r6 = {'enumerable': true, 'get': null};
 1075627:         r5 = function() { // Original name: get, environment: r4
 1075628:             r0 = _closure0_slot11;
 1075629:             return r0;
 1075630:         };
END SOURCE EXCERPT

### Match 2 (source line 1417875)

SOURCE EXCERPT
 1417870:             r3 = function(a0, a1, a2, a3) { // Original name: crc32, environment: r2
 1417871:             };
 1417872:             var _closure0_slot55 = r3;
 1417873:             r3 = {2: 'need dictionary', 1: 'stream end', 0: '', '-1': 'file error', '-2': 'stream error', '-3': 'data error', '-4': 'insufficient memory', '-5': 'buffer error', '-6': 'incompatible version'};
 1417874:             var _closure0_slot56 = r3;
 1417875:             r3 = {'Z_NO_FLUSH': 0, 'Z_PARTIAL_FLUSH': 1, 'Z_SYNC_FLUSH': 2, 'Z_FULL_FLUSH': 3, 'Z_FINISH': 4, 'Z_BLOCK': 5, 'Z_TREES': 6, 'Z_OK': 0, 'Z_STREAM_END': 1, 'Z_NEED_DICT': 2, 'Z_ERRNO': 4294967295, 'Z_STREAM_ERROR': 4294967294, 'Z_DATA_ERROR': 4294967293, 'Z_MEM_ERROR': 4294967292, 'Z_BUF_ERROR': 4294967291, 'Z_NO_COMPRESSION': 0, 'Z_BEST_SPEED': 1, 'Z_BEST_COMPRESSION': 9, 'Z_DEFAULT_COMPRESSION': 4294967295, 'Z_FILTERED': 1, 'Z_HUFFMAN_ONLY': 2, 'Z_RLE': 3, 'Z_FIXED': 4, 'Z_DEFAULT_STRATEGY': 0, 'Z_BINARY': 0, 'Z_TEXT': 1, 'Z_UNKNOWN': 2, 'Z_DEFLATED': 8};
 1417876:             r7 = function(a0) { // Original name: _tr_init$1, environment: r2
 1417877:             };
 1417878:             var _closure0_slot57 = r7;
 1417879:             var _closure0_slot58 = r5;
 1417880:             r5 = function(a0, a1, a2, a3) { // Original name: _tr_flush_block$1, environment: r2
 1417881:             };
 1417882:             var _closure0_slot59 = r5;
 1417883:             r5 = function(a0, a1, a2) { // Original name: _tr_tally$1, environment: r2
 1417884:                 _fun21499: for(var _fun21499_ip = 0; ; ) switch(_fun21499_ip) {
 1417885: case 0:
 1417886:                     r4 = a0;
 1417887:                     r6 = a1;
 1417888:                     r5 = a2;
 1417889:                     r8 = r4.pending_buf;
 1417890:                     r9 = r4.sym_buf;
 1417891:                     r7 = r4.sym_next;
 1417892:                     r7 = parseFloat(r7);
 1417893:                     r10 = r7 + 1;
 1417894:                     r4['sym_next'] = r10;
 1417895:                     r7 = r9 + r7;
 1417896:                     r8[r7] = r6;
 1417897:                     r8 = r4.pending_buf;
 1417898:                     r9 = r4.sym_buf;
 1417899:                     r7 = r4.sym_next;
 1417900:                     r7 = parseFloat(r7);
 1417901:                     r10 = r7 + 1;
 1417902:                     r4['sym_next'] = r10;
 1417903:                     r7 = r9 + r7;
END SOURCE EXCERPT

## Anchor: NO_COMPRESSION

Occurrences: 2; source lines: 1075582, 1417875

### Match 1 (source line 1075582)

SOURCE EXCERPT
 1075577:         r5 = function() { // Original name: get, environment: r4
 1075578:             r0 = _closure0_slot6;
 1075579:             return r0;
 1075580:         };
 1075581:         r6[1] = r5;
 1075582:         r5 = 'NO_COMPRESSION';
 1075583:         r5 = r7.bind(r9)(r8, r5, r6);
 1075584:         r9 = r3.Object;
 1075585:         r7 = r9.defineProperty;
 1075586:         r6 = {'enumerable': true, 'get': null};
 1075587:         r5 = function() { // Original name: get, environment: r4
 1075588:             r0 = _closure0_slot7;
 1075589:             return r0;
 1075590:         };
 1075591:         r6[1] = r5;
 1075592:         r5 = 'BEST_SPEED';
 1075593:         r5 = r7.bind(r9)(r8, r5, r6);
 1075594:         r9 = r3.Object;
 1075595:         r7 = r9.defineProperty;
 1075596:         r6 = {'enumerable': true, 'get': null};
 1075597:         r5 = function() { // Original name: get, environment: r4
 1075598:             r0 = _closure0_slot8;
 1075599:             return r0;
 1075600:         };
 1075601:         r6[1] = r5;
 1075602:         r5 = 'BEST_COMPRESSION';
 1075603:         r5 = r7.bind(r9)(r8, r5, r6);
 1075604:         r9 = r3.Object;
 1075605:         r7 = r9.defineProperty;
 1075606:         r6 = {'enumerable': true, 'get': null};
 1075607:         r5 = function() { // Original name: get, environment: r4
 1075608:             r0 = _closure0_slot9;
 1075609:             return r0;
 1075610:         };
END SOURCE EXCERPT

### Match 2 (source line 1417875)

SOURCE EXCERPT
 1417870:             r3 = function(a0, a1, a2, a3) { // Original name: crc32, environment: r2
 1417871:             };
 1417872:             var _closure0_slot55 = r3;
 1417873:             r3 = {2: 'need dictionary', 1: 'stream end', 0: '', '-1': 'file error', '-2': 'stream error', '-3': 'data error', '-4': 'insufficient memory', '-5': 'buffer error', '-6': 'incompatible version'};
 1417874:             var _closure0_slot56 = r3;
 1417875:             r3 = {'Z_NO_FLUSH': 0, 'Z_PARTIAL_FLUSH': 1, 'Z_SYNC_FLUSH': 2, 'Z_FULL_FLUSH': 3, 'Z_FINISH': 4, 'Z_BLOCK': 5, 'Z_TREES': 6, 'Z_OK': 0, 'Z_STREAM_END': 1, 'Z_NEED_DICT': 2, 'Z_ERRNO': 4294967295, 'Z_STREAM_ERROR': 4294967294, 'Z_DATA_ERROR': 4294967293, 'Z_MEM_ERROR': 4294967292, 'Z_BUF_ERROR': 4294967291, 'Z_NO_COMPRESSION': 0, 'Z_BEST_SPEED': 1, 'Z_BEST_COMPRESSION': 9, 'Z_DEFAULT_COMPRESSION': 4294967295, 'Z_FILTERED': 1, 'Z_HUFFMAN_ONLY': 2, 'Z_RLE': 3, 'Z_FIXED': 4, 'Z_DEFAULT_STRATEGY': 0, 'Z_BINARY': 0, 'Z_TEXT': 1, 'Z_UNKNOWN': 2, 'Z_DEFLATED': 8};
 1417876:             r7 = function(a0) { // Original name: _tr_init$1, environment: r2
 1417877:             };
 1417878:             var _closure0_slot57 = r7;
 1417879:             var _closure0_slot58 = r5;
 1417880:             r5 = function(a0, a1, a2, a3) { // Original name: _tr_flush_block$1, environment: r2
 1417881:             };
 1417882:             var _closure0_slot59 = r5;
 1417883:             r5 = function(a0, a1, a2) { // Original name: _tr_tally$1, environment: r2
 1417884:                 _fun21499: for(var _fun21499_ip = 0; ; ) switch(_fun21499_ip) {
 1417885: case 0:
 1417886:                     r4 = a0;
 1417887:                     r6 = a1;
 1417888:                     r5 = a2;
 1417889:                     r8 = r4.pending_buf;
 1417890:                     r9 = r4.sym_buf;
 1417891:                     r7 = r4.sym_next;
 1417892:                     r7 = parseFloat(r7);
 1417893:                     r10 = r7 + 1;
 1417894:                     r4['sym_next'] = r10;
 1417895:                     r7 = r9 + r7;
 1417896:                     r8[r7] = r6;
 1417897:                     r8 = r4.pending_buf;
 1417898:                     r9 = r4.sym_buf;
 1417899:                     r7 = r4.sym_next;
 1417900:                     r7 = parseFloat(r7);
 1417901:                     r10 = r7 + 1;
 1417902:                     r4['sym_next'] = r10;
 1417903:                     r7 = r9 + r7;
END SOURCE EXCERPT

## Anchor: aoa_to_sheet

Occurrences: 3; source lines: 1062888, 1090147, 1144588

### Match 1 (source line 1062888)

SOURCE EXCERPT
 1062883:                                             r5 = _closure0_slot0;
 1062884:                                             r7 = _closure0_slot1;
 1062885:                                             r8 = _env_r8_slot23;
 1062886:                                             r9 = r8.default;
 1062887:                                             r11 = r9.utils;
 1062888:                                             r10 = r11.aoa_to_sheet;
 1062889:                                             r9 = _env_r5_slot1;
 1062890:                                             r9 = r10.bind(r11)(r9);
 1062891:                                             _env_r5_slot2 = r9;
 1062892:                                             r8 = r8.default;
 1062893:                                             r10 = r8.utils;
 1062894:                                             r9 = r10.book_append_sheet;
 1062895:                                             r8 = _env_r7_slot3;
 1062896:                                             r7 = _env_r5_slot2;
 1062897:                                             r5 = _env_r5_slot0;
 1062898:                                             r5 = r9.bind(r10)(r8, r7, r5);
 1062899:                                             r2 = r6;
 1062900:                                             _closure0_slot3 = r6;
 1062901: case 162: // try_end0
 1062902:                                             r5 = {'value': undefined, 'done': true};
 1062903:                                             return r5;
 1062904: case 174: // try_start_1
 1062905:                                             r2 = r6;
 1062906:                                             _closure0_slot3 = r6;
 1062907: case 181: // try_end1
 1062908:                                             r5 = {'value': null, 'done': true};
 1062909:                                             r5[0] = r0;
 1062910:                                             return r5;
 1062911: case 193: // try_start_2
 1062912:                                             r2 = r6;
 1062913:                                             _closure0_slot3 = r6;
 1062914:                                             throw r0;
 1062915: case 202:
 1062916:                                             r5 = 1;
END SOURCE EXCERPT

### Match 2 (source line 1090147)

SOURCE EXCERPT
 1090142:                             r33 = r49.bind(r50)(r33);
 1090143:                             if(r33) { _fun28411_ip = 808; continue _fun28411 }
 1090144: case 781:
 1090145:                             r50 = r40.Error;
 1090146:                             r49 = Object.create(r50.prototype);
 1090147:                             r71 = 'aoa_to_sheet expects an array of arrays';
 1090148:                             r72 = r49;
 1090149:                             r33 = new r73[r50](r72, r71);
 1090150:                             r33 = r33 instanceof Object ? r33 : r49;
 1090151:                             throw r33;
 1090152: case 808:
 1090153:                             r50 = r44 + r6;
 1090154:                             r33 = r50 + r1;
 1090155:                             r49 = '' + r33;
 1090156:                             if(!r46) { _fun28411_ip = 859; continue _fun28411 }
 1090157: case 822:
 1090158:                             r33 = r30["!data"];
 1090159:                             r33 = r33[r50];
 1090160:                             if(r33) { _fun28411_ip = 849; continue _fun28411 }
 1090161: case 835:
 1090162:                             r52 = r30["!data"];
 1090163:                             r33 = new Array(0);
 1090164:                             r52[r50] = r33;
 1090165: case 849:
 1090166:                             r33 = r30["!data"];
 1090167:                             r51 = r33[r50];
 1090168: case 859:
 1090169:                             r33 = r43[r6];
 1090170:                             r33 = r33.length;
 1090171:                             r21 = r18 != r33;
 1090172:                             r7 = 0;
 1090173:                             r22 = r24;
 1090174:                             r26 = r22;
 1090175:                             r48 = r51;
END SOURCE EXCERPT

### Match 3 (source line 1144588)

SOURCE EXCERPT
 1144583:                     };
 1144584:                     r10 = r10.bind(r0)();
 1144585:                     var _closure1_slot278 = r10;
 1144586:                     r10 = /"/g;
 1144587:                     var _closure1_slot296 = r10;
 1144588:                     r10 = {'encode_col': null, 'encode_row': null, 'encode_cell': null, 'encode_range': null, 'decode_col': null, 'decode_row': null, 'split_cell': null, 'decode_cell': null, 'decode_range': null, 'format_cell': null, 'sheet_new': null, 'sheet_add_aoa': null, 'sheet_add_json': null, 'sheet_add_dom': null, 'aoa_to_sheet': null, 'json_to_sheet': null, 'table_to_sheet': null, 'table_to_book': null, 'sheet_to_csv': null, 'sheet_to_txt': null, 'sheet_to_json': null, 'sheet_to_html': null, 'sheet_to_formulae': null, 'sheet_to_row_object_array': null, 'sheet_get_cell': null, 'book_new': null, 'book_append_sheet': null, 'book_set_sheet_visibility': null, 'cell_set_number_format': null, 'cell_set_hyperlink': null, 'cell_set_internal_link': null, 'cell_add_comment': null, 'sheet_set_array_formula': null, 'consts': null};
 1144589:                     r10[0] = r42;
 1144590:                     r10[1] = r41;
 1144591:                     r10[2] = r40;
 1144592:                     r10[3] = r39;
 1144593:                     r10[4] = r38;
 1144594:                     r10[5] = r37;
 1144595:                     r10[6] = r36;
 1144596:                     r10[7] = r35;
 1144597:                     r10[8] = r34;
 1144598:                     r10[9] = r33;
 1144599:                     r10[10] = r32;
 1144600:                     r10[11] = r31;
 1144601:                     r10[12] = r30;
 1144602:                     r10[13] = r29;
 1144603:                     r10[14] = r28;
 1144604:                     r10[15] = r27;
 1144605:                     r10[16] = r26;
 1144606:                     r10[17] = r25;
 1144607:                     r10[18] = r24;
 1144608:                     r10[19] = r23;
 1144609:                     r10[20] = r20;
 1144610:                     r10[21] = r22;
 1144611:                     r10[22] = r21;
 1144612:                     r10[23] = r20;
 1144613:                     r10[24] = r19;
 1144614:                     r10[25] = r18;
 1144615:                     r10[26] = r17;
 1144616:                     r10[27] = r14;
END SOURCE EXCERPT

## Anchor: 10000

Occurrences: 188; source lines: 96566, 262975, 293320, 293450, 293497, 293686, 293733, 296750, 347162, 371349, 391257, 445811, 447296, 475557, 476945, 477200, 477467, 530534, 530639, 545922, 551632, 551634, 551733, 551780, 551818, 551877, 552334, 552653, 552730, 552779, 558287, 558293, 558295, 558297, 646388, 650331, 658067, 658082, 659338, 659340

### Match 1 (source line 96566)

SOURCE EXCERPT
   96561:                     if(!(r0 !== r12)) { _fun4408_ip = 117; continue _fun4408 }
   96562: case 109:
   96563:                     r2 = 5000;
   96564:                     _fun4408_ip = 136; continue _fun4408;
   96565: case 117:
   96566:                     r2 = 10000;
   96567:                     _fun4408_ip = 136; continue _fun4408;
   96568: case 125:
   96569:                     r2 = 1073741823;
   96570:                     _fun4408_ip = 136; continue _fun4408;
   96571: case 133:
   96572:                     r2 = 250;
   96573: case 136:
   96574:                     r13 = a1;
   96575:                     r10 = r8 + r2;
   96576:                     r7 = {'id': null, 'callback': null, 'priorityLevel': null, 'startTime': null, 'expirationTime': null, 'sortIndex': 4294967295};
   96577:                     r14 = _closure0_slot8;
   96578:                     r14 = parseFloat(r14);
   96579:                     r15 = r14 + 1;
   96580:                     _closure0_slot8 = r15;
   96581:                     r7[0] = r14;
   96582:                     r7[1] = r13;
   96583:                     r7[2] = r12;
   96584:                     r7[3] = r8;
   96585:                     r7[4] = r10;
   96586:                     if(!(!(r8 > r11))) { _fun4408_ip = 343; continue _fun4408 }
   96587: case 194:
   96588:                     r7['sortIndex'] = r10;
   96589:                     r12 = _closure0_slot6;
   96590:                     r10 = r12.length;
   96591:                     r13 = r12.push;
   96592:                     r13 = r13.bind(r12)(r7);
   96593:                     r2 = 0;
   96594:                     if(!(r2 < r10)) { _fun4408_ip = 293; continue _fun4408 }
END SOURCE EXCERPT

### Match 2 (source line 262975)

SOURCE EXCERPT
  262970:                 r0 = r7 * r0;
  262971:                 r6 = r6[r2];
  262972:                 r1 = 722;
  262973:                 r3 = r6 * r1;
  262974:                 r1 = 128;
  262975:                 r4 = 10000;
  262976:                 r0 = r2 + r0;
  262977:                 r0 = r0 + r3;
  262978:                 r0 = r0 / r4;
  262979:                 r5 = r0 < r1;
  262980:                 return r5;
  262981:             };
  262982:             r4[39] = r6;
  262983:             r6 = function() { // Original name: isLight
  262984:                 r2 = this;
  262985:                 r1 = r2.isDark;
  262986:                 r1 = r1.bind(r2)();
  262987:                 r0 = !r1;
  262988:                 return r0;
  262989:             };
  262990:             r4[40] = r6;
  262991:             r6 = function() { // Original name: negate
  262992:                 _fun7174: for(var _fun7174_ip = 0; ; ) switch(_fun7174_ip) {
  262993: case 0:
  262994:                     r6 = this;
  262995:                     r5 = r6.rgb;
  262996:                     r5 = r5.bind(r6)();
  262997:                     r1 = 255;
  262998:                     r2 = 1;
  262999:                     r4 = 3;
  263000:                     r0 = 0;
  263001: case 23:
  263002:                     r6 = r5.color;
  263003:                     r7 = r5.color;
END SOURCE EXCERPT

### Match 3 (source line 293320)

SOURCE EXCERPT
  293315: case 103:
  293316:                 return r2;
  293317: case 105:
  293318:                 r2 = r3[r0];
  293319:                 r4 = r3[r1];
  293320:                 r0 = 1000000000;
  293321:                 r0 = r4 / r0;
  293322:                 r2 = r2 + r0;
  293323:                 return r2;
  293324: case 129:
  293325:                 r0 = 9999999999.0;
  293326:                 r2 = r3;
  293327:                 if(!(r2 > r0)) { _fun8167_ip = 156; continue _fun8167 }
  293328: case 146:
  293329:                 r0 = 1000;
  293330:                 r2 = r3 / r0;
  293331: case 156:
  293332:                 return r2;
  293333:             }
  293334:         };
  293335:         var _closure0_slot22 = r3;
  293336:         r3 = function(a0) { // Original name: spanToJSON, environment: r4
  293337:             _fun8168: for(var _fun8168_ip = 0; ; ) switch(_fun8168_ip) {
  293338: case 0:
  293339:                 r4 = a0;
  293340:                 r3 = r4.getSpanJSON;
  293341:                 if(!(typeof r3 !== 'object')) { _fun8168_ip = 716; continue _fun8168 }
  293342: case 17:
  293343:                 r3 = r4.spanContext;
  293344:                 r3 = r3.bind(r4)();
  293345:                 r10 = r3.spanId;
  293346:                 r6 = r3.traceId;
  293347:                 r3 = r4.attributes;
  293348:                 r1 = !r3;
END SOURCE EXCERPT

### Match 4 (source line 293450)

SOURCE EXCERPT
  293445:                 r5 = r10;
  293446:                 _fun8168_ip = 409; continue _fun8168;
  293447: case 355:
  293448:                 r10 = r12[r0];
  293449:                 r13 = r12[r1];
  293450:                 r0 = 1000000000;
  293451:                 r0 = r13 / r0;
  293452:                 r5 = r10 + r0;
  293453:                 _fun8168_ip = 409; continue _fun8168;
  293454: case 379:
  293455:                 r0 = 9999999999.0;
  293456:                 r10 = r12;
  293457:                 if(!(r10 > r0)) { _fun8168_ip = 406; continue _fun8168 }
  293458: case 396:
  293459:                 r0 = 1000;
  293460:                 r10 = r12 / r0;
  293461: case 406:
  293462:                 r5 = r10;
  293463: case 409:
  293464:                 r3[5] = r5;
  293465:                 if(!(typeof r11 !== 'bigint')) { _fun8168_ip = 539; continue _fun8168 }
  293466: case 421:
  293467:                 r5 = global;
  293468:                 r12 = r5.Array;
  293469:                 r10 = r12.isArray;
  293470:                 r10 = r10.bind(r12)(r11);
  293471:                 if(r10) { _fun8168_ip = 515; continue _fun8168 }
  293472: case 442:
  293473:                 r5 = r5.Date;
  293474:                 r1 = r11 instanceof r5;
  293475:                 if(r1) { _fun8168_ip = 473; continue _fun8168 }
  293476: case 455:
  293477:                 r5 = _closure0_slot9;
  293478:                 r5 = r5.timestampInSeconds;
END SOURCE EXCERPT

### Match 5 (source line 293497)

SOURCE EXCERPT
  293492:                 r5 = r10;
  293493:                 _fun8168_ip = 569; continue _fun8168;
  293494: case 515:
  293495:                 r10 = r11[r0];
  293496:                 r12 = r11[r1];
  293497:                 r0 = 1000000000;
  293498:                 r0 = r12 / r0;
  293499:                 r5 = r10 + r0;
  293500:                 _fun8168_ip = 569; continue _fun8168;
  293501: case 539:
  293502:                 r0 = 9999999999.0;
  293503:                 r10 = r11;
  293504:                 if(!(r10 > r0)) { _fun8168_ip = 566; continue _fun8168 }
  293505: case 556:
  293506:                 r0 = 1000;
  293507:                 r10 = r11 / r0;
  293508: case 566:
  293509:                 r5 = r10;
  293510: case 569:
  293511:                 if(r5) { _fun8168_ip = 574; continue _fun8168 }
  293512: case 572:
  293513:                 r5 = undefined;
  293514: case 574:
  293515:                 r3[6] = r5;
  293516:                 r5 = undefined;
  293517:                 if(!r9) { _fun8168_ip = 638; continue _fun8168 }
  293518: case 583:
  293519:                 r12 = r9.code;
  293520:                 r10 = _closure0_slot5;
  293521:                 r11 = r10.SPAN_STATUS_UNSET;
  293522:                 r5 = undefined;
  293523:                 if(!(r12 !== r11)) { _fun8168_ip = 638; continue _fun8168 }
  293524: case 604:
  293525:                 r11 = r9.code;
END SOURCE EXCERPT

## Anchor: serviceUUIDs

Occurrences: 29; source lines: 648886, 650365, 650368, 650397, 651559, 651562, 651584, 652797, 652800, 652813, 652916, 652921, 652977, 652984, 653017, 653027, 653030, 653034, 653099, 653102, 653125, 656048, 656175, 1333836, 1333841, 1333845, 1440096, 1440105, 1440247

### Match 1 (source line 648886)

SOURCE EXCERPT
  648881:                                 return r0;
  648882:                             };
  648883:                             r27 = r27.bind(r28)(r25);
  648884:                             r25 = r27.join;
  648885:                             r25 = r25.bind(r27)(r12);
  648886:                             r26['serviceUUIDs'] = r25;
  648887:                             r25 = _env_r24_slot39;
  648888:                             r24 = _env_r23_slot0;
  648889:                             r23 = _env_r23_slot2;
  648890:                             r25[r24] = r23;
  648891:                             _closure1_slot5 = r5;
  648892:                             _fun32763_ip = 1000; continue _fun32763;
  648893: case 673:
  648894:                             _closure1_slot5 = r21;
  648895:                             r23 = _closure1_slot2;
  648896:                             r24 = _closure1_slot3;
  648897:                             r24 = _env_r24_slot56;
  648898:                             r23 = _env_r23_slot0;
  648899:                             r23 = r24[r23];
  648900:                             if(!(r23 == r20)) { _fun32763_ip = 758; continue _fun32763 }
  648901: case 701:
  648902:                             r23 = _closure1_slot2;
  648903:                             r24 = _closure1_slot3;
  648904:                             r24 = _env_r24_slot15;
  648905:                             r23 = _env_r23_slot0;
  648906:                             r23 = r24.bind(r21)(r23);
  648907:                             if(r23) { _fun32763_ip = 758; continue _fun32763 }
  648908: case 725:
  648909:                             r23 = _closure1_slot2;
  648910:                             r24 = _closure1_slot3;
  648911:                             r24 = _env_r24_slot5;
  648912:                             r25 = r24.default;
  648913:                             r24 = r25.disconnect;
  648914:                             r23 = _env_r23_slot0;
END SOURCE EXCERPT

### Match 2 (source line 650365)

SOURCE EXCERPT
  650360:                 r10 = r2;
  650361:                 r9 = r4;
  650362:                 r3 = copyDataProperties(r11, r10);
  650363:                 r3 = global;
  650364:                 r5 = r3.Set;
  650365:                 r6 = r6.serviceUUIDs;
  650366:                 r7 = new Array(2);
  650367:                 r7[0] = r6;
  650368:                 r4 = r4.serviceUUIDs;
  650369:                 r7[1] = r4;
  650370:                 r6 = r7.filter;
  650371:                 r4 = r3.Boolean;
  650372:                 r7 = r6.bind(r7)(r4);
  650373:                 r6 = r7.flatMap;
  650374:                 r1 = undefined;
  650375:                 r4 = function(a0) {
  650376:                     r2 = a0;
  650377:                     r1 = r2.split;
  650378:                     r0 = '|';
  650379:                     r0 = r1.bind(r2)(r0);
  650380:                     return r0;
  650381:                 };
  650382:                 r6 = r6.bind(r7)(r4);
  650383:                 r4 = r6.filter;
  650384:                 r3 = r3.Boolean;
  650385:                 r10 = r4.bind(r6)(r3);
  650386:                 r4 = Object.create(r5.prototype);
  650387:                 r11 = r4;
  650388:                 r3 = new r12[r5](r11, r10);
  650389:                 r5 = new Array(0);
  650390:                 r8 = 0;
  650391:                 r9 = r3 instanceof Object ? r3 : r4;
  650392:                 r10 = r5;
  650393:                 r0 = arraySpread(r11, r10, r9);
END SOURCE EXCERPT

### Match 3 (source line 650368)

SOURCE EXCERPT
  650363:                 r3 = global;
  650364:                 r5 = r3.Set;
  650365:                 r6 = r6.serviceUUIDs;
  650366:                 r7 = new Array(2);
  650367:                 r7[0] = r6;
  650368:                 r4 = r4.serviceUUIDs;
  650369:                 r7[1] = r4;
  650370:                 r6 = r7.filter;
  650371:                 r4 = r3.Boolean;
  650372:                 r7 = r6.bind(r7)(r4);
  650373:                 r6 = r7.flatMap;
  650374:                 r1 = undefined;
  650375:                 r4 = function(a0) {
  650376:                     r2 = a0;
  650377:                     r1 = r2.split;
  650378:                     r0 = '|';
  650379:                     r0 = r1.bind(r2)(r0);
  650380:                     return r0;
  650381:                 };
  650382:                 r6 = r6.bind(r7)(r4);
  650383:                 r4 = r6.filter;
  650384:                 r3 = r3.Boolean;
  650385:                 r10 = r4.bind(r6)(r3);
  650386:                 r4 = Object.create(r5.prototype);
  650387:                 r11 = r4;
  650388:                 r3 = new r12[r5](r11, r10);
  650389:                 r5 = new Array(0);
  650390:                 r8 = 0;
  650391:                 r9 = r3 instanceof Object ? r3 : r4;
  650392:                 r10 = r5;
  650393:                 r0 = arraySpread(r11, r10, r9);
  650394:                 r4 = r5.join;
  650395:                 r3 = '|';
  650396:                 r3 = r4.bind(r5)(r3);
END SOURCE EXCERPT

### Match 4 (source line 650397)

SOURCE EXCERPT
  650392:                 r10 = r5;
  650393:                 r0 = arraySpread(r11, r10, r9);
  650394:                 r4 = r5.join;
  650395:                 r3 = '|';
  650396:                 r3 = r4.bind(r5)(r3);
  650397:                 r2['serviceUUIDs'] = r3;
  650398:                 return r2;
  650399:             };
  650400:             r8['mergePeripheralMeta'] = r9;
  650401:             r9 = async function() { // Original name: disconnectAll, environment: r6
  650402:                 r0 = undefined;
  650403:                 r1 = undefined;
  650404:                 r1 = arguments;
  650405:                 r4 = r1;
  650406:                 r3 = makeAsyncIterator;
  650407:                 r2 = function* () { // Original name: ?anon_0_disconnectAll, environment: r1
  650408:                     r0 = 0;
  650409:                     var _closure1_slot20 = r0;
  650410:                     var _closure1_slot21 = r0;
  650411:                     var _closure1_slot19 = r0;
  650412:                     r1 = function* () { // Original name: ?anon_0_disconnectAll, environment: r1
  650413:                         _fun32765: for(var _fun32765_ip = 0; ; ) switch(_fun32765_ip) {
  650414: case 0:
  650415:                             r0 = _closure1_slot21;
  650416:                             r2 = r0;
  650417:                             r4 = 2;
  650418:                             if(!(r0 !== r4)) { _fun32765_ip = 2109; continue _fun32765 }
  650419: case 20:
  650420:                             r0 = arguments[1];
  650421:                             r3 = arguments[0];
  650422:                             r28 = r2;
  650423:                             r26 = 3;
  650424:                             r25 = 15;
  650425:                             r5 = 1;
END SOURCE EXCERPT

### Match 5 (source line 651559)

SOURCE EXCERPT
  651554:                             r16 = r8;
  651555:                             r15 = r10;
  651556:                             r9 = copyDataProperties(r17, r16);
  651557:                             r9 = global;
  651558:                             r11 = r9.Set;
  651559:                             r12 = r12.serviceUUIDs;
  651560:                             r13 = new Array(2);
  651561:                             r13[0] = r12;
  651562:                             r10 = r10.serviceUUIDs;
  651563:                             r13[1] = r10;
  651564:                             r12 = r13.filter;
  651565:                             r10 = r9.Boolean;
  651566:                             r13 = r12.bind(r13)(r10);
  651567:                             r12 = r13.flatMap;
  651568:                             r10 = /* fn#26047 already emitted */;
  651569:                             r12 = r12.bind(r13)(r10);
  651570:                             r10 = r12.filter;
  651571:                             r9 = r9.Boolean;
  651572:                             r16 = r10.bind(r12)(r9);
  651573:                             r10 = Object.create(r11.prototype);
  651574:                             r17 = r10;
  651575:                             r9 = new r18[r11](r17, r16);
  651576:                             r11 = new Array(0);
  651577:                             r14 = 0;
  651578:                             r15 = r9 instanceof Object ? r9 : r10;
  651579:                             r16 = r11;
  651580:                             r0 = arraySpread(r17, r16, r15);
  651581:                             r10 = r11.join;
  651582:                             r9 = '|';
  651583:                             r9 = r10.bind(r11)(r9);
  651584:                             r8['serviceUUIDs'] = r9;
  651585:                             r5 = r8;
  651586: case 211:
  651587:                             r8 = _closure1_slot1;
END SOURCE EXCERPT

## Anchor: _decoded

Occurrences: 17; source lines: 316970, 1070505, 1070513, 1070520, 1070522, 1379036, 1379040, 1437129, 1437137, 1437144, 1437146, 1440006, 1440227, 1469264, 1469272, 1469279, 1469281

### Match 1 (source line 316970)

SOURCE EXCERPT
  316965:         r3 = function() { // Original name: get, environment: r2
  316966:             r0 = _closure0_slot366;
  316967:             return r0;
  316968:         };
  316969:         r4[1] = r3;
  316970:         r3 = 'HTTP_DECODED_RESPONSE_CONTENT_LENGTH';
  316971:         r3 = r5.bind(r7)(r6, r3, r4);
  316972:         r7 = r1.Object;
  316973:         r5 = r7.defineProperty;
  316974:         r4 = {'enumerable': true, 'get': null};
  316975:         r3 = function() { // Original name: get, environment: r2
  316976:             r0 = _closure0_slot367;
  316977:             return r0;
  316978:         };
  316979:         r4[1] = r3;
  316980:         r3 = 'HTTP_FLAVOR';
  316981:         r3 = r5.bind(r7)(r6, r3, r4);
  316982:         r7 = r1.Object;
  316983:         r5 = r7.defineProperty;
  316984:         r4 = {'enumerable': true, 'get': null};
  316985:         r3 = function() { // Original name: get, environment: r2
  316986:             r0 = _closure0_slot368;
  316987:             return r0;
  316988:         };
  316989:         r4[1] = r3;
  316990:         r3 = 'HTTP_FRAGMENT';
  316991:         r3 = r5.bind(r7)(r6, r3, r4);
  316992:         r7 = r1.Object;
  316993:         r5 = r7.defineProperty;
  316994:         r4 = {'enumerable': true, 'get': null};
  316995:         r3 = function() { // Original name: get, environment: r2
  316996:             r0 = _closure0_slot369;
  316997:             return r0;
  316998:         };
END SOURCE EXCERPT

### Match 2 (source line 1070505)

SOURCE EXCERPT
 1070500:                     r3 = r0.values;
 1070501:                     r4 = r3 == r1;
 1070502:                     r2 = undefined;
 1070503:                     if(r4) { _fun18431_ip = 34; continue _fun18431 }
 1070504: case 28:
 1070505:                     r2 = r3._decoded;
 1070506: case 34:
 1070507:                     if(!(r2 != r1)) { _fun18431_ip = 168; continue _fun18431 }
 1070508: case 41: // try_start_0
 1070509:                     r2 = global;
 1070510:                     r4 = r2.JSON;
 1070511:                     r3 = r4.parse;
 1070512:                     r2 = r0.values;
 1070513:                     r7 = r2._decoded;
 1070514:                     r6 = r7.replaceAll;
 1070515:                     r5 = ',';
 1070516:                     r2 = '|';
 1070517:                     r2 = r6.bind(r7)(r2, r5);
 1070518:                     r3 = r3.bind(r4)(r2);
 1070519:                     r4 = r0.values;
 1070520:                     r2 = r4._decoded;
 1070521:                     r10 = {};
 1070522:                     r8 = Object.assign(Object.create(r1), {'_decoded': 0});
 1070523:                     r9 = r4;
 1070524:                     r4 = copyDataProperties(r11, r10, r9);
 1070525:                     r1 = {};
 1070526:                     r10 = r1;
 1070527:                     r9 = r0;
 1070528:                     r2 = copyDataProperties(r11, r10);
 1070529:                     r2 = {};
 1070530:                     r10 = r2;
 1070531:                     r9 = r4;
 1070532:                     r4 = copyDataProperties(r11, r10);
 1070533:                     r10 = r2;
END SOURCE EXCERPT

### Match 3 (source line 1070513)

SOURCE EXCERPT
 1070508: case 41: // try_start_0
 1070509:                     r2 = global;
 1070510:                     r4 = r2.JSON;
 1070511:                     r3 = r4.parse;
 1070512:                     r2 = r0.values;
 1070513:                     r7 = r2._decoded;
 1070514:                     r6 = r7.replaceAll;
 1070515:                     r5 = ',';
 1070516:                     r2 = '|';
 1070517:                     r2 = r6.bind(r7)(r2, r5);
 1070518:                     r3 = r3.bind(r4)(r2);
 1070519:                     r4 = r0.values;
 1070520:                     r2 = r4._decoded;
 1070521:                     r10 = {};
 1070522:                     r8 = Object.assign(Object.create(r1), {'_decoded': 0});
 1070523:                     r9 = r4;
 1070524:                     r4 = copyDataProperties(r11, r10, r9);
 1070525:                     r1 = {};
 1070526:                     r10 = r1;
 1070527:                     r9 = r0;
 1070528:                     r2 = copyDataProperties(r11, r10);
 1070529:                     r2 = {};
 1070530:                     r10 = r2;
 1070531:                     r9 = r4;
 1070532:                     r4 = copyDataProperties(r11, r10);
 1070533:                     r10 = r2;
 1070534:                     r9 = r3;
 1070535:                     r3 = copyDataProperties(r11, r10);
 1070536:                     r1['values'] = r2;
 1070537: case 162: // try_end0
 1070538:                     return r1;
 1070539: case 164: // catch_target0
 1070540:                     CatchBlockStart(arg_register=1);
 1070541:                     return r0;
END SOURCE EXCERPT

### Match 4 (source line 1070520)

SOURCE EXCERPT
 1070515:                     r5 = ',';
 1070516:                     r2 = '|';
 1070517:                     r2 = r6.bind(r7)(r2, r5);
 1070518:                     r3 = r3.bind(r4)(r2);
 1070519:                     r4 = r0.values;
 1070520:                     r2 = r4._decoded;
 1070521:                     r10 = {};
 1070522:                     r8 = Object.assign(Object.create(r1), {'_decoded': 0});
 1070523:                     r9 = r4;
 1070524:                     r4 = copyDataProperties(r11, r10, r9);
 1070525:                     r1 = {};
 1070526:                     r10 = r1;
 1070527:                     r9 = r0;
 1070528:                     r2 = copyDataProperties(r11, r10);
 1070529:                     r2 = {};
 1070530:                     r10 = r2;
 1070531:                     r9 = r4;
 1070532:                     r4 = copyDataProperties(r11, r10);
 1070533:                     r10 = r2;
 1070534:                     r9 = r3;
 1070535:                     r3 = copyDataProperties(r11, r10);
 1070536:                     r1['values'] = r2;
 1070537: case 162: // try_end0
 1070538:                     return r1;
 1070539: case 164: // catch_target0
 1070540:                     CatchBlockStart(arg_register=1);
 1070541:                     return r0;
 1070542: case 168:
 1070543:                     return r0;
 1070544:                 }
 1070545:             };
 1070546:             var _closure0_slot26 = r3;
 1070547:             r3 = global;
 1070548:             r11 = r3.Object;
END SOURCE EXCERPT

### Match 5 (source line 1070522)

SOURCE EXCERPT
 1070517:                     r2 = r6.bind(r7)(r2, r5);
 1070518:                     r3 = r3.bind(r4)(r2);
 1070519:                     r4 = r0.values;
 1070520:                     r2 = r4._decoded;
 1070521:                     r10 = {};
 1070522:                     r8 = Object.assign(Object.create(r1), {'_decoded': 0});
 1070523:                     r9 = r4;
 1070524:                     r4 = copyDataProperties(r11, r10, r9);
 1070525:                     r1 = {};
 1070526:                     r10 = r1;
 1070527:                     r9 = r0;
 1070528:                     r2 = copyDataProperties(r11, r10);
 1070529:                     r2 = {};
 1070530:                     r10 = r2;
 1070531:                     r9 = r4;
 1070532:                     r4 = copyDataProperties(r11, r10);
 1070533:                     r10 = r2;
 1070534:                     r9 = r3;
 1070535:                     r3 = copyDataProperties(r11, r10);
 1070536:                     r1['values'] = r2;
 1070537: case 162: // try_end0
 1070538:                     return r1;
 1070539: case 164: // catch_target0
 1070540:                     CatchBlockStart(arg_register=1);
 1070541:                     return r0;
 1070542: case 168:
 1070543:                     return r0;
 1070544:                 }
 1070545:             };
 1070546:             var _closure0_slot26 = r3;
 1070547:             r3 = global;
 1070548:             r11 = r3.Object;
 1070549:             r10 = r11.defineProperty;
 1070550:             r9 = '__esModule';
END SOURCE EXCERPT

## Anchor: resamplingInterval

Occurrences: 2; source lines: 1054620, 1059305

### Match 1 (source line 1054620)

SOURCE EXCERPT
 1054615:             r6[1] = r4;
 1054616:             r4 = 'default';
 1054617:             r4 = r7.bind(r8)(r5, r4, r6);
 1054618:             r4 = function(a0) { // Original name: getAggregationFromState, environment: r2
 1054619:                 r3 = a0;
 1054620:                 r1 = {'resamplingInterval': null, 'numericalGrouping': null, 'groupingAbsolute': null, 'categoricalGrouping': null, 'upsampling': null};
 1054621:                 r2 = _closure0_slot6;
 1054622:                 r4 = r2.getResampling;
 1054623:                 r0 = undefined;
 1054624:                 r5 = r4.bind(r0)(r3);
 1054625:                 r4 = {'0.01s': 0.01, '0.1s': 0.1, '1s': 1, '10s': 10, '1min': 60, '10min': 600};
 1054626:                 r4 = r4[r5];
 1054627:                 r1[0] = r4;
 1054628:                 r4 = r2.getNumericDownsampling;
 1054629:                 r4 = r4.bind(r0)(r3);
 1054630:                 r1[1] = r4;
 1054631:                 r4 = r2.getNumericDownsamplingAbs;
 1054632:                 r5 = r4.bind(r0)(r3);
 1054633:                 r4 = {'yes': true, 'no': false};
 1054634:                 r4 = r4[r5];
 1054635:                 r1[2] = r4;
 1054636:                 r4 = r2.getCategoricalDownsampling;
 1054637:                 r4 = r4.bind(r0)(r3);
 1054638:                 r1[3] = r4;
 1054639:                 r2 = r2.getUpsampling;
 1054640:                 r3 = r2.bind(r0)(r3);
 1054641:                 r2 = {'forward fill': 'forwardFill', 'null': 'null'};
 1054642:                 r2 = r2[r3];
 1054643:                 r1[4] = r2;
 1054644:                 return r1;
 1054645:             };
 1054646:             r5['getAggregationFromState'] = r4;
 1054647:             r4 = r1[r0];
 1054648:             r0 = undefined;
END SOURCE EXCERPT

### Match 2 (source line 1059305)

SOURCE EXCERPT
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
END SOURCE EXCERPT

## Anchor: numericalGrouping

Occurrences: 2; source lines: 1054620, 1059308

### Match 1 (source line 1054620)

SOURCE EXCERPT
 1054615:             r6[1] = r4;
 1054616:             r4 = 'default';
 1054617:             r4 = r7.bind(r8)(r5, r4, r6);
 1054618:             r4 = function(a0) { // Original name: getAggregationFromState, environment: r2
 1054619:                 r3 = a0;
 1054620:                 r1 = {'resamplingInterval': null, 'numericalGrouping': null, 'groupingAbsolute': null, 'categoricalGrouping': null, 'upsampling': null};
 1054621:                 r2 = _closure0_slot6;
 1054622:                 r4 = r2.getResampling;
 1054623:                 r0 = undefined;
 1054624:                 r5 = r4.bind(r0)(r3);
 1054625:                 r4 = {'0.01s': 0.01, '0.1s': 0.1, '1s': 1, '10s': 10, '1min': 60, '10min': 600};
 1054626:                 r4 = r4[r5];
 1054627:                 r1[0] = r4;
 1054628:                 r4 = r2.getNumericDownsampling;
 1054629:                 r4 = r4.bind(r0)(r3);
 1054630:                 r1[1] = r4;
 1054631:                 r4 = r2.getNumericDownsamplingAbs;
 1054632:                 r5 = r4.bind(r0)(r3);
 1054633:                 r4 = {'yes': true, 'no': false};
 1054634:                 r4 = r4[r5];
 1054635:                 r1[2] = r4;
 1054636:                 r4 = r2.getCategoricalDownsampling;
 1054637:                 r4 = r4.bind(r0)(r3);
 1054638:                 r1[3] = r4;
 1054639:                 r2 = r2.getUpsampling;
 1054640:                 r3 = r2.bind(r0)(r3);
 1054641:                 r2 = {'forward fill': 'forwardFill', 'null': 'null'};
 1054642:                 r2 = r2[r3];
 1054643:                 r1[4] = r2;
 1054644:                 return r1;
 1054645:             };
 1054646:             r5['getAggregationFromState'] = r4;
 1054647:             r4 = r1[r0];
 1054648:             r0 = undefined;
END SOURCE EXCERPT

### Match 2 (source line 1059308)

SOURCE EXCERPT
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
END SOURCE EXCERPT

## Anchor: categoricalGrouping

Occurrences: 2; source lines: 1054620, 1059310

### Match 1 (source line 1054620)

SOURCE EXCERPT
 1054615:             r6[1] = r4;
 1054616:             r4 = 'default';
 1054617:             r4 = r7.bind(r8)(r5, r4, r6);
 1054618:             r4 = function(a0) { // Original name: getAggregationFromState, environment: r2
 1054619:                 r3 = a0;
 1054620:                 r1 = {'resamplingInterval': null, 'numericalGrouping': null, 'groupingAbsolute': null, 'categoricalGrouping': null, 'upsampling': null};
 1054621:                 r2 = _closure0_slot6;
 1054622:                 r4 = r2.getResampling;
 1054623:                 r0 = undefined;
 1054624:                 r5 = r4.bind(r0)(r3);
 1054625:                 r4 = {'0.01s': 0.01, '0.1s': 0.1, '1s': 1, '10s': 10, '1min': 60, '10min': 600};
 1054626:                 r4 = r4[r5];
 1054627:                 r1[0] = r4;
 1054628:                 r4 = r2.getNumericDownsampling;
 1054629:                 r4 = r4.bind(r0)(r3);
 1054630:                 r1[1] = r4;
 1054631:                 r4 = r2.getNumericDownsamplingAbs;
 1054632:                 r5 = r4.bind(r0)(r3);
 1054633:                 r4 = {'yes': true, 'no': false};
 1054634:                 r4 = r4[r5];
 1054635:                 r1[2] = r4;
 1054636:                 r4 = r2.getCategoricalDownsampling;
 1054637:                 r4 = r4.bind(r0)(r3);
 1054638:                 r1[3] = r4;
 1054639:                 r2 = r2.getUpsampling;
 1054640:                 r3 = r2.bind(r0)(r3);
 1054641:                 r2 = {'forward fill': 'forwardFill', 'null': 'null'};
 1054642:                 r2 = r2[r3];
 1054643:                 r1[4] = r2;
 1054644:                 return r1;
 1054645:             };
 1054646:             r5['getAggregationFromState'] = r4;
 1054647:             r4 = r1[r0];
 1054648:             r0 = undefined;
END SOURCE EXCERPT

### Match 2 (source line 1059310)

SOURCE EXCERPT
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
END SOURCE EXCERPT

## Anchor: groupingAbsolute

Occurrences: 2; source lines: 1054620, 1059316

### Match 1 (source line 1054620)

SOURCE EXCERPT
 1054615:             r6[1] = r4;
 1054616:             r4 = 'default';
 1054617:             r4 = r7.bind(r8)(r5, r4, r6);
 1054618:             r4 = function(a0) { // Original name: getAggregationFromState, environment: r2
 1054619:                 r3 = a0;
 1054620:                 r1 = {'resamplingInterval': null, 'numericalGrouping': null, 'groupingAbsolute': null, 'categoricalGrouping': null, 'upsampling': null};
 1054621:                 r2 = _closure0_slot6;
 1054622:                 r4 = r2.getResampling;
 1054623:                 r0 = undefined;
 1054624:                 r5 = r4.bind(r0)(r3);
 1054625:                 r4 = {'0.01s': 0.01, '0.1s': 0.1, '1s': 1, '10s': 10, '1min': 60, '10min': 600};
 1054626:                 r4 = r4[r5];
 1054627:                 r1[0] = r4;
 1054628:                 r4 = r2.getNumericDownsampling;
 1054629:                 r4 = r4.bind(r0)(r3);
 1054630:                 r1[1] = r4;
 1054631:                 r4 = r2.getNumericDownsamplingAbs;
 1054632:                 r5 = r4.bind(r0)(r3);
 1054633:                 r4 = {'yes': true, 'no': false};
 1054634:                 r4 = r4[r5];
 1054635:                 r1[2] = r4;
 1054636:                 r4 = r2.getCategoricalDownsampling;
 1054637:                 r4 = r4.bind(r0)(r3);
 1054638:                 r1[3] = r4;
 1054639:                 r2 = r2.getUpsampling;
 1054640:                 r3 = r2.bind(r0)(r3);
 1054641:                 r2 = {'forward fill': 'forwardFill', 'null': 'null'};
 1054642:                 r2 = r2[r3];
 1054643:                 r1[4] = r2;
 1054644:                 return r1;
 1054645:             };
 1054646:             r5['getAggregationFromState'] = r4;
 1054647:             r4 = r1[r0];
 1054648:             r0 = undefined;
END SOURCE EXCERPT

### Match 2 (source line 1059316)

SOURCE EXCERPT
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
 1059342:                             r4 = r4[r0];
 1059343:                             r5 = '-';
 1059344:                             r2 = r2 + r5;
END SOURCE EXCERPT

## Anchor: forwardFill

Occurrences: 1; source lines: 1054641

### Match 1 (source line 1054641)

SOURCE EXCERPT
 1054636:                 r4 = r2.getCategoricalDownsampling;
 1054637:                 r4 = r4.bind(r0)(r3);
 1054638:                 r1[3] = r4;
 1054639:                 r2 = r2.getUpsampling;
 1054640:                 r3 = r2.bind(r0)(r3);
 1054641:                 r2 = {'forward fill': 'forwardFill', 'null': 'null'};
 1054642:                 r2 = r2[r3];
 1054643:                 r1[4] = r2;
 1054644:                 return r1;
 1054645:             };
 1054646:             r5['getAggregationFromState'] = r4;
 1054647:             r4 = r1[r0];
 1054648:             r0 = undefined;
 1054649:             r6 = r3.bind(r0)(r4);
 1054650:             if(!r6) { _fun2449_ip = 178; continue _fun2449 }
 1054651: case 167:
 1054652:             r5 = r6.__esModule;
 1054653:             r4 = r6;
 1054654:             if(r5) { _fun2449_ip = 191; continue _fun2449 }
 1054655: case 178:
 1054656:             r5 = {'default': null};
 1054657:             r5[0] = r6;
 1054658:             r4 = r5;
 1054659: case 191:
 1054660:             var _closure0_slot0 = r4;
 1054661:             r4 = r1[r1];
 1054662:             r6 = r3.bind(r0)(r4);
 1054663:             if(!r6) { _fun2449_ip = 218; continue _fun2449 }
 1054664: case 207:
 1054665:             r5 = r6.__esModule;
 1054666:             r4 = r6;
 1054667:             if(r5) { _fun2449_ip = 231; continue _fun2449 }
 1054668: case 218:
 1054669:             r5 = {'default': null};
END SOURCE EXCERPT

## Anchor: Tags.csv

Occurrences: 3; source lines: 684606, 1064534, 1163524

### Match 1 (source line 684606)

SOURCE EXCERPT
  684601:                             r11 = r7.fs;
  684602:                             r10 = r11.writeFile;
  684603:                             r7 = global;
  684604:                             r7 = r7.HermesInternal;
  684605:                             r9 = r7.concat;
  684606:                             r8 = '/Tags.csv';
  684607:                             r7 = '';
  684608:                             r9 = r9.bind(r7)(r13, r8);
  684609:                             r8 = r12.join;
  684610:                             r7 = '\n';
  684611:                             r8 = r8.bind(r12)(r7);
  684612:                             r7 = 'tag\n';
  684613:                             r8 = r7 + r8;
  684614:                             r7 = 'utf8';
  684615:                             r7 = r10.bind(r11)(r9, r8, r7);
  684616:                             _closure1_slot4 = r5;
  684617:                             r2 = r5;
  684618:                             _closure1_slot3 = r5;
  684619: case 287: // try_end2
  684620:                             r5 = {'value': null, 'done': false};
  684621:                             r5[0] = r7;
  684622:                             return r5;
  684623: case 299: // try_start_3
  684624:                             r2 = r6;
  684625:                             _closure1_slot3 = r6;
  684626: case 306: // try_end3
  684627:                             r5 = {'value': null, 'done': true};
  684628:                             r5[0] = r0;
  684629:                             return r5;
  684630: case 318: // try_start_4
  684631:                             r2 = r6;
  684632:                             _closure1_slot3 = r6;
  684633:                             throw r0;
  684634: case 327: // try_end4 // catch_target0 // catch_target1 // catch_target2 // catch_target3 // catch_target4
END SOURCE EXCERPT

### Match 2 (source line 1064534)

SOURCE EXCERPT
 1064529:                             r3 = a0;
 1064530:                             r2 = 'Manifest.csv';
 1064531:                             r0 = r3 !== r2;
 1064532:                             if(!r0) { _fun28263_ip = 22; continue _fun28263 }
 1064533: case 14:
 1064534:                             r2 = 'Tags.csv';
 1064535:                             r0 = r3 !== r2;
 1064536: case 22:
 1064537:                             if(!r0) { _fun28263_ip = 33; continue _fun28263 }
 1064538: case 25:
 1064539:                             r2 = 'SensorZoo.json';
 1064540:                             r0 = r3 !== r2;
 1064541: case 33:
 1064542:                             return r0;
 1064543:                         }
 1064544:                     };
 1064545:                     r3 = r5.bind(r7)(r4);
 1064546: case 71:
 1064547:                     if(r3) { _fun18357_ip = 78; continue _fun18357 }
 1064548: case 74:
 1064549:                     r3 = new Array(0);
 1064550: case 78:
 1064551:                     r9 = _closure0_slot9;
 1064552:                     r5 = r9.useState;
 1064553:                     r4 = global;
 1064554:                     r4 = r4.Set;
 1064555:                     r8 = Object.create(r4.prototype);
 1064556:                     r24 = r8;
 1064557:                     r4 = new r25[r4](r24);
 1064558:                     r4 = r4 instanceof Object ? r4 : r8;
 1064559:                     r5 = r5.bind(r9)(r4);
 1064560:                     r8 = r5;
 1064561:                     r4 = r8[Symbol.iterator];
 1064562:                     r8 = r4().next;
END SOURCE EXCERPT

### Match 3 (source line 1163524)

SOURCE EXCERPT
 1163519: case 549:
 1163520:                 return r3;
 1163521:             }
 1163522:         };
 1163523:         r3['buildRecordingMeta'] = r1;
 1163524:         r1 = ['metadata.csv', 'tags.csv', 'manifest.csv'];
 1163525:         var _closure0_slot0 = r1;
 1163526:         r0 = undefined;
 1163527:         return r0;
 1163528:     };
 1163529:     r3 = r8.bind(r2)(r3, r7, r6);
 1163530:     r8 = r0.__d;
 1163531:     r7 = 2501;
 1163532:     r6 = [53];
 1163533:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
 1163534:         _fun2508: for(var _fun2508_ip = 0; ; ) switch(_fun2508_ip) {
 1163535: case 0:
 1163536:             r5 = a5;
 1163537:             r2 = function(a0) { // Original name: subscribe, environment: r3
 1163538:                 r3 = a0;
 1163539:                 var _closure1_slot0 = r3;
 1163540:                 r2 = _closure0_slot2;
 1163541:                 r1 = r2.add;
 1163542:                 r1 = r1.bind(r2)(r3);
 1163543:                 r0 = function() { // Environment: r0
 1163544:                     r2 = _closure0_slot2;
 1163545:                     r1 = r2.delete;
 1163546:                     r0 = _closure1_slot0;
 1163547:                     r0 = r1.bind(r2)(r0);
 1163548:                     return r0;
 1163549:                 };
 1163550:                 return r0;
 1163551:             };
 1163552:             var _closure0_slot3 = r2;
END SOURCE EXCERPT

## Anchor: studyName:

Occurrences: 5; source lines: 684454, 684558, 684810, 1064976, 1157463

### Match 1 (source line 684454)

SOURCE EXCERPT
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
END SOURCE EXCERPT

### Match 2 (source line 684558)

SOURCE EXCERPT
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
END SOURCE EXCERPT

### Match 3 (source line 684810)

SOURCE EXCERPT
  684805:                     r3 = r2.decodeConfig;
  684806:                     r2 = r5.config;
  684807:                     r4 = r3.bind(r0)(r2, r1);
  684808:                     r2 = {'tags': null, 'studyInfo': null};
  684809:                     r6 = r5.studyName;
  684810:                     r3 = 'studyName:';
  684811:                     r6 = r3 + r6;
  684812:                     r3 = ['To Upload'];
  684813:                     r3[1] = r6;
  684814:                     r2[0] = r3;
  684815:                     r3 = {'studyId': null, 'fileName': null, 'fileFormat': null, 'resampling': null, 'numericDownsampling': null, 'numericDownsamplingAbs': null, 'categoricalDownsampling': null, 'upsampling': null};
  684816:                     r5 = r5.studyId;
  684817:                     r3[0] = r5;
  684818:                     r5 = r4.fileName;
  684819:                     r3[1] = r5;
  684820:                     r5 = r4.fileFormat;
  684821:                     r3[2] = r5;
  684822:                     r5 = r4.resampling;
  684823:                     r3[3] = r5;
  684824:                     r5 = r4.numericDownsampling;
  684825:                     r3[4] = r5;
  684826:                     r5 = r4.numericDownsamplingAbs;
  684827:                     r3[5] = r5;
  684828:                     r5 = r4.categoricalDownsampling;
  684829:                     r3[6] = r5;
  684830:                     r4 = r4.upsampling;
  684831:                     r3[7] = r4;
  684832:                     r2[1] = r3;
  684833:                     return r2;
  684834: case 179:
  684835:                     r2 = {};
  684836:                     return r2;
  684837:                 }
  684838:             };
END SOURCE EXCERPT

### Match 4 (source line 1064976)

SOURCE EXCERPT
 1064971:                 _fun18360: for(var _fun18360_ip = 0; ; ) switch(_fun18360_ip) {
 1064972: case 0:
 1064973:                     r1 = a0;
 1064974:                     r4 = r1.text;
 1064975:                     r1 = r4.startsWith;
 1064976:                     r3 = 'studyName:';
 1064977:                     r1 = r1.bind(r4)(r3);
 1064978:                     r7 = r4;
 1064979:                     if(!r1) { _fun18360_ip = 43; continue _fun18360 }
 1064980: case 28:
 1064981:                     r2 = r4.replace;
 1064982:                     r1 = '';
 1064983:                     r7 = r2.bind(r4)(r3, r1);
 1064984: case 43:
 1064985:                     r5 = _closure0_slot30;
 1064986:                     r3 = r5.jsx;
 1064987:                     r4 = _closure0_slot10;
 1064988:                     r2 = r4.View;
 1064989:                     r1 = {'style': null, 'children': null};
 1064990:                     r6 = {'borderRadius': 100, 'borderWidth': 1, 'borderColor': null, 'paddingHorizontal': 12, 'paddingVertical': 5, 'marginHorizontal': 5, 'marginVertical': 3};
 1064991:                     r9 = _closure0_slot16;
 1064992:                     r8 = r9.default;
 1064993:                     r8 = r8.grey4;
 1064994:                     r6[2] = r8;
 1064995:                     r1[0] = r6;
 1064996:                     r6 = r5.jsx;
 1064997:                     r5 = r4.Text;
 1064998:                     r4 = {'style': null, 'children': null};
 1064999:                     r8 = {'color': null, 'fontFamily': null, 'fontSize': 16, 'textAlign': 'center'};
 1065000:                     r10 = r9.default;
 1065001:                     r10 = r10.grey4;
 1065002:                     r8[0] = r10;
 1065003:                     r9 = r9.default;
 1065004:                     r9 = r9.boldFont;
END SOURCE EXCERPT

### Match 5 (source line 1157463)

SOURCE EXCERPT
 1157458:                     r12 = r1.marginBottom;
 1157459:                     r8 = r1.backgroundColor;
 1157460:                     r13 = r1.borderWidth;
 1157461:                     r11 = r1.textColor;
 1157462:                     r1 = r4.startsWith;
 1157463:                     r3 = 'studyName:';
 1157464:                     r1 = r1.bind(r4)(r3);
 1157465:                     r7 = r4;
 1157466:                     if(!r1) { _fun18572_ip = 70; continue _fun18572 }
 1157467: case 55:
 1157468:                     r2 = r4.replace;
 1157469:                     r1 = '';
 1157470:                     r7 = r2.bind(r4)(r3, r1);
 1157471: case 70:
 1157472:                     r5 = _closure0_slot20;
 1157473:                     r3 = r5.jsx;
 1157474:                     r4 = _closure0_slot8;
 1157475:                     r2 = r4.View;
 1157476:                     r1 = {'style': null, 'children': null};
 1157477:                     r6 = {'borderRadius': 100, 'borderWidth': null, 'borderColor': null, 'paddingHorizontal': 10, 'paddingVertical': 3, 'marginRight': 5, 'marginBottom': null, 'backgroundColor': null};
 1157478:                     r6[1] = r13;
 1157479:                     r10 = _closure0_slot11;
 1157480:                     r13 = r10.default;
 1157481:                     r13 = r13.grey4;
 1157482:                     r6[2] = r13;
 1157483:                     r6[6] = r12;
 1157484:                     r6[7] = r8;
 1157485:                     r1[0] = r6;
 1157486:                     r6 = r5.jsx;
 1157487:                     r5 = r4.Text;
 1157488:                     r4 = {'style': null, 'children': null};
 1157489:                     r8 = {'color': null, 'fontFamily': null, 'fontSize': null, 'textAlign': 'center'};
 1157490:                     r8[0] = r11;
 1157491:                     r10 = r10.default;
END SOURCE EXCERPT

