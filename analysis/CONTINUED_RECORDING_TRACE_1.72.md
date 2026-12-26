# Sensor Logger Android 1.72 — continued recording source trace

Generated from analysis/original-apk-1.72/original-app-pseudo-1.72.js.gz.
This is reconstructed Hermes pseudo-source, not original JavaScript. The output is a navigation aid; raw HBC offsets and explicit bytecode operations remain primary.

Source line count: 1552155

## Function marker inventory

- runRecordingStart: 1440554
- splitRecording: 1443883
- toggleRecording: 1440212, 1440365, 1444324
- checkpoint: 933604, 1174027, 1174062, 1443728

## Enclosing component function-marker neighborhood

The following marker list shows nested function declarations in the source region containing the start and split callbacks. It is not, by itself, proof of lexical identity.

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

## Candidate lexical environment slot 5/6/7 references

Scanned source lines 1437554-1445682; found 165 lines. These decompiler variable names are leads only, not a bytecode-level slot map.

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

## Candidate stores to lexical environment slots 5/6/7

Scanned source lines 1437554-1445682; found 110 matching assignments.

- 1437621: var _closure1_slot5 = r4;
- 1437624: var _closure1_slot6 = r2;
- 1437627: var _closure1_slot7 = r2;
- 1439256: var _closure1_slot5 = r5;
- 1439258: var _closure1_slot6 = r1;
- 1439259: var _closure1_slot7 = r1;
- 1439268: var _closure1_slot5 = r2;
- 1439364: _closure1_slot5 = r6;
- 1439439: _closure1_slot5 = r3;
- 1439523: _closure1_slot7 = r1;
- 1439599: _closure1_slot6 = r0;
- 1439689: var _closure1_slot5 = r1;
- 1439700: _closure1_slot5 = r10;
- 1439714: var _closure1_slot5 = r9;
- 1439715: var _closure1_slot6 = r3;
- 1439885: var _closure1_slot7 = r9;
- 1439962: _closure1_slot5 = r5;
- 1440006: _closure1_slot6 = r4;
- 1440230: var _closure1_slot5 = r2;
- 1440232: var _closure1_slot6 = r2;
- 1440234: var _closure1_slot7 = r2;
- 1440376: var _closure1_slot5 = r0;
- 1440377: var _closure1_slot6 = r0;
- 1440398: _closure1_slot6 = r4;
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
- 1440732: var _closure0_slot5 = r0;
- 1440757: _closure0_slot5 = r4;
- 1440805: _closure0_slot5 = r7;
- 1440812: _closure0_slot5 = r7;
- 1440828: _closure0_slot5 = r7;
- 1440855: _closure0_slot5 = r5;
- 1440862: _closure0_slot5 = r7;
- 1440877: _closure0_slot5 = r7;
- 1440895: _closure0_slot5 = r0;
- 1443427: var _closure1_slot5 = r58;
- 1443429: var _closure1_slot6 = r58;
- 1443431: var _closure1_slot7 = r58;
- 1443741: var _closure1_slot6 = r0;
- 1443742: var _closure1_slot5 = r0;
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
- 1443853: _closure1_slot6 = r7;
- 1443871: _closure1_slot6 = r0;
- 1444116: var _closure1_slot6 = r15;
- 1444117: var _closure1_slot5 = r17;
- 1444148: var _closure1_slot7 = r17;
- 1444342: var _closure1_slot5 = r2;
- 1444344: var _closure1_slot6 = r0;
- 1444360: _closure1_slot6 = r4;
- 1444383: var _closure1_slot5 = r13;
- 1444386: var _closure1_slot6 = r10;
- 1444410: var _closure2_slot5 = r0;
- 1444411: var _closure2_slot6 = r0;
- 1444427: _closure2_slot6 = r4;
- 1444622: _closure2_slot6 = r6;
- 1444628: _closure2_slot6 = r6;
- 1444635: _closure2_slot6 = r6;
- 1444665: _closure2_slot5 = r4;
- 1444667: _closure2_slot6 = r5;
- 1444674: _closure2_slot6 = r6;
- 1444681: _closure2_slot6 = r6;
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

## Interpretation boundary

- The split generator wrapper/environment mechanics are separately documented in RECORDING_START_COORDINATOR_AND_SCHEDULED_SPLIT_ARGUMENTS_1.72.md and SEGMENT_CATALOGUE_PATH_IDENTITY_1.72.md.
- A pseudo-source closure variable name must not be equated automatically with raw HBC LoadFromEnvironment depth/slot coordinates.
- A match in this report is a candidate producer only. It must be cross-checked against the corresponding raw HBC function's environment creation and store/load instructions before changing the alias conclusion.
- If the parent frame references remain opaque after that check, preserve the unresolved boundary and use a multi-checkpoint original-APK fixture.

