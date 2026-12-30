# Sensor Logger Android 1.72 — Settings control setter-alias closure

**Target:** original Android APK 1.72 only
**Evidence:** checked-in Hermes pseudo-source reconstructed from the bundled HBC; exact ranges below are pseudo-source line locators, not byte offsets.
**Purpose:** reconcile zero-hit candidate setter names with callbacks used by visible local Settings controls.
**Boundary:** source-path analysis only; not a device/runtime or visual-layout test.

## Result

The zero-hit entries in the earlier setter-reference census are not, by themselves, evidence of missing controls or inert settings. Several are semantic labels or guessed API names that route to differently named state setters.

| Candidate name with zero exact hits | Actual UI callback/state API | Pseudo-source evidence |
|---|---|---|
| `setMicrophoneQuality` | `setSensorSpeed(state, ['Microphone'], mappedQuality)` | 1184322–1184385 |
| `setCameraFacing` | `setCamera(state, 'Front' | 'Rear')` | 1184422–1184464 |
| `setRecordingWorkflow` | `setWorkflow(state, 'Classic' | 'Integrated')` | 1186272–1186310 |
| `setCacheNames` | `setCachedNamesEnabled(state, enabled)` | 1186325–1186349 |
| `setStartStopTone` | `setAudioIndicator(state, enabled)` | 1185497–1185540 |
| `setIntervalToneInterval` | `setIntervalToneSeconds(state, seconds)` | 1185716–1185741 |
| `setCheckpointEnabled` | `setCheckpoint(state, enabled)` | 1185790–1185820 |
| `setCheckpointInterval` | `setCheckpointHours(state, hours)` | 1185835–1185910 |
| `setConfirmBeforeEnding` | `setConfirmEnding(state, enabled)` | 1186777–1186788 |
| `setTimestampFormat` | `setHumanReadableTimestampsFormat(state, 'UTC' | 'Local')` | 1186192–1186205 |

The generator validates each callback window for the control label and actual callback tokens. It does not infer a setter solely from a matching label.

## Control-to-setter evidence

### Microphone quality

Pseudo-source range: 1184322–1184385

~~~text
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
~~~

### Camera Type

Pseudo-source range: 1184422–1184464

~~~text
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
~~~

### Workflow

Pseudo-source range: 1186272–1186310

