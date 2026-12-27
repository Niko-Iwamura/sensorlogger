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

- Manifest declares com.reactlibrary.SenBootReceiver, but its Smali descriptor was not located in the decoded base APK.


## 5. Static conclusion

The decoded 1.72 manifest declares standard boot-action receivers, but the app-owned Sensor Logger receiver implementation was not found in the decoded base APK. Do not equate framework/library receivers with the app's recording feature.

The named setupRecordOnBoot routine writes the UTF-8 payload sensorlogger://boot to a captured file path in one branch, and clears the recordOnBoot preference in the other. The Settings toggle persists the Boolean, deletes DocumentDirectory/boot when disabled, and invokes a captured setup callback on its enabled path after an original-app Study/subscription branch. That product gate is excluded from the local rebuild.

The marker file alone is not Android broadcast registration; in this APK, the manifest separately declares the custom SenBootReceiver. The sensorlogger://boot payload must be followed through the receiver/Activity/JS path before claiming that boot actually starts a recording.

**Rebuild scope:** do not reproduce the original Study/subscription gate. Any local boot-start implementation must be designed around current Android platform rules, explicit user opt-in, permission/state restoration and failure-safe acquisition startup.
