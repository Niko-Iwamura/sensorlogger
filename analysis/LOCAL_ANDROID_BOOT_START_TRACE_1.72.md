# Sensor Logger Android 1.72 — Start Recording on Boot trace

**Target:** original Android Sensor Logger 1.72 only.
**Evidence:** reconstructed 1.72 Hermes pseudo-source, decoded original 1.72 base-APK manifest, and complete base-APK Smali scan.
**Caution:** pseudo-source is decompiler output, not original JavaScript. Line labels are source locators, not HBC byte offsets. Smali is DEX disassembly.

- Pseudo-source lines: 1,552,155
- Decoded manifest is retained at analysis/original-apk-1.72/apktool-text/AndroidManifest.xml.

## 1. Relevant 1.72 source windows

### setupRecordOnBoot helper and marker writer

- Pseudo-source positions: 1,173,550–1,173,675
- Purpose: Named helper; includes the marker writer and preference-clearing branch.
- Nearby function markers: LoneSegmentedControlSetting (line 1173283); onChange (line 1173311); BaseBadge (line 1173345); onPress (line 1173359); sortOverlayPermissions (line 1173410); ?anon_2_sortOverlayPermissions (line 1173416); ?anon_2_sortOverlayPermissions (line 1173420); onPress (line 1173474)