~~~text
 1186272:                     r28 = function(a0) { // Original name: setValue, environment: r12
 1186273:                         r2 = _closure0_slot26;
 1186274:                         r6 = r2.setWorkflow;
 1186275:                         r5 = _closure1_slot5;
 1186276:                         r7 = {};
 1186277:                         r2 = _closure0_slot36;
 1186278:                         r9 = r2.i18n;
 1186279:                         r8 = r9.t;
 1186280:                         r4 = 'settings.workflow.workflowClassic';
 1186281:                         r8 = r8.bind(r9)(r4);
 1186282:                         r4 = 'Classic';
 1186283:                         r7[8] = r4;
 1186284:                         r9 = r2.i18n;
 1186285:                         r8 = r9.t;
 1186286:                         r4 = 'settings.workflow.workflowIntegrated';
 1186287:                         r8 = r8.bind(r9)(r4);
 1186288:                         r4 = 'Integrated';
 1186289:                         r7[8] = r4;
 1186290:                         r4 = a0;
 1186291:                         r4 = r7[r4];
 1186292:                         r0 = undefined;
 1186293:                         r4 = r6.bind(r0)(r5, r4);
 1186294:                         r3 = _closure0_slot28;
 1186295:                         r5 = r3.subscriptionNag;
 1186296:                         r4 = _closure1_slot4;
 1186297:                         r12 = _closure1_slot0;
 1186298:                         r7 = r2.i18n;
 1186299:                         r6 = r7.t;
 1186300:                         r2 = 'settings.workflow.workflow';
 1186301:                         r10 = r6.bind(r7)(r2);
 1186302:                         r11 = function() { // Environment: r1
 1186303:                             r1 = _closure0_slot26;
 1186304:                             r2 = r1.setWorkflow;
 1186305:                             r1 = _closure1_slot5;
 1186306:                             r0 = undefined;
 1186307:                             r1 = r2.bind(r0)(r1, r0);
 1186308:                             return r1;
 1186309:                         };
 1186310:                         r14 = undefined;
~~~

### Cache Names

Pseudo-source range: 1186325–1186349

~~~text
 1186325:                     r25 = {'title': null, 'subtitle': null, 'value': null, 'setValue': null, 'paddingTop': 0, 'accentColor': null, 'isInStudy': null};
 1186326:                     r34 = r30.i18n;
 1186327:                     r33 = r34.t;
 1186328:                     r32 = 'settings.workflow.cacheNames';
 1186329:                     r32 = r33.bind(r34)(r32);
 1186330:                     r25[0] = r32;
 1186331:                     r33 = r30.i18n;
 1186332:                     r32 = r33.t;
 1186333:                     r30 = 'settings.workflow.cacheNamesSubtitle';
 1186334:                     r30 = r32.bind(r33)(r30);
 1186335:                     r25[1] = r30;
 1186336:                     r25[2] = r29;
 1186337:                     r29 = function(a0) { // Original name: setValue, environment: r12
 1186338:                         r1 = _closure0_slot26;
 1186339:                         r3 = r1.setCachedNamesEnabled;
 1186340:                         r2 = _closure1_slot5;
 1186341:                         r0 = undefined;
 1186342:                         r1 = a0;
 1186343:                         r1 = r3.bind(r0)(r2, r1);
 1186344:                         return r0;
 1186345:                     };
 1186346:                     r25[3] = r29;
 1186347:                     r25[5] = r11;
 1186348:                     r25[6] = r8;
 1186349:                     r25 = r28.bind(r3)(r26, r25);
~~~

### Smart Name

Pseudo-source range: 1186823–1186848

~~~text
 1186823:                     r15 = {'title': null, 'subtitle': null, 'value': null, 'setValue': null, 'paddingTop': 0, 'accentColor': null, 'isInStudy': null};
 1186824:                     r22 = r13.i18n;
 1186825:                     r21 = r22.t;
 1186826:                     r20 = 'settings.recordingMechanism.smartName';
 1186827:                     r20 = r21.bind(r22)(r20);
 1186828:                     r15[0] = r20;
 1186829:                     r22 = r13.i18n;
 1186830:                     r21 = r22.t;
 1186831:                     r20 = 'settings.recordingMechanism.smartNameSubtitle';
 1186832:                     r20 = r21.bind(r22)(r20);
 1186833:                     r15[1] = r20;
 1186834:                     r15[2] = r7;
 1186835:                     r20 = function(a0) { // Original name: setValue, environment: r12
 1186836:                         r1 = _closure0_slot26;
 1186837:                         r3 = r1.setEnableSmartName;
 1186838:                         r2 = _closure1_slot5;
 1186839:                         r0 = undefined;
 1186840:                         r1 = a0;
 1186841:                         r1 = r3.bind(r0)(r2, r1);
 1186842:                         return r0;
 1186843:                     };
 1186844:                     r15[3] = r20;
 1186845:                     r15[5] = r11;
 1186846:                     r15[6] = r8;
 1186847:                     r15 = r16.bind(r3)(r17, r15);
 1186848:                     r4[2] = r15;
~~~

### Smart Name priority

Pseudo-source range: 1186875–1186902

~~~text
 1186875:                     r17 = function(a0) { // Original name: setValue, environment: r12
 1186876:                         r2 = a0;
 1186877:                         var _closure1_slot0 = r2;
 1186878:                         r2 = _closure0_slot26;
 1186879:                         r3 = r2.setSmartNamePriority;
 1186880:                         r2 = _closure1_slot5;
 1186881:                         r5 = global;
 1186882:                         r6 = r5.Object;
 1186883:                         r5 = r6.keys;
 1186884:                         r4 = _closure0_slot85;
 1186885:                         r5 = r5.bind(r6)(r4);
 1186886:                         r4 = r5.find;
 1186887:                         r1 = function(a0) { // Environment: r1
 1186888:                             r2 = _closure0_slot85;
 1186889:                             r1 = a0;
 1186890:                             r1 = r2[r1];
 1186891:                             r2 = r1.name;
 1186892:                             r1 = _closure1_slot0;
 1186893:                             r0 = r2 === r1;
 1186894:                             return r0;
 1186895:                         };
 1186896:                         r1 = r4.bind(r5)(r1);
 1186897:                         r0 = undefined;
 1186898:                         r1 = r3.bind(r0)(r2, r1);
 1186899:                         return r0;
 1186900:                     };
 1186901:                     r7[5] = r17;
 1186902:                     r6 = r16.bind(r3)(r15, r7);
~~~

### Start/Stop Tone

Pseudo-source range: 1185497–1185540

~~~text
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
~~~

### Interval Tone enabled

Pseudo-source range: 1185603–1185647

~~~text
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
~~~

### Interval Tone type

Pseudo-source range: 1185692–1185705

~~~text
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
~~~

### Interval Tone interval

Pseudo-source range: 1185716–1185741

~~~text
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
~~~

### Checkpoint enabled

Pseudo-source range: 1185790–1185820

~~~text
 1185790:                     return r1;
 1185791: case 10280:
 1185792:                     r25 = _closure0_slot42;
 1185793:                     r4 = r25.jsxs;
 1185794:                     r2 = r25.Fragment;
 1185795:                     r1 = {'children': null};
 1185796:                     r33 = r25.jsx;
 1185797:                     r26 = _closure0_slot46;
 1185798:                     r23 = {'title': null, 'subtitle': null, 'value': null, 'setValue': null, 'accentColor': null, 'isInStudy': null};
 1185799:                     r34 = _closure0_slot36;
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
~~~

### Checkpoint hours

Pseudo-source range: 1185835–1185910

~~~text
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
~~~

### Checkpoint mode

Pseudo-source range: 1185931–1185993

~~~text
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
~~~

### Timestamp format

Pseudo-source range: 1186192–1186205

~~~text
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
~~~

### Confirm ending

Pseudo-source range: 1186777–1186788

~~~text
 1186777:                     r16 = function(a0) { // Original name: setValue, environment: r12
 1186778:                         r1 = _closure0_slot26;
 1186779:                         r3 = r1.setConfirmEnding;
 1186780:                         r2 = _closure1_slot5;
 1186781:                         r0 = undefined;
 1186782:                         r1 = a0;
 1186783:                         r1 = r3.bind(r0)(r2, r1);
 1186784:                         return r0;
 1186785:                     };
 1186786:                     r4[3] = r16;
 1186787:                     r4[4] = r11;
 1186788:                     r4[5] = r8;
~~~

## Draft-based export settings are different

The five Combined CSV settings (resampling, numericDownsampling, categoricalDownsampling, upsampling, numericDownsamplingAbs) and two Parquet settings (parquetPrecision, parquetCompression) are not seven ordinary direct state-setter callbacks. Their child screens use draft state and persist a combined preference update from beforeRemove on non-RESET removal; RESET skips that save. The existing EXPORT_PREFERENCES_AND_HANDOFF_1.72 report traces their values, defaults, converters and save boundary. The platform-provided action type on header/system/gesture back remains runtime-open.

These seven controls should not be classified as inert merely because their individual candidate names have zero direct callsites in the generic setter census.

## Interpretation limits

- Microphone quality maps Lossless/Lossy/Loudness Only to lossless/lossy/disable through generic setSensorSpeed for the Microphone key. Recording-start descriptor construction and recorder consumption are separately traced in MICROPHONE_AND_BLUETOOTH_ACTIVE_RECONFIGURATION_1.72.md.
- The Camera Type row maps Front/Rear through setCamera; it does not call a separately named setCameraFacing API.
- Start/Stop Tone preview handlers call playStartTone/playStopTone; these are distinct from the setAudioIndicator preference callback.
- Interval Tone enabled, type and seconds are separate state properties and separate callbacks. setIntervalToneInterval is not the seconds setter.
- Subscription-nag wrappers visible around some callbacks are original product gates and are excluded from the local rebuild contract.
- No claim is made here about rendered control geometry, navigation runtime action types, or the live effect of changing these values during an active recording.

## Reproducibility

- Pseudo-source lines checked: 1,552,155
- Visible control callback windows checked: 15
- Zero-hit candidate aliases resolved: 10
- Draft-based export settings independently verified: 7

**Static result:** these named local Settings callback aliases are closed. Runtime UI persistence and navigation behavior remain separate test items.
