# Continued original recording source trace (Sensor Logger 1.71)

Generated from analysis/original-apk-1.71/original-app-pseudo.js.gz.
This is reconstructed Hermes pseudo-source, not original JavaScript. Closure/register names may be imperfect.

Source lines: 1549052

## Function: runRecordingStart

Occurrences: 1438578

### Occurrence 1 (source line 1438578)

SOURCE EXCERPT
 1438570:                     r2 = r2.bind(r1)();
 1438571:                     return r1;
 1438572:                 };
 1438573:                 r1 = this;
 1438574:                 r2 = r3.bind(r0)(r2, r1, r4);
 1438575:                 return r2;
 1438576:             };
 1438577:             var _closure0_slot148 = r7;
 1438578:             r7 = async function(a0, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10) { // Original name: runRecordingStart, environment: r6
 1438579:                 r0 = undefined;
 1438580:                 r1 = undefined;
 1438581:                 r1 = arguments;
 1438582:                 r4 = r1;
 1438583:                 r3 = makeAsyncIterator;
 1438584:                 r2 = function* (a0, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10) { // Original name: ?anon_2_runRecordingStart, environment: r1
 1438585:                     r2 = a0;
 1438586:                     var _closure1_slot0 = r2;
 1438587:                     r2 = a1;
 1438588:                     var _closure1_slot1 = r2;
 1438589:                     r2 = a2;
 1438590:                     var _closure1_slot2 = r2;
 1438591:                     r2 = a3;
 1438592:                     var _closure1_slot3 = r2;
 1438593:                     r2 = a4;
 1438594:                     var _closure1_slot4 = r2;
 1438595:                     r2 = a5;
 1438596:                     var _closure1_slot5 = r2;
 1438597:                     r2 = a6;
 1438598:                     var _closure1_slot6 = r2;
 1438599:                     r2 = a7;
 1438600:                     var _closure1_slot7 = r2;
 1438601:                     r2 = a8;
 1438602:                     var _closure1_slot8 = r2;
 1438603:                     r2 = a9;
 1438604:                     var _closure1_slot9 = r2;
 1438605:                     r2 = a10;
 1438606:                     var _closure1_slot10 = r2;
 1438607:                     r0 = 0;
 1438608:                     var _closure1_slot23 = r0;
 1438609:                     var _closure1_slot24 = r0;
 1438610:                     var _closure1_slot22 = r0;
 1438611:                     r1 = function* (a0, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10) { // Original name: ?anon_2_runRecordingStart, environment: r1
 1438612:                         _fun35860: for(var _fun35860_ip = 0; ; ) switch(_fun35860_ip) {
 1438613: case 0:
 1438614:                             r0 = _closure1_slot24;
 1438615:                             r2 = r0;
 1438616:                             r4 = 2;
 1438617:                             if(!(r0 !== r4)) { _fun35860_ip = 7031; continue _fun35860 }
 1438618: case 20:
 1438619:                             r0 = a1;
 1438620:                             r3 = a0;
 1438621:                             r58 = r2;
 1438622:                             r7 = 3;
 1438623:                             r57 = 4;
 1438624:                             r5 = 1;
 1438625:                             r56 = 0;
 1438626:                             r55 = undefined;
 1438627:                             r54 = 'logger.watchDisconnected';
 1438628:                             r53 = 'logger.watchDisconnectedMessage';
 1438629:                             r52 = 'logger.maxRecordingsReached';
 1438630:                             r51 = 'logger.maxRecordingsMessage';
 1438631:                             r50 = 'common.cancel';
 1438632:                             r49 = 'common.upgrade';
 1438633:                             r47 = 'Invalid Sensor Zoo configuration. Please reset your filter settings.';
 1438634:                             r46 = 'Sensor Zoo';
 1438635:                             r45 = null;
 1438636:                             r44 = 6;
 1438637:                             r43 = 5;
 1438638:                             r42 = global;
 1438639:                             r41 = 'location';
 1438640:                             r40 = true;
 1438641:                             r39 = 100;
 1438642:                             r38 = false;
 1438643:                             r37 = 60;
 1438644:                             r36 = 1000;
 1438645:                             r35 = 'Time of Day';
 1438646:                             r34 = 'Orientation';
 1438647:                             r33 = 'gameorientation';
 1438648:                             r32 = -1;
 1438649:                             r31 = 'geomagneticorientation';
 1438650:                             r30 = 'active';
 1438651:                             r29 = 'Always';
 1438652:                             r28 = 'Bluetooth';
 1438653:                             r27 = 'Location';
 1438654:                             r26 = 'accelerometer';
 1438655:                             r25 = 'logger.noSensorsEnabled';
 1438656:                             r24 = 'logger.noSensorsMessage';
 1438657:                             r23 = 'Microphone';
 1438658:                             r22 = 'logger.lowStorageSpace';
 1438659:                             r21 = 'logger.lowStorageMessage';
 1438660:                             r20 = 1000000000;
 1438661:                             r19 = 'logger.batteryLevelLow';
 1438662:                             r18 = 'logger.batteryLevelMessage';
 1438663:                             r17 = 0.2;
 1438664:                             r16 = 7;
 1438665:                             r15 = '/Camera.csv';
 1438666:                             r14 = '/';
 1438667:                             r13 = '';
 1438668:                             r12 = 8;
 1438669:                             r11 = '/Camera';
 1438670:                             r10 = 9;
 1438671:                             r9 = 'Snapshot';
 1438672:                             r8 = 'Images';
 1438673:                             if(!(r58 !== r7)) { _fun35860_ip = 6997; continue _fun35860 }
 1438674: case 233: // try_start_0
 1438675:                             r2 = r4;
 1438676:                             _closure1_slot24 = r4;
 1438677:                             r58 = _closure1_slot23;
 1438678:                             if(!(r56 !== r58)) { _fun35860_ip = 6189; continue _fun35860 }
 1438679: case 251:
 1438680:                             if(!(r5 !== r58)) { _fun35860_ip = 1934; continue _fun35860 }
 1438681: case 258:
 1438682:                             if(!(r4 !== r58)) { _fun35860_ip = 1537; continue _fun35860 }
 1438683: case 265:
 1438684:                             if(!(r7 !== r58)) { _fun35860_ip = 1517; continue _fun35860 }
 1438685: case 272:
 1438686:                             if(!(r57 !== r58)) { _fun35860_ip = 1497; continue _fun35860 }
 1438687: case 279:
 1438688:                             if(!(r43 !== r58)) { _fun35860_ip = 1430; continue _fun35860 }
 1438689: case 286:
 1438690:                             if(!(r44 !== r58)) { _fun35860_ip = 976; continue _fun35860 }
 1438691: case 293:
 1438692:                             if(!(r16 !== r58)) { _fun35860_ip = 691; continue _fun35860 }
 1438693: case 300:
 1438694:                             if(!(r12 !== r58)) { _fun35860_ip = 564; continue _fun35860 }
 1438695: case 307:
 1438696:                             if(!(r3 !== r5)) { _fun35860_ip = 555; continue _fun35860 }
 1438697: case 314:
 1438698:                             if(!(r3 !== r4)) { _fun35860_ip = 536; continue _fun35860 }
 1438699: case 321:
 1438700:                             r58 = _closure1_slot19;
 1438701:                             r59 = _closure1_slot20;
 1438702:                             _env_r59_slot137 = r40;
 1438703:                             r59 = _env_r59_slot38;
 1438704:                             r60 = r59.getCameraMode;
 1438705:                             r59 = _env_r58_slot1;
 1438706:                             r59 = r60.bind(r55)(r59);
 1438707:                             _env_r58_slot73 = r59;
 1438708:                             r58 = _env_r58_slot73;
END SOURCE EXCERPT

## Function: checkpointRecording

Occurrences: 932803

### Occurrence 1 (source line 932803)

SOURCE EXCERPT
  932795:             r12 = function() { // Original name: get, environment: r5
  932796:                 r0 = _closure0_slot19;
  932797:                 return r0;
  932798:             };
  932799:             r13[1] = r12;
  932800:             r12 = 'recordNewData';
  932801:             r12 = r14.bind(r15)(r9, r12, r13);
  932802:             r9['getRecordingMeta'] = r11;
  932803:             r11 = async function(a0) { // Original name: checkpointRecording, environment: r5
  932804:                 r0 = undefined;
  932805:                 r1 = undefined;
  932806:                 r1 = arguments;
  932807:                 r4 = r1;
  932808:                 r3 = makeAsyncIterator;
  932809:                 r2 = function* (a0) { // Original name: ?anon_2_checkpointRecording, environment: r1
  932810:                     r2 = a0;
  932811:                     var _closure1_slot0 = r2;
  932812:                     r0 = 0;
  932813:                     var _closure1_slot3 = r0;
  932814:                     var _closure1_slot4 = r0;
  932815:                     r1 = function* (a0) { // Original name: ?anon_2_checkpointRecording, environment: r1
  932816:                         _fun34557: for(var _fun34557_ip = 0; ; ) switch(_fun34557_ip) {
  932817: case 0:
  932818:                             r0 = _closure1_slot4;
  932819:                             r2 = r0;
  932820:                             r4 = 2;
  932821:                             if(!(r0 !== r4)) { _fun34557_ip = 800; continue _fun34557 }
  932822: case 20:
  932823:                             r0 = arguments[1];
  932824:                             r3 = a0;
  932825:                             r5 = r2;
  932826:                             r6 = 3;
  932827:                             if(!(r5 !== r6)) { _fun34557_ip = 763; continue _fun34557 }
  932828: case 39: // try_start_0
  932829:                             r2 = r4;
  932830:                             _closure1_slot4 = r4;
  932831:                             r7 = _closure1_slot3;
  932832:                             r10 = 0;
  932833:                             if(!(r10 !== r7)) { _fun34557_ip = 521; continue _fun34557 }
  932834: case 59:
  932835:                             r5 = 1;
  932836:                             if(!(r5 !== r7)) { _fun34557_ip = 391; continue _fun34557 }
  932837: case 69:
  932838:                             if(!(r4 !== r7)) { _fun34557_ip = 277; continue _fun34557 }
  932839: case 76:
  932840:                             if(!(r6 !== r7)) { _fun34557_ip = 238; continue _fun34557 }
  932841: case 83:
  932842:                             if(!(r3 !== r5)) { _fun34557_ip = 229; continue _fun34557 }
  932843: case 90:
  932844:                             if(!(r3 !== r4)) { _fun34557_ip = 210; continue _fun34557 }
  932845: case 94:
  932846:                             r7 = _closure1_slot1;
  932847:                             r8 = _closure1_slot2;
  932848:                             r9 = _env_r8_slot39;
  932849:                             r9 = r9.bind(r10)();
  932850:                             r11 = _env_r8_slot2;
  932851:                             r10 = r11.captureMessage;
  932852:                             r9 = {'level': 'info', 'extra': null};
  932853:                             r8 = {'duration': null};
  932854:                             r12 = _env_r7_slot2;
  932855:                             r12 = r12.duration;
  932856:                             r13 = -r12;
  932857:                             r12 = 1000;
  932858:                             r12 = r13 / r12;
  932859:                             r8[0] = r12;
  932860:                             r14 = _env_r7_slot0;
  932861:                             r15 = r8;
  932862:                             r12 = copyDataProperties(r16, r15);
  932863:                             r9[1] = r8;
  932864:                             r8 = 'Checkpoint';
  932865:                             r8 = r10.bind(r11)(r8, r9);
  932866:                             r8 = _env_r7_slot2;
  932867:                             r2 = r6;
  932868:                             _closure1_slot4 = r6;
  932869: case 198: // try_end0
  932870:                             r7 = {'value': null, 'done': true};
  932871:                             r7[0] = r8;
  932872:                             return r7;
  932873: case 210: // try_start_1
  932874:                             r2 = r6;
  932875:                             _closure1_slot4 = r6;
  932876: case 217: // try_end1
  932877:                             r7 = {'value': null, 'done': true};
  932878:                             r7[0] = r0;
  932879:                             return r7;
  932880: case 229: // try_start_2
  932881:                             r2 = r6;
  932882:                             _closure1_slot4 = r6;
  932883:                             throw r0;
  932884: case 238:
  932885:                             if(!(r3 !== r5)) { _fun34557_ip = 268; continue _fun34557 }
  932886: case 242:
  932887:                             if(!(r3 === r4)) { _fun34557_ip = 602; continue _fun34557 }
  932888: case 249:
  932889:                             r2 = r6;
  932890:                             _closure1_slot4 = r6;
  932891: case 256: // try_end2
  932892:                             r7 = {'value': null, 'done': true};
  932893:                             r7[0] = r0;
  932894:                             return r7;
  932895: case 268: // try_start_3
  932896:                             r2 = r6;
  932897:                             _closure1_slot4 = r6;
  932898:                             throw r0;
  932899: case 277:
  932900:                             if(!(r3 !== r5)) { _fun34557_ip = 382; continue _fun34557 }
  932901: case 281:
  932902:                             if(!(r3 !== r4)) { _fun34557_ip = 363; continue _fun34557 }
  932903: case 285:
  932904:                             r7 = _closure1_slot1;
  932905:                             r10 = _closure1_slot2;
  932906:                             r8 = global;
  932907:                             r9 = r8.Promise;
  932908:                             r8 = r9.all;
  932909:                             r10 = _env_r10_slot37;
  932910:                             r11 = r10.enabledSensors;
  932911:                             r10 = r11.map;
  932912:                             r7 = async function(a0) { // Environment: r7
  932913:                                 r0 = undefined;
  932914:                                 r1 = undefined;
  932915:                                 r1 = arguments;
  932916:                                 r4 = r1;
  932917:                                 r3 = makeAsyncIterator;
  932918:                                 r2 = function* (a0) { // Original name: ?anon_0_, environment: r1
  932919:                                     r2 = a0;
  932920:                                     var _closure0_slot0 = r2;
  932921:                                     r0 = 0;
  932922:                                     var _closure0_slot3 = r0;
  932923:                                     var _closure0_slot4 = r0;
  932924:                                     r1 = function* (a0) { // Original name: ?anon_0_, environment: r1
  932925:                                         _fun39498: for(var _fun39498_ip = 0; ; ) switch(_fun39498_ip) {
  932926: case 0:
  932927:                                             r0 = _closure0_slot4;
  932928:                                             r2 = r0;
  932929:                                             r4 = 2;
  932930:                                             if(!(r0 !== r4)) { _fun39498_ip = 434; continue _fun39498 }
  932931: case 20:
  932932:                                             r0 = arguments[1];
  932933:                                             r3 = a0;
END SOURCE EXCERPT

## Function: writePerSegmentFiles

Occurrences: 1441680

### Occurrence 1 (source line 1441680)

SOURCE EXCERPT
 1441672:                     };
 1441673:                     return r1;
 1441674:                 };
 1441675:                 r1 = this;
 1441676:                 r1 = r3.bind(r0)(r2, r1, r4);
 1441677:                 return r1;
 1441678:             };
 1441679:             var _closure0_slot149 = r7;
 1441680:             r7 = function() { // Original name: writePerSegmentFiles, environment: r6
 1441681:                 r1 = global;
 1441682:                 r2 = r1.Promise;
 1441683:                 r1 = r2.all;
 1441684:                 r4 = _closure0_slot141;
 1441685:                 r3 = r4.map;
 1441686:                 r0 = function(a0) { // Environment: r0
 1441687:                     r0 = a0;
 1441688:                     r2 = _closure0_slot19;
 1441689:                     r2 = r2.default;
 1441690:                     r4 = r2.fs;
 1441691:                     r3 = r4.createFile;
 1441692:                     r13 = _closure0_slot71;
 1441693:                     r1 = _closure0_slot15;
 1441694:                     r11 = r1.curFileDir;
 1441695:                     r9 = r0.name;
 1441696:                     r1 = global;
 1441697:                     r1 = r1.HermesInternal;
 1441698:                     r5 = r1.concat;
 1441699:                     r2 = '/';
 1441700:                     r14 = '';
 1441701:                     r12 = r2;
 1441702:                     r10 = r2;
 1441703:                     r2 = r15[r5](r14, r13, r12, r11, r10, r9);
 1441704:                     r1 = r0.content;
 1441705:                     r0 = 'utf8';
 1441706:                     r0 = r3.bind(r4)(r2, r1, r0);
 1441707:                     return r0;
 1441708:                 };
 1441709:                 r0 = r3.bind(r4)(r0);
 1441710:                 r0 = r1.bind(r2)(r0);
 1441711:                 return r0;
 1441712:             };
 1441713:             var _closure0_slot150 = r7;
 1441714:             r7 = function(a0, a1) { // Original name: segmentTitle, environment: r6
 1441715:                 _fun21599: for(var _fun21599_ip = 0; ; ) switch(_fun21599_ip) {
 1441716: case 0:
 1441717:                     r1 = a0;
 1441718:                     r3 = r1.toString;
 1441719:                     r6 = r3.bind(r1)();
 1441720:                     r5 = r6.padStart;
 1441721:                     r3 = '0';
 1441722:                     r0 = 3;
 1441723:                     r7 = r5.bind(r6)(r0, r3);
 1441724:                     r6 = _closure0_slot133;
 1441725:                     r1 = null;
 1441726:                     if(!(r6 == r1)) { _fun21599_ip = 96; continue _fun21599 }
 1441727: case 44:
 1441728:                     r3 = a1;
 1441729:                     r4 = _closure0_slot38;
 1441730:                     r4 = r4.toDateString;
 1441731:                     r5 = global;
 1441732:                     r8 = r5.Date;
 1441733:                     r11 = r3.date;
 1441734:                     r5 = Object.create(r8.prototype);
 1441735:                     r12 = r5;
 1441736:                     r3 = new r13[r8](r12, r11);
 1441737:                     r2 = false;
 1441738:                     r1 = undefined;
 1441739:                     r3 = r3 instanceof Object ? r3 : r5;
 1441740:                     r6 = r4.bind(r1)(r3, r2);
 1441741: case 96:
 1441742:                     r3 = global;
 1441743:                     r3 = r3.HermesInternal;
 1441744:                     r5 = r3.concat;
 1441745:                     r4 = ' - ';
 1441746:                     r3 = '';
 1441747:                     r3 = r5.bind(r3)(r7, r4, r6);
 1441748:                     return r3;
 1441749:                 }
 1441750:             };
 1441751:             var _closure0_slot151 = r7;
 1441752:             r7 = async function(a0, a1) { // Original name: checkpoint, environment: r6
 1441753:                 r0 = undefined;
 1441754:                 r2 = undefined;
 1441755:                 r2 = arguments;
 1441756:                 r4 = r2;
 1441757:                 r3 = makeAsyncIterator;
 1441758:                 r2 = function* (a0, a1) { // Original name: ?anon_0_checkpoint, environment: r2
 1441759:                     r2 = a0;
 1441760:                     var _closure1_slot0 = r2;
 1441761:                     r2 = a1;
 1441762:                     var _closure1_slot1 = r2;
 1441763:                     r0 = 0;
 1441764:                     var _closure1_slot3 = r0;
 1441765:                     var _closure1_slot6 = r0;
 1441766:                     var _closure1_slot5 = r0;
 1441767:                     r1 = function* (a0, a1) { // Original name: ?anon_0_checkpoint, environment: r1
 1441768:                         _fun35861: for(var _fun35861_ip = 0; ; ) switch(_fun35861_ip) {
 1441769: case 0:
 1441770:                             r0 = _closure1_slot6;
 1441771:                             r2 = r0;
 1441772:                             r4 = 2;
 1441773:                             if(!(r0 !== r4)) { _fun35861_ip = 364; continue _fun35861 }
 1441774: case 20:
 1441775:                             r0 = a1;
 1441776:                             r3 = a0;
 1441777:                             r12 = r2;
 1441778:                             r7 = 3;
 1441779:                             r5 = 1;
 1441780:                             r11 = 0;
 1441781:                             r10 = undefined;
 1441782:                             r8 = null;
 1441783:                             if(!(r12 !== r7)) { _fun35861_ip = 330; continue _fun35861 }
 1441784: case 51: // try_start_0
 1441785:                             r2 = r4;
 1441786:                             _closure1_slot6 = r4;
 1441787:                             r12 = _closure1_slot3;
 1441788:                             if(!(r11 !== r12)) { _fun35861_ip = 170; continue _fun35861 }
 1441789: case 66:
 1441790:                             if(!(r5 !== r12)) { _fun35861_ip = 149; continue _fun35861 }
 1441791: case 70:
 1441792:                             if(!(r3 !== r5)) { _fun35861_ip = 140; continue _fun35861 }
 1441793: case 74:
 1441794:                             if(!(r3 !== r4)) { _fun35861_ip = 109; continue _fun35861 }
 1441795: case 78:
 1441796:                             _closure1_slot5 = r11;
 1441797:                             r12 = _closure1_slot2;
 1441798:                             _env_r12_slot140 = r8;
 1441799:                             r2 = r7;
 1441800:                             _closure1_slot6 = r7;
 1441801: case 97: // try_end0
 1441802:                             r12 = {'value': undefined, 'done': true};
 1441803:                             return r12;
 1441804: case 109: // try_start_1
 1441805:                             _closure1_slot5 = r11;
 1441806:                             r12 = _closure1_slot2;
 1441807:                             _env_r12_slot140 = r8;
 1441808:                             r2 = r7;
 1441809:                             _closure1_slot6 = r7;
 1441810: case 128: // try_end1
END SOURCE EXCERPT

## Function: segmentTitle

Occurrences: 1441714

### Occurrence 1 (source line 1441714)

SOURCE EXCERPT
 1441706:                     r0 = r3.bind(r4)(r2, r1, r0);
 1441707:                     return r0;
 1441708:                 };
 1441709:                 r0 = r3.bind(r4)(r0);
 1441710:                 r0 = r1.bind(r2)(r0);
 1441711:                 return r0;
 1441712:             };
 1441713:             var _closure0_slot150 = r7;
 1441714:             r7 = function(a0, a1) { // Original name: segmentTitle, environment: r6
 1441715:                 _fun21599: for(var _fun21599_ip = 0; ; ) switch(_fun21599_ip) {
 1441716: case 0:
 1441717:                     r1 = a0;
 1441718:                     r3 = r1.toString;
 1441719:                     r6 = r3.bind(r1)();
 1441720:                     r5 = r6.padStart;
 1441721:                     r3 = '0';
 1441722:                     r0 = 3;
 1441723:                     r7 = r5.bind(r6)(r0, r3);
 1441724:                     r6 = _closure0_slot133;
 1441725:                     r1 = null;
 1441726:                     if(!(r6 == r1)) { _fun21599_ip = 96; continue _fun21599 }
 1441727: case 44:
 1441728:                     r3 = a1;
 1441729:                     r4 = _closure0_slot38;
 1441730:                     r4 = r4.toDateString;
 1441731:                     r5 = global;
 1441732:                     r8 = r5.Date;
 1441733:                     r11 = r3.date;
 1441734:                     r5 = Object.create(r8.prototype);
 1441735:                     r12 = r5;
 1441736:                     r3 = new r13[r8](r12, r11);
 1441737:                     r2 = false;
 1441738:                     r1 = undefined;
 1441739:                     r3 = r3 instanceof Object ? r3 : r5;
 1441740:                     r6 = r4.bind(r1)(r3, r2);
 1441741: case 96:
 1441742:                     r3 = global;
 1441743:                     r3 = r3.HermesInternal;
 1441744:                     r5 = r3.concat;
 1441745:                     r4 = ' - ';
 1441746:                     r3 = '';
 1441747:                     r3 = r5.bind(r3)(r7, r4, r6);
 1441748:                     return r3;
 1441749:                 }
 1441750:             };
 1441751:             var _closure0_slot151 = r7;
 1441752:             r7 = async function(a0, a1) { // Original name: checkpoint, environment: r6
 1441753:                 r0 = undefined;
 1441754:                 r2 = undefined;
 1441755:                 r2 = arguments;
 1441756:                 r4 = r2;
 1441757:                 r3 = makeAsyncIterator;
 1441758:                 r2 = function* (a0, a1) { // Original name: ?anon_0_checkpoint, environment: r2
 1441759:                     r2 = a0;
 1441760:                     var _closure1_slot0 = r2;
 1441761:                     r2 = a1;
 1441762:                     var _closure1_slot1 = r2;
 1441763:                     r0 = 0;
 1441764:                     var _closure1_slot3 = r0;
 1441765:                     var _closure1_slot6 = r0;
 1441766:                     var _closure1_slot5 = r0;
 1441767:                     r1 = function* (a0, a1) { // Original name: ?anon_0_checkpoint, environment: r1
 1441768:                         _fun35861: for(var _fun35861_ip = 0; ; ) switch(_fun35861_ip) {
 1441769: case 0:
 1441770:                             r0 = _closure1_slot6;
 1441771:                             r2 = r0;
 1441772:                             r4 = 2;
 1441773:                             if(!(r0 !== r4)) { _fun35861_ip = 364; continue _fun35861 }
 1441774: case 20:
 1441775:                             r0 = a1;
 1441776:                             r3 = a0;
 1441777:                             r12 = r2;
 1441778:                             r7 = 3;
 1441779:                             r5 = 1;
 1441780:                             r11 = 0;
 1441781:                             r10 = undefined;
 1441782:                             r8 = null;
 1441783:                             if(!(r12 !== r7)) { _fun35861_ip = 330; continue _fun35861 }
 1441784: case 51: // try_start_0
 1441785:                             r2 = r4;
 1441786:                             _closure1_slot6 = r4;
 1441787:                             r12 = _closure1_slot3;
 1441788:                             if(!(r11 !== r12)) { _fun35861_ip = 170; continue _fun35861 }
 1441789: case 66:
 1441790:                             if(!(r5 !== r12)) { _fun35861_ip = 149; continue _fun35861 }
 1441791: case 70:
 1441792:                             if(!(r3 !== r5)) { _fun35861_ip = 140; continue _fun35861 }
 1441793: case 74:
 1441794:                             if(!(r3 !== r4)) { _fun35861_ip = 109; continue _fun35861 }
 1441795: case 78:
 1441796:                             _closure1_slot5 = r11;
 1441797:                             r12 = _closure1_slot2;
 1441798:                             _env_r12_slot140 = r8;
 1441799:                             r2 = r7;
 1441800:                             _closure1_slot6 = r7;
 1441801: case 97: // try_end0
 1441802:                             r12 = {'value': undefined, 'done': true};
 1441803:                             return r12;
 1441804: case 109: // try_start_1
 1441805:                             _closure1_slot5 = r11;
 1441806:                             r12 = _closure1_slot2;
 1441807:                             _env_r12_slot140 = r8;
 1441808:                             r2 = r7;
 1441809:                             _closure1_slot6 = r7;
 1441810: case 128: // try_end1
 1441811:                             r12 = {'value': null, 'done': true};
 1441812:                             r12[0] = r0;
 1441813:                             return r12;
 1441814: case 140: // try_start_2
 1441815:                             r2 = r7;
 1441816:                             _closure1_slot6 = r7;
 1441817:                             throw r0;
 1441818: case 149:
 1441819:                             r13 = _closure1_slot2;
 1441820:                             r12 = _closure1_slot4;
 1441821:                             r6 = r12;
 1441822:                             _closure1_slot5 = r11;
 1441823:                             _env_r13_slot140 = r8;
 1441824:                             throw r12;
 1441825: case 170:
 1441826:                             if(!(r3 !== r5)) { _fun35861_ip = 286; continue _fun35861 }
 1441827: case 174:
 1441828:                             if(!(r3 !== r4)) { _fun35861_ip = 267; continue _fun35861 }
 1441829: case 178:
 1441830:                             var _closure1_slot2 = r9;
 1441831:                             r14 = _closure1_slot0;
 1441832:                             r13 = _closure1_slot1;
 1441833:                             r12 = _closure0_slot67;
 1441834:                             r12 = r12.isRecording;
 1441835:                             if(r12) { _fun35861_ip = 222; continue _fun35861 }
 1441836: case 203:
 1441837:                             r2 = r7;
 1441838:                             _closure1_slot6 = r7;
 1441839: case 210: // try_end2
 1441840:                             r12 = {'value': undefined, 'done': true};
 1441841:                             return r12;
 1441842: case 222: // try_start_3
 1441843:                             r12 = _closure0_slot153;
 1441844:                             r12 = r12.bind(r10)(r14, r13);
END SOURCE EXCERPT

## Function: checkpoint

Occurrences: 932803, 1172118, 1172153, 1441752

### Occurrence 1 (source line 932803)

SOURCE EXCERPT
  932795:             r12 = function() { // Original name: get, environment: r5
  932796:                 r0 = _closure0_slot19;
  932797:                 return r0;
  932798:             };
  932799:             r13[1] = r12;
  932800:             r12 = 'recordNewData';
  932801:             r12 = r14.bind(r15)(r9, r12, r13);
  932802:             r9['getRecordingMeta'] = r11;
  932803:             r11 = async function(a0) { // Original name: checkpointRecording, environment: r5
  932804:                 r0 = undefined;
  932805:                 r1 = undefined;
  932806:                 r1 = arguments;
  932807:                 r4 = r1;
  932808:                 r3 = makeAsyncIterator;
  932809:                 r2 = function* (a0) { // Original name: ?anon_2_checkpointRecording, environment: r1
  932810:                     r2 = a0;
  932811:                     var _closure1_slot0 = r2;
  932812:                     r0 = 0;
  932813:                     var _closure1_slot3 = r0;
  932814:                     var _closure1_slot4 = r0;
  932815:                     r1 = function* (a0) { // Original name: ?anon_2_checkpointRecording, environment: r1
  932816:                         _fun34557: for(var _fun34557_ip = 0; ; ) switch(_fun34557_ip) {
  932817: case 0:
  932818:                             r0 = _closure1_slot4;
  932819:                             r2 = r0;
  932820:                             r4 = 2;
  932821:                             if(!(r0 !== r4)) { _fun34557_ip = 800; continue _fun34557 }
  932822: case 20:
  932823:                             r0 = arguments[1];
  932824:                             r3 = a0;
  932825:                             r5 = r2;
  932826:                             r6 = 3;
  932827:                             if(!(r5 !== r6)) { _fun34557_ip = 763; continue _fun34557 }
  932828: case 39: // try_start_0
  932829:                             r2 = r4;
  932830:                             _closure1_slot4 = r4;
  932831:                             r7 = _closure1_slot3;
  932832:                             r10 = 0;
  932833:                             if(!(r10 !== r7)) { _fun34557_ip = 521; continue _fun34557 }
  932834: case 59:
  932835:                             r5 = 1;
  932836:                             if(!(r5 !== r7)) { _fun34557_ip = 391; continue _fun34557 }
  932837: case 69:
  932838:                             if(!(r4 !== r7)) { _fun34557_ip = 277; continue _fun34557 }
  932839: case 76:
  932840:                             if(!(r6 !== r7)) { _fun34557_ip = 238; continue _fun34557 }
  932841: case 83:
  932842:                             if(!(r3 !== r5)) { _fun34557_ip = 229; continue _fun34557 }
  932843: case 90:
  932844:                             if(!(r3 !== r4)) { _fun34557_ip = 210; continue _fun34557 }
  932845: case 94:
  932846:                             r7 = _closure1_slot1;
  932847:                             r8 = _closure1_slot2;
  932848:                             r9 = _env_r8_slot39;
  932849:                             r9 = r9.bind(r10)();
  932850:                             r11 = _env_r8_slot2;
  932851:                             r10 = r11.captureMessage;
  932852:                             r9 = {'level': 'info', 'extra': null};
  932853:                             r8 = {'duration': null};
  932854:                             r12 = _env_r7_slot2;
  932855:                             r12 = r12.duration;
  932856:                             r13 = -r12;
  932857:                             r12 = 1000;
  932858:                             r12 = r13 / r12;
  932859:                             r8[0] = r12;
  932860:                             r14 = _env_r7_slot0;
  932861:                             r15 = r8;
  932862:                             r12 = copyDataProperties(r16, r15);
  932863:                             r9[1] = r8;
  932864:                             r8 = 'Checkpoint';
  932865:                             r8 = r10.bind(r11)(r8, r9);
  932866:                             r8 = _env_r7_slot2;
  932867:                             r2 = r6;
  932868:                             _closure1_slot4 = r6;
  932869: case 198: // try_end0
  932870:                             r7 = {'value': null, 'done': true};
  932871:                             r7[0] = r8;
  932872:                             return r7;
  932873: case 210: // try_start_1
  932874:                             r2 = r6;
  932875:                             _closure1_slot4 = r6;
  932876: case 217: // try_end1
  932877:                             r7 = {'value': null, 'done': true};
  932878:                             r7[0] = r0;
  932879:                             return r7;
  932880: case 229: // try_start_2
  932881:                             r2 = r6;
  932882:                             _closure1_slot4 = r6;
  932883:                             throw r0;
  932884: case 238:
  932885:                             if(!(r3 !== r5)) { _fun34557_ip = 268; continue _fun34557 }
  932886: case 242:
  932887:                             if(!(r3 === r4)) { _fun34557_ip = 602; continue _fun34557 }
  932888: case 249:
  932889:                             r2 = r6;
  932890:                             _closure1_slot4 = r6;
  932891: case 256: // try_end2
  932892:                             r7 = {'value': null, 'done': true};
  932893:                             r7[0] = r0;
  932894:                             return r7;
  932895: case 268: // try_start_3
  932896:                             r2 = r6;
  932897:                             _closure1_slot4 = r6;
  932898:                             throw r0;
  932899: case 277:
  932900:                             if(!(r3 !== r5)) { _fun34557_ip = 382; continue _fun34557 }
  932901: case 281:
  932902:                             if(!(r3 !== r4)) { _fun34557_ip = 363; continue _fun34557 }
  932903: case 285:
  932904:                             r7 = _closure1_slot1;
  932905:                             r10 = _closure1_slot2;
  932906:                             r8 = global;
  932907:                             r9 = r8.Promise;
  932908:                             r8 = r9.all;
  932909:                             r10 = _env_r10_slot37;
  932910:                             r11 = r10.enabledSensors;
  932911:                             r10 = r11.map;
  932912:                             r7 = async function(a0) { // Environment: r7
  932913:                                 r0 = undefined;
  932914:                                 r1 = undefined;
  932915:                                 r1 = arguments;
  932916:                                 r4 = r1;
  932917:                                 r3 = makeAsyncIterator;
  932918:                                 r2 = function* (a0) { // Original name: ?anon_0_, environment: r1
  932919:                                     r2 = a0;
  932920:                                     var _closure0_slot0 = r2;
  932921:                                     r0 = 0;
  932922:                                     var _closure0_slot3 = r0;
  932923:                                     var _closure0_slot4 = r0;
  932924:                                     r1 = function* (a0) { // Original name: ?anon_0_, environment: r1
  932925:                                         _fun39498: for(var _fun39498_ip = 0; ; ) switch(_fun39498_ip) {
  932926: case 0:
  932927:                                             r0 = _closure0_slot4;
  932928:                                             r2 = r0;
  932929:                                             r4 = 2;
  932930:                                             if(!(r0 !== r4)) { _fun39498_ip = 434; continue _fun39498 }
  932931: case 20:
  932932:                                             r0 = arguments[1];
  932933:                                             r3 = a0;
END SOURCE EXCERPT

### Occurrence 2 (source line 1172118)

SOURCE EXCERPT
 1172110:                 r3 = r1.i18n;
 1172111:                 r2 = r3.t;
 1172112:                 r1 = 'settings.recordingMechanism.keepAwakeOn';
 1172113:                 r1 = r2.bind(r3)(r1);
 1172114:                 r0[1] = r1;
 1172115:                 return r0;
 1172116:             };
 1172117:             var _closure0_slot68 = r2;
 1172118:             r2 = function(a0) { // Original name: checkpointIntervalLabel, environment: r3
 1172119:                 _fun18669: for(var _fun18669_ip = 0; ; ) switch(_fun18669_ip) {
 1172120: case 0:
 1172121:                     r1 = a0;
 1172122:                     r0 = 1;
 1172123:                     if(!(r1 !== r0)) { _fun18669_ip = 49; continue _fun18669 }
 1172124: case 13:
 1172125:                     r3 = _closure0_slot36;
 1172126:                     r5 = r3.i18n;
 1172127:                     r4 = r5.t;
 1172128:                     r3 = {'value': null};
 1172129:                     r3[0] = r1;
 1172130:                     r1 = 'settings.checkpoint.hours';
 1172131:                     r1 = r4.bind(r5)(r1, r3);
 1172132:                     _fun18669_ip = 72; continue _fun18669;
 1172133: case 49:
 1172134:                     r2 = _closure0_slot36;
 1172135:                     r4 = r2.i18n;
 1172136:                     r3 = r4.t;
 1172137:                     r2 = 'settings.checkpoint.hour';
 1172138:                     r1 = r3.bind(r4)(r2);
 1172139: case 72:
 1172140:                     return r1;
 1172141:                 }
 1172142:             };
 1172143:             var _closure0_slot69 = r2;
 1172144:             r2 = function() { // Original name: getCheckpointIntervalOptions, environment: r3
 1172145:                 r1 = _closure0_slot26;
 1172146:                 r2 = r1.CHECKPOINT_HOUR_PRESETS;
 1172147:                 r1 = r2.map;
 1172148:                 r0 = _closure0_slot69;
 1172149:                 r0 = r1.bind(r2)(r0);
 1172150:                 return r0;
 1172151:             };
 1172152:             var _closure0_slot70 = r2;
 1172153:             r2 = function(a0) { // Original name: checkpointModeLabel, environment: r3
 1172154:                 _fun18671: for(var _fun18671_ip = 0; ; ) switch(_fun18671_ip) {
 1172155: case 0:
 1172156:                     r2 = 'Time of Day';
 1172157:                     r0 = a0;
 1172158:                     if(!(r0 !== r2)) { _fun18671_ip = 39; continue _fun18671 }
 1172159: case 14:
 1172160:                     r0 = _closure0_slot36;
 1172161:                     r3 = r0.i18n;
 1172162:                     r2 = r3.t;
 1172163:                     r0 = 'settings.checkpoint.modeRelative';
 1172164:                     r0 = r2.bind(r3)(r0);
 1172165:                     _fun18671_ip = 62; continue _fun18671;
 1172166: case 39:
 1172167:                     r1 = _closure0_slot36;
 1172168:                     r3 = r1.i18n;
 1172169:                     r2 = r3.t;
 1172170:                     r1 = 'settings.checkpoint.modeTimeOfDay';
 1172171:                     r0 = r2.bind(r3)(r1);
 1172172: case 62:
 1172173:                     return r0;
 1172174:                 }
 1172175:             };
 1172176:             var _closure0_slot71 = r2;
 1172177:             r2 = function() { // Original name: getCheckpointModeOptions, environment: r3
 1172178:                 r1 = _closure0_slot26;
 1172179:                 r2 = r1.CHECKPOINT_MODES;
 1172180:                 r1 = r2.map;
 1172181:                 r0 = _closure0_slot71;
 1172182:                 r0 = r1.bind(r2)(r0);
 1172183:                 return r0;
 1172184:             };
 1172185:             var _closure0_slot72 = r2;
 1172186:             r2 = function() { // Original name: getWorkflowOptions, environment: r3
 1172187:                 r1 = _closure0_slot36;
 1172188:                 r3 = r1.i18n;
 1172189:                 r2 = r3.t;
 1172190:                 r0 = 'settings.workflow.workflowClassic';
 1172191:                 r2 = r2.bind(r3)(r0);
 1172192:                 r0 = new Array(2);
 1172193:                 r0[0] = r2;
 1172194:                 r3 = r1.i18n;
 1172195:                 r2 = r3.t;
 1172196:                 r1 = 'settings.workflow.workflowIntegrated';
 1172197:                 r1 = r2.bind(r3)(r1);
 1172198:                 r0[1] = r1;
 1172199:                 return r0;
 1172200:             };
 1172201:             var _closure0_slot73 = r2;
 1172202:             r2 = function() { // Original name: getWorkflowValMap, environment: r3
 1172203:                 r0 = {'Classic': null, 'Integrated': null};
 1172204:                 r1 = _closure0_slot36;
 1172205:                 r4 = r1.i18n;
 1172206:                 r3 = r4.t;
 1172207:                 r2 = 'settings.workflow.workflowClassic';
 1172208:                 r2 = r3.bind(r4)(r2);
 1172209:                 r0[0] = r2;
 1172210:                 r3 = r1.i18n;
 1172211:                 r2 = r3.t;
 1172212:                 r1 = 'settings.workflow.workflowIntegrated';
 1172213:                 r1 = r2.bind(r3)(r1);
 1172214:                 r0[1] = r1;
 1172215:                 return r0;
 1172216:             };
 1172217:             var _closure0_slot74 = r2;
 1172218:             r2 = function() { // Original name: getCameraTypeOptions, environment: r3
 1172219:                 r1 = _closure0_slot36;
 1172220:                 r3 = r1.i18n;
 1172221:                 r2 = r3.t;
 1172222:                 r0 = 'settings.camera.cameraTypeFront';
 1172223:                 r2 = r2.bind(r3)(r0);
 1172224:                 r0 = new Array(2);
 1172225:                 r0[0] = r2;
 1172226:                 r3 = r1.i18n;
 1172227:                 r2 = r3.t;
 1172228:                 r1 = 'settings.camera.cameraTypeRear';
 1172229:                 r1 = r2.bind(r3)(r1);
 1172230:                 r0[1] = r1;
 1172231:                 return r0;
 1172232:             };
 1172233:             var _closure0_slot75 = r2;
 1172234:             r2 = function() { // Original name: getCameraTypeValMap, environment: r3
 1172235:                 r0 = {'Front': null, 'Rear': null};
 1172236:                 r1 = _closure0_slot36;
 1172237:                 r4 = r1.i18n;
 1172238:                 r3 = r4.t;
 1172239:                 r2 = 'settings.camera.cameraTypeFront';
 1172240:                 r2 = r3.bind(r4)(r2);
 1172241:                 r0[0] = r2;
 1172242:                 r3 = r1.i18n;
 1172243:                 r2 = r3.t;
 1172244:                 r1 = 'settings.camera.cameraTypeRear';
 1172245:                 r1 = r2.bind(r3)(r1);
 1172246:                 r0[1] = r1;
 1172247:                 return r0;
 1172248:             };
END SOURCE EXCERPT

### Occurrence 3 (source line 1172153)

SOURCE EXCERPT
 1172145:                 r1 = _closure0_slot26;
 1172146:                 r2 = r1.CHECKPOINT_HOUR_PRESETS;
 1172147:                 r1 = r2.map;
 1172148:                 r0 = _closure0_slot69;
 1172149:                 r0 = r1.bind(r2)(r0);
 1172150:                 return r0;
 1172151:             };
 1172152:             var _closure0_slot70 = r2;
 1172153:             r2 = function(a0) { // Original name: checkpointModeLabel, environment: r3
 1172154:                 _fun18671: for(var _fun18671_ip = 0; ; ) switch(_fun18671_ip) {
 1172155: case 0:
 1172156:                     r2 = 'Time of Day';
 1172157:                     r0 = a0;
 1172158:                     if(!(r0 !== r2)) { _fun18671_ip = 39; continue _fun18671 }
 1172159: case 14:
 1172160:                     r0 = _closure0_slot36;
 1172161:                     r3 = r0.i18n;
 1172162:                     r2 = r3.t;
 1172163:                     r0 = 'settings.checkpoint.modeRelative';
 1172164:                     r0 = r2.bind(r3)(r0);
 1172165:                     _fun18671_ip = 62; continue _fun18671;
 1172166: case 39:
 1172167:                     r1 = _closure0_slot36;
 1172168:                     r3 = r1.i18n;
 1172169:                     r2 = r3.t;
 1172170:                     r1 = 'settings.checkpoint.modeTimeOfDay';
 1172171:                     r0 = r2.bind(r3)(r1);
 1172172: case 62:
 1172173:                     return r0;
 1172174:                 }
 1172175:             };
 1172176:             var _closure0_slot71 = r2;
 1172177:             r2 = function() { // Original name: getCheckpointModeOptions, environment: r3
 1172178:                 r1 = _closure0_slot26;
 1172179:                 r2 = r1.CHECKPOINT_MODES;
 1172180:                 r1 = r2.map;
 1172181:                 r0 = _closure0_slot71;
 1172182:                 r0 = r1.bind(r2)(r0);
 1172183:                 return r0;
 1172184:             };
 1172185:             var _closure0_slot72 = r2;
 1172186:             r2 = function() { // Original name: getWorkflowOptions, environment: r3
 1172187:                 r1 = _closure0_slot36;
 1172188:                 r3 = r1.i18n;
 1172189:                 r2 = r3.t;
 1172190:                 r0 = 'settings.workflow.workflowClassic';
 1172191:                 r2 = r2.bind(r3)(r0);
 1172192:                 r0 = new Array(2);
 1172193:                 r0[0] = r2;
 1172194:                 r3 = r1.i18n;
 1172195:                 r2 = r3.t;
 1172196:                 r1 = 'settings.workflow.workflowIntegrated';
 1172197:                 r1 = r2.bind(r3)(r1);
 1172198:                 r0[1] = r1;
 1172199:                 return r0;
 1172200:             };
 1172201:             var _closure0_slot73 = r2;
 1172202:             r2 = function() { // Original name: getWorkflowValMap, environment: r3
 1172203:                 r0 = {'Classic': null, 'Integrated': null};
 1172204:                 r1 = _closure0_slot36;
 1172205:                 r4 = r1.i18n;
 1172206:                 r3 = r4.t;
 1172207:                 r2 = 'settings.workflow.workflowClassic';
 1172208:                 r2 = r3.bind(r4)(r2);
 1172209:                 r0[0] = r2;
 1172210:                 r3 = r1.i18n;
 1172211:                 r2 = r3.t;
 1172212:                 r1 = 'settings.workflow.workflowIntegrated';
 1172213:                 r1 = r2.bind(r3)(r1);
 1172214:                 r0[1] = r1;
 1172215:                 return r0;
 1172216:             };
 1172217:             var _closure0_slot74 = r2;
 1172218:             r2 = function() { // Original name: getCameraTypeOptions, environment: r3
 1172219:                 r1 = _closure0_slot36;
 1172220:                 r3 = r1.i18n;
 1172221:                 r2 = r3.t;
 1172222:                 r0 = 'settings.camera.cameraTypeFront';
 1172223:                 r2 = r2.bind(r3)(r0);
 1172224:                 r0 = new Array(2);
 1172225:                 r0[0] = r2;
 1172226:                 r3 = r1.i18n;
 1172227:                 r2 = r3.t;
 1172228:                 r1 = 'settings.camera.cameraTypeRear';
 1172229:                 r1 = r2.bind(r3)(r1);
 1172230:                 r0[1] = r1;
 1172231:                 return r0;
 1172232:             };
 1172233:             var _closure0_slot75 = r2;
 1172234:             r2 = function() { // Original name: getCameraTypeValMap, environment: r3
 1172235:                 r0 = {'Front': null, 'Rear': null};
 1172236:                 r1 = _closure0_slot36;
 1172237:                 r4 = r1.i18n;
 1172238:                 r3 = r4.t;
 1172239:                 r2 = 'settings.camera.cameraTypeFront';
 1172240:                 r2 = r3.bind(r4)(r2);
 1172241:                 r0[0] = r2;
 1172242:                 r3 = r1.i18n;
 1172243:                 r2 = r3.t;
 1172244:                 r1 = 'settings.camera.cameraTypeRear';
 1172245:                 r1 = r2.bind(r3)(r1);
 1172246:                 r0[1] = r1;
 1172247:                 return r0;
 1172248:             };
 1172249:             var _closure0_slot76 = r2;
 1172250:             r2 = function() { // Original name: getCameraFlashOptions, environment: r3
 1172251:                 r1 = _closure0_slot36;
 1172252:                 r3 = r1.i18n;
 1172253:                 r2 = r3.t;
 1172254:                 r0 = 'settings.camera.cameraFlashOn';
 1172255:                 r2 = r2.bind(r3)(r0);
 1172256:                 r0 = new Array(3);
 1172257:                 r0[0] = r2;
 1172258:                 r4 = r1.i18n;
 1172259:                 r3 = r4.t;
 1172260:                 r2 = 'settings.camera.cameraFlashOff';
 1172261:                 r2 = r3.bind(r4)(r2);
 1172262:                 r0[1] = r2;
 1172263:                 r3 = r1.i18n;
 1172264:                 r2 = r3.t;
 1172265:                 r1 = 'settings.camera.cameraFlashAuto';
 1172266:                 r1 = r2.bind(r3)(r1);
 1172267:                 r0[2] = r1;
 1172268:                 return r0;
 1172269:             };
 1172270:             var _closure0_slot77 = r2;
 1172271:             r2 = function() { // Original name: getCameraFlashValMap, environment: r3
 1172272:                 r0 = {'On': null, 'Off': null, 'Auto': null};
 1172273:                 r1 = _closure0_slot36;
 1172274:                 r4 = r1.i18n;
 1172275:                 r3 = r4.t;
 1172276:                 r2 = 'settings.camera.cameraFlashOn';
 1172277:                 r2 = r3.bind(r4)(r2);
 1172278:                 r0[0] = r2;
 1172279:                 r4 = r1.i18n;
 1172280:                 r3 = r4.t;
 1172281:                 r2 = 'settings.camera.cameraFlashOff';
 1172282:                 r2 = r3.bind(r4)(r2);
 1172283:                 r0[1] = r2;
END SOURCE EXCERPT

## Function: splitRecording

Occurrences: 1441907

### Occurrence 1 (source line 1441907)

SOURCE EXCERPT
 1441899:                     };
 1441900:                     return r1;
 1441901:                 };
 1441902:                 r1 = this;
 1441903:                 r2 = r3.bind(r0)(r2, r1, r4);
 1441904:                 return r2;
 1441905:             };
 1441906:             var _closure0_slot152 = r7;
 1441907:             r7 = async function(a0, a1) { // Original name: splitRecording, environment: r6
 1441908:                 r0 = undefined;
 1441909:                 r2 = undefined;
 1441910:                 r2 = arguments;
 1441911:                 r4 = r2;
 1441912:                 r3 = makeAsyncIterator;
 1441913:                 r2 = function* (a0, a1) { // Original name: ?anon_0_splitRecording, environment: r2
 1441914:                     r2 = a0;
 1441915:                     var _closure1_slot0 = r2;
 1441916:                     r2 = a1;
 1441917:                     var _closure1_slot1 = r2;
 1441918:                     r0 = 0;
 1441919:                     var _closure1_slot9 = r0;
 1441920:                     var _closure1_slot10 = r0;
 1441921:                     var _closure1_slot8 = r0;
 1441922:                     r1 = function* (a0, a1) { // Original name: ?anon_0_splitRecording, environment: r1
 1441923:                         _fun35862: for(var _fun35862_ip = 0; ; ) switch(_fun35862_ip) {
 1441924: case 0:
 1441925:                             r0 = _closure1_slot10;
 1441926:                             r2 = r0;
 1441927:                             r4 = 2;
 1441928:                             if(!(r0 !== r4)) { _fun35862_ip = 911; continue _fun35862 }
 1441929: case 20:
 1441930:                             r0 = a1;
 1441931:                             r3 = a0;
 1441932:                             r17 = r2;
 1441933:                             r7 = 3;
 1441934:                             r16 = 0;
 1441935:                             r14 = undefined;
 1441936:                             r5 = 1;
 1441937:                             r13 = global;
 1441938:                             r12 = '/Camera';
 1441939:                             r11 = '/';
 1441940:                             r10 = '';
 1441941:                             r9 = 4;
 1441942:                             r8 = null;
 1441943:                             if(!(r17 !== r7)) { _fun35862_ip = 877; continue _fun35862 }
 1441944: case 68: // try_start_0
 1441945:                             r2 = r4;
 1441946:                             _closure1_slot10 = r4;
 1441947:                             r17 = _closure1_slot9;
 1441948:                             if(!(r16 !== r17)) { _fun35862_ip = 732; continue _fun35862 }
 1441949: case 86:
 1441950:                             if(!(r5 !== r17)) { _fun35862_ip = 545; continue _fun35862 }
 1441951: case 93:
 1441952:                             if(!(r4 !== r17)) { _fun35862_ip = 190; continue _fun35862 }
 1441953: case 97:
 1441954:                             if(!(r7 !== r17)) { _fun35862_ip = 147; continue _fun35862 }
 1441955: case 101:
 1441956:                             if(!(r3 !== r5)) { _fun35862_ip = 138; continue _fun35862 }
 1441957: case 105:
 1441958:                             if(!(r3 !== r4)) { _fun35862_ip = 115; continue _fun35862 }
 1441959: case 109:
 1441960:                             _closure1_slot8 = r16;
 1441961:                             _fun35862_ip = 232; continue _fun35862;
 1441962: case 115:
 1441963:                             _closure1_slot8 = r16;
 1441964:                             r2 = r7;
 1441965:                             _closure1_slot10 = r7;
 1441966: case 126: // try_end0
 1441967:                             r17 = {'value': null, 'done': true};
 1441968:                             r17[0] = r0;
 1441969:                             return r17;
 1441970: case 138: // try_start_1
 1441971:                             r2 = r7;
 1441972:                             _closure1_slot10 = r7;
 1441973:                             throw r0;
 1441974: case 147:
 1441975:                             if(!(r3 !== r5)) { _fun35862_ip = 181; continue _fun35862 }
 1441976: case 151:
 1441977:                             if(!(r3 === r4)) { _fun35862_ip = 582; continue _fun35862 }
 1441978: case 158:
 1441979:                             _closure1_slot8 = r16;
 1441980:                             r2 = r7;
 1441981:                             _closure1_slot10 = r7;
 1441982: case 169: // try_end1
 1441983:                             r17 = {'value': null, 'done': true};
 1441984:                             r17[0] = r0;
 1441985:                             return r17;
 1441986: case 181: // try_start_2
 1441987:                             r2 = r7;
 1441988:                             _closure1_slot10 = r7;
 1441989:                             throw r0;
 1441990: case 190:
 1441991:                             r17 = _closure1_slot5;
 1441992:                             r18 = _closure1_slot6;
 1441993:                             r19 = _closure1_slot7;
 1441994:                             r6 = r19;
 1441995:                             _closure1_slot8 = r16;
 1441996:                             _env_r17_slot3 = r19;
 1441997:                             r19 = _env_r18_slot4;
 1441998:                             r18 = r19.captureException;
 1441999:                             r17 = _env_r17_slot3;
 1442000:                             r17 = r18.bind(r19)(r17);
 1442001: case 232:
 1442002:                             r18 = _closure1_slot5;
 1442003:                             r17 = _closure1_slot6;
 1442004:                             r19 = _env_r17_slot138;
 1442005:                             r19 = r19 + r5;
 1442006:                             _env_r17_slot138 = r19;
 1442007:                             r21 = _env_r17_slot139;
 1442008:                             r20 = r21.push;
 1442009:                             r19 = _env_r18_slot2;
 1442010:                             r19 = r19.path;
 1442011:                             r19 = r20.bind(r21)(r19);
 1442012:                             r19 = _env_r18_slot2;
 1442013:                             r21 = _env_r17_slot151;
 1442014:                             r20 = _env_r17_slot138;
 1442015:                             r18 = _env_r18_slot2;
 1442016:                             r18 = r21.bind(r16)(r20, r18);
 1442017:                             r19['title'] = r18;
 1442018:                             r17 = _env_r17_slot134;
 1442019:                             if(!(r17 != r8)) { _fun35862_ip = 359; continue _fun35862 }
 1442020: case 311:
 1442021:                             r18 = _closure1_slot5;
 1442022:                             r17 = _closure1_slot6;
 1442023:                             r18 = _env_r18_slot2;
 1442024:                             r19 = _env_r17_slot134;
 1442025:                             r17 = r19.info;
 1442026:                             r17 = r17.bind(r19)();
 1442027:                             var _closure1_slot2 = r17;
 1442028:                             if(!(r17 == r8)) { _fun35862_ip = 349; continue _fun35862 }
 1442029: case 345:
 1442030:                             _closure1_slot2 = r14;
 1442031: case 349:
 1442032:                             r17 = _closure1_slot2;
 1442033:                             r18['stream'] = r17;
 1442034: case 359:
 1442035:                             r17 = _closure1_slot5;
 1442036:                             r18 = _closure1_slot6;
 1442037:                             r21 = r13.Object;
END SOURCE EXCERPT

## Function: recoverMissingRecordings

Occurrences: 1462225

### Occurrence 1 (source line 1462225)

SOURCE EXCERPT
 1462217:                         r1 = r1.bind(r0)();
 1462218:                         return r0;
 1462219:                     };
 1462220:                     r4 = r6.bind(r7)(r4, r5);
 1462221:                     return r3;
 1462222:                 }
 1462223:             };
 1462224:             var _closure0_slot14 = r3;
 1462225:             r3 = async function(a0) { // Original name: recoverMissingRecordings, environment: r2
 1462226:                 r0 = undefined;
 1462227:                 r2 = undefined;
 1462228:                 r2 = arguments;
 1462229:                 r4 = r2;
 1462230:                 r3 = makeAsyncIterator;
 1462231:                 r2 = function* (a0) { // Original name: ?anon_2_recoverMissingRecordings, environment: r2
 1462232:                     r2 = a0;
 1462233:                     var _closure1_slot0 = r2;
 1462234:                     r0 = 0;
 1462235:                     var _closure1_slot4 = r0;
 1462236:                     var _closure1_slot5 = r0;
 1462237:                     r1 = function* (a0) { // Original name: ?anon_2_recoverMissingRecordings, environment: r1
 1462238:                         _fun35965: for(var _fun35965_ip = 0; ; ) switch(_fun35965_ip) {
 1462239: case 0:
 1462240:                             r0 = _closure1_slot5;
 1462241:                             r2 = r0;
 1462242:                             r4 = 2;
 1462243:                             if(!(r0 !== r4)) { _fun35965_ip = 817; continue _fun35965 }
 1462244: case 20:
 1462245:                             r0 = arguments[1];
 1462246:                             r3 = a0;
 1462247:                             r5 = r2;
 1462248:                             r6 = 3;
 1462249:                             if(!(r5 !== r6)) { _fun35965_ip = 780; continue _fun35965 }
 1462250: case 39: // try_start_0
 1462251:                             r2 = r4;
 1462252:                             _closure1_slot5 = r4;
 1462253:                             r7 = _closure1_slot4;
 1462254:                             r12 = 0;
 1462255:                             if(!(r12 !== r7)) { _fun35965_ip = 626; continue _fun35965 }
 1462256: case 59:
 1462257:                             r5 = 1;
 1462258:                             if(!(r5 !== r7)) { _fun35965_ip = 431; continue _fun35965 }
 1462259: case 69:
 1462260:                             if(!(r3 !== r5)) { _fun35965_ip = 422; continue _fun35965 }
 1462261: case 76:
 1462262:                             if(!(r3 !== r4)) { _fun35965_ip = 403; continue _fun35965 }
 1462263: case 83:
 1462264:                             r8 = _closure1_slot2;
 1462265:                             r10 = r0.filter;
 1462266:                             r7 = undefined;
 1462267:                             r9 = function(a0) { // Environment: r7
 1462268:                                 r0 = null;
 1462269:                                 r1 = a0;
 1462270:                                 r0 = r1 != r0;
 1462271:                                 return r0;
 1462272:                             };
 1462273:                             r9 = r10.bind(r0)(r9);
 1462274:                             _env_r8_slot4 = r9;
 1462275:                             r8 = _env_r8_slot4;
 1462276:                             r8 = r8.length;
 1462277:                             if(!(!(r8 > r12))) { _fun35965_ip = 148; continue _fun35965 }
 1462278: case 121:
 1462279:                             r8 = _closure1_slot2;
 1462280:                             r9 = _env_r8_slot0;
 1462281:                             r2 = r6;
 1462282:                             _closure1_slot5 = r6;
 1462283: case 136: // try_end0
 1462284:                             r8 = {'value': null, 'done': true};
 1462285:                             r8[0] = r9;
 1462286:                             return r8;
 1462287: case 148: // try_start_1
 1462288:                             r8 = _closure1_slot2;
 1462289:                             r9 = _closure1_slot3;
 1462290:                             r10 = true;
 1462291:                             _env_r9_slot12 = r10;
 1462292:                             r10 = _env_r9_slot16;
 1462293:                             r9 = _env_r8_slot4;
 1462294:                             r9 = r10.bind(r7)(r9);
 1462295:                             r10 = _env_r8_slot0;
 1462296:                             r9 = null;
 1462297:                             r11 = r10 == r9;
 1462298:                             r8 = undefined;
 1462299:                             if(r11) { _fun35965_ip = 211; continue _fun35965 }
 1462300: case 190:
 1462301:                             r10 = r10.recordingData;
 1462302:                             r11 = r10 == r9;
 1462303:                             r8 = undefined;
 1462304:                             if(r11) { _fun35965_ip = 211; continue _fun35965 }
 1462305: case 205:
 1462306:                             r8 = r10.audioPaths;
 1462307: case 211:
 1462308:                             if(!(r8 != r9)) { _fun35965_ip = 248; continue _fun35965 }
 1462309: case 215:
 1462310:                             r8 = _closure1_slot2;
 1462311:                             r10 = _closure1_slot3;
 1462312:                             r10 = _env_r10_slot17;
 1462313:                             r8 = _env_r8_slot0;
 1462314:                             r8 = r8.recordingData;
 1462315:                             r8 = r8.audioPaths;
 1462316:                             r8 = r10.bind(r7)(r8);
 1462317: case 248:
 1462318:                             r8 = _closure1_slot2;
 1462319:                             r13 = _env_r8_slot4;
 1462320:                             r11 = r13.find;
 1462321:                             r10 = function(a0) { // Environment: r7
 1462322:                                 r1 = a0;
 1462323:                                 r1 = r1.studyInfo;
 1462324:                                 r0 = null;
 1462325:                                 r0 = r1 != r0;
 1462326:                                 return r0;
 1462327:                             };
 1462328:                             r10 = r11.bind(r13)(r10);
 1462329:                             _env_r8_slot5 = r10;
 1462330:                             r8 = _env_r8_slot5;
 1462331:                             if(!(r8 != r9)) { _fun35965_ip = 299; continue _fun35965 }
 1462332: case 283:
 1462333:                             r8 = _closure1_slot2;
 1462334:                             r9 = _closure1_slot3;
 1462335:                             r8 = _env_r8_slot5;
 1462336:                             _env_r9_slot13 = r8;
 1462337: case 299:
 1462338:                             r10 = _closure1_slot2;
 1462339:                             r8 = {};
 1462340:                             r15 = _env_r10_slot0;
 1462341:                             r16 = r8;
 1462342:                             r9 = copyDataProperties(r17, r16);
 1462343:                             var _closure1_slot1 = r12;
 1462344:                             r15 = _env_r10_slot4;
 1462345:                             r9 = new Array(0);
 1462346:                             r16 = r9;
 1462347:                             r14 = 0;
 1462348:                             r11 = arraySpread(r17, r16, r15);
 1462349:                             _closure1_slot1 = r11;
 1462350:                             r10 = _env_r10_slot0;
 1462351:                             r15 = r10.recordings;
 1462352:                             r14 = _closure1_slot1;
 1462353:                             r16 = r9;
 1462354:                             r10 = arraySpread(r17, r16, r15);
 1462355:                             _closure1_slot1 = r10;
END SOURCE EXCERPT

## Function: reportInterruptedRecordings

Occurrences: 1462804

### Occurrence 1 (source line 1462804)

SOURCE EXCERPT
 1462796:                     };
 1462797:                     return r1;
 1462798:                 };
 1462799:                 r1 = this;
 1462800:                 r2 = r3.bind(r0)(r2, r1, r4);
 1462801:                 return r2;
 1462802:             };
 1462803:             var _closure0_slot15 = r3;
 1462804:             r3 = async function(a0) { // Original name: reportInterruptedRecordings, environment: r2
 1462805:                 r0 = undefined;
 1462806:                 r2 = undefined;
 1462807:                 r2 = arguments;
 1462808:                 r4 = r2;
 1462809:                 r3 = makeAsyncIterator;
 1462810:                 r2 = function* (a0) { // Original name: ?anon_2_reportInterruptedRecordings, environment: r2
 1462811:                     r2 = a0;
 1462812:                     var _closure1_slot0 = r2;
 1462813:                     r0 = 0;
 1462814:                     var _closure1_slot5 = r0;
 1462815:                     var _closure1_slot6 = r0;
 1462816:                     var _closure1_slot4 = r0;
 1462817:                     r1 = function* (a0) { // Original name: ?anon_2_reportInterruptedRecordings, environment: r1
 1462818:                         _fun35966: for(var _fun35966_ip = 0; ; ) switch(_fun35966_ip) {
 1462819: case 0:
 1462820:                             r0 = _closure1_slot6;
 1462821:                             r2 = r0;
 1462822:                             r4 = 2;
 1462823:                             if(!(r0 !== r4)) { _fun35966_ip = 440; continue _fun35966 }
 1462824: case 20:
 1462825:                             r0 = arguments[1];
 1462826:                             r3 = a0;
 1462827:                             r14 = r2;
 1462828:                             r7 = 3;
 1462829:                             r5 = 1;
 1462830:                             r13 = 0;
 1462831:                             r11 = undefined;
 1462832:                             r10 = global;
 1462833:                             r9 = 'failed to report interrupted recording';
 1462834:                             r8 = 'Recovered interrupted recording';
 1462835:                             if(!(r14 !== r7)) { _fun35966_ip = 406; continue _fun35966 }
 1462836: case 59: // try_start_0
 1462837:                             r2 = r4;
 1462838:                             _closure1_slot6 = r4;
 1462839:                             r14 = _closure1_slot5;
 1462840:                             if(!(r13 !== r14)) { _fun35966_ip = 268; continue _fun35966 }
 1462841: case 77:
 1462842:                             if(!(r5 !== r14)) { _fun35966_ip = 209; continue _fun35966 }
 1462843: case 84:
 1462844:                             if(!(r3 !== r5)) { _fun35966_ip = 200; continue _fun35966 }
 1462845: case 88:
 1462846:                             if(!(r3 !== r4)) { _fun35966_ip = 177; continue _fun35966 }
 1462847: case 92:
 1462848:                             r18 = _closure1_slot1;
 1462849:                             r14 = _closure1_slot2;
 1462850:                             _env_r18_slot1 = r0;
 1462851:                             r16 = _env_r14_slot5;
 1462852:                             r15 = r16.captureMessage;
 1462853:                             r14 = {'level': 'warning', 'extra': null};
 1462854:                             r17 = {'recovered': null, 'exitReasons': null};
 1462855:                             r21 = _env_r18_slot0;
 1462856:                             r20 = r21.map;
 1462857:                             r19 = function(a0) {
 1462858:                                 r0 = a0;
 1462859:                                 r0 = r0.path;
 1462860:                                 return r0;
 1462861:                             };
 1462862:                             r19 = r20.bind(r21)(r19);
 1462863:                             r17[0] = r19;
 1462864:                             r18 = _env_r18_slot1;
 1462865:                             r17[1] = r18;
 1462866:                             r14[1] = r17;
 1462867:                             r14 = r15.bind(r16)(r8, r14);
 1462868:                             _closure1_slot4 = r13;
 1462869:                             _fun35966_ip = 249; continue _fun35966;
 1462870: case 177:
 1462871:                             _closure1_slot4 = r13;
 1462872:                             r2 = r7;
 1462873:                             _closure1_slot6 = r7;
 1462874: case 188: // try_end0
 1462875:                             r14 = {'value': null, 'done': true};
 1462876:                             r14[0] = r0;
 1462877:                             return r14;
 1462878: case 200: // try_start_1
 1462879:                             r2 = r7;
 1462880:                             _closure1_slot6 = r7;
 1462881:                             throw r0;
 1462882: case 209:
 1462883:                             r14 = _closure1_slot1;
 1462884:                             r15 = _closure1_slot3;
 1462885:                             r6 = r15;
 1462886:                             _closure1_slot4 = r13;
 1462887:                             _env_r14_slot2 = r15;
 1462888:                             r16 = r10.console;
 1462889:                             r15 = r16.log;
 1462890:                             r14 = _env_r14_slot2;
 1462891:                             r14 = r15.bind(r16)(r9, r14);
 1462892: case 249:
 1462893:                             r2 = r7;
 1462894:                             _closure1_slot6 = r7;
 1462895: case 256: // try_end1
 1462896:                             r14 = {'value': undefined, 'done': true};
 1462897:                             return r14;
 1462898: case 268: // try_start_2
 1462899:                             if(!(r3 !== r5)) { _fun35966_ip = 362; continue _fun35966 }
 1462900: case 272:
 1462901:                             if(!(r3 !== r4)) { _fun35966_ip = 343; continue _fun35966 }
 1462902: case 276:
 1462903:                             var _closure1_slot2 = r12;
 1462904:                             var _closure1_slot1 = r14;
 1462905:                             r15 = _closure1_slot0;
 1462906:                             var _closure2_slot0 = r15;
 1462907:                             var _closure2_slot1 = r11;
 1462908:                             _closure1_slot4 = r5;
 1462909:                             r14 = _closure0_slot4;
 1462910:                             r14 = r14.getLastExitReasons;
 1462911:                             r15 = r14.bind(r11)();
 1462912:                             _closure1_slot5 = r4;
 1462913:                             r2 = r5;
 1462914:                             _closure1_slot6 = r5;
 1462915: case 331: // try_end2
 1462916:                             r14 = {'value': null, 'done': false};
 1462917:                             r14[0] = r15;
 1462918:                             return r14;
 1462919: case 343: // try_start_3
 1462920:                             r2 = r7;
 1462921:                             _closure1_slot6 = r7;
 1462922: case 350: // try_end3
 1462923:                             r14 = {'value': null, 'done': true};
 1462924:                             r14[0] = r0;
 1462925:                             return r14;
 1462926: case 362: // try_start_4
 1462927:                             r2 = r7;
 1462928:                             _closure1_slot6 = r7;
 1462929:                             throw r0;
 1462930: case 371: // try_end4 // catch_target0 // catch_target1 // catch_target2 // catch_target3 // catch_target4
 1462931:                             CatchBlockStart(arg_register=14);
 1462932:                             r6 = r14;
 1462933:                             var _closure1_slot3 = r14;
 1462934:                             r14 = _closure1_slot4;
END SOURCE EXCERPT

## Function: captureOrientationOffset

Occurrences: 1433159

### Occurrence 1 (source line 1433159)

SOURCE EXCERPT
 1433151:                     r0 = r4 / r0;
 1433152:                     r2 = r3 + r0;
 1433153: case 81:
 1433154:                     return r2;
 1433155:                 }
 1433156:             };
 1433157:             var _closure0_slot70 = r5;
 1433158:             r2 = undefined;
 1433159:             r5 = function(a0) { // Original name: captureOrientationOffset
 1433160:                 r1 = a0;
 1433161:                 r0 = {'yaw': null, 'pitch': null, 'roll': null, 'qw': null, 'qx': null, 'qy': null, 'qz': null};
 1433162:                 r2 = r1.yaw;
 1433163:                 r0[0] = r2;
 1433164:                 r2 = r1.pitch;
 1433165:                 r0[1] = r2;
 1433166:                 r2 = r1.roll;
 1433167:                 r0[2] = r2;
 1433168:                 r2 = r1.qw;
 1433169:                 r0[3] = r2;
 1433170:                 r2 = r1.qx;
 1433171:                 r0[4] = r2;
 1433172:                 r2 = r1.qy;
 1433173:                 r0[5] = r2;
 1433174:                 r1 = r1.qz;
 1433175:                 r0[6] = r1;
 1433176:                 return r0;
 1433177:             };
 1433178:             var _closure0_slot78 = r5;
 1433179:             r5 = function(a0, a1) { // Original name: applyOrientationOffset, environment: r6
 1433180:                 _fun21571: for(var _fun21571_ip = 0; ; ) switch(_fun21571_ip) {
 1433181: case 0:
 1433182:                     r6 = a0;
 1433183:                     r9 = a1;
 1433184:                     r7 = r6.yaw;
 1433185:                     r5 = r9.yaw;
 1433186:                     r5 = r7 - r5;
 1433187:                     r6['yaw'] = r5;
 1433188:                     r7 = r6.pitch;
 1433189:                     r5 = r9.pitch;
 1433190:                     r5 = r7 - r5;
 1433191:                     r6['pitch'] = r5;
 1433192:                     r7 = r6.roll;
 1433193:                     r5 = r9.roll;
 1433194:                     r5 = r7 - r5;
 1433195:                     r6['roll'] = r5;
 1433196:                     r5 = _closure0_slot30;
 1433197:                     r8 = r5.quaternionMultiply;
 1433198:                     r5 = r6.qw;
 1433199:                     r7 = new Array(4);
 1433200:                     r7[0] = r5;
 1433201:                     r5 = r6.qx;
 1433202:                     r7[1] = r5;
 1433203:                     r5 = r6.qy;
 1433204:                     r7[2] = r5;
 1433205:                     r5 = r6.qz;
 1433206:                     r7[3] = r5;
 1433207:                     r10 = r9.qw;
 1433208:                     r5 = new Array(4);
 1433209:                     r5[0] = r10;
 1433210:                     r10 = r9.qx;
 1433211:                     r0 = -1;
 1433212:                     r1 = r0 * r10;
 1433213:                     r5[1] = r1;
 1433214:                     r10 = r9.qy;
 1433215:                     r1 = r0 * r10;
 1433216:                     r5[2] = r1;
 1433217:                     r9 = r9.qz;
 1433218:                     r0 = r0 * r9;
 1433219:                     r5[3] = r0;
 1433220:                     r3 = undefined;
 1433221:                     r5 = r8.bind(r3)(r7, r5);
 1433222:                     r11 = r5;
 1433223:                     r10 = r11[Symbol.iterator];
 1433224:                     r11 = r10().next;
 1433225:                     r5 = r11;
 1433226:                     r5 = r5().value;
 1433227:                     r7 = r10;
 1433228:                     r2 = r7 === r3;
 1433229:                     r9 = undefined;
 1433230:                     if(r2) { _fun21571_ip = 227; continue _fun21571 }
 1433231: case 224:
 1433232:                     r9 = r5;
 1433233: case 227:
 1433234:                     r8 = undefined;
 1433235:                     if(r2) { _fun21571_ip = 260; continue _fun21571 }
 1433236: case 232:
 1433237:                     r5 = r11;
 1433238:                     r5 = r5().value;
 1433239:                     r7 = r10;
 1433240:                     r4 = r7 === r3;
 1433241:                     r8 = undefined;
 1433242:                     r2 = r4;
 1433243:                     if(r4) { _fun21571_ip = 260; continue _fun21571 }
 1433244: case 254:
 1433245:                     r8 = r5;
 1433246:                     r2 = r4;
 1433247: case 260:
 1433248:                     r7 = undefined;
 1433249:                     if(r2) { _fun21571_ip = 293; continue _fun21571 }
 1433250: case 265:
 1433251:                     r5 = r11;
 1433252:                     r5 = r5().value;
 1433253:                     r12 = r10;
 1433254:                     r4 = r12 === r3;
 1433255:                     r7 = undefined;
 1433256:                     r2 = r4;
 1433257:                     if(r4) { _fun21571_ip = 293; continue _fun21571 }
 1433258: case 287:
 1433259:                     r7 = r5;
 1433260:                     r2 = r4;
 1433261: case 293:
 1433262:                     r5 = undefined;
 1433263:                     if(r2) { _fun21571_ip = 323; continue _fun21571 }
 1433264: case 298:
 1433265:                     r11 = r11().value;
 1433266:                     r12 = r10;
 1433267:                     r4 = r12 === r3;
 1433268:                     r5 = undefined;
 1433269:                     r2 = r4;
 1433270:                     if(r4) { _fun21571_ip = 323; continue _fun21571 }
 1433271: case 317:
 1433272:                     r5 = r11;
 1433273:                     r2 = r4;
 1433274: case 323:
 1433275:                     if(r2) { _fun21571_ip = 329; continue _fun21571 }
 1433276: case 326:
 1433277:                     r10.return();
 1433278: case 329:
 1433279:                     r6['qw'] = r9;
 1433280:                     r6['qx'] = r8;
 1433281:                     r6['qy'] = r7;
 1433282:                     r6['qz'] = r5;
 1433283:                     return r3;
 1433284:                 }
 1433285:             };
 1433286:             var _closure0_slot79 = r5;
 1433287:             r5 = function(a0) { // Original name: SignalStrengths, environment: r6
 1433288:                 _fun21572: for(var _fun21572_ip = 0; ; ) switch(_fun21572_ip) {
 1433289: case 0:
END SOURCE EXCERPT

## Function: applyOrientationOffset

Occurrences: 1433179

### Occurrence 1 (source line 1433179)

SOURCE EXCERPT
 1433171:                 r0[4] = r2;
 1433172:                 r2 = r1.qy;
 1433173:                 r0[5] = r2;
 1433174:                 r1 = r1.qz;
 1433175:                 r0[6] = r1;
 1433176:                 return r0;
 1433177:             };
 1433178:             var _closure0_slot78 = r5;
 1433179:             r5 = function(a0, a1) { // Original name: applyOrientationOffset, environment: r6
 1433180:                 _fun21571: for(var _fun21571_ip = 0; ; ) switch(_fun21571_ip) {
 1433181: case 0:
 1433182:                     r6 = a0;
 1433183:                     r9 = a1;
 1433184:                     r7 = r6.yaw;
 1433185:                     r5 = r9.yaw;
 1433186:                     r5 = r7 - r5;
 1433187:                     r6['yaw'] = r5;
 1433188:                     r7 = r6.pitch;
 1433189:                     r5 = r9.pitch;
 1433190:                     r5 = r7 - r5;
 1433191:                     r6['pitch'] = r5;
 1433192:                     r7 = r6.roll;
 1433193:                     r5 = r9.roll;
 1433194:                     r5 = r7 - r5;
 1433195:                     r6['roll'] = r5;
 1433196:                     r5 = _closure0_slot30;
 1433197:                     r8 = r5.quaternionMultiply;
 1433198:                     r5 = r6.qw;
 1433199:                     r7 = new Array(4);
 1433200:                     r7[0] = r5;
 1433201:                     r5 = r6.qx;
 1433202:                     r7[1] = r5;
 1433203:                     r5 = r6.qy;
 1433204:                     r7[2] = r5;
 1433205:                     r5 = r6.qz;
 1433206:                     r7[3] = r5;
 1433207:                     r10 = r9.qw;
 1433208:                     r5 = new Array(4);
 1433209:                     r5[0] = r10;
 1433210:                     r10 = r9.qx;
 1433211:                     r0 = -1;
 1433212:                     r1 = r0 * r10;
 1433213:                     r5[1] = r1;
 1433214:                     r10 = r9.qy;
 1433215:                     r1 = r0 * r10;
 1433216:                     r5[2] = r1;
 1433217:                     r9 = r9.qz;
 1433218:                     r0 = r0 * r9;
 1433219:                     r5[3] = r0;
 1433220:                     r3 = undefined;
 1433221:                     r5 = r8.bind(r3)(r7, r5);
 1433222:                     r11 = r5;
 1433223:                     r10 = r11[Symbol.iterator];
 1433224:                     r11 = r10().next;
 1433225:                     r5 = r11;
 1433226:                     r5 = r5().value;
 1433227:                     r7 = r10;
 1433228:                     r2 = r7 === r3;
 1433229:                     r9 = undefined;
 1433230:                     if(r2) { _fun21571_ip = 227; continue _fun21571 }
 1433231: case 224:
 1433232:                     r9 = r5;
 1433233: case 227:
 1433234:                     r8 = undefined;
 1433235:                     if(r2) { _fun21571_ip = 260; continue _fun21571 }
 1433236: case 232:
 1433237:                     r5 = r11;
 1433238:                     r5 = r5().value;
 1433239:                     r7 = r10;
 1433240:                     r4 = r7 === r3;
 1433241:                     r8 = undefined;
 1433242:                     r2 = r4;
 1433243:                     if(r4) { _fun21571_ip = 260; continue _fun21571 }
 1433244: case 254:
 1433245:                     r8 = r5;
 1433246:                     r2 = r4;
 1433247: case 260:
 1433248:                     r7 = undefined;
 1433249:                     if(r2) { _fun21571_ip = 293; continue _fun21571 }
 1433250: case 265:
 1433251:                     r5 = r11;
 1433252:                     r5 = r5().value;
 1433253:                     r12 = r10;
 1433254:                     r4 = r12 === r3;
 1433255:                     r7 = undefined;
 1433256:                     r2 = r4;
 1433257:                     if(r4) { _fun21571_ip = 293; continue _fun21571 }
 1433258: case 287:
 1433259:                     r7 = r5;
 1433260:                     r2 = r4;
 1433261: case 293:
 1433262:                     r5 = undefined;
 1433263:                     if(r2) { _fun21571_ip = 323; continue _fun21571 }
 1433264: case 298:
 1433265:                     r11 = r11().value;
 1433266:                     r12 = r10;
 1433267:                     r4 = r12 === r3;
 1433268:                     r5 = undefined;
 1433269:                     r2 = r4;
 1433270:                     if(r4) { _fun21571_ip = 323; continue _fun21571 }
 1433271: case 317:
 1433272:                     r5 = r11;
 1433273:                     r2 = r4;
 1433274: case 323:
 1433275:                     if(r2) { _fun21571_ip = 329; continue _fun21571 }
 1433276: case 326:
 1433277:                     r10.return();
 1433278: case 329:
 1433279:                     r6['qw'] = r9;
 1433280:                     r6['qx'] = r8;
 1433281:                     r6['qy'] = r7;
 1433282:                     r6['qz'] = r5;
 1433283:                     return r3;
 1433284:                 }
 1433285:             };
 1433286:             var _closure0_slot79 = r5;
 1433287:             r5 = function(a0) { // Original name: SignalStrengths, environment: r6
 1433288:                 _fun21572: for(var _fun21572_ip = 0; ; ) switch(_fun21572_ip) {
 1433289: case 0:
 1433290:                     r7 = a0;
 1433291:                     r9 = r7.level;
 1433292:                     r10 = new Array(0);
 1433293:                     r4 = undefined;
 1433294:                     r2 = 1;
 1433295:                     r3 = 3;
 1433296:                     r0 = 0;
 1433297: case 26:
 1433298:                     r13 = r10.push;
 1433299:                     r8 = _closure0_slot64;
 1433300:                     r15 = r8.jsx;
 1433301:                     r7 = _closure0_slot13;
 1433302:                     r14 = r7.View;
 1433303:                     r6 = r0 < r9;
 1433304:                     r1 = r0;
 1433305:                     r17 = null;
 1433306:                     if(!r6) { _fun21572_ip = 75; continue _fun21572 }
 1433307: case 61:
 1433308:                     r12 = _closure0_slot33;
 1433309:                     r12 = r12.default;
END SOURCE EXCERPT

## Function: getBluetoothSensors

Occurrences: 651483

### Occurrence 1 (source line 651483)

SOURCE EXCERPT
  651475:                 r2 = new Array(0);
  651476:                 r0[7] = r2;
  651477:                 r2 = {};
  651478:                 r0[9] = r2;
  651479:                 r0[10] = r1;
  651480:                 return r0;
  651481:             };
  651482:             var _closure0_slot23 = r7;
  651483:             r7 = function(a0, a1) { // Original name: getBluetoothSensors, environment: r6
  651484:                 _fun15047: for(var _fun15047_ip = 0; ; ) switch(_fun15047_ip) {
  651485: case 0:
  651486:                     r4 = a0;
  651487:                     var _closure1_slot0 = r4;
  651488:                     r4 = a1;
  651489:                     var _closure1_slot1 = r4;
  651490:                     r4 = new Array(0);
  651491:                     var _closure1_slot2 = r4;
  651492:                     r7 = {};
  651493:                     r8 = _closure0_slot19;
  651494:                     r9 = r7;
  651495:                     r5 = copyDataProperties(r10, r9);
  651496:                     r8 = _closure0_slot18;
  651497:                     r9 = r7;
  651498:                     r5 = copyDataProperties(r10, r9);
  651499:                     var _closure1_slot3 = r7;
  651500:                     r5 = global;
  651501:                     r6 = r5.Object;
  651502:                     r5 = r6.keys;
  651503:                     r7 = r5.bind(r6)(r7);
  651504:                     r6 = r7.filter;
  651505:                     r5 = function(a0) { // Environment: r2
  651506:                         _fun26051: for(var _fun26051_ip = 0; ; ) switch(_fun26051_ip) {
  651507: case 0:
  651508:                             r3 = a0;
  651509:                             r4 = _closure1_slot3;
  651510:                             r4 = r4[r3];
  651511:                             r4 = r4.rssi;
  651512:                             r2 = _closure1_slot0;
  651513:                             r0 = r4 > r2;
  651514:                             if(r0) { _fun26051_ip = 37; continue _fun26051 }
  651515: case 31:
  651516:                             r1 = null;
  651517:                             r0 = r2 == r1;
  651518: case 37:
  651519:                             if(r0) { _fun26051_ip = 57; continue _fun26051 }
  651520: case 40:
  651521:                             r2 = _closure0_slot19;
  651522:                             r2 = r2[r3];
  651523:                             r1 = undefined;
  651524:                             r0 = r2 !== r1;
  651525: case 57:
  651526:                             return r0;
  651527:                         }
  651528:                     };
  651529:                     r7 = r6.bind(r7)(r5);
  651530:                     r6 = r7.map;
  651531:                     r5 = function(a0) { // Environment: r2
  651532:                         _fun26052: for(var _fun26052_ip = 0; ; ) switch(_fun26052_ip) {
  651533: case 0:
  651534:                             r3 = a0;
  651535:                             r12 = {};
  651536:                             r6 = _closure1_slot3;
  651537:                             r15 = r6[r3];
  651538:                             r16 = r12;
  651539:                             r4 = copyDataProperties(r17, r16);
  651540:                             r5 = _closure0_slot39;
  651541:                             r10 = r5[r3];
  651542:                             r2 = null;
  651543:                             r5 = r12;
  651544:                             if(!(r10 !== r2)) { _fun26052_ip = 211; continue _fun26052 }
  651545: case 46:
  651546:                             r1 = undefined;
  651547:                             r5 = r12;
  651548:                             if(!(r10 !== r1)) { _fun26052_ip = 211; continue _fun26052 }
  651549: case 58:
  651550:                             r8 = {};
  651551:                             r16 = r8;
  651552:                             r15 = r12;
  651553:                             r9 = copyDataProperties(r17, r16);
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
  651588:                             if(!r8) { _fun26052_ip = 293; continue _fun26052 }
  651589: case 218:
  651590:                             r7 = r5.isConnectable;
  651591:                             if(r7) { _fun26052_ip = 254; continue _fun26052 }
  651592: case 227:
  651593:                             r7 = r5.manufacturerData;
  651594:                             if(r7) { _fun26052_ip = 254; continue _fun26052 }
  651595: case 236:
  651596:                             r7 = r5.serviceData;
  651597:                             if(r7) { _fun26052_ip = 254; continue _fun26052 }
  651598: case 245:
  651599:                             r7 = r5.decoderName;
  651600:                             if(!r7) { _fun26052_ip = 293; continue _fun26052 }
  651601: case 254:
  651602:                             r7 = _closure0_slot8;
  651603:                             r7 = r7.findDecoderForPeripheral;
  651604:                             r1 = undefined;
  651605:                             r8 = r7.bind(r1)(r5, r8);
  651606:                             r2 = r8 == r2;
  651607:                             r7 = undefined;
  651608:                             if(r2) { _fun26052_ip = 287; continue _fun26052 }
  651609: case 281:
  651610:                             r7 = r8.decoderName;
  651611: case 287:
  651612:                             r5['decoderName'] = r7;
  651613: case 293:
END SOURCE EXCERPT

## Function: bleScan

Occurrences: 652361

### Occurrence 1 (source line 652361)

SOURCE EXCERPT
  652353:                     };
  652354:                     return r1;
  652355:                 };
  652356:                 r1 = this;
  652357:                 r2 = r3.bind(r0)(r2, r1, r4);
  652358:                 return r2;
  652359:             };
  652360:             var _closure0_slot29 = r7;
  652361:             r7 = function(a0) { // Original name: bleScan, environment: r6
  652362:                 r2 = _closure0_slot5;
  652363:                 r5 = r2.default;
  652364:                 r4 = r5.scan;
  652365:                 r3 = {'matchMode': null, 'scanMode': null, 'callbackType': null, 'phy': null, 'legacy': false};
  652366:                 r1 = _closure0_slot4;
  652367:                 r2 = r1.BleScanMatchMode;
  652368:                 r2 = r2.Sticky;
  652369:                 r3[0] = r2;
  652370:                 r2 = r1.BleScanMode;
  652371:                 r2 = r2.Balanced;
  652372:                 r3[1] = r2;
  652373:                 r2 = r1.BleScanCallbackType;
  652374:                 r2 = r2.AllMatches;
  652375:                 r3[2] = r2;
  652376:                 r1 = r1.BleScanPhyMode;
  652377:                 r1 = r1.ALL_SUPPORTED;
  652378:                 r3[3] = r1;
  652379:                 r7 = true;
  652380:                 r9 = new Array(0);
  652381:                 r8 = a0;
  652382:                 r10 = r5;
  652383:                 r6 = r3;
  652384:                 r1 = r11[r4](r10, r9, r8, r7, r6);
  652385:                 return r1;
  652386:             };
  652387:             var _closure0_slot30 = r7;
  652388:             r7 = function() { // Original name: isBluetoothSensorScanning, environment: r6
  652389:                 r0 = _closure0_slot20;
  652390:                 return r0;
  652391:             };
  652392:             var _closure0_slot31 = r7;
  652393:             r7 = function() { // Original name: stopScan, environment: r6
  652394:                 _fun15053: for(var _fun15053_ip = 0; ; ) switch(_fun15053_ip) {
  652395: case 0:
  652396:                     r1 = false;
  652397:                     _closure0_slot20 = r1;
  652398:                     _closure0_slot21 = r1;
  652399:                     _closure0_slot17 = r1;
  652400:                     r0 = undefined;
  652401:                     r4 = function() { // Original name: onUpdateCallback
  652402:                         r0 = undefined;
  652403:                         return r0;
  652404:                     };
  652405:                     _closure0_slot10 = r4;
  652406:                     r4 = _closure0_slot11;
  652407:                     r2 = null;
  652408:                     if(!(r4 != r2)) { _fun15053_ip = 43; continue _fun15053 }
  652409: case 38:
  652410:                     r4 = r4.bind(r0)(r1);
  652411: case 43:
  652412:                     r3 = _closure0_slot5;
  652413:                     r4 = r3.default;
  652414:                     r3 = r4.stopScan;
  652415:                     r3 = r3.bind(r4)();
  652416:                     return r3;
  652417:                 }
  652418:             };
  652419:             var _closure0_slot32 = r7;
  652420:             var _closure0_slot33 = r4;
  652421:             r7 = async function() { // Original name: handleStopScan, environment: r6
  652422:                 r0 = undefined;
  652423:                 r1 = undefined;
  652424:                 r1 = arguments;
  652425:                 r4 = r1;
  652426:                 r3 = makeAsyncIterator;
  652427:                 r2 = function* () { // Original name: ?anon_0_handleStopScan, environment: r1
  652428:                     r0 = 0;
  652429:                     var _closure1_slot0 = r0;
  652430:                     r1 = function* () { // Original name: ?anon_0_handleStopScan, environment: r1
  652431:                         _fun32769: for(var _fun32769_ip = 0; ; ) switch(_fun32769_ip) {
  652432: case 0:
  652433:                             r0 = _closure1_slot0;
  652434:                             r2 = r0;
  652435:                             r4 = 2;
  652436:                             if(!(r0 !== r4)) { _fun32769_ip = 274; continue _fun32769 }
  652437: case 20:
  652438:                             r0 = r2;
  652439:                             r3 = 3;
  652440:                             if(!(r0 !== r3)) { _fun32769_ip = 231; continue _fun32769 }
  652441: case 33: // try_start_0
  652442:                             r2 = r4;
  652443:                             _closure1_slot0 = r4;
  652444:                             r5 = _closure0_slot21;
  652445:                             if(r5) { _fun32769_ip = 69; continue _fun32769 }
  652446: case 50:
  652447:                             r2 = r3;
  652448:                             _closure1_slot0 = r3;
  652449: case 57: // try_end0
  652450:                             r5 = {'value': undefined, 'done': true};
  652451:                             return r5;
  652452: case 69: // try_start_1
  652453:                             r5 = _closure0_slot20;
  652454:                             if(r5) { _fun32769_ip = 131; continue _fun32769 }
  652455: case 76:
  652456:                             r7 = false;
  652457:                             _closure0_slot21 = r7;
  652458:                             _closure0_slot17 = r7;
  652459:                             r6 = undefined;
  652460:                             r5 = function() { // Original name: onUpdateCallback
  652461:                                 r0 = undefined;
  652462:                                 return r0;
  652463:                             };
  652464:                             _closure0_slot10 = r5;
  652465:                             r5 = _closure0_slot11;
  652466:                             r8 = null;
  652467:                             if(!(r5 != r8)) { _fun32769_ip = 112; continue _fun32769 }
  652468: case 107:
  652469:                             r5 = r5.bind(r6)(r7);
  652470: case 112:
  652471:                             r2 = r3;
  652472:                             _closure1_slot0 = r3;
  652473: case 119: // try_end1
  652474:                             r5 = {'value': undefined, 'done': true};
  652475:                             return r5;
  652476: case 131: // try_start_2
  652477:                             r5 = _closure0_slot33;
  652478:                             if(r5) { _fun32769_ip = 174; continue _fun32769 }
  652479: case 138:
  652480:                             r5 = true;
  652481:                             _closure0_slot33 = r5;
  652482:                             r8 = _closure0_slot1;
  652483:                             r7 = r8.captureMessage;
  652484:                             r6 = 'BLE scan stopped unexpectedly';
  652485:                             r5 = {'level': 'info'};
  652486:                             r5 = r7.bind(r8)(r6, r5);
  652487: case 174:
  652488:                             r5 = global;
  652489:                             r7 = r5.setTimeout;
  652490:                             r6 = 5000;
  652491:                             r5 = undefined;
END SOURCE EXCERPT

## Anchor: millisecond_press_duration

Occurrences: 8; source lines: 688758, 1342772, 1383442, 1383531, 1436493, 1444224, 1447474, 1448735

### Match 1 (source line 688758)

SOURCE EXCERPT
  688753:                     r18 = r19.getTime;
  688754:                     r19 = r18.bind(r19)();
  688755:                     r18 = 1000000;
  688756:                     r18 = r19 * r18;
  688757:                     r14[1] = r18;
  688758:                     r18 = {'text': null, 'millisecond_press_duration': 0};
  688759:                     r18[0] = r13;
  688760:                     r14[2] = r18;
  688761:                     r14 = r15.bind(r17)(r14);
  688762: case 598:
  688763:                     r15 = _closure0_slot48;
  688764:                     r14 = r15.fn;
  688765:                     if(!(r14 != r16)) { _fun15532_ip = 650; continue _fun15532 }
  688766: case 611:
  688767:                     r16 = _closure0_slot11;
  688768:                     r18 = r16.i18n;
  688769:                     r17 = r18.t;
  688770:                     r16 = {'text': null};
  688771:                     r16[0] = r13;
  688772:                     r13 = 'deepLinks.annotationBanner';
  688773:                     r13 = r17.bind(r18)(r13, r16);
  688774:                     r13 = r14.bind(r15)(r13);
  688775: case 650:
  688776:                     r16 = r11.navigate;
  688777:                     r15 = 'TopLevelTabBar';
  688778:                     r14 = {'pop': true};
  688779:                     r13 = {'screen': 'Logger'};
  688780:                     r13 = r16.bind(r11)(r15, r13, r14);
  688781:                     _fun15532_ip = 1521; continue _fun15532;
  688782: case 688:
END SOURCE EXCERPT

### Match 2 (source line 1342772)

SOURCE EXCERPT
 1342767:                             r9 = r6.values;
 1342768:                             r3 = r9 == r2;
 1342769:                             r7 = undefined;
 1342770:                             if(r3) { _fun29749_ip = 2230; continue _fun29749 }
 1342771: case 2224:
 1342772:                             r7 = r9.millisecond_press_duration;
 1342773: case 2230:
 1342774:                             if(!(r7 !== r4)) { _fun29749_ip = 2369; continue _fun29749 }
 1342775: case 2237:
 1342776:                             r7 = r6.time;
 1342777:                             r9 = global;
 1342778:                             r10 = r9.Date;
 1342779:                             if(r7) { _fun29749_ip = 2271; continue _fun29749 }
 1342780: case 2254:
 1342781:                             r11 = Object.create(r10.prototype);
 1342782:                             r23 = r11;
 1342783:                             r7 = new r24[r10](r23);
 1342784:                             r7 = r7 instanceof Object ? r7 : r11;
 1342785:                             _fun29749_ip = 2302; continue _fun29749;
 1342786: case 2271:
 1342787:                             r11 = r6.time;
 1342788:                             r0 = 1000000;
 1342789:                             r22 = r11 / r0;
 1342790:                             r11 = Object.create(r10.prototype);
 1342791:                             r23 = r11;
 1342792:                             r10 = new r24[r10](r23, r22);
 1342793:                             r7 = r10 instanceof Object ? r10 : r11;
 1342794: case 2302:
 1342795:                             r9 = r9.String;
 1342796:                             r10 = r6.values;
END SOURCE EXCERPT

### Match 3 (source line 1383442)

SOURCE EXCERPT
 1383437:                     r27 = r20;
 1383438:                     r19 = new r28[r19](r27, r26);
 1383439:                     r19 = r19 instanceof Object ? r19 : r20;
 1383440:                     r6[0] = r19;
 1383441:                     r19 = r8[r0];
 1383442:                     r19 = r19.millisecond_press_duration;
 1383443:                     r6[1] = r19;
 1383444:                     r19 = r8[r0];
 1383445:                     r19 = r19.text;
 1383446:                     r6[2] = r19;
 1383447:                     r6 = r10.bind(r14)(r6);
 1383448:                     r0 = r0 + r2;
 1383449:                     r6 = r8.length;
 1383450:                     if(r0 < r6) { _fun21015_ip = 592; continue _fun21015 }
 1383451: case 687:
 1383452:                     r10 = _closure0_slot39;
 1383453:                     r8 = r10.jsx;
 1383454:                     r6 = _closure0_slot11;
 1383455:                     r7 = r6.FlatList;
 1383456:                     r6 = {'style': null, 'data': null, 'renderItem': null, 'keyExtractor': null, 'ListFooterComponent': null, 'automaticallyAdjustsScrollIndicatorInsets': false, 'initialNumToRender': 15};
 1383457:                     r19 = {'backgroundColor': null};
 1383458:                     r20 = _closure0_slot25;
 1383459:                     r20 = r20.default;
 1383460:                     r20 = r20.white;
 1383461:                     r19[0] = r20;
 1383462:                     r6[0] = r19;
 1383463:                     r6[1] = r14;
 1383464:                     r11 = function(a0) { // Original name: renderItem, environment: r11
 1383465:                         r1 = a0;
 1383466:                         r5 = r1.item;
END SOURCE EXCERPT

### Match 4 (source line 1383531)

SOURCE EXCERPT
 1383526:                     r27 = r20;
 1383527:                     r19 = new r28[r19](r27, r26);
 1383528:                     r19 = r19 instanceof Object ? r19 : r20;
 1383529:                     r6[0] = r19;
 1383530:                     r19 = r8[r0];
 1383531:                     r19 = r19.millisecond_press_duration;
 1383532:                     r6[1] = r19;
 1383533:                     r19 = r8[r0];
 1383534:                     r19 = r19.text;
 1383535:                     r6[2] = r19;
 1383536:                     r6 = r10.bind(r14)(r6);
 1383537:                     r0 = r0 + r2;
 1383538:                     r6 = r8.length;
 1383539:                     if(r0 < r6) { _fun21015_ip = 875; continue _fun21015 }
 1383540: case 970:
 1383541:                     r10 = _closure0_slot39;
 1383542:                     r8 = r10.jsx;
 1383543:                     r6 = _closure0_slot11;
 1383544:                     r7 = r6.FlatList;
 1383545:                     r6 = {'style': null, 'data': null, 'renderItem': null, 'keyExtractor': null, 'ListFooterComponent': null, 'automaticallyAdjustsScrollIndicatorInsets': false, 'initialNumToRender': 15};
 1383546:                     r19 = {'backgroundColor': null};
 1383547:                     r20 = _closure0_slot25;
 1383548:                     r20 = r20.default;
 1383549:                     r20 = r20.white;
 1383550:                     r19[0] = r20;
 1383551:                     r6[0] = r19;
 1383552:                     r6[1] = r14;
 1383553:                     r11 = /* fn#30039 already emitted */;
 1383554:                     r6[2] = r11;
 1383555:                     r4 = undefined;
END SOURCE EXCERPT

### Match 5 (source line 1436493)

SOURCE EXCERPT
 1436488:                             r10 = r11.now;
 1436489:                             r11 = r10.bind(r11)();
 1436490:                             r10 = 1000000;
 1436491:                             r10 = r11 * r10;
 1436492:                             r7[1] = r10;
 1436493:                             r10 = {'text': 'Orientation has been reset.', 'millisecond_press_duration': 0};
 1436494:                             r7[2] = r10;
 1436495:                             r7 = r8.bind(r9)(r7);
 1436496: case 1286:
 1436497:                             r7 = false;
 1436498:                             _closure0_slot76 = r7;
 1436499: case 1292:
 1436500:                             r7 = _closure0_slot74;
 1436501:                             if(!(r7 != r2)) { _fun30314_ip = 1334; continue _fun30314 }
 1436502: case 1300:
 1436503:                             r8 = r4.name;
 1436504:                             r7 = 'orientation';
 1436505:                             if(!(r8 === r7)) { _fun30314_ip = 1334; continue _fun30314 }
 1436506: case 1313:
 1436507:                             r10 = _closure0_slot79;
 1436508:                             r9 = r4.values;
 1436509:                             r8 = _closure0_slot74;
 1436510:                             r7 = 0;
 1436511:                             r7 = r10.bind(r7)(r9, r8);
 1436512: case 1334:
 1436513:                             r7 = _closure0_slot109;
 1436514:                             r10 = 0;
 1436515:                             r7 = r7.bind(r10)(r4);
 1436516:                             r7 = _closure1_slot10;
 1436517:                             if(r7) { _fun30314_ip = 1418; continue _fun30314 }
END SOURCE EXCERPT

### Match 6 (source line 1444224)

SOURCE EXCERPT
 1444219: case 85:
 1444220:                             r5 = {'name': 'annotation', 'time': null, 'values': null};
 1444221:                             r0 = 1000000;
 1444222:                             r0 = r8 * r0;
 1444223:                             r5[1] = r0;
 1444224:                             r10 = {'text': null, 'millisecond_press_duration': null};
 1444225:                             r13 = r14.replaceAll;
 1444226:                             r12 = '';
 1444227:                             r11 = ',';
 1444228:                             r11 = r13.bind(r14)(r11, r12);
 1444229:                             r10[0] = r11;
 1444230:                             r10[1] = r7;
 1444231:                             r5[2] = r10;
 1444232:                             r5 = r6.bind(r9)(r5);
 1444233:                             _fun30351_ip = 179; continue _fun30351;
 1444234: case 154:
 1444235:                             r6 = _closure1_slot1;
 1444236:                             r5 = {'time': null, 'duration': null};
 1444237:                             r5[0] = r8;
 1444238:                             r5[1] = r7;
 1444239:                             r1 = undefined;
 1444240:                             r5 = r6.bind(r1)(r5);
 1444241: case 179:
 1444242:                             r6 = a1;
 1444243:                             r5 = _closure1_slot6;
 1444244:                             r1 = undefined;
 1444245:                             r5 = r5.bind(r1)(r1);
 1444246:                             if(!(r6 != r2)) { _fun30351_ip = 229; continue _fun30351 }
 1444247: case 197:
 1444248:                             r5 = _closure1_slot4;
END SOURCE EXCERPT

## Anchor: Annotation.csv

No literal occurrence found.

## Anchor: orientationOffset

Occurrences: 17; source lines: 565189, 565464, 565743, 566020, 566297, 566572, 566849, 567126, 567405, 567682, 567959, 568236, 568513, 1433159, 1433179, 1433965, 1433969

### Match 1 (source line 565189)

SOURCE EXCERPT
  565184:         r2[15] = r1;
  565185:         r1 = {'waitingForData': 'Waiting for Data', 'waitingForDataSubtitle': 'Waiting for values to be reported by the sensors.', 'noPlottableData': 'No Plottable Data', 'noPlottableDataSubtitle': 'This Bluetooth data does not contain any plottable fields.', 'selectData': 'Select Data', 'samples': 'Samples', 'connectingDevice': 'Connecting to device for additional data.', 'totalAccelerationWarning': 'Sensor Logger is showing total acceleration (including gravity) as your device lacks the sensors to record acceleration without gravity.', 'compassCalibrationWarning': "Both 'Compass Calibration' and 'Motion Calibration & Distance' need to be enabled in Settings > Privacy & Security > Location Services > System Services, else data will be reported as 0 or files will be empty.", 'latestReadings': 'Latest Readings', 'waitingForSensor': 'Waiting to receive data from sensor...', 'liveReadings': 'Live readings from this sensor are shown below.', 'decodedData': 'Decoded Data', 'waitingForAdditional': 'Waiting for additional data from sensor...', 'decodedInfo': 'Decoded the following information. Tap to copy.', 'deviceInformation': 'Device Information', 'deviceInformationDescription': 'Read from the connected device on connection.', 'sensorInformation': 'Sensor Information', 'sensorInfoDescription': 'The device manufacturer has provided the following information about this sensor. Tap to copy.', 'bluetoothResources': 'Bluetooth Resources', 'analysisResources': 'Analysis Resources', 'cameraPermission': "Waiting for Camera. Check Sensor Logger's camera permissions in the Settings app if this persists.", 'instantaneous': 'Instantaneous', 'rollingAverage': 'Rolling Average', 'description': 'Description', 'importantNotes': 'Important Notes', 'watchConnectionReliability': 'How to improve watch connection reliability?', 'sampling': 'Sampling', 'settingShortcuts': 'Setting Shortcuts', 'units': 'Units', 'viewUnitReference': 'View Unit Reference', 'viewCoordinateReference': 'View Coordinate Reference', 'standardisationEnabled': 'Units and coordinates standardisation is on. Tap to learn.'};
  565186:         r2[16] = r1;
  565187:         r1 = {'annotationHint': 'To add annotations during a recording session, tap the pencil icon on the Logger screen. Press and hold to control the duration.', 'loadingData': 'Loading %{progress}%', 'samplingThinned': 'Showing all data. Sampling at 1:%{stride}.', 'samplingCutOff': 'Showing first %{percent}% of data.', 'samplingCutOffThinned': 'Showing first %{percent}% of data. Sampling at 1:%{stride}.', 'samplingInfoTitle': 'Sampled data', 'samplingInfo': 'To keep plotting fast, the plot shows 1 in every %{stride} samples. Export the recording to get every sample.', 'samplingLoadAll': 'Tap to load all.', 'samplingMetricsFootnote': 'These metrics are calculated from the samples shown.', 'exportPlot': 'Export Plot', 'secondsElapsed': 'Seconds Elapsed', 'buildDashboard': 'Build Dashboard', 'stopPlaying': 'Stop Playing', 'startPlaying': 'Start Playing', 'noImages': 'No Images', 'noImagesSubtitle': 'No images were recorded during this session. To capture an image, the camera viewfinder must be visible on the screen and the phone screen must be on.', 'tapToExpand': 'Tap images to expand', 'showingFiles': 'Showing %{count} files', 'imageN': 'Image %{n}', 'noData': 'No Data', 'noMqttData': 'No MQTT messages were recorded during this session, this could be due to no messages sent or a failure to connect to the broker.', 'noSensorData': 'This sensor did not report any data. This could be due to lack of sensor permissions or a low sampling frequency.', 'noSensorDataExtended': 'This sensor did not report any data. This may be due to lack of permissions, low sampling frequency or an unsupported sensor on this device.', 'noAnnotation': 'No Annotation', 'nothingTriggered': 'Nothing Triggered or Logging Disabled', 'nothingTriggeredSubtitle': 'No rules were triggered during this recording session. Rules are evaluated on every new data point, and at least once every minute. You may have also disabled rules logging -- See the advanced settings in Rules Engine.', 'showingUpTo100': 'Showing up to 100 items, please export to see all.', 'copied': 'Copied', 'noPlottableData': 'No Plottable Data', 'noPlottableDataSubtitle': 'This Bluetooth data does not contain any plottable fields.', 'selectData': 'Select Data', 'displayInDegrees': 'Display in Degrees', 'proportionalScale': 'Proportional Scale', 'location': 'Location', 'noLocation': 'No location data was recorded during this session.', 'neverOnRoute': 'Never on the Route', 'neverOnRouteSubtitle': 'No fix in this recording was within the maximum offset of the route.', 'loadingMap': 'Loading map, internet connection required.', 'reverseGeocoding': 'Reverse Geocoding', 'reverseGeocodingNotReady': 'Not ready yet, internet connection required.', 'reverseGeocodingFootnote': 'Reverse geocoding is based on the first coordinates of the recording.', 'noComment': 'No Comment', 'maxRate': 'Max Rate', 'rulesHint': 'Every time a rule is triggered, it is logged here. Rules are evaluated on every new data point, and at least once every minute.', 'bluetoothSensorsFootnote': '%{count} Bluetooth sensors. If a toggled sensor is not appearing here, it might not have advertised during the recording session.', 'mapStandard': 'Standard', 'mapHybrid': 'Hybrid', 'mapSatellite': 'Satellite', 'mapTerrain': 'Terrain', 'mapMuted': 'Muted', 'speed': 'Speed', 'altitude': 'Altitude', 'map': 'Map', 'coords': 'Coords', 'address': 'Address', 'linearReferencing': 'Linear Ref', 'route': 'Route', 'wkbrewEncoding': 'Creating Link', 'wkbrewEncodingNotReady': 'Encoding the track, this can take a moment.', 'wkbrewExplanation': "WKBrew is a free tool for viewing, sharing and converting geometry. The link below encodes this recording's GPS track entirely within the URL, with nothing stored anywhere else. Open it in any browser to view the track or convert it to GeoJSON, WKT and more.", 'wkbrewCopyLink': 'Copy Link', 'wkbrewOpen': 'Open', 'wkbrewSimplified': "To fit within WKBrew's URL length limit, the link encodes a simplified track of %{used} out of %{total} recorded points.", 'wkbrewSampledFootnote': 'The link encodes the sampled track rather than every recorded point.', 'summary': 'Summary', 'variableFormatTitle': 'Variable Format Data', 'variableFormatSubtitle': 'This sensor reports variable fields that cannot be plotted. Please export as JSON to view the data.'};
  565188:         r2[17] = r1;
  565189:         r1 = {'startRecording': 'Start Recording', 'end': 'End', 'endRecording': 'End Recording', 'paused': 'Paused', 'seconds': 'seconds', 'note': 'Note:', 'httpPush': 'HTTP Push', 'httpPushDataDropped': 'HTTP Push: Data Dropped', 'skipWriting': 'Stream Only, No Local Recording', 'mqtt': 'MQTT', 'mqttPush': 'MQTT Push', 'mqttPushDataDropped': 'MQTT Push: Data Dropped', 'pushInterruptionNotificationBody': 'Data is not getting through. Check your connection and server.', 'mqttSubscribe': 'MQTT Subscribe', 'meshtasticPush': 'Meshtastic Push', 'meshtasticPushLastSent': 'Meshtastic Push (Last Sent %{time})', 'coordinatesCloaked': 'Coordinates Cloaked', 'checkpointEnabledHour': 'Checkpoint Enabled Every Hour', 'checkpointEnabledHours': 'Checkpoint Enabled Every %{value} Hours', 'checkpointEnabledSchedule': 'Checkpoint Enabled: %{value}', 'ntpEnabled': 'NTP Enabled', 'locationPrewarming': 'Location Pre-Warming (Waiting)', 'locationPrewarmingAccuracy': 'Location Pre-Warming (±%{accuracy} m)', 'oneRuleEnabled': '1 Rule Enabled', 'nRulesEnabled': '%{count} Rules Enabled', 'endRecordingConfirm': 'Are you sure you want to end this recording session?', 'continueRecording': 'Continue Recording', 'recordingTapToWake': 'Recording (Tap to Wake)', 'endNow': 'End Now', 'renameRecording': 'Rename Recording', 'saveAndExport': 'Save & Export', 'annotations': 'Annotations', 'annotationPanelHint': 'Tap a preset to log a timestamped annotation, or enter a custom one.', 'annotationPanelCustomiseHint': 'Customise presets in settings.', 'custom': 'Custom', 'addCustomAnnotation': 'Add Custom Annotation', 'addAnnotationMessage': 'Record a comment associated with timestamp %{time} and press duration %{duration}ms. Leave empty to only bookmark the timestamp.', 'problematicPermission': 'Problematic Permission', 'locationPermissionMessage': 'Location access should be set to Always for continuous background measurements, or at least While Using the App for foreground recording.', 'sensorPermissionMessage': 'Please enable the permission for this sensor in the Settings app.', 'orientationOffset': 'Orientation Offset', 'orientationOffsetMessage': 'Sets the angle values to zero for calibration or mounting purposes. Takes effect the moment Set Zero is tapped, and lasts until the end of this recording session. Does not affect other sensors or alter previous orientation readings.', 'setZero': 'Set Zero', 'cameraControls': 'Camera Controls', 'cameraControlsLarge': 'Tap anywhere on the preview to focus, Pinch to zoom. Use the exposure slider to adjust brightness.', 'cameraControlsSmall': 'Tap anywhere on the preview to focus, Pinch to zoom. Expand the camera to see exposure controls.', 'tapToExpand': 'Tap to expand & control', 'keepAwakeAlert': 'Keep Awake', 'keepAwakeAlertMessage': 'This sensor may not work reliably when the screen is off. Would you like to keep the screen on during a recording? You can always change this later in the Settings.', 'keepAwakeNo': 'No Thanks', 'keepAwakeYes': 'Keep Screen On & Dim', 'serverError': 'Server Error', 'serverErrorMessage': 'The HTTP Push server responded with an error message: %{message}.', 'serverErrorCode': 'The HTTP Push server responded with code 499 indicating a server side error', 'maxRecordingsReached': 'Maximum Number of Stored Recordings Reached', 'maxRecordingsMessage': 'Sensor Logger can be used for free, for up to 10 locally stored recordings. To continue for free, export and delete some of your existing recordings. Alternatively, consider upgrading to any paid subscription, which unlocks the storing of unlimited recordings amongst other additional features.', 'noSensorsEnabled': 'No Sensors Enabled', 'noSensorsMessage': 'No sensors are toggled for this recording. Switch on the sensors you want to log data from.', 'watchDisconnected': 'Watch Disconnected', 'watchDisconnectedMessage': 'Watch measurements will not be recorded until the companion watch app is opened.', 'batteryLevelLow': 'Battery Level Low', 'batteryLevelMessage': 'The battery level is %{level}%. Sensor Logger may consume high power during recording.', 'lowStorageSpace': 'Low Storage Space', 'lowStorageMessage': 'This device has limited storage space remaining, you may wish to free up space.', 'notConnectedInternet': 'Not Connected To Internet', 'notConnectedMessage': 'This recording will only be saved locally. To contribute to the Study, you should upload it later from the Recordings page.', 'uploadRecording': 'Upload Recording', 'uploadToCloud': 'Upload the recording to Sensor Logger Cloud so the Study investigator can download it later.', 'uploadToBucket': 'Upload the recording to a storage Bucket that the investigator has set up.', 'uploadNow': 'Upload Now', 'uploadAndDelete': 'Upload and Delete', 'uploadAndDeleteMessage': 'This recording will be deleted from your device after it is uploaded successfully.', 'uploadInstructions': 'Upload Instructions', 'uploadInstructionsDefault': 'The Study investigator has not provided any upload instructions. You may contact the Study investigator for more information.', 'unknownDelivery': 'Unknown Delivery Mechanism', 'unknownDeliveryMessage': 'The Study investigator has specified an unknown delivery mechanism. You may contact the Study investigator for more information.', 'mqttError': 'MQTT Error', 'mqttErrorMessage': 'An error occurred while setting up the MQTT client: %{error}', 'installWatchApp': 'Install Watch App', 'installWearOSApp': 'Install WearOS App', 'watchConnected': 'Watch Connected', 'clear': 'Clear', 'scanning': 'Scanning', 'scan': 'Scan', 'potentialConfigIssues': 'Potential Configuration Issues', 'tapToScanDevices': 'Tap to scan for individual devices', 'sensorEnabled': 'enabled', 'sensorDisabled': 'disabled', 'offRoute': 'Off route', 'allBluetoothSensors': 'All Bluetooth Sensors', 'bluetoothUpgradeMessage': 'Upgrade to unlock recording all Bluetooth sensors at once, or scan and enable individual sensors for free.', 'recoveredStudyTitle': 'Recovered Recording', 'recoveredStudyMessage': 'We found a recording from your last Study session.', 'hintBar': null, 'sectionTitles': null};
  565190:         r3 = {'studyActive': 'Study Active', 'studyActiveMessage': 'Participating in "%{studyName}". Settings are prescribed. Tap for more.', 'studySettingsLocked': 'The configuration here is prescribed by the investigator. Leave the Study to change these.', 'exporting': 'Exporting Recording...', 'uploading': 'Uploading Recording: %{progress}%', 'keepAppOpen': 'Keep the app open until the upload is complete.'};
  565191:         r1[93] = r3;
  565192:         r3 = {'inertialSensors': 'Inertial Sensors', 'nonInertialSensors': 'Non-inertial Sensors', 'vision': 'Vision', 'watch': 'Watch', 'otherSensors': 'Other Sensors', 'deviceProperties': 'Device Properties', 'bluetoothBeacons': 'Bluetooth Beacons'};
  565193:         r1[94] = r3;
  565194:         r2[18] = r1;
  565195:         r1 = {'language': 'Language', 'troubleshooting': 'For troubleshooting, tap to visit tszheichoi.com/sensorloggerhelp', 'resetToDefaults': 'Reset to Defaults', 'restoreSettingsTitle': 'Restore Settings to Defaults', 'restoreSettingsMessage': 'Are you sure you want to restore all settings to their defaults? This will not affect any data you have collected.', 'restore': 'Restore', 'sendPhotos': 'Send Images', 'sendPhotosSubtitle': 'Include images in the payload when Camera enabled. Images encoded in base64 string of the JPEG bytes. Video mode not supported.', 'streamDescription': 'During recording, data is streamed to Sensor Logger Cloud, where you can watch it live in Mission Control and download it as hourly zip files, during and after the recording.', 'streamEnableSubtitle': 'Each recording gets a private link to its Stream. Anyone with the link can see it, and it counts towards your cloud storage.', 'streamSendImagesSubtitle': 'Include images in the Stream when Camera is enabled. Video mode not supported.', 'manageStreamsDescription': "Open a recording's details to view, share or delete its Stream. To see all your Streams, including those of recordings deleted from this device, verify an email in Sensor Logger Cloud, then visit sensorlogger.app/account with that email.", 'stream': null, 'skipWritingTitle': 'Skip Writing', 'skipWritingSubtitle': 'Skip writing data to disk to save space, and only stream to the server. Data is not saved if the transfer fails.', 'paid': 'Paid', 'sectionTitle': null, 'recordingMechanism': null, 'workflow': null, 'timestamps': null, 'clock': null, 'checkpoint': null, 'audioIndicator': null, 'additionalData': null, 'watch': null, 'camera': null, 'microphone': null, 'location': null, 'bluetooth': null, 'export': null, 'annotationPresets': null, 'samplingFrequencies': null, 'standardisation': null, 'sensorFusion': null, 'orderSensors': null, 'samplingReference': null, 'subscribersOnly': 'This feature is only available to subscribers.', 'pushInterruptions': null};
  565196:         r3 = {'enable': 'Enable Stream', 'storageExplanation': 'Stored Streams count towards your cloud storage.', 'tipAccess': 'Watch live online in Mission Control. Download hourly files or access everything with an API.', 'tipPrivacy': 'Streams are private, but anyone with the link can view them, both during and after. Reset the link to revoke access.', 'tipStorage': 'If your cloud storage fills up, streaming stops but your recording continues.', 'tipConnection': 'If the connection drops, a few minutes of data is buffered and sent when it returns. The local copy is always complete.', 'learnMore': 'Learn More About Streams'};
  565197:         r1[12] = r3;
  565198:         r3 = {'recordingMechanism': 'Recording Mechanism', 'recordingWorkflow': 'Recording Workflow', 'timestamps': 'Timestamps', 'clock': 'Clock', 'microphone': 'Microphone', 'location': 'Location', 'bluetooth': 'Bluetooth', 'customDecoders': 'Custom Decoders', 'additionalData': 'Additional Data', 'camera': 'Camera', 'watch': 'Apple Watch', 'checkpoint': 'Checkpoint', 'standardisation': 'Standardisation', 'httpPush': 'HTTP Push', 'mqttPublishing': 'MQTT Publishing', 'mqttSubscription': 'MQTT Subscription', 'pushInterruptions': 'Interruptions', 'meshtastic': 'Meshtastic', 'samplingFrequencies': 'Sampling Frequencies', 'samplingReference': 'Sampling Reference', 'sensorSections': 'Sensor Sections', 'annotationPresets': 'Annotation Presets', 'exportShareRestore': 'Export, Share & Restore', 'deviceSettings': 'Device Settings', 'language': 'Language', 'manageStreams': 'Manage Streams', 'streamTips': 'Stream Tips', 'audioIndicator': 'Audio Indicator'};
  565199:         r1[16] = r3;
  565200:         r3 = {'confirmBeforeEnding': 'Confirm Before Ending', 'confirmBeforeEndingSubtitle': 'Displays a dialogue when tapping the "End Recording" button to prevent accidental inputs.', 'smartName': 'Smart Name', 'smartNameSubtitle': 'Automatically name recordings based on location, if the Location sensor is enabled.', 'keepAwake': 'Keep Awake', 'keepAwakeSubtitle': 'Keeps the screen on and prevents the device from locking. Useful for Camera and Bluetooth recordings which may not work in the background.', 'keepAwakeOff': 'Off', 'keepAwakeOn': 'On', 'keepAwakeOnDim': 'On & Dim', 'keepAwakeOnBlack': 'On & Black', 'proximityLock': 'Proximity Lock', 'proximityLockSubtitle': 'Turns the screen off, even if Keep Awake is on, during recording when the proximity sensor is triggered. Avoid accidental inputs and save battery when the phone is in pocket. Otherwise behaves as if the screen is on.', 'inlinePreview': 'Inline Preview', 'inlinePreviewSubtitle': 'Display live sensor data during recording. May impact performance on resource-constrained devices.', 'liveActivity': 'Live Activity', 'liveActivitySubtitle': 'Show the recording timer on the Lock Screen and Dynamic Island, with buttons to annotate or stop. Buttons open the app.', 'inlinePreviewHistory': 'Preview History', 'inlinePreviewHistorySubtitle': 'Controls how much data is shown in the inline preview. A longer history may reduce performance.', 'inlinePreviewHistory50': 'Short', 'inlinePreviewHistory100': 'Medium', 'inlinePreviewHistory200': 'Long', 'startRecordingOnBoot': 'Start Recording on Boot', 'startRecordingOnBootSubtitle': 'Starts recording when the device boots up. Useful for long term data collection.', 'extraPermissionRequired': 'Extra Permission Required', 'extraPermissionMessage': "To start recording on boot, it must be granted the 'Appear on top' permission. Please grant it on the following screen."};
  565201:         r1[17] = r3;
  565202:         r3 = {'workflow': 'Workflow', 'workflowSubtitle': "In classic mode, data is saved in the background for management and exporting when a recording ends. In integrated mode, you'll be prompted to rename and export. Data is always saved regardless. Recordings ended on the watch app always follow the classic workflow.", 'workflowClassic': 'Classic', 'workflowIntegrated': 'Integrated', 'cacheNames': 'Cache Names', 'cacheNamesSubtitle': 'When a recording is named in the Integrated workflow, cache the name and location so that future recordings made within ~100m default to it.', 'cannotChangeInStudy': 'You cannot change workflow settings whilst in a Study.'};
  565203:         r1[18] = r3;
  565204:         r3 = {'humanReadable': 'Human Readable', 'humanReadableSubtitle': 'Epoch nanosecond and seconds elapsed are always logged. Additionally log timestamps in human readable format.', 'humanReadableSubscription': 'You need a paid subscription to enable human readable timestamps. Alternatively, you can parse the epoch timestamps in post-processing yourself.', 'timestampFormat': 'Timestamp Format', 'timestampFormatSubtitle': 'Whether the timestamp column should be in local time or UTC.'};
  565205:         r1[19] = r3;
  565206:         r3 = {'infoText': 'Choose how timestamps are generated for measurements.', 'deviceClockSubtitle': 'Use the device clock for timestamps. May drift over time or vary between devices.', 'networkTimeProtocolSubtitle': 'Synchronise timestamps to a Network Time Protocol (NTP) server. Useful for aligning measurements across devices.', 'ntpSubscription': 'You need a paid subscription to enable NTP Time synchronisation.'};
  565207:         r1[20] = r3;
  565208:         r3 = {'checkpoint': 'Enable Checkpoint', 'checkpointSubtitle': 'Recordings will be automatically chunked at the specified interval, with no interruption.', 'interval': 'Interval', 'hour': '1 hour', 'hours': '{{value}} hours', 'backupCallout': 'Use together with Backup to chunk and upload long recordings automatically, with no manual steps.', 'mode': 'Timing', 'modeRelative': 'Relative', 'modeTimeOfDay': 'Time of Day', 'modeSubtitle': "In Relative, the interval counts from the moment the recording starts. In Time of Day, the interval counts from midnight in this device's local time.", 'scheduleDay': 'At Midnight', 'scheduleHalfDay': 'At Midnight and Noon', 'scheduleHour': 'On the Hour', 'scheduleEvery': 'Every {{value}} Hours Starting at Midnight'};
  565209:         r1[21] = r3;
  565210:         r3 = {'startStopTone': 'Start & Stop Tone', 'startStopToneSubtitle': 'Plays a chime when recording starts and stops.', 'previewStart': 'Recording Start', 'previewStop': 'Recording End', 'intervalTone': 'Interval Reminder', 'intervalToneSubtitle': 'Plays a periodic tone during recording as a reminder. May interfere with the Microphone sensor.', 'toneType': 'Tone Type', 'preview': 'Preview Tone', 'sec': '{{value}}s', 'min': '{{value}}m', 'custom': 'Custom', 'change': 'Change', 'everySeconds': 'Every {{value}} seconds', 'everyMinutes': 'Every {{value}} minutes', 'intervalPromptTitle': 'Interval (seconds)', 'intervalPromptMessage': 'Enter an interval between 1 and 86,400 seconds (24 hours).', 'invalidInterval': 'Invalid Interval', 'invalidIntervalMessage': 'Please enter a whole number between 1 and 86,400.'};
  565211:         r1[22] = r3;
  565212:         r3 = {'uncalibratedValues': 'Uncalibrated Values', 'uncalibratedValuesSubtitle': 'Choose which accelerometer, gyroscope and magnetometer streams are saved. Uncalibrated logs raw values for low-level post-processing or custom fusion. Other sensors and fused streams like orientation and gravity are unaffected.', 'calibratedOnly': 'Calibrated Only', 'both': 'Both', 'uncalibratedOnly': 'Uncalibrated Only', 'uncalibratedOnlyWarning': 'Calibrated streams are not saved. Most tools expect these files.', 'uncalibratedUnavailableWarning': 'This device has no uncalibrated accelerometer, so no accelerometer data will be recorded at all. Choose Both or Calibrated Only.', 'additionalLocationData': 'Additional Location Data', 'additionalLocationDataSubtitle': 'By default, only fused location is logged. Log additional measurements from GPS-only and from network-only.', 'learnMoreLocation': 'Learn More About Location Data', 'additionalOrientationData': 'Additional Orientation Data', 'additionalOrientationDataSubtitle': 'When enabled, the following orientation sensors are recorded:', 'learnMoreOrientation': 'Learn More About Orientation Data'};
  565213:         r1[23] = r3;
END SOURCE EXCERPT

### Match 2 (source line 565464)

SOURCE EXCERPT
  565459:         r2[14] = r1;
  565460:         r1 = {'sectionCustomise': 'Personalizar', 'sectionUpgrades': 'Mejoras', 'sectionResources': 'Recursos', 'sectionReferences': 'Referencias', 'sectionSupport': 'Soporte', 'sectionInfo': 'Info', 'theme': 'Tema', 'colours': 'Colores', 'subscribe': 'Suscripción', 'subscribeSubtext': 'Funciones premium', 'cloud': 'Sensor Logger Cloud', 'cloudSubtext': 'Para Estudios, Historias y Respaldo', 'appIcon': 'Icono de la app', 'appIconSubtext': 'Cambiar el Icono', 'helpMe': 'Ayuda', 'helpSubtext': 'Documentación útil', 'feedback': 'Comentarios', 'feedbackSubtext': 'Ayuda a mejorar Sensor Logger', 'resources': 'Recursos', 'resourcesSubtext': 'Tutoriales y código', 'whatsNew': 'Novedades', 'whatsNewSubtext': 'Notas de la versión', 'privacy': 'Privacidad', 'privacySubtext': 'tldr: Tus datos son privados', 'terms': 'Términos del Servicio', 'termsSubtext': 'tldr: La letra pequeña', 'aboutItem': 'Acerca de', 'aboutSubtext': 'Sitio web de Sensor Logger', 'loggerLabsSubtext': 'Explora otras apps', 'unitReference': 'Referencia de Unidades', 'unitSubtext': 'Guía de unidades', 'coordinateReference': 'Referencia de Coordenadas', 'coordinateSubtext': 'Guía de ejes', 'samplingReference': 'Referencia de Muestreo', 'samplingSubtext': 'Guía de frecuencias', 'deepLinksReference': 'Referencia de vínculos directos', 'deepLinksSubtextIos': 'Automatiza con iOS Shortcuts', 'deepLinksSubtextAndroid': 'Para automatización fácil', 'skills': 'Skills', 'skillsSubtext': 'Para agentes de IA y de programación', 'sandboxSubtext': 'Minijuegos y experimentos', 'zooSubtext': 'Algoritmos de código abierto', 'emailSupport': 'Soporte por Email', 'emailSubtext': 'Para usuarios Pro y Ultimate', 'versionBuild': 'Versión %{version} Build %{build}', 'update': 'Actualizar', 'moreInspiration': 'Más Inspiración', 'physicist': 'Físico', 'reservedColours': 'Colores Reservados', 'reservedColoursMessage': 'Este color está reservado para suscriptores. Suscríbete a Sensor Logger para desbloquearlo.', 'language': 'Idioma', 'languageSubtext': 'Cambiar el idioma', 'healthCheck': 'Chequeo de salud', 'healthCheckSubtext': 'Diagnosticar problemas de grabación'};
  565461:         r2[15] = r1;
  565462:         r1 = {'waitingForData': 'Esperando Datos', 'waitingForDataSubtitle': 'Esperando valores de los sensores.', 'noPlottableData': 'Sin Datos Graficables', 'noPlottableDataSubtitle': 'Estos datos Bluetooth no contienen campos graficables.', 'selectData': 'Seleccionar Datos', 'samples': 'Muestras', 'connectingDevice': 'Conectando al dispositivo para datos adicionales.', 'totalAccelerationWarning': 'Sensor Logger muestra aceleración total (incluida gravedad) ya que tu dispositivo carece de sensores para aceleración sin gravedad.', 'compassCalibrationWarning': "'Calibración de Brújula' y 'Calibración de Movimiento y Distancia' deben estar habilitadas en Ajustes > Privacidad > Servicios de Ubicación > Servicios del Sistema, sino se reportarán como 0 o los archivos estarán vacíos.", 'latestReadings': 'Últimas Lecturas', 'waitingForSensor': 'Esperando datos del sensor...', 'liveReadings': 'Lecturas en vivo de este sensor.', 'decodedData': 'Datos Decodificados', 'waitingForAdditional': 'Esperando datos adicionales...', 'decodedInfo': 'Información decodificada. Toca para copiar.', 'deviceInformation': 'Información del Dispositivo', 'deviceInformationDescription': 'Leída desde el dispositivo conectado.', 'sensorInformation': 'Info del Sensor', 'sensorInfoDescription': 'El fabricante proporcionó esta información. Toca para copiar.', 'bluetoothResources': 'Recursos Bluetooth', 'analysisResources': 'Recursos de Análisis', 'cameraPermission': 'Esperando cámara. Verifica los permisos de Sensor Logger en Ajustes si persiste.', 'instantaneous': 'Instantáneo', 'rollingAverage': 'Promedio Móvil', 'description': 'Descripción', 'importantNotes': 'Notas Importantes', 'watchConnectionReliability': '¿Cómo mejorar la confiabilidad de conexión del reloj?', 'sampling': 'Muestreo', 'settingShortcuts': 'Atajos de Configuración', 'units': 'Unidades', 'viewUnitReference': 'Ver Referencia de Unidades', 'viewCoordinateReference': 'Ver Referencia de Coordenadas', 'standardisationEnabled': 'La estandarización de unidades y coordenadas está activada. Toca para aprender.'};
  565463:         r2[16] = r1;
  565464:         r1 = {'startRecording': 'Iniciar Grabación', 'end': 'Fin', 'endRecording': 'Fin grabación', 'paused': 'Pausado', 'seconds': 'segundos', 'note': 'Nota:', 'httpPush': 'HTTP Push', 'httpPushDataDropped': 'HTTP Push: Datos descartados', 'skipWriting': 'Solo Transmitir, Sin Grabación Local', 'mqtt': 'MQTT', 'mqttPush': 'MQTT Push', 'mqttPushDataDropped': 'MQTT Push: Datos descartados', 'pushInterruptionNotificationBody': 'Los datos no están llegando. Revisa tu conexión y tu servidor.', 'mqttSubscribe': 'MQTT Subscribe', 'meshtasticPush': 'Meshtastic Push', 'meshtasticPushLastSent': 'Meshtastic Push (último envío %{time})', 'coordinatesCloaked': 'Coordenadas ocultas', 'checkpointEnabledHour': 'Checkpoint activado cada hora', 'checkpointEnabledHours': 'Checkpoint activado cada %{value} horas', 'checkpointEnabledSchedule': 'Checkpoint activado: %{value}', 'ntpEnabled': 'NTP activado', 'locationPrewarming': 'Precalentamiento de Location (Esperando)', 'locationPrewarmingAccuracy': 'Precalentamiento de Location (±%{accuracy} m)', 'oneRuleEnabled': '1 regla activada', 'nRulesEnabled': '%{count} reglas activadas', 'endRecordingConfirm': '¿Finalizar esta sesión de grabación?', 'continueRecording': 'Continuar Grabando', 'recordingTapToWake': 'Grabando (toca para activar)', 'endNow': 'Finalizar Ahora', 'renameRecording': 'Renombrar Grabación', 'saveAndExport': 'Guardar y Exportar', 'annotations': 'Anotaciones', 'annotationPanelHint': 'Toca un ajuste predefinido para registrar una anotación con marca de tiempo, o ingresa una personalizada.', 'annotationPanelCustomiseHint': 'Personaliza los ajustes predefinidos en la configuración.', 'custom': 'Introducir', 'addCustomAnnotation': 'Agregar Anotación', 'addAnnotationMessage': 'Registra un comentario en la marca de tiempo %{time} con duración de pulsación de %{duration}ms. Deja vacío para solo marcar la hora.', 'problematicPermission': 'Permiso Problemático', 'locationPermissionMessage': 'El acceso a ubicación debe configurarse en Siempre para mediciones continuas en segundo plano, o al menos Durante el Uso para grabación en primer plano.', 'sensorPermissionMessage': 'Habilita el permiso para este sensor en Ajustes.', 'orientationOffset': 'Compensación de Orientación', 'orientationOffsetMessage': 'Establece los valores de ángulo a cero para calibración o montaje. Tiene efecto al tocar Establecer Cero y dura hasta el final de esta sesión. No afecta otros sensores ni lecturas previas.', 'setZero': 'Establecer Cero', 'cameraControls': 'Controles de Cámara', 'cameraControlsLarge': 'Toca en cualquier lugar para enfocar, pellizca para zoom. Usa el control de exposición para ajustar el brillo.', 'cameraControlsSmall': 'Toca en cualquier lugar para enfocar, pellizca para zoom. Expande la cámara para ver controles de exposición.', 'tapToExpand': 'Toca para expandir', 'keepAwakeAlert': 'Mantener activo', 'keepAwakeAlertMessage': 'Este sensor puede no funcionar de manera confiable cuando la pantalla está apagada. ¿Desea mantener la pantalla encendida durante la grabación? Siempre puede cambiar esto más tarde en Configuración.', 'keepAwakeNo': 'No, gracias', 'keepAwakeYes': 'Mantener pantalla y atenuar', 'serverError': 'Error del Servidor', 'serverErrorMessage': 'El servidor HTTP Push respondió con error: %{message}.', 'serverErrorCode': 'El servidor HTTP Push respondió con código 499 indicando un error del servidor', 'maxRecordingsReached': 'Límite de Grabaciones Alcanzado', 'maxRecordingsMessage': 'Sensor Logger es gratis hasta 10 grabaciones locales. Para continuar gratis, exporta y elimina grabaciones existentes. O actualiza a una suscripción paga para grabaciones ilimitadas.', 'noSensorsEnabled': 'Sin Sensores Habilitados', 'noSensorsMessage': 'No hay sensores activados para esta grabación. Activa los sensores de los que deseas registrar datos.', 'watchDisconnected': 'Reloj Desconectado', 'watchDisconnectedMessage': 'Las mediciones del reloj no se grabarán hasta que se abra la app del reloj.', 'batteryLevelLow': 'Batería Baja', 'batteryLevelMessage': 'La batería está al %{level}%. Sensor Logger puede consumir mucha energía durante la grabación.', 'lowStorageSpace': 'Poco Espacio', 'lowStorageMessage': 'Este dispositivo tiene poco espacio de almacenamiento, considera liberar espacio.', 'notConnectedInternet': 'Sin Conexión a Internet', 'notConnectedMessage': 'Esta grabación solo se guardará localmente. Para contribuir al estudio, súbela más tarde desde la página de Grabaciones.', 'uploadRecording': 'Subir Grabación', 'uploadToCloud': 'Sube la grabación a Sensor Logger Cloud para que el investigador la descargue más tarde.', 'uploadToBucket': 'Sube la grabación al almacenamiento configurado por el investigador.', 'uploadNow': 'Subir Ahora', 'uploadAndDelete': 'Subir y Eliminar', 'uploadAndDeleteMessage': 'Esta grabación se eliminará de su dispositivo después de subirse correctamente.', 'uploadInstructions': 'Instrucciones de Subida', 'uploadInstructionsDefault': 'El investigador no proporcionó instrucciones de subida. Puedes contactarlo para más información.', 'unknownDelivery': 'Mecanismo Desconocido', 'unknownDeliveryMessage': 'El investigador especificó un mecanismo de entrega desconocido. Contacta al investigador para más información.', 'mqttError': 'Error MQTT', 'mqttErrorMessage': 'Ocurrió un error al configurar el cliente MQTT: %{error}', 'installWatchApp': 'Instalar App Reloj', 'installWearOSApp': 'Instalar WearOS', 'watchConnected': 'Reloj Conectado', 'clear': 'Limpiar', 'scanning': 'Escaneando', 'scan': 'Escanear', 'potentialConfigIssues': 'Posibles problemas de configuración', 'tapToScanDevices': 'Toca para buscar dispositivos individuales', 'sensorEnabled': 'Habilitado', 'sensorDisabled': 'Deshabilitado', 'offRoute': 'Fuera de ruta', 'allBluetoothSensors': 'Todos los sensores Bluetooth', 'bluetoothUpgradeMessage': 'Actualiza para desbloquear la grabación de todos los sensores Bluetooth a la vez, o escanea y habilita sensores individuales gratis.', 'recoveredStudyTitle': 'Grabación recuperada', 'recoveredStudyMessage': 'Hemos encontrado una grabación de su última sesión de Estudio.', 'hintBar': null, 'sectionTitles': null};
  565465:         r3 = {'studyActive': 'Estudio activo', 'studyActiveMessage': 'Participando en "%{studyName}". La configuración está prescrita. Toca para más.', 'studySettingsLocked': 'La configuración aquí está prescrita por el investigador. Abandona el estudio para cambiarla.', 'exporting': 'Exportando grabación...', 'uploading': 'Subiendo grabación: %{progress}%', 'keepAppOpen': 'Mantén la aplicación abierta hasta que se complete la carga.'};
  565466:         r1[93] = r3;
  565467:         r3 = {'inertialSensors': 'Sensores inerciales', 'nonInertialSensors': 'Sensores no inerciales', 'vision': 'Visión', 'watch': 'Reloj', 'otherSensors': 'Otros sensores', 'deviceProperties': 'Propiedades del dispositivo', 'bluetoothBeacons': 'Balizas Bluetooth'};
  565468:         r1[94] = r3;
  565469:         r2[17] = r1;
  565470:         r1 = {'language': 'Idioma', 'troubleshooting': 'Para solucionar problemas, toca para visitar tszheichoi.com/sensorloggerhelp', 'resetToDefaults': 'Restablecer', 'restoreSettingsTitle': 'Restaurar ajustes predeterminados', 'restoreSettingsMessage': '¿Está seguro de que desea restaurar todos los ajustes a sus valores predeterminados? Los datos recopilados no se verán afectados.', 'restore': 'Restaurar', 'sendPhotos': 'Enviar imágenes', 'sendPhotosSubtitle': 'Incluir imágenes en los datos cuando la cámara está activada. Imágenes codificadas en cadena base64 de los bytes JPEG. El modo de vídeo no es compatible.', 'streamDescription': 'Durante la grabación, los datos se transmiten a Sensor Logger Cloud, donde puedes verlos en directo en Mission Control y descargarlos como archivos zip por horas, durante y después de la grabación.', 'streamEnableSubtitle': 'Cada grabación recibe un enlace privado a su Stream. Cualquiera con el enlace puede verlo, y cuenta para tu almacenamiento en la nube.', 'streamSendImagesSubtitle': 'Incluye imágenes en el Stream cuando la cámara está activada. El modo de vídeo no es compatible.', 'manageStreamsDescription': 'Abre los detalles de una grabación para ver, compartir o eliminar su Stream. Para ver todos tus Streams, incluidos los de grabaciones eliminadas de este dispositivo, verifica un correo electrónico en Sensor Logger Cloud y luego visita sensorlogger.app/account con ese correo.', 'stream': null, 'skipWritingTitle': 'No guardar localmente', 'skipWritingSubtitle': 'No guardar datos en el dispositivo para ahorrar espacio y solo transmitir al servidor. Los datos se perderán si la transferencia falla.', 'paid': 'Pago', 'sectionTitle': null, 'recordingMechanism': null, 'workflow': null, 'timestamps': null, 'clock': null, 'checkpoint': null, 'audioIndicator': null, 'additionalData': null, 'watch': null, 'camera': null, 'microphone': null, 'location': null, 'bluetooth': null, 'export': null, 'annotationPresets': null, 'samplingFrequencies': null, 'standardisation': null, 'sensorFusion': null, 'orderSensors': null, 'samplingReference': null, 'subscribersOnly': 'Esta función solo está disponible para suscriptores.', 'pushInterruptions': null};
  565471:         r3 = {'enable': 'Activar Stream', 'storageExplanation': 'Los Streams guardados cuentan para tu almacenamiento en la nube.', 'tipAccess': 'Mira en directo en línea en Mission Control. Descarga los archivos por hora o accede a todo con una API.', 'tipPrivacy': 'Los Streams son privados, pero cualquiera con el enlace puede verlos, durante y después. Restablece el enlace para revocar el acceso.', 'tipStorage': 'Si tu almacenamiento en la nube se llena, la transmisión se detiene, pero tu grabación continúa.', 'tipConnection': 'Si se pierde la conexión, se guardan unos minutos de datos y se envían cuando vuelve. La copia local siempre está completa.', 'learnMore': 'Más información sobre Streams'};
  565472:         r1[12] = r3;
  565473:         r3 = {'recordingMechanism': 'Mecanismo de Grabación', 'recordingWorkflow': 'Flujo de Grabación', 'timestamps': 'Tiempo', 'clock': 'Reloj', 'microphone': 'Micrófono', 'location': 'Ubicación', 'bluetooth': 'Bluetooth', 'customDecoders': 'Decodificadores personalizados', 'additionalData': 'Datos Adicionales', 'camera': 'Cámara', 'watch': 'Apple Watch', 'checkpoint': 'Checkpoint', 'standardisation': 'Estandarización', 'httpPush': 'Envío HTTP', 'mqttPublishing': 'Publicación MQTT', 'mqttSubscription': 'Suscripción MQTT', 'pushInterruptions': 'Interrupciones', 'meshtastic': 'Meshtastic', 'samplingFrequencies': 'Frec. de Muestreo', 'samplingReference': 'Ref. de Muestreo', 'sensorSections': 'Sensores', 'annotationPresets': 'Anotaciones', 'exportShareRestore': 'Exportar y Restaurar', 'deviceSettings': 'Dispositivo', 'language': 'Idioma', 'manageStreams': 'Gestionar Streams', 'streamTips': 'Consejos de Stream', 'audioIndicator': 'Indicador de Audio'};
  565474:         r1[16] = r3;
  565475:         r3 = {'confirmBeforeEnding': 'Confirmar Antes', 'confirmBeforeEndingSubtitle': 'Muestra un diálogo al tocar "Finalizar" para evitar entradas accidentales.', 'smartName': 'Nombre Inteligente', 'smartNameSubtitle': 'Nombra grabaciones automáticamente según ubicación si el sensor está activo.', 'keepAwake': 'Mantener Activo', 'keepAwakeSubtitle': 'Mantiene la pantalla encendida. Útil para cámara y Bluetooth que pueden no funcionar en segundo plano.', 'keepAwakeOff': 'Apagado', 'keepAwakeOn': 'Encendido', 'keepAwakeOnDim': 'Encendido y Atenuado', 'keepAwakeOnBlack': 'Encendido y Negro', 'proximityLock': 'Bloqueo por Proximidad', 'proximityLockSubtitle': 'Apaga la pantalla durante grabación cuando se activa el sensor de proximidad. Evita entradas accidentales.', 'inlinePreview': 'Vista en Vivo', 'inlinePreviewSubtitle': 'Muestra datos en tiempo real. Puede afectar rendimiento en dispositivos limitados.', 'liveActivity': 'Actividad en vivo', 'liveActivitySubtitle': 'Muestra el temporizador de grabación en la pantalla de bloqueo y la Dynamic Island, con botones para anotar o detener. Los botones abren la app.', 'inlinePreviewHistory': 'Historial de Vista Previa', 'inlinePreviewHistorySubtitle': 'Controla cuántos datos se muestran en la vista previa en línea. Un historial más largo puede reducir el rendimiento.', 'inlinePreviewHistory50': 'Corto', 'inlinePreviewHistory100': 'Medio', 'inlinePreviewHistory200': 'Largo', 'startRecordingOnBoot': 'Iniciar al Arrancar', 'startRecordingOnBootSubtitle': 'Inicia grabación al arrancar el dispositivo. Útil para recopilación prolongada.', 'extraPermissionRequired': 'Permiso Extra Requerido', 'extraPermissionMessage': "Para iniciar al arrancar, debe concederse el permiso 'Aparecer encima'. Concédelo en la siguiente pantalla."};
  565476:         r1[17] = r3;
  565477:         r3 = {'workflow': 'Flujo de Trabajo', 'workflowSubtitle': 'En modo clásico, datos se guardan en segundo plano. En modo integrado, se te pedirá renombrar y exportar. Los datos siempre se guardan.', 'workflowClassic': 'Clásico', 'workflowIntegrated': 'Integrado', 'cacheNames': 'Guardar Nombres', 'cacheNamesSubtitle': 'Guarda el nombre y ubicación en modo integrado para futuras grabaciones en ~100m.', 'cannotChangeInStudy': 'No puedes cambiar la configuración del flujo de trabajo mientras estás en un estudio.'};
  565478:         r1[18] = r3;
  565479:         r3 = {'humanReadable': 'Legible', 'humanReadableSubtitle': 'Los nanosegundos de época y los segundos transcurridos siempre se registran. Registrar además marcas de tiempo en formato legible.', 'humanReadableSubscription': 'Necesita una suscripción de pago para habilitar las marcas de tiempo legibles. Alternativamente, puede analizar las marcas de tiempo de época en el posprocesamiento por su cuenta.', 'timestampFormat': 'Formato de marca de tiempo', 'timestampFormatSubtitle': 'Si la columna de marca de tiempo debe estar en hora local o UTC.'};
  565480:         r1[19] = r3;
  565481:         r3 = {'infoText': 'Elija cómo se generan las marcas de tiempo para las mediciones.', 'deviceClockSubtitle': 'Usar el reloj del dispositivo para las marcas de tiempo. Puede desviarse con el tiempo o variar entre dispositivos.', 'networkTimeProtocolSubtitle': 'Sincronizar las marcas de tiempo con un servidor Network Time Protocol (NTP). Útil para alinear mediciones entre dispositivos.', 'ntpSubscription': 'Necesita una suscripción de pago para habilitar la sincronización de tiempo NTP.'};
  565482:         r1[20] = r3;
  565483:         r3 = {'checkpoint': 'Activar Checkpoint', 'checkpointSubtitle': 'Las grabaciones se dividirán automáticamente en el intervalo especificado, sin interrupción.', 'interval': 'Intervalo', 'hour': '1 hora', 'hours': '{{value}} horas', 'backupCallout': 'Úsalo junto con Respaldo para dividir y subir grabaciones largas automáticamente, sin pasos manuales.', 'mode': 'Momento', 'modeRelative': 'Relativo', 'modeTimeOfDay': 'Hora del día', 'modeSubtitle': 'En Relativo, el intervalo se cuenta desde que empieza la grabación. En Hora del día, el intervalo se cuenta desde la medianoche en la hora local de este dispositivo.', 'scheduleDay': 'a medianoche', 'scheduleHalfDay': 'a medianoche y al mediodía', 'scheduleHour': 'cada hora en punto', 'scheduleEvery': 'cada {{value}} horas a partir de la medianoche'};
  565484:         r1[21] = r3;
  565485:         r3 = {'startStopTone': 'Tono de Inicio y Parada', 'startStopToneSubtitle': 'Reproduce un sonido cuando la grabación comienza y se detiene.', 'previewStart': 'Inicio de Grabación', 'previewStop': 'Fin de Grabación', 'intervalTone': 'Recordatorio de Intervalo', 'intervalToneSubtitle': 'Reproduce un tono periódico durante la grabación como recordatorio. Puede interferir con el sensor de micrófono.', 'toneType': 'Tipo de Tono', 'preview': 'Vista Previa del Tono', 'sec': '{{value}}s', 'min': '{{value}}m', 'custom': 'Personalizado', 'change': 'Cambiar', 'everySeconds': 'Cada {{value}} segundos', 'everyMinutes': 'Cada {{value}} minutos', 'intervalPromptTitle': 'Intervalo (segundos)', 'intervalPromptMessage': 'Ingrese un intervalo entre 1 y 86.400 segundos (24 horas).', 'invalidInterval': 'Intervalo Inválido', 'invalidIntervalMessage': 'Ingrese un número entero entre 1 y 86.400.'};
  565486:         r1[22] = r3;
  565487:         r3 = {'uncalibratedValues': 'Valores Sin Calibrar', 'uncalibratedValuesSubtitle': 'Elige qué flujos del acelerómetro, giroscopio y magnetómetro se guardan. Sin Calibrar registra valores brutos para post-procesamiento de bajo nivel o fusión personalizada. Los demás sensores y los flujos fusionados como orientación y gravedad no se ven afectados.', 'calibratedOnly': 'Solo Calibrado', 'both': 'Ambos', 'uncalibratedOnly': 'Solo Sin Calibrar', 'uncalibratedOnlyWarning': 'Los flujos calibrados no se guardan. La mayoría de las herramientas esperan estos archivos.', 'uncalibratedUnavailableWarning': 'Este dispositivo no tiene acelerómetro sin calibrar, por lo que no se registrará ningún dato de acelerómetro. Elige Ambos o Solo Calibrado.', 'additionalLocationData': 'Datos Adicionales de Ubicación', 'additionalLocationDataSubtitle': 'Por defecto, solo se registra ubicación fusionada. Registra mediciones adicionales de GPS y red.', 'learnMoreLocation': 'Más Sobre Datos de Ubicación', 'additionalOrientationData': 'Datos Adicionales de Orientación', 'additionalOrientationDataSubtitle': 'Cuando está activado, se registran los siguientes sensores de orientación:', 'learnMoreOrientation': 'Más Sobre Datos de Orientación'};
  565488:         r1[23] = r3;
END SOURCE EXCERPT

### Match 3 (source line 565743)

SOURCE EXCERPT
  565738:         r2[15] = r1;
  565739:         r1 = {'waitingForData': '等待数据', 'waitingForDataSubtitle': '等待传感器报告数值。', 'noPlottableData': '无可绘制数据', 'noPlottableDataSubtitle': '此蓝牙数据不包含任何可绘制字段。', 'selectData': '选择数据', 'samples': '样本', 'connectingDevice': '正在连接设备以获取额外数据。', 'totalAccelerationWarning': 'Sensor Logger显示总加速度（包括重力），因为您的设备缺少记录不含重力加速度的传感器。', 'compassCalibrationWarning': '需要在"设置">"隐私与安全">"定位服务">"系统服务"中启用"指南针校准"和"运动校准与距离"，否则数据将报告为0或文件将为空。', 'latestReadings': '最新读数', 'waitingForSensor': '等待传感器数据...', 'liveReadings': '此传感器的实时读数。', 'decodedData': '解码数据', 'waitingForAdditional': '等待额外数据...', 'decodedInfo': '已解码信息。点击复制。', 'deviceInformation': '设备信息', 'deviceInformationDescription': '从已连接的设备读取。', 'sensorInformation': '传感器信息', 'sensorInfoDescription': '设备制造商提供的传感器信息。点击复制。', 'bluetoothResources': '蓝牙资源', 'analysisResources': '分析资源', 'cameraPermission': '等待相机。如果问题持续，请在设置中检查 Sensor Logger 的相机权限。', 'instantaneous': '瞬时', 'rollingAverage': '滚动平均', 'description': '描述', 'importantNotes': '重要说明', 'watchConnectionReliability': '如何提高手表连接可靠性？', 'sampling': '采样', 'settingShortcuts': '设置快捷方式', 'units': '单位', 'viewUnitReference': '查看单位参考', 'viewCoordinateReference': '查看坐标参考', 'standardisationEnabled': '单位和坐标标准化已启用。点击了解。'};
  565740:         r2[16] = r1;
  565741:         r1 = {'annotationHint': '要在记录过程中添加注释，请点击日志屏幕上的铅笔图标。按住可控制持续时间。', 'loadingData': '正在加载 %{progress}%', 'samplingThinned': '显示全部数据。抽样 1:%{stride}。', 'samplingCutOff': '显示数据的前 %{percent}%。', 'samplingCutOffThinned': '显示数据的前 %{percent}%。抽样 1:%{stride}。', 'samplingInfoTitle': '抽样数据', 'samplingInfo': '为保持绘图流畅，图表每 %{stride} 个样本显示 1 个。导出记录即可获取全部样本。', 'samplingLoadAll': '点击加载全部。', 'samplingMetricsFootnote': '这些指标基于所显示的样本计算。', 'exportPlot': '导出图表', 'secondsElapsed': '经过秒数', 'buildDashboard': '构建故事', 'stopPlaying': '停止播放', 'startPlaying': '开始播放', 'noImages': '无图片', 'noImagesSubtitle': '此次记录期间未拍摄任何图片。要拍摄图片，相机取景框必须在屏幕上可见且手机屏幕必须开启。', 'tapToExpand': '点击图片展开', 'showingFiles': '显示 %{count} 个文件', 'imageN': '图片 %{n}', 'noData': '无数据', 'noMqttData': '此次记录期间未收到 MQTT 消息，可能是因为未发送消息或无法连接到代理。', 'noSensorData': '此传感器未报告任何数据。可能是因为缺少传感器权限或采样频率过低。', 'noSensorDataExtended': '此传感器未报告任何数据。可能是因为缺少权限、采样频率过低或此设备不支持该传感器。', 'noAnnotation': '无注释', 'nothingTriggered': '未触发规则或已禁用日志', 'nothingTriggeredSubtitle': '此次记录期间未触发任何规则。规则在每个新数据点上评估，且至少每分钟评估一次。您可能也已禁用规则日志，请查看规则引擎的高级设置。', 'showingUpTo100': '最多显示 100 个项目，请导出查看全部。', 'copied': '已复制', 'noPlottableData': '无可绘制数据', 'noPlottableDataSubtitle': '此蓝牙数据不包含任何可绘制字段。', 'variableFormatTitle': '可变格式数据', 'variableFormatSubtitle': '此传感器报告的可变字段无法绘制。请导出为 JSON 以查看数据。', 'selectData': '选择数据', 'displayInDegrees': '以角度显示', 'proportionalScale': '等比例缩放', 'location': '位置', 'noLocation': '此次记录期间未收到位置数据。', 'neverOnRoute': '从未在路线上', 'neverOnRouteSubtitle': '此记录中没有任何定位点位于路线的最大偏移范围内。', 'loadingMap': '正在加载地图，需要网络连接。', 'reverseGeocoding': '反向地理编码', 'reverseGeocodingNotReady': '尚未准备好，需要网络连接。', 'reverseGeocodingFootnote': '反向地理编码基于记录的第一个坐标。', 'noComment': '无备注', 'maxRate': '最高速率', 'rulesHint': '每次触发规则时都会记录在此。规则在每个新数据点上评估，且至少每分钟评估一次。', 'bluetoothSensorsFootnote': '%{count} 个蓝牙传感器。如果已启用的传感器未出现在此处，可能是在记录期间未进行广播。', 'mapStandard': '标准', 'mapHybrid': '混合', 'mapSatellite': '卫星', 'mapTerrain': '地形', 'mapMuted': '柔和', 'speed': '速度', 'altitude': '海拔', 'map': '地图', 'coords': '坐标', 'address': '地址', 'linearReferencing': '线性参照', 'route': '路线', 'wkbrewEncoding': '正在生成链接', 'wkbrewEncodingNotReady': '正在编码轨迹，可能需要片刻。', 'wkbrewExplanation': 'WKBrew 是一款免费的几何数据查看、分享和转换工具。下方链接将本次记录的 GPS 轨迹完整编码在 URL 中，不会在其他任何地方存储数据。在任意浏览器中打开即可查看轨迹，或将其转换为 GeoJSON、WKT 等格式。', 'wkbrewCopyLink': '复制链接', 'wkbrewOpen': '打开', 'wkbrewSimplified': '为符合 WKBrew 的 URL 长度限制，该链接编码了简化后的轨迹，包含 %{total} 个记录点中的 %{used} 个。', 'wkbrewSampledFootnote': '该链接编码的是抽样后的轨迹，而非每个记录点。', 'summary': '摘要'};
  565742:         r2[17] = r1;
  565743:         r1 = {'startRecording': '开始记录', 'end': '结束', 'endRecording': '结束记录', 'paused': '已暂停', 'seconds': '秒', 'note': '注意：', 'httpPush': 'HTTP 推送', 'httpPushDataDropped': 'HTTP 推送：数据已丢弃', 'skipWriting': '仅串流，不在本地保存记录', 'mqtt': 'MQTT', 'mqttPush': 'MQTT 推送', 'mqttPushDataDropped': 'MQTT 推送：数据已丢弃', 'pushInterruptionNotificationBody': '数据未能送达。请检查你的网络连接和服务器。', 'mqttSubscribe': 'MQTT 订阅', 'meshtasticPush': 'Meshtastic 推送', 'meshtasticPushLastSent': 'Meshtastic 推送（上次发送 %{time}）', 'coordinatesCloaked': '坐标已隐藏', 'checkpointEnabledHour': '检查点已启用（每小时）', 'checkpointEnabledHours': '检查点已启用（每%{value}小时）', 'checkpointEnabledSchedule': '检查点已启用（%{value}触发）', 'ntpEnabled': 'NTP 已启用', 'locationPrewarming': 'Location 预热（等待中）', 'locationPrewarmingAccuracy': 'Location 预热 (±%{accuracy} m)', 'oneRuleEnabled': '1 条规则已启用', 'nRulesEnabled': '%{count} 条规则已启用', 'endRecordingConfirm': '确定要结束此记录吗？', 'continueRecording': '继续记录', 'recordingTapToWake': '记录中（点击唤醒）', 'endNow': '立即结束', 'renameRecording': '重新命名数据记录', 'saveAndExport': '保存并导出', 'annotations': '注释', 'annotationPanelHint': '点击预设以记录带有时间戳的注释，或输入自定义注释。', 'annotationPanelCustomiseHint': '在设置中自定义预设。', 'custom': '输入', 'addCustomAnnotation': '添加自定义注释', 'addAnnotationMessage': '在时间戳 %{time} 处记录注释，按压时长 %{duration}毫秒。留空仅标记时间戳。', 'problematicPermission': '权限问题', 'locationPermissionMessage': '位置访问应设置为"始终"以进行持续后台测量，或至少"使用期间"以进行前台记录。', 'sensorPermissionMessage': '请在设置应用中启用此传感器的权限。', 'orientationOffset': '方向偏移', 'orientationOffsetMessage': '将角度值设置为零以进行校准或安装。点击设置零时生效，持续到本次记录结束。不影响其他传感器或之前的方向读数。', 'setZero': '设置零点', 'cameraControls': '相机控制', 'cameraControlsLarge': '点击预览区域对焦，捏合缩放。使用曝光滑块调整亮度。', 'cameraControlsSmall': '点击预览区域对焦，捏合缩放。展开相机查看曝光控制。', 'tapToExpand': '点击展开和控制', 'keepAwakeAlert': '屏幕常亮', 'keepAwakeAlertMessage': '此传感器在屏幕关闭时可能无法正常工作。您是否希望在记录期间保持屏幕常亮？您可以稍后在设置中更改此选项。', 'keepAwakeNo': '不用了', 'keepAwakeYes': '保持屏幕常亮并调暗', 'serverError': '服务器错误', 'serverErrorMessage': 'HTTP推送服务器响应错误消息：%{message}。', 'serverErrorCode': 'HTTP推送服务器响应代码499，表示服务器端错误', 'maxRecordingsReached': '已达存储数据记录数量上限', 'maxRecordingsMessage': 'Sensor Logger免费版最多可存储10个本地数据记录。要继续免费使用，请导出并删除一些现有数据记录。或升级到付费订阅以解锁无限数据记录存储等功能。', 'noSensorsEnabled': '未启用传感器', 'noSensorsMessage': '此数据记录未启用任何传感器。请打开要记录数据的传感器。', 'watchDisconnected': '手表未连接', 'watchDisconnectedMessage': '在打开配套手表应用之前，手表的测量数据不会被记录。', 'batteryLevelLow': '电池电量低', 'batteryLevelMessage': '电池电量为 %{level}%。Sensor Logger在记录期间可能消耗大量电量。', 'lowStorageSpace': '存储空间不足', 'lowStorageMessage': '此设备剩余存储空间有限，建议释放一些空间。', 'notConnectedInternet': '未连接到互联网', 'notConnectedMessage': '此数据记录仅保存在本地。要为研究提供数据，请稍后从数据记录页面上传。', 'uploadRecording': '上传数据记录', 'uploadToCloud': '将数据记录上传到 Sensor Logger Cloud，以便研究人员稍后下载。', 'uploadToBucket': '将数据记录上传到研究人员设置的存储桶。', 'uploadNow': '立即上传', 'uploadAndDelete': '上传并删除', 'uploadAndDeleteMessage': '上传成功后，此数据记录将从您的设备中删除。', 'uploadInstructions': '上传说明', 'uploadInstructionsDefault': '研究人员未提供上传说明。您可以联系研究人员了解更多信息。', 'unknownDelivery': '未知传送机制', 'unknownDeliveryMessage': '研究人员指定了未知的传送机制。您可以联系研究人员了解更多信息。', 'mqttError': 'MQTT错误', 'mqttErrorMessage': '设置MQTT客户端时发生错误：%{error}', 'installWatchApp': '安装手表应用', 'installWearOSApp': '安装WearOS应用', 'watchConnected': '手表已连接', 'clear': '清除', 'scanning': '扫描中', 'scan': '扫描', 'potentialConfigIssues': '潜在的配置问题', 'tapToScanDevices': '点击扫描单个设备', 'sensorEnabled': '已启用', 'sensorDisabled': '已禁用', 'offRoute': '偏离路线', 'allBluetoothSensors': '所有蓝牙传感器', 'bluetoothUpgradeMessage': '升级以解锁同时记录所有蓝牙传感器，或免费扫描并启用单个传感器。', 'recoveredStudyTitle': '已恢复的记录', 'recoveredStudyMessage': '我们发现了您上次研究会话的记录。', 'hintBar': null, 'sectionTitles': null};
  565744:         r3 = {'studyActive': '研究活动中', 'studyActiveMessage': '参与“%{studyName}”。设置已规定。点击了解更多。', 'studySettingsLocked': '此处的配置由研究者指定。退出研究以更改这些设置。', 'exporting': '正在导出记录...', 'uploading': '正在上传记录：%{progress}%', 'keepAppOpen': '保持应用程序打开，直到上传完成。'};
  565745:         r1[93] = r3;
  565746:         r3 = {'inertialSensors': '惯性传感器', 'nonInertialSensors': '非惯性传感器', 'vision': '视觉', 'watch': '手表', 'otherSensors': '其他传感器', 'deviceProperties': '设备属性', 'bluetoothBeacons': '蓝牙设备'};
  565747:         r1[94] = r3;
  565748:         r2[18] = r1;
  565749:         r1 = {'language': '语言', 'troubleshooting': '如需故障排除，点击访问 tszheichoi.com/sensorloggerhelp', 'resetToDefaults': '重置为预设值', 'restoreSettingsTitle': '恢复默认设置', 'restoreSettingsMessage': '确定要将所有设置恢复为默认值吗？已收集的数据不会受到影响。', 'restore': '恢复', 'sendPhotos': '发送图像', 'sendPhotosSubtitle': '启用相机时将图像包含在数据中。图像以 JPEG 字节的 base64 字符串编码。不支持录像模式。', 'streamDescription': '数据记录期间，数据会传输到 Sensor Logger Cloud，您可以在 Mission Control 中实时观看，并在记录期间和结束后以每小时的 zip 文件下载。', 'streamEnableSubtitle': '每条数据记录都会获得一个指向其 Stream 的私密链接。任何拥有该链接的人都可以查看，并且会计入您的云存储空间。', 'streamSendImagesSubtitle': '启用相机时，在 Stream 中包含图像。不支持视频模式。', 'manageStreamsDescription': '打开数据记录详情即可查看、分享或删除其 Stream。如需查看您的所有 Stream（包括已从本设备删除的数据记录的 Stream），请在 Sensor Logger Cloud 中验证一个邮箱，然后使用该邮箱访问 sensorlogger.app/account。', 'stream': null, 'skipWritingTitle': '不保存到本地', 'skipWritingSubtitle': '不将数据保存到设备以节省空间，仅串流至服务器。若传输失败，数据将会丢失。', 'paid': '付费', 'sectionTitle': null, 'recordingMechanism': null, 'workflow': null, 'timestamps': null, 'clock': null, 'checkpoint': null, 'audioIndicator': null, 'additionalData': null, 'watch': null, 'camera': null, 'microphone': null, 'location': null, 'bluetooth': null, 'export': null, 'annotationPresets': null, 'samplingFrequencies': null, 'standardisation': null, 'sensorFusion': null, 'orderSensors': null, 'samplingReference': null, 'subscribersOnly': '此功能仅供订阅用户使用。', 'pushInterruptions': null};
  565750:         r3 = {'enable': '启用 Stream', 'storageExplanation': '已存储的 Stream 会计入您的云存储空间。', 'tipAccess': '在 Mission Control 在线实时观看。下载每小时的文件，或通过 API 访问所有数据。', 'tipPrivacy': 'Stream 是私密的，但任何拥有链接的人都可以在记录期间和之后查看。重置链接即可撤销访问权限。', 'tipStorage': '如果云存储空间已满，流式传输会停止，但您的数据记录会继续。', 'tipConnection': '如果连接中断，几分钟的数据会先缓存，待连接恢复后发送。本地副本始终是完整的。', 'learnMore': '了解有关 Streams 的更多信息'};
  565751:         r1[12] = r3;
  565752:         r3 = {'recordingMechanism': '记录机制', 'recordingWorkflow': '记录工作流', 'timestamps': '时间戳', 'clock': '时钟', 'microphone': '麦克风', 'location': '位置', 'bluetooth': '蓝牙', 'customDecoders': '自定义解码器', 'additionalData': '附加数据', 'camera': '相机', 'watch': 'Apple Watch', 'checkpoint': '检查点', 'standardisation': '标准化', 'httpPush': 'HTTP推送', 'mqttPublishing': 'MQTT发布', 'mqttSubscription': 'MQTT订阅', 'pushInterruptions': '中断', 'meshtastic': 'Meshtastic', 'samplingFrequencies': '采样频率', 'samplingReference': '采样参考', 'sensorSections': '传感器部分', 'annotationPresets': '注释预设', 'exportShareRestore': '导出、分享和恢复', 'deviceSettings': '设备设置', 'language': '语言', 'manageStreams': '管理 Stream', 'streamTips': 'Stream 提示', 'audioIndicator': '音频指示器'};
  565753:         r1[16] = r3;
  565754:         r3 = {'confirmBeforeEnding': '结束前确认', 'confirmBeforeEndingSubtitle': '点击"结束记录"按钮时显示对话框，防止意外操作。', 'smartName': '智能命名', 'smartNameSubtitle': '如果启用位置传感器，根据位置自动命名数据记录。', 'keepAwake': '屏幕常亮', 'keepAwakeSubtitle': '保持屏幕开启，防止设备锁定。对于可能无法在后台工作的相机和蓝牙数据记录很有用。', 'keepAwakeOff': '关闭', 'keepAwakeOn': '开启', 'keepAwakeOnDim': '开启并调暗', 'keepAwakeOnBlack': '开启并全黑', 'proximityLock': '接近锁定', 'proximityLockSubtitle': '记录期间触发接近传感器时关闭屏幕，即使保持唤醒已启用。避免意外操作并节省电量。', 'inlinePreview': '实时预览', 'inlinePreviewSubtitle': '记录期间显示实时传感器数据。可能影响资源有限设备的性能。', 'liveActivity': '实时活动', 'liveActivitySubtitle': '在锁定屏幕和灵动岛显示记录计时器，并提供注释或停止按钮。按钮会打开 App。', 'inlinePreviewHistory': '预览历史', 'inlinePreviewHistorySubtitle': '控制内联预览中显示的数据量。较长的历史记录可能会降低性能。', 'inlinePreviewHistory50': '短', 'inlinePreviewHistory100': '中', 'inlinePreviewHistory200': '长', 'startRecordingOnBoot': '启动时开始记录', 'startRecordingOnBootSubtitle': '设备启动时开始记录。适用于长期数据收集。', 'extraPermissionRequired': '需要额外权限', 'extraPermissionMessage': '要启动时开始记录，必须授予"显示在顶部"权限。请在下一个屏幕上授予权限。'};
  565755:         r1[17] = r3;
  565756:         r3 = {'workflow': '工作流', 'workflowSubtitle': '经典模式下，数据在后台保存。集成模式下，将提示重新命名和导出。数据始终会保存。', 'workflowClassic': '经典', 'workflowIntegrated': '集成', 'cacheNames': '缓存名称', 'cacheNamesSubtitle': '在集成工作流中命名数据记录时，缓存名称和位置，以便在约100米内的未来数据记录预设使用它。', 'cannotChangeInStudy': '在研究中时无法更改工作流设置。'};
  565757:         r1[18] = r3;
  565758:         r3 = {'humanReadable': '易读格式', 'humanReadableSubtitle': '纪元时间（纳秒）和经过秒数始终会被记录。额外以易读格式记录时间戳。', 'humanReadableSubscription': '您需要付费订阅才能启用易读时间戳。或者，您可以自行在后处理中解析纪元时间戳。', 'timestampFormat': '时间戳格式', 'timestampFormatSubtitle': '时间戳列应使用本地时间还是 UTC。'};
  565759:         r1[19] = r3;
  565760:         r3 = {'infoText': '选择如何为测量生成时间戳。', 'deviceClockSubtitle': '使用设备时钟生成时间戳。可能随时间漂移或因设备而异。', 'networkTimeProtocolSubtitle': '将时间戳同步到 Network Time Protocol (NTP) 服务器。适用于跨设备对齐测量。', 'ntpSubscription': '您需要付费订阅才能启用 NTP 时间同步。'};
  565761:         r1[20] = r3;
  565762:         r3 = {'checkpoint': '启用检查点', 'checkpointSubtitle': '记录将按指定间隔自动分段，不会中断。', 'interval': '间隔', 'hour': '1小时', 'hours': '{{value}}小时', 'backupCallout': '与备份一起使用，可自动分段并上传长时间记录，无需手动操作。', 'mode': '时机', 'modeRelative': '相对', 'modeTimeOfDay': '每日时刻', 'modeSubtitle': '在相对模式下，间隔从记录开始的时刻起算。在每日时刻模式下，间隔从本设备本地时间的午夜起算。', 'scheduleDay': '在午夜', 'scheduleHalfDay': '在午夜和正午', 'scheduleHour': '在每个整点', 'scheduleEvery': '从午夜起每{{value}}小时'};
  565763:         r1[21] = r3;
  565764:         r3 = {'startStopTone': '开始与停止提示音', 'startStopToneSubtitle': '录制开始和停止时播放提示音。', 'previewStart': '录制开始', 'previewStop': '录制结束', 'intervalTone': '间隔提醒', 'intervalToneSubtitle': '录制期间定期播放提示音作为提醒。可能会干扰麦克风传感器。', 'toneType': '提示音类型', 'preview': '预览提示音', 'sec': '{{value}}秒', 'min': '{{value}}分', 'custom': '自定义', 'change': '更改', 'everySeconds': '每 {{value}} 秒', 'everyMinutes': '每 {{value}} 分钟', 'intervalPromptTitle': '间隔（秒）', 'intervalPromptMessage': '请输入 1 到 86,400 秒（24 小时）之间的间隔。', 'invalidInterval': '无效的间隔', 'invalidIntervalMessage': '请输入 1 到 86,400 之间的整数。'};
  565765:         r1[22] = r3;
  565766:         r3 = {'uncalibratedValues': '未校准值', 'uncalibratedValuesSubtitle': '选择保存加速度计、陀螺仪和磁力计的哪些数据流。未校准记录原始值，适用于底层后处理或自定义融合。其他传感器以及方向、重力等融合数据流不受影响。', 'calibratedOnly': '仅已校准', 'both': '两者', 'uncalibratedOnly': '仅未校准', 'uncalibratedOnlyWarning': '已校准数据流将不会保存。大多数工具需要这些文件。', 'uncalibratedUnavailableWarning': '此设备没有未校准的加速度计，因此不会记录任何加速度计数据。请选择两者或仅已校准。', 'additionalLocationData': '额外位置数据', 'additionalLocationDataSubtitle': '预设情况下，仅记录融合位置。记录来自仅GPS和仅网络的额外测量。', 'learnMoreLocation': '了解更多位置数据', 'additionalOrientationData': '额外方向数据', 'additionalOrientationDataSubtitle': '启用后，将记录以下方向传感器：', 'learnMoreOrientation': '了解更多方向数据'};
  565767:         r1[23] = r3;
END SOURCE EXCERPT

### Match 4 (source line 566020)

SOURCE EXCERPT
  566015:         r2[15] = r1;
  566016:         r1 = {'waitingForData': '等待數據', 'waitingForDataSubtitle': '等待感測器報告數值。', 'noPlottableData': '無可繪製數據', 'noPlottableDataSubtitle': '此藍牙數據不包含任何可繪製字段。', 'selectData': '選擇數據', 'samples': '樣本', 'connectingDevice': '正在連接裝置以獲取額外數據。', 'totalAccelerationWarning': 'Sensor Logger顯示總加速度（包括重力），因為您的裝置缺少記錄不含重力加速度的感測器。', 'compassCalibrationWarning': '需要在"設定">"隱私與安全">"定位服務">"系統服務"中啟用"指南針校準"和"運動校準與距離"，否則數據將報告為0或檔案將為空。', 'latestReadings': '最新讀數', 'waitingForSensor': '等待感測器數據...', 'liveReadings': '此感測器的即時讀數。', 'decodedData': '解碼數據', 'waitingForAdditional': '等待額外數據...', 'decodedInfo': '已解碼資訊。點擊複製。', 'deviceInformation': '裝置資訊', 'deviceInformationDescription': '從已連接的裝置讀取。', 'sensorInformation': '感測器資訊', 'sensorInfoDescription': '裝置製造商提供的感測器資訊。點擊複製。', 'bluetoothResources': '藍牙資源', 'analysisResources': '分析資源', 'cameraPermission': '等待相機。如果問題持續，請在設定中檢查 Sensor Logger 的相機權限。', 'instantaneous': '瞬時', 'rollingAverage': '滾動平均', 'description': '描述', 'importantNotes': '重要說明', 'watchConnectionReliability': '如何提高手錶連接可靠性？', 'sampling': '採樣', 'settingShortcuts': '設定快捷方式', 'units': '單位', 'viewUnitReference': '查看單位參考', 'viewCoordinateReference': '查看座標參考', 'standardisationEnabled': '單位和座標標準化已啟用。點擊瞭解。'};
  566017:         r2[16] = r1;
  566018:         r1 = {'annotationHint': '要在記錄過程中新增標註，請點擊日誌螢幕上的鉛筆圖標。按住可控制持續時間。', 'loadingData': '正在載入 %{progress}%', 'samplingThinned': '顯示全部數據。抽樣 1:%{stride}。', 'samplingCutOff': '顯示數據的首 %{percent}%。', 'samplingCutOffThinned': '顯示數據的首 %{percent}%。抽樣 1:%{stride}。', 'samplingInfoTitle': '抽樣數據', 'samplingInfo': '為保持繪圖流暢，圖表每 %{stride} 個樣本顯示 1 個。匯出記錄即可取得全部樣本。', 'samplingLoadAll': '點擊載入全部。', 'samplingMetricsFootnote': '這些指標根據所顯示的樣本計算。', 'exportPlot': '匯出圖表', 'secondsElapsed': '經過秒數', 'buildDashboard': '建立故事', 'stopPlaying': '停止播放', 'startPlaying': '開始播放', 'noImages': '沒有圖片', 'noImagesSubtitle': '此次記錄期間未拍攝任何圖片。要拍攝圖片，相機觀景窗必須在螢幕上可見且手機螢幕必須開啟。', 'tapToExpand': '點擊圖片展開', 'showingFiles': '顯示 %{count} 個檔案', 'imageN': '圖片 %{n}', 'noData': '沒有數據', 'noMqttData': '此次記錄期間未收到 MQTT 訊息，可能是因為未發送訊息或無法連接到代理伺服器。', 'noSensorData': '此感測器未回報任何數據。可能是因為缺少感測器權限或取樣頻率過低。', 'noSensorDataExtended': '此感測器未回報任何數據。可能是因為缺少權限、取樣頻率過低或此裝置不支援該感測器。', 'noAnnotation': '沒有標註', 'nothingTriggered': '未觸發規則或已停用記錄', 'nothingTriggeredSubtitle': '此次記錄期間未觸發任何規則。規則在每個新數據點上評估，且至少每分鐘評估一次。您可能也已停用規則記錄，請查看規則引擎的進階設定。', 'showingUpTo100': '最多顯示 100 個項目，請匯出查看全部。', 'copied': '已複製', 'noPlottableData': '沒有可繪製數據', 'noPlottableDataSubtitle': '此藍牙數據不包含任何可繪製欄位。', 'variableFormatTitle': '可變格式數據', 'variableFormatSubtitle': '此感測器報告的可變欄位無法繪製。請匯出為 JSON 以查看數據。', 'selectData': '選擇數據', 'displayInDegrees': '以角度顯示', 'proportionalScale': '等比例縮放', 'location': '位置', 'noLocation': '此次記錄期間未收到位置數據。', 'neverOnRoute': '從未在路線上', 'neverOnRouteSubtitle': '此記錄中沒有任何定位點位於路線的最大偏移範圍內。', 'loadingMap': '正在載入地圖，需要網絡連線。', 'reverseGeocoding': '反向地理編碼', 'reverseGeocodingNotReady': '尚未準備好，需要網絡連線。', 'reverseGeocodingFootnote': '反向地理編碼基於記錄的第一個座標。', 'noComment': '無文字', 'maxRate': '最高速率', 'rulesHint': '每次觸發規則時都會記錄在此。規則在每個新數據點上評估，且至少每分鐘評估一次。', 'bluetoothSensorsFootnote': '%{count} 個藍牙感測器。如果已啟用的感測器未出現在此處，可能是在記錄期間未進行廣播。', 'mapStandard': '標準', 'mapHybrid': '混合', 'mapSatellite': '衛星', 'mapTerrain': '地形', 'mapMuted': '柔和', 'speed': '速度', 'altitude': '海拔', 'map': '地圖', 'coords': '座標', 'address': '地址', 'linearReferencing': '線性參照', 'route': '路線', 'wkbrewEncoding': '正在產生連結', 'wkbrewEncodingNotReady': '正在編碼軌跡，可能需要片刻。', 'wkbrewExplanation': 'WKBrew 是一款免費的幾何資料檢視、分享與轉換工具。下方連結將本次記錄的 GPS 軌跡完整編碼在 URL 中，不會在其他任何地方儲存資料。在任何瀏覽器中開啟即可檢視軌跡，或將其轉換為 GeoJSON、WKT 等格式。', 'wkbrewCopyLink': '複製連結', 'wkbrewOpen': '開啟', 'wkbrewSimplified': '為符合 WKBrew 的 URL 長度限制，該連結編碼了簡化後的軌跡，包含 %{total} 個記錄點中的 %{used} 個。', 'wkbrewSampledFootnote': '連結編碼的是抽樣後的軌跡，而非每個記錄點。', 'summary': '摘要'};
  566019:         r2[17] = r1;
  566020:         r1 = {'startRecording': '開始記錄', 'end': '結束', 'endRecording': '結束記錄', 'paused': '已暫停', 'seconds': '秒', 'note': '注意：', 'httpPush': 'HTTP 推送', 'httpPushDataDropped': 'HTTP 推送：資料已丟棄', 'skipWriting': '僅串流，不儲存本機錄音', 'mqtt': 'MQTT', 'mqttPush': 'MQTT 推送', 'mqttPushDataDropped': 'MQTT 推送：資料已丟棄', 'pushInterruptionNotificationBody': '資料未能送達。請檢查你的連線和伺服器。', 'mqttSubscribe': 'MQTT 訂閱', 'meshtasticPush': 'Meshtastic 推送', 'meshtasticPushLastSent': 'Meshtastic 推送（上次傳送 %{time}）', 'coordinatesCloaked': '座標已隱藏', 'checkpointEnabledHour': '檢查點已啟用（每小時）', 'checkpointEnabledHours': '檢查點已啟用（每%{value}小時）', 'checkpointEnabledSchedule': '檢查點已啟用（%{value}觸發）', 'ntpEnabled': 'NTP 已啟用', 'locationPrewarming': 'Location 預熱（等待中）', 'locationPrewarmingAccuracy': 'Location 預熱 (±%{accuracy} m)', 'oneRuleEnabled': '1 條規則已啟用', 'nRulesEnabled': '%{count} 條規則已啟用', 'endRecordingConfirm': '確定要結束此記錄嗎？', 'continueRecording': '繼續記錄', 'recordingTapToWake': '記錄中（點擊喚醒）', 'endNow': '立即結束', 'renameRecording': '重新命名數據記錄', 'saveAndExport': '保存並匯出', 'annotations': '標註', 'annotationPanelHint': '點擊預設以記錄帶有時間戳的標註，或輸入自定義標註。', 'annotationPanelCustomiseHint': '在設定中自定義預設。', 'custom': '輸入', 'addCustomAnnotation': '新增自定標註', 'addAnnotationMessage': '在時間戳 %{time} 處記錄標註，按壓時長 %{duration}毫秒。留空僅標記時間戳。', 'problematicPermission': '權限問題', 'locationPermissionMessage': '訪問位置應設定為"始終"以進行持續後台測量，或至少"使用期間"以進行前台記錄。', 'sensorPermissionMessage': '請在設定中啟用此感測器的權限。', 'orientationOffset': '方向偏移', 'orientationOffsetMessage': '將角度值設定為零以進行校準或安裝。點擊設定零時生效，持續到本次記錄結束。不影響其他感測器或之前的方向讀數。', 'setZero': '設定零點', 'cameraControls': '相機控制', 'cameraControlsLarge': '點擊預覽區域對焦，捏合縮放。使用曝光滑塊調整亮度。', 'cameraControlsSmall': '點擊預覽區域對焦，捏合縮放。展開相機查看曝光控制。', 'tapToExpand': '點擊展開和控制', 'keepAwakeAlert': '螢幕常亮', 'keepAwakeAlertMessage': '此感測器在螢幕關閉時可能無法正常運作。您是否希望在記錄期間保持螢幕常亮？您可以稍後在設定中更改此選項。', 'keepAwakeNo': '不用了', 'keepAwakeYes': '保持螢幕常亮並調暗', 'serverError': '伺服器錯誤', 'serverErrorMessage': 'HTTP推送伺服器響應錯誤消息：%{message}。', 'serverErrorCode': 'HTTP推送伺服器響應代碼499，表示伺服器端錯誤', 'maxRecordingsReached': '已達儲存數據記錄數量上限', 'maxRecordingsMessage': 'Sensor Logger免費版最多可儲存10個本裝置數據記錄。要繼續免費使用，請匯出並刪除一些現有數據記錄。或升級到付費訂閱以解鎖無限數據記錄儲存等功能。', 'noSensorsEnabled': '未啟用感測器', 'noSensorsMessage': '此數據記錄未啟動任何感測器。請打開要記錄數據的感測器。', 'watchDisconnected': '手錶未連接', 'watchDisconnectedMessage': '在打開配套手錶應用之前，手錶的測量數據不會被記錄。', 'batteryLevelLow': '電池電量低', 'batteryLevelMessage': '電池電量為 %{level}%。Sensor Logger在記錄期間可能消耗大量電量。', 'lowStorageSpace': '儲存空間不足', 'lowStorageMessage': '此裝置剩餘儲存空間有限，建議釋放一些空間。', 'notConnectedInternet': '未連接到網際網絡', 'notConnectedMessage': '此數據記錄僅保存在本裝置。要為研究提供數據，請稍後從數據記錄頁面上傳。', 'uploadRecording': '上傳數據記錄', 'uploadToCloud': '將數據記錄上傳到 Sensor Logger Cloud，以便研究人員稍後下載。', 'uploadToBucket': '將數據記錄上傳到研究人員設定的儲存桶。', 'uploadNow': '立即上傳', 'uploadAndDelete': '上傳並刪除', 'uploadAndDeleteMessage': '上傳成功後，此數據記錄將從您的裝置中刪除。', 'uploadInstructions': '上傳說明', 'uploadInstructionsDefault': '研究人員未提供上傳說明。您可以聯繫研究人員瞭解更多資訊。', 'unknownDelivery': '未知傳送機制', 'unknownDeliveryMessage': '研究人員指定了未知的傳送機制。您可以聯繫研究人員瞭解更多資訊。', 'mqttError': 'MQTT錯誤', 'mqttErrorMessage': '設定MQTT客戶端時發生錯誤：%{error}', 'installWatchApp': '安裝手錶應用', 'installWearOSApp': '安裝WearOS應用', 'watchConnected': '手錶已連接', 'clear': '清除', 'scanning': '掃描中', 'scan': '掃描', 'potentialConfigIssues': '潛在的設定問題', 'tapToScanDevices': '點擊掃描個別裝置', 'sensorEnabled': '已啟用', 'sensorDisabled': '已停用', 'offRoute': '偏離路線', 'allBluetoothSensors': '所有藍牙感測器', 'bluetoothUpgradeMessage': '升級以解鎖同時記錄所有藍牙感測器，或免費掃描並啟用個別感測器。', 'recoveredStudyTitle': '已復元的記錄', 'recoveredStudyMessage': '我們發現了您上次研究會話的記錄。', 'hintBar': null, 'sectionTitles': null};
  566021:         r3 = {'studyActive': '研究活動中', 'studyActiveMessage': '參與 %{studyName}。點擊瞭解更多相關設定。', 'studySettingsLocked': '此處的設定由研究者指定。退出研究以變更這些設定。', 'exporting': '正在匯出記錄...', 'uploading': '正在上傳記錄：%{progress}%', 'keepAppOpen': '保持應用程式打開，直到上傳完成。'};
  566022:         r1[93] = r3;
  566023:         r3 = {'inertialSensors': '慣性感測器', 'nonInertialSensors': '非慣性感測器', 'vision': '視覺', 'watch': '手錶', 'otherSensors': '其他感測器', 'deviceProperties': '裝置屬性', 'bluetoothBeacons': '藍牙裝置'};
  566024:         r1[94] = r3;
  566025:         r2[18] = r1;
  566026:         r1 = {'language': '語言', 'troubleshooting': '如需排除故障，點擊訪問 tszheichoi.com/sensorloggerhelp', 'resetToDefaults': '重置為預設值', 'restoreSettingsTitle': '恢復預設設定', 'restoreSettingsMessage': '確定要將所有設定恢復為預設值嗎？已收集的資料不會受到影響。', 'restore': '恢復', 'sendPhotos': '傳送影像', 'sendPhotosSubtitle': '啟用相機時將影像包含在資料中。影像以 JPEG 位元組的 base64 字串編碼。不支援錄影模式。', 'streamDescription': '數據記錄期間，數據會傳送到 Sensor Logger Cloud，您可以在 Mission Control 中即時觀看，並在記錄期間及結束後以每小時的 zip 檔案下載。', 'streamEnableSubtitle': '每個數據記錄都會獲得一條指向其 Stream 的私人連結。任何擁有該連結的人都可以查看，並會計入您的雲端儲存空間。', 'streamSendImagesSubtitle': '啟用相機時，在 Stream 中包含影像。不支援影片模式。', 'manageStreamsDescription': '開啟數據記錄詳情即可查看、分享或刪除其 Stream。如要查看您的所有 Stream（包括已從本裝置刪除的數據記錄的 Stream），請在 Sensor Logger Cloud 中驗證一個電子郵件，然後使用該電子郵件前往 sensorlogger.app/account。', 'stream': null, 'skipWritingTitle': '不儲存至本機', 'skipWritingSubtitle': '不將資料儲存至裝置以節省空間，僅串流至伺服器。若傳輸失敗，資料將會遺失。', 'paid': '付費', 'sectionTitle': null, 'recordingMechanism': null, 'workflow': null, 'timestamps': null, 'clock': null, 'checkpoint': null, 'audioIndicator': null, 'additionalData': null, 'watch': null, 'camera': null, 'microphone': null, 'location': null, 'bluetooth': null, 'export': null, 'annotationPresets': null, 'samplingFrequencies': null, 'standardisation': null, 'sensorFusion': null, 'orderSensors': null, 'samplingReference': null, 'subscribersOnly': '此功能僅供訂閱用戶使用。', 'pushInterruptions': null};
  566027:         r3 = {'enable': '啟用 Stream', 'storageExplanation': '已儲存的 Stream 會計入您的雲端儲存空間。', 'tipAccess': '在 Mission Control 線上即時觀看。下載每小時的檔案，或透過 API 存取所有數據。', 'tipPrivacy': 'Stream 是私密的，但任何擁有連結的人都可以在記錄期間和之後觀看。重設連結即可撤銷存取權。', 'tipStorage': '如果雲端儲存空間已滿，串流傳輸會停止，但您的數據記錄會繼續。', 'tipConnection': '如果連線中斷，幾分鐘的數據會先暫存，待連線恢復後傳送。本機副本永遠是完整的。', 'learnMore': '進一步了解 Streams'};
  566028:         r1[12] = r3;
  566029:         r3 = {'recordingMechanism': '記錄機制', 'recordingWorkflow': '記錄工作流', 'timestamps': '時間戳', 'clock': '時鐘', 'microphone': '麥克風', 'location': '位置', 'bluetooth': '藍牙', 'customDecoders': '自訂解碼器', 'additionalData': '附加數據', 'camera': '相機', 'watch': 'Apple Watch', 'checkpoint': '檢查點', 'standardisation': '標準化', 'httpPush': 'HTTP推送', 'mqttPublishing': 'MQTT發佈', 'mqttSubscription': 'MQTT訂閱', 'pushInterruptions': '中斷', 'meshtastic': 'Meshtastic', 'samplingFrequencies': '採樣頻率', 'samplingReference': '採樣參考', 'sensorSections': '感測器部分', 'annotationPresets': '預設標註', 'exportShareRestore': '匯出、分享和恢復', 'deviceSettings': '裝置設定', 'language': '語言', 'manageStreams': '管理 Stream', 'streamTips': 'Stream 提示', 'audioIndicator': '音訊指示器'};
  566030:         r1[16] = r3;
  566031:         r3 = {'confirmBeforeEnding': '結束前確認', 'confirmBeforeEndingSubtitle': '點擊"結束記錄"按鈕時顯示對話框，防止意外操作。', 'smartName': '智慧命名', 'smartNameSubtitle': '如果啟用位置感測器，根據位置自動命名數據記錄。', 'keepAwake': '螢幕常亮', 'keepAwakeSubtitle': '保持螢幕開啟，防止裝置鎖定。對於可能無法在後台工作的相機和藍牙數據記錄很有用。', 'keepAwakeOff': '關閉', 'keepAwakeOn': '開啟', 'keepAwakeOnDim': '開啟並調暗', 'keepAwakeOnBlack': '開啟並全黑', 'proximityLock': '接近鎖定', 'proximityLockSubtitle': '記錄期間觸發接近感測器時關閉螢幕，即使保持喚醒已啟用。避免意外操作並節省電量。', 'inlinePreview': '即時預覽', 'inlinePreviewSubtitle': '記錄期間顯示即時感測器數據。可能影響資源有限裝置的效能。', 'liveActivity': '即時動態', 'liveActivitySubtitle': '在鎖定畫面和動態島顯示記錄計時器，並提供註解或停止按鈕。按鈕會開啟 App。', 'inlinePreviewHistory': '預覽歷史', 'inlinePreviewHistorySubtitle': '控制內聯預覽中顯示的資料量。較長的歷史記錄可能會降低效能。', 'inlinePreviewHistory50': '短', 'inlinePreviewHistory100': '中', 'inlinePreviewHistory200': '長', 'startRecordingOnBoot': '啟動時開始記錄', 'startRecordingOnBootSubtitle': '裝置啟動時開始記錄。適用於長期數據收集。', 'extraPermissionRequired': '需要額外權限', 'extraPermissionMessage': '要啟動時開始記錄，必須授予"顯示在頂部"權限。請在下一個螢幕上授予權限。'};
  566032:         r1[17] = r3;
  566033:         r3 = {'workflow': '工作流', 'workflowSubtitle': '經典模式下，數據在後台保存。整合模式下，將提示重新命名和匯出。數據始終會保存。', 'workflowClassic': '經典', 'workflowIntegrated': '整合', 'cacheNames': '暫存名稱', 'cacheNamesSubtitle': '在整合工作流中命名數據記錄時，暫存名稱和位置，以便在約100米內的未來數據記錄預設使用它。', 'cannotChangeInStudy': '在研究中時無法更改工作流設定。'};
  566034:         r1[18] = r3;
  566035:         r3 = {'humanReadable': '易讀格式', 'humanReadableSubtitle': '紀元時間（奈秒）和經過秒數始終會被記錄。額外以易讀格式記錄時間戳。', 'humanReadableSubscription': '您需要付費訂閱才能啟用易讀時間戳。或者，您可以自行在後處理中解析紀元時間戳。', 'timestampFormat': '時間戳格式', 'timestampFormatSubtitle': '時間戳欄位應使用本地時間還是 UTC。'};
  566036:         r1[19] = r3;
  566037:         r3 = {'infoText': '選擇如何為測量生成時間戳。', 'deviceClockSubtitle': '使用裝置時鐘生成時間戳。可能隨時間偏移或因裝置而異。', 'networkTimeProtocolSubtitle': '將時間戳同步到 Network Time Protocol (NTP) 伺服器。適用於跨裝置對齊測量。', 'ntpSubscription': '您需要付費訂閱才能啟用 NTP 時間同步。'};
  566038:         r1[20] = r3;
  566039:         r3 = {'checkpoint': '啟用檢查點', 'checkpointSubtitle': '記錄將依指定間隔自動分段，不會中斷。', 'interval': '間隔', 'hour': '1小時', 'hours': '{{value}}小時', 'backupCallout': '與備份一起使用，可自動分段並上傳長時間記錄，無需手動操作。', 'mode': '時機', 'modeRelative': '相對', 'modeTimeOfDay': '每日時刻', 'modeSubtitle': '在相對模式下，間隔從記錄開始的時刻起算。在每日時刻模式下，間隔從本裝置本地時間的午夜起算。', 'scheduleDay': '在午夜', 'scheduleHalfDay': '在午夜和正午', 'scheduleHour': '在每個整點', 'scheduleEvery': '從午夜起每{{value}}小時'};
  566040:         r1[21] = r3;
  566041:         r3 = {'startStopTone': '開始與停止提示音', 'startStopToneSubtitle': '錄製開始和停止時播放提示音。', 'previewStart': '錄製開始', 'previewStop': '錄製結束', 'intervalTone': '間隔提醒', 'intervalToneSubtitle': '錄製期間定期播放提示音作為提醒。可能會干擾麥克風感測器。', 'toneType': '提示音類型', 'preview': '預覽提示音', 'sec': '{{value}}秒', 'min': '{{value}}分', 'custom': '自訂', 'change': '變更', 'everySeconds': '每 {{value}} 秒', 'everyMinutes': '每 {{value}} 分鐘', 'intervalPromptTitle': '間隔（秒）', 'intervalPromptMessage': '請輸入 1 到 86,400 秒（24 小時）之間的間隔。', 'invalidInterval': '無效的間隔', 'invalidIntervalMessage': '請輸入 1 到 86,400 之間的整數。'};
  566042:         r1[22] = r3;
  566043:         r3 = {'uncalibratedValues': '未校準值', 'uncalibratedValuesSubtitle': '選擇儲存加速度計、陀螺儀和磁力計的哪些資料流。未校準記錄原始值，適用於底層後處理或自訂融合。其他感測器以及方向、重力等融合資料流不受影響。', 'calibratedOnly': '僅已校準', 'both': '兩者', 'uncalibratedOnly': '僅未校準', 'uncalibratedOnlyWarning': '已校準資料流將不會儲存。大多數工具需要這些檔案。', 'uncalibratedUnavailableWarning': '此裝置沒有未校準的加速度計，因此不會記錄任何加速度計資料。請選擇兩者或僅已校準。', 'additionalLocationData': '額外位置數據', 'additionalLocationDataSubtitle': '預設情況下，僅記錄融合位置。記錄來自僅GPS和僅網絡的額外測量。', 'learnMoreLocation': '瞭解更多位置數據', 'additionalOrientationData': '額外方向數據', 'additionalOrientationDataSubtitle': '啟用後，將記錄以下方向感測器：', 'learnMoreOrientation': '瞭解更多方向數據'};
  566044:         r1[23] = r3;
END SOURCE EXCERPT

### Match 5 (source line 566297)

SOURCE EXCERPT
  566292:         r2[15] = r1;
  566293:         r1 = {'waitingForData': 'データ待機中', 'waitingForDataSubtitle': 'センサーからの値を待っています。', 'noPlottableData': 'プロット可能なデータなし', 'noPlottableDataSubtitle': 'このBluetoothデータにはプロット可能なフィールドが含まれていません。', 'selectData': 'データを選択', 'samples': 'サンプル', 'connectingDevice': '追加データのためにデバイスに接続中。', 'totalAccelerationWarning': 'デバイスに重力なしの加速度を記録するセンサーがないため、Sensor Loggerは総加速度（重力を含む）を表示しています。', 'compassCalibrationWarning': '設定 > プライバシーとセキュリティ > 位置情報サービス > システムサービスで「コンパスの調整」と「モーションの調整と距離」の両方を有効にする必要があります。そうしないとデータが0として報告されるか、ファイルが空になります。', 'latestReadings': '最新の測定値', 'waitingForSensor': 'センサーからのデータ受信を待っています...', 'liveReadings': 'このセンサーからのライブ測定値が以下に表示されます。', 'decodedData': 'デコードされたデータ', 'waitingForAdditional': 'センサーからの追加データを待っています...', 'decodedInfo': '次の情報をデコードしました。タップしてコピーします。', 'deviceInformation': 'デバイス情報', 'deviceInformationDescription': '接続されたデバイスから読み取りました。', 'sensorInformation': 'センサー情報', 'sensorInfoDescription': 'デバイスメーカーがこのセンサーに関する次の情報を提供しています。タップしてコピーします。', 'bluetoothResources': 'Bluetoothリソース', 'analysisResources': '分析リソース', 'cameraPermission': 'カメラを待っています。これが続く場合は、設定アプリでSensor Loggerのカメラ権限を確認してください。', 'instantaneous': '瞬時', 'rollingAverage': '移動平均', 'description': '説明', 'importantNotes': '重要事項', 'watchConnectionReliability': 'ウォッチ接続の信頼性を向上させる方法は？', 'sampling': 'サンプリング', 'settingShortcuts': '設定ショートカット', 'units': '単位', 'viewUnitReference': '単位リファレンスを表示', 'viewCoordinateReference': '座標リファレンスを表示', 'standardisationEnabled': '単位と座標の標準化がオンになっています。タップして詳細を確認してください。'};
  566294:         r2[16] = r1;
  566295:         r1 = {'annotationHint': '記録セッション中に注釈を追加するには、ロガー画面の鉛筆アイコンをタップしてください。長押しで持続時間を制御できます。', 'loadingData': '読み込み中 %{progress}%', 'samplingThinned': 'すべてのデータを表示中。サンプリング 1:%{stride}。', 'samplingCutOff': 'データの最初の%{percent}%を表示中。', 'samplingCutOffThinned': 'データの最初の%{percent}%を表示中。サンプリング 1:%{stride}。', 'samplingInfoTitle': 'サンプリングされたデータ', 'samplingInfo': 'プロットを高速に保つため、%{stride}サンプルごとに1つを表示しています。すべてのサンプルを取得するには記録をエクスポートしてください。', 'samplingLoadAll': 'タップしてすべて読み込みます。', 'samplingMetricsFootnote': 'これらの指標は表示中のサンプルから計算されています。', 'exportPlot': 'グラフをエクスポート', 'secondsElapsed': '経過秒数', 'buildDashboard': 'ストーリーを作成', 'stopPlaying': '再生停止', 'startPlaying': '再生開始', 'noImages': '画像なし', 'noImagesSubtitle': 'このセッション中に画像は記録されませんでした。画像を撮影するには、カメラのファインダーが画面に表示され、スマートフォンの画面がオンになっている必要があります。', 'tapToExpand': '画像をタップして拡大', 'showingFiles': '%{count} 個のファイルを表示', 'imageN': '画像 %{n}', 'noData': 'データなし', 'noMqttData': 'このセッション中に MQTT メッセージは記録されませんでした。メッセージが送信されなかったか、ブローカーへの接続に失敗した可能性があります。', 'noSensorData': 'このセンサーはデータを報告しませんでした。センサーの権限不足またはサンプリング周波数が低い可能性があります。', 'noSensorDataExtended': 'このセンサーはデータを報告しませんでした。権限不足、サンプリング周波数が低い、またはこのデバイスでサポートされていないセンサーの可能性があります。', 'noAnnotation': '注釈なし', 'nothingTriggered': 'ルール未トリガーまたはログ無効', 'nothingTriggeredSubtitle': 'この記録セッション中にルールはトリガーされませんでした。ルールは各新しいデータポイントで評価され、少なくとも毎分1回評価されます。ルールのログを無効にしている可能性もあります。ルールエンジンの詳細設定をご確認ください。', 'showingUpTo100': '最大100件を表示中。すべてを表示するにはエクスポートしてください。', 'copied': 'コピー済み', 'noPlottableData': 'プロット可能なデータなし', 'noPlottableDataSubtitle': 'このBluetoothデータにはプロット可能なフィールドが含まれていません。', 'variableFormatTitle': '可変フォーマットデータ', 'variableFormatSubtitle': 'このセンサーはプロットできない可変フィールドを報告します。データを表示するにはJSONとしてエクスポートしてください。', 'selectData': 'データを選択', 'displayInDegrees': '角度で表示', 'proportionalScale': '等倍スケール', 'location': '位置情報', 'noLocation': 'このセッション中に位置データは記録されませんでした。', 'neverOnRoute': 'ルート上に一度もありません', 'neverOnRouteSubtitle': 'この記録の位置はいずれもルートからの最大オフセット内にありませんでした。', 'loadingMap': '地図を読み込み中、インターネット接続が必要です。', 'reverseGeocoding': '逆ジオコーディング', 'reverseGeocodingNotReady': 'まだ準備ができていません。インターネット接続が必要です。', 'reverseGeocodingFootnote': '逆ジオコーディングは記録の最初の座標に基づいています。', 'noComment': 'コメントなし', 'maxRate': '最大レート', 'rulesHint': 'ルールがトリガーされるたびにここに記録されます。ルールは各新しいデータポイントで評価され、少なくとも毎分1回評価されます。', 'bluetoothSensorsFootnote': '%{count} 個のBluetoothセンサー。有効にしたセンサーがここに表示されない場合、記録中にアドバタイズされなかった可能性があります。', 'mapStandard': '標準', 'mapHybrid': 'ハイブリッド', 'mapSatellite': '衛星', 'mapTerrain': '地形', 'mapMuted': 'ミュート', 'speed': '速度', 'altitude': '高度', 'map': '地図', 'coords': '座標', 'address': '住所', 'linearReferencing': '線形参照', 'route': 'ルート', 'wkbrewEncoding': 'リンクを作成中', 'wkbrewEncodingNotReady': 'トラックをエンコードしています。少し時間がかかる場合があります。', 'wkbrewExplanation': 'WKBrew は、ジオメトリの表示・共有・変換ができる無料ツールです。下のリンクは、この記録の GPS トラックを URL 内に完全にエンコードしており、他の場所にデータは保存されません。任意のブラウザで開くと、トラックを表示したり、GeoJSON や WKT などに変換したりできます。', 'wkbrewCopyLink': 'リンクをコピー', 'wkbrewOpen': '開く', 'wkbrewSimplified': 'WKBrew の URL 長の制限に収めるため、このリンクは記録された %{total} 点のうち %{used} 点に簡略化されたトラックをエンコードしています。', 'wkbrewSampledFootnote': 'リンクには記録されたすべての点ではなく、サンプリングされたトラックがエンコードされます。', 'summary': '概要'};
  566296:         r2[17] = r1;
  566297:         r1 = {'startRecording': '記録開始', 'end': '終了', 'endRecording': '記録終了', 'paused': '一時停止中', 'seconds': '秒', 'note': '注意：', 'httpPush': 'HTTP プッシュ', 'httpPushDataDropped': 'HTTP プッシュ: データ破棄', 'skipWriting': 'ストリーミングのみ、ローカル録音なし', 'mqtt': 'MQTT', 'mqttPush': 'MQTT プッシュ', 'mqttPushDataDropped': 'MQTT プッシュ: データ破棄', 'pushInterruptionNotificationBody': 'データが届いていません。接続とサーバーを確認してください。', 'mqttSubscribe': 'MQTT サブスクライブ', 'meshtasticPush': 'Meshtastic プッシュ', 'meshtasticPushLastSent': 'Meshtastic プッシュ（最終送信 %{time}）', 'coordinatesCloaked': '座標を隠蔽', 'checkpointEnabledHour': 'チェックポイント有効（1時間ごと）', 'checkpointEnabledHours': 'チェックポイント有効（%{value}時間ごと）', 'checkpointEnabledSchedule': 'チェックポイント有効（%{value}）', 'ntpEnabled': 'NTP 有効', 'locationPrewarming': 'Location ウォームアップ（待機中）', 'locationPrewarmingAccuracy': 'Location ウォームアップ (±%{accuracy} m)', 'oneRuleEnabled': '1件のルール有効', 'nRulesEnabled': '%{count}件のルール有効', 'endRecordingConfirm': 'この記録セッションを終了してもよろしいですか？', 'continueRecording': '記録を続ける', 'recordingTapToWake': '記録中（タップで復帰）', 'endNow': '今すぐ終了', 'renameRecording': 'データ記録名を変更', 'saveAndExport': '保存してエクスポート', 'annotations': '注釈', 'annotationPanelHint': 'プリセットをタップしてタイムスタンプ付き注釈を記録するか、カスタム注釈を入力してください。', 'annotationPanelCustomiseHint': '設定でプリセットをカスタマイズします。', 'custom': '入力', 'addCustomAnnotation': 'カスタム注釈を追加', 'addAnnotationMessage': 'タイムスタンプ%{time}と押下時間%{duration}msに関連付けられたコメントを記録します。空のままにするとタイムスタンプのみをブックマークします。', 'problematicPermission': '権限の問題', 'locationPermissionMessage': '継続的なバックグラウンド測定には位置情報アクセスを「常に」に設定する必要があります。少なくともフォアグラウンド記録には「アプリ使用中のみ」に設定してください。', 'sensorPermissionMessage': '設定アプリでこのセンサーの権限を有効にしてください。', 'orientationOffset': '向きオフセット', 'orientationOffsetMessage': '校正またはマウント目的で角度値をゼロに設定します。「ゼロに設定」をタップした瞬間から有効になり、この記録セッションの終了まで持続します。他のセンサーには影響せず、以前の向き測定値も変更しません。', 'setZero': 'ゼロに設定', 'cameraControls': 'カメラコントロール', 'cameraControlsLarge': 'プレビューの任意の場所をタップしてフォーカス、ピンチしてズームします。露出スライダーを使用して明るさを調整します。', 'cameraControlsSmall': 'プレビューの任意の場所をタップしてフォーカス、ピンチしてズームします。カメラを展開して露出コントロールを表示します。', 'tapToExpand': 'タップして展開・操作', 'keepAwakeAlert': '画面を維持', 'keepAwakeAlertMessage': 'このセンサーは画面オフ時に正常に動作しない場合があります。記録中に画面をオンのままにしますか？この設定は後で変更できます。', 'keepAwakeNo': '必要ありません', 'keepAwakeYes': '画面をオン＆暗くする', 'serverError': 'サーバーエラー', 'serverErrorMessage': 'HTTPプッシュサーバーがエラーメッセージで応答しました: %{message}。', 'serverErrorCode': 'HTTPプッシュサーバーがコード499で応答しました。これはサーバー側エラーを示します', 'maxRecordingsReached': '保存データ記録数の上限に達しました', 'maxRecordingsMessage': 'Sensor Loggerは無料で最大10件のローカル保存データ記録まで使用できます。無料で続けるには、既存のデータ記録をエクスポートして削除してください。または、有料サブスクリプションへのアップグレードをご検討ください。これにより、無制限のデータ記録保存などの追加機能が利用できます。', 'noSensorsEnabled': 'センサーが有効になっていません', 'noSensorsMessage': 'このデータ記録用に有効にされたセンサーがありません。データをログに記録するセンサーをオンにしてください。', 'watchDisconnected': 'ウォッチが切断されました', 'watchDisconnectedMessage': 'コンパニオンウォッチアプリを開くまで、ウォッチの測定は記録されません。', 'batteryLevelLow': 'バッテリー残量低下', 'batteryLevelMessage': 'バッテリー残量は%{level}%です。Sensor Loggerは記録中に高電力を消費する可能性があります。', 'lowStorageSpace': 'ストレージ容量不足', 'lowStorageMessage': 'このデバイスのストレージ容量が限られているため、容量を解放することをお勧めします。', 'notConnectedInternet': 'インターネットに接続されていません', 'notConnectedMessage': 'このデータ記録はローカルにのみ保存されます。研究に貢献するには、後でデータ記録ページからアップロードしてください。', 'uploadRecording': 'データ記録をアップロード', 'uploadToCloud': '研究調査員が後でダウンロードできるように、Sensor Logger Cloudにデータ記録をアップロードします。', 'uploadToBucket': '調査員が設定したストレージバケットにデータ記録をアップロードします。', 'uploadNow': '今すぐアップロード', 'uploadAndDelete': 'アップロードして削除', 'uploadAndDeleteMessage': 'アップロード成功後、このデータ記録はデバイスから削除されます。', 'uploadInstructions': 'アップロード手順', 'uploadInstructionsDefault': '研究調査員はアップロード手順を提供していません。詳細については調査員にお問い合わせください。', 'unknownDelivery': '不明な配信メカニズム', 'unknownDeliveryMessage': '研究調査員が不明な配信メカニズムを指定しています。詳細については調査員にお問い合わせください。', 'mqttError': 'MQTTエラー', 'mqttErrorMessage': 'MQTTクライアントのセットアップ中にエラーが発生しました: %{error}', 'installWatchApp': 'ウォッチアプリをインストール', 'installWearOSApp': 'WearOSアプリをインストール', 'watchConnected': 'ウォッチ接続済み', 'clear': 'クリア', 'scanning': 'スキャン中', 'scan': 'スキャン', 'potentialConfigIssues': '設定に関する潜在的な問題', 'tapToScanDevices': 'タップして個別デバイスをスキャン', 'sensorEnabled': '有効', 'sensorDisabled': '無効', 'offRoute': 'ルート外', 'allBluetoothSensors': 'すべてのBluetoothセンサー', 'bluetoothUpgradeMessage': 'アップグレードしてすべてのBluetoothセンサーを一度に記録するか、個別のセンサーを無料でスキャンして有効にしてください。', 'recoveredStudyTitle': '復元された記録', 'recoveredStudyMessage': '前回の研究セッションの記録が見つかりました。', 'hintBar': null, 'sectionTitles': null};
  566298:         r3 = {'studyActive': '研究アクティブ', 'studyActiveMessage': '「%{studyName}」に参加中。設定は規定されています。詳細についてはタップしてください。', 'studySettingsLocked': 'ここの設定は研究者によって指定されています。変更するには研究から退出してください。', 'exporting': '記録をエクスポート中...', 'uploading': '記録をアップロード中: %{progress}%', 'keepAppOpen': 'アップロードが完了するまでアプリを開いたままにしてください。'};
  566299:         r1[93] = r3;
  566300:         r3 = {'inertialSensors': '慣性センサー', 'nonInertialSensors': '非慣性センサー', 'vision': 'ビジョン', 'watch': 'ウォッチ', 'otherSensors': 'その他のセンサー', 'deviceProperties': 'デバイスプロパティ', 'bluetoothBeacons': 'Bluetoothデバイス'};
  566301:         r1[94] = r3;
  566302:         r2[18] = r1;
  566303:         r1 = {'language': '言語', 'troubleshooting': 'トラブルシューティングについては、tszheichoi.com/sensorloggerhelpをタップして訪問してください', 'resetToDefaults': 'デフォルトにリセット', 'restoreSettingsTitle': '設定をデフォルトに戻す', 'restoreSettingsMessage': 'すべての設定をデフォルトに戻しますか？収集済みのデータには影響しません。', 'restore': '復元', 'sendPhotos': '画像を送信', 'sendPhotosSubtitle': 'カメラ有効時にペイロードに画像を含めます。画像はJPEGバイトのbase64文字列としてエンコードされます。動画モードには対応していません。', 'streamDescription': '記録中、データはSensor Logger Cloudにストリーミングされ、Mission Controlでライブで確認できます。記録中も記録後も、1時間ごとのzipファイルとしてダウンロードできます。', 'streamEnableSubtitle': '各記録には、そのStreamへの非公開リンクが付与されます。リンクを知っている人は誰でも閲覧でき、クラウドストレージの使用量に含まれます。', 'streamSendImagesSubtitle': 'カメラが有効なとき、画像をStreamに含めます。ビデオモードには対応していません。', 'manageStreamsDescription': '記録の詳細を開くと、そのStreamを表示、共有、削除できます。このデバイスから削除した記録のものも含め、すべてのStreamを確認するには、Sensor Logger Cloudでメールアドレスを認証し、そのメールアドレスでsensorlogger.app/accountにアクセスしてください。', 'stream': null, 'skipWritingTitle': 'ローカル保存をスキップ', 'skipWritingSubtitle': '容量を節約するためデバイスにデータを保存せず、サーバーにのみストリーミングします。転送に失敗した場合、データは失われます。', 'paid': '有料', 'sectionTitle': null, 'recordingMechanism': null, 'workflow': null, 'timestamps': null, 'clock': null, 'checkpoint': null, 'audioIndicator': null, 'additionalData': null, 'watch': null, 'camera': null, 'microphone': null, 'location': null, 'bluetooth': null, 'export': null, 'annotationPresets': null, 'samplingFrequencies': null, 'standardisation': null, 'sensorFusion': null, 'orderSensors': null, 'samplingReference': null, 'subscribersOnly': 'この機能はサブスクリプション登録者のみ利用できます。', 'pushInterruptions': null};
  566304:         r3 = {'enable': 'Streamを有効にする', 'storageExplanation': '保存されたStreamはクラウドストレージの使用量に含まれます。', 'tipAccess': 'Mission Controlでオンラインでライブ視聴できます。1時間ごとのファイルをダウンロードしたり、APIですべてにアクセスしたりできます。', 'tipPrivacy': 'Streamは非公開ですが、リンクを知っている人は誰でも、記録中も記録後も閲覧できます。リンクをリセットするとアクセスを取り消せます。', 'tipStorage': 'クラウドストレージがいっぱいになるとストリーミングは停止しますが、記録は続きます。', 'tipConnection': '接続が切れた場合、数分間のデータがバッファされ、接続が戻ると送信されます。ローカルのコピーは常に完全です。', 'learnMore': 'Streamsの詳細'};
  566305:         r1[12] = r3;
  566306:         r3 = {'recordingMechanism': '記録メカニズム', 'recordingWorkflow': '記録ワークフロー', 'timestamps': 'タイムスタンプ', 'clock': '時計', 'microphone': 'マイク', 'location': '位置情報', 'bluetooth': 'Bluetooth', 'customDecoders': 'カスタムデコーダー', 'additionalData': '追加データ', 'camera': 'カメラ', 'watch': 'Apple Watch', 'checkpoint': 'チェックポイント', 'standardisation': '標準化', 'httpPush': 'HTTPプッシュ', 'mqttPublishing': 'MQTT公開', 'mqttSubscription': 'MQTTサブスクリプション', 'pushInterruptions': '中断', 'meshtastic': 'Meshtastic', 'samplingFrequencies': 'サンプリング周波数', 'samplingReference': 'サンプリングリファレンス', 'sensorSections': 'センサーセクション', 'annotationPresets': '注釈プリセット', 'exportShareRestore': 'エクスポート、共有、復元', 'deviceSettings': 'デバイス設定', 'language': '言語', 'manageStreams': 'Streamの管理', 'streamTips': 'Streamのヒント', 'audioIndicator': 'オーディオインジケーター'};
  566307:         r1[16] = r3;
  566308:         r3 = {'confirmBeforeEnding': '終了前に確認', 'confirmBeforeEndingSubtitle': '「記録終了」ボタンをタップしたときにダイアログを表示して、誤入力を防ぎます。', 'smartName': '自動命名', 'smartNameSubtitle': '位置情報センサーが有効な場合、位置に基づいてデータ記録に自動的に名前を付けます。', 'keepAwake': 'スリープ防止', 'keepAwakeSubtitle': '画面をオンに保ち、デバイスのロックを防ぎます。バックグラウンドで動作しない可能性があるカメラとBluetoothデータ記録に便利です。', 'keepAwakeOff': 'オフ', 'keepAwakeOn': 'オン', 'keepAwakeOnDim': 'オン＆ディム', 'keepAwakeOnBlack': 'オン＆ブラック', 'proximityLock': '近接ロック', 'proximityLockSubtitle': '記録中に近接センサーがトリガーされると、スリープ防止がオンの場合でも画面をオフにします。ポケットに入れているときの誤入力を避け、バッテリーを節約します。それ以外の場合は、画面がオンであるかのように動作します。', 'inlinePreview': 'インラインプレビュー', 'inlinePreviewSubtitle': '記録中にライブセンサーデータを表示します。リソースが限られたデバイスではパフォーマンスに影響を与える可能性があります。', 'liveActivity': 'ライブアクティビティ', 'liveActivitySubtitle': 'ロック画面とDynamic Islandに記録タイマーを表示し、注釈や停止のボタンを表示します。ボタンを押すとアプリが開きます。', 'inlinePreviewHistory': 'プレビュー履歴', 'inlinePreviewHistorySubtitle': 'インラインプレビューに表示されるデータ量を制御します。履歴が長いとパフォーマンスが低下する場合があります。', 'inlinePreviewHistory50': '短い', 'inlinePreviewHistory100': '中程度', 'inlinePreviewHistory200': '長い', 'startRecordingOnBoot': '起動時に記録開始', 'startRecordingOnBootSubtitle': 'デバイスの起動時に記録を開始します。長期的なデータ収集に便利です。', 'extraPermissionRequired': '追加の権限が必要', 'extraPermissionMessage': '起動時に記録を開始するには、「最前面に表示」権限を付与する必要があります。次の画面で付与してください。'};
  566309:         r1[17] = r3;
  566310:         r3 = {'workflow': 'ワークフロー', 'workflowSubtitle': 'クラシックモードでは、記録が終了したときにバックグラウンドでデータが保存され、管理とエクスポートが行われます。統合モードでは、名前の変更とエクスポートを求められます。データは常に保存されます。ウォッチアプリで終了したデータ記録は常にクラシックワークフローに従います。', 'workflowClassic': 'クラシック', 'workflowIntegrated': '統合', 'cacheNames': '名前をキャッシュ', 'cacheNamesSubtitle': '統合ワークフローでデータ記録に名前が付けられた場合、名前と位置をキャッシュして、約100m以内で行われた今後のデータ記録がデフォルトでそれを使用するようにします。', 'cannotChangeInStudy': '研究中はワークフロー設定を変更できません。'};
  566311:         r1[18] = r3;
  566312:         r3 = {'humanReadable': '人間が読める形式', 'humanReadableSubtitle': 'エポックナノ秒と経過秒数は常に記録されます。さらに、人間が読める形式でタイムスタンプを記録します。', 'humanReadableSubscription': '人間が読めるタイムスタンプを有効にするには、有料サブスクリプションが必要です。または、エポックタイムスタンプを自分で後処理で解析することもできます。', 'timestampFormat': 'タイムスタンプ形式', 'timestampFormatSubtitle': 'タイムスタンプ列をローカル時間とUTCのどちらにするか。'};
  566313:         r1[19] = r3;
  566314:         r3 = {'infoText': '測定のタイムスタンプの生成方法を選択します。', 'deviceClockSubtitle': 'タイムスタンプにデバイスクロックを使用します。時間の経過とともにずれたり、デバイス間で異なる場合があります。', 'networkTimeProtocolSubtitle': 'タイムスタンプを Network Time Protocol (NTP) サーバーに同期します。デバイス間で測定を揃えるのに便利です。', 'ntpSubscription': 'NTP時間同期を有効にするには、有料サブスクリプションが必要です。'};
  566315:         r1[20] = r3;
  566316:         r3 = {'checkpoint': 'チェックポイントを有効にする', 'checkpointSubtitle': '記録は指定された間隔で、中断なく自動的に分割されます。', 'interval': '間隔', 'hour': '1時間', 'hours': '{{value}}時間', 'backupCallout': 'バックアップと併用すると、長時間の記録を自動的に分割してアップロードできます。手動の操作は不要です。', 'mode': 'タイミング', 'modeRelative': '相対', 'modeTimeOfDay': '時刻', 'modeSubtitle': '相対では、間隔は記録を開始した時点から数えます。時刻では、間隔はこのデバイスの現地時間の午前0時から数えます。', 'scheduleDay': '午前0時', 'scheduleHalfDay': '午前0時と正午', 'scheduleHour': '毎正時', 'scheduleEvery': '午前0時から{{value}}時間ごと'};
  566317:         r1[21] = r3;
  566318:         r3 = {'startStopTone': '開始・停止トーン', 'startStopToneSubtitle': '録音の開始時と停止時にチャイムを再生します。', 'previewStart': '録音開始', 'previewStop': '録音終了', 'intervalTone': 'インターバルリマインダー', 'intervalToneSubtitle': '録音中にリマインダーとして定期的にトーンを再生します。マイクセンサーに干渉する場合があります。', 'toneType': 'トーンタイプ', 'preview': 'トーンを試聴', 'sec': '{{value}}秒', 'min': '{{value}}分', 'custom': 'カスタム', 'change': '変更', 'everySeconds': '{{value}}秒ごと', 'everyMinutes': '{{value}}分ごと', 'intervalPromptTitle': 'インターバル（秒）', 'intervalPromptMessage': '1〜86,400秒（24時間）の間隔を入力してください。', 'invalidInterval': '無効なインターバル', 'invalidIntervalMessage': '1〜86,400の整数を入力してください。'};
  566319:         r1[22] = r3;
  566320:         r3 = {'uncalibratedValues': '未校正値', 'uncalibratedValuesSubtitle': '加速度計・ジャイロスコープ・磁力計のどのストリームを保存するかを選択します。未校正は低レベルの後処理や独自のフュージョン向けの生の値を記録します。他のセンサーや、姿勢・重力などのフュージョンストリームには影響しません。', 'calibratedOnly': '校正済みのみ', 'both': '両方', 'uncalibratedOnly': '未校正のみ', 'uncalibratedOnlyWarning': '校正済みストリームは保存されません。多くのツールはこれらのファイルを前提としています。', 'uncalibratedUnavailableWarning': 'このデバイスには未校正の加速度センサーがないため、加速度データはまったく記録されません。両方または校正済みのみを選択してください。', 'additionalLocationData': '追加の位置情報データ', 'additionalLocationDataSubtitle': 'デフォルトでは、融合された位置情報のみが記録されます。GPS専用とネットワーク専用からの追加測定を記録します。', 'learnMoreLocation': '位置情報データの詳細', 'additionalOrientationData': '追加の向きデータ', 'additionalOrientationDataSubtitle': '有効にすると、次の方向センサーが記録されます：', 'learnMoreOrientation': '向きデータの詳細'};
  566321:         r1[23] = r3;
END SOURCE EXCERPT

### Match 6 (source line 566572)

SOURCE EXCERPT
  566567:         r2[14] = r1;
  566568:         r1 = {'sectionCustomise': 'Anpassen', 'sectionUpgrades': 'Upgrades', 'sectionResources': 'Ressourcen', 'sectionReferences': 'Referenzen', 'sectionSupport': 'Support', 'sectionInfo': 'Info', 'theme': 'Theme', 'colours': 'Farben', 'subscribe': 'Abonnieren', 'subscribeSubtext': 'Zusätzliche kostenpflichtige Funktionen', 'cloud': 'Sensor Logger Cloud', 'cloudSubtext': 'Für Studien, Stories & Backup', 'appIcon': 'App-Symbol', 'appIconSubtext': 'Symbol ändern', 'helpMe': 'Hilfe!', 'helpSubtext': 'Nützliche Dokumentation', 'feedback': 'Feedback', 'feedbackSubtext': 'Helfen Sie, Sensor Logger zu verbessern', 'resources': 'Ressourcen', 'resourcesSubtext': 'Tutorials & Beispielcode', 'whatsNew': 'Neuigkeiten', 'whatsNewSubtext': 'Versionshinweise', 'privacy': 'Datenschutz', 'privacySubtext': 'Kurz gesagt: Ihre Daten bleiben privat', 'terms': 'Nutzungsbedingungen', 'termsSubtext': 'Kurz gesagt: Das Kleingedruckte', 'aboutItem': 'Über', 'aboutSubtext': 'Sensor Logger Website', 'loggerLabsSubtext': 'Weitere Apps entdecken', 'unitReference': 'Einheiten-Referenz', 'unitSubtext': 'Leitfaden zu Einheiten', 'coordinateReference': 'Koordinaten-Referenz', 'coordinateSubtext': 'Leitfaden zu Achsendefinitionen', 'samplingReference': 'Abtast-Referenz', 'samplingSubtext': 'Leitfaden zu Abtastraten', 'deepLinksReference': 'Deeplink-Referenz', 'deepLinksSubtextIos': 'Automatisieren mit iOS Shortcuts', 'deepLinksSubtextAndroid': 'Für einfache Automatisierung', 'skills': 'Skills', 'skillsSubtext': 'Für KI- und Coding-Agenten', 'sandboxSubtext': 'Minispiele und Experimente', 'zooSubtext': 'Open-Source-Algorithmen', 'emailSupport': 'E-Mail-Support', 'emailSubtext': 'Für Pro & Ultimate Benutzer', 'versionBuild': 'Version %{version} Build %{build}', 'update': 'Aktualisieren', 'moreInspiration': 'Mehr Inspiration', 'physicist': 'Physiker', 'reservedColours': 'Reservierte Farben', 'reservedColoursMessage': 'Diese Farbe ist Abonnenten vorbehalten. Abonnieren Sie Sensor Logger, um diese Farbe freizuschalten.', 'language': 'Sprache', 'languageSubtext': 'Sprache ändern', 'healthCheck': 'Gesundheitscheck', 'healthCheckSubtext': 'Aufzeichnungsprobleme diagnostizieren'};
  566569:         r2[15] = r1;
  566570:         r1 = {'waitingForData': 'Warten auf Daten', 'waitingForDataSubtitle': 'Warten auf Werte von den Sensoren.', 'noPlottableData': 'Keine darstellbaren Daten', 'noPlottableDataSubtitle': 'Diese Bluetooth-Daten enthalten keine darstellbaren Felder.', 'selectData': 'Daten auswählen', 'samples': 'Proben', 'connectingDevice': 'Verbinde Gerät für zusätzliche Daten.', 'totalAccelerationWarning': 'Sensor Logger zeigt die Gesamtbeschleunigung (einschließlich Schwerkraft) an, da Ihrem Gerät die Sensoren fehlen, um die Beschleunigung ohne Schwerkraft aufzuzeichnen.', 'compassCalibrationWarning': "Sowohl 'Kompass-Kalibrierung' als auch 'Bewegungs-Kalibrierung & Entfernung' müssen in Einstellungen > Datenschutz & Sicherheit > Ortungsdienste > Systemdienste aktiviert sein, sonst werden Daten als 0 gemeldet oder die Dateien sind leer.", 'latestReadings': 'Neueste Messwerte', 'waitingForSensor': 'Warten auf Daten vom Sensor...', 'liveReadings': 'Live-Messwerte von diesem Sensor werden unten angezeigt.', 'decodedData': 'Dekodierte Daten', 'waitingForAdditional': 'Warten auf zusätzliche Daten vom Sensor...', 'decodedInfo': 'Folgende Informationen dekodiert. Tippen zum Kopieren.', 'deviceInformation': 'Geräteinformationen', 'deviceInformationDescription': 'Vom verbundenen Gerät ausgelesen.', 'sensorInformation': 'Sensor-Informationen', 'sensorInfoDescription': 'Der Gerätehersteller hat folgende Informationen zu diesem Sensor bereitgestellt. Tippen zum Kopieren.', 'bluetoothResources': 'Bluetooth-Ressourcen', 'analysisResources': 'Analyse-Ressourcen', 'cameraPermission': 'Warten auf Kamera. Überprüfen Sie die Kameraberechtigung von Sensor Logger in der Einstellungen-App, wenn dies anhält.', 'instantaneous': 'Momentan', 'rollingAverage': 'Gleitender Durchschnitt', 'description': 'Beschreibung', 'importantNotes': 'Wichtige Hinweise', 'watchConnectionReliability': 'Wie verbessere ich die Watch-Verbindungszuverlässigkeit?', 'sampling': 'Abtastung', 'settingShortcuts': 'Einstellungs-Shortcuts', 'units': 'Einheiten', 'viewUnitReference': 'Einheiten-Referenz anzeigen', 'viewCoordinateReference': 'Koordinaten-Referenz anzeigen', 'standardisationEnabled': 'Einheiten- und Koordinaten-Standardisierung ist aktiviert. Tippen zum Lernen.'};
  566571:         r2[16] = r1;
  566572:         r1 = {'startRecording': 'Aufnahme starten', 'end': 'Beenden', 'endRecording': 'Aufn. beenden', 'paused': 'Pausiert', 'seconds': 'Sekunden', 'note': 'Hinweis:', 'httpPush': 'HTTP Push', 'httpPushDataDropped': 'HTTP Push: Daten verworfen', 'skipWriting': 'Nur Streamen, keine lokale Aufnahme', 'mqtt': 'MQTT', 'mqttPush': 'MQTT Push', 'mqttPushDataDropped': 'MQTT Push: Daten verworfen', 'pushInterruptionNotificationBody': 'Daten kommen nicht an. Prüfe deine Verbindung und deinen Server.', 'mqttSubscribe': 'MQTT Subscribe', 'meshtasticPush': 'Meshtastic Push', 'meshtasticPushLastSent': 'Meshtastic Push (zuletzt gesendet %{time})', 'coordinatesCloaked': 'Koordinaten verborgen', 'checkpointEnabledHour': 'Checkpoint jede Stunde aktiviert', 'checkpointEnabledHours': 'Checkpoint alle %{value} Stunden aktiviert', 'checkpointEnabledSchedule': 'Checkpoint aktiviert: %{value}', 'ntpEnabled': 'NTP aktiviert', 'locationPrewarming': 'Location-Vorwärmung (Wartet)', 'locationPrewarmingAccuracy': 'Location-Vorwärmung (±%{accuracy} m)', 'oneRuleEnabled': '1 Regel aktiviert', 'nRulesEnabled': '%{count} Regeln aktiviert', 'endRecordingConfirm': 'Möchten Sie diese Aufnahmesitzung wirklich beenden?', 'continueRecording': 'Aufnahme fortsetzen', 'recordingTapToWake': 'Aufnahme läuft (Tippen zum Aufwecken)', 'endNow': 'Jetzt beenden', 'renameRecording': 'Aufnahme umbenennen', 'saveAndExport': 'Speichern & Exportieren', 'annotations': 'Anmerkungen', 'annotationPanelHint': 'Tippen Sie auf eine Voreinstellung, um eine mit Zeitstempel versehene Anmerkung zu protokollieren, oder geben Sie eine benutzerdefinierte ein.', 'annotationPanelCustomiseHint': 'Voreinstellungen in den Einstellungen anpassen.', 'custom': 'Eingabe', 'addCustomAnnotation': 'Benutzerdefinierte Anmerkung hinzufügen', 'addAnnotationMessage': 'Notieren Sie einen Kommentar, der mit Zeitstempel %{time} und Druckdauer %{duration}ms verknüpft ist. Leer lassen, um nur den Zeitstempel zu markieren.', 'problematicPermission': 'Problematische Berechtigung', 'locationPermissionMessage': 'Der Standortzugriff sollte für kontinuierliche Hintergrundmessungen auf Immer eingestellt sein oder zumindest auf Während der App-Nutzung für Vordergrundaufnahmen.', 'sensorPermissionMessage': 'Bitte aktivieren Sie die Berechtigung für diesen Sensor in der Einstellungen-App.', 'orientationOffset': 'Orientierungs-Offset', 'orientationOffsetMessage': 'Setzt die Winkelwerte für Kalibrierungs- oder Montagezwecke auf Null. Wird wirksam, sobald Auf Null setzen angetippt wird, und dauert bis zum Ende dieser Aufnahmesitzung. Beeinflusst keine anderen Sensoren und ändert keine vorherigen Orientierungsmesswerte.', 'setZero': 'Auf Null setzen', 'cameraControls': 'Kamera-Steuerung', 'cameraControlsLarge': 'Tippen Sie überall auf die Vorschau zum Fokussieren, Pinch zum Zoomen. Verwenden Sie den Belichtungsregler zur Helligkeitsanpassung.', 'cameraControlsSmall': 'Tippen Sie überall auf die Vorschau zum Fokussieren, Pinch zum Zoomen. Erweitern Sie die Kamera, um Belichtungssteuerungen zu sehen.', 'tapToExpand': 'Tippen zum Erweitern', 'keepAwakeAlert': 'Bildschirm aktiv halten', 'keepAwakeAlertMessage': 'Dieser Sensor funktioniert möglicherweise nicht zuverlässig, wenn der Bildschirm ausgeschaltet ist. Möchten Sie den Bildschirm während der Aufnahme eingeschaltet lassen? Sie können dies später in den Einstellungen ändern.', 'keepAwakeNo': 'Nein, danke', 'keepAwakeYes': 'Bildschirm an & dimmen', 'serverError': 'Serverfehler', 'serverErrorMessage': 'Der HTTP-Push-Server hat mit einer Fehlermeldung geantwortet: %{message}.', 'serverErrorCode': 'Der HTTP-Push-Server hat mit Code 499 geantwortet, was auf einen serverseitigen Fehler hinweist', 'maxRecordingsReached': 'Maximale Anzahl gespeicherter Aufnahmen erreicht', 'maxRecordingsMessage': 'Sensor Logger kann kostenlos für bis zu 10 lokal gespeicherte Aufnahmen verwendet werden. Um kostenlos fortzufahren, exportieren und löschen Sie einige Ihrer vorhandenen Aufnahmen. Alternativ erwägen Sie ein Upgrade auf ein kostenpflichtiges Abonnement, das die Speicherung unbegrenzter Aufnahmen und andere zusätzliche Funktionen freischaltet.', 'noSensorsEnabled': 'Keine Sensoren aktiviert', 'noSensorsMessage': 'Für diese Aufnahme sind keine Sensoren aktiviert. Schalten Sie die Sensoren ein, von denen Sie Daten protokollieren möchten.', 'watchDisconnected': 'Watch getrennt', 'watchDisconnectedMessage': 'Watch-Messungen werden nicht aufgezeichnet, bis die Begleit-Watch-App geöffnet wird.', 'batteryLevelLow': 'Niedriger Batteriestand', 'batteryLevelMessage': 'Der Batteriestand beträgt %{level}%. Sensor Logger kann während der Aufnahme viel Strom verbrauchen.', 'lowStorageSpace': 'Wenig Speicherplatz', 'lowStorageMessage': 'Auf diesem Gerät ist nur noch begrenzter Speicherplatz verfügbar, Sie sollten Speicherplatz freigeben.', 'notConnectedInternet': 'Nicht mit dem Internet verbunden', 'notConnectedMessage': 'Diese Aufnahme wird nur lokal gespeichert. Um zur Studie beizutragen, sollten Sie sie später von der Aufnahmen-Seite hochladen.', 'uploadRecording': 'Aufnahme hochladen', 'uploadToCloud': 'Laden Sie die Aufnahme in die Sensor Logger Cloud hoch, damit der Studienforscher sie später herunterladen kann.', 'uploadToBucket': 'Laden Sie die Aufnahme in einen Speicher-Bucket hoch, den der Forscher eingerichtet hat.', 'uploadNow': 'Jetzt hochladen', 'uploadAndDelete': 'Hochladen und Löschen', 'uploadAndDeleteMessage': 'Diese Aufnahme wird nach dem erfolgreichen Hochladen von Ihrem Gerät gelöscht.', 'uploadInstructions': 'Upload-Anweisungen', 'uploadInstructionsDefault': 'Der Studienforscher hat keine Upload-Anweisungen bereitgestellt. Sie können den Studienforscher für weitere Informationen kontaktieren.', 'unknownDelivery': 'Unbekannter Zustellmechanismus', 'unknownDeliveryMessage': 'Der Studienforscher hat einen unbekannten Zustellmechanismus angegeben. Sie können den Studienforscher für weitere Informationen kontaktieren.', 'mqttError': 'MQTT-Fehler', 'mqttErrorMessage': 'Beim Einrichten des MQTT-Clients ist ein Fehler aufgetreten: %{error}', 'installWatchApp': 'Watch-App holen', 'installWearOSApp': 'WearOS-App holen', 'watchConnected': 'Watch verbunden', 'clear': 'Löschen', 'scanning': 'Scannen', 'scan': 'Scannen', 'potentialConfigIssues': 'Mögliche Konfigurationsprobleme', 'tapToScanDevices': 'Tippen, um nach einzelnen Geräten zu suchen', 'sensorEnabled': 'Aktiviert', 'sensorDisabled': 'Deaktiviert', 'offRoute': 'Abseits der Route', 'allBluetoothSensors': 'Alle Bluetooth-Sensoren', 'bluetoothUpgradeMessage': 'Upgrade, um alle Bluetooth-Sensoren gleichzeitig aufzuzeichnen, oder scannen und aktivieren Sie einzelne Sensoren kostenlos.', 'recoveredStudyTitle': 'Wiederhergestellte Aufzeichnung', 'recoveredStudyMessage': 'Wir haben eine Aufzeichnung aus Ihrer letzten Studie-Sitzung gefunden.', 'hintBar': null, 'sectionTitles': null};
  566573:         r3 = {'studyActive': 'Studie aktiv', 'studyActiveMessage': 'Teilnahme an "%{studyName}". Einstellungen sind vorgeschrieben. Tippen für mehr.', 'studySettingsLocked': 'Die Konfiguration hier wird vom Studienleiter vorgegeben. Verlassen Sie die Studie, um diese zu ändern.', 'exporting': 'Aufnahme wird exportiert...', 'uploading': 'Aufnahme wird hochgeladen: %{progress}%', 'keepAppOpen': 'Halten Sie die App geöffnet, bis der Upload abgeschlossen ist.'};
  566574:         r1[93] = r3;
  566575:         r3 = {'inertialSensors': 'Inertialsensoren', 'nonInertialSensors': 'Nicht-Inertialsensoren', 'vision': 'Vision', 'watch': 'Uhr', 'otherSensors': 'Andere Sensoren', 'deviceProperties': 'Geräteeigenschaften', 'bluetoothBeacons': 'Bluetooth-Beacons'};
  566576:         r1[94] = r3;
  566577:         r2[17] = r1;
  566578:         r1 = {'language': 'Sprache', 'troubleshooting': 'Zur Fehlerbehebung tippen Sie auf tszheichoi.com/sensorloggerhelp', 'resetToDefaults': 'Auf Standardwerte zurücksetzen', 'restoreSettingsTitle': 'Einstellungen auf Standardwerte zurücksetzen', 'restoreSettingsMessage': 'Möchten Sie wirklich alle Einstellungen auf die Standardwerte zurücksetzen? Ihre gesammelten Daten werden davon nicht beeinflusst.', 'restore': 'Zurücksetzen', 'sendPhotos': 'Bilder senden', 'sendPhotosSubtitle': 'Bilder in die Nutzdaten einschließen, wenn die Kamera aktiviert ist. Bilder werden als base64-String der JPEG-Bytes kodiert. Videomodus wird nicht unterstützt.', 'streamDescription': 'Während der Aufnahme werden die Daten an die Sensor Logger Cloud gestreamt. Dort können Sie sie live in Mission Control verfolgen und während und nach der Aufnahme als stündliche ZIP-Dateien herunterladen.', 'streamEnableSubtitle': 'Jede Aufnahme erhält einen privaten Link zu ihrem Stream. Jeder mit dem Link kann ihn sehen, und er zählt zu Ihrem Cloud-Speicher.', 'streamSendImagesSubtitle': 'Bilder in den Stream aufnehmen, wenn die Kamera aktiviert ist. Videomodus wird nicht unterstützt.', 'manageStreamsDescription': 'Öffnen Sie die Details einer Aufnahme, um ihren Stream anzusehen, zu teilen oder zu löschen. Um alle Ihre Streams zu sehen, auch die von Aufnahmen, die von diesem Gerät gelöscht wurden, bestätigen Sie eine E-Mail-Adresse in der Sensor Logger Cloud und besuchen Sie dann sensorlogger.app/account mit dieser E-Mail.', 'stream': null, 'skipWritingTitle': 'Nicht lokal speichern', 'skipWritingSubtitle': 'Daten nicht auf dem Gerät speichern, um Speicherplatz zu sparen, und nur an den Server streamen. Daten gehen verloren, wenn die Übertragung fehlschlägt.', 'paid': 'Bezahlt', 'sectionTitle': null, 'recordingMechanism': null, 'workflow': null, 'timestamps': null, 'clock': null, 'checkpoint': null, 'audioIndicator': null, 'additionalData': null, 'watch': null, 'camera': null, 'microphone': null, 'location': null, 'bluetooth': null, 'export': null, 'annotationPresets': null, 'samplingFrequencies': null, 'standardisation': null, 'sensorFusion': null, 'orderSensors': null, 'samplingReference': null, 'subscribersOnly': 'Diese Funktion ist nur für Abonnenten verfügbar.', 'pushInterruptions': null};
  566579:         r3 = {'enable': 'Stream aktivieren', 'storageExplanation': 'Gespeicherte Streams zählen zu Ihrem Cloud-Speicher.', 'tipAccess': 'Live online in Mission Control ansehen. Stündliche Dateien herunterladen oder über eine API auf alles zugreifen.', 'tipPrivacy': 'Streams sind privat, aber jeder mit dem Link kann sie ansehen, während und nach der Aufnahme. Setzen Sie den Link zurück, um den Zugriff zu entziehen.', 'tipStorage': 'Wenn Ihr Cloud-Speicher voll ist, stoppt das Streaming, aber Ihre Aufnahme läuft weiter.', 'tipConnection': 'Bricht die Verbindung ab, werden einige Minuten an Daten zwischengespeichert und gesendet, sobald sie wieder besteht. Die lokale Kopie ist immer vollständig.', 'learnMore': 'Mehr über Streams erfahren'};
  566580:         r1[12] = r3;
  566581:         r3 = {'recordingMechanism': 'Aufnahmemechanismus', 'recordingWorkflow': 'Aufnahme-Workflow', 'timestamps': 'Zeitstempel', 'clock': 'Uhr', 'microphone': 'Mikrofon', 'location': 'Standort', 'bluetooth': 'Bluetooth', 'customDecoders': 'Benutzerdefinierte Decoder', 'additionalData': 'Zusätzliche Daten', 'camera': 'Kamera', 'watch': 'Apple Watch', 'checkpoint': 'Checkpoint', 'standardisation': 'Standardisierung', 'httpPush': 'HTTP-Push', 'mqttPublishing': 'MQTT-Veröffentlichung', 'mqttSubscription': 'MQTT-Abonnement', 'pushInterruptions': 'Unterbrechungen', 'meshtastic': 'Meshtastic', 'samplingFrequencies': 'Abtastfrequenzen', 'samplingReference': 'Abtast-Referenz', 'sensorSections': 'Sensor-Sektionen', 'annotationPresets': 'Anmerkungs-Voreinstellungen', 'exportShareRestore': 'Export, Teilen & Wiederherstellen', 'deviceSettings': 'Geräteeinstellungen', 'language': 'Sprache', 'manageStreams': 'Streams verwalten', 'streamTips': 'Stream-Tipps', 'audioIndicator': 'Audio-Indikator'};
  566582:         r1[16] = r3;
  566583:         r3 = {'confirmBeforeEnding': 'Vor Beendigung bestätigen', 'confirmBeforeEndingSubtitle': 'Zeigt einen Dialog beim Tippen auf die Schaltfläche "Aufnahme beenden" an, um versehentliche Eingaben zu verhindern.', 'smartName': 'Intelligenter Name', 'smartNameSubtitle': 'Benennt Aufnahmen automatisch basierend auf dem Standort, wenn der Standortsensor aktiviert ist.', 'keepAwake': 'Wach halten', 'keepAwakeSubtitle': 'Hält den Bildschirm an und verhindert, dass das Gerät gesperrt wird. Nützlich für Kamera- und Bluetooth-Aufnahmen, die möglicherweise nicht im Hintergrund funktionieren.', 'keepAwakeOff': 'Aus', 'keepAwakeOn': 'Ein', 'keepAwakeOnDim': 'Ein & Abdunkeln', 'keepAwakeOnBlack': 'Ein & Schwarz', 'proximityLock': 'Näherungssperre', 'proximityLockSubtitle': 'Schaltet den Bildschirm aus, auch wenn Wach halten aktiviert ist, während der Aufnahme, wenn der Näherungssensor ausgelöst wird. Vermeiden Sie versehentliche Eingaben und sparen Sie Batterie, wenn das Telefon in der Tasche ist. Verhält sich ansonsten, als ob der Bildschirm eingeschaltet wäre.', 'inlinePreview': 'Inline-Vorschau', 'inlinePreviewSubtitle': 'Zeigt Live-Sensordaten während der Aufnahme an. Kann die Leistung auf ressourcenbeschränkten Geräten beeinträchtigen.', 'liveActivity': 'Live-Aktivität', 'liveActivitySubtitle': 'Zeigt den Aufnahme-Timer auf dem Sperrbildschirm und in der Dynamic Island, mit Tasten zum Annotieren oder Beenden. Die Tasten öffnen die App.', 'inlinePreviewHistory': 'Vorschauverlauf', 'inlinePreviewHistorySubtitle': 'Steuert, wie viele Daten in der Inline-Vorschau angezeigt werden. Ein längerer Verlauf kann die Leistung beeinträchtigen.', 'inlinePreviewHistory50': 'Kurz', 'inlinePreviewHistory100': 'Mittel', 'inlinePreviewHistory200': 'Lang', 'startRecordingOnBoot': 'Aufnahme beim Booten starten', 'startRecordingOnBootSubtitle': 'Startet die Aufnahme, wenn das Gerät hochfährt. Nützlich für langfristige Datenerfassung.', 'extraPermissionRequired': 'Zusätzliche Berechtigung erforderlich', 'extraPermissionMessage': "Um die Aufnahme beim Booten zu starten, muss die Berechtigung 'Über anderen Apps anzeigen' erteilt werden. Bitte erteilen Sie sie auf dem folgenden Bildschirm."};
  566584:         r1[17] = r3;
  566585:         r3 = {'workflow': 'Workflow', 'workflowSubtitle': 'Im klassischen Modus werden Daten im Hintergrund gespeichert, um sie zu verwalten und zu exportieren, wenn eine Aufnahme endet. Im integrierten Modus werden Sie aufgefordert, umzubenennen und zu exportieren. Daten werden immer gespeichert. Aufnahmen, die in der Watch-App beendet wurden, folgen immer dem klassischen Workflow.', 'workflowClassic': 'Klassisch', 'workflowIntegrated': 'Integriert', 'cacheNames': 'Namen zwischenspeichern', 'cacheNamesSubtitle': 'Wenn einer Aufnahme im integrierten Workflow ein Name gegeben wird, speichert das System den Namen und den Standort zwischen, sodass zukünftige Aufnahmen innerhalb von ~100m standardmäßig darauf zurückgreifen.', 'cannotChangeInStudy': 'Sie können die Workflow-Einstellungen nicht ändern, während Sie in einer Studie sind.'};
  566586:         r1[18] = r3;
  566587:         r3 = {'humanReadable': 'Lesbar', 'humanReadableSubtitle': 'Epochen-Nanosekunden und verstrichene Sekunden werden immer protokolliert. Zusätzlich Zeitstempel im lesbaren Format protokollieren.', 'humanReadableSubscription': 'Sie benötigen ein kostenpflichtiges Abonnement, um lesbare Zeitstempel zu aktivieren. Alternativ können Sie die Epochen-Zeitstempel in der Nachbearbeitung selbst parsen.', 'timestampFormat': 'Zeitstempel-Format', 'timestampFormatSubtitle': 'Ob die Zeitstempelspalte in Ortszeit oder UTC sein soll.'};
  566588:         r1[19] = r3;
  566589:         r3 = {'infoText': 'Wählen Sie, wie Zeitstempel für Messungen erzeugt werden.', 'deviceClockSubtitle': 'Verwenden Sie die Geräteuhr für Zeitstempel. Kann im Laufe der Zeit abweichen oder zwischen Geräten variieren.', 'networkTimeProtocolSubtitle': 'Synchronisieren Sie Zeitstempel mit einem Network Time Protocol (NTP) Server. Nützlich für die Ausrichtung von Messungen über Geräte hinweg.', 'ntpSubscription': 'Sie benötigen ein kostenpflichtiges Abonnement, um die NTP-Zeitsynchronisation zu aktivieren.'};
  566590:         r1[20] = r3;
  566591:         r3 = {'checkpoint': 'Checkpoint aktivieren', 'checkpointSubtitle': 'Aufnahmen werden im angegebenen Intervall automatisch und ohne Unterbrechung aufgeteilt.', 'interval': 'Intervall', 'hour': '1 Stunde', 'hours': '{{value}} Stunden', 'backupCallout': 'Zusammen mit Backup verwenden, um lange Aufnahmen automatisch aufzuteilen und hochzuladen, ohne manuelle Schritte.', 'mode': 'Zeitpunkt', 'modeRelative': 'Relativ', 'modeTimeOfDay': 'Uhrzeit', 'modeSubtitle': 'Bei Relativ wird das Intervall ab dem Start der Aufnahme gezählt. Bei Uhrzeit wird das Intervall ab Mitternacht in der lokalen Zeit dieses Geräts gezählt.', 'scheduleDay': 'um Mitternacht', 'scheduleHalfDay': 'um Mitternacht und um 12 Uhr mittags', 'scheduleHour': 'zu jeder vollen Stunde', 'scheduleEvery': 'alle {{value}} Stunden ab Mitternacht'};
  566592:         r1[21] = r3;
  566593:         r3 = {'startStopTone': 'Start- & Stopp-Ton', 'startStopToneSubtitle': 'Spielt einen Klang ab, wenn die Aufnahme startet und stoppt.', 'previewStart': 'Aufnahmestart', 'previewStop': 'Aufnahmeende', 'intervalTone': 'Intervall-Erinnerung', 'intervalToneSubtitle': 'Spielt während der Aufnahme regelmäßig einen Ton als Erinnerung ab. Kann den Mikrofonsensor beeinträchtigen.', 'toneType': 'Tonart', 'preview': 'Ton anhören', 'sec': '{{value}}s', 'min': '{{value}}m', 'custom': 'Benutzerdefiniert', 'change': 'Ändern', 'everySeconds': 'Alle {{value}} Sekunden', 'everyMinutes': 'Alle {{value}} Minuten', 'intervalPromptTitle': 'Intervall (Sekunden)', 'intervalPromptMessage': 'Geben Sie ein Intervall zwischen 1 und 86.400 Sekunden (24 Stunden) ein.', 'invalidInterval': 'Ungültiges Intervall', 'invalidIntervalMessage': 'Bitte geben Sie eine ganze Zahl zwischen 1 und 86.400 ein.'};
  566594:         r1[22] = r3;
  566595:         r3 = {'uncalibratedValues': 'Unkalibrierte Werte', 'uncalibratedValuesSubtitle': 'Wählen Sie, welche Datenströme von Beschleunigungsmesser, Gyroskop und Magnetometer gespeichert werden. Unkalibriert protokolliert Rohwerte für Low-Level-Nachverarbeitung oder eigene Sensorfusion. Andere Sensoren und fusionierte Datenströme wie Orientierung und Schwerkraft sind nicht betroffen.', 'calibratedOnly': 'Nur Kalibriert', 'both': 'Beide', 'uncalibratedOnly': 'Nur Unkalibriert', 'uncalibratedOnlyWarning': 'Kalibrierte Datenströme werden nicht gespeichert. Die meisten Tools erwarten diese Dateien.', 'uncalibratedUnavailableWarning': 'Dieses Gerät hat keinen unkalibrierten Beschleunigungssensor, daher werden gar keine Beschleunigungsdaten aufgezeichnet. Wählen Sie Beide oder Nur Kalibriert.', 'additionalLocationData': 'Zusätzliche Standortdaten', 'additionalLocationDataSubtitle': 'Standardmäßig wird nur die fusionierte Position protokolliert. Protokollieren Sie zusätzliche Messungen nur von GPS und nur vom Netzwerk.', 'learnMoreLocation': 'Mehr über Standortdaten erfahren', 'additionalOrientationData': 'Zusätzliche Orientierungsdaten', 'additionalOrientationDataSubtitle': 'Wenn aktiviert, werden folgende Orientierungssensoren aufgezeichnet:', 'learnMoreOrientation': 'Mehr über Orientierungsdaten erfahren'};
  566596:         r1[23] = r3;
END SOURCE EXCERPT

## Anchor: getBluetoothScanningDuration

Occurrences: 4; source lines: 572656, 572674, 1179822, 1448160

### Match 1 (source line 572656)

SOURCE EXCERPT
  572651:                 r1 = a0;
  572652:                 r1 = r1.bind(r0)(r2);
  572653:                 return r1;
  572654:             };
  572655:             r6['setRssiThreshold'] = r8;
  572656:             r8 = function(a0) { // Original name: getBluetoothScanningDuration
  572657:                 _fun13773: for(var _fun13773_ip = 0; ; ) switch(_fun13773_ip) {
  572658: case 0:
  572659:                     r3 = a0;
  572660:                     r0 = null;
  572661:                     r1 = r3 == r0;
  572662:                     r2 = undefined;
  572663:                     if(r1) { _fun13773_ip = 20; continue _fun13773 }
  572664: case 14:
  572665:                     r2 = r3.bluetoothScanningDuration;
  572666: case 20:
  572667:                     if(!(r2 == r0)) { _fun13773_ip = 28; continue _fun13773 }
  572668: case 24:
  572669:                     r2 = '4';
  572670: case 28:
  572671:                     return r2;
  572672:                 }
  572673:             };
  572674:             r6['getBluetoothScanningDuration'] = r8;
  572675:             r8 = function(a0, a1) { // Original name: setBluetoothScanningDuration
  572676:                 r2 = {'bluetoothScanningDuration': null};
  572677:                 r1 = a1;
  572678:                 r2[0] = r1;
  572679:                 r0 = undefined;
  572680:                 r1 = a0;
END SOURCE EXCERPT

### Match 2 (source line 572674)

SOURCE EXCERPT
  572669:                     r2 = '4';
  572670: case 28:
  572671:                     return r2;
  572672:                 }
  572673:             };
  572674:             r6['getBluetoothScanningDuration'] = r8;
  572675:             r8 = function(a0, a1) { // Original name: setBluetoothScanningDuration
  572676:                 r2 = {'bluetoothScanningDuration': null};
  572677:                 r1 = a1;
  572678:                 r2[0] = r1;
  572679:                 r0 = undefined;
  572680:                 r1 = a0;
  572681:                 r1 = r1.bind(r0)(r2);
  572682:                 return r1;
  572683:             };
  572684:             r6['setBluetoothScanningDuration'] = r8;
  572685:             r8 = function(a0) { // Original name: getAccentColor, environment: r3
  572686:                 _fun13775: for(var _fun13775_ip = 0; ; ) switch(_fun13775_ip) {
  572687: case 0:
  572688:                     r3 = a0;
  572689:                     r0 = null;
  572690:                     r1 = r3 == r0;
  572691:                     r2 = undefined;
  572692:                     if(r1) { _fun13775_ip = 20; continue _fun13775 }
  572693: case 14:
  572694:                     r2 = r3.accent;
  572695: case 20:
  572696:                     if(!(r2 == r0)) { _fun13775_ip = 46; continue _fun13775 }
  572697: case 24:
  572698:                     r3 = _closure0_slot34;
END SOURCE EXCERPT

### Match 3 (source line 1179822)

SOURCE EXCERPT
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
END SOURCE EXCERPT

### Match 4 (source line 1448160)

SOURCE EXCERPT
 1448155:                     r7 = r2.sensors;
 1448156:                     r34 = r9.bind(r4)(r7, r12, r11);
 1448157:                     r7 = r0.getRssiThreshold;
 1448158:                     r7 = r7.bind(r4)(r2);
 1448159:                     r9 = r3.parseInt;
 1448160:                     r3 = r0.getBluetoothScanningDuration;
 1448161:                     r3 = r3.bind(r4)(r2);
 1448162:                     r3 = r9.bind(r4)(r3);
 1448163:                     _closure1_slot58 = r3;
 1448164:                     r3 = r0.getDecodingEnabled;
 1448165:                     r3 = r3.bind(r4)(r2);
 1448166:                     r0 = r0.getGattMode;
 1448167:                     r0 = r0.bind(r4)(r2);
 1448168:                     _closure1_slot59 = r0;
 1448169:                     r0 = _closure0_slot42;
 1448170:                     r2 = r0.getBluetoothSensors;
 1448171:                     r0 = _closure0_slot80;
 1448172:                     r0 = r0[r7];
 1448173:                     r33 = r2.bind(r4)(r0, r3);
 1448174:                     _closure1_slot60 = r33;
 1448175:                     r9 = _closure0_slot64;
 1448176:                     r3 = r9.jsxs;
 1448177:                     r15 = _closure0_slot13;
 1448178:                     r2 = r15.View;
 1448179:                     r7 = {};
 1448180:                     r23 = _closure0_slot177;
 1448181:                     r78 = r23.container;
 1448182:                     r79 = r7;
 1448183:                     r0 = copyDataProperties(r80, r79);
 1448184:                     r0 = r31.length;
END SOURCE EXCERPT

## Anchor: getRssiThreshold

Occurrences: 5; source lines: 572627, 572645, 1171924, 1179820, 1448157

### Match 1 (source line 572627)

SOURCE EXCERPT
  572622:                 r1 = a0;
  572623:                 r1 = r1.bind(r0)(r2);
  572624:                 return r1;
  572625:             };
  572626:             r6['unlockFeatureFlag'] = r8;
  572627:             r8 = function(a0) { // Original name: getRssiThreshold
  572628:                 _fun13771: for(var _fun13771_ip = 0; ; ) switch(_fun13771_ip) {
  572629: case 0:
  572630:                     r3 = a0;
  572631:                     r0 = null;
  572632:                     r1 = r3 == r0;
  572633:                     r2 = undefined;
  572634:                     if(r1) { _fun13771_ip = 20; continue _fun13771 }
  572635: case 14:
  572636:                     r2 = r3.rssiThreshold;
  572637: case 20:
  572638:                     if(!(r2 == r0)) { _fun13771_ip = 28; continue _fun13771 }
  572639: case 24:
  572640:                     r2 = '> -70dBm';
  572641: case 28:
  572642:                     return r2;
  572643:                 }
  572644:             };
  572645:             r6['getRssiThreshold'] = r8;
  572646:             r8 = function(a0, a1) { // Original name: setRssiThreshold
  572647:                 r2 = {'rssiThreshold': null};
  572648:                 r1 = a1;
  572649:                 r2[0] = r1;
  572650:                 r0 = undefined;
  572651:                 r1 = a0;
END SOURCE EXCERPT

### Match 2 (source line 572645)

SOURCE EXCERPT
  572640:                     r2 = '> -70dBm';
  572641: case 28:
  572642:                     return r2;
  572643:                 }
  572644:             };
  572645:             r6['getRssiThreshold'] = r8;
  572646:             r8 = function(a0, a1) { // Original name: setRssiThreshold
  572647:                 r2 = {'rssiThreshold': null};
  572648:                 r1 = a1;
  572649:                 r2[0] = r1;
  572650:                 r0 = undefined;
  572651:                 r1 = a0;
  572652:                 r1 = r1.bind(r0)(r2);
  572653:                 return r1;
  572654:             };
  572655:             r6['setRssiThreshold'] = r8;
  572656:             r8 = function(a0) { // Original name: getBluetoothScanningDuration
  572657:                 _fun13773: for(var _fun13773_ip = 0; ; ) switch(_fun13773_ip) {
  572658: case 0:
  572659:                     r3 = a0;
  572660:                     r0 = null;
  572661:                     r1 = r3 == r0;
  572662:                     r2 = undefined;
  572663:                     if(r1) { _fun13773_ip = 20; continue _fun13773 }
  572664: case 14:
  572665:                     r2 = r3.bluetoothScanningDuration;
  572666: case 20:
  572667:                     if(!(r2 == r0)) { _fun13773_ip = 28; continue _fun13773 }
  572668: case 24:
  572669:                     r2 = '4';
END SOURCE EXCERPT

### Match 3 (source line 1171924)

SOURCE EXCERPT
 1171919:                 r1 = r2.bind(r3)(r1);
 1171920:                 r0[2] = r1;
 1171921:                 return r0;
 1171922:             };
 1171923:             var _closure0_slot59 = r2;
 1171924:             r2 = function() { // Original name: getRssiThresholdOption, environment: r3
 1171925:                 r1 = _closure0_slot36;
 1171926:                 r3 = r1.i18n;
 1171927:                 r2 = r3.t;
 1171928:                 r0 = 'settings.bluetooth.rssiNoLimit';
 1171929:                 r2 = r2.bind(r3)(r0);
 1171930:                 r0 = new Array(3);
 1171931:                 r0[0] = r2;
 1171932:                 r4 = r1.i18n;
 1171933:                 r3 = r4.t;
 1171934:                 r2 = 'settings.bluetooth.rssiAbove70';
 1171935:                 r2 = r3.bind(r4)(r2);
 1171936:                 r0[1] = r2;
 1171937:                 r3 = r1.i18n;
 1171938:                 r2 = r3.t;
 1171939:                 r1 = 'settings.bluetooth.rssiAbove60';
 1171940:                 r1 = r2.bind(r3)(r1);
 1171941:                 r0[2] = r1;
 1171942:                 return r0;
 1171943:             };
 1171944:             var _closure0_slot60 = r2;
 1171945:             r2 = function() { // Original name: getRssiValMap, environment: r3
 1171946:                 r0 = {'No Limit': null, '> -70dBm': null, '> -60dBm': null};
 1171947:                 r1 = _closure0_slot36;
 1171948:                 r4 = r1.i18n;
END SOURCE EXCERPT

### Match 4 (source line 1179820)

SOURCE EXCERPT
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
END SOURCE EXCERPT

### Match 5 (source line 1448157)

SOURCE EXCERPT
 1448152:                     _closure1_slot57 = r29;
 1448153:                     r0 = _closure0_slot38;
 1448154:                     r9 = r0.getData;
 1448155:                     r7 = r2.sensors;
 1448156:                     r34 = r9.bind(r4)(r7, r12, r11);
 1448157:                     r7 = r0.getRssiThreshold;
 1448158:                     r7 = r7.bind(r4)(r2);
 1448159:                     r9 = r3.parseInt;
 1448160:                     r3 = r0.getBluetoothScanningDuration;
 1448161:                     r3 = r3.bind(r4)(r2);
 1448162:                     r3 = r9.bind(r4)(r3);
 1448163:                     _closure1_slot58 = r3;
 1448164:                     r3 = r0.getDecodingEnabled;
 1448165:                     r3 = r3.bind(r4)(r2);
 1448166:                     r0 = r0.getGattMode;
 1448167:                     r0 = r0.bind(r4)(r2);
 1448168:                     _closure1_slot59 = r0;
 1448169:                     r0 = _closure0_slot42;
 1448170:                     r2 = r0.getBluetoothSensors;
 1448171:                     r0 = _closure0_slot80;
 1448172:                     r0 = r0[r7];
 1448173:                     r33 = r2.bind(r4)(r0, r3);
 1448174:                     _closure1_slot60 = r33;
 1448175:                     r9 = _closure0_slot64;
 1448176:                     r3 = r9.jsxs;
 1448177:                     r15 = _closure0_slot13;
 1448178:                     r2 = r15.View;
 1448179:                     r7 = {};
 1448180:                     r23 = _closure0_slot177;
 1448181:                     r78 = r23.container;
END SOURCE EXCERPT

## Anchor: BluetoothMetadata

Occurrences: 3; source lines: 1377900, 1439895, 1440094

### Match 1 (source line 1377900)

SOURCE EXCERPT
 1377895: case 753:
 1377896:                     r18 = 'Metadata.csv';
 1377897:                     if(!(r11 !== r18)) { _fun20990_ip = 1182; continue _fun20990 }
 1377898: case 764:
 1377899:                     r19 = r11.startsWith;
 1377900:                     r18 = 'BluetoothMetadata';
 1377901:                     r18 = r19.bind(r11)(r18);
 1377902:                     if(r18) { _fun20990_ip = 988; continue _fun20990 }
 1377903: case 784:
 1377904:                     r28 = _closure0_slot39;
 1377905:                     r22 = r28.jsxs;
 1377906:                     r19 = r28.Fragment;
 1377907:                     r18 = {'children': null};
 1377908:                     r25 = r28.jsx;
 1377909:                     r24 = _closure0_slot59;
 1377910:                     r23 = {'data': null, 'progress': null, 'accentColor': null, 'onLoadAll': null};
 1377911:                     r23[0] = r20;
 1377912:                     r23[1] = r27;
 1377913:                     r23[2] = r16;
 1377914:                     r26 = function() { // Original name: onLoadAll, environment: r26
 1377915:                         r2 = _closure1_slot5;
 1377916:                         r0 = undefined;
 1377917:                         r1 = function(a0) {
 1377918:                             r0 = 1;
 1377919:                             r1 = a0;
 1377920:                             r1 = r1 + r0;
 1377921:                             return r1;
 1377922:                         };
 1377923:                         r1 = r2.bind(r0)(r1);
 1377924:                         return r1;
END SOURCE EXCERPT

### Match 2 (source line 1439895)

SOURCE EXCERPT
 1439890:                             r60 = _closure0_slot1;
 1439891:                             r60 = r61.bind(r55)(r60, r28);
 1439892:                             _closure0_slot30 = r60;
 1439893:                             r62 = _closure0_slot24;
 1439894:                             r61 = r62.push;
 1439895:                             r60 = {'name': 'BluetoothMetadata', 'sampleFrequencyMs': 0};
 1439896:                             r60 = r61.bind(r62)(r60);
 1439897:                             r60 = {};
 1439898:                             _closure0_slot31 = r60;
 1439899:                             r60 = {};
 1439900:                             _closure0_slot32 = r60;
 1439901:                             r60 = function(a0, a1) { // Original name: makeDataCallback, environment: r58
 1439902:                             };
 1439903:                             _closure0_slot33 = r60;
 1439904:                             r60 = {};
 1439905:                             _closure0_slot34 = r60;
 1439906:                             r62 = _closure0_slot23;
 1439907:                             r61 = r62.forEach;
 1439908:                             r60 = function(a0) { // Environment: r58
 1439909:                                 _fun38042: for(var _fun38042_ip = 0; ; ) switch(_fun38042_ip) {
 1439910: case 0:
 1439911:                                     r5 = a0;
 1439912:                                     r4 = _env_r3_slot28;
 1439913:                                     r7 = r4.findDecoderForPeripheral;
 1439914:                                     r3 = _env_r3_slot42;
 1439915:                                     r4 = r3.getPeripheral;
 1439916:                                     r1 = undefined;
 1439917:                                     r6 = r4.bind(r1)(r5);
 1439918:                                     r4 = _closure0_slot18;
 1439919:                                     r4 = r7.bind(r1)(r6, r4);
END SOURCE EXCERPT

### Match 3 (source line 1440094)

SOURCE EXCERPT
 1440089: case 121:
 1440090:                                     r1 = 2;
 1440091:                                     r11[r10] = r1;
 1440092: case 128:
 1440093:                                     r11 = r8.recordNewData;
 1440094:                                     r10 = {'name': 'bluetoothmetadata', 'time': null, 'values': null};
 1440095:                                     r10[1] = r2;
 1440096:                                     r12 = {'id': null, 'name': null, 'localName': null, 'isConnectable': null, 'serviceUUIDs': null, 'manufacturer': null, 'model': null};
 1440097:                                     r14 = r9.id;
 1440098:                                     r12[0] = r14;
 1440099:                                     r14 = r9.name;
 1440100:                                     r12[1] = r14;
 1440101:                                     r14 = r9.localName;
 1440102:                                     r12[2] = r14;
 1440103:                                     r14 = r9.isConnectable;
 1440104:                                     r12[3] = r14;
 1440105:                                     r14 = r9.serviceUUIDs;
 1440106:                                     r12[4] = r14;
 1440107:                                     r18 = r9.manufacturer;
 1440108:                                     r3 = r18 == r4;
 1440109:                                     r14 = null;
 1440110:                                     if(r3) { _fun38044_ip = 246; continue _fun38044 }
 1440111: case 217:
 1440112:                                     r17 = r18.replace;
 1440113:                                     r16 = '';
 1440114:                                     r15 = /[^a-zA-Z0-9 \-_\.\(\):+=&'\/\\"]/g;
 1440115:                                     r14 = r17.bind(r18)(r15, r16);
 1440116: case 246:
 1440117:                                     r12[5] = r14;
 1440118:                                     r18 = r9.model;
END SOURCE EXCERPT

## Anchor: bluetooth-data-

Occurrences: 4; source lines: 1439827, 1439986, 1440207, 1469156

### Match 1 (source line 1439827)

SOURCE EXCERPT
 1439822:                                 r3 = r4.replace;
 1439823:                                 r5 = r1.decoderName;
 1439824:                                 r1 = global;
 1439825:                                 r1 = r1.HermesInternal;
 1439826:                                 r2 = r1.concat;
 1439827:                                 r1 = 'bluetooth-data-';
 1439828:                                 r2 = r2.bind(r1)(r5);
 1439829:                                 r1 = 'bluetooth';
 1439830:                                 r1 = r3.bind(r4)(r1, r2);
 1439831:                                 r0['name'] = r1;
 1439832:                                 return r0;
 1439833:                             };
 1439834:                             r59 = r60.bind(r61)(r59);
 1439835:                             _closure0_slot27 = r59;
 1439836:                             r61 = _closure0_slot24;
 1439837:                             r60 = r61.find;
 1439838:                             r59 = function(a0) {
 1439839:                                 r1 = a0;
 1439840:                                 r2 = r1.name;
 1439841:                                 r1 = 'Bluetooth';
 1439842:                                 r0 = r2 === r1;
 1439843:                                 return r0;
 1439844:                             };
 1439845:                             r59 = r60.bind(r61)(r59);
 1439846:                             _closure0_slot28 = r59;
 1439847:                             r58 = _closure0_slot28;
 1439848:                             if(!r58) { _fun35860_ip = 3254; continue _fun35860 }
 1439849: case 3227:
 1439850:                             r59 = _closure1_slot19;
 1439851:                             r61 = _env_r59_slot24;
END SOURCE EXCERPT

### Match 2 (source line 1439986)

SOURCE EXCERPT
 1439981:                                             r13 = r4.decoderName;
 1439982:                                             r6 = global;
 1439983:                                             r10 = r6.HermesInternal;
 1439984:                                             r12 = r10.concat;
 1439985:                                             r11 = '-';
 1439986:                                             r10 = 'bluetooth-data-';
 1439987:                                             r11 = r12.bind(r10)(r13, r11);
 1439988:                                             r13 = r9.replaceAll;
 1439989:                                             r12 = '';
 1439990:                                             r10 = ':';
 1439991:                                             r12 = r13.bind(r9)(r10, r12);
 1439992:                                             r10 = r12.toLowerCase;
 1439993:                                             r10 = r10.bind(r12)();
 1439994:                                             r10 = r11 + r10;
 1439995:                                             r2[0] = r10;
 1439996:                                             r5 = _closure0_slot32;
 1439997:                                             r5 = r5[r9];
 1439998:                                             r5 = r7 + r5;
 1439999:                                             r0 = 1000000;
 1440000:                                             r0 = r5 * r0;
 1440001:                                             r2[1] = r0;
 1440002:                                             r5 = r4.variableFormat;
 1440003:                                             r4 = r8;
 1440004:                                             if(!r5) { _fun39074_ip = 287; continue _fun39074 }
 1440005: case 238:
 1440006:                                             r5 = {'_decoded': null};
 1440007:                                             r7 = r6.JSON;
 1440008:                                             r6 = r7.stringify;
 1440009:                                             r9 = r6.bind(r7)(r8);
 1440010:                                             r8 = r9.replaceAll;
END SOURCE EXCERPT

### Match 3 (source line 1440207)

SOURCE EXCERPT
 1440202:                                     r7 = {'name': null, 'time': null, 'values': null};
 1440203:                                     r17 = r11.decoderName;
 1440204:                                     r12 = r13.HermesInternal;
 1440205:                                     r16 = r12.concat;
 1440206:                                     r14 = '-';
 1440207:                                     r12 = 'bluetooth-data-';
 1440208:                                     r14 = r16.bind(r12)(r17, r14);
 1440209:                                     r18 = r9.id;
 1440210:                                     r17 = r18.replaceAll;
 1440211:                                     r16 = '';
 1440212:                                     r12 = ':';
 1440213:                                     r16 = r17.bind(r18)(r12, r16);
 1440214:                                     r12 = r16.toLowerCase;
 1440215:                                     r12 = r12.bind(r16)();
 1440216:                                     r12 = r14 + r12;
 1440217:                                     r7[0] = r12;
 1440218:                                     r14 = r13.Date;
 1440219:                                     r12 = r14.now;
 1440220:                                     r12 = r12.bind(r14)();
 1440221:                                     r0 = r12 * r0;
 1440222:                                     r7[1] = r0;
 1440223:                                     r12 = r11.variableFormat;
 1440224:                                     r11 = r15;
 1440225:                                     if(!r12) { _fun38044_ip = 706; continue _fun38044 }
 1440226: case 657:
 1440227:                                     r12 = {'_decoded': null};
 1440228:                                     r14 = r13.JSON;
 1440229:                                     r13 = r14.stringify;
 1440230:                                     r16 = r13.bind(r14)(r15);
 1440231:                                     r15 = r16.replaceAll;
END SOURCE EXCERPT

### Match 4 (source line 1469156)

SOURCE EXCERPT
 1469151:                     r0 = r6 == r3;
 1469152:                     r4 = undefined;
 1469153:                     if(r0) { _fun30469_ip = 98; continue _fun30469 }
 1469154: case 84:
 1469155:                     r5 = r6.startsWith;
 1469156:                     r0 = 'bluetooth-data-';
 1469157:                     r4 = r5.bind(r6)(r0);
 1469158: case 98:
 1469159:                     if(r4) { _fun30469_ip = 399; continue _fun30469 }
 1469160: case 107:
 1469161:                     r5 = _closure1_slot4;
 1469162:                     r13 = 0;
 1469163:                     r12 = r5.bind(r13)();
 1469164:                     r10 = r2.time;
 1469165:                     r14 = r2.values;
 1469166:                     var _closure2_slot0 = r14;
 1469167:                     r6 = _closure0_slot29;
 1469168:                     r5 = r2.name;
 1469169:                     r5 = r6[r5];
 1469170:                     if(!r5) { _fun30469_ip = 297; continue _fun30469 }
 1469171: case 157:
 1469172:                     r6 = _closure0_slot29;
 1469173:                     r5 = r2.name;
 1469174:                     r5 = r6[r5];
 1469175:                     r5 = r5.values;
 1469176:                     var _closure2_slot1 = r5;
 1469177:                     r6 = _closure0_slot29;
 1469178:                     r5 = r2.name;
 1469179:                     r5 = r6[r5];
 1469180:                     r5 = r5.time;
END SOURCE EXCERPT

## Anchor: setZero

Occurrences: 14; source lines: 565189, 565464, 565743, 566020, 566297, 566572, 566849, 567126, 567405, 567682, 567959, 568236, 568513, 1433982

### Match 1 (source line 565189)

SOURCE EXCERPT
  565184:         r2[15] = r1;
  565185:         r1 = {'waitingForData': 'Waiting for Data', 'waitingForDataSubtitle': 'Waiting for values to be reported by the sensors.', 'noPlottableData': 'No Plottable Data', 'noPlottableDataSubtitle': 'This Bluetooth data does not contain any plottable fields.', 'selectData': 'Select Data', 'samples': 'Samples', 'connectingDevice': 'Connecting to device for additional data.', 'totalAccelerationWarning': 'Sensor Logger is showing total acceleration (including gravity) as your device lacks the sensors to record acceleration without gravity.', 'compassCalibrationWarning': "Both 'Compass Calibration' and 'Motion Calibration & Distance' need to be enabled in Settings > Privacy & Security > Location Services > System Services, else data will be reported as 0 or files will be empty.", 'latestReadings': 'Latest Readings', 'waitingForSensor': 'Waiting to receive data from sensor...', 'liveReadings': 'Live readings from this sensor are shown below.', 'decodedData': 'Decoded Data', 'waitingForAdditional': 'Waiting for additional data from sensor...', 'decodedInfo': 'Decoded the following information. Tap to copy.', 'deviceInformation': 'Device Information', 'deviceInformationDescription': 'Read from the connected device on connection.', 'sensorInformation': 'Sensor Information', 'sensorInfoDescription': 'The device manufacturer has provided the following information about this sensor. Tap to copy.', 'bluetoothResources': 'Bluetooth Resources', 'analysisResources': 'Analysis Resources', 'cameraPermission': "Waiting for Camera. Check Sensor Logger's camera permissions in the Settings app if this persists.", 'instantaneous': 'Instantaneous', 'rollingAverage': 'Rolling Average', 'description': 'Description', 'importantNotes': 'Important Notes', 'watchConnectionReliability': 'How to improve watch connection reliability?', 'sampling': 'Sampling', 'settingShortcuts': 'Setting Shortcuts', 'units': 'Units', 'viewUnitReference': 'View Unit Reference', 'viewCoordinateReference': 'View Coordinate Reference', 'standardisationEnabled': 'Units and coordinates standardisation is on. Tap to learn.'};
  565186:         r2[16] = r1;
  565187:         r1 = {'annotationHint': 'To add annotations during a recording session, tap the pencil icon on the Logger screen. Press and hold to control the duration.', 'loadingData': 'Loading %{progress}%', 'samplingThinned': 'Showing all data. Sampling at 1:%{stride}.', 'samplingCutOff': 'Showing first %{percent}% of data.', 'samplingCutOffThinned': 'Showing first %{percent}% of data. Sampling at 1:%{stride}.', 'samplingInfoTitle': 'Sampled data', 'samplingInfo': 'To keep plotting fast, the plot shows 1 in every %{stride} samples. Export the recording to get every sample.', 'samplingLoadAll': 'Tap to load all.', 'samplingMetricsFootnote': 'These metrics are calculated from the samples shown.', 'exportPlot': 'Export Plot', 'secondsElapsed': 'Seconds Elapsed', 'buildDashboard': 'Build Dashboard', 'stopPlaying': 'Stop Playing', 'startPlaying': 'Start Playing', 'noImages': 'No Images', 'noImagesSubtitle': 'No images were recorded during this session. To capture an image, the camera viewfinder must be visible on the screen and the phone screen must be on.', 'tapToExpand': 'Tap images to expand', 'showingFiles': 'Showing %{count} files', 'imageN': 'Image %{n}', 'noData': 'No Data', 'noMqttData': 'No MQTT messages were recorded during this session, this could be due to no messages sent or a failure to connect to the broker.', 'noSensorData': 'This sensor did not report any data. This could be due to lack of sensor permissions or a low sampling frequency.', 'noSensorDataExtended': 'This sensor did not report any data. This may be due to lack of permissions, low sampling frequency or an unsupported sensor on this device.', 'noAnnotation': 'No Annotation', 'nothingTriggered': 'Nothing Triggered or Logging Disabled', 'nothingTriggeredSubtitle': 'No rules were triggered during this recording session. Rules are evaluated on every new data point, and at least once every minute. You may have also disabled rules logging -- See the advanced settings in Rules Engine.', 'showingUpTo100': 'Showing up to 100 items, please export to see all.', 'copied': 'Copied', 'noPlottableData': 'No Plottable Data', 'noPlottableDataSubtitle': 'This Bluetooth data does not contain any plottable fields.', 'selectData': 'Select Data', 'displayInDegrees': 'Display in Degrees', 'proportionalScale': 'Proportional Scale', 'location': 'Location', 'noLocation': 'No location data was recorded during this session.', 'neverOnRoute': 'Never on the Route', 'neverOnRouteSubtitle': 'No fix in this recording was within the maximum offset of the route.', 'loadingMap': 'Loading map, internet connection required.', 'reverseGeocoding': 'Reverse Geocoding', 'reverseGeocodingNotReady': 'Not ready yet, internet connection required.', 'reverseGeocodingFootnote': 'Reverse geocoding is based on the first coordinates of the recording.', 'noComment': 'No Comment', 'maxRate': 'Max Rate', 'rulesHint': 'Every time a rule is triggered, it is logged here. Rules are evaluated on every new data point, and at least once every minute.', 'bluetoothSensorsFootnote': '%{count} Bluetooth sensors. If a toggled sensor is not appearing here, it might not have advertised during the recording session.', 'mapStandard': 'Standard', 'mapHybrid': 'Hybrid', 'mapSatellite': 'Satellite', 'mapTerrain': 'Terrain', 'mapMuted': 'Muted', 'speed': 'Speed', 'altitude': 'Altitude', 'map': 'Map', 'coords': 'Coords', 'address': 'Address', 'linearReferencing': 'Linear Ref', 'route': 'Route', 'wkbrewEncoding': 'Creating Link', 'wkbrewEncodingNotReady': 'Encoding the track, this can take a moment.', 'wkbrewExplanation': "WKBrew is a free tool for viewing, sharing and converting geometry. The link below encodes this recording's GPS track entirely within the URL, with nothing stored anywhere else. Open it in any browser to view the track or convert it to GeoJSON, WKT and more.", 'wkbrewCopyLink': 'Copy Link', 'wkbrewOpen': 'Open', 'wkbrewSimplified': "To fit within WKBrew's URL length limit, the link encodes a simplified track of %{used} out of %{total} recorded points.", 'wkbrewSampledFootnote': 'The link encodes the sampled track rather than every recorded point.', 'summary': 'Summary', 'variableFormatTitle': 'Variable Format Data', 'variableFormatSubtitle': 'This sensor reports variable fields that cannot be plotted. Please export as JSON to view the data.'};
  565188:         r2[17] = r1;
  565189:         r1 = {'startRecording': 'Start Recording', 'end': 'End', 'endRecording': 'End Recording', 'paused': 'Paused', 'seconds': 'seconds', 'note': 'Note:', 'httpPush': 'HTTP Push', 'httpPushDataDropped': 'HTTP Push: Data Dropped', 'skipWriting': 'Stream Only, No Local Recording', 'mqtt': 'MQTT', 'mqttPush': 'MQTT Push', 'mqttPushDataDropped': 'MQTT Push: Data Dropped', 'pushInterruptionNotificationBody': 'Data is not getting through. Check your connection and server.', 'mqttSubscribe': 'MQTT Subscribe', 'meshtasticPush': 'Meshtastic Push', 'meshtasticPushLastSent': 'Meshtastic Push (Last Sent %{time})', 'coordinatesCloaked': 'Coordinates Cloaked', 'checkpointEnabledHour': 'Checkpoint Enabled Every Hour', 'checkpointEnabledHours': 'Checkpoint Enabled Every %{value} Hours', 'checkpointEnabledSchedule': 'Checkpoint Enabled: %{value}', 'ntpEnabled': 'NTP Enabled', 'locationPrewarming': 'Location Pre-Warming (Waiting)', 'locationPrewarmingAccuracy': 'Location Pre-Warming (±%{accuracy} m)', 'oneRuleEnabled': '1 Rule Enabled', 'nRulesEnabled': '%{count} Rules Enabled', 'endRecordingConfirm': 'Are you sure you want to end this recording session?', 'continueRecording': 'Continue Recording', 'recordingTapToWake': 'Recording (Tap to Wake)', 'endNow': 'End Now', 'renameRecording': 'Rename Recording', 'saveAndExport': 'Save & Export', 'annotations': 'Annotations', 'annotationPanelHint': 'Tap a preset to log a timestamped annotation, or enter a custom one.', 'annotationPanelCustomiseHint': 'Customise presets in settings.', 'custom': 'Custom', 'addCustomAnnotation': 'Add Custom Annotation', 'addAnnotationMessage': 'Record a comment associated with timestamp %{time} and press duration %{duration}ms. Leave empty to only bookmark the timestamp.', 'problematicPermission': 'Problematic Permission', 'locationPermissionMessage': 'Location access should be set to Always for continuous background measurements, or at least While Using the App for foreground recording.', 'sensorPermissionMessage': 'Please enable the permission for this sensor in the Settings app.', 'orientationOffset': 'Orientation Offset', 'orientationOffsetMessage': 'Sets the angle values to zero for calibration or mounting purposes. Takes effect the moment Set Zero is tapped, and lasts until the end of this recording session. Does not affect other sensors or alter previous orientation readings.', 'setZero': 'Set Zero', 'cameraControls': 'Camera Controls', 'cameraControlsLarge': 'Tap anywhere on the preview to focus, Pinch to zoom. Use the exposure slider to adjust brightness.', 'cameraControlsSmall': 'Tap anywhere on the preview to focus, Pinch to zoom. Expand the camera to see exposure controls.', 'tapToExpand': 'Tap to expand & control', 'keepAwakeAlert': 'Keep Awake', 'keepAwakeAlertMessage': 'This sensor may not work reliably when the screen is off. Would you like to keep the screen on during a recording? You can always change this later in the Settings.', 'keepAwakeNo': 'No Thanks', 'keepAwakeYes': 'Keep Screen On & Dim', 'serverError': 'Server Error', 'serverErrorMessage': 'The HTTP Push server responded with an error message: %{message}.', 'serverErrorCode': 'The HTTP Push server responded with code 499 indicating a server side error', 'maxRecordingsReached': 'Maximum Number of Stored Recordings Reached', 'maxRecordingsMessage': 'Sensor Logger can be used for free, for up to 10 locally stored recordings. To continue for free, export and delete some of your existing recordings. Alternatively, consider upgrading to any paid subscription, which unlocks the storing of unlimited recordings amongst other additional features.', 'noSensorsEnabled': 'No Sensors Enabled', 'noSensorsMessage': 'No sensors are toggled for this recording. Switch on the sensors you want to log data from.', 'watchDisconnected': 'Watch Disconnected', 'watchDisconnectedMessage': 'Watch measurements will not be recorded until the companion watch app is opened.', 'batteryLevelLow': 'Battery Level Low', 'batteryLevelMessage': 'The battery level is %{level}%. Sensor Logger may consume high power during recording.', 'lowStorageSpace': 'Low Storage Space', 'lowStorageMessage': 'This device has limited storage space remaining, you may wish to free up space.', 'notConnectedInternet': 'Not Connected To Internet', 'notConnectedMessage': 'This recording will only be saved locally. To contribute to the Study, you should upload it later from the Recordings page.', 'uploadRecording': 'Upload Recording', 'uploadToCloud': 'Upload the recording to Sensor Logger Cloud so the Study investigator can download it later.', 'uploadToBucket': 'Upload the recording to a storage Bucket that the investigator has set up.', 'uploadNow': 'Upload Now', 'uploadAndDelete': 'Upload and Delete', 'uploadAndDeleteMessage': 'This recording will be deleted from your device after it is uploaded successfully.', 'uploadInstructions': 'Upload Instructions', 'uploadInstructionsDefault': 'The Study investigator has not provided any upload instructions. You may contact the Study investigator for more information.', 'unknownDelivery': 'Unknown Delivery Mechanism', 'unknownDeliveryMessage': 'The Study investigator has specified an unknown delivery mechanism. You may contact the Study investigator for more information.', 'mqttError': 'MQTT Error', 'mqttErrorMessage': 'An error occurred while setting up the MQTT client: %{error}', 'installWatchApp': 'Install Watch App', 'installWearOSApp': 'Install WearOS App', 'watchConnected': 'Watch Connected', 'clear': 'Clear', 'scanning': 'Scanning', 'scan': 'Scan', 'potentialConfigIssues': 'Potential Configuration Issues', 'tapToScanDevices': 'Tap to scan for individual devices', 'sensorEnabled': 'enabled', 'sensorDisabled': 'disabled', 'offRoute': 'Off route', 'allBluetoothSensors': 'All Bluetooth Sensors', 'bluetoothUpgradeMessage': 'Upgrade to unlock recording all Bluetooth sensors at once, or scan and enable individual sensors for free.', 'recoveredStudyTitle': 'Recovered Recording', 'recoveredStudyMessage': 'We found a recording from your last Study session.', 'hintBar': null, 'sectionTitles': null};
  565190:         r3 = {'studyActive': 'Study Active', 'studyActiveMessage': 'Participating in "%{studyName}". Settings are prescribed. Tap for more.', 'studySettingsLocked': 'The configuration here is prescribed by the investigator. Leave the Study to change these.', 'exporting': 'Exporting Recording...', 'uploading': 'Uploading Recording: %{progress}%', 'keepAppOpen': 'Keep the app open until the upload is complete.'};
  565191:         r1[93] = r3;
  565192:         r3 = {'inertialSensors': 'Inertial Sensors', 'nonInertialSensors': 'Non-inertial Sensors', 'vision': 'Vision', 'watch': 'Watch', 'otherSensors': 'Other Sensors', 'deviceProperties': 'Device Properties', 'bluetoothBeacons': 'Bluetooth Beacons'};
  565193:         r1[94] = r3;
  565194:         r2[18] = r1;
  565195:         r1 = {'language': 'Language', 'troubleshooting': 'For troubleshooting, tap to visit tszheichoi.com/sensorloggerhelp', 'resetToDefaults': 'Reset to Defaults', 'restoreSettingsTitle': 'Restore Settings to Defaults', 'restoreSettingsMessage': 'Are you sure you want to restore all settings to their defaults? This will not affect any data you have collected.', 'restore': 'Restore', 'sendPhotos': 'Send Images', 'sendPhotosSubtitle': 'Include images in the payload when Camera enabled. Images encoded in base64 string of the JPEG bytes. Video mode not supported.', 'streamDescription': 'During recording, data is streamed to Sensor Logger Cloud, where you can watch it live in Mission Control and download it as hourly zip files, during and after the recording.', 'streamEnableSubtitle': 'Each recording gets a private link to its Stream. Anyone with the link can see it, and it counts towards your cloud storage.', 'streamSendImagesSubtitle': 'Include images in the Stream when Camera is enabled. Video mode not supported.', 'manageStreamsDescription': "Open a recording's details to view, share or delete its Stream. To see all your Streams, including those of recordings deleted from this device, verify an email in Sensor Logger Cloud, then visit sensorlogger.app/account with that email.", 'stream': null, 'skipWritingTitle': 'Skip Writing', 'skipWritingSubtitle': 'Skip writing data to disk to save space, and only stream to the server. Data is not saved if the transfer fails.', 'paid': 'Paid', 'sectionTitle': null, 'recordingMechanism': null, 'workflow': null, 'timestamps': null, 'clock': null, 'checkpoint': null, 'audioIndicator': null, 'additionalData': null, 'watch': null, 'camera': null, 'microphone': null, 'location': null, 'bluetooth': null, 'export': null, 'annotationPresets': null, 'samplingFrequencies': null, 'standardisation': null, 'sensorFusion': null, 'orderSensors': null, 'samplingReference': null, 'subscribersOnly': 'This feature is only available to subscribers.', 'pushInterruptions': null};
  565196:         r3 = {'enable': 'Enable Stream', 'storageExplanation': 'Stored Streams count towards your cloud storage.', 'tipAccess': 'Watch live online in Mission Control. Download hourly files or access everything with an API.', 'tipPrivacy': 'Streams are private, but anyone with the link can view them, both during and after. Reset the link to revoke access.', 'tipStorage': 'If your cloud storage fills up, streaming stops but your recording continues.', 'tipConnection': 'If the connection drops, a few minutes of data is buffered and sent when it returns. The local copy is always complete.', 'learnMore': 'Learn More About Streams'};
  565197:         r1[12] = r3;
  565198:         r3 = {'recordingMechanism': 'Recording Mechanism', 'recordingWorkflow': 'Recording Workflow', 'timestamps': 'Timestamps', 'clock': 'Clock', 'microphone': 'Microphone', 'location': 'Location', 'bluetooth': 'Bluetooth', 'customDecoders': 'Custom Decoders', 'additionalData': 'Additional Data', 'camera': 'Camera', 'watch': 'Apple Watch', 'checkpoint': 'Checkpoint', 'standardisation': 'Standardisation', 'httpPush': 'HTTP Push', 'mqttPublishing': 'MQTT Publishing', 'mqttSubscription': 'MQTT Subscription', 'pushInterruptions': 'Interruptions', 'meshtastic': 'Meshtastic', 'samplingFrequencies': 'Sampling Frequencies', 'samplingReference': 'Sampling Reference', 'sensorSections': 'Sensor Sections', 'annotationPresets': 'Annotation Presets', 'exportShareRestore': 'Export, Share & Restore', 'deviceSettings': 'Device Settings', 'language': 'Language', 'manageStreams': 'Manage Streams', 'streamTips': 'Stream Tips', 'audioIndicator': 'Audio Indicator'};
  565199:         r1[16] = r3;
  565200:         r3 = {'confirmBeforeEnding': 'Confirm Before Ending', 'confirmBeforeEndingSubtitle': 'Displays a dialogue when tapping the "End Recording" button to prevent accidental inputs.', 'smartName': 'Smart Name', 'smartNameSubtitle': 'Automatically name recordings based on location, if the Location sensor is enabled.', 'keepAwake': 'Keep Awake', 'keepAwakeSubtitle': 'Keeps the screen on and prevents the device from locking. Useful for Camera and Bluetooth recordings which may not work in the background.', 'keepAwakeOff': 'Off', 'keepAwakeOn': 'On', 'keepAwakeOnDim': 'On & Dim', 'keepAwakeOnBlack': 'On & Black', 'proximityLock': 'Proximity Lock', 'proximityLockSubtitle': 'Turns the screen off, even if Keep Awake is on, during recording when the proximity sensor is triggered. Avoid accidental inputs and save battery when the phone is in pocket. Otherwise behaves as if the screen is on.', 'inlinePreview': 'Inline Preview', 'inlinePreviewSubtitle': 'Display live sensor data during recording. May impact performance on resource-constrained devices.', 'liveActivity': 'Live Activity', 'liveActivitySubtitle': 'Show the recording timer on the Lock Screen and Dynamic Island, with buttons to annotate or stop. Buttons open the app.', 'inlinePreviewHistory': 'Preview History', 'inlinePreviewHistorySubtitle': 'Controls how much data is shown in the inline preview. A longer history may reduce performance.', 'inlinePreviewHistory50': 'Short', 'inlinePreviewHistory100': 'Medium', 'inlinePreviewHistory200': 'Long', 'startRecordingOnBoot': 'Start Recording on Boot', 'startRecordingOnBootSubtitle': 'Starts recording when the device boots up. Useful for long term data collection.', 'extraPermissionRequired': 'Extra Permission Required', 'extraPermissionMessage': "To start recording on boot, it must be granted the 'Appear on top' permission. Please grant it on the following screen."};
  565201:         r1[17] = r3;
  565202:         r3 = {'workflow': 'Workflow', 'workflowSubtitle': "In classic mode, data is saved in the background for management and exporting when a recording ends. In integrated mode, you'll be prompted to rename and export. Data is always saved regardless. Recordings ended on the watch app always follow the classic workflow.", 'workflowClassic': 'Classic', 'workflowIntegrated': 'Integrated', 'cacheNames': 'Cache Names', 'cacheNamesSubtitle': 'When a recording is named in the Integrated workflow, cache the name and location so that future recordings made within ~100m default to it.', 'cannotChangeInStudy': 'You cannot change workflow settings whilst in a Study.'};
  565203:         r1[18] = r3;
  565204:         r3 = {'humanReadable': 'Human Readable', 'humanReadableSubtitle': 'Epoch nanosecond and seconds elapsed are always logged. Additionally log timestamps in human readable format.', 'humanReadableSubscription': 'You need a paid subscription to enable human readable timestamps. Alternatively, you can parse the epoch timestamps in post-processing yourself.', 'timestampFormat': 'Timestamp Format', 'timestampFormatSubtitle': 'Whether the timestamp column should be in local time or UTC.'};
  565205:         r1[19] = r3;
  565206:         r3 = {'infoText': 'Choose how timestamps are generated for measurements.', 'deviceClockSubtitle': 'Use the device clock for timestamps. May drift over time or vary between devices.', 'networkTimeProtocolSubtitle': 'Synchronise timestamps to a Network Time Protocol (NTP) server. Useful for aligning measurements across devices.', 'ntpSubscription': 'You need a paid subscription to enable NTP Time synchronisation.'};
  565207:         r1[20] = r3;
  565208:         r3 = {'checkpoint': 'Enable Checkpoint', 'checkpointSubtitle': 'Recordings will be automatically chunked at the specified interval, with no interruption.', 'interval': 'Interval', 'hour': '1 hour', 'hours': '{{value}} hours', 'backupCallout': 'Use together with Backup to chunk and upload long recordings automatically, with no manual steps.', 'mode': 'Timing', 'modeRelative': 'Relative', 'modeTimeOfDay': 'Time of Day', 'modeSubtitle': "In Relative, the interval counts from the moment the recording starts. In Time of Day, the interval counts from midnight in this device's local time.", 'scheduleDay': 'At Midnight', 'scheduleHalfDay': 'At Midnight and Noon', 'scheduleHour': 'On the Hour', 'scheduleEvery': 'Every {{value}} Hours Starting at Midnight'};
  565209:         r1[21] = r3;
  565210:         r3 = {'startStopTone': 'Start & Stop Tone', 'startStopToneSubtitle': 'Plays a chime when recording starts and stops.', 'previewStart': 'Recording Start', 'previewStop': 'Recording End', 'intervalTone': 'Interval Reminder', 'intervalToneSubtitle': 'Plays a periodic tone during recording as a reminder. May interfere with the Microphone sensor.', 'toneType': 'Tone Type', 'preview': 'Preview Tone', 'sec': '{{value}}s', 'min': '{{value}}m', 'custom': 'Custom', 'change': 'Change', 'everySeconds': 'Every {{value}} seconds', 'everyMinutes': 'Every {{value}} minutes', 'intervalPromptTitle': 'Interval (seconds)', 'intervalPromptMessage': 'Enter an interval between 1 and 86,400 seconds (24 hours).', 'invalidInterval': 'Invalid Interval', 'invalidIntervalMessage': 'Please enter a whole number between 1 and 86,400.'};
  565211:         r1[22] = r3;
  565212:         r3 = {'uncalibratedValues': 'Uncalibrated Values', 'uncalibratedValuesSubtitle': 'Choose which accelerometer, gyroscope and magnetometer streams are saved. Uncalibrated logs raw values for low-level post-processing or custom fusion. Other sensors and fused streams like orientation and gravity are unaffected.', 'calibratedOnly': 'Calibrated Only', 'both': 'Both', 'uncalibratedOnly': 'Uncalibrated Only', 'uncalibratedOnlyWarning': 'Calibrated streams are not saved. Most tools expect these files.', 'uncalibratedUnavailableWarning': 'This device has no uncalibrated accelerometer, so no accelerometer data will be recorded at all. Choose Both or Calibrated Only.', 'additionalLocationData': 'Additional Location Data', 'additionalLocationDataSubtitle': 'By default, only fused location is logged. Log additional measurements from GPS-only and from network-only.', 'learnMoreLocation': 'Learn More About Location Data', 'additionalOrientationData': 'Additional Orientation Data', 'additionalOrientationDataSubtitle': 'When enabled, the following orientation sensors are recorded:', 'learnMoreOrientation': 'Learn More About Orientation Data'};
  565213:         r1[23] = r3;
END SOURCE EXCERPT

### Match 2 (source line 565464)

SOURCE EXCERPT
  565459:         r2[14] = r1;
  565460:         r1 = {'sectionCustomise': 'Personalizar', 'sectionUpgrades': 'Mejoras', 'sectionResources': 'Recursos', 'sectionReferences': 'Referencias', 'sectionSupport': 'Soporte', 'sectionInfo': 'Info', 'theme': 'Tema', 'colours': 'Colores', 'subscribe': 'Suscripción', 'subscribeSubtext': 'Funciones premium', 'cloud': 'Sensor Logger Cloud', 'cloudSubtext': 'Para Estudios, Historias y Respaldo', 'appIcon': 'Icono de la app', 'appIconSubtext': 'Cambiar el Icono', 'helpMe': 'Ayuda', 'helpSubtext': 'Documentación útil', 'feedback': 'Comentarios', 'feedbackSubtext': 'Ayuda a mejorar Sensor Logger', 'resources': 'Recursos', 'resourcesSubtext': 'Tutoriales y código', 'whatsNew': 'Novedades', 'whatsNewSubtext': 'Notas de la versión', 'privacy': 'Privacidad', 'privacySubtext': 'tldr: Tus datos son privados', 'terms': 'Términos del Servicio', 'termsSubtext': 'tldr: La letra pequeña', 'aboutItem': 'Acerca de', 'aboutSubtext': 'Sitio web de Sensor Logger', 'loggerLabsSubtext': 'Explora otras apps', 'unitReference': 'Referencia de Unidades', 'unitSubtext': 'Guía de unidades', 'coordinateReference': 'Referencia de Coordenadas', 'coordinateSubtext': 'Guía de ejes', 'samplingReference': 'Referencia de Muestreo', 'samplingSubtext': 'Guía de frecuencias', 'deepLinksReference': 'Referencia de vínculos directos', 'deepLinksSubtextIos': 'Automatiza con iOS Shortcuts', 'deepLinksSubtextAndroid': 'Para automatización fácil', 'skills': 'Skills', 'skillsSubtext': 'Para agentes de IA y de programación', 'sandboxSubtext': 'Minijuegos y experimentos', 'zooSubtext': 'Algoritmos de código abierto', 'emailSupport': 'Soporte por Email', 'emailSubtext': 'Para usuarios Pro y Ultimate', 'versionBuild': 'Versión %{version} Build %{build}', 'update': 'Actualizar', 'moreInspiration': 'Más Inspiración', 'physicist': 'Físico', 'reservedColours': 'Colores Reservados', 'reservedColoursMessage': 'Este color está reservado para suscriptores. Suscríbete a Sensor Logger para desbloquearlo.', 'language': 'Idioma', 'languageSubtext': 'Cambiar el idioma', 'healthCheck': 'Chequeo de salud', 'healthCheckSubtext': 'Diagnosticar problemas de grabación'};
  565461:         r2[15] = r1;
  565462:         r1 = {'waitingForData': 'Esperando Datos', 'waitingForDataSubtitle': 'Esperando valores de los sensores.', 'noPlottableData': 'Sin Datos Graficables', 'noPlottableDataSubtitle': 'Estos datos Bluetooth no contienen campos graficables.', 'selectData': 'Seleccionar Datos', 'samples': 'Muestras', 'connectingDevice': 'Conectando al dispositivo para datos adicionales.', 'totalAccelerationWarning': 'Sensor Logger muestra aceleración total (incluida gravedad) ya que tu dispositivo carece de sensores para aceleración sin gravedad.', 'compassCalibrationWarning': "'Calibración de Brújula' y 'Calibración de Movimiento y Distancia' deben estar habilitadas en Ajustes > Privacidad > Servicios de Ubicación > Servicios del Sistema, sino se reportarán como 0 o los archivos estarán vacíos.", 'latestReadings': 'Últimas Lecturas', 'waitingForSensor': 'Esperando datos del sensor...', 'liveReadings': 'Lecturas en vivo de este sensor.', 'decodedData': 'Datos Decodificados', 'waitingForAdditional': 'Esperando datos adicionales...', 'decodedInfo': 'Información decodificada. Toca para copiar.', 'deviceInformation': 'Información del Dispositivo', 'deviceInformationDescription': 'Leída desde el dispositivo conectado.', 'sensorInformation': 'Info del Sensor', 'sensorInfoDescription': 'El fabricante proporcionó esta información. Toca para copiar.', 'bluetoothResources': 'Recursos Bluetooth', 'analysisResources': 'Recursos de Análisis', 'cameraPermission': 'Esperando cámara. Verifica los permisos de Sensor Logger en Ajustes si persiste.', 'instantaneous': 'Instantáneo', 'rollingAverage': 'Promedio Móvil', 'description': 'Descripción', 'importantNotes': 'Notas Importantes', 'watchConnectionReliability': '¿Cómo mejorar la confiabilidad de conexión del reloj?', 'sampling': 'Muestreo', 'settingShortcuts': 'Atajos de Configuración', 'units': 'Unidades', 'viewUnitReference': 'Ver Referencia de Unidades', 'viewCoordinateReference': 'Ver Referencia de Coordenadas', 'standardisationEnabled': 'La estandarización de unidades y coordenadas está activada. Toca para aprender.'};
  565463:         r2[16] = r1;
  565464:         r1 = {'startRecording': 'Iniciar Grabación', 'end': 'Fin', 'endRecording': 'Fin grabación', 'paused': 'Pausado', 'seconds': 'segundos', 'note': 'Nota:', 'httpPush': 'HTTP Push', 'httpPushDataDropped': 'HTTP Push: Datos descartados', 'skipWriting': 'Solo Transmitir, Sin Grabación Local', 'mqtt': 'MQTT', 'mqttPush': 'MQTT Push', 'mqttPushDataDropped': 'MQTT Push: Datos descartados', 'pushInterruptionNotificationBody': 'Los datos no están llegando. Revisa tu conexión y tu servidor.', 'mqttSubscribe': 'MQTT Subscribe', 'meshtasticPush': 'Meshtastic Push', 'meshtasticPushLastSent': 'Meshtastic Push (último envío %{time})', 'coordinatesCloaked': 'Coordenadas ocultas', 'checkpointEnabledHour': 'Checkpoint activado cada hora', 'checkpointEnabledHours': 'Checkpoint activado cada %{value} horas', 'checkpointEnabledSchedule': 'Checkpoint activado: %{value}', 'ntpEnabled': 'NTP activado', 'locationPrewarming': 'Precalentamiento de Location (Esperando)', 'locationPrewarmingAccuracy': 'Precalentamiento de Location (±%{accuracy} m)', 'oneRuleEnabled': '1 regla activada', 'nRulesEnabled': '%{count} reglas activadas', 'endRecordingConfirm': '¿Finalizar esta sesión de grabación?', 'continueRecording': 'Continuar Grabando', 'recordingTapToWake': 'Grabando (toca para activar)', 'endNow': 'Finalizar Ahora', 'renameRecording': 'Renombrar Grabación', 'saveAndExport': 'Guardar y Exportar', 'annotations': 'Anotaciones', 'annotationPanelHint': 'Toca un ajuste predefinido para registrar una anotación con marca de tiempo, o ingresa una personalizada.', 'annotationPanelCustomiseHint': 'Personaliza los ajustes predefinidos en la configuración.', 'custom': 'Introducir', 'addCustomAnnotation': 'Agregar Anotación', 'addAnnotationMessage': 'Registra un comentario en la marca de tiempo %{time} con duración de pulsación de %{duration}ms. Deja vacío para solo marcar la hora.', 'problematicPermission': 'Permiso Problemático', 'locationPermissionMessage': 'El acceso a ubicación debe configurarse en Siempre para mediciones continuas en segundo plano, o al menos Durante el Uso para grabación en primer plano.', 'sensorPermissionMessage': 'Habilita el permiso para este sensor en Ajustes.', 'orientationOffset': 'Compensación de Orientación', 'orientationOffsetMessage': 'Establece los valores de ángulo a cero para calibración o montaje. Tiene efecto al tocar Establecer Cero y dura hasta el final de esta sesión. No afecta otros sensores ni lecturas previas.', 'setZero': 'Establecer Cero', 'cameraControls': 'Controles de Cámara', 'cameraControlsLarge': 'Toca en cualquier lugar para enfocar, pellizca para zoom. Usa el control de exposición para ajustar el brillo.', 'cameraControlsSmall': 'Toca en cualquier lugar para enfocar, pellizca para zoom. Expande la cámara para ver controles de exposición.', 'tapToExpand': 'Toca para expandir', 'keepAwakeAlert': 'Mantener activo', 'keepAwakeAlertMessage': 'Este sensor puede no funcionar de manera confiable cuando la pantalla está apagada. ¿Desea mantener la pantalla encendida durante la grabación? Siempre puede cambiar esto más tarde en Configuración.', 'keepAwakeNo': 'No, gracias', 'keepAwakeYes': 'Mantener pantalla y atenuar', 'serverError': 'Error del Servidor', 'serverErrorMessage': 'El servidor HTTP Push respondió con error: %{message}.', 'serverErrorCode': 'El servidor HTTP Push respondió con código 499 indicando un error del servidor', 'maxRecordingsReached': 'Límite de Grabaciones Alcanzado', 'maxRecordingsMessage': 'Sensor Logger es gratis hasta 10 grabaciones locales. Para continuar gratis, exporta y elimina grabaciones existentes. O actualiza a una suscripción paga para grabaciones ilimitadas.', 'noSensorsEnabled': 'Sin Sensores Habilitados', 'noSensorsMessage': 'No hay sensores activados para esta grabación. Activa los sensores de los que deseas registrar datos.', 'watchDisconnected': 'Reloj Desconectado', 'watchDisconnectedMessage': 'Las mediciones del reloj no se grabarán hasta que se abra la app del reloj.', 'batteryLevelLow': 'Batería Baja', 'batteryLevelMessage': 'La batería está al %{level}%. Sensor Logger puede consumir mucha energía durante la grabación.', 'lowStorageSpace': 'Poco Espacio', 'lowStorageMessage': 'Este dispositivo tiene poco espacio de almacenamiento, considera liberar espacio.', 'notConnectedInternet': 'Sin Conexión a Internet', 'notConnectedMessage': 'Esta grabación solo se guardará localmente. Para contribuir al estudio, súbela más tarde desde la página de Grabaciones.', 'uploadRecording': 'Subir Grabación', 'uploadToCloud': 'Sube la grabación a Sensor Logger Cloud para que el investigador la descargue más tarde.', 'uploadToBucket': 'Sube la grabación al almacenamiento configurado por el investigador.', 'uploadNow': 'Subir Ahora', 'uploadAndDelete': 'Subir y Eliminar', 'uploadAndDeleteMessage': 'Esta grabación se eliminará de su dispositivo después de subirse correctamente.', 'uploadInstructions': 'Instrucciones de Subida', 'uploadInstructionsDefault': 'El investigador no proporcionó instrucciones de subida. Puedes contactarlo para más información.', 'unknownDelivery': 'Mecanismo Desconocido', 'unknownDeliveryMessage': 'El investigador especificó un mecanismo de entrega desconocido. Contacta al investigador para más información.', 'mqttError': 'Error MQTT', 'mqttErrorMessage': 'Ocurrió un error al configurar el cliente MQTT: %{error}', 'installWatchApp': 'Instalar App Reloj', 'installWearOSApp': 'Instalar WearOS', 'watchConnected': 'Reloj Conectado', 'clear': 'Limpiar', 'scanning': 'Escaneando', 'scan': 'Escanear', 'potentialConfigIssues': 'Posibles problemas de configuración', 'tapToScanDevices': 'Toca para buscar dispositivos individuales', 'sensorEnabled': 'Habilitado', 'sensorDisabled': 'Deshabilitado', 'offRoute': 'Fuera de ruta', 'allBluetoothSensors': 'Todos los sensores Bluetooth', 'bluetoothUpgradeMessage': 'Actualiza para desbloquear la grabación de todos los sensores Bluetooth a la vez, o escanea y habilita sensores individuales gratis.', 'recoveredStudyTitle': 'Grabación recuperada', 'recoveredStudyMessage': 'Hemos encontrado una grabación de su última sesión de Estudio.', 'hintBar': null, 'sectionTitles': null};
  565465:         r3 = {'studyActive': 'Estudio activo', 'studyActiveMessage': 'Participando en "%{studyName}". La configuración está prescrita. Toca para más.', 'studySettingsLocked': 'La configuración aquí está prescrita por el investigador. Abandona el estudio para cambiarla.', 'exporting': 'Exportando grabación...', 'uploading': 'Subiendo grabación: %{progress}%', 'keepAppOpen': 'Mantén la aplicación abierta hasta que se complete la carga.'};
  565466:         r1[93] = r3;
  565467:         r3 = {'inertialSensors': 'Sensores inerciales', 'nonInertialSensors': 'Sensores no inerciales', 'vision': 'Visión', 'watch': 'Reloj', 'otherSensors': 'Otros sensores', 'deviceProperties': 'Propiedades del dispositivo', 'bluetoothBeacons': 'Balizas Bluetooth'};
  565468:         r1[94] = r3;
  565469:         r2[17] = r1;
  565470:         r1 = {'language': 'Idioma', 'troubleshooting': 'Para solucionar problemas, toca para visitar tszheichoi.com/sensorloggerhelp', 'resetToDefaults': 'Restablecer', 'restoreSettingsTitle': 'Restaurar ajustes predeterminados', 'restoreSettingsMessage': '¿Está seguro de que desea restaurar todos los ajustes a sus valores predeterminados? Los datos recopilados no se verán afectados.', 'restore': 'Restaurar', 'sendPhotos': 'Enviar imágenes', 'sendPhotosSubtitle': 'Incluir imágenes en los datos cuando la cámara está activada. Imágenes codificadas en cadena base64 de los bytes JPEG. El modo de vídeo no es compatible.', 'streamDescription': 'Durante la grabación, los datos se transmiten a Sensor Logger Cloud, donde puedes verlos en directo en Mission Control y descargarlos como archivos zip por horas, durante y después de la grabación.', 'streamEnableSubtitle': 'Cada grabación recibe un enlace privado a su Stream. Cualquiera con el enlace puede verlo, y cuenta para tu almacenamiento en la nube.', 'streamSendImagesSubtitle': 'Incluye imágenes en el Stream cuando la cámara está activada. El modo de vídeo no es compatible.', 'manageStreamsDescription': 'Abre los detalles de una grabación para ver, compartir o eliminar su Stream. Para ver todos tus Streams, incluidos los de grabaciones eliminadas de este dispositivo, verifica un correo electrónico en Sensor Logger Cloud y luego visita sensorlogger.app/account con ese correo.', 'stream': null, 'skipWritingTitle': 'No guardar localmente', 'skipWritingSubtitle': 'No guardar datos en el dispositivo para ahorrar espacio y solo transmitir al servidor. Los datos se perderán si la transferencia falla.', 'paid': 'Pago', 'sectionTitle': null, 'recordingMechanism': null, 'workflow': null, 'timestamps': null, 'clock': null, 'checkpoint': null, 'audioIndicator': null, 'additionalData': null, 'watch': null, 'camera': null, 'microphone': null, 'location': null, 'bluetooth': null, 'export': null, 'annotationPresets': null, 'samplingFrequencies': null, 'standardisation': null, 'sensorFusion': null, 'orderSensors': null, 'samplingReference': null, 'subscribersOnly': 'Esta función solo está disponible para suscriptores.', 'pushInterruptions': null};
  565471:         r3 = {'enable': 'Activar Stream', 'storageExplanation': 'Los Streams guardados cuentan para tu almacenamiento en la nube.', 'tipAccess': 'Mira en directo en línea en Mission Control. Descarga los archivos por hora o accede a todo con una API.', 'tipPrivacy': 'Los Streams son privados, pero cualquiera con el enlace puede verlos, durante y después. Restablece el enlace para revocar el acceso.', 'tipStorage': 'Si tu almacenamiento en la nube se llena, la transmisión se detiene, pero tu grabación continúa.', 'tipConnection': 'Si se pierde la conexión, se guardan unos minutos de datos y se envían cuando vuelve. La copia local siempre está completa.', 'learnMore': 'Más información sobre Streams'};
  565472:         r1[12] = r3;
  565473:         r3 = {'recordingMechanism': 'Mecanismo de Grabación', 'recordingWorkflow': 'Flujo de Grabación', 'timestamps': 'Tiempo', 'clock': 'Reloj', 'microphone': 'Micrófono', 'location': 'Ubicación', 'bluetooth': 'Bluetooth', 'customDecoders': 'Decodificadores personalizados', 'additionalData': 'Datos Adicionales', 'camera': 'Cámara', 'watch': 'Apple Watch', 'checkpoint': 'Checkpoint', 'standardisation': 'Estandarización', 'httpPush': 'Envío HTTP', 'mqttPublishing': 'Publicación MQTT', 'mqttSubscription': 'Suscripción MQTT', 'pushInterruptions': 'Interrupciones', 'meshtastic': 'Meshtastic', 'samplingFrequencies': 'Frec. de Muestreo', 'samplingReference': 'Ref. de Muestreo', 'sensorSections': 'Sensores', 'annotationPresets': 'Anotaciones', 'exportShareRestore': 'Exportar y Restaurar', 'deviceSettings': 'Dispositivo', 'language': 'Idioma', 'manageStreams': 'Gestionar Streams', 'streamTips': 'Consejos de Stream', 'audioIndicator': 'Indicador de Audio'};
  565474:         r1[16] = r3;
  565475:         r3 = {'confirmBeforeEnding': 'Confirmar Antes', 'confirmBeforeEndingSubtitle': 'Muestra un diálogo al tocar "Finalizar" para evitar entradas accidentales.', 'smartName': 'Nombre Inteligente', 'smartNameSubtitle': 'Nombra grabaciones automáticamente según ubicación si el sensor está activo.', 'keepAwake': 'Mantener Activo', 'keepAwakeSubtitle': 'Mantiene la pantalla encendida. Útil para cámara y Bluetooth que pueden no funcionar en segundo plano.', 'keepAwakeOff': 'Apagado', 'keepAwakeOn': 'Encendido', 'keepAwakeOnDim': 'Encendido y Atenuado', 'keepAwakeOnBlack': 'Encendido y Negro', 'proximityLock': 'Bloqueo por Proximidad', 'proximityLockSubtitle': 'Apaga la pantalla durante grabación cuando se activa el sensor de proximidad. Evita entradas accidentales.', 'inlinePreview': 'Vista en Vivo', 'inlinePreviewSubtitle': 'Muestra datos en tiempo real. Puede afectar rendimiento en dispositivos limitados.', 'liveActivity': 'Actividad en vivo', 'liveActivitySubtitle': 'Muestra el temporizador de grabación en la pantalla de bloqueo y la Dynamic Island, con botones para anotar o detener. Los botones abren la app.', 'inlinePreviewHistory': 'Historial de Vista Previa', 'inlinePreviewHistorySubtitle': 'Controla cuántos datos se muestran en la vista previa en línea. Un historial más largo puede reducir el rendimiento.', 'inlinePreviewHistory50': 'Corto', 'inlinePreviewHistory100': 'Medio', 'inlinePreviewHistory200': 'Largo', 'startRecordingOnBoot': 'Iniciar al Arrancar', 'startRecordingOnBootSubtitle': 'Inicia grabación al arrancar el dispositivo. Útil para recopilación prolongada.', 'extraPermissionRequired': 'Permiso Extra Requerido', 'extraPermissionMessage': "Para iniciar al arrancar, debe concederse el permiso 'Aparecer encima'. Concédelo en la siguiente pantalla."};
  565476:         r1[17] = r3;
  565477:         r3 = {'workflow': 'Flujo de Trabajo', 'workflowSubtitle': 'En modo clásico, datos se guardan en segundo plano. En modo integrado, se te pedirá renombrar y exportar. Los datos siempre se guardan.', 'workflowClassic': 'Clásico', 'workflowIntegrated': 'Integrado', 'cacheNames': 'Guardar Nombres', 'cacheNamesSubtitle': 'Guarda el nombre y ubicación en modo integrado para futuras grabaciones en ~100m.', 'cannotChangeInStudy': 'No puedes cambiar la configuración del flujo de trabajo mientras estás en un estudio.'};
  565478:         r1[18] = r3;
  565479:         r3 = {'humanReadable': 'Legible', 'humanReadableSubtitle': 'Los nanosegundos de época y los segundos transcurridos siempre se registran. Registrar además marcas de tiempo en formato legible.', 'humanReadableSubscription': 'Necesita una suscripción de pago para habilitar las marcas de tiempo legibles. Alternativamente, puede analizar las marcas de tiempo de época en el posprocesamiento por su cuenta.', 'timestampFormat': 'Formato de marca de tiempo', 'timestampFormatSubtitle': 'Si la columna de marca de tiempo debe estar en hora local o UTC.'};
  565480:         r1[19] = r3;
  565481:         r3 = {'infoText': 'Elija cómo se generan las marcas de tiempo para las mediciones.', 'deviceClockSubtitle': 'Usar el reloj del dispositivo para las marcas de tiempo. Puede desviarse con el tiempo o variar entre dispositivos.', 'networkTimeProtocolSubtitle': 'Sincronizar las marcas de tiempo con un servidor Network Time Protocol (NTP). Útil para alinear mediciones entre dispositivos.', 'ntpSubscription': 'Necesita una suscripción de pago para habilitar la sincronización de tiempo NTP.'};
  565482:         r1[20] = r3;
  565483:         r3 = {'checkpoint': 'Activar Checkpoint', 'checkpointSubtitle': 'Las grabaciones se dividirán automáticamente en el intervalo especificado, sin interrupción.', 'interval': 'Intervalo', 'hour': '1 hora', 'hours': '{{value}} horas', 'backupCallout': 'Úsalo junto con Respaldo para dividir y subir grabaciones largas automáticamente, sin pasos manuales.', 'mode': 'Momento', 'modeRelative': 'Relativo', 'modeTimeOfDay': 'Hora del día', 'modeSubtitle': 'En Relativo, el intervalo se cuenta desde que empieza la grabación. En Hora del día, el intervalo se cuenta desde la medianoche en la hora local de este dispositivo.', 'scheduleDay': 'a medianoche', 'scheduleHalfDay': 'a medianoche y al mediodía', 'scheduleHour': 'cada hora en punto', 'scheduleEvery': 'cada {{value}} horas a partir de la medianoche'};
  565484:         r1[21] = r3;
  565485:         r3 = {'startStopTone': 'Tono de Inicio y Parada', 'startStopToneSubtitle': 'Reproduce un sonido cuando la grabación comienza y se detiene.', 'previewStart': 'Inicio de Grabación', 'previewStop': 'Fin de Grabación', 'intervalTone': 'Recordatorio de Intervalo', 'intervalToneSubtitle': 'Reproduce un tono periódico durante la grabación como recordatorio. Puede interferir con el sensor de micrófono.', 'toneType': 'Tipo de Tono', 'preview': 'Vista Previa del Tono', 'sec': '{{value}}s', 'min': '{{value}}m', 'custom': 'Personalizado', 'change': 'Cambiar', 'everySeconds': 'Cada {{value}} segundos', 'everyMinutes': 'Cada {{value}} minutos', 'intervalPromptTitle': 'Intervalo (segundos)', 'intervalPromptMessage': 'Ingrese un intervalo entre 1 y 86.400 segundos (24 horas).', 'invalidInterval': 'Intervalo Inválido', 'invalidIntervalMessage': 'Ingrese un número entero entre 1 y 86.400.'};
  565486:         r1[22] = r3;
  565487:         r3 = {'uncalibratedValues': 'Valores Sin Calibrar', 'uncalibratedValuesSubtitle': 'Elige qué flujos del acelerómetro, giroscopio y magnetómetro se guardan. Sin Calibrar registra valores brutos para post-procesamiento de bajo nivel o fusión personalizada. Los demás sensores y los flujos fusionados como orientación y gravedad no se ven afectados.', 'calibratedOnly': 'Solo Calibrado', 'both': 'Ambos', 'uncalibratedOnly': 'Solo Sin Calibrar', 'uncalibratedOnlyWarning': 'Los flujos calibrados no se guardan. La mayoría de las herramientas esperan estos archivos.', 'uncalibratedUnavailableWarning': 'Este dispositivo no tiene acelerómetro sin calibrar, por lo que no se registrará ningún dato de acelerómetro. Elige Ambos o Solo Calibrado.', 'additionalLocationData': 'Datos Adicionales de Ubicación', 'additionalLocationDataSubtitle': 'Por defecto, solo se registra ubicación fusionada. Registra mediciones adicionales de GPS y red.', 'learnMoreLocation': 'Más Sobre Datos de Ubicación', 'additionalOrientationData': 'Datos Adicionales de Orientación', 'additionalOrientationDataSubtitle': 'Cuando está activado, se registran los siguientes sensores de orientación:', 'learnMoreOrientation': 'Más Sobre Datos de Orientación'};
  565488:         r1[23] = r3;
END SOURCE EXCERPT

### Match 3 (source line 565743)

SOURCE EXCERPT
  565738:         r2[15] = r1;
  565739:         r1 = {'waitingForData': '等待数据', 'waitingForDataSubtitle': '等待传感器报告数值。', 'noPlottableData': '无可绘制数据', 'noPlottableDataSubtitle': '此蓝牙数据不包含任何可绘制字段。', 'selectData': '选择数据', 'samples': '样本', 'connectingDevice': '正在连接设备以获取额外数据。', 'totalAccelerationWarning': 'Sensor Logger显示总加速度（包括重力），因为您的设备缺少记录不含重力加速度的传感器。', 'compassCalibrationWarning': '需要在"设置">"隐私与安全">"定位服务">"系统服务"中启用"指南针校准"和"运动校准与距离"，否则数据将报告为0或文件将为空。', 'latestReadings': '最新读数', 'waitingForSensor': '等待传感器数据...', 'liveReadings': '此传感器的实时读数。', 'decodedData': '解码数据', 'waitingForAdditional': '等待额外数据...', 'decodedInfo': '已解码信息。点击复制。', 'deviceInformation': '设备信息', 'deviceInformationDescription': '从已连接的设备读取。', 'sensorInformation': '传感器信息', 'sensorInfoDescription': '设备制造商提供的传感器信息。点击复制。', 'bluetoothResources': '蓝牙资源', 'analysisResources': '分析资源', 'cameraPermission': '等待相机。如果问题持续，请在设置中检查 Sensor Logger 的相机权限。', 'instantaneous': '瞬时', 'rollingAverage': '滚动平均', 'description': '描述', 'importantNotes': '重要说明', 'watchConnectionReliability': '如何提高手表连接可靠性？', 'sampling': '采样', 'settingShortcuts': '设置快捷方式', 'units': '单位', 'viewUnitReference': '查看单位参考', 'viewCoordinateReference': '查看坐标参考', 'standardisationEnabled': '单位和坐标标准化已启用。点击了解。'};
  565740:         r2[16] = r1;
  565741:         r1 = {'annotationHint': '要在记录过程中添加注释，请点击日志屏幕上的铅笔图标。按住可控制持续时间。', 'loadingData': '正在加载 %{progress}%', 'samplingThinned': '显示全部数据。抽样 1:%{stride}。', 'samplingCutOff': '显示数据的前 %{percent}%。', 'samplingCutOffThinned': '显示数据的前 %{percent}%。抽样 1:%{stride}。', 'samplingInfoTitle': '抽样数据', 'samplingInfo': '为保持绘图流畅，图表每 %{stride} 个样本显示 1 个。导出记录即可获取全部样本。', 'samplingLoadAll': '点击加载全部。', 'samplingMetricsFootnote': '这些指标基于所显示的样本计算。', 'exportPlot': '导出图表', 'secondsElapsed': '经过秒数', 'buildDashboard': '构建故事', 'stopPlaying': '停止播放', 'startPlaying': '开始播放', 'noImages': '无图片', 'noImagesSubtitle': '此次记录期间未拍摄任何图片。要拍摄图片，相机取景框必须在屏幕上可见且手机屏幕必须开启。', 'tapToExpand': '点击图片展开', 'showingFiles': '显示 %{count} 个文件', 'imageN': '图片 %{n}', 'noData': '无数据', 'noMqttData': '此次记录期间未收到 MQTT 消息，可能是因为未发送消息或无法连接到代理。', 'noSensorData': '此传感器未报告任何数据。可能是因为缺少传感器权限或采样频率过低。', 'noSensorDataExtended': '此传感器未报告任何数据。可能是因为缺少权限、采样频率过低或此设备不支持该传感器。', 'noAnnotation': '无注释', 'nothingTriggered': '未触发规则或已禁用日志', 'nothingTriggeredSubtitle': '此次记录期间未触发任何规则。规则在每个新数据点上评估，且至少每分钟评估一次。您可能也已禁用规则日志，请查看规则引擎的高级设置。', 'showingUpTo100': '最多显示 100 个项目，请导出查看全部。', 'copied': '已复制', 'noPlottableData': '无可绘制数据', 'noPlottableDataSubtitle': '此蓝牙数据不包含任何可绘制字段。', 'variableFormatTitle': '可变格式数据', 'variableFormatSubtitle': '此传感器报告的可变字段无法绘制。请导出为 JSON 以查看数据。', 'selectData': '选择数据', 'displayInDegrees': '以角度显示', 'proportionalScale': '等比例缩放', 'location': '位置', 'noLocation': '此次记录期间未收到位置数据。', 'neverOnRoute': '从未在路线上', 'neverOnRouteSubtitle': '此记录中没有任何定位点位于路线的最大偏移范围内。', 'loadingMap': '正在加载地图，需要网络连接。', 'reverseGeocoding': '反向地理编码', 'reverseGeocodingNotReady': '尚未准备好，需要网络连接。', 'reverseGeocodingFootnote': '反向地理编码基于记录的第一个坐标。', 'noComment': '无备注', 'maxRate': '最高速率', 'rulesHint': '每次触发规则时都会记录在此。规则在每个新数据点上评估，且至少每分钟评估一次。', 'bluetoothSensorsFootnote': '%{count} 个蓝牙传感器。如果已启用的传感器未出现在此处，可能是在记录期间未进行广播。', 'mapStandard': '标准', 'mapHybrid': '混合', 'mapSatellite': '卫星', 'mapTerrain': '地形', 'mapMuted': '柔和', 'speed': '速度', 'altitude': '海拔', 'map': '地图', 'coords': '坐标', 'address': '地址', 'linearReferencing': '线性参照', 'route': '路线', 'wkbrewEncoding': '正在生成链接', 'wkbrewEncodingNotReady': '正在编码轨迹，可能需要片刻。', 'wkbrewExplanation': 'WKBrew 是一款免费的几何数据查看、分享和转换工具。下方链接将本次记录的 GPS 轨迹完整编码在 URL 中，不会在其他任何地方存储数据。在任意浏览器中打开即可查看轨迹，或将其转换为 GeoJSON、WKT 等格式。', 'wkbrewCopyLink': '复制链接', 'wkbrewOpen': '打开', 'wkbrewSimplified': '为符合 WKBrew 的 URL 长度限制，该链接编码了简化后的轨迹，包含 %{total} 个记录点中的 %{used} 个。', 'wkbrewSampledFootnote': '该链接编码的是抽样后的轨迹，而非每个记录点。', 'summary': '摘要'};
  565742:         r2[17] = r1;
  565743:         r1 = {'startRecording': '开始记录', 'end': '结束', 'endRecording': '结束记录', 'paused': '已暂停', 'seconds': '秒', 'note': '注意：', 'httpPush': 'HTTP 推送', 'httpPushDataDropped': 'HTTP 推送：数据已丢弃', 'skipWriting': '仅串流，不在本地保存记录', 'mqtt': 'MQTT', 'mqttPush': 'MQTT 推送', 'mqttPushDataDropped': 'MQTT 推送：数据已丢弃', 'pushInterruptionNotificationBody': '数据未能送达。请检查你的网络连接和服务器。', 'mqttSubscribe': 'MQTT 订阅', 'meshtasticPush': 'Meshtastic 推送', 'meshtasticPushLastSent': 'Meshtastic 推送（上次发送 %{time}）', 'coordinatesCloaked': '坐标已隐藏', 'checkpointEnabledHour': '检查点已启用（每小时）', 'checkpointEnabledHours': '检查点已启用（每%{value}小时）', 'checkpointEnabledSchedule': '检查点已启用（%{value}触发）', 'ntpEnabled': 'NTP 已启用', 'locationPrewarming': 'Location 预热（等待中）', 'locationPrewarmingAccuracy': 'Location 预热 (±%{accuracy} m)', 'oneRuleEnabled': '1 条规则已启用', 'nRulesEnabled': '%{count} 条规则已启用', 'endRecordingConfirm': '确定要结束此记录吗？', 'continueRecording': '继续记录', 'recordingTapToWake': '记录中（点击唤醒）', 'endNow': '立即结束', 'renameRecording': '重新命名数据记录', 'saveAndExport': '保存并导出', 'annotations': '注释', 'annotationPanelHint': '点击预设以记录带有时间戳的注释，或输入自定义注释。', 'annotationPanelCustomiseHint': '在设置中自定义预设。', 'custom': '输入', 'addCustomAnnotation': '添加自定义注释', 'addAnnotationMessage': '在时间戳 %{time} 处记录注释，按压时长 %{duration}毫秒。留空仅标记时间戳。', 'problematicPermission': '权限问题', 'locationPermissionMessage': '位置访问应设置为"始终"以进行持续后台测量，或至少"使用期间"以进行前台记录。', 'sensorPermissionMessage': '请在设置应用中启用此传感器的权限。', 'orientationOffset': '方向偏移', 'orientationOffsetMessage': '将角度值设置为零以进行校准或安装。点击设置零时生效，持续到本次记录结束。不影响其他传感器或之前的方向读数。', 'setZero': '设置零点', 'cameraControls': '相机控制', 'cameraControlsLarge': '点击预览区域对焦，捏合缩放。使用曝光滑块调整亮度。', 'cameraControlsSmall': '点击预览区域对焦，捏合缩放。展开相机查看曝光控制。', 'tapToExpand': '点击展开和控制', 'keepAwakeAlert': '屏幕常亮', 'keepAwakeAlertMessage': '此传感器在屏幕关闭时可能无法正常工作。您是否希望在记录期间保持屏幕常亮？您可以稍后在设置中更改此选项。', 'keepAwakeNo': '不用了', 'keepAwakeYes': '保持屏幕常亮并调暗', 'serverError': '服务器错误', 'serverErrorMessage': 'HTTP推送服务器响应错误消息：%{message}。', 'serverErrorCode': 'HTTP推送服务器响应代码499，表示服务器端错误', 'maxRecordingsReached': '已达存储数据记录数量上限', 'maxRecordingsMessage': 'Sensor Logger免费版最多可存储10个本地数据记录。要继续免费使用，请导出并删除一些现有数据记录。或升级到付费订阅以解锁无限数据记录存储等功能。', 'noSensorsEnabled': '未启用传感器', 'noSensorsMessage': '此数据记录未启用任何传感器。请打开要记录数据的传感器。', 'watchDisconnected': '手表未连接', 'watchDisconnectedMessage': '在打开配套手表应用之前，手表的测量数据不会被记录。', 'batteryLevelLow': '电池电量低', 'batteryLevelMessage': '电池电量为 %{level}%。Sensor Logger在记录期间可能消耗大量电量。', 'lowStorageSpace': '存储空间不足', 'lowStorageMessage': '此设备剩余存储空间有限，建议释放一些空间。', 'notConnectedInternet': '未连接到互联网', 'notConnectedMessage': '此数据记录仅保存在本地。要为研究提供数据，请稍后从数据记录页面上传。', 'uploadRecording': '上传数据记录', 'uploadToCloud': '将数据记录上传到 Sensor Logger Cloud，以便研究人员稍后下载。', 'uploadToBucket': '将数据记录上传到研究人员设置的存储桶。', 'uploadNow': '立即上传', 'uploadAndDelete': '上传并删除', 'uploadAndDeleteMessage': '上传成功后，此数据记录将从您的设备中删除。', 'uploadInstructions': '上传说明', 'uploadInstructionsDefault': '研究人员未提供上传说明。您可以联系研究人员了解更多信息。', 'unknownDelivery': '未知传送机制', 'unknownDeliveryMessage': '研究人员指定了未知的传送机制。您可以联系研究人员了解更多信息。', 'mqttError': 'MQTT错误', 'mqttErrorMessage': '设置MQTT客户端时发生错误：%{error}', 'installWatchApp': '安装手表应用', 'installWearOSApp': '安装WearOS应用', 'watchConnected': '手表已连接', 'clear': '清除', 'scanning': '扫描中', 'scan': '扫描', 'potentialConfigIssues': '潜在的配置问题', 'tapToScanDevices': '点击扫描单个设备', 'sensorEnabled': '已启用', 'sensorDisabled': '已禁用', 'offRoute': '偏离路线', 'allBluetoothSensors': '所有蓝牙传感器', 'bluetoothUpgradeMessage': '升级以解锁同时记录所有蓝牙传感器，或免费扫描并启用单个传感器。', 'recoveredStudyTitle': '已恢复的记录', 'recoveredStudyMessage': '我们发现了您上次研究会话的记录。', 'hintBar': null, 'sectionTitles': null};
  565744:         r3 = {'studyActive': '研究活动中', 'studyActiveMessage': '参与“%{studyName}”。设置已规定。点击了解更多。', 'studySettingsLocked': '此处的配置由研究者指定。退出研究以更改这些设置。', 'exporting': '正在导出记录...', 'uploading': '正在上传记录：%{progress}%', 'keepAppOpen': '保持应用程序打开，直到上传完成。'};
  565745:         r1[93] = r3;
  565746:         r3 = {'inertialSensors': '惯性传感器', 'nonInertialSensors': '非惯性传感器', 'vision': '视觉', 'watch': '手表', 'otherSensors': '其他传感器', 'deviceProperties': '设备属性', 'bluetoothBeacons': '蓝牙设备'};
  565747:         r1[94] = r3;
  565748:         r2[18] = r1;
  565749:         r1 = {'language': '语言', 'troubleshooting': '如需故障排除，点击访问 tszheichoi.com/sensorloggerhelp', 'resetToDefaults': '重置为预设值', 'restoreSettingsTitle': '恢复默认设置', 'restoreSettingsMessage': '确定要将所有设置恢复为默认值吗？已收集的数据不会受到影响。', 'restore': '恢复', 'sendPhotos': '发送图像', 'sendPhotosSubtitle': '启用相机时将图像包含在数据中。图像以 JPEG 字节的 base64 字符串编码。不支持录像模式。', 'streamDescription': '数据记录期间，数据会传输到 Sensor Logger Cloud，您可以在 Mission Control 中实时观看，并在记录期间和结束后以每小时的 zip 文件下载。', 'streamEnableSubtitle': '每条数据记录都会获得一个指向其 Stream 的私密链接。任何拥有该链接的人都可以查看，并且会计入您的云存储空间。', 'streamSendImagesSubtitle': '启用相机时，在 Stream 中包含图像。不支持视频模式。', 'manageStreamsDescription': '打开数据记录详情即可查看、分享或删除其 Stream。如需查看您的所有 Stream（包括已从本设备删除的数据记录的 Stream），请在 Sensor Logger Cloud 中验证一个邮箱，然后使用该邮箱访问 sensorlogger.app/account。', 'stream': null, 'skipWritingTitle': '不保存到本地', 'skipWritingSubtitle': '不将数据保存到设备以节省空间，仅串流至服务器。若传输失败，数据将会丢失。', 'paid': '付费', 'sectionTitle': null, 'recordingMechanism': null, 'workflow': null, 'timestamps': null, 'clock': null, 'checkpoint': null, 'audioIndicator': null, 'additionalData': null, 'watch': null, 'camera': null, 'microphone': null, 'location': null, 'bluetooth': null, 'export': null, 'annotationPresets': null, 'samplingFrequencies': null, 'standardisation': null, 'sensorFusion': null, 'orderSensors': null, 'samplingReference': null, 'subscribersOnly': '此功能仅供订阅用户使用。', 'pushInterruptions': null};
  565750:         r3 = {'enable': '启用 Stream', 'storageExplanation': '已存储的 Stream 会计入您的云存储空间。', 'tipAccess': '在 Mission Control 在线实时观看。下载每小时的文件，或通过 API 访问所有数据。', 'tipPrivacy': 'Stream 是私密的，但任何拥有链接的人都可以在记录期间和之后查看。重置链接即可撤销访问权限。', 'tipStorage': '如果云存储空间已满，流式传输会停止，但您的数据记录会继续。', 'tipConnection': '如果连接中断，几分钟的数据会先缓存，待连接恢复后发送。本地副本始终是完整的。', 'learnMore': '了解有关 Streams 的更多信息'};
  565751:         r1[12] = r3;
  565752:         r3 = {'recordingMechanism': '记录机制', 'recordingWorkflow': '记录工作流', 'timestamps': '时间戳', 'clock': '时钟', 'microphone': '麦克风', 'location': '位置', 'bluetooth': '蓝牙', 'customDecoders': '自定义解码器', 'additionalData': '附加数据', 'camera': '相机', 'watch': 'Apple Watch', 'checkpoint': '检查点', 'standardisation': '标准化', 'httpPush': 'HTTP推送', 'mqttPublishing': 'MQTT发布', 'mqttSubscription': 'MQTT订阅', 'pushInterruptions': '中断', 'meshtastic': 'Meshtastic', 'samplingFrequencies': '采样频率', 'samplingReference': '采样参考', 'sensorSections': '传感器部分', 'annotationPresets': '注释预设', 'exportShareRestore': '导出、分享和恢复', 'deviceSettings': '设备设置', 'language': '语言', 'manageStreams': '管理 Stream', 'streamTips': 'Stream 提示', 'audioIndicator': '音频指示器'};
  565753:         r1[16] = r3;
  565754:         r3 = {'confirmBeforeEnding': '结束前确认', 'confirmBeforeEndingSubtitle': '点击"结束记录"按钮时显示对话框，防止意外操作。', 'smartName': '智能命名', 'smartNameSubtitle': '如果启用位置传感器，根据位置自动命名数据记录。', 'keepAwake': '屏幕常亮', 'keepAwakeSubtitle': '保持屏幕开启，防止设备锁定。对于可能无法在后台工作的相机和蓝牙数据记录很有用。', 'keepAwakeOff': '关闭', 'keepAwakeOn': '开启', 'keepAwakeOnDim': '开启并调暗', 'keepAwakeOnBlack': '开启并全黑', 'proximityLock': '接近锁定', 'proximityLockSubtitle': '记录期间触发接近传感器时关闭屏幕，即使保持唤醒已启用。避免意外操作并节省电量。', 'inlinePreview': '实时预览', 'inlinePreviewSubtitle': '记录期间显示实时传感器数据。可能影响资源有限设备的性能。', 'liveActivity': '实时活动', 'liveActivitySubtitle': '在锁定屏幕和灵动岛显示记录计时器，并提供注释或停止按钮。按钮会打开 App。', 'inlinePreviewHistory': '预览历史', 'inlinePreviewHistorySubtitle': '控制内联预览中显示的数据量。较长的历史记录可能会降低性能。', 'inlinePreviewHistory50': '短', 'inlinePreviewHistory100': '中', 'inlinePreviewHistory200': '长', 'startRecordingOnBoot': '启动时开始记录', 'startRecordingOnBootSubtitle': '设备启动时开始记录。适用于长期数据收集。', 'extraPermissionRequired': '需要额外权限', 'extraPermissionMessage': '要启动时开始记录，必须授予"显示在顶部"权限。请在下一个屏幕上授予权限。'};
  565755:         r1[17] = r3;
  565756:         r3 = {'workflow': '工作流', 'workflowSubtitle': '经典模式下，数据在后台保存。集成模式下，将提示重新命名和导出。数据始终会保存。', 'workflowClassic': '经典', 'workflowIntegrated': '集成', 'cacheNames': '缓存名称', 'cacheNamesSubtitle': '在集成工作流中命名数据记录时，缓存名称和位置，以便在约100米内的未来数据记录预设使用它。', 'cannotChangeInStudy': '在研究中时无法更改工作流设置。'};
  565757:         r1[18] = r3;
  565758:         r3 = {'humanReadable': '易读格式', 'humanReadableSubtitle': '纪元时间（纳秒）和经过秒数始终会被记录。额外以易读格式记录时间戳。', 'humanReadableSubscription': '您需要付费订阅才能启用易读时间戳。或者，您可以自行在后处理中解析纪元时间戳。', 'timestampFormat': '时间戳格式', 'timestampFormatSubtitle': '时间戳列应使用本地时间还是 UTC。'};
  565759:         r1[19] = r3;
  565760:         r3 = {'infoText': '选择如何为测量生成时间戳。', 'deviceClockSubtitle': '使用设备时钟生成时间戳。可能随时间漂移或因设备而异。', 'networkTimeProtocolSubtitle': '将时间戳同步到 Network Time Protocol (NTP) 服务器。适用于跨设备对齐测量。', 'ntpSubscription': '您需要付费订阅才能启用 NTP 时间同步。'};
  565761:         r1[20] = r3;
  565762:         r3 = {'checkpoint': '启用检查点', 'checkpointSubtitle': '记录将按指定间隔自动分段，不会中断。', 'interval': '间隔', 'hour': '1小时', 'hours': '{{value}}小时', 'backupCallout': '与备份一起使用，可自动分段并上传长时间记录，无需手动操作。', 'mode': '时机', 'modeRelative': '相对', 'modeTimeOfDay': '每日时刻', 'modeSubtitle': '在相对模式下，间隔从记录开始的时刻起算。在每日时刻模式下，间隔从本设备本地时间的午夜起算。', 'scheduleDay': '在午夜', 'scheduleHalfDay': '在午夜和正午', 'scheduleHour': '在每个整点', 'scheduleEvery': '从午夜起每{{value}}小时'};
  565763:         r1[21] = r3;
  565764:         r3 = {'startStopTone': '开始与停止提示音', 'startStopToneSubtitle': '录制开始和停止时播放提示音。', 'previewStart': '录制开始', 'previewStop': '录制结束', 'intervalTone': '间隔提醒', 'intervalToneSubtitle': '录制期间定期播放提示音作为提醒。可能会干扰麦克风传感器。', 'toneType': '提示音类型', 'preview': '预览提示音', 'sec': '{{value}}秒', 'min': '{{value}}分', 'custom': '自定义', 'change': '更改', 'everySeconds': '每 {{value}} 秒', 'everyMinutes': '每 {{value}} 分钟', 'intervalPromptTitle': '间隔（秒）', 'intervalPromptMessage': '请输入 1 到 86,400 秒（24 小时）之间的间隔。', 'invalidInterval': '无效的间隔', 'invalidIntervalMessage': '请输入 1 到 86,400 之间的整数。'};
  565765:         r1[22] = r3;
  565766:         r3 = {'uncalibratedValues': '未校准值', 'uncalibratedValuesSubtitle': '选择保存加速度计、陀螺仪和磁力计的哪些数据流。未校准记录原始值，适用于底层后处理或自定义融合。其他传感器以及方向、重力等融合数据流不受影响。', 'calibratedOnly': '仅已校准', 'both': '两者', 'uncalibratedOnly': '仅未校准', 'uncalibratedOnlyWarning': '已校准数据流将不会保存。大多数工具需要这些文件。', 'uncalibratedUnavailableWarning': '此设备没有未校准的加速度计，因此不会记录任何加速度计数据。请选择两者或仅已校准。', 'additionalLocationData': '额外位置数据', 'additionalLocationDataSubtitle': '预设情况下，仅记录融合位置。记录来自仅GPS和仅网络的额外测量。', 'learnMoreLocation': '了解更多位置数据', 'additionalOrientationData': '额外方向数据', 'additionalOrientationDataSubtitle': '启用后，将记录以下方向传感器：', 'learnMoreOrientation': '了解更多方向数据'};
  565767:         r1[23] = r3;
END SOURCE EXCERPT

### Match 4 (source line 566020)

SOURCE EXCERPT
  566015:         r2[15] = r1;
  566016:         r1 = {'waitingForData': '等待數據', 'waitingForDataSubtitle': '等待感測器報告數值。', 'noPlottableData': '無可繪製數據', 'noPlottableDataSubtitle': '此藍牙數據不包含任何可繪製字段。', 'selectData': '選擇數據', 'samples': '樣本', 'connectingDevice': '正在連接裝置以獲取額外數據。', 'totalAccelerationWarning': 'Sensor Logger顯示總加速度（包括重力），因為您的裝置缺少記錄不含重力加速度的感測器。', 'compassCalibrationWarning': '需要在"設定">"隱私與安全">"定位服務">"系統服務"中啟用"指南針校準"和"運動校準與距離"，否則數據將報告為0或檔案將為空。', 'latestReadings': '最新讀數', 'waitingForSensor': '等待感測器數據...', 'liveReadings': '此感測器的即時讀數。', 'decodedData': '解碼數據', 'waitingForAdditional': '等待額外數據...', 'decodedInfo': '已解碼資訊。點擊複製。', 'deviceInformation': '裝置資訊', 'deviceInformationDescription': '從已連接的裝置讀取。', 'sensorInformation': '感測器資訊', 'sensorInfoDescription': '裝置製造商提供的感測器資訊。點擊複製。', 'bluetoothResources': '藍牙資源', 'analysisResources': '分析資源', 'cameraPermission': '等待相機。如果問題持續，請在設定中檢查 Sensor Logger 的相機權限。', 'instantaneous': '瞬時', 'rollingAverage': '滾動平均', 'description': '描述', 'importantNotes': '重要說明', 'watchConnectionReliability': '如何提高手錶連接可靠性？', 'sampling': '採樣', 'settingShortcuts': '設定快捷方式', 'units': '單位', 'viewUnitReference': '查看單位參考', 'viewCoordinateReference': '查看座標參考', 'standardisationEnabled': '單位和座標標準化已啟用。點擊瞭解。'};
  566017:         r2[16] = r1;
  566018:         r1 = {'annotationHint': '要在記錄過程中新增標註，請點擊日誌螢幕上的鉛筆圖標。按住可控制持續時間。', 'loadingData': '正在載入 %{progress}%', 'samplingThinned': '顯示全部數據。抽樣 1:%{stride}。', 'samplingCutOff': '顯示數據的首 %{percent}%。', 'samplingCutOffThinned': '顯示數據的首 %{percent}%。抽樣 1:%{stride}。', 'samplingInfoTitle': '抽樣數據', 'samplingInfo': '為保持繪圖流暢，圖表每 %{stride} 個樣本顯示 1 個。匯出記錄即可取得全部樣本。', 'samplingLoadAll': '點擊載入全部。', 'samplingMetricsFootnote': '這些指標根據所顯示的樣本計算。', 'exportPlot': '匯出圖表', 'secondsElapsed': '經過秒數', 'buildDashboard': '建立故事', 'stopPlaying': '停止播放', 'startPlaying': '開始播放', 'noImages': '沒有圖片', 'noImagesSubtitle': '此次記錄期間未拍攝任何圖片。要拍攝圖片，相機觀景窗必須在螢幕上可見且手機螢幕必須開啟。', 'tapToExpand': '點擊圖片展開', 'showingFiles': '顯示 %{count} 個檔案', 'imageN': '圖片 %{n}', 'noData': '沒有數據', 'noMqttData': '此次記錄期間未收到 MQTT 訊息，可能是因為未發送訊息或無法連接到代理伺服器。', 'noSensorData': '此感測器未回報任何數據。可能是因為缺少感測器權限或取樣頻率過低。', 'noSensorDataExtended': '此感測器未回報任何數據。可能是因為缺少權限、取樣頻率過低或此裝置不支援該感測器。', 'noAnnotation': '沒有標註', 'nothingTriggered': '未觸發規則或已停用記錄', 'nothingTriggeredSubtitle': '此次記錄期間未觸發任何規則。規則在每個新數據點上評估，且至少每分鐘評估一次。您可能也已停用規則記錄，請查看規則引擎的進階設定。', 'showingUpTo100': '最多顯示 100 個項目，請匯出查看全部。', 'copied': '已複製', 'noPlottableData': '沒有可繪製數據', 'noPlottableDataSubtitle': '此藍牙數據不包含任何可繪製欄位。', 'variableFormatTitle': '可變格式數據', 'variableFormatSubtitle': '此感測器報告的可變欄位無法繪製。請匯出為 JSON 以查看數據。', 'selectData': '選擇數據', 'displayInDegrees': '以角度顯示', 'proportionalScale': '等比例縮放', 'location': '位置', 'noLocation': '此次記錄期間未收到位置數據。', 'neverOnRoute': '從未在路線上', 'neverOnRouteSubtitle': '此記錄中沒有任何定位點位於路線的最大偏移範圍內。', 'loadingMap': '正在載入地圖，需要網絡連線。', 'reverseGeocoding': '反向地理編碼', 'reverseGeocodingNotReady': '尚未準備好，需要網絡連線。', 'reverseGeocodingFootnote': '反向地理編碼基於記錄的第一個座標。', 'noComment': '無文字', 'maxRate': '最高速率', 'rulesHint': '每次觸發規則時都會記錄在此。規則在每個新數據點上評估，且至少每分鐘評估一次。', 'bluetoothSensorsFootnote': '%{count} 個藍牙感測器。如果已啟用的感測器未出現在此處，可能是在記錄期間未進行廣播。', 'mapStandard': '標準', 'mapHybrid': '混合', 'mapSatellite': '衛星', 'mapTerrain': '地形', 'mapMuted': '柔和', 'speed': '速度', 'altitude': '海拔', 'map': '地圖', 'coords': '座標', 'address': '地址', 'linearReferencing': '線性參照', 'route': '路線', 'wkbrewEncoding': '正在產生連結', 'wkbrewEncodingNotReady': '正在編碼軌跡，可能需要片刻。', 'wkbrewExplanation': 'WKBrew 是一款免費的幾何資料檢視、分享與轉換工具。下方連結將本次記錄的 GPS 軌跡完整編碼在 URL 中，不會在其他任何地方儲存資料。在任何瀏覽器中開啟即可檢視軌跡，或將其轉換為 GeoJSON、WKT 等格式。', 'wkbrewCopyLink': '複製連結', 'wkbrewOpen': '開啟', 'wkbrewSimplified': '為符合 WKBrew 的 URL 長度限制，該連結編碼了簡化後的軌跡，包含 %{total} 個記錄點中的 %{used} 個。', 'wkbrewSampledFootnote': '連結編碼的是抽樣後的軌跡，而非每個記錄點。', 'summary': '摘要'};
  566019:         r2[17] = r1;
  566020:         r1 = {'startRecording': '開始記錄', 'end': '結束', 'endRecording': '結束記錄', 'paused': '已暫停', 'seconds': '秒', 'note': '注意：', 'httpPush': 'HTTP 推送', 'httpPushDataDropped': 'HTTP 推送：資料已丟棄', 'skipWriting': '僅串流，不儲存本機錄音', 'mqtt': 'MQTT', 'mqttPush': 'MQTT 推送', 'mqttPushDataDropped': 'MQTT 推送：資料已丟棄', 'pushInterruptionNotificationBody': '資料未能送達。請檢查你的連線和伺服器。', 'mqttSubscribe': 'MQTT 訂閱', 'meshtasticPush': 'Meshtastic 推送', 'meshtasticPushLastSent': 'Meshtastic 推送（上次傳送 %{time}）', 'coordinatesCloaked': '座標已隱藏', 'checkpointEnabledHour': '檢查點已啟用（每小時）', 'checkpointEnabledHours': '檢查點已啟用（每%{value}小時）', 'checkpointEnabledSchedule': '檢查點已啟用（%{value}觸發）', 'ntpEnabled': 'NTP 已啟用', 'locationPrewarming': 'Location 預熱（等待中）', 'locationPrewarmingAccuracy': 'Location 預熱 (±%{accuracy} m)', 'oneRuleEnabled': '1 條規則已啟用', 'nRulesEnabled': '%{count} 條規則已啟用', 'endRecordingConfirm': '確定要結束此記錄嗎？', 'continueRecording': '繼續記錄', 'recordingTapToWake': '記錄中（點擊喚醒）', 'endNow': '立即結束', 'renameRecording': '重新命名數據記錄', 'saveAndExport': '保存並匯出', 'annotations': '標註', 'annotationPanelHint': '點擊預設以記錄帶有時間戳的標註，或輸入自定義標註。', 'annotationPanelCustomiseHint': '在設定中自定義預設。', 'custom': '輸入', 'addCustomAnnotation': '新增自定標註', 'addAnnotationMessage': '在時間戳 %{time} 處記錄標註，按壓時長 %{duration}毫秒。留空僅標記時間戳。', 'problematicPermission': '權限問題', 'locationPermissionMessage': '訪問位置應設定為"始終"以進行持續後台測量，或至少"使用期間"以進行前台記錄。', 'sensorPermissionMessage': '請在設定中啟用此感測器的權限。', 'orientationOffset': '方向偏移', 'orientationOffsetMessage': '將角度值設定為零以進行校準或安裝。點擊設定零時生效，持續到本次記錄結束。不影響其他感測器或之前的方向讀數。', 'setZero': '設定零點', 'cameraControls': '相機控制', 'cameraControlsLarge': '點擊預覽區域對焦，捏合縮放。使用曝光滑塊調整亮度。', 'cameraControlsSmall': '點擊預覽區域對焦，捏合縮放。展開相機查看曝光控制。', 'tapToExpand': '點擊展開和控制', 'keepAwakeAlert': '螢幕常亮', 'keepAwakeAlertMessage': '此感測器在螢幕關閉時可能無法正常運作。您是否希望在記錄期間保持螢幕常亮？您可以稍後在設定中更改此選項。', 'keepAwakeNo': '不用了', 'keepAwakeYes': '保持螢幕常亮並調暗', 'serverError': '伺服器錯誤', 'serverErrorMessage': 'HTTP推送伺服器響應錯誤消息：%{message}。', 'serverErrorCode': 'HTTP推送伺服器響應代碼499，表示伺服器端錯誤', 'maxRecordingsReached': '已達儲存數據記錄數量上限', 'maxRecordingsMessage': 'Sensor Logger免費版最多可儲存10個本裝置數據記錄。要繼續免費使用，請匯出並刪除一些現有數據記錄。或升級到付費訂閱以解鎖無限數據記錄儲存等功能。', 'noSensorsEnabled': '未啟用感測器', 'noSensorsMessage': '此數據記錄未啟動任何感測器。請打開要記錄數據的感測器。', 'watchDisconnected': '手錶未連接', 'watchDisconnectedMessage': '在打開配套手錶應用之前，手錶的測量數據不會被記錄。', 'batteryLevelLow': '電池電量低', 'batteryLevelMessage': '電池電量為 %{level}%。Sensor Logger在記錄期間可能消耗大量電量。', 'lowStorageSpace': '儲存空間不足', 'lowStorageMessage': '此裝置剩餘儲存空間有限，建議釋放一些空間。', 'notConnectedInternet': '未連接到網際網絡', 'notConnectedMessage': '此數據記錄僅保存在本裝置。要為研究提供數據，請稍後從數據記錄頁面上傳。', 'uploadRecording': '上傳數據記錄', 'uploadToCloud': '將數據記錄上傳到 Sensor Logger Cloud，以便研究人員稍後下載。', 'uploadToBucket': '將數據記錄上傳到研究人員設定的儲存桶。', 'uploadNow': '立即上傳', 'uploadAndDelete': '上傳並刪除', 'uploadAndDeleteMessage': '上傳成功後，此數據記錄將從您的裝置中刪除。', 'uploadInstructions': '上傳說明', 'uploadInstructionsDefault': '研究人員未提供上傳說明。您可以聯繫研究人員瞭解更多資訊。', 'unknownDelivery': '未知傳送機制', 'unknownDeliveryMessage': '研究人員指定了未知的傳送機制。您可以聯繫研究人員瞭解更多資訊。', 'mqttError': 'MQTT錯誤', 'mqttErrorMessage': '設定MQTT客戶端時發生錯誤：%{error}', 'installWatchApp': '安裝手錶應用', 'installWearOSApp': '安裝WearOS應用', 'watchConnected': '手錶已連接', 'clear': '清除', 'scanning': '掃描中', 'scan': '掃描', 'potentialConfigIssues': '潛在的設定問題', 'tapToScanDevices': '點擊掃描個別裝置', 'sensorEnabled': '已啟用', 'sensorDisabled': '已停用', 'offRoute': '偏離路線', 'allBluetoothSensors': '所有藍牙感測器', 'bluetoothUpgradeMessage': '升級以解鎖同時記錄所有藍牙感測器，或免費掃描並啟用個別感測器。', 'recoveredStudyTitle': '已復元的記錄', 'recoveredStudyMessage': '我們發現了您上次研究會話的記錄。', 'hintBar': null, 'sectionTitles': null};
  566021:         r3 = {'studyActive': '研究活動中', 'studyActiveMessage': '參與 %{studyName}。點擊瞭解更多相關設定。', 'studySettingsLocked': '此處的設定由研究者指定。退出研究以變更這些設定。', 'exporting': '正在匯出記錄...', 'uploading': '正在上傳記錄：%{progress}%', 'keepAppOpen': '保持應用程式打開，直到上傳完成。'};
  566022:         r1[93] = r3;
  566023:         r3 = {'inertialSensors': '慣性感測器', 'nonInertialSensors': '非慣性感測器', 'vision': '視覺', 'watch': '手錶', 'otherSensors': '其他感測器', 'deviceProperties': '裝置屬性', 'bluetoothBeacons': '藍牙裝置'};
  566024:         r1[94] = r3;
  566025:         r2[18] = r1;
  566026:         r1 = {'language': '語言', 'troubleshooting': '如需排除故障，點擊訪問 tszheichoi.com/sensorloggerhelp', 'resetToDefaults': '重置為預設值', 'restoreSettingsTitle': '恢復預設設定', 'restoreSettingsMessage': '確定要將所有設定恢復為預設值嗎？已收集的資料不會受到影響。', 'restore': '恢復', 'sendPhotos': '傳送影像', 'sendPhotosSubtitle': '啟用相機時將影像包含在資料中。影像以 JPEG 位元組的 base64 字串編碼。不支援錄影模式。', 'streamDescription': '數據記錄期間，數據會傳送到 Sensor Logger Cloud，您可以在 Mission Control 中即時觀看，並在記錄期間及結束後以每小時的 zip 檔案下載。', 'streamEnableSubtitle': '每個數據記錄都會獲得一條指向其 Stream 的私人連結。任何擁有該連結的人都可以查看，並會計入您的雲端儲存空間。', 'streamSendImagesSubtitle': '啟用相機時，在 Stream 中包含影像。不支援影片模式。', 'manageStreamsDescription': '開啟數據記錄詳情即可查看、分享或刪除其 Stream。如要查看您的所有 Stream（包括已從本裝置刪除的數據記錄的 Stream），請在 Sensor Logger Cloud 中驗證一個電子郵件，然後使用該電子郵件前往 sensorlogger.app/account。', 'stream': null, 'skipWritingTitle': '不儲存至本機', 'skipWritingSubtitle': '不將資料儲存至裝置以節省空間，僅串流至伺服器。若傳輸失敗，資料將會遺失。', 'paid': '付費', 'sectionTitle': null, 'recordingMechanism': null, 'workflow': null, 'timestamps': null, 'clock': null, 'checkpoint': null, 'audioIndicator': null, 'additionalData': null, 'watch': null, 'camera': null, 'microphone': null, 'location': null, 'bluetooth': null, 'export': null, 'annotationPresets': null, 'samplingFrequencies': null, 'standardisation': null, 'sensorFusion': null, 'orderSensors': null, 'samplingReference': null, 'subscribersOnly': '此功能僅供訂閱用戶使用。', 'pushInterruptions': null};
  566027:         r3 = {'enable': '啟用 Stream', 'storageExplanation': '已儲存的 Stream 會計入您的雲端儲存空間。', 'tipAccess': '在 Mission Control 線上即時觀看。下載每小時的檔案，或透過 API 存取所有數據。', 'tipPrivacy': 'Stream 是私密的，但任何擁有連結的人都可以在記錄期間和之後觀看。重設連結即可撤銷存取權。', 'tipStorage': '如果雲端儲存空間已滿，串流傳輸會停止，但您的數據記錄會繼續。', 'tipConnection': '如果連線中斷，幾分鐘的數據會先暫存，待連線恢復後傳送。本機副本永遠是完整的。', 'learnMore': '進一步了解 Streams'};
  566028:         r1[12] = r3;
  566029:         r3 = {'recordingMechanism': '記錄機制', 'recordingWorkflow': '記錄工作流', 'timestamps': '時間戳', 'clock': '時鐘', 'microphone': '麥克風', 'location': '位置', 'bluetooth': '藍牙', 'customDecoders': '自訂解碼器', 'additionalData': '附加數據', 'camera': '相機', 'watch': 'Apple Watch', 'checkpoint': '檢查點', 'standardisation': '標準化', 'httpPush': 'HTTP推送', 'mqttPublishing': 'MQTT發佈', 'mqttSubscription': 'MQTT訂閱', 'pushInterruptions': '中斷', 'meshtastic': 'Meshtastic', 'samplingFrequencies': '採樣頻率', 'samplingReference': '採樣參考', 'sensorSections': '感測器部分', 'annotationPresets': '預設標註', 'exportShareRestore': '匯出、分享和恢復', 'deviceSettings': '裝置設定', 'language': '語言', 'manageStreams': '管理 Stream', 'streamTips': 'Stream 提示', 'audioIndicator': '音訊指示器'};
  566030:         r1[16] = r3;
  566031:         r3 = {'confirmBeforeEnding': '結束前確認', 'confirmBeforeEndingSubtitle': '點擊"結束記錄"按鈕時顯示對話框，防止意外操作。', 'smartName': '智慧命名', 'smartNameSubtitle': '如果啟用位置感測器，根據位置自動命名數據記錄。', 'keepAwake': '螢幕常亮', 'keepAwakeSubtitle': '保持螢幕開啟，防止裝置鎖定。對於可能無法在後台工作的相機和藍牙數據記錄很有用。', 'keepAwakeOff': '關閉', 'keepAwakeOn': '開啟', 'keepAwakeOnDim': '開啟並調暗', 'keepAwakeOnBlack': '開啟並全黑', 'proximityLock': '接近鎖定', 'proximityLockSubtitle': '記錄期間觸發接近感測器時關閉螢幕，即使保持喚醒已啟用。避免意外操作並節省電量。', 'inlinePreview': '即時預覽', 'inlinePreviewSubtitle': '記錄期間顯示即時感測器數據。可能影響資源有限裝置的效能。', 'liveActivity': '即時動態', 'liveActivitySubtitle': '在鎖定畫面和動態島顯示記錄計時器，並提供註解或停止按鈕。按鈕會開啟 App。', 'inlinePreviewHistory': '預覽歷史', 'inlinePreviewHistorySubtitle': '控制內聯預覽中顯示的資料量。較長的歷史記錄可能會降低效能。', 'inlinePreviewHistory50': '短', 'inlinePreviewHistory100': '中', 'inlinePreviewHistory200': '長', 'startRecordingOnBoot': '啟動時開始記錄', 'startRecordingOnBootSubtitle': '裝置啟動時開始記錄。適用於長期數據收集。', 'extraPermissionRequired': '需要額外權限', 'extraPermissionMessage': '要啟動時開始記錄，必須授予"顯示在頂部"權限。請在下一個螢幕上授予權限。'};
  566032:         r1[17] = r3;
  566033:         r3 = {'workflow': '工作流', 'workflowSubtitle': '經典模式下，數據在後台保存。整合模式下，將提示重新命名和匯出。數據始終會保存。', 'workflowClassic': '經典', 'workflowIntegrated': '整合', 'cacheNames': '暫存名稱', 'cacheNamesSubtitle': '在整合工作流中命名數據記錄時，暫存名稱和位置，以便在約100米內的未來數據記錄預設使用它。', 'cannotChangeInStudy': '在研究中時無法更改工作流設定。'};
  566034:         r1[18] = r3;
  566035:         r3 = {'humanReadable': '易讀格式', 'humanReadableSubtitle': '紀元時間（奈秒）和經過秒數始終會被記錄。額外以易讀格式記錄時間戳。', 'humanReadableSubscription': '您需要付費訂閱才能啟用易讀時間戳。或者，您可以自行在後處理中解析紀元時間戳。', 'timestampFormat': '時間戳格式', 'timestampFormatSubtitle': '時間戳欄位應使用本地時間還是 UTC。'};
  566036:         r1[19] = r3;
  566037:         r3 = {'infoText': '選擇如何為測量生成時間戳。', 'deviceClockSubtitle': '使用裝置時鐘生成時間戳。可能隨時間偏移或因裝置而異。', 'networkTimeProtocolSubtitle': '將時間戳同步到 Network Time Protocol (NTP) 伺服器。適用於跨裝置對齊測量。', 'ntpSubscription': '您需要付費訂閱才能啟用 NTP 時間同步。'};
  566038:         r1[20] = r3;
  566039:         r3 = {'checkpoint': '啟用檢查點', 'checkpointSubtitle': '記錄將依指定間隔自動分段，不會中斷。', 'interval': '間隔', 'hour': '1小時', 'hours': '{{value}}小時', 'backupCallout': '與備份一起使用，可自動分段並上傳長時間記錄，無需手動操作。', 'mode': '時機', 'modeRelative': '相對', 'modeTimeOfDay': '每日時刻', 'modeSubtitle': '在相對模式下，間隔從記錄開始的時刻起算。在每日時刻模式下，間隔從本裝置本地時間的午夜起算。', 'scheduleDay': '在午夜', 'scheduleHalfDay': '在午夜和正午', 'scheduleHour': '在每個整點', 'scheduleEvery': '從午夜起每{{value}}小時'};
  566040:         r1[21] = r3;
  566041:         r3 = {'startStopTone': '開始與停止提示音', 'startStopToneSubtitle': '錄製開始和停止時播放提示音。', 'previewStart': '錄製開始', 'previewStop': '錄製結束', 'intervalTone': '間隔提醒', 'intervalToneSubtitle': '錄製期間定期播放提示音作為提醒。可能會干擾麥克風感測器。', 'toneType': '提示音類型', 'preview': '預覽提示音', 'sec': '{{value}}秒', 'min': '{{value}}分', 'custom': '自訂', 'change': '變更', 'everySeconds': '每 {{value}} 秒', 'everyMinutes': '每 {{value}} 分鐘', 'intervalPromptTitle': '間隔（秒）', 'intervalPromptMessage': '請輸入 1 到 86,400 秒（24 小時）之間的間隔。', 'invalidInterval': '無效的間隔', 'invalidIntervalMessage': '請輸入 1 到 86,400 之間的整數。'};
  566042:         r1[22] = r3;
  566043:         r3 = {'uncalibratedValues': '未校準值', 'uncalibratedValuesSubtitle': '選擇儲存加速度計、陀螺儀和磁力計的哪些資料流。未校準記錄原始值，適用於底層後處理或自訂融合。其他感測器以及方向、重力等融合資料流不受影響。', 'calibratedOnly': '僅已校準', 'both': '兩者', 'uncalibratedOnly': '僅未校準', 'uncalibratedOnlyWarning': '已校準資料流將不會儲存。大多數工具需要這些檔案。', 'uncalibratedUnavailableWarning': '此裝置沒有未校準的加速度計，因此不會記錄任何加速度計資料。請選擇兩者或僅已校準。', 'additionalLocationData': '額外位置數據', 'additionalLocationDataSubtitle': '預設情況下，僅記錄融合位置。記錄來自僅GPS和僅網絡的額外測量。', 'learnMoreLocation': '瞭解更多位置數據', 'additionalOrientationData': '額外方向數據', 'additionalOrientationDataSubtitle': '啟用後，將記錄以下方向感測器：', 'learnMoreOrientation': '瞭解更多方向數據'};
  566044:         r1[23] = r3;
END SOURCE EXCERPT

### Match 5 (source line 566297)

SOURCE EXCERPT
  566292:         r2[15] = r1;
  566293:         r1 = {'waitingForData': 'データ待機中', 'waitingForDataSubtitle': 'センサーからの値を待っています。', 'noPlottableData': 'プロット可能なデータなし', 'noPlottableDataSubtitle': 'このBluetoothデータにはプロット可能なフィールドが含まれていません。', 'selectData': 'データを選択', 'samples': 'サンプル', 'connectingDevice': '追加データのためにデバイスに接続中。', 'totalAccelerationWarning': 'デバイスに重力なしの加速度を記録するセンサーがないため、Sensor Loggerは総加速度（重力を含む）を表示しています。', 'compassCalibrationWarning': '設定 > プライバシーとセキュリティ > 位置情報サービス > システムサービスで「コンパスの調整」と「モーションの調整と距離」の両方を有効にする必要があります。そうしないとデータが0として報告されるか、ファイルが空になります。', 'latestReadings': '最新の測定値', 'waitingForSensor': 'センサーからのデータ受信を待っています...', 'liveReadings': 'このセンサーからのライブ測定値が以下に表示されます。', 'decodedData': 'デコードされたデータ', 'waitingForAdditional': 'センサーからの追加データを待っています...', 'decodedInfo': '次の情報をデコードしました。タップしてコピーします。', 'deviceInformation': 'デバイス情報', 'deviceInformationDescription': '接続されたデバイスから読み取りました。', 'sensorInformation': 'センサー情報', 'sensorInfoDescription': 'デバイスメーカーがこのセンサーに関する次の情報を提供しています。タップしてコピーします。', 'bluetoothResources': 'Bluetoothリソース', 'analysisResources': '分析リソース', 'cameraPermission': 'カメラを待っています。これが続く場合は、設定アプリでSensor Loggerのカメラ権限を確認してください。', 'instantaneous': '瞬時', 'rollingAverage': '移動平均', 'description': '説明', 'importantNotes': '重要事項', 'watchConnectionReliability': 'ウォッチ接続の信頼性を向上させる方法は？', 'sampling': 'サンプリング', 'settingShortcuts': '設定ショートカット', 'units': '単位', 'viewUnitReference': '単位リファレンスを表示', 'viewCoordinateReference': '座標リファレンスを表示', 'standardisationEnabled': '単位と座標の標準化がオンになっています。タップして詳細を確認してください。'};
  566294:         r2[16] = r1;
  566295:         r1 = {'annotationHint': '記録セッション中に注釈を追加するには、ロガー画面の鉛筆アイコンをタップしてください。長押しで持続時間を制御できます。', 'loadingData': '読み込み中 %{progress}%', 'samplingThinned': 'すべてのデータを表示中。サンプリング 1:%{stride}。', 'samplingCutOff': 'データの最初の%{percent}%を表示中。', 'samplingCutOffThinned': 'データの最初の%{percent}%を表示中。サンプリング 1:%{stride}。', 'samplingInfoTitle': 'サンプリングされたデータ', 'samplingInfo': 'プロットを高速に保つため、%{stride}サンプルごとに1つを表示しています。すべてのサンプルを取得するには記録をエクスポートしてください。', 'samplingLoadAll': 'タップしてすべて読み込みます。', 'samplingMetricsFootnote': 'これらの指標は表示中のサンプルから計算されています。', 'exportPlot': 'グラフをエクスポート', 'secondsElapsed': '経過秒数', 'buildDashboard': 'ストーリーを作成', 'stopPlaying': '再生停止', 'startPlaying': '再生開始', 'noImages': '画像なし', 'noImagesSubtitle': 'このセッション中に画像は記録されませんでした。画像を撮影するには、カメラのファインダーが画面に表示され、スマートフォンの画面がオンになっている必要があります。', 'tapToExpand': '画像をタップして拡大', 'showingFiles': '%{count} 個のファイルを表示', 'imageN': '画像 %{n}', 'noData': 'データなし', 'noMqttData': 'このセッション中に MQTT メッセージは記録されませんでした。メッセージが送信されなかったか、ブローカーへの接続に失敗した可能性があります。', 'noSensorData': 'このセンサーはデータを報告しませんでした。センサーの権限不足またはサンプリング周波数が低い可能性があります。', 'noSensorDataExtended': 'このセンサーはデータを報告しませんでした。権限不足、サンプリング周波数が低い、またはこのデバイスでサポートされていないセンサーの可能性があります。', 'noAnnotation': '注釈なし', 'nothingTriggered': 'ルール未トリガーまたはログ無効', 'nothingTriggeredSubtitle': 'この記録セッション中にルールはトリガーされませんでした。ルールは各新しいデータポイントで評価され、少なくとも毎分1回評価されます。ルールのログを無効にしている可能性もあります。ルールエンジンの詳細設定をご確認ください。', 'showingUpTo100': '最大100件を表示中。すべてを表示するにはエクスポートしてください。', 'copied': 'コピー済み', 'noPlottableData': 'プロット可能なデータなし', 'noPlottableDataSubtitle': 'このBluetoothデータにはプロット可能なフィールドが含まれていません。', 'variableFormatTitle': '可変フォーマットデータ', 'variableFormatSubtitle': 'このセンサーはプロットできない可変フィールドを報告します。データを表示するにはJSONとしてエクスポートしてください。', 'selectData': 'データを選択', 'displayInDegrees': '角度で表示', 'proportionalScale': '等倍スケール', 'location': '位置情報', 'noLocation': 'このセッション中に位置データは記録されませんでした。', 'neverOnRoute': 'ルート上に一度もありません', 'neverOnRouteSubtitle': 'この記録の位置はいずれもルートからの最大オフセット内にありませんでした。', 'loadingMap': '地図を読み込み中、インターネット接続が必要です。', 'reverseGeocoding': '逆ジオコーディング', 'reverseGeocodingNotReady': 'まだ準備ができていません。インターネット接続が必要です。', 'reverseGeocodingFootnote': '逆ジオコーディングは記録の最初の座標に基づいています。', 'noComment': 'コメントなし', 'maxRate': '最大レート', 'rulesHint': 'ルールがトリガーされるたびにここに記録されます。ルールは各新しいデータポイントで評価され、少なくとも毎分1回評価されます。', 'bluetoothSensorsFootnote': '%{count} 個のBluetoothセンサー。有効にしたセンサーがここに表示されない場合、記録中にアドバタイズされなかった可能性があります。', 'mapStandard': '標準', 'mapHybrid': 'ハイブリッド', 'mapSatellite': '衛星', 'mapTerrain': '地形', 'mapMuted': 'ミュート', 'speed': '速度', 'altitude': '高度', 'map': '地図', 'coords': '座標', 'address': '住所', 'linearReferencing': '線形参照', 'route': 'ルート', 'wkbrewEncoding': 'リンクを作成中', 'wkbrewEncodingNotReady': 'トラックをエンコードしています。少し時間がかかる場合があります。', 'wkbrewExplanation': 'WKBrew は、ジオメトリの表示・共有・変換ができる無料ツールです。下のリンクは、この記録の GPS トラックを URL 内に完全にエンコードしており、他の場所にデータは保存されません。任意のブラウザで開くと、トラックを表示したり、GeoJSON や WKT などに変換したりできます。', 'wkbrewCopyLink': 'リンクをコピー', 'wkbrewOpen': '開く', 'wkbrewSimplified': 'WKBrew の URL 長の制限に収めるため、このリンクは記録された %{total} 点のうち %{used} 点に簡略化されたトラックをエンコードしています。', 'wkbrewSampledFootnote': 'リンクには記録されたすべての点ではなく、サンプリングされたトラックがエンコードされます。', 'summary': '概要'};
  566296:         r2[17] = r1;
  566297:         r1 = {'startRecording': '記録開始', 'end': '終了', 'endRecording': '記録終了', 'paused': '一時停止中', 'seconds': '秒', 'note': '注意：', 'httpPush': 'HTTP プッシュ', 'httpPushDataDropped': 'HTTP プッシュ: データ破棄', 'skipWriting': 'ストリーミングのみ、ローカル録音なし', 'mqtt': 'MQTT', 'mqttPush': 'MQTT プッシュ', 'mqttPushDataDropped': 'MQTT プッシュ: データ破棄', 'pushInterruptionNotificationBody': 'データが届いていません。接続とサーバーを確認してください。', 'mqttSubscribe': 'MQTT サブスクライブ', 'meshtasticPush': 'Meshtastic プッシュ', 'meshtasticPushLastSent': 'Meshtastic プッシュ（最終送信 %{time}）', 'coordinatesCloaked': '座標を隠蔽', 'checkpointEnabledHour': 'チェックポイント有効（1時間ごと）', 'checkpointEnabledHours': 'チェックポイント有効（%{value}時間ごと）', 'checkpointEnabledSchedule': 'チェックポイント有効（%{value}）', 'ntpEnabled': 'NTP 有効', 'locationPrewarming': 'Location ウォームアップ（待機中）', 'locationPrewarmingAccuracy': 'Location ウォームアップ (±%{accuracy} m)', 'oneRuleEnabled': '1件のルール有効', 'nRulesEnabled': '%{count}件のルール有効', 'endRecordingConfirm': 'この記録セッションを終了してもよろしいですか？', 'continueRecording': '記録を続ける', 'recordingTapToWake': '記録中（タップで復帰）', 'endNow': '今すぐ終了', 'renameRecording': 'データ記録名を変更', 'saveAndExport': '保存してエクスポート', 'annotations': '注釈', 'annotationPanelHint': 'プリセットをタップしてタイムスタンプ付き注釈を記録するか、カスタム注釈を入力してください。', 'annotationPanelCustomiseHint': '設定でプリセットをカスタマイズします。', 'custom': '入力', 'addCustomAnnotation': 'カスタム注釈を追加', 'addAnnotationMessage': 'タイムスタンプ%{time}と押下時間%{duration}msに関連付けられたコメントを記録します。空のままにするとタイムスタンプのみをブックマークします。', 'problematicPermission': '権限の問題', 'locationPermissionMessage': '継続的なバックグラウンド測定には位置情報アクセスを「常に」に設定する必要があります。少なくともフォアグラウンド記録には「アプリ使用中のみ」に設定してください。', 'sensorPermissionMessage': '設定アプリでこのセンサーの権限を有効にしてください。', 'orientationOffset': '向きオフセット', 'orientationOffsetMessage': '校正またはマウント目的で角度値をゼロに設定します。「ゼロに設定」をタップした瞬間から有効になり、この記録セッションの終了まで持続します。他のセンサーには影響せず、以前の向き測定値も変更しません。', 'setZero': 'ゼロに設定', 'cameraControls': 'カメラコントロール', 'cameraControlsLarge': 'プレビューの任意の場所をタップしてフォーカス、ピンチしてズームします。露出スライダーを使用して明るさを調整します。', 'cameraControlsSmall': 'プレビューの任意の場所をタップしてフォーカス、ピンチしてズームします。カメラを展開して露出コントロールを表示します。', 'tapToExpand': 'タップして展開・操作', 'keepAwakeAlert': '画面を維持', 'keepAwakeAlertMessage': 'このセンサーは画面オフ時に正常に動作しない場合があります。記録中に画面をオンのままにしますか？この設定は後で変更できます。', 'keepAwakeNo': '必要ありません', 'keepAwakeYes': '画面をオン＆暗くする', 'serverError': 'サーバーエラー', 'serverErrorMessage': 'HTTPプッシュサーバーがエラーメッセージで応答しました: %{message}。', 'serverErrorCode': 'HTTPプッシュサーバーがコード499で応答しました。これはサーバー側エラーを示します', 'maxRecordingsReached': '保存データ記録数の上限に達しました', 'maxRecordingsMessage': 'Sensor Loggerは無料で最大10件のローカル保存データ記録まで使用できます。無料で続けるには、既存のデータ記録をエクスポートして削除してください。または、有料サブスクリプションへのアップグレードをご検討ください。これにより、無制限のデータ記録保存などの追加機能が利用できます。', 'noSensorsEnabled': 'センサーが有効になっていません', 'noSensorsMessage': 'このデータ記録用に有効にされたセンサーがありません。データをログに記録するセンサーをオンにしてください。', 'watchDisconnected': 'ウォッチが切断されました', 'watchDisconnectedMessage': 'コンパニオンウォッチアプリを開くまで、ウォッチの測定は記録されません。', 'batteryLevelLow': 'バッテリー残量低下', 'batteryLevelMessage': 'バッテリー残量は%{level}%です。Sensor Loggerは記録中に高電力を消費する可能性があります。', 'lowStorageSpace': 'ストレージ容量不足', 'lowStorageMessage': 'このデバイスのストレージ容量が限られているため、容量を解放することをお勧めします。', 'notConnectedInternet': 'インターネットに接続されていません', 'notConnectedMessage': 'このデータ記録はローカルにのみ保存されます。研究に貢献するには、後でデータ記録ページからアップロードしてください。', 'uploadRecording': 'データ記録をアップロード', 'uploadToCloud': '研究調査員が後でダウンロードできるように、Sensor Logger Cloudにデータ記録をアップロードします。', 'uploadToBucket': '調査員が設定したストレージバケットにデータ記録をアップロードします。', 'uploadNow': '今すぐアップロード', 'uploadAndDelete': 'アップロードして削除', 'uploadAndDeleteMessage': 'アップロード成功後、このデータ記録はデバイスから削除されます。', 'uploadInstructions': 'アップロード手順', 'uploadInstructionsDefault': '研究調査員はアップロード手順を提供していません。詳細については調査員にお問い合わせください。', 'unknownDelivery': '不明な配信メカニズム', 'unknownDeliveryMessage': '研究調査員が不明な配信メカニズムを指定しています。詳細については調査員にお問い合わせください。', 'mqttError': 'MQTTエラー', 'mqttErrorMessage': 'MQTTクライアントのセットアップ中にエラーが発生しました: %{error}', 'installWatchApp': 'ウォッチアプリをインストール', 'installWearOSApp': 'WearOSアプリをインストール', 'watchConnected': 'ウォッチ接続済み', 'clear': 'クリア', 'scanning': 'スキャン中', 'scan': 'スキャン', 'potentialConfigIssues': '設定に関する潜在的な問題', 'tapToScanDevices': 'タップして個別デバイスをスキャン', 'sensorEnabled': '有効', 'sensorDisabled': '無効', 'offRoute': 'ルート外', 'allBluetoothSensors': 'すべてのBluetoothセンサー', 'bluetoothUpgradeMessage': 'アップグレードしてすべてのBluetoothセンサーを一度に記録するか、個別のセンサーを無料でスキャンして有効にしてください。', 'recoveredStudyTitle': '復元された記録', 'recoveredStudyMessage': '前回の研究セッションの記録が見つかりました。', 'hintBar': null, 'sectionTitles': null};
  566298:         r3 = {'studyActive': '研究アクティブ', 'studyActiveMessage': '「%{studyName}」に参加中。設定は規定されています。詳細についてはタップしてください。', 'studySettingsLocked': 'ここの設定は研究者によって指定されています。変更するには研究から退出してください。', 'exporting': '記録をエクスポート中...', 'uploading': '記録をアップロード中: %{progress}%', 'keepAppOpen': 'アップロードが完了するまでアプリを開いたままにしてください。'};
  566299:         r1[93] = r3;
  566300:         r3 = {'inertialSensors': '慣性センサー', 'nonInertialSensors': '非慣性センサー', 'vision': 'ビジョン', 'watch': 'ウォッチ', 'otherSensors': 'その他のセンサー', 'deviceProperties': 'デバイスプロパティ', 'bluetoothBeacons': 'Bluetoothデバイス'};
  566301:         r1[94] = r3;
  566302:         r2[18] = r1;
  566303:         r1 = {'language': '言語', 'troubleshooting': 'トラブルシューティングについては、tszheichoi.com/sensorloggerhelpをタップして訪問してください', 'resetToDefaults': 'デフォルトにリセット', 'restoreSettingsTitle': '設定をデフォルトに戻す', 'restoreSettingsMessage': 'すべての設定をデフォルトに戻しますか？収集済みのデータには影響しません。', 'restore': '復元', 'sendPhotos': '画像を送信', 'sendPhotosSubtitle': 'カメラ有効時にペイロードに画像を含めます。画像はJPEGバイトのbase64文字列としてエンコードされます。動画モードには対応していません。', 'streamDescription': '記録中、データはSensor Logger Cloudにストリーミングされ、Mission Controlでライブで確認できます。記録中も記録後も、1時間ごとのzipファイルとしてダウンロードできます。', 'streamEnableSubtitle': '各記録には、そのStreamへの非公開リンクが付与されます。リンクを知っている人は誰でも閲覧でき、クラウドストレージの使用量に含まれます。', 'streamSendImagesSubtitle': 'カメラが有効なとき、画像をStreamに含めます。ビデオモードには対応していません。', 'manageStreamsDescription': '記録の詳細を開くと、そのStreamを表示、共有、削除できます。このデバイスから削除した記録のものも含め、すべてのStreamを確認するには、Sensor Logger Cloudでメールアドレスを認証し、そのメールアドレスでsensorlogger.app/accountにアクセスしてください。', 'stream': null, 'skipWritingTitle': 'ローカル保存をスキップ', 'skipWritingSubtitle': '容量を節約するためデバイスにデータを保存せず、サーバーにのみストリーミングします。転送に失敗した場合、データは失われます。', 'paid': '有料', 'sectionTitle': null, 'recordingMechanism': null, 'workflow': null, 'timestamps': null, 'clock': null, 'checkpoint': null, 'audioIndicator': null, 'additionalData': null, 'watch': null, 'camera': null, 'microphone': null, 'location': null, 'bluetooth': null, 'export': null, 'annotationPresets': null, 'samplingFrequencies': null, 'standardisation': null, 'sensorFusion': null, 'orderSensors': null, 'samplingReference': null, 'subscribersOnly': 'この機能はサブスクリプション登録者のみ利用できます。', 'pushInterruptions': null};
  566304:         r3 = {'enable': 'Streamを有効にする', 'storageExplanation': '保存されたStreamはクラウドストレージの使用量に含まれます。', 'tipAccess': 'Mission Controlでオンラインでライブ視聴できます。1時間ごとのファイルをダウンロードしたり、APIですべてにアクセスしたりできます。', 'tipPrivacy': 'Streamは非公開ですが、リンクを知っている人は誰でも、記録中も記録後も閲覧できます。リンクをリセットするとアクセスを取り消せます。', 'tipStorage': 'クラウドストレージがいっぱいになるとストリーミングは停止しますが、記録は続きます。', 'tipConnection': '接続が切れた場合、数分間のデータがバッファされ、接続が戻ると送信されます。ローカルのコピーは常に完全です。', 'learnMore': 'Streamsの詳細'};
  566305:         r1[12] = r3;
  566306:         r3 = {'recordingMechanism': '記録メカニズム', 'recordingWorkflow': '記録ワークフロー', 'timestamps': 'タイムスタンプ', 'clock': '時計', 'microphone': 'マイク', 'location': '位置情報', 'bluetooth': 'Bluetooth', 'customDecoders': 'カスタムデコーダー', 'additionalData': '追加データ', 'camera': 'カメラ', 'watch': 'Apple Watch', 'checkpoint': 'チェックポイント', 'standardisation': '標準化', 'httpPush': 'HTTPプッシュ', 'mqttPublishing': 'MQTT公開', 'mqttSubscription': 'MQTTサブスクリプション', 'pushInterruptions': '中断', 'meshtastic': 'Meshtastic', 'samplingFrequencies': 'サンプリング周波数', 'samplingReference': 'サンプリングリファレンス', 'sensorSections': 'センサーセクション', 'annotationPresets': '注釈プリセット', 'exportShareRestore': 'エクスポート、共有、復元', 'deviceSettings': 'デバイス設定', 'language': '言語', 'manageStreams': 'Streamの管理', 'streamTips': 'Streamのヒント', 'audioIndicator': 'オーディオインジケーター'};
  566307:         r1[16] = r3;
  566308:         r3 = {'confirmBeforeEnding': '終了前に確認', 'confirmBeforeEndingSubtitle': '「記録終了」ボタンをタップしたときにダイアログを表示して、誤入力を防ぎます。', 'smartName': '自動命名', 'smartNameSubtitle': '位置情報センサーが有効な場合、位置に基づいてデータ記録に自動的に名前を付けます。', 'keepAwake': 'スリープ防止', 'keepAwakeSubtitle': '画面をオンに保ち、デバイスのロックを防ぎます。バックグラウンドで動作しない可能性があるカメラとBluetoothデータ記録に便利です。', 'keepAwakeOff': 'オフ', 'keepAwakeOn': 'オン', 'keepAwakeOnDim': 'オン＆ディム', 'keepAwakeOnBlack': 'オン＆ブラック', 'proximityLock': '近接ロック', 'proximityLockSubtitle': '記録中に近接センサーがトリガーされると、スリープ防止がオンの場合でも画面をオフにします。ポケットに入れているときの誤入力を避け、バッテリーを節約します。それ以外の場合は、画面がオンであるかのように動作します。', 'inlinePreview': 'インラインプレビュー', 'inlinePreviewSubtitle': '記録中にライブセンサーデータを表示します。リソースが限られたデバイスではパフォーマンスに影響を与える可能性があります。', 'liveActivity': 'ライブアクティビティ', 'liveActivitySubtitle': 'ロック画面とDynamic Islandに記録タイマーを表示し、注釈や停止のボタンを表示します。ボタンを押すとアプリが開きます。', 'inlinePreviewHistory': 'プレビュー履歴', 'inlinePreviewHistorySubtitle': 'インラインプレビューに表示されるデータ量を制御します。履歴が長いとパフォーマンスが低下する場合があります。', 'inlinePreviewHistory50': '短い', 'inlinePreviewHistory100': '中程度', 'inlinePreviewHistory200': '長い', 'startRecordingOnBoot': '起動時に記録開始', 'startRecordingOnBootSubtitle': 'デバイスの起動時に記録を開始します。長期的なデータ収集に便利です。', 'extraPermissionRequired': '追加の権限が必要', 'extraPermissionMessage': '起動時に記録を開始するには、「最前面に表示」権限を付与する必要があります。次の画面で付与してください。'};
  566309:         r1[17] = r3;
  566310:         r3 = {'workflow': 'ワークフロー', 'workflowSubtitle': 'クラシックモードでは、記録が終了したときにバックグラウンドでデータが保存され、管理とエクスポートが行われます。統合モードでは、名前の変更とエクスポートを求められます。データは常に保存されます。ウォッチアプリで終了したデータ記録は常にクラシックワークフローに従います。', 'workflowClassic': 'クラシック', 'workflowIntegrated': '統合', 'cacheNames': '名前をキャッシュ', 'cacheNamesSubtitle': '統合ワークフローでデータ記録に名前が付けられた場合、名前と位置をキャッシュして、約100m以内で行われた今後のデータ記録がデフォルトでそれを使用するようにします。', 'cannotChangeInStudy': '研究中はワークフロー設定を変更できません。'};
  566311:         r1[18] = r3;
  566312:         r3 = {'humanReadable': '人間が読める形式', 'humanReadableSubtitle': 'エポックナノ秒と経過秒数は常に記録されます。さらに、人間が読める形式でタイムスタンプを記録します。', 'humanReadableSubscription': '人間が読めるタイムスタンプを有効にするには、有料サブスクリプションが必要です。または、エポックタイムスタンプを自分で後処理で解析することもできます。', 'timestampFormat': 'タイムスタンプ形式', 'timestampFormatSubtitle': 'タイムスタンプ列をローカル時間とUTCのどちらにするか。'};
  566313:         r1[19] = r3;
  566314:         r3 = {'infoText': '測定のタイムスタンプの生成方法を選択します。', 'deviceClockSubtitle': 'タイムスタンプにデバイスクロックを使用します。時間の経過とともにずれたり、デバイス間で異なる場合があります。', 'networkTimeProtocolSubtitle': 'タイムスタンプを Network Time Protocol (NTP) サーバーに同期します。デバイス間で測定を揃えるのに便利です。', 'ntpSubscription': 'NTP時間同期を有効にするには、有料サブスクリプションが必要です。'};
  566315:         r1[20] = r3;
  566316:         r3 = {'checkpoint': 'チェックポイントを有効にする', 'checkpointSubtitle': '記録は指定された間隔で、中断なく自動的に分割されます。', 'interval': '間隔', 'hour': '1時間', 'hours': '{{value}}時間', 'backupCallout': 'バックアップと併用すると、長時間の記録を自動的に分割してアップロードできます。手動の操作は不要です。', 'mode': 'タイミング', 'modeRelative': '相対', 'modeTimeOfDay': '時刻', 'modeSubtitle': '相対では、間隔は記録を開始した時点から数えます。時刻では、間隔はこのデバイスの現地時間の午前0時から数えます。', 'scheduleDay': '午前0時', 'scheduleHalfDay': '午前0時と正午', 'scheduleHour': '毎正時', 'scheduleEvery': '午前0時から{{value}}時間ごと'};
  566317:         r1[21] = r3;
  566318:         r3 = {'startStopTone': '開始・停止トーン', 'startStopToneSubtitle': '録音の開始時と停止時にチャイムを再生します。', 'previewStart': '録音開始', 'previewStop': '録音終了', 'intervalTone': 'インターバルリマインダー', 'intervalToneSubtitle': '録音中にリマインダーとして定期的にトーンを再生します。マイクセンサーに干渉する場合があります。', 'toneType': 'トーンタイプ', 'preview': 'トーンを試聴', 'sec': '{{value}}秒', 'min': '{{value}}分', 'custom': 'カスタム', 'change': '変更', 'everySeconds': '{{value}}秒ごと', 'everyMinutes': '{{value}}分ごと', 'intervalPromptTitle': 'インターバル（秒）', 'intervalPromptMessage': '1〜86,400秒（24時間）の間隔を入力してください。', 'invalidInterval': '無効なインターバル', 'invalidIntervalMessage': '1〜86,400の整数を入力してください。'};
  566319:         r1[22] = r3;
  566320:         r3 = {'uncalibratedValues': '未校正値', 'uncalibratedValuesSubtitle': '加速度計・ジャイロスコープ・磁力計のどのストリームを保存するかを選択します。未校正は低レベルの後処理や独自のフュージョン向けの生の値を記録します。他のセンサーや、姿勢・重力などのフュージョンストリームには影響しません。', 'calibratedOnly': '校正済みのみ', 'both': '両方', 'uncalibratedOnly': '未校正のみ', 'uncalibratedOnlyWarning': '校正済みストリームは保存されません。多くのツールはこれらのファイルを前提としています。', 'uncalibratedUnavailableWarning': 'このデバイスには未校正の加速度センサーがないため、加速度データはまったく記録されません。両方または校正済みのみを選択してください。', 'additionalLocationData': '追加の位置情報データ', 'additionalLocationDataSubtitle': 'デフォルトでは、融合された位置情報のみが記録されます。GPS専用とネットワーク専用からの追加測定を記録します。', 'learnMoreLocation': '位置情報データの詳細', 'additionalOrientationData': '追加の向きデータ', 'additionalOrientationDataSubtitle': '有効にすると、次の方向センサーが記録されます：', 'learnMoreOrientation': '向きデータの詳細'};
  566321:         r1[23] = r3;
END SOURCE EXCERPT

### Match 6 (source line 566572)

SOURCE EXCERPT
  566567:         r2[14] = r1;
  566568:         r1 = {'sectionCustomise': 'Anpassen', 'sectionUpgrades': 'Upgrades', 'sectionResources': 'Ressourcen', 'sectionReferences': 'Referenzen', 'sectionSupport': 'Support', 'sectionInfo': 'Info', 'theme': 'Theme', 'colours': 'Farben', 'subscribe': 'Abonnieren', 'subscribeSubtext': 'Zusätzliche kostenpflichtige Funktionen', 'cloud': 'Sensor Logger Cloud', 'cloudSubtext': 'Für Studien, Stories & Backup', 'appIcon': 'App-Symbol', 'appIconSubtext': 'Symbol ändern', 'helpMe': 'Hilfe!', 'helpSubtext': 'Nützliche Dokumentation', 'feedback': 'Feedback', 'feedbackSubtext': 'Helfen Sie, Sensor Logger zu verbessern', 'resources': 'Ressourcen', 'resourcesSubtext': 'Tutorials & Beispielcode', 'whatsNew': 'Neuigkeiten', 'whatsNewSubtext': 'Versionshinweise', 'privacy': 'Datenschutz', 'privacySubtext': 'Kurz gesagt: Ihre Daten bleiben privat', 'terms': 'Nutzungsbedingungen', 'termsSubtext': 'Kurz gesagt: Das Kleingedruckte', 'aboutItem': 'Über', 'aboutSubtext': 'Sensor Logger Website', 'loggerLabsSubtext': 'Weitere Apps entdecken', 'unitReference': 'Einheiten-Referenz', 'unitSubtext': 'Leitfaden zu Einheiten', 'coordinateReference': 'Koordinaten-Referenz', 'coordinateSubtext': 'Leitfaden zu Achsendefinitionen', 'samplingReference': 'Abtast-Referenz', 'samplingSubtext': 'Leitfaden zu Abtastraten', 'deepLinksReference': 'Deeplink-Referenz', 'deepLinksSubtextIos': 'Automatisieren mit iOS Shortcuts', 'deepLinksSubtextAndroid': 'Für einfache Automatisierung', 'skills': 'Skills', 'skillsSubtext': 'Für KI- und Coding-Agenten', 'sandboxSubtext': 'Minispiele und Experimente', 'zooSubtext': 'Open-Source-Algorithmen', 'emailSupport': 'E-Mail-Support', 'emailSubtext': 'Für Pro & Ultimate Benutzer', 'versionBuild': 'Version %{version} Build %{build}', 'update': 'Aktualisieren', 'moreInspiration': 'Mehr Inspiration', 'physicist': 'Physiker', 'reservedColours': 'Reservierte Farben', 'reservedColoursMessage': 'Diese Farbe ist Abonnenten vorbehalten. Abonnieren Sie Sensor Logger, um diese Farbe freizuschalten.', 'language': 'Sprache', 'languageSubtext': 'Sprache ändern', 'healthCheck': 'Gesundheitscheck', 'healthCheckSubtext': 'Aufzeichnungsprobleme diagnostizieren'};
  566569:         r2[15] = r1;
  566570:         r1 = {'waitingForData': 'Warten auf Daten', 'waitingForDataSubtitle': 'Warten auf Werte von den Sensoren.', 'noPlottableData': 'Keine darstellbaren Daten', 'noPlottableDataSubtitle': 'Diese Bluetooth-Daten enthalten keine darstellbaren Felder.', 'selectData': 'Daten auswählen', 'samples': 'Proben', 'connectingDevice': 'Verbinde Gerät für zusätzliche Daten.', 'totalAccelerationWarning': 'Sensor Logger zeigt die Gesamtbeschleunigung (einschließlich Schwerkraft) an, da Ihrem Gerät die Sensoren fehlen, um die Beschleunigung ohne Schwerkraft aufzuzeichnen.', 'compassCalibrationWarning': "Sowohl 'Kompass-Kalibrierung' als auch 'Bewegungs-Kalibrierung & Entfernung' müssen in Einstellungen > Datenschutz & Sicherheit > Ortungsdienste > Systemdienste aktiviert sein, sonst werden Daten als 0 gemeldet oder die Dateien sind leer.", 'latestReadings': 'Neueste Messwerte', 'waitingForSensor': 'Warten auf Daten vom Sensor...', 'liveReadings': 'Live-Messwerte von diesem Sensor werden unten angezeigt.', 'decodedData': 'Dekodierte Daten', 'waitingForAdditional': 'Warten auf zusätzliche Daten vom Sensor...', 'decodedInfo': 'Folgende Informationen dekodiert. Tippen zum Kopieren.', 'deviceInformation': 'Geräteinformationen', 'deviceInformationDescription': 'Vom verbundenen Gerät ausgelesen.', 'sensorInformation': 'Sensor-Informationen', 'sensorInfoDescription': 'Der Gerätehersteller hat folgende Informationen zu diesem Sensor bereitgestellt. Tippen zum Kopieren.', 'bluetoothResources': 'Bluetooth-Ressourcen', 'analysisResources': 'Analyse-Ressourcen', 'cameraPermission': 'Warten auf Kamera. Überprüfen Sie die Kameraberechtigung von Sensor Logger in der Einstellungen-App, wenn dies anhält.', 'instantaneous': 'Momentan', 'rollingAverage': 'Gleitender Durchschnitt', 'description': 'Beschreibung', 'importantNotes': 'Wichtige Hinweise', 'watchConnectionReliability': 'Wie verbessere ich die Watch-Verbindungszuverlässigkeit?', 'sampling': 'Abtastung', 'settingShortcuts': 'Einstellungs-Shortcuts', 'units': 'Einheiten', 'viewUnitReference': 'Einheiten-Referenz anzeigen', 'viewCoordinateReference': 'Koordinaten-Referenz anzeigen', 'standardisationEnabled': 'Einheiten- und Koordinaten-Standardisierung ist aktiviert. Tippen zum Lernen.'};
  566571:         r2[16] = r1;
  566572:         r1 = {'startRecording': 'Aufnahme starten', 'end': 'Beenden', 'endRecording': 'Aufn. beenden', 'paused': 'Pausiert', 'seconds': 'Sekunden', 'note': 'Hinweis:', 'httpPush': 'HTTP Push', 'httpPushDataDropped': 'HTTP Push: Daten verworfen', 'skipWriting': 'Nur Streamen, keine lokale Aufnahme', 'mqtt': 'MQTT', 'mqttPush': 'MQTT Push', 'mqttPushDataDropped': 'MQTT Push: Daten verworfen', 'pushInterruptionNotificationBody': 'Daten kommen nicht an. Prüfe deine Verbindung und deinen Server.', 'mqttSubscribe': 'MQTT Subscribe', 'meshtasticPush': 'Meshtastic Push', 'meshtasticPushLastSent': 'Meshtastic Push (zuletzt gesendet %{time})', 'coordinatesCloaked': 'Koordinaten verborgen', 'checkpointEnabledHour': 'Checkpoint jede Stunde aktiviert', 'checkpointEnabledHours': 'Checkpoint alle %{value} Stunden aktiviert', 'checkpointEnabledSchedule': 'Checkpoint aktiviert: %{value}', 'ntpEnabled': 'NTP aktiviert', 'locationPrewarming': 'Location-Vorwärmung (Wartet)', 'locationPrewarmingAccuracy': 'Location-Vorwärmung (±%{accuracy} m)', 'oneRuleEnabled': '1 Regel aktiviert', 'nRulesEnabled': '%{count} Regeln aktiviert', 'endRecordingConfirm': 'Möchten Sie diese Aufnahmesitzung wirklich beenden?', 'continueRecording': 'Aufnahme fortsetzen', 'recordingTapToWake': 'Aufnahme läuft (Tippen zum Aufwecken)', 'endNow': 'Jetzt beenden', 'renameRecording': 'Aufnahme umbenennen', 'saveAndExport': 'Speichern & Exportieren', 'annotations': 'Anmerkungen', 'annotationPanelHint': 'Tippen Sie auf eine Voreinstellung, um eine mit Zeitstempel versehene Anmerkung zu protokollieren, oder geben Sie eine benutzerdefinierte ein.', 'annotationPanelCustomiseHint': 'Voreinstellungen in den Einstellungen anpassen.', 'custom': 'Eingabe', 'addCustomAnnotation': 'Benutzerdefinierte Anmerkung hinzufügen', 'addAnnotationMessage': 'Notieren Sie einen Kommentar, der mit Zeitstempel %{time} und Druckdauer %{duration}ms verknüpft ist. Leer lassen, um nur den Zeitstempel zu markieren.', 'problematicPermission': 'Problematische Berechtigung', 'locationPermissionMessage': 'Der Standortzugriff sollte für kontinuierliche Hintergrundmessungen auf Immer eingestellt sein oder zumindest auf Während der App-Nutzung für Vordergrundaufnahmen.', 'sensorPermissionMessage': 'Bitte aktivieren Sie die Berechtigung für diesen Sensor in der Einstellungen-App.', 'orientationOffset': 'Orientierungs-Offset', 'orientationOffsetMessage': 'Setzt die Winkelwerte für Kalibrierungs- oder Montagezwecke auf Null. Wird wirksam, sobald Auf Null setzen angetippt wird, und dauert bis zum Ende dieser Aufnahmesitzung. Beeinflusst keine anderen Sensoren und ändert keine vorherigen Orientierungsmesswerte.', 'setZero': 'Auf Null setzen', 'cameraControls': 'Kamera-Steuerung', 'cameraControlsLarge': 'Tippen Sie überall auf die Vorschau zum Fokussieren, Pinch zum Zoomen. Verwenden Sie den Belichtungsregler zur Helligkeitsanpassung.', 'cameraControlsSmall': 'Tippen Sie überall auf die Vorschau zum Fokussieren, Pinch zum Zoomen. Erweitern Sie die Kamera, um Belichtungssteuerungen zu sehen.', 'tapToExpand': 'Tippen zum Erweitern', 'keepAwakeAlert': 'Bildschirm aktiv halten', 'keepAwakeAlertMessage': 'Dieser Sensor funktioniert möglicherweise nicht zuverlässig, wenn der Bildschirm ausgeschaltet ist. Möchten Sie den Bildschirm während der Aufnahme eingeschaltet lassen? Sie können dies später in den Einstellungen ändern.', 'keepAwakeNo': 'Nein, danke', 'keepAwakeYes': 'Bildschirm an & dimmen', 'serverError': 'Serverfehler', 'serverErrorMessage': 'Der HTTP-Push-Server hat mit einer Fehlermeldung geantwortet: %{message}.', 'serverErrorCode': 'Der HTTP-Push-Server hat mit Code 499 geantwortet, was auf einen serverseitigen Fehler hinweist', 'maxRecordingsReached': 'Maximale Anzahl gespeicherter Aufnahmen erreicht', 'maxRecordingsMessage': 'Sensor Logger kann kostenlos für bis zu 10 lokal gespeicherte Aufnahmen verwendet werden. Um kostenlos fortzufahren, exportieren und löschen Sie einige Ihrer vorhandenen Aufnahmen. Alternativ erwägen Sie ein Upgrade auf ein kostenpflichtiges Abonnement, das die Speicherung unbegrenzter Aufnahmen und andere zusätzliche Funktionen freischaltet.', 'noSensorsEnabled': 'Keine Sensoren aktiviert', 'noSensorsMessage': 'Für diese Aufnahme sind keine Sensoren aktiviert. Schalten Sie die Sensoren ein, von denen Sie Daten protokollieren möchten.', 'watchDisconnected': 'Watch getrennt', 'watchDisconnectedMessage': 'Watch-Messungen werden nicht aufgezeichnet, bis die Begleit-Watch-App geöffnet wird.', 'batteryLevelLow': 'Niedriger Batteriestand', 'batteryLevelMessage': 'Der Batteriestand beträgt %{level}%. Sensor Logger kann während der Aufnahme viel Strom verbrauchen.', 'lowStorageSpace': 'Wenig Speicherplatz', 'lowStorageMessage': 'Auf diesem Gerät ist nur noch begrenzter Speicherplatz verfügbar, Sie sollten Speicherplatz freigeben.', 'notConnectedInternet': 'Nicht mit dem Internet verbunden', 'notConnectedMessage': 'Diese Aufnahme wird nur lokal gespeichert. Um zur Studie beizutragen, sollten Sie sie später von der Aufnahmen-Seite hochladen.', 'uploadRecording': 'Aufnahme hochladen', 'uploadToCloud': 'Laden Sie die Aufnahme in die Sensor Logger Cloud hoch, damit der Studienforscher sie später herunterladen kann.', 'uploadToBucket': 'Laden Sie die Aufnahme in einen Speicher-Bucket hoch, den der Forscher eingerichtet hat.', 'uploadNow': 'Jetzt hochladen', 'uploadAndDelete': 'Hochladen und Löschen', 'uploadAndDeleteMessage': 'Diese Aufnahme wird nach dem erfolgreichen Hochladen von Ihrem Gerät gelöscht.', 'uploadInstructions': 'Upload-Anweisungen', 'uploadInstructionsDefault': 'Der Studienforscher hat keine Upload-Anweisungen bereitgestellt. Sie können den Studienforscher für weitere Informationen kontaktieren.', 'unknownDelivery': 'Unbekannter Zustellmechanismus', 'unknownDeliveryMessage': 'Der Studienforscher hat einen unbekannten Zustellmechanismus angegeben. Sie können den Studienforscher für weitere Informationen kontaktieren.', 'mqttError': 'MQTT-Fehler', 'mqttErrorMessage': 'Beim Einrichten des MQTT-Clients ist ein Fehler aufgetreten: %{error}', 'installWatchApp': 'Watch-App holen', 'installWearOSApp': 'WearOS-App holen', 'watchConnected': 'Watch verbunden', 'clear': 'Löschen', 'scanning': 'Scannen', 'scan': 'Scannen', 'potentialConfigIssues': 'Mögliche Konfigurationsprobleme', 'tapToScanDevices': 'Tippen, um nach einzelnen Geräten zu suchen', 'sensorEnabled': 'Aktiviert', 'sensorDisabled': 'Deaktiviert', 'offRoute': 'Abseits der Route', 'allBluetoothSensors': 'Alle Bluetooth-Sensoren', 'bluetoothUpgradeMessage': 'Upgrade, um alle Bluetooth-Sensoren gleichzeitig aufzuzeichnen, oder scannen und aktivieren Sie einzelne Sensoren kostenlos.', 'recoveredStudyTitle': 'Wiederhergestellte Aufzeichnung', 'recoveredStudyMessage': 'Wir haben eine Aufzeichnung aus Ihrer letzten Studie-Sitzung gefunden.', 'hintBar': null, 'sectionTitles': null};
  566573:         r3 = {'studyActive': 'Studie aktiv', 'studyActiveMessage': 'Teilnahme an "%{studyName}". Einstellungen sind vorgeschrieben. Tippen für mehr.', 'studySettingsLocked': 'Die Konfiguration hier wird vom Studienleiter vorgegeben. Verlassen Sie die Studie, um diese zu ändern.', 'exporting': 'Aufnahme wird exportiert...', 'uploading': 'Aufnahme wird hochgeladen: %{progress}%', 'keepAppOpen': 'Halten Sie die App geöffnet, bis der Upload abgeschlossen ist.'};
  566574:         r1[93] = r3;
  566575:         r3 = {'inertialSensors': 'Inertialsensoren', 'nonInertialSensors': 'Nicht-Inertialsensoren', 'vision': 'Vision', 'watch': 'Uhr', 'otherSensors': 'Andere Sensoren', 'deviceProperties': 'Geräteeigenschaften', 'bluetoothBeacons': 'Bluetooth-Beacons'};
  566576:         r1[94] = r3;
  566577:         r2[17] = r1;
  566578:         r1 = {'language': 'Sprache', 'troubleshooting': 'Zur Fehlerbehebung tippen Sie auf tszheichoi.com/sensorloggerhelp', 'resetToDefaults': 'Auf Standardwerte zurücksetzen', 'restoreSettingsTitle': 'Einstellungen auf Standardwerte zurücksetzen', 'restoreSettingsMessage': 'Möchten Sie wirklich alle Einstellungen auf die Standardwerte zurücksetzen? Ihre gesammelten Daten werden davon nicht beeinflusst.', 'restore': 'Zurücksetzen', 'sendPhotos': 'Bilder senden', 'sendPhotosSubtitle': 'Bilder in die Nutzdaten einschließen, wenn die Kamera aktiviert ist. Bilder werden als base64-String der JPEG-Bytes kodiert. Videomodus wird nicht unterstützt.', 'streamDescription': 'Während der Aufnahme werden die Daten an die Sensor Logger Cloud gestreamt. Dort können Sie sie live in Mission Control verfolgen und während und nach der Aufnahme als stündliche ZIP-Dateien herunterladen.', 'streamEnableSubtitle': 'Jede Aufnahme erhält einen privaten Link zu ihrem Stream. Jeder mit dem Link kann ihn sehen, und er zählt zu Ihrem Cloud-Speicher.', 'streamSendImagesSubtitle': 'Bilder in den Stream aufnehmen, wenn die Kamera aktiviert ist. Videomodus wird nicht unterstützt.', 'manageStreamsDescription': 'Öffnen Sie die Details einer Aufnahme, um ihren Stream anzusehen, zu teilen oder zu löschen. Um alle Ihre Streams zu sehen, auch die von Aufnahmen, die von diesem Gerät gelöscht wurden, bestätigen Sie eine E-Mail-Adresse in der Sensor Logger Cloud und besuchen Sie dann sensorlogger.app/account mit dieser E-Mail.', 'stream': null, 'skipWritingTitle': 'Nicht lokal speichern', 'skipWritingSubtitle': 'Daten nicht auf dem Gerät speichern, um Speicherplatz zu sparen, und nur an den Server streamen. Daten gehen verloren, wenn die Übertragung fehlschlägt.', 'paid': 'Bezahlt', 'sectionTitle': null, 'recordingMechanism': null, 'workflow': null, 'timestamps': null, 'clock': null, 'checkpoint': null, 'audioIndicator': null, 'additionalData': null, 'watch': null, 'camera': null, 'microphone': null, 'location': null, 'bluetooth': null, 'export': null, 'annotationPresets': null, 'samplingFrequencies': null, 'standardisation': null, 'sensorFusion': null, 'orderSensors': null, 'samplingReference': null, 'subscribersOnly': 'Diese Funktion ist nur für Abonnenten verfügbar.', 'pushInterruptions': null};
  566579:         r3 = {'enable': 'Stream aktivieren', 'storageExplanation': 'Gespeicherte Streams zählen zu Ihrem Cloud-Speicher.', 'tipAccess': 'Live online in Mission Control ansehen. Stündliche Dateien herunterladen oder über eine API auf alles zugreifen.', 'tipPrivacy': 'Streams sind privat, aber jeder mit dem Link kann sie ansehen, während und nach der Aufnahme. Setzen Sie den Link zurück, um den Zugriff zu entziehen.', 'tipStorage': 'Wenn Ihr Cloud-Speicher voll ist, stoppt das Streaming, aber Ihre Aufnahme läuft weiter.', 'tipConnection': 'Bricht die Verbindung ab, werden einige Minuten an Daten zwischengespeichert und gesendet, sobald sie wieder besteht. Die lokale Kopie ist immer vollständig.', 'learnMore': 'Mehr über Streams erfahren'};
  566580:         r1[12] = r3;
  566581:         r3 = {'recordingMechanism': 'Aufnahmemechanismus', 'recordingWorkflow': 'Aufnahme-Workflow', 'timestamps': 'Zeitstempel', 'clock': 'Uhr', 'microphone': 'Mikrofon', 'location': 'Standort', 'bluetooth': 'Bluetooth', 'customDecoders': 'Benutzerdefinierte Decoder', 'additionalData': 'Zusätzliche Daten', 'camera': 'Kamera', 'watch': 'Apple Watch', 'checkpoint': 'Checkpoint', 'standardisation': 'Standardisierung', 'httpPush': 'HTTP-Push', 'mqttPublishing': 'MQTT-Veröffentlichung', 'mqttSubscription': 'MQTT-Abonnement', 'pushInterruptions': 'Unterbrechungen', 'meshtastic': 'Meshtastic', 'samplingFrequencies': 'Abtastfrequenzen', 'samplingReference': 'Abtast-Referenz', 'sensorSections': 'Sensor-Sektionen', 'annotationPresets': 'Anmerkungs-Voreinstellungen', 'exportShareRestore': 'Export, Teilen & Wiederherstellen', 'deviceSettings': 'Geräteeinstellungen', 'language': 'Sprache', 'manageStreams': 'Streams verwalten', 'streamTips': 'Stream-Tipps', 'audioIndicator': 'Audio-Indikator'};
  566582:         r1[16] = r3;
  566583:         r3 = {'confirmBeforeEnding': 'Vor Beendigung bestätigen', 'confirmBeforeEndingSubtitle': 'Zeigt einen Dialog beim Tippen auf die Schaltfläche "Aufnahme beenden" an, um versehentliche Eingaben zu verhindern.', 'smartName': 'Intelligenter Name', 'smartNameSubtitle': 'Benennt Aufnahmen automatisch basierend auf dem Standort, wenn der Standortsensor aktiviert ist.', 'keepAwake': 'Wach halten', 'keepAwakeSubtitle': 'Hält den Bildschirm an und verhindert, dass das Gerät gesperrt wird. Nützlich für Kamera- und Bluetooth-Aufnahmen, die möglicherweise nicht im Hintergrund funktionieren.', 'keepAwakeOff': 'Aus', 'keepAwakeOn': 'Ein', 'keepAwakeOnDim': 'Ein & Abdunkeln', 'keepAwakeOnBlack': 'Ein & Schwarz', 'proximityLock': 'Näherungssperre', 'proximityLockSubtitle': 'Schaltet den Bildschirm aus, auch wenn Wach halten aktiviert ist, während der Aufnahme, wenn der Näherungssensor ausgelöst wird. Vermeiden Sie versehentliche Eingaben und sparen Sie Batterie, wenn das Telefon in der Tasche ist. Verhält sich ansonsten, als ob der Bildschirm eingeschaltet wäre.', 'inlinePreview': 'Inline-Vorschau', 'inlinePreviewSubtitle': 'Zeigt Live-Sensordaten während der Aufnahme an. Kann die Leistung auf ressourcenbeschränkten Geräten beeinträchtigen.', 'liveActivity': 'Live-Aktivität', 'liveActivitySubtitle': 'Zeigt den Aufnahme-Timer auf dem Sperrbildschirm und in der Dynamic Island, mit Tasten zum Annotieren oder Beenden. Die Tasten öffnen die App.', 'inlinePreviewHistory': 'Vorschauverlauf', 'inlinePreviewHistorySubtitle': 'Steuert, wie viele Daten in der Inline-Vorschau angezeigt werden. Ein längerer Verlauf kann die Leistung beeinträchtigen.', 'inlinePreviewHistory50': 'Kurz', 'inlinePreviewHistory100': 'Mittel', 'inlinePreviewHistory200': 'Lang', 'startRecordingOnBoot': 'Aufnahme beim Booten starten', 'startRecordingOnBootSubtitle': 'Startet die Aufnahme, wenn das Gerät hochfährt. Nützlich für langfristige Datenerfassung.', 'extraPermissionRequired': 'Zusätzliche Berechtigung erforderlich', 'extraPermissionMessage': "Um die Aufnahme beim Booten zu starten, muss die Berechtigung 'Über anderen Apps anzeigen' erteilt werden. Bitte erteilen Sie sie auf dem folgenden Bildschirm."};
  566584:         r1[17] = r3;
  566585:         r3 = {'workflow': 'Workflow', 'workflowSubtitle': 'Im klassischen Modus werden Daten im Hintergrund gespeichert, um sie zu verwalten und zu exportieren, wenn eine Aufnahme endet. Im integrierten Modus werden Sie aufgefordert, umzubenennen und zu exportieren. Daten werden immer gespeichert. Aufnahmen, die in der Watch-App beendet wurden, folgen immer dem klassischen Workflow.', 'workflowClassic': 'Klassisch', 'workflowIntegrated': 'Integriert', 'cacheNames': 'Namen zwischenspeichern', 'cacheNamesSubtitle': 'Wenn einer Aufnahme im integrierten Workflow ein Name gegeben wird, speichert das System den Namen und den Standort zwischen, sodass zukünftige Aufnahmen innerhalb von ~100m standardmäßig darauf zurückgreifen.', 'cannotChangeInStudy': 'Sie können die Workflow-Einstellungen nicht ändern, während Sie in einer Studie sind.'};
  566586:         r1[18] = r3;
  566587:         r3 = {'humanReadable': 'Lesbar', 'humanReadableSubtitle': 'Epochen-Nanosekunden und verstrichene Sekunden werden immer protokolliert. Zusätzlich Zeitstempel im lesbaren Format protokollieren.', 'humanReadableSubscription': 'Sie benötigen ein kostenpflichtiges Abonnement, um lesbare Zeitstempel zu aktivieren. Alternativ können Sie die Epochen-Zeitstempel in der Nachbearbeitung selbst parsen.', 'timestampFormat': 'Zeitstempel-Format', 'timestampFormatSubtitle': 'Ob die Zeitstempelspalte in Ortszeit oder UTC sein soll.'};
  566588:         r1[19] = r3;
  566589:         r3 = {'infoText': 'Wählen Sie, wie Zeitstempel für Messungen erzeugt werden.', 'deviceClockSubtitle': 'Verwenden Sie die Geräteuhr für Zeitstempel. Kann im Laufe der Zeit abweichen oder zwischen Geräten variieren.', 'networkTimeProtocolSubtitle': 'Synchronisieren Sie Zeitstempel mit einem Network Time Protocol (NTP) Server. Nützlich für die Ausrichtung von Messungen über Geräte hinweg.', 'ntpSubscription': 'Sie benötigen ein kostenpflichtiges Abonnement, um die NTP-Zeitsynchronisation zu aktivieren.'};
  566590:         r1[20] = r3;
  566591:         r3 = {'checkpoint': 'Checkpoint aktivieren', 'checkpointSubtitle': 'Aufnahmen werden im angegebenen Intervall automatisch und ohne Unterbrechung aufgeteilt.', 'interval': 'Intervall', 'hour': '1 Stunde', 'hours': '{{value}} Stunden', 'backupCallout': 'Zusammen mit Backup verwenden, um lange Aufnahmen automatisch aufzuteilen und hochzuladen, ohne manuelle Schritte.', 'mode': 'Zeitpunkt', 'modeRelative': 'Relativ', 'modeTimeOfDay': 'Uhrzeit', 'modeSubtitle': 'Bei Relativ wird das Intervall ab dem Start der Aufnahme gezählt. Bei Uhrzeit wird das Intervall ab Mitternacht in der lokalen Zeit dieses Geräts gezählt.', 'scheduleDay': 'um Mitternacht', 'scheduleHalfDay': 'um Mitternacht und um 12 Uhr mittags', 'scheduleHour': 'zu jeder vollen Stunde', 'scheduleEvery': 'alle {{value}} Stunden ab Mitternacht'};
  566592:         r1[21] = r3;
  566593:         r3 = {'startStopTone': 'Start- & Stopp-Ton', 'startStopToneSubtitle': 'Spielt einen Klang ab, wenn die Aufnahme startet und stoppt.', 'previewStart': 'Aufnahmestart', 'previewStop': 'Aufnahmeende', 'intervalTone': 'Intervall-Erinnerung', 'intervalToneSubtitle': 'Spielt während der Aufnahme regelmäßig einen Ton als Erinnerung ab. Kann den Mikrofonsensor beeinträchtigen.', 'toneType': 'Tonart', 'preview': 'Ton anhören', 'sec': '{{value}}s', 'min': '{{value}}m', 'custom': 'Benutzerdefiniert', 'change': 'Ändern', 'everySeconds': 'Alle {{value}} Sekunden', 'everyMinutes': 'Alle {{value}} Minuten', 'intervalPromptTitle': 'Intervall (Sekunden)', 'intervalPromptMessage': 'Geben Sie ein Intervall zwischen 1 und 86.400 Sekunden (24 Stunden) ein.', 'invalidInterval': 'Ungültiges Intervall', 'invalidIntervalMessage': 'Bitte geben Sie eine ganze Zahl zwischen 1 und 86.400 ein.'};
  566594:         r1[22] = r3;
  566595:         r3 = {'uncalibratedValues': 'Unkalibrierte Werte', 'uncalibratedValuesSubtitle': 'Wählen Sie, welche Datenströme von Beschleunigungsmesser, Gyroskop und Magnetometer gespeichert werden. Unkalibriert protokolliert Rohwerte für Low-Level-Nachverarbeitung oder eigene Sensorfusion. Andere Sensoren und fusionierte Datenströme wie Orientierung und Schwerkraft sind nicht betroffen.', 'calibratedOnly': 'Nur Kalibriert', 'both': 'Beide', 'uncalibratedOnly': 'Nur Unkalibriert', 'uncalibratedOnlyWarning': 'Kalibrierte Datenströme werden nicht gespeichert. Die meisten Tools erwarten diese Dateien.', 'uncalibratedUnavailableWarning': 'Dieses Gerät hat keinen unkalibrierten Beschleunigungssensor, daher werden gar keine Beschleunigungsdaten aufgezeichnet. Wählen Sie Beide oder Nur Kalibriert.', 'additionalLocationData': 'Zusätzliche Standortdaten', 'additionalLocationDataSubtitle': 'Standardmäßig wird nur die fusionierte Position protokolliert. Protokollieren Sie zusätzliche Messungen nur von GPS und nur vom Netzwerk.', 'learnMoreLocation': 'Mehr über Standortdaten erfahren', 'additionalOrientationData': 'Zusätzliche Orientierungsdaten', 'additionalOrientationDataSubtitle': 'Wenn aktiviert, werden folgende Orientierungssensoren aufgezeichnet:', 'learnMoreOrientation': 'Mehr über Orientierungsdaten erfahren'};
  566596:         r1[23] = r3;
END SOURCE EXCERPT