~~~text
 1173550:                             r2 = r6;
 1173551:                             _closure1_slot2 = r6;
 1173552:                             throw r0;
 1173553: case 272: // try_end5 // catch_target0 // catch_target1 // catch_target2 // catch_target3 // catch_target4 // catch_target5
 1173554:                             CatchBlockStart(arg_register=5);
 1173555:                             r2 = r6;
 1173556:                             _closure1_slot2 = r6;
 1173557:                             throw r5;
 1173558: case 283:
 1173559:                             r5 = 1;
 1173560:                             if(!(r3 !== r5)) { _fun35279_ip = 314; continue _fun35279 }
 1173561: case 290:
 1173562:                             if(!(r3 !== r4)) { _fun35279_ip = 302; continue _fun35279 }
 1173563: case 294:
 1173564:                             r3 = {'value': undefined, 'done': true};
 1173565:                             return r3;
 1173566: case 302:
 1173567:                             r3 = {'value': null, 'done': true};
 1173568:                             r3[0] = r0;
 1173569:                             return r3;
 1173570: case 314:
 1173571:                             throw r0;
 1173572: case 316:
 1173573:                             r0 = 3;
 1173574:                             r2 = r0;
 1173575:                             _closure1_slot2 = r0;
 1173576:                             r10 = 'Generator functions may not be called on executing generators';
 1173577:                             r0 = throwTypeError(r11);
 1173578:                         }
 1173579:                     };
 1173580:                     return r1;
 1173581:                 };
 1173582:                 r1 = this;
 1173583:                 r2 = r3.bind(r0)(r2, r1, r4);
 1173584:                 return r2;
 1173585:             };
 1173586:             var _closure0_slot52 = r2;
 1173587:             r2 = async function(a0) { // Original name: setupRecordOnBoot, environment: r3
 1173588:                 r0 = undefined;
 1173589:                 r2 = undefined;
 1173590:                 r2 = arguments;
 1173591:                 r4 = r2;
 1173592:                 r3 = makeAsyncIterator;
 1173593:                 r2 = function* (a0) { // Original name: ?anon_0_setupRecordOnBoot, environment: r2
 1173594:                     r2 = a0;
 1173595:                     var _closure1_slot0 = r2;
 1173596:                     r0 = 0;
 1173597:                     var _closure1_slot3 = r0;
 1173598:                     var _closure1_slot4 = r0;
 1173599:                     r1 = function* (a0) { // Original name: ?anon_0_setupRecordOnBoot, environment: r1
 1173600:                         _fun35280: for(var _fun35280_ip = 0; ; ) switch(_fun35280_ip) {
 1173601: case 0:
 1173602:                             r0 = _closure1_slot4;
 1173603:                             r2 = r0;
 1173604:                             r4 = 2;
 1173605:                             if(!(r0 !== r4)) { _fun35280_ip = 344; continue _fun35280 }
 1173606: case 20:
 1173607:                             r0 = arguments[1];
 1173608:                             r3 = a0;
 1173609:                             r5 = r2;
 1173610:                             r6 = 3;
 1173611:                             if(!(r5 !== r6)) { _fun35280_ip = 311; continue _fun35280 }
 1173612: case 39: // try_start_0
 1173613:                             r2 = r4;
 1173614:                             _closure1_slot4 = r4;
 1173615:                             r7 = _closure1_slot3;
 1173616:                             r5 = 0;
 1173617:                             if(!(r5 !== r7)) { _fun35280_ip = 199; continue _fun35280 }
 1173618: case 59:
 1173619:                             r5 = 1;
 1173620:                             if(!(r3 !== r5)) { _fun35280_ip = 190; continue _fun35280 }
 1173621: case 69:
 1173622:                             if(!(r3 !== r4)) { _fun35280_ip = 171; continue _fun35280 }
 1173623: case 73:
 1173624:                             r7 = _closure1_slot1;
 1173625:                             _env_r7_slot1 = r0;
 1173626:                             r8 = _env_r7_slot1;
 1173627:                             r5 = _closure1_slot2;
 1173628:                             if(r8) { _fun35280_ip = 116; continue _fun35280 }
 1173629: case 92:
 1173630:                             r8 = _env_r5_slot26;
 1173631:                             r9 = r8.setRecordOnBoot;
 1173632:                             r8 = _env_r7_slot0;
 1173633:                             r7 = undefined;
 1173634:                             r7 = r9.bind(r7)(r8, r7);
 1173635:                             _fun35280_ip = 156; continue _fun35280;
 1173636: case 116:
 1173637:                             r7 = _env_r5_slot8;
 1173638:                             r7 = r7.default;
 1173639:                             r10 = r7.fs;
 1173640:                             r9 = r10.writeFile;
 1173641:                             r8 = _env_r5_slot43;
 1173642:                             r7 = 'utf8';
 1173643:                             r5 = 'sensorlogger://boot';
 1173644:                             r5 = r9.bind(r10)(r8, r5, r7);
 1173645: case 156:
 1173646:                             r2 = r6;
 1173647:                             _closure1_slot4 = r6;
 1173648: case 163: // try_end0
 1173649:                             r5 = {'value': undefined, 'done': true};
 1173650:                             return r5;
 1173651: case 171: // try_start_1
 1173652:                             r2 = r6;
 1173653:                             _closure1_slot4 = r6;
 1173654: case 178: // try_end1
 1173655:                             r5 = {'value': null, 'done': true};
 1173656:                             r5[0] = r0;
 1173657:                             return r5;
 1173658: case 190: // try_start_2
 1173659:                             r2 = r6;
 1173660:                             _closure1_slot4 = r6;
 1173661:                             throw r0;
 1173662: case 199:
 1173663:                             r5 = 1;
 1173664:                             if(!(r3 !== r5)) { _fun35280_ip = 291; continue _fun35280 }
 1173665: case 206:
 1173666:                             if(!(r3 !== r4)) { _fun35280_ip = 272; continue _fun35280 }
 1173667: case 210:
 1173668:                             var _closure1_slot2 = r7;
 1173669:                             var _closure1_slot1 = r9;
 1173670:                             r8 = _closure1_slot0;
 1173671:                             var _closure2_slot0 = r8;
 1173672:                             r8 = undefined;
 1173673:                             var _closure2_slot1 = r8;
 1173674:                             r7 = _closure0_slot52;
 1173675:                             r7 = r7.bind(r8)();
~~~

### URL handler enclosing scope and injected recording-action dispatcher

- Pseudo-source positions: 684,500–684,760
- Purpose: Trace the assignment that creates the callback captured by handleUrl as _closure0_slot53. Closure slot numbers are local to the same parent environment.
- Nearby function markers: onPress (line 684070); PillButton (line 684265); waitUntilActive (line 684379); finish (line 684441); activateLicense (line 684499)

~~~text
  684500:                 r0 = undefined;
  684501:                 r2 = undefined;
  684502:                 r2 = arguments;
  684503:                 r4 = r2;
  684504:                 r3 = makeAsyncIterator;
  684505:                 r2 = function* (a0, a1, a2, a3) { // Original name: ?anon_2_activateLicense, environment: r2
  684506:                     r2 = a0;
  684507:                     var _closure1_slot0 = r2;
  684508:                     r2 = a1;
  684509:                     var _closure1_slot1 = r2;
  684510:                     r2 = a2;
  684511:                     var _closure1_slot2 = r2;
  684512:                     r2 = a3;
  684513:                     var _closure1_slot3 = r2;
  684514:                     r0 = 0;
  684515:                     var _closure1_slot6 = r0;
  684516:                     var _closure1_slot7 = r0;
  684517:                     r1 = function* (a0, a1, a2, a3) { // Original name: ?anon_2_activateLicense, environment: r1
  684518:                         _fun32903: for(var _fun32903_ip = 0; ; ) switch(_fun32903_ip) {
  684519: case 0:
  684520:                             r0 = _closure1_slot7;
  684521:                             r2 = r0;
  684522:                             r4 = 2;
  684523:                             if(!(r0 !== r4)) { _fun32903_ip = 321; continue _fun32903 }
  684524: case 20:
  684525:                             r0 = a1;
  684526:                             r3 = a0;
  684527:                             r5 = r2;
  684528:                             r6 = 3;
  684529:                             if(!(r5 !== r6)) { _fun32903_ip = 288; continue _fun32903 }
  684530: case 39: // try_start_0
  684531:                             r2 = r4;
  684532:                             _closure1_slot7 = r4;
  684533:                             r5 = _closure1_slot6;
  684534:                             r8 = 0;
  684535:                             if(!(r8 !== r5)) { _fun32903_ip = 157; continue _fun32903 }
  684536: case 56:
  684537:                             r5 = 1;
  684538:                             if(!(r3 !== r5)) { _fun32903_ip = 148; continue _fun32903 }
  684539: case 63:
  684540:                             if(!(r3 !== r4)) { _fun32903_ip = 129; continue _fun32903 }
  684541: case 67:
  684542:                             r5 = _closure1_slot4;
  684543:                             r7 = _closure1_slot5;
  684544:                             r7 = _env_r7_slot13;
  684545:                             r12 = r7.activate;
  684546:                             r17 = _env_r5_slot1;
  684547:                             r16 = _env_r5_slot2;
  684548:                             r15 = _env_r5_slot3;
  684549:                             r13 = function(a0) {
  684550:                                 _fun36696: for(var _fun36696_ip = 0; ; ) switch(_fun36696_ip) {
  684551: case 0:
  684552:                                     r2 = a0;
  684553:                                     r4 = r2.type;
  684554:                                     r3 = 'ALREADY_USED';
  684555:                                     if(!(r4 === r3)) { _fun36696_ip = 111; continue _fun36696 }
  684556: case 19:
  684557:                                     r3 = _env_r1_slot3;
  684558:                                     if(r3) { _fun36696_ip = 111; continue _fun36696 }
  684559: case 26:
  684560:                                     r3 = _env_r3_slot8;
  684561:                                     r8 = r3.Alert;
  684562:                                     r7 = r8.alert;
  684563:                                     r11 = r2.message;
  684564:                                     r5 = new Array(2);
  684565:                                     r3 = {'text': 'Cancel', 'style': 'cancel'};
  684566:                                     r5[0] = r3;
  684567:                                     r3 = {'text': 'Move License', 'onPress': null};
  684568:                                     r4 = function() { // Original name: onPress, environment: r1
  684569:                                         r5 = _env_r3_slot51;
  684570:                                         r9 = _env_r2_slot0;
  684571:                                         r8 = _env_r2_slot1;
  684572:                                         r7 = _env_r2_slot2;
  684573:                                         r6 = true;
  684574:                                         r1 = undefined;
  684575:                                         r10 = undefined;
  684576:                                         r2 = r11[r5](r10, r9, r8, r7, r6);
  684577:                                         return r1;
  684578:                                     };
  684579:                                     r3[1] = r4;
  684580:                                     r5[1] = r3;
  684581:                                     r12 = 'License Already Used';
  684582:                                     r9 = {'cancelable': false};
  684583:                                     r13 = r8;
  684584:                                     r10 = r5;
  684585:                                     r3 = r14[r7](r13, r12, r11, r10, r9);
  684586:                                     _fun36696_ip = 219; continue _fun36696;
  684587: case 111:
  684588:                                     r2 = r2.success;
  684589:                                     if(!r2) { _fun36696_ip = 219; continue _fun36696 }
  684590: case 120:
  684591:                                     r3 = _env_r2_slot8;
  684592:                                     r6 = r3.Alert;
  684593:                                     r5 = r6.alert;
  684594:                                     r3 = _env_r2_slot11;
  684595:                                     r8 = r3.i18n;
  684596:                                     r7 = r8.t;
  684597:                                     r4 = 'license.activated';
  684598:                                     r4 = r7.bind(r8)(r4);
  684599:                                     r8 = r3.i18n;
  684600:                                     r7 = r8.t;
  684601:                                     r3 = 'license.activatedMessage';
  684602:                                     r3 = r7.bind(r8)(r3);
  684603:                                     r3 = r5.bind(r6)(r4, r3);
  684604:                                     r2 = _env_r2_slot15;
  684605:                                     r3 = r2.default;
  684606:                                     r2 = r3.invalidateCustomerInfoCache;
  684607:                                     r3 = r2.bind(r3)();
  684608:                                     r2 = r3.then;
  684609:                                     r1 = function() { // Environment: r1
  684610:                                         r1 = _env_r1_slot14;
  684611:                                         r2 = r1.reloadRevenueCat;
  684612:                                         r1 = _env_r1_slot0;
  684613:                                         r0 = undefined;
  684614:                                         r1 = r2.bind(r0)(r1);
  684615:                                         return r0;
  684616:                                     };
  684617:                                     r1 = r2.bind(r3)(r1);
  684618: case 219:
  684619:                                     r0 = undefined;
  684620:                                     return r0;
  684621:                                 }
  684622:                             };
  684623:                             r18 = undefined;
  684624:                             r14 = undefined;
  684625:                             r7 = r19[r12](r18, r17, r16, r15, r14, r13);
  684626:                             r2 = r6;
  684627:                             _closure1_slot7 = r6;
  684628: case 117: // try_end0
  684629:                             r5 = {'value': null, 'done': true};
  684630:                             r5[0] = r7;
  684631:                             return r5;
  684632: case 129: // try_start_1
  684633:                             r2 = r6;
  684634:                             _closure1_slot7 = r6;
  684635: case 136: // try_end1
  684636:                             r5 = {'value': null, 'done': true};
  684637:                             r5[0] = r0;
  684638:                             return r5;
  684639: case 148: // try_start_2
  684640:                             r2 = r6;
  684641:                             _closure1_slot7 = r6;
  684642:                             throw r0;
  684643: case 157:
  684644:                             r5 = 1;
  684645:                             if(!(r3 !== r5)) { _fun32903_ip = 268; continue _fun32903 }
  684646: case 164:
  684647:                             if(!(r3 !== r4)) { _fun32903_ip = 249; continue _fun32903 }
  684648: case 168:
  684649:                             var _closure1_slot5 = r7;
  684650:                             var _closure1_slot4 = r10;
  684651:                             r9 = _closure1_slot0;
  684652:                             var _closure1_slot0 = r9;
  684653:                             r9 = _closure1_slot1;
  684654:                             var _closure1_slot1 = r9;
  684655:                             r9 = _closure1_slot2;
  684656:                             var _closure1_slot2 = r9;
  684657:                             r9 = _closure1_slot3;
  684658:                             var _closure1_slot3 = r9;
  684659:                             r7 = _closure0_slot50;
  684660:                             r7 = r7.bind(r8)();
  684661:                             _closure1_slot6 = r5;
  684662:                             r2 = r5;
  684663:                             _closure1_slot7 = r5;
  684664: case 237: // try_end2
  684665:                             r5 = {'value': null, 'done': false};
  684666:                             r5[0] = r7;
  684667:                             return r5;
  684668: case 249: // try_start_3
  684669:                             r2 = r6;
  684670:                             _closure1_slot7 = r6;
  684671: case 256: // try_end3
  684672:                             r5 = {'value': null, 'done': true};
  684673:                             r5[0] = r0;
  684674:                             return r5;
  684675: case 268: // try_start_4
  684676:                             r2 = r6;
  684677:                             _closure1_slot7 = r6;
  684678:                             throw r0;
  684679: case 277: // try_end4 // catch_target0 // catch_target1 // catch_target2 // catch_target3 // catch_target4
  684680:                             CatchBlockStart(arg_register=5);
  684681:                             r2 = r6;
  684682:                             _closure1_slot7 = r6;
  684683:                             throw r5;
  684684: case 288:
  684685:                             r5 = 1;
  684686:                             if(!(r3 !== r5)) { _fun32903_ip = 319; continue _fun32903 }
  684687: case 295:
  684688:                             if(!(r3 !== r4)) { _fun32903_ip = 307; continue _fun32903 }
  684689: case 299:
  684690:                             r3 = {'value': undefined, 'done': true};
  684691:                             return r3;
  684692: case 307:
  684693:                             r3 = {'value': null, 'done': true};
  684694:                             r3[0] = r0;
  684695:                             return r3;
  684696: case 319:
  684697:                             throw r0;
  684698: case 321:
  684699:                             r0 = 3;
  684700:                             r2 = r0;
  684701:                             _closure1_slot7 = r0;
  684702:                             r17 = 'Generator functions may not be called on executing generators';
  684703:                             r0 = throwTypeError(r18);
  684704:                         }
  684705:                     };
  684706:                     return r1;
  684707:                 };
  684708:                 r1 = this;
  684709:                 r2 = r3.bind(r0)(r2, r1, r4);
  684710:                 return r2;
  684711:             };
  684712:             var _closure0_slot51 = r3;
  684713:             r3 = function(a0) { // Original name: setAutoStart, environment: r4
  684714:                 _fun15546: for(var _fun15546_ip = 0; ; ) switch(_fun15546_ip) {
  684715: case 0:
  684716:                     r3 = _closure0_slot52;
  684717:                     r1 = a0;
  684718:                     r3['action'] = r1;
  684719:                     r1 = r3.internalClear;
  684720:                     r0 = null;
  684721:                     if(!(r1 != r0)) { _fun15546_ip = 46; continue _fun15546 }
  684722: case 28:
  684723:                     r2 = r3.internalClear;
  684724:                     r0 = undefined;
  684725:                     r1 = function(a0) {
  684726:                         r0 = 1;
  684727:                         r1 = a0;
  684728:                         r1 = r1 + r0;
  684729:                         return r1;
  684730:                     };
  684731:                     r1 = r2.bind(r3)(r1);
  684732: case 46:
  684733:                     r0 = undefined;
  684734:                     return r0;
  684735:                 }
  684736:             };
  684737:             var _closure0_slot53 = r3;
  684738:             r3 = async function(a0, a1, a2) { // Original name: navigateToStudyId, environment: r4
  684739:                 r0 = undefined;
  684740:                 r2 = undefined;
  684741:                 r2 = arguments;
  684742:                 r4 = r2;
  684743:                 r3 = makeAsyncIterator;
  684744:                 r2 = function* (a0, a1, a2) { // Original name: ?anon_2_navigateToStudyId, environment: r2
  684745:                     r2 = a0;
  684746:                     var _closure1_slot0 = r2;
  684747:                     r2 = a1;
  684748:                     var _closure1_slot1 = r2;
  684749:                     r2 = a2;
  684750:                     var _closure1_slot2 = r2;
  684751:                     r0 = 0;
  684752:                     var _closure1_slot5 = r0;
  684753:                     var _closure1_slot6 = r0;
  684754:                     r1 = function* (a0, a1, a2) { // Original name: ?anon_2_navigateToStudyId, environment: r1
  684755:                         _fun32904: for(var _fun32904_ip = 0; ; ) switch(_fun32904_ip) {
  684756: case 0:
  684757:                             r0 = _closure1_slot6;
  684758:                             r2 = r0;
  684759:                             r4 = 2;
  684760:                             if(!(r0 !== r4)) { _fun32904_ip = 461; continue _fun32904 }
~~~

### URL handler enclosing scope and injected recording-action dispatcher

- Pseudo-source positions: 688,700–689,360
- Purpose: The outer function scope in which handleUrl is created; inspect the captured closure slot used for start/stop/toggle actions.
- Nearby function markers: InfoLink (line 688385); onPress (line 688400); NavigationLink (line 688459); onPress (line 688480); ZeroState (line 688557); renderTable (line 688673)

~~~text
  688700:                     r4 = r3.View;
  688701:                     r3 = {'style': null, 'children': null};
  688702:                     r8 = {'marginTop': 10, 'backgroundColor': null, 'paddingHorizontal': 10, 'paddingVertical': 8, 'borderRadius': 5};
  688703:                     r10 = _closure0_slot10;
  688704:                     r10 = r10.default;
  688705:                     r10 = r10.lightgrey5;
  688706:                     r8[1] = r10;
  688707:                     r3[0] = r8;
  688708:                     r8 = r9.map;
  688709:                     r7 = function(a0) { // Environment: r7
  688710:                         _fun26242: for(var _fun26242_ip = 0; ; ) switch(_fun26242_ip) {
  688711: case 0:
  688712:                             r5 = a0;
  688713:                             var _closure2_slot0 = r5;
  688714:                             r7 = _closure0_slot23;
  688715:                             r4 = r7.jsx;
  688716:                             r6 = _closure0_slot8;
  688717:                             r3 = r6.TouchableOpacity;
  688718:                             r2 = {'onPress': null, 'children': null};
  688719:                             r8 = function() { // Original name: onPress, environment: r8
  688720:                                 _fun32896: for(var _fun32896_ip = 0; ; ) switch(_fun32896_ip) {
  688721: case 0:
  688722:                                     r6 = _closure0_slot4;
  688723:                                     r4 = r6.setStringAsync;
  688724:                                     r3 = _closure1_slot0;
  688725:                                     r5 = _closure2_slot0;
  688726:                                     r9 = r3[r5];
  688727:                                     r3 = 'true';
  688728:                                     r1 = true;
  688729:                                     if(!(r9 !== r1)) { _fun32896_ip = 238; continue _fun32896 }
  688730: case 44:
  688731:                                     r3 = 'false';
  688732:                                     r1 = false;
  688733:                                     if(!(r9 !== r1)) { _fun32896_ip = 238; continue _fun32896 }
  688734: case 57:
  688735:                                     if(!((typeof r9 !== 'function' && r9 !== null))) { _fun32896_ip = 213; continue _fun32896 }
  688736: case 65:
  688737:                                     r7 = 'null';
  688738:                                     r1 = null;
  688739:                                     r3 = r7;
  688740:                                     if(!(r9 !== r1)) { _fun32896_ip = 238; continue _fun32896 }
  688741: case 81:
  688742:                                     r1 = undefined;
  688743:                                     r3 = r7;
  688744:                                     if(!(r9 !== r1)) { _fun32896_ip = 238; continue _fun32896 }
  688745: case 93:
  688746:                                     r7 = r9.toFixed;
  688747:                                     r3 = r9;
  688748:                                     if(!(r7 !== r1)) { _fun32896_ip = 238; continue _fun32896 }
  688749: case 109:
  688750:                                     r0 = 0;
  688751:                                     if(!(!(r9 < r0))) { _fun32896_ip = 164; continue _fun32896 }
  688752: case 115:
  688753:                                     r7 = global;
  688754:                                     r10 = r7.parseFloat;
  688755:                                     r8 = r9.toFixed;
  688756:                                     r0 = 4;
  688757:                                     r8 = r8.bind(r9)(r0);
  688758:                                     r10 = r10.bind(r1)(r8);
  688759:                                     r7 = r7.HermesInternal;
  688760:                                     r8 = r7.concat;
  688761:                                     r7 = '';
  688762:                                     r3 = r8.bind(r7)(r10);
  688763:                                     _fun32896_ip = 238; continue _fun32896;
  688764: case 164:
  688765:                                     r7 = global;
  688766:                                     r10 = r7.parseFloat;
  688767:                                     r8 = r9.toFixed;
  688768:                                     r0 = 4;
  688769:                                     r8 = r8.bind(r9)(r0);
  688770:                                     r10 = r10.bind(r1)(r8);
  688771:                                     r7 = r7.HermesInternal;
  688772:                                     r8 = r7.concat;
  688773:                                     r7 = '';
  688774:                                     r3 = r8.bind(r7)(r10);
  688775:                                     _fun32896_ip = 238; continue _fun32896;
  688776: case 213:
  688777:                                     r7 = global;
  688778:                                     r8 = r7.JSON;
  688779:                                     r7 = r8.stringify;
  688780:                                     r0 = 1;
  688781:                                     r1 = null;
  688782:                                     r3 = r7.bind(r8)(r9, r1, r0);
  688783: case 238:
  688784:                                     r3 = r4.bind(r6)(r3);
  688785:                                     r2 = _closure0_slot8;
  688786:                                     r7 = r2.Alert;
  688787:                                     r6 = r7.alert;
  688788:                                     r2 = global;
  688789:                                     r2 = r2.HermesInternal;
  688790:                                     r4 = r2.concat;
  688791:                                     r3 = ' value has been copied to your clipboard.';
  688792:                                     r2 = 'The ';
  688793:                                     r13 = r4.bind(r2)(r5, r3);
  688794:                                     r2 = {'text': 'OK', 'onPress': null};
  688795:                                     r1 = undefined;
  688796:                                     r3 = function() { // Original name: onPress
  688797:                                         r0 = undefined;
  688798:                                         return r0;
  688799:                                     };
  688800:                                     r2[1] = r3;
  688801:                                     r4 = new Array(1);
  688802:                                     r4[0] = r2;
  688803:                                     r14 = 'Copied';
  688804:                                     r11 = {'cancelable': false};
  688805:                                     r15 = r7;
  688806:                                     r12 = r4;
  688807:                                     r2 = r16[r6](r15, r14, r13, r12, r11);
  688808:                                     return r1;
  688809:                                 }
  688810:                             };
  688811:                             r2[0] = r8;
  688812:                             r8 = r7.jsx;
  688813:                             r7 = r6.Text;
  688814:                             r6 = {'style': null, 'children': null};
  688815:                             r9 = {'fontSize': 16, 'color': null, 'marginTop': 5, 'fontFamily': 'courier'};
  688816:                             r10 = _closure0_slot10;
  688817:                             r10 = r10.default;
  688818:                             r10 = r10.grey3;
  688819:                             r9[1] = r10;
  688820:                             r6[0] = r9;
  688821:                             r9 = _closure1_slot0;
  688822:                             r11 = r9[r5];
  688823:                             r12 = 'true';
  688824:                             r1 = true;
  688825:                             if(!(r11 !== r1)) { _fun26242_ip = 312; continue _fun26242 }
  688826: case 118:
  688827:                             r12 = 'false';
  688828:                             r1 = false;
  688829:                             if(!(r11 !== r1)) { _fun26242_ip = 312; continue _fun26242 }
  688830: case 131:
  688831:                             if(!((typeof r11 !== 'function' && r11 !== null))) { _fun26242_ip = 287; continue _fun26242 }
  688832: case 139:
  688833:                             r9 = 'null';
  688834:                             r1 = null;
  688835:                             r12 = r9;
  688836:                             if(!(r11 !== r1)) { _fun26242_ip = 312; continue _fun26242 }
  688837: case 155:
  688838:                             r1 = undefined;
  688839:                             r12 = r9;
  688840:                             if(!(r11 !== r1)) { _fun26242_ip = 312; continue _fun26242 }
  688841: case 167:
  688842:                             r9 = r11.toFixed;
  688843:                             r12 = r11;
  688844:                             if(!(r9 !== r1)) { _fun26242_ip = 312; continue _fun26242 }
  688845: case 183:
  688846:                             r0 = 0;
  688847:                             if(!(!(r11 < r0))) { _fun26242_ip = 238; continue _fun26242 }
  688848: case 189:
  688849:                             r9 = global;
  688850:                             r13 = r9.parseFloat;
  688851:                             r10 = r11.toFixed;
  688852:                             r0 = 4;
  688853:                             r10 = r10.bind(r11)(r0);
  688854:                             r13 = r13.bind(r1)(r10);
  688855:                             r9 = r9.HermesInternal;
  688856:                             r10 = r9.concat;
  688857:                             r9 = '';
  688858:                             r12 = r10.bind(r9)(r13);
  688859:                             _fun26242_ip = 312; continue _fun26242;
  688860: case 238:
  688861:                             r9 = global;
  688862:                             r13 = r9.parseFloat;
  688863:                             r10 = r11.toFixed;
  688864:                             r0 = 4;
  688865:                             r10 = r10.bind(r11)(r0);
  688866:                             r13 = r13.bind(r1)(r10);
  688867:                             r9 = r9.HermesInternal;
  688868:                             r10 = r9.concat;
  688869:                             r9 = '';
  688870:                             r12 = r10.bind(r9)(r13);
  688871:                             _fun26242_ip = 312; continue _fun26242;
  688872: case 287:
  688873:                             r9 = global;
  688874:                             r10 = r9.JSON;
  688875:                             r9 = r10.stringify;
  688876:                             r0 = 1;
  688877:                             r1 = null;
  688878:                             r12 = r9.bind(r10)(r11, r1, r0);
  688879: case 312:
  688880:                             r9 = global;
  688881:                             r9 = r9.HermesInternal;
  688882:                             r11 = r9.concat;
  688883:                             r10 = ': ';
  688884:                             r9 = '';
  688885:                             r9 = r11.bind(r9)(r5, r10, r12);
  688886:                             r6[1] = r9;
  688887:                             r1 = undefined;
  688888:                             r6 = r8.bind(r1)(r7, r6, r5);
  688889:                             r2[1] = r6;
  688890:                             r2 = r4.bind(r1)(r3, r2, r5);
  688891:                             return r2;
  688892:                         }
  688893:                     };
  688894:                     r7 = r8.bind(r9)(r7);
  688895:                     r3[1] = r7;
  688896:                     r1 = undefined;
  688897:                     r3 = r5.bind(r1)(r4, r3, r6);
  688898:                     return r3;
  688899: case 160:
  688900:                     return r2;
  688901: case 162:
  688902:                     return r2;
  688903:                 }
  688904:             };
  688905:             r6['renderTable'] = r10;
  688906:             r6['PillButton'] = r9;
  688907:             r9 = function(a0) { // Original name: ActionButton, environment: r4
  688908:                 _fun15536: for(var _fun15536_ip = 0; ; ) switch(_fun15536_ip) {
  688909: case 0:
  688910:                     r1 = a0;
  688911:                     r8 = r1.label;
  688912:                     r9 = r1.icon;
  688913:                     r12 = r1.action;
  688914:                     r3 = r1.disabled;
  688915:                     r7 = r1.loading;
  688916:                     r2 = _closure0_slot10;
  688917:                     r1 = r2.default;
  688918:                     if(r3) { _fun15536_ip = 55; continue _fun15536 }
  688919: case 45:
  688920:                     r11 = r1.grey3;
  688921:                     r10 = r2;
  688922:                     _fun15536_ip = 64; continue _fun15536;
  688923: case 55:
  688924:                     r11 = r1.grey5;
  688925:                     r10 = r2;
  688926: case 64:
  688927:                     r6 = _closure0_slot23;
  688928:                     r3 = r6.jsxs;
  688929:                     r5 = _closure0_slot8;
  688930:                     r2 = r5.TouchableOpacity;
  688931:                     r1 = {'style': null, 'onPress': null, 'disabled': null, 'children': null};
  688932:                     r13 = {'flexDirection': 'row', 'alignItems': 'center', 'backgroundColor': null, 'padding': 10, 'borderRadius': 5, 'width': '48%', 'justifyContent': 'center'};
  688933:                     r14 = r10.default;
  688934:                     r14 = r14.lightgrey5;
  688935:                     r13[2] = r14;
  688936:                     r1[0] = r13;
  688937:                     r1[1] = r12;
  688938:                     r1[2] = r7;
  688939:                     r12 = r6.jsx;
  688940:                     if(r7) { _fun15536_ip = 184; continue _fun15536 }
  688941: case 133:
  688942:                     r4 = _closure0_slot1;
  688943:                     r7 = r4.default;
  688944:                     r4 = {'name': null, 'size': 20, 'style': null};
  688945:                     r4[0] = r9;
  688946:                     r9 = {'color': null, 'marginRight': 5};
  688947:                     r9[0] = r11;
  688948:                     r4[2] = r9;
  688949:                     r0 = undefined;
  688950:                     r7 = r12.bind(r0)(r7, r4);
  688951:                     _fun15536_ip = 232; continue _fun15536;
  688952: case 184:
  688953:                     r9 = r5.ActivityIndicator;
  688954:                     r4 = {'size': 'small', 'color': null, 'style': null};
  688955:                     r13 = r10.default;
  688956:                     r13 = r13.grey3;
  688957:                     r4[1] = r13;
  688958:                     r13 = {'marginRight': 5};
  688959:                     r4[2] = r13;
  688960:                     r0 = undefined;
  688961:                     r7 = r12.bind(r0)(r9, r4);
  688962: case 232:
  688963:                     r4 = new Array(2);
  688964:                     r4[0] = r7;
  688965:                     r7 = r6.jsx;
  688966:                     r6 = r5.Text;
  688967:                     r5 = {'numberOfLines': 1, 'style': null, 'children': null};
  688968:                     r9 = {'color': null, 'fontFamily': null, 'flexShrink': 1, 'paddingHorizontal': 5};
  688969:                     r9[0] = r11;
  688970:                     r10 = r10.default;
  688971:                     r10 = r10.regularFont;
  688972:                     r9[1] = r10;
  688973:                     r5[1] = r9;
  688974:                     r5[2] = r8;
  688975:                     r0 = undefined;
  688976:                     r5 = r7.bind(r0)(r6, r5);
  688977:                     r4[1] = r5;
  688978:                     r1[3] = r4;
  688979:                     r1 = r3.bind(r0)(r2, r1);
  688980:                     return r1;
  688981:                 }
  688982:             };
  688983:             r6['ActionButton'] = r9;
  688984:             r9 = function(a0) { // Original name: DropdownPill, environment: r4
  688985:                 r1 = a0;
  688986:                 r2 = r1.title;
  688987:                 var _closure1_slot0 = r2;
  688988:                 r10 = r1.keys;
  688989:                 var _closure1_slot1 = r10;
  688990:                 r9 = r1.selectedIndex;
  688991:                 r2 = r1.setSelectedIndex;
  688992:                 var _closure1_slot2 = r2;
  688993:                 r2 = r1.showActionSheetWithOptions;
  688994:                 var _closure1_slot3 = r2;
  688995:                 r8 = r1.accentColor;
  688996:                 var _closure1_slot4 = r8;
  688997:                 r5 = _closure0_slot23;
  688998:                 r3 = r5.jsx;
  688999:                 r1 = _closure0_slot8;
  689000:                 r2 = r1.View;
  689001:                 r1 = {'style': null, 'children': null};
  689002:                 r6 = {'alignItems': 'flex-end', 'marginBottom': 10};
  689003:                 r1[0] = r6;
  689004:                 r6 = r5.jsx;
  689005:                 r5 = _closure0_slot46;
  689006:                 r4 = {'icon': 'chevron-down', 'text': null, 'backgroundColor': null, 'onPress': null};
  689007:                 r9 = r10[r9];
  689008:                 r4[1] = r9;
  689009:                 r4[2] = r8;
  689010:                 r7 = function() { // Original name: onPress, environment: r7
  689011:                     _fun26243: for(var _fun26243_ip = 0; ; ) switch(_fun26243_ip) {
  689012: case 0:
  689013:                         r5 = _closure1_slot3;
  689014:                         r6 = {'options': null, 'tintColor': null, 'cancelButtonIndex': null, 'title': null};
  689015:                         r4 = _closure1_slot1;
  689016:                         r7 = new Array(1);
  689017:                         r9 = 0;
  689018:                         r11 = r7;
  689019:                         r10 = r4;
  689020:                         r0 = arraySpread(r12, r11, r10);
  689021:                         r8 = 'Cancel';
  689022:                         r7[0] = r8;
  689023:                         r6[0] = r7;
  689024:                         r7 = _closure1_slot4;
  689025:                         r6[1] = r7;
  689026:                         r4 = r4.length;
  689027:                         r6[2] = r4;
  689028:                         r4 = _closure1_slot0;
  689029:                         r6[3] = r4;
  689030:                         r4 = {};
  689031:                         r11 = r4;
  689032:                         r10 = r6;
  689033:                         r6 = copyDataProperties(r12, r11);
  689034:                         r6 = _closure0_slot21;
  689035:                         r6 = r6.initialWindowMetrics;
  689036:                         r1 = null;
  689037:                         r2 = r6 == r1;
  689038:                         r1 = undefined;
  689039:                         r7 = undefined;
  689040:                         if(r2) { _fun26243_ip = 120; continue _fun26243 }
  689041: case 109:
  689042:                         r6 = r6.insets;
  689043:                         r7 = r6.bottom;
  689044: case 120:
  689045:                         r3 = function(a0) { // Environment: r3
  689046:                             _fun32897: for(var _fun32897_ip = 0; ; ) switch(_fun32897_ip) {
  689047: case 0:
  689048:                                 r2 = a0;
  689049:                                 r3 = _closure1_slot1;
  689050:                                 r3 = r3.length;
  689051:                                 if(!(r2 < r3)) { _fun32897_ip = 30; continue _fun32897 }
  689052: case 19:
  689053:                                 r1 = _closure1_slot2;
  689054:                                 r0 = undefined;
  689055:                                 r1 = r1.bind(r0)(r2);
  689056: case 30:
  689057:                                 r0 = undefined;
  689058:                                 return r0;
  689059:                             }
  689060:                         };
  689061:                         r6 = {'paddingBottom': null};
  689062:                         r6[0] = r7;
  689063:                         r4['containerStyle'] = r6;
  689064:                         r3 = r5.bind(r1)(r4, r3);
  689065:                         return r1;
  689066:                     }
  689067:                 };
  689068:                 r4[3] = r7;
  689069:                 r0 = undefined;
  689070:                 r4 = r6.bind(r0)(r5, r4);
  689071:                 r1[1] = r4;
  689072:                 r1 = r3.bind(r0)(r2, r1);
  689073:                 return r1;
  689074:             };
  689075:             r6['DropdownPill'] = r9;
  689076:             r9 = function(a0, a1, a2) { // Original name: openActionSheet, environment: r4
  689077:                 _fun15538: for(var _fun15538_ip = 0; ; ) switch(_fun15538_ip) {
  689078: case 0:
  689079:                     r4 = {};
  689080:                     r7 = a1;
  689081:                     r8 = r4;
  689082:                     r2 = copyDataProperties(r9, r8);
  689083:                     r2 = _closure0_slot21;
  689084:                     r2 = r2.initialWindowMetrics;
  689085:                     r0 = null;
  689086:                     r1 = r2 == r0;
  689087:                     r0 = undefined;
  689088:                     r6 = undefined;
  689089:                     if(r1) { _fun15538_ip = 49; continue _fun15538 }
  689090: case 38:
  689091:                     r2 = r2.insets;
  689092:                     r6 = r2.bottom;
  689093: case 49:
  689094:                     r3 = a0;
  689095:                     r2 = a2;
  689096:                     r5 = {'paddingBottom': null};
  689097:                     r5[0] = r6;
  689098:                     r4['containerStyle'] = r5;
  689099:                     r2 = r3.bind(r0)(r4, r2);
  689100:                     return r0;
  689101:                 }
  689102:             };
  689103:             r6['openActionSheet'] = r9;
  689104:             r9 = function(a0) { // Original name: formatText
  689105:                 _fun15539: for(var _fun15539_ip = 0; ; ) switch(_fun15539_ip) {
  689106: case 0:
  689107:                     r6 = arguments[1];
  689108:                     r1 = undefined;
  689109:                     if(!(r6 === r1)) { _fun15539_ip = 11; continue _fun15539 }
  689110: case 9:
  689111:                     r6 = true;
  689112: case 11:
  689113:                     r5 = a0;
  689114:                     r2 = true;
  689115:                     if(!(r5 !== r2)) { _fun15539_ip = 210; continue _fun15539 }
  689116: case 23:
  689117:                     r2 = false;
  689118:                     if(!(r5 !== r2)) { _fun15539_ip = 204; continue _fun15539 }
  689119: case 32:
  689120:                     if(!((typeof r5 !== 'function' && r5 !== null))) { _fun15539_ip = 172; continue _fun15539 }
  689121: case 40:
  689122:                     r2 = null;
  689123:                     if(!(r5 !== r2)) { _fun15539_ip = 166; continue _fun15539 }
  689124: case 46:
  689125:                     if(!(r5 !== r1)) { _fun15539_ip = 166; continue _fun15539 }
  689126: case 50:
  689127:                     r3 = r5.toFixed;
  689128:                     if(!(r3 !== r1)) { _fun15539_ip = 164; continue _fun15539 }
  689129: case 60:
  689130:                     r0 = 0;
  689131:                     if(!(!(r5 < r0))) { _fun15539_ip = 115; continue _fun15539 }
  689132: case 66:
  689133:                     r3 = global;
  689134:                     r7 = r3.parseFloat;
  689135:                     r4 = r5.toFixed;
  689136:                     r0 = 4;
  689137:                     r4 = r4.bind(r5)(r0);
  689138:                     r7 = r7.bind(r1)(r4);
  689139:                     r3 = r3.HermesInternal;
  689140:                     r4 = r3.concat;
  689141:                     r3 = '';
  689142:                     r3 = r4.bind(r3)(r7);
  689143:                     return r3;
  689144: case 115:
  689145:                     r3 = global;
  689146:                     r7 = r3.parseFloat;
  689147:                     r4 = r5.toFixed;
  689148:                     r0 = 4;
  689149:                     r4 = r4.bind(r5)(r0);
  689150:                     r7 = r7.bind(r1)(r4);
  689151:                     r3 = r3.HermesInternal;
  689152:                     r4 = r3.concat;
  689153:                     r3 = '';
  689154:                     r3 = r4.bind(r3)(r7);
  689155:                     return r3;
  689156: case 164:
  689157:                     return r5;
  689158: case 166:
  689159:                     r3 = 'null';
  689160:                     return r3;
  689161: case 172:
  689162:                     r3 = global;
  689163:                     r4 = r3.JSON;
  689164:                     r3 = r4.stringify;
  689165:                     r2 = null;
  689166:                     r1 = null;
  689167:                     if(!r6) { _fun15539_ip = 195; continue _fun15539 }
  689168: case 192:
  689169:                     r1 = 1;
  689170: case 195:
  689171:                     r3 = r3.bind(r4)(r5, r2, r1);
  689172:                     return r3;
  689173: case 204:
  689174:                     r3 = 'false';
  689175:                     return r3;
  689176: case 210:
  689177:                     r3 = 'true';
  689178:                     return r3;
  689179:                 }
  689180:             };
  689181:             r6['formatText'] = r9;
  689182:             r9 = function(a0) { // Original name: removeSQliteExtension
  689183:                 _fun15540: for(var _fun15540_ip = 0; ; ) switch(_fun15540_ip) {
  689184: case 0:
  689185:                     r4 = a0;
  689186:                     r2 = null;
  689187:                     if(!(r4 != r2)) { _fun15540_ip = 50; continue _fun15540 }
  689188: case 9:
  689189:                     r5 = r4.endsWith;
  689190:                     r3 = '.sqlite';
  689191:                     r3 = r5.bind(r4)(r3);
  689192:                     if(r3) { _fun15540_ip = 29; continue _fun15540 }
  689193: case 27:
  689194:                     return r4;
  689195: case 29:
  689196:                     r3 = r4.slice;
  689197:                     r0 = -7;
  689198:                     r1 = 0;
  689199:                     r3 = r3.bind(r4)(r1, r0);
  689200:                     return r3;
  689201: case 50:
  689202:                     r3 = '';
  689203:                     return r3;
  689204:                 }
  689205:             };
  689206:             r6['removeSQliteExtension'] = r9;
  689207:             r9 = function(a0, a1, a2, a3) { // Original name: usePreventBackIfChanges, environment: r4
  689208:                 r3 = a0;
  689209:                 var _closure1_slot0 = r3;
  689210:                 r3 = a2;
  689211:                 var _closure1_slot1 = r3;
  689212:                 r3 = a3;
  689213:                 var _closure1_slot2 = r3;
  689214:                 r3 = _closure0_slot3;
  689215:                 r3 = r3.usePreventRemove;
  689216:                 r4 = a1;
  689217:                 r0 = !r4;
  689218:                 r1 = undefined;
  689219:                 r2 = function(a0) { // Environment: r2
  689220:                     _fun26244: for(var _fun26244_ip = 0; ; ) switch(_fun26244_ip) {
  689221: case 0:
  689222:                         r1 = a0;
  689223:                         r1 = r1.data;
  689224:                         var _closure2_slot0 = r1;
  689225:                         r3 = r1.action;
  689226:                         r4 = r3.type;
  689227:                         r3 = 'RESET';
  689228:                         if(!(r4 !== r3)) { _fun26244_ip = 172; continue _fun26244 }
  689229: case 40:
  689230:                         r4 = _closure0_slot8;
  689231:                         r7 = r4.Alert;
  689232:                         r6 = r7.alert;
  689233:                         r5 = _closure1_slot1;
  689234:                         r4 = _closure1_slot2;
  689235:                         r8 = {'text': null, 'style': 'cancel', 'onPress': null};
  689236:                         r10 = _closure0_slot11;
  689237:                         r12 = r10.i18n;
  689238:                         r11 = r12.t;
  689239:                         r3 = 'common.continue';
  689240:                         r3 = r11.bind(r12)(r3);
  689241:                         r8[0] = r3;
  689242:                         r0 = undefined;
  689243:                         r3 = function() { // Original name: onPress
  689244:                             r0 = undefined;
  689245:                             return r0;
  689246:                         };
  689247:                         r8[2] = r3;
  689248:                         r3 = new Array(2);
  689249:                         r3[0] = r8;
  689250:                         r8 = {'text': null, 'style': 'destructive', 'onPress': null};
  689251:                         r12 = r10.i18n;
  689252:                         r11 = r12.t;
  689253:                         r10 = 'common.discard';
  689254:                         r10 = r11.bind(r12)(r10);
  689255:                         r8[0] = r10;
  689256:                         r9 = function() { // Original name: onPress, environment: r9
  689257:                             r2 = _closure1_slot0;
  689258:                             r1 = r2.dispatch;
  689259:                             r0 = _closure2_slot0;
  689260:                             r0 = r0.action;
  689261:                             r0 = r1.bind(r2)(r0);
  689262:                             return r0;
  689263:                         };
  689264:                         r8[2] = r9;
  689265:                         r3[1] = r8;
  689266:                         r3 = r6.bind(r7)(r5, r4, r3);
  689267:                         return r0;
  689268: case 172:
  689269:                         r3 = _closure1_slot0;
  689270:                         r2 = r3.dispatch;
  689271:                         r1 = r1.action;
  689272:                         r1 = r2.bind(r3)(r1);
  689273:                         r0 = undefined;
  689274:                         return r0;
  689275:                     }
  689276:                 };
  689277:                 r0 = !r0;
  689278:                 r2 = r3.bind(r1)(r0, r2);
  689279:                 return r1;
  689280:             };
  689281:             r6['usePreventBackIfChanges'] = r9;
  689282:             r9 = function(a0) { // Original name: ActivityProgress, environment: r4
  689283:                 r1 = a0;
  689284:                 r12 = r1.size;
  689285:                 r10 = r1.fontSize;
  689286:                 r9 = r1.progress;
  689287:                 r6 = _closure0_slot23;
  689288:                 r3 = r6.jsxs;
  689289:                 r5 = _closure0_slot8;
  689290:                 r2 = r5.View;
  689291:                 r1 = {'style': null, 'children': null};
  689292:                 r4 = {'alignItems': 'center'};
  689293:                 r1[0] = r4;
  689294:                 r8 = r6.jsx;
  689295:                 r7 = r5.ActivityIndicator;
  689296:                 r4 = {'size': null, 'color': null};
  689297:                 r4[0] = r12;
  689298:                 r11 = _closure0_slot10;
  689299:                 r12 = r11.default;
  689300:                 r12 = r12.grey3;
  689301:                 r4[1] = r12;
  689302:                 r0 = undefined;
  689303:                 r7 = r8.bind(r0)(r7, r4);
  689304:                 r4 = new Array(2);
  689305:                 r4[0] = r7;
  689306:                 r7 = r6.jsxs;
  689307:                 r6 = r5.Text;
  689308:                 r5 = {'style': null, 'children': null};
  689309:                 r8 = {'marginTop': 5, 'color': null, 'fontFamily': null, 'fontSize': null};
  689310:                 r12 = r11.default;
  689311:                 r12 = r12.grey3;
  689312:                 r8[1] = r12;
  689313:                 r11 = r11.default;
  689314:                 r11 = r11.regularFont;
  689315:                 r8[2] = r11;
  689316:                 r8[3] = r10;
  689317:                 r5[0] = r8;
  689318:                 r8 = new Array(2);
  689319:                 r8[0] = r9;
  689320:                 r9 = '%';
  689321:                 r8[1] = r9;
  689322:                 r5[1] = r8;
  689323:                 r5 = r7.bind(r0)(r6, r5);
  689324:                 r4[1] = r5;
  689325:                 r1[1] = r4;
  689326:                 r1 = r3.bind(r0)(r2, r1);
  689327:                 return r1;
  689328:             };
  689329:             r6['ActivityProgress'] = r9;
  689330:             r12 = r3.Object;
  689331:             r11 = r12.defineProperty;
  689332:             r10 = {'enumerable': true, 'get': null};
  689333:             r9 = function() { // Original name: get, environment: r4
  689334:                 r0 = _closure0_slot47;
  689335:                 return r0;
  689336:             };
  689337:             r10[1] = r9;
  689338:             r9 = 'SUPPORTED_FEATURE_FLAGS';
  689339:             r9 = r11.bind(r12)(r6, r9, r10);
  689340:             r12 = r3.Object;
  689341:             r11 = r12.defineProperty;
  689342:             r10 = {'enumerable': true, 'get': null};
  689343:             r9 = function() { // Original name: get, environment: r4
  689344:                 r0 = _closure0_slot48;
  689345:                 return r0;
  689346:             };
  689347:             r10[1] = r9;
  689348:             r9 = 'tickerBannerCallback';
  689349:             r9 = r11.bind(r12)(r6, r9, r10);
  689350:             r12 = r3.Object;
  689351:             r11 = r12.defineProperty;
  689352:             r10 = {'enumerable': true, 'get': null};
  689353:             r9 = function() { // Original name: get, environment: r4
  689354:                 r0 = _closure0_slot49;
  689355:                 return r0;
  689356:             };
  689357:             r10[1] = r9;
  689358:             r9 = 'annotationPromptCallback';
  689359:             r9 = r11.bind(r12)(r6, r9, r10);
  689360:             r9 = function(a0, a1, a2, a3, a4) { // Original name: handleUrl, environment: r4
~~~

### Application deep-link URL handler

- Pseudo-source positions: 689,320–690,650
- Purpose: The application URL callback distinguishes sensorlogger://boot from study/start and other app links. Follow the boot-specific branch to its actual recording-start action.
- Nearby function markers: onPress (line 689010); openActionSheet (line 689076); formatText (line 689104); removeSQliteExtension (line 689182); usePreventBackIfChanges (line 689207); onPress (line 689243); onPress (line 689256); ActivityProgress (line 689282)

~~~text
  689320:                 r9 = '%';
  689321:                 r8[1] = r9;
  689322:                 r5[1] = r8;
  689323:                 r5 = r7.bind(r0)(r6, r5);
  689324:                 r4[1] = r5;
  689325:                 r1[1] = r4;
  689326:                 r1 = r3.bind(r0)(r2, r1);
  689327:                 return r1;
  689328:             };
  689329:             r6['ActivityProgress'] = r9;
  689330:             r12 = r3.Object;
  689331:             r11 = r12.defineProperty;
  689332:             r10 = {'enumerable': true, 'get': null};
  689333:             r9 = function() { // Original name: get, environment: r4
  689334:                 r0 = _closure0_slot47;
  689335:                 return r0;
  689336:             };
  689337:             r10[1] = r9;
  689338:             r9 = 'SUPPORTED_FEATURE_FLAGS';
  689339:             r9 = r11.bind(r12)(r6, r9, r10);
  689340:             r12 = r3.Object;
  689341:             r11 = r12.defineProperty;
  689342:             r10 = {'enumerable': true, 'get': null};
  689343:             r9 = function() { // Original name: get, environment: r4
  689344:                 r0 = _closure0_slot48;
  689345:                 return r0;
  689346:             };
  689347:             r10[1] = r9;
  689348:             r9 = 'tickerBannerCallback';
  689349:             r9 = r11.bind(r12)(r6, r9, r10);
  689350:             r12 = r3.Object;
  689351:             r11 = r12.defineProperty;
  689352:             r10 = {'enumerable': true, 'get': null};
  689353:             r9 = function() { // Original name: get, environment: r4
  689354:                 r0 = _closure0_slot49;
  689355:                 return r0;
  689356:             };
  689357:             r10[1] = r9;
  689358:             r9 = 'annotationPromptCallback';
  689359:             r9 = r11.bind(r12)(r6, r9, r10);
  689360:             r9 = function(a0, a1, a2, a3, a4) { // Original name: handleUrl, environment: r4
  689361:                 _fun15543: for(var _fun15543_ip = 0; ; ) switch(_fun15543_ip) {
  689362: case 0:
  689363:                     r4 = a1;
  689364:                     var _closure1_slot0 = r4;
  689365:                     r8 = a2;
  689366:                     var _closure1_slot1 = r8;
  689367:                     r0 = undefined;
  689368:                     r12 = undefined;
  689369:                     r13 = undefined;
  689370:                     r3 = _closure0_slot9;
  689371:                     r5 = r3.handleUrlOrScheme;
  689372:                     r1 = a0;
  689373:                     r6 = r5.bind(r0)(r1);
  689374:                     var _closure1_slot2 = r6;
  689375:                     r5 = r6.startsWith;
  689376:                     r1 = 'sensorlogger://flag/';
  689377:                     r5 = r5.bind(r6)(r1);
  689378:                     if(r5) { _fun15543_ip = 1448; continue _fun15543 }
  689379: case 68:
  689380:                     r9 = r6.startsWith;
  689381:                     r5 = 'sensorlogger://config/';
  689382:                     r5 = r9.bind(r6)(r5);
  689383:                     if(r5) { _fun15543_ip = 1317; continue _fun15543 }
  689384: case 88:
  689385:                     r11 = a3;
  689386:                     r9 = r6.startsWith;
  689387:                     r5 = 'sensorlogger://decoder/';
  689388:                     r9 = r9.bind(r6)(r5);
  689389:                     if(r9) { _fun15543_ip = 1174; continue _fun15543 }
  689390: case 111:
  689391:                     r10 = r6.startsWith;
  689392:                     r9 = 'sensorlogger://study/';
  689393:                     r9 = r10.bind(r6)(r9);
  689394:                     if(r9) { _fun15543_ip = 1139; continue _fun15543 }
  689395: case 131:
  689396:                     r10 = r6.startsWith;
  689397:                     r9 = 'sensorlogger://boot';
  689398:                     r9 = r10.bind(r6)(r9);
  689399:                     if(r9) { _fun15543_ip = 1086; continue _fun15543 }
  689400: case 151:
  689401:                     r10 = r6.startsWith;
  689402:                     r9 = 'sensorlogger://start';
  689403:                     r9 = r10.bind(r6)(r9);
  689404:                     if(r9) { _fun15543_ip = 1033; continue _fun15543 }
  689405: case 171:
  689406:                     r10 = r6.startsWith;
  689407:                     r9 = 'sensorlogger://stop';
  689408:                     r9 = r10.bind(r6)(r9);
  689409:                     if(r9) { _fun15543_ip = 980; continue _fun15543 }
  689410: case 191:
  689411:                     r10 = r6.startsWith;
  689412:                     r9 = 'sensorlogger://key';
  689413:                     r9 = r10.bind(r6)(r9);
  689414:                     if(r9) { _fun15543_ip = 929; continue _fun15543 }
  689415: case 211:
  689416:                     r10 = r6.startsWith;
  689417:                     r9 = 'sensorlogger://joinstudy';
  689418:                     r9 = r10.bind(r6)(r9);
  689419:                     if(r9) { _fun15543_ip = 909; continue _fun15543 }
  689420: case 231:
  689421:                     r10 = a4;
  689422:                     r14 = r6.startsWith;
  689423:                     r9 = 'sensorlogger://sandbox/';
  689424:                     r14 = r14.bind(r6)(r9);
  689425:                     if(r14) { _fun15543_ip = 692; continue _fun15543 }
  689426: case 254:
  689427:                     r15 = r6.startsWith;
  689428:                     r14 = 'sensorlogger://annotate';
  689429:                     r14 = r15.bind(r6)(r14);
  689430:                     if(!r14) { _fun15543_ip = 1659; continue _fun15543 }
  689431: case 274:
  689432:                     if(r10) { _fun15543_ip = 341; continue _fun15543 }
  689433: case 277:
  689434:                     r14 = _closure0_slot8;
  689435:                     r17 = r14.Alert;
  689436:                     r16 = r17.alert;
  689437:                     r14 = _closure0_slot11;
  689438:                     r19 = r14.i18n;
  689439:                     r18 = r19.t;
  689440:                     r15 = 'deepLinks.annotationTitle';
  689441:                     r15 = r18.bind(r19)(r15);
  689442:                     r19 = r14.i18n;
  689443:                     r18 = r19.t;
  689444:                     r14 = 'deepLinks.notRecording';
  689445:                     r14 = r18.bind(r19)(r14);
  689446:                     r14 = r16.bind(r17)(r15, r14);
  689447:                     return r0;
  689448: case 341:
  689449:                     r15 = r6.split;
  689450:                     r14 = '?';
  689451:                     r14 = r15.bind(r6)(r14);
  689452:                     r16 = r14[r0];
  689453:                     r15 = r16.substring;
  689454:                     r14 = 'sensorlogger://annotate/';
  689455:                     r14 = r14.length;
  689456:                     r15 = r15.bind(r16)(r14);
  689457:                     r13 = r15;
  689458: case 382: // try_start_0
  689459:                     r14 = global;
  689460:                     r14 = r14.decodeURIComponent;
  689461:                     r13 = r14.bind(r0)(r15);
  689462:                     _fun15543_ip = 399; continue _fun15543;
  689463: case 397: // try_end0 // catch_target0
  689464:                     CatchBlockStart(arg_register=14);
  689465: case 399:
  689466:                     r14 = r13;
  689467:                     if(r14) { _fun15543_ip = 483; continue _fun15543 }
  689468: case 405:
  689469:                     r16 = _closure0_slot49;
  689470:                     r15 = r16.fn;
  689471:                     r14 = null;
  689472:                     if(!(r15 != r14)) { _fun15543_ip = 448; continue _fun15543 }
  689473: case 420:
  689474:                     r14 = global;
  689475:                     r14 = r14.Date;
  689476:                     r17 = Object.create(r14.prototype);
  689477:                     r24 = r17;
  689478:                     r14 = new r25[r14](r24);
  689479:                     r14 = r14 instanceof Object ? r14 : r17;
  689480:                     r14 = r15.bind(r16)(r14);
  689481: case 448:
  689482:                     r17 = r11.navigate;
  689483:                     r16 = 'TopLevelTabBar';
  689484:                     r15 = {'pop': true};
  689485:                     r14 = {'screen': 'Logger'};
  689486:                     r14 = r17.bind(r11)(r16, r14, r15);
  689487:                     return r0;
  689488: case 483:
  689489:                     r16 = r13;
  689490:                     r15 = r16.replaceAll;
  689491:                     r14 = '';
  689492:                     r13 = ',';
  689493:                     r13 = r15.bind(r16)(r13, r14);
  689494:                     r17 = _closure0_slot18;
  689495:                     r15 = r17.recordNewData;
  689496:                     r16 = null;
  689497:                     if(!(r15 != r16)) { _fun15543_ip = 602; continue _fun15543 }
  689498: case 522:
  689499:                     r14 = {'name': 'annotation', 'time': null, 'values': null};
  689500:                     r18 = global;
  689501:                     r18 = r18.Date;
  689502:                     r19 = Object.create(r18.prototype);
  689503:                     r24 = r19;
  689504:                     r18 = new r25[r18](r24);
  689505:                     r19 = r18 instanceof Object ? r18 : r19;
  689506:                     r18 = r19.getTime;
  689507:                     r19 = r18.bind(r19)();
  689508:                     r18 = 1000000;
  689509:                     r18 = r19 * r18;
  689510:                     r14[1] = r18;
  689511:                     r18 = {'text': null, 'millisecond_press_duration': 0};
  689512:                     r18[0] = r13;
  689513:                     r14[2] = r18;
  689514:                     r14 = r15.bind(r17)(r14);
  689515: case 602:
  689516:                     r15 = _closure0_slot48;
  689517:                     r14 = r15.fn;
  689518:                     if(!(r14 != r16)) { _fun15543_ip = 654; continue _fun15543 }
  689519: case 615:
  689520:                     r16 = _closure0_slot11;
  689521:                     r18 = r16.i18n;
  689522:                     r17 = r18.t;
  689523:                     r16 = {'text': null};
  689524:                     r16[0] = r13;
  689525:                     r13 = 'deepLinks.annotationBanner';
  689526:                     r13 = r17.bind(r18)(r13, r16);
  689527:                     r13 = r14.bind(r15)(r13);
  689528: case 654:
  689529:                     r16 = r11.navigate;
  689530:                     r15 = 'TopLevelTabBar';
  689531:                     r14 = {'pop': true};
  689532:                     r13 = {'screen': 'Logger'};
  689533:                     r13 = r16.bind(r11)(r15, r13, r14);
  689534:                     _fun15543_ip = 1659; continue _fun15543;
  689535: case 692:
  689536:                     r13 = r6.substring;
  689537:                     r9 = r9.length;
  689538:                     r14 = r13.bind(r6)(r9);
  689539:                     r13 = r14.split;
  689540:                     r9 = '?';
  689541:                     r13 = r13.bind(r14)(r9);
  689542:                     r15 = r13;
  689543:                     r9 = r15[Symbol.iterator];
  689544:                     r15 = r9().next;
  689545:                     r13 = r15;
  689546:                     r16 = r13().value;
  689547:                     r13 = r9;
  689548:                     r13 = r13 === r0;
  689549:                     r14 = undefined;
  689550:                     if(r13) { _fun15543_ip = 750; continue _fun15543 }
  689551: case 747:
  689552:                     r14 = r16;
  689553: case 750:
  689554:                     r17 = undefined;
  689555:                     if(r13) { _fun15543_ip = 780; continue _fun15543 }
  689556: case 755:
  689557:                     r16 = r15().value;
  689558:                     r15 = r9;
  689559:                     r15 = r15 === r0;
  689560:                     r17 = undefined;
  689561:                     r13 = r15;
  689562:                     if(r15) { _fun15543_ip = 780; continue _fun15543 }
  689563: case 774:
  689564:                     r17 = r16;
  689565:                     r13 = r15;
  689566: case 780:
  689567:                     if(r13) { _fun15543_ip = 786; continue _fun15543 }
  689568: case 783:
  689569:                     r9.return();
  689570: case 786:
  689571:                     r9 = global;
  689572:                     r13 = r9.Boolean;
  689573:                     r9 = null;
  689574:                     r15 = r17 == r9;
  689575:                     r9 = undefined;
  689576:                     if(r15) { _fun15543_ip = 833; continue _fun15543 }
  689577: case 805:
  689578:                     r16 = r17.split;
  689579:                     r15 = '&';
  689580:                     r17 = r16.bind(r17)(r15);
  689581:                     r16 = r17.includes;
  689582:                     r15 = 's=1';
  689583:                     r9 = r16.bind(r17)(r15);
  689584: case 833:
  689585:                     r9 = r13.bind(r0)(r9);
  689586:                     if(r10) { _fun15543_ip = 876; continue _fun15543 }
  689587: case 841:
  689588:                     r13 = r11.navigate;
  689589:                     r10 = {'peerId': null, 'useSelfHosted': null};
  689590:                     r10[0] = r14;
  689591:                     r10[1] = r9;
  689592:                     r9 = 'Sandbox';
  689593:                     r9 = r13.bind(r11)(r9, r10);
  689594:                     _fun15543_ip = 1659; continue _fun15543;
  689595: case 876:
  689596:                     r9 = _closure0_slot8;
  689597:                     r14 = r9.Alert;
  689598:                     r13 = r14.alert;
  689599:                     r10 = 'Please end the current recording in order to use Sandbox';
  689600:                     r9 = 'Recording in Progress';
  689601:                     r9 = r13.bind(r14)(r9, r10);
  689602:                     _fun15543_ip = 1659; continue _fun15543;
  689603: case 909:
  689604:                     r10 = r11.navigate;
  689605:                     r9 = 'Join Study';
  689606:                     r9 = r10.bind(r11)(r9);
  689607:                     _fun15543_ip = 1659; continue _fun15543;
  689608: case 929:
  689609:                     r10 = r6.substring;
  689610:                     r9 = 'sensorlogger://key?id=';
  689611:                     r9 = r9.length;
  689612:                     r21 = r10.bind(r6)(r9);
  689613:                     r13 = _closure0_slot51;
  689614:                     r9 = r3.getCustomerId;
  689615:                     r22 = r9.bind(r0)(r8);
  689616:                     r20 = false;
  689617:                     r24 = undefined;
  689618:                     r23 = r4;
  689619:                     r9 = r25[r13](r24, r23, r22, r21, r20);
  689620:                     _fun15543_ip = 1659; continue _fun15543;
  689621: case 980:
  689622:                     r13 = _closure0_slot53;
  689623:                     r10 = 'stop';
  689624:                     r9 = 0;
  689625:                     r9 = r13.bind(r9)(r10);
  689626:                     r14 = r11.navigate;
  689627:                     r13 = 'TopLevelTabBar';
  689628:                     r10 = {'pop': true};
  689629:                     r9 = {'screen': 'Logger'};
  689630:                     r9 = r14.bind(r11)(r13, r9, r10);
  689631:                     _fun15543_ip = 1659; continue _fun15543;
  689632: case 1033:
  689633:                     r13 = _closure0_slot53;
  689634:                     r10 = 'start';
  689635:                     r9 = 0;
  689636:                     r9 = r13.bind(r9)(r10);
  689637:                     r14 = r11.navigate;
  689638:                     r13 = 'TopLevelTabBar';
  689639:                     r10 = {'pop': true};
  689640:                     r9 = {'screen': 'Logger'};
  689641:                     r9 = r14.bind(r11)(r13, r9, r10);
  689642:                     _fun15543_ip = 1659; continue _fun15543;
  689643: case 1086:
  689644:                     r13 = _closure0_slot53;
  689645:                     r10 = 'toggle';
  689646:                     r9 = 0;
  689647:                     r9 = r13.bind(r9)(r10);
  689648:                     r14 = r11.navigate;
  689649:                     r13 = 'TopLevelTabBar';
  689650:                     r10 = {'pop': true};
  689651:                     r9 = {'screen': 'Logger'};
  689652:                     r9 = r14.bind(r11)(r13, r9, r10);
  689653:                     _fun15543_ip = 1659; continue _fun15543;
  689654: case 1139:
  689655:                     r13 = _closure0_slot54;
  689656:                     r9 = r3.getCustomerId;
  689657:                     r10 = r9.bind(r0)(r8);
  689658:                     r9 = r3.studyLinkToId;
  689659:                     r9 = r9.bind(r0)(r6);
  689660:                     r9 = r13.bind(r0)(r10, r9, r11);
  689661:                     return r9;
  689662: case 1174:
  689663:                     r9 = r3.getActiveStudy;
  689664:                     r10 = r9.bind(r0)(r8);
  689665:                     r9 = null;
  689666:                     if(!(r10 == r9)) { _fun15543_ip = 1307; continue _fun15543 }
  689667: case 1191:
  689668:                     r9 = r6.substring;
  689669:                     r5 = r5.length;
  689670:                     r9 = r9.bind(r6)(r5);
  689671:                     r12 = r9;
  689672: case 1210: // try_start_1
  689673:                     r5 = global;
  689674:                     r5 = r5.decodeURIComponent;
  689675:                     r12 = r5.bind(r0)(r9);
  689676:                     _fun15543_ip = 1227; continue _fun15543;
  689677: case 1225: // try_end1 // catch_target1
  689678:                     CatchBlockStart(arg_register=5);
  689679: case 1227:
  689680:                     r10 = r11.navigate;
  689681:                     r9 = {'hintTitle': null, 'hintMessage': null, 'isInStudy': false, 'sections': null, 'decoderLink': null};
  689682:                     r5 = ['customDecoders'];
  689683:                     r9[3] = r5;
  689684:                     r5 = {'url': null, 'openedAt': null};
  689685:                     r5[0] = r12;
  689686:                     r12 = global;
  689687:                     r13 = r12.Date;
  689688:                     r12 = r13.now;
  689689:                     r12 = r12.bind(r13)();
  689690:                     r5[1] = r12;
  689691:                     r9[4] = r5;
  689692:                     r5 = 'Settings';
  689693:                     r5 = r10.bind(r11)(r5, r9);
  689694:                     _fun15543_ip = 1659; continue _fun15543;
  689695: case 1307:
  689696:                     r5 = _closure0_slot31;
  689697:                     r5 = r5.bind(r0)();
  689698:                     return r0;
  689699: case 1317:
  689700:                     r5 = r3.getActiveStudy;
  689701:                     r8 = r5.bind(r0)(r8);
  689702:                     r5 = null;
  689703:                     if(!(r8 == r5)) { _fun15543_ip = 1418; continue _fun15543 }
  689704: case 1334:
  689705:                     r5 = _closure0_slot8;
  689706:                     r11 = r5.Alert;
  689707:                     r10 = r11.alert;
  689708:                     r9 = new Array(2);
  689709:                     r5 = {'text': 'Cancel', 'style': 'cancel'};
  689710:                     r9[0] = r5;
  689711:                     r5 = {'text': 'Import', 'onPress': null};
  689712:                     r7 = async function() { // Original name: onPress, environment: r7
  689713:                         r0 = undefined;
  689714:                         r1 = undefined;
  689715:                         r1 = arguments;
  689716:                         r4 = r1;
  689717:                         r3 = makeAsyncIterator;
  689718:                         r2 = function* () { // Original name: ?anon_0_onPress, environment: r1
  689719:                             r0 = 0;
  689720:                             var _closure2_slot2 = r0;
  689721:                             var _closure2_slot3 = r0;
  689722:                             r1 = function* () { // Original name: ?anon_0_onPress, environment: r1
  689723:                                 _fun36695: for(var _fun36695_ip = 0; ; ) switch(_fun36695_ip) {
  689724: case 0:
  689725:                                     r0 = _closure2_slot3;
  689726:                                     r2 = r0;
  689727:                                     r4 = 2;
  689728:                                     if(!(r0 !== r4)) { _fun36695_ip = 245; continue _fun36695 }
  689729: case 20:
  689730:                                     r0 = arguments[1];
  689731:                                     r3 = arguments[0];
  689732:                                     r5 = r2;
  689733:                                     r6 = 3;
  689734:                                     if(!(r5 !== r6)) { _fun36695_ip = 212; continue _fun36695 }
  689735: case 39: // try_start_0
  689736:                                     r2 = r4;
  689737:                                     _closure2_slot3 = r4;
  689738:                                     r7 = _closure2_slot2;
  689739:                                     r5 = 0;
  689740:                                     if(!(r5 !== r7)) { _fun36695_ip = 134; continue _fun36695 }
  689741: case 56:
  689742:                                     r5 = 1;
  689743:                                     if(!(r3 !== r5)) { _fun36695_ip = 125; continue _fun36695 }
  689744: case 63:
  689745:                                     if(!(r3 !== r4)) { _fun36695_ip = 106; continue _fun36695 }
  689746: case 67:
  689747:                                     r5 = _closure2_slot0;
  689748:                                     r7 = _closure2_slot1;
  689749:                                     r8 = _env_r7_slot0;
  689750:                                     r7 = undefined;
  689751:                                     r5 = function(a0) { // Environment: r5
  689752:                                         r2 = _env_r2_slot9;
  689753:                                         r5 = r2.restoreFromExported;
  689754:                                         r11 = _env_r2_slot2;
  689755:                                         r7 = 'Failed to import configuration from link';
  689756:                                         r12 = undefined;
  689757:                                         r10 = a0;
  689758:                                         r9 = false;
  689759:                                         r8 = false;
  689760:                                         r6 = false;
  689761:                                         r2 = r13[r5](r12, r11, r10, r9, r8, r7, r6);
  689762:                                         return r2;
  689763:                                     };
  689764:                                     r5 = r8.bind(r7)(r5);
  689765:                                     r2 = r6;
  689766:                                     _closure2_slot3 = r6;
  689767: case 98: // try_end0
  689768:                                     r5 = {'value': undefined, 'done': true};
  689769:                                     return r5;
  689770: case 106: // try_start_1
  689771:                                     r2 = r6;
  689772:                                     _closure2_slot3 = r6;
  689773: case 113: // try_end1
  689774:                                     r5 = {'value': null, 'done': true};
  689775:                                     r5[0] = r0;
  689776:                                     return r5;
  689777: case 125: // try_start_2
  689778:                                     r2 = r6;
  689779:                                     _closure2_slot3 = r6;
  689780:                                     throw r0;
  689781: case 134:
  689782:                                     var _closure2_slot1 = r5;
  689783:                                     var _closure2_slot0 = r5;
  689784:                                     r7 = _closure1_slot12;
  689785:                                     r9 = r7.promptNotificationsForConfig;
  689786:                                     r8 = _closure1_slot2;
  689787:                                     r7 = _closure1_slot1;
  689788:                                     r5 = undefined;
  689789:                                     r7 = r9.bind(r5)(r8, r7);
  689790:                                     r5 = 1;
  689791:                                     _closure2_slot2 = r5;
  689792:                                     r2 = r5;
  689793:                                     _closure2_slot3 = r5;
  689794: case 189: // try_end2
  689795:                                     r5 = {'value': null, 'done': false};
  689796:                                     r5[0] = r7;
  689797:                                     return r5;
  689798: case 201: // catch_target0 // catch_target1 // catch_target2
  689799:                                     CatchBlockStart(arg_register=5);
  689800:                                     r2 = r6;
  689801:                                     _closure2_slot3 = r6;
  689802:                                     throw r5;
  689803: case 212:
  689804:                                     r5 = 1;
  689805:                                     if(!(r3 !== r5)) { _fun36695_ip = 243; continue _fun36695 }
  689806: case 219:
  689807:                                     if(!(r3 !== r4)) { _fun36695_ip = 231; continue _fun36695 }
  689808: case 223:
  689809:                                     r3 = {'value': undefined, 'done': true};
  689810:                                     return r3;
  689811: case 231:
  689812:                                     r3 = {'value': null, 'done': true};
  689813:                                     r3[0] = r0;
  689814:                                     return r3;
  689815: case 243:
  689816:                                     throw r0;
  689817: case 245:
  689818:                                     r0 = 3;
  689819:                                     r2 = r0;
  689820:                                     _closure2_slot3 = r0;
  689821:                                     r11 = 'Generator functions may not be called on executing generators';
  689822:                                     r0 = throwTypeError(r12);
  689823:                                 }
  689824:                             };
  689825:                             return r1;
  689826:                         };
  689827:                         r1 = this;
  689828:                         r1 = r3.bind(r0)(r2, r1, r4);
  689829:                         return r1;
  689830:                     };
  689831:                     r5[1] = r7;
  689832:                     r9[1] = r5;
  689833:                     r22 = 'Would you like to import the configuration from this link? This will overwrite your current configuration including any rules you may have';
  689834:                     r23 = 'Import Configuration';
  689835:                     r20 = {'cancelable': false};
  689836:                     r24 = r11;
  689837:                     r21 = r9;
  689838:                     r5 = r25[r10](r24, r23, r22, r21, r20);
  689839:                     _fun15543_ip = 1659; continue _fun15543;
  689840: case 1418:
  689841:                     r5 = _closure0_slot8;
  689842:                     r9 = r5.Alert;
  689843:                     r8 = r9.alert;
  689844:                     r7 = 'You cannot import this configuration while in a study.';
  689845:                     r5 = 'Import Configuration';
  689846:                     r5 = r8.bind(r9)(r5, r7);
  689847:                     return r0;
  689848: case 1448:
  689849:                     r5 = r6.substring;
  689850:                     r1 = r1.length;
  689851:                     r5 = r5.bind(r6)(r1);
  689852:                     r1 = r5.toLowerCase;
  689853:                     r5 = r1.bind(r5)();
  689854:                     r1 = r5.trim;
  689855:                     r1 = r1.bind(r5)();
  689856:                     r6 = _closure0_slot47;
  689857:                     r5 = r6.includes;
  689858:                     r5 = r5.bind(r6)(r1);
  689859:                     if(r5) { _fun15543_ip = 1574; continue _fun15543 }
  689860: case 1499:
  689861:                     r5 = _closure0_slot8;
  689862:                     r8 = r5.Alert;
  689863:                     r7 = r8.alert;
  689864:                     r5 = _closure0_slot11;
  689865:                     r10 = r5.i18n;
  689866:                     r9 = r10.t;
  689867:                     r6 = 'deepLinks.unknownFlagTitle';
  689868:                     r6 = r9.bind(r10)(r6);
  689869:                     r11 = r5.i18n;
  689870:                     r10 = r11.t;
  689871:                     r9 = {'flag': null};
  689872:                     r9[0] = r1;
  689873:                     r5 = 'deepLinks.unknownFlagMessage';
  689874:                     r5 = r10.bind(r11)(r5, r9);
  689875:                     r5 = r7.bind(r8)(r6, r5);
  689876:                     _fun15543_ip = 1659; continue _fun15543;
  689877: case 1574:
  689878:                     r3 = r3.unlockFeatureFlag;
  689879:                     r3 = r3.bind(r0)(r4, r1);
  689880:                     r3 = _closure0_slot8;
  689881:                     r4 = r3.Alert;
  689882:                     r3 = r4.alert;
  689883:                     r5 = _closure0_slot11;
  689884:                     r7 = r5.i18n;
  689885:                     r6 = r7.t;
  689886:                     r2 = 'deepLinks.featureEnabledTitle';
  689887:                     r2 = r6.bind(r7)(r2);
  689888:                     r7 = r5.i18n;
  689889:                     r6 = r7.t;
  689890:                     r5 = {'flag': null};
  689891:                     r5[0] = r1;
  689892:                     r1 = 'deepLinks.featureEnabledMessage';
  689893:                     r1 = r6.bind(r7)(r1, r5);
  689894:                     r1 = r3.bind(r4)(r2, r1);
  689895: case 1659:
  689896:                     return r0;
  689897:                 }
  689898:             };
  689899:             r6['handleUrl'] = r9;
  689900:             r12 = r3.Object;
  689901:             r11 = r12.defineProperty;
  689902:             r10 = {'enumerable': true, 'get': null};
  689903:             r9 = function() { // Original name: get, environment: r4
  689904:                 r0 = _closure0_slot52;
  689905:                 return r0;
  689906:             };
  689907:             r10[1] = r9;
  689908:             r9 = 'autoStart';
  689909:             r9 = r11.bind(r12)(r6, r9, r10);
  689910:             r9 = function(a0) { // Original name: encodeSsid
  689911:                 _fun15548: for(var _fun15548_ip = 0; ; ) switch(_fun15548_ip) {
  689912: case 0:
  689913:                     r2 = a0;
  689914:                     r1 = null;
  689915:                     if(!(r2 != r1)) { _fun15548_ip = 66; continue _fun15548 }
  689916: case 9:
  689917:                     r4 = r2.indexOf;
  689918:                     r3 = ',';
  689919:                     r3 = r4.bind(r2)(r3);
  689920:                     r0 = -1;
  689921:                     if(!(r3 === r0)) { _fun15548_ip = 35; continue _fun15548 }
  689922: case 33:
  689923:                     return r2;
  689924: case 35:
  689925:                     r5 = r2.replace;
  689926:                     r4 = ' ';
  689927:                     r3 = /,/g;
  689928:                     r3 = r5.bind(r2)(r3, r4);
  689929:                     return r3;
  689930: case 66:
  689931:                     return r2;
  689932:                 }
  689933:             };
  689934:             r6['encodeSsid'] = r9;
  689935:             r6['supportsDepth'] = r5;
  689936:             r5 = function(a0, a1, a2) { // Original name: useCameraDevice, environment: r4
  689937:                 r7 = a0;
  689938:                 var _closure1_slot0 = r7;
  689939:                 r6 = a1;
  689940:                 var _closure1_slot1 = r6;
  689941:                 r5 = a2;
  689942:                 var _closure1_slot2 = r5;
  689943:                 r3 = _closure0_slot19;
  689944:                 r3 = r3.useCameraDevices;
  689945:                 r0 = undefined;
  689946:                 r8 = r3.bind(r0)();
  689947:                 var _closure1_slot3 = r8;
  689948:                 r4 = _closure0_slot7;
  689949:                 r3 = r4.useMemo;
  689950:                 r2 = new Array(4);
  689951:                 r2[0] = r8;
  689952:                 r2[1] = r7;
  689953:                 r2[2] = r6;
  689954:                 r2[3] = r5;
  689955:                 r1 = function() { // Environment: r1
  689956:                     r5 = _closure0_slot56;
  689957:                     r9 = _closure1_slot3;
  689958:                     r8 = _closure1_slot0;
  689959:                     r7 = _closure1_slot1;
  689960:                     r6 = _closure1_slot2;
  689961:                     r10 = 0;
  689962:                     r1 = r11[r5](r10, r9, r8, r7, r6);
  689963:                     return r1;
  689964:                 };
  689965:                 r1 = r3.bind(r4)(r1, r2);
  689966:                 return r1;
  689967:             };
  689968:             r6['useCameraDevice'] = r5;
  689969:             r5 = function(a0) { // Original name: MultiOptionSelector, environment: r4
  689970:                 _fun15552: for(var _fun15552_ip = 0; ; ) switch(_fun15552_ip) {
  689971: case 0:
  689972:                     r3 = a0;
  689973:                     r9 = r3.options;
  689974:                     r5 = r3.selected;
  689975:                     var _closure1_slot0 = r5;
  689976:                     r5 = r3.setSelected;
  689977:                     var _closure1_slot1 = r5;
  689978:                     r5 = r3.accentColor;
  689979:                     var _closure1_slot2 = r5;
  689980:                     r8 = r3.style;
  689981:                     r3 = r3.disabled;
  689982:                     var _closure1_slot3 = r3;
  689983:                     r5 = _closure0_slot23;
  689984:                     r5 = r5.jsx;
  689985:                     r4 = _closure0_slot8;
  689986:                     r4 = r4.View;
  689987:                     r0 = 1;
  689988:                     if(!r3) { _fun15552_ip = 91; continue _fun15552 }
  689989: case 81:
  689990:                     r0 = 0.5;
  689991: case 91:
  689992:                     r3 = {'style': null, 'children': null};
  689993:                     r7 = {'paddingVertical': 8, 'opacity': null};
  689994:                     r7[1] = r0;
  689995:                     r11 = r7;
  689996:                     r10 = r8;
  689997:                     r8 = copyDataProperties(r12, r11);
  689998:                     r3[0] = r7;
  689999:                     r8 = r9.filter;
  690000:                     r7 = function(a0) { // Environment: r6
  690001:                         _fun26254: for(var _fun26254_ip = 0; ; ) switch(_fun26254_ip) {
  690002: case 0:
  690003:                             r3 = _closure1_slot3;
  690004:                             r0 = !r3;
  690005:                             if(!r3) { _fun26254_ip = 29; continue _fun26254 }
  690006: case 13:
  690007:                             r3 = a0;
  690008:                             r3 = r3.label;
  690009:                             r2 = _closure1_slot0;
  690010:                             r0 = r3 === r2;
  690011: case 29:
  690012:                             return r0;
  690013:                         }
  690014:                     };
  690015:                     r8 = r8.bind(r9)(r7);
  690016:                     r7 = r8.map;
  690017:                     r6 = function(a0) { // Environment: r6
  690018:                         _fun26255: for(var _fun26255_ip = 0; ; ) switch(_fun26255_ip) {
  690019: case 0:
  690020:                             r1 = a0;
  690021:                             var _closure2_slot0 = r1;
  690022:                             r11 = _closure0_slot23;
  690023:                             r4 = r11.jsx;
  690024:                             r10 = _closure0_slot8;
  690025:                             r3 = r10.TouchableOpacity;
  690026:                             r2 = {'disabled': null, 'style': null, 'onPress': null, 'children': null};
  690027:                             r7 = _closure1_slot3;
  690028:                             r2[0] = r7;
  690029:                             r15 = _closure1_slot0;
  690030:                             r7 = r1.label;
  690031:                             if(!(r15 !== r7)) { _fun26255_ip = 77; continue _fun26255 }
  690032: case 61:
  690033:                             r7 = _closure0_slot10;
  690034:                             r7 = r7.default;
  690035:                             r9 = r7.white;
  690036:                             _fun26255_ip = 81; continue _fun26255;
  690037: case 77:
  690038:                             r9 = _closure1_slot2;
  690039: case 81:
  690040:                             r7 = {'backgroundColor': null, 'borderColor': null, 'borderWidth': 1, 'borderRadius': 5, 'paddingVertical': 10, 'paddingHorizontal': 15, 'marginVertical': 5};
  690041:                             r7[0] = r9;
  690042:                             r13 = _closure1_slot2;
  690043:                             r7[1] = r13;
  690044:                             r2[1] = r7;
  690045:                             r6 = function() { // Original name: onPress, environment: r6
  690046:                                 r2 = _closure1_slot1;
  690047:                                 r1 = _closure2_slot0;
  690048:                                 r1 = r1.label;
  690049:                                 r0 = undefined;
  690050:                                 r1 = r2.bind(r0)(r1);
  690051:                                 return r1;
  690052:                             };
  690053:                             r2[2] = r6;
  690054:                             r7 = r11.jsxs;
  690055:                             r6 = r10.View;
  690056:                             r12 = r11.jsx;
  690057:                             r9 = r10.Text;
  690058:                             r14 = {'fontFamily': null, 'fontSize': 18, 'marginBottom': 5, 'color': null};
  690059:                             r5 = _closure0_slot10;
  690060:                             r8 = r5.default;
  690061:                             r8 = r8.boldFont;
  690062:                             r14[0] = r8;
  690063:                             r8 = r1.label;
  690064:                             r16 = r13;
  690065:                             if(!(r15 === r8)) { _fun26255_ip = 186; continue _fun26255 }
  690066: case 176:
  690067:                             r8 = r5.default;
  690068:                             r16 = r8.white;
  690069: case 186:
  690070:                             r8 = {'style': null, 'children': null};
  690071:                             r14[3] = r16;
  690072:                             r8[0] = r14;
  690073:                             r14 = r1.label;
  690074:                             r8[1] = r14;
  690075:                             r0 = undefined;
  690076:                             r9 = r12.bind(r0)(r9, r8);
  690077:                             r8 = new Array(2);
  690078:                             r8[0] = r9;
  690079:                             r9 = r1.description;
  690080:                             if(!r9) { _fun26255_ip = 315; continue _fun26255 }
  690081: case 233:
  690082:                             r11 = r11.jsx;
  690083:                             r10 = r10.Text;
  690084:                             r12 = {'fontFamily': null, 'fontSize': 15, 'color': null};
  690085:                             r14 = r5.default;
  690086:                             r14 = r14.regularFont;
  690087:                             r12[0] = r14;
  690088:                             r14 = r1.label;
  690089:                             if(!(r15 === r14)) { _fun26255_ip = 286; continue _fun26255 }
  690090: case 276:
  690091:                             r5 = r5.default;
  690092:                             r13 = r5.white;
  690093: case 286:
  690094:                             r5 = {'style': null, 'children': null};
  690095:                             r12[2] = r13;
  690096:                             r5[0] = r12;
  690097:                             r12 = r1.description;
  690098:                             r5[1] = r12;
  690099:                             r9 = r11.bind(r0)(r10, r5);
  690100: case 315:
  690101:                             r5 = {'children': null};
  690102:                             r8[1] = r9;
  690103:                             r5[0] = r8;
  690104:                             r5 = r7.bind(r0)(r6, r5);
  690105:                             r2[3] = r5;
  690106:                             r1 = r1.label;
  690107:                             r1 = r4.bind(r0)(r3, r2, r1);
  690108:                             return r1;
  690109:                         }
  690110:                     };
  690111:                     r6 = r7.bind(r8)(r6);
  690112:                     r3[1] = r6;
  690113:                     r2 = undefined;
  690114:                     r3 = r5.bind(r2)(r4, r3);
  690115:                     return r3;
  690116:                 }
  690117:             };
  690118:             r6['MultiOptionSelector'] = r5;
  690119:             r5 = function(a0) { // Original name: ParamSlider, environment: r4
  690120:                 _fun15553: for(var _fun15553_ip = 0; ; ) switch(_fun15553_ip) {
  690121: case 0:
  690122:                     r6 = a0;
  690123:                     r28 = r6.label;
  690124:                     var _closure1_slot0 = r28;
  690125:                     r14 = r6.value;
  690126:                     var _closure1_slot1 = r14;
  690127:                     r33 = r6.defaultValue;
  690128:                     var _closure1_slot2 = r33;
  690129:                     r19 = r6.min;
  690130:                     var _closure1_slot3 = r19;
  690131:                     r23 = r6.max;
  690132:                     var _closure1_slot4 = r23;
  690133:                     r22 = r6.step;
  690134:                     var _closure1_slot5 = r22;
  690135:                     r29 = r6.decimals;
  690136:                     var _closure1_slot6 = r29;
  690137:                     r13 = r6.description;
  690138:                     r18 = r6.onValueChange;
  690139:                     var _closure1_slot7 = r18;
  690140:                     r17 = r6.accentColor;
  690141:                     r5 = r6.style;
  690142:                     r24 = r6.disabled;
  690143:                     r2 = undefined;
  690144:                     var _closure1_slot8 = r2;
  690145:                     r6 = global;
  690146:                     r8 = r6.Math;
  690147:                     r7 = r8.min;
  690148:                     r10 = r6.Math;
  690149:                     r9 = r10.max;
  690150:                     r11 = r6.parseFloat;
  690151:                     r6 = r14.toFixed;
  690152:                     r6 = r6.bind(r14)(r29);
  690153:                     r6 = r11.bind(r2)(r6);
  690154:                     r6 = r9.bind(r10)(r19, r6);
  690155:                     r20 = r7.bind(r8)(r23, r6);
  690156:                     _closure1_slot1 = r20;
  690157:                     r9 = _closure0_slot7;
  690158:                     r6 = r9.useState;
  690159:                     r3 = false;
  690160:                     r7 = r6.bind(r9)(r3);
  690161:                     r8 = r7;
  690162:                     r6 = r8[Symbol.iterator];
  690163:                     r8 = r6().next;
  690164:                     r7 = r8;
  690165:                     r7 = r7().value;
  690166:                     r10 = r6;
  690167:                     r3 = r10 === r2;
  690168:                     r21 = undefined;
  690169:                     if(r3) { _fun15553_ip = 217; continue _fun15553 }
  690170: case 214:
  690171:                     r21 = r7;
  690172: case 217:
  690173:                     r7 = undefined;
  690174:                     if(r3) { _fun15553_ip = 247; continue _fun15553 }
  690175: case 222:
  690176:                     r8 = r8().value;
  690177:                     r10 = r6;
  690178:                     r4 = r10 === r2;
  690179:                     r7 = undefined;
  690180:                     r3 = r4;
  690181:                     if(r4) { _fun15553_ip = 247; continue _fun15553 }
  690182: case 241:
  690183:                     r7 = r8;
  690184:                     r3 = r4;
  690185: case 247:
  690186:                     _closure1_slot8 = r7;
  690187:                     if(r3) { _fun15553_ip = 257; continue _fun15553 }
  690188: case 254:
  690189:                     r6.return();
  690190: case 257:
  690191:                     r8 = r9.useEffect;
  690192:                     r7 = new Array(2);
  690193:                     r7[0] = r19;
  690194:                     r7[1] = r23;
  690195:                     r6 = function() { // Environment: r34
  690196:                         r5 = _closure1_slot8;
  690197:                         r2 = false;
  690198:                         r1 = undefined;
  690199:                         r5 = r5.bind(r1)(r2);
  690200:                         r5 = global;
  690201:                         r5 = r5.setTimeout;
  690202:                         r0 = 50;
  690203:                         r4 = function() { // Environment: r4
  690204:                             r2 = _closure1_slot8;
  690205:                             r0 = true;
  690206:                             r1 = undefined;
  690207:                             r2 = r2.bind(r1)(r0);
  690208:                             return r2;
  690209:                         };
  690210:                         r4 = r5.bind(r1)(r4, r0);
  690211:                         var _closure2_slot0 = r4;
  690212:                         r3 = function() { // Environment: r3
  690213:                             r1 = global;
  690214:                             r2 = r1.clearTimeout;
  690215:                             r1 = _closure2_slot0;
  690216:                             r0 = undefined;
  690217:                             r1 = r2.bind(r0)(r1);
  690218:                             return r1;
  690219:                         };
  690220:                         return r3;
  690221:                     };
  690222:                     r6 = r8.bind(r9)(r6, r7);
  690223:                     r11 = _closure0_slot23;
  690224:                     r7 = r11.jsxs;
  690225:                     r10 = _closure0_slot8;
  690226:                     r6 = r10.View;
  690227:                     r8 = {};
  690228:                     r40 = r8;
  690229:                     r39 = r5;
  690230:                     r5 = copyDataProperties(r41, r40);
  690231:                     r0 = 1;
  690232:                     if(!r24) { _fun15553_ip = 331; continue _fun15553 }
  690233: case 321:
  690234:                     r0 = 0.5;
  690235: case 331:
  690236:                     r5 = {'style': null, 'children': null};
  690237:                     r8['opacity'] = r0;
  690238:                     r5[0] = r8;
  690239:                     r16 = r11.jsxs;
  690240:                     r14 = r10.View;
  690241:                     r8 = {'style': null, 'children': null};
  690242:                     r9 = {'flexDirection': 'row', 'alignItems': 'center', 'justifyContent': 'space-between'};
  690243:                     r8[0] = r9;
  690244:                     r26 = r11.jsxs;
  690245:                     r25 = r10.Text;
  690246:                     r9 = {'style': null, 'children': null};
  690247:                     r27 = {'fontFamily': null, 'fontSize': 17, 'color': null, 'flexShrink': 1};
  690248:                     r15 = _closure0_slot10;
  690249:                     r30 = r15.default;
  690250:                     r30 = r30.boldFont;
  690251:                     r27[0] = r30;
  690252:                     r30 = r15.default;
  690253:                     r30 = r30.grey3;
  690254:                     r27[2] = r30;
  690255:                     r9[0] = r27;
  690256:                     r27 = new Array(3);
  690257:                     r27[0] = r28;
  690258:                     r28 = ': ';
  690259:                     r27[1] = r28;
  690260:                     r28 = r20.toFixed;
  690261:                     r28 = r28.bind(r20)(r29);
  690262:                     r27[2] = r28;
  690263:                     r9[1] = r27;
  690264:                     r9 = r26.bind(r2)(r25, r9);
  690265:                     r25 = new Array(2);
  690266:                     r25[0] = r9;
  690267:                     r28 = r11.jsxs;
  690268:                     r27 = r10.View;
  690269:                     r26 = {'style': null, 'children': null};
  690270:                     r9 = {'flexDirection': 'row', 'alignItems': 'center', 'marginLeft': 10};
  690271:                     r26[0] = r9;
  690272:                     r9 = null;
  690273:                     r30 = r33 != r9;
  690274:                     if(!r30) { _fun15553_ip = 654; continue _fun15553 }
  690275: case 530:
  690276:                     r32 = r11.jsx;
  690277:                     r31 = r10.TouchableOpacity;
  690278:                     r29 = {'disabled': null, 'onPress': null, 'hitSlop': null, 'style': null, 'children': null};
  690279:                     r29[0] = r24;
  690280:                     r35 = function() { // Original name: onPress, environment: r34
  690281:                         r0 = _closure0_slot8;
  690282:                         r4 = r0.Alert;
  690283:                         r3 = r4.alert;
  690284:                         r8 = _closure1_slot0;
  690285:                         r2 = _closure1_slot2;
  690286:                         r1 = r2.toFixed;
  690287:                         r0 = _closure1_slot6;
  690288:                         r10 = r1.bind(r2)(r0);
  690289:                         r0 = global;
  690290:                         r0 = r0.HermesInternal;
  690291:                         r6 = r0.concat;
  690292:                         r9 = '?';
  690293:                         r11 = ' to ';
  690294:                         r13 = 'Reset ';
  690295:                         r12 = r8;
  690296:                         r2 = r14[r6](r13, r12, r11, r10, r9);
  690297:                         r1 = new Array(2);
  690298:                         r0 = {'text': 'Cancel', 'style': 'cancel'};
  690299:                         r1[0] = r0;
  690300:                         r0 = {'text': 'Reset', 'onPress': null};
  690301:                         r5 = function() { // Original name: onPress, environment: r5
  690302:                             r2 = _closure1_slot7;
  690303:                             r1 = _closure1_slot2;
  690304:                             r0 = undefined;
  690305:                             r1 = r2.bind(r0)(r1);
  690306:                             return r1;
  690307:                         };
  690308:                         r0[1] = r5;
  690309:                         r1[1] = r0;
  690310:                         r0 = 'Reset to Default';
  690311:                         r0 = r3.bind(r4)(r0, r2, r1);
  690312:                         return r0;
  690313:                     };
  690314:                     r29[1] = r35;
  690315:                     r35 = {'top': 10, 'bottom': 10, 'left': 10, 'right': 10};
  690316:                     r29[2] = r35;
  690317:                     r35 = {'marginRight': 8};
  690318:                     r29[3] = r35;
  690319:                     r36 = r11.jsx;
  690320:                     r35 = _closure0_slot1;
  690321:                     r35 = r35.default;
  690322:                     if(!(r20 !== r33)) { _fun15553_ip = 613; continue _fun15553 }
  690323: case 601:
  690324:                     r33 = r15.default;
  690325:                     r37 = r33.grey3;
  690326:                     _fun15553_ip = 624; continue _fun15553;
  690327: case 613:
  690328:                     r33 = r15.default;
  690329:                     r37 = r33.grey5;
  690330: case 624:
  690331:                     r33 = {'name': 'refresh', 'size': 20, 'color': null};
  690332:                     r33[2] = r37;
  690333:                     r33 = r36.bind(r2)(r35, r33);
  690334:                     r29[4] = r33;
  690335:                     r30 = r32.bind(r2)(r31, r29);
  690336: case 654:
  690337:                     r29 = new Array(3);
  690338:                     r29[0] = r30;
  690339:                     r32 = r11.jsx;
  690340:                     r31 = r10.TouchableOpacity;
  690341:                     r30 = {'disabled': null, 'onPress': null, 'hitSlop': null, 'children': null};
  690342:                     r30[0] = r24;
  690343:                     r33 = function() { // Original name: onPress, environment: r34
  690344:                         r2 = _closure1_slot7;
  690345:                         r4 = _closure1_slot1;
  690346:                         r3 = _closure1_slot5;
  690347:                         r11 = r4 - r3;
  690348:                         r9 = global;
  690349:                         r5 = r9.Math;
  690350:                         r4 = r5.min;
  690351:                         r3 = _closure1_slot4;
  690352:                         r8 = r9.Math;
  690353:                         r7 = r8.max;
  690354:                         r6 = _closure1_slot3;
  690355:                         r9 = r9.parseFloat;
  690356:                         r10 = r11.toFixed;
  690357:                         r1 = _closure1_slot6;
  690358:                         r1 = r10.bind(r11)(r1);
  690359:                         r0 = undefined;
  690360:                         r1 = r9.bind(r0)(r1);
  690361:                         r1 = r7.bind(r8)(r6, r1);
  690362:                         r1 = r4.bind(r5)(r3, r1);
  690363:                         r1 = r2.bind(r0)(r1);
  690364:                         return r1;
  690365:                     };
  690366:                     r30[1] = r33;
  690367:                     r33 = {'top': 10, 'bottom': 10, 'left': 10, 'right': 10};
  690368:                     r30[2] = r33;
  690369:                     r37 = r11.jsx;
  690370:                     r33 = _closure0_slot1;
  690371:                     r36 = r33.default;
  690372:                     if(!(!(r20 <= r19))) { _fun15553_ip = 735; continue _fun15553 }
  690373: case 723:
  690374:                     r35 = r15.default;
  690375:                     r38 = r35.grey3;
  690376:                     _fun15553_ip = 746; continue _fun15553;
  690377: case 735:
  690378:                     r35 = r15.default;
  690379:                     r38 = r35.grey5;
  690380: case 746:
  690381:                     r35 = {'name': 'remove-circle', 'size': 24, 'color': null};
  690382:                     r35[2] = r38;
  690383:                     r35 = r37.bind(r2)(r36, r35);
  690384:                     r30[3] = r35;
  690385:                     r30 = r32.bind(r2)(r31, r30);
  690386:                     r29[1] = r30;
  690387:                     r32 = r11.jsx;
  690388:                     r31 = r10.TouchableOpacity;
  690389:                     r30 = {'disabled': null, 'onPress': null, 'hitSlop': null, 'style': null, 'children': null};
  690390:                     r30[0] = r24;
  690391:                     r34 = function() { // Original name: onPress, environment: r34
  690392:                         r2 = _closure1_slot7;
  690393:                         r4 = _closure1_slot1;
  690394:                         r3 = _closure1_slot5;
  690395:                         r11 = r4 + r3;
  690396:                         r9 = global;
  690397:                         r5 = r9.Math;
  690398:                         r4 = r5.min;
  690399:                         r3 = _closure1_slot4;
  690400:                         r8 = r9.Math;
  690401:                         r7 = r8.max;
  690402:                         r6 = _closure1_slot3;
  690403:                         r9 = r9.parseFloat;
  690404:                         r10 = r11.toFixed;
  690405:                         r1 = _closure1_slot6;
  690406:                         r1 = r10.bind(r11)(r1);
  690407:                         r0 = undefined;
  690408:                         r1 = r9.bind(r0)(r1);
  690409:                         r1 = r7.bind(r8)(r6, r1);
  690410:                         r1 = r4.bind(r5)(r3, r1);
  690411:                         r1 = r2.bind(r0)(r1);
  690412:                         return r1;
  690413:                     };
  690414:                     r30[1] = r34;
  690415:                     r34 = {'top': 10, 'bottom': 10, 'left': 10, 'right': 10};
  690416:                     r30[2] = r34;
  690417:                     r34 = {'marginLeft': 8};
  690418:                     r30[3] = r34;
  690419:                     r35 = r11.jsx;
  690420:                     r34 = r33.default;
  690421:                     if(!(!(r20 >= r23))) { _fun15553_ip = 859; continue _fun15553 }
  690422: case 847:
  690423:                     r33 = r15.default;
  690424:                     r36 = r33.grey3;
  690425:                     _fun15553_ip = 870; continue _fun15553;
  690426: case 859:
  690427:                     r33 = r15.default;
  690428:                     r36 = r33.grey5;
  690429: case 870:
  690430:                     r33 = {'name': 'add-circle', 'size': 24, 'color': null};
  690431:                     r33[2] = r36;
  690432:                     r33 = r35.bind(r2)(r34, r33);
  690433:                     r30[4] = r33;
  690434:                     r30 = r32.bind(r2)(r31, r30);
  690435:                     r29[2] = r30;
  690436:                     r26[1] = r29;
  690437:                     r26 = r28.bind(r2)(r27, r26);
  690438:                     r25[1] = r26;
  690439:                     r8[1] = r25;
  690440:                     r14 = r16.bind(r2)(r14, r8);
  690441:                     r8 = new Array(3);
  690442:                     r8[0] = r14;
  690443:                     r16 = r11.jsx;
  690444:                     r12 = _closure0_slot2;
  690445:                     r14 = r12.default;
  690446:                     r12 = {'disabled': null, 'style': null, 'minimumValue': null, 'maximumValue': null, 'step': null, 'value': null, 'onSlidingComplete': null, 'minimumTrackTintColor': null, 'maximumTrackTintColor': null};
  690447:                     r12[0] = r24;
  690448:                     r24 = {'height': 40};
  690449:                     r12[1] = r24;
  690450:                     r12[2] = r19;
  690451:                     r12[3] = r23;
  690452:                     r12[4] = r22;
  690453:                     if(!r21) { _fun15553_ip = 992; continue _fun15553 }
  690454: case 989:
  690455:                     r19 = r20;
  690456: case 992:
  690457:                     r12[5] = r19;
  690458:                     r12[6] = r18;
  690459:                     r12[7] = r17;
  690460:                     r17 = r15.default;
  690461:                     r17 = r17.grey5;
  690462:                     r12[8] = r17;
  690463:                     r12 = r16.bind(r2)(r14, r12);
  690464:                     r8[1] = r12;
  690465:                     r9 = null;
  690466:                     if(!r13) { _fun15553_ip = 1102; continue _fun15553 }
  690467: case 1034:
  690468:                     r12 = r11.jsx;
  690469:                     r11 = r10.Text;
  690470:                     r10 = {'style': null, 'children': null};
  690471:                     r14 = {'fontSize': 13, 'color': null, 'fontFamily': null, 'lineHeight': 18};
  690472:                     r16 = r15.default;
  690473:                     r16 = r16.grey3;
  690474:                     r14[1] = r16;
  690475:                     r15 = r15.default;
  690476:                     r15 = r15.regularFont;
  690477:                     r14[2] = r15;
  690478:                     r10[0] = r14;
  690479:                     r10[1] = r13;
  690480:                     r9 = r12.bind(r2)(r11, r10);
  690481: case 1102:
  690482:                     r8[2] = r9;
  690483:                     r5[1] = r8;
  690484:                     r5 = r7.bind(r2)(r6, r5);
  690485:                     return r5;
  690486:                 }
  690487:             };
  690488:             r6['ParamSlider'] = r5;
  690489:             r5 = r7[r0];
  690490:             r9 = r8.bind(r1)(r5);
  690491:             if(!r9) { _fun1860_ip = 1059; continue _fun1860 }
  690492: case 1048:
  690493:             r6 = r9.__esModule;
  690494:             r5 = r9;
  690495:             if(r6) { _fun1860_ip = 1072; continue _fun1860 }
  690496: case 1059:
  690497:             r6 = {'default': null};
  690498:             r6[0] = r9;
  690499:             r5 = r6;
  690500: case 1072:
  690501:             var _closure0_slot0 = r5;
  690502:             r5 = r7[r1];
  690503:             r9 = r8.bind(r1)(r5);
  690504:             if(!r9) { _fun1860_ip = 1099; continue _fun1860 }
  690505: case 1088:
  690506:             r6 = r9.__esModule;
  690507:             r5 = r9;
  690508:             if(r6) { _fun1860_ip = 1112; continue _fun1860 }
  690509: case 1099:
  690510:             r6 = {'default': null};
  690511:             r6[0] = r9;
  690512:             r5 = r6;
  690513: case 1112:
  690514:             var _closure0_slot1 = r5;
  690515:             r5 = r7[r2];
  690516:             r9 = r8.bind(r1)(r5);
  690517:             if(!r9) { _fun1860_ip = 1139; continue _fun1860 }
  690518: case 1128:
  690519:             r6 = r9.__esModule;
  690520:             r5 = r9;
  690521:             if(r6) { _fun1860_ip = 1152; continue _fun1860 }
  690522: case 1139:
  690523:             r6 = {'default': null};
  690524:             r6[0] = r9;
  690525:             r5 = r6;
  690526: case 1152:
  690527:             var _closure0_slot2 = r5;
  690528:             r5 = r7[r3];
  690529:             r5 = r8.bind(r1)(r5);
  690530:             var _closure0_slot3 = r5;
  690531:             r5 = r7[r4];
  690532:             r9 = r8.bind(r1)(r5);
  690533:             var _closure0_slot0 = r9;
  690534:             var _closure0_slot1 = r1;
  690535:             if(!r9) { _fun1860_ip = 1203; continue _fun1860 }
  690536: case 1192:
  690537:             r6 = r9.__esModule;
  690538:             r5 = r9;
  690539:             if(r6) { _fun1860_ip = 1252; continue _fun1860 }
  690540: case 1203:
  690541:             r6 = {};
  690542:             _closure0_slot1 = r6;
  690543:             if(!r9) { _fun1860_ip = 1243; continue _fun1860 }
  690544: case 1212:
  690545:             r12 = r3.Object;
  690546:             r11 = r12.keys;
  690547:             r12 = r11.bind(r12)(r9);
  690548:             r11 = r12.forEach;
  690549:             r10 = function(a0) { // Environment: r10
  690550:                 _fun26216: for(var _fun26216_ip = 0; ; ) switch(_fun26216_ip) {
  690551: case 0:
  690552:                     r5 = a0;
  690553:                     var _closure1_slot0 = r5;
  690554:                     r1 = 'default';
  690555:                     if(!(r5 !== r1)) { _fun26216_ip = 96; continue _fun26216 }
  690556: case 18:
  690557:                     r3 = global;
  690558:                     r6 = r3.Object;
  690559:                     r4 = r6.getOwnPropertyDescriptor;
  690560:                     r1 = _closure0_slot0;
  690561:                     r1 = r4.bind(r6)(r1, r5);
  690562:                     r4 = r3.Object;
  690563:                     r3 = r4.defineProperty;
  690564:                     r2 = _closure0_slot1;
  690565:                     r6 = r1.get;
  690566:                     if(r6) { _fun26216_ip = 85; continue _fun26216 }
  690567: case 67:
  690568:                     r6 = {'enumerable': true, 'get': null};
  690569:                     r7 = function() { // Original name: get, environment: r7
  690570:                         r1 = _closure0_slot0;
  690571:                         r0 = _closure1_slot0;
  690572:                         r0 = r1[r0];
  690573:                         return r0;
  690574:                     };
  690575:                     r6[1] = r7;
  690576:                     r1 = r6;
  690577: case 85:
  690578:                     r1 = r3.bind(r4)(r2, r5, r1);
  690579:                     r0 = undefined;
  690580:                     return r0;
  690581: case 96:
  690582:                     r0 = undefined;
  690583:                     return r0;
  690584:                 }
  690585:             };
  690586:             r10 = r11.bind(r12)(r10);
  690587: case 1243:
  690588:             r6['default'] = r9;
  690589:             r5 = r6;
  690590: case 1252:
  690591:             var _closure0_slot4 = r5;
  690592:             r5 = r7[r5];
  690593:             r9 = r8.bind(r1)(r5);
  690594:             var _closure0_slot0 = r9;
  690595:             var _closure0_slot1 = r1;
  690596:             if(!r9) { _fun1860_ip = 1290; continue _fun1860 }
  690597: case 1279:
  690598:             r6 = r9.__esModule;
  690599:             r5 = r9;
  690600:             if(r6) { _fun1860_ip = 1339; continue _fun1860 }
  690601: case 1290:
  690602:             r6 = {};
  690603:             _closure0_slot1 = r6;
  690604:             if(!r9) { _fun1860_ip = 1330; continue _fun1860 }
  690605: case 1299:
  690606:             r12 = r3.Object;
  690607:             r11 = r12.keys;
  690608:             r12 = r11.bind(r12)(r9);
  690609:             r11 = r12.forEach;
  690610:             r10 = /* fn#26216 already emitted */;
  690611:             r10 = r11.bind(r12)(r10);
  690612: case 1330:
  690613:             r6['default'] = r9;
  690614:             r5 = r6;
  690615: case 1339:
  690616:             var _closure0_slot5 = r5;
  690617:             r5 = r7[r6];
  690618:             r9 = r8.bind(r1)(r5);
  690619:             var _closure0_slot0 = r9;
  690620:             var _closure0_slot1 = r1;
  690621:             if(!r9) { _fun1860_ip = 1377; continue _fun1860 }
  690622: case 1366:
  690623:             r6 = r9.__esModule;
  690624:             r5 = r9;
  690625:             if(r6) { _fun1860_ip = 1426; continue _fun1860 }
  690626: case 1377:
  690627:             r6 = {};
  690628:             _closure0_slot1 = r6;
  690629:             if(!r9) { _fun1860_ip = 1417; continue _fun1860 }
  690630: case 1386:
  690631:             r12 = r3.Object;
  690632:             r11 = r12.keys;
  690633:             r12 = r11.bind(r12)(r9);
  690634:             r11 = r12.forEach;
  690635:             r10 = /* fn#26216 already emitted */;
  690636:             r10 = r11.bind(r12)(r10);
  690637: case 1417:
  690638:             r6['default'] = r9;
  690639:             r5 = r6;
  690640: case 1426:
  690641:             var _closure0_slot6 = r5;
  690642:             r5 = r7[r7];
  690643:             r9 = r8.bind(r1)(r5);
  690644:             var _closure0_slot0 = r9;
  690645:             var _closure0_slot1 = r1;
  690646:             if(!r9) { _fun1860_ip = 1464; continue _fun1860 }
  690647: case 1453:
  690648:             r6 = r9.__esModule;
  690649:             r5 = r9;
  690650:             if(r6) { _fun1860_ip = 1513; continue _fun1860 }
~~~

### Settings renderer closure environment

- Pseudo-source positions: 1,181,634–1,181,755
- Purpose: Parent Settings renderer and captured closure values.
- Nearby function markers: onPress (line 1181219); get (line 1181278); get (line 1181290); get (line 1181300); get (line 1181310); get (line 1181320); get (line 1181392); RenderSectionInternal (line 1181634)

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

### Start Recording on Boot toggle handler

- Pseudo-source positions: 1,186,610–1,186,735
- Purpose: Persists recordOnBoot, removes the marker when disabled, and invokes a captured callback on the enabled path.
- Nearby function markers: setValue (line 1186272); setValue (line 1186337); setSelected (line 1186403); setValue (line 1186503); setValue (line 1186540); setValue (line 1186591); ?anon_0_setValue (line 1186597); ?anon_0_setValue (line 1186603)

~~~text
 1186610: case 20:
 1186611:                                     r0 = arguments[1];
 1186612:                                     r3 = a0;
 1186613:                                     r5 = r2;
 1186614:                                     r6 = 3;
 1186615:                                     if(!(r5 !== r6)) { _fun37880_ip = 348; continue _fun37880 }
 1186616: case 39: // try_start_0
 1186617:                                     r2 = r4;
 1186618:                                     _closure2_slot2 = r4;
 1186619:                                     r7 = _closure2_slot3;
 1186620:                                     r5 = 0;
 1186621:                                     if(!(r5 !== r7)) { _fun37880_ip = 98; continue _fun37880 }
 1186622: case 56:
 1186623:                                     r5 = 1;
 1186624:                                     if(!(r3 !== r5)) { _fun37880_ip = 89; continue _fun37880 }
 1186625: case 63:
 1186626:                                     if(!(r3 === r4)) { _fun37880_ip = 322; continue _fun37880 }
 1186627: case 70:
 1186628:                                     r2 = r6;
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
 1186656:                                     r11 = {'value': null, 'done': false};
 1186657:                                     r11[0] = r12;
 1186658:                                     return r11;
 1186659: case 179: // try_start_2
 1186660:                                     r10 = r10.getActiveStudy;
 1186661:                                     r15 = _closure1_slot4;
 1186662:                                     r11 = r10.bind(r7)(r15);
 1186663:                                     r12 = null;
 1186664:                                     r13 = r11 == r12;
 1186665:                                     r10 = undefined;
 1186666:                                     if(r13) { _fun37880_ip = 210; continue _fun37880 }
 1186667: case 205:
 1186668:                                     r10 = r11.type;
 1186669: case 210:
 1186670:                                     var _closure2_slot1 = r10;
 1186671:                                     if(!(r10 == r12)) { _fun37880_ip = 226; continue _fun37880 }
 1186672: case 218:
 1186673:                                     r10 = 'free';
 1186674:                                     _closure2_slot1 = r10;
 1186675: case 226:
 1186676:                                     r11 = _closure2_slot1;
 1186677:                                     r10 = _closure1_slot8;
 1186678:                                     if(!(r10 == r12)) { _fun37880_ip = 313; continue _fun37880 }
 1186679: case 238:
 1186680:                                     r10 = 'pro';
 1186681:                                     if(!(r11 !== r10)) { _fun37880_ip = 313; continue _fun37880 }
 1186682: case 246:
 1186683:                                     r10 = 'ultimate';
 1186684:                                     if(!(r11 !== r10)) { _fun37880_ip = 313; continue _fun37880 }
 1186685: case 254:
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
 1186724:                                     if(!(r3 !== r5)) { _fun37880_ip = 379; continue _fun37880 }
 1186725: case 355:
 1186726:                                     if(!(r3 !== r4)) { _fun37880_ip = 367; continue _fun37880 }
 1186727: case 359:
 1186728:                                     r3 = {'value': undefined, 'done': true};
 1186729:                                     return r3;
 1186730: case 367:
 1186731:                                     r3 = {'value': null, 'done': true};
 1186732:                                     r3[0] = r0;
 1186733:                                     return r3;
 1186734: case 379:
 1186735:                                     throw r0;
~~~

### Boot marker path construction

- Pseudo-source positions: 1,187,025–1,187,085
- Purpose: Constructs the DocumentDirectory/boot marker path.
- Nearby function markers: ?anon_0_setValue (line 1186597); ?anon_0_setValue (line 1186603); setValue (line 1186777); setValue (line 1186807); setValue (line 1186835); setValue (line 1186875); setValue (line 1186926); setValue (line 1186997)

~~~text
 1187025:             r11 = r9[r32];
 1187026:             r11 = r10.bind(r1)(r11);
 1187027:             var _closure0_slot33 = r11;
 1187028:             r11 = r9[r33];
 1187029:             r11 = r10.bind(r1)(r11);
 1187030:             var _closure0_slot34 = r11;
 1187031:             r11 = r9[r34];
 1187032:             r11 = r10.bind(r1)(r11);
 1187033:             var _closure0_slot35 = r11;
 1187034:             r11 = r9[r35];
 1187035:             r11 = r10.bind(r1)(r11);
 1187036:             var _closure0_slot36 = r11;
 1187037:             r11 = r9[r36];
 1187038:             r11 = r10.bind(r1)(r11);
 1187039:             var _closure0_slot37 = r11;
 1187040:             r11 = r9[r37];
 1187041:             r11 = r10.bind(r1)(r11);
 1187042:             var _closure0_slot38 = r11;
 1187043:             r11 = r9[r38];
 1187044:             r11 = r10.bind(r1)(r11);
 1187045:             var _closure0_slot39 = r11;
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
 1187073:             r4[3] = r9;
 1187074:             r8 = r8.default;
 1187075:             r8 = r8.boldFont;
 1187076:             r4[4] = r8;
 1187077:             var _closure0_slot45 = r4;
 1187078:             r9 = r2.default;
 1187079:             r8 = r9.memo;
 1187080:             r4 = function(a0) { // Environment: r3
 1187081:                 _fun18727: for(var _fun18727_ip = 0; ; ) switch(_fun18727_ip) {
 1187082: case 0:
 1187083:                     r3 = a0;
 1187084:                     r7 = r3.accentColor;
 1187085:                     r9 = r3.navigation;
~~~

### LoggerScreen recording-state initialization

- Pseudo-source positions: 1,446,500–1,446,530
- Purpose: Identifies the first LoggerScreen state value, its clean initial value and its captured state value used by the autoStart consumer.
- Nearby function markers: AnnotationPanel (line 1446064); onPress (line 1446288); onScroll (line 1446347); onPressOut (line 1446378); onPressOut (line 1446414); LoggerScreen (line 1446436)

~~~text
 1446500:                     var _closure1_slot55 = r4;
 1446501:                     var _closure1_slot56 = r4;
 1446502:                     var _closure1_slot57 = r4;
 1446503:                     var _closure1_slot58 = r4;
 1446504:                     var _closure1_slot59 = r4;
 1446505:                     var _closure1_slot60 = r4;
 1446506:                     r49 = _closure0_slot11;
 1446507:                     r0 = r49.useState;
 1446508:                     r12 = false;
 1446509:                     r1 = r0.bind(r49)(r12);
 1446510:                     r2 = r1;
 1446511:                     r0 = r2[Symbol.iterator];
 1446512:                     r2 = r0().next;
 1446513:                     r1 = r2;
 1446514:                     r3 = r1().value;
 1446515:                     r1 = r0;
 1446516:                     r1 = r1 === r4;
 1446517:                     r26 = undefined;
 1446518:                     if(r1) { _fun21628_ip = 310; continue _fun21628 }
 1446519: case 307:
 1446520:                     r26 = r3;
 1446521: case 310:
 1446522:                     _closure1_slot1 = r26;
 1446523:                     r61 = undefined;
 1446524:                     if(r1) { _fun21628_ip = 344; continue _fun21628 }
 1446525: case 319:
 1446526:                     r3 = r2().value;
 1446527:                     r2 = r0;
 1446528:                     r2 = r2 === r4;
 1446529:                     r61 = undefined;
 1446530:                     r1 = r2;
~~~

### LoggerScreen autoStart action consumer

- Pseudo-source positions: 1,448,788–1,448,850
- Purpose: Reads and clears the shared action, handles start/stop idempotently against current recording state, and dispatches the toggle helper.
- Nearby function markers: ?anon_0_ (line 1448443); onRecordingFinished (line 1448474); onRecordingError (line 1448544); stopVideo (line 1448602); ?anon_0_stopVideo (line 1448608); ?anon_0_stopVideo (line 1448612); headerRight (line 1448730); onPress (line 1448744)

~~~text
 1448788:                             r2 = r3.setOptions;
 1448789:                             r1 = {'headerRight': undefined};
 1448790:                             r1 = r2.bind(r3)(r1);
 1448791:                             r0 = undefined;
 1448792:                             return r0;
 1448793:                         };
 1448794:                         return r0;
 1448795:                     };
 1448796:                     r9 = r63.bind(r49)(r9, r62);
 1448797:                     r9 = r31.bind(r4)(r9);
 1448798:                     r9 = r7.autoStart;
 1448799:                     r9 = r9.action;
 1448800:                     if(!(r9 != r27)) { _fun21628_ip = 2789; continue _fun21628 }
 1448801: case 2676:
 1448802:                     r9 = r7.autoStart;
 1448803:                     r31 = r9.action;
 1448804:                     r7 = r7.autoStart;
 1448805:                     r7['action'] = r27;
 1448806:                     r7 = 'start';
 1448807:                     r7 = r31 === r7;
 1448808:                     if(!r7) { _fun21628_ip = 2714; continue _fun21628 }
 1448809: case 2711:
 1448810:                     r7 = r26;
 1448811: case 2714:
 1448812:                     if(r7) { _fun21628_ip = 2734; continue _fun21628 }
 1448813: case 2717:
 1448814:                     r9 = 'stop';
 1448815:                     r9 = r31 === r9;
 1448816:                     if(!r9) { _fun21628_ip = 2731; continue _fun21628 }
 1448817: case 2728:
 1448818:                     r9 = !r26;
 1448819: case 2731:
 1448820:                     r7 = r9;
 1448821: case 2734:
 1448822:                     if(r7) { _fun21628_ip = 2789; continue _fun21628 }
 1448823: case 2737:
 1448824:                     r31 = _closure0_slot146;
 1448825:                     r69 = true;
 1448826:                     r74 = function() {
 1448827:                         r0 = undefined;
 1448828:                         return r0;
 1448829:                     };
 1448830:                     r80 = undefined;
 1448831:                     r79 = r26;
 1448832:                     r78 = r61;
 1448833:                     r77 = r2;
 1448834:                     r76 = r60;
 1448835:                     r75 = false;
 1448836:                     r73 = r57;
 1448837:                     r72 = r56;
 1448838:                     r71 = r54;
 1448839:                     r70 = r45;
 1448840:                     r68 = r52;
 1448841:                     r67 = r37;
 1448842:                     r66 = r59;
 1448843:                     r7 = r81[r31](r80, r79, r78, r77, r76, r75, r74, r73, r72, r71, r70, r69, r68, r67, r66);
 1448844: case 2789:
 1448845:                     r31 = r49.useEffect;
 1448846:                     r9 = new Array(2);
 1448847:                     r9[0] = r26;
 1448848:                     r9[1] = r2;
 1448849:                     r7 = function() { // Environment: r22
 1448850:                         _fun30407: for(var _fun30407_ip = 0; ; ) switch(_fun30407_ip) {
~~~

### toggleRecording start/end routing

- Pseudo-source positions: 1,440,280–1,440,320
- Purpose: Branches on the current recording-state argument and invokes the start or end helper slot.
- Nearby function markers: disconnectMqtt (line 1440037); keepAwakeOn (line 1440056); ?anon_0_keepAwakeOn (line 1440062); ?anon_0_keepAwakeOn (line 1440069); keepAwakeOff (line 1440172); toggleRecording (line 1440212); ?anon_0_toggleRecording (line 1440218); ?anon_0_toggleRecording (line 1440249)

~~~text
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
~~~

### toggleRecordingStart and runRecordingStart bindings

- Pseudo-source positions: 1,440,360–1,440,570
- Purpose: Names the start helper and follows its binding to runRecordingStart.
- Nearby function markers: disconnectMqtt (line 1440037); keepAwakeOn (line 1440056); ?anon_0_keepAwakeOn (line 1440062); ?anon_0_keepAwakeOn (line 1440069); keepAwakeOff (line 1440172); toggleRecording (line 1440212); ?anon_0_toggleRecording (line 1440218); ?anon_0_toggleRecording (line 1440249)

~~~text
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
~~~

### toggleRecordingEnd and end-helper binding

- Pseudo-source positions: 1,444,318–1,444,350
- Purpose: Names the LoggerScreen end helper; paired with the slot assignment near 1,444,835.
- Nearby function markers: splitRecording (line 1443883); ?anon_0_splitRecording (line 1443889); ?anon_0_splitRecording (line 1443898); getStreamHintBar (line 1444186); onPress (line 1444257); onPress (line 1444279)

~~~text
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
~~~

### toggleRecordingEnd closure-slot assignment

- Pseudo-source positions: 1,444,825–1,444,840
- Purpose: Shows the assignment of the completed toggleRecordingEnd function to the parent closure slot used by toggleRecording.
- Nearby function markers: ?anon_0_ (line 1444408); ?anon_0_ (line 1444412)

~~~text
 1444825:                             r15 = 'Generator functions may not be called on executing generators';
 1444826:                             r0 = throwTypeError(r16);
 1444827:                         }
 1444828:                     };
 1444829:                     return r1;
 1444830:                 };
 1444831:                 r1 = this;
 1444832:                 r2 = r3.bind(r0)(r2, r1, r4);
 1444833:                 return r2;
 1444834:             };
 1444835:             var _closure0_slot155 = r7;
 1444836:             r7 = async function(a0) { // Original name: clearEmptyAndroidWatchFiles, environment: r6
 1444837:                 r0 = undefined;
 1444838:                 r2 = undefined;
 1444839:                 r2 = arguments;
 1444840:                 r4 = r2;
~~~

## 2. Full-bundle boot-symbol census

These hits locate code and strings; they do not prove Android broadcast registration.

### setupRecordOnBoot — 3 source-line hit(s)

- Line 1173587; nearest markers: onChange (line 1173311); BaseBadge (line 1173345); onPress (line 1173359); sortOverlayPermissions (line 1173410); ?anon_2_sortOverlayPermissions (line 1173416); ?anon_2_sortOverlayPermissions (line 1173420); onPress (line 1173474); setupRecordOnBoot (line 1173587)
~~~text
 1173579:                     };
 1173580:                     return r1;
 1173581:                 };
 1173582:                 r1 = this;
 1173583:                 r2 = r3.bind(r0)(r2, r1, r4);
 1173584:                 return r2;
 1173585:             };
 1173586:             var _closure0_slot52 = r2;
 1173587:             r2 = async function(a0) { // Original name: setupRecordOnBoot, environment: r3
 1173588:                 r0 = undefined;
 1173589:                 r2 = undefined;
 1173590:                 r2 = arguments;
 1173591:                 r4 = r2;
 1173592:                 r3 = makeAsyncIterator;
 1173593:                 r2 = function* (a0) { // Original name: ?anon_0_setupRecordOnBoot, environment: r2
 1173594:                     r2 = a0;
 1173595:                     var _closure1_slot0 = r2;
 1173596:                     r0 = 0;
~~~

- Line 1173593; nearest markers: BaseBadge (line 1173345); onPress (line 1173359); sortOverlayPermissions (line 1173410); ?anon_2_sortOverlayPermissions (line 1173416); ?anon_2_sortOverlayPermissions (line 1173420); onPress (line 1173474); setupRecordOnBoot (line 1173587); ?anon_0_setupRecordOnBoot (line 1173593)
~~~text
 1173585:             };
 1173586:             var _closure0_slot52 = r2;
 1173587:             r2 = async function(a0) { // Original name: setupRecordOnBoot, environment: r3
 1173588:                 r0 = undefined;
 1173589:                 r2 = undefined;
 1173590:                 r2 = arguments;
 1173591:                 r4 = r2;
 1173592:                 r3 = makeAsyncIterator;
 1173593:                 r2 = function* (a0) { // Original name: ?anon_0_setupRecordOnBoot, environment: r2
 1173594:                     r2 = a0;
 1173595:                     var _closure1_slot0 = r2;
 1173596:                     r0 = 0;
 1173597:                     var _closure1_slot3 = r0;
 1173598:                     var _closure1_slot4 = r0;
 1173599:                     r1 = function* (a0) { // Original name: ?anon_0_setupRecordOnBoot, environment: r1
 1173600:                         _fun35280: for(var _fun35280_ip = 0; ; ) switch(_fun35280_ip) {
 1173601: case 0:
 1173602:                             r0 = _closure1_slot4;
~~~

- Line 1173599; nearest markers: onPress (line 1173359); sortOverlayPermissions (line 1173410); ?anon_2_sortOverlayPermissions (line 1173416); ?anon_2_sortOverlayPermissions (line 1173420); onPress (line 1173474); setupRecordOnBoot (line 1173587); ?anon_0_setupRecordOnBoot (line 1173593); ?anon_0_setupRecordOnBoot (line 1173599)
~~~text
 1173591:                 r4 = r2;
 1173592:                 r3 = makeAsyncIterator;
 1173593:                 r2 = function* (a0) { // Original name: ?anon_0_setupRecordOnBoot, environment: r2
 1173594:                     r2 = a0;
 1173595:                     var _closure1_slot0 = r2;
 1173596:                     r0 = 0;
 1173597:                     var _closure1_slot3 = r0;
 1173598:                     var _closure1_slot4 = r0;
 1173599:                     r1 = function* (a0) { // Original name: ?anon_0_setupRecordOnBoot, environment: r1
 1173600:                         _fun35280: for(var _fun35280_ip = 0; ; ) switch(_fun35280_ip) {
 1173601: case 0:
 1173602:                             r0 = _closure1_slot4;
 1173603:                             r2 = r0;
 1173604:                             r4 = 2;
 1173605:                             if(!(r0 !== r4)) { _fun35280_ip = 344; continue _fun35280 }
 1173606: case 20:
 1173607:                             r0 = arguments[1];
 1173608:                             r3 = a0;
~~~

### sensorlogger://boot — 3 source-line hit(s)

- Line 221553; nearest markers: get (line 220965); useEvent (line 220992); listener (line 221037); callback (line 221059); useEventListener (line 221089); App (line 221129); AppView (line 221200); onChange (line 221212)
~~~text
  221545:                             r3 = 'quickActions.toggleRecording';
  221546:                             r3 = r9.bind(r10)(r3);
  221547:                             r6[0] = r3;
  221548:                             r10 = r7.i18n;
  221549:                             r9 = r10.t;
  221550:                             r3 = 'quickActions.toggleRecordingSubtitle';
  221551:                             r3 = r9.bind(r10)(r3);
  221552:                             r6[1] = r3;
  221553:                             r3 = {'href': 'sensorlogger://boot'};
  221554:                             r6[4] = r3;
  221555:                             r3 = new Array(3);
  221556:                             r3[0] = r6;
  221557:                             r6 = {'title': null, 'subtitle': null, 'icon': 'ic_launcher', 'id': '1', 'params': null};
  221558:                             r11 = r7.i18n;
  221559:                             r10 = r11.t;
  221560:                             r9 = 'quickActions.joinStudy';
  221561:                             r9 = r10.bind(r11)(r9);
  221562:                             r6[0] = r9;
~~~

- Line 689397; nearest markers: usePreventBackIfChanges (line 689207); onPress (line 689243); onPress (line 689256); ActivityProgress (line 689282); get (line 689333); get (line 689343); get (line 689353); handleUrl (line 689360)
~~~text
  689389:                     if(r9) { _fun15543_ip = 1174; continue _fun15543 }
  689390: case 111:
  689391:                     r10 = r6.startsWith;
  689392:                     r9 = 'sensorlogger://study/';
  689393:                     r9 = r10.bind(r6)(r9);
  689394:                     if(r9) { _fun15543_ip = 1139; continue _fun15543 }
  689395: case 131:
  689396:                     r10 = r6.startsWith;
  689397:                     r9 = 'sensorlogger://boot';
  689398:                     r9 = r10.bind(r6)(r9);
  689399:                     if(r9) { _fun15543_ip = 1086; continue _fun15543 }
  689400: case 151:
  689401:                     r10 = r6.startsWith;
  689402:                     r9 = 'sensorlogger://start';
  689403:                     r9 = r10.bind(r6)(r9);
  689404:                     if(r9) { _fun15543_ip = 1033; continue _fun15543 }
  689405: case 171:
  689406:                     r10 = r6.startsWith;
~~~

- Line 1173643; nearest markers: onPress (line 1173359); sortOverlayPermissions (line 1173410); ?anon_2_sortOverlayPermissions (line 1173416); ?anon_2_sortOverlayPermissions (line 1173420); onPress (line 1173474); setupRecordOnBoot (line 1173587); ?anon_0_setupRecordOnBoot (line 1173593); ?anon_0_setupRecordOnBoot (line 1173599)
~~~text
 1173635:                             _fun35280_ip = 156; continue _fun35280;
 1173636: case 116:
 1173637:                             r7 = _env_r5_slot8;
 1173638:                             r7 = r7.default;
 1173639:                             r10 = r7.fs;
 1173640:                             r9 = r10.writeFile;
 1173641:                             r8 = _env_r5_slot43;
 1173642:                             r7 = 'utf8';
 1173643:                             r5 = 'sensorlogger://boot';
 1173644:                             r5 = r9.bind(r10)(r8, r5, r7);
 1173645: case 156:
 1173646:                             r2 = r6;
 1173647:                             _closure1_slot4 = r6;
 1173648: case 163: // try_end0
 1173649:                             r5 = {'value': undefined, 'done': true};
 1173650:                             return r5;
 1173651: case 171: // try_start_1
 1173652:                             r2 = r6;
~~~

### recordOnBoot — 15 source-line hit(s)

- Line 571478; nearest markers: setMeshtasticRadio (line 571377); getWorkflow (line 571391); setWorkflow (line 571410); getEnableSmartName (line 571420); setEnableSmartName (line 571439); getSmartNamePriority (line 571449); setSmartNamePriority (line 571468); getRecordOnBoot (line 571478)
~~~text
  571470:                 r1 = a1;
  571471:                 r2[0] = r1;
  571472:                 r0 = undefined;
  571473:                 r1 = a0;
  571474:                 r1 = r1.bind(r0)(r2);
  571475:                 return r1;
  571476:             };
  571477:             r6['setSmartNamePriority'] = r11;
  571478:             r11 = function(a0) { // Original name: getRecordOnBoot
  571479:                 _fun13720: for(var _fun13720_ip = 0; ; ) switch(_fun13720_ip) {
  571480: case 0:
  571481:                     r3 = a0;
  571482:                     r0 = null;
  571483:                     r1 = r3 == r0;
  571484:                     r2 = undefined;
  571485:                     if(r1) { _fun13720_ip = 20; continue _fun13720 }
  571486: case 14:
  571487:                     r2 = r3.recordOnBoot;
~~~

- Line 571487; nearest markers: setMeshtasticRadio (line 571377); getWorkflow (line 571391); setWorkflow (line 571410); getEnableSmartName (line 571420); setEnableSmartName (line 571439); getSmartNamePriority (line 571449); setSmartNamePriority (line 571468); getRecordOnBoot (line 571478)
~~~text
  571479:                 _fun13720: for(var _fun13720_ip = 0; ; ) switch(_fun13720_ip) {
  571480: case 0:
  571481:                     r3 = a0;
  571482:                     r0 = null;
  571483:                     r1 = r3 == r0;
  571484:                     r2 = undefined;
  571485:                     if(r1) { _fun13720_ip = 20; continue _fun13720 }
  571486: case 14:
  571487:                     r2 = r3.recordOnBoot;
  571488: case 20:
  571489:                     if(!(r2 == r0)) { _fun13720_ip = 26; continue _fun13720 }
  571490: case 24:
  571491:                     r2 = false;
  571492: case 26:
  571493:                     return r2;
  571494:                 }
  571495:             };
  571496:             r6['getRecordOnBoot'] = r11;
~~~

- Line 571496; nearest markers: setMeshtasticRadio (line 571377); getWorkflow (line 571391); setWorkflow (line 571410); getEnableSmartName (line 571420); setEnableSmartName (line 571439); getSmartNamePriority (line 571449); setSmartNamePriority (line 571468); getRecordOnBoot (line 571478)
~~~text
  571488: case 20:
  571489:                     if(!(r2 == r0)) { _fun13720_ip = 26; continue _fun13720 }
  571490: case 24:
  571491:                     r2 = false;
  571492: case 26:
  571493:                     return r2;
  571494:                 }
  571495:             };
  571496:             r6['getRecordOnBoot'] = r11;
  571497:             r11 = function(a0, a1) { // Original name: setRecordOnBoot
  571498:                 r2 = {'recordOnBoot': null};
  571499:                 r1 = a1;
  571500:                 r2[0] = r1;
  571501:                 r0 = undefined;
  571502:                 r1 = a0;
  571503:                 r1 = r1.bind(r0)(r2);
  571504:                 return r1;
  571505:             };
~~~

- Line 571497; nearest markers: getWorkflow (line 571391); setWorkflow (line 571410); getEnableSmartName (line 571420); setEnableSmartName (line 571439); getSmartNamePriority (line 571449); setSmartNamePriority (line 571468); getRecordOnBoot (line 571478); setRecordOnBoot (line 571497)
~~~text
  571489:                     if(!(r2 == r0)) { _fun13720_ip = 26; continue _fun13720 }
  571490: case 24:
  571491:                     r2 = false;
  571492: case 26:
  571493:                     return r2;
  571494:                 }
  571495:             };
  571496:             r6['getRecordOnBoot'] = r11;
  571497:             r11 = function(a0, a1) { // Original name: setRecordOnBoot
  571498:                 r2 = {'recordOnBoot': null};
  571499:                 r1 = a1;
  571500:                 r2[0] = r1;
  571501:                 r0 = undefined;
  571502:                 r1 = a0;
  571503:                 r1 = r1.bind(r0)(r2);
  571504:                 return r1;
  571505:             };
  571506:             r6['setRecordOnBoot'] = r11;
~~~

- Line 571498; nearest markers: getWorkflow (line 571391); setWorkflow (line 571410); getEnableSmartName (line 571420); setEnableSmartName (line 571439); getSmartNamePriority (line 571449); setSmartNamePriority (line 571468); getRecordOnBoot (line 571478); setRecordOnBoot (line 571497)
~~~text
  571490: case 24:
  571491:                     r2 = false;
  571492: case 26:
  571493:                     return r2;
  571494:                 }
  571495:             };
  571496:             r6['getRecordOnBoot'] = r11;
  571497:             r11 = function(a0, a1) { // Original name: setRecordOnBoot
  571498:                 r2 = {'recordOnBoot': null};
  571499:                 r1 = a1;
  571500:                 r2[0] = r1;
  571501:                 r0 = undefined;
  571502:                 r1 = a0;
  571503:                 r1 = r1.bind(r0)(r2);
  571504:                 return r1;
  571505:             };
  571506:             r6['setRecordOnBoot'] = r11;
  571507:             r11 = function(a0) { // Original name: getStorageLocation
~~~

- Line 571506; nearest markers: getWorkflow (line 571391); setWorkflow (line 571410); getEnableSmartName (line 571420); setEnableSmartName (line 571439); getSmartNamePriority (line 571449); setSmartNamePriority (line 571468); getRecordOnBoot (line 571478); setRecordOnBoot (line 571497)
~~~text
  571498:                 r2 = {'recordOnBoot': null};
  571499:                 r1 = a1;
  571500:                 r2[0] = r1;
  571501:                 r0 = undefined;
  571502:                 r1 = a0;
  571503:                 r1 = r1.bind(r0)(r2);
  571504:                 return r1;
  571505:             };
  571506:             r6['setRecordOnBoot'] = r11;
  571507:             r11 = function(a0) { // Original name: getStorageLocation
  571508:                 _fun13722: for(var _fun13722_ip = 0; ; ) switch(_fun13722_ip) {
  571509: case 0:
  571510:                     r2 = a0;
  571511:                     r0 = null;
  571512:                     r0 = r2 == r0;
  571513:                     r1 = undefined;
  571514:                     if(r0) { _fun13722_ip = 20; continue _fun13722 }
  571515: case 14:
~~~

- Line 1173587; nearest markers: onChange (line 1173311); BaseBadge (line 1173345); onPress (line 1173359); sortOverlayPermissions (line 1173410); ?anon_2_sortOverlayPermissions (line 1173416); ?anon_2_sortOverlayPermissions (line 1173420); onPress (line 1173474); setupRecordOnBoot (line 1173587)
~~~text
 1173579:                     };
 1173580:                     return r1;
 1173581:                 };
 1173582:                 r1 = this;
 1173583:                 r2 = r3.bind(r0)(r2, r1, r4);
 1173584:                 return r2;
 1173585:             };
 1173586:             var _closure0_slot52 = r2;
 1173587:             r2 = async function(a0) { // Original name: setupRecordOnBoot, environment: r3
 1173588:                 r0 = undefined;
 1173589:                 r2 = undefined;
 1173590:                 r2 = arguments;
 1173591:                 r4 = r2;
 1173592:                 r3 = makeAsyncIterator;
 1173593:                 r2 = function* (a0) { // Original name: ?anon_0_setupRecordOnBoot, environment: r2
 1173594:                     r2 = a0;
 1173595:                     var _closure1_slot0 = r2;
 1173596:                     r0 = 0;
~~~

- Line 1173593; nearest markers: BaseBadge (line 1173345); onPress (line 1173359); sortOverlayPermissions (line 1173410); ?anon_2_sortOverlayPermissions (line 1173416); ?anon_2_sortOverlayPermissions (line 1173420); onPress (line 1173474); setupRecordOnBoot (line 1173587); ?anon_0_setupRecordOnBoot (line 1173593)
~~~text
 1173585:             };
 1173586:             var _closure0_slot52 = r2;
 1173587:             r2 = async function(a0) { // Original name: setupRecordOnBoot, environment: r3
 1173588:                 r0 = undefined;
 1173589:                 r2 = undefined;
 1173590:                 r2 = arguments;
 1173591:                 r4 = r2;
 1173592:                 r3 = makeAsyncIterator;
 1173593:                 r2 = function* (a0) { // Original name: ?anon_0_setupRecordOnBoot, environment: r2
 1173594:                     r2 = a0;
 1173595:                     var _closure1_slot0 = r2;
 1173596:                     r0 = 0;
 1173597:                     var _closure1_slot3 = r0;
 1173598:                     var _closure1_slot4 = r0;
 1173599:                     r1 = function* (a0) { // Original name: ?anon_0_setupRecordOnBoot, environment: r1
 1173600:                         _fun35280: for(var _fun35280_ip = 0; ; ) switch(_fun35280_ip) {
 1173601: case 0:
 1173602:                             r0 = _closure1_slot4;
~~~

- Line 1173599; nearest markers: onPress (line 1173359); sortOverlayPermissions (line 1173410); ?anon_2_sortOverlayPermissions (line 1173416); ?anon_2_sortOverlayPermissions (line 1173420); onPress (line 1173474); setupRecordOnBoot (line 1173587); ?anon_0_setupRecordOnBoot (line 1173593); ?anon_0_setupRecordOnBoot (line 1173599)
~~~text
 1173591:                 r4 = r2;
 1173592:                 r3 = makeAsyncIterator;
 1173593:                 r2 = function* (a0) { // Original name: ?anon_0_setupRecordOnBoot, environment: r2
 1173594:                     r2 = a0;
 1173595:                     var _closure1_slot0 = r2;
 1173596:                     r0 = 0;
 1173597:                     var _closure1_slot3 = r0;
 1173598:                     var _closure1_slot4 = r0;
 1173599:                     r1 = function* (a0) { // Original name: ?anon_0_setupRecordOnBoot, environment: r1
 1173600:                         _fun35280: for(var _fun35280_ip = 0; ; ) switch(_fun35280_ip) {
 1173601: case 0:
 1173602:                             r0 = _closure1_slot4;
 1173603:                             r2 = r0;
 1173604:                             r4 = 2;
 1173605:                             if(!(r0 !== r4)) { _fun35280_ip = 344; continue _fun35280 }
 1173606: case 20:
 1173607:                             r0 = arguments[1];
 1173608:                             r3 = a0;
~~~

- Line 1173631; nearest markers: onPress (line 1173359); sortOverlayPermissions (line 1173410); ?anon_2_sortOverlayPermissions (line 1173416); ?anon_2_sortOverlayPermissions (line 1173420); onPress (line 1173474); setupRecordOnBoot (line 1173587); ?anon_0_setupRecordOnBoot (line 1173593); ?anon_0_setupRecordOnBoot (line 1173599)
~~~text
 1173623: case 73:
 1173624:                             r7 = _closure1_slot1;
 1173625:                             _env_r7_slot1 = r0;
 1173626:                             r8 = _env_r7_slot1;
 1173627:                             r5 = _closure1_slot2;
 1173628:                             if(r8) { _fun35280_ip = 116; continue _fun35280 }
 1173629: case 92:
 1173630:                             r8 = _env_r5_slot26;
 1173631:                             r9 = r8.setRecordOnBoot;
 1173632:                             r8 = _env_r7_slot0;
 1173633:                             r7 = undefined;
 1173634:                             r7 = r9.bind(r7)(r8, r7);
 1173635:                             _fun35280_ip = 156; continue _fun35280;
 1173636: case 116:
 1173637:                             r7 = _env_r5_slot8;
 1173638:                             r7 = r7.default;
 1173639:                             r10 = r7.fs;
 1173640:                             r9 = r10.writeFile;
~~~

- Line 1177778; nearest markers: keyExtractor (line 1177493); renderItem (line 1177500); renderSectionHeader (line 1177542); renderSectionFooter (line 1177599); ListFooterComponent (line 1177615); onPress (line 1177625); onPress (line 1177680); onPress (line 1177707)
~~~text
 1177770:                                                     r4['speed'] = r1;
 1177771:                                                     r3[1] = r4;
 1177772:                                                     return r3;
 1177773:                                                 }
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
~~~

- Line 1181739; nearest markers: onPress (line 1181219); get (line 1181278); get (line 1181290); get (line 1181300); get (line 1181310); get (line 1181320); get (line 1181392); RenderSectionInternal (line 1181634)
~~~text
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
~~~

- Line 1186641; nearest markers: setValue (line 1186272); setValue (line 1186337); setSelected (line 1186403); setValue (line 1186503); setValue (line 1186540); setValue (line 1186591); ?anon_0_setValue (line 1186597); ?anon_0_setValue (line 1186603)
~~~text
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
~~~

- Line 1186698; nearest markers: setValue (line 1186272); setValue (line 1186337); setSelected (line 1186403); setValue (line 1186503); setValue (line 1186540); setValue (line 1186591); ?anon_0_setValue (line 1186597); ?anon_0_setValue (line 1186603)
~~~text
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
~~~

- Line 1443354; nearest markers: _loop (line 1442848); ?anon_2__loop (line 1442854); ?anon_2__loop (line 1442859)
~~~text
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
~~~

### setRecordOnBoot — 5 source-line hit(s)

- Line 571497; nearest markers: getWorkflow (line 571391); setWorkflow (line 571410); getEnableSmartName (line 571420); setEnableSmartName (line 571439); getSmartNamePriority (line 571449); setSmartNamePriority (line 571468); getRecordOnBoot (line 571478); setRecordOnBoot (line 571497)
~~~text
  571489:                     if(!(r2 == r0)) { _fun13720_ip = 26; continue _fun13720 }
  571490: case 24:
  571491:                     r2 = false;
  571492: case 26:
  571493:                     return r2;
  571494:                 }
  571495:             };
  571496:             r6['getRecordOnBoot'] = r11;
  571497:             r11 = function(a0, a1) { // Original name: setRecordOnBoot
  571498:                 r2 = {'recordOnBoot': null};
  571499:                 r1 = a1;
  571500:                 r2[0] = r1;
  571501:                 r0 = undefined;
  571502:                 r1 = a0;
  571503:                 r1 = r1.bind(r0)(r2);
  571504:                 return r1;
  571505:             };
  571506:             r6['setRecordOnBoot'] = r11;
~~~

- Line 571506; nearest markers: getWorkflow (line 571391); setWorkflow (line 571410); getEnableSmartName (line 571420); setEnableSmartName (line 571439); getSmartNamePriority (line 571449); setSmartNamePriority (line 571468); getRecordOnBoot (line 571478); setRecordOnBoot (line 571497)
~~~text
  571498:                 r2 = {'recordOnBoot': null};
  571499:                 r1 = a1;
  571500:                 r2[0] = r1;
  571501:                 r0 = undefined;
  571502:                 r1 = a0;
  571503:                 r1 = r1.bind(r0)(r2);
  571504:                 return r1;
  571505:             };
  571506:             r6['setRecordOnBoot'] = r11;
  571507:             r11 = function(a0) { // Original name: getStorageLocation
  571508:                 _fun13722: for(var _fun13722_ip = 0; ; ) switch(_fun13722_ip) {
  571509: case 0:
  571510:                     r2 = a0;
  571511:                     r0 = null;
  571512:                     r0 = r2 == r0;
  571513:                     r1 = undefined;
  571514:                     if(r0) { _fun13722_ip = 20; continue _fun13722 }
  571515: case 14:
~~~

- Line 1173631; nearest markers: onPress (line 1173359); sortOverlayPermissions (line 1173410); ?anon_2_sortOverlayPermissions (line 1173416); ?anon_2_sortOverlayPermissions (line 1173420); onPress (line 1173474); setupRecordOnBoot (line 1173587); ?anon_0_setupRecordOnBoot (line 1173593); ?anon_0_setupRecordOnBoot (line 1173599)
~~~text
 1173623: case 73:
 1173624:                             r7 = _closure1_slot1;
 1173625:                             _env_r7_slot1 = r0;
 1173626:                             r8 = _env_r7_slot1;
 1173627:                             r5 = _closure1_slot2;
 1173628:                             if(r8) { _fun35280_ip = 116; continue _fun35280 }
 1173629: case 92:
 1173630:                             r8 = _env_r5_slot26;
 1173631:                             r9 = r8.setRecordOnBoot;
 1173632:                             r8 = _env_r7_slot0;
 1173633:                             r7 = undefined;
 1173634:                             r7 = r9.bind(r7)(r8, r7);
 1173635:                             _fun35280_ip = 156; continue _fun35280;
 1173636: case 116:
 1173637:                             r7 = _env_r5_slot8;
 1173638:                             r7 = r7.default;
 1173639:                             r10 = r7.fs;
 1173640:                             r9 = r10.writeFile;
~~~

- Line 1186641; nearest markers: setValue (line 1186272); setValue (line 1186337); setSelected (line 1186403); setValue (line 1186503); setValue (line 1186540); setValue (line 1186591); ?anon_0_setValue (line 1186597); ?anon_0_setValue (line 1186603)
~~~text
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
~~~

- Line 1186698; nearest markers: setValue (line 1186272); setValue (line 1186337); setSelected (line 1186403); setValue (line 1186503); setValue (line 1186540); setValue (line 1186591); ?anon_0_setValue (line 1186597); ?anon_0_setValue (line 1186603)
~~~text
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
~~~

### safeUnlink — 34 source-line hit(s)

- Line 617449; nearest markers: get (line 617175); SvgWifi (line 617202); get (line 617256); SvgWrist (line 617283); getStudyLogoUrl (line 617316); preloadStudyLogos (line 617365); fetchConfig (line 617428); safeUnlink (line 617449)
~~~text
  617441:                     r6 = r1;
  617442:                     r5 = r4;
  617443:                     r4 = copyDataProperties(r7, r6);
  617444:                     r1 = r2.bind(r3)(r1);
  617445:                     return r1;
  617446:                 }
  617447:             };
  617448:             var _closure0_slot17 = r5;
  617449:             r5 = async function(a0) { // Original name: safeUnlink, environment: r3
  617450:                 r0 = undefined;
  617451:                 r2 = undefined;
  617452:                 r2 = arguments;
  617453:                 r4 = r2;
  617454:                 r3 = makeAsyncIterator;
  617455:                 r2 = function* (a0) { // Original name: ?anon_0_safeUnlink, environment: r2
  617456:                     r2 = a0;
  617457:                     var _closure1_slot0 = r2;
  617458:                     r0 = 0;
~~~

- Line 617455; nearest markers: SvgWifi (line 617202); get (line 617256); SvgWrist (line 617283); getStudyLogoUrl (line 617316); preloadStudyLogos (line 617365); fetchConfig (line 617428); safeUnlink (line 617449); ?anon_0_safeUnlink (line 617455)
~~~text
  617447:             };
  617448:             var _closure0_slot17 = r5;
  617449:             r5 = async function(a0) { // Original name: safeUnlink, environment: r3
  617450:                 r0 = undefined;
  617451:                 r2 = undefined;
  617452:                 r2 = arguments;
  617453:                 r4 = r2;
  617454:                 r3 = makeAsyncIterator;
  617455:                 r2 = function* (a0) { // Original name: ?anon_0_safeUnlink, environment: r2
  617456:                     r2 = a0;
  617457:                     var _closure1_slot0 = r2;
  617458:                     r0 = 0;
  617459:                     var _closure1_slot5 = r0;
  617460:                     var _closure1_slot6 = r0;
  617461:                     var _closure1_slot4 = r0;
  617462:                     r1 = function* (a0) { // Original name: ?anon_0_safeUnlink, environment: r1
  617463:                         _fun32651: for(var _fun32651_ip = 0; ; ) switch(_fun32651_ip) {
  617464: case 0:
~~~

- Line 617462; nearest markers: get (line 617256); SvgWrist (line 617283); getStudyLogoUrl (line 617316); preloadStudyLogos (line 617365); fetchConfig (line 617428); safeUnlink (line 617449); ?anon_0_safeUnlink (line 617455); ?anon_0_safeUnlink (line 617462)
~~~text
  617454:                 r3 = makeAsyncIterator;
  617455:                 r2 = function* (a0) { // Original name: ?anon_0_safeUnlink, environment: r2
  617456:                     r2 = a0;
  617457:                     var _closure1_slot0 = r2;
  617458:                     r0 = 0;
  617459:                     var _closure1_slot5 = r0;
  617460:                     var _closure1_slot6 = r0;
  617461:                     var _closure1_slot4 = r0;
  617462:                     r1 = function* (a0) { // Original name: ?anon_0_safeUnlink, environment: r1
  617463:                         _fun32651: for(var _fun32651_ip = 0; ; ) switch(_fun32651_ip) {
  617464: case 0:
  617465:                             r0 = _closure1_slot6;
  617466:                             r2 = r0;
  617467:                             r4 = 2;
  617468:                             if(!(r0 !== r4)) { _fun32651_ip = 425; continue _fun32651 }
  617469: case 20:
  617470:                             r0 = arguments[1];
  617471:                             r3 = a0;
~~~

- Line 682237; nearest markers: get (line 681927); SvgPaw (line 681954); get (line 681996); SvgQuote (line 682023); processQueue (line 682056); ?anon_0_processQueue (line 682062); ?anon_0_processQueue (line 682067); safeUnlink (line 682237)
~~~text
  682229:                     };
  682230:                     return r1;
  682231:                 };
  682232:                 r1 = this;
  682233:                 r2 = r3.bind(r0)(r2, r1, r4);
  682234:                 return r2;
  682235:             };
  682236:             var _closure0_slot28 = r3;
  682237:             r16 = async function(a0) { // Original name: safeUnlink, environment: r4
  682238:                 r0 = undefined;
  682239:                 r1 = undefined;
  682240:                 r1 = arguments;
  682241:                 r4 = r1;
  682242:                 r3 = makeAsyncIterator;
  682243:                 r2 = function* (a0) { // Original name: ?anon_0_safeUnlink, environment: r1
  682244:                     r2 = a0;
  682245:                     var _closure1_slot0 = r2;
  682246:                     r0 = 0;
~~~

- Line 682243; nearest markers: SvgPaw (line 681954); get (line 681996); SvgQuote (line 682023); processQueue (line 682056); ?anon_0_processQueue (line 682062); ?anon_0_processQueue (line 682067); safeUnlink (line 682237); ?anon_0_safeUnlink (line 682243)
~~~text
  682235:             };
  682236:             var _closure0_slot28 = r3;
  682237:             r16 = async function(a0) { // Original name: safeUnlink, environment: r4
  682238:                 r0 = undefined;
  682239:                 r1 = undefined;
  682240:                 r1 = arguments;
  682241:                 r4 = r1;
  682242:                 r3 = makeAsyncIterator;
  682243:                 r2 = function* (a0) { // Original name: ?anon_0_safeUnlink, environment: r1
  682244:                     r2 = a0;
  682245:                     var _closure1_slot0 = r2;
  682246:                     r0 = 0;
  682247:                     var _closure1_slot5 = r0;
  682248:                     var _closure1_slot6 = r0;
  682249:                     var _closure1_slot4 = r0;
  682250:                     r1 = function* (a0) { // Original name: ?anon_0_safeUnlink, environment: r1
  682251:                         _fun32879: for(var _fun32879_ip = 0; ; ) switch(_fun32879_ip) {
  682252: case 0:
~~~

- Line 682250; nearest markers: get (line 681996); SvgQuote (line 682023); processQueue (line 682056); ?anon_0_processQueue (line 682062); ?anon_0_processQueue (line 682067); safeUnlink (line 682237); ?anon_0_safeUnlink (line 682243); ?anon_0_safeUnlink (line 682250)
~~~text
  682242:                 r3 = makeAsyncIterator;
  682243:                 r2 = function* (a0) { // Original name: ?anon_0_safeUnlink, environment: r1
  682244:                     r2 = a0;
  682245:                     var _closure1_slot0 = r2;
  682246:                     r0 = 0;
  682247:                     var _closure1_slot5 = r0;
  682248:                     var _closure1_slot6 = r0;
  682249:                     var _closure1_slot4 = r0;
  682250:                     r1 = function* (a0) { // Original name: ?anon_0_safeUnlink, environment: r1
  682251:                         _fun32879: for(var _fun32879_ip = 0; ; ) switch(_fun32879_ip) {
  682252: case 0:
  682253:                             r0 = _closure1_slot6;
  682254:                             r2 = r0;
  682255:                             r4 = 2;
  682256:                             if(!(r0 !== r4)) { _fun32879_ip = 425; continue _fun32879 }
  682257: case 20:
  682258:                             r0 = arguments[1];
  682259:                             r3 = a0;
~~~

- Line 685417; nearest markers: getCameraDeviceInternal (line 684976); get (line 685152); queueExportTask (line 685160); get (line 685191); checkReserved (line 685198); writeTagsCsv (line 685234); ?anon_2_writeTagsCsv (line 685240); ?anon_2_writeTagsCsv (line 685248)
~~~text
  685409:                     };
  685410:                     return r1;
  685411:                 };
  685412:                 r1 = this;
  685413:                 r1 = r3.bind(r0)(r2, r1, r4);
  685414:                 return r1;
  685415:             };
  685416:             r6['writeTagsCsv'] = r17;
  685417:             r6['safeUnlink'] = r16;
  685418:             r6['alertInStudy'] = r15;
  685419:             r18 = r3.Object;
  685420:             r17 = r18.defineProperty;
  685421:             r16 = {'enumerable': true, 'get': null};
  685422:             r15 = function() { // Original name: get, environment: r4
  685423:                 r0 = _closure0_slot32;
  685424:                 return r0;
  685425:             };
  685426:             r16[1] = r15;
~~~

- Line 1061265; nearest markers: sharePaths (line 1060759); ?anon_0_sharePaths (line 1060765); ?anon_0_sharePaths (line 1060783); prepareExport (line 1060945); ?anon_2_prepareExport (line 1060951); ?anon_2_prepareExport (line 1060967); ?anon_0_ (line 1061141); ?anon_0_ (line 1061148)
~~~text
 1061257: case 321:
 1061258:                                             r21 = _closure2_slot1;
 1061259:                                             r22 = _closure2_slot2;
 1061260:                                             r23 = _closure2_slot3;
 1061261:                                             r6 = r23;
 1061262:                                             _closure2_slot4 = r20;
 1061263:                                             _env_r21_slot5 = r23;
 1061264:                                             r22 = _closure1_slot21;
 1061265:                                             r22 = r22.safeUnlink;
 1061266:                                             r21 = _env_r21_slot4;
 1061267:                                             r22 = r22.bind(r18)(r21);
 1061268:                                             _closure2_slot5 = r9;
 1061269:                                             r2 = r5;
 1061270:                                             _closure2_slot6 = r5;
 1061271: case 378: // try_end4
 1061272:                                             r21 = {'value': null, 'done': false};
 1061273:                                             r21[0] = r22;
 1061274:                                             return r21;
~~~

- Line 1061461; nearest markers: ?anon_0_sharePaths (line 1060783); prepareExport (line 1060945); ?anon_2_prepareExport (line 1060951); ?anon_2_prepareExport (line 1060967); ?anon_0_ (line 1061141); ?anon_0_ (line 1061148); ?anon_0_ (line 1061305); ?anon_0_ (line 1061310)
~~~text
 1061453: case 431:
 1061454:                                                             var _closure2_slot4 = r0;
 1061455:                                                             if(!(r3 !== r4)) { _fun39997_ip = 497; continue _fun39997 }
 1061456: case 439:
 1061457:                                                             _closure2_slot10 = r44;
 1061458:                                                             r48 = _closure2_slot9;
 1061459:                                                             r49 = _closure2_slot8;
 1061460:                                                             r49 = _closure0_slot21;
 1061461:                                                             r49 = r49.safeUnlink;
 1061462:                                                             r48 = _env_r48_slot4;
 1061463:                                                             r49 = r49.bind(r42)(r48);
 1061464:                                                             _closure2_slot12 = r8;
 1061465:                                                             r2 = r5;
 1061466:                                                             _closure2_slot13 = r5;
 1061467: case 485: // try_end6
 1061468:                                                             r48 = {'value': null, 'done': false};
 1061469:                                                             r48[0] = r49;
 1061470:                                                             return r48;
~~~

- Line 1061476; nearest markers: ?anon_0_sharePaths (line 1060783); prepareExport (line 1060945); ?anon_2_prepareExport (line 1060951); ?anon_2_prepareExport (line 1060967); ?anon_0_ (line 1061141); ?anon_0_ (line 1061148); ?anon_0_ (line 1061305); ?anon_0_ (line 1061310)
~~~text
 1061468:                                                             r48 = {'value': null, 'done': false};
 1061469:                                                             r48[0] = r49;
 1061470:                                                             return r48;
 1061471: case 497: // try_start_7
 1061472:                                                             _closure2_slot10 = r44;
 1061473:                                                             r48 = _closure2_slot9;
 1061474:                                                             r49 = _closure2_slot8;
 1061475:                                                             r49 = _closure0_slot21;
 1061476:                                                             r49 = r49.safeUnlink;
 1061477:                                                             r48 = _env_r48_slot4;
 1061478:                                                             r49 = r49.bind(r42)(r48);
 1061479:                                                             _closure2_slot12 = r9;
 1061480:                                                             r2 = r5;
 1061481:                                                             _closure2_slot13 = r5;
 1061482: case 543: // try_end7
 1061483:                                                             r48 = {'value': null, 'done': false};
 1061484:                                                             r48[0] = r49;
 1061485:                                                             return r48;
~~~

- Line 1061605; nearest markers: prepareExport (line 1060945); ?anon_2_prepareExport (line 1060951); ?anon_2_prepareExport (line 1060967); ?anon_0_ (line 1061141); ?anon_0_ (line 1061148); ?anon_0_ (line 1061305); ?anon_0_ (line 1061310)
~~~text
 1061597:                                                             r48 = r49.bind(r50)(r48);
 1061598:                                                             _closure2_slot10 = r4;
 1061599:                                                             _fun39997_ip = 752; continue _fun39997;
 1061600: case 909:
 1061601:                                                             _closure2_slot10 = r44;
 1061602:                                                             r48 = _closure2_slot9;
 1061603:                                                             r49 = _closure2_slot8;
 1061604:                                                             r49 = _closure0_slot21;
 1061605:                                                             r49 = r49.safeUnlink;
 1061606:                                                             r48 = _closure1_slot4;
 1061607:                                                             r49 = r49.bind(r42)(r48);
 1061608:                                                             _closure2_slot12 = r11;
 1061609:                                                             r2 = r5;
 1061610:                                                             _closure2_slot13 = r5;
 1061611: case 955: // try_end12
 1061612:                                                             r48 = {'value': null, 'done': false};
 1061613:                                                             r48[0] = r49;
 1061614:                                                             return r48;
~~~

- Line 1061620; nearest markers: prepareExport (line 1060945); ?anon_2_prepareExport (line 1060951); ?anon_2_prepareExport (line 1060967); ?anon_0_ (line 1061141); ?anon_0_ (line 1061148); ?anon_0_ (line 1061305); ?anon_0_ (line 1061310)
~~~text
 1061612:                                                             r48 = {'value': null, 'done': false};
 1061613:                                                             r48[0] = r49;
 1061614:                                                             return r48;
 1061615: case 967: // try_start_13
 1061616:                                                             _closure2_slot10 = r44;
 1061617:                                                             r48 = _closure2_slot9;
 1061618:                                                             r49 = _closure2_slot8;
 1061619:                                                             r49 = _closure0_slot21;
 1061620:                                                             r49 = r49.safeUnlink;
 1061621:                                                             r48 = _closure1_slot4;
 1061622:                                                             r49 = r49.bind(r42)(r48);
 1061623:                                                             _closure2_slot12 = r12;
 1061624:                                                             r2 = r5;
 1061625:                                                             _closure2_slot13 = r5;
 1061626: case 1013: // try_end13
 1061627:                                                             r48 = {'value': null, 'done': false};
 1061628:                                                             r48[0] = r49;
 1061629:                                                             return r48;
~~~

- Line 1061660; nearest markers: ?anon_2_prepareExport (line 1060967); ?anon_0_ (line 1061141); ?anon_0_ (line 1061148); ?anon_0_ (line 1061305); ?anon_0_ (line 1061310)
~~~text
 1061652:                                                             r48 = {'value': null, 'done': false};
 1061653:                                                             r48[0] = r49;
 1061654:                                                             return r48;
 1061655: case 1113: // try_start_15
 1061656:                                                             _closure2_slot10 = r44;
 1061657:                                                             r48 = _closure2_slot9;
 1061658:                                                             r49 = _closure2_slot8;
 1061659:                                                             r49 = _closure0_slot21;
 1061660:                                                             r49 = r49.safeUnlink;
 1061661:                                                             r48 = _closure1_slot4;
 1061662:                                                             r49 = r49.bind(r42)(r48);
 1061663:                                                             _closure2_slot12 = r14;
 1061664:                                                             r2 = r5;
 1061665:                                                             _closure2_slot13 = r5;
 1061666: case 1159: // try_end15
 1061667:                                                             r48 = {'value': null, 'done': false};
 1061668:                                                             r48[0] = r49;
 1061669:                                                             return r48;
~~~

- Line 1061717; nearest markers: ?anon_0_ (line 1061141); ?anon_0_ (line 1061148); ?anon_0_ (line 1061305); ?anon_0_ (line 1061310)
~~~text
 1061709: case 1316:
 1061710:                                                             r48 = _closure2_slot8;
 1061711:                                                             r54 = _closure2_slot0;
 1061712:                                                             r49 = r20.HermesInternal;
 1061713:                                                             r49 = r49.concat;
 1061714:                                                             r49 = r49.bind(r18)(r55, r19, r54);
 1061715:                                                             r49 = r52.bind(r53)(r50, r49);
 1061716:                                                             r49 = _closure0_slot21;
 1061717:                                                             r49 = r49.safeUnlink;
 1061718:                                                             r48 = _closure1_slot4;
 1061719:                                                             r49 = r49.bind(r42)(r48);
 1061720:                                                             _closure2_slot12 = r17;
 1061721:                                                             r2 = r5;
 1061722:                                                             _closure2_slot13 = r5;
 1061723: case 1382: // try_end16
 1061724:                                                             r48 = {'value': null, 'done': false};
 1061725:                                                             r48[0] = r49;
 1061726:                                                             return r48;
~~~

- Line 1061753; nearest markers: ?anon_0_ (line 1061141); ?anon_0_ (line 1061148); ?anon_0_ (line 1061305); ?anon_0_ (line 1061310)
~~~text
 1061745: case 1436:
 1061746:                                                             r48 = _closure2_slot9;
 1061747:                                                             r49 = _closure2_slot8;
 1061748:                                                             r50 = _closure2_slot11;
 1061749:                                                             r6 = r50;
 1061750:                                                             var _closure2_slot7 = r50;
 1061751:                                                             _closure2_slot10 = r44;
 1061752:                                                             r49 = _closure0_slot21;
 1061753:                                                             r49 = r49.safeUnlink;
 1061754:                                                             r48 = _closure1_slot4;
 1061755:                                                             r49 = r49.bind(r42)(r48);
 1061756:                                                             _closure2_slot12 = r21;
 1061757:                                                             r2 = r5;
 1061758:                                                             _closure2_slot13 = r5;
 1061759: case 1493: // try_end18
 1061760:                                                             r48 = {'value': null, 'done': false};
 1061761:                                                             r48[0] = r49;
 1061762:                                                             return r48;
~~~

- Line 1062301; nearest markers: No nearby function marker.
~~~text
 1062293:                                             _closure2_slot6 = r7;
 1062294: case 615: // try_end6
 1062295:                                             r21 = {'value': undefined, 'done': true};
 1062296:                                             return r21;
 1062297: case 623: // try_start_7
 1062298:                                             r21 = _closure2_slot1;
 1062299:                                             r22 = _closure2_slot2;
 1062300:                                             r22 = _closure1_slot21;
 1062301:                                             r22 = r22.safeUnlink;
 1062302:                                             r21 = _closure1_slot1;
 1062303:                                             r22 = r22.bind(r18)(r21);
 1062304:                                             _closure2_slot5 = r7;
 1062305:                                             r2 = r5;
 1062306:                                             _closure2_slot6 = r5;
 1062307: case 665: // try_end7
 1062308:                                             r21 = {'value': null, 'done': false};
 1062309:                                             r21[0] = r22;
 1062310:                                             return r21;
~~~

- Line 1062721; nearest markers: exportRecordingToServer (line 1062449); ?anon_2_exportRecordingToServer (line 1062455); ?anon_2_exportRecordingToServer (line 1062473)
~~~text
 1062713:                                                 r0 = undefined;
 1062714: case 70:
 1062715:                                                 r7 = r3;
 1062716:                                                 r9 = r7().value;
 1062717:                                                 r7 = r4;
 1062718:                                                 if(!(r7 !== r0)) { _fun28277_ip = 125; continue _fun28277 }
 1062719: case 84: // try_start_0
 1062720:                                                 r7 = _env_r1_slot21;
 1062721:                                                 r8 = r7.safeUnlink;
 1062722:                                                 r7 = r6.HermesInternal;
 1062723:                                                 r7 = r7.concat;
 1062724:                                                 r7 = r7.bind(r5)(r2, r9);
 1062725:                                                 r7 = r8.bind(r0)(r7);
 1062726:                                                 _fun28277_ip = 70; continue _fun28277;
 1062727: case 118: // try_end0 // catch_target0
 1062728:                                                 CatchBlockStart(arg_register=3);
 1062729:                                                 r4.return();
 1062730:                                                 throw r3;
~~~

- Line 1062733; nearest markers: exportRecordingToServer (line 1062449); ?anon_2_exportRecordingToServer (line 1062455); ?anon_2_exportRecordingToServer (line 1062473)
~~~text
 1062725:                                                 r7 = r8.bind(r0)(r7);
 1062726:                                                 _fun28277_ip = 70; continue _fun28277;
 1062727: case 118: // try_end0 // catch_target0
 1062728:                                                 CatchBlockStart(arg_register=3);
 1062729:                                                 r4.return();
 1062730:                                                 throw r3;
 1062731: case 125:
 1062732:                                                 r1 = _env_r1_slot21;
 1062733:                                                 r1 = r1.safeUnlink;
 1062734:                                                 r1 = r1.bind(r0)(r2);
 1062735:                                                 return r0;
 1062736:                                             }
 1062737:                                         };
 1062738:                                         r2 = r4.bind(r3)(r2);
 1062739:                                         r1 = _env_r1_slot18;
 1062740:                                         r2 = r1.removeRecordings;
 1062741:                                         r0 = undefined;
 1062742:                                         r1 = a0;
~~~

- Line 1064461; nearest markers: _loop (line 1063864); ?anon_2__loop (line 1063870); ?anon_2__loop (line 1063874); ?anon_0_ (line 1063960); ?anon_0_ (line 1063966)
~~~text
 1064453:                             r35 = r31.i18n;
 1064454:                             r32 = r35.t;
 1064455:                             r32 = r32.bind(r35)(r21);
 1064456:                             r35 = r31.i18n;
 1064457:                             r31 = r35.t;
 1064458:                             r31 = r31.bind(r35)(r20);
 1064459:                             r31 = r33.bind(r34)(r32, r31);
 1064460:                             r30 = _env_r30_slot21;
 1064461:                             r30 = r30.safeUnlink;
 1064462:                             r29 = _env_r29_slot1;
 1064463:                             r30 = r30.bind(r26)(r29);
 1064464:                             _closure1_slot8 = r7;
 1064465:                             r2 = r5;
 1064466:                             _closure1_slot9 = r5;
 1064467: case 1305: // try_end10
 1064468:                             r29 = {'value': null, 'done': false};
 1064469:                             r29[0] = r30;
 1064470:                             return r29;
~~~

- Line 1163794; nearest markers: ?anon_2_syncMetadata (line 1163216); ?anon_2_syncMetadata (line 1163225); buildMeta (line 1163414); ?anon_2_buildMeta (line 1163420); ?anon_2_buildMeta (line 1163431); performBackupUpload (line 1163651); ?anon_2_performBackupUpload (line 1163657); ?anon_2_performBackupUpload (line 1163674)
~~~text
 1163786:                             r2 = r7;
 1163787:                             _closure1_slot19 = r7;
 1163788: case 354: // try_end3
 1163789:                             r39 = {'value': false, 'done': true};
 1163790:                             return r39;
 1163791: case 362: // try_start_4
 1163792:                             r39 = _closure1_slot10;
 1163793:                             r39 = _env_r39_slot6;
 1163794:                             r39 = r39.safeUnlink;
 1163795:                             r38 = _env_r38_slot6;
 1163796:                             r39 = r39.bind(r28)(r38);
 1163797:                             _closure1_slot18 = r8;
 1163798:                             r2 = r5;
 1163799:                             _closure1_slot19 = r5;
 1163800: case 396: // try_end4
 1163801:                             r38 = {'value': null, 'done': false};
 1163802:                             r38[0] = r39;
 1163803:                             return r38;
~~~

- Line 1163828; nearest markers: ?anon_2_syncMetadata (line 1163216); ?anon_2_syncMetadata (line 1163225); buildMeta (line 1163414); ?anon_2_buildMeta (line 1163420); ?anon_2_buildMeta (line 1163431); performBackupUpload (line 1163651); ?anon_2_performBackupUpload (line 1163657); ?anon_2_performBackupUpload (line 1163674)
~~~text
 1163820: case 456: // try_end5
 1163821:                             r40 = _closure1_slot6;
 1163822:                             r39 = {'value': null, 'done': true};
 1163823:                             r39[0] = r40;
 1163824:                             return r39;
 1163825: case 472: // try_start_6
 1163826:                             r39 = _closure1_slot10;
 1163827:                             r39 = _env_r39_slot6;
 1163828:                             r39 = r39.safeUnlink;
 1163829:                             r38 = _env_r38_slot6;
 1163830:                             r39 = r39.bind(r28)(r38);
 1163831:                             _closure1_slot18 = r9;
 1163832:                             r2 = r5;
 1163833:                             _closure1_slot19 = r5;
 1163834: case 506: // try_end6
 1163835:                             r38 = {'value': null, 'done': false};
 1163836:                             r38[0] = r39;
 1163837:                             return r38;
~~~

- Line 1163904; nearest markers: ?anon_2_syncMetadata (line 1163216); ?anon_2_syncMetadata (line 1163225); buildMeta (line 1163414); ?anon_2_buildMeta (line 1163420); ?anon_2_buildMeta (line 1163431); performBackupUpload (line 1163651); ?anon_2_performBackupUpload (line 1163657); ?anon_2_performBackupUpload (line 1163674)
~~~text
 1163896: case 683: // try_end9
 1163897:                             r40 = _closure1_slot13;
 1163898:                             r39 = {'value': null, 'done': true};
 1163899:                             r39[0] = r40;
 1163900:                             return r39;
 1163901: case 699: // try_start_10
 1163902:                             r39 = _closure1_slot10;
 1163903:                             r39 = _env_r39_slot6;
 1163904:                             r39 = r39.safeUnlink;
 1163905:                             r38 = _env_r38_slot6;
 1163906:                             r39 = r39.bind(r28)(r38);
 1163907:                             _closure1_slot18 = r10;
 1163908:                             r2 = r5;
 1163909:                             _closure1_slot19 = r5;
 1163910: case 733: // try_end10
 1163911:                             r38 = {'value': null, 'done': false};
 1163912:                             r38[0] = r39;
 1163913:                             return r38;
~~~

- Line 1163938; nearest markers: buildMeta (line 1163414); ?anon_2_buildMeta (line 1163420); ?anon_2_buildMeta (line 1163431); performBackupUpload (line 1163651); ?anon_2_performBackupUpload (line 1163657); ?anon_2_performBackupUpload (line 1163674)
~~~text
 1163930: case 793: // try_end11
 1163931:                             r40 = _closure1_slot8;
 1163932:                             r39 = {'value': null, 'done': true};
 1163933:                             r39[0] = r40;
 1163934:                             return r39;
 1163935: case 809: // try_start_12
 1163936:                             r39 = _closure1_slot10;
 1163937:                             r39 = _env_r39_slot6;
 1163938:                             r39 = r39.safeUnlink;
 1163939:                             r38 = _env_r38_slot6;
 1163940:                             r39 = r39.bind(r28)(r38);
 1163941:                             _closure1_slot18 = r11;
 1163942:                             r2 = r5;
 1163943:                             _closure1_slot19 = r5;
 1163944: case 843: // try_end12
 1163945:                             r38 = {'value': null, 'done': false};
 1163946:                             r38[0] = r39;
 1163947:                             return r38;
~~~

- Line 1164331; nearest markers: performBackupUpload (line 1163651); ?anon_2_performBackupUpload (line 1163657); ?anon_2_performBackupUpload (line 1163674); resetTimeout (line 1164089)
~~~text
 1164323: case 1507: // try_end16
 1164324:                             r40 = _closure1_slot9;
 1164325:                             r39 = {'value': null, 'done': true};
 1164326:                             r39[0] = r40;
 1164327:                             return r39;
 1164328: case 1523: // try_start_17
 1164329:                             r39 = _closure1_slot10;
 1164330:                             r39 = _env_r39_slot6;
 1164331:                             r39 = r39.safeUnlink;
 1164332:                             r38 = _env_r38_slot6;
 1164333:                             r39 = r39.bind(r28)(r38);
 1164334:                             _closure1_slot18 = r14;
 1164335:                             r2 = r5;
 1164336:                             _closure1_slot19 = r5;
 1164337: case 1557: // try_end17
 1164338:                             r38 = {'value': null, 'done': false};
 1164339:                             r38[0] = r39;
 1164340:                             return r38;
~~~

- Line 1164374; nearest markers: ?anon_2_performBackupUpload (line 1163674); resetTimeout (line 1164089)
~~~text
 1164366: case 1644: // try_end18
 1164367:                             r40 = _closure1_slot15;
 1164368:                             r39 = {'value': null, 'done': true};
 1164369:                             r39[0] = r40;
 1164370:                             return r39;
 1164371: case 1660: // try_start_19
 1164372:                             r39 = _closure1_slot10;
 1164373:                             r39 = _env_r39_slot6;
 1164374:                             r39 = r39.safeUnlink;
 1164375:                             r38 = _env_r38_slot6;
 1164376:                             r39 = r39.bind(r28)(r38);
 1164377:                             _closure1_slot18 = r15;
 1164378:                             r2 = r5;
 1164379:                             _closure1_slot19 = r5;
 1164380: case 1694: // try_end19
 1164381:                             r38 = {'value': null, 'done': false};
 1164382:                             r38[0] = r39;
 1164383:                             return r38;
~~~

- Line 1164629; nearest markers: resetTimeout (line 1164089); ?anon_0_ (line 1164423); ?anon_0_ (line 1164427)
~~~text
 1164621: case 1933: // try_end23
 1164622:                             r40 = _closure1_slot14;
 1164623:                             r39 = {'value': null, 'done': true};
 1164624:                             r39[0] = r40;
 1164625:                             return r39;
 1164626: case 1949: // try_start_24
 1164627:                             r39 = _closure1_slot10;
 1164628:                             r39 = _env_r39_slot6;
 1164629:                             r39 = r39.safeUnlink;
 1164630:                             r38 = _env_r38_slot6;
 1164631:                             r39 = r39.bind(r28)(r38);
 1164632:                             _closure1_slot18 = r18;
 1164633:                             r2 = r5;
 1164634:                             _closure1_slot19 = r5;
 1164635: case 1983: // try_end24
 1164636:                             r38 = {'value': null, 'done': false};
 1164637:                             r38[0] = r39;
 1164638:                             return r38;
~~~

- Line 1164652; nearest markers: resetTimeout (line 1164089); ?anon_0_ (line 1164423); ?anon_0_ (line 1164427)
~~~text
 1164644:                             if(!(r3 !== r5)) { _fun35244_ip = 2179; continue _fun35244 }
 1164645: case 2011:
 1164646:                             var _closure1_slot7 = r0;
 1164647:                             if(!(r3 !== r4)) { _fun35244_ip = 2069; continue _fun35244 }
 1164648: case 2019:
 1164649:                             r38 = _closure1_slot11;
 1164650:                             r39 = _closure1_slot10;
 1164651:                             r39 = _env_r39_slot6;
 1164652:                             r39 = r39.safeUnlink;
 1164653:                             r38 = _env_r38_slot7;
 1164654:                             r39 = r39.bind(r28)(r38);
 1164655:                             _closure1_slot18 = r19;
 1164656:                             r2 = r5;
 1164657:                             _closure1_slot19 = r5;
 1164658: case 2057: // try_end25
 1164659:                             r38 = {'value': null, 'done': false};
 1164660:                             r38[0] = r39;
 1164661:                             return r38;
~~~

- Line 1164686; nearest markers: resetTimeout (line 1164089); ?anon_0_ (line 1164423); ?anon_0_ (line 1164427)
~~~text
 1164678: case 2117: // try_end26
 1164679:                             r40 = _closure1_slot7;
 1164680:                             r39 = {'value': null, 'done': true};
 1164681:                             r39[0] = r40;
 1164682:                             return r39;
 1164683: case 2133: // try_start_27
 1164684:                             r39 = _closure1_slot10;
 1164685:                             r39 = _env_r39_slot6;
 1164686:                             r39 = r39.safeUnlink;
 1164687:                             r38 = _env_r38_slot6;
 1164688:                             r39 = r39.bind(r28)(r38);
 1164689:                             _closure1_slot18 = r20;
 1164690:                             r2 = r5;
 1164691:                             _closure1_slot19 = r5;
 1164692: case 2167: // try_end27
 1164693:                             r38 = {'value': null, 'done': false};
 1164694:                             r38[0] = r39;
 1164695:                             return r38;
~~~

- Line 1164716; nearest markers: resetTimeout (line 1164089); ?anon_0_ (line 1164423); ?anon_0_ (line 1164427)
~~~text
 1164708:                             r42 = r43.error;
 1164709:                             r41 = _env_r38_slot2;
 1164710:                             r40 = r36.HermesInternal;
 1164711:                             r40 = r40.concat;
 1164712:                             r41 = r40.bind(r21)(r41, r22);
 1164713:                             r40 = _env_r38_slot21;
 1164714:                             r40 = r42.bind(r43)(r41, r40);
 1164715:                             r39 = _env_r39_slot6;
 1164716:                             r39 = r39.safeUnlink;
 1164717:                             r38 = _env_r38_slot6;
 1164718:                             r39 = r39.bind(r28)(r38);
 1164719:                             _closure1_slot18 = r7;
 1164720:                             r2 = r5;
 1164721:                             _closure1_slot19 = r5;
 1164722: case 2283: // try_end28
 1164723:                             r38 = {'value': null, 'done': false};
 1164724:                             r38[0] = r39;
 1164725:                             return r38;
~~~

- Line 1164745; nearest markers: resetTimeout (line 1164089); ?anon_0_ (line 1164423); ?anon_0_ (line 1164427)
~~~text
 1164737:                             r38 = r39.bind(r28)(r38);
 1164738: case 2336:
 1164739:                             r38 = _closure1_slot11;
 1164740:                             r39 = _env_r38_slot8;
 1164741:                             if(!r39) { _fun35244_ip = 2769; continue _fun35244 }
 1164742: case 2350:
 1164743:                             r39 = _closure1_slot10;
 1164744:                             r39 = _env_r39_slot6;
 1164745:                             r39 = r39.safeUnlink;
 1164746:                             r38 = _env_r38_slot6;
 1164747:                             r39 = r39.bind(r28)(r38);
 1164748:                             _closure1_slot18 = r23;
 1164749:                             r2 = r5;
 1164750:                             _closure1_slot19 = r5;
 1164751: case 2384: // try_end29
 1164752:                             r38 = {'value': null, 'done': false};
 1164753:                             r38[0] = r39;
 1164754:                             return r38;
~~~

- Omitted 4 further hits.

### BOOT_COMPLETED — 0 source-line hit(s)

### LOCKED_BOOT_COMPLETED — 0 source-line hit(s)

### RECEIVE_BOOT_COMPLETED — 0 source-line hit(s)

## Decoded original 1.72 AndroidManifest.xml

- Package: com.kelvin.sensorapp
- RECEIVE_BOOT_COMPLETED permission: present

### Declared components and intent-filter actions

| Component | Name | Enabled | Exported | Actions |
|---|---|---|---|---|
| activity | com.kelvin.sensorapp.MainActivity | (default) | true | android.intent.action.MAIN; android.intent.action.VIEW; android.intent.action.SEND_MULTIPLE; android.intent.action.VIEW |
| activity-alias | com.kelvin.sensorapp.MainActivityhate_coasters | false | true | android.intent.action.MAIN; android.intent.action.VIEW; android.intent.action.SEND_MULTIPLE; android.intent.action.VIEW |
| activity-alias | com.kelvin.sensorapp.MainActivityhate_colours_and_coasters | false | true | android.intent.action.MAIN; android.intent.action.VIEW; android.intent.action.SEND_MULTIPLE; android.intent.action.VIEW |
| activity-alias | com.kelvin.sensorapp.MainActivitytaron | false | true | android.intent.action.MAIN; android.intent.action.VIEW; android.intent.action.SEND_MULTIPLE; android.intent.action.VIEW |
| activity-alias | com.kelvin.sensorapp.MainActivityswarm | false | true | android.intent.action.MAIN; android.intent.action.VIEW; android.intent.action.SEND_MULTIPLE; android.intent.action.VIEW |
| activity-alias | com.kelvin.sensorapp.MainActivityride_to_happiness | false | true | android.intent.action.MAIN; android.intent.action.VIEW; android.intent.action.SEND_MULTIPLE; android.intent.action.VIEW |
| activity-alias | com.kelvin.sensorapp.MainActivitynemesis | false | true | android.intent.action.MAIN; android.intent.action.VIEW; android.intent.action.SEND_MULTIPLE; android.intent.action.VIEW |
| activity-alias | com.kelvin.sensorapp.MainActivitybig_thunder | false | true | android.intent.action.MAIN; android.intent.action.VIEW; android.intent.action.SEND_MULTIPLE; android.intent.action.VIEW |
| activity-alias | com.kelvin.sensorapp.MainActivityshambahla | false | true | android.intent.action.MAIN; android.intent.action.VIEW; android.intent.action.SEND_MULTIPLE; android.intent.action.VIEW |
| activity | com.facebook.react.devsupport.DevSettingsActivity | (default) | false | — |
| service | expo.modules.audio.service.AudioRecordingService | (default) | false | — |
| service | com.reactlibrary.BackgroundService | (default) | false | — |
| receiver | com.reactlibrary.SenBootReceiver | true | true | android.intent.action.BOOT_COMPLETED |
| receiver | expo.modules.motionactivitytracker.MotionActivityUpdatesReceiver | (default) | false | — |
| provider | com.ReactNativeBlobUtil.Utils.FileProvider | (default) | false | — |
| provider | cl.json.RNShareFileProvider | (default) | false | — |
| service | com.oney.WebRTCModule.MediaProjectionService | (default) | (default) | — |
| provider | expo.modules.filesystem.FileSystemFileProvider | (default) | false | — |
| activity | expo.modules.video.FullscreenPlayerActivity | (default) | (default) | — |
| provider | expo.modules.clipboard.ClipboardFileProvider | (default) | false | — |
| service | expo.modules.location.services.LocationTaskService | (default) | false | — |
| service | expo.modules.location.next.locationForegroundService.LocationForegroundService | (default) | false | — |
| service | expo.modules.notifications.service.ExpoFirebaseMessagingService | (default) | false | com.google.firebase.MESSAGING_EVENT |
| receiver | expo.modules.notifications.service.NotificationsService | true | false | expo.modules.notifications.NOTIFICATION_EVENT; android.intent.action.BOOT_COMPLETED; android.intent.action.REBOOT; android.intent.action.QUICKBOOT_POWERON; com.htc.intent.action.QUICKBOOT_POWERON; android.intent.action.MY_PACKAGE_REPLACED |
| activity | expo.modules.notifications.service.NotificationForwarderActivity | (default) | false | — |
| activity | expo.modules.webbrowser.BrowserProxyActivity | (default) | false | — |
| receiver | com.amazon.device.iap.ResponseReceiver | (default) | true | com.amazon.inapp.purchasing.NOTIFY |
| activity | com.revenuecat.purchases.amazon.purchasing.ProxyAmazonBillingActivity | (default) | (default) | — |
| activity | com.revenuecat.purchases.SimulatedStoreErrorDialogActivity | (default) | (default) | — |
| activity | com.android.billingclient.api.ProxyBillingActivity | (default) | false | — |
| activity | com.android.billingclient.api.ProxyBillingActivityV2 | (default) | false | — |
| provider | androidx.startup.InitializationProvider | (default) | false | — |
| service | androidx.work.impl.background.systemalarm.SystemAlarmService | @bool/enable_system_alarm_service_default | false | — |
| service | androidx.work.impl.background.systemjob.SystemJobService | @bool/enable_system_job_service_default | true | — |
| service | androidx.work.impl.foreground.SystemForegroundService | @bool/enable_system_foreground_service_default | false | — |
| receiver | androidx.work.impl.utils.ForceStopRunnable$BroadcastReceiver | true | false | — |
| receiver | androidx.work.impl.background.systemalarm.ConstraintProxy$BatteryChargingProxy | false | false | android.intent.action.ACTION_POWER_CONNECTED; android.intent.action.ACTION_POWER_DISCONNECTED |
| receiver | androidx.work.impl.background.systemalarm.ConstraintProxy$BatteryNotLowProxy | false | false | android.intent.action.BATTERY_OKAY; android.intent.action.BATTERY_LOW |
| receiver | androidx.work.impl.background.systemalarm.ConstraintProxy$StorageNotLowProxy | false | false | android.intent.action.DEVICE_STORAGE_LOW; android.intent.action.DEVICE_STORAGE_OK |
| receiver | androidx.work.impl.background.systemalarm.ConstraintProxy$NetworkStateProxy | false | false | android.net.conn.CONNECTIVITY_CHANGE |
| receiver | androidx.work.impl.background.systemalarm.RescheduleReceiver | false | false | android.intent.action.BOOT_COMPLETED; android.intent.action.TIME_SET; android.intent.action.TIMEZONE_CHANGED |
| receiver | androidx.work.impl.background.systemalarm.ConstraintProxyUpdateReceiver | @bool/enable_system_alarm_service_default | false | androidx.work.impl.background.systemalarm.UpdateProxies |
| receiver | androidx.work.impl.diagnostics.DiagnosticsReceiver | true | true | androidx.work.diagnostics.REQUEST_DIAGNOSTICS |
| service | androidx.room.MultiInstanceInvalidationService | (default) | false | — |
| service | androidx.camera.core.impl.MetadataHolderService | false | false | — |
| service | com.google.mlkit.common.internal.MlKitComponentDiscoveryService | (default) | false | — |
| provider | com.google.mlkit.common.internal.MlKitInitProvider | (default) | false | — |
| receiver | com.google.firebase.iid.FirebaseInstanceIdReceiver | (default) | true | com.google.android.c2dm.intent.RECEIVE |
| service | com.google.firebase.messaging.FirebaseMessagingService | (default) | false | com.google.firebase.MESSAGING_EVENT |
| service | com.google.firebase.components.ComponentDiscoveryService | (default) | false | — |
| activity | com.google.android.gms.common.api.GoogleApiActivity | (default) | false | — |
| provider | com.google.firebase.provider.FirebaseInitProvider | (default) | false | — |
| provider | io.sentry.android.core.SentryInitProvider | (default) | false | — |
| provider | io.sentry.android.core.SentryPerformanceProvider | (default) | false | — |
| receiver | androidx.profileinstaller.ProfileInstallReceiver | true | true | androidx.profileinstaller.action.INSTALL_PROFILE; androidx.profileinstaller.action.SKIP_FILE; androidx.profileinstaller.action.SAVE_PROFILE; androidx.profileinstaller.action.BENCHMARK_OPERATION |
| service | com.google.android.datatransport.runtime.backends.TransportBackendDiscovery | (default) | false | — |
| service | com.google.android.datatransport.runtime.scheduling.jobscheduling.JobInfoSchedulerService | (default) | false | — |
| receiver | com.google.android.datatransport.runtime.scheduling.jobscheduling.AlarmManagerSchedulerBroadcastReceiver | (default) | false | — |
| provider | io.sentry.ndk.SentryNdkPreloadProvider | (default) | false | — |
| activity | com.google.android.play.core.common.PlayCoreDialogWrapperActivity | (default) | false | — |

### Boot-receiver finding

- Declared receiver components: 15
- Receivers declaring a standard boot action: 3
- com.reactlibrary.SenBootReceiver: android.intent.action.BOOT_COMPLETED
- expo.modules.notifications.service.NotificationsService: android.intent.action.BOOT_COMPLETED, android.intent.action.QUICKBOOT_POWERON
- androidx.work.impl.background.systemalarm.RescheduleReceiver: android.intent.action.BOOT_COMPLETED

### Declared permissions

- android.permission.ACCESS_BACKGROUND_LOCATION
- android.permission.ACCESS_COARSE_LOCATION
- android.permission.ACCESS_FINE_LOCATION
- android.permission.ACCESS_NETWORK_STATE
- android.permission.ACCESS_WIFI_STATE
- android.permission.ACTIVITY_RECOGNITION
- android.permission.BLUETOOTH
- android.permission.BLUETOOTH_ADMIN
- android.permission.BLUETOOTH_CONNECT
- android.permission.BLUETOOTH_SCAN
- android.permission.CAMERA
- android.permission.CHANGE_NETWORK_STATE
- android.permission.CHANGE_WIFI_MULTICAST_STATE
- android.permission.CHANGE_WIFI_STATE
- android.permission.DOWNLOAD_WITHOUT_NOTIFICATION
- android.permission.FOREGROUND_SERVICE
- android.permission.FOREGROUND_SERVICE_LOCATION
- android.permission.FOREGROUND_SERVICE_MICROPHONE
- android.permission.HIGH_SAMPLING_RATE_SENSORS
- android.permission.INTERNET
- android.permission.MODIFY_AUDIO_SETTINGS
- android.permission.POST_NOTIFICATIONS
- android.permission.READ_APP_BADGE
- android.permission.READ_EXTERNAL_STORAGE
- android.permission.RECEIVE_BOOT_COMPLETED
- android.permission.RECORD_AUDIO
- android.permission.SYSTEM_ALERT_WINDOW
- android.permission.VIBRATE
- android.permission.WAKE_LOCK
- android.permission.WRITE_EXTERNAL_STORAGE
- android.permission.WRITE_SETTINGS
- com.anddoes.launcher.permission.UPDATE_COUNT
- com.android.vending.BILLING
- com.google.android.c2dm.permission.RECEIVE
- com.google.android.finsky.permission.BIND_GET_INSTALL_REFERRER_SERVICE
- com.google.android.gms.permission.ACTIVITY_RECOGNITION
- com.htc.launcher.permission.READ_SETTINGS
- com.htc.launcher.permission.UPDATE_SHORTCUT
- com.huawei.android.launcher.permission.CHANGE_BADGE
- com.huawei.android.launcher.permission.READ_SETTINGS
- com.huawei.android.launcher.permission.WRITE_SETTINGS
- com.kelvin.sensorapp.DYNAMIC_RECEIVER_NOT_EXPORTED_PERMISSION
- com.majeur.launcher.permission.UPDATE_BADGE
- com.oppo.launcher.permission.READ_SETTINGS
- com.oppo.launcher.permission.WRITE_SETTINGS
- com.sec.android.provider.badge.permission.READ
- com.sec.android.provider.badge.permission.WRITE
- com.sonyericsson.home.permission.BROADCAST_BADGE
- com.sonymobile.home.permission.PROVIDER_INSERT_BADGE
- me.everything.badger.permission.BADGE_COUNT_READ
- me.everything.badger.permission.BADGE_COUNT_WRITE

## 3. Complete base-APK Smali boot-token scan

Every decoded Smali file is scanned, not only the previously selected acquisition classes. Dependency/library hits are not automatically app-owned boot handling.

- Smali files scanned: 15,895
- Matching Smali lines: 6

| File | Line | Match |
|---|---:|---|
| smali_classes2/com/reactlibrary/SenBootReceiver.smali | 88 | const-string p2, "android.intent.action.BOOT_COMPLETED" |
| smali_classes2/dba.smali | 689 | const-string v0, "android.permission.RECEIVE_BOOT_COMPLETED" |
| smali_classes2/dba.smali | 773 | const-string v0, "RECEIVE_BOOT_COMPLETED" |
| smali_classes2/expo/modules/notifications/service/NotificationsService.smali | 184 | const-string v0, "android.intent.action.QUICKBOOT_POWERON" |
| smali_classes2/expo/modules/notifications/service/NotificationsService.smali | 188 | const-string v1, "com.htc.intent.action.QUICKBOOT_POWERON" |
| smali_classes2/expo/modules/notifications/service/NotificationsService.smali | 192 | const-string v2, "android.intent.action.BOOT_COMPLETED" |

## 4. App-owned boot receiver DEX implementation

- Manifest component: com.reactlibrary.SenBootReceiver
- Enabled: true; exported: true
- Intent actions: android.intent.action.BOOT_COMPLETED
- Declared RECEIVE_BOOT_COMPLETED: yes
- DEX source: smali_classes2/com/reactlibrary/SenBootReceiver.smali (458 lines)

~~~smali
.class public final Lcom/reactlibrary/SenBootReceiver;
.super Landroid/content/BroadcastReceiver;
.source "r8-map-id-320a01d27313c540c3c0c058ba6d4fdf511fdbca18d1671c36bb037e7c477b23"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0018\u00002\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003\u00a8\u0006\u0004"
    }
    d2 = {
        "Lcom/reactlibrary/SenBootReceiver;",
        "Landroid/content/BroadcastReceiver;",
        "<init>",
        "()V",
        "react-native-background-sensors_release"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
    .line 5
    .line 6
    .line 7
    .line 8
    .line 9
    .line 10
    .line 11
    .line 12
    .line 13
    .line 14
    .line 15
    .line 16
    .line 17
    .line 18
    .line 19
    .line 20
    .line 21
    .line 22
    .line 23
    .line 24
    .line 25
    .line 26
    .line 27
.end method


# virtual methods
.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    const-string p2, "android.intent.action.BOOT_COMPLETED"

    .line 12
    .line 13
    const/4 v0, 0x0

    .line 14
    invoke-static {p0, p2, v0}, Lxj8;->l(Ljava/lang/String;Ljava/lang/String;Z)Z

    .line 15
    .line 16
    .line 17
    move-result p0

    .line 18
    if-eqz p0, :cond_0

    .line 19
    .line 20
    invoke-virtual {p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 25
    .line 26
    .line 27
    new-instance p2, Ljava/io/File;

    .line 28
    .line 29
    const-string v0, "boot"

    .line 30
    .line 31
    invoke-direct {p2, p0, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 32
    .line 33
    .line 34
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    .line 35
    .line 36
    .line 37
    move-result p0

    .line 38
    new-instance v0, Ljava/lang/StringBuilder;

    .line 39
    .line 40
    const-string v1, "boot file exists: "

    .line 41
    .line 42
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 43
    .line 44
    .line 45
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 46
    .line 47
    .line 48
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 49
    .line 50
    .line 51
    move-result-object v0

    .line 52
    const-string v1, "sensor"

    .line 53
    .line 54
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 55
    .line 56
    .line 57
    if-eqz p0, :cond_0

    .line 58
    .line 59
    invoke-static {p2}, Ld23;->n(Ljava/io/File;)Ljava/lang/String;

    .line 60
    .line 61
    .line 62
    move-result-object p0

    .line 63
    const-string p2, "launching: "

    .line 64
    .line 65
    invoke-virtual {p2, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 66
    .line 67
    .line 68
    move-result-object p2

    .line 69
    invoke-static {v1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 70
    .line 71
    .line 72
    new-instance p2, Landroid/content/Intent;

    .line 73
    .line 74
    const-string v0, "android.intent.action.VIEW"

    .line 75
    .line 76
    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    .line 77
    .line 78
    .line 79
    move-result-object p0

    .line 80
    invoke-direct {p2, v0, p0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 81
    .line 82
    .line 83
    const/high16 p0, 0x10000000

    .line 84
    .line 85
    invoke-virtual {p2, p0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 86
    .line 87
    .line 88
    invoke-virtual {p1, p2}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 89
    .line 90
    .line 91
    :cond_0
    return-void
    .line 92
    .line 93
    .line 94
    .line 95
    .line 96
    .line 97
    .line 98
    .line 99
    .line 100
    .line 101
    .line 102
    .line 103
    .line 104
    .line 105
    .line 106
    .line 107
    .line 108
    .line 109
    .line 110
    .line 111
    .line 112
    .line 113
    .line 114
    .line 115
    .line 116
    .line 117
    .line 118
    .line 119
    .line 120
    .line 121
    .line 122
    .line 123
    .line 124
    .line 125
    .line 126
    .line 127
    .line 128
    .line 129
    .line 130
    .line 131
    .line 132
    .line 133
    .line 134
    .line 135
    .line 136
    .line 137
    .line 138
    .line 139
    .line 140
    .line 141
    .line 142
    .line 143
    .line 144
    .line 145
    .line 146
    .line 147
    .line 148
    .line 149
    .line 150
    .line 151
    .line 152
    .line 153
    .line 154
    .line 155
    .line 156
    .line 157
    .line 158
    .line 159
    .line 160
    .line 161
    .line 162
    .line 163
    .line 164
    .line 165
    .line 166
    .line 167
    .line 168
    .line 169
    .line 170
    .line 171
    .line 172
    .line 173
    .line 174
    .line 175
    .line 176
    .line 177
    .line 178
    .line 179
    .line 180
    .line 181
    .line 182
    .line 183
    .line 184
    .line 185
    .line 186
    .line 187
    .line 188
    .line 189
    .line 190
    .line 191
    .line 192
    .line 193
    .line 194
    .line 195
    .line 196
    .line 197
    .line 198
    .line 199
    .line 200
    .line 201
    .line 202
    .line 203
    .line 204
    .line 205
    .line 206
    .line 207
    .line 208
    .line 209
    .line 210
    .line 211
    .line 212
    .line 213
    .line 214
    .line 215
    .line 216
    .line 217
    .line 218
    .line 219
    .line 220
    .line 221
    .line 222
    .line 223
    .line 224
    .line 225
    .line 226
    .line 227
    .line 228
    .line 229
    .line 230
    .line 231
    .line 232
    .line 233
    .line 234
    .line 235
    .line 236
    .line 237
    .line 238
    .line 239
    .line 240
    .line 241
    .line 242
    .line 243
    .line 244
    .line 245
    .line 246
    .line 247
    .line 248
    .line 249
    .line 250
    .line 251
    .line 252
    .line 253
    .line 254
    .line 255
    .line 256
    .line 257
    .line 258
    .line 259
    .line 260
    .line 261
    .line 262
    .line 263
    .line 264
    .line 265
    .line 266
    .line 267
    .line 268
    .line 269
    .line 270
    .line 271
    .line 272
    .line 273
    .line 274
    .line 275
    .line 276
    .line 277
    .line 278
    .line 279
    .line 280
    .line 281
    .line 282
    .line 283
    .line 284
    .line 285
    .line 286
    .line 287
    .line 288
    .line 289
    .line 290
    .line 291
    .line 292
    .line 293
    .line 294
    .line 295
    .line 296
    .line 297
    .line 298
    .line 299
    .line 300
    .line 301
    .line 302
    .line 303
    .line 304
    .line 305
    .line 306
    .line 307
.end method
~~~


## 5. Recording-action dispatcher closure binding census

Closure slot IDs are local to the function/environment. The following matches are restricted to the reconstructed parent scope around handleUrl, rather than joining same-numbered slots from unrelated modules.

### Enclosing-module reference at pseudo-source line 684737

~~~text
  684722: case 28:
  684723:                     r2 = r3.internalClear;
  684724:                     r0 = undefined;
  684725:                     r1 = function(a0) {
  684726:                         r0 = 1;
  684727:                         r1 = a0;
  684728:                         r1 = r1 + r0;
  684729:                         return r1;
  684730:                     };
  684731:                     r1 = r2.bind(r3)(r1);
  684732: case 46:
  684733:                     r0 = undefined;
  684734:                     return r0;
  684735:                 }
  684736:             };
  684737:             var _closure0_slot53 = r3;
  684738:             r3 = async function(a0, a1, a2) { // Original name: navigateToStudyId, environment: r4
  684739:                 r0 = undefined;
  684740:                 r2 = undefined;
  684741:                 r2 = arguments;
  684742:                 r4 = r2;
  684743:                 r3 = makeAsyncIterator;
  684744:                 r2 = function* (a0, a1, a2) { // Original name: ?anon_2_navigateToStudyId, environment: r2
  684745:                     r2 = a0;
  684746:                     var _closure1_slot0 = r2;
  684747:                     r2 = a1;
  684748:                     var _closure1_slot1 = r2;
  684749:                     r2 = a2;
  684750:                     var _closure1_slot2 = r2;
  684751:                     r0 = 0;
  684752:                     var _closure1_slot5 = r0;
  684753:                     var _closure1_slot6 = r0;
  684754:                     r1 = function* (a0, a1, a2) { // Original name: ?anon_2_navigateToStudyId, environment: r1
  684755:                         _fun32904: for(var _fun32904_ip = 0; ; ) switch(_fun32904_ip) {
~~~

### Enclosing-module reference at pseudo-source line 689622

~~~text
  689607:                     _fun15543_ip = 1659; continue _fun15543;
  689608: case 929:
  689609:                     r10 = r6.substring;
  689610:                     r9 = 'sensorlogger://key?id=';
  689611:                     r9 = r9.length;
  689612:                     r21 = r10.bind(r6)(r9);
  689613:                     r13 = _closure0_slot51;
  689614:                     r9 = r3.getCustomerId;
  689615:                     r22 = r9.bind(r0)(r8);
  689616:                     r20 = false;
  689617:                     r24 = undefined;
  689618:                     r23 = r4;
  689619:                     r9 = r25[r13](r24, r23, r22, r21, r20);
  689620:                     _fun15543_ip = 1659; continue _fun15543;
  689621: case 980:
  689622:                     r13 = _closure0_slot53;
  689623:                     r10 = 'stop';
  689624:                     r9 = 0;
  689625:                     r9 = r13.bind(r9)(r10);
  689626:                     r14 = r11.navigate;
  689627:                     r13 = 'TopLevelTabBar';
  689628:                     r10 = {'pop': true};
  689629:                     r9 = {'screen': 'Logger'};
  689630:                     r9 = r14.bind(r11)(r13, r9, r10);
  689631:                     _fun15543_ip = 1659; continue _fun15543;
  689632: case 1033:
  689633:                     r13 = _closure0_slot53;
  689634:                     r10 = 'start';
  689635:                     r9 = 0;
  689636:                     r9 = r13.bind(r9)(r10);
  689637:                     r14 = r11.navigate;
  689638:                     r13 = 'TopLevelTabBar';
  689639:                     r10 = {'pop': true};
  689640:                     r9 = {'screen': 'Logger'};
~~~

### Enclosing-module reference at pseudo-source line 689633

~~~text
  689618:                     r23 = r4;
  689619:                     r9 = r25[r13](r24, r23, r22, r21, r20);
  689620:                     _fun15543_ip = 1659; continue _fun15543;
  689621: case 980:
  689622:                     r13 = _closure0_slot53;
  689623:                     r10 = 'stop';
  689624:                     r9 = 0;
  689625:                     r9 = r13.bind(r9)(r10);
  689626:                     r14 = r11.navigate;
  689627:                     r13 = 'TopLevelTabBar';
  689628:                     r10 = {'pop': true};
  689629:                     r9 = {'screen': 'Logger'};
  689630:                     r9 = r14.bind(r11)(r13, r9, r10);
  689631:                     _fun15543_ip = 1659; continue _fun15543;
  689632: case 1033:
  689633:                     r13 = _closure0_slot53;
  689634:                     r10 = 'start';
  689635:                     r9 = 0;
  689636:                     r9 = r13.bind(r9)(r10);
  689637:                     r14 = r11.navigate;
  689638:                     r13 = 'TopLevelTabBar';
  689639:                     r10 = {'pop': true};
  689640:                     r9 = {'screen': 'Logger'};
  689641:                     r9 = r14.bind(r11)(r13, r9, r10);
  689642:                     _fun15543_ip = 1659; continue _fun15543;
  689643: case 1086:
  689644:                     r13 = _closure0_slot53;
  689645:                     r10 = 'toggle';
  689646:                     r9 = 0;
  689647:                     r9 = r13.bind(r9)(r10);
  689648:                     r14 = r11.navigate;
  689649:                     r13 = 'TopLevelTabBar';
  689650:                     r10 = {'pop': true};
  689651:                     r9 = {'screen': 'Logger'};
~~~

### Enclosing-module reference at pseudo-source line 689644

~~~text
  689629:                     r9 = {'screen': 'Logger'};
  689630:                     r9 = r14.bind(r11)(r13, r9, r10);
  689631:                     _fun15543_ip = 1659; continue _fun15543;
  689632: case 1033:
  689633:                     r13 = _closure0_slot53;
  689634:                     r10 = 'start';
  689635:                     r9 = 0;
  689636:                     r9 = r13.bind(r9)(r10);
  689637:                     r14 = r11.navigate;
  689638:                     r13 = 'TopLevelTabBar';
  689639:                     r10 = {'pop': true};
  689640:                     r9 = {'screen': 'Logger'};
  689641:                     r9 = r14.bind(r11)(r13, r9, r10);
  689642:                     _fun15543_ip = 1659; continue _fun15543;
  689643: case 1086:
  689644:                     r13 = _closure0_slot53;
  689645:                     r10 = 'toggle';
  689646:                     r9 = 0;
  689647:                     r9 = r13.bind(r9)(r10);
  689648:                     r14 = r11.navigate;
  689649:                     r13 = 'TopLevelTabBar';
  689650:                     r10 = {'pop': true};
  689651:                     r9 = {'screen': 'Logger'};
  689652:                     r9 = r14.bind(r11)(r13, r9, r10);
  689653:                     _fun15543_ip = 1659; continue _fun15543;
  689654: case 1139:
  689655:                     r13 = _closure0_slot54;
  689656:                     r9 = r3.getCustomerId;
  689657:                     r10 = r9.bind(r0)(r8);
  689658:                     r9 = r3.studyLinkToId;
  689659:                     r9 = r9.bind(r0)(r6);
  689660:                     r9 = r13.bind(r0)(r10, r9, r11);
  689661:                     return r9;
  689662: case 1174:
~~~


## 6. Auto-start state object and consumer census

The deep-link callback is named setAutoStart. It writes the incoming action string to the shared _closure0_slot52 object's action field and calls internalClear with an increment function. This census searches only the same reconstructed parent-module range so closure slot IDs from unrelated modules are not mixed.

### _closure0_slot52 — 2 parent-module hit(s)

- Pseudo-source line 684716; nearest markers: PillButton (line 684265); waitUntilActive (line 684379); finish (line 684441); activateLicense (line 684499); ?anon_2_activateLicense (line 684505); ?anon_2_activateLicense (line 684517); onPress (line 684568); setAutoStart (line 684713)
~~~text
  684705:                     };
  684706:                     return r1;
  684707:                 };
  684708:                 r1 = this;
  684709:                 r2 = r3.bind(r0)(r2, r1, r4);
  684710:                 return r2;
  684711:             };
  684712:             var _closure0_slot51 = r3;
  684713:             r3 = function(a0) { // Original name: setAutoStart, environment: r4
  684714:                 _fun15546: for(var _fun15546_ip = 0; ; ) switch(_fun15546_ip) {
  684715: case 0:
  684716:                     r3 = _closure0_slot52;
  684717:                     r1 = a0;
  684718:                     r3['action'] = r1;
  684719:                     r1 = r3.internalClear;
  684720:                     r0 = null;
  684721:                     if(!(r1 != r0)) { _fun15546_ip = 46; continue _fun15546 }
  684722: case 28:
  684723:                     r2 = r3.internalClear;
  684724:                     r0 = undefined;
  684725:                     r1 = function(a0) {
  684726:                         r0 = 1;
  684727:                         r1 = a0;
  684728:                         r1 = r1 + r0;
  684729:                         return r1;
  684730:                     };
  684731:                     r1 = r2.bind(r3)(r1);
~~~

- Pseudo-source line 689904; nearest markers: onPress (line 689712); ?anon_0_onPress (line 689718); ?anon_0_onPress (line 689722); get (line 689903)
~~~text
  689893:                     r1 = r6.bind(r7)(r1, r5);
  689894:                     r1 = r3.bind(r4)(r2, r1);
  689895: case 1659:
  689896:                     return r0;
  689897:                 }
  689898:             };
  689899:             r6['handleUrl'] = r9;
  689900:             r12 = r3.Object;
  689901:             r11 = r12.defineProperty;
  689902:             r10 = {'enumerable': true, 'get': null};
  689903:             r9 = function() { // Original name: get, environment: r4
  689904:                 r0 = _closure0_slot52;
  689905:                 return r0;
  689906:             };
  689907:             r10[1] = r9;
  689908:             r9 = 'autoStart';
  689909:             r9 = r11.bind(r12)(r6, r9, r10);
  689910:             r9 = function(a0) { // Original name: encodeSsid
  689911:                 _fun15548: for(var _fun15548_ip = 0; ; ) switch(_fun15548_ip) {
  689912: case 0:
  689913:                     r2 = a0;
  689914:                     r1 = null;
  689915:                     if(!(r2 != r1)) { _fun15548_ip = 66; continue _fun15548 }
  689916: case 9:
  689917:                     r4 = r2.indexOf;
  689918:                     r3 = ',';
  689919:                     r3 = r4.bind(r2)(r3);
~~~

### _closure0_slot53 — 4 parent-module hit(s)

- Pseudo-source line 684737; nearest markers: PillButton (line 684265); waitUntilActive (line 684379); finish (line 684441); activateLicense (line 684499); ?anon_2_activateLicense (line 684505); ?anon_2_activateLicense (line 684517); onPress (line 684568); setAutoStart (line 684713)
~~~text
  684726:                         r0 = 1;
  684727:                         r1 = a0;
  684728:                         r1 = r1 + r0;
  684729:                         return r1;
  684730:                     };
  684731:                     r1 = r2.bind(r3)(r1);
  684732: case 46:
  684733:                     r0 = undefined;
  684734:                     return r0;
  684735:                 }
  684736:             };
  684737:             var _closure0_slot53 = r3;
  684738:             r3 = async function(a0, a1, a2) { // Original name: navigateToStudyId, environment: r4
  684739:                 r0 = undefined;
  684740:                 r2 = undefined;
  684741:                 r2 = arguments;
  684742:                 r4 = r2;
  684743:                 r3 = makeAsyncIterator;
  684744:                 r2 = function* (a0, a1, a2) { // Original name: ?anon_2_navigateToStudyId, environment: r2
  684745:                     r2 = a0;
  684746:                     var _closure1_slot0 = r2;
  684747:                     r2 = a1;
  684748:                     var _closure1_slot1 = r2;
  684749:                     r2 = a2;
  684750:                     var _closure1_slot2 = r2;
  684751:                     r0 = 0;
  684752:                     var _closure1_slot5 = r0;
~~~

- Pseudo-source line 689622; nearest markers: usePreventBackIfChanges (line 689207); onPress (line 689243); onPress (line 689256); ActivityProgress (line 689282); get (line 689333); get (line 689343); get (line 689353); handleUrl (line 689360)
~~~text
  689611:                     r9 = r9.length;
  689612:                     r21 = r10.bind(r6)(r9);
  689613:                     r13 = _closure0_slot51;
  689614:                     r9 = r3.getCustomerId;
  689615:                     r22 = r9.bind(r0)(r8);
  689616:                     r20 = false;
  689617:                     r24 = undefined;
  689618:                     r23 = r4;
  689619:                     r9 = r25[r13](r24, r23, r22, r21, r20);
  689620:                     _fun15543_ip = 1659; continue _fun15543;
  689621: case 980:
  689622:                     r13 = _closure0_slot53;
  689623:                     r10 = 'stop';
  689624:                     r9 = 0;
  689625:                     r9 = r13.bind(r9)(r10);
  689626:                     r14 = r11.navigate;
  689627:                     r13 = 'TopLevelTabBar';
  689628:                     r10 = {'pop': true};
  689629:                     r9 = {'screen': 'Logger'};
  689630:                     r9 = r14.bind(r11)(r13, r9, r10);
  689631:                     _fun15543_ip = 1659; continue _fun15543;
  689632: case 1033:
  689633:                     r13 = _closure0_slot53;
  689634:                     r10 = 'start';
  689635:                     r9 = 0;
  689636:                     r9 = r13.bind(r9)(r10);
  689637:                     r14 = r11.navigate;
~~~

- Pseudo-source line 689633; nearest markers: usePreventBackIfChanges (line 689207); onPress (line 689243); onPress (line 689256); ActivityProgress (line 689282); get (line 689333); get (line 689343); get (line 689353); handleUrl (line 689360)
~~~text
  689622:                     r13 = _closure0_slot53;
  689623:                     r10 = 'stop';
  689624:                     r9 = 0;
  689625:                     r9 = r13.bind(r9)(r10);
  689626:                     r14 = r11.navigate;
  689627:                     r13 = 'TopLevelTabBar';
  689628:                     r10 = {'pop': true};
  689629:                     r9 = {'screen': 'Logger'};
  689630:                     r9 = r14.bind(r11)(r13, r9, r10);
  689631:                     _fun15543_ip = 1659; continue _fun15543;
  689632: case 1033:
  689633:                     r13 = _closure0_slot53;
  689634:                     r10 = 'start';
  689635:                     r9 = 0;
  689636:                     r9 = r13.bind(r9)(r10);
  689637:                     r14 = r11.navigate;
  689638:                     r13 = 'TopLevelTabBar';
  689639:                     r10 = {'pop': true};
  689640:                     r9 = {'screen': 'Logger'};
  689641:                     r9 = r14.bind(r11)(r13, r9, r10);
  689642:                     _fun15543_ip = 1659; continue _fun15543;
  689643: case 1086:
  689644:                     r13 = _closure0_slot53;
  689645:                     r10 = 'toggle';
  689646:                     r9 = 0;
  689647:                     r9 = r13.bind(r9)(r10);
  689648:                     r14 = r11.navigate;
~~~

- Pseudo-source line 689644; nearest markers: usePreventBackIfChanges (line 689207); onPress (line 689243); onPress (line 689256); ActivityProgress (line 689282); get (line 689333); get (line 689343); get (line 689353); handleUrl (line 689360)
~~~text
  689633:                     r13 = _closure0_slot53;
  689634:                     r10 = 'start';
  689635:                     r9 = 0;
  689636:                     r9 = r13.bind(r9)(r10);
  689637:                     r14 = r11.navigate;
  689638:                     r13 = 'TopLevelTabBar';
  689639:                     r10 = {'pop': true};
  689640:                     r9 = {'screen': 'Logger'};
  689641:                     r9 = r14.bind(r11)(r13, r9, r10);
  689642:                     _fun15543_ip = 1659; continue _fun15543;
  689643: case 1086:
  689644:                     r13 = _closure0_slot53;
  689645:                     r10 = 'toggle';
  689646:                     r9 = 0;
  689647:                     r9 = r13.bind(r9)(r10);
  689648:                     r14 = r11.navigate;
  689649:                     r13 = 'TopLevelTabBar';
  689650:                     r10 = {'pop': true};
  689651:                     r9 = {'screen': 'Logger'};
  689652:                     r9 = r14.bind(r11)(r13, r9, r10);
  689653:                     _fun15543_ip = 1659; continue _fun15543;
  689654: case 1139:
  689655:                     r13 = _closure0_slot54;
  689656:                     r9 = r3.getCustomerId;
  689657:                     r10 = r9.bind(r0)(r8);
  689658:                     r9 = r3.studyLinkToId;
  689659:                     r9 = r9.bind(r0)(r6);
~~~

### setAutoStart — 1 parent-module hit(s)

- Pseudo-source line 684713; nearest markers: PillButton (line 684265); waitUntilActive (line 684379); finish (line 684441); activateLicense (line 684499); ?anon_2_activateLicense (line 684505); ?anon_2_activateLicense (line 684517); onPress (line 684568); setAutoStart (line 684713)
~~~text
  684702:                             r17 = 'Generator functions may not be called on executing generators';
  684703:                             r0 = throwTypeError(r18);
  684704:                         }
  684705:                     };
  684706:                     return r1;
  684707:                 };
  684708:                 r1 = this;
  684709:                 r2 = r3.bind(r0)(r2, r1, r4);
  684710:                 return r2;
  684711:             };
  684712:             var _closure0_slot51 = r3;
  684713:             r3 = function(a0) { // Original name: setAutoStart, environment: r4
  684714:                 _fun15546: for(var _fun15546_ip = 0; ; ) switch(_fun15546_ip) {
  684715: case 0:
  684716:                     r3 = _closure0_slot52;
  684717:                     r1 = a0;
  684718:                     r3['action'] = r1;
  684719:                     r1 = r3.internalClear;
  684720:                     r0 = null;
  684721:                     if(!(r1 != r0)) { _fun15546_ip = 46; continue _fun15546 }
  684722: case 28:
  684723:                     r2 = r3.internalClear;
  684724:                     r0 = undefined;
  684725:                     r1 = function(a0) {
  684726:                         r0 = 1;
  684727:                         r1 = a0;
  684728:                         r1 = r1 + r0;
~~~

### internalClear — 2 parent-module hit(s)

- Pseudo-source line 684719; nearest markers: PillButton (line 684265); waitUntilActive (line 684379); finish (line 684441); activateLicense (line 684499); ?anon_2_activateLicense (line 684505); ?anon_2_activateLicense (line 684517); onPress (line 684568); setAutoStart (line 684713)
~~~text
  684708:                 r1 = this;
  684709:                 r2 = r3.bind(r0)(r2, r1, r4);
  684710:                 return r2;
  684711:             };
  684712:             var _closure0_slot51 = r3;
  684713:             r3 = function(a0) { // Original name: setAutoStart, environment: r4
  684714:                 _fun15546: for(var _fun15546_ip = 0; ; ) switch(_fun15546_ip) {
  684715: case 0:
  684716:                     r3 = _closure0_slot52;
  684717:                     r1 = a0;
  684718:                     r3['action'] = r1;
  684719:                     r1 = r3.internalClear;
  684720:                     r0 = null;
  684721:                     if(!(r1 != r0)) { _fun15546_ip = 46; continue _fun15546 }
  684722: case 28:
  684723:                     r2 = r3.internalClear;
  684724:                     r0 = undefined;
  684725:                     r1 = function(a0) {
  684726:                         r0 = 1;
  684727:                         r1 = a0;
  684728:                         r1 = r1 + r0;
  684729:                         return r1;
  684730:                     };
  684731:                     r1 = r2.bind(r3)(r1);
  684732: case 46:
  684733:                     r0 = undefined;
  684734:                     return r0;
~~~

- Pseudo-source line 684723; nearest markers: PillButton (line 684265); waitUntilActive (line 684379); finish (line 684441); activateLicense (line 684499); ?anon_2_activateLicense (line 684505); ?anon_2_activateLicense (line 684517); onPress (line 684568); setAutoStart (line 684713)
~~~text
  684712:             var _closure0_slot51 = r3;
  684713:             r3 = function(a0) { // Original name: setAutoStart, environment: r4
  684714:                 _fun15546: for(var _fun15546_ip = 0; ; ) switch(_fun15546_ip) {
  684715: case 0:
  684716:                     r3 = _closure0_slot52;
  684717:                     r1 = a0;
  684718:                     r3['action'] = r1;
  684719:                     r1 = r3.internalClear;
  684720:                     r0 = null;
  684721:                     if(!(r1 != r0)) { _fun15546_ip = 46; continue _fun15546 }
  684722: case 28:
  684723:                     r2 = r3.internalClear;
  684724:                     r0 = undefined;
  684725:                     r1 = function(a0) {
  684726:                         r0 = 1;
  684727:                         r1 = a0;
  684728:                         r1 = r1 + r0;
  684729:                         return r1;
  684730:                     };
  684731:                     r1 = r2.bind(r3)(r1);
  684732: case 46:
  684733:                     r0 = undefined;
  684734:                     return r0;
  684735:                 }
  684736:             };
  684737:             var _closure0_slot53 = r3;
  684738:             r3 = async function(a0, a1, a2) { // Original name: navigateToStudyId, environment: r4
~~~

### autoStart — 1 parent-module hit(s)

- Pseudo-source line 689908; nearest markers: onPress (line 689712); ?anon_0_onPress (line 689718); ?anon_0_onPress (line 689722); get (line 689903)
~~~text
  689897:                 }
  689898:             };
  689899:             r6['handleUrl'] = r9;
  689900:             r12 = r3.Object;
  689901:             r11 = r12.defineProperty;
  689902:             r10 = {'enumerable': true, 'get': null};
  689903:             r9 = function() { // Original name: get, environment: r4
  689904:                 r0 = _closure0_slot52;
  689905:                 return r0;
  689906:             };
  689907:             r10[1] = r9;
  689908:             r9 = 'autoStart';
  689909:             r9 = r11.bind(r12)(r6, r9, r10);
  689910:             r9 = function(a0) { // Original name: encodeSsid
  689911:                 _fun15548: for(var _fun15548_ip = 0; ; ) switch(_fun15548_ip) {
  689912: case 0:
  689913:                     r2 = a0;
  689914:                     r1 = null;
  689915:                     if(!(r2 != r1)) { _fun15548_ip = 66; continue _fun15548 }
  689916: case 9:
  689917:                     r4 = r2.indexOf;
  689918:                     r3 = ',';
  689919:                     r3 = r4.bind(r2)(r3);
  689920:                     r0 = -1;
  689921:                     if(!(r3 === r0)) { _fun15548_ip = 35; continue _fun15548 }
  689922: case 33:
  689923:                     return r2;
~~~

### recordingAction — 0 parent-module hit(s)

### action — 5 parent-module hit(s)

- Pseudo-source line 684718; nearest markers: PillButton (line 684265); waitUntilActive (line 684379); finish (line 684441); activateLicense (line 684499); ?anon_2_activateLicense (line 684505); ?anon_2_activateLicense (line 684517); onPress (line 684568); setAutoStart (line 684713)
~~~text
  684707:                 };
  684708:                 r1 = this;
  684709:                 r2 = r3.bind(r0)(r2, r1, r4);
  684710:                 return r2;
  684711:             };
  684712:             var _closure0_slot51 = r3;
  684713:             r3 = function(a0) { // Original name: setAutoStart, environment: r4
  684714:                 _fun15546: for(var _fun15546_ip = 0; ; ) switch(_fun15546_ip) {
  684715: case 0:
  684716:                     r3 = _closure0_slot52;
  684717:                     r1 = a0;
  684718:                     r3['action'] = r1;
  684719:                     r1 = r3.internalClear;
  684720:                     r0 = null;
  684721:                     if(!(r1 != r0)) { _fun15546_ip = 46; continue _fun15546 }
  684722: case 28:
  684723:                     r2 = r3.internalClear;
  684724:                     r0 = undefined;
  684725:                     r1 = function(a0) {
  684726:                         r0 = 1;
  684727:                         r1 = a0;
  684728:                         r1 = r1 + r0;
  684729:                         return r1;
  684730:                     };
  684731:                     r1 = r2.bind(r3)(r1);
  684732: case 46:
  684733:                     r0 = undefined;
~~~

- Pseudo-source line 688913; nearest markers: NavigationLink (line 688459); onPress (line 688480); ZeroState (line 688557); renderTable (line 688673); onPress (line 688719); onPress (line 688796); ActionButton (line 688907)
~~~text
  688902:                     return r2;
  688903:                 }
  688904:             };
  688905:             r6['renderTable'] = r10;
  688906:             r6['PillButton'] = r9;
  688907:             r9 = function(a0) { // Original name: ActionButton, environment: r4
  688908:                 _fun15536: for(var _fun15536_ip = 0; ; ) switch(_fun15536_ip) {
  688909: case 0:
  688910:                     r1 = a0;
  688911:                     r8 = r1.label;
  688912:                     r9 = r1.icon;
  688913:                     r12 = r1.action;
  688914:                     r3 = r1.disabled;
  688915:                     r7 = r1.loading;
  688916:                     r2 = _closure0_slot10;
  688917:                     r1 = r2.default;
  688918:                     if(r3) { _fun15536_ip = 55; continue _fun15536 }
  688919: case 45:
  688920:                     r11 = r1.grey3;
  688921:                     r10 = r2;
  688922:                     _fun15536_ip = 64; continue _fun15536;
  688923: case 55:
  688924:                     r11 = r1.grey5;
  688925:                     r10 = r2;
  688926: case 64:
  688927:                     r6 = _closure0_slot23;
  688928:                     r3 = r6.jsxs;
~~~

- Pseudo-source line 689225; nearest markers: onPress (line 688796); ActionButton (line 688907); DropdownPill (line 688984); onPress (line 689010); openActionSheet (line 689076); formatText (line 689104); removeSQliteExtension (line 689182); usePreventBackIfChanges (line 689207)
~~~text
  689214:                 r3 = _closure0_slot3;
  689215:                 r3 = r3.usePreventRemove;
  689216:                 r4 = a1;
  689217:                 r0 = !r4;
  689218:                 r1 = undefined;
  689219:                 r2 = function(a0) { // Environment: r2
  689220:                     _fun26244: for(var _fun26244_ip = 0; ; ) switch(_fun26244_ip) {
  689221: case 0:
  689222:                         r1 = a0;
  689223:                         r1 = r1.data;
  689224:                         var _closure2_slot0 = r1;
  689225:                         r3 = r1.action;
  689226:                         r4 = r3.type;
  689227:                         r3 = 'RESET';
  689228:                         if(!(r4 !== r3)) { _fun26244_ip = 172; continue _fun26244 }
  689229: case 40:
  689230:                         r4 = _closure0_slot8;
  689231:                         r7 = r4.Alert;
  689232:                         r6 = r7.alert;
  689233:                         r5 = _closure1_slot1;
  689234:                         r4 = _closure1_slot2;
  689235:                         r8 = {'text': null, 'style': 'cancel', 'onPress': null};
  689236:                         r10 = _closure0_slot11;
  689237:                         r12 = r10.i18n;
  689238:                         r11 = r12.t;
  689239:                         r3 = 'common.continue';
  689240:                         r3 = r11.bind(r12)(r3);
~~~

- Pseudo-source line 689260; nearest markers: DropdownPill (line 688984); onPress (line 689010); openActionSheet (line 689076); formatText (line 689104); removeSQliteExtension (line 689182); usePreventBackIfChanges (line 689207); onPress (line 689243); onPress (line 689256)
~~~text
  689249:                         r3[0] = r8;
  689250:                         r8 = {'text': null, 'style': 'destructive', 'onPress': null};
  689251:                         r12 = r10.i18n;
  689252:                         r11 = r12.t;
  689253:                         r10 = 'common.discard';
  689254:                         r10 = r11.bind(r12)(r10);
  689255:                         r8[0] = r10;
  689256:                         r9 = function() { // Original name: onPress, environment: r9
  689257:                             r2 = _closure1_slot0;
  689258:                             r1 = r2.dispatch;
  689259:                             r0 = _closure2_slot0;
  689260:                             r0 = r0.action;
  689261:                             r0 = r1.bind(r2)(r0);
  689262:                             return r0;
  689263:                         };
  689264:                         r8[2] = r9;
  689265:                         r3[1] = r8;
  689266:                         r3 = r6.bind(r7)(r5, r4, r3);
  689267:                         return r0;
  689268: case 172:
  689269:                         r3 = _closure1_slot0;
  689270:                         r2 = r3.dispatch;
  689271:                         r1 = r1.action;
  689272:                         r1 = r2.bind(r3)(r1);
  689273:                         r0 = undefined;
  689274:                         return r0;
  689275:                     }
~~~

- Pseudo-source line 689271; nearest markers: DropdownPill (line 688984); onPress (line 689010); openActionSheet (line 689076); formatText (line 689104); removeSQliteExtension (line 689182); usePreventBackIfChanges (line 689207); onPress (line 689243); onPress (line 689256)
~~~text
  689260:                             r0 = r0.action;
  689261:                             r0 = r1.bind(r2)(r0);
  689262:                             return r0;
  689263:                         };
  689264:                         r8[2] = r9;
  689265:                         r3[1] = r8;
  689266:                         r3 = r6.bind(r7)(r5, r4, r3);
  689267:                         return r0;
  689268: case 172:
  689269:                         r3 = _closure1_slot0;
  689270:                         r2 = r3.dispatch;
  689271:                         r1 = r1.action;
  689272:                         r1 = r2.bind(r3)(r1);
  689273:                         r0 = undefined;
  689274:                         return r0;
  689275:                     }
  689276:                 };
  689277:                 r0 = !r0;
  689278:                 r2 = r3.bind(r1)(r0, r2);
  689279:                 return r1;
  689280:             };
  689281:             r6['usePreventBackIfChanges'] = r9;
  689282:             r9 = function(a0) { // Original name: ActivityProgress, environment: r4
  689283:                 r1 = a0;
  689284:                 r12 = r1.size;
  689285:                 r10 = r1.fontSize;
  689286:                 r9 = r1.progress;
~~~


## 7. Full-bundle autoStart consumer census

The parent-module census above identifies the exported autoStart getter and setAutoStart writer. This second search follows references across the complete reconstructed 1.72 bundle; cross-module closure slot IDs are not joined, and a string/property hit is only a locator until its call site is read.

### autoStart — 9 full-bundle source-line hit(s)

- Pseudo-source line 689908; nearest markers: get (line 689333); get (line 689343); get (line 689353); handleUrl (line 689360); onPress (line 689712); ?anon_0_onPress (line 689718); ?anon_0_onPress (line 689722); get (line 689903)
~~~text
  689898:             };
  689899:             r6['handleUrl'] = r9;
  689900:             r12 = r3.Object;
  689901:             r11 = r12.defineProperty;
  689902:             r10 = {'enumerable': true, 'get': null};
  689903:             r9 = function() { // Original name: get, environment: r4
  689904:                 r0 = _closure0_slot52;
  689905:                 return r0;
  689906:             };
  689907:             r10[1] = r9;
  689908:             r9 = 'autoStart';
  689909:             r9 = r11.bind(r12)(r6, r9, r10);
  689910:             r9 = function(a0) { // Original name: encodeSsid
  689911:                 _fun15548: for(var _fun15548_ip = 0; ; ) switch(_fun15548_ip) {
  689912: case 0:
  689913:                     r2 = a0;
  689914:                     r1 = null;
  689915:                     if(!(r2 != r1)) { _fun15548_ip = 66; continue _fun15548 }
  689916: case 9:
  689917:                     r4 = r2.indexOf;
  689918:                     r3 = ',';
  689919:                     r3 = r4.bind(r2)(r3);
  689920:                     r0 = -1;
  689921:                     if(!(r3 === r0)) { _fun15548_ip = 35; continue _fun15548 }
~~~

- Pseudo-source line 1156735; nearest markers: removeLink (line 1156292); requestMarkdown (line 1156302); requestCaretRect (line 1156314); get (line 1156346); normalizeMarkdownTextInputStyle (line 1156393); get (line 1156617); toNativeRegexConfig (line 1156628); ConfettiCannon (line 1156700)
~~~text
 1156725: case 74:
 1156726:                     r10 = _closure0_slot5;
 1156727: case 78:
 1156728:                     var _closure1_slot3 = r10;
 1156729:                     r4 = r5.fadeOut;
 1156730:                     if(!(r4 === r1)) { _fun18575_ip = 94; continue _fun18575 }
 1156731: case 92:
 1156732:                     r4 = true;
 1156733: case 94:
 1156734:                     var _closure1_slot4 = r4;
 1156735:                     r13 = r5.autoStart;
 1156736:                     if(!(r13 === r1)) { _fun18575_ip = 110; continue _fun18575 }
 1156737: case 108:
 1156738:                     r13 = true;
 1156739: case 110:
 1156740:                     var _closure1_slot5 = r13;
 1156741:                     r12 = r5.autoStartDelay;
 1156742:                     if(!(r12 === r1)) { _fun18575_ip = 126; continue _fun18575 }
 1156743: case 124:
 1156744:                     r12 = 0;
 1156745: case 126:
 1156746:                     var _closure1_slot6 = r12;
 1156747:                     r7 = r5.onAnimationStart;
 1156748:                     var _closure1_slot7 = r7;
~~~

- Pseudo-source line 1156741; nearest markers: removeLink (line 1156292); requestMarkdown (line 1156302); requestCaretRect (line 1156314); get (line 1156346); normalizeMarkdownTextInputStyle (line 1156393); get (line 1156617); toNativeRegexConfig (line 1156628); ConfettiCannon (line 1156700)
~~~text
 1156731: case 92:
 1156732:                     r4 = true;
 1156733: case 94:
 1156734:                     var _closure1_slot4 = r4;
 1156735:                     r13 = r5.autoStart;
 1156736:                     if(!(r13 === r1)) { _fun18575_ip = 110; continue _fun18575 }
 1156737: case 108:
 1156738:                     r13 = true;
 1156739: case 110:
 1156740:                     var _closure1_slot5 = r13;
 1156741:                     r12 = r5.autoStartDelay;
 1156742:                     if(!(r12 === r1)) { _fun18575_ip = 126; continue _fun18575 }
 1156743: case 124:
 1156744:                     r12 = 0;
 1156745: case 126:
 1156746:                     var _closure1_slot6 = r12;
 1156747:                     r7 = r5.onAnimationStart;
 1156748:                     var _closure1_slot7 = r7;
 1156749:                     r7 = r5.onAnimationEnd;
 1156750:                     var _closure1_slot8 = r7;
 1156751:                     r5 = r5.onAnimationStop;
 1156752:                     var _closure1_slot9 = r5;
 1156753:                     var _closure1_slot10 = r1;
 1156754:                     r7 = _closure0_slot0;
~~~

- Pseudo-source line 1438867; nearest markers: getLocalISOString (line 1438656); findClosestLocation (line 1438717); bufferSensorDataForSparkline (line 1438779)
~~~text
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
~~~

- Pseudo-source line 1438871; nearest markers: getLocalISOString (line 1438656); findClosestLocation (line 1438717); bufferSensorDataForSparkline (line 1438779)
~~~text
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
~~~

- Pseudo-source line 1447262; nearest markers: No nearby function marker.
~~~text
 1447252:                     r39 = r48 != r27;
 1447253:                     _closure1_slot43 = r39;
 1447254:                     r23 = r14 == r27;
 1447255:                     r7 = undefined;
 1447256:                     if(r23) { _fun21628_ip = 2070; continue _fun21628 }
 1447257: case 2064:
 1447258:                     r7 = r14.Watch;
 1447259: case 2070:
 1447260:                     var _closure0_slot72 = r7;
 1447261:                     r7 = _closure0_slot51;
 1447262:                     r23 = r7.autoStart;
 1447263:                     r23['internalClear'] = r29;
 1447264:                     r31 = _closure0_slot3;
 1447265:                     r23 = r31.useIsFocused;
 1447266:                     r36 = r23.bind(r4)();
 1447267:                     _closure1_slot44 = r36;
 1447268:                     r23 = r3.getLocationPrewarm;
 1447269:                     r29 = r23.bind(r4)(r2);
 1447270:                     _closure1_slot45 = r29;
 1447271:                     r23 = r3.getSensorEnabled;
 1447272:                     r47 = 'Location';
 1447273:                     r23 = r23.bind(r4)(r2, r47);
 1447274:                     _closure1_slot46 = r23;
 1447275:                     r51 = r49.useEffect;
~~~

- Pseudo-source line 1448798; nearest markers: ?anon_0_ (line 1448443); onRecordingFinished (line 1448474); onRecordingError (line 1448544); stopVideo (line 1448602); ?anon_0_stopVideo (line 1448608); ?anon_0_stopVideo (line 1448612); headerRight (line 1448730); onPress (line 1448744)
~~~text
 1448788:                             r2 = r3.setOptions;
 1448789:                             r1 = {'headerRight': undefined};
 1448790:                             r1 = r2.bind(r3)(r1);
 1448791:                             r0 = undefined;
 1448792:                             return r0;
 1448793:                         };
 1448794:                         return r0;
 1448795:                     };
 1448796:                     r9 = r63.bind(r49)(r9, r62);
 1448797:                     r9 = r31.bind(r4)(r9);
 1448798:                     r9 = r7.autoStart;
 1448799:                     r9 = r9.action;
 1448800:                     if(!(r9 != r27)) { _fun21628_ip = 2789; continue _fun21628 }
 1448801: case 2676:
 1448802:                     r9 = r7.autoStart;
 1448803:                     r31 = r9.action;
 1448804:                     r7 = r7.autoStart;
 1448805:                     r7['action'] = r27;
 1448806:                     r7 = 'start';
 1448807:                     r7 = r31 === r7;
 1448808:                     if(!r7) { _fun21628_ip = 2714; continue _fun21628 }
 1448809: case 2711:
 1448810:                     r7 = r26;
 1448811: case 2714:
~~~

- Pseudo-source line 1448802; nearest markers: ?anon_0_ (line 1448443); onRecordingFinished (line 1448474); onRecordingError (line 1448544); stopVideo (line 1448602); ?anon_0_stopVideo (line 1448608); ?anon_0_stopVideo (line 1448612); headerRight (line 1448730); onPress (line 1448744)
~~~text
 1448792:                             return r0;
 1448793:                         };
 1448794:                         return r0;
 1448795:                     };
 1448796:                     r9 = r63.bind(r49)(r9, r62);
 1448797:                     r9 = r31.bind(r4)(r9);
 1448798:                     r9 = r7.autoStart;
 1448799:                     r9 = r9.action;
 1448800:                     if(!(r9 != r27)) { _fun21628_ip = 2789; continue _fun21628 }
 1448801: case 2676:
 1448802:                     r9 = r7.autoStart;
 1448803:                     r31 = r9.action;
 1448804:                     r7 = r7.autoStart;
 1448805:                     r7['action'] = r27;
 1448806:                     r7 = 'start';
 1448807:                     r7 = r31 === r7;
 1448808:                     if(!r7) { _fun21628_ip = 2714; continue _fun21628 }
 1448809: case 2711:
 1448810:                     r7 = r26;
 1448811: case 2714:
 1448812:                     if(r7) { _fun21628_ip = 2734; continue _fun21628 }
 1448813: case 2717:
 1448814:                     r9 = 'stop';
 1448815:                     r9 = r31 === r9;
~~~

- Pseudo-source line 1448804; nearest markers: ?anon_0_ (line 1448443); onRecordingFinished (line 1448474); onRecordingError (line 1448544); stopVideo (line 1448602); ?anon_0_stopVideo (line 1448608); ?anon_0_stopVideo (line 1448612); headerRight (line 1448730); onPress (line 1448744)
~~~text
 1448794:                         return r0;
 1448795:                     };
 1448796:                     r9 = r63.bind(r49)(r9, r62);
 1448797:                     r9 = r31.bind(r4)(r9);
 1448798:                     r9 = r7.autoStart;
 1448799:                     r9 = r9.action;
 1448800:                     if(!(r9 != r27)) { _fun21628_ip = 2789; continue _fun21628 }
 1448801: case 2676:
 1448802:                     r9 = r7.autoStart;
 1448803:                     r31 = r9.action;
 1448804:                     r7 = r7.autoStart;
 1448805:                     r7['action'] = r27;
 1448806:                     r7 = 'start';
 1448807:                     r7 = r31 === r7;
 1448808:                     if(!r7) { _fun21628_ip = 2714; continue _fun21628 }
 1448809: case 2711:
 1448810:                     r7 = r26;
 1448811: case 2714:
 1448812:                     if(r7) { _fun21628_ip = 2734; continue _fun21628 }
 1448813: case 2717:
 1448814:                     r9 = 'stop';
 1448815:                     r9 = r31 === r9;
 1448816:                     if(!r9) { _fun21628_ip = 2731; continue _fun21628 }
 1448817: case 2728:
~~~

### setAutoStart — 1 full-bundle source-line hit(s)

- Pseudo-source line 684713; nearest markers: PillButton (line 684265); waitUntilActive (line 684379); finish (line 684441); activateLicense (line 684499); ?anon_2_activateLicense (line 684505); ?anon_2_activateLicense (line 684517); onPress (line 684568); setAutoStart (line 684713)
~~~text
  684703:                             r0 = throwTypeError(r18);
  684704:                         }
  684705:                     };
  684706:                     return r1;
  684707:                 };
  684708:                 r1 = this;
  684709:                 r2 = r3.bind(r0)(r2, r1, r4);
  684710:                 return r2;
  684711:             };
  684712:             var _closure0_slot51 = r3;
  684713:             r3 = function(a0) { // Original name: setAutoStart, environment: r4
  684714:                 _fun15546: for(var _fun15546_ip = 0; ; ) switch(_fun15546_ip) {
  684715: case 0:
  684716:                     r3 = _closure0_slot52;
  684717:                     r1 = a0;
  684718:                     r3['action'] = r1;
  684719:                     r1 = r3.internalClear;
  684720:                     r0 = null;
  684721:                     if(!(r1 != r0)) { _fun15546_ip = 46; continue _fun15546 }
  684722: case 28:
  684723:                     r2 = r3.internalClear;
  684724:                     r0 = undefined;
  684725:                     r1 = function(a0) {
  684726:                         r0 = 1;
~~~

### getAutoStart — 0 full-bundle source-line hit(s)

### internalClear — 6 full-bundle source-line hit(s)

- Pseudo-source line 684719; nearest markers: PillButton (line 684265); waitUntilActive (line 684379); finish (line 684441); activateLicense (line 684499); ?anon_2_activateLicense (line 684505); ?anon_2_activateLicense (line 684517); onPress (line 684568); setAutoStart (line 684713)
~~~text
  684709:                 r2 = r3.bind(r0)(r2, r1, r4);
  684710:                 return r2;
  684711:             };
  684712:             var _closure0_slot51 = r3;
  684713:             r3 = function(a0) { // Original name: setAutoStart, environment: r4
  684714:                 _fun15546: for(var _fun15546_ip = 0; ; ) switch(_fun15546_ip) {
  684715: case 0:
  684716:                     r3 = _closure0_slot52;
  684717:                     r1 = a0;
  684718:                     r3['action'] = r1;
  684719:                     r1 = r3.internalClear;
  684720:                     r0 = null;
  684721:                     if(!(r1 != r0)) { _fun15546_ip = 46; continue _fun15546 }
  684722: case 28:
  684723:                     r2 = r3.internalClear;
  684724:                     r0 = undefined;
  684725:                     r1 = function(a0) {
  684726:                         r0 = 1;
  684727:                         r1 = a0;
  684728:                         r1 = r1 + r0;
  684729:                         return r1;
  684730:                     };
  684731:                     r1 = r2.bind(r3)(r1);
  684732: case 46:
~~~

- Pseudo-source line 684723; nearest markers: PillButton (line 684265); waitUntilActive (line 684379); finish (line 684441); activateLicense (line 684499); ?anon_2_activateLicense (line 684505); ?anon_2_activateLicense (line 684517); onPress (line 684568); setAutoStart (line 684713)
~~~text
  684713:             r3 = function(a0) { // Original name: setAutoStart, environment: r4
  684714:                 _fun15546: for(var _fun15546_ip = 0; ; ) switch(_fun15546_ip) {
  684715: case 0:
  684716:                     r3 = _closure0_slot52;
  684717:                     r1 = a0;
  684718:                     r3['action'] = r1;
  684719:                     r1 = r3.internalClear;
  684720:                     r0 = null;
  684721:                     if(!(r1 != r0)) { _fun15546_ip = 46; continue _fun15546 }
  684722: case 28:
  684723:                     r2 = r3.internalClear;
  684724:                     r0 = undefined;
  684725:                     r1 = function(a0) {
  684726:                         r0 = 1;
  684727:                         r1 = a0;
  684728:                         r1 = r1 + r0;
  684729:                         return r1;
  684730:                     };
  684731:                     r1 = r2.bind(r3)(r1);
  684732: case 46:
  684733:                     r0 = undefined;
  684734:                     return r0;
  684735:                 }
  684736:             };
~~~

- Pseudo-source line 690792; nearest markers: ParamSlider (line 690119); onPress (line 690280); onPress (line 690301); onPress (line 690343); onPress (line 690391); get (line 690569)
~~~text
  690782:             r5 = r5.default;
  690783:             r5 = r5.regularFont;
  690784:             r3[7] = r5;
  690785:             var _closure0_slot45 = r3;
  690786:             r3 = ['prewarm', 'fusedcompass'];
  690787:             var _closure0_slot47 = r3;
  690788:             r3 = {'fn': null};
  690789:             var _closure0_slot48 = r3;
  690790:             r3 = {'fn': null};
  690791:             var _closure0_slot49 = r3;
  690792:             r3 = {'action': null, 'internalClear': null};
  690793:             var _closure0_slot52 = r3;
  690794:             return r1;
  690795:         }
  690796:     };
  690797:     r3 = r8.bind(r2)(r3, r7, r6);
  690798:     r8 = r0.__d;
  690799:     r7 = 1854;
  690800:     r6 = [295, 1816, 1855, 1856, 1857, 1858, 230];
  690801:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
  690802:         _fun1861: for(var _fun1861_ip = 0; ; ) switch(_fun1861_ip) {
  690803: case 0:
  690804:             r7 = a1;
  690805:             r8 = a5;
~~~

- Pseudo-source line 1438868; nearest markers: getLocalISOString (line 1438656); findClosestLocation (line 1438717); bufferSensorDataForSparkline (line 1438779)
~~~text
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
~~~

- Pseudo-source line 1438872; nearest markers: getLocalISOString (line 1438656); findClosestLocation (line 1438717); bufferSensorDataForSparkline (line 1438779)
~~~text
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
~~~

- Pseudo-source line 1447263; nearest markers: No nearby function marker.
~~~text
 1447253:                     _closure1_slot43 = r39;
 1447254:                     r23 = r14 == r27;
 1447255:                     r7 = undefined;
 1447256:                     if(r23) { _fun21628_ip = 2070; continue _fun21628 }
 1447257: case 2064:
 1447258:                     r7 = r14.Watch;
 1447259: case 2070:
 1447260:                     var _closure0_slot72 = r7;
 1447261:                     r7 = _closure0_slot51;
 1447262:                     r23 = r7.autoStart;
 1447263:                     r23['internalClear'] = r29;
 1447264:                     r31 = _closure0_slot3;
 1447265:                     r23 = r31.useIsFocused;
 1447266:                     r36 = r23.bind(r4)();
 1447267:                     _closure1_slot44 = r36;
 1447268:                     r23 = r3.getLocationPrewarm;
 1447269:                     r29 = r23.bind(r4)(r2);
 1447270:                     _closure1_slot45 = r29;
 1447271:                     r23 = r3.getSensorEnabled;
 1447272:                     r47 = 'Location';
 1447273:                     r23 = r23.bind(r4)(r2, r47);
 1447274:                     _closure1_slot46 = r23;
 1447275:                     r51 = r49.useEffect;
 1447276:                     r50 = new Array(4);
~~~

### recordOnBoot — 3 full-bundle source-line hit(s)

- Pseudo-source line 571487; nearest markers: setMeshtasticRadio (line 571377); getWorkflow (line 571391); setWorkflow (line 571410); getEnableSmartName (line 571420); setEnableSmartName (line 571439); getSmartNamePriority (line 571449); setSmartNamePriority (line 571468); getRecordOnBoot (line 571478)
~~~text
  571477:             r6['setSmartNamePriority'] = r11;
  571478:             r11 = function(a0) { // Original name: getRecordOnBoot
  571479:                 _fun13720: for(var _fun13720_ip = 0; ; ) switch(_fun13720_ip) {
  571480: case 0:
  571481:                     r3 = a0;
  571482:                     r0 = null;
  571483:                     r1 = r3 == r0;
  571484:                     r2 = undefined;
  571485:                     if(r1) { _fun13720_ip = 20; continue _fun13720 }
  571486: case 14:
  571487:                     r2 = r3.recordOnBoot;
  571488: case 20:
  571489:                     if(!(r2 == r0)) { _fun13720_ip = 26; continue _fun13720 }
  571490: case 24:
  571491:                     r2 = false;
  571492: case 26:
  571493:                     return r2;
  571494:                 }
  571495:             };
  571496:             r6['getRecordOnBoot'] = r11;
  571497:             r11 = function(a0, a1) { // Original name: setRecordOnBoot
  571498:                 r2 = {'recordOnBoot': null};
  571499:                 r1 = a1;
  571500:                 r2[0] = r1;
~~~

- Pseudo-source line 571498; nearest markers: getWorkflow (line 571391); setWorkflow (line 571410); getEnableSmartName (line 571420); setEnableSmartName (line 571439); getSmartNamePriority (line 571449); setSmartNamePriority (line 571468); getRecordOnBoot (line 571478); setRecordOnBoot (line 571497)
~~~text
  571488: case 20:
  571489:                     if(!(r2 == r0)) { _fun13720_ip = 26; continue _fun13720 }
  571490: case 24:
  571491:                     r2 = false;
  571492: case 26:
  571493:                     return r2;
  571494:                 }
  571495:             };
  571496:             r6['getRecordOnBoot'] = r11;
  571497:             r11 = function(a0, a1) { // Original name: setRecordOnBoot
  571498:                 r2 = {'recordOnBoot': null};
  571499:                 r1 = a1;
  571500:                 r2[0] = r1;
  571501:                 r0 = undefined;
  571502:                 r1 = a0;
  571503:                 r1 = r1.bind(r0)(r2);
  571504:                 return r1;
  571505:             };
  571506:             r6['setRecordOnBoot'] = r11;
  571507:             r11 = function(a0) { // Original name: getStorageLocation
  571508:                 _fun13722: for(var _fun13722_ip = 0; ; ) switch(_fun13722_ip) {
  571509: case 0:
  571510:                     r2 = a0;
  571511:                     r0 = null;
~~~

- Pseudo-source line 1177778; nearest markers: keyExtractor (line 1177493); renderItem (line 1177500); renderSectionHeader (line 1177542); renderSectionFooter (line 1177599); ListFooterComponent (line 1177615); onPress (line 1177625); onPress (line 1177680); onPress (line 1177707)
~~~text
 1177768:                                                     r8 = r5;
 1177769:                                                     r5 = copyDataProperties(r10, r9);
 1177770:                                                     r4['speed'] = r1;
 1177771:                                                     r3[1] = r4;
 1177772:                                                     return r3;
 1177773:                                                 }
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
~~~


## ReactNativeBlobUtil directory/path constants helper (Ll37)

- DEX source: smali/l37.smali (1632 lines)

~~~smali
.class public abstract Ll37;
.super Ljava/lang/Object;
.source "r8-map-id-320a01d27313c540c3c0c058ba6d4fdf511fdbca18d1671c36bb037e7c477b23"


# direct methods
.method public static a(Ljava/io/File;)V
    .locals 5

    .line 1
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const-string v1, "\'"

    .line 6
    .line 7
    if-eqz v0, :cond_1

    .line 8
    .line 9
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    if-eqz v0, :cond_0

    .line 14
    .line 15
    array-length v2, v0

    .line 16
    const/4 v3, 0x0

    .line 17
    :goto_0
    if-ge v3, v2, :cond_1

    .line 18
    .line 19
    aget-object v4, v0, v3

    .line 20
    .line 21
    invoke-static {v4}, Ll37;->a(Ljava/io/File;)V

    .line 22
    .line 23
    .line 24
    add-int/lit8 v3, v3, 0x1

    .line 25
    .line 26
    goto :goto_0

    .line 27
    :cond_0
    new-instance v0, Ljava/lang/NullPointerException;

    .line 28
    .line 29
    new-instance v2, Ljava/lang/StringBuilder;

    .line 30
    .line 31
    const-string v3, "Received null trying to list files of directory \'"

    .line 32
    .line 33
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 34
    .line 35
    .line 36
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 37
    .line 38
    .line 39
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 40
    .line 41
    .line 42
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 43
    .line 44
    .line 45
    move-result-object p0

    .line 46
    invoke-direct {v0, p0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    .line 47
    .line 48
    .line 49
    throw v0

    .line 50
    :cond_1
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 51
    .line 52
    .line 53
    move-result v0

    .line 54
    if-eqz v0, :cond_2

    .line 55
    .line 56
    return-void

    .line 57
    :cond_2
    const-string v0, "Failed to delete \'"

    .line 58
    .line 59
    invoke-static {p0, v1, v0}, Ljn2;->n(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/String;)V

    .line 60
    .line 61
    .line 62
    return-void
    .line 63
    .line 64
    .line 65
    .line 66
    .line 67
    .line 68
    .line 69
    .line 70
    .line 71
.end method

.method public static b(Lcom/facebook/react/bridge/ReactApplicationContext;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    if-eqz p0, :cond_0

    .line 6
    .line 7
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    return-object p0

    .line 12
    :cond_0
    const-string p0, ""

    .line 13
    .line 14
    return-object p0
    .line 15
    .line 16
    .line 17
    .line 18
    .line 19
    .line 20
    .line 21
    .line 22
    .line 23
    .line 24
    .line 25
    .line 26
    .line 27
    .line 28
    .line 29
    .line 30
    .line 31
    .line 32
    .line 33
    .line 34
    .line 35
    .line 36
    .line 37
    .line 38
    .line 39
    .line 40
.end method

.method public static c()Ljava/util/HashMap;
    .locals 3

    .line 1
    new-instance v0, Ljava/util/HashMap;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 4
    .line 5
    .line 6
    sget-object v1, Landroid/os/Environment;->DIRECTORY_DCIM:Ljava/lang/String;

    .line 7
    .line 8
    invoke-static {v1}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    .line 9
    .line 10
    .line 11
    move-result-object v1

    .line 12
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    .line 13
    .line 14
    .line 15
    move-result-object v1

    .line 16
    const-string v2, "LegacyDCIMDir"

    .line 17
    .line 18
    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    sget-object v1, Landroid/os/Environment;->DIRECTORY_PICTURES:Ljava/lang/String;

    .line 22
    .line 23
    invoke-static {v1}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    .line 24
    .line 25
    .line 26
    move-result-object v1

    .line 27
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    const-string v2, "LegacyPictureDir"

    .line 32
    .line 33
    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 34
    .line 35
    .line 36
    sget-object v1, Landroid/os/Environment;->DIRECTORY_MUSIC:Ljava/lang/String;

    .line 37
    .line 38
    invoke-static {v1}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    .line 39
    .line 40
    .line 41
    move-result-object v1

    .line 42
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    .line 43
    .line 44
    .line 45
    move-result-object v1

    .line 46
    const-string v2, "LegacyMusicDir"

    .line 47
    .line 48
    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 49
    .line 50
    .line 51
    sget-object v1, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    .line 52
    .line 53
    invoke-static {v1}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    .line 54
    .line 55
    .line 56
    move-result-object v1

    .line 57
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    .line 58
    .line 59
    .line 60
    move-result-object v1

    .line 61
    const-string v2, "LegacyDownloadDir"

    .line 62
    .line 63
    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 64
    .line 65
    .line 66
    sget-object v1, Landroid/os/Environment;->DIRECTORY_MOVIES:Ljava/lang/String;

    .line 67
    .line 68
    invoke-static {v1}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    .line 69
    .line 70
    .line 71
    move-result-object v1

    .line 72
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    .line 73
    .line 74
    .line 75
    move-result-object v1

    .line 76
    const-string v2, "LegacyMovieDir"

    .line 77
    .line 78
    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 79
    .line 80
    .line 81
    sget-object v1, Landroid/os/Environment;->DIRECTORY_RINGTONES:Ljava/lang/String;

    .line 82
    .line 83
    invoke-static {v1}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    .line 84
    .line 85
    .line 86
    move-result-object v1

    .line 87
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    .line 88
    .line 89
    .line 90
    move-result-object v1

    .line 91
    const-string v2, "LegacyRingtoneDir"

    .line 92
    .line 93
    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 94
    .line 95
    .line 96
    invoke-static {}, Landroid/os/Environment;->getExternalStorageState()Ljava/lang/String;

    .line 97
    .line 98
    .line 99
    move-result-object v1

    .line 100
    const-string v2, "mounted"

    .line 101
    .line 102
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 103
    .line 104
    .line 105
    move-result v1

    .line 106
    const-string v2, "LegacySDCardDir"

    .line 107
    .line 108
    if-eqz v1, :cond_0

    .line 109
    .line 110
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    .line 111
    .line 112
    .line 113
    move-result-object v1

    .line 114
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    .line 115
    .line 116
    .line 117
    move-result-object v1

    .line 118
    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 119
    .line 120
    .line 121
    return-object v0

    .line 122
    :cond_0
    const-string v1, ""

    .line 123
    .line 124
    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 125
    .line 126
    .line 127
    return-object v0
    .line 128
    .line 129
    .line 130
    .line 131
    .line 132
    .line 133
    .line 134
    .line 135
    .line 136
    .line 137
    .line 138
    .line 139
    .line 140
    .line 141
    .line 142
    .line 143
    .line 144
    .line 145
    .line 146
    .line 147
    .line 148
    .line 149
    .line 150
    .line 151
    .line 152
    .line 153
    .line 154
    .line 155
    .line 156
    .line 157
    .line 158
    .line 159
.end method

.method public static d(Lcom/facebook/react/bridge/ReactApplicationContext;)Ljava/util/HashMap;
    .locals 6

    .line 1
    new-instance v0, Ljava/util/HashMap;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    .line 7
    .line 8
    .line 9
    move-result-object v1

    .line 10
    const-string v2, ""

    .line 11
    .line 12
    if-eqz v1, :cond_0

    .line 13
    .line 14
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    move-result-object v1

    .line 18
    goto :goto_0

    .line 19
    :cond_0
    move-object v1, v2

    .line 20
    :goto_0
    const-string v3, "DocumentDir"

    .line 21
    .line 22
    invoke-virtual {v0, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 23
    .line 24
    .line 25
    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    .line 26
    .line 27
    .line 28
    move-result-object v1

    .line 29
    if-eqz v1, :cond_1

    .line 30
    .line 31
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    .line 32
    .line 33
    .line 34
    move-result-object v1

    .line 35
    goto :goto_1

    .line 36
    :cond_1
    move-object v1, v2

    .line 37
    :goto_1
    const-string v3, "CacheDir"

    .line 38
    .line 39
    invoke-virtual {v0, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 40
    .line 41
    .line 42
    sget-object v1, Landroid/os/Environment;->DIRECTORY_DCIM:Ljava/lang/String;

    .line 43
    .line 44
    invoke-static {p0, v1}, Ll37;->b(Lcom/facebook/react/bridge/ReactApplicationContext;Ljava/lang/String;)Ljava/lang/String;

    .line 45
    .line 46
    .line 47
    move-result-object v1

    .line 48
    const-string v3, "DCIMDir"

    .line 49
    .line 50
    invoke-virtual {v0, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 51
    .line 52
    .line 53
    sget-object v1, Landroid/os/Environment;->DIRECTORY_PICTURES:Ljava/lang/String;

    .line 54
    .line 55
    invoke-static {p0, v1}, Ll37;->b(Lcom/facebook/react/bridge/ReactApplicationContext;Ljava/lang/String;)Ljava/lang/String;

    .line 56
    .line 57
    .line 58
    move-result-object v1

    .line 59
    const-string v3, "PictureDir"

    .line 60
    .line 61
    invoke-virtual {v0, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 62
    .line 63
    .line 64
    sget-object v1, Landroid/os/Environment;->DIRECTORY_MUSIC:Ljava/lang/String;

    .line 65
    .line 66
    invoke-static {p0, v1}, Ll37;->b(Lcom/facebook/react/bridge/ReactApplicationContext;Ljava/lang/String;)Ljava/lang/String;

    .line 67
    .line 68
    .line 69
    move-result-object v1

    .line 70
    const-string v3, "MusicDir"

    .line 71
    .line 72
    invoke-virtual {v0, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 73
    .line 74
    .line 75
    sget-object v1, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    .line 76
    .line 77
    invoke-static {p0, v1}, Ll37;->b(Lcom/facebook/react/bridge/ReactApplicationContext;Ljava/lang/String;)Ljava/lang/String;

    .line 78
    .line 79
    .line 80
    move-result-object v1

    .line 81
    const-string v3, "DownloadDir"

    .line 82
    .line 83
    invoke-virtual {v0, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 84
    .line 85
    .line 86
    sget-object v1, Landroid/os/Environment;->DIRECTORY_MOVIES:Ljava/lang/String;

    .line 87
    .line 88
    invoke-static {p0, v1}, Ll37;->b(Lcom/facebook/react/bridge/ReactApplicationContext;Ljava/lang/String;)Ljava/lang/String;

    .line 89
    .line 90
    .line 91
    move-result-object v1

    .line 92
    const-string v3, "MovieDir"

    .line 93
    .line 94
    invoke-virtual {v0, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 95
    .line 96
    .line 97
    sget-object v1, Landroid/os/Environment;->DIRECTORY_RINGTONES:Ljava/lang/String;

    .line 98
    .line 99
    invoke-static {p0, v1}, Ll37;->b(Lcom/facebook/react/bridge/ReactApplicationContext;Ljava/lang/String;)Ljava/lang/String;

    .line 100
    .line 101
    .line 102
    move-result-object v1

    .line 103
    const-string v3, "RingtoneDir"

    .line 104
    .line 105
    invoke-virtual {v0, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 106
    .line 107
    .line 108
    invoke-static {}, Landroid/os/Environment;->getExternalStorageState()Ljava/lang/String;

    .line 109
    .line 110
    .line 111
    move-result-object v1

    .line 112
    const-string v3, "mounted"

    .line 113
    .line 114
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 115
    .line 116
    .line 117
    move-result v1

    .line 118
    const-string v3, "SDCardDir"

    .line 119
    .line 120
    const-string v4, "SDCardApplicationDir"

    .line 121
    .line 122
    if-eqz v1, :cond_3

    .line 123
    .line 124
    const/4 v1, 0x0

    .line 125
    invoke-static {p0, v1}, Ll37;->b(Lcom/facebook/react/bridge/ReactApplicationContext;Ljava/lang/String;)Ljava/lang/String;

    .line 126
    .line 127
    .line 128
    move-result-object v5

    .line 129
    invoke-virtual {v0, v3, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 130
    .line 131
    .line 132
    invoke-virtual {p0, v1}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    .line 133
    .line 134
    .line 135
    move-result-object v1

    .line 136
    if-eqz v1, :cond_2

    .line 137
    .line 138
    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    .line 139
    .line 140
    .line 141
    move-result-object v3

    .line 142
    if-eqz v3, :cond_2

    .line 143
    .line 144
    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    .line 145
    .line 146
    .line 147
    move-result-object v1

    .line 148
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    .line 149
    .line 150
    .line 151
    move-result-object v1

    .line 152
    invoke-virtual {v0, v4, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 153
    .line 154
    .line 155
    goto :goto_2

    .line 156
    :cond_2
    invoke-virtual {v0, v4, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 157
    .line 158
    .line 159
    goto :goto_2

    .line 160
    :cond_3
    invoke-virtual {v0, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 161
    .line 162
    .line 163
    invoke-virtual {v0, v4, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 164
    .line 165
    .line 166
    :goto_2
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    .line 167
    .line 168
    .line 169
    move-result-object p0

    .line 170
    iget-object p0, p0, Landroid/content/pm/ApplicationInfo;->dataDir:Ljava/lang/String;

    .line 171
    .line 172
    const-string v1, "MainBundleDir"

    .line 173
    .line 174
    invoke-virtual {v0, v1, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 175
    .line 176
    .line 177
    const-string p0, "LibraryDir"

    .line 178
    .line 179
    invoke-virtual {v0, p0, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 180
    .line 181
    .line 182
    const-string p0, "ApplicationSupportDir"

    .line 183
    .line 184
    invoke-virtual {v0, p0, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 185
    .line 186
    .line 187
    return-object v0
    .line 188
    .line 189
    .line 190
    .line 191
    .line 192
    .line 193
    .line 194
    .line 195
    .line 196
    .line 197
    .line 198
    .line 199
    .line 200
    .line 201
    .line 202
    .line 203
    .line 204
    .line 205
    .line 206
    .line 207
    .line 208
    .line 209
    .line 210
    .line 211
    .line 212
    .line 213
    .line 214
    .line 215
    .line 216
    .line 217
    .line 218
    .line 219
    .line 220
    .line 221
    .line 222
    .line 223
    .line 224
    .line 225
    .line 226
    .line 227
    .line 228
    .line 229
    .line 230
    .line 231
    .line 232
    .line 233
    .line 234
    .line 235
    .line 236
    .line 237
    .line 238
    .line 239
    .line 240
    .line 241
    .line 242
    .line 243
    .line 244
    .line 245
    .line 246
    .line 247
    .line 248
    .line 249
    .line 250
    .line 251
    .line 252
    .line 253
    .line 254
    .line 255
    .line 256
    .line 257
    .line 258
    .line 259
    .line 260
    .line 261
    .line 262
    .line 263
    .line 264
    .line 265
    .line 266
    .line 267
    .line 268
    .line 269
    .line 270
    .line 271
    .line 272
    .line 273
    .line 274
    .line 275
    .line 276
    .line 277
    .line 278
    .line 279
    .line 280
    .line 281
    .line 282
    .line 283
    .line 284
    .line 285
    .line 286
    .line 287
    .line 288
    .line 289
    .line 290
    .line 291
    .line 292
    .line 293
    .line 294
    .line 295
    .line 296
    .line 297
    .line 298
    .line 299
    .line 300
    .line 301
    .line 302
    .line 303
    .line 304
    .line 305
    .line 306
    .line 307
    .line 308
    .line 309
    .line 310
    .line 311
    .line 312
    .line 313
    .line 314
    .line 315
    .line 316
    .line 317
    .line 318
    .line 319
    .line 320
    .line 321
    .line 322
    .line 323
    .line 324
    .line 325
    .line 326
    .line 327
    .line 328
    .line 329
    .line 330
    .line 331
    .line 332
    .line 333
    .line 334
    .line 335
    .line 336
    .line 337
    .line 338
    .line 339
    .line 340
    .line 341
    .line 342
    .line 343
    .line 344
    .line 345
    .line 346
    .line 347
    .line 348
    .line 349
    .line 350
    .line 351
    .line 352
    .line 353
    .line 354
    .line 355
    .line 356
    .line 357
    .line 358
    .line 359
    .line 360
    .line 361
    .line 362
    .line 363
    .line 364
    .line 365
    .line 366
    .line 367
    .line 368
    .line 369
    .line 370
    .line 371
    .line 372
    .line 373
    .line 374
    .line 375
    .line 376
    .line 377
    .line 378
    .line 379
    .line 380
.end method

.method public static e(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 4
    .line 5
    .line 6
    sget-object v1, Ls37;->b:Lcom/facebook/react/bridge/ReactApplicationContext;

    .line 7
    .line 8
    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    .line 9
    .line 10
    .line 11
    move-result-object v1

    .line 12
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 13
    .line 14
    .line 15
    const-string v1, "/ReactNativeBlobUtilTmp_"

    .line 16
    .line 17
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 18
    .line 19
    .line 20
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 21
    .line 22
    .line 23
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    return-object p0
    .line 28
.end method

.method public static f(Ljava/lang/String;)Ljava/io/InputStream;
    .locals 3

    .line 1
    const-string v0, "bundle-assets://"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    if-eqz v1, :cond_0

    .line 8
    .line 9
    sget-object v1, Ls37;->b:Lcom/facebook/react/bridge/ReactApplicationContext;

    .line 10
    .line 11
    invoke-virtual {v1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    .line 12
    .line 13
    .line 14
    move-result-object v1

    .line 15
    const-string v2, ""

    .line 16
    .line 17
    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object p0

    .line 21
    invoke-virtual {v1, p0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    .line 22
    .line 23
    .line 24
    move-result-object p0

    .line 25
    return-object p0

    .line 26
    :cond_0
    const-string v0, "content://"

    .line 27
    .line 28
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 29
    .line 30
    .line 31
    move-result v0

    .line 32
    if-eqz v0, :cond_1

    .line 33
    .line 34
    sget-object v0, Ls37;->b:Lcom/facebook/react/bridge/ReactApplicationContext;

    .line 35
    .line 36
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    .line 37
    .line 38
    .line 39
    move-result-object v0

    .line 40
    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    .line 41
    .line 42
    .line 43
    move-result-object p0

    .line 44
    invoke-virtual {v0, p0}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    .line 45
    .line 46
    .line 47
    move-result-object p0

    .line 48
    return-object p0

    .line 49
    :cond_1
    new-instance v0, Ljava/io/FileInputStream;

    .line 50
    .line 51
    new-instance v1, Ljava/io/File;

    .line 52
    .line 53
    invoke-static {p0}, Lx37;->d(Ljava/lang/String;)Ljava/lang/String;

    .line 54
    .line 55
    .line 56
    move-result-object p0

    .line 57
    invoke-direct {v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 58
    .line 59
    .line 60
    invoke-direct {v0, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 61
    .line 62
    .line 63
    return-object v0
    .line 64
    .line 65
    .line 66
    .line 67
    .line 68
    .line 69
    .line 70
    .line 71
.end method

.method public static g(Ljava/io/InputStream;)[B
    .locals 4

    .line 1
    const/16 v0, 0x2800

    .line 2
    .line 3
    new-array v0, v0, [B

    .line 4
    .line 5
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    .line 6
    .line 7
    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 8
    .line 9
    .line 10
    :goto_0
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    .line 11
    .line 12
    .line 13
    move-result v2

    .line 14
    const/4 v3, -0x1

    .line 15
    if-eq v2, v3, :cond_0

    .line 16
    .line 17
    const/4 v3, 0x0

    .line 18
    invoke-virtual {v1, v0, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 19
    .line 20
    .line 21
    goto :goto_0

    .line 22
    :cond_0
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    return-object p0
    .line 27
    .line 28
.end method

.method public static h(Ljava/lang/String;)Lcom/facebook/react/bridge/WritableMap;
    .locals 9

    .line 1
    :try_start_0
    invoke-static {p0}, Lx37;->d(Ljava/lang/String;)Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-static {}, Lcom/facebook/react/bridge/Arguments;->createMap()Lcom/facebook/react/bridge/WritableMap;

    .line 6
    .line 7
    .line 8
    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 9
    const/4 v1, 0x0

    .line 10
    const-string v2, "bundle-assets://"

    .line 11
    .line 12
    if-eqz p0, :cond_0

    .line 13
    .line 14
    :try_start_1
    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 15
    .line 16
    .line 17
    move-result v3
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 18
    if-eqz v3, :cond_0

    .line 19
    .line 20
    const/4 v3, 0x1

    .line 21
    goto :goto_0

    .line 22
    :cond_0
    move v3, v1

    .line 23
    :goto_0
    const-string v4, "lastModified"

    .line 24
    .line 25
    const-string v5, "size"

    .line 26
    .line 27
    const-string v6, "type"

    .line 28
    .line 29
    const-string v7, "path"

    .line 30
    .line 31
    const-string v8, "filename"

    .line 32
    .line 33
    if-eqz v3, :cond_1

    .line 34
    .line 35
    :try_start_2
    const-string v3, ""

    .line 36
    .line 37
    invoke-virtual {p0, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    .line 38
    .line 39
    .line 40
    move-result-object v2

    .line 41
    sget-object v3, Ls37;->b:Lcom/facebook/react/bridge/ReactApplicationContext;

    .line 42
    .line 43
    invoke-virtual {v3}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    .line 44
    .line 45
    .line 46
    move-result-object v3

    .line 47
    invoke-virtual {v3, v2}, Landroid/content/res/AssetManager;->openFd(Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    .line 48
    .line 49
    .line 50
    move-result-object v3

    .line 51
    invoke-interface {v0, v8, v2}, Lcom/facebook/react/bridge/WritableMap;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 52
    .line 53
    .line 54
    invoke-interface {v0, v7, p0}, Lcom/facebook/react/bridge/WritableMap;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 55
    .line 56
    .line 57
    const-string p0, "asset"

    .line 58
    .line 59
    invoke-interface {v0, v6, p0}, Lcom/facebook/react/bridge/WritableMap;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 60
    .line 61
    .line 62
    invoke-virtual {v3}, Landroid/content/res/AssetFileDescriptor;->getLength()J

    .line 63
    .line 64
    .line 65
    move-result-wide v2

    .line 66
    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    .line 67
    .line 68
    .line 69
    move-result-object p0

    .line 70
    invoke-interface {v0, v5, p0}, Lcom/facebook/react/bridge/WritableMap;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 71
    .line 72
    .line 73
    invoke-interface {v0, v4, v1}, Lcom/facebook/react/bridge/WritableMap;->putInt(Ljava/lang/String;I)V

    .line 74
    .line 75
    .line 76
    return-object v0

    .line 77
    :cond_1
    new-instance v1, Ljava/io/File;

    .line 78
    .line 79
    invoke-direct {v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 80
    .line 81
    .line 82
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    .line 83
    .line 84
    .line 85
    move-result p0

    .line 86
    if-nez p0, :cond_2

    .line 87
    .line 88
    goto :goto_2

    .line 89
    :cond_2
    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    .line 90
    .line 91
    .line 92
    move-result-object p0

    .line 93
    invoke-interface {v0, v8, p0}, Lcom/facebook/react/bridge/WritableMap;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 94
    .line 95
    .line 96
    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    .line 97
    .line 98
    .line 99
    move-result-object p0

    .line 100
    invoke-interface {v0, v7, p0}, Lcom/facebook/react/bridge/WritableMap;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 101
    .line 102
    .line 103
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    .line 104
    .line 105
    .line 106
    move-result p0

    .line 107
    if-eqz p0, :cond_3

    .line 108
    .line 109
    const-string p0, "directory"

    .line 110
    .line 111
    goto :goto_1

    .line 112
    :cond_3
    const-string p0, "file"

    .line 113
    .line 114
    :goto_1
    invoke-interface {v0, v6, p0}, Lcom/facebook/react/bridge/WritableMap;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 115
    .line 116
    .line 117
    invoke-virtual {v1}, Ljava/io/File;->length()J

    .line 118
    .line 119
    .line 120
    move-result-wide v2

    .line 121
    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    .line 122
    .line 123
    .line 124
    move-result-object p0

    .line 125
    invoke-interface {v0, v5, p0}, Lcom/facebook/react/bridge/WritableMap;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 126
    .line 127
    .line 128
    invoke-virtual {v1}, Ljava/io/File;->lastModified()J

    .line 129
    .line 130
    .line 131
    move-result-wide v1

    .line 132
    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    .line 133
    .line 134
    .line 135
    move-result-object p0

    .line 136
    invoke-interface {v0, v4, p0}, Lcom/facebook/react/bridge/WritableMap;->putString(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 137
    .line 138
    .line 139
    return-object v0

    .line 140
    :catch_0
    :goto_2
    const/4 p0, 0x0

    .line 141
    return-object p0
    .line 142
    .line 143
    .line 144
    .line 145
    .line 146
    .line 147
    .line 148
    .line 149
    .line 150
    .line 151
    .line 152
.end method
~~~


## ReactNativeBlobUtil module delegate (Ls37)

- DEX source: smali/s37.smali (255 lines)

~~~smali
.class public final Ls37;
.super Ljava/lang/Object;
.source "r8-map-id-320a01d27313c540c3c0c058ba6d4fdf511fdbca18d1671c36bb037e7c477b23"


# static fields
.field public static b:Lcom/facebook/react/bridge/ReactApplicationContext;

.field public static final c:Ljava/util/concurrent/ThreadPoolExecutor;

.field public static final d:Ljava/util/concurrent/ThreadPoolExecutor;

.field public static e:Z

.field public static final f:Landroid/util/SparseArray;


# instance fields
.field public final a:Lsv5;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 1
    new-instance v6, Ljava/util/concurrent/LinkedBlockingQueue;

    .line 2
    .line 3
    invoke-direct {v6}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    .line 4
    .line 5
    .line 6
    new-instance v0, Ljava/util/concurrent/ThreadPoolExecutor;

    .line 7
    .line 8
    const/4 v1, 0x5

    .line 9
    const/16 v2, 0xa

    .line 10
    .line 11
    const-wide/16 v3, 0x1388

    .line 12
    .line 13
    sget-object v5, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    .line 14
    .line 15
    invoke-direct/range {v0 .. v6}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;)V

    .line 16
    .line 17
    .line 18
    sput-object v0, Ls37;->c:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 19
    .line 20
    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    .line 21
    .line 22
    invoke-direct {v0}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    .line 23
    .line 24
    .line 25
    new-instance v0, Ljava/util/concurrent/ThreadPoolExecutor;

    .line 26
    .line 27
    const/4 v1, 0x2

    .line 28
    invoke-direct/range {v0 .. v6}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;)V

    .line 29
    .line 30
    .line 31
    sput-object v0, Ls37;->d:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 32
    .line 33
    const/4 v0, 0x0

    .line 34
    sput-boolean v0, Ls37;->e:Z

    .line 35
    .line 36
    new-instance v0, Landroid/util/SparseArray;

    .line 37
    .line 38
    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    .line 39
    .line 40
    .line 41
    sput-object v0, Ls37;->f:Landroid/util/SparseArray;

    .line 42
    .line 43
    return-void
    .line 44
    .line 45
    .line 46
    .line 47
    .line 48
    .line 49
    .line 50
    .line 51
    .line 52
    .line 53
    .line 54
    .line 55
    .line 56
    .line 57
    .line 58
    .line 59
    .line 60
    .line 61
    .line 62
.end method

.method public constructor <init>(Lcom/facebook/react/bridge/ReactApplicationContext;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    sget-object v0, Lkbb;->a:Lsv5;

    .line 5
    .line 6
    if-nez v0, :cond_0

    .line 7
    .line 8
    invoke-static {}, Lkbb;->b()Lrv5;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    new-instance v1, Lsv5;

    .line 13
    .line 14
    invoke-direct {v1, v0}, Lsv5;-><init>(Lrv5;)V

    .line 15
    .line 16
    .line 17
    sput-object v1, Lkbb;->a:Lsv5;

    .line 18
    .line 19
    move-object v0, v1

    .line 20
    :cond_0
    iput-object v0, p0, Ls37;->a:Lsv5;

    .line 21
    .line 22
    new-instance p0, Lk93;

    .line 23
    .line 24
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 25
    .line 26
    .line 27
    invoke-direct {p0}, Ljava/net/CookieHandler;-><init>()V

    .line 28
    .line 29
    .line 30
    iget-object v0, v0, Lsv5;->j:Lpf1;

    .line 31
    .line 32
    check-cast v0, Lqf1;

    .line 33
    .line 34
    new-instance v1, Lva3;

    .line 35
    .line 36
    invoke-direct {v1, p0}, Lva3;-><init>(Ljava/net/CookieHandler;)V

    .line 37
    .line 38
    .line 39
    check-cast v0, Ll07;

    .line 40
    .line 41
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 42
    .line 43
    .line 44
    iput-object v1, v0, Ll07;->a:Lva3;

    .line 45
    .line 46
    sput-object p1, Ls37;->b:Lcom/facebook/react/bridge/ReactApplicationContext;

    .line 47
    .line 48
    new-instance p0, Lp37;

    .line 49
    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    .line 52
    .line 53
    invoke-virtual {p1, p0}, Lcom/facebook/react/bridge/ReactContext;->addActivityEventListener(Lcom/facebook/react/bridge/ActivityEventListener;)V

    .line 54
    .line 55
    .line 56
    return-void
    .line 57
    .line 58
    .line 59
    .line 60
    .line 61
    .line 62
    .line 63
    .line 64
    .line 65
    .line 66
    .line 67
    .line 68
    .line 69
    .line 70
    .line 71
.end method
~~~


## Full DEX DocumentDir token census

- Matching source lines: 1

### smali/l37.smali:538

~~~smali
    .line 19
    :cond_0
    move-object v1, v2

    .line 20
    :goto_0
    const-string v3, "DocumentDir"

    .line 21
    .line 22
    invoke-virtual {v0, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 23
    .line 24
    .line 25
    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;
~~~


## 6. Full DEX Context.getFilesDir() call-site census

- Matching call sites: 31

### smali/androidx/profileinstaller/ProfileInstallReceiver.smali:227

~~~smali
    .line 89
    move-result-object p0
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 90
    invoke-virtual {p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    .line 91
    .line 92
    .line 93
    move-result-object p1

    .line 94
    invoke-static {p0, p1}, Ljda;->b(Landroid/content/pm/PackageInfo;Ljava/io/File;)V

~~~

### smali/androidx/profileinstaller/ProfileInstallReceiver.smali:282

~~~smali

    .line 115
    if-eqz p2, :cond_8

    .line 116
    .line 117
    invoke-virtual {p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    .line 118
    .line 119
    .line 120
    move-result-object p1

    .line 121
    new-instance p2, Ljava/io/File;

~~~

### smali/c0a.smali:1590

~~~smali
    .line 4
    :try_start_0
    new-instance v2, Ljava/io/File;

    .line 5
    .line 6
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    invoke-direct {v2, p0, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

~~~

### smali/com/amazon/a/a/b/b.smali:824

~~~smali
    .line 7
    .line 8
    iget-object v2, p0, Lcom/amazon/a/a/b/b;->g:Landroid/app/Application;

    .line 9
    .line 10
    invoke-virtual {v2}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    .line 11
    .line 12
    .line 13
    move-result-object v2

    .line 14
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

~~~

### smali/com/amazon/a/a/b/b.smali:924

~~~smali
    .line 5
    .line 6
    iget-object p0, p0, Lcom/amazon/a/a/b/b;->g:Landroid/app/Application;

    .line 7
    .line 8
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

~~~

### smali/com/amazon/a/a/b/c.smali:239

~~~smali
    invoke-virtual {v1, v2, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 75
    iget-object p0, p0, Lcom/amazon/a/a/b/c;->I:Ljava/util/HashMap;

    .line 76
    invoke-virtual {p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    .line 77
    const-string v0, "packageFilePath"
~~~

### smali/com/op/sqlite/OPSQLiteModule.smali:357

~~~smali
    .line 34
    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 35
    .line 36
    .line 37
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    .line 38
    .line 39
    .line 40
    move-result-object v1

    .line 41
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

~~~

### smali/jda.smali:2228

~~~smali
    .line 41
    move-result-object v10
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_12

    .line 42
    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    .line 43
    .line 44
    .line 45
    move-result-object v11

    .line 46
    const-string v3, "ProfileInstaller"

~~~

### smali/khb.smali:795

~~~smali
    .line 156
    :goto_2
    goto :goto_1

    .line 157
    :cond_a
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    .line 158
    .line 159
    .line 160
    move-result-object v1

    .line 161
    :goto_3
    if-eqz v1, :cond_0
~~~

### smali/kk6.smali:583

~~~smali
    .line 152
    :try_start_8
    new-instance v3, Ljava/io/File;

    .line 153
    .line 154
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    .line 155
    .line 156
    .line 157
    move-result-object v9

    .line 158
    const-string v10, "profileInstalled"

~~~

### smali/l37.smali:506

~~~smali
    .line 3
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    .line 7
    .line 8
    .line 9
    move-result-object v1

    .line 10
    const-string v2, ""

~~~

### smali/l37.smali:1079

~~~smali
    .line 5
    .line 6
    sget-object v1, Ls37;->b:Lcom/facebook/react/bridge/ReactApplicationContext;

    .line 7
    .line 8
    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    .line 9
    .line 10
    .line 11
    move-result-object v1

    .line 12
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

~~~

### smali/ny2.smali:1343

~~~smali

    .line 75
    if-eqz v5, :cond_2

    .line 76
    .line 77
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    .line 78
    .line 79
    .line 80
    move-result-object v1

    .line 81
    goto :goto_1

~~~

### smali/og6.smali:4002

~~~smali
    .line 24
    .line 25
    iget-object v2, v2, Lw23;->a:Landroid/content/Context;

    .line 26
    .line 27
    invoke-virtual {v2}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    .line 28
    .line 29
    .line 30
    move-result-object v2

    .line 31
    new-instance v3, Ljava/lang/StringBuilder;

~~~

### smali/og6.smali:4612

~~~smali
    .line 69
    .line 70
    iget-object v2, v2, Lw23;->a:Landroid/content/Context;

    .line 71
    .line 72
    invoke-virtual {v2}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    .line 73
    .line 74
    .line 75
    move-result-object v2

    .line 76
    invoke-static {p1, v1, v2}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

~~~

### smali/pb.smali:2916

~~~smali
    .line 85
    .line 86
    .line 87
    move-result-object v1

    .line 88
    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    .line 89
    .line 90
    .line 91
    move-result-object v1

    .line 92
    const-string v3, "datastore/"

~~~

### smali/tx2.smali:254

~~~smali
    .line 2
    .line 3
    iget-object p0, p0, Ltx2;->a:Landroid/content/Context;

    .line 4
    .line 5
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

~~~

### smali/tx2.smali:779

~~~smali
    .line 2
    .line 3
    iget-object p0, p0, Ltx2;->a:Landroid/content/Context;

    .line 4
    .line 5
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    const-string v1, "wearos_assets"

~~~

### smali/w25.smali:2720

~~~smali
    .line 876
    .line 877
    new-instance v6, Landroid/os/StatFs;

    .line 878
    .line 879
    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    .line 880
    .line 881
    .line 882
    move-result-object v7

    .line 883
    invoke-virtual {v7}, Ljava/io/File;->getPath()Ljava/lang/String;

~~~

### smali_classes2/b45.smali:182

~~~smali
    .line 53
    :pswitch_2
    new-instance v0, Ljava/io/File;

    .line 54
    .line 55
    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    .line 56
    .line 57
    .line 58
    move-result-object v1

    .line 59
    const-string v2, "wvdisabled"

~~~

### smali_classes2/ci2.smali:970

~~~smali
    .line 62
    .line 63
    iget-object v6, v5, Lbu9;->b:Lcom/facebook/react/bridge/ReactApplicationContext;

    .line 64
    .line 65
    invoke-virtual {v6}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    .line 66
    .line 67
    .line 68
    move-result-object v6

    .line 69
    const-string v9, "FilesReceived"

~~~

### smali_classes2/com/reactlibrary/SenBootReceiver.smali:107

~~~smali

    .line 18
    if-eqz p0, :cond_0

    .line 19
    .line 20
    invoke-virtual {p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

~~~

### smali_classes2/expo/modules/filesystem/FileSystemPath.smali:1793

~~~smali
    .line 93
    .line 94
    .line 95
    move-result-object p0

    .line 96
    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    .line 97
    .line 98
    .line 99
    move-result-object v6

    .line 100
    invoke-virtual {v0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

~~~

### smali_classes2/expo/modules/kotlin/services/FilePermissionService.smali:102

~~~smali
    .line 13
    .line 14
    .line 15
    move-result-object v3

    .line 16
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    .line 17
    .line 18
    .line 19
    move-result-object v4

    .line 20
    invoke-virtual {v4}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

~~~

### smali_classes2/expo/modules/motionactivitytracker/MotionEventStore.smali:630

~~~smali
    .line 6
    .line 7
    new-instance v0, Ljava/io/File;

    .line 8
    .line 9
    invoke-virtual {p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    .line 10
    .line 11
    .line 12
    move-result-object p1

    .line 13
    const-string v1, "motion_store"

~~~

### smali_classes2/expo/modules/motionactivitytracker/MotionEventStore.smali:1024

~~~smali
    .line 3
    .line 4
    new-instance p0, Ljava/io/File;

    .line 5
    .line 6
    invoke-virtual {p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    .line 7
    .line 8
    .line 9
    move-result-object p1

    .line 10
    const-string v0, "motion_store"

~~~

### smali_classes2/hg1.smali:152

~~~smali

    .line 27
    if-eqz p0, :cond_0

    .line 28
    .line 29
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    .line 30
    .line 31
    .line 32
    move-result-object p0

    .line 33
    invoke-static {p0}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

~~~

### smali_classes2/io/sentry/android/core/c1.smali:88

~~~smali
    .line 9
    .line 10
    new-instance v1, Ljava/io/File;

    .line 11
    .line 12
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    const-string v2, "INSTALLATION"

~~~

### smali_classes2/io/sentry/react/RNSentryModule.smali:8020

~~~smali
    .line 124
    .line 125
    .line 126
    move-result-object v3

    .line 127
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    .line 128
    .line 129
    .line 130
    move-result-object v4

    .line 131
    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

~~~

### smali_classes2/nj.smali:2800

~~~smali
    .line 12
    .line 13
    check-cast p0, Landroid/content/Context;

    .line 14
    .line 15
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

~~~

### smali_classes2/zm9.smali:2078

~~~smali
    .line 858
    .line 859
    iget-object v12, v2, Lbu9;->b:Lcom/facebook/react/bridge/ReactApplicationContext;

    .line 860
    .line 861
    invoke-virtual {v12}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    .line 862
    .line 863
    .line 864
    move-result-object v12

    .line 865
    const-string v14, "FilesReceived"

~~~


## 9. Static conclusion

The original 1.72 base APK declares the app-owned com.reactlibrary.SenBootReceiver as enabled/exported and subscribes it to BOOT_COMPLETED. Its onReceive() checks the action, reads filesDir/boot using d23.n(File), parses the contents as a URI, then launches ACTION_VIEW with FLAG_ACTIVITY_NEW_TASK. It does not directly start a foreground service or register sensors.

The named setupRecordOnBoot routine writes the UTF-8 payload sensorlogger://boot to a captured file path in one branch, and clears the recordOnBoot preference in the other. The Settings toggle persists the Boolean, deletes DocumentDir/boot when disabled, and invokes a captured setup callback on its enabled path after an original-app Study/subscription branch. That product gate is excluded from the local rebuild.

The full Smali source for RNBlobUtil's Ll37.d(ReactApplicationContext) proves that DocumentDir is populated from Context.getFilesDir().getAbsolutePath(). Therefore DocumentDir/boot written by the Settings helper and filesDir/boot read by SenBootReceiver are the same app-private file path.

The JavaScript handleUrl branch recognizes sensorlogger://boot and invokes setAutoStart("toggle") before navigating to Logger; start and stop deep links invoke the same function with start and stop respectively. setAutoStart writes the supplied action string into the shared action object and calls its internalClear update trigger.

LoggerScreen's recording-state hook initializes the current-recording Boolean to false at pseudo-source lines 1,446,507–1,446,522. Its autoStart consumer at 1,448,798–1,448,843 reads the queued action, clears the action field, then applies idempotent rules: start is ignored if already recording; stop is ignored if not recording; toggle always dispatches. The dispatch calls toggleRecording with the current recording-state Boolean.

toggleRecording at 1,440,212 branches on that Boolean: false calls _closure0_slot148, the start helper named runRecordingStart at 1,440,554; true calls _closure0_slot155, the function toggleRecordingEnd declared at 1,444,324 and assigned to that slot at 1,444,835. Therefore the boot URI's toggle action reaches the normal LoggerScreen start path when recording is inactive, and the normal stop path if recording is already active. The receiver still does not start acquisition directly.

This closes the reconstructed static JS/DEX control chain from BOOT_COMPLETED through the marker, ACTION_VIEW, handleUrl, setAutoStart, LoggerScreen state consumer and normal recording start/end coordinator. The exact Settings captured closure _closure1_slot53 → setupRecordOnBoot remains unproven in pseudo-source. No physical-device test confirms that Android delivers the broadcast, allows the Activity launch, or completes a recording start.

**Rebuild scope:** do not reproduce the original Study/subscription gate. Any local boot-start implementation must be designed around current Android platform rules, explicit user opt-in, permission/state restoration and failure-safe acquisition startup.
