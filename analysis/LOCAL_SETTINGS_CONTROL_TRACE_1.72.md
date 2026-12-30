# Sensor Logger Android 1.72 — local settings control trace

**Target:** original Android Sensor Logger 1.72 only.
**Purpose:** connect important local settings UI controls to their callbacks, state setters, input conversions and side effects.
**Implementation scope:** all app-imposed subscription/tier/product restrictions, count quotas and premium export flags are intentionally ignored. Preserve only actual OS/permission, hardware/API, shell/process and filesystem constraints.
**Evidence warning:** this is reconstructed Hermes pseudo-source, not original JavaScript. The numeric labels below are pseudo-source line locators, not raw HBC byte offsets. Verify ambiguous control flow against raw HBC/Smali.

- Input: analysis/original-apk-1.72/original-app-pseudo-1.72.js.gz
- Pseudo-source lines: 1,552,155

## 1. Targeted source windows

### Sampling frequency editor and validation

Pseudo-source range: 1,176,428–1,177,250

Why this window matters: SamplingFrequencyView/SamplingSelector: Max, presets, custom frequency/period conversion, validation and source-specific setter calls.

Function markers near range start: OrderAnnotations (line 1176207); renderItem (line 1176237); onPress (line 1176313); onPress (line 1176340); keyExtractor (line 1176391); onDragEnd (line 1176397); SamplingFrequencyView (line 1176428)

~~~text
 1176428:             r2 = function(a0) { // Original name: SamplingFrequencyView, environment: r3
 1176429:                 r1 = a0;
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
 1176671:                 return r1;
 1176672:             };
 1176673:             var _closure0_slot95 = r2;
 1176674:             r2 = function(a0) { // Original name: SamplingSelector, environment: r3
 1176675:                 _fun18707: for(var _fun18707_ip = 0; ; ) switch(_fun18707_ip) {
 1176676: case 0:
 1176677:                     r10 = a0;
 1176678:                     r31 = r10.heading;
 1176679:                     r19 = r10.value;
 1176680:                     r30 = r10.icon;
 1176681:                     r9 = r10.setValue;
 1176682:                     var _closure1_slot0 = r9;
 1176683:                     r9 = r10.accentColor;
 1176684:                     r36 = r10.minValue;
 1176685:                     var _closure1_slot1 = r36;
 1176686:                     r26 = r10.options;
 1176687:                     var _closure1_slot2 = r26;
 1176688:                     r28 = r10.maxValue;
 1176689:                     var _closure1_slot3 = r28;
 1176690:                     r18 = r10.isInStudy;
 1176691:                     var _closure1_slot4 = r18;
 1176692:                     r5 = undefined;
 1176693:                     var _closure1_slot5 = r5;
 1176694:                     var _closure1_slot6 = r5;
 1176695:                     var _closure1_slot7 = r5;
 1176696:                     var _closure1_slot8 = r5;
 1176697:                     r23 = _closure0_slot4;
 1176698:                     r11 = r23.default;
 1176699:                     r10 = r11.useState;
 1176700:                     r6 = false;
 1176701:                     r12 = r10.bind(r11)(r6);
 1176702:                     r11 = r12;
 1176703:                     r10 = r11[Symbol.iterator];
 1176704:                     r11 = r10().next;
 1176705:                     r12 = r11;
 1176706:                     r12 = r12().value;
 1176707:                     r13 = r10;
 1176708:                     r7 = r13 === r5;
 1176709:                     r34 = undefined;
 1176710:                     if(r7) { _fun18707_ip = 146; continue _fun18707 }
 1176711: case 143:
 1176712:                     r34 = r12;
 1176713: case 146:
 1176714:                     r29 = undefined;
 1176715:                     if(r7) { _fun18707_ip = 176; continue _fun18707 }
 1176716: case 151:
 1176717:                     r11 = r11().value;
 1176718:                     r12 = r10;
 1176719:                     r8 = r12 === r5;
 1176720:                     r29 = undefined;
 1176721:                     r7 = r8;
 1176722:                     if(r8) { _fun18707_ip = 176; continue _fun18707 }
 1176723: case 170:
 1176724:                     r29 = r11;
 1176725:                     r7 = r8;
 1176726: case 176:
 1176727:                     _closure1_slot5 = r29;
 1176728:                     if(r7) { _fun18707_ip = 186; continue _fun18707 }
 1176729: case 183:
 1176730:                     r10.return();
 1176731: case 186:
 1176732:                     r11 = r23.default;
 1176733:                     r10 = r11.useState;
 1176734:                     r12 = r10.bind(r11)(r6);
 1176735:                     r11 = r12;
 1176736:                     r10 = r11[Symbol.iterator];
 1176737:                     r11 = r10().next;
 1176738:                     r12 = r11;
 1176739:                     r12 = r12().value;
 1176740:                     r13 = r10;
 1176741:                     r6 = r13 === r5;
 1176742:                     r27 = undefined;
 1176743:                     if(r6) { _fun18707_ip = 229; continue _fun18707 }
 1176744: case 226:
 1176745:                     r27 = r12;
 1176746: case 229:
 1176747:                     r16 = undefined;
 1176748:                     if(r6) { _fun18707_ip = 259; continue _fun18707 }
 1176749: case 234:
 1176750:                     r11 = r11().value;
 1176751:                     r12 = r10;
 1176752:                     r7 = r12 === r5;
 1176753:                     r16 = undefined;
 1176754:                     r6 = r7;
 1176755:                     if(r7) { _fun18707_ip = 259; continue _fun18707 }
 1176756: case 253:
 1176757:                     r16 = r11;
 1176758:                     r6 = r7;
 1176759: case 259:
 1176760:                     _closure1_slot6 = r16;
 1176761:                     if(r6) { _fun18707_ip = 269; continue _fun18707 }
 1176762: case 266:
 1176763:                     r10.return();
 1176764: case 269:
 1176765:                     r3 = 0;
 1176766:                     r6 = r19 === r3;
 1176767:                     if(r6) { _fun18707_ip = 479; continue _fun18707 }
 1176768: case 281:
 1176769:                     r1 = 1000;
 1176770:                     if(!(!(r19 < r1))) { _fun18707_ip = 418; continue _fun18707 }
 1176771: case 294:
 1176772:                     r0 = 60000;
 1176773:                     if(!(!(r19 < r0))) { _fun18707_ip = 361; continue _fun18707 }
 1176774: case 304:
 1176775:                     r24 = _closure0_slot36;
 1176776:                     r13 = r24.i18n;
 1176777:                     r12 = r13.t;
 1176778:                     r11 = {'minutes': null};
 1176779:                     r2 = r19 / r0;
 1176780:                     r10 = r2.toFixed;
 1176781:                     r0 = 1;
 1176782:                     r10 = r10.bind(r2)(r0);
 1176783:                     r11[0] = r10;
 1176784:                     r10 = 'settings.samplingFrequencies.upToMin';
 1176785:                     r25 = r12.bind(r13)(r10, r11);
 1176786:                     _fun18707_ip = 505; continue _fun18707;
 1176787: case 361:
 1176788:                     r10 = _closure0_slot36;
 1176789:                     r14 = r10.i18n;
 1176790:                     r13 = r14.t;
 1176791:                     r12 = {'seconds': null};
 1176792:                     r2 = r19 / r1;
 1176793:                     r11 = r2.toFixed;
 1176794:                     r0 = 1;
 1176795:                     r11 = r11.bind(r2)(r0);
 1176796:                     r12[0] = r11;
 1176797:                     r11 = 'settings.samplingFrequencies.upToSec';
 1176798:                     r25 = r13.bind(r14)(r11, r12);
 1176799:                     r24 = r10;
 1176800:                     _fun18707_ip = 505; continue _fun18707;
 1176801: case 418:
 1176802:                     r10 = _closure0_slot36;
 1176803:                     r14 = r10.i18n;
 1176804:                     r13 = r14.t;
 1176805:                     r12 = {'frequency': null};
 1176806:                     r1 = r19 / r1;
 1176807:                     r0 = 1;
 1176808:                     r1 = r0 / r1;
 1176809:                     r11 = r1.toFixed;
 1176810:                     r11 = r11.bind(r1)(r0);
 1176811:                     r12[0] = r11;
 1176812:                     r11 = 'settings.samplingFrequencies.upToHz';
 1176813:                     r25 = r13.bind(r14)(r11, r12);
 1176814:                     r24 = r10;
 1176815:                     _fun18707_ip = 505; continue _fun18707;
 1176816: case 479:
 1176817:                     r10 = _closure0_slot36;
 1176818:                     r13 = r10.i18n;
 1176819:                     r12 = r13.t;
 1176820:                     r11 = 'settings.samplingFrequencies.maxLabel';
 1176821:                     r25 = r12.bind(r13)(r11);
 1176822:                     r24 = r10;
 1176823: case 505:
 1176824:                     r1 = 1000;
 1176825:                     r2 = r1 / r36;
 1176826:                     _closure1_slot7 = r2;
 1176827:                     r4 = r1 / r28;
 1176828:                     _closure1_slot8 = r4;
 1176829:                     r12 = r24.i18n;
 1176830:                     r11 = r12.t;
 1176831:                     r10 = 'settings.samplingFrequencies.max';
 1176832:                     r10 = r11.bind(r12)(r10);
 1176833:                     r21 = new Array(2);
 1176834:                     r21[0] = r10;
 1176835:                     r11 = r26.map;
 1176836:                     r10 = function(a0) { // Environment: r17
 1176837:                         r1 = _closure0_slot28;
 1176838:                         r2 = r1.formatSpeed;
 1176839:                         r0 = undefined;
 1176840:                         r1 = a0;
 1176841:                         r1 = r2.bind(r0)(r1);
 1176842:                         return r1;
 1176843:                     };
 1176844:                     r40 = r11.bind(r26)(r10);
 1176845:                     r1 = 1;
 1176846:                     r41 = r21;
 1176847:                     r39 = r1;
 1176848:                     r0 = arraySpread(r42, r41, r40);
 1176849:                     r12 = r24.i18n;
 1176850:                     r11 = r12.t;
 1176851:                     r10 = 'settings.samplingFrequencies.custom';
 1176852:                     r10 = r11.bind(r12)(r10);
 1176853:                     r21[0] = r10;
 1176854:                     r20 = _closure0_slot42;
 1176855:                     r11 = r20.jsxs;
 1176856:                     r10 = r20.Fragment;
 1176857:                     r15 = r20.jsx;
 1176858:                     r13 = _closure0_slot24;
 1176859:                     r14 = r13.Prompt;
 1176860:                     r12 = {'title': null, 'message': null, 'onSubmit': null, 'keyboardType': 'decimal-pad', 'submitButtonText': null, 'cancelButtonText': null, 'isVisible': null, 'setDialog': null};
 1176861:                     r33 = r24.i18n;
 1176862:                     r32 = r33.t;
 1176863:                     r35 = 'settings.samplingFrequencies.customSamplingTitle';
 1176864:                     r32 = r32.bind(r33)(r35);
 1176865:                     r12[0] = r32;
 1176866:                     r38 = r24.i18n;
 1176867:                     r37 = r38.t;
 1176868:                     r33 = {'min': null, 'max': null};
 1176869:                     r32 = r4.toFixed;
 1176870:                     r0 = 5;
 1176871:                     r32 = r32.bind(r4)(r0);
 1176872:                     r33[0] = r32;
 1176873:                     r32 = r2.toFixed;
 1176874:                     r0 = 2;
 1176875:                     r32 = r32.bind(r2)(r0);
 1176876:                     r33[1] = r32;
 1176877:                     r32 = 'settings.samplingFrequencies.frequencyPromptMessage';
 1176878:                     r32 = r37.bind(r38)(r32, r33);
 1176879:                     r12[1] = r32;
 1176880:                     r32 = function(a0) { // Original name: onSubmit, environment: r22
 1176881:                         _fun28917: for(var _fun28917_ip = 0; ; ) switch(_fun28917_ip) {
 1176882: case 0:
 1176883:                             r5 = _closure1_slot4;
 1176884:                             if(r5) { _fun28917_ip = 263; continue _fun28917 }
 1176885: case 13:
 1176886:                             r6 = a0;
 1176887:                             r5 = global;
 1176888:                             r5 = r5.parseFloat;
 1176889:                             r1 = undefined;
 1176890:                             r5 = r5.bind(r1)(r6);
 1176891:                             r3 = _closure1_slot7;
 1176892:                             if(!(!(r5 > r3))) { _fun28917_ip = 167; continue _fun28917 }
 1176893: case 42:
 1176894:                             r2 = _closure1_slot8;
 1176895:                             if(!(!(r5 < r2))) { _fun28917_ip = 71; continue _fun28917 }
 1176896: case 50:
 1176897:                             r4 = _closure1_slot0;
 1176898:                             r0 = 1000;
 1176899:                             r0 = r0 / r5;
 1176900:                             r4 = r4.bind(r1)(r0);
 1176901:                             return r1;
 1176902: case 71:
 1176903:                             r5 = _closure0_slot6;
 1176904:                             r7 = r5.Alert;
 1176905:                             r6 = r7.alert;
 1176906:                             r5 = _closure0_slot36;
 1176907:                             r9 = r5.i18n;
 1176908:                             r8 = r9.t;
 1176909:                             r5 = 'settings.samplingFrequencies.invalidFrequencyTitle';
 1176910:                             r5 = r8.bind(r9)(r5);
 1176911:                             r4 = _closure0_slot36;
 1176912:                             r10 = r4.i18n;
 1176913:                             r9 = r10.t;
 1176914:                             r8 = {'min': null};
 1176915:                             r4 = r2.toFixed;
 1176916:                             r0 = 5;
 1176917:                             r4 = r4.bind(r2)(r0);
 1176918:                             r8[0] = r4;
 1176919:                             r4 = 'settings.samplingFrequencies.minFrequencyNotMet';
 1176920:                             r4 = r9.bind(r10)(r4, r8);
 1176921:                             r4 = r6.bind(r7)(r5, r4);
 1176922:                             return r1;
 1176923: case 167:
 1176924:                             r5 = _closure0_slot6;
 1176925:                             r7 = r5.Alert;
 1176926:                             r6 = r7.alert;
 1176927:                             r5 = _closure0_slot36;
 1176928:                             r9 = r5.i18n;
 1176929:                             r8 = r9.t;
 1176930:                             r5 = 'settings.samplingFrequencies.invalidFrequencyTitle';
 1176931:                             r5 = r8.bind(r9)(r5);
 1176932:                             r4 = _closure0_slot36;
 1176933:                             r10 = r4.i18n;
 1176934:                             r9 = r10.t;
 1176935:                             r8 = {'max': null};
 1176936:                             r4 = r3.toFixed;
 1176937:                             r0 = 2;
 1176938:                             r4 = r4.bind(r3)(r0);
 1176939:                             r8[0] = r4;
 1176940:                             r4 = 'settings.samplingFrequencies.maxFrequencyExceeded';
 1176941:                             r4 = r9.bind(r10)(r4, r8);
 1176942:                             r4 = r6.bind(r7)(r5, r4);
 1176943:                             return r1;
 1176944: case 263:
 1176945:                             r4 = _closure0_slot28;
 1176946:                             r4 = r4.alertInStudy;
 1176947:                             r1 = undefined;
 1176948:                             r4 = r4.bind(r1)();
 1176949:                             return r1;
 1176950:                         }
 1176951:                     };
 1176952:                     r12[2] = r32;
 1176953:                     r37 = r24.i18n;
 1176954:                     r32 = r37.t;
 1176955:                     r33 = 'common.done';
 1176956:                     r32 = r32.bind(r37)(r33);
 1176957:                     r12[4] = r32;
 1176958:                     r38 = r24.i18n;
 1176959:                     r37 = r38.t;
 1176960:                     r32 = 'common.cancel';
 1176961:                     r37 = r37.bind(r38)(r32);
 1176962:                     r12[5] = r37;
 1176963:                     r12[6] = r34;
 1176964:                     r12[7] = r29;
 1176965:                     r14 = r15.bind(r5)(r14, r12);
 1176966:                     r12 = new Array(5);
 1176967:                     r12[0] = r14;
 1176968:                     r15 = r20.jsx;
 1176969:                     r14 = r13.Prompt;
 1176970:                     r13 = {'title': null, 'message': null, 'onSubmit': null, 'keyboardType': 'decimal-pad', 'submitButtonText': null, 'cancelButtonText': null, 'isVisible': null, 'setDialog': null};
 1176971:                     r34 = r24.i18n;
 1176972:                     r29 = r34.t;
 1176973:                     r29 = r29.bind(r34)(r35);
 1176974:                     r13[0] = r29;
 1176975:                     r35 = r24.i18n;
 1176976:                     r34 = r35.t;
 1176977:                     r29 = {'min': null, 'max': null};
 1176978:                     r29[0] = r36;
 1176979:                     r29[1] = r28;
 1176980:                     r28 = 'settings.samplingFrequencies.periodPromptMessage';
 1176981:                     r28 = r34.bind(r35)(r28, r29);
 1176982:                     r13[1] = r28;
 1176983:                     r28 = function(a0) { // Original name: onSubmit, environment: r22
 1176984:                         _fun28918: for(var _fun28918_ip = 0; ; ) switch(_fun28918_ip) {
 1176985: case 0:
 1176986:                             r2 = _closure1_slot4;
 1176987:                             if(r2) { _fun28918_ip = 144; continue _fun28918 }
 1176988: case 13:
 1176989:                             r3 = a0;
 1176990:                             r2 = global;
 1176991:                             r2 = r2.parseFloat;
 1176992:                             r0 = undefined;
 1176993:                             r3 = r2.bind(r0)(r3);
 1176994:                             r8 = _closure1_slot1;
 1176995:                             if(!(!(r3 < r8))) { _fun28918_ip = 58; continue _fun28918 }
 1176996: case 39:
 1176997:                             r2 = _closure1_slot3;
 1176998:                             if(!(!(r3 > r2))) { _fun28918_ip = 58; continue _fun28918 }
 1176999: case 47:
 1177000:                             r2 = _closure1_slot0;
 1177001:                             r2 = r2.bind(r0)(r3);
 1177002:                             return r0;
 1177003: case 58:
 1177004:                             r3 = _closure0_slot6;
 1177005:                             r4 = r3.Alert;
 1177006:                             r3 = r4.alert;
 1177007:                             r5 = _closure0_slot36;
 1177008:                             r7 = r5.i18n;
 1177009:                             r6 = r7.t;
 1177010:                             r2 = 'settings.samplingFrequencies.invalidPeriodTitle';
 1177011:                             r2 = r6.bind(r7)(r2);
 1177012:                             r7 = r5.i18n;
 1177013:                             r6 = r7.t;
 1177014:                             r5 = {'min': null, 'max': null};
 1177015:                             r5[0] = r8;
 1177016:                             r1 = _closure1_slot3;
 1177017:                             r5[1] = r1;
 1177018:                             r1 = 'settings.samplingFrequencies.invalidPeriodMessage';
 1177019:                             r1 = r6.bind(r7)(r1, r5);
 1177020:                             r1 = r3.bind(r4)(r2, r1);
 1177021:                             return r0;
 1177022: case 144:
 1177023:                             r1 = _closure0_slot28;
 1177024:                             r1 = r1.alertInStudy;
 1177025:                             r0 = undefined;
 1177026:                             r1 = r1.bind(r0)();
 1177027:                             return r0;
 1177028:                         }
 1177029:                     };
 1177030:                     r13[2] = r28;
 1177031:                     r29 = r24.i18n;
 1177032:                     r28 = r29.t;
 1177033:                     r28 = r28.bind(r29)(r33);
 1177034:                     r13[4] = r28;
 1177035:                     r29 = r24.i18n;
 1177036:                     r28 = r29.t;
 1177037:                     r28 = r28.bind(r29)(r32);
 1177038:                     r13[5] = r28;
 1177039:                     r13[6] = r27;
 1177040:                     r13[7] = r16;
 1177041:                     r13 = r15.bind(r5)(r14, r13);
 1177042:                     r12[1] = r13;
 1177043:                     r15 = r20.jsxs;
 1177044:                     r16 = _closure0_slot6;
 1177045:                     r14 = r16.View;
 1177046:                     r13 = {'style': null, 'children': null};
 1177047:                     r27 = {'flexDirection': 'row', 'alignItems': 'center', 'marginTop': 10};
 1177048:                     r13[0] = r27;
 1177049:                     r29 = r23.default;
 1177050:                     r28 = r29.createElement;
 1177051:                     r27 = {'width': 28, 'height': 28, 'fill': null};
 1177052:                     r23 = _closure0_slot19;
 1177053:                     r32 = r23.default;
 1177054:                     r32 = r32.grey3;
 1177055:                     r27[2] = r32;
 1177056:                     r28 = r28.bind(r29)(r30, r27);
 1177057:                     r27 = new Array(2);
 1177058:                     r27[0] = r28;
 1177059:                     r30 = r20.jsx;
 1177060:                     r29 = r16.Text;
 1177061:                     r28 = {'style': null, 'children': null};
 1177062:                     r32 = {'flexShrink': 1, 'fontSize': 17, 'color': null, 'fontFamily': null, 'marginLeft': 8};
 1177063:                     r33 = r23.default;
 1177064:                     r33 = r33.grey3;
 1177065:                     r32[2] = r33;
 1177066:                     r33 = r23.default;
 1177067:                     r33 = r33.boldFont;
 1177068:                     r32[3] = r33;
 1177069:                     r28[0] = r32;
 1177070:                     r28[1] = r31;
 1177071:                     r28 = r30.bind(r5)(r29, r28);
 1177072:                     r27[1] = r28;
 1177073:                     r13[1] = r27;
 1177074:                     r13 = r15.bind(r5)(r14, r13);
 1177075:                     r12[2] = r13;
 1177076:                     r15 = r20.jsx;
 1177077:                     r13 = _closure0_slot25;
 1177078:                     r14 = r13.ScrollableSegmentedControl;
 1177079:                     r13 = {'values': null, 'style': null, 'accentColor': null, 'selectedIndex': null, 'onChange': null, 'enabled': null};
 1177080:                     r13[0] = r21;
 1177081:                     r21 = {'width': '100%', 'marginTop': 15, 'alignSelf': 'center'};
 1177082:                     r13[1] = r21;
 1177083:                     r13[2] = r9;
 1177084:                     r21 = 0;
 1177085:                     if(r6) { _fun18707_ip = 1211; continue _fun18707 }
 1177086: case 1176:
 1177087:                     r9 = r26.indexOf;
 1177088:                     r9 = r9.bind(r26)(r19);
 1177089:                     r0 = -1;
 1177090:                     if(!(r9 === r0)) { _fun18707_ip = 1207; continue _fun18707 }
 1177091: case 1196:
 1177092:                     r26 = r26.length;
 1177093:                     r21 = r26 + r1;
 1177094:                     _fun18707_ip = 1211; continue _fun18707;
 1177095: case 1207:
 1177096:                     r21 = r9 + r1;
 1177097: case 1211:
 1177098:                     r9 = {'children': null};
 1177099:                     r13[3] = r21;
 1177100:                     r21 = function(a0) { // Original name: onChange, environment: r22
 1177101:                         _fun28919: for(var _fun28919_ip = 0; ; ) switch(_fun28919_ip) {
 1177102: case 0:
 1177103:                             r4 = _closure1_slot4;
 1177104:                             if(r4) { _fun28919_ip = 66; continue _fun28919 }
 1177105: case 10:
 1177106:                             r6 = a0;
 1177107:                             r4 = _closure1_slot0;
 1177108:                             r5 = _closure1_slot2;
 1177109:                             r3 = 0;
 1177110:                             if(!(r6 !== r3)) { _fun28919_ip = 57; continue _fun28919 }
 1177111: case 27:
 1177112:                             r7 = r5.length;
 1177113:                             r0 = 1;
 1177114:                             r7 = r7 + r0;
 1177115:                             r3 = 2000;
 1177116:                             if(!(r6 !== r7)) { _fun28919_ip = 57; continue _fun28919 }
 1177117: case 49:
 1177118:                             r0 = r6 - r0;
 1177119:                             r3 = r5[r0];
 1177120: case 57:
 1177121:                             r2 = undefined;
 1177122:                             r3 = r4.bind(r2)(r3);
 1177123:                             return r2;
 1177124: case 66:
 1177125:                             r3 = _closure0_slot28;
 1177126:                             r3 = r3.alertInStudy;
 1177127:                             r2 = undefined;
 1177128:                             r3 = r3.bind(r2)();
 1177129:                             return r2;
 1177130:                         }
 1177131:                     };
 1177132:                     r13[4] = r21;
 1177133:                     r6 = !r18;
 1177134:                     r13[5] = r6;
 1177135:                     r13 = r15.bind(r5)(r14, r13);
 1177136:                     r12[3] = r13;
 1177137:                     r15 = r20.jsxs;
 1177138:                     r14 = r16.View;
 1177139:                     r13 = {'style': null, 'children': null};
 1177140:                     r18 = {'flexDirection': 'row', 'alignItems': 'center', 'justifyContent': 'space-between', 'marginTop': 15, 'marginBottom': 10};
 1177141:                     r13[0] = r18;
 1177142:                     r21 = r20.jsx;
 1177143:                     r18 = r16.Text;
 1177144:                     r16 = {'style': null, 'children': null};
 1177145:                     r26 = {'fontSize': 15, 'color': null, 'fontFamily': null};
 1177146:                     r27 = r23.default;
 1177147:                     r27 = r27.grey3;
 1177148:                     r26[1] = r27;
 1177149:                     r27 = r23.default;
 1177150:                     r27 = r27.regularFont;
 1177151:                     r26[2] = r27;
 1177152:                     r16[0] = r26;
 1177153:                     r16[1] = r25;
 1177154:                     r18 = r21.bind(r5)(r18, r16);
 1177155:                     r16 = new Array(2);
 1177156:                     r16[0] = r18;
 1177157:                     r17 = _closure0_slot28;
 1177158:                     r18 = r17.renderIf;
 1177159:                     r21 = r20.jsx;
 1177160:                     r20 = r17.PillButton;
 1177161:                     r17 = {'text': null, 'icon': 'cog', 'backgroundColor': null, 'onPress': null};
 1177162:                     r26 = r24.i18n;
 1177163:                     r25 = r26.t;
 1177164:                     r24 = 'settings.samplingFrequencies.change';
 1177165:                     r24 = r25.bind(r26)(r24);
 1177166:                     r17[0] = r24;
 1177167:                     r23 = r23.default;
 1177168:                     r23 = r23.grey5;
 1177169:                     r17[2] = r23;
 1177170:                     r22 = function() { // Original name: onPress, environment: r22
 1177171:                         _fun28920: for(var _fun28920_ip = 0; ; ) switch(_fun28920_ip) {
 1177172: case 0:
 1177173:                             r2 = _closure1_slot4;
 1177174:                             if(r2) { _fun28920_ip = 204; continue _fun28920 }
 1177175: case 16:
 1177176:                             r2 = _closure0_slot6;
 1177177:                             r6 = r2.Alert;
 1177178:                             r5 = r6.alert;
 1177179:                             r9 = _closure0_slot36;
 1177180:                             r4 = r9.i18n;
 1177181:                             r3 = r4.t;
 1177182:                             r2 = 'settings.samplingFrequencies.selectInputTypeTitle';
 1177183:                             r4 = r3.bind(r4)(r2);
 1177184:                             r7 = r9.i18n;
 1177185:                             r3 = r7.t;
 1177186:                             r2 = 'settings.samplingFrequencies.selectInputTypeMessage';
 1177187:                             r3 = r3.bind(r7)(r2);
 1177188:                             r7 = {'text': null, 'style': 'cancel'};
 1177189:                             r11 = r9.i18n;
 1177190:                             r10 = r11.t;
 1177191:                             r2 = 'common.cancel';
 1177192:                             r2 = r10.bind(r11)(r2);
 1177193:                             r7[0] = r2;
 1177194:                             r2 = new Array(3);
 1177195:                             r2[0] = r7;
 1177196:                             r7 = {'text': null, 'onPress': null};
 1177197:                             r12 = r9.i18n;
 1177198:                             r11 = r12.t;
 1177199:                             r10 = 'settings.samplingFrequencies.frequency';
 1177200:                             r10 = r11.bind(r12)(r10);
 1177201:                             r7[0] = r10;
 1177202:                             r10 = function() { // Original name: onPress, environment: r8
 1177203:                                 r2 = _closure1_slot5;
 1177204:                                 r0 = true;
 1177205:                                 r1 = undefined;
 1177206:                                 r2 = r2.bind(r1)(r0);
 1177207:                                 return r2;
 1177208:                             };
 1177209:                             r7[1] = r10;
 1177210:                             r2[1] = r7;
 1177211:                             r7 = {'text': null, 'onPress': null};
 1177212:                             r11 = r9.i18n;
 1177213:                             r10 = r11.t;
 1177214:                             r9 = 'settings.samplingFrequencies.period';
 1177215:                             r9 = r10.bind(r11)(r9);
 1177216:                             r7[0] = r9;
 1177217:                             r8 = function() { // Original name: onPress, environment: r8
 1177218:                                 r2 = _closure1_slot6;
 1177219:                                 r0 = true;
 1177220:                                 r1 = undefined;
 1177221:                                 r2 = r2.bind(r1)(r0);
 1177222:                                 return r2;
 1177223:                             };
 1177224:                             r7[1] = r8;
 1177225:                             r2[2] = r7;
 1177226:                             r2 = r5.bind(r6)(r4, r3, r2);
 1177227:                             r0 = undefined;
 1177228:                             return r0;
 1177229: case 204:
 1177230:                             r1 = _closure0_slot28;
 1177231:                             r1 = r1.alertInStudy;
 1177232:                             r0 = undefined;
 1177233:                             r1 = r1.bind(r0)();
 1177234:                             return r0;
 1177235:                         }
 1177236:                     };
 1177237:                     r17[3] = r22;
 1177238:                     r17 = r21.bind(r5)(r20, r17);
 1177239:                     r6 = r19 !== r3;
 1177240:                     r17 = r18.bind(r5)(r6, r17);
 1177241:                     r16[1] = r17;
 1177242:                     r13[1] = r16;
 1177243:                     r13 = r15.bind(r5)(r14, r13);
 1177244:                     r12[4] = r13;
 1177245:                     r9[0] = r12;
 1177246:                     r9 = r11.bind(r5)(r10, r9);
 1177247:                     return r9;
 1177248:                 }
 1177249:             };
 1177250:             var _closure0_slot96 = r2;
~~~

### Sensor, Location, Microphone and Camera setting rows

Pseudo-source range: 1,183,956–1,185,000

Why this window matters: Local device controls. Ignore subscription/proOnly row flags; inspect actual state callbacks, setters and OS/hardware-dependent options.

Function markers near range start: setValue (line 1183729); ?anon_0_setValue (line 1183735); ?anon_0_setValue (line 1183741)

~~~text
 1183956: case 5181:
 1183957:                     r40 = _closure0_slot42;
 1183958:                     r25 = r40.jsxs;
 1183959:                     r23 = r40.Fragment;
 1183960:                     r4 = {'children': null};
 1183961:                     r38 = r40.jsx;
 1183962:                     r62 = _closure0_slot47;
 1183963:                     r26 = {'title': null, 'subtitle': null, 'values': null, 'value': null, 'setValue': null, 'accentColor': null, 'navigation': null, 'subscription': null, 'isInStudy': null};
 1183964:                     r53 = _closure0_slot36;
 1183965:                     r68 = r53.i18n;
 1183966:                     r66 = r68.t;
 1183967:                     r64 = 'settings.bluetooth.scanningDuration';
 1183968:                     r64 = r66.bind(r68)(r64);
 1183969:                     r26[0] = r64;
 1183970:                     r68 = r53.i18n;
 1183971:                     r66 = r68.t;
 1183972:                     r64 = 'settings.bluetooth.scanningDurationSubtitle';
 1183973:                     r64 = r66.bind(r68)(r64);
 1183974:                     r26[1] = r64;
 1183975:                     r64 = _closure0_slot84;
 1183976:                     r26[2] = r64;
 1183977:                     r26[3] = r49;
 1183978:                     r49 = function(a0) { // Original name: setValue, environment: r12
 1183979:                         r1 = _closure0_slot26;
 1183980:                         r3 = r1.setBluetoothScanningDuration;
 1183981:                         r2 = _closure1_slot5;
 1183982:                         r0 = undefined;
 1183983:                         r1 = a0;
 1183984:                         r1 = r3.bind(r0)(r2, r1);
 1183985:                         return r0;
 1183986:                     };
 1183987:                     r26[4] = r49;
 1183988:                     r26[5] = r11;
 1183989:                     r26[6] = r10;
 1183990:                     r26[7] = r9;
 1183991:                     r26[8] = r8;
 1183992:                     r38 = r38.bind(r3)(r62, r26);
 1183993:                     r26 = new Array(6);
 1183994:                     r26[0] = r38;
 1183995:                     r49 = r40.jsx;
 1183996:                     r38 = {'title': null, 'subtitle': null, 'values': null, 'value': null, 'setValue': null, 'accentColor': null, 'navigation': null, 'subscription': null, 'pro': true, 'isInStudy': null};
 1183997:                     r68 = r53.i18n;
 1183998:                     r66 = r68.t;
 1183999:                     r64 = 'settings.bluetooth.rssiThreshold';
 1184000:                     r64 = r66.bind(r68)(r64);
 1184001:                     r38[0] = r64;
 1184002:                     r68 = r53.i18n;
 1184003:                     r66 = r68.t;
 1184004:                     r64 = 'settings.bluetooth.rssiThresholdSubtitle';
 1184005:                     r64 = r66.bind(r68)(r64);
 1184006:                     r38[1] = r64;
 1184007:                     r64 = _closure0_slot60;
 1184008:                     r66 = 0;
 1184009:                     r64 = r64.bind(r66)();
 1184010:                     r38[2] = r64;
 1184011:                     r64 = _closure0_slot61;
 1184012:                     r64 = r64.bind(r66)();
 1184013:                     r64 = r64[r67];
 1184014:                     r38[3] = r64;
 1184015:                     r64 = function(a0) { // Original name: setValue, environment: r12
 1184016:                         r2 = _closure0_slot26;
 1184017:                         r6 = r2.setRssiThreshold;
 1184018:                         r5 = _closure1_slot5;
 1184019:                         r7 = {};
 1184020:                         r2 = _closure0_slot36;
 1184021:                         r9 = r2.i18n;
 1184022:                         r8 = r9.t;
 1184023:                         r4 = 'settings.bluetooth.rssiNoLimit';
 1184024:                         r8 = r8.bind(r9)(r4);
 1184025:                         r4 = 'No Limit';
 1184026:                         r7[8] = r4;
 1184027:                         r9 = r2.i18n;
 1184028:                         r8 = r9.t;
 1184029:                         r4 = 'settings.bluetooth.rssiAbove70';
 1184030:                         r8 = r8.bind(r9)(r4);
 1184031:                         r4 = '> -70dBm';
 1184032:                         r7[8] = r4;
 1184033:                         r9 = r2.i18n;
 1184034:                         r8 = r9.t;
 1184035:                         r4 = 'settings.bluetooth.rssiAbove60';
 1184036:                         r8 = r8.bind(r9)(r4);
 1184037:                         r4 = '> -60dBm';
 1184038:                         r7[8] = r4;
 1184039:                         r4 = a0;
 1184040:                         r4 = r7[r4];
 1184041:                         r0 = undefined;
 1184042:                         r4 = r6.bind(r0)(r5, r4);
 1184043:                         r3 = _closure0_slot28;
 1184044:                         r5 = r3.subscriptionNag;
 1184045:                         r4 = _closure1_slot4;
 1184046:                         r12 = _closure1_slot0;
 1184047:                         r7 = r2.i18n;
 1184048:                         r6 = r7.t;
 1184049:                         r2 = 'settings.bluetooth.rssiThreshold';
 1184050:                         r10 = r6.bind(r7)(r2);
 1184051:                         r11 = function() { // Environment: r1
 1184052:                             r1 = _closure0_slot26;
 1184053:                             r2 = r1.setRssiThreshold;
 1184054:                             r1 = _closure1_slot5;
 1184055:                             r0 = undefined;
 1184056:                             r1 = r2.bind(r0)(r1, r0);
 1184057:                             return r1;
 1184058:                         };
 1184059:                         r14 = undefined;
 1184060:                         r13 = r4;
 1184061:                         r1 = r15[r5](r14, r13, r12, r11, r10);
 1184062:                         return r0;
 1184063:                     };
 1184064:                     r38[4] = r64;
 1184065:                     r38[5] = r11;
 1184066:                     r38[6] = r10;
 1184067:                     r38[7] = r9;
 1184068:                     r38[9] = r8;
 1184069:                     r38 = r49.bind(r3)(r62, r38);
 1184070:                     r26[1] = r38;
 1184071:                     r49 = r40.jsx;
 1184072:                     r38 = {'title': null, 'subtitle': null, 'values': null, 'value': null, 'setValue': null, 'accentColor': null, 'navigation': null, 'subscription': null, 'isInStudy': null};
 1184073:                     r68 = r53.i18n;
 1184074:                     r67 = r68.t;
 1184075:                     r64 = 'settings.bluetooth.gattDeviceInfo';
 1184076:                     r64 = r67.bind(r68)(r64);
 1184077:                     r38[0] = r64;
 1184078:                     r68 = r53.i18n;
 1184079:                     r67 = r68.t;
 1184080:                     r64 = 'settings.bluetooth.gattDeviceInfoSubtitle';
 1184081:                     r64 = r67.bind(r68)(r64);
 1184082:                     r38[1] = r64;
 1184083:                     r64 = _closure0_slot64;
 1184084:                     r64 = r64.bind(r66)();
 1184085:                     r38[2] = r64;
 1184086:                     r64 = _closure0_slot65;
 1184087:                     r64 = r64.bind(r66)();
 1184088:                     r64 = r64[r65];
 1184089:                     r38[3] = r64;
 1184090:                     r64 = function(a0) { // Original name: setValue, environment: r12
 1184091:                         r2 = _closure0_slot26;
 1184092:                         r3 = r2.setGattMode;
 1184093:                         r2 = _closure1_slot5;
 1184094:                         r4 = {};
 1184095:                         r1 = _closure0_slot36;
 1184096:                         r7 = r1.i18n;
 1184097:                         r6 = r7.t;
 1184098:                         r5 = 'settings.bluetooth.gattDeviceInfoOff';
 1184099:                         r6 = r6.bind(r7)(r5);
 1184100:                         r5 = 'Off';
 1184101:                         r4[6] = r5;
 1184102:                         r7 = r1.i18n;
 1184103:                         r6 = r7.t;
 1184104:                         r5 = 'settings.bluetooth.gattDeviceInfoScan';
 1184105:                         r6 = r6.bind(r7)(r5);
 1184106:                         r5 = 'Scan';
 1184107:                         r4[6] = r5;
 1184108:                         r6 = r1.i18n;
 1184109:                         r5 = r6.t;
 1184110:                         r1 = 'settings.bluetooth.gattDeviceInfoAlways';
 1184111:                         r5 = r5.bind(r6)(r1);
 1184112:                         r1 = 'Always';
 1184113:                         r4[5] = r1;
 1184114:                         r1 = a0;
 1184115:                         r1 = r4[r1];
 1184116:                         r0 = undefined;
 1184117:                         r1 = r3.bind(r0)(r2, r1);
 1184118:                         return r0;
 1184119:                     };
 1184120:                     r38[4] = r64;
 1184121:                     r38[5] = r11;
 1184122:                     r38[6] = r10;
 1184123:                     r38[7] = r9;
 1184124:                     r38[8] = r8;
 1184125:                     r38 = r49.bind(r3)(r62, r38);
 1184126:                     r26[2] = r38;
 1184127:                     r62 = r40.jsx;
 1184128:                     r49 = _closure0_slot46;
 1184129:                     r38 = {'title': null, 'subtitle': null, 'value': null, 'setValue': null, 'paddingTop': 0, 'accentColor': null, 'isInStudy': null};
 1184130:                     r66 = r53.i18n;
 1184131:                     r65 = r66.t;
 1184132:                     r64 = 'settings.bluetooth.decodeValues';
 1184133:                     r64 = r65.bind(r66)(r64);
 1184134:                     r38[0] = r64;
 1184135:                     r66 = r53.i18n;
 1184136:                     r65 = r66.t;
 1184137:                     r64 = 'settings.bluetooth.decodeValuesSubtitle';
 1184138:                     r64 = r65.bind(r66)(r64);
 1184139:                     r38[1] = r64;
 1184140:                     r38[2] = r63;
 1184141:                     r63 = function(a0) { // Original name: setValue, environment: r12
 1184142:                         r1 = _closure0_slot26;
 1184143:                         r3 = r1.setDecodingEnabled;
 1184144:                         r2 = _closure1_slot5;
 1184145:                         r0 = undefined;
 1184146:                         r1 = a0;
 1184147:                         r1 = r3.bind(r0)(r2, r1);
 1184148:                         return r1;
 1184149:                     };
 1184150:                     r38[3] = r63;
 1184151:                     r38[5] = r11;
 1184152:                     r38[6] = r8;
 1184153:                     r38 = r62.bind(r3)(r49, r38);
 1184154:                     r26[3] = r38;
 1184155:                     r63 = r40.jsx;
 1184156:                     r38 = _closure0_slot28;
 1184157:                     r62 = r38.InfoLink;
 1184158:                     r49 = {'link': null, 'text': null, 'style': null};
 1184159:                     r64 = _closure0_slot17;
 1184160:                     r64 = r64.sensorLoggerCustomBLEDecoderDoc;
 1184161:                     r49[0] = r64;
 1184162:                     r66 = r53.i18n;
 1184163:                     r65 = r66.t;
 1184164:                     r64 = 'settings.bluetooth.supportedDevicesLink';
 1184165:                     r64 = r65.bind(r66)(r64);
 1184166:                     r49[1] = r64;
 1184167:                     r64 = {'marginHorizontal': 20, 'marginTop': 5, 'marginBottom': 5};
 1184168:                     r49[2] = r64;
 1184169:                     r49 = r63.bind(r3)(r62, r49);
 1184170:                     r26[4] = r49;
 1184171:                     r49 = r40.jsx;
 1184172:                     r40 = r38.NavigationLink;
 1184173:                     r38 = {'pageName': 'Settings', 'text': null, 'navigation': null, 'isInStudy': null, 'sectionsToShow': null, 'style': null};
 1184174:                     r63 = r53.i18n;
 1184175:                     r62 = r63.t;
 1184176:                     r53 = 'settings.sectionTitle.customDecoders';
 1184177:                     r53 = r62.bind(r63)(r53);
 1184178:                     r38[1] = r53;
 1184179:                     r38[2] = r10;
 1184180:                     r38[3] = r8;
 1184181:                     r53 = ['customDecoders'];
 1184182:                     r38[4] = r53;
 1184183:                     r53 = {'marginHorizontal': 20, 'marginTop': 5, 'marginBottom': 10};
 1184184:                     r38[5] = r53;
 1184185:                     r38 = r49.bind(r3)(r40, r38);
 1184186:                     r26[5] = r38;
 1184187:                     r4[0] = r26;
 1184188:                     r4 = r25.bind(r3)(r23, r4);
 1184189:                     return r4;
 1184190: case 5844:
 1184191:                     r4 = _closure0_slot42;
 1184192:                     r25 = r4.jsxs;
 1184193:                     r23 = r4.Fragment;
 1184194:                     r40 = r4.jsx;
 1184195:                     r38 = _closure0_slot47;
 1184196:                     r26 = {'title': null, 'subtitle': null, 'values': null, 'value': null, 'setValue': null, 'accentColor': null, 'navigation': null, 'subscription': null, 'isInStudy': null};
 1184197:                     r53 = _closure0_slot36;
 1184198:                     r63 = r53.i18n;
 1184199:                     r62 = r63.t;
 1184200:                     r49 = 'settings.location.coordinatesCloaking';
 1184201:                     r49 = r62.bind(r63)(r49);
 1184202:                     r26[0] = r49;
 1184203:                     r63 = r53.i18n;
 1184204:                     r62 = r63.t;
 1184205:                     r49 = 'settings.location.coordinatesCloakingSubtitle';
 1184206:                     r49 = r62.bind(r63)(r49);
 1184207:                     r26[1] = r49;
 1184208:                     r49 = _closure0_slot56;
 1184209:                     r62 = 0;
 1184210:                     r49 = r49.bind(r62)();
 1184211:                     r26[2] = r49;
 1184212:                     r49 = _closure0_slot57;
 1184213:                     r49 = r49.bind(r62)();
 1184214:                     r49 = r49[r61];
 1184215:                     r26[3] = r49;
 1184216:                     r49 = function(a0) { // Original name: setValue, environment: r12
 1184217:                         r5 = {};
 1184218:                         r4 = _closure0_slot36;
 1184219:                         r8 = r4.i18n;
 1184220:                         r7 = r8.t;
 1184221:                         r6 = 'settings.location.coordinatesPrecise';
 1184222:                         r7 = r7.bind(r8)(r6);
 1184223:                         r6 = 'Precise';
 1184224:                         r5[7] = r6;
 1184225:                         r8 = r4.i18n;
 1184226:                         r7 = r8.t;
 1184227:                         r6 = 'settings.location.coordinatesTo0001';
 1184228:                         r7 = r7.bind(r8)(r6);
 1184229:                         r6 = 'To 0.001°';
 1184230:                         r5[7] = r6;
 1184231:                         r8 = r4.i18n;
 1184232:                         r7 = r8.t;
 1184233:                         r6 = 'settings.location.coordinatesTo01';
 1184234:                         r7 = r7.bind(r8)(r6);
 1184235:                         r6 = 'To 0.1°';
 1184236:                         r5[7] = r6;
 1184237:                         r7 = r4.i18n;
 1184238:                         r6 = r7.t;
 1184239:                         r4 = 'settings.location.coordinatesDrop';
 1184240:                         r6 = r6.bind(r7)(r4);
 1184241:                         r4 = 'Drop';
 1184242:                         r5[6] = r4;
 1184243:                         r4 = a0;
 1184244:                         r6 = r5[r4];
 1184245:                         var _closure2_slot0 = r6;
 1184246:                         r3 = _closure0_slot26;
 1184247:                         r5 = r3.checkFusionRequirements;
 1184248:                         r12 = _closure1_slot4;
 1184249:                         r11 = _closure1_slot5;
 1184250:                         r2 = {'coordinatesCloaking': null};
 1184251:                         r2[0] = r6;
 1184252:                         r0 = undefined;
 1184253:                         r9 = function() { // Environment: r1
 1184254:                             r1 = _closure0_slot26;
 1184255:                             r3 = r1.setCoordinatesCloaking;
 1184256:                             r2 = _closure1_slot5;
 1184257:                             r1 = _closure2_slot0;
 1184258:                             r0 = undefined;
 1184259:                             r1 = r3.bind(r0)(r2, r1);
 1184260:                             return r1;
 1184261:                         };
 1184262:                         r13 = undefined;
 1184263:                         r10 = r2;
 1184264:                         r1 = r14[r5](r13, r12, r11, r10, r9);
 1184265:                         return r0;
 1184266:                     };
 1184267:                     r26[4] = r49;
 1184268:                     r26[5] = r11;
 1184269:                     r26[6] = r10;
 1184270:                     r26[7] = r9;
 1184271:                     r26[8] = r8;
 1184272:                     r38 = r40.bind(r3)(r38, r26);
 1184273:                     r26 = new Array(3);
 1184274:                     r26[0] = r38;
 1184275:                     r26[1] = r20;
 1184276:                     r38 = _closure0_slot26;
 1184277:                     r40 = r38.isFeatureFlagUnlocked;
 1184278:                     r38 = 'prewarm';
 1184279:                     r38 = r40.bind(r3)(r15, r38);
 1184280:                     if(!r38) { _fun18701_ip = 6112; continue _fun18701 }
 1184281: case 6020:
 1184282:                     r49 = r4.jsx;
 1184283:                     r40 = _closure0_slot46;
 1184284:                     r4 = {'title': null, 'subtitle': null, 'value': null, 'setValue': null, 'paddingTop': 0, 'accentColor': null, 'isInStudy': null};
 1184285:                     r63 = r53.i18n;
 1184286:                     r62 = r63.t;
 1184287:                     r61 = 'settings.location.prewarmLocation';
 1184288:                     r61 = r62.bind(r63)(r61);
 1184289:                     r4[0] = r61;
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

### Recording, checkpoint, audio and timestamp settings

Pseudo-source range: 1,185,314–1,186,373

Why this window matters: Audio Indicator, checkpoint controls, timestamp format and workflow-adjacent handlers.

Function markers near range start: setValue (line 1185099); setValue (line 1185219); setValue (line 1185279)

~~~text
 1185314: case 9021:
 1185315:                     r23 = [10, 60, 1800];
 1185316:                     _closure1_slot15 = r23;
 1185317:                     r4 = r23.map;
 1185318:                     r2 = function(a0) { // Environment: r14
 1185319:                         _fun28852: for(var _fun28852_ip = 0; ; ) switch(_fun28852_ip) {
 1185320: case 0:
 1185321:                             r2 = a0;
 1185322:                             r0 = 60;
 1185323:                             if(!(!(r2 < r0))) { _fun28852_ip = 53; continue _fun28852 }
 1185324: case 13:
 1185325:                             r1 = _closure0_slot36;
 1185326:                             r6 = r1.i18n;
 1185327:                             r5 = r6.t;
 1185328:                             r4 = {'value': null};
 1185329:                             r0 = r2 / r0;
 1185330:                             r4[0] = r0;
 1185331:                             r1 = 'settings.audioIndicator.min';
 1185332:                             r1 = r5.bind(r6)(r1, r4);
 1185333:                             _fun28852_ip = 87; continue _fun28852;
 1185334: case 53:
 1185335:                             r3 = _closure0_slot36;
 1185336:                             r5 = r3.i18n;
 1185337:                             r4 = r5.t;
 1185338:                             r3 = {'value': null};
 1185339:                             r3[0] = r2;
 1185340:                             r2 = 'settings.audioIndicator.sec';
 1185341:                             r1 = r4.bind(r5)(r2, r3);
 1185342: case 87:
 1185343:                             return r1;
 1185344:                         }
 1185345:                     };
 1185346:                     r80 = r4.bind(r23)(r2);
 1185347:                     r43 = new Array(1);
 1185348:                     r23 = 0;
 1185349:                     r81 = r43;
 1185350:                     r79 = 0;
 1185351:                     r4 = arraySpread(r82, r81, r80);
 1185352:                     r42 = _closure0_slot36;
 1185353:                     r26 = r42.i18n;
 1185354:                     r25 = r26.t;
 1185355:                     r2 = 'settings.audioIndicator.custom';
 1185356:                     r2 = r25.bind(r26)(r2);
 1185357:                     r43[4] = r2;
 1185358:                     _closure1_slot16 = r43;
 1185359:                     r2 = function() { // Environment: r12
 1185360:                         _fun28853: for(var _fun28853_ip = 0; ; ) switch(_fun28853_ip) {
 1185361: case 0:
 1185362:                             r4 = _closure1_slot15;
 1185363:                             r3 = r4.indexOf;
 1185364:                             r1 = _closure1_slot10;
 1185365:                             r1 = r3.bind(r4)(r1);
 1185366:                             r0 = -1;
 1185367:                             if(!(r1 === r0)) { _fun28853_ip = 47; continue _fun28853 }
 1185368: case 31:
 1185369:                             r2 = _closure1_slot16;
 1185370:                             r2 = r2.length;
 1185371:                             r0 = 1;
 1185372:                             r1 = r2 - r0;
 1185373: case 47:
 1185374:                             return r1;
 1185375:                         }
 1185376:                     };
 1185377:                     r40 = r2.bind(r23)();
 1185378:                     r2 = 60;
 1185379:                     if(!(!(r1 < r2))) { _fun18701_ip = 9189; continue _fun18701 }
 1185380: case 9113:
 1185381:                     r4 = r1 % r2;
 1185382:                     if(!(r4 !== r23)) { _fun18701_ip = 9153; continue _fun18701 }
 1185383: case 9121:
 1185384:                     r26 = r42.i18n;
 1185385:                     r25 = r26.t;
 1185386:                     r23 = {'value': null};
 1185387:                     r23[0] = r1;
 1185388:                     r4 = 'settings.audioIndicator.everySeconds';
 1185389:                     r44 = r25.bind(r26)(r4, r23);
 1185390:                     _fun18701_ip = 9187; continue _fun18701;
 1185391: case 9153:
 1185392:                     r25 = r42.i18n;
 1185393:                     r23 = r25.t;
 1185394:                     r4 = {'value': null};
 1185395:                     r2 = r1 / r2;
 1185396:                     r4[0] = r2;
 1185397:                     r2 = 'settings.audioIndicator.everyMinutes';
 1185398:                     r44 = r23.bind(r25)(r2, r4);
 1185399: case 9187:
 1185400:                     _fun18701_ip = 9219; continue _fun18701;
 1185401: case 9189:
 1185402:                     r23 = r42.i18n;
 1185403:                     r4 = r23.t;
 1185404:                     r2 = {'value': null};
 1185405:                     r2[0] = r1;
 1185406:                     r1 = 'settings.audioIndicator.everySeconds';
 1185407:                     r44 = r4.bind(r23)(r1, r2);
 1185408: case 9219:
 1185409:                     r38 = _closure0_slot42;
 1185410:                     r4 = r38.jsxs;
 1185411:                     r2 = r38.Fragment;
 1185412:                     r1 = {'children': null};
 1185413:                     r26 = r38.jsx;
 1185414:                     r23 = _closure0_slot24;
 1185415:                     r25 = r23.Prompt;
 1185416:                     r23 = {'title': null, 'message': null, 'isVisible': null, 'setDialog': null, 'submitButtonText': null, 'cancelButtonText': null, 'onSubmit': null, 'primaryColor': null, 'keyboardType': 'number-pad'};
 1185417:                     r47 = r42.i18n;
 1185418:                     r41 = r47.t;
 1185419:                     r36 = 'settings.audioIndicator.intervalPromptTitle';
 1185420:                     r36 = r41.bind(r47)(r36);
 1185421:                     r23[0] = r36;
 1185422:                     r47 = r42.i18n;
 1185423:                     r41 = r47.t;
 1185424:                     r36 = 'settings.audioIndicator.intervalPromptMessage';
 1185425:                     r36 = r41.bind(r47)(r36);
 1185426:                     r23[1] = r36;
 1185427:                     r23[2] = r33;
 1185428:                     r33 = function(a0) { // Original name: setDialog, environment: r12
 1185429:                         r2 = _closure1_slot14;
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
 1186021:                     r1 = {'children': null};
 1186022:                     r26 = r34.jsx;
 1186023:                     r25 = _closure0_slot46;
 1186024:                     r23 = {'title': null, 'subtitle': null, 'value': null, 'setValue': null, 'paddingTop': 0, 'accentColor': null, 'isInStudy': null};
 1186025:                     r36 = _closure0_slot36;
 1186026:                     r37 = r36.i18n;
 1186027:                     r35 = r37.t;
 1186028:                     r33 = 'settings.samplingReference.contributeAnonymously';
 1186029:                     r33 = r35.bind(r37)(r33);
 1186030:                     r23[0] = r33;
 1186031:                     r37 = r36.i18n;
 1186032:                     r35 = r37.t;
 1186033:                     r33 = 'settings.samplingReference.contributeAnonymouslySubtitle';
 1186034:                     r33 = r35.bind(r37)(r33);
 1186035:                     r23[1] = r33;
 1186036:                     r23[2] = r28;
 1186037:                     r28 = function(a0) { // Original name: setValue, environment: r12
 1186038:                         r2 = a0;
 1186039:                         var _closure1_slot0 = r2;
 1186040:                         r2 = _closure1_slot5;
 1186041:                         r0 = undefined;
 1186042:                         r1 = function(a0) { // Environment: r1
 1186043:                             r1 = _closure0_slot26;
 1186044:                             r3 = r1.setContributeSamplingReference;
 1186045:                             r2 = _closure1_slot0;
 1186046:                             r0 = undefined;
 1186047:                             r1 = a0;
 1186048:                             r1 = r3.bind(r0)(r1, r2);
 1186049:                             return r1;
 1186050:                         };
 1186051:                         r1 = r2.bind(r0)(r1);
 1186052:                         return r0;
 1186053:                     };
 1186054:                     r23[3] = r28;
 1186055:                     r23[5] = r11;
 1186056:                     r23[6] = r8;
 1186057:                     r25 = r26.bind(r3)(r25, r23);
 1186058:                     r23 = new Array(2);
 1186059:                     r23[0] = r25;
 1186060:                     r28 = r34.jsx;
 1186061:                     r33 = _closure0_slot6;
 1186062:                     r26 = r33.TouchableOpacity;
 1186063:                     r25 = {'onPress': null, 'children': null};
 1186064:                     r35 = function() { // Original name: onPress, environment: r14
 1186065:                         r2 = _closure0_slot3;
 1186066:                         r1 = r2.openBrowserAsync;
 1186067:                         r0 = _closure0_slot17;
 1186068:                         r0 = r0.sensorLoggerSamplingReference;
 1186069:                         r0 = r1.bind(r2)(r0);
 1186070:                         return r0;
 1186071:                     };
 1186072:                     r25[0] = r35;
 1186073:                     r35 = r34.jsx;
 1186074:                     r34 = r33.Text;
 1186075:                     r33 = {'style': null, 'children': null};
 1186076:                     r37 = {};
 1186077:                     r80 = _closure0_slot44;
 1186078:                     r81 = r37;
 1186079:                     r38 = copyDataProperties(r82, r81);
 1186080:                     r38 = 15;
 1186081:                     r37['paddingVertical'] = r38;
 1186082:                     r33[0] = r37;
 1186083:                     r39 = r36.i18n;
 1186084:                     r38 = r39.t;
 1186085:                     r37 = {'url': null};
 1186086:                     r36 = _closure0_slot17;
 1186087:                     r36 = r36.sensorLoggerSamplingReference;
 1186088:                     r37[0] = r36;
 1186089:                     r36 = 'settings.samplingReference.viewSamplingReference';
 1186090:                     r36 = r38.bind(r39)(r36, r37);
 1186091:                     r33[1] = r36;
 1186092:                     r33 = r35.bind(r3)(r34, r33);
 1186093:                     r25[1] = r33;
 1186094:                     r25 = r28.bind(r3)(r26, r25);
 1186095:                     r23[1] = r25;
 1186096:                     r1[0] = r23;
 1186097:                     r1 = r4.bind(r3)(r2, r1);
 1186098:                     return r1;
 1186099: case 10982:
 1186100:                     r23 = _closure0_slot42;
 1186101:                     r4 = r23.jsxs;
 1186102:                     r2 = r23.Fragment;
 1186103:                     r1 = {'children': null};
 1186104:                     r26 = r23.jsx;
 1186105:                     r25 = _closure0_slot46;
 1186106:                     r23 = {'title': null, 'subtitle': null, 'value': null, 'setValue': null, 'accentColor': null, 'isInStudy': null};
 1186107:                     r28 = _closure0_slot36;
 1186108:                     r35 = r28.i18n;
 1186109:                     r34 = r35.t;
 1186110:                     r33 = 'settings.timestamps.humanReadable';
 1186111:                     r33 = r34.bind(r35)(r33);
 1186112:                     r23[0] = r33;
 1186113:                     r34 = r28.i18n;
 1186114:                     r33 = r34.t;
 1186115:                     r28 = 'settings.timestamps.humanReadableSubtitle';
 1186116:                     r28 = r33.bind(r34)(r28);
 1186117:                     r23[1] = r28;
 1186118:                     r28 = 'off';
 1186119:                     r28 = r30 !== r28;
 1186120:                     r23[2] = r28;
 1186121:                     r30 = function(a0) { // Original name: setValue, environment: r12
 1186122:                         _fun28845: for(var _fun28845_ip = 0; ; ) switch(_fun28845_ip) {
 1186123: case 0:
 1186124:                             r3 = _closure0_slot26;
 1186125:                             r5 = r3.setHumanReadableTimestampsFormat;
 1186126:                             r4 = _closure1_slot5;
 1186127:                             r0 = undefined;
 1186128:                             r6 = a0;
 1186129:                             r3 = undefined;
 1186130:                             if(!r6) { _fun28845_ip = 34; continue _fun28845 }
 1186131: case 30:
 1186132:                             r3 = 'UTC';
 1186133: case 34:
 1186134:                             r3 = r5.bind(r0)(r4, r3);
 1186135:                             r3 = _closure0_slot28;
 1186136:                             r6 = r3.subscriptionNag;
 1186137:                             r5 = _closure1_slot4;
 1186138:                             r12 = _closure1_slot0;
 1186139:                             r2 = _closure0_slot36;
 1186140:                             r8 = r2.i18n;
 1186141:                             r7 = r8.t;
 1186142:                             r3 = 'settings.timestamps.humanReadable';
 1186143:                             r10 = r7.bind(r8)(r3);
 1186144:                             r8 = r2.i18n;
 1186145:                             r7 = r8.t;
 1186146:                             r2 = 'settings.timestamps.humanReadableSubscription';
 1186147:                             r9 = r7.bind(r8)(r2);
 1186148:                             r11 = function() { // Environment: r1
 1186149:                                 r1 = _closure0_slot26;
 1186150:                                 r2 = r1.setHumanReadableTimestampsFormat;
 1186151:                                 r1 = _closure1_slot5;
 1186152:                                 r0 = undefined;
 1186153:                                 r1 = r2.bind(r0)(r1, r0);
 1186154:                                 return r1;
 1186155:                             };
 1186156:                             r14 = undefined;
 1186157:                             r13 = r5;
 1186158:                             r1 = r15[r6](r14, r13, r12, r11, r10, r9);
 1186159:                             return r0;
 1186160:                         }
 1186161:                     };
 1186162:                     r23[3] = r30;
 1186163:                     r23[4] = r11;
 1186164:                     r23[5] = r8;
 1186165:                     r25 = r26.bind(r3)(r25, r23);
 1186166:                     r23 = new Array(2);
 1186167:                     r23[0] = r25;
 1186168:                     r25 = _closure0_slot28;
 1186169:                     r26 = r25.renderIfFn;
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
 1186244:                     r1 = _closure0_slot42;
 1186245:                     if(r8) { _fun18701_ip = 11477; continue _fun18701 }
 1186246: case 11214:
 1186247:                     r21 = r1.jsxs;
 1186248:                     r4 = r1.Fragment;
 1186249:                     r2 = {'children': null};
 1186250:                     r26 = r1.jsx;
 1186251:                     r25 = _closure0_slot47;
 1186252:                     r23 = {'title': null, 'subtitle': null, 'values': null, 'value': null, 'setValue': null, 'accentColor': null, 'navigation': null, 'subscription': null, 'pro': true, 'isInStudy': null};
 1186253:                     r30 = _closure0_slot36;
 1186254:                     r34 = r30.i18n;
 1186255:                     r33 = r34.t;
 1186256:                     r28 = 'settings.workflow.workflow';
 1186257:                     r28 = r33.bind(r34)(r28);
 1186258:                     r23[0] = r28;
 1186259:                     r34 = r30.i18n;
 1186260:                     r33 = r34.t;
 1186261:                     r28 = 'settings.workflow.workflowSubtitle';
 1186262:                     r28 = r33.bind(r34)(r28);
 1186263:                     r23[1] = r28;
 1186264:                     r28 = _closure0_slot73;
 1186265:                     r33 = 0;
 1186266:                     r28 = r28.bind(r33)();
 1186267:                     r23[2] = r28;
 1186268:                     r28 = _closure0_slot74;
 1186269:                     r28 = r28.bind(r33)();
 1186270:                     r28 = r28[r32];
 1186271:                     r23[3] = r28;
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
 1186311:                         r13 = r4;
 1186312:                         r1 = r15[r5](r14, r13, r12, r11, r10);
 1186313:                         return r0;
 1186314:                     };
 1186315:                     r23[4] = r28;
 1186316:                     r23[5] = r11;
 1186317:                     r23[6] = r10;
 1186318:                     r23[7] = r9;
 1186319:                     r23[9] = r8;
 1186320:                     r25 = r26.bind(r3)(r25, r23);
 1186321:                     r23 = new Array(2);
 1186322:                     r23[0] = r25;
 1186323:                     r28 = r1.jsx;
 1186324:                     r26 = _closure0_slot46;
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
 1186350:                     r23[1] = r25;
 1186351:                     r2[0] = r23;
 1186352:                     r2 = r21.bind(r3)(r4, r2);
 1186353:                     return r2;
 1186354: case 11477:
 1186355:                     r4 = r1.jsx;
 1186356:                     r1 = _closure0_slot6;
 1186357:                     r2 = r1.Text;
 1186358:                     r1 = {'style': null, 'children': null};
 1186359:                     r21 = {};
 1186360:                     r80 = _closure0_slot44;
 1186361:                     r81 = r21;
 1186362:                     r23 = copyDataProperties(r82, r81);
 1186363:                     r23 = 15;
 1186364:                     r21['marginBottom'] = r23;
 1186365:                     r1[0] = r21;
 1186366:                     r21 = _closure0_slot36;
 1186367:                     r25 = r21.i18n;
 1186368:                     r23 = r25.t;
 1186369:                     r21 = 'settings.workflow.cannotChangeInStudy';
 1186370:                     r21 = r23.bind(r25)(r21);
 1186371:                     r1[1] = r21;
 1186372:                     r1 = r4.bind(r3)(r2, r1);
 1186373:                     return r1;
~~~

### Device Settings and Recording Mechanism

Pseudo-source range: 1,186,483–1,187,344

Why this window matters: Boot-start OS path, inline preview/history, confirm-before-ending, Live Activity, Smart Name, Keep Awake and Proximity Lock.

Function markers near range start: setValue (line 1186272); setValue (line 1186337); setSelected (line 1186403)

~~~text
 1186483: case 11919:
 1186484:                     r13 = _closure0_slot42;
 1186485:                     r4 = r13.jsxs;
 1186486:                     r2 = r13.Fragment;
 1186487:                     r1 = {'children': null};
 1186488:                     r15 = r13.jsx;
 1186489:                     r23 = _closure0_slot46;
 1186490:                     r5 = {'title': null, 'subtitle': null, 'value': null, 'setValue': null, 'paddingTop': 0, 'accentColor': null, 'isInStudy': false};
 1186491:                     r25 = _closure0_slot36;
 1186492:                     r28 = r25.i18n;
 1186493:                     r26 = r28.t;
 1186494:                     r21 = 'settings.recordingMechanism.inlinePreview';
 1186495:                     r21 = r26.bind(r28)(r21);
 1186496:                     r5[0] = r21;
 1186497:                     r28 = r25.i18n;
 1186498:                     r26 = r28.t;
 1186499:                     r21 = 'settings.recordingMechanism.inlinePreviewSubtitle';
 1186500:                     r21 = r26.bind(r28)(r21);
 1186501:                     r5[1] = r21;
 1186502:                     r5[2] = r27;
 1186503:                     r21 = function(a0) { // Original name: setValue, environment: r12
 1186504:                         r1 = _closure0_slot26;
 1186505:                         r3 = r1.setInlinePreview;
 1186506:                         r2 = _closure1_slot5;
 1186507:                         r0 = undefined;
 1186508:                         r1 = a0;
 1186509:                         r1 = r3.bind(r0)(r2, r1);
 1186510:                         return r0;
 1186511:                     };
 1186512:                     r5[3] = r21;
 1186513:                     r5[5] = r11;
 1186514:                     r15 = r15.bind(r3)(r23, r5);
 1186515:                     r5 = new Array(3);
 1186516:                     r5[0] = r15;
 1186517:                     r15 = _closure0_slot28;
 1186518:                     r26 = r15.renderIf;
 1186519:                     r29 = r13.jsx;
 1186520:                     r28 = _closure0_slot47;
 1186521:                     r21 = {'title': null, 'subtitle': null, 'values': null, 'value': null, 'setValue': null, 'accentColor': null, 'navigation': null, 'subscription': null, 'isInStudy': false};
 1186522:                     r33 = r25.i18n;
 1186523:                     r32 = r33.t;
 1186524:                     r30 = 'settings.recordingMechanism.inlinePreviewHistory';
 1186525:                     r30 = r32.bind(r33)(r30);
 1186526:                     r21[0] = r30;
 1186527:                     r33 = r25.i18n;
 1186528:                     r32 = r33.t;
 1186529:                     r30 = 'settings.recordingMechanism.inlinePreviewHistorySubtitle';
 1186530:                     r30 = r32.bind(r33)(r30);
 1186531:                     r21[1] = r30;
 1186532:                     r30 = _closure0_slot66;
 1186533:                     r32 = 0;
 1186534:                     r30 = r30.bind(r32)();
 1186535:                     r21[2] = r30;
 1186536:                     r30 = _closure0_slot67;
 1186537:                     r30 = r30.bind(r32)();
 1186538:                     r30 = r30[r31];
 1186539:                     r21[3] = r30;
 1186540:                     r30 = function(a0) { // Original name: setValue, environment: r12
 1186541:                         r3 = _closure0_slot26;
 1186542:                         r4 = r3.setInlinePreviewHistory;
 1186543:                         r3 = _closure1_slot5;
 1186544:                         r5 = {};
 1186545:                         r2 = _closure0_slot36;
 1186546:                         r8 = r2.i18n;
 1186547:                         r7 = r8.t;
 1186548:                         r6 = 'settings.recordingMechanism.inlinePreviewHistory50';
 1186549:                         r6 = r7.bind(r8)(r6);
 1186550:                         r0 = 50;
 1186551:                         r5[6] = r0;
 1186552:                         r8 = r2.i18n;
 1186553:                         r7 = r8.t;
 1186554:                         r6 = 'settings.recordingMechanism.inlinePreviewHistory100';
 1186555:                         r6 = r7.bind(r8)(r6);
 1186556:                         r0 = 100;
 1186557:                         r5[6] = r0;
 1186558:                         r7 = r2.i18n;
 1186559:                         r6 = r7.t;
 1186560:                         r2 = 'settings.recordingMechanism.inlinePreviewHistory200';
 1186561:                         r2 = r6.bind(r7)(r2);
 1186562:                         r0 = 200;
 1186563:                         r5[2] = r0;
 1186564:                         r2 = a0;
 1186565:                         r2 = r5[r2];
 1186566:                         r1 = undefined;
 1186567:                         r2 = r4.bind(r1)(r3, r2);
 1186568:                         return r1;
 1186569:                     };
 1186570:                     r21[4] = r30;
 1186571:                     r21[5] = r11;
 1186572:                     r21[6] = r10;
 1186573:                     r21[7] = r9;
 1186574:                     r21 = r29.bind(r3)(r28, r21);
 1186575:                     r21 = r26.bind(r3)(r27, r21);
 1186576:                     r5[1] = r21;
 1186577:                     r15 = r15.renderIf;
 1186578:                     r21 = r13.jsx;
 1186579:                     r13 = {'title': null, 'subtitle': null, 'value': null, 'setValue': null, 'paddingTop': 0, 'accentColor': null, 'isInStudy': false};
 1186580:                     r28 = r25.i18n;
 1186581:                     r27 = r28.t;
 1186582:                     r26 = 'settings.recordingMechanism.startRecordingOnBoot';
 1186583:                     r26 = r27.bind(r28)(r26);
 1186584:                     r13[0] = r26;
 1186585:                     r27 = r25.i18n;
 1186586:                     r26 = r27.t;
 1186587:                     r25 = 'settings.recordingMechanism.startRecordingOnBootSubtitle';
 1186588:                     r25 = r26.bind(r27)(r25);
 1186589:                     r13[1] = r25;
 1186590:                     r13[2] = r24;
 1186591:                     r24 = async function(a0) { // Original name: setValue, environment: r12
 1186592:                         r0 = undefined;
 1186593:                         r1 = undefined;
 1186594:                         r1 = arguments;
 1186595:                         r4 = r1;
 1186596:                         r3 = makeAsyncIterator;
 1186597:                         r2 = function* (a0) { // Original name: ?anon_0_setValue, environment: r1
 1186598:                             r2 = a0;
 1186599:                             var _closure2_slot0 = r2;
 1186600:                             r0 = 0;
 1186601:                             var _closure2_slot3 = r0;
 1186602:                             var _closure2_slot2 = r0;
 1186603:                             r1 = function* (a0) { // Original name: ?anon_0_setValue, environment: r1
 1186604:                                 _fun37880: for(var _fun37880_ip = 0; ; ) switch(_fun37880_ip) {
 1186605: case 0:
 1186606:                                     r0 = _closure2_slot2;
 1186607:                                     r2 = r0;
 1186608:                                     r4 = 2;
 1186609:                                     if(!(r0 !== r4)) { _fun37880_ip = 381; continue _fun37880 }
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
 1186736: case 381:
 1186737:                                     r0 = 3;
 1186738:                                     r2 = r0;
 1186739:                                     _closure2_slot2 = r0;
 1186740:                                     r21 = 'Generator functions may not be called on executing generators';
 1186741:                                     r0 = throwTypeError(r22);
 1186742:                                 }
 1186743:                             };
 1186744:                             return r1;
 1186745:                         };
 1186746:                         r1 = this;
 1186747:                         r1 = r3.bind(r0)(r2, r1, r4);
 1186748:                         return r1;
 1186749:                     };
 1186750:                     r13[3] = r24;
 1186751:                     r13[5] = r11;
 1186752:                     r13 = r21.bind(r3)(r23, r13);
 1186753:                     r13 = r15.bind(r3)(r17, r13);
 1186754:                     r5[2] = r13;
 1186755:                     r1[0] = r5;
 1186756:                     r1 = r4.bind(r3)(r2, r1);
 1186757:                     return r1;
 1186758: case 12294:
 1186759:                     r5 = _closure0_slot42;
 1186760:                     r2 = r5.jsxs;
 1186761:                     r1 = r5.Fragment;
 1186762:                     r15 = r5.jsx;
 1186763:                     r17 = _closure0_slot46;
 1186764:                     r4 = {'title': null, 'subtitle': null, 'value': null, 'setValue': null, 'accentColor': null, 'isInStudy': null};
 1186765:                     r13 = _closure0_slot36;
 1186766:                     r24 = r13.i18n;
 1186767:                     r23 = r24.t;
 1186768:                     r21 = 'settings.recordingMechanism.confirmBeforeEnding';
 1186769:                     r21 = r23.bind(r24)(r21);
 1186770:                     r4[0] = r21;
 1186771:                     r24 = r13.i18n;
 1186772:                     r23 = r24.t;
 1186773:                     r21 = 'settings.recordingMechanism.confirmBeforeEndingSubtitle';
 1186774:                     r21 = r23.bind(r24)(r21);
 1186775:                     r4[1] = r21;
 1186776:                     r4[2] = r16;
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
 1186849:                     r6 = null;
 1186850:                     if(!r7) { _fun18701_ip = 12716; continue _fun18701 }
 1186851: case 12610:
 1186852:                     r16 = r5.jsx;
 1186853:                     r15 = _closure0_slot50;
 1186854:                     r7 = {'style': null, 'values': null, 'accentColor': null, 'value': null, 'isInStudy': null, 'setValue': null};
 1186855:                     r17 = {'marginTop': 0, 'marginBottom': 15};
 1186856:                     r7[0] = r17;
 1186857:                     r17 = global;
 1186858:                     r21 = r17.Object;
 1186859:                     r20 = r21.values;
 1186860:                     r17 = _closure0_slot85;
 1186861:                     r22 = r20.bind(r21)(r17);
 1186862:                     r21 = r22.map;
 1186863:                     r20 = function(a0) {
 1186864:                         r0 = a0;
 1186865:                         r0 = r0.name;
 1186866:                         return r0;
 1186867:                     };
 1186868:                     r20 = r21.bind(r22)(r20);
 1186869:                     r7[1] = r20;
 1186870:                     r7[2] = r11;
 1186871:                     r17 = r17[r19];
 1186872:                     r17 = r17.name;
 1186873:                     r7[3] = r17;
 1186874:                     r7[4] = r8;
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
 1186903: case 12716:
 1186904:                     r4[3] = r6;
 1186905:                     r16 = r5.jsx;
 1186906:                     r7 = _closure0_slot47;
 1186907:                     r6 = {'title': null, 'subtitle': null, 'values': null, 'value': null, 'setValue': null, 'accentColor': null, 'navigation': null, 'subscription': null, 'isInStudy': null};
 1186908:                     r19 = r13.i18n;
 1186909:                     r17 = r19.t;
 1186910:                     r15 = 'settings.recordingMechanism.keepAwake';
 1186911:                     r15 = r17.bind(r19)(r15);
 1186912:                     r6[0] = r15;
 1186913:                     r19 = r13.i18n;
 1186914:                     r17 = r19.t;
 1186915:                     r15 = 'settings.recordingMechanism.keepAwakeSubtitle';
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
 1186967:                     r6 = r16.bind(r3)(r7, r6);
 1186968:                     r4[4] = r6;
 1186969:                     r6 = r5.jsx;
 1186970:                     r5 = {'title': null, 'subtitle': null, 'values': null, 'value': null, 'setValue': null, 'accentColor': null, 'navigation': null, 'subscription': null, 'isInStudy': null};
 1186971:                     r18 = r13.i18n;
 1186972:                     r17 = r18.t;
 1186973:                     r16 = 'settings.recordingMechanism.proximityLock';
 1186974:                     r16 = r17.bind(r18)(r16);
 1186975:                     r5[0] = r16;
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
 1187019:                     r0[0] = r4;
 1187020:                     r0 = r2.bind(r3)(r1, r0);
 1187021:                     return r0;
 1187022:                 }
 1187023:             };
 1187024:             var _closure0_slot32 = r11;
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
 1187086:                     r2 = r3.subscription;
 1187087:                     r8 = r3.logReason;
 1187088:                     r6 = r3.style;
 1187089:                     r0 = undefined;
 1187090:                     if(!(r6 === r0)) { _fun18727_ip = 38; continue _fun18727 }
 1187091: case 36:
 1187092:                     r6 = {};
 1187093: case 38:
 1187094:                     r1 = null;
 1187095:                     if(!(r2 == r1)) { _fun18727_ip = 117; continue _fun18727 }
 1187096: case 44:
 1187097:                     r2 = _closure0_slot42;
 1187098:                     r4 = r2.jsx;
 1187099:                     r3 = _closure0_slot51;
 1187100:                     r2 = {'navigation': null, 'logReason': null, 'accentColor': null, 'style': null, 'text': null};
 1187101:                     r2[0] = r9;
 1187102:                     r2[1] = r8;
 1187103:                     r2[2] = r7;
 1187104:                     r2[3] = r6;
 1187105:                     r5 = _closure0_slot36;
 1187106:                     r7 = r5.i18n;
 1187107:                     r6 = r7.t;
 1187108:                     r5 = 'settings.paid';
 1187109:                     r5 = r6.bind(r7)(r5);
 1187110:                     r2[4] = r5;
 1187111:                     r2 = r4.bind(r0)(r3, r2);
 1187112:                     return r2;
 1187113: case 117:
 1187114:                     return r1;
 1187115:                 }
 1187116:             };
 1187117:             r4 = r8.bind(r9)(r4);
 1187118:             var _closure0_slot48 = r4;
 1187119:             r4['displayName'] = r7;
 1187120:             r8 = r2.default;
 1187121:             r7 = r8.memo;
 1187122:             r4 = function(a0) { // Environment: r3
 1187123:                 _fun18728: for(var _fun18728_ip = 0; ; ) switch(_fun18728_ip) {
 1187124: case 0:
 1187125:                     r3 = a0;
 1187126:                     r6 = r3.accentColor;
 1187127:                     r9 = r3.navigation;
 1187128:                     r4 = r3.subscription;
 1187129:                     r8 = r3.logReason;
 1187130:                     r7 = r3.style;
 1187131:                     r1 = undefined;
 1187132:                     if(!(r7 === r1)) { _fun18728_ip = 38; continue _fun18728 }
 1187133: case 36:
 1187134:                     r7 = {};
 1187135: case 38:
 1187136:                     r2 = null;
 1187137:                     if(!(r4 != r2)) { _fun18728_ip = 52; continue _fun18728 }
 1187138: case 44:
 1187139:                     r3 = 'ultimate';
 1187140:                     if(!(r4 !== r3)) { _fun18728_ip = 123; continue _fun18728 }
 1187141: case 52:
 1187142:                     r4 = _closure0_slot42;
 1187143:                     r5 = r4.jsx;
 1187144:                     r4 = _closure0_slot51;
 1187145:                     r3 = {'navigation': null, 'logReason': null, 'accentColor': null, 'style': null, 'text': 'Ultimate'};
 1187146:                     r3[0] = r9;
 1187147:                     r3[1] = r8;
 1187148:                     r3[2] = r6;
 1187149:                     r6 = {};
 1187150:                     r11 = r6;
 1187151:                     r10 = r7;
 1187152:                     r7 = copyDataProperties(r12, r11);
 1187153:                     r0 = 105;
 1187154:                     r6['width'] = r0;
 1187155:                     r3[3] = r6;
 1187156:                     r3 = r5.bind(r1)(r4, r3);
 1187157:                     return r3;
 1187158: case 123:
 1187159:                     return r2;
 1187160:                 }
 1187161:             };
 1187162:             r4 = r7.bind(r8)(r4);
 1187163:             var _closure0_slot49 = r4;
 1187164:             r4['displayName'] = r6;
 1187165:             r4 = ['2', '4', '10', '15'];
 1187166:             var _closure0_slot84 = r4;
 1187167:             r4 = {'default': null, 'preferStreet': null, 'preferCity': null};
 1187168:             r6 = {'name': 'Default', 'value': null};
 1187169:             r7 = ['name', 'street', 'postalCode', 'district', 'city', 'subregion'];
 1187170:             r6[1] = r7;
 1187171:             r4[0] = r6;
 1187172:             r6 = {'name': 'Prefer Street', 'value': null};
 1187173:             r7 = ['street', 'district', 'city', 'subregion'];
 1187174:             r6[1] = r7;
 1187175:             r4[1] = r6;
 1187176:             r6 = {'name': 'Prefer City', 'value': null};
 1187177:             r7 = ['city', 'district', 'subregion'];
 1187178:             r6[1] = r7;
 1187179:             r4[2] = r6;
 1187180:             var _closure0_slot85 = r4;
 1187181:             r4 = r2.default;
 1187182:             r2 = r4.memo;
 1187183:             r2 = r2.bind(r4)(r5);
 1187184:             var _closure0_slot88 = r2;
 1187185:             r2 = {'wide-angle-camera': 'Wide', 'ultra-wide-angle-camera': 'Ultra Wide', 'telephoto-camera': 'Telephoto'};
 1187186:             var _closure0_slot91 = r2;
 1187187:             r2 = {'wide-angle-camera': 'scan-outline', 'ultra-wide-angle-camera': 'expand-outline', 'telephoto-camera': 'contract-outline'};
 1187188:             var _closure0_slot92 = r2;
 1187189:             r4 = {'title': 'settings.sectionTitle.recordingMechanism', 'icon': 'settings', 'data': null};
 1187190:             r2 = ['recordingMechanism'];
 1187191:             r4[2] = r2;
 1187192:             r2 = new Array(34);
 1187193:             r2[0] = r4;
 1187194:             r4 = {'title': 'settings.sectionTitle.recordingWorkflow', 'icon': 'hammer', 'data': null};
 1187195:             r5 = ['workflow'];
 1187196:             r4[2] = r5;
 1187197:             r2[1] = r4;
 1187198:             r4 = {'title': 'settings.sectionTitle.timestamps', 'icon': 'calendar', 'data': null, 'pro': true};
 1187199:             r5 = ['timestamps'];
 1187200:             r4[2] = r5;
 1187201:             r2[2] = r4;
 1187202:             r4 = {'title': 'settings.sectionTitle.clock', 'icon': 'time', 'data': null, 'pro': true};
 1187203:             r5 = ['ntp'];
 1187204:             r4[2] = r5;
 1187205:             r2[3] = r4;
 1187206:             r4 = {'title': 'settings.sectionTitle.microphone', 'icon': 'mic', 'data': null};
 1187207:             r5 = ['microphoneConfiguration'];
 1187208:             r4[2] = r5;
 1187209:             r2[4] = r4;
 1187210:             r4 = {'title': 'settings.sectionTitle.location', 'icon': 'location', 'data': null};
 1187211:             r5 = ['gpsConfiguration'];
 1187212:             r4[2] = r5;
 1187213:             r2[5] = r4;
 1187214:             r4 = {'title': 'settings.sectionTitle.bluetooth', 'icon': 'bluetooth', 'data': null};
 1187215:             r5 = ['bluetoothConfiguration'];
 1187216:             r4[2] = r5;
 1187217:             r2[6] = r4;
 1187218:             r4 = {'title': 'settings.sectionTitle.additionalData', 'icon': 'analytics', 'data': null};
 1187219:             r5 = ['additionalData'];
 1187220:             r4[2] = r5;
 1187221:             r2[7] = r4;
 1187222:             r4 = {'title': 'settings.sectionTitle.camera', 'icon': 'camera', 'data': null};
 1187223:             r5 = ['cameraConfiguration'];
 1187224:             r4[2] = r5;
 1187225:             r2[8] = r4;
 1187226:             r4 = {'title': 'settings.sectionTitle.audioIndicator', 'icon': 'musical-notes', 'data': null, 'pro': true};
 1187227:             r5 = ['audioIndicator'];
 1187228:             r4[2] = r5;
 1187229:             r2[9] = r4;
 1187230:             r4 = {'title': 'settings.sectionTitle.checkpoint', 'icon': 'flag', 'data': null};
 1187231:             r5 = ['checkpoint'];
 1187232:             r4[2] = r5;
 1187233:             r2[10] = r4;
 1187234:             r4 = {'title': 'settings.sectionTitle.standardisation', 'icon': 'globe', 'data': null};
 1187235:             r5 = ['standardisation'];
 1187236:             r4[2] = r5;
 1187237:             r2[11] = r4;
 1187238:             r4 = {'title': 'Orientation (AHRS)', 'icon': 'cube', 'data': null};
 1187239:             r5 = ['sensorZoo_orientation'];
 1187240:             r4[2] = r5;
 1187241:             r2[12] = r4;
 1187242:             r4 = {'title': 'Step Counter', 'icon': 'footsteps', 'data': null};
 1187243:             r5 = ['sensorZoo_stepCounter'];
 1187244:             r4[2] = r5;
 1187245:             r2[13] = r4;
 1187246:             r4 = {'title': 'Compass', 'icon': 'compass', 'data': null};
 1187247:             r5 = ['sensorZoo_compass'];
 1187248:             r4[2] = r5;
 1187249:             r2[14] = r4;
 1187250:             r4 = {'title': 'Location', 'icon': 'trail-sign', 'data': null};
 1187251:             r5 = ['sensorZoo_location'];
 1187252:             r4[2] = r5;
 1187253:             r2[15] = r4;
 1187254:             r4 = {'title': 'System Backup', 'icon': 'save', 'data': null};
 1187255:             r5 = ['sensorZooBackup'];
 1187256:             r4[2] = r5;
 1187257:             r2[16] = r4;
 1187258:             r4 = {'title': 'Stream', 'icon': 'radio', 'data': null, 'beta': true};
 1187259:             r5 = ['stream'];
 1187260:             r4[2] = r5;
 1187261:             r2[17] = r4;
 1187262:             r4 = {'title': 'settings.sectionTitle.manageStreams', 'icon': 'folder-open', 'data': null};
 1187263:             r5 = ['manageStreams'];
 1187264:             r4[2] = r5;
 1187265:             r2[18] = r4;
 1187266:             r4 = {'title': 'settings.sectionTitle.streamTips', 'icon': 'bulb', 'data': null};
 1187267:             r5 = ['streamTips'];
 1187268:             r4[2] = r5;
 1187269:             r2[19] = r4;
 1187270:             r4 = {'title': 'settings.sectionTitle.httpPush', 'icon': 'cloud-upload', 'data': null};
 1187271:             r5 = ['httpDataPush'];
 1187272:             r4[2] = r5;
 1187273:             r2[20] = r4;
 1187274:             r4 = {'title': 'settings.sectionTitle.mqttPublishing', 'icon': 'git-network-sharp', 'data': null, 'pro': true};
 1187275:             r5 = ['mqttDataPush'];
 1187276:             r4[2] = r5;
 1187277:             r2[21] = r4;
 1187278:             r4 = {'title': 'settings.sectionTitle.mqttSubscription', 'icon': 'log-in', 'data': null, 'pro': true};
 1187279:             r5 = ['mqttSubscription'];
 1187280:             r4[2] = r5;
 1187281:             r2[22] = r4;
 1187282:             r4 = {'title': 'settings.sectionTitle.pushInterruptions', 'icon': 'notifications', 'data': null, 'pro': true};
 1187283:             r5 = ['pushInterruptions'];
 1187284:             r4[2] = r5;
 1187285:             r2[23] = r4;
 1187286:             r4 = {'title': 'settings.sectionTitle.meshtastic', 'icon': 'hardware-chip', 'data': null, 'pro': true, 'beta': true};
 1187287:             r5 = ['meshtastic'];
 1187288:             r4[2] = r5;
 1187289:             r2[24] = r4;
 1187290:             r4 = {'title': 'settings.sectionTitle.samplingFrequencies', 'icon': 'speedometer', 'data': null};
 1187291:             r5 = ['samplingFrequencies'];
 1187292:             r4[2] = r5;
 1187293:             r2[25] = r4;
 1187294:             r4 = {'title': 'settings.sectionTitle.watch', 'icon': 'watch', 'data': null};
 1187295:             r5 = ['watchSampling'];
 1187296:             r4[2] = r5;
 1187297:             r2[26] = r4;
 1187298:             r4 = {'title': 'settings.sectionTitle.samplingReference', 'icon': 'book', 'data': null};
 1187299:             r5 = ['samplingReference'];
 1187300:             r4[2] = r5;
 1187301:             r2[27] = r4;
 1187302:             r4 = {'title': 'settings.sectionTitle.sensorSections', 'icon': 'list', 'data': null};
 1187303:             r5 = ['orderSensors'];
 1187304:             r4[2] = r5;
 1187305:             r2[28] = r4;
 1187306:             r4 = {'title': 'settings.sectionTitle.annotationPresets', 'icon': 'pencil', 'data': null};
 1187307:             r5 = ['annotationPresets'];
 1187308:             r4[2] = r5;
 1187309:             r2[29] = r4;
 1187310:             r4 = {'title': 'settings.sectionTitle.deviceSettings', 'icon': 'hardware-chip', 'data': null};
 1187311:             r5 = ['deviceSettings'];
 1187312:             r4[2] = r5;
 1187313:             r2[30] = r4;
 1187314:             r4 = {'title': 'settings.sectionTitle.customDecoders', 'icon': 'code-slash', 'data': null};
 1187315:             r5 = ['customDecoders'];
 1187316:             r4[2] = r5;
 1187317:             r2[31] = r4;
 1187318:             r4 = {'title': 'settings.sectionTitle.exportShareRestore', 'icon': 'save', 'data': null};
 1187319:             r5 = ['saveExportAndRestore'];
 1187320:             r4[2] = r5;
 1187321:             r2[32] = r4;
 1187322:             r4 = {'title': 'settings.sectionTitle.language', 'icon': 'language', 'data': null};
 1187323:             r5 = ['languageSetting'];
 1187324:             r4[2] = r5;
 1187325:             r2[33] = r4;
 1187326:             var _closure0_slot97 = r2;
 1187327:             r0 = 10;
 1187328:             var _closure0_slot99 = r0;
 1187329:             r2 = 'https://github.com/tszheichoi/awesome-sensor-logger/blob/main/PUSHING.md#sensor-logger-stream';
 1187330:             var _closure0_slot106 = r2;
 1187331:             return r1;
 1187332:         }
 1187333:     };
 1187334:     r3 = r8.bind(r2)(r3, r7, r6);
 1187335:     r8 = r0.__d;
 1187336:     r7 = 2510;
 1187337:     r6 = [53, 295, 2511, 2665, 230];
 1187338:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
 1187339:         _fun2517: for(var _fun2517_ip = 0; ; ) switch(_fun2517_ip) {
 1187340: case 0:
 1187341:             r8 = a1;
 1187342:             r11 = a5;
 1187343:             r7 = a6;
 1187344:             r2 = undefined;
~~~

### Combined CSV aggregation settings screen

Pseudo-source range: 1,054,490–1,055,555

Why this window matters: Draft state, aggregation option choices/defaults, beforeRemove persistence branch and worker argument mapping.

Function markers near range start: onPress (line 1054241); get (line 1054297); Option (line 1054366); onPress (line 1054408); onChange (line 1054466); AggregationSettingsScreen (line 1054490)

~~~text
 1054490:             r4 = function(a0) { // Original name: AggregationSettingsScreen, environment: r2
 1054491:                 _fun18320: for(var _fun18320_ip = 0; ; ) switch(_fun18320_ip) {
 1054492: case 0:
 1054493:                     r3 = a0;
 1054494:                     r10 = r3.navigation;
 1054495:                     var _closure1_slot0 = r10;
 1054496:                     r0 = undefined;
 1054497:                     var _closure1_slot1 = r0;
 1054498:                     var _closure1_slot2 = r0;
 1054499:                     var _closure1_slot3 = r0;
 1054500:                     var _closure1_slot4 = r0;
 1054501:                     var _closure1_slot5 = r0;
 1054502:                     r12 = _closure0_slot6;
 1054503:                     r3 = r12.useStore;
 1054504:                     r4 = r3.bind(r0)();
 1054505:                     r5 = r4;
 1054506:                     r3 = r5[Symbol.iterator];
 1054507:                     r5 = r3().next;
 1054508:                     r4 = r5;
 1054509:                     r4 = r4().value;
 1054510:                     r6 = r3;
 1054511:                     r1 = r6 === r0;
 1054512:                     r9 = undefined;
 1054513:                     if(r1) { _fun18320_ip = 82; continue _fun18320 }
 1054514: case 79:
 1054515:                     r9 = r4;
 1054516: case 82:
 1054517:                     _closure1_slot1 = r9;
 1054518:                     r4 = undefined;
 1054519:                     if(r1) { _fun18320_ip = 116; continue _fun18320 }
 1054520: case 91:
 1054521:                     r5 = r5().value;
 1054522:                     r6 = r3;
 1054523:                     r2 = r6 === r0;
 1054524:                     r4 = undefined;
 1054525:                     r1 = r2;
 1054526:                     if(r2) { _fun18320_ip = 116; continue _fun18320 }
 1054527: case 110:
 1054528:                     r4 = r5;
 1054529:                     r1 = r2;
 1054530: case 116:
 1054531:                     _closure1_slot2 = r4;
 1054532:                     if(r1) { _fun18320_ip = 126; continue _fun18320 }
 1054533: case 123:
 1054534:                     r3.return();
 1054535: case 126:
 1054536:                     r3 = r12.getAccentColor;
 1054537:                     r22 = r3.bind(r0)(r9);
 1054538:                     _closure1_slot3 = r22;
 1054539:                     r3 = _closure0_slot10;
 1054540:                     r3 = r3.useHorizontalSafePadding;
 1054541:                     r7 = r3.bind(r0)();
 1054542:                     r5 = _closure0_slot3;
 1054543:                     r8 = r5.default;
 1054544:                     r6 = r8.useState;
 1054545:                     r3 = {'resampling': null, 'numericDownsampling': null, 'numericDownsamplingAbs': null, 'categoricalDownsampling': null, 'upsampling': null};
 1054546:                     r13 = r12.getResampling;
 1054547:                     r13 = r13.bind(r0)(r9);
 1054548:                     r3[0] = r13;
 1054549:                     r13 = r12.getNumericDownsampling;
 1054550:                     r13 = r13.bind(r0)(r9);
 1054551:                     r3[1] = r13;
 1054552:                     r13 = r12.getNumericDownsamplingAbs;
 1054553:                     r13 = r13.bind(r0)(r9);
 1054554:                     r3[2] = r13;
 1054555:                     r13 = r12.getCategoricalDownsampling;
 1054556:                     r13 = r13.bind(r0)(r9);
 1054557:                     r3[3] = r13;
 1054558:                     r12 = r12.getUpsampling;
 1054559:                     r12 = r12.bind(r0)(r9);
 1054560:                     r3[4] = r12;
 1054561:                     r3 = r6.bind(r8)(r3);
 1054562:                     r12 = r3;
 1054563:                     r6 = r12[Symbol.iterator];
 1054564:                     r12 = r6().next;
 1054565:                     r3 = r12;
 1054566:                     r8 = r3().value;
 1054567:                     r3 = r6;
 1054568:                     r1 = r3 === r0;
 1054569:                     r3 = undefined;
 1054570:                     if(r1) { _fun18320_ip = 283; continue _fun18320 }
 1054571: case 280:
 1054572:                     r3 = r8;
 1054573: case 283:
 1054574:                     _closure1_slot4 = r3;
 1054575:                     r8 = undefined;
 1054576:                     if(r1) { _fun18320_ip = 317; continue _fun18320 }
 1054577: case 292:
 1054578:                     r12 = r12().value;
 1054579:                     r13 = r6;
 1054580:                     r2 = r13 === r0;
 1054581:                     r8 = undefined;
 1054582:                     r1 = r2;
 1054583:                     if(r2) { _fun18320_ip = 317; continue _fun18320 }
 1054584: case 311:
 1054585:                     r8 = r12;
 1054586:                     r1 = r2;
 1054587: case 317:
 1054588:                     _closure1_slot5 = r8;
 1054589:                     if(r1) { _fun18320_ip = 327; continue _fun18320 }
 1054590: case 324:
 1054591:                     r6.return();
 1054592: case 327:
 1054593:                     r13 = r5.default;
 1054594:                     r12 = r13.useLayoutEffect;
 1054595:                     r8 = new Array(2);
 1054596:                     r8[0] = r22;
 1054597:                     r8[1] = r10;
 1054598:                     r6 = function() { // Environment: r15
 1054599:                         r3 = _closure1_slot0;
 1054600:                         r1 = _closure1_slot3;
 1054601:                         var _closure1_slot0 = r1;
 1054602:                         r2 = r3.setOptions;
 1054603:                         r1 = {'headerRight': null};
 1054604:                         r4 = function() { // Original name: headerRight, environment: r4
 1054605:                             r5 = _closure0_slot12;
 1054606:                             r3 = r5.jsx;
 1054607:                             r1 = _closure0_slot4;
 1054608:                             r2 = r1.TouchableOpacity;
 1054609:                             r1 = {'style': null, 'onPress': null, 'children': null};
 1054610:                             r6 = {'width': 32, 'height': 32, 'alignItems': 'center', 'justifyContent': 'center'};
 1054611:                             r1[0] = r6;
 1054612:                             r6 = function() { // Original name: onPress, environment: r4
 1054613:                                 r1 = _closure0_slot4;
 1054614:                                 r4 = r1.Alert;
 1054615:                                 r3 = r4.alert;
 1054616:                                 r2 = 'Configure how your data should be resampled. The diagram along the top is a cartoon illustration of the current settings, as applied to 3 fictitious sensors, and how they will be combined into a single output.';
 1054617:                                 r1 = 'Aggregation Settings';
 1054618:                                 r1 = r3.bind(r4)(r1, r2);
 1054619:                                 r0 = undefined;
 1054620:                                 return r0;
 1054621:                             };
 1054622:                             r1[1] = r6;
 1054623:                             r6 = r5.jsx;
 1054624:                             r4 = _closure0_slot0;
 1054625:                             r5 = r4.default;
 1054626:                             r4 = {'name': 'question-circle', 'size': 22, 'color': null};
 1054627:                             r7 = _closure1_slot0;
 1054628:                             r4[2] = r7;
 1054629:                             r0 = undefined;
 1054630:                             r4 = r6.bind(r0)(r5, r4);
 1054631:                             r1[2] = r4;
 1054632:                             r1 = r3.bind(r0)(r2, r1);
 1054633:                             return r1;
 1054634:                         };
 1054635:                         r1[0] = r4;
 1054636:                         r1 = r2.bind(r3)(r1);
 1054637:                         r0 = undefined;
 1054638:                         return r0;
 1054639:                     };
 1054640:                     r6 = r12.bind(r13)(r6, r8);
 1054641:                     r6 = _closure0_slot2;
 1054642:                     r8 = r6.useFocusEffect;
 1054643:                     r14 = r5.default;
 1054644:                     r13 = r14.useCallback;
 1054645:                     r12 = new Array(2);
 1054646:                     r12[0] = r22;
 1054647:                     r12[1] = r10;
 1054648:                     r6 = function() { // Environment: r15
 1054649:                         r3 = _closure1_slot0;
 1054650:                         r1 = _closure1_slot3;
 1054651:                         var _closure1_slot0 = r1;
 1054652:                         r2 = r3.setOptions;
 1054653:                         r1 = {'headerRight': null};
 1054654:                         r4 = /* fn#28207 already emitted */;
 1054655:                         r1[0] = r4;
 1054656:                         r1 = r2.bind(r3)(r1);
 1054657:                         r0 = undefined;
 1054658:                         return r0;
 1054659:                     };
 1054660:                     r6 = r13.bind(r14)(r6, r12);
 1054661:                     r6 = r8.bind(r0)(r6);
 1054662:                     r8 = r5.default;
 1054663:                     r6 = r8.useEffect;
 1054664:                     r5 = new Array(4);
 1054665:                     r5[0] = r10;
 1054666:                     r5[1] = r9;
 1054667:                     r5[2] = r3;
 1054668:                     r5[3] = r4;
 1054669:                     r4 = function() { // Environment: r15
 1054670:                         r3 = _closure1_slot0;
 1054671:                         r2 = r3.addListener;
 1054672:                         r1 = 'beforeRemove';
 1054673:                         r0 = function(a0) { // Environment: r0
 1054674:                             _fun34889: for(var _fun34889_ip = 0; ; ) switch(_fun34889_ip) {
 1054675: case 0:
 1054676:                                 r2 = a0;
 1054677:                                 r2 = r2.data;
 1054678:                                 r2 = r2.action;
 1054679:                                 r3 = r2.type;
 1054680:                                 r2 = 'RESET';
 1054681:                                 if(!(r3 !== r2)) { _fun34889_ip = 56; continue _fun34889 }
 1054682: case 27:
 1054683:                                 r3 = global;
 1054684:                                 r3 = r3.setTimeout;
 1054685:                                 r0 = 1;
 1054686:                                 r1 = undefined;
 1054687:                                 r2 = function() { // Environment: r2
 1054688:                                     r2 = _closure1_slot2;
 1054689:                                     r1 = {};
 1054690:                                     r5 = _closure1_slot1;
 1054691:                                     r6 = r1;
 1054692:                                     r4 = copyDataProperties(r7, r6);
 1054693:                                     r3 = _closure1_slot4;
 1054694:                                     r4 = r3.resampling;
 1054695:                                     r1['resampling'] = r4;
 1054696:                                     r4 = r3.numericDownsampling;
 1054697:                                     r1['numericDownsampling'] = r4;
 1054698:                                     r4 = r3.numericDownsamplingAbs;
 1054699:                                     r1['numericDownsamplingAbs'] = r4;
 1054700:                                     r4 = r3.categoricalDownsampling;
 1054701:                                     r1['categoricalDownsampling'] = r4;
 1054702:                                     r3 = r3.upsampling;
 1054703:                                     r1['upsampling'] = r3;
 1054704:                                     r0 = undefined;
 1054705:                                     r1 = r2.bind(r0)(r1);
 1054706:                                     return r0;
 1054707:                                 };
 1054708:                                 r2 = r3.bind(r1)(r2, r0);
 1054709:                                 return r1;
 1054710: case 56:
 1054711:                                 r1 = undefined;
 1054712:                                 return r1;
 1054713:                             }
 1054714:                         };
 1054715:                         r0 = r2.bind(r3)(r1, r0);
 1054716:                         return r0;
 1054717:                     };
 1054718:                     r4 = r6.bind(r8)(r4, r5);
 1054719:                     r4 = r3.numericDownsamplingAbs;
 1054720:                     r6 = '(a, b)';
 1054721:                     r8 = 'yes';
 1054722:                     if(!(r4 === r8)) { _fun18320_ip = 472; continue _fun18320 }
 1054723: case 468:
 1054724:                     r6 = '(|a|, |b|)';
 1054725: case 472:
 1054726:                     r4 = r3.numericDownsamplingAbs;
 1054727:                     r5 = '(c, d)';
 1054728:                     if(!(r4 === r8)) { _fun18320_ip = 490; continue _fun18320 }
 1054729: case 486:
 1054730:                     r5 = '(|c|, |d|)';
 1054731: case 490:
 1054732:                     r4 = r3.numericDownsampling;
 1054733:                     r21 = r4 + r6;
 1054734:                     r4 = r3.numericDownsampling;
 1054735:                     r20 = r4 + r5;
 1054736:                     r5 = r3.upsampling;
 1054737:                     r19 = 'e';
 1054738:                     r4 = 'null';
 1054739:                     if(!(r5 === r4)) { _fun18320_ip = 531; continue _fun18320 }
 1054740: case 528:
 1054741:                     r19 = r4;
 1054742: case 531:
 1054743:                     r5 = r3.categoricalDownsampling;
 1054744:                     r18 = 'True';
 1054745:                     r4 = 'last';
 1054746:                     if(!(r5 === r4)) { _fun18320_ip = 553; continue _fun18320 }
 1054747: case 549:
 1054748:                     r18 = 'False';
 1054749: case 553:
 1054750:                     r4 = r3.resampling;
 1054751:                     r3 = '0.01s';
 1054752:                     if(!(r4 !== r3)) { _fun18320_ip = 669; continue _fun18320 }
 1054753: case 567:
 1054754:                     r3 = '0.1s';
 1054755:                     if(!(r4 !== r3)) { _fun18320_ip = 657; continue _fun18320 }
 1054756: case 575:
 1054757:                     r3 = '1s';
 1054758:                     if(!(r4 !== r3)) { _fun18320_ip = 645; continue _fun18320 }
 1054759: case 583:
 1054760:                     r3 = '10s';
 1054761:                     if(!(r4 !== r3)) { _fun18320_ip = 633; continue _fun18320 }
 1054762: case 591:
 1054763:                     r3 = '1min';
 1054764:                     if(!(r4 !== r3)) { _fun18320_ip = 621; continue _fun18320 }
 1054765: case 599:
 1054766:                     r3 = '10min';
 1054767:                     r17 = undefined;
 1054768:                     if(!(r4 === r3)) { _fun18320_ip = 679; continue _fun18320 }
 1054769: case 609:
 1054770:                     r17 = ['t = 0', 't = 2.5', 't = 5', 't = 10', 't = 15', 't = 0', 't = 10'];
 1054771:                     _fun18320_ip = 679; continue _fun18320;
 1054772: case 621:
 1054773:                     r17 = ['t = 0', 't = 0.25', 't = 0.5', 't = 1', 't = 1.5', 't = 0', 't = 1'];
 1054774:                     _fun18320_ip = 679; continue _fun18320;
 1054775: case 633:
 1054776:                     r17 = ['t = 0', 't = 2.5', 't = 5', 't = 10', 't = 15', 't = 0', 't = 10'];
 1054777:                     _fun18320_ip = 679; continue _fun18320;
 1054778: case 645:
 1054779:                     r17 = ['t = 0', 't = 0.25', 't = 0.5', 't = 1', 't = 1.5', 't = 0', 't = 1'];
 1054780:                     _fun18320_ip = 679; continue _fun18320;
 1054781: case 657:
 1054782:                     r17 = ['t = 0', 't = 0.025', 't = 0.05', 't = 0.1', 't = 0.15', 't = 0', 't = 0.1'];
 1054783:                     _fun18320_ip = 679; continue _fun18320;
 1054784: case 669:
 1054785:                     r17 = ['t = 0', 't = .0025', 't = .005', 't = .01', 't = .015', 't = 0', 't = 0.01'];
 1054786: case 679:
 1054787:                     r12 = _closure0_slot12;
 1054788:                     r5 = r12.jsxs;
 1054789:                     r10 = _closure0_slot4;
 1054790:                     r4 = r10.View;
 1054791:                     r3 = {'style': null, 'children': null};
 1054792:                     r6 = {'backgroundColor': null, 'flex': 1};
 1054793:                     r14 = _closure0_slot5;
 1054794:                     r8 = r14.default;
 1054795:                     r8 = r8.white;
 1054796:                     r6[0] = r8;
 1054797:                     r24 = r6;
 1054798:                     r23 = r7;
 1054799:                     r7 = copyDataProperties(r25, r24);
 1054800:                     r3[0] = r6;
 1054801:                     r8 = r12.jsx;
 1054802:                     r7 = r10.View;
 1054803:                     r6 = {'style': null, 'children': null};
 1054804:                     r9 = {'marginVertical': 10, 'marginHorizontal': 10};
 1054805:                     r6[0] = r9;
 1054806:                     r16 = r12.jsx;
 1054807:                     r13 = _closure0_slot21;
 1054808:                     r9 = {'accentColor': null, 'upperLeft': null, 'lowerLeft': null, 'lowerBottom': null, 'upperRight': null, 'timeCoordinates': null};
 1054809:                     r9[0] = r22;
 1054810:                     r9[1] = r21;
 1054811:                     r9[2] = r20;
 1054812:                     r9[3] = r19;
 1054813:                     r9[4] = r18;
 1054814:                     r9[5] = r17;
 1054815:                     r9 = r16.bind(r0)(r13, r9);
 1054816:                     r6[1] = r9;
 1054817:                     r7 = r8.bind(r0)(r7, r6);
 1054818:                     r6 = new Array(3);
 1054819:                     r6[0] = r7;
 1054820:                     r9 = r12.jsx;
 1054821:                     r7 = _closure0_slot7;
 1054822:                     r8 = r7.ThinDivider;
 1054823:                     r7 = {};
 1054824:                     r7 = r9.bind(r0)(r8, r7);
 1054825:                     r6[1] = r7;
 1054826:                     r9 = r12.jsxs;
 1054827:                     r8 = r10.ScrollView;
 1054828:                     r7 = {'style': null, 'children': null};
 1054829:                     r13 = {'backgroundColor': null};
 1054830:                     r14 = r14.default;
 1054831:                     r14 = r14.white;
 1054832:                     r13[0] = r14;
 1054833:                     r7[0] = r13;
 1054834:                     r14 = r12.jsx;
 1054835:                     r13 = r10.View;
 1054836:                     r10 = {'style': null, 'children': null};
 1054837:                     r16 = {'marginHorizontal': 10};
 1054838:                     r10[0] = r16;
 1054839:                     r16 = global;
 1054840:                     r18 = r16.Object;
 1054841:                     r17 = r18.keys;
 1054842:                     r16 = _closure0_slot13;
 1054843:                     r17 = r17.bind(r18)(r16);
 1054844:                     r16 = r17.map;
 1054845:                     r15 = function(a0, a1) { // Environment: r15
 1054846:                         r3 = _closure0_slot12;
 1054847:                         r4 = r3.jsx;
 1054848:                         r3 = _closure0_slot14;
 1054849:                         r2 = {'optionKey': null, 'accentColor': null, 'internalState': null, 'setInternalState': null};
 1054850:                         r5 = a0;
 1054851:                         r2[0] = r5;
 1054852:                         r5 = _closure1_slot3;
 1054853:                         r2[1] = r5;
 1054854:                         r5 = _closure1_slot4;
 1054855:                         r2[2] = r5;
 1054856:                         r1 = _closure1_slot5;
 1054857:                         r2[3] = r1;
 1054858:                         r0 = undefined;
 1054859:                         r1 = a1;
 1054860:                         r1 = r4.bind(r0)(r3, r2, r1);
 1054861:                         return r1;
 1054862:                     };
 1054863:                     r15 = r16.bind(r17)(r15);
 1054864:                     r10[1] = r15;
 1054865:                     r13 = r14.bind(r0)(r13, r10);
 1054866:                     r10 = new Array(2);
 1054867:                     r10[0] = r13;
 1054868:                     r13 = r12.jsx;
 1054869:                     r11 = _closure0_slot8;
 1054870:                     r12 = r11.TipFootnote;
 1054871:                     r11 = {'text': 'Resampling and aggregation creates temporary files on your device. Ensure there is enough free disk space.'};
 1054872:                     r11 = r13.bind(r0)(r12, r11);
 1054873:                     r10[1] = r11;
 1054874:                     r7[1] = r10;
 1054875:                     r7 = r9.bind(r0)(r8, r7);
 1054876:                     r6[2] = r7;
 1054877:                     r3[1] = r6;
 1054878:                     r3 = r5.bind(r0)(r4, r3);
 1054879:                     return r3;
 1054880:                 }
 1054881:             };
 1054882:             var _closure0_slot16 = r4;
 1054883:             r4 = function(a0) { // Original name: DataPoint, environment: r2
 1054884:                 _fun18321: for(var _fun18321_ip = 0; ; ) switch(_fun18321_ip) {
 1054885: case 0:
 1054886:                     r2 = a0;
 1054887:                     r1 = r2.accentColor;
 1054888:                     r7 = r2.text;
 1054889:                     r5 = _closure0_slot12;
 1054890:                     r3 = r5.jsx;
 1054891:                     r4 = _closure0_slot4;
 1054892:                     r2 = r4.View;
 1054893:                     r8 = null;
 1054894:                     if(!r7) { _fun18321_ip = 42; continue _fun18321 }
 1054895: case 39:
 1054896:                     r8 = r1;
 1054897: case 42:
 1054898:                     r6 = {'marginHorizontal': 6, 'borderRadius': 5, 'backgroundColor': null, 'borderColor': null, 'borderWidth': 1, 'borderStyle': null, 'padding': 3, 'flex': 1};
 1054899:                     r6[2] = r8;
 1054900:                     if(r7) { _fun18321_ip = 74; continue _fun18321 }
 1054901: case 59:
 1054902:                     r8 = _closure0_slot5;
 1054903:                     r8 = r8.default;
 1054904:                     r1 = r8.grey5;
 1054905: case 74:
 1054906:                     r6[3] = r1;
 1054907:                     r8 = 'dashed';
 1054908:                     if(!r7) { _fun18321_ip = 87; continue _fun18321 }
 1054909: case 85:
 1054910:                     r8 = null;
 1054911: case 87:
 1054912:                     r1 = {'style': null, 'children': null};
 1054913:                     r6[5] = r8;
 1054914:                     r1[0] = r6;
 1054915:                     r6 = r5.jsx;
 1054916:                     r5 = r4.Text;
 1054917:                     r4 = {'style': null, 'children': null};
 1054918:                     r8 = {'fontSize': 14, 'color': null, 'fontFamily': null, 'textAlign': 'center', 'textAlignVertical': 'center'};
 1054919:                     r9 = _closure0_slot5;
 1054920:                     r10 = r9.default;
 1054921:                     r10 = r10.white;
 1054922:                     r8[1] = r10;
 1054923:                     r9 = r9.default;
 1054924:                     r9 = r9.boldFont;
 1054925:                     r8[2] = r9;
 1054926:                     r4[0] = r8;
 1054927:                     r4[1] = r7;
 1054928:                     r0 = undefined;
 1054929:                     r4 = r6.bind(r0)(r5, r4);
 1054930:                     r1[1] = r4;
 1054931:                     r1 = r3.bind(r0)(r2, r1);
 1054932:                     return r1;
 1054933:                 }
 1054934:             };
 1054935:             var _closure0_slot17 = r4;
 1054936:             r4 = function(a0) { // Original name: DataPoints, environment: r2
 1054937:                 r1 = a0;
 1054938:                 r7 = r1.accentColor;
 1054939:                 r6 = r1.texts;
 1054940:                 r1 = _closure0_slot12;
 1054941:                 r3 = r1.jsx;
 1054942:                 r1 = _closure0_slot4;
 1054943:                 r2 = r1.View;
 1054944:                 r1 = {'style': null, 'children': null};
 1054945:                 r5 = {'marginHorizontal': 6, 'borderRadius': 5, 'backgroundColor': null, 'borderColor': null, 'borderWidth': 1, 'padding': 3, 'flex': 1, 'flexDirection': 'row', 'justifyContent': 'space-around'};
 1054946:                 r5[2] = r7;
 1054947:                 r5[3] = r7;
 1054948:                 r1[0] = r5;
 1054949:                 r5 = r6.map;
 1054950:                 r4 = function(a0, a1) { // Environment: r4
 1054951:                     r5 = _closure0_slot12;
 1054952:                     r4 = r5.jsx;
 1054953:                     r1 = _closure0_slot4;
 1054954:                     r3 = r1.View;
 1054955:                     r2 = {'children': null};
 1054956:                     r6 = r5.jsx;
 1054957:                     r5 = r1.Text;
 1054958:                     r1 = {'style': null, 'children': null};
 1054959:                     r7 = {'fontSize': 14, 'color': null, 'fontFamily': null};
 1054960:                     r8 = _closure0_slot5;
 1054961:                     r9 = r8.default;
 1054962:                     r9 = r9.white;
 1054963:                     r7[1] = r9;
 1054964:                     r8 = r8.default;
 1054965:                     r8 = r8.boldFont;
 1054966:                     r7[2] = r8;
 1054967:                     r1[0] = r7;
 1054968:                     r7 = a0;
 1054969:                     r1[1] = r7;
 1054970:                     r0 = undefined;
 1054971:                     r1 = r6.bind(r0)(r5, r1);
 1054972:                     r2[0] = r1;
 1054973:                     r1 = a1;
 1054974:                     r1 = r4.bind(r0)(r3, r2, r1);
 1054975:                     return r1;
 1054976:                 };
 1054977:                 r4 = r5.bind(r6)(r4);
 1054978:                 r1[1] = r4;
 1054979:                 r0 = undefined;
 1054980:                 r1 = r3.bind(r0)(r2, r1);
 1054981:                 return r1;
 1054982:             };
 1054983:             var _closure0_slot18 = r4;
 1054984:             r4 = function(a0) { // Original name: Heading, environment: r2
 1054985:                 r1 = a0;
 1054986:                 r7 = r1.text;
 1054987:                 r5 = _closure0_slot12;
 1054988:                 r3 = r5.jsx;
 1054989:                 r4 = _closure0_slot4;
 1054990:                 r2 = r4.View;
 1054991:                 r1 = {'style': null, 'children': null};
 1054992:                 r6 = {'marginHorizontal': 6, 'padding': 3, 'flex': 1};
 1054993:                 r1[0] = r6;
 1054994:                 r6 = r5.jsx;
 1054995:                 r5 = r4.Text;
 1054996:                 r4 = {'style': null, 'children': null};
 1054997:                 r8 = {'fontSize': 14, 'color': null, 'fontFamily': null, 'textAlign': 'center', 'textAlignVertical': 'center'};
 1054998:                 r9 = _closure0_slot5;
 1054999:                 r10 = r9.default;
 1055000:                 r10 = r10.grey5;
 1055001:                 r8[1] = r10;
 1055002:                 r9 = r9.default;
 1055003:                 r9 = r9.boldFont;
 1055004:                 r8[2] = r9;
 1055005:                 r4[0] = r8;
 1055006:                 r4[1] = r7;
 1055007:                 r0 = undefined;
 1055008:                 r4 = r6.bind(r0)(r5, r4);
 1055009:                 r1[1] = r4;
 1055010:                 r1 = r3.bind(r0)(r2, r1);
 1055011:                 return r1;
 1055012:             };
 1055013:             var _closure0_slot19 = r4;
 1055014:             r4 = function(a0) { // Original name: TimeStamp, environment: r2
 1055015:                 r1 = a0;
 1055016:                 r7 = r1.text;
 1055017:                 r5 = _closure0_slot12;
 1055018:                 r3 = r5.jsx;
 1055019:                 r4 = _closure0_slot4;
 1055020:                 r2 = r4.View;
 1055021:                 r1 = {'style': null, 'children': null};
 1055022:                 r6 = {'padding': 3, 'width': '20%'};
 1055023:                 r1[0] = r6;
 1055024:                 r6 = r5.jsx;
 1055025:                 r5 = r4.Text;
 1055026:                 r4 = {'style': null, 'children': null};
 1055027:                 r8 = {'fontSize': 14, 'color': null, 'fontFamily': null, 'textAlign': 'center', 'textAlignVertical': 'center'};
 1055028:                 r9 = _closure0_slot5;
 1055029:                 r10 = r9.default;
 1055030:                 r10 = r10.grey5;
 1055031:                 r8[1] = r10;
 1055032:                 r9 = r9.default;
 1055033:                 r9 = r9.boldFont;
 1055034:                 r8[2] = r9;
 1055035:                 r4[0] = r8;
 1055036:                 r4[1] = r7;
 1055037:                 r0 = undefined;
 1055038:                 r4 = r6.bind(r0)(r5, r4);
 1055039:                 r1[1] = r4;
 1055040:                 r1 = r3.bind(r0)(r2, r1);
 1055041:                 return r1;
 1055042:             };
 1055043:             var _closure0_slot20 = r4;
 1055044:             r4 = function(a0) { // Original name: Diagram, environment: r2
 1055045:                 r2 = a0;
 1055046:                 r20 = r2.accentColor;
 1055047:                 r30 = r2.upperLeft;
 1055048:                 r22 = r2.lowerLeft;
 1055049:                 r21 = r2.lowerBottom;
 1055050:                 r29 = r2.upperRight;
 1055051:                 r18 = r2.timeCoordinates;
 1055052:                 r17 = _closure0_slot12;
 1055053:                 r4 = r17.jsxs;
 1055054:                 r3 = r17.Fragment;
 1055055:                 r2 = {'children': null};
 1055056:                 r7 = r17.jsxs;
 1055057:                 r14 = _closure0_slot4;
 1055058:                 r6 = r14.View;
 1055059:                 r5 = {'children': null};
 1055060:                 r10 = r17.jsxs;
 1055061:                 r9 = r14.View;
 1055062:                 r8 = {'style': null, 'children': null};
 1055063:                 r13 = _closure0_slot15;
 1055064:                 r8[0] = r13;
 1055065:                 r12 = r17.jsx;
 1055066:                 r16 = _closure0_slot20;
 1055067:                 r1 = undefined;
 1055068:                 r11 = {};
 1055069:                 r12 = r12.bind(r1)(r16, r11);
 1055070:                 r11 = new Array(2);
 1055071:                 r11[0] = r12;
 1055072:                 r23 = r17.jsxs;
 1055073:                 r15 = r14.View;
 1055074:                 r12 = {'style': null, 'children': null};
 1055075:                 r24 = {'flexDirection': 'row', 'justifyContent': 'center', 'flex': 1};
 1055076:                 r12[0] = r24;
 1055077:                 r25 = r17.jsx;
 1055078:                 r27 = _closure0_slot19;
 1055079:                 r24 = {'accentColor': null, 'text': 'Sensor 1'};
 1055080:                 r24[0] = r20;
 1055081:                 r25 = r25.bind(r1)(r27, r24);
 1055082:                 r24 = new Array(3);
 1055083:                 r24[0] = r25;
 1055084:                 r26 = r17.jsx;
 1055085:                 r25 = {'accentColor': null, 'text': 'Sensor 2'};
 1055086:                 r25[0] = r20;
 1055087:                 r25 = r26.bind(r1)(r27, r25);
 1055088:                 r24[1] = r25;
 1055089:                 r26 = r17.jsx;
 1055090:                 r25 = {'accentColor': null, 'text': 'Sensor 3'};
 1055091:                 r25[0] = r20;
 1055092:                 r25 = r26.bind(r1)(r27, r25);
 1055093:                 r24[2] = r25;
 1055094:                 r12[1] = r24;
 1055095:                 r12 = r23.bind(r1)(r15, r12);
 1055096:                 r11[1] = r12;
 1055097:                 r8[1] = r11;
 1055098:                 r9 = r10.bind(r1)(r9, r8);
 1055099:                 r8 = new Array(6);
 1055100:                 r8[0] = r9;
 1055101:                 r11 = r17.jsxs;
 1055102:                 r10 = r14.View;
 1055103:                 r9 = {'style': null, 'children': null};
 1055104:                 r9[0] = r13;
 1055105:                 r15 = r17.jsx;
 1055106:                 r12 = {'text': null};
 1055107:                 r23 = r18[r0];
 1055108:                 r12[0] = r23;
 1055109:                 r15 = r15.bind(r1)(r16, r12);
 1055110:                 r12 = new Array(2);
 1055111:                 r12[0] = r15;
 1055112:                 r24 = r17.jsxs;
 1055113:                 r23 = r14.View;
 1055114:                 r15 = {'style': null, 'children': null};
 1055115:                 r25 = {'flexDirection': 'row', 'justifyContent': 'center', 'flex': 1};
 1055116:                 r15[0] = r25;
 1055117:                 r26 = r17.jsx;
 1055118:                 r31 = _closure0_slot17;
 1055119:                 r25 = {'accentColor': null, 'text': 'a'};
 1055120:                 r25[0] = r20;
 1055121:                 r26 = r26.bind(r1)(r31, r25);
 1055122:                 r25 = new Array(3);
 1055123:                 r25[0] = r26;
 1055124:                 r28 = r17.jsx;
 1055125:                 r26 = {'accentColor': null};
 1055126:                 r26[0] = r20;
 1055127:                 r26 = r28.bind(r1)(r31, r26);
 1055128:                 r25[1] = r26;
 1055129:                 r28 = r17.jsx;
 1055130:                 r26 = {'accentColor': null, 'text': 'True'};
 1055131:                 r26[0] = r20;
 1055132:                 r26 = r28.bind(r1)(r31, r26);
 1055133:                 r25[2] = r26;
 1055134:                 r15[1] = r25;
 1055135:                 r15 = r24.bind(r1)(r23, r15);
 1055136:                 r12[1] = r15;
 1055137:                 r9[1] = r12;
 1055138:                 r9 = r11.bind(r1)(r10, r9);
 1055139:                 r8[1] = r9;
 1055140:                 r11 = r17.jsxs;
 1055141:                 r10 = r14.View;
 1055142:                 r9 = {'style': null, 'children': null};
 1055143:                 r9[0] = r13;
 1055144:                 r15 = r17.jsx;
 1055145:                 r12 = {'text': null};
 1055146:                 r23 = r18[r1];
 1055147:                 r12[0] = r23;
 1055148:                 r15 = r15.bind(r1)(r16, r12);
 1055149:                 r12 = new Array(2);
 1055150:                 r12[0] = r15;
 1055151:                 r24 = r17.jsxs;
 1055152:                 r23 = r14.View;
 1055153:                 r15 = {'style': null, 'children': null};
 1055154:                 r25 = {'flexDirection': 'row', 'justifyContent': 'center', 'flex': 1};
 1055155:                 r15[0] = r25;
 1055156:                 r26 = r17.jsx;
 1055157:                 r25 = {'accentColor': null};
 1055158:                 r25[0] = r20;
 1055159:                 r26 = r26.bind(r1)(r31, r25);
 1055160:                 r25 = new Array(3);
 1055161:                 r25[0] = r26;
 1055162:                 r28 = r17.jsx;
 1055163:                 r26 = {'accentColor': null};
 1055164:                 r26[0] = r20;
 1055165:                 r26 = r28.bind(r1)(r31, r26);
 1055166:                 r25[1] = r26;
 1055167:                 r28 = r17.jsx;
 1055168:                 r26 = {'accentColor': null, 'text': 'True'};
 1055169:                 r26[0] = r20;
 1055170:                 r26 = r28.bind(r1)(r31, r26);
 1055171:                 r25[2] = r26;
 1055172:                 r15[1] = r25;
 1055173:                 r15 = r24.bind(r1)(r23, r15);
 1055174:                 r12[1] = r15;
 1055175:                 r9[1] = r12;
 1055176:                 r9 = r11.bind(r1)(r10, r9);
 1055177:                 r8[2] = r9;
 1055178:                 r11 = r17.jsxs;
 1055179:                 r10 = r14.View;
 1055180:                 r9 = {'style': null, 'children': null};
 1055181:                 r9[0] = r13;
 1055182:                 r15 = r17.jsx;
 1055183:                 r12 = {'text': null};
 1055184:                 r23 = r18[r2];
 1055185:                 r12[0] = r23;
 1055186:                 r15 = r15.bind(r1)(r16, r12);
 1055187:                 r12 = new Array(2);
 1055188:                 r12[0] = r15;
 1055189:                 r24 = r17.jsxs;
 1055190:                 r23 = r14.View;
 1055191:                 r15 = {'style': null, 'children': null};
 1055192:                 r25 = {'flexDirection': 'row', 'justifyContent': 'center', 'flex': 1};
 1055193:                 r15[0] = r25;
 1055194:                 r26 = r17.jsx;
 1055195:                 r25 = {'accentColor': null, 'text': 'b'};
 1055196:                 r25[0] = r20;
 1055197:                 r26 = r26.bind(r1)(r31, r25);
 1055198:                 r25 = new Array(3);
 1055199:                 r25[0] = r26;
 1055200:                 r28 = r17.jsx;
 1055201:                 r26 = {'accentColor': null, 'text': 'e'};
 1055202:                 r26[0] = r20;
 1055203:                 r26 = r28.bind(r1)(r31, r26);
 1055204:                 r25[1] = r26;
 1055205:                 r28 = r17.jsx;
 1055206:                 r26 = {'accentColor': null, 'text': 'False'};
 1055207:                 r26[0] = r20;
 1055208:                 r26 = r28.bind(r1)(r31, r26);
 1055209:                 r25[2] = r26;
 1055210:                 r15[1] = r25;
 1055211:                 r15 = r24.bind(r1)(r23, r15);
 1055212:                 r12[1] = r15;
 1055213:                 r9[1] = r12;
 1055214:                 r9 = r11.bind(r1)(r10, r9);
 1055215:                 r8[3] = r9;
 1055216:                 r11 = r17.jsxs;
 1055217:                 r10 = r14.View;
 1055218:                 r9 = {'style': null, 'children': null};
 1055219:                 r9[0] = r13;
 1055220:                 r15 = r17.jsx;
 1055221:                 r12 = {'text': null};
 1055222:                 r23 = r18[r3];
 1055223:                 r12[0] = r23;
 1055224:                 r15 = r15.bind(r1)(r16, r12);
 1055225:                 r12 = new Array(2);
 1055226:                 r12[0] = r15;
 1055227:                 r24 = r17.jsxs;
 1055228:                 r23 = r14.View;
 1055229:                 r15 = {'style': null, 'children': null};
 1055230:                 r25 = {'flexDirection': 'row', 'justifyContent': 'center', 'flex': 1};
 1055231:                 r15[0] = r25;
 1055232:                 r26 = r17.jsx;
 1055233:                 r25 = {'accentColor': null, 'text': 'c'};
 1055234:                 r25[0] = r20;
 1055235:                 r26 = r26.bind(r1)(r31, r25);
 1055236:                 r25 = new Array(3);
 1055237:                 r25[0] = r26;
 1055238:                 r28 = r17.jsx;
 1055239:                 r26 = {'accentColor': null};
 1055240:                 r26[0] = r20;
 1055241:                 r26 = r28.bind(r1)(r31, r26);
 1055242:                 r25[1] = r26;
 1055243:                 r28 = r17.jsx;
 1055244:                 r26 = {'accentColor': null, 'text': 'True'};
 1055245:                 r26[0] = r20;
 1055246:                 r26 = r28.bind(r1)(r31, r26);
 1055247:                 r25[2] = r26;
 1055248:                 r15[1] = r25;
 1055249:                 r15 = r24.bind(r1)(r23, r15);
 1055250:                 r12[1] = r15;
 1055251:                 r9[1] = r12;
 1055252:                 r9 = r11.bind(r1)(r10, r9);
 1055253:                 r8[4] = r9;
 1055254:                 r11 = r17.jsxs;
 1055255:                 r10 = r14.View;
 1055256:                 r9 = {'style': null, 'children': null};
 1055257:                 r9[0] = r13;
 1055258:                 r15 = r17.jsx;
 1055259:                 r12 = {'text': null};
 1055260:                 r23 = r18[r4];
 1055261:                 r12[0] = r23;
 1055262:                 r15 = r15.bind(r1)(r16, r12);
 1055263:                 r12 = new Array(2);
 1055264:                 r12[0] = r15;
 1055265:                 r24 = r17.jsxs;
 1055266:                 r23 = r14.View;
 1055267:                 r15 = {'style': null, 'children': null};
 1055268:                 r25 = {'flexDirection': 'row', 'justifyContent': 'center', 'flex': 1};
 1055269:                 r15[0] = r25;
 1055270:                 r26 = r17.jsx;
 1055271:                 r25 = {'accentColor': null, 'text': 'd'};
 1055272:                 r25[0] = r20;
 1055273:                 r26 = r26.bind(r1)(r31, r25);
 1055274:                 r25 = new Array(3);
 1055275:                 r25[0] = r26;
 1055276:                 r28 = r17.jsx;
 1055277:                 r26 = {'accentColor': null};
 1055278:                 r26[0] = r20;
 1055279:                 r26 = r28.bind(r1)(r31, r26);
 1055280:                 r25[1] = r26;
 1055281:                 r28 = r17.jsx;
 1055282:                 r26 = {'accentColor': null};
 1055283:                 r26[0] = r20;
 1055284:                 r26 = r28.bind(r1)(r31, r26);
 1055285:                 r25[2] = r26;
 1055286:                 r15[1] = r25;
 1055287:                 r15 = r24.bind(r1)(r23, r15);
 1055288:                 r12[1] = r15;
 1055289:                 r9[1] = r12;
 1055290:                 r9 = r11.bind(r1)(r10, r9);
 1055291:                 r8[5] = r9;
 1055292:                 r5[0] = r8;
 1055293:                 r6 = r7.bind(r1)(r6, r5);
 1055294:                 r5 = new Array(2);
 1055295:                 r5[0] = r6;
 1055296:                 r8 = r17.jsxs;
 1055297:                 r7 = r14.View;
 1055298:                 r6 = {'children': null};
 1055299:                 r11 = r17.jsxs;
 1055300:                 r10 = r14.View;
 1055301:                 r9 = {'style': null, 'children': null};
 1055302:                 r12 = {};
 1055303:                 r33 = r12;
 1055304:                 r32 = r13;
 1055305:                 r15 = copyDataProperties(r34, r33);
 1055306:                 r0 = 15;
 1055307:                 r12['marginTop'] = r0;
 1055308:                 r9[0] = r12;
 1055309:                 r15 = r17.jsx;
 1055310:                 r12 = {};
 1055311:                 r15 = r15.bind(r1)(r16, r12);
 1055312:                 r12 = new Array(2);
 1055313:                 r12[0] = r15;
 1055314:                 r24 = r17.jsx;
 1055315:                 r23 = r14.View;
 1055316:                 r15 = {'style': null, 'children': null};
 1055317:                 r25 = {'flexDirection': 'row', 'justifyContent': 'center', 'flex': 1};
 1055318:                 r15[0] = r25;
 1055319:                 r26 = r17.jsx;
 1055320:                 r25 = {'accentColor': null, 'text': 'Combined Output'};
 1055321:                 r25[0] = r20;
 1055322:                 r25 = r26.bind(r1)(r27, r25);
 1055323:                 r15[1] = r25;
 1055324:                 r15 = r24.bind(r1)(r23, r15);
 1055325:                 r12[1] = r15;
 1055326:                 r9[1] = r12;
 1055327:                 r10 = r11.bind(r1)(r10, r9);
 1055328:                 r9 = new Array(3);
 1055329:                 r9[0] = r10;
 1055330:                 r12 = r17.jsxs;
 1055331:                 r11 = r14.View;
 1055332:                 r10 = {'style': null, 'children': null};
 1055333:                 r10[0] = r13;
 1055334:                 r23 = r17.jsx;
 1055335:                 r15 = {'text': null};
 1055336:                 r24 = r18[r5];
 1055337:                 r15[0] = r24;
 1055338:                 r23 = r23.bind(r1)(r16, r15);
 1055339:                 r15 = new Array(2);
 1055340:                 r15[0] = r23;
 1055341:                 r25 = r17.jsx;
 1055342:                 r24 = r14.View;
 1055343:                 r23 = {'style': null, 'children': null};
 1055344:                 r26 = {'flexDirection': 'row', 'justifyContent': 'center', 'flex': 1};
 1055345:                 r23[0] = r26;
 1055346:                 r27 = r17.jsx;
 1055347:                 r19 = _closure0_slot18;
 1055348:                 r26 = {'accentColor': null, 'texts': null};
 1055349:                 r26[0] = r20;
 1055350:                 r28 = new Array(3);
 1055351:                 r28[0] = r30;
 1055352:                 r30 = 'e';
 1055353:                 r28[1] = r30;
 1055354:                 r28[2] = r29;
 1055355:                 r26[1] = r28;
 1055356:                 r26 = r27.bind(r1)(r19, r26);
 1055357:                 r23[1] = r26;
 1055358:                 r23 = r25.bind(r1)(r24, r23);
 1055359:                 r15[1] = r23;
 1055360:                 r10[1] = r15;
 1055361:                 r10 = r12.bind(r1)(r11, r10);
 1055362:                 r9[1] = r10;
 1055363:                 r12 = r17.jsxs;
 1055364:                 r11 = r14.View;
 1055365:                 r10 = {'style': null, 'children': null};
 1055366:                 r10[0] = r13;
 1055367:                 r15 = r17.jsx;
 1055368:                 r13 = {'text': null};
 1055369:                 r18 = r18[r6];
 1055370:                 r13[0] = r18;
 1055371:                 r15 = r15.bind(r1)(r16, r13);
 1055372:                 r13 = new Array(2);
 1055373:                 r13[0] = r15;
 1055374:                 r16 = r17.jsx;
 1055375:                 r15 = r14.View;
 1055376:                 r14 = {'style': null, 'children': null};
 1055377:                 r18 = {'flexDirection': 'row', 'justifyContent': 'center', 'flex': 1};
 1055378:                 r14[0] = r18;
 1055379:                 r18 = r17.jsx;
 1055380:                 r17 = {'accentColor': null, 'texts': null};
 1055381:                 r17[0] = r20;
 1055382:                 r20 = new Array(3);
 1055383:                 r20[0] = r22;
 1055384:                 r20[1] = r21;
 1055385:                 r21 = 'True';
 1055386:                 r20[2] = r21;
 1055387:                 r17[1] = r20;
 1055388:                 r17 = r18.bind(r1)(r19, r17);
 1055389:                 r14[1] = r17;
 1055390:                 r14 = r16.bind(r1)(r15, r14);
 1055391:                 r13[1] = r14;
 1055392:                 r10[1] = r13;
 1055393:                 r10 = r12.bind(r1)(r11, r10);
 1055394:                 r9[2] = r10;
 1055395:                 r6[0] = r9;
 1055396:                 r6 = r8.bind(r1)(r7, r6);
 1055397:                 r5[1] = r6;
 1055398:                 r2[0] = r5;
 1055399:                 r2 = r4.bind(r1)(r3, r2);
 1055400:                 return r2;
 1055401:             };
 1055402:             var _closure0_slot21 = r4;
 1055403:             r4 = global;
 1055404:             r9 = r4.Object;
 1055405:             r8 = r9.defineProperty;
 1055406:             r7 = '__esModule';
 1055407:             r6 = {'value': true};
 1055408:             r6 = r8.bind(r9)(r5, r7, r6);
 1055409:             r8 = r4.Object;
 1055410:             r7 = r8.defineProperty;
 1055411:             r6 = {'enumerable': true, 'get': null};
 1055412:             r4 = function() { // Original name: get, environment: r2
 1055413:                 r0 = _closure0_slot16;
 1055414:                 return r0;
 1055415:             };
 1055416:             r6[1] = r4;
 1055417:             r4 = 'default';
 1055418:             r4 = r7.bind(r8)(r5, r4, r6);
 1055419:             r4 = function(a0) { // Original name: getAggregationFromState, environment: r2
 1055420:                 r3 = a0;
 1055421:                 r1 = {};
 1055422:                 r4 = _closure0_slot11;
 1055423:                 r4 = r4.getParquetOptionsFromState;
 1055424:                 r0 = undefined;
 1055425:                 r6 = r4.bind(r0)(r3);
 1055426:                 r7 = r1;
 1055427:                 r4 = copyDataProperties(r8, r7);
 1055428:                 r2 = _closure0_slot6;
 1055429:                 r4 = r2.getResampling;
 1055430:                 r5 = r4.bind(r0)(r3);
 1055431:                 r4 = {'0.01s': 0.01, '0.1s': 0.1, '1s': 1, '10s': 10, '1min': 60, '10min': 600};
 1055432:                 r4 = r4[r5];
 1055433:                 r1['resamplingInterval'] = r4;
 1055434:                 r4 = r2.getNumericDownsampling;
 1055435:                 r4 = r4.bind(r0)(r3);
 1055436:                 r1['numericalGrouping'] = r4;
 1055437:                 r4 = r2.getNumericDownsamplingAbs;
 1055438:                 r5 = r4.bind(r0)(r3);
 1055439:                 r4 = {'yes': true, 'no': false};
 1055440:                 r4 = r4[r5];
 1055441:                 r1['groupingAbsolute'] = r4;
 1055442:                 r4 = r2.getCategoricalDownsampling;
 1055443:                 r4 = r4.bind(r0)(r3);
 1055444:                 r1['categoricalGrouping'] = r4;
 1055445:                 r2 = r2.getUpsampling;
 1055446:                 r3 = r2.bind(r0)(r3);
 1055447:                 r2 = {'forward fill': 'forwardFill', 'null': 'null'};
 1055448:                 r2 = r2[r3];
 1055449:                 r1['upsampling'] = r2;
 1055450:                 return r1;
 1055451:             };
 1055452:             r5['getAggregationFromState'] = r4;
 1055453:             r4 = r1[r0];
 1055454:             r0 = undefined;
 1055455:             r6 = r3.bind(r0)(r4);
 1055456:             if(!r6) { _fun2449_ip = 178; continue _fun2449 }
 1055457: case 167:
 1055458:             r5 = r6.__esModule;
 1055459:             r4 = r6;
 1055460:             if(r5) { _fun2449_ip = 191; continue _fun2449 }
 1055461: case 178:
 1055462:             r5 = {'default': null};
 1055463:             r5[0] = r6;
 1055464:             r4 = r5;
 1055465: case 191:
 1055466:             var _closure0_slot0 = r4;
 1055467:             r4 = r1[r1];
 1055468:             r6 = r3.bind(r0)(r4);
 1055469:             if(!r6) { _fun2449_ip = 218; continue _fun2449 }
 1055470: case 207:
 1055471:             r5 = r6.__esModule;
 1055472:             r4 = r6;
 1055473:             if(r5) { _fun2449_ip = 231; continue _fun2449 }
 1055474: case 218:
 1055475:             r5 = {'default': null};
 1055476:             r5[0] = r6;
 1055477:             r4 = r5;
 1055478: case 231:
 1055479:             var _closure0_slot1 = r4;
 1055480:             r4 = r1[r2];
 1055481:             r4 = r3.bind(r0)(r4);
 1055482:             var _closure0_slot2 = r4;
 1055483:             r4 = r1[r3];
 1055484:             r6 = r3.bind(r0)(r4);
 1055485:             if(!r6) { _fun2449_ip = 271; continue _fun2449 }
 1055486: case 260:
 1055487:             r5 = r6.__esModule;
 1055488:             r4 = r6;
 1055489:             if(r5) { _fun2449_ip = 284; continue _fun2449 }
 1055490: case 271:
 1055491:             r5 = {'default': null};
 1055492:             r5[0] = r6;
 1055493:             r4 = r5;
 1055494: case 284:
 1055495:             var _closure0_slot3 = r4;
 1055496:             r4 = r1[r4];
 1055497:             r4 = r3.bind(r0)(r4);
 1055498:             var _closure0_slot4 = r4;
 1055499:             r4 = r1[r5];
 1055500:             r6 = r3.bind(r0)(r4);
 1055501:             if(!r6) { _fun2449_ip = 324; continue _fun2449 }
 1055502: case 313:
 1055503:             r5 = r6.__esModule;
 1055504:             r4 = r6;
 1055505:             if(r5) { _fun2449_ip = 337; continue _fun2449 }
 1055506: case 324:
 1055507:             r5 = {'default': null};
 1055508:             r5[0] = r6;
 1055509:             r4 = r5;
 1055510: case 337:
 1055511:             var _closure0_slot5 = r4;
 1055512:             r4 = r1[r6];
 1055513:             r4 = r3.bind(r0)(r4);
 1055514:             var _closure0_slot6 = r4;
 1055515:             r4 = r1[r7];
 1055516:             r4 = r3.bind(r0)(r4);
 1055517:             var _closure0_slot7 = r4;
 1055518:             r4 = r1[r8];
 1055519:             r4 = r3.bind(r0)(r4);
 1055520:             var _closure0_slot8 = r4;
 1055521:             r4 = r1[r9];
 1055522:             r4 = r3.bind(r0)(r4);
 1055523:             var _closure0_slot9 = r4;
 1055524:             r4 = r1[r10];
 1055525:             r4 = r3.bind(r0)(r4);
 1055526:             var _closure0_slot10 = r4;
 1055527:             r4 = r1[r11];
 1055528:             r4 = r3.bind(r0)(r4);
 1055529:             var _closure0_slot11 = r4;
 1055530:             r1 = r1[r12];
 1055531:             r1 = r3.bind(r0)(r1);
 1055532:             var _closure0_slot12 = r1;
 1055533:             r1 = {'resampling': null, 'numericDownsampling': null, 'categoricalDownsampling': null, 'upsampling': null, 'numericDownsamplingAbs': null};
 1055534:             r3 = {'options': null, 'description': 'How frequently should data be grouped together?', 'title': 'Resampling', 'help': 'Resampling is the process of grouping data together. Grouping is needed because different sensors may have different sampling rates. For example, if one sensor samples at 1Hz and another samples at 10Hz, you can resample to every 1 second, in which case the latter sensor needs to be upsampled; or you can resample to every 10 seconds, in which case the former sensor needs to be downsampled. The resampled range is closed and labelled on the left: E.g. at a 1 second resampling, the label 2 seconds implies a time range of 2 to 3, inclusive of 2 but exclusive of 3.'};
 1055535:             r4 = ['0.01s', '0.1s', '1s', '10s', '1min', '10min'];
 1055536:             r3[0] = r4;
 1055537:             r1[0] = r3;
 1055538:             r3 = {'options': null, 'description': 'For each group, if there are multiple numeric values, how should they be aggregated?', 'title': 'Numeric Downsampling', 'help': 'Numeric downsampling is the process of combining multiple numeric values into a single value. Maximum and Minimum are useful if you are interested in extrema. Average is useful if you want to capture the general trend, but it can be skewed by outliers, which median is more robust against.'};
 1055539:             r4 = ['avg', 'median', 'min', 'max'];
 1055540:             r3[0] = r4;
 1055541:             r1[1] = r3;
 1055542:             r3 = {'options': null, 'description': 'For each group, if there are multiple non-numeric values, how should they be combined?', 'title': 'Non-Numeric Downsampling', 'help': 'Non-Numeric downsampling is the process of combining multiple non-numeric values into a single value, such as booleans and texts. Mode is useful if you are interested in the most common value. First and Last are useful if you are interested in the first or last value in the group, even if they are nulls.'};
 1055543:             r4 = ['mode', 'first', 'last'];
 1055544:             r3[0] = r4;
 1055545:             r1[2] = r3;
 1055546:             r3 = {'options': null, 'description': 'For each group, if there are no values, how should they be filled in? Applies to both numeric and categorical fields.', 'title': 'Upsampling', 'help': 'Upsampling is the process of filling in missing values. Null is useful if you want to be explicit about missing values. Forward fill is useful if you want to fill in missing values with the last known value.'};
 1055547:             r4 = ['null', 'forward fill'];
 1055548:             r3[0] = r4;
 1055549:             r1[3] = r3;
 1055550:             r3 = {'options': null, 'description': 'Do you want to take the absolute value for numeric fields before applying the Numeric Downsampling Aggregator?', 'title': 'Absolute Before Downsampling', 'help': 'Take the absolute value before applying the Numeric Downsampling Aggregator. This is useful if you are interested in the magnitude of the values, but not the direction. Use this if you intend to take the norm in your data post-processing.'};
 1055551:             r4 = ['yes', 'no'];
 1055552:             r3[0] = r4;
 1055553:             r1[4] = r3;
 1055554:             var _closure0_slot13 = r1;
 1055555:             r1 = {'flexDirection': 'row', 'justifyContent': 'center', 'marginVertical': 3};
~~~

### Parquet settings screen

Pseudo-source range: 1,056,940–1,057,385

Why this window matters: Draft state, precision/compression options, beforeRemove persistence branch and worker option mapping.

Function markers near range start: onPress (line 1056695); onPress (line 1056726); Option (line 1056816); onPress (line 1056858); onChange (line 1056916); ParquetSettingsScreen (line 1056940)

~~~text
 1056940:             r4 = function(a0) { // Original name: ParquetSettingsScreen, environment: r2
 1056941:                 _fun18332: for(var _fun18332_ip = 0; ; ) switch(_fun18332_ip) {
 1056942: case 0:
 1056943:                     r3 = a0;
 1056944:                     r11 = r3.navigation;
 1056945:                     var _closure1_slot0 = r11;
 1056946:                     r1 = undefined;
 1056947:                     var _closure1_slot1 = r1;
 1056948:                     var _closure1_slot2 = r1;
 1056949:                     var _closure1_slot3 = r1;
 1056950:                     var _closure1_slot4 = r1;
 1056951:                     var _closure1_slot5 = r1;
 1056952:                     r13 = _closure0_slot6;
 1056953:                     r3 = r13.useStore;
 1056954:                     r3 = r3.bind(r1)();
 1056955:                     r5 = r3;
 1056956:                     r4 = r5[Symbol.iterator];
 1056957:                     r5 = r4().next;
 1056958:                     r3 = r5;
 1056959:                     r3 = r3().value;
 1056960:                     r6 = r4;
 1056961:                     r0 = r6 === r1;
 1056962:                     r9 = undefined;
 1056963:                     if(r0) { _fun18332_ip = 82; continue _fun18332 }
 1056964: case 79:
 1056965:                     r9 = r3;
 1056966: case 82:
 1056967:                     _closure1_slot1 = r9;
 1056968:                     r3 = undefined;
 1056969:                     if(r0) { _fun18332_ip = 116; continue _fun18332 }
 1056970: case 91:
 1056971:                     r5 = r5().value;
 1056972:                     r6 = r4;
 1056973:                     r2 = r6 === r1;
 1056974:                     r3 = undefined;
 1056975:                     r0 = r2;
 1056976:                     if(r2) { _fun18332_ip = 116; continue _fun18332 }
 1056977: case 110:
 1056978:                     r3 = r5;
 1056979:                     r0 = r2;
 1056980: case 116:
 1056981:                     _closure1_slot2 = r3;
 1056982:                     if(r0) { _fun18332_ip = 126; continue _fun18332 }
 1056983: case 123:
 1056984:                     r4.return();
 1056985: case 126:
 1056986:                     r4 = r13.getAccentColor;
 1056987:                     r5 = r4.bind(r1)(r9);
 1056988:                     _closure1_slot3 = r5;
 1056989:                     r4 = _closure0_slot9;
 1056990:                     r4 = r4.useHorizontalSafePadding;
 1056991:                     r7 = r4.bind(r1)();
 1056992:                     r4 = _closure0_slot3;
 1056993:                     r12 = r4.default;
 1056994:                     r8 = r12.useState;
 1056995:                     r6 = {'parquetPrecision': null, 'parquetCompression': null};
 1056996:                     r15 = r13.getParquetPrecision;
 1056997:                     r15 = r15.bind(r1)(r9);
 1056998:                     r6[0] = r15;
 1056999:                     r13 = r13.getParquetCompression;
 1057000:                     r13 = r13.bind(r1)(r9);
 1057001:                     r6[1] = r13;
 1057002:                     r8 = r8.bind(r12)(r6);
 1057003:                     r13 = r8;
 1057004:                     r6 = r13[Symbol.iterator];
 1057005:                     r13 = r6().next;
 1057006:                     r8 = r13;
 1057007:                     r12 = r8().value;
 1057008:                     r8 = r6;
 1057009:                     r0 = r8 === r1;
 1057010:                     r8 = undefined;
 1057011:                     if(r0) { _fun18332_ip = 238; continue _fun18332 }
 1057012: case 235:
 1057013:                     r8 = r12;
 1057014: case 238:
 1057015:                     _closure1_slot4 = r8;
 1057016:                     r12 = undefined;
 1057017:                     if(r0) { _fun18332_ip = 272; continue _fun18332 }
 1057018: case 247:
 1057019:                     r13 = r13().value;
 1057020:                     r15 = r6;
 1057021:                     r2 = r15 === r1;
 1057022:                     r12 = undefined;
 1057023:                     r0 = r2;
 1057024:                     if(r2) { _fun18332_ip = 272; continue _fun18332 }
 1057025: case 266:
 1057026:                     r12 = r13;
 1057027:                     r0 = r2;
 1057028: case 272:
 1057029:                     _closure1_slot5 = r12;
 1057030:                     if(r0) { _fun18332_ip = 282; continue _fun18332 }
 1057031: case 279:
 1057032:                     r6.return();
 1057033: case 282:
 1057034:                     r15 = r4.default;
 1057035:                     r13 = r15.useLayoutEffect;
 1057036:                     r12 = new Array(2);
 1057037:                     r12[0] = r5;
 1057038:                     r12[1] = r11;
 1057039:                     r6 = function() { // Environment: r14
 1057040:                         r3 = _closure1_slot0;
 1057041:                         r1 = _closure1_slot3;
 1057042:                         var _closure1_slot0 = r1;
 1057043:                         r2 = r3.setOptions;
 1057044:                         r1 = {'headerRight': null};
 1057045:                         r4 = function() { // Original name: headerRight, environment: r4
 1057046:                             r5 = _closure0_slot10;
 1057047:                             r3 = r5.jsx;
 1057048:                             r1 = _closure0_slot4;
 1057049:                             r2 = r1.TouchableOpacity;
 1057050:                             r1 = {'style': null, 'onPress': null, 'children': null};
 1057051:                             r6 = {'width': 32, 'height': 32, 'alignItems': 'center', 'justifyContent': 'center'};
 1057052:                             r1[0] = r6;
 1057053:                             r6 = function() { // Original name: onPress, environment: r4
 1057054:                                 r1 = _closure0_slot4;
 1057055:                                 r4 = r1.Alert;
 1057056:                                 r3 = r4.alert;
 1057057:                                 r2 = "Parquet stores sensor data in compressed, typed tables that pandas, Polars and DuckDB can read. Convertible CSV files are saved as .parquet; empty CSVs and files whose rows don't match their header stay as CSV. Audio, images and other files are included unchanged. Everything is packaged in a ZIP file.";
 1057058:                                 r1 = 'Parquet Settings';
 1057059:                                 r1 = r3.bind(r4)(r1, r2);
 1057060:                                 r0 = undefined;
 1057061:                                 return r0;
 1057062:                             };
 1057063:                             r1[1] = r6;
 1057064:                             r6 = r5.jsx;
 1057065:                             r4 = _closure0_slot0;
 1057066:                             r5 = r4.default;
 1057067:                             r4 = {'name': 'question-circle', 'size': 22, 'color': null};
 1057068:                             r7 = _closure1_slot0;
 1057069:                             r4[2] = r7;
 1057070:                             r0 = undefined;
 1057071:                             r4 = r6.bind(r0)(r5, r4);
 1057072:                             r1[2] = r4;
 1057073:                             r1 = r3.bind(r0)(r2, r1);
 1057074:                             return r1;
 1057075:                         };
 1057076:                         r1[0] = r4;
 1057077:                         r1 = r2.bind(r3)(r1);
 1057078:                         r0 = undefined;
 1057079:                         return r0;
 1057080:                     };
 1057081:                     r6 = r13.bind(r15)(r6, r12);
 1057082:                     r6 = _closure0_slot2;
 1057083:                     r6 = r6.useFocusEffect;
 1057084:                     r15 = r4.default;
 1057085:                     r13 = r15.useCallback;
 1057086:                     r12 = new Array(2);
 1057087:                     r12[0] = r5;
 1057088:                     r12[1] = r11;
 1057089:                     r5 = function() { // Environment: r14
 1057090:                         r3 = _closure1_slot0;
 1057091:                         r1 = _closure1_slot3;
 1057092:                         var _closure1_slot0 = r1;
 1057093:                         r2 = r3.setOptions;
 1057094:                         r1 = {'headerRight': null};
 1057095:                         r4 = /* fn#28233 already emitted */;
 1057096:                         r1[0] = r4;
 1057097:                         r1 = r2.bind(r3)(r1);
 1057098:                         r0 = undefined;
 1057099:                         return r0;
 1057100:                     };
 1057101:                     r5 = r13.bind(r15)(r5, r12);
 1057102:                     r5 = r6.bind(r1)(r5);
 1057103:                     r6 = r4.default;
 1057104:                     r5 = r6.useEffect;
 1057105:                     r4 = new Array(4);
 1057106:                     r4[0] = r11;
 1057107:                     r4[1] = r9;
 1057108:                     r4[2] = r8;
 1057109:                     r4[3] = r3;
 1057110:                     r3 = function() { // Environment: r14
 1057111:                         r3 = _closure1_slot0;
 1057112:                         r2 = r3.addListener;
 1057113:                         r1 = 'beforeRemove';
 1057114:                         r0 = function(a0) { // Environment: r0
 1057115:                             _fun34895: for(var _fun34895_ip = 0; ; ) switch(_fun34895_ip) {
 1057116: case 0:
 1057117:                                 r2 = a0;
 1057118:                                 r2 = r2.data;
 1057119:                                 r2 = r2.action;
 1057120:                                 r3 = r2.type;
 1057121:                                 r2 = 'RESET';
 1057122:                                 if(!(r3 !== r2)) { _fun34895_ip = 56; continue _fun34895 }
 1057123: case 27:
 1057124:                                 r3 = global;
 1057125:                                 r3 = r3.setTimeout;
 1057126:                                 r0 = 1;
 1057127:                                 r1 = undefined;
 1057128:                                 r2 = function() { // Environment: r2
 1057129:                                     r2 = _closure1_slot2;
 1057130:                                     r1 = {};
 1057131:                                     r5 = _closure1_slot1;
 1057132:                                     r6 = r1;
 1057133:                                     r4 = copyDataProperties(r7, r6);
 1057134:                                     r3 = _closure1_slot4;
 1057135:                                     r4 = r3.parquetPrecision;
 1057136:                                     r1['parquetPrecision'] = r4;
 1057137:                                     r3 = r3.parquetCompression;
 1057138:                                     r1['parquetCompression'] = r3;
 1057139:                                     r0 = undefined;
 1057140:                                     r1 = r2.bind(r0)(r1);
 1057141:                                     return r0;
 1057142:                                 };
 1057143:                                 r2 = r3.bind(r1)(r2, r0);
 1057144:                                 return r1;
 1057145: case 56:
 1057146:                                 r1 = undefined;
 1057147:                                 return r1;
 1057148:                             }
 1057149:                         };
 1057150:                         r0 = r2.bind(r3)(r1, r0);
 1057151:                         return r0;
 1057152:                     };
 1057153:                     r3 = r5.bind(r6)(r3, r4);
 1057154:                     r11 = _closure0_slot10;
 1057155:                     r5 = r11.jsx;
 1057156:                     r9 = _closure0_slot4;
 1057157:                     r4 = r9.View;
 1057158:                     r3 = {'style': null, 'children': null};
 1057159:                     r6 = {'backgroundColor': null, 'flex': 1};
 1057160:                     r13 = _closure0_slot5;
 1057161:                     r8 = r13.default;
 1057162:                     r8 = r8.white;
 1057163:                     r6[0] = r8;
 1057164:                     r19 = r6;
 1057165:                     r18 = r7;
 1057166:                     r7 = copyDataProperties(r20, r19);
 1057167:                     r3[0] = r6;
 1057168:                     r8 = r11.jsxs;
 1057169:                     r7 = r9.ScrollView;
 1057170:                     r6 = {'style': null, 'children': null};
 1057171:                     r12 = {'backgroundColor': null};
 1057172:                     r13 = r13.default;
 1057173:                     r13 = r13.white;
 1057174:                     r12[0] = r13;
 1057175:                     r6[0] = r12;
 1057176:                     r13 = r11.jsx;
 1057177:                     r12 = r9.View;
 1057178:                     r9 = {'style': null, 'children': null};
 1057179:                     r15 = {'marginHorizontal': 10};
 1057180:                     r9[0] = r15;
 1057181:                     r15 = global;
 1057182:                     r17 = r15.Object;
 1057183:                     r16 = r17.keys;
 1057184:                     r15 = _closure0_slot11;
 1057185:                     r16 = r16.bind(r17)(r15);
 1057186:                     r15 = r16.map;
 1057187:                     r14 = function(a0, a1) { // Environment: r14
 1057188:                         r3 = _closure0_slot10;
 1057189:                         r4 = r3.jsx;
 1057190:                         r3 = _closure0_slot12;
 1057191:                         r2 = {'optionKey': null, 'accentColor': null, 'internalState': null, 'setInternalState': null};
 1057192:                         r5 = a0;
 1057193:                         r2[0] = r5;
 1057194:                         r5 = _closure1_slot3;
 1057195:                         r2[1] = r5;
 1057196:                         r5 = _closure1_slot4;
 1057197:                         r2[2] = r5;
 1057198:                         r1 = _closure1_slot5;
 1057199:                         r2[3] = r1;
 1057200:                         r0 = undefined;
 1057201:                         r1 = a1;
 1057202:                         r1 = r4.bind(r0)(r3, r2, r1);
 1057203:                         return r1;
 1057204:                     };
 1057205:                     r14 = r15.bind(r16)(r14);
 1057206:                     r9[1] = r14;
 1057207:                     r12 = r13.bind(r1)(r12, r9);
 1057208:                     r9 = new Array(2);
 1057209:                     r9[0] = r12;
 1057210:                     r12 = r11.jsx;
 1057211:                     r10 = _closure0_slot7;
 1057212:                     r11 = r10.TipFootnote;
 1057213:                     r10 = {'text': 'Parquet export creates temporary files on your device. Ensure there is enough free disk space.'};
 1057214:                     r10 = r12.bind(r1)(r11, r10);
 1057215:                     r9[1] = r10;
 1057216:                     r6[1] = r9;
 1057217:                     r6 = r8.bind(r1)(r7, r6);
 1057218:                     r3[1] = r6;
 1057219:                     r3 = r5.bind(r1)(r4, r3);
 1057220:                     return r3;
 1057221:                 }
 1057222:             };
 1057223:             var _closure0_slot13 = r4;
 1057224:             r4 = global;
 1057225:             r9 = r4.Object;
 1057226:             r8 = r9.defineProperty;
 1057227:             r7 = '__esModule';
 1057228:             r6 = {'value': true};
 1057229:             r6 = r8.bind(r9)(r5, r7, r6);
 1057230:             r8 = r4.Object;
 1057231:             r7 = r8.defineProperty;
 1057232:             r6 = {'enumerable': true, 'get': null};
 1057233:             r4 = function() { // Original name: get, environment: r2
 1057234:                 r0 = _closure0_slot13;
 1057235:                 return r0;
 1057236:             };
 1057237:             r6[1] = r4;
 1057238:             r4 = 'default';
 1057239:             r4 = r7.bind(r8)(r5, r4, r6);
 1057240:             r4 = function(a0) { // Original name: getParquetOptionsFromState, environment: r2
 1057241:                 r3 = a0;
 1057242:                 r1 = {'parquetCompressionLevel': null, 'parquetCompact': null};
 1057243:                 r2 = _closure0_slot6;
 1057244:                 r4 = r2.getParquetCompression;
 1057245:                 r0 = undefined;
 1057246:                 r5 = r4.bind(r0)(r3);
 1057247:                 r4 = {'Balanced': 3, 'Smallest': 9};
 1057248:                 r4 = r4[r5];
 1057249:                 r1[0] = r4;
 1057250:                 r2 = r2.getParquetPrecision;
 1057251:                 r3 = r2.bind(r0)(r3);
 1057252:                 r2 = {'Full': false, 'Compact': true};
 1057253:                 r2 = r2[r3];
 1057254:                 r1[1] = r2;
 1057255:                 return r1;
 1057256:             };
 1057257:             r5['getParquetOptionsFromState'] = r4;
 1057258:             r4 = r1[r0];
 1057259:             r0 = undefined;
 1057260:             r6 = r3.bind(r0)(r4);
 1057261:             if(!r6) { _fun2451_ip = 133; continue _fun2451 }
 1057262: case 122:
 1057263:             r5 = r6.__esModule;
 1057264:             r4 = r6;
 1057265:             if(r5) { _fun2451_ip = 146; continue _fun2451 }
 1057266: case 133:
 1057267:             r5 = {'default': null};
 1057268:             r5[0] = r6;
 1057269:             r4 = r5;
 1057270: case 146:
 1057271:             var _closure0_slot0 = r4;
 1057272:             r4 = r1[r1];
 1057273:             r6 = r3.bind(r0)(r4);
 1057274:             if(!r6) { _fun2451_ip = 173; continue _fun2451 }
 1057275: case 162:
 1057276:             r5 = r6.__esModule;
 1057277:             r4 = r6;
 1057278:             if(r5) { _fun2451_ip = 186; continue _fun2451 }
 1057279: case 173:
 1057280:             r5 = {'default': null};
 1057281:             r5[0] = r6;
 1057282:             r4 = r5;
 1057283: case 186:
 1057284:             var _closure0_slot1 = r4;
 1057285:             r4 = r1[r2];
 1057286:             r4 = r3.bind(r0)(r4);
 1057287:             var _closure0_slot2 = r4;
 1057288:             r4 = r1[r3];
 1057289:             r6 = r3.bind(r0)(r4);
 1057290:             if(!r6) { _fun2451_ip = 226; continue _fun2451 }
 1057291: case 215:
 1057292:             r5 = r6.__esModule;
 1057293:             r4 = r6;
 1057294:             if(r5) { _fun2451_ip = 239; continue _fun2451 }
 1057295: case 226:
 1057296:             r5 = {'default': null};
 1057297:             r5[0] = r6;
 1057298:             r4 = r5;
 1057299: case 239:
 1057300:             var _closure0_slot3 = r4;
 1057301:             r4 = r1[r4];
 1057302:             r4 = r3.bind(r0)(r4);
 1057303:             var _closure0_slot4 = r4;
 1057304:             r4 = r1[r5];
 1057305:             r6 = r3.bind(r0)(r4);
 1057306:             if(!r6) { _fun2451_ip = 279; continue _fun2451 }
 1057307: case 268:
 1057308:             r5 = r6.__esModule;
 1057309:             r4 = r6;
 1057310:             if(r5) { _fun2451_ip = 292; continue _fun2451 }
 1057311: case 279:
 1057312:             r5 = {'default': null};
 1057313:             r5[0] = r6;
 1057314:             r4 = r5;
 1057315: case 292:
 1057316:             var _closure0_slot5 = r4;
 1057317:             r4 = r1[r6];
 1057318:             r4 = r3.bind(r0)(r4);
 1057319:             var _closure0_slot6 = r4;
 1057320:             r4 = r1[r7];
 1057321:             r4 = r3.bind(r0)(r4);
 1057322:             var _closure0_slot7 = r4;
 1057323:             r4 = r1[r8];
 1057324:             r4 = r3.bind(r0)(r4);
 1057325:             var _closure0_slot8 = r4;
 1057326:             r4 = r1[r9];
 1057327:             r4 = r3.bind(r0)(r4);
 1057328:             var _closure0_slot9 = r4;
 1057329:             r1 = r1[r10];
 1057330:             r1 = r3.bind(r0)(r1);
 1057331:             var _closure0_slot10 = r1;
 1057332:             r1 = {'parquetPrecision': null, 'parquetCompression': null};
 1057333:             r3 = {'options': null, 'description': 'How precisely should decimal numbers be stored?', 'title': 'Precision', 'help': 'Full keeps every number exactly as recorded. Compact stores numbers as 32-bit floats, about seven significant digits, which is well beyond what phone sensors can measure. On iPhone this makes exports about a third smaller. Android sensors already report 32-bit values, so Android exports barely change. Time, seconds_elapsed, timestamp, latitude and longitude always keep full precision.'};
 1057334:             r4 = ['Full', 'Compact'];
 1057335:             r3[0] = r4;
 1057336:             r1[0] = r3;
 1057337:             r3 = {'options': null, 'description': 'Should exports be quicker to prepare, or a little smaller?', 'title': 'Compression', 'help': 'Both use zstd compression. Smallest makes files a few percent smaller but takes a little longer to prepare. Balanced suits most recordings.'};
 1057338:             r4 = ['Balanced', 'Smallest'];
 1057339:             r3[0] = r4;
 1057340:             r1[1] = r3;
 1057341:             var _closure0_slot11 = r1;
 1057342:             return r0;
 1057343:         }
 1057344:     };
 1057345:     r3 = r8.bind(r2)(r3, r7, r6);
 1057346:     r8 = r0.__d;
 1057347:     r7 = 2445;
 1057348:     r6 = [2446, 1572, 53, 295, 615, 1319, 1563, 1853, 2403, 2448, 1814, 230, 2449, 2450, 2451, 2452, 2453, 2454, 2455, 2456];
 1057349:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
 1057350:         _fun2452: for(var _fun2452_ip = 0; ; ) switch(_fun2452_ip) {
 1057351: case 0:
 1057352:             r5 = a1;
 1057353:             r9 = a5;
 1057354:             r4 = a6;
 1057355:             r1 = function(a0) { // Original name: AppIconScreen, environment: r2
 1057356:                 _fun18334: for(var _fun18334_ip = 0; ; ) switch(_fun18334_ip) {
 1057357: case 0:
 1057358:                     r2 = a0;
 1057359:                     r3 = r2.navigation;
 1057360:                     var _closure1_slot0 = r3;
 1057361:                     r2 = r2.route;
 1057362:                     r0 = undefined;
 1057363:                     var _closure1_slot1 = r0;
 1057364:                     var _closure1_slot2 = r0;
 1057365:                     r2 = _closure0_slot5;
 1057366:                     r3 = r2.useStore;
 1057367:                     r5 = r3.bind(r0)();
 1057368:                     r3 = r5;
 1057369:                     r4 = r3[Symbol.iterator];
 1057370:                     r3 = r4().next;
 1057371:                     r5 = r3().value;
 1057372:                     r3 = r4;
 1057373:                     r1 = r3 === r0;
 1057374:                     r3 = undefined;
 1057375:                     if(r1) { _fun18334_ip = 73; continue _fun18334 }
 1057376: case 70:
 1057377:                     r3 = r5;
 1057378: case 73:
 1057379:                     _closure1_slot1 = r3;
 1057380:                     if(r1) { _fun18334_ip = 83; continue _fun18334 }
 1057381: case 80:
 1057382:                     r4.return();
 1057383: case 83:
 1057384:                     r2 = r2.getAccentColor;
 1057385:                     r2 = r2.bind(r0)(r3);
~~~

### Export format option producer

Pseudo-source range: 1,067,481–1,067,585

Why this window matters: Format IDs and option metadata. Product access flags are evidence only and must not be copied.

Function markers near range start: get (line 1067264); getFormatOptions (line 1067481)

~~~text
 1067481:             r3 = function() { // Original name: getFormatOptions, environment: r2
 1067482:                 r1 = {'title': 'CSV in Zip File', 'description': null, 'proOnly': false, 'id': '.zip'};
 1067483:                 r2 = _closure0_slot28;
 1067484:                 r5 = r2.i18n;
 1067485:                 r4 = r5.t;
 1067486:                 r0 = 'exportFormats.csvZip.description';
 1067487:                 r0 = r4.bind(r5)(r0);
 1067488:                 r1[1] = r0;
 1067489:                 r0 = new Array(7);
 1067490:                 r0[0] = r1;
 1067491:                 r1 = {'title': 'JSON', 'description': null, 'proOnly': false, 'id': '.json'};
 1067492:                 r6 = r2.i18n;
 1067493:                 r5 = r6.t;
 1067494:                 r4 = 'exportFormats.json.description';
 1067495:                 r4 = r5.bind(r6)(r4);
 1067496:                 r1[1] = r4;
 1067497:                 r0[1] = r1;
 1067498:                 r1 = {'title': 'Combined CSV', 'description': null, 'proOnly': true, 'id': '.csv'};
 1067499:                 r6 = r2.i18n;
 1067500:                 r5 = r6.t;
 1067501:                 r4 = 'exportFormats.combinedCsv.description';
 1067502:                 r4 = r5.bind(r6)(r4);
 1067503:                 r1[1] = r4;
 1067504:                 r0[2] = r1;
 1067505:                 r1 = {'title': 'Parquet in Zip File', 'description': null, 'proOnly': true, 'id': null};
 1067506:                 r6 = r2.i18n;
 1067507:                 r5 = r6.t;
 1067508:                 r4 = 'exportFormats.parquet.description';
 1067509:                 r4 = r5.bind(r6)(r4);
 1067510:                 r1[1] = r4;
 1067511:                 r3 = _closure0_slot18;
 1067512:                 r3 = r3.PARQUET_FORMAT;
 1067513:                 r1[3] = r3;
 1067514:                 r0[3] = r1;
 1067515:                 r1 = {'title': 'Excel Sheets', 'description': null, 'proOnly': true, 'id': '.xlsx'};
 1067516:                 r5 = r2.i18n;
 1067517:                 r4 = r5.t;
 1067518:                 r3 = 'exportFormats.excelSheets.description';
 1067519:                 r3 = r4.bind(r5)(r3);
 1067520:                 r1[1] = r3;
 1067521:                 r0[4] = r1;
 1067522:                 r1 = {'title': 'KML', 'description': null, 'proOnly': true, 'id': '.kml'};
 1067523:                 r5 = r2.i18n;
 1067524:                 r4 = r5.t;
 1067525:                 r3 = 'exportFormats.kml.description';
 1067526:                 r3 = r4.bind(r5)(r3);
 1067527:                 r1[1] = r3;
 1067528:                 r0[5] = r1;
 1067529:                 r1 = {'title': 'SQLite', 'description': null, 'proOnly': true, 'id': '.sqlite'};
 1067530:                 r4 = r2.i18n;
 1067531:                 r3 = r4.t;
 1067532:                 r2 = 'exportFormats.sqlite.description';
 1067533:                 r2 = r3.bind(r4)(r2);
 1067534:                 r1[1] = r2;
 1067535:                 r0[6] = r1;
 1067536:                 return r0;
 1067537:             };
 1067538:             var _closure0_slot31 = r3;
 1067539:             r4 = {'sequence': null, 'id': 'RECORDING_NAME-DATETIME_LOCAL_FORMATTED'};
 1067540:             r3 = ['RECORDING_NAME', 'DATETIME_LOCAL_FORMATTED'];
 1067541:             r4[0] = r3;
 1067542:             r3 = new Array(18);
 1067543:             r3[0] = r4;
 1067544:             r4 = {'sequence': null, 'id': 'RECORDING_NAME-DATETIME_UTC_FORMATTED'};
 1067545:             r5 = ['RECORDING_NAME', 'DATETIME_UTC_FORMATTED'];
 1067546:             r4[0] = r5;
 1067547:             r3[1] = r4;
 1067548:             r4 = {'sequence': null, 'id': 'RECORDING_NAME-DATETIME_UTC_FORMATTED-DEVICE_ID-PLATFORM'};
 1067549:             r5 = ['RECORDING_NAME', 'DATETIME_UTC_FORMATTED', 'DEVICE_ID'];
 1067550:             r4[0] = r5;
 1067551:             r3[2] = r4;
 1067552:             r4 = {'sequence': null, 'id': 'RECORDING_NAME-DATETIME_UTC_FORMATTED-PLATFORM'};
 1067553:             r5 = ['RECORDING_NAME', 'DATETIME_UTC_FORMATTED', 'PLATFORM'];
 1067554:             r4[0] = r5;
 1067555:             r3[3] = r4;
 1067556:             r4 = {'sequence': null, 'id': 'RECORDING_NAME-DATETIME_UTC_EPOCH'};
 1067557:             r5 = ['RECORDING_NAME', 'DATETIME_UTC_EPOCH'];
 1067558:             r4[0] = r5;
 1067559:             r3[4] = r4;
 1067560:             r4 = {'sequence': null, 'id': 'DATETIME_LOCAL_FORMATTED-RECORDING_NAME'};
 1067561:             r5 = ['DATETIME_LOCAL_FORMATTED', 'RECORDING_NAME'];
 1067562:             r4[0] = r5;
 1067563:             r3[5] = r4;
 1067564:             r4 = {'sequence': null, 'id': 'DATETIME_UTC_FORMATTED-RECORDING_NAME'};
 1067565:             r5 = ['DATETIME_UTC_FORMATTED', 'RECORDING_NAME'];
 1067566:             r4[0] = r5;
 1067567:             r3[6] = r4;
 1067568:             r4 = {'sequence': null, 'id': 'DATETIME_UTC_FORMATTED-RECORDING_NAME-DEVICE_ID'};
 1067569:             r5 = ['DATETIME_UTC_FORMATTED', 'RECORDING_NAME', 'DEVICE_ID'];
 1067570:             r4[0] = r5;
 1067571:             r3[7] = r4;
 1067572:             r4 = {'sequence': null, 'id': 'DATETIME_UTC_FORMATTED-RECORDING_NAME-PLATFORM'};
 1067573:             r5 = ['DATETIME_UTC_FORMATTED', 'RECORDING_NAME', 'PLATFORM'];
 1067574:             r4[0] = r5;
 1067575:             r3[8] = r4;
 1067576:             r4 = {'sequence': null, 'id': 'DATETIME_UTC_EPOCH-RECORDING_NAME'};
 1067577:             r5 = ['DATETIME_UTC_EPOCH', 'RECORDING_NAME'];
 1067578:             r4[0] = r5;
 1067579:             r3[9] = r4;
 1067580:             r4 = {'sequence': null, 'id': 'RECORDING_NAME'};
 1067581:             r5 = ['RECORDING_NAME'];
 1067582:             r4[0] = r5;
 1067583:             r3[10] = r4;
 1067584:             r4 = {'sequence': null, 'id': 'RECORDING_NAME-DEVICE_ID'};
 1067585:             r5 = ['RECORDING_NAME', 'DEVICE_ID'];
~~~

### ExportScreen format and naming handlers

Pseudo-source range: 1,373,963–1,374,450

Why this window matters: Local filename/format selection handlers, compatibility checks and prompt branches; identify the unrestricted underlying option mutation.

Function markers near range start: get (line 1373737); skinTones (line 1373822); categoryLabel (line 1373831); get (line 1373933); get (line 1373943); get (line 1373953); get (line 1373963)

~~~text
 1373963:         r1 = function() { // Original name: get, environment: r2
 1373964:             r0 = _closure0_slot2;
 1373965:             return r0;
 1373966:         };
 1373967:         r4[1] = r1;
 1373968:         r1 = 'EMOJI_TONES_NEWER_THAN_11';
 1373969:         r1 = r5.bind(r6)(r7, r1, r4);
 1373970:         r4 = {'title': 'Smileys & Emotion', 'emojis': null};
 1373971:         r5 = '😀 😃 😄 😁 😆 😅 🤣 😂 🙂 🙃 🫠 😉 😊 😇 🥰 😍 🤩 😘 😗 ☺️ 😚 😙 🥲 😋 😛 😜 🤪 😝 🤑 🤗 🤭 🫢 🫣 🤫 🤔 🫡 🤐 🤨 😐 😑 😶 🫥 😶\u200d🌫️ 😏 😒 🙄 😬 😮\u200d💨 🤥 🫨 😌 😔 😪 🤤 😴 😷 🤒 🤕 🤢 🤮 🤧 🥵 🥶 🥴 😵 😵\u200d💫 🤯 🤠 🥳 🥸 😎 🤓 🧐 😕 🫤 😟 🙁 ☹️ 😮 😯 😲 😳 🥺 🥹 😦 😧 😨 😰 😥 😢 😭 😱 😖 😣 😞 😓 😩 😫 🥱 😤 😡 😠 🤬 😈 👿 💀 ☠️ 💩 🤡 👹 👺 👻 👽 👾 🤖 😺 😸 😹 😻 😼 😽 🙀 😿 😾 🙈 🙉 🙊 💌 💘 💝 💖 💗 💓 💞 💕 💟 ❣️ 💔 ❤️\u200d🔥 ❤️\u200d🩹 ❤️ 🩷 🧡 💛 💚 💙 🩵 💜 🤎 🖤 🩶 🤍 💋 💯 💢 💥 💫 💦 💨 🕳️ 💬 👁️\u200d🗨️ 🗨️ 🗯️ 💭 💤';
 1373972:         r1 = r5.split;
 1373973:         r6 = ' ';
 1373974:         r1 = r1.bind(r5)(r6);
 1373975:         r4[1] = r1;
 1373976:         r1 = new Array(9);
 1373977:         r1[0] = r4;
 1373978:         r4 = {'title': 'People & Body', 'emojis': null};
 1373979:         r7 = '👋 🤚 🖐️ ✋ 🖖 🫱 🫲 🫳 🫴 🫷 🫸 👌 🤌 🤏 ✌️ 🤞 🫰 🤟 🤘 🤙 👈 👉 👆 🖕 👇 ☝️ 🫵 👍 👎 ✊ 👊 🤛 🤜 👏 🙌 🫶 👐 🤲 🤝 🙏 ✍️ 💅 🤳 💪 🦾 🦿 🦵 🦶 👂 🦻 👃 🧠 🫀 🫁 🦷 🦴 👀 👁️ 👅 👄 🫦 👶 🧒 👦 👧 🧑 👱 👨 🧔 🧔\u200d♂️ 🧔\u200d♀️ 👨\u200d🦰 👨\u200d🦱 👨\u200d🦳 👨\u200d🦲 👩 👩\u200d🦰 🧑\u200d🦰 👩\u200d🦱 🧑\u200d🦱 👩\u200d🦳 🧑\u200d🦳 👩\u200d🦲 🧑\u200d🦲 👱\u200d♀️ 👱\u200d♂️ 🧓 👴 👵 🙍 🙍\u200d♂️ 🙍\u200d♀️ 🙎 🙎\u200d♂️ 🙎\u200d♀️ 🙅 🙅\u200d♂️ 🙅\u200d♀️ 🙆 🙆\u200d♂️ 🙆\u200d♀️ 💁 💁\u200d♂️ 💁\u200d♀️ 🙋 🙋\u200d♂️ 🙋\u200d♀️ 🧏 🧏\u200d♂️ 🧏\u200d♀️ 🙇 🙇\u200d♂️ 🙇\u200d♀️ 🤦 🤦\u200d♂️ 🤦\u200d♀️ 🤷 🤷\u200d♂️ 🤷\u200d♀️ 🧑\u200d⚕️ 👨\u200d⚕️ 👩\u200d⚕️ 🧑\u200d🎓 👨\u200d🎓 👩\u200d🎓 🧑\u200d🏫 👨\u200d🏫 👩\u200d🏫 🧑\u200d⚖️ 👨\u200d⚖️ 👩\u200d⚖️ 🧑\u200d🌾 👨\u200d🌾 👩\u200d🌾 🧑\u200d🍳 👨\u200d🍳 👩\u200d🍳 🧑\u200d🔧 👨\u200d🔧 👩\u200d🔧 🧑\u200d🏭 👨\u200d🏭 👩\u200d🏭 🧑\u200d💼 👨\u200d💼 👩\u200d💼 🧑\u200d🔬 👨\u200d🔬 👩\u200d🔬 🧑\u200d💻 👨\u200d💻 👩\u200d💻 🧑\u200d🎤 👨\u200d🎤 👩\u200d🎤 🧑\u200d🎨 👨\u200d🎨 👩\u200d🎨 🧑\u200d✈️ 👨\u200d✈️ 👩\u200d✈️ 🧑\u200d🚀 👨\u200d🚀 👩\u200d🚀 🧑\u200d🚒 👨\u200d🚒 👩\u200d🚒 👮 👮\u200d♂️ 👮\u200d♀️ 🕵️ 🕵️\u200d♂️ 🕵️\u200d♀️ 💂 💂\u200d♂️ 💂\u200d♀️ 🥷 👷 👷\u200d♂️ 👷\u200d♀️ 🫅 🤴 👸 👳 👳\u200d♂️ 👳\u200d♀️ 👲 🧕 🤵
 1373980:         r5 = r7.split;
 1373981:         r5 = r5.bind(r7)(r6);
 1373982:         r4[1] = r5;
 1373983:         r1[1] = r4;
 1373984:         r4 = {'title': 'Animals & Nature', 'emojis': null};
 1373985:         r7 = '🐵 🐒 🦍 🦧 🐶 🐕 🦮 🐕\u200d🦺 🐩 🐺 🦊 🦝 🐱 🐈 🐈\u200d⬛ 🦁 🐯 🐅 🐆 🐴 🫎 🫏 🐎 🦄 🦓 🦌 🦬 🐮 🐂 🐃 🐄 🐷 🐖 🐗 🐽 🐏 🐑 🐐 🐪 🐫 🦙 🦒 🐘 🦣 🦏 🦛 🐭 🐁 🐀 🐹 🐰 🐇 🐿️ 🦫 🦔 🦇 🐻 🐻\u200d❄️ 🐨 🐼 🦥 🦦 🦨 🦘 🦡 🐾 🦃 🐔 🐓 🐣 🐤 🐥 🐦 🐧 🕊️ 🦅 🦆 🦢 🦉 🦤 🪶 🦩 🦚 🦜 🪽 🐦\u200d⬛ 🪿 🐸 🐊 🐢 🦎 🐍 🐲 🐉 🦕 🦖 🐳 🐋 🐬 🦭 🐟 🐠 🐡 🦈 🐙 🐚 🪸 🪼 🐌 🦋 🐛 🐜 🐝 🪲 🐞 🦗 🪳 🕷️ 🕸️ 🦂 🦟 🪰 🪱 🦠 💐 🌸 💮 🪷 🏵️ 🌹 🥀 🌺 🌻 🌼 🌷 🪻 🌱 🪴 🌲 🌳 🌴 🌵 🌾 🌿 ☘️ 🍀 🍁 🍂 🍃 🪹 🪺 🍄';
 1373986:         r5 = r7.split;
 1373987:         r5 = r5.bind(r7)(r6);
 1373988:         r4[1] = r5;
 1373989:         r1[2] = r4;
 1373990:         r4 = {'title': 'Food & Drink', 'emojis': null};
 1373991:         r7 = '🍇 🍈 🍉 🍊 🍋 🍌 🍍 🥭 🍎 🍏 🍐 🍑 🍒 🍓 🫐 🥝 🍅 🫒 🥥 🥑 🍆 🥔 🥕 🌽 🌶️ 🫑 🥒 🥬 🥦 🧄 🧅 🥜 🫘 🌰 🫚 🫛 🍞 🥐 🥖 🫓 🥨 🥯 🥞 🧇 🧀 🍖 🍗 🥩 🥓 🍔 🍟 🍕 🌭 🥪 🌮 🌯 🫔 🥙 🧆 🥚 🍳 🥘 🍲 🫕 🥣 🥗 🍿 🧈 🧂 🥫 🍱 🍘 🍙 🍚 🍛 🍜 🍝 🍠 🍢 🍣 🍤 🍥 🥮 🍡 🥟 🥠 🥡 🦀 🦞 🦐 🦑 🦪 🍦 🍧 🍨 🍩 🍪 🎂 🍰 🧁 🥧 🍫 🍬 🍭 🍮 🍯 🍼 🥛 ☕ 🫖 🍵 🍶 🍾 🍷 🍸 🍹 🍺 🍻 🥂 🥃 🫗 🥤 🧋 🧃 🧉 🧊 🥢 🍽️ 🍴 🥄 🔪 🫙 🏺';
 1373992:         r5 = r7.split;
 1373993:         r5 = r5.bind(r7)(r6);
 1373994:         r4[1] = r5;
 1373995:         r1[3] = r4;
 1373996:         r4 = {'title': 'Travel & Places', 'emojis': null};
 1373997:         r7 = '🌍 🌎 🌏 🌐 🗺️ 🗾 🧭 🏔️ ⛰️ 🌋 🗻 🏕️ 🏖️ 🏜️ 🏝️ 🏞️ 🏟️ 🏛️ 🏗️ 🧱 🪨 🪵 🛖 🏘️ 🏚️ 🏠 🏡 🏢 🏣 🏤 🏥 🏦 🏨 🏩 🏪 🏫 🏬 🏭 🏯 🏰 💒 🗼 🗽 ⛪ 🕌 🛕 🕍 ⛩️ 🕋 ⛲ ⛺ 🌁 🌃 🏙️ 🌄 🌅 🌆 🌇 🌉 ♨️ 🎠 🛝 🎡 🎢 💈 🎪 🚂 🚃 🚄 🚅 🚆 🚇 🚈 🚉 🚊 🚝 🚞 🚋 🚌 🚍 🚎 🚐 🚑 🚒 🚓 🚔 🚕 🚖 🚗 🚘 🚙 🛻 🚚 🚛 🚜 🏎️ 🏍️ 🛵 🦽 🦼 🛺 🚲 🛴 🛹 🛼 🚏 🛣️ 🛤️ 🛢️ ⛽ 🛞 🚨 🚥 🚦 🛑 🚧 ⚓ 🛟 ⛵ 🛶 🚤 🛳️ ⛴️ 🛥️ 🚢 ✈️ 🛩️ 🛫 🛬 🪂 💺 🚁 🚟 🚠 🚡 🛰️ 🚀 🛸 🛎️ 🧳 ⌛ ⏳ ⌚ ⏰ ⏱️ ⏲️ 🕰️ 🕛 🕧 🕐 🕜 🕑 🕝 🕒 🕞 🕓 🕟 🕔 🕠 🕕 🕡 🕖 🕢 🕗 🕣 🕘 🕤 🕙 🕥 🕚 🕦 🌑 🌒 🌓 🌔 🌕 🌖 🌗 🌘 🌙 🌚 🌛 🌜 🌡️ ☀️ 🌝 🌞 🪐 ⭐ 🌟 🌠 🌌 ☁️ ⛅ ⛈️ 🌤️ 🌥️ 🌦️ 🌧️ 🌨️ 🌩️ 🌪️ 🌫️ 🌬️ 🌀 🌈 🌂 ☂️ ☔ ⛱️ ⚡ ❄️ ☃️ ⛄ ☄️ 🔥 💧 🌊';
 1373998:         r5 = r7.split;
 1373999:         r5 = r5.bind(r7)(r6);
 1374000:         r4[1] = r5;
 1374001:         r1[4] = r4;
 1374002:         r4 = {'title': 'Activities', 'emojis': null};
 1374003:         r7 = '🎃 🎄 🎆 🎇 🧨 ✨ 🎈 🎉 🎊 🎋 🎍 🎎 🎏 🎐 🎑 🧧 🎀 🎁 🎗️ 🎟️ 🎫 🎖️ 🏆 🏅 🥇 🥈 🥉 ⚽ ⚾ 🥎 🏀 🏐 🏈 🏉 🎾 🥏 🎳 🏏 🏑 🏒 🥍 🏓 🏸 🥊 🥋 🥅 ⛳ ⛸️ 🎣 🤿 🎽 🎿 🛷 🥌 🎯 🪀 🪁 🔫 🎱 🔮 🪄 🎮 🕹️ 🎰 🎲 🧩 🧸 🪅 🪩 🪆 ♠️ ♥️ ♦️ ♣️ ♟️ 🃏 🀄 🎴 🎭 🖼️ 🎨 🧵 🪡 🧶 🪢';
 1374004:         r5 = r7.split;
 1374005:         r5 = r5.bind(r7)(r6);
 1374006:         r4[1] = r5;
 1374007:         r1[5] = r4;
 1374008:         r4 = {'title': 'Objects', 'emojis': null};
 1374009:         r7 = '👓 🕶️ 🥽 🥼 🦺 👔 👕 👖 🧣 🧤 🧥 🧦 👗 👘 🥻 🩱 🩲 🩳 👙 👚 🪭 👛 👜 👝 🛍️ 🎒 🩴 👞 👟 🥾 🥿 👠 👡 🩰 👢 🪮 👑 👒 🎩 🎓 🧢 🪖 ⛑️ 📿 💄 💍 💎 🔇 🔈 🔉 🔊 📢 📣 📯 🔔 🔕 🎼 🎵 🎶 🎙️ 🎚️ 🎛️ 🎤 🎧 📻 🎷 🪗 🎸 🎹 🎺 🎻 🪕 🥁 🪘 🪇 🪈 📱 📲 ☎️ 📞 📟 📠 🔋 🪫 🔌 💻 🖥️ 🖨️ ⌨️ 🖱️ 🖲️ 💽 💾 💿 📀 🧮 🎥 🎞️ 📽️ 🎬 📺 📷 📸 📹 📼 🔍 🔎 🕯️ 💡 🔦 🏮 🪔 📔 📕 📖 📗 📘 📙 📚 📓 📒 📃 📜 📄 📰 🗞️ 📑 🔖 🏷️ 💰 🪙 💴 💵 💶 💷 💸 💳 🧾 💹 ✉️ 📧 📨 📩 📤 📥 📦 📫 📪 📬 📭 📮 🗳️ ✏️ ✒️ 🖋️ 🖊️ 🖌️ 🖍️ 📝 💼 📁 📂 🗂️ 📅 📆 🗒️ 🗓️ 📇 📈 📉 📊 📋 📌 📍 📎 🖇️ 📏 📐 ✂️ 🗃️ 🗄️ 🗑️ 🔒 🔓 🔏 🔐 🔑 🗝️ 🔨 🪓 ⛏️ ⚒️ 🛠️ 🗡️ ⚔️ 💣 🪃 🏹 🛡️ 🪚 🔧 🪛 🔩 ⚙️ 🗜️ ⚖️ 🦯 🔗 ⛓️ 🪝 🧰 🧲 🪜 ⚗️ 🧪 🧫 🧬 🔬 🔭 📡 💉 🩸 💊 🩹 🩼 🩺 🩻 🚪 🛗 🪞 🪟 🛏️ 🛋️ 🪑 🚽 🪠 🚿 🛁 🪤 🪒 🧴 🧷 🧹 🧺 🧻 🪣 🧼 🫧 🪥 🧽 🧯 🛒 🚬 ⚰️ 🪦 ⚱️ 🧿 🪬 🗿 🪧 🪪';
 1374010:         r5 = r7.split;
 1374011:         r5 = r5.bind(r7)(r6);
 1374012:         r4[1] = r5;
 1374013:         r1[6] = r4;
 1374014:         r4 = {'title': 'Symbols', 'emojis': null};
 1374015:         r7 = '🏧 🚮 🚰 ♿ 🚹 🚺 🚻 🚼 🚾 🛂 🛃 🛄 🛅 ⚠️ 🚸 ⛔ 🚫 🚳 🚭 🚯 🚱 🚷 📵 🔞 ☢️ ☣️ ⬆️ ↗️ ➡️ ↘️ ⬇️ ↙️ ⬅️ ↖️ ↕️ ↔️ ↩️ ↪️ ⤴️ ⤵️ 🔃 🔄 🔙 🔚 🔛 🔜 🔝 🛐 ⚛️ 🕉️ ✡️ ☸️ ☯️ ✝️ ☦️ ☪️ ☮️ 🕎 🔯 🪯 ♈ ♉ ♊ ♋ ♌ ♍ ♎ ♏ ♐ ♑ ♒ ♓ ⛎ 🔀 🔁 🔂 ▶️ ⏩ ⏭️ ⏯️ ◀️ ⏪ ⏮️ 🔼 ⏫ 🔽 ⏬ ⏸️ ⏹️ ⏺️ ⏏️ 🎦 🔅 🔆 📶 🛜 📳 📴 ♀️ ♂️ ⚧️ ✖️ ➕ ➖ ➗ 🟰 ♾️ ‼️ ⁉️ ❓ ❔ ❕ ❗ 〰️ 💱 💲 ⚕️ ♻️ ⚜️ 🔱 📛 🔰 ⭕ ✅ ☑️ ✔️ ❌ ❎ ➰ ➿ 〽️ ✳️ ✴️ ❇️ ©️ ®️ ™️ #️⃣ *️⃣ 0️⃣ 1️⃣ 2️⃣ 3️⃣ 4️⃣ 5️⃣ 6️⃣ 7️⃣ 8️⃣ 9️⃣ 🔟 🔠 🔡 🔢 🔣 🔤 🅰️ 🆎 🅱️ 🆑 🆒 🆓 ℹ️ 🆔 Ⓜ️ 🆕 🆖 🅾️ 🆗 🅿️ 🆘 🆙 🆚 🈁 🈂️ 🈷️ 🈶 🈯 🉐 🈹 🈚 🈲 🉑 🈸 🈴 🈳 ㊗️ ㊙️ 🈺 🈵 🔴 🟠 🟡 🟢 🔵 🟣 🟤 ⚫ ⚪ 🟥 🟧 🟨 🟩 🟦 🟪 🟫 ⬛ ⬜ ◼️ ◻️ ◾ ◽ ▪️ ▫️ 🔶 🔷 🔸 🔹 🔺 🔻 💠 🔘 🔳 🔲';
 1374016:         r5 = r7.split;
 1374017:         r5 = r5.bind(r7)(r6);
 1374018:         r4[1] = r5;
 1374019:         r1[7] = r4;
 1374020:         r4 = {'title': 'Flags', 'emojis': null};
 1374021:         r7 = '🏁 🚩 🎌 🏴 🏳️ 🏳️\u200d🌈 🏳️\u200d⚧️ 🏴\u200d☠️ 🇦🇨 🇦🇩 🇦🇪 🇦🇫 🇦🇬 🇦🇮 🇦🇱 🇦🇲 🇦🇴 🇦🇶 🇦🇷 🇦🇸 🇦🇹 🇦🇺 🇦🇼 🇦🇽 🇦🇿 🇧🇦 🇧🇧 🇧🇩 🇧🇪 🇧🇫 🇧🇬 🇧🇭 🇧🇮 🇧🇯 🇧🇱 🇧🇲 🇧🇳 🇧🇴 🇧🇶 🇧🇷 🇧🇸 🇧🇹 🇧🇻 🇧🇼 🇧🇾 🇧🇿 🇨🇦 🇨🇨 🇨🇩 🇨🇫 🇨🇬 🇨🇭 🇨🇮 🇨🇰 🇨🇱 🇨🇲 🇨🇳 🇨🇴 🇨🇵 🇨🇷 🇨🇺 🇨🇻 🇨🇼 🇨🇽 🇨🇾 🇨🇿 🇩🇪 🇩🇬 🇩🇯 🇩🇰 🇩🇲 🇩🇴 🇩🇿 🇪🇦 🇪🇨 🇪🇪 🇪🇬 🇪🇭 🇪🇷 🇪🇸 🇪🇹 🇪🇺 🇫🇮 🇫🇯 🇫🇰 🇫🇲 🇫🇴 🇫🇷 🇬🇦 🇬🇧 🇬🇩 🇬🇪 🇬🇫 🇬🇬 🇬🇭 🇬🇮 🇬🇱 🇬🇲 🇬🇳 🇬🇵 🇬🇶 🇬🇷 🇬🇸 🇬🇹 🇬🇺 🇬🇼 🇬🇾 🇭🇰 🇭🇲 🇭🇳 🇭🇷 🇭🇹 🇭🇺 🇮🇨 🇮🇩 🇮🇪 🇮🇱 🇮🇲 🇮🇳 🇮🇴 🇮🇶 🇮🇷 🇮🇸 🇮🇹 🇯🇪 🇯🇲 🇯🇴 🇯🇵 🇰🇪 🇰🇬 🇰🇭 🇰🇮 🇰🇲 🇰🇳 🇰🇵 🇰🇷 🇰🇼 🇰🇾 🇰🇿 🇱🇦 🇱🇧 🇱🇨 🇱🇮 🇱🇰 🇱🇷 🇱🇸 🇱🇹 🇱🇺 🇱🇻 🇱🇾 🇲🇦 🇲🇨 🇲🇩 🇲🇪 🇲🇫 🇲🇬 🇲🇭 🇲🇰 🇲🇱 🇲🇲 🇲🇳 🇲🇴 🇲🇵 🇲🇶 🇲🇷 🇲🇸 🇲🇹 🇲🇺 🇲🇻 🇲🇼 🇲🇽 🇲🇾 🇲🇿 🇳🇦 🇳🇨 🇳🇪 🇳🇫 🇳🇬 🇳🇮 🇳🇱 🇳🇴 🇳🇵 🇳🇷 🇳🇺 🇳🇿 🇴🇲 🇵🇦 🇵🇪 🇵🇫 🇵🇬 🇵🇭 🇵🇰 🇵🇱 🇵🇲 🇵🇳 🇵🇷 🇵🇸 🇵🇹 🇵🇼 🇵🇾 🇶🇦 🇷🇪 🇷🇴 🇷🇸 🇷🇺 🇷🇼 🇸🇦 🇸🇧 🇸🇨 🇸🇩 🇸🇪 🇸🇬 🇸🇭 🇸🇮 🇸🇯 🇸🇰 🇸🇱 🇸🇲 🇸🇳 🇸🇴 🇸🇷 🇸🇸 🇸🇹 🇸🇻 🇸🇽 🇸🇾 🇸🇿 🇹🇦 🇹🇨 🇹🇩 🇹🇫 🇹🇬 🇹🇭 🇹🇯 🇹🇰 🇹🇱 🇹🇲 🇹🇳 🇹🇴 🇹🇷 🇹🇹 🇹🇻 🇹🇼 🇹🇿 🇺🇦 🇺🇬 🇺🇲 🇺🇳 🇺🇸 🇺🇾 🇺🇿 🇻🇦 🇻🇨 🇻🇪 🇻🇬 🇻🇮 🇻🇳 🇻🇺 🇼🇫 🇼🇸 🇽🇰 🇾🇪 🇾🇹 🇿🇦 🇿🇲 🇿🇼 🏴\U000e0067\U000e0062\U000e0065\U000e006e\U000e0067\U000e007f 🏴\U000e0067\U000e0062\U000e0073\U000e0063\U000e0074\U000e007f 🏴\U000e0067\U000e0062\U000e0077\U000e006c\U000e0073\U000e007f';
 1374022:         r5 = r7.split;
 1374023:         r5 = r5.bind(r7)(r6);
 1374024:         r4[1] = r5;
 1374025:         r1[8] = r4;
 1374026:         r4 = {'👋': '👋🏻 👋🏼 👋🏽 👋🏾 👋🏿', '🤚': '🤚🏻 🤚🏼 🤚🏽 🤚🏾 🤚🏿', '🖐️': '🖐🏻 🖐🏼 🖐🏽 🖐🏾 🖐🏿', '✋': '✋🏻 ✋🏼 ✋🏽 ✋🏾 ✋🏿', '🖖': '🖖🏻 🖖🏼 🖖🏽 🖖🏾 🖖🏿', '🫱': '🫱🏻 🫱🏼 🫱🏽 🫱🏾 🫱🏿', '🫲': '🫲🏻 🫲🏼 🫲🏽 🫲🏾 🫲🏿', '🫳': '🫳🏻 🫳🏼 🫳🏽 🫳🏾 🫳🏿', '🫴': '🫴🏻 🫴🏼 🫴🏽 🫴🏾 🫴🏿', '🫷': '🫷🏻 🫷🏼 🫷🏽 🫷🏾 🫷🏿', '🫸': '🫸🏻 🫸🏼 🫸🏽 🫸🏾 🫸🏿', '👌': '👌🏻 👌🏼 👌🏽 👌🏾 👌🏿', '🤌': '🤌🏻 🤌🏼 🤌🏽 🤌🏾 🤌🏿', '🤏': '🤏🏻 🤏🏼 🤏🏽 🤏🏾 🤏🏿', '✌️': '✌🏻 ✌🏼 ✌🏽 ✌🏾 ✌🏿', '🤞': '🤞🏻 🤞🏼 🤞🏽 🤞🏾 🤞🏿', '🫰': '🫰🏻 🫰🏼 🫰🏽 🫰🏾 🫰🏿', '🤟': '🤟🏻 🤟🏼 🤟🏽 🤟🏾 🤟🏿', '🤘': '🤘🏻 🤘🏼 🤘🏽 🤘🏾 🤘🏿', '🤙': '🤙🏻 🤙🏼 🤙🏽 🤙🏾 🤙🏿', '👈': '👈🏻 👈🏼 👈🏽 👈🏾 👈🏿', '👉': '👉🏻 👉🏼 👉🏽 👉🏾 👉🏿', '👆': '👆🏻 👆🏼 👆🏽 👆🏾 👆🏿', '🖕': '🖕🏻 🖕🏼 🖕🏽 🖕🏾 🖕🏿', '👇': '👇🏻 👇🏼 👇🏽 👇🏾 👇🏿', '☝️': '☝🏻 ☝🏼 ☝🏽 ☝🏾 ☝🏿', '🫵': '🫵🏻 🫵🏼 🫵🏽 🫵🏾 🫵🏿', '👍': '👍🏻 👍🏼 👍🏽 👍🏾 👍🏿', '👎': '👎🏻 👎🏼 👎🏽 👎🏾 👎🏿', '✊': '✊🏻 ✊🏼 ✊🏽 ✊🏾 ✊🏿', '👊': '👊🏻 👊🏼 👊🏽 👊🏾 👊🏿', '🤛': '🤛🏻 🤛🏼 🤛🏽 🤛🏾 🤛🏿', '🤜': '🤜🏻 🤜🏼 🤜🏽 🤜🏾 🤜🏿', '👏': '👏🏻 👏🏼 👏🏽 👏🏾 👏🏿', '🙌': '🙌🏻 🙌🏼 🙌🏽 🙌🏾 🙌🏿', '🫶': '🫶🏻 🫶🏼 🫶🏽 🫶🏾 🫶🏿', '👐': '👐🏻 👐🏼 👐🏽 👐🏾 👐🏿', '🤲': '🤲🏻 🤲🏼 🤲🏽 🤲🏾 🤲🏿', '🤝': '🤝🏻 🤝🏼 🤝🏽 🤝🏾 🤝🏿', '🙏': '🙏🏻 🙏🏼 🙏🏽 🙏🏾 🙏🏿', '✍️': '✍🏻 ✍🏼 ✍🏽 ✍🏾 ✍🏿', '💅': '💅🏻 💅🏼 💅🏽 💅🏾 💅🏿', '🤳': '🤳🏻 🤳🏼 🤳🏽 🤳🏾 🤳🏿', '💪': '💪🏻 💪🏼 💪🏽 💪🏾 💪🏿', '🦵': '🦵🏻 🦵🏼 🦵🏽 🦵🏾 🦵🏿', '🦶': '🦶🏻 🦶🏼 🦶🏽 🦶🏾 🦶🏿', '👂': '👂🏻 👂🏼 👂🏽 👂🏾 👂🏿', '
 1374027:         var _closure0_slot0 = r4;
 1374028:         r7 = r3.Set;
 1374029:         r5 = '🫠 🥲 🫢 🫣 🫡 🫥 😶\u200d🌫️ 😮\u200d💨 🫨 😵\u200d💫 🥸 🫤 🥹 🥱 ❤️\u200d🔥 ❤️\u200d🩹 🩷 🩵 🤎 🩶 🤍 🫱 🫲 🫳 🫴 🫷 🫸 🤌 🤏 🫰 🫵 🫶 🦾 🦿 🦻 🫀 🫁 🫦 🧔\u200d♂️ 🧔\u200d♀️ 🧑\u200d🦰 🧑\u200d🦱 🧑\u200d🦳 🧑\u200d🦲 🧏 🧏\u200d♂️ 🧏\u200d♀️ 🧑\u200d⚕️ 🧑\u200d🎓 🧑\u200d🏫 🧑\u200d⚖️ 🧑\u200d🌾 🧑\u200d🍳 🧑\u200d🔧 🧑\u200d🏭 🧑\u200d💼 🧑\u200d🔬 🧑\u200d💻 🧑\u200d🎤 🧑\u200d🎨 🧑\u200d✈️ 🧑\u200d🚀 🧑\u200d🚒 🥷 🫅 🤵\u200d♂️ 🤵\u200d♀️ 👰\u200d♂️ 👰\u200d♀️ 🫃 🫄 👩\u200d🍼 👨\u200d🍼 🧑\u200d🍼 🧑\u200d🎄 🧌 🧍 🧍\u200d♂️ 🧍\u200d♀️ 🧎 🧎\u200d♂️ 🧎\u200d♀️ 🧑\u200d🦯 👨\u200d🦯 👩\u200d🦯 🧑\u200d🦼 👨\u200d🦼 👩\u200d🦼 🧑\u200d🦽 👨\u200d🦽 👩\u200d🦽 🧑\u200d🤝\u200d🧑 🫂 🦧 🦮 🐕\u200d🦺 🐈\u200d⬛ 🫎 🫏 🦬 🦣 🦫 🐻\u200d❄️ 🦥 🦦 🦨 🦤 🪶 🦩 🪽 🐦\u200d⬛ 🪿 🦭 🪸 🪼 🪲 🪳 🪰 🪱 🪷 🪻 🪴 🪹 🪺 🫐 🫒 🫑 🧄 🧅 🫘 🫚 🫛 🫓 🧇 🫔 🧆 🫕 🧈 🦪 🫖 🫗 🧋 🧃 🧉 🧊 🫙 🪨 🪵 🛖 🛕 🛝 🛻 🦽 🦼 🛺 🛼 🛞 🛟 🪂 🪐 🤿 🪀 🪁 🪄 🪅 🪩 🪆 🪡 🪢 🦺 🥻 🩱 🩲 🩳 🪭 🩴 🩰 🪮 🪖 🪗 🪕 🪘 🪇 🪈 🪫 🪔 🪙 🪓 🪃 🪚 🪛 🦯 🪝 🪜 🩸 🩹 🩼 🩺 🩻 🛗 🪞 🪟 🪑 🪠 🪤 🪒 🪣 🫧 🪥 🪦 🪬 🪧 🪪 🪯 🛜 ⚧️ 🟰 🟠 🟡 🟢 🟣 🟤 🟥 🟧 🟨 🟩 🟦 🟪 🟫 🏳️\u200d⚧️';
 1374030:         r4 = r5.split;
 1374031:         r10 = r4.bind(r5)(r6);
 1374032:         r5 = Object.create(r7.prototype);
 1374033:         r11 = r5;
 1374034:         r4 = new r12[r7](r11, r10);
 1374035:         r4 = r4 instanceof Object ? r4 : r5;
 1374036:         var _closure0_slot1 = r4;
 1374037:         r5 = r3.Set;
 1374038:         r4 = '🤝 👭 👫 👬 💏 👩\u200d❤️\u200d💋\u200d👨 👨\u200d❤️\u200d💋\u200d👨 👩\u200d❤️\u200d💋\u200d👩 💑 👩\u200d❤️\u200d👨 👨\u200d❤️\u200d👨 👩\u200d❤️\u200d👩';
 1374039:         r3 = r4.split;
 1374040:         r10 = r3.bind(r4)(r6);
 1374041:         r4 = Object.create(r5.prototype);
 1374042:         r11 = r4;
 1374043:         r3 = new r12[r5](r11, r10);
 1374044:         r3 = r3 instanceof Object ? r3 : r4;
 1374045:         var _closure0_slot2 = r3;
 1374046:         var _closure0_slot3 = r1;
 1374047:         r0 = undefined;
 1374048:         return r0;
 1374049:     };
 1374050:     r3 = r8.bind(r2)(r3, r7, r6);
 1374051:     r8 = r0.__d;
 1374052:     r7 = 2920;
 1374053:     r6 = [1854, 1815, 1572, 53, 295, 615, 1319, 1563, 1853, 1814, 2442, 2460, 2509, 764, 2458, 230];
 1374054:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
 1374055:         _fun2927: for(var _fun2927_ip = 0; ; ) switch(_fun2927_ip) {
 1374056: case 0:
 1374057:             r4 = a1;
 1374058:             r10 = a5;
 1374059:             r2 = a6;
 1374060:             r5 = function(a0) { // Original name: RenderSection, environment: r3
 1374061:                 _fun20984: for(var _fun20984_ip = 0; ; ) switch(_fun20984_ip) {
 1374062: case 0:
 1374063:                     r1 = a0;
 1374064:                     r2 = r1.sectionName;
 1374065:                     r3 = r1.navigation;
 1374066:                     var _closure1_slot0 = r3;
 1374067:                     r8 = r1.state;
 1374068:                     var _closure1_slot1 = r8;
 1374069:                     r3 = r1.exporting;
 1374070:                     var _closure1_slot2 = r3;
 1374071:                     r3 = r1.internalFileOptions;
 1374072:                     var _closure1_slot3 = r3;
 1374073:                     r1 = r1.setInternalFileOptions;
 1374074:                     var _closure1_slot4 = r1;
 1374075:                     r0 = undefined;
 1374076:                     var _closure1_slot5 = r0;
 1374077:                     var _closure1_slot6 = r0;
 1374078:                     var _closure1_slot7 = r0;
 1374079:                     var _closure1_slot8 = r0;
 1374080:                     r7 = _closure0_slot7;
 1374081:                     r1 = r7.getAccentColor;
 1374082:                     r1 = r1.bind(r0)(r8);
 1374083:                     _closure1_slot5 = r1;
 1374084:                     r1 = r7.getSubscription;
 1374085:                     r1 = r1.bind(r0)(r8);
 1374086:                     _closure1_slot6 = r1;
 1374087:                     r1 = {};
 1374088:                     r3 = _closure0_slot6;
 1374089:                     r10 = r3.i18n;
 1374090:                     r9 = r10.t;
 1374091:                     r6 = 'exportScreen.resample';
 1374092:                     r9 = r9.bind(r10)(r6);
 1374093:                     r6 = {'icon': 'time-outline', 'value': null};
 1374094:                     r10 = r7.getResampling;
 1374095:                     r10 = r10.bind(r0)(r8);
 1374096:                     r6[1] = r10;
 1374097:                     r1[9] = r6;
 1374098:                     r10 = r3.i18n;
 1374099:                     r9 = r10.t;
 1374100:                     r6 = 'exportScreen.downsample';
 1374101:                     r9 = r9.bind(r10)(r6);
 1374102:                     r6 = {'icon': 'arrow-down-outline', 'value': null};
 1374103:                     r10 = r7.getNumericDownsampling;
 1374104:                     r11 = r10.bind(r0)(r8);
 1374105:                     r10 = ' & ';
 1374106:                     r11 = r11 + r10;
 1374107:                     r10 = r7.getCategoricalDownsampling;
 1374108:                     r10 = r10.bind(r0)(r8);
 1374109:                     r10 = r11 + r10;
 1374110:                     r6[1] = r10;
 1374111:                     r1[9] = r6;
 1374112:                     r10 = r3.i18n;
 1374113:                     r9 = r10.t;
 1374114:                     r6 = 'exportScreen.upsample';
 1374115:                     r9 = r9.bind(r10)(r6);
 1374116:                     r6 = {'icon': 'arrow-up-outline', 'value': null};
 1374117:                     r10 = r7.getUpsampling;
 1374118:                     r10 = r10.bind(r0)(r8);
 1374119:                     r6[1] = r10;
 1374120:                     r1[9] = r6;
 1374121:                     _closure1_slot7 = r1;
 1374122:                     r1 = {};
 1374123:                     r10 = r3.i18n;
 1374124:                     r9 = r10.t;
 1374125:                     r6 = 'exportScreen.precision';
 1374126:                     r9 = r9.bind(r10)(r6);
 1374127:                     r6 = {'icon': 'options-outline', 'value': null};
 1374128:                     r10 = r7.getParquetPrecision;
 1374129:                     r10 = r10.bind(r0)(r8);
 1374130:                     r6[1] = r10;
 1374131:                     r1[9] = r6;
 1374132:                     r9 = r3.i18n;
 1374133:                     r6 = r9.t;
 1374134:                     r3 = 'exportScreen.compression';
 1374135:                     r6 = r6.bind(r9)(r3);
 1374136:                     r3 = {'icon': 'archive-outline', 'value': null};
 1374137:                     r7 = r7.getParquetCompression;
 1374138:                     r7 = r7.bind(r0)(r8);
 1374139:                     r3[1] = r7;
 1374140:                     r1[6] = r3;
 1374141:                     _closure1_slot8 = r1;
 1374142:                     r1 = 'fileFormat';
 1374143:                     if(!(r2 !== r1)) { _fun20984_ip = 488; continue _fun20984 }
 1374144: case 407:
 1374145:                     r1 = 'fileNaming';
 1374146:                     if(!(r2 !== r1)) { _fun20984_ip = 417; continue _fun20984 }
 1374147: case 415:
 1374148:                     return r0;
 1374149: case 417:
 1374150:                     r1 = _closure0_slot15;
 1374151:                     r3 = r1.jsx;
 1374152:                     r1 = _closure0_slot4;
 1374153:                     r2 = r1.View;
 1374154:                     r1 = {'style': null, 'children': null};
 1374155:                     r6 = {'paddingHorizontal': 20};
 1374156:                     r1[0] = r6;
 1374157:                     r6 = _closure0_slot11;
 1374158:                     r8 = r6.namingOptions;
 1374159:                     r7 = r8.map;
 1374160:                     r6 = function(a0, a1) { // Environment: r4
 1374161:                         _fun29978: for(var _fun29978_ip = 0; ; ) switch(_fun29978_ip) {
 1374162: case 0:
 1374163:                             r12 = a0;
 1374164:                             var _closure2_slot0 = r12;
 1374165:                             r10 = _closure0_slot15;
 1374166:                             r4 = r10.jsx;
 1374167:                             r5 = _closure0_slot4;
 1374168:                             r3 = r5.TouchableOpacity;
 1374169:                             r2 = {'disabled': null, 'onPress': null, 'children': null};
 1374170:                             r7 = _closure1_slot2;
 1374171:                             r0 = false;
 1374172:                             r0 = r7 !== r0;
 1374173:                             r2[0] = r0;
 1374174:                             r6 = function() { // Original name: onPress, environment: r6
 1374175:                                 _fun35741: for(var _fun35741_ip = 0; ; ) switch(_fun35741_ip) {
 1374176: case 0:
 1374177:                                     r4 = _closure2_slot0;
 1374178:                                     r6 = r4.id;
 1374179:                                     r5 = r6.indexOf;
 1374180:                                     r4 = 'AGGREGATION_OPTION';
 1374181:                                     r4 = r5.bind(r6)(r4);
 1374182:                                     r0 = -1;
 1374183:                                     if(!(r4 !== r0)) { _fun35741_ip = 57; continue _fun35741 }
 1374184: case 36:
 1374185:                                     r4 = _closure1_slot3;
 1374186:                                     r5 = r4.format;
 1374187:                                     r4 = '.csv';
 1374188:                                     if(!(r5 === r4)) { _fun35741_ip = 170; continue _fun35741 }
 1374189: case 57:
 1374190:                                     r5 = _closure1_slot6;
 1374191:                                     r2 = null;
 1374192:                                     if(!(r5 != r2)) { _fun35741_ip = 88; continue _fun35741 }
 1374193: case 70:
 1374194:                                     r5 = _closure1_slot4;
 1374195:                                     r1 = undefined;
 1374196:                                     r3 = function(a0) { // Environment: r3
 1374197:                                         r0 = {};
 1374198:                                         r2 = a0;
 1374199:                                         r3 = r0;
 1374200:                                         r1 = copyDataProperties(r4, r3);
 1374201:                                         r1 = _closure2_slot0;
 1374202:                                         r1 = r1.id;
 1374203:                                         r0['name'] = r1;
 1374204:                                         return r0;
 1374205:                                     };
 1374206:                                     r3 = r5.bind(r1)(r3);
 1374207:                                     return r1;
 1374208: case 88:
 1374209:                                     r5 = _closure0_slot8;
 1374210:                                     r7 = r5.subscriptionNag;
 1374211:                                     r6 = _closure1_slot1;
 1374212:                                     r13 = _closure1_slot0;
 1374213:                                     r4 = _closure0_slot6;
 1374214:                                     r9 = r4.i18n;
 1374215:                                     r8 = r9.t;
 1374216:                                     r4 = 'exportScreen.customFileNames';
 1374217:                                     r11 = r8.bind(r9)(r4);
 1374218:                                     r3 = _closure0_slot6;
 1374219:                                     r9 = r3.i18n;
 1374220:                                     r8 = r9.t;
 1374221:                                     r3 = 'exportScreen.customFileNamesMessage';
 1374222:                                     r10 = r8.bind(r9)(r3);
 1374223:                                     r1 = undefined;
 1374224:                                     r15 = undefined;
 1374225:                                     r14 = r6;
 1374226:                                     r12 = null;
 1374227:                                     r3 = r16[r7](r15, r14, r13, r12, r11, r10);
 1374228:                                     return r1;
 1374229: case 170:
 1374230:                                     r4 = _closure0_slot4;
 1374231:                                     r6 = r4.Alert;
 1374232:                                     r5 = r6.alert;
 1374233:                                     r4 = _closure0_slot6;
 1374234:                                     r8 = r4.i18n;
 1374235:                                     r7 = r8.t;
 1374236:                                     r4 = 'exportScreen.incompatibleNamingPattern';
 1374237:                                     r4 = r7.bind(r8)(r4);
 1374238:                                     r3 = _closure0_slot6;
 1374239:                                     r8 = r3.i18n;
 1374240:                                     r7 = r8.t;
 1374241:                                     r3 = 'exportScreen.incompatibleNamingPatternMessage';
 1374242:                                     r3 = r7.bind(r8)(r3);
 1374243:                                     r3 = r5.bind(r6)(r4, r3);
 1374244:                                     r1 = undefined;
 1374245:                                     return r1;
 1374246:                                 }
 1374247:                             };
 1374248:                             r2[1] = r6;
 1374249:                             r7 = r10.jsxs;
 1374250:                             r6 = r5.View;
 1374251:                             r5 = {'style': null, 'children': null};
 1374252:                             r8 = {'flexDirection': 'row', 'alignItems': 'center', 'marginBottom': 5};
 1374253:                             r5[0] = r8;
 1374254:                             r13 = r10.jsx;
 1374255:                             r8 = _closure0_slot1;
 1374256:                             r11 = r8.default;
 1374257:                             r8 = {'style': null, 'name': null, 'size': 36, 'color': null};
 1374258:                             r14 = {'marginRight': 10};
 1374259:                             r8[0] = r14;
 1374260:                             r14 = _closure1_slot3;
 1374261:                             r17 = r14.name;
 1374262:                             r16 = r12.id;
 1374263:                             r15 = 'ellipse-outline';
 1374264:                             if(!(r17 === r16)) { _fun29978_ip = 153; continue _fun29978 }
 1374265: case 149:
 1374266:                             r15 = 'checkmark-circle';
 1374267: case 153:
 1374268:                             r8[1] = r15;
 1374269:                             r15 = r14.name;
 1374270:                             r14 = r12.id;
 1374271:                             if(!(r15 !== r14)) { _fun29978_ip = 188; continue _fun29978 }
 1374272: case 171:
 1374273:                             r14 = _closure0_slot5;
 1374274:                             r14 = r14.default;
 1374275:                             r14 = r14.grey5;
 1374276:                             _fun29978_ip = 192; continue _fun29978;
 1374277: case 188:
 1374278:                             r14 = _closure1_slot5;
 1374279: case 192:
 1374280:                             r1 = a1;
 1374281:                             r8[3] = r14;
 1374282:                             r0 = undefined;
 1374283:                             r11 = r13.bind(r0)(r11, r8);
 1374284:                             r8 = new Array(2);
 1374285:                             r8[0] = r11;
 1374286:                             r11 = r10.jsx;
 1374287:                             r10 = _closure0_slot24;
 1374288:                             r9 = {'option': null};
 1374289:                             r9[0] = r12;
 1374290:                             r9 = r11.bind(r0)(r10, r9);
 1374291:                             r8[1] = r9;
 1374292:                             r5[1] = r8;
 1374293:                             r5 = r7.bind(r0)(r6, r5);
 1374294:                             r2[2] = r5;
 1374295:                             r1 = r4.bind(r0)(r3, r2, r1);
 1374296:                             return r1;
 1374297:                         }
 1374298:                     };
 1374299:                     r6 = r7.bind(r8)(r6);
 1374300:                     r1[1] = r6;
 1374301:                     r1 = r3.bind(r0)(r2, r1);
 1374302:                     return r1;
 1374303: case 488:
 1374304:                     r1 = _closure0_slot15;
 1374305:                     r3 = r1.jsx;
 1374306:                     r1 = _closure0_slot4;
 1374307:                     r2 = r1.View;
 1374308:                     r1 = {'style': null, 'children': null};
 1374309:                     r6 = {'paddingHorizontal': 20};
 1374310:                     r1[0] = r6;
 1374311:                     r5 = _closure0_slot11;
 1374312:                     r5 = r5.getFormatOptions;
 1374313:                     r6 = r5.bind(r0)();
 1374314:                     r5 = r6.map;
 1374315:                     r4 = function(a0, a1) { // Environment: r4
 1374316:                         r8 = a0;
 1374317:                         var _closure2_slot0 = r8;
 1374318:                         r5 = _closure0_slot15;
 1374319:                         r4 = r5.jsx;
 1374320:                         r2 = _closure0_slot4;
 1374321:                         r3 = r2.TouchableOpacity;
 1374322:                         r2 = {'disabled': null, 'onPress': null, 'children': null};
 1374323:                         r9 = _closure1_slot2;
 1374324:                         r0 = false;
 1374325:                         r0 = r9 !== r0;
 1374326:                         r2[0] = r0;
 1374327:                         r6 = function() { // Original name: onPress, environment: r6
 1374328:                             _fun35740: for(var _fun35740_ip = 0; ; ) switch(_fun35740_ip) {
 1374329: case 0:
 1374330:                                 r5 = _closure1_slot3;
 1374331:                                 r7 = r5.name;
 1374332:                                 r6 = r7.indexOf;
 1374333:                                 r5 = 'AGGREGATION_OPTION';
 1374334:                                 r5 = r6.bind(r7)(r5);
 1374335:                                 r0 = -1;
 1374336:                                 if(!(r5 !== r0)) { _fun35740_ip = 141; continue _fun35740 }
 1374337: case 39:
 1374338:                                 r5 = _closure2_slot0;
 1374339:                                 r6 = r5.id;
 1374340:                                 r5 = '.csv';
 1374341:                                 if(!(r6 !== r5)) { _fun35740_ip = 141; continue _fun35740 }
 1374342: case 56:
 1374343:                                 r6 = _closure1_slot4;
 1374344:                                 r1 = undefined;
 1374345:                                 r5 = function(a0) {
 1374346:                                     r0 = {};
 1374347:                                     r2 = a0;
 1374348:                                     r3 = r0;
 1374349:                                     r1 = copyDataProperties(r4, r3);
 1374350:                                     r1 = 'RECORDING_NAME-DATETIME_UTC_FORMATTED';
 1374351:                                     r0['name'] = r1;
 1374352:                                     return r0;
 1374353:                                 };
 1374354:                                 r5 = r6.bind(r1)(r5);
 1374355:                                 r6 = _closure0_slot4;
 1374356:                                 r8 = r6.Alert;
 1374357:                                 r7 = r8.alert;
 1374358:                                 r6 = _closure0_slot6;
 1374359:                                 r10 = r6.i18n;
 1374360:                                 r9 = r10.t;
 1374361:                                 r6 = 'exportScreen.namingPatternReset';
 1374362:                                 r6 = r9.bind(r10)(r6);
 1374363:                                 r5 = _closure0_slot6;
 1374364:                                 r10 = r5.i18n;
 1374365:                                 r9 = r10.t;
 1374366:                                 r5 = 'exportScreen.namingPatternResetMessage';
 1374367:                                 r5 = r9.bind(r10)(r5);
 1374368:                                 r5 = r7.bind(r8)(r6, r5);
 1374369: case 141:
 1374370:                                 r5 = _closure1_slot6;
 1374371:                                 r2 = null;
 1374372:                                 if(!(r5 == r2)) { _fun35740_ip = 229; continue _fun35740 }
 1374373: case 151:
 1374374:                                 r5 = _closure2_slot0;
 1374375:                                 r7 = r5.id;
 1374376:                                 r6 = '.xlsx';
 1374377:                                 if(!(r7 !== r6)) { _fun35740_ip = 247; continue _fun35740 }
 1374378: case 168:
 1374379:                                 r7 = r5.id;
 1374380:                                 r6 = '.kml';
 1374381:                                 if(!(r7 !== r6)) { _fun35740_ip = 247; continue _fun35740 }
 1374382: case 181:
 1374383:                                 r7 = r5.id;
 1374384:                                 r6 = '.sqlite';
 1374385:                                 if(!(r7 !== r6)) { _fun35740_ip = 247; continue _fun35740 }
 1374386: case 194:
 1374387:                                 r7 = r5.id;
 1374388:                                 r6 = '.csv';
 1374389:                                 if(!(r7 !== r6)) { _fun35740_ip = 247; continue _fun35740 }
 1374390: case 207:
 1374391:                                 r6 = r5.id;
 1374392:                                 r5 = _closure0_slot7;
 1374393:                                 r5 = r5.PARQUET_FORMAT;
 1374394:                                 if(!(r6 !== r5)) { _fun35740_ip = 247; continue _fun35740 }
 1374395: case 229:
 1374396:                                 r5 = _closure1_slot4;
 1374397:                                 r1 = undefined;
 1374398:                                 r3 = function(a0) { // Environment: r3
 1374399:                                     r0 = {};
 1374400:                                     r2 = a0;
 1374401:                                     r3 = r0;
 1374402:                                     r1 = copyDataProperties(r4, r3);
 1374403:                                     r1 = _closure2_slot0;
 1374404:                                     r1 = r1.id;
 1374405:                                     r0['format'] = r1;
 1374406:                                     return r0;
 1374407:                                 };
 1374408:                                 r3 = r5.bind(r1)(r3);
 1374409:                                 return r1;
 1374410: case 247:
 1374411:                                 r5 = _closure0_slot8;
 1374412:                                 r7 = r5.subscriptionNag;
 1374413:                                 r6 = _closure1_slot1;
 1374414:                                 r14 = _closure1_slot0;
 1374415:                                 r4 = _closure0_slot6;
 1374416:                                 r9 = r4.i18n;
 1374417:                                 r8 = r9.t;
 1374418:                                 r4 = 'exportScreen.advancedExportFormats';
 1374419:                                 r12 = r8.bind(r9)(r4);
 1374420:                                 r3 = _closure0_slot6;
 1374421:                                 r9 = r3.i18n;
 1374422:                                 r8 = r9.t;
 1374423:                                 r3 = 'exportScreen.advancedExportFormatsMessage';
 1374424:                                 r11 = r8.bind(r9)(r3);
 1374425:                                 r1 = undefined;
 1374426:                                 r16 = undefined;
 1374427:                                 r15 = r6;
 1374428:                                 r13 = null;
 1374429:                                 r3 = r17[r7](r16, r15, r14, r13, r12, r11);
 1374430:                                 return r1;
 1374431:                             }
 1374432:                         };
 1374433:                         r2[1] = r6;
 1374434:                         r6 = r5.jsx;
 1374435:                         r5 = _closure0_slot19;
 1374436:                         r1 = {'internalFileOptions': null, 'option': null, 'accentColor': null, 'navigation': null, 'subscription': null, 'aggregateOptions': null, 'parquetOptions': null};
 1374437:                         r9 = _closure1_slot3;
 1374438:                         r1[0] = r9;
 1374439:                         r1[1] = r8;
 1374440:                         r8 = _closure1_slot5;
 1374441:                         r1[2] = r8;
 1374442:                         r8 = _closure1_slot0;
 1374443:                         r1[3] = r8;
 1374444:                         r8 = _closure1_slot6;
 1374445:                         r1[4] = r8;
 1374446:                         r8 = _closure1_slot7;
 1374447:                         r1[5] = r8;
 1374448:                         r7 = _closure1_slot8;
 1374449:                         r1[6] = r7;
 1374450:                         r0 = undefined;
~~~

### Settings and export preference getters

Pseudo-source range: 573,706–573,838

Why this window matters: Getter fallbacks for file format, naming and Parquet/aggregation preferences.

Function markers near range start: getStudies (line 573575); setStudies (line 573609); setParticipatingStudies (line 573619); setCustomerId (line 573664); setFileFormat (line 573675); setFileName (line 573686); get (line 573699); getParquetPrecision (line 573706)

~~~text
  573706:             r4 = function(a0) { // Original name: getParquetPrecision
  573707:                 _fun13822: for(var _fun13822_ip = 0; ; ) switch(_fun13822_ip) {
  573708: case 0:
  573709:                     r3 = a0;
  573710:                     r0 = null;
  573711:                     r1 = r3 == r0;
  573712:                     r2 = undefined;
  573713:                     if(r1) { _fun13822_ip = 20; continue _fun13822 }
  573714: case 14:
  573715:                     r2 = r3.parquetPrecision;
  573716: case 20:
  573717:                     if(!(r2 == r0)) { _fun13822_ip = 28; continue _fun13822 }
  573718: case 24:
  573719:                     r2 = 'Full';
  573720: case 28:
  573721:                     return r2;
  573722:                 }
  573723:             };
  573724:             r6['getParquetPrecision'] = r4;
  573725:             r4 = function(a0) { // Original name: getParquetCompression
  573726:                 _fun13823: for(var _fun13823_ip = 0; ; ) switch(_fun13823_ip) {
  573727: case 0:
  573728:                     r3 = a0;
  573729:                     r0 = null;
  573730:                     r1 = r3 == r0;
  573731:                     r2 = undefined;
  573732:                     if(r1) { _fun13823_ip = 20; continue _fun13823 }
  573733: case 14:
  573734:                     r2 = r3.parquetCompression;
  573735: case 20:
  573736:                     if(!(r2 == r0)) { _fun13823_ip = 28; continue _fun13823 }
  573737: case 24:
  573738:                     r2 = 'Balanced';
  573739: case 28:
  573740:                     return r2;
  573741:                 }
  573742:             };
  573743:             r6['getParquetCompression'] = r4;
  573744:             r4 = function(a0) { // Original name: getResampling
  573745:                 _fun13824: for(var _fun13824_ip = 0; ; ) switch(_fun13824_ip) {
  573746: case 0:
  573747:                     r3 = a0;
  573748:                     r0 = null;
  573749:                     r1 = r3 == r0;
  573750:                     r2 = undefined;
  573751:                     if(r1) { _fun13824_ip = 20; continue _fun13824 }
  573752: case 14:
  573753:                     r2 = r3.resampling;
  573754: case 20:
  573755:                     if(!(r2 == r0)) { _fun13824_ip = 28; continue _fun13824 }
  573756: case 24:
  573757:                     r2 = '1s';
  573758: case 28:
  573759:                     return r2;
  573760:                 }
  573761:             };
  573762:             r6['getResampling'] = r4;
  573763:             r4 = function(a0) { // Original name: getNumericDownsampling
  573764:                 _fun13825: for(var _fun13825_ip = 0; ; ) switch(_fun13825_ip) {
  573765: case 0:
  573766:                     r3 = a0;
  573767:                     r0 = null;
  573768:                     r1 = r3 == r0;
  573769:                     r2 = undefined;
  573770:                     if(r1) { _fun13825_ip = 20; continue _fun13825 }
  573771: case 14:
  573772:                     r2 = r3.numericDownsampling;
  573773: case 20:
  573774:                     if(!(r2 == r0)) { _fun13825_ip = 28; continue _fun13825 }
  573775: case 24:
  573776:                     r2 = 'avg';
  573777: case 28:
  573778:                     return r2;
  573779:                 }
  573780:             };
  573781:             r6['getNumericDownsampling'] = r4;
  573782:             r4 = function(a0) { // Original name: getNumericDownsamplingAbs
  573783:                 _fun13826: for(var _fun13826_ip = 0; ; ) switch(_fun13826_ip) {
  573784: case 0:
  573785:                     r3 = a0;
  573786:                     r0 = null;
  573787:                     r1 = r3 == r0;
  573788:                     r2 = undefined;
  573789:                     if(r1) { _fun13826_ip = 20; continue _fun13826 }
  573790: case 14:
  573791:                     r2 = r3.numericDownsamplingAbs;
  573792: case 20:
  573793:                     if(!(r2 == r0)) { _fun13826_ip = 28; continue _fun13826 }
  573794: case 24:
  573795:                     r2 = 'no';
  573796: case 28:
  573797:                     return r2;
  573798:                 }
  573799:             };
  573800:             r6['getNumericDownsamplingAbs'] = r4;
  573801:             r4 = function(a0) { // Original name: getCategoricalDownsampling
  573802:                 _fun13827: for(var _fun13827_ip = 0; ; ) switch(_fun13827_ip) {
  573803: case 0:
  573804:                     r3 = a0;
  573805:                     r0 = null;
  573806:                     r1 = r3 == r0;
  573807:                     r2 = undefined;
  573808:                     if(r1) { _fun13827_ip = 20; continue _fun13827 }
  573809: case 14:
  573810:                     r2 = r3.categoricalDownsampling;
  573811: case 20:
  573812:                     if(!(r2 == r0)) { _fun13827_ip = 28; continue _fun13827 }
  573813: case 24:
  573814:                     r2 = 'mode';
  573815: case 28:
  573816:                     return r2;
  573817:                 }
  573818:             };
  573819:             r6['getCategoricalDownsampling'] = r4;
  573820:             r4 = function(a0) { // Original name: getUpsampling
  573821:                 _fun13828: for(var _fun13828_ip = 0; ; ) switch(_fun13828_ip) {
  573822: case 0:
  573823:                     r3 = a0;
  573824:                     r0 = null;
  573825:                     r1 = r3 == r0;
  573826:                     r2 = undefined;
  573827:                     if(r1) { _fun13828_ip = 20; continue _fun13828 }
  573828: case 14:
  573829:                     r2 = r3.upsampling;
  573830: case 20:
  573831:                     if(!(r2 == r0)) { _fun13828_ip = 28; continue _fun13828 }
  573832: case 24:
  573833:                     r2 = 'null';
  573834: case 28:
  573835:                     return r2;
  573836:                 }
  573837:             };
  573838:             r6['getUpsampling'] = r4;
~~~

### Recording and capture preference getters

Pseudo-source range: 573,000–573,706

Why this window matters: Shared state getters/setters around recording, checkpoint, annotations and capture preferences.

Function markers near range start: setRssiThreshold (line 572890); getBluetoothScanningDuration (line 572900); setBluetoothScanningDuration (line 572919); getAccentColor (line 572929); setAccentColor (line 572951); getSensorSectionOrder (line 572961); setSensorSectionOrder (line 572980); getAnnotationPresets (line 572990)

~~~text
  573000: case 20:
  573001:                     if(!(r2 == r0)) { _fun13784_ip = 34; continue _fun13784 }
  573002: case 24:
  573003:                     r2 = ['My Annotation 1', 'My Annotation 2'];
  573004: case 34:
  573005:                     return r2;
  573006:                 }
  573007:             };
  573008:             r6['getAnnotationPresets'] = r8;
  573009:             r8 = function(a0, a1) { // Original name: setAnnotationPresets
  573010:                 r2 = {'annotationPresets': null};
  573011:                 r1 = a1;
  573012:                 r2[0] = r1;
  573013:                 r0 = undefined;
  573014:                 r1 = a0;
  573015:                 r1 = r1.bind(r0)(r2);
  573016:                 return r1;
  573017:             };
  573018:             r6['setAnnotationPresets'] = r8;
  573019:             r8 = function(a0) { // Original name: getCheckpoint
  573020:                 _fun13786: for(var _fun13786_ip = 0; ; ) switch(_fun13786_ip) {
  573021: case 0:
  573022:                     r3 = a0;
  573023:                     r0 = null;
  573024:                     r1 = r3 == r0;
  573025:                     r2 = undefined;
  573026:                     if(r1) { _fun13786_ip = 20; continue _fun13786 }
  573027: case 14:
  573028:                     r2 = r3.checkpoint;
  573029: case 20:
  573030:                     if(!(r2 == r0)) { _fun13786_ip = 26; continue _fun13786 }
  573031: case 24:
  573032:                     r2 = false;
  573033: case 26:
  573034:                     return r2;
  573035:                 }
  573036:             };
  573037:             r6['getCheckpoint'] = r8;
  573038:             r8 = function(a0, a1) { // Original name: setCheckpoint
  573039:                 r2 = {'checkpoint': null};
  573040:                 r1 = a1;
  573041:                 r2[0] = r1;
  573042:                 r0 = undefined;
  573043:                 r1 = a0;
  573044:                 r1 = r1.bind(r0)(r2);
  573045:                 return r1;
  573046:             };
  573047:             r6['setCheckpoint'] = r8;
  573048:             r12 = r9.Object;
  573049:             r11 = r12.defineProperty;
  573050:             r10 = {'enumerable': true, 'get': null};
  573051:             r8 = function() { // Original name: get, environment: r3
  573052:                 r0 = _closure0_slot65;
  573053:                 return r0;
  573054:             };
  573055:             r10[1] = r8;
  573056:             r8 = 'CHECKPOINT_HOUR_PRESETS';
  573057:             r8 = r11.bind(r12)(r6, r8, r10);
  573058:             r8 = function(a0) { // Original name: getCheckpointHours
  573059:                 _fun13788: for(var _fun13788_ip = 0; ; ) switch(_fun13788_ip) {
  573060: case 0:
  573061:                     r4 = a0;
  573062:                     r1 = null;
  573063:                     r2 = r4 == r1;
  573064:                     r3 = undefined;
  573065:                     if(r2) { _fun13788_ip = 20; continue _fun13788 }
  573066: case 14:
  573067:                     r3 = r4.checkpointHours;
  573068: case 20:
  573069:                     if(!(r3 == r1)) { _fun13788_ip = 27; continue _fun13788 }
  573070: case 24:
  573071:                     r3 = 24;
  573072: case 27:
  573073:                     return r3;
  573074:                 }
  573075:             };
  573076:             r6['getCheckpointHours'] = r8;
  573077:             r8 = function(a0, a1) { // Original name: setCheckpointHours
  573078:                 r2 = {'checkpointHours': null};
  573079:                 r1 = a1;
  573080:                 r2[0] = r1;
  573081:                 r0 = undefined;
  573082:                 r1 = a0;
  573083:                 r1 = r1.bind(r0)(r2);
  573084:                 return r1;
  573085:             };
  573086:             r6['setCheckpointHours'] = r8;
  573087:             r12 = r9.Object;
  573088:             r11 = r12.defineProperty;
  573089:             r10 = {'enumerable': true, 'get': null};
  573090:             r8 = function() { // Original name: get, environment: r3
  573091:                 r0 = _closure0_slot66;
  573092:                 return r0;
  573093:             };
  573094:             r10[1] = r8;
  573095:             r8 = 'CHECKPOINT_MODES';
  573096:             r8 = r11.bind(r12)(r6, r8, r10);
  573097:             r8 = function(a0) { // Original name: getCheckpointMode
  573098:                 _fun13790: for(var _fun13790_ip = 0; ; ) switch(_fun13790_ip) {
  573099: case 0:
  573100:                     r3 = a0;
  573101:                     r0 = null;
  573102:                     r1 = r3 == r0;
  573103:                     r2 = undefined;
  573104:                     if(r1) { _fun13790_ip = 20; continue _fun13790 }
  573105: case 14:
  573106:                     r2 = r3.checkpointMode;
  573107: case 20:
  573108:                     if(!(r2 == r0)) { _fun13790_ip = 28; continue _fun13790 }
  573109: case 24:
  573110:                     r2 = 'Relative';
  573111: case 28:
  573112:                     return r2;
  573113:                 }
  573114:             };
  573115:             r6['getCheckpointMode'] = r8;
  573116:             r8 = function(a0, a1) { // Original name: setCheckpointMode
  573117:                 r2 = {'checkpointMode': null};
  573118:                 r1 = a1;
  573119:                 r2[0] = r1;
  573120:                 r0 = undefined;
  573121:                 r1 = a0;
  573122:                 r1 = r1.bind(r0)(r2);
  573123:                 return r1;
  573124:             };
  573125:             r6['setCheckpointMode'] = r8;
  573126:             r8 = function(a0) { // Original name: getCheckpointScheduleLabel, environment: r3
  573127:                 _fun13792: for(var _fun13792_ip = 0; ; ) switch(_fun13792_ip) {
  573128: case 0:
  573129:                     r3 = a0;
  573130:                     r1 = null;
  573131:                     r2 = r3 == r1;
  573132:                     r4 = undefined;
  573133:                     if(r2) { _fun13792_ip = 20; continue _fun13792 }
  573134: case 14:
  573135:                     r4 = r3.checkpointHours;
  573136: case 20:
  573137:                     if(!(r4 == r1)) { _fun13792_ip = 27; continue _fun13792 }
  573138: case 24:
  573139:                     r4 = 24;
  573140: case 27:
  573141:                     r0 = 24;
  573142:                     if(!(r4 !== r0)) { _fun13792_ip = 137; continue _fun13792 }
  573143: case 37:
  573144:                     r0 = 12;
  573145:                     if(!(r4 !== r0)) { _fun13792_ip = 112; continue _fun13792 }
  573146: case 44:
  573147:                     r0 = 1;
  573148:                     if(!(r4 !== r0)) { _fun13792_ip = 87; continue _fun13792 }
  573149: case 51:
  573150:                     r5 = _closure0_slot36;
  573151:                     r7 = r5.i18n;
  573152:                     r6 = r7.t;
  573153:                     r5 = {'value': null};
  573154:                     r5[0] = r4;
  573155:                     r4 = 'settings.checkpoint.scheduleEvery';
  573156:                     r4 = r6.bind(r7)(r4, r5);
  573157:                     return r4;
  573158: case 87:
  573159:                     r4 = _closure0_slot36;
  573160:                     r6 = r4.i18n;
  573161:                     r5 = r6.t;
  573162:                     r4 = 'settings.checkpoint.scheduleHour';
  573163:                     r4 = r5.bind(r6)(r4);
  573164:                     return r4;
  573165: case 112:
  573166:                     r4 = _closure0_slot36;
  573167:                     r6 = r4.i18n;
  573168:                     r5 = r6.t;
  573169:                     r4 = 'settings.checkpoint.scheduleHalfDay';
  573170:                     r4 = r5.bind(r6)(r4);
  573171:                     return r4;
  573172: case 137:
  573173:                     r3 = _closure0_slot36;
  573174:                     r5 = r3.i18n;
  573175:                     r4 = r5.t;
  573176:                     r3 = 'settings.checkpoint.scheduleDay';
  573177:                     r3 = r4.bind(r5)(r3);
  573178:                     return r3;
  573179:                 }
  573180:             };
  573181:             r6['getCheckpointScheduleLabel'] = r8;
  573182:             r8 = function(a0) { // Original name: getConfirmEnding
  573183:                 _fun13793: for(var _fun13793_ip = 0; ; ) switch(_fun13793_ip) {
  573184: case 0:
  573185:                     r3 = a0;
  573186:                     r0 = null;
  573187:                     r1 = r3 == r0;
  573188:                     r2 = undefined;
  573189:                     if(r1) { _fun13793_ip = 20; continue _fun13793 }
  573190: case 14:
  573191:                     r2 = r3.confirmEnding;
  573192: case 20:
  573193:                     if(!(r2 == r0)) { _fun13793_ip = 26; continue _fun13793 }
  573194: case 24:
  573195:                     r2 = false;
  573196: case 26:
  573197:                     return r2;
  573198:                 }
  573199:             };
  573200:             r6['getConfirmEnding'] = r8;
  573201:             r8 = function(a0, a1) { // Original name: setConfirmEnding
  573202:                 r2 = {'confirmEnding': null};
  573203:                 r1 = a1;
  573204:                 r2[0] = r1;
  573205:                 r0 = undefined;
  573206:                 r1 = a0;
  573207:                 r1 = r1.bind(r0)(r2);
  573208:                 return r1;
  573209:             };
  573210:             r6['setConfirmEnding'] = r8;
  573211:             r8 = function(a0) { // Original name: getInlinePreview
  573212:                 _fun13795: for(var _fun13795_ip = 0; ; ) switch(_fun13795_ip) {
  573213: case 0:
  573214:                     r3 = a0;
  573215:                     r0 = null;
  573216:                     r1 = r3 == r0;
  573217:                     r2 = undefined;
  573218:                     if(r1) { _fun13795_ip = 20; continue _fun13795 }
  573219: case 14:
  573220:                     r2 = r3.inlinePreview;
  573221: case 20:
  573222:                     if(!(r2 == r0)) { _fun13795_ip = 26; continue _fun13795 }
  573223: case 24:
  573224:                     r2 = false;
  573225: case 26:
  573226:                     return r2;
  573227:                 }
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
  573275:                     r3 = undefined;
  573276:                     if(r2) { _fun13799_ip = 20; continue _fun13799 }
  573277: case 14:
  573278:                     r3 = r4.inlinePreviewHistory;
  573279: case 20:
  573280:                     if(!(r3 == r1)) { _fun13799_ip = 27; continue _fun13799 }
  573281: case 24:
  573282:                     r3 = 50;
  573283: case 27:
  573284:                     return r3;
  573285:                 }
  573286:             };
  573287:             r6['getInlinePreviewHistory'] = r8;
  573288:             r8 = function(a0, a1) { // Original name: setInlinePreviewHistory
  573289:                 r2 = {'inlinePreviewHistory': null};
  573290:                 r1 = a1;
  573291:                 r2[0] = r1;
  573292:                 r0 = undefined;
  573293:                 r1 = a0;
  573294:                 r1 = r1.bind(r0)(r2);
  573295:                 return r1;
  573296:             };
  573297:             r6['setInlinePreviewHistory'] = r8;
  573298:             r8 = function(a0) { // Original name: getCachedNames
  573299:                 _fun13801: for(var _fun13801_ip = 0; ; ) switch(_fun13801_ip) {
  573300: case 0:
  573301:                     r2 = a0;
  573302:                     r0 = null;
  573303:                     r1 = r2 == r0;
  573304:                     r3 = undefined;
  573305:                     if(r1) { _fun13801_ip = 20; continue _fun13801 }
  573306: case 14:
  573307:                     r3 = r2.cachedNames;
  573308: case 20:
  573309:                     if(!(r3 == r0)) { _fun13801_ip = 26; continue _fun13801 }
  573310: case 24:
  573311:                     r3 = false;
  573312: case 26:
  573313:                     if(r3) { _fun13801_ip = 35; continue _fun13801 }
  573314: case 29:
  573315:                     r3 = new Array(0);
  573316:                     return r3;
  573317: case 35:
  573318:                     r2 = r2.cachedNamesValues;
  573319:                     if(!(r2 == r0)) { _fun13801_ip = 49; continue _fun13801 }
  573320: case 45:
  573321:                     r2 = new Array(0);
  573322: case 49:
  573323:                     return r2;
  573324:                 }
  573325:             };
  573326:             r6['getCachedNames'] = r8;
  573327:             r8 = function(a0, a1) { // Original name: addCachedNamesValue
  573328:                 _fun13802: for(var _fun13802_ip = 0; ; ) switch(_fun13802_ip) {
  573329: case 0:
  573330:                     r3 = a0;
  573331:                     r4 = r3.cachedNamesValues;
  573332:                     r1 = null;
  573333:                     if(!(r4 == r1)) { _fun13802_ip = 19; continue _fun13802 }
  573334: case 15:
  573335:                     r4 = new Array(0);
  573336: case 19:
  573337:                     r2 = r4.length;
  573338:                     r0 = 20;
  573339:                     r5 = r4;
  573340:                     if(!(r2 >= r0)) { _fun13802_ip = 56; continue _fun13802 }
  573341: case 34:
  573342:                     r2 = r4.slice;
  573343:                     r6 = r4.length;
  573344:                     r0 = 19;
  573345:                     r0 = r6 - r0;
  573346:                     r5 = r2.bind(r4)(r0);
  573347: case 56:
  573348:                     r4 = a1;
  573349:                     r2 = {};
  573350:                     r9 = r2;
  573351:                     r8 = r3;
  573352:                     r3 = copyDataProperties(r10, r9);
  573353:                     r3 = new Array(1);
  573354:                     r7 = 0;
  573355:                     r9 = r3;
  573356:                     r8 = r5;
  573357:                     r0 = arraySpread(r10, r9, r8);
  573358:                     r3[0] = r4;
  573359:                     r2['cachedNamesValues'] = r3;
  573360:                     return r2;
  573361:                 }
  573362:             };
  573363:             r6['addCachedNamesValue'] = r8;
  573364:             r8 = function(a0) { // Original name: getCachedNamesEnabled
  573365:                 _fun13803: for(var _fun13803_ip = 0; ; ) switch(_fun13803_ip) {
  573366: case 0:
  573367:                     r3 = a0;
  573368:                     r0 = null;
  573369:                     r1 = r3 == r0;
  573370:                     r2 = undefined;
  573371:                     if(r1) { _fun13803_ip = 20; continue _fun13803 }
  573372: case 14:
  573373:                     r2 = r3.cachedNames;
  573374: case 20:
  573375:                     if(!(r2 == r0)) { _fun13803_ip = 26; continue _fun13803 }
  573376: case 24:
  573377:                     r2 = false;
  573378: case 26:
  573379:                     return r2;
  573380:                 }
  573381:             };
  573382:             r6['getCachedNamesEnabled'] = r8;
  573383:             r8 = function(a0, a1) { // Original name: setCachedNamesEnabled
  573384:                 r2 = {'cachedNames': null};
  573385:                 r1 = a1;
  573386:                 r2[0] = r1;
  573387:                 r0 = undefined;
  573388:                 r1 = a0;
  573389:                 r1 = r1.bind(r0)(r2);
  573390:                 return r1;
  573391:             };
  573392:             r6['setCachedNamesEnabled'] = r8;
  573393:             r8 = function(a0) { // Original name: getWhatsNewVersion
  573394:                 _fun13805: for(var _fun13805_ip = 0; ; ) switch(_fun13805_ip) {
  573395: case 0:
  573396:                     r4 = a0;
  573397:                     r1 = null;
  573398:                     r2 = r4 == r1;
  573399:                     r3 = undefined;
  573400:                     if(r2) { _fun13805_ip = 20; continue _fun13805 }
  573401: case 14:
  573402:                     r3 = r4.whatsNewVersion;
  573403: case 20:
  573404:                     if(!(r3 == r1)) { _fun13805_ip = 26; continue _fun13805 }
  573405: case 24:
  573406:                     r3 = 0;
  573407: case 26:
  573408:                     return r3;
  573409:                 }
  573410:             };
  573411:             r6['getWhatsNewVersion'] = r8;
  573412:             r8 = function(a0, a1) { // Original name: setWhatsNewVersion
  573413:                 r2 = {'whatsNewVersion': null};
  573414:                 r1 = a1;
  573415:                 r2[0] = r1;
  573416:                 r0 = undefined;
  573417:                 r1 = a0;
  573418:                 r1 = r1.bind(r0)(r2);
  573419:                 return r1;
  573420:             };
  573421:             r6['setWhatsNewVersion'] = r8;
  573422:             r8 = function(a0) { // Original name: getSubscription
  573423:                 _fun13807: for(var _fun13807_ip = 0; ; ) switch(_fun13807_ip) {
  573424: case 0:
  573425:                     r2 = a0;
  573426:                     r0 = null;
  573427:                     r0 = r2 == r0;
  573428:                     r1 = undefined;
  573429:                     if(r0) { _fun13807_ip = 20; continue _fun13807 }
  573430: case 14:
  573431:                     r1 = r2.subscription;
  573432: case 20:
  573433:                     return r1;
  573434:                 }
  573435:             };
  573436:             r6['getSubscription'] = r8;
  573437:             r8 = function(a0) { // Original name: isPaidSubscriber
  573438:                 _fun13808: for(var _fun13808_ip = 0; ; ) switch(_fun13808_ip) {
  573439: case 0:
  573440:                     r2 = a0;
  573441:                     r0 = null;
  573442:                     r1 = r2 == r0;
  573443:                     r3 = undefined;
  573444:                     if(r1) { _fun13808_ip = 20; continue _fun13808 }
  573445: case 14:
  573446:                     r3 = r2.subscription;
  573447: case 20:
  573448:                     r0 = r3 != r0;
  573449:                     if(!r0) { _fun13808_ip = 35; continue _fun13808 }
  573450: case 27:
  573451:                     r2 = 'free';
  573452:                     r0 = r3 !== r2;
  573453: case 35:
  573454:                     return r0;
  573455:                 }
  573456:             };
  573457:             r6['isPaidSubscriber'] = r8;
  573458:             r8 = function(a0, a1) { // Original name: setSubscription, environment: r3
  573459:                 _fun13809: for(var _fun13809_ip = 0; ; ) switch(_fun13809_ip) {
  573460: case 0:
  573461:                     r3 = a0;
  573462:                     r2 = a1;
  573463:                     r1 = r3.subscription;
  573464:                     r0 = null;
  573465:                     if(!(r1 != r0)) { _fun13809_ip = 173; continue _fun13809 }
  573466: case 21:
  573467:                     if(!(r2 == r0)) { _fun13809_ip = 173; continue _fun13809 }
  573468: case 28:
  573469:                     r1 = _closure0_slot35;
  573470:                     r7 = r1.Alert;
  573471:                     r6 = r7.alert;
  573472:                     r10 = _closure0_slot36;
  573473:                     r5 = r10.i18n;
  573474:                     r4 = r5.t;
  573475:                     r1 = 'stateAlerts.feedback';
  573476:                     r5 = r4.bind(r5)(r1);
  573477:                     r8 = r10.i18n;
  573478:                     r4 = r8.t;
  573479:                     r1 = 'stateAlerts.feedbackMessage';
  573480:                     r4 = r4.bind(r8)(r1);
  573481:                     r8 = {'text': null, 'style': 'cancel'};
  573482:                     r12 = r10.i18n;
  573483:                     r11 = r12.t;
  573484:                     r1 = 'stateAlerts.noThanks';
  573485:                     r1 = r11.bind(r12)(r1);
  573486:                     r8[0] = r1;
  573487:                     r1 = new Array(2);
  573488:                     r1[0] = r8;
  573489:                     r8 = {'text': null, 'onPress': null};
  573490:                     r12 = r10.i18n;
  573491:                     r11 = r12.t;
  573492:                     r10 = 'stateAlerts.provideFeedback';
  573493:                     r10 = r11.bind(r12)(r10);
  573494:                     r8[0] = r10;
  573495:                     r9 = function() { // Original name: onPress, environment: r9
  573496:                         r3 = _closure0_slot3;
  573497:                         r2 = r3.openBrowserAsync;
  573498:                         r1 = 'https://www.tszheichoi.com/sensor-logger-unsubscribe-feedback';
  573499:                         r1 = r2.bind(r3)(r1);
  573500:                         r0 = undefined;
  573501:                         return r0;
  573502:                     };
  573503:                     r8[1] = r9;
  573504:                     r1[1] = r8;
  573505:                     r1 = r6.bind(r7)(r5, r4, r1);
  573506: case 173:
  573507:                     r1 = {};
  573508:                     r15 = r1;
  573509:                     r14 = r3;
  573510:                     r3 = copyDataProperties(r16, r15);
  573511:                     r1['subscription'] = r2;
  573512:                     return r1;
  573513:                 }
  573514:             };
  573515:             r6['setSubscription'] = r8;
  573516:             r8 = function(a0) { // Original name: getPrevConfig
  573517:                 _fun13810: for(var _fun13810_ip = 0; ; ) switch(_fun13810_ip) {
  573518: case 0:
  573519:                     r2 = a0;
  573520:                     r0 = null;
  573521:                     r0 = r2 == r0;
  573522:                     r1 = undefined;
  573523:                     if(r0) { _fun13810_ip = 20; continue _fun13810 }
  573524: case 14:
  573525:                     r1 = r2.prevConfig;
  573526: case 20:
  573527:                     return r1;
  573528:                 }
  573529:             };
  573530:             r6['getPrevConfig'] = r8;
  573531:             r8 = function(a0, a1) { // Original name: setPrevConfig
  573532:                 r0 = {};
  573533:                 r2 = a0;
  573534:                 r3 = r0;
  573535:                 r1 = copyDataProperties(r4, r3);
  573536:                 r1 = a1;
  573537:                 r0['prevConfig'] = r1;
  573538:                 return r0;
  573539:             };
  573540:             r6['setPrevConfig'] = r8;
  573541:             r8 = function(a0) { // Original name: getCustomerId
  573542:                 _fun13812: for(var _fun13812_ip = 0; ; ) switch(_fun13812_ip) {
  573543: case 0:
  573544:                     r2 = a0;
  573545:                     r0 = null;
  573546:                     r0 = r2 == r0;
  573547:                     r1 = undefined;
  573548:                     if(r0) { _fun13812_ip = 20; continue _fun13812 }
  573549: case 14:
  573550:                     r1 = r2.customerId;
  573551: case 20:
  573552:                     return r1;
  573553:                 }
  573554:             };
  573555:             r6['getCustomerId'] = r8;
  573556:             r8 = function(a0) { // Original name: getStudyStorage
  573557:                 _fun13813: for(var _fun13813_ip = 0; ; ) switch(_fun13813_ip) {
  573558: case 0:
  573559:                     r3 = a0;
  573560:                     r0 = null;
  573561:                     r1 = r3 == r0;
  573562:                     r2 = undefined;
  573563:                     if(r1) { _fun13813_ip = 20; continue _fun13813 }
  573564: case 14:
  573565:                     r2 = r3.storage;
  573566: case 20:
  573567:                     if(!(r2 == r0)) { _fun13813_ip = 30; continue _fun13813 }
  573568: case 24:
  573569:                     r2 = {'used': 0, 'limit': 0};
  573570: case 30:
  573571:                     return r2;
  573572:                 }
  573573:             };
  573574:             r6['getStudyStorage'] = r8;
  573575:             r8 = function(a0) { // Original name: getStudies
  573576:                 _fun13814: for(var _fun13814_ip = 0; ; ) switch(_fun13814_ip) {
  573577: case 0:
  573578:                     r4 = a0;
  573579:                     r2 = r4.studies;
  573580:                     r0 = null;
  573581:                     r1 = r2 == r0;
  573582:                     r5 = undefined;
  573583:                     if(r1) { _fun13814_ip = 26; continue _fun13814 }
  573584: case 20:
  573585:                     r5 = r2.ownedStudies;
  573586: case 26:
  573587:                     if(!(r5 == r0)) { _fun13814_ip = 34; continue _fun13814 }
  573588: case 30:
  573589:                     r5 = new Array(0);
  573590: case 34:
  573591:                     r2 = {'ownedStudies': null, 'participatingStudies': null};
  573592:                     r2[0] = r5;
  573593:                     r4 = r4.studies;
  573594:                     r1 = r4 == r0;
  573595:                     r3 = undefined;
  573596:                     if(r1) { _fun13814_ip = 65; continue _fun13814 }
  573597: case 59:
  573598:                     r3 = r4.participatingStudies;
  573599: case 65:
  573600:                     if(!(r3 == r0)) { _fun13814_ip = 73; continue _fun13814 }
  573601: case 69:
  573602:                     r3 = new Array(0);
  573603: case 73:
  573604:                     r2[1] = r3;
  573605:                     return r2;
  573606:                 }
  573607:             };
  573608:             r6['getStudies'] = r8;
  573609:             r8 = function(a0, a1) { // Original name: setStudies
  573610:                 r0 = {};
  573611:                 r2 = a0;
  573612:                 r3 = r0;
  573613:                 r1 = copyDataProperties(r4, r3);
  573614:                 r1 = a1;
  573615:                 r0['studies'] = r1;
  573616:                 return r0;
  573617:             };
  573618:             r6['setStudies'] = r8;
  573619:             r8 = function(a0, a1) { // Original name: setParticipatingStudies
  573620:                 _fun13816: for(var _fun13816_ip = 0; ; ) switch(_fun13816_ip) {
  573621: case 0:
  573622:                     r3 = a0;
  573623:                     r2 = {};
  573624:                     r8 = r2;
  573625:                     r7 = r3;
  573626:                     r4 = copyDataProperties(r9, r8);
  573627:                     r5 = r3.studies;
  573628:                     r0 = null;
  573629:                     r1 = r5 == r0;
  573630:                     r4 = undefined;
  573631:                     if(r1) { _fun13816_ip = 38; continue _fun13816 }
  573632: case 32:
  573633:                     r4 = r5.ownedStudies;
  573634: case 38:
  573635:                     if(!(r4 == r0)) { _fun13816_ip = 46; continue _fun13816 }
  573636: case 42:
  573637:                     r4 = new Array(0);
  573638: case 46:
  573639:                     r5 = {'ownedStudies': null, 'participatingStudies': null};
  573640:                     r5[0] = r4;
  573641:                     r3 = r3.studies;
  573642:                     r1 = r3 == r0;
  573643:                     r6 = undefined;
  573644:                     if(r1) { _fun13816_ip = 77; continue _fun13816 }
  573645: case 71:
  573646:                     r6 = r3.participatingStudies;
  573647: case 77:
  573648:                     if(!(r6 == r0)) { _fun13816_ip = 85; continue _fun13816 }
  573649: case 81:
  573650:                     r6 = new Array(0);
  573651: case 85:
  573652:                     r4 = a1;
  573653:                     r3 = {};
  573654:                     r5[1] = r6;
  573655:                     r8 = r3;
  573656:                     r7 = r5;
  573657:                     r5 = copyDataProperties(r9, r8);
  573658:                     r3['participatingStudies'] = r4;
  573659:                     r2['studies'] = r3;
  573660:                     return r2;
  573661:                 }
  573662:             };
  573663:             r6['setParticipatingStudies'] = r8;
  573664:             r8 = function(a0, a1) { // Original name: setCustomerId
  573665:                 r0 = {};
  573666:                 r2 = a0;
  573667:                 r3 = r0;
  573668:                 r1 = copyDataProperties(r4, r3);
  573669:                 r1 = a1;
  573670:                 r0['customerId'] = r1;
  573671:                 return r0;
  573672:             };
  573673:             r6['setCustomerId'] = r8;
  573674:             r6['getFileFormat'] = r7;
  573675:             r7 = function(a0, a1) { // Original name: setFileFormat
  573676:                 r0 = {};
  573677:                 r2 = a0;
  573678:                 r3 = r0;
  573679:                 r1 = copyDataProperties(r4, r3);
  573680:                 r1 = a1;
  573681:                 r0['fileFormat'] = r1;
  573682:                 return r0;
  573683:             };
  573684:             r6['setFileFormat'] = r7;
  573685:             r6['getFileName'] = r4;
  573686:             r4 = function(a0, a1) { // Original name: setFileName
  573687:                 r0 = {};
  573688:                 r2 = a0;
  573689:                 r3 = r0;
  573690:                 r1 = copyDataProperties(r4, r3);
  573691:                 r1 = a1;
  573692:                 r0['fileName'] = r1;
  573693:                 return r0;
  573694:             };
  573695:             r6['setFileName'] = r4;
  573696:             r10 = r9.Object;
  573697:             r8 = r10.defineProperty;
  573698:             r7 = {'enumerable': true, 'get': null};
  573699:             r4 = function() { // Original name: get, environment: r3
  573700:                 r0 = _closure0_slot69;
  573701:                 return r0;
  573702:             };
  573703:             r7[1] = r4;
  573704:             r4 = 'PARQUET_FORMAT';
  573705:             r4 = r8.bind(r10)(r6, r4, r7);
  573706:             r4 = function(a0) { // Original name: getParquetPrecision
~~~

## 2. Setter-reference census

This index locates exact state setter references in the full 1.72 pseudo-source. A reference does not by itself prove an immediate runtime side effect; read its caller and state-provider implementation. Zero exact hits for a candidate label do not mean the control is absent: several labels route through a differently named setter or a child-screen draft save. See [Settings control setter-alias closure](SETTINGS_CONTROL_ALIAS_CLOSURE_1.72.md) for verified alias mappings and draft-based export settings.

### setSensorSpeed

Source-line hits: 10

#### Source line 570529

Nearby function markers: getAllSensorSpeeds (line 570379); getSensorUnits (line 570419); setSensorEnabled (line 570441); setSensorSpeed (line 570529)

~~~text
  570524: case 273:
  570525:                     return r2;
  570526:                 }
  570527:             };
  570528:             r6['setSensorEnabled'] = r11;
  570529:             r11 = function(a0, a1, a2) { // Original name: setSensorSpeed
  570530:                 r1 = a0;
  570531:                 var _closure0_slot0 = r1;
  570532:                 r3 = a1;
  570533:                 r1 = a2;
  570534:                 var _closure0_slot1 = r1;
  570535:                 r2 = r3.forEach;
  570536:                 r1 = function(a0) { // Environment: r0
  570537:                     r5 = a0;
  570538:                     r7 = _closure0_slot0;
  570539:                     r6 = _closure0_slot1;
~~~

#### Source line 570561

Nearby function markers: getAllSensorSpeeds (line 570379); getSensorUnits (line 570419); setSensorEnabled (line 570441); setSensorSpeed (line 570529)

~~~text
  570556:                 };
  570557:                 r1 = r2.bind(r3)(r1);
  570558:                 r0 = _closure0_slot0;
  570559:                 return r0;
  570560:             };
  570561:             r6['setSensorSpeed'] = r11;
  570562:             r11 = function(a0) { // Original name: getStoryRecordings
  570563:                 _fun13685: for(var _fun13685_ip = 0; ; ) switch(_fun13685_ip) {
  570564: case 0:
  570565:                     r1 = a0;
  570566:                     r1 = r1.storyRecordings;
  570567:                     r0 = null;
  570568:                     if(!(r1 == r0)) { _fun13685_ip = 19; continue _fun13685 }
  570569: case 15:
  570570:                     r1 = new Array(0);
  570571: case 19:
~~~

#### Source line 1176474

Nearby function markers: renderItem (line 1176237); onPress (line 1176313); onPress (line 1176340); keyExtractor (line 1176391); onDragEnd (line 1176397); SamplingFrequencyView (line 1176428); setValue (line 1176465)

~~~text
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
~~~

#### Source line 1176482

Nearby function markers: renderItem (line 1176237); onPress (line 1176313); onPress (line 1176340); keyExtractor (line 1176391); onDragEnd (line 1176397); SamplingFrequencyView (line 1176428); setValue (line 1176465)

~~~text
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
~~~

#### Source line 1176520

Nearby function markers: onPress (line 1176313); onPress (line 1176340); keyExtractor (line 1176391); onDragEnd (line 1176397); SamplingFrequencyView (line 1176428); setValue (line 1176465); setValue (line 1176513)

~~~text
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
~~~

#### Source line 1176551

Nearby function markers: onPress (line 1176313); onPress (line 1176340); keyExtractor (line 1176391); onDragEnd (line 1176397); SamplingFrequencyView (line 1176428); setValue (line 1176465); setValue (line 1176513); setValue (line 1176544)

~~~text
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
~~~

#### Source line 1176582

Nearby function markers: onPress (line 1176340); keyExtractor (line 1176391); onDragEnd (line 1176397); SamplingFrequencyView (line 1176428); setValue (line 1176465); setValue (line 1176513); setValue (line 1176544); setValue (line 1176575)

~~~text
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
~~~

#### Source line 1176634

Nearby function markers: keyExtractor (line 1176391); onDragEnd (line 1176397); SamplingFrequencyView (line 1176428); setValue (line 1176465); setValue (line 1176513); setValue (line 1176544); setValue (line 1176575); setValue (line 1176627)

~~~text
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
~~~

#### Source line 1184349

Nearby function markers: setValue (line 1184141); setValue (line 1184216); setValue (line 1184296); setValue (line 1184342)

~~~text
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
~~~

#### Source line 1184374

Nearby function markers: setValue (line 1184141); setValue (line 1184216); setValue (line 1184296); setValue (line 1184342)

~~~text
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
~~~

### setCoordinatesCloaking

Source-line hits: 3

#### Source line 572718

Nearby function markers: onPress (line 572523); enableFusionRequirements (line 572576); confirmEnableFusionRequirements (line 572601); onPress (line 572681); setCoordinatesCloaking (line 572718)

~~~text
  572713:                     r4 = r4.bind(r1)();
  572714:                     return r1;
  572715:                 }
  572716:             };
  572717:             r6['confirmEnableFusionRequirements'] = r8;
  572718:             r8 = function(a0, a1) { // Original name: setCoordinatesCloaking
  572719:                 r2 = {'coordinatesCloaking': null};
  572720:                 r1 = a1;
  572721:                 r2[0] = r1;
  572722:                 r0 = undefined;
  572723:                 r1 = a0;
  572724:                 r1 = r1.bind(r0)(r2);
  572725:                 return r1;
  572726:             };
  572727:             r6['setCoordinatesCloaking'] = r8;
  572728:             r8 = function(a0) { // Original name: getLocationNavigation
~~~

#### Source line 572727

Nearby function markers: onPress (line 572523); enableFusionRequirements (line 572576); confirmEnableFusionRequirements (line 572601); onPress (line 572681); setCoordinatesCloaking (line 572718)

~~~text
  572722:                 r0 = undefined;
  572723:                 r1 = a0;
  572724:                 r1 = r1.bind(r0)(r2);
  572725:                 return r1;
  572726:             };
  572727:             r6['setCoordinatesCloaking'] = r8;
  572728:             r8 = function(a0) { // Original name: getLocationNavigation
  572729:                 _fun13769: for(var _fun13769_ip = 0; ; ) switch(_fun13769_ip) {
  572730: case 0:
  572731:                     r3 = a0;
  572732:                     r0 = null;
  572733:                     r1 = r3 == r0;
  572734:                     r2 = undefined;
  572735:                     if(r1) { _fun13769_ip = 20; continue _fun13769 }
  572736: case 14:
  572737:                     r2 = r3.locationNavigation;
~~~

#### Source line 1184255

Nearby function markers: setValue (line 1184015); setValue (line 1184090); setValue (line 1184141); setValue (line 1184216)

~~~text
 1184250:                         r2 = {'coordinatesCloaking': null};
 1184251:                         r2[0] = r6;
 1184252:                         r0 = undefined;
 1184253:                         r9 = function() { // Environment: r1
 1184254:                             r1 = _closure0_slot26;
 1184255:                             r3 = r1.setCoordinatesCloaking;
 1184256:                             r2 = _closure1_slot5;
 1184257:                             r1 = _closure2_slot0;
 1184258:                             r0 = undefined;
 1184259:                             r1 = r3.bind(r0)(r2, r1);
 1184260:                             return r1;
 1184261:                         };
 1184262:                         r13 = undefined;
 1184263:                         r10 = r2;
 1184264:                         r1 = r14[r5](r13, r12, r11, r10, r9);
 1184265:                         return r0;
~~~

### setLocationPrewarm

Source-line hits: 3

#### Source line 572776

Nearby function markers: enableFusionRequirements (line 572576); confirmEnableFusionRequirements (line 572601); onPress (line 572681); setCoordinatesCloaking (line 572718); getLocationNavigation (line 572728); setLocationNavigation (line 572747); getLocationPrewarm (line 572757); setLocationPrewarm (line 572776)

~~~text
  572771: case 26:
  572772:                     return r2;
  572773:                 }
  572774:             };
  572775:             r6['getLocationPrewarm'] = r8;
  572776:             r8 = function(a0, a1) { // Original name: setLocationPrewarm
  572777:                 r2 = {'locationPrewarm': null};
  572778:                 r1 = a1;
  572779:                 r2[0] = r1;
  572780:                 r0 = undefined;
  572781:                 r1 = a0;
  572782:                 r1 = r1.bind(r0)(r2);
  572783:                 return r1;
  572784:             };
  572785:             r6['setLocationPrewarm'] = r8;
  572786:             r8 = function(a0) { // Original name: getUnlockedFeatureFlags
~~~

#### Source line 572785

Nearby function markers: enableFusionRequirements (line 572576); confirmEnableFusionRequirements (line 572601); onPress (line 572681); setCoordinatesCloaking (line 572718); getLocationNavigation (line 572728); setLocationNavigation (line 572747); getLocationPrewarm (line 572757); setLocationPrewarm (line 572776)

~~~text
  572780:                 r0 = undefined;
  572781:                 r1 = a0;
  572782:                 r1 = r1.bind(r0)(r2);
  572783:                 return r1;
  572784:             };
  572785:             r6['setLocationPrewarm'] = r8;
  572786:             r8 = function(a0) { // Original name: getUnlockedFeatureFlags
  572787:                 _fun13773: for(var _fun13773_ip = 0; ; ) switch(_fun13773_ip) {
  572788: case 0:
  572789:                     r3 = a0;
  572790:                     r0 = null;
  572791:                     r1 = r3 == r0;
  572792:                     r2 = undefined;
  572793:                     if(r1) { _fun13773_ip = 20; continue _fun13773 }
  572794: case 14:
  572795:                     r2 = r3.unlockedFeatureFlags;
~~~

#### Source line 1184298

Nearby function markers: setValue (line 1184090); setValue (line 1184141); setValue (line 1184216); setValue (line 1184296)

~~~text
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
~~~

### setRssiThreshold

Source-line hits: 4

#### Source line 572890

Nearby function markers: setLocationNavigation (line 572747); getLocationPrewarm (line 572757); setLocationPrewarm (line 572776); getUnlockedFeatureFlags (line 572786); isFeatureFlagUnlocked (line 572805); unlockFeatureFlag (line 572830); getRssiThreshold (line 572871); setRssiThreshold (line 572890)

~~~text
  572885: case 28:
  572886:                     return r2;
  572887:                 }
  572888:             };
  572889:             r6['getRssiThreshold'] = r8;
  572890:             r8 = function(a0, a1) { // Original name: setRssiThreshold
  572891:                 r2 = {'rssiThreshold': null};
  572892:                 r1 = a1;
  572893:                 r2[0] = r1;
  572894:                 r0 = undefined;
  572895:                 r1 = a0;
  572896:                 r1 = r1.bind(r0)(r2);
  572897:                 return r1;
  572898:             };
  572899:             r6['setRssiThreshold'] = r8;
  572900:             r8 = function(a0) { // Original name: getBluetoothScanningDuration
~~~

#### Source line 572899

Nearby function markers: setLocationNavigation (line 572747); getLocationPrewarm (line 572757); setLocationPrewarm (line 572776); getUnlockedFeatureFlags (line 572786); isFeatureFlagUnlocked (line 572805); unlockFeatureFlag (line 572830); getRssiThreshold (line 572871); setRssiThreshold (line 572890)

~~~text
  572894:                 r0 = undefined;
  572895:                 r1 = a0;
  572896:                 r1 = r1.bind(r0)(r2);
  572897:                 return r1;
  572898:             };
  572899:             r6['setRssiThreshold'] = r8;
  572900:             r8 = function(a0) { // Original name: getBluetoothScanningDuration
  572901:                 _fun13778: for(var _fun13778_ip = 0; ; ) switch(_fun13778_ip) {
  572902: case 0:
  572903:                     r3 = a0;
  572904:                     r0 = null;
  572905:                     r1 = r3 == r0;
  572906:                     r2 = undefined;
  572907:                     if(r1) { _fun13778_ip = 20; continue _fun13778 }
  572908: case 14:
  572909:                     r2 = r3.bluetoothScanningDuration;
~~~

#### Source line 1184017

Nearby function markers: setValue (line 1183978); setValue (line 1184015)

~~~text
 1184012:                     r64 = r64.bind(r66)();
 1184013:                     r64 = r64[r67];
 1184014:                     r38[3] = r64;
 1184015:                     r64 = function(a0) { // Original name: setValue, environment: r12
 1184016:                         r2 = _closure0_slot26;
 1184017:                         r6 = r2.setRssiThreshold;
 1184018:                         r5 = _closure1_slot5;
 1184019:                         r7 = {};
 1184020:                         r2 = _closure0_slot36;
 1184021:                         r9 = r2.i18n;
 1184022:                         r8 = r9.t;
 1184023:                         r4 = 'settings.bluetooth.rssiNoLimit';
 1184024:                         r8 = r8.bind(r9)(r4);
 1184025:                         r4 = 'No Limit';
 1184026:                         r7[8] = r4;
 1184027:                         r9 = r2.i18n;
~~~

#### Source line 1184053

Nearby function markers: setValue (line 1183978); setValue (line 1184015)

~~~text
 1184048:                         r6 = r7.t;
 1184049:                         r2 = 'settings.bluetooth.rssiThreshold';
 1184050:                         r10 = r6.bind(r7)(r2);
 1184051:                         r11 = function() { // Environment: r1
 1184052:                             r1 = _closure0_slot26;
 1184053:                             r2 = r1.setRssiThreshold;
 1184054:                             r1 = _closure1_slot5;
 1184055:                             r0 = undefined;
 1184056:                             r1 = r2.bind(r0)(r1, r0);
 1184057:                             return r1;
 1184058:                         };
 1184059:                         r14 = undefined;
 1184060:                         r13 = r4;
 1184061:                         r1 = r15[r5](r14, r13, r12, r11, r10);
 1184062:                         return r0;
 1184063:                     };
~~~

### setMicrophoneQuality

Source-line hits: 0

### setSensorEnabled

Source-line hits: 19

#### Source line 570441

Nearby function markers: StateProvider (line 570220); getAllSensorSpeeds (line 570379); getSensorUnits (line 570419); setSensorEnabled (line 570441)

~~~text
  570436: case 38:
  570437:                     return r3;
  570438:                 }
  570439:             };
  570440:             r6['getSensorUnits'] = r11;
  570441:             r11 = function(a0, a1, a2) { // Original name: setSensorEnabled, environment: r3
  570442:                 _fun13683: for(var _fun13683_ip = 0; ; ) switch(_fun13683_ip) {
  570443: case 0:
  570444:                     r8 = a0;
  570445:                     r7 = a1;
  570446:                     r2 = a2;
  570447:                     r4 = r7.startsWith;
  570448:                     r3 = 'bluetooth-';
  570449:                     r3 = r4.bind(r7)(r3);
  570450:                     if(r3) { _fun13683_ip = 83; continue _fun13683 }
  570451: case 26:
~~~

#### Source line 570528

Nearby function markers: getAllSensorSpeeds (line 570379); getSensorUnits (line 570419); setSensorEnabled (line 570441)

~~~text
  570523:                     r2 = r3;
  570524: case 273:
  570525:                     return r2;
  570526:                 }
  570527:             };
  570528:             r6['setSensorEnabled'] = r11;
  570529:             r11 = function(a0, a1, a2) { // Original name: setSensorSpeed
  570530:                 r1 = a0;
  570531:                 var _closure0_slot0 = r1;
  570532:                 r3 = a1;
  570533:                 r1 = a2;
  570534:                 var _closure0_slot1 = r1;
  570535:                 r2 = r3.forEach;
  570536:                 r1 = function(a0) { // Environment: r0
  570537:                     r5 = a0;
  570538:                     r7 = _closure0_slot0;
~~~

#### Source line 1165999

Nearby function markers: SensorItem (line 1165993)

~~~text
 1165994:                 _fun18625: for(var _fun18625_ip = 0; ; ) switch(_fun18625_ip) {
 1165995: case 0:
 1165996:                     r2 = a0;
 1165997:                     r3 = r2.item;
 1165998:                     r13 = r2.isSensorEnabled;
 1165999:                     r4 = r2.setSensorEnabled;
 1166000:                     var _closure1_slot0 = r4;
 1166001:                     r16 = r2.accentColor;
 1166002:                     r2 = r2.asterisk;
 1166003:                     r22 = r3.title;
 1166004:                     r20 = r3.icon;
 1166005:                     r10 = _closure0_slot19;
 1166006:                     r4 = r10.jsx;
 1166007:                     r9 = _closure0_slot4;
 1166008:                     r3 = r9.View;
 1166009:                     r7 = r10.jsxs;
~~~

#### Source line 1168317

Nearby function markers: setSelected (line 1168130); onPress (line 1168180)

~~~text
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
~~~

#### Source line 1168332

Nearby function markers: setSelected (line 1168130); onPress (line 1168180); setSensorEnabled (line 1168332)

~~~text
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
~~~

#### Source line 1168349

Nearby function markers: setSelected (line 1168130); onPress (line 1168180); setSensorEnabled (line 1168332)

~~~text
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
~~~

#### Source line 1168377

Nearby function markers: setSelected (line 1168130); onPress (line 1168180); setSensorEnabled (line 1168332)

~~~text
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
~~~

#### Source line 1168396

Nearby function markers: onPress (line 1168180); setSensorEnabled (line 1168332)

~~~text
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
~~~

#### Source line 1168404

Nearby function markers: onPress (line 1168180); setSensorEnabled (line 1168332)

~~~text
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
~~~

#### Source line 1435497

Nearby function markers: SignalStrengths (line 1435263); BluetoothStatus (line 1435312); ItemInternalRightElements (line 1435486)

~~~text
 1435492:                     r25 = r7.title;
 1435493:                     var _closure1_slot1 = r25;
 1435494:                     r6 = r7.navigation;
 1435495:                     var _closure1_slot2 = r6;
 1435496:                     r26 = r7.isSensorEnabled;
 1435497:                     r6 = r7.setSensorEnabled;
 1435498:                     var _closure1_slot3 = r6;
 1435499:                     r14 = r7.isRecording;
 1435500:                     r34 = r7.hasPermission;
 1435501:                     var _closure1_slot4 = r34;
 1435502:                     r6 = r7.requestPermission;
 1435503:                     var _closure1_slot5 = r6;
 1435504:                     r23 = r7.accentColor;
 1435505:                     r30 = r7.propText;
 1435506:                     r6 = r7.isInStudy;
 1435507:                     var _closure1_slot6 = r6;
~~~

#### Source line 1450947

Nearby function markers: onLayout (line 1450733); onPress (line 1450771); keyExtractor (line 1450892); renderItem (line 1450898)

~~~text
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
~~~

#### Source line 1450969

Nearby function markers: onLayout (line 1450733); onPress (line 1450771); keyExtractor (line 1450892); renderItem (line 1450898); setSensorEnabled (line 1450969)

~~~text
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
~~~

#### Source line 1451101

Nearby function markers: keyExtractor (line 1450892); renderItem (line 1450898); setSensorEnabled (line 1450969)

~~~text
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
~~~

#### Source line 1451203

Nearby function markers: setSensorEnabled (line 1450969); onPress (line 1451158); onPress (line 1451171)

~~~text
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
~~~

#### Source line 1451230

Nearby function markers: onPress (line 1451158); onPress (line 1451171)

~~~text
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
~~~

#### Source line 1451249

Nearby function markers: onPress (line 1451158); onPress (line 1451171)

~~~text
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
~~~

#### Source line 1451257

Nearby function markers: onPress (line 1451158); onPress (line 1451171)

~~~text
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
~~~

#### Source line 1453666

Nearby function markers: ItemInternal (line 1453659)

~~~text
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
~~~

#### Source line 1454160

Nearby function markers: No nearby Original name marker found in the preceding 250 pseudo-source lines.

~~~text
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
~~~

### setCameraFacing

Source-line hits: 0

### setFlash

Source-line hits: 4

#### Source line 571786

Nearby function markers: getIntervalTone (line 571680); setIntervalTone (line 571699); getIntervalToneSeconds (line 571709); setIntervalToneSeconds (line 571728); getIntervalToneType (line 571738); setIntervalToneType (line 571757); getFlash (line 571767); setFlash (line 571786)

~~~text
  571781: case 28:
  571782:                     return r2;
  571783:                 }
  571784:             };
  571785:             r6['getFlash'] = r11;
  571786:             r11 = function(a0, a1) { // Original name: setFlash
  571787:                 r2 = {'flash': null};
  571788:                 r1 = a1;
  571789:                 r2[0] = r1;
  571790:                 r0 = undefined;
  571791:                 r1 = a0;
  571792:                 r1 = r1.bind(r0)(r2);
  571793:                 return r1;
  571794:             };
  571795:             r6['setFlash'] = r11;
  571796:             r11 = function(a0) { // Original name: getImageQuality
~~~

#### Source line 571795

Nearby function markers: getIntervalTone (line 571680); setIntervalTone (line 571699); getIntervalToneSeconds (line 571709); setIntervalToneSeconds (line 571728); getIntervalToneType (line 571738); setIntervalToneType (line 571757); getFlash (line 571767); setFlash (line 571786)

~~~text
  571790:                 r0 = undefined;
  571791:                 r1 = a0;
  571792:                 r1 = r1.bind(r0)(r2);
  571793:                 return r1;
  571794:             };
  571795:             r6['setFlash'] = r11;
  571796:             r11 = function(a0) { // Original name: getImageQuality
  571797:                 _fun13741: for(var _fun13741_ip = 0; ; ) switch(_fun13741_ip) {
  571798: case 0:
  571799:                     r3 = a0;
  571800:                     r0 = null;
  571801:                     r1 = r3 == r0;
  571802:                     r2 = undefined;
  571803:                     if(r1) { _fun13741_ip = 20; continue _fun13741 }
  571804: case 14:
  571805:                     r2 = r3.imageQuality;
~~~

#### Source line 1184490

Nearby function markers: setValue (line 1184296); setValue (line 1184342); setValue (line 1184442); setValue (line 1184488)

~~~text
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
~~~

#### Source line 1184526

Nearby function markers: setValue (line 1184296); setValue (line 1184342); setValue (line 1184442); setValue (line 1184488)

~~~text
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
~~~

### setImageQuality

Source-line hits: 4

#### Source line 571815

Nearby function markers: getIntervalToneSeconds (line 571709); setIntervalToneSeconds (line 571728); getIntervalToneType (line 571738); setIntervalToneType (line 571757); getFlash (line 571767); setFlash (line 571786); getImageQuality (line 571796); setImageQuality (line 571815)

~~~text
  571810: case 28:
  571811:                     return r2;
  571812:                 }
  571813:             };
  571814:             r6['getImageQuality'] = r11;
  571815:             r11 = function(a0, a1) { // Original name: setImageQuality
  571816:                 r2 = {'imageQuality': null};
  571817:                 r1 = a1;
  571818:                 r2[0] = r1;
  571819:                 r0 = undefined;
  571820:                 r1 = a0;
  571821:                 r1 = r1.bind(r0)(r2);
  571822:                 return r1;
  571823:             };
  571824:             r6['setImageQuality'] = r11;
  571825:             r11 = function(a0) { // Original name: getCameraMode
~~~

#### Source line 571824

Nearby function markers: getIntervalToneSeconds (line 571709); setIntervalToneSeconds (line 571728); getIntervalToneType (line 571738); setIntervalToneType (line 571757); getFlash (line 571767); setFlash (line 571786); getImageQuality (line 571796); setImageQuality (line 571815)

~~~text
  571819:                 r0 = undefined;
  571820:                 r1 = a0;
  571821:                 r1 = r1.bind(r0)(r2);
  571822:                 return r1;
  571823:             };
  571824:             r6['setImageQuality'] = r11;
  571825:             r11 = function(a0) { // Original name: getCameraMode
  571826:                 _fun13743: for(var _fun13743_ip = 0; ; ) switch(_fun13743_ip) {
  571827: case 0:
  571828:                     r3 = a0;
  571829:                     r0 = null;
  571830:                     r1 = r3 == r0;
  571831:                     r2 = undefined;
  571832:                     if(r1) { _fun13743_ip = 20; continue _fun13743 }
  571833: case 14:
  571834:                     r2 = r3.cameraMode;
~~~

#### Source line 1184565

Nearby function markers: setValue (line 1184342); setValue (line 1184442); setValue (line 1184488); setValue (line 1184563)

~~~text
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
~~~

#### Source line 1184607

Nearby function markers: setValue (line 1184442); setValue (line 1184488); setValue (line 1184563)

~~~text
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
~~~

### setCameraMode

Source-line hits: 4

#### Source line 571844

Nearby function markers: getIntervalToneType (line 571738); setIntervalToneType (line 571757); getFlash (line 571767); setFlash (line 571786); getImageQuality (line 571796); setImageQuality (line 571815); getCameraMode (line 571825); setCameraMode (line 571844)

~~~text
  571839: case 28:
  571840:                     return r2;
  571841:                 }
  571842:             };
  571843:             r6['getCameraMode'] = r11;
  571844:             r11 = function(a0, a1) { // Original name: setCameraMode
  571845:                 r2 = {'cameraMode': null};
  571846:                 r1 = a1;
  571847:                 r2[0] = r1;
  571848:                 r0 = undefined;
  571849:                 r1 = a0;
  571850:                 r1 = r1.bind(r0)(r2);
  571851:                 return r1;
  571852:             };
  571853:             r6['setCameraMode'] = r11;
  571854:             r11 = function(a0) { // Original name: getCameraFps
~~~

#### Source line 571853

Nearby function markers: getIntervalToneType (line 571738); setIntervalToneType (line 571757); getFlash (line 571767); setFlash (line 571786); getImageQuality (line 571796); setImageQuality (line 571815); getCameraMode (line 571825); setCameraMode (line 571844)

~~~text
  571848:                 r0 = undefined;
  571849:                 r1 = a0;
  571850:                 r1 = r1.bind(r0)(r2);
  571851:                 return r1;
  571852:             };
  571853:             r6['setCameraMode'] = r11;
  571854:             r11 = function(a0) { // Original name: getCameraFps
  571855:                 _fun13745: for(var _fun13745_ip = 0; ; ) switch(_fun13745_ip) {
  571856: case 0:
  571857:                     r4 = a0;
  571858:                     r1 = null;
  571859:                     r2 = r4 == r1;
  571860:                     r3 = undefined;
  571861:                     if(r2) { _fun13745_ip = 20; continue _fun13745 }
  571862: case 14:
  571863:                     r3 = r4.cameraFps;
~~~

#### Source line 1184646

Nearby function markers: setValue (line 1184442); setValue (line 1184488); setValue (line 1184563); setValue (line 1184644)

~~~text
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
~~~

#### Source line 1184682

Nearby function markers: setValue (line 1184442); setValue (line 1184488); setValue (line 1184563); setValue (line 1184644)

~~~text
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
~~~

### setCameraFps

Source-line hits: 4

#### Source line 571873

Nearby function markers: getFlash (line 571767); setFlash (line 571786); getImageQuality (line 571796); setImageQuality (line 571815); getCameraMode (line 571825); setCameraMode (line 571844); getCameraFps (line 571854); setCameraFps (line 571873)

~~~text
  571868: case 27:
  571869:                     return r3;
  571870:                 }
  571871:             };
  571872:             r6['getCameraFps'] = r11;
  571873:             r11 = function(a0, a1) { // Original name: setCameraFps
  571874:                 r2 = {'cameraFps': null};
  571875:                 r1 = a1;
  571876:                 r2[0] = r1;
  571877:                 r0 = undefined;
  571878:                 r1 = a0;
  571879:                 r1 = r1.bind(r0)(r2);
  571880:                 return r1;
  571881:             };
  571882:             r6['setCameraFps'] = r11;
  571883:             r11 = function(a0) { // Original name: getCameraDepth
~~~

#### Source line 571882

Nearby function markers: getFlash (line 571767); setFlash (line 571786); getImageQuality (line 571796); setImageQuality (line 571815); getCameraMode (line 571825); setCameraMode (line 571844); getCameraFps (line 571854); setCameraFps (line 571873)

~~~text
  571877:                 r0 = undefined;
  571878:                 r1 = a0;
  571879:                 r1 = r1.bind(r0)(r2);
  571880:                 return r1;
  571881:             };
  571882:             r6['setCameraFps'] = r11;
  571883:             r11 = function(a0) { // Original name: getCameraDepth
  571884:                 _fun13747: for(var _fun13747_ip = 0; ; ) switch(_fun13747_ip) {
  571885: case 0:
  571886:                     r3 = a0;
  571887:                     r0 = null;
  571888:                     r1 = r3 == r0;
  571889:                     r2 = undefined;
  571890:                     if(r1) { _fun13747_ip = 20; continue _fun13747 }
  571891: case 14:
  571892:                     r2 = r3.cameraDepth;
~~~

#### Source line 1184789

Nearby function markers: setValue (line 1184563); setValue (line 1184644); setValue (line 1184758)

~~~text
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
~~~

#### Source line 1184803

Nearby function markers: setValue (line 1184563); setValue (line 1184644); setValue (line 1184758)

~~~text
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
~~~

### setCameraDepth

Source-line hits: 4

#### Source line 571902

Nearby function markers: getImageQuality (line 571796); setImageQuality (line 571815); getCameraMode (line 571825); setCameraMode (line 571844); getCameraFps (line 571854); setCameraFps (line 571873); getCameraDepth (line 571883); setCameraDepth (line 571902)

~~~text
  571897: case 26:
  571898:                     return r2;
  571899:                 }
  571900:             };
  571901:             r6['getCameraDepth'] = r11;
  571902:             r11 = function(a0, a1) { // Original name: setCameraDepth
  571903:                 r2 = {'cameraDepth': null};
  571904:                 r1 = a1;
  571905:                 r2[0] = r1;
  571906:                 r0 = undefined;
  571907:                 r1 = a0;
  571908:                 r1 = r1.bind(r0)(r2);
  571909:                 return r1;
  571910:             };
  571911:             r6['setCameraDepth'] = r11;
  571912:             r11 = function(a0) { // Original name: getCameraLensOrder, environment: r3
~~~

#### Source line 571911

Nearby function markers: getImageQuality (line 571796); setImageQuality (line 571815); getCameraMode (line 571825); setCameraMode (line 571844); getCameraFps (line 571854); setCameraFps (line 571873); getCameraDepth (line 571883); setCameraDepth (line 571902)

~~~text
  571906:                 r0 = undefined;
  571907:                 r1 = a0;
  571908:                 r1 = r1.bind(r0)(r2);
  571909:                 return r1;
  571910:             };
  571911:             r6['setCameraDepth'] = r11;
  571912:             r11 = function(a0) { // Original name: getCameraLensOrder, environment: r3
  571913:                 _fun13749: for(var _fun13749_ip = 0; ; ) switch(_fun13749_ip) {
  571914: case 0:
  571915:                     r3 = a0;
  571916:                     r0 = null;
  571917:                     r1 = r3 == r0;
  571918:                     r2 = undefined;
  571919:                     if(r1) { _fun13749_ip = 20; continue _fun13749 }
  571920: case 14:
  571921:                     r2 = r3.cameraLensOrder;
~~~

#### Source line 1184943

Nearby function markers: setValue (line 1184758); setValue (line 1184941)

~~~text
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
~~~

#### Source line 1184964

Nearby function markers: setValue (line 1184758); setValue (line 1184941)

~~~text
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
~~~

### setKeepAwake

Source-line hits: 5

#### Source line 571612

Nearby function markers: setRecordOnBoot (line 571497); getStorageLocation (line 571507); setStorageLocation (line 571522); getCamera (line 571532); getCameraType (line 571551); setCamera (line 571583); getKeepAwake (line 571593); setKeepAwake (line 571612)

~~~text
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
~~~

#### Source line 571621

Nearby function markers: setRecordOnBoot (line 571497); getStorageLocation (line 571507); setStorageLocation (line 571522); getCamera (line 571532); getCameraType (line 571551); setCamera (line 571583); getKeepAwake (line 571593); setKeepAwake (line 571612)

~~~text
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
~~~

#### Source line 1186928

Nearby function markers: setValue (line 1186777); setValue (line 1186807); setValue (line 1186835); setValue (line 1186875); setValue (line 1186926)

~~~text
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
~~~

#### Source line 1451173

Nearby function markers: setSensorEnabled (line 1450969); onPress (line 1451158); onPress (line 1451171)

~~~text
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
~~~

#### Source line 1534623

Nearby function markers: ?anon_0_handleRequestLocation (line 1534375); ?anon_0_handleRequestLocation (line 1534379); onButtonPress (line 1534621)

~~~text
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
~~~

### setProximityLock

Source-line hits: 8

#### Source line 531198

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
~~~

#### Source line 531200

Nearby function markers: getSensors (line 531128); hasHeadphonePermission (line 531135); hasLocationPermission (line 531140); requestLocationPermission (line 531150); exportRecording (line 531161); compress (line 531171); decompress (line 531189); setProximityLock (line 531198)

~~~text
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
~~~

#### Source line 531205

Nearby function markers: getSensors (line 531128); hasHeadphonePermission (line 531135); hasLocationPermission (line 531140); requestLocationPermission (line 531150); exportRecording (line 531161); compress (line 531171); decompress (line 531189); setProximityLock (line 531198)

~~~text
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
~~~

#### Source line 571641

Nearby function markers: setStorageLocation (line 571522); getCamera (line 571532); getCameraType (line 571551); setCamera (line 571583); getKeepAwake (line 571593); setKeepAwake (line 571612); getProximityLock (line 571622); setProximityLock (line 571641)

~~~text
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
~~~

#### Source line 571650

Nearby function markers: setStorageLocation (line 571522); getCamera (line 571532); getCameraType (line 571551); setCamera (line 571583); getKeepAwake (line 571593); setKeepAwake (line 571612); getProximityLock (line 571622); setProximityLock (line 571641)

~~~text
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
~~~

#### Source line 1186999

Nearby function markers: setValue (line 1186777); setValue (line 1186807); setValue (line 1186835); setValue (line 1186875); setValue (line 1186926); setValue (line 1186997)

~~~text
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
~~~

#### Source line 1440093

Nearby function markers: disconnectMqtt (line 1440037); keepAwakeOn (line 1440056); ?anon_0_keepAwakeOn (line 1440062); ?anon_0_keepAwakeOn (line 1440069)

~~~text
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
~~~

#### Source line 1440176

Nearby function markers: disconnectMqtt (line 1440037); keepAwakeOn (line 1440056); ?anon_0_keepAwakeOn (line 1440062); ?anon_0_keepAwakeOn (line 1440069); keepAwakeOff (line 1440172)

~~~text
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

### setSmartName

Source-line hits: 3

#### Source line 571468

Nearby function markers: setMeshtastic (line 571360); setMeshtasticRadio (line 571377); getWorkflow (line 571391); setWorkflow (line 571410); getEnableSmartName (line 571420); setEnableSmartName (line 571439); getSmartNamePriority (line 571449); setSmartNamePriority (line 571468)

~~~text
  571463: case 28:
  571464:                     return r2;
  571465:                 }
  571466:             };
  571467:             r6['getSmartNamePriority'] = r11;
  571468:             r11 = function(a0, a1) { // Original name: setSmartNamePriority
  571469:                 r2 = {'smartNamePriority': null};
  571470:                 r1 = a1;
  571471:                 r2[0] = r1;
  571472:                 r0 = undefined;
  571473:                 r1 = a0;
  571474:                 r1 = r1.bind(r0)(r2);
  571475:                 return r1;
  571476:             };
  571477:             r6['setSmartNamePriority'] = r11;
  571478:             r11 = function(a0) { // Original name: getRecordOnBoot
~~~

#### Source line 571477

Nearby function markers: setMeshtastic (line 571360); setMeshtasticRadio (line 571377); getWorkflow (line 571391); setWorkflow (line 571410); getEnableSmartName (line 571420); setEnableSmartName (line 571439); getSmartNamePriority (line 571449); setSmartNamePriority (line 571468)

~~~text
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

#### Source line 1186879

Nearby function markers: setValue (line 1186777); setValue (line 1186807); setValue (line 1186835); setValue (line 1186875)

~~~text
 1186874:                     r7[4] = r8;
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
~~~

### setCacheNames

Source-line hits: 0

### setRecordingWorkflow

Source-line hits: 0

### setConfirmBeforeEnding

Source-line hits: 0

### setLiveActivity

Source-line hits: 3

#### Source line 573259

Nearby function markers: setCheckpointMode (line 573116); getCheckpointScheduleLabel (line 573126); getConfirmEnding (line 573182); setConfirmEnding (line 573201); getInlinePreview (line 573211); setInlinePreview (line 573230); getLiveActivity (line 573240); setLiveActivity (line 573259)

~~~text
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
~~~

#### Source line 573268

Nearby function markers: setCheckpointMode (line 573116); getCheckpointScheduleLabel (line 573126); getConfirmEnding (line 573182); setConfirmEnding (line 573201); getInlinePreview (line 573211); setInlinePreview (line 573230); getLiveActivity (line 573240); setLiveActivity (line 573259)

~~~text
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
~~~

#### Source line 1186809

Nearby function markers: setValue (line 1186591); ?anon_0_setValue (line 1186597); ?anon_0_setValue (line 1186603); setValue (line 1186777); setValue (line 1186807)

~~~text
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
~~~

### setCheckpointEnabled

Source-line hits: 0

### setCheckpointInterval

Source-line hits: 0

### setCheckpointMode

Source-line hits: 4

#### Source line 573116

Nearby function markers: getCheckpoint (line 573019); setCheckpoint (line 573038); get (line 573051); getCheckpointHours (line 573058); setCheckpointHours (line 573077); get (line 573090); getCheckpointMode (line 573097); setCheckpointMode (line 573116)

~~~text
  573111: case 28:
  573112:                     return r2;
  573113:                 }
  573114:             };
  573115:             r6['getCheckpointMode'] = r8;
  573116:             r8 = function(a0, a1) { // Original name: setCheckpointMode
  573117:                 r2 = {'checkpointMode': null};
  573118:                 r1 = a1;
  573119:                 r2[0] = r1;
  573120:                 r0 = undefined;
  573121:                 r1 = a0;
  573122:                 r1 = r1.bind(r0)(r2);
  573123:                 return r1;
  573124:             };
  573125:             r6['setCheckpointMode'] = r8;
  573126:             r8 = function(a0) { // Original name: getCheckpointScheduleLabel, environment: r3
~~~

#### Source line 573125

Nearby function markers: getCheckpoint (line 573019); setCheckpoint (line 573038); get (line 573051); getCheckpointHours (line 573058); setCheckpointHours (line 573077); get (line 573090); getCheckpointMode (line 573097); setCheckpointMode (line 573116)

~~~text
  573120:                 r0 = undefined;
  573121:                 r1 = a0;
  573122:                 r1 = r1.bind(r0)(r2);
  573123:                 return r1;
  573124:             };
  573125:             r6['setCheckpointMode'] = r8;
  573126:             r8 = function(a0) { // Original name: getCheckpointScheduleLabel, environment: r3
  573127:                 _fun13792: for(var _fun13792_ip = 0; ; ) switch(_fun13792_ip) {
  573128: case 0:
  573129:                     r3 = a0;
  573130:                     r1 = null;
  573131:                     r2 = r3 == r1;
  573132:                     r4 = undefined;
  573133:                     if(r2) { _fun13792_ip = 20; continue _fun13792 }
  573134: case 14:
  573135:                     r4 = r3.checkpointHours;
~~~

#### Source line 1185933

Nearby function markers: setValue (line 1185695); onChange (line 1185716); onPress (line 1185775); setValue (line 1185811); setValue (line 1185841); setValue (line 1185931)

~~~text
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
~~~

#### Source line 1185983

Nearby function markers: onPress (line 1185775); setValue (line 1185811); setValue (line 1185841); setValue (line 1185931)

~~~text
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

### setStartStopTone

Source-line hits: 0

### setIntervalTone

Source-line hits: 11

#### Source line 571699

Nearby function markers: getKeepAwake (line 571593); setKeepAwake (line 571612); getProximityLock (line 571622); setProximityLock (line 571641); getAudioIndicator (line 571651); setAudioIndicator (line 571670); getIntervalTone (line 571680); setIntervalTone (line 571699)

~~~text
  571694: case 26:
  571695:                     return r2;
  571696:                 }
  571697:             };
  571698:             r6['getIntervalTone'] = r11;
  571699:             r11 = function(a0, a1) { // Original name: setIntervalTone
  571700:                 r2 = {'intervalTone': null};
  571701:                 r1 = a1;
  571702:                 r2[0] = r1;
  571703:                 r0 = undefined;
  571704:                 r1 = a0;
  571705:                 r1 = r1.bind(r0)(r2);
  571706:                 return r1;
  571707:             };
  571708:             r6['setIntervalTone'] = r11;
  571709:             r11 = function(a0) { // Original name: getIntervalToneSeconds
~~~

#### Source line 571708

Nearby function markers: getKeepAwake (line 571593); setKeepAwake (line 571612); getProximityLock (line 571622); setProximityLock (line 571641); getAudioIndicator (line 571651); setAudioIndicator (line 571670); getIntervalTone (line 571680); setIntervalTone (line 571699)

~~~text
  571703:                 r0 = undefined;
  571704:                 r1 = a0;
  571705:                 r1 = r1.bind(r0)(r2);
  571706:                 return r1;
  571707:             };
  571708:             r6['setIntervalTone'] = r11;
  571709:             r11 = function(a0) { // Original name: getIntervalToneSeconds
  571710:                 _fun13735: for(var _fun13735_ip = 0; ; ) switch(_fun13735_ip) {
  571711: case 0:
  571712:                     r4 = a0;
  571713:                     r1 = null;
  571714:                     r2 = r4 == r1;
  571715:                     r3 = undefined;
  571716:                     if(r2) { _fun13735_ip = 20; continue _fun13735 }
  571717: case 14:
  571718:                     r3 = r4.intervalToneSeconds;
~~~

#### Source line 571728

Nearby function markers: getProximityLock (line 571622); setProximityLock (line 571641); getAudioIndicator (line 571651); setAudioIndicator (line 571670); getIntervalTone (line 571680); setIntervalTone (line 571699); getIntervalToneSeconds (line 571709); setIntervalToneSeconds (line 571728)

~~~text
  571723: case 27:
  571724:                     return r3;
  571725:                 }
  571726:             };
  571727:             r6['getIntervalToneSeconds'] = r11;
  571728:             r11 = function(a0, a1) { // Original name: setIntervalToneSeconds
  571729:                 r2 = {'intervalToneSeconds': null};
  571730:                 r1 = a1;
  571731:                 r2[0] = r1;
  571732:                 r0 = undefined;
  571733:                 r1 = a0;
  571734:                 r1 = r1.bind(r0)(r2);
  571735:                 return r1;
  571736:             };
  571737:             r6['setIntervalToneSeconds'] = r11;
  571738:             r11 = function(a0) { // Original name: getIntervalToneType
~~~

#### Source line 571737

Nearby function markers: getProximityLock (line 571622); setProximityLock (line 571641); getAudioIndicator (line 571651); setAudioIndicator (line 571670); getIntervalTone (line 571680); setIntervalTone (line 571699); getIntervalToneSeconds (line 571709); setIntervalToneSeconds (line 571728)

~~~text
  571732:                 r0 = undefined;
  571733:                 r1 = a0;
  571734:                 r1 = r1.bind(r0)(r2);
  571735:                 return r1;
  571736:             };
  571737:             r6['setIntervalToneSeconds'] = r11;
  571738:             r11 = function(a0) { // Original name: getIntervalToneType
  571739:                 _fun13737: for(var _fun13737_ip = 0; ; ) switch(_fun13737_ip) {
  571740: case 0:
  571741:                     r3 = a0;
  571742:                     r0 = null;
  571743:                     r1 = r3 == r0;
  571744:                     r2 = undefined;
  571745:                     if(r1) { _fun13737_ip = 20; continue _fun13737 }
  571746: case 14:
  571747:                     r2 = r3.intervalToneType;
~~~

#### Source line 571757

Nearby function markers: getAudioIndicator (line 571651); setAudioIndicator (line 571670); getIntervalTone (line 571680); setIntervalTone (line 571699); getIntervalToneSeconds (line 571709); setIntervalToneSeconds (line 571728); getIntervalToneType (line 571738); setIntervalToneType (line 571757)

~~~text
  571752: case 28:
  571753:                     return r2;
  571754:                 }
  571755:             };
  571756:             r6['getIntervalToneType'] = r11;
  571757:             r11 = function(a0, a1) { // Original name: setIntervalToneType
  571758:                 r2 = {'intervalToneType': null};
  571759:                 r1 = a1;
  571760:                 r2[0] = r1;
  571761:                 r0 = undefined;
  571762:                 r1 = a0;
  571763:                 r1 = r1.bind(r0)(r2);
  571764:                 return r1;
  571765:             };
  571766:             r6['setIntervalToneType'] = r11;
  571767:             r11 = function(a0) { // Original name: getFlash
~~~

#### Source line 571766

Nearby function markers: getAudioIndicator (line 571651); setAudioIndicator (line 571670); getIntervalTone (line 571680); setIntervalTone (line 571699); getIntervalToneSeconds (line 571709); setIntervalToneSeconds (line 571728); getIntervalToneType (line 571738); setIntervalToneType (line 571757)

~~~text
  571761:                 r0 = undefined;
  571762:                 r1 = a0;
  571763:                 r1 = r1.bind(r0)(r2);
  571764:                 return r1;
  571765:             };
  571766:             r6['setIntervalToneType'] = r11;
  571767:             r11 = function(a0) { // Original name: getFlash
  571768:                 _fun13739: for(var _fun13739_ip = 0; ; ) switch(_fun13739_ip) {
  571769: case 0:
  571770:                     r3 = a0;
  571771:                     r0 = null;
  571772:                     r1 = r3 == r0;
  571773:                     r2 = undefined;
  571774:                     if(r1) { _fun13739_ip = 20; continue _fun13739 }
  571775: case 14:
  571776:                     r2 = r3.flash;
~~~

#### Source line 1185466

Nearby function markers: setValue (line 1185219); setValue (line 1185279); setDialog (line 1185428); onSubmit (line 1185446)

~~~text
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
~~~

#### Source line 1185620

Nearby function markers: setDialog (line 1185428); onSubmit (line 1185446); setValue (line 1185506); onPress (line 1185567); onPress (line 1185589); setValue (line 1185615)

~~~text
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
~~~

#### Source line 1185637

Nearby function markers: setDialog (line 1185428); onSubmit (line 1185446); setValue (line 1185506); onPress (line 1185567); onPress (line 1185589); setValue (line 1185615)

~~~text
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

#### Source line 1185697

Nearby function markers: setValue (line 1185506); onPress (line 1185567); onPress (line 1185589); setValue (line 1185615); onPress (line 1185671); setValue (line 1185695)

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
 1185706:                     r23[5] = r25;
 1185707:                     r33 = r38.jsx;
~~~

#### Source line 1185731

Nearby function markers: setValue (line 1185506); onPress (line 1185567); onPress (line 1185589); setValue (line 1185615); onPress (line 1185671); setValue (line 1185695); onChange (line 1185716)

~~~text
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

### setIntervalToneInterval

Source-line hits: 0

### setHumanReadable

Source-line hits: 5

#### Source line 574295

Nearby function markers: getGlobalRecordingEndingCount (line 574189); setGlobalRecordingEndingCount (line 574208); getZooSystemBackup (line 574218); setZooSystemBackup (line 574237); getHumanReadableTimestampsFormat (line 574247); getContributeSamplingReference (line 574266); setContributeSamplingReference (line 574285); setHumanReadableTimestampsFormat (line 574295)

~~~text
  574290:                 r1 = a1;
  574291:                 r0['contributeSamplingReference'] = r1;
  574292:                 return r0;
  574293:             };
  574294:             r6['setContributeSamplingReference'] = r4;
  574295:             r4 = function(a0, a1) { // Original name: setHumanReadableTimestampsFormat
  574296:                 r2 = {'humanReadableTimestampsFormat': null};
  574297:                 r1 = a1;
  574298:                 r2[0] = r1;
  574299:                 r0 = undefined;
  574300:                 r1 = a0;
  574301:                 r1 = r1.bind(r0)(r2);
  574302:                 return r1;
  574303:             };
  574304:             r6['setHumanReadableTimestampsFormat'] = r4;
  574305:             r4 = function(a0) { // Original name: getLanguage
~~~

#### Source line 574304

Nearby function markers: getGlobalRecordingEndingCount (line 574189); setGlobalRecordingEndingCount (line 574208); getZooSystemBackup (line 574218); setZooSystemBackup (line 574237); getHumanReadableTimestampsFormat (line 574247); getContributeSamplingReference (line 574266); setContributeSamplingReference (line 574285); setHumanReadableTimestampsFormat (line 574295)

~~~text
  574299:                 r0 = undefined;
  574300:                 r1 = a0;
  574301:                 r1 = r1.bind(r0)(r2);
  574302:                 return r1;
  574303:             };
  574304:             r6['setHumanReadableTimestampsFormat'] = r4;
  574305:             r4 = function(a0) { // Original name: getLanguage
  574306:                 _fun13854: for(var _fun13854_ip = 0; ; ) switch(_fun13854_ip) {
  574307: case 0:
  574308:                     r2 = a0;
  574309:                     r0 = null;
  574310:                     r0 = r2 == r0;
  574311:                     r1 = undefined;
  574312:                     if(r0) { _fun13854_ip = 20; continue _fun13854 }
  574313: case 14:
  574314:                     r1 = r2.language;
~~~

#### Source line 1186125

Nearby function markers: setValue (line 1185931); setValue (line 1186037); onPress (line 1186064); setValue (line 1186121)

~~~text
 1186120:                     r23[2] = r28;
 1186121:                     r30 = function(a0) { // Original name: setValue, environment: r12
 1186122:                         _fun28845: for(var _fun28845_ip = 0; ; ) switch(_fun28845_ip) {
 1186123: case 0:
 1186124:                             r3 = _closure0_slot26;
 1186125:                             r5 = r3.setHumanReadableTimestampsFormat;
 1186126:                             r4 = _closure1_slot5;
 1186127:                             r0 = undefined;
 1186128:                             r6 = a0;
 1186129:                             r3 = undefined;
 1186130:                             if(!r6) { _fun28845_ip = 34; continue _fun28845 }
 1186131: case 30:
 1186132:                             r3 = 'UTC';
 1186133: case 34:
 1186134:                             r3 = r5.bind(r0)(r4, r3);
 1186135:                             r3 = _closure0_slot28;
~~~

#### Source line 1186150

Nearby function markers: setValue (line 1185931); setValue (line 1186037); onPress (line 1186064); setValue (line 1186121)

~~~text
 1186145:                             r7 = r8.t;
 1186146:                             r2 = 'settings.timestamps.humanReadableSubscription';
 1186147:                             r9 = r7.bind(r8)(r2);
 1186148:                             r11 = function() { // Environment: r1
 1186149:                                 r1 = _closure0_slot26;
 1186150:                                 r2 = r1.setHumanReadableTimestampsFormat;
 1186151:                                 r1 = _closure1_slot5;
 1186152:                                 r0 = undefined;
 1186153:                                 r1 = r2.bind(r0)(r1, r0);
 1186154:                                 return r1;
 1186155:                             };
 1186156:                             r14 = undefined;
 1186157:                             r13 = r5;
 1186158:                             r1 = r15[r6](r14, r13, r12, r11, r10, r9);
 1186159:                             return r0;
 1186160:                         }
~~~

#### Source line 1186194

Nearby function markers: setValue (line 1186037); onPress (line 1186064); setValue (line 1186121); setValue (line 1186192)

~~~text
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
~~~

### setTimestampFormat

Source-line hits: 0

### setNtp

Source-line hits: 6

#### Source line 571013

Nearby function markers: removeRecordings (line 570807); getRecording (line 570832); findSensor (line 570868); toDateString (line 570898); trim (line 570961); pad2 (line 570986); getUniqueDeviceId (line 571007); setNtp (line 571013)

~~~text
  571008:                 r0 = a0;
  571009:                 r0 = r0.uniqueId;
  571010:                 return r0;
  571011:             };
  571012:             r6['getUniqueDeviceId'] = r11;
  571013:             r11 = function(a0, a1) { // Original name: setNtp
  571014:                 r2 = {'ntp': null};
  571015:                 r1 = a1;
  571016:                 r2[0] = r1;
  571017:                 r0 = undefined;
  571018:                 r1 = a0;
  571019:                 r1 = r1.bind(r0)(r2);
  571020:                 return r1;
  571021:             };
  571022:             r6['setNtp'] = r11;
  571023:             r11 = function(a0) { // Original name: getNtp
~~~

#### Source line 571022

Nearby function markers: removeRecordings (line 570807); getRecording (line 570832); findSensor (line 570868); toDateString (line 570898); trim (line 570961); pad2 (line 570986); getUniqueDeviceId (line 571007); setNtp (line 571013)

~~~text
  571017:                 r0 = undefined;
  571018:                 r1 = a0;
  571019:                 r1 = r1.bind(r0)(r2);
  571020:                 return r1;
  571021:             };
  571022:             r6['setNtp'] = r11;
  571023:             r11 = function(a0) { // Original name: getNtp
  571024:                 _fun13700: for(var _fun13700_ip = 0; ; ) switch(_fun13700_ip) {
  571025: case 0:
  571026:                     r3 = a0;
  571027:                     r0 = null;
  571028:                     r1 = r3 == r0;
  571029:                     r2 = undefined;
  571030:                     if(r1) { _fun13700_ip = 20; continue _fun13700 }
  571031: case 14:
  571032:                     r2 = r3.ntp;
~~~

#### Source line 1179325

Nearby function markers: onChange (line 1179092); onValueChange (line 1179152); setValue (line 1179255); NtpTime (line 1179319)

~~~text
 1179320:                 _fun18712: for(var _fun18712_ip = 0; ; ) switch(_fun18712_ip) {
 1179321: case 0:
 1179322:                     r5 = a0;
 1179323:                     r4 = r5.ntp;
 1179324:                     var _closure1_slot0 = r4;
 1179325:                     r6 = r5.setNtp;
 1179326:                     var _closure1_slot1 = r6;
 1179327:                     r17 = r5.accentColor;
 1179328:                     r16 = r5.isInStudy;
 1179329:                     var _closure1_slot2 = r16;
 1179330:                     r6 = r5.navigation;
 1179331:                     var _closure1_slot3 = r6;
 1179332:                     r5 = r5.state;
 1179333:                     var _closure1_slot4 = r5;
 1179334:                     r5 = {'label': 'Device Clock', 'description': null};
 1179335:                     r15 = _closure0_slot36;
~~~

#### Source line 1186225

Nearby function markers: setValue (line 1186037); onPress (line 1186064); setValue (line 1186121); setValue (line 1186192)

~~~text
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
~~~

#### Source line 1186227

Nearby function markers: setValue (line 1186037); onPress (line 1186064); setValue (line 1186121); setValue (line 1186192); setNtp (line 1186227)

~~~text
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
~~~

#### Source line 1186229

Nearby function markers: setValue (line 1186037); onPress (line 1186064); setValue (line 1186121); setValue (line 1186192); setNtp (line 1186227)

~~~text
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
~~~

### setFileFormat

Source-line hits: 3

#### Source line 573675

Nearby function markers: setPrevConfig (line 573531); getCustomerId (line 573541); getStudyStorage (line 573556); getStudies (line 573575); setStudies (line 573609); setParticipatingStudies (line 573619); setCustomerId (line 573664); setFileFormat (line 573675)

~~~text
  573670:                 r0['customerId'] = r1;
  573671:                 return r0;
  573672:             };
  573673:             r6['setCustomerId'] = r8;
  573674:             r6['getFileFormat'] = r7;
  573675:             r7 = function(a0, a1) { // Original name: setFileFormat
  573676:                 r0 = {};
  573677:                 r2 = a0;
  573678:                 r3 = r0;
  573679:                 r1 = copyDataProperties(r4, r3);
  573680:                 r1 = a1;
  573681:                 r0['fileFormat'] = r1;
  573682:                 return r0;
  573683:             };
  573684:             r6['setFileFormat'] = r7;
  573685:             r6['getFileName'] = r4;
~~~

#### Source line 573684

Nearby function markers: setPrevConfig (line 573531); getCustomerId (line 573541); getStudyStorage (line 573556); getStudies (line 573575); setStudies (line 573609); setParticipatingStudies (line 573619); setCustomerId (line 573664); setFileFormat (line 573675)

~~~text
  573679:                 r1 = copyDataProperties(r4, r3);
  573680:                 r1 = a1;
  573681:                 r0['fileFormat'] = r1;
  573682:                 return r0;
  573683:             };
  573684:             r6['setFileFormat'] = r7;
  573685:             r6['getFileName'] = r4;
  573686:             r4 = function(a0, a1) { // Original name: setFileName
  573687:                 r0 = {};
  573688:                 r2 = a0;
  573689:                 r3 = r0;
  573690:                 r1 = copyDataProperties(r4, r3);
  573691:                 r1 = a1;
  573692:                 r0['fileName'] = r1;
  573693:                 return r0;
  573694:             };
~~~

#### Source line 1374882

Nearby function markers: ExportScreen (line 1374671)

~~~text
 1374877:                                 r2 = function() { // Environment: r2
 1374878:                                     r2 = _closure1_slot2;
 1374879:                                     r0 = undefined;
 1374880:                                     r1 = function(a0) { // Environment: r1
 1374881:                                         r2 = _closure0_slot7;
 1374882:                                         r5 = r2.setFileFormat;
 1374883:                                         r1 = _closure1_slot6;
 1374884:                                         r4 = r1.format;
 1374885:                                         r0 = undefined;
 1374886:                                         r3 = a0;
 1374887:                                         r3 = r5.bind(r0)(r3, r4);
 1374888:                                         r2 = r2.setFileName;
 1374889:                                         r1 = r1.name;
 1374890:                                         r1 = r2.bind(r0)(r3, r1);
 1374891:                                         return r1;
 1374892:                                     };
~~~

### setFileName

Source-line hits: 3

#### Source line 573686

Nearby function markers: getCustomerId (line 573541); getStudyStorage (line 573556); getStudies (line 573575); setStudies (line 573609); setParticipatingStudies (line 573619); setCustomerId (line 573664); setFileFormat (line 573675); setFileName (line 573686)

~~~text
  573681:                 r0['fileFormat'] = r1;
  573682:                 return r0;
  573683:             };
  573684:             r6['setFileFormat'] = r7;
  573685:             r6['getFileName'] = r4;
  573686:             r4 = function(a0, a1) { // Original name: setFileName
  573687:                 r0 = {};
  573688:                 r2 = a0;
  573689:                 r3 = r0;
  573690:                 r1 = copyDataProperties(r4, r3);
  573691:                 r1 = a1;
  573692:                 r0['fileName'] = r1;
  573693:                 return r0;
  573694:             };
  573695:             r6['setFileName'] = r4;
  573696:             r10 = r9.Object;
~~~

#### Source line 573695

Nearby function markers: getCustomerId (line 573541); getStudyStorage (line 573556); getStudies (line 573575); setStudies (line 573609); setParticipatingStudies (line 573619); setCustomerId (line 573664); setFileFormat (line 573675); setFileName (line 573686)

~~~text
  573690:                 r1 = copyDataProperties(r4, r3);
  573691:                 r1 = a1;
  573692:                 r0['fileName'] = r1;
  573693:                 return r0;
  573694:             };
  573695:             r6['setFileName'] = r4;
  573696:             r10 = r9.Object;
  573697:             r8 = r10.defineProperty;
  573698:             r7 = {'enumerable': true, 'get': null};
  573699:             r4 = function() { // Original name: get, environment: r3
  573700:                 r0 = _closure0_slot69;
  573701:                 return r0;
  573702:             };
  573703:             r7[1] = r4;
  573704:             r4 = 'PARQUET_FORMAT';
  573705:             r4 = r8.bind(r10)(r6, r4, r7);
~~~

#### Source line 1374888

Nearby function markers: ExportScreen (line 1374671)

~~~text
 1374883:                                         r1 = _closure1_slot6;
 1374884:                                         r4 = r1.format;
 1374885:                                         r0 = undefined;
 1374886:                                         r3 = a0;
 1374887:                                         r3 = r5.bind(r0)(r3, r4);
 1374888:                                         r2 = r2.setFileName;
 1374889:                                         r1 = r1.name;
 1374890:                                         r1 = r2.bind(r0)(r3, r1);
 1374891:                                         return r1;
 1374892:                                     };
 1374893:                                     r1 = r2.bind(r0)(r1);
 1374894:                                     return r0;
 1374895:                                 };
 1374896:                                 r2 = r3.bind(r1)(r2, r0);
 1374897:                                 return r1;
 1374898: case 56:
~~~

### setResampling

Source-line hits: 0

### setNumericDownsampling

Source-line hits: 0

### setCategoricalDownsampling

Source-line hits: 0

### setUpsampling

Source-line hits: 0

### setNumericDownsamplingAbs

Source-line hits: 0

### setParquetPrecision

Source-line hits: 0

### setParquetCompression

Source-line hits: 0

## 3. Interpretation rules for the local rebuild

- UI labels and option metadata must be separated from executable setter behavior.
- Ignore product-tier, premium, paywall and app-defined quota branches even when they are enforced in the original UI.
- Keep correctness validation (for example, rejecting nonnumeric input where a numeric interval is required) distinct from product caps.
- A persisted setting change is not proof of an immediate effect on an active recording. Trace re-registration/reconfiguration or classify as future-session-only/unknown.
- For screens with draft state, compare back/pop, RESET and beforeRemove handlers independently; do not assume they save identically.
- Device capability, Android permission, service lifecycle, storage and filesystem failures remain in scope.
