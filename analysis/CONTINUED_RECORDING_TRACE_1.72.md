# Sensor Logger Android 1.72 — continued recording source trace

Generated from the checked-in 1.72 Hermes pseudo-source and raw HBC disassembly.
The pseudo-source is reconstructed output, not original JavaScript. Raw HBC instruction listings below are the controlling evidence.

Pseudo-source line count: 1552155

## Function marker inventory

- runRecordingStart: 1440554
- splitRecording: 1443883
- toggleRecording: 1440212, 1440365, 1444324
- checkpoint: 933604, 1174027, 1174062, 1443728
- checkpointRecording: 933604

## Enclosing component function-marker neighborhood

Nested function declarations around runRecordingStart/splitRecording; navigation only, not proof of lexical identity.

- line 1437607: r5 = function(a0, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20, a21, a22) { // Original name: gotData, environment: r6
- line 1437797: r22 = function() { // Original name: canNotifyInterruptions, environment: r0
- line 1438656: r5 = function(a0) { // Original name: getLocalISOString
- line 1438717: r5 = function(a0, a1, a2) { // Original name: findClosestLocation
- line 1438779: r5 = function(a0) { // Original name: bufferSensorDataForSparkline, environment: r6
- line 1438896: r5 = function() { // Original name: clearAllSparklineBuffers, environment: r6
- line 1438918: r9 = function() { // Original name: transformData
- line 1438987: r5 = function(a0) { // Original name: standardiseData
- line 1438996: r7 = function(a0) { // Original name: cloakData, environment: r6
- line 1439091: r7 = function(a0) { // Original name: expandDecoded
- line 1439147: r7 = function() { // Original name: usePushDropping, environment: r6
- line 1439216: r7 = function(a0, a1, a2, a3) { // Original name: httpPushData, environment: r6
- line 1439277: r6 = function(a0) { // Original name: set, environment: r5
- line 1439661: r7 = function(a0, a1, a2, a3) { // Original name: mqttPushData, environment: r6
- line 1440037: r7 = function() { // Original name: disconnectMqtt, environment: r6
- line 1440056: r7 = async function(a0, a1) { // Original name: keepAwakeOn, environment: r6
- line 1440062: r2 = function* (a0, a1) { // Original name: ?anon_0_keepAwakeOn, environment: r2
- line 1440069: r1 = function* (a0, a1) { // Original name: ?anon_0_keepAwakeOn, environment: r1
- line 1440172: r7 = function(a0) { // Original name: keepAwakeOff, environment: r6
- line 1440212: r7 = async function(a0, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13) { // Original name: toggleRecording, environment: r6
- line 1440218: r2 = function* (a0, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13) { // Original name: ?anon_0_toggleRecording, environment: r2
- line 1440249: r1 = function* (a0, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13) { // Original name: ?anon_0_toggleRecording, environment: r1
- line 1440365: r7 = async function() { // Original name: toggleRecordingStart, environment: r6
- line 1440371: r2 = function* () { // Original name: ?anon_0_toggleRecordingStart, environment: r2
- line 1440379: r1 = function* () { // Original name: ?anon_0_toggleRecordingStart, environment: r1
- line 1440554: r7 = async function(a0, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10) { // Original name: runRecordingStart, environment: r6
- line 1440560: r2 = function* (a0, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10) { // Original name: ?anon_2_runRecordingStart, environment: r1
- line 1440587: r1 = function* (a0, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10) { // Original name: ?anon_2_runRecordingStart, environment: r1
- line 1440729: r2 = function* () { // Original name: ?anon_0_, environment: r1
- line 1440734: r1 = function* () { // Original name: ?anon_0_, environment: r1
- line 1441877: r60 = function(a0, a1) { // Original name: makeDataCallback, environment: r58
- line 1442600: r60 = function() { // Original name: scheduleNext, environment: r58
- line 1442848: r59 = async function(a0) { // Original name: _loop, environment: r58
- line 1442854: r2 = function* (a0) { // Original name: ?anon_2__loop, environment: r2
- line 1442859: r1 = function* (a0) { // Original name: ?anon_2__loop, environment: r1
- line 1443538: r66 = function() { // Original name: onPress, environment: r66
- line 1443656: r7 = function() { // Original name: writePerSegmentFiles, environment: r6
- line 1443690: r7 = function(a0, a1) { // Original name: segmentTitle, environment: r6
- line 1443728: r7 = async function(a0, a1) { // Original name: checkpoint, environment: r6
- line 1443734: r2 = function* (a0, a1) { // Original name: ?anon_0_checkpoint, environment: r2
- line 1443743: r1 = function* (a0, a1) { // Original name: ?anon_0_checkpoint, environment: r1
- line 1443883: r7 = async function(a0, a1) { // Original name: splitRecording, environment: r6
- line 1443889: r2 = function* (a0, a1) { // Original name: ?anon_0_splitRecording, environment: r2
- line 1443898: r1 = function* (a0, a1) { // Original name: ?anon_0_splitRecording, environment: r1
- line 1444186: r7 = function(a0, a1, a2) { // Original name: getStreamHintBar, environment: r6
- line 1444257: r5 = function() { // Original name: onPress, environment: r4
- line 1444279: r4 = function() { // Original name: onPress, environment: r4
- line 1444324: r7 = async function(a0, a1, a2, a3, a4, a5) { // Original name: toggleRecordingEnd, environment: r6
- line 1444330: r2 = function* (a0, a1, a2, a3, a4, a5) { // Original name: ?anon_2_toggleRecordingEnd, environment: r2
- line 1444345: r1 = function* (a0, a1, a2, a3, a4, a5) { // Original name: ?anon_2_toggleRecordingEnd, environment: r1
- line 1444408: r2 = function* () { // Original name: ?anon_0_, environment: r1
- line 1444412: r1 = function* () { // Original name: ?anon_0_, environment: r1
- line 1444836: r7 = async function(a0) { // Original name: clearEmptyAndroidWatchFiles, environment: r6
- line 1444842: r2 = function* (a0) { // Original name: ?anon_2_clearEmptyAndroidWatchFiles, environment: r2
- line 1444849: r1 = function* (a0) { // Original name: ?anon_2_clearEmptyAndroidWatchFiles, environment: r1
- line 1444931: r2 = function* (a0) { // Original name: ?anon_0_, environment: r1
- line 1444937: r1 = function* (a0) { // Original name: ?anon_0_, environment: r1

### runRecordingStart occurrence 1 (source line 1440554)

~~~text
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
~~~

### splitRecording occurrence 1 (source line 1443883)

~~~text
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
 1444151: case 855:
 1444152:                             _closure1_slot9 = r4;
 1444153:                             _fun35910_ip = 68; continue _fun35910;
 1444154: case 864:
 1444155:                             r2 = r7;
 1444156:                             _closure1_slot10 = r7;
 1444157:                             throw r6;
 1444158: case 873:
 1444159:                             if(!(r3 !== r5)) { _fun35910_ip = 901; continue _fun35910 }
 1444160: case 877:
 1444161:                             if(!(r3 !== r4)) { _fun35910_ip = 889; continue _fun35910 }
 1444162: case 881:
 1444163:                             r3 = {'value': undefined, 'done': true};
 1444164:                             return r3;
 1444165: case 889:
 1444166:                             r3 = {'value': null, 'done': true};
 1444167:                             r3[0] = r0;
 1444168:                             return r3;
 1444169: case 901:
 1444170:                             throw r0;
 1444171: case 903:
 1444172:                             r0 = 3;
 1444173:                             r2 = r0;
 1444174:                             _closure1_slot10 = r0;
 1444175:                             r26 = 'Generator functions may not be called on executing generators';
 1444176:                             r0 = throwTypeError(r27);
 1444177:                         }
 1444178:                     };
 1444179:                     return r1;
 1444180:                 };
 1444181:                 r1 = this;
 1444182:                 r2 = r3.bind(r0)(r2, r1, r4);
 1444183:                 return r2;
 1444184:             };
 1444185:             var _closure0_slot153 = r7;
 1444186:             r7 = function(a0, a1, a2) { // Original name: getStreamHintBar, environment: r6
 1444187:                 _fun21617: for(var _fun21617_ip = 0; ; ) switch(_fun21617_ip) {
 1444188: case 0:
 1444189:                     r2 = a0;
 1444190:                     var _closure1_slot0 = r2;
 1444191:                     r1 = a1;
 1444192:                     var _closure1_slot1 = r1;
 1444193:                     r0 = a2;
 1444194:                     var _closure1_slot2 = r0;
 1444195:                     r5 = r2.state;
 1444196:                     r1 = 'starting';
 1444197:                     if(!(r5 !== r1)) { _fun21617_ip = 413; continue _fun21617 }
 1444198: case 46:
 1444199:                     r1 = r2.state;
 1444200:                     r5 = 'streaming';
 1444201:                     if(!(r1 === r5)) { _fun21617_ip = 74; continue _fun21617 }
 1444202: case 59:
~~~

### toggleRecording occurrence 1 (source line 1440212)

~~~text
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
~~~

### toggleRecording occurrence 2 (source line 1440365)

~~~text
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
~~~

### toggleRecording occurrence 3 (source line 1444324)

~~~text
 1444310:                     r3 = 'stream.starting';
 1444311:                     r3 = r4.bind(r5)(r3);
 1444312:                     r1[2] = r3;
 1444313:                     r2 = r2.problem;
 1444314:                     r0 = null;
 1444315:                     if(!(r2 == r0)) { _fun21617_ip = 464; continue _fun21617 }
 1444316: case 462:
 1444317:                     r2 = undefined;
 1444318: case 464:
 1444319:                     r1[3] = r2;
 1444320:                     return r1;
 1444321:                 }
 1444322:             };
 1444323:             var _closure0_slot154 = r7;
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
 1444451:                                                 r1 = r2.captureException;
 1444452:                                                 r0 = a0;
 1444453:                                                 r0 = r1.bind(r2)(r0);
 1444454:                                                 return r0;
 1444455:                                             };
 1444456:                                             r7 = r9.bind(r10)(r7);
 1444457: case 134:
 1444458:                                             r9 = _closure2_slot3;
 1444459:                                             r7 = _closure2_slot4;
 1444460:                                             r12 = _closure1_slot156;
 1444461:                                             r10 = _env_r9_slot1;
 1444462:                                             r9 = undefined;
 1444463:                                             r10 = r12.bind(r9)(r10);
 1444464:                                             r7 = _closure1_slot133;
 1444465:                                             if(!(r7 != r8)) { _fun39638_ip = 195; continue _fun39638 }
 1444466: case 169:
 1444467:                                             r10 = _closure2_slot3;
 1444468:                                             r7 = _closure2_slot4;
 1444469:                                             r10 = _env_r10_slot1;
 1444470:                                             r7 = _closure1_slot133;
 1444471:                                             r10['title'] = r7;
 1444472: case 195:
 1444473:                                             r7 = _closure2_slot4;
 1444474:                                             r7 = _closure1_slot138;
 1444475:                                             if(!(r7 > r11)) { _fun39638_ip = 243; continue _fun39638 }
 1444476: case 211:
 1444477:                                             r12 = _closure2_slot3;
 1444478:                                             r10 = _env_r12_slot1;
 1444479:                                             r13 = _closure1_slot151;
 1444480:                                             r12 = _env_r12_slot1;
 1444481:                                             r7 = r7 + r5;
 1444482:                                             r7 = r13.bind(r11)(r7, r12);
 1444483:                                             r10['title'] = r7;
 1444484: case 243:
 1444485:                                             r7 = _closure2_slot3;
 1444486:                                             r7 = _closure1_slot0;
 1444487:                                             if(!(r7 != r8)) { _fun39638_ip = 299; continue _fun39638 }
 1444488: case 255:
 1444489:                                             r7 = _closure2_slot3;
 1444490:                                             r10 = _closure1_slot1;
 1444491:                                             r12 = _closure1_slot0;
 1444492:                                             r7 = r12.info;
 1444493:                                             r7 = r7.bind(r12)();
 1444494:                                             var _closure2_slot0 = r7;
 1444495:                                             if(!(r7 == r8)) { _fun39638_ip = 289; continue _fun39638 }
 1444496: case 285:
 1444497:                                             _closure2_slot0 = r9;
 1444498: case 289:
 1444499:                                             r7 = _closure2_slot0;
 1444500:                                             r10['stream'] = r7;
 1444501: case 299:
 1444502:                                             r7 = _closure2_slot3;
 1444503:                                             r10 = _closure2_slot4;
~~~

### checkpoint occurrence 1 (source line 933604)

~~~text
  933590:             r13[1] = r12;
  933591:             r12 = 'curFileDir';
  933592:             r12 = r14.bind(r15)(r9, r12, r13);
  933593:             r15 = r4.Object;
  933594:             r14 = r15.defineProperty;
  933595:             r13 = {'enumerable': true, 'get': null};
  933596:             r12 = function() { // Original name: get, environment: r5
  933597:                 r0 = _closure0_slot19;
  933598:                 return r0;
  933599:             };
  933600:             r13[1] = r12;
  933601:             r12 = 'recordNewData';
  933602:             r12 = r14.bind(r15)(r9, r12, r13);
  933603:             r9['getRecordingMeta'] = r11;
  933604:             r11 = async function(a0) { // Original name: checkpointRecording, environment: r5
  933605:                 r0 = undefined;
  933606:                 r1 = undefined;
  933607:                 r1 = arguments;
  933608:                 r4 = r1;
  933609:                 r3 = makeAsyncIterator;
  933610:                 r2 = function* (a0) { // Original name: ?anon_2_checkpointRecording, environment: r1
  933611:                     r2 = a0;
  933612:                     var _closure1_slot0 = r2;
  933613:                     r0 = 0;
  933614:                     var _closure1_slot3 = r0;
  933615:                     var _closure1_slot4 = r0;
  933616:                     r1 = function* (a0) { // Original name: ?anon_2_checkpointRecording, environment: r1
  933617:                         _fun34603: for(var _fun34603_ip = 0; ; ) switch(_fun34603_ip) {
  933618: case 0:
  933619:                             r0 = _closure1_slot4;
  933620:                             r2 = r0;
  933621:                             r4 = 2;
  933622:                             if(!(r0 !== r4)) { _fun34603_ip = 796; continue _fun34603 }
  933623: case 20:
  933624:                             r0 = arguments[1];
  933625:                             r3 = a0;
  933626:                             r5 = r2;
  933627:                             r6 = 3;
  933628:                             if(!(r5 !== r6)) { _fun34603_ip = 763; continue _fun34603 }
  933629: case 39: // try_start_0
  933630:                             r2 = r4;
  933631:                             _closure1_slot4 = r4;
  933632:                             r7 = _closure1_slot3;
  933633:                             r10 = 0;
  933634:                             if(!(r10 !== r7)) { _fun34603_ip = 521; continue _fun34603 }
  933635: case 59:
  933636:                             r5 = 1;
  933637:                             if(!(r5 !== r7)) { _fun34603_ip = 391; continue _fun34603 }
  933638: case 69:
  933639:                             if(!(r4 !== r7)) { _fun34603_ip = 277; continue _fun34603 }
  933640: case 76:
  933641:                             if(!(r6 !== r7)) { _fun34603_ip = 238; continue _fun34603 }
  933642: case 83:
  933643:                             if(!(r3 !== r5)) { _fun34603_ip = 229; continue _fun34603 }
  933644: case 90:
  933645:                             if(!(r3 !== r4)) { _fun34603_ip = 210; continue _fun34603 }
  933646: case 94:
  933647:                             r7 = _closure1_slot1;
  933648:                             r8 = _closure1_slot2;
  933649:                             r9 = _env_r8_slot39;
  933650:                             r9 = r9.bind(r10)();
  933651:                             r11 = _env_r8_slot2;
  933652:                             r10 = r11.captureMessage;
  933653:                             r9 = {'level': 'info', 'extra': null};
  933654:                             r8 = {'duration': null};
  933655:                             r12 = _env_r7_slot2;
  933656:                             r12 = r12.duration;
  933657:                             r13 = -r12;
  933658:                             r12 = 1000;
  933659:                             r12 = r13 / r12;
  933660:                             r8[0] = r12;
  933661:                             r14 = _env_r7_slot0;
  933662:                             r15 = r8;
  933663:                             r12 = copyDataProperties(r16, r15);
  933664:                             r9[1] = r8;
  933665:                             r8 = 'Checkpoint';
  933666:                             r8 = r10.bind(r11)(r8, r9);
  933667:                             r8 = _env_r7_slot2;
  933668:                             r2 = r6;
  933669:                             _closure1_slot4 = r6;
  933670: case 198: // try_end0
  933671:                             r7 = {'value': null, 'done': true};
  933672:                             r7[0] = r8;
  933673:                             return r7;
  933674: case 210: // try_start_1
  933675:                             r2 = r6;
  933676:                             _closure1_slot4 = r6;
  933677: case 217: // try_end1
  933678:                             r7 = {'value': null, 'done': true};
  933679:                             r7[0] = r0;
  933680:                             return r7;
  933681: case 229: // try_start_2
  933682:                             r2 = r6;
  933683:                             _closure1_slot4 = r6;
  933684:                             throw r0;
  933685: case 238:
  933686:                             if(!(r3 !== r5)) { _fun34603_ip = 268; continue _fun34603 }
  933687: case 242:
  933688:                             if(!(r3 === r4)) { _fun34603_ip = 602; continue _fun34603 }
  933689: case 249:
  933690:                             r2 = r6;
  933691:                             _closure1_slot4 = r6;
  933692: case 256: // try_end2
  933693:                             r7 = {'value': null, 'done': true};
  933694:                             r7[0] = r0;
  933695:                             return r7;
  933696: case 268: // try_start_3
  933697:                             r2 = r6;
  933698:                             _closure1_slot4 = r6;
  933699:                             throw r0;
  933700: case 277:
  933701:                             if(!(r3 !== r5)) { _fun34603_ip = 382; continue _fun34603 }
  933702: case 281:
  933703:                             if(!(r3 !== r4)) { _fun34603_ip = 363; continue _fun34603 }
  933704: case 285:
  933705:                             r7 = _closure1_slot1;
  933706:                             r10 = _closure1_slot2;
  933707:                             r8 = global;
  933708:                             r9 = r8.Promise;
  933709:                             r8 = r9.all;
  933710:                             r10 = _env_r10_slot37;
  933711:                             r11 = r10.enabledSensors;
  933712:                             r10 = r11.map;
  933713:                             r7 = async function(a0) { // Environment: r7
  933714:                                 r0 = undefined;
  933715:                                 r1 = undefined;
  933716:                                 r1 = arguments;
  933717:                                 r4 = r1;
  933718:                                 r3 = makeAsyncIterator;
  933719:                                 r2 = function* (a0) { // Original name: ?anon_0_, environment: r1
  933720:                                     r2 = a0;
  933721:                                     var _closure0_slot0 = r2;
  933722:                                     r0 = 0;
  933723:                                     var _closure0_slot3 = r0;
  933724:                                     var _closure0_slot4 = r0;
  933725:                                     r1 = function* (a0) { // Original name: ?anon_0_, environment: r1
  933726:                                         _fun39557: for(var _fun39557_ip = 0; ; ) switch(_fun39557_ip) {
  933727: case 0:
  933728:                                             r0 = _closure0_slot4;
  933729:                                             r2 = r0;
  933730:                                             r4 = 2;
  933731:                                             if(!(r0 !== r4)) { _fun39557_ip = 422; continue _fun39557 }
  933732: case 20:
  933733:                                             r0 = arguments[1];
  933734:                                             r3 = a0;
  933735:                                             r5 = r2;
  933736:                                             r6 = 3;
  933737:                                             if(!(r5 !== r6)) { _fun39557_ip = 389; continue _fun39557 }
  933738: case 39: // try_start_0
  933739:                                             r2 = r4;
  933740:                                             _closure0_slot4 = r4;
  933741:                                             r5 = _closure0_slot3;
  933742:                                             r11 = 0;
  933743:                                             if(!(r11 !== r5)) { _fun39557_ip = 254; continue _fun39557 }
  933744: case 59:
  933745:                                             r5 = 1;
  933746:                                             if(!(r3 !== r5)) { _fun39557_ip = 245; continue _fun39557 }
  933747: case 69:
  933748:                                             if(!(r3 !== r4)) { _fun39557_ip = 226; continue _fun39557 }
  933749: case 76:
  933750:                                             r5 = _closure0_slot1;
  933751:                                             r7 = _closure0_slot2;
  933752:                                             r9 = _env_r12_slot26;
  933753:                                             r8 = _env_r5_slot1;
  933754:                                             r7 = undefined;
  933755:                                             r9[r8] = r7;
  933756:                                             r8 = _env_r12_slot17;
  933757:                                             r7 = _env_r5_slot1;
  933758:                                             r10 = _env_r12_slot22;
  933759:                                             r9 = _env_r5_slot1;
  933760:                                             r17 = _env_r12_slot18;
  933761:                                             r21 = _env_r12_slot16;
  933762:                                             r5 = _env_r5_slot0;
  933763:                                             r13 = r5.name;
  933764:                                             r12 = r13.replace;
  933765:                                             r15 = '';
  933766:                                             r5 = / /g;
  933767:                                             r19 = r12.bind(r13)(r5, r15);
  933768:                                             r5 = global;
  933769:                                             r5 = r5.HermesInternal;
  933770:                                             r13 = r5.concat;
  933771:                                             r18 = '.csv';
  933772:                                             r5 = '/';
  933773:                                             r24 = r15;
  933774:                                             r23 = r17;
  933775:                                             r22 = r5;
  933776:                                             r20 = r5;
  933777:                                             r5 = r25[r13](r24, r23, r22, r21, r20, r19, r18);
  933778:                                             r5 = r10.bind(r11)(r9, r5);
  933779:                                             r8[r7] = r5;
  933780:                                             r2 = r6;
  933781:                                             _closure0_slot4 = r6;
  933782: case 218: // try_end0
  933783:                                             r5 = {'value': undefined, 'done': true};
~~~

### checkpoint occurrence 2 (source line 1174027)

~~~text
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
 1174036:                     r4 = r5.t;
 1174037:                     r3 = {'value': null};
 1174038:                     r3[0] = r1;
 1174039:                     r1 = 'settings.checkpoint.hours';
 1174040:                     r1 = r4.bind(r5)(r1, r3);
 1174041:                     _fun18684_ip = 72; continue _fun18684;
 1174042: case 49:
 1174043:                     r2 = _closure0_slot36;
 1174044:                     r4 = r2.i18n;
 1174045:                     r3 = r4.t;
 1174046:                     r2 = 'settings.checkpoint.hour';
 1174047:                     r1 = r3.bind(r4)(r2);
 1174048: case 72:
 1174049:                     return r1;
 1174050:                 }
 1174051:             };
 1174052:             var _closure0_slot69 = r2;
 1174053:             r2 = function() { // Original name: getCheckpointIntervalOptions, environment: r3
 1174054:                 r1 = _closure0_slot26;
 1174055:                 r2 = r1.CHECKPOINT_HOUR_PRESETS;
 1174056:                 r1 = r2.map;
 1174057:                 r0 = _closure0_slot69;
 1174058:                 r0 = r1.bind(r2)(r0);
 1174059:                 return r0;
 1174060:             };
 1174061:             var _closure0_slot70 = r2;
 1174062:             r2 = function(a0) { // Original name: checkpointModeLabel, environment: r3
 1174063:                 _fun18686: for(var _fun18686_ip = 0; ; ) switch(_fun18686_ip) {
 1174064: case 0:
 1174065:                     r2 = 'Time of Day';
 1174066:                     r0 = a0;
 1174067:                     if(!(r0 !== r2)) { _fun18686_ip = 39; continue _fun18686 }
 1174068: case 14:
 1174069:                     r0 = _closure0_slot36;
 1174070:                     r3 = r0.i18n;
 1174071:                     r2 = r3.t;
 1174072:                     r0 = 'settings.checkpoint.modeRelative';
 1174073:                     r0 = r2.bind(r3)(r0);
 1174074:                     _fun18686_ip = 62; continue _fun18686;
 1174075: case 39:
 1174076:                     r1 = _closure0_slot36;
 1174077:                     r3 = r1.i18n;
 1174078:                     r2 = r3.t;
 1174079:                     r1 = 'settings.checkpoint.modeTimeOfDay';
 1174080:                     r0 = r2.bind(r3)(r1);
 1174081: case 62:
 1174082:                     return r0;
 1174083:                 }
 1174084:             };
 1174085:             var _closure0_slot71 = r2;
 1174086:             r2 = function() { // Original name: getCheckpointModeOptions, environment: r3
 1174087:                 r1 = _closure0_slot26;
 1174088:                 r2 = r1.CHECKPOINT_MODES;
 1174089:                 r1 = r2.map;
 1174090:                 r0 = _closure0_slot71;
 1174091:                 r0 = r1.bind(r2)(r0);
 1174092:                 return r0;
 1174093:             };
 1174094:             var _closure0_slot72 = r2;
 1174095:             r2 = function() { // Original name: getWorkflowOptions, environment: r3
 1174096:                 r1 = _closure0_slot36;
 1174097:                 r3 = r1.i18n;
 1174098:                 r2 = r3.t;
 1174099:                 r0 = 'settings.workflow.workflowClassic';
 1174100:                 r2 = r2.bind(r3)(r0);
 1174101:                 r0 = new Array(2);
 1174102:                 r0[0] = r2;
 1174103:                 r3 = r1.i18n;
 1174104:                 r2 = r3.t;
 1174105:                 r1 = 'settings.workflow.workflowIntegrated';
 1174106:                 r1 = r2.bind(r3)(r1);
 1174107:                 r0[1] = r1;
 1174108:                 return r0;
 1174109:             };
 1174110:             var _closure0_slot73 = r2;
 1174111:             r2 = function() { // Original name: getWorkflowValMap, environment: r3
 1174112:                 r0 = {'Classic': null, 'Integrated': null};
 1174113:                 r1 = _closure0_slot36;
 1174114:                 r4 = r1.i18n;
 1174115:                 r3 = r4.t;
 1174116:                 r2 = 'settings.workflow.workflowClassic';
 1174117:                 r2 = r3.bind(r4)(r2);
 1174118:                 r0[0] = r2;
 1174119:                 r3 = r1.i18n;
 1174120:                 r2 = r3.t;
 1174121:                 r1 = 'settings.workflow.workflowIntegrated';
 1174122:                 r1 = r2.bind(r3)(r1);
 1174123:                 r0[1] = r1;
 1174124:                 return r0;
 1174125:             };
 1174126:             var _closure0_slot74 = r2;
 1174127:             r2 = function() { // Original name: getCameraTypeOptions, environment: r3
 1174128:                 r1 = _closure0_slot36;
 1174129:                 r3 = r1.i18n;
 1174130:                 r2 = r3.t;
 1174131:                 r0 = 'settings.camera.cameraTypeFront';
 1174132:                 r2 = r2.bind(r3)(r0);
 1174133:                 r0 = new Array(2);
 1174134:                 r0[0] = r2;
 1174135:                 r3 = r1.i18n;
 1174136:                 r2 = r3.t;
 1174137:                 r1 = 'settings.camera.cameraTypeRear';
 1174138:                 r1 = r2.bind(r3)(r1);
 1174139:                 r0[1] = r1;
 1174140:                 return r0;
 1174141:             };
 1174142:             var _closure0_slot75 = r2;
 1174143:             r2 = function() { // Original name: getCameraTypeValMap, environment: r3
 1174144:                 r0 = {'Front': null, 'Rear': null};
 1174145:                 r1 = _closure0_slot36;
 1174146:                 r4 = r1.i18n;
 1174147:                 r3 = r4.t;
 1174148:                 r2 = 'settings.camera.cameraTypeFront';
 1174149:                 r2 = r3.bind(r4)(r2);
 1174150:                 r0[0] = r2;
 1174151:                 r3 = r1.i18n;
 1174152:                 r2 = r3.t;
 1174153:                 r1 = 'settings.camera.cameraTypeRear';
 1174154:                 r1 = r2.bind(r3)(r1);
 1174155:                 r0[1] = r1;
 1174156:                 return r0;
 1174157:             };
 1174158:             var _closure0_slot76 = r2;
 1174159:             r2 = function() { // Original name: getCameraFlashOptions, environment: r3
 1174160:                 r1 = _closure0_slot36;
 1174161:                 r3 = r1.i18n;
 1174162:                 r2 = r3.t;
 1174163:                 r0 = 'settings.camera.cameraFlashOn';
 1174164:                 r2 = r2.bind(r3)(r0);
 1174165:                 r0 = new Array(3);
 1174166:                 r0[0] = r2;
 1174167:                 r4 = r1.i18n;
 1174168:                 r3 = r4.t;
 1174169:                 r2 = 'settings.camera.cameraFlashOff';
 1174170:                 r2 = r3.bind(r4)(r2);
 1174171:                 r0[1] = r2;
 1174172:                 r3 = r1.i18n;
 1174173:                 r2 = r3.t;
 1174174:                 r1 = 'settings.camera.cameraFlashAuto';
 1174175:                 r1 = r2.bind(r3)(r1);
 1174176:                 r0[2] = r1;
 1174177:                 return r0;
 1174178:             };
 1174179:             var _closure0_slot77 = r2;
 1174180:             r2 = function() { // Original name: getCameraFlashValMap, environment: r3
 1174181:                 r0 = {'On': null, 'Off': null, 'Auto': null};
 1174182:                 r1 = _closure0_slot36;
 1174183:                 r4 = r1.i18n;
 1174184:                 r3 = r4.t;
 1174185:                 r2 = 'settings.camera.cameraFlashOn';
 1174186:                 r2 = r3.bind(r4)(r2);
 1174187:                 r0[0] = r2;
 1174188:                 r4 = r1.i18n;
 1174189:                 r3 = r4.t;
 1174190:                 r2 = 'settings.camera.cameraFlashOff';
 1174191:                 r2 = r3.bind(r4)(r2);
 1174192:                 r0[1] = r2;
 1174193:                 r3 = r1.i18n;
 1174194:                 r2 = r3.t;
 1174195:                 r1 = 'settings.camera.cameraFlashAuto';
 1174196:                 r1 = r2.bind(r3)(r1);
 1174197:                 r0[2] = r1;
 1174198:                 return r0;
 1174199:             };
 1174200:             var _closure0_slot78 = r2;
 1174201:             r2 = function() { // Original name: getImageQualityOptions, environment: r3
 1174202:                 r1 = _closure0_slot36;
 1174203:                 r3 = r1.i18n;
 1174204:                 r2 = r3.t;
 1174205:                 r0 = 'settings.camera.imageQualityLowest';
 1174206:                 r2 = r2.bind(r3)(r0);
~~~

### checkpoint occurrence 3 (source line 1174062)

~~~text
 1174048: case 72:
 1174049:                     return r1;
 1174050:                 }
 1174051:             };
 1174052:             var _closure0_slot69 = r2;
 1174053:             r2 = function() { // Original name: getCheckpointIntervalOptions, environment: r3
 1174054:                 r1 = _closure0_slot26;
 1174055:                 r2 = r1.CHECKPOINT_HOUR_PRESETS;
 1174056:                 r1 = r2.map;
 1174057:                 r0 = _closure0_slot69;
 1174058:                 r0 = r1.bind(r2)(r0);
 1174059:                 return r0;
 1174060:             };
 1174061:             var _closure0_slot70 = r2;
 1174062:             r2 = function(a0) { // Original name: checkpointModeLabel, environment: r3
 1174063:                 _fun18686: for(var _fun18686_ip = 0; ; ) switch(_fun18686_ip) {
 1174064: case 0:
 1174065:                     r2 = 'Time of Day';
 1174066:                     r0 = a0;
 1174067:                     if(!(r0 !== r2)) { _fun18686_ip = 39; continue _fun18686 }
 1174068: case 14:
 1174069:                     r0 = _closure0_slot36;
 1174070:                     r3 = r0.i18n;
 1174071:                     r2 = r3.t;
 1174072:                     r0 = 'settings.checkpoint.modeRelative';
 1174073:                     r0 = r2.bind(r3)(r0);
 1174074:                     _fun18686_ip = 62; continue _fun18686;
 1174075: case 39:
 1174076:                     r1 = _closure0_slot36;
 1174077:                     r3 = r1.i18n;
 1174078:                     r2 = r3.t;
 1174079:                     r1 = 'settings.checkpoint.modeTimeOfDay';
 1174080:                     r0 = r2.bind(r3)(r1);
 1174081: case 62:
 1174082:                     return r0;
 1174083:                 }
 1174084:             };
 1174085:             var _closure0_slot71 = r2;
 1174086:             r2 = function() { // Original name: getCheckpointModeOptions, environment: r3
 1174087:                 r1 = _closure0_slot26;
 1174088:                 r2 = r1.CHECKPOINT_MODES;
 1174089:                 r1 = r2.map;
 1174090:                 r0 = _closure0_slot71;
 1174091:                 r0 = r1.bind(r2)(r0);
 1174092:                 return r0;
 1174093:             };
 1174094:             var _closure0_slot72 = r2;
 1174095:             r2 = function() { // Original name: getWorkflowOptions, environment: r3
 1174096:                 r1 = _closure0_slot36;
 1174097:                 r3 = r1.i18n;
 1174098:                 r2 = r3.t;
 1174099:                 r0 = 'settings.workflow.workflowClassic';
 1174100:                 r2 = r2.bind(r3)(r0);
 1174101:                 r0 = new Array(2);
 1174102:                 r0[0] = r2;
 1174103:                 r3 = r1.i18n;
 1174104:                 r2 = r3.t;
 1174105:                 r1 = 'settings.workflow.workflowIntegrated';
 1174106:                 r1 = r2.bind(r3)(r1);
 1174107:                 r0[1] = r1;
 1174108:                 return r0;
 1174109:             };
 1174110:             var _closure0_slot73 = r2;
 1174111:             r2 = function() { // Original name: getWorkflowValMap, environment: r3
 1174112:                 r0 = {'Classic': null, 'Integrated': null};
 1174113:                 r1 = _closure0_slot36;
 1174114:                 r4 = r1.i18n;
 1174115:                 r3 = r4.t;
 1174116:                 r2 = 'settings.workflow.workflowClassic';
 1174117:                 r2 = r3.bind(r4)(r2);
 1174118:                 r0[0] = r2;
 1174119:                 r3 = r1.i18n;
 1174120:                 r2 = r3.t;
 1174121:                 r1 = 'settings.workflow.workflowIntegrated';
 1174122:                 r1 = r2.bind(r3)(r1);
 1174123:                 r0[1] = r1;
 1174124:                 return r0;
 1174125:             };
 1174126:             var _closure0_slot74 = r2;
 1174127:             r2 = function() { // Original name: getCameraTypeOptions, environment: r3
 1174128:                 r1 = _closure0_slot36;
 1174129:                 r3 = r1.i18n;
 1174130:                 r2 = r3.t;
 1174131:                 r0 = 'settings.camera.cameraTypeFront';
 1174132:                 r2 = r2.bind(r3)(r0);
 1174133:                 r0 = new Array(2);
 1174134:                 r0[0] = r2;
 1174135:                 r3 = r1.i18n;
 1174136:                 r2 = r3.t;
 1174137:                 r1 = 'settings.camera.cameraTypeRear';
 1174138:                 r1 = r2.bind(r3)(r1);
 1174139:                 r0[1] = r1;
 1174140:                 return r0;
 1174141:             };
 1174142:             var _closure0_slot75 = r2;
 1174143:             r2 = function() { // Original name: getCameraTypeValMap, environment: r3
 1174144:                 r0 = {'Front': null, 'Rear': null};
 1174145:                 r1 = _closure0_slot36;
 1174146:                 r4 = r1.i18n;
 1174147:                 r3 = r4.t;
 1174148:                 r2 = 'settings.camera.cameraTypeFront';
 1174149:                 r2 = r3.bind(r4)(r2);
 1174150:                 r0[0] = r2;
 1174151:                 r3 = r1.i18n;
 1174152:                 r2 = r3.t;
 1174153:                 r1 = 'settings.camera.cameraTypeRear';
 1174154:                 r1 = r2.bind(r3)(r1);
 1174155:                 r0[1] = r1;
 1174156:                 return r0;
 1174157:             };
 1174158:             var _closure0_slot76 = r2;
 1174159:             r2 = function() { // Original name: getCameraFlashOptions, environment: r3
 1174160:                 r1 = _closure0_slot36;
 1174161:                 r3 = r1.i18n;
 1174162:                 r2 = r3.t;
 1174163:                 r0 = 'settings.camera.cameraFlashOn';
 1174164:                 r2 = r2.bind(r3)(r0);
 1174165:                 r0 = new Array(3);
 1174166:                 r0[0] = r2;
 1174167:                 r4 = r1.i18n;
 1174168:                 r3 = r4.t;
 1174169:                 r2 = 'settings.camera.cameraFlashOff';
 1174170:                 r2 = r3.bind(r4)(r2);
 1174171:                 r0[1] = r2;
 1174172:                 r3 = r1.i18n;
 1174173:                 r2 = r3.t;
 1174174:                 r1 = 'settings.camera.cameraFlashAuto';
 1174175:                 r1 = r2.bind(r3)(r1);
 1174176:                 r0[2] = r1;
 1174177:                 return r0;
 1174178:             };
 1174179:             var _closure0_slot77 = r2;
 1174180:             r2 = function() { // Original name: getCameraFlashValMap, environment: r3
 1174181:                 r0 = {'On': null, 'Off': null, 'Auto': null};
 1174182:                 r1 = _closure0_slot36;
 1174183:                 r4 = r1.i18n;
 1174184:                 r3 = r4.t;
 1174185:                 r2 = 'settings.camera.cameraFlashOn';
 1174186:                 r2 = r3.bind(r4)(r2);
 1174187:                 r0[0] = r2;
 1174188:                 r4 = r1.i18n;
 1174189:                 r3 = r4.t;
 1174190:                 r2 = 'settings.camera.cameraFlashOff';
 1174191:                 r2 = r3.bind(r4)(r2);
 1174192:                 r0[1] = r2;
 1174193:                 r3 = r1.i18n;
 1174194:                 r2 = r3.t;
 1174195:                 r1 = 'settings.camera.cameraFlashAuto';
 1174196:                 r1 = r2.bind(r3)(r1);
 1174197:                 r0[2] = r1;
 1174198:                 return r0;
 1174199:             };
 1174200:             var _closure0_slot78 = r2;
 1174201:             r2 = function() { // Original name: getImageQualityOptions, environment: r3
 1174202:                 r1 = _closure0_slot36;
 1174203:                 r3 = r1.i18n;
 1174204:                 r2 = r3.t;
 1174205:                 r0 = 'settings.camera.imageQualityLowest';
 1174206:                 r2 = r2.bind(r3)(r0);
 1174207:                 r0 = new Array(4);
 1174208:                 r0[0] = r2;
 1174209:                 r4 = r1.i18n;
 1174210:                 r3 = r4.t;
 1174211:                 r2 = 'settings.camera.imageQualityLow';
 1174212:                 r2 = r3.bind(r4)(r2);
 1174213:                 r0[1] = r2;
 1174214:                 r4 = r1.i18n;
 1174215:                 r3 = r4.t;
 1174216:                 r2 = 'settings.camera.imageQualityMedium';
 1174217:                 r2 = r3.bind(r4)(r2);
 1174218:                 r0[2] = r2;
 1174219:                 r3 = r1.i18n;
 1174220:                 r2 = r3.t;
 1174221:                 r1 = 'settings.camera.imageQualityHigh';
 1174222:                 r1 = r2.bind(r3)(r1);
 1174223:                 r0[3] = r1;
 1174224:                 return r0;
 1174225:             };
 1174226:             var _closure0_slot79 = r2;
 1174227:             r2 = function() { // Original name: getImageQualityValMap, environment: r3
 1174228:                 r0 = {'Lowest': null, 'Low': null, 'Medium': null, 'High': null};
 1174229:                 r1 = _closure0_slot36;
 1174230:                 r4 = r1.i18n;
 1174231:                 r3 = r4.t;
 1174232:                 r2 = 'settings.camera.imageQualityLowest';
 1174233:                 r2 = r3.bind(r4)(r2);
 1174234:                 r0[0] = r2;
 1174235:                 r4 = r1.i18n;
 1174236:                 r3 = r4.t;
 1174237:                 r2 = 'settings.camera.imageQualityLow';
 1174238:                 r2 = r3.bind(r4)(r2);
 1174239:                 r0[1] = r2;
 1174240:                 r4 = r1.i18n;
 1174241:                 r3 = r4.t;
~~~

### checkpointRecording occurrence 1 (source line 933604)

~~~text
  933590:             r13[1] = r12;
  933591:             r12 = 'curFileDir';
  933592:             r12 = r14.bind(r15)(r9, r12, r13);
  933593:             r15 = r4.Object;
  933594:             r14 = r15.defineProperty;
  933595:             r13 = {'enumerable': true, 'get': null};
  933596:             r12 = function() { // Original name: get, environment: r5
  933597:                 r0 = _closure0_slot19;
  933598:                 return r0;
  933599:             };
  933600:             r13[1] = r12;
  933601:             r12 = 'recordNewData';
  933602:             r12 = r14.bind(r15)(r9, r12, r13);
  933603:             r9['getRecordingMeta'] = r11;
  933604:             r11 = async function(a0) { // Original name: checkpointRecording, environment: r5
  933605:                 r0 = undefined;
  933606:                 r1 = undefined;
  933607:                 r1 = arguments;
  933608:                 r4 = r1;
  933609:                 r3 = makeAsyncIterator;
  933610:                 r2 = function* (a0) { // Original name: ?anon_2_checkpointRecording, environment: r1
  933611:                     r2 = a0;
  933612:                     var _closure1_slot0 = r2;
  933613:                     r0 = 0;
  933614:                     var _closure1_slot3 = r0;
  933615:                     var _closure1_slot4 = r0;
  933616:                     r1 = function* (a0) { // Original name: ?anon_2_checkpointRecording, environment: r1
  933617:                         _fun34603: for(var _fun34603_ip = 0; ; ) switch(_fun34603_ip) {
  933618: case 0:
  933619:                             r0 = _closure1_slot4;
  933620:                             r2 = r0;
  933621:                             r4 = 2;
  933622:                             if(!(r0 !== r4)) { _fun34603_ip = 796; continue _fun34603 }
  933623: case 20:
  933624:                             r0 = arguments[1];
  933625:                             r3 = a0;
  933626:                             r5 = r2;
  933627:                             r6 = 3;
  933628:                             if(!(r5 !== r6)) { _fun34603_ip = 763; continue _fun34603 }
  933629: case 39: // try_start_0
  933630:                             r2 = r4;
  933631:                             _closure1_slot4 = r4;
  933632:                             r7 = _closure1_slot3;
  933633:                             r10 = 0;
  933634:                             if(!(r10 !== r7)) { _fun34603_ip = 521; continue _fun34603 }
  933635: case 59:
  933636:                             r5 = 1;
  933637:                             if(!(r5 !== r7)) { _fun34603_ip = 391; continue _fun34603 }
  933638: case 69:
  933639:                             if(!(r4 !== r7)) { _fun34603_ip = 277; continue _fun34603 }
  933640: case 76:
  933641:                             if(!(r6 !== r7)) { _fun34603_ip = 238; continue _fun34603 }
  933642: case 83:
  933643:                             if(!(r3 !== r5)) { _fun34603_ip = 229; continue _fun34603 }
  933644: case 90:
  933645:                             if(!(r3 !== r4)) { _fun34603_ip = 210; continue _fun34603 }
  933646: case 94:
  933647:                             r7 = _closure1_slot1;
  933648:                             r8 = _closure1_slot2;
  933649:                             r9 = _env_r8_slot39;
  933650:                             r9 = r9.bind(r10)();
  933651:                             r11 = _env_r8_slot2;
  933652:                             r10 = r11.captureMessage;
  933653:                             r9 = {'level': 'info', 'extra': null};
  933654:                             r8 = {'duration': null};
  933655:                             r12 = _env_r7_slot2;
  933656:                             r12 = r12.duration;
  933657:                             r13 = -r12;
  933658:                             r12 = 1000;
  933659:                             r12 = r13 / r12;
  933660:                             r8[0] = r12;
  933661:                             r14 = _env_r7_slot0;
  933662:                             r15 = r8;
  933663:                             r12 = copyDataProperties(r16, r15);
  933664:                             r9[1] = r8;
  933665:                             r8 = 'Checkpoint';
  933666:                             r8 = r10.bind(r11)(r8, r9);
  933667:                             r8 = _env_r7_slot2;
  933668:                             r2 = r6;
  933669:                             _closure1_slot4 = r6;
  933670: case 198: // try_end0
  933671:                             r7 = {'value': null, 'done': true};
  933672:                             r7[0] = r8;
  933673:                             return r7;
  933674: case 210: // try_start_1
  933675:                             r2 = r6;
  933676:                             _closure1_slot4 = r6;
  933677: case 217: // try_end1
  933678:                             r7 = {'value': null, 'done': true};
  933679:                             r7[0] = r0;
  933680:                             return r7;
  933681: case 229: // try_start_2
  933682:                             r2 = r6;
  933683:                             _closure1_slot4 = r6;
  933684:                             throw r0;
  933685: case 238:
  933686:                             if(!(r3 !== r5)) { _fun34603_ip = 268; continue _fun34603 }
  933687: case 242:
  933688:                             if(!(r3 === r4)) { _fun34603_ip = 602; continue _fun34603 }
  933689: case 249:
  933690:                             r2 = r6;
  933691:                             _closure1_slot4 = r6;
  933692: case 256: // try_end2
  933693:                             r7 = {'value': null, 'done': true};
  933694:                             r7[0] = r0;
  933695:                             return r7;
  933696: case 268: // try_start_3
  933697:                             r2 = r6;
  933698:                             _closure1_slot4 = r6;
  933699:                             throw r0;
  933700: case 277:
  933701:                             if(!(r3 !== r5)) { _fun34603_ip = 382; continue _fun34603 }
  933702: case 281:
  933703:                             if(!(r3 !== r4)) { _fun34603_ip = 363; continue _fun34603 }
  933704: case 285:
  933705:                             r7 = _closure1_slot1;
  933706:                             r10 = _closure1_slot2;
  933707:                             r8 = global;
  933708:                             r9 = r8.Promise;
  933709:                             r8 = r9.all;
  933710:                             r10 = _env_r10_slot37;
  933711:                             r11 = r10.enabledSensors;
  933712:                             r10 = r11.map;
  933713:                             r7 = async function(a0) { // Environment: r7
  933714:                                 r0 = undefined;
  933715:                                 r1 = undefined;
  933716:                                 r1 = arguments;
  933717:                                 r4 = r1;
  933718:                                 r3 = makeAsyncIterator;
  933719:                                 r2 = function* (a0) { // Original name: ?anon_0_, environment: r1
  933720:                                     r2 = a0;
  933721:                                     var _closure0_slot0 = r2;
  933722:                                     r0 = 0;
  933723:                                     var _closure0_slot3 = r0;
  933724:                                     var _closure0_slot4 = r0;
  933725:                                     r1 = function* (a0) { // Original name: ?anon_0_, environment: r1
  933726:                                         _fun39557: for(var _fun39557_ip = 0; ; ) switch(_fun39557_ip) {
  933727: case 0:
  933728:                                             r0 = _closure0_slot4;
  933729:                                             r2 = r0;
  933730:                                             r4 = 2;
  933731:                                             if(!(r0 !== r4)) { _fun39557_ip = 422; continue _fun39557 }
  933732: case 20:
  933733:                                             r0 = arguments[1];
  933734:                                             r3 = a0;
  933735:                                             r5 = r2;
  933736:                                             r6 = 3;
  933737:                                             if(!(r5 !== r6)) { _fun39557_ip = 389; continue _fun39557 }
  933738: case 39: // try_start_0
  933739:                                             r2 = r4;
  933740:                                             _closure0_slot4 = r4;
  933741:                                             r5 = _closure0_slot3;
  933742:                                             r11 = 0;
  933743:                                             if(!(r11 !== r5)) { _fun39557_ip = 254; continue _fun39557 }
  933744: case 59:
  933745:                                             r5 = 1;
  933746:                                             if(!(r3 !== r5)) { _fun39557_ip = 245; continue _fun39557 }
  933747: case 69:
  933748:                                             if(!(r3 !== r4)) { _fun39557_ip = 226; continue _fun39557 }
  933749: case 76:
  933750:                                             r5 = _closure0_slot1;
  933751:                                             r7 = _closure0_slot2;
  933752:                                             r9 = _env_r12_slot26;
  933753:                                             r8 = _env_r5_slot1;
  933754:                                             r7 = undefined;
  933755:                                             r9[r8] = r7;
  933756:                                             r8 = _env_r12_slot17;
  933757:                                             r7 = _env_r5_slot1;
  933758:                                             r10 = _env_r12_slot22;
  933759:                                             r9 = _env_r5_slot1;
  933760:                                             r17 = _env_r12_slot18;
  933761:                                             r21 = _env_r12_slot16;
  933762:                                             r5 = _env_r5_slot0;
  933763:                                             r13 = r5.name;
  933764:                                             r12 = r13.replace;
  933765:                                             r15 = '';
  933766:                                             r5 = / /g;
  933767:                                             r19 = r12.bind(r13)(r5, r15);
  933768:                                             r5 = global;
  933769:                                             r5 = r5.HermesInternal;
  933770:                                             r13 = r5.concat;
  933771:                                             r18 = '.csv';
  933772:                                             r5 = '/';
  933773:                                             r24 = r15;
  933774:                                             r23 = r17;
  933775:                                             r22 = r5;
  933776:                                             r20 = r5;
  933777:                                             r5 = r25[r13](r24, r23, r22, r21, r20, r19, r18);
  933778:                                             r5 = r10.bind(r11)(r9, r5);
  933779:                                             r8[r7] = r5;
  933780:                                             r2 = r6;
  933781:                                             _closure0_slot4 = r6;
  933782: case 218: // try_end0
  933783:                                             r5 = {'value': undefined, 'done': true};
  933784:                                             return r5;
  933785: case 226: // try_start_1
  933786:                                             r2 = r6;
  933787:                                             _closure0_slot4 = r6;
  933788: case 233: // try_end1
  933789:                                             r5 = {'value': null, 'done': true};
  933790:                                             r5[0] = r0;
  933791:                                             return r5;
  933792: case 245: // try_start_2
  933793:                                             r2 = r6;
  933794:                                             _closure0_slot4 = r6;
  933795:                                             throw r0;
  933796: case 254:
  933797:                                             var _closure0_slot2 = r5;
  933798:                                             var _closure0_slot1 = r8;
  933799:                                             r7 = _closure0_slot0;
  933800:                                             var _closure1_slot0 = r7;
  933801:                                             r9 = undefined;
  933802:                                             var _closure1_slot1 = r9;
  933803:                                             r10 = r7.name;
  933804:                                             r7 = r10.toLowerCase;
  933805:                                             r7 = r7.bind(r10)();
  933806:                                             _closure1_slot1 = r7;
  933807:                                             r8 = _env_r5_slot17;
  933808:                                             r8 = r8[r7];
  933809:                                             if(!(r8 !== r9)) { _fun39557_ip = 363; continue _fun39557 }
  933810: case 319:
  933811:                                             r5 = _env_r5_slot17;
  933812:                                             r7 = r5[r7];
  933813:                                             r5 = r7.close;
  933814:                                             r7 = r5.bind(r7)();
  933815:                                             r5 = 1;
  933816:                                             _closure0_slot3 = r5;
  933817:                                             r2 = r5;
  933818:                                             _closure0_slot4 = r5;
  933819: case 351: // try_end2
  933820:                                             r5 = {'value': null, 'done': false};
  933821:                                             r5[0] = r7;
  933822:                                             return r5;
  933823: case 363: // try_start_3
  933824:                                             r2 = r6;
  933825:                                             _closure0_slot4 = r6;
  933826: case 370: // try_end3
  933827:                                             r5 = {'value': undefined, 'done': true};
  933828:                                             return r5;
  933829: case 378: // catch_target0 // catch_target1 // catch_target2 // catch_target3
  933830:                                             CatchBlockStart(arg_register=5);
  933831:                                             r2 = r6;
  933832:                                             _closure0_slot4 = r6;
  933833:                                             throw r5;
  933834: case 389:
  933835:                                             r5 = 1;
  933836:                                             if(!(r3 !== r5)) { _fun39557_ip = 420; continue _fun39557 }
  933837: case 396:
  933838:                                             if(!(r3 !== r4)) { _fun39557_ip = 408; continue _fun39557 }
  933839: case 400:
  933840:                                             r3 = {'value': undefined, 'done': true};
  933841:                                             return r3;
  933842: case 408:
  933843:                                             r3 = {'value': null, 'done': true};
  933844:                                             r3[0] = r0;
  933845:                                             return r3;
  933846: case 420:
  933847:                                             throw r0;
  933848: case 422:
  933849:                                             r0 = 3;
  933850:                                             r2 = r0;
  933851:                                             _closure0_slot4 = r0;
  933852:                                             r23 = 'Generator functions may not be called on executing generators';
  933853:                                             r0 = throwTypeError(r24);
  933854:                                         }
  933855:                                     };
  933856:                                     return r1;
  933857:                                 };
  933858:                                 r1 = this;
  933859:                                 r1 = r3.bind(r0)(r2, r1, r4);
  933860:                                 return r1;
  933861:                             };
  933862:                             r7 = r10.bind(r11)(r7);
  933863:                             r8 = r8.bind(r9)(r7);
  933864:                             r7 = 4;
  933865:                             _closure1_slot3 = r7;
  933866:                             r2 = r5;
  933867:                             _closure1_slot4 = r5;
  933868: case 351: // try_end3
  933869:                             r7 = {'value': null, 'done': false};
  933870:                             r7[0] = r8;
  933871:                             return r7;
  933872: case 363: // try_start_4
  933873:                             r2 = r6;
  933874:                             _closure1_slot4 = r6;
  933875: case 370: // try_end4
  933876:                             r7 = {'value': null, 'done': true};
  933877:                             r7[0] = r0;
  933878:                             return r7;
  933879: case 382: // try_start_5
  933880:                             r2 = r6;
  933881:                             _closure1_slot4 = r6;
  933882:                             throw r0;
  933883: case 391:
  933884:                             if(!(r3 !== r5)) { _fun34603_ip = 512; continue _fun34603 }
  933885: case 395:
  933886:                             if(!(r3 !== r4)) { _fun34603_ip = 493; continue _fun34603 }
  933887: case 399:
  933888:                             r7 = _closure1_slot1;
  933889:                             r8 = _closure1_slot2;
  933890:                             r8 = _env_r8_slot37;
  933891:                             r11 = r8.enabledSensors;
  933892:                             r10 = r11.find;
  933893:                             r9 = undefined;
  933894:                             r8 = function(a0) {
  933895:                                 r1 = a0;
  933896:                                 r2 = r1.name;
  933897:                                 r1 = 'Microphone';
  933898:                                 r0 = r2 === r1;
  933899:                                 return r0;
  933900:                             };
  933901:                             r8 = r10.bind(r11)(r8);
  933902:                             _env_r7_slot1 = r8;
  933903:                             r7 = _env_r7_slot1;
  933904:                             if(!(r7 !== r9)) { _fun34603_ip = 602; continue _fun34603 }
  933905: case 449:
  933906:                             r7 = _closure1_slot1;
  933907:                             r8 = _closure1_slot2;
  933908:                             r8 = _env_r8_slot34;
  933909:                             r7 = _env_r7_slot1;
  933910:                             r7 = r8.bind(r9)(r7);
  933911:                             _closure1_slot3 = r6;
  933912:                             r2 = r5;
  933913:                             _closure1_slot4 = r5;
  933914: case 481: // try_end5
  933915:                             r5 = {'value': null, 'done': false};
  933916:                             r5[0] = r7;
  933917:                             return r5;
  933918: case 493: // try_start_6
  933919:                             r2 = r6;
  933920:                             _closure1_slot4 = r6;
  933921: case 500: // try_end6
  933922:                             r5 = {'value': null, 'done': true};
  933923:                             r5[0] = r0;
  933924:                             return r5;
  933925: case 512: // try_start_7
  933926:                             r2 = r6;
  933927:                             _closure1_slot4 = r6;
  933928:                             throw r0;
  933929: case 521:
  933930:                             r5 = 1;
  933931:                             if(!(r3 !== r5)) { _fun34603_ip = 743; continue _fun34603 }
  933932: case 531:
  933933:                             if(!(r3 !== r4)) { _fun34603_ip = 724; continue _fun34603 }
  933934: case 538:
  933935:                             var _closure1_slot2 = r7;
  933936:                             var _closure1_slot1 = r8;
  933937:                             r9 = _closure1_slot0;
  933938:                             var _closure1_slot0 = r9;
  933939:                             r9 = undefined;
  933940:                             var _closure1_slot1 = r9;
  933941:                             var _closure1_slot2 = r9;
  933942:                             r8 = _closure0_slot14;
  933943:                             r10 = null;
  933944:                             if(!(r8 != r10)) { _fun34603_ip = 602; continue _fun34603 }
  933945: case 584:
  933946:                             r11 = _closure0_slot14;
  933947:                             r8 = r11.getURI;
  933948:                             r8 = r8.bind(r11)();
  933949:                             if(!(r8 == r10)) { _fun34603_ip = 686; continue _fun34603 }
  933950: case 602:
  933951:                             r12 = _closure1_slot1;
  933952:                             r8 = _closure1_slot2;
  933953:                             r10 = _closure1_slot23;
  933954:                             r11 = undefined;
  933955:                             r10 = r10.bind(r11)();
  933956:                             _env_r12_slot2 = r10;
  933957:                             r10 = global;
  933958:                             r10 = r10.Date;
  933959:                             r12 = Object.create(r10.prototype);
  933960:                             r16 = r12;
  933961:                             r10 = new r17[r10](r16);
  933962:                             r10 = r10 instanceof Object ? r10 : r12;
  933963:                             var _closure1_slot15 = r10;
  933964:                             r8 = _closure1_slot32;
  933965:                             r10 = r8.bind(r11)(r10);
  933966:                             _closure1_slot3 = r4;
  933967:                             r8 = 1;
  933968:                             r2 = r8;
  933969:                             _closure1_slot4 = r8;
  933970: case 674: // try_end7
  933971:                             r8 = {'value': null, 'done': false};
  933972:                             r8[0] = r10;
  933973:                             return r8;
  933974: case 686: // try_start_8
  933975:                             r8 = _closure0_slot36;
  933976:                             r7 = {'keepSessionActive': true};
  933977:                             r7 = r8.bind(r9)(r7);
  933978:                             _closure1_slot3 = r5;
  933979:                             r2 = r5;
  933980:                             _closure1_slot4 = r5;
  933981: case 712: // try_end8
  933982:                             r5 = {'value': null, 'done': false};
  933983:                             r5[0] = r7;
  933984:                             return r5;
  933985: case 724: // try_start_9
  933986:                             r2 = r6;
  933987:                             _closure1_slot4 = r6;
  933988: case 731: // try_end9
  933989:                             r5 = {'value': null, 'done': true};
  933990:                             r5[0] = r0;
  933991:                             return r5;
  933992: case 743: // try_start_10
  933993:                             r2 = r6;
  933994:                             _closure1_slot4 = r6;
  933995:                             throw r0;
  933996: case 752: // try_end10 // catch_target0 // catch_target1 // catch_target2 // catch_target3 // catch_target4 // catch_target5 // catch_target6 // catch_target7 // catch_target8 // catch_target9 // catch_target10
  933997:                             CatchBlockStart(arg_register=5);
  933998:                             r2 = r6;
  933999:                             _closure1_slot4 = r6;
  934000:                             throw r5;
  934001: case 763:
  934002:                             r5 = 1;
  934003:                             if(!(r3 !== r5)) { _fun34603_ip = 794; continue _fun34603 }
  934004: case 770:
  934005:                             if(!(r3 !== r4)) { _fun34603_ip = 782; continue _fun34603 }
  934006: case 774:
  934007:                             r3 = {'value': undefined, 'done': true};
  934008:                             return r3;
  934009: case 782:
  934010:                             r3 = {'value': null, 'done': true};
  934011:                             r3[0] = r0;
  934012:                             return r3;
  934013: case 794:
  934014:                             throw r0;
  934015: case 796:
  934016:                             r0 = 3;
  934017:                             r2 = r0;
  934018:                             _closure1_slot4 = r0;
  934019:                             r15 = 'Generator functions may not be called on executing generators';
  934020:                             r0 = throwTypeError(r16);
  934021:                         }
  934022:                     };
  934023:                     return r1;
  934024:                 };
  934025:                 r1 = this;
  934026:                 r1 = r3.bind(r0)(r2, r1, r4);
  934027:                 return r1;
  934028:             };
  934029:             r9['checkpointRecording'] = r11;
  934030:             r11 = async function(a0) { // Original name: stopRecording, environment: r5
  934031:                 r0 = undefined;
  934032:                 r1 = undefined;
  934033:                 r1 = arguments;
  934034:                 r4 = r1;
  934035:                 r3 = makeAsyncIterator;
  934036:                 r2 = function* (a0) { // Original name: ?anon_2_stopRecording, environment: r1
  934037:                     r2 = a0;
  934038:                     var _closure1_slot0 = r2;
  934039:                     r0 = 0;
  934040:                     var _closure1_slot3 = r0;
  934041:                     var _closure1_slot4 = r0;
  934042:                     r1 = function* (a0) { // Original name: ?anon_2_stopRecording, environment: r1
  934043:                         _fun34604: for(var _fun34604_ip = 0; ; ) switch(_fun34604_ip) {
  934044: case 0:
  934045:                             r0 = _closure1_slot4;
  934046:                             r2 = r0;
  934047:                             r4 = 2;
  934048:                             if(!(r0 !== r4)) { _fun34604_ip = 679; continue _fun34604 }
  934049: case 20:
  934050:                             r0 = arguments[1];
  934051:                             r3 = a0;
  934052:                             r5 = r2;
  934053:                             r6 = 3;
  934054:                             if(!(r5 !== r6)) { _fun34604_ip = 646; continue _fun34604 }
  934055: case 39: // try_start_0
  934056:                             r2 = r4;
  934057:                             _closure1_slot4 = r4;
  934058:                             r7 = _closure1_slot3;
  934059:                             r5 = 0;
  934060:                             if(!(r5 !== r7)) { _fun34604_ip = 492; continue _fun34604 }
  934061: case 59:
  934062:                             r5 = 1;
  934063:                             if(!(r5 !== r7)) { _fun34604_ip = 371; continue _fun34604 }
  934064: case 69:
  934065:                             if(!(r4 !== r7)) { _fun34604_ip = 109; continue _fun34604 }
  934066: case 73:
  934067:                             if(!(r3 !== r5)) { _fun34604_ip = 100; continue _fun34604 }
  934068: case 77:
  934069:                             if(!(r3 === r4)) { _fun34604_ip = 162; continue _fun34604 }
  934070: case 81:
  934071:                             r2 = r6;
  934072:                             _closure1_slot4 = r6;
  934073: case 88: // try_end0
  934074:                             r7 = {'value': null, 'done': true};
  934075:                             r7[0] = r0;
  934076:                             return r7;
  934077: case 100: // try_start_1
  934078:                             r2 = r6;
  934079:                             _closure1_slot4 = r6;
  934080:                             throw r0;
  934081: case 109:
  934082:                             if(!(r3 !== r5)) { _fun34604_ip = 362; continue _fun34604 }
  934083: case 116:
  934084:                             if(!(r3 !== r4)) { _fun34604_ip = 343; continue _fun34604 }
  934085: case 123:
  934086:                             r7 = _closure1_slot2;
  934087:                             r7 = _env_r7_slot14;
  934088:                             r8 = null;
  934089:                             if(!(r7 != r8)) { _fun34604_ip = 162; continue _fun34604 }
  934090: case 137:
  934091:                             r7 = _closure1_slot2;
  934092:                             r9 = _env_r7_slot14;
  934093:                             r7 = r9.getURI;
  934094:                             r7 = r7.bind(r9)();
  934095:                             if(!(r7 == r8)) { _fun34604_ip = 306; continue _fun34604 }
  934096: case 162:
  934097:                             r7 = _closure1_slot2;
  934098:                             r7 = _env_r7_slot19;
  934099:                             r8 = null;
  934100:                             if(!(r7 != r8)) { _fun34604_ip = 184; continue _fun34604 }
  934101: case 176:
  934102:                             r7 = _closure1_slot2;
  934103:                             _env_r7_slot19 = r8;
  934104: case 184:
  934105:                             r7 = _closure1_slot1;
  934106:                             r8 = _closure1_slot2;
  934107:                             r10 = _env_r8_slot23;
  934108:                             r9 = undefined;
  934109:                             r9 = r10.bind(r9)();
  934110:                             _env_r7_slot1 = r9;
  934111:                             r11 = _env_r8_slot2;
  934112:                             r10 = r11.captureMessage;
  934113:                             r9 = {'level': 'info', 'extra': null};
  934114:                             r8 = {'duration': null};
  934115:                             r12 = _env_r7_slot1;
  934116:                             r12 = r12.duration;
  934117:                             r13 = -r12;
  934118:                             r12 = 1000;
  934119:                             r12 = r13 / r12;
  934120:                             r8[0] = r12;
  934121:                             r14 = _env_r7_slot0;
  934122:                             r15 = r8;
  934123:                             r12 = copyDataProperties(r16, r15);
~~~

## Candidate lexical environment slot 5/6/7 references

Scanned pseudo-source lines 1437554-1445682; found 165 lines. These decompiler variable names are leads only, not a bytecode-level slot map.

- 1437621: var _closure1_slot5 = r4;
- 1437624: var _closure1_slot6 = r2;
- 1437627: var _closure1_slot7 = r2;
- 1438418: r7 = _closure1_slot7;
- 1438525: r6 = _closure1_slot6;
- 1438552: r6 = _closure1_slot5;
- 1439256: var _closure1_slot5 = r5;
- 1439258: var _closure1_slot6 = r1;
- 1439259: var _closure1_slot7 = r1;
- 1439268: var _closure1_slot5 = r2;
- 1439364: _closure1_slot5 = r6;
- 1439392: r2 = _closure1_slot5;
- 1439431: r3 = _closure1_slot5;
- 1439439: _closure1_slot5 = r3;
- 1439511: r5 = _closure2_slot5;
- 1439515: r1 = _closure1_slot7;
- 1439523: _closure1_slot7 = r1;
- 1439589: r3 = _closure1_slot5;
- 1439594: r0 = _closure1_slot6;
- 1439599: _closure1_slot6 = r0;
- 1439689: var _closure1_slot5 = r1;
- 1439700: _closure1_slot5 = r10;
- 1439714: var _closure1_slot5 = r9;
- 1439715: var _closure1_slot6 = r3;
- 1439885: var _closure1_slot7 = r9;
- 1439953: r5 = _closure1_slot5;
- 1439962: _closure1_slot5 = r5;
- 1439984: r14 = _closure1_slot7;
- 1440002: r4 = _closure1_slot6;
- 1440006: _closure1_slot6 = r4;
- 1440106: r8 = _closure0_slot7;
- 1440201: r3 = _closure0_slot7;
- 1440230: var _closure1_slot5 = r2;
- 1440232: var _closure1_slot6 = r2;
- 1440234: var _closure1_slot7 = r2;
- 1440275: r9 = _closure1_slot5;
- 1440276: r20 = _closure1_slot6;
- 1440277: r19 = _closure1_slot7;
- 1440376: var _closure1_slot5 = r0;
- 1440377: var _closure1_slot6 = r0;
- 1440382: r0 = _closure1_slot6;
- 1440398: _closure1_slot6 = r4;
- 1440399: r13 = _closure1_slot5;
- 1440414: _closure1_slot6 = r7;
- 1440423: _closure1_slot6 = r7;
- 1440430: _closure1_slot6 = r7;
- 1440461: _closure1_slot5 = r7;
- 1440463: _closure1_slot6 = r5;
- 1440470: _closure1_slot6 = r7;
- 1440476: _closure1_slot6 = r7;
- 1440483: _closure1_slot6 = r7;
- 1440494: _closure1_slot5 = r5;
- 1440496: _closure1_slot6 = r5;
- 1440502: _closure1_slot6 = r7;
- 1440509: _closure1_slot6 = r7;
- 1440518: _closure1_slot5 = r4;
- 1440522: _closure1_slot6 = r7;
- 1440540: _closure1_slot6 = r0;
- 1440572: var _closure1_slot5 = r2;
- 1440574: var _closure1_slot6 = r2;
- 1440576: var _closure1_slot7 = r2;
- 1440692: r60 = _env_r58_slot5;
- 1440696: r58 = _env_r58_slot6;
- 1440732: var _closure0_slot5 = r0;
- 1440737: r0 = _closure0_slot5;
- 1440757: _closure0_slot5 = r4;
- 1440805: _closure0_slot5 = r7;
- 1440812: _closure0_slot5 = r7;
- 1440828: _closure0_slot5 = r7;
- 1440855: _closure0_slot5 = r5;
- 1440862: _closure0_slot5 = r7;
- 1440877: _closure0_slot5 = r7;
- 1440895: _closure0_slot5 = r0;
- 1441333: r58 = _env_r58_slot7;
- 1441339: r62 = _env_r58_slot6;
- 1443426: r58 = _closure1_slot5;
- 1443427: var _closure1_slot5 = r58;
- 1443428: r58 = _closure1_slot6;
- 1443429: var _closure1_slot6 = r58;
- 1443430: r58 = _closure1_slot7;
- 1443431: var _closure1_slot7 = r58;
- 1443741: var _closure1_slot6 = r0;
- 1443742: var _closure1_slot5 = r0;
- 1443746: r0 = _closure1_slot6;
- 1443762: _closure1_slot6 = r4;
- 1443772: _closure1_slot5 = r11;
- 1443776: _closure1_slot6 = r7;
- 1443781: _closure1_slot5 = r11;
- 1443785: _closure1_slot6 = r7;
- 1443792: _closure1_slot6 = r7;
- 1443798: _closure1_slot5 = r11;
- 1443814: _closure1_slot6 = r7;
- 1443822: _closure1_slot5 = r5;
- 1443826: _closure1_slot6 = r5;
- 1443833: _closure1_slot6 = r7;
- 1443840: _closure1_slot6 = r7;
- 1443846: r12 = _closure1_slot5;
- 1443853: _closure1_slot6 = r7;
- 1443871: _closure1_slot6 = r0;
- 1443967: r17 = _closure1_slot5;
- 1443968: r18 = _closure1_slot6;
- 1443969: r19 = _closure1_slot7;
- 1443978: r18 = _closure1_slot5;
- 1443979: r17 = _closure1_slot6;
- 1443997: r18 = _closure1_slot5;
- 1443998: r17 = _closure1_slot6;
- 1444011: r17 = _closure1_slot5;
- 1444012: r18 = _closure1_slot6;
- 1444031: r17 = _closure1_slot5;
- 1444032: r18 = _closure1_slot6;
- 1444061: r17 = _closure1_slot5;
- 1444063: r17 = _closure1_slot6;
- 1444068: r18 = _closure1_slot6;
- 1444116: var _closure1_slot6 = r15;
- 1444117: var _closure1_slot5 = r17;
- 1444148: var _closure1_slot7 = r17;
- 1444342: var _closure1_slot5 = r2;
- 1444344: var _closure1_slot6 = r0;
- 1444348: r0 = _closure1_slot6;
- 1444360: _closure1_slot6 = r4;
- 1444375: r8 = _closure1_slot5;
- 1444383: var _closure1_slot5 = r13;
- 1444386: var _closure1_slot6 = r10;
- 1444410: var _closure2_slot5 = r0;
- 1444411: var _closure2_slot6 = r0;
- 1444415: r0 = _closure2_slot6;
- 1444427: _closure2_slot6 = r4;
- 1444428: r7 = _closure2_slot5;
- 1444586: r7 = _closure1_slot6;
- 1444590: r12 = _closure1_slot6;
- 1444605: r7 = _closure1_slot6;
- 1444612: r7 = _closure1_slot6;
- 1444622: _closure2_slot6 = r6;
- 1444628: _closure2_slot6 = r6;
- 1444635: _closure2_slot6 = r6;
- 1444665: _closure2_slot5 = r4;
- 1444667: _closure2_slot6 = r5;
- 1444674: _closure2_slot6 = r6;
- 1444681: _closure2_slot6 = r6;
- 1444710: r9 = _closure1_slot5;
- 1444745: _closure2_slot5 = r5;
- 1444747: _closure2_slot6 = r5;
- 1444755: _closure2_slot6 = r6;
- 1444774: _closure2_slot6 = r0;
- 1444787: _closure1_slot6 = r6;
- 1444793: _closure1_slot6 = r6;
- 1444800: _closure1_slot6 = r6;
- 1444805: _closure1_slot6 = r6;
- 1444824: _closure1_slot6 = r0;
- 1444847: var _closure1_slot5 = r0;
- 1444852: r0 = _closure1_slot5;
- 1444870: _closure1_slot5 = r4;
- 1444887: _closure1_slot5 = r7;
- 1444894: _closure1_slot5 = r7;
- 1445082: _closure1_slot5 = r5;
- 1445090: _closure1_slot5 = r7;
- 1445097: _closure1_slot5 = r7;
- 1445111: _closure1_slot5 = r7;
- 1445138: _closure1_slot5 = r5;
- 1445145: _closure1_slot5 = r7;
- 1445152: _closure1_slot5 = r7;
- 1445165: _closure1_slot5 = r7;
- 1445183: _closure1_slot5 = r0;
- 1445260: r3 = _closure0_slot5;
- 1445337: r4 = _closure0_slot5;

## getRecordingMeta source reference census

Found 80 references (maximum 80) to getRecordingMeta or its decompiler closure slot alias.
A function declaration/manager property export is not evidence that the helper is called; inspect each caller window.

### Source around line 3148

~~~text
    3142:                 r1 = Object.create(r2.prototype);
    3143:                 r7 = r1;
    3144:                 r0 = new r8[r2](r7, r6);
    3145:                 r0 = r0 instanceof Object ? r0 : r1;
    3146:                 return r0;
    3147:             };
    3148:             var _closure0_slot23 = r6;
    3149:             r6 = function(a0, a1) { // Original name: V
    3150:                 r1 = a0;
    3151:                 r1 = r1._reader;
    3152:                 r3 = r1._readRequests;
    3153:                 r2 = r3.push;
    3154:                 r1 = a1;
    3155:                 r1 = r2.bind(r3)(r1);
    3156:                 r0 = undefined;
~~~

### Source around line 13064

~~~text
   13058:                     r14 = r6;
   13059:                     r13 = r4;
   13060:                     r4 = r18[r5](r17, r16, r15, r14, r13);
   13061:                     return r3;
   13062: case 355:
   13063:                     r4 = _closure0_slot9;
   13064:                     r5 = _closure0_slot23;
   13065:                     r3 = 'read from';
   13066:                     r3 = r5.bind(r2)(r3);
   13067:                     r3 = r4.bind(r2)(r3);
   13068:                     return r3;
   13069: case 379:
   13070:                     r4 = _closure0_slot9;
   13071:                     r6 = r0.RangeError;
   13072:                     r5 = Object.create(r6.prototype);
~~~

### Source around line 26201

~~~text
   26195:         r86 = 'disableSubviewClippingAndroid';
   26196:         r6 = r7.bind(r8)(r111, r86, r6);
   26197:         r8 = r4.Object;
   26198:         r7 = r8.defineProperty;
   26199:         r6 = {'enumerable': true, 'get': null};
   26200:         r9 = function() { // Original name: get, environment: r5
   26201:             r0 = _closure0_slot23;
   26202:             return r0;
   26203:         };
   26204:         r6[1] = r9;
   26205:         r85 = 'disableTextLayoutManagerCacheAndroid';
   26206:         r6 = r7.bind(r8)(r111, r85, r6);
   26207:         r8 = r4.Object;
   26208:         r7 = r8.defineProperty;
   26209:         r6 = {'enumerable': true, 'get': null};
~~~

### Source around line 27075

~~~text
   27069:         var _closure0_slot21 = r6;
   27070:         r6 = r4.createNativeFlagGetter;
   27071:         r6 = r6.bind(r1)(r86, r2);
   27072:         var _closure0_slot22 = r6;
   27073:         r6 = r4.createNativeFlagGetter;
   27074:         r6 = r6.bind(r1)(r85, r2);
   27075:         var _closure0_slot23 = r6;
   27076:         r6 = r4.createNativeFlagGetter;
   27077:         r6 = r6.bind(r1)(r84, r2);
   27078:         var _closure0_slot24 = r6;
   27079:         r6 = r4.createNativeFlagGetter;
   27080:         r6 = r6.bind(r1)(r83, r2);
   27081:         var _closure0_slot25 = r6;
   27082:         r6 = r4.createNativeFlagGetter;
   27083:         r6 = r6.bind(r1)(r82, r2);
~~~

### Source around line 57224

~~~text
   57218:                     r2 = _closure0_slot18;
   57219:                     if(!(r2 !== r4)) { _fun4076_ip = 324; continue _fun4076 }
   57220: case 155:
   57221:                     r2 = _closure0_slot20;
   57222:                     if(!(r2 !== r4)) { _fun4076_ip = 257; continue _fun4076 }
   57223: case 163:
   57224:                     r2 = _closure0_slot23;
   57225:                     if(!(r2 !== r4)) { _fun4076_ip = 215; continue _fun4076 }
   57226: case 171:
   57227:                     r2 = _closure0_slot24;
   57228:                     if(!(r2 === r4)) { _fun4076_ip = 213; continue _fun4076 }
   57229: case 179:
   57230:                     r6 = r3._payload;
   57231:                     r4 = r3._init;
   57232: case 191: // try_start_0
~~~

### Source around line 63142

~~~text
   63136:                     r9 = r11.memoizedState;
   63137:                     if(!(r7 !== r9)) { _fun4150_ip = 65; continue _fun4150 }
   63138: case 59:
   63139:                     r9 = _closure0_slot240;
   63140:                     _fun4150_ip = 69; continue _fun4150;
   63141: case 65:
   63142:                     r9 = _closure0_slot239;
   63143: case 69:
   63144:                     r14 = a2;
   63145:                     r13 = a3;
   63146:                     r12 = a4;
   63147:                     r16['H'] = r9;
   63148:                     r8 = false;
   63149:                     _closure0_slot198 = r8;
   63150:                     r6 = undefined;
~~~

### Source around line 63210

~~~text
   63204:             };
   63205:             var _closure0_slot203 = r3;
   63206:             r3 = function(a0) { // Original name: finishRenderingHooks, environment: r1
   63207:                 _fun4151: for(var _fun4151_ip = 0; ; ) switch(_fun4151_ip) {
   63208: case 0:
   63209:                     r9 = _closure0_slot3;
   63210:                     r8 = _closure0_slot238;
   63211:                     r9['H'] = r8;
   63212:                     r8 = _closure0_slot194;
   63213:                     r6 = null;
   63214:                     r1 = r6 !== r8;
   63215:                     if(!r1) { _fun4151_ip = 39; continue _fun4151 }
   63216: case 30:
   63217:                     r8 = r8.next;
   63218:                     r1 = r6 !== r8;
~~~

### Source around line 63328

~~~text
   63322:                     r7 = r7.memoizedState;
   63323:                     if(!(r2 !== r7)) { _fun4152_ip = 146; continue _fun4152 }
   63324: case 140:
   63325:                     r7 = _closure0_slot240;
   63326:                     _fun4152_ip = 150; continue _fun4152;
   63327: case 146:
   63328:                     r7 = _closure0_slot239;
   63329: case 150:
   63330:                     r8['H'] = r7;
   63331:                     r3 = r5;
   63332: case 159:
   63333:                     r5 = r6.useState;
   63334:                     r5 = r5.bind(r6)();
   63335:                     r6 = r5[r0];
   63336:                     r7 = _closure0_slot194;
~~~

### Source around line 63536

~~~text
   63530:                     r4 = r4.memoizedState;
   63531:                     if(!(r2 !== r4)) { _fun4156_ip = 111; continue _fun4156 }
   63532: case 105:
   63533:                     r4 = _closure0_slot240;
   63534:                     _fun4156_ip = 115; continue _fun4156;
   63535: case 111:
   63536:                     r4 = _closure0_slot239;
   63537: case 115:
   63538:                     r5['H'] = r4;
   63539: case 121:
   63540:                     return r3;
   63541:                 }
   63542:             };
   63543:             var _closure0_slot209 = r3;
   63544:             r3 = function(a0, a1) { // Original name: basicStateReducer
~~~

### Source around line 64877

~~~text
   64871:                     r12 = a0;
   64872:                     r11 = a1;
   64873:                     r16 = a2;
   64874:                     r3 = {};
   64875:                     r3['types'] = r10;
   64876:                     r2['T'] = r3;
   64877:                     r14 = _closure0_slot234;
   64878:                     r18 = false;
   64879:                     r20 = undefined;
   64880:                     r19 = r12;
   64881:                     r17 = r11;
   64882:                     r10 = r21[r14](r20, r19, r18, r17, r16);
   64883: case 112: // try_start_0 // try_start_1
   64884:                     r10 = a4;
   64885:                     r8 = r10.bind(r0)();
~~~

### Source around line 64905

~~~text
   64899:                     if(!((typeof r9 === 'function' || r9 === null))) { _fun4193_ip = 181; continue _fun4193 }
   64900: case 165:
   64901:                     r9 = r8;
   64902:                     r9 = r9.then;
   64903:                     if(!(typeof r9 !== 'object')) { _fun4193_ip = 212; continue _fun4193 }
   64904: case 181:
   64905:                     r14 = _closure0_slot233;
   64906:                     r9 = _closure0_slot366;
   64907:                     r16 = r9.bind(r13)(r12);
   64908:                     r20 = 0;
   64909:                     r19 = r12;
   64910:                     r18 = r11;
   64911:                     r17 = r10;
   64912:                     r9 = r21[r14](r20, r19, r18, r17, r16);
   64913:                     _fun4193_ip = 248; continue _fun4193;
~~~

### Source around line 64917

~~~text
   64911:                     r17 = r10;
   64912:                     r9 = r21[r14](r20, r19, r18, r17, r16);
   64913:                     _fun4193_ip = 248; continue _fun4193;
   64914: case 212:
   64915:                     r9 = _closure0_slot155;
   64916:                     r17 = r9.bind(r13)(r8, r10);
   64917:                     r9 = _closure0_slot233;
   64918:                     r8 = _closure0_slot366;
   64919:                     r16 = r8.bind(r13)(r12);
   64920:                     r20 = 0;
   64921:                     r19 = r12;
   64922:                     r18 = r11;
   64923:                     r8 = r21[r9](r20, r19, r18, r17, r16);
   64924: case 248:
   64925:                     _fun4193_ip = 300; continue _fun4193;
~~~

### Source around line 64928

~~~text
   64922:                     r18 = r11;
   64923:                     r8 = r21[r9](r20, r19, r18, r17, r16);
   64924: case 248:
   64925:                     _fun4193_ip = 300; continue _fun4193;
   64926: case 250: // try_end0 // catch_target0
   64927:                     CatchBlockStart(arg_register=8);
   64928:                     r10 = _closure0_slot233;
   64929:                     r9 = {'then': null, 'status': 'rejected', 'reason': null};
   64930:                     r14 = function() { // Original name: then
   64931:                         r0 = undefined;
   64932:                         return r0;
   64933:                     };
   64934:                     r9[0] = r14;
   64935:                     r9[2] = r8;
   64936:                     r8 = _closure0_slot366;
~~~

### Source around line 65071

~~~text
   65065:                     r7[0] = r9;
   65066:                     r8['payload'] = r7;
   65067:                     r5 = undefined;
   65068:                     return r5;
   65069:                 }
   65070:             };
   65071:             var _closure0_slot230 = r3;
   65072:             r3 = function(a0, a1, a2) { // Original name: dispatchReducerAction, environment: r1
   65073:                 _fun4198: for(var _fun4198_ip = 0; ; ) switch(_fun4198_ip) {
   65074: case 0:
   65075:                     r14 = a0;
   65076:                     r8 = _closure0_slot366;
   65077:                     r3 = 0;
   65078:                     r13 = r8.bind(r3)(r14);
   65079:                     r9 = {'lane': null, 'revertLane': 0, 'gesture': null, 'action': null, 'hasEagerState': false, 'eagerState': null, 'next': null};
~~~

### Source around line 65170

~~~text
   65164:                     r8['pending'] = r9;
   65165: case 313:
   65166:                     r5 = undefined;
   65167:                     return r5;
   65168:                 }
   65169:             };
   65170:             var _closure0_slot231 = r3;
   65171:             r3 = function(a0, a1, a2) { // Original name: dispatchSetState, environment: r1
   65172:                 r6 = a0;
   65173:                 r3 = _closure0_slot366;
   65174:                 r0 = 0;
   65175:                 r7 = r3.bind(r0)(r6);
   65176:                 r4 = _closure0_slot233;
   65177:                 r8 = a2;
   65178:                 r9 = a1;
~~~

### Source around line 65176

~~~text
   65170:             var _closure0_slot231 = r3;
   65171:             r3 = function(a0, a1, a2) { // Original name: dispatchSetState, environment: r1
   65172:                 r6 = a0;
   65173:                 r3 = _closure0_slot366;
   65174:                 r0 = 0;
   65175:                 r7 = r3.bind(r0)(r6);
   65176:                 r4 = _closure0_slot233;
   65177:                 r8 = a2;
   65178:                 r9 = a1;
   65179:                 r11 = 0;
   65180:                 r10 = r6;
   65181:                 r1 = r12[r4](r11, r10, r9, r8, r7);
   65182:                 r1 = undefined;
   65183:                 return r1;
   65184:             };
~~~

### Source around line 65185

~~~text
   65179:                 r11 = 0;
   65180:                 r10 = r6;
   65181:                 r1 = r12[r4](r11, r10, r9, r8, r7);
   65182:                 r1 = undefined;
   65183:                 return r1;
   65184:             };
   65185:             var _closure0_slot232 = r3;
   65186:             r3 = function(a0, a1, a2, a3) { // Original name: dispatchSetStateInternal, environment: r1
   65187:                 _fun4200: for(var _fun4200_ip = 0; ; ) switch(_fun4200_ip) {
   65188: case 0:
   65189:                     r7 = a0;
   65190:                     r3 = a1;
   65191:                     r8 = a2;
   65192:                     r6 = a3;
   65193:                     r2 = {'lane': null, 'revertLane': 0, 'gesture': null, 'action': null, 'hasEagerState': false, 'eagerState': null, 'next': null};
~~~

### Source around line 65196

~~~text
   65190:                     r3 = a1;
   65191:                     r8 = a2;
   65192:                     r6 = a3;
   65193:                     r2 = {'lane': null, 'revertLane': 0, 'gesture': null, 'action': null, 'hasEagerState': false, 'eagerState': null, 'next': null};
   65194:                     r2[0] = r6;
   65195:                     r2[3] = r8;
   65196:                     r4 = _closure0_slot235;
   65197:                     r1 = 0;
   65198:                     r4 = r4.bind(r1)(r7);
   65199:                     if(r4) { _fun4200_ip = 235; continue _fun4200 }
   65200: case 50:
   65201:                     r4 = r7.alternate;
   65202:                     r5 = r7.lanes;
   65203:                     if(!(r1 === r5)) { _fun4200_ip = 176; continue _fun4200 }
   65204: case 64:
~~~

### Source around line 65256

~~~text
   65250:                     r5 = r16[r4](r15, r14, r13, r12, r11);
   65251:                     r4 = null;
   65252:                     if(!(r4 !== r5)) { _fun4200_ip = 245; continue _fun4200 }
   65253: case 204:
   65254:                     r4 = _closure0_slot368;
   65255:                     r4 = r4.bind(r1)(r5, r7, r6);
   65256:                     r4 = _closure0_slot237;
   65257:                     r4 = r4.bind(r1)(r5, r3, r6);
   65258:                     r4 = true;
   65259:                     return r4;
   65260: case 231: // catch_target1 // catch_target2
   65261:                     CatchBlockStart(arg_register=4);
   65262:                     throw r4;
   65263: case 235:
   65264:                     r0 = _closure0_slot236;
~~~

### Source around line 65264

~~~text
   65258:                     r4 = true;
   65259:                     return r4;
   65260: case 231: // catch_target1 // catch_target2
   65261:                     CatchBlockStart(arg_register=4);
   65262:                     throw r4;
   65263: case 235:
   65264:                     r0 = _closure0_slot236;
   65265:                     r0 = r0.bind(r1)(r3, r2);
   65266: case 245:
   65267:                     r0 = false;
   65268:                     return r0;
   65269:                 }
   65270:             };
   65271:             var _closure0_slot233 = r3;
   65272:             r3 = function(a0, a1, a2, a3) { // Original name: dispatchOptimisticSetState, environment: r1
~~~

### Source around line 65271

~~~text
   65265:                     r0 = r0.bind(r1)(r3, r2);
   65266: case 245:
   65267:                     r0 = false;
   65268:                     return r0;
   65269:                 }
   65270:             };
   65271:             var _closure0_slot233 = r3;
   65272:             r3 = function(a0, a1, a2, a3) { // Original name: dispatchOptimisticSetState, environment: r1
   65273:                 _fun4201: for(var _fun4201_ip = 0; ; ) switch(_fun4201_ip) {
   65274: case 0:
   65275:                     r3 = _closure0_slot144;
   65276:                     r1 = 0;
   65277:                     if(!(r1 === r3)) { _fun4201_ip = 73; continue _fun4201 }
   65278: case 13:
   65279:                     r4 = _closure0_slot152;
~~~

### Source around line 65347

~~~text
   65341:                     r6 = 'Cannot update optimistic state while rendering.';
   65342:                     r3 = undefined;
   65343:                     r6 = r7.bind(r3)(r6);
   65344:                     throw r6;
   65345:                 }
   65346:             };
   65347:             var _closure0_slot234 = r3;
   65348:             r3 = function(a0) { // Original name: isRenderPhaseUpdate, environment: r1
   65349:                 _fun4202: for(var _fun4202_ip = 0; ; ) switch(_fun4202_ip) {
   65350: case 0:
   65351:                     r5 = a0;
   65352:                     r4 = r5.alternate;
   65353:                     r3 = _closure0_slot193;
   65354:                     r1 = r5 === r3;
   65355:                     if(r1) { _fun4202_ip = 38; continue _fun4202 }
~~~

### Source around line 65368

~~~text
   65362: case 35:
   65363:                     r1 = r0;
   65364: case 38:
   65365:                     return r1;
   65366:                 }
   65367:             };
   65368:             var _closure0_slot235 = r3;
   65369:             r3 = function(a0, a1) { // Original name: enqueueRenderPhaseUpdate, environment: r1
   65370:                 _fun4203: for(var _fun4203_ip = 0; ; ) switch(_fun4203_ip) {
   65371: case 0:
   65372:                     r2 = a0;
   65373:                     r1 = a1;
   65374:                     r0 = true;
   65375:                     _closure0_slot196 = r0;
   65376:                     _closure0_slot197 = r0;
~~~

### Source around line 65393

~~~text
   65387: case 55:
   65388:                     r2['pending'] = r1;
   65389:                     r0 = undefined;
   65390:                     return r0;
   65391:                 }
   65392:             };
   65393:             var _closure0_slot236 = r3;
   65394:             r3 = function(a0, a1, a2) { // Original name: entangleTransitionUpdate, environment: r1
   65395:                 _fun4204: for(var _fun4204_ip = 0; ; ) switch(_fun4204_ip) {
   65396: case 0:
   65397:                     r10 = a2;
   65398:                     r3 = 4194048;
   65399:                     r4 = r10 & r3;
   65400:                     r3 = 0;
   65401:                     if(!(r3 !== r4)) { _fun4204_ip = 150; continue _fun4204 }
~~~

### Source around line 65442

~~~text
   65436:                     if(r7) { _fun4204_ip = 89; continue _fun4204 }
   65437: case 150:
   65438:                     r5 = undefined;
   65439:                     return r5;
   65440:                 }
   65441:             };
   65442:             var _closure0_slot237 = r3;
   65443:             r3 = function(a0, a1, a2, a3, a4, a5, a6) { // Original name: checkShouldComponentUpdate, environment: r1
   65444:                 _fun4205: for(var _fun4205_ip = 0; ; ) switch(_fun4205_ip) {
   65445: case 0:
   65446:                     r14 = a3;
   65447:                     r13 = a5;
   65448:                     r9 = a0;
   65449:                     r12 = r9.stateNode;
   65450:                     r9 = r12.shouldComponentUpdate;
~~~

### Source around line 72308

~~~text
   72302:                     if(!(r8 !== r18)) { _fun4225_ip = 7002; continue _fun4225 }
   72303: case 6966:
   72304:                     r17 = r18["$$typeof"];
   72305:                     r15 = _closure0_slot20;
   72306:                     if(!(r17 !== r15)) { _fun4225_ip = 7202; continue _fun4225 }
   72307: case 6983:
   72308:                     r15 = _closure0_slot23;
   72309:                     if(!(r17 !== r15)) { _fun4225_ip = 7164; continue _fun4225 }
   72310: case 6994:
   72311:                     r15 = _closure0_slot19;
   72312:                     if(!(r17 !== r15)) { _fun4225_ip = 7048; continue _fun4225 }
   72313: case 7002:
   72314:                     r15 = _closure0_slot33;
   72315:                     r21 = r15.bind(r2)(r18);
   72316:                     if(r21) { _fun4225_ip = 7017; continue _fun4225 }
~~~

### Source around line 79521

~~~text
   79515:                 _fun4286: for(var _fun4286_ip = 0; ; ) switch(_fun4286_ip) {
   79516: case 0:
   79517:                     r11 = a1;
   79518:                     r3 = null;
   79519:                     _closure0_slot193 = r3;
   79520:                     r6 = _closure0_slot3;
   79521:                     r5 = _closure0_slot238;
   79522:                     r6['H'] = r5;
   79523:                     r5 = _closure0_slot159;
   79524:                     if(!(r11 !== r5)) { _fun4286_ip = 160; continue _fun4286 }
   79525: case 37:
   79526:                     r5 = _closure0_slot161;
   79527:                     if(!(r11 !== r5)) { _fun4286_ip = 160; continue _fun4286 }
   79528: case 45:
   79529:                     r5 = _closure0_slot160;
~~~

### Source around line 79637

~~~text
   79631:             var _closure0_slot375 = r3;
   79632:             r3 = function() { // Original name: pushDispatcher, environment: r1
   79633:                 _fun4287: for(var _fun4287_ip = 0; ; ) switch(_fun4287_ip) {
   79634: case 0:
   79635:                     r3 = _closure0_slot3;
   79636:                     r1 = r3.H;
   79637:                     r2 = _closure0_slot238;
   79638:                     r3['H'] = r2;
   79639:                     r0 = null;
   79640:                     if(!(r0 === r1)) { _fun4287_ip = 32; continue _fun4287 }
   79641: case 29:
   79642:                     r1 = r2;
   79643: case 32:
   79644:                     return r1;
   79645:                 }
~~~

### Source around line 84176

~~~text
   84170:                     r0 = 11;
   84171:                     r11 = r15;
   84172:                     r9 = r10;
   84173:                     r12 = r14;
   84174:                     if(!(r16 !== r21)) { _fun4315_ip = 1500; continue _fun4315 }
   84175: case 223:
   84176:                     r16 = _closure0_slot23;
   84177:                     r0 = 14;
   84178:                     r11 = r15;
   84179:                     r9 = r10;
   84180:                     r12 = r14;
   84181:                     if(!(r16 !== r21)) { _fun4315_ip = 1500; continue _fun4315 }
   84182: case 246:
   84183:                     r16 = _closure0_slot24;
   84184:                     r0 = 16;
~~~

### Source around line 85911

~~~text
   85905:             r3 = r6.bind(r7)(r3);
   85906:             var _closure0_slot22 = r3;
   85907:             r7 = r0.Symbol;
   85908:             r6 = r7.for;
   85909:             r3 = 'react.memo';
   85910:             r3 = r6.bind(r7)(r3);
   85911:             var _closure0_slot23 = r3;
   85912:             r7 = r0.Symbol;
   85913:             r6 = r7.for;
   85914:             r3 = 'react.lazy';
   85915:             r3 = r6.bind(r7)(r3);
   85916:             var _closure0_slot24 = r3;
   85917:             r7 = r0.Symbol;
   85918:             r6 = r7.for;
   85919:             r3 = 'react.scope';
~~~

### Source around line 91049

~~~text
   91043:                     r4 = r4.memoizedState;
   91044:                     if(!(r2 !== r4)) { _fun4157_ip = 319; continue _fun4157 }
   91045: case 313:
   91046:                     r4 = _closure0_slot240;
   91047:                     _fun4157_ip = 323; continue _fun4157;
   91048: case 319:
   91049:                     r4 = _closure0_slot239;
   91050: case 323:
   91051:                     r5['H'] = r4;
   91052: case 329:
   91053:                     return r3;
   91054:                 }
   91055:             };
   91056:             r14 = function(a0) { // Original name: useMemoCache, environment: r1
   91057:                 _fun4158: for(var _fun4158_ip = 0; ; ) switch(_fun4158_ip) {
~~~

### Source around line 91387

~~~text
   91381:                     r6['memoizedState'] = r5;
   91382:                     r3 = {'pending': null, 'lanes': 0, 'dispatch': null, 'lastRenderedReducer': null, 'lastRenderedState': null};
   91383:                     r7 = _closure0_slot221;
   91384:                     r3[3] = r7;
   91385:                     r3[4] = r5;
   91386:                     r6['queue'] = r3;
   91387:                     r8 = _closure0_slot232;
   91388:                     r7 = r8.bind;
   91389:                     r6 = _closure0_slot193;
   91390:                     r11 = r7.bind(r8)(r1, r6, r3);
   91391:                     r3['dispatch'] = r11;
   91392:                     r3 = _closure0_slot216;
   91393:                     r2 = false;
   91394:                     r0 = 0;
   91395:                     r3 = r3.bind(r0)(r2);
~~~

### Source around line 91396

~~~text
   91390:                     r11 = r7.bind(r8)(r1, r6, r3);
   91391:                     r3['dispatch'] = r11;
   91392:                     r3 = _closure0_slot216;
   91393:                     r2 = false;
   91394:                     r0 = 0;
   91395:                     r3 = r3.bind(r0)(r2);
   91396:                     r8 = _closure0_slot234;
   91397:                     r7 = r8.bind;
   91398:                     r15 = _closure0_slot193;
   91399:                     r13 = r3.queue;
   91400:                     r17 = r8;
   91401:                     r16 = null;
   91402:                     r14 = false;
   91403:                     r10 = r18[r7](r17, r16, r15, r14, r13);
   91404:                     r6 = {'memoizedState': null, 'baseState': null, 'baseQueue': null, 'queue': null, 'next': null};
~~~

### Source around line 92111

~~~text
   92105:             r11[18] = r34;
   92106:             r11[19] = r34;
   92107:             r11[20] = r34;
   92108:             r11[21] = r34;
   92109:             r11[22] = r34;
   92110:             r11[23] = r34;
   92111:             var _closure0_slot238 = r11;
   92112:             r11 = {'readContext': null, 'use': null, 'useCallback': null, 'useContext': null, 'useEffect': null, 'useImperativeHandle': null, 'useLayoutEffect': null, 'useInsertionEffect': null, 'useMemo': null, 'useReducer': null, 'useRef': null, 'useState': null, 'useDebugValue': null, 'useDeferredValue': null, 'useTransition': null, 'useSyncExternalStore': null, 'useId': null, 'useHostTransitionStatus': null, 'useFormState': null, 'useActionState': null, 'useOptimistic': null, 'useMemoCache': null, 'useCacheRefresh': null, 'useEffectEvent': null};
   92113:             r11[0] = r27;
   92114:             r11[1] = r29;
   92115:             r34 = function(a0, a1) { // Original name: useCallback, environment: r1
   92116:                 _fun4355: for(var _fun4355_ip = 0; ; ) switch(_fun4355_ip) {
   92117: case 0:
   92118:                     r3 = {'memoizedState': null, 'baseState': null, 'baseQueue': null, 'queue': null, 'next': null};
   92119:                     r1 = _closure0_slot195;
~~~

### Source around line 92281

~~~text
   92275:                     r0['baseState'] = r5;
   92276:                     r0['memoizedState'] = r5;
   92277:                     r4 = {'pending': null, 'lanes': 0, 'dispatch': null, 'lastRenderedReducer': null, 'lastRenderedState': null};
   92278:                     r4[3] = r6;
   92279:                     r4[4] = r5;
   92280:                     r0['queue'] = r4;
   92281:                     r7 = _closure0_slot231;
   92282:                     r6 = r7.bind;
   92283:                     r5 = _closure0_slot193;
   92284:                     r1 = null;
   92285:                     r1 = r6.bind(r7)(r1, r5, r4);
   92286:                     r4['dispatch'] = r1;
   92287:                     r4 = r0.memoizedState;
   92288:                     r0 = new Array(2);
   92289:                     r0[0] = r4;
~~~

### Source around line 92331

~~~text
   92325:             r33 = function(a0) { // Original name: useState, environment: r1
   92326:                 r4 = _closure0_slot216;
   92327:                 r0 = 0;
   92328:                 r2 = a0;
   92329:                 r2 = r4.bind(r0)(r2);
   92330:                 r4 = r2.queue;
   92331:                 r6 = _closure0_slot232;
   92332:                 r5 = r6.bind;
   92333:                 r3 = _closure0_slot193;
   92334:                 r1 = null;
   92335:                 r3 = r5.bind(r6)(r1, r3, r4);
   92336:                 r4['dispatch'] = r3;
   92337:                 r4 = r2.memoizedState;
   92338:                 r2 = new Array(2);
   92339:                 r2[0] = r4;
~~~

### Source around line 92657

~~~text
   92651:                     r4 = a0;
   92652:                     r5 = _closure0_slot195;
   92653:                     r5['baseState'] = r4;
   92654:                     r5['memoizedState'] = r4;
   92655:                     r2 = {'pending': null, 'lanes': 0, 'dispatch': null, 'lastRenderedReducer': null, 'lastRenderedState': null};
   92656:                     r5['queue'] = r2;
   92657:                     r6 = _closure0_slot234;
   92658:                     r5 = r6.bind;
   92659:                     r9 = _closure0_slot193;
   92660:                     r8 = true;
   92661:                     r11 = r6;
   92662:                     r10 = null;
   92663:                     r7 = r2;
   92664:                     r3 = r12[r5](r11, r10, r9, r8, r7);
   92665:                     r2['dispatch'] = r3;
~~~

### Source around line 92691

~~~text
   92685: case 31:
   92686:                     r2 = _closure0_slot193;
   92687:                     _closure0_slot195 = r3;
   92688:                     r2['memoizedState'] = r3;
   92689: case 45:
   92690:                     r2 = _closure0_slot195;
   92691:                     r4 = _closure0_slot230;
   92692:                     r3 = r4.bind;
   92693:                     r1 = _closure0_slot193;
   92694:                     r1 = r3.bind(r4)(r0, r1);
   92695:                     r2['memoizedState'] = r1;
   92696:                     return r1;
   92697:                 }
   92698:             };
   92699:             r11[22] = r32;
~~~

### Source around line 92759

~~~text
   92753:                         }
   92754:                     };
   92755:                     return r1;
   92756:                 }
   92757:             };
   92758:             r11[23] = r32;
   92759:             var _closure0_slot239 = r11;
   92760:             r11 = {'readContext': null, 'use': null, 'useCallback': null, 'useContext': null, 'useEffect': null, 'useImperativeHandle': null, 'useInsertionEffect': null, 'useLayoutEffect': null, 'useMemo': null, 'useReducer': null, 'useRef': null, 'useState': null, 'useDebugValue': null, 'useDeferredValue': null, 'useTransition': null, 'useSyncExternalStore': null, 'useId': null, 'useHostTransitionStatus': null, 'useFormState': null, 'useActionState': null, 'useOptimistic': null, 'useMemoCache': null, 'useCacheRefresh': null, 'useEffectEvent': null};
   92761:             r11[0] = r27;
   92762:             r11[1] = r29;
   92763:             r11[2] = r28;
   92764:             r11[3] = r27;
   92765:             r11[4] = r26;
   92766:             r11[5] = r25;
   92767:             r11[6] = r24;
~~~

### Source around line 92850

~~~text
   92844:                     r7 = r7.memoizedState;
   92845:                     if(!(r3 !== r7)) { _fun4372_ip = 162; continue _fun4372 }
   92846: case 156:
   92847:                     r7 = _closure0_slot240;
   92848:                     _fun4372_ip = 166; continue _fun4372;
   92849: case 162:
   92850:                     r7 = _closure0_slot239;
   92851: case 166:
   92852:                     r8['H'] = r7;
   92853:                     r6 = r4;
   92854: case 175:
   92855:                     r4 = new Array(2);
   92856:                     r4[0] = r6;
   92857:                     r4[1] = r5;
   92858:                     return r4;
~~~

### Source around line 93154

~~~text
   93148:                     r7 = r7.memoizedState;
   93149:                     if(!(r3 !== r7)) { _fun4376_ip = 316; continue _fun4376 }
   93150: case 310:
   93151:                     r7 = _closure0_slot240;
   93152:                     _fun4376_ip = 320; continue _fun4376;
   93153: case 316:
   93154:                     r7 = _closure0_slot239;
   93155: case 320:
   93156:                     r8['H'] = r7;
   93157:                     r6 = r4;
   93158: case 329:
   93159:                     r4 = new Array(2);
   93160:                     r4[0] = r6;
   93161:                     r4[1] = r5;
   93162:                     return r4;
~~~

### Source around line 96173

~~~text
   96167: case 41:
   96168:                     r2 = r1;
   96169: case 44:
   96170:                     return r2;
   96171:                 }
   96172:             };
   96173:             var _closure0_slot23 = r6;
   96174:             r8 = function() { // Original name: performWorkUntilDeadline, environment: r5
   96175:                 _fun4415: for(var _fun4415_ip = 0; ; ) switch(_fun4415_ip) {
   96176: case 0:
   96177:                     r2 = undefined;
   96178:                     r8 = undefined;
   96179:                     r4 = undefined;
   96180:                     r5 = undefined;
   96181:                     r14 = undefined;
~~~

### Source around line 96228

~~~text
   96222: case 144:
   96223:                     r13 = r7;
   96224:                     r16 = r13.expirationTime;
   96225:                     r13 = r8;
   96226:                     if(!(r16 > r13)) { _fun4415_ip = 177; continue _fun4415 }
   96227: case 160:
   96228:                     r13 = _closure0_slot23;
   96229:                     r13 = r13.bind(r2)();
   96230:                     r10 = r15;
   96231:                     if(r13) { _fun4415_ip = 433; continue _fun4415 }
   96232: case 177:
   96233:                     r13 = _closure0_slot9;
   96234:                     r7 = r13;
   96235:                     r13 = r13.callback;
   96236:                     r14 = r13;
~~~

### Source around line 96290

~~~text
   96284: case 366:
   96285:                     r13 = r7;
   96286:                     r16 = r13.expirationTime;
   96287:                     r13 = r8;
   96288:                     if(!(r16 > r13)) { _fun4415_ip = 177; continue _fun4415 }
   96289: case 385:
   96290:                     r13 = _closure0_slot23;
   96291:                     r13 = r13.bind(r2)();
   96292:                     r10 = r15;
   96293:                     if(r13) { _fun4415_ip = 433; continue _fun4415 }
   96294: case 399:
   96295:                     _fun4415_ip = 177; continue _fun4415;
   96296: case 404:
   96297:                     r13 = _closure0_slot9;
   96298:                     r7 = r13;
~~~

### Source around line 127650

~~~text
  127644:                     return r1;
  127645: case 389:
  127646:                     r1 = 'σ';
  127647:                     return r1;
  127648:                 }
  127649:             };
  127650:             var _closure0_slot23 = r4;
  127651:             r4 = function(a0, a1) { // Original name: hasCodePointInRanges
  127652:                 _fun5112: for(var _fun5112_ip = 0; ; ) switch(_fun5112_ip) {
  127653: case 0:
  127654:                     r8 = a0;
  127655:                     r7 = a1;
  127656:                     r6 = r8.length;
  127657:                     r0 = 0;
  127658:                     r5 = r0 < r6;
~~~

### Source around line 128098

~~~text
  128092:                             r14 = /\p{Default_Ignorable_Code_Point}/u;
  128093:                             r13 = r14.test;
  128094:                             r12 = r10;
  128095:                             r12 = r13.bind(r14)(r12);
  128096:                             if(r12) { _fun31364_ip = 201; continue _fun31364 }
  128097: case 112:
  128098:                             r14 = _closure0_slot23;
  128099:                             r13 = r10;
  128100:                             r12 = r9;
  128101:                             r12 = r14.bind(r4)(r13, r12);
  128102:                             r8 = r12;
  128103:                             if(r12) { _fun31364_ip = 186; continue _fun31364 }
  128104: case 134:
  128105:                             r14 = _closure0_slot16;
  128106:                             r13 = r14.indexOf;
~~~

### Source around line 141951

~~~text
  141945: case 201:
  141946:                     if(!(r8 == r2)) { _fun5261_ip = 215; continue _fun5261 }
  141947: case 205:
  141948:                     r7 = _closure0_slot19;
  141949:                     r8 = r7.printFunctionName;
  141950: case 215:
  141951:                     r7 = _closure0_slot23;
  141952:                     if(!(typeof r7 !== 'object')) { _fun5261_ip = 235; continue _fun5261 }
  141953: case 227:
  141954:                     r19 = 'Trying to call a non-function';
  141955:                     r7 = throwTypeError(r20);
  141956: case 235:
  141957:                     r3 = r5 == r2;
  141958:                     r7 = undefined;
  141959:                     if(r3) { _fun5261_ip = 250; continue _fun5261 }
~~~

### Source around line 142201

~~~text
  142195:             var _closure0_slot21 = r3;
  142196:             r3 = function(a0) { // Original name: getPrintFunctionName, environment: r10
  142197:             };
  142198:             var _closure0_slot22 = r3;
  142199:             r3 = function(a0) { // Original name: getEscapeRegex, environment: r10
  142200:             };
  142201:             var _closure0_slot23 = r3;
  142202:             r3 = function(a0) { // Original name: getEscapeString, environment: r10
  142203:             };
  142204:             var _closure0_slot24 = r3;
  142205:             r3 = function(a0) { // Original name: getConfig, environment: r10
  142206:                 _fun5270: for(var _fun5270_ip = 0; ; ) switch(_fun5270_ip) {
  142207: case 0:
  142208:                     r7 = a0;
  142209:                     r1 = null;
~~~

### Source around line 142349

~~~text
  142343:                     r4 = r4.compareKeys;
  142344:                     _fun5270_ip = 258; continue _fun5270;
  142345: case 252:
  142346:                     r4 = r7.compareKeys;
  142347: case 258:
  142348:                     r3[2] = r4;
  142349:                     r4 = _closure0_slot23;
  142350:                     if(!(typeof r4 !== 'object')) { _fun5270_ip = 282; continue _fun5270 }
  142351: case 274:
  142352:                     r14 = 'Trying to call a non-function';
  142353:                     r4 = throwTypeError(r15);
  142354: case 282:
  142355:                     r2 = r7 == r1;
  142356:                     r4 = undefined;
  142357:                     if(r2) { _fun5270_ip = 297; continue _fun5270 }
~~~

### Source around line 155610

~~~text
  155604:                     r2[4] = r3;
  155605:                     r1 = r2;
  155606: case 147:
  155607:                     return r1;
  155608:                 }
  155609:             };
  155610:             var _closure0_slot23 = r9;
  155611:             r1 = {'Value': null, 'ValueXY': null, 'Color': null, 'Interpolation': null, 'Node': null, 'decay': null, 'timing': null, 'spring': null, 'add': null, 'subtract': null, 'divide': null, 'multiply': null, 'modulo': null, 'diffClamp': null, 'delay': null, 'sequence': null, 'parallel': null, 'stagger': null, 'loop': null, 'event': null, 'createAnimatedComponent': null, 'attachNativeEvent': null, 'forkEvent': null, 'unforkEvent': null, 'Event': null};
  155612:             r17 = r17.default;
  155613:             r1[0] = r17;
  155614:             r16 = r16.default;
  155615:             r1[1] = r16;
  155616:             r15 = r15.default;
  155617:             r1[2] = r15;
  155618:             r14 = r14.default;
~~~

### Source around line 155713

~~~text
  155707:                     r3 = _closure0_slot22;
  155708:                     r4 = r5.map;
  155709:                     r2 = function(a0, a1) { // Environment: r2
  155710:                         _fun23325: for(var _fun23325_ip = 0; ; ) switch(_fun23325_ip) {
  155711: case 0:
  155712:                             r3 = _closure0_slot21;
  155713:                             r4 = _closure0_slot23;
  155714:                             r6 = _closure1_slot0;
  155715:                             r5 = a1;
  155716:                             r8 = r6 * r5;
  155717:                             if(!(typeof r4 !== 'object')) { _fun23325_ip = 41; continue _fun23325 }
  155718: case 33:
  155719:                             r11 = 'Trying to call a non-function';
  155720:                             r4 = throwTypeError(r12);
  155721: case 41:
~~~

### Source around line 172667

~~~text
  172661:             r0 = 0.001;
  172662:             var _closure0_slot18 = r0;
  172663:             r2 = false;
  172664:             var _closure0_slot19 = r2;
  172665:             r7 = '';
  172666:             var _closure0_slot20 = r7;
  172667:             var _closure0_slot23 = r1;
  172668:             r3 = r3.default;
  172669:             // Unsupported instruction: 000002b8: <CreateDerivedClass>: <Reg8: 3, Reg8: 7, Reg8: 4, Reg8: 3, UInt16: 5937>;
  172670:             r9 = r7;
  172671:             r8 = 'scrollToEnd';
  172672:             r7 = function(a0) { // Original name: scrollToEnd
  172673:                 _fun5938: for(var _fun5938_ip = 0; ; ) switch(_fun5938_ip) {
  172674: case 0:
  172675:                     r3 = a0;
~~~

### Source around line 173234

~~~text
  173228: case 34:
  173229:                     r1 = 0;
  173230:                     if(!(r6 >= r1)) { _fun5952_ip = 64; continue _fun5952 }
  173231: case 40:
  173232:                     if(!(r6 < r7)) { _fun5952_ip = 64; continue _fun5952 }
  173233: case 44:
  173234:                     r12 = _closure0_slot23;
  173235:                     r11 = r12._getItemKey;
  173236:                     r11 = r11.bind(r12)(r9, r6);
  173237:                     if(!(r11 !== r8)) { _fun5952_ip = 111; continue _fun5952 }
  173238: case 64:
  173239:                     r0 = 0;
  173240:                     r4 = r0 < r7;
  173241:                     r2 = 1;
  173242:                     if(!r4) { _fun5952_ip = 107; continue _fun5952 }
~~~

### Source around line 173244

~~~text
  173238: case 64:
  173239:                     r0 = 0;
  173240:                     r4 = r0 < r7;
  173241:                     r2 = 1;
  173242:                     if(!r4) { _fun5952_ip = 107; continue _fun5952 }
  173243: case 76:
  173244:                     r12 = _closure0_slot23;
  173245:                     r11 = r12._getItemKey;
  173246:                     r11 = r11.bind(r12)(r9, r0);
  173247:                     r1 = r0;
  173248:                     if(!(r11 !== r8)) { _fun5952_ip = 109; continue _fun5952 }
  173249: case 99:
  173250:                     r0 = r1 + r2;
  173251:                     if(r0 < r7) { _fun5952_ip = 76; continue _fun5952 }
  173252: case 107:
~~~

### Source around line 173268

~~~text
  173262:             r7 = function(a0, a1) { // Original name: _getItemKey, environment: r4
  173263:                 r4 = a0;
  173264:                 r3 = a1;
  173265:                 r1 = r4.getItem;
  173266:                 r0 = r4.data;
  173267:                 r2 = r1.bind(r4)(r0, r3);
  173268:                 r1 = _closure0_slot23;
  173269:                 r0 = r1._keyExtractor;
  173270:                 r0 = r0.bind(r1)(r2, r3, r4);
  173271:                 return r0;
  173272:             };
  173273:             r3[8] = r7;
  173274:             r8 = '_createRenderMask';
  173275:             r7 = function(a0, a1, a2) { // Original name: _createRenderMask, environment: r4
  173276:                 _fun5954: for(var _fun5954_ip = 0; ; ) switch(_fun5954_ip) {
~~~

### Source around line 173356

~~~text
  173350:                     r4 = r5.initialScrollIndex;
  173351:                     if(!(r4 != r3)) { _fun5954_ip = 263; continue _fun5954 }
  173352: case 253:
  173353:                     r4 = r5.initialScrollIndex;
  173354:                     if(!(r4 <= r6)) { _fun5954_ip = 289; continue _fun5954 }
  173355: case 263:
  173356:                     r7 = _closure0_slot23;
  173357:                     r4 = r7._initialRenderRegion;
  173358:                     r7 = r4.bind(r7)(r5);
  173359:                     r4 = r0.addCells;
  173360:                     r4 = r4.bind(r0)(r7);
  173361: case 289:
  173362:                     r4 = r5.stickyHeaderIndices;
  173363:                     if(!(r4 != r3)) { _fun5954_ip = 340; continue _fun5954 }
  173364: case 299:
~~~

### Source around line 173368

~~~text
  173362:                     r4 = r5.stickyHeaderIndices;
  173363:                     if(!(r4 != r3)) { _fun5954_ip = 340; continue _fun5954 }
  173364: case 299:
  173365:                     r3 = r4.length;
  173366:                     if(!(r3 > r6)) { _fun5954_ip = 340; continue _fun5954 }
  173367: case 308:
  173368:                     r3 = _closure0_slot23;
  173369:                     r2 = r3._ensureClosestStickyHeader;
  173370:                     r13 = r1.first;
  173371:                     r17 = r3;
  173372:                     r16 = r5;
  173373:                     r15 = r4;
  173374:                     r14 = r0;
  173375:                     r1 = r18[r2](r17, r16, r15, r14, r13);
  173376: case 340:
~~~

### Source around line 173554

~~~text
  173548: case 227:
  173549:                     r17 = r7.last;
  173550:                     r16 = r4.bind(r2)(r6);
  173551:                     r15 = r7;
  173552:                     if(!(r17 >= r16)) { _fun5957_ip = 261; continue _fun5957 }
  173553: case 245:
  173554:                     r17 = _closure0_slot23;
  173555:                     r16 = r17._constrainToItemCount;
  173556:                     r15 = r16.bind(r17)(r7, r8);
  173557: case 261:
  173558:                     return r15;
  173559: case 263:
  173560:                     r11 = r14 * r11;
  173561:                     r15 = 0;
  173562:                     if(!(r12 < r11)) { _fun5957_ip = 290; continue _fun5957 }
~~~

### Source around line 173604

~~~text
  173598: case 407:
  173599:                     r9 = r7.last;
  173600:                     r6 = r4.bind(r2)(r6);
  173601:                     r4 = r7;
  173602:                     if(!(r9 >= r6)) { _fun5957_ip = 441; continue _fun5957 }
  173603: case 425:
  173604:                     r6 = _closure0_slot23;
  173605:                     r5 = r6._constrainToItemCount;
  173606:                     r4 = r5.bind(r6)(r7, r8);
  173607: case 441:
  173608:                     return r4;
  173609:                 }
  173610:             };
  173611:             r9[8] = r7;
  173612:             r8 = '_findFirstChildWithMore';
~~~

### Source around line 173744

~~~text
  173738:                     r5 = r9.data;
  173739:                     r5 = r6.bind(r9)(r5);
  173740:                     r2 = r5 > r8;
  173741:                     r5 = null;
  173742:                     if(!r2) { _fun5961_ip = 124; continue _fun5961 }
  173743: case 108:
  173744:                     r10 = _closure0_slot23;
  173745:                     r6 = r10._getItemKey;
  173746:                     r5 = r6.bind(r10)(r9, r8);
  173747: case 124:
  173748:                     r6 = r9.maintainVisibleContentPosition;
  173749:                     r2 = r6 != r1;
  173750:                     r11 = null;
  173751:                     if(!r2) { _fun5961_ip = 220; continue _fun5961 }
  173752: case 139:
~~~

### Source around line 173769

~~~text
  173763: case 163:
  173764:                     r10 = r3.renderMask;
  173765:                     r6 = r10.numCells;
  173766:                     r6 = r6.bind(r10)();
  173767:                     r6 = r7 - r6;
  173768:                     r10 = r6 + r8;
  173769:                     r7 = _closure0_slot23;
  173770:                     r6 = r7._findItemIndexWithKey;
  173771:                     r7 = r6.bind(r7)(r9, r12, r10);
  173772:                     r2 = r7 != r1;
  173773:                     r6 = null;
  173774:                     if(!r2) { _fun5961_ip = 217; continue _fun5961 }
  173775: case 213:
  173776:                     r6 = r7 - r8;
  173777: case 217:
~~~

### Source around line 173780

~~~text
  173774:                     if(!r2) { _fun5961_ip = 217; continue _fun5961 }
  173775: case 213:
  173776:                     r6 = r7 - r8;
  173777: case 217:
  173778:                     r11 = r6;
  173779: case 220:
  173780:                     r8 = _closure0_slot23;
  173781:                     r6 = r8._constrainToItemCount;
  173782:                     r1 = r11 != r1;
  173783:                     r10 = r3.cellsAroundViewport;
  173784:                     if(r1) { _fun5961_ip = 248; continue _fun5961 }
  173785: case 243:
  173786:                     r4 = r10;
  173787:                     _fun5961_ip = 291; continue _fun5961;
  173788: case 248:
~~~

### Source around line 173863

~~~text
  173857:                     r7 = r5;
  173858:                     r6 = undefined;
  173859:                     r5 = r7;
  173860:                     if(!r3) { _fun5962_ip = 469; continue _fun5962 }
  173861: case 164:
  173862:                     r34 = r12.bind(r2)(r14, r7);
  173863:                     r27 = _closure0_slot23;
  173864:                     r26 = r27._keyExtractor;
  173865:                     r25 = r24.props;
  173866:                     r26 = r26.bind(r27)(r34, r7, r25);
  173867:                     var _closure2_slot0 = r26;
  173868:                     r27 = r24._indicesToKeys;
  173869:                     r25 = r27.set;
  173870:                     r25 = r25.bind(r27)(r7, r26);
  173871:                     r27 = r19.has;
~~~

### Source around line 175524

~~~text
  175518: case 103:
  175519:                     r0 = undefined;
  175520:                     return r0;
  175521:                 }
  175522:             };
  175523:             r9[8] = r7;
  175524:             _closure0_slot23 = r3;
  175525:             var _closure0_slot24 = r3;
  175526:             r6 = r6.VirtualizedListContext;
  175527:             r3['contextType'] = r6;
  175528:             r7 = r5.StyleSheet;
  175529:             r6 = r7.create;
  175530:             r5 = {'verticallyInverted': null, 'horizontallyInverted': null, 'debug': null, 'debugOverlayBase': null, 'debugOverlay': null, 'debugOverlayFrame': null, 'debugOverlayFrameLast': null, 'debugOverlayFrameVis': null};
  175531:             r8 = {'transform': null};
  175532:             r9 = new Array(1);
~~~

### Source around line 181925

~~~text
  181919:             r8[0] = r9;
  181920:             r5 = r8;
  181921: case 856:
  181922:             var _closure0_slot22 = r5;
  181923:             r5 = r6[r22];
  181924:             r9 = r7.bind(r1)(r5);
  181925:             var _closure0_slot23 = r9;
  181926:             var _closure0_slot0 = r9;
  181927:             var _closure0_slot1 = r1;
  181928:             if(!r9) { _fun397_ip = 898; continue _fun397 }
  181929: case 887:
  181930:             r8 = r9.__esModule;
  181931:             r5 = r9;
  181932:             if(r8) { _fun397_ip = 947; continue _fun397 }
  181933: case 898:
~~~

### Source around line 182656

~~~text
  182650:                     r17 = r9.default;
  182651:                     r9 = r16.style;
  182652:                     r9 = r17.bind(r3)(r9);
  182653:                     r9 = r11.bind(r3)(r9);
  182654:                     r20 = r9.outer;
  182655:                     r17 = r9.inner;
  182656:                     r8 = _closure0_slot23;
  182657:                     r9 = r8.cloneElement;
  182658:                     r8 = {'style': null};
  182659:                     r19 = r15.default;
  182660:                     r11 = r19.compose;
  182661:                     r11 = r11.bind(r19)(r18, r20);
  182662:                     r8[0] = r11;
  182663:                     r11 = r7.jsx;
  182664:                     r7 = {};
~~~

### Source around line 222563

~~~text
  222557:                     r17[2] = r21;
  222558:                     r17 = r20.bind(r0)(r19, r17);
  222559:                     r14[44] = r17;
  222560:                     r20 = r16.jsx;
  222561:                     r19 = r15.Screen;
  222562:                     r17 = {'name': 'Create Story', 'component': null, 'options': null};
  222563:                     r21 = _closure0_slot23;
  222564:                     r21 = r21.default;
  222565:                     r17[1] = r21;
  222566:                     r21 = function() { // Original name: options, environment: r18
  222567:                         r0 = {'title': null};
  222568:                         r1 = _closure0_slot75;
  222569:                         r3 = r1.i18n;
  222570:                         r2 = r3.t;
  222571:                         r1 = 'screenTitle.createStory';
~~~

### Source around line 223107

~~~text
  223101:             if(r11) { _fun620_ip = 1267; continue _fun620 }
  223102: case 1254:
  223103:             r11 = {'default': null};
  223104:             r11[0] = r12;
  223105:             r10 = r11;
  223106: case 1267:
  223107:             var _closure0_slot23 = r10;
  223108:             r10 = r7[r26];
  223109:             r12 = r8.bind(r0)(r10);
  223110:             if(!r12) { _fun620_ip = 1294; continue _fun620 }
  223111: case 1283:
  223112:             r11 = r12.__esModule;
  223113:             r10 = r12;
  223114:             if(r11) { _fun620_ip = 1307; continue _fun620 }
  223115: case 1294:
~~~

### Source around line 225744

~~~text
  225738:         r5 = 'useTheme';
  225739:         r5 = r7.bind(r8)(r9, r5, r6);
  225740:         r8 = r2.Object;
  225741:         r7 = r8.defineProperty;
  225742:         r6 = {'enumerable': true, 'get': null};
  225743:         r5 = function() { // Original name: get, environment: r1
  225744:             r0 = _closure0_slot23;
  225745:             r0 = r0.useFocusEffect;
  225746:             return r0;
  225747:         };
  225748:         r6[1] = r5;
  225749:         r5 = 'useFocusEffect';
  225750:         r5 = r7.bind(r8)(r9, r5, r6);
  225751:         r8 = r2.Object;
  225752:         r7 = r8.defineProperty;
~~~

### Source around line 225985

~~~text
  225979:                 return r0;
  225980:             }
  225981:         };
  225982:         r5 = r6.bind(r7)(r5);
  225983:         r5 = r3[r22];
  225984:         r5 = r4.bind(r0)(r5);
  225985:         var _closure0_slot23 = r5;
  225986:         r5 = r3[r23];
  225987:         r5 = r4.bind(r0)(r5);
  225988:         var _closure0_slot24 = r5;
  225989:         r5 = r3[r24];
  225990:         r5 = r4.bind(r0)(r5);
  225991:         var _closure0_slot25 = r5;
  225992:         r5 = r3[r25];
  225993:         r5 = r4.bind(r0)(r5);
~~~

### Source around line 226088

~~~text
  226082:             r4 = {'value': true};
  226083:             r4 = r6.bind(r7)(r9, r5, r4);
  226084:             r7 = r8.Object;
  226085:             r6 = r7.defineProperty;
  226086:             r5 = {'enumerable': true, 'get': null};
  226087:             r4 = function() { // Original name: get, environment: r2
  226088:                 r0 = _closure0_slot23;
  226089:                 return r0;
  226090:             };
  226091:             r5[1] = r4;
  226092:             r4 = 'BaseNavigationContainer';
  226093:             r4 = r6.bind(r7)(r9, r4, r5);
  226094:             r4 = r1[r0];
  226095:             r0 = undefined;
  226096:             r4 = r3.bind(r0)(r4);
~~~

### Source around line 227143

~~~text
  227137:                     r2[1] = r5;
  227138:                     r2 = r4.bind(r0)(r3, r2);
  227139:                     return r2;
  227140:                 }
  227141:             };
  227142:             r1 = r3.bind(r4)(r1);
  227143:             var _closure0_slot23 = r1;
  227144:             return r0;
  227145:         }
  227146:     };
  227147:     r3 = r8.bind(r2)(r3, r7, r6);
  227148:     r8 = r0.__d;
  227149:     r7 = 620;
  227150:     r6 = [621, 622, 624, 628, 627, 630];
  227151:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
~~~

### Source around line 248760

~~~text
  248754:                             r7 = {'state': null, 'getState': null, 'children': null};
  248755:                             r15 = _closure1_slot34;
  248756:                             r7[0] = r15;
  248757:                             r10 = r10.getState;
  248758:                             r7[1] = r10;
  248759:                             r12 = r14.jsx;
  248760:                             r10 = _closure0_slot23;
  248761:                             r10 = r10.FocusedRouteKeyContext;
  248762:                             r11 = r10.Provider;
  248763:                             r10 = {'value': null, 'children': null};
  248764:                             r17 = r15.routes;
  248765:                             r15 = r15.index;
  248766:                             r15 = r17[r15];
  248767:                             r15 = r15.key;
  248768:                             r10[0] = r15;
~~~

### Source around line 248955

~~~text
  248949:             var _closure0_slot21 = r5;
  248950:             r5 = r3[r24];
  248951:             r5 = r4.bind(r0)(r5);
  248952:             var _closure0_slot22 = r5;
  248953:             r5 = r3[r25];
  248954:             r5 = r4.bind(r0)(r5);
  248955:             var _closure0_slot23 = r5;
  248956:             r5 = r3[r26];
  248957:             r5 = r4.bind(r0)(r5);
  248958:             var _closure0_slot24 = r5;
  248959:             r5 = r3[r27];
  248960:             r5 = r4.bind(r0)(r5);
  248961:             var _closure0_slot25 = r5;
  248962:             r5 = r3[r28];
  248963:             r5 = r4.bind(r0)(r5);
~~~

### Source around line 261102

~~~text
  261096:             r1 = 'SafeAreaProviderCompat';
  261097:             r1 = r4.bind(r5)(r6, r1, r3);
  261098:             r5 = r7.Object;
  261099:             r4 = r5.defineProperty;
  261100:             r3 = {'enumerable': true, 'get': null};
  261101:             r1 = function() { // Original name: get, environment: r2
  261102:                 r0 = _closure0_slot23;
  261103:                 r0 = r0.Screen;
  261104:                 return r0;
  261105:             };
  261106:             r3[1] = r1;
  261107:             r1 = 'Screen';
  261108:             r1 = r4.bind(r5)(r6, r1, r3);
  261109:             r5 = r7.Object;
  261110:             r4 = r5.defineProperty;
~~~

### Source around line 261270

~~~text
  261264:             var _closure0_slot21 = r10;
  261265:             r10 = r8[r26];
  261266:             r10 = r9.bind(r0)(r10);
  261267:             var _closure0_slot22 = r10;
  261268:             r10 = r8[r27];
  261269:             r10 = r9.bind(r0)(r10);
  261270:             var _closure0_slot23 = r10;
  261271:             r10 = r8[r28];
  261272:             r10 = r9.bind(r0)(r10);
  261273:             var _closure0_slot24 = r10;
  261274:             r10 = r8[r29];
  261275:             r10 = r9.bind(r0)(r10);
  261276:             var _closure0_slot25 = r10;
  261277:             r8 = r8[r30];
  261278:             r9 = r9.bind(r0)(r8);
~~~

### Source around line 286929

~~~text
  286923:             r4 = 'getMainCarrier';
  286924:             r4 = r6.bind(r7)(r9, r4, r5);
  286925:             r7 = r8.Object;
  286926:             r6 = r7.defineProperty;
  286927:             r5 = {'enumerable': true, 'get': null};
  286928:             r4 = function() { // Original name: get, environment: r2
  286929:                 r0 = _closure0_slot23;
  286930:                 r0 = r0.closeSession;
  286931:                 return r0;
  286932:             };
  286933:             r5[1] = r4;
  286934:             r4 = 'closeSession';
  286935:             r4 = r6.bind(r7)(r9, r4, r5);
  286936:             r7 = r8.Object;
  286937:             r6 = r7.defineProperty;
~~~

### Source around line 286940

~~~text
  286934:             r4 = 'closeSession';
  286935:             r4 = r6.bind(r7)(r9, r4, r5);
  286936:             r7 = r8.Object;
  286937:             r6 = r7.defineProperty;
  286938:             r5 = {'enumerable': true, 'get': null};
  286939:             r4 = function() { // Original name: get, environment: r2
  286940:                 r0 = _closure0_slot23;
  286941:                 r0 = r0.makeSession;
  286942:                 return r0;
  286943:             };
  286944:             r5[1] = r4;
  286945:             r4 = 'makeSession';
  286946:             r4 = r6.bind(r7)(r9, r4, r5);
  286947:             r7 = r8.Object;
  286948:             r6 = r7.defineProperty;
~~~

### Source around line 286951

~~~text
  286945:             r4 = 'makeSession';
  286946:             r4 = r6.bind(r7)(r9, r4, r5);
  286947:             r7 = r8.Object;
  286948:             r6 = r7.defineProperty;
  286949:             r5 = {'enumerable': true, 'get': null};
  286950:             r4 = function() { // Original name: get, environment: r2
  286951:                 r0 = _closure0_slot23;
  286952:                 r0 = r0.updateSession;
  286953:                 return r0;
  286954:             };
  286955:             r5[1] = r4;
  286956:             r4 = 'updateSession';
  286957:             r4 = r6.bind(r7)(r9, r4, r5);
  286958:             r7 = r8.Object;
  286959:             r6 = r7.defineProperty;
~~~

### Source around line 291021

~~~text
  291015:             var _closure0_slot21 = r4;
  291016:             r4 = r1[r22];
  291017:             r4 = r3.bind(r0)(r4);
  291018:             var _closure0_slot22 = r4;
  291019:             r4 = r1[r23];
  291020:             r4 = r3.bind(r0)(r4);
  291021:             var _closure0_slot23 = r4;
  291022:             r4 = r1[r24];
  291023:             r4 = r3.bind(r0)(r4);
  291024:             var _closure0_slot24 = r4;
  291025:             r4 = r1[r25];
  291026:             r4 = r3.bind(r0)(r4);
  291027:             var _closure0_slot25 = r4;
  291028:             r4 = r1[r26];
  291029:             r4 = r3.bind(r0)(r4);
~~~

### checkpointRecording enclosing manager context 1 (source line 933604)

~~~text
  929604:                 };
  929605:                 return r1;
  929606:             };
  929607:             r1 = this;
  929608:             r1 = r3.bind(r0)(r2, r1, r4);
  929609:             return r1;
  929610:         };
  929611:         r2['readDirectoryAsync'] = r3;
  929612:         r3 = async function() { // Original name: getFreeDiskStorageAsync, environment: r1
  929613:             r0 = undefined;
  929614:             r1 = undefined;
  929615:             r1 = arguments;
  929616:             r4 = r1;
  929617:             r3 = makeAsyncIterator;
  929618:             r2 = function* () { // Original name: ?anon_0_getFreeDiskStorageAsync, environment: r1
  929619:                 r0 = 0;
  929620:                 var _closure1_slot0 = r0;
  929621:                 r1 = function* () { // Original name: ?anon_0_getFreeDiskStorageAsync, environment: r1
  929622:                     _fun34588: for(var _fun34588_ip = 0; ; ) switch(_fun34588_ip) {
  929623: case 0:
  929624:                         r0 = _closure1_slot0;
  929625:                         r2 = r0;
  929626:                         r4 = 2;
  929627:                         if(!(r0 !== r4)) { _fun34588_ip = 146; continue _fun34588 }
  929628: case 20:
  929629:                         r0 = arguments[1];
  929630:                         r3 = arguments[0];
  929631:                         r5 = r2;
  929632:                         r6 = 3;
  929633:                         if(!(r5 !== r6)) { _fun34588_ip = 113; continue _fun34588 }
  929634: case 36: // try_start_0
  929635:                         r2 = r4;
  929636:                         _closure1_slot0 = r4;
  929637:                         r5 = 1;
  929638:                         if(!(r3 !== r5)) { _fun34588_ip = 93; continue _fun34588 }
  929639: case 50:
  929640:                         if(!(r3 !== r4)) { _fun34588_ip = 74; continue _fun34588 }
  929641: case 54:
  929642:                         r8 = _closure0_slot0;
  929643:                         r7 = 'getFreeDiskStorageAsync';
  929644:                         r5 = 0;
  929645:                         r5 = r8.bind(r5)(r7);
  929646:                         throw r5;
  929647: case 74:
  929648:                         r2 = r6;
  929649:                         _closure1_slot0 = r6;
  929650: case 81: // try_end0
  929651:                         r5 = {'value': null, 'done': true};
  929652:                         r5[0] = r0;
  929653:                         return r5;
  929654: case 93: // try_start_1
  929655:                         r2 = r6;
  929656:                         _closure1_slot0 = r6;
  929657:                         throw r0;
  929658: case 102: // try_end1 // catch_target0 // catch_target1
  929659:                         CatchBlockStart(arg_register=5);
  929660:                         r2 = r6;
  929661:                         _closure1_slot0 = r6;
  929662:                         throw r5;
  929663: case 113:
  929664:                         r5 = 1;
  929665:                         if(!(r3 !== r5)) { _fun34588_ip = 144; continue _fun34588 }
  929666: case 120:
  929667:                         if(!(r3 !== r4)) { _fun34588_ip = 132; continue _fun34588 }
  929668: case 124:
  929669:                         r3 = {'value': undefined, 'done': true};
  929670:                         return r3;
  929671: case 132:
  929672:                         r3 = {'value': null, 'done': true};
  929673:                         r3[0] = r0;
  929674:                         return r3;
  929675: case 144:
  929676:                         throw r0;
  929677: case 146:
  929678:                         r0 = 3;
  929679:                         r2 = r0;
  929680:                         _closure1_slot0 = r0;
  929681:                         r9 = 'Generator functions may not be called on executing generators';
  929682:                         r0 = throwTypeError(r10);
  929683:                     }
  929684:                 };
  929685:                 return r1;
  929686:             };
  929687:             r1 = this;
  929688:             r1 = r3.bind(r0)(r2, r1, r4);
  929689:             return r1;
  929690:         };
  929691:         r2['getFreeDiskStorageAsync'] = r3;
  929692:         r3 = async function() { // Original name: getTotalDiskCapacityAsync, environment: r1
  929693:             r0 = undefined;
  929694:             r1 = undefined;
  929695:             r1 = arguments;
  929696:             r4 = r1;
  929697:             r3 = makeAsyncIterator;
  929698:             r2 = function* () { // Original name: ?anon_0_getTotalDiskCapacityAsync, environment: r1
  929699:                 r0 = 0;
  929700:                 var _closure1_slot0 = r0;
  929701:                 r1 = function* () { // Original name: ?anon_0_getTotalDiskCapacityAsync, environment: r1
  929702:                     _fun34589: for(var _fun34589_ip = 0; ; ) switch(_fun34589_ip) {
  929703: case 0:
  929704:                         r0 = _closure1_slot0;
  929705:                         r2 = r0;
  929706:                         r4 = 2;
  929707:                         if(!(r0 !== r4)) { _fun34589_ip = 146; continue _fun34589 }
  929708: case 20:
  929709:                         r0 = arguments[1];
  929710:                         r3 = arguments[0];
  929711:                         r5 = r2;
  929712:                         r6 = 3;
  929713:                         if(!(r5 !== r6)) { _fun34589_ip = 113; continue _fun34589 }
  929714: case 36: // try_start_0
  929715:                         r2 = r4;
  929716:                         _closure1_slot0 = r4;
  929717:                         r5 = 1;
  929718:                         if(!(r3 !== r5)) { _fun34589_ip = 93; continue _fun34589 }
  929719: case 50:
  929720:                         if(!(r3 !== r4)) { _fun34589_ip = 74; continue _fun34589 }
  929721: case 54:
  929722:                         r8 = _closure0_slot0;
  929723:                         r7 = 'getTotalDiskCapacityAsync';
  929724:                         r5 = 0;
  929725:                         r5 = r8.bind(r5)(r7);
  929726:                         throw r5;
  929727: case 74:
  929728:                         r2 = r6;
  929729:                         _closure1_slot0 = r6;
  929730: case 81: // try_end0
  929731:                         r5 = {'value': null, 'done': true};
  929732:                         r5[0] = r0;
  929733:                         return r5;
  929734: case 93: // try_start_1
  929735:                         r2 = r6;
  929736:                         _closure1_slot0 = r6;
  929737:                         throw r0;
  929738: case 102: // try_end1 // catch_target0 // catch_target1
  929739:                         CatchBlockStart(arg_register=5);
  929740:                         r2 = r6;
  929741:                         _closure1_slot0 = r6;
  929742:                         throw r5;
  929743: case 113:
  929744:                         r5 = 1;
  929745:                         if(!(r3 !== r5)) { _fun34589_ip = 144; continue _fun34589 }
  929746: case 120:
  929747:                         if(!(r3 !== r4)) { _fun34589_ip = 132; continue _fun34589 }
  929748: case 124:
  929749:                         r3 = {'value': undefined, 'done': true};
  929750:                         return r3;
  929751: case 132:
  929752:                         r3 = {'value': null, 'done': true};
  929753:                         r3[0] = r0;
  929754:                         return r3;
  929755: case 144:
  929756:                         throw r0;
  929757: case 146:
  929758:                         r0 = 3;
  929759:                         r2 = r0;
  929760:                         _closure1_slot0 = r0;
  929761:                         r9 = 'Generator functions may not be called on executing generators';
  929762:                         r0 = throwTypeError(r10);
  929763:                     }
  929764:                 };
  929765:                 return r1;
  929766:             };
  929767:             r1 = this;
  929768:             r1 = r3.bind(r0)(r2, r1, r4);
  929769:             return r1;
  929770:         };
  929771:         r2['getTotalDiskCapacityAsync'] = r3;
  929772:         r3 = async function(a0, a1) { // Original name: downloadAsync, environment: r1
  929773:             r0 = undefined;
  929774:             r1 = undefined;
  929775:             r1 = arguments;
  929776:             r4 = r1;
  929777:             r3 = makeAsyncIterator;
  929778:             r2 = function* (a0, a1) { // Original name: ?anon_0_downloadAsync, environment: r1
  929779:                 r2 = arguments[2];
  929780:                 var _closure1_slot0 = r2;
  929781:                 r0 = 0;
  929782:                 var _closure1_slot2 = r0;
  929783:                 var _closure1_slot3 = r0;
  929784:                 r1 = function* (a0, a1) { // Original name: ?anon_0_downloadAsync, environment: r1
  929785:                     _fun34590: for(var _fun34590_ip = 0; ; ) switch(_fun34590_ip) {
  929786: case 0:
  929787:                         r0 = _closure1_slot3;
  929788:                         r2 = r0;
  929789:                         r4 = 2;
  929790:                         if(!(r0 !== r4)) { _fun34590_ip = 223; continue _fun34590 }
  929791: case 20:
  929792:                         r0 = a1;
  929793:                         r3 = a0;
  929794:                         r5 = r2;
  929795:                         r6 = 3;
  929796:                         if(!(r5 !== r6)) { _fun34590_ip = 190; continue _fun34590 }
  929797: case 39: // try_start_0
  929798:                         r2 = r4;
  929799:                         _closure1_slot3 = r4;
  929800:                         r5 = _closure1_slot2;
  929801:                         r8 = 0;
  929802:                         if(!(r8 !== r5)) { _fun34590_ip = 114; continue _fun34590 }
  929803: case 56:
  929804:                         r5 = 1;
  929805:                         if(!(r3 !== r5)) { _fun34590_ip = 105; continue _fun34590 }
  929806: case 63:
  929807:                         if(!(r3 !== r4)) { _fun34590_ip = 86; continue _fun34590 }
  929808: case 67:
  929809:                         r5 = _closure1_slot1;
  929810:                         r7 = _env_r5_slot0;
  929811:                         r5 = 'downloadAsync';
  929812:                         r5 = r7.bind(r8)(r5);
  929813:                         throw r5;
  929814: case 86:
  929815:                         r2 = r6;
  929816:                         _closure1_slot3 = r6;
  929817: case 93: // try_end0
  929818:                         r5 = {'value': null, 'done': true};
  929819:                         r5[0] = r0;
  929820:                         return r5;
  929821: case 105: // try_start_1
  929822:                         r2 = r6;
  929823:                         _closure1_slot3 = r6;
  929824:                         throw r0;
  929825: case 114:
  929826:                         r5 = 1;
  929827:                         if(!(r3 !== r5)) { _fun34590_ip = 170; continue _fun34590 }
  929828: case 121:
  929829:                         if(!(r3 !== r4)) { _fun34590_ip = 151; continue _fun34590 }
  929830: case 125:
  929831:                         var _closure1_slot1 = r7;
  929832:                         _closure1_slot2 = r5;
  929833:                         r2 = r5;
  929834:                         _closure1_slot3 = r5;
  929835: case 143: // try_end1
  929836:                         r5 = {'value': undefined, 'done': false};
  929837:                         return r5;
  929838: case 151: // try_start_2
  929839:                         r2 = r6;
  929840:                         _closure1_slot3 = r6;
  929841: case 158: // try_end2
  929842:                         r5 = {'value': null, 'done': true};
  929843:                         r5[0] = r0;
  929844:                         return r5;
  929845: case 170: // try_start_3
  929846:                         r2 = r6;
  929847:                         _closure1_slot3 = r6;
  929848:                         throw r0;
  929849: case 179: // try_end3 // catch_target0 // catch_target1 // catch_target2 // catch_target3
  929850:                         CatchBlockStart(arg_register=5);
  929851:                         r2 = r6;
  929852:                         _closure1_slot3 = r6;
  929853:                         throw r5;
  929854: case 190:
  929855:                         r5 = 1;
  929856:                         if(!(r3 !== r5)) { _fun34590_ip = 221; continue _fun34590 }
  929857: case 197:
  929858:                         if(!(r3 !== r4)) { _fun34590_ip = 209; continue _fun34590 }
  929859: case 201:
  929860:                         r3 = {'value': undefined, 'done': true};
  929861:                         return r3;
  929862: case 209:
  929863:                         r3 = {'value': null, 'done': true};
  929864:                         r3[0] = r0;
  929865:                         return r3;
  929866: case 221:
  929867:                         throw r0;
  929868: case 223:
  929869:                         r0 = 3;
  929870:                         r2 = r0;
  929871:                         _closure1_slot3 = r0;
  929872:                         r9 = 'Generator functions may not be called on executing generators';
  929873:                         r0 = throwTypeError(r10);
  929874:                     }
  929875:                 };
  929876:                 r2 = r1.next;
  929877:                 r2 = r2.bind(r1)();
  929878:                 return r1;
  929879:             };
  929880:             r1 = this;
  929881:             r1 = r3.bind(r0)(r2, r1, r4);
  929882:             return r1;
  929883:         };
  929884:         r2['downloadAsync'] = r3;
  929885:         r1 = async function(a0, a1) { // Original name: uploadAsync, environment: r1
  929886:             r0 = undefined;
  929887:             r1 = undefined;
  929888:             r1 = arguments;
  929889:             r4 = r1;
  929890:             r3 = makeAsyncIterator;
  929891:             r2 = function* (a0, a1) { // Original name: ?anon_0_uploadAsync, environment: r1
  929892:                 r2 = arguments[2];
  929893:                 var _closure1_slot0 = r2;
  929894:                 r0 = 0;
  929895:                 var _closure1_slot2 = r0;
  929896:                 var _closure1_slot3 = r0;
  929897:                 r1 = function* (a0, a1) { // Original name: ?anon_0_uploadAsync, environment: r1
  929898:                     _fun34591: for(var _fun34591_ip = 0; ; ) switch(_fun34591_ip) {
  929899: case 0:
  929900:                         r0 = _closure1_slot3;
  929901:                         r2 = r0;
  929902:                         r4 = 2;
  929903:                         if(!(r0 !== r4)) { _fun34591_ip = 223; continue _fun34591 }
  929904: case 20:
  929905:                         r0 = a1;
  929906:                         r3 = a0;
  929907:                         r5 = r2;
  929908:                         r6 = 3;
  929909:                         if(!(r5 !== r6)) { _fun34591_ip = 190; continue _fun34591 }
  929910: case 39: // try_start_0
  929911:                         r2 = r4;
  929912:                         _closure1_slot3 = r4;
  929913:                         r5 = _closure1_slot2;
  929914:                         r8 = 0;
  929915:                         if(!(r8 !== r5)) { _fun34591_ip = 114; continue _fun34591 }
  929916: case 56:
  929917:                         r5 = 1;
  929918:                         if(!(r3 !== r5)) { _fun34591_ip = 105; continue _fun34591 }
  929919: case 63:
  929920:                         if(!(r3 !== r4)) { _fun34591_ip = 86; continue _fun34591 }
  929921: case 67:
  929922:                         r5 = _closure1_slot1;
  929923:                         r7 = _env_r5_slot0;
  929924:                         r5 = 'uploadAsync';
  929925:                         r5 = r7.bind(r8)(r5);
  929926:                         throw r5;
  929927: case 86:
  929928:                         r2 = r6;
  929929:                         _closure1_slot3 = r6;
  929930: case 93: // try_end0
  929931:                         r5 = {'value': null, 'done': true};
  929932:                         r5[0] = r0;
  929933:                         return r5;
  929934: case 105: // try_start_1
  929935:                         r2 = r6;
  929936:                         _closure1_slot3 = r6;
  929937:                         throw r0;
  929938: case 114:
  929939:                         r5 = 1;
  929940:                         if(!(r3 !== r5)) { _fun34591_ip = 170; continue _fun34591 }
  929941: case 121:
  929942:                         if(!(r3 !== r4)) { _fun34591_ip = 151; continue _fun34591 }
  929943: case 125:
  929944:                         var _closure1_slot1 = r7;
  929945:                         _closure1_slot2 = r5;
  929946:                         r2 = r5;
  929947:                         _closure1_slot3 = r5;
  929948: case 143: // try_end1
  929949:                         r5 = {'value': undefined, 'done': false};
  929950:                         return r5;
  929951: case 151: // try_start_2
  929952:                         r2 = r6;
  929953:                         _closure1_slot3 = r6;
  929954: case 158: // try_end2
  929955:                         r5 = {'value': null, 'done': true};
  929956:                         r5[0] = r0;
  929957:                         return r5;
  929958: case 170: // try_start_3
  929959:                         r2 = r6;
  929960:                         _closure1_slot3 = r6;
  929961:                         throw r0;
  929962: case 179: // try_end3 // catch_target0 // catch_target1 // catch_target2 // catch_target3
  929963:                         CatchBlockStart(arg_register=5);
  929964:                         r2 = r6;
  929965:                         _closure1_slot3 = r6;
  929966:                         throw r5;
  929967: case 190:
  929968:                         r5 = 1;
  929969:                         if(!(r3 !== r5)) { _fun34591_ip = 221; continue _fun34591 }
  929970: case 197:
  929971:                         if(!(r3 !== r4)) { _fun34591_ip = 209; continue _fun34591 }
  929972: case 201:
  929973:                         r3 = {'value': undefined, 'done': true};
  929974:                         return r3;
  929975: case 209:
  929976:                         r3 = {'value': null, 'done': true};
  929977:                         r3[0] = r0;
  929978:                         return r3;
  929979: case 221:
  929980:                         throw r0;
  929981: case 223:
  929982:                         r0 = 3;
  929983:                         r2 = r0;
  929984:                         _closure1_slot3 = r0;
  929985:                         r9 = 'Generator functions may not be called on executing generators';
  929986:                         r0 = throwTypeError(r10);
  929987:                     }
  929988:                 };
  929989:                 r2 = r1.next;
  929990:                 r2 = r2.bind(r1)();
  929991:                 return r1;
  929992:             };
  929993:             r1 = this;
  929994:             r1 = r3.bind(r0)(r2, r1, r4);
  929995:             return r1;
  929996:         };
  929997:         r2['uploadAsync'] = r1;
  929998:         r1 = function(a0, a1, a2, a3, a4) { // Original name: createDownloadResumable
  929999:             r0 = global;
  930000:             r1 = r0.HermesInternal;
  930001:             r4 = r1.concat;
  930002:             r3 = ' imported from "expo-file-system" is deprecated.\nYou can migrate to the new filesystem API using "File" and "Directory" classes or import the legacy API from "expo-file-system/legacy".\nAPI reference and examples are available in the filesystem docs: https://docs.expo.dev/versions/v54.0.0/sdk/filesystem/';
  930003:             r2 = 'createDownloadResumable';
  930004:             r1 = 'Method ';
  930005:             r2 = r4.bind(r1)(r2, r3);
  930006:             r3 = r0.console;
  930007:             r1 = r3.warn;
  930008:             r1 = r1.bind(r3)(r2);
  930009:             r0 = r0.Error;
  930010:             r1 = Object.create(r0.prototype);
  930011:             r7 = r1;
  930012:             r6 = r2;
  930013:             r0 = new r8[r0](r7, r6);
  930014:             r0 = r0 instanceof Object ? r0 : r1;
  930015:             throw r0;
  930016:         };
  930017:         r2['createDownloadResumable'] = r1;
  930018:         r1 = function(a0, a1, a2, a3) { // Original name: createUploadTask
  930019:             r0 = global;
  930020:             r1 = r0.HermesInternal;
  930021:             r4 = r1.concat;
  930022:             r3 = ' imported from "expo-file-system" is deprecated.\nYou can migrate to the new filesystem API using "File" and "Directory" classes or import the legacy API from "expo-file-system/legacy".\nAPI reference and examples are available in the filesystem docs: https://docs.expo.dev/versions/v54.0.0/sdk/filesystem/';
  930023:             r2 = 'createUploadTask';
  930024:             r1 = 'Method ';
  930025:             r2 = r4.bind(r1)(r2, r3);
  930026:             r3 = r0.console;
  930027:             r1 = r3.warn;
  930028:             r1 = r1.bind(r3)(r2);
  930029:             r0 = r0.Error;
  930030:             r1 = Object.create(r0.prototype);
  930031:             r7 = r1;
  930032:             r6 = r2;
  930033:             r0 = new r8[r0](r7, r6);
  930034:             r0 = r0 instanceof Object ? r0 : r1;
  930035:             throw r0;
  930036:         };
  930037:         r2['createUploadTask'] = r1;
  930038:         return r0;
  930039:     };
  930040:     r3 = r8.bind(r2)(r3, r7, r6);
  930041:     r8 = r0.__d;
  930042:     r7 = 1987;
  930043:     r6 = [1988, 1315, 1033, 1989, 1295, 1298, 295, 1718, 53, 2007];
  930044:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
  930045:         _fun1994: for(var _fun1994_ip = 0; ; ) switch(_fun1994_ip) {
  930046: case 0:
  930047:             r8 = a1;
  930048:             r9 = a5;
  930049:             r7 = a6;
  930050:             r4 = async function(a0) { // Original name: requestBackgroundLocationPermission, environment: r5
  930051:                 r0 = undefined;
  930052:                 r2 = undefined;
  930053:                 r2 = arguments;
  930054:                 r4 = r2;
  930055:                 r3 = makeAsyncIterator;
  930056:                 r2 = function* (a0) { // Original name: ?anon_2_requestBackgroundLocationPermission, environment: r2
  930057:                     r2 = a0;
  930058:                     var _closure1_slot0 = r2;
  930059:                     r0 = 0;
  930060:                     var _closure1_slot3 = r0;
  930061:                     var _closure1_slot4 = r0;
  930062:                     r1 = function* (a0) { // Original name: ?anon_2_requestBackgroundLocationPermission, environment: r1
  930063:                         _fun34594: for(var _fun34594_ip = 0; ; ) switch(_fun34594_ip) {
  930064: case 0:
  930065:                             r0 = _closure1_slot4;
  930066:                             r2 = r0;
  930067:                             r4 = 2;
  930068:                             if(!(r0 !== r4)) { _fun34594_ip = 488; continue _fun34594 }
  930069: case 20:
  930070:                             r0 = arguments[1];
  930071:                             r3 = a0;
  930072:                             r5 = r2;
  930073:                             r6 = 3;
  930074:                             if(!(r5 !== r6)) { _fun34594_ip = 455; continue _fun34594 }
  930075: case 39: // try_start_0
  930076:                             r2 = r4;
  930077:                             _closure1_slot4 = r4;
  930078:                             r7 = _closure1_slot3;
  930079:                             r5 = 0;
  930080:                             if(!(r5 !== r7)) { _fun34594_ip = 336; continue _fun34594 }
  930081: case 59:
  930082:                             r5 = 1;
  930083:                             if(!(r5 !== r7)) { _fun34594_ip = 112; continue _fun34594 }
  930084: case 66:
  930085:                             if(!(r3 !== r5)) { _fun34594_ip = 103; continue _fun34594 }
  930086: case 70:
  930087:                             if(!(r3 !== r4)) { _fun34594_ip = 84; continue _fun34594 }
  930088: case 74:
  930089:                             r7 = _closure1_slot1;
  930090:                             _env_r7_slot1 = r0;
  930091:                             _fun34594_ip = 149; continue _fun34594;
  930092: case 84:
  930093:                             r2 = r6;
  930094:                             _closure1_slot4 = r6;
  930095: case 91: // try_end0
  930096:                             r8 = {'value': null, 'done': true};
  930097:                             r8[0] = r0;
  930098:                             return r8;
  930099: case 103: // try_start_1
  930100:                             r2 = r6;
  930101:                             _closure1_slot4 = r6;
  930102:                             throw r0;
  930103: case 112:
  930104:                             if(!(r3 !== r5)) { _fun34594_ip = 327; continue _fun34594 }
  930105: case 119:
  930106:                             if(!(r3 !== r4)) { _fun34594_ip = 308; continue _fun34594 }
  930107: case 126:
  930108:                             r10 = _closure1_slot1;
  930109:                             _env_r10_slot1 = r0;
  930110:                             r9 = _env_r10_slot1;
  930111:                             r8 = 'denied';
  930112:                             r7 = r10;
  930113:                             if(!(r9 !== r8)) { _fun34594_ip = 260; continue _fun34594 }
  930114: case 149:
  930115:                             r8 = _env_r7_slot1;
  930116:                             r7 = 'whenInUse';
  930117:                             if(!(r8 === r7)) { _fun34594_ip = 182; continue _fun34594 }
  930118: case 161:
  930119:                             r7 = _closure1_slot2;
  930120:                             r7 = _env_r7_slot5;
  930121:                             r8 = r7.platformApiLevel;
  930122:                             r7 = 29;
  930123:                             if(!(!(r8 >= r7))) { _fun34594_ip = 209; continue _fun34594 }
  930124: case 182:
  930125:                             r7 = _closure1_slot1;
  930126:                             r8 = _env_r7_slot1;
  930127:                             r2 = r6;
  930128:                             _closure1_slot4 = r6;
  930129: case 197: // try_end1
  930130:                             r7 = {'value': null, 'done': true};
  930131:                             r7[0] = r8;
  930132:                             return r7;
  930133: case 209: // try_start_2
  930134:                             r7 = _closure1_slot1;
  930135:                             r8 = global;
  930136:                             r9 = r8.Promise;
  930137:                             r8 = Object.create(r9.prototype);
  930138:                             r11 = function(a0, a1) { // Environment: r7
  930139:                                 NewInnerEnvironmentToken(dest_register=2, parent_register=1, number_of_slots=1);
  930140:                                 r3 = a0;
  930141:                                 _env_r2_slot0 = r3;
  930142:                                 r1 = _env_r1_slot6;
  930143:                                 r5 = r1.Alert;
  930144:                                 r4 = r5.alert;
  930145:                                 r3 = _env_r1_slot0;
  930146:                                 r1 = {'onPress': null};
  930147:                                 r2 = function() { // Original name: onPress, environment: r2
  930148:                                     r1 = _env_r1_slot1;
  930149:                                     r2 = r1.requestLocationPermission;
  930150:                                     r1 = 'background';
  930151:                                     r0 = undefined;
  930152:                                     r3 = r2.bind(r0)(r1);
  930153:                                     r2 = r3.then;
  930154:                                     r1 = _env_r1_slot0;
  930155:                                     r1 = r2.bind(r3)(r1);
  930156:                                     return r1;
  930157:                                 };
  930158:                                 r1[0] = r2;
  930159:                                 r2 = new Array(1);
  930160:                                 r2[0] = r1;
  930161:                                 r1 = 'Additional Permissions';
  930162:                                 r1 = r4.bind(r5)(r1, r3, r2);
  930163:                                 r0 = undefined;
  930164:                                 return r0;
  930165:                             };
  930166:                             r12 = r8;
  930167:                             r7 = new r13[r9](r12, r11);
  930168:                             r2 = r6;
  930169:                             _closure1_slot4 = r6;
  930170: case 244: // try_end2
  930171:                             r8 = r7 instanceof Object ? r7 : r8;
  930172:                             r7 = {'value': null, 'done': true};
  930173:                             r7[0] = r8;
  930174:                             return r7;
  930175: case 260: // try_start_3
  930176:                             r7 = _closure1_slot2;
  930177:                             r7 = _env_r7_slot1;
  930178:                             r9 = r7.requestLocationPermission;
  930179:                             r8 = 'foreground';
  930180:                             r7 = undefined;
  930181:                             r7 = r9.bind(r7)(r8);
  930182:                             _closure1_slot3 = r4;
  930183:                             r2 = r5;
  930184:                             _closure1_slot4 = r5;
  930185: case 296: // try_end3
  930186:                             r5 = {'value': null, 'done': false};
  930187:                             r5[0] = r7;
  930188:                             return r5;
  930189: case 308: // try_start_4
  930190:                             r2 = r6;
  930191:                             _closure1_slot4 = r6;
  930192: case 315: // try_end4
  930193:                             r5 = {'value': null, 'done': true};
  930194:                             r5[0] = r0;
  930195:                             return r5;
  930196: case 327: // try_start_5
  930197:                             r2 = r6;
  930198:                             _closure1_slot4 = r6;
  930199:                             throw r0;
  930200: case 336:
  930201:                             r5 = 1;
  930202:                             if(!(r3 !== r5)) { _fun34594_ip = 435; continue _fun34594 }
  930203: case 343:
  930204:                             if(!(r3 !== r4)) { _fun34594_ip = 416; continue _fun34594 }
  930205: case 347:
  930206:                             var _closure1_slot2 = r7;
  930207:                             var _closure1_slot1 = r9;
  930208:                             r8 = _closure1_slot0;
  930209:                             var _closure1_slot0 = r8;
  930210:                             r8 = undefined;
  930211:                             var _closure1_slot1 = r8;
  930212:                             r7 = _closure0_slot1;
  930213:                             r7 = r7.hasLocationPermission;
  930214:                             r7 = r7.bind(r8)();
  930215:                             _closure1_slot3 = r5;
  930216:                             r2 = r5;
  930217:                             _closure1_slot4 = r5;
  930218: case 404: // try_end5
  930219:                             r5 = {'value': null, 'done': false};
  930220:                             r5[0] = r7;
  930221:                             return r5;
  930222: case 416: // try_start_6
  930223:                             r2 = r6;
  930224:                             _closure1_slot4 = r6;
  930225: case 423: // try_end6
  930226:                             r5 = {'value': null, 'done': true};
  930227:                             r5[0] = r0;
  930228:                             return r5;
  930229: case 435: // try_start_7
  930230:                             r2 = r6;
  930231:                             _closure1_slot4 = r6;
  930232:                             throw r0;
  930233: case 444: // try_end7 // catch_target0 // catch_target1 // catch_target2 // catch_target3 // catch_target4 // catch_target5 // catch_target6 // catch_target7
  930234:                             CatchBlockStart(arg_register=5);
  930235:                             r2 = r6;
  930236:                             _closure1_slot4 = r6;
  930237:                             throw r5;
  930238: case 455:
  930239:                             r5 = 1;
  930240:                             if(!(r3 !== r5)) { _fun34594_ip = 486; continue _fun34594 }
  930241: case 462:
  930242:                             if(!(r3 !== r4)) { _fun34594_ip = 474; continue _fun34594 }
  930243: case 466:
  930244:                             r3 = {'value': undefined, 'done': true};
  930245:                             return r3;
  930246: case 474:
  930247:                             r3 = {'value': null, 'done': true};
  930248:                             r3[0] = r0;
  930249:                             return r3;
  930250: case 486:
  930251:                             throw r0;
  930252: case 488:
  930253:                             r0 = 3;
  930254:                             r2 = r0;
  930255:                             _closure1_slot4 = r0;
  930256:                             r11 = 'Generator functions may not be called on executing generators';
  930257:                             r0 = throwTypeError(r12);
  930258:                         }
  930259:                     };
  930260:                     return r1;
  930261:                 };
  930262:                 r1 = this;
  930263:                 r2 = r3.bind(r0)(r2, r1, r4);
  930264:                 return r2;
  930265:             };
  930266:             var _closure0_slot12 = r4;
  930267:             r4 = async function() { // Original name: internalPermissions, environment: r5
  930268:                 r0 = undefined;
  930269:                 r2 = undefined;
  930270:                 r2 = arguments;
  930271:                 r4 = r2;
  930272:                 r3 = makeAsyncIterator;
  930273:                 r2 = function* () { // Original name: ?anon_0_internalPermissions, environment: r2
  930274:                     r0 = 0;
  930275:                     var _closure1_slot3 = r0;
  930276:                     var _closure1_slot4 = r0;
  930277:                     r1 = function* () { // Original name: ?anon_0_internalPermissions, environment: r1
  930278:                         _fun34595: for(var _fun34595_ip = 0; ; ) switch(_fun34595_ip) {
  930279: case 0:
  930280:                             r0 = _closure1_slot4;
  930281:                             r2 = r0;
  930282:                             r4 = 2;
  930283:                             if(!(r0 !== r4)) { _fun34595_ip = 1166; continue _fun34595 }
  930284: case 20:
  930285:                             r0 = arguments[1];
  930286:                             r3 = arguments[0];
  930287:                             r5 = r2;
  930288:                             r6 = 3;
  930289:                             if(!(r5 !== r6)) { _fun34595_ip = 1133; continue _fun34595 }
  930290: case 39: // try_start_0
  930291:                             r2 = r4;
  930292:                             _closure1_slot4 = r4;
  930293:                             r7 = _closure1_slot3;
  930294:                             r5 = 0;
  930295:                             if(!(r5 !== r7)) { _fun34595_ip = 881; continue _fun34595 }
  930296: case 59:
  930297:                             r5 = 1;
  930298:                             if(!(r3 !== r5)) { _fun34595_ip = 872; continue _fun34595 }
  930299: case 69:
  930300:                             if(!(r3 !== r4)) { _fun34595_ip = 853; continue _fun34595 }
  930301: case 76:
  930302:                             var _closure1_slot0 = r0;
  930303:                             r5 = r0;
  930304:                             r8 = r5[Symbol.iterator];
  930305:                             r5 = r8().next;
  930306:                             _closure1_slot0 = r5;
  930307:                             r9 = undefined;
  930308:                             var _closure1_slot1 = r9;
  930309:                             r7 = r8;
  930310:                             r5 = r5().value;
  930311:                             r10 = r7;
  930312:                             r7 = r10 === r9;
  930313:                             if(r7) { _fun34595_ip = 117; continue _fun34595 }
  930314: case 113:
  930315:                             _closure1_slot1 = r5;
  930316: case 117:
  930317:                             r8 = _closure1_slot2;
  930318:                             r5 = _closure1_slot1;
  930319:                             _env_r8_slot0 = r5;
  930320:                             _closure1_slot1 = r9;
  930321:                             r11 = r10;
  930322:                             if(r7) { _fun34595_ip = 173; continue _fun34595 }
  930323: case 139:
  930324:                             r8 = _closure1_slot0;
  930325:                             r5 = r10;
  930326:                             r10 = r8().value;
  930327:                             r8 = r5 === r9;
  930328:                             r7 = r8;
  930329:                             r11 = r5;
  930330:                             if(r8) { _fun34595_ip = 173; continue _fun34595 }
  930331: case 163:
  930332:                             _closure1_slot1 = r10;
  930333:                             r7 = r8;
  930334:                             r11 = r5;
  930335: case 173:
  930336:                             r8 = _closure1_slot2;
  930337:                             r5 = _closure1_slot1;
  930338:                             _env_r8_slot1 = r5;
  930339:                             _closure1_slot1 = r9;
  930340:                             r10 = r11;
  930341:                             if(r7) { _fun34595_ip = 229; continue _fun34595 }
  930342: case 195:
  930343:                             r8 = _closure1_slot0;
  930344:                             r5 = r11;
  930345:                             r11 = r8().value;
  930346:                             r8 = r5 === r9;
  930347:                             r7 = r8;
  930348:                             r10 = r5;
  930349:                             if(r8) { _fun34595_ip = 229; continue _fun34595 }
  930350: case 219:
  930351:                             _closure1_slot1 = r11;
  930352:                             r7 = r8;
  930353:                             r10 = r5;
  930354: case 229:
  930355:                             r8 = _closure1_slot2;
  930356:                             r5 = _closure1_slot1;
  930357:                             _env_r8_slot2 = r5;
  930358:                             _closure1_slot1 = r9;
  930359:                             r11 = r10;
  930360:                             if(r7) { _fun34595_ip = 285; continue _fun34595 }
  930361: case 251:
  930362:                             r8 = _closure1_slot0;
  930363:                             r5 = r10;
  930364:                             r10 = r8().value;
  930365:                             r8 = r5 === r9;
  930366:                             r7 = r8;
  930367:                             r11 = r5;
  930368:                             if(r8) { _fun34595_ip = 285; continue _fun34595 }
  930369: case 275:
  930370:                             _closure1_slot1 = r10;
  930371:                             r7 = r8;
  930372:                             r11 = r5;
  930373: case 285:
  930374:                             r8 = _closure1_slot2;
  930375:                             r5 = _closure1_slot1;
  930376:                             _env_r8_slot3 = r5;
  930377:                             _closure1_slot1 = r9;
  930378:                             r5 = r11;
  930379:                             if(r7) { _fun34595_ip = 341; continue _fun34595 }
  930380: case 307:
  930381:                             r10 = _closure1_slot0;
  930382:                             r8 = r11;
  930383:                             r10 = r10().value;
  930384:                             r9 = r8 === r9;
  930385:                             r7 = r9;
  930386:                             r5 = r8;
  930387:                             if(r9) { _fun34595_ip = 341; continue _fun34595 }
  930388: case 331:
  930389:                             _closure1_slot1 = r10;
  930390:                             r7 = r9;
  930391:                             r5 = r8;
  930392: case 341:
  930393:                             r9 = _closure1_slot2;
  930394:                             r8 = _closure1_slot1;
  930395:                             _env_r9_slot4 = r8;
  930396:                             if(r7) { _fun34595_ip = 359; continue _fun34595 }
  930397: case 356:
  930398:                             r5.return();
  930399: case 359:
  930400:                             r5 = _closure1_slot2;
  930401:                             r5 = _env_r5_slot4;
  930402:                             r9 = r5.status;
  930403:                             r8 = 'denied';
  930404:                             r5 = 'granted';
  930405:                             r7 = r8;
  930406:                             if(!(r9 === r5)) { _fun34595_ip = 391; continue _fun34595 }
  930407: case 387:
  930408:                             r7 = 'ready';
  930409: case 391:
  930410:                             r5 = _closure1_slot2;
  930411:                             _env_r5_slot5 = r7;
  930412:                             r7 = {};
  930413:                             _env_r5_slot6 = r7;
  930414:                             r9 = _env_r5_slot0;
  930415:                             r7 = r9.indexOf;
  930416:                             r5 = 'accelerometer';
  930417:                             r5 = r7.bind(r9)(r5);
  930418:                             r7 = -1;
  930419:                             if(!(r5 == r7)) { _fun34595_ip = 479; continue _fun34595 }
  930420: case 433:
  930421:                             r5 = _closure1_slot2;
  930422:                             r10 = _env_r5_slot0;
  930423:                             r9 = r10.indexOf;
  930424:                             r5 = 'totalacceleration';
  930425:                             r5 = r9.bind(r10)(r5);
  930426:                             if(!(r5 == r7)) { _fun34595_ip = 479; continue _fun34595 }
  930427: case 459:
  930428:                             r5 = _closure1_slot2;
  930429:                             r9 = _env_r5_slot6;
  930430:                             r5 = 'unavailable';
  930431:                             r9['Accelerometer'] = r5;
  930432:                             _fun34595_ip = 497; continue _fun34595;
  930433: case 479:
  930434:                             r5 = _closure1_slot2;
  930435:                             r9 = _env_r5_slot6;
  930436:                             r5 = 'ready';
  930437:                             r9['Accelerometer'] = r5;
  930438: case 497:
  930439:                             r5 = _closure1_slot2;
  930440:                             r10 = _env_r5_slot0;
  930441:                             r9 = r10.indexOf;
  930442:                             r5 = 'gyroscope';
  930443:                             r5 = r9.bind(r10)(r5);
  930444:                             if(!(r5 == r7)) { _fun34595_ip = 543; continue _fun34595 }
  930445: case 523:
  930446:                             r5 = _closure1_slot2;
  930447:                             r9 = _env_r5_slot6;
  930448:                             r5 = 'unavailable';
  930449:                             r9['Gyroscope'] = r5;
  930450:                             _fun34595_ip = 561; continue _fun34595;
  930451: case 543:
  930452:                             r5 = _closure1_slot2;
  930453:                             r9 = _env_r5_slot6;
  930454:                             r5 = 'ready';
  930455:                             r9['Gyroscope'] = r5;
  930456: case 561:
  930457:                             r5 = _closure1_slot2;
  930458:                             r10 = _env_r5_slot0;
  930459:                             r9 = r10.indexOf;
  930460:                             r5 = 'barometer';
  930461:                             r5 = r9.bind(r10)(r5);
  930462:                             if(!(r5 == r7)) { _fun34595_ip = 607; continue _fun34595 }
  930463: case 587:
  930464:                             r5 = _closure1_slot2;
  930465:                             r9 = _env_r5_slot6;
  930466:                             r5 = 'unavailable';
  930467:                             r9['Barometer'] = r5;
  930468:                             _fun34595_ip = 625; continue _fun34595;
  930469: case 607:
  930470:                             r5 = _closure1_slot2;
  930471:                             r9 = _env_r5_slot6;
  930472:                             r5 = 'ready';
  930473:                             r9['Barometer'] = r5;
  930474: case 625:
  930475:                             r5 = _closure1_slot2;
  930476:                             r10 = _env_r5_slot0;
  930477:                             r9 = r10.indexOf;
  930478:                             r5 = 'magnetometer';
  930479:                             r5 = r9.bind(r10)(r5);
  930480:                             if(!(r5 == r7)) { _fun34595_ip = 671; continue _fun34595 }
  930481: case 651:
  930482:                             r5 = _closure1_slot2;
  930483:                             r9 = _env_r5_slot6;
  930484:                             r5 = 'unavailable';
  930485:                             r9['Magnetometer'] = r5;
  930486:                             _fun34595_ip = 689; continue _fun34595;
  930487: case 671:
  930488:                             r5 = _closure1_slot2;
  930489:                             r9 = _env_r5_slot6;
  930490:                             r5 = 'ready';
  930491:                             r9['Magnetometer'] = r5;
  930492: case 689:
  930493:                             r5 = _closure1_slot2;
  930494:                             r10 = _env_r5_slot0;
  930495:                             r9 = r10.indexOf;
  930496:                             r5 = 'location';
  930497:                             r5 = r9.bind(r10)(r5);
  930498:                             if(!(r5 == r7)) { _fun34595_ip = 735; continue _fun34595 }
  930499: case 715:
  930500:                             r5 = _closure1_slot2;
  930501:                             r7 = _env_r5_slot6;
  930502:                             r5 = 'unavailable';
  930503:                             r7['Location'] = r5;
  930504:                             _fun34595_ip = 753; continue _fun34595;
  930505: case 735:
  930506:                             r5 = _closure1_slot2;
  930507:                             r7 = _env_r5_slot6;
  930508:                             r5 = _env_r5_slot1;
  930509:                             r7['Location'] = r5;
  930510: case 753:
  930511:                             r5 = _closure1_slot2;
  930512:                             r7 = _env_r5_slot6;
  930513:                             r5 = _env_r5_slot2;
  930514:                             r5 = r5.granted;
  930515:                             if(!r5) { _fun34595_ip = 778; continue _fun34595 }
  930516: case 774:
  930517:                             r8 = 'ready';
  930518: case 778:
  930519:                             r5 = _closure1_slot2;
  930520:                             r7['Microphone'] = r8;
  930521:                             r8 = _env_r5_slot6;
  930522:                             r7 = _env_r5_slot3;
  930523:                             r8['Watch'] = r7;
  930524:                             r8 = _env_r5_slot6;
  930525:                             r7 = _env_r5_slot5;
  930526:                             r8['Pedometer'] = r7;
  930527:                             r8 = _env_r5_slot6;
  930528:                             r7 = _env_r5_slot5;
  930529:                             r8['Activity'] = r7;
  930530:                             r7 = _env_r5_slot6;
  930531:                             r2 = r6;
  930532:                             _closure1_slot4 = r6;
  930533: case 841: // try_end0
  930534:                             r5 = {'value': null, 'done': true};
  930535:                             r5[0] = r7;
  930536:                             return r5;
  930537: case 853: // try_start_1
  930538:                             r2 = r6;
  930539:                             _closure1_slot4 = r6;
  930540: case 860: // try_end1
  930541:                             r5 = {'value': null, 'done': true};
  930542:                             r5[0] = r0;
  930543:                             return r5;
  930544: case 872: // try_start_2
  930545:                             r2 = r6;
  930546:                             _closure1_slot4 = r6;
  930547:                             throw r0;
  930548: case 881:
  930549:                             r5 = 1;
  930550:                             if(!(r3 !== r5)) { _fun34595_ip = 1113; continue _fun34595 }
  930551: case 891:
  930552:                             if(!(r3 !== r4)) { _fun34595_ip = 1094; continue _fun34595 }
  930553: case 898:
  930554:                             var _closure1_slot2 = r7;
  930555:                             r11 = undefined;
  930556:                             var _closure2_slot0 = r11;
  930557:                             var _closure2_slot1 = r11;
  930558:                             var _closure2_slot2 = r11;
  930559:                             var _closure2_slot3 = r11;
  930560:                             var _closure2_slot4 = r11;
  930561:                             var _closure2_slot5 = r11;
  930562:                             var _closure2_slot6 = r11;
  930563:                             r7 = global;
  930564:                             r9 = r7.Promise;
  930565:                             r8 = r9.all;
  930566:                             r12 = _closure0_slot1;
  930567:                             r7 = r12.getSensors;
  930568:                             r13 = r7.bind(r11)();
  930569:                             r7 = new Array(5);
  930570:                             r7[0] = r13;
  930571:                             r12 = r12.hasLocationPermission;
  930572:                             r12 = r12.bind(r11)();
  930573:                             r7[1] = r12;
  930574:                             r12 = _closure0_slot0;
  930575:                             r13 = r12.Audio;
  930576:                             r12 = r13.getPermissionsAsync;
  930577:                             r12 = r12.bind(r13)();
  930578:                             r7[2] = r12;
  930579:                             r13 = _closure0_slot9;
  930580:                             r12 = r13.getReachability;
  930581:                             r14 = null;
  930582:                             r14 = r12 == r14;
  930583:                             if(r14) { _fun34595_ip = 1038; continue _fun34595 }
  930584: case 1034:
  930585:                             r11 = r12.bind(r13)();
  930586: case 1038:
  930587:                             r7[3] = r11;
  930588:                             r10 = _closure0_slot3;
  930589:                             r11 = r10.Pedometer;
  930590:                             r10 = r11.getPermissionsAsync;
  930591:                             r10 = r10.bind(r11)();
  930592:                             r7[4] = r10;
  930593:                             r7 = r8.bind(r9)(r7);
  930594:                             _closure1_slot3 = r5;
  930595:                             r2 = r5;
  930596:                             _closure1_slot4 = r5;
  930597: case 1082: // try_end2
  930598:                             r5 = {'value': null, 'done': false};
  930599:                             r5[0] = r7;
  930600:                             return r5;
  930601: case 1094: // try_start_3
  930602:                             r2 = r6;
  930603:                             _closure1_slot4 = r6;
  930604: case 1101: // try_end3
  930605:                             r5 = {'value': null, 'done': true};
  930606:                             r5[0] = r0;
  930607:                             return r5;
  930608: case 1113: // try_start_4
  930609:                             r2 = r6;
  930610:                             _closure1_slot4 = r6;
  930611:                             throw r0;
  930612: case 1122: // try_end4 // catch_target0 // catch_target1 // catch_target2 // catch_target3 // catch_target4
  930613:                             CatchBlockStart(arg_register=5);
  930614:                             r2 = r6;
  930615:                             _closure1_slot4 = r6;
  930616:                             throw r5;
  930617: case 1133:
  930618:                             r5 = 1;
  930619:                             if(!(r3 !== r5)) { _fun34595_ip = 1164; continue _fun34595 }
  930620: case 1140:
  930621:                             if(!(r3 !== r4)) { _fun34595_ip = 1152; continue _fun34595 }
  930622: case 1144:
  930623:                             r3 = {'value': undefined, 'done': true};
  930624:                             return r3;
  930625: case 1152:
  930626:                             r3 = {'value': null, 'done': true};
  930627:                             r3[0] = r0;
  930628:                             return r3;
  930629: case 1164:
  930630:                             throw r0;
  930631: case 1166:
  930632:                             r0 = 3;
  930633:                             r2 = r0;
  930634:                             _closure1_slot4 = r0;
  930635:                             r15 = 'Generator functions may not be called on executing generators';
  930636:                             r0 = throwTypeError(r16);
  930637:                         }
  930638:                     };
  930639:                     return r1;
  930640:                 };
  930641:                 r1 = this;
  930642:                 r2 = r3.bind(r0)(r2, r1, r4);
  930643:                 return r2;
  930644:             };
  930645:             var _closure0_slot13 = r4;
  930646:             r4 = function(a0, a1) { // Original name: createStreamWriter, environment: r5
  930647:                 r1 = a0;
  930648:                 var _closure1_slot0 = r1;
  930649:                 r0 = null;
  930650:                 var _closure1_slot1 = r0;
  930651:                 r0 = false;
  930652:                 var _closure1_slot2 = r0;
  930653:                 var _closure1_slot3 = r0;
  930654:                 r1 = _closure0_slot7;
  930655:                 r1 = r1.default;
  930656:                 r5 = r1.fs;
  930657:                 r4 = r5.writeStream;
  930658:                 r3 = 'utf8';
  930659:                 r1 = a1;
  930660:                 r4 = r4.bind(r5)(r1, r3, r0);
  930661:                 r3 = r4.then;
  930662:                 r1 = function(a0) { // Environment: r2
  930663:                     r0 = a0;
  930664:                     _closure1_slot1 = r0;
  930665:                     return r0;
  930666:                 };
  930667:                 r1 = r3.bind(r4)(r1);
  930668:                 var _closure1_slot4 = r1;
  930669:                 r1 = {'flush': null, 'close': null};
  930670:                 r3 = async function() { // Original name: flush, environment: r2
  930671:                     r0 = undefined;
  930672:                     r1 = undefined;
  930673:                     r1 = arguments;
  930674:                     r4 = r1;
  930675:                     r3 = makeAsyncIterator;
  930676:                     r2 = function* () { // Original name: ?anon_0_flush, environment: r1
  930677:                         r0 = 0;
  930678:                         var _closure2_slot4 = r0;
  930679:                         var _closure2_slot5 = r0;
  930680:                         var _closure2_slot3 = r0;
  930681:                         r1 = function* () { // Original name: ?anon_0_flush, environment: r1
  930682:                             _fun37533: for(var _fun37533_ip = 0; ; ) switch(_fun37533_ip) {
  930683: case 0:
  930684:                                 r0 = _closure2_slot5;
  930685:                                 r2 = r0;
  930686:                                 r4 = 2;
  930687:                                 if(!(r0 !== r4)) { _fun37533_ip = 780; continue _fun37533 }
  930688: case 20:
  930689:                                 r0 = arguments[1];
  930690:                                 r3 = arguments[0];
  930691:                                 r15 = r2;
  930692:                                 r7 = 3;
  930693:                                 r5 = 1;
  930694:                                 r14 = 0;
  930695:                                 r13 = '';
  930696:                                 r12 = 4;
  930697:                                 r11 = false;
  930698:                                 r10 = true;
  930699:                                 r8 = undefined;
  930700:                                 if(!(r15 !== r7)) { _fun37533_ip = 750; continue _fun37533 }
  930701: case 60: // try_start_0
  930702:                                 r2 = r4;
  930703:                                 _closure2_slot5 = r4;
  930704:                                 r15 = _closure2_slot4;
  930705:                                 if(!(r14 !== r15)) { _fun37533_ip = 340; continue _fun37533 }
  930706: case 78:
  930707:                                 if(!(r5 !== r15)) { _fun37533_ip = 319; continue _fun37533 }
  930708: case 85:
  930709:                                 if(!(r4 !== r15)) { _fun37533_ip = 268; continue _fun37533 }
  930710: case 92:
  930711:                                 if(!(r7 !== r15)) { _fun37533_ip = 207; continue _fun37533 }
  930712: case 96:
  930713:                                 if(!(r3 !== r5)) { _fun37533_ip = 198; continue _fun37533 }
  930714: case 100:
  930715:                                 if(!(r3 !== r4)) { _fun37533_ip = 167; continue _fun37533 }
  930716: case 104:
  930717:                                 r15 = _closure2_slot1;
  930718:                                 r16 = _closure1_slot25;
  930719:                                 r15 = _env_r15_slot0;
  930720:                                 r15 = r16[r15];
  930721:                                 if(!r15) { _fun37533_ip = 532; continue _fun37533 }
  930722: case 130:
  930723:                                 r15 = _closure2_slot1;
  930724:                                 r16 = _closure1_slot25;
  930725:                                 r15 = _env_r15_slot0;
  930726:                                 r15 = r16[r15];
  930727:                                 r15 = r15.length;
  930728:                                 if(!(!(r15 > r14))) { _fun37533_ip = 563; continue _fun37533 }
  930729: case 162:
  930730:                                 _fun37533_ip = 532; continue _fun37533;
  930731: case 167:
  930732:                                 _closure2_slot3 = r14;
  930733:                                 r15 = _closure2_slot1;
  930734:                                 _env_r15_slot2 = r11;
  930735:                                 r2 = r7;
  930736:                                 _closure2_slot5 = r7;
  930737: case 186: // try_end0
  930738:                                 r15 = {'value': null, 'done': true};
  930739:                                 r15[0] = r0;
  930740:                                 return r15;
  930741: case 198: // try_start_1
  930742:                                 r2 = r7;
  930743:                                 _closure2_slot5 = r7;
  930744:                                 throw r0;
  930745: case 207:
  930746:                                 if(!(r3 !== r5)) { _fun37533_ip = 259; continue _fun37533 }
  930747: case 211:
  930748:                                 if(!(r3 !== r4)) { _fun37533_ip = 228; continue _fun37533 }
  930749: case 215:
  930750:                                 r15 = _closure2_slot1;
  930751:                                 _env_r15_slot1 = r0;
  930752:                                 _fun37533_ip = 480; continue _fun37533;
  930753: case 228:
  930754:                                 _closure2_slot3 = r14;
  930755:                                 r15 = _closure2_slot1;
  930756:                                 _env_r15_slot2 = r11;
  930757:                                 r2 = r7;
  930758:                                 _closure2_slot5 = r7;
  930759: case 247: // try_end1
  930760:                                 r15 = {'value': null, 'done': true};
  930761:                                 r15[0] = r0;
  930762:                                 return r15;
  930763: case 259: // try_start_2
  930764:                                 r2 = r7;
  930765:                                 _closure2_slot5 = r7;
  930766:                                 throw r0;
  930767: case 268:
  930768:                                 r15 = _closure2_slot0;
  930769:                                 r16 = _closure2_slot1;
  930770:                                 r17 = _closure2_slot2;
  930771:                                 r6 = r17;
  930772:                                 _closure2_slot3 = r5;
  930773:                                 _env_r15_slot1 = r17;
  930774:                                 r17 = _closure1_slot2;
  930775:                                 r16 = r17.captureException;
  930776:                                 r15 = _env_r15_slot1;
  930777:                                 r15 = r16.bind(r17)(r15);
  930778:                                 _fun37533_ip = 536; continue _fun37533;
  930779: case 319:
  930780:                                 r16 = _closure2_slot1;
  930781:                                 r15 = _closure2_slot2;
  930782:                                 r6 = r15;
  930783:                                 _closure2_slot3 = r14;
  930784:                                 _closure1_slot2 = r11;
  930785:                                 throw r15;
  930786: case 340:
  930787:                                 if(!(r3 !== r5)) { _fun37533_ip = 693; continue _fun37533 }
  930788: case 347:
  930789:                                 if(!(r3 !== r4)) { _fun37533_ip = 674; continue _fun37533 }
  930790: case 354:
  930791:                                 var _closure2_slot1 = r9;
  930792:                                 var _closure2_slot0 = r15;
  930793:                                 var _closure3_slot0 = r8;
  930794:                                 r15 = _closure1_slot3;
  930795:                                 if(r15) { _fun37533_ip = 659; continue _fun37533 }
  930796: case 382:
  930797:                                 r15 = _closure1_slot2;
  930798:                                 if(r15) { _fun37533_ip = 659; continue _fun37533 }
  930799: case 392:
  930800:                                 r17 = _closure1_slot25;
  930801:                                 r16 = _closure1_slot0;
  930802:                                 r16 = r17[r16];
  930803:                                 if(!r16) { _fun37533_ip = 644; continue _fun37533 }
  930804: case 414:
  930805:                                 r16 = _closure1_slot25;
  930806:                                 r15 = _closure1_slot0;
  930807:                                 r15 = r16[r15];
  930808:                                 r15 = r15.length;
  930809:                                 if(!(r15 !== r14)) { _fun37533_ip = 644; continue _fun37533 }
  930810: case 438:
  930811:                                 _closure1_slot2 = r10;
  930812:                                 _closure2_slot3 = r4;
  930813:                                 r15 = _closure1_slot1;
  930814:                                 if(r15) { _fun37533_ip = 480; continue _fun37533 }
  930815: case 453:
  930816:                                 r16 = _closure1_slot4;
  930817:                                 _closure2_slot4 = r7;
  930818:                                 r2 = r5;
  930819:                                 _closure2_slot5 = r5;
  930820: case 468: // try_end2
  930821:                                 r15 = {'value': null, 'done': false};
  930822:                                 r15[0] = r16;
  930823:                                 return r15;
  930824: case 480: // try_start_3
  930825:                                 r15 = _closure2_slot1;
  930826:                                 r16 = _closure1_slot25;
  930827:                                 r15 = _closure1_slot0;
  930828:                                 r15 = r16[r15];
  930829:                                 if(!r15) { _fun37533_ip = 532; continue _fun37533 }
  930830: case 503:
  930831:                                 r15 = _closure2_slot1;
  930832:                                 r16 = _closure1_slot25;
  930833:                                 r15 = _closure1_slot0;
  930834:                                 r15 = r16[r15];
  930835:                                 r15 = r15.length;
  930836:                                 if(!(!(r15 > r14))) { _fun37533_ip = 563; continue _fun37533 }
  930837: case 532:
  930838:                                 _closure2_slot3 = r5;
  930839: case 536:
  930840:                                 _closure2_slot3 = r14;
  930841:                                 r15 = _closure2_slot1;
  930842:                                 _closure1_slot2 = r11;
  930843:                                 r2 = r7;
  930844:                                 _closure2_slot5 = r7;
  930845: case 555: // try_end3
  930846:                                 r15 = {'value': undefined, 'done': true};
  930847:                                 return r15;
  930848: case 563: // try_start_4
  930849:                                 r15 = _closure2_slot0;
  930850:                                 r16 = _closure2_slot1;
  930851:                                 r19 = _closure1_slot25;
  930852:                                 r18 = _closure1_slot0;
  930853:                                 r18 = r19[r18];
  930854:                                 _closure1_slot0 = r18;
  930855:                                 r18 = _closure1_slot25;
  930856:                                 r17 = _closure1_slot0;
  930857:                                 r18[r17] = r13;
  930858:                                 r17 = _closure1_slot1;
  930859:                                 r16 = r17.write;
  930860:                                 r15 = _closure1_slot0;
  930861:                                 r16 = r16.bind(r17)(r15);
  930862:                                 _closure2_slot4 = r12;
  930863:                                 r2 = r5;
  930864:                                 _closure2_slot5 = r5;
  930865: case 632: // try_end4
  930866:                                 r15 = {'value': null, 'done': false};
  930867:                                 r15[0] = r16;
  930868:                                 return r15;
  930869: case 644: // try_start_5
  930870:                                 r2 = r7;
  930871:                                 _closure2_slot5 = r7;
  930872: case 651: // try_end5
  930873:                                 r15 = {'value': undefined, 'done': true};
  930874:                                 return r15;
  930875: case 659: // try_start_6
  930876:                                 r2 = r7;
  930877:                                 _closure2_slot5 = r7;
  930878: case 666: // try_end6
  930879:                                 r15 = {'value': undefined, 'done': true};
  930880:                                 return r15;
  930881: case 674: // try_start_7
  930882:                                 r2 = r7;
  930883:                                 _closure2_slot5 = r7;
  930884: case 681: // try_end7
  930885:                                 r15 = {'value': null, 'done': true};
  930886:                                 r15[0] = r0;
  930887:                                 return r15;
  930888: case 693: // try_start_8
  930889:                                 r2 = r7;
  930890:                                 _closure2_slot5 = r7;
  930891:                                 throw r0;
  930892: case 702: // try_end8 // catch_target0 // catch_target1 // catch_target2 // catch_target3 // catch_target4 // catch_target5 // catch_target6 // catch_target7 // catch_target8
  930893:                                 CatchBlockStart(arg_register=15);
  930894:                                 r6 = r15;
  930895:                                 var _closure2_slot2 = r15;
  930896:                                 r15 = _closure2_slot3;
  930897:                                 if(!(r14 !== r15)) { _fun37533_ip = 741; continue _fun37533 }
  930898: case 719:
  930899:                                 if(!(r5 !== r15)) { _fun37533_ip = 732; continue _fun37533 }
  930900: case 723:
  930901:                                 _closure2_slot4 = r4;
  930902:                                 _fun37533_ip = 60; continue _fun37533;
  930903: case 732:
  930904:                                 _closure2_slot4 = r5;
  930905:                                 _fun37533_ip = 60; continue _fun37533;
  930906: case 741:
  930907:                                 r2 = r7;
  930908:                                 _closure2_slot5 = r7;
  930909:                                 throw r6;
  930910: case 750:
  930911:                                 if(!(r3 !== r5)) { _fun37533_ip = 778; continue _fun37533 }
  930912: case 754:
  930913:                                 if(!(r3 !== r4)) { _fun37533_ip = 766; continue _fun37533 }
  930914: case 758:
  930915:                                 r3 = {'value': undefined, 'done': true};
  930916:                                 return r3;
  930917: case 766:
  930918:                                 r3 = {'value': null, 'done': true};
  930919:                                 r3[0] = r0;
  930920:                                 return r3;
  930921: case 778:
  930922:                                 throw r0;
  930923: case 780:
  930924:                                 r0 = 3;
  930925:                                 r2 = r0;
  930926:                                 _closure2_slot5 = r0;
  930927:                                 r20 = 'Generator functions may not be called on executing generators';
  930928:                                 r0 = throwTypeError(r21);
  930929:                             }
  930930:                         };
  930931:                         return r1;
  930932:                     };
  930933:                     r1 = this;
  930934:                     r1 = r3.bind(r0)(r2, r1, r4);
  930935:                     return r1;
  930936:                 };
  930937:                 r1[0] = r3;
  930938:                 r2 = async function() { // Original name: close, environment: r2
  930939:                     r0 = undefined;
  930940:                     r1 = undefined;
  930941:                     r1 = arguments;
  930942:                     r4 = r1;
  930943:                     r3 = makeAsyncIterator;
  930944:                     r2 = function* () { // Original name: ?anon_2_close, environment: r1
  930945:                         r0 = 0;
  930946:                         var _closure2_slot4 = r0;
  930947:                         var _closure2_slot5 = r0;
  930948:                         var _closure2_slot3 = r0;
  930949:                         r1 = function* () { // Original name: ?anon_2_close, environment: r1
  930950:                             _fun37534: for(var _fun37534_ip = 0; ; ) switch(_fun37534_ip) {
  930951: case 0:
  930952:                                 r0 = _closure2_slot5;
  930953:                                 r2 = r0;
  930954:                                 r4 = 2;
  930955:                                 if(!(r0 !== r4)) { _fun37534_ip = 827; continue _fun37534 }
  930956: case 20:
  930957:                                 r0 = arguments[1];
  930958:                                 r3 = arguments[0];
  930959:                                 r17 = r2;
  930960:                                 r7 = 3;
  930961:                                 r5 = 1;
  930962:                                 r16 = 0;
  930963:                                 r15 = global;
  930964:                                 r14 = undefined;
  930965:                                 r13 = '';
  930966:                                 r12 = 5;
  930967:                                 r11 = null;
  930968:                                 r10 = 4;
  930969:                                 r8 = true;
  930970:                                 if(!(r17 !== r7)) { _fun37534_ip = 797; continue _fun37534 }
  930971: case 65: // try_start_0
  930972:                                 r2 = r4;
  930973:                                 _closure2_slot5 = r4;
  930974:                                 r17 = _closure2_slot4;
  930975:                                 if(!(r16 !== r17)) { _fun37534_ip = 404; continue _fun37534 }
  930976: case 83:
  930977:                                 if(!(r5 !== r17)) { _fun37534_ip = 352; continue _fun37534 }
  930978: case 90:
  930979:                                 if(!(r4 !== r17)) { _fun37534_ip = 331; continue _fun37534 }
  930980: case 97:
  930981:                                 if(!(r7 !== r17)) { _fun37534_ip = 280; continue _fun37534 }
  930982: case 104:
  930983:                                 if(!(r10 !== r17)) { _fun37534_ip = 219; continue _fun37534 }
  930984: case 108:
  930985:                                 if(!(r3 !== r5)) { _fun37534_ip = 210; continue _fun37534 }
  930986: case 112:
  930987:                                 if(!(r3 !== r4)) { _fun37534_ip = 179; continue _fun37534 }
  930988: case 116:
  930989:                                 r17 = _closure2_slot1;
  930990:                                 r18 = _closure1_slot25;
  930991:                                 r17 = _env_r17_slot0;
  930992:                                 r17 = r18[r17];
  930993:                                 if(!r17) { _fun37534_ip = 542; continue _fun37534 }
  930994: case 142:
  930995:                                 r17 = _closure2_slot1;
  930996:                                 r18 = _closure1_slot25;
  930997:                                 r17 = _env_r17_slot0;
  930998:                                 r17 = r18[r17];
  930999:                                 r17 = r17.length;
  931000:                                 if(!(!(r17 > r16))) { _fun37534_ip = 591; continue _fun37534 }
  931001: case 174:
  931002:                                 _fun37534_ip = 542; continue _fun37534;
  931003: case 179:
  931004:                                 _closure2_slot3 = r16;
  931005:                                 r17 = _closure2_slot1;
  931006:                                 _env_r17_slot1 = r11;
  931007:                                 r2 = r7;
  931008:                                 _closure2_slot5 = r7;
  931009: case 198: // try_end0
  931010:                                 r17 = {'value': null, 'done': true};
  931011:                                 r17[0] = r0;
  931012:                                 return r17;
  931013: case 210: // try_start_1
  931014:                                 r2 = r7;
  931015:                                 _closure2_slot5 = r7;
  931016:                                 throw r0;
  931017: case 219:
  931018:                                 if(!(r3 !== r5)) { _fun37534_ip = 271; continue _fun37534 }
  931019: case 223:
  931020:                                 if(!(r3 !== r4)) { _fun37534_ip = 240; continue _fun37534 }
  931021: case 227:
  931022:                                 r17 = _closure2_slot1;
  931023:                                 _env_r17_slot1 = r0;
  931024:                                 _fun37534_ip = 494; continue _fun37534;
  931025: case 240:
  931026:                                 _closure2_slot3 = r16;
  931027:                                 r18 = _closure2_slot1;
  931028:                                 _closure1_slot1 = r11;
  931029:                                 r2 = r7;
  931030:                                 _closure2_slot5 = r7;
  931031: case 259: // try_end1
  931032:                                 r18 = {'value': null, 'done': true};
  931033:                                 r18[0] = r0;
  931034:                                 return r18;
  931035: case 271: // try_start_2
  931036:                                 r2 = r7;
  931037:                                 _closure2_slot5 = r7;
  931038:                                 throw r0;
  931039: case 280:
  931040:                                 r18 = _closure2_slot0;
  931041:                                 r19 = _closure2_slot1;
  931042:                                 r20 = _closure2_slot2;
  931043:                                 r6 = r20;
  931044:                                 _closure2_slot3 = r5;
  931045:                                 _closure1_slot1 = r20;
  931046:                                 r20 = _closure1_slot2;
  931047:                                 r19 = r20.captureException;
  931048:                                 r18 = _closure1_slot1;
  931049:                                 r18 = r19.bind(r20)(r18);
  931050:                                 _fun37534_ip = 564; continue _fun37534;
  931051: case 331:
  931052:                                 r19 = _closure2_slot1;
  931053:                                 r18 = _closure2_slot2;
  931054:                                 r6 = r18;
  931055:                                 _closure2_slot3 = r16;
  931056:                                 _closure1_slot1 = r11;
  931057:                                 throw r18;
  931058: case 352:
  931059:                                 if(!(r3 !== r5)) { _fun37534_ip = 395; continue _fun37534 }
  931060: case 356:
  931061:                                 if(!(r3 !== r4)) { _fun37534_ip = 376; continue _fun37534 }
  931062: case 360:
  931063:                                 r18 = _closure2_slot1;
  931064:                                 r19 = _closure1_slot2;
  931065:                                 if(r19) { _fun37534_ip = 672; continue _fun37534 }
  931066: case 374:
  931067:                                 _fun37534_ip = 453; continue _fun37534;
  931068: case 376:
  931069:                                 r2 = r7;
  931070:                                 _closure2_slot5 = r7;
  931071: case 383: // try_end2
  931072:                                 r19 = {'value': null, 'done': true};
  931073:                                 r19[0] = r0;
  931074:                                 return r19;
  931075: case 395: // try_start_3
  931076:                                 r2 = r7;
  931077:                                 _closure2_slot5 = r7;
  931078:                                 throw r0;
  931079: case 404:
  931080:                                 if(!(r3 !== r5)) { _fun37534_ip = 740; continue _fun37534 }
  931081: case 411:
  931082:                                 if(!(r3 !== r4)) { _fun37534_ip = 721; continue _fun37534 }
  931083: case 418:
  931084:                                 var _closure2_slot1 = r9;
  931085:                                 var _closure2_slot0 = r19;
  931086:                                 var _closure3_slot0 = r14;
  931087:                                 _closure1_slot3 = r8;
  931088:                                 r19 = _closure1_slot2;
  931089:                                 r18 = r9;
  931090:                                 if(r19) { _fun37534_ip = 672; continue _fun37534 }
  931091: case 453:
  931092:                                 _closure2_slot3 = r4;
  931093:                                 r19 = _closure1_slot1;
  931094:                                 r17 = r18;
  931095:                                 if(r19) { _fun37534_ip = 494; continue _fun37534 }
  931096: case 467:
  931097:                                 r19 = _closure1_slot4;
  931098:                                 _closure2_slot4 = r10;
  931099:                                 r2 = r5;
  931100:                                 _closure2_slot5 = r5;
  931101: case 482: // try_end3
  931102:                                 r18 = {'value': null, 'done': false};
  931103:                                 r18[0] = r19;
  931104:                                 return r18;
  931105: case 494: // try_start_4
  931106:                                 r18 = _closure1_slot25;
  931107:                                 r17 = _env_r17_slot0;
  931108:                                 r17 = r18[r17];
  931109:                                 if(!r17) { _fun37534_ip = 542; continue _fun37534 }
  931110: case 513:
  931111:                                 r17 = _closure2_slot1;
  931112:                                 r18 = _closure1_slot25;
  931113:                                 r17 = _env_r17_slot0;
  931114:                                 r17 = r18[r17];
  931115:                                 r17 = r17.length;
  931116:                                 if(!(!(r17 > r16))) { _fun37534_ip = 591; continue _fun37534 }
  931117: case 542:
  931118:                                 r17 = _closure2_slot1;
  931119:                                 r18 = _env_r17_slot1;
  931120:                                 r17 = r18.close;
  931121:                                 r17 = r17.bind(r18)();
  931122:                                 _closure2_slot3 = r5;
  931123: case 564:
  931124:                                 _closure2_slot3 = r16;
  931125:                                 r17 = _closure2_slot1;
  931126:                                 _env_r17_slot1 = r11;
  931127:                                 r2 = r7;
  931128:                                 _closure2_slot5 = r7;
  931129: case 583: // try_end4
  931130:                                 r17 = {'value': undefined, 'done': true};
  931131:                                 return r17;
  931132: case 591: // try_start_5
  931133:                                 r17 = _closure2_slot0;
  931134:                                 r18 = _closure2_slot1;
  931135:                                 r21 = _closure1_slot25;
  931136:                                 r20 = _closure1_slot0;
  931137:                                 r20 = r21[r20];
  931138:                                 _env_r17_slot0 = r20;
  931139:                                 r20 = _closure1_slot25;
  931140:                                 r19 = _closure1_slot0;
  931141:                                 r20[r19] = r13;
  931142:                                 r19 = _closure1_slot1;
  931143:                                 r18 = r19.write;
  931144:                                 r17 = _env_r17_slot0;
  931145:                                 r18 = r18.bind(r19)(r17);
  931146:                                 _closure2_slot4 = r12;
  931147:                                 r2 = r5;
  931148:                                 _closure2_slot5 = r5;
  931149: case 660: // try_end5
  931150:                                 r17 = {'value': null, 'done': false};
  931151:                                 r17[0] = r18;
  931152:                                 return r17;
  931153: case 672: // try_start_6
  931154:                                 r19 = r15.Promise;
  931155:                                 r18 = Object.create(r19.prototype);
  931156:                                 r22 = function(a0) {
  931157:                                     r2 = global;
  931158:                                     r3 = r2.setTimeout;
  931159:                                     r0 = 10;
  931160:                                     r1 = undefined;
  931161:                                     r2 = a0;
  931162:                                     r2 = r3.bind(r1)(r2, r0);
  931163:                                     return r2;
  931164:                                 };
  931165:                                 r23 = r18;
  931166:                                 r17 = new r24[r19](r23, r22);
  931167:                                 _closure2_slot4 = r5;
  931168:                                 r2 = r5;
  931169:                                 _closure2_slot5 = r5;
  931170: case 705: // try_end6
  931171:                                 r18 = r17 instanceof Object ? r17 : r18;
  931172:                                 r17 = {'value': null, 'done': false};
  931173:                                 r17[0] = r18;
  931174:                                 return r17;
  931175: case 721: // try_start_7
  931176:                                 r2 = r7;
  931177:                                 _closure2_slot5 = r7;
  931178: case 728: // try_end7
  931179:                                 r17 = {'value': null, 'done': true};
  931180:                                 r17[0] = r0;
  931181:                                 return r17;
  931182: case 740: // try_start_8
  931183:                                 r2 = r7;
  931184:                                 _closure2_slot5 = r7;
  931185:                                 throw r0;
  931186: case 749: // try_end8 // catch_target0 // catch_target1 // catch_target2 // catch_target3 // catch_target4 // catch_target5 // catch_target6 // catch_target7 // catch_target8
  931187:                                 CatchBlockStart(arg_register=17);
  931188:                                 r6 = r17;
  931189:                                 var _closure2_slot2 = r17;
  931190:                                 r17 = _closure2_slot3;
  931191:                                 if(!(r16 !== r17)) { _fun37534_ip = 788; continue _fun37534 }
  931192: case 766:
  931193:                                 if(!(r5 !== r17)) { _fun37534_ip = 779; continue _fun37534 }
  931194: case 770:
  931195:                                 _closure2_slot4 = r7;
  931196:                                 _fun37534_ip = 65; continue _fun37534;
  931197: case 779:
  931198:                                 _closure2_slot4 = r4;
  931199:                                 _fun37534_ip = 65; continue _fun37534;
  931200: case 788:
  931201:                                 r2 = r7;
  931202:                                 _closure2_slot5 = r7;
  931203:                                 throw r6;
  931204: case 797:
  931205:                                 if(!(r3 !== r5)) { _fun37534_ip = 825; continue _fun37534 }
  931206: case 801:
  931207:                                 if(!(r3 !== r4)) { _fun37534_ip = 813; continue _fun37534 }
  931208: case 805:
  931209:                                 r3 = {'value': undefined, 'done': true};
  931210:                                 return r3;
  931211: case 813:
  931212:                                 r3 = {'value': null, 'done': true};
  931213:                                 r3[0] = r0;
  931214:                                 return r3;
  931215: case 825:
  931216:                                 throw r0;
  931217: case 827:
  931218:                                 r0 = 3;
  931219:                                 r2 = r0;
  931220:                                 _closure2_slot5 = r0;
  931221:                                 r22 = 'Generator functions may not be called on executing generators';
  931222:                                 r0 = throwTypeError(r23);
  931223:                             }
  931224:                         };
  931225:                         return r1;
  931226:                     };
  931227:                     r1 = this;
  931228:                     r1 = r3.bind(r0)(r2, r1, r4);
  931229:                     return r1;
  931230:                 };
  931231:                 r1[1] = r2;
  931232:                 return r1;
  931233:             };
  931234:             var _closure0_slot22 = r4;
  931235:             r11 = function() { // Original name: getRecordingMeta, environment: r5
  931236:                 r0 = global;
  931237:                 r0 = r0.Date;
  931238:                 r3 = Object.create(r0.prototype);
  931239:                 r4 = r3;
  931240:                 r0 = new r5[r0](r4);
  931241:                 r2 = _closure0_slot15;
  931242:                 r0 = r0 instanceof Object ? r0 : r3;
  931243:                 r2 = r2 - r0;
  931244:                 r0 = {'path': null, 'title': undefined, 'duration': null, 'date': null};
  931245:                 r3 = _closure0_slot16;
  931246:                 r0[0] = r3;
  931247:                 r0[2] = r2;
  931248:                 r2 = _closure0_slot15;
  931249:                 r1 = r2.toISOString;
  931250:                 r1 = r1.bind(r2)();
  931251:                 r0[3] = r1;
  931252:                 return r0;
  931253:             };
  931254:             var _closure0_slot23 = r11;
  931255:             r4 = function(a0) { // Original name: getAudioPaths, environment: r5
  931256:                 _fun16115: for(var _fun16115_ip = 0; ; ) switch(_fun16115_ip) {
  931257: case 0:
  931258:                     r2 = a0;
  931259:                     if(r2) { _fun16115_ip = 18; continue _fun16115 }
  931260: case 6:
  931261:                     r1 = {'uri': '', 'audioPath': ''};
  931262:                     return r1;
  931263: case 18:
  931264:                     r3 = r2.startsWith;
  931265:                     r1 = 'file://';
  931266:                     r1 = r3.bind(r2)(r1);
  931267:                     r3 = r2;
  931268:                     if(!r1) { _fun16115_ip = 52; continue _fun16115 }
  931269: case 38:
  931270:                     r1 = r2.substring;
  931271:                     r0 = 7;
  931272:                     r3 = r1.bind(r2)(r0);
  931273: case 52:
  931274:                     r4 = r3.split;
  931275:                     r2 = '.';
  931276:                     r2 = r4.bind(r3)(r2);
  931277:                     r4 = r2.length;
  931278:                     r0 = 1;
  931279:                     r0 = r4 - r0;
  931280:                     r9 = r2[r0];
  931281:                     r13 = _closure0_slot18;
  931282:                     r11 = _closure0_slot16;
  931283:                     r1 = global;
  931284:                     r1 = r1.HermesInternal;
  931285:                     r5 = r1.concat;
  931286:                     r10 = '/Microphone.';
  931287:                     r12 = '/';
  931288:                     r14 = '';
  931289:                     r2 = r15[r5](r14, r13, r12, r11, r10, r9);
  931290:                     r1 = {'uri': null, 'audioPath': null};
  931291:                     r1[0] = r3;
  931292:                     r1[1] = r2;
  931293:                     return r1;
  931294:                 }
  931295:             };
  931296:             var _closure0_slot24 = r4;
  931297:             r4 = function(a0) { // Original name: onNewData, environment: r5
  931298:                 r2 = a0;
  931299:                 var _closure1_slot0 = r2;
  931300:                 r2 = {};
  931301:                 var _closure1_slot1 = r2;
  931302:                 r2 = {};
  931303:                 var _closure1_slot2 = r2;
  931304:                 r2 = {};
  931305:                 _closure0_slot25 = r2;
  931306:                 r2 = _closure0_slot15;
  931307:                 r1 = r2.getTime;
  931308:                 r1 = r1.bind(r2)();
  931309:                 var _closure1_slot3 = r1;
  931310:                 r0 = function(a0) { // Environment: r0
  931311:                     _fun27379: for(var _fun27379_ip = 0; ; ) switch(_fun27379_ip) {
  931312: case 0:
  931313:                         r7 = _closure1_slot0;
  931314:                         r4 = undefined;
  931315:                         r6 = a0;
  931316:                         r8 = r7.bind(r4)(r6);
  931317:                         r5 = null;
  931318:                         if(!(r8 != r5)) { _fun27379_ip = 545; continue _fun27379 }
  931319: case 26:
  931320:                         r7 = r8.name;
  931321:                         r10 = _closure0_slot17;
  931322:                         r10 = r10[r7];
  931323:                         if(!(r10 !== r4)) { _fun27379_ip = 543; continue _fun27379 }
  931324: case 49:
  931325:                         r10 = _closure0_slot26;
  931326:                         r10 = r10[r7];
  931327:                         if(!(r10 === r4)) { _fun27379_ip = 160; continue _fun27379 }
  931328: case 61:
  931329:                         r11 = _closure0_slot26;
  931330:                         r10 = global;
  931331:                         r13 = r10.Object;
  931332:                         r12 = r13.keys;
  931333:                         r10 = r8.values;
  931334:                         r10 = r12.bind(r13)(r10);
  931335:                         r11[r7] = r10;
  931336:                         r10 = _closure0_slot26;
  931337:                         r20 = r10[r7];
  931338:                         r11 = ['time', 'seconds_elapsed'];
  931339:                         r19 = 2;
  931340:                         r21 = r11;
  931341:                         r1 = arraySpread(r22, r21, r20);
  931342:                         r10 = r11.join;
  931343:                         r11 = r10.bind(r11)();
  931344:                         r10 = '\n';
  931345:                         r12 = r11 + r10;
  931346:                         r11 = _closure0_slot25;
  931347:                         r10 = r11[r7];
  931348:                         if(r10) { _fun27379_ip = 152; continue _fun27379 }
  931349: case 148:
  931350:                         r10 = '';
  931351: case 152:
  931352:                         r10 = r12 + r10;
  931353:                         r11[r7] = r10;
  931354: case 160:
  931355:                         r10 = _closure0_slot25;
  931356:                         r10 = r10[r7];
  931357:                         if(!(r10 === r4)) { _fun27379_ip = 184; continue _fun27379 }
  931358: case 172:
  931359:                         r11 = _closure0_slot25;
  931360:                         r10 = '';
  931361:                         r11[r7] = r10;
  931362: case 184:
  931363:                         r10 = _closure0_slot26;
  931364:                         r15 = r10[r7];
  931365:                         r13 = r8.time;
  931366:                         r10 = r8.time;
  931367:                         r1 = 1000000;
  931368:                         r1 = r10 / r1;
  931369:                         r10 = _closure1_slot3;
  931370:                         r0 = r1 - r10;
  931371:                         r10 = global;
  931372:                         r11 = r10.HermesInternal;
  931373:                         r12 = r11.concat;
  931374:                         r14 = ',';
  931375:                         r11 = '';
  931376:                         r1 = 1000;
  931377:                         r1 = r0 / r1;
  931378:                         r13 = r12.bind(r11)(r13, r14, r1);
  931379:                         r12 = r15.length;
  931380:                         r0 = 0;
  931381:                         r3 = r0 < r12;
  931382:                         r1 = 1;
  931383:                         r12 = r13;
  931384:                         if(!r3) { _fun27379_ip = 349; continue _fun27379 }
  931385: case 280:
  931386:                         r16 = r8.values;
  931387:                         r11 = r15[r0];
  931388:                         r18 = r16[r11];
  931389:                         r2 = r0;
  931390:                         r16 = r13;
  931391:                         r11 = r14;
  931392:                         if(!(r18 !== r4)) { _fun27379_ip = 329; continue _fun27379 }
  931393: case 306:
  931394:                         r11 = r14;
  931395:                         if(!(r18 !== r5)) { _fun27379_ip = 329; continue _fun27379 }
  931396: case 313:
  931397:                         r17 = r10.HermesInternal;
  931398:                         r17 = r17.concat;
  931399:                         r11 = r17.bind(r14)(r18);
  931400: case 329:
  931401:                         r13 = r16 + r11;
  931402:                         r0 = r2 + r1;
  931403:                         r11 = r15.length;
  931404:                         r12 = r13;
  931405:                         if(r0 < r11) { _fun27379_ip = 280; continue _fun27379 }
  931406: case 349:
  931407:                         r11 = '\n';
  931408:                         r12 = r12 + r11;
  931409:                         r11 = _closure0_slot25;
  931410:                         r11 = r11[r7];
  931411:                         r13 = r11.length;
  931412:                         r11 = r12.length;
  931413:                         r11 = r13 + r11;
  931414:                         r3 = _closure0_slot10;
  931415:                         if(!(!(r11 < r3))) { _fun27379_ip = 457; continue _fun27379 }
  931416: case 387:
  931417:                         r11 = _closure1_slot2;
  931418:                         r13 = r11[r7];
  931419:                         if(r13) { _fun27379_ip = 473; continue _fun27379 }
  931420: case 398:
  931421:                         r3 = true;
  931422:                         r11[r7] = r3;
  931423:                         r14 = _closure0_slot2;
  931424:                         r13 = r14.captureMessage;
  931425:                         r10 = r10.HermesInternal;
  931426:                         r15 = r10.concat;
  931427:                         r11 = ' exceeded 50MB safety limit, dropping data';
  931428:                         r10 = 'Buffer for ';
  931429:                         r11 = r15.bind(r10)(r7, r11);
  931430:                         r10 = {'level': 'warning'};
  931431:                         r10 = r13.bind(r14)(r11, r10);
  931432:                         _fun27379_ip = 473; continue _fun27379;
  931433: case 457:
  931434:                         r11 = _closure0_slot25;
  931435:                         r10 = r11[r7];
  931436:                         r10 = r10 + r12;
  931437:                         r11[r7] = r10;
  931438: case 473:
  931439:                         r9 = _closure1_slot1;
  931440:                         r10 = r9[r7];
  931441:                         if(!(r10 !== r4)) { _fun27379_ip = 499; continue _fun27379 }
  931442: case 485:
  931443:                         r11 = r8.time;
  931444:                         r10 = r9[r7];
  931445:                         if(!(r11 > r10)) { _fun27379_ip = 541; continue _fun27379 }
  931446: case 499:
  931447:                         r8 = r8.time;
  931448:                         r1 = 1000000000;
  931449:                         r8 = r8 + r1;
  931450:                         r9[r7] = r8;
  931451:                         r6 = _closure0_slot17;
  931452:                         r7 = r6[r7];
  931453:                         if(!(r7 != r5)) { _fun27379_ip = 541; continue _fun27379 }
  931454: case 531:
  931455:                         r6 = r7.flush;
  931456:                         r6 = r6.bind(r7)();
  931457: case 541:
  931458:                         return r4;
  931459: case 543:
  931460:                         return r4;
  931461: case 545:
  931462:                         return r4;
  931463:                     }
  931464:                 };
  931465:                 return r0;
  931466:             };
  931467:             var _closure0_slot27 = r4;
  931468:             r4 = function(a0) { // Original name: onRecordingUpdate, environment: r5
  931469:                 _fun16119: for(var _fun16119_ip = 0; ; ) switch(_fun16119_ip) {
  931470: case 0:
  931471:                     r5 = a0;
  931472:                     r3 = r5.error;
  931473:                     if(!r3) { _fun16119_ip = 99; continue _fun16119 }
  931474: case 14:
  931475:                     r4 = r5.error;
  931476:                     r3 = _closure0_slot28;
  931477:                     if(!(r4 !== r3)) { _fun16119_ip = 99; continue _fun16119 }
  931478: case 27:
  931479:                     r3 = r5.error;
  931480:                     _closure0_slot28 = r3;
  931481:                     r7 = _closure0_slot2;
  931482:                     r6 = r7.captureMessage;
  931483:                     r8 = r5.error;
  931484:                     r3 = global;
  931485:                     r3 = r3.HermesInternal;
  931486:                     r4 = r3.concat;
  931487:                     r3 = 'Audio recorder error: ';
  931488:                     r4 = r4.bind(r3)(r8);
  931489:                     r3 = {'level': 'error', 'extra': null};
  931490:                     r8 = {'recordingStatus': null};
  931491:                     r8[0] = r5;
  931492:                     r3[1] = r8;
  931493:                     r3 = r6.bind(r7)(r4, r3);
  931494: case 99:
  931495:                     r3 = r5.isRecording;
  931496:                     if(r3) { _fun16119_ip = 112; continue _fun16119 }
  931497: case 108:
  931498:                     r1 = undefined;
  931499:                     return r1;
  931500: case 112:
  931501:                     r3 = _closure0_slot19;
  931502:                     r1 = null;
  931503:                     if(!(r3 != r1)) { _fun16119_ip = 190; continue _fun16119 }
  931504: case 122:
  931505:                     r2 = {'name': 'microphone', 'time': null, 'values': null};
  931506:                     r4 = global;
  931507:                     r6 = r4.Date;
  931508:                     r4 = r6.now;
  931509:                     r4 = r4.bind(r6)();
  931510:                     r0 = 1000000;
  931511:                     r0 = r4 * r0;
  931512:                     r2[1] = r0;
  931513:                     r4 = {'dBFS': null};
  931514:                     r5 = r5.metering;
  931515:                     r4[0] = r5;
  931516:                     r2[2] = r4;
  931517:                     r1 = undefined;
  931518:                     r2 = r3.bind(r1)(r2);
  931519: case 190:
  931520:                     r1 = undefined;
  931521:                     return r1;
  931522:                 }
  931523:             };
  931524:             var _closure0_slot29 = r4;
  931525:             r4 = async function(a0) { // Original name: makeCurFileDir, environment: r5
  931526:                 r0 = undefined;
  931527:                 r2 = undefined;
  931528:                 r2 = arguments;
  931529:                 r4 = r2;
  931530:                 r3 = makeAsyncIterator;
  931531:                 r2 = function* (a0) { // Original name: ?anon_0_makeCurFileDir, environment: r2
  931532:                     r2 = a0;
  931533:                     var _closure1_slot0 = r2;
  931534:                     r0 = 0;
  931535:                     var _closure1_slot5 = r0;
  931536:                     var _closure1_slot6 = r0;
  931537:                     var _closure1_slot4 = r0;
  931538:                     r1 = function* (a0) { // Original name: ?anon_0_makeCurFileDir, environment: r1
  931539:                         _fun34605: for(var _fun34605_ip = 0; ; ) switch(_fun34605_ip) {
  931540: case 0:
  931541:                             r0 = _closure1_slot6;
  931542:                             r2 = r0;
  931543:                             r4 = 2;
  931544:                             if(!(r0 !== r4)) { _fun34605_ip = 694; continue _fun34605 }
  931545: case 20:
  931546:                             r0 = arguments[1];
  931547:                             r3 = a0;
  931548:                             r20 = r2;
  931549:                             r7 = 3;
  931550:                             r5 = 1;
  931551:                             r19 = 0;
  931552:                             r17 = undefined;
  931553:                             r16 = global;
  931554:                             r15 = '-';
  931555:                             r14 = '_';
  931556:                             r13 = '';
  931557:                             r12 = '/';
  931558:                             r11 = "' already exists during mkdir";
  931559:                             r10 = "Directory '";
  931560:                             r9 = null;
  931561:                             r8 = 'already exists';
  931562:                             if(!(r20 !== r7)) { _fun34605_ip = 664; continue _fun34605 }
  931563: case 81: // try_start_0
  931564:                             r2 = r4;
  931565:                             _closure1_slot6 = r4;
  931566:                             r20 = _closure1_slot5;
  931567:                             if(!(r19 !== r20)) { _fun34605_ip = 345; continue _fun34605 }
  931568: case 99:
  931569:                             if(!(r5 !== r20)) { _fun34605_ip = 152; continue _fun34605 }
  931570: case 103:
  931571:                             if(!(r3 !== r5)) { _fun34605_ip = 143; continue _fun34605 }
  931572: case 107:
  931573:                             if(!(r3 !== r4)) { _fun34605_ip = 120; continue _fun34605 }
  931574: case 111:
  931575:                             _closure1_slot4 = r19;
  931576:                             _fun34605_ip = 330; continue _fun34605;
  931577: case 120:
  931578:                             _closure1_slot4 = r19;
  931579:                             r2 = r7;
  931580:                             _closure1_slot6 = r7;
  931581: case 131: // try_end0
  931582:                             r20 = {'value': null, 'done': true};
  931583:                             r20[0] = r0;
  931584:                             return r20;
  931585: case 143: // try_start_1
  931586:                             r2 = r7;
  931587:                             _closure1_slot6 = r7;
  931588:                             throw r0;
  931589: case 152:
  931590:                             r20 = _closure1_slot1;
  931591:                             r21 = _closure1_slot3;
  931592:                             r6 = r21;
  931593:                             _closure1_slot4 = r19;
  931594:                             _env_r20_slot2 = r21;
  931595:                             r20 = _env_r20_slot2;
  931596:                             r22 = r20 == r9;
  931597:                             r21 = undefined;
  931598:                             if(r22) { _fun34605_ip = 208; continue _fun34605 }
  931599: case 184:
  931600:                             r22 = r20.message;
  931601:                             r20 = r22 == r9;
  931602:                             r21 = undefined;
  931603:                             if(r20) { _fun34605_ip = 208; continue _fun34605 }
  931604: case 198:
  931605:                             r20 = r22.includes;
  931606:                             r21 = r20.bind(r22)(r8);
  931607: case 208:
  931608:                             r20 = _closure1_slot1;
  931609:                             if(r21) { _fun34605_ip = 221; continue _fun34605 }
  931610: case 215:
  931611:                             r21 = _env_r20_slot2;
  931612:                             throw r21;
  931613: case 221:
  931614:                             r25 = _closure1_slot2;
  931615:                             r23 = _env_r25_slot2;
  931616:                             r22 = r23.captureMessage;
  931617:                             r24 = _env_r20_slot1;
  931618:                             r21 = r16.HermesInternal;
  931619:                             r21 = r21.concat;
  931620:                             r21 = r21.bind(r10)(r24, r11);
  931621:                             r24 = {'curFileDir': null, 'start': null, 'error': null};
  931622:                             r25 = _env_r25_slot16;
  931623:                             r24[0] = r25;
  931624:                             r26 = _env_r20_slot0;
  931625:                             r25 = r26.toISOString;
  931626:                             r25 = r25.bind(r26)();
  931627:                             r24[1] = r25;
  931628:                             r20 = _env_r20_slot2;
  931629:                             r26 = r20 == r9;
  931630:                             r25 = undefined;
  931631:                             if(r26) { _fun34605_ip = 306; continue _fun34605 }
  931632: case 301:
  931633:                             r25 = r20.message;
  931634: case 306:
  931635:                             r20 = {'level': 'warning', 'extra': null};
  931636:                             r24[2] = r25;
  931637:                             r20[1] = r24;
  931638:                             r20 = r22.bind(r23)(r21, r20);
  931639: case 330:
  931640:                             r2 = r7;
  931641:                             _closure1_slot6 = r7;
  931642: case 337: // try_end1
  931643:                             r20 = {'value': undefined, 'done': true};
  931644:                             return r20;
  931645: case 345: // try_start_2
  931646:                             if(!(r3 !== r5)) { _fun34605_ip = 620; continue _fun34605 }
  931647: case 352:
  931648:                             if(!(r3 !== r4)) { _fun34605_ip = 601; continue _fun34605 }
  931649: case 359:
  931650:                             var _closure1_slot2 = r18;
  931651:                             var _closure1_slot1 = r20;
  931652:                             r28 = _closure1_slot0;
  931653:                             var _closure2_slot0 = r28;
  931654:                             var _closure2_slot1 = r17;
  931655:                             r21 = r28.getUTCFullYear;
  931656:                             r27 = r21.bind(r28)();
  931657:                             r22 = _closure0_slot42;
  931658:                             r21 = r28.getUTCMonth;
  931659:                             r21 = r21.bind(r28)();
  931660:                             r21 = r21 + r5;
  931661:                             r37 = r22.bind(r19)(r21);
  931662:                             r21 = r28.getUTCDate;
  931663:                             r21 = r21.bind(r28)();
  931664:                             r35 = r22.bind(r19)(r21);
  931665:                             r21 = r28.getUTCHours;
  931666:                             r21 = r21.bind(r28)();
  931667:                             r33 = r22.bind(r19)(r21);
  931668:                             r21 = r28.getUTCMinutes;
  931669:                             r21 = r21.bind(r28)();
  931670:                             r31 = r22.bind(r19)(r21);
  931671:                             r21 = r28.getUTCSeconds;
  931672:                             r21 = r21.bind(r28)();
  931673:                             r29 = r22.bind(r19)(r21);
  931674:                             r21 = r16.HermesInternal;
  931675:                             r21 = r21.concat;
  931676:                             r40 = r13;
  931677:                             r39 = r27;
  931678:                             r38 = r15;
  931679:                             r36 = r15;
  931680:                             r34 = r14;
  931681:                             r32 = r15;
  931682:                             r30 = r15;
  931683:                             r21 = r41[r21](r40, r39, r38, r37, r36, r35, r34, r33, r32, r31, r30, r29);
  931684:                             var _closure0_slot16 = r21;
  931685:                             r23 = _closure0_slot18;
  931686:                             r22 = _closure0_slot16;
  931687:                             r21 = r16.HermesInternal;
  931688:                             r21 = r21.concat;
  931689:                             r22 = r21.bind(r13)(r23, r12, r22);
  931690:                             _closure2_slot1 = r22;
  931691:                             _closure1_slot4 = r5;
  931692:                             r20 = _closure0_slot7;
  931693:                             r20 = r20.default;
  931694:                             r21 = r20.fs;
  931695:                             r20 = r21.mkdir;
  931696:                             r21 = r20.bind(r21)(r22);
  931697:                             _closure1_slot5 = r4;
  931698:                             r2 = r5;
  931699:                             _closure1_slot6 = r5;
  931700: case 589: // try_end2
  931701:                             r20 = {'value': null, 'done': false};
  931702:                             r20[0] = r21;
  931703:                             return r20;
  931704: case 601: // try_start_3
  931705:                             r2 = r7;
  931706:                             _closure1_slot6 = r7;
  931707: case 608: // try_end3
  931708:                             r20 = {'value': null, 'done': true};
  931709:                             r20[0] = r0;
  931710:                             return r20;
  931711: case 620: // try_start_4
  931712:                             r2 = r7;
  931713:                             _closure1_slot6 = r7;
  931714:                             throw r0;
  931715: case 629: // try_end4 // catch_target0 // catch_target1 // catch_target2 // catch_target3 // catch_target4
  931716:                             CatchBlockStart(arg_register=20);
  931717:                             r6 = r20;
  931718:                             var _closure1_slot3 = r20;
  931719:                             r20 = _closure1_slot4;
  931720:                             if(!(r19 !== r20)) { _fun34605_ip = 655; continue _fun34605 }
  931721: case 646:
  931722:                             _closure1_slot5 = r5;
  931723:                             _fun34605_ip = 81; continue _fun34605;
  931724: case 655:
  931725:                             r2 = r7;
  931726:                             _closure1_slot6 = r7;
  931727:                             throw r6;
  931728: case 664:
  931729:                             if(!(r3 !== r5)) { _fun34605_ip = 692; continue _fun34605 }
  931730: case 668:
  931731:                             if(!(r3 !== r4)) { _fun34605_ip = 680; continue _fun34605 }
  931732: case 672:
  931733:                             r3 = {'value': undefined, 'done': true};
  931734:                             return r3;
  931735: case 680:
  931736:                             r3 = {'value': null, 'done': true};
  931737:                             r3[0] = r0;
  931738:                             return r3;
  931739: case 692:
  931740:                             throw r0;
  931741: case 694:
  931742:                             r0 = 3;
  931743:                             r2 = r0;
  931744:                             _closure1_slot6 = r0;
  931745:                             r39 = 'Generator functions may not be called on executing generators';
  931746:                             r0 = throwTypeError(r40);
  931747:                         }
  931748:                     };
  931749:                     return r1;
  931750:                 };
  931751:                 r1 = this;
  931752:                 r2 = r3.bind(r0)(r2, r1, r4);
  931753:                 return r2;
  931754:             };
  931755:             var _closure0_slot32 = r4;
  931756:             r4 = async function(a0) { // Original name: setupAudio, environment: r5
  931757:                 r0 = undefined;
  931758:                 r2 = undefined;
  931759:                 r2 = arguments;
  931760:                 r4 = r2;
  931761:                 r3 = makeAsyncIterator;
  931762:                 r2 = function* (a0) { // Original name: ?anon_0_setupAudio, environment: r2
  931763:                     r2 = a0;
  931764:                     var _closure1_slot0 = r2;
  931765:                     r0 = 0;
  931766:                     var _closure1_slot2 = r0;
  931767:                     var _closure1_slot1 = r0;
  931768:                     var _closure1_slot4 = r0;
  931769:                     r1 = function* (a0) { // Original name: ?anon_0_setupAudio, environment: r1
  931770:                         _fun34607: for(var _fun34607_ip = 0; ; ) switch(_fun34607_ip) {
  931771: case 0:
  931772:                             r0 = _closure1_slot1;
  931773:                             r2 = r0;
  931774:                             r4 = 2;
  931775:                             if(!(r0 !== r4)) { _fun34607_ip = 281; continue _fun34607 }
  931776: case 20:
  931777:                             r0 = arguments[1];
  931778:                             r3 = a0;
  931779:                             r11 = r2;
  931780:                             r7 = 3;
  931781:                             r5 = 1;
  931782:                             r10 = 0;
  931783:                             r8 = undefined;
  931784:                             if(!(r11 !== r7)) { _fun34607_ip = 251; continue _fun34607 }
  931785: case 49: // try_start_0
  931786:                             r2 = r4;
  931787:                             _closure1_slot1 = r4;
  931788:                             r11 = _closure1_slot2;
  931789:                             if(!(r10 !== r11)) { _fun34607_ip = 140; continue _fun34607 }
  931790: case 64:
  931791:                             if(!(r5 !== r11)) { _fun34607_ip = 127; continue _fun34607 }
  931792: case 68:
  931793:                             if(!(r3 !== r5)) { _fun34607_ip = 118; continue _fun34607 }
  931794: case 72:
  931795:                             if(!(r3 !== r4)) { _fun34607_ip = 95; continue _fun34607 }
  931796: case 76:
  931797:                             _closure1_slot4 = r10;
  931798:                             r2 = r7;
  931799:                             _closure1_slot1 = r7;
  931800: case 87: // try_end0
  931801:                             r11 = {'value': undefined, 'done': true};
  931802:                             return r11;
  931803: case 95: // try_start_1
  931804:                             _closure1_slot4 = r10;
  931805:                             r2 = r7;
  931806:                             _closure1_slot1 = r7;
  931807: case 106: // try_end1
  931808:                             r11 = {'value': null, 'done': true};
  931809:                             r11[0] = r0;
  931810:                             return r11;
  931811: case 118: // try_start_2
  931812:                             r2 = r7;
  931813:                             _closure1_slot1 = r7;
  931814:                             throw r0;
  931815: case 127:
  931816:                             r11 = _closure1_slot3;
  931817:                             r6 = r11;
  931818:                             _closure1_slot4 = r10;
  931819:                             throw r11;
  931820: case 140:
  931821:                             if(!(r3 !== r5)) { _fun34607_ip = 207; continue _fun34607 }
  931822: case 144:
  931823:                             if(!(r3 !== r4)) { _fun34607_ip = 188; continue _fun34607 }
  931824: case 148:
  931825:                             r12 = _closure1_slot0;
  931826:                             _closure1_slot4 = r5;
  931827:                             r11 = _closure0_slot35;
  931828:                             r12 = r11.bind(r8)(r12);
  931829:                             _closure1_slot2 = r4;
  931830:                             r2 = r5;
  931831:                             _closure1_slot1 = r5;
  931832: case 176: // try_end2
  931833:                             r11 = {'value': null, 'done': false};
  931834:                             r11[0] = r12;
  931835:                             return r11;
  931836: case 188: // try_start_3
  931837:                             r2 = r7;
  931838:                             _closure1_slot1 = r7;
  931839: case 195: // try_end3
  931840:                             r11 = {'value': null, 'done': true};
  931841:                             r11[0] = r0;
  931842:                             return r11;
  931843: case 207: // try_start_4
  931844:                             r2 = r7;
  931845:                             _closure1_slot1 = r7;
  931846:                             throw r0;
  931847: case 216: // try_end4 // catch_target0 // catch_target1 // catch_target2 // catch_target3 // catch_target4
  931848:                             CatchBlockStart(arg_register=11);
  931849:                             r6 = r11;
  931850:                             var _closure1_slot3 = r11;
  931851:                             r11 = _closure1_slot4;
  931852:                             if(!(r10 !== r11)) { _fun34607_ip = 242; continue _fun34607 }
  931853: case 233:
  931854:                             _closure1_slot2 = r5;
  931855:                             _fun34607_ip = 49; continue _fun34607;
  931856: case 242:
  931857:                             r2 = r7;
  931858:                             _closure1_slot1 = r7;
  931859:                             throw r6;
  931860: case 251:
  931861:                             if(!(r3 !== r5)) { _fun34607_ip = 279; continue _fun34607 }
  931862: case 255:
  931863:                             if(!(r3 !== r4)) { _fun34607_ip = 267; continue _fun34607 }
  931864: case 259:
  931865:                             r3 = {'value': undefined, 'done': true};
  931866:                             return r3;
  931867: case 267:
  931868:                             r3 = {'value': null, 'done': true};
  931869:                             r3[0] = r0;
  931870:                             return r3;
  931871: case 279:
  931872:                             throw r0;
  931873: case 281:
  931874:                             r0 = 3;
  931875:                             r2 = r0;
  931876:                             _closure1_slot1 = r0;
  931877:                             r13 = 'Generator functions may not be called on executing generators';
  931878:                             r0 = throwTypeError(r14);
  931879:                         }
  931880:                     };
  931881:                     return r1;
  931882:                 };
  931883:                 r1 = this;
  931884:                 r2 = r3.bind(r0)(r2, r1, r4);
  931885:                 return r2;
  931886:             };
  931887:             var _closure0_slot34 = r4;
  931888:             r4 = async function(a0) { // Original name: setupAudioInner, environment: r5
  931889:                 r0 = undefined;
  931890:                 r2 = undefined;
  931891:                 r2 = arguments;
  931892:                 r4 = r2;
  931893:                 r3 = makeAsyncIterator;
  931894:                 r2 = function* (a0) { // Original name: ?anon_2_setupAudioInner, environment: r2
  931895:                     r2 = a0;
  931896:                     var _closure1_slot0 = r2;
  931897:                     r0 = 0;
  931898:                     var _closure1_slot5 = r0;
  931899:                     var _closure1_slot6 = r0;
  931900:                     var _closure1_slot4 = r0;
  931901:                     r1 = function* (a0) { // Original name: ?anon_2_setupAudioInner, environment: r1
  931902:                         _fun34608: for(var _fun34608_ip = 0; ; ) switch(_fun34608_ip) {
  931903: case 0:
  931904:                             r0 = _closure1_slot6;
  931905:                             r2 = r0;
  931906:                             r4 = 2;
  931907:                             if(!(r0 !== r4)) { _fun34608_ip = 1104; continue _fun34608 }
  931908: case 20:
  931909:                             r0 = arguments[1];
  931910:                             r3 = a0;
  931911:                             r20 = r2;
  931912:                             r7 = 3;
  931913:                             r19 = 0;
  931914:                             r17 = undefined;
  931915:                             r5 = 1;
  931916:                             r16 = null;
  931917:                             r15 = 'disable';
  931918:                             r14 = false;
  931919:                             r13 = 100;
  931920:                             r12 = 'lossless';
  931921:                             r11 = 5;
  931922:                             r10 = global;
  931923:                             r9 = 4;
  931924:                             r8 = 6;
  931925:                             if(!(r20 !== r7)) { _fun34608_ip = 1074; continue _fun34608 }
  931926: case 75: // try_start_0
  931927:                             r2 = r4;
  931928:                             _closure1_slot6 = r4;
  931929:                             r20 = _closure1_slot5;
  931930:                             if(!(r19 !== r20)) { _fun34608_ip = 919; continue _fun34608 }
  931931: case 93:
  931932:                             if(!(r5 !== r20)) { _fun34608_ip = 630; continue _fun34608 }
  931933: case 100:
  931934:                             if(!(r4 !== r20)) { _fun34608_ip = 451; continue _fun34608 }
  931935: case 107:
  931936:                             if(!(r7 !== r20)) { _fun34608_ip = 370; continue _fun34608 }
  931937: case 114:
  931938:                             if(!(r9 !== r20)) { _fun34608_ip = 321; continue _fun34608 }
  931939: case 121:
  931940:                             if(!(r11 !== r20)) { _fun34608_ip = 164; continue _fun34608 }
  931941: case 125:
  931942:                             if(!(r3 !== r5)) { _fun34608_ip = 155; continue _fun34608 }
  931943: case 129:
  931944:                             if(!(r3 === r4)) { _fun34608_ip = 494; continue _fun34608 }
  931945: case 136:
  931946:                             r2 = r7;
  931947:                             _closure1_slot6 = r7;
  931948: case 143: // try_end0
  931949:                             r20 = {'value': null, 'done': true};
  931950:                             r20[0] = r0;
  931951:                             return r20;
  931952: case 155: // try_start_1
  931953:                             r2 = r7;
  931954:                             _closure1_slot6 = r7;
  931955:                             throw r0;
  931956: case 164:
  931957:                             if(!(r3 !== r5)) { _fun34608_ip = 312; continue _fun34608 }
  931958: case 171:
  931959:                             if(!(r3 !== r4)) { _fun34608_ip = 293; continue _fun34608 }
  931960: case 175:
  931961:                             r20 = _closure1_slot1;
  931962:                             r21 = _env_r20_slot2;
  931963:                             if(!r21) { _fun34608_ip = 494; continue _fun34608 }
  931964: case 189:
  931965:                             r21 = _closure1_slot2;
  931966:                             r22 = _env_r21_slot21;
  931967:                             if(r22) { _fun34608_ip = 494; continue _fun34608 }
  931968: case 203:
  931969:                             r23 = _env_r21_slot24;
  931970:                             r22 = _env_r20_slot2;
  931971:                             r22 = r23.bind(r19)(r22);
  931972:                             r22 = r22.uri;
  931973:                             _env_r20_slot3 = r22;
  931974:                             r21 = _env_r21_slot7;
  931975:                             r21 = r21.default;
  931976:                             r22 = r21.fs;
  931977:                             r21 = r22.unlink;
  931978:                             r20 = _env_r20_slot3;
  931979:                             r22 = r21.bind(r22)(r20);
  931980:                             r21 = r22.catch;
  931981:                             r20 = function() {
  931982:                                 r0 = undefined;
  931983:                                 return r0;
  931984:                             };
  931985:                             r21 = r21.bind(r22)(r20);
  931986:                             _closure1_slot5 = r8;
  931987:                             r2 = r5;
  931988:                             _closure1_slot6 = r5;
  931989: case 281: // try_end1
  931990:                             r20 = {'value': null, 'done': false};
  931991:                             r20[0] = r21;
  931992:                             return r20;
  931993: case 293: // try_start_2
  931994:                             r2 = r7;
  931995:                             _closure1_slot6 = r7;
  931996: case 300: // try_end2
  931997:                             r20 = {'value': null, 'done': true};
  931998:                             r20[0] = r0;
  931999:                             return r20;
  932000: case 312: // try_start_3
  932001:                             r2 = r7;
  932002:                             _closure1_slot6 = r7;
  932003:                             throw r0;
  932004: case 321:
  932005:                             if(!(r3 !== r5)) { _fun34608_ip = 361; continue _fun34608 }
  932006: case 325:
  932007:                             if(!(r3 !== r4)) { _fun34608_ip = 338; continue _fun34608 }
  932008: case 329:
  932009:                             _closure1_slot4 = r19;
  932010:                             _fun34608_ip = 541; continue _fun34608;
  932011: case 338:
  932012:                             _closure1_slot4 = r19;
  932013:                             r2 = r7;
  932014:                             _closure1_slot6 = r7;
  932015: case 349: // try_end3
  932016:                             r20 = {'value': null, 'done': true};
  932017:                             r20[0] = r0;
  932018:                             return r20;
  932019: case 361: // try_start_4
  932020:                             r2 = r7;
  932021:                             _closure1_slot6 = r7;
  932022:                             throw r0;
  932023: case 370:
  932024:                             if(!(r3 !== r5)) { _fun34608_ip = 442; continue _fun34608 }
  932025: case 374:
  932026:                             if(!(r3 !== r4)) { _fun34608_ip = 419; continue _fun34608 }
  932027: case 378:
  932028:                             r20 = _closure1_slot2;
  932029:                             r21 = _env_r20_slot14;
  932030:                             r20 = r21.startAsync;
  932031:                             r21 = r20.bind(r21)();
  932032:                             _closure1_slot5 = r9;
  932033:                             r2 = r5;
  932034:                             _closure1_slot6 = r5;
  932035: case 407: // try_end4
  932036:                             r20 = {'value': null, 'done': false};
  932037:                             r20[0] = r21;
  932038:                             return r20;
  932039: case 419: // try_start_5
  932040:                             _closure1_slot4 = r19;
  932041:                             r2 = r7;
  932042:                             _closure1_slot6 = r7;
  932043: case 430: // try_end5
  932044:                             r20 = {'value': null, 'done': true};
  932045:                             r20[0] = r0;
  932046:                             return r20;
  932047: case 442: // try_start_6
  932048:                             r2 = r7;
  932049:                             _closure1_slot6 = r7;
  932050:                             throw r0;
  932051: case 451:
  932052:                             r20 = _closure1_slot1;
  932053:                             r21 = _closure1_slot2;
  932054:                             r22 = _closure1_slot3;
  932055:                             r6 = r22;
  932056:                             _closure1_slot4 = r19;
  932057:                             _env_r20_slot4 = r22;
  932058:                             r22 = _env_r21_slot14;
  932059:                             _env_r20_slot1 = r22;
  932060:                             _env_r21_slot14 = r16;
  932061:                             r20 = _env_r20_slot1;
  932062:                             if(!(r20 == r16)) { _fun34608_ip = 556; continue _fun34608 }
  932063: case 494:
  932064:                             r20 = _closure1_slot1;
  932065:                             r21 = _closure1_slot2;
  932066:                             r23 = _env_r21_slot2;
  932067:                             r22 = r23.captureException;
  932068:                             r21 = _env_r20_slot4;
  932069:                             r21 = r22.bind(r23)(r21);
  932070:                             r22 = r10.console;
  932071:                             r21 = r22.log;
  932072:                             r20 = _env_r20_slot4;
  932073:                             r20 = r21.bind(r22)(r20);
  932074: case 541:
  932075:                             r2 = r7;
  932076:                             _closure1_slot6 = r7;
  932077: case 548: // try_end6
  932078:                             r20 = {'value': undefined, 'done': true};
  932079:                             return r20;
  932080: case 556: // try_start_7
  932081:                             r20 = _closure1_slot1;
  932082:                             r22 = _env_r20_slot1;
  932083:                             r21 = r22.getURI;
  932084:                             r21 = r21.bind(r22)();
  932085:                             _env_r20_slot2 = r21;
  932086:                             r21 = _env_r20_slot1;
  932087:                             r20 = r21.stopAndUnloadAsync;
  932088:                             r22 = r20.bind(r21)();
  932089:                             r21 = r22.catch;
  932090:                             r20 = function() {
  932091:                                 r0 = undefined;
  932092:                                 return r0;
  932093:                             };
  932094:                             r21 = r21.bind(r22)(r20);
  932095:                             _closure1_slot5 = r11;
  932096:                             r2 = r5;
  932097:                             _closure1_slot6 = r5;
  932098: case 618: // try_end7
  932099:                             r20 = {'value': null, 'done': false};
  932100:                             r20[0] = r21;
  932101:                             return r20;
  932102: case 630: // try_start_8
  932103:                             if(!(r3 !== r5)) { _fun34608_ip = 910; continue _fun34608 }
  932104: case 637:
  932105:                             if(!(r3 !== r4)) { _fun34608_ip = 891; continue _fun34608 }
  932106: case 644:
  932107:                             r21 = _closure1_slot1;
  932108:                             r20 = _closure1_slot2;
  932109:                             _env_r20_slot28 = r16;
  932110:                             r22 = _env_r20_slot0;
  932111:                             r22 = r22.Audio;
  932112:                             r22 = r22.Recording;
  932113:                             r23 = Object.create(r22.prototype);
  932114:                             r27 = r23;
  932115:                             r22 = new r28[r22](r27);
  932116:                             r22 = r22 instanceof Object ? r22 : r23;
  932117:                             _env_r20_slot14 = r22;
  932118:                             r21 = _env_r21_slot0;
  932119:                             r21 = r21.quality;
  932120:                             r21 = r21 !== r15;
  932121:                             _env_r20_slot20 = r21;
  932122:                             _env_r20_slot21 = r14;
  932123:                             r20 = _closure1_slot1;
  932124:                             r21 = _closure1_slot2;
  932125:                             _closure1_slot4 = r5;
  932126:                             r23 = _env_r21_slot14;
  932127:                             r22 = r23.setProgressUpdateInterval;
  932128:                             r22 = r22.bind(r23)(r13);
  932129:                             r24 = _env_r21_slot14;
  932130:                             r23 = r24.setOnRecordingStatusUpdate;
  932131:                             r22 = _env_r21_slot29;
  932132:                             r22 = r23.bind(r24)(r22);
  932133:                             r22 = _env_r21_slot14;
  932134:                             r21 = r22.prepareToRecordAsync;
  932135:                             r20 = _env_r20_slot0;
  932136:                             r20 = r20.quality;
  932137:                             if(!(r20 !== r12)) { _fun34608_ip = 811; continue _fun34608 }
  932138: case 783:
  932139:                             r20 = _closure1_slot2;
  932140:                             r20 = _env_r20_slot0;
  932141:                             r20 = r20.Audio;
  932142:                             r20 = r20.RecordingOptionsPresets;
  932143:                             r24 = r20.LOW_QUALITY;
  932144:                             _fun34608_ip = 837; continue _fun34608;
  932145: case 811:
  932146:                             r20 = _closure1_slot2;
  932147:                             r20 = _env_r20_slot0;
  932148:                             r20 = r20.Audio;
  932149:                             r20 = r20.RecordingOptionsPresets;
  932150:                             r24 = r20.HIGH_QUALITY;
  932151: case 837:
  932152:                             r20 = {};
  932153:                             r23 = _closure1_slot2;
  932154:                             r26 = r20;
  932155:                             r25 = r24;
  932156:                             r24 = copyDataProperties(r27, r26);
  932157:                             r23 = _env_r23_slot21;
  932158:                             r20['discardAudio'] = r23;
  932159:                             r21 = r21.bind(r22)(r20);
  932160:                             _closure1_slot5 = r7;
  932161:                             r2 = r5;
  932162:                             _closure1_slot6 = r5;
  932163: case 879: // try_end8
  932164:                             r20 = {'value': null, 'done': false};
  932165:                             r20[0] = r21;
  932166:                             return r20;
  932167: case 891: // try_start_9
  932168:                             r2 = r7;
  932169:                             _closure1_slot6 = r7;
  932170: case 898: // try_end9
  932171:                             r20 = {'value': null, 'done': true};
  932172:                             r20[0] = r0;
  932173:                             return r20;
  932174: case 910: // try_start_10
  932175:                             r2 = r7;
  932176:                             _closure1_slot6 = r7;
  932177:                             throw r0;
  932178: case 919:
  932179:                             if(!(r3 !== r5)) { _fun34608_ip = 1030; continue _fun34608 }
  932180: case 923:
  932181:                             if(!(r3 !== r4)) { _fun34608_ip = 1011; continue _fun34608 }
  932182: case 927:
  932183:                             var _closure1_slot2 = r18;
  932184:                             var _closure1_slot1 = r20;
  932185:                             r21 = _closure1_slot0;
  932186:                             var _closure2_slot0 = r21;
  932187:                             var _closure2_slot1 = r17;
  932188:                             var _closure2_slot2 = r17;
  932189:                             var _closure2_slot3 = r17;
  932190:                             r20 = _closure0_slot0;
  932191:                             r22 = r20.Audio;
  932192:                             r21 = r22.setAudioModeAsync;
  932193:                             r20 = {'allowsRecordingIOS': true, 'staysActiveInBackground': true, 'playsInSilentModeIOS': true};
  932194:                             r21 = r21.bind(r22)(r20);
  932195:                             _closure1_slot5 = r5;
  932196:                             r2 = r5;
  932197:                             _closure1_slot6 = r5;
  932198: case 999: // try_end10
  932199:                             r20 = {'value': null, 'done': false};
  932200:                             r20[0] = r21;
  932201:                             return r20;
  932202: case 1011: // try_start_11
  932203:                             r2 = r7;
  932204:                             _closure1_slot6 = r7;
  932205: case 1018: // try_end11
  932206:                             r20 = {'value': null, 'done': true};
  932207:                             r20[0] = r0;
  932208:                             return r20;
  932209: case 1030: // try_start_12
  932210:                             r2 = r7;
  932211:                             _closure1_slot6 = r7;
  932212:                             throw r0;
  932213: case 1039: // try_end12 // catch_target0 // catch_target1 // catch_target2 // catch_target3 // catch_target4 // catch_target5 // catch_target6 // catch_target7 // catch_target8 // catch_target9 // catch_target10 // catch_target11 // catch_target12
  932214:                             CatchBlockStart(arg_register=20);
  932215:                             r6 = r20;
  932216:                             var _closure1_slot3 = r20;
  932217:                             r20 = _closure1_slot4;
  932218:                             if(!(r19 !== r20)) { _fun34608_ip = 1065; continue _fun34608 }
  932219: case 1056:
  932220:                             _closure1_slot5 = r4;
  932221:                             _fun34608_ip = 75; continue _fun34608;
  932222: case 1065:
  932223:                             r2 = r7;
  932224:                             _closure1_slot6 = r7;
  932225:                             throw r6;
  932226: case 1074:
  932227:                             if(!(r3 !== r5)) { _fun34608_ip = 1102; continue _fun34608 }
  932228: case 1078:
  932229:                             if(!(r3 !== r4)) { _fun34608_ip = 1090; continue _fun34608 }
  932230: case 1082:
  932231:                             r3 = {'value': undefined, 'done': true};
  932232:                             return r3;
  932233: case 1090:
  932234:                             r3 = {'value': null, 'done': true};
  932235:                             r3[0] = r0;
  932236:                             return r3;
  932237: case 1102:
  932238:                             throw r0;
  932239: case 1104:
  932240:                             r0 = 3;
  932241:                             r2 = r0;
  932242:                             _closure1_slot6 = r0;
  932243:                             r26 = 'Generator functions may not be called on executing generators';
  932244:                             r0 = throwTypeError(r27);
  932245:                         }
  932246:                     };
  932247:                     return r1;
  932248:                 };
  932249:                 r1 = this;
  932250:                 r2 = r3.bind(r0)(r2, r1, r4);
  932251:                 return r2;
  932252:             };
  932253:             var _closure0_slot35 = r4;
  932254:             r4 = async function() { // Original name: stopAudio, environment: r5
  932255:                 r0 = undefined;
  932256:                 r2 = undefined;
  932257:                 r2 = arguments;
  932258:                 r4 = r2;
  932259:                 r3 = makeAsyncIterator;
  932260:                 r2 = function* () { // Original name: ?anon_0_stopAudio, environment: r2
  932261:                     r2 = arguments[0];
  932262:                     var _closure1_slot0 = r2;
  932263:                     r0 = 0;
  932264:                     var _closure1_slot5 = r0;
  932265:                     var _closure1_slot6 = r0;
  932266:                     var _closure1_slot4 = r0;
  932267:                     r1 = function* () { // Original name: ?anon_0_stopAudio, environment: r1
  932268:                         _fun34609: for(var _fun34609_ip = 0; ; ) switch(_fun34609_ip) {
  932269: case 0:
  932270:                             r0 = _closure1_slot6;
  932271:                             r2 = r0;
  932272:                             r4 = 2;
  932273:                             if(!(r0 !== r4)) { _fun34609_ip = 851; continue _fun34609 }
  932274: case 20:
  932275:                             r0 = arguments[1];
  932276:                             r3 = arguments[0];
  932277:                             r17 = r2;
  932278:                             r7 = 3;
  932279:                             r5 = 1;
  932280:                             r16 = 0;
  932281:                             r15 = undefined;
  932282:                             r12 = 4;
  932283:                             r11 = null;
  932284:                             r10 = global;
  932285:                             r9 = 5;
  932286:                             r8 = 6;
  932287:                             if(!(r17 !== r7)) { _fun34609_ip = 821; continue _fun34609 }
  932288: case 62: // try_start_0
  932289:                             r2 = r4;
  932290:                             _closure1_slot6 = r4;
  932291:                             r17 = _closure1_slot5;
  932292:                             if(!(r16 !== r17)) { _fun34609_ip = 666; continue _fun34609 }
  932293: case 80:
  932294:                             if(!(r5 !== r17)) { _fun34609_ip = 521; continue _fun34609 }
  932295: case 87:
  932296:                             if(!(r4 !== r17)) { _fun34609_ip = 500; continue _fun34609 }
  932297: case 94:
  932298:                             if(!(r7 !== r17)) { _fun34609_ip = 411; continue _fun34609 }
  932299: case 101:
  932300:                             if(!(r12 !== r17)) { _fun34609_ip = 211; continue _fun34609 }
  932301: case 105:
  932302:                             if(!(r9 !== r17)) { _fun34609_ip = 160; continue _fun34609 }
  932303: case 109:
  932304:                             if(!(r3 !== r5)) { _fun34609_ip = 151; continue _fun34609 }
  932305: case 113:
  932306:                             if(!(r3 === r4)) { _fun34609_ip = 300; continue _fun34609 }
  932307: case 120:
  932308:                             _closure1_slot4 = r16;
  932309:                             r17 = _closure1_slot2;
  932310:                             _env_r17_slot14 = r11;
  932311:                             r2 = r7;
  932312:                             _closure1_slot6 = r7;
  932313: case 139: // try_end0
  932314:                             r17 = {'value': null, 'done': true};
  932315:                             r17[0] = r0;
  932316:                             return r17;
  932317: case 151: // try_start_1
  932318:                             r2 = r7;
  932319:                             _closure1_slot6 = r7;
  932320:                             throw r0;
  932321: case 160:
  932322:                             if(!(r3 !== r5)) { _fun34609_ip = 202; continue _fun34609 }
  932323: case 164:
  932324:                             if(!(r3 === r4)) { _fun34609_ip = 300; continue _fun34609 }
  932325: case 171:
  932326:                             _closure1_slot4 = r16;
  932327:                             r17 = _closure1_slot2;
  932328:                             _env_r17_slot14 = r11;
  932329:                             r2 = r7;
  932330:                             _closure1_slot6 = r7;
  932331: case 190: // try_end1
  932332:                             r17 = {'value': null, 'done': true};
  932333:                             r17[0] = r0;
  932334:                             return r17;
  932335: case 202: // try_start_2
  932336:                             r2 = r7;
  932337:                             _closure1_slot6 = r7;
  932338:                             throw r0;
  932339: case 211:
  932340:                             if(!(r3 !== r5)) { _fun34609_ip = 402; continue _fun34609 }
  932341: case 218:
  932342:                             if(!(r3 !== r4)) { _fun34609_ip = 371; continue _fun34609 }
  932343: case 225:
  932344:                             r18 = _closure1_slot2;
  932345:                             r17 = _env_r18_slot20;
  932346:                             if(r17) { _fun34609_ip = 309; continue _fun34609 }
  932347: case 236:
  932348:                             r17 = _env_r18_slot21;
  932349:                             if(r17) { _fun34609_ip = 300; continue _fun34609 }
  932350: case 243:
  932351:                             r17 = _closure1_slot1;
  932352:                             r19 = _env_r18_slot7;
  932353:                             r19 = r19.default;
  932354:                             r20 = r19.fs;
  932355:                             r19 = r20.unlink;
  932356:                             r17 = _env_r17_slot1;
  932357:                             r19 = r19.bind(r20)(r17);
  932358:                             _closure1_slot5 = r8;
  932359:                             r2 = r5;
  932360:                             _closure1_slot6 = r5;
  932361: case 288: // try_end2
  932362:                             r17 = {'value': null, 'done': false};
  932363:                             r17[0] = r19;
  932364:                             return r17;
  932365: case 300: // try_start_3
  932366:                             _closure1_slot4 = r5;
  932367:                             _fun34609_ip = 473; continue _fun34609;
  932368: case 309:
  932369:                             r17 = _closure1_slot1;
  932370:                             r18 = _env_r18_slot7;
  932371:                             r18 = r18.default;
  932372:                             r20 = r18.fs;
  932373:                             r19 = r20.mv;
  932374:                             r18 = _env_r17_slot1;
  932375:                             r17 = _env_r17_slot2;
  932376:                             r18 = r19.bind(r20)(r18, r17);
  932377:                             _closure1_slot5 = r9;
  932378:                             r2 = r5;
  932379:                             _closure1_slot6 = r5;
  932380: case 359: // try_end3
  932381:                             r17 = {'value': null, 'done': false};
  932382:                             r17[0] = r18;
  932383:                             return r17;
  932384: case 371: // try_start_4
  932385:                             _closure1_slot4 = r16;
  932386:                             r17 = _closure1_slot2;
  932387:                             _env_r17_slot14 = r11;
  932388:                             r2 = r7;
  932389:                             _closure1_slot6 = r7;
  932390: case 390: // try_end4
  932391:                             r17 = {'value': null, 'done': true};
  932392:                             r17[0] = r0;
  932393:                             return r17;
  932394: case 402: // try_start_5
  932395:                             r2 = r7;
  932396:                             _closure1_slot6 = r7;
  932397:                             throw r0;
  932398: case 411:
  932399:                             r17 = _closure1_slot1;
  932400:                             r18 = _closure1_slot2;
  932401:                             r19 = _closure1_slot3;
  932402:                             r6 = r19;
  932403:                             _closure1_slot4 = r5;
  932404:                             _env_r17_slot3 = r19;
  932405:                             r20 = _env_r18_slot2;
  932406:                             r19 = r20.captureException;
  932407:                             r18 = _env_r17_slot3;
  932408:                             r18 = r19.bind(r20)(r18);
  932409:                             r19 = r10.console;
  932410:                             r18 = r19.log;
  932411:                             r17 = _env_r17_slot3;
  932412:                             r17 = r18.bind(r19)(r17);
  932413: case 473:
  932414:                             _closure1_slot4 = r16;
  932415:                             r17 = _closure1_slot2;
  932416:                             _env_r17_slot14 = r11;
  932417:                             r2 = r7;
  932418:                             _closure1_slot6 = r7;
  932419: case 492: // try_end5
  932420:                             r17 = {'value': undefined, 'done': true};
  932421:                             return r17;
  932422: case 500: // try_start_6
  932423:                             r18 = _closure1_slot2;
  932424:                             r17 = _closure1_slot3;
  932425:                             r6 = r17;
  932426:                             _closure1_slot4 = r16;
  932427:                             _env_r18_slot14 = r11;
  932428:                             throw r17;
  932429: case 521:
  932430:                             if(!(r3 !== r5)) { _fun34609_ip = 657; continue _fun34609 }
  932431: case 528:
  932432:                             if(!(r3 !== r4)) { _fun34609_ip = 638; continue _fun34609 }
  932433: case 532:
  932434:                             r20 = _closure1_slot1;
  932435:                             r17 = _closure1_slot2;
  932436:                             _closure1_slot4 = r4;
  932437:                             r19 = _env_r17_slot24;
  932438:                             r21 = _env_r17_slot14;
  932439:                             r18 = r21.getURI;
  932440:                             r18 = r18.bind(r21)();
  932441:                             r18 = r19.bind(r16)(r18);
  932442:                             r19 = r18.uri;
  932443:                             _env_r20_slot1 = r19;
  932444:                             r18 = r18.audioPath;
  932445:                             _env_r20_slot2 = r18;
  932446:                             r19 = _env_r17_slot14;
  932447:                             r18 = r19.stopAndUnloadAsync;
  932448:                             r17 = {'keepSessionActive': null};
  932449:                             r20 = _env_r20_slot0;
  932450:                             r17[0] = r20;
  932451:                             r18 = r18.bind(r19)(r17);
  932452:                             _closure1_slot5 = r12;
  932453:                             r2 = r5;
  932454:                             _closure1_slot6 = r5;
  932455: case 626: // try_end6
  932456:                             r17 = {'value': null, 'done': false};
  932457:                             r17[0] = r18;
  932458:                             return r17;
  932459: case 638: // try_start_7
  932460:                             r2 = r7;
  932461:                             _closure1_slot6 = r7;
  932462: case 645: // try_end7
  932463:                             r17 = {'value': null, 'done': true};
  932464:                             r17[0] = r0;
  932465:                             return r17;
  932466: case 657: // try_start_8
  932467:                             r2 = r7;
  932468:                             _closure1_slot6 = r7;
  932469:                             throw r0;
  932470: case 666:
  932471:                             if(!(r3 !== r5)) { _fun34609_ip = 764; continue _fun34609 }
  932472: case 670:
  932473:                             if(!(r3 !== r4)) { _fun34609_ip = 745; continue _fun34609 }
  932474: case 674:
  932475:                             var _closure1_slot2 = r13;
  932476:                             var _closure1_slot1 = r17;
  932477:                             var _closure2_slot0 = r15;
  932478:                             r18 = _closure1_slot0;
  932479:                             if(!(r18 === r15)) { _fun34609_ip = 702; continue _fun34609 }
  932480: case 700:
  932481:                             r18 = {};
  932482: case 702:
  932483:                             r18 = r18.keepSessionActive;
  932484:                             if(!(r18 === r15)) { _fun34609_ip = 714; continue _fun34609 }
  932485: case 712:
  932486:                             r18 = false;
  932487: case 714:
  932488:                             _closure2_slot0 = r18;
  932489:                             var _closure2_slot1 = r15;
  932490:                             var _closure2_slot2 = r15;
  932491:                             _closure1_slot5 = r5;
  932492:                             r2 = r5;
  932493:                             _closure1_slot6 = r5;
  932494: case 737: // try_end8
  932495:                             r17 = {'value': undefined, 'done': false};
  932496:                             return r17;
  932497: case 745: // try_start_9
  932498:                             r2 = r7;
  932499:                             _closure1_slot6 = r7;
  932500: case 752: // try_end9
  932501:                             r17 = {'value': null, 'done': true};
  932502:                             r17[0] = r0;
  932503:                             return r17;
  932504: case 764: // try_start_10
  932505:                             r2 = r7;
  932506:                             _closure1_slot6 = r7;
  932507:                             throw r0;
  932508: case 773: // try_end10 // catch_target0 // catch_target1 // catch_target2 // catch_target3 // catch_target4 // catch_target5 // catch_target6 // catch_target7 // catch_target8 // catch_target9 // catch_target10
  932509:                             CatchBlockStart(arg_register=17);
  932510:                             r6 = r17;
  932511:                             var _closure1_slot3 = r17;
  932512:                             r17 = _closure1_slot4;
  932513:                             if(!(r16 !== r17)) { _fun34609_ip = 812; continue _fun34609 }
  932514: case 790:
  932515:                             if(!(r5 !== r17)) { _fun34609_ip = 803; continue _fun34609 }
  932516: case 794:
  932517:                             _closure1_slot5 = r7;
  932518:                             _fun34609_ip = 62; continue _fun34609;
  932519: case 803:
  932520:                             _closure1_slot5 = r4;
  932521:                             _fun34609_ip = 62; continue _fun34609;
  932522: case 812:
  932523:                             r2 = r7;
  932524:                             _closure1_slot6 = r7;
  932525:                             throw r6;
  932526: case 821:
  932527:                             if(!(r3 !== r5)) { _fun34609_ip = 849; continue _fun34609 }
  932528: case 825:
  932529:                             if(!(r3 !== r4)) { _fun34609_ip = 837; continue _fun34609 }
  932530: case 829:
  932531:                             r3 = {'value': undefined, 'done': true};
  932532:                             return r3;
  932533: case 837:
  932534:                             r3 = {'value': null, 'done': true};
  932535:                             r3[0] = r0;
  932536:                             return r3;
  932537: case 849:
  932538:                             throw r0;
  932539: case 851:
  932540:                             r0 = 3;
  932541:                             r2 = r0;
  932542:                             _closure1_slot6 = r0;
  932543:                             r23 = 'Generator functions may not be called on executing generators';
  932544:                             r0 = throwTypeError(r24);
  932545:                         }
  932546:                     };
  932547:                     r2 = r1.next;
  932548:                     r2 = r2.bind(r1)();
  932549:                     return r1;
  932550:                 };
  932551:                 r1 = this;
  932552:                 r2 = r3.bind(r0)(r2, r1, r4);
  932553:                 return r2;
  932554:             };
  932555:             var _closure0_slot36 = r4;
  932556:             r4 = function(a0, a1, a2) { // Original name: writeMetadata, environment: r5
  932557:                 r17 = a0;
  932558:                 r9 = a1;
  932559:                 r16 = a2;
  932560:                 r1 = {'deviceId': null, 'enabledSensors': null, 'standardisation': null};
  932561:                 r1[0] = r17;
  932562:                 r1[1] = r9;
  932563:                 r1[2] = r16;
  932564:                 _closure0_slot37 = r1;
  932565:                 r2 = _closure0_slot15;
  932566:                 r1 = r2.getTime;
  932567:                 r15 = r1.bind(r2)();
  932568:                 r1 = _closure0_slot7;
  932569:                 r1 = r1.default;
  932570:                 r4 = r1.fs;
  932571:                 r3 = r4.writeFile;
  932572:                 r38 = _closure0_slot18;
  932573:                 r36 = _closure0_slot16;
  932574:                 r1 = global;
  932575:                 r2 = r1.HermesInternal;
  932576:                 r8 = r2.concat;
  932577:                 r35 = '/Metadata.csv';
  932578:                 r37 = '/';
  932579:                 r39 = '';
  932580:                 r2 = r40[r8](r39, r38, r37, r36, r35);
  932581:                 r6 = _closure0_slot5;
  932582:                 r10 = r6.modelName;
  932583:                 r8 = r10.replace;
  932584:                 r7 = '-';
  932585:                 r6 = /,/g;
  932586:                 r14 = r8.bind(r10)(r6, r7);
  932587:                 r34 = _closure0_slot16;
  932588:                 r7 = r1.Intl;
  932589:                 r6 = r7.DateTimeFormat;
  932590:                 r7 = r6.bind(r7)();
  932591:                 r6 = r7.resolvedOptions;
  932592:                 r6 = r6.bind(r7)();
  932593:                 r32 = r6.timeZone;
  932594:                 r6 = _closure0_slot4;
  932595:                 r28 = r6.nativeApplicationVersion;
  932596:                 r7 = r9.map;
  932597:                 r0 = undefined;
  932598:                 r6 = function(a0) {
  932599:                     r0 = a0;
  932600:                     r0 = r0.name;
  932601:                     return r0;
  932602:                 };
  932603:                 r7 = r7.bind(r9)(r6);
  932604:                 r6 = r7.join;
  932605:                 r8 = '|';
  932606:                 r24 = r6.bind(r7)(r8);
  932607:                 r7 = r9.map;
  932608:                 r6 = function(a0) {
  932609:                     r0 = a0;
  932610:                     r0 = r0.sampleFrequencyMs;
  932611:                     return r0;
  932612:                 };
  932613:                 r7 = r7.bind(r9)(r6);
  932614:                 r6 = r7.join;
  932615:                 r22 = r6.bind(r7)(r8);
  932616:                 r5 = _closure0_slot6;
  932617:                 r5 = r5.Platform;
  932618:                 r18 = r5.Version;
  932619:                 r1 = r1.HermesInternal;
  932620:                 r7 = r1.concat;
  932621:                 r6 = ',';
  932622:                 r30 = 'android';
  932623:                 r39 = 'version,device name,recording epoch time,recording time,recording timezone,platform,appVersion,device id,sensors,sampleRateMs,standardisation,platform version\n3,';
  932624:                 r38 = r14;
  932625:                 r37 = r6;
  932626:                 r36 = r15;
  932627:                 r35 = r6;
  932628:                 r33 = r6;
  932629:                 r31 = r6;
  932630:                 r29 = r6;
  932631:                 r27 = r6;
  932632:                 r26 = r17;
  932633:                 r25 = r6;
  932634:                 r23 = r6;
  932635:                 r21 = r6;
  932636:                 r20 = r16;
  932637:                 r19 = r6;
  932638:                 r1 = r40[r7](r39, r38, r37, r36, r35, r34, r33, r32, r31, r30, r29, r28, r27, r26, r25, r24, r23, r22, r21, r20, r19, r18);
  932639:                 r1 = r3.bind(r4)(r2, r1);
  932640:                 return r0;
  932641:             };
  932642:             var _closure0_slot38 = r4;
  932643:             r4 = function() { // Original name: rewriteMetadata, environment: r5
  932644:                 r1 = _closure0_slot37;
  932645:                 r17 = r1.deviceId;
  932646:                 r1 = _closure0_slot37;
  932647:                 r9 = r1.enabledSensors;
  932648:                 r1 = _closure0_slot37;
  932649:                 r16 = r1.standardisation;
  932650:                 r1 = {'deviceId': null, 'enabledSensors': null, 'standardisation': null};
  932651:                 r1[0] = r17;
  932652:                 r1[1] = r9;
  932653:                 r1[2] = r16;
  932654:                 _closure0_slot37 = r1;
  932655:                 r2 = _closure0_slot15;
  932656:                 r1 = r2.getTime;
  932657:                 r15 = r1.bind(r2)();
  932658:                 r1 = _closure0_slot7;
  932659:                 r1 = r1.default;
  932660:                 r4 = r1.fs;
  932661:                 r3 = r4.writeFile;
  932662:                 r38 = _closure0_slot18;
  932663:                 r36 = _closure0_slot16;
  932664:                 r1 = global;
  932665:                 r2 = r1.HermesInternal;
  932666:                 r8 = r2.concat;
  932667:                 r35 = '/Metadata.csv';
  932668:                 r37 = '/';
  932669:                 r39 = '';
  932670:                 r2 = r40[r8](r39, r38, r37, r36, r35);
  932671:                 r6 = _closure0_slot5;
  932672:                 r10 = r6.modelName;
  932673:                 r8 = r10.replace;
  932674:                 r7 = '-';
  932675:                 r6 = /,/g;
  932676:                 r14 = r8.bind(r10)(r6, r7);
  932677:                 r34 = _closure0_slot16;
  932678:                 r7 = r1.Intl;
  932679:                 r6 = r7.DateTimeFormat;
  932680:                 r7 = r6.bind(r7)();
  932681:                 r6 = r7.resolvedOptions;
  932682:                 r6 = r6.bind(r7)();
  932683:                 r32 = r6.timeZone;
  932684:                 r6 = _closure0_slot4;
  932685:                 r28 = r6.nativeApplicationVersion;
  932686:                 r7 = r9.map;
  932687:                 r0 = undefined;
  932688:                 r6 = /* fn#27385 already emitted */;
  932689:                 r7 = r7.bind(r9)(r6);
  932690:                 r6 = r7.join;
  932691:                 r8 = '|';
  932692:                 r24 = r6.bind(r7)(r8);
  932693:                 r7 = r9.map;
  932694:                 r6 = /* fn#27386 already emitted */;
  932695:                 r7 = r7.bind(r9)(r6);
  932696:                 r6 = r7.join;
  932697:                 r22 = r6.bind(r7)(r8);
  932698:                 r5 = _closure0_slot6;
  932699:                 r5 = r5.Platform;
  932700:                 r18 = r5.Version;
  932701:                 r1 = r1.HermesInternal;
  932702:                 r7 = r1.concat;
  932703:                 r6 = ',';
  932704:                 r30 = 'android';
  932705:                 r39 = 'version,device name,recording epoch time,recording time,recording timezone,platform,appVersion,device id,sensors,sampleRateMs,standardisation,platform version\n3,';
  932706:                 r38 = r14;
  932707:                 r37 = r6;
  932708:                 r36 = r15;
  932709:                 r35 = r6;
  932710:                 r33 = r6;
  932711:                 r31 = r6;
  932712:                 r29 = r6;
  932713:                 r27 = r6;
  932714:                 r26 = r17;
  932715:                 r25 = r6;
  932716:                 r23 = r6;
  932717:                 r21 = r6;
  932718:                 r20 = r16;
  932719:                 r19 = r6;
  932720:                 r1 = r40[r7](r39, r38, r37, r36, r35, r34, r33, r32, r31, r30, r29, r28, r27, r26, r25, r24, r23, r22, r21, r20, r19, r18);
  932721:                 r1 = r3.bind(r4)(r2, r1);
  932722:                 return r0;
  932723:             };
  932724:             var _closure0_slot39 = r4;
  932725:             r10 = function(a0, a1, a2) { // Original name: subscribe, environment: r5
  932726:                 _fun16127: for(var _fun16127_ip = 0; ; ) switch(_fun16127_ip) {
  932727: case 0:
  932728:                     r1 = _closure0_slot33;
  932729:                     r0 = undefined;
  932730:                     if(!(r1 !== r0)) { _fun16127_ip = 57; continue _fun16127 }
  932731: case 13:
  932732:                     r1 = global;
  932733:                     r4 = r1.console;
  932734:                     r3 = r4.warn;
  932735:                     r1 = 'already have active sub, closing it';
  932736:                     r1 = r3.bind(r4)(r1);
  932737:                     r3 = _closure0_slot33;
  932738:                     if(!(r3 !== r0)) { _fun16127_ip = 57; continue _fun16127 }
  932739: case 43:
  932740:                     r1 = r3.remove;
  932741:                     r1 = r1.bind(r3)();
  932742:                     _closure0_slot33 = r0;
  932743: case 57:
  932744:                     r3 = a0;
  932745:                     r5 = a1;
  932746:                     r6 = a2;
  932747:                     r4 = r5.map;
  932748:                     r1 = function(a0) {
  932749:                         r1 = a0;
  932750:                         r0 = {};
  932751:                         r4 = r0;
  932752:                         r3 = r1;
  932753:                         r2 = copyDataProperties(r5, r4);
  932754:                         r2 = r1.name;
  932755:                         r1 = r2.toLowerCase;
  932756:                         r1 = r1.bind(r2)();
  932757:                         r0['name'] = r1;
  932758:                         return r0;
  932759:                     };
  932760:                     r5 = r4.bind(r5)(r1);
  932761:                     r1 = _closure0_slot1;
  932762:                     if(r3) { _fun16127_ip = 106; continue _fun16127 }
  932763: case 88:
  932764:                     r3 = r1.startRecording;
  932765:                     r3 = r3.bind(r0)(r5, r6);
  932766:                     _closure0_slot33 = r3;
  932767:                     _fun16127_ip = 136; continue _fun16127;
  932768: case 106:
  932769:                     r4 = r1.startRecordingBackground;
  932770:                     r9 = 'Tap to open';
  932771:                     r10 = 'Recording sensor data';
  932772:                     r11 = undefined;
  932773:                     r8 = r5;
  932774:                     r7 = r6;
  932775:                     r1 = r12[r4](r11, r10, r9, r8, r7);
  932776:                     _closure0_slot33 = r1;
  932777: case 136:
  932778:                     return r0;
  932779:                 }
  932780:             };
  932781:             var _closure0_slot40 = r10;
  932782:             r6 = function() { // Original name: unsubscribe, environment: r5
  932783:                 _fun16128: for(var _fun16128_ip = 0; ; ) switch(_fun16128_ip) {
  932784: case 0:
  932785:                     r3 = _closure0_slot33;
  932786:                     r0 = undefined;
  932787:                     if(!(r3 !== r0)) { _fun16128_ip = 29; continue _fun16128 }
  932788: case 13:
  932789:                     r2 = r3.remove;
  932790:                     r2 = r2.bind(r3)();
  932791:                     _closure0_slot33 = r0;
  932792:                     return r0;
  932793: case 29:
  932794:                     return r0;
  932795:                 }
  932796:             };
  932797:             var _closure0_slot41 = r6;
  932798:             r1 = undefined;
  932799:             r4 = function(a0) { // Original name: pad2
  932800:                 _fun16129: for(var _fun16129_ip = 0; ; ) switch(_fun16129_ip) {
  932801: case 0:
  932802:                     r2 = a0;
  932803:                     r1 = r2.toString;
  932804:                     r3 = r1.bind(r2)();
  932805:                     r1 = r3.length;
  932806:                     r0 = 2;
  932807:                     if(!(!(r1 < r0))) { _fun16129_ip = 26; continue _fun16129 }
  932808: case 24:
  932809:                     return r3;
  932810: case 26:
  932811:                     r1 = global;
  932812:                     r1 = r1.HermesInternal;
  932813:                     r2 = r1.concat;
  932814:                     r1 = '0';
  932815:                     r1 = r2.bind(r1)(r3);
  932816:                     return r1;
  932817:                 }
  932818:             };
  932819:             var _closure0_slot42 = r4;
  932820:             r4 = global;
  932821:             r15 = r4.Object;
  932822:             r14 = r15.defineProperty;
  932823:             r13 = '__esModule';
  932824:             r12 = {'value': true};
  932825:             r12 = r14.bind(r15)(r9, r13, r12);
  932826:             r12 = async function(a0, a1) { // Original name: requestSensorPermission, environment: r5
  932827:                 r0 = undefined;
  932828:                 r1 = undefined;
  932829:                 r1 = arguments;
  932830:                 r4 = r1;
  932831:                 r3 = makeAsyncIterator;
  932832:                 r2 = function* (a0, a1) { // Original name: ?anon_0_requestSensorPermission, environment: r1
  932833:                     r2 = a0;
  932834:                     var _closure1_slot0 = r2;
  932835:                     r2 = a1;
  932836:                     var _closure1_slot1 = r2;
  932837:                     r0 = 0;
  932838:                     var _closure1_slot4 = r0;
  932839:                     var _closure1_slot5 = r0;
  932840:                     r1 = function* (a0, a1) { // Original name: ?anon_0_requestSensorPermission, environment: r1
  932841:                         _fun34593: for(var _fun34593_ip = 0; ; ) switch(_fun34593_ip) {
  932842: case 0:
  932843:                             r0 = _closure1_slot5;
  932844:                             r2 = r0;
  932845:                             r4 = 2;
  932846:                             if(!(r0 !== r4)) { _fun34593_ip = 536; continue _fun34593 }
  932847: case 20:
  932848:                             r0 = a1;
  932849:                             r3 = a0;
  932850:                             r5 = r2;
  932851:                             r6 = 3;
  932852:                             if(!(r5 !== r6)) { _fun34593_ip = 503; continue _fun34593 }
  932853: case 39: // try_start_0
  932854:                             r2 = r4;
  932855:                             _closure1_slot5 = r4;
  932856:                             r7 = _closure1_slot4;
  932857:                             r5 = 0;
  932858:                             if(!(r5 !== r7)) { _fun34593_ip = 226; continue _fun34593 }
  932859: case 59:
  932860:                             r5 = 1;
  932861:                             if(!(r5 !== r7)) { _fun34593_ip = 154; continue _fun34593 }
  932862: case 66:
  932863:                             if(!(r3 !== r5)) { _fun34593_ip = 145; continue _fun34593 }
  932864: case 70:
  932865:                             if(!(r3 !== r4)) { _fun34593_ip = 126; continue _fun34593 }
  932866: case 74:
  932867:                             r7 = _closure1_slot3;
  932868:                             r8 = r0.status;
  932869:                             _env_r7_slot0 = r8;
  932870:                             r9 = _env_r7_slot0;
  932871:                             r8 = 'denied';
  932872:                             r7 = 'granted';
  932873:                             if(!(r9 === r7)) { _fun34593_ip = 107; continue _fun34593 }
  932874: case 103:
  932875:                             r8 = 'always';
  932876: case 107:
  932877:                             r2 = r6;
  932878:                             _closure1_slot5 = r6;
  932879: case 114: // try_end0
  932880:                             r7 = {'value': null, 'done': true};
  932881:                             r7[0] = r8;
  932882:                             return r7;
  932883: case 126: // try_start_1
  932884:                             r2 = r6;
  932885:                             _closure1_slot5 = r6;
  932886: case 133: // try_end1
  932887:                             r7 = {'value': null, 'done': true};
  932888:                             r7[0] = r0;
  932889:                             return r7;
  932890: case 145: // try_start_2
  932891:                             r2 = r6;
  932892:                             _closure1_slot5 = r6;
  932893:                             throw r0;
  932894: case 154:
  932895:                             if(!(r3 !== r5)) { _fun34593_ip = 217; continue _fun34593 }
  932896: case 158:
  932897:                             if(!(r3 !== r4)) { _fun34593_ip = 198; continue _fun34593 }
  932898: case 162:
  932899:                             r5 = r0.granted;
  932900:                             r7 = 'denied';
  932901:                             if(!r5) { _fun34593_ip = 179; continue _fun34593 }
  932902: case 175:
  932903:                             r7 = 'always';
  932904: case 179:
  932905:                             r2 = r6;
  932906:                             _closure1_slot5 = r6;
  932907: case 186: // try_end2
  932908:                             r5 = {'value': null, 'done': true};
  932909:                             r5[0] = r7;
  932910:                             return r5;
  932911: case 198: // try_start_3
  932912:                             r2 = r6;
  932913:                             _closure1_slot5 = r6;
  932914: case 205: // try_end3
  932915:                             r5 = {'value': null, 'done': true};
  932916:                             r5[0] = r0;
  932917:                             return r5;
  932918: case 217: // try_start_4
  932919:                             r2 = r6;
  932920:                             _closure1_slot5 = r6;
  932921:                             throw r0;
  932922: case 226:
  932923:                             r7 = 1;
  932924:                             if(!(r3 !== r7)) { _fun34593_ip = 483; continue _fun34593 }
  932925: case 236:
  932926:                             if(!(r3 !== r4)) { _fun34593_ip = 464; continue _fun34593 }
  932927: case 243:
  932928:                             var _closure1_slot3 = r9;
  932929:                             r11 = _closure1_slot0;
  932930:                             r10 = _closure1_slot1;
  932931:                             r8 = undefined;
  932932:                             var _closure2_slot0 = r8;
  932933:                             r9 = 'Location';
  932934:                             if(!(r11 !== r9)) { _fun34593_ip = 414; continue _fun34593 }
  932935: case 281:
  932936:                             r9 = 'Microphone';
  932937:                             if(!(r11 !== r9)) { _fun34593_ip = 371; continue _fun34593 }
  932938: case 289:
  932939:                             r9 = 'Pedometer';
  932940:                             if(!(r11 !== r9)) { _fun34593_ip = 328; continue _fun34593 }
  932941: case 297:
  932942:                             r9 = 'Activity';
  932943:                             if(!(r11 !== r9)) { _fun34593_ip = 328; continue _fun34593 }
  932944: case 305:
  932945:                             r9 = 'Barometer';
  932946:                             if(!(r11 !== r9)) { _fun34593_ip = 328; continue _fun34593 }
  932947: case 313:
  932948:                             r2 = r6;
  932949:                             _closure1_slot5 = r6;
  932950: case 320: // try_end4
  932951:                             r9 = {'value': undefined, 'done': true};
  932952:                             return r9;
  932953: case 328: // try_start_5
  932954:                             r9 = _closure0_slot3;
  932955:                             r11 = r9.Pedometer;
  932956:                             r9 = r11.requestPermissionsAsync;
  932957:                             r11 = r9.bind(r11)();
  932958:                             _closure1_slot4 = r4;
  932959:                             r2 = r7;
  932960:                             _closure1_slot5 = r7;
  932961: case 359: // try_end5
  932962:                             r9 = {'value': null, 'done': false};
  932963:                             r9[0] = r11;
  932964:                             return r9;
  932965: case 371: // try_start_6
  932966:                             r9 = _closure0_slot0;
  932967:                             r11 = r9.Audio;
  932968:                             r9 = r11.requestPermissionsAsync;
  932969:                             r9 = r9.bind(r11)();
  932970:                             _closure1_slot4 = r7;
  932971:                             r2 = r7;
  932972:                             _closure1_slot5 = r7;
  932973: case 402: // try_end6
  932974:                             r7 = {'value': null, 'done': false};
  932975:                             r7[0] = r9;
  932976:                             return r7;
  932977: case 414: // try_start_7
  932978:                             r7 = _closure0_slot12;
  932979:                             var _closure1_slot2 = r10;
  932980:                             r9 = null;
  932981:                             if(!(r10 == r9)) { _fun34593_ip = 436; continue _fun34593 }
  932982: case 428:
  932983:                             r5 = _closure0_slot11;
  932984:                             _closure1_slot2 = r5;
  932985: case 436:
  932986:                             r5 = _closure1_slot2;
  932987:                             r7 = r7.bind(r8)(r5);
  932988:                             r2 = r6;
  932989:                             _closure1_slot5 = r6;
  932990: case 452: // try_end7
  932991:                             r5 = {'value': null, 'done': true};
  932992:                             r5[0] = r7;
  932993:                             return r5;
  932994: case 464: // try_start_8
  932995:                             r2 = r6;
  932996:                             _closure1_slot5 = r6;
  932997: case 471: // try_end8
  932998:                             r5 = {'value': null, 'done': true};
  932999:                             r5[0] = r0;
  933000:                             return r5;
  933001: case 483: // try_start_9
  933002:                             r2 = r6;
  933003:                             _closure1_slot5 = r6;
  933004:                             throw r0;
  933005: case 492: // try_end9 // catch_target0 // catch_target1 // catch_target2 // catch_target3 // catch_target4 // catch_target5 // catch_target6 // catch_target7 // catch_target8 // catch_target9
  933006:                             CatchBlockStart(arg_register=5);
  933007:                             r2 = r6;
  933008:                             _closure1_slot5 = r6;
  933009:                             throw r5;
  933010: case 503:
  933011:                             r5 = 1;
  933012:                             if(!(r3 !== r5)) { _fun34593_ip = 534; continue _fun34593 }
  933013: case 510:
  933014:                             if(!(r3 !== r4)) { _fun34593_ip = 522; continue _fun34593 }
  933015: case 514:
  933016:                             r3 = {'value': undefined, 'done': true};
  933017:                             return r3;
  933018: case 522:
  933019:                             r3 = {'value': null, 'done': true};
  933020:                             r3[0] = r0;
  933021:                             return r3;
  933022: case 534:
  933023:                             throw r0;
  933024: case 536:
  933025:                             r0 = 3;
  933026:                             r2 = r0;
  933027:                             _closure1_slot5 = r0;
  933028:                             r12 = 'Generator functions may not be called on executing generators';
  933029:                             r0 = throwTypeError(r13);
  933030:                         }
  933031:                     };
  933032:                     return r1;
  933033:                 };
  933034:                 r1 = this;
  933035:                 r1 = r3.bind(r0)(r2, r1, r4);
  933036:                 return r1;
  933037:             };
  933038:             r9['requestSensorPermission'] = r12;
  933039:             r12 = function() { // Original name: checkSensorPermissions, environment: r5
  933040:                 _fun16112: for(var _fun16112_ip = 0; ; ) switch(_fun16112_ip) {
  933041: case 0:
  933042:                     r6 = _closure0_slot8;
  933043:                     r4 = r6.default;
  933044:                     r3 = r4.useState;
  933045:                     r4 = r3.bind(r4)();
  933046:                     r3 = r4;
  933047:                     r7 = r3[Symbol.iterator];
  933048:                     r3 = r7().next;
  933049:                     r4 = r3;
  933050:                     r4 = r4().value;
  933051:                     r5 = r7;
  933052:                     r1 = undefined;
  933053:                     r0 = r5 === r1;
  933054:                     r5 = undefined;
  933055:                     if(r0) { _fun16112_ip = 51; continue _fun16112 }
  933056: case 48:
  933057:                     r5 = r4;
  933058: case 51:
  933059:                     r4 = undefined;
  933060:                     if(r0) { _fun16112_ip = 81; continue _fun16112 }
  933061: case 56:
  933062:                     r3 = r3().value;
  933063:                     r8 = r7;
  933064:                     r2 = r8 === r1;
  933065:                     r4 = undefined;
  933066:                     r0 = r2;
  933067:                     if(r2) { _fun16112_ip = 81; continue _fun16112 }
  933068: case 75:
  933069:                     r4 = r3;
  933070:                     r0 = r2;
  933071: case 81:
  933072:                     var _closure1_slot0 = r4;
  933073:                     if(r0) { _fun16112_ip = 94; continue _fun16112 }
  933074: case 91:
  933075:                     r7.return();
  933076: case 94:
  933077:                     r8 = r6.default;
  933078:                     r7 = r8.useEffect;
  933079:                     r6 = new Array(0);
  933080:                     r3 = function() { // Environment: r3
  933081:                         _fun27373: for(var _fun27373_ip = 0; ; ) switch(_fun27373_ip) {
  933082: case 0:
  933083:                             r4 = _closure0_slot13;
  933084:                             r0 = undefined;
  933085:                             r8 = r4.bind(r0)();
  933086:                             r6 = r8.then;
  933087:                             r4 = function(a0) { // Environment: r7
  933088:                                 r2 = a0;
  933089:                                 var _closure2_slot0 = r2;
  933090:                                 r2 = _closure1_slot0;
  933091:                                 r0 = undefined;
  933092:                                 r1 = function(a0) { // Environment: r1
  933093:                                     r0 = {};
  933094:                                     r2 = a0;
  933095:                                     r3 = r0;
  933096:                                     r1 = copyDataProperties(r4, r3);
  933097:                                     r2 = _closure2_slot0;
  933098:                                     r3 = r0;
  933099:                                     r1 = copyDataProperties(r4, r3);
  933100:                                     return r0;
  933101:                                 };
  933102:                                 r1 = r2.bind(r0)(r1);
  933103:                                 return r1;
  933104:                             };
  933105:                             r4 = r6.bind(r8)(r4);
  933106:                             r4 = _closure0_slot6;
  933107:                             r9 = r4.AppState;
  933108:                             r8 = r9.addEventListener;
  933109:                             r6 = 'change';
  933110:                             r4 = function(a0) { // Environment: r7
  933111:                                 _fun34597: for(var _fun34597_ip = 0; ; ) switch(_fun34597_ip) {
  933112: case 0:
  933113:                                     r2 = 'active';
  933114:                                     r1 = a0;
  933115:                                     if(!(r1 === r2)) { _fun34597_ip = 42; continue _fun34597 }
  933116: case 11:
  933117:                                     r2 = _closure0_slot13;
  933118:                                     r0 = undefined;
  933119:                                     r3 = r2.bind(r0)();
  933120:                                     r2 = r3.then;
  933121:                                     r1 = function(a0) { // Environment: r1
  933122:                                         r2 = a0;
  933123:                                         var _closure2_slot0 = r2;
  933124:                                         r2 = _closure1_slot0;
  933125:                                         r0 = undefined;
  933126:                                         r1 = function(a0) { // Environment: r1
  933127:                                             _fun38936: for(var _fun38936_ip = 0; ; ) switch(_fun38936_ip) {
  933128: case 0:
  933129:                                                 r2 = a0;
  933130:                                                 var _closure3_slot0 = r2;
  933131:                                                 r1 = global;
  933132:                                                 r4 = r1.Object;
  933133:                                                 r3 = r4.entries;
  933134:                                                 r1 = _closure2_slot0;
  933135:                                                 r4 = r3.bind(r4)(r1);
  933136:                                                 r3 = r4.some;
  933137:                                                 r0 = function(a0) { // Environment: r0
  933138:                                                     r1 = a0;
  933139:                                                     r3 = _closure3_slot0;
  933140:                                                     r2 = r1[r0];
  933141:                                                     r2 = r3[r2];
  933142:                                                     r1 = r1[r1];
  933143:                                                     r0 = r2 !== r1;
  933144:                                                     return r0;
  933145:                                                 };
  933146:                                                 r0 = r3.bind(r4)(r0);
  933147:                                                 if(r0) { _fun38936_ip = 58; continue _fun38936 }
  933148: case 56:
  933149:                                                 return r2;
  933150: case 58:
  933151:                                                 r0 = {};
  933152:                                                 r6 = r0;
  933153:                                                 r5 = r2;
  933154:                                                 r2 = copyDataProperties(r7, r6);
  933155:                                                 r6 = r0;
  933156:                                                 r5 = r1;
  933157:                                                 r1 = copyDataProperties(r7, r6);
  933158:                                                 return r0;
  933159:                                             }
  933160:                                         };
  933161:                                         r1 = r2.bind(r0)(r1);
  933162:                                         return r0;
  933163:                                     };
  933164:                                     r1 = r2.bind(r3)(r1);
  933165: case 42:
  933166:                                     r0 = undefined;
  933167:                                     return r0;
  933168:                                 }
  933169:                             };
  933170:                             r4 = r8.bind(r9)(r6, r4);
  933171:                             var _closure2_slot0 = r4;
  933172:                             r4 = _closure0_slot9;
  933173:                             r10 = r4.watchEvents;
  933174:                             r1 = null;
  933175:                             r2 = r10 == r1;
  933176:                             r6 = undefined;
  933177:                             if(r2) { _fun27373_ip = 109; continue _fun27373 }
  933178: case 89:
  933179:                             r9 = r10.addListener;
  933180:                             r8 = 'reachability';
  933181:                             r7 = function(a0) { // Environment: r7
  933182:                                 r2 = a0;
  933183:                                 var _closure2_slot0 = r2;
  933184:                                 r2 = _closure1_slot0;
  933185:                                 r0 = undefined;
  933186:                                 r1 = function(a0) { // Environment: r1
  933187:                                     r0 = {};
  933188:                                     r2 = a0;
  933189:                                     r3 = r0;
  933190:                                     r1 = copyDataProperties(r4, r3);
  933191:                                     r1 = _closure2_slot0;
  933192:                                     r0['Watch'] = r1;
  933193:                                     return r0;
  933194:                                 };
  933195:                                 r1 = r2.bind(r0)(r1);
  933196:                                 return r0;
  933197:                             };
  933198:                             r6 = r9.bind(r10)(r8, r7);
  933199: case 109:
  933200:                             var _closure2_slot1 = r6;
  933201:                             r8 = r4.watchEvents;
  933202:                             r1 = r8 == r1;
  933203:                             r4 = undefined;
  933204:                             if(r1) { _fun27373_ip = 148; continue _fun27373 }
  933205: case 128:
  933206:                             r7 = r8.addListener;
  933207:                             r6 = 'message';
  933208:                             r5 = function(a0, a1) { // Environment: r5
  933209:                                 _fun34599: for(var _fun34599_ip = 0; ; ) switch(_fun34599_ip) {
  933210: case 0:
  933211:                                     r4 = a0;
  933212:                                     r0 = undefined;
  933213:                                     r7 = undefined;
  933214:                                     r8 = undefined;
  933215:                                     r9 = undefined;
  933216:                                     r10 = undefined;
  933217:                                     r11 = undefined;
  933218:                                     r3 = r4.heartRate;
  933219:                                     r1 = null;
  933220:                                     if(!(r3 == r1)) { _fun34599_ip = 968; continue _fun34599 }
  933221: case 33:
  933222:                                     r3 = r4.motion;
  933223:                                     if(!(r3 == r1)) { _fun34599_ip = 739; continue _fun34599 }
  933224: case 46:
  933225:                                     r3 = r4.magnetometer;
  933226:                                     if(!(r3 == r1)) { _fun34599_ip = 620; continue _fun34599 }
  933227: case 59:
  933228:                                     r3 = r4.compass;
  933229:                                     if(!(r3 == r1)) { _fun34599_ip = 517; continue _fun34599 }
  933230: case 72:
  933231:                                     r3 = r4.location;
  933232:                                     if(!(r3 == r1)) { _fun34599_ip = 340; continue _fun34599 }
  933233: case 84:
  933234:                                     r3 = r4.barometer;
  933235:                                     if(!(r3 == r1)) { _fun34599_ip = 247; continue _fun34599 }
  933236: case 97:
  933237:                                     r3 = r4.watchMicrophone;
  933238:                                     if(!(r3 == r1)) { _fun34599_ip = 144; continue _fun34599 }
  933239: case 107:
  933240:                                     r3 = r4.data;
  933241:                                     if(!(r3 != r1)) { _fun34599_ip = 1039; continue _fun34599 }
  933242: case 119:
  933243:                                     r6 = r4.data;
  933244:                                     r5 = r6.forEach;
  933245:                                     r3 = function(a0) { // Environment: r2
  933246:                                         _fun37532: for(var _fun37532_ip = 0; ; ) switch(_fun37532_ip) {
  933247: case 0:
  933248:                                             r2 = a0;
  933249:                                             r5 = r2.name;
  933250:                                             r3 = 'heart rate';
  933251:                                             r1 = 'heartrate';
  933252:                                             if(!(r5 !== r1)) { _fun37532_ip = 42; continue _fun37532 }
  933253: case 20:
  933254:                                             r1 = global;
  933255:                                             r1 = r1.HermesInternal;
  933256:                                             r4 = r1.concat;
  933257:                                             r1 = 'watch ';
  933258:                                             r3 = r4.bind(r1)(r5);
  933259: case 42:
  933260:                                             r2['name'] = r3;
  933261:                                             r1 = _closure0_slot19;
  933262:                                             r0 = null;
  933263:                                             if(!(r1 != r0)) { _fun37532_ip = 68; continue _fun37532 }
  933264: case 61:
  933265:                                             r0 = undefined;
  933266:                                             r1 = r1.bind(r0)(r2);
  933267: case 68:
  933268:                                             r0 = undefined;
  933269:                                             return r0;
  933270:                                         }
  933271:                                     };
  933272:                                     r3 = r5.bind(r6)(r3);
  933273:                                     _fun34599_ip = 1039; continue _fun34599;
  933274: case 144:
  933275:                                     r3 = r4.watchMicrophone;
  933276:                                     r6 = r3;
  933277:                                     r5 = r6[Symbol.iterator];
  933278:                                     r6 = r5().next;
  933279:                                     r3 = 1000000000;
  933280: case 162:
  933281:                                     r12 = r6;
  933282:                                     r12 = r12().value;
  933283:                                     r13 = r5;
  933284:                                     if(!(r13 !== r0)) { _fun34599_ip = 1039; continue _fun34599 }
  933285: case 179: // try_start_0
  933286:                                     r11 = r12;
  933287:                                     r13 = _closure0_slot19;
  933288:                                     if(!(r13 != r1)) { _fun34599_ip = 238; continue _fun34599 }
  933289: case 190:
  933290:                                     r12 = {'name': 'watch microphone', 'time': null, 'values': null};
  933291:                                     r15 = r11;
  933292:                                     r14 = r15[r0];
  933293:                                     r14 = r14 * r3;
  933294:                                     r12[1] = r14;
  933295:                                     r14 = {'dBFS': null};
  933296:                                     r15 = r15[r1];
  933297:                                     r14[0] = r15;
  933298:                                     r12[2] = r14;
  933299:                                     r12 = r13.bind(r0)(r12);
  933300: case 238:
  933301:                                     _fun34599_ip = 162; continue _fun34599;
  933302: case 240: // try_end0 // catch_target0
  933303:                                     CatchBlockStart(arg_register=3);
  933304:                                     r5.return();
  933305:                                     throw r3;
  933306: case 247:
  933307:                                     r5 = _closure0_slot19;
  933308:                                     if(!(r5 != r1)) { _fun34599_ip = 1039; continue _fun34599 }
  933309: case 258:
  933310:                                     r3 = {'name': 'watch barometer', 'time': null, 'values': null};
  933311:                                     r6 = r4.barometer;
  933312:                                     r11 = r6[r0];
  933313:                                     r6 = 1000000000;
  933314:                                     r6 = r11 * r6;
  933315:                                     r3[1] = r6;
  933316:                                     r6 = {'relativeAltitude': null, 'pressure': null};
  933317:                                     r11 = r4.barometer;
  933318:                                     r11 = r11[r2];
  933319:                                     r6[0] = r11;
  933320:                                     r11 = r4.barometer;
  933321:                                     r11 = r11[r1];
  933322:                                     r6[1] = r11;
  933323:                                     r3[2] = r6;
  933324:                                     r3 = r5.bind(r0)(r3);
  933325:                                     _fun34599_ip = 1039; continue _fun34599;
  933326: case 340:
  933327:                                     r3 = r4.location;
  933328:                                     r6 = r3;
  933329:                                     r5 = r6[Symbol.iterator];
  933330:                                     r6 = r5().next;
  933331:                                     r3 = 1000000000;
  933332: case 357:
  933333:                                     r11 = r6;
  933334:                                     r11 = r11().value;
  933335:                                     r12 = r5;
  933336:                                     if(!(r12 !== r0)) { _fun34599_ip = 1039; continue _fun34599 }
  933337: case 374: // try_start_1
  933338:                                     r10 = r11;
  933339:                                     r12 = _closure0_slot19;
  933340:                                     if(!(r12 != r1)) { _fun34599_ip = 505; continue _fun34599 }
  933341: case 385:
  933342:                                     r11 = {'name': 'watch location', 'time': null, 'values': null};
  933343:                                     r14 = r10;
  933344:                                     r13 = r14[r0];
  933345:                                     r13 = r13 * r3;
  933346:                                     r11[1] = r13;
  933347:                                     r13 = {'latitude': null, 'longitude': null, 'ellipsoidalAltitude': null, 'altitude': null, 'course': null, 'speed': null, 'verticalAccuracy': null, 'horizontalAccuracy': null, 'speedAccuracy': null, 'courseAccuracy': null};
  933348:                                     r15 = r14[r1];
  933349:                                     r13[0] = r15;
  933350:                                     r15 = r14[r2];
  933351:                                     r13[1] = r15;
  933352:                                     r15 = r14[r3];
  933353:                                     r13[2] = r15;
  933354:                                     r15 = r14[r4];
  933355:                                     r13[3] = r15;
  933356:                                     r15 = r14[r5];
  933357:                                     r13[4] = r15;
  933358:                                     r15 = r14[r6];
  933359:                                     r13[5] = r15;
  933360:                                     r15 = r14[r7];
  933361:                                     r13[6] = r15;
  933362:                                     r15 = r14[r8];
  933363:                                     r13[7] = r15;
  933364:                                     r15 = r14[r9];
  933365:                                     r13[8] = r15;
  933366:                                     r14 = r14[r10];
  933367:                                     r13[9] = r14;
  933368:                                     r11[2] = r13;
  933369:                                     r11 = r12.bind(r0)(r11);
  933370: case 505:
  933371:                                     _fun34599_ip = 357; continue _fun34599;
  933372: case 510: // try_end1 // catch_target1
  933373:                                     CatchBlockStart(arg_register=3);
  933374:                                     r5.return();
  933375:                                     throw r3;
  933376: case 517:
  933377:                                     r3 = r4.compass;
  933378:                                     r6 = r3;
  933379:                                     r5 = r6[Symbol.iterator];
  933380:                                     r6 = r5().next;
  933381:                                     r3 = 1000000000;
  933382: case 535:
  933383:                                     r10 = r6;
  933384:                                     r10 = r10().value;
  933385:                                     r11 = r5;
  933386:                                     if(!(r11 !== r0)) { _fun34599_ip = 1039; continue _fun34599 }
  933387: case 552: // try_start_2
  933388:                                     r9 = r10;
  933389:                                     r11 = _closure0_slot19;
  933390:                                     if(!(r11 != r1)) { _fun34599_ip = 611; continue _fun34599 }
  933391: case 563:
  933392:                                     r10 = {'name': 'watch compass', 'time': null, 'values': null};
  933393:                                     r13 = r9;
  933394:                                     r12 = r13[r0];
  933395:                                     r12 = r12 * r3;
  933396:                                     r10[1] = r12;
  933397:                                     r12 = {'magneticBearing': null};
  933398:                                     r13 = r13[r1];
  933399:                                     r12[0] = r13;
  933400:                                     r10[2] = r12;
  933401:                                     r10 = r11.bind(r0)(r10);
  933402: case 611:
  933403:                                     _fun34599_ip = 535; continue _fun34599;
  933404: case 613: // try_end2 // catch_target2
  933405:                                     CatchBlockStart(arg_register=3);
  933406:                                     r5.return();
  933407:                                     throw r3;
  933408: case 620:
  933409:                                     r3 = r4.magnetometer;
  933410:                                     r6 = r3;
  933411:                                     r5 = r6[Symbol.iterator];
  933412:                                     r6 = r5().next;
  933413:                                     r3 = 1000000000;
  933414: case 638:
  933415:                                     r9 = r6;
  933416:                                     r9 = r9().value;
  933417:                                     r10 = r5;
  933418:                                     if(!(r10 !== r0)) { _fun34599_ip = 1039; continue _fun34599 }
  933419: case 655: // try_start_3
  933420:                                     r8 = r9;
  933421:                                     r10 = _closure0_slot19;
  933422:                                     if(!(r10 != r1)) { _fun34599_ip = 730; continue _fun34599 }
  933423: case 666:
  933424:                                     r9 = {'name': 'watch magnetometer', 'time': null, 'values': null};
  933425:                                     r12 = r8;
  933426:                                     r11 = r12[r0];
  933427:                                     r11 = r11 * r3;
  933428:                                     r9[1] = r11;
  933429:                                     r11 = {'x': null, 'y': null, 'z': null};
  933430:                                     r13 = r12[r1];
  933431:                                     r11[0] = r13;
  933432:                                     r13 = r12[r2];
  933433:                                     r11[1] = r13;
  933434:                                     r12 = r12[r3];
  933435:                                     r11[2] = r12;
  933436:                                     r9[2] = r11;
  933437:                                     r9 = r10.bind(r0)(r9);
  933438: case 730:
  933439:                                     _fun34599_ip = 638; continue _fun34599;
  933440: case 732: // try_end3 // catch_target3
  933441:                                     CatchBlockStart(arg_register=3);
  933442:                                     r5.return();
  933443:                                     throw r3;
  933444: case 739:
  933445:                                     r3 = r4.motion;
  933446:                                     r6 = r3;
  933447:                                     r5 = r6[Symbol.iterator];
  933448:                                     r6 = r5().next;
  933449:                                     r3 = 1000000000;
  933450: case 757:
  933451:                                     r8 = r6;
  933452:                                     r8 = r8().value;
  933453:                                     r9 = r5;
  933454:                                     if(!(r9 !== r0)) { _fun34599_ip = 1039; continue _fun34599 }
  933455: case 774: // try_start_4
  933456:                                     r7 = r8;
  933457:                                     r9 = _closure0_slot19;
  933458:                                     if(!(r9 != r1)) { _fun34599_ip = 956; continue _fun34599 }
  933459: case 788:
  933460:                                     r8 = {'name': 'wrist motion', 'time': null, 'values': null};
  933461:                                     r11 = r7;
  933462:                                     r10 = r11[r0];
  933463:                                     r10 = r10 * r3;
  933464:                                     r8[1] = r10;
  933465:                                     r10 = {'rotationRateX': null, 'rotationRateY': null, 'rotationRateZ': null, 'gravityX': null, 'gravityY': null, 'gravityZ': null, 'accelerationX': null, 'accelerationY': null, 'accelerationZ': null, 'quaternionW': null, 'quaternionX': null, 'quaternionY': null, 'quaternionZ': null, 'pitch': null, 'roll': null, 'yaw': null};
  933466:                                     r12 = r11[r1];
  933467:                                     r10[0] = r12;
  933468:                                     r12 = r11[r2];
  933469:                                     r10[1] = r12;
  933470:                                     r12 = r11[r3];
  933471:                                     r10[2] = r12;
  933472:                                     r12 = r11[r4];
  933473:                                     r10[3] = r12;
  933474:                                     r12 = r11[r5];
  933475:                                     r10[4] = r12;
  933476:                                     r12 = r11[r6];
  933477:                                     r10[5] = r12;
  933478:                                     r12 = r11[r7];
  933479:                                     r10[6] = r12;
  933480:                                     r12 = r11[r8];
  933481:                                     r10[7] = r12;
  933482:                                     r12 = r11[r9];
  933483:                                     r10[8] = r12;
  933484:                                     r12 = r11[r10];
  933485:                                     r10[9] = r12;
  933486:                                     r12 = r11[r11];
  933487:                                     r10[10] = r12;
  933488:                                     r12 = r11[r12];
  933489:                                     r10[11] = r12;
  933490:                                     r12 = r11[r13];
  933491:                                     r10[12] = r12;
  933492:                                     r12 = r11[r14];
  933493:                                     r10[13] = r12;
  933494:                                     r12 = r11[r15];
  933495:                                     r10[14] = r12;
  933496:                                     r11 = r11[r16];
  933497:                                     r10[15] = r11;
  933498:                                     r8[2] = r10;
  933499:                                     r8 = r9.bind(r0)(r8);
  933500: case 956:
  933501:                                     _fun34599_ip = 757; continue _fun34599;
  933502: case 961: // try_end4 // catch_target4
  933503:                                     CatchBlockStart(arg_register=3);
  933504:                                     r5.return();
  933505:                                     throw r3;
  933506: case 968:
  933507:                                     r2 = _closure0_slot19;
  933508:                                     if(!(r2 != r1)) { _fun34599_ip = 1039; continue _fun34599 }
  933509: case 976:
  933510:                                     r1 = {'name': 'heart rate', 'time': null, 'values': null};
  933511:                                     r3 = r4.heartRate;
  933512:                                     r5 = r3[r0];
  933513:                                     r3 = 1000000000;
  933514:                                     r3 = r5 * r3;
  933515:                                     r1[1] = r3;
  933516:                                     r3 = {'bpm': null};
  933517:                                     r4 = r4.heartRate;
  933518:                                     r4 = r4[r1];
  933519:                                     r3[0] = r4;
  933520:                                     r1[2] = r3;
  933521:                                     r1 = r2.bind(r0)(r1);
  933522: case 1039:
  933523:                                     return r0;
  933524:                                 }
  933525:                             };
  933526:                             r4 = r7.bind(r8)(r6, r5);
  933527: case 148:
  933528:                             var _closure2_slot2 = r4;
  933529:                             r3 = function() { // Environment: r3
  933530:                                 _fun34600: for(var _fun34600_ip = 0; ; ) switch(_fun34600_ip) {
  933531: case 0:
  933532:                                     r4 = _closure2_slot0;
  933533:                                     r3 = r4.remove;
  933534:                                     r3 = r3.bind(r4)();
  933535:                                     r3 = _closure2_slot1;
  933536:                                     r0 = null;
  933537:                                     if(!(r3 != r0)) { _fun34600_ip = 33; continue _fun34600 }
  933538: case 27:
  933539:                                     r1 = undefined;
  933540:                                     r3 = r3.bind(r1)();
  933541: case 33:
  933542:                                     r2 = _closure2_slot2;
  933543:                                     if(!(r2 != r0)) { _fun34600_ip = 47; continue _fun34600 }
  933544: case 41:
  933545:                                     r0 = undefined;
  933546:                                     r2 = r2.bind(r0)();
  933547: case 47:
  933548:                                     r0 = undefined;
  933549:                                     return r0;
  933550:                                 }
  933551:                             };
  933552:                             return r3;
  933553:                         }
  933554:                     };
  933555:                     r3 = r7.bind(r8)(r3, r6);
  933556:                     r3 = new Array(2);
  933557:                     r3[0] = r5;
  933558:                     r3[1] = r4;
  933559:                     return r3;
  933560:                 }
  933561:             };
  933562:             r9['checkSensorPermissions'] = r12;
  933563:             r15 = r4.Object;
  933564:             r14 = r15.defineProperty;
  933565:             r13 = {'enumerable': true, 'get': null};
  933566:             r12 = function() { // Original name: get, environment: r5
  933567:                 r0 = _closure0_slot14;
  933568:                 return r0;
  933569:             };
  933570:             r13[1] = r12;
  933571:             r12 = 'recording';
  933572:             r12 = r14.bind(r15)(r9, r12, r13);
  933573:             r15 = r4.Object;
  933574:             r14 = r15.defineProperty;
  933575:             r13 = {'enumerable': true, 'get': null};
  933576:             r12 = function() { // Original name: get, environment: r5
  933577:                 r0 = _closure0_slot15;
  933578:                 return r0;
  933579:             };
  933580:             r13[1] = r12;
  933581:             r12 = 'start';
  933582:             r12 = r14.bind(r15)(r9, r12, r13);
  933583:             r15 = r4.Object;
  933584:             r14 = r15.defineProperty;
  933585:             r13 = {'enumerable': true, 'get': null};
  933586:             r12 = function() { // Original name: get, environment: r5
  933587:                 r0 = _closure0_slot16;
  933588:                 return r0;
  933589:             };
  933590:             r13[1] = r12;
  933591:             r12 = 'curFileDir';
  933592:             r12 = r14.bind(r15)(r9, r12, r13);
  933593:             r15 = r4.Object;
  933594:             r14 = r15.defineProperty;
  933595:             r13 = {'enumerable': true, 'get': null};
  933596:             r12 = function() { // Original name: get, environment: r5
  933597:                 r0 = _closure0_slot19;
  933598:                 return r0;
  933599:             };
  933600:             r13[1] = r12;
  933601:             r12 = 'recordNewData';
  933602:             r12 = r14.bind(r15)(r9, r12, r13);
  933603:             r9['getRecordingMeta'] = r11;
  933604:             r11 = async function(a0) { // Original name: checkpointRecording, environment: r5
  933605:                 r0 = undefined;
  933606:                 r1 = undefined;
  933607:                 r1 = arguments;
  933608:                 r4 = r1;
  933609:                 r3 = makeAsyncIterator;
  933610:                 r2 = function* (a0) { // Original name: ?anon_2_checkpointRecording, environment: r1
  933611:                     r2 = a0;
  933612:                     var _closure1_slot0 = r2;
  933613:                     r0 = 0;
  933614:                     var _closure1_slot3 = r0;
  933615:                     var _closure1_slot4 = r0;
  933616:                     r1 = function* (a0) { // Original name: ?anon_2_checkpointRecording, environment: r1
  933617:                         _fun34603: for(var _fun34603_ip = 0; ; ) switch(_fun34603_ip) {
  933618: case 0:
  933619:                             r0 = _closure1_slot4;
  933620:                             r2 = r0;
  933621:                             r4 = 2;
  933622:                             if(!(r0 !== r4)) { _fun34603_ip = 796; continue _fun34603 }
  933623: case 20:
  933624:                             r0 = arguments[1];
  933625:                             r3 = a0;
  933626:                             r5 = r2;
  933627:                             r6 = 3;
  933628:                             if(!(r5 !== r6)) { _fun34603_ip = 763; continue _fun34603 }
  933629: case 39: // try_start_0
  933630:                             r2 = r4;
  933631:                             _closure1_slot4 = r4;
  933632:                             r7 = _closure1_slot3;
  933633:                             r10 = 0;
  933634:                             if(!(r10 !== r7)) { _fun34603_ip = 521; continue _fun34603 }
  933635: case 59:
  933636:                             r5 = 1;
  933637:                             if(!(r5 !== r7)) { _fun34603_ip = 391; continue _fun34603 }
  933638: case 69:
  933639:                             if(!(r4 !== r7)) { _fun34603_ip = 277; continue _fun34603 }
  933640: case 76:
  933641:                             if(!(r6 !== r7)) { _fun34603_ip = 238; continue _fun34603 }
  933642: case 83:
  933643:                             if(!(r3 !== r5)) { _fun34603_ip = 229; continue _fun34603 }
~~~

## Raw HBC function extraction

The checkpointRecording helper is included as Functions #34602/#34603 because splitRecording stores its awaited return value in the recording frame before the catalogue path is read. The active-Microphone branch awaits stopAudio (#34609) and setupAudio/setupAudioInner (#34607/#34608); those functions are included to establish the value that branch returns.


The raw disassembly uses explicit function IDs, bytecode offsets and environment operands. Function #3020 is shown in full because its component environment initializes the captured slots 5/6/7. The split wrapper is also searched by its previously recorded exact offset 0x007eb982 in case its disassembler function ID differs from the HBC function-map label.

### Function #3020

Header: => [Function #3020 "" of 3503 bytes]: 8 params, frame size=28, strict=1, exc handler=0, debug info=0  @ offset 0x004f8251

Full component-function bytecode (focus on environment slots 5/6/7):

~~~text
=> [Function #3020 "" of 3503 bytes]: 8 params, frame size=28, strict=1, exc handler=0, debug info=0  @ offset 0x004f8251

Bytecode listing:

==> 00000000: <CreateFunctionEnvironment>: <Reg8: 6, UInt8: 178>
==> 00000003: <LoadParam>: <Reg8: 15, UInt8: 2>
==> 00000006: <LoadParam>: <Reg8: 8, UInt8: 6>
==> 00000009: <LoadParam>: <Reg8: 14, UInt8: 7>
==> 0000000c: <CreateClosure>: <Reg8: 5, Reg8: 6, function_id: 21583>  # Function: [#21583 updateNtpOffset of 32 bytes]: 3 params @ offset 0x006b5e5c
==> 00000011: <StoreToEnvironment>: <Reg8: 6, UInt8: 69, Reg8: 5>
==> 00000015: <CreateClosure>: <Reg8: 5, Reg8: 6, function_id: 21584>  # Function: [#21584 getNtpCorrectedTimestamp of 83 bytes]: 1 params @ offset 0x006b5e7c
==> 0000001a: <StoreToEnvironment>: <Reg8: 6, UInt8: 70, Reg8: 5>
==> 0000001e: <LoadConstUndefined>: <Reg8: 2>
==> 00000020: <CreateClosure>: <Reg8: 5, Reg8: 2, function_id: 21585>  # Function: [#21585 captureOrientationOffset of 81 bytes]: 2 params @ offset 0x006b5ecf
==> 00000025: <StoreToEnvironment>: <Reg8: 6, UInt8: 78, Reg8: 5>
==> 00000029: <CreateClosure>: <Reg8: 5, Reg8: 6, function_id: 21586>  # Function: [#21586 applyOrientationOffset of 355 bytes]: 3 params @ offset 0x006b5f20
==> 0000002e: <StoreToEnvironment>: <Reg8: 6, UInt8: 79, Reg8: 5>
==> 00000032: <CreateClosure>: <Reg8: 5, Reg8: 6, function_id: 21587>  # Function: [#21587 SignalStrengths of 175 bytes]: 2 params @ offset 0x006b6083
==> 00000037: <StoreToEnvironment>: <Reg8: 6, UInt8: 81, Reg8: 5>
==> 0000003b: <CreateClosure>: <Reg8: 5, Reg8: 6, function_id: 21588>  # Function: [#21588 BluetoothStatus of 287 bytes]: 2 params @ offset 0x006b6132
==> 00000040: <StoreToEnvironment>: <Reg8: 6, UInt8: 85, Reg8: 5>
==> 00000044: <CreateClosure>: <Reg8: 5, Reg8: 6, function_id: 21590>  # Function: [#21590 ItemInternalRightElements of 2028 bytes]: 2 params @ offset 0x006b69ac
==> 00000049: <StoreToEnvironment>: <Reg8: 6, UInt8: 86, Reg8: 5>
==> 0000004d: <CreateClosure>: <Reg8: 5, Reg8: 6, function_id: 21591>  # Function: [#21591 CameraIcon of 2977 bytes]: 2 params @ offset 0x006b7198
==> 00000052: <StoreToEnvironment>: <Reg8: 6, UInt8: 93, Reg8: 5>
==> 00000056: <CreateClosure>: <Reg8: 5, Reg8: 6, function_id: 21592>  # Function: [#21592 CameraControls of 501 bytes]: 2 params @ offset 0x006b7d39
==> 0000005b: <StoreToEnvironment>: <Reg8: 6, UInt8: 95, Reg8: 5>
==> 0000005f: <CreateClosure>: <Reg8: 5, Reg8: 6, function_id: 21593>  # Function: [#21593 CameraControlButton of 139 bytes]: 2 params @ offset 0x006b7f2e
==> 00000064: <StoreToEnvironment>: <Reg8: 6, UInt8: 96, Reg8: 5>
==> 00000068: <CreateClosure>: <Reg8: 5, Reg8: 6, function_id: 21594>  # Function: [#21594 endRecording of 179 bytes]: 3 params @ offset 0x006b7fb9
==> 0000006d: <StoreToEnvironment>: <Reg8: 6, UInt8: 97, Reg8: 5>
==> 00000071: <CreateClosure>: <Reg8: 5, Reg8: 6, function_id: 21595>  # Function: [#21595 gotData of 1103 bytes]: 24 params @ offset 0x006b806c
==> 00000076: <StoreToEnvironment>: <Reg8: 6, UInt8: 100, Reg8: 5>
==> 0000007a: <CreateClosure>: <Reg8: 5, Reg8: 2, function_id: 21596>  # Function: [#21596 getLocalISOString of 238 bytes]: 2 params @ offset 0x006b84bb
==> 0000007f: <StoreToEnvironment>: <Reg8: 6, UInt8: 101, Reg8: 5>
==> 00000083: <CreateClosure>: <Reg8: 5, Reg8: 2, function_id: 21597>  # Function: [#21597 findClosestLocation of 183 bytes]: 4 params @ offset 0x006b85a9
==> 00000088: <StoreToEnvironment>: <Reg8: 6, UInt8: 102, Reg8: 5>
==> 0000008c: <CreateClosure>: <Reg8: 5, Reg8: 6, function_id: 21598>  # Function: [#21598 bufferSensorDataForSparkline of 337 bytes]: 2 params @ offset 0x006b8660
==> 00000091: <StoreToEnvironment>: <Reg8: 6, UInt8: 109, Reg8: 5>
==> 00000095: <CreateClosure>: <Reg8: 5, Reg8: 6, function_id: 21599>  # Function: [#21599 clearAllSparklineBuffers of 56 bytes]: 1 params @ offset 0x006b87b1
==> 0000009a: <StoreToEnvironment>: <Reg8: 6, UInt8: 110, Reg8: 5>
==> 0000009e: <CreateClosure>: <Reg8: 9, Reg8: 2, function_id: 21600>  # Function: [#21600 transformData of 9 bytes]: 1 params @ offset 0x006b87e9
==> 000000a3: <StoreToEnvironment>: <Reg8: 6, UInt8: 111, Reg8: 9>
==> 000000a7: <CreateClosure>: <Reg8: 5, Reg8: 2, function_id: 21601>  # Function: [#21601 standardiseData of 9 bytes]: 2 params @ offset 0x006b87f2
==> 000000ac: <StoreToEnvironment>: <Reg8: 6, UInt8: 112, Reg8: 5>
==> 000000b0: <CreateClosure>: <Reg8: 7, Reg8: 6, function_id: 21602>  # Function: [#21602 cloakData of 58 bytes]: 2 params @ offset 0x006b87fb
==> 000000b5: <StoreToEnvironment>: <Reg8: 6, UInt8: 115, Reg8: 7>
==> 000000b9: <CreateClosure>: <Reg8: 7, Reg8: 2, function_id: 21603>  # Function: [#21603 expandDecoded of 170 bytes]: 2 params @ offset 0x0063f00a
==> 000000be: <StoreToEnvironment>: <Reg8: 6, UInt8: 116, Reg8: 7>
==> 000000c2: <CreateClosure>: <Reg8: 7, Reg8: 6, function_id: 21604>  # Function: [#21604 usePushDropping of 125 bytes]: 1 params @ offset 0x006b8835
==> 000000c7: <StoreToEnvironment>: <Reg8: 6, UInt8: 124, Reg8: 7>
==> 000000cb: <CreateClosure>: <Reg8: 7, Reg8: 6, function_id: 21605>  # Function: [#21605 httpPushData of 274 bytes]: 5 params @ offset 0x006b88b2
==> 000000d0: <StoreToEnvironment>: <Reg8: 6, UInt8: 125, Reg8: 7>
==> 000000d4: <CreateClosure>: <Reg8: 7, Reg8: 6, function_id: 21606>  # Function: [#21606 mqttPushData of 461 bytes]: 5 params @ offset 0x006b89c4
==> 000000d9: <StoreToEnvironment>: <Reg8: 6, UInt8: 130, Reg8: 7>
==> 000000dd: <CreateClosure>: <Reg8: 7, Reg8: 6, function_id: 21607>  # Function: [#21607 disconnectMqtt of 42 bytes]: 1 params @ offset 0x006b8b91
==> 000000e2: <StoreToEnvironment>: <Reg8: 6, UInt8: 131, Reg8: 7>
==> 000000e6: <CreateClosure>: <Reg8: 7, Reg8: 6, function_id: 21608>  # Function: [#21608 keepAwakeOn of 32 bytes]: 3 params @ offset 0x006b8bbb
==> 000000eb: <StoreToEnvironment>: <Reg8: 6, UInt8: 144, Reg8: 7>
==> 000000ef: <CreateClosure>: <Reg8: 7, Reg8: 6, function_id: 21609>  # Function: [#21609 keepAwakeOff of 109 bytes]: 2 params @ offset 0x006b8bdb
==> 000000f4: <StoreToEnvironment>: <Reg8: 6, UInt8: 145, Reg8: 7>
==> 000000f8: <CreateClosure>: <Reg8: 7, Reg8: 6, function_id: 21610>  # Function: [#21610 toggleRecording of 32 bytes]: 15 params @ offset 0x006b8c48
==> 000000fd: <StoreToEnvironment>: <Reg8: 6, UInt8: 146, Reg8: 7>
==> 00000101: <CreateClosure>: <Reg8: 7, Reg8: 6, function_id: 21611>  # Function: [#21611 toggleRecordingStart of 32 bytes]: 1 params @ offset 0x006b8c68
==> 00000106: <StoreToEnvironment>: <Reg8: 6, UInt8: 148, Reg8: 7>
==> 0000010a: <CreateClosure>: <Reg8: 7, Reg8: 6, function_id: 21612>  # Function: [#21612 runRecordingStart of 32 bytes]: 12 params @ offset 0x006b8c88
==> 0000010f: <StoreToEnvironment>: <Reg8: 6, UInt8: 149, Reg8: 7>
==> 00000113: <CreateClosure>: <Reg8: 7, Reg8: 6, function_id: 21613>  # Function: [#21613 writePerSegmentFiles of 43 bytes]: 1 params @ offset 0x006b8ca8
==> 00000118: <StoreToEnvironment>: <Reg8: 6, UInt8: 150, Reg8: 7>
==> 0000011c: <CreateClosure>: <Reg8: 7, Reg8: 6, function_id: 21614>  # Function: [#21614 segmentTitle of 126 bytes]: 3 params @ offset 0x006b8cd3
==> 00000121: <StoreToEnvironment>: <Reg8: 6, UInt8: 151, Reg8: 7>
==> 00000125: <CreateClosure>: <Reg8: 7, Reg8: 6, function_id: 21615>  # Function: [#21615 checkpoint of 32 bytes]: 3 params @ offset 0x006b8d51
==> 0000012a: <StoreToEnvironment>: <Reg8: 6, UInt8: 152, Reg8: 7>
==> 0000012e: <CreateClosure>: <Reg8: 7, Reg8: 6, function_id: 21616>  # Function: [#21616 splitRecording of 32 bytes]: 3 params @ offset 0x006b8d71
==> 00000133: <StoreToEnvironment>: <Reg8: 6, UInt8: 153, Reg8: 7>
==> 00000137: <CreateClosure>: <Reg8: 7, Reg8: 6, function_id: 21617>  # Function: [#21617 getStreamHintBar of 470 bytes]: 4 params @ offset 0x006b8d91
==> 0000013c: <StoreToEnvironment>: <Reg8: 6, UInt8: 154, Reg8: 7>
==> 00000140: <CreateClosure>: <Reg8: 7, Reg8: 6, function_id: 21618>  # Function: [#21618 toggleRecordingEnd of 32 bytes]: 7 params @ offset 0x006b8f67
==> 00000145: <StoreToEnvironment>: <Reg8: 6, UInt8: 155, Reg8: 7>
==> 00000149: <CreateClosure>: <Reg8: 7, Reg8: 6, function_id: 21619>  # Function: [#21619 clearEmptyAndroidWatchFiles of 32 bytes]: 2 params @ offset 0x006b8f87
==> 0000014e: <StoreToEnvironment>: <Reg8: 6, UInt8: 156, Reg8: 7>
==> 00000152: <CreateClosure>: <Reg8: 7, Reg8: 6, function_id: 21620>  # Function: [#21620 getWatchMessage of 296 bytes]: 3 params @ offset 0x006b8fa7
==> 00000157: <StoreToEnvironment>: <Reg8: 6, UInt8: 157, Reg8: 7>
==> 0000015b: <CreateClosure>: <Reg8: 7, Reg8: 6, function_id: 21621>  # Function: [#21621 updateWatch of 323 bytes]: 3 params @ offset 0x006b90cf
==> 00000160: <StoreToEnvironment>: <Reg8: 6, UInt8: 158, Reg8: 7>
==> 00000164: <CreateClosure>: <Reg8: 7, Reg8: 6, function_id: 21622>  # Function: [#21622 SecondaryButton of 227 bytes]: 2 params @ offset 0x006b9212
==> 00000169: <StoreToEnvironment>: <Reg8: 6, UInt8: 159, Reg8: 7>
==> 0000016d: <CreateClosure>: <Reg8: 7, Reg8: 6, function_id: 21623>  # Function: [#21623 useSensorPermissionsWrapper of 160 bytes]: 1 params @ offset 0x006b92f5
==> 00000172: <StoreToEnvironment>: <Reg8: 6, UInt8: 160, Reg8: 7>
==> 00000176: <CreateClosure>: <Reg8: 7, Reg8: 6, function_id: 21624>  # Function: [#21624 requestSensorPermissionWrapper of 159 bytes]: 2 params @ offset 0x006b9395
==> 0000017b: <StoreToEnvironment>: <Reg8: 6, UInt8: 161, Reg8: 7>
==> 0000017f: <CreateClosure>: <Reg8: 7, Reg8: 6, function_id: 21625>  # Function: [#21625 checkWatchFiles of 32 bytes]: 3 params @ offset 0x006b9434
==> 00000184: <StoreToEnvironment>: <Reg8: 6, UInt8: 163, Reg8: 7>
==> 00000188: <CreateClosure>: <Reg8: 7, Reg8: 6, function_id: 21626>  # Function: [#21626 AnnotationButton of 249 bytes]: 2 params @ offset 0x006b9454
==> 0000018d: <StoreToEnvironment>: <Reg8: 6, UInt8: 164, Reg8: 7>
==> 00000191: <CreateClosure>: <Reg8: 7, Reg8: 6, function_id: 21627>  # Function: [#21627 AnnotationPanel of 922 bytes]: 2 params @ offset 0x006b954d
==> 00000196: <StoreToEnvironment>: <Reg8: 6, UInt8: 165, Reg8: 7>
==> 0000019a: <CreateClosure>: <Reg8: 7, Reg8: 6, function_id: 21628>  # Function: [#21628 LoggerScreen of 6552 bytes]: 2 params @ offset 0x006b98e7
==> 0000019f: <StoreToEnvironment>: <Reg8: 6, UInt8: 166, Reg8: 7>
==> 000001a3: <CreateClosure>: <Reg8: 7, Reg8: 6, function_id: 21629>  # Function: [#21629 DimOverlay of 375 bytes]: 2 params @ offset 0x006bb27f
==> 000001a8: <StoreToEnvironment>: <Reg8: 6, UInt8: 167, Reg8: 7>
==> 000001ac: <CreateClosure>: <Reg8: 7, Reg8: 6, function_id: 21630>  # Function: [#21630 getButtonColor of 48 bytes]: 3 params @ offset 0x006bb3f6
==> 000001b1: <StoreToEnvironment>: <Reg8: 6, UInt8: 169, Reg8: 7>
==> 000001b5: <CreateClosure>: <Reg8: 7, Reg8: 6, function_id: 21631>  # Function: [#21631 getTitle of 62 bytes]: 3 params @ offset 0x006bb426
==> 000001ba: <StoreToEnvironment>: <Reg8: 6, UInt8: 170, Reg8: 7>
==> 000001be: <CreateClosure>: <Reg8: 7, Reg8: 6, function_id: 21632>  # Function: [#21632 postProcessStudyRecording of 32 bytes]: 11 params @ offset 0x006bb464
==> 000001c3: <StoreToEnvironment>: <Reg8: 6, UInt8: 171, Reg8: 7>
==> 000001c7: <CreateClosure>: <Reg8: 7, Reg8: 6, function_id: 21633>  # Function: [#21633 getWatchBadState of 161 bytes]: 2 params @ offset 0x006bb484
==> 000001cc: <StoreToEnvironment>: <Reg8: 6, UInt8: 172, Reg8: 7>
==> 000001d0: <CreateClosure>: <Reg8: 7, Reg8: 6, function_id: 21634>  # Function: [#21634 CounterButton of 494 bytes]: 2 params @ offset 0x006bb525
==> 000001d5: <StoreToEnvironment>: <Reg8: 6, UInt8: 174, Reg8: 7>
==> 000001d9: <CreateClosure>: <Reg8: 7, Reg8: 6, function_id: 21635>  # Function: [#21635 allowToRecord of 108 bytes]: 2 params @ offset 0x006bb713
==> 000001de: <StoreToEnvironment>: <Reg8: 6, UInt8: 175, Reg8: 7>
==> 000001e2: <GetGlobalObject>: <Reg8: 7>
==> 000001e4: <TryGetById>: <Reg8: 13, Reg8: 7, UInt8: 0, string_id: 41>  # String: 'Object' (Identifier)
==> 000001ea: <GetByIdShort>: <Reg8: 12, Reg8: 13, UInt8: 1, string_id: 34>  # String: 'defineProperty' (Identifier)
==> 000001ef: <LoadConstString>: <Reg8: 11, string_id: 33>  # String: '__esModule' (Identifier)
==> 000001f3: <NewObjectWithBuffer>: <Reg8: 10, UInt16: 26, UInt16: 5021>  # Object: {'value': true}
==> 000001f9: <Call4>: <Reg8: 10, Reg8: 12, Reg8: 13, Reg8: 8, Reg8: 11, Reg8: 10>
==> 00000200: <TryGetById>: <Reg8: 13, Reg8: 7, UInt8: 0, string_id: 41>  # String: 'Object' (Identifier)
==> 00000206: <GetByIdShort>: <Reg8: 12, Reg8: 13, UInt8: 1, string_id: 34>  # String: 'defineProperty' (Identifier)
==> 0000020b: <NewObjectWithBuffer>: <Reg8: 11, UInt16: 27, UInt16: 46561>  # Object: {'enumerable': true, 'get': null}
==> 00000211: <CreateClosure>: <Reg8: 10, Reg8: 6, function_id: 21636>  # Function: [#21636 get of 9 bytes]: 1 params @ offset 0x0058de95
==> 00000216: <PutOwnBySlotIdx>: <Reg8: 11, Reg8: 10, UInt8: 1>
==> 0000021a: <LoadConstString>: <Reg8: 10, string_id: 88>  # String: 'default' (Identifier)
==> 0000021e: <Call4>: <Reg8: 10, Reg8: 12, Reg8: 13, Reg8: 8, Reg8: 10, Reg8: 11>
==> 00000225: <TryGetById>: <Reg8: 13, Reg8: 7, UInt8: 0, string_id: 41>  # String: 'Object' (Identifier)
==> 0000022b: <GetByIdShort>: <Reg8: 12, Reg8: 13, UInt8: 1, string_id: 34>  # String: 'defineProperty' (Identifier)
==> 00000230: <NewObjectWithBuffer>: <Reg8: 11, UInt16: 27, UInt16: 46561>  # Object: {'enumerable': true, 'get': null}
==> 00000236: <CreateClosure>: <Reg8: 10, Reg8: 6, function_id: 21637>  # Function: [#21637 get of 9 bytes]: 1 params @ offset 0x0050ae00
==> 0000023b: <PutOwnBySlotIdx>: <Reg8: 11, Reg8: 10, UInt8: 1>
==> 0000023f: <LoadConstString>: <Reg8: 10, string_id: 55116>  # String: 'recordingRef' (Identifier)
==> 00000243: <Call4>: <Reg8: 10, Reg8: 12, Reg8: 13, Reg8: 8, Reg8: 10, Reg8: 11>
==> 0000024a: <PutByIdStrict>: <Reg8: 8, Reg8: 9, UInt8: 0, string_id: 60635>  # String: 'transformData' (Identifier)
==> 00000250: <PutByIdStrict>: <Reg8: 8, Reg8: 5, UInt8: 1, string_id: 55889>  # String: 'standardiseData' (Identifier)
==> 00000256: <GetByIndex>: <Reg8: 5, Reg8: 14, UInt8: 0>
==> 0000025a: <Call2>: <Reg8: 9, Reg8: 15, Reg8: 2, Reg8: 5>
==> 0000025f: <JmpFalse>: <Addr8: 14, Reg8: 9>  # Address: 0000026d
==> 00000262: <GetByIdShort>: <Reg8: 8, Reg8: 9, UInt8: 2, string_id: 33>  # String: '__esModule' (Identifier)
==> 00000267: <Mov>: <Reg8: 5, Reg8: 9>
==> 0000026a: <JmpTrue>: <Addr8: 16, Reg8: 8>  # Address: 0000027a
==> 0000026d: <NewObjectWithBuffer>: <Reg8: 8, UInt16: 25, UInt16: 12859>  # Object: {'default': null}
==> 00000273: <PutOwnBySlotIdx>: <Reg8: 8, Reg8: 9, UInt8: 0>
==> 00000277: <Mov>: <Reg8: 5, Reg8: 8>
==> 0000027a: <StoreToEnvironment>: <Reg8: 6, UInt8: 0, Reg8: 5>
==> 0000027e: <GetByIndex>: <Reg8: 5, Reg8: 14, UInt8: 1>
==> 00000282: <Call2>: <Reg8: 9, Reg8: 15, Reg8: 2, Reg8: 5>
==> 00000287: <JmpFalse>: <Addr8: 14, Reg8: 9>  # Address: 00000295
==> 0000028a: <GetByIdShort>: <Reg8: 8, Reg8: 9, UInt8: 2, string_id: 33>  # String: '__esModule' (Identifier)
==> 0000028f: <Mov>: <Reg8: 5, Reg8: 9>
==> 00000292: <JmpTrue>: <Addr8: 16, Reg8: 8>  # Address: 000002a2
==> 00000295: <NewObjectWithBuffer>: <Reg8: 8, UInt16: 25, UInt16: 12859>  # Object: {'default': null}
==> 0000029b: <PutOwnBySlotIdx>: <Reg8: 8, Reg8: 9, UInt8: 0>
==> 0000029f: <Mov>: <Reg8: 5, Reg8: 8>
==> 000002a2: <StoreToEnvironment>: <Reg8: 6, UInt8: 1, Reg8: 5>
==> 000002a6: <GetByIndex>: <Reg8: 5, Reg8: 14, UInt8: 2>
==> 000002aa: <Call2>: <Reg8: 9, Reg8: 15, Reg8: 2, Reg8: 5>
==> 000002af: <JmpFalse>: <Addr8: 14, Reg8: 9>  # Address: 000002bd
==> 000002b2: <GetByIdShort>: <Reg8: 8, Reg8: 9, UInt8: 2, string_id: 33>  # String: '__esModule' (Identifier)
==> 000002b7: <Mov>: <Reg8: 5, Reg8: 9>
==> 000002ba: <JmpTrue>: <Addr8: 16, Reg8: 8>  # Address: 000002ca
==> 000002bd: <NewObjectWithBuffer>: <Reg8: 8, UInt16: 25, UInt16: 12859>  # Object: {'default': null}
==> 000002c3: <PutOwnBySlotIdx>: <Reg8: 8, Reg8: 9, UInt8: 0>
==> 000002c7: <Mov>: <Reg8: 5, Reg8: 8>
==> 000002ca: <StoreToEnvironment>: <Reg8: 6, UInt8: 2, Reg8: 5>
==> 000002ce: <GetByIndex>: <Reg8: 5, Reg8: 14, UInt8: 3>
==> 000002d2: <Call2>: <Reg8: 5, Reg8: 15, Reg8: 2, Reg8: 5>
==> 000002d7: <StoreToEnvironment>: <Reg8: 6, UInt8: 3, Reg8: 5>
==> 000002db: <GetByIndex>: <Reg8: 5, Reg8: 14, UInt8: 4>
==> 000002df: <Call2>: <Reg8: 9, Reg8: 15, Reg8: 2, Reg8: 5>
==> 000002e4: <CreateFunctionEnvironment>: <Reg8: 10, UInt8: 2>
==> 000002e7: <StoreToEnvironment>: <Reg8: 10, UInt8: 0, Reg8: 9>
==> 000002eb: <StoreNPToEnvironment>: <Reg8: 10, UInt8: 1, Reg8: 2>
==> 000002ef: <JmpFalse>: <Addr8: 14, Reg8: 9>  # Address: 000002fd
==> 000002f2: <GetByIdShort>: <Reg8: 8, Reg8: 9, UInt8: 2, string_id: 33>  # String: '__esModule' (Identifier)
==> 000002f7: <Mov>: <Reg8: 5, Reg8: 9>
==> 000002fa: <JmpTrue>: <Addr8: 52, Reg8: 8>  # Address: 0000032e
==> 000002fd: <NewObject>: <Reg8: 8>
==> 000002ff: <StoreToEnvironment>: <Reg8: 10, UInt8: 1, Reg8: 8>
==> 00000303: <JmpFalse>: <Addr8: 34, Reg8: 9>  # Address: 00000325
==> 00000306: <TryGetById>: <Reg8: 12, Reg8: 7, UInt8: 0, string_id: 41>  # String: 'Object' (Identifier)
==> 0000030c: <GetByIdShort>: <Reg8: 11, Reg8: 12, UInt8: 3, string_id: 171>  # String: 'keys' (Identifier)
==> 00000311: <Call2>: <Reg8: 12, Reg8: 11, Reg8: 12, Reg8: 9>
==> 00000316: <GetByIdShort>: <Reg8: 11, Reg8: 12, UInt8: 4, string_id: 157>  # String: 'forEach' (Identifier)
==> 0000031b: <CreateClosure>: <Reg8: 10, Reg8: 10, function_id: 30316>  # Function: [#30316  of 100 bytes]: 2 params @ offset 0x007ea275
==> 00000320: <Call2>: <Reg8: 10, Reg8: 11, Reg8: 12, Reg8: 10>
==> 00000325: <PutByIdStrict>: <Reg8: 8, Reg8: 9, UInt8: 2, string_id: 88>  # String: 'default' (Identifier)
==> 0000032b: <Mov>: <Reg8: 5, Reg8: 8>
==> 0000032e: <StoreToEnvironment>: <Reg8: 6, UInt8: 4, Reg8: 5>
==> 00000332: <GetByIndex>: <Reg8: 5, Reg8: 14, UInt8: 5>
==> 00000336: <Call2>: <Reg8: 9, Reg8: 15, Reg8: 2, Reg8: 5>
==> 0000033b: <CreateFunctionEnvironment>: <Reg8: 10, UInt8: 2>
==> 0000033e: <StoreToEnvironment>: <Reg8: 10, UInt8: 0, Reg8: 9>
==> 00000342: <StoreNPToEnvironment>: <Reg8: 10, UInt8: 1, Reg8: 2>
==> 00000346: <JmpFalse>: <Addr8: 14, Reg8: 9>  # Address: 00000354
==> 00000349: <GetByIdShort>: <Reg8: 8, Reg8: 9, UInt8: 2, string_id: 33>  # String: '__esModule' (Identifier)
==> 0000034e: <Mov>: <Reg8: 5, Reg8: 9>
==> 00000351: <JmpTrue>: <Addr8: 52, Reg8: 8>  # Address: 00000385
==> 00000354: <NewObject>: <Reg8: 8>
==> 00000356: <StoreToEnvironment>: <Reg8: 10, UInt8: 1, Reg8: 8>
==> 0000035a: <JmpFalse>: <Addr8: 34, Reg8: 9>  # Address: 0000037c
==> 0000035d: <TryGetById>: <Reg8: 12, Reg8: 7, UInt8: 0, string_id: 41>  # String: 'Object' (Identifier)
==> 00000363: <GetByIdShort>: <Reg8: 11, Reg8: 12, UInt8: 3, string_id: 171>  # String: 'keys' (Identifier)
==> 00000368: <Call2>: <Reg8: 12, Reg8: 11, Reg8: 12, Reg8: 9>
==> 0000036d: <GetByIdShort>: <Reg8: 11, Reg8: 12, UInt8: 4, string_id: 157>  # String: 'forEach' (Identifier)
==> 00000372: <CreateClosure>: <Reg8: 10, Reg8: 10, function_id: 30316>  # Function: [#30316  of 100 bytes]: 2 params @ offset 0x007ea275
==> 00000377: <Call2>: <Reg8: 10, Reg8: 11, Reg8: 12, Reg8: 10>
==> 0000037c: <PutByIdStrict>: <Reg8: 8, Reg8: 9, UInt8: 2, string_id: 88>  # String: 'default' (Identifier)
==> 00000382: <Mov>: <Reg8: 5, Reg8: 8>
==> 00000385: <StoreToEnvironment>: <Reg8: 6, UInt8: 5, Reg8: 5>
==> 00000389: <GetByIndex>: <Reg8: 5, Reg8: 14, UInt8: 6>
==> 0000038d: <Call2>: <Reg8: 9, Reg8: 15, Reg8: 2, Reg8: 5>
==> 00000392: <CreateFunctionEnvironment>: <Reg8: 10, UInt8: 2>
==> 00000395: <StoreToEnvironment>: <Reg8: 10, UInt8: 0, Reg8: 9>
==> 00000399: <StoreNPToEnvironment>: <Reg8: 10, UInt8: 1, Reg8: 2>
==> 0000039d: <JmpFalse>: <Addr8: 14, Reg8: 9>  # Address: 000003ab
==> 000003a0: <GetByIdShort>: <Reg8: 8, Reg8: 9, UInt8: 2, string_id: 33>  # String: '__esModule' (Identifier)
==> 000003a5: <Mov>: <Reg8: 5, Reg8: 9>
==> 000003a8: <JmpTrue>: <Addr8: 52, Reg8: 8>  # Address: 000003dc
==> 000003ab: <NewObject>: <Reg8: 8>
==> 000003ad: <StoreToEnvironment>: <Reg8: 10, UInt8: 1, Reg8: 8>
==> 000003b1: <JmpFalse>: <Addr8: 34, Reg8: 9>  # Address: 000003d3
==> 000003b4: <TryGetById>: <Reg8: 12, Reg8: 7, UInt8: 0, string_id: 41>  # String: 'Object' (Identifier)
==> 000003ba: <GetByIdShort>: <Reg8: 11, Reg8: 12, UInt8: 3, string_id: 171>  # String: 'keys' (Identifier)
==> 000003bf: <Call2>: <Reg8: 12, Reg8: 11, Reg8: 12, Reg8: 9>
==> 000003c4: <GetByIdShort>: <Reg8: 11, Reg8: 12, UInt8: 4, string_id: 157>  # String: 'forEach' (Identifier)
==> 000003c9: <CreateClosure>: <Reg8: 10, Reg8: 10, function_id: 30316>  # Function: [#30316  of 100 bytes]: 2 params @ offset 0x007ea275
==> 000003ce: <Call2>: <Reg8: 10, Reg8: 11, Reg8: 12, Reg8: 10>
==> 000003d3: <PutByIdStrict>: <Reg8: 8, Reg8: 9, UInt8: 2, string_id: 88>  # String: 'default' (Identifier)
==> 000003d9: <Mov>: <Reg8: 5, Reg8: 8>
==> 000003dc: <StoreToEnvironment>: <Reg8: 6, UInt8: 6, Reg8: 5>
==> 000003e0: <GetByIndex>: <Reg8: 5, Reg8: 14, UInt8: 7>
==> 000003e4: <Call2>: <Reg8: 9, Reg8: 15, Reg8: 2, Reg8: 5>
==> 000003e9: <CreateFunctionEnvironment>: <Reg8: 10, UInt8: 2>
==> 000003ec: <StoreToEnvironment>: <Reg8: 10, UInt8: 0, Reg8: 9>
==> 000003f0: <StoreNPToEnvironment>: <Reg8: 10, UInt8: 1, Reg8: 2>
==> 000003f4: <JmpFalse>: <Addr8: 14, Reg8: 9>  # Address: 00000402
==> 000003f7: <GetByIdShort>: <Reg8: 8, Reg8: 9, UInt8: 2, string_id: 33>  # String: '__esModule' (Identifier)
==> 000003fc: <Mov>: <Reg8: 5, Reg8: 9>
==> 000003ff: <JmpTrue>: <Addr8: 52, Reg8: 8>  # Address: 00000433
==> 00000402: <NewObject>: <Reg8: 8>
==> 00000404: <StoreToEnvironment>: <Reg8: 10, UInt8: 1, Reg8: 8>
==> 00000408: <JmpFalse>: <Addr8: 34, Reg8: 9>  # Address: 0000042a
==> 0000040b: <TryGetById>: <Reg8: 12, Reg8: 7, UInt8: 0, string_id: 41>  # String: 'Object' (Identifier)
==> 00000411: <GetByIdShort>: <Reg8: 11, Reg8: 12, UInt8: 3, string_id: 171>  # String: 'keys' (Identifier)
==> 00000416: <Call2>: <Reg8: 12, Reg8: 11, Reg8: 12, Reg8: 9>
==> 0000041b: <GetByIdShort>: <Reg8: 11, Reg8: 12, UInt8: 4, string_id: 157>  # String: 'forEach' (Identifier)
==> 00000420: <CreateClosure>: <Reg8: 10, Reg8: 10, function_id: 30316>  # Function: [#30316  of 100 bytes]: 2 params @ offset 0x007ea275
==> 00000425: <Call2>: <Reg8: 10, Reg8: 11, Reg8: 12, Reg8: 10>
==> 0000042a: <PutByIdStrict>: <Reg8: 8, Reg8: 9, UInt8: 2, string_id: 88>  # String: 'default' (Identifier)
==> 00000430: <Mov>: <Reg8: 5, Reg8: 8>
==> 00000433: <StoreToEnvironment>: <Reg8: 6, UInt8: 7, Reg8: 5>
==> 00000437: <GetByIndex>: <Reg8: 5, Reg8: 14, UInt8: 8>
==> 0000043b: <Call2>: <Reg8: 5, Reg8: 15, Reg8: 2, Reg8: 5>
==> 00000440: <StoreToEnvironment>: <Reg8: 6, UInt8: 8, Reg8: 5>
==> 00000444: <GetByIndex>: <Reg8: 5, Reg8: 14, UInt8: 9>
==> 00000448: <Call2>: <Reg8: 5, Reg8: 15, Reg8: 2, Reg8: 5>
==> 0000044d: <StoreToEnvironment>: <Reg8: 6, UInt8: 9, Reg8: 5>
==> 00000451: <GetByIndex>: <Reg8: 5, Reg8: 14, UInt8: 10>
==> 00000455: <Call2>: <Reg8: 9, Reg8: 15, Reg8: 2, Reg8: 5>
==> 0000045a: <CreateFunctionEnvironment>: <Reg8: 10, UInt8: 2>
==> 0000045d: <StoreToEnvironment>: <Reg8: 10, UInt8: 0, Reg8: 9>
==> 00000461: <StoreNPToEnvironment>: <Reg8: 10, UInt8: 1, Reg8: 2>
==> 00000465: <JmpFalse>: <Addr8: 14, Reg8: 9>  # Address: 00000473
==> 00000468: <GetByIdShort>: <Reg8: 8, Reg8: 9, UInt8: 2, string_id: 33>  # String: '__esModule' (Identifier)
==> 0000046d: <Mov>: <Reg8: 5, Reg8: 9>
==> 00000470: <JmpTrue>: <Addr8: 52, Reg8: 8>  # Address: 000004a4
==> 00000473: <NewObject>: <Reg8: 8>
==> 00000475: <StoreToEnvironment>: <Reg8: 10, UInt8: 1, Reg8: 8>
==> 00000479: <JmpFalse>: <Addr8: 34, Reg8: 9>  # Address: 0000049b
==> 0000047c: <TryGetById>: <Reg8: 12, Reg8: 7, UInt8: 0, string_id: 41>  # String: 'Object' (Identifier)
==> 00000482: <GetByIdShort>: <Reg8: 11, Reg8: 12, UInt8: 3, string_id: 171>  # String: 'keys' (Identifier)
==> 00000487: <Call2>: <Reg8: 12, Reg8: 11, Reg8: 12, Reg8: 9>
==> 0000048c: <GetByIdShort>: <Reg8: 11, Reg8: 12, UInt8: 4, string_id: 157>  # String: 'forEach' (Identifier)
==> 00000491: <CreateClosure>: <Reg8: 10, Reg8: 10, function_id: 30316>  # Function: [#30316  of 100 bytes]: 2 params @ offset 0x007ea275
==> 00000496: <Call2>: <Reg8: 10, Reg8: 11, Reg8: 12, Reg8: 10>
==> 0000049b: <PutByIdStrict>: <Reg8: 8, Reg8: 9, UInt8: 2, string_id: 88>  # String: 'default' (Identifier)
==> 000004a1: <Mov>: <Reg8: 5, Reg8: 8>
==> 000004a4: <StoreToEnvironment>: <Reg8: 6, UInt8: 10, Reg8: 5>
==> 000004a8: <GetByIndex>: <Reg8: 5, Reg8: 14, UInt8: 11>
==> 000004ac: <Call2>: <Reg8: 8, Reg8: 15, Reg8: 2, Reg8: 5>
==> 000004b1: <CreateFunctionEnvironment>: <Reg8: 9, UInt8: 2>
==> 000004b4: <StoreToEnvironment>: <Reg8: 9, UInt8: 0, Reg8: 8>
==> 000004b8: <StoreNPToEnvironment>: <Reg8: 9, UInt8: 1, Reg8: 2>
==> 000004bc: <JmpFalse>: <Addr8: 14, Reg8: 8>  # Address: 000004ca
==> 000004bf: <GetByIdShort>: <Reg8: 5, Reg8: 8, UInt8: 2, string_id: 33>  # String: '__esModule' (Identifier)
==> 000004c4: <Mov>: <Reg8: 12, Reg8: 8>
==> 000004c7: <JmpTrue>: <Addr8: 52, Reg8: 5>  # Address: 000004fb
==> 000004ca: <NewObject>: <Reg8: 5>
==> 000004cc: <StoreToEnvironment>: <Reg8: 9, UInt8: 1, Reg8: 5>
==> 000004d0: <JmpFalse>: <Addr8: 34, Reg8: 8>  # Address: 000004f2
==> 000004d3: <TryGetById>: <Reg8: 11, Reg8: 7, UInt8: 0, string_id: 41>  # String: 'Object' (Identifier)
==> 000004d9: <GetByIdShort>: <Reg8: 10, Reg8: 11, UInt8: 3, string_id: 171>  # String: 'keys' (Identifier)
==> 000004de: <Call2>: <Reg8: 11, Reg8: 10, Reg8: 11, Reg8: 8>
==> 000004e3: <GetByIdShort>: <Reg8: 10, Reg8: 11, UInt8: 4, string_id: 157>  # String: 'forEach' (Identifier)
==> 000004e8: <CreateClosure>: <Reg8: 9, Reg8: 9, function_id: 30316>  # Function: [#30316  of 100 bytes]: 2 params @ offset 0x007ea275
==> 000004ed: <Call2>: <Reg8: 9, Reg8: 10, Reg8: 11, Reg8: 9>
==> 000004f2: <PutByIdStrict>: <Reg8: 5, Reg8: 8, UInt8: 2, string_id: 88>  # String: 'default' (Identifier)
==> 000004f8: <Mov>: <Reg8: 12, Reg8: 5>
==> 000004fb: <StoreToEnvironment>: <Reg8: 6, UInt8: 11, Reg8: 12>
==> 000004ff: <GetByIndex>: <Reg8: 5, Reg8: 14, UInt8: 12>
==> 00000503: <Call2>: <Reg8: 5, Reg8: 15, Reg8: 2, Reg8: 5>
==> 00000508: <StoreToEnvironment>: <Reg8: 6, UInt8: 12, Reg8: 5>
==> 0000050c: <GetByIndex>: <Reg8: 5, Reg8: 14, UInt8: 13>
==> 00000510: <Call2>: <Reg8: 5, Reg8: 15, Reg8: 2, Reg8: 5>
==> 00000515: <StoreToEnvironment>: <Reg8: 6, UInt8: 13, Reg8: 5>
==> 00000519: <GetByIndex>: <Reg8: 8, Reg8: 14, UInt8: 14>
==> 0000051d: <Call2>: <Reg8: 8, Reg8: 15, Reg8: 2, Reg8: 8>
==> 00000522: <StoreToEnvironment>: <Reg8: 6, UInt8: 14, Reg8: 8>
==> 00000526: <GetByIndex>: <Reg8: 8, Reg8: 14, UInt8: 15>
==> 0000052a: <Call2>: <Reg8: 8, Reg8: 15, Reg8: 2, Reg8: 8>
==> 0000052f: <StoreToEnvironment>: <Reg8: 6, UInt8: 15, Reg8: 8>
==> 00000533: <GetByIndex>: <Reg8: 8, Reg8: 14, UInt8: 16>
==> 00000537: <Call2>: <Reg8: 8, Reg8: 15, Reg8: 2, Reg8: 8>
==> 0000053c: <StoreToEnvironment>: <Reg8: 6, UInt8: 16, Reg8: 8>
==> 00000540: <GetByIndex>: <Reg8: 8, Reg8: 14, UInt8: 17>
==> 00000544: <Call2>: <Reg8: 8, Reg8: 15, Reg8: 2, Reg8: 8>
==> 00000549: <StoreToEnvironment>: <Reg8: 6, UInt8: 17, Reg8: 8>
==> 0000054d: <GetByIndex>: <Reg8: 8, Reg8: 14, UInt8: 18>
==> 00000551: <Call2>: <Reg8: 8, Reg8: 15, Reg8: 2, Reg8: 8>
==> 00000556: <StoreToEnvironment>: <Reg8: 6, UInt8: 18, Reg8: 8>
==> 0000055a: <GetByIndex>: <Reg8: 8, Reg8: 14, UInt8: 19>
==> 0000055e: <Call2>: <Reg8: 10, Reg8: 15, Reg8: 2, Reg8: 8>
==> 00000563: <JmpFalse>: <Addr8: 14, Reg8: 10>  # Address: 00000571
==> 00000566: <GetByIdShort>: <Reg8: 9, Reg8: 10, UInt8: 2, string_id: 33>  # String: '__esModule' (Identifier)
==> 0000056b: <Mov>: <Reg8: 8, Reg8: 10>
==> 0000056e: <JmpTrue>: <Addr8: 16, Reg8: 9>  # Address: 0000057e
==> 00000571: <NewObjectWithBuffer>: <Reg8: 9, UInt16: 25, UInt16: 12859>  # Object: {'default': null}
==> 00000577: <PutOwnBySlotIdx>: <Reg8: 9, Reg8: 10, UInt8: 0>
==> 0000057b: <Mov>: <Reg8: 8, Reg8: 9>
==> 0000057e: <StoreToEnvironment>: <Reg8: 6, UInt8: 19, Reg8: 8>
==> 00000582: <GetByIndex>: <Reg8: 9, Reg8: 14, UInt8: 20>
==> 00000586: <Call2>: <Reg8: 9, Reg8: 15, Reg8: 2, Reg8: 9>
==> 0000058b: <StoreToEnvironment>: <Reg8: 6, UInt8: 20, Reg8: 9>
==> 0000058f: <GetByIndex>: <Reg8: 9, Reg8: 14, UInt8: 21>
==> 00000593: <Call2>: <Reg8: 10, Reg8: 15, Reg8: 2, Reg8: 9>
==> 00000598: <StoreToEnvironment>: <Reg8: 6, UInt8: 21, Reg8: 10>
==> 0000059c: <JmpFalse>: <Addr8: 14, Reg8: 10>  # Address: 000005aa
==> 0000059f: <GetByIdShort>: <Reg8: 9, Reg8: 10, UInt8: 2, string_id: 33>  # String: '__esModule' (Identifier)
==> 000005a4: <Mov>: <Reg8: 13, Reg8: 10>
==> 000005a7: <JmpTrue>: <Addr8: 16, Reg8: 9>  # Address: 000005b7
==> 000005aa: <NewObjectWithBuffer>: <Reg8: 9, UInt16: 25, UInt16: 12859>  # Object: {'default': null}
==> 000005b0: <PutOwnBySlotIdx>: <Reg8: 9, Reg8: 10, UInt8: 0>
==> 000005b4: <Mov>: <Reg8: 13, Reg8: 9>
==> 000005b7: <StoreToEnvironment>: <Reg8: 6, UInt8: 22, Reg8: 13>
==> 000005bb: <GetByIndex>: <Reg8: 9, Reg8: 14, UInt8: 22>
==> 000005bf: <Call2>: <Reg8: 11, Reg8: 15, Reg8: 2, Reg8: 9>
==> 000005c4: <JmpFalse>: <Addr8: 14, Reg8: 11>  # Address: 000005d2
==> 000005c7: <GetByIdShort>: <Reg8: 10, Reg8: 11, UInt8: 2, string_id: 33>  # String: '__esModule' (Identifier)
==> 000005cc: <Mov>: <Reg8: 9, Reg8: 11>
==> 000005cf: <JmpTrue>: <Addr8: 16, Reg8: 10>  # Address: 000005df
==> 000005d2: <NewObjectWithBuffer>: <Reg8: 10, UInt16: 25, UInt16: 12859>  # Object: {'default': null}
==> 000005d8: <PutOwnBySlotIdx>: <Reg8: 10, Reg8: 11, UInt8: 0>
==> 000005dc: <Mov>: <Reg8: 9, Reg8: 10>
==> 000005df: <StoreToEnvironment>: <Reg8: 6, UInt8: 23, Reg8: 9>
==> 000005e3: <GetByIndex>: <Reg8: 9, Reg8: 14, UInt8: 23>
==> 000005e7: <Call2>: <Reg8: 9, Reg8: 15, Reg8: 2, Reg8: 9>
==> 000005ec: <StoreToEnvironment>: <Reg8: 6, UInt8: 24, Reg8: 9>
==> 000005f0: <GetByIndex>: <Reg8: 10, Reg8: 14, UInt8: 24>
==> 000005f4: <Call2>: <Reg8: 10, Reg8: 15, Reg8: 2, Reg8: 10>
==> 000005f9: <StoreToEnvironment>: <Reg8: 6, UInt8: 25, Reg8: 10>
==> 000005fd: <GetByIndex>: <Reg8: 10, Reg8: 14, UInt8: 25>
==> 00000601: <Call2>: <Reg8: 10, Reg8: 15, Reg8: 2, Reg8: 10>
==> 00000606: <StoreToEnvironment>: <Reg8: 6, UInt8: 26, Reg8: 10>
==> 0000060a: <GetByIndex>: <Reg8: 10, Reg8: 14, UInt8: 26>
==> 0000060e: <Call2>: <Reg8: 16, Reg8: 15, Reg8: 2, Reg8: 10>
==> 00000613: <JmpFalse>: <Addr8: 14, Reg8: 16>  # Address: 00000621
==> 00000616: <GetByIdShort>: <Reg8: 11, Reg8: 16, UInt8: 2, string_id: 33>  # String: '__esModule' (Identifier)
==> 0000061b: <Mov>: <Reg8: 10, Reg8: 16>
==> 0000061e: <JmpTrue>: <Addr8: 16, Reg8: 11>  # Address: 0000062e
==> 00000621: <NewObjectWithBuffer>: <Reg8: 11, UInt16: 25, UInt16: 12859>  # Object: {'default': null}
==> 00000627: <PutOwnBySlotIdx>: <Reg8: 11, Reg8: 16, UInt8: 0>
==> 0000062b: <Mov>: <Reg8: 10, Reg8: 11>
==> 0000062e: <StoreToEnvironment>: <Reg8: 6, UInt8: 27, Reg8: 10>
==> 00000632: <GetByIndex>: <Reg8: 10, Reg8: 14, UInt8: 27>
==> 00000636: <Call2>: <Reg8: 10, Reg8: 15, Reg8: 2, Reg8: 10>
==> 0000063b: <StoreToEnvironment>: <Reg8: 6, UInt8: 28, Reg8: 10>
==> 0000063f: <GetByIndex>: <Reg8: 10, Reg8: 14, UInt8: 28>
==> 00000643: <Call2>: <Reg8: 10, Reg8: 15, Reg8: 2, Reg8: 10>
==> 00000648: <StoreToEnvironment>: <Reg8: 6, UInt8: 29, Reg8: 10>
==> 0000064c: <GetByIndex>: <Reg8: 10, Reg8: 14, UInt8: 29>
==> 00000650: <Call2>: <Reg8: 10, Reg8: 15, Reg8: 2, Reg8: 10>
==> 00000655: <StoreToEnvironment>: <Reg8: 6, UInt8: 30, Reg8: 10>
==> 00000659: <GetByIndex>: <Reg8: 10, Reg8: 14, UInt8: 30>
==> 0000065d: <Call2>: <Reg8: 10, Reg8: 15, Reg8: 2, Reg8: 10>
==> 00000662: <StoreToEnvironment>: <Reg8: 6, UInt8: 31, Reg8: 10>
==> 00000666: <GetByIndex>: <Reg8: 10, Reg8: 14, UInt8: 31>
==> 0000066a: <Call2>: <Reg8: 10, Reg8: 15, Reg8: 2, Reg8: 10>
==> 0000066f: <StoreToEnvironment>: <Reg8: 6, UInt8: 32, Reg8: 10>
==> 00000673: <GetByIndex>: <Reg8: 10, Reg8: 14, UInt8: 32>
==> 00000677: <Call2>: <Reg8: 16, Reg8: 15, Reg8: 2, Reg8: 10>
==> 0000067c: <JmpFalse>: <Addr8: 14, Reg8: 16>  # Address: 0000068a
==> 0000067f: <GetByIdShort>: <Reg8: 11, Reg8: 16, UInt8: 2, string_id: 33>  # String: '__esModule' (Identifier)
==> 00000684: <Mov>: <Reg8: 10, Reg8: 16>
==> 00000687: <JmpTrue>: <Addr8: 16, Reg8: 11>  # Address: 00000697
==> 0000068a: <NewObjectWithBuffer>: <Reg8: 11, UInt16: 25, UInt16: 12859>  # Object: {'default': null}
==> 00000690: <PutOwnBySlotIdx>: <Reg8: 11, Reg8: 16, UInt8: 0>
==> 00000694: <Mov>: <Reg8: 10, Reg8: 11>
==> 00000697: <CreateClosure>: <Reg8: 11, Reg8: 6, function_id: 21589>  # Function: [#21589 ItemInternal of 1883 bytes]: 2 params @ offset 0x006b6251
==> 0000069c: <StoreToEnvironment>: <Reg8: 6, UInt8: 33, Reg8: 10>
==> 000006a0: <GetByIndex>: <Reg8: 16, Reg8: 14, UInt8: 33>
==> 000006a4: <Call2>: <Reg8: 16, Reg8: 15, Reg8: 2, Reg8: 16>
==> 000006a9: <StoreToEnvironment>: <Reg8: 6, UInt8: 34, Reg8: 16>
==> 000006ad: <GetByIndex>: <Reg8: 16, Reg8: 14, UInt8: 34>
==> 000006b1: <Call2>: <Reg8: 16, Reg8: 15, Reg8: 2, Reg8: 16>
==> 000006b6: <StoreToEnvironment>: <Reg8: 6, UInt8: 35, Reg8: 16>
==> 000006ba: <GetByIndex>: <Reg8: 16, Reg8: 14, UInt8: 35>
==> 000006be: <Call2>: <Reg8: 16, Reg8: 15, Reg8: 2, Reg8: 16>
==> 000006c3: <StoreToEnvironment>: <Reg8: 6, UInt8: 36, Reg8: 16>
==> 000006c7: <GetByIndex>: <Reg8: 16, Reg8: 14, UInt8: 36>
==> 000006cb: <Call2>: <Reg8: 16, Reg8: 15, Reg8: 2, Reg8: 16>
==> 000006d0: <StoreToEnvironment>: <Reg8: 6, UInt8: 37, Reg8: 16>
==> 000006d4: <GetByIndex>: <Reg8: 16, Reg8: 14, UInt8: 37>
==> 000006d8: <Call2>: <Reg8: 16, Reg8: 15, Reg8: 2, Reg8: 16>
==> 000006dd: <StoreToEnvironment>: <Reg8: 6, UInt8: 38, Reg8: 16>
==> 000006e1: <GetByIndex>: <Reg8: 16, Reg8: 14, UInt8: 38>
==> 000006e5: <Call2>: <Reg8: 16, Reg8: 15, Reg8: 2, Reg8: 16>
==> 000006ea: <StoreToEnvironment>: <Reg8: 6, UInt8: 39, Reg8: 16>
==> 000006ee: <GetByIndex>: <Reg8: 16, Reg8: 14, UInt8: 39>
==> 000006f2: <Call2>: <Reg8: 16, Reg8: 15, Reg8: 2, Reg8: 16>
==> 000006f7: <StoreToEnvironment>: <Reg8: 6, UInt8: 40, Reg8: 16>
==> 000006fb: <GetByIndex>: <Reg8: 16, Reg8: 14, UInt8: 40>
==> 000006ff: <Call2>: <Reg8: 16, Reg8: 15, Reg8: 2, Reg8: 16>
==> 00000704: <StoreToEnvironment>: <Reg8: 6, UInt8: 41, Reg8: 16>
==> 00000708: <GetByIndex>: <Reg8: 16, Reg8: 14, UInt8: 41>
==> 0000070c: <Call2>: <Reg8: 16, Reg8: 15, Reg8: 2, Reg8: 16>
==> 00000711: <StoreToEnvironment>: <Reg8: 6, UInt8: 42, Reg8: 16>
==> 00000715: <GetByIndex>: <Reg8: 16, Reg8: 14, UInt8: 42>
==> 00000719: <Call2>: <Reg8: 16, Reg8: 15, Reg8: 2, Reg8: 16>
==> 0000071e: <StoreToEnvironment>: <Reg8: 6, UInt8: 43, Reg8: 16>
==> 00000722: <GetByIndex>: <Reg8: 16, Reg8: 14, UInt8: 43>
==> 00000726: <Call2>: <Reg8: 16, Reg8: 15, Reg8: 2, Reg8: 16>
==> 0000072b: <StoreToEnvironment>: <Reg8: 6, UInt8: 44, Reg8: 16>
==> 0000072f: <GetByIndex>: <Reg8: 16, Reg8: 14, UInt8: 44>
==> 00000733: <Call2>: <Reg8: 16, Reg8: 15, Reg8: 2, Reg8: 16>
==> 00000738: <StoreToEnvironment>: <Reg8: 6, UInt8: 45, Reg8: 16>
==> 0000073c: <GetByIndex>: <Reg8: 16, Reg8: 14, UInt8: 45>
==> 00000740: <Call2>: <Reg8: 16, Reg8: 15, Reg8: 2, Reg8: 16>
==> 00000745: <StoreToEnvironment>: <Reg8: 6, UInt8: 46, Reg8: 16>
==> 00000749: <GetByIndex>: <Reg8: 16, Reg8: 14, UInt8: 46>
==> 0000074d: <Call2>: <Reg8: 16, Reg8: 15, Reg8: 2, Reg8: 16>
==> 00000752: <StoreToEnvironment>: <Reg8: 6, UInt8: 47, Reg8: 16>
==> 00000756: <GetByIndex>: <Reg8: 16, Reg8: 14, UInt8: 47>
==> 0000075a: <Call2>: <Reg8: 16, Reg8: 15, Reg8: 2, Reg8: 16>
==> 0000075f: <StoreToEnvironment>: <Reg8: 6, UInt8: 48, Reg8: 16>
==> 00000763: <GetByIndex>: <Reg8: 16, Reg8: 14, UInt8: 48>
==> 00000767: <Call2>: <Reg8: 16, Reg8: 15, Reg8: 2, Reg8: 16>
==> 0000076c: <StoreToEnvironment>: <Reg8: 6, UInt8: 49, Reg8: 16>
==> 00000770: <GetByIndex>: <Reg8: 16, Reg8: 14, UInt8: 49>
==> 00000774: <Call2>: <Reg8: 16, Reg8: 15, Reg8: 2, Reg8: 16>
==> 00000779: <StoreToEnvironment>: <Reg8: 6, UInt8: 50, Reg8: 16>
==> 0000077d: <GetByIndex>: <Reg8: 16, Reg8: 14, UInt8: 50>
==> 00000781: <Call2>: <Reg8: 16, Reg8: 15, Reg8: 2, Reg8: 16>
==> 00000786: <StoreToEnvironment>: <Reg8: 6, UInt8: 51, Reg8: 16>
==> 0000078a: <GetByIndex>: <Reg8: 16, Reg8: 14, UInt8: 51>
==> 0000078e: <Call2>: <Reg8: 16, Reg8: 15, Reg8: 2, Reg8: 16>
==> 00000793: <StoreToEnvironment>: <Reg8: 6, UInt8: 52, Reg8: 16>
==> 00000797: <GetByIndex>: <Reg8: 16, Reg8: 14, UInt8: 52>
==> 0000079b: <Call2>: <Reg8: 16, Reg8: 15, Reg8: 2, Reg8: 16>
==> 000007a0: <StoreToEnvironment>: <Reg8: 6, UInt8: 53, Reg8: 16>
==> 000007a4: <GetByIndex>: <Reg8: 16, Reg8: 14, UInt8: 53>
==> 000007a8: <Call2>: <Reg8: 16, Reg8: 15, Reg8: 2, Reg8: 16>
==> 000007ad: <StoreToEnvironment>: <Reg8: 6, UInt8: 54, Reg8: 16>
==> 000007b1: <GetByIndex>: <Reg8: 16, Reg8: 14, UInt8: 54>
==> 000007b5: <Call2>: <Reg8: 16, Reg8: 15, Reg8: 2, Reg8: 16>
==> 000007ba: <StoreToEnvironment>: <Reg8: 6, UInt8: 55, Reg8: 16>
==> 000007be: <GetByIndex>: <Reg8: 16, Reg8: 14, UInt8: 55>
==> 000007c2: <Call2>: <Reg8: 16, Reg8: 15, Reg8: 2, Reg8: 16>
==> 000007c7: <StoreToEnvironment>: <Reg8: 6, UInt8: 56, Reg8: 16>
==> 000007cb: <GetByIndex>: <Reg8: 16, Reg8: 14, UInt8: 56>
==> 000007cf: <Call2>: <Reg8: 16, Reg8: 15, Reg8: 2, Reg8: 16>
==> 000007d4: <StoreToEnvironment>: <Reg8: 6, UInt8: 57, Reg8: 16>
==> 000007d8: <GetByIndex>: <Reg8: 16, Reg8: 14, UInt8: 57>
==> 000007dc: <Call2>: <Reg8: 16, Reg8: 15, Reg8: 2, Reg8: 16>
==> 000007e1: <StoreToEnvironment>: <Reg8: 6, UInt8: 58, Reg8: 16>
==> 000007e5: <GetByIndex>: <Reg8: 16, Reg8: 14, UInt8: 58>
==> 000007e9: <Call2>: <Reg8: 16, Reg8: 15, Reg8: 2, Reg8: 16>
==> 000007ee: <StoreToEnvironment>: <Reg8: 6, UInt8: 59, Reg8: 16>
==> 000007f2: <GetByIndex>: <Reg8: 16, Reg8: 14, UInt8: 59>
==> 000007f6: <Call2>: <Reg8: 16, Reg8: 15, Reg8: 2, Reg8: 16>
==> 000007fb: <StoreToEnvironment>: <Reg8: 6, UInt8: 60, Reg8: 16>
==> 000007ff: <GetByIndex>: <Reg8: 16, Reg8: 14, UInt8: 60>
==> 00000803: <Call2>: <Reg8: 16, Reg8: 15, Reg8: 2, Reg8: 16>
==> 00000808: <StoreToEnvironment>: <Reg8: 6, UInt8: 61, Reg8: 16>
==> 0000080c: <GetByIndex>: <Reg8: 16, Reg8: 14, UInt8: 61>
==> 00000810: <Call2>: <Reg8: 16, Reg8: 15, Reg8: 2, Reg8: 16>
==> 00000815: <StoreToEnvironment>: <Reg8: 6, UInt8: 62, Reg8: 16>
==> 00000819: <GetByIndex>: <Reg8: 16, Reg8: 14, UInt8: 62>
==> 0000081d: <Call2>: <Reg8: 16, Reg8: 15, Reg8: 2, Reg8: 16>
==> 00000822: <StoreToEnvironment>: <Reg8: 6, UInt8: 63, Reg8: 16>
==> 00000826: <GetByIndex>: <Reg8: 14, Reg8: 14, UInt8: 63>
==> 0000082a: <Call2>: <Reg8: 14, Reg8: 15, Reg8: 2, Reg8: 14>
==> 0000082f: <StoreToEnvironment>: <Reg8: 6, UInt8: 64, Reg8: 14>
==> 00000833: <GetByIdShort>: <Reg8: 14, Reg8: 13, UInt8: 5, string_id: 88>  # String: 'default' (Identifier)
==> 00000838: <GetById>: <Reg8: 13, Reg8: 14, UInt8: 6, string_id: 47958>  # String: 'createAnimatedComponent' (Identifier)
==> 0000083e: <GetById>: <Reg8: 9, Reg8: 9, UInt8: 7, string_id: 43709>  # String: 'Camera' (Identifier)
==> 00000844: <Call2>: <Reg8: 9, Reg8: 13, Reg8: 14, Reg8: 9>
==> 00000849: <StoreToEnvironment>: <Reg8: 6, UInt8: 65, Reg8: 9>
==> 0000084d: <NewObjectWithBuffer>: <Reg8: 9, UInt16: 1377, UInt16: 44166>  # Object: {'small': null, 'medium': null}
==> 00000853: <NewObjectWithBufferLong>: <Reg8: 13, UInt32: 57, UInt32: 148024>  # Object: {'width': 40, 'height': 40}
==> 0000085d: <PutOwnBySlotIdx>: <Reg8: 9, Reg8: 13, UInt8: 0>
==> 00000861: <NewObjectWithBufferLong>: <Reg8: 13, UInt32: 57, UInt32: 148034>  # Object: {'width': 175, 'height': 175}
==> 0000086b: <PutOwnBySlotIdx>: <Reg8: 9, Reg8: 13, UInt8: 1>
==> 0000086f: <StoreToEnvironment>: <Reg8: 6, UInt8: 66, Reg8: 9>
==> 00000873: <NewObjectWithBuffer>: <Reg8: 9, UInt16: 1378, UInt16: 5022>  # Object: {'isRecording': false}
==> 00000879: <StoreToEnvironment>: <Reg8: 6, UInt8: 67, Reg8: 9>
==> 0000087d: <NewObjectWithBuffer>: <Reg8: 9, UInt16: 1379, UInt16: 44166>  # Object: {'offsetNs': null, 'lastUpdated': null}
==> 00000883: <StoreToEnvironment>: <Reg8: 6, UInt8: 68, Reg8: 9>
==> 00000887: <GetByIdShort>: <Reg8: 8, Reg8: 8, UInt8: 5, string_id: 88>  # String: 'default' (Identifier)
==> 0000088c: <GetById>: <Reg8: 8, Reg8: 8, UInt8: 8, string_id: 42476>  # String: 'fs' (Identifier)
==> 00000892: <GetById>: <Reg8: 8, Reg8: 8, UInt8: 9, string_id: 44903>  # String: 'dirs' (Identifier)
==> 00000898: <GetById>: <Reg8: 8, Reg8: 8, UInt8: 10, string_id: 50462>  # String: 'DocumentDir' (Identifier)
==> 0000089e: <StoreToEnvironment>: <Reg8: 6, UInt8: 71, Reg8: 8>
==> 000008a2: <LoadConstFalse>: <Reg8: 4>
==> 000008a4: <StoreNPToEnvironment>: <Reg8: 6, UInt8: 73, Reg8: 4>
==> 000008a8: <LoadConstNull>: <Reg8: 3>
==> 000008aa: <StoreNPToEnvironment>: <Reg8: 6, UInt8: 74, Reg8: 3>
==> 000008ae: <StoreNPToEnvironment>: <Reg8: 6, UInt8: 75, Reg8: 3>
==> 000008b2: <StoreNPToEnvironment>: <Reg8: 6, UInt8: 76, Reg8: 4>
==> 000008b6: <StoreNPToEnvironment>: <Reg8: 6, UInt8: 77, Reg8: 3>
==> 000008ba: <NewObjectWithBufferLong>: <Reg8: 8, UInt32: 1380, UInt32: 148043>  # Object: {'No Limit': 4294966297, '> -70dBm': 4294967226, '> -60dBm': 4294967236}
==> 000008c4: <StoreToEnvironment>: <Reg8: 6, UInt8: 80, Reg8: 8>
==> 000008c8: <GetById>: <Reg8: 9, Reg8: 12, UInt8: 11, string_id: 41532>  # String: 'memo' (Identifier)
==> 000008ce: <CreateClosure>: <Reg8: 8, Reg8: 2, function_id: 21638>  # Function: [#21638  of 63 bytes]: 3 params @ offset 0x006bb77f
==> 000008d3: <Call3>: <Reg8: 8, Reg8: 9, Reg8: 12, Reg8: 11, Reg8: 8>
==> 000008d9: <StoreToEnvironment>: <Reg8: 6, UInt8: 82, Reg8: 8>
==> 000008dd: <TryGetById>: <Reg8: 8, Reg8: 7, UInt8: 12, string_id: 50>  # String: 'Set' (Identifier)
==> 000008e3: <CreateThisForNew>: <Reg8: 9, Reg8: 8, UInt8: 13>
==> 000008e7: <Mov>: <Reg8: 20, Reg8: 9>
==> 000008ea: <Construct>: <Reg8: 8, Reg8: 8, UInt8: 1>
==> 000008ee: <SelectObject>: <Reg8: 8, Reg8: 9, Reg8: 8>
==> 000008f2: <StoreToEnvironment>: <Reg8: 6, UInt8: 83, Reg8: 8>
==> 000008f6: <StoreNPToEnvironment>: <Reg8: 6, UInt8: 84, Reg8: 3>
==> 000008fa: <NewObjectWithBuffer>: <Reg8: 8, UInt16: 1381, UInt16: 5022>  # Object: {'ready': false}
==> 00000900: <StoreToEnvironment>: <Reg8: 6, UInt8: 87, Reg8: 8>
==> 00000904: <NewObjectWithBufferLong>: <Reg8: 8, UInt32: 887, UInt32: 148056>  # Object: {'code': '(function LoggerScreenJs1(){const[zoom]=this.__closure;var _zoom$value;return{zoom:(_zoom$value=zoom.value)!==null&&_zoom$value!==void 0?_zoom$value:1};})'}
==> 0000090e: <StoreToEnvironment>: <Reg8: 6, UInt8: 88, Reg8: 8>
==> 00000912: <NewObjectWithBufferLong>: <Reg8: 8, UInt32: 887, UInt32: 148062>  # Object: {'code': '(function LoggerScreenJs2(){const[startZoom,zoom]=this.__closure;startZoom.value=zoom.value;})'}
==> 0000091c: <StoreToEnvironment>: <Reg8: 6, UInt8: 89, Reg8: 8>
==> 00000920: <NewObjectWithBufferLong>: <Reg8: 8, UInt32: 887, UInt32: 148065>  # Object: {'code': '(function LoggerScreenJs3(event){const[startZoom,minZoom,maxZoom,zoom]=this.__closure;const zoomProgress=(startZoom.value-minZoom)/(maxZoom-minZoom);const sensitivityMultiplier=1+zoomProgress*1.5;const adjustedScale=1+(event.scale-1)*sensitivityMultiplier;const newZoom=startZoom.value*adjustedScale;zoom.value=Math.max(minZoom,Math.min(maxZoom,newZoom));})'}
==> 0000092a: <StoreToEnvironment>: <Reg8: 6, UInt8: 90, Reg8: 8>
==> 0000092e: <NewObjectWithBufferLong>: <Reg8: 8, UInt32: 887, UInt32: 148068>  # Object: {'code': '(function LoggerScreenJs4({x:x,y:y}){const[scheduleOnRN,focus]=this.__closure;scheduleOnRN(focus,{x:x,y:y});})'}
==> 00000938: <StoreToEnvironment>: <Reg8: 6, UInt8: 91, Reg8: 8>
==> 0000093c: <NewObjectWithBufferLong>: <Reg8: 8, UInt32: 887, UInt32: 148071>  # Object: {'code': '(function LoggerScreenJs5(){const[focusX,focusY,focusOpacity,focusScale]=this.__closure;return{position:"absolute",left:focusX.value-35,top:focusY.value-35,width:70,height:70,borderWidth:2,borderColor:"#ffff00",borderRadius:4,opacity:focusOpacity.value,transform:[{scale:focusScale.value}],pointerEvents:"none"};})'}
==> 00000946: <StoreToEnvironment>: <Reg8: 6, UInt8: 92, Reg8: 8>
==> 0000094a: <NewObjectWithBufferLong>: <Reg8: 8, UInt32: 1382, UInt32: 148074>  # Object: {'Inertial Sensors': 'inertialSensors', 'Non-inertial Sensors': 'nonInertialSensors', 'Vision': 'vision', 'Watch': 'watch', 'Other Sensors': 'otherSensors', 'Device Properties': 'deviceProperties', 'Bluetooth Beacons': 'bluetoothBeacons'}
==> 00000954: <StoreToEnvironment>: <Reg8: 6, UInt8: 94, Reg8: 8>
==> 00000958: <NewArrayWithBufferLong>: <Reg8: 8, UInt16: 2, UInt16: 2, UInt32: 134440>  # Array: ['Unnamed Road', 'Unnamed Street']
==> 00000962: <StoreToEnvironment>: <Reg8: 6, UInt8: 98, Reg8: 8>
==> 00000966: <NewObject>: <Reg8: 8>
==> 00000968: <StoreToEnvironment>: <Reg8: 6, UInt8: 99, Reg8: 8>
==> 0000096c: <NewObjectWithBufferLong>: <Reg8: 8, UInt32: 1383, UInt32: 148091>  # Object: {'wifi': 'Wi-Fi', 'cellular': 'Cellular', 'ethernet': 'Ethernet', 'bluetooth': 'Bluetooth', 'wimax': 'WiMAX', 'vpn': 'VPN', 'other': 'Other', 'none': 'None', 'unknown': 'Unknown'}
==> 00000976: <StoreToEnvironment>: <Reg8: 6, UInt8: 103, Reg8: 8>
==> 0000097a: <NewObjectWithBuffer>: <Reg8: 8, UInt16: 1384, UInt16: 51333>  # Object: {'accelerometer': null, 'gyroscope': null, 'magnetometer': null, 'gravity': null, 'orientation': null, 'barometer': null, 'location': null, 'microphone': null, 'network': null, 'pedometer': null, 'battery': null, 'battery temp': null, 'hinge': null, 'compass': null, 'brightness': null}
==> 00000980: <NewObjectWithBufferLong>: <Reg8: 9, UInt32: 1385, UInt32: 129754>  # Object: {'type': 'sparkline-multi', 'bufferField': null, 'name': 'Accelerometer'}
==> 0000098a: <CreateClosure>: <Reg8: 11, Reg8: 2, function_id: 21639>  # Function: [#21639 bufferField of 39 bytes]: 2 params @ offset 0x006bb7be
==> 0000098f: <PutOwnBySlotIdx>: <Reg8: 9, Reg8: 11, UInt8: 1>
==> 00000993: <PutOwnBySlotIdx>: <Reg8: 8, Reg8: 9, UInt8: 0>
==> 00000997: <NewObjectWithBufferLong>: <Reg8: 9, UInt32: 1385, UInt32: 148110>  # Object: {'type': 'sparkline-multi', 'bufferField': null, 'name': 'Gyroscope'}
==> 000009a1: <CreateClosure>: <Reg8: 11, Reg8: 2, function_id: 21640>  # Function: [#21640 bufferField of 39 bytes]: 2 params @ offset 0x006bb7be
==> 000009a6: <PutOwnBySlotIdx>: <Reg8: 9, Reg8: 11, UInt8: 1>
==> 000009aa: <PutOwnBySlotIdx>: <Reg8: 8, Reg8: 9, UInt8: 1>
==> 000009ae: <NewObjectWithBufferLong>: <Reg8: 9, UInt32: 1385, UInt32: 148132>  # Object: {'type': 'sparkline-multi', 'bufferField': null, 'name': 'Magnetometer'}
==> 000009b8: <CreateClosure>: <Reg8: 11, Reg8: 2, function_id: 21641>  # Function: [#21641 bufferField of 39 bytes]: 2 params @ offset 0x006bb7be
==> 000009bd: <PutOwnBySlotIdx>: <Reg8: 9, Reg8: 11, UInt8: 1>
==> 000009c1: <PutOwnBySlotIdx>: <Reg8: 8, Reg8: 9, UInt8: 2>
==> 000009c5: <NewObjectWithBufferLong>: <Reg8: 9, UInt32: 1385, UInt32: 148157>  # Object: {'type': 'sparkline-multi', 'bufferField': null, 'name': 'Gravity'}
==> 000009cf: <CreateClosure>: <Reg8: 11, Reg8: 2, function_id: 21642>  # Function: [#21642 bufferField of 39 bytes]: 2 params @ offset 0x006bb7be
==> 000009d4: <PutOwnBySlotIdx>: <Reg8: 9, Reg8: 11, UInt8: 1>
==> 000009d8: <PutOwnBySlotIdx>: <Reg8: 8, Reg8: 9, UInt8: 3>
==> 000009dc: <NewObjectWithBufferLong>: <Reg8: 9, UInt32: 1385, UInt32: 143651>  # Object: {'type': 'cube-3d', 'bufferField': null, 'name': 'Orientation'}
==> 000009e6: <CreateClosure>: <Reg8: 11, Reg8: 2, function_id: 21643>  # Function: [#21643 bufferField of 41 bytes]: 2 params @ offset 0x006bb7e5
==> 000009eb: <PutOwnBySlotIdx>: <Reg8: 9, Reg8: 11, UInt8: 1>
==> 000009ef: <PutOwnBySlotIdx>: <Reg8: 8, Reg8: 9, UInt8: 4>
==> 000009f3: <NewObjectWithBufferLong>: <Reg8: 9, UInt32: 1386, UInt32: 143689>  # Object: {'type': 'value-single', 'bufferField': null, 'format': null, 'name': 'Barometer'}
==> 000009fd: <CreateClosure>: <Reg8: 11, Reg8: 2, function_id: 21644>  # Function: [#21644 bufferField of 11 bytes]: 2 params @ offset 0x006bb80e
==> 00000a02: <PutOwnBySlotIdx>: <Reg8: 9, Reg8: 11, UInt8: 1>
==> 00000a06: <CreateClosure>: <Reg8: 11, Reg8: 2, function_id: 21645>  # Function: [#21645 format of 46 bytes]: 2 params @ offset 0x006bb819
==> 00000a0b: <PutOwnBySlotIdx>: <Reg8: 9, Reg8: 11, UInt8: 2>
==> 00000a0f: <PutOwnBySlotIdx>: <Reg8: 8, Reg8: 9, UInt8: 5>
==> 00000a13: <NewObjectWithBufferLong>: <Reg8: 9, UInt32: 1386, UInt32: 130589>  # Object: {'type': 'value-triple', 'bufferField': null, 'format': null, 'name': 'Location'}
==> 00000a1d: <CreateClosure>: <Reg8: 11, Reg8: 2, function_id: 21646>  # Function: [#21646 bufferField of 118 bytes]: 2 params @ offset 0x006bb847
==> 00000a22: <PutOwnBySlotIdx>: <Reg8: 9, Reg8: 11, UInt8: 1>
==> 00000a26: <CreateClosure>: <Reg8: 11, Reg8: 6, function_id: 21647>  # Function: [#21647 format of 503 bytes]: 2 params @ offset 0x006bb8bd
==> 00000a2b: <PutOwnBySlotIdx>: <Reg8: 9, Reg8: 11, UInt8: 2>
==> 00000a2f: <PutOwnBySlotIdx>: <Reg8: 8, Reg8: 9, UInt8: 6>
==> 00000a33: <NewObjectWithBufferLong>: <Reg8: 9, UInt32: 1385, UInt32: 148178>  # Object: {'type': 'sparkline-single', 'bufferField': null, 'name': 'Microphone'}
==> 00000a3d: <CreateClosure>: <Reg8: 11, Reg8: 2, function_id: 21648>  # Function: [#21648 bufferField of 11 bytes]: 2 params @ offset 0x006bbab4
==> 00000a42: <PutOwnBySlotIdx>: <Reg8: 9, Reg8: 11, UInt8: 1>
==> 00000a46: <PutOwnBySlotIdx>: <Reg8: 8, Reg8: 9, UInt8: 7>
==> 00000a4a: <NewObjectWithBufferLong>: <Reg8: 9, UInt32: 1386, UInt32: 148185>  # Object: {'type': 'value-single', 'bufferField': null, 'format': null, 'name': 'Network'}
==> 00000a54: <CreateClosure>: <Reg8: 11, Reg8: 2, function_id: 21649>  # Function: [#21649 bufferField of 18 bytes]: 2 params @ offset 0x006bbabf
==> 00000a59: <PutOwnBySlotIdx>: <Reg8: 9, Reg8: 11, UInt8: 1>
==> 00000a5d: <CreateClosure>: <Reg8: 11, Reg8: 6, function_id: 21650>  # Function: [#21650 format of 25 bytes]: 2 params @ offset 0x006bbad1
==> 00000a62: <PutOwnBySlotIdx>: <Reg8: 9, Reg8: 11, UInt8: 2>
==> 00000a66: <PutOwnBySlotIdx>: <Reg8: 8, Reg8: 9, UInt8: 8>
==> 00000a6a: <NewObjectWithBufferLong>: <Reg8: 9, UInt32: 1386, UInt32: 148192>  # Object: {'type': 'value-single', 'bufferField': null, 'format': null, 'name': 'Pedometer'}
==> 00000a74: <CreateClosure>: <Reg8: 11, Reg8: 2, function_id: 21651>  # Function: [#21651 bufferField of 11 bytes]: 2 params @ offset 0x006bbaea
==> 00000a79: <PutOwnBySlotIdx>: <Reg8: 9, Reg8: 11, UInt8: 1>
==> 00000a7d: <CreateClosure>: <Reg8: 11, Reg8: 2, function_id: 21652>  # Function: [#21652 format of 43 bytes]: 2 params @ offset 0x006bbaf5
==> 00000a82: <PutOwnBySlotIdx>: <Reg8: 9, Reg8: 11, UInt8: 2>
==> 00000a86: <PutOwnBySlotIdx>: <Reg8: 8, Reg8: 9, UInt8: 9>
==> 00000a8a: <NewObjectWithBufferLong>: <Reg8: 9, UInt32: 1386, UInt32: 148199>  # Object: {'type': 'value-single', 'bufferField': null, 'format': null, 'name': 'Battery'}
==> 00000a94: <CreateClosure>: <Reg8: 11, Reg8: 2, function_id: 21653>  # Function: [#21653 bufferField of 31 bytes]: 2 params @ offset 0x006bbb20
==> 00000a99: <PutOwnBySlotIdx>: <Reg8: 9, Reg8: 11, UInt8: 1>
==> 00000a9d: <CreateClosure>: <Reg8: 11, Reg8: 2, function_id: 21654>  # Function: [#21654 format of 55 bytes]: 2 params @ offset 0x006bbb3f
==> 00000aa2: <PutOwnBySlotIdx>: <Reg8: 9, Reg8: 11, UInt8: 2>
==> 00000aa6: <PutOwnBySlotIdx>: <Reg8: 8, Reg8: 9, UInt8: 10>
==> 00000aaa: <NewObjectWithBufferLong>: <Reg8: 9, UInt32: 1386, UInt32: 148211>  # Object: {'type': 'value-single', 'bufferField': null, 'format': null, 'name': 'Battery Temp'}
==> 00000ab4: <CreateClosure>: <Reg8: 11, Reg8: 2, function_id: 21655>  # Function: [#21655 bufferField of 11 bytes]: 2 params @ offset 0x006bbb76
==> 00000ab9: <PutOwnBySlotIdx>: <Reg8: 9, Reg8: 11, UInt8: 1>
==> 00000abd: <CreateClosure>: <Reg8: 11, Reg8: 2, function_id: 21656>  # Function: [#21656 format of 46 bytes]: 2 params @ offset 0x006bbb81
==> 00000ac2: <PutOwnBySlotIdx>: <Reg8: 9, Reg8: 11, UInt8: 2>
==> 00000ac6: <PutOwnBySlotIdx>: <Reg8: 8, Reg8: 9, UInt8: 11>
==> 00000aca: <NewObjectWithBufferLong>: <Reg8: 9, UInt32: 1386, UInt32: 148223>  # Object: {'type': 'value-single', 'bufferField': null, 'format': null, 'name': 'Hinge'}
==> 00000ad4: <CreateClosure>: <Reg8: 11, Reg8: 2, function_id: 21657>  # Function: [#21657 bufferField of 11 bytes]: 2 params @ offset 0x006bbbaf
==> 00000ad9: <PutOwnBySlotIdx>: <Reg8: 9, Reg8: 11, UInt8: 1>
==> 00000add: <CreateClosure>: <Reg8: 11, Reg8: 2, function_id: 21658>  # Function: [#21658 format of 48 bytes]: 2 params @ offset 0x006bbbba
==> 00000ae2: <PutOwnBySlotIdx>: <Reg8: 9, Reg8: 11, UInt8: 2>
==> 00000ae6: <PutOwnBySlotIdx>: <Reg8: 8, Reg8: 9, UInt8: 12>
==> 00000aea: <NewObjectWithBufferLong>: <Reg8: 9, UInt32: 1385, UInt32: 148230>  # Object: {'type': 'sparkline-single', 'bufferField': null, 'name': 'Compass'}
==> 00000af4: <CreateClosure>: <Reg8: 11, Reg8: 2, function_id: 21659>  # Function: [#21659 bufferField of 11 bytes]: 2 params @ offset 0x006bbbea
==> 00000af9: <PutOwnBySlotIdx>: <Reg8: 9, Reg8: 11, UInt8: 1>
==> 00000afd: <PutOwnBySlotIdx>: <Reg8: 8, Reg8: 9, UInt8: 13>
==> 00000b01: <NewObjectWithBufferLong>: <Reg8: 9, UInt32: 1386, UInt32: 148237>  # Object: {'type': 'value-single', 'bufferField': null, 'format': null, 'name': 'Brightness'}
==> 00000b0b: <CreateClosure>: <Reg8: 11, Reg8: 2, function_id: 21660>  # Function: [#21660 bufferField of 11 bytes]: 2 params @ offset 0x006bbbf5
==> 00000b10: <PutOwnBySlotIdx>: <Reg8: 9, Reg8: 11, UInt8: 1>
==> 00000b14: <CreateClosure>: <Reg8: 11, Reg8: 2, function_id: 21661>  # Function: [#21661 format of 55 bytes]: 2 params @ offset 0x006bbb3f
==> 00000b19: <PutOwnBySlotIdx>: <Reg8: 9, Reg8: 11, UInt8: 2>
==> 00000b1d: <PutOwnBySlotIdx>: <Reg8: 8, Reg8: 9, UInt8: 14>
==> 00000b21: <StoreToEnvironment>: <Reg8: 6, UInt8: 104, Reg8: 8>
==> 00000b25: <NewObject>: <Reg8: 8>
==> 00000b27: <StoreToEnvironment>: <Reg8: 6, UInt8: 105, Reg8: 8>
==> 00000b2b: <NewObject>: <Reg8: 8>
==> 00000b2d: <StoreToEnvironment>: <Reg8: 6, UInt8: 106, Reg8: 8>
==> 00000b31: <StoreNPToEnvironment>: <Reg8: 6, UInt8: 107, Reg8: 4>
==> 00000b35: <LoadConstUInt8>: <Reg8: 1, UInt8: 50>
==> 00000b38: <StoreNPToEnvironment>: <Reg8: 6, UInt8: 108, Reg8: 1>
==> 00000b3c: <NewArrayWithBufferLong>: <Reg8: 8, UInt16: 4, UInt16: 4, UInt32: 148249>  # Array: ['location', 'locationgps', 'locationnetwork', 'watch location']
==> 00000b46: <StoreToEnvironment>: <Reg8: 6, UInt8: 113, Reg8: 8>
==> 00000b4a: <NewObjectWithBufferLong>: <Reg8: 8, UInt32: 1387, UInt32: 148258>  # Object: {'To 0.001°': 1000, 'To 0.1°': 10}
==> 00000b54: <StoreToEnvironment>: <Reg8: 6, UInt8: 114, Reg8: 8>
==> 00000b58: <LoadConstZero>: <Reg8: 1>
==> 00000b5a: <StoreNPToEnvironment>: <Reg8: 6, UInt8: 117, Reg8: 1>
==> 00000b5e: <NewArray>: <Reg8: 8, UInt16: 0>
==> 00000b62: <StoreToEnvironment>: <Reg8: 6, UInt8: 118, Reg8: 8>
==> 00000b66: <LoadConstInt>: <Reg8: 0, Imm32: 10000>
==> 00000b6c: <StoreNPToEnvironment>: <Reg8: 6, UInt8: 119, Reg8: 0>
==> 00000b70: <LoadConstInt>: <Reg8: 0, Imm32: 60000>
==> 00000b76: <StoreNPToEnvironment>: <Reg8: 6, UInt8: 120, Reg8: 0>
==> 00000b7a: <NewObjectWithBuffer>: <Reg8: 8, UInt16: 1388, UInt16: 46586>  # Object: {'http': false, 'mqtt': false}
==> 00000b80: <StoreToEnvironment>: <Reg8: 6, UInt8: 121, Reg8: 8>
==> 00000b84: <NewObjectWithBuffer>: <Reg8: 8, UInt16: 1388, UInt16: 51840>  # Object: {'http': 0, 'mqtt': 0}
==> 00000b8a: <StoreToEnvironment>: <Reg8: 6, UInt8: 122, Reg8: 8>
==> 00000b8e: <TryGetById>: <Reg8: 7, Reg8: 7, UInt8: 12, string_id: 50>  # String: 'Set' (Identifier)
==> 00000b94: <CreateThisForNew>: <Reg8: 8, Reg8: 7, UInt8: 13>
==> 00000b98: <Mov>: <Reg8: 20, Reg8: 8>
==> 00000b9b: <Construct>: <Reg8: 7, Reg8: 7, UInt8: 1>
==> 00000b9f: <SelectObject>: <Reg8: 7, Reg8: 8, Reg8: 7>
==> 00000ba3: <StoreToEnvironment>: <Reg8: 6, UInt8: 123, Reg8: 7>
==> 00000ba7: <StoreNPToEnvironment>: <Reg8: 6, UInt8: 127, Reg8: 1>
==> 00000bab: <NewArray>: <Reg8: 7, UInt16: 0>
==> 00000baf: <StoreToEnvironment>: <Reg8: 6, UInt8: 128, Reg8: 7>
==> 00000bb3: <StoreNPToEnvironment>: <Reg8: 6, UInt8: 129, Reg8: 4>
==> 00000bb7: <NewArray>: <Reg8: 7, UInt16: 0>
==> 00000bbb: <StoreToEnvironment>: <Reg8: 6, UInt8: 132, Reg8: 7>
==> 00000bbf: <StoreNPToEnvironment>: <Reg8: 6, UInt8: 133, Reg8: 3>
==> 00000bc3: <StoreNPToEnvironment>: <Reg8: 6, UInt8: 134, Reg8: 3>
==> 00000bc7: <NewObjectWithBuffer>: <Reg8: 7, UInt16: 842, UInt16: 12859>  # Object: {'fn': null}
==> 00000bcd: <StoreToEnvironment>: <Reg8: 6, UInt8: 135, Reg8: 7>
==> 00000bd1: <StoreNPToEnvironment>: <Reg8: 6, UInt8: 136, Reg8: 3>
==> 00000bd5: <StoreNPToEnvironment>: <Reg8: 6, UInt8: 137, Reg8: 4>
==> 00000bd9: <StoreNPToEnvironment>: <Reg8: 6, UInt8: 138, Reg8: 1>
==> 00000bdd: <NewArray>: <Reg8: 7, UInt16: 0>
==> 00000be1: <StoreToEnvironment>: <Reg8: 6, UInt8: 139, Reg8: 7>
==> 00000be5: <StoreNPToEnvironment>: <Reg8: 6, UInt8: 140, Reg8: 3>
==> 00000be9: <NewArray>: <Reg8: 7, UInt16: 0>
==> 00000bed: <StoreToEnvironment>: <Reg8: 6, UInt8: 141, Reg8: 7>
==> 00000bf1: <StoreNPToEnvironment>: <Reg8: 6, UInt8: 142, Reg8: 3>
==> 00000bf5: <StoreNPToEnvironment>: <Reg8: 6, UInt8: 143, Reg8: 3>
==> 00000bf9: <StoreNPToEnvironment>: <Reg8: 6, UInt8: 147, Reg8: 4>
==> 00000bfd: <NewObjectWithBufferLong>: <Reg8: 7, UInt32: 1139, UInt32: 120228>  # Object: {'Lowest': 0.2, 'Low': 0.4, 'Medium': 0.8, 'High': 0.9}
==> 00000c07: <StoreToEnvironment>: <Reg8: 6, UInt8: 162, Reg8: 7>
==> 00000c0b: <GetById>: <Reg8: 9, Reg8: 5, UInt8: 14, string_id: 58450>  # String: 'StyleSheet' (Identifier)
==> 00000c11: <GetByIdShort>: <Reg8: 8, Reg8: 9, UInt8: 15, string_id: 128>  # String: 'create' (Identifier)
==> 00000c16: <NewObjectWithBuffer>: <Reg8: 7, UInt16: 1389, UInt16: 44266>  # Object: {'container': null, 'clock': null, 'label': null}
==> 00000c1c: <NewObjectWithBuffer>: <Reg8: 11, UInt16: 1390, UInt16: 9010>  # Object: {'flex': 1, 'backgroundColor': '#000', 'alignItems': 'center', 'justifyContent': 'center'}
==> 00000c22: <PutOwnBySlotIdx>: <Reg8: 7, Reg8: 11, UInt8: 0>
==> 00000c26: <NewObjectWithBufferLong>: <Reg8: 11, UInt32: 1391, UInt32: 137605>  # Object: {'color': '#555555', 'fontSize': 30, 'fontVariant': null}
==> 00000c30: <NewArrayWithBufferLong>: <Reg8: 12, UInt16: 1, UInt16: 1, UInt32: 135778>  # Array: ['tabular-nums']
==> 00000c3a: <PutOwnBySlotIdx>: <Reg8: 11, Reg8: 12, UInt8: 2>
==> 00000c3e: <PutOwnBySlotIdx>: <Reg8: 7, Reg8: 11, UInt8: 1>
==> 00000c42: <NewObjectWithBufferLong>: <Reg8: 11, UInt32: 1392, UInt32: 148267>  # Object: {'color': '#3a3a3a', 'fontSize': 13, 'marginTop': 10}
==> 00000c4c: <PutOwnBySlotIdx>: <Reg8: 7, Reg8: 11, UInt8: 2>
==> 00000c50: <Call2>: <Reg8: 7, Reg8: 8, Reg8: 9, Reg8: 7>
==> 00000c55: <StoreToEnvironment>: <Reg8: 6, UInt8: 168, Reg8: 7>
==> 00000c59: <NewArrayWithBufferLong>: <Reg8: 7, UInt16: 7, UInt16: 7, UInt32: 148279>  # Array: ['Heart Rate', 'Wrist Motion', 'Watch Location', 'Watch Barometer', 'Watch Magnetometer', 'Watch Compass', 'Watch Microphone']
==> 00000c63: <StoreToEnvironment>: <Reg8: 6, UInt8: 173, Reg8: 7>
==> 00000c67: <NewObjectWithBufferLong>: <Reg8: 11, UInt32: 1393, UInt32: 65956>  # Object: {'borderBottomWidth': 1, 'borderBottomColor': null}
==> 00000c71: <GetByIdShort>: <Reg8: 7, Reg8: 10, UInt8: 5, string_id: 88>  # String: 'default' (Identifier)
==> 00000c76: <GetById>: <Reg8: 7, Reg8: 7, UInt8: 16, string_id: 62583>  # String: 'grey5' (Identifier)
==> 00000c7c: <PutOwnBySlotIdx>: <Reg8: 11, Reg8: 7, UInt8: 1>
==> 00000c80: <StoreToEnvironment>: <Reg8: 6, UInt8: 176, Reg8: 11>
==> 00000c84: <GetById>: <Reg8: 8, Reg8: 5, UInt8: 14, string_id: 58450>  # String: 'StyleSheet' (Identifier)
==> 00000c8a: <GetByIdShort>: <Reg8: 7, Reg8: 8, UInt8: 15, string_id: 128>  # String: 'create' (Identifier)
==> 00000c8f: <NewObjectWithBuffer>: <Reg8: 5, UInt16: 1394, UInt16: 51421>  # Object: {'itemText': null, 'item': null, 'header': null, 'headerView': null, 'title': null, 'subtitle': null, 'container': null, 'recordButton': null, 'tabBarInfoContainer': null}
==> 00000c95: <NewObjectWithBufferLong>: <Reg8: 9, UInt32: 827, UInt32: 80710>  # Object: {'paddingLeft': 13}
==> 00000c9f: <PutOwnBySlotIdx>: <Reg8: 5, Reg8: 9, UInt8: 0>
==> 00000ca3: <NewObjectWithBufferLong>: <Reg8: 9, UInt32: 1395, UInt32: 65907>  # Object: {'padding': 10, 'paddingVertical': 18, 'flexDirection': 'row', 'alignItems': 'center'}
==> 00000cad: <Mov>: <Reg8: 19, Reg8: 9>
==> 00000cb0: <Mov>: <Reg8: 18, Reg8: 11>
==> 00000cb3: <CallBuiltin>: <Reg8: 11, UInt8: 46, UInt8: 3>  # Built-in function: [#46 copyDataProperties]
==> 00000cb7: <PutOwnBySlotIdx>: <Reg8: 5, Reg8: 9, UInt8: 1>
==> 00000cbb: <NewObjectWithBufferLong>: <Reg8: 9, UInt32: 833, UInt32: 94299>  # Object: {'paddingVertical': 10, 'textTransform': 'uppercase', 'fontSize': 14, 'marginHorizontal': 10, 'color': null, 'fontFamily': null}
==> 00000cc5: <GetByIdShort>: <Reg8: 11, Reg8: 10, UInt8: 5, string_id: 88>  # String: 'default' (Identifier)
==> 00000cca: <GetById>: <Reg8: 11, Reg8: 11, UInt8: 17, string_id: 49518>  # String: 'darkGrey5' (Identifier)
==> 00000cd0: <PutOwnBySlotIdx>: <Reg8: 9, Reg8: 11, UInt8: 4>
==> 00000cd4: <GetByIdShort>: <Reg8: 11, Reg8: 10, UInt8: 5, string_id: 88>  # String: 'default' (Identifier)
==> 00000cd9: <GetByIdShort>: <Reg8: 11, Reg8: 11, UInt8: 18, string_id: 93>  # String: 'boldFont' (Identifier)
==> 00000cde: <PutOwnBySlotIdx>: <Reg8: 9, Reg8: 11, UInt8: 5>
==> 00000ce2: <PutOwnBySlotIdx>: <Reg8: 5, Reg8: 9, UInt8: 2>
==> 00000ce6: <NewObjectWithBufferLong>: <Reg8: 9, UInt32: 834, UInt32: 79081>  # Object: {'borderBottomWidth': 1, 'borderBottomColor': null, 'backgroundColor': null, 'fontFamily': null, 'flexDirection': 'row', 'alignItems': 'center', 'justifyContent': 'space-between'}
==> 00000cf0: <GetByIdShort>: <Reg8: 11, Reg8: 10, UInt8: 5, string_id: 88>  # String: 'default' (Identifier)
==> 00000cf5: <GetById>: <Reg8: 11, Reg8: 11, UInt8: 16, string_id: 62583>  # String: 'grey5' (Identifier)
==> 00000cfb: <PutOwnBySlotIdx>: <Reg8: 9, Reg8: 11, UInt8: 1>
==> 00000cff: <GetByIdShort>: <Reg8: 11, Reg8: 10, UInt8: 5, string_id: 88>  # String: 'default' (Identifier)
==> 00000d04: <GetByIdShort>: <Reg8: 11, Reg8: 11, UInt8: 19, string_id: 97>  # String: 'white' (Identifier)
==> 00000d09: <PutOwnBySlotIdx>: <Reg8: 9, Reg8: 11, UInt8: 2>
==> 00000d0d: <GetByIdShort>: <Reg8: 11, Reg8: 10, UInt8: 5, string_id: 88>  # String: 'default' (Identifier)
==> 00000d12: <GetByIdShort>: <Reg8: 11, Reg8: 11, UInt8: 18, string_id: 93>  # String: 'boldFont' (Identifier)
==> 00000d17: <PutOwnBySlotIdx>: <Reg8: 9, Reg8: 11, UInt8: 3>
==> 00000d1b: <PutOwnBySlotIdx>: <Reg8: 5, Reg8: 9, UInt8: 3>
==> 00000d1f: <NewObjectWithBufferLong>: <Reg8: 9, UInt32: 828, UInt32: 73634>  # Object: {'fontSize': 20, 'fontFamily': null}
==> 00000d29: <GetByIdShort>: <Reg8: 11, Reg8: 10, UInt8: 5, string_id: 88>  # String: 'default' (Identifier)
==> 00000d2e: <GetByIdShort>: <Reg8: 11, Reg8: 11, UInt8: 18, string_id: 93>  # String: 'boldFont' (Identifier)
==> 00000d33: <PutOwnBySlotIdx>: <Reg8: 9, Reg8: 11, UInt8: 1>
==> 00000d37: <PutOwnBySlotIdx>: <Reg8: 5, Reg8: 9, UInt8: 4>
==> 00000d3b: <NewObjectWithBufferLong>: <Reg8: 9, UInt32: 829, UInt32: 148294>  # Object: {'paddingTop': 2, 'fontSize': 14, 'color': null, 'fontFamily': null}
==> 00000d45: <GetByIdShort>: <Reg8: 11, Reg8: 10, UInt8: 5, string_id: 88>  # String: 'default' (Identifier)
==> 00000d4a: <GetByIdShort>: <Reg8: 11, Reg8: 11, UInt8: 20, string_id: 164>  # String: 'grey3' (Identifier)
==> 00000d4f: <PutOwnBySlotIdx>: <Reg8: 9, Reg8: 11, UInt8: 2>
==> 00000d53: <GetByIdShort>: <Reg8: 10, Reg8: 10, UInt8: 5, string_id: 88>  # String: 'default' (Identifier)
==> 00000d58: <GetByIdShort>: <Reg8: 10, Reg8: 10, UInt8: 21, string_id: 220>  # String: 'regularFont' (Identifier)
==> 00000d5d: <PutOwnBySlotIdx>: <Reg8: 9, Reg8: 10, UInt8: 3>
==> 00000d61: <PutOwnBySlotIdx>: <Reg8: 5, Reg8: 9, UInt8: 5>
==> 00000d65: <NewObjectWithBuffer>: <Reg8: 9, UInt16: 296, UInt16: 62705>  # Object: {'flex': 1, 'backgroundColor': '#fff'}
==> 00000d6b: <PutOwnBySlotIdx>: <Reg8: 5, Reg8: 9, UInt8: 6>
==> 00000d6f: <NewObjectWithBuffer>: <Reg8: 9, UInt16: 125, UInt16: 2426>  # Object: {'flex': 1}
==> 00000d75: <PutOwnBySlotIdx>: <Reg8: 5, Reg8: 9, UInt8: 7>
==> 00000d79: <NewObjectWithBuffer>: <Reg8: 9, UInt16: 1396, UInt16: 55352>  # Object: {'position': 'absolute', 'bottom': 0, 'left': 0, 'right': 0}
==> 00000d7f: <NewObjectWithBuffer>: <Reg8: 18, UInt16: 358, UInt16: 2426>  # Object: {'elevation': 1}
==> 00000d85: <Mov>: <Reg8: 19, Reg8: 9>
==> 00000d88: <CallBuiltin>: <Reg8: 10, UInt8: 46, UInt8: 3>  # Built-in function: [#46 copyDataProperties]
==> 00000d8c: <LoadConstString>: <Reg8: 10, string_id: 41296>  # String: 'center' (Identifier)
==> 00000d90: <DefineOwnById>: <Reg8: 9, Reg8: 10, UInt8: 3, UInt16: 75>
==> 00000d96: <LoadConstString>: <Reg8: 10, string_id: 4556>  # String: '#fbfbfb' (String)
==> 00000d9a: <DefineOwnById>: <Reg8: 9, Reg8: 10, UInt8: 4, UInt16: 82>
==> 00000da0: <PutOwnBySlotIdx>: <Reg8: 5, Reg8: 9, UInt8: 8>
==> 00000da4: <Call2>: <Reg8: 5, Reg8: 7, Reg8: 8, Reg8: 5>
==> 00000da9: <StoreToEnvironment>: <Reg8: 6, UInt8: 177, Reg8: 5>
==> 00000dad: <Ret>: <Reg8: 2>


===============

~~~

### Function #21616

Header: => [Async function #21616 "splitRecording" of 32 bytes]: 3 params, frame size=16, strict=1, exc handler=0, debug info=0  @ offset 0x006b8d71

~~~text
=> [Async function #21616 "splitRecording" of 32 bytes]: 3 params, frame size=16, strict=1, exc handler=0, debug info=0  @ offset 0x006b8d71

Bytecode listing:

==> 00000000: <LoadConstUndefined>: <Reg8: 0>
==> 00000002: <LoadConstUndefined>: <Reg8: 2>
==> 00000004: <ReifyArgumentsStrict>: <Reg8: 2>
==> 00000006: <Mov>: <Reg8: 4, Reg8: 2>
==> 00000009: <GetBuiltinClosure>: <Reg8: 3, UInt8: 58>  # Built-in function: [#58 makeAsyncIterator]
==> 0000000c: <GetParentEnvironment>: <Reg8: 2, UInt8: 0>
==> 0000000f: <CreateClosure>: <Reg8: 2, Reg8: 2, function_id: 30369>  # Function: [#30369 ?anon_0_splitRecording of 38 bytes]: 3 params @ offset 0x007eb982
==> 00000014: <LoadParam>: <Reg8: 1, UInt8: 0>
==> 00000017: <Call4>: <Reg8: 2, Reg8: 3, Reg8: 0, Reg8: 2, Reg8: 1, Reg8: 4>
==> 0000001e: <Ret>: <Reg8: 2>


===============

~~~

### Function #30368

Header: => [Generator function #30368 "?anon_0_checkpoint" of 38 bytes]: 3 params, frame size=3, strict=1, exc handler=0, debug info=0  @ offset 0x007eb95c

~~~text
=> [Generator function #30368 "?anon_0_checkpoint" of 38 bytes]: 3 params, frame size=3, strict=1, exc handler=0, debug info=0  @ offset 0x007eb95c

Bytecode listing:

==> 00000000: <CreateFunctionEnvironment>: <Reg8: 1, UInt8: 7>
==> 00000003: <LoadParam>: <Reg8: 2, UInt8: 1>
==> 00000006: <StoreToEnvironment>: <Reg8: 1, UInt8: 0, Reg8: 2>
==> 0000000a: <LoadParam>: <Reg8: 2, UInt8: 2>
==> 0000000d: <StoreToEnvironment>: <Reg8: 1, UInt8: 1, Reg8: 2>
==> 00000011: <LoadConstZero>: <Reg8: 0>
==> 00000013: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 3, Reg8: 0>
==> 00000017: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 0>
==> 0000001b: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 5, Reg8: 0>
==> 0000001f: <CreateGenerator>: <Reg8: 1, Reg8: 1, function_id: 35909>  # Function: [#35909 ?anon_0_checkpoint of 370 bytes]: 3 params @ offset 0x008ac2f0
==> 00000024: <Ret>: <Reg8: 1>


===============

~~~

### Function #30369

Header: => [Generator function #30369 "?anon_0_splitRecording" of 38 bytes]: 3 params, frame size=3, strict=1, exc handler=0, debug info=0  @ offset 0x007eb982

~~~text
=> [Generator function #30369 "?anon_0_splitRecording" of 38 bytes]: 3 params, frame size=3, strict=1, exc handler=0, debug info=0  @ offset 0x007eb982

Bytecode listing:

==> 00000000: <CreateFunctionEnvironment>: <Reg8: 1, UInt8: 11>
==> 00000003: <LoadParam>: <Reg8: 2, UInt8: 1>
==> 00000006: <StoreToEnvironment>: <Reg8: 1, UInt8: 0, Reg8: 2>
==> 0000000a: <LoadParam>: <Reg8: 2, UInt8: 2>
==> 0000000d: <StoreToEnvironment>: <Reg8: 1, UInt8: 1, Reg8: 2>
==> 00000011: <LoadConstZero>: <Reg8: 0>
==> 00000013: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 9, Reg8: 0>
==> 00000017: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 10, Reg8: 0>
==> 0000001b: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 8, Reg8: 0>
==> 0000001f: <CreateGenerator>: <Reg8: 1, Reg8: 1, function_id: 35910>  # Function: [#35910 ?anon_0_splitRecording of 921 bytes]: 3 params @ offset 0x008ac462
==> 00000024: <Ret>: <Reg8: 1>


===============

~~~

### Function #30370

Header: => [Function #30370 "onPress" of 53 bytes]: 1 params, frame size=16, strict=1, exc handler=0, debug info=0  @ offset 0x007eb9a8

~~~text
=> [Function #30370 "onPress" of 53 bytes]: 1 params, frame size=16, strict=1, exc handler=0, debug info=0  @ offset 0x007eb9a8

Bytecode listing:

==> 00000000: <GetParentEnvironment>: <Reg8: 1, UInt8: 0>
==> 00000003: <LoadFromEnvironment>: <Reg8: 4, Reg8: 1, UInt8: 1>
==> 00000007: <GetById>: <Reg8: 3, Reg8: 4, UInt8: 0, string_id: 48161>  # String: 'navigate' (Identifier)
==> 0000000d: <NewObjectWithBuffer>: <Reg8: 2, UInt16: 5092, UInt16: 46560>  # Object: {'sessionId': null, 'recording': true, 'study': null}
==> 00000013: <LoadFromEnvironment>: <Reg8: 5, Reg8: 1, UInt8: 0>
==> 00000017: <GetById>: <Reg8: 5, Reg8: 5, UInt8: 1, string_id: 41479>  # String: 'sessionId' (Identifier)
==> 0000001d: <PutOwnBySlotIdx>: <Reg8: 2, Reg8: 5, UInt8: 0>
==> 00000021: <LoadFromEnvironment>: <Reg8: 0, Reg8: 1, UInt8: 2>
==> 00000025: <PutOwnBySlotIdx>: <Reg8: 2, Reg8: 0, UInt8: 2>
==> 00000029: <LoadConstString>: <Reg8: 1, string_id: 41488>  # String: 'Stream' (Identifier)
==> 0000002d: <Call3>: <Reg8: 1, Reg8: 3, Reg8: 4, Reg8: 1, Reg8: 2>
==> 00000033: <Ret>: <Reg8: 1>


===============

~~~

### Function #34602

Header: => [Generator function #34602 "?anon_2_close" of 24 bytes]: 1 params, frame size=2, strict=1, exc handler=0, debug info=0  @ offset 0x0086c9bd

~~~text
=> [Generator function #34602 "?anon_2_close" of 24 bytes]: 1 params, frame size=2, strict=1, exc handler=0, debug info=0  @ offset 0x0086c9bd

Bytecode listing:

==> 00000000: <CreateFunctionEnvironment>: <Reg8: 1, UInt8: 6>
==> 00000003: <LoadConstZero>: <Reg8: 0>
==> 00000005: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 4, Reg8: 0>
==> 00000009: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 5, Reg8: 0>
==> 0000000d: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 3, Reg8: 0>
==> 00000011: <CreateGenerator>: <Reg8: 1, Reg8: 1, function_id: 37534>  # Function: [#37534 ?anon_2_close of 845 bytes]: 1 params @ offset 0x008e9304
==> 00000016: <Ret>: <Reg8: 1>


===============

~~~

### Function #34603

Header: => [Function #34603 "?anon_2_checkpointRecording" of 814 bytes]: 2 params, frame size=24, strict=1, exc handler=1, debug info=0  @ offset 0x0086c9d5

~~~text
=> [Function #34603 "?anon_2_checkpointRecording" of 814 bytes]: 2 params, frame size=24, strict=1, exc handler=1, debug info=0  @ offset 0x0086c9d5
  [Exception handlers: [start=0x27, end=0xc6, target=0x2f0] [start=0xd2, end=0xd9, target=0x2f0] [start=0xe5, end=0x100, target=0x2f0] [start=0x10c, end=0x15f, target=0x2f0] [start=0x16b, end=0x172, target=0x2f0] [start=0x17e, end=0x1e1, target=0x2f0] [start=0x1ed, end=0x1f4, target=0x2f0] [start=0x200, end=0x2a2, target=0x2f0] [start=0x2ae, end=0x2c8, target=0x2f0] [start=0x2d4, end=0x2db, target=0x2f0] [start=0x2e7, end=0x2f0, target=0x2f0] ]

Bytecode listing:

==> 00000000: <GetParentEnvironment>: <Reg8: 1, UInt8: 0>
==> 00000003: <LoadFromEnvironment>: <Reg8: 0, Reg8: 1, UInt8: 4>
==> 00000007: <Mov>: <Reg8: 2, Reg8: 0>
==> 0000000a: <LoadConstUInt8>: <Reg8: 4, UInt8: 2>
==> 0000000d: <JStrictEqualLong>: <Addr32: 783, Reg8: 0, Reg8: 4>  # Address: 0000031c
==> 00000014: <LoadParam>: <Reg8: 0, UInt8: 2>
==> 00000017: <LoadParam>: <Reg8: 3, UInt8: 1>
==> 0000001a: <Mov>: <Reg8: 5, Reg8: 2>
==> 0000001d: <LoadConstUInt8>: <Reg8: 6, UInt8: 3>
==> 00000020: <JStrictEqualLong>: <Addr32: 731, Reg8: 5, Reg8: 6>  # Address: 000002fb
==> 00000027: <Mov>: <Reg8: 2, Reg8: 4>
==> 0000002a: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 4, Reg8: 4>
==> 0000002e: <LoadFromEnvironment>: <Reg8: 7, Reg8: 1, UInt8: 3>
==> 00000032: <LoadConstZero>: <Reg8: 10>
==> 00000034: <JStrictEqualLong>: <Addr32: 469, Reg8: 10, Reg8: 7>  # Address: 00000209
==> 0000003b: <LoadConstUInt8>: <Reg8: 5, UInt8: 1>
==> 0000003e: <JStrictEqualLong>: <Addr32: 329, Reg8: 5, Reg8: 7>  # Address: 00000187
==> 00000045: <JStrictEqualLong>: <Addr32: 208, Reg8: 4, Reg8: 7>  # Address: 00000115
==> 0000004c: <JStrictEqualLong>: <Addr32: 162, Reg8: 6, Reg8: 7>  # Address: 000000ee
==> 00000053: <JStrictEqualLong>: <Addr32: 146, Reg8: 3, Reg8: 5>  # Address: 000000e5
==> 0000005a: <JStrictEqual>: <Addr8: 120, Reg8: 3, Reg8: 4>  # Address: 000000d2
==> 0000005e: <LoadFromEnvironment>: <Reg8: 7, Reg8: 1, UInt8: 1>
==> 00000062: <LoadFromEnvironment>: <Reg8: 8, Reg8: 1, UInt8: 2>
==> 00000066: <LoadFromEnvironment>: <Reg8: 9, Reg8: 8, UInt8: 39>
==> 0000006a: <Call1>: <Reg8: 9, Reg8: 9, Reg8: 10>
==> 0000006e: <LoadFromEnvironment>: <Reg8: 11, Reg8: 8, UInt8: 2>
==> 00000072: <GetById>: <Reg8: 10, Reg8: 11, UInt8: 0, string_id: 42213>  # String: 'captureMessage' (Identifier)
==> 00000078: <NewObjectWithBufferLong>: <Reg8: 9, UInt32: 3055, UInt32: 91780>  # Object: {'level': 'info', 'extra': null}
==> 00000082: <NewObjectWithBuffer>: <Reg8: 8, UInt16: 1511, UInt16: 12859>  # Object: {'duration': null}
==> 00000088: <LoadFromEnvironment>: <Reg8: 12, Reg8: 7, UInt8: 2>
==> 0000008c: <GetByIdShort>: <Reg8: 12, Reg8: 12, UInt8: 1, string_id: 80>  # String: 'duration' (Identifier)
==> 00000091: <Negate>: <Reg8: 13, Reg8: 12>
==> 00000094: <LoadConstInt>: <Reg8: 12, Imm32: 1000>
==> 0000009a: <Div>: <Reg8: 12, Reg8: 13, Reg8: 12>
==> 0000009e: <PutOwnBySlotIdx>: <Reg8: 8, Reg8: 12, UInt8: 0>
==> 000000a2: <LoadFromEnvironment>: <Reg8: 14, Reg8: 7, UInt8: 0>
==> 000000a6: <Mov>: <Reg8: 15, Reg8: 8>
==> 000000a9: <CallBuiltin>: <Reg8: 12, UInt8: 46, UInt8: 3>  # Built-in function: [#46 copyDataProperties]
==> 000000ad: <PutOwnBySlotIdx>: <Reg8: 9, Reg8: 8, UInt8: 1>
==> 000000b1: <LoadConstString>: <Reg8: 8, string_id: 9413>  # String: 'Checkpoint' (String)
==> 000000b5: <Call3>: <Reg8: 8, Reg8: 10, Reg8: 11, Reg8: 8, Reg8: 9>
==> 000000bb: <LoadFromEnvironment>: <Reg8: 8, Reg8: 7, UInt8: 2>
==> 000000bf: <Mov>: <Reg8: 2, Reg8: 6>
==> 000000c2: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 4, Reg8: 6>
==> 000000c6: <NewObjectWithBuffer>: <Reg8: 7, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 000000cc: <PutOwnBySlotIdx>: <Reg8: 7, Reg8: 8, UInt8: 0>
==> 000000d0: <Ret>: <Reg8: 7>
==> 000000d2: <Mov>: <Reg8: 2, Reg8: 6>
==> 000000d5: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 4, Reg8: 6>
==> 000000d9: <NewObjectWithBuffer>: <Reg8: 7, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 000000df: <PutOwnBySlotIdx>: <Reg8: 7, Reg8: 0, UInt8: 0>
==> 000000e3: <Ret>: <Reg8: 7>
==> 000000e5: <Mov>: <Reg8: 2, Reg8: 6>
==> 000000e8: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 4, Reg8: 6>
==> 000000ec: <Throw>: <Reg8: 0>
==> 000000ee: <JStrictEqual>: <Addr8: 30, Reg8: 3, Reg8: 5>  # Address: 0000010c
==> 000000f2: <JStrictNotEqualLong>: <Addr32: 360, Reg8: 3, Reg8: 4>  # Address: 0000025a
==> 000000f9: <Mov>: <Reg8: 2, Reg8: 6>
==> 000000fc: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 4, Reg8: 6>
==> 00000100: <NewObjectWithBuffer>: <Reg8: 7, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 00000106: <PutOwnBySlotIdx>: <Reg8: 7, Reg8: 0, UInt8: 0>
==> 0000010a: <Ret>: <Reg8: 7>
==> 0000010c: <Mov>: <Reg8: 2, Reg8: 6>
==> 0000010f: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 4, Reg8: 6>
==> 00000113: <Throw>: <Reg8: 0>
==> 00000115: <JStrictEqual>: <Addr8: 105, Reg8: 3, Reg8: 5>  # Address: 0000017e
==> 00000119: <JStrictEqual>: <Addr8: 82, Reg8: 3, Reg8: 4>  # Address: 0000016b
==> 0000011d: <LoadFromEnvironment>: <Reg8: 7, Reg8: 1, UInt8: 1>
==> 00000121: <LoadFromEnvironment>: <Reg8: 10, Reg8: 1, UInt8: 2>
==> 00000125: <GetGlobalObject>: <Reg8: 8>
==> 00000127: <TryGetById>: <Reg8: 9, Reg8: 8, UInt8: 2, string_id: 44>  # String: 'Promise' (Identifier)
==> 0000012d: <GetById>: <Reg8: 8, Reg8: 9, UInt8: 3, string_id: 41101>  # String: 'all' (Identifier)
==> 00000133: <LoadFromEnvironment>: <Reg8: 10, Reg8: 10, UInt8: 37>
==> 00000137: <GetById>: <Reg8: 11, Reg8: 10, UInt8: 4, string_id: 55340>  # String: 'enabledSensors' (Identifier)
==> 0000013d: <GetByIdShort>: <Reg8: 10, Reg8: 11, UInt8: 5, string_id: 187>  # String: 'map' (Identifier)
==> 00000142: <CreateClosure>: <Reg8: 7, Reg8: 7, function_id: 37536>  # Function: [#37536  of 32 bytes]: 2 params @ offset 0x008e9663
==> 00000147: <Call2>: <Reg8: 7, Reg8: 10, Reg8: 11, Reg8: 7>
==> 0000014c: <Call2>: <Reg8: 8, Reg8: 8, Reg8: 9, Reg8: 7>
==> 00000151: <LoadConstUInt8>: <Reg8: 7, UInt8: 4>
==> 00000154: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 3, Reg8: 7>
==> 00000158: <Mov>: <Reg8: 2, Reg8: 5>
==> 0000015b: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 4, Reg8: 5>
==> 0000015f: <NewObjectWithBuffer>: <Reg8: 7, UInt16: 1687, UInt16: 5019>  # Object: {'value': null, 'done': false}
==> 00000165: <PutOwnBySlotIdx>: <Reg8: 7, Reg8: 8, UInt8: 0>
==> 00000169: <Ret>: <Reg8: 7>
==> 0000016b: <Mov>: <Reg8: 2, Reg8: 6>
==> 0000016e: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 4, Reg8: 6>
==> 00000172: <NewObjectWithBuffer>: <Reg8: 7, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 00000178: <PutOwnBySlotIdx>: <Reg8: 7, Reg8: 0, UInt8: 0>
==> 0000017c: <Ret>: <Reg8: 7>
==> 0000017e: <Mov>: <Reg8: 2, Reg8: 6>
==> 00000181: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 4, Reg8: 6>
==> 00000185: <Throw>: <Reg8: 0>
==> 00000187: <JStrictEqual>: <Addr8: 121, Reg8: 3, Reg8: 5>  # Address: 00000200
==> 0000018b: <JStrictEqual>: <Addr8: 98, Reg8: 3, Reg8: 4>  # Address: 000001ed
==> 0000018f: <LoadFromEnvironment>: <Reg8: 7, Reg8: 1, UInt8: 1>
==> 00000193: <LoadFromEnvironment>: <Reg8: 8, Reg8: 1, UInt8: 2>
==> 00000197: <LoadFromEnvironment>: <Reg8: 8, Reg8: 8, UInt8: 37>
==> 0000019b: <GetById>: <Reg8: 11, Reg8: 8, UInt8: 4, string_id: 55340>  # String: 'enabledSensors' (Identifier)
==> 000001a1: <GetByIdShort>: <Reg8: 10, Reg8: 11, UInt8: 6, string_id: 66>  # String: 'find' (Identifier)
==> 000001a6: <LoadConstUndefined>: <Reg8: 9>
==> 000001a8: <CreateClosure>: <Reg8: 8, Reg8: 9, function_id: 37535>  # Function: [#37535  of 18 bytes]: 2 params @ offset 0x008e9651
==> 000001ad: <Call2>: <Reg8: 8, Reg8: 10, Reg8: 11, Reg8: 8>
==> 000001b2: <StoreToEnvironment>: <Reg8: 7, UInt8: 1, Reg8: 8>
==> 000001b6: <LoadFromEnvironment>: <Reg8: 7, Reg8: 7, UInt8: 1>
==> 000001ba: <JStrictEqualLong>: <Addr32: 160, Reg8: 7, Reg8: 9>  # Address: 0000025a
==> 000001c1: <LoadFromEnvironment>: <Reg8: 7, Reg8: 1, UInt8: 1>
==> 000001c5: <LoadFromEnvironment>: <Reg8: 8, Reg8: 1, UInt8: 2>
==> 000001c9: <LoadFromEnvironment>: <Reg8: 8, Reg8: 8, UInt8: 34>
==> 000001cd: <LoadFromEnvironment>: <Reg8: 7, Reg8: 7, UInt8: 1>
==> 000001d1: <Call2>: <Reg8: 7, Reg8: 8, Reg8: 9, Reg8: 7>
==> 000001d6: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 3, Reg8: 6>
==> 000001da: <Mov>: <Reg8: 2, Reg8: 5>
==> 000001dd: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 4, Reg8: 5>
==> 000001e1: <NewObjectWithBuffer>: <Reg8: 5, UInt16: 1687, UInt16: 5019>  # Object: {'value': null, 'done': false}
==> 000001e7: <PutOwnBySlotIdx>: <Reg8: 5, Reg8: 7, UInt8: 0>
==> 000001eb: <Ret>: <Reg8: 5>
==> 000001ed: <Mov>: <Reg8: 2, Reg8: 6>
==> 000001f0: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 4, Reg8: 6>
==> 000001f4: <NewObjectWithBuffer>: <Reg8: 5, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 000001fa: <PutOwnBySlotIdx>: <Reg8: 5, Reg8: 0, UInt8: 0>
==> 000001fe: <Ret>: <Reg8: 5>
==> 00000200: <Mov>: <Reg8: 2, Reg8: 6>
==> 00000203: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 4, Reg8: 6>
==> 00000207: <Throw>: <Reg8: 0>
==> 00000209: <LoadConstUInt8>: <Reg8: 5, UInt8: 1>
==> 0000020c: <JStrictEqualLong>: <Addr32: 219, Reg8: 3, Reg8: 5>  # Address: 000002e7
==> 00000213: <JStrictEqualLong>: <Addr32: 193, Reg8: 3, Reg8: 4>  # Address: 000002d4
==> 0000021a: <GetParentEnvironment>: <Reg8: 7, UInt8: 1>
==> 0000021d: <StoreToEnvironment>: <Reg8: 1, UInt8: 2, Reg8: 7>
==> 00000221: <CreateEnvironment>: <Reg8: 8, Reg8: 7, UInt32: 3>
==> 00000228: <StoreToEnvironment>: <Reg8: 1, UInt8: 1, Reg8: 8>
==> 0000022c: <LoadFromEnvironment>: <Reg8: 9, Reg8: 1, UInt8: 0>
==> 00000230: <StoreToEnvironment>: <Reg8: 8, UInt8: 0, Reg8: 9>
==> 00000234: <LoadConstUndefined>: <Reg8: 9>
==> 00000236: <StoreNPToEnvironment>: <Reg8: 8, UInt8: 1, Reg8: 9>
==> 0000023a: <StoreNPToEnvironment>: <Reg8: 8, UInt8: 2, Reg8: 9>
==> 0000023e: <LoadFromEnvironment>: <Reg8: 8, Reg8: 7, UInt8: 14>
==> 00000242: <LoadConstNull>: <Reg8: 10>
==> 00000244: <JEqual>: <Addr8: 22, Reg8: 8, Reg8: 10>  # Address: 0000025a
==> 00000248: <LoadFromEnvironment>: <Reg8: 11, Reg8: 7, UInt8: 14>
==> 0000024c: <GetById>: <Reg8: 8, Reg8: 11, UInt8: 7, string_id: 55083>  # String: 'getURI' (Identifier)
==> 00000252: <Call1>: <Reg8: 8, Reg8: 8, Reg8: 11>
==> 00000256: <JNotEqual>: <Addr8: 88, Reg8: 8, Reg8: 10>  # Address: 000002ae
==> 0000025a: <LoadFromEnvironment>: <Reg8: 12, Reg8: 1, UInt8: 1>
==> 0000025e: <LoadFromEnvironment>: <Reg8: 8, Reg8: 1, UInt8: 2>
==> 00000262: <LoadFromEnvironment>: <Reg8: 10, Reg8: 8, UInt8: 23>
==> 00000266: <LoadConstUndefined>: <Reg8: 11>
==> 00000268: <Call1>: <Reg8: 10, Reg8: 10, Reg8: 11>
==> 0000026c: <StoreToEnvironment>: <Reg8: 12, UInt8: 2, Reg8: 10>
==> 00000270: <GetGlobalObject>: <Reg8: 10>
==> 00000272: <TryGetById>: <Reg8: 10, Reg8: 10, UInt8: 8, string_id: 13>  # String: 'Date' (Identifier)
==> 00000278: <CreateThisForNew>: <Reg8: 12, Reg8: 10, UInt8: 9>
==> 0000027c: <Mov>: <Reg8: 16, Reg8: 12>
==> 0000027f: <Construct>: <Reg8: 10, Reg8: 10, UInt8: 1>
==> 00000283: <SelectObject>: <Reg8: 10, Reg8: 12, Reg8: 10>
==> 00000287: <StoreToEnvironment>: <Reg8: 8, UInt8: 15, Reg8: 10>
==> 0000028b: <LoadFromEnvironment>: <Reg8: 8, Reg8: 8, UInt8: 32>
==> 0000028f: <Call2>: <Reg8: 10, Reg8: 8, Reg8: 11, Reg8: 10>
==> 00000294: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 3, Reg8: 4>
==> 00000298: <LoadConstUInt8>: <Reg8: 8, UInt8: 1>
==> 0000029b: <Mov>: <Reg8: 2, Reg8: 8>
==> 0000029e: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 4, Reg8: 8>
==> 000002a2: <NewObjectWithBuffer>: <Reg8: 8, UInt16: 1687, UInt16: 5019>  # Object: {'value': null, 'done': false}
==> 000002a8: <PutOwnBySlotIdx>: <Reg8: 8, Reg8: 10, UInt8: 0>
==> 000002ac: <Ret>: <Reg8: 8>
==> 000002ae: <LoadFromEnvironment>: <Reg8: 8, Reg8: 7, UInt8: 36>
==> 000002b2: <NewObjectWithBuffer>: <Reg8: 7, UInt16: 5755, UInt16: 5021>  # Object: {'keepSessionActive': true}
==> 000002b8: <Call2>: <Reg8: 7, Reg8: 8, Reg8: 9, Reg8: 7>
==> 000002bd: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 3, Reg8: 5>
==> 000002c1: <Mov>: <Reg8: 2, Reg8: 5>
==> 000002c4: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 4, Reg8: 5>
==> 000002c8: <NewObjectWithBuffer>: <Reg8: 5, UInt16: 1687, UInt16: 5019>  # Object: {'value': null, 'done': false}
==> 000002ce: <PutOwnBySlotIdx>: <Reg8: 5, Reg8: 7, UInt8: 0>
==> 000002d2: <Ret>: <Reg8: 5>
==> 000002d4: <Mov>: <Reg8: 2, Reg8: 6>
==> 000002d7: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 4, Reg8: 6>
==> 000002db: <NewObjectWithBuffer>: <Reg8: 5, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 000002e1: <PutOwnBySlotIdx>: <Reg8: 5, Reg8: 0, UInt8: 0>
==> 000002e5: <Ret>: <Reg8: 5>
==> 000002e7: <Mov>: <Reg8: 2, Reg8: 6>
==> 000002ea: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 4, Reg8: 6>
==> 000002ee: <Throw>: <Reg8: 0>
==> 000002f0: <Catch>: <Reg8: 5>
==> 000002f2: <Mov>: <Reg8: 2, Reg8: 6>
==> 000002f5: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 4, Reg8: 6>
==> 000002f9: <Throw>: <Reg8: 5>
==> 000002fb: <LoadConstUInt8>: <Reg8: 5, UInt8: 1>
==> 000002fe: <JStrictEqual>: <Addr8: 28, Reg8: 3, Reg8: 5>  # Address: 0000031a
==> 00000302: <JStrictEqual>: <Addr8: 12, Reg8: 3, Reg8: 4>  # Address: 0000030e
==> 00000306: <NewObjectWithBuffer>: <Reg8: 3, UInt16: 1687, UInt16: 51849>  # Object: {'value': undefined, 'done': true}
==> 0000030c: <Ret>: <Reg8: 3>
==> 0000030e: <NewObjectWithBuffer>: <Reg8: 3, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 00000314: <PutOwnBySlotIdx>: <Reg8: 3, Reg8: 0, UInt8: 0>
==> 00000318: <Ret>: <Reg8: 3>
==> 0000031a: <Throw>: <Reg8: 0>
==> 0000031c: <LoadConstUInt8>: <Reg8: 0, UInt8: 3>
==> 0000031f: <Mov>: <Reg8: 2, Reg8: 0>
==> 00000322: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 4, Reg8: 0>
==> 00000326: <LoadConstString>: <Reg8: 15, string_id: 16103>  # String: 'Generator functions may not be called on executing generators' (String)
==> 0000032a: <CallBuiltin>: <Reg8: 0, UInt8: 44, UInt8: 2>  # Built-in function: [#44 throwTypeError]


===============

~~~

### Function #34607

Header: => [Function #34607 "?anon_0_setupAudio" of 299 bytes]: 2 params, frame size=22, strict=1, exc handler=1, debug info=0  @ offset 0x0086d8b2

~~~text
=> [Function #34607 "?anon_0_setupAudio" of 299 bytes]: 2 params, frame size=22, strict=1, exc handler=1, debug info=0  @ offset 0x0086d8b2
  [Exception handlers: [start=0x31, end=0x57, target=0xd8] [start=0x5f, end=0x6a, target=0xd8] [start=0x76, end=0xb0, target=0xd8] [start=0xbc, end=0xc3, target=0xd8] [start=0xcf, end=0xd8, target=0xd8] ]

Bytecode listing:

==> 00000000: <GetParentEnvironment>: <Reg8: 1, UInt8: 0>
==> 00000003: <LoadFromEnvironment>: <Reg8: 0, Reg8: 1, UInt8: 1>
==> 00000007: <Mov>: <Reg8: 2, Reg8: 0>
==> 0000000a: <LoadConstUInt8>: <Reg8: 4, UInt8: 2>
==> 0000000d: <JStrictEqualLong>: <Addr32: 268, Reg8: 0, Reg8: 4>  # Address: 00000119
==> 00000014: <LoadParam>: <Reg8: 0, UInt8: 2>
==> 00000017: <LoadParam>: <Reg8: 3, UInt8: 1>
==> 0000001a: <Mov>: <Reg8: 11, Reg8: 2>
==> 0000001d: <LoadConstUInt8>: <Reg8: 7, UInt8: 3>
==> 00000020: <LoadConstUInt8>: <Reg8: 5, UInt8: 1>
==> 00000023: <LoadConstZero>: <Reg8: 10>
==> 00000025: <GetParentEnvironment>: <Reg8: 9, UInt8: 1>
==> 00000028: <LoadConstUndefined>: <Reg8: 8>
==> 0000002a: <JStrictEqualLong>: <Addr32: 209, Reg8: 11, Reg8: 7>  # Address: 000000fb
==> 00000031: <Mov>: <Reg8: 2, Reg8: 4>
==> 00000034: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 1, Reg8: 4>
==> 00000038: <LoadFromEnvironment>: <Reg8: 11, Reg8: 1, UInt8: 2>
==> 0000003c: <JStrictEqual>: <Addr8: 80, Reg8: 10, Reg8: 11>  # Address: 0000008c
==> 00000040: <JStrictEqual>: <Addr8: 63, Reg8: 5, Reg8: 11>  # Address: 0000007f
==> 00000044: <JStrictEqual>: <Addr8: 50, Reg8: 3, Reg8: 5>  # Address: 00000076
==> 00000048: <JStrictEqual>: <Addr8: 23, Reg8: 3, Reg8: 4>  # Address: 0000005f
==> 0000004c: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 4, Reg8: 10>
==> 00000050: <Mov>: <Reg8: 2, Reg8: 7>
==> 00000053: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 1, Reg8: 7>
==> 00000057: <NewObjectWithBuffer>: <Reg8: 11, UInt16: 1687, UInt16: 51849>  # Object: {'value': undefined, 'done': true}
==> 0000005d: <Ret>: <Reg8: 11>
==> 0000005f: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 4, Reg8: 10>
==> 00000063: <Mov>: <Reg8: 2, Reg8: 7>
==> 00000066: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 1, Reg8: 7>
==> 0000006a: <NewObjectWithBuffer>: <Reg8: 11, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 00000070: <PutOwnBySlotIdx>: <Reg8: 11, Reg8: 0, UInt8: 0>
==> 00000074: <Ret>: <Reg8: 11>
==> 00000076: <Mov>: <Reg8: 2, Reg8: 7>
==> 00000079: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 1, Reg8: 7>
==> 0000007d: <Throw>: <Reg8: 0>
==> 0000007f: <LoadFromEnvironment>: <Reg8: 11, Reg8: 1, UInt8: 3>
==> 00000083: <Mov>: <Reg8: 6, Reg8: 11>
==> 00000086: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 4, Reg8: 10>
==> 0000008a: <Throw>: <Reg8: 11>
==> 0000008c: <JStrictEqual>: <Addr8: 67, Reg8: 3, Reg8: 5>  # Address: 000000cf
==> 00000090: <JStrictEqual>: <Addr8: 44, Reg8: 3, Reg8: 4>  # Address: 000000bc
==> 00000094: <LoadFromEnvironment>: <Reg8: 12, Reg8: 1, UInt8: 0>
==> 00000098: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 4, Reg8: 5>
==> 0000009c: <LoadFromEnvironment>: <Reg8: 11, Reg8: 9, UInt8: 35>
==> 000000a0: <Call2>: <Reg8: 12, Reg8: 11, Reg8: 8, Reg8: 12>
==> 000000a5: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 2, Reg8: 4>
==> 000000a9: <Mov>: <Reg8: 2, Reg8: 5>
==> 000000ac: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 1, Reg8: 5>
==> 000000b0: <NewObjectWithBuffer>: <Reg8: 11, UInt16: 1687, UInt16: 5019>  # Object: {'value': null, 'done': false}
==> 000000b6: <PutOwnBySlotIdx>: <Reg8: 11, Reg8: 12, UInt8: 0>
==> 000000ba: <Ret>: <Reg8: 11>
==> 000000bc: <Mov>: <Reg8: 2, Reg8: 7>
==> 000000bf: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 1, Reg8: 7>
==> 000000c3: <NewObjectWithBuffer>: <Reg8: 11, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 000000c9: <PutOwnBySlotIdx>: <Reg8: 11, Reg8: 0, UInt8: 0>
==> 000000cd: <Ret>: <Reg8: 11>
==> 000000cf: <Mov>: <Reg8: 2, Reg8: 7>
==> 000000d2: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 1, Reg8: 7>
==> 000000d6: <Throw>: <Reg8: 0>
==> 000000d8: <Catch>: <Reg8: 11>
==> 000000da: <Mov>: <Reg8: 6, Reg8: 11>
==> 000000dd: <StoreToEnvironment>: <Reg8: 1, UInt8: 3, Reg8: 11>
==> 000000e1: <LoadFromEnvironment>: <Reg8: 11, Reg8: 1, UInt8: 4>
==> 000000e5: <JStrictEqual>: <Addr8: 13, Reg8: 10, Reg8: 11>  # Address: 000000f2
==> 000000e9: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 2, Reg8: 5>
==> 000000ed: <JmpLong>: <Addr32: -188>  # Address: 00000031
==> 000000f2: <Mov>: <Reg8: 2, Reg8: 7>
==> 000000f5: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 1, Reg8: 7>
==> 000000f9: <Throw>: <Reg8: 6>
==> 000000fb: <JStrictEqual>: <Addr8: 28, Reg8: 3, Reg8: 5>  # Address: 00000117
==> 000000ff: <JStrictEqual>: <Addr8: 12, Reg8: 3, Reg8: 4>  # Address: 0000010b
==> 00000103: <NewObjectWithBuffer>: <Reg8: 3, UInt16: 1687, UInt16: 51849>  # Object: {'value': undefined, 'done': true}
==> 00000109: <Ret>: <Reg8: 3>
==> 0000010b: <NewObjectWithBuffer>: <Reg8: 3, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 00000111: <PutOwnBySlotIdx>: <Reg8: 3, Reg8: 0, UInt8: 0>
==> 00000115: <Ret>: <Reg8: 3>
==> 00000117: <Throw>: <Reg8: 0>
==> 00000119: <LoadConstUInt8>: <Reg8: 0, UInt8: 3>
==> 0000011c: <Mov>: <Reg8: 2, Reg8: 0>
==> 0000011f: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 1, Reg8: 0>
==> 00000123: <LoadConstString>: <Reg8: 13, string_id: 16103>  # String: 'Generator functions may not be called on executing generators' (String)
==> 00000127: <CallBuiltin>: <Reg8: 0, UInt8: 44, UInt8: 2>  # Built-in function: [#44 throwTypeError]


===============

~~~

### Function #34608

Header: => [Function #34608 "?anon_2_setupAudioInner" of 1122 bytes]: 2 params, frame size=35, strict=1, exc handler=1, debug info=0  @ offset 0x0086d9dd

~~~text
=> [Function #34608 "?anon_2_setupAudioInner" of 1122 bytes]: 2 params, frame size=35, strict=1, exc handler=1, debug info=0  @ offset 0x0086d9dd
  [Exception handlers: [start=0x4b, end=0x8f, target=0x40f] [start=0x9b, end=0x119, target=0x40f] [start=0x125, end=0x12c, target=0x40f] [start=0x138, end=0x15d, target=0x40f] [start=0x169, end=0x197, target=0x40f] [start=0x1a3, end=0x1ae, target=0x40f] [start=0x1ba, end=0x224, target=0x40f] [start=0x22c, end=0x26a, target=0x40f] [start=0x276, end=0x36f, target=0x40f] [start=0x37b, end=0x382, target=0x40f] [start=0x38e, end=0x3e7, target=0x40f] [start=0x3f3, end=0x3fa, target=0x40f] [start=0x406, end=0x40f, target=0x40f] ]

Bytecode listing:

==> 00000000: <GetParentEnvironment>: <Reg8: 1, UInt8: 0>
==> 00000003: <LoadFromEnvironment>: <Reg8: 0, Reg8: 1, UInt8: 6>
==> 00000007: <Mov>: <Reg8: 2, Reg8: 0>
==> 0000000a: <LoadConstUInt8>: <Reg8: 4, UInt8: 2>
==> 0000000d: <JStrictEqualLong>: <Addr32: 1091, Reg8: 0, Reg8: 4>  # Address: 00000450
==> 00000014: <LoadParam>: <Reg8: 0, UInt8: 2>
==> 00000017: <LoadParam>: <Reg8: 3, UInt8: 1>
==> 0000001a: <Mov>: <Reg8: 20, Reg8: 2>
==> 0000001d: <LoadConstUInt8>: <Reg8: 7, UInt8: 3>
==> 00000020: <LoadConstZero>: <Reg8: 19>
==> 00000022: <GetParentEnvironment>: <Reg8: 18, UInt8: 1>
==> 00000025: <LoadConstUndefined>: <Reg8: 17>
==> 00000027: <LoadConstUInt8>: <Reg8: 5, UInt8: 1>
==> 0000002a: <LoadConstNull>: <Reg8: 16>
==> 0000002c: <LoadConstString>: <Reg8: 15, string_id: 41148>  # String: 'disable' (Identifier)
==> 00000030: <LoadConstFalse>: <Reg8: 14>
==> 00000032: <LoadConstUInt8>: <Reg8: 13, UInt8: 100>
==> 00000035: <LoadConstString>: <Reg8: 12, string_id: 46538>  # String: 'lossless' (Identifier)
==> 00000039: <LoadConstUInt8>: <Reg8: 11, UInt8: 5>
==> 0000003c: <GetGlobalObject>: <Reg8: 10>
==> 0000003e: <LoadConstUInt8>: <Reg8: 9, UInt8: 4>
==> 00000041: <LoadConstUInt8>: <Reg8: 8, UInt8: 6>
==> 00000044: <JStrictEqualLong>: <Addr32: 1006, Reg8: 20, Reg8: 7>  # Address: 00000432
==> 0000004b: <Mov>: <Reg8: 2, Reg8: 4>
==> 0000004e: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 4>
==> 00000052: <LoadFromEnvironment>: <Reg8: 20, Reg8: 1, UInt8: 5>
==> 00000056: <JStrictEqualLong>: <Addr32: 833, Reg8: 19, Reg8: 20>  # Address: 00000397
==> 0000005d: <JStrictEqualLong>: <Addr32: 537, Reg8: 5, Reg8: 20>  # Address: 00000276
==> 00000064: <JStrictEqualLong>: <Addr32: 351, Reg8: 4, Reg8: 20>  # Address: 000001c3
==> 0000006b: <JStrictEqualLong>: <Addr32: 263, Reg8: 7, Reg8: 20>  # Address: 00000172
==> 00000072: <JStrictEqualLong>: <Addr32: 207, Reg8: 9, Reg8: 20>  # Address: 00000141
==> 00000079: <JStrictEqual>: <Addr8: 43, Reg8: 11, Reg8: 20>  # Address: 000000a4
==> 0000007d: <JStrictEqual>: <Addr8: 30, Reg8: 3, Reg8: 5>  # Address: 0000009b
==> 00000081: <JStrictNotEqualLong>: <Addr32: 365, Reg8: 3, Reg8: 4>  # Address: 000001ee
==> 00000088: <Mov>: <Reg8: 2, Reg8: 7>
==> 0000008b: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 7>
==> 0000008f: <NewObjectWithBuffer>: <Reg8: 20, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 00000095: <PutOwnBySlotIdx>: <Reg8: 20, Reg8: 0, UInt8: 0>
==> 00000099: <Ret>: <Reg8: 20>
==> 0000009b: <Mov>: <Reg8: 2, Reg8: 7>
==> 0000009e: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 7>
==> 000000a2: <Throw>: <Reg8: 0>
==> 000000a4: <JStrictEqualLong>: <Addr32: 148, Reg8: 3, Reg8: 5>  # Address: 00000138
==> 000000ab: <JStrictEqual>: <Addr8: 122, Reg8: 3, Reg8: 4>  # Address: 00000125
==> 000000af: <LoadFromEnvironment>: <Reg8: 20, Reg8: 1, UInt8: 1>
==> 000000b3: <LoadFromEnvironment>: <Reg8: 21, Reg8: 20, UInt8: 2>
==> 000000b7: <JmpFalseLong>: <Addr32: 311, Reg8: 21>  # Address: 000001ee
==> 000000bd: <LoadFromEnvironment>: <Reg8: 21, Reg8: 1, UInt8: 2>
==> 000000c1: <LoadFromEnvironment>: <Reg8: 22, Reg8: 21, UInt8: 21>
==> 000000c5: <JmpTrueLong>: <Addr32: 297, Reg8: 22>  # Address: 000001ee
==> 000000cb: <LoadFromEnvironment>: <Reg8: 23, Reg8: 21, UInt8: 24>
==> 000000cf: <LoadFromEnvironment>: <Reg8: 22, Reg8: 20, UInt8: 2>
==> 000000d3: <Call2>: <Reg8: 22, Reg8: 23, Reg8: 19, Reg8: 22>
==> 000000d8: <GetByIdShort>: <Reg8: 22, Reg8: 22, UInt8: 0, string_id: 196>  # String: 'uri' (Identifier)
==> 000000dd: <StoreToEnvironment>: <Reg8: 20, UInt8: 3, Reg8: 22>
==> 000000e1: <LoadFromEnvironment>: <Reg8: 21, Reg8: 21, UInt8: 7>
==> 000000e5: <GetByIdShort>: <Reg8: 21, Reg8: 21, UInt8: 1, string_id: 88>  # String: 'default' (Identifier)
==> 000000ea: <GetById>: <Reg8: 22, Reg8: 21, UInt8: 2, string_id: 42476>  # String: 'fs' (Identifier)
==> 000000f0: <GetById>: <Reg8: 21, Reg8: 22, UInt8: 3, string_id: 48140>  # String: 'unlink' (Identifier)
==> 000000f6: <LoadFromEnvironment>: <Reg8: 20, Reg8: 20, UInt8: 3>
==> 000000fa: <Call2>: <Reg8: 22, Reg8: 21, Reg8: 22, Reg8: 20>
==> 000000ff: <GetByIdShort>: <Reg8: 21, Reg8: 22, UInt8: 4, string_id: 32>  # String: 'catch' (Identifier)
==> 00000104: <CreateClosure>: <Reg8: 20, Reg8: 17, function_id: 37553>  # Function: [#37553  of 4 bytes]: 1 params @ offset 0x003fff86
==> 00000109: <Call2>: <Reg8: 21, Reg8: 21, Reg8: 22, Reg8: 20>
==> 0000010e: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 5, Reg8: 8>
==> 00000112: <Mov>: <Reg8: 2, Reg8: 5>
==> 00000115: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 5>
==> 00000119: <NewObjectWithBuffer>: <Reg8: 20, UInt16: 1687, UInt16: 5019>  # Object: {'value': null, 'done': false}
==> 0000011f: <PutOwnBySlotIdx>: <Reg8: 20, Reg8: 21, UInt8: 0>
==> 00000123: <Ret>: <Reg8: 20>
==> 00000125: <Mov>: <Reg8: 2, Reg8: 7>
==> 00000128: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 7>
==> 0000012c: <NewObjectWithBuffer>: <Reg8: 20, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 00000132: <PutOwnBySlotIdx>: <Reg8: 20, Reg8: 0, UInt8: 0>
==> 00000136: <Ret>: <Reg8: 20>
==> 00000138: <Mov>: <Reg8: 2, Reg8: 7>
==> 0000013b: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 7>
==> 0000013f: <Throw>: <Reg8: 0>
==> 00000141: <JStrictEqual>: <Addr8: 40, Reg8: 3, Reg8: 5>  # Address: 00000169
==> 00000145: <JStrictEqual>: <Addr8: 13, Reg8: 3, Reg8: 4>  # Address: 00000152
==> 00000149: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 4, Reg8: 19>
==> 0000014d: <JmpLong>: <Addr32: 208>  # Address: 0000021d
==> 00000152: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 4, Reg8: 19>
==> 00000156: <Mov>: <Reg8: 2, Reg8: 7>
==> 00000159: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 7>
==> 0000015d: <NewObjectWithBuffer>: <Reg8: 20, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 00000163: <PutOwnBySlotIdx>: <Reg8: 20, Reg8: 0, UInt8: 0>
==> 00000167: <Ret>: <Reg8: 20>
==> 00000169: <Mov>: <Reg8: 2, Reg8: 7>
==> 0000016c: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 7>
==> 00000170: <Throw>: <Reg8: 0>
==> 00000172: <JStrictEqual>: <Addr8: 72, Reg8: 3, Reg8: 5>  # Address: 000001ba
==> 00000176: <JStrictEqual>: <Addr8: 45, Reg8: 3, Reg8: 4>  # Address: 000001a3
==> 0000017a: <LoadFromEnvironment>: <Reg8: 20, Reg8: 1, UInt8: 2>
==> 0000017e: <LoadFromEnvironment>: <Reg8: 21, Reg8: 20, UInt8: 14>
==> 00000182: <GetById>: <Reg8: 20, Reg8: 21, UInt8: 5, string_id: 56160>  # String: 'startAsync' (Identifier)
==> 00000188: <Call1>: <Reg8: 21, Reg8: 20, Reg8: 21>
==> 0000018c: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 5, Reg8: 9>
==> 00000190: <Mov>: <Reg8: 2, Reg8: 5>
==> 00000193: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 5>
==> 00000197: <NewObjectWithBuffer>: <Reg8: 20, UInt16: 1687, UInt16: 5019>  # Object: {'value': null, 'done': false}
==> 0000019d: <PutOwnBySlotIdx>: <Reg8: 20, Reg8: 21, UInt8: 0>
==> 000001a1: <Ret>: <Reg8: 20>
==> 000001a3: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 4, Reg8: 19>
==> 000001a7: <Mov>: <Reg8: 2, Reg8: 7>
==> 000001aa: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 7>
==> 000001ae: <NewObjectWithBuffer>: <Reg8: 20, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 000001b4: <PutOwnBySlotIdx>: <Reg8: 20, Reg8: 0, UInt8: 0>
==> 000001b8: <Ret>: <Reg8: 20>
==> 000001ba: <Mov>: <Reg8: 2, Reg8: 7>
==> 000001bd: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 7>
==> 000001c1: <Throw>: <Reg8: 0>
==> 000001c3: <LoadFromEnvironment>: <Reg8: 20, Reg8: 1, UInt8: 1>
==> 000001c7: <LoadFromEnvironment>: <Reg8: 21, Reg8: 1, UInt8: 2>
==> 000001cb: <LoadFromEnvironment>: <Reg8: 22, Reg8: 1, UInt8: 3>
==> 000001cf: <Mov>: <Reg8: 6, Reg8: 22>
==> 000001d2: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 4, Reg8: 19>
==> 000001d6: <StoreToEnvironment>: <Reg8: 20, UInt8: 4, Reg8: 22>
==> 000001da: <LoadFromEnvironment>: <Reg8: 22, Reg8: 21, UInt8: 14>
==> 000001de: <StoreToEnvironment>: <Reg8: 20, UInt8: 1, Reg8: 22>
==> 000001e2: <StoreNPToEnvironment>: <Reg8: 21, UInt8: 14, Reg8: 16>
==> 000001e6: <LoadFromEnvironment>: <Reg8: 20, Reg8: 20, UInt8: 1>
==> 000001ea: <JNotEqual>: <Addr8: 66, Reg8: 20, Reg8: 16>  # Address: 0000022c
==> 000001ee: <LoadFromEnvironment>: <Reg8: 20, Reg8: 1, UInt8: 1>
==> 000001f2: <LoadFromEnvironment>: <Reg8: 21, Reg8: 1, UInt8: 2>
==> 000001f6: <LoadFromEnvironment>: <Reg8: 23, Reg8: 21, UInt8: 2>
==> 000001fa: <GetById>: <Reg8: 22, Reg8: 23, UInt8: 6, string_id: 42214>  # String: 'captureException' (Identifier)
==> 00000200: <LoadFromEnvironment>: <Reg8: 21, Reg8: 20, UInt8: 4>
==> 00000204: <Call2>: <Reg8: 21, Reg8: 22, Reg8: 23, Reg8: 21>
==> 00000209: <TryGetById>: <Reg8: 22, Reg8: 10, UInt8: 7, string_id: 126>  # String: 'console' (Identifier)
==> 0000020f: <GetByIdShort>: <Reg8: 21, Reg8: 22, UInt8: 8, string_id: 110>  # String: 'log' (Identifier)
==> 00000214: <LoadFromEnvironment>: <Reg8: 20, Reg8: 20, UInt8: 4>
==> 00000218: <Call2>: <Reg8: 20, Reg8: 21, Reg8: 22, Reg8: 20>
==> 0000021d: <Mov>: <Reg8: 2, Reg8: 7>
==> 00000220: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 7>
==> 00000224: <NewObjectWithBuffer>: <Reg8: 20, UInt16: 1687, UInt16: 51849>  # Object: {'value': undefined, 'done': true}
==> 0000022a: <Ret>: <Reg8: 20>
==> 0000022c: <LoadFromEnvironment>: <Reg8: 20, Reg8: 1, UInt8: 1>
==> 00000230: <LoadFromEnvironment>: <Reg8: 22, Reg8: 20, UInt8: 1>
==> 00000234: <GetById>: <Reg8: 21, Reg8: 22, UInt8: 9, string_id: 55083>  # String: 'getURI' (Identifier)
==> 0000023a: <Call1>: <Reg8: 21, Reg8: 21, Reg8: 22>
==> 0000023e: <StoreToEnvironment>: <Reg8: 20, UInt8: 2, Reg8: 21>
==> 00000242: <LoadFromEnvironment>: <Reg8: 21, Reg8: 20, UInt8: 1>
==> 00000246: <GetById>: <Reg8: 20, Reg8: 21, UInt8: 10, string_id: 58183>  # String: 'stopAndUnloadAsync' (Identifier)
==> 0000024c: <Call1>: <Reg8: 22, Reg8: 20, Reg8: 21>
==> 00000250: <GetByIdShort>: <Reg8: 21, Reg8: 22, UInt8: 4, string_id: 32>  # String: 'catch' (Identifier)
==> 00000255: <CreateClosure>: <Reg8: 20, Reg8: 17, function_id: 37552>  # Function: [#37552  of 4 bytes]: 1 params @ offset 0x003fff86
==> 0000025a: <Call2>: <Reg8: 21, Reg8: 21, Reg8: 22, Reg8: 20>
==> 0000025f: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 5, Reg8: 11>
==> 00000263: <Mov>: <Reg8: 2, Reg8: 5>
==> 00000266: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 5>
==> 0000026a: <NewObjectWithBuffer>: <Reg8: 20, UInt16: 1687, UInt16: 5019>  # Object: {'value': null, 'done': false}
==> 00000270: <PutOwnBySlotIdx>: <Reg8: 20, Reg8: 21, UInt8: 0>
==> 00000274: <Ret>: <Reg8: 20>
==> 00000276: <JStrictEqualLong>: <Addr32: 280, Reg8: 3, Reg8: 5>  # Address: 0000038e
==> 0000027d: <JStrictEqualLong>: <Addr32: 254, Reg8: 3, Reg8: 4>  # Address: 0000037b
==> 00000284: <LoadFromEnvironment>: <Reg8: 21, Reg8: 1, UInt8: 1>
==> 00000288: <LoadFromEnvironment>: <Reg8: 20, Reg8: 1, UInt8: 2>
==> 0000028c: <StoreNPToEnvironment>: <Reg8: 20, UInt8: 28, Reg8: 16>
==> 00000290: <LoadFromEnvironment>: <Reg8: 22, Reg8: 20, UInt8: 0>
==> 00000294: <GetById>: <Reg8: 22, Reg8: 22, UInt8: 11, string_id: 46563>  # String: 'Audio' (Identifier)
==> 0000029a: <GetById>: <Reg8: 22, Reg8: 22, UInt8: 12, string_id: 42845>  # String: 'Recording' (Identifier)
==> 000002a0: <CreateThisForNew>: <Reg8: 23, Reg8: 22, UInt8: 13>
==> 000002a4: <Mov>: <Reg8: 27, Reg8: 23>
==> 000002a7: <Construct>: <Reg8: 22, Reg8: 22, UInt8: 1>
==> 000002ab: <SelectObject>: <Reg8: 22, Reg8: 23, Reg8: 22>
==> 000002af: <StoreToEnvironment>: <Reg8: 20, UInt8: 14, Reg8: 22>
==> 000002b3: <LoadFromEnvironment>: <Reg8: 21, Reg8: 21, UInt8: 0>
==> 000002b7: <GetById>: <Reg8: 21, Reg8: 21, UInt8: 14, string_id: 49831>  # String: 'quality' (Identifier)
==> 000002bd: <StrictNeq>: <Reg8: 21, Reg8: 21, Reg8: 15>
==> 000002c1: <StoreNPToEnvironment>: <Reg8: 20, UInt8: 20, Reg8: 21>
==> 000002c5: <StoreNPToEnvironment>: <Reg8: 20, UInt8: 21, Reg8: 14>
==> 000002c9: <LoadFromEnvironment>: <Reg8: 20, Reg8: 1, UInt8: 1>
==> 000002cd: <LoadFromEnvironment>: <Reg8: 21, Reg8: 1, UInt8: 2>
==> 000002d1: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 4, Reg8: 5>
==> 000002d5: <LoadFromEnvironment>: <Reg8: 23, Reg8: 21, UInt8: 14>
==> 000002d9: <GetById>: <Reg8: 22, Reg8: 23, UInt8: 15, string_id: 60234>  # String: 'setProgressUpdateInterval' (Identifier)
==> 000002df: <Call2>: <Reg8: 22, Reg8: 22, Reg8: 23, Reg8: 13>
==> 000002e4: <LoadFromEnvironment>: <Reg8: 24, Reg8: 21, UInt8: 14>
==> 000002e8: <GetById>: <Reg8: 23, Reg8: 24, UInt8: 16, string_id: 59726>  # String: 'setOnRecordingStatusUpdate' (Identifier)
==> 000002ee: <LoadFromEnvironment>: <Reg8: 22, Reg8: 21, UInt8: 29>
==> 000002f2: <Call2>: <Reg8: 22, Reg8: 23, Reg8: 24, Reg8: 22>
==> 000002f7: <LoadFromEnvironment>: <Reg8: 22, Reg8: 21, UInt8: 14>
==> 000002fb: <GetById>: <Reg8: 21, Reg8: 22, UInt8: 17, string_id: 50782>  # String: 'prepareToRecordAsync' (Identifier)
==> 00000301: <LoadFromEnvironment>: <Reg8: 20, Reg8: 20, UInt8: 0>
==> 00000305: <GetById>: <Reg8: 20, Reg8: 20, UInt8: 14, string_id: 49831>  # String: 'quality' (Identifier)
==> 0000030b: <JStrictEqual>: <Addr8: 32, Reg8: 20, Reg8: 12>  # Address: 0000032b
==> 0000030f: <LoadFromEnvironment>: <Reg8: 20, Reg8: 1, UInt8: 2>
==> 00000313: <LoadFromEnvironment>: <Reg8: 20, Reg8: 20, UInt8: 0>
==> 00000317: <GetById>: <Reg8: 20, Reg8: 20, UInt8: 11, string_id: 46563>  # String: 'Audio' (Identifier)
==> 0000031d: <GetById>: <Reg8: 20, Reg8: 20, UInt8: 18, string_id: 57858>  # String: 'RecordingOptionsPresets' (Identifier)
==> 00000323: <GetById>: <Reg8: 24, Reg8: 20, UInt8: 19, string_id: 55373>  # String: 'LOW_QUALITY' (Identifier)
==> 00000329: <Jmp>: <Addr8: 28>  # Address: 00000345
==> 0000032b: <LoadFromEnvironment>: <Reg8: 20, Reg8: 1, UInt8: 2>
==> 0000032f: <LoadFromEnvironment>: <Reg8: 20, Reg8: 20, UInt8: 0>
==> 00000333: <GetById>: <Reg8: 20, Reg8: 20, UInt8: 11, string_id: 46563>  # String: 'Audio' (Identifier)
==> 00000339: <GetById>: <Reg8: 20, Reg8: 20, UInt8: 18, string_id: 57858>  # String: 'RecordingOptionsPresets' (Identifier)
==> 0000033f: <GetById>: <Reg8: 24, Reg8: 20, UInt8: 20, string_id: 55370>  # String: 'HIGH_QUALITY' (Identifier)
==> 00000345: <NewObject>: <Reg8: 20>
==> 00000347: <LoadFromEnvironment>: <Reg8: 23, Reg8: 1, UInt8: 2>
==> 0000034b: <Mov>: <Reg8: 26, Reg8: 20>
==> 0000034e: <Mov>: <Reg8: 25, Reg8: 24>
==> 00000351: <CallBuiltin>: <Reg8: 24, UInt8: 46, UInt8: 3>  # Built-in function: [#46 copyDataProperties]
==> 00000355: <LoadFromEnvironment>: <Reg8: 23, Reg8: 23, UInt8: 21>
==> 00000359: <DefineOwnById>: <Reg8: 20, Reg8: 23, UInt8: 0, UInt16: 46861>
==> 0000035f: <Call2>: <Reg8: 21, Reg8: 21, Reg8: 22, Reg8: 20>
==> 00000364: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 5, Reg8: 7>
==> 00000368: <Mov>: <Reg8: 2, Reg8: 5>
==> 0000036b: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 5>
==> 0000036f: <NewObjectWithBuffer>: <Reg8: 20, UInt16: 1687, UInt16: 5019>  # Object: {'value': null, 'done': false}
==> 00000375: <PutOwnBySlotIdx>: <Reg8: 20, Reg8: 21, UInt8: 0>
==> 00000379: <Ret>: <Reg8: 20>
==> 0000037b: <Mov>: <Reg8: 2, Reg8: 7>
==> 0000037e: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 7>
==> 00000382: <NewObjectWithBuffer>: <Reg8: 20, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 00000388: <PutOwnBySlotIdx>: <Reg8: 20, Reg8: 0, UInt8: 0>
==> 0000038c: <Ret>: <Reg8: 20>
==> 0000038e: <Mov>: <Reg8: 2, Reg8: 7>
==> 00000391: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 7>
==> 00000395: <Throw>: <Reg8: 0>
==> 00000397: <JStrictEqual>: <Addr8: 111, Reg8: 3, Reg8: 5>  # Address: 00000406
==> 0000039b: <JStrictEqual>: <Addr8: 88, Reg8: 3, Reg8: 4>  # Address: 000003f3
==> 0000039f: <StoreToEnvironment>: <Reg8: 1, UInt8: 2, Reg8: 18>
==> 000003a3: <CreateTopLevelEnvironment>: <Reg8: 20, UInt32: 5>
==> 000003a9: <StoreToEnvironment>: <Reg8: 1, UInt8: 1, Reg8: 20>
==> 000003ad: <LoadFromEnvironment>: <Reg8: 21, Reg8: 1, UInt8: 0>
==> 000003b1: <StoreToEnvironment>: <Reg8: 20, UInt8: 0, Reg8: 21>
==> 000003b5: <StoreNPToEnvironment>: <Reg8: 20, UInt8: 1, Reg8: 17>
==> 000003b9: <StoreNPToEnvironment>: <Reg8: 20, UInt8: 2, Reg8: 17>
==> 000003bd: <StoreNPToEnvironment>: <Reg8: 20, UInt8: 3, Reg8: 17>
==> 000003c1: <LoadFromEnvironment>: <Reg8: 20, Reg8: 18, UInt8: 0>
==> 000003c5: <GetById>: <Reg8: 22, Reg8: 20, UInt8: 11, string_id: 46563>  # String: 'Audio' (Identifier)
==> 000003cb: <GetById>: <Reg8: 21, Reg8: 22, UInt8: 21, string_id: 52394>  # String: 'setAudioModeAsync' (Identifier)
==> 000003d1: <NewObjectWithBuffer>: <Reg8: 20, UInt16: 5759, UInt16: 44265>  # Object: {'allowsRecordingIOS': true, 'staysActiveInBackground': true, 'playsInSilentModeIOS': true}
==> 000003d7: <Call2>: <Reg8: 21, Reg8: 21, Reg8: 22, Reg8: 20>
==> 000003dc: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 5, Reg8: 5>
==> 000003e0: <Mov>: <Reg8: 2, Reg8: 5>
==> 000003e3: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 5>
==> 000003e7: <NewObjectWithBuffer>: <Reg8: 20, UInt16: 1687, UInt16: 5019>  # Object: {'value': null, 'done': false}
==> 000003ed: <PutOwnBySlotIdx>: <Reg8: 20, Reg8: 21, UInt8: 0>
==> 000003f1: <Ret>: <Reg8: 20>
==> 000003f3: <Mov>: <Reg8: 2, Reg8: 7>
==> 000003f6: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 7>
==> 000003fa: <NewObjectWithBuffer>: <Reg8: 20, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 00000400: <PutOwnBySlotIdx>: <Reg8: 20, Reg8: 0, UInt8: 0>
==> 00000404: <Ret>: <Reg8: 20>
==> 00000406: <Mov>: <Reg8: 2, Reg8: 7>
==> 00000409: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 7>
==> 0000040d: <Throw>: <Reg8: 0>
==> 0000040f: <Catch>: <Reg8: 20>
==> 00000411: <Mov>: <Reg8: 6, Reg8: 20>
==> 00000414: <StoreToEnvironment>: <Reg8: 1, UInt8: 3, Reg8: 20>
==> 00000418: <LoadFromEnvironment>: <Reg8: 20, Reg8: 1, UInt8: 4>
==> 0000041c: <JStrictEqual>: <Addr8: 13, Reg8: 19, Reg8: 20>  # Address: 00000429
==> 00000420: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 5, Reg8: 4>
==> 00000424: <JmpLong>: <Addr32: -985>  # Address: 0000004b
==> 00000429: <Mov>: <Reg8: 2, Reg8: 7>
==> 0000042c: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 7>
==> 00000430: <Throw>: <Reg8: 6>
==> 00000432: <JStrictEqual>: <Addr8: 28, Reg8: 3, Reg8: 5>  # Address: 0000044e
==> 00000436: <JStrictEqual>: <Addr8: 12, Reg8: 3, Reg8: 4>  # Address: 00000442
==> 0000043a: <NewObjectWithBuffer>: <Reg8: 3, UInt16: 1687, UInt16: 51849>  # Object: {'value': undefined, 'done': true}
==> 00000440: <Ret>: <Reg8: 3>
==> 00000442: <NewObjectWithBuffer>: <Reg8: 3, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 00000448: <PutOwnBySlotIdx>: <Reg8: 3, Reg8: 0, UInt8: 0>
==> 0000044c: <Ret>: <Reg8: 3>
==> 0000044e: <Throw>: <Reg8: 0>
==> 00000450: <LoadConstUInt8>: <Reg8: 0, UInt8: 3>
==> 00000453: <Mov>: <Reg8: 2, Reg8: 0>
==> 00000456: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 0>
==> 0000045a: <LoadConstString>: <Reg8: 26, string_id: 16103>  # String: 'Generator functions may not be called on executing generators' (String)
==> 0000045e: <CallBuiltin>: <Reg8: 0, UInt8: 44, UInt8: 2>  # Built-in function: [#44 throwTypeError]


===============

~~~

### Function #34609

Header: => [Function #34609 "?anon_0_stopAudio" of 869 bytes]: 1 params, frame size=32, strict=1, exc handler=1, debug info=0  @ offset 0x0086de3f

~~~text
=> [Function #34609 "?anon_0_stopAudio" of 869 bytes]: 1 params, frame size=32, strict=1, exc handler=1, debug info=0  @ offset 0x0086de3f
  [Exception handlers: [start=0x3e, end=0x8b, target=0x305] [start=0x97, end=0xbe, target=0x305] [start=0xca, end=0x120, target=0x305] [start=0x12c, end=0x167, target=0x305] [start=0x173, end=0x186, target=0x305] [start=0x192, end=0x1ec, target=0x305] [start=0x1f4, end=0x272, target=0x305] [start=0x27e, end=0x285, target=0x305] [start=0x291, end=0x2e1, target=0x305] [start=0x2e9, end=0x2f0, target=0x305] [start=0x2fc, end=0x305, target=0x305] ]

Bytecode listing:

==> 00000000: <GetParentEnvironment>: <Reg8: 1, UInt8: 0>
==> 00000003: <LoadFromEnvironment>: <Reg8: 0, Reg8: 1, UInt8: 6>
==> 00000007: <Mov>: <Reg8: 2, Reg8: 0>
==> 0000000a: <LoadConstUInt8>: <Reg8: 4, UInt8: 2>
==> 0000000d: <JStrictEqualLong>: <Addr32: 838, Reg8: 0, Reg8: 4>  # Address: 00000353
==> 00000014: <LoadParam>: <Reg8: 0, UInt8: 2>
==> 00000017: <LoadParam>: <Reg8: 3, UInt8: 1>
==> 0000001a: <Mov>: <Reg8: 17, Reg8: 2>
==> 0000001d: <LoadConstUInt8>: <Reg8: 7, UInt8: 3>
==> 00000020: <LoadConstUInt8>: <Reg8: 5, UInt8: 1>
==> 00000023: <LoadConstZero>: <Reg8: 16>
==> 00000025: <LoadConstUndefined>: <Reg8: 15>
==> 00000027: <GetParentEnvironment>: <Reg8: 13, UInt8: 1>
==> 0000002a: <LoadConstUInt8>: <Reg8: 12, UInt8: 4>
==> 0000002d: <LoadConstNull>: <Reg8: 11>
==> 0000002f: <GetGlobalObject>: <Reg8: 10>
==> 00000031: <LoadConstUInt8>: <Reg8: 9, UInt8: 5>
==> 00000034: <LoadConstUInt8>: <Reg8: 8, UInt8: 6>
==> 00000037: <JStrictEqualLong>: <Addr32: 766, Reg8: 17, Reg8: 7>  # Address: 00000335
==> 0000003e: <Mov>: <Reg8: 2, Reg8: 4>
==> 00000041: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 4>
==> 00000045: <LoadFromEnvironment>: <Reg8: 17, Reg8: 1, UInt8: 5>
==> 00000049: <JStrictEqualLong>: <Addr32: 593, Reg8: 16, Reg8: 17>  # Address: 0000029a
==> 00000050: <JStrictEqualLong>: <Addr32: 441, Reg8: 5, Reg8: 17>  # Address: 00000209
==> 00000057: <JStrictEqualLong>: <Addr32: 413, Reg8: 4, Reg8: 17>  # Address: 000001f4
==> 0000005e: <JStrictEqualLong>: <Addr32: 317, Reg8: 7, Reg8: 17>  # Address: 0000019b
==> 00000065: <JStrictEqual>: <Addr8: 110, Reg8: 12, Reg8: 17>  # Address: 000000d3
==> 00000069: <JStrictEqual>: <Addr8: 55, Reg8: 9, Reg8: 17>  # Address: 000000a0
==> 0000006d: <JStrictEqual>: <Addr8: 42, Reg8: 3, Reg8: 5>  # Address: 00000097
==> 00000071: <JStrictNotEqualLong>: <Addr32: 187, Reg8: 3, Reg8: 4>  # Address: 0000012c
==> 00000078: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 4, Reg8: 16>
==> 0000007c: <LoadFromEnvironment>: <Reg8: 17, Reg8: 1, UInt8: 2>
==> 00000080: <StoreNPToEnvironment>: <Reg8: 17, UInt8: 14, Reg8: 11>
==> 00000084: <Mov>: <Reg8: 2, Reg8: 7>
==> 00000087: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 7>
==> 0000008b: <NewObjectWithBuffer>: <Reg8: 17, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 00000091: <PutOwnBySlotIdx>: <Reg8: 17, Reg8: 0, UInt8: 0>
==> 00000095: <Ret>: <Reg8: 17>
==> 00000097: <Mov>: <Reg8: 2, Reg8: 7>
==> 0000009a: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 7>
==> 0000009e: <Throw>: <Reg8: 0>
==> 000000a0: <JStrictEqual>: <Addr8: 42, Reg8: 3, Reg8: 5>  # Address: 000000ca
==> 000000a4: <JStrictNotEqualLong>: <Addr32: 136, Reg8: 3, Reg8: 4>  # Address: 0000012c
==> 000000ab: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 4, Reg8: 16>
==> 000000af: <LoadFromEnvironment>: <Reg8: 17, Reg8: 1, UInt8: 2>
==> 000000b3: <StoreNPToEnvironment>: <Reg8: 17, UInt8: 14, Reg8: 11>
==> 000000b7: <Mov>: <Reg8: 2, Reg8: 7>
==> 000000ba: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 7>
==> 000000be: <NewObjectWithBuffer>: <Reg8: 17, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 000000c4: <PutOwnBySlotIdx>: <Reg8: 17, Reg8: 0, UInt8: 0>
==> 000000c8: <Ret>: <Reg8: 17>
==> 000000ca: <Mov>: <Reg8: 2, Reg8: 7>
==> 000000cd: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 7>
==> 000000d1: <Throw>: <Reg8: 0>
==> 000000d3: <JStrictEqualLong>: <Addr32: 191, Reg8: 3, Reg8: 5>  # Address: 00000192
==> 000000da: <JStrictEqualLong>: <Addr32: 153, Reg8: 3, Reg8: 4>  # Address: 00000173
==> 000000e1: <LoadFromEnvironment>: <Reg8: 18, Reg8: 1, UInt8: 2>
==> 000000e5: <LoadFromEnvironment>: <Reg8: 17, Reg8: 18, UInt8: 20>
==> 000000e9: <JmpTrue>: <Addr8: 76, Reg8: 17>  # Address: 00000135
==> 000000ec: <LoadFromEnvironment>: <Reg8: 17, Reg8: 18, UInt8: 21>
==> 000000f0: <JmpTrue>: <Addr8: 60, Reg8: 17>  # Address: 0000012c
==> 000000f3: <LoadFromEnvironment>: <Reg8: 17, Reg8: 1, UInt8: 1>
==> 000000f7: <LoadFromEnvironment>: <Reg8: 19, Reg8: 18, UInt8: 7>
==> 000000fb: <GetByIdShort>: <Reg8: 19, Reg8: 19, UInt8: 0, string_id: 88>  # String: 'default' (Identifier)
==> 00000100: <GetById>: <Reg8: 20, Reg8: 19, UInt8: 1, string_id: 42476>  # String: 'fs' (Identifier)
==> 00000106: <GetById>: <Reg8: 19, Reg8: 20, UInt8: 2, string_id: 48140>  # String: 'unlink' (Identifier)
==> 0000010c: <LoadFromEnvironment>: <Reg8: 17, Reg8: 17, UInt8: 1>
==> 00000110: <Call2>: <Reg8: 19, Reg8: 19, Reg8: 20, Reg8: 17>
==> 00000115: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 5, Reg8: 8>
==> 00000119: <Mov>: <Reg8: 2, Reg8: 5>
==> 0000011c: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 5>
==> 00000120: <NewObjectWithBuffer>: <Reg8: 17, UInt16: 1687, UInt16: 5019>  # Object: {'value': null, 'done': false}
==> 00000126: <PutOwnBySlotIdx>: <Reg8: 17, Reg8: 19, UInt8: 0>
==> 0000012a: <Ret>: <Reg8: 17>
==> 0000012c: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 4, Reg8: 5>
==> 00000130: <JmpLong>: <Addr32: 169>  # Address: 000001d9
==> 00000135: <LoadFromEnvironment>: <Reg8: 17, Reg8: 1, UInt8: 1>
==> 00000139: <LoadFromEnvironment>: <Reg8: 18, Reg8: 18, UInt8: 7>
==> 0000013d: <GetByIdShort>: <Reg8: 18, Reg8: 18, UInt8: 0, string_id: 88>  # String: 'default' (Identifier)
==> 00000142: <GetById>: <Reg8: 20, Reg8: 18, UInt8: 1, string_id: 42476>  # String: 'fs' (Identifier)
==> 00000148: <GetById>: <Reg8: 19, Reg8: 20, UInt8: 3, string_id: 52168>  # String: 'mv' (Identifier)
==> 0000014e: <LoadFromEnvironment>: <Reg8: 18, Reg8: 17, UInt8: 1>
==> 00000152: <LoadFromEnvironment>: <Reg8: 17, Reg8: 17, UInt8: 2>
==> 00000156: <Call3>: <Reg8: 18, Reg8: 19, Reg8: 20, Reg8: 18, Reg8: 17>
==> 0000015c: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 5, Reg8: 9>
==> 00000160: <Mov>: <Reg8: 2, Reg8: 5>
==> 00000163: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 5>
==> 00000167: <NewObjectWithBuffer>: <Reg8: 17, UInt16: 1687, UInt16: 5019>  # Object: {'value': null, 'done': false}
==> 0000016d: <PutOwnBySlotIdx>: <Reg8: 17, Reg8: 18, UInt8: 0>
==> 00000171: <Ret>: <Reg8: 17>
==> 00000173: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 4, Reg8: 16>
==> 00000177: <LoadFromEnvironment>: <Reg8: 17, Reg8: 1, UInt8: 2>
==> 0000017b: <StoreNPToEnvironment>: <Reg8: 17, UInt8: 14, Reg8: 11>
==> 0000017f: <Mov>: <Reg8: 2, Reg8: 7>
==> 00000182: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 7>
==> 00000186: <NewObjectWithBuffer>: <Reg8: 17, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 0000018c: <PutOwnBySlotIdx>: <Reg8: 17, Reg8: 0, UInt8: 0>
==> 00000190: <Ret>: <Reg8: 17>
==> 00000192: <Mov>: <Reg8: 2, Reg8: 7>
==> 00000195: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 7>
==> 00000199: <Throw>: <Reg8: 0>
==> 0000019b: <LoadFromEnvironment>: <Reg8: 17, Reg8: 1, UInt8: 1>
==> 0000019f: <LoadFromEnvironment>: <Reg8: 18, Reg8: 1, UInt8: 2>
==> 000001a3: <LoadFromEnvironment>: <Reg8: 19, Reg8: 1, UInt8: 3>
==> 000001a7: <Mov>: <Reg8: 6, Reg8: 19>
==> 000001aa: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 4, Reg8: 5>
==> 000001ae: <StoreToEnvironment>: <Reg8: 17, UInt8: 3, Reg8: 19>
==> 000001b2: <LoadFromEnvironment>: <Reg8: 20, Reg8: 18, UInt8: 2>
==> 000001b6: <GetById>: <Reg8: 19, Reg8: 20, UInt8: 4, string_id: 42214>  # String: 'captureException' (Identifier)
==> 000001bc: <LoadFromEnvironment>: <Reg8: 18, Reg8: 17, UInt8: 3>
==> 000001c0: <Call2>: <Reg8: 18, Reg8: 19, Reg8: 20, Reg8: 18>
==> 000001c5: <TryGetById>: <Reg8: 19, Reg8: 10, UInt8: 5, string_id: 126>  # String: 'console' (Identifier)
==> 000001cb: <GetByIdShort>: <Reg8: 18, Reg8: 19, UInt8: 6, string_id: 110>  # String: 'log' (Identifier)
==> 000001d0: <LoadFromEnvironment>: <Reg8: 17, Reg8: 17, UInt8: 3>
==> 000001d4: <Call2>: <Reg8: 17, Reg8: 18, Reg8: 19, Reg8: 17>
==> 000001d9: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 4, Reg8: 16>
==> 000001dd: <LoadFromEnvironment>: <Reg8: 17, Reg8: 1, UInt8: 2>
==> 000001e1: <StoreNPToEnvironment>: <Reg8: 17, UInt8: 14, Reg8: 11>
==> 000001e5: <Mov>: <Reg8: 2, Reg8: 7>
==> 000001e8: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 7>
==> 000001ec: <NewObjectWithBuffer>: <Reg8: 17, UInt16: 1687, UInt16: 51849>  # Object: {'value': undefined, 'done': true}
==> 000001f2: <Ret>: <Reg8: 17>
==> 000001f4: <LoadFromEnvironment>: <Reg8: 18, Reg8: 1, UInt8: 2>
==> 000001f8: <LoadFromEnvironment>: <Reg8: 17, Reg8: 1, UInt8: 3>
==> 000001fc: <Mov>: <Reg8: 6, Reg8: 17>
==> 000001ff: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 4, Reg8: 16>
==> 00000203: <StoreNPToEnvironment>: <Reg8: 18, UInt8: 14, Reg8: 11>
==> 00000207: <Throw>: <Reg8: 17>
==> 00000209: <JStrictEqualLong>: <Addr32: 136, Reg8: 3, Reg8: 5>  # Address: 00000291
==> 00000210: <JStrictEqual>: <Addr8: 110, Reg8: 3, Reg8: 4>  # Address: 0000027e
==> 00000214: <LoadFromEnvironment>: <Reg8: 20, Reg8: 1, UInt8: 1>
==> 00000218: <LoadFromEnvironment>: <Reg8: 17, Reg8: 1, UInt8: 2>
==> 0000021c: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 4, Reg8: 4>
==> 00000220: <LoadFromEnvironment>: <Reg8: 19, Reg8: 17, UInt8: 24>
==> 00000224: <LoadFromEnvironment>: <Reg8: 21, Reg8: 17, UInt8: 14>
==> 00000228: <GetById>: <Reg8: 18, Reg8: 21, UInt8: 7, string_id: 55083>  # String: 'getURI' (Identifier)
==> 0000022e: <Call1>: <Reg8: 18, Reg8: 18, Reg8: 21>
==> 00000232: <Call2>: <Reg8: 18, Reg8: 19, Reg8: 16, Reg8: 18>
==> 00000237: <GetByIdShort>: <Reg8: 19, Reg8: 18, UInt8: 8, string_id: 196>  # String: 'uri' (Identifier)
==> 0000023c: <StoreToEnvironment>: <Reg8: 20, UInt8: 1, Reg8: 19>
==> 00000240: <GetById>: <Reg8: 18, Reg8: 18, UInt8: 9, string_id: 54977>  # String: 'audioPath' (Identifier)
==> 00000246: <StoreToEnvironment>: <Reg8: 20, UInt8: 2, Reg8: 18>
==> 0000024a: <LoadFromEnvironment>: <Reg8: 19, Reg8: 17, UInt8: 14>
==> 0000024e: <GetById>: <Reg8: 18, Reg8: 19, UInt8: 10, string_id: 58183>  # String: 'stopAndUnloadAsync' (Identifier)
==> 00000254: <NewObjectWithBuffer>: <Reg8: 17, UInt16: 5755, UInt16: 12859>  # Object: {'keepSessionActive': null}
==> 0000025a: <LoadFromEnvironment>: <Reg8: 20, Reg8: 20, UInt8: 0>
==> 0000025e: <PutOwnBySlotIdx>: <Reg8: 17, Reg8: 20, UInt8: 0>
==> 00000262: <Call2>: <Reg8: 18, Reg8: 18, Reg8: 19, Reg8: 17>
==> 00000267: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 5, Reg8: 12>
==> 0000026b: <Mov>: <Reg8: 2, Reg8: 5>
==> 0000026e: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 5>
==> 00000272: <NewObjectWithBuffer>: <Reg8: 17, UInt16: 1687, UInt16: 5019>  # Object: {'value': null, 'done': false}
==> 00000278: <PutOwnBySlotIdx>: <Reg8: 17, Reg8: 18, UInt8: 0>
==> 0000027c: <Ret>: <Reg8: 17>
==> 0000027e: <Mov>: <Reg8: 2, Reg8: 7>
==> 00000281: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 7>
==> 00000285: <NewObjectWithBuffer>: <Reg8: 17, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 0000028b: <PutOwnBySlotIdx>: <Reg8: 17, Reg8: 0, UInt8: 0>
==> 0000028f: <Ret>: <Reg8: 17>
==> 00000291: <Mov>: <Reg8: 2, Reg8: 7>
==> 00000294: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 7>
==> 00000298: <Throw>: <Reg8: 0>
==> 0000029a: <JStrictEqual>: <Addr8: 98, Reg8: 3, Reg8: 5>  # Address: 000002fc
==> 0000029e: <JStrictEqual>: <Addr8: 75, Reg8: 3, Reg8: 4>  # Address: 000002e9
==> 000002a2: <StoreToEnvironment>: <Reg8: 1, UInt8: 2, Reg8: 13>
==> 000002a6: <CreateTopLevelEnvironment>: <Reg8: 17, UInt32: 4>
==> 000002ac: <StoreToEnvironment>: <Reg8: 1, UInt8: 1, Reg8: 17>
==> 000002b0: <StoreNPToEnvironment>: <Reg8: 17, UInt8: 0, Reg8: 15>
==> 000002b4: <LoadFromEnvironment>: <Reg8: 18, Reg8: 1, UInt8: 0>
==> 000002b8: <JStrictNotEqual>: <Addr8: 6, Reg8: 18, Reg8: 15>  # Address: 000002be
==> 000002bc: <NewObject>: <Reg8: 18>
==> 000002be: <GetById>: <Reg8: 18, Reg8: 18, UInt8: 11, string_id: 62665>  # String: 'keepSessionActive' (Identifier)
==> 000002c4: <JStrictNotEqual>: <Addr8: 6, Reg8: 18, Reg8: 15>  # Address: 000002ca
==> 000002c8: <LoadConstFalse>: <Reg8: 18>
==> 000002ca: <StoreToEnvironment>: <Reg8: 17, UInt8: 0, Reg8: 18>
==> 000002ce: <StoreNPToEnvironment>: <Reg8: 17, UInt8: 1, Reg8: 15>
==> 000002d2: <StoreNPToEnvironment>: <Reg8: 17, UInt8: 2, Reg8: 15>
==> 000002d6: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 5, Reg8: 5>
==> 000002da: <Mov>: <Reg8: 2, Reg8: 5>
==> 000002dd: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 5>
==> 000002e1: <NewObjectWithBuffer>: <Reg8: 17, UInt16: 1687, UInt16: 62686>  # Object: {'value': undefined, 'done': false}
==> 000002e7: <Ret>: <Reg8: 17>
==> 000002e9: <Mov>: <Reg8: 2, Reg8: 7>
==> 000002ec: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 7>
==> 000002f0: <NewObjectWithBuffer>: <Reg8: 17, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 000002f6: <PutOwnBySlotIdx>: <Reg8: 17, Reg8: 0, UInt8: 0>
==> 000002fa: <Ret>: <Reg8: 17>
==> 000002fc: <Mov>: <Reg8: 2, Reg8: 7>
==> 000002ff: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 7>
==> 00000303: <Throw>: <Reg8: 0>
==> 00000305: <Catch>: <Reg8: 17>
==> 00000307: <Mov>: <Reg8: 6, Reg8: 17>
==> 0000030a: <StoreToEnvironment>: <Reg8: 1, UInt8: 3, Reg8: 17>
==> 0000030e: <LoadFromEnvironment>: <Reg8: 17, Reg8: 1, UInt8: 4>
==> 00000312: <JStrictEqual>: <Addr8: 26, Reg8: 16, Reg8: 17>  # Address: 0000032c
==> 00000316: <JStrictEqual>: <Addr8: 13, Reg8: 5, Reg8: 17>  # Address: 00000323
==> 0000031a: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 5, Reg8: 7>
==> 0000031e: <JmpLong>: <Addr32: -736>  # Address: 0000003e
==> 00000323: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 5, Reg8: 4>
==> 00000327: <JmpLong>: <Addr32: -745>  # Address: 0000003e
==> 0000032c: <Mov>: <Reg8: 2, Reg8: 7>
==> 0000032f: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 7>
==> 00000333: <Throw>: <Reg8: 6>
==> 00000335: <JStrictEqual>: <Addr8: 28, Reg8: 3, Reg8: 5>  # Address: 00000351
==> 00000339: <JStrictEqual>: <Addr8: 12, Reg8: 3, Reg8: 4>  # Address: 00000345
==> 0000033d: <NewObjectWithBuffer>: <Reg8: 3, UInt16: 1687, UInt16: 51849>  # Object: {'value': undefined, 'done': true}
==> 00000343: <Ret>: <Reg8: 3>
==> 00000345: <NewObjectWithBuffer>: <Reg8: 3, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 0000034b: <PutOwnBySlotIdx>: <Reg8: 3, Reg8: 0, UInt8: 0>
==> 0000034f: <Ret>: <Reg8: 3>
==> 00000351: <Throw>: <Reg8: 0>
==> 00000353: <LoadConstUInt8>: <Reg8: 0, UInt8: 3>
==> 00000356: <Mov>: <Reg8: 2, Reg8: 0>
==> 00000359: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 0>
==> 0000035d: <LoadConstString>: <Reg8: 23, string_id: 16103>  # String: 'Generator functions may not be called on executing generators' (String)
==> 00000361: <CallBuiltin>: <Reg8: 0, UInt8: 44, UInt8: 2>  # Built-in function: [#44 throwTypeError]


===============

~~~

### Function #35909

Header: => [Function #35909 "?anon_0_checkpoint" of 370 bytes]: 3 params, frame size=25, strict=1, exc handler=1, debug info=0  @ offset 0x008ac2f0

~~~text
=> [Function #35909 "?anon_0_checkpoint" of 370 bytes]: 3 params, frame size=25, strict=1, exc handler=1, debug info=0  @ offset 0x008ac2f0
  [Exception handlers: [start=0x33, end=0x61, target=0x11f] [start=0x69, end=0x7c, target=0x11f] [start=0x88, end=0xce, target=0x11f] [start=0xd6, end=0xf7, target=0x11f] [start=0x103, end=0x10a, target=0x11f] [start=0x116, end=0x11f, target=0x11f] ]

Bytecode listing:

==> 00000000: <GetParentEnvironment>: <Reg8: 1, UInt8: 0>
==> 00000003: <LoadFromEnvironment>: <Reg8: 0, Reg8: 1, UInt8: 6>
==> 00000007: <Mov>: <Reg8: 2, Reg8: 0>
==> 0000000a: <LoadConstUInt8>: <Reg8: 4, UInt8: 2>
==> 0000000d: <JStrictEqualLong>: <Addr32: 339, Reg8: 0, Reg8: 4>  # Address: 00000160
==> 00000014: <LoadParam>: <Reg8: 0, UInt8: 2>
==> 00000017: <LoadParam>: <Reg8: 3, UInt8: 1>
==> 0000001a: <Mov>: <Reg8: 12, Reg8: 2>
==> 0000001d: <LoadConstUInt8>: <Reg8: 7, UInt8: 3>
==> 00000020: <LoadConstUInt8>: <Reg8: 5, UInt8: 1>
==> 00000023: <LoadConstZero>: <Reg8: 11>
==> 00000025: <LoadConstUndefined>: <Reg8: 10>
==> 00000027: <GetParentEnvironment>: <Reg8: 9, UInt8: 1>
==> 0000002a: <LoadConstNull>: <Reg8: 8>
==> 0000002c: <JStrictEqualLong>: <Addr32: 278, Reg8: 12, Reg8: 7>  # Address: 00000142
==> 00000033: <Mov>: <Reg8: 2, Reg8: 4>
==> 00000036: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 4>
==> 0000003a: <LoadFromEnvironment>: <Reg8: 12, Reg8: 1, UInt8: 3>
==> 0000003e: <JStrictEqual>: <Addr8: 104, Reg8: 11, Reg8: 12>  # Address: 000000a6
==> 00000042: <JStrictEqual>: <Addr8: 79, Reg8: 5, Reg8: 12>  # Address: 00000091
==> 00000046: <JStrictEqual>: <Addr8: 66, Reg8: 3, Reg8: 5>  # Address: 00000088
==> 0000004a: <JStrictEqual>: <Addr8: 31, Reg8: 3, Reg8: 4>  # Address: 00000069
==> 0000004e: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 5, Reg8: 11>
==> 00000052: <LoadFromEnvironment>: <Reg8: 12, Reg8: 1, UInt8: 2>
==> 00000056: <StoreNPToEnvironment>: <Reg8: 12, UInt8: 140, Reg8: 8>
==> 0000005a: <Mov>: <Reg8: 2, Reg8: 7>
==> 0000005d: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 7>
==> 00000061: <NewObjectWithBuffer>: <Reg8: 12, UInt16: 1687, UInt16: 51849>  # Object: {'value': undefined, 'done': true}
==> 00000067: <Ret>: <Reg8: 12>
==> 00000069: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 5, Reg8: 11>
==> 0000006d: <LoadFromEnvironment>: <Reg8: 12, Reg8: 1, UInt8: 2>
==> 00000071: <StoreNPToEnvironment>: <Reg8: 12, UInt8: 140, Reg8: 8>
==> 00000075: <Mov>: <Reg8: 2, Reg8: 7>
==> 00000078: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 7>
==> 0000007c: <NewObjectWithBuffer>: <Reg8: 12, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 00000082: <PutOwnBySlotIdx>: <Reg8: 12, Reg8: 0, UInt8: 0>
==> 00000086: <Ret>: <Reg8: 12>
==> 00000088: <Mov>: <Reg8: 2, Reg8: 7>
==> 0000008b: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 7>
==> 0000008f: <Throw>: <Reg8: 0>
==> 00000091: <LoadFromEnvironment>: <Reg8: 13, Reg8: 1, UInt8: 2>
==> 00000095: <LoadFromEnvironment>: <Reg8: 12, Reg8: 1, UInt8: 4>
==> 00000099: <Mov>: <Reg8: 6, Reg8: 12>
==> 0000009c: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 5, Reg8: 11>
==> 000000a0: <StoreNPToEnvironment>: <Reg8: 13, UInt8: 140, Reg8: 8>
==> 000000a4: <Throw>: <Reg8: 12>
==> 000000a6: <JStrictEqual>: <Addr8: 112, Reg8: 3, Reg8: 5>  # Address: 00000116
==> 000000aa: <JStrictEqual>: <Addr8: 89, Reg8: 3, Reg8: 4>  # Address: 00000103
==> 000000ae: <StoreToEnvironment>: <Reg8: 1, UInt8: 2, Reg8: 9>
==> 000000b2: <LoadFromEnvironment>: <Reg8: 14, Reg8: 1, UInt8: 0>
==> 000000b6: <LoadFromEnvironment>: <Reg8: 13, Reg8: 1, UInt8: 1>
==> 000000ba: <LoadFromEnvironment>: <Reg8: 12, Reg8: 9, UInt8: 67>
==> 000000be: <GetById>: <Reg8: 12, Reg8: 12, UInt8: 0, string_id: 48594>  # String: 'isRecording' (Identifier)
==> 000000c4: <JmpTrue>: <Addr8: 18, Reg8: 12>  # Address: 000000d6
==> 000000c7: <Mov>: <Reg8: 2, Reg8: 7>
==> 000000ca: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 7>
==> 000000ce: <NewObjectWithBuffer>: <Reg8: 12, UInt16: 1687, UInt16: 51849>  # Object: {'value': undefined, 'done': true}
==> 000000d4: <Ret>: <Reg8: 12>
==> 000000d6: <LoadFromEnvironment>: <Reg8: 12, Reg8: 9, UInt8: 153>
==> 000000da: <Call3>: <Reg8: 12, Reg8: 12, Reg8: 10, Reg8: 14, Reg8: 13>
==> 000000e0: <StoreToEnvironment>: <Reg8: 9, UInt8: 140, Reg8: 12>
==> 000000e4: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 5, Reg8: 5>
==> 000000e8: <LoadFromEnvironment>: <Reg8: 13, Reg8: 9, UInt8: 140>
==> 000000ec: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 3, Reg8: 4>
==> 000000f0: <Mov>: <Reg8: 2, Reg8: 5>
==> 000000f3: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 5>
==> 000000f7: <NewObjectWithBuffer>: <Reg8: 12, UInt16: 1687, UInt16: 5019>  # Object: {'value': null, 'done': false}
==> 000000fd: <PutOwnBySlotIdx>: <Reg8: 12, Reg8: 13, UInt8: 0>
==> 00000101: <Ret>: <Reg8: 12>
==> 00000103: <Mov>: <Reg8: 2, Reg8: 7>
==> 00000106: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 7>
==> 0000010a: <NewObjectWithBuffer>: <Reg8: 12, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 00000110: <PutOwnBySlotIdx>: <Reg8: 12, Reg8: 0, UInt8: 0>
==> 00000114: <Ret>: <Reg8: 12>
==> 00000116: <Mov>: <Reg8: 2, Reg8: 7>
==> 00000119: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 7>
==> 0000011d: <Throw>: <Reg8: 0>
==> 0000011f: <Catch>: <Reg8: 12>
==> 00000121: <Mov>: <Reg8: 6, Reg8: 12>
==> 00000124: <StoreToEnvironment>: <Reg8: 1, UInt8: 4, Reg8: 12>
==> 00000128: <LoadFromEnvironment>: <Reg8: 12, Reg8: 1, UInt8: 5>
==> 0000012c: <JStrictEqual>: <Addr8: 13, Reg8: 11, Reg8: 12>  # Address: 00000139
==> 00000130: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 3, Reg8: 5>
==> 00000134: <JmpLong>: <Addr32: -257>  # Address: 00000033
==> 00000139: <Mov>: <Reg8: 2, Reg8: 7>
==> 0000013c: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 7>
==> 00000140: <Throw>: <Reg8: 6>
==> 00000142: <JStrictEqual>: <Addr8: 28, Reg8: 3, Reg8: 5>  # Address: 0000015e
==> 00000146: <JStrictEqual>: <Addr8: 12, Reg8: 3, Reg8: 4>  # Address: 00000152
==> 0000014a: <NewObjectWithBuffer>: <Reg8: 3, UInt16: 1687, UInt16: 51849>  # Object: {'value': undefined, 'done': true}
==> 00000150: <Ret>: <Reg8: 3>
==> 00000152: <NewObjectWithBuffer>: <Reg8: 3, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 00000158: <PutOwnBySlotIdx>: <Reg8: 3, Reg8: 0, UInt8: 0>
==> 0000015c: <Ret>: <Reg8: 3>
==> 0000015e: <Throw>: <Reg8: 0>
==> 00000160: <LoadConstUInt8>: <Reg8: 0, UInt8: 3>
==> 00000163: <Mov>: <Reg8: 2, Reg8: 0>
==> 00000166: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 0>
==> 0000016a: <LoadConstString>: <Reg8: 16, string_id: 16103>  # String: 'Generator functions may not be called on executing generators' (String)
==> 0000016e: <CallBuiltin>: <Reg8: 0, UInt8: 44, UInt8: 2>  # Built-in function: [#44 throwTypeError]


===============

~~~

### Function #35910

Header: => [Function #35910 "?anon_0_splitRecording" of 921 bytes]: 3 params, frame size=35, strict=1, exc handler=1, debug info=0  @ offset 0x008ac462

~~~text
=> [Function #35910 "?anon_0_splitRecording" of 921 bytes]: 3 params, frame size=35, strict=1, exc handler=1, debug info=0  @ offset 0x008ac462
  [Exception handlers: [start=0x44, end=0x7e, target=0x346] [start=0x8a, end=0xa9, target=0x346] [start=0xb5, end=0x215, target=0x346] [start=0x21d, end=0x259, target=0x346] [start=0x265, end=0x2b0, target=0x346] [start=0x2bc, end=0x2c3, target=0x346] [start=0x2cf, end=0x31e, target=0x346] [start=0x32a, end=0x331, target=0x346] [start=0x33d, end=0x346, target=0x346] ]

Bytecode listing:

==> 00000000: <GetParentEnvironment>: <Reg8: 1, UInt8: 0>
==> 00000003: <LoadFromEnvironment>: <Reg8: 0, Reg8: 1, UInt8: 10>
==> 00000007: <Mov>: <Reg8: 2, Reg8: 0>
==> 0000000a: <LoadConstUInt8>: <Reg8: 4, UInt8: 2>
==> 0000000d: <JStrictEqualLong>: <Addr32: 890, Reg8: 0, Reg8: 4>  # Address: 00000387
==> 00000014: <LoadParam>: <Reg8: 0, UInt8: 2>
==> 00000017: <LoadParam>: <Reg8: 3, UInt8: 1>
==> 0000001a: <Mov>: <Reg8: 17, Reg8: 2>
==> 0000001d: <LoadConstUInt8>: <Reg8: 7, UInt8: 3>
==> 00000020: <LoadConstZero>: <Reg8: 16>
==> 00000022: <GetParentEnvironment>: <Reg8: 15, UInt8: 1>
==> 00000025: <LoadConstUndefined>: <Reg8: 14>
==> 00000027: <LoadConstUInt8>: <Reg8: 5, UInt8: 1>
==> 0000002a: <GetGlobalObject>: <Reg8: 13>
==> 0000002c: <LoadConstString>: <Reg8: 12, string_id: 6828>  # String: '/Camera' (String)
==> 00000030: <LoadConstString>: <Reg8: 11, string_id: 1146>  # String: '/' (String)
==> 00000034: <LoadConstString>: <Reg8: 10, string_id: 40566>  # String: '' (Identifier)
==> 00000038: <LoadConstUInt8>: <Reg8: 9, UInt8: 4>
==> 0000003b: <LoadConstNull>: <Reg8: 8>
==> 0000003d: <JStrictEqualLong>: <Addr32: 812, Reg8: 17, Reg8: 7>  # Address: 00000369
==> 00000044: <Mov>: <Reg8: 2, Reg8: 4>
==> 00000047: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 10, Reg8: 4>
==> 0000004b: <LoadFromEnvironment>: <Reg8: 17, Reg8: 1, UInt8: 9>
==> 0000004f: <JStrictEqualLong>: <Addr32: 649, Reg8: 16, Reg8: 17>  # Address: 000002d8
==> 00000056: <JStrictEqualLong>: <Addr32: 455, Reg8: 5, Reg8: 17>  # Address: 0000021d
==> 0000005d: <JStrictEqual>: <Addr8: 97, Reg8: 4, Reg8: 17>  # Address: 000000be
==> 00000061: <JStrictEqual>: <Addr8: 50, Reg8: 7, Reg8: 17>  # Address: 00000093
==> 00000065: <JStrictEqual>: <Addr8: 37, Reg8: 3, Reg8: 5>  # Address: 0000008a
==> 00000069: <JStrictEqual>: <Addr8: 10, Reg8: 3, Reg8: 4>  # Address: 00000073
==> 0000006d: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 8, Reg8: 16>
==> 00000071: <Jmp>: <Addr8: 119>  # Address: 000000e8
==> 00000073: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 8, Reg8: 16>
==> 00000077: <Mov>: <Reg8: 2, Reg8: 7>
==> 0000007a: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 10, Reg8: 7>
==> 0000007e: <NewObjectWithBuffer>: <Reg8: 17, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 00000084: <PutOwnBySlotIdx>: <Reg8: 17, Reg8: 0, UInt8: 0>
==> 00000088: <Ret>: <Reg8: 17>
==> 0000008a: <Mov>: <Reg8: 2, Reg8: 7>
==> 0000008d: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 10, Reg8: 7>
==> 00000091: <Throw>: <Reg8: 0>
==> 00000093: <JStrictEqual>: <Addr8: 34, Reg8: 3, Reg8: 5>  # Address: 000000b5
==> 00000097: <JStrictNotEqualLong>: <Addr32: 427, Reg8: 3, Reg8: 4>  # Address: 00000242
==> 0000009e: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 8, Reg8: 16>
==> 000000a2: <Mov>: <Reg8: 2, Reg8: 7>
==> 000000a5: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 10, Reg8: 7>
==> 000000a9: <NewObjectWithBuffer>: <Reg8: 17, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 000000af: <PutOwnBySlotIdx>: <Reg8: 17, Reg8: 0, UInt8: 0>
==> 000000b3: <Ret>: <Reg8: 17>
==> 000000b5: <Mov>: <Reg8: 2, Reg8: 7>
==> 000000b8: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 10, Reg8: 7>
==> 000000bc: <Throw>: <Reg8: 0>
==> 000000be: <LoadFromEnvironment>: <Reg8: 17, Reg8: 1, UInt8: 5>
==> 000000c2: <LoadFromEnvironment>: <Reg8: 18, Reg8: 1, UInt8: 6>
==> 000000c6: <LoadFromEnvironment>: <Reg8: 19, Reg8: 1, UInt8: 7>
==> 000000ca: <Mov>: <Reg8: 6, Reg8: 19>
==> 000000cd: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 8, Reg8: 16>
==> 000000d1: <StoreToEnvironment>: <Reg8: 17, UInt8: 3, Reg8: 19>
==> 000000d5: <LoadFromEnvironment>: <Reg8: 19, Reg8: 18, UInt8: 4>
==> 000000d9: <GetById>: <Reg8: 18, Reg8: 19, UInt8: 0, string_id: 42214>  # String: 'captureException' (Identifier)
==> 000000df: <LoadFromEnvironment>: <Reg8: 17, Reg8: 17, UInt8: 3>
==> 000000e3: <Call2>: <Reg8: 17, Reg8: 18, Reg8: 19, Reg8: 17>
==> 000000e8: <LoadFromEnvironment>: <Reg8: 18, Reg8: 1, UInt8: 5>
==> 000000ec: <LoadFromEnvironment>: <Reg8: 17, Reg8: 1, UInt8: 6>
==> 000000f0: <LoadFromEnvironment>: <Reg8: 19, Reg8: 17, UInt8: 138>
==> 000000f4: <Add>: <Reg8: 19, Reg8: 19, Reg8: 5>
==> 000000f8: <StoreNPToEnvironment>: <Reg8: 17, UInt8: 138, Reg8: 19>
==> 000000fc: <LoadFromEnvironment>: <Reg8: 21, Reg8: 17, UInt8: 139>
==> 00000100: <GetByIdShort>: <Reg8: 20, Reg8: 21, UInt8: 1, string_id: 216>  # String: 'push' (Identifier)
==> 00000105: <LoadFromEnvironment>: <Reg8: 19, Reg8: 18, UInt8: 2>
==> 00000109: <GetByIdShort>: <Reg8: 19, Reg8: 19, UInt8: 2, string_id: 106>  # String: 'path' (Identifier)
==> 0000010e: <Call2>: <Reg8: 19, Reg8: 20, Reg8: 21, Reg8: 19>
==> 00000113: <LoadFromEnvironment>: <Reg8: 19, Reg8: 18, UInt8: 2>
==> 00000117: <LoadFromEnvironment>: <Reg8: 21, Reg8: 17, UInt8: 151>
==> 0000011b: <LoadFromEnvironment>: <Reg8: 20, Reg8: 17, UInt8: 138>
==> 0000011f: <LoadFromEnvironment>: <Reg8: 18, Reg8: 18, UInt8: 2>
==> 00000123: <Call3>: <Reg8: 18, Reg8: 21, Reg8: 16, Reg8: 20, Reg8: 18>
==> 00000129: <PutByIdStrict>: <Reg8: 19, Reg8: 18, UInt8: 0, string_id: 202>  # String: 'title' (Identifier)
==> 0000012f: <LoadFromEnvironment>: <Reg8: 17, Reg8: 17, UInt8: 134>
==> 00000133: <JEqual>: <Addr8: 52, Reg8: 17, Reg8: 8>  # Address: 00000167
==> 00000137: <LoadFromEnvironment>: <Reg8: 18, Reg8: 1, UInt8: 5>
==> 0000013b: <LoadFromEnvironment>: <Reg8: 17, Reg8: 1, UInt8: 6>
==> 0000013f: <LoadFromEnvironment>: <Reg8: 18, Reg8: 18, UInt8: 2>
==> 00000143: <LoadFromEnvironment>: <Reg8: 19, Reg8: 17, UInt8: 134>
==> 00000147: <GetById>: <Reg8: 17, Reg8: 19, UInt8: 3, string_id: 41190>  # String: 'info' (Identifier)
==> 0000014d: <Call1>: <Reg8: 17, Reg8: 17, Reg8: 19>
==> 00000151: <StoreToEnvironment>: <Reg8: 1, UInt8: 2, Reg8: 17>
==> 00000155: <JNotEqual>: <Addr8: 8, Reg8: 17, Reg8: 8>  # Address: 0000015d
==> 00000159: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 2, Reg8: 14>
==> 0000015d: <LoadFromEnvironment>: <Reg8: 17, Reg8: 1, UInt8: 2>
==> 00000161: <PutByIdStrict>: <Reg8: 18, Reg8: 17, UInt8: 1, string_id: 41971>  # String: 'stream' (Identifier)
==> 00000167: <LoadFromEnvironment>: <Reg8: 17, Reg8: 1, UInt8: 5>
==> 0000016b: <LoadFromEnvironment>: <Reg8: 18, Reg8: 1, UInt8: 6>
==> 0000016f: <TryGetById>: <Reg8: 21, Reg8: 13, UInt8: 4, string_id: 41>  # String: 'Object' (Identifier)
==> 00000175: <GetByIdShort>: <Reg8: 20, Reg8: 21, UInt8: 5, string_id: 79>  # String: 'assign' (Identifier)
==> 0000017a: <LoadFromEnvironment>: <Reg8: 19, Reg8: 17, UInt8: 2>
==> 0000017e: <LoadFromEnvironment>: <Reg8: 18, Reg8: 18, UInt8: 51>
==> 00000182: <GetById>: <Reg8: 22, Reg8: 18, UInt8: 6, string_id: 47149>  # String: 'getStudyMeta' (Identifier)
==> 00000188: <LoadFromEnvironment>: <Reg8: 18, Reg8: 17, UInt8: 0>
==> 0000018c: <Call2>: <Reg8: 18, Reg8: 22, Reg8: 14, Reg8: 18>
==> 00000191: <Call3>: <Reg8: 18, Reg8: 20, Reg8: 21, Reg8: 19, Reg8: 18>
==> 00000197: <LoadFromEnvironment>: <Reg8: 20, Reg8: 17, UInt8: 2>
==> 0000019b: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 3, Reg8: 16>
==> 0000019f: <LoadFromEnvironment>: <Reg8: 17, Reg8: 17, UInt8: 2>
==> 000001a3: <GetByIdShort>: <Reg8: 17, Reg8: 17, UInt8: 7, string_id: 234>  # String: 'tags' (Identifier)
==> 000001a8: <StoreToEnvironment>: <Reg8: 1, UInt8: 4, Reg8: 17>
==> 000001ac: <JNotEqual>: <Addr8: 12, Reg8: 17, Reg8: 8>  # Address: 000001b8
==> 000001b0: <NewArray>: <Reg8: 17, UInt16: 0>
==> 000001b4: <StoreToEnvironment>: <Reg8: 1, UInt8: 4, Reg8: 17>
==> 000001b8: <LoadFromEnvironment>: <Reg8: 17, Reg8: 1, UInt8: 5>
==> 000001bc: <LoadFromEnvironment>: <Reg8: 18, Reg8: 1, UInt8: 6>
==> 000001c0: <LoadFromEnvironment>: <Reg8: 25, Reg8: 1, UInt8: 4>
==> 000001c4: <NewArray>: <Reg8: 19, UInt16: 0>
==> 000001c8: <LoadFromEnvironment>: <Reg8: 24, Reg8: 1, UInt8: 3>
==> 000001cc: <Mov>: <Reg8: 26, Reg8: 19>
==> 000001cf: <CallBuiltin>: <Reg8: 21, UInt8: 48, UInt8: 4>  # Built-in function: [#48 arraySpread]
==> 000001d3: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 3, Reg8: 21>
==> 000001d7: <LoadFromEnvironment>: <Reg8: 21, Reg8: 18, UInt8: 59>
==> 000001db: <GetById>: <Reg8: 25, Reg8: 21, UInt8: 8, string_id: 48069>  # String: 'extraTags' (Identifier)
==> 000001e1: <LoadFromEnvironment>: <Reg8: 24, Reg8: 1, UInt8: 3>
==> 000001e5: <Mov>: <Reg8: 26, Reg8: 19>
==> 000001e8: <CallBuiltin>: <Reg8: 21, UInt8: 48, UInt8: 4>  # Built-in function: [#48 arraySpread]
==> 000001ec: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 3, Reg8: 21>
==> 000001f0: <PutByIdStrict>: <Reg8: 20, Reg8: 19, UInt8: 2, string_id: 234>  # String: 'tags' (Identifier)
==> 000001f6: <LoadFromEnvironment>: <Reg8: 18, Reg8: 18, UInt8: 38>
==> 000001fa: <GetById>: <Reg8: 19, Reg8: 18, UInt8: 9, string_id: 52911>  # String: 'addRecording' (Identifier)
==> 00000200: <LoadFromEnvironment>: <Reg8: 18, Reg8: 17, UInt8: 1>
==> 00000204: <LoadFromEnvironment>: <Reg8: 17, Reg8: 17, UInt8: 2>
==> 00000208: <Call3>: <Reg8: 17, Reg8: 19, Reg8: 14, Reg8: 18, Reg8: 17>
==> 0000020e: <Mov>: <Reg8: 2, Reg8: 7>
==> 00000211: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 10, Reg8: 7>
==> 00000215: <NewObjectWithBuffer>: <Reg8: 17, UInt16: 1687, UInt16: 51849>  # Object: {'value': undefined, 'done': true}
==> 0000021b: <Ret>: <Reg8: 17>
==> 0000021d: <JStrictEqualLong>: <Addr32: 178, Reg8: 3, Reg8: 5>  # Address: 000002cf
==> 00000224: <JStrictEqualLong>: <Addr32: 152, Reg8: 3, Reg8: 4>  # Address: 000002bc
==> 0000022b: <LoadFromEnvironment>: <Reg8: 17, Reg8: 1, UInt8: 5>
==> 0000022f: <StoreToEnvironment>: <Reg8: 17, UInt8: 2, Reg8: 0>
==> 00000233: <LoadFromEnvironment>: <Reg8: 17, Reg8: 1, UInt8: 6>
==> 00000237: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 8, Reg8: 5>
==> 0000023b: <LoadFromEnvironment>: <Reg8: 18, Reg8: 17, UInt8: 137>
==> 0000023f: <JmpTrue>: <Addr8: 38, Reg8: 18>  # Address: 00000265
==> 00000242: <LoadFromEnvironment>: <Reg8: 18, Reg8: 1, UInt8: 6>
==> 00000246: <LoadFromEnvironment>: <Reg8: 18, Reg8: 18, UInt8: 150>
==> 0000024a: <Call1>: <Reg8: 19, Reg8: 18, Reg8: 16>
==> 0000024e: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 9, Reg8: 9>
==> 00000252: <Mov>: <Reg8: 2, Reg8: 5>
==> 00000255: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 10, Reg8: 5>
==> 00000259: <NewObjectWithBuffer>: <Reg8: 18, UInt16: 1687, UInt16: 5019>  # Object: {'value': null, 'done': false}
==> 0000025f: <PutOwnBySlotIdx>: <Reg8: 18, Reg8: 19, UInt8: 0>
==> 00000263: <Ret>: <Reg8: 18>
==> 00000265: <LoadFromEnvironment>: <Reg8: 18, Reg8: 17, UInt8: 19>
==> 00000269: <GetByIdShort>: <Reg8: 18, Reg8: 18, UInt8: 10, string_id: 88>  # String: 'default' (Identifier)
==> 0000026e: <GetById>: <Reg8: 19, Reg8: 18, UInt8: 11, string_id: 42476>  # String: 'fs' (Identifier)
==> 00000274: <GetById>: <Reg8: 18, Reg8: 19, UInt8: 12, string_id: 41925>  # String: 'mkdir' (Identifier)
==> 0000027a: <LoadFromEnvironment>: <Reg8: 26, Reg8: 17, UInt8: 71>
==> 0000027e: <LoadFromEnvironment>: <Reg8: 17, Reg8: 17, UInt8: 15>
==> 00000282: <GetById>: <Reg8: 24, Reg8: 17, UInt8: 13, string_id: 62735>  # String: 'curFileDir' (Identifier)
==> 00000288: <TryGetById>: <Reg8: 17, Reg8: 13, UInt8: 14, string_id: 16>  # String: 'HermesInternal' (Identifier)
==> 0000028e: <GetByIdShort>: <Reg8: 17, Reg8: 17, UInt8: 15, string_id: 31>  # String: 'concat' (Identifier)
==> 00000293: <Mov>: <Reg8: 27, Reg8: 10>
==> 00000296: <Mov>: <Reg8: 25, Reg8: 11>
==> 00000299: <Mov>: <Reg8: 23, Reg8: 12>
==> 0000029c: <Call>: <Reg8: 17, Reg8: 17, UInt8: 5>
==> 000002a0: <Call2>: <Reg8: 18, Reg8: 18, Reg8: 19, Reg8: 17>
==> 000002a5: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 9, Reg8: 7>
==> 000002a9: <Mov>: <Reg8: 2, Reg8: 5>
==> 000002ac: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 10, Reg8: 5>
==> 000002b0: <NewObjectWithBuffer>: <Reg8: 17, UInt16: 1687, UInt16: 5019>  # Object: {'value': null, 'done': false}
==> 000002b6: <PutOwnBySlotIdx>: <Reg8: 17, Reg8: 18, UInt8: 0>
==> 000002ba: <Ret>: <Reg8: 17>
==> 000002bc: <Mov>: <Reg8: 2, Reg8: 7>
==> 000002bf: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 10, Reg8: 7>
==> 000002c3: <NewObjectWithBuffer>: <Reg8: 17, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 000002c9: <PutOwnBySlotIdx>: <Reg8: 17, Reg8: 0, UInt8: 0>
==> 000002cd: <Ret>: <Reg8: 17>
==> 000002cf: <Mov>: <Reg8: 2, Reg8: 7>
==> 000002d2: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 10, Reg8: 7>
==> 000002d6: <Throw>: <Reg8: 0>
==> 000002d8: <JStrictEqual>: <Addr8: 101, Reg8: 3, Reg8: 5>  # Address: 0000033d
==> 000002dc: <JStrictEqual>: <Addr8: 78, Reg8: 3, Reg8: 4>  # Address: 0000032a
==> 000002e0: <StoreToEnvironment>: <Reg8: 1, UInt8: 6, Reg8: 15>
==> 000002e4: <CreateTopLevelEnvironment>: <Reg8: 17, UInt32: 4>
==> 000002ea: <StoreToEnvironment>: <Reg8: 1, UInt8: 5, Reg8: 17>
==> 000002ee: <LoadFromEnvironment>: <Reg8: 18, Reg8: 1, UInt8: 0>
==> 000002f2: <StoreToEnvironment>: <Reg8: 17, UInt8: 0, Reg8: 18>
==> 000002f6: <LoadFromEnvironment>: <Reg8: 18, Reg8: 1, UInt8: 1>
==> 000002fa: <StoreToEnvironment>: <Reg8: 17, UInt8: 1, Reg8: 18>
==> 000002fe: <StoreNPToEnvironment>: <Reg8: 17, UInt8: 2, Reg8: 14>
==> 00000302: <LoadFromEnvironment>: <Reg8: 17, Reg8: 15, UInt8: 15>
==> 00000306: <GetById>: <Reg8: 18, Reg8: 17, UInt8: 16, string_id: 62218>  # String: 'checkpointRecording' (Identifier)
==> 0000030c: <NewObject>: <Reg8: 17>
==> 0000030e: <Call2>: <Reg8: 18, Reg8: 18, Reg8: 14, Reg8: 17>
==> 00000313: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 9, Reg8: 5>
==> 00000317: <Mov>: <Reg8: 2, Reg8: 5>
==> 0000031a: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 10, Reg8: 5>
==> 0000031e: <NewObjectWithBuffer>: <Reg8: 17, UInt16: 1687, UInt16: 5019>  # Object: {'value': null, 'done': false}
==> 00000324: <PutOwnBySlotIdx>: <Reg8: 17, Reg8: 18, UInt8: 0>
==> 00000328: <Ret>: <Reg8: 17>
==> 0000032a: <Mov>: <Reg8: 2, Reg8: 7>
==> 0000032d: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 10, Reg8: 7>
==> 00000331: <NewObjectWithBuffer>: <Reg8: 17, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 00000337: <PutOwnBySlotIdx>: <Reg8: 17, Reg8: 0, UInt8: 0>
==> 0000033b: <Ret>: <Reg8: 17>
==> 0000033d: <Mov>: <Reg8: 2, Reg8: 7>
==> 00000340: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 10, Reg8: 7>
==> 00000344: <Throw>: <Reg8: 0>
==> 00000346: <Catch>: <Reg8: 17>
==> 00000348: <Mov>: <Reg8: 6, Reg8: 17>
==> 0000034b: <StoreToEnvironment>: <Reg8: 1, UInt8: 7, Reg8: 17>
==> 0000034f: <LoadFromEnvironment>: <Reg8: 17, Reg8: 1, UInt8: 8>
==> 00000353: <JStrictEqual>: <Addr8: 13, Reg8: 16, Reg8: 17>  # Address: 00000360
==> 00000357: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 9, Reg8: 4>
==> 0000035b: <JmpLong>: <Addr32: -791>  # Address: 00000044
==> 00000360: <Mov>: <Reg8: 2, Reg8: 7>
==> 00000363: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 10, Reg8: 7>
==> 00000367: <Throw>: <Reg8: 6>
==> 00000369: <JStrictEqual>: <Addr8: 28, Reg8: 3, Reg8: 5>  # Address: 00000385
==> 0000036d: <JStrictEqual>: <Addr8: 12, Reg8: 3, Reg8: 4>  # Address: 00000379
==> 00000371: <NewObjectWithBuffer>: <Reg8: 3, UInt16: 1687, UInt16: 51849>  # Object: {'value': undefined, 'done': true}
==> 00000377: <Ret>: <Reg8: 3>
==> 00000379: <NewObjectWithBuffer>: <Reg8: 3, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 0000037f: <PutOwnBySlotIdx>: <Reg8: 3, Reg8: 0, UInt8: 0>
==> 00000383: <Ret>: <Reg8: 3>
==> 00000385: <Throw>: <Reg8: 0>
==> 00000387: <LoadConstUInt8>: <Reg8: 0, UInt8: 3>
==> 0000038a: <Mov>: <Reg8: 2, Reg8: 0>
==> 0000038d: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 10, Reg8: 0>
==> 00000391: <LoadConstString>: <Reg8: 26, string_id: 16103>  # String: 'Generator functions may not be called on executing generators' (String)
==> 00000395: <CallBuiltin>: <Reg8: 0, UInt8: 44, UInt8: 2>  # Built-in function: [#44 throwTypeError]


===============

~~~

### Function #35908

Header: => [Function #35908 "?anon_2_runRecordingStart" of 7027 bytes]: 12 params, frame size=119, strict=1, exc handler=1, debug info=0  @ offset 0x008aa77d

~~~text
=> [Function #35908 "?anon_2_runRecordingStart" of 7027 bytes]: 12 params, frame size=119, strict=1, exc handler=1, debug info=0  @ offset 0x008aa77d
  [Exception handlers: [start=0xe9, end=0x21f, target=0x1b13] [start=0x22b, end=0x28b, target=0x1b13] [start=0x297, end=0x29e, target=0x1b13] [start=0x2aa, end=0x34d, target=0x1b13] [start=0x355, end=0x3a4, target=0x1b13] [start=0x3b0, end=0x3b7, target=0x1b13] [start=0x3c3, end=0x56a, target=0x1b13] [start=0x576, end=0x57d, target=0x1b13] [start=0x589, end=0x5c0, target=0x1b13] [start=0x5cc, end=0x775, target=0x1b13] [start=0x781, end=0x7eb, target=0x1b13] [start=0x7f7, end=0x14db, target=0x1b13] [start=0x14e7, end=0x17d4, target=0x1b13] [start=0x17e0, end=0x17ff, target=0x1b13] [start=0x1807, end=0x180e, target=0x1b13] [start=0x181a, end=0x1a59, target=0x1b13] [start=0x1a61, end=0x1a81, target=0x1b13] [start=0x1a89, end=0x1aeb, target=0x1b13] [start=0x1af7, end=0x1afe, target=0x1b13] [start=0x1b0a, end=0x1b13, target=0x1b13] ]

Bytecode listing:

==> 00000000: <GetParentEnvironment>: <Reg8: 1, UInt8: 0>
==> 00000003: <LoadFromEnvironment>: <Reg8: 0, Reg8: 1, UInt8: 24>
==> 00000007: <Mov>: <Reg8: 2, Reg8: 0>
==> 0000000a: <LoadConstUInt8>: <Reg8: 4, UInt8: 2>
==> 0000000d: <JStrictEqualLong>: <Addr32: 6996, Reg8: 0, Reg8: 4>  # Address: 00001b61
==> 00000014: <LoadParam>: <Reg8: 0, UInt8: 2>
==> 00000017: <LoadParam>: <Reg8: 3, UInt8: 1>
==> 0000001a: <Mov>: <Reg8: 58, Reg8: 2>
==> 0000001d: <LoadConstUInt8>: <Reg8: 7, UInt8: 3>
==> 00000020: <LoadConstUInt8>: <Reg8: 57, UInt8: 4>
==> 00000023: <LoadConstUInt8>: <Reg8: 5, UInt8: 1>
==> 00000026: <LoadConstZero>: <Reg8: 56>
==> 00000028: <LoadConstUndefined>: <Reg8: 55>
==> 0000002a: <LoadConstString>: <Reg8: 54, string_id: 24793>  # String: 'logger.watchDisconnected' (String)
==> 0000002e: <LoadConstString>: <Reg8: 53, string_id: 24794>  # String: 'logger.watchDisconnectedMessage' (String)
==> 00000032: <LoadConstString>: <Reg8: 52, string_id: 3960>  # String: 'logger.maxRecordingsReached' (String)
==> 00000036: <LoadConstString>: <Reg8: 51, string_id: 24333>  # String: 'logger.maxRecordingsMessage' (String)
==> 0000003a: <LoadConstString>: <Reg8: 50, string_id: 14988>  # String: 'common.cancel' (String)
==> 0000003e: <LoadConstString>: <Reg8: 49, string_id: 423>  # String: 'common.upgrade' (String)
==> 00000042: <GetParentEnvironment>: <Reg8: 48, UInt8: 1>
==> 00000045: <LoadConstString>: <Reg8: 47, string_id: 16995>  # String: 'Invalid Sensor Zoo configuration. Please reset your filter settings.' (String)
==> 00000049: <LoadConstString>: <Reg8: 46, string_id: 2380>  # String: 'Sensor Zoo' (String)
==> 0000004d: <LoadConstNull>: <Reg8: 45>
==> 0000004f: <LoadConstUInt8>: <Reg8: 44, UInt8: 6>
==> 00000052: <LoadConstUInt8>: <Reg8: 43, UInt8: 5>
==> 00000055: <GetGlobalObject>: <Reg8: 42>
==> 00000057: <LoadConstString>: <Reg8: 41, string_id: 186>  # String: 'location' (Identifier)
==> 0000005b: <LoadConstTrue>: <Reg8: 40>
==> 0000005d: <LoadConstUInt8>: <Reg8: 39, UInt8: 100>
==> 00000060: <LoadConstFalse>: <Reg8: 38>
==> 00000062: <LoadConstUInt8>: <Reg8: 37, UInt8: 60>
==> 00000065: <LoadConstInt>: <Reg8: 36, Imm32: 1000>
==> 0000006b: <LoadConstString>: <Reg8: 35, string_id: 16777>  # String: 'Time of Day' (String)
==> 0000006f: <LoadConstString>: <Reg8: 34, string_id: 43736>  # String: 'Orientation' (Identifier)
==> 00000073: <LoadConstString>: <Reg8: 33, string_id: 10819>  # String: 'gameorientation' (String)
==> 00000077: <LoadConstInt>: <Reg8: 32, Imm32: -1>
==> 0000007d: <LoadConstString>: <Reg8: 31, string_id: 10495>  # String: 'geomagneticorientation' (String)
==> 00000081: <LoadConstString>: <Reg8: 30, string_id: 41163>  # String: 'active' (Identifier)
==> 00000085: <LoadConstString>: <Reg8: 29, string_id: 43967>  # String: 'Always' (Identifier)
==> 00000089: <LoadConstString>: <Reg8: 28, string_id: 43507>  # String: 'Bluetooth' (Identifier)
==> 0000008d: <LoadConstString>: <Reg8: 27, string_id: 42080>  # String: 'Location' (Identifier)
==> 00000091: <LoadConstString>: <Reg8: 26, string_id: 41780>  # String: 'accelerometer' (Identifier)
==> 00000095: <LoadConstString>: <Reg8: 25, string_id: 25028>  # String: 'logger.noSensorsEnabled' (String)
==> 00000099: <LoadConstString>: <Reg8: 24, string_id: 13429>  # String: 'logger.noSensorsMessage' (String)
==> 0000009d: <LoadConstString>: <Reg8: 23, string_id: 44701>  # String: 'Microphone' (Identifier)
==> 000000a1: <LoadConstString>: <Reg8: 22, string_id: 17574>  # String: 'logger.lowStorageSpace' (String)
==> 000000a5: <LoadConstString>: <Reg8: 21, string_id: 17478>  # String: 'logger.lowStorageMessage' (String)
==> 000000a9: <LoadConstInt>: <Reg8: 20, Imm32: 1000000000>
==> 000000af: <LoadConstString>: <Reg8: 19, string_id: 17935>  # String: 'logger.batteryLevelLow' (String)
==> 000000b3: <LoadConstString>: <Reg8: 18, string_id: 9307>  # String: 'logger.batteryLevelMessage' (String)
==> 000000b7: <LoadConstDouble>: <Reg8: 17, Double: 0.2>
==> 000000c1: <LoadConstUInt8>: <Reg8: 16, UInt8: 7>
==> 000000c4: <LoadConstString>: <Reg8: 15, string_id: 6829>  # String: '/Camera.csv' (String)
==> 000000c8: <LoadConstString>: <Reg8: 14, string_id: 1146>  # String: '/' (String)
==> 000000cc: <LoadConstString>: <Reg8: 13, string_id: 40566>  # String: '' (Identifier)
==> 000000d0: <LoadConstUInt8>: <Reg8: 12, UInt8: 8>
==> 000000d3: <LoadConstString>: <Reg8: 11, string_id: 6828>  # String: '/Camera' (String)
==> 000000d7: <LoadConstUInt8>: <Reg8: 10, UInt8: 9>
==> 000000da: <LoadConstString>: <Reg8: 9, string_id: 44376>  # String: 'Snapshot' (Identifier)
==> 000000de: <LoadConstString>: <Reg8: 8, string_id: 45683>  # String: 'Images' (Identifier)
==> 000000e2: <JStrictEqualLong>: <Addr32: 6753, Reg8: 58, Reg8: 7>  # Address: 00001b43
==> 000000e9: <Mov>: <Reg8: 2, Reg8: 4>
==> 000000ec: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 24, Reg8: 4>
==> 000000f0: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 23>
==> 000000f4: <JStrictEqualLong>: <Addr32: 5935, Reg8: 56, Reg8: 58>  # Address: 00001823
==> 000000fb: <JStrictEqualLong>: <Addr32: 1679, Reg8: 5, Reg8: 58>  # Address: 0000078a
==> 00000102: <JStrictEqualLong>: <Addr32: 1275, Reg8: 4, Reg8: 58>  # Address: 000005fd
==> 00000109: <JStrictEqualLong>: <Addr32: 1248, Reg8: 7, Reg8: 58>  # Address: 000005e9
==> 00000110: <JStrictEqualLong>: <Addr32: 1221, Reg8: 57, Reg8: 58>  # Address: 000005d5
==> 00000117: <JStrictEqualLong>: <Addr32: 1147, Reg8: 43, Reg8: 58>  # Address: 00000592
==> 0000011e: <JStrictEqualLong>: <Addr32: 686, Reg8: 44, Reg8: 58>  # Address: 000003cc
==> 00000125: <JStrictEqualLong>: <Addr32: 398, Reg8: 16, Reg8: 58>  # Address: 000002b3
==> 0000012c: <JStrictEqualLong>: <Addr32: 264, Reg8: 12, Reg8: 58>  # Address: 00000234
==> 00000133: <JStrictEqualLong>: <Addr32: 248, Reg8: 3, Reg8: 5>  # Address: 0000022b
==> 0000013a: <JStrictEqualLong>: <Addr32: 222, Reg8: 3, Reg8: 4>  # Address: 00000218
==> 00000141: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 19>
==> 00000145: <LoadFromEnvironment>: <Reg8: 59, Reg8: 1, UInt8: 20>
==> 00000149: <StoreNPToEnvironment>: <Reg8: 59, UInt8: 137, Reg8: 40>
==> 0000014d: <LoadFromEnvironment>: <Reg8: 59, Reg8: 59, UInt8: 38>
==> 00000151: <GetById>: <Reg8: 60, Reg8: 59, UInt8: 0, string_id: 63226>  # String: 'getCameraMode' (Identifier)
==> 00000157: <LoadFromEnvironment>: <Reg8: 59, Reg8: 58, UInt8: 1>
==> 0000015b: <Call2>: <Reg8: 59, Reg8: 60, Reg8: 55, Reg8: 59>
==> 00000160: <StoreToEnvironment>: <Reg8: 58, UInt8: 73, Reg8: 59>
==> 00000164: <LoadFromEnvironment>: <Reg8: 58, Reg8: 58, UInt8: 73>
==> 00000168: <JStrictEqual>: <Addr8: 51, Reg8: 58, Reg8: 8>  # Address: 0000019b
==> 0000016c: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 19>
==> 00000170: <LoadFromEnvironment>: <Reg8: 59, Reg8: 58, UInt8: 73>
==> 00000174: <JStrictEqual>: <Addr8: 39, Reg8: 59, Reg8: 9>  # Address: 0000019b
==> 00000178: <LoadFromEnvironment>: <Reg8: 59, Reg8: 1, UInt8: 20>
==> 0000017c: <LoadFromEnvironment>: <Reg8: 60, Reg8: 58, UInt8: 5>
==> 00000180: <Call1>: <Reg8: 60, Reg8: 60, Reg8: 55>
==> 00000184: <LoadFromEnvironment>: <Reg8: 60, Reg8: 59, UInt8: 132>
==> 00000188: <GetByIdShort>: <Reg8: 59, Reg8: 60, UInt8: 1, string_id: 216>  # String: 'push' (Identifier)
==> 0000018d: <LoadFromEnvironment>: <Reg8: 58, Reg8: 58, UInt8: 6>
==> 00000191: <Call2>: <Reg8: 58, Reg8: 59, Reg8: 60, Reg8: 58>
==> 00000196: <JmpLong>: <Addr32: 333>  # Address: 000002e3
==> 0000019b: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 19>
==> 0000019f: <StoreNPToEnvironment>: <Reg8: 58, UInt8: 74, Reg8: 38>
==> 000001a3: <LoadFromEnvironment>: <Reg8: 60, Reg8: 58, UInt8: 10>
==> 000001a7: <TryGetById>: <Reg8: 61, Reg8: 42, UInt8: 2, string_id: 13>  # String: 'Date' (Identifier)
==> 000001ad: <GetByIdShort>: <Reg8: 59, Reg8: 61, UInt8: 3, string_id: 98>  # String: 'now' (Identifier)
==> 000001b2: <Call1>: <Reg8: 59, Reg8: 59, Reg8: 61>
==> 000001b6: <PutByIdStrict>: <Reg8: 60, Reg8: 59, UInt8: 0, string_id: 246>  # String: 'value' (Identifier)
==> 000001bc: <LoadFromEnvironment>: <Reg8: 58, Reg8: 58, UInt8: 73>
==> 000001c0: <JStrictEqual>: <Addr8: 14, Reg8: 58, Reg8: 9>  # Address: 000001ce
==> 000001c4: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 19>
==> 000001c8: <LoadFromEnvironment>: <Reg8: 60, Reg8: 58, UInt8: 3>
==> 000001cc: <Jmp>: <Addr8: 13>  # Address: 000001d9
==> 000001ce: <LoadFromEnvironment>: <Reg8: 59, Reg8: 1, UInt8: 19>
==> 000001d2: <LoadFromEnvironment>: <Reg8: 60, Reg8: 59, UInt8: 4>
==> 000001d6: <Mov>: <Reg8: 58, Reg8: 59>
==> 000001d9: <LoadFromEnvironment>: <Reg8: 59, Reg8: 1, UInt8: 20>
==> 000001dd: <StoreToEnvironment>: <Reg8: 58, UInt8: 75, Reg8: 60>
==> 000001e1: <TryGetById>: <Reg8: 62, Reg8: 42, UInt8: 4, string_id: 44418>  # String: 'setInterval' (Identifier)
==> 000001e7: <LoadFromEnvironment>: <Reg8: 60, Reg8: 58, UInt8: 72>
==> 000001eb: <GetById>: <Reg8: 61, Reg8: 60, UInt8: 5, string_id: 49066>  # String: 'sampleFrequencyMs' (Identifier)
==> 000001f1: <CreateClosure>: <Reg8: 60, Reg8: 58, function_id: 38115>  # Function: [#38115  of 32 bytes]: 1 params @ offset 0x0090064f
==> 000001f6: <Call3>: <Reg8: 60, Reg8: 62, Reg8: 55, Reg8: 60, Reg8: 61>
==> 000001fc: <StoreToEnvironment>: <Reg8: 58, UInt8: 76, Reg8: 60>
==> 00000200: <LoadFromEnvironment>: <Reg8: 60, Reg8: 59, UInt8: 132>
==> 00000204: <GetByIdShort>: <Reg8: 59, Reg8: 60, UInt8: 1, string_id: 216>  # String: 'push' (Identifier)
==> 00000209: <CreateClosure>: <Reg8: 58, Reg8: 58, function_id: 38116>  # Function: [#38116  of 24 bytes]: 1 params @ offset 0x0090066f
==> 0000020e: <Call2>: <Reg8: 58, Reg8: 59, Reg8: 60, Reg8: 58>
==> 00000213: <JmpLong>: <Addr32: 208>  # Address: 000002e3
==> 00000218: <Mov>: <Reg8: 2, Reg8: 7>
==> 0000021b: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 24, Reg8: 7>
==> 0000021f: <NewObjectWithBuffer>: <Reg8: 58, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 00000225: <PutOwnBySlotIdx>: <Reg8: 58, Reg8: 0, UInt8: 0>
==> 00000229: <Ret>: <Reg8: 58>
==> 0000022b: <Mov>: <Reg8: 2, Reg8: 7>
==> 0000022e: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 24, Reg8: 7>
==> 00000232: <Throw>: <Reg8: 0>
==> 00000234: <JStrictEqual>: <Addr8: 118, Reg8: 3, Reg8: 5>  # Address: 000002aa
==> 00000238: <JStrictEqual>: <Addr8: 95, Reg8: 3, Reg8: 4>  # Address: 00000297
==> 0000023c: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 20>
==> 00000240: <LoadFromEnvironment>: <Reg8: 59, Reg8: 58, UInt8: 19>
==> 00000244: <GetByIdShort>: <Reg8: 59, Reg8: 59, UInt8: 6, string_id: 88>  # String: 'default' (Identifier)
==> 00000249: <GetById>: <Reg8: 60, Reg8: 59, UInt8: 7, string_id: 42476>  # String: 'fs' (Identifier)
==> 0000024f: <GetById>: <Reg8: 59, Reg8: 60, UInt8: 8, string_id: 41925>  # String: 'mkdir' (Identifier)
==> 00000255: <LoadFromEnvironment>: <Reg8: 110, Reg8: 58, UInt8: 71>
==> 00000259: <LoadFromEnvironment>: <Reg8: 58, Reg8: 58, UInt8: 15>
==> 0000025d: <GetById>: <Reg8: 108, Reg8: 58, UInt8: 9, string_id: 62735>  # String: 'curFileDir' (Identifier)
==> 00000263: <TryGetById>: <Reg8: 58, Reg8: 42, UInt8: 10, string_id: 16>  # String: 'HermesInternal' (Identifier)
==> 00000269: <GetByIdShort>: <Reg8: 58, Reg8: 58, UInt8: 11, string_id: 31>  # String: 'concat' (Identifier)
==> 0000026e: <Mov>: <Reg8: 111, Reg8: 13>
==> 00000271: <Mov>: <Reg8: 109, Reg8: 14>
==> 00000274: <Mov>: <Reg8: 107, Reg8: 11>
==> 00000277: <Call>: <Reg8: 58, Reg8: 58, UInt8: 5>
==> 0000027b: <Call2>: <Reg8: 59, Reg8: 59, Reg8: 60, Reg8: 58>
==> 00000280: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 23, Reg8: 10>
==> 00000284: <Mov>: <Reg8: 2, Reg8: 5>
==> 00000287: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 24, Reg8: 5>
==> 0000028b: <NewObjectWithBuffer>: <Reg8: 58, UInt16: 1687, UInt16: 5019>  # Object: {'value': null, 'done': false}
==> 00000291: <PutOwnBySlotIdx>: <Reg8: 58, Reg8: 59, UInt8: 0>
==> 00000295: <Ret>: <Reg8: 58>
==> 00000297: <Mov>: <Reg8: 2, Reg8: 7>
==> 0000029a: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 24, Reg8: 7>
==> 0000029e: <NewObjectWithBuffer>: <Reg8: 58, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 000002a4: <PutOwnBySlotIdx>: <Reg8: 58, Reg8: 0, UInt8: 0>
==> 000002a8: <Ret>: <Reg8: 58>
==> 000002aa: <Mov>: <Reg8: 2, Reg8: 7>
==> 000002ad: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 24, Reg8: 7>
==> 000002b1: <Throw>: <Reg8: 0>
==> 000002b3: <JStrictEqualLong>: <Addr32: 272, Reg8: 3, Reg8: 5>  # Address: 000003c3
==> 000002ba: <JStrictEqualLong>: <Addr32: 246, Reg8: 3, Reg8: 4>  # Address: 000003b0
==> 000002c1: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 19>
==> 000002c5: <LoadFromEnvironment>: <Reg8: 61, Reg8: 58, UInt8: 24>
==> 000002c9: <GetByIdShort>: <Reg8: 60, Reg8: 61, UInt8: 12, string_id: 66>  # String: 'find' (Identifier)
==> 000002ce: <CreateClosure>: <Reg8: 59, Reg8: 55, function_id: 38114>  # Function: [#38114  of 18 bytes]: 2 params @ offset 0x0090063d
==> 000002d3: <Call2>: <Reg8: 59, Reg8: 60, Reg8: 61, Reg8: 59>
==> 000002d8: <StoreToEnvironment>: <Reg8: 58, UInt8: 72, Reg8: 59>
==> 000002dc: <LoadFromEnvironment>: <Reg8: 58, Reg8: 58, UInt8: 72>
==> 000002e0: <JmpTrue>: <Addr8: 117, Reg8: 58>  # Address: 00000355
==> 000002e3: <LoadFromEnvironment>: <Reg8: 59, Reg8: 1, UInt8: 19>
==> 000002e7: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 20>
==> 000002eb: <LoadFromEnvironment>: <Reg8: 60, Reg8: 58, UInt8: 158>
==> 000002ef: <LoadFromEnvironment>: <Reg8: 59, Reg8: 59, UInt8: 1>
==> 000002f3: <Call3>: <Reg8: 59, Reg8: 60, Reg8: 56, Reg8: 40, Reg8: 59>
==> 000002f9: <LoadFromEnvironment>: <Reg8: 58, Reg8: 58, UInt8: 67>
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
==> 0000032f: <LoadFromEnvironment>: <Reg8: 59, Reg8: 60, UInt8: 2>
==> 00000333: <NewObjectWithBuffer>: <Reg8: 58, UInt16: 5886, UInt16: 12859>  # Object: {'recordingData': null}
==> 00000339: <LoadFromEnvironment>: <Reg8: 60, Reg8: 60, UInt8: 71>
==> 0000033d: <PutOwnBySlotIdx>: <Reg8: 58, Reg8: 60, UInt8: 0>
==> 00000341: <Call2>: <Reg8: 58, Reg8: 59, Reg8: 55, Reg8: 58>
==> 00000346: <Mov>: <Reg8: 2, Reg8: 7>
==> 00000349: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 24, Reg8: 7>
==> 0000034d: <NewObjectWithBuffer>: <Reg8: 58, UInt16: 1687, UInt16: 51849>  # Object: {'value': undefined, 'done': true}
==> 00000353: <Ret>: <Reg8: 58>
==> 00000355: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 20>
==> 00000359: <LoadFromEnvironment>: <Reg8: 59, Reg8: 58, UInt8: 19>
==> 0000035d: <GetByIdShort>: <Reg8: 59, Reg8: 59, UInt8: 6, string_id: 88>  # String: 'default' (Identifier)
==> 00000362: <GetById>: <Reg8: 60, Reg8: 59, UInt8: 7, string_id: 42476>  # String: 'fs' (Identifier)
==> 00000368: <GetById>: <Reg8: 59, Reg8: 60, UInt8: 16, string_id: 48140>  # String: 'unlink' (Identifier)
==> 0000036e: <LoadFromEnvironment>: <Reg8: 110, Reg8: 58, UInt8: 71>
==> 00000372: <LoadFromEnvironment>: <Reg8: 58, Reg8: 58, UInt8: 15>
==> 00000376: <GetById>: <Reg8: 108, Reg8: 58, UInt8: 9, string_id: 62735>  # String: 'curFileDir' (Identifier)
==> 0000037c: <TryGetById>: <Reg8: 58, Reg8: 42, UInt8: 10, string_id: 16>  # String: 'HermesInternal' (Identifier)
==> 00000382: <GetByIdShort>: <Reg8: 58, Reg8: 58, UInt8: 11, string_id: 31>  # String: 'concat' (Identifier)
==> 00000387: <Mov>: <Reg8: 111, Reg8: 13>
==> 0000038a: <Mov>: <Reg8: 109, Reg8: 14>
==> 0000038d: <Mov>: <Reg8: 107, Reg8: 15>
==> 00000390: <Call>: <Reg8: 58, Reg8: 58, UInt8: 5>
==> 00000394: <Call2>: <Reg8: 59, Reg8: 59, Reg8: 60, Reg8: 58>
==> 00000399: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 23, Reg8: 12>
==> 0000039d: <Mov>: <Reg8: 2, Reg8: 5>
==> 000003a0: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 24, Reg8: 5>
==> 000003a4: <NewObjectWithBuffer>: <Reg8: 58, UInt16: 1687, UInt16: 5019>  # Object: {'value': null, 'done': false}
==> 000003aa: <PutOwnBySlotIdx>: <Reg8: 58, Reg8: 59, UInt8: 0>
==> 000003ae: <Ret>: <Reg8: 58>
==> 000003b0: <Mov>: <Reg8: 2, Reg8: 7>
==> 000003b3: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 24, Reg8: 7>
==> 000003b7: <NewObjectWithBuffer>: <Reg8: 58, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 000003bd: <PutOwnBySlotIdx>: <Reg8: 58, Reg8: 0, UInt8: 0>
==> 000003c1: <Ret>: <Reg8: 58>
==> 000003c3: <Mov>: <Reg8: 2, Reg8: 7>
==> 000003c6: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 24, Reg8: 7>
==> 000003ca: <Throw>: <Reg8: 0>
==> 000003cc: <JStrictEqualLong>: <Addr32: 445, Reg8: 3, Reg8: 5>  # Address: 00000589
==> 000003d3: <JStrictEqualLong>: <Addr32: 419, Reg8: 3, Reg8: 4>  # Address: 00000576
==> 000003da: <LoadFromEnvironment>: <Reg8: 59, Reg8: 1, UInt8: 19>
==> 000003de: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 20>
==> 000003e2: <StoreToEnvironment>: <Reg8: 59, UInt8: 71, Reg8: 0>
==> 000003e6: <LoadFromEnvironment>: <Reg8: 60, Reg8: 58, UInt8: 134>
==> 000003ea: <JEqualLong>: <Addr32: 128, Reg8: 60, Reg8: 45>  # Address: 0000046a
==> 000003f1: <LoadFromEnvironment>: <Reg8: 61, Reg8: 1, UInt8: 19>
==> 000003f5: <LoadFromEnvironment>: <Reg8: 62, Reg8: 1, UInt8: 20>
==> 000003f9: <GetByIdShort>: <Reg8: 59, Reg8: 60, UInt8: 15, string_id: 228>  # String: 'start' (Identifier)
==> 000003fe: <NewObjectWithBuffer>: <Reg8: 58, UInt16: 5884, UInt16: 44517>  # Object: {'userId': null, 'deviceId': null, 'enabledSensors': null, 'standardisation': null, 'start': null, 'name': null, 'studyId': null}
==> 00000404: <LoadFromEnvironment>: <Reg8: 63, Reg8: 61, UInt8: 38>
==> 00000408: <PutOwnBySlotIdx>: <Reg8: 58, Reg8: 63, UInt8: 0>
==> 0000040c: <LoadFromEnvironment>: <Reg8: 63, Reg8: 62, UInt8: 38>
==> 00000410: <GetById>: <Reg8: 64, Reg8: 63, UInt8: 17, string_id: 42505>  # String: 'getUniqueDeviceId' (Identifier)
==> 00000416: <LoadFromEnvironment>: <Reg8: 63, Reg8: 61, UInt8: 1>
==> 0000041a: <Call2>: <Reg8: 63, Reg8: 64, Reg8: 55, Reg8: 63>
==> 0000041f: <PutOwnBySlotIdx>: <Reg8: 58, Reg8: 63, UInt8: 1>
==> 00000423: <LoadFromEnvironment>: <Reg8: 63, Reg8: 61, UInt8: 24>
==> 00000427: <PutOwnBySlotIdx>: <Reg8: 58, Reg8: 63, UInt8: 2>
==> 0000042b: <LoadFromEnvironment>: <Reg8: 63, Reg8: 61, UInt8: 40>
==> 0000042f: <PutOwnBySlotIdx>: <Reg8: 58, Reg8: 63, UInt8: 3>
==> 00000433: <LoadFromEnvironment>: <Reg8: 63, Reg8: 62, UInt8: 15>
==> 00000437: <GetByIdShort>: <Reg8: 63, Reg8: 63, UInt8: 15, string_id: 228>  # String: 'start' (Identifier)
==> 0000043c: <PutOwnBySlotIdx>: <Reg8: 58, Reg8: 63, UInt8: 4>
==> 00000440: <LoadFromEnvironment>: <Reg8: 62, Reg8: 62, UInt8: 15>
==> 00000444: <GetById>: <Reg8: 62, Reg8: 62, UInt8: 9, string_id: 62735>  # String: 'curFileDir' (Identifier)
==> 0000044a: <PutOwnBySlotIdx>: <Reg8: 58, Reg8: 62, UInt8: 5>
==> 0000044e: <LoadFromEnvironment>: <Reg8: 62, Reg8: 61, UInt8: 17>
==> 00000452: <Eq>: <Reg8: 63, Reg8: 62, Reg8: 45>
==> 00000456: <LoadConstUndefined>: <Reg8: 61>
==> 00000458: <JmpTrue>: <Addr8: 9, Reg8: 63>  # Address: 00000461
==> 0000045b: <GetById>: <Reg8: 61, Reg8: 62, UInt8: 18, string_id: 58108>  # String: 'studyId' (Identifier)
==> 00000461: <PutOwnBySlotIdx>: <Reg8: 58, Reg8: 61, UInt8: 6>
==> 00000465: <Call2>: <Reg8: 58, Reg8: 59, Reg8: 60, Reg8: 58>
==> 0000046a: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 19>
==> 0000046e: <LoadFromEnvironment>: <Reg8: 58, Reg8: 58, UInt8: 70>
==> 00000472: <JEqual>: <Addr8: 38, Reg8: 58, Reg8: 45>  # Address: 00000498
==> 00000476: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 20>
==> 0000047a: <LoadFromEnvironment>: <Reg8: 58, Reg8: 58, UInt8: 67>
==> 0000047e: <GetById>: <Reg8: 58, Reg8: 58, UInt8: 13, string_id: 48594>  # String: 'isRecording' (Identifier)
==> 00000484: <JmpFalse>: <Addr8: 20, Reg8: 58>  # Address: 00000498
==> 00000487: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 19>
==> 0000048b: <LoadFromEnvironment>: <Reg8: 59, Reg8: 58, UInt8: 70>
==> 0000048f: <GetByIdShort>: <Reg8: 58, Reg8: 59, UInt8: 15, string_id: 228>  # String: 'start' (Identifier)
==> 00000494: <Call1>: <Reg8: 58, Reg8: 58, Reg8: 59>
==> 00000498: <LoadFromEnvironment>: <Reg8: 61, Reg8: 1, UInt8: 19>
==> 0000049c: <LoadFromEnvironment>: <Reg8: 58, Reg8: 61, UInt8: 64>
==> 000004a0: <JmpFalse>: <Addr8: 76, Reg8: 58>  # Address: 000004ec
==> 000004a3: <LoadFromEnvironment>: <Reg8: 64, Reg8: 1, UInt8: 20>
==> 000004a7: <LoadFromEnvironment>: <Reg8: 60, Reg8: 64, UInt8: 141>
==> 000004ab: <GetByIdShort>: <Reg8: 59, Reg8: 60, UInt8: 1, string_id: 216>  # String: 'push' (Identifier)
==> 000004b0: <NewObjectWithBufferLong>: <Reg8: 58, UInt32: 5885, UInt32: 186857>  # Object: {'name': 'SensorZoo.json', 'content': null}
==> 000004ba: <TryGetById>: <Reg8: 63, Reg8: 42, UInt8: 19, string_id: 18>  # String: 'JSON' (Identifier)
==> 000004c0: <GetByIdShort>: <Reg8: 62, Reg8: 63, UInt8: 20, string_id: 232>  # String: 'stringify' (Identifier)
==> 000004c5: <LoadFromEnvironment>: <Reg8: 64, Reg8: 64, UInt8: 38>
==> 000004c9: <GetById>: <Reg8: 65, Reg8: 64, UInt8: 21, string_id: 63203>  # String: 'getAllFusionModes' (Identifier)
==> 000004cf: <LoadFromEnvironment>: <Reg8: 64, Reg8: 61, UInt8: 1>
==> 000004d3: <LoadFromEnvironment>: <Reg8: 61, Reg8: 61, UInt8: 61>
==> 000004d7: <Call4>: <Reg8: 61, Reg8: 65, Reg8: 55, Reg8: 64, Reg8: 40, Reg8: 61>
==> 000004de: <Call2>: <Reg8: 61, Reg8: 62, Reg8: 63, Reg8: 61>
==> 000004e3: <PutOwnBySlotIdx>: <Reg8: 58, Reg8: 61, UInt8: 1>
==> 000004e7: <Call2>: <Reg8: 58, Reg8: 59, Reg8: 60, Reg8: 58>
==> 000004ec: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 19>
==> 000004f0: <LoadFromEnvironment>: <Reg8: 59, Reg8: 58, UInt8: 17>
==> 000004f4: <Eq>: <Reg8: 60, Reg8: 59, Reg8: 45>
==> 000004f8: <LoadConstUndefined>: <Reg8: 58>
==> 000004fa: <JmpTrue>: <Addr8: 23, Reg8: 60>  # Address: 00000511
==> 000004fd: <GetById>: <Reg8: 59, Reg8: 59, UInt8: 22, string_id: 43046>  # String: 'questionnaire' (Identifier)
==> 00000503: <Eq>: <Reg8: 60, Reg8: 59, Reg8: 45>
==> 00000507: <LoadConstUndefined>: <Reg8: 58>
==> 00000509: <JmpTrue>: <Addr8: 8, Reg8: 60>  # Address: 00000511
==> 0000050c: <GetByIdShort>: <Reg8: 58, Reg8: 59, UInt8: 23, string_id: 51>  # String: 'length' (Identifier)
==> 00000511: <JNotGreater>: <Addr8: 66, Reg8: 58, Reg8: 56>  # Address: 00000553
==> 00000515: <LoadFromEnvironment>: <Reg8: 61, Reg8: 1, UInt8: 19>
==> 00000519: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 20>
==> 0000051d: <LoadFromEnvironment>: <Reg8: 60, Reg8: 58, UInt8: 141>
==> 00000521: <GetByIdShort>: <Reg8: 59, Reg8: 60, UInt8: 1, string_id: 216>  # String: 'push' (Identifier)
==> 00000526: <NewObjectWithBufferLong>: <Reg8: 58, UInt32: 5885, UInt32: 186861>  # Object: {'name': 'StudyMetadata.json', 'content': null}
==> 00000530: <TryGetById>: <Reg8: 63, Reg8: 42, UInt8: 19, string_id: 18>  # String: 'JSON' (Identifier)
==> 00000536: <GetByIdShort>: <Reg8: 62, Reg8: 63, UInt8: 20, string_id: 232>  # String: 'stringify' (Identifier)
==> 0000053b: <LoadFromEnvironment>: <Reg8: 61, Reg8: 61, UInt8: 17>
==> 0000053f: <GetById>: <Reg8: 61, Reg8: 61, UInt8: 22, string_id: 43046>  # String: 'questionnaire' (Identifier)
==> 00000545: <Call2>: <Reg8: 61, Reg8: 62, Reg8: 63, Reg8: 61>
==> 0000054a: <PutOwnBySlotIdx>: <Reg8: 58, Reg8: 61, UInt8: 1>
==> 0000054e: <Call2>: <Reg8: 58, Reg8: 59, Reg8: 60, Reg8: 58>
==> 00000553: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 20>
==> 00000557: <LoadFromEnvironment>: <Reg8: 58, Reg8: 58, UInt8: 150>
==> 0000055b: <Call1>: <Reg8: 59, Reg8: 58, Reg8: 56>
==> 0000055f: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 23, Reg8: 16>
==> 00000563: <Mov>: <Reg8: 2, Reg8: 5>
==> 00000566: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 24, Reg8: 5>
==> 0000056a: <NewObjectWithBuffer>: <Reg8: 58, UInt16: 1687, UInt16: 5019>  # Object: {'value': null, 'done': false}
==> 00000570: <PutOwnBySlotIdx>: <Reg8: 58, Reg8: 59, UInt8: 0>
==> 00000574: <Ret>: <Reg8: 58>
==> 00000576: <Mov>: <Reg8: 2, Reg8: 7>
==> 00000579: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 24, Reg8: 7>
==> 0000057d: <NewObjectWithBuffer>: <Reg8: 58, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 00000583: <PutOwnBySlotIdx>: <Reg8: 58, Reg8: 0, UInt8: 0>
==> 00000587: <Ret>: <Reg8: 58>
==> 00000589: <Mov>: <Reg8: 2, Reg8: 7>
==> 0000058c: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 24, Reg8: 7>
==> 00000590: <Throw>: <Reg8: 0>
==> 00000592: <JStrictEqual>: <Addr8: 58, Reg8: 3, Reg8: 5>  # Address: 000005cc
==> 00000596: <JStrictEqual>: <Addr8: 13, Reg8: 3, Reg8: 4>  # Address: 000005a3
==> 0000059a: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 22, Reg8: 5>
==> 0000059e: <JmpLong>: <Addr32: 3845>  # Address: 000014a3
==> 000005a3: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 22, Reg8: 5>
==> 000005a7: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 17>
==> 000005ab: <IteratorClose>: <Reg8: 58, UInt8: 0>
==> 000005ae: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 22, Reg8: 56>
==> 000005b2: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 13>
==> 000005b6: <IteratorClose>: <Reg8: 58, UInt8: 0>
==> 000005b9: <Mov>: <Reg8: 2, Reg8: 7>
==> 000005bc: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 24, Reg8: 7>
==> 000005c0: <NewObjectWithBuffer>: <Reg8: 58, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 000005c6: <PutOwnBySlotIdx>: <Reg8: 58, Reg8: 0, UInt8: 0>
==> 000005ca: <Ret>: <Reg8: 58>
==> 000005cc: <Mov>: <Reg8: 2, Reg8: 7>
==> 000005cf: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 24, Reg8: 7>
==> 000005d3: <Throw>: <Reg8: 0>
==> 000005d5: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 21>
==> 000005d9: <Mov>: <Reg8: 6, Reg8: 58>
==> 000005dc: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 22, Reg8: 5>
==> 000005e0: <LoadFromEnvironment>: <Reg8: 59, Reg8: 1, UInt8: 17>
==> 000005e4: <IteratorClose>: <Reg8: 59, UInt8: 1>
==> 000005e7: <Throw>: <Reg8: 58>
==> 000005e9: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 21>
==> 000005ed: <Mov>: <Reg8: 6, Reg8: 58>
==> 000005f0: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 22, Reg8: 56>
==> 000005f4: <LoadFromEnvironment>: <Reg8: 59, Reg8: 1, UInt8: 13>
==> 000005f8: <IteratorClose>: <Reg8: 59, UInt8: 1>
==> 000005fb: <Throw>: <Reg8: 58>
==> 000005fd: <JStrictEqualLong>: <Addr32: 388, Reg8: 3, Reg8: 5>  # Address: 00000781
==> 00000604: <JStrictEqualLong>: <Addr32: 362, Reg8: 3, Reg8: 4>  # Address: 0000076e
==> 0000060b: <StoreToEnvironment>: <Reg8: 1, UInt8: 11, Reg8: 0>
==> 0000060f: <Mov>: <Reg8: 58, Reg8: 0>
==> 00000612: <IteratorBegin>: <Reg8: 60, Reg8: 58>
==> 00000615: <StoreToEnvironment>: <Reg8: 1, UInt8: 11, Reg8: 58>
==> 00000619: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 12, Reg8: 55>
==> 0000061d: <Mov>: <Reg8: 59, Reg8: 60>
==> 00000620: <IteratorNext>: <Reg8: 58, Reg8: 59, Reg8: 58>
==> 00000624: <Mov>: <Reg8: 62, Reg8: 59>
==> 00000627: <StrictEq>: <Reg8: 59, Reg8: 62, Reg8: 55>
==> 0000062b: <JmpTrue>: <Addr8: 7, Reg8: 59>  # Address: 00000632
==> 0000062e: <StoreToEnvironment>: <Reg8: 1, UInt8: 12, Reg8: 58>
==> 00000632: <LoadFromEnvironment>: <Reg8: 60, Reg8: 1, UInt8: 19>
==> 00000636: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 12>
==> 0000063a: <StoreToEnvironment>: <Reg8: 60, UInt8: 12, Reg8: 58>
==> 0000063e: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 12, Reg8: 55>
==> 00000642: <Mov>: <Reg8: 58, Reg8: 62>
==> 00000645: <JmpTrue>: <Addr8: 37, Reg8: 59>  # Address: 0000066a
==> 00000648: <LoadFromEnvironment>: <Reg8: 61, Reg8: 1, UInt8: 11>
==> 0000064c: <Mov>: <Reg8: 60, Reg8: 62>
==> 0000064f: <IteratorNext>: <Reg8: 62, Reg8: 60, Reg8: 61>
==> 00000653: <StrictEq>: <Reg8: 61, Reg8: 60, Reg8: 55>
==> 00000657: <Mov>: <Reg8: 59, Reg8: 61>
==> 0000065a: <Mov>: <Reg8: 58, Reg8: 60>
==> 0000065d: <JmpTrue>: <Addr8: 13, Reg8: 61>  # Address: 0000066a
==> 00000660: <StoreToEnvironment>: <Reg8: 1, UInt8: 12, Reg8: 62>
==> 00000664: <Mov>: <Reg8: 59, Reg8: 61>
==> 00000667: <Mov>: <Reg8: 58, Reg8: 60>
==> 0000066a: <LoadFromEnvironment>: <Reg8: 61, Reg8: 1, UInt8: 19>
==> 0000066e: <LoadFromEnvironment>: <Reg8: 60, Reg8: 1, UInt8: 12>
==> 00000672: <StoreToEnvironment>: <Reg8: 61, UInt8: 13, Reg8: 60>
==> 00000676: <JmpTrue>: <Addr8: 6, Reg8: 59>  # Address: 0000067c
==> 00000679: <IteratorClose>: <Reg8: 58, UInt8: 0>
==> 0000067c: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 19>
==> 00000680: <LoadFromEnvironment>: <Reg8: 58, Reg8: 58, UInt8: 12>
==> 00000684: <JNotLessLong>: <Addr32: 128, Reg8: 58, Reg8: 17>  # Address: 00000704
==> 0000068b: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 19>
==> 0000068f: <LoadFromEnvironment>: <Reg8: 58, Reg8: 58, UInt8: 12>
==> 00000693: <JNotGreaterEqual>: <Addr8: 113, Reg8: 58, Reg8: 56>  # Address: 00000704
==> 00000697: <LoadFromEnvironment>: <Reg8: 64, Reg8: 1, UInt8: 19>
==> 0000069b: <LoadFromEnvironment>: <Reg8: 58, Reg8: 64, UInt8: 13>
==> 0000069f: <JStrictEqual>: <Addr8: 101, Reg8: 58, Reg8: 4>  # Address: 00000704
==> 000006a3: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 20>
==> 000006a7: <LoadFromEnvironment>: <Reg8: 59, Reg8: 58, UInt8: 13>
==> 000006ab: <GetByIdShort>: <Reg8: 61, Reg8: 59, UInt8: 24, string_id: 0>  # String: 'Alert' (Identifier)
==> 000006b0: <GetByIdShort>: <Reg8: 60, Reg8: 61, UInt8: 25, string_id: 73>  # String: 'alert' (Identifier)
==> 000006b5: <LoadFromEnvironment>: <Reg8: 59, Reg8: 58, UInt8: 29>
==> 000006b9: <GetByIdShort>: <Reg8: 62, Reg8: 59, UInt8: 26, string_id: 166>  # String: 'i18n' (Identifier)
==> 000006be: <GetByIdShort>: <Reg8: 59, Reg8: 62, UInt8: 27, string_id: 2>  # String: 't' (Identifier)
==> 000006c3: <Call2>: <Reg8: 59, Reg8: 59, Reg8: 62, Reg8: 19>
==> 000006c8: <LoadFromEnvironment>: <Reg8: 58, Reg8: 58, UInt8: 29>
==> 000006cc: <GetByIdShort>: <Reg8: 63, Reg8: 58, UInt8: 26, string_id: 166>  # String: 'i18n' (Identifier)
==> 000006d1: <GetByIdShort>: <Reg8: 62, Reg8: 63, UInt8: 27, string_id: 2>  # String: 't' (Identifier)
==> 000006d6: <NewObjectWithBuffer>: <Reg8: 58, UInt16: 2458, UInt16: 12859>  # Object: {'level': null}
==> 000006dc: <TryGetById>: <Reg8: 66, Reg8: 42, UInt8: 28, string_id: 23>  # String: 'Math' (Identifier)
==> 000006e2: <GetByIdShort>: <Reg8: 65, Reg8: 66, UInt8: 29, string_id: 83>  # String: 'round' (Identifier)
==> 000006e7: <LoadFromEnvironment>: <Reg8: 64, Reg8: 64, UInt8: 12>
==> 000006eb: <Mul>: <Reg8: 64, Reg8: 64, Reg8: 39>
==> 000006ef: <Call2>: <Reg8: 64, Reg8: 65, Reg8: 66, Reg8: 64>
==> 000006f4: <PutOwnBySlotIdx>: <Reg8: 58, Reg8: 64, UInt8: 0>
==> 000006f8: <Call3>: <Reg8: 58, Reg8: 62, Reg8: 63, Reg8: 18, Reg8: 58>
==> 000006fe: <Call3>: <Reg8: 58, Reg8: 60, Reg8: 61, Reg8: 59, Reg8: 58>
==> 00000704: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 19>
==> 00000708: <LoadFromEnvironment>: <Reg8: 59, Reg8: 1, UInt8: 20>
==> 0000070c: <LoadFromEnvironment>: <Reg8: 59, Reg8: 59, UInt8: 8>
==> 00000710: <GetById>: <Reg8: 59, Reg8: 59, UInt8: 30, string_id: 58844>  # String: 'Paths' (Identifier)
==> 00000716: <GetById>: <Reg8: 59, Reg8: 59, UInt8: 31, string_id: 61575>  # String: 'availableDiskSpace' (Identifier)
==> 0000071c: <StoreToEnvironment>: <Reg8: 58, UInt8: 14, Reg8: 59>
==> 00000720: <LoadFromEnvironment>: <Reg8: 58, Reg8: 58, UInt8: 14>
==> 00000724: <JNotLessLong>: <Addr32: 211, Reg8: 58, Reg8: 20>  # Address: 000007f7
==> 0000072b: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 20>
==> 0000072f: <LoadFromEnvironment>: <Reg8: 59, Reg8: 58, UInt8: 13>
==> 00000733: <GetByIdShort>: <Reg8: 61, Reg8: 59, UInt8: 24, string_id: 0>  # String: 'Alert' (Identifier)
==> 00000738: <GetByIdShort>: <Reg8: 60, Reg8: 61, UInt8: 25, string_id: 73>  # String: 'alert' (Identifier)
==> 0000073d: <LoadFromEnvironment>: <Reg8: 59, Reg8: 58, UInt8: 29>
==> 00000741: <GetByIdShort>: <Reg8: 62, Reg8: 59, UInt8: 26, string_id: 166>  # String: 'i18n' (Identifier)
==> 00000746: <GetByIdShort>: <Reg8: 59, Reg8: 62, UInt8: 27, string_id: 2>  # String: 't' (Identifier)
==> 0000074b: <Call2>: <Reg8: 59, Reg8: 59, Reg8: 62, Reg8: 22>
==> 00000750: <LoadFromEnvironment>: <Reg8: 58, Reg8: 58, UInt8: 29>
==> 00000754: <GetByIdShort>: <Reg8: 62, Reg8: 58, UInt8: 26, string_id: 166>  # String: 'i18n' (Identifier)
==> 00000759: <GetByIdShort>: <Reg8: 58, Reg8: 62, UInt8: 27, string_id: 2>  # String: 't' (Identifier)
==> 0000075e: <Call2>: <Reg8: 58, Reg8: 58, Reg8: 62, Reg8: 21>
==> 00000763: <Call3>: <Reg8: 58, Reg8: 60, Reg8: 61, Reg8: 59, Reg8: 58>
==> 00000769: <JmpLong>: <Addr32: 142>  # Address: 000007f7
==> 0000076e: <Mov>: <Reg8: 2, Reg8: 7>
==> 00000771: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 24, Reg8: 7>
==> 00000775: <NewObjectWithBuffer>: <Reg8: 58, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 0000077b: <PutOwnBySlotIdx>: <Reg8: 58, Reg8: 0, UInt8: 0>
==> 0000077f: <Ret>: <Reg8: 58>
==> 00000781: <Mov>: <Reg8: 2, Reg8: 7>
==> 00000784: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 24, Reg8: 7>
==> 00000788: <Throw>: <Reg8: 0>
==> 0000078a: <JStrictEqualLong>: <Addr32: 4240, Reg8: 3, Reg8: 5>  # Address: 0000181a
==> 00000791: <JStrictEqualLong>: <Addr32: 4214, Reg8: 3, Reg8: 4>  # Address: 00001807
==> 00000798: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 19>
==> 0000079c: <StoreToEnvironment>: <Reg8: 58, UInt8: 11, Reg8: 0>
==> 000007a0: <LoadFromEnvironment>: <Reg8: 58, Reg8: 58, UInt8: 7>
==> 000007a4: <JmpTrue>: <Addr8: 83, Reg8: 58>  # Address: 000007f7
==> 000007a7: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 20>
==> 000007ab: <TryGetById>: <Reg8: 60, Reg8: 42, UInt8: 32, string_id: 44>  # String: 'Promise' (Identifier)
==> 000007b1: <GetById>: <Reg8: 59, Reg8: 60, UInt8: 33, string_id: 41101>  # String: 'all' (Identifier)
==> 000007b7: <LoadFromEnvironment>: <Reg8: 62, Reg8: 58, UInt8: 6>
==> 000007bb: <GetById>: <Reg8: 58, Reg8: 62, UInt8: 34, string_id: 44774>  # String: 'getBatteryLevelAsync' (Identifier)
==> 000007c1: <Call1>: <Reg8: 61, Reg8: 58, Reg8: 62>
==> 000007c5: <NewArray>: <Reg8: 58, UInt16: 2>
==> 000007c9: <DefineOwnInDenseArray>: <Reg8: 58, Reg8: 61, UInt8: 0>
==> 000007cd: <GetById>: <Reg8: 61, Reg8: 62, UInt8: 35, string_id: 44719>  # String: 'getBatteryStateAsync' (Identifier)
==> 000007d3: <Call1>: <Reg8: 61, Reg8: 61, Reg8: 62>
==> 000007d7: <DefineOwnInDenseArray>: <Reg8: 58, Reg8: 61, UInt8: 1>
==> 000007db: <Call2>: <Reg8: 59, Reg8: 59, Reg8: 60, Reg8: 58>
==> 000007e0: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 23, Reg8: 4>
==> 000007e4: <Mov>: <Reg8: 2, Reg8: 5>
==> 000007e7: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 24, Reg8: 5>
==> 000007eb: <NewObjectWithBuffer>: <Reg8: 58, UInt16: 1687, UInt16: 5019>  # Object: {'value': null, 'done': false}
==> 000007f1: <PutOwnBySlotIdx>: <Reg8: 58, Reg8: 59, UInt8: 0>
==> 000007f5: <Ret>: <Reg8: 58>
==> 000007f7: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 19>
==> 000007fb: <LoadFromEnvironment>: <Reg8: 59, Reg8: 1, UInt8: 20>
==> 000007ff: <LoadFromEnvironment>: <Reg8: 60, Reg8: 59, UInt8: 38>
==> 00000803: <GetById>: <Reg8: 61, Reg8: 60, UInt8: 36, string_id: 63267>  # String: 'getKeepAwake' (Identifier)
==> 00000809: <LoadFromEnvironment>: <Reg8: 60, Reg8: 58, UInt8: 1>
==> 0000080d: <Call2>: <Reg8: 60, Reg8: 61, Reg8: 55, Reg8: 60>
==> 00000812: <StoreToEnvironment>: <Reg8: 58, UInt8: 15, Reg8: 60>
==> 00000816: <LoadFromEnvironment>: <Reg8: 60, Reg8: 59, UInt8: 38>
==> 0000081a: <GetById>: <Reg8: 61, Reg8: 60, UInt8: 37, string_id: 48504>  # String: 'getProximityLock' (Identifier)
==> 00000820: <LoadFromEnvironment>: <Reg8: 60, Reg8: 58, UInt8: 1>
==> 00000824: <Call2>: <Reg8: 60, Reg8: 61, Reg8: 55, Reg8: 60>
==> 00000829: <StoreToEnvironment>: <Reg8: 58, UInt8: 16, Reg8: 60>
==> 0000082d: <LoadFromEnvironment>: <Reg8: 60, Reg8: 59, UInt8: 38>
==> 00000831: <GetById>: <Reg8: 61, Reg8: 60, UInt8: 38, string_id: 63195>  # String: 'getActiveStudy' (Identifier)
==> 00000837: <LoadFromEnvironment>: <Reg8: 60, Reg8: 58, UInt8: 1>
==> 0000083b: <Call2>: <Reg8: 60, Reg8: 61, Reg8: 55, Reg8: 60>
==> 00000840: <StoreToEnvironment>: <Reg8: 58, UInt8: 17, Reg8: 60>
==> 00000844: <LoadFromEnvironment>: <Reg8: 60, Reg8: 59, UInt8: 38>
==> 00000848: <GetById>: <Reg8: 61, Reg8: 60, UInt8: 39, string_id: 49724>  # String: 'getDecodingEnabled' (Identifier)
==> 0000084e: <LoadFromEnvironment>: <Reg8: 60, Reg8: 58, UInt8: 1>
==> 00000852: <Call2>: <Reg8: 60, Reg8: 61, Reg8: 55, Reg8: 60>
==> 00000857: <StoreToEnvironment>: <Reg8: 58, UInt8: 18, Reg8: 60>
==> 0000085b: <LoadFromEnvironment>: <Reg8: 60, Reg8: 59, UInt8: 38>
==> 0000085f: <GetById>: <Reg8: 61, Reg8: 60, UInt8: 40, string_id: 52747>  # String: 'getGattMode' (Identifier)
==> 00000865: <LoadFromEnvironment>: <Reg8: 60, Reg8: 58, UInt8: 1>
==> 00000869: <Call2>: <Reg8: 60, Reg8: 61, Reg8: 55, Reg8: 60>
==> 0000086e: <StoreToEnvironment>: <Reg8: 58, UInt8: 19, Reg8: 60>
==> 00000872: <LoadFromEnvironment>: <Reg8: 59, Reg8: 59, UInt8: 38>
==> 00000876: <GetById>: <Reg8: 60, Reg8: 59, UInt8: 41, string_id: 55431>  # String: 'checkZooParams' (Identifier)
==> 0000087c: <LoadFromEnvironment>: <Reg8: 59, Reg8: 58, UInt8: 1>
==> 00000880: <Call2>: <Reg8: 59, Reg8: 60, Reg8: 55, Reg8: 59>
==> 00000885: <StoreToEnvironment>: <Reg8: 58, UInt8: 20, Reg8: 59>
==> 00000889: <LoadFromEnvironment>: <Reg8: 58, Reg8: 58, UInt8: 20>
==> 0000088d: <GetByIdShort>: <Reg8: 58, Reg8: 58, UInt8: 23, string_id: 51>  # String: 'length' (Identifier)
==> 00000892: <JGreaterLong>: <Addr32: 3918, Reg8: 58, Reg8: 56>  # Address: 000017e0
==> 00000899: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 19>
==> 0000089d: <LoadFromEnvironment>: <Reg8: 59, Reg8: 1, UInt8: 20>
==> 000008a1: <LoadFromEnvironment>: <Reg8: 62, Reg8: 59, UInt8: 144>
==> 000008a5: <LoadFromEnvironment>: <Reg8: 61, Reg8: 58, UInt8: 15>
==> 000008a9: <LoadFromEnvironment>: <Reg8: 60, Reg8: 58, UInt8: 16>
==> 000008ad: <Call3>: <Reg8: 60, Reg8: 62, Reg8: 55, Reg8: 61, Reg8: 60>
==> 000008b3: <LoadFromEnvironment>: <Reg8: 60, Reg8: 58, UInt8: 0>
==> 000008b7: <Call2>: <Reg8: 60, Reg8: 60, Reg8: 55, Reg8: 40>
==> 000008bc: <LoadFromEnvironment>: <Reg8: 60, Reg8: 59, UInt8: 67>
==> 000008c0: <PutByIdStrict>: <Reg8: 60, Reg8: 40, UInt8: 1, string_id: 48594>  # String: 'isRecording' (Identifier)
==> 000008c6: <LoadFromEnvironment>: <Reg8: 59, Reg8: 59, UInt8: 38>
==> 000008ca: <GetById>: <Reg8: 59, Reg8: 59, UInt8: 42, string_id: 63209>  # String: 'getAudioIndicator' (Identifier)
==> 000008d0: <LoadFromEnvironment>: <Reg8: 58, Reg8: 58, UInt8: 1>
==> 000008d4: <Call2>: <Reg8: 58, Reg8: 59, Reg8: 55, Reg8: 58>
==> 000008d9: <JmpFalse>: <Addr8: 56, Reg8: 58>  # Address: 00000911
==> 000008dc: <LoadFromEnvironment>: <Reg8: 60, Reg8: 1, UInt8: 19>
==> 000008e0: <LoadFromEnvironment>: <Reg8: 61, Reg8: 1, UInt8: 20>
==> 000008e4: <LoadFromEnvironment>: <Reg8: 58, Reg8: 61, UInt8: 49>
==> 000008e8: <GetById>: <Reg8: 59, Reg8: 58, UInt8: 43, string_id: 53454>  # String: 'playStartTone' (Identifier)
==> 000008ee: <NewObjectWithBuffer>: <Reg8: 58, UInt16: 5882, UInt16: 12859>  # Object: {'allowsRecording': null}
==> 000008f4: <LoadFromEnvironment>: <Reg8: 61, Reg8: 61, UInt8: 38>
==> 000008f8: <GetById>: <Reg8: 61, Reg8: 61, UInt8: 44, string_id: 53547>  # String: 'getSensorEnabled' (Identifier)
==> 000008fe: <LoadFromEnvironment>: <Reg8: 60, Reg8: 60, UInt8: 1>
==> 00000902: <Call3>: <Reg8: 60, Reg8: 61, Reg8: 55, Reg8: 60, Reg8: 23>
==> 00000908: <PutOwnBySlotIdx>: <Reg8: 58, Reg8: 60, UInt8: 0>
==> 0000090c: <Call2>: <Reg8: 58, Reg8: 59, Reg8: 55, Reg8: 58>
==> 00000911: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 19>
==> 00000915: <LoadFromEnvironment>: <Reg8: 59, Reg8: 1, UInt8: 20>
==> 00000919: <LoadFromEnvironment>: <Reg8: 59, Reg8: 59, UInt8: 38>
==> 0000091d: <GetById>: <Reg8: 59, Reg8: 59, UInt8: 45, string_id: 45738>  # String: 'getIntervalTone' (Identifier)
==> 00000923: <LoadFromEnvironment>: <Reg8: 58, Reg8: 58, UInt8: 1>
==> 00000927: <Call2>: <Reg8: 58, Reg8: 59, Reg8: 55, Reg8: 58>
==> 0000092c: <JmpFalseLong>: <Addr32: 131, Reg8: 58>  # Address: 000009af
==> 00000932: <LoadFromEnvironment>: <Reg8: 60, Reg8: 1, UInt8: 19>
==> 00000936: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 20>
==> 0000093a: <LoadFromEnvironment>: <Reg8: 59, Reg8: 58, UInt8: 38>
==> 0000093e: <GetById>: <Reg8: 61, Reg8: 59, UInt8: 46, string_id: 45739>  # String: 'getIntervalToneSeconds' (Identifier)
==> 00000944: <LoadFromEnvironment>: <Reg8: 59, Reg8: 60, UInt8: 1>
==> 00000948: <Call2>: <Reg8: 59, Reg8: 61, Reg8: 55, Reg8: 59>
==> 0000094d: <StoreToEnvironment>: <Reg8: 60, UInt8: 21, Reg8: 59>
==> 00000951: <LoadFromEnvironment>: <Reg8: 59, Reg8: 58, UInt8: 38>
==> 00000955: <GetById>: <Reg8: 61, Reg8: 59, UInt8: 47, string_id: 45220>  # String: 'getIntervalToneType' (Identifier)
==> 0000095b: <LoadFromEnvironment>: <Reg8: 59, Reg8: 60, UInt8: 1>
==> 0000095f: <Call2>: <Reg8: 59, Reg8: 61, Reg8: 55, Reg8: 59>
==> 00000964: <StoreToEnvironment>: <Reg8: 60, UInt8: 22, Reg8: 59>
==> 00000968: <LoadFromEnvironment>: <Reg8: 58, Reg8: 58, UInt8: 77>
==> 0000096c: <JmpFalse>: <Addr8: 26, Reg8: 58>  # Address: 00000986
==> 0000096f: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 20>
==> 00000973: <LoadFromEnvironment>: <Reg8: 59, Reg8: 58, UInt8: 14>
==> 00000977: <GetById>: <Reg8: 59, Reg8: 59, UInt8: 48, string_id: 62295>  # String: 'clearIntervalBg' (Identifier)
==> 0000097d: <LoadFromEnvironment>: <Reg8: 58, Reg8: 58, UInt8: 77>
==> 00000981: <Call2>: <Reg8: 58, Reg8: 59, Reg8: 55, Reg8: 58>
==> 00000986: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 19>
==> 0000098a: <LoadFromEnvironment>: <Reg8: 59, Reg8: 1, UInt8: 20>
==> 0000098e: <LoadFromEnvironment>: <Reg8: 60, Reg8: 59, UInt8: 14>
==> 00000992: <GetById>: <Reg8: 61, Reg8: 60, UInt8: 49, string_id: 54788>  # String: 'setIntervalBg' (Identifier)
==> 00000998: <LoadFromEnvironment>: <Reg8: 60, Reg8: 58, UInt8: 21>
==> 0000099c: <Mul>: <Reg8: 60, Reg8: 60, Reg8: 36>
==> 000009a0: <CreateClosure>: <Reg8: 58, Reg8: 58, function_id: 38084>  # Function: [#38084  of 29 bytes]: 1 params @ offset 0x008ffcbe
==> 000009a5: <Call3>: <Reg8: 58, Reg8: 61, Reg8: 55, Reg8: 58, Reg8: 60>
==> 000009ab: <StoreToEnvironment>: <Reg8: 59, UInt8: 77, Reg8: 58>
==> 000009af: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 19>
==> 000009b3: <LoadFromEnvironment>: <Reg8: 59, Reg8: 1, UInt8: 20>
==> 000009b7: <NewArray>: <Reg8: 60, UInt16: 0>
==> 000009bb: <StoreToEnvironment>: <Reg8: 58, UInt8: 23, Reg8: 60>
==> 000009bf: <LoadFromEnvironment>: <Reg8: 60, Reg8: 59, UInt8: 38>
==> 000009c3: <GetById>: <Reg8: 60, Reg8: 60, UInt8: 50, string_id: 45272>  # String: 'getDATA' (Identifier)
==> 000009c9: <Call1>: <Reg8: 61, Reg8: 60, Reg8: 55>
==> 000009cd: <GetByIdShort>: <Reg8: 60, Reg8: 61, UInt8: 11, string_id: 31>  # String: 'concat' (Identifier)
==> 000009d2: <LoadFromEnvironment>: <Reg8: 59, Reg8: 59, UInt8: 42>
==> 000009d6: <GetById>: <Reg8: 62, Reg8: 59, UInt8: 51, string_id: 46728>  # String: 'getBluetoothSensors' (Identifier)
==> 000009dc: <LoadFromEnvironment>: <Reg8: 59, Reg8: 58, UInt8: 18>
==> 000009e0: <Call3>: <Reg8: 59, Reg8: 62, Reg8: 55, Reg8: 45, Reg8: 59>
==> 000009e6: <Call2>: <Reg8: 61, Reg8: 60, Reg8: 61, Reg8: 59>
==> 000009eb: <GetById>: <Reg8: 60, Reg8: 61, UInt8: 52, string_id: 44331>  # String: 'flatMap' (Identifier)
==> 000009f1: <CreateClosure>: <Reg8: 59, Reg8: 55, function_id: 38085>  # Function: [#38085  of 10 bytes]: 2 params @ offset 0x0072d7fa
==> 000009f6: <Call2>: <Reg8: 61, Reg8: 60, Reg8: 61, Reg8: 59>
==> 000009fb: <GetByIdShort>: <Reg8: 60, Reg8: 61, UInt8: 53, string_id: 122>  # String: 'filter' (Identifier)
==> 00000a00: <CreateClosure>: <Reg8: 59, Reg8: 58, function_id: 38086>  # Function: [#38086  of 38 bytes]: 2 params @ offset 0x008ffcdb
==> 00000a05: <Call2>: <Reg8: 61, Reg8: 60, Reg8: 61, Reg8: 59>
==> 00000a0a: <GetByIdShort>: <Reg8: 60, Reg8: 61, UInt8: 54, string_id: 187>  # String: 'map' (Identifier)
==> 00000a0f: <CreateClosure>: <Reg8: 59, Reg8: 58, function_id: 38087>  # Function: [#38087  of 198 bytes]: 2 params @ offset 0x008ffd01
==> 00000a14: <Call2>: <Reg8: 59, Reg8: 60, Reg8: 61, Reg8: 59>
==> 00000a19: <StoreToEnvironment>: <Reg8: 58, UInt8: 24, Reg8: 59>
==> 00000a1d: <LoadFromEnvironment>: <Reg8: 58, Reg8: 58, UInt8: 24>
==> 00000a21: <GetByIdShort>: <Reg8: 58, Reg8: 58, UInt8: 23, string_id: 51>  # String: 'length' (Identifier)
==> 00000a26: <JStrictNotEqual>: <Addr8: 89, Reg8: 58, Reg8: 56>  # Address: 00000a7f
==> 00000a2a: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 19>
==> 00000a2e: <LoadFromEnvironment>: <Reg8: 58, Reg8: 58, UInt8: 1>
==> 00000a32: <GetById>: <Reg8: 58, Reg8: 58, UInt8: 55, string_id: 41280>  # String: 'recordings' (Identifier)
==> 00000a38: <GetByIdShort>: <Reg8: 58, Reg8: 58, UInt8: 23, string_id: 51>  # String: 'length' (Identifier)
==> 00000a3d: <JNotLessEqual>: <Addr8: 66, Reg8: 58, Reg8: 4>  # Address: 00000a7f
==> 00000a41: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 20>
==> 00000a45: <LoadFromEnvironment>: <Reg8: 59, Reg8: 58, UInt8: 13>
==> 00000a49: <GetByIdShort>: <Reg8: 61, Reg8: 59, UInt8: 24, string_id: 0>  # String: 'Alert' (Identifier)
==> 00000a4e: <GetByIdShort>: <Reg8: 60, Reg8: 61, UInt8: 25, string_id: 73>  # String: 'alert' (Identifier)
==> 00000a53: <LoadFromEnvironment>: <Reg8: 59, Reg8: 58, UInt8: 29>
==> 00000a57: <GetByIdShort>: <Reg8: 62, Reg8: 59, UInt8: 26, string_id: 166>  # String: 'i18n' (Identifier)
==> 00000a5c: <GetByIdShort>: <Reg8: 59, Reg8: 62, UInt8: 27, string_id: 2>  # String: 't' (Identifier)
==> 00000a61: <Call2>: <Reg8: 59, Reg8: 59, Reg8: 62, Reg8: 25>
==> 00000a66: <LoadFromEnvironment>: <Reg8: 58, Reg8: 58, UInt8: 29>
==> 00000a6a: <GetByIdShort>: <Reg8: 62, Reg8: 58, UInt8: 26, string_id: 166>  # String: 'i18n' (Identifier)
==> 00000a6f: <GetByIdShort>: <Reg8: 58, Reg8: 62, UInt8: 27, string_id: 2>  # String: 't' (Identifier)
==> 00000a74: <Call2>: <Reg8: 58, Reg8: 58, Reg8: 62, Reg8: 24>
==> 00000a79: <Call3>: <Reg8: 58, Reg8: 60, Reg8: 61, Reg8: 59, Reg8: 58>
==> 00000a7f: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 19>
==> 00000a83: <LoadFromEnvironment>: <Reg8: 61, Reg8: 58, UInt8: 24>
==> 00000a87: <GetByIdShort>: <Reg8: 60, Reg8: 61, UInt8: 1, string_id: 216>  # String: 'push' (Identifier)
==> 00000a8c: <NewObjectWithBufferLong>: <Reg8: 59, UInt32: 1538, UInt32: 186828>  # Object: {'name': 'Annotation'}
==> 00000a96: <Call2>: <Reg8: 59, Reg8: 60, Reg8: 61, Reg8: 59>
==> 00000a9b: <LoadFromEnvironment>: <Reg8: 61, Reg8: 58, UInt8: 24>
==> 00000a9f: <GetByIdShort>: <Reg8: 60, Reg8: 61, UInt8: 12, string_id: 66>  # String: 'find' (Identifier)
==> 00000aa4: <CreateClosure>: <Reg8: 59, Reg8: 55, function_id: 38088>  # Function: [#38088  of 18 bytes]: 2 params @ offset 0x008ffdc7
==> 00000aa9: <Call2>: <Reg8: 59, Reg8: 60, Reg8: 61, Reg8: 59>
==> 00000aae: <StoreToEnvironment>: <Reg8: 58, UInt8: 25, Reg8: 59>
==> 00000ab2: <LoadFromEnvironment>: <Reg8: 58, Reg8: 58, UInt8: 25>
==> 00000ab6: <JmpFalse>: <Addr8: 45, Reg8: 58>  # Address: 00000ae3
==> 00000ab9: <LoadFromEnvironment>: <Reg8: 61, Reg8: 1, UInt8: 19>
==> 00000abd: <LoadFromEnvironment>: <Reg8: 60, Reg8: 61, UInt8: 24>
==> 00000ac1: <GetByIdShort>: <Reg8: 59, Reg8: 60, UInt8: 1, string_id: 216>  # String: 'push' (Identifier)
==> 00000ac6: <NewObjectWithBufferLong>: <Reg8: 58, UInt32: 2638, UInt32: 186831>  # Object: {'name': 'TotalAcceleration', 'sampleFrequencyMs': null}
==> 00000ad0: <LoadFromEnvironment>: <Reg8: 61, Reg8: 61, UInt8: 25>
==> 00000ad4: <GetById>: <Reg8: 61, Reg8: 61, UInt8: 5, string_id: 49066>  # String: 'sampleFrequencyMs' (Identifier)
==> 00000ada: <PutOwnBySlotIdx>: <Reg8: 58, Reg8: 61, UInt8: 1>
==> 00000ade: <Call2>: <Reg8: 58, Reg8: 59, Reg8: 60, Reg8: 58>
==> 00000ae3: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 19>
==> 00000ae7: <LoadFromEnvironment>: <Reg8: 59, Reg8: 58, UInt8: 25>
==> 00000aeb: <JmpFalse>: <Addr8: 54, Reg8: 59>  # Address: 00000b21
==> 00000aee: <LoadFromEnvironment>: <Reg8: 58, Reg8: 58, UInt8: 1>
==> 00000af2: <GetById>: <Reg8: 59, Reg8: 58, UInt8: 56, string_id: 43509>  # String: 'sensors' (Identifier)
==> 00000af8: <GetByIdShort>: <Reg8: 58, Reg8: 59, UInt8: 57, string_id: 176>  # String: 'indexOf' (Identifier)
==> 00000afd: <Call2>: <Reg8: 58, Reg8: 58, Reg8: 59, Reg8: 26>
==> 00000b02: <JStrictNotEqual>: <Addr8: 31, Reg8: 58, Reg8: 32>  # Address: 00000b21
==> 00000b06: <LoadFromEnvironment>: <Reg8: 59, Reg8: 1, UInt8: 19>
==> 00000b0a: <LoadFromEnvironment>: <Reg8: 61, Reg8: 59, UInt8: 24>
==> 00000b0e: <GetByIdShort>: <Reg8: 60, Reg8: 61, UInt8: 53, string_id: 122>  # String: 'filter' (Identifier)
==> 00000b13: <CreateClosure>: <Reg8: 58, Reg8: 55, function_id: 38089>  # Function: [#38089  of 18 bytes]: 2 params @ offset 0x008ffdd9
==> 00000b18: <Call2>: <Reg8: 58, Reg8: 60, Reg8: 61, Reg8: 58>
==> 00000b1d: <StoreToEnvironment>: <Reg8: 59, UInt8: 24, Reg8: 58>
==> 00000b21: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 19>
==> 00000b25: <LoadFromEnvironment>: <Reg8: 61, Reg8: 58, UInt8: 24>
==> 00000b29: <GetByIdShort>: <Reg8: 60, Reg8: 61, UInt8: 12, string_id: 66>  # String: 'find' (Identifier)
==> 00000b2e: <CreateClosure>: <Reg8: 59, Reg8: 55, function_id: 38090>  # Function: [#38090  of 18 bytes]: 2 params @ offset 0x008ffdeb
==> 00000b33: <Call2>: <Reg8: 59, Reg8: 60, Reg8: 61, Reg8: 59>
==> 00000b38: <StoreToEnvironment>: <Reg8: 58, UInt8: 26, Reg8: 59>
==> 00000b3c: <LoadFromEnvironment>: <Reg8: 58, Reg8: 58, UInt8: 26>
==> 00000b40: <JmpFalseLong>: <Addr32: 140, Reg8: 58>  # Address: 00000bcc
==> 00000b46: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 19>
==> 00000b4a: <LoadFromEnvironment>: <Reg8: 59, Reg8: 1, UInt8: 20>
==> 00000b4e: <LoadFromEnvironment>: <Reg8: 59, Reg8: 59, UInt8: 38>
==> 00000b52: <GetById>: <Reg8: 59, Reg8: 59, UInt8: 58, string_id: 50272>  # String: 'getAdditionalLocation' (Identifier)
==> 00000b58: <LoadFromEnvironment>: <Reg8: 58, Reg8: 58, UInt8: 1>
==> 00000b5c: <Call2>: <Reg8: 58, Reg8: 59, Reg8: 55, Reg8: 58>
==> 00000b61: <JmpFalse>: <Addr8: 107, Reg8: 58>  # Address: 00000bcc
==> 00000b64: <LoadFromEnvironment>: <Reg8: 61, Reg8: 1, UInt8: 19>
==> 00000b68: <LoadFromEnvironment>: <Reg8: 62, Reg8: 1, UInt8: 20>
==> 00000b6c: <LoadFromEnvironment>: <Reg8: 60, Reg8: 61, UInt8: 24>
==> 00000b70: <GetByIdShort>: <Reg8: 59, Reg8: 60, UInt8: 1, string_id: 216>  # String: 'push' (Identifier)
==> 00000b75: <NewObjectWithBufferLong>: <Reg8: 58, UInt32: 2638, UInt32: 186835>  # Object: {'name': 'LocationNetwork', 'sampleFrequencyMs': null}
==> 00000b7f: <LoadFromEnvironment>: <Reg8: 63, Reg8: 62, UInt8: 38>
==> 00000b83: <GetById>: <Reg8: 64, Reg8: 63, UInt8: 59, string_id: 63311>  # String: 'getSensorSpeed' (Identifier)
==> 00000b89: <LoadFromEnvironment>: <Reg8: 63, Reg8: 61, UInt8: 1>
==> 00000b8d: <Call3>: <Reg8: 63, Reg8: 64, Reg8: 55, Reg8: 63, Reg8: 27>
==> 00000b93: <PutOwnBySlotIdx>: <Reg8: 58, Reg8: 63, UInt8: 1>
==> 00000b97: <Call2>: <Reg8: 58, Reg8: 59, Reg8: 60, Reg8: 58>
==> 00000b9c: <LoadFromEnvironment>: <Reg8: 60, Reg8: 61, UInt8: 24>
==> 00000ba0: <GetByIdShort>: <Reg8: 59, Reg8: 60, UInt8: 1, string_id: 216>  # String: 'push' (Identifier)
==> 00000ba5: <NewObjectWithBufferLong>: <Reg8: 58, UInt32: 2638, UInt32: 186839>  # Object: {'name': 'LocationGps', 'sampleFrequencyMs': null}
==> 00000baf: <LoadFromEnvironment>: <Reg8: 62, Reg8: 62, UInt8: 38>
==> 00000bb3: <GetById>: <Reg8: 62, Reg8: 62, UInt8: 59, string_id: 63311>  # String: 'getSensorSpeed' (Identifier)
==> 00000bb9: <LoadFromEnvironment>: <Reg8: 61, Reg8: 61, UInt8: 1>
==> 00000bbd: <Call3>: <Reg8: 61, Reg8: 62, Reg8: 55, Reg8: 61, Reg8: 27>
==> 00000bc3: <PutOwnBySlotIdx>: <Reg8: 58, Reg8: 61, UInt8: 1>
==> 00000bc7: <Call2>: <Reg8: 58, Reg8: 59, Reg8: 60, Reg8: 58>
==> 00000bcc: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 19>
==> 00000bd0: <LoadFromEnvironment>: <Reg8: 59, Reg8: 58, UInt8: 26>
==> 00000bd4: <JmpFalse>: <Addr8: 26, Reg8: 59>  # Address: 00000bee
==> 00000bd7: <LoadFromEnvironment>: <Reg8: 59, Reg8: 1, UInt8: 20>
==> 00000bdb: <LoadFromEnvironment>: <Reg8: 59, Reg8: 59, UInt8: 38>
==> 00000bdf: <GetById>: <Reg8: 59, Reg8: 59, UInt8: 60, string_id: 59397>  # String: 'getLocationNavigation' (Identifier)
==> 00000be5: <LoadFromEnvironment>: <Reg8: 58, Reg8: 58, UInt8: 1>
==> 00000be9: <Call2>: <Reg8: 58, Reg8: 59, Reg8: 55, Reg8: 58>
==> 00000bee: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 19>
==> 00000bf2: <NewArrayWithBuffer>: <Reg8: 61, UInt16: 5, UInt16: 5, UInt16: 17082>  # Array: ['Battery', 'Battery Temp', 'Brightness', 'Network', 'WiFi']
==> 00000bfa: <GetByIdShort>: <Reg8: 60, Reg8: 61, UInt8: 61, string_id: 157>  # String: 'forEach' (Identifier)
==> 00000bff: <CreateClosure>: <Reg8: 59, Reg8: 58, function_id: 38091>  # Function: [#38091  of 90 bytes]: 2 params @ offset 0x008ffdfd
==> 00000c04: <Call2>: <Reg8: 59, Reg8: 60, Reg8: 61, Reg8: 59>
==> 00000c09: <LoadFromEnvironment>: <Reg8: 60, Reg8: 58, UInt8: 24>
==> 00000c0d: <GetByIdShort>: <Reg8: 59, Reg8: 60, UInt8: 12, string_id: 66>  # String: 'find' (Identifier)
==> 00000c12: <CreateClosure>: <Reg8: 58, Reg8: 55, function_id: 38092>  # Function: [#38092  of 18 bytes]: 2 params @ offset 0x008ffe57
==> 00000c17: <Call2>: <Reg8: 58, Reg8: 59, Reg8: 60, Reg8: 58>
==> 00000c1c: <JmpFalse>: <Addr8: 49, Reg8: 58>  # Address: 00000c4d
==> 00000c1f: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 19>
==> 00000c23: <LoadFromEnvironment>: <Reg8: 61, Reg8: 1, UInt8: 20>
==> 00000c27: <LoadFromEnvironment>: <Reg8: 60, Reg8: 61, UInt8: 132>
==> 00000c2b: <GetByIdShort>: <Reg8: 59, Reg8: 60, UInt8: 1, string_id: 216>  # String: 'push' (Identifier)
==> 00000c30: <LoadFromEnvironment>: <Reg8: 61, Reg8: 61, UInt8: 40>
==> 00000c34: <GetById>: <Reg8: 61, Reg8: 61, UInt8: 62, string_id: 53578>  # String: 'recordActivityData' (Identifier)
==> 00000c3a: <GetEnvironment>: <Reg8: 58, Reg8: 58, UInt8: 1>
==> 00000c3e: <CreateClosure>: <Reg8: 58, Reg8: 58, function_id: 38093>  # Function: [#38093  of 92 bytes]: 2 params @ offset 0x008ffe69
==> 00000c43: <Call2>: <Reg8: 58, Reg8: 61, Reg8: 55, Reg8: 58>
==> 00000c48: <Call2>: <Reg8: 58, Reg8: 59, Reg8: 60, Reg8: 58>
==> 00000c4d: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 19>
==> 00000c51: <LoadFromEnvironment>: <Reg8: 61, Reg8: 58, UInt8: 24>
==> 00000c55: <GetByIdShort>: <Reg8: 60, Reg8: 61, UInt8: 53, string_id: 122>  # String: 'filter' (Identifier)
==> 00000c5a: <CreateClosure>: <Reg8: 59, Reg8: 55, function_id: 38094>  # Function: [#38094  of 17 bytes]: 2 params @ offset 0x008ffec5
==> 00000c5f: <Call2>: <Reg8: 61, Reg8: 60, Reg8: 61, Reg8: 59>
==> 00000c64: <GetByIdShort>: <Reg8: 60, Reg8: 61, UInt8: 54, string_id: 187>  # String: 'map' (Identifier)
==> 00000c69: <CreateClosure>: <Reg8: 59, Reg8: 55, function_id: 38095>  # Function: [#38095  of 71 bytes]: 2 params @ offset 0x008ffed6
==> 00000c6e: <Call2>: <Reg8: 59, Reg8: 60, Reg8: 61, Reg8: 59>
==> 00000c73: <StoreToEnvironment>: <Reg8: 58, UInt8: 27, Reg8: 59>
==> 00000c77: <LoadFromEnvironment>: <Reg8: 61, Reg8: 58, UInt8: 24>
==> 00000c7b: <GetByIdShort>: <Reg8: 60, Reg8: 61, UInt8: 12, string_id: 66>  # String: 'find' (Identifier)
==> 00000c80: <CreateClosure>: <Reg8: 59, Reg8: 55, function_id: 38096>  # Function: [#38096  of 18 bytes]: 2 params @ offset 0x008fff1d
==> 00000c85: <Call2>: <Reg8: 59, Reg8: 60, Reg8: 61, Reg8: 59>
==> 00000c8a: <StoreToEnvironment>: <Reg8: 58, UInt8: 28, Reg8: 59>
==> 00000c8e: <LoadFromEnvironment>: <Reg8: 58, Reg8: 58, UInt8: 28>
==> 00000c92: <JmpFalse>: <Addr8: 30, Reg8: 58>  # Address: 00000cb0
==> 00000c95: <LoadFromEnvironment>: <Reg8: 59, Reg8: 1, UInt8: 19>
==> 00000c99: <LoadFromEnvironment>: <Reg8: 61, Reg8: 59, UInt8: 24>
==> 00000c9d: <GetByIdShort>: <Reg8: 60, Reg8: 61, UInt8: 53, string_id: 122>  # String: 'filter' (Identifier)
==> 00000ca2: <CreateClosure>: <Reg8: 58, Reg8: 55, function_id: 38097>  # Function: [#38097  of 27 bytes]: 2 params @ offset 0x008fff2f
==> 00000ca7: <Call2>: <Reg8: 58, Reg8: 60, Reg8: 61, Reg8: 58>
==> 00000cac: <StoreToEnvironment>: <Reg8: 59, UInt8: 24, Reg8: 58>
==> 00000cb0: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 19>
==> 00000cb4: <LoadFromEnvironment>: <Reg8: 61, Reg8: 58, UInt8: 24>
==> 00000cb8: <GetByIdShort>: <Reg8: 60, Reg8: 61, UInt8: 11, string_id: 31>  # String: 'concat' (Identifier)
==> 00000cbd: <LoadFromEnvironment>: <Reg8: 59, Reg8: 58, UInt8: 27>
==> 00000cc1: <Call2>: <Reg8: 59, Reg8: 60, Reg8: 61, Reg8: 59>
==> 00000cc6: <StoreToEnvironment>: <Reg8: 58, UInt8: 24, Reg8: 59>
==> 00000cca: <LoadFromEnvironment>: <Reg8: 58, Reg8: 58, UInt8: 28>
==> 00000cce: <JmpTrue>: <Addr8: 23, Reg8: 58>  # Address: 00000ce5
==> 00000cd1: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 19>
==> 00000cd5: <LoadFromEnvironment>: <Reg8: 58, Reg8: 58, UInt8: 23>
==> 00000cd9: <GetByIdShort>: <Reg8: 58, Reg8: 58, UInt8: 23, string_id: 51>  # String: 'length' (Identifier)
==> 00000cde: <JNotGreaterLong>: <Addr32: 260, Reg8: 58, Reg8: 56>  # Address: 00000de2
==> 00000ce5: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 19>
==> 00000ce9: <LoadFromEnvironment>: <Reg8: 59, Reg8: 1, UInt8: 20>
==> 00000ced: <TryGetById>: <Reg8: 62, Reg8: 42, UInt8: 63, string_id: 50>  # String: 'Set' (Identifier)
==> 00000cf3: <LoadFromEnvironment>: <Reg8: 110, Reg8: 58, UInt8: 23>
==> 00000cf7: <CreateThisForNew>: <Reg8: 61, Reg8: 62, UInt8: 64>
==> 00000cfb: <Mov>: <Reg8: 111, Reg8: 61>
==> 00000cfe: <Construct>: <Reg8: 60, Reg8: 62, UInt8: 2>
==> 00000d02: <SelectObject>: <Reg8: 60, Reg8: 61, Reg8: 60>
==> 00000d06: <StoreToEnvironment>: <Reg8: 58, UInt8: 29, Reg8: 60>
==> 00000d0a: <LoadFromEnvironment>: <Reg8: 60, Reg8: 59, UInt8: 38>
==> 00000d0e: <GetById>: <Reg8: 61, Reg8: 60, UInt8: 59, string_id: 63311>  # String: 'getSensorSpeed' (Identifier)
==> 00000d14: <LoadFromEnvironment>: <Reg8: 60, Reg8: 58, UInt8: 1>
==> 00000d18: <Call3>: <Reg8: 60, Reg8: 61, Reg8: 55, Reg8: 60, Reg8: 28>
==> 00000d1e: <StoreToEnvironment>: <Reg8: 58, UInt8: 30, Reg8: 60>
==> 00000d22: <LoadFromEnvironment>: <Reg8: 62, Reg8: 58, UInt8: 24>
==> 00000d26: <GetByIdShort>: <Reg8: 61, Reg8: 62, UInt8: 1, string_id: 216>  # String: 'push' (Identifier)
==> 00000d2b: <NewObjectWithBufferLong>: <Reg8: 60, UInt32: 2638, UInt32: 183526>  # Object: {'name': 'BluetoothMetadata', 'sampleFrequencyMs': 0}
==> 00000d35: <Call2>: <Reg8: 60, Reg8: 61, Reg8: 62, Reg8: 60>
==> 00000d3a: <NewObject>: <Reg8: 60>
==> 00000d3c: <StoreToEnvironment>: <Reg8: 58, UInt8: 31, Reg8: 60>
==> 00000d40: <NewObject>: <Reg8: 60>
==> 00000d42: <StoreToEnvironment>: <Reg8: 58, UInt8: 32, Reg8: 60>
==> 00000d46: <CreateClosure>: <Reg8: 60, Reg8: 58, function_id: 38098>  # Function: [#38098 makeDataCallback of 0 bytes]: 3 params @ offset 0x0050938f
==> 00000d4b: <StoreToEnvironment>: <Reg8: 58, UInt8: 33, Reg8: 60>
==> 00000d4f: <NewObject>: <Reg8: 60>
==> 00000d51: <StoreToEnvironment>: <Reg8: 58, UInt8: 34, Reg8: 60>
==> 00000d55: <LoadFromEnvironment>: <Reg8: 62, Reg8: 58, UInt8: 23>
==> 00000d59: <GetByIdShort>: <Reg8: 61, Reg8: 62, UInt8: 61, string_id: 157>  # String: 'forEach' (Identifier)
==> 00000d5e: <CreateClosure>: <Reg8: 60, Reg8: 58, function_id: 38099>  # Function: [#38099  of 136 bytes]: 2 params @ offset 0x008fff4a
==> 00000d63: <Call2>: <Reg8: 60, Reg8: 61, Reg8: 62, Reg8: 60>
==> 00000d68: <LoadFromEnvironment>: <Reg8: 59, Reg8: 59, UInt8: 42>
==> 00000d6c: <GetById>: <Reg8: 64, Reg8: 59, UInt8: 65, string_id: 55562>  # String: 'startScan' (Identifier)
==> 00000d72: <LoadFromEnvironment>: <Reg8: 58, Reg8: 58, UInt8: 28>
==> 00000d76: <JmpTrue>: <Addr8: 13, Reg8: 58>  # Address: 00000d83
==> 00000d79: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 19>
==> 00000d7d: <LoadFromEnvironment>: <Reg8: 63, Reg8: 58, UInt8: 23>
==> 00000d81: <Jmp>: <Addr8: 6>  # Address: 00000d87
==> 00000d83: <NewArray>: <Reg8: 63, UInt16: 0>
==> 00000d87: <CreateClosure>: <Reg8: 109, Reg8: 55, function_id: 38100>  # Function: [#38100  of 4 bytes]: 1 params @ offset 0x003fff86
==> 00000d8c: <LoadFromEnvironment>: <Reg8: 59, Reg8: 1, UInt8: 19>
==> 00000d90: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 20>
==> 00000d94: <LoadFromEnvironment>: <Reg8: 105, Reg8: 59, UInt8: 30>
==> 00000d98: <LoadFromEnvironment>: <Reg8: 60, Reg8: 59, UInt8: 19>
==> 00000d9c: <StrictEq>: <Reg8: 104, Reg8: 60, Reg8: 29>
==> 00000da0: <CreateClosure>: <Reg8: 106, Reg8: 59, function_id: 38101>  # Function: [#38101  of 868 bytes]: 2 params @ offset 0x008fffd2
==> 00000da5: <LoadConstUndefined>: <Reg8: 111>
==> 00000da7: <LoadConstFalse>: <Reg8: 110>
==> 00000da9: <Mov>: <Reg8: 108, Reg8: 63>
==> 00000dac: <LoadConstZero>: <Reg8: 107>
==> 00000dae: <Call>: <Reg8: 59, Reg8: 64, UInt8: 8>
==> 00000db2: <LoadFromEnvironment>: <Reg8: 61, Reg8: 58, UInt8: 132>
==> 00000db6: <GetByIdShort>: <Reg8: 60, Reg8: 61, UInt8: 1, string_id: 216>  # String: 'push' (Identifier)
==> 00000dbb: <LoadFromEnvironment>: <Reg8: 59, Reg8: 58, UInt8: 42>
==> 00000dbf: <GetById>: <Reg8: 59, Reg8: 59, UInt8: 66, string_id: 42160>  # String: 'stopScan' (Identifier)
==> 00000dc5: <Call2>: <Reg8: 59, Reg8: 60, Reg8: 61, Reg8: 59>
==> 00000dca: <LoadFromEnvironment>: <Reg8: 60, Reg8: 58, UInt8: 132>
==> 00000dce: <GetByIdShort>: <Reg8: 59, Reg8: 60, UInt8: 1, string_id: 216>  # String: 'push' (Identifier)
==> 00000dd3: <LoadFromEnvironment>: <Reg8: 58, Reg8: 58, UInt8: 42>
==> 00000dd7: <GetById>: <Reg8: 58, Reg8: 58, UInt8: 67, string_id: 46413>  # String: 'disconnectAll' (Identifier)
==> 00000ddd: <Call2>: <Reg8: 58, Reg8: 59, Reg8: 60, Reg8: 58>
==> 00000de2: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 19>
==> 00000de6: <LoadFromEnvironment>: <Reg8: 59, Reg8: 1, UInt8: 20>
==> 00000dea: <LoadFromEnvironment>: <Reg8: 60, Reg8: 59, UInt8: 38>
==> 00000dee: <GetById>: <Reg8: 61, Reg8: 60, UInt8: 68, string_id: 53065>  # String: 'getHttpPush' (Identifier)
==> 00000df4: <LoadFromEnvironment>: <Reg8: 60, Reg8: 58, UInt8: 1>
==> 00000df8: <Call2>: <Reg8: 60, Reg8: 61, Reg8: 55, Reg8: 60>
==> 00000dfd: <StoreToEnvironment>: <Reg8: 58, UInt8: 35, Reg8: 60>
==> 00000e01: <LoadFromEnvironment>: <Reg8: 60, Reg8: 59, UInt8: 38>
==> 00000e05: <GetById>: <Reg8: 61, Reg8: 60, UInt8: 69, string_id: 43236>  # String: 'getMqtt' (Identifier)
==> 00000e0b: <LoadFromEnvironment>: <Reg8: 60, Reg8: 58, UInt8: 1>
==> 00000e0f: <Call2>: <Reg8: 60, Reg8: 61, Reg8: 55, Reg8: 60>
==> 00000e14: <StoreToEnvironment>: <Reg8: 58, UInt8: 36, Reg8: 60>
==> 00000e18: <LoadFromEnvironment>: <Reg8: 59, Reg8: 59, UInt8: 38>
==> 00000e1c: <GetById>: <Reg8: 59, Reg8: 59, UInt8: 70, string_id: 55072>  # String: 'getPushInterruptions' (Identifier)
==> 00000e22: <LoadFromEnvironment>: <Reg8: 58, Reg8: 58, UInt8: 1>
==> 00000e26: <Call2>: <Reg8: 58, Reg8: 59, Reg8: 55, Reg8: 58>
==> 00000e2b: <GetById>: <Reg8: 58, Reg8: 58, UInt8: 71, string_id: 44192>  # String: 'notify' (Identifier)
==> 00000e31: <JmpFalseLong>: <Addr32: 155, Reg8: 58>  # Address: 00000ecc
==> 00000e37: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 19>
==> 00000e3b: <LoadFromEnvironment>: <Reg8: 59, Reg8: 1, UInt8: 20>
==> 00000e3f: <LoadFromEnvironment>: <Reg8: 59, Reg8: 59, UInt8: 38>
==> 00000e43: <GetById>: <Reg8: 60, Reg8: 59, UInt8: 72, string_id: 50828>  # String: 'areNotificationsEnabledForStudy' (Identifier)
==> 00000e49: <LoadFromEnvironment>: <Reg8: 59, Reg8: 58, UInt8: 1>
==> 00000e4d: <LoadFromEnvironment>: <Reg8: 61, Reg8: 58, UInt8: 17>
==> 00000e51: <Eq>: <Reg8: 62, Reg8: 61, Reg8: 45>
==> 00000e55: <LoadConstUndefined>: <Reg8: 58>
==> 00000e57: <JmpTrue>: <Addr8: 9, Reg8: 62>  # Address: 00000e60
==> 00000e5a: <GetById>: <Reg8: 58, Reg8: 61, UInt8: 18, string_id: 58108>  # String: 'studyId' (Identifier)
==> 00000e60: <Call3>: <Reg8: 58, Reg8: 60, Reg8: 55, Reg8: 59, Reg8: 58>
==> 00000e66: <JmpFalse>: <Addr8: 102, Reg8: 58>  # Address: 00000ecc
==> 00000e69: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 19>
==> 00000e6d: <LoadFromEnvironment>: <Reg8: 58, Reg8: 58, UInt8: 35>
==> 00000e71: <GetByIdShort>: <Reg8: 58, Reg8: 58, UInt8: 73, string_id: 140>  # String: 'enabled' (Identifier)
==> 00000e76: <JStrictEqual>: <Addr8: 21, Reg8: 58, Reg8: 40>  # Address: 00000e8b
==> 00000e7a: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 19>
==> 00000e7e: <LoadFromEnvironment>: <Reg8: 58, Reg8: 58, UInt8: 36>
==> 00000e82: <GetByIdShort>: <Reg8: 58, Reg8: 58, UInt8: 73, string_id: 140>  # String: 'enabled' (Identifier)
==> 00000e87: <JStrictNotEqual>: <Addr8: 69, Reg8: 58, Reg8: 40>  # Address: 00000ecc
==> 00000e8b: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 20>
==> 00000e8f: <LoadFromEnvironment>: <Reg8: 58, Reg8: 58, UInt8: 13>
==> 00000e93: <GetById>: <Reg8: 58, Reg8: 58, UInt8: 74, string_id: 47686>  # String: 'AppState' (Identifier)
==> 00000e99: <GetById>: <Reg8: 58, Reg8: 58, UInt8: 75, string_id: 62754>  # String: 'currentState' (Identifier)
==> 00000e9f: <JStrictNotEqual>: <Addr8: 45, Reg8: 58, Reg8: 30>  # Address: 00000ecc
==> 00000ea3: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 19>
==> 00000ea7: <LoadFromEnvironment>: <Reg8: 59, Reg8: 1, UInt8: 20>
==> 00000eab: <LoadFromEnvironment>: <Reg8: 59, Reg8: 59, UInt8: 47>
==> 00000eaf: <GetById>: <Reg8: 59, Reg8: 59, UInt8: 76, string_id: 61517>  # String: 'requestNotificationPermissionsIfUnasked' (Identifier)
==> 00000eb5: <Call1>: <Reg8: 60, Reg8: 59, Reg8: 55>
==> 00000eb9: <GetByIdShort>: <Reg8: 59, Reg8: 60, UInt8: 77, string_id: 32>  # String: 'catch' (Identifier)
==> 00000ebe: <GetEnvironment>: <Reg8: 58, Reg8: 58, UInt8: 1>
==> 00000ec2: <CreateClosure>: <Reg8: 58, Reg8: 58, function_id: 38102>  # Function: [#38102  of 23 bytes]: 2 params @ offset 0x00900336
==> 00000ec7: <Call2>: <Reg8: 58, Reg8: 59, Reg8: 60, Reg8: 58>
==> 00000ecc: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 19>
==> 00000ed0: <LoadFromEnvironment>: <Reg8: 60, Reg8: 1, UInt8: 20>
==> 00000ed4: <LoadFromEnvironment>: <Reg8: 59, Reg8: 60, UInt8: 38>
==> 00000ed8: <GetById>: <Reg8: 61, Reg8: 59, UInt8: 78, string_id: 54647>  # String: 'getSubscription' (Identifier)
==> 00000ede: <LoadFromEnvironment>: <Reg8: 59, Reg8: 58, UInt8: 1>
==> 00000ee2: <Call2>: <Reg8: 59, Reg8: 61, Reg8: 55, Reg8: 59>
==> 00000ee7: <StoreToEnvironment>: <Reg8: 58, UInt8: 37, Reg8: 59>
==> 00000eeb: <LoadFromEnvironment>: <Reg8: 59, Reg8: 60, UInt8: 38>
==> 00000eef: <GetById>: <Reg8: 61, Reg8: 59, UInt8: 79, string_id: 62667>  # String: 'getCustomerId' (Identifier)
==> 00000ef5: <LoadFromEnvironment>: <Reg8: 59, Reg8: 58, UInt8: 1>
==> 00000ef9: <Call2>: <Reg8: 59, Reg8: 61, Reg8: 55, Reg8: 59>
==> 00000efe: <StoreToEnvironment>: <Reg8: 58, UInt8: 38, Reg8: 59>
==> 00000f02: <LoadFromEnvironment>: <Reg8: 59, Reg8: 60, UInt8: 38>
==> 00000f06: <GetById>: <Reg8: 61, Reg8: 59, UInt8: 80, string_id: 63250>  # String: 'getCoordinatesCloaking' (Identifier)
==> 00000f0c: <LoadFromEnvironment>: <Reg8: 59, Reg8: 58, UInt8: 1>
==> 00000f10: <Call2>: <Reg8: 59, Reg8: 61, Reg8: 55, Reg8: 59>
==> 00000f15: <StoreToEnvironment>: <Reg8: 58, UInt8: 39, Reg8: 59>
==> 00000f19: <LoadFromEnvironment>: <Reg8: 59, Reg8: 60, UInt8: 38>
==> 00000f1d: <GetById>: <Reg8: 61, Reg8: 59, UInt8: 81, string_id: 54023>  # String: 'getStandardise' (Identifier)
==> 00000f23: <LoadFromEnvironment>: <Reg8: 59, Reg8: 58, UInt8: 1>
==> 00000f27: <Call2>: <Reg8: 59, Reg8: 61, Reg8: 55, Reg8: 59>
==> 00000f2c: <StoreToEnvironment>: <Reg8: 58, UInt8: 40, Reg8: 59>
==> 00000f30: <StoreNPToEnvironment>: <Reg8: 60, UInt8: 133, Reg8: 45>
==> 00000f34: <StoreNPToEnvironment>: <Reg8: 60, UInt8: 136, Reg8: 45>
==> 00000f38: <StoreNPToEnvironment>: <Reg8: 60, UInt8: 137, Reg8: 38>
==> 00000f3c: <StoreNPToEnvironment>: <Reg8: 60, UInt8: 138, Reg8: 56>
==> 00000f40: <NewArray>: <Reg8: 59, UInt16: 0>
==> 00000f44: <StoreToEnvironment>: <Reg8: 60, UInt8: 139, Reg8: 59>
==> 00000f48: <NewArray>: <Reg8: 59, UInt16: 0>
==> 00000f4c: <StoreToEnvironment>: <Reg8: 60, UInt8: 141, Reg8: 59>
==> 00000f50: <LoadFromEnvironment>: <Reg8: 59, Reg8: 60, UInt8: 38>
==> 00000f54: <GetById>: <Reg8: 61, Reg8: 59, UInt8: 82, string_id: 52363>  # String: 'getEnableSmartName' (Identifier)
==> 00000f5a: <LoadFromEnvironment>: <Reg8: 59, Reg8: 58, UInt8: 1>
==> 00000f5e: <Call2>: <Reg8: 59, Reg8: 61, Reg8: 55, Reg8: 59>
==> 00000f63: <StoreToEnvironment>: <Reg8: 58, UInt8: 41, Reg8: 59>
==> 00000f67: <LoadFromEnvironment>: <Reg8: 59, Reg8: 60, UInt8: 38>
==> 00000f6b: <GetById>: <Reg8: 61, Reg8: 59, UInt8: 83, string_id: 61544>  # String: 'getSmartNamePriority' (Identifier)
==> 00000f71: <LoadFromEnvironment>: <Reg8: 59, Reg8: 58, UInt8: 1>
==> 00000f75: <Call2>: <Reg8: 59, Reg8: 61, Reg8: 55, Reg8: 59>
==> 00000f7a: <StoreToEnvironment>: <Reg8: 58, UInt8: 42, Reg8: 59>
==> 00000f7e: <LoadFromEnvironment>: <Reg8: 59, Reg8: 60, UInt8: 38>
==> 00000f82: <GetById>: <Reg8: 61, Reg8: 59, UInt8: 84, string_id: 63220>  # String: 'getCachedNames' (Identifier)
==> 00000f88: <LoadFromEnvironment>: <Reg8: 59, Reg8: 58, UInt8: 1>
==> 00000f8c: <Call2>: <Reg8: 59, Reg8: 61, Reg8: 55, Reg8: 59>
==> 00000f91: <StoreToEnvironment>: <Reg8: 58, UInt8: 43, Reg8: 59>
==> 00000f95: <LoadFromEnvironment>: <Reg8: 59, Reg8: 60, UInt8: 38>
==> 00000f99: <GetById>: <Reg8: 61, Reg8: 59, UInt8: 85, string_id: 49381>  # String: 'getGlobalRecordingEndingCount' (Identifier)
==> 00000f9f: <LoadFromEnvironment>: <Reg8: 59, Reg8: 58, UInt8: 1>
==> 00000fa3: <Call2>: <Reg8: 59, Reg8: 61, Reg8: 55, Reg8: 59>
==> 00000fa8: <StoreToEnvironment>: <Reg8: 58, UInt8: 44, Reg8: 59>
==> 00000fac: <LoadFromEnvironment>: <Reg8: 59, Reg8: 60, UInt8: 38>
==> 00000fb0: <GetById>: <Reg8: 61, Reg8: 59, UInt8: 86, string_id: 52742>  # String: 'getRulesEnabled' (Identifier)
==> 00000fb6: <LoadFromEnvironment>: <Reg8: 59, Reg8: 58, UInt8: 1>
==> 00000fba: <Call2>: <Reg8: 59, Reg8: 61, Reg8: 55, Reg8: 59>
==> 00000fbf: <StoreToEnvironment>: <Reg8: 58, UInt8: 45, Reg8: 59>
==> 00000fc3: <LoadFromEnvironment>: <Reg8: 59, Reg8: 60, UInt8: 38>
==> 00000fc7: <GetById>: <Reg8: 61, Reg8: 59, UInt8: 87, string_id: 54297>  # String: 'getRulesLogging' (Identifier)
==> 00000fcd: <LoadFromEnvironment>: <Reg8: 59, Reg8: 58, UInt8: 1>
==> 00000fd1: <Call2>: <Reg8: 59, Reg8: 61, Reg8: 55, Reg8: 59>
==> 00000fd6: <StoreToEnvironment>: <Reg8: 58, UInt8: 46, Reg8: 59>
==> 00000fda: <LoadFromEnvironment>: <Reg8: 59, Reg8: 60, UInt8: 38>
==> 00000fde: <GetById>: <Reg8: 61, Reg8: 59, UInt8: 88, string_id: 48891>  # String: 'getRulesRateLimit' (Identifier)
==> 00000fe4: <LoadFromEnvironment>: <Reg8: 59, Reg8: 58, UInt8: 1>
==> 00000fe8: <Call2>: <Reg8: 59, Reg8: 61, Reg8: 55, Reg8: 59>
==> 00000fed: <StoreToEnvironment>: <Reg8: 58, UInt8: 47, Reg8: 59>
==> 00000ff1: <LoadFromEnvironment>: <Reg8: 59, Reg8: 60, UInt8: 55>
==> 00000ff5: <GetById>: <Reg8: 59, Reg8: 59, UInt8: 89, string_id: 62298>  # String: 'clearLogLines' (Identifier)
==> 00000ffb: <Call1>: <Reg8: 59, Reg8: 59, Reg8: 55>
==> 00000fff: <LoadFromEnvironment>: <Reg8: 59, Reg8: 60, UInt8: 59>
==> 00001003: <GetById>: <Reg8: 62, Reg8: 59, UInt8: 90, string_id: 63021>  # String: 'filterRulesToRelevantSensors' (Identifier)
==> 00001009: <LoadFromEnvironment>: <Reg8: 60, Reg8: 60, UInt8: 38>
==> 0000100d: <GetById>: <Reg8: 61, Reg8: 60, UInt8: 91, string_id: 52741>  # String: 'getRules' (Identifier)
==> 00001013: <LoadFromEnvironment>: <Reg8: 60, Reg8: 58, UInt8: 1>
==> 00001017: <Call2>: <Reg8: 61, Reg8: 61, Reg8: 55, Reg8: 60>
==> 0000101c: <CreateClosure>: <Reg8: 60, Reg8: 58, function_id: 38103>  # Function: [#38103  of 48 bytes]: 2 params @ offset 0x0090034d
==> 00001021: <Call3>: <Reg8: 60, Reg8: 62, Reg8: 55, Reg8: 61, Reg8: 60>
==> 00001027: <StoreToEnvironment>: <Reg8: 58, UInt8: 48, Reg8: 60>
==> 0000102b: <GetById>: <Reg8: 60, Reg8: 59, UInt8: 92, string_id: 52826>  # String: 'formatRules' (Identifier)
==> 00001031: <LoadFromEnvironment>: <Reg8: 59, Reg8: 58, UInt8: 48>
==> 00001035: <Call2>: <Reg8: 59, Reg8: 60, Reg8: 55, Reg8: 59>
==> 0000103a: <StoreToEnvironment>: <Reg8: 58, UInt8: 48, Reg8: 59>
==> 0000103e: <LoadFromEnvironment>: <Reg8: 58, Reg8: 58, UInt8: 45>
==> 00001042: <JmpFalse>: <Addr8: 31, Reg8: 58>  # Address: 00001061
==> 00001045: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 19>
==> 00001049: <LoadFromEnvironment>: <Reg8: 60, Reg8: 58, UInt8: 24>
==> 0000104d: <GetByIdShort>: <Reg8: 59, Reg8: 60, UInt8: 1, string_id: 216>  # String: 'push' (Identifier)
==> 00001052: <NewObjectWithBufferLong>: <Reg8: 58, UInt32: 1538, UInt32: 186843>  # Object: {'name': 'Rules'}
==> 0000105c: <Call2>: <Reg8: 58, Reg8: 59, Reg8: 60, Reg8: 58>
==> 00001061: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 19>
==> 00001065: <LoadFromEnvironment>: <Reg8: 58, Reg8: 58, UInt8: 36>
==> 00001069: <GetById>: <Reg8: 58, Reg8: 58, UInt8: 93, string_id: 43289>  # String: 'subscribeEnabled' (Identifier)
==> 0000106f: <JmpFalse>: <Addr8: 63, Reg8: 58>  # Address: 000010ae
==> 00001072: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 19>
==> 00001076: <LoadFromEnvironment>: <Reg8: 58, Reg8: 58, UInt8: 36>
==> 0000107a: <GetById>: <Reg8: 59, Reg8: 58, UInt8: 94, string_id: 49087>  # String: 'subscribeTopics' (Identifier)
==> 00001080: <Eq>: <Reg8: 60, Reg8: 59, Reg8: 45>
==> 00001084: <LoadConstUndefined>: <Reg8: 58>
==> 00001086: <JmpTrue>: <Addr8: 8, Reg8: 60>  # Address: 0000108e
==> 00001089: <GetByIdShort>: <Reg8: 58, Reg8: 59, UInt8: 23, string_id: 51>  # String: 'length' (Identifier)
==> 0000108e: <JNotGreater>: <Addr8: 32, Reg8: 58, Reg8: 56>  # Address: 000010ae
==> 00001092: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 19>
==> 00001096: <LoadFromEnvironment>: <Reg8: 60, Reg8: 58, UInt8: 24>
==> 0000109a: <GetByIdShort>: <Reg8: 59, Reg8: 60, UInt8: 1, string_id: 216>  # String: 'push' (Identifier)
==> 0000109f: <NewObjectWithBufferLong>: <Reg8: 58, UInt32: 1538, UInt32: 186846>  # Object: {'name': 'Mqtt'}
==> 000010a9: <Call2>: <Reg8: 58, Reg8: 59, Reg8: 60, Reg8: 58>
==> 000010ae: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 19>
==> 000010b2: <LoadFromEnvironment>: <Reg8: 59, Reg8: 1, UInt8: 20>
==> 000010b6: <LoadFromEnvironment>: <Reg8: 59, Reg8: 59, UInt8: 38>
==> 000010ba: <GetById>: <Reg8: 60, Reg8: 59, UInt8: 95, string_id: 52560>  # String: 'getAdditionalOrientation' (Identifier)
==> 000010c0: <LoadFromEnvironment>: <Reg8: 59, Reg8: 58, UInt8: 1>
==> 000010c4: <Call2>: <Reg8: 59, Reg8: 60, Reg8: 55, Reg8: 59>
==> 000010c9: <StoreToEnvironment>: <Reg8: 58, UInt8: 49, Reg8: 59>
==> 000010cd: <LoadFromEnvironment>: <Reg8: 58, Reg8: 58, UInt8: 49>
==> 000010d1: <JmpFalseLong>: <Addr32: 221, Reg8: 58>  # Address: 000011ae
==> 000010d7: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 19>
==> 000010db: <LoadFromEnvironment>: <Reg8: 60, Reg8: 58, UInt8: 24>
==> 000010df: <GetByIdShort>: <Reg8: 59, Reg8: 60, UInt8: 12, string_id: 66>  # String: 'find' (Identifier)
==> 000010e4: <CreateClosure>: <Reg8: 58, Reg8: 55, function_id: 38104>  # Function: [#38104  of 18 bytes]: 2 params @ offset 0x0090037d
==> 000010e9: <Call2>: <Reg8: 58, Reg8: 59, Reg8: 60, Reg8: 58>
==> 000010ee: <JmpFalseLong>: <Addr32: 192, Reg8: 58>  # Address: 000011ae
==> 000010f4: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 19>
==> 000010f8: <LoadFromEnvironment>: <Reg8: 59, Reg8: 58, UInt8: 1>
==> 000010fc: <GetById>: <Reg8: 60, Reg8: 59, UInt8: 56, string_id: 43509>  # String: 'sensors' (Identifier)
==> 00001102: <GetByIdShort>: <Reg8: 59, Reg8: 60, UInt8: 57, string_id: 176>  # String: 'indexOf' (Identifier)
==> 00001107: <Call2>: <Reg8: 59, Reg8: 59, Reg8: 60, Reg8: 33>
==> 0000110c: <StrictNeq>: <Reg8: 59, Reg8: 59, Reg8: 32>
==> 00001110: <StoreNPToEnvironment>: <Reg8: 58, UInt8: 50, Reg8: 59>
==> 00001114: <LoadFromEnvironment>: <Reg8: 59, Reg8: 58, UInt8: 1>
==> 00001118: <GetById>: <Reg8: 60, Reg8: 59, UInt8: 56, string_id: 43509>  # String: 'sensors' (Identifier)
==> 0000111e: <GetByIdShort>: <Reg8: 59, Reg8: 60, UInt8: 57, string_id: 176>  # String: 'indexOf' (Identifier)
==> 00001123: <Call2>: <Reg8: 59, Reg8: 59, Reg8: 60, Reg8: 31>
==> 00001128: <StrictNeq>: <Reg8: 59, Reg8: 59, Reg8: 32>
==> 0000112c: <StoreNPToEnvironment>: <Reg8: 58, UInt8: 51, Reg8: 59>
==> 00001130: <LoadFromEnvironment>: <Reg8: 58, Reg8: 58, UInt8: 50>
==> 00001134: <JmpFalse>: <Addr8: 59, Reg8: 58>  # Address: 0000116f
==> 00001137: <LoadFromEnvironment>: <Reg8: 61, Reg8: 1, UInt8: 19>
==> 0000113b: <LoadFromEnvironment>: <Reg8: 62, Reg8: 1, UInt8: 20>
==> 0000113f: <LoadFromEnvironment>: <Reg8: 60, Reg8: 61, UInt8: 24>
==> 00001143: <GetByIdShort>: <Reg8: 59, Reg8: 60, UInt8: 1, string_id: 216>  # String: 'push' (Identifier)
==> 00001148: <NewObjectWithBufferLong>: <Reg8: 58, UInt32: 2638, UInt32: 186849>  # Object: {'name': 'GameOrientation', 'sampleFrequencyMs': null}
==> 00001152: <LoadFromEnvironment>: <Reg8: 62, Reg8: 62, UInt8: 38>
==> 00001156: <GetById>: <Reg8: 62, Reg8: 62, UInt8: 59, string_id: 63311>  # String: 'getSensorSpeed' (Identifier)
==> 0000115c: <LoadFromEnvironment>: <Reg8: 61, Reg8: 61, UInt8: 1>
==> 00001160: <Call3>: <Reg8: 61, Reg8: 62, Reg8: 55, Reg8: 61, Reg8: 34>
==> 00001166: <PutOwnBySlotIdx>: <Reg8: 58, Reg8: 61, UInt8: 1>
==> 0000116a: <Call2>: <Reg8: 58, Reg8: 59, Reg8: 60, Reg8: 58>
==> 0000116f: <LoadFromEnvironment>: <Reg8: 61, Reg8: 1, UInt8: 19>
==> 00001173: <LoadFromEnvironment>: <Reg8: 58, Reg8: 61, UInt8: 51>
==> 00001177: <JmpFalse>: <Addr8: 55, Reg8: 58>  # Address: 000011ae
==> 0000117a: <LoadFromEnvironment>: <Reg8: 62, Reg8: 1, UInt8: 20>
==> 0000117e: <LoadFromEnvironment>: <Reg8: 60, Reg8: 61, UInt8: 24>
==> 00001182: <GetByIdShort>: <Reg8: 59, Reg8: 60, UInt8: 1, string_id: 216>  # String: 'push' (Identifier)
==> 00001187: <NewObjectWithBufferLong>: <Reg8: 58, UInt32: 2638, UInt32: 186853>  # Object: {'name': 'GeomagneticOrientation', 'sampleFrequencyMs': null}
==> 00001191: <LoadFromEnvironment>: <Reg8: 62, Reg8: 62, UInt8: 38>
==> 00001195: <GetById>: <Reg8: 62, Reg8: 62, UInt8: 59, string_id: 63311>  # String: 'getSensorSpeed' (Identifier)
==> 0000119b: <LoadFromEnvironment>: <Reg8: 61, Reg8: 61, UInt8: 1>
==> 0000119f: <Call3>: <Reg8: 61, Reg8: 62, Reg8: 55, Reg8: 61, Reg8: 34>
==> 000011a5: <PutOwnBySlotIdx>: <Reg8: 58, Reg8: 61, UInt8: 1>
==> 000011a9: <Call2>: <Reg8: 58, Reg8: 59, Reg8: 60, Reg8: 58>
==> 000011ae: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 19>
==> 000011b2: <LoadFromEnvironment>: <Reg8: 59, Reg8: 1, UInt8: 20>
==> 000011b6: <LoadFromEnvironment>: <Reg8: 59, Reg8: 59, UInt8: 38>
==> 000011ba: <GetById>: <Reg8: 60, Reg8: 59, UInt8: 96, string_id: 63235>  # String: 'getCheckpoint' (Identifier)
==> 000011c0: <LoadFromEnvironment>: <Reg8: 59, Reg8: 58, UInt8: 1>
==> 000011c4: <Call2>: <Reg8: 59, Reg8: 60, Reg8: 55, Reg8: 59>
==> 000011c9: <StoreToEnvironment>: <Reg8: 58, UInt8: 52, Reg8: 59>
==> 000011cd: <LoadFromEnvironment>: <Reg8: 58, Reg8: 58, UInt8: 52>
==> 000011d1: <JmpFalseLong>: <Addr32: 205, Reg8: 58>  # Address: 0000129e
==> 000011d7: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 19>
==> 000011db: <LoadFromEnvironment>: <Reg8: 59, Reg8: 1, UInt8: 20>
==> 000011df: <LoadFromEnvironment>: <Reg8: 60, Reg8: 59, UInt8: 38>
==> 000011e3: <GetById>: <Reg8: 61, Reg8: 60, UInt8: 97, string_id: 63236>  # String: 'getCheckpointHours' (Identifier)
==> 000011e9: <LoadFromEnvironment>: <Reg8: 60, Reg8: 58, UInt8: 1>
==> 000011ed: <Call2>: <Reg8: 60, Reg8: 61, Reg8: 55, Reg8: 60>
==> 000011f2: <Mul>: <Reg8: 60, Reg8: 60, Reg8: 37>
==> 000011f6: <MulN>: <Reg8: 60, Reg8: 60, Reg8: 37>
==> 000011fa: <MulN>: <Reg8: 60, Reg8: 60, Reg8: 36>
==> 000011fe: <StoreNPToEnvironment>: <Reg8: 58, UInt8: 53, Reg8: 60>
==> 00001202: <LoadFromEnvironment>: <Reg8: 59, Reg8: 59, UInt8: 38>
==> 00001206: <GetById>: <Reg8: 59, Reg8: 59, UInt8: 98, string_id: 63237>  # String: 'getCheckpointMode' (Identifier)
==> 0000120c: <LoadFromEnvironment>: <Reg8: 58, Reg8: 58, UInt8: 1>
==> 00001210: <Call2>: <Reg8: 58, Reg8: 59, Reg8: 55, Reg8: 58>
==> 00001215: <JStrictEqual>: <Addr8: 62, Reg8: 58, Reg8: 35>  # Address: 00001253
==> 00001219: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 19>
==> 0000121d: <LoadFromEnvironment>: <Reg8: 59, Reg8: 1, UInt8: 20>
==> 00001221: <LoadFromEnvironment>: <Reg8: 60, Reg8: 59, UInt8: 14>
==> 00001225: <GetById>: <Reg8: 62, Reg8: 60, UInt8: 49, string_id: 54788>  # String: 'setIntervalBg' (Identifier)
==> 0000122b: <LoadFromEnvironment>: <Reg8: 61, Reg8: 58, UInt8: 53>
==> 0000122f: <CreateClosure>: <Reg8: 60, Reg8: 58, function_id: 38107>  # Function: [#38107  of 43 bytes]: 1 params @ offset 0x009004c6
==> 00001234: <Call3>: <Reg8: 60, Reg8: 62, Reg8: 55, Reg8: 60, Reg8: 61>
==> 0000123a: <StoreToEnvironment>: <Reg8: 58, UInt8: 58, Reg8: 60>
==> 0000123e: <LoadFromEnvironment>: <Reg8: 60, Reg8: 59, UInt8: 132>
==> 00001242: <GetByIdShort>: <Reg8: 59, Reg8: 60, UInt8: 1, string_id: 216>  # String: 'push' (Identifier)
==> 00001247: <CreateClosure>: <Reg8: 58, Reg8: 58, function_id: 38108>  # Function: [#38108  of 29 bytes]: 1 params @ offset 0x009004f1
==> 0000124c: <Call2>: <Reg8: 58, Reg8: 59, Reg8: 60, Reg8: 58>
==> 00001251: <Jmp>: <Addr8: 77>  # Address: 0000129e
==> 00001253: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 19>
==> 00001257: <LoadFromEnvironment>: <Reg8: 59, Reg8: 1, UInt8: 20>
==> 0000125b: <LoadFromEnvironment>: <Reg8: 60, Reg8: 59, UInt8: 38>
==> 0000125f: <GetById>: <Reg8: 61, Reg8: 60, UInt8: 97, string_id: 63236>  # String: 'getCheckpointHours' (Identifier)
==> 00001265: <LoadFromEnvironment>: <Reg8: 60, Reg8: 58, UInt8: 1>
==> 00001269: <Call2>: <Reg8: 60, Reg8: 61, Reg8: 55, Reg8: 60>
==> 0000126e: <StoreToEnvironment>: <Reg8: 58, UInt8: 54, Reg8: 60>
==> 00001272: <StoreNPToEnvironment>: <Reg8: 58, UInt8: 55, Reg8: 45>
==> 00001276: <StoreNPToEnvironment>: <Reg8: 58, UInt8: 56, Reg8: 38>
==> 0000127a: <CreateClosure>: <Reg8: 60, Reg8: 58, function_id: 38105>  # Function: [#38105 scheduleNext of 276 bytes]: 1 params @ offset 0x0090038f
==> 0000127f: <StoreToEnvironment>: <Reg8: 58, UInt8: 57, Reg8: 60>
==> 00001283: <LoadFromEnvironment>: <Reg8: 60, Reg8: 58, UInt8: 57>
==> 00001287: <Call1>: <Reg8: 60, Reg8: 60, Reg8: 56>
==> 0000128b: <LoadFromEnvironment>: <Reg8: 60, Reg8: 59, UInt8: 132>
==> 0000128f: <GetByIdShort>: <Reg8: 59, Reg8: 60, UInt8: 1, string_id: 216>  # String: 'push' (Identifier)
==> 00001294: <CreateClosure>: <Reg8: 58, Reg8: 58, function_id: 38106>  # Function: [#38106  of 35 bytes]: 1 params @ offset 0x009004a3
==> 00001299: <Call2>: <Reg8: 58, Reg8: 59, Reg8: 60, Reg8: 58>
==> 0000129e: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 19>
==> 000012a2: <LoadFromEnvironment>: <Reg8: 59, Reg8: 1, UInt8: 20>
==> 000012a6: <LoadFromEnvironment>: <Reg8: 59, Reg8: 59, UInt8: 38>
==> 000012aa: <GetById>: <Reg8: 60, Reg8: 59, UInt8: 99, string_id: 63249>  # String: 'getContributeSamplingReference' (Identifier)
==> 000012b0: <LoadFromEnvironment>: <Reg8: 59, Reg8: 58, UInt8: 1>
==> 000012b4: <Call2>: <Reg8: 59, Reg8: 60, Reg8: 55, Reg8: 59>
==> 000012b9: <StoreToEnvironment>: <Reg8: 58, UInt8: 59, Reg8: 59>
==> 000012bd: <LoadFromEnvironment>: <Reg8: 58, Reg8: 58, UInt8: 44>
==> 000012c1: <Mod>: <Reg8: 58, Reg8: 58, Reg8: 43>
==> 000012c5: <StrictEq>: <Reg8: 60, Reg8: 58, Reg8: 56>
==> 000012c9: <JStrictNotEqual>: <Addr8: 16, Reg8: 58, Reg8: 56>  # Address: 000012d9
==> 000012cd: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 19>
==> 000012d1: <LoadFromEnvironment>: <Reg8: 58, Reg8: 58, UInt8: 44>
==> 000012d5: <Less>: <Reg8: 60, Reg8: 58, Reg8: 39>
==> 000012d9: <JmpFalse>: <Addr8: 11, Reg8: 60>  # Address: 000012e4
==> 000012dc: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 19>
==> 000012e0: <LoadFromEnvironment>: <Reg8: 60, Reg8: 58, UInt8: 59>
==> 000012e4: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 19>
==> 000012e8: <LoadFromEnvironment>: <Reg8: 59, Reg8: 1, UInt8: 20>
==> 000012ec: <StoreToEnvironment>: <Reg8: 58, UInt8: 60, Reg8: 60>
==> 000012f0: <NewObject>: <Reg8: 60>
==> 000012f2: <StoreToEnvironment>: <Reg8: 59, UInt8: 99, Reg8: 60>
==> 000012f6: <LoadFromEnvironment>: <Reg8: 59, Reg8: 59, UInt8: 38>
==> 000012fa: <GetById>: <Reg8: 60, Reg8: 59, UInt8: 100, string_id: 53936>  # String: 'getActiveFusionModes' (Identifier)
==> 00001300: <LoadFromEnvironment>: <Reg8: 59, Reg8: 58, UInt8: 1>
==> 00001304: <Call3>: <Reg8: 59, Reg8: 60, Reg8: 55, Reg8: 59, Reg8: 40>
==> 0000130a: <StoreToEnvironment>: <Reg8: 58, UInt8: 61, Reg8: 59>
==> 0000130e: <LoadFromEnvironment>: <Reg8: 58, Reg8: 58, UInt8: 61>
==> 00001312: <GetByIdShort>: <Reg8: 58, Reg8: 58, UInt8: 101, string_id: 186>  # String: 'location' (Identifier)
==> 00001317: <JmpFalse>: <Addr8: 88, Reg8: 58>  # Address: 0000136f
==> 0000131a: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 19>
==> 0000131e: <LoadFromEnvironment>: <Reg8: 59, Reg8: 1, UInt8: 20>
==> 00001322: <LoadFromEnvironment>: <Reg8: 59, Reg8: 59, UInt8: 31>
==> 00001326: <GetById>: <Reg8: 60, Reg8: 59, UInt8: 102, string_id: 59408>  # String: 'getRoute' (Identifier)
==> 0000132c: <LoadFromEnvironment>: <Reg8: 59, Reg8: 58, UInt8: 1>
==> 00001330: <Call2>: <Reg8: 59, Reg8: 60, Reg8: 55, Reg8: 59>
==> 00001335: <GetById>: <Reg8: 60, Reg8: 59, UInt8: 103, string_id: 42698>  # String: 'points' (Identifier)
==> 0000133b: <StoreToEnvironment>: <Reg8: 58, UInt8: 62, Reg8: 60>
==> 0000133f: <GetById>: <Reg8: 59, Reg8: 59, UInt8: 104, string_id: 45306>  # String: 'problem' (Identifier)
==> 00001345: <StoreToEnvironment>: <Reg8: 58, UInt8: 63, Reg8: 59>
==> 00001349: <LoadFromEnvironment>: <Reg8: 58, Reg8: 58, UInt8: 63>
==> 0000134d: <JNotEqual>: <Addr8: 21, Reg8: 58, Reg8: 45>  # Address: 00001362
==> 00001351: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 19>
==> 00001355: <LoadFromEnvironment>: <Reg8: 58, Reg8: 58, UInt8: 62>
==> 00001359: <GetByIdShort>: <Reg8: 58, Reg8: 58, UInt8: 23, string_id: 51>  # String: 'length' (Identifier)
==> 0000135e: <JStrictNotEqual>: <Addr8: 17, Reg8: 58, Reg8: 56>  # Address: 0000136f
==> 00001362: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 19>
==> 00001366: <LoadFromEnvironment>: <Reg8: 58, Reg8: 58, UInt8: 61>
==> 0000136a: <DelByVal>: <Reg8: 58, Reg8: 58, Reg8: 41, UInt8: 1>
==> 0000136f: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 19>
==> 00001373: <LoadFromEnvironment>: <Reg8: 59, Reg8: 1, UInt8: 20>
==> 00001377: <TryGetById>: <Reg8: 62, Reg8: 42, UInt8: 105, string_id: 41>  # String: 'Object' (Identifier)
==> 0000137d: <GetByIdShort>: <Reg8: 61, Reg8: 62, UInt8: 106, string_id: 171>  # String: 'keys' (Identifier)
==> 00001382: <LoadFromEnvironment>: <Reg8: 60, Reg8: 58, UInt8: 61>
==> 00001386: <Call2>: <Reg8: 60, Reg8: 61, Reg8: 62, Reg8: 60>
==> 0000138b: <GetByIdShort>: <Reg8: 60, Reg8: 60, UInt8: 23, string_id: 51>  # String: 'length' (Identifier)
==> 00001390: <Greater>: <Reg8: 60, Reg8: 60, Reg8: 56>
==> 00001394: <StoreNPToEnvironment>: <Reg8: 58, UInt8: 64, Reg8: 60>
==> 00001398: <LoadFromEnvironment>: <Reg8: 59, Reg8: 59, UInt8: 38>
==> 0000139c: <GetById>: <Reg8: 60, Reg8: 59, UInt8: 107, string_id: 47798>  # String: 'getZooSystemBackup' (Identifier)
==> 000013a2: <LoadFromEnvironment>: <Reg8: 59, Reg8: 58, UInt8: 1>
==> 000013a6: <Call2>: <Reg8: 59, Reg8: 60, Reg8: 55, Reg8: 59>
==> 000013ab: <StoreToEnvironment>: <Reg8: 58, UInt8: 65, Reg8: 59>
==> 000013af: <TryGetById>: <Reg8: 60, Reg8: 42, UInt8: 105, string_id: 41>  # String: 'Object' (Identifier)
==> 000013b5: <GetByIdShort>: <Reg8: 59, Reg8: 60, UInt8: 108, string_id: 143>  # String: 'entries' (Identifier)
==> 000013ba: <LoadFromEnvironment>: <Reg8: 58, Reg8: 58, UInt8: 61>
==> 000013be: <Call2>: <Reg8: 58, Reg8: 59, Reg8: 60, Reg8: 58>
==> 000013c3: <StoreToEnvironment>: <Reg8: 1, UInt8: 14, Reg8: 58>
==> 000013c7: <Mov>: <Reg8: 59, Reg8: 58>
==> 000013ca: <IteratorBegin>: <Reg8: 58, Reg8: 59>
==> 000013cd: <StoreToEnvironment>: <Reg8: 1, UInt8: 14, Reg8: 59>
==> 000013d1: <StoreToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 58>
==> 000013d5: <LoadFromEnvironment>: <Reg8: 59, Reg8: 1, UInt8: 14>
==> 000013d9: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 13>
==> 000013dd: <IteratorNext>: <Reg8: 59, Reg8: 58, Reg8: 59>
==> 000013e1: <StoreToEnvironment>: <Reg8: 1, UInt8: 13, Reg8: 58>
==> 000013e5: <JStrictEqualLong>: <Addr32: 267, Reg8: 58, Reg8: 55>  # Address: 000014f0
==> 000013ec: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 22, Reg8: 5>
==> 000013f0: <StoreToEnvironment>: <Reg8: 1, UInt8: 15, Reg8: 59>
==> 000013f4: <Mov>: <Reg8: 58, Reg8: 59>
==> 000013f7: <IteratorBegin>: <Reg8: 60, Reg8: 58>
==> 000013fa: <StoreToEnvironment>: <Reg8: 1, UInt8: 15, Reg8: 58>
==> 000013fe: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 16, Reg8: 55>
==> 00001402: <Mov>: <Reg8: 59, Reg8: 60>
==> 00001405: <IteratorNext>: <Reg8: 58, Reg8: 59, Reg8: 58>
==> 00001409: <Mov>: <Reg8: 62, Reg8: 59>
==> 0000140c: <StrictEq>: <Reg8: 59, Reg8: 62, Reg8: 55>
==> 00001410: <JmpTrue>: <Addr8: 7, Reg8: 59>  # Address: 00001417
==> 00001413: <StoreToEnvironment>: <Reg8: 1, UInt8: 16, Reg8: 58>
==> 00001417: <LoadFromEnvironment>: <Reg8: 60, Reg8: 1, UInt8: 19>
==> 0000141b: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 16>
==> 0000141f: <StoreToEnvironment>: <Reg8: 60, UInt8: 66, Reg8: 58>
==> 00001423: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 16, Reg8: 55>
==> 00001427: <Mov>: <Reg8: 58, Reg8: 62>
==> 0000142a: <JmpTrue>: <Addr8: 37, Reg8: 59>  # Address: 0000144f
==> 0000142d: <LoadFromEnvironment>: <Reg8: 61, Reg8: 1, UInt8: 15>
==> 00001431: <Mov>: <Reg8: 60, Reg8: 62>
==> 00001434: <IteratorNext>: <Reg8: 62, Reg8: 60, Reg8: 61>
==> 00001438: <StrictEq>: <Reg8: 61, Reg8: 60, Reg8: 55>
==> 0000143c: <Mov>: <Reg8: 59, Reg8: 61>
==> 0000143f: <Mov>: <Reg8: 58, Reg8: 60>
==> 00001442: <JmpTrue>: <Addr8: 13, Reg8: 61>  # Address: 0000144f
==> 00001445: <StoreToEnvironment>: <Reg8: 1, UInt8: 16, Reg8: 62>
==> 00001449: <Mov>: <Reg8: 59, Reg8: 61>
==> 0000144c: <Mov>: <Reg8: 58, Reg8: 60>
==> 0000144f: <JmpTrue>: <Addr8: 6, Reg8: 59>  # Address: 00001455
==> 00001452: <IteratorClose>: <Reg8: 58, UInt8: 0>
==> 00001455: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 19>
==> 00001459: <LoadFromEnvironment>: <Reg8: 59, Reg8: 1, UInt8: 20>
==> 0000145d: <LoadFromEnvironment>: <Reg8: 59, Reg8: 59, UInt8: 30>
==> 00001461: <GetById>: <Reg8: 60, Reg8: 59, UInt8: 109, string_id: 53634>  # String: 'FUSION_CATEGORIES' (Identifier)
==> 00001467: <LoadFromEnvironment>: <Reg8: 59, Reg8: 58, UInt8: 66>
==> 0000146b: <GetByVal>: <Reg8: 59, Reg8: 60, Reg8: 59>
==> 0000146f: <StoreToEnvironment>: <Reg8: 58, UInt8: 67, Reg8: 59>
==> 00001473: <LoadFromEnvironment>: <Reg8: 58, Reg8: 58, UInt8: 67>
==> 00001477: <JmpFalse>: <Addr8: 112, Reg8: 58>  # Address: 000014e7
==> 0000147a: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 19>
==> 0000147e: <CreateClosure>: <Reg8: 59, Reg8: 58, function_id: 38109>  # Function: [#38109 _loop of 32 bytes]: 2 params @ offset 0x0090050e
==> 00001483: <StoreToEnvironment>: <Reg8: 58, UInt8: 68, Reg8: 59>
==> 00001487: <LoadFromEnvironment>: <Reg8: 58, Reg8: 58, UInt8: 67>
==> 0000148b: <GetById>: <Reg8: 58, Reg8: 58, UInt8: 110, string_id: 40840>  # String: 'outputs' (Identifier)
==> 00001491: <StoreToEnvironment>: <Reg8: 1, UInt8: 18, Reg8: 58>
==> 00001495: <Mov>: <Reg8: 59, Reg8: 58>
==> 00001498: <IteratorBegin>: <Reg8: 58, Reg8: 59>
==> 0000149b: <StoreToEnvironment>: <Reg8: 1, UInt8: 18, Reg8: 59>
==> 0000149f: <StoreToEnvironment>: <Reg8: 1, UInt8: 17, Reg8: 58>
==> 000014a3: <LoadFromEnvironment>: <Reg8: 59, Reg8: 1, UInt8: 18>
==> 000014a7: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 17>
==> 000014ab: <IteratorNext>: <Reg8: 59, Reg8: 58, Reg8: 59>
==> 000014af: <StoreToEnvironment>: <Reg8: 1, UInt8: 17, Reg8: 58>
==> 000014b3: <JStrictEqual>: <Addr8: 52, Reg8: 58, Reg8: 55>  # Address: 000014e7
==> 000014b7: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 19>
==> 000014bb: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 22, Reg8: 4>
==> 000014bf: <StoreToEnvironment>: <Reg8: 58, UInt8: 69, Reg8: 59>
==> 000014c3: <LoadFromEnvironment>: <Reg8: 59, Reg8: 58, UInt8: 68>
==> 000014c7: <LoadFromEnvironment>: <Reg8: 58, Reg8: 58, UInt8: 69>
==> 000014cb: <Call2>: <Reg8: 59, Reg8: 59, Reg8: 55, Reg8: 58>
==> 000014d0: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 23, Reg8: 43>
==> 000014d4: <Mov>: <Reg8: 2, Reg8: 5>
==> 000014d7: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 24, Reg8: 5>
==> 000014db: <NewObjectWithBuffer>: <Reg8: 58, UInt16: 1687, UInt16: 5019>  # Object: {'value': null, 'done': false}
==> 000014e1: <PutOwnBySlotIdx>: <Reg8: 58, Reg8: 59, UInt8: 0>
==> 000014e5: <Ret>: <Reg8: 58>
==> 000014e7: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 22, Reg8: 56>
==> 000014eb: <JmpLong>: <Addr32: -278>  # Address: 000013d5
==> 000014f0: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 20>
==> 000014f4: <LoadFromEnvironment>: <Reg8: 59, Reg8: 58, UInt8: 135>
==> 000014f8: <GetByIdShort>: <Reg8: 58, Reg8: 59, UInt8: 111, string_id: 154>  # String: 'fn' (Identifier)
==> 000014fd: <JEqual>: <Addr8: 9, Reg8: 58, Reg8: 45>  # Address: 00001506
==> 00001501: <Call2>: <Reg8: 58, Reg8: 58, Reg8: 59, Reg8: 45>
==> 00001506: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 19>
==> 0000150a: <LoadFromEnvironment>: <Reg8: 59, Reg8: 1, UInt8: 20>
==> 0000150e: <LoadFromEnvironment>: <Reg8: 61, Reg8: 58, UInt8: 2>
==> 00001512: <CreateClosure>: <Reg8: 60, Reg8: 55, function_id: 38110>  # Function: [#38110  of 43 bytes]: 2 params @ offset 0x0090052e
==> 00001517: <Call2>: <Reg8: 60, Reg8: 61, Reg8: 55, Reg8: 60>
==> 0000151c: <LoadFromEnvironment>: <Reg8: 60, Reg8: 59, UInt8: 16>
==> 00001520: <GetById>: <Reg8: 62, Reg8: 60, UInt8: 112, string_id: 56208>  # String: 'createStream' (Identifier)
==> 00001526: <LoadFromEnvironment>: <Reg8: 60, Reg8: 59, UInt8: 38>
==> 0000152a: <GetById>: <Reg8: 61, Reg8: 60, UInt8: 113, string_id: 63354>  # String: 'getStream' (Identifier)
==> 00001530: <LoadFromEnvironment>: <Reg8: 60, Reg8: 58, UInt8: 1>
==> 00001534: <Call2>: <Reg8: 61, Reg8: 61, Reg8: 55, Reg8: 60>
==> 00001539: <CreateClosure>: <Reg8: 60, Reg8: 58, function_id: 38111>  # Function: [#38111  of 171 bytes]: 2 params @ offset 0x00900559
==> 0000153e: <Call3>: <Reg8: 60, Reg8: 62, Reg8: 55, Reg8: 61, Reg8: 60>
==> 00001544: <StoreToEnvironment>: <Reg8: 59, UInt8: 134, Reg8: 60>
==> 00001548: <LoadFromEnvironment>: <Reg8: 60, Reg8: 59, UInt8: 63>
==> 0000154c: <GetById>: <Reg8: 60, Reg8: 60, UInt8: 114, string_id: 44518>  # String: 'createMeshtasticStreamer' (Identifier)
==> 00001552: <LoadFromEnvironment>: <Reg8: 59, Reg8: 59, UInt8: 38>
==> 00001556: <GetById>: <Reg8: 61, Reg8: 59, UInt8: 115, string_id: 60119>  # String: 'getMeshtastic' (Identifier)
==> 0000155c: <LoadFromEnvironment>: <Reg8: 59, Reg8: 58, UInt8: 1>
==> 00001560: <Call2>: <Reg8: 59, Reg8: 61, Reg8: 55, Reg8: 59>
==> 00001565: <Call2>: <Reg8: 59, Reg8: 60, Reg8: 55, Reg8: 59>
==> 0000156a: <StoreToEnvironment>: <Reg8: 58, UInt8: 70, Reg8: 59>
==> 0000156e: <LoadFromEnvironment>: <Reg8: 58, Reg8: 58, UInt8: 70>
==> 00001572: <JEqual>: <Addr8: 31, Reg8: 58, Reg8: 45>  # Address: 00001591
==> 00001576: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 19>
==> 0000157a: <LoadFromEnvironment>: <Reg8: 59, Reg8: 1, UInt8: 20>
==> 0000157e: <LoadFromEnvironment>: <Reg8: 60, Reg8: 59, UInt8: 132>
==> 00001582: <GetByIdShort>: <Reg8: 59, Reg8: 60, UInt8: 1, string_id: 216>  # String: 'push' (Identifier)
==> 00001587: <CreateClosure>: <Reg8: 58, Reg8: 58, function_id: 38112>  # Function: [#38112  of 19 bytes]: 1 params @ offset 0x00900604
==> 0000158c: <Call2>: <Reg8: 58, Reg8: 59, Reg8: 60, Reg8: 58>
==> 00001591: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 19>
==> 00001595: <LoadFromEnvironment>: <Reg8: 59, Reg8: 1, UInt8: 20>
==> 00001599: <LoadFromEnvironment>: <Reg8: 60, Reg8: 59, UInt8: 15>
==> 0000159d: <GetById>: <Reg8: 64, Reg8: 60, UInt8: 116, string_id: 48535>  # String: 'internalStartRecording' (Identifier)
==> 000015a3: <LoadFromEnvironment>: <Reg8: 63, Reg8: 58, UInt8: 24>
==> 000015a7: <LoadFromEnvironment>: <Reg8: 60, Reg8: 59, UInt8: 38>
==> 000015ab: <GetById>: <Reg8: 61, Reg8: 60, UInt8: 17, string_id: 42505>  # String: 'getUniqueDeviceId' (Identifier)
==> 000015b1: <LoadFromEnvironment>: <Reg8: 60, Reg8: 58, UInt8: 1>
==> 000015b5: <Call2>: <Reg8: 62, Reg8: 61, Reg8: 55, Reg8: 60>
==> 000015ba: <LoadFromEnvironment>: <Reg8: 60, Reg8: 59, UInt8: 38>
==> 000015be: <GetById>: <Reg8: 61, Reg8: 60, UInt8: 117, string_id: 63376>  # String: 'getUncalibrated' (Identifier)
==> 000015c4: <LoadFromEnvironment>: <Reg8: 60, Reg8: 58, UInt8: 1>
==> 000015c8: <Call2>: <Reg8: 61, Reg8: 61, Reg8: 55, Reg8: 60>
==> 000015cd: <LoadFromEnvironment>: <Reg8: 60, Reg8: 58, UInt8: 40>
==> 000015d1: <LoadFromEnvironment>: <Reg8: 87, Reg8: 59, UInt8: 100>
==> 000015d5: <LoadFromEnvironment>: <Reg8: 86, Reg8: 58, UInt8: 35>
==> 000015d9: <LoadFromEnvironment>: <Reg8: 85, Reg8: 58, UInt8: 36>
==> 000015dd: <LoadFromEnvironment>: <Reg8: 59, Reg8: 59, UInt8: 38>
==> 000015e1: <GetById>: <Reg8: 65, Reg8: 59, UInt8: 17, string_id: 42505>  # String: 'getUniqueDeviceId' (Identifier)
==> 000015e7: <LoadFromEnvironment>: <Reg8: 59, Reg8: 58, UInt8: 1>
==> 000015eb: <Call2>: <Reg8: 84, Reg8: 65, Reg8: 55, Reg8: 59>
==> 000015f0: <LoadFromEnvironment>: <Reg8: 83, Reg8: 58, UInt8: 39>
==> 000015f4: <LoadFromEnvironment>: <Reg8: 82, Reg8: 58, UInt8: 40>
==> 000015f8: <LoadFromEnvironment>: <Reg8: 81, Reg8: 58, UInt8: 41>
==> 000015fc: <LoadFromEnvironment>: <Reg8: 80, Reg8: 58, UInt8: 42>
==> 00001600: <LoadFromEnvironment>: <Reg8: 79, Reg8: 58, UInt8: 43>
==> 00001604: <LoadFromEnvironment>: <Reg8: 78, Reg8: 58, UInt8: 48>
==> 00001608: <LoadFromEnvironment>: <Reg8: 77, Reg8: 58, UInt8: 45>
==> 0000160c: <JmpFalse>: <Addr8: 20, Reg8: 77>  # Address: 00001620
==> 0000160f: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 19>
==> 00001613: <LoadFromEnvironment>: <Reg8: 58, Reg8: 58, UInt8: 48>
==> 00001617: <GetByIdShort>: <Reg8: 58, Reg8: 58, UInt8: 23, string_id: 51>  # String: 'length' (Identifier)
==> 0000161c: <Greater>: <Reg8: 77, Reg8: 58, Reg8: 56>
==> 00001620: <LoadFromEnvironment>: <Reg8: 65, Reg8: 1, UInt8: 19>
==> 00001624: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 20>
==> 00001628: <LoadFromEnvironment>: <Reg8: 58, Reg8: 58, UInt8: 38>
==> 0000162c: <GetById>: <Reg8: 67, Reg8: 58, UInt8: 72, string_id: 50828>  # String: 'areNotificationsEnabledForStudy' (Identifier)
==> 00001632: <LoadFromEnvironment>: <Reg8: 59, Reg8: 65, UInt8: 1>
==> 00001636: <LoadFromEnvironment>: <Reg8: 66, Reg8: 65, UInt8: 17>
==> 0000163a: <Eq>: <Reg8: 68, Reg8: 66, Reg8: 45>
==> 0000163e: <LoadConstUndefined>: <Reg8: 58>
==> 00001640: <JmpTrue>: <Addr8: 9, Reg8: 68>  # Address: 00001649
==> 00001643: <GetById>: <Reg8: 58, Reg8: 66, UInt8: 18, string_id: 58108>  # String: 'studyId' (Identifier)
==> 00001649: <CreateClosure>: <Reg8: 100, Reg8: 65, function_id: 38113>  # Function: [#38113  of 38 bytes]: 1 params @ offset 0x00900617
==> 0000164e: <LoadFromEnvironment>: <Reg8: 65, Reg8: 1, UInt8: 19>
==> 00001652: <LoadFromEnvironment>: <Reg8: 66, Reg8: 1, UInt8: 20>
==> 00001656: <Call3>: <Reg8: 99, Reg8: 67, Reg8: 55, Reg8: 59, Reg8: 58>
==> 0000165c: <LoadFromEnvironment>: <Reg8: 98, Reg8: 65, UInt8: 60>
==> 00001660: <LoadFromEnvironment>: <Reg8: 58, Reg8: 66, UInt8: 38>
==> 00001664: <GetById>: <Reg8: 59, Reg8: 58, UInt8: 118, string_id: 55727>  # String: 'getHumanReadableTimestampsFormat' (Identifier)
==> 0000166a: <LoadFromEnvironment>: <Reg8: 58, Reg8: 65, UInt8: 1>
==> 0000166e: <Call2>: <Reg8: 97, Reg8: 59, Reg8: 55, Reg8: 58>
==> 00001673: <LoadFromEnvironment>: <Reg8: 96, Reg8: 65, UInt8: 46>
==> 00001677: <LoadFromEnvironment>: <Reg8: 95, Reg8: 65, UInt8: 47>
==> 0000167b: <LoadFromEnvironment>: <Reg8: 93, Reg8: 65, UInt8: 1>
==> 0000167f: <LoadFromEnvironment>: <Reg8: 92, Reg8: 65, UInt8: 61>
==> 00001683: <LoadFromEnvironment>: <Reg8: 91, Reg8: 65, UInt8: 65>
==> 00001687: <LoadFromEnvironment>: <Reg8: 90, Reg8: 65, UInt8: 17>
==> 0000168b: <LoadFromEnvironment>: <Reg8: 89, Reg8: 66, UInt8: 134>
==> 0000168f: <LoadFromEnvironment>: <Reg8: 88, Reg8: 65, UInt8: 70>
==> 00001693: <LoadConstZero>: <Reg8: 111>
==> 00001695: <Mov>: <Reg8: 110, Reg8: 86>
==> 00001698: <Mov>: <Reg8: 109, Reg8: 85>
==> 0000169b: <Mov>: <Reg8: 108, Reg8: 84>
==> 0000169e: <Mov>: <Reg8: 107, Reg8: 83>
==> 000016a1: <Mov>: <Reg8: 106, Reg8: 82>
==> 000016a4: <Mov>: <Reg8: 105, Reg8: 81>
==> 000016a7: <Mov>: <Reg8: 104, Reg8: 80>
==> 000016aa: <Mov>: <Reg8: 103, Reg8: 79>
==> 000016ad: <Mov>: <Reg8: 102, Reg8: 78>
==> 000016b0: <Mov>: <Reg8: 101, Reg8: 77>
==> 000016b3: <LoadConstZero>: <Reg8: 94>
==> 000016b5: <Call>: <Reg8: 59, Reg8: 87, UInt8: 24>
==> 000016b9: <NewObjectWithBuffer>: <Reg8: 58, UInt16: 5883, UInt16: 51333>  # Object: {'httpPush': null, 'stream': null, 'mqttPush': null, 'mqttSubscribe': null, 'subscription': null, 'customerId': null, 'rulesEnabled': null, 'numRules': null, 'numDecoders': null, 'startOnBoot': null, 'isInStudy': null, 'standardise': null, 'uncalibrated': null, 'sensorZoo': null, 'ignoringBatteryOptimizations': null}
==> 000016bf: <LoadFromEnvironment>: <Reg8: 67, Reg8: 65, UInt8: 35>
==> 000016c3: <GetByIdShort>: <Reg8: 67, Reg8: 67, UInt8: 73, string_id: 140>  # String: 'enabled' (Identifier)
==> 000016c8: <PutOwnBySlotIdx>: <Reg8: 58, Reg8: 67, UInt8: 0>
==> 000016cc: <LoadFromEnvironment>: <Reg8: 66, Reg8: 66, UInt8: 134>
==> 000016d0: <Neq>: <Reg8: 66, Reg8: 66, Reg8: 45>
==> 000016d4: <PutOwnBySlotIdx>: <Reg8: 58, Reg8: 66, UInt8: 1>
==> 000016d8: <LoadFromEnvironment>: <Reg8: 66, Reg8: 65, UInt8: 36>
==> 000016dc: <GetByIdShort>: <Reg8: 66, Reg8: 66, UInt8: 73, string_id: 140>  # String: 'enabled' (Identifier)
==> 000016e1: <PutOwnBySlotIdx>: <Reg8: 58, Reg8: 66, UInt8: 2>
==> 000016e5: <LoadFromEnvironment>: <Reg8: 65, Reg8: 65, UInt8: 36>
==> 000016e9: <GetById>: <Reg8: 67, Reg8: 65, UInt8: 93, string_id: 43289>  # String: 'subscribeEnabled' (Identifier)
==> 000016ef: <JmpFalse>: <Addr8: 35, Reg8: 67>  # Address: 00001712
==> 000016f2: <LoadFromEnvironment>: <Reg8: 65, Reg8: 1, UInt8: 19>
==> 000016f6: <LoadFromEnvironment>: <Reg8: 65, Reg8: 65, UInt8: 36>
==> 000016fa: <GetById>: <Reg8: 66, Reg8: 65, UInt8: 94, string_id: 49087>  # String: 'subscribeTopics' (Identifier)
==> 00001700: <Eq>: <Reg8: 68, Reg8: 66, Reg8: 45>
==> 00001704: <LoadConstUndefined>: <Reg8: 65>
==> 00001706: <JmpTrue>: <Addr8: 8, Reg8: 68>  # Address: 0000170e
==> 00001709: <GetByIdShort>: <Reg8: 65, Reg8: 66, UInt8: 23, string_id: 51>  # String: 'length' (Identifier)
==> 0000170e: <Greater>: <Reg8: 67, Reg8: 65, Reg8: 56>
==> 00001712: <LoadFromEnvironment>: <Reg8: 65, Reg8: 1, UInt8: 19>
==> 00001716: <LoadFromEnvironment>: <Reg8: 66, Reg8: 1, UInt8: 20>
==> 0000171a: <PutOwnBySlotIdx>: <Reg8: 58, Reg8: 67, UInt8: 3>
==> 0000171e: <LoadFromEnvironment>: <Reg8: 67, Reg8: 65, UInt8: 37>
==> 00001722: <PutOwnBySlotIdx>: <Reg8: 58, Reg8: 67, UInt8: 4>
==> 00001726: <LoadFromEnvironment>: <Reg8: 67, Reg8: 65, UInt8: 38>
==> 0000172a: <PutOwnBySlotIdx>: <Reg8: 58, Reg8: 67, UInt8: 5>
==> 0000172e: <LoadFromEnvironment>: <Reg8: 67, Reg8: 65, UInt8: 45>
==> 00001732: <PutOwnBySlotIdx>: <Reg8: 58, Reg8: 67, UInt8: 6>
==> 00001736: <LoadFromEnvironment>: <Reg8: 67, Reg8: 65, UInt8: 48>
==> 0000173a: <GetByIdShort>: <Reg8: 67, Reg8: 67, UInt8: 23, string_id: 51>  # String: 'length' (Identifier)
==> 0000173f: <PutOwnBySlotIdx>: <Reg8: 58, Reg8: 67, UInt8: 7>
==> 00001743: <LoadFromEnvironment>: <Reg8: 67, Reg8: 66, UInt8: 38>
==> 00001747: <GetById>: <Reg8: 68, Reg8: 67, UInt8: 119, string_id: 63257>  # String: 'getCustomDecoders' (Identifier)
==> 0000174d: <LoadFromEnvironment>: <Reg8: 67, Reg8: 65, UInt8: 1>
==> 00001751: <Call2>: <Reg8: 67, Reg8: 68, Reg8: 55, Reg8: 67>
==> 00001756: <GetByIdShort>: <Reg8: 67, Reg8: 67, UInt8: 23, string_id: 51>  # String: 'length' (Identifier)
==> 0000175b: <PutOwnBySlotIdx>: <Reg8: 58, Reg8: 67, UInt8: 8>
==> 0000175f: <LoadFromEnvironment>: <Reg8: 67, Reg8: 66, UInt8: 38>
==> 00001763: <GetById>: <Reg8: 68, Reg8: 67, UInt8: 120, string_id: 56007>  # String: 'getRecordOnBoot' (Identifier)
==> 00001769: <LoadFromEnvironment>: <Reg8: 67, Reg8: 65, UInt8: 1>
==> 0000176d: <Call2>: <Reg8: 67, Reg8: 68, Reg8: 55, Reg8: 67>
==> 00001772: <PutOwnBySlotIdx>: <Reg8: 58, Reg8: 67, UInt8: 9>
==> 00001776: <LoadFromEnvironment>: <Reg8: 67, Reg8: 65, UInt8: 17>
==> 0000177a: <Neq>: <Reg8: 67, Reg8: 67, Reg8: 45>
==> 0000177e: <PutOwnBySlotIdx>: <Reg8: 58, Reg8: 67, UInt8: 10>
==> 00001782: <LoadFromEnvironment>: <Reg8: 67, Reg8: 65, UInt8: 40>
==> 00001786: <PutOwnBySlotIdx>: <Reg8: 58, Reg8: 67, UInt8: 11>
==> 0000178a: <LoadFromEnvironment>: <Reg8: 66, Reg8: 66, UInt8: 38>
==> 0000178e: <GetById>: <Reg8: 67, Reg8: 66, UInt8: 117, string_id: 63376>  # String: 'getUncalibrated' (Identifier)
==> 00001794: <LoadFromEnvironment>: <Reg8: 66, Reg8: 65, UInt8: 1>
==> 00001798: <Call2>: <Reg8: 66, Reg8: 67, Reg8: 55, Reg8: 66>
==> 0000179d: <PutOwnBySlotIdx>: <Reg8: 58, Reg8: 66, UInt8: 12>
==> 000017a1: <LoadFromEnvironment>: <Reg8: 66, Reg8: 65, UInt8: 64>
==> 000017a5: <PutOwnBySlotIdx>: <Reg8: 58, Reg8: 66, UInt8: 13>
==> 000017a9: <LoadFromEnvironment>: <Reg8: 65, Reg8: 65, UInt8: 11>
==> 000017ad: <PutOwnBySlotIdx>: <Reg8: 58, Reg8: 65, UInt8: 14>
==> 000017b1: <LoadConstUndefined>: <Reg8: 111>
==> 000017b3: <Mov>: <Reg8: 110, Reg8: 63>
==> 000017b6: <Mov>: <Reg8: 109, Reg8: 62>
==> 000017b9: <Mov>: <Reg8: 108, Reg8: 61>
==> 000017bc: <Mov>: <Reg8: 107, Reg8: 60>
==> 000017bf: <Mov>: <Reg8: 106, Reg8: 59>
==> 000017c2: <Mov>: <Reg8: 105, Reg8: 58>
==> 000017c5: <Call>: <Reg8: 59, Reg8: 64, UInt8: 7>
==> 000017c9: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 23, Reg8: 44>
==> 000017cd: <Mov>: <Reg8: 2, Reg8: 5>
==> 000017d0: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 24, Reg8: 5>
==> 000017d4: <NewObjectWithBuffer>: <Reg8: 58, UInt16: 1687, UInt16: 5019>  # Object: {'value': null, 'done': false}
==> 000017da: <PutOwnBySlotIdx>: <Reg8: 58, Reg8: 59, UInt8: 0>
==> 000017de: <Ret>: <Reg8: 58>
==> 000017e0: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 20>
==> 000017e4: <LoadFromEnvironment>: <Reg8: 58, Reg8: 58, UInt8: 13>
==> 000017e8: <GetByIdShort>: <Reg8: 59, Reg8: 58, UInt8: 24, string_id: 0>  # String: 'Alert' (Identifier)
==> 000017ed: <GetByIdShort>: <Reg8: 58, Reg8: 59, UInt8: 25, string_id: 73>  # String: 'alert' (Identifier)
==> 000017f2: <Call3>: <Reg8: 58, Reg8: 58, Reg8: 59, Reg8: 46, Reg8: 47>
==> 000017f8: <Mov>: <Reg8: 2, Reg8: 7>
==> 000017fb: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 24, Reg8: 7>
==> 000017ff: <NewObjectWithBuffer>: <Reg8: 58, UInt16: 1687, UInt16: 51849>  # Object: {'value': undefined, 'done': true}
==> 00001805: <Ret>: <Reg8: 58>
==> 00001807: <Mov>: <Reg8: 2, Reg8: 7>
==> 0000180a: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 24, Reg8: 7>
==> 0000180e: <NewObjectWithBuffer>: <Reg8: 58, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 00001814: <PutOwnBySlotIdx>: <Reg8: 58, Reg8: 0, UInt8: 0>
==> 00001818: <Ret>: <Reg8: 58>
==> 0000181a: <Mov>: <Reg8: 2, Reg8: 7>
==> 0000181d: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 24, Reg8: 7>
==> 00001821: <Throw>: <Reg8: 0>
==> 00001823: <JStrictEqualLong>: <Addr32: 743, Reg8: 3, Reg8: 5>  # Address: 00001b0a
==> 0000182a: <JStrictEqualLong>: <Addr32: 717, Reg8: 3, Reg8: 4>  # Address: 00001af7
==> 00001831: <StoreToEnvironment>: <Reg8: 1, UInt8: 20, Reg8: 48>
==> 00001835: <CreateEnvironment>: <Reg8: 66, Reg8: 48, UInt32: 77>
==> 0000183c: <StoreToEnvironment>: <Reg8: 1, UInt8: 19, Reg8: 66>
==> 00001840: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 0>
==> 00001844: <StoreToEnvironment>: <Reg8: 66, UInt8: 0, Reg8: 58>
==> 00001848: <LoadFromEnvironment>: <Reg8: 60, Reg8: 1, UInt8: 1>
==> 0000184c: <StoreToEnvironment>: <Reg8: 66, UInt8: 1, Reg8: 60>
==> 00001850: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 2>
==> 00001854: <StoreToEnvironment>: <Reg8: 66, UInt8: 2, Reg8: 58>
==> 00001858: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 3>
==> 0000185c: <StoreToEnvironment>: <Reg8: 66, UInt8: 3, Reg8: 58>
==> 00001860: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 4>
==> 00001864: <StoreToEnvironment>: <Reg8: 66, UInt8: 4, Reg8: 58>
==> 00001868: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 5>
==> 0000186c: <StoreToEnvironment>: <Reg8: 66, UInt8: 5, Reg8: 58>
==> 00001870: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 6>
==> 00001874: <StoreToEnvironment>: <Reg8: 66, UInt8: 6, Reg8: 58>
==> 00001878: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 7>
==> 0000187c: <StoreToEnvironment>: <Reg8: 66, UInt8: 7, Reg8: 58>
==> 00001880: <LoadFromEnvironment>: <Reg8: 59, Reg8: 1, UInt8: 8>
==> 00001884: <StoreToEnvironment>: <Reg8: 66, UInt8: 8, Reg8: 59>
==> 00001888: <LoadFromEnvironment>: <Reg8: 59, Reg8: 1, UInt8: 9>
==> 0000188c: <StoreToEnvironment>: <Reg8: 66, UInt8: 9, Reg8: 59>
==> 00001890: <LoadFromEnvironment>: <Reg8: 59, Reg8: 1, UInt8: 10>
==> 00001894: <StoreToEnvironment>: <Reg8: 66, UInt8: 10, Reg8: 59>
==> 00001898: <StoreNPToEnvironment>: <Reg8: 66, UInt8: 11, Reg8: 55>
==> 0000189c: <StoreNPToEnvironment>: <Reg8: 66, UInt8: 12, Reg8: 55>
==> 000018a0: <StoreNPToEnvironment>: <Reg8: 66, UInt8: 13, Reg8: 55>
==> 000018a4: <StoreNPToEnvironment>: <Reg8: 66, UInt8: 14, Reg8: 55>
==> 000018a8: <StoreNPToEnvironment>: <Reg8: 66, UInt8: 15, Reg8: 55>
==> 000018ac: <StoreNPToEnvironment>: <Reg8: 66, UInt8: 16, Reg8: 55>
==> 000018b0: <StoreNPToEnvironment>: <Reg8: 66, UInt8: 17, Reg8: 55>
==> 000018b4: <StoreNPToEnvironment>: <Reg8: 66, UInt8: 18, Reg8: 55>
==> 000018b8: <StoreNPToEnvironment>: <Reg8: 66, UInt8: 19, Reg8: 55>
==> 000018bc: <StoreNPToEnvironment>: <Reg8: 66, UInt8: 20, Reg8: 55>
==> 000018c0: <StoreNPToEnvironment>: <Reg8: 66, UInt8: 21, Reg8: 55>
==> 000018c4: <StoreNPToEnvironment>: <Reg8: 66, UInt8: 22, Reg8: 55>
==> 000018c8: <StoreNPToEnvironment>: <Reg8: 66, UInt8: 23, Reg8: 55>
==> 000018cc: <StoreNPToEnvironment>: <Reg8: 66, UInt8: 24, Reg8: 55>
==> 000018d0: <StoreNPToEnvironment>: <Reg8: 66, UInt8: 25, Reg8: 55>
==> 000018d4: <StoreNPToEnvironment>: <Reg8: 66, UInt8: 26, Reg8: 55>
==> 000018d8: <StoreNPToEnvironment>: <Reg8: 66, UInt8: 27, Reg8: 55>
==> 000018dc: <StoreNPToEnvironment>: <Reg8: 66, UInt8: 28, Reg8: 55>
==> 000018e0: <StoreNPToEnvironment>: <Reg8: 66, UInt8: 29, Reg8: 55>
==> 000018e4: <StoreNPToEnvironment>: <Reg8: 66, UInt8: 30, Reg8: 55>
==> 000018e8: <StoreNPToEnvironment>: <Reg8: 66, UInt8: 31, Reg8: 55>
==> 000018ec: <StoreNPToEnvironment>: <Reg8: 66, UInt8: 32, Reg8: 55>
==> 000018f0: <StoreNPToEnvironment>: <Reg8: 66, UInt8: 33, Reg8: 55>
==> 000018f4: <StoreNPToEnvironment>: <Reg8: 66, UInt8: 34, Reg8: 55>
==> 000018f8: <StoreNPToEnvironment>: <Reg8: 66, UInt8: 35, Reg8: 55>
==> 000018fc: <StoreNPToEnvironment>: <Reg8: 66, UInt8: 36, Reg8: 55>
==> 00001900: <StoreNPToEnvironment>: <Reg8: 66, UInt8: 37, Reg8: 55>
==> 00001904: <StoreNPToEnvironment>: <Reg8: 66, UInt8: 38, Reg8: 55>
==> 00001908: <StoreNPToEnvironment>: <Reg8: 66, UInt8: 39, Reg8: 55>
==> 0000190c: <StoreNPToEnvironment>: <Reg8: 66, UInt8: 40, Reg8: 55>
==> 00001910: <StoreNPToEnvironment>: <Reg8: 66, UInt8: 41, Reg8: 55>
==> 00001914: <StoreNPToEnvironment>: <Reg8: 66, UInt8: 42, Reg8: 55>
==> 00001918: <StoreNPToEnvironment>: <Reg8: 66, UInt8: 43, Reg8: 55>
==> 0000191c: <StoreNPToEnvironment>: <Reg8: 66, UInt8: 44, Reg8: 55>
==> 00001920: <StoreNPToEnvironment>: <Reg8: 66, UInt8: 45, Reg8: 55>
==> 00001924: <StoreNPToEnvironment>: <Reg8: 66, UInt8: 46, Reg8: 55>
==> 00001928: <StoreNPToEnvironment>: <Reg8: 66, UInt8: 47, Reg8: 55>
==> 0000192c: <StoreNPToEnvironment>: <Reg8: 66, UInt8: 48, Reg8: 55>
==> 00001930: <StoreNPToEnvironment>: <Reg8: 66, UInt8: 49, Reg8: 55>
==> 00001934: <StoreNPToEnvironment>: <Reg8: 66, UInt8: 50, Reg8: 55>
==> 00001938: <StoreNPToEnvironment>: <Reg8: 66, UInt8: 51, Reg8: 55>
==> 0000193c: <StoreNPToEnvironment>: <Reg8: 66, UInt8: 52, Reg8: 55>
==> 00001940: <StoreNPToEnvironment>: <Reg8: 66, UInt8: 53, Reg8: 55>
==> 00001944: <StoreNPToEnvironment>: <Reg8: 66, UInt8: 54, Reg8: 55>
==> 00001948: <StoreNPToEnvironment>: <Reg8: 66, UInt8: 55, Reg8: 55>
==> 0000194c: <StoreNPToEnvironment>: <Reg8: 66, UInt8: 56, Reg8: 55>
==> 00001950: <StoreNPToEnvironment>: <Reg8: 66, UInt8: 57, Reg8: 55>
==> 00001954: <StoreNPToEnvironment>: <Reg8: 66, UInt8: 58, Reg8: 55>
==> 00001958: <StoreNPToEnvironment>: <Reg8: 66, UInt8: 59, Reg8: 55>
==> 0000195c: <StoreNPToEnvironment>: <Reg8: 66, UInt8: 60, Reg8: 55>
==> 00001960: <StoreNPToEnvironment>: <Reg8: 66, UInt8: 61, Reg8: 55>
==> 00001964: <StoreNPToEnvironment>: <Reg8: 66, UInt8: 62, Reg8: 55>
==> 00001968: <StoreNPToEnvironment>: <Reg8: 66, UInt8: 63, Reg8: 55>
==> 0000196c: <StoreNPToEnvironment>: <Reg8: 66, UInt8: 64, Reg8: 55>
==> 00001970: <StoreNPToEnvironment>: <Reg8: 66, UInt8: 65, Reg8: 55>
==> 00001974: <StoreNPToEnvironment>: <Reg8: 66, UInt8: 66, Reg8: 55>
==> 00001978: <StoreNPToEnvironment>: <Reg8: 66, UInt8: 67, Reg8: 55>
==> 0000197c: <StoreNPToEnvironment>: <Reg8: 66, UInt8: 68, Reg8: 55>
==> 00001980: <StoreNPToEnvironment>: <Reg8: 66, UInt8: 69, Reg8: 55>
==> 00001984: <StoreNPToEnvironment>: <Reg8: 66, UInt8: 70, Reg8: 55>
==> 00001988: <StoreNPToEnvironment>: <Reg8: 66, UInt8: 71, Reg8: 55>
==> 0000198c: <StoreNPToEnvironment>: <Reg8: 66, UInt8: 72, Reg8: 55>
==> 00001990: <StoreNPToEnvironment>: <Reg8: 66, UInt8: 73, Reg8: 55>
==> 00001994: <StoreNPToEnvironment>: <Reg8: 66, UInt8: 74, Reg8: 55>
==> 00001998: <StoreNPToEnvironment>: <Reg8: 66, UInt8: 75, Reg8: 55>
==> 0000199c: <StoreNPToEnvironment>: <Reg8: 66, UInt8: 76, Reg8: 55>
==> 000019a0: <LoadFromEnvironment>: <Reg8: 59, Reg8: 48, UInt8: 175>
==> 000019a4: <Call2>: <Reg8: 59, Reg8: 59, Reg8: 56, Reg8: 60>
==> 000019a9: <JmpTrueLong>: <Addr32: 224, Reg8: 59>  # Address: 00001a89
==> 000019af: <JmpFalse>: <Addr8: 13, Reg8: 58>  # Address: 000019bc
==> 000019b2: <LoadFromEnvironment>: <Reg8: 59, Reg8: 48, UInt8: 72>
==> 000019b6: <JmpTrueLong>: <Addr32: 171, Reg8: 59>  # Address: 00001a61
==> 000019bc: <LoadFromEnvironment>: <Reg8: 59, Reg8: 48, UInt8: 13>
==> 000019c0: <GetByIdShort>: <Reg8: 65, Reg8: 59, UInt8: 24, string_id: 0>  # String: 'Alert' (Identifier)
==> 000019c5: <GetByIdShort>: <Reg8: 64, Reg8: 65, UInt8: 25, string_id: 73>  # String: 'alert' (Identifier)
==> 000019ca: <LoadFromEnvironment>: <Reg8: 59, Reg8: 48, UInt8: 29>
==> 000019ce: <GetByIdShort>: <Reg8: 61, Reg8: 59, UInt8: 26, string_id: 166>  # String: 'i18n' (Identifier)
==> 000019d3: <GetByIdShort>: <Reg8: 59, Reg8: 61, UInt8: 27, string_id: 2>  # String: 't' (Identifier)
==> 000019d8: <Call2>: <Reg8: 63, Reg8: 59, Reg8: 61, Reg8: 52>
==> 000019dd: <LoadFromEnvironment>: <Reg8: 59, Reg8: 48, UInt8: 29>
==> 000019e1: <GetByIdShort>: <Reg8: 61, Reg8: 59, UInt8: 26, string_id: 166>  # String: 'i18n' (Identifier)
==> 000019e6: <GetByIdShort>: <Reg8: 59, Reg8: 61, UInt8: 27, string_id: 2>  # String: 't' (Identifier)
==> 000019eb: <Call2>: <Reg8: 109, Reg8: 59, Reg8: 61, Reg8: 51>
==> 000019f0: <NewObjectWithBuffer>: <Reg8: 59, UInt16: 2705, UInt16: 43983>  # Object: {'text': null, 'style': 'cancel'}
==> 000019f6: <LoadFromEnvironment>: <Reg8: 61, Reg8: 48, UInt8: 29>
==> 000019fa: <GetByIdShort>: <Reg8: 67, Reg8: 61, UInt8: 26, string_id: 166>  # String: 'i18n' (Identifier)
==> 000019ff: <GetByIdShort>: <Reg8: 61, Reg8: 67, UInt8: 27, string_id: 2>  # String: 't' (Identifier)
==> 00001a04: <Call2>: <Reg8: 61, Reg8: 61, Reg8: 67, Reg8: 50>
==> 00001a09: <PutOwnBySlotIdx>: <Reg8: 59, Reg8: 61, UInt8: 0>
==> 00001a0d: <NewArray>: <Reg8: 61, UInt16: 2>
==> 00001a11: <DefineOwnInDenseArray>: <Reg8: 61, Reg8: 59, UInt8: 0>
==> 00001a15: <NewObjectWithBuffer>: <Reg8: 59, UInt16: 2706, UInt16: 44166>  # Object: {'text': null, 'onPress': null}
==> 00001a1b: <LoadFromEnvironment>: <Reg8: 67, Reg8: 48, UInt8: 29>
==> 00001a1f: <GetByIdShort>: <Reg8: 68, Reg8: 67, UInt8: 26, string_id: 166>  # String: 'i18n' (Identifier)
==> 00001a24: <GetByIdShort>: <Reg8: 67, Reg8: 68, UInt8: 27, string_id: 2>  # String: 't' (Identifier)
==> 00001a29: <Call2>: <Reg8: 67, Reg8: 67, Reg8: 68, Reg8: 49>
==> 00001a2e: <PutOwnBySlotIdx>: <Reg8: 59, Reg8: 67, UInt8: 0>
==> 00001a32: <CreateClosure>: <Reg8: 66, Reg8: 66, function_id: 38083>  # Function: [#38083 onPress of 37 bytes]: 1 params @ offset 0x008ffc99
==> 00001a37: <PutOwnBySlotIdx>: <Reg8: 59, Reg8: 66, UInt8: 1>
==> 00001a3b: <DefineOwnInDenseArray>: <Reg8: 61, Reg8: 59, UInt8: 1>
==> 00001a3f: <NewObjectWithBuffer>: <Reg8: 107, UInt16: 2906, UInt16: 5022>  # Object: {'cancelable': false}
==> 00001a45: <Mov>: <Reg8: 111, Reg8: 65>
==> 00001a48: <Mov>: <Reg8: 110, Reg8: 63>
==> 00001a4b: <Mov>: <Reg8: 108, Reg8: 61>
==> 00001a4e: <Call>: <Reg8: 59, Reg8: 64, UInt8: 5>
==> 00001a52: <Mov>: <Reg8: 2, Reg8: 7>
==> 00001a55: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 24, Reg8: 7>
==> 00001a59: <NewObjectWithBuffer>: <Reg8: 59, UInt16: 1687, UInt16: 51849>  # Object: {'value': undefined, 'done': true}
==> 00001a5f: <Ret>: <Reg8: 59>
==> 00001a61: <LoadFromEnvironment>: <Reg8: 59, Reg8: 48, UInt8: 18>
==> 00001a65: <GetById>: <Reg8: 61, Reg8: 59, UInt8: 121, string_id: 55203>  # String: 'sendMessage' (Identifier)
==> 00001a6b: <NewObjectWithBufferLong>: <Reg8: 59, UInt32: 5881, UInt32: 186825>  # Object: {'alert': 'Maximum number of stored recordings, delete recordings or upgrade to paid.'}
==> 00001a75: <Call2>: <Reg8: 59, Reg8: 61, Reg8: 55, Reg8: 59>
==> 00001a7a: <Mov>: <Reg8: 2, Reg8: 7>
==> 00001a7d: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 24, Reg8: 7>
==> 00001a81: <NewObjectWithBuffer>: <Reg8: 59, UInt16: 1687, UInt16: 51849>  # Object: {'value': undefined, 'done': true}
==> 00001a87: <Ret>: <Reg8: 59>
==> 00001a89: <LoadFromEnvironment>: <Reg8: 59, Reg8: 48, UInt8: 172>
==> 00001a8d: <Call2>: <Reg8: 59, Reg8: 59, Reg8: 56, Reg8: 60>
==> 00001a92: <JmpFalse>: <Addr8: 64, Reg8: 59>  # Address: 00001ad2
==> 00001a95: <JmpTrue>: <Addr8: 61, Reg8: 58>  # Address: 00001ad2
==> 00001a98: <LoadFromEnvironment>: <Reg8: 58, Reg8: 48, UInt8: 13>
==> 00001a9c: <GetByIdShort>: <Reg8: 61, Reg8: 58, UInt8: 24, string_id: 0>  # String: 'Alert' (Identifier)
==> 00001aa1: <GetByIdShort>: <Reg8: 60, Reg8: 61, UInt8: 25, string_id: 73>  # String: 'alert' (Identifier)
==> 00001aa6: <LoadFromEnvironment>: <Reg8: 58, Reg8: 48, UInt8: 29>
==> 00001aaa: <GetByIdShort>: <Reg8: 59, Reg8: 58, UInt8: 26, string_id: 166>  # String: 'i18n' (Identifier)
==> 00001aaf: <GetByIdShort>: <Reg8: 58, Reg8: 59, UInt8: 27, string_id: 2>  # String: 't' (Identifier)
==> 00001ab4: <Call2>: <Reg8: 59, Reg8: 58, Reg8: 59, Reg8: 54>
==> 00001ab9: <LoadFromEnvironment>: <Reg8: 58, Reg8: 48, UInt8: 29>
==> 00001abd: <GetByIdShort>: <Reg8: 62, Reg8: 58, UInt8: 26, string_id: 166>  # String: 'i18n' (Identifier)
==> 00001ac2: <GetByIdShort>: <Reg8: 58, Reg8: 62, UInt8: 27, string_id: 2>  # String: 't' (Identifier)
==> 00001ac7: <Call2>: <Reg8: 58, Reg8: 58, Reg8: 62, Reg8: 53>
==> 00001acc: <Call3>: <Reg8: 58, Reg8: 60, Reg8: 61, Reg8: 59, Reg8: 58>
==> 00001ad2: <LoadFromEnvironment>: <Reg8: 58, Reg8: 48, UInt8: 14>
==> 00001ad6: <GetById>: <Reg8: 58, Reg8: 58, UInt8: 122, string_id: 63869>  # String: 'isIgnoringBatteryOptimizations' (Identifier)
==> 00001adc: <Call1>: <Reg8: 59, Reg8: 58, Reg8: 55>
==> 00001ae0: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 23, Reg8: 5>
==> 00001ae4: <Mov>: <Reg8: 2, Reg8: 5>
==> 00001ae7: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 24, Reg8: 5>
==> 00001aeb: <NewObjectWithBuffer>: <Reg8: 58, UInt16: 1687, UInt16: 5019>  # Object: {'value': null, 'done': false}
==> 00001af1: <PutOwnBySlotIdx>: <Reg8: 58, Reg8: 59, UInt8: 0>
==> 00001af5: <Ret>: <Reg8: 58>
==> 00001af7: <Mov>: <Reg8: 2, Reg8: 7>
==> 00001afa: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 24, Reg8: 7>
==> 00001afe: <NewObjectWithBuffer>: <Reg8: 58, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 00001b04: <PutOwnBySlotIdx>: <Reg8: 58, Reg8: 0, UInt8: 0>
==> 00001b08: <Ret>: <Reg8: 58>
==> 00001b0a: <Mov>: <Reg8: 2, Reg8: 7>
==> 00001b0d: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 24, Reg8: 7>
==> 00001b11: <Throw>: <Reg8: 0>
==> 00001b13: <Catch>: <Reg8: 58>
==> 00001b15: <Mov>: <Reg8: 6, Reg8: 58>
==> 00001b18: <StoreToEnvironment>: <Reg8: 1, UInt8: 21, Reg8: 58>
==> 00001b1c: <LoadFromEnvironment>: <Reg8: 58, Reg8: 1, UInt8: 22>
==> 00001b20: <JStrictEqual>: <Addr8: 26, Reg8: 56, Reg8: 58>  # Address: 00001b3a
==> 00001b24: <JStrictEqual>: <Addr8: 13, Reg8: 5, Reg8: 58>  # Address: 00001b31
==> 00001b28: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 23, Reg8: 57>
==> 00001b2c: <JmpLong>: <Addr32: -6723>  # Address: 000000e9
==> 00001b31: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 23, Reg8: 7>
==> 00001b35: <JmpLong>: <Addr32: -6732>  # Address: 000000e9
==> 00001b3a: <Mov>: <Reg8: 2, Reg8: 7>
==> 00001b3d: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 24, Reg8: 7>
==> 00001b41: <Throw>: <Reg8: 6>
==> 00001b43: <JStrictEqual>: <Addr8: 28, Reg8: 3, Reg8: 5>  # Address: 00001b5f
==> 00001b47: <JStrictEqual>: <Addr8: 12, Reg8: 3, Reg8: 4>  # Address: 00001b53
==> 00001b4b: <NewObjectWithBuffer>: <Reg8: 3, UInt16: 1687, UInt16: 51849>  # Object: {'value': undefined, 'done': true}
==> 00001b51: <Ret>: <Reg8: 3>
==> 00001b53: <NewObjectWithBuffer>: <Reg8: 3, UInt16: 1687, UInt16: 46584>  # Object: {'value': null, 'done': true}
==> 00001b59: <PutOwnBySlotIdx>: <Reg8: 3, Reg8: 0, UInt8: 0>
==> 00001b5d: <Ret>: <Reg8: 3>
==> 00001b5f: <Throw>: <Reg8: 0>
==> 00001b61: <LoadConstUInt8>: <Reg8: 0, UInt8: 3>
==> 00001b64: <Mov>: <Reg8: 2, Reg8: 0>
==> 00001b67: <StoreNPToEnvironment>: <Reg8: 1, UInt8: 24, Reg8: 0>
==> 00001b6b: <LoadConstString>: <Reg8: 110, string_id: 16103>  # String: 'Generator functions may not be called on executing generators' (String)
==> 00001b6f: <CallBuiltin>: <Reg8: 0, UInt8: 44, UInt8: 2>  # Built-in function: [#44 throwTypeError]


===============

~~~

### Function #38107

Header: => [Function #38107 "" of 43 bytes]: 1 params, frame size=15, strict=1, exc handler=0, debug info=0  @ offset 0x009004c6

~~~text
=> [Function #38107 "" of 43 bytes]: 1 params, frame size=15, strict=1, exc handler=0, debug info=0  @ offset 0x009004c6

Bytecode listing:

==> 00000000: <GetParentEnvironment>: <Reg8: 2, UInt8: 0>
==> 00000003: <GetParentEnvironment>: <Reg8: 1, UInt8: 1>
==> 00000006: <LoadFromEnvironment>: <Reg8: 4, Reg8: 1, UInt8: 152>
==> 0000000a: <LoadFromEnvironment>: <Reg8: 3, Reg8: 2, UInt8: 1>
==> 0000000e: <LoadFromEnvironment>: <Reg8: 2, Reg8: 2, UInt8: 2>
==> 00000012: <LoadConstUndefined>: <Reg8: 0>
==> 00000014: <Call3>: <Reg8: 3, Reg8: 4, Reg8: 0, Reg8: 3, Reg8: 2>
==> 0000001a: <GetByIdShort>: <Reg8: 2, Reg8: 3, UInt8: 0, string_id: 32>  # String: 'catch' (Identifier)
==> 0000001f: <CreateClosure>: <Reg8: 1, Reg8: 1, function_id: 39134>  # Function: [#39134  of 23 bytes]: 2 params @ offset 0x00900336
==> 00000024: <Call2>: <Reg8: 1, Reg8: 2, Reg8: 3, Reg8: 1>
==> 00000029: <Ret>: <Reg8: 0>


===============

~~~

## Functions that create the checkpointRecording inner generator (#34603)

Found 0 raw HBC CreateClosure reference(s) to function_id 34603.
The enclosing function header and preceding bytecode lines are shown for each reference; use these to trace the lexical environment object supplied to the closure.

No CreateClosure reference to function_id 34603 was found.

## Split-wrapper lookup by bytecode offset

### Exact offset 0x007eb982

No function header matched this exact offset.

### Nearby raw function headers around 0x007eb982

~~~text
offset=0x007eb982 function_id=#30369: => [Generator function #30369 "?anon_0_splitRecording" of 38 bytes]: 3 params, frame size=3, strict=1, exc handler=0, debug info=0  @ offset 0x007eb982
offset=0x007eb95c function_id=#30368: => [Generator function #30368 "?anon_0_checkpoint" of 38 bytes]: 3 params, frame size=3, strict=1, exc handler=0, debug info=0  @ offset 0x007eb95c
offset=0x007eb9a8 function_id=#30370: => [Function #30370 "onPress" of 53 bytes]: 1 params, frame size=16, strict=1, exc handler=0, debug info=0  @ offset 0x007eb9a8
offset=0x007eb9dd function_id=#30371: => [Function #30371 "onPress" of 24 bytes]: 1 params, frame size=12, strict=1, exc handler=0, debug info=0  @ offset 0x007eb9dd
offset=0x007eb9f5 function_id=#30372: => [Generator function #30372 "?anon_2_toggleRecordingEnd" of 58 bytes]: 7 params, frame size=3, strict=1, exc handler=0, debug info=0  @ offset 0x007eb9f5
offset=0x007eb8fc function_id=#30367: => [Function #30367 "" of 96 bytes]: 2 params, frame size=22, strict=1, exc handler=0, debug info=0  @ offset 0x007eb8fc
offset=0x007eba2f function_id=#30373: => [Generator function #30373 "?anon_2_clearEmptyAndroidWatchFiles" of 31 bytes]: 2 params, frame size=3, strict=1, exc handler=0, debug info=0  @ offset 0x007eba2f
offset=0x007eba4e function_id=#30374: => [Function #30374 "headerRight" of 155 bytes]: 1 params, frame size=22, strict=1, exc handler=0, debug info=0  @ offset 0x007eba4e
offset=0x007eb897 function_id=#30366: => [Generator function #30366 "?anon_2_runRecordingStart" of 101 bytes]: 12 params, frame size=3, strict=1, exc handler=0, debug info=0  @ offset 0x007eb897
offset=0x007eb86c function_id=#30365: => [Generator function #30365 "?anon_0_toggleRecordingStart" of 43 bytes]: 1 params, frame size=12, strict=1, exc handler=0, debug info=0  @ offset 0x007eb86c
offset=0x007ebae9 function_id=#30375: => [Function #30375 "" of 16 bytes]: 1 params, frame size=10, strict=1, exc handler=0, debug info=0  @ offset 0x007ebae9
offset=0x007ebaf9 function_id=#30376: => [Function #30376 "" of 66 bytes]: 1 params, frame size=17, strict=1, exc handler=0, debug info=0  @ offset 0x007ebaf9
offset=0x007eb7fa function_id=#30364: => [Generator function #30364 "?anon_0_toggleRecording" of 114 bytes]: 15 params, frame size=3, strict=1, exc handler=0, debug info=0  @ offset 0x007eb7fa
offset=0x007eb7dc function_id=#30363: => [Generator function #30363 "?anon_0_keepAwakeOn" of 30 bytes]: 3 params, frame size=3, strict=1, exc handler=0, debug info=0  @ offset 0x007eb7dc
offset=0x007ebb3b function_id=#30377: => [Function #30377 "" of 21 bytes]: 2 params, frame size=3, strict=1, exc handler=0, debug info=0  @ offset 0x007ebb3b
offset=0x007ebb50 function_id=#30378: => [Function #30378 "" of 21 bytes]: 2 params, frame size=3, strict=1, exc handler=0, debug info=0  @ offset 0x007ebb50
offset=0x007ebb65 function_id=#30379: => [Function #30379 "" of 50 bytes]: 2 params, frame size=12, strict=1, exc handler=0, debug info=0  @ offset 0x007ebb65
offset=0x007ebb97 function_id=#30380: => [Generator function #30380 "?anon_2_checkWatchFiles" of 38 bytes]: 3 params, frame size=3, strict=1, exc handler=0, debug info=0  @ offset 0x007ebb97
offset=0x007ebbbd function_id=#30381: => [Function #30381 "" of 25 bytes]: 2 params, frame size=12, strict=1, exc handler=0, debug info=0  @ offset 0x007ebbbd
offset=0x007ebbd6 function_id=#30382: => [Function #30382 "" of 235 bytes]: 4 params, frame size=25, strict=1, exc handler=0, debug info=0  @ offset 0x007ebbd6
~~~

## Saved-disassembly checks for adjacent wrappers

Scanned the raw hasm stream; recorded 6 matching lines (maximum 80).
Function #30368 (checkpoint wrapper) and #30369 (split wrapper) are both 38-byte parser-indexed functions; #30370 is the adjacent ordinary onPress function.

~~~text
875841: ==> 0000000f: <CreateClosure>: <Reg8: 2, Reg8: 2, function_id: 30368>  # Function: [#30368 ?anon_0_checkpoint of 38 bytes]: 3 params @ offset 0x007eb95c
875859: ==> 0000000f: <CreateClosure>: <Reg8: 2, Reg8: 2, function_id: 30369>  # Function: [#30369 ?anon_0_splitRecording of 38 bytes]: 3 params @ offset 0x007eb982
875947: ==> 00000161: <CreateClosure>: <Reg8: 4, Reg8: 4, function_id: 30370>  # Function: [#30370 onPress of 53 bytes]: 1 params @ offset 0x007eb9a8
1258494: => [Generator function #30368 "?anon_0_checkpoint" of 38 bytes]: 3 params, frame size=3, strict=1, exc handler=0, debug info=0  @ offset 0x007eb95c
1258513: => [Generator function #30369 "?anon_0_splitRecording" of 38 bytes]: 3 params, frame size=3, strict=1, exc handler=0, debug info=0  @ offset 0x007eb982
1258532: => [Function #30370 "onPress" of 53 bytes]: 1 params, frame size=16, strict=1, exc handler=0, debug info=0  @ offset 0x007eb9a8
~~~

## HBC parser references to split wrapper #30369 / offset 0x007eb982

Scanned 110676 parser-output lines; recorded 1 bounded matches (maximum 80).
This section is an index cross-check; the raw wrapper body is extracted in Function #30369 above.

### Parser output around line 100930

~~~text
=> [Function #30367  of 96 bytes]: 2 params @ offset 0x007eb8fc
=> [Function #30368 ?anon_0_checkpoint of 38 bytes]: 3 params @ offset 0x007eb95c
=> [Function #30369 ?anon_0_splitRecording of 38 bytes]: 3 params @ offset 0x007eb982
=> [Function #30370 onPress of 53 bytes]: 1 params @ offset 0x007eb9a8
=> [Function #30371 onPress of 24 bytes]: 1 params @ offset 0x007eb9dd
~~~

## Pseudo-source wrapper/generator declarations

### splitRecording nested generator declaration 1 (source line 1443889)

~~~text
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
~~~

### splitRecording nested generator declaration 2 (source line 1443898)

~~~text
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
~~~

## Interpretation boundary

- Function #21616 obtains its parent environment at depth 0 and creates closure #30369 from it. Function #30369 creates an 11-slot function environment, stores wrapper arguments in slots 0/1 and generator bookkeeping in slots 8/9/10, then creates generator #35910. No explicit store to wrapper slots 5/6/7 appears in #30369's 38-byte body.
- Generator #35910 reads its depth-0 environment slots 5/6/7 at 0x00be-0x00c6. On the success path, slots 5/6 are reloaded at 0x00e8/0x00ec and slot 5 supplies the recording frame used for path/title/stream/study metadata/tags and addRecording. Its depth-1 parent is separately loaded at 0x22.
- As a control, checkpoint wrapper #30368 uses a 7-slot environment and stores args0/1 plus bookkeeping slots 3/6/5. Its inner generator #35909 explicitly writes its depth-0 slot 2 from the depth-1 parent at 0x00ae. This is a different generated layout; it does not by itself explain split slots 5/6/7.
- The absence of explicit slot5/6/7 stores in #30369's body is an observed instruction fact, not proof that those runtime values are undefined or that recording fails. Their producer/capture binding remains unresolved until the compiler's environment layout/scope metadata or runtime values are mapped.
- Within one successful split callback, #35910 uses the same slot5/nested2 recording object for the appended path and final addRecording argument. Whether that captured object/path is refreshed between distinct scheduled callbacks remains open; use a multi-checkpoint fixture before asserting catalogue duplication or loss.

