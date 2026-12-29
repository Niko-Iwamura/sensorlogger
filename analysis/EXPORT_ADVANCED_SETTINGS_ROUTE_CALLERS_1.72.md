# Sensor Logger Android 1.72 — Export advanced-settings route/caller audit

**Evidence:** checked-in 1.72 Hermes pseudo-source. The pseudo-source is reconstructed output; it is navigational evidence, not original JavaScript. This audit does not claim a device navigation test.

Pseudo-source lines: 1552155

## Function marker inventory

- Original name: ExportScreen: 1374671
- Original name: AggregationSettingsScreen: 1054490
- Original name: ParquetSettingsScreen: 1056940

## ExportScreen occurrence 1 — source line 1374671

~~~text
 1374653:                 r7 = _closure0_slot12;
 1374654:                 r9 = r7.PlusProBadge;
 1374655:                 r7 = {'accentColor': null, 'navigation': null, 'subscription': null, 'style': null, 'logReason': 'Upgrade button for naming pattern'};
 1374656:                 r7[0] = r14;
 1374657:                 r7[1] = r13;
 1374658:                 r7[2] = r12;
 1374659:                 r12 = {'marginRight': 0};
 1374660:                 r7[3] = r12;
 1374661:                 r7 = r11.bind(r1)(r9, r7);
 1374662:                 r9 = 'Naming Pattern';
 1374663:                 r2 = r10 === r9;
 1374664:                 r7 = r8.bind(r1)(r2, r7);
 1374665:                 r6[2] = r7;
 1374666:                 r3[1] = r6;
 1374667:                 r3 = r5.bind(r1)(r4, r3);
 1374668:                 return r3;
 1374669:             };
 1374670:             var _closure0_slot21 = r5;
 1374671:             r5 = function(a0) { // Original name: ExportScreen, environment: r3
 1374672:                 _fun20987: for(var _fun20987_ip = 0; ; ) switch(_fun20987_ip) {
 1374673: case 0:
 1374674:                     r7 = a0;
 1374675:                     r9 = r7.route;
 1374676:                     r7 = r7.navigation;
 1374677:                     var _closure1_slot0 = r7;
 1374678:                     r2 = undefined;
 1374679:                     var _closure1_slot1 = r2;
 1374680:                     var _closure1_slot2 = r2;
 1374681:                     var _closure1_slot3 = r2;
 1374682:                     var _closure1_slot4 = r2;
 1374683:                     var _closure1_slot5 = r2;
 1374684:                     var _closure1_slot6 = r2;
 1374685:                     var _closure1_slot7 = r2;
 1374686:                     var _closure1_slot8 = r2;
 1374687:                     var _closure1_slot9 = r2;
 1374688:                     var _closure1_slot10 = r2;
 1374689:                     r14 = _closure0_slot7;
 1374690:                     r8 = r14.useStore;
 1374691:                     r8 = r8.bind(r2)();
 1374692:                     r11 = r8;
 1374693:                     r10 = r11[Symbol.iterator];
 1374694:                     r11 = r10().next;
 1374695:                     r8 = r11;
 1374696:                     r8 = r8().value;
 1374697:                     r12 = r10;
 1374698:                     r1 = r12 === r2;
 1374699:                     r13 = undefined;
 1374700:                     if(r1) { _fun20987_ip = 108; continue _fun20987 }
 1374701: case 105:
 1374702:                     r13 = r8;
 1374703: case 108:
 1374704:                     _closure1_slot1 = r13;
 1374705:                     r8 = undefined;
 1374706:                     if(r1) { _fun20987_ip = 142; continue _fun20987 }
 1374707: case 117:
 1374708:                     r11 = r11().value;
 1374709:                     r12 = r10;
 1374710:                     r4 = r12 === r2;
 1374711:                     r8 = undefined;
 1374712:                     r1 = r4;
 1374713:                     if(r4) { _fun20987_ip = 142; continue _fun20987 }
 1374714: case 136:
 1374715:                     r8 = r11;
 1374716:                     r1 = r4;
 1374717: case 142:
 1374718:                     _closure1_slot2 = r8;
 1374719:                     if(r1) { _fun20987_ip = 152; continue _fun20987 }
 1374720: case 149:
 1374721:                     r10.return();
 1374722: case 152:
 1374723:                     r10 = r14.getAccentColor;
 1374724:                     r29 = r10.bind(r2)(r13);
 1374725:                     _closure1_slot3 = r29;
 1374726:                     r10 = _closure0_slot3;
 1374727:                     r11 = r10.useState;
 1374728:                     r4 = false;
 1374729:                     r12 = r11.bind(r10)(r4);
 1374730:                     r15 = r12;
 1374731:                     r11 = r15[Symbol.iterator];
 1374732:                     r15 = r11().next;
 1374733:                     r12 = r15;
 1374734:                     r12 = r12().value;
 1374735:                     r16 = r11;
 1374736:                     r1 = r16 === r2;
 1374737:                     r26 = undefined;
 1374738:                     if(r1) { _fun20987_ip = 211; continue _fun20987 }
 1374739: case 208:
 1374740:                     r26 = r12;
 1374741: case 211:
 1374742:                     _closure1_slot4 = r26;
 1374743:                     r12 = undefined;
 1374744:                     if(r1) { _fun20987_ip = 245; continue _fun20987 }
 1374745: case 220:
 1374746:                     r15 = r15().value;
 1374747:                     r16 = r11;
 1374748:                     r3 = r16 === r2;
 1374749:                     r12 = undefined;
 1374750:                     r1 = r3;
 1374751:                     if(r3) { _fun20987_ip = 245; continue _fun20987 }
 1374752: case 239:
 1374753:                     r12 = r15;
 1374754:                     r1 = r3;
 1374755: case 245:
 1374756:                     _closure1_slot5 = r12;
 1374757:                     if(r1) { _fun20987_ip = 255; continue _fun20987 }
 1374758: case 252:
 1374759:                     r11.return();
 1374760: case 255:
 1374761:                     r12 = r10.useState;
 1374762:                     r11 = {'name': null, 'format': null};
 1374763:                     r15 = r14.getFileName;
 1374764:                     r15 = r15.bind(r2)(r13);
 1374765:                     r11[0] = r15;
 1374766:                     r14 = r14.getFileFormat;
 1374767:                     r14 = r14.bind(r2)(r13);
 1374768:                     r11[1] = r14;
 1374769:                     r12 = r12.bind(r10)(r11);
 1374770:                     r15 = r12;
 1374771:                     r11 = r15[Symbol.iterator];
 1374772:                     r15 = r11().next;
 1374773:                     r12 = r15;
 1374774:                     r14 = r12().value;
 1374775:                     r12 = r11;
 1374776:                     r1 = r12 === r2;
 1374777:                     r12 = undefined;
 1374778:                     if(r1) { _fun20987_ip = 329; continue _fun20987 }
 1374779: case 326:
 1374780:                     r12 = r14;
 1374781: case 329:
 1374782:                     _closure1_slot6 = r12;
 1374783:                     r14 = undefined;
 1374784:                     if(r1) { _fun20987_ip = 363; continue _fun20987 }
 1374785: case 338:
 1374786:                     r15 = r15().value;
 1374787:                     r16 = r11;
 1374788:                     r3 = r16 === r2;
 1374789:                     r14 = undefined;
 1374790:                     r1 = r3;
 1374791:                     if(r3) { _fun20987_ip = 363; continue _fun20987 }
 1374792: case 357:
 1374793:                     r14 = r15;
 1374794:                     r1 = r3;
 1374795: case 363:
 1374796:                     _closure1_slot7 = r14;
 1374797:                     if(r1) { _fun20987_ip = 373; continue _fun20987 }
 1374798: case 370:
 1374799:                     r11.return();
 1374800: case 373:
 1374801:                     r11 = r9.params;
 1374802:                     r27 = r11.recordings;
 1374803:                     _closure1_slot8 = r27;
 1374804:                     r21 = r11.hintTitle;
 1374805:                     r20 = r11.hintMessage;
 1374806:                     r1 = null;
 1374807:                     r3 = r9 == r1;
 1374808:                     r14 = undefined;
 1374809:                     if(r3) { _fun20987_ip = 431; continue _fun20987 }
 1374810: case 411:
 1374811:                     r9 = r9.params;
 1374812:                     r1 = r9 == r1;
 1374813:                     r14 = undefined;
 1374814:                     if(r1) { _fun20987_ip = 431; continue _fun20987 }
 1374815: case 425:
 1374816:                     r14 = r9.fromScreen;
 1374817: case 431:
 1374818:                     r11 = r27.reduce;
 1374819:                     r0 = 0;
 1374820:                     r9 = function(a0, a1) {
 1374821:                         _fun29981: for(var _fun29981_ip = 0; ; ) switch(_fun29981_ip) {
 1374822: case 0:
 1374823:                             r2 = global;
 1374824:                             r5 = r2.Math;
 1374825:                             r4 = r5.abs;
 1374826:                             r2 = a1;
 1374827:                             r2 = r2.duration;
 1374828:                             r1 = null;
 1374829:                             if(!(r2 == r1)) { _fun29981_ip = 30; continue _fun29981 }
 1374830: case 28:
 1374831:                             r2 = 0;
 1374832: case 30:
 1374833:                             r3 = a0;
 1374834:                             r2 = r4.bind(r5)(r2);
 1374835:                             r2 = r3 + r2;
 1374836:                             return r2;
 1374837:                         }
 1374838:                     };
 1374839:                     r9 = r11.bind(r27)(r9, r0);
 1374840:                     r1 = _closure0_slot16;
 1374841:                     r6 = r9 > r1;
 1374842:                     _closure1_slot9 = r6;
 1374843:                     r9 = _closure0_slot13;
 1374844:                     r9 = r9.useSafeAreaInsets;
 1374845:                     r16 = r9.bind(r2)();
 1374846:                     r9 = global;
 1374847:                     r15 = r9.Math;
 1374848:                     r11 = r15.max;
 1374849:                     r9 = r16.bottom;
 1374850:                     r0 = 30;
 1374851:                     r17 = r11.bind(r15)(r0, r9);
 1374852:                     _closure1_slot10 = r17;
 1374853:                     r11 = r10.useEffect;
 1374854:                     r9 = new Array(4);
 1374855:                     r9[0] = r7;
 1374856:                     r9[1] = r13;
 1374857:                     r9[2] = r12;
 1374858:                     r9[3] = r8;
 1374859:                     r8 = function() { // Environment: r19
 1374860:                         r3 = _closure1_slot0;
 1374861:                         r2 = r3.addListener;
 1374862:                         r1 = 'beforeRemove';
 1374863:                         r0 = function(a0) { // Environment: r0
 1374864:                             _fun35742: for(var _fun35742_ip = 0; ; ) switch(_fun35742_ip) {
 1374865: case 0:
 1374866:                                 r2 = a0;
 1374867:                                 r2 = r2.data;
 1374868:                                 r2 = r2.action;
 1374869:                                 r3 = r2.type;
 1374870:                                 r2 = 'RESET';
 1374871:                                 if(!(r3 !== r2)) { _fun35742_ip = 56; continue _fun35742 }
 1374872: case 27:
 1374873:                                 r3 = global;
 1374874:                                 r3 = r3.setTimeout;
 1374875:                                 r0 = 1;
 1374876:                                 r1 = undefined;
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
 1374893:                                     r1 = r2.bind(r0)(r1);
 1374894:                                     return r0;
 1374895:                                 };
 1374896:                                 r2 = r3.bind(r1)(r2, r0);
 1374897:                                 return r1;
 1374898: case 56:
 1374899:                                 r1 = undefined;
 1374900:                                 return r1;
 1374901:                             }
 1374902:                         };
 1374903:                         r0 = r2.bind(r3)(r1, r0);
 1374904:                         return r0;
 1374905:                     };
 1374906:                     r8 = r11.bind(r10)(r8, r9);
 1374907:                     r9 = r10.useLayoutEffect;
 1374908:                     r8 = new Array(2);
 1374909:                     r8[0] = r7;
 1374910:                     r8[1] = r29;
 1374911:                     r7 = function() { // Environment: r19
 1374912:                         r3 = _closure1_slot0;
 1374913:                         r2 = r3.setOptions;
 1374914:                         r1 = {'headerRight': null};
 1374915:                         r4 = function() { // Original name: headerRight, environment: r4
 1374916:                             r5 = _closure0_slot15;
 1374917:                             r3 = r5.jsx;
 1374918:                             r4 = _closure0_slot4;
 1374919:                             r2 = r4.TouchableOpacity;
 1374920:                             r1 = {'style': null, 'onPress': null, 'children': null};
 1374921:                             r6 = {'minHeight': 32, 'justifyContent': 'center', 'alignItems': 'center'};
 1374922:                             r1[0] = r6;
 1374923:                             r6 = function() { // Original name: onPress, environment: r7
 1374924:                                 r3 = _closure0_slot2;
 1374925:                                 r2 = r3.openBrowserAsync;
 1374926:                                 r1 = _closure0_slot9;
 1374927:                                 r1 = r1.sensorLoggerResources;
 1374928:                                 r1 = r2.bind(r3)(r1);
 1374929:                                 r0 = undefined;
 1374930:                                 return r0;
 1374931:                             };
 1374932:                             r1[1] = r6;
 1374933:                             r6 = r5.jsx;
 1374934:                             r5 = r4.Text;
 1374935:                             r4 = {'style': null, 'children': null};
 1374936:                             r8 = {'fontSize': 16, 'color': null, 'fontFamily': null, 'marginHorizontal': 10};
 1374937:                             r9 = _closure1_slot3;
 1374938:                             r8[1] = r9;
 1374939:                             r9 = _closure0_slot5;
 1374940:                             r9 = r9.default;
 1374941:                             r9 = r9.regularFont;
 1374942:                             r8[2] = r9;
 1374943:                             r4[0] = r8;
 1374944:                             r7 = _closure0_slot6;
 1374945:                             r9 = r7.i18n;
 1374946:                             r8 = r9.t;
 1374947:                             r7 = 'exportScreen.help';
 1374948:                             r7 = r8.bind(r9)(r7);
 1374949:                             r4[1] = r7;
 1374950:                             r0 = undefined;
 1374951:                             r4 = r6.bind(r0)(r5, r4);
 1374952:                             r1[2] = r4;
 1374953:                             r1 = r3.bind(r0)(r2, r1);
 1374954:                             return r1;
 1374955:                         };
 1374956:                         r1[0] = r4;
 1374957:                         r1 = r2.bind(r3)(r1);
 1374958:                         r0 = undefined;
 1374959:                         return r0;
 1374960:                     };
 1374961:                     r7 = r9.bind(r10)(r7, r8);
 1374962:                     r24 = _closure0_slot15;
 1374963:                     r9 = r24.jsxs;
 1374964:                     r22 = _closure0_slot4;
 1374965:                     r8 = r22.View;
 1374966:                     r7 = {'style': null, 'children': null};
 1374967:                     r10 = {'backgroundColor': null};
 1374968:                     r30 = _closure0_slot5;
 1374969:                     r11 = r30.default;
 1374970:                     r11 = r11.white;
 1374971:                     r10[0] = r11;
 1374972:                     r7[0] = r10;
 1374973:                     r15 = _closure0_slot8;
 1374974:                     r12 = r15.renderIf;
 1374975:                     r11 = r21;
 1374976:                     if(!r11) { _fun20987_ip = 643; continue _fun20987 }
 1374977: case 640:
 1374978:                     r11 = r20;
 1374979: case 643:
 1374980:                     r18 = r24.jsx;
 1374981:                     r13 = r15.HintBar;
 1374982:                     r10 = {'title': null, 'message': null, 'accentColor': null};
 1374983:                     r10[0] = r21;
 1374984:                     r10[1] = r20;
 1374985:                     r10[2] = r29;
 1374986:                     r10 = r18.bind(r2)(r13, r10);
 1374987:                     r11 = r12.bind(r2)(r11, r10);
 1374988:                     r10 = new Array(3);
 1374989:                     r10[0] = r11;
 1374990:                     r13 = r24.jsx;
 1374991:                     r12 = r22.SectionList;
 1374992:                     r11 = _closure0_slot17;
 1374993:                     if(!(typeof r11 !== 'object')) { _fun20987_ip = 723; continue _fun20987 }
 1374994: case 715:
 1374995:                     r42 = 'Trying to call a non-function';
 1374996:                     r11 = throwTypeError(r43);
 1374997: case 723:
 1374998:                     r11 = 'Create Study';
 1374999:                     r5 = r14 === r11;
 1375000:                     r11 = {'automaticallyAdjustsScrollIndicatorInsets': false, 'sections': null, 'style': null, 'contentContainerStyle': null, 'stickySectionHeadersEnabled': true, 'keyExtractor': null, 'renderSectionHeader': null, 'renderItem': null, 'renderSectionFooter': null, 'ListFooterComponent': null};
 1375001:                     r18 = {'title': null, 'icon': 'document', 'data': null};
 1375002:                     r28 = _closure0_slot6;
 1375003:                     r21 = r28.i18n;
 1375004:                     r20 = r21.t;
 1375005:                     r14 = 'exportScreen.fileFormat';
 1375006:                     r14 = r20.bind(r21)(r14);
 1375007:                     r18[0] = r14;
 1375008:                     r14 = ['fileFormat'];
 1375009:                     r18[2] = r14;
 1375010:                     r14 = new Array(2);
 1375011:                     r14[0] = r18;
 1375012:                     r18 = {'title': null, 'icon': 'pencil', 'data': null};
 1375013:                     r25 = r28.i18n;
 1375014:                     r21 = r25.t;
 1375015:                     r20 = 'exportScreen.namingPattern';
 1375016:                     r20 = r21.bind(r25)(r20);
 1375017:                     r18[0] = r20;
 1375018:                     r20 = ['fileNaming'];
 1375019:                     r18[2] = r20;
 1375020:                     r14[1] = r18;
 1375021:                     r11[1] = r14;
 1375022:                     r14 = {'backgroundColor': null, 'height': '100%'};
 1375023:                     r18 = r30.default;
 1375024:                     r18 = r18.white;
 1375025:                     r14[0] = r18;
 1375026:                     r11[2] = r14;
 1375027:                     r14 = {'paddingLeft': null, 'paddingRight': null};
 1375028:                     r18 = r16.left;
 1375029:                     r14[0] = r18;
 1375030:                     r18 = r16.right;
 1375031:                     r14[1] = r18;
 1375032:                     r11[3] = r14;
 1375033:                     r14 = function(a0, a1) { // Original name: keyExtractor
 1375034:                         r1 = a1;
 1375035:                         r0 = a0;
 1375036:                         r0 = r0 + r1;
 1375037:                         return r0;
 1375038:                     };
 1375039:                     r11[5] = r14;
 1375040:                     r14 = function(a0) { // Original name: renderSectionHeader, environment: r19
 1375041:                         r1 = a0;
 1375042:                         r1 = r1.section;
 1375043:                         r6 = r1.title;
 1375044:                         r5 = r1.icon;
 1375045:                         r2 = _closure0_slot15;
 1375046:                         r3 = r2.jsx;
 1375047:                         r2 = _closure0_slot21;
 1375048:                         r1 = {'title': null, 'icon': null, 'navigation': null, 'state': null};
 1375049:                         r1[0] = r6;
 1375050:                         r1[1] = r5;
 1375051:                         r5 = _closure1_slot0;
 1375052:                         r1[2] = r5;
 1375053:                         r4 = _closure1_slot1;
 1375054:                         r1[3] = r4;
 1375055:                         r0 = undefined;
 1375056:                         r1 = r3.bind(r0)(r2, r1);
 1375057:                         return r1;
 1375058:                     };
 1375059:                     r11[6] = r14;
 1375060:                     r14 = function(a0) { // Original name: renderItem, environment: r19
 1375061:                         r1 = a0;
 1375062:                         r5 = r1.item;
 1375063:                         r2 = _closure0_slot15;
 1375064:                         r3 = r2.jsx;
 1375065:                         r2 = _closure0_slot18;
 1375066:                         r1 = {'sectionName': null, 'navigation': null, 'state': null, 'setState': null, 'exporting': null, 'internalFileOptions': null, 'setInternalFileOptions': null};
 1375067:                         r1[0] = r5;
 1375068:                         r5 = _closure1_slot0;
 1375069:                         r1[1] = r5;
 1375070:                         r5 = _closure1_slot1;
 1375071:                         r1[2] = r5;
 1375072:                         r5 = _closure1_slot2;
 1375073:                         r1[3] = r5;
 1375074:                         r5 = _closure1_slot4;
 1375075:                         r1[4] = r5;
 1375076:                         r5 = _closure1_slot6;
 1375077:                         r1[5] = r5;
 1375078:                         r4 = _closure1_slot7;
 1375079:                         r1[6] = r4;
 1375080:                         r0 = undefined;
 1375081:                         r1 = r3.bind(r0)(r2, r1);
 1375082:                         return r1;
 1375083:                     };
 1375084:                     r11[7] = r14;
 1375085:                     r14 = function() { // Original name: renderSectionFooter, environment: r23
 1375086:                         r2 = _closure0_slot15;
 1375087:                         r3 = r2.jsx;
 1375088:                         r1 = _closure0_slot9;
 1375089:                         r2 = r1.Divider;
 1375090:                         r1 = {'style': null};
 1375091:                         r4 = {'marginVertical': 5};
 1375092:                         r1[0] = r4;
 1375093:                         r0 = undefined;
 1375094:                         r1 = r3.bind(r0)(r2, r1);
 1375095:                         return r1;
 1375096:                     };
 1375097:                     r11[8] = r14;
 1375098:                     r14 = function() { // Original name: ListFooterComponent, environment: r19
 1375099:                         _fun29988: for(var _fun29988_ip = 0; ; ) switch(_fun29988_ip) {
 1375100: case 0:
 1375101:                             r7 = _closure0_slot15;
 1375102:                             r5 = r7.jsx;
 1375103:                             r6 = _closure0_slot4;
 1375104:                             r4 = r6.View;
 1375105:                             r8 = _closure1_slot10;
 1375106:                             r0 = 80;
 1375107:                             r10 = r0 + r8;
 1375108:                             r2 = _closure1_slot9;
 1375109:                             r0 = 0;
 1375110:                             if(!r2) { _fun29988_ip = 47; continue _fun29988 }
 1375111: case 44:
 1375112:                             r0 = 30;
 1375113: case 47:
 1375114:                             r3 = {'style': null, 'children': null};
 1375115:                             r8 = {'marginBottom': null};
 1375116:                             r10 = r10 + r0;
 1375117:                             r8[0] = r10;
 1375118:                             r3[0] = r8;
 1375119:                             r8 = r7.jsx;
 1375120:                             r7 = r6.Text;
 1375121:                             r6 = {'style': null, 'children': null};
 1375122:                             r10 = {'fontSize': 15, 'textAlign': 'center', 'color': null, 'paddingTop': 15, 'fontFamily': null, 'paddingHorizontal': 20};
 1375123:                             r11 = _closure0_slot5;
 1375124:                             r12 = r11.default;
 1375125:                             r12 = r12.lightgrey1;
 1375126:                             r10[2] = r12;
 1375127:                             r11 = r11.default;
 1375128:                             r11 = r11.regularFont;
 1375129:                             r10[4] = r11;
 1375130:                             r6[0] = r10;
 1375131:                             r9 = _closure0_slot6;
 1375132:                             r11 = r9.i18n;
 1375133:                             r10 = r11.t;
 1375134:                             r9 = 'exportScreen.footerNote';
 1375135:                             r9 = r10.bind(r11)(r9);
 1375136:                             r6[1] = r9;
 1375137:                             r2 = undefined;
 1375138:                             r6 = r8.bind(r2)(r7, r6);
 1375139:                             r3[1] = r6;
 1375140:                             r3 = r5.bind(r2)(r4, r3);
 1375141:                             return r3;
 1375142:                         }
 1375143:                     };
 1375144:                     r11[9] = r14;
 1375145:                     r11 = r13.bind(r2)(r12, r11);
 1375146:                     r10[1] = r11;
 1375147:                     r13 = r24.jsxs;
 1375148:                     r12 = r22.View;
 1375149:                     r11 = {'style': null, 'children': null};
 1375150:                     r14 = {'position': 'absolute', 'bottom': 0, 'width': '100%', 'backgroundColor': null, 'paddingBottom': null, 'paddingTop': 15, 'paddingLeft': null, 'paddingRight': null};
 1375151:                     r18 = r30.default;
 1375152:                     r18 = r18.white;
 1375153:                     r14[3] = r18;
 1375154:                     r14[4] = r17;
 1375155:                     r17 = r16.left;
 1375156:                     r14[6] = r17;
 1375157:                     r16 = r16.right;
 1375158:                     r14[7] = r16;
 1375159:                     r11[0] = r14;
 1375160:                     r16 = r15.renderIf;
 1375161:                     r1 = !r5;
 1375162:                     r3 = r1;
 1375163:                     if(r5) { _fun20987_ip = 1054; continue _fun20987 }
 1375164: case 1051:
 1375165:                     r3 = r6;
 1375166: case 1054:
 1375167:                     r18 = r24.jsx;
 1375168:                     r17 = r22.TouchableOpacity;
 1375169:                     r14 = {'disabled': null, 'onPress': null, 'children': null};
 1375170:                     r4 = r26 !== r4;
 1375171:                     r14[0] = r4;
 1375172:                     r20 = function() { // Original name: onPress, environment: r19
 1375173:                         r2 = _closure1_slot0;
 1375174:                         r1 = r2.navigate;
 1375175:                         r0 = 'File Server';
 1375176:                         r0 = r1.bind(r2)(r0);
 1375177:                         return r0;
 1375178:                     };
 1375179:                     r14[1] = r20;
 1375180:                     r25 = r24.jsxs;
 1375181:                     r21 = r22.View;
 1375182:                     r20 = {'style': null, 'children': null};
 1375183:                     r31 = {'flexDirection': 'row', 'alignItems': 'center', 'justifyContent': 'center', 'width': '90%', 'alignSelf': 'center', 'marginBottom': 10};
 1375184:                     r20[0] = r31;
 1375185:                     r33 = r24.jsx;
 1375186:                     r31 = _closure0_slot1;
 1375187:                     r32 = r31.default;
 1375188:                     r31 = {'name': 'information-circle-outline', 'size': 16, 'color': null, 'style': null};
 1375189:                     r34 = r30.default;
 1375190:                     r34 = r34.grey3;
 1375191:                     r31[2] = r34;
 1375192:                     r34 = {'marginRight': 5};
 1375193:                     r31[3] = r34;
 1375194:                     r32 = r33.bind(r2)(r32, r31);
 1375195:                     r31 = new Array(2);
 1375196:                     r31[0] = r32;
 1375197:                     r34 = r24.jsx;
 1375198:                     r33 = r22.View;
 1375199:                     r32 = {'style': null, 'children': null};
 1375200:                     r35 = {'flexShrink': 1};
 1375201:                     r32[0] = r35;
 1375202:                     r37 = r24.jsx;
 1375203:                     r35 = _closure0_slot14;
 1375204:                     r36 = r35.default;
 1375205:                     r35 = {'style': null, 'duration': 10000, 'loop': true, 'bounce': true, 'repeatSpacer': 50, 'marqueeDelay': 500, 'scroll': false, 'children': null};
 1375206:                     r38 = {'fontSize': 14, 'color': null, 'fontFamily': null};
 1375207:                     r39 = r30.default;
 1375208:                     r39 = r39.grey3;
 1375209:                     r38[1] = r39;
 1375210:                     r39 = r30.default;
 1375211:                     r39 = r39.regularFont;
 1375212:                     r38[2] = r39;
 1375213:                     r35[0] = r38;
 1375214:                     r40 = r28.i18n;
 1375215:                     r39 = r40.t;
 1375216:                     r38 = 'exportScreen.fileServerTip';
 1375217:                     r38 = r39.bind(r40)(r38);
 1375218:                     r35[7] = r38;
 1375219:                     r35 = r37.bind(r2)(r36, r35);
 1375220:                     r32[1] = r35;
 1375221:                     r32 = r34.bind(r2)(r33, r32);
 1375222:                     r31[1] = r32;
 1375223:                     r20[1] = r31;
 1375224:                     r20 = r25.bind(r2)(r21, r20);
 1375225:                     r14[2] = r20;
 1375226:                     r14 = r18.bind(r2)(r17, r14);
 1375227:                     r16 = r16.bind(r2)(r3, r14);
 1375228:                     r14 = new Array(2);
 1375229:                     r14[0] = r16;
 1375230:                     r16 = r15.renderIf;
 1375231:                     r18 = r24.jsx;
 1375232:                     r17 = r22.TouchableOpacity;
 1375233:                     r15 = {'disabled': null, 'onPress': null, 'children': null};
 1375234:                     r15[0] = r4;
 1375235:                     r19 = function() { // Original name: onPress, environment: r19
 1375236:                         r3 = _closure0_slot11;
 1375237:                         r9 = r3.sharePaths;
 1375238:                         r8 = _closure1_slot8;
 1375239:                         r3 = _closure1_slot6;
 1375240:                         r15 = r3.format;
 1375241:                         r14 = r3.name;
 1375242:                         r2 = _closure0_slot10;
 1375243:                         r2 = r2.getAggregationFromState;
 1375244:                         r5 = _closure1_slot1;
 1375245:                         r0 = undefined;
 1375246:                         r13 = r2.bind(r0)(r5);
 1375247:                         r12 = _closure1_slot5;
 1375248:                         r10 = _closure1_slot2;
 1375249:                         r17 = undefined;
 1375250:                         r16 = r8;
 1375251:                         r11 = r5;
 1375252:                         r3 = r18[r9](r17, r16, r15, r14, r13, r12, r11, r10);
 1375253:                         r2 = r3.then;
 1375254:                         r1 = function() { // Environment: r1
 1375255:                             r2 = _closure1_slot0;
 1375256:                             r1 = r2.goBack;
 1375257:                             r1 = r1.bind(r2)();
 1375258:                             r0 = undefined;
 1375259:                             return r0;
 1375260:                         };
 1375261:                         r1 = r2.bind(r3)(r1);
 1375262:                         return r0;
 1375263:                     };
 1375264:                     r15[1] = r19;
 1375265:                     r21 = r24.jsx;
 1375266:                     r20 = r22.View;
 1375267:                     r19 = {'style': null, 'children': null};
 1375268:                     r25 = {'backgroundColor': null, 'borderRadius': 50, 'width': '90%', 'paddingVertical': 15, 'alignItems': 'center', 'justifyContent': 'center', 'alignSelf': 'center'};
 1375269:                     r25[0] = r29;
 1375270:                     r19[0] = r25;
 1375271:                     r25 = r24.jsx;
 1375272:                     if(r26) { _fun20987_ip = 1557; continue _fun20987 }
 1375273: case 1424:
 1375274:                     r24 = r22.Text;
 1375275:                     r22 = {'style': null, 'children': null};
 1375276:                     r29 = {'marginLeft': 5, 'fontSize': 20, 'color': null, 'fontFamily': null};
 1375277:                     r31 = r30.default;
 1375278:                     r31 = r31.white;
 1375279:                     r29[2] = r31;
 1375280:                     r30 = r30.default;
 1375281:                     r30 = r30.boldFont;
 1375282:                     r29[3] = r30;
 1375283:                     r22[0] = r29;
 1375284:                     r29 = r27.length;
 1375285:                     r0 = 1;
 1375286:                     if(!(r29 !== r0)) { _fun20987_ip = 1526; continue _fun20987 }
 1375287: case 1489:
 1375288:                     r31 = r28.i18n;
 1375289:                     r30 = r31.t;
 1375290:                     r29 = {'count': null};
 1375291:                     r27 = r27.length;
 1375292:                     r29[0] = r27;
 1375293:                     r27 = 'exportScreen.exportRecordings';
 1375294:                     r27 = r30.bind(r31)(r27, r29);
 1375295:                     _fun20987_ip = 1545; continue _fun20987;
 1375296: case 1526:
 1375297:                     r30 = r28.i18n;
 1375298:                     r29 = r30.t;
 1375299:                     r28 = 'exportScreen.exportRecording';
 1375300:                     r27 = r29.bind(r30)(r28);
 1375301: case 1545:
 1375302:                     r22[1] = r27;
 1375303:                     r22 = r25.bind(r2)(r24, r22);
 1375304:                     _fun20987_ip = 1577; continue _fun20987;
 1375305: case 1557:
 1375306:                     r24 = _closure0_slot23;
 1375307:                     r23 = {'exporting': null};
 1375308:                     r23[0] = r26;
 1375309:                     r22 = r25.bind(r2)(r24, r23);
 1375310: case 1577:
 1375311:                     r19[1] = r22;
 1375312:                     r19 = r21.bind(r2)(r20, r19);
 1375313:                     r15[2] = r19;
 1375314:                     r15 = r18.bind(r2)(r17, r15);
 1375315:                     r15 = r16.bind(r2)(r1, r15);
 1375316:                     r14[1] = r15;
 1375317:                     r11[1] = r14;
 1375318:                     r11 = r13.bind(r2)(r12, r11);
 1375319:                     r10[2] = r11;
 1375320:                     r7[1] = r10;
 1375321:                     r7 = r9.bind(r2)(r8, r7);
 1375322:                     return r7;
 1375323:                 }
 1375324:             };
 1375325:             var _closure0_slot22 = r5;
 1375326:             r5 = function(a0) { // Original name: MaybeProgress, environment: r3
 1375327:                 _fun20988: for(var _fun20988_ip = 0; ; ) switch(_fun20988_ip) {
 1375328: case 0:
 1375329:                     r3 = a0;
 1375330:                     r11 = r3.exporting;
 1375331:                     r8 = _closure0_slot15;
 1375332:                     r5 = r8.jsxs;
 1375333:                     r7 = _closure0_slot4;
 1375334:                     r4 = r7.View;
 1375335:                     r3 = {'style': null, 'children': null};
 1375336:                     r6 = {'flexDirection': 'row', 'alignItems': 'center'};
 1375337:                     r3[0] = r6;
 1375338:                     r10 = r8.jsx;
 1375339:                     r9 = r7.ActivityIndicator;
 1375340:                     r6 = {'size': 20, 'color': null};
 1375341:                     r12 = _closure0_slot5;
 1375342:                     r13 = r12.default;
 1375343:                     r13 = r13.white;
 1375344:                     r6[1] = r13;
 1375345:                     r2 = undefined;
 1375346:                     r9 = r10.bind(r2)(r9, r6);
 1375347:                     r6 = new Array(2);
 1375348:                     r6[0] = r9;
 1375349:                     r9 = r8.jsx;
 1375350:                     r8 = r7.Text;
 1375351:                     r7 = {'style': null, 'children': null};
 1375352:                     r10 = {'marginLeft': 5, 'fontSize': 20, 'color': null, 'fontFamily': null};
 1375353:                     r13 = r12.default;
 1375354:                     r13 = r13.white;
 1375355:                     r10[2] = r13;
 1375356:                     r12 = r12.default;
 1375357:                     r12 = r12.boldFont;
 1375358:                     r10[3] = r12;
 1375359:                     r7[0] = r10;
 1375360:                     r10 = ' ';
 1375361:                     if(!(typeof r11 === 'bigint')) { _fun20988_ip = 223; continue _fun20988 }
 1375362: case 175:
 1375363:                     r0 = 100;
 1375364:                     r1 = r11 * r0;
 1375365:                     r11 = r1.toFixed;
 1375366:                     r0 = 1;
 1375367:                     r14 = r11.bind(r1)(r0);
 1375368:                     r11 = global;
 1375369:                     r11 = r11.HermesInternal;
 1375370:                     r13 = r11.concat;
 1375371:                     r12 = '%';
 1375372:                     r11 = '';
 1375373:                     r10 = r13.bind(r11)(r14, r12);
 1375374: case 223:
 1375375:                     r7[1] = r10;
 1375376:                     r7 = r9.bind(r2)(r8, r7);
 1375377:                     r6[1] = r7;
 1375378:                     r3[1] = r6;
 1375379:                     r3 = r5.bind(r2)(r4, r3);
 1375380:                     return r3;
 1375381:                 }
 1375382:             };
 1375383:             var _closure0_slot23 = r5;
 1375384:             r5 = function(a0) { // Original name: NamingPatternToken, environment: r3
 1375385:                 _fun20989: for(var _fun20989_ip = 0; ; ) switch(_fun20989_ip) {
 1375386: case 0:
 1375387:                     r1 = a0;
 1375388:                     r9 = r1.tokenTitle;
 1375389:                     r1 = _closure0_slot25;
 1375390:                     if(!(typeof r1 !== 'object')) { _fun20989_ip = 32; continue _fun20989 }
 1375391: case 24:
 1375392:                     r14 = 'Trying to call a non-function';
 1375393:                     r1 = throwTypeError(r15);
 1375394: case 32:
 1375395:                     r8 = {'RECORDING_NAME': null, 'DATETIME_LOCAL_FORMATTED': null, 'DATETIME_UTC_FORMATTED': null, 'DEVICE_ID': null, 'PLATFORM': null, 'DATETIME_UTC_EPOCH': null, 'AGGREGATION_OPTION': null};
 1375396:                     r1 = _closure0_slot6;
 1375397:                     r5 = r1.i18n;
 1375398:                     r3 = r5.t;
 1375399:                     r2 = 'exportScreen.tokens.name';
 1375400:                     r2 = r3.bind(r5)(r2);
 1375401:                     r8[0] = r2;
 1375402:                     r5 = r1.i18n;
 1375403:                     r3 = r5.t;
 1375404:                     r2 = 'exportScreen.tokens.local';
 1375405:                     r2 = r3.bind(r5)(r2);
 1375406:                     r8[1] = r2;
 1375407:                     r5 = r1.i18n;
 1375408:                     r3 = r5.t;
 1375409:                     r2 = 'exportScreen.tokens.utc';
 1375410:                     r2 = r3.bind(r5)(r2);
 1375411:                     r8[2] = r2;
 1375412:                     r5 = r1.i18n;
 1375413:                     r3 = r5.t;
 1375414:                     r2 = 'exportScreen.tokens.device';
 1375415:                     r2 = r3.bind(r5)(r2);
 1375416:                     r8[3] = r2;
 1375417:                     r5 = r1.i18n;
 1375418:                     r3 = r5.t;
 1375419:                     r2 = 'exportScreen.tokens.platform';
 1375420:                     r2 = r3.bind(r5)(r2);
 1375421:                     r8[4] = r2;
 1375422:                     r5 = r1.i18n;
 1375423:                     r3 = r5.t;
 1375424:                     r2 = 'exportScreen.tokens.epoch';
 1375425:                     r2 = r3.bind(r5)(r2);
 1375426:                     r8[5] = r2;
 1375427:                     r3 = r1.i18n;
 1375428:                     r2 = r3.t;
 1375429:                     r1 = 'exportScreen.tokens.aggregators';
 1375430:                     r1 = r2.bind(r3)(r1);
 1375431:                     r8[6] = r1;
 1375432:                     r6 = _closure0_slot15;
 1375433:                     r3 = r6.jsxs;
 1375434:                     r5 = _closure0_slot4;
 1375435:                     r2 = r5.View;
 1375436:                     r1 = {'style': null, 'children': null};
 1375437:                     r7 = {'flexDirection': 'row', 'alignItems': 'center', 'backgroundColor': null, 'borderRadius': 100, 'paddingVertical': 5, 'paddingHorizontal': 7, 'marginVertical': 5};
 1375438:                     r11 = _closure0_slot5;
 1375439:                     r10 = r11.default;
 1375440:                     r10 = r10.lightgrey5;
 1375441:                     r7[2] = r10;
 1375442:                     r1[0] = r7;
 1375443:                     r10 = r6.jsx;
 1375444:                     r7 = _closure0_slot0;
 1375445:                     r7 = r7.default;
 1375446:                     r4 = _closure0_slot26;
 1375447:                     r12 = r4[r9];
 1375448:                     if(r12) { _fun20989_ip = 289; continue _fun20989 }
 1375449: case 285:
 1375450:                     r12 = 'file';
 1375451: case 289:
 1375452:                     r4 = {'name': null, 'size': 16, 'color': null, 'style': null};
 1375453:                     r4[0] = r12;
 1375454:                     r12 = r11.default;
 1375455:                     r12 = r12.grey3;
 1375456:                     r4[2] = r12;
 1375457:                     r12 = {'marginRight': 5};
 1375458:                     r4[3] = r12;
 1375459:                     r0 = undefined;
 1375460:                     r7 = r10.bind(r0)(r7, r4);
 1375461:                     r4 = new Array(2);
 1375462:                     r4[0] = r7;
 1375463:                     r7 = r6.jsx;
 1375464:                     r6 = r5.Text;
 1375465:                     r5 = {'style': null, 'children': null};
 1375466:                     r10 = {'fontSize': 15, 'color': null, 'fontFamily': null};
 1375467:                     r12 = r11.default;
 1375468:                     r12 = r12.grey3;
 1375469:                     r10[1] = r12;
 1375470:                     r11 = r11.default;
 1375471:                     r11 = r11.boldFont;
 1375472:                     r10[2] = r11;
 1375473:                     r5[0] = r10;
 1375474:                     r8 = r8[r9];
 1375475:                     r5[1] = r8;
 1375476:                     r5 = r7.bind(r0)(r6, r5);
 1375477:                     r4[1] = r5;
 1375478:                     r1[1] = r4;
 1375479:                     r1 = r3.bind(r0)(r2, r1);
 1375480:                     return r1;
 1375481:                 }
 1375482:             };
 1375483:             var _closure0_slot27 = r5;
 1375484:             r9 = global;
 1375485:             r8 = r9.Object;
 1375486:             r7 = r8.defineProperty;
 1375487:             r6 = '__esModule';
 1375488:             r5 = {'value': true};
 1375489:             r5 = r7.bind(r8)(r10, r6, r5);
 1375490:             r8 = r9.Object;
 1375491:             r7 = r8.defineProperty;
 1375492:             r6 = {'enumerable': true, 'get': null};
 1375493:             r5 = function() { // Original name: get, environment: r3
 1375494:                 r0 = _closure0_slot22;
 1375495:                 return r0;
 1375496:             };
 1375497:             r6[1] = r5;
 1375498:             r5 = 'default';
 1375499:             r5 = r7.bind(r8)(r10, r5, r6);
 1375500:             r5 = r2[r0];
 1375501:             r1 = undefined;
 1375502:             r7 = r4.bind(r1)(r5);
 1375503:             if(!r7) { _fun2927_ip = 158; continue _fun2927 }
 1375504: case 147:
 1375505:             r6 = r7.__esModule;
 1375506:             r5 = r7;
 1375507:             if(r6) { _fun2927_ip = 171; continue _fun2927 }
 1375508: case 158:
 1375509:             r6 = {'default': null};
 1375510:             r6[0] = r7;
 1375511:             r5 = r6;
 1375512: case 171:
 1375513:             var _closure0_slot0 = r5;
 1375514:             r5 = r2[r1];
 1375515:             r7 = r4.bind(r1)(r5);
 1375516:             if(!r7) { _fun2927_ip = 198; continue _fun2927 }
 1375517: case 187:
 1375518:             r6 = r7.__esModule;
 1375519:             r5 = r7;
 1375520:             if(r6) { _fun2927_ip = 211; continue _fun2927 }
 1375521: case 198:
 1375522:             r6 = {'default': null};
 1375523:             r6[0] = r7;
 1375524:             r5 = r6;
 1375525: case 211:
 1375526:             var _closure0_slot1 = r5;
 1375527:             r5 = r2[r2];
 1375528:             r7 = r4.bind(r1)(r5);
 1375529:             var _closure0_slot0 = r7;
 1375530:             var _closure0_slot1 = r1;
 1375531:             if(!r7) { _fun2927_ip = 249; continue _fun2927 }
 1375532: case 238:
 1375533:             r6 = r7.__esModule;
 1375534:             r5 = r7;
 1375535:             if(r6) { _fun2927_ip = 298; continue _fun2927 }
 1375536: case 249:
 1375537:             r6 = {};
 1375538:             _closure0_slot1 = r6;
 1375539:             if(!r7) { _fun2927_ip = 289; continue _fun2927 }
 1375540: case 258:
 1375541:             r11 = r9.Object;
 1375542:             r10 = r11.keys;
 1375543:             r11 = r10.bind(r11)(r7);
 1375544:             r10 = r11.forEach;
 1375545:             r8 = function(a0) { // Environment: r8
 1375546:                 _fun29976: for(var _fun29976_ip = 0; ; ) switch(_fun29976_ip) {
 1375547: case 0:
 1375548:                     r5 = a0;
 1375549:                     var _closure1_slot0 = r5;
 1375550:                     r1 = 'default';
 1375551:                     if(!(r5 !== r1)) { _fun29976_ip = 96; continue _fun29976 }
 1375552: case 18:
 1375553:                     r3 = global;
 1375554:                     r6 = r3.Object;
 1375555:                     r4 = r6.getOwnPropertyDescriptor;
 1375556:                     r1 = _closure0_slot0;
 1375557:                     r1 = r4.bind(r6)(r1, r5);
 1375558:                     r4 = r3.Object;
 1375559:                     r3 = r4.defineProperty;
 1375560:                     r2 = _closure0_slot1;
 1375561:                     r6 = r1.get;
 1375562:                     if(r6) { _fun29976_ip = 85; continue _fun29976 }
 1375563: case 67:
 1375564:                     r6 = {'enumerable': true, 'get': null};
 1375565:                     r7 = function() { // Original name: get, environment: r7
 1375566:                         r1 = _closure0_slot0;
 1375567:                         r0 = _closure1_slot0;
 1375568:                         r0 = r1[r0];
 1375569:                         return r0;
 1375570:                     };
 1375571:                     r6[1] = r7;
 1375572:                     r1 = r6;
 1375573: case 85:
 1375574:                     r1 = r3.bind(r4)(r2, r5, r1);
 1375575:                     r0 = undefined;
 1375576:                     return r0;
 1375577: case 96:
 1375578:                     r0 = undefined;
 1375579:                     return r0;
 1375580:                 }
 1375581:             };
 1375582:             r8 = r10.bind(r11)(r8);
 1375583: case 289:
 1375584:             r6['default'] = r7;
 1375585:             r5 = r6;
 1375586: case 298:
 1375587:             var _closure0_slot2 = r5;
 1375588:             r5 = r2[r3];
 1375589:             r7 = r4.bind(r1)(r5);
 1375590:             var _closure0_slot0 = r7;
 1375591:             var _closure0_slot1 = r1;
 1375592:             if(!r7) { _fun2927_ip = 336; continue _fun2927 }
 1375593: case 325:
 1375594:             r6 = r7.__esModule;
 1375595:             r5 = r7;
 1375596:             if(r6) { _fun2927_ip = 385; continue _fun2927 }
 1375597: case 336:
 1375598:             r6 = {};
 1375599:             _closure0_slot1 = r6;
 1375600:             if(!r7) { _fun2927_ip = 376; continue _fun2927 }
 1375601: case 345:
 1375602:             r10 = r9.Object;
 1375603:             r9 = r10.keys;
 1375604:             r10 = r9.bind(r10)(r7);
 1375605:             r9 = r10.forEach;
 1375606:             r8 = /* fn#29976 already emitted */;
 1375607:             r8 = r9.bind(r10)(r8);
 1375608: case 376:
 1375609:             r6['default'] = r7;
 1375610:             r5 = r6;
 1375611: case 385:
 1375612:             var _closure0_slot3 = r5;
 1375613:             r6 = r2[r4];
 1375614:             r6 = r4.bind(r1)(r6);
 1375615:             var _closure0_slot4 = r6;
 1375616:             r6 = r2[r5];
 1375617:             r8 = r4.bind(r1)(r6);
 1375618:             if(!r8) { _fun2927_ip = 425; continue _fun2927 }
 1375619: case 414:
 1375620:             r7 = r8.__esModule;
 1375621:             r6 = r8;
 1375622:             if(r7) { _fun2927_ip = 438; continue _fun2927 }
 1375623: case 425:
 1375624:             r7 = {'default': null};
 1375625:             r7[0] = r8;
 1375626:             r6 = r7;
 1375627: case 438:
 1375628:             var _closure0_slot5 = r6;
 1375629:             r6 = r2[r6];
 1375630:             r6 = r4.bind(r1)(r6);
 1375631:             var _closure0_slot6 = r6;
 1375632:             r6 = r2[r7];
 1375633:             r6 = r4.bind(r1)(r6);
 1375634:             var _closure0_slot7 = r6;
 1375635:             r6 = r2[r8];
 1375636:             r6 = r4.bind(r1)(r6);
 1375637:             var _closure0_slot8 = r6;
 1375638:             r6 = r2[r9];
 1375639:             r6 = r4.bind(r1)(r6);
 1375640:             var _closure0_slot9 = r6;
 1375641:             r6 = r2[r10];
 1375642:             r6 = r4.bind(r1)(r6);
 1375643:             var _closure0_slot10 = r6;
 1375644:             r6 = r2[r11];
 1375645:             r6 = r4.bind(r1)(r6);
 1375646:             var _closure0_slot11 = r6;
 1375647:             r6 = r2[r12];
 1375648:             r6 = r4.bind(r1)(r6);
 1375649:             var _closure0_slot12 = r6;
 1375650:             r6 = r2[r13];
 1375651:             r6 = r4.bind(r1)(r6);
 1375652:             var _closure0_slot13 = r6;
 1375653:             r6 = r2[r14];
 1375654:             r8 = r4.bind(r1)(r6);
 1375655:             if(!r8) { _fun2927_ip = 569; continue _fun2927 }
 1375656: case 558:
 1375657:             r7 = r8.__esModule;
 1375658:             r6 = r8;
 1375659:             if(r7) { _fun2927_ip = 582; continue _fun2927 }
 1375660: case 569:
 1375661:             r7 = {'default': null};
 1375662:             r7[0] = r8;
 1375663:             r6 = r7;
 1375664: case 582:
 1375665:             var _closure0_slot14 = r6;
 1375666:             r2 = r2[r15];
 1375667:             r2 = r4.bind(r1)(r2);
 1375668:             var _closure0_slot15 = r2;
 1375669:             r0 = 36000000;
 1375670:             var _closure0_slot16 = r0;
 1375671:             r2 = function() { // Original name: getExportOptions, environment: r3
 1375672:             };
 1375673:             var _closure0_slot17 = r2;
 1375674:             r4 = r5.memo;
 1375675:             r2 = function(a0) { // Environment: r3
 1375676:                 _fun20992: for(var _fun20992_ip = 0; ; ) switch(_fun20992_ip) {
 1375677: case 0:
 1375678:                     r2 = a0;
 1375679:                     r8 = r2.internalFileOptions;
 1375680:                     r12 = r2.option;
 1375681:                     r28 = r2.accentColor;
 1375682:                     r15 = r2.navigation;
 1375683:                     r27 = r2.subscription;
 1375684:                     r20 = r2.aggregateOptions;
 1375685:                     r16 = r2.parquetOptions;
 1375686:                     r10 = _closure0_slot15;
 1375687:                     r4 = r10.jsxs;
 1375688:                     r14 = _closure0_slot4;
 1375689:                     r3 = r14.View;
 1375690:                     r2 = {'style': null, 'children': null};
 1375691:                     r5 = {'flexDirection': 'row', 'alignItems': 'center', 'marginBottom': 12};
 1375692:                     r2[0] = r5;
 1375693:                     r7 = r10.jsx;
 1375694:                     r5 = _closure0_slot1;
 1375695:                     r6 = r5.default;
 1375696:                     r5 = {'style': null, 'name': null, 'size': 36, 'color': null};
 1375697:                     r9 = {'marginRight': 10};
 1375698:                     r5[0] = r9;
 1375699:                     r17 = r8.format;
 1375700:                     r11 = r12.id;
 1375701:                     r9 = 'ellipse-outline';
 1375702:                     if(!(r17 === r11)) { _fun20992_ip = 141; continue _fun20992 }
 1375703: case 137:
 1375704:                     r9 = 'checkmark-circle';
 1375705: case 141:
 1375706:                     r5[1] = r9;
 1375707:                     r11 = r8.format;
 1375708:                     r9 = r12.id;
 1375709:                     r8 = r28;
 1375710:                     if(!(r11 !== r9)) { _fun20992_ip = 178; continue _fun20992 }
 1375711: case 163:
 1375712:                     r9 = _closure0_slot5;
 1375713:                     r9 = r9.default;
 1375714:                     r8 = r9.grey5;
 1375715: case 178:
 1375716:                     r5[3] = r8;
 1375717:                     r0 = undefined;
 1375718:                     r6 = r7.bind(r0)(r6, r5);
 1375719:                     r5 = new Array(2);
 1375720:                     r5[0] = r6;
 1375721:                     r8 = r10.jsxs;
 1375722:                     r7 = r14.View;
 1375723:                     r6 = {'style': null, 'children': null};
 1375724:                     r9 = {'flex': 1};
 1375725:                     r6[0] = r9;
 1375726:                     r18 = r10.jsxs;
 1375727:                     r17 = r14.View;
 1375728:                     r9 = {'style': null, 'children': null};
 1375729:                     r11 = {'flexDirection': 'row', 'alignItems': 'center'};
 1375730:                     r9[0] = r11;
 1375731:                     r22 = r10.jsx;
 1375732:                     r19 = r14.Text;
 1375733:                     r11 = {'style': null, 'children': null};
 1375734:                     r23 = {'fontSize': 16, 'color': null, 'fontFamily': null};
 1375735:                     r23[1] = r28;
 1375736:                     r21 = _closure0_slot5;
 1375737:                     r24 = r21.default;
 1375738:                     r24 = r24.boldFont;
 1375739:                     r23[2] = r24;
 1375740:                     r11[0] = r23;
 1375741:                     r23 = r12.title;
 1375742:                     r11[1] = r23;
 1375743:                     r11 = r22.bind(r0)(r19, r11);
 1375744:                     r19 = new Array(2);
 1375745:                     r19[0] = r11;
 1375746:                     r11 = _closure0_slot8;
 1375747:                     r24 = r11.renderIf;
 1375748:                     r23 = r12.proOnly;
 1375749:                     r26 = r10.jsx;
 1375750:                     r22 = _closure0_slot12;
 1375751:                     r25 = r22.PlusProBadge;
 1375752:                     r22 = {'accentColor': null, 'navigation': null, 'subscription': null, 'style': null, 'logReason': null};
 1375753:                     r22[0] = r28;
 1375754:                     r22[1] = r15;
 1375755:                     r22[2] = r27;
 1375756:                     r27 = {'marginRight': 0};
 1375757:                     r22[3] = r27;
 1375758:                     r29 = r12.title;
 1375759:                     r27 = global;
 1375760:                     r27 = r27.HermesInternal;
 1375761:                     r28 = r27.concat;
 1375762:                     r27 = 'Upgrade button for ';
 1375763:                     r27 = r28.bind(r27)(r29);
 1375764:                     r22[4] = r27;
 1375765:                     r22 = r26.bind(r0)(r25, r22);
 1375766:                     r22 = r24.bind(r0)(r23, r22);
 1375767:                     r19[1] = r22;
 1375768:                     r9[1] = r19;
 1375769:                     r17 = r18.bind(r0)(r17, r9);
 1375770:                     r9 = new Array(4);
 1375771:                     r9[0] = r17;
 1375772:                     r18 = r10.jsx;
 1375773:                     r17 = r14.Text;
 1375774:                     r14 = {'style': null, 'children': null};
 1375775:                     r19 = {'flex': 1, 'fontSize': 16, 'color': null, 'fontFamily': null, 'marginTop': 8};
 1375776:                     r22 = r21.default;
 1375777:                     r22 = r22.grey3;
 1375778:                     r19[2] = r22;
 1375779:                     r21 = r21.default;
 1375780:                     r21 = r21.regularFont;
 1375781:                     r19[3] = r21;
 1375782:                     r14[0] = r19;
 1375783:                     r19 = r12.description;
 1375784:                     r14[1] = r19;
 1375785:                     r14 = r18.bind(r0)(r17, r14);
 1375786:                     r9[1] = r14;
 1375787:                     r17 = r11.renderIf;
 1375788:                     r19 = r12.title;
 1375789:                     r18 = r10.jsx;
 1375790:                     r14 = _closure0_slot20;
 1375791:                     r13 = {'aggregateOptions': null, 'navigation': null, 'screen': 'Aggregation Settings'};
 1375792:                     r13[0] = r20;
 1375793:                     r13[1] = r15;
 1375794:                     r13 = r18.bind(r0)(r14, r13);
 1375795:                     r18 = 'Combined CSV';
 1375796:                     r1 = r19 === r18;
 1375797:                     r13 = r17.bind(r0)(r1, r13);
 1375798:                     r9[2] = r13;
 1375799:                     r11 = r11.renderIf;
 1375800:                     r13 = r12.title;
 1375801:                     r12 = r10.jsx;
 1375802:                     r10 = {'aggregateOptions': null, 'navigation': null, 'screen': 'Parquet Settings'};
 1375803:                     r10[0] = r16;
 1375804:                     r10[1] = r15;
 1375805:                     r10 = r12.bind(r0)(r14, r10);
 1375806:                     r12 = 'Parquet in Zip File';
 1375807:                     r1 = r13 === r12;
 1375808:                     r10 = r11.bind(r0)(r1, r10);
 1375809:                     r9[3] = r10;
 1375810:                     r6[1] = r9;
 1375811:                     r6 = r8.bind(r0)(r7, r6);
 1375812:                     r5[1] = r6;
 1375813:                     r2[1] = r5;
 1375814:                     r2 = r4.bind(r0)(r3, r2);
 1375815:                     return r2;
 1375816:                 }
 1375817:             };
 1375818:             r4 = r4.bind(r5)(r2);
 1375819:             var _closure0_slot19 = r4;
 1375820:             r2 = 'RenderFileFormat';
 1375821:             r4['displayName'] = r2;
 1375822:             r4 = r5.memo;
 1375823:             r2 = function(a0) { // Environment: r3
 1375824:                 r1 = a0;
 1375825:                 r5 = r1.option;
 1375826:                 r1 = _closure0_slot15;
 1375827:                 r3 = r1.jsx;
 1375828:                 r1 = _closure0_slot4;
 1375829:                 r2 = r1.View;
 1375830:                 r1 = {'style': null, 'children': null};
 1375831:                 r6 = {'flex': 1, 'flexDirection': 'row', 'alignItems': 'center', 'flexWrap': 'wrap'};
 1375832:                 r1[0] = r6;
 1375833:                 r6 = r5.sequence;
 1375834:                 r5 = r6.map;
 1375835:                 r4 = function(a0, a1) { // Environment: r4
 1375836:                     r6 = a1;
 1375837:                     r9 = _closure0_slot15;
 1375838:                     r5 = r9.jsxs;
 1375839:                     r3 = _closure0_slot3;
 1375840:                     r4 = r3.Fragment;
 1375841:                     r3 = {'children': null};
 1375842:                     r7 = _closure0_slot8;
 1375843:                     r10 = r7.renderIf;
 1375844:                     r12 = r9.jsx;
 1375845:                     r7 = _closure0_slot4;
 1375846:                     r11 = r7.Text;
 1375847:                     r7 = {'style': null, 'children': '+'};
 1375848:                     r13 = {'fontSize': 14, 'color': null, 'fontFamily': null, 'marginHorizontal': 3};
 1375849:                     r14 = _closure0_slot5;
 1375850:                     r15 = r14.default;
 1375851:                     r15 = r15.grey5;
 1375852:                     r13[1] = r15;
 1375853:                     r14 = r14.default;
 1375854:                     r14 = r14.boldFont;
 1375855:                     r13[2] = r14;
 1375856:                     r7[0] = r13;
 1375857:                     r1 = undefined;
 1375858:                     r7 = r12.bind(r1)(r11, r7);
 1375859:                     r0 = 0;
 1375860:                     r2 = r6 !== r0;
 1375861:                     r10 = r10.bind(r1)(r2, r7);
 1375862:                     r7 = new Array(2);
 1375863:                     r7[0] = r10;
 1375864:                     r10 = r9.jsx;
 1375865:                     r9 = _closure0_slot27;
 1375866:                     r8 = {'tokenTitle': null};
 1375867:                     r11 = a0;
 1375868:                     r8[0] = r11;
 1375869:                     r8 = r10.bind(r1)(r9, r8, r6);
 1375870:                     r7[1] = r8;
 1375871:                     r3[0] = r7;
 1375872:                     r3 = r5.bind(r1)(r4, r3, r6);
 1375873:                     return r3;
 1375874:                 };
 1375875:                 r4 = r5.bind(r6)(r4);
 1375876:                 r1[1] = r4;
 1375877:                 r0 = undefined;
 1375878:                 r1 = r3.bind(r0)(r2, r1);
 1375879:                 return r1;
 1375880:             };
 1375881:             r4 = r4.bind(r5)(r2);
 1375882:             var _closure0_slot24 = r4;
 1375883:             r2 = 'NamingPatternTokens';
 1375884:             r4['displayName'] = r2;
 1375885:             r2 = function() { // Original name: getTokenTitleToReadable, environment: r3
 1375886:             };
 1375887:             var _closure0_slot25 = r2;
 1375888:             r2 = {'RECORDING_NAME': 'file', 'DATETIME_LOCAL_FORMATTED': 'clock', 'DATETIME_UTC_FORMATTED': 'clock', 'DEVICE_ID': 'mobile-alt', 'PLATFORM': 'mobile-alt', 'DATETIME_UTC_EPOCH': 'clock', 'AGGREGATION_OPTION': 'lightbulb'};
 1375889:             var _closure0_slot26 = r2;
 1375890:             return r1;
 1375891:         }
 1375892:     };
 1375893:     r3 = r8.bind(r2)(r3, r7, r6);
 1375894:     r8 = r0.__d;
 1375895:     r7 = 2921;
 1375896:     r6 = [53, 295, 615, 2403, 1563, 2922, 230];
 1375897:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
 1375898:         _fun2928: for(var _fun2928_ip = 0; ; ) switch(_fun2928_ip) {
 1375899: case 0:
 1375900:             r3 = a1;
 1375901:             r8 = a5;
 1375902:             r1 = a6;
 1375903:             r4 = function() { // Original name: GlobalSensorSettingsPreview, environment: r2
 1375904:                 _fun20995: for(var _fun20995_ip = 0; ; ) switch(_fun20995_ip) {
 1375905: case 0:
 1375906:                     r3 = _closure0_slot3;
 1375907:                     r2 = r3.useStore;
 1375908:                     r0 = undefined;
 1375909:                     r6 = r2.bind(r0)();
 1375910:                     r2 = r6;
 1375911:                     r4 = r2[Symbol.iterator];
 1375912:                     r2 = r4().next;
 1375913:                     r2 = r2().value;
 1375914:                     r6 = r4;
 1375915:                     r1 = r6 === r0;
 1375916:                     r6 = undefined;
 1375917:                     if(r1) { _fun20995_ip = 44; continue _fun20995 }
 1375918: case 41:
 1375919:                     r6 = r2;
 1375920: case 44:
 1375921:                     var _closure1_slot0 = r6;
 1375922:                     if(r1) { _fun20995_ip = 60; continue _fun20995 }
 1375923: case 57:
 1375924:                     r4.return();
 1375925: case 60:
 1375926:                     r4 = r3.getAccentColor;
 1375927:                     r8 = r4.bind(r0)(r6);
 1375928:                     r4 = _closure0_slot2;
 1375929:                     r4 = r4.useHorizontalSafePadding;
 1375930:                     r12 = r4.bind(r0)();
 1375931:                     r9 = {};
 1375932:                     var _closure1_slot1 = r9;
 1375933:                     r4 = ['rules', 'zooLocation'];
 1375934:                     var _closure1_slot2 = r4;
 1375935:                     r4 = r3.exportableStates;
 1375936:                     r3 = r4.forEach;
 1375937:                     r2 = function(a0) { // Environment: r2
 1375938:                         _fun29992: for(var _fun29992_ip = 0; ; ) switch(_fun29992_ip) {
 1375939: case 0:
 1375940:                             r6 = a0;
 1375941:                             var _closure2_slot0 = r6;
 1375942:                             r4 = 'sensorState';
 1375943:                             if(!(r6 !== r4)) { _fun29992_ip = 238; continue _fun29992 }
 1375944: case 24:
 1375945:                             r4 = 'http';
 1375946:                             if(!(r6 !== r4)) { _fun29992_ip = 102; continue _fun29992 }
 1375947: case 32:
 1375948:                             r5 = _closure1_slot2;
 1375949:                             r4 = r5.includes;
 1375950:                             r4 = r4.bind(r5)(r6);
 1375951:                             if(r4) { _fun29992_ip = 281; continue _fun29992 }
 1375952: case 52:
 1375953:                             r5 = _closure1_slot1;
 1375954:                             r7 = _closure1_slot0;
 1375955:                             r8 = r7[r6];
 1375956:                             r4 = 'Default';
 1375957:                             if(!r8) { _fun29992_ip = 93; continue _fun29992 }
 1375958: case 71:
 1375959:                             r8 = global;
 1375960:                             r9 = r8.JSON;
 1375961:                             r8 = r9.stringify;
 1375962:                             r7 = r7[r6];
 1375963:                             r4 = r8.bind(r9)(r7);
 1375964: case 93:
 1375965:                             r5[r6] = r4;
 1375966:                             _fun29992_ip = 281; continue _fun29992;
 1375967: case 102:
 1375968:                             r5 = _closure1_slot1;
 1375969:                             r8 = _closure1_slot0;
 1375970:                             r4 = r8.http;
 1375971:                             r0 = null;
 1375972:                             r1 = r4 == r0;
 1375973:                             r6 = undefined;
 1375974:                             if(r1) { _fun29992_ip = 132; continue _fun29992 }
 1375975: case 127:
 1375976:                             r6 = r4.enabled;
 1375977: case 132:
 1375978:                             r4 = 'Disabled';
 1375979:                             if(!r6) { _fun29992_ip = 143; continue _fun29992 }
 1375980: case 139:
 1375981:                             r4 = 'Enabled';
 1375982: case 143:
 1375983:                             r5['http'] = r4;
 1375984:                             r4 = global;
 1375985:                             r10 = r4.JSON;
 1375986:                             r9 = r10.stringify;
 1375987:                             r11 = r8.http;
 1375988:                             r1 = r11 == r0;
 1375989:                             r6 = undefined;
 1375990:                             if(r1) { _fun29992_ip = 182; continue _fun29992 }
 1375991: case 177:
 1375992:                             r6 = r11.url;
 1375993: case 182:
 1375994:                             r6 = r9.bind(r10)(r6);
 1375995:                             r5['httpUrl'] = r6;
 1375996:                             r6 = r4.JSON;
 1375997:                             r4 = r6.stringify;
 1375998:                             r8 = r8.http;
 1375999:                             r0 = r8 == r0;
 1376000:                             r7 = undefined;
 1376001:                             if(r0) { _fun29992_ip = 225; continue _fun29992 }
 1376002: case 219:
 1376003:                             r7 = r8.batchPeriod;
 1376004: case 225:
 1376005:                             r4 = r4.bind(r6)(r7);
 1376006:                             r5['httpBatchPeriod'] = r4;
 1376007:                             _fun29992_ip = 281; continue _fun29992;
 1376008: case 238:
 1376009:                             r4 = global;
 1376010:                             r5 = r4.Object;
 1376011:                             r4 = r5.keys;
 1376012:                             r3 = _closure1_slot0;
 1376013:                             r3 = r3.sensorState;
 1376014:                             r4 = r4.bind(r5)(r3);
 1376015:                             r3 = r4.forEach;
 1376016:                             r2 = function(a0) { // Environment: r2
 1376017:                                 _fun35745: for(var _fun35745_ip = 0; ; ) switch(_fun35745_ip) {
 1376018: case 0:
 1376019:                                     r8 = a0;
 1376020:                                     r5 = _closure1_slot1;
 1376021:                                     r4 = r8.replace;
 1376022:                                     r7 = '';
 1376023:                                     r6 = ' ';
 1376024:                                     r9 = r4.bind(r8)(r6, r7);
 1376025:                                     r4 = 'Enabled';
 1376026:                                     r10 = r9 + r4;
 1376027:                                     r9 = _closure1_slot0;
 1376028:                                     r3 = _closure2_slot0;
 1376029:                                     r4 = r9[r3];
 1376030:                                     r4 = r4[r8];
 1376031:                                     r0 = null;
 1376032:                                     r2 = r4 == r0;
 1376033:                                     r1 = undefined;
 1376034:                                     r11 = undefined;
 1376035:                                     if(r2) { _fun35745_ip = 74; continue _fun35745 }
 1376036: case 69:
 1376037:                                     r11 = r4.enabled;
 1376038: case 74:
 1376039:                                     r4 = 'No';
 1376040:                                     if(!r11) { _fun35745_ip = 85; continue _fun35745 }
 1376041: case 81:
 1376042:                                     r4 = 'Yes';
 1376043: case 85:
 1376044:                                     r5[r10] = r4;
 1376045:                                     r4 = r8.replace;
 1376046:                                     r6 = r4.bind(r8)(r6, r7);
 1376047:                                     r4 = 'SamplingGap';
 1376048:                                     r4 = r6 + r4;
 1376049:                                     r6 = global;
 1376050:                                     r7 = r6.JSON;
 1376051:                                     r6 = r7.stringify;
 1376052:                                     r3 = r9[r3];
 1376053:                                     r8 = r3[r8];
 1376054:                                     r0 = r8 == r0;
 1376055:                                     r3 = undefined;
 1376056:                                     if(r0) { _fun35745_ip = 144; continue _fun35745 }
 1376057: case 138:
 1376058:                                     r3 = r8.speed;
 1376059: case 144:
 1376060:                                     r3 = r6.bind(r7)(r3);
 1376061:                                     r5[r4] = r3;
 1376062:                                     return r1;
 1376063:                                 }
 1376064:                             };
 1376065:                             r2 = r3.bind(r4)(r2);
 1376066: case 281:
 1376067:                             r0 = undefined;
 1376068:                             return r0;
 1376069:                         }
 1376070:                     };
 1376071:                     r2 = r3.bind(r4)(r2);
 1376072:                     r6 = _closure0_slot5;
 1376073:                     r4 = r6.jsx;
 1376074:                     r2 = _closure0_slot0;
 1376075:                     r3 = r2.View;
 1376076:                     r2 = {'style': null, 'children': null};
 1376077:                     r7 = {'flex': 1, 'backgroundColor': null};
 1376078:                     r11 = _closure0_slot1;
 1376079:                     r11 = r11.default;
 1376080:                     r11 = r11.white;
 1376081:                     r7[1] = r11;
 1376082:                     r13 = r7;
 1376083:                     r10 = copyDataProperties(r14, r13);
 1376084:                     r2[0] = r7;
 1376085:                     r7 = r6.jsx;
 1376086:                     r5 = _closure0_slot4;
 1376087:                     r6 = r5.KeyValuePairsView;
 1376088:                     r5 = {'data': null, 'accentColor': null, 'footnoteHint': 'To change these settings, short tap on the gear icon on the Logger Screen'};
 1376089:                     r5[0] = r9;
 1376090:                     r5[1] = r8;
 1376091:                     r5 = r7.bind(r0)(r6, r5);
 1376092:                     r2[1] = r5;
 1376093:                     r2 = r4.bind(r0)(r3, r2);
 1376094:                     return r2;
 1376095:                 }
 1376096:             };
 1376097:             var _closure0_slot6 = r4;
 1376098:             r4 = global;
 1376099:             r9 = r4.Object;
 1376100:             r7 = r9.defineProperty;
 1376101:             r6 = '__esModule';
 1376102:             r5 = {'value': true};
 1376103:             r5 = r7.bind(r9)(r8, r6, r5);
 1376104:             r7 = r4.Object;
 1376105:             r6 = r7.defineProperty;
 1376106:             r5 = {'enumerable': true, 'get': null};
 1376107:             r4 = function() { // Original name: get, environment: r2
 1376108:                 r0 = _closure0_slot6;
 1376109:                 return r0;
 1376110:             };
 1376111:             r5[1] = r4;
 1376112:             r4 = 'default';
 1376113:             r4 = r6.bind(r7)(r8, r4, r5);
 1376114:             r4 = r1[r0];
 1376115:             r0 = undefined;
 1376116:             r4 = r3.bind(r0)(r4);
 1376117:             r4 = r1[r1];
 1376118:             r4 = r3.bind(r0)(r4);
 1376119:             var _closure0_slot0 = r4;
 1376120:             r4 = r1[r2];
 1376121:             r6 = r3.bind(r0)(r4);
 1376122:             if(!r6) { _fun2928_ip = 135; continue _fun2928 }
 1376123: case 124:
 1376124:             r5 = r6.__esModule;
 1376125:             r4 = r6;
 1376126:             if(r5) { _fun2928_ip = 148; continue _fun2928 }
 1376127: case 135:
 1376128:             r5 = {'default': null};
 1376129:             r5[0] = r6;
 1376130:             r4 = r5;
 1376131: case 148:
 1376132:             var _closure0_slot1 = r4;
 1376133:             r4 = r1[r3];
 1376134:             r4 = r3.bind(r0)(r4);
 1376135:             var _closure0_slot2 = r4;
 1376136:             r4 = r1[r4];
 1376137:             r4 = r3.bind(r0)(r4);
 1376138:             var _closure0_slot3 = r4;
 1376139:             r4 = r1[r5];
 1376140:             r4 = r3.bind(r0)(r4);
 1376141:             var _closure0_slot4 = r4;
 1376142:             r1 = r1[r6];
 1376143:             r1 = r3.bind(r0)(r1);
 1376144:             var _closure0_slot5 = r1;
 1376145:             return r0;
 1376146:         }
 1376147:     };
 1376148:     r3 = r8.bind(r2)(r3, r7, r6);
 1376149:     r8 = r0.__d;
 1376150:     r7 = 2922;
 1376151:     r6 = [1751, 614, 1854, 1815, 856, 2793, 1987, 2923, 1876, 2931, 53, 295, 1718, 2938, 2939, 2976, 2470, 2812, 3004, 3005, 3006, 1319, 1717, 615, 2668, 2484, 3008, 2443, 1563, 3009, 1853, 2403, 1814, 2503, 2460, 2811, 2441, 3011, 230];
 1376152:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
 1376153:         _fun2929: for(var _fun2929_ip = 0; ; ) switch(_fun2929_ip) {
 1376154: case 0:
 1376155:             r9 = a1;
 1376156:             r5 = a5;
 1376157:             r6 = a6;
 1376158:             r3 = function(a0) { // Original name: AudioButton, environment: r4
 1376159:                 _fun20997: for(var _fun20997_ip = 0; ; ) switch(_fun20997_ip) {
 1376160: case 0:
 1376161:                     r3 = a0;
 1376162:                     r12 = r3.path;
 1376163:                     r11 = r3.name;
 1376164:                     r1 = undefined;
 1376165:                     var _closure1_slot0 = r1;
 1376166:                     var _closure1_slot1 = r1;
 1376167:                     var _closure1_slot2 = r1;
 1376168:                     var _closure1_slot3 = r1;
 1376169:                     r6 = _closure0_slot10;
 1376170:                     r3 = r6.useState;
 1376171:                     r0 = false;
 1376172:                     r4 = r3.bind(r6)(r0);
 1376173:                     r5 = r4;
 1376174:                     r3 = r5[Symbol.iterator];
 1376175:                     r5 = r3().next;
 1376176:                     r4 = r5;
 1376177:                     r4 = r4().value;
 1376178:                     r7 = r3;
 1376179:                     r0 = r7 === r1;
 1376180:                     r14 = undefined;
 1376181:                     if(r0) { _fun20997_ip = 81; continue _fun20997 }
 1376182: case 78:
 1376183:                     r14 = r4;
 1376184: case 81:
 1376185:                     _closure1_slot0 = r14;
 1376186:                     r4 = undefined;
 1376187:                     if(r0) { _fun20997_ip = 115; continue _fun20997 }
 1376188: case 90:
 1376189:                     r5 = r5().value;
 1376190:                     r7 = r3;
 1376191:                     r2 = r7 === r1;
 1376192:                     r4 = undefined;
 1376193:                     r0 = r2;
 1376194:                     if(r2) { _fun20997_ip = 115; continue _fun20997 }
 1376195: case 109:
 1376196:                     r4 = r5;
 1376197:                     r0 = r2;
 1376198: case 115:
 1376199:                     _closure1_slot1 = r4;
 1376200:                     if(r0) { _fun20997_ip = 125; continue _fun20997 }
 1376201: case 122:
 1376202:                     r3.return();
 1376203: case 125:
 1376204:                     r4 = _closure0_slot5;
 1376205:                     r5 = r4.useAudioPlayer;
 1376206:                     r3 = {'uri': null};
 1376207:                     r24 = _closure0_slot40;
 1376208:                     r7 = global;
 1376209:                     r7 = r7.HermesInternal;
 1376210:                     r9 = r7.concat;
 1376211:                     r8 = '/';
 1376212:                     r25 = 'file://';
 1376213:                     r23 = r8;
 1376214:                     r22 = r12;
 1376215:                     r21 = r8;
 1376216:                     r20 = r11;
 1376217:                     r7 = r26[r9](r25, r24, r23, r22, r21, r20);
 1376218:                     r3[0] = r7;
 1376219:                     r3 = r5.bind(r1)(r3);
 1376220:                     _closure1_slot2 = r3;
 1376221:                     r4 = r4.useAudioPlayerStatus;
 1376222:                     r4 = r4.bind(r1)(r3);
 1376223:                     _closure1_slot3 = r4;
 1376224:                     r8 = r6.useEffect;
 1376225:                     r7 = new Array(0);
 1376226:                     r5 = function() { // Environment: r15
 1376227:                         _fun29994: for(var _fun29994_ip = 0; ; ) switch(_fun29994_ip) {
 1376228: case 0:
 1376229:                             r2 = _closure0_slot6;
 1376230:                             r2 = r2.recording;
 1376231:                             r0 = null;
 1376232:                             if(!(r2 == r0)) { _fun29994_ip = 44; continue _fun29994 }
 1376233: case 19:
 1376234:                             r1 = _closure0_slot5;
 1376235:                             r2 = r1.setAudioModeAsync;
 1376236:                             r0 = undefined;
 1376237:                             r1 = {'allowsRecording': false, 'shouldPlayInBackground': true, 'playsInSilentMode': true, 'interruptionMode': 'mixWithOthers'};
 1376238:                             r1 = r2.bind(r0)(r1);
 1376239:                             return r0;
 1376240: case 44:
 1376241:                             r0 = undefined;
 1376242:                             return r0;
 1376243:                         }
 1376244:                     };
 1376245:                     r5 = r8.bind(r6)(r5, r7);
 1376246:                     r7 = r6.useEffect;
 1376247:                     r4 = r4.didJustFinish;
 1376248:                     r5 = new Array(1);
 1376249:                     r5[0] = r4;
 1376250:                     r4 = function() { // Environment: r13
 1376251:                         _fun29995: for(var _fun29995_ip = 0; ; ) switch(_fun29995_ip) {
 1376252: case 0:
 1376253:                             r3 = _closure1_slot3;
 1376254:                             r3 = r3.didJustFinish;
 1376255:                             if(!r3) { _fun29995_ip = 29; continue _fun29995 }
 1376256: case 16:
 1376257:                             r2 = _closure1_slot1;
 1376258:                             r1 = false;
 1376259:                             r0 = undefined;
 1376260:                             r2 = r2.bind(r0)(r1);
 1376261: case 29:
 1376262:                             r0 = undefined;
 1376263:                             return r0;
 1376264:                         }
 1376265:                     };
 1376266:                     r4 = r7.bind(r6)(r4, r5);
 1376267:                     r5 = r6.useEffect;
 1376268:                     r4 = new Array(2);
 1376269:                     r4[0] = r3;
 1376270:                     r4[1] = r14;
 1376271:                     r3 = function() { // Environment: r13
 1376272:                         _fun29996: for(var _fun29996_ip = 0; ; ) switch(_fun29996_ip) {
 1376273: case 0:
 1376274:                             r2 = _closure1_slot0;
 1376275:                             r3 = _closure1_slot2;
 1376276:                             if(r2) { _fun29996_ip = 26; continue _fun29996 }
 1376277: case 14:
 1376278:                             r2 = r3.pause;
 1376279:                             r2 = r2.bind(r3)();
 1376280:                             _fun29996_ip = 49; continue _fun29996;
 1376281: case 26:
 1376282:                             r2 = r3.seekTo;
 1376283:                             r0 = 0;
 1376284:                             r2 = r2.bind(r3)(r0);
 1376285:                             r2 = r3.play;
 1376286:                             r2 = r2.bind(r3)();
 1376287: case 49:
 1376288:                             r1 = undefined;
 1376289:                             return r1;
 1376290:                         }
 1376291:                     };
 1376292:                     r3 = r5.bind(r6)(r3, r4);
 1376293:                     r12 = _closure0_slot39;
 1376294:                     r5 = r12.jsxs;
 1376295:                     r11 = _closure0_slot11;
 1376296:                     r4 = r11.View;
 1376297:                     r3 = {'style': null, 'children': null};
 1376298:                     r6 = {'flex': 1, 'alignItems': 'center', 'justifyContent': 'center', 'backgroundColor': null, 'paddingBottom': 100};
 1376299:                     r17 = _closure0_slot25;
 1376300:                     r7 = r17.default;
 1376301:                     r7 = r7.white;
 1376302:                     r6[3] = r7;
 1376303:                     r3[0] = r6;
 1376304:                     r8 = r12.jsx;
 1376305:                     r10 = _closure0_slot3;
 1376306:                     r7 = r10.default;
 1376307:                     r6 = {'name': 'volume-high', 'size': 256, 'style': null};
 1376308:                     r9 = {'color': null};
 1376309:                     r16 = r17.default;
 1376310:                     r16 = r16.lightgrey1;
 1376311:                     r9[0] = r16;
 1376312:                     r6[2] = r9;
 1376313:                     r7 = r8.bind(r1)(r7, r6);
 1376314:                     r6 = new Array(2);
 1376315:                     r6[0] = r7;
 1376316:                     r9 = r12.jsxs;
 1376317:                     r8 = r11.TouchableOpacity;
 1376318:                     r7 = {'onPress': null, 'style': null, 'children': null};
 1376319:                     r13 = function() { // Original name: onPress, environment: r13
 1376320:                         r2 = _closure1_slot1;
 1376321:                         r3 = _closure1_slot0;
 1376322:                         r0 = !r3;
 1376323:                         r1 = undefined;
 1376324:                         r2 = r2.bind(r1)(r0);
 1376325:                         return r1;
 1376326:                     };
 1376327:                     r7[0] = r13;
 1376328:                     r13 = {'alignItems': 'center'};
 1376329:                     r7[1] = r13;
 1376330:                     r16 = r12.jsx;
 1376331:                     r13 = r10.default;
 1376332:                     r18 = 'play';
 1376333:                     if(!r14) { _fun20997_ip = 463; continue _fun20997 }
 1376334: case 459:
 1376335:                     r18 = 'square';
 1376336: case 463:
 1376337:                     r10 = {'name': null, 'size': 46, 'style': null};
 1376338:                     r10[0] = r18;
 1376339:                     r18 = {'color': null, 'marginBottom': 5};
 1376340:                     r19 = r17.default;
 1376341:                     r19 = r19.grey3;
 1376342:                     r18[0] = r19;
 1376343:                     r10[2] = r18;
 1376344:                     r13 = r16.bind(r1)(r13, r10);
 1376345:                     r10 = new Array(2);
 1376346:                     r10[0] = r13;
 1376347:                     r13 = r12.jsx;
 1376348:                     r12 = r11.Text;
 1376349:                     r11 = {'style': null, 'children': null};
 1376350:                     r16 = {'color': null, 'fontFamily': null, 'fontSize': 16};
 1376351:                     r18 = r17.default;
 1376352:                     r18 = r18.grey3;
 1376353:                     r16[0] = r18;
 1376354:                     r17 = r17.default;
 1376355:                     r17 = r17.regularFont;
 1376356:                     r16[1] = r17;
 1376357:                     r11[0] = r16;
 1376358:                     r15 = _closure0_slot23;
 1376359:                     r17 = r15.i18n;
 1376360:                     r16 = r17.t;
 1376361:                     if(r14) { _fun20997_ip = 605; continue _fun20997 }
 1376362: case 594:
 1376363:                     r14 = 'plotsScreen.startPlaying';
 1376364:                     r14 = r16.bind(r17)(r14);
 1376365:                     _fun20997_ip = 614; continue _fun20997;
 1376366: case 605:
 1376367:                     r15 = 'plotsScreen.stopPlaying';
 1376368:                     r14 = r16.bind(r17)(r15);
 1376369: case 614:
 1376370:                     r11[1] = r14;
 1376371:                     r11 = r13.bind(r1)(r12, r11);
 1376372:                     r10[1] = r11;
 1376373:                     r7[2] = r10;
 1376374:                     r7 = r9.bind(r1)(r8, r7);
 1376375:                     r6[1] = r7;
 1376376:                     r3[1] = r6;
 1376377:                     r3 = r5.bind(r1)(r4, r3);
 1376378:                     return r3;
 1376379:                 }
 1376380:             };
 1376381:             var _closure0_slot47 = r3;
 1376382:             r3 = function(a0, a1, a2, a3) { // Original name: setHeaderShareUrl, environment: r4
 1376383:                 r5 = a0;
 1376384:                 var _closure1_slot0 = r5;
 1376385:                 r3 = a1;
 1376386:                 r1 = a2;
 1376387:                 var _closure1_slot1 = r1;
 1376388:                 r1 = a3;
 1376389:                 var _closure1_slot2 = r1;
 1376390:                 r2 = r3.setOptions;
 1376391:                 r1 = {'title': null, 'headerRight': null};
 1376392:                 r6 = _closure0_slot35;
 1376393:                 r6 = r6.fixName;
 1376394:                 r5 = r5.params;
 1376395:                 r8 = r5.name;
 1376396:                 r7 = r8.split;
 1376397:                 r5 = '.';
 1376398:                 r5 = r7.bind(r8)(r5);
 1376399:                 r5 = r5[r0];
 1376400:                 r0 = undefined;
 1376401:                 r5 = r6.bind(r0)(r5);
 1376402:                 r1[0] = r5;
 1376403:                 r4 = function() { // Original name: headerRight, environment: r4
 1376404:                     r8 = _closure0_slot39;
 1376405:                     r3 = r8.jsx;
 1376406:                     r4 = _closure0_slot11;
 1376407:                     r2 = r4.TouchableOpacity;
 1376408:                     r1 = {'style': null, 'onPress': null, 'children': null};
 1376409:                     r5 = {'width': 32, 'height': 32, 'alignItems': 'center', 'justifyContent': 'center'};
 1376410:                     r1[0] = r5;
 1376411:                     r5 = function() { // Original name: onPress, environment: r11
 1376412:                         r6 = _closure0_slot4;
 1376413:                         r5 = r6.captureMessage;
 1376414:                         r3 = {'level': 'info', 'extra': null};
 1376415:                         r2 = {'exportType': null};
 1376416:                         r7 = _closure1_slot0;
 1376417:                         r7 = r7.params;
 1376418:                         r9 = r7.name;
 1376419:                         r7 = global;
 1376420:                         r7 = r7.HermesInternal;
 1376421:                         r8 = r7.concat;
 1376422:                         r7 = 'standalone ';
 1376423:                         r7 = r8.bind(r7)(r9);
 1376424:                         r2[0] = r7;
 1376425:                         r3[1] = r2;
 1376426:                         r2 = 'Exporting recordings';
 1376427:                         r2 = r5.bind(r6)(r2, r3);
 1376428:                         r1 = _closure0_slot18;
 1376429:                         r3 = r1.default;
 1376430:                         r2 = r3.open;
 1376431:                         r1 = {'urls': null};
 1376432:                         r5 = _closure1_slot1;
 1376433:                         r4 = new Array(1);
 1376434:                         r4[0] = r5;
 1376435:                         r1[0] = r4;
 1376436:                         r3 = r2.bind(r3)(r1);
 1376437:                         r2 = r3.catch;
 1376438:                         r0 = undefined;
 1376439:                         r1 = function() {
 1376440:                             r0 = undefined;
 1376441:                             return r0;
 1376442:                         };
 1376443:                         r1 = r2.bind(r3)(r1);
 1376444:                         return r0;
 1376445:                     };
 1376446:                     r1[1] = r5;
 1376447:                     r6 = r8.jsx;
 1376448:                     r5 = r4.View;
 1376449:                     r4 = {'style': null, 'children': null};
 1376450:                     r9 = {'alignItems': 'center', 'justifyContent': 'center'};
 1376451:                     r4[0] = r9;
 1376452:                     r9 = r8.jsx;
 1376453:                     r7 = _closure0_slot3;
 1376454:                     r8 = r7.default;
 1376455:                     r7 = {'name': 'share-outline', 'size': 28, 'style': null};
 1376456:                     r10 = {'color': null};
 1376457:                     r11 = _closure1_slot2;
 1376458:                     r10[0] = r11;
 1376459:                     r7[2] = r10;
 1376460:                     r0 = undefined;
 1376461:                     r7 = r9.bind(r0)(r8, r7);
 1376462:                     r4[1] = r7;
 1376463:                     r4 = r6.bind(r0)(r5, r4);
 1376464:                     r1[2] = r4;
 1376465:                     r1 = r3.bind(r0)(r2, r1);
 1376466:                     return r1;
 1376467:                 };
 1376468:                 r1[1] = r4;
 1376469:                 r1 = r2.bind(r3)(r1);
 1376470:                 return r0;
 1376471:             };
 1376472:             var _closure0_slot48 = r3;
 1376473:             r3 = function(a0) { // Original name: CameraView, environment: r4
 1376474:                 _fun20999: for(var _fun20999_ip = 0; ; ) switch(_fun20999_ip) {
 1376475: case 0:
 1376476:                     r4 = a0;
 1376477:                     r5 = r4.path;
 1376478:                     var _closure1_slot0 = r5;
 1376479:                     r8 = r4.accentColor;
 1376480:                     var _closure1_slot1 = r8;
 1376481:                     r6 = r4.route;
 1376482:                     var _closure1_slot2 = r6;
 1376483:                     r4 = r4.navigation;
 1376484:                     var _closure1_slot3 = r4;
 1376485:                     r2 = undefined;
 1376486:                     var _closure1_slot4 = r2;
 1376487:                     var _closure1_slot5 = r2;
 1376488:                     var _closure1_slot6 = r2;
 1376489:                     var _closure1_slot7 = r2;
 1376490:                     var _closure1_slot8 = r2;
 1376491:                     r4 = _closure0_slot32;
 1376492:                     r4 = r4.useHorizontalSafePadding;
 1376493:                     r7 = r4.bind(r2)();
 1376494:                     r11 = _closure0_slot10;
 1376495:                     r4 = r11.useState;
 1376496:                     r6 = r4.bind(r11)();
 1376497:                     r10 = r6;
 1376498:                     r4 = r10[Symbol.iterator];
 1376499:                     r10 = r4().next;
 1376500:                     r6 = r10;
 1376501:                     r6 = r6().value;
 1376502:                     r12 = r4;
 1376503:                     r1 = r12 === r2;
 1376504:                     r18 = undefined;
 1376505:                     if(r1) { _fun20999_ip = 123; continue _fun20999 }
 1376506: case 120:
 1376507:                     r18 = r6;
 1376508: case 123:
 1376509:                     _closure1_slot4 = r18;
 1376510:                     r6 = undefined;
 1376511:                     if(r1) { _fun20999_ip = 157; continue _fun20999 }
 1376512: case 132:
 1376513:                     r10 = r10().value;
 1376514:                     r12 = r4;
 1376515:                     r3 = r12 === r2;
 1376516:                     r6 = undefined;
 1376517:                     r1 = r3;
 1376518:                     if(r3) { _fun20999_ip = 157; continue _fun20999 }
 1376519: case 151:
 1376520:                     r6 = r10;
 1376521:                     r1 = r3;
 1376522: case 157:
 1376523:                     _closure1_slot5 = r6;
 1376524:                     if(r1) { _fun20999_ip = 167; continue _fun20999 }
 1376525: case 164:
 1376526:                     r4.return();
 1376527: case 167:
 1376528:                     r6 = r11.useState;
 1376529:                     r4 = new Array(0);
 1376530:                     r4 = r6.bind(r11)(r4);
 1376531:                     r12 = r4;
 1376532:                     r6 = r12[Symbol.iterator];
 1376533:                     r12 = r6().next;
 1376534:                     r4 = r12;
 1376535:                     r10 = r4().value;
 1376536:                     r4 = r6;
 1376537:                     r1 = r4 === r2;
 1376538:                     r4 = undefined;
 1376539:                     if(r1) { _fun20999_ip = 209; continue _fun20999 }
 1376540: case 206:
 1376541:                     r4 = r10;
 1376542: case 209:
 1376543:                     _closure1_slot6 = r4;
 1376544:                     r10 = undefined;
 1376545:                     if(r1) { _fun20999_ip = 243; continue _fun20999 }
 1376546: case 218:
 1376547:                     r12 = r12().value;
 1376548:                     r13 = r6;
 1376549:                     r3 = r13 === r2;
 1376550:                     r10 = undefined;
 1376551:                     r1 = r3;
 1376552:                     if(r3) { _fun20999_ip = 243; continue _fun20999 }
 1376553: case 237:
 1376554:                     r10 = r12;
 1376555:                     r1 = r3;
 1376556: case 243:
 1376557:                     _closure1_slot7 = r10;
 1376558:                     if(r1) { _fun20999_ip = 253; continue _fun20999 }
 1376559: case 250:
 1376560:                     r6.return();
 1376561: case 253:
 1376562:                     r10 = r11.useMemo;
 1376563:                     r6 = new Array(2);
 1376564:                     r6[0] = r18;
 1376565:                     r6[1] = r5;
 1376566:                     r5 = function() { // Environment: r17
 1376567:                         _fun29999: for(var _fun29999_ip = 0; ; ) switch(_fun29999_ip) {
 1376568: case 0:
 1376569:                             r2 = _closure1_slot4;
 1376570:                             r1 = null;
 1376571:                             if(!(r2 != r1)) { _fun29999_ip = 92; continue _fun29999 }
 1376572: case 13:
 1376573:                             r4 = r2.length;
 1376574:                             r0 = 0;
 1376575:                             if(!(r4 !== r0)) { _fun29999_ip = 92; continue _fun29999 }
 1376576: case 24:
 1376577:                             r6 = r2[r0];
 1376578:                             r5 = r6.endsWith;
 1376579:                             r4 = '.mp4';
 1376580:                             r4 = r5.bind(r6)(r4);
 1376581:                             if(!r4) { _fun29999_ip = 92; continue _fun29999 }
 1376582: case 46:
 1376583:                             r13 = _closure0_slot40;
 1376584:                             r11 = _closure1_slot0;
 1376585:                             r9 = r2[r0];
 1376586:                             r2 = global;
 1376587:                             r2 = r2.HermesInternal;
 1376588:                             r5 = r2.concat;
 1376589:                             r10 = '/Camera/';
 1376590:                             r12 = '/';
 1376591:                             r14 = 'file://';
 1376592:                             r2 = r15[r5](r14, r13, r12, r11, r10, r9);
 1376593:                             return r2;
 1376594: case 92:
 1376595:                             return r1;
 1376596:                         }
 1376597:                     };
 1376598:                     r6 = r10.bind(r11)(r5, r6);
 1376599:                     r10 = _closure0_slot7;
 1376600:                     r5 = r10.useVideoPlayer;
 1376601:                     r13 = r5.bind(r2)(r6);
 1376602:                     r6 = r11.useMemo;
 1376603:                     r5 = new Array(2);
 1376604:                     r5[0] = r4;
 1376605:                     r5[1] = r18;
 1376606:                     r4 = function() { // Environment: r17
 1376607:                         _fun30000: for(var _fun30000_ip = 0; ; ) switch(_fun30000_ip) {
 1376608: case 0:
 1376609:                             r10 = _closure1_slot4;
 1376610:                             r7 = null;
 1376611:                             if(!(r10 == r7)) { _fun30000_ip = 17; continue _fun30000 }
 1376612: case 13:
 1376613:                             r10 = new Array(0);
 1376614: case 17:
 1376615:                             r9 = new Array(0);
 1376616:                             r10 = r10.length;
 1376617:                             r0 = 0;
 1376618:                             r6 = r0 < r10;
 1376619:                             r4 = 1;
 1376620:                             r5 = 50;
 1376621:                             r1 = 0;
 1376622:                             if(!r6) { _fun30000_ip = 109; continue _fun30000 }
 1376623: case 46:
 1376624:                             r10 = r9.push;
 1376625:                             r10 = r10.bind(r9)(r0);
 1376626:                             r10 = _closure1_slot6;
 1376627:                             r10 = r10[r1];
 1376628:                             r3 = r1;
 1376629:                             r2 = r0;
 1376630:                             r6 = r5;
 1376631:                             if(!r10) { _fun30000_ip = 80; continue _fun30000 }
 1376632: case 76:
 1376633:                             r6 = _closure0_slot50;
 1376634: case 80:
 1376635:                             r10 = _closure1_slot4;
 1376636:                             if(!(r10 == r7)) { _fun30000_ip = 92; continue _fun30000 }
 1376637: case 88:
 1376638:                             r10 = new Array(0);
 1376639: case 92:
 1376640:                             r0 = r2 + r6;
 1376641:                             r1 = r3 + r4;
 1376642:                             r10 = r10.length;
 1376643:                             if(r1 < r10) { _fun30000_ip = 46; continue _fun30000 }
 1376644: case 109:
 1376645:                             return r9;
 1376646:                         }
 1376647:                     };
 1376648:                     r4 = r6.bind(r11)(r4, r5);
 1376649:                     _closure1_slot8 = r4;
 1376650:                     r6 = r11.useEffect;
 1376651:                     r5 = new Array(0);
 1376652:                     r4 = function() { // Environment: r17
 1376653:                         r0 = undefined;
 1376654:                         r1 = async function() { // Original name: inner, environment: r1
 1376655:                             r0 = undefined;
 1376656:                             r2 = undefined;
 1376657:                             r2 = arguments;
 1376658:                             r4 = r2;
 1376659:                             r3 = makeAsyncIterator;
 1376660:                             r2 = function* () { // Original name: ?anon_2_inner, environment: r2
 1376661:                                 r0 = 0;
 1376662:                                 var _closure2_slot2 = r0;
 1376663:                                 var _closure2_slot3 = r0;
 1376664:                                 r1 = function* () { // Original name: ?anon_2_inner, environment: r1
 1376665:                                     _fun39106: for(var _fun39106_ip = 0; ; ) switch(_fun39106_ip) {
 1376666: case 0:
 1376667:                                         r0 = _closure2_slot3;
 1376668:                                         r2 = r0;
 1376669:                                         r4 = 2;
 1376670:                                         if(!(r0 !== r4)) { _fun39106_ip = 498; continue _fun39106 }
 1376671: case 20:
 1376672:                                         r0 = arguments[1];
 1376673:                                         r3 = arguments[0];
 1376674:                                         r5 = r2;
 1376675:                                         r6 = 3;
 1376676:                                         if(!(r5 !== r6)) { _fun39106_ip = 465; continue _fun39106 }
 1376677: case 39: // try_start_0
 1376678:                                         r2 = r4;
 1376679:                                         _closure2_slot3 = r4;
 1376680:                                         r5 = _closure2_slot2;
 1376681:                                         r11 = 0;
 1376682:                                         if(!(r11 !== r5)) { _fun39106_ip = 299; continue _fun39106 }
 1376683: case 59:
 1376684:                                         r5 = 1;
 1376685:                                         if(!(r3 !== r5)) { _fun39106_ip = 290; continue _fun39106 }
 1376686: case 69:
 1376687:                                         if(!(r3 !== r4)) { _fun39106_ip = 271; continue _fun39106 }
 1376688: case 76:
 1376689:                                         r5 = _closure2_slot0;
 1376690:                                         r7 = _closure2_slot1;
 1376691:                                         _env_r5_slot0 = r0;
 1376692:                                         r9 = _env_r7_slot5;
 1376693:                                         r12 = _env_r5_slot0;
 1376694:                                         r10 = r12.filter;
 1376695:                                         r8 = undefined;
 1376696:                                         r7 = function(a0) {
 1376697:                                             r3 = a0;
 1376698:                                             r2 = r3.endsWith;
 1376699:                                             r1 = '.json';
 1376700:                                             r1 = r2.bind(r3)(r1);
 1376701:                                             r0 = !r1;
 1376702:                                             return r0;
 1376703:                                         };
 1376704:                                         r10 = r10.bind(r12)(r7);
 1376705:                                         r7 = r10.sort;
 1376706:                                         r7 = r7.bind(r10)();
 1376707:                                         r7 = r9.bind(r8)(r7);
 1376708:                                         r5 = _env_r5_slot0;
 1376709:                                         r5 = r5.length;
 1376710:                                         if(!(r5 > r11)) { _fun39106_ip = 256; continue _fun39106 }
 1376711: case 141:
 1376712:                                         r5 = _closure2_slot0;
 1376713:                                         r5 = _env_r5_slot0;
 1376714:                                         r8 = r5[r0];
 1376715:                                         r7 = r8.endsWith;
 1376716:                                         r5 = '.mp4';
 1376717:                                         r5 = r7.bind(r8)(r5);
 1376718:                                         if(!r5) { _fun39106_ip = 256; continue _fun39106 }
 1376719: case 171:
 1376720:                                         r7 = _closure2_slot0;
 1376721:                                         r5 = _closure2_slot1;
 1376722:                                         r10 = _closure1_slot48;
 1376723:                                         r9 = _env_r5_slot2;
 1376724:                                         r8 = _env_r5_slot3;
 1376725:                                         r22 = _closure1_slot40;
 1376726:                                         r20 = _env_r5_slot0;
 1376727:                                         r7 = _env_r7_slot0;
 1376728:                                         r18 = r7[r0];
 1376729:                                         r7 = global;
 1376730:                                         r7 = r7.HermesInternal;
 1376731:                                         r14 = r7.concat;
 1376732:                                         r19 = '/Camera/';
 1376733:                                         r21 = '/';
 1376734:                                         r23 = 'file://';
 1376735:                                         r20 = r24[r14](r23, r22, r21, r20, r19, r18);
 1376736:                                         r19 = _env_r5_slot1;
 1376737:                                         r23 = 0;
 1376738:                                         r22 = r9;
 1376739:                                         r21 = r8;
 1376740:                                         r5 = r24[r10](r23, r22, r21, r20, r19);
 1376741: case 256:
 1376742:                                         r2 = r6;
 1376743:                                         _closure2_slot3 = r6;
 1376744: case 263: // try_end0
 1376745:                                         r5 = {'value': undefined, 'done': true};
 1376746:                                         return r5;
 1376747: case 271: // try_start_1
 1376748:                                         r2 = r6;
 1376749:                                         _closure2_slot3 = r6;
 1376750: case 278: // try_end1
 1376751:                                         r5 = {'value': null, 'done': true};
 1376752:                                         r5[0] = r0;
 1376753:                                         return r5;
 1376754: case 290: // try_start_2
 1376755:                                         r2 = r6;
 1376756:                                         _closure2_slot3 = r6;
 1376757:                                         throw r0;
 1376758: case 299:
 1376759:                                         r5 = 1;
 1376760:                                         if(!(r3 !== r5)) { _fun39106_ip = 445; continue _fun39106 }
 1376761: case 309:
 1376762:                                         if(!(r3 !== r4)) { _fun39106_ip = 426; continue _fun39106 }
 1376763: case 313:
 1376764:                                         var _closure2_slot1 = r7;
 1376765:                                         var _closure2_slot0 = r9;
 1376766:                                         r8 = undefined;
 1376767:                                         var _closure3_slot0 = r8;
 1376768:                                         r8 = _closure1_slot12;
 1376769:                                         r8 = r8.default;
 1376770:                                         r9 = r8.fs;
 1376771:                                         r8 = r9.ls;
 1376772:                                         r22 = _closure1_slot40;
 1376773:                                         r20 = _closure1_slot0;
 1376774:                                         r7 = global;
 1376775:                                         r7 = r7.HermesInternal;
 1376776:                                         r12 = r7.concat;
 1376777:                                         r19 = '/Camera';
 1376778:                                         r21 = '/';
 1376779:                                         r23 = '';
 1376780:                                         r7 = r24[r12](r23, r22, r21, r20, r19);
 1376781:                                         r7 = r8.bind(r9)(r7);
 1376782:                                         _closure2_slot2 = r5;
 1376783:                                         r2 = r5;
 1376784:                                         _closure2_slot3 = r5;
 1376785: case 414: // try_end2
 1376786:                                         r5 = {'value': null, 'done': false};
 1376787:                                         r5[0] = r7;
 1376788:                                         return r5;
 1376789: case 426: // try_start_3
 1376790:                                         r2 = r6;
 1376791:                                         _closure2_slot3 = r6;
 1376792: case 433: // try_end3
 1376793:                                         r5 = {'value': null, 'done': true};
 1376794:                                         r5[0] = r0;
 1376795:                                         return r5;
 1376796: case 445: // try_start_4
 1376797:                                         r2 = r6;
 1376798:                                         _closure2_slot3 = r6;
 1376799:                                         throw r0;
 1376800: case 454: // try_end4 // catch_target0 // catch_target1 // catch_target2 // catch_target3 // catch_target4
 1376801:                                         CatchBlockStart(arg_register=5);
 1376802:                                         r2 = r6;
 1376803:                                         _closure2_slot3 = r6;
 1376804:                                         throw r5;
 1376805: case 465:
 1376806:                                         r5 = 1;
 1376807:                                         if(!(r3 !== r5)) { _fun39106_ip = 496; continue _fun39106 }
 1376808: case 472:
 1376809:                                         if(!(r3 !== r4)) { _fun39106_ip = 484; continue _fun39106 }
 1376810: case 476:
 1376811:                                         r3 = {'value': undefined, 'done': true};
 1376812:                                         return r3;
 1376813: case 484:
 1376814:                                         r3 = {'value': null, 'done': true};
 1376815:                                         r3[0] = r0;
 1376816:                                         return r3;
 1376817: case 496:
 1376818:                                         throw r0;
 1376819: case 498:
 1376820:                                         r0 = 3;
 1376821:                                         r2 = r0;
 1376822:                                         _closure2_slot3 = r0;
 1376823:                                         r22 = 'Generator functions may not be called on executing generators';
 1376824:                                         r0 = throwTypeError(r23);
 1376825:                                     }
 1376826:                                 };
 1376827:                                 return r1;
 1376828:                             };
 1376829:                             r1 = this;
 1376830:                             r2 = r3.bind(r0)(r2, r1, r4);
 1376831:                             return r2;
 1376832:                         };
 1376833:                         r1 = r1.bind(r0)();
 1376834:                         return r0;
 1376835:                     };
 1376836:                     r4 = r6.bind(r11)(r4, r5);
 1376837:                     r1 = null;
 1376838:                     if(!(r18 != r1)) { _fun20999_ip = 993; continue _fun20999 }
 1376839: case 357:
 1376840:                     r4 = r18.length;
 1376841:                     r0 = 0;
 1376842:                     if(!(r4 !== r0)) { _fun20999_ip = 898; continue _fun20999 }
 1376843: case 371:
 1376844:                     r6 = r18[r0];
 1376845:                     r5 = r6.endsWith;
 1376846:                     r4 = '.mp4';
 1376847:                     r4 = r5.bind(r6)(r4);
 1376848:                     r11 = _closure0_slot39;
 1376849:                     if(r4) { _fun20999_ip = 789; continue _fun20999 }
 1376850: case 400:
 1376851:                     r6 = r11.jsxs;
 1376852:                     r14 = _closure0_slot11;
 1376853:                     r5 = r14.View;
 1376854:                     r4 = {'style': null, 'children': null};
 1376855:                     r12 = {'flex': 1, 'backgroundColor': null};
 1376856:                     r20 = _closure0_slot25;
 1376857:                     r15 = r20.default;
 1376858:                     r15 = r15.white;
 1376859:                     r12[1] = r15;
 1376860:                     r28 = r12;
 1376861:                     r27 = r7;
 1376862:                     r15 = copyDataProperties(r29, r28);
 1376863:                     r4[0] = r12;
 1376864:                     r16 = r11.jsxs;
 1376865:                     r15 = r14.View;
 1376866:                     r12 = {'style': null, 'children': null};
 1376867:                     r19 = {'borderBottomColor': null, 'borderBottomWidth': 0.5, 'flexDirection': 'row', 'paddingTop': 8, 'paddingBottom': 10, 'justifyContent': 'center', 'alignItems': 'center'};
 1376868:                     r21 = r20.default;
 1376869:                     r21 = r21.grey5;
 1376870:                     r19[0] = r21;
~~~

## ExportScreen enclosing module initializer

Scanned source lines 1368171–1374730.
Module registration ID candidates in this window:
- Line 1374052: r7 = 2920;

Function markers in the enclosing initializer:
- Line 1368905: r6 = function(a0) { // Original name: handleDeleteBackup, environment: r25
- Line 1369111: r30 = function(a0) { // Original name: renderActivityItem, environment: r25
- Line 1369294: r31 = function(a0) { // Original name: keyExtractor
- Line 1369389: r21 = function(a0) { // Original name: renderCloudItem, environment: r25
- Line 1369592: r24 = function() { // Original name: onPress, environment: r20
- Line 1369631: r20 = function() { // Original name: onPress, environment: r20
- Line 1369671: r7 = function() { // Original name: onPress, environment: r7
- Line 1369886: r25 = function() { // Original name: onPress, environment: r25
- Line 1370054: r22 = function(a0) { // Original name: keyExtractor
- Line 1370088: r2 = function() { // Original name: get, environment: r3
- Line 1370298: r5 = function(a0) { // Original name: addLogLineFn, environment: r3
- Line 1370339: r4 = function(a0) { // Original name: addAlertLineFn, environment: r3
- Line 1370378: r2 = function(a0) { // Original name: ConsoleScreen, environment: r3
- Line 1370534: r5 = function(a0) { // Original name: addLogLine, environment: r3
- Line 1370592: r3 = function(a0) { // Original name: addAlertLine, environment: r3
- Line 1370713: r21 = function() { // Original name: onPress, environment: r12
- Line 1370780: r13 = function(a0) { // Original name: keyExtractor
- Line 1370790: r12 = function(a0) { // Original name: renderItem, environment: r12
- Line 1370808: r11 = function() { // Original name: ListFooterComponent, environment: r11
- Line 1370836: r2 = function(a0) { // Original name: LogEntry, environment: r3
- Line 1370915: r7 = function() { // Original name: get, environment: r3
- Line 1370925: r7 = function() { // Original name: get, environment: r3
- Line 1370935: r7 = function() { // Original name: get, environment: r3
- Line 1370942: r7 = function() { // Original name: clearLogLines, environment: r3
- Line 1371050: r1 = function(a0) { // Original name: DuplicationInfo, environment: r2
- Line 1371139: r1 = function(a0) { // Original name: RenderSection, environment: r2
- Line 1371305: r24 = function() { // Original name: generatingFunc, environment: r17
- Line 1371350: r22 = function() { // Original name: generatingFunc, environment: r17
- Line 1371461: r16 = function(a0) { // Original name: onChangeText, environment: r17
- Line 1371496: r17 = function() { // Original name: onPress, environment: r17
- Line 1371644: r1 = function(a0) { // Original name: Emoji, environment: r2
- Line 1371717: r14 = function() { // Original name: onPress, environment: r10
- Line 1371731: r12 = function(a0) { // Original name: handlePick, environment: r10
- Line 1371741: r10 = function() { // Original name: onClose, environment: r10
- Line 1371757: r1 = function(a0) { // Original name: CreateStoryScreen, environment: r2
- Line 1372284: r11 = function(a0, a1) { // Original name: keyExtractor
- Line 1372291: r11 = function(a0) { // Original name: renderSectionHeader, environment: r9
- Line 1372317: r11 = function(a0) { // Original name: renderItem, environment: r9
- Line 1372360: r10 = function() { // Original name: renderSectionFooter, environment: r10
- Line 1372373: r9 = function() { // Original name: ListFooterComponent, environment: r9
- Line 1372386: r8 = function() { // Original name: onPress, environment: r13
- Line 1372554: r1 = function() { // Original name: get, environment: r2
- Line 1372626: r7 = function() { // Original name: get, environment: r7
- Line 1372759: r2 = function(a0) { // Original name: EmojiPicker, environment: r3
- Line 1372988: r8 = function() { // Original name: startOpenAnimation, environment: r19
- Line 1373108: r30 = function() { // Original name: handleClose, environment: r19
- Line 1373179: r6 = function(a0) { // Original name: handleSelect, environment: r19
- Line 1373266: r11 = function() { // Original name: onStartShouldSetPanResponder
- Line 1373271: r11 = function(a0, a1) { // Original name: onMoveShouldSetPanResponder
- Line 1373279: r11 = function(a0, a1) { // Original name: onPanResponderMove, environment: r19
- Line 1373311: r11 = function(a0, a1) { // Original name: onPanResponderRelease, environment: r19
- Line 1373488: r7 = function() { // Original name: onPress, environment: r7
- Line 1373522: r29 = function() { // Original name: onPress, environment: r19
- Line 1373555: r20 = function(a0) { // Original name: keyExtractor
- Line 1373561: r20 = function(a0, a1) { // Original name: getItemLayout, environment: r19
- Line 1373572: r19 = function(a0) { // Original name: renderItem, environment: r19
- Line 1373604: r9 = function() { // Original name: onPress, environment: r7
- Line 1373613: r7 = function() { // Original name: onLongPress, environment: r7
- Line 1373737: r7 = function() { // Original name: get, environment: r3
- Line 1373822: r4 = function(a0) { // Original name: skinTones, environment: r3
- Line 1373831: r4 = function(a0) { // Original name: categoryLabel, environment: r3
- Line 1373933: r1 = function() { // Original name: get, environment: r2
- Line 1373943: r1 = function() { // Original name: get, environment: r2
- Line 1373953: r1 = function() { // Original name: get, environment: r2
- Line 1373963: r1 = function() { // Original name: get, environment: r2
- Line 1374060: r5 = function(a0) { // Original name: RenderSection, environment: r3
- Line 1374174: r6 = function() { // Original name: onPress, environment: r6
- Line 1374327: r6 = function() { // Original name: onPress, environment: r6
- Line 1374464: r5 = function(a0) { // Original name: AggregationOptions, environment: r3
- Line 1374479: r4 = function() { // Original name: onPress, environment: r12
- Line 1374604: r5 = function(a0) { // Original name: SectionHeader, environment: r3
- Line 1374671: r5 = function(a0) { // Original name: ExportScreen, environment: r3

### Complete prelude / dependency registration context

~~~text
 1368171:                                     if(!(r0 !== r4)) { _fun38011_ip = 2362; continue _fun38011 }
 1368172: case 20:
 1368173:                                     r0 = arguments[1];
 1368174:                                     r3 = a0;
 1368175:                                     r36 = r2;
 1368176:                                     r7 = 3;
 1368177:                                     r5 = 1;
 1368178:                                     r35 = 0;
 1368179:                                     r34 = undefined;
 1368180:                                     r33 = 'backupsScreen.downloadFailed';
 1368181:                                     r32 = 'backupsScreen.invalidLocalPath';
 1368182:                                     r31 = global;
 1368183:                                     r30 = '.zip';
 1368184:                                     r29 = '/';
 1368185:                                     r28 = '';
 1368186:                                     r27 = false;
 1368187:                                     r26 = '..';
 1368188:                                     r25 = '.';
 1368189:                                     r23 = null;
 1368190:                                     r22 = 9;
 1368191:                                     r21 = 10;
 1368192:                                     r20 = 'backupsScreen.genericDownloadError';
 1368193:                                     r19 = ':';
 1368194:                                     r18 = 'Download failed for ';
 1368195:                                     r17 = 5;
 1368196:                                     r16 = 4;
 1368197:                                     r15 = true;
 1368198:                                     r14 = 'Failed to download backup, HTTP status: ';
 1368199:                                     r13 = 6;
 1368200:                                     r12 = 7;
 1368201:                                     r11 = '0';
 1368202:                                     r10 = 200;
 1368203:                                     r9 = 'backupsScreen.downloadIncomplete';
 1368204:                                     r8 = 8;
 1368205:                                     if(!(r36 !== r7)) { _fun38011_ip = 2332; continue _fun38011 }
 1368206: case 133: // try_start_0
 1368207:                                     r2 = r4;
 1368208:                                     _closure2_slot10 = r4;
 1368209:                                     r36 = _closure2_slot9;
 1368210:                                     SwitchImm(value_reg=36, jump_table_address=2380, default_jump_address=2181, unsigned_min_value=0, unsigned_max_value=9) // Switch table: [1757, 1722, 1456, 1245, 1170, 726, 572, 298, 227, 162];
 1368211: case 162:
 1368212:                                     if(!(r3 !== r5)) { _fun38011_ip = 218; continue _fun38011 }
 1368213: case 166:
 1368214:                                     if(!(r3 === r4)) { _fun38011_ip = 1614; continue _fun38011 }
 1368215: case 173:
 1368216:                                     _closure2_slot8 = r35;
 1368217:                                     r36 = _closure2_slot5;
 1368218:                                     r37 = _closure2_slot6;
 1368219:                                     r37 = _env_r37_slot28;
 1368220:                                     r36 = function(a0) { // Environment: r36
 1368221:                                         r1 = {};
 1368222:                                         r3 = a0;
 1368223:                                         r4 = r1;
 1368224:                                         r2 = copyDataProperties(r5, r4);
 1368225:                                         r2 = _env_r2_slot1;
 1368226:                                         r0 = delete r1[r2];
 1368227:                                         return r1;
 1368228:                                     };
 1368229:                                     r36 = r37.bind(r34)(r36);
 1368230:                                     r2 = r7;
 1368231:                                     _closure2_slot10 = r7;
 1368232: case 206: // try_end0
 1368233:                                     r36 = {'value': null, 'done': true};
 1368234:                                     r36[0] = r0;
 1368235:                                     return r36;
 1368236: case 218: // try_start_1
 1368237:                                     r2 = r7;
 1368238:                                     _closure2_slot10 = r7;
 1368239:                                     throw r0;
 1368240: case 227:
 1368241:                                     if(!(r3 !== r5)) { _fun38011_ip = 289; continue _fun38011 }
 1368242: case 231:
 1368243:                                     if(!(r3 !== r4)) { _fun38011_ip = 244; continue _fun38011 }
 1368244: case 235:
 1368245:                                     _closure2_slot8 = r5;
 1368246:                                     _fun38011_ip = 2189; continue _fun38011;
 1368247: case 244:
 1368248:                                     _closure2_slot8 = r35;
 1368249:                                     r36 = _closure2_slot5;
 1368250:                                     r37 = _closure2_slot6;
 1368251:                                     r37 = _env_r37_slot28;
 1368252:                                     r36 = /* fn#39099 already emitted */;
 1368253:                                     r36 = r37.bind(r34)(r36);
 1368254:                                     r2 = r7;
 1368255:                                     _closure2_slot10 = r7;
 1368256: case 277: // try_end1
 1368257:                                     r36 = {'value': null, 'done': true};
 1368258:                                     r36[0] = r0;
 1368259:                                     return r36;
 1368260: case 289: // try_start_2
 1368261:                                     r2 = r7;
 1368262:                                     _closure2_slot10 = r7;
 1368263:                                     throw r0;
 1368264: case 298:
 1368265:                                     if(!(r3 !== r5)) { _fun38011_ip = 563; continue _fun38011 }
 1368266: case 305:
 1368267:                                     if(!(r3 !== r4)) { _fun38011_ip = 518; continue _fun38011 }
 1368268: case 312:
 1368269:                                     r36 = _closure2_slot5;
 1368270:                                     r38 = {'path': null, 'title': null, 'date': null, 'duration': null, 'tags': null, 'backedUp': true, 'metadataSynced': true, 'backupId': null, 'imported': true, 'uploadedAt': null};
 1368271:                                     r37 = _env_r36_slot2;
 1368272:                                     r38[0] = r37;
 1368273:                                     r37 = _env_r36_slot0;
 1368274:                                     r37 = r37.name;
 1368275:                                     r38[1] = r37;
 1368276:                                     r37 = _env_r36_slot0;
 1368277:                                     r37 = r37.createdOn;
 1368278:                                     r38[2] = r37;
 1368279:                                     r36 = _env_r36_slot0;
 1368280:                                     r36 = r36.recording;
 1368281:                                     r39 = r36 == r23;
 1368282:                                     r37 = undefined;
 1368283:                                     if(r39) { _fun38011_ip = 385; continue _fun38011 }
 1368284: case 380:
 1368285:                                     r37 = r36.duration;
 1368286: case 385:
 1368287:                                     r36 = _closure2_slot5;
 1368288:                                     r38[3] = r37;
 1368289:                                     r36 = _env_r36_slot0;
 1368290:                                     r39 = r36.tags;
 1368291:                                     if(r39) { _fun38011_ip = 409; continue _fun38011 }
 1368292: case 405:
 1368293:                                     r39 = new Array(0);
 1368294: case 409:
 1368295:                                     r36 = _closure2_slot5;
 1368296:                                     r37 = _closure2_slot6;
 1368297:                                     r38[4] = r39;
 1368298:                                     r39 = _env_r36_slot0;
 1368299:                                     r39 = r39.backupId;
 1368300:                                     r38[7] = r39;
 1368301:                                     r40 = r31.Date;
 1368302:                                     r39 = r40.now;
 1368303:                                     r39 = r39.bind(r40)();
 1368304:                                     r38[9] = r39;
 1368305:                                     _env_r36_slot12 = r38;
 1368306:                                     r39 = _env_r37_slot2;
 1368307:                                     r38 = function(a0) { // Environment: r36
 1368308:                                         _fun39101: for(var _fun39101_ip = 0; ; ) switch(_fun39101_ip) {
 1368309: case 0:
 1368310:                                             r1 = a0;
 1368311:                                             r5 = r1.recordings;
 1368312:                                             r4 = r5.some;
 1368313:                                             r2 = function(a0) { // Environment: r3
 1368314:                                                 _fun39615: for(var _fun39615_ip = 0; ; ) switch(_fun39615_ip) {
 1368315: case 0:
 1368316:                                                     r3 = a0;
 1368317:                                                     r5 = r3.path;
 1368318:                                                     r4 = _env_r2_slot2;
 1368319:                                                     r0 = r5 === r4;
 1368320:                                                     if(r0) { _fun39615_ip = 36; continue _fun39615 }
 1368321: case 22:
 1368322:                                                     r3 = r3.backupId;
 1368323:                                                     r2 = _env_r2_slot1;
 1368324:                                                     r0 = r3 === r2;
 1368325: case 36:
 1368326:                                                     return r0;
 1368327:                                                 }
 1368328:                                             };
 1368329:                                             r2 = r4.bind(r5)(r2);
 1368330:                                             if(r2) { _fun39101_ip = 70; continue _fun39101 }
 1368331: case 30:
 1368332:                                             r2 = {'recordings': null};
 1368333:                                             r4 = _env_r3_slot12;
 1368334:                                             r3 = new Array(1);
 1368335:                                             r3[0] = r4;
 1368336:                                             r7 = r1.recordings;
 1368337:                                             r6 = 1;
 1368338:                                             r8 = r3;
 1368339:                                             r0 = arraySpread(r9, r8, r7);
 1368340:                                             r2[0] = r3;
 1368341:                                             return r2;
 1368342: case 70:
 1368343:                                             return r1;
 1368344:                                         }
 1368345:                                     };
 1368346:                                     r38 = r39.bind(r34)(r38);
 1368347:                                     r37 = _closure1_slot5;
 1368348:                                     r37 = r37.safeUnlink;
 1368349:                                     r36 = _env_r36_slot3;
 1368350:                                     r37 = r37.bind(r34)(r36);
 1368351:                                     _closure2_slot9 = r8;
 1368352:                                     r2 = r5;
 1368353:                                     _closure2_slot10 = r5;
 1368354: case 506: // try_end2
 1368355:                                     r36 = {'value': null, 'done': false};
 1368356:                                     r36[0] = r37;
 1368357:                                     return r36;
 1368358: case 518: // try_start_3
 1368359:                                     _closure2_slot8 = r35;
 1368360:                                     r36 = _closure2_slot5;
 1368361:                                     r37 = _closure2_slot6;
 1368362:                                     r37 = _closure1_slot28;
 1368363:                                     r36 = /* fn#39099 already emitted */;
 1368364:                                     r36 = r37.bind(r34)(r36);
 1368365:                                     r2 = r7;
 1368366:                                     _closure2_slot10 = r7;
 1368367: case 551: // try_end3
 1368368:                                     r36 = {'value': null, 'done': true};
 1368369:                                     r36[0] = r0;
 1368370:                                     return r36;
 1368371: case 563: // try_start_4
 1368372:                                     r2 = r7;
 1368373:                                     _closure2_slot10 = r7;
 1368374:                                     throw r0;
 1368375: case 572:
 1368376:                                     if(!(r3 !== r5)) { _fun38011_ip = 717; continue _fun38011 }
 1368377: case 579:
 1368378:                                     if(!(r3 !== r4)) { _fun38011_ip = 672; continue _fun38011 }
 1368379: case 583:
 1368380:                                     r36 = _closure2_slot5;
 1368381:                                     _env_r36_slot11 = r0;
 1368382:                                     r38 = r31.parseInt;
 1368383:                                     r37 = _env_r36_slot11;
 1368384:                                     r37 = r37.size;
 1368385:                                     r37 = r38.bind(r34)(r37);
 1368386:                                     r36 = _env_r36_slot10;
 1368387:                                     if(!(r37 !== r36)) { _fun38011_ip = 945; continue _fun38011 }
 1368388: case 622:
 1368389:                                     r36 = _closure2_slot6;
 1368390:                                     r38 = r31.Error;
 1368391:                                     r36 = _closure1_slot3;
 1368392:                                     r37 = r36.i18n;
 1368393:                                     r36 = r37.t;
 1368394:                                     r45 = r36.bind(r37)(r9);
 1368395:                                     r37 = Object.create(r38.prototype);
 1368396:                                     r46 = r37;
 1368397:                                     r36 = new r47[r38](r46, r45);
 1368398:                                     r36 = r36 instanceof Object ? r36 : r37;
 1368399:                                     throw r36;
 1368400: case 672:
 1368401:                                     _closure2_slot8 = r35;
 1368402:                                     r36 = _closure2_slot5;
 1368403:                                     r37 = _closure2_slot6;
 1368404:                                     r37 = _closure1_slot28;
 1368405:                                     r36 = /* fn#39099 already emitted */;
 1368406:                                     r36 = r37.bind(r34)(r36);
 1368407:                                     r2 = r7;
 1368408:                                     _closure2_slot10 = r7;
 1368409: case 705: // try_end4
 1368410:                                     r36 = {'value': null, 'done': true};
 1368411:                                     r36[0] = r0;
 1368412:                                     return r36;
 1368413: case 717: // try_start_5
 1368414:                                     r2 = r7;
 1368415:                                     _closure2_slot10 = r7;
 1368416:                                     throw r0;
 1368417: case 726:
 1368418:                                     if(!(r3 !== r5)) { _fun38011_ip = 1161; continue _fun38011 }
 1368419: case 733:
 1368420:                                     if(!(r3 !== r4)) { _fun38011_ip = 1116; continue _fun38011 }
 1368421: case 740:
 1368422:                                     r36 = _closure2_slot5;
 1368423:                                     _closure1_slot7 = r0;
 1368424:                                     r38 = _closure1_slot7;
 1368425:                                     r37 = r38.info;
 1368426:                                     r37 = r37.bind(r38)();
 1368427:                                     r37 = r37.status;
 1368428:                                     _closure1_slot8 = r37;
 1368429:                                     r36 = _closure1_slot8;
 1368430:                                     if(!(r36 === r10)) { _fun38011_ip = 1069; continue _fun38011 }
 1368431: case 782:
 1368432:                                     r36 = _closure2_slot5;
 1368433:                                     r37 = _closure1_slot7;
 1368434:                                     r36 = r37.info;
 1368435:                                     r36 = r36.bind(r37)();
 1368436:                                     r36 = r36.headers;
 1368437:                                     var _closure2_slot1 = r36;
 1368438:                                     if(!(r36 == r23)) { _fun38011_ip = 819; continue _fun38011 }
 1368439: case 813:
 1368440:                                     r36 = {};
 1368441:                                     _closure2_slot1 = r36;
 1368442: case 819:
 1368443:                                     r36 = _closure2_slot5;
 1368444:                                     r37 = _closure2_slot1;
 1368445:                                     _closure1_slot9 = r37;
 1368446:                                     r38 = r31.parseInt;
 1368447:                                     r36 = _closure1_slot9;
 1368448:                                     r36 = r36.Content-Length;
 1368449:                                     var _closure2_slot4 = r36;
 1368450:                                     if(!(r36 == r23)) { _fun38011_ip = 873; continue _fun38011 }
 1368451: case 855:
 1368452:                                     r36 = _closure2_slot5;
 1368453:                                     r36 = _closure1_slot9;
 1368454:                                     r36 = r36.content-length;
 1368455:                                     _closure2_slot4 = r36;
 1368456: case 873:
 1368457:                                     r36 = _closure2_slot4;
 1368458:                                     var _closure2_slot3 = r36;
 1368459:                                     if(!(r36 == r23)) { _fun38011_ip = 903; continue _fun38011 }
 1368460: case 885:
 1368461:                                     r36 = _closure2_slot5;
 1368462:                                     r36 = _closure1_slot0;
 1368463:                                     r36 = r36.sizeInBytes;
 1368464:                                     _closure2_slot3 = r36;
 1368465: case 903:
 1368466:                                     r36 = _closure2_slot3;
 1368467:                                     var _closure2_slot2 = r36;
 1368468:                                     if(!(r36 == r23)) { _fun38011_ip = 919; continue _fun38011 }
 1368469: case 915:
 1368470:                                     _closure2_slot2 = r11;
 1368471: case 919:
 1368472:                                     r36 = _closure2_slot5;
 1368473:                                     r37 = _closure2_slot2;
 1368474:                                     r37 = r38.bind(r34)(r37, r21);
 1368475:                                     _closure1_slot10 = r37;
 1368476:                                     r36 = _closure1_slot10;
 1368477:                                     if(!(!(r36 > r35))) { _fun38011_ip = 1004; continue _fun38011 }
 1368478: case 945:
 1368479:                                     r36 = _closure2_slot5;
 1368480:                                     r37 = _closure2_slot6;
 1368481:                                     r37 = _closure1_slot11;
 1368482:                                     r38 = r37.unzip;
 1368483:                                     r37 = _closure1_slot3;
 1368484:                                     r36 = _closure1_slot4;
 1368485:                                     r37 = r38.bind(r34)(r37, r36);
 1368486:                                     _closure2_slot9 = r12;
 1368487:                                     r2 = r5;
 1368488:                                     _closure2_slot10 = r5;
 1368489: case 992: // try_end5
 1368490:                                     r36 = {'value': null, 'done': false};
 1368491:                                     r36[0] = r37;
 1368492:                                     return r36;
 1368493: case 1004: // try_start_6
 1368494:                                     r36 = _closure2_slot5;
 1368495:                                     r37 = _closure2_slot6;
 1368496:                                     r37 = _closure1_slot10;
 1368497:                                     r37 = r37.default;
 1368498:                                     r38 = r37.fs;
 1368499:                                     r37 = r38.stat;
 1368500:                                     r36 = _closure1_slot3;
 1368501:                                     r37 = r37.bind(r38)(r36);
 1368502:                                     _closure2_slot9 = r13;
 1368503:                                     r2 = r5;
 1368504:                                     _closure2_slot10 = r5;
 1368505: case 1057: // try_end6
 1368506:                                     r36 = {'value': null, 'done': false};
 1368507:                                     r36[0] = r37;
 1368508:                                     return r36;
 1368509: case 1069: // try_start_7
 1368510:                                     r36 = _closure2_slot5;
 1368511:                                     r38 = r31.Error;
 1368512:                                     r37 = _closure1_slot8;
 1368513:                                     r36 = r31.HermesInternal;
 1368514:                                     r36 = r36.concat;
 1368515:                                     r45 = r36.bind(r14)(r37);
 1368516:                                     r37 = Object.create(r38.prototype);
 1368517:                                     r46 = r37;
 1368518:                                     r36 = new r47[r38](r46, r45);
 1368519:                                     r36 = r36 instanceof Object ? r36 : r37;
 1368520:                                     throw r36;
 1368521: case 1116:
 1368522:                                     _closure2_slot8 = r35;
 1368523:                                     r36 = _closure2_slot5;
 1368524:                                     r37 = _closure2_slot6;
 1368525:                                     r37 = _closure1_slot28;
 1368526:                                     r36 = /* fn#39099 already emitted */;
 1368527:                                     r36 = r37.bind(r34)(r36);
 1368528:                                     r2 = r7;
 1368529:                                     _closure2_slot10 = r7;
 1368530: case 1149: // try_end7
 1368531:                                     r36 = {'value': null, 'done': true};
 1368532:                                     r36[0] = r0;
 1368533:                                     return r36;
 1368534: case 1161: // try_start_8
 1368535:                                     r2 = r7;
 1368536:                                     _closure2_slot10 = r7;
 1368537:                                     throw r0;
 1368538: case 1170:
 1368539:                                     if(!(r3 !== r5)) { _fun38011_ip = 1236; continue _fun38011 }
 1368540: case 1174:
 1368541:                                     if(!(r3 !== r4)) { _fun38011_ip = 1191; continue _fun38011 }
 1368542: case 1178:
 1368543:                                     r36 = _closure2_slot5;
 1368544:                                     _closure1_slot5 = r15;
 1368545:                                     _fun38011_ip = 1338; continue _fun38011;
 1368546: case 1191:
 1368547:                                     _closure2_slot8 = r35;
 1368548:                                     r37 = _closure2_slot5;
 1368549:                                     r38 = _closure2_slot6;
 1368550:                                     r38 = _env_r38_slot28;
 1368551:                                     r37 = /* fn#39099 already emitted */;
 1368552:                                     r37 = r38.bind(r34)(r37);
 1368553:                                     r2 = r7;
 1368554:                                     _closure2_slot10 = r7;
 1368555: case 1224: // try_end8
 1368556:                                     r37 = {'value': null, 'done': true};
 1368557:                                     r37[0] = r0;
 1368558:                                     return r37;
 1368559: case 1236: // try_start_9
 1368560:                                     r2 = r7;
 1368561:                                     _closure2_slot10 = r7;
 1368562:                                     throw r0;
 1368563: case 1245:
 1368564:                                     if(!(r3 !== r5)) { _fun38011_ip = 1447; continue _fun38011 }
 1368565: case 1252:
 1368566:                                     if(!(r3 !== r4)) { _fun38011_ip = 1402; continue _fun38011 }
 1368567: case 1259:
 1368568:                                     r37 = _closure2_slot5;
 1368569:                                     _closure1_slot6 = r0;
 1368570:                                     r38 = _closure1_slot6;
 1368571:                                     r36 = r37;
 1368572:                                     if(r38) { _fun38011_ip = 1338; continue _fun38011 }
 1368573: case 1277:
 1368574:                                     r38 = _closure2_slot6;
 1368575:                                     r38 = _closure1_slot10;
 1368576:                                     r38 = r38.default;
 1368577:                                     r39 = r38.fs;
 1368578:                                     r38 = r39.mkdir;
 1368579:                                     r37 = _closure1_slot4;
 1368580:                                     r38 = r38.bind(r39)(r37);
 1368581:                                     _closure2_slot9 = r16;
 1368582:                                     r2 = r5;
 1368583:                                     _closure2_slot10 = r5;
 1368584: case 1326: // try_end9
 1368585:                                     r37 = {'value': null, 'done': false};
 1368586:                                     r37[0] = r38;
 1368587:                                     return r37;
 1368588: case 1338: // try_start_10
 1368589:                                     r37 = _closure2_slot6;
 1368590:                                     r38 = _closure1_slot9;
 1368591:                                     r40 = r38.downloadBackupFile;
 1368592:                                     r45 = _closure1_slot4;
 1368593:                                     r44 = _closure1_slot1;
 1368594:                                     r43 = _closure1_slot3;
 1368595:                                     r42 = function(a0) { // Environment: r36
 1368596:                                         r2 = a0;
 1368597:                                         var _closure2_slot0 = r2;
 1368598:                                         r2 = _closure0_slot28;
 1368599:                                         r0 = undefined;
 1368600:                                         r1 = function(a0) { // Environment: r1
 1368601:                                             r1 = {};
 1368602:                                             r6 = a0;
 1368603:                                             r7 = r1;
 1368604:                                             r2 = copyDataProperties(r8, r7);
 1368605:                                             r3 = _closure1_slot1;
 1368606:                                             r2 = global;
 1368607:                                             r5 = r2.Math;
 1368608:                                             r4 = r5.max;
 1368609:                                             r2 = _closure2_slot0;
 1368610:                                             r0 = 0.01;
 1368611:                                             r2 = r4.bind(r5)(r0, r2);
 1368612:                                             r1[3] = r2;
 1368613:                                             return r1;
 1368614:                                         };
 1368615:                                         r1 = r2.bind(r0)(r1);
 1368616:                                         return r0;
 1368617:                                     };
 1368618:                                     r46 = undefined;
 1368619:                                     r37 = r47[r40](r46, r45, r44, r43, r42);
 1368620:                                     _closure2_slot9 = r17;
 1368621:                                     r2 = r5;
 1368622:                                     _closure2_slot10 = r5;
 1368623: case 1390: // try_end10
 1368624:                                     r36 = {'value': null, 'done': false};
 1368625:                                     r36[0] = r37;
 1368626:                                     return r36;
 1368627: case 1402: // try_start_11
 1368628:                                     _closure2_slot8 = r35;
 1368629:                                     r36 = _closure2_slot5;
 1368630:                                     r37 = _closure2_slot6;
 1368631:                                     r37 = _closure1_slot28;
 1368632:                                     r36 = /* fn#39099 already emitted */;
 1368633:                                     r36 = r37.bind(r34)(r36);
 1368634:                                     r2 = r7;
 1368635:                                     _closure2_slot10 = r7;
 1368636: case 1435: // try_end11
 1368637:                                     r36 = {'value': null, 'done': true};
 1368638:                                     r36[0] = r0;
 1368639:                                     return r36;
 1368640: case 1447: // try_start_12
 1368641:                                     r2 = r7;
 1368642:                                     _closure2_slot10 = r7;
 1368643:                                     throw r0;
 1368644: case 1456:
 1368645:                                     r36 = _closure2_slot5;
 1368646:                                     r37 = _closure2_slot6;
 1368647:                                     r38 = _closure2_slot7;
 1368648:                                     r6 = r38;
 1368649:                                     _closure2_slot8 = r5;
 1368650:                                     _closure1_slot13 = r38;
 1368651:                                     r41 = r31.console;
 1368652:                                     r40 = r41.error;
 1368653:                                     r39 = _closure1_slot1;
 1368654:                                     r38 = r31.HermesInternal;
 1368655:                                     r38 = r38.concat;
 1368656:                                     r39 = r38.bind(r18)(r39, r19);
 1368657:                                     r38 = _closure1_slot13;
 1368658:                                     r38 = r40.bind(r41)(r39, r38);
 1368659:                                     r38 = _closure1_slot1;
 1368660:                                     r40 = r38.Alert;
 1368661:                                     r39 = r40.alert;
 1368662:                                     r37 = _closure1_slot3;
 1368663:                                     r38 = r37.i18n;
 1368664:                                     r37 = r38.t;
 1368665:                                     r38 = r37.bind(r38)(r33);
 1368666:                                     r36 = _closure1_slot13;
 1368667:                                     r37 = r36.message;
 1368668:                                     if(r37) { _fun38011_ip = 1597; continue _fun38011 }
 1368669: case 1570:
 1368670:                                     r36 = _closure2_slot6;
 1368671:                                     r36 = _closure1_slot3;
 1368672:                                     r41 = r36.i18n;
 1368673:                                     r36 = r41.t;
 1368674:                                     r37 = r36.bind(r41)(r20);
 1368675: case 1597:
 1368676:                                     r36 = _closure2_slot5;
 1368677:                                     r37 = r39.bind(r40)(r38, r37);
 1368678:                                     r36 = _closure1_slot5;
 1368679:                                     if(r36) { _fun38011_ip = 1668; continue _fun38011 }
 1368680: case 1614:
 1368681:                                     r36 = _closure2_slot5;
 1368682:                                     r37 = _closure2_slot6;
 1368683:                                     r37 = _closure1_slot5;
 1368684:                                     r37 = r37.safeUnlink;
 1368685:                                     r36 = _closure1_slot3;
 1368686:                                     r37 = r37.bind(r34)(r36);
 1368687:                                     _closure2_slot9 = r21;
 1368688:                                     r2 = r5;
 1368689:                                     _closure2_slot10 = r5;
 1368690: case 1656: // try_end12
 1368691:                                     r36 = {'value': null, 'done': false};
 1368692:                                     r36[0] = r37;
 1368693:                                     return r36;
 1368694: case 1668: // try_start_13
 1368695:                                     r36 = _closure2_slot5;
 1368696:                                     r37 = _closure2_slot6;
 1368697:                                     r37 = _closure1_slot5;
 1368698:                                     r37 = r37.safeUnlink;
 1368699:                                     r36 = _closure1_slot4;
 1368700:                                     r37 = r37.bind(r34)(r36);
 1368701:                                     _closure2_slot9 = r22;
 1368702:                                     r2 = r5;
 1368703:                                     _closure2_slot10 = r5;
 1368704: case 1710: // try_end13
 1368705:                                     r36 = {'value': null, 'done': false};
 1368706:                                     r36[0] = r37;
 1368707:                                     return r36;
 1368708: case 1722: // try_start_14
 1368709:                                     r37 = _closure2_slot5;
 1368710:                                     r38 = _closure2_slot6;
 1368711:                                     r36 = _closure2_slot7;
 1368712:                                     r6 = r36;
 1368713:                                     _closure2_slot8 = r35;
 1368714:                                     r38 = _closure1_slot28;
 1368715:                                     r37 = /* fn#39099 already emitted */;
 1368716:                                     r37 = r38.bind(r34)(r37);
 1368717:                                     throw r36;
 1368718: case 1757:
 1368719:                                     var _closure2_slot6 = r24;
 1368720:                                     var _closure2_slot5 = r37;
 1368721:                                     r36 = _closure2_slot0;
 1368722:                                     var _closure2_slot0 = r36;
 1368723:                                     var _closure2_slot1 = r34;
 1368724:                                     var _closure2_slot2 = r34;
 1368725:                                     var _closure2_slot3 = r34;
 1368726:                                     var _closure2_slot4 = r34;
 1368727:                                     var _closure2_slot5 = r34;
 1368728:                                     var _closure2_slot6 = r34;
 1368729:                                     var _closure2_slot7 = r34;
 1368730:                                     var _closure2_slot8 = r34;
 1368731:                                     var _closure2_slot9 = r34;
 1368732:                                     var _closure2_slot10 = r34;
 1368733:                                     var _closure2_slot11 = r34;
 1368734:                                     var _closure2_slot12 = r34;
 1368735:                                     r41 = r36.backupId;
 1368736:                                     _closure2_slot1 = r41;
 1368737:                                     r36 = r36.recording;
 1368738:                                     r38 = r36 == r23;
 1368739:                                     r39 = undefined;
 1368740:                                     if(r38) { _fun38011_ip = 1859; continue _fun38011 }
 1368741: case 1853:
 1368742:                                     r39 = r36.localPath;
 1368743: case 1859:
 1368744:                                     if(r39) { _fun38011_ip = 1865; continue _fun38011 }
 1368745: case 1862:
 1368746:                                     r39 = r41;
 1368747: case 1865:
 1368748:                                     r38 = r39.split;
 1368749:                                     r36 = /[\\/]/;
 1368750:                                     r38 = r38.bind(r39)(r36);
 1368751:                                     r36 = r38.pop;
 1368752:                                     r40 = r36.bind(r38)();
 1368753:                                     _closure2_slot2 = r40;
 1368754:                                     if(!r40) { _fun38011_ip = 2104; continue _fun38011 }
 1368755: case 1908:
 1368756:                                     if(!(r40 !== r25)) { _fun38011_ip = 2104; continue _fun38011 }
 1368757: case 1915:
 1368758:                                     if(!(r40 !== r26)) { _fun38011_ip = 2104; continue _fun38011 }
 1368759: case 1922:
 1368760:                                     r38 = _closure1_slot10;
 1368761:                                     r38 = r38.default;
 1368762:                                     r38 = r38.fs;
 1368763:                                     r38 = r38.dirs;
 1368764:                                     r45 = r38.CacheDir;
 1368765:                                     r38 = r31.HermesInternal;
 1368766:                                     r38 = r38.concat;
 1368767:                                     r46 = r28;
 1368768:                                     r44 = r29;
 1368769:                                     r43 = r41;
 1368770:                                     r42 = r30;
 1368771:                                     r38 = r47[r38](r46, r45, r44, r43, r42);
 1368772:                                     _closure2_slot3 = r38;
 1368773:                                     r38 = _closure1_slot10;
 1368774:                                     r38 = r38.default;
 1368775:                                     r38 = r38.fs;
 1368776:                                     r38 = r38.dirs;
 1368777:                                     r39 = r38.DocumentDir;
 1368778:                                     r38 = r31.HermesInternal;
 1368779:                                     r38 = r38.concat;
 1368780:                                     r38 = r38.bind(r28)(r39, r29, r40);
 1368781:                                     _closure2_slot4 = r38;
 1368782:                                     r40 = _closure1_slot28;
 1368783:                                     r39 = function(a0) { // Environment: r37
 1368784:                                         r1 = {};
 1368785:                                         r3 = a0;
 1368786:                                         r4 = r1;
 1368787:                                         r2 = copyDataProperties(r5, r4);
 1368788:                                         r2 = _closure2_slot1;
 1368789:                                         r0 = 0.01;
 1368790:                                         r1[2] = r0;
 1368791:                                         return r1;
 1368792:                                     };
 1368793:                                     r39 = r40.bind(r34)(r39);
 1368794:                                     _closure2_slot5 = r27;
 1368795:                                     _closure2_slot8 = r4;
 1368796:                                     r36 = _closure1_slot10;
 1368797:                                     r36 = r36.default;
 1368798:                                     r37 = r36.fs;
 1368799:                                     r36 = r37.exists;
 1368800:                                     r37 = r36.bind(r37)(r38);
 1368801:                                     _closure2_slot9 = r7;
 1368802:                                     r2 = r5;
 1368803:                                     _closure2_slot10 = r5;
 1368804: case 2092: // try_end14
 1368805:                                     r36 = {'value': null, 'done': false};
 1368806:                                     r36[0] = r37;
 1368807:                                     return r36;
 1368808: case 2104: // try_start_15
 1368809:                                     r37 = _closure1_slot1;
 1368810:                                     r39 = r37.Alert;
 1368811:                                     r38 = r39.alert;
 1368812:                                     r37 = _closure1_slot3;
 1368813:                                     r40 = r37.i18n;
 1368814:                                     r37 = r40.t;
 1368815:                                     r37 = r37.bind(r40)(r33);
 1368816:                                     r36 = _closure1_slot3;
 1368817:                                     r40 = r36.i18n;
 1368818:                                     r36 = r40.t;
 1368819:                                     r36 = r36.bind(r40)(r32);
 1368820:                                     r36 = r38.bind(r39)(r37, r36);
 1368821:                                     r2 = r7;
 1368822:                                     _closure2_slot10 = r7;
 1368823: case 2173: // try_end15
 1368824:                                     r36 = {'value': undefined, 'done': true};
 1368825:                                     return r36;
 1368826: case 2181: // try_start_16
 1368827:                                     if(!(r3 !== r5)) { _fun38011_ip = 2275; continue _fun38011 }
 1368828: case 2185:
 1368829:                                     if(!(r3 !== r4)) { _fun38011_ip = 2230; continue _fun38011 }
 1368830: case 2189:
 1368831:                                     _closure2_slot8 = r35;
 1368832:                                     r36 = _closure2_slot5;
 1368833:                                     r37 = _closure2_slot6;
 1368834:                                     r37 = _closure2_slot28;
 1368835:                                     r36 = /* fn#39099 already emitted */;
 1368836:                                     r36 = r37.bind(r34)(r36);
 1368837:                                     r2 = r7;
 1368838:                                     _closure2_slot10 = r7;
 1368839: case 2222: // try_end16
 1368840:                                     r36 = {'value': undefined, 'done': true};
 1368841:                                     return r36;
 1368842: case 2230: // try_start_17
 1368843:                                     _closure2_slot8 = r35;
 1368844:                                     r36 = _closure2_slot5;
 1368845:                                     r37 = _closure2_slot6;
 1368846:                                     r37 = _closure2_slot28;
 1368847:                                     r36 = /* fn#39099 already emitted */;
 1368848:                                     r36 = r37.bind(r34)(r36);
 1368849:                                     r2 = r7;
 1368850:                                     _closure2_slot10 = r7;
 1368851: case 2263: // try_end17
 1368852:                                     r36 = {'value': null, 'done': true};
 1368853:                                     r36[0] = r0;
 1368854:                                     return r36;
 1368855: case 2275: // try_start_18
 1368856:                                     r2 = r7;
 1368857:                                     _closure2_slot10 = r7;
 1368858:                                     throw r0;
 1368859: case 2284: // try_end18 // catch_target0 // catch_target1 // catch_target2 // catch_target3 // catch_target4 // catch_target5 // catch_target6 // catch_target7 // catch_target8 // catch_target9 // catch_target10 // catch_target11 // catch_target12 // catch_target13 // catch_target14 // catch_target15 // catch_target16 // catch_target17 // catch_target18
 1368860:                                     CatchBlockStart(arg_register=36);
 1368861:                                     r6 = r36;
 1368862:                                     var _closure2_slot7 = r36;
 1368863:                                     r36 = _closure2_slot8;
 1368864:                                     if(!(r35 !== r36)) { _fun38011_ip = 2323; continue _fun38011 }
 1368865: case 2301:
 1368866:                                     if(!(r5 !== r36)) { _fun38011_ip = 2314; continue _fun38011 }
 1368867: case 2305:
 1368868:                                     _closure2_slot9 = r4;
 1368869:                                     _fun38011_ip = 133; continue _fun38011;
 1368870: case 2314:
 1368871:                                     _closure2_slot9 = r5;
 1368872:                                     _fun38011_ip = 133; continue _fun38011;
 1368873: case 2323:
 1368874:                                     r2 = r7;
 1368875:                                     _closure2_slot10 = r7;
 1368876:                                     throw r6;
 1368877: case 2332:
 1368878:                                     if(!(r3 !== r5)) { _fun38011_ip = 2360; continue _fun38011 }
 1368879: case 2336:
 1368880:                                     if(!(r3 !== r4)) { _fun38011_ip = 2348; continue _fun38011 }
 1368881: case 2340:
 1368882:                                     r3 = {'value': undefined, 'done': true};
 1368883:                                     return r3;
 1368884: case 2348:
 1368885:                                     r3 = {'value': null, 'done': true};
 1368886:                                     r3[0] = r0;
 1368887:                                     return r3;
 1368888: case 2360:
 1368889:                                     throw r0;
 1368890: case 2362:
 1368891:                                     r0 = 3;
 1368892:                                     r2 = r0;
 1368893:                                     _closure2_slot10 = r0;
 1368894:                                     r45 = 'Generator functions may not be called on executing generators';
 1368895:                                     r0 = throwTypeError(r46);
 1368896:                                 }
 1368897:                             };
 1368898:                             return r1;
 1368899:                         };
 1368900:                         r1 = this;
 1368901:                         r2 = r3.bind(r0)(r2, r1, r4);
 1368902:                         return r2;
 1368903:                     };
 1368904:                     _closure1_slot29 = r6;
 1368905:                     r6 = function(a0) { // Original name: handleDeleteBackup, environment: r25
 1368906:                     };
 1368907:                     _closure1_slot30 = r6;
 1368908:                     r6 = r31.length;
 1368909:                     if(!(!(r6 > r0))) { _fun20960_ip = 1658; continue _fun20960 }
 1368910: case 1627:
 1368911:                     r7 = _closure0_slot3;
 1368912:                     r9 = r7.i18n;
 1368913:                     r8 = r9.t;
 1368914:                     r6 = 'backupsScreen.activityQueue';
 1368915:                     r26 = r8.bind(r9)(r6);
 1368916:                     r34 = r7;
 1368917:                     r28 = r34;
 1368918:                     _fun20960_ip = 1703; continue _fun20960;
 1368919: case 1658:
 1368920:                     r7 = _closure0_slot3;
 1368921:                     r17 = r7.i18n;
 1368922:                     r9 = r17.t;
 1368923:                     r8 = {'count': null};
 1368924:                     r6 = r31.length;
 1368925:                     r8[0] = r6;
 1368926:                     r6 = 'backupsScreen.activityQueueWithCount';
 1368927:                     r26 = r9.bind(r17)(r6, r8);
 1368928:                     r34 = r7;
 1368929:                     r28 = r34;
 1368930: case 1703:
 1368931:                     r18 = _closure0_slot17;
 1368932:                     r8 = r18.jsxs;
 1368933:                     r17 = _closure0_slot1;
 1368934:                     r7 = r17.View;
 1368935:                     r6 = {'style': null, 'children': null};
 1368936:                     r20 = _closure0_slot20;
 1368937:                     r19 = r20.container;
 1368938:                     r9 = new Array(2);
 1368939:                     r9[0] = r19;
 1368940:                     r9[1] = r15;
 1368941:                     r6[0] = r9;
 1368942:                     r19 = r18.jsx;
 1368943:                     r9 = _closure0_slot8;
 1368944:                     r15 = r9.ScrollableSegmentedControl;
 1368945:                     r9 = {'values': null, 'style': null, 'accentColor': null, 'selectedIndex': null, 'onChange': null};
 1368946:                     r29 = r28.i18n;
 1368947:                     r27 = r29.t;
 1368948:                     r24 = 'cloudScreen.backups';
 1368949:                     r27 = r27.bind(r29)(r24);
 1368950:                     r24 = new Array(2);
 1368951:                     r24[0] = r27;
 1368952:                     r24[1] = r26;
 1368953:                     r9[0] = r24;
 1368954:                     r24 = {'width': '90%', 'marginTop': 15, 'alignSelf': 'center'};
 1368955:                     r9[1] = r24;
 1368956:                     r9[2] = r23;
 1368957:                     r9[3] = r10;
 1368958:                     r9[4] = r21;
 1368959:                     r15 = r19.bind(r2)(r15, r9);
 1368960:                     r9 = new Array(2);
 1368961:                     r9[0] = r15;
 1368962:                     if(!(r10 !== r0)) { _fun20960_ip = 2499; continue _fun20960 }
 1368963: case 1856:
 1368964:                     r10 = r16.backupEnabled;
 1368965:                     if(!r10) { _fun20960_ip = 1877; continue _fun20960 }
 1368966: case 1865:
 1368967:                     r10 = r16.emailVerified;
 1368968:                     if(r10) { _fun20960_ip = 2000; continue _fun20960 }
 1368969: case 1877:
 1368970:                     r19 = r18.jsx;
 1368971:                     r15 = r17.ScrollView;
 1368972:                     r10 = {'contentContainerStyle': null, 'children': null};
 1368973:                     r21 = {'flexGrow': 1};
 1368974:                     r10[0] = r21;
 1368975:                     r26 = r18.jsx;
 1368976:                     r21 = _closure0_slot5;
 1368977:                     r24 = r21.ZeroState;
 1368978:                     r21 = {'iconName': 'cloud-offline-outline', 'title': null, 'subtitle': null, 'accentColor': null};
 1368979:                     r30 = r28.i18n;
 1368980:                     r29 = r30.t;
 1368981:                     r27 = 'backupsScreen.backupsDisabled';
 1368982:                     r27 = r29.bind(r30)(r27);
 1368983:                     r21[1] = r27;
 1368984:                     r30 = r28.i18n;
 1368985:                     r29 = r30.t;
 1368986:                     r27 = 'backupsScreen.backupsDisabledSubtitle';
 1368987:                     r27 = r29.bind(r30)(r27);
 1368988:                     r21[2] = r27;
 1368989:                     r21[3] = r23;
 1368990:                     r21 = r26.bind(r2)(r24, r21);
 1368991:                     r10[1] = r21;
 1368992:                     r10 = r19.bind(r2)(r15, r10);
 1368993:                     _fun20960_ip = 2494; continue _fun20960;
 1368994: case 2000:
 1368995:                     r15 = r31.length;
 1368996:                     if(!(!(r15 > r0))) { _fun20960_ip = 2135; continue _fun20960 }
 1368997: case 2012:
 1368998:                     r21 = r18.jsx;
 1368999:                     r19 = r17.ScrollView;
 1369000:                     r15 = {'contentContainerStyle': null, 'children': null};
 1369001:                     r24 = {'flexGrow': 1};
 1369002:                     r15[0] = r24;
 1369003:                     r27 = r18.jsx;
 1369004:                     r24 = _closure0_slot5;
 1369005:                     r26 = r24.ZeroState;
 1369006:                     r24 = {'iconName': 'checkmark-circle-outline', 'title': null, 'subtitle': null, 'accentColor': null};
 1369007:                     r35 = r28.i18n;
 1369008:                     r30 = r35.t;
 1369009:                     r29 = 'backupsScreen.everythingBackedUp';
 1369010:                     r29 = r30.bind(r35)(r29);
 1369011:                     r24[1] = r29;
 1369012:                     r35 = r28.i18n;
 1369013:                     r30 = r35.t;
 1369014:                     r29 = 'backupsScreen.everythingBackedUpSubtitle';
 1369015:                     r29 = r30.bind(r35)(r29);
 1369016:                     r24[2] = r29;
 1369017:                     r24[3] = r23;
 1369018:                     r24 = r27.bind(r2)(r26, r24);
 1369019:                     r15[1] = r24;
 1369020:                     r15 = r21.bind(r2)(r19, r15);
 1369021:                     _fun20960_ip = 2491; continue _fun20960;
 1369022: case 2135:
 1369023:                     r21 = r18.jsxs;
 1369024:                     r19 = r18.Fragment;
 1369025:                     r27 = r18.jsx;
 1369026:                     r26 = r17.View;
 1369027:                     r24 = {'style': null, 'children': null};
 1369028:                     r29 = {'paddingHorizontal': 20};
 1369029:                     r24[0] = r29;
 1369030:                     r36 = r18.jsx;
 1369031:                     r29 = _closure0_slot5;
 1369032:                     r35 = r29.CalloutBox;
 1369033:                     r29 = 'quota';
 1369034:                     r1 = r37 === r29;
 1369035:                     r30 = 'alert-circle';
 1369036:                     if(r1) { _fun20960_ip = 2216; continue _fun20960 }
 1369037: case 2202:
 1369038:                     r29 = 'information-circle';
 1369039:                     if(!r37) { _fun20960_ip = 2213; continue _fun20960 }
 1369040: case 2209:
 1369041:                     r29 = 'cloud-offline';
 1369042: case 2213:
 1369043:                     r30 = r29;
 1369044: case 2216:
 1369045:                     r29 = {'icon': null, 'onPress': null, 'text': null};
 1369046:                     r29[0] = r30;
 1369047:                     r30 = undefined;
 1369048:                     if(!r1) { _fun20960_ip = 2236; continue _fun20960 }
 1369049: case 2231:
 1369050:                     r30 = function() { // Environment: r25
 1369051:                         r3 = _closure1_slot0;
 1369052:                         r2 = r3.navigate;
 1369053:                         r1 = {'fromScreen': null};
 1369054:                         r0 = _closure0_slot3;
 1369055:                         r5 = r0.i18n;
 1369056:                         r4 = r5.t;
 1369057:                         r0 = 'cloudScreen.manageBackups';
 1369058:                         r0 = r4.bind(r5)(r0);
 1369059:                         r1[0] = r0;
 1369060:                         r0 = 'Subscribe';
 1369061:                         r0 = r2.bind(r3)(r0, r1);
 1369062:                         return r0;
 1369063:                     };
 1369064: case 2236:
 1369065:                     r29[1] = r30;
 1369066:                     if(r1) { _fun20960_ip = 2369; continue _fun20960 }
 1369067: case 2246:
 1369068:                     r30 = 'offline';
 1369069:                     if(!(r37 !== r30)) { _fun20960_ip = 2348; continue _fun20960 }
 1369070: case 2254:
 1369071:                     r30 = 'cellular';
 1369072:                     if(!(r37 !== r30)) { _fun20960_ip = 2327; continue _fun20960 }
 1369073: case 2262:
 1369074:                     r38 = r28.i18n;
 1369075:                     r37 = r38.t;
 1369076:                     r30 = 'backupsScreen.keepAppOpen';
 1369077:                     r30 = r37.bind(r38)(r30);
 1369078:                     r37 = r16.backupOnMobileData;
 1369079:                     r16 = '';
 1369080:                     if(r37) { _fun20960_ip = 2321; continue _fun20960 }
 1369081: case 2294:
 1369082:                     r39 = r28.i18n;
 1369083:                     r38 = r39.t;
 1369084:                     r37 = 'backupsScreen.wifiOnlyNote';
 1369085:                     r38 = r38.bind(r39)(r37);
 1369086:                     r37 = ' ';
 1369087:                     r16 = r37 + r38;
 1369088: case 2321:
 1369089:                     r37 = r30 + r16;
 1369090:                     _fun20960_ip = 2346; continue _fun20960;
 1369091: case 2327:
 1369092:                     r38 = r28.i18n;
 1369093:                     r30 = r38.t;
 1369094:                     r16 = 'backupsScreen.waitingForWifi';
 1369095:                     r37 = r30.bind(r38)(r16);
 1369096: case 2346:
 1369097:                     _fun20960_ip = 2367; continue _fun20960;
 1369098: case 2348:
 1369099:                     r38 = r28.i18n;
 1369100:                     r30 = r38.t;
 1369101:                     r16 = 'backupsScreen.waitingForConnection';
 1369102:                     r37 = r30.bind(r38)(r16);
 1369103: case 2367:
 1369104:                     _fun20960_ip = 2388; continue _fun20960;
 1369105: case 2369:
 1369106:                     r38 = r28.i18n;
 1369107:                     r30 = r38.t;
 1369108:                     r16 = 'backupsScreen.storageFull';
 1369109:                     r37 = r30.bind(r38)(r16);
 1369110: case 2388:
 1369111:                     r30 = function(a0) { // Original name: renderActivityItem, environment: r25
 1369112:                         _fun29935: for(var _fun29935_ip = 0; ; ) switch(_fun29935_ip) {
 1369113: case 0:
 1369114:                             r1 = a0;
 1369115:                             r14 = r1.item;
 1369116:                             r16 = _closure0_slot3;
 1369117:                             r3 = r16.i18n;
 1369118:                             r2 = r3.t;
 1369119:                             r1 = 'backupsScreen.pendingUpload';
 1369120:                             r3 = r2.bind(r3)(r1);
 1369121:                             r1 = r14.backedUp;
 1369122:                             if(r1) { _fun29935_ip = 159; continue _fun29935 }
 1369123: case 47:
 1369124:                             r4 = _closure1_slot12;
 1369125:                             r2 = r4.has;
 1369126:                             r1 = r14.path;
 1369127:                             r1 = r2.bind(r4)(r1);
 1369128:                             if(r1) { _fun29935_ip = 125; continue _fun29935 }
 1369129: case 69:
 1369130:                             r2 = r14.backupFailedReason;
 1369131:                             r1 = 'quota_exceeded';
 1369132:                             r5 = false;
 1369133:                             r21 = r3;
 1369134:                             if(!(r2 === r1)) { _fun29935_ip = 215; continue _fun29935 }
 1369135: case 91:
 1369136:                             r4 = r16.i18n;
 1369137:                             r3 = r4.t;
 1369138:                             r2 = 'backupsScreen.quotaExceeded';
 1369139:                             r1 = {'defaultValue': 'Storage Quota Exceeded'};
 1369140:                             r21 = r3.bind(r4)(r2, r1);
 1369141:                             r5 = false;
 1369142:                             _fun29935_ip = 215; continue _fun29935;
 1369143: case 125:
 1369144:                             r4 = r16.i18n;
 1369145:                             r3 = r4.t;
 1369146:                             r2 = 'backupsScreen.uploadingStatus';
 1369147:                             r1 = {'defaultValue': 'Uploading...'};
 1369148:                             r21 = r3.bind(r4)(r2, r1);
 1369149:                             r5 = true;
 1369150:                             _fun29935_ip = 215; continue _fun29935;
 1369151: case 159:
 1369152:                             r1 = r14.metadataSynced;
 1369153:                             r0 = false;
 1369154:                             if(!(r1 !== r0)) { _fun29935_ip = 194; continue _fun29935 }
 1369155: case 171:
 1369156:                             r3 = r16.i18n;
 1369157:                             r2 = r3.t;
 1369158:                             r1 = 'backupsScreen.backedUp';
 1369159:                             r21 = r2.bind(r3)(r1);
 1369160:                             r5 = false;
 1369161:                             _fun29935_ip = 215; continue _fun29935;
 1369162: case 194:
 1369163:                             r3 = r16.i18n;
 1369164:                             r2 = r3.t;
 1369165:                             r1 = 'backupsScreen.syncingMetadata';
 1369166:                             r21 = r2.bind(r3)(r1);
 1369167:                             r5 = true;
 1369168: case 215:
 1369169:                             r1 = global;
 1369170:                             r3 = r1.Date;
 1369171:                             r26 = r14.date;
 1369172:                             r2 = Object.create(r3.prototype);
 1369173:                             r27 = r2;
 1369174:                             r1 = new r28[r3](r27, r26);
 1369175:                             r3 = r1 instanceof Object ? r1 : r2;
 1369176:                             r2 = r3.toLocaleDateString;
 1369177:                             r0 = undefined;
 1369178:                             r1 = {'month': 'short', 'day': 'numeric', 'year': 'numeric'};
 1369179:                             r15 = r2.bind(r3)(r0, r1);
 1369180:                             r7 = _closure0_slot17;
 1369181:                             r3 = r7.jsxs;
 1369182:                             r6 = _closure0_slot1;
 1369183:                             r2 = r6.View;
 1369184:                             r1 = {'style': null, 'children': null};
 1369185:                             r22 = _closure0_slot20;
 1369186:                             r4 = r22.backupCard;
 1369187:                             r1[0] = r4;
 1369188:                             r10 = r7.jsxs;
 1369189:                             r8 = r6.View;
 1369190:                             r4 = {'style': null, 'children': null};
 1369191:                             r12 = r22.backupInfo;
 1369192:                             r11 = new Array(2);
 1369193:                             r11[0] = r12;
 1369194:                             r12 = {'marginLeft': 0};
 1369195:                             r11[1] = r12;
 1369196:                             r4[0] = r11;
 1369197:                             r13 = r7.jsx;
 1369198:                             r12 = r6.Text;
 1369199:                             r11 = {'style': null, 'numberOfLines': 1, 'children': null};
 1369200:                             r17 = {};
 1369201:                             r25 = r22.backupName;
 1369202:                             r26 = r17;
 1369203:                             r19 = copyDataProperties(r27, r26);
 1369204:                             r18 = _closure1_slot3;
 1369205:                             r17['color'] = r18;
 1369206:                             r11[0] = r17;
 1369207:                             r14 = r14.title;
 1369208:                             if(r14) { _fun29935_ip = 422; continue _fun29935 }
 1369209: case 403:
 1369210:                             r18 = r16.i18n;
 1369211:                             r17 = r18.t;
 1369212:                             r16 = 'recordings.untitledRecording';
 1369213:                             r14 = r17.bind(r18)(r16);
 1369214: case 422:
 1369215:                             r11[2] = r14;
 1369216:                             r12 = r13.bind(r0)(r12, r11);
 1369217:                             r11 = new Array(3);
 1369218:                             r11[0] = r12;
 1369219:                             r14 = r7.jsx;
 1369220:                             r13 = r6.Text;
 1369221:                             r12 = {'style': null, 'numberOfLines': 1, 'children': null};
 1369222:                             r16 = r22.backupSub;
 1369223:                             r12[0] = r16;
 1369224:                             r12[2] = r15;
 1369225:                             r12 = r14.bind(r0)(r13, r12);
 1369226:                             r11[1] = r12;
 1369227:                             r14 = r7.jsx;
 1369228:                             r13 = r6.View;
 1369229:                             r12 = {'style': null, 'children': null};
 1369230:                             r15 = r22.badgeRow;
 1369231:                             r12[0] = r15;
 1369232:                             r17 = r7.jsx;
 1369233:                             r16 = r6.View;
 1369234:                             r15 = {'style': null, 'children': null};
 1369235:                             r19 = r22.deviceBadge;
 1369236:                             r18 = new Array(2);
 1369237:                             r18[0] = r19;
 1369238:                             r19 = r22.badgeOtherDevice;
 1369239:                             r18[1] = r19;
 1369240:                             r15[0] = r18;
 1369241:                             r20 = r7.jsx;
 1369242:                             r19 = r6.Text;
 1369243:                             r18 = {'numberOfLines': 1, 'style': null, 'children': null};
 1369244:                             r23 = r22.badgeText;
 1369245:                             r22 = new Array(2);
 1369246:                             r22[0] = r23;
 1369247:                             r23 = {'color': null};
 1369248:                             r9 = _closure0_slot2;
 1369249:                             r24 = r9.default;
 1369250:                             r24 = r24.grey3;
 1369251:                             r23[0] = r24;
 1369252:                             r22[1] = r23;
 1369253:                             r18[1] = r22;
 1369254:                             r18[2] = r21;
 1369255:                             r18 = r20.bind(r0)(r19, r18);
 1369256:                             r15[1] = r18;
 1369257:                             r15 = r17.bind(r0)(r16, r15);
 1369258:                             r12[1] = r15;
 1369259:                             r12 = r14.bind(r0)(r13, r12);
 1369260:                             r11[2] = r12;
 1369261:                             r4[1] = r11;
 1369262:                             r8 = r10.bind(r0)(r8, r4);
 1369263:                             r4 = new Array(2);
 1369264:                             r4[0] = r8;
 1369265:                             if(!r5) { _fun29935_ip = 722; continue _fun29935 }
 1369266: case 671:
 1369267:                             r8 = r7.jsx;
 1369268:                             r7 = r6.ActivityIndicator;
 1369269:                             r6 = {'size': 'small', 'color': null, 'style': null};
 1369270:                             r9 = r9.default;
 1369271:                             r9 = r9.grey3;
 1369272:                             r6[1] = r9;
 1369273:                             r9 = {'marginLeft': 12};
 1369274:                             r6[2] = r9;
 1369275:                             r5 = r8.bind(r0)(r7, r6);
 1369276: case 722:
 1369277:                             r4[1] = r5;
 1369278:                             r1[1] = r4;
 1369279:                             r1 = r3.bind(r0)(r2, r1);
 1369280:                             return r1;
 1369281:                         }
 1369282:                     };
 1369283:                     r16 = {'children': null};
 1369284:                     r29[2] = r37;
 1369285:                     r29 = r36.bind(r2)(r35, r29);
 1369286:                     r24[1] = r29;
 1369287:                     r26 = r27.bind(r2)(r26, r24);
 1369288:                     r24 = new Array(2);
 1369289:                     r24[0] = r26;
 1369290:                     r29 = r18.jsx;
 1369291:                     r27 = r17.FlatList;
 1369292:                     r26 = {'data': null, 'keyExtractor': null, 'renderItem': null, 'contentContainerStyle': null};
 1369293:                     r26[0] = r31;
 1369294:                     r31 = function(a0) { // Original name: keyExtractor
 1369295:                         r0 = a0;
 1369296:                         r0 = r0.path;
 1369297:                         return r0;
 1369298:                     };
 1369299:                     r26[1] = r31;
 1369300:                     r26[2] = r30;
 1369301:                     r30 = r20.listContent;
 1369302:                     r26[3] = r30;
 1369303:                     r26 = r29.bind(r2)(r27, r26);
 1369304:                     r24[1] = r26;
 1369305:                     r16[0] = r24;
 1369306:                     r15 = r21.bind(r2)(r19, r16);
 1369307: case 2491:
 1369308:                     r10 = r15;
 1369309: case 2494:
 1369310:                     _fun20960_ip = 3490; continue _fun20960;
 1369311: case 2499:
 1369312:                     if(!r14) { _fun20960_ip = 2634; continue _fun20960 }
 1369313: case 2505:
 1369314:                     if(r11) { _fun20960_ip = 2634; continue _fun20960 }
 1369315: case 2511:
 1369316:                     r15 = r18.jsx;
 1369317:                     r14 = r17.ScrollView;
 1369318:                     r11 = {'contentContainerStyle': null, 'children': null};
 1369319:                     r16 = {'flexGrow': 1};
 1369320:                     r11[0] = r16;
 1369321:                     r21 = r18.jsx;
 1369322:                     r16 = _closure0_slot5;
 1369323:                     r19 = r16.ZeroState;
 1369324:                     r16 = {'iconName': 'cloud-download-outline', 'title': null, 'subtitle': null, 'accentColor': null};
 1369325:                     r27 = r28.i18n;
 1369326:                     r26 = r27.t;
 1369327:                     r24 = 'backupsScreen.loadingBackups';
 1369328:                     r24 = r26.bind(r27)(r24);
 1369329:                     r16[1] = r24;
 1369330:                     r27 = r28.i18n;
 1369331:                     r26 = r27.t;
 1369332:                     r24 = 'backupsScreen.fetchingBackups';
 1369333:                     r24 = r26.bind(r27)(r24);
 1369334:                     r16[2] = r24;
 1369335:                     r16[3] = r23;
 1369336:                     r16 = r21.bind(r2)(r19, r16);
 1369337:                     r11[1] = r16;
 1369338:                     r11 = r15.bind(r2)(r14, r11);
 1369339:                     _fun20960_ip = 3487; continue _fun20960;
 1369340: case 2634:
 1369341:                     r13 = r13.length;
 1369342:                     if(!(!(r13 > r0))) { _fun20960_ip = 2850; continue _fun20960 }
 1369343: case 2646:
 1369344:                     r15 = r18.jsx;
 1369345:                     r14 = r17.ScrollView;
 1369346:                     r13 = {'contentContainerStyle': null, 'children': null};
 1369347:                     r16 = {'flexGrow': 1};
 1369348:                     r13[0] = r16;
 1369349:                     r21 = r18.jsx;
 1369350:                     r16 = _closure0_slot5;
 1369351:                     r19 = r16.ZeroState;
 1369352:                     if(r12) { _fun20960_ip = 2769; continue _fun20960 }
 1369353: case 2691:
 1369354:                     r12 = {'iconName': 'cloud-offline-outline', 'title': null, 'subtitle': null, 'accentColor': null};
 1369355:                     r26 = r28.i18n;
 1369356:                     r24 = r26.t;
 1369357:                     r16 = 'backupsScreen.noBackupsFound';
 1369358:                     r16 = r24.bind(r26)(r16);
 1369359:                     r12[1] = r16;
 1369360:                     r26 = r28.i18n;
 1369361:                     r24 = r26.t;
 1369362:                     r16 = 'backupsScreen.noBackupsFoundSubtitle';
 1369363:                     r16 = r24.bind(r26)(r16);
 1369364:                     r12[2] = r16;
 1369365:                     r12[3] = r23;
 1369366:                     r12 = r21.bind(r2)(r19, r12);
 1369367:                     r13[1] = r12;
 1369368:                     r12 = r15.bind(r2)(r14, r13);
 1369369:                     _fun20960_ip = 2845; continue _fun20960;
 1369370: case 2769:
 1369371:                     r16 = {'iconName': 'alert-circle-outline', 'title': null, 'subtitle': null, 'accentColor': null};
 1369372:                     r27 = r28.i18n;
 1369373:                     r26 = r27.t;
 1369374:                     r24 = 'backupsScreen.fetchFailedTitle';
 1369375:                     r24 = r26.bind(r27)(r24);
 1369376:                     r16[1] = r24;
 1369377:                     r27 = r28.i18n;
 1369378:                     r26 = r27.t;
 1369379:                     r24 = 'backupsScreen.fetchFailedSubtitle';
 1369380:                     r24 = r26.bind(r27)(r24);
 1369381:                     r16[2] = r24;
 1369382:                     r16[3] = r23;
 1369383:                     r16 = r21.bind(r2)(r19, r16);
 1369384:                     r13[1] = r16;
 1369385:                     r12 = r15.bind(r2)(r14, r13);
 1369386: case 2845:
 1369387:                     _fun20960_ip = 3484; continue _fun20960;
 1369388: case 2850:
 1369389:                     r21 = function(a0) { // Original name: renderCloudItem, environment: r25
 1369390:                         _fun29934: for(var _fun29934_ip = 0; ; ) switch(_fun29934_ip) {
 1369391: case 0:
 1369392:                             r5 = a0;
 1369393:                             r24 = r5.item;
 1369394:                             var _closure2_slot0 = r24;
 1369395:                             r28 = r24.deviceId;
 1369396:                             r27 = _closure1_slot5;
 1369397:                             r5 = r24.sizeInBytes;
 1369398:                             if(r5) { _fun29934_ip = 40; continue _fun29934 }
 1369399: case 38:
 1369400:                             r5 = 0;
 1369401: case 40:
 1369402:                             r0 = 1024;
 1369403:                             r1 = r5 / r0;
 1369404:                             r0 = r1 / r0;
 1369405:                             r5 = r0.toFixed;
 1369406:                             r1 = 1;
 1369407:                             r29 = r5.bind(r0)(r1);
 1369408:                             r5 = global;
 1369409:                             r7 = r5.Date;
 1369410:                             r37 = r24.createdOn;
 1369411:                             r6 = Object.create(r7.prototype);
 1369412:                             r38 = r6;
 1369413:                             r5 = new r39[r7](r38, r37);
 1369414:                             r7 = r5 instanceof Object ? r5 : r6;
 1369415:                             r6 = r7.toLocaleDateString;
 1369416:                             r2 = undefined;
 1369417:                             r5 = {'month': 'short', 'day': 'numeric', 'year': 'numeric'};
 1369418:                             r26 = r6.bind(r7)(r2, r5);
 1369419:                             r5 = r24.recording;
 1369420:                             r3 = null;
 1369421:                             r4 = r5 == r3;
 1369422:                             r8 = undefined;
 1369423:                             if(r4) { _fun29934_ip = 140; continue _fun29934 }
 1369424: case 134:
 1369425:                             r8 = r5.localPath;
 1369426: case 140:
 1369427:                             if(!(r8 == r3)) { _fun29934_ip = 150; continue _fun29934 }
 1369428: case 144:
 1369429:                             r8 = r24.localPath;
 1369430: case 150:
 1369431:                             r6 = _closure1_slot8;
 1369432:                             r9 = r6.backupIds;
 1369433:                             r7 = r9.has;
 1369434:                             r5 = r24.backupId;
 1369435:                             r21 = r7.bind(r9)(r5);
 1369436:                             if(r21) { _fun29934_ip = 205; continue _fun29934 }
 1369437: case 179:
 1369438:                             r5 = r8 != r3;
 1369439:                             if(!r5) { _fun29934_ip = 202; continue _fun29934 }
 1369440: case 186:
 1369441:                             r7 = r6.paths;
 1369442:                             r6 = r7.has;
 1369443:                             r5 = r6.bind(r7)(r8);
 1369444: case 202:
 1369445:                             r21 = r5;
 1369446: case 205:
 1369447:                             r6 = _closure1_slot27;
 1369448:                             r5 = r24.backupId;
 1369449:                             r12 = r6[r5];
 1369450:                             r16 = _closure1_slot20;
 1369451:                             r13 = r24.backupId;
 1369452:                             r15 = _closure0_slot17;
 1369453:                             r7 = r15.jsxs;
 1369454:                             r14 = _closure0_slot1;
 1369455:                             r6 = r14.View;
 1369456:                             r5 = {'style': null, 'children': null};
 1369457:                             r18 = _closure0_slot20;
 1369458:                             r8 = r18.backupCard;
 1369459:                             r5[0] = r8;
 1369460:                             r10 = r15.jsxs;
 1369461:                             r9 = r14.View;
 1369462:                             r8 = {'style': null, 'children': null};
 1369463:                             r22 = r18.backupInfo;
 1369464:                             r11 = new Array(2);
 1369465:                             r11[0] = r22;
 1369466:                             r22 = {'marginLeft': 0};
 1369467:                             r11[1] = r22;
 1369468:                             r8[0] = r11;
 1369469:                             r23 = r15.jsx;
 1369470:                             r22 = r14.Text;
 1369471:                             r11 = {'style': null, 'numberOfLines': 1, 'children': null};
 1369472:                             r25 = {};
 1369473:                             r36 = r18.backupName;
 1369474:                             r37 = r25;
 1369475:                             r30 = copyDataProperties(r38, r37);
 1369476:                             r17 = _closure1_slot3;
 1369477:                             r25['color'] = r17;
 1369478:                             r11[0] = r25;
 1369479:                             r24 = r24.name;
 1369480:                             r11[2] = r24;
 1369481:                             r22 = r23.bind(r2)(r22, r11);
 1369482:                             r11 = new Array(3);
 1369483:                             r11[0] = r22;
 1369484:                             r24 = r15.jsxs;
 1369485:                             r23 = r14.Text;
 1369486:                             r22 = {'style': null, 'numberOfLines': 1, 'children': null};
 1369487:                             r25 = r18.backupSub;
 1369488:                             r22[0] = r25;
 1369489:                             r25 = new Array(4);
 1369490:                             r25[0] = r26;
 1369491:                             r26 = ' • ';
 1369492:                             r25[1] = r26;
 1369493:                             r26 = '0.0';
 1369494:                             r3 = r29 == r26;
 1369495:                             r26 = '< 0.1';
 1369496:                             if(r3) { _fun29934_ip = 450; continue _fun29934 }
 1369497: case 447:
 1369498:                             r26 = r29;
 1369499: case 450:
 1369500:                             r3 = r28 === r27;
 1369501:                             r25[2] = r26;
 1369502:                             r26 = ' MB';
 1369503:                             r25[3] = r26;
 1369504:                             r22[2] = r25;
 1369505:                             r22 = r24.bind(r2)(r23, r22);
 1369506:                             r11[1] = r22;
 1369507:                             r25 = r15.jsx;
 1369508:                             r24 = r14.View;
 1369509:                             r23 = {'style': null, 'children': null};
 1369510:                             r22 = r18.badgeRow;
 1369511:                             r23[0] = r22;
 1369512:                             r28 = r15.jsx;
 1369513:                             r27 = r14.View;
 1369514:                             r26 = r18.deviceBadge;
 1369515:                             r22 = new Array(2);
 1369516:                             r22[0] = r26;
 1369517:                             if(r3) { _fun29934_ip = 541; continue _fun29934 }
 1369518: case 533:
 1369519:                             r29 = r18.badgeOtherDevice;
 1369520:                             _fun29934_ip = 568; continue _fun29934;
 1369521: case 541:
 1369522:                             r26 = {'backgroundColor': null};
 1369523:                             r30 = _closure0_slot2;
 1369524:                             r30 = r30.default;
 1369525:                             r30 = r30.grey3;
 1369526:                             r26[0] = r30;
 1369527:                             r29 = r26;
 1369528: case 568:
 1369529:                             r26 = {'style': null, 'children': null};
 1369530:                             r22[1] = r29;
 1369531:                             r26[0] = r22;
 1369532:                             r31 = r15.jsx;
 1369533:                             r30 = r14.Text;
 1369534:                             r22 = r18.badgeText;
 1369535:                             r32 = new Array(2);
 1369536:                             r32[0] = r22;
 1369537:                             r29 = {'color': null};
 1369538:                             r34 = _closure0_slot2;
 1369539:                             r35 = r34.default;
 1369540:                             if(r3) { _fun29934_ip = 641; continue _fun29934 }
 1369541: case 624:
 1369542:                             r22 = r35.grey3;
 1369543:                             r29[0] = r22;
 1369544:                             r22 = r34;
 1369545:                             r33 = r29;
 1369546:                             _fun29934_ip = 656; continue _fun29934;
 1369547: case 641:
 1369548:                             r35 = r35.white;
 1369549:                             r29[0] = r35;
 1369550:                             r22 = r34;
 1369551:                             r33 = r29;
 1369552: case 656:
 1369553:                             r29 = {'numberOfLines': 1, 'style': null, 'children': null};
 1369554:                             r32[1] = r33;
 1369555:                             r29[1] = r32;
 1369556:                             r32 = _closure0_slot3;
 1369557:                             r35 = r32.i18n;
 1369558:                             r34 = r35.t;
 1369559:                             if(r3) { _fun29934_ip = 698; continue _fun29934 }
 1369560: case 687:
 1369561:                             r32 = 'backupsScreen.fromAnotherDevice';
 1369562:                             r32 = r34.bind(r35)(r32);
 1369563:                             _fun29934_ip = 707; continue _fun29934;
 1369564: case 698:
 1369565:                             r33 = 'backupsScreen.fromThisDevice';
 1369566:                             r32 = r34.bind(r35)(r33);
 1369567: case 707:
 1369568:                             r29[2] = r32;
 1369569:                             r29 = r31.bind(r2)(r30, r29);
 1369570:                             r26[1] = r29;
 1369571:                             r26 = r28.bind(r2)(r27, r26);
 1369572:                             r23[1] = r26;
 1369573:                             r23 = r25.bind(r2)(r24, r23);
 1369574:                             r11[2] = r23;
 1369575:                             r8[1] = r11;
 1369576:                             r9 = r10.bind(r2)(r9, r8);
 1369577:                             r8 = new Array(2);
 1369578:                             r8[0] = r9;
 1369579:                             r11 = r15.jsxs;
 1369580:                             r10 = r14.View;
 1369581:                             r9 = {'style': null, 'children': null};
 1369582:                             r18 = r18.actionRow;
 1369583:                             r9[0] = r18;
 1369584:                             r18 = !r21;
 1369585:                             if(r21) { _fun29934_ip = 941; continue _fun29934 }
 1369586: case 794:
 1369587:                             if(!(r12 === r2)) { _fun29934_ip = 893; continue _fun29934 }
 1369588: case 798:
 1369589:                             r23 = r15.jsx;
 1369590:                             r21 = r14.TouchableOpacity;
 1369591:                             r12 = {'onPress': null, 'style': null, 'children': null};
 1369592:                             r24 = function() { // Original name: onPress, environment: r20
 1369593:                                 r2 = _closure1_slot29;
 1369594:                                 r1 = _closure2_slot0;
 1369595:                                 r0 = undefined;
 1369596:                                 r1 = r2.bind(r0)(r1);
 1369597:                                 return r1;
 1369598:                             };
 1369599:                             r12[0] = r24;
 1369600:                             r24 = {'padding': 6, 'marginRight': 8};
 1369601:                             r12[1] = r24;
 1369602:                             r26 = r15.jsx;
 1369603:                             r24 = _closure0_slot12;
 1369604:                             r25 = r24.default;
 1369605:                             r24 = {'name': 'cloud-download', 'size': 20, 'color': null};
 1369606:                             r27 = r22.default;
 1369607:                             r27 = r27.grey3;
 1369608:                             r24[2] = r27;
 1369609:                             r24 = r26.bind(r2)(r25, r24);
 1369610:                             r12[2] = r24;
 1369611:                             r12 = r23.bind(r2)(r21, r12);
 1369612:                             _fun29934_ip = 938; continue _fun29934;
 1369613: case 893:
 1369614:                             r24 = r15.jsx;
 1369615:                             r23 = r14.ActivityIndicator;
 1369616:                             r21 = {'size': 'small', 'color': null, 'style': null};
 1369617:                             r21[1] = r17;
 1369618:                             r25 = {'padding': 6, 'marginRight': 8};
 1369619:                             r21[2] = r25;
 1369620:                             r12 = r24.bind(r2)(r23, r21);
 1369621: case 938:
 1369622:                             r18 = r12;
 1369623: case 941:
 1369624:                             r12 = new Array(2);
 1369625:                             r12[0] = r18;
 1369626:                             if(!(r16 !== r13)) { _fun29934_ip = 1048; continue _fun29934 }
 1369627: case 953:
 1369628:                             r18 = r15.jsx;
 1369629:                             r16 = r14.TouchableOpacity;
 1369630:                             r13 = {'onPress': null, 'style': null, 'children': null};
 1369631:                             r20 = function() { // Original name: onPress, environment: r20
 1369632:                                 _fun35725: for(var _fun35725_ip = 0; ; ) switch(_fun35725_ip) {
 1369633: case 0:
 1369634:                                     r3 = _closure1_slot30;
 1369635:                                     r1 = _closure2_slot0;
 1369636:                                     if(!(typeof r3 !== 'object')) { _fun35725_ip = 30; continue _fun35725 }
 1369637: case 22:
 1369638:                                     r13 = 'Trying to call a non-function';
 1369639:                                     r3 = throwTypeError(r14);
 1369640: case 30:
 1369641:                                     var _closure2_slot0 = r1;
 1369642:                                     r3 = _closure1_slot1;
 1369643:                                     r5 = r3.Alert;
 1369644:                                     r4 = r5.alert;
 1369645:                                     r8 = _closure1_slot3;
 1369646:                                     r6 = r8.i18n;
 1369647:                                     r3 = r6.t;
 1369648:                                     r2 = 'backupsScreen.deleteBackup';
 1369649:                                     r3 = r3.bind(r6)(r2);
 1369650:                                     r9 = r8.i18n;
 1369651:                                     r6 = r9.t;
 1369652:                                     r2 = {'name': null};
 1369653:                                     r1 = r1.name;
 1369654:                                     r2[0] = r1;
 1369655:                                     r1 = 'backupsScreen.deleteBackupConfirmation';
 1369656:                                     r2 = r6.bind(r9)(r1, r2);
 1369657:                                     r6 = {'text': null, 'style': 'cancel'};
 1369658:                                     r10 = r8.i18n;
 1369659:                                     r9 = r10.t;
 1369660:                                     r1 = 'common.cancel';
 1369661:                                     r1 = r9.bind(r10)(r1);
 1369662:                                     r6[0] = r1;
 1369663:                                     r1 = new Array(2);
 1369664:                                     r1[0] = r6;
 1369665:                                     r6 = {'text': null, 'style': 'destructive', 'onPress': null};
 1369666:                                     r10 = r8.i18n;
 1369667:                                     r9 = r10.t;
 1369668:                                     r8 = 'common.delete';
 1369669:                                     r8 = r9.bind(r10)(r8);
 1369670:                                     r6[0] = r8;
 1369671:                                     r7 = function() { // Original name: onPress, environment: r7
 1369672:                                         r5 = _closure1_slot21;
 1369673:                                         r3 = _closure2_slot0;
 1369674:                                         r4 = r3.backupId;
 1369675:                                         r0 = undefined;
 1369676:                                         r4 = r5.bind(r0)(r4);
 1369677:                                         r4 = _closure0_slot9;
 1369678:                                         r5 = r4.deleteBackupFile;
 1369679:                                         r9 = _closure1_slot4;
 1369680:                                         r8 = r3.backupId;
 1369681:                                         r6 = function(a0) { // Environment: r2
 1369682:                                             _fun38013: for(var _fun38013_ip = 0; ; ) switch(_fun38013_ip) {
 1369683: case 0:
 1369684:                                                 r2 = a0;
 1369685:                                                 r3 = r2.error;
 1369686:                                                 if(r3) { _fun38013_ip = 87; continue _fun38013 }
 1369687: case 11:
 1369688:                                                 r6 = _closure1_slot2;
 1369689:                                                 r1 = undefined;
 1369690:                                                 r5 = function(a0) { // Environment: r4
 1369691:                                                     _fun39102: for(var _fun39102_ip = 0; ; ) switch(_fun39102_ip) {
 1369692: case 0:
 1369693:                                                         r3 = a0;
 1369694:                                                         r7 = r3.recordings;
 1369695:                                                         r6 = r7.findIndex;
 1369696:                                                         r5 = function(a0) { // Environment: r4
 1369697:                                                             r1 = a0;
 1369698:                                                             r2 = r1.backupId;
 1369699:                                                             r1 = _closure2_slot0;
 1369700:                                                             r1 = r1.backupId;
 1369701:                                                             r0 = r2 === r1;
 1369702:                                                             return r0;
 1369703:                                                         };
 1369704:                                                         r5 = r6.bind(r7)(r5);
 1369705:                                                         r4 = _closure2_slot0;
 1369706:                                                         r7 = r4.recording;
 1369707:                                                         r1 = null;
 1369708:                                                         r2 = r7 == r1;
 1369709:                                                         r6 = undefined;
 1369710:                                                         if(r2) { _fun39102_ip = 55; continue _fun39102 }
 1369711: case 49:
 1369712:                                                         r6 = r7.localPath;
 1369713: case 55:
 1369714:                                                         if(!(r6 == r1)) { _fun39102_ip = 65; continue _fun39102 }
 1369715: case 59:
 1369716:                                                         r6 = r4.localPath;
 1369717: case 65:
 1369718:                                                         var _closure3_slot0 = r6;
 1369719:                                                         r0 = -1;
 1369720:                                                         if(!(r5 === r0)) { _fun39102_ip = 104; continue _fun39102 }
 1369721: case 82:
 1369722:                                                         r7 = r3.recordings;
 1369723:                                                         r6 = r7.findIndex;
 1369724:                                                         r4 = function(a0) { // Environment: r4
 1369725:                                                             r1 = a0;
 1369726:                                                             r2 = r1.path;
 1369727:                                                             r1 = _closure3_slot0;
 1369728:                                                             r0 = r2 === r1;
 1369729:                                                             return r0;
 1369730:                                                         };
 1369731:                                                         r5 = r6.bind(r7)(r4);
 1369732: case 104:
 1369733:                                                         if(!(r5 === r0)) { _fun39102_ip = 110; continue _fun39102 }
 1369734: case 108:
 1369735:                                                         return r3;
 1369736: case 110:
 1369737:                                                         r9 = r3.recordings;
 1369738:                                                         r4 = new Array(0);
 1369739:                                                         r8 = 0;
 1369740:                                                         r10 = r4;
 1369741:                                                         r0 = arraySpread(r11, r10, r9);
 1369742:                                                         r3 = {};
 1369743:                                                         r9 = r4[r5];
 1369744:                                                         r10 = r3;
 1369745:                                                         r6 = copyDataProperties(r11, r10);
 1369746:                                                         r1 = false;
 1369747:                                                         r3['backedUp'] = r1;
 1369748:                                                         r1 = true;
 1369749:                                                         r3['metadataSynced'] = r1;
 1369750:                                                         r3['backupCancelled'] = r1;
 1369751:                                                         r4[r5] = r3;
 1369752:                                                         r3 = {'recordings': null};
 1369753:                                                         r3[0] = r4;
 1369754:                                                         return r3;
 1369755:                                                     }
 1369756:                                                 };
 1369757:                                                 r5 = r6.bind(r1)(r5);
 1369758:                                                 r5 = _closure1_slot11;
 1369759:                                                 r4 = function(a0) { // Environment: r4
 1369760:                                                     r2 = a0;
 1369761:                                                     r1 = r2.filter;
 1369762:                                                     r0 = function(a0) { // Environment: r0
 1369763:                                                         r1 = a0;
 1369764:                                                         r2 = r1.backupId;
 1369765:                                                         r1 = _closure2_slot0;
 1369766:                                                         r1 = r1.backupId;
 1369767:                                                         r0 = r2 !== r1;
 1369768:                                                         return r0;
 1369769:                                                     };
 1369770:                                                     r0 = r1.bind(r2)(r0);
 1369771:                                                     return r0;
 1369772:                                                 };
 1369773:                                                 r4 = r5.bind(r1)(r4);
 1369774:                                                 r4 = _closure0_slot15;
 1369775:                                                 r5 = r4.refreshUserInfo;
 1369776:                                                 r11 = _closure1_slot4;
 1369777:                                                 r3 = _closure1_slot1;
 1369778:                                                 r10 = r3.userRefreshTime;
 1369779:                                                 r8 = 0;
 1369780:                                                 r12 = undefined;
 1369781:                                                 r9 = r6;
 1369782:                                                 r3 = r13[r5](r12, r11, r10, r9, r8);
 1369783:                                                 _fun38013_ip = 138; continue _fun38013;
 1369784: case 87:
 1369785:                                                 r4 = _closure0_slot1;
 1369786:                                                 r5 = r4.Alert;
 1369787:                                                 r4 = r5.alert;
 1369788:                                                 r3 = _closure0_slot3;
 1369789:                                                 r7 = r3.i18n;
 1369790:                                                 r6 = r7.t;
 1369791:                                                 r3 = 'common.error';
 1369792:                                                 r3 = r6.bind(r7)(r3);
 1369793:                                                 r2 = r2.error;
 1369794:                                                 r2 = r4.bind(r5)(r3, r2);
 1369795: case 138:
 1369796:                                                 r1 = undefined;
 1369797:                                                 return r1;
 1369798:                                             }
 1369799:                                         };
 1369800:                                         r7 = function(a0) { // Environment: r1
 1369801:                                             _fun38012: for(var _fun38012_ip = 0; ; ) switch(_fun38012_ip) {
 1369802: case 0:
 1369803:                                                 r2 = a0;
 1369804:                                                 if(r2) { _fun38012_ip = 22; continue _fun38012 }
 1369805: case 6:
 1369806:                                                 r2 = _closure1_slot21;
 1369807:                                                 r1 = null;
 1369808:                                                 r0 = undefined;
 1369809:                                                 r2 = r2.bind(r0)(r1);
 1369810: case 22:
 1369811:                                                 r0 = undefined;
 1369812:                                                 return r0;
 1369813:                                             }
 1369814:                                         };
 1369815:                                         r10 = undefined;
 1369816:                                         r1 = r11[r5](r10, r9, r8, r7, r6);
 1369817:                                         return r0;
 1369818:                                     };
 1369819:                                     r6[2] = r7;
 1369820:                                     r1[1] = r6;
 1369821:                                     r1 = r4.bind(r5)(r3, r2, r1);
 1369822:                                     r0 = undefined;
 1369823:                                     return r0;
 1369824:                                 }
 1369825:                             };
 1369826:                             r13[0] = r20;
 1369827:                             r20 = {'padding': 6};
 1369828:                             r13[1] = r20;
 1369829:                             r21 = r15.jsx;
 1369830:                             r19 = _closure0_slot12;
 1369831:                             r20 = r19.default;
 1369832:                             r19 = {'name': 'trash', 'size': 20, 'color': null};
 1369833:                             r22 = r22.default;
 1369834:                             r22 = r22.grey3;
 1369835:                             r19[2] = r22;
 1369836:                             r19 = r21.bind(r2)(r20, r19);
 1369837:                             r13[2] = r19;
 1369838:                             r13 = r18.bind(r2)(r16, r13);
 1369839:                             _fun29934_ip = 1093; continue _fun29934;
 1369840: case 1048:
 1369841:                             r16 = r15.jsx;
 1369842:                             r15 = r14.ActivityIndicator;
 1369843:                             r14 = {'size': 'small', 'color': null, 'style': null};
 1369844:                             r14[1] = r17;
 1369845:                             r17 = {'padding': 6};
 1369846:                             r14[2] = r17;
 1369847:                             r13 = r16.bind(r2)(r15, r14);
 1369848: case 1093:
 1369849:                             r12[1] = r13;
 1369850:                             r9[1] = r12;
 1369851:                             r9 = r11.bind(r2)(r10, r9);
 1369852:                             r8[1] = r9;
 1369853:                             r5[1] = r8;
 1369854:                             r5 = r7.bind(r2)(r6, r5);
 1369855:                             return r5;
 1369856:                         }
 1369857:                     };
 1369858:                     r15 = r18.jsxs;
 1369859:                     r14 = r18.Fragment;
 1369860:                     r13 = {'children': null};
 1369861:                     r23 = r18.jsx;
 1369862:                     r19 = r17.View;
 1369863:                     r16 = {'style': null, 'children': null};
 1369864:                     r24 = {'paddingHorizontal': 20};
 1369865:                     r16[0] = r24;
 1369866:                     r27 = r18.jsx;
 1369867:                     r24 = _closure0_slot5;
 1369868:                     r26 = r24.CalloutBox;
 1369869:                     r24 = {'link': null, 'icon': 'globe', 'text': null};
 1369870:                     r29 = _closure0_slot9;
 1369871:                     r29 = r29.BACKUP_URL;
 1369872:                     r24[0] = r29;
 1369873:                     r30 = r28.i18n;
 1369874:                     r29 = r30.t;
 1369875:                     r28 = 'cloudScreen.accessBackupsOnWebFull';
 1369876:                     r28 = r29.bind(r30)(r28);
 1369877:                     r24[2] = r28;
 1369878:                     r24 = r27.bind(r2)(r26, r24);
 1369879:                     r16[1] = r24;
 1369880:                     r19 = r23.bind(r2)(r19, r16);
 1369881:                     r16 = new Array(3);
 1369882:                     r16[0] = r19;
 1369883:                     r24 = r18.jsx;
 1369884:                     r23 = r17.TouchableOpacity;
 1369885:                     r19 = {'onPress': null, 'children': null};
 1369886:                     r25 = function() { // Original name: onPress, environment: r25
 1369887:                         r4 = _closure1_slot25;
 1369888:                         r5 = _closure1_slot3;
 1369889:                         r2 = _closure1_slot24;
 1369890:                         var _closure1_slot0 = r2;
 1369891:                         r2 = _closure0_slot5;
 1369892:                         r3 = r2.openActionSheet;
 1369893:                         r2 = {'options': null, 'cancelButtonIndex': null, 'tintColor': null};
 1369894:                         r8 = _closure0_slot3;
 1369895:                         r10 = r8.i18n;
 1369896:                         r9 = r10.t;
 1369897:                         r7 = 'recordings.sortOptions.newest';
 1369898:                         r9 = r9.bind(r10)(r7);
 1369899:                         r7 = new Array(9);
 1369900:                         r7[0] = r9;
 1369901:                         r11 = r8.i18n;
 1369902:                         r10 = r11.t;
 1369903:                         r9 = 'recordings.sortOptions.oldest';
 1369904:                         r9 = r10.bind(r11)(r9);
 1369905:                         r7[1] = r9;
 1369906:                         r11 = r8.i18n;
 1369907:                         r10 = r11.t;
 1369908:                         r9 = 'recordings.sortOptions.nameAZ';
 1369909:                         r9 = r10.bind(r11)(r9);
 1369910:                         r7[2] = r9;
 1369911:                         r11 = r8.i18n;
 1369912:                         r10 = r11.t;
 1369913:                         r9 = 'recordings.sortOptions.nameZA';
 1369914:                         r9 = r10.bind(r11)(r9);
 1369915:                         r7[3] = r9;
 1369916:                         r11 = r8.i18n;
 1369917:                         r10 = r11.t;
 1369918:                         r9 = 'backupsScreen.sortOptions.largest';
 1369919:                         r9 = r10.bind(r11)(r9);
 1369920:                         r7[4] = r9;
 1369921:                         r11 = r8.i18n;
 1369922:                         r10 = r11.t;
 1369923:                         r9 = 'backupsScreen.sortOptions.smallest';
 1369924:                         r9 = r10.bind(r11)(r9);
 1369925:                         r7[5] = r9;
 1369926:                         r11 = r8.i18n;
 1369927:                         r10 = r11.t;
 1369928:                         r9 = 'backupsScreen.sortOptions.thisDeviceFirst';
 1369929:                         r9 = r10.bind(r11)(r9);
 1369930:                         r7[6] = r9;
 1369931:                         r11 = r8.i18n;
 1369932:                         r10 = r11.t;
 1369933:                         r9 = 'backupsScreen.sortOptions.otherDevicesFirst';
 1369934:                         r9 = r10.bind(r11)(r9);
 1369935:                         r7[7] = r9;
 1369936:                         r10 = r8.i18n;
 1369937:                         r9 = r10.t;
 1369938:                         r8 = 'common.cancel';
 1369939:                         r8 = r9.bind(r10)(r8);
 1369940:                         r7[8] = r8;
 1369941:                         r2[0] = r7;
 1369942:                         r0 = _closure0_slot18;
 1369943:                         r2[1] = r0;
 1369944:                         r2[2] = r5;
 1369945:                         r0 = undefined;
 1369946:                         r1 = function(a0) { // Environment: r1
 1369947:                             _fun29921: for(var _fun29921_ip = 0; ; ) switch(_fun29921_ip) {
 1369948: case 0:
 1369949:                                 r2 = a0;
 1369950:                                 r0 = _closure0_slot18;
 1369951:                                 if(!(r2 !== r0)) { _fun29921_ip = 30; continue _fun29921 }
 1369952: case 14:
 1369953:                                 r1 = _closure1_slot0;
 1369954:                                 r0 = undefined;
 1369955:                                 r1 = r1.bind(r0)(r2);
 1369956:                                 return r0;
 1369957: case 30:
 1369958:                                 r0 = undefined;
 1369959:                                 return r0;
 1369960:                             }
 1369961:                         };
 1369962:                         r1 = r3.bind(r0)(r4, r2, r1);
 1369963:                         return r0;
 1369964:                     };
 1369965:                     r19[0] = r25;
 1369966:                     r27 = r18.jsxs;
 1369967:                     r26 = r17.View;
 1369968:                     r25 = {'style': null, 'children': null};
 1369969:                     r28 = {'flexDirection': 'row-reverse', 'alignItems': 'center', 'paddingBottom': 5, 'paddingHorizontal': 20};
 1369970:                     r25[0] = r28;
 1369971:                     r30 = r18.jsx;
 1369972:                     r28 = _closure0_slot7;
 1369973:                     r29 = r28.default;
 1369974:                     r28 = {'name': 'sort', 'size': 17, 'style': null, 'iconStyle': 'solid'};
 1369975:                     r31 = {'color': null, 'marginRight': 7};
 1369976:                     r35 = _closure0_slot2;
 1369977:                     r32 = r35.default;
 1369978:                     r32 = r32.grey3;
 1369979:                     r31[0] = r32;
 1369980:                     r28[2] = r31;
 1369981:                     r29 = r30.bind(r2)(r29, r28);
 1369982:                     r28 = new Array(2);
 1369983:                     r28[0] = r29;
 1369984:                     r31 = r18.jsx;
 1369985:                     r30 = r17.Text;
 1369986:                     r29 = {'style': null, 'children': null};
 1369987:                     r32 = {'fontSize': 16, 'color': null, 'marginRight': 7, 'fontFamily': null};
 1369988:                     r36 = r35.default;
 1369989:                     r36 = r36.grey3;
 1369990:                     r32[1] = r36;
 1369991:                     r35 = r35.default;
 1369992:                     r35 = r35.regularFont;
 1369993:                     r32[3] = r35;
 1369994:                     r29[0] = r32;
 1369995:                     r36 = r34.i18n;
 1369996:                     r35 = r36.t;
 1369997:                     r32 = 'recordings.sortOptions.newest';
 1369998:                     r35 = r35.bind(r36)(r32);
 1369999:                     r32 = new Array(9);
 1370000:                     r32[0] = r35;
 1370001:                     r37 = r34.i18n;
 1370002:                     r36 = r37.t;
 1370003:                     r35 = 'recordings.sortOptions.oldest';
 1370004:                     r35 = r36.bind(r37)(r35);
 1370005:                     r32[1] = r35;
 1370006:                     r37 = r34.i18n;
 1370007:                     r36 = r37.t;
 1370008:                     r35 = 'recordings.sortOptions.nameAZ';
 1370009:                     r35 = r36.bind(r37)(r35);
 1370010:                     r32[2] = r35;
 1370011:                     r37 = r34.i18n;
 1370012:                     r36 = r37.t;
 1370013:                     r35 = 'recordings.sortOptions.nameZA';
 1370014:                     r35 = r36.bind(r37)(r35);
 1370015:                     r32[3] = r35;
 1370016:                     r37 = r34.i18n;
 1370017:                     r36 = r37.t;
 1370018:                     r35 = 'backupsScreen.sortOptions.largest';
 1370019:                     r35 = r36.bind(r37)(r35);
 1370020:                     r32[4] = r35;
 1370021:                     r37 = r34.i18n;
 1370022:                     r36 = r37.t;
 1370023:                     r35 = 'backupsScreen.sortOptions.smallest';
 1370024:                     r35 = r36.bind(r37)(r35);
 1370025:                     r32[5] = r35;
 1370026:                     r37 = r34.i18n;
 1370027:                     r36 = r37.t;
 1370028:                     r35 = 'backupsScreen.sortOptions.thisDeviceFirst';
 1370029:                     r35 = r36.bind(r37)(r35);
 1370030:                     r32[6] = r35;
 1370031:                     r37 = r34.i18n;
 1370032:                     r36 = r37.t;
 1370033:                     r35 = 'backupsScreen.sortOptions.otherDevicesFirst';
 1370034:                     r35 = r36.bind(r37)(r35);
 1370035:                     r32[7] = r35;
 1370036:                     r36 = r34.i18n;
 1370037:                     r35 = r36.t;
 1370038:                     r34 = 'common.cancel';
 1370039:                     r34 = r35.bind(r36)(r34);
 1370040:                     r32[8] = r34;
 1370041:                     r32 = r32[r33];
 1370042:                     r29[1] = r32;
 1370043:                     r29 = r31.bind(r2)(r30, r29);
 1370044:                     r28[1] = r29;
 1370045:                     r25[1] = r28;
 1370046:                     r25 = r27.bind(r2)(r26, r25);
 1370047:                     r19[1] = r25;
 1370048:                     r19 = r24.bind(r2)(r23, r19);
 1370049:                     r16[1] = r19;
 1370050:                     r19 = r18.jsx;
 1370051:                     r18 = r17.FlatList;
 1370052:                     r17 = {'data': null, 'keyExtractor': null, 'renderItem': null, 'contentContainerStyle': null};
 1370053:                     r17[0] = r22;
 1370054:                     r22 = function(a0) { // Original name: keyExtractor
 1370055:                         r0 = a0;
 1370056:                         r0 = r0.backupId;
 1370057:                         return r0;
 1370058:                     };
 1370059:                     r17[1] = r22;
 1370060:                     r17[2] = r21;
 1370061:                     r20 = r20.listContent;
 1370062:                     r17[3] = r20;
 1370063:                     r17 = r19.bind(r2)(r18, r17);
 1370064:                     r16[2] = r17;
 1370065:                     r13[0] = r16;
 1370066:                     r12 = r15.bind(r2)(r14, r13);
 1370067: case 3484:
 1370068:                     r11 = r12;
 1370069: case 3487:
 1370070:                     r10 = r11;
 1370071: case 3490:
 1370072:                     r9[1] = r10;
 1370073:                     r6[1] = r9;
 1370074:                     r6 = r8.bind(r2)(r7, r6);
 1370075:                     return r6;
 1370076:                 }
 1370077:             };
 1370078:             var _closure0_slot19 = r2;
 1370079:             r2 = global;
 1370080:             r10 = r2.Object;
 1370081:             r8 = r10.defineProperty;
 1370082:             r7 = '__esModule';
 1370083:             r6 = {'value': true};
 1370084:             r6 = r8.bind(r10)(r9, r7, r6);
 1370085:             r8 = r2.Object;
 1370086:             r7 = r8.defineProperty;
 1370087:             r6 = {'enumerable': true, 'get': null};
 1370088:             r2 = function() { // Original name: get, environment: r3
 1370089:                 r0 = _closure0_slot19;
 1370090:                 return r0;
 1370091:             };
 1370092:             r6[1] = r2;
 1370093:             r2 = 'default';
 1370094:             r2 = r7.bind(r8)(r9, r2, r6);
 1370095:             r2 = r4[r0];
 1370096:             r1 = undefined;
 1370097:             r7 = r5.bind(r1)(r2);
 1370098:             if(!r7) { _fun2922_ip = 113; continue _fun2922 }
 1370099: case 102:
 1370100:             r6 = r7.__esModule;
 1370101:             r2 = r7;
 1370102:             if(r6) { _fun2922_ip = 126; continue _fun2922 }
 1370103: case 113:
 1370104:             r6 = {'default': null};
 1370105:             r6[0] = r7;
 1370106:             r2 = r6;
 1370107: case 126:
 1370108:             var _closure0_slot0 = r2;
 1370109:             r2 = r4[r1];
 1370110:             r2 = r5.bind(r1)(r2);
 1370111:             var _closure0_slot1 = r2;
 1370112:             r6 = r4[r2];
 1370113:             r8 = r5.bind(r1)(r6);
 1370114:             if(!r8) { _fun2922_ip = 166; continue _fun2922 }
 1370115: case 155:
 1370116:             r6 = r8.__esModule;
 1370117:             r7 = r8;
 1370118:             if(r6) { _fun2922_ip = 179; continue _fun2922 }
 1370119: case 166:
 1370120:             r6 = {'default': null};
 1370121:             r6[0] = r8;
 1370122:             r7 = r6;
 1370123: case 179:
 1370124:             var _closure0_slot2 = r7;
 1370125:             r6 = r4[r3];
 1370126:             r6 = r5.bind(r1)(r6);
 1370127:             var _closure0_slot3 = r6;
 1370128:             r6 = r4[r4];
 1370129:             r6 = r5.bind(r1)(r6);
 1370130:             var _closure0_slot4 = r6;
 1370131:             r6 = r4[r5];
 1370132:             r6 = r5.bind(r1)(r6);
 1370133:             var _closure0_slot5 = r6;
 1370134:             r6 = r4[r6];
 1370135:             r6 = r5.bind(r1)(r6);
 1370136:             var _closure0_slot6 = r6;
 1370137:             r6 = r4[r7];
 1370138:             r9 = r5.bind(r1)(r6);
 1370139:             if(!r9) { _fun2922_ip = 258; continue _fun2922 }
 1370140: case 247:
 1370141:             r8 = r9.__esModule;
 1370142:             r6 = r9;
 1370143:             if(r8) { _fun2922_ip = 271; continue _fun2922 }
 1370144: case 258:
 1370145:             r8 = {'default': null};
 1370146:             r8[0] = r9;
 1370147:             r6 = r8;
 1370148: case 271:
 1370149:             var _closure0_slot7 = r6;
 1370150:             r6 = r4[r8];
 1370151:             r6 = r5.bind(r1)(r6);
 1370152:             var _closure0_slot8 = r6;
 1370153:             r6 = r4[r9];
 1370154:             r6 = r5.bind(r1)(r6);
 1370155:             var _closure0_slot9 = r6;
 1370156:             r6 = r4[r10];
 1370157:             r9 = r5.bind(r1)(r6);
 1370158:             if(!r9) { _fun2922_ip = 324; continue _fun2922 }
 1370159: case 313:
 1370160:             r8 = r9.__esModule;
 1370161:             r6 = r9;
 1370162:             if(r8) { _fun2922_ip = 337; continue _fun2922 }
 1370163: case 324:
 1370164:             r8 = {'default': null};
 1370165:             r8[0] = r9;
 1370166:             r6 = r8;
 1370167: case 337:
 1370168:             var _closure0_slot10 = r6;
 1370169:             r6 = r4[r11];
 1370170:             r6 = r5.bind(r1)(r6);
 1370171:             var _closure0_slot11 = r6;
 1370172:             r6 = r4[r12];
 1370173:             r9 = r5.bind(r1)(r6);
 1370174:             if(!r9) { _fun2922_ip = 377; continue _fun2922 }
 1370175: case 366:
 1370176:             r8 = r9.__esModule;
 1370177:             r6 = r9;
 1370178:             if(r8) { _fun2922_ip = 390; continue _fun2922 }
 1370179: case 377:
 1370180:             r8 = {'default': null};
 1370181:             r8[0] = r9;
 1370182:             r6 = r8;
 1370183: case 390:
 1370184:             var _closure0_slot12 = r6;
 1370185:             r6 = r4[r13];
 1370186:             r6 = r5.bind(r1)(r6);
 1370187:             var _closure0_slot13 = r6;
 1370188:             r6 = r4[r14];
 1370189:             r9 = r5.bind(r1)(r6);
 1370190:             if(!r9) { _fun2922_ip = 430; continue _fun2922 }
 1370191: case 419:
 1370192:             r8 = r9.__esModule;
 1370193:             r6 = r9;
 1370194:             if(r8) { _fun2922_ip = 443; continue _fun2922 }
 1370195: case 430:
 1370196:             r8 = {'default': null};
 1370197:             r8[0] = r9;
 1370198:             r6 = r8;
 1370199: case 443:
 1370200:             var _closure0_slot14 = r6;
 1370201:             r6 = r4[r15];
 1370202:             r6 = r5.bind(r1)(r6);
 1370203:             var _closure0_slot15 = r6;
 1370204:             r6 = r4[r16];
 1370205:             r6 = r5.bind(r1)(r6);
 1370206:             var _closure0_slot16 = r6;
 1370207:             r4 = r4[r17];
 1370208:             r4 = r5.bind(r1)(r4);
 1370209:             var _closure0_slot17 = r4;
 1370210:             r0 = 8;
 1370211:             var _closure0_slot18 = r0;
 1370212:             r5 = r2.StyleSheet;
 1370213:             r4 = r5.create;
 1370214:             r2 = {'container': null, 'tabBar': null, 'tab': null, 'tabText': null, 'listContent': null, 'backupCard': null, 'backupInfo': null, 'backupName': null, 'backupSub': null, 'badgeRow': null, 'deviceBadge': null, 'badgeOtherDevice': null, 'badgeText': null, 'actionRow': null, 'emptyContainer': null, 'emptyText': null};
 1370215:             r6 = {'flex': 1, 'backgroundColor': null};
 1370216:             r8 = r7.default;
 1370217:             r8 = r8.white;
 1370218:             r6[1] = r8;
 1370219:             r2[0] = r6;
 1370220:             r6 = {'flexDirection': 'row', 'borderBottomWidth': 1, 'borderBottomColor': null};
 1370221:             r8 = r7.default;
 1370222:             r8 = r8.lightgrey5;
 1370223:             r6[2] = r8;
 1370224:             r2[1] = r6;
 1370225:             r6 = {'flex': 1, 'alignItems': 'center', 'paddingVertical': 14, 'borderBottomWidth': 2, 'borderBottomColor': 'transparent'};
 1370226:             r2[2] = r6;
 1370227:             r6 = {'fontSize': 15, 'color': null, 'fontFamily': null};
 1370228:             r8 = r7.default;
 1370229:             r8 = r8.grey3;
 1370230:             r6[1] = r8;
 1370231:             r8 = r7.default;
 1370232:             r8 = r8.regularFont;
 1370233:             r6[2] = r8;
 1370234:             r2[3] = r6;
 1370235:             r6 = {'paddingBottom': 40};
 1370236:             r2[4] = r6;
 1370237:             r6 = {'flexDirection': 'row', 'alignItems': 'center', 'paddingVertical': 10, 'paddingHorizontal': 20, 'borderBottomWidth': 1, 'borderBottomColor': null};
 1370238:             r8 = r7.default;
 1370239:             r8 = r8.lightgrey5;
 1370240:             r6[5] = r8;
 1370241:             r2[5] = r6;
 1370242:             r6 = {'flex': 1, 'marginLeft': 15, 'justifyContent': 'center'};
 1370243:             r2[6] = r6;
 1370244:             r6 = {'fontSize': 16, 'fontFamily': null};
 1370245:             r8 = r7.default;
 1370246:             r8 = r8.boldFont;
 1370247:             r6[1] = r8;
 1370248:             r2[7] = r6;
 1370249:             r6 = {'fontSize': 16, 'color': null, 'fontFamily': null, 'marginTop': 3};
 1370250:             r8 = r7.default;
 1370251:             r8 = r8.grey3;
 1370252:             r6[1] = r8;
 1370253:             r8 = r7.default;
 1370254:             r8 = r8.regularFont;
 1370255:             r6[2] = r8;
 1370256:             r2[8] = r6;
 1370257:             r6 = {'flexDirection': 'row', 'marginTop': 6};
 1370258:             r2[9] = r6;
 1370259:             r6 = {'borderRadius': 4, 'paddingHorizontal': 6, 'paddingVertical': 2};
 1370260:             r2[10] = r6;
 1370261:             r6 = {'backgroundColor': null};
 1370262:             r8 = r7.default;
 1370263:             r8 = r8.lightgrey5;
 1370264:             r6[0] = r8;
 1370265:             r2[11] = r6;
 1370266:             r6 = {'fontSize': 12, 'fontFamily': null};
 1370267:             r8 = r7.default;
 1370268:             r8 = r8.boldFont;
 1370269:             r6[1] = r8;
 1370270:             r2[12] = r6;
 1370271:             r6 = {'flexDirection': 'row', 'alignItems': 'center'};
 1370272:             r2[13] = r6;
 1370273:             r6 = {'alignItems': 'center', 'justifyContent': 'center', 'paddingVertical': 60};
 1370274:             r2[14] = r6;
 1370275:             r6 = {'fontSize': 15, 'color': null, 'fontFamily': null, 'marginTop': 10};
 1370276:             r8 = r7.default;
 1370277:             r8 = r8.grey3;
 1370278:             r6[1] = r8;
 1370279:             r7 = r7.default;
 1370280:             r7 = r7.regularFont;
 1370281:             r6[2] = r7;
 1370282:             r2[15] = r6;
 1370283:             r2 = r4.bind(r5)(r2);
 1370284:             var _closure0_slot20 = r2;
 1370285:             return r1;
 1370286:         }
 1370287:     };
 1370288:     r3 = r8.bind(r2)(r3, r7, r6);
 1370289:     r8 = r0.__d;
 1370290:     r7 = 2916;
 1370291:     r6 = [53, 295, 615, 2443, 1563, 1853, 2403, 1814, 230];
 1370292:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
 1370293:         _fun2923: for(var _fun2923_ip = 0; ; ) switch(_fun2923_ip) {
 1370294: case 0:
 1370295:             r8 = a1;
 1370296:             r9 = a5;
 1370297:             r6 = a6;
 1370298:             r5 = function(a0) { // Original name: addLogLineFn, environment: r3
 1370299:                 _fun20962: for(var _fun20962_ip = 0; ; ) switch(_fun20962_ip) {
 1370300: case 0:
 1370301:                     r6 = global;
 1370302:                     r3 = r6.Date;
 1370303:                     r1 = r3.now;
 1370304:                     r1 = r1.bind(r3)();
 1370305:                     r5 = _closure0_slot14;
 1370306:                     r4 = r5.unshift;
 1370307:                     r3 = {'time': null, 'text': null, 'id': null};
 1370308:                     r6 = r6.Date;
 1370309:                     r7 = Object.create(r6.prototype);
 1370310:                     r12 = r7;
 1370311:                     r6 = new r13[r6](r12);
 1370312:                     r9 = r6 instanceof Object ? r6 : r7;
 1370313:                     r8 = r9.toLocaleTimeString;
 1370314:                     r7 = {'minute': '2-digit', 'second': '2-digit'};
 1370315:                     r6 = new Array(0);
 1370316:                     r6 = r8.bind(r9)(r6, r7);
 1370317:                     r3[0] = r6;
 1370318:                     r6 = a0;
 1370319:                     r3[1] = r6;
 1370320:                     r6 = _closure0_slot16;
 1370321:                     r6 = parseFloat(r6);
 1370322:                     r7 = r6 + 1;
 1370323:                     _closure0_slot16 = r7;
 1370324:                     r3[2] = r6;
 1370325:                     r3 = r4.bind(r5)(r3);
 1370326:                     r3 = _closure0_slot14;
 1370327:                     r3 = r3.length;
 1370328:                     r0 = 30;
 1370329:                     if(!(r3 > r0)) { _fun20962_ip = 146; continue _fun20962 }
 1370330: case 133:
 1370331:                     r3 = _closure0_slot14;
 1370332:                     r2 = r3.pop;
 1370333:                     r2 = r2.bind(r3)();
 1370334: case 146:
 1370335:                     return r1;
 1370336:                 }
 1370337:             };
 1370338:             var _closure0_slot17 = r5;
 1370339:             r4 = function(a0) { // Original name: addAlertLineFn, environment: r3
 1370340:                 _fun20963: for(var _fun20963_ip = 0; ; ) switch(_fun20963_ip) {
 1370341: case 0:
 1370342:                     r5 = _closure0_slot15;
 1370343:                     r4 = r5.unshift;
 1370344:                     r3 = {'time': null, 'text': null, 'id': null};
 1370345:                     r6 = global;
 1370346:                     r6 = r6.Date;
 1370347:                     r7 = Object.create(r6.prototype);
 1370348:                     r12 = r7;
 1370349:                     r6 = new r13[r6](r12);
 1370350:                     r9 = r6 instanceof Object ? r6 : r7;
 1370351:                     r8 = r9.toLocaleTimeString;
 1370352:                     r7 = {'minute': '2-digit', 'second': '2-digit'};
 1370353:                     r6 = new Array(0);
 1370354:                     r6 = r8.bind(r9)(r6, r7);
 1370355:                     r3[0] = r6;
 1370356:                     r6 = a0;
 1370357:                     r3[1] = r6;
 1370358:                     r6 = _closure0_slot16;
 1370359:                     r6 = parseFloat(r6);
 1370360:                     r7 = r6 + 1;
 1370361:                     _closure0_slot16 = r7;
 1370362:                     r3[2] = r6;
 1370363:                     r3 = r4.bind(r5)(r3);
 1370364:                     r3 = _closure0_slot15;
 1370365:                     r3 = r3.length;
 1370366:                     r0 = 200;
 1370367:                     if(!(r3 > r0)) { _fun20963_ip = 131; continue _fun20963 }
 1370368: case 118:
 1370369:                     r3 = _closure0_slot15;
 1370370:                     r2 = r3.pop;
 1370371:                     r2 = r2.bind(r3)();
 1370372: case 131:
 1370373:                     r1 = undefined;
 1370374:                     return r1;
 1370375:                 }
 1370376:             };
 1370377:             var _closure0_slot18 = r4;
 1370378:             r2 = function(a0) { // Original name: ConsoleScreen, environment: r3
 1370379:                 _fun20965: for(var _fun20965_ip = 0; ; ) switch(_fun20965_ip) {
 1370380: case 0:
 1370381:                     r4 = a0;
 1370382:                     r6 = r4.navigation;
 1370383:                     var _closure1_slot0 = r6;
 1370384:                     r2 = undefined;
 1370385:                     var _closure1_slot1 = r2;
 1370386:                     var _closure1_slot2 = r2;
 1370387:                     var _closure1_slot3 = r2;
 1370388:                     r4 = _closure0_slot4;
 1370389:                     r5 = r4.useStore;
 1370390:                     r8 = r5.bind(r2)();
 1370391:                     r5 = r8;
 1370392:                     r7 = r5[Symbol.iterator];
 1370393:                     r5 = r7().next;
 1370394:                     r8 = r5().value;
 1370395:                     r5 = r7;
 1370396:                     r1 = r5 === r2;
 1370397:                     r5 = undefined;
 1370398:                     if(r1) { _fun20965_ip = 71; continue _fun20965 }
 1370399: case 68:
 1370400:                     r5 = r8;
 1370401: case 71:
 1370402:                     if(r1) { _fun20965_ip = 77; continue _fun20965 }
 1370403: case 74:
 1370404:                     r7.return();
 1370405: case 77:
 1370406:                     r7 = _closure0_slot0;
 1370407:                     r9 = r7.default;
 1370408:                     r8 = r9.useState;
 1370409:                     r0 = 0;
 1370410:                     r10 = r8.bind(r9)(r0);
 1370411:                     r9 = r10;
 1370412:                     r8 = r9[Symbol.iterator];
 1370413:                     r9 = r8().next;
 1370414:                     r10 = r9;
 1370415:                     r10 = r10().value;
 1370416:                     r13 = r8;
 1370417:                     r1 = r13 === r2;
 1370418:                     r20 = undefined;
 1370419:                     if(r1) { _fun20965_ip = 126; continue _fun20965 }
 1370420: case 123:
 1370421:                     r20 = r10;
 1370422: case 126:
 1370423:                     r19 = undefined;
 1370424:                     if(r1) { _fun20965_ip = 156; continue _fun20965 }
 1370425: case 131:
 1370426:                     r9 = r9().value;
 1370427:                     r10 = r8;
 1370428:                     r3 = r10 === r2;
 1370429:                     r19 = undefined;
 1370430:                     r1 = r3;
 1370431:                     if(r3) { _fun20965_ip = 156; continue _fun20965 }
 1370432: case 150:
 1370433:                     r19 = r9;
 1370434:                     r1 = r3;
 1370435: case 156:
 1370436:                     if(r1) { _fun20965_ip = 162; continue _fun20965 }
 1370437: case 159:
 1370438:                     r8.return();
 1370439: case 162:
 1370440:                     r10 = r7.default;
 1370441:                     r9 = r10.useState;
 1370442:                     r8 = new Array(0);
 1370443:                     r9 = r9.bind(r10)(r8);
 1370444:                     r10 = r9;
 1370445:                     r8 = r10[Symbol.iterator];
 1370446:                     r10 = r8().next;
 1370447:                     r9 = r10;
 1370448:                     r9 = r9().value;
 1370449:                     r13 = r8;
 1370450:                     r1 = r13 === r2;
 1370451:                     r15 = undefined;
 1370452:                     if(r1) { _fun20965_ip = 209; continue _fun20965 }
 1370453: case 206:
 1370454:                     r15 = r9;
 1370455: case 209:
 1370456:                     r9 = undefined;
 1370457:                     if(r1) { _fun20965_ip = 239; continue _fun20965 }
 1370458: case 214:
 1370459:                     r10 = r10().value;
 1370460:                     r13 = r8;
 1370461:                     r3 = r13 === r2;
 1370462:                     r9 = undefined;
 1370463:                     r1 = r3;
 1370464:                     if(r3) { _fun20965_ip = 239; continue _fun20965 }
 1370465: case 233:
 1370466:                     r9 = r10;
 1370467:                     r1 = r3;
 1370468: case 239:
 1370469:                     _closure1_slot1 = r9;
 1370470:                     if(r1) { _fun20965_ip = 249; continue _fun20965 }
 1370471: case 246:
 1370472:                     r8.return();
 1370473: case 249:
 1370474:                     r10 = r7.default;
 1370475:                     r9 = r10.useState;
 1370476:                     r8 = new Array(0);
 1370477:                     r9 = r9.bind(r10)(r8);
 1370478:                     r10 = r9;
 1370479:                     r8 = r10[Symbol.iterator];
 1370480:                     r10 = r8().next;
 1370481:                     r9 = r10;
 1370482:                     r9 = r9().value;
 1370483:                     r13 = r8;
 1370484:                     r1 = r13 === r2;
 1370485:                     r17 = undefined;
 1370486:                     if(r1) { _fun20965_ip = 296; continue _fun20965 }
 1370487: case 293:
 1370488:                     r17 = r9;
 1370489: case 296:
 1370490:                     r9 = undefined;
 1370491:                     if(r1) { _fun20965_ip = 326; continue _fun20965 }
 1370492: case 301:
 1370493:                     r10 = r10().value;
 1370494:                     r13 = r8;
 1370495:                     r3 = r13 === r2;
 1370496:                     r9 = undefined;
 1370497:                     r1 = r3;
 1370498:                     if(r3) { _fun20965_ip = 326; continue _fun20965 }
 1370499: case 320:
 1370500:                     r9 = r10;
 1370501:                     r1 = r3;
 1370502: case 326:
 1370503:                     _closure1_slot2 = r9;
 1370504:                     if(r1) { _fun20965_ip = 336; continue _fun20965 }
 1370505: case 333:
 1370506:                     r8.return();
 1370507: case 336:
 1370508:                     r8 = _closure0_slot6;
 1370509:                     r8 = r8.useHorizontalSafePadding;
 1370510:                     r9 = r8.bind(r2)();
 1370511:                     r10 = r7.default;
 1370512:                     r8 = r10.useEffect;
 1370513:                     r7 = new Array(1);
 1370514:                     r7[0] = r6;
 1370515:                     r6 = function() { // Environment: r12
 1370516:                         r4 = _closure1_slot0;
 1370517:                         r3 = r4.addListener;
 1370518:                         r2 = 'focus';
 1370519:                         r1 = function() { // Environment: r1
 1370520:                             r6 = _closure1_slot1;
 1370521:                             r9 = _closure0_slot14;
 1370522:                             r5 = new Array(0);
 1370523:                             r10 = r5;
 1370524:                             r8 = 0;
 1370525:                             r1 = arraySpread(r11, r10, r9);
 1370526:                             r2 = undefined;
 1370527:                             r5 = r6.bind(r2)(r5);
 1370528:                             r6 = _closure1_slot2;
 1370529:                             r9 = _closure0_slot15;
 1370530:                             r5 = new Array(0);
 1370531:                             r10 = r5;
 1370532:                             r0 = arraySpread(r11, r10, r9);
 1370533:                             r5 = r6.bind(r2)(r5);
 1370534:                             r5 = function(a0) { // Original name: addLogLine, environment: r3
 1370535:                                 _fun38014: for(var _fun38014_ip = 0; ; ) switch(_fun38014_ip) {
 1370536: case 0:
 1370537:                                     r7 = global;
 1370538:                                     r4 = r7.Date;
 1370539:                                     r3 = r4.now;
 1370540:                                     r4 = r3.bind(r4)();
 1370541:                                     r6 = _closure0_slot14;
 1370542:                                     r5 = r6.unshift;
 1370543:                                     r3 = {'time': null, 'text': null, 'id': null};
 1370544:                                     r7 = r7.Date;
 1370545:                                     r8 = Object.create(r7.prototype);
 1370546:                                     r14 = r8;
 1370547:                                     r7 = new r15[r7](r14);
 1370548:                                     r10 = r7 instanceof Object ? r7 : r8;
 1370549:                                     r9 = r10.toLocaleTimeString;
 1370550:                                     r8 = {'minute': '2-digit', 'second': '2-digit'};
 1370551:                                     r7 = new Array(0);
 1370552:                                     r7 = r9.bind(r10)(r7, r8);
 1370553:                                     r3[0] = r7;
 1370554:                                     r7 = a0;
 1370555:                                     r3[1] = r7;
 1370556:                                     r7 = _closure0_slot16;
 1370557:                                     r7 = parseFloat(r7);
 1370558:                                     r8 = r7 + 1;
 1370559:                                     _closure0_slot16 = r8;
 1370560:                                     r3[2] = r7;
 1370561:                                     r3 = r5.bind(r6)(r3);
 1370562:                                     r3 = _closure0_slot14;
 1370563:                                     r3 = r3.length;
 1370564:                                     r0 = 30;
 1370565:                                     if(!(r3 > r0)) { _fun38014_ip = 146; continue _fun38014 }
 1370566: case 133:
 1370567:                                     r5 = _closure0_slot14;
 1370568:                                     r3 = r5.pop;
 1370569:                                     r3 = r3.bind(r5)();
 1370570: case 146:
 1370571:                                     r3 = _closure0_slot13;
 1370572:                                     if(!(!(r4 < r3))) { _fun38014_ip = 201; continue _fun38014 }
 1370573: case 154:
 1370574:                                     r0 = 600;
 1370575:                                     r4 = r4 + r0;
 1370576:                                     _closure0_slot13 = r4;
 1370577:                                     r3 = _closure1_slot1;
 1370578:                                     r12 = _closure0_slot14;
 1370579:                                     r2 = new Array(0);
 1370580:                                     r11 = 0;
 1370581:                                     r13 = r2;
 1370582:                                     r0 = arraySpread(r14, r13, r12);
 1370583:                                     r1 = undefined;
 1370584:                                     r2 = r3.bind(r1)(r2);
 1370585:                                     return r1;
 1370586: case 201:
 1370587:                                     r1 = undefined;
 1370588:                                     return r1;
 1370589:                                 }
 1370590:                             };
 1370591:                             _closure0_slot11 = r5;
 1370592:                             r3 = function(a0) { // Original name: addAlertLine, environment: r3
 1370593:                                 _fun38015: for(var _fun38015_ip = 0; ; ) switch(_fun38015_ip) {
 1370594: case 0:
 1370595:                                     r5 = _closure0_slot15;
 1370596:                                     r4 = r5.unshift;
 1370597:                                     r3 = {'time': null, 'text': null, 'id': null};
 1370598:                                     r6 = global;
 1370599:                                     r6 = r6.Date;
 1370600:                                     r7 = Object.create(r6.prototype);
 1370601:                                     r13 = r7;
 1370602:                                     r6 = new r14[r6](r13);
 1370603:                                     r9 = r6 instanceof Object ? r6 : r7;
 1370604:                                     r8 = r9.toLocaleTimeString;
 1370605:                                     r7 = {'minute': '2-digit', 'second': '2-digit'};
 1370606:                                     r6 = new Array(0);
 1370607:                                     r6 = r8.bind(r9)(r6, r7);
 1370608:                                     r3[0] = r6;
 1370609:                                     r6 = a0;
 1370610:                                     r3[1] = r6;
 1370611:                                     r6 = _closure0_slot16;
 1370612:                                     r6 = parseFloat(r6);
 1370613:                                     r7 = r6 + 1;
 1370614:                                     _closure0_slot16 = r7;
 1370615:                                     r3[2] = r6;
 1370616:                                     r3 = r4.bind(r5)(r3);
 1370617:                                     r3 = _closure0_slot15;
 1370618:                                     r3 = r3.length;
 1370619:                                     r0 = 200;
 1370620:                                     if(!(r3 > r0)) { _fun38015_ip = 131; continue _fun38015 }
 1370621: case 118:
 1370622:                                     r4 = _closure0_slot15;
 1370623:                                     r3 = r4.pop;
 1370624:                                     r3 = r3.bind(r4)();
 1370625: case 131:
 1370626:                                     r3 = _closure1_slot2;
 1370627:                                     r11 = _closure0_slot15;
 1370628:                                     r2 = new Array(0);
 1370629:                                     r10 = 0;
 1370630:                                     r12 = r2;
 1370631:                                     r0 = arraySpread(r13, r12, r11);
 1370632:                                     r1 = undefined;
 1370633:                                     r2 = r3.bind(r1)(r2);
 1370634:                                     return r1;
 1370635:                                 }
 1370636:                             };
 1370637:                             _closure0_slot12 = r3;
 1370638:                             return r2;
 1370639:                         };
 1370640:                         r1 = r3.bind(r4)(r2, r1);
 1370641:                         var _closure2_slot0 = r1;
 1370642:                         r3 = r4.addListener;
 1370643:                         r2 = 'blur';
 1370644:                         r1 = function() { // Environment: r1
 1370645:                             r1 = _closure0_slot17;
 1370646:                             _closure0_slot11 = r1;
 1370647:                             r1 = _closure0_slot18;
 1370648:                             _closure0_slot12 = r1;
 1370649:                             r0 = undefined;
 1370650:                             return r0;
 1370651:                         };
 1370652:                         r1 = r3.bind(r4)(r2, r1);
 1370653:                         var _closure2_slot1 = r1;
 1370654:                         r0 = function() { // Environment: r0
 1370655:                             r2 = _closure2_slot0;
 1370656:                             r0 = undefined;
 1370657:                             r2 = r2.bind(r0)();
 1370658:                             r1 = _closure2_slot1;
 1370659:                             r1 = r1.bind(r0)();
 1370660:                             return r0;
 1370661:                         };
 1370662:                         return r0;
 1370663:                     };
 1370664:                     r6 = r8.bind(r10)(r6, r7);
 1370665:                     r4 = r4.getAccentColor;
 1370666:                     r16 = r4.bind(r2)(r5);
 1370667:                     r0 = 1;
 1370668:                     r1 = r20 === r0;
 1370669:                     _closure1_slot3 = r1;
 1370670:                     r14 = _closure0_slot8;
 1370671:                     r6 = r14.jsxs;
 1370672:                     r8 = _closure0_slot1;
 1370673:                     r5 = r8.View;
 1370674:                     r4 = {'style': null, 'children': null};
 1370675:                     r7 = {'backgroundColor': null, 'flex': 1};
 1370676:                     r10 = _closure0_slot2;
 1370677:                     r10 = r10.default;
 1370678:                     r10 = r10.white;
 1370679:                     r7[0] = r10;
 1370680:                     r24 = r7;
 1370681:                     r23 = r9;
 1370682:                     r9 = copyDataProperties(r25, r24);
 1370683:                     r4[0] = r7;
 1370684:                     r10 = r14.jsx;
 1370685:                     r13 = _closure0_slot5;
 1370686:                     r9 = r13.SectionHeader;
 1370687:                     r7 = {'title': 'Rules Console', 'icon': 'terminal', 'accentColor': null};
 1370688:                     r7[2] = r16;
 1370689:                     r9 = r10.bind(r2)(r9, r7);
 1370690:                     r7 = new Array(6);
 1370691:                     r7[0] = r9;
 1370692:                     r18 = r14.jsx;
 1370693:                     r10 = r8.Text;
 1370694:                     r9 = {'style': null, 'children': null};
 1370695:                     r21 = {};
 1370696:                     r23 = _closure0_slot9;
 1370697:                     r24 = r21;
 1370698:                     r22 = copyDataProperties(r25, r24);
 1370699:                     r0 = 10;
 1370700:                     r21['marginBottom'] = r0;
 1370701:                     r9[0] = r21;
 1370702:                     r21 = 'You will see a log line whenever conditions are met and actions actions are taken by the rule engine. This is useful for debugging rules.';
 1370703:                     if(!r1) { _fun20965_ip = 563; continue _fun20965 }
 1370704: case 559:
 1370705:                     r21 = 'Every notification sent by the rule engine during this recording, newest first. Scroll back to re-read one you missed.';
 1370706: case 563:
 1370707:                     r9[1] = r21;
 1370708:                     r9 = r18.bind(r2)(r10, r9);
 1370709:                     r7[1] = r9;
 1370710:                     r18 = r14.jsx;
 1370711:                     r10 = r13.LinkItem;
 1370712:                     r9 = {'title': 'Help & Tips', 'icon': 'info-circle', 'onPress': null};
 1370713:                     r21 = function() { // Original name: onPress, environment: r12
 1370714:                         r2 = _closure1_slot0;
 1370715:                         r1 = r2.navigate;
 1370716:                         r0 = 'Rules Help';
 1370717:                         r0 = r1.bind(r2)(r0);
 1370718:                         return r0;
 1370719:                     };
 1370720:                     r9[2] = r21;
 1370721:                     r9 = r18.bind(r2)(r10, r9);
 1370722:                     r7[2] = r9;
 1370723:                     r18 = r14.jsx;
 1370724:                     r9 = _closure0_slot7;
 1370725:                     r10 = r9.Divider;
 1370726:                     r9 = {'style': null};
 1370727:                     r21 = {'marginVertical': 0, 'marginTop': 5};
 1370728:                     r9[0] = r21;
 1370729:                     r9 = r18.bind(r2)(r10, r9);
 1370730:                     r7[3] = r9;
 1370731:                     r18 = r14.jsx;
 1370732:                     r9 = _closure0_slot3;
 1370733:                     r10 = r9.ScrollableSegmentedControl;
 1370734:                     r9 = {'values': null, 'selectedIndex': null, 'onChange': null, 'accentColor': null, 'style': null};
 1370735:                     r21 = _closure0_slot19;
 1370736:                     r9[0] = r21;
 1370737:                     r9[1] = r20;
 1370738:                     r9[2] = r19;
 1370739:                     r9[3] = r16;
 1370740:                     r19 = {'width': '90%', 'marginTop': 15, 'alignSelf': 'center'};
 1370741:                     r9[4] = r19;
 1370742:                     r9 = r18.bind(r2)(r10, r9);
 1370743:                     r7[4] = r9;
 1370744:                     r10 = r14.jsx;
 1370745:                     r9 = r8.FlatList;
 1370746:                     r8 = {'style': null, 'data': null, 'ListEmptyComponent': null, 'keyExtractor': null, 'renderItem': null, 'ListFooterComponent': null};
 1370747:                     r18 = {'flex': 1, 'paddingTop': 10};
 1370748:                     r8[0] = r18;
 1370749:                     if(!r1) { _fun20965_ip = 764; continue _fun20965 }
 1370750: case 761:
 1370751:                     r15 = r17;
 1370752: case 764:
 1370753:                     r8[1] = r15;
 1370754:                     r15 = r14.jsx;
 1370755:                     r14 = r13.ZeroState;
 1370756:                     r17 = 'rocket';
 1370757:                     if(!r1) { _fun20965_ip = 790; continue _fun20965 }
 1370758: case 786:
 1370759:                     r17 = 'notifications';
 1370760: case 790:
 1370761:                     r13 = {'iconName': null, 'title': null, 'subtitle': null, 'accentColor': null, 'additionalStyles': null};
 1370762:                     r13[0] = r17;
 1370763:                     r17 = 'No Rules Triggered';
 1370764:                     if(!r1) { _fun20965_ip = 811; continue _fun20965 }
 1370765: case 807:
 1370766:                     r17 = 'No Notifications Yet';
 1370767: case 811:
 1370768:                     r13[1] = r17;
 1370769:                     r17 = 'When rules are successfully triggered, you will see a log line here. Rules are evaluated on every new data point, and at least once every minute.';
 1370770:                     if(!r1) { _fun20965_ip = 826; continue _fun20965 }
 1370771: case 822:
 1370772:                     r17 = 'Add a notification action to a rule, and every notification it sends will be listed here for the rest of the recording.';
 1370773: case 826:
 1370774:                     r13[2] = r17;
 1370775:                     r13[3] = r16;
 1370776:                     r16 = {'marginTop': 60};
 1370777:                     r13[4] = r16;
 1370778:                     r13 = r15.bind(r2)(r14, r13);
 1370779:                     r8[2] = r13;
 1370780:                     r13 = function(a0) { // Original name: keyExtractor
 1370781:                         r1 = global;
 1370782:                         r2 = r1.String;
 1370783:                         r1 = a0;
 1370784:                         r1 = r1.id;
 1370785:                         r0 = undefined;
 1370786:                         r1 = r2.bind(r0)(r1);
 1370787:                         return r1;
 1370788:                     };
 1370789:                     r8[3] = r13;
 1370790:                     r12 = function(a0) { // Original name: renderItem, environment: r12
 1370791:                         r1 = a0;
 1370792:                         r4 = r1.item;
 1370793:                         r2 = _closure0_slot8;
 1370794:                         r3 = r2.jsx;
 1370795:                         r2 = _closure0_slot21;
 1370796:                         r1 = {'time': null, 'text': null, 'alert': null};
 1370797:                         r5 = r4.time;
 1370798:                         r1[0] = r5;
 1370799:                         r4 = r4.text;
 1370800:                         r1[1] = r4;
 1370801:                         r0 = _closure1_slot3;
 1370802:                         r1[2] = r0;
 1370803:                         r0 = undefined;
 1370804:                         r1 = r3.bind(r0)(r2, r1);
 1370805:                         return r1;
 1370806:                     };
 1370807:                     r8[4] = r12;
 1370808:                     r11 = function() { // Original name: ListFooterComponent, environment: r11
 1370809:                         r1 = _closure0_slot8;
 1370810:                         r3 = r1.jsx;
 1370811:                         r1 = _closure0_slot1;
 1370812:                         r2 = r1.Text;
 1370813:                         r1 = {'style': null, 'children': 'All logs in local time.'};
 1370814:                         r4 = {'fontSize': 15, 'textAlign': 'center', 'color': null, 'paddingTop': 20, 'paddingBottom': 50, 'fontFamily': null};
 1370815:                         r5 = _closure0_slot2;
 1370816:                         r6 = r5.default;
 1370817:                         r6 = r6.lightgrey1;
 1370818:                         r4[2] = r6;
 1370819:                         r5 = r5.default;
 1370820:                         r5 = r5.regularFont;
 1370821:                         r4[5] = r5;
 1370822:                         r1[0] = r4;
 1370823:                         r0 = undefined;
 1370824:                         r1 = r3.bind(r0)(r2, r1);
 1370825:                         return r1;
 1370826:                     };
 1370827:                     r8[5] = r11;
 1370828:                     r8 = r10.bind(r2)(r9, r8);
 1370829:                     r7[5] = r8;
 1370830:                     r4[1] = r7;
 1370831:                     r4 = r6.bind(r2)(r5, r4);
 1370832:                     return r4;
 1370833:                 }
 1370834:             };
 1370835:             var _closure0_slot20 = r2;
 1370836:             r2 = function(a0) { // Original name: LogEntry, environment: r3
 1370837:                 _fun20966: for(var _fun20966_ip = 0; ; ) switch(_fun20966_ip) {
 1370838: case 0:
 1370839:                     r2 = a0;
 1370840:                     r14 = r2.time;
 1370841:                     r9 = r2.text;
 1370842:                     r6 = r2.alert;
 1370843:                     r8 = _closure0_slot8;
 1370844:                     r4 = r8.jsxs;
 1370845:                     r7 = _closure0_slot1;
 1370846:                     r3 = r7.View;
 1370847:                     r2 = {'style': null, 'children': null};
 1370848:                     r5 = {'flexDirection': 'row', 'paddingHorizontal': 20, 'paddingVertical': 5, 'flex': 1, 'alignItems': 'flex-start'};
 1370849:                     r2[0] = r5;
 1370850:                     r13 = r8.jsx;
 1370851:                     r10 = r7.Text;
 1370852:                     r5 = {'style': null, 'children': null};
 1370853:                     r15 = {};
 1370854:                     r11 = _closure0_slot10;
 1370855:                     r18 = r15;
 1370856:                     r17 = r11;
 1370857:                     r16 = copyDataProperties(r19, r18);
 1370858:                     r12 = _closure0_slot2;
 1370859:                     r16 = r12.default;
 1370860:                     r16 = r16.grey3;
 1370861:                     r15['color'] = r16;
 1370862:                     r5[0] = r15;
 1370863:                     r5[1] = r14;
 1370864:                     r1 = undefined;
 1370865:                     r10 = r13.bind(r1)(r10, r5);
 1370866:                     r5 = new Array(2);
 1370867:                     r5[0] = r10;
 1370868:                     r8 = r8.jsx;
 1370869:                     r7 = r7.Text;
 1370870:                     r10 = {};
 1370871:                     r18 = r10;
 1370872:                     r17 = r11;
 1370873:                     r11 = copyDataProperties(r19, r18);
 1370874:                     r0 = 10;
 1370875:                     r10['paddingLeft'] = r0;
 1370876:                     r0 = 1;
 1370877:                     r10['flex'] = r0;
 1370878:                     if(r6) { _fun20966_ip = 183; continue _fun20966 }
 1370879: case 179:
 1370880:                     r11 = {};
 1370881:                     _fun20966_ip = 221; continue _fun20966;
 1370882: case 183:
 1370883:                     r6 = {'fontFamily': null, 'color': null};
 1370884:                     r13 = r12.default;
 1370885:                     r13 = r13.regularFont;
 1370886:                     r6[0] = r13;
 1370887:                     r12 = r12.default;
 1370888:                     r12 = r12.darkGrey3;
 1370889:                     r6[1] = r12;
 1370890:                     r11 = r6;
 1370891: case 221:
 1370892:                     r6 = {'style': null, 'children': null};
 1370893:                     r18 = r10;
 1370894:                     r17 = r11;
 1370895:                     r11 = copyDataProperties(r19, r18);
 1370896:                     r6[0] = r10;
 1370897:                     r6[1] = r9;
 1370898:                     r6 = r8.bind(r1)(r7, r6);
 1370899:                     r5[1] = r6;
 1370900:                     r2[1] = r5;
 1370901:                     r2 = r4.bind(r1)(r3, r2);
 1370902:                     return r2;
 1370903:                 }
 1370904:             };
 1370905:             var _closure0_slot21 = r2;
 1370906:             r2 = global;
 1370907:             r12 = r2.Object;
 1370908:             r11 = r12.defineProperty;
 1370909:             r10 = '__esModule';
 1370910:             r7 = {'value': true};
 1370911:             r7 = r11.bind(r12)(r9, r10, r7);
 1370912:             r12 = r2.Object;
 1370913:             r11 = r12.defineProperty;
 1370914:             r10 = {'enumerable': true, 'get': null};
 1370915:             r7 = function() { // Original name: get, environment: r3
 1370916:                 r0 = _closure0_slot20;
 1370917:                 return r0;
 1370918:             };
 1370919:             r10[1] = r7;
 1370920:             r7 = 'default';
 1370921:             r7 = r11.bind(r12)(r9, r7, r10);
 1370922:             r12 = r2.Object;
 1370923:             r11 = r12.defineProperty;
 1370924:             r10 = {'enumerable': true, 'get': null};
 1370925:             r7 = function() { // Original name: get, environment: r3
 1370926:                 r0 = _closure0_slot11;
 1370927:                 return r0;
 1370928:             };
 1370929:             r10[1] = r7;
 1370930:             r7 = 'addLogLine';
 1370931:             r7 = r11.bind(r12)(r9, r7, r10);
 1370932:             r12 = r2.Object;
 1370933:             r11 = r12.defineProperty;
 1370934:             r10 = {'enumerable': true, 'get': null};
 1370935:             r7 = function() { // Original name: get, environment: r3
 1370936:                 r0 = _closure0_slot12;
 1370937:                 return r0;
 1370938:             };
 1370939:             r10[1] = r7;
 1370940:             r7 = 'addAlertLine';
 1370941:             r7 = r11.bind(r12)(r9, r7, r10);
 1370942:             r7 = function() { // Original name: clearLogLines, environment: r3
 1370943:                 r2 = new Array(0);
 1370944:                 _closure0_slot14 = r2;
 1370945:                 r2 = new Array(0);
 1370946:                 _closure0_slot15 = r2;
 1370947:                 r0 = 0;
 1370948:                 _closure0_slot16 = r0;
 1370949:                 r2 = global;
 1370950:                 r4 = r2.Date;
 1370951:                 r2 = r4.now;
 1370952:                 r2 = r2.bind(r4)();
 1370953:                 _closure0_slot13 = r2;
 1370954:                 r2 = _closure0_slot17;
 1370955:                 _closure0_slot11 = r2;
 1370956:                 r2 = _closure0_slot18;
 1370957:                 _closure0_slot12 = r2;
 1370958:                 r1 = undefined;
 1370959:                 return r1;
 1370960:             };
 1370961:             r9['clearLogLines'] = r7;
 1370962:             r7 = r6[r0];
 1370963:             r1 = undefined;
 1370964:             r10 = r8.bind(r1)(r7);
 1370965:             if(!r10) { _fun2923_ip = 225; continue _fun2923 }
 1370966: case 214:
 1370967:             r9 = r10.__esModule;
 1370968:             r7 = r10;
 1370969:             if(r9) { _fun2923_ip = 238; continue _fun2923 }
 1370970: case 225:
 1370971:             r9 = {'default': null};
 1370972:             r9[0] = r10;
 1370973:             r7 = r9;
 1370974: case 238:
 1370975:             var _closure0_slot0 = r7;
 1370976:             r7 = r6[r1];
 1370977:             r7 = r8.bind(r1)(r7);
 1370978:             var _closure0_slot1 = r7;
 1370979:             r7 = r6[r2];
 1370980:             r10 = r8.bind(r1)(r7);
 1370981:             if(!r10) { _fun2923_ip = 278; continue _fun2923 }
 1370982: case 267:
 1370983:             r9 = r10.__esModule;
 1370984:             r7 = r10;
 1370985:             if(r9) { _fun2923_ip = 291; continue _fun2923 }
 1370986: case 278:
 1370987:             r9 = {'default': null};
 1370988:             r9[0] = r10;
 1370989:             r7 = r9;
 1370990: case 291:
 1370991:             var _closure0_slot2 = r7;
 1370992:             r9 = r6[r3];
 1370993:             r9 = r8.bind(r1)(r9);
 1370994:             var _closure0_slot3 = r9;
 1370995:             r9 = r6[r4];
 1370996:             r9 = r8.bind(r1)(r9);
 1370997:             var _closure0_slot4 = r9;
 1370998:             r9 = r6[r5];
 1370999:             r9 = r8.bind(r1)(r9);
 1371000:             var _closure0_slot5 = r9;
 1371001:             r9 = r6[r6];
 1371002:             r9 = r8.bind(r1)(r9);
 1371003:             var _closure0_slot6 = r9;
 1371004:             r9 = r6[r7];
 1371005:             r9 = r8.bind(r1)(r9);
 1371006:             var _closure0_slot7 = r9;
 1371007:             r6 = r6[r8];
 1371008:             r6 = r8.bind(r1)(r6);
 1371009:             var _closure0_slot8 = r6;
 1371010:             r6 = {'marginHorizontal': 20, 'fontSize': 15, 'color': null, 'fontFamily': null, 'lineHeight': 20};
 1371011:             r8 = r7.default;
 1371012:             r8 = r8.grey3;
 1371013:             r6[2] = r8;
 1371014:             r8 = r7.default;
 1371015:             r8 = r8.regularFont;
 1371016:             r6[3] = r8;
 1371017:             var _closure0_slot9 = r6;
 1371018:             r6 = {'fontSize': 15, 'color': null, 'fontFamily': 'monospace'};
 1371019:             r7 = r7.default;
 1371020:             r7 = r7.darkGrey5;
 1371021:             r6[1] = r7;
 1371022:             var _closure0_slot10 = r6;
 1371023:             var _closure0_slot11 = r5;
 1371024:             var _closure0_slot12 = r4;
 1371025:             r4 = r2.Date;
 1371026:             r2 = r4.now;
 1371027:             r2 = r2.bind(r4)();
 1371028:             var _closure0_slot13 = r2;
 1371029:             r2 = new Array(0);
 1371030:             var _closure0_slot14 = r2;
 1371031:             r2 = new Array(0);
 1371032:             var _closure0_slot15 = r2;
 1371033:             r0 = 0;
 1371034:             var _closure0_slot16 = r0;
 1371035:             r2 = ['Logs', 'Notifications'];
 1371036:             var _closure0_slot19 = r2;
 1371037:             return r1;
 1371038:         }
 1371039:     };
 1371040:     r3 = r8.bind(r2)(r3, r7, r6);
 1371041:     r8 = r0.__d;
 1371042:     r7 = 2917;
 1371043:     r6 = [1854, 1815, 53, 295, 2918, 615, 1319, 1563, 2508, 1717, 1853, 1814, 2503, 2403, 230];
 1371044:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
 1371045:         _fun2924: for(var _fun2924_ip = 0; ; ) switch(_fun2924_ip) {
 1371046: case 0:
 1371047:             r4 = a1;
 1371048:             r9 = a5;
 1371049:             r3 = a6;
 1371050:             r1 = function(a0) { // Original name: DuplicationInfo, environment: r2
 1371051:                 _fun20970: for(var _fun20970_ip = 0; ; ) switch(_fun20970_ip) {
 1371052: case 0:
 1371053:                     r3 = a0;
 1371054:                     r15 = r3.storyToDuplicate;
 1371055:                     r18 = r3.title;
 1371056:                     r12 = _closure0_slot14;
 1371057:                     r5 = r12.jsxs;
 1371058:                     r11 = _closure0_slot3;
 1371059:                     r4 = r11.View;
 1371060:                     r3 = {'flexDirection': 'row', 'style': null, 'alignItems': 'center', 'children': null};
 1371061:                     r6 = {'marginTop': 10, 'borderColor': null, 'borderWidth': 2, 'borderRadius': 5, 'padding': 10, 'backgroundColor': null};
 1371062:                     r16 = _closure0_slot5;
 1371063:                     r7 = r16.default;
 1371064:                     r7 = r7.grey5;
 1371065:                     r6[1] = r7;
 1371066:                     r7 = r16.default;
 1371067:                     r7 = r7.grey5;
 1371068:                     r6[5] = r7;
 1371069:                     r3[1] = r6;
 1371070:                     r8 = r12.jsx;
 1371071:                     r6 = _closure0_slot0;
 1371072:                     r7 = r6.default;
 1371073:                     r6 = {'name': 'clone', 'size': 35, 'color': null, 'style': null};
 1371074:                     r9 = r16.default;
 1371075:                     r9 = r9.white;
 1371076:                     r6[2] = r9;
 1371077:                     r9 = {'marginRight': 10};
 1371078:                     r6[3] = r9;
 1371079:                     r1 = undefined;
 1371080:                     r7 = r8.bind(r1)(r7, r6);
 1371081:                     r6 = new Array(2);
 1371082:                     r6[0] = r7;
 1371083:                     r9 = r12.jsxs;
 1371084:                     r8 = r11.View;
 1371085:                     r7 = {'style': null, 'children': null};
 1371086:                     r10 = {'flex': 1};
 1371087:                     r7[0] = r10;
 1371088:                     r14 = r12.jsx;
 1371089:                     r13 = r11.Text;
 1371090:                     r10 = {'style': null, 'children': null};
 1371091:                     r19 = {};
 1371092:                     r17 = _closure0_slot19;
 1371093:                     r21 = r17.bodyText;
 1371094:                     r22 = r19;
 1371095:                     r20 = copyDataProperties(r23, r22);
 1371096:                     r0 = 5;
 1371097:                     r19['marginBottom'] = r0;
 1371098:                     r20 = r16.default;
 1371099:                     r20 = r20.white;
 1371100:                     r19['color'] = r20;
 1371101:                     r10[0] = r19;
 1371102:                     r10[1] = r18;
 1371103:                     r13 = r14.bind(r1)(r13, r10);
 1371104:                     r10 = new Array(2);
 1371105:                     r10[0] = r13;
 1371106:                     r13 = r12.jsx;
 1371107:                     r12 = r11.Text;
 1371108:                     r11 = {'style': null, 'children': null};
 1371109:                     r14 = {};
 1371110:                     r21 = r17.subtitle;
 1371111:                     r22 = r14;
 1371112:                     r17 = copyDataProperties(r23, r22);
 1371113:                     r16 = r16.default;
 1371114:                     r16 = r16.white;
 1371115:                     r14['color'] = r16;
 1371116:                     r11[0] = r14;
 1371117:                     r14 = r15.data;
 1371118:                     r2 = null;
 1371119:                     if(!(r14 != r2)) { _fun20970_ip = 338; continue _fun20970 }
 1371120: case 326:
 1371121:                     r14 = r15.data;
 1371122:                     r14 = r14.title;
 1371123:                     _fun20970_ip = 343; continue _fun20970;
 1371124: case 338:
 1371125:                     r14 = r15.title;
 1371126: case 343:
 1371127:                     r11[1] = r14;
 1371128:                     r11 = r13.bind(r1)(r12, r11);
 1371129:                     r10[1] = r11;
 1371130:                     r7[1] = r10;
 1371131:                     r7 = r9.bind(r1)(r8, r7);
 1371132:                     r6[1] = r7;
 1371133:                     r3[3] = r6;
 1371134:                     r3 = r5.bind(r1)(r4, r3);
 1371135:                     return r3;
 1371136:                 }
 1371137:             };
 1371138:             var _closure0_slot15 = r1;
 1371139:             r1 = function(a0) { // Original name: RenderSection, environment: r2
 1371140:                 _fun20971: for(var _fun20971_ip = 0; ; ) switch(_fun20971_ip) {
 1371141: case 0:
 1371142:                     r3 = a0;
 1371143:                     r4 = r3.navigation;
 1371144:                     r4 = r3.sectionName;
 1371145:                     r5 = r3.recordings;
 1371146:                     r21 = r3.accentColor;
 1371147:                     r23 = r3.title;
 1371148:                     var _closure1_slot0 = r23;
 1371149:                     r22 = r3.setTitle;
 1371150:                     var _closure1_slot1 = r22;
 1371151:                     r20 = r3.description;
 1371152:                     var _closure1_slot2 = r20;
 1371153:                     r19 = r3.setDescription;
 1371154:                     var _closure1_slot3 = r19;
 1371155:                     r12 = r3.emoji;
 1371156:                     r13 = r3.setEmoji;
 1371157:                     r5 = r3.selectedRecordingId;
 1371158:                     r5 = r3.setSelectedRecordingId;
 1371159:                     r15 = r3.templateCode;
 1371160:                     var _closure1_slot4 = r15;
 1371161:                     r5 = r3.setTemplateCode;
 1371162:                     var _closure1_slot5 = r5;
 1371163:                     r11 = r3.storyToDuplicate;
 1371164:                     r3 = r3.setStoryToDuplicate;
 1371165:                     var _closure1_slot6 = r3;
 1371166:                     r3 = 'whatAreStories';
 1371167:                     if(!(r4 !== r3)) { _fun20971_ip = 1501; continue _fun20971 }
 1371168: case 140:
 1371169:                     r3 = 'template';
 1371170:                     if(!(r4 !== r3)) { _fun20971_ip = 1388; continue _fun20971 }
 1371171: case 151:
 1371172:                     r3 = 'duplicate';
 1371173:                     if(!(r4 !== r3)) { _fun20971_ip = 935; continue _fun20971 }
 1371174: case 162:
 1371175:                     r3 = 'overview';
 1371176:                     if(!(r4 !== r3)) { _fun20971_ip = 445; continue _fun20971 }
 1371177: case 173:
 1371178:                     r3 = 'goodToKnow';
 1371179:                     if(!(r4 !== r3)) { _fun20971_ip = 185; continue _fun20971 }
 1371180: case 181:
 1371181:                     r1 = undefined;
 1371182:                     return r1;
 1371183: case 185:
 1371184:                     r3 = _closure0_slot14;
 1371185:                     r5 = r3.jsx;
 1371186:                     r3 = _closure0_slot3;
 1371187:                     r4 = r3.View;
 1371188:                     r3 = {'style': null, 'children': null};
 1371189:                     r6 = {'marginHorizontal': 20, 'marginBottom': 10};
 1371190:                     r3[0] = r6;
 1371191:                     r6 = {'icon': 'play-circle', 'text': null};
 1371192:                     r7 = _closure0_slot6;
 1371193:                     r14 = r7.i18n;
 1371194:                     r10 = r14.t;
 1371195:                     r8 = 'createStory.tipManaged';
 1371196:                     r8 = r10.bind(r14)(r8);
 1371197:                     r6[1] = r8;
 1371198:                     r8 = new Array(5);
 1371199:                     r8[0] = r6;
 1371200:                     r6 = {'icon': 'phone-portrait', 'text': null};
 1371201:                     r16 = r7.i18n;
 1371202:                     r14 = r16.t;
 1371203:                     r10 = 'createStory.tipDesktop';
 1371204:                     r10 = r14.bind(r16)(r10);
 1371205:                     r6[1] = r10;
 1371206:                     r8[1] = r6;
 1371207:                     r6 = {'icon': 'warning', 'text': null};
 1371208:                     r16 = r7.i18n;
 1371209:                     r14 = r16.t;
 1371210:                     r10 = 'createStory.tipLink';
 1371211:                     r10 = r14.bind(r16)(r10);
 1371212:                     r6[1] = r10;
 1371213:                     r8[2] = r6;
 1371214:                     r6 = {'icon': 'lock-closed', 'text': null};
 1371215:                     r16 = r7.i18n;
 1371216:                     r14 = r16.t;
 1371217:                     r10 = 'createStory.tipLock';
 1371218:                     r10 = r14.bind(r16)(r10);
 1371219:                     r6[1] = r10;
 1371220:                     r8[3] = r6;
 1371221:                     r6 = {'icon': 'copy', 'text': null};
 1371222:                     r14 = r7.i18n;
 1371223:                     r10 = r14.t;
 1371224:                     r7 = 'createStory.tipTemplate';
 1371225:                     r7 = r10.bind(r14)(r7);
 1371226:                     r6[1] = r7;
 1371227:                     r8[4] = r6;
 1371228:                     r7 = r8.map;
 1371229:                     r6 = function(a0, a1) { // Environment: r9
 1371230:                         r8 = a0;
 1371231:                         r6 = _closure0_slot14;
 1371232:                         r4 = r6.jsxs;
 1371233:                         r5 = _closure0_slot3;
 1371234:                         r3 = r5.View;
 1371235:                         r2 = {'style': null, 'children': null};
 1371236:                         r1 = {'flexDirection': 'row', 'alignItems': 'center', 'paddingVertical': 5, 'flex': 1};
 1371237:                         r2[0] = r1;
 1371238:                         r9 = r6.jsx;
 1371239:                         r1 = _closure0_slot1;
 1371240:                         r7 = r1.default;
 1371241:                         r1 = {'name': null, 'size': 35, 'color': null};
 1371242:                         r11 = r8.icon;
 1371243:                         r1[0] = r11;
 1371244:                         r10 = _closure0_slot5;
 1371245:                         r11 = r10.default;
 1371246:                         r11 = r11.grey3;
 1371247:                         r1[2] = r11;
 1371248:                         r0 = undefined;
 1371249:                         r7 = r9.bind(r0)(r7, r1);
 1371250:                         r1 = new Array(2);
 1371251:                         r1[0] = r7;
 1371252:                         r7 = r6.jsx;
 1371253:                         r6 = r5.Text;
 1371254:                         r5 = {'style': null, 'children': null};
 1371255:                         r9 = {'marginTop': 5, 'fontSize': 15, 'color': null, 'fontFamily': null, 'paddingLeft': 10, 'paddingRight': 20, 'flex': 1};
 1371256:                         r11 = r10.default;
 1371257:                         r11 = r11.grey3;
 1371258:                         r9[2] = r11;
 1371259:                         r10 = r10.default;
 1371260:                         r10 = r10.regularFont;
 1371261:                         r9[3] = r10;
 1371262:                         r5[0] = r9;
 1371263:                         r8 = r8.text;
 1371264:                         r5[1] = r8;
 1371265:                         r5 = r7.bind(r0)(r6, r5);
 1371266:                         r1[1] = r5;
 1371267:                         r2[1] = r1;
 1371268:                         r1 = a1;
 1371269:                         r1 = r4.bind(r0)(r3, r2, r1);
 1371270:                         return r1;
 1371271:                     };
 1371272:                     r6 = r7.bind(r8)(r6);
 1371273:                     r3[1] = r6;
 1371274:                     r1 = undefined;
 1371275:                     r3 = r5.bind(r1)(r4, r3);
 1371276:                     return r3;
 1371277: case 445:
 1371278:                     r7 = _closure0_slot14;
 1371279:                     r5 = r7.jsxs;
 1371280:                     r8 = _closure0_slot3;
 1371281:                     r4 = r8.View;
 1371282:                     r3 = {'style': null, 'children': null};
 1371283:                     r6 = {'paddingBottom': 15, 'marginHorizontal': 20};
 1371284:                     r3[0] = r6;
 1371285:                     r18 = r7.jsx;
 1371286:                     r10 = _closure0_slot12;
 1371287:                     r14 = r10.TextInputField;
 1371288:                     r6 = {'title': null, 'placeholder': null, 'description': null, 'generatingFunc': null, 'value': null, 'onChangeText': null, 'multiline': false, 'accentColor': null};
 1371289:                     r16 = _closure0_slot6;
 1371290:                     r26 = r16.i18n;
 1371291:                     r25 = r26.t;
 1371292:                     r24 = 'createStory.titleLabel';
 1371293:                     r24 = r25.bind(r26)(r24);
 1371294:                     r6[0] = r24;
 1371295:                     r26 = r16.i18n;
 1371296:                     r25 = r26.t;
 1371297:                     r24 = 'createStory.titlePlaceholder';
 1371298:                     r24 = r25.bind(r26)(r24);
 1371299:                     r6[1] = r24;
 1371300:                     r26 = r16.i18n;
 1371301:                     r25 = r26.t;
 1371302:                     r24 = 'createStory.titleDescription';
 1371303:                     r24 = r25.bind(r26)(r24);
 1371304:                     r6[2] = r24;
 1371305:                     r24 = function() { // Original name: generatingFunc, environment: r17
 1371306:                         r2 = _closure1_slot1;
 1371307:                         r1 = _closure0_slot8;
 1371308:                         r3 = r1.StoryTitles;
 1371309:                         r6 = global;
 1371310:                         r5 = r6.Math;
 1371311:                         r4 = r5.floor;
 1371312:                         r7 = r6.Math;
 1371313:                         r6 = r7.random;
 1371314:                         r6 = r6.bind(r7)();
 1371315:                         r1 = r1.StoryTitles;
 1371316:                         r1 = r1.length;
 1371317:                         r1 = r6 * r1;
 1371318:                         r1 = r4.bind(r5)(r1);
 1371319:                         r1 = r3[r1];
 1371320:                         r0 = undefined;
 1371321:                         r1 = r2.bind(r0)(r1);
 1371322:                         return r0;
 1371323:                     };
 1371324:                     r6[3] = r24;
 1371325:                     r6[4] = r23;
 1371326:                     r6[5] = r22;
 1371327:                     r6[7] = r21;
 1371328:                     r1 = undefined;
 1371329:                     r14 = r18.bind(r1)(r14, r6);
 1371330:                     r6 = new Array(5);
 1371331:                     r6[0] = r14;
 1371332:                     r18 = r7.jsx;
 1371333:                     r14 = r10.TextInputField;
 1371334:                     r10 = {'title': null, 'placeholder': null, 'description': null, 'generatingFunc': null, 'value': null, 'onChangeText': null, 'multiline': true, 'accentColor': null};
 1371335:                     r24 = r16.i18n;
 1371336:                     r23 = r24.t;
 1371337:                     r22 = 'createStory.descriptionLabel';
 1371338:                     r22 = r23.bind(r24)(r22);
 1371339:                     r10[0] = r22;
 1371340:                     r24 = r16.i18n;
 1371341:                     r23 = r24.t;
 1371342:                     r22 = 'createStory.descriptionPlaceholder';
 1371343:                     r22 = r23.bind(r24)(r22);
 1371344:                     r10[1] = r22;
 1371345:                     r24 = r16.i18n;
 1371346:                     r23 = r24.t;
 1371347:                     r22 = 'createStory.descriptionDescription';
 1371348:                     r22 = r23.bind(r24)(r22);
 1371349:                     r10[2] = r22;
 1371350:                     r22 = function() { // Original name: generatingFunc, environment: r17
 1371351:                         r2 = _closure1_slot3;
 1371352:                         r1 = _closure0_slot8;
 1371353:                         r3 = r1.StoryDescriptions;
 1371354:                         r6 = global;
 1371355:                         r5 = r6.Math;
 1371356:                         r4 = r5.floor;
 1371357:                         r7 = r6.Math;
 1371358:                         r6 = r7.random;
 1371359:                         r6 = r6.bind(r7)();
 1371360:                         r1 = r1.StoryDescriptions;
 1371361:                         r1 = r1.length;
 1371362:                         r1 = r6 * r1;
 1371363:                         r1 = r4.bind(r5)(r1);
 1371364:                         r1 = r3[r1];
 1371365:                         r0 = undefined;
 1371366:                         r1 = r2.bind(r0)(r1);
 1371367:                         return r0;
 1371368:                     };
 1371369:                     r10[3] = r22;
 1371370:                     r10[4] = r20;
 1371371:                     r10[5] = r19;
 1371372:                     r10[7] = r21;
 1371373:                     r10 = r18.bind(r1)(r14, r10);
 1371374:                     r6[1] = r10;
 1371375:                     r19 = r7.jsx;
 1371376:                     r14 = r8.Text;
 1371377:                     r10 = {'style': null, 'children': null};
 1371378:                     r20 = {};
 1371379:                     r18 = _closure0_slot19;
 1371380:                     r27 = r18.subtitle;
 1371381:                     r28 = r20;
 1371382:                     r22 = copyDataProperties(r29, r28);
 1371383:                     r0 = 8;
 1371384:                     r20['paddingBottom'] = r0;
 1371385:                     r20['color'] = r21;
 1371386:                     r20['paddingTop'] = r0;
 1371387:                     r10[0] = r20;
 1371388:                     r22 = r16.i18n;
 1371389:                     r21 = r22.t;
 1371390:                     r20 = 'createStory.emojiLabel';
 1371391:                     r20 = r21.bind(r22)(r20);
 1371392:                     r10[1] = r20;
 1371393:                     r10 = r19.bind(r1)(r14, r10);
 1371394:                     r6[2] = r10;
 1371395:                     r14 = r7.jsx;
 1371396:                     r10 = r8.Text;
 1371397:                     r8 = {'style': null, 'children': null};
 1371398:                     r18 = r18.bodyText;
 1371399:                     r8[0] = r18;
 1371400:                     r19 = r16.i18n;
 1371401:                     r18 = r19.t;
 1371402:                     r16 = 'createStory.emojiDescription';
 1371403:                     r16 = r18.bind(r19)(r16);
 1371404:                     r8[1] = r16;
 1371405:                     r8 = r14.bind(r1)(r10, r8);
 1371406:                     r6[3] = r8;
 1371407:                     r10 = r7.jsx;
 1371408:                     r8 = _closure0_slot17;
 1371409:                     r7 = {'setEmoji': null, 'emoji': null};
 1371410:                     r7[0] = r13;
 1371411:                     r7[1] = r12;
 1371412:                     r7 = r10.bind(r1)(r8, r7);
 1371413:                     r6[4] = r7;
 1371414:                     r3[1] = r6;
 1371415:                     r3 = r5.bind(r1)(r4, r3);
 1371416:                     return r3;
 1371417: case 935:
 1371418:                     r8 = _closure0_slot14;
 1371419:                     r5 = r8.jsxs;
 1371420:                     r7 = _closure0_slot3;
 1371421:                     r4 = r7.View;
 1371422:                     r3 = {'style': null, 'children': null};
 1371423:                     r6 = {'paddingBottom': 15, 'marginHorizontal': 20};
 1371424:                     r3[0] = r6;
 1371425:                     r12 = r8.jsx;
 1371426:                     r10 = r7.Text;
 1371427:                     r6 = {'style': null, 'children': null};
 1371428:                     r13 = {};
 1371429:                     r14 = _closure0_slot19;
 1371430:                     r27 = r14.bodyText;
 1371431:                     r28 = r13;
 1371432:                     r14 = copyDataProperties(r29, r28);
 1371433:                     r0 = 15;
 1371434:                     r13['paddingBottom'] = r0;
 1371435:                     r6[0] = r13;
 1371436:                     r13 = _closure0_slot6;
 1371437:                     r18 = r13.i18n;
 1371438:                     r16 = r18.t;
 1371439:                     r14 = 'createStory.duplicateDescription';
 1371440:                     r14 = r16.bind(r18)(r14);
 1371441:                     r6[1] = r14;
 1371442:                     r1 = undefined;
 1371443:                     r10 = r12.bind(r1)(r10, r6);
 1371444:                     r6 = new Array(4);
 1371445:                     r6[0] = r10;
 1371446:                     r14 = r8.jsx;
 1371447:                     r12 = r7.TextInput;
 1371448:                     r10 = {'style': null, 'onChangeText': null, 'placeholder': null, 'value': null, 'autoCapitalize': 'characters', 'autoComplete': 'off', 'autoCorrect': false, 'maxLength': 10, 'readOnly': false};
 1371449:                     r16 = {'height': 70, 'borderColor': null, 'borderWidth': 1.5, 'borderRadius': 5, 'padding': 10, 'fontFamily': null, 'fontSize': 35, 'color': null, 'textAlign': 'center'};
 1371450:                     r18 = _closure0_slot5;
 1371451:                     r19 = r18.default;
 1371452:                     r19 = r19.grey5;
 1371453:                     r16[1] = r19;
 1371454:                     r19 = r18.default;
 1371455:                     r19 = r19.boldFont;
 1371456:                     r16[5] = r19;
 1371457:                     r19 = r18.default;
 1371458:                     r19 = r19.grey5;
 1371459:                     r16[7] = r19;
 1371460:                     r10[0] = r16;
 1371461:                     r16 = function(a0) { // Original name: onChangeText, environment: r17
 1371462:                         r3 = a0;
 1371463:                         r2 = _closure1_slot5;
 1371464:                         r1 = r3.toUpperCase;
 1371465:                         r1 = r1.bind(r3)();
 1371466:                         r0 = undefined;
 1371467:                         r1 = r2.bind(r0)(r1);
 1371468:                         return r1;
 1371469:                     };
 1371470:                     r10[1] = r16;
 1371471:                     r20 = r13.i18n;
 1371472:                     r19 = r20.t;
 1371473:                     r16 = 'createStory.enterCode';
 1371474:                     r16 = r19.bind(r20)(r16);
 1371475:                     r10[2] = r16;
 1371476:                     r10[3] = r15;
 1371477:                     r10 = r14.bind(r1)(r12, r10);
 1371478:                     r6[1] = r10;
 1371479:                     r12 = r8.jsx;
 1371480:                     r10 = r7.View;
 1371481:                     r7 = {'style': null, 'children': null};
 1371482:                     r14 = {'flexDirection': 'row', 'justifyContent': 'flex-end', 'alignItems': 'center', 'marginTop': 10};
 1371483:                     r7[0] = r14;
 1371484:                     r16 = r8.jsx;
 1371485:                     r14 = _closure0_slot10;
 1371486:                     r15 = r14.PillButton;
 1371487:                     r14 = {'icon': 'check', 'text': null, 'backgroundColor': null, 'onPress': null};
 1371488:                     r21 = r13.i18n;
 1371489:                     r20 = r21.t;
 1371490:                     r19 = 'createStory.checkCode';
 1371491:                     r19 = r20.bind(r21)(r19);
 1371492:                     r14[1] = r19;
 1371493:                     r18 = r18.default;
 1371494:                     r18 = r18.grey5;
 1371495:                     r14[2] = r18;
 1371496:                     r17 = function() { // Original name: onPress, environment: r17
 1371497:                         _fun29947: for(var _fun29947_ip = 0; ; ) switch(_fun29947_ip) {
 1371498: case 0:
 1371499:                             r4 = _closure1_slot6;
 1371500:                             r1 = null;
 1371501:                             r2 = undefined;
 1371502:                             r4 = r4.bind(r2)(r1);
 1371503:                             r6 = _closure1_slot4;
 1371504:                             r4 = r6.length;
 1371505:                             r0 = 10;
 1371506:                             if(!(r4 === r0)) { _fun29947_ip = 68; continue _fun29947 }
 1371507: case 32:
 1371508:                             r4 = _closure0_slot9;
 1371509:                             r5 = r4.getStory;
 1371510:                             r4 = r6.toLowerCase;
 1371511:                             r4 = r4.bind(r6)();
 1371512:                             r3 = function(a0) { // Environment: r3
 1371513:                                 _fun35730: for(var _fun35730_ip = 0; ; ) switch(_fun35730_ip) {
 1371514: case 0:
 1371515:                                     r2 = a0;
 1371516:                                     r4 = _closure1_slot6;
 1371517:                                     r0 = undefined;
 1371518:                                     r4 = r4.bind(r0)(r2);
 1371519:                                     r4 = _closure1_slot0;
 1371520:                                     r1 = null;
 1371521:                                     if(!(r4 === r1)) { _fun35730_ip = 76; continue _fun35730 }
 1371522: case 27:
 1371523:                                     r5 = _closure1_slot1;
 1371524:                                     r4 = r2.data;
 1371525:                                     r6 = r4.title;
 1371526:                                     r4 = _closure0_slot6;
 1371527:                                     r8 = r4.i18n;
 1371528:                                     r7 = r8.t;
 1371529:                                     r4 = 'createStory.copySuffix';
 1371530:                                     r4 = r7.bind(r8)(r4);
 1371531:                                     r4 = r6 + r4;
 1371532:                                     r4 = r5.bind(r0)(r4);
 1371533: case 76:
 1371534:                                     r4 = _closure1_slot2;
 1371535:                                     if(!(r4 === r1)) { _fun35730_ip = 103; continue _fun35730 }
 1371536: case 84:
 1371537:                                     r3 = _closure1_slot3;
 1371538:                                     r2 = r2.data;
 1371539:                                     r2 = r2.description;
 1371540:                                     r2 = r3.bind(r0)(r2);
 1371541: case 103:
 1371542:                                     return r0;
 1371543:                                 }
 1371544:                             };
 1371545:                             r3 = r5.bind(r2)(r4, r1, r3);
 1371546:                             return r2;
 1371547: case 68:
 1371548:                             r4 = _closure0_slot3;
 1371549:                             r6 = r4.Alert;
 1371550:                             r5 = r6.alert;
 1371551:                             r3 = _closure0_slot6;
 1371552:                             r8 = r3.i18n;
 1371553:                             r7 = r8.t;
 1371554:                             r4 = 'createStory.invalidCode';
 1371555:                             r4 = r7.bind(r8)(r4);
 1371556:                             r8 = r3.i18n;
 1371557:                             r7 = r8.t;
 1371558:                             r3 = 'createStory.invalidCodeMessage';
 1371559:                             r3 = r7.bind(r8)(r3);
 1371560:                             r3 = r5.bind(r6)(r4, r3);
 1371561:                             return r2;
 1371562:                         }
 1371563:                     };
 1371564:                     r14[3] = r17;
 1371565:                     r14 = r16.bind(r1)(r15, r14);
 1371566:                     r7[1] = r14;
 1371567:                     r7 = r12.bind(r1)(r10, r7);
 1371568:                     r6[2] = r7;
 1371569:                     r2 = null;
 1371570:                     r7 = r11 != r2;
 1371571:                     if(!r7) { _fun20971_ip = 1372; continue _fun20971 }
 1371572: case 1324:
 1371573:                     r12 = r8.jsx;
 1371574:                     r10 = _closure0_slot15;
 1371575:                     r8 = {'storyToDuplicate': null, 'title': null};
 1371576:                     r8[0] = r11;
 1371577:                     r15 = r13.i18n;
 1371578:                     r14 = r15.t;
 1371579:                     r13 = 'createStory.duplicatingStory';
 1371580:                     r13 = r14.bind(r15)(r13);
 1371581:                     r8[1] = r13;
 1371582:                     r7 = r12.bind(r1)(r10, r8);
 1371583: case 1372:
 1371584:                     r6[3] = r7;
 1371585:                     r3[1] = r6;
 1371586:                     r3 = r5.bind(r1)(r4, r3);
 1371587:                     return r3;
 1371588: case 1388:
 1371589:                     r3 = null;
 1371590:                     r1 = r11 == r3;
 1371591:                     if(r1) { _fun20971_ip = 1499; continue _fun20971 }
 1371592: case 1397:
 1371593:                     r7 = _closure0_slot14;
 1371594:                     r6 = r7.jsx;
 1371595:                     r4 = _closure0_slot3;
 1371596:                     r5 = r4.View;
 1371597:                     r4 = {'style': null, 'children': null};
 1371598:                     r8 = {'paddingBottom': 15, 'marginHorizontal': 20};
 1371599:                     r4[0] = r8;
 1371600:                     r10 = r7.jsx;
 1371601:                     r8 = _closure0_slot15;
 1371602:                     r7 = {'storyToDuplicate': null, 'title': null};
 1371603:                     r7[0] = r11;
 1371604:                     r11 = _closure0_slot6;
 1371605:                     r13 = r11.i18n;
 1371606:                     r12 = r13.t;
 1371607:                     r11 = 'createStory.selectedTemplate';
 1371608:                     r11 = r12.bind(r13)(r11);
 1371609:                     r7[1] = r11;
 1371610:                     r1 = undefined;
 1371611:                     r7 = r10.bind(r1)(r8, r7);
 1371612:                     r4[1] = r7;
 1371613:                     r3 = r6.bind(r1)(r5, r4);
 1371614: case 1499:
 1371615:                     return r3;
 1371616: case 1501:
 1371617:                     r7 = _closure0_slot14;
 1371618:                     r5 = r7.jsx;
 1371619:                     r6 = _closure0_slot3;
 1371620:                     r4 = r6.View;
 1371621:                     r3 = {'style': null, 'children': null};
 1371622:                     r8 = {'paddingBottom': 15, 'marginHorizontal': 20};
 1371623:                     r3[0] = r8;
 1371624:                     r8 = r7.jsx;
 1371625:                     r7 = r6.Text;
 1371626:                     r6 = {'style': null, 'children': null};
 1371627:                     r10 = _closure0_slot19;
 1371628:                     r10 = r10.bodyText;
 1371629:                     r6[0] = r10;
 1371630:                     r9 = _closure0_slot6;
 1371631:                     r11 = r9.i18n;
 1371632:                     r10 = r11.t;
 1371633:                     r9 = 'createStory.intro';
 1371634:                     r9 = r10.bind(r11)(r9);
 1371635:                     r6[1] = r9;
 1371636:                     r1 = undefined;
 1371637:                     r6 = r8.bind(r1)(r7, r6);
 1371638:                     r3[1] = r6;
 1371639:                     r3 = r5.bind(r1)(r4, r3);
 1371640:                     return r3;
 1371641:                 }
 1371642:             };
 1371643:             var _closure0_slot16 = r1;
 1371644:             r1 = function(a0) { // Original name: Emoji, environment: r2
 1371645:                 _fun20972: for(var _fun20972_ip = 0; ; ) switch(_fun20972_ip) {
 1371646: case 0:
 1371647:                     r3 = a0;
 1371648:                     r13 = r3.emoji;
 1371649:                     r3 = r3.setEmoji;
 1371650:                     var _closure1_slot0 = r3;
 1371651:                     r1 = undefined;
 1371652:                     var _closure1_slot1 = r1;
 1371653:                     r4 = _closure0_slot2;
 1371654:                     r3 = r4.useState;
 1371655:                     r0 = false;
 1371656:                     r4 = r3.bind(r4)(r0);
 1371657:                     r5 = r4;
 1371658:                     r3 = r5[Symbol.iterator];
 1371659:                     r5 = r3().next;
 1371660:                     r4 = r5;
 1371661:                     r4 = r4().value;
 1371662:                     r6 = r3;
 1371663:                     r0 = r6 === r1;
 1371664:                     r11 = undefined;
 1371665:                     if(r0) { _fun20972_ip = 78; continue _fun20972 }
 1371666: case 75:
 1371667:                     r11 = r4;
 1371668: case 78:
 1371669:                     r4 = undefined;
 1371670:                     if(r0) { _fun20972_ip = 108; continue _fun20972 }
 1371671: case 83:
 1371672:                     r5 = r5().value;
 1371673:                     r6 = r3;
 1371674:                     r2 = r6 === r1;
 1371675:                     r4 = undefined;
 1371676:                     r0 = r2;
 1371677:                     if(r2) { _fun20972_ip = 108; continue _fun20972 }
 1371678: case 102:
 1371679:                     r4 = r5;
 1371680:                     r0 = r2;
 1371681: case 108:
 1371682:                     _closure1_slot1 = r4;
 1371683:                     if(r0) { _fun20972_ip = 118; continue _fun20972 }
 1371684: case 115:
 1371685:                     r3.return();
 1371686: case 118:
 1371687:                     r8 = _closure0_slot14;
 1371688:                     r5 = r8.jsxs;
 1371689:                     r6 = _closure0_slot3;
 1371690:                     r4 = r6.View;
 1371691:                     r3 = {'style': null, 'children': null};
 1371692:                     r9 = {'flexDirection': 'row', 'justifyContent': 'space-between', 'alignItems': 'center', 'marginTop': 10};
 1371693:                     r3[0] = r9;
 1371694:                     r12 = r8.jsx;
 1371695:                     r9 = r6.Text;
 1371696:                     r6 = {'style': null, 'children': null};
 1371697:                     r14 = {'fontSize': 50};
 1371698:                     r6[0] = r14;
 1371699:                     r6[1] = r13;
 1371700:                     r9 = r12.bind(r1)(r9, r6);
 1371701:                     r6 = new Array(3);
 1371702:                     r6[0] = r9;
 1371703:                     r13 = r8.jsx;
 1371704:                     r9 = _closure0_slot10;
 1371705:                     r12 = r9.PillButton;
 1371706:                     r9 = {'icon': 'heart', 'text': null, 'backgroundColor': null, 'onPress': null};
 1371707:                     r14 = _closure0_slot6;
 1371708:                     r16 = r14.i18n;
 1371709:                     r15 = r16.t;
 1371710:                     r14 = 'createStory.changeEmoji';
 1371711:                     r14 = r15.bind(r16)(r14);
 1371712:                     r9[1] = r14;
 1371713:                     r14 = _closure0_slot5;
 1371714:                     r14 = r14.default;
 1371715:                     r14 = r14.grey5;
 1371716:                     r9[2] = r14;
 1371717:                     r14 = function() { // Original name: onPress, environment: r10
 1371718:                         r2 = _closure1_slot1;
 1371719:                         r0 = true;
 1371720:                         r1 = undefined;
 1371721:                         r2 = r2.bind(r1)(r0);
 1371722:                         return r2;
 1371723:                     };
 1371724:                     r9[3] = r14;
 1371725:                     r9 = r13.bind(r1)(r12, r9);
 1371726:                     r6[1] = r9;
 1371727:                     r9 = r8.jsx;
 1371728:                     r7 = _closure0_slot4;
 1371729:                     r8 = r7.default;
 1371730:                     r7 = {'onEmojiSelected': null, 'open': null, 'onClose': null};
 1371731:                     r12 = function(a0) { // Original name: handlePick, environment: r10
 1371732:                         r2 = _closure1_slot0;
 1371733:                         r1 = a0;
 1371734:                         r1 = r1.emoji;
 1371735:                         r0 = undefined;
 1371736:                         r1 = r2.bind(r0)(r1);
 1371737:                         return r0;
 1371738:                     };
 1371739:                     r7[0] = r12;
 1371740:                     r7[1] = r11;
 1371741:                     r10 = function() { // Original name: onClose, environment: r10
 1371742:                         r2 = _closure1_slot1;
 1371743:                         r0 = false;
 1371744:                         r1 = undefined;
 1371745:                         r2 = r2.bind(r1)(r0);
 1371746:                         return r2;
 1371747:                     };
 1371748:                     r7[2] = r10;
 1371749:                     r7 = r9.bind(r1)(r8, r7);
 1371750:                     r6[2] = r7;
 1371751:                     r3[1] = r6;
 1371752:                     r3 = r5.bind(r1)(r4, r3);
 1371753:                     return r3;
 1371754:                 }
 1371755:             };
 1371756:             var _closure0_slot17 = r1;
 1371757:             r1 = function(a0) { // Original name: CreateStoryScreen, environment: r2
 1371758:                 _fun20973: for(var _fun20973_ip = 0; ; ) switch(_fun20973_ip) {
 1371759: case 0:
 1371760:                     r7 = a0;
 1371761:                     r6 = r7.route;
 1371762:                     r18 = r7.navigation;
 1371763:                     var _closure1_slot0 = r18;
 1371764:                     r3 = undefined;
 1371765:                     var _closure1_slot1 = r3;
 1371766:                     var _closure1_slot2 = r3;
 1371767:                     var _closure1_slot3 = r3;
 1371768:                     var _closure1_slot4 = r3;
 1371769:                     var _closure1_slot5 = r3;
 1371770:                     var _closure1_slot6 = r3;
 1371771:                     var _closure1_slot7 = r3;
 1371772:                     var _closure1_slot8 = r3;
 1371773:                     var _closure1_slot9 = r3;
 1371774:                     var _closure1_slot10 = r3;
 1371775:                     var _closure1_slot11 = r3;
 1371776:                     var _closure1_slot12 = r3;
 1371777:                     var _closure1_slot13 = r3;
 1371778:                     var _closure1_slot14 = r3;
 1371779:                     var _closure1_slot15 = r3;
 1371780:                     var _closure1_slot16 = r3;
 1371781:                     var _closure1_slot17 = r3;
 1371782:                     var _closure1_slot18 = r3;
 1371783:                     var _closure1_slot19 = r3;
 1371784:                     var _closure1_slot20 = r3;
 1371785:                     r6 = r6.params;
 1371786:                     r14 = r6.mode;
 1371787:                     _closure1_slot1 = r14;
 1371788:                     r15 = r6.templateId;
 1371789:                     r12 = r6.templateStory;
 1371790:                     r6 = _closure0_slot7;
 1371791:                     r7 = r6.useStore;
 1371792:                     r7 = r7.bind(r3)();
 1371793:                     r13 = r7;
 1371794:                     r8 = r13[Symbol.iterator];
 1371795:                     r13 = r8().next;
 1371796:                     r7 = r13;
 1371797:                     r11 = r7().value;
 1371798:                     r7 = r8;
 1371799:                     r4 = r7 === r3;
 1371800:                     r7 = undefined;
 1371801:                     if(r4) { _fun20973_ip = 174; continue _fun20973 }
 1371802: case 171:
 1371803:                     r7 = r11;
 1371804: case 174:
 1371805:                     _closure1_slot2 = r7;
 1371806:                     r11 = undefined;
 1371807:                     if(r4) { _fun20973_ip = 208; continue _fun20973 }
 1371808: case 183:
 1371809:                     r13 = r13().value;
 1371810:                     r16 = r8;
 1371811:                     r2 = r16 === r3;
 1371812:                     r11 = undefined;
 1371813:                     r4 = r2;
 1371814:                     if(r2) { _fun20973_ip = 208; continue _fun20973 }
 1371815: case 202:
 1371816:                     r11 = r13;
 1371817:                     r4 = r2;
 1371818: case 208:
 1371819:                     _closure1_slot3 = r11;
 1371820:                     if(r4) { _fun20973_ip = 218; continue _fun20973 }
 1371821: case 215:
 1371822:                     r8.return();
 1371823: case 218:
 1371824:                     r16 = _closure0_slot2;
 1371825:                     r11 = r16.useState;
 1371826:                     r4 = null;
 1371827:                     r2 = r12 == r4;
 1371828:                     r8 = null;
 1371829:                     if(r2) { _fun20973_ip = 243; continue _fun20973 }
 1371830: case 238:
 1371831:                     r8 = r12.title;
 1371832: case 243:
 1371833:                     r11 = r11.bind(r16)(r8);
 1371834:                     r13 = r11;
 1371835:                     r8 = r13[Symbol.iterator];
 1371836:                     r13 = r8().next;
 1371837:                     r11 = r13;
 1371838:                     r11 = r11().value;
 1371839:                     r17 = r8;
 1371840:                     r2 = r17 === r3;
 1371841:                     r17 = undefined;
 1371842:                     if(r2) { _fun20973_ip = 276; continue _fun20973 }
 1371843: case 273:
 1371844:                     r17 = r11;
 1371845: case 276:
 1371846:                     _closure1_slot4 = r17;
 1371847:                     r11 = undefined;
 1371848:                     if(r2) { _fun20973_ip = 310; continue _fun20973 }
 1371849: case 285:
 1371850:                     r13 = r13().value;
 1371851:                     r19 = r8;
 1371852:                     r5 = r19 === r3;
 1371853:                     r11 = undefined;
 1371854:                     r2 = r5;
 1371855:                     if(r5) { _fun20973_ip = 310; continue _fun20973 }
 1371856: case 304:
 1371857:                     r11 = r13;
 1371858:                     r2 = r5;
 1371859: case 310:
 1371860:                     _closure1_slot5 = r11;
 1371861:                     if(r2) { _fun20973_ip = 320; continue _fun20973 }
 1371862: case 317:
 1371863:                     r8.return();
 1371864: case 320:
 1371865:                     r11 = r16.useState;
 1371866:                     r2 = r12 == r4;
 1371867:                     r8 = null;
 1371868:                     if(r2) { _fun20973_ip = 366; continue _fun20973 }
 1371869: case 334:
 1371870:                     r19 = r12.description;
 1371871:                     r13 = _closure0_slot6;
 1371872:                     r21 = r13.i18n;
 1371873:                     r20 = r21.t;
 1371874:                     r13 = 'createStory.createdFromTemplate';
 1371875:                     r13 = r20.bind(r21)(r13);
 1371876:                     r8 = r19 + r13;
 1371877: case 366:
 1371878:                     r11 = r11.bind(r16)(r8);
 1371879:                     r19 = r11;
 1371880:                     r8 = r19[Symbol.iterator];
 1371881:                     r19 = r8().next;
 1371882:                     r11 = r19;
 1371883:                     r13 = r11().value;
 1371884:                     r11 = r8;
 1371885:                     r2 = r11 === r3;
 1371886:                     r11 = undefined;
 1371887:                     if(r2) { _fun20973_ip = 399; continue _fun20973 }
 1371888: case 396:
 1371889:                     r11 = r13;
 1371890: case 399:
 1371891:                     _closure1_slot6 = r11;
 1371892:                     r13 = undefined;
 1371893:                     if(r2) { _fun20973_ip = 433; continue _fun20973 }
 1371894: case 408:
 1371895:                     r19 = r19().value;
 1371896:                     r20 = r8;
 1371897:                     r5 = r20 === r3;
 1371898:                     r13 = undefined;
 1371899:                     r2 = r5;
 1371900:                     if(r5) { _fun20973_ip = 433; continue _fun20973 }
 1371901: case 427:
 1371902:                     r13 = r19;
 1371903:                     r2 = r5;
 1371904: case 433:
 1371905:                     _closure1_slot7 = r13;
 1371906:                     if(r2) { _fun20973_ip = 443; continue _fun20973 }
 1371907: case 440:
 1371908:                     r8.return();
 1371909: case 443:
 1371910:                     r8 = r16.useState;
 1371911:                     r8 = r8.bind(r16)(r4);
 1371912:                     r20 = r8;
 1371913:                     r13 = r20[Symbol.iterator];
 1371914:                     r20 = r13().next;
 1371915:                     r8 = r20;
 1371916:                     r19 = r8().value;
 1371917:                     r8 = r13;
 1371918:                     r2 = r8 === r3;
 1371919:                     r8 = undefined;
 1371920:                     if(r2) { _fun20973_ip = 481; continue _fun20973 }
 1371921: case 478:
 1371922:                     r8 = r19;
 1371923: case 481:
 1371924:                     _closure1_slot8 = r8;
 1371925:                     r19 = undefined;
 1371926:                     if(r2) { _fun20973_ip = 515; continue _fun20973 }
 1371927: case 490:
 1371928:                     r20 = r20().value;
 1371929:                     r21 = r13;
 1371930:                     r5 = r21 === r3;
 1371931:                     r19 = undefined;
 1371932:                     r2 = r5;
 1371933:                     if(r5) { _fun20973_ip = 515; continue _fun20973 }
 1371934: case 509:
 1371935:                     r19 = r20;
 1371936:                     r2 = r5;
 1371937: case 515:
 1371938:                     _closure1_slot9 = r19;
 1371939:                     if(r2) { _fun20973_ip = 525; continue _fun20973 }
 1371940: case 522:
 1371941:                     r13.return();
 1371942: case 525:
 1371943:                     r13 = r16.useState;
 1371944:                     r19 = r13.bind(r16)(r12);
 1371945:                     r20 = r19;
 1371946:                     r13 = r20[Symbol.iterator];
 1371947:                     r20 = r13().next;
 1371948:                     r19 = r20;
 1371949:                     r21 = r19().value;
 1371950:                     r19 = r13;
 1371951:                     r2 = r19 === r3;
 1371952:                     r19 = undefined;
 1371953:                     if(r2) { _fun20973_ip = 563; continue _fun20973 }
 1371954: case 560:
 1371955:                     r19 = r21;
 1371956: case 563:
 1371957:                     _closure1_slot10 = r19;
 1371958:                     r19 = undefined;
 1371959:                     if(r2) { _fun20973_ip = 597; continue _fun20973 }
 1371960: case 572:
 1371961:                     r20 = r20().value;
 1371962:                     r21 = r13;
 1371963:                     r5 = r21 === r3;
 1371964:                     r19 = undefined;
 1371965:                     r2 = r5;
 1371966:                     if(r5) { _fun20973_ip = 597; continue _fun20973 }
 1371967: case 591:
 1371968:                     r19 = r20;
 1371969:                     r2 = r5;
 1371970: case 597:
 1371971:                     _closure1_slot11 = r19;
 1371972:                     if(r2) { _fun20973_ip = 607; continue _fun20973 }
 1371973: case 604:
 1371974:                     r13.return();
 1371975: case 607:
 1371976:                     r13 = r16.useState;
 1371977:                     if(!(r15 == r4)) { _fun20973_ip = 620; continue _fun20973 }
 1371978: case 616:
 1371979:                     r15 = '';
 1371980: case 620:
 1371981:                     r15 = r13.bind(r16)(r15);
 1371982:                     r19 = r15;
 1371983:                     r13 = r19[Symbol.iterator];
 1371984:                     r19 = r13().next;
 1371985:                     r15 = r19;
 1371986:                     r20 = r15().value;
 1371987:                     r15 = r13;
 1371988:                     r2 = r15 === r3;
 1371989:                     r15 = undefined;
 1371990:                     if(r2) { _fun20973_ip = 653; continue _fun20973 }
 1371991: case 650:
 1371992:                     r15 = r20;
 1371993: case 653:
 1371994:                     _closure1_slot12 = r15;
 1371995:                     r15 = undefined;
 1371996:                     if(r2) { _fun20973_ip = 687; continue _fun20973 }
 1371997: case 662:
 1371998:                     r19 = r19().value;
 1371999:                     r20 = r13;
 1372000:                     r5 = r20 === r3;
 1372001:                     r15 = undefined;
 1372002:                     r2 = r5;
 1372003:                     if(r5) { _fun20973_ip = 687; continue _fun20973 }
 1372004: case 681:
 1372005:                     r15 = r19;
 1372006:                     r2 = r5;
 1372007: case 687:
 1372008:                     _closure1_slot13 = r15;
 1372009:                     if(r2) { _fun20973_ip = 697; continue _fun20973 }
 1372010: case 694:
 1372011:                     r13.return();
 1372012: case 697:
 1372013:                     r13 = r16.useState;
 1372014:                     if(!(r12 != r4)) { _fun20973_ip = 714; continue _fun20973 }
 1372015: case 706:
 1372016:                     r12 = r12.emoji;
 1372017:                     _fun20973_ip = 777; continue _fun20973;
 1372018: case 714:
 1372019:                     r15 = _closure0_slot8;
 1372020:                     r19 = r15.defaultEmojis;
 1372021:                     r22 = global;
 1372022:                     r21 = r22.Math;
 1372023:                     r20 = r21.floor;
 1372024:                     r23 = r22.Math;
 1372025:                     r22 = r23.random;
 1372026:                     r22 = r22.bind(r23)();
 1372027:                     r15 = r15.defaultEmojis;
 1372028:                     r15 = r15.length;
 1372029:                     r15 = r22 * r15;
 1372030:                     r15 = r20.bind(r21)(r15);
 1372031:                     r12 = r19[r15];
 1372032: case 777:
 1372033:                     r13 = r13.bind(r16)(r12);
 1372034:                     r15 = r13;
 1372035:                     r12 = r15[Symbol.iterator];
 1372036:                     r15 = r12().next;
 1372037:                     r13 = r15;
 1372038:                     r19 = r13().value;
 1372039:                     r13 = r12;
 1372040:                     r4 = r13 === r3;
 1372041:                     r13 = undefined;
 1372042:                     if(r4) { _fun20973_ip = 810; continue _fun20973 }
 1372043: case 807:
 1372044:                     r13 = r19;
 1372045: case 810:
 1372046:                     _closure1_slot14 = r13;
 1372047:                     r13 = undefined;
 1372048:                     if(r4) { _fun20973_ip = 844; continue _fun20973 }
 1372049: case 819:
 1372050:                     r15 = r15().value;
 1372051:                     r19 = r12;
 1372052:                     r2 = r19 === r3;
 1372053:                     r13 = undefined;
 1372054:                     r4 = r2;
 1372055:                     if(r2) { _fun20973_ip = 844; continue _fun20973 }
 1372056: case 838:
 1372057:                     r13 = r15;
 1372058:                     r4 = r2;
 1372059: case 844:
 1372060:                     _closure1_slot15 = r13;
 1372061:                     if(r4) { _fun20973_ip = 854; continue _fun20973 }
 1372062: case 851:
 1372063:                     r12.return();
 1372064: case 854:
 1372065:                     r12 = r16.useState;
 1372066:                     r4 = false;
 1372067:                     r13 = r12.bind(r16)(r4);
 1372068:                     r15 = r13;
 1372069:                     r12 = r15[Symbol.iterator];
 1372070:                     r15 = r12().next;
 1372071:                     r13 = r15;
 1372072:                     r19 = r13().value;
 1372073:                     r13 = r12;
 1372074:                     r4 = r13 === r3;
 1372075:                     r13 = undefined;
 1372076:                     if(r4) { _fun20973_ip = 894; continue _fun20973 }
 1372077: case 891:
 1372078:                     r13 = r19;
 1372079: case 894:
 1372080:                     _closure1_slot16 = r13;
 1372081:                     r13 = undefined;
 1372082:                     if(r4) { _fun20973_ip = 928; continue _fun20973 }
 1372083: case 903:
 1372084:                     r15 = r15().value;
 1372085:                     r19 = r12;
 1372086:                     r2 = r19 === r3;
 1372087:                     r13 = undefined;
 1372088:                     r4 = r2;
 1372089:                     if(r2) { _fun20973_ip = 928; continue _fun20973 }
 1372090: case 922:
 1372091:                     r13 = r15;
 1372092:                     r4 = r2;
 1372093: case 928:
 1372094:                     _closure1_slot17 = r13;
 1372095:                     if(r4) { _fun20973_ip = 938; continue _fun20973 }
 1372096: case 935:
 1372097:                     r12.return();
 1372098: case 938:
 1372099:                     r12 = r6.getAccentColor;
 1372100:                     r12 = r12.bind(r3)(r7);
 1372101:                     _closure1_slot18 = r12;
 1372102:                     r12 = _closure0_slot13;
 1372103:                     r12 = r12.useHorizontalSafePadding;
 1372104:                     r12 = r12.bind(r3)();
 1372105:                     if(r17) { _fun20973_ip = 973; continue _fun20973 }
 1372106: case 970:
 1372107:                     r17 = r11;
 1372108: case 973:
 1372109:                     if(r17) { _fun20973_ip = 979; continue _fun20973 }
 1372110: case 976:
 1372111:                     r17 = r8;
 1372112: case 979:
 1372113:                     r8 = _closure0_slot10;
 1372114:                     r15 = r8.usePreventBackIfChanges;
 1372115:                     r13 = _closure0_slot6;
 1372116:                     r19 = r13.i18n;
 1372117:                     r11 = r19.t;
 1372118:                     r8 = 'createStory.discardTitle';
 1372119:                     r25 = r11.bind(r19)(r8);
 1372120:                     r20 = r13.i18n;
 1372121:                     r19 = r20.t;
 1372122:                     r8 = 'createStory.discardMessage';
 1372123:                     r24 = r19.bind(r20)(r8);
 1372124:                     r28 = undefined;
 1372125:                     r27 = r18;
 1372126:                     r26 = r17;
 1372127:                     r8 = r29[r15](r28, r27, r26, r25, r24);
 1372128:                     r15 = r16.useEffect;
 1372129:                     r11 = new Array(0);
 1372130:                     r8 = function() { // Environment: r9
 1372131:                         _fun29954: for(var _fun29954_ip = 0; ; ) switch(_fun29954_ip) {
 1372132: case 0:
 1372133:                             r5 = _closure1_slot12;
 1372134:                             r3 = '';
 1372135:                             if(!(r5 !== r3)) { _fun29954_ip = 65; continue _fun29954 }
 1372136: case 15:
 1372137:                             r4 = _closure1_slot1;
 1372138:                             r3 = 'duplicate';
 1372139:                             if(!(r4 === r3)) { _fun29954_ip = 65; continue _fun29954 }
 1372140: case 27:
 1372141:                             r3 = _closure0_slot9;
 1372142:                             r4 = r3.getStory;
 1372143:                             r3 = r5.toLowerCase;
 1372144:                             r3 = r3.bind(r5)();
 1372145:                             r1 = null;
 1372146:                             r0 = undefined;
 1372147:                             r2 = function(a0) { // Environment: r2
 1372148:                                 _fun35731: for(var _fun35731_ip = 0; ; ) switch(_fun35731_ip) {
 1372149: case 0:
 1372150:                                     r2 = a0;
 1372151:                                     r4 = _closure1_slot11;
 1372152:                                     r0 = undefined;
 1372153:                                     r4 = r4.bind(r0)(r2);
 1372154:                                     r4 = _closure1_slot4;
 1372155:                                     r1 = null;
 1372156:                                     if(!(r4 === r1)) { _fun35731_ip = 76; continue _fun35731 }
 1372157: case 27:
 1372158:                                     r5 = _closure1_slot5;
 1372159:                                     r4 = r2.data;
 1372160:                                     r6 = r4.title;
 1372161:                                     r4 = _closure0_slot6;
 1372162:                                     r8 = r4.i18n;
 1372163:                                     r7 = r8.t;
 1372164:                                     r4 = 'createStory.copySuffix';
 1372165:                                     r4 = r7.bind(r8)(r4);
 1372166:                                     r4 = r6 + r4;
 1372167:                                     r4 = r5.bind(r0)(r4);
 1372168: case 76:
 1372169:                                     r4 = _closure1_slot6;
 1372170:                                     if(!(r4 === r1)) { _fun35731_ip = 103; continue _fun35731 }
 1372171: case 84:
 1372172:                                     r3 = _closure1_slot7;
 1372173:                                     r2 = r2.data;
 1372174:                                     r2 = r2.description;
 1372175:                                     r2 = r3.bind(r0)(r2);
 1372176: case 103:
 1372177:                                     return r0;
 1372178:                                 }
 1372179:                             };
 1372180:                             r2 = r4.bind(r0)(r3, r1, r2);
 1372181: case 65:
 1372182:                             r0 = undefined;
 1372183:                             return r0;
 1372184:                         }
 1372185:                     };
 1372186:                     r8 = r15.bind(r16)(r8, r11);
 1372187:                     r8 = {'title': null, 'icon': 'help-circle', 'data': null};
 1372188:                     r16 = r13.i18n;
 1372189:                     r15 = r16.t;
 1372190:                     r11 = 'createStory.sectionWhatIsStory';
 1372191:                     r11 = r15.bind(r16)(r11);
 1372192:                     r8[0] = r11;
 1372193:                     r11 = ['whatAreStories'];
 1372194:                     r8[2] = r11;
 1372195:                     r11 = new Array(3);
 1372196:                     r11[0] = r8;
 1372197:                     r8 = 'duplicate';
 1372198:                     if(!(r14 !== r8)) { _fun20973_ip = 1132; continue _fun20973 }
 1372199: case 1126:
 1372200:                     r8 = new Array(0);
 1372201:                     _fun20973_ip = 1190; continue _fun20973;
 1372202: case 1132:
 1372203:                     r16 = {'title': null, 'icon': 'copy', 'data': null};
 1372204:                     r18 = r13.i18n;
 1372205:                     r17 = r18.t;
 1372206:                     r15 = 'createStory.sectionDuplicate';
 1372207:                     r15 = r17.bind(r18)(r15);
 1372208:                     r16[0] = r15;
 1372209:                     r15 = ['duplicate'];
 1372210:                     r16[2] = r15;
 1372211:                     r15 = new Array(1);
 1372212:                     r15[0] = r16;
 1372213:                     r8 = r15;
 1372214: case 1190:
 1372215:                     r1 = 1;
 1372216:                     r27 = r11;
 1372217:                     r26 = r8;
 1372218:                     r25 = r1;
 1372219:                     r0 = arraySpread(r28, r27, r26);
 1372220:                     r8 = 'template';
 1372221:                     if(!(r14 !== r8)) { _fun20973_ip = 1220; continue _fun20973 }
 1372222: case 1214:
 1372223:                     r8 = new Array(0);
 1372224:                     _fun20973_ip = 1278; continue _fun20973;
 1372225: case 1220:
 1372226:                     r15 = {'title': null, 'icon': 'file-tray', 'data': null};
 1372227:                     r17 = r13.i18n;
 1372228:                     r16 = r17.t;
 1372229:                     r14 = 'createStory.sectionFromTemplate';
 1372230:                     r14 = r16.bind(r17)(r14);
 1372231:                     r15[0] = r14;
 1372232:                     r14 = ['template'];
 1372233:                     r15[2] = r14;
 1372234:                     r14 = new Array(1);
 1372235:                     r14[0] = r15;
 1372236:                     r8 = r14;
 1372237: case 1278:
 1372238:                     r27 = r11;
 1372239:                     r26 = r8;
 1372240:                     r25 = r0;
 1372241:                     r0 = arraySpread(r28, r27, r26);
 1372242:                     r8 = {'title': null, 'icon': 'star', 'data': null};
 1372243:                     r16 = r13.i18n;
 1372244:                     r15 = r16.t;
 1372245:                     r14 = 'createStory.sectionOverview';
 1372246:                     r14 = r15.bind(r16)(r14);
 1372247:                     r8[0] = r14;
 1372248:                     r14 = ['overview'];
 1372249:                     r8[2] = r14;
 1372250:                     r11[0] = r8;
 1372251:                     r8 = {'title': null, 'icon': 'happy', 'data': null};
 1372252:                     r15 = r13.i18n;
 1372253:                     r14 = r15.t;
 1372254:                     r13 = 'createStory.sectionGoodToKnow';
 1372255:                     r13 = r14.bind(r15)(r13);
 1372256:                     r8[0] = r13;
 1372257:                     r13 = ['goodToKnow'];
 1372258:                     r8[2] = r13;
 1372259:                     r0 = r0 + r1;
 1372260:                     r11[0] = r8;
 1372261:                     r8 = r6.getStoryRecordings;
 1372262:                     r8 = r8.bind(r3)(r7);
 1372263:                     _closure1_slot19 = r8;
 1372264:                     r6 = r6.getCustomerId;
 1372265:                     r6 = r6.bind(r3)(r7);
 1372266:                     _closure1_slot20 = r6;
 1372267:                     r6 = _closure0_slot14;
 1372268:                     r8 = r6.jsx;
 1372269:                     r6 = _closure0_slot3;
 1372270:                     r7 = r6.SectionList;
 1372271:                     r6 = {'automaticallyAdjustsScrollIndicatorInsets': false, 'keyboardShouldPersistTaps': 'handled', 'sections': null, 'style': null, 'contentContainerStyle': null, 'stickySectionHeadersEnabled': true, 'keyExtractor': null, 'renderSectionHeader': null, 'renderItem': null, 'renderSectionFooter': null, 'ListFooterComponent': null};
 1372272:                     r6[2] = r11;
 1372273:                     r11 = {'backgroundColor': null, 'height': '100%'};
 1372274:                     r13 = _closure0_slot5;
 1372275:                     r13 = r13.default;
 1372276:                     r13 = r13.white;
 1372277:                     r11[0] = r13;
 1372278:                     r6[3] = r11;
 1372279:                     r11 = {'paddingBottom': 20};
 1372280:                     r27 = r11;
 1372281:                     r26 = r12;
 1372282:                     r12 = copyDataProperties(r28, r27);
 1372283:                     r6[4] = r11;
 1372284:                     r11 = function(a0, a1) { // Original name: keyExtractor
 1372285:                         r1 = a1;
 1372286:                         r0 = a0;
 1372287:                         r0 = r0 + r1;
 1372288:                         return r0;
 1372289:                     };
 1372290:                     r6[6] = r11;
 1372291:                     r11 = function(a0) { // Original name: renderSectionHeader, environment: r9
 1372292:                         r1 = a0;
 1372293:                         r1 = r1.section;
 1372294:                         r7 = r1.title;
 1372295:                         r6 = r1.icon;
 1372296:                         r5 = r1.ultimateOnly;
 1372297:                         r2 = _closure0_slot14;
 1372298:                         r3 = r2.jsx;
 1372299:                         r1 = _closure0_slot12;
 1372300:                         r2 = r1.SectionHeader;
 1372301:                         r1 = {'title': null, 'icon': null, 'accentColor': null, 'ultimateOnly': null, 'subscription': null, 'navigation': null};
 1372302:                         r1[0] = r7;
 1372303:                         r1[1] = r6;
 1372304:                         r6 = _closure1_slot18;
 1372305:                         r1[2] = r6;
 1372306:                         r1[3] = r5;
 1372307:                         r5 = _closure1_slot2;
 1372308:                         r5 = r5.subscription;
 1372309:                         r1[4] = r5;
 1372310:                         r4 = _closure1_slot0;
 1372311:                         r1[5] = r4;
 1372312:                         r0 = undefined;
 1372313:                         r1 = r3.bind(r0)(r2, r1);
 1372314:                         return r1;
 1372315:                     };
 1372316:                     r6[7] = r11;
 1372317:                     r11 = function(a0) { // Original name: renderItem, environment: r9
 1372318:                         r1 = a0;
 1372319:                         r5 = r1.item;
 1372320:                         r2 = _closure0_slot14;
 1372321:                         r3 = r2.jsx;
 1372322:                         r2 = _closure0_slot16;
 1372323:                         r1 = {'navigation': null, 'sectionName': null, 'recordings': null, 'accentColor': null, 'title': null, 'setTitle': null, 'description': null, 'setDescription': null, 'emoji': null, 'setEmoji': null, 'selectedRecordingId': null, 'setSelectedRecordingId': null, 'templateCode': null, 'setTemplateCode': null, 'storyToDuplicate': null, 'setStoryToDuplicate': null};
 1372324:                         r6 = _closure1_slot0;
 1372325:                         r1[0] = r6;
 1372326:                         r1[1] = r5;
 1372327:                         r5 = _closure1_slot19;
 1372328:                         r1[2] = r5;
 1372329:                         r5 = _closure1_slot18;
 1372330:                         r1[3] = r5;
 1372331:                         r5 = _closure1_slot4;
 1372332:                         r1[4] = r5;
 1372333:                         r5 = _closure1_slot5;
 1372334:                         r1[5] = r5;
 1372335:                         r5 = _closure1_slot6;
 1372336:                         r1[6] = r5;
 1372337:                         r5 = _closure1_slot7;
 1372338:                         r1[7] = r5;
 1372339:                         r5 = _closure1_slot14;
 1372340:                         r1[8] = r5;
 1372341:                         r5 = _closure1_slot15;
 1372342:                         r1[9] = r5;
 1372343:                         r5 = _closure1_slot8;
 1372344:                         r1[10] = r5;
 1372345:                         r5 = _closure1_slot9;
 1372346:                         r1[11] = r5;
 1372347:                         r5 = _closure1_slot12;
 1372348:                         r1[12] = r5;
 1372349:                         r5 = _closure1_slot13;
 1372350:                         r1[13] = r5;
 1372351:                         r5 = _closure1_slot10;
 1372352:                         r1[14] = r5;
 1372353:                         r4 = _closure1_slot11;
 1372354:                         r1[15] = r4;
 1372355:                         r0 = undefined;
 1372356:                         r1 = r3.bind(r0)(r2, r1);
 1372357:                         return r1;
 1372358:                     };
 1372359:                     r6[8] = r11;
 1372360:                     r10 = function() { // Original name: renderSectionFooter, environment: r10
 1372361:                         r2 = _closure0_slot14;
 1372362:                         r3 = r2.jsx;
 1372363:                         r1 = _closure0_slot11;
 1372364:                         r2 = r1.Divider;
 1372365:                         r1 = {'style': null};
 1372366:                         r4 = {'marginVertical': 5};
 1372367:                         r1[0] = r4;
 1372368:                         r0 = undefined;
 1372369:                         r1 = r3.bind(r0)(r2, r1);
 1372370:                         return r1;
 1372371:                     };
 1372372:                     r6[9] = r10;
 1372373:                     r9 = function() { // Original name: ListFooterComponent, environment: r9
 1372374:                         r15 = _closure0_slot14;
 1372375:                         r4 = r15.jsx;
 1372376:                         r12 = _closure0_slot3;
 1372377:                         r3 = r12.View;
 1372378:                         r2 = {'style': null, 'children': null};
 1372379:                         r5 = {'marginTop': 5, 'marginBottom': 40, 'marginHorizontal': 20};
 1372380:                         r2[0] = r5;
 1372381:                         r7 = r15.jsx;
 1372382:                         r6 = r12.TouchableOpacity;
 1372383:                         r5 = {'disabled': null, 'onPress': null, 'children': null};
 1372384:                         r14 = _closure1_slot16;
 1372385:                         r5[0] = r14;
 1372386:                         r8 = function() { // Original name: onPress, environment: r13
 1372387:                             _fun35732: for(var _fun35732_ip = 0; ; ) switch(_fun35732_ip) {
 1372388: case 0:
 1372389:                                 r4 = _closure1_slot4;
 1372390:                                 if(r4) { _fun35732_ip = 83; continue _fun35732 }
 1372391: case 10:
 1372392:                                 r5 = _closure0_slot3;
 1372393:                                 r7 = r5.Alert;
 1372394:                                 r6 = r7.alert;
 1372395:                                 r5 = _closure0_slot6;
 1372396:                                 r9 = r5.i18n;
 1372397:                                 r8 = r9.t;
 1372398:                                 r5 = 'createStory.titleRequired';
 1372399:                                 r5 = r8.bind(r9)(r5);
 1372400:                                 r3 = _closure0_slot6;
 1372401:                                 r9 = r3.i18n;
 1372402:                                 r8 = r9.t;
 1372403:                                 r3 = 'createStory.titleRequiredMessage';
 1372404:                                 r3 = r8.bind(r9)(r3);
 1372405:                                 r3 = r6.bind(r7)(r5, r3);
 1372406:                                 r1 = undefined;
 1372407:                                 return r1;
 1372408: case 83:
 1372409:                                 r3 = _closure1_slot6;
 1372410:                                 if(r3) { _fun35732_ip = 163; continue _fun35732 }
 1372411: case 90:
 1372412:                                 r6 = _closure0_slot3;
 1372413:                                 r8 = r6.Alert;
 1372414:                                 r7 = r8.alert;
 1372415:                                 r6 = _closure0_slot6;
 1372416:                                 r10 = r6.i18n;
 1372417:                                 r9 = r10.t;
 1372418:                                 r6 = 'createStory.descriptionRequired';
 1372419:                                 r6 = r9.bind(r10)(r6);
 1372420:                                 r5 = _closure0_slot6;
 1372421:                                 r10 = r5.i18n;
 1372422:                                 r9 = r10.t;
 1372423:                                 r5 = 'createStory.descriptionRequiredMessage';
 1372424:                                 r5 = r9.bind(r10)(r5);
 1372425:                                 r5 = r7.bind(r8)(r6, r5);
 1372426:                                 r1 = undefined;
 1372427:                                 return r1;
 1372428: case 163:
 1372429:                                 r7 = {'title': null, 'description': null, 'emoji': null, 'themeColour': null};
 1372430:                                 r7[0] = r4;
 1372431:                                 r7[1] = r3;
 1372432:                                 r3 = _closure1_slot14;
 1372433:                                 r7[2] = r3;
 1372434:                                 r3 = _closure1_slot18;
 1372435:                                 r7[3] = r3;
 1372436:                                 r3 = _closure0_slot9;
 1372437:                                 r6 = r3.createStory;
 1372438:                                 r5 = _closure1_slot20;
 1372439:                                 r8 = _closure1_slot12;
 1372440:                                 r3 = r8.length;
 1372441:                                 r1 = undefined;
 1372442:                                 r0 = 10;
 1372443:                                 r4 = undefined;
 1372444:                                 if(!(r3 === r0)) { _fun35732_ip = 239; continue _fun35732 }
 1372445: case 230:
 1372446:                                 r3 = r8.toLowerCase;
 1372447:                                 r4 = r3.bind(r8)();
 1372448: case 239:
 1372449:                                 r12 = _closure1_slot17;
 1372450:                                 r11 = function(a0) { // Environment: r2
 1372451:                                     r1 = a0;
 1372452:                                     var _closure1_slot0 = r1;
 1372453:                                     r5 = _closure1_slot3;
 1372454:                                     r0 = undefined;
 1372455:                                     r4 = function(a0) { // Environment: r4
 1372456:                                         r2 = _closure0_slot7;
 1372457:                                         r3 = r2.getStories;
 1372458:                                         r1 = undefined;
 1372459:                                         r2 = a0;
 1372460:                                         r6 = r3.bind(r1)(r2);
 1372461:                                         r2 = {'stories': null};
 1372462:                                         r3 = new Array(1);
 1372463:                                         r5 = 0;
 1372464:                                         r7 = r3;
 1372465:                                         r0 = arraySpread(r8, r7, r6);
 1372466:                                         r4 = _closure1_slot0;
 1372467:                                         r3[0] = r4;
 1372468:                                         r2[0] = r3;
 1372469:                                         return r2;
 1372470:                                     };
 1372471:                                     r4 = r5.bind(r0)(r4);
 1372472:                                     r3 = _closure0_slot10;
 1372473:                                     r3 = r3.navigateToStoryResetNav;
 1372474:                                     r2 = _closure1_slot0;
 1372475:                                     r1 = r1.storyId;
 1372476:                                     r1 = r3.bind(r0)(r2, r1);
 1372477:                                     return r0;
 1372478:                                 };
 1372479:                                 r16 = undefined;
 1372480:                                 r15 = r5;
 1372481:                                 r14 = r7;
 1372482:                                 r13 = r4;
 1372483:                                 r2 = r17[r6](r16, r15, r14, r13, r12, r11);
 1372484:                                 return r1;
 1372485:                             }
 1372486:                         };
 1372487:                         r5[1] = r8;
 1372488:                         r10 = r15.jsxs;
 1372489:                         r9 = r12.View;
 1372490:                         r8 = {'style': null, 'children': null};
 1372491:                         r11 = {'backgroundColor': null, 'borderRadius': 50, 'width': '100%', 'paddingVertical': 15, 'alignItems': 'center', 'justifyContent': 'center', 'alignSelf': 'center', 'marginTop': 10};
 1372492:                         r13 = _closure1_slot18;
 1372493:                         r11[0] = r13;
 1372494:                         r8[0] = r11;
 1372495:                         r13 = _closure0_slot10;
 1372496:                         r16 = r13.renderIf;
 1372497:                         r1 = !r14;
 1372498:                         r19 = r15.jsx;
 1372499:                         r18 = r12.Text;
 1372500:                         r11 = {'style': null, 'children': null};
 1372501:                         r21 = {'fontSize': 20, 'color': null, 'fontFamily': null};
 1372502:                         r17 = _closure0_slot5;
 1372503:                         r22 = r17.default;
 1372504:                         r22 = r22.white;
 1372505:                         r21[1] = r22;
 1372506:                         r22 = r17.default;
 1372507:                         r22 = r22.boldFont;
 1372508:                         r21[2] = r22;
 1372509:                         r11[0] = r21;
 1372510:                         r20 = _closure0_slot6;
 1372511:                         r22 = r20.i18n;
 1372512:                         r21 = r22.t;
 1372513:                         r20 = 'createStory.createButton';
 1372514:                         r20 = r21.bind(r22)(r20);
 1372515:                         r11[1] = r20;
 1372516:                         r0 = undefined;
 1372517:                         r11 = r19.bind(r0)(r18, r11);
 1372518:                         r16 = r16.bind(r0)(r1, r11);
 1372519:                         r11 = new Array(2);
 1372520:                         r11[0] = r16;
 1372521:                         r13 = r13.renderIf;
 1372522:                         r16 = r15.jsx;
 1372523:                         r15 = r12.ActivityIndicator;
 1372524:                         r12 = {'size': 22, 'color': null};
 1372525:                         r17 = r17.default;
 1372526:                         r17 = r17.white;
 1372527:                         r12[1] = r17;
 1372528:                         r12 = r16.bind(r0)(r15, r12);
 1372529:                         r12 = r13.bind(r0)(r14, r12);
 1372530:                         r11[1] = r12;
 1372531:                         r8[1] = r11;
 1372532:                         r8 = r10.bind(r0)(r9, r8);
 1372533:                         r5[2] = r8;
 1372534:                         r5 = r7.bind(r0)(r6, r5);
 1372535:                         r2[1] = r5;
 1372536:                         r2 = r4.bind(r0)(r3, r2);
 1372537:                         return r2;
 1372538:                     };
 1372539:                     r6[10] = r9;
 1372540:                     r6 = r8.bind(r3)(r7, r6);
 1372541:                     return r6;
 1372542:                 }
 1372543:             };
 1372544:             var _closure0_slot18 = r1;
 1372545:             r8 = global;
 1372546:             r7 = r8.Object;
 1372547:             r6 = r7.defineProperty;
 1372548:             r5 = '__esModule';
 1372549:             r1 = {'value': true};
 1372550:             r1 = r6.bind(r7)(r9, r5, r1);
 1372551:             r7 = r8.Object;
 1372552:             r6 = r7.defineProperty;
 1372553:             r5 = {'enumerable': true, 'get': null};
 1372554:             r1 = function() { // Original name: get, environment: r2
 1372555:                 r0 = _closure0_slot18;
 1372556:                 return r0;
 1372557:             };
 1372558:             r5[1] = r1;
 1372559:             r1 = 'default';
 1372560:             r1 = r6.bind(r7)(r9, r1, r5);
 1372561:             r1 = r3[r0];
 1372562:             r0 = undefined;
 1372563:             r6 = r4.bind(r0)(r1);
 1372564:             if(!r6) { _fun2924_ip = 140; continue _fun2924 }
 1372565: case 129:
 1372566:             r5 = r6.__esModule;
 1372567:             r1 = r6;
 1372568:             if(r5) { _fun2924_ip = 153; continue _fun2924 }
 1372569: case 140:
 1372570:             r5 = {'default': null};
 1372571:             r5[0] = r6;
 1372572:             r1 = r5;
 1372573: case 153:
 1372574:             var _closure0_slot0 = r1;
 1372575:             r1 = r3[r1];
 1372576:             r6 = r4.bind(r0)(r1);
 1372577:             if(!r6) { _fun2924_ip = 180; continue _fun2924 }
 1372578: case 169:
 1372579:             r5 = r6.__esModule;
 1372580:             r1 = r6;
 1372581:             if(r5) { _fun2924_ip = 193; continue _fun2924 }
 1372582: case 180:
 1372583:             r5 = {'default': null};
 1372584:             r5[0] = r6;
 1372585:             r1 = r5;
 1372586: case 193:
 1372587:             var _closure0_slot1 = r1;
 1372588:             r1 = r3[r2];
 1372589:             r6 = r4.bind(r0)(r1);
 1372590:             var _closure0_slot0 = r6;
 1372591:             var _closure0_slot1 = r0;
 1372592:             if(!r6) { _fun2924_ip = 231; continue _fun2924 }
 1372593: case 220:
 1372594:             r5 = r6.__esModule;
 1372595:             r1 = r6;
 1372596:             if(r5) { _fun2924_ip = 280; continue _fun2924 }
 1372597: case 231:
 1372598:             r5 = {};
 1372599:             _closure0_slot1 = r5;
 1372600:             if(!r6) { _fun2924_ip = 271; continue _fun2924 }
 1372601: case 240:
 1372602:             r9 = r8.Object;
 1372603:             r8 = r9.keys;
 1372604:             r9 = r8.bind(r9)(r6);
 1372605:             r8 = r9.forEach;
 1372606:             r7 = function(a0) { // Environment: r7
 1372607:                 _fun29945: for(var _fun29945_ip = 0; ; ) switch(_fun29945_ip) {
 1372608: case 0:
 1372609:                     r5 = a0;
 1372610:                     var _closure1_slot0 = r5;
 1372611:                     r1 = 'default';
 1372612:                     if(!(r5 !== r1)) { _fun29945_ip = 96; continue _fun29945 }
 1372613: case 18:
 1372614:                     r3 = global;
 1372615:                     r6 = r3.Object;
 1372616:                     r4 = r6.getOwnPropertyDescriptor;
 1372617:                     r1 = _closure0_slot0;
 1372618:                     r1 = r4.bind(r6)(r1, r5);
 1372619:                     r4 = r3.Object;
 1372620:                     r3 = r4.defineProperty;
 1372621:                     r2 = _closure0_slot1;
 1372622:                     r6 = r1.get;
 1372623:                     if(r6) { _fun29945_ip = 85; continue _fun29945 }
 1372624: case 67:
 1372625:                     r6 = {'enumerable': true, 'get': null};
 1372626:                     r7 = function() { // Original name: get, environment: r7
 1372627:                         r1 = _closure0_slot0;
 1372628:                         r0 = _closure1_slot0;
 1372629:                         r0 = r1[r0];
 1372630:                         return r0;
 1372631:                     };
 1372632:                     r6[1] = r7;
 1372633:                     r1 = r6;
 1372634: case 85:
 1372635:                     r1 = r3.bind(r4)(r2, r5, r1);
 1372636:                     r0 = undefined;
 1372637:                     return r0;
 1372638: case 96:
 1372639:                     r0 = undefined;
 1372640:                     return r0;
 1372641:                 }
 1372642:             };
 1372643:             r7 = r8.bind(r9)(r7);
 1372644: case 271:
 1372645:             r5['default'] = r6;
 1372646:             r1 = r5;
 1372647: case 280:
 1372648:             var _closure0_slot2 = r1;
 1372649:             r1 = r3[r3];
 1372650:             r1 = r4.bind(r0)(r1);
 1372651:             var _closure0_slot3 = r1;
 1372652:             r5 = r3[r4];
 1372653:             r7 = r4.bind(r0)(r5);
 1372654:             if(!r7) { _fun2924_ip = 320; continue _fun2924 }
 1372655: case 309:
 1372656:             r6 = r7.__esModule;
 1372657:             r5 = r7;
 1372658:             if(r6) { _fun2924_ip = 333; continue _fun2924 }
 1372659: case 320:
 1372660:             r6 = {'default': null};
 1372661:             r6[0] = r7;
 1372662:             r5 = r6;
 1372663: case 333:
 1372664:             var _closure0_slot4 = r5;
 1372665:             r5 = r3[r5];
 1372666:             r7 = r4.bind(r0)(r5);
 1372667:             if(!r7) { _fun2924_ip = 360; continue _fun2924 }
 1372668: case 349:
 1372669:             r5 = r7.__esModule;
 1372670:             r6 = r7;
 1372671:             if(r5) { _fun2924_ip = 373; continue _fun2924 }
 1372672: case 360:
 1372673:             r5 = {'default': null};
 1372674:             r5[0] = r7;
 1372675:             r6 = r5;
 1372676: case 373:
 1372677:             var _closure0_slot5 = r6;
 1372678:             r5 = r3[r6];
 1372679:             r5 = r4.bind(r0)(r5);
 1372680:             var _closure0_slot6 = r5;
 1372681:             r5 = r3[r7];
 1372682:             r5 = r4.bind(r0)(r5);
 1372683:             var _closure0_slot7 = r5;
 1372684:             r5 = r3[r8];
 1372685:             r5 = r4.bind(r0)(r5);
 1372686:             var _closure0_slot8 = r5;
 1372687:             r5 = r3[r9];
 1372688:             r5 = r4.bind(r0)(r5);
 1372689:             var _closure0_slot9 = r5;
 1372690:             r5 = r3[r10];
 1372691:             r5 = r4.bind(r0)(r5);
 1372692:             var _closure0_slot10 = r5;
 1372693:             r5 = r3[r11];
 1372694:             r5 = r4.bind(r0)(r5);
 1372695:             var _closure0_slot11 = r5;
 1372696:             r5 = r3[r12];
 1372697:             r5 = r4.bind(r0)(r5);
 1372698:             var _closure0_slot12 = r5;
 1372699:             r5 = r3[r13];
 1372700:             r5 = r4.bind(r0)(r5);
 1372701:             var _closure0_slot13 = r5;
 1372702:             r3 = r3[r14];
 1372703:             r3 = r4.bind(r0)(r3);
 1372704:             var _closure0_slot14 = r3;
 1372705:             r4 = r1.StyleSheet;
 1372706:             r3 = r4.create;
 1372707:             r1 = {'item': null, 'title': null, 'subtitle': null, 'titleText': null, 'bodyText': null, 'textInput': null};
 1372708:             r5 = {'paddingVertical': 12, 'paddingHorizontal': 10, 'borderBottomWidth': 1, 'borderBottomColor': null, 'flexDirection': 'row', 'alignItems': 'center'};
 1372709:             r7 = r6.default;
 1372710:             r7 = r7.grey5;
 1372711:             r5[3] = r7;
 1372712:             r1[0] = r5;
 1372713:             r5 = {'fontSize': 20, 'fontFamily': null};
 1372714:             r7 = r6.default;
 1372715:             r7 = r7.boldFont;
 1372716:             r5[1] = r7;
 1372717:             r1[1] = r5;
 1372718:             r5 = {'fontSize': 16, 'fontFamily': null};
 1372719:             r7 = r6.default;
 1372720:             r7 = r7.boldFont;
 1372721:             r5[1] = r7;
 1372722:             r1[2] = r5;
 1372723:             r5 = {'paddingLeft': 20, 'fontSize': 20, 'fontFamily': null};
 1372724:             r7 = r6.default;
 1372725:             r7 = r7.boldFont;
 1372726:             r5[2] = r7;
 1372727:             r1[3] = r5;
 1372728:             r5 = {'fontSize': 15, 'color': null, 'fontFamily': null};
 1372729:             r7 = r6.default;
 1372730:             r7 = r7.grey3;
 1372731:             r5[1] = r7;
 1372732:             r7 = r6.default;
 1372733:             r7 = r7.regularFont;
 1372734:             r5[2] = r7;
 1372735:             r1[4] = r5;
 1372736:             r5 = {'fontSize': 15, 'color': null, 'fontFamily': null, 'paddingTop': 10, 'paddingBottom': 10, 'paddingHorizontal': 15};
 1372737:             r7 = r6.default;
 1372738:             r7 = r7.darkGrey5;
 1372739:             r5[1] = r7;
 1372740:             r6 = r6.default;
 1372741:             r6 = r6.regularFont;
 1372742:             r5[2] = r6;
 1372743:             r1[5] = r5;
 1372744:             r1 = r3.bind(r4)(r1);
 1372745:             var _closure0_slot19 = r1;
 1372746:             return r0;
 1372747:         }
 1372748:     };
 1372749:     r3 = r8.bind(r2)(r3, r7, r6);
 1372750:     r8 = r0.__d;
 1372751:     r7 = 2918;
 1372752:     r6 = [53, 295, 1319, 615, 2919, 230];
 1372753:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
 1372754:         _fun2925: for(var _fun2925_ip = 0; ; ) switch(_fun2925_ip) {
 1372755: case 0:
 1372756:             r6 = a1;
 1372757:             r4 = a5;
 1372758:             r5 = a6;
 1372759:             r2 = function(a0) { // Original name: EmojiPicker, environment: r3
 1372760:                 _fun20975: for(var _fun20975_ip = 0; ; ) switch(_fun20975_ip) {
 1372761: case 0:
 1372762:                     r5 = a0;
 1372763:                     r6 = r5.open;
 1372764:                     var _closure1_slot0 = r6;
 1372765:                     r7 = r5.onClose;
 1372766:                     var _closure1_slot1 = r7;
 1372767:                     r5 = r5.onEmojiSelected;
 1372768:                     var _closure1_slot2 = r5;
 1372769:                     r1 = undefined;
 1372770:                     var _closure1_slot3 = r1;
 1372771:                     var _closure1_slot4 = r1;
 1372772:                     var _closure1_slot5 = r1;
 1372773:                     var _closure1_slot6 = r1;
 1372774:                     var _closure1_slot7 = r1;
 1372775:                     var _closure1_slot8 = r1;
 1372776:                     var _closure1_slot9 = r1;
 1372777:                     var _closure1_slot10 = r1;
 1372778:                     var _closure1_slot11 = r1;
 1372779:                     var _closure1_slot12 = r1;
 1372780:                     var _closure1_slot13 = r1;
 1372781:                     var _closure1_slot14 = r1;
 1372782:                     r5 = _closure0_slot0;
 1372783:                     r7 = r5.useState;
 1372784:                     r2 = !r6;
 1372785:                     r2 = !r2;
 1372786:                     r8 = r7.bind(r1)(r2);
 1372787:                     r10 = r8;
 1372788:                     r7 = r10[Symbol.iterator];
 1372789:                     r10 = r7().next;
 1372790:                     r8 = r10;
 1372791:                     r8 = r8().value;
 1372792:                     r9 = r7;
 1372793:                     r2 = r9 === r1;
 1372794:                     r9 = undefined;
 1372795:                     if(r2) { _fun20975_ip = 137; continue _fun20975 }
 1372796: case 134:
 1372797:                     r9 = r8;
 1372798: case 137:
 1372799:                     _closure1_slot3 = r9;
 1372800:                     r8 = undefined;
 1372801:                     if(r2) { _fun20975_ip = 171; continue _fun20975 }
 1372802: case 146:
 1372803:                     r10 = r10().value;
 1372804:                     r11 = r7;
 1372805:                     r3 = r11 === r1;
 1372806:                     r8 = undefined;
 1372807:                     r2 = r3;
 1372808:                     if(r3) { _fun20975_ip = 171; continue _fun20975 }
 1372809: case 165:
 1372810:                     r8 = r10;
 1372811:                     r2 = r3;
 1372812: case 171:
 1372813:                     _closure1_slot4 = r8;
 1372814:                     if(r2) { _fun20975_ip = 181; continue _fun20975 }
 1372815: case 178:
 1372816:                     r7.return();
 1372817: case 181:
 1372818:                     r8 = r5.useRef;
 1372819:                     r16 = _closure0_slot1;
 1372820:                     r7 = r16.Animated;
 1372821:                     r7 = r7.Value;
 1372822:                     r10 = Object.create(r7.prototype);
 1372823:                     r37 = 0;
 1372824:                     r38 = r10;
 1372825:                     r7 = new r39[r7](r38, r37);
 1372826:                     r7 = r7 instanceof Object ? r7 : r10;
 1372827:                     r7 = r8.bind(r1)(r7);
 1372828:                     r18 = r7.current;
 1372829:                     _closure1_slot5 = r18;
 1372830:                     r8 = r5.useRef;
 1372831:                     r7 = r16.Animated;
 1372832:                     r11 = r7.Value;
 1372833:                     r37 = _closure0_slot5;
 1372834:                     r10 = Object.create(r11.prototype);
 1372835:                     r38 = r10;
 1372836:                     r7 = new r39[r11](r38, r37);
 1372837:                     r7 = r7 instanceof Object ? r7 : r10;
 1372838:                     r7 = r8.bind(r1)(r7);
 1372839:                     r22 = r7.current;
 1372840:                     _closure1_slot6 = r22;
 1372841:                     r7 = r5.useRef;
 1372842:                     r2 = false;
 1372843:                     r7 = r7.bind(r1)(r2);
 1372844:                     _closure1_slot7 = r7;
 1372845:                     r7 = r5.useRef;
 1372846:                     r7 = r7.bind(r1)(r2);
 1372847:                     _closure1_slot8 = r7;
 1372848:                     r7 = r5.useState;
 1372849:                     r2 = null;
 1372850:                     r8 = r7.bind(r1)(r2);
 1372851:                     r10 = r8;
 1372852:                     r7 = r10[Symbol.iterator];
 1372853:                     r10 = r7().next;
 1372854:                     r8 = r10;
 1372855:                     r8 = r8().value;
 1372856:                     r11 = r7;
 1372857:                     r3 = r11 === r1;
 1372858:                     r27 = undefined;
 1372859:                     if(r3) { _fun20975_ip = 351; continue _fun20975 }
 1372860: case 348:
 1372861:                     r27 = r8;
 1372862: case 351:
 1372863:                     r8 = undefined;
 1372864:                     if(r3) { _fun20975_ip = 381; continue _fun20975 }
 1372865: case 356:
 1372866:                     r10 = r10().value;
 1372867:                     r11 = r7;
 1372868:                     r4 = r11 === r1;
 1372869:                     r8 = undefined;
 1372870:                     r3 = r4;
 1372871:                     if(r4) { _fun20975_ip = 381; continue _fun20975 }
 1372872: case 375:
 1372873:                     r8 = r10;
 1372874:                     r3 = r4;
 1372875: case 381:
 1372876:                     _closure1_slot9 = r8;
 1372877:                     if(r3) { _fun20975_ip = 391; continue _fun20975 }
 1372878: case 388:
 1372879:                     r7.return();
 1372880: case 391:
 1372881:                     r7 = r16.useWindowDimensions;
 1372882:                     r7 = r7.bind(r1)();
 1372883:                     r10 = r7.width;
 1372884:                     r7 = global;
 1372885:                     r8 = r7.Math;
 1372886:                     r7 = r8.floor;
 1372887:                     r0 = 24;
 1372888:                     r0 = r10 - r0;
 1372889:                     r3 = _closure0_slot8;
 1372890:                     r0 = r0 / r3;
 1372891:                     r7 = r7.bind(r8)(r0);
 1372892:                     _closure1_slot10 = r7;
 1372893:                     r10 = r5.useMemo;
 1372894:                     r8 = new Array(1);
 1372895:                     r8[0] = r7;
 1372896:                     r7 = function() { // Environment: r19
 1372897:                         r2 = _closure1_slot10;
 1372898:                         var _closure1_slot0 = r2;
 1372899:                         r3 = new Array(0);
 1372900:                         var _closure1_slot1 = r3;
 1372901:                         r2 = new Array(0);
 1372902:                         var _closure1_slot2 = r2;
 1372903:                         r0 = 0;
 1372904:                         var _closure1_slot3 = r0;
 1372905:                         r5 = _closure0_slot6;
 1372906:                         r4 = r5.forEach;
 1372907:                         r1 = function(a0) { // Environment: r1
 1372908:                             _fun29960: for(var _fun29960_ip = 0; ; ) switch(_fun29960_ip) {
 1372909: case 0:
 1372910:                                 r8 = a0;
 1372911:                                 r5 = {'key': null, 'title': null};
 1372912:                                 r6 = r8.title;
 1372913:                                 r7 = global;
 1372914:                                 r3 = r7.HermesInternal;
 1372915:                                 r4 = r3.concat;
 1372916:                                 r3 = 'title:';
 1372917:                                 r3 = r4.bind(r3)(r6);
 1372918:                                 r5[0] = r3;
 1372919:                                 r3 = r8.title;
 1372920:                                 r5[1] = r3;
 1372921:                                 r2 = _closure0_slot9;
 1372922:                                 r4 = _closure1_slot1;
 1372923:                                 r3 = r4.push;
 1372924:                                 r3 = r3.bind(r4)(r5);
 1372925:                                 r5 = _closure1_slot2;
 1372926:                                 r4 = r5.push;
 1372927:                                 r3 = {'length': null, 'offset': null};
 1372928:                                 r3[0] = r2;
 1372929:                                 r10 = _closure1_slot3;
 1372930:                                 r3[1] = r10;
 1372931:                                 r3 = r4.bind(r5)(r3);
 1372932:                                 r3 = _closure1_slot3;
 1372933:                                 r3 = r3 + r2;
 1372934:                                 _closure1_slot3 = r3;
 1372935:                                 r3 = r8.emojis;
 1372936:                                 r3 = r3.length;
 1372937:                                 r0 = 0;
 1372938:                                 r2 = r0 < r3;
 1372939:                                 r5 = ':';
 1372940:                                 r4 = '';
 1372941:                                 if(!r2) { _fun29960_ip = 293; continue _fun29960 }
 1372942: case 148:
 1372943:                                 r12 = {'key': null, 'emojis': null};
 1372944:                                 r10 = r8.title;
 1372945:                                 r3 = r7.HermesInternal;
 1372946:                                 r3 = r3.concat;
 1372947:                                 r3 = r3.bind(r4)(r10, r5, r0);
 1372948:                                 r12[0] = r3;
 1372949:                                 r10 = r8.emojis;
 1372950:                                 r3 = r10.slice;
 1372951:                                 r2 = _closure0_slot8;
 1372952:                                 r1 = r0 + r2;
 1372953:                                 r3 = r3.bind(r10)(r0, r1);
 1372954:                                 r12[1] = r3;
 1372955:                                 r10 = _closure1_slot0;
 1372956:                                 r11 = _closure1_slot1;
 1372957:                                 r3 = r11.push;
 1372958:                                 r3 = r3.bind(r11)(r12);
 1372959:                                 r12 = _closure1_slot2;
 1372960:                                 r11 = r12.push;
 1372961:                                 r3 = {'length': null, 'offset': null};
 1372962:                                 r3[0] = r10;
 1372963:                                 r13 = _closure1_slot3;
 1372964:                                 r3[1] = r13;
 1372965:                                 r3 = r11.bind(r12)(r3);
 1372966:                                 r3 = _closure1_slot3;
 1372967:                                 r3 = r3 + r10;
 1372968:                                 _closure1_slot3 = r3;
 1372969:                                 r3 = r8.emojis;
 1372970:                                 r3 = r3.length;
 1372971:                                 r0 = r1;
 1372972:                                 if(r0 < r3) { _fun29960_ip = 148; continue _fun29960 }
 1372973: case 293:
 1372974:                                 r2 = undefined;
 1372975:                                 return r2;
 1372976:                             }
 1372977:                         };
 1372978:                         r1 = r4.bind(r5)(r1);
 1372979:                         r1 = {'rows': null, 'offsets': null};
 1372980:                         r1[0] = r3;
 1372981:                         r1[1] = r2;
 1372982:                         return r1;
 1372983:                     };
 1372984:                     r7 = r10.bind(r1)(r7, r8);
 1372985:                     r20 = r7.rows;
 1372986:                     r7 = r7.offsets;
 1372987:                     _closure1_slot11 = r7;
 1372988:                     r8 = function() { // Original name: startOpenAnimation, environment: r19
 1372989:                         _fun29962: for(var _fun29962_ip = 0; ; ) switch(_fun29962_ip) {
 1372990: case 0:
 1372991:                             r3 = _closure1_slot8;
 1372992:                             r4 = r3.current;
 1372993:                             if(r4) { _fun29962_ip = 230; continue _fun29962 }
 1372994: case 18:
 1372995:                             r1 = true;
 1372996:                             r3['current'] = r1;
 1372997:                             r7 = _closure1_slot5;
 1372998:                             r3 = r7.setValue;
 1372999:                             r0 = 0;
 1373000:                             r3 = r3.bind(r7)(r0);
 1373001:                             r8 = _closure1_slot6;
 1373002:                             r4 = r8.setValue;
 1373003:                             r3 = _closure0_slot5;
 1373004:                             r3 = r4.bind(r8)(r3);
 1373005:                             r9 = _closure0_slot1;
 1373006:                             r4 = r9.Animated;
 1373007:                             r3 = r4.parallel;
 1373008:                             r6 = r9.Animated;
 1373009:                             r5 = r6.timing;
 1373010:                             r2 = {'toValue': 0.5, 'duration': 260, 'easing': null, 'useNativeDriver': true};
 1373011:                             r12 = r9.Easing;
 1373012:                             r11 = r12.out;
 1373013:                             r10 = r9.Easing;
 1373014:                             r10 = r10.ease;
 1373015:                             r10 = r11.bind(r12)(r10);
 1373016:                             r2[2] = r10;
 1373017:                             r5 = r5.bind(r6)(r7, r2);
 1373018:                             r2 = new Array(2);
 1373019:                             r2[0] = r5;
 1373020:                             r7 = r9.Animated;
 1373021:                             r6 = r7.timing;
 1373022:                             r5 = {'toValue': 0, 'duration': 320, 'easing': null, 'useNativeDriver': true};
 1373023:                             r11 = r9.Easing;
 1373024:                             r10 = r11.out;
 1373025:                             r9 = r9.Easing;
 1373026:                             r9 = r9.cubic;
 1373027:                             r9 = r10.bind(r11)(r9);
 1373028:                             r5[2] = r9;
 1373029:                             r5 = r6.bind(r7)(r8, r5);
 1373030:                             r2[1] = r5;
 1373031:                             r3 = r3.bind(r4)(r2);
 1373032:                             r2 = r3.start;
 1373033:                             r2 = r2.bind(r3)();
 1373034:                             r1 = undefined;
 1373035:                             return r1;
 1373036: case 230:
 1373037:                             r1 = undefined;
 1373038:                             return r1;
 1373039:                         }
 1373040:                     };
 1373041:                     _closure1_slot12 = r8;
 1373042:                     r10 = r5.useEffect;
 1373043:                     r7 = new Array(1);
 1373044:                     r7[0] = r6;
 1373045:                     r6 = function() { // Environment: r19
 1373046:                         _fun29963: for(var _fun29963_ip = 0; ; ) switch(_fun29963_ip) {
 1373047: case 0:
 1373048:                             r4 = _closure1_slot0;
 1373049:                             if(r4) { _fun29963_ip = 43; continue _fun29963 }
 1373050: case 10:
 1373051:                             r4 = _closure1_slot3;
 1373052:                             if(!r4) { _fun29963_ip = 39; continue _fun29963 }
 1373053: case 17:
 1373054:                             r4 = _closure1_slot7;
 1373055:                             r4 = r4.current;
 1373056:                             if(r4) { _fun29963_ip = 39; continue _fun29963 }
 1373057: case 29:
 1373058:                             r4 = _closure1_slot13;
 1373059:                             r1 = undefined;
 1373060:                             r1 = r4.bind(r1)();
 1373061: case 39:
 1373062:                             r1 = undefined;
 1373063:                             return r1;
 1373064: case 43:
 1373065:                             r6 = _closure1_slot9;
 1373066:                             r2 = null;
 1373067:                             r1 = undefined;
 1373068:                             r6 = r6.bind(r1)(r2);
 1373069:                             r6 = _closure1_slot8;
 1373070:                             r2 = false;
 1373071:                             r6['current'] = r2;
 1373072:                             r6 = _closure1_slot4;
 1373073:                             r3 = true;
 1373074:                             r6 = r6.bind(r1)(r3);
 1373075:                             r6 = _closure1_slot7;
 1373076:                             r6['current'] = r2;
 1373077:                             r7 = _closure1_slot5;
 1373078:                             r6 = r7.setValue;
 1373079:                             r0 = 0;
 1373080:                             r6 = r6.bind(r7)(r0);
 1373081:                             r8 = _closure1_slot6;
 1373082:                             r7 = r8.setValue;
 1373083:                             r6 = _closure0_slot5;
 1373084:                             r6 = r7.bind(r8)(r6);
 1373085:                             r6 = global;
 1373086:                             r6 = r6.setTimeout;
 1373087:                             r0 = 40;
 1373088:                             r5 = function() { // Environment: r5
 1373089:                                 r2 = _closure1_slot12;
 1373090:                                 r0 = undefined;
 1373091:                                 r1 = r2.bind(r0)();
 1373092:                                 return r0;
 1373093:                             };
 1373094:                             r5 = r6.bind(r1)(r5, r0);
 1373095:                             var _closure2_slot0 = r5;
 1373096:                             r4 = function() { // Environment: r4
 1373097:                                 r1 = global;
 1373098:                                 r2 = r1.clearTimeout;
 1373099:                                 r1 = _closure2_slot0;
 1373100:                                 r0 = undefined;
 1373101:                                 r1 = r2.bind(r0)(r1);
 1373102:                                 return r1;
 1373103:                             };
 1373104:                             return r4;
 1373105:                         }
 1373106:                     };
 1373107:                     r6 = r10.bind(r1)(r6, r7);
 1373108:                     r30 = function() { // Original name: handleClose, environment: r19
 1373109:                         _fun29964: for(var _fun29964_ip = 0; ; ) switch(_fun29964_ip) {
 1373110: case 0:
 1373111:                             r2 = _closure1_slot7;
 1373112:                             r3 = r2.current;
 1373113:                             if(r3) { _fun29964_ip = 228; continue _fun29964 }
 1373114: case 18:
 1373115:                             r0 = true;
 1373116:                             r2['current'] = r0;
 1373117:                             r2 = _closure1_slot8;
 1373118:                             r0 = false;
 1373119:                             r2['current'] = r0;
 1373120:                             r9 = _closure0_slot1;
 1373121:                             r4 = r9.Animated;
 1373122:                             r3 = r4.parallel;
 1373123:                             r7 = r9.Animated;
 1373124:                             r6 = r7.timing;
 1373125:                             r5 = _closure1_slot5;
 1373126:                             r2 = {'toValue': 0, 'duration': 160, 'easing': null, 'useNativeDriver': true};
 1373127:                             r12 = r9.Easing;
 1373128:                             r11 = r12.in;
 1373129:                             r8 = r9.Easing;
 1373130:                             r8 = r8.ease;
 1373131:                             r8 = r11.bind(r12)(r8);
 1373132:                             r2[2] = r8;
 1373133:                             r5 = r6.bind(r7)(r5, r2);
 1373134:                             r2 = new Array(2);
 1373135:                             r2[0] = r5;
 1373136:                             r8 = r9.Animated;
 1373137:                             r7 = r8.timing;
 1373138:                             r6 = _closure1_slot6;
 1373139:                             r5 = {'toValue': null, 'duration': 200, 'easing': null, 'useNativeDriver': true};
 1373140:                             r10 = _closure0_slot5;
 1373141:                             r5[0] = r10;
 1373142:                             r11 = r9.Easing;
 1373143:                             r10 = r11.in;
 1373144:                             r9 = r9.Easing;
 1373145:                             r9 = r9.cubic;
 1373146:                             r9 = r10.bind(r11)(r9);
 1373147:                             r5[2] = r9;
 1373148:                             r5 = r7.bind(r8)(r6, r5);
 1373149:                             r2[1] = r5;
 1373150:                             r3 = r3.bind(r4)(r2);
 1373151:                             r2 = r3.start;
 1373152:                             r1 = function() { // Environment: r1
 1373153:                                 _fun35735: for(var _fun35735_ip = 0; ; ) switch(_fun35735_ip) {
 1373154: case 0:
 1373155:                                     r3 = _closure1_slot4;
 1373156:                                     r0 = false;
 1373157:                                     r1 = undefined;
 1373158:                                     r3 = r3.bind(r1)(r0);
 1373159:                                     r3 = _closure1_slot7;
 1373160:                                     r3['current'] = r0;
 1373161:                                     r2 = _closure1_slot1;
 1373162:                                     r0 = null;
 1373163:                                     if(!(r2 != r0)) { _fun35735_ip = 40; continue _fun35735 }
 1373164: case 36:
 1373165:                                     r2 = r2.bind(r1)();
 1373166: case 40:
 1373167:                                     return r1;
 1373168:                                 }
 1373169:                             };
 1373170:                             r1 = r2.bind(r3)(r1);
 1373171:                             r0 = undefined;
 1373172:                             return r0;
 1373173: case 228:
 1373174:                             r0 = undefined;
 1373175:                             return r0;
 1373176:                         }
 1373177:                     };
 1373178:                     _closure1_slot13 = r30;
 1373179:                     r6 = function(a0) { // Original name: handleSelect, environment: r19
 1373180:                         _fun29965: for(var _fun29965_ip = 0; ; ) switch(_fun29965_ip) {
 1373181: case 0:
 1373182:                             r2 = a0;
 1373183:                             var _closure2_slot0 = r2;
 1373184:                             if(!r2) { _fun29965_ip = 244; continue _fun29965 }
 1373185: case 16:
 1373186:                             r2 = _closure1_slot7;
 1373187:                             r3 = r2.current;
 1373188:                             if(r3) { _fun29965_ip = 244; continue _fun29965 }
 1373189: case 34:
 1373190:                             r0 = true;
 1373191:                             r2['current'] = r0;
 1373192:                             r2 = _closure1_slot8;
 1373193:                             r0 = false;
 1373194:                             r2['current'] = r0;
 1373195:                             r9 = _closure0_slot1;
 1373196:                             r4 = r9.Animated;
 1373197:                             r3 = r4.parallel;
 1373198:                             r8 = r9.Animated;
 1373199:                             r7 = r8.timing;
 1373200:                             r6 = _closure1_slot5;
 1373201:                             r2 = {'toValue': 0, 'duration': 160, 'easing': null, 'useNativeDriver': true};
 1373202:                             r13 = r9.Easing;
 1373203:                             r12 = r13.in;
 1373204:                             r11 = r9.Easing;
 1373205:                             r11 = r11.ease;
 1373206:                             r11 = r12.bind(r13)(r11);
 1373207:                             r2[2] = r11;
 1373208:                             r6 = r7.bind(r8)(r6, r2);
 1373209:                             r2 = new Array(2);
 1373210:                             r2[0] = r6;
 1373211:                             r8 = r9.Animated;
 1373212:                             r7 = r8.timing;
 1373213:                             r6 = _closure1_slot6;
 1373214:                             r5 = {'toValue': null, 'duration': 200, 'easing': null, 'useNativeDriver': true};
 1373215:                             r10 = _closure0_slot5;
 1373216:                             r5[0] = r10;
 1373217:                             r11 = r9.Easing;
 1373218:                             r10 = r11.in;
 1373219:                             r9 = r9.Easing;
 1373220:                             r9 = r9.cubic;
 1373221:                             r9 = r10.bind(r11)(r9);
 1373222:                             r5[2] = r9;
 1373223:                             r5 = r7.bind(r8)(r6, r5);
 1373224:                             r2[1] = r5;
 1373225:                             r3 = r3.bind(r4)(r2);
 1373226:                             r2 = r3.start;
 1373227:                             r1 = function() { // Environment: r1
 1373228:                                 _fun35736: for(var _fun35736_ip = 0; ; ) switch(_fun35736_ip) {
 1373229: case 0:
 1373230:                                     r3 = _closure1_slot4;
 1373231:                                     r1 = false;
 1373232:                                     r0 = undefined;
 1373233:                                     r3 = r3.bind(r0)(r1);
 1373234:                                     r3 = _closure1_slot7;
 1373235:                                     r3['current'] = r1;
 1373236:                                     r4 = _closure1_slot2;
 1373237:                                     r1 = null;
 1373238:                                     if(!(r4 != r1)) { _fun35736_ip = 58; continue _fun35736 }
 1373239: case 36:
 1373240:                                     r3 = {'emoji': null};
 1373241:                                     r5 = _closure2_slot0;
 1373242:                                     r3[0] = r5;
 1373243:                                     r3 = r4.bind(r0)(r3);
 1373244: case 58:
 1373245:                                     r2 = _closure1_slot1;
 1373246:                                     if(!(r2 != r1)) { _fun35736_ip = 70; continue _fun35736 }
 1373247: case 66:
 1373248:                                     r2 = r2.bind(r0)();
 1373249: case 70:
 1373250:                                     return r0;
 1373251:                                 }
 1373252:                             };
 1373253:                             r1 = r2.bind(r3)(r1);
 1373254:                             r0 = undefined;
 1373255:                             return r0;
 1373256: case 244:
 1373257:                             r0 = undefined;
 1373258:                             return r0;
 1373259:                         }
 1373260:                     };
 1373261:                     _closure1_slot14 = r6;
 1373262:                     r6 = r5.useRef;
 1373263:                     r10 = r16.PanResponder;
 1373264:                     r7 = r10.create;
 1373265:                     r5 = {'onStartShouldSetPanResponder': null, 'onMoveShouldSetPanResponder': null, 'onPanResponderMove': null, 'onPanResponderRelease': null};
 1373266:                     r11 = function() { // Original name: onStartShouldSetPanResponder
 1373267:                         r0 = true;
 1373268:                         return r0;
 1373269:                     };
 1373270:                     r5[0] = r11;
 1373271:                     r11 = function(a0, a1) { // Original name: onMoveShouldSetPanResponder
 1373272:                         r2 = a1;
 1373273:                         r2 = r2.dy;
 1373274:                         r0 = 3;
 1373275:                         r1 = r2 > r0;
 1373276:                         return r1;
 1373277:                     };
 1373278:                     r5[1] = r11;
 1373279:                     r11 = function(a0, a1) { // Original name: onPanResponderMove, environment: r19
 1373280:                         _fun29968: for(var _fun29968_ip = 0; ; ) switch(_fun29968_ip) {
 1373281: case 0:
 1373282:                             r8 = a1;
 1373283:                             r5 = r8.dy;
 1373284:                             r3 = 0;
 1373285:                             if(!(r5 > r3)) { _fun29968_ip = 110; continue _fun29968 }
 1373286: case 15:
 1373287:                             r9 = _closure1_slot6;
 1373288:                             r7 = r9.setValue;
 1373289:                             r6 = r8.dy;
 1373290:                             r6 = r7.bind(r9)(r6);
 1373291:                             r6 = global;
 1373292:                             r7 = r6.Math;
 1373293:                             r6 = r7.max;
 1373294:                             r8 = r8.dy;
 1373295:                             r0 = 300;
 1373296:                             r1 = r8 / r0;
 1373297:                             r2 = 0.5;
 1373298:                             r0 = 1;
 1373299:                             r0 = r0 - r1;
 1373300:                             r0 = r2 * r0;
 1373301:                             r7 = r6.bind(r7)(r3, r0);
 1373302:                             r6 = _closure1_slot5;
 1373303:                             r5 = r6.setValue;
 1373304:                             r5 = r5.bind(r6)(r7);
 1373305: case 110:
 1373306:                             r4 = undefined;
 1373307:                             return r4;
 1373308:                         }
 1373309:                     };
 1373310:                     r5[2] = r11;
 1373311:                     r11 = function(a0, a1) { // Original name: onPanResponderRelease, environment: r19
 1373312:                         _fun29969: for(var _fun29969_ip = 0; ; ) switch(_fun29969_ip) {
 1373313: case 0:
 1373314:                             r3 = a1;
 1373315:                             r4 = r3.dy;
 1373316:                             r0 = 80;
 1373317:                             if(!(!(r4 > r0))) { _fun29969_ip = 150; continue _fun29969 }
 1373318: case 22:
 1373319:                             r3 = r3.vy;
 1373320:                             r0 = 0.4;
 1373321:                             if(!(!(r3 > r0))) { _fun29969_ip = 150; continue _fun29969 }
 1373322: case 42:
 1373323:                             r6 = _closure0_slot1;
 1373324:                             r5 = r6.Animated;
 1373325:                             r4 = r5.parallel;
 1373326:                             r9 = r6.Animated;
 1373327:                             r8 = r9.spring;
 1373328:                             r7 = _closure1_slot6;
 1373329:                             r3 = {'toValue': 0, 'bounciness': 4, 'useNativeDriver': true};
 1373330:                             r7 = r8.bind(r9)(r7, r3);
 1373331:                             r3 = new Array(2);
 1373332:                             r3[0] = r7;
 1373333:                             r9 = r6.Animated;
 1373334:                             r8 = r9.timing;
 1373335:                             r7 = _closure1_slot5;
 1373336:                             r6 = {'toValue': 0.5, 'duration': 150, 'useNativeDriver': true};
 1373337:                             r6 = r8.bind(r9)(r7, r6);
 1373338:                             r3[1] = r6;
 1373339:                             r4 = r4.bind(r5)(r3);
 1373340:                             r3 = r4.start;
 1373341:                             r3 = r3.bind(r4)();
 1373342:                             _fun29969_ip = 160; continue _fun29969;
 1373343: case 150:
 1373344:                             r2 = _closure1_slot13;
 1373345:                             r1 = undefined;
 1373346:                             r1 = r2.bind(r1)();
 1373347: case 160:
 1373348:                             r1 = undefined;
 1373349:                             return r1;
 1373350:                         }
 1373351:                     };
 1373352:                     r5[3] = r11;
 1373353:                     r5 = r7.bind(r10)(r5);
 1373354:                     r5 = r6.bind(r1)(r5);
 1373355:                     r23 = r5.current;
 1373356:                     r17 = _closure0_slot4;
 1373357:                     r7 = r17.jsx;
 1373358:                     r6 = r16.Modal;
 1373359:                     r5 = {'visible': null, 'transparent': true, 'statusBarTranslucent': true, 'animationType': 'none', 'onShow': null, 'onRequestClose': null, 'children': null};
 1373360:                     r5[0] = r9;
 1373361:                     r5[4] = r8;
 1373362:                     r5[5] = r30;
 1373363:                     r10 = r17.jsxs;
 1373364:                     r9 = r16.View;
 1373365:                     r8 = {'style': null, 'children': null};
 1373366:                     r21 = _closure0_slot12;
 1373367:                     r11 = r21.modalRoot;
 1373368:                     r8[0] = r11;
 1373369:                     r13 = r17.jsx;
 1373370:                     r11 = r16.Animated;
 1373371:                     r12 = r11.View;
 1373372:                     r11 = {'pointerEvents': 'none', 'style': null};
 1373373:                     r14 = r16.StyleSheet;
 1373374:                     r15 = r14.absoluteFill;
 1373375:                     r14 = new Array(3);
 1373376:                     r14[0] = r15;
 1373377:                     r15 = r21.backdrop;
 1373378:                     r14[1] = r15;
 1373379:                     r15 = {'opacity': null};
 1373380:                     r15[0] = r18;
 1373381:                     r14[2] = r15;
 1373382:                     r11[1] = r14;
 1373383:                     r12 = r13.bind(r1)(r12, r11);
 1373384:                     r11 = new Array(3);
 1373385:                     r11[0] = r12;
 1373386:                     r14 = r17.jsx;
 1373387:                     r13 = r16.Pressable;
 1373388:                     r12 = {'style': null, 'onPress': null};
 1373389:                     r15 = r16.StyleSheet;
 1373390:                     r15 = r15.absoluteFill;
 1373391:                     r12[0] = r15;
 1373392:                     r12[1] = r30;
 1373393:                     r12 = r14.bind(r1)(r13, r12);
 1373394:                     r11[1] = r12;
 1373395:                     r14 = r17.jsxs;
 1373396:                     r12 = r16.Animated;
 1373397:                     r13 = r12.View;
 1373398:                     r12 = {'style': null, 'children': null};
 1373399:                     r18 = r21.sheet;
 1373400:                     r15 = new Array(2);
 1373401:                     r15[0] = r18;
 1373402:                     r18 = {'transform': null};
 1373403:                     r24 = {'translateY': null};
 1373404:                     r24[0] = r22;
 1373405:                     r22 = new Array(1);
 1373406:                     r22[0] = r24;
 1373407:                     r18[0] = r22;
 1373408:                     r15[1] = r18;
 1373409:                     r12[0] = r15;
 1373410:                     r22 = r17.jsx;
 1373411:                     r18 = r16.View;
 1373412:                     r15 = {'style': null};
 1373413:                     r24 = r21.handleContainer;
 1373414:                     r15[0] = r24;
 1373415:                     r36 = r23.panHandlers;
 1373416:                     r37 = r15;
 1373417:                     r23 = copyDataProperties(r38, r37);
 1373418:                     r25 = r17.jsx;
 1373419:                     r24 = r16.View;
 1373420:                     r23 = {'style': null};
 1373421:                     r26 = r21.dragHandle;
 1373422:                     r23[0] = r26;
 1373423:                     r23 = r25.bind(r1)(r24, r23);
 1373424:                     r15['children'] = r23;
 1373425:                     r18 = r22.bind(r1)(r18, r15);
 1373426:                     r15 = new Array(4);
 1373427:                     r15[0] = r18;
 1373428:                     r23 = r17.jsxs;
 1373429:                     r22 = r16.View;
 1373430:                     r18 = {'style': null, 'children': null};
 1373431:                     r24 = r21.header;
 1373432:                     r18[0] = r24;
 1373433:                     r26 = r17.jsx;
 1373434:                     r25 = r16.Text;
 1373435:                     r24 = {'style': null, 'children': null};
 1373436:                     r29 = r21.title;
 1373437:                     r24[0] = r29;
 1373438:                     r29 = _closure0_slot2;
 1373439:                     r32 = r29.i18n;
 1373440:                     r31 = r32.t;
 1373441:                     r28 = 'emojiPicker.title';
 1373442:                     r28 = r31.bind(r32)(r28);
 1373443:                     r24[1] = r28;
 1373444:                     r25 = r26.bind(r1)(r25, r24);
 1373445:                     r24 = new Array(2);
 1373446:                     r24[0] = r25;
 1373447:                     r28 = r17.jsx;
 1373448:                     r26 = r16.TouchableOpacity;
 1373449:                     r25 = {'onPress': null, 'hitSlop': 10, 'children': null};
 1373450:                     r25[0] = r30;
 1373451:                     r32 = r17.jsx;
 1373452:                     r31 = r16.Text;
 1373453:                     r30 = {'style': null, 'children': null};
 1373454:                     r33 = r21.closeText;
 1373455:                     r30[0] = r33;
 1373456:                     r35 = r29.i18n;
 1373457:                     r34 = r35.t;
 1373458:                     r33 = 'common.done';
 1373459:                     r33 = r34.bind(r35)(r33);
 1373460:                     r30[1] = r33;
 1373461:                     r30 = r32.bind(r1)(r31, r30);
 1373462:                     r25[2] = r30;
 1373463:                     r25 = r28.bind(r1)(r26, r25);
 1373464:                     r24[1] = r25;
 1373465:                     r18[1] = r24;
 1373466:                     r18 = r23.bind(r1)(r22, r18);
 1373467:                     r15[1] = r18;
 1373468:                     r18 = r27 != r2;
 1373469:                     if(!r18) { _fun20975_ip = 1368; continue _fun20975 }
 1373470: case 1179:
 1373471:                     r24 = r17.jsxs;
 1373472:                     r23 = r16.View;
 1373473:                     r22 = {'style': null, 'children': null};
 1373474:                     r25 = r21.tabs;
 1373475:                     r22[0] = r25;
 1373476:                     r26 = r27.map;
 1373477:                     r25 = function(a0) { // Environment: r19
 1373478:                         r4 = a0;
 1373479:                         var _closure2_slot0 = r4;
 1373480:                         r6 = _closure0_slot4;
 1373481:                         r3 = r6.jsx;
 1373482:                         r5 = _closure0_slot1;
 1373483:                         r2 = r5.TouchableOpacity;
 1373484:                         r1 = {'style': null, 'onPress': null, 'activeOpacity': 0.6, 'children': null};
 1373485:                         r8 = _closure0_slot12;
 1373486:                         r9 = r8.tab;
 1373487:                         r1[0] = r9;
 1373488:                         r7 = function() { // Original name: onPress, environment: r7
 1373489:                             r3 = _closure1_slot14;
 1373490:                             r2 = _closure2_slot0;
 1373491:                             r0 = 0;
 1373492:                             r1 = r3.bind(r0)(r2);
 1373493:                             r1 = undefined;
 1373494:                             return r1;
 1373495:                         };
 1373496:                         r1[1] = r7;
 1373497:                         r7 = r6.jsx;
 1373498:                         r6 = r5.Text;
 1373499:                         r5 = {'style': null, 'children': null};
 1373500:                         r8 = r8.tabText;
 1373501:                         r5[0] = r8;
 1373502:                         r5[1] = r4;
 1373503:                         r0 = undefined;
 1373504:                         r5 = r7.bind(r0)(r6, r5);
 1373505:                         r1[3] = r5;
 1373506:                         r1 = r3.bind(r0)(r2, r1, r4);
 1373507:                         return r1;
 1373508:                     };
 1373509:                     r26 = r26.bind(r27)(r25);
 1373510:                     r25 = new Array(2);
 1373511:                     r25[0] = r26;
 1373512:                     r28 = r17.jsx;
 1373513:                     r27 = r16.TouchableOpacity;
 1373514:                     r26 = {'style': null, 'accessibilityLabel': null, 'onPress': null, 'activeOpacity': 0.6, 'children': null};
 1373515:                     r30 = r21.tab;
 1373516:                     r26[0] = r30;
 1373517:                     r31 = r29.i18n;
 1373518:                     r30 = r31.t;
 1373519:                     r29 = 'common.cancel';
 1373520:                     r29 = r30.bind(r31)(r29);
 1373521:                     r26[1] = r29;
 1373522:                     r29 = function() { // Original name: onPress, environment: r19
 1373523:                         r2 = _closure1_slot9;
 1373524:                         r0 = null;
 1373525:                         r1 = undefined;
 1373526:                         r2 = r2.bind(r1)(r0);
 1373527:                         return r2;
 1373528:                     };
 1373529:                     r26[2] = r29;
 1373530:                     r31 = r17.jsx;
 1373531:                     r30 = r16.Text;
 1373532:                     r29 = {'style': null, 'children': '✕'};
 1373533:                     r33 = r21.tabText;
 1373534:                     r32 = new Array(2);
 1373535:                     r32[0] = r33;
 1373536:                     r33 = r21.toneCancel;
 1373537:                     r32[1] = r33;
 1373538:                     r29[0] = r32;
 1373539:                     r29 = r31.bind(r1)(r30, r29);
 1373540:                     r26[4] = r29;
 1373541:                     r26 = r28.bind(r1)(r27, r26);
 1373542:                     r25[1] = r26;
 1373543:                     r22[1] = r25;
 1373544:                     r18 = r24.bind(r1)(r23, r22);
 1373545: case 1368:
 1373546:                     r15[2] = r18;
 1373547:                     r18 = r17.jsx;
 1373548:                     r17 = r16.FlatList;
 1373549:                     r16 = {'style': null, 'contentContainerStyle': null, 'showsVerticalScrollIndicator': false, 'data': null, 'keyExtractor': null, 'getItemLayout': null, 'initialNumToRender': 14, 'renderItem': null};
 1373550:                     r22 = r21.scroll;
 1373551:                     r16[0] = r22;
 1373552:                     r21 = r21.scrollContent;
 1373553:                     r16[1] = r21;
 1373554:                     r16[3] = r20;
 1373555:                     r20 = function(a0) { // Original name: keyExtractor
 1373556:                         r0 = a0;
 1373557:                         r0 = r0.key;
 1373558:                         return r0;
 1373559:                     };
 1373560:                     r16[4] = r20;
 1373561:                     r20 = function(a0, a1) { // Original name: getItemLayout, environment: r19
 1373562:                         r1 = a1;
 1373563:                         r0 = {};
 1373564:                         r2 = _closure1_slot11;
 1373565:                         r3 = r2[r1];
 1373566:                         r4 = r0;
 1373567:                         r2 = copyDataProperties(r5, r4);
 1373568:                         r0['index'] = r1;
 1373569:                         return r0;
 1373570:                     };
 1373571:                     r16[5] = r20;
 1373572:                     r19 = function(a0) { // Original name: renderItem, environment: r19
 1373573:                         _fun29974: for(var _fun29974_ip = 0; ; ) switch(_fun29974_ip) {
 1373574: case 0:
 1373575:                             r1 = a0;
 1373576:                             r10 = r1.item;
 1373577:                             r1 = r10.title;
 1373578:                             r0 = null;
 1373579:                             if(!(r1 == r0)) { _fun29974_ip = 102; continue _fun29974 }
 1373580: case 20:
 1373581:                             r1 = _closure0_slot4;
 1373582:                             r3 = r1.jsx;
 1373583:                             r1 = _closure0_slot1;
 1373584:                             r2 = r1.View;
 1373585:                             r1 = {'style': null, 'children': null};
 1373586:                             r5 = _closure0_slot12;
 1373587:                             r5 = r5.grid;
 1373588:                             r1[0] = r5;
 1373589:                             r6 = r10.emojis;
 1373590:                             r5 = r6.map;
 1373591:                             r4 = function(a0) { // Environment: r4
 1373592:                                 r4 = a0;
 1373593:                                 var _closure2_slot0 = r4;
 1373594:                                 r6 = _closure0_slot4;
 1373595:                                 r3 = r6.jsx;
 1373596:                                 r5 = _closure0_slot1;
 1373597:                                 r2 = r5.TouchableOpacity;
 1373598:                                 r1 = {'style': null, 'onPress': null, 'onLongPress': null, 'activeOpacity': 0.6, 'children': null};
 1373599:                                 r9 = {'width': null, 'height': null, 'alignItems': 'center', 'justifyContent': 'center'};
 1373600:                                 r10 = _closure1_slot10;
 1373601:                                 r9[0] = r10;
 1373602:                                 r9[1] = r10;
 1373603:                                 r1[0] = r9;
 1373604:                                 r9 = function() { // Original name: onPress, environment: r7
 1373605:                                     r3 = _closure1_slot14;
 1373606:                                     r2 = _closure2_slot0;
 1373607:                                     r0 = 0;
 1373608:                                     r1 = r3.bind(r0)(r2);
 1373609:                                     r1 = undefined;
 1373610:                                     return r1;
 1373611:                                 };
 1373612:                                 r1[1] = r9;
 1373613:                                 r7 = function() { // Original name: onLongPress, environment: r7
 1373614:                                     _fun38018: for(var _fun38018_ip = 0; ; ) switch(_fun38018_ip) {
 1373615: case 0:
 1373616:                                         r3 = _closure0_slot7;
 1373617:                                         r4 = _closure2_slot0;
 1373618:                                         if(!(typeof r3 !== 'object')) { _fun38018_ip = 30; continue _fun38018 }
 1373619: case 22:
 1373620:                                         r9 = 'Trying to call a non-function';
 1373621:                                         r3 = throwTypeError(r10);
 1373622: case 30:
 1373623:                                         r2 = _closure0_slot3;
 1373624:                                         r5 = r2.EMOJI_TONES_NEWER_THAN_11;
 1373625:                                         r3 = r5.has;
 1373626:                                         r3 = r3.bind(r5)(r4);
 1373627:                                         r1 = null;
 1373628:                                         r6 = null;
 1373629:                                         if(r3) { _fun38018_ip = 67; continue _fun38018 }
 1373630: case 57:
 1373631:                                         r2 = r2.EMOJI_SKIN_TONES;
 1373632:                                         r6 = r2[r4];
 1373633: case 67:
 1373634:                                         if(!(r6 != r1)) { _fun38018_ip = 117; continue _fun38018 }
 1373635: case 71:
 1373636:                                         r3 = _closure1_slot9;
 1373637:                                         r2 = new Array(1);
 1373638:                                         r2[0] = r4;
 1373639:                                         r5 = r6.split;
 1373640:                                         r4 = ' ';
 1373641:                                         r8 = r5.bind(r6)(r4);
 1373642:                                         r7 = 1;
 1373643:                                         r9 = r2;
 1373644:                                         r0 = arraySpread(r10, r9, r8);
 1373645:                                         r1 = undefined;
 1373646:                                         r2 = r3.bind(r1)(r2);
 1373647: case 117:
 1373648:                                         r1 = undefined;
 1373649:                                         return r1;
 1373650:                                     }
 1373651:                                 };
 1373652:                                 r1[2] = r7;
 1373653:                                 r7 = r6.jsx;
 1373654:                                 r6 = r5.Text;
 1373655:                                 r5 = {'style': null, 'children': null};
 1373656:                                 r8 = _closure0_slot12;
 1373657:                                 r8 = r8.emojiText;
 1373658:                                 r5[0] = r8;
 1373659:                                 r5[1] = r4;
 1373660:                                 r0 = undefined;
 1373661:                                 r5 = r7.bind(r0)(r6, r5);
 1373662:                                 r1[4] = r5;
 1373663:                                 r1 = r3.bind(r0)(r2, r1, r4);
 1373664:                                 return r1;
 1373665:                             };
 1373666:                             r4 = r5.bind(r6)(r4);
 1373667:                             r1[1] = r4;
 1373668:                             r0 = undefined;
 1373669:                             r1 = r3.bind(r0)(r2, r1);
 1373670:                             _fun29974_ip = 277; continue _fun29974;
 1373671: case 102:
 1373672:                             r2 = _closure0_slot4;
 1373673:                             r4 = r2.jsx;
 1373674:                             r2 = _closure0_slot1;
 1373675:                             r3 = r2.View;
 1373676:                             r2 = {'style': null, 'children': null};
 1373677:                             r5 = _closure0_slot12;
 1373678:                             r5 = r5.categoryTitleRow;
 1373679:                             r2[0] = r5;
 1373680:                             r5 = _closure0_slot4;
 1373681:                             r7 = r5.jsx;
 1373682:                             r5 = _closure0_slot1;
 1373683:                             r6 = r5.Text;
 1373684:                             r5 = {'style': null, 'children': null};
 1373685:                             r9 = _closure0_slot12;
 1373686:                             r9 = r9.categoryTitle;
 1373687:                             r5[0] = r9;
 1373688:                             r9 = _closure0_slot11;
 1373689:                             r11 = r10.title;
 1373690:                             if(!(typeof r9 !== 'object')) { _fun29974_ip = 206; continue _fun29974 }
 1373691: case 198:
 1373692:                             r14 = 'Trying to call a non-function';
 1373693:                             r9 = throwTypeError(r15);
 1373694: case 206:
 1373695:                             r9 = _closure0_slot2;
 1373696:                             r10 = r9.i18n;
 1373697:                             r9 = r10.t;
 1373698:                             r8 = _closure0_slot10;
 1373699:                             r12 = r8[r11];
 1373700:                             r8 = global;
 1373701:                             r8 = r8.HermesInternal;
 1373702:                             r11 = r8.concat;
 1373703:                             r8 = 'emojiPicker.categories.';
 1373704:                             r8 = r11.bind(r8)(r12);
 1373705:                             r8 = r9.bind(r10)(r8);
 1373706:                             r5[1] = r8;
 1373707:                             r0 = undefined;
 1373708:                             r5 = r7.bind(r0)(r6, r5);
 1373709:                             r2[1] = r5;
 1373710:                             r1 = r4.bind(r0)(r3, r2);
 1373711: case 277:
 1373712:                             return r1;
 1373713:                         }
 1373714:                     };
 1373715:                     r16[7] = r19;
 1373716:                     r16 = r18.bind(r1)(r17, r16);
 1373717:                     r15[3] = r16;
 1373718:                     r12[1] = r15;
 1373719:                     r12 = r14.bind(r1)(r13, r12);
 1373720:                     r11[2] = r12;
 1373721:                     r8[1] = r11;
 1373722:                     r8 = r10.bind(r1)(r9, r8);
 1373723:                     r5[6] = r8;
 1373724:                     r5 = r7.bind(r1)(r6, r5);
 1373725:                     return r5;
 1373726:                 }
 1373727:             };
 1373728:             r7 = global;
 1373729:             r11 = r7.Object;
 1373730:             r10 = r11.defineProperty;
 1373731:             r9 = '__esModule';
 1373732:             r8 = {'value': true};
 1373733:             r8 = r10.bind(r11)(r4, r9, r8);
 1373734:             r10 = r7.Object;
 1373735:             r9 = r10.defineProperty;
 1373736:             r8 = {'enumerable': true, 'get': null};
 1373737:             r7 = function() { // Original name: get, environment: r3
 1373738:                 r0 = _closure0_slot13;
 1373739:                 return r0;
 1373740:             };
 1373741:             r8[1] = r7;
 1373742:             r7 = 'default';
 1373743:             r7 = r9.bind(r10)(r4, r7, r8);
 1373744:             r4['EmojiPicker'] = r2;
 1373745:             r4 = r5[r0];
 1373746:             r1 = undefined;
 1373747:             r4 = r6.bind(r1)(r4);
 1373748:             var _closure0_slot0 = r4;
 1373749:             r4 = r5[r1];
 1373750:             r9 = r6.bind(r1)(r4);
 1373751:             var _closure0_slot1 = r9;
 1373752:             r4 = r5[r2];
 1373753:             r4 = r6.bind(r1)(r4);
 1373754:             var _closure0_slot2 = r4;
 1373755:             r4 = r5[r3];
 1373756:             r7 = r6.bind(r1)(r4);
 1373757:             if(!r7) { _fun2925_ip = 154; continue _fun2925 }
 1373758: case 143:
 1373759:             r4 = r7.__esModule;
 1373760:             r8 = r7;
 1373761:             if(r4) { _fun2925_ip = 167; continue _fun2925 }
 1373762: case 154:
 1373763:             r4 = {'default': null};
 1373764:             r4[0] = r7;
 1373765:             r8 = r4;
 1373766: case 167:
 1373767:             r4 = r5[r4];
 1373768:             r10 = r6.bind(r1)(r4);
 1373769:             var _closure0_slot3 = r10;
 1373770:             if(!r10) { _fun2925_ip = 194; continue _fun2925 }
 1373771: case 183:
 1373772:             r7 = r10.__esModule;
 1373773:             r4 = r10;
 1373774:             if(r7) { _fun2925_ip = 207; continue _fun2925 }
 1373775: case 194:
 1373776:             r7 = {'default': null};
 1373777:             r7[0] = r10;
 1373778:             r4 = r7;
 1373779: case 207:
 1373780:             r5 = r5[r5];
 1373781:             r5 = r6.bind(r1)(r5);
 1373782:             var _closure0_slot4 = r5;
 1373783:             r7 = r9.Dimensions;
 1373784:             r6 = r7.get;
 1373785:             r5 = 'window';
 1373786:             r5 = r6.bind(r7)(r5);
 1373787:             r5 = r5.height;
 1373788:             var _closure0_slot5 = r5;
 1373789:             r5 = {'title': 'Sensors, Activities & Motion', 'emojis': null};
 1373790:             r6 = ['🔬', '🧪', '📡', '📊', '📈', '📉', '📱', '💻', '⌚', '🏃', '🚶', '🚴', '🚗', '🏍️', '🛳️', '🚢', '✈️', '🚀', '🚆', '🚇', '🛗', '🎢', '🎡', '📍', '🗺️', '🧭', '📂', '👋', '🎯', '⚡', '🔋', '💡', '🔔', '🎙️', '📷', '📸', '🎥', '⏱️', '⏳', '🛰️', '🏎️', '🚁', '⛵', '🛶', '🛸', '⚓', '👟', '🧗', '🏄', '🏊'];
 1373791:             r5[1] = r6;
 1373792:             r6 = new Array(1);
 1373793:             r6[0] = r5;
 1373794:             r13 = r4.default;
 1373795:             r12 = 1;
 1373796:             r14 = r6;
 1373797:             r0 = arraySpread(r15, r14, r13);
 1373798:             r5 = r6.map;
 1373799:             r4 = function(a0) { // Environment: r3
 1373800:                 r1 = a0;
 1373801:                 r0 = {};
 1373802:                 r5 = r0;
 1373803:                 r4 = r1;
 1373804:                 r2 = copyDataProperties(r6, r5);
 1373805:                 r3 = r1.emojis;
 1373806:                 r2 = r3.filter;
 1373807:                 r1 = function(a0) { // Environment: r1
 1373808:                     r1 = _closure0_slot3;
 1373809:                     r3 = r1.EMOJI_NEWER_THAN_11;
 1373810:                     r2 = r3.has;
 1373811:                     r1 = a0;
 1373812:                     r1 = r2.bind(r3)(r1);
 1373813:                     r0 = !r1;
 1373814:                     return r0;
 1373815:                 };
 1373816:                 r1 = r2.bind(r3)(r1);
 1373817:                 r0['emojis'] = r1;
 1373818:                 return r0;
 1373819:             };
 1373820:             r4 = r5.bind(r6)(r4);
 1373821:             var _closure0_slot6 = r4;
 1373822:             r4 = function(a0) { // Original name: skinTones, environment: r3
 1373823:             };
 1373824:             var _closure0_slot7 = r4;
 1373825:             r0 = 8;
 1373826:             var _closure0_slot8 = r0;
 1373827:             r0 = 34;
 1373828:             var _closure0_slot9 = r0;
 1373829:             r4 = {'Sensors, Activities & Motion': 'sensors', 'Smileys & Emotion': 'smileys', 'People & Body': 'people', 'Animals & Nature': 'animals', 'Food & Drink': 'food', 'Travel & Places': 'travel', 'Activities': 'activities', 'Objects': 'objects', 'Symbols': 'symbols', 'Flags': 'flags'};
 1373830:             var _closure0_slot10 = r4;
 1373831:             r4 = function(a0) { // Original name: categoryLabel, environment: r3
 1373832:             };
 1373833:             var _closure0_slot11 = r4;
 1373834:             r6 = r9.StyleSheet;
 1373835:             r5 = r6.create;
 1373836:             r4 = {'modalRoot': null, 'backdrop': null, 'handleContainer': null, 'dragHandle': null, 'sheet': null, 'header': null, 'title': null, 'closeText': null, 'tabs': null, 'tab': null, 'tabText': null, 'toneCancel': null, 'scroll': null, 'scrollContent': null, 'categoryTitleRow': null, 'categoryTitle': null, 'grid': null, 'emojiText': null};
 1373837:             r7 = {'flex': 1, 'justifyContent': 'flex-end'};
 1373838:             r4[0] = r7;
 1373839:             r7 = {'backgroundColor': '#000000'};
 1373840:             r4[1] = r7;
 1373841:             r7 = {'width': '100%', 'paddingTop': 12, 'paddingBottom': 4, 'alignItems': 'center', 'justifyContent': 'center'};
 1373842:             r4[2] = r7;
 1373843:             r7 = {'width': 36, 'height': 4, 'borderRadius': 2, 'backgroundColor': null};
 1373844:             r10 = r8.default;
 1373845:             r10 = r10.grey5;
 1373846:             r7[3] = r10;
 1373847:             r4[3] = r7;
 1373848:             r7 = {'backgroundColor': null, 'borderTopLeftRadius': 28, 'borderTopRightRadius': 28, 'height': '80%', 'paddingBottom': 24, 'elevation': 16};
 1373849:             r10 = r8.default;
 1373850:             r10 = r10.white;
 1373851:             r7[0] = r10;
 1373852:             r4[4] = r7;
 1373853:             r7 = {'flexDirection': 'row', 'alignItems': 'center', 'justifyContent': 'space-between', 'paddingHorizontal': 20, 'paddingTop': 4, 'paddingBottom': 12, 'borderBottomWidth': null, 'borderBottomColor': null};
 1373854:             r10 = r9.StyleSheet;
 1373855:             r10 = r10.hairlineWidth;
 1373856:             r7[6] = r10;
 1373857:             r10 = r8.default;
 1373858:             r10 = r10.lightgrey1;
 1373859:             r7[7] = r10;
 1373860:             r4[5] = r7;
 1373861:             r7 = {'fontSize': 17, 'fontFamily': null, 'color': null};
 1373862:             r10 = r8.default;
 1373863:             r10 = r10.boldFont;
 1373864:             r7[1] = r10;
 1373865:             r10 = r8.default;
 1373866:             r10 = r10.black;
 1373867:             r7[2] = r10;
 1373868:             r4[6] = r7;
 1373869:             r7 = {'fontSize': 16, 'fontFamily': null, 'color': null};
 1373870:             r10 = r8.default;
 1373871:             r10 = r10.boldFont;
 1373872:             r7[1] = r10;
 1373873:             r10 = r8.default;
 1373874:             r10 = r10.tintColor;
 1373875:             r7[2] = r10;
 1373876:             r4[7] = r7;
 1373877:             r7 = {'flexDirection': 'row', 'paddingHorizontal': 12, 'borderBottomWidth': null, 'borderBottomColor': null};
 1373878:             r9 = r9.StyleSheet;
 1373879:             r9 = r9.hairlineWidth;
 1373880:             r7[2] = r9;
 1373881:             r9 = r8.default;
 1373882:             r9 = r9.lightgrey1;
 1373883:             r7[3] = r9;
 1373884:             r4[8] = r7;
 1373885:             r7 = {'flex': 1, 'alignItems': 'center', 'paddingVertical': 8};
 1373886:             r4[9] = r7;
 1373887:             r7 = {'fontSize': 20};
 1373888:             r4[10] = r7;
 1373889:             r7 = {'color': null};
 1373890:             r9 = r8.default;
 1373891:             r9 = r9.grey3;
 1373892:             r7[0] = r9;
 1373893:             r4[11] = r7;
 1373894:             r7 = {'flex': 1};
 1373895:             r4[12] = r7;
 1373896:             r7 = {'paddingHorizontal': 12, 'paddingBottom': 24};
 1373897:             r4[13] = r7;
 1373898:             r7 = {'height': 34, 'justifyContent': 'flex-end', 'paddingBottom': 6};
 1373899:             r4[14] = r7;
 1373900:             r7 = {'fontSize': 13, 'fontFamily': null, 'color': null, 'paddingHorizontal': 6};
 1373901:             r9 = r8.default;
 1373902:             r9 = r9.boldFont;
 1373903:             r7[1] = r9;
 1373904:             r8 = r8.default;
 1373905:             r8 = r8.grey3;
 1373906:             r7[2] = r8;
 1373907:             r4[15] = r7;
 1373908:             r7 = {'flexDirection': 'row'};
 1373909:             r4[16] = r7;
 1373910:             r7 = {'fontSize': 26};
 1373911:             r4[17] = r7;
 1373912:             r4 = r5.bind(r6)(r4);
 1373913:             var _closure0_slot12 = r4;
 1373914:             var _closure0_slot13 = r2;
 1373915:             return r1;
 1373916:         }
 1373917:     };
 1373918:     r3 = r8.bind(r2)(r3, r7, r6);
 1373919:     r8 = r0.__d;
 1373920:     r7 = 2919;
 1373921:     r6 = new Array(0);
 1373922:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
 1373923:         r7 = a5;
 1373924:         r3 = global;
 1373925:         r6 = r3.Object;
 1373926:         r5 = r6.defineProperty;
 1373927:         r4 = '__esModule';
 1373928:         r1 = {'value': true};
 1373929:         r1 = r5.bind(r6)(r7, r4, r1);
 1373930:         r6 = r3.Object;
 1373931:         r5 = r6.defineProperty;
 1373932:         r4 = {'enumerable': true, 'get': null};
 1373933:         r1 = function() { // Original name: get, environment: r2
 1373934:             r0 = _closure0_slot3;
 1373935:             return r0;
 1373936:         };
 1373937:         r4[1] = r1;
 1373938:         r1 = 'default';
 1373939:         r1 = r5.bind(r6)(r7, r1, r4);
 1373940:         r6 = r3.Object;
 1373941:         r5 = r6.defineProperty;
 1373942:         r4 = {'enumerable': true, 'get': null};
 1373943:         r1 = function() { // Original name: get, environment: r2
 1373944:             r0 = _closure0_slot0;
 1373945:             return r0;
 1373946:         };
 1373947:         r4[1] = r1;
 1373948:         r1 = 'EMOJI_SKIN_TONES';
 1373949:         r1 = r5.bind(r6)(r7, r1, r4);
 1373950:         r6 = r3.Object;
 1373951:         r5 = r6.defineProperty;
 1373952:         r4 = {'enumerable': true, 'get': null};
 1373953:         r1 = function() { // Original name: get, environment: r2
 1373954:             r0 = _closure0_slot1;
 1373955:             return r0;
 1373956:         };
 1373957:         r4[1] = r1;
 1373958:         r1 = 'EMOJI_NEWER_THAN_11';
 1373959:         r1 = r5.bind(r6)(r7, r1, r4);
 1373960:         r6 = r3.Object;
 1373961:         r5 = r6.defineProperty;
 1373962:         r4 = {'enumerable': true, 'get': null};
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
 1373979:         r7 = '👋 🤚 🖐️ ✋ 🖖 🫱 🫲 🫳 🫴 🫷 🫸 👌 🤌 🤏 ✌️ 🤞 🫰 🤟 🤘 🤙 👈 👉 👆 🖕 👇 ☝️ 🫵 👍 👎 ✊ 👊 🤛 🤜 👏 🙌 🫶 👐 🤲 🤝 🙏 ✍️ 💅 🤳 💪 🦾 🦿 🦵 🦶 👂 🦻 👃 🧠 🫀 🫁 🦷 🦴 👀 👁️ 👅 👄 🫦 👶 🧒 👦 👧 🧑 👱 👨 🧔 🧔\u200d♂️ 🧔\u200d♀️ 👨\u200d🦰 👨\u200d🦱 👨\u200d🦳 👨\u200d🦲 👩 👩\u200d🦰 🧑\u200d🦰 👩\u200d🦱 🧑\u200d🦱 👩\u200d🦳 🧑\u200d🦳 👩\u200d🦲 🧑\u200d🦲 👱\u200d♀️ 👱\u200d♂️ 🧓 👴 👵 🙍 🙍\u200d♂️ 🙍\u200d♀️ 🙎 🙎\u200d♂️ 🙎\u200d♀️ 🙅 🙅\u200d♂️ 🙅\u200d♀️ 🙆 🙆\u200d♂️ 🙆\u200d♀️ 💁 💁\u200d♂️ 💁\u200d♀️ 🙋 🙋\u200d♂️ 🙋\u200d♀️ 🧏 🧏\u200d♂️ 🧏\u200d♀️ 🙇 🙇\u200d♂️ 🙇\u200d♀️ 🤦 🤦\u200d♂️ 🤦\u200d♀️ 🤷 🤷\u200d♂️ 🤷\u200d♀️ 🧑\u200d⚕️ 👨\u200d⚕️ 👩\u200d⚕️ 🧑\u200d🎓 👨\u200d🎓 👩\u200d🎓 🧑\u200d🏫 👨\u200d🏫 👩\u200d🏫 🧑\u200d⚖️ 👨\u200d⚖️ 👩\u200d⚖️ 🧑\u200d🌾 👨\u200d🌾 👩\u200d🌾 🧑\u200d🍳 👨\u200d🍳 👩\u200d🍳 🧑\u200d🔧 👨\u200d🔧 👩\u200d🔧 🧑\u200d🏭 👨\u200d🏭 👩\u200d🏭 🧑\u200d💼 👨\u200d💼 👩\u200d💼 🧑\u200d🔬 👨\u200d🔬 👩\u200d🔬 🧑\u200d💻 👨\u200d💻 👩\u200d💻 🧑\u200d🎤 👨\u200d🎤 👩\u200d🎤 🧑\u200d🎨 👨\u200d🎨 👩\u200d🎨 🧑\u200d✈️ 👨\u200d✈️ 👩\u200d✈️ 🧑\u200d🚀 👨\u200d🚀 👩\u200d🚀 🧑\u200d🚒 👨\u200d🚒 👩\u200d🚒 👮 👮\u200d♂️ 👮\u200d♀️ 🕵️ 🕵️\u200d♂️ 🕵️\u200d♀️ 💂 💂\u200d♂️ 💂\u200d♀️ 🥷 👷 👷\u200d♂️ 👷\u200d♀️ 🫅 🤴 👸 👳 👳\u200d♂️ 👳\u200d♀️ 👲 🧕 🤵 🤵\u200d♂️ 🤵\u200d♀️ 👰 👰\u200d♂️ 👰\u200d♀️ 🤰 🫃 🫄 🤱 👩\u200d🍼 👨\u200d🍼 🧑\u200d🍼 👼 🎅 🤶 🧑\u200d🎄 🦸 🦸\u200d♂️ 🦸\u200d♀️ 🦹 🦹\u200d♂️ 🦹\u200d♀️ 🧙 🧙\u200d♂️ 🧙\u200d♀️ 🧚 🧚\u200d♂️ 🧚\u200d♀️ 🧛 🧛\u200d♂️ 🧛\u200d♀️ 🧜 🧜\u200d♂️ 🧜\u200d♀️ 🧝 🧝\u200d♂️ 🧝\u200d♀️ 🧞 🧞\u200d♂️ 🧞\u200d♀️ 🧟 🧟\u200d♂️ 🧟\u200d♀️ 🧌 💆 💆\u200d♂️ 💆\u200d♀️ 💇 💇\u200d♂️ 💇\u200d♀️ 🚶 🚶\u200d♂️ 🚶\u200d♀️ 🧍 🧍\u200d♂️ 🧍\u200d♀️ 🧎 🧎\u200d♂️ 🧎\u200d♀️ 🧑\u200d🦯 👨\u200d🦯 👩\u200d🦯 🧑\u200d🦼 👨\u200d🦼 👩\u200d🦼 🧑\u200d🦽 👨\u200d🦽 👩\u200d🦽 🏃 🏃\u200d♂️ 🏃\u200d♀️ 💃 🕺 🕴️ 👯 👯\u200d♂️ 👯\u200d♀️ 🧖 🧖\u200d♂️ 🧖\u200d♀️ 🧗 🧗\u200d♂️ 🧗\u200d♀️ 🤺 🏇 ⛷️ 🏂 🏌️ 🏌️\u200d♂️ 🏌️\u200d♀️ 🏄 🏄\u200d♂️ 🏄\u200d♀️ 🚣 🚣\u200d♂️ 🚣\u200d♀️ 🏊 🏊\u200d♂️ 🏊\u200d♀️ ⛹️ ⛹️\u200d♂️ ⛹️\u200d♀️ 🏋️ 🏋️\u200d♂️ 🏋️\u200d♀️ 🚴 🚴\u200d♂️ 🚴\u200d♀️ 🚵 🚵\u200d♂️ 🚵\u200d♀️ 🤸 🤸\u200d♂️ 🤸\u200d♀️ 🤼 🤼\u200d♂️ 🤼\u200d♀️ 🤽 🤽\u200d♂️ 🤽\u200d♀️ 🤾 🤾\u200d♂️ 🤾\u200d♀️ 🤹 🤹\u200d♂️ 🤹\u200d♀️ 🧘 🧘\u200d♂️ 🧘\u200d♀️ 🛀 🛌 🧑\u200d🤝\u200d🧑 👭 👫 👬 💏 👩\u200d❤️\u200d💋\u200d👨 👨\u200d❤️\u200d💋\u200d👨 👩\u200d❤️\u200d💋\u200d👩 💑 👩\u200d❤️\u200d👨 👨\u200d❤️\u200d👨 👩\u200d❤️\u200d👩 👪 👨\u200d👩\u200d👦 👨\u200d👩\u200d👧 👨\u200d👩\u200d👧\u200d👦 👨\u200d👩\u200d👦\u200d👦 👨\u200d👩\u200d👧\u200d👧 👨\u200d👨\u200d👦 👨\u200d👨\u200d👧 👨\u200d👨\u200d👧\u200d👦 👨\u200d👨\u200d👦\u200d👦 👨\u200d👨\u200d👧\u200d👧 👩\u200d👩\u200d👦 👩\u200d👩\u200d👧 👩\u200d👩\u200d👧\u200d👦 👩\u200d👩\u200d👦\u200d👦 👩\u200d👩\u200d👧\u200d👧 👨\u200d👦 👨\u200d👦\u200d👦 👨\u200d👧 👨\u200d👧\u200d👦 👨\u200d👧\u200d👧 👩\u200d👦 👩\u200d👦\u200d👦 👩\u200d👧 👩\u200d👧\u200d👦 👩\u200d👧\u200d👧 🗣️ 👤 👥 🫂 👣';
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
 1374026:         r4 = {'👋': '👋🏻 👋🏼 👋🏽 👋🏾 👋🏿', '🤚': '🤚🏻 🤚🏼 🤚🏽 🤚🏾 🤚🏿', '🖐️': '🖐🏻 🖐🏼 🖐🏽 🖐🏾 🖐🏿', '✋': '✋🏻 ✋🏼 ✋🏽 ✋🏾 ✋🏿', '🖖': '🖖🏻 🖖🏼 🖖🏽 🖖🏾 🖖🏿', '🫱': '🫱🏻 🫱🏼 🫱🏽 🫱🏾 🫱🏿', '🫲': '🫲🏻 🫲🏼 🫲🏽 🫲🏾 🫲🏿', '🫳': '🫳🏻 🫳🏼 🫳🏽 🫳🏾 🫳🏿', '🫴': '🫴🏻 🫴🏼 🫴🏽 🫴🏾 🫴🏿', '🫷': '🫷🏻 🫷🏼 🫷🏽 🫷🏾 🫷🏿', '🫸': '🫸🏻 🫸🏼 🫸🏽 🫸🏾 🫸🏿', '👌': '👌🏻 👌🏼 👌🏽 👌🏾 👌🏿', '🤌': '🤌🏻 🤌🏼 🤌🏽 🤌🏾 🤌🏿', '🤏': '🤏🏻 🤏🏼 🤏🏽 🤏🏾 🤏🏿', '✌️': '✌🏻 ✌🏼 ✌🏽 ✌🏾 ✌🏿', '🤞': '🤞🏻 🤞🏼 🤞🏽 🤞🏾 🤞🏿', '🫰': '🫰🏻 🫰🏼 🫰🏽 🫰🏾 🫰🏿', '🤟': '🤟🏻 🤟🏼 🤟🏽 🤟🏾 🤟🏿', '🤘': '🤘🏻 🤘🏼 🤘🏽 🤘🏾 🤘🏿', '🤙': '🤙🏻 🤙🏼 🤙🏽 🤙🏾 🤙🏿', '👈': '👈🏻 👈🏼 👈🏽 👈🏾 👈🏿', '👉': '👉🏻 👉🏼 👉🏽 👉🏾 👉🏿', '👆': '👆🏻 👆🏼 👆🏽 👆🏾 👆🏿', '🖕': '🖕🏻 🖕🏼 🖕🏽 🖕🏾 🖕🏿', '👇': '👇🏻 👇🏼 👇🏽 👇🏾 👇🏿', '☝️': '☝🏻 ☝🏼 ☝🏽 ☝🏾 ☝🏿', '🫵': '🫵🏻 🫵🏼 🫵🏽 🫵🏾 🫵🏿', '👍': '👍🏻 👍🏼 👍🏽 👍🏾 👍🏿', '👎': '👎🏻 👎🏼 👎🏽 👎🏾 👎🏿', '✊': '✊🏻 ✊🏼 ✊🏽 ✊🏾 ✊🏿', '👊': '👊🏻 👊🏼 👊🏽 👊🏾 👊🏿', '🤛': '🤛🏻 🤛🏼 🤛🏽 🤛🏾 🤛🏿', '🤜': '🤜🏻 🤜🏼 🤜🏽 🤜🏾 🤜🏿', '👏': '👏🏻 👏🏼 👏🏽 👏🏾 👏🏿', '🙌': '🙌🏻 🙌🏼 🙌🏽 🙌🏾 🙌🏿', '🫶': '🫶🏻 🫶🏼 🫶🏽 🫶🏾 🫶🏿', '👐': '👐🏻 👐🏼 👐🏽 👐🏾 👐🏿', '🤲': '🤲🏻 🤲🏼 🤲🏽 🤲🏾 🤲🏿', '🤝': '🤝🏻 🤝🏼 🤝🏽 🤝🏾 🤝🏿', '🙏': '🙏🏻 🙏🏼 🙏🏽 🙏🏾 🙏🏿', '✍️': '✍🏻 ✍🏼 ✍🏽 ✍🏾 ✍🏿', '💅': '💅🏻 💅🏼 💅🏽 💅🏾 💅🏿', '🤳': '🤳🏻 🤳🏼 🤳🏽 🤳🏾 🤳🏿', '💪': '💪🏻 💪🏼 💪🏽 💪🏾 💪🏿', '🦵': '🦵🏻 🦵🏼 🦵🏽 🦵🏾 🦵🏿', '🦶': '🦶🏻 🦶🏼 🦶🏽 🦶🏾 🦶🏿', '👂': '👂🏻 👂🏼 👂🏽 👂🏾 👂🏿', '🦻': '🦻🏻 🦻🏼 🦻🏽 🦻🏾 🦻🏿', '👃': '👃🏻 👃🏼 👃🏽 👃🏾 👃🏿', '👶': '👶🏻 👶🏼 👶🏽 👶🏾 👶🏿', '🧒': '🧒🏻 🧒🏼 🧒🏽 🧒🏾 🧒🏿', '👦': '👦🏻 👦🏼 👦🏽 👦🏾 👦🏿', '👧': '👧🏻 👧🏼 👧🏽 👧🏾 👧🏿', '🧑': '🧑🏻 🧑🏼 🧑🏽 🧑🏾 🧑🏿', '👱': '👱🏻 👱🏼 👱🏽 👱🏾 👱🏿', '👨': '👨🏻 👨🏼 👨🏽 👨🏾 👨🏿', '🧔': '🧔🏻 🧔🏼 🧔🏽 🧔🏾 🧔🏿', '🧔\u200d♂️': '🧔🏻\u200d♂️ 🧔🏼\u200d♂️ 🧔🏽\u200d♂️ 🧔🏾\u200d♂️ 🧔🏿\u200d♂️', '🧔\u200d♀️': '🧔🏻\u200d♀️ 🧔🏼\u200d♀️ 🧔🏽\u200d♀️ 🧔🏾\u200d♀️ 🧔🏿\u200d♀️', '👨\u200d🦰': '👨🏻\u200d🦰 👨🏼\u200d🦰 👨🏽\u200d🦰 👨🏾\u200d🦰 👨🏿\u200d🦰', '👨\u200d🦱': '👨🏻\u200d🦱 👨🏼\u200d🦱 👨🏽\u200d🦱 👨🏾\u200d🦱 👨🏿\u200d🦱', '👨\u200d🦳': '👨🏻\u200d🦳 👨🏼\u200d🦳 👨🏽\u200d🦳 👨🏾\u200d🦳 👨🏿\u200d🦳', '👨\u200d🦲': '👨🏻\u200d🦲 👨🏼\u200d🦲 👨🏽\u200d🦲 👨🏾\u200d🦲 👨🏿\u200d🦲', '👩': '👩🏻 👩🏼 👩🏽 👩🏾 👩🏿', '👩\u200d🦰': '👩🏻\u200d🦰 👩🏼\u200d🦰 👩🏽\u200d🦰 👩🏾\u200d🦰 👩🏿\u200d🦰', '🧑\u200d🦰': '🧑🏻\u200d🦰 🧑🏼\u200d🦰 🧑🏽\u200d🦰 🧑🏾\u200d🦰 🧑🏿\u200d🦰', '👩\u200d🦱': '👩🏻\u200d🦱 👩🏼\u200d🦱 👩🏽\u200d🦱 👩🏾\u200d🦱 👩🏿\u200d🦱', '🧑\u200d🦱': '🧑🏻\u200d🦱 🧑🏼\u200d🦱 🧑🏽\u200d🦱 🧑🏾\u200d🦱 🧑🏿\u200d🦱', '👩\u200d🦳': '👩🏻\u200d🦳 👩🏼\u200d🦳 👩🏽\u200d🦳 👩🏾\u200d🦳 👩🏿\u200d🦳', '🧑\u200d🦳': '🧑🏻\u200d🦳 🧑🏼\u200d🦳 🧑🏽\u200d🦳 🧑🏾\u200d🦳 🧑🏿\u200d🦳', '👩\u200d🦲': '👩🏻\u200d🦲 👩🏼\u200d🦲 👩🏽\u200d🦲 👩🏾\u200d🦲 👩🏿\u200d🦲', '🧑\u200d🦲': '🧑🏻\u200d🦲 🧑🏼\u200d🦲 🧑🏽\u200d🦲 🧑🏾\u200d🦲 🧑🏿\u200d🦲', '👱\u200d♀️': '👱🏻\u200d♀️ 👱🏼\u200d♀️ 👱🏽\u200d♀️ 👱🏾\u200d♀️ 👱🏿\u200d♀️', '👱\u200d♂️': '👱🏻\u200d♂️ 👱🏼\u200d♂️ 👱🏽\u200d♂️ 👱🏾\u200d♂️ 👱🏿\u200d♂️', '🧓': '🧓🏻 🧓🏼 🧓🏽 🧓🏾 🧓🏿', '👴': '👴🏻 👴🏼 👴🏽 👴🏾 👴🏿', '👵': '👵🏻 👵🏼 👵🏽 👵🏾 👵🏿', '🙍': '🙍🏻 🙍🏼 🙍🏽 🙍🏾 🙍🏿', '🙍\u200d♂️': '🙍🏻\u200d♂️ 🙍🏼\u200d♂️ 🙍🏽\u200d♂️ 🙍🏾\u200d♂️ 🙍🏿\u200d♂️', '🙍\u200d♀️': '🙍🏻\u200d♀️ 🙍🏼\u200d♀️ 🙍🏽\u200d♀️ 🙍🏾\u200d♀️ 🙍🏿\u200d♀️', '🙎': '🙎🏻 🙎🏼 🙎🏽 🙎🏾 🙎🏿', '🙎\u200d♂️': '🙎🏻\u200d♂️ 🙎🏼\u200d♂️ 🙎🏽\u200d♂️ 🙎🏾\u200d♂️ 🙎🏿\u200d♂️', '🙎\u200d♀️': '🙎🏻\u200d♀️ 🙎🏼\u200d♀️ 🙎🏽\u200d♀️ 🙎🏾\u200d♀️ 🙎🏿\u200d♀️', '🙅': '🙅🏻 🙅🏼 🙅🏽 🙅🏾 🙅🏿', '🙅\u200d♂️': '🙅🏻\u200d♂️ 🙅🏼\u200d♂️ 🙅🏽\u200d♂️ 🙅🏾\u200d♂️ 🙅🏿\u200d♂️', '🙅\u200d♀️': '🙅🏻\u200d♀️ 🙅🏼\u200d♀️ 🙅🏽\u200d♀️ 🙅🏾\u200d♀️ 🙅🏿\u200d♀️', '🙆': '🙆🏻 🙆🏼 🙆🏽 🙆🏾 🙆🏿', '🙆\u200d♂️': '🙆🏻\u200d♂️ 🙆🏼\u200d♂️ 🙆🏽\u200d♂️ 🙆🏾\u200d♂️ 🙆🏿\u200d♂️', '🙆\u200d♀️': '🙆🏻\u200d♀️ 🙆🏼\u200d♀️ 🙆🏽\u200d♀️ 🙆🏾\u200d♀️ 🙆🏿\u200d♀️', '💁': '💁🏻 💁🏼 💁🏽 💁🏾 💁🏿', '💁\u200d♂️': '💁🏻\u200d♂️ 💁🏼\u200d♂️ 💁🏽\u200d♂️ 💁🏾\u200d♂️ 💁🏿\u200d♂️', '💁\u200d♀️': '💁🏻\u200d♀️ 💁🏼\u200d♀️ 💁🏽\u200d♀️ 💁🏾\u200d♀️ 💁🏿\u200d♀️', '🙋': '🙋🏻 🙋🏼 🙋🏽 🙋🏾 🙋🏿', '🙋\u200d♂️': '🙋🏻\u200d♂️ 🙋🏼\u200d♂️ 🙋🏽\u200d♂️ 🙋🏾\u200d♂️ 🙋🏿\u200d♂️', '🙋\u200d♀️': '🙋🏻\u200d♀️ 🙋🏼\u200d♀️ 🙋🏽\u200d♀️ 🙋🏾\u200d♀️ 🙋🏿\u200d♀️', '🧏': '🧏🏻 🧏🏼 🧏🏽 🧏🏾 🧏🏿', '🧏\u200d♂️': '🧏🏻\u200d♂️ 🧏🏼\u200d♂️ 🧏🏽\u200d♂️ 🧏🏾\u200d♂️ 🧏🏿\u200d♂️', '🧏\u200d♀️': '🧏🏻\u200d♀️ 🧏🏼\u200d♀️ 🧏🏽\u200d♀️ 🧏🏾\u200d♀️ 🧏🏿\u200d♀️', '🙇': '🙇🏻 🙇🏼 🙇🏽 🙇🏾 🙇🏿', '🙇\u200d♂️': '🙇🏻\u200d♂️ 🙇🏼\u200d♂️ 🙇🏽\u200d♂️ 🙇🏾\u200d♂️ 🙇🏿\u200d♂️', '🙇\u200d♀️': '🙇🏻\u200d♀️ 🙇🏼\u200d♀️ 🙇🏽\u200d♀️ 🙇🏾\u200d♀️ 🙇🏿\u200d♀️', '🤦': '🤦🏻 🤦🏼 🤦🏽 🤦🏾 🤦🏿', '🤦\u200d♂️': '🤦🏻\u200d♂️ 🤦🏼\u200d♂️ 🤦🏽\u200d♂️ 🤦🏾\u200d♂️ 🤦🏿\u200d♂️', '🤦\u200d♀️': '🤦🏻\u200d♀️ 🤦🏼\u200d♀️ 🤦🏽\u200d♀️ 🤦🏾\u200d♀️ 🤦🏿\u200d♀️', '🤷': '🤷🏻 🤷🏼 🤷🏽 🤷🏾 🤷🏿', '🤷\u200d♂️': '🤷🏻\u200d♂️ 🤷🏼\u200d♂️ 🤷🏽\u200d♂️ 🤷🏾\u200d♂️ 🤷🏿\u200d♂️', '🤷\u200d♀️': '🤷🏻\u200d♀️ 🤷🏼\u200d♀️ 🤷🏽\u200d♀️ 🤷🏾\u200d♀️ 🤷🏿\u200d♀️', '🧑\u200d⚕️': '🧑🏻\u200d⚕️ 🧑🏼\u200d⚕️ 🧑🏽\u200d⚕️ 🧑🏾\u200d⚕️ 🧑🏿\u200d⚕️', '👨\u200d⚕️': '👨🏻\u200d⚕️ 👨🏼\u200d⚕️ 👨🏽\u200d⚕️ 👨🏾\u200d⚕️ 👨🏿\u200d⚕️', '👩\u200d⚕️': '👩🏻\u200d⚕️ 👩🏼\u200d⚕️ 👩🏽\u200d⚕️ 👩🏾\u200d⚕️ 👩🏿\u200d⚕️', '🧑\u200d🎓': '🧑🏻\u200d🎓 🧑🏼\u200d🎓 🧑🏽\u200d🎓 🧑🏾\u200d🎓 🧑🏿\u200d🎓', '👨\u200d🎓': '👨🏻\u200d🎓 👨🏼\u200d🎓 👨🏽\u200d🎓 👨🏾\u200d🎓 👨🏿\u200d🎓', '👩\u200d🎓': '👩🏻\u200d🎓 👩🏼\u200d🎓 👩🏽\u200d🎓 👩🏾\u200d🎓 👩🏿\u200d🎓', '🧑\u200d🏫': '🧑🏻\u200d🏫 🧑🏼\u200d🏫 🧑🏽\u200d🏫 🧑🏾\u200d🏫 🧑🏿\u200d🏫', '👨\u200d🏫': '👨🏻\u200d🏫 👨🏼\u200d🏫 👨🏽\u200d🏫 👨🏾\u200d🏫 👨🏿\u200d🏫', '👩\u200d🏫': '👩🏻\u200d🏫 👩🏼\u200d🏫 👩🏽\u200d🏫 👩🏾\u200d🏫 👩🏿\u200d🏫', '🧑\u200d⚖️': '🧑🏻\u200d⚖️ 🧑🏼\u200d⚖️ 🧑🏽\u200d⚖️ 🧑🏾\u200d⚖️ 🧑🏿\u200d⚖️', '👨\u200d⚖️': '👨🏻\u200d⚖️ 👨🏼\u200d⚖️ 👨🏽\u200d⚖️ 👨🏾\u200d⚖️ 👨🏿\u200d⚖️', '👩\u200d⚖️': '👩🏻\u200d⚖️ 👩🏼\u200d⚖️ 👩🏽\u200d⚖️ 👩🏾\u200d⚖️ 👩🏿\u200d⚖️', '🧑\u200d🌾': '🧑🏻\u200d🌾 🧑🏼\u200d🌾 🧑🏽\u200d🌾 🧑🏾\u200d🌾 🧑🏿\u200d🌾', '👨\u200d🌾': '👨🏻\u200d🌾 👨🏼\u200d🌾 👨🏽\u200d🌾 👨🏾\u200d🌾 👨🏿\u200d🌾', '👩\u200d🌾': '👩🏻\u200d🌾 👩🏼\u200d🌾 👩🏽\u200d🌾 👩🏾\u200d🌾 👩🏿\u200d🌾', '🧑\u200d🍳': '🧑🏻\u200d🍳 🧑🏼\u200d🍳 🧑🏽\u200d🍳 🧑🏾\u200d🍳 🧑🏿\u200d🍳', '👨\u200d🍳': '👨🏻\u200d🍳 👨🏼\u200d🍳 👨🏽\u200d🍳 👨🏾\u200d🍳 👨🏿\u200d🍳', '👩\u200d🍳': '👩🏻\u200d🍳 👩🏼\u200d🍳 👩🏽\u200d🍳 👩🏾\u200d🍳 👩🏿\u200d🍳', '🧑\u200d🔧': '🧑🏻\u200d🔧 🧑🏼\u200d🔧 🧑🏽\u200d🔧 🧑🏾\u200d🔧 🧑🏿\u200d🔧', '👨\u200d🔧': '👨🏻\u200d🔧 👨🏼\u200d🔧 👨🏽\u200d🔧 👨🏾\u200d🔧 👨🏿\u200d🔧', '👩\u200d🔧': '👩🏻\u200d🔧 👩🏼\u200d🔧 👩🏽\u200d🔧 👩🏾\u200d🔧 👩🏿\u200d🔧', '🧑\u200d🏭': '🧑🏻\u200d🏭 🧑🏼\u200d🏭 🧑🏽\u200d🏭 🧑🏾\u200d🏭 🧑🏿\u200d🏭', '👨\u200d🏭': '👨🏻\u200d🏭 👨🏼\u200d🏭 👨🏽\u200d🏭 👨🏾\u200d🏭 👨🏿\u200d🏭', '👩\u200d🏭': '👩🏻\u200d🏭 👩🏼\u200d🏭 👩🏽\u200d🏭 👩🏾\u200d🏭 👩🏿\u200d🏭', '🧑\u200d💼': '🧑🏻\u200d💼 🧑🏼\u200d💼 🧑🏽\u200d💼 🧑🏾\u200d💼 🧑🏿\u200d💼', '👨\u200d💼': '👨🏻\u200d💼 👨🏼\u200d💼 👨🏽\u200d💼 👨🏾\u200d💼 👨🏿\u200d💼', '👩\u200d💼': '👩🏻\u200d💼 👩🏼\u200d💼 👩🏽\u200d💼 👩🏾\u200d💼 👩🏿\u200d💼', '🧑\u200d🔬': '🧑🏻\u200d🔬 🧑🏼\u200d🔬 🧑🏽\u200d🔬 🧑🏾\u200d🔬 🧑🏿\u200d🔬', '👨\u200d🔬': '👨🏻\u200d🔬 👨🏼\u200d🔬 👨🏽\u200d🔬 👨🏾\u200d🔬 👨🏿\u200d🔬', '👩\u200d🔬': '👩🏻\u200d🔬 👩🏼\u200d🔬 👩🏽\u200d🔬 👩🏾\u200d🔬 👩🏿\u200d🔬', '🧑\u200d💻': '🧑🏻\u200d💻 🧑🏼\u200d💻 🧑🏽\u200d💻 🧑🏾\u200d💻 🧑🏿\u200d💻', '👨\u200d💻': '👨🏻\u200d💻 👨🏼\u200d💻 👨🏽\u200d💻 👨🏾\u200d💻 👨🏿\u200d💻', '👩\u200d💻': '👩🏻\u200d💻 👩🏼\u200d💻 👩🏽\u200d💻 👩🏾\u200d💻 👩🏿\u200d💻', '🧑\u200d🎤': '🧑🏻\u200d🎤 🧑🏼\u200d🎤 🧑🏽\u200d🎤 🧑🏾\u200d🎤 🧑🏿\u200d🎤', '👨\u200d🎤': '👨🏻\u200d🎤 👨🏼\u200d🎤 👨🏽\u200d🎤 👨🏾\u200d🎤 👨🏿\u200d🎤', '👩\u200d🎤': '👩🏻\u200d🎤 👩🏼\u200d🎤 👩🏽\u200d🎤 👩🏾\u200d🎤 👩🏿\u200d🎤', '🧑\u200d🎨': '🧑🏻\u200d🎨 🧑🏼\u200d🎨 🧑🏽\u200d🎨 🧑🏾\u200d🎨 🧑🏿\u200d🎨', '👨\u200d🎨': '👨🏻\u200d🎨 👨🏼\u200d🎨 👨🏽\u200d🎨 👨🏾\u200d🎨 👨🏿\u200d🎨', '👩\u200d🎨': '👩🏻\u200d🎨 👩🏼\u200d🎨 👩🏽\u200d🎨 👩🏾\u200d🎨 👩🏿\u200d🎨', '🧑\u200d✈️': '🧑🏻\u200d✈️ 🧑🏼\u200d✈️ 🧑🏽\u200d✈️ 🧑🏾\u200d✈️ 🧑🏿\u200d✈️', '👨\u200d✈️': '👨🏻\u200d✈️ 👨🏼\u200d✈️ 👨🏽\u200d✈️ 👨🏾\u200d✈️ 👨🏿\u200d✈️', '👩\u200d✈️': '👩🏻\u200d✈️ 👩🏼\u200d✈️ 👩🏽\u200d✈️ 👩🏾\u200d✈️ 👩🏿\u200d✈️', '🧑\u200d🚀': '🧑🏻\u200d🚀 🧑🏼\u200d🚀 🧑🏽\u200d🚀 🧑🏾\u200d🚀 🧑🏿\u200d🚀', '👨\u200d🚀': '👨🏻\u200d🚀 👨🏼\u200d🚀 👨🏽\u200d🚀 👨🏾\u200d🚀 👨🏿\u200d🚀', '👩\u200d🚀': '👩🏻\u200d🚀 👩🏼\u200d🚀 👩🏽\u200d🚀 👩🏾\u200d🚀 👩🏿\u200d🚀', '🧑\u200d🚒': '🧑🏻\u200d🚒 🧑🏼\u200d🚒 🧑🏽\u200d🚒 🧑🏾\u200d🚒 🧑🏿\u200d🚒', '👨\u200d🚒': '👨🏻\u200d🚒 👨🏼\u200d🚒 👨🏽\u200d🚒 👨🏾\u200d🚒 👨🏿\u200d🚒', '👩\u200d🚒': '👩🏻\u200d🚒 👩🏼\u200d🚒 👩🏽\u200d🚒 👩🏾\u200d🚒 👩🏿\u200d🚒', '👮': '👮🏻 👮🏼 👮🏽 👮🏾 👮🏿', '👮\u200d♂️': '👮🏻\u200d♂️ 👮🏼\u200d♂️ 👮🏽\u200d♂️ 👮🏾\u200d♂️ 👮🏿\u200d♂️', '👮\u200d♀️': '👮🏻\u200d♀️ 👮🏼\u200d♀️ 👮🏽\u200d♀️ 👮🏾\u200d♀️ 👮🏿\u200d♀️', '🕵️': '🕵🏻 🕵🏼 🕵🏽 🕵🏾 🕵🏿', '🕵️\u200d♂️': '🕵🏻\u200d♂️ 🕵🏼\u200d♂️ 🕵🏽\u200d♂️ 🕵🏾\u200d♂️ 🕵🏿\u200d♂️', '🕵️\u200d♀️': '🕵🏻\u200d♀️ 🕵🏼\u200d♀️ 🕵🏽\u200d♀️ 🕵🏾\u200d♀️ 🕵🏿\u200d♀️', '💂': '💂🏻 💂🏼 💂🏽 💂🏾 💂🏿', '💂\u200d♂️': '💂🏻\u200d♂️ 💂🏼\u200d♂️ 💂🏽\u200d♂️ 💂🏾\u200d♂️ 💂🏿\u200d♂️', '💂\u200d♀️': '💂🏻\u200d♀️ 💂🏼\u200d♀️ 💂🏽\u200d♀️ 💂🏾\u200d♀️ 💂🏿\u200d♀️', '🥷': '🥷🏻 🥷🏼 🥷🏽 🥷🏾 🥷🏿', '👷': '👷🏻 👷🏼 👷🏽 👷🏾 👷🏿', '👷\u200d♂️': '👷🏻\u200d♂️ 👷🏼\u200d♂️ 👷🏽\u200d♂️ 👷🏾\u200d♂️ 👷🏿\u200d♂️', '👷\u200d♀️': '👷🏻\u200d♀️ 👷🏼\u200d♀️ 👷🏽\u200d♀️ 👷🏾\u200d♀️ 👷🏿\u200d♀️', '🫅': '🫅🏻 🫅🏼 🫅🏽 🫅🏾 🫅🏿', '🤴': '🤴🏻 🤴🏼 🤴🏽 🤴🏾 🤴🏿', '👸': '👸🏻 👸🏼 👸🏽 👸🏾 👸🏿', '👳': '👳🏻 👳🏼 👳🏽 👳🏾 👳🏿', '👳\u200d♂️': '👳🏻\u200d♂️ 👳🏼\u200d♂️ 👳🏽\u200d♂️ 👳🏾\u200d♂️ 👳🏿\u200d♂️', '👳\u200d♀️': '👳🏻\u200d♀️ 👳🏼\u200d♀️ 👳🏽\u200d♀️ 👳🏾\u200d♀️ 👳🏿\u200d♀️', '👲': '👲🏻 👲🏼 👲🏽 👲🏾 👲🏿', '🧕': '🧕🏻 🧕🏼 🧕🏽 🧕🏾 🧕🏿', '🤵': '🤵🏻 🤵🏼 🤵🏽 🤵🏾 🤵🏿', '🤵\u200d♂️': '🤵🏻\u200d♂️ 🤵🏼\u200d♂️ 🤵🏽\u200d♂️ 🤵🏾\u200d♂️ 🤵🏿\u200d♂️', '🤵\u200d♀️': '🤵🏻\u200d♀️ 🤵🏼\u200d♀️ 🤵🏽\u200d♀️ 🤵🏾\u200d♀️ 🤵🏿\u200d♀️', '👰': '👰🏻 👰🏼 👰🏽 👰🏾 👰🏿', '👰\u200d♂️': '👰🏻\u200d♂️ 👰🏼\u200d♂️ 👰🏽\u200d♂️ 👰🏾\u200d♂️ 👰🏿\u200d♂️', '👰\u200d♀️': '👰🏻\u200d♀️ 👰🏼\u200d♀️ 👰🏽\u200d♀️ 👰🏾\u200d♀️ 👰🏿\u200d♀️', '🤰': '🤰🏻 🤰🏼 🤰🏽 🤰🏾 🤰🏿', '🫃': '🫃🏻 🫃🏼 🫃🏽 🫃🏾 🫃🏿', '🫄': '🫄🏻 🫄🏼 🫄🏽 🫄🏾 🫄🏿', '🤱': '🤱🏻 🤱🏼 🤱🏽 🤱🏾 🤱🏿', '👩\u200d🍼': '👩🏻\u200d🍼 👩🏼\u200d🍼 👩🏽\u200d🍼 👩🏾\u200d🍼 👩🏿\u200d🍼', '👨\u200d🍼': '👨🏻\u200d🍼 👨🏼\u200d🍼 👨🏽\u200d🍼 👨🏾\u200d🍼 👨🏿\u200d🍼', '🧑\u200d🍼': '🧑🏻\u200d🍼 🧑🏼\u200d🍼 🧑🏽\u200d🍼 🧑🏾\u200d🍼 🧑🏿\u200d🍼', '👼': '👼🏻 👼🏼 👼🏽 👼🏾 👼🏿', '🎅': '🎅🏻 🎅🏼 🎅🏽 🎅🏾 🎅🏿', '🤶': '🤶🏻 🤶🏼 🤶🏽 🤶🏾 🤶🏿', '🧑\u200d🎄': '🧑🏻\u200d🎄 🧑🏼\u200d🎄 🧑🏽\u200d🎄 🧑🏾\u200d🎄 🧑🏿\u200d🎄', '🦸': '🦸🏻 🦸🏼 🦸🏽 🦸🏾 🦸🏿', '🦸\u200d♂️': '🦸🏻\u200d♂️ 🦸🏼\u200d♂️ 🦸🏽\u200d♂️ 🦸🏾\u200d♂️ 🦸🏿\u200d♂️', '🦸\u200d♀️': '🦸🏻\u200d♀️ 🦸🏼\u200d♀️ 🦸🏽\u200d♀️ 🦸🏾\u200d♀️ 🦸🏿\u200d♀️', '🦹': '🦹🏻 🦹🏼 🦹🏽 🦹🏾 🦹🏿', '🦹\u200d♂️': '🦹🏻\u200d♂️ 🦹🏼\u200d♂️ 🦹🏽\u200d♂️ 🦹🏾\u200d♂️ 🦹🏿\u200d♂️', '🦹\u200d♀️': '🦹🏻\u200d♀️ 🦹🏼\u200d♀️ 🦹🏽\u200d♀️ 🦹🏾\u200d♀️ 🦹🏿\u200d♀️', '🧙': '🧙🏻 🧙🏼 🧙🏽 🧙🏾 🧙🏿', '🧙\u200d♂️': '🧙🏻\u200d♂️ 🧙🏼\u200d♂️ 🧙🏽\u200d♂️ 🧙🏾\u200d♂️ 🧙🏿\u200d♂️', '🧙\u200d♀️': '🧙🏻\u200d♀️ 🧙🏼\u200d♀️ 🧙🏽\u200d♀️ 🧙🏾\u200d♀️ 🧙🏿\u200d♀️', '🧚': '🧚🏻 🧚🏼 🧚🏽 🧚🏾 🧚🏿', '🧚\u200d♂️': '🧚🏻\u200d♂️ 🧚🏼\u200d♂️ 🧚🏽\u200d♂️ 🧚🏾\u200d♂️ 🧚🏿\u200d♂️', '🧚\u200d♀️': '🧚🏻\u200d♀️ 🧚🏼\u200d♀️ 🧚🏽\u200d♀️ 🧚🏾\u200d♀️ 🧚🏿\u200d♀️', '🧛': '🧛🏻 🧛🏼 🧛🏽 🧛🏾 🧛🏿', '🧛\u200d♂️': '🧛🏻\u200d♂️ 🧛🏼\u200d♂️ 🧛🏽\u200d♂️ 🧛🏾\u200d♂️ 🧛🏿\u200d♂️', '🧛\u200d♀️': '🧛🏻\u200d♀️ 🧛🏼\u200d♀️ 🧛🏽\u200d♀️ 🧛🏾\u200d♀️ 🧛🏿\u200d♀️', '🧜': '🧜🏻 🧜🏼 🧜🏽 🧜🏾 🧜🏿', '🧜\u200d♂️': '🧜🏻\u200d♂️ 🧜🏼\u200d♂️ 🧜🏽\u200d♂️ 🧜🏾\u200d♂️ 🧜🏿\u200d♂️', '🧜\u200d♀️': '🧜🏻\u200d♀️ 🧜🏼\u200d♀️ 🧜🏽\u200d♀️ 🧜🏾\u200d♀️ 🧜🏿\u200d♀️', '🧝': '🧝🏻 🧝🏼 🧝🏽 🧝🏾 🧝🏿', '🧝\u200d♂️': '🧝🏻\u200d♂️ 🧝🏼\u200d♂️ 🧝🏽\u200d♂️ 🧝🏾\u200d♂️ 🧝🏿\u200d♂️', '🧝\u200d♀️': '🧝🏻\u200d♀️ 🧝🏼\u200d♀️ 🧝🏽\u200d♀️ 🧝🏾\u200d♀️ 🧝🏿\u200d♀️', '💆': '💆🏻 💆🏼 💆🏽 💆🏾 💆🏿', '💆\u200d♂️': '💆🏻\u200d♂️ 💆🏼\u200d♂️ 💆🏽\u200d♂️ 💆🏾\u200d♂️ 💆🏿\u200d♂️', '💆\u200d♀️': '💆🏻\u200d♀️ 💆🏼\u200d♀️ 💆🏽\u200d♀️ 💆🏾\u200d♀️ 💆🏿\u200d♀️', '💇': '💇🏻 💇🏼 💇🏽 💇🏾 💇🏿', '💇\u200d♂️': '💇🏻\u200d♂️ 💇🏼\u200d♂️ 💇🏽\u200d♂️ 💇🏾\u200d♂️ 💇🏿\u200d♂️', '💇\u200d♀️': '💇🏻\u200d♀️ 💇🏼\u200d♀️ 💇🏽\u200d♀️ 💇🏾\u200d♀️ 💇🏿\u200d♀️', '🚶': '🚶🏻 🚶🏼 🚶🏽 🚶🏾 🚶🏿', '🚶\u200d♂️': '🚶🏻\u200d♂️ 🚶🏼\u200d♂️ 🚶🏽\u200d♂️ 🚶🏾\u200d♂️ 🚶🏿\u200d♂️', '🚶\u200d♀️': '🚶🏻\u200d♀️ 🚶🏼\u200d♀️ 🚶🏽\u200d♀️ 🚶🏾\u200d♀️ 🚶🏿\u200d♀️', '🧍': '🧍🏻 🧍🏼 🧍🏽 🧍🏾 🧍🏿', '🧍\u200d♂️': '🧍🏻\u200d♂️ 🧍🏼\u200d♂️ 🧍🏽\u200d♂️ 🧍🏾\u200d♂️ 🧍🏿\u200d♂️', '🧍\u200d♀️': '🧍🏻\u200d♀️ 🧍🏼\u200d♀️ 🧍🏽\u200d♀️ 🧍🏾\u200d♀️ 🧍🏿\u200d♀️', '🧎': '🧎🏻 🧎🏼 🧎🏽 🧎🏾 🧎🏿', '🧎\u200d♂️': '🧎🏻\u200d♂️ 🧎🏼\u200d♂️ 🧎🏽\u200d♂️ 🧎🏾\u200d♂️ 🧎🏿\u200d♂️', '🧎\u200d♀️': '🧎🏻\u200d♀️ 🧎🏼\u200d♀️ 🧎🏽\u200d♀️ 🧎🏾\u200d♀️ 🧎🏿\u200d♀️', '🧑\u200d🦯': '🧑🏻\u200d🦯 🧑🏼\u200d🦯 🧑🏽\u200d🦯 🧑🏾\u200d🦯 🧑🏿\u200d🦯', '👨\u200d🦯': '👨🏻\u200d🦯 👨🏼\u200d🦯 👨🏽\u200d🦯 👨🏾\u200d🦯 👨🏿\u200d🦯', '👩\u200d🦯': '👩🏻\u200d🦯 👩🏼\u200d🦯 👩🏽\u200d🦯 👩🏾\u200d🦯 👩🏿\u200d🦯', '🧑\u200d🦼': '🧑🏻\u200d🦼 🧑🏼\u200d🦼 🧑🏽\u200d🦼 🧑🏾\u200d🦼 🧑🏿\u200d🦼', '👨\u200d🦼': '👨🏻\u200d🦼 👨🏼\u200d🦼 👨🏽\u200d🦼 👨🏾\u200d🦼 👨🏿\u200d🦼', '👩\u200d🦼': '👩🏻\u200d🦼 👩🏼\u200d🦼 👩🏽\u200d🦼 👩🏾\u200d🦼 👩🏿\u200d🦼', '🧑\u200d🦽': '🧑🏻\u200d🦽 🧑🏼\u200d🦽 🧑🏽\u200d🦽 🧑🏾\u200d🦽 🧑🏿\u200d🦽', '👨\u200d🦽': '👨🏻\u200d🦽 👨🏼\u200d🦽 👨🏽\u200d🦽 👨🏾\u200d🦽 👨🏿\u200d🦽', '👩\u200d🦽': '👩🏻\u200d🦽 👩🏼\u200d🦽 👩🏽\u200d🦽 👩🏾\u200d🦽 👩🏿\u200d🦽', '🏃': '🏃🏻 🏃🏼 🏃🏽 🏃🏾 🏃🏿', '🏃\u200d♂️': '🏃🏻\u200d♂️ 🏃🏼\u200d♂️ 🏃🏽\u200d♂️ 🏃🏾\u200d♂️ 🏃🏿\u200d♂️', '🏃\u200d♀️': '🏃🏻\u200d♀️ 🏃🏼\u200d♀️ 🏃🏽\u200d♀️ 🏃🏾\u200d♀️ 🏃🏿\u200d♀️', '💃': '💃🏻 💃🏼 💃🏽 💃🏾 💃🏿', '🕺': '🕺🏻 🕺🏼 🕺🏽 🕺🏾 🕺🏿', '🕴️': '🕴🏻 🕴🏼 🕴🏽 🕴🏾 🕴🏿', '🧖': '🧖🏻 🧖🏼 🧖🏽 🧖🏾 🧖🏿', '🧖\u200d♂️': '🧖🏻\u200d♂️ 🧖🏼\u200d♂️ 🧖🏽\u200d♂️ 🧖🏾\u200d♂️ 🧖🏿\u200d♂️', '🧖\u200d♀️': '🧖🏻\u200d♀️ 🧖🏼\u200d♀️ 🧖🏽\u200d♀️ 🧖🏾\u200d♀️ 🧖🏿\u200d♀️', '🧗': '🧗🏻 🧗🏼 🧗🏽 🧗🏾 🧗🏿', '🧗\u200d♂️': '🧗🏻\u200d♂️ 🧗🏼\u200d♂️ 🧗🏽\u200d♂️ 🧗🏾\u200d♂️ 🧗🏿\u200d♂️', '🧗\u200d♀️': '🧗🏻\u200d♀️ 🧗🏼\u200d♀️ 🧗🏽\u200d♀️ 🧗🏾\u200d♀️ 🧗🏿\u200d♀️', '🏇': '🏇🏻 🏇🏼 🏇🏽 🏇🏾 🏇🏿', '🏂': '🏂🏻 🏂🏼 🏂🏽 🏂🏾 🏂🏿', '🏌️': '🏌🏻 🏌🏼 🏌🏽 🏌🏾 🏌🏿', '🏌️\u200d♂️': '🏌🏻\u200d♂️ 🏌🏼\u200d♂️ 🏌🏽\u200d♂️ 🏌🏾\u200d♂️ 🏌🏿\u200d♂️', '🏌️\u200d♀️': '🏌🏻\u200d♀️ 🏌🏼\u200d♀️ 🏌🏽\u200d♀️ 🏌🏾\u200d♀️ 🏌🏿\u200d♀️', '🏄': '🏄🏻 🏄🏼 🏄🏽 🏄🏾 🏄🏿', '🏄\u200d♂️': '🏄🏻\u200d♂️ 🏄🏼\u200d♂️ 🏄🏽\u200d♂️ 🏄🏾\u200d♂️ 🏄🏿\u200d♂️', '🏄\u200d♀️': '🏄🏻\u200d♀️ 🏄🏼\u200d♀️ 🏄🏽\u200d♀️ 🏄🏾\u200d♀️ 🏄🏿\u200d♀️', '🚣': '🚣🏻 🚣🏼 🚣🏽 🚣🏾 🚣🏿', '🚣\u200d♂️': '🚣🏻\u200d♂️ 🚣🏼\u200d♂️ 🚣🏽\u200d♂️ 🚣🏾\u200d♂️ 🚣🏿\u200d♂️', '🚣\u200d♀️': '🚣🏻\u200d♀️ 🚣🏼\u200d♀️ 🚣🏽\u200d♀️ 🚣🏾\u200d♀️ 🚣🏿\u200d♀️', '🏊': '🏊🏻 🏊🏼 🏊🏽 🏊🏾 🏊🏿', '🏊\u200d♂️': '🏊🏻\u200d♂️ 🏊🏼\u200d♂️ 🏊🏽\u200d♂️ 🏊🏾\u200d♂️ 🏊🏿\u200d♂️', '🏊\u200d♀️': '🏊🏻\u200d♀️ 🏊🏼\u200d♀️ 🏊🏽\u200d♀️ 🏊🏾\u200d♀️ 🏊🏿\u200d♀️', '⛹️': '⛹🏻 ⛹🏼 ⛹🏽 ⛹🏾 ⛹🏿', '⛹️\u200d♂️': '⛹🏻\u200d♂️ ⛹🏼\u200d♂️ ⛹🏽\u200d♂️ ⛹🏾\u200d♂️ ⛹🏿\u200d♂️', '⛹️\u200d♀️': '⛹🏻\u200d♀️ ⛹🏼\u200d♀️ ⛹🏽\u200d♀️ ⛹🏾\u200d♀️ ⛹🏿\u200d♀️', '🏋️': '🏋🏻 🏋🏼 🏋🏽 🏋🏾 🏋🏿', '🏋️\u200d♂️': '🏋🏻\u200d♂️ 🏋🏼\u200d♂️ 🏋🏽\u200d♂️ 🏋🏾\u200d♂️ 🏋🏿\u200d♂️', '🏋️\u200d♀️': '🏋🏻\u200d♀️ 🏋🏼\u200d♀️ 🏋🏽\u200d♀️ 🏋🏾\u200d♀️ 🏋🏿\u200d♀️', '🚴': '🚴🏻 🚴🏼 🚴🏽 🚴🏾 🚴🏿', '🚴\u200d♂️': '🚴🏻\u200d♂️ 🚴🏼\u200d♂️ 🚴🏽\u200d♂️ 🚴🏾\u200d♂️ 🚴🏿\u200d♂️', '🚴\u200d♀️': '🚴🏻\u200d♀️ 🚴🏼\u200d♀️ 🚴🏽\u200d♀️ 🚴🏾\u200d♀️ 🚴🏿\u200d♀️', '🚵': '🚵🏻 🚵🏼 🚵🏽 🚵🏾 🚵🏿', '🚵\u200d♂️': '🚵🏻\u200d♂️ 🚵🏼\u200d♂️ 🚵🏽\u200d♂️ 🚵🏾\u200d♂️ 🚵🏿\u200d♂️', '🚵\u200d♀️': '🚵🏻\u200d♀️ 🚵🏼\u200d♀️ 🚵🏽\u200d♀️ 🚵🏾\u200d♀️ 🚵🏿\u200d♀️', '🤸': '🤸🏻 🤸🏼 🤸🏽 🤸🏾 🤸🏿', '🤸\u200d♂️': '🤸🏻\u200d♂️ 🤸🏼\u200d♂️ 🤸🏽\u200d♂️ 🤸🏾\u200d♂️ 🤸🏿\u200d♂️', '🤸\u200d♀️': '🤸🏻\u200d♀️ 🤸🏼\u200d♀️ 🤸🏽\u200d♀️ 🤸🏾\u200d♀️ 🤸🏿\u200d♀️', '🤽': '🤽🏻 🤽🏼 🤽🏽 🤽🏾 🤽🏿', '🤽\u200d♂️': '🤽🏻\u200d♂️ 🤽🏼\u200d♂️ 🤽🏽\u200d♂️ 🤽🏾\u200d♂️ 🤽🏿\u200d♂️', '🤽\u200d♀️': '🤽🏻\u200d♀️ 🤽🏼\u200d♀️ 🤽🏽\u200d♀️ 🤽🏾\u200d♀️ 🤽🏿\u200d♀️', '🤾': '🤾🏻 🤾🏼 🤾🏽 🤾🏾 🤾🏿', '🤾\u200d♂️': '🤾🏻\u200d♂️ 🤾🏼\u200d♂️ 🤾🏽\u200d♂️ 🤾🏾\u200d♂️ 🤾🏿\u200d♂️', '🤾\u200d♀️': '🤾🏻\u200d♀️ 🤾🏼\u200d♀️ 🤾🏽\u200d♀️ 🤾🏾\u200d♀️ 🤾🏿\u200d♀️', '🤹': '🤹🏻 🤹🏼 🤹🏽 🤹🏾 🤹🏿', '🤹\u200d♂️': '🤹🏻\u200d♂️ 🤹🏼\u200d♂️ 🤹🏽\u200d♂️ 🤹🏾\u200d♂️ 🤹🏿\u200d♂️', '🤹\u200d♀️': '🤹🏻\u200d♀️ 🤹🏼\u200d♀️ 🤹🏽\u200d♀️ 🤹🏾\u200d♀️ 🤹🏿\u200d♀️', '🧘': '🧘🏻 🧘🏼 🧘🏽 🧘🏾 🧘🏿', '🧘\u200d♂️': '🧘🏻\u200d♂️ 🧘🏼\u200d♂️ 🧘🏽\u200d♂️ 🧘🏾\u200d♂️ 🧘🏿\u200d♂️', '🧘\u200d♀️': '🧘🏻\u200d♀️ 🧘🏼\u200d♀️ 🧘🏽\u200d♀️ 🧘🏾\u200d♀️ 🧘🏿\u200d♀️', '🛀': '🛀🏻 🛀🏼 🛀🏽 🛀🏾 🛀🏿', '🛌': '🛌🏻 🛌🏼 🛌🏽 🛌🏾 🛌🏿', '🧑\u200d🤝\u200d🧑': '🧑🏻\u200d🤝\u200d🧑🏻 🧑🏼\u200d🤝\u200d🧑🏼 🧑🏽\u200d🤝\u200d🧑🏽 🧑🏾\u200d🤝\u200d🧑🏾 🧑🏿\u200d🤝\u200d🧑🏿', '👭': '👭🏻 👭🏼 👭🏽 👭🏾 👭🏿', '👫': '👫🏻 👫🏼 👫🏽 👫🏾 👫🏿', '👬': '👬🏻 👬🏼 👬🏽 👬🏾 👬🏿', '💏': '💏🏻 💏🏼 💏🏽 💏🏾 💏🏿', '👩\u200d❤️\u200d💋\u200d👨': '👩🏻\u200d❤️\u200d💋\u200d👨🏻 👩🏼\u200d❤️\u200d💋\u200d👨🏼 👩🏽\u200d❤️\u200d💋\u200d👨🏽 👩🏾\u200d❤️\u200d💋\u200d👨🏾 👩🏿\u200d❤️\u200d💋\u200d👨🏿', '👨\u200d❤️\u200d💋\u200d👨': '👨🏻\u200d❤️\u200d💋\u200d👨🏻 👨🏼\u200d❤️\u200d💋\u200d👨🏼 👨🏽\u200d❤️\u200d💋\u200d👨🏽 👨🏾\u200d❤️\u200d💋\u200d👨🏾 👨🏿\u200d❤️\u200d💋\u200d👨🏿', '👩\u200d❤️\u200d💋\u200d👩': '👩🏻\u200d❤️\u200d💋\u200d👩🏻 👩🏼\u200d❤️\u200d💋\u200d👩🏼 👩🏽\u200d❤️\u200d💋\u200d👩🏽 👩🏾\u200d❤️\u200d💋\u200d👩🏾 👩🏿\u200d❤️\u200d💋\u200d👩🏿', '💑': '💑🏻 💑🏼 💑🏽 💑🏾 💑🏿', '👩\u200d❤️\u200d👨': '👩🏻\u200d❤️\u200d👨🏻 👩🏼\u200d❤️\u200d👨🏼 👩🏽\u200d❤️\u200d👨🏽 👩🏾\u200d❤️\u200d👨🏾 👩🏿\u200d❤️\u200d👨🏿', '👨\u200d❤️\u200d👨': '👨🏻\u200d❤️\u200d👨🏻 👨🏼\u200d❤️\u200d👨🏼 👨🏽\u200d❤️\u200d👨🏽 👨🏾\u200d❤️\u200d👨🏾 👨🏿\u200d❤️\u200d👨🏿', '👩\u200d❤️\u200d👩': '👩🏻\u200d❤️\u200d👩🏻 👩🏼\u200d❤️\u200d👩🏼 👩🏽\u200d❤️\u200d👩🏽 👩🏾\u200d❤️\u200d👩🏾 👩🏿\u200d❤️\u200d👩🏿'};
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
 1374451:                         r1 = r6.bind(r0)(r5, r1);
 1374452:                         r2[2] = r1;
 1374453:                         r1 = a1;
 1374454:                         r1 = r4.bind(r0)(r3, r2, r1);
 1374455:                         return r1;
 1374456:                     };
 1374457:                     r4 = r5.bind(r6)(r4);
 1374458:                     r1[1] = r4;
 1374459:                     r1 = r3.bind(r0)(r2, r1);
 1374460:                     return r1;
 1374461:                 }
 1374462:             };
 1374463:             var _closure0_slot18 = r5;
 1374464:             r5 = function(a0) { // Original name: AggregationOptions, environment: r3
 1374465:                 r1 = a0;
 1374466:                 r16 = r1.aggregateOptions;
 1374467:                 var _closure1_slot0 = r16;
 1374468:                 r2 = r1.navigation;
 1374469:                 var _closure1_slot1 = r2;
 1374470:                 r1 = r1.screen;
 1374471:                 var _closure1_slot2 = r1;
 1374472:                 r11 = _closure0_slot15;
 1374473:                 r3 = r11.jsx;
 1374474:                 r8 = _closure0_slot4;
 1374475:                 r2 = r8.TouchableOpacity;
 1374476:                 r1 = {'style': null, 'onPress': null, 'children': null};
 1374477:                 r4 = {'marginTop': 5};
 1374478:                 r1[0] = r4;
 1374479:                 r4 = function() { // Original name: onPress, environment: r12
 1374480:                     r3 = _closure1_slot1;
 1374481:                     r2 = r3.navigate;
 1374482:                     r1 = _closure1_slot2;
 1374483:                     r1 = r2.bind(r3)(r1);
 1374484:                     r0 = undefined;
 1374485:                     return r0;
 1374486:                 };
 1374487:                 r1[1] = r4;
 1374488:                 r6 = r11.jsxs;
 1374489:                 r5 = r8.View;
 1374490:                 r4 = {'style': null, 'children': null};
 1374491:                 r7 = {'flexDirection': 'row', 'alignItems': 'center'};
 1374492:                 r4[0] = r7;
 1374493:                 r10 = r11.jsx;
 1374494:                 r9 = r8.View;
 1374495:                 r7 = {'style': null, 'children': null};
 1374496:                 r13 = {'flex': 1};
 1374497:                 r7[0] = r13;
 1374498:                 r13 = global;
 1374499:                 r15 = r13.Object;
 1374500:                 r13 = r15.keys;
 1374501:                 r15 = r13.bind(r15)(r16);
 1374502:                 r13 = r15.map;
 1374503:                 r12 = function(a0, a1) { // Environment: r12
 1374504:                     r9 = a0;
 1374505:                     r6 = _closure0_slot15;
 1374506:                     r4 = r6.jsxs;
 1374507:                     r5 = _closure0_slot4;
 1374508:                     r3 = r5.View;
 1374509:                     r2 = {'style': null, 'children': null};
 1374510:                     r1 = {'flexDirection': 'row', 'alignItems': 'center', 'alignContent': 'space-between', 'flex': 1};
 1374511:                     r2[0] = r1;
 1374512:                     r10 = r6.jsxs;
 1374513:                     r7 = r5.View;
 1374514:                     r1 = {'style': null, 'children': null};
 1374515:                     r8 = {'flexDirection': 'row', 'alignItems': 'center', 'flex': 1};
 1374516:                     r1[0] = r8;
 1374517:                     r14 = r6.jsx;
 1374518:                     r8 = _closure0_slot1;
 1374519:                     r13 = r8.default;
 1374520:                     r12 = {'name': null, 'size': 16, 'color': null, 'style': null};
 1374521:                     r8 = _closure1_slot0;
 1374522:                     r15 = r8[r9];
 1374523:                     r15 = r15.icon;
 1374524:                     r12[0] = r15;
 1374525:                     r11 = _closure0_slot5;
 1374526:                     r15 = r11.default;
 1374527:                     r15 = r15.grey5;
 1374528:                     r12[2] = r15;
 1374529:                     r15 = {'marginRight': 3};
 1374530:                     r12[3] = r15;
 1374531:                     r0 = undefined;
 1374532:                     r13 = r14.bind(r0)(r13, r12);
 1374533:                     r12 = new Array(2);
 1374534:                     r12[0] = r13;
 1374535:                     r15 = r6.jsx;
 1374536:                     r14 = r5.Text;
 1374537:                     r13 = {'numberOfLines': 1, 'style': null, 'children': null};
 1374538:                     r16 = {'fontSize': 16, 'color': null, 'fontFamily': null, 'flex': 1};
 1374539:                     r17 = r11.default;
 1374540:                     r17 = r17.grey5;
 1374541:                     r16[1] = r17;
 1374542:                     r17 = r11.default;
 1374543:                     r17 = r17.regularFont;
 1374544:                     r16[2] = r17;
 1374545:                     r13[1] = r16;
 1374546:                     r13[2] = r9;
 1374547:                     r13 = r15.bind(r0)(r14, r13);
 1374548:                     r12[1] = r13;
 1374549:                     r1[1] = r12;
 1374550:                     r7 = r10.bind(r0)(r7, r1);
 1374551:                     r1 = new Array(2);
 1374552:                     r1[0] = r7;
 1374553:                     r7 = r6.jsx;
 1374554:                     r6 = r5.Text;
 1374555:                     r5 = {'style': null, 'children': null};
 1374556:                     r10 = {'fontSize': 16, 'color': null, 'fontFamily': null};
 1374557:                     r12 = r11.default;
 1374558:                     r12 = r12.grey5;
 1374559:                     r10[1] = r12;
 1374560:                     r11 = r11.default;
 1374561:                     r11 = r11.regularFont;
 1374562:                     r10[2] = r11;
 1374563:                     r5[0] = r10;
 1374564:                     r8 = r8[r9];
 1374565:                     r8 = r8.value;
 1374566:                     r5[1] = r8;
 1374567:                     r5 = r7.bind(r0)(r6, r5);
 1374568:                     r1[1] = r5;
 1374569:                     r2[1] = r1;
 1374570:                     r1 = a1;
 1374571:                     r1 = r4.bind(r0)(r3, r2, r1);
 1374572:                     return r1;
 1374573:                 };
 1374574:                 r12 = r13.bind(r15)(r12);
 1374575:                 r7[1] = r12;
 1374576:                 r0 = undefined;
 1374577:                 r9 = r10.bind(r0)(r9, r7);
 1374578:                 r7 = new Array(2);
 1374579:                 r7[0] = r9;
 1374580:                 r10 = r11.jsx;
 1374581:                 r9 = r8.View;
 1374582:                 r8 = {'style': null, 'children': null};
 1374583:                 r12 = {'marginLeft': 12};
 1374584:                 r8[0] = r12;
 1374585:                 r13 = r11.jsx;
 1374586:                 r11 = _closure0_slot0;
 1374587:                 r12 = r11.default;
 1374588:                 r11 = {'name': 'arrow-right', 'size': 20, 'color': null, 'iconStyle': 'solid'};
 1374589:                 r14 = _closure0_slot5;
 1374590:                 r14 = r14.default;
 1374591:                 r14 = r14.grey5;
 1374592:                 r11[2] = r14;
 1374593:                 r11 = r13.bind(r0)(r12, r11);
 1374594:                 r8[1] = r11;
 1374595:                 r8 = r10.bind(r0)(r9, r8);
 1374596:                 r7[1] = r8;
 1374597:                 r4[1] = r7;
 1374598:                 r4 = r6.bind(r0)(r5, r4);
 1374599:                 r1[2] = r4;
 1374600:                 r1 = r3.bind(r0)(r2, r1);
 1374601:                 return r1;
 1374602:             };
 1374603:             var _closure0_slot20 = r5;
 1374604:             r5 = function(a0) { // Original name: SectionHeader, environment: r3
 1374605:                 r3 = a0;
 1374606:                 r10 = r3.title;
 1374607:                 r16 = r3.icon;
 1374608:                 r13 = r3.navigation;
 1374609:                 r4 = r3.state;
 1374610:                 r3 = _closure0_slot7;
 1374611:                 r5 = r3.getAccentColor;
 1374612:                 r1 = undefined;
 1374613:                 r14 = r5.bind(r1)(r4);
 1374614:                 r3 = r3.getSubscription;
 1374615:                 r12 = r3.bind(r1)(r4);
 1374616:                 r9 = _closure0_slot15;
 1374617:                 r5 = r9.jsxs;
 1374618:                 r8 = _closure0_slot4;
 1374619:                 r4 = r8.View;
 1374620:                 r3 = {'style': null, 'children': null};
 1374621:                 r6 = {'flexDirection': 'row', 'alignItems': 'center', 'paddingVertical': 15, 'paddingHorizontal': 20, 'backgroundColor': null};
 1374622:                 r11 = _closure0_slot5;
 1374623:                 r11 = r11.default;
 1374624:                 r11 = r11.white;
 1374625:                 r6[4] = r11;
 1374626:                 r3[0] = r6;
 1374627:                 r15 = r9.jsx;
 1374628:                 r6 = _closure0_slot1;
 1374629:                 r11 = r6.default;
 1374630:                 r6 = {'name': null, 'size': 20, 'color': null};
 1374631:                 r6[0] = r16;
 1374632:                 r6[2] = r14;
 1374633:                 r11 = r15.bind(r1)(r11, r6);
 1374634:                 r6 = new Array(3);
 1374635:                 r6[0] = r11;
 1374636:                 r16 = r9.jsx;
 1374637:                 r15 = r8.Text;
 1374638:                 r11 = {'style': null, 'children': null};
 1374639:                 r17 = {};
 1374640:                 r8 = _closure0_slot8;
 1374641:                 r19 = r8.titleTextStyle;
 1374642:                 r20 = r17;
 1374643:                 r18 = copyDataProperties(r21, r20);
 1374644:                 r0 = 5;
 1374645:                 r17['paddingLeft'] = r0;
 1374646:                 r17['color'] = r14;
 1374647:                 r11[0] = r17;
 1374648:                 r11[1] = r10;
 1374649:                 r11 = r16.bind(r1)(r15, r11);
 1374650:                 r6[1] = r11;
 1374651:                 r8 = r8.renderIf;
 1374652:                 r11 = r9.jsx;
 1374653:                 r7 = _closure0_slot12;
 1374654:                 r9 = r7.PlusProBadge;
 1374655:                 r7 = {'accentColor': null, 'navigation': null, 'subscription': null, 'style': null, 'logReason': 'Upgrade button for naming pattern'};
 1374656:                 r7[0] = r14;
 1374657:                 r7[1] = r13;
 1374658:                 r7[2] = r12;
 1374659:                 r12 = {'marginRight': 0};
 1374660:                 r7[3] = r12;
 1374661:                 r7 = r11.bind(r1)(r9, r7);
 1374662:                 r9 = 'Naming Pattern';
 1374663:                 r2 = r10 === r9;
 1374664:                 r7 = r8.bind(r1)(r2, r7);
 1374665:                 r6[2] = r7;
 1374666:                 r3[1] = r6;
 1374667:                 r3 = r5.bind(r1)(r4, r3);
 1374668:                 return r3;
 1374669:             };
 1374670:             var _closure0_slot21 = r5;
 1374671:             r5 = function(a0) { // Original name: ExportScreen, environment: r3
 1374672:                 _fun20987: for(var _fun20987_ip = 0; ; ) switch(_fun20987_ip) {
 1374673: case 0:
 1374674:                     r7 = a0;
 1374675:                     r9 = r7.route;
 1374676:                     r7 = r7.navigation;
 1374677:                     var _closure1_slot0 = r7;
 1374678:                     r2 = undefined;
 1374679:                     var _closure1_slot1 = r2;
 1374680:                     var _closure1_slot2 = r2;
 1374681:                     var _closure1_slot3 = r2;
 1374682:                     var _closure1_slot4 = r2;
 1374683:                     var _closure1_slot5 = r2;
 1374684:                     var _closure1_slot6 = r2;
 1374685:                     var _closure1_slot7 = r2;
 1374686:                     var _closure1_slot8 = r2;
 1374687:                     var _closure1_slot9 = r2;
 1374688:                     var _closure1_slot10 = r2;
 1374689:                     r14 = _closure0_slot7;
 1374690:                     r8 = r14.useStore;
 1374691:                     r8 = r8.bind(r2)();
 1374692:                     r11 = r8;
 1374693:                     r10 = r11[Symbol.iterator];
 1374694:                     r11 = r10().next;
 1374695:                     r8 = r11;
 1374696:                     r8 = r8().value;
 1374697:                     r12 = r10;
 1374698:                     r1 = r12 === r2;
 1374699:                     r13 = undefined;
 1374700:                     if(r1) { _fun20987_ip = 108; continue _fun20987 }
 1374701: case 105:
 1374702:                     r13 = r8;
 1374703: case 108:
 1374704:                     _closure1_slot1 = r13;
 1374705:                     r8 = undefined;
 1374706:                     if(r1) { _fun20987_ip = 142; continue _fun20987 }
 1374707: case 117:
 1374708:                     r11 = r11().value;
 1374709:                     r12 = r10;
 1374710:                     r4 = r12 === r2;
 1374711:                     r8 = undefined;
 1374712:                     r1 = r4;
 1374713:                     if(r4) { _fun20987_ip = 142; continue _fun20987 }
 1374714: case 136:
 1374715:                     r8 = r11;
 1374716:                     r1 = r4;
 1374717: case 142:
 1374718:                     _closure1_slot2 = r8;
 1374719:                     if(r1) { _fun20987_ip = 152; continue _fun20987 }
 1374720: case 149:
 1374721:                     r10.return();
 1374722: case 152:
 1374723:                     r10 = r14.getAccentColor;
 1374724:                     r29 = r10.bind(r2)(r13);
 1374725:                     _closure1_slot3 = r29;
 1374726:                     r10 = _closure0_slot3;
 1374727:                     r11 = r10.useState;
 1374728:                     r4 = false;
 1374729:                     r12 = r11.bind(r10)(r4);
 1374730:                     r15 = r12;
~~~

## Nearby imported component module definitions

### Module ID 2920, occurrence 1, source line 1374052

~~~text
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
 1374451:                         r1 = r6.bind(r0)(r5, r1);
 1374452:                         r2[2] = r1;
 1374453:                         r1 = a1;
 1374454:                         r1 = r4.bind(r0)(r3, r2, r1);
 1374455:                         return r1;
 1374456:                     };
 1374457:                     r4 = r5.bind(r6)(r4);
 1374458:                     r1[1] = r4;
 1374459:                     r1 = r3.bind(r0)(r2, r1);
 1374460:                     return r1;
 1374461:                 }
 1374462:             };
 1374463:             var _closure0_slot18 = r5;
 1374464:             r5 = function(a0) { // Original name: AggregationOptions, environment: r3
 1374465:                 r1 = a0;
 1374466:                 r16 = r1.aggregateOptions;
 1374467:                 var _closure1_slot0 = r16;
 1374468:                 r2 = r1.navigation;
 1374469:                 var _closure1_slot1 = r2;
 1374470:                 r1 = r1.screen;
 1374471:                 var _closure1_slot2 = r1;
 1374472:                 r11 = _closure0_slot15;
 1374473:                 r3 = r11.jsx;
 1374474:                 r8 = _closure0_slot4;
 1374475:                 r2 = r8.TouchableOpacity;
 1374476:                 r1 = {'style': null, 'onPress': null, 'children': null};
 1374477:                 r4 = {'marginTop': 5};
 1374478:                 r1[0] = r4;
 1374479:                 r4 = function() { // Original name: onPress, environment: r12
 1374480:                     r3 = _closure1_slot1;
 1374481:                     r2 = r3.navigate;
 1374482:                     r1 = _closure1_slot2;
 1374483:                     r1 = r2.bind(r3)(r1);
 1374484:                     r0 = undefined;
 1374485:                     return r0;
 1374486:                 };
 1374487:                 r1[1] = r4;
 1374488:                 r6 = r11.jsxs;
 1374489:                 r5 = r8.View;
 1374490:                 r4 = {'style': null, 'children': null};
 1374491:                 r7 = {'flexDirection': 'row', 'alignItems': 'center'};
 1374492:                 r4[0] = r7;
 1374493:                 r10 = r11.jsx;
 1374494:                 r9 = r8.View;
 1374495:                 r7 = {'style': null, 'children': null};
 1374496:                 r13 = {'flex': 1};
 1374497:                 r7[0] = r13;
 1374498:                 r13 = global;
 1374499:                 r15 = r13.Object;
 1374500:                 r13 = r15.keys;
 1374501:                 r15 = r13.bind(r15)(r16);
 1374502:                 r13 = r15.map;
 1374503:                 r12 = function(a0, a1) { // Environment: r12
 1374504:                     r9 = a0;
 1374505:                     r6 = _closure0_slot15;
 1374506:                     r4 = r6.jsxs;
 1374507:                     r5 = _closure0_slot4;
 1374508:                     r3 = r5.View;
 1374509:                     r2 = {'style': null, 'children': null};
 1374510:                     r1 = {'flexDirection': 'row', 'alignItems': 'center', 'alignContent': 'space-between', 'flex': 1};
 1374511:                     r2[0] = r1;
 1374512:                     r10 = r6.jsxs;
 1374513:                     r7 = r5.View;
 1374514:                     r1 = {'style': null, 'children': null};
 1374515:                     r8 = {'flexDirection': 'row', 'alignItems': 'center', 'flex': 1};
 1374516:                     r1[0] = r8;
 1374517:                     r14 = r6.jsx;
 1374518:                     r8 = _closure0_slot1;
 1374519:                     r13 = r8.default;
 1374520:                     r12 = {'name': null, 'size': 16, 'color': null, 'style': null};
 1374521:                     r8 = _closure1_slot0;
 1374522:                     r15 = r8[r9];
 1374523:                     r15 = r15.icon;
 1374524:                     r12[0] = r15;
 1374525:                     r11 = _closure0_slot5;
 1374526:                     r15 = r11.default;
 1374527:                     r15 = r15.grey5;
 1374528:                     r12[2] = r15;
 1374529:                     r15 = {'marginRight': 3};
 1374530:                     r12[3] = r15;
 1374531:                     r0 = undefined;
 1374532:                     r13 = r14.bind(r0)(r13, r12);
 1374533:                     r12 = new Array(2);
 1374534:                     r12[0] = r13;
 1374535:                     r15 = r6.jsx;
 1374536:                     r14 = r5.Text;
 1374537:                     r13 = {'numberOfLines': 1, 'style': null, 'children': null};
 1374538:                     r16 = {'fontSize': 16, 'color': null, 'fontFamily': null, 'flex': 1};
 1374539:                     r17 = r11.default;
 1374540:                     r17 = r17.grey5;
 1374541:                     r16[1] = r17;
 1374542:                     r17 = r11.default;
 1374543:                     r17 = r17.regularFont;
 1374544:                     r16[2] = r17;
 1374545:                     r13[1] = r16;
 1374546:                     r13[2] = r9;
 1374547:                     r13 = r15.bind(r0)(r14, r13);
 1374548:                     r12[1] = r13;
 1374549:                     r1[1] = r12;
 1374550:                     r7 = r10.bind(r0)(r7, r1);
 1374551:                     r1 = new Array(2);
 1374552:                     r1[0] = r7;
 1374553:                     r7 = r6.jsx;
 1374554:                     r6 = r5.Text;
 1374555:                     r5 = {'style': null, 'children': null};
 1374556:                     r10 = {'fontSize': 16, 'color': null, 'fontFamily': null};
 1374557:                     r12 = r11.default;
 1374558:                     r12 = r12.grey5;
 1374559:                     r10[1] = r12;
 1374560:                     r11 = r11.default;
 1374561:                     r11 = r11.regularFont;
 1374562:                     r10[2] = r11;
 1374563:                     r5[0] = r10;
 1374564:                     r8 = r8[r9];
 1374565:                     r8 = r8.value;
 1374566:                     r5[1] = r8;
 1374567:                     r5 = r7.bind(r0)(r6, r5);
 1374568:                     r1[1] = r5;
 1374569:                     r2[1] = r1;
 1374570:                     r1 = a1;
 1374571:                     r1 = r4.bind(r0)(r3, r2, r1);
 1374572:                     return r1;
 1374573:                 };
 1374574:                 r12 = r13.bind(r15)(r12);
 1374575:                 r7[1] = r12;
 1374576:                 r0 = undefined;
 1374577:                 r9 = r10.bind(r0)(r9, r7);
 1374578:                 r7 = new Array(2);
 1374579:                 r7[0] = r9;
 1374580:                 r10 = r11.jsx;
 1374581:                 r9 = r8.View;
 1374582:                 r8 = {'style': null, 'children': null};
 1374583:                 r12 = {'marginLeft': 12};
 1374584:                 r8[0] = r12;
 1374585:                 r13 = r11.jsx;
 1374586:                 r11 = _closure0_slot0;
 1374587:                 r12 = r11.default;
 1374588:                 r11 = {'name': 'arrow-right', 'size': 20, 'color': null, 'iconStyle': 'solid'};
 1374589:                 r14 = _closure0_slot5;
 1374590:                 r14 = r14.default;
 1374591:                 r14 = r14.grey5;
 1374592:                 r11[2] = r14;
 1374593:                 r11 = r13.bind(r0)(r12, r11);
 1374594:                 r8[1] = r11;
 1374595:                 r8 = r10.bind(r0)(r9, r8);
 1374596:                 r7[1] = r8;
 1374597:                 r4[1] = r7;
 1374598:                 r4 = r6.bind(r0)(r5, r4);
 1374599:                 r1[2] = r4;
 1374600:                 r1 = r3.bind(r0)(r2, r1);
 1374601:                 return r1;
 1374602:             };
 1374603:             var _closure0_slot20 = r5;
 1374604:             r5 = function(a0) { // Original name: SectionHeader, environment: r3
 1374605:                 r3 = a0;
 1374606:                 r10 = r3.title;
 1374607:                 r16 = r3.icon;
 1374608:                 r13 = r3.navigation;
 1374609:                 r4 = r3.state;
 1374610:                 r3 = _closure0_slot7;
 1374611:                 r5 = r3.getAccentColor;
 1374612:                 r1 = undefined;
 1374613:                 r14 = r5.bind(r1)(r4);
 1374614:                 r3 = r3.getSubscription;
 1374615:                 r12 = r3.bind(r1)(r4);
 1374616:                 r9 = _closure0_slot15;
 1374617:                 r5 = r9.jsxs;
 1374618:                 r8 = _closure0_slot4;
 1374619:                 r4 = r8.View;
 1374620:                 r3 = {'style': null, 'children': null};
 1374621:                 r6 = {'flexDirection': 'row', 'alignItems': 'center', 'paddingVertical': 15, 'paddingHorizontal': 20, 'backgroundColor': null};
 1374622:                 r11 = _closure0_slot5;
 1374623:                 r11 = r11.default;
 1374624:                 r11 = r11.white;
 1374625:                 r6[4] = r11;
 1374626:                 r3[0] = r6;
 1374627:                 r15 = r9.jsx;
 1374628:                 r6 = _closure0_slot1;
 1374629:                 r11 = r6.default;
 1374630:                 r6 = {'name': null, 'size': 20, 'color': null};
 1374631:                 r6[0] = r16;
 1374632:                 r6[2] = r14;
 1374633:                 r11 = r15.bind(r1)(r11, r6);
 1374634:                 r6 = new Array(3);
 1374635:                 r6[0] = r11;
 1374636:                 r16 = r9.jsx;
 1374637:                 r15 = r8.Text;
 1374638:                 r11 = {'style': null, 'children': null};
 1374639:                 r17 = {};
 1374640:                 r8 = _closure0_slot8;
 1374641:                 r19 = r8.titleTextStyle;
 1374642:                 r20 = r17;
 1374643:                 r18 = copyDataProperties(r21, r20);
 1374644:                 r0 = 5;
 1374645:                 r17['paddingLeft'] = r0;
 1374646:                 r17['color'] = r14;
 1374647:                 r11[0] = r17;
 1374648:                 r11[1] = r10;
 1374649:                 r11 = r16.bind(r1)(r15, r11);
 1374650:                 r6[1] = r11;
 1374651:                 r8 = r8.renderIf;
 1374652:                 r11 = r9.jsx;
 1374653:                 r7 = _closure0_slot12;
 1374654:                 r9 = r7.PlusProBadge;
 1374655:                 r7 = {'accentColor': null, 'navigation': null, 'subscription': null, 'style': null, 'logReason': 'Upgrade button for naming pattern'};
 1374656:                 r7[0] = r14;
 1374657:                 r7[1] = r13;
 1374658:                 r7[2] = r12;
 1374659:                 r12 = {'marginRight': 0};
 1374660:                 r7[3] = r12;
 1374661:                 r7 = r11.bind(r1)(r9, r7);
 1374662:                 r9 = 'Naming Pattern';
 1374663:                 r2 = r10 === r9;
 1374664:                 r7 = r8.bind(r1)(r2, r7);
 1374665:                 r6[2] = r7;
 1374666:                 r3[1] = r6;
 1374667:                 r3 = r5.bind(r1)(r4, r3);
 1374668:                 return r3;
 1374669:             };
 1374670:             var _closure0_slot21 = r5;
 1374671:             r5 = function(a0) { // Original name: ExportScreen, environment: r3
 1374672:                 _fun20987: for(var _fun20987_ip = 0; ; ) switch(_fun20987_ip) {
 1374673: case 0:
 1374674:                     r7 = a0;
 1374675:                     r9 = r7.route;
 1374676:                     r7 = r7.navigation;
 1374677:                     var _closure1_slot0 = r7;
 1374678:                     r2 = undefined;
 1374679:                     var _closure1_slot1 = r2;
 1374680:                     var _closure1_slot2 = r2;
 1374681:                     var _closure1_slot3 = r2;
 1374682:                     var _closure1_slot4 = r2;
 1374683:                     var _closure1_slot5 = r2;
 1374684:                     var _closure1_slot6 = r2;
 1374685:                     var _closure1_slot7 = r2;
 1374686:                     var _closure1_slot8 = r2;
 1374687:                     var _closure1_slot9 = r2;
 1374688:                     var _closure1_slot10 = r2;
 1374689:                     r14 = _closure0_slot7;
 1374690:                     r8 = r14.useStore;
 1374691:                     r8 = r8.bind(r2)();
 1374692:                     r11 = r8;
 1374693:                     r10 = r11[Symbol.iterator];
 1374694:                     r11 = r10().next;
 1374695:                     r8 = r11;
 1374696:                     r8 = r8().value;
 1374697:                     r12 = r10;
 1374698:                     r1 = r12 === r2;
 1374699:                     r13 = undefined;
 1374700:                     if(r1) { _fun20987_ip = 108; continue _fun20987 }
 1374701: case 105:
 1374702:                     r13 = r8;
 1374703: case 108:
 1374704:                     _closure1_slot1 = r13;
 1374705:                     r8 = undefined;
 1374706:                     if(r1) { _fun20987_ip = 142; continue _fun20987 }
 1374707: case 117:
 1374708:                     r11 = r11().value;
 1374709:                     r12 = r10;
 1374710:                     r4 = r12 === r2;
 1374711:                     r8 = undefined;
 1374712:                     r1 = r4;
 1374713:                     if(r4) { _fun20987_ip = 142; continue _fun20987 }
 1374714: case 136:
 1374715:                     r8 = r11;
 1374716:                     r1 = r4;
 1374717: case 142:
 1374718:                     _closure1_slot2 = r8;
 1374719:                     if(r1) { _fun20987_ip = 152; continue _fun20987 }
 1374720: case 149:
 1374721:                     r10.return();
 1374722: case 152:
 1374723:                     r10 = r14.getAccentColor;
 1374724:                     r29 = r10.bind(r2)(r13);
 1374725:                     _closure1_slot3 = r29;
 1374726:                     r10 = _closure0_slot3;
 1374727:                     r11 = r10.useState;
 1374728:                     r4 = false;
 1374729:                     r12 = r11.bind(r10)(r4);
 1374730:                     r15 = r12;
 1374731:                     r11 = r15[Symbol.iterator];
 1374732:                     r15 = r11().next;
 1374733:                     r12 = r15;
 1374734:                     r12 = r12().value;
 1374735:                     r16 = r11;
 1374736:                     r1 = r16 === r2;
 1374737:                     r26 = undefined;
 1374738:                     if(r1) { _fun20987_ip = 211; continue _fun20987 }
 1374739: case 208:
 1374740:                     r26 = r12;
 1374741: case 211:
 1374742:                     _closure1_slot4 = r26;
 1374743:                     r12 = undefined;
 1374744:                     if(r1) { _fun20987_ip = 245; continue _fun20987 }
 1374745: case 220:
 1374746:                     r15 = r15().value;
 1374747:                     r16 = r11;
 1374748:                     r3 = r16 === r2;
 1374749:                     r12 = undefined;
 1374750:                     r1 = r3;
 1374751:                     if(r3) { _fun20987_ip = 245; continue _fun20987 }
 1374752: case 239:
 1374753:                     r12 = r15;
 1374754:                     r1 = r3;
 1374755: case 245:
 1374756:                     _closure1_slot5 = r12;
 1374757:                     if(r1) { _fun20987_ip = 255; continue _fun20987 }
 1374758: case 252:
 1374759:                     r11.return();
 1374760: case 255:
 1374761:                     r12 = r10.useState;
 1374762:                     r11 = {'name': null, 'format': null};
 1374763:                     r15 = r14.getFileName;
 1374764:                     r15 = r15.bind(r2)(r13);
 1374765:                     r11[0] = r15;
 1374766:                     r14 = r14.getFileFormat;
 1374767:                     r14 = r14.bind(r2)(r13);
 1374768:                     r11[1] = r14;
 1374769:                     r12 = r12.bind(r10)(r11);
 1374770:                     r15 = r12;
 1374771:                     r11 = r15[Symbol.iterator];
 1374772:                     r15 = r11().next;
 1374773:                     r12 = r15;
 1374774:                     r14 = r12().value;
 1374775:                     r12 = r11;
 1374776:                     r1 = r12 === r2;
 1374777:                     r12 = undefined;
 1374778:                     if(r1) { _fun20987_ip = 329; continue _fun20987 }
 1374779: case 326:
 1374780:                     r12 = r14;
 1374781: case 329:
 1374782:                     _closure1_slot6 = r12;
 1374783:                     r14 = undefined;
 1374784:                     if(r1) { _fun20987_ip = 363; continue _fun20987 }
 1374785: case 338:
 1374786:                     r15 = r15().value;
 1374787:                     r16 = r11;
 1374788:                     r3 = r16 === r2;
 1374789:                     r14 = undefined;
 1374790:                     r1 = r3;
 1374791:                     if(r3) { _fun20987_ip = 363; continue _fun20987 }
 1374792: case 357:
 1374793:                     r14 = r15;
 1374794:                     r1 = r3;
 1374795: case 363:
 1374796:                     _closure1_slot7 = r14;
 1374797:                     if(r1) { _fun20987_ip = 373; continue _fun20987 }
 1374798: case 370:
 1374799:                     r11.return();
 1374800: case 373:
 1374801:                     r11 = r9.params;
 1374802:                     r27 = r11.recordings;
 1374803:                     _closure1_slot8 = r27;
 1374804:                     r21 = r11.hintTitle;
 1374805:                     r20 = r11.hintMessage;
 1374806:                     r1 = null;
 1374807:                     r3 = r9 == r1;
 1374808:                     r14 = undefined;
 1374809:                     if(r3) { _fun20987_ip = 431; continue _fun20987 }
 1374810: case 411:
 1374811:                     r9 = r9.params;
 1374812:                     r1 = r9 == r1;
 1374813:                     r14 = undefined;
 1374814:                     if(r1) { _fun20987_ip = 431; continue _fun20987 }
 1374815: case 425:
 1374816:                     r14 = r9.fromScreen;
 1374817: case 431:
 1374818:                     r11 = r27.reduce;
 1374819:                     r0 = 0;
 1374820:                     r9 = function(a0, a1) {
 1374821:                         _fun29981: for(var _fun29981_ip = 0; ; ) switch(_fun29981_ip) {
 1374822: case 0:
 1374823:                             r2 = global;
 1374824:                             r5 = r2.Math;
 1374825:                             r4 = r5.abs;
 1374826:                             r2 = a1;
 1374827:                             r2 = r2.duration;
 1374828:                             r1 = null;
 1374829:                             if(!(r2 == r1)) { _fun29981_ip = 30; continue _fun29981 }
 1374830: case 28:
 1374831:                             r2 = 0;
 1374832: case 30:
 1374833:                             r3 = a0;
 1374834:                             r2 = r4.bind(r5)(r2);
 1374835:                             r2 = r3 + r2;
 1374836:                             return r2;
 1374837:                         }
 1374838:                     };
 1374839:                     r9 = r11.bind(r27)(r9, r0);
 1374840:                     r1 = _closure0_slot16;
 1374841:                     r6 = r9 > r1;
 1374842:                     _closure1_slot9 = r6;
 1374843:                     r9 = _closure0_slot13;
 1374844:                     r9 = r9.useSafeAreaInsets;
 1374845:                     r16 = r9.bind(r2)();
 1374846:                     r9 = global;
 1374847:                     r15 = r9.Math;
 1374848:                     r11 = r15.max;
 1374849:                     r9 = r16.bottom;
 1374850:                     r0 = 30;
 1374851:                     r17 = r11.bind(r15)(r0, r9);
~~~

### Module ID 2921, occurrence 1, source line 1375895

~~~text
 1375885:             r2 = function() { // Original name: getTokenTitleToReadable, environment: r3
 1375886:             };
 1375887:             var _closure0_slot25 = r2;
 1375888:             r2 = {'RECORDING_NAME': 'file', 'DATETIME_LOCAL_FORMATTED': 'clock', 'DATETIME_UTC_FORMATTED': 'clock', 'DEVICE_ID': 'mobile-alt', 'PLATFORM': 'mobile-alt', 'DATETIME_UTC_EPOCH': 'clock', 'AGGREGATION_OPTION': 'lightbulb'};
 1375889:             var _closure0_slot26 = r2;
 1375890:             return r1;
 1375891:         }
 1375892:     };
 1375893:     r3 = r8.bind(r2)(r3, r7, r6);
 1375894:     r8 = r0.__d;
 1375895:     r7 = 2921;
 1375896:     r6 = [53, 295, 615, 2403, 1563, 2922, 230];
 1375897:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
 1375898:         _fun2928: for(var _fun2928_ip = 0; ; ) switch(_fun2928_ip) {
 1375899: case 0:
 1375900:             r3 = a1;
 1375901:             r8 = a5;
 1375902:             r1 = a6;
 1375903:             r4 = function() { // Original name: GlobalSensorSettingsPreview, environment: r2
 1375904:                 _fun20995: for(var _fun20995_ip = 0; ; ) switch(_fun20995_ip) {
 1375905: case 0:
 1375906:                     r3 = _closure0_slot3;
 1375907:                     r2 = r3.useStore;
 1375908:                     r0 = undefined;
 1375909:                     r6 = r2.bind(r0)();
 1375910:                     r2 = r6;
 1375911:                     r4 = r2[Symbol.iterator];
 1375912:                     r2 = r4().next;
 1375913:                     r2 = r2().value;
 1375914:                     r6 = r4;
 1375915:                     r1 = r6 === r0;
 1375916:                     r6 = undefined;
 1375917:                     if(r1) { _fun20995_ip = 44; continue _fun20995 }
 1375918: case 41:
 1375919:                     r6 = r2;
 1375920: case 44:
 1375921:                     var _closure1_slot0 = r6;
 1375922:                     if(r1) { _fun20995_ip = 60; continue _fun20995 }
 1375923: case 57:
 1375924:                     r4.return();
 1375925: case 60:
 1375926:                     r4 = r3.getAccentColor;
 1375927:                     r8 = r4.bind(r0)(r6);
 1375928:                     r4 = _closure0_slot2;
 1375929:                     r4 = r4.useHorizontalSafePadding;
 1375930:                     r12 = r4.bind(r0)();
 1375931:                     r9 = {};
 1375932:                     var _closure1_slot1 = r9;
 1375933:                     r4 = ['rules', 'zooLocation'];
 1375934:                     var _closure1_slot2 = r4;
 1375935:                     r4 = r3.exportableStates;
 1375936:                     r3 = r4.forEach;
 1375937:                     r2 = function(a0) { // Environment: r2
 1375938:                         _fun29992: for(var _fun29992_ip = 0; ; ) switch(_fun29992_ip) {
 1375939: case 0:
 1375940:                             r6 = a0;
 1375941:                             var _closure2_slot0 = r6;
 1375942:                             r4 = 'sensorState';
 1375943:                             if(!(r6 !== r4)) { _fun29992_ip = 238; continue _fun29992 }
 1375944: case 24:
 1375945:                             r4 = 'http';
 1375946:                             if(!(r6 !== r4)) { _fun29992_ip = 102; continue _fun29992 }
 1375947: case 32:
 1375948:                             r5 = _closure1_slot2;
 1375949:                             r4 = r5.includes;
 1375950:                             r4 = r4.bind(r5)(r6);
 1375951:                             if(r4) { _fun29992_ip = 281; continue _fun29992 }
 1375952: case 52:
 1375953:                             r5 = _closure1_slot1;
 1375954:                             r7 = _closure1_slot0;
 1375955:                             r8 = r7[r6];
 1375956:                             r4 = 'Default';
 1375957:                             if(!r8) { _fun29992_ip = 93; continue _fun29992 }
 1375958: case 71:
 1375959:                             r8 = global;
 1375960:                             r9 = r8.JSON;
 1375961:                             r8 = r9.stringify;
 1375962:                             r7 = r7[r6];
 1375963:                             r4 = r8.bind(r9)(r7);
 1375964: case 93:
 1375965:                             r5[r6] = r4;
 1375966:                             _fun29992_ip = 281; continue _fun29992;
 1375967: case 102:
 1375968:                             r5 = _closure1_slot1;
 1375969:                             r8 = _closure1_slot0;
 1375970:                             r4 = r8.http;
 1375971:                             r0 = null;
 1375972:                             r1 = r4 == r0;
 1375973:                             r6 = undefined;
 1375974:                             if(r1) { _fun29992_ip = 132; continue _fun29992 }
 1375975: case 127:
 1375976:                             r6 = r4.enabled;
 1375977: case 132:
 1375978:                             r4 = 'Disabled';
 1375979:                             if(!r6) { _fun29992_ip = 143; continue _fun29992 }
 1375980: case 139:
 1375981:                             r4 = 'Enabled';
 1375982: case 143:
 1375983:                             r5['http'] = r4;
 1375984:                             r4 = global;
 1375985:                             r10 = r4.JSON;
 1375986:                             r9 = r10.stringify;
 1375987:                             r11 = r8.http;
 1375988:                             r1 = r11 == r0;
 1375989:                             r6 = undefined;
 1375990:                             if(r1) { _fun29992_ip = 182; continue _fun29992 }
 1375991: case 177:
 1375992:                             r6 = r11.url;
 1375993: case 182:
 1375994:                             r6 = r9.bind(r10)(r6);
 1375995:                             r5['httpUrl'] = r6;
 1375996:                             r6 = r4.JSON;
 1375997:                             r4 = r6.stringify;
 1375998:                             r8 = r8.http;
 1375999:                             r0 = r8 == r0;
 1376000:                             r7 = undefined;
 1376001:                             if(r0) { _fun29992_ip = 225; continue _fun29992 }
 1376002: case 219:
 1376003:                             r7 = r8.batchPeriod;
 1376004: case 225:
 1376005:                             r4 = r4.bind(r6)(r7);
 1376006:                             r5['httpBatchPeriod'] = r4;
 1376007:                             _fun29992_ip = 281; continue _fun29992;
 1376008: case 238:
 1376009:                             r4 = global;
 1376010:                             r5 = r4.Object;
 1376011:                             r4 = r5.keys;
 1376012:                             r3 = _closure1_slot0;
 1376013:                             r3 = r3.sensorState;
 1376014:                             r4 = r4.bind(r5)(r3);
 1376015:                             r3 = r4.forEach;
 1376016:                             r2 = function(a0) { // Environment: r2
 1376017:                                 _fun35745: for(var _fun35745_ip = 0; ; ) switch(_fun35745_ip) {
 1376018: case 0:
 1376019:                                     r8 = a0;
 1376020:                                     r5 = _closure1_slot1;
 1376021:                                     r4 = r8.replace;
 1376022:                                     r7 = '';
 1376023:                                     r6 = ' ';
 1376024:                                     r9 = r4.bind(r8)(r6, r7);
 1376025:                                     r4 = 'Enabled';
 1376026:                                     r10 = r9 + r4;
 1376027:                                     r9 = _closure1_slot0;
 1376028:                                     r3 = _closure2_slot0;
 1376029:                                     r4 = r9[r3];
 1376030:                                     r4 = r4[r8];
 1376031:                                     r0 = null;
 1376032:                                     r2 = r4 == r0;
 1376033:                                     r1 = undefined;
 1376034:                                     r11 = undefined;
 1376035:                                     if(r2) { _fun35745_ip = 74; continue _fun35745 }
 1376036: case 69:
 1376037:                                     r11 = r4.enabled;
 1376038: case 74:
 1376039:                                     r4 = 'No';
 1376040:                                     if(!r11) { _fun35745_ip = 85; continue _fun35745 }
 1376041: case 81:
 1376042:                                     r4 = 'Yes';
 1376043: case 85:
 1376044:                                     r5[r10] = r4;
 1376045:                                     r4 = r8.replace;
 1376046:                                     r6 = r4.bind(r8)(r6, r7);
 1376047:                                     r4 = 'SamplingGap';
 1376048:                                     r4 = r6 + r4;
 1376049:                                     r6 = global;
 1376050:                                     r7 = r6.JSON;
 1376051:                                     r6 = r7.stringify;
 1376052:                                     r3 = r9[r3];
 1376053:                                     r8 = r3[r8];
 1376054:                                     r0 = r8 == r0;
 1376055:                                     r3 = undefined;
 1376056:                                     if(r0) { _fun35745_ip = 144; continue _fun35745 }
 1376057: case 138:
 1376058:                                     r3 = r8.speed;
 1376059: case 144:
 1376060:                                     r3 = r6.bind(r7)(r3);
 1376061:                                     r5[r4] = r3;
 1376062:                                     return r1;
 1376063:                                 }
 1376064:                             };
 1376065:                             r2 = r3.bind(r4)(r2);
 1376066: case 281:
 1376067:                             r0 = undefined;
 1376068:                             return r0;
 1376069:                         }
 1376070:                     };
 1376071:                     r2 = r3.bind(r4)(r2);
 1376072:                     r6 = _closure0_slot5;
 1376073:                     r4 = r6.jsx;
 1376074:                     r2 = _closure0_slot0;
 1376075:                     r3 = r2.View;
 1376076:                     r2 = {'style': null, 'children': null};
 1376077:                     r7 = {'flex': 1, 'backgroundColor': null};
 1376078:                     r11 = _closure0_slot1;
 1376079:                     r11 = r11.default;
 1376080:                     r11 = r11.white;
 1376081:                     r7[1] = r11;
 1376082:                     r13 = r7;
 1376083:                     r10 = copyDataProperties(r14, r13);
 1376084:                     r2[0] = r7;
 1376085:                     r7 = r6.jsx;
 1376086:                     r5 = _closure0_slot4;
 1376087:                     r6 = r5.KeyValuePairsView;
 1376088:                     r5 = {'data': null, 'accentColor': null, 'footnoteHint': 'To change these settings, short tap on the gear icon on the Logger Screen'};
 1376089:                     r5[0] = r9;
 1376090:                     r5[1] = r8;
 1376091:                     r5 = r7.bind(r0)(r6, r5);
 1376092:                     r2[1] = r5;
 1376093:                     r2 = r4.bind(r0)(r3, r2);
 1376094:                     return r2;
 1376095:                 }
 1376096:             };
 1376097:             var _closure0_slot6 = r4;
 1376098:             r4 = global;
 1376099:             r9 = r4.Object;
 1376100:             r7 = r9.defineProperty;
 1376101:             r6 = '__esModule';
 1376102:             r5 = {'value': true};
 1376103:             r5 = r7.bind(r9)(r8, r6, r5);
 1376104:             r7 = r4.Object;
 1376105:             r6 = r7.defineProperty;
 1376106:             r5 = {'enumerable': true, 'get': null};
 1376107:             r4 = function() { // Original name: get, environment: r2
 1376108:                 r0 = _closure0_slot6;
 1376109:                 return r0;
 1376110:             };
 1376111:             r5[1] = r4;
 1376112:             r4 = 'default';
 1376113:             r4 = r6.bind(r7)(r8, r4, r5);
 1376114:             r4 = r1[r0];
 1376115:             r0 = undefined;
 1376116:             r4 = r3.bind(r0)(r4);
 1376117:             r4 = r1[r1];
 1376118:             r4 = r3.bind(r0)(r4);
 1376119:             var _closure0_slot0 = r4;
 1376120:             r4 = r1[r2];
 1376121:             r6 = r3.bind(r0)(r4);
 1376122:             if(!r6) { _fun2928_ip = 135; continue _fun2928 }
 1376123: case 124:
 1376124:             r5 = r6.__esModule;
 1376125:             r4 = r6;
 1376126:             if(r5) { _fun2928_ip = 148; continue _fun2928 }
 1376127: case 135:
 1376128:             r5 = {'default': null};
 1376129:             r5[0] = r6;
 1376130:             r4 = r5;
 1376131: case 148:
 1376132:             var _closure0_slot1 = r4;
 1376133:             r4 = r1[r3];
 1376134:             r4 = r3.bind(r0)(r4);
 1376135:             var _closure0_slot2 = r4;
 1376136:             r4 = r1[r4];
 1376137:             r4 = r3.bind(r0)(r4);
 1376138:             var _closure0_slot3 = r4;
 1376139:             r4 = r1[r5];
 1376140:             r4 = r3.bind(r0)(r4);
 1376141:             var _closure0_slot4 = r4;
 1376142:             r1 = r1[r6];
 1376143:             r1 = r3.bind(r0)(r1);
 1376144:             var _closure0_slot5 = r1;
 1376145:             return r0;
 1376146:         }
 1376147:     };
 1376148:     r3 = r8.bind(r2)(r3, r7, r6);
 1376149:     r8 = r0.__d;
 1376150:     r7 = 2922;
 1376151:     r6 = [1751, 614, 1854, 1815, 856, 2793, 1987, 2923, 1876, 2931, 53, 295, 1718, 2938, 2939, 2976, 2470, 2812, 3004, 3005, 3006, 1319, 1717, 615, 2668, 2484, 3008, 2443, 1563, 3009, 1853, 2403, 1814, 2503, 2460, 2811, 2441, 3011, 230];
 1376152:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
 1376153:         _fun2929: for(var _fun2929_ip = 0; ; ) switch(_fun2929_ip) {
 1376154: case 0:
 1376155:             r9 = a1;
 1376156:             r5 = a5;
 1376157:             r6 = a6;
 1376158:             r3 = function(a0) { // Original name: AudioButton, environment: r4
 1376159:                 _fun20997: for(var _fun20997_ip = 0; ; ) switch(_fun20997_ip) {
 1376160: case 0:
 1376161:                     r3 = a0;
 1376162:                     r12 = r3.path;
 1376163:                     r11 = r3.name;
 1376164:                     r1 = undefined;
 1376165:                     var _closure1_slot0 = r1;
 1376166:                     var _closure1_slot1 = r1;
 1376167:                     var _closure1_slot2 = r1;
 1376168:                     var _closure1_slot3 = r1;
 1376169:                     r6 = _closure0_slot10;
 1376170:                     r3 = r6.useState;
 1376171:                     r0 = false;
 1376172:                     r4 = r3.bind(r6)(r0);
 1376173:                     r5 = r4;
 1376174:                     r3 = r5[Symbol.iterator];
 1376175:                     r5 = r3().next;
 1376176:                     r4 = r5;
 1376177:                     r4 = r4().value;
 1376178:                     r7 = r3;
 1376179:                     r0 = r7 === r1;
 1376180:                     r14 = undefined;
 1376181:                     if(r0) { _fun20997_ip = 81; continue _fun20997 }
 1376182: case 78:
 1376183:                     r14 = r4;
 1376184: case 81:
 1376185:                     _closure1_slot0 = r14;
 1376186:                     r4 = undefined;
 1376187:                     if(r0) { _fun20997_ip = 115; continue _fun20997 }
 1376188: case 90:
 1376189:                     r5 = r5().value;
 1376190:                     r7 = r3;
 1376191:                     r2 = r7 === r1;
 1376192:                     r4 = undefined;
 1376193:                     r0 = r2;
 1376194:                     if(r2) { _fun20997_ip = 115; continue _fun20997 }
 1376195: case 109:
 1376196:                     r4 = r5;
 1376197:                     r0 = r2;
 1376198: case 115:
 1376199:                     _closure1_slot1 = r4;
 1376200:                     if(r0) { _fun20997_ip = 125; continue _fun20997 }
 1376201: case 122:
 1376202:                     r3.return();
 1376203: case 125:
 1376204:                     r4 = _closure0_slot5;
 1376205:                     r5 = r4.useAudioPlayer;
 1376206:                     r3 = {'uri': null};
 1376207:                     r24 = _closure0_slot40;
 1376208:                     r7 = global;
 1376209:                     r7 = r7.HermesInternal;
 1376210:                     r9 = r7.concat;
 1376211:                     r8 = '/';
 1376212:                     r25 = 'file://';
 1376213:                     r23 = r8;
 1376214:                     r22 = r12;
 1376215:                     r21 = r8;
 1376216:                     r20 = r11;
 1376217:                     r7 = r26[r9](r25, r24, r23, r22, r21, r20);
 1376218:                     r3[0] = r7;
 1376219:                     r3 = r5.bind(r1)(r3);
 1376220:                     _closure1_slot2 = r3;
 1376221:                     r4 = r4.useAudioPlayerStatus;
 1376222:                     r4 = r4.bind(r1)(r3);
 1376223:                     _closure1_slot3 = r4;
 1376224:                     r8 = r6.useEffect;
 1376225:                     r7 = new Array(0);
 1376226:                     r5 = function() { // Environment: r15
 1376227:                         _fun29994: for(var _fun29994_ip = 0; ; ) switch(_fun29994_ip) {
 1376228: case 0:
 1376229:                             r2 = _closure0_slot6;
 1376230:                             r2 = r2.recording;
 1376231:                             r0 = null;
 1376232:                             if(!(r2 == r0)) { _fun29994_ip = 44; continue _fun29994 }
 1376233: case 19:
 1376234:                             r1 = _closure0_slot5;
 1376235:                             r2 = r1.setAudioModeAsync;
 1376236:                             r0 = undefined;
 1376237:                             r1 = {'allowsRecording': false, 'shouldPlayInBackground': true, 'playsInSilentMode': true, 'interruptionMode': 'mixWithOthers'};
 1376238:                             r1 = r2.bind(r0)(r1);
 1376239:                             return r0;
 1376240: case 44:
 1376241:                             r0 = undefined;
 1376242:                             return r0;
 1376243:                         }
 1376244:                     };
 1376245:                     r5 = r8.bind(r6)(r5, r7);
 1376246:                     r7 = r6.useEffect;
 1376247:                     r4 = r4.didJustFinish;
 1376248:                     r5 = new Array(1);
 1376249:                     r5[0] = r4;
 1376250:                     r4 = function() { // Environment: r13
 1376251:                         _fun29995: for(var _fun29995_ip = 0; ; ) switch(_fun29995_ip) {
 1376252: case 0:
 1376253:                             r3 = _closure1_slot3;
 1376254:                             r3 = r3.didJustFinish;
 1376255:                             if(!r3) { _fun29995_ip = 29; continue _fun29995 }
 1376256: case 16:
 1376257:                             r2 = _closure1_slot1;
 1376258:                             r1 = false;
 1376259:                             r0 = undefined;
 1376260:                             r2 = r2.bind(r0)(r1);
 1376261: case 29:
 1376262:                             r0 = undefined;
 1376263:                             return r0;
 1376264:                         }
 1376265:                     };
 1376266:                     r4 = r7.bind(r6)(r4, r5);
 1376267:                     r5 = r6.useEffect;
 1376268:                     r4 = new Array(2);
 1376269:                     r4[0] = r3;
 1376270:                     r4[1] = r14;
 1376271:                     r3 = function() { // Environment: r13
 1376272:                         _fun29996: for(var _fun29996_ip = 0; ; ) switch(_fun29996_ip) {
 1376273: case 0:
 1376274:                             r2 = _closure1_slot0;
 1376275:                             r3 = _closure1_slot2;
 1376276:                             if(r2) { _fun29996_ip = 26; continue _fun29996 }
 1376277: case 14:
 1376278:                             r2 = r3.pause;
 1376279:                             r2 = r2.bind(r3)();
 1376280:                             _fun29996_ip = 49; continue _fun29996;
 1376281: case 26:
 1376282:                             r2 = r3.seekTo;
 1376283:                             r0 = 0;
 1376284:                             r2 = r2.bind(r3)(r0);
 1376285:                             r2 = r3.play;
 1376286:                             r2 = r2.bind(r3)();
 1376287: case 49:
 1376288:                             r1 = undefined;
 1376289:                             return r1;
 1376290:                         }
 1376291:                     };
 1376292:                     r3 = r5.bind(r6)(r3, r4);
 1376293:                     r12 = _closure0_slot39;
 1376294:                     r5 = r12.jsxs;
 1376295:                     r11 = _closure0_slot11;
 1376296:                     r4 = r11.View;
 1376297:                     r3 = {'style': null, 'children': null};
 1376298:                     r6 = {'flex': 1, 'alignItems': 'center', 'justifyContent': 'center', 'backgroundColor': null, 'paddingBottom': 100};
 1376299:                     r17 = _closure0_slot25;
 1376300:                     r7 = r17.default;
 1376301:                     r7 = r7.white;
 1376302:                     r6[3] = r7;
 1376303:                     r3[0] = r6;
 1376304:                     r8 = r12.jsx;
 1376305:                     r10 = _closure0_slot3;
 1376306:                     r7 = r10.default;
 1376307:                     r6 = {'name': 'volume-high', 'size': 256, 'style': null};
 1376308:                     r9 = {'color': null};
 1376309:                     r16 = r17.default;
 1376310:                     r16 = r16.lightgrey1;
 1376311:                     r9[0] = r16;
 1376312:                     r6[2] = r9;
 1376313:                     r7 = r8.bind(r1)(r7, r6);
 1376314:                     r6 = new Array(2);
 1376315:                     r6[0] = r7;
 1376316:                     r9 = r12.jsxs;
 1376317:                     r8 = r11.TouchableOpacity;
 1376318:                     r7 = {'onPress': null, 'style': null, 'children': null};
 1376319:                     r13 = function() { // Original name: onPress, environment: r13
 1376320:                         r2 = _closure1_slot1;
 1376321:                         r3 = _closure1_slot0;
 1376322:                         r0 = !r3;
 1376323:                         r1 = undefined;
 1376324:                         r2 = r2.bind(r1)(r0);
 1376325:                         return r1;
 1376326:                     };
 1376327:                     r7[0] = r13;
 1376328:                     r13 = {'alignItems': 'center'};
 1376329:                     r7[1] = r13;
 1376330:                     r16 = r12.jsx;
 1376331:                     r13 = r10.default;
 1376332:                     r18 = 'play';
 1376333:                     if(!r14) { _fun20997_ip = 463; continue _fun20997 }
 1376334: case 459:
 1376335:                     r18 = 'square';
 1376336: case 463:
 1376337:                     r10 = {'name': null, 'size': 46, 'style': null};
 1376338:                     r10[0] = r18;
 1376339:                     r18 = {'color': null, 'marginBottom': 5};
 1376340:                     r19 = r17.default;
 1376341:                     r19 = r19.grey3;
 1376342:                     r18[0] = r19;
 1376343:                     r10[2] = r18;
 1376344:                     r13 = r16.bind(r1)(r13, r10);
 1376345:                     r10 = new Array(2);
 1376346:                     r10[0] = r13;
 1376347:                     r13 = r12.jsx;
 1376348:                     r12 = r11.Text;
 1376349:                     r11 = {'style': null, 'children': null};
 1376350:                     r16 = {'color': null, 'fontFamily': null, 'fontSize': 16};
 1376351:                     r18 = r17.default;
 1376352:                     r18 = r18.grey3;
 1376353:                     r16[0] = r18;
 1376354:                     r17 = r17.default;
 1376355:                     r17 = r17.regularFont;
 1376356:                     r16[1] = r17;
 1376357:                     r11[0] = r16;
 1376358:                     r15 = _closure0_slot23;
 1376359:                     r17 = r15.i18n;
 1376360:                     r16 = r17.t;
 1376361:                     if(r14) { _fun20997_ip = 605; continue _fun20997 }
 1376362: case 594:
 1376363:                     r14 = 'plotsScreen.startPlaying';
 1376364:                     r14 = r16.bind(r17)(r14);
 1376365:                     _fun20997_ip = 614; continue _fun20997;
 1376366: case 605:
 1376367:                     r15 = 'plotsScreen.stopPlaying';
 1376368:                     r14 = r16.bind(r17)(r15);
 1376369: case 614:
 1376370:                     r11[1] = r14;
 1376371:                     r11 = r13.bind(r1)(r12, r11);
 1376372:                     r10[1] = r11;
 1376373:                     r7[2] = r10;
 1376374:                     r7 = r9.bind(r1)(r8, r7);
 1376375:                     r6[1] = r7;
 1376376:                     r3[1] = r6;
 1376377:                     r3 = r5.bind(r1)(r4, r3);
 1376378:                     return r3;
 1376379:                 }
 1376380:             };
 1376381:             var _closure0_slot47 = r3;
 1376382:             r3 = function(a0, a1, a2, a3) { // Original name: setHeaderShareUrl, environment: r4
 1376383:                 r5 = a0;
 1376384:                 var _closure1_slot0 = r5;
 1376385:                 r3 = a1;
 1376386:                 r1 = a2;
 1376387:                 var _closure1_slot1 = r1;
 1376388:                 r1 = a3;
 1376389:                 var _closure1_slot2 = r1;
 1376390:                 r2 = r3.setOptions;
 1376391:                 r1 = {'title': null, 'headerRight': null};
 1376392:                 r6 = _closure0_slot35;
 1376393:                 r6 = r6.fixName;
 1376394:                 r5 = r5.params;
 1376395:                 r8 = r5.name;
 1376396:                 r7 = r8.split;
 1376397:                 r5 = '.';
 1376398:                 r5 = r7.bind(r8)(r5);
 1376399:                 r5 = r5[r0];
 1376400:                 r0 = undefined;
 1376401:                 r5 = r6.bind(r0)(r5);
 1376402:                 r1[0] = r5;
 1376403:                 r4 = function() { // Original name: headerRight, environment: r4
 1376404:                     r8 = _closure0_slot39;
 1376405:                     r3 = r8.jsx;
 1376406:                     r4 = _closure0_slot11;
 1376407:                     r2 = r4.TouchableOpacity;
 1376408:                     r1 = {'style': null, 'onPress': null, 'children': null};
 1376409:                     r5 = {'width': 32, 'height': 32, 'alignItems': 'center', 'justifyContent': 'center'};
 1376410:                     r1[0] = r5;
 1376411:                     r5 = function() { // Original name: onPress, environment: r11
 1376412:                         r6 = _closure0_slot4;
 1376413:                         r5 = r6.captureMessage;
 1376414:                         r3 = {'level': 'info', 'extra': null};
 1376415:                         r2 = {'exportType': null};
 1376416:                         r7 = _closure1_slot0;
 1376417:                         r7 = r7.params;
 1376418:                         r9 = r7.name;
 1376419:                         r7 = global;
 1376420:                         r7 = r7.HermesInternal;
 1376421:                         r8 = r7.concat;
 1376422:                         r7 = 'standalone ';
 1376423:                         r7 = r8.bind(r7)(r9);
 1376424:                         r2[0] = r7;
 1376425:                         r3[1] = r2;
 1376426:                         r2 = 'Exporting recordings';
 1376427:                         r2 = r5.bind(r6)(r2, r3);
 1376428:                         r1 = _closure0_slot18;
 1376429:                         r3 = r1.default;
 1376430:                         r2 = r3.open;
 1376431:                         r1 = {'urls': null};
 1376432:                         r5 = _closure1_slot1;
 1376433:                         r4 = new Array(1);
 1376434:                         r4[0] = r5;
 1376435:                         r1[0] = r4;
 1376436:                         r3 = r2.bind(r3)(r1);
 1376437:                         r2 = r3.catch;
 1376438:                         r0 = undefined;
 1376439:                         r1 = function() {
 1376440:                             r0 = undefined;
 1376441:                             return r0;
 1376442:                         };
 1376443:                         r1 = r2.bind(r3)(r1);
 1376444:                         return r0;
 1376445:                     };
 1376446:                     r1[1] = r5;
 1376447:                     r6 = r8.jsx;
 1376448:                     r5 = r4.View;
 1376449:                     r4 = {'style': null, 'children': null};
 1376450:                     r9 = {'alignItems': 'center', 'justifyContent': 'center'};
 1376451:                     r4[0] = r9;
 1376452:                     r9 = r8.jsx;
 1376453:                     r7 = _closure0_slot3;
 1376454:                     r8 = r7.default;
 1376455:                     r7 = {'name': 'share-outline', 'size': 28, 'style': null};
 1376456:                     r10 = {'color': null};
 1376457:                     r11 = _closure1_slot2;
 1376458:                     r10[0] = r11;
 1376459:                     r7[2] = r10;
 1376460:                     r0 = undefined;
 1376461:                     r7 = r9.bind(r0)(r8, r7);
 1376462:                     r4[1] = r7;
 1376463:                     r4 = r6.bind(r0)(r5, r4);
 1376464:                     r1[2] = r4;
 1376465:                     r1 = r3.bind(r0)(r2, r1);
 1376466:                     return r1;
 1376467:                 };
 1376468:                 r1[1] = r4;
 1376469:                 r1 = r2.bind(r3)(r1);
 1376470:                 return r0;
 1376471:             };
 1376472:             var _closure0_slot48 = r3;
 1376473:             r3 = function(a0) { // Original name: CameraView, environment: r4
 1376474:                 _fun20999: for(var _fun20999_ip = 0; ; ) switch(_fun20999_ip) {
 1376475: case 0:
 1376476:                     r4 = a0;
 1376477:                     r5 = r4.path;
 1376478:                     var _closure1_slot0 = r5;
 1376479:                     r8 = r4.accentColor;
 1376480:                     var _closure1_slot1 = r8;
 1376481:                     r6 = r4.route;
 1376482:                     var _closure1_slot2 = r6;
 1376483:                     r4 = r4.navigation;
 1376484:                     var _closure1_slot3 = r4;
 1376485:                     r2 = undefined;
 1376486:                     var _closure1_slot4 = r2;
 1376487:                     var _closure1_slot5 = r2;
 1376488:                     var _closure1_slot6 = r2;
 1376489:                     var _closure1_slot7 = r2;
 1376490:                     var _closure1_slot8 = r2;
 1376491:                     r4 = _closure0_slot32;
 1376492:                     r4 = r4.useHorizontalSafePadding;
 1376493:                     r7 = r4.bind(r2)();
 1376494:                     r11 = _closure0_slot10;
 1376495:                     r4 = r11.useState;
 1376496:                     r6 = r4.bind(r11)();
 1376497:                     r10 = r6;
 1376498:                     r4 = r10[Symbol.iterator];
 1376499:                     r10 = r4().next;
 1376500:                     r6 = r10;
 1376501:                     r6 = r6().value;
 1376502:                     r12 = r4;
 1376503:                     r1 = r12 === r2;
 1376504:                     r18 = undefined;
 1376505:                     if(r1) { _fun20999_ip = 123; continue _fun20999 }
 1376506: case 120:
 1376507:                     r18 = r6;
 1376508: case 123:
 1376509:                     _closure1_slot4 = r18;
 1376510:                     r6 = undefined;
 1376511:                     if(r1) { _fun20999_ip = 157; continue _fun20999 }
 1376512: case 132:
 1376513:                     r10 = r10().value;
 1376514:                     r12 = r4;
 1376515:                     r3 = r12 === r2;
 1376516:                     r6 = undefined;
 1376517:                     r1 = r3;
 1376518:                     if(r3) { _fun20999_ip = 157; continue _fun20999 }
 1376519: case 151:
 1376520:                     r6 = r10;
 1376521:                     r1 = r3;
 1376522: case 157:
 1376523:                     _closure1_slot5 = r6;
 1376524:                     if(r1) { _fun20999_ip = 167; continue _fun20999 }
 1376525: case 164:
 1376526:                     r4.return();
 1376527: case 167:
 1376528:                     r6 = r11.useState;
 1376529:                     r4 = new Array(0);
 1376530:                     r4 = r6.bind(r11)(r4);
 1376531:                     r12 = r4;
 1376532:                     r6 = r12[Symbol.iterator];
 1376533:                     r12 = r6().next;
 1376534:                     r4 = r12;
 1376535:                     r10 = r4().value;
 1376536:                     r4 = r6;
 1376537:                     r1 = r4 === r2;
 1376538:                     r4 = undefined;
 1376539:                     if(r1) { _fun20999_ip = 209; continue _fun20999 }
 1376540: case 206:
 1376541:                     r4 = r10;
 1376542: case 209:
 1376543:                     _closure1_slot6 = r4;
 1376544:                     r10 = undefined;
 1376545:                     if(r1) { _fun20999_ip = 243; continue _fun20999 }
 1376546: case 218:
 1376547:                     r12 = r12().value;
 1376548:                     r13 = r6;
 1376549:                     r3 = r13 === r2;
 1376550:                     r10 = undefined;
 1376551:                     r1 = r3;
 1376552:                     if(r3) { _fun20999_ip = 243; continue _fun20999 }
 1376553: case 237:
 1376554:                     r10 = r12;
 1376555:                     r1 = r3;
 1376556: case 243:
 1376557:                     _closure1_slot7 = r10;
 1376558:                     if(r1) { _fun20999_ip = 253; continue _fun20999 }
 1376559: case 250:
 1376560:                     r6.return();
 1376561: case 253:
 1376562:                     r10 = r11.useMemo;
 1376563:                     r6 = new Array(2);
 1376564:                     r6[0] = r18;
 1376565:                     r6[1] = r5;
 1376566:                     r5 = function() { // Environment: r17
 1376567:                         _fun29999: for(var _fun29999_ip = 0; ; ) switch(_fun29999_ip) {
 1376568: case 0:
 1376569:                             r2 = _closure1_slot4;
 1376570:                             r1 = null;
 1376571:                             if(!(r2 != r1)) { _fun29999_ip = 92; continue _fun29999 }
 1376572: case 13:
 1376573:                             r4 = r2.length;
 1376574:                             r0 = 0;
 1376575:                             if(!(r4 !== r0)) { _fun29999_ip = 92; continue _fun29999 }
 1376576: case 24:
 1376577:                             r6 = r2[r0];
 1376578:                             r5 = r6.endsWith;
 1376579:                             r4 = '.mp4';
 1376580:                             r4 = r5.bind(r6)(r4);
 1376581:                             if(!r4) { _fun29999_ip = 92; continue _fun29999 }
 1376582: case 46:
 1376583:                             r13 = _closure0_slot40;
 1376584:                             r11 = _closure1_slot0;
 1376585:                             r9 = r2[r0];
 1376586:                             r2 = global;
 1376587:                             r2 = r2.HermesInternal;
 1376588:                             r5 = r2.concat;
 1376589:                             r10 = '/Camera/';
 1376590:                             r12 = '/';
 1376591:                             r14 = 'file://';
 1376592:                             r2 = r15[r5](r14, r13, r12, r11, r10, r9);
 1376593:                             return r2;
 1376594: case 92:
 1376595:                             return r1;
 1376596:                         }
 1376597:                     };
 1376598:                     r6 = r10.bind(r11)(r5, r6);
 1376599:                     r10 = _closure0_slot7;
 1376600:                     r5 = r10.useVideoPlayer;
 1376601:                     r13 = r5.bind(r2)(r6);
 1376602:                     r6 = r11.useMemo;
 1376603:                     r5 = new Array(2);
 1376604:                     r5[0] = r4;
 1376605:                     r5[1] = r18;
 1376606:                     r4 = function() { // Environment: r17
 1376607:                         _fun30000: for(var _fun30000_ip = 0; ; ) switch(_fun30000_ip) {
 1376608: case 0:
 1376609:                             r10 = _closure1_slot4;
 1376610:                             r7 = null;
 1376611:                             if(!(r10 == r7)) { _fun30000_ip = 17; continue _fun30000 }
 1376612: case 13:
 1376613:                             r10 = new Array(0);
 1376614: case 17:
 1376615:                             r9 = new Array(0);
 1376616:                             r10 = r10.length;
 1376617:                             r0 = 0;
 1376618:                             r6 = r0 < r10;
 1376619:                             r4 = 1;
 1376620:                             r5 = 50;
 1376621:                             r1 = 0;
 1376622:                             if(!r6) { _fun30000_ip = 109; continue _fun30000 }
 1376623: case 46:
 1376624:                             r10 = r9.push;
 1376625:                             r10 = r10.bind(r9)(r0);
 1376626:                             r10 = _closure1_slot6;
 1376627:                             r10 = r10[r1];
 1376628:                             r3 = r1;
 1376629:                             r2 = r0;
 1376630:                             r6 = r5;
 1376631:                             if(!r10) { _fun30000_ip = 80; continue _fun30000 }
 1376632: case 76:
 1376633:                             r6 = _closure0_slot50;
 1376634: case 80:
 1376635:                             r10 = _closure1_slot4;
 1376636:                             if(!(r10 == r7)) { _fun30000_ip = 92; continue _fun30000 }
 1376637: case 88:
 1376638:                             r10 = new Array(0);
 1376639: case 92:
 1376640:                             r0 = r2 + r6;
 1376641:                             r1 = r3 + r4;
 1376642:                             r10 = r10.length;
 1376643:                             if(r1 < r10) { _fun30000_ip = 46; continue _fun30000 }
 1376644: case 109:
 1376645:                             return r9;
 1376646:                         }
 1376647:                     };
 1376648:                     r4 = r6.bind(r11)(r4, r5);
 1376649:                     _closure1_slot8 = r4;
 1376650:                     r6 = r11.useEffect;
 1376651:                     r5 = new Array(0);
 1376652:                     r4 = function() { // Environment: r17
 1376653:                         r0 = undefined;
 1376654:                         r1 = async function() { // Original name: inner, environment: r1
 1376655:                             r0 = undefined;
 1376656:                             r2 = undefined;
 1376657:                             r2 = arguments;
 1376658:                             r4 = r2;
 1376659:                             r3 = makeAsyncIterator;
 1376660:                             r2 = function* () { // Original name: ?anon_2_inner, environment: r2
 1376661:                                 r0 = 0;
 1376662:                                 var _closure2_slot2 = r0;
 1376663:                                 var _closure2_slot3 = r0;
 1376664:                                 r1 = function* () { // Original name: ?anon_2_inner, environment: r1
 1376665:                                     _fun39106: for(var _fun39106_ip = 0; ; ) switch(_fun39106_ip) {
 1376666: case 0:
 1376667:                                         r0 = _closure2_slot3;
 1376668:                                         r2 = r0;
 1376669:                                         r4 = 2;
 1376670:                                         if(!(r0 !== r4)) { _fun39106_ip = 498; continue _fun39106 }
 1376671: case 20:
 1376672:                                         r0 = arguments[1];
 1376673:                                         r3 = arguments[0];
 1376674:                                         r5 = r2;
 1376675:                                         r6 = 3;
 1376676:                                         if(!(r5 !== r6)) { _fun39106_ip = 465; continue _fun39106 }
 1376677: case 39: // try_start_0
 1376678:                                         r2 = r4;
 1376679:                                         _closure2_slot3 = r4;
 1376680:                                         r5 = _closure2_slot2;
 1376681:                                         r11 = 0;
 1376682:                                         if(!(r11 !== r5)) { _fun39106_ip = 299; continue _fun39106 }
 1376683: case 59:
 1376684:                                         r5 = 1;
 1376685:                                         if(!(r3 !== r5)) { _fun39106_ip = 290; continue _fun39106 }
 1376686: case 69:
 1376687:                                         if(!(r3 !== r4)) { _fun39106_ip = 271; continue _fun39106 }
 1376688: case 76:
 1376689:                                         r5 = _closure2_slot0;
 1376690:                                         r7 = _closure2_slot1;
 1376691:                                         _env_r5_slot0 = r0;
 1376692:                                         r9 = _env_r7_slot5;
 1376693:                                         r12 = _env_r5_slot0;
 1376694:                                         r10 = r12.filter;
~~~

### Module ID 2922, occurrence 1, source line 1376150

~~~text
 1376140:             r4 = r3.bind(r0)(r4);
 1376141:             var _closure0_slot4 = r4;
 1376142:             r1 = r1[r6];
 1376143:             r1 = r3.bind(r0)(r1);
 1376144:             var _closure0_slot5 = r1;
 1376145:             return r0;
 1376146:         }
 1376147:     };
 1376148:     r3 = r8.bind(r2)(r3, r7, r6);
 1376149:     r8 = r0.__d;
 1376150:     r7 = 2922;
 1376151:     r6 = [1751, 614, 1854, 1815, 856, 2793, 1987, 2923, 1876, 2931, 53, 295, 1718, 2938, 2939, 2976, 2470, 2812, 3004, 3005, 3006, 1319, 1717, 615, 2668, 2484, 3008, 2443, 1563, 3009, 1853, 2403, 1814, 2503, 2460, 2811, 2441, 3011, 230];
 1376152:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
 1376153:         _fun2929: for(var _fun2929_ip = 0; ; ) switch(_fun2929_ip) {
 1376154: case 0:
 1376155:             r9 = a1;
 1376156:             r5 = a5;
 1376157:             r6 = a6;
 1376158:             r3 = function(a0) { // Original name: AudioButton, environment: r4
 1376159:                 _fun20997: for(var _fun20997_ip = 0; ; ) switch(_fun20997_ip) {
 1376160: case 0:
 1376161:                     r3 = a0;
 1376162:                     r12 = r3.path;
 1376163:                     r11 = r3.name;
 1376164:                     r1 = undefined;
 1376165:                     var _closure1_slot0 = r1;
 1376166:                     var _closure1_slot1 = r1;
 1376167:                     var _closure1_slot2 = r1;
 1376168:                     var _closure1_slot3 = r1;
 1376169:                     r6 = _closure0_slot10;
 1376170:                     r3 = r6.useState;
 1376171:                     r0 = false;
 1376172:                     r4 = r3.bind(r6)(r0);
 1376173:                     r5 = r4;
 1376174:                     r3 = r5[Symbol.iterator];
 1376175:                     r5 = r3().next;
 1376176:                     r4 = r5;
 1376177:                     r4 = r4().value;
 1376178:                     r7 = r3;
 1376179:                     r0 = r7 === r1;
 1376180:                     r14 = undefined;
 1376181:                     if(r0) { _fun20997_ip = 81; continue _fun20997 }
 1376182: case 78:
 1376183:                     r14 = r4;
 1376184: case 81:
 1376185:                     _closure1_slot0 = r14;
 1376186:                     r4 = undefined;
 1376187:                     if(r0) { _fun20997_ip = 115; continue _fun20997 }
 1376188: case 90:
 1376189:                     r5 = r5().value;
 1376190:                     r7 = r3;
 1376191:                     r2 = r7 === r1;
 1376192:                     r4 = undefined;
 1376193:                     r0 = r2;
 1376194:                     if(r2) { _fun20997_ip = 115; continue _fun20997 }
 1376195: case 109:
 1376196:                     r4 = r5;
 1376197:                     r0 = r2;
 1376198: case 115:
 1376199:                     _closure1_slot1 = r4;
 1376200:                     if(r0) { _fun20997_ip = 125; continue _fun20997 }
 1376201: case 122:
 1376202:                     r3.return();
 1376203: case 125:
 1376204:                     r4 = _closure0_slot5;
 1376205:                     r5 = r4.useAudioPlayer;
 1376206:                     r3 = {'uri': null};
 1376207:                     r24 = _closure0_slot40;
 1376208:                     r7 = global;
 1376209:                     r7 = r7.HermesInternal;
 1376210:                     r9 = r7.concat;
 1376211:                     r8 = '/';
 1376212:                     r25 = 'file://';
 1376213:                     r23 = r8;
 1376214:                     r22 = r12;
 1376215:                     r21 = r8;
 1376216:                     r20 = r11;
 1376217:                     r7 = r26[r9](r25, r24, r23, r22, r21, r20);
 1376218:                     r3[0] = r7;
 1376219:                     r3 = r5.bind(r1)(r3);
 1376220:                     _closure1_slot2 = r3;
 1376221:                     r4 = r4.useAudioPlayerStatus;
 1376222:                     r4 = r4.bind(r1)(r3);
 1376223:                     _closure1_slot3 = r4;
 1376224:                     r8 = r6.useEffect;
 1376225:                     r7 = new Array(0);
 1376226:                     r5 = function() { // Environment: r15
 1376227:                         _fun29994: for(var _fun29994_ip = 0; ; ) switch(_fun29994_ip) {
 1376228: case 0:
 1376229:                             r2 = _closure0_slot6;
 1376230:                             r2 = r2.recording;
 1376231:                             r0 = null;
 1376232:                             if(!(r2 == r0)) { _fun29994_ip = 44; continue _fun29994 }
 1376233: case 19:
 1376234:                             r1 = _closure0_slot5;
 1376235:                             r2 = r1.setAudioModeAsync;
 1376236:                             r0 = undefined;
 1376237:                             r1 = {'allowsRecording': false, 'shouldPlayInBackground': true, 'playsInSilentMode': true, 'interruptionMode': 'mixWithOthers'};
 1376238:                             r1 = r2.bind(r0)(r1);
 1376239:                             return r0;
 1376240: case 44:
 1376241:                             r0 = undefined;
 1376242:                             return r0;
 1376243:                         }
 1376244:                     };
 1376245:                     r5 = r8.bind(r6)(r5, r7);
 1376246:                     r7 = r6.useEffect;
 1376247:                     r4 = r4.didJustFinish;
 1376248:                     r5 = new Array(1);
 1376249:                     r5[0] = r4;
 1376250:                     r4 = function() { // Environment: r13
 1376251:                         _fun29995: for(var _fun29995_ip = 0; ; ) switch(_fun29995_ip) {
 1376252: case 0:
 1376253:                             r3 = _closure1_slot3;
 1376254:                             r3 = r3.didJustFinish;
 1376255:                             if(!r3) { _fun29995_ip = 29; continue _fun29995 }
 1376256: case 16:
 1376257:                             r2 = _closure1_slot1;
 1376258:                             r1 = false;
 1376259:                             r0 = undefined;
 1376260:                             r2 = r2.bind(r0)(r1);
 1376261: case 29:
 1376262:                             r0 = undefined;
 1376263:                             return r0;
 1376264:                         }
 1376265:                     };
 1376266:                     r4 = r7.bind(r6)(r4, r5);
 1376267:                     r5 = r6.useEffect;
 1376268:                     r4 = new Array(2);
 1376269:                     r4[0] = r3;
 1376270:                     r4[1] = r14;
 1376271:                     r3 = function() { // Environment: r13
 1376272:                         _fun29996: for(var _fun29996_ip = 0; ; ) switch(_fun29996_ip) {
 1376273: case 0:
 1376274:                             r2 = _closure1_slot0;
 1376275:                             r3 = _closure1_slot2;
 1376276:                             if(r2) { _fun29996_ip = 26; continue _fun29996 }
 1376277: case 14:
 1376278:                             r2 = r3.pause;
 1376279:                             r2 = r2.bind(r3)();
 1376280:                             _fun29996_ip = 49; continue _fun29996;
 1376281: case 26:
 1376282:                             r2 = r3.seekTo;
 1376283:                             r0 = 0;
 1376284:                             r2 = r2.bind(r3)(r0);
 1376285:                             r2 = r3.play;
 1376286:                             r2 = r2.bind(r3)();
 1376287: case 49:
 1376288:                             r1 = undefined;
 1376289:                             return r1;
 1376290:                         }
 1376291:                     };
 1376292:                     r3 = r5.bind(r6)(r3, r4);
 1376293:                     r12 = _closure0_slot39;
 1376294:                     r5 = r12.jsxs;
 1376295:                     r11 = _closure0_slot11;
 1376296:                     r4 = r11.View;
 1376297:                     r3 = {'style': null, 'children': null};
 1376298:                     r6 = {'flex': 1, 'alignItems': 'center', 'justifyContent': 'center', 'backgroundColor': null, 'paddingBottom': 100};
 1376299:                     r17 = _closure0_slot25;
 1376300:                     r7 = r17.default;
 1376301:                     r7 = r7.white;
 1376302:                     r6[3] = r7;
 1376303:                     r3[0] = r6;
 1376304:                     r8 = r12.jsx;
 1376305:                     r10 = _closure0_slot3;
 1376306:                     r7 = r10.default;
 1376307:                     r6 = {'name': 'volume-high', 'size': 256, 'style': null};
 1376308:                     r9 = {'color': null};
 1376309:                     r16 = r17.default;
 1376310:                     r16 = r16.lightgrey1;
 1376311:                     r9[0] = r16;
 1376312:                     r6[2] = r9;
 1376313:                     r7 = r8.bind(r1)(r7, r6);
 1376314:                     r6 = new Array(2);
 1376315:                     r6[0] = r7;
 1376316:                     r9 = r12.jsxs;
 1376317:                     r8 = r11.TouchableOpacity;
 1376318:                     r7 = {'onPress': null, 'style': null, 'children': null};
 1376319:                     r13 = function() { // Original name: onPress, environment: r13
 1376320:                         r2 = _closure1_slot1;
 1376321:                         r3 = _closure1_slot0;
 1376322:                         r0 = !r3;
 1376323:                         r1 = undefined;
 1376324:                         r2 = r2.bind(r1)(r0);
 1376325:                         return r1;
 1376326:                     };
 1376327:                     r7[0] = r13;
 1376328:                     r13 = {'alignItems': 'center'};
 1376329:                     r7[1] = r13;
 1376330:                     r16 = r12.jsx;
 1376331:                     r13 = r10.default;
 1376332:                     r18 = 'play';
 1376333:                     if(!r14) { _fun20997_ip = 463; continue _fun20997 }
 1376334: case 459:
 1376335:                     r18 = 'square';
 1376336: case 463:
 1376337:                     r10 = {'name': null, 'size': 46, 'style': null};
 1376338:                     r10[0] = r18;
 1376339:                     r18 = {'color': null, 'marginBottom': 5};
 1376340:                     r19 = r17.default;
 1376341:                     r19 = r19.grey3;
 1376342:                     r18[0] = r19;
 1376343:                     r10[2] = r18;
 1376344:                     r13 = r16.bind(r1)(r13, r10);
 1376345:                     r10 = new Array(2);
 1376346:                     r10[0] = r13;
 1376347:                     r13 = r12.jsx;
 1376348:                     r12 = r11.Text;
 1376349:                     r11 = {'style': null, 'children': null};
 1376350:                     r16 = {'color': null, 'fontFamily': null, 'fontSize': 16};
 1376351:                     r18 = r17.default;
 1376352:                     r18 = r18.grey3;
 1376353:                     r16[0] = r18;
 1376354:                     r17 = r17.default;
 1376355:                     r17 = r17.regularFont;
 1376356:                     r16[1] = r17;
 1376357:                     r11[0] = r16;
 1376358:                     r15 = _closure0_slot23;
 1376359:                     r17 = r15.i18n;
 1376360:                     r16 = r17.t;
 1376361:                     if(r14) { _fun20997_ip = 605; continue _fun20997 }
 1376362: case 594:
 1376363:                     r14 = 'plotsScreen.startPlaying';
 1376364:                     r14 = r16.bind(r17)(r14);
 1376365:                     _fun20997_ip = 614; continue _fun20997;
 1376366: case 605:
 1376367:                     r15 = 'plotsScreen.stopPlaying';
 1376368:                     r14 = r16.bind(r17)(r15);
 1376369: case 614:
 1376370:                     r11[1] = r14;
 1376371:                     r11 = r13.bind(r1)(r12, r11);
 1376372:                     r10[1] = r11;
 1376373:                     r7[2] = r10;
 1376374:                     r7 = r9.bind(r1)(r8, r7);
 1376375:                     r6[1] = r7;
 1376376:                     r3[1] = r6;
 1376377:                     r3 = r5.bind(r1)(r4, r3);
 1376378:                     return r3;
 1376379:                 }
 1376380:             };
 1376381:             var _closure0_slot47 = r3;
 1376382:             r3 = function(a0, a1, a2, a3) { // Original name: setHeaderShareUrl, environment: r4
 1376383:                 r5 = a0;
 1376384:                 var _closure1_slot0 = r5;
 1376385:                 r3 = a1;
 1376386:                 r1 = a2;
 1376387:                 var _closure1_slot1 = r1;
 1376388:                 r1 = a3;
 1376389:                 var _closure1_slot2 = r1;
 1376390:                 r2 = r3.setOptions;
 1376391:                 r1 = {'title': null, 'headerRight': null};
 1376392:                 r6 = _closure0_slot35;
 1376393:                 r6 = r6.fixName;
 1376394:                 r5 = r5.params;
 1376395:                 r8 = r5.name;
 1376396:                 r7 = r8.split;
 1376397:                 r5 = '.';
 1376398:                 r5 = r7.bind(r8)(r5);
 1376399:                 r5 = r5[r0];
 1376400:                 r0 = undefined;
 1376401:                 r5 = r6.bind(r0)(r5);
 1376402:                 r1[0] = r5;
 1376403:                 r4 = function() { // Original name: headerRight, environment: r4
 1376404:                     r8 = _closure0_slot39;
 1376405:                     r3 = r8.jsx;
 1376406:                     r4 = _closure0_slot11;
 1376407:                     r2 = r4.TouchableOpacity;
 1376408:                     r1 = {'style': null, 'onPress': null, 'children': null};
 1376409:                     r5 = {'width': 32, 'height': 32, 'alignItems': 'center', 'justifyContent': 'center'};
 1376410:                     r1[0] = r5;
 1376411:                     r5 = function() { // Original name: onPress, environment: r11
 1376412:                         r6 = _closure0_slot4;
 1376413:                         r5 = r6.captureMessage;
 1376414:                         r3 = {'level': 'info', 'extra': null};
 1376415:                         r2 = {'exportType': null};
 1376416:                         r7 = _closure1_slot0;
 1376417:                         r7 = r7.params;
 1376418:                         r9 = r7.name;
 1376419:                         r7 = global;
 1376420:                         r7 = r7.HermesInternal;
 1376421:                         r8 = r7.concat;
 1376422:                         r7 = 'standalone ';
 1376423:                         r7 = r8.bind(r7)(r9);
 1376424:                         r2[0] = r7;
 1376425:                         r3[1] = r2;
 1376426:                         r2 = 'Exporting recordings';
 1376427:                         r2 = r5.bind(r6)(r2, r3);
 1376428:                         r1 = _closure0_slot18;
 1376429:                         r3 = r1.default;
 1376430:                         r2 = r3.open;
 1376431:                         r1 = {'urls': null};
 1376432:                         r5 = _closure1_slot1;
 1376433:                         r4 = new Array(1);
 1376434:                         r4[0] = r5;
 1376435:                         r1[0] = r4;
 1376436:                         r3 = r2.bind(r3)(r1);
 1376437:                         r2 = r3.catch;
 1376438:                         r0 = undefined;
 1376439:                         r1 = function() {
 1376440:                             r0 = undefined;
 1376441:                             return r0;
 1376442:                         };
 1376443:                         r1 = r2.bind(r3)(r1);
 1376444:                         return r0;
 1376445:                     };
 1376446:                     r1[1] = r5;
 1376447:                     r6 = r8.jsx;
 1376448:                     r5 = r4.View;
 1376449:                     r4 = {'style': null, 'children': null};
 1376450:                     r9 = {'alignItems': 'center', 'justifyContent': 'center'};
 1376451:                     r4[0] = r9;
 1376452:                     r9 = r8.jsx;
 1376453:                     r7 = _closure0_slot3;
 1376454:                     r8 = r7.default;
 1376455:                     r7 = {'name': 'share-outline', 'size': 28, 'style': null};
 1376456:                     r10 = {'color': null};
 1376457:                     r11 = _closure1_slot2;
 1376458:                     r10[0] = r11;
 1376459:                     r7[2] = r10;
 1376460:                     r0 = undefined;
 1376461:                     r7 = r9.bind(r0)(r8, r7);
 1376462:                     r4[1] = r7;
 1376463:                     r4 = r6.bind(r0)(r5, r4);
 1376464:                     r1[2] = r4;
 1376465:                     r1 = r3.bind(r0)(r2, r1);
 1376466:                     return r1;
 1376467:                 };
 1376468:                 r1[1] = r4;
 1376469:                 r1 = r2.bind(r3)(r1);
 1376470:                 return r0;
 1376471:             };
 1376472:             var _closure0_slot48 = r3;
 1376473:             r3 = function(a0) { // Original name: CameraView, environment: r4
 1376474:                 _fun20999: for(var _fun20999_ip = 0; ; ) switch(_fun20999_ip) {
 1376475: case 0:
 1376476:                     r4 = a0;
 1376477:                     r5 = r4.path;
 1376478:                     var _closure1_slot0 = r5;
 1376479:                     r8 = r4.accentColor;
 1376480:                     var _closure1_slot1 = r8;
 1376481:                     r6 = r4.route;
 1376482:                     var _closure1_slot2 = r6;
 1376483:                     r4 = r4.navigation;
 1376484:                     var _closure1_slot3 = r4;
 1376485:                     r2 = undefined;
 1376486:                     var _closure1_slot4 = r2;
 1376487:                     var _closure1_slot5 = r2;
 1376488:                     var _closure1_slot6 = r2;
 1376489:                     var _closure1_slot7 = r2;
 1376490:                     var _closure1_slot8 = r2;
 1376491:                     r4 = _closure0_slot32;
 1376492:                     r4 = r4.useHorizontalSafePadding;
 1376493:                     r7 = r4.bind(r2)();
 1376494:                     r11 = _closure0_slot10;
 1376495:                     r4 = r11.useState;
 1376496:                     r6 = r4.bind(r11)();
 1376497:                     r10 = r6;
 1376498:                     r4 = r10[Symbol.iterator];
 1376499:                     r10 = r4().next;
 1376500:                     r6 = r10;
 1376501:                     r6 = r6().value;
 1376502:                     r12 = r4;
 1376503:                     r1 = r12 === r2;
 1376504:                     r18 = undefined;
 1376505:                     if(r1) { _fun20999_ip = 123; continue _fun20999 }
 1376506: case 120:
 1376507:                     r18 = r6;
 1376508: case 123:
 1376509:                     _closure1_slot4 = r18;
 1376510:                     r6 = undefined;
 1376511:                     if(r1) { _fun20999_ip = 157; continue _fun20999 }
 1376512: case 132:
 1376513:                     r10 = r10().value;
 1376514:                     r12 = r4;
 1376515:                     r3 = r12 === r2;
 1376516:                     r6 = undefined;
 1376517:                     r1 = r3;
 1376518:                     if(r3) { _fun20999_ip = 157; continue _fun20999 }
 1376519: case 151:
 1376520:                     r6 = r10;
 1376521:                     r1 = r3;
 1376522: case 157:
 1376523:                     _closure1_slot5 = r6;
 1376524:                     if(r1) { _fun20999_ip = 167; continue _fun20999 }
 1376525: case 164:
 1376526:                     r4.return();
 1376527: case 167:
 1376528:                     r6 = r11.useState;
 1376529:                     r4 = new Array(0);
 1376530:                     r4 = r6.bind(r11)(r4);
 1376531:                     r12 = r4;
 1376532:                     r6 = r12[Symbol.iterator];
 1376533:                     r12 = r6().next;
 1376534:                     r4 = r12;
 1376535:                     r10 = r4().value;
 1376536:                     r4 = r6;
 1376537:                     r1 = r4 === r2;
 1376538:                     r4 = undefined;
 1376539:                     if(r1) { _fun20999_ip = 209; continue _fun20999 }
 1376540: case 206:
 1376541:                     r4 = r10;
 1376542: case 209:
 1376543:                     _closure1_slot6 = r4;
 1376544:                     r10 = undefined;
 1376545:                     if(r1) { _fun20999_ip = 243; continue _fun20999 }
 1376546: case 218:
 1376547:                     r12 = r12().value;
 1376548:                     r13 = r6;
 1376549:                     r3 = r13 === r2;
 1376550:                     r10 = undefined;
 1376551:                     r1 = r3;
 1376552:                     if(r3) { _fun20999_ip = 243; continue _fun20999 }
 1376553: case 237:
 1376554:                     r10 = r12;
 1376555:                     r1 = r3;
 1376556: case 243:
 1376557:                     _closure1_slot7 = r10;
 1376558:                     if(r1) { _fun20999_ip = 253; continue _fun20999 }
 1376559: case 250:
 1376560:                     r6.return();
 1376561: case 253:
 1376562:                     r10 = r11.useMemo;
 1376563:                     r6 = new Array(2);
 1376564:                     r6[0] = r18;
 1376565:                     r6[1] = r5;
 1376566:                     r5 = function() { // Environment: r17
 1376567:                         _fun29999: for(var _fun29999_ip = 0; ; ) switch(_fun29999_ip) {
 1376568: case 0:
 1376569:                             r2 = _closure1_slot4;
 1376570:                             r1 = null;
 1376571:                             if(!(r2 != r1)) { _fun29999_ip = 92; continue _fun29999 }
 1376572: case 13:
 1376573:                             r4 = r2.length;
 1376574:                             r0 = 0;
 1376575:                             if(!(r4 !== r0)) { _fun29999_ip = 92; continue _fun29999 }
 1376576: case 24:
 1376577:                             r6 = r2[r0];
 1376578:                             r5 = r6.endsWith;
 1376579:                             r4 = '.mp4';
 1376580:                             r4 = r5.bind(r6)(r4);
 1376581:                             if(!r4) { _fun29999_ip = 92; continue _fun29999 }
 1376582: case 46:
 1376583:                             r13 = _closure0_slot40;
 1376584:                             r11 = _closure1_slot0;
 1376585:                             r9 = r2[r0];
 1376586:                             r2 = global;
 1376587:                             r2 = r2.HermesInternal;
 1376588:                             r5 = r2.concat;
 1376589:                             r10 = '/Camera/';
 1376590:                             r12 = '/';
 1376591:                             r14 = 'file://';
 1376592:                             r2 = r15[r5](r14, r13, r12, r11, r10, r9);
 1376593:                             return r2;
 1376594: case 92:
 1376595:                             return r1;
 1376596:                         }
 1376597:                     };
 1376598:                     r6 = r10.bind(r11)(r5, r6);
 1376599:                     r10 = _closure0_slot7;
 1376600:                     r5 = r10.useVideoPlayer;
 1376601:                     r13 = r5.bind(r2)(r6);
 1376602:                     r6 = r11.useMemo;
 1376603:                     r5 = new Array(2);
 1376604:                     r5[0] = r4;
 1376605:                     r5[1] = r18;
 1376606:                     r4 = function() { // Environment: r17
 1376607:                         _fun30000: for(var _fun30000_ip = 0; ; ) switch(_fun30000_ip) {
 1376608: case 0:
 1376609:                             r10 = _closure1_slot4;
 1376610:                             r7 = null;
 1376611:                             if(!(r10 == r7)) { _fun30000_ip = 17; continue _fun30000 }
 1376612: case 13:
 1376613:                             r10 = new Array(0);
 1376614: case 17:
 1376615:                             r9 = new Array(0);
 1376616:                             r10 = r10.length;
 1376617:                             r0 = 0;
 1376618:                             r6 = r0 < r10;
 1376619:                             r4 = 1;
 1376620:                             r5 = 50;
 1376621:                             r1 = 0;
 1376622:                             if(!r6) { _fun30000_ip = 109; continue _fun30000 }
 1376623: case 46:
 1376624:                             r10 = r9.push;
 1376625:                             r10 = r10.bind(r9)(r0);
 1376626:                             r10 = _closure1_slot6;
 1376627:                             r10 = r10[r1];
 1376628:                             r3 = r1;
 1376629:                             r2 = r0;
 1376630:                             r6 = r5;
 1376631:                             if(!r10) { _fun30000_ip = 80; continue _fun30000 }
 1376632: case 76:
 1376633:                             r6 = _closure0_slot50;
 1376634: case 80:
 1376635:                             r10 = _closure1_slot4;
 1376636:                             if(!(r10 == r7)) { _fun30000_ip = 92; continue _fun30000 }
 1376637: case 88:
 1376638:                             r10 = new Array(0);
 1376639: case 92:
 1376640:                             r0 = r2 + r6;
 1376641:                             r1 = r3 + r4;
 1376642:                             r10 = r10.length;
 1376643:                             if(r1 < r10) { _fun30000_ip = 46; continue _fun30000 }
 1376644: case 109:
 1376645:                             return r9;
 1376646:                         }
 1376647:                     };
 1376648:                     r4 = r6.bind(r11)(r4, r5);
 1376649:                     _closure1_slot8 = r4;
 1376650:                     r6 = r11.useEffect;
 1376651:                     r5 = new Array(0);
 1376652:                     r4 = function() { // Environment: r17
 1376653:                         r0 = undefined;
 1376654:                         r1 = async function() { // Original name: inner, environment: r1
 1376655:                             r0 = undefined;
 1376656:                             r2 = undefined;
 1376657:                             r2 = arguments;
 1376658:                             r4 = r2;
 1376659:                             r3 = makeAsyncIterator;
 1376660:                             r2 = function* () { // Original name: ?anon_2_inner, environment: r2
 1376661:                                 r0 = 0;
 1376662:                                 var _closure2_slot2 = r0;
 1376663:                                 var _closure2_slot3 = r0;
 1376664:                                 r1 = function* () { // Original name: ?anon_2_inner, environment: r1
 1376665:                                     _fun39106: for(var _fun39106_ip = 0; ; ) switch(_fun39106_ip) {
 1376666: case 0:
 1376667:                                         r0 = _closure2_slot3;
 1376668:                                         r2 = r0;
 1376669:                                         r4 = 2;
 1376670:                                         if(!(r0 !== r4)) { _fun39106_ip = 498; continue _fun39106 }
 1376671: case 20:
 1376672:                                         r0 = arguments[1];
 1376673:                                         r3 = arguments[0];
 1376674:                                         r5 = r2;
 1376675:                                         r6 = 3;
 1376676:                                         if(!(r5 !== r6)) { _fun39106_ip = 465; continue _fun39106 }
 1376677: case 39: // try_start_0
 1376678:                                         r2 = r4;
 1376679:                                         _closure2_slot3 = r4;
 1376680:                                         r5 = _closure2_slot2;
 1376681:                                         r11 = 0;
 1376682:                                         if(!(r11 !== r5)) { _fun39106_ip = 299; continue _fun39106 }
 1376683: case 59:
 1376684:                                         r5 = 1;
 1376685:                                         if(!(r3 !== r5)) { _fun39106_ip = 290; continue _fun39106 }
 1376686: case 69:
 1376687:                                         if(!(r3 !== r4)) { _fun39106_ip = 271; continue _fun39106 }
 1376688: case 76:
 1376689:                                         r5 = _closure2_slot0;
 1376690:                                         r7 = _closure2_slot1;
 1376691:                                         _env_r5_slot0 = r0;
 1376692:                                         r9 = _env_r7_slot5;
 1376693:                                         r12 = _env_r5_slot0;
 1376694:                                         r10 = r12.filter;
 1376695:                                         r8 = undefined;
 1376696:                                         r7 = function(a0) {
 1376697:                                             r3 = a0;
 1376698:                                             r2 = r3.endsWith;
 1376699:                                             r1 = '.json';
 1376700:                                             r1 = r2.bind(r3)(r1);
 1376701:                                             r0 = !r1;
 1376702:                                             return r0;
 1376703:                                         };
 1376704:                                         r10 = r10.bind(r12)(r7);
 1376705:                                         r7 = r10.sort;
 1376706:                                         r7 = r7.bind(r10)();
 1376707:                                         r7 = r9.bind(r8)(r7);
 1376708:                                         r5 = _env_r5_slot0;
 1376709:                                         r5 = r5.length;
 1376710:                                         if(!(r5 > r11)) { _fun39106_ip = 256; continue _fun39106 }
 1376711: case 141:
 1376712:                                         r5 = _closure2_slot0;
 1376713:                                         r5 = _env_r5_slot0;
 1376714:                                         r8 = r5[r0];
 1376715:                                         r7 = r8.endsWith;
 1376716:                                         r5 = '.mp4';
 1376717:                                         r5 = r7.bind(r8)(r5);
 1376718:                                         if(!r5) { _fun39106_ip = 256; continue _fun39106 }
 1376719: case 171:
 1376720:                                         r7 = _closure2_slot0;
 1376721:                                         r5 = _closure2_slot1;
 1376722:                                         r10 = _closure1_slot48;
 1376723:                                         r9 = _env_r5_slot2;
 1376724:                                         r8 = _env_r5_slot3;
 1376725:                                         r22 = _closure1_slot40;
 1376726:                                         r20 = _env_r5_slot0;
 1376727:                                         r7 = _env_r7_slot0;
 1376728:                                         r18 = r7[r0];
 1376729:                                         r7 = global;
 1376730:                                         r7 = r7.HermesInternal;
 1376731:                                         r14 = r7.concat;
 1376732:                                         r19 = '/Camera/';
 1376733:                                         r21 = '/';
 1376734:                                         r23 = 'file://';
 1376735:                                         r20 = r24[r14](r23, r22, r21, r20, r19, r18);
 1376736:                                         r19 = _env_r5_slot1;
 1376737:                                         r23 = 0;
 1376738:                                         r22 = r9;
 1376739:                                         r21 = r8;
 1376740:                                         r5 = r24[r10](r23, r22, r21, r20, r19);
 1376741: case 256:
 1376742:                                         r2 = r6;
 1376743:                                         _closure2_slot3 = r6;
 1376744: case 263: // try_end0
 1376745:                                         r5 = {'value': undefined, 'done': true};
 1376746:                                         return r5;
 1376747: case 271: // try_start_1
 1376748:                                         r2 = r6;
 1376749:                                         _closure2_slot3 = r6;
 1376750: case 278: // try_end1
 1376751:                                         r5 = {'value': null, 'done': true};
 1376752:                                         r5[0] = r0;
 1376753:                                         return r5;
 1376754: case 290: // try_start_2
 1376755:                                         r2 = r6;
 1376756:                                         _closure2_slot3 = r6;
 1376757:                                         throw r0;
 1376758: case 299:
 1376759:                                         r5 = 1;
 1376760:                                         if(!(r3 !== r5)) { _fun39106_ip = 445; continue _fun39106 }
 1376761: case 309:
 1376762:                                         if(!(r3 !== r4)) { _fun39106_ip = 426; continue _fun39106 }
 1376763: case 313:
 1376764:                                         var _closure2_slot1 = r7;
 1376765:                                         var _closure2_slot0 = r9;
 1376766:                                         r8 = undefined;
 1376767:                                         var _closure3_slot0 = r8;
 1376768:                                         r8 = _closure1_slot12;
 1376769:                                         r8 = r8.default;
 1376770:                                         r9 = r8.fs;
 1376771:                                         r8 = r9.ls;
 1376772:                                         r22 = _closure1_slot40;
 1376773:                                         r20 = _closure1_slot0;
 1376774:                                         r7 = global;
 1376775:                                         r7 = r7.HermesInternal;
 1376776:                                         r12 = r7.concat;
 1376777:                                         r19 = '/Camera';
 1376778:                                         r21 = '/';
 1376779:                                         r23 = '';
 1376780:                                         r7 = r24[r12](r23, r22, r21, r20, r19);
 1376781:                                         r7 = r8.bind(r9)(r7);
 1376782:                                         _closure2_slot2 = r5;
 1376783:                                         r2 = r5;
 1376784:                                         _closure2_slot3 = r5;
 1376785: case 414: // try_end2
 1376786:                                         r5 = {'value': null, 'done': false};
 1376787:                                         r5[0] = r7;
 1376788:                                         return r5;
 1376789: case 426: // try_start_3
 1376790:                                         r2 = r6;
 1376791:                                         _closure2_slot3 = r6;
 1376792: case 433: // try_end3
 1376793:                                         r5 = {'value': null, 'done': true};
 1376794:                                         r5[0] = r0;
 1376795:                                         return r5;
 1376796: case 445: // try_start_4
 1376797:                                         r2 = r6;
 1376798:                                         _closure2_slot3 = r6;
 1376799:                                         throw r0;
 1376800: case 454: // try_end4 // catch_target0 // catch_target1 // catch_target2 // catch_target3 // catch_target4
 1376801:                                         CatchBlockStart(arg_register=5);
 1376802:                                         r2 = r6;
 1376803:                                         _closure2_slot3 = r6;
 1376804:                                         throw r5;
 1376805: case 465:
 1376806:                                         r5 = 1;
 1376807:                                         if(!(r3 !== r5)) { _fun39106_ip = 496; continue _fun39106 }
 1376808: case 472:
 1376809:                                         if(!(r3 !== r4)) { _fun39106_ip = 484; continue _fun39106 }
 1376810: case 476:
 1376811:                                         r3 = {'value': undefined, 'done': true};
 1376812:                                         return r3;
 1376813: case 484:
 1376814:                                         r3 = {'value': null, 'done': true};
 1376815:                                         r3[0] = r0;
 1376816:                                         return r3;
 1376817: case 496:
 1376818:                                         throw r0;
 1376819: case 498:
 1376820:                                         r0 = 3;
 1376821:                                         r2 = r0;
 1376822:                                         _closure2_slot3 = r0;
 1376823:                                         r22 = 'Generator functions may not be called on executing generators';
 1376824:                                         r0 = throwTypeError(r23);
 1376825:                                     }
 1376826:                                 };
 1376827:                                 return r1;
 1376828:                             };
 1376829:                             r1 = this;
 1376830:                             r2 = r3.bind(r0)(r2, r1, r4);
 1376831:                             return r2;
 1376832:                         };
 1376833:                         r1 = r1.bind(r0)();
 1376834:                         return r0;
 1376835:                     };
 1376836:                     r4 = r6.bind(r11)(r4, r5);
 1376837:                     r1 = null;
 1376838:                     if(!(r18 != r1)) { _fun20999_ip = 993; continue _fun20999 }
 1376839: case 357:
 1376840:                     r4 = r18.length;
 1376841:                     r0 = 0;
 1376842:                     if(!(r4 !== r0)) { _fun20999_ip = 898; continue _fun20999 }
 1376843: case 371:
 1376844:                     r6 = r18[r0];
 1376845:                     r5 = r6.endsWith;
 1376846:                     r4 = '.mp4';
 1376847:                     r4 = r5.bind(r6)(r4);
 1376848:                     r11 = _closure0_slot39;
 1376849:                     if(r4) { _fun20999_ip = 789; continue _fun20999 }
 1376850: case 400:
 1376851:                     r6 = r11.jsxs;
 1376852:                     r14 = _closure0_slot11;
 1376853:                     r5 = r14.View;
 1376854:                     r4 = {'style': null, 'children': null};
 1376855:                     r12 = {'flex': 1, 'backgroundColor': null};
 1376856:                     r20 = _closure0_slot25;
 1376857:                     r15 = r20.default;
 1376858:                     r15 = r15.white;
 1376859:                     r12[1] = r15;
 1376860:                     r28 = r12;
 1376861:                     r27 = r7;
 1376862:                     r15 = copyDataProperties(r29, r28);
 1376863:                     r4[0] = r12;
 1376864:                     r16 = r11.jsxs;
 1376865:                     r15 = r14.View;
 1376866:                     r12 = {'style': null, 'children': null};
 1376867:                     r19 = {'borderBottomColor': null, 'borderBottomWidth': 0.5, 'flexDirection': 'row', 'paddingTop': 8, 'paddingBottom': 10, 'justifyContent': 'center', 'alignItems': 'center'};
 1376868:                     r21 = r20.default;
 1376869:                     r21 = r21.grey5;
 1376870:                     r19[0] = r21;
 1376871:                     r12[0] = r19;
 1376872:                     r22 = r11.jsx;
 1376873:                     r19 = _closure0_slot3;
 1376874:                     r21 = r19.default;
 1376875:                     r19 = {'name': 'information-circle-outline', 'size': 26, 'style': null};
 1376876:                     r23 = {'marginTop': 2, 'color': null, 'paddingRight': 5};
 1376877:                     r24 = r20.default;
 1376878:                     r24 = r24.grey3;
 1376879:                     r23[1] = r24;
 1376880:                     r19[2] = r23;
 1376881:                     r21 = r22.bind(r2)(r21, r19);
 1376882:                     r19 = new Array(2);
 1376883:                     r19[0] = r21;
 1376884:                     r23 = r11.jsx;
 1376885:                     r22 = r14.Text;
 1376886:                     r21 = {'style': null, 'children': null};
 1376887:                     r24 = {'fontSize': 16, 'color': null, 'fontFamily': null, 'textAlign': 'center'};
 1376888:                     r25 = r20.default;
 1376889:                     r25 = r25.grey3;
 1376890:                     r24[1] = r25;
 1376891:                     r25 = r20.default;
 1376892:                     r25 = r25.boldFont;
 1376893:                     r24[2] = r25;
 1376894:                     r21[0] = r24;
 1376895:                     r24 = _closure0_slot23;
 1376896:                     r26 = r24.i18n;
 1376897:                     r25 = r26.t;
 1376898:                     r24 = 'plotsScreen.tapToExpand';
 1376899:                     r24 = r25.bind(r26)(r24);
 1376900:                     r21[1] = r24;
 1376901:                     r21 = r23.bind(r2)(r22, r21);
 1376902:                     r19[1] = r21;
 1376903:                     r12[1] = r19;
 1376904:                     r15 = r16.bind(r2)(r15, r12);
 1376905:                     r12 = new Array(2);
 1376906:                     r12[0] = r15;
 1376907:                     r16 = r11.jsx;
 1376908:                     r15 = r14.FlatList;
 1376909:                     r14 = {'automaticallyAdjustsScrollIndicatorInsets': false, 'style': null, 'data': null, 'keyExtractor': null, 'getItemLayout': null, 'renderItem': null, 'ListFooterComponent': null};
 1376910:                     r19 = {'backgroundColor': null};
 1376911:                     r20 = r20.default;
 1376912:                     r20 = r20.white;
 1376913:                     r19[0] = r20;
 1376914:                     r14[1] = r19;
 1376915:                     r14[2] = r18;
 1376916:                     r18 = function(a0) { // Original name: keyExtractor
 1376917:                         r0 = a0;
 1376918:                         return r0;
 1376919:                     };
 1376920:                     r14[3] = r18;
 1376921:                     r18 = function(a0, a1) { // Original name: getItemLayout, environment: r17
 1376922:                         _fun30003: for(var _fun30003_ip = 0; ; ) switch(_fun30003_ip) {
 1376923: case 0:
 1376924:                             r3 = a1;
 1376925:                             r2 = _closure1_slot6;
 1376926:                             r2 = r2[r3];
 1376927:                             r0 = 50;
 1376928:                             if(!r2) { _fun30003_ip = 27; continue _fun30003 }
 1376929: case 20:
 1376930:                             r0 = _closure0_slot50;
 1376931: case 27:
 1376932:                             r2 = {'length': null, 'offset': null, 'index': null};
 1376933:                             r2[0] = r0;
 1376934:                             r4 = _closure1_slot8;
 1376935:                             r4 = r4[r3];
 1376936:                             r2[1] = r4;
 1376937:                             r2[2] = r3;
 1376938:                             return r2;
 1376939:                         }
 1376940:                     };
 1376941:                     r14[4] = r18;
 1376942:                     r18 = function(a0) { // Original name: renderItem, environment: r17
 1376943:                         r1 = a0;
 1376944:                         r6 = r1.item;
 1376945:                         r4 = r1.index;
 1376946:                         r2 = _closure0_slot39;
 1376947:                         r3 = r2.jsx;
 1376948:                         r2 = _closure0_slot52;
 1376949:                         r1 = {'setLargeView': null, 'largeView': null, 'item': null, 'path': null, 'index': null};
~~~

## Static advanced-settings route entry proof

**Entry route is STATIC CLOSED.** ExportScreen passes a screen prop into its shared AggregationOptions component. That component captures navigation and screen; its onPress handler invokes navigation.navigate(screen). The exact route supplied is Aggregation Settings for Combined CSV and Parquet Settings for Parquet in Zip File.

### Shared component — AggregationOptions, source line 1374464

~~~text
 1374461:                 }
 1374462:             };
 1374463:             var _closure0_slot18 = r5;
 1374464:             r5 = function(a0) { // Original name: AggregationOptions, environment: r3
 1374465:                 r1 = a0;
 1374466:                 r16 = r1.aggregateOptions;
 1374467:                 var _closure1_slot0 = r16;
 1374468:                 r2 = r1.navigation;
 1374469:                 var _closure1_slot1 = r2;
 1374470:                 r1 = r1.screen;
 1374471:                 var _closure1_slot2 = r1;
 1374472:                 r11 = _closure0_slot15;
 1374473:                 r3 = r11.jsx;
 1374474:                 r8 = _closure0_slot4;
 1374475:                 r2 = r8.TouchableOpacity;
 1374476:                 r1 = {'style': null, 'onPress': null, 'children': null};
 1374477:                 r4 = {'marginTop': 5};
 1374478:                 r1[0] = r4;
 1374479:                 r4 = function() { // Original name: onPress, environment: r12
 1374480:                     r3 = _closure1_slot1;
 1374481:                     r2 = r3.navigate;
 1374482:                     r1 = _closure1_slot2;
 1374483:                     r1 = r2.bind(r3)(r1);
 1374484:                     r0 = undefined;
 1374485:                     return r0;
 1374486:                 };
 1374487:                 r1[1] = r4;
 1374488:                 r6 = r11.jsxs;
 1374489:                 r5 = r8.View;
 1374490:                 r4 = {'style': null, 'children': null};
 1374491:                 r7 = {'flexDirection': 'row', 'alignItems': 'center'};
 1374492:                 r4[0] = r7;
 1374493:                 r10 = r11.jsx;
 1374494:                 r9 = r8.View;
 1374495:                 r7 = {'style': null, 'children': null};
 1374496:                 r13 = {'flex': 1};
 1374497:                 r7[0] = r13;
~~~

### Shared component press handler — source line 1374479

~~~text
 1374477:                 r4 = {'marginTop': 5};
 1374478:                 r1[0] = r4;
 1374479:                 r4 = function() { // Original name: onPress, environment: r12
 1374480:                     r3 = _closure1_slot1;
 1374481:                     r2 = r3.navigate;
 1374482:                     r1 = _closure1_slot2;
 1374483:                     r1 = r2.bind(r3)(r1);
 1374484:                     r0 = undefined;
 1374485:                     return r0;
 1374486:                 };
 1374487:                 r1[1] = r4;
 1374488:                 r6 = r11.jsxs;
 1374489:                 r5 = r8.View;
 1374490:                 r4 = {'style': null, 'children': null};
 1374491:                 r7 = {'flexDirection': 'row', 'alignItems': 'center'};
 1374492:                 r4[0] = r7;
 1374493:                 r10 = r11.jsx;
~~~

### ExportScreen supplies 'Aggregation Settings' for 'Combined CSV' — source line 1375791

~~~text
 1375786:                     r9[1] = r14;
 1375787:                     r17 = r11.renderIf;
 1375788:                     r19 = r12.title;
 1375789:                     r18 = r10.jsx;
 1375790:                     r14 = _closure0_slot20;
 1375791:                     r13 = {'aggregateOptions': null, 'navigation': null, 'screen': 'Aggregation Settings'};
 1375792:                     r13[0] = r20;
 1375793:                     r13[1] = r15;
 1375794:                     r13 = r18.bind(r0)(r14, r13);
 1375795:                     r18 = 'Combined CSV';
 1375796:                     r1 = r19 === r18;
 1375797:                     r13 = r17.bind(r0)(r1, r13);
 1375798:                     r9[2] = r13;
 1375799:                     r11 = r11.renderIf;
 1375800:                     r13 = r12.title;
 1375801:                     r12 = r10.jsx;
 1375802:                     r10 = {'aggregateOptions': null, 'navigation': null, 'screen': 'Parquet Settings'};
 1375803:                     r10[0] = r16;
 1375804:                     r10[1] = r15;
 1375805:                     r10 = r12.bind(r0)(r14, r10);
~~~

### ExportScreen supplies 'Parquet Settings' for 'Parquet in Zip File' — source line 1375802

~~~text
 1375797:                     r13 = r17.bind(r0)(r1, r13);
 1375798:                     r9[2] = r13;
 1375799:                     r11 = r11.renderIf;
 1375800:                     r13 = r12.title;
 1375801:                     r12 = r10.jsx;
 1375802:                     r10 = {'aggregateOptions': null, 'navigation': null, 'screen': 'Parquet Settings'};
 1375803:                     r10[0] = r16;
 1375804:                     r10[1] = r15;
 1375805:                     r10 = r12.bind(r0)(r14, r10);
 1375806:                     r12 = 'Parquet in Zip File';
 1375807:                     r1 = r13 === r12;
 1375808:                     r10 = r11.bind(r0)(r1, r10);
 1375809:                     r9[3] = r10;
 1375810:                     r6[1] = r9;
 1375811:                     r6 = r8.bind(r0)(r7, r6);
 1375812:                     r5[1] = r6;
 1375813:                     r2[1] = r5;
 1375814:                     r2 = r4.bind(r0)(r3, r2);
 1375815:                     return r2;
 1375816:                 }
~~~

### Return-action boundary

The app-side entry call is now proven. The shared AggregationOptions handler only calls navigation.navigate(screen); it contains no back/return dispatch. The two child screens' beforeRemove handlers distinguish RESET from all non-RESET actions and schedule the latter's draft save after 1 ms. The precise action emitted by a header-back press, Android system back, or interactive gesture is produced by the navigation runtime/platform path and is not specified by this ExportScreen caller. Keep the exact return-action value and resulting save behavior RUNTIME OPEN; do not assume POP, GO_BACK, REMOVE or RESET from the existence of a back button.

## Global route and option-name census

### AggregationSettings

Occurrences: 15

#### Source line 222101 — options (line 222096)

~~~text
  222096:                     r21 = function() { // Original name: options, environment: r18
  222097:                         r0 = {'title': null};
  222098:                         r1 = _closure0_slot75;
  222099:                         r3 = r1.i18n;
  222100:                         r2 = r3.t;
  222101:                         r1 = 'screenTitle.aggregationSettings';
  222102:                         r1 = r2.bind(r3)(r1);
  222103:                         r0[0] = r1;
  222104:                         return r0;
  222105:                     };
  222106:                     r17[2] = r21;
  222107:                     r17 = r20.bind(r0)(r19, r17);
  222108:                     r14[19] = r17;
  222109:                     r20 = r16.jsx;
~~~

#### Source line 565292 — get (line 565207)

~~~text
  565287:     r8 = r0.__d;
  565288:     r7 = 1550;
  565289:     r6 = new Array(0);
  565290:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
  565291:         r2 = {'screenTitle': null, 'quickActions': null, 'common': null, 'license': null, 'validation': null, 'api': null, 'stories': null, 'addStory': null, 'storyTemplate': null, 'storyWizard': null, 'createStory': null, 'cloudUpload': null, 'appIconScreen': null, 'storyDetails': null, 'recordings': null, 'about': null, 'sensorSettings': null, 'plotsScreen': null, 'logger': null, 'settings': null, 'settingsSections': null, 'exportFormats': null, 'detailsScreen': null, 'addStudy': null, 'joinStudy': null, 'sandbox': null, 'citations': null, 'studyDetail': null, 'exportScreen': null, 'tagsScreen': null, 'studiesScreen': null, 'sensors': null, 'stateAlerts': null, 'deepLinks': null, 'cloudScreen': null, 'backupsScreen': null, 'healthCheck': null, 'skills': null, 'fileServer': null, 'liveActivity': null, 'stream': null, 'emojiPicker': null};
  565292:         r1 = {'logger': 'Logger', 'recordings': 'Recordings', 'studies': 'Studies', 'stories': 'Stories', 'about': 'About', 'settings': 'Settings', 'viewSensor': 'View Sensor', 'details': 'Details', 'settingsPreview': 'Settings Preview', 'questionnaire': 'Questionnaire', 'whatsNew': "What's New", 'healthCheck': 'Health Check', 'plot': 'Plot', 'tags': 'Tags', 'subscribe': 'Subscribe', 'appIcon': 'App Icon', 'export': 'Export', 'addStudy': 'Add Study', 'studyDetail': 'Study Detail', 'aggregationSettings': 'Aggregation Settings', 'parquetSettings': 'Parquet Settings', 'joinStudy': 'Join Study', 'allSettings': 'All Settings', 'mapSelector': 'Map Selector', 'console': 'Console', 'cloud': 'Cloud', 'cloudRecording': 'Cloud Recording', 'cloudRecordingUpload': 'Cloud Recording Upload', 'storyDetails': 'Story Details', 'addStory': 'Add Story', 'createStory': 'Create Story', 'storyTemplate': 'Story Template', 'storyTemplateDetails': 'Story Template Details', 'storyWizard': 'Story Wizard', 'infoEditor': 'Info Editor', 'update': 'Update', 'createStudy': 'Create Study', 'rulesEditor': 'Rules Editor', 'rulesGallery': 'Rules Gallery', 'rulesHelp': 'Rules Help', 'rulesSettings': 'Rules Settings', 'ruleTrigger': 'Rule Trigger', 'notificationEditor': 'Notification Editor', 'fileServer': 'File Server', 'skills': 'AI & MCP', 'citations': 'Citations'};
  565293:         r2[0] = r1;
  565294:         r1 = {'toggleRecording': 'Toggle Recording', 'toggleRecordingSubtitle': 'Start or End Recording', 'joinStudy': 'Join Study', 'joinStudySubtitle': 'With Code or QR Code', 'dontDeleteMe': "Wait! Don't Delete Me!", 'problemsHelp': 'Problems? We Can Help!', 'hereToHelp': "We're Here to Help"};
  565295:         r2[1] = r1;
  565296:         r1 = {'saveAsImage': 'Save as Image', 'cancel': 'Cancel', 'ok': 'OK', 'delete': 'Delete', 'done': 'Done', 'tags': 'Tags', 'export': 'Export', 'select': 'Select', 'selectAll': 'All', 'add': 'Add', 'later': 'Later', 'continue': 'Continue', 'continueToApp': 'Continue to App', 'openSettings': 'Open Settings', 'upgrade': 'Upgrade', 'error': 'Error', 'success': 'Success', 'discard': 'Discard', 'upload': 'Upload'};
  565297:         r2[2] = r1;
  565298:         r1 = {'activated': 'License Activated', 'activatedMessage': 'Your license has been activated'};
  565299:         r2[3] = r1;
  565300:         r1 = {'requiredField': 'This field is required and cannot be empty.'};
~~~

#### Source line 565575 — no nearby function marker

~~~text
  565570:     r8 = r0.__d;
  565571:     r7 = 1551;
  565572:     r6 = new Array(0);
  565573:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
  565574:         r2 = {'screenTitle': null, 'quickActions': null, 'common': null, 'license': null, 'validation': null, 'api': null, 'stories': null, 'addStory': null, 'storyTemplate': null, 'storyWizard': null, 'createStory': null, 'cloudUpload': null, 'appIconScreen': null, 'storyDetails': null, 'recordings': null, 'about': null, 'sensorSettings': null, 'logger': null, 'settings': null, 'settingsSections': null, 'exportFormats': null, 'detailsScreen': null, 'addStudy': null, 'joinStudy': null, 'sandbox': null, 'citations': null, 'studyDetail': null, 'exportScreen': null, 'tagsScreen': null, 'studiesScreen': null, 'sensors': null, 'stateAlerts': null, 'plotsScreen': null, 'deepLinks': null, 'cloudScreen': null, 'backupsScreen': null, 'healthCheck': null, 'skills': null, 'fileServer': null, 'liveActivity': null, 'stream': null, 'emojiPicker': null};
  565575:         r1 = {'logger': 'Registrador', 'recordings': 'Registros', 'studies': 'Estudios', 'stories': 'Historias', 'about': 'Acerca de', 'settings': 'Ajustes', 'viewSensor': 'Ver Sensor', 'details': 'Detalles', 'settingsPreview': 'Vista de Ajustes', 'questionnaire': 'Cuestionario', 'whatsNew': 'Novedades', 'plot': 'Gráfico', 'tags': 'Etiquetas', 'subscribe': 'Suscribirse', 'appIcon': 'Icono de App', 'export': 'Exportar', 'addStudy': 'Agregar Estudio', 'studyDetail': 'Detalle del Estudio', 'aggregationSettings': 'Configuración de Agregación', 'parquetSettings': 'Configuración de Parquet', 'joinStudy': 'Unirse a Estudio', 'allSettings': 'Todos los Ajustes', 'mapSelector': 'Selector de Mapa', 'console': 'Consola', 'cloud': 'Nube', 'cloudRecording': 'Grabación en la nube', 'cloudRecordingUpload': 'Subida a Nube', 'storyDetails': 'Detalles de Historia', 'addStory': 'Agregar Historia', 'createStory': 'Crear Historia', 'storyTemplate': 'Plantilla de Historia', 'storyTemplateDetails': 'Detalles de Plantilla', 'storyWizard': 'Asistente de Historia', 'infoEditor': 'Editor de Información', 'update': 'Actualizar', 'createStudy': 'Crear estudio', 'rulesEditor': 'Editor de reglas', 'rulesGallery': 'Galería de reglas', 'rulesHelp': 'Ayuda de reglas', 'rulesSettings': 'Configuración de reglas', 'ruleTrigger': 'Disparador de regla', 'notificationEditor': 'Editor de notificaciones', 'healthCheck': 'Chequeo de salud', 'fileServer': 'Servidor de Archivos', 'skills': 'IA y MCP', 'citations': 'Citas'};
  565576:         r2[0] = r1;
  565577:         r1 = {'toggleRecording': 'Alternar Grabación', 'toggleRecordingSubtitle': 'Iniciar o Finalizar', 'joinStudy': 'Unirse a Estudio', 'joinStudySubtitle': 'Con Código o QR', 'dontDeleteMe': '¡Espera! ¡No me borres!', 'problemsHelp': '¿Problemas? ¡Ayudamos!', 'hereToHelp': 'Estamos para Ayudar'};
  565578:         r2[1] = r1;
  565579:         r1 = {'saveAsImage': 'Guardar como imagen', 'cancel': 'Cancelar', 'ok': 'OK', 'delete': 'Eliminar', 'done': 'Hecho', 'tags': 'Etiquetas', 'export': 'Exportar', 'select': 'Seleccionar', 'selectAll': 'Todo', 'add': 'Agregar', 'later': 'Más tarde', 'continue': 'Continuar', 'continueToApp': 'Continuar a la app', 'openSettings': 'Abrir Ajustes', 'upgrade': 'Actualizar', 'error': 'Error', 'discard': 'Descartar', 'upload': 'Subir', 'success': 'Éxito'};
  565580:         r2[2] = r1;
  565581:         r1 = {'activated': 'Licencia activada', 'activatedMessage': 'Tu licencia ha sido activada'};
  565582:         r2[3] = r1;
  565583:         r1 = {'requiredField': 'Este campo es obligatorio y no puede estar vacío.'};
~~~

#### Source line 565858 — no nearby function marker

~~~text
  565853:     r8 = r0.__d;
  565854:     r7 = 1552;
  565855:     r6 = new Array(0);
  565856:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
  565857:         r2 = {'screenTitle': null, 'quickActions': null, 'common': null, 'license': null, 'validation': null, 'api': null, 'stories': null, 'addStory': null, 'storyTemplate': null, 'storyWizard': null, 'createStory': null, 'cloudUpload': null, 'appIconScreen': null, 'storyDetails': null, 'recordings': null, 'about': null, 'sensorSettings': null, 'plotsScreen': null, 'logger': null, 'settings': null, 'settingsSections': null, 'exportFormats': null, 'detailsScreen': null, 'addStudy': null, 'joinStudy': null, 'sandbox': null, 'citations': null, 'studyDetail': null, 'exportScreen': null, 'tagsScreen': null, 'studiesScreen': null, 'sensors': null, 'stateAlerts': null, 'deepLinks': null, 'cloudScreen': null, 'backupsScreen': null, 'healthCheck': null, 'skills': null, 'fileServer': null, 'liveActivity': null, 'stream': null, 'emojiPicker': null};
  565858:         r1 = {'logger': '记录器', 'recordings': '数据记录', 'studies': '研究', 'stories': '故事', 'about': '关于', 'settings': '设置', 'viewSensor': '查看传感器', 'details': '详情', 'settingsPreview': '设置预览', 'questionnaire': '问卷', 'whatsNew': '新功能', 'plot': '图表', 'tags': '标签', 'subscribe': '订阅', 'appIcon': '应用图标', 'export': '导出', 'addStudy': '添加研究', 'studyDetail': '研究详情', 'aggregationSettings': '聚合设置', 'parquetSettings': 'Parquet设置', 'joinStudy': '加入研究', 'allSettings': '所有设置', 'mapSelector': '地图选择器', 'console': '控制台', 'cloud': '云', 'cloudRecording': '云端记录', 'cloudRecordingUpload': '上传到云', 'storyDetails': '故事详情', 'addStory': '添加故事', 'createStory': '创建故事', 'storyTemplate': '故事模板', 'storyTemplateDetails': '模板详情', 'storyWizard': '故事向导', 'infoEditor': '信息编辑器', 'update': '更新', 'createStudy': '创建研究', 'rulesEditor': '规则编辑器', 'rulesGallery': '规则库', 'rulesHelp': '规则帮助', 'rulesSettings': '规则设置', 'ruleTrigger': '规则触发器', 'notificationEditor': '通知编辑器', 'healthCheck': '健康检查', 'fileServer': '文件服务器', 'skills': 'AI 与 MCP', 'citations': '引用'};
  565859:         r2[0] = r1;
  565860:         r1 = {'toggleRecording': '切换记录', 'toggleRecordingSubtitle': '开始或结束记录', 'joinStudy': '加入研究', 'joinStudySubtitle': '使用代码或二维码', 'dontDeleteMe': '等等！别删我！', 'problemsHelp': '有问题？我们能帮忙！', 'hereToHelp': '我们随时提供帮助'};
  565861:         r2[1] = r1;
  565862:         r1 = {'saveAsImage': '保存为图片', 'cancel': '取消', 'ok': '确定', 'delete': '删除', 'done': '完成', 'tags': '标签', 'export': '导出', 'select': '选择', 'selectAll': '全选', 'add': '添加', 'later': '稍后', 'continue': '继续', 'continueToApp': '继续前往 App', 'openSettings': '打开设置', 'upgrade': '升级', 'error': '错误', 'discard': '放弃', 'upload': '上传', 'success': '成功'};
  565863:         r2[2] = r1;
  565864:         r1 = {'activated': '许可证已激活', 'activatedMessage': '您的许可证已激活'};
  565865:         r2[3] = r1;
  565866:         r1 = {'requiredField': '此字段为必填项，不能为空。'};
~~~

#### Source line 566141 — no nearby function marker

~~~text
  566136:     r8 = r0.__d;
  566137:     r7 = 1553;
  566138:     r6 = new Array(0);
  566139:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
  566140:         r2 = {'screenTitle': null, 'quickActions': null, 'common': null, 'license': null, 'validation': null, 'api': null, 'stories': null, 'addStory': null, 'storyTemplate': null, 'storyWizard': null, 'createStory': null, 'cloudUpload': null, 'appIconScreen': null, 'storyDetails': null, 'recordings': null, 'about': null, 'sensorSettings': null, 'plotsScreen': null, 'logger': null, 'settings': null, 'settingsSections': null, 'exportFormats': null, 'detailsScreen': null, 'addStudy': null, 'joinStudy': null, 'sandbox': null, 'citations': null, 'studyDetail': null, 'exportScreen': null, 'tagsScreen': null, 'studiesScreen': null, 'sensors': null, 'stateAlerts': null, 'deepLinks': null, 'cloudScreen': null, 'backupsScreen': null, 'healthCheck': null, 'skills': null, 'fileServer': null, 'liveActivity': null, 'stream': null, 'emojiPicker': null};
  566141:         r1 = {'logger': '記錄器', 'recordings': '數據記錄', 'studies': '研究', 'stories': '故事', 'about': '關於', 'settings': '設定', 'viewSensor': '查看感測器', 'details': '詳情', 'settingsPreview': '設定預覽', 'questionnaire': '問卷', 'whatsNew': '新功能', 'plot': '圖表', 'tags': '標籤', 'subscribe': '訂閱', 'appIcon': '應用圖標', 'export': '匯出', 'addStudy': '新增研究', 'studyDetail': '研究詳情', 'aggregationSettings': '設定彙整', 'parquetSettings': 'Parquet設定', 'joinStudy': '加入研究', 'allSettings': '所有設定', 'mapSelector': '選擇地圖', 'console': '主控台', 'cloud': '雲端', 'cloudRecording': '雲端記錄', 'cloudRecordingUpload': '上傳雲端', 'storyDetails': '故事詳情', 'addStory': '新增故事', 'createStory': '建立故事', 'storyTemplate': '故事範本', 'storyTemplateDetails': '範本詳情', 'storyWizard': '故事嚮導', 'infoEditor': '編輯資訊', 'update': '更新', 'createStudy': '建立研究', 'rulesEditor': '編輯規則', 'rulesGallery': '規則庫', 'rulesHelp': '有關規則的幫助', 'rulesSettings': '設定規則', 'ruleTrigger': '規則觸發器', 'notificationEditor': '通知編輯器', 'healthCheck': '健康檢查', 'fileServer': '檔案伺服器', 'skills': 'AI 與 MCP', 'citations': '引用'};
  566142:         r2[0] = r1;
  566143:         r1 = {'toggleRecording': '切換記錄', 'toggleRecordingSubtitle': '開始或結束記錄', 'joinStudy': '加入研究', 'joinStudySubtitle': '使用代碼或二維碼', 'dontDeleteMe': '等等！別刪我！', 'problemsHelp': '有問題？我們能幫忙！', 'hereToHelp': '我們隨時提供幫助'};
  566144:         r2[1] = r1;
  566145:         r1 = {'saveAsImage': '儲存為圖片', 'cancel': '取消', 'ok': '確定', 'delete': '刪除', 'done': '完成', 'tags': '標籤', 'export': '匯出', 'select': '選擇', 'selectAll': '全選', 'add': '新增', 'later': '稍後', 'continue': '繼續', 'continueToApp': '繼續前往 App', 'openSettings': '打開設定', 'upgrade': '升級', 'error': '錯誤', 'discard': '放棄', 'upload': '上傳', 'success': '成功'};
  566146:         r2[2] = r1;
  566147:         r1 = {'activated': '許可證已啟動', 'activatedMessage': '您的許可證已啟動'};
  566148:         r2[3] = r1;
  566149:         r1 = {'requiredField': '此欄必需填寫，不能留空'};
~~~

#### Source line 566424 — no nearby function marker

~~~text
  566419:     r8 = r0.__d;
  566420:     r7 = 1554;
  566421:     r6 = new Array(0);
  566422:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
  566423:         r2 = {'screenTitle': null, 'quickActions': null, 'common': null, 'license': null, 'validation': null, 'api': null, 'stories': null, 'addStory': null, 'storyTemplate': null, 'storyWizard': null, 'createStory': null, 'cloudUpload': null, 'appIconScreen': null, 'storyDetails': null, 'recordings': null, 'about': null, 'sensorSettings': null, 'plotsScreen': null, 'logger': null, 'settings': null, 'settingsSections': null, 'exportFormats': null, 'detailsScreen': null, 'addStudy': null, 'joinStudy': null, 'sandbox': null, 'citations': null, 'studyDetail': null, 'exportScreen': null, 'tagsScreen': null, 'studiesScreen': null, 'sensors': null, 'stateAlerts': null, 'deepLinks': null, 'cloudScreen': null, 'backupsScreen': null, 'healthCheck': null, 'skills': null, 'fileServer': null, 'liveActivity': null, 'stream': null, 'emojiPicker': null};
  566424:         r1 = {'logger': 'ロガー', 'recordings': '記録', 'studies': '研究', 'stories': 'ストーリー', 'about': 'について', 'settings': '設定', 'viewSensor': 'センサー表示', 'details': '詳細', 'settingsPreview': '設定プレビュー', 'questionnaire': 'アンケート', 'whatsNew': '新機能', 'plot': 'グラフ', 'tags': 'タグ', 'subscribe': '購読', 'appIcon': 'アプリアイコン', 'export': 'エクスポート', 'addStudy': '研究を追加', 'studyDetail': '研究の詳細', 'aggregationSettings': '集約設定', 'parquetSettings': 'Parquet設定', 'joinStudy': '研究に参加', 'allSettings': 'すべての設定', 'mapSelector': 'マップセレクター', 'console': 'コンソール', 'cloud': 'クラウド', 'cloudRecording': 'クラウド記録', 'cloudRecordingUpload': 'クラウドアップロード', 'storyDetails': 'ストーリーの詳細', 'addStory': 'ストーリーを追加', 'createStory': 'ストーリーを作成', 'storyTemplate': 'ストーリーテンプレート', 'storyTemplateDetails': 'テンプレートの詳細', 'storyWizard': 'ストーリーウィザード', 'infoEditor': '情報エディタ', 'update': '更新', 'createStudy': '研究を作成', 'rulesEditor': 'ルールエディタ', 'rulesGallery': 'ルールギャラリー', 'rulesHelp': 'ルールヘルプ', 'rulesSettings': 'ルール設定', 'ruleTrigger': 'ルールトリガー', 'notificationEditor': '通知エディター', 'healthCheck': 'ヘルスチェック', 'fileServer': 'ファイルサーバー', 'skills': 'AI・MCP', 'citations': '引用'};
  566425:         r2[0] = r1;
  566426:         r1 = {'toggleRecording': '記録切替', 'toggleRecordingSubtitle': '記録開始または終了', 'joinStudy': '研究に参加', 'joinStudySubtitle': 'コードまたはQRコード', 'dontDeleteMe': '削除しないで！', 'problemsHelp': '問題がありますか？', 'hereToHelp': 'サポートします'};
  566427:         r2[1] = r1;
  566428:         r1 = {'saveAsImage': '画像として保存', 'cancel': 'キャンセル', 'ok': 'OK', 'delete': '削除', 'done': '完了', 'tags': 'タグ', 'export': 'エクスポート', 'select': '選択', 'selectAll': 'すべて選択', 'add': '追加', 'later': '後で', 'continue': '続ける', 'continueToApp': 'アプリへ進む', 'openSettings': '設定を開く', 'upgrade': 'アップグレード', 'error': 'エラー', 'discard': '破棄', 'upload': 'アップロード', 'success': '成功'};
  566429:         r2[2] = r1;
  566430:         r1 = {'activated': 'ライセンス認証完了', 'activatedMessage': 'ライセンスが認証されました'};
  566431:         r2[3] = r1;
  566432:         r1 = {'requiredField': 'このフィールドは必須です。'};
~~~

#### Source line 566707 — no nearby function marker

~~~text
  566702:     r8 = r0.__d;
  566703:     r7 = 1555;
  566704:     r6 = new Array(0);
  566705:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
  566706:         r2 = {'screenTitle': null, 'quickActions': null, 'common': null, 'license': null, 'validation': null, 'api': null, 'stories': null, 'addStory': null, 'storyTemplate': null, 'storyWizard': null, 'createStory': null, 'cloudUpload': null, 'appIconScreen': null, 'storyDetails': null, 'recordings': null, 'about': null, 'sensorSettings': null, 'logger': null, 'settings': null, 'settingsSections': null, 'exportFormats': null, 'detailsScreen': null, 'addStudy': null, 'joinStudy': null, 'sandbox': null, 'citations': null, 'studyDetail': null, 'exportScreen': null, 'tagsScreen': null, 'studiesScreen': null, 'sensors': null, 'stateAlerts': null, 'plotsScreen': null, 'deepLinks': null, 'cloudScreen': null, 'backupsScreen': null, 'healthCheck': null, 'skills': null, 'fileServer': null, 'liveActivity': null, 'stream': null, 'emojiPicker': null};
  566707:         r1 = {'logger': 'Logger', 'recordings': 'Aufnahmen', 'studies': 'Studien', 'stories': 'Geschichten', 'about': 'Über', 'settings': 'Einstellungen', 'viewSensor': 'Sensor anzeigen', 'details': 'Details', 'settingsPreview': 'Einstellungsvorschau', 'questionnaire': 'Fragebogen', 'whatsNew': 'Neuigkeiten', 'plot': 'Diagramm', 'tags': 'Tags', 'subscribe': 'Abonnieren', 'appIcon': 'App-Symbol', 'export': 'Export', 'addStudy': 'Studie hinzufügen', 'studyDetail': 'Studiendetails', 'aggregationSettings': 'Aggregationseinstellungen', 'parquetSettings': 'Parquet-Einstellungen', 'joinStudy': 'Studie beitreten', 'allSettings': 'Alle Einstellungen', 'mapSelector': 'Kartenauswahl', 'console': 'Konsole', 'cloud': 'Cloud', 'cloudRecording': 'Cloud-Aufnahme', 'cloudRecordingUpload': 'Cloud-Upload', 'storyDetails': 'Story-Details', 'addStory': 'Story hinzufügen', 'createStory': 'Story erstellen', 'storyTemplate': 'Story-Vorlage', 'storyTemplateDetails': 'Vorlagendetails', 'storyWizard': 'Story-Assistent', 'infoEditor': 'Info-Editor', 'update': 'Aktualisieren', 'createStudy': 'Studie erstellen', 'rulesEditor': 'Regeleditor', 'rulesGallery': 'Regelgalerie', 'rulesHelp': 'Regelhilfe', 'rulesSettings': 'Regeleinstellungen', 'ruleTrigger': 'Regelauslöser', 'notificationEditor': 'Benachrichtigungseditor', 'healthCheck': 'Gesundheitscheck', 'fileServer': 'Dateiserver', 'skills': 'KI & MCP', 'citations': 'Zitationen'};
  566708:         r2[0] = r1;
  566709:         r1 = {'toggleRecording': 'Aufnahme umschalten', 'toggleRecordingSubtitle': 'Aufnahme starten oder beenden', 'joinStudy': 'Studie beitreten', 'joinStudySubtitle': 'Mit Code oder QR-Code', 'dontDeleteMe': 'Warte! Lösche mich nicht!', 'problemsHelp': 'Probleme? Wir können helfen!', 'hereToHelp': 'Wir sind für Sie da'};
  566710:         r2[1] = r1;
  566711:         r1 = {'saveAsImage': 'Als Bild speichern', 'cancel': 'Abbrechen', 'ok': 'OK', 'delete': 'Löschen', 'done': 'Fertig', 'tags': 'Tags', 'export': 'Export', 'select': 'Auswählen', 'selectAll': 'Alle', 'add': 'Hinzufügen', 'later': 'Später', 'continue': 'Fortfahren', 'continueToApp': 'Weiter zur App', 'openSettings': 'Einstellungen öffnen', 'upgrade': 'Upgrade', 'error': 'Fehler', 'discard': 'Verwerfen', 'upload': 'Hochladen', 'success': 'Erfolg'};
  566712:         r2[2] = r1;
  566713:         r1 = {'activated': 'Lizenz aktiviert', 'activatedMessage': 'Ihre Lizenz wurde aktiviert'};
  566714:         r2[3] = r1;
  566715:         r1 = {'requiredField': 'Dieses Feld ist erforderlich und darf nicht leer sein.'};
~~~

#### Source line 566990 — no nearby function marker

~~~text
  566985:     r8 = r0.__d;
  566986:     r7 = 1556;
  566987:     r6 = new Array(0);
  566988:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
  566989:         r2 = {'screenTitle': null, 'quickActions': null, 'common': null, 'license': null, 'validation': null, 'api': null, 'stories': null, 'addStory': null, 'storyTemplate': null, 'storyWizard': null, 'createStory': null, 'cloudUpload': null, 'appIconScreen': null, 'storyDetails': null, 'recordings': null, 'about': null, 'sensorSettings': null, 'logger': null, 'settings': null, 'settingsSections': null, 'exportFormats': null, 'detailsScreen': null, 'addStudy': null, 'joinStudy': null, 'sandbox': null, 'citations': null, 'studyDetail': null, 'exportScreen': null, 'tagsScreen': null, 'studiesScreen': null, 'sensors': null, 'stateAlerts': null, 'plotsScreen': null, 'deepLinks': null, 'cloudScreen': null, 'backupsScreen': null, 'healthCheck': null, 'skills': null, 'fileServer': null, 'liveActivity': null, 'stream': null, 'emojiPicker': null};
  566990:         r1 = {'logger': 'Enregistreur', 'recordings': 'Captures', 'studies': 'Études', 'stories': 'Histoires', 'about': 'À propos', 'settings': 'Paramètres', 'viewSensor': 'Voir le capteur', 'details': 'Détails', 'settingsPreview': 'Aperçu des paramètres', 'questionnaire': 'Questionnaire', 'whatsNew': 'Nouveautés', 'plot': 'Graphique', 'tags': 'Tags', 'subscribe': "S'abonner", 'appIcon': "Icône de l'application", 'export': 'Exporter', 'addStudy': 'Ajouter une étude', 'studyDetail': "Détails de l'étude", 'aggregationSettings': "Paramètres d'agrégation", 'parquetSettings': 'Paramètres Parquet', 'joinStudy': 'Rejoindre une étude', 'allSettings': 'Tous les paramètres', 'mapSelector': 'Sélecteur de carte', 'console': 'Console', 'cloud': 'Cloud', 'cloudRecording': 'Enregistrement Cloud', 'cloudRecordingUpload': "Téléchargement d'enregistrement Cloud", 'storyDetails': "Détails de l'histoire", 'addStory': 'Ajouter une histoire', 'createStory': 'Créer une histoire', 'storyTemplate': "Modèle d'histoire", 'storyTemplateDetails': "Détails du modèle d'histoire", 'storyWizard': "Assistant d'histoire", 'infoEditor': "Éditeur d'infos", 'update': 'Mettre à jour', 'createStudy': 'Créer une étude', 'rulesEditor': 'Éditeur de règles', 'rulesGallery': 'Galerie de règles', 'rulesHelp': 'Aide aux règles', 'rulesSettings': 'Paramètres des règles', 'ruleTrigger': 'Déclencheur de règle', 'notificationEditor': 'Éditeur de notification', 'healthCheck': 'Bilan de santé', 'fileServer': 'Serveur de fichiers', 'skills': 'IA et MCP', 'citations': 'Citations'};
  566991:         r2[0] = r1;
  566992:         r1 = {'toggleRecording': "Basculer l'enregistrement", 'toggleRecordingSubtitle': "Démarrer ou arrêter l'enregistrement", 'joinStudy': 'Rejoindre une étude', 'joinStudySubtitle': 'Avec un code ou un QR code', 'dontDeleteMe': 'Attendez ! Ne me supprimez pas !', 'problemsHelp': 'Des problèmes ? Nous pouvons aider !', 'hereToHelp': 'Nous sommes là pour vous aider'};
  566993:         r2[1] = r1;
  566994:         r1 = {'saveAsImage': 'Enregistrer en image', 'cancel': 'Annuler', 'ok': 'OK', 'delete': 'Supprimer', 'done': 'Terminé', 'tags': 'Tags', 'export': 'Exporter', 'select': 'Sélectionner', 'selectAll': 'Tout', 'add': 'Ajouter', 'later': 'Plus tard', 'continue': 'Continuer', 'continueToApp': "Continuer vers l'app", 'openSettings': 'Ouvrir les paramètres', 'upgrade': 'Mettre à niveau', 'error': 'Erreur', 'discard': 'Abandonner', 'upload': 'Télécharger', 'success': 'Succès'};
  566995:         r2[2] = r1;
  566996:         r1 = {'activated': 'Licence activée', 'activatedMessage': 'Votre licence a été activée'};
  566997:         r2[3] = r1;
  566998:         r1 = {'requiredField': 'Ce champ est obligatoire et ne peut pas être vide.'};
~~~

#### Source line 567273 — no nearby function marker

~~~text
  567268:     r8 = r0.__d;
  567269:     r7 = 1557;
  567270:     r6 = new Array(0);
  567271:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
  567272:         r2 = {'screenTitle': null, 'quickActions': null, 'common': null, 'license': null, 'validation': null, 'api': null, 'stories': null, 'addStory': null, 'storyTemplate': null, 'storyWizard': null, 'createStory': null, 'cloudUpload': null, 'appIconScreen': null, 'storyDetails': null, 'recordings': null, 'about': null, 'sensorSettings': null, 'logger': null, 'settings': null, 'settingsSections': null, 'exportFormats': null, 'detailsScreen': null, 'addStudy': null, 'joinStudy': null, 'sandbox': null, 'citations': null, 'studyDetail': null, 'exportScreen': null, 'tagsScreen': null, 'studiesScreen': null, 'sensors': null, 'stateAlerts': null, 'plotsScreen': null, 'deepLinks': null, 'cloudScreen': null, 'backupsScreen': null, 'healthCheck': null, 'skills': null, 'fileServer': null, 'liveActivity': null, 'stream': null, 'emojiPicker': null};
  567273:         r1 = {'logger': 'Registrador', 'recordings': 'Gravações', 'studies': 'Estudos', 'stories': 'Histórias', 'about': 'Sobre', 'settings': 'Configurações', 'viewSensor': 'Visualizar Sensor', 'details': 'Detalhes', 'settingsPreview': 'Visualização de Configurações', 'questionnaire': 'Questionário', 'whatsNew': 'Novidades', 'plot': 'Gráfico', 'tags': 'Tags', 'subscribe': 'Assinar', 'appIcon': 'Ícone do App', 'export': 'Exportar', 'addStudy': 'Adicionar Estudo', 'studyDetail': 'Detalhes do Estudo', 'aggregationSettings': 'Configurações de Agregação', 'parquetSettings': 'Configurações do Parquet', 'joinStudy': 'Participar de Estudo', 'allSettings': 'Todas as Configurações', 'mapSelector': 'Seletor de Mapa', 'console': 'Console', 'cloud': 'Nuvem', 'cloudRecording': 'Gravação em Nuvem', 'cloudRecordingUpload': 'Upload de Gravação em Nuvem', 'storyDetails': 'Detalhes da História', 'addStory': 'Adicionar História', 'createStory': 'Criar História', 'storyTemplate': 'Modelo de História', 'storyTemplateDetails': 'Detalhes do Modelo de História', 'storyWizard': 'Assistente de História', 'infoEditor': 'Editor de Informações', 'update': 'Atualizar', 'createStudy': 'Criar estudo', 'rulesEditor': 'Editor de regras', 'rulesGallery': 'Galeria de regras', 'rulesHelp': 'Ajuda de regras', 'rulesSettings': 'Configurações de regras', 'ruleTrigger': 'Gatilho de regra', 'notificationEditor': 'Editor de notificação', 'healthCheck': 'Verificação de saúde', 'fileServer': 'Servidor de Arquivos', 'skills': 'IA e MCP', 'citations': 'Citações'};
  567274:         r2[0] = r1;
  567275:         r1 = {'toggleRecording': 'Alternar Gravação', 'toggleRecordingSubtitle': 'Iniciar ou Encerrar Gravação', 'joinStudy': 'Participar de Estudo', 'joinStudySubtitle': 'Com Código ou QR Code', 'dontDeleteMe': 'Espere! Não Me Exclua!', 'problemsHelp': 'Problemas? Podemos Ajudar!', 'hereToHelp': 'Estamos Aqui Para Ajudar'};
  567276:         r2[1] = r1;
  567277:         r1 = {'saveAsImage': 'Salvar como imagem', 'cancel': 'Cancelar', 'ok': 'OK', 'delete': 'Excluir', 'done': 'Concluído', 'tags': 'Tags', 'export': 'Exportar', 'select': 'Selecionar', 'selectAll': 'Tudo', 'add': 'Adicionar', 'later': 'Depois', 'continue': 'Continuar', 'continueToApp': 'Continuar para o app', 'openSettings': 'Abrir Configurações', 'upgrade': 'Atualizar', 'error': 'Erro', 'discard': 'Descartar', 'upload': 'Enviar', 'success': 'Sucesso'};
  567278:         r2[2] = r1;
  567279:         r1 = {'activated': 'Licença Ativada', 'activatedMessage': 'Sua licença foi ativada'};
  567280:         r2[3] = r1;
  567281:         r1 = {'requiredField': 'Este campo é obrigatório e não pode estar vazio.'};
~~~

#### Source line 567556 — no nearby function marker

~~~text
  567551:     r8 = r0.__d;
  567552:     r7 = 1558;
  567553:     r6 = new Array(0);
  567554:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
  567555:         r2 = {'screenTitle': null, 'quickActions': null, 'common': null, 'license': null, 'validation': null, 'api': null, 'stories': null, 'addStory': null, 'storyTemplate': null, 'storyWizard': null, 'createStory': null, 'cloudUpload': null, 'appIconScreen': null, 'storyDetails': null, 'recordings': null, 'about': null, 'sensorSettings': null, 'plotsScreen': null, 'logger': null, 'settings': null, 'settingsSections': null, 'exportFormats': null, 'detailsScreen': null, 'addStudy': null, 'joinStudy': null, 'sandbox': null, 'citations': null, 'studyDetail': null, 'exportScreen': null, 'tagsScreen': null, 'studiesScreen': null, 'sensors': null, 'stateAlerts': null, 'deepLinks': null, 'cloudScreen': null, 'backupsScreen': null, 'healthCheck': null, 'skills': null, 'fileServer': null, 'liveActivity': null, 'stream': null, 'emojiPicker': null};
  567556:         r1 = {'logger': '로거', 'recordings': '녹화', 'studies': '연구', 'stories': '스토리', 'about': '정보', 'settings': '설정', 'viewSensor': '센서 보기', 'details': '세부정보', 'settingsPreview': '설정 미리보기', 'questionnaire': '설문조사', 'whatsNew': '새로운 기능', 'plot': '그래프', 'tags': '태그', 'subscribe': '구독', 'appIcon': '앱 아이콘', 'export': '내보내기', 'addStudy': '연구 추가', 'studyDetail': '연구 상세정보', 'aggregationSettings': '집계 설정', 'parquetSettings': 'Parquet 설정', 'joinStudy': '연구 참여', 'allSettings': '모든 설정', 'mapSelector': '지도 선택기', 'console': '콘솔', 'cloud': '클라우드', 'cloudRecording': '클라우드 녹화', 'cloudRecordingUpload': '클라우드 업로드', 'storyDetails': '스토리 상세정보', 'addStory': '스토리 추가', 'createStory': '스토리 생성', 'storyTemplate': '스토리 템플릿', 'storyTemplateDetails': '템플릿 상세정보', 'storyWizard': '스토리 마법사', 'infoEditor': '정보 편집기', 'update': '업데이트', 'createStudy': '연구 만들기', 'rulesEditor': '규칙 편집기', 'rulesGallery': '규칙 갤러리', 'rulesHelp': '규칙 도움말', 'rulesSettings': '규칙 설정', 'ruleTrigger': '규칙 트리거', 'notificationEditor': '알림 편집기', 'healthCheck': '헬스 체크', 'fileServer': '파일 서버', 'skills': 'AI 및 MCP', 'citations': '인용'};
  567557:         r2[0] = r1;
  567558:         r1 = {'toggleRecording': '녹화 전환', 'toggleRecordingSubtitle': '녹화 시작 또는 종료', 'joinStudy': '연구 참여', 'joinStudySubtitle': '코드 또는 QR 코드로', 'dontDeleteMe': '기다려! 삭제하지 마세요!', 'problemsHelp': '문제가 있나요? 도와드릴게요!', 'hereToHelp': '언제든 도와드립니다'};
  567559:         r2[1] = r1;
  567560:         r1 = {'saveAsImage': '이미지로 저장', 'cancel': '취소', 'ok': '확인', 'delete': '삭제', 'done': '완료', 'tags': '태그', 'export': '내보내기', 'select': '선택', 'selectAll': '모두 선택', 'add': '추가', 'later': '나중에', 'continue': '계속', 'continueToApp': '앱으로 계속', 'openSettings': '설정 열기', 'upgrade': '업그레이드', 'error': '오류', 'discard': '폐기', 'upload': '업로드', 'success': '성공'};
  567561:         r2[2] = r1;
  567562:         r1 = {'activated': '라이선스 활성화됨', 'activatedMessage': '라이선스가 활성화되었습니다'};
  567563:         r2[3] = r1;
  567564:         r1 = {'requiredField': '이 필드는 필수이며 비워둘 수 없습니다.'};
~~~

#### Source line 567839 — no nearby function marker

~~~text
  567834:     r8 = r0.__d;
  567835:     r7 = 1559;
  567836:     r6 = new Array(0);
  567837:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
  567838:         r2 = {'screenTitle': null, 'quickActions': null, 'common': null, 'license': null, 'validation': null, 'api': null, 'stories': null, 'addStory': null, 'storyTemplate': null, 'storyWizard': null, 'createStory': null, 'cloudUpload': null, 'appIconScreen': null, 'storyDetails': null, 'recordings': null, 'about': null, 'sensorSettings': null, 'plotsScreen': null, 'logger': null, 'settings': null, 'settingsSections': null, 'exportFormats': null, 'detailsScreen': null, 'addStudy': null, 'joinStudy': null, 'sandbox': null, 'citations': null, 'studyDetail': null, 'exportScreen': null, 'tagsScreen': null, 'studiesScreen': null, 'sensors': null, 'stateAlerts': null, 'deepLinks': null, 'cloudScreen': null, 'backupsScreen': null, 'healthCheck': null, 'skills': null, 'fileServer': null, 'liveActivity': null, 'stream': null, 'emojiPicker': null};
  567839:         r1 = {'logger': 'लॉगर', 'recordings': 'रिकॉर्ड', 'studies': 'अध्ययन', 'stories': 'कहानियाँ', 'about': 'परिचय', 'settings': 'सेटिंग्स', 'viewSensor': 'सेंसर देखें', 'details': 'विवरण', 'settingsPreview': 'सेटिंग्स पूर्वावलोकन', 'questionnaire': 'प्रश्नावली', 'whatsNew': 'नया क्या है', 'plot': 'प्लॉट', 'tags': 'टैग', 'subscribe': 'सदस्यता लें', 'appIcon': 'ऐप आइकन', 'export': 'निर्यात करें', 'addStudy': 'अध्ययन जोड़ें', 'studyDetail': 'अध्ययन विवरण', 'aggregationSettings': 'एकत्रीकरण सेटिंग्स', 'parquetSettings': 'Parquet सेटिंग्स', 'joinStudy': 'अध्ययन में शामिल हों', 'allSettings': 'सभी सेटिंग्स', 'mapSelector': 'मानचित्र चयनकर्ता', 'console': 'कंसोल', 'cloud': 'क्लाउड', 'cloudRecording': 'क्लाउड रिकॉर्डिंग', 'cloudRecordingUpload': 'क्लाउड रिकॉर्डिंग अपलोड', 'storyDetails': 'स्टोरी विवरण', 'addStory': 'स्टोरी जोड़ें', 'createStory': 'स्टोरी बनाएँ', 'storyTemplate': 'स्टोरी टेम्पलेट', 'storyTemplateDetails': 'स्टोरी टेम्पलेट विवरण', 'storyWizard': 'स्टोरी विज़ार्ड', 'infoEditor': 'सूचना संपादक', 'update': 'अपडेट', 'createStudy': 'अध्ययन बनाएं', 'rulesEditor': 'नियम संपादक', 'rulesGallery': 'नियम गैलरी', 'rulesHelp': 'नियम सहायता', 'rulesSettings': 'नियम सेटिंग्स', 'ruleTrigger': 'नियम ट्रिगर', 'notificationEditor': 'सूचना संपादक', 'healthCheck': 'हेल्थ चेक', 'fileServer': 'फ़ाइल सर्वर', 'skills': 'AI और MCP', 'citations': 'उद्धरण'};
  567840:         r2[0] = r1;
  567841:         r1 = {'toggleRecording': 'रिकॉर्डिंग टॉगल करें', 'toggleRecordingSubtitle': 'रिकॉर्डिंग शुरू या समाप्त करें', 'joinStudy': 'अध्ययन में शामिल हों', 'joinStudySubtitle': 'कोड या QR कोड के साथ', 'dontDeleteMe': 'रुकें! मुझे डिलीट न करें!', 'problemsHelp': 'समस्याएं? हम मदद कर सकते हैं!', 'hereToHelp': 'हम आपकी मदद के लिए यहाँ हैं'};
  567842:         r2[1] = r1;
  567843:         r1 = {'saveAsImage': 'छवि के रूप में सहेजें', 'cancel': 'रद्द करें', 'ok': 'ठीक है', 'delete': 'डिलीट करें', 'done': 'हो गया', 'tags': 'टैग', 'export': 'निर्यात', 'select': 'चुनें', 'selectAll': 'सभी', 'add': 'जोड़ें', 'later': 'बाद में', 'continue': 'जारी रखें', 'continueToApp': 'ऐप पर जारी रखें', 'openSettings': 'सेटिंग्स खोलें', 'upgrade': 'अपग्रेड करें', 'error': 'त्रुटि', 'discard': 'खारिज करें', 'upload': 'अपलोड करें', 'success': 'सफलता'};
  567844:         r2[2] = r1;
  567845:         r1 = {'activated': 'लाइसेंस सक्रिय हो गया', 'activatedMessage': 'आपका लाइसेंस सक्रिय कर दिया गया है'};
  567846:         r2[3] = r1;
  567847:         r1 = {'requiredField': 'यह फ़ील्ड अनिवार्य है और इसे खाली नहीं छोड़ा जा सकता।'};
~~~

#### Source line 568122 — no nearby function marker

~~~text
  568117:     r8 = r0.__d;
  568118:     r7 = 1560;
  568119:     r6 = new Array(0);
  568120:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
  568121:         r2 = {'screenTitle': null, 'quickActions': null, 'common': null, 'license': null, 'validation': null, 'api': null, 'stories': null, 'addStory': null, 'storyTemplate': null, 'storyWizard': null, 'createStory': null, 'cloudUpload': null, 'appIconScreen': null, 'storyDetails': null, 'recordings': null, 'about': null, 'sensorSettings': null, 'plotsScreen': null, 'logger': null, 'settings': null, 'settingsSections': null, 'exportFormats': null, 'detailsScreen': null, 'addStudy': null, 'joinStudy': null, 'sandbox': null, 'citations': null, 'studyDetail': null, 'exportScreen': null, 'tagsScreen': null, 'studiesScreen': null, 'sensors': null, 'stateAlerts': null, 'deepLinks': null, 'cloudScreen': null, 'backupsScreen': null, 'healthCheck': null, 'skills': null, 'fileServer': null, 'liveActivity': null, 'stream': null, 'emojiPicker': null};
  568122:         r1 = {'logger': 'Ghi dữ liệu', 'recordings': 'Bản ghi', 'studies': 'Nghiên cứu', 'stories': 'Câu chuyện', 'about': 'Giới thiệu', 'settings': 'Cài đặt', 'viewSensor': 'Xem cảm biến', 'details': 'Chi tiết', 'settingsPreview': 'Xem trước cài đặt', 'questionnaire': 'Bảng câu hỏi', 'whatsNew': 'Có gì mới', 'plot': 'Biểu đồ', 'tags': 'Nhãn', 'subscribe': 'Đăng ký', 'appIcon': 'Biểu tượng ứng dụng', 'export': 'Xuất dữ liệu', 'addStudy': 'Thêm nghiên cứu', 'studyDetail': 'Chi tiết nghiên cứu', 'aggregationSettings': 'Cài đặt tổng hợp', 'parquetSettings': 'Cài đặt Parquet', 'joinStudy': 'Tham gia nghiên cứu', 'allSettings': 'Tất cả cài đặt', 'mapSelector': 'Chọn bản đồ', 'console': 'Bảng điều khiển', 'cloud': 'Đám mây', 'cloudRecording': 'Bản ghi đám mây', 'cloudRecordingUpload': 'Tải bản ghi lên đám mây', 'storyDetails': 'Chi tiết câu chuyện', 'addStory': 'Thêm câu chuyện', 'createStory': 'Tạo câu chuyện', 'storyTemplate': 'Mẫu câu chuyện', 'storyTemplateDetails': 'Chi tiết mẫu câu chuyện', 'storyWizard': 'Trình hướng dẫn câu chuyện', 'infoEditor': 'Trình chỉnh sửa thông tin', 'update': 'Cập nhật', 'createStudy': 'Tạo nghiên cứu', 'rulesEditor': 'Trình chỉnh sửa quy tắc', 'rulesGallery': 'Thư viện quy tắc', 'rulesHelp': 'Trợ giúp quy tắc', 'rulesSettings': 'Cài đặt quy tắc', 'ruleTrigger': 'Trình kích hoạt quy tắc', 'notificationEditor': 'Trình chỉnh sửa thông báo', 'healthCheck': 'Kiểm Tra Sức Khỏe', 'fileServer': 'Máy chủ tệp', 'skills': 'AI & MCP', 'citations': 'Trích dẫn'};
  568123:         r2[0] = r1;
  568124:         r1 = {'toggleRecording': 'Bật/Tắt ghi', 'toggleRecordingSubtitle': 'Bắt đầu hoặc kết thúc ghi', 'joinStudy': 'Tham gia nghiên cứu', 'joinStudySubtitle': 'Bằng mã hoặc mã QR', 'dontDeleteMe': 'Khoan! Đừng xóa tôi!', 'problemsHelp': 'Gặp vấn đề? Chúng tôi có thể giúp!', 'hereToHelp': 'Chúng tôi sẵn sàng giúp đỡ'};
  568125:         r2[1] = r1;
  568126:         r1 = {'saveAsImage': 'Lưu dưới dạng ảnh', 'cancel': 'Hủy', 'ok': 'OK', 'delete': 'Xóa', 'done': 'Xong', 'tags': 'Nhãn', 'export': 'Xuất', 'select': 'Chọn', 'selectAll': 'Tất cả', 'add': 'Thêm', 'later': 'Để sau', 'continue': 'Tiếp tục', 'continueToApp': 'Tiếp tục vào ứng dụng', 'openSettings': 'Mở cài đặt', 'upgrade': 'Nâng cấp', 'error': 'Lỗi', 'discard': 'Hủy bỏ', 'upload': 'Tải lên', 'success': 'Thành công'};
  568127:         r2[2] = r1;
  568128:         r1 = {'activated': 'Đã kích hoạt giấy phép', 'activatedMessage': 'Giấy phép của bạn đã được kích hoạt'};
  568129:         r2[3] = r1;
  568130:         r1 = {'requiredField': 'Trường này là bắt buộc và không được để trống.'};
~~~

#### Source line 568405 — no nearby function marker

~~~text
  568400:     r8 = r0.__d;
  568401:     r7 = 1561;
  568402:     r6 = new Array(0);
  568403:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
  568404:         r2 = {'screenTitle': null, 'quickActions': null, 'common': null, 'license': null, 'validation': null, 'api': null, 'stories': null, 'addStory': null, 'storyTemplate': null, 'storyWizard': null, 'createStory': null, 'cloudUpload': null, 'appIconScreen': null, 'storyDetails': null, 'recordings': null, 'about': null, 'sensorSettings': null, 'plotsScreen': null, 'logger': null, 'settings': null, 'settingsSections': null, 'exportFormats': null, 'detailsScreen': null, 'addStudy': null, 'joinStudy': null, 'sandbox': null, 'citations': null, 'studyDetail': null, 'exportScreen': null, 'tagsScreen': null, 'studiesScreen': null, 'sensors': null, 'stateAlerts': null, 'deepLinks': null, 'cloudScreen': null, 'backupsScreen': null, 'healthCheck': null, 'skills': null, 'fileServer': null, 'liveActivity': null, 'stream': null, 'emojiPicker': null};
  568405:         r1 = {'logger': 'Kaydedici', 'recordings': 'Kayıtlar', 'studies': 'Çalışmalar', 'stories': 'Hikayeler', 'about': 'Hakkında', 'settings': 'Ayarlar', 'viewSensor': 'Sensörü Görüntüle', 'details': 'Detaylar', 'settingsPreview': 'Ayar Önizleme', 'questionnaire': 'Anket', 'whatsNew': 'Yenilikler', 'plot': 'Grafik', 'tags': 'Etiketler', 'subscribe': 'Abone Ol', 'appIcon': 'Uygulama Simgesi', 'export': 'Dışa Aktar', 'addStudy': 'Çalışma Ekle', 'studyDetail': 'Çalışma Detayı', 'aggregationSettings': 'Toplama Ayarları', 'parquetSettings': 'Parquet Ayarları', 'joinStudy': 'Çalışmaya Katıl', 'allSettings': 'Tüm Ayarlar', 'mapSelector': 'Harita Seçici', 'console': 'Konsol', 'cloud': 'Bulut', 'cloudRecording': 'Bulut Kaydı', 'cloudRecordingUpload': 'Bulut Kaydı Yükleme', 'storyDetails': 'Hikaye Detayları', 'addStory': 'Hikaye Ekle', 'createStory': 'Hikaye Oluştur', 'storyTemplate': 'Hikaye Şablonu', 'storyTemplateDetails': 'Hikaye Şablonu Detayları', 'storyWizard': 'Hikaye Sihirbazı', 'infoEditor': 'Bilgi Düzenleyici', 'update': 'Güncelle', 'createStudy': 'Çalışma Oluştur', 'rulesEditor': 'Kural Düzenleyici', 'rulesGallery': 'Kural Galerisi', 'rulesHelp': 'Kural Yardımı', 'rulesSettings': 'Kural Ayarları', 'ruleTrigger': 'Kural Tetikleyici', 'notificationEditor': 'Bildirim Düzenleyici', 'healthCheck': 'Sağlık Kontrolü', 'fileServer': 'Dosya Sunucusu', 'skills': 'Yapay Zekâ ve MCP', 'citations': 'Atıflar'};
  568406:         r2[0] = r1;
  568407:         r1 = {'toggleRecording': 'Kaydı Aç/Kapat', 'toggleRecordingSubtitle': 'Kaydı Başlat veya Bitir', 'joinStudy': 'Çalışmaya Katıl', 'joinStudySubtitle': 'Kod veya QR Kodu ile', 'dontDeleteMe': 'Dur! Beni Silme!', 'problemsHelp': 'Sorun mu var? Yardımcı Olabiliriz!', 'hereToHelp': 'Yardıma Hazırız'};
  568408:         r2[1] = r1;
  568409:         r1 = {'saveAsImage': 'Resim olarak kaydet', 'cancel': 'İptal', 'ok': 'Tamam', 'delete': 'Sil', 'done': 'Bitti', 'tags': 'Etiketler', 'export': 'Dışa Aktar', 'select': 'Seç', 'selectAll': 'Tümü', 'add': 'Ekle', 'later': 'Daha Sonra', 'continue': 'Devam', 'continueToApp': 'Uygulamaya Devam Et', 'openSettings': 'Ayarları Aç', 'upgrade': 'Yükselt', 'error': 'Hata', 'discard': 'Vazgeç', 'upload': 'Yükle', 'success': 'Başarılı'};
  568410:         r2[2] = r1;
  568411:         r1 = {'activated': 'Lisans Etkinleştirildi', 'activatedMessage': 'Lisansınız etkinleştirildi'};
  568412:         r2[3] = r1;
  568413:         r1 = {'requiredField': 'Bu alan zorunludur ve boş bırakılamaz.'};
~~~

#### Source line 568688 — no nearby function marker

~~~text
  568683:     r8 = r0.__d;
  568684:     r7 = 1562;
  568685:     r6 = new Array(0);
  568686:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
  568687:         r2 = {'screenTitle': null, 'quickActions': null, 'common': null, 'license': null, 'validation': null, 'api': null, 'stories': null, 'addStory': null, 'storyTemplate': null, 'storyWizard': null, 'createStory': null, 'cloudUpload': null, 'appIconScreen': null, 'storyDetails': null, 'recordings': null, 'about': null, 'sensorSettings': null, 'plotsScreen': null, 'logger': null, 'settings': null, 'settingsSections': null, 'exportFormats': null, 'detailsScreen': null, 'addStudy': null, 'joinStudy': null, 'sandbox': null, 'citations': null, 'studyDetail': null, 'exportScreen': null, 'tagsScreen': null, 'studiesScreen': null, 'sensors': null, 'stateAlerts': null, 'deepLinks': null, 'cloudScreen': null, 'backupsScreen': null, 'healthCheck': null, 'skills': null, 'fileServer': null, 'liveActivity': null, 'stream': null, 'emojiPicker': null};
  568688:         r1 = {'logger': 'Perekam', 'recordings': 'Rekaman', 'studies': 'Studi', 'stories': 'Cerita', 'about': 'Tentang', 'settings': 'Pengaturan', 'viewSensor': 'Lihat Sensor', 'details': 'Detail', 'settingsPreview': 'Pratinjau Pengaturan', 'questionnaire': 'Kuesioner', 'whatsNew': 'Yang Baru', 'plot': 'Grafik', 'tags': 'Label', 'subscribe': 'Berlangganan', 'appIcon': 'Ikon Aplikasi', 'export': 'Ekspor', 'addStudy': 'Tambah Studi', 'studyDetail': 'Detail Studi', 'aggregationSettings': 'Pengaturan Agregasi', 'parquetSettings': 'Pengaturan Parquet', 'joinStudy': 'Gabung Studi', 'allSettings': 'Semua Pengaturan', 'mapSelector': 'Pemilih Peta', 'console': 'Konsol', 'cloud': 'Cloud', 'cloudRecording': 'Rekaman Cloud', 'cloudRecordingUpload': 'Unggah Rekaman Cloud', 'storyDetails': 'Detail Cerita', 'addStory': 'Tambah Cerita', 'createStory': 'Buat Cerita', 'storyTemplate': 'Template Cerita', 'storyTemplateDetails': 'Detail Template Cerita', 'storyWizard': 'Panduan Cerita', 'infoEditor': 'Editor Info', 'update': 'Perbarui', 'createStudy': 'Buat Studi', 'rulesEditor': 'Editor Aturan', 'rulesGallery': 'Galeri Aturan', 'rulesHelp': 'Bantuan Aturan', 'rulesSettings': 'Pengaturan Aturan', 'ruleTrigger': 'Pemicu Aturan', 'notificationEditor': 'Editor Notifikasi', 'healthCheck': 'Health Check', 'fileServer': 'Server File', 'skills': 'AI & MCP', 'citations': 'Sitasi'};
  568689:         r2[0] = r1;
  568690:         r1 = {'toggleRecording': 'Aktifkan/Nonaktifkan Rekaman', 'toggleRecordingSubtitle': 'Mulai atau Akhiri Rekaman', 'joinStudy': 'Gabung Studi', 'joinStudySubtitle': 'Dengan Kode atau Kode QR', 'dontDeleteMe': 'Tunggu! Jangan Hapus Saya!', 'problemsHelp': 'Ada Masalah? Kami Bisa Bantu!', 'hereToHelp': 'Kami Siap Membantu'};
  568691:         r2[1] = r1;
  568692:         r1 = {'saveAsImage': 'Simpan sebagai gambar', 'cancel': 'Batal', 'ok': 'OK', 'delete': 'Hapus', 'done': 'Selesai', 'tags': 'Label', 'export': 'Ekspor', 'select': 'Pilih', 'selectAll': 'Semua', 'add': 'Tambah', 'later': 'Nanti', 'continue': 'Lanjutkan', 'continueToApp': 'Lanjutkan ke Aplikasi', 'openSettings': 'Buka Pengaturan', 'upgrade': 'Tingkatkan', 'error': 'Kesalahan', 'discard': 'Buang', 'upload': 'Unggah', 'success': 'Berhasil'};
  568693:         r2[2] = r1;
  568694:         r1 = {'activated': 'Lisensi Diaktifkan', 'activatedMessage': 'Lisensi Anda telah diaktifkan'};
  568695:         r2[3] = r1;
  568696:         r1 = {'requiredField': 'Kolom ini wajib diisi dan tidak boleh kosong.'};
~~~

#### Source line 1054490 — AggregationSettingsScreen (line 1054490)

~~~text
 1054485:                 r1[0] = r4;
 1054486:                 r1 = r3.bind(r0)(r2, r1);
 1054487:                 return r1;
 1054488:             };
 1054489:             var _closure0_slot14 = r4;
 1054490:             r4 = function(a0) { // Original name: AggregationSettingsScreen, environment: r2
 1054491:                 _fun18320: for(var _fun18320_ip = 0; ; ) switch(_fun18320_ip) {
 1054492: case 0:
 1054493:                     r3 = a0;
 1054494:                     r10 = r3.navigation;
 1054495:                     var _closure1_slot0 = r10;
 1054496:                     r0 = undefined;
 1054497:                     var _closure1_slot1 = r0;
 1054498:                     var _closure1_slot2 = r0;
~~~

### ParquetSettings

Occurrences: 15

#### Source line 222120 — options (line 222115)

~~~text
  222115:                     r21 = function() { // Original name: options, environment: r18
  222116:                         r0 = {'title': null};
  222117:                         r1 = _closure0_slot75;
  222118:                         r3 = r1.i18n;
  222119:                         r2 = r3.t;
  222120:                         r1 = 'screenTitle.parquetSettings';
  222121:                         r1 = r2.bind(r3)(r1);
  222122:                         r0[0] = r1;
  222123:                         return r0;
  222124:                     };
  222125:                     r17[2] = r21;
  222126:                     r17 = r20.bind(r0)(r19, r17);
  222127:                     r14[20] = r17;
  222128:                     r20 = r16.jsx;
~~~

#### Source line 565292 — get (line 565207)

~~~text
  565287:     r8 = r0.__d;
  565288:     r7 = 1550;
  565289:     r6 = new Array(0);
  565290:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
  565291:         r2 = {'screenTitle': null, 'quickActions': null, 'common': null, 'license': null, 'validation': null, 'api': null, 'stories': null, 'addStory': null, 'storyTemplate': null, 'storyWizard': null, 'createStory': null, 'cloudUpload': null, 'appIconScreen': null, 'storyDetails': null, 'recordings': null, 'about': null, 'sensorSettings': null, 'plotsScreen': null, 'logger': null, 'settings': null, 'settingsSections': null, 'exportFormats': null, 'detailsScreen': null, 'addStudy': null, 'joinStudy': null, 'sandbox': null, 'citations': null, 'studyDetail': null, 'exportScreen': null, 'tagsScreen': null, 'studiesScreen': null, 'sensors': null, 'stateAlerts': null, 'deepLinks': null, 'cloudScreen': null, 'backupsScreen': null, 'healthCheck': null, 'skills': null, 'fileServer': null, 'liveActivity': null, 'stream': null, 'emojiPicker': null};
  565292:         r1 = {'logger': 'Logger', 'recordings': 'Recordings', 'studies': 'Studies', 'stories': 'Stories', 'about': 'About', 'settings': 'Settings', 'viewSensor': 'View Sensor', 'details': 'Details', 'settingsPreview': 'Settings Preview', 'questionnaire': 'Questionnaire', 'whatsNew': "What's New", 'healthCheck': 'Health Check', 'plot': 'Plot', 'tags': 'Tags', 'subscribe': 'Subscribe', 'appIcon': 'App Icon', 'export': 'Export', 'addStudy': 'Add Study', 'studyDetail': 'Study Detail', 'aggregationSettings': 'Aggregation Settings', 'parquetSettings': 'Parquet Settings', 'joinStudy': 'Join Study', 'allSettings': 'All Settings', 'mapSelector': 'Map Selector', 'console': 'Console', 'cloud': 'Cloud', 'cloudRecording': 'Cloud Recording', 'cloudRecordingUpload': 'Cloud Recording Upload', 'storyDetails': 'Story Details', 'addStory': 'Add Story', 'createStory': 'Create Story', 'storyTemplate': 'Story Template', 'storyTemplateDetails': 'Story Template Details', 'storyWizard': 'Story Wizard', 'infoEditor': 'Info Editor', 'update': 'Update', 'createStudy': 'Create Study', 'rulesEditor': 'Rules Editor', 'rulesGallery': 'Rules Gallery', 'rulesHelp': 'Rules Help', 'rulesSettings': 'Rules Settings', 'ruleTrigger': 'Rule Trigger', 'notificationEditor': 'Notification Editor', 'fileServer': 'File Server', 'skills': 'AI & MCP', 'citations': 'Citations'};
  565293:         r2[0] = r1;
  565294:         r1 = {'toggleRecording': 'Toggle Recording', 'toggleRecordingSubtitle': 'Start or End Recording', 'joinStudy': 'Join Study', 'joinStudySubtitle': 'With Code or QR Code', 'dontDeleteMe': "Wait! Don't Delete Me!", 'problemsHelp': 'Problems? We Can Help!', 'hereToHelp': "We're Here to Help"};
  565295:         r2[1] = r1;
  565296:         r1 = {'saveAsImage': 'Save as Image', 'cancel': 'Cancel', 'ok': 'OK', 'delete': 'Delete', 'done': 'Done', 'tags': 'Tags', 'export': 'Export', 'select': 'Select', 'selectAll': 'All', 'add': 'Add', 'later': 'Later', 'continue': 'Continue', 'continueToApp': 'Continue to App', 'openSettings': 'Open Settings', 'upgrade': 'Upgrade', 'error': 'Error', 'success': 'Success', 'discard': 'Discard', 'upload': 'Upload'};
  565297:         r2[2] = r1;
  565298:         r1 = {'activated': 'License Activated', 'activatedMessage': 'Your license has been activated'};
  565299:         r2[3] = r1;
  565300:         r1 = {'requiredField': 'This field is required and cannot be empty.'};
~~~

#### Source line 565575 — no nearby function marker

~~~text
  565570:     r8 = r0.__d;
  565571:     r7 = 1551;
  565572:     r6 = new Array(0);
  565573:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
  565574:         r2 = {'screenTitle': null, 'quickActions': null, 'common': null, 'license': null, 'validation': null, 'api': null, 'stories': null, 'addStory': null, 'storyTemplate': null, 'storyWizard': null, 'createStory': null, 'cloudUpload': null, 'appIconScreen': null, 'storyDetails': null, 'recordings': null, 'about': null, 'sensorSettings': null, 'logger': null, 'settings': null, 'settingsSections': null, 'exportFormats': null, 'detailsScreen': null, 'addStudy': null, 'joinStudy': null, 'sandbox': null, 'citations': null, 'studyDetail': null, 'exportScreen': null, 'tagsScreen': null, 'studiesScreen': null, 'sensors': null, 'stateAlerts': null, 'plotsScreen': null, 'deepLinks': null, 'cloudScreen': null, 'backupsScreen': null, 'healthCheck': null, 'skills': null, 'fileServer': null, 'liveActivity': null, 'stream': null, 'emojiPicker': null};
  565575:         r1 = {'logger': 'Registrador', 'recordings': 'Registros', 'studies': 'Estudios', 'stories': 'Historias', 'about': 'Acerca de', 'settings': 'Ajustes', 'viewSensor': 'Ver Sensor', 'details': 'Detalles', 'settingsPreview': 'Vista de Ajustes', 'questionnaire': 'Cuestionario', 'whatsNew': 'Novedades', 'plot': 'Gráfico', 'tags': 'Etiquetas', 'subscribe': 'Suscribirse', 'appIcon': 'Icono de App', 'export': 'Exportar', 'addStudy': 'Agregar Estudio', 'studyDetail': 'Detalle del Estudio', 'aggregationSettings': 'Configuración de Agregación', 'parquetSettings': 'Configuración de Parquet', 'joinStudy': 'Unirse a Estudio', 'allSettings': 'Todos los Ajustes', 'mapSelector': 'Selector de Mapa', 'console': 'Consola', 'cloud': 'Nube', 'cloudRecording': 'Grabación en la nube', 'cloudRecordingUpload': 'Subida a Nube', 'storyDetails': 'Detalles de Historia', 'addStory': 'Agregar Historia', 'createStory': 'Crear Historia', 'storyTemplate': 'Plantilla de Historia', 'storyTemplateDetails': 'Detalles de Plantilla', 'storyWizard': 'Asistente de Historia', 'infoEditor': 'Editor de Información', 'update': 'Actualizar', 'createStudy': 'Crear estudio', 'rulesEditor': 'Editor de reglas', 'rulesGallery': 'Galería de reglas', 'rulesHelp': 'Ayuda de reglas', 'rulesSettings': 'Configuración de reglas', 'ruleTrigger': 'Disparador de regla', 'notificationEditor': 'Editor de notificaciones', 'healthCheck': 'Chequeo de salud', 'fileServer': 'Servidor de Archivos', 'skills': 'IA y MCP', 'citations': 'Citas'};
  565576:         r2[0] = r1;
  565577:         r1 = {'toggleRecording': 'Alternar Grabación', 'toggleRecordingSubtitle': 'Iniciar o Finalizar', 'joinStudy': 'Unirse a Estudio', 'joinStudySubtitle': 'Con Código o QR', 'dontDeleteMe': '¡Espera! ¡No me borres!', 'problemsHelp': '¿Problemas? ¡Ayudamos!', 'hereToHelp': 'Estamos para Ayudar'};
  565578:         r2[1] = r1;
  565579:         r1 = {'saveAsImage': 'Guardar como imagen', 'cancel': 'Cancelar', 'ok': 'OK', 'delete': 'Eliminar', 'done': 'Hecho', 'tags': 'Etiquetas', 'export': 'Exportar', 'select': 'Seleccionar', 'selectAll': 'Todo', 'add': 'Agregar', 'later': 'Más tarde', 'continue': 'Continuar', 'continueToApp': 'Continuar a la app', 'openSettings': 'Abrir Ajustes', 'upgrade': 'Actualizar', 'error': 'Error', 'discard': 'Descartar', 'upload': 'Subir', 'success': 'Éxito'};
  565580:         r2[2] = r1;
  565581:         r1 = {'activated': 'Licencia activada', 'activatedMessage': 'Tu licencia ha sido activada'};
  565582:         r2[3] = r1;
  565583:         r1 = {'requiredField': 'Este campo es obligatorio y no puede estar vacío.'};
~~~

#### Source line 565858 — no nearby function marker

~~~text
  565853:     r8 = r0.__d;
  565854:     r7 = 1552;
  565855:     r6 = new Array(0);
  565856:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
  565857:         r2 = {'screenTitle': null, 'quickActions': null, 'common': null, 'license': null, 'validation': null, 'api': null, 'stories': null, 'addStory': null, 'storyTemplate': null, 'storyWizard': null, 'createStory': null, 'cloudUpload': null, 'appIconScreen': null, 'storyDetails': null, 'recordings': null, 'about': null, 'sensorSettings': null, 'plotsScreen': null, 'logger': null, 'settings': null, 'settingsSections': null, 'exportFormats': null, 'detailsScreen': null, 'addStudy': null, 'joinStudy': null, 'sandbox': null, 'citations': null, 'studyDetail': null, 'exportScreen': null, 'tagsScreen': null, 'studiesScreen': null, 'sensors': null, 'stateAlerts': null, 'deepLinks': null, 'cloudScreen': null, 'backupsScreen': null, 'healthCheck': null, 'skills': null, 'fileServer': null, 'liveActivity': null, 'stream': null, 'emojiPicker': null};
  565858:         r1 = {'logger': '记录器', 'recordings': '数据记录', 'studies': '研究', 'stories': '故事', 'about': '关于', 'settings': '设置', 'viewSensor': '查看传感器', 'details': '详情', 'settingsPreview': '设置预览', 'questionnaire': '问卷', 'whatsNew': '新功能', 'plot': '图表', 'tags': '标签', 'subscribe': '订阅', 'appIcon': '应用图标', 'export': '导出', 'addStudy': '添加研究', 'studyDetail': '研究详情', 'aggregationSettings': '聚合设置', 'parquetSettings': 'Parquet设置', 'joinStudy': '加入研究', 'allSettings': '所有设置', 'mapSelector': '地图选择器', 'console': '控制台', 'cloud': '云', 'cloudRecording': '云端记录', 'cloudRecordingUpload': '上传到云', 'storyDetails': '故事详情', 'addStory': '添加故事', 'createStory': '创建故事', 'storyTemplate': '故事模板', 'storyTemplateDetails': '模板详情', 'storyWizard': '故事向导', 'infoEditor': '信息编辑器', 'update': '更新', 'createStudy': '创建研究', 'rulesEditor': '规则编辑器', 'rulesGallery': '规则库', 'rulesHelp': '规则帮助', 'rulesSettings': '规则设置', 'ruleTrigger': '规则触发器', 'notificationEditor': '通知编辑器', 'healthCheck': '健康检查', 'fileServer': '文件服务器', 'skills': 'AI 与 MCP', 'citations': '引用'};
  565859:         r2[0] = r1;
  565860:         r1 = {'toggleRecording': '切换记录', 'toggleRecordingSubtitle': '开始或结束记录', 'joinStudy': '加入研究', 'joinStudySubtitle': '使用代码或二维码', 'dontDeleteMe': '等等！别删我！', 'problemsHelp': '有问题？我们能帮忙！', 'hereToHelp': '我们随时提供帮助'};
  565861:         r2[1] = r1;
  565862:         r1 = {'saveAsImage': '保存为图片', 'cancel': '取消', 'ok': '确定', 'delete': '删除', 'done': '完成', 'tags': '标签', 'export': '导出', 'select': '选择', 'selectAll': '全选', 'add': '添加', 'later': '稍后', 'continue': '继续', 'continueToApp': '继续前往 App', 'openSettings': '打开设置', 'upgrade': '升级', 'error': '错误', 'discard': '放弃', 'upload': '上传', 'success': '成功'};
  565863:         r2[2] = r1;
  565864:         r1 = {'activated': '许可证已激活', 'activatedMessage': '您的许可证已激活'};
  565865:         r2[3] = r1;
  565866:         r1 = {'requiredField': '此字段为必填项，不能为空。'};
~~~

#### Source line 566141 — no nearby function marker

~~~text
  566136:     r8 = r0.__d;
  566137:     r7 = 1553;
  566138:     r6 = new Array(0);
  566139:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
  566140:         r2 = {'screenTitle': null, 'quickActions': null, 'common': null, 'license': null, 'validation': null, 'api': null, 'stories': null, 'addStory': null, 'storyTemplate': null, 'storyWizard': null, 'createStory': null, 'cloudUpload': null, 'appIconScreen': null, 'storyDetails': null, 'recordings': null, 'about': null, 'sensorSettings': null, 'plotsScreen': null, 'logger': null, 'settings': null, 'settingsSections': null, 'exportFormats': null, 'detailsScreen': null, 'addStudy': null, 'joinStudy': null, 'sandbox': null, 'citations': null, 'studyDetail': null, 'exportScreen': null, 'tagsScreen': null, 'studiesScreen': null, 'sensors': null, 'stateAlerts': null, 'deepLinks': null, 'cloudScreen': null, 'backupsScreen': null, 'healthCheck': null, 'skills': null, 'fileServer': null, 'liveActivity': null, 'stream': null, 'emojiPicker': null};
  566141:         r1 = {'logger': '記錄器', 'recordings': '數據記錄', 'studies': '研究', 'stories': '故事', 'about': '關於', 'settings': '設定', 'viewSensor': '查看感測器', 'details': '詳情', 'settingsPreview': '設定預覽', 'questionnaire': '問卷', 'whatsNew': '新功能', 'plot': '圖表', 'tags': '標籤', 'subscribe': '訂閱', 'appIcon': '應用圖標', 'export': '匯出', 'addStudy': '新增研究', 'studyDetail': '研究詳情', 'aggregationSettings': '設定彙整', 'parquetSettings': 'Parquet設定', 'joinStudy': '加入研究', 'allSettings': '所有設定', 'mapSelector': '選擇地圖', 'console': '主控台', 'cloud': '雲端', 'cloudRecording': '雲端記錄', 'cloudRecordingUpload': '上傳雲端', 'storyDetails': '故事詳情', 'addStory': '新增故事', 'createStory': '建立故事', 'storyTemplate': '故事範本', 'storyTemplateDetails': '範本詳情', 'storyWizard': '故事嚮導', 'infoEditor': '編輯資訊', 'update': '更新', 'createStudy': '建立研究', 'rulesEditor': '編輯規則', 'rulesGallery': '規則庫', 'rulesHelp': '有關規則的幫助', 'rulesSettings': '設定規則', 'ruleTrigger': '規則觸發器', 'notificationEditor': '通知編輯器', 'healthCheck': '健康檢查', 'fileServer': '檔案伺服器', 'skills': 'AI 與 MCP', 'citations': '引用'};
  566142:         r2[0] = r1;
  566143:         r1 = {'toggleRecording': '切換記錄', 'toggleRecordingSubtitle': '開始或結束記錄', 'joinStudy': '加入研究', 'joinStudySubtitle': '使用代碼或二維碼', 'dontDeleteMe': '等等！別刪我！', 'problemsHelp': '有問題？我們能幫忙！', 'hereToHelp': '我們隨時提供幫助'};
  566144:         r2[1] = r1;
  566145:         r1 = {'saveAsImage': '儲存為圖片', 'cancel': '取消', 'ok': '確定', 'delete': '刪除', 'done': '完成', 'tags': '標籤', 'export': '匯出', 'select': '選擇', 'selectAll': '全選', 'add': '新增', 'later': '稍後', 'continue': '繼續', 'continueToApp': '繼續前往 App', 'openSettings': '打開設定', 'upgrade': '升級', 'error': '錯誤', 'discard': '放棄', 'upload': '上傳', 'success': '成功'};
  566146:         r2[2] = r1;
  566147:         r1 = {'activated': '許可證已啟動', 'activatedMessage': '您的許可證已啟動'};
  566148:         r2[3] = r1;
  566149:         r1 = {'requiredField': '此欄必需填寫，不能留空'};
~~~

#### Source line 566424 — no nearby function marker

~~~text
  566419:     r8 = r0.__d;
  566420:     r7 = 1554;
  566421:     r6 = new Array(0);
  566422:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
  566423:         r2 = {'screenTitle': null, 'quickActions': null, 'common': null, 'license': null, 'validation': null, 'api': null, 'stories': null, 'addStory': null, 'storyTemplate': null, 'storyWizard': null, 'createStory': null, 'cloudUpload': null, 'appIconScreen': null, 'storyDetails': null, 'recordings': null, 'about': null, 'sensorSettings': null, 'plotsScreen': null, 'logger': null, 'settings': null, 'settingsSections': null, 'exportFormats': null, 'detailsScreen': null, 'addStudy': null, 'joinStudy': null, 'sandbox': null, 'citations': null, 'studyDetail': null, 'exportScreen': null, 'tagsScreen': null, 'studiesScreen': null, 'sensors': null, 'stateAlerts': null, 'deepLinks': null, 'cloudScreen': null, 'backupsScreen': null, 'healthCheck': null, 'skills': null, 'fileServer': null, 'liveActivity': null, 'stream': null, 'emojiPicker': null};
  566424:         r1 = {'logger': 'ロガー', 'recordings': '記録', 'studies': '研究', 'stories': 'ストーリー', 'about': 'について', 'settings': '設定', 'viewSensor': 'センサー表示', 'details': '詳細', 'settingsPreview': '設定プレビュー', 'questionnaire': 'アンケート', 'whatsNew': '新機能', 'plot': 'グラフ', 'tags': 'タグ', 'subscribe': '購読', 'appIcon': 'アプリアイコン', 'export': 'エクスポート', 'addStudy': '研究を追加', 'studyDetail': '研究の詳細', 'aggregationSettings': '集約設定', 'parquetSettings': 'Parquet設定', 'joinStudy': '研究に参加', 'allSettings': 'すべての設定', 'mapSelector': 'マップセレクター', 'console': 'コンソール', 'cloud': 'クラウド', 'cloudRecording': 'クラウド記録', 'cloudRecordingUpload': 'クラウドアップロード', 'storyDetails': 'ストーリーの詳細', 'addStory': 'ストーリーを追加', 'createStory': 'ストーリーを作成', 'storyTemplate': 'ストーリーテンプレート', 'storyTemplateDetails': 'テンプレートの詳細', 'storyWizard': 'ストーリーウィザード', 'infoEditor': '情報エディタ', 'update': '更新', 'createStudy': '研究を作成', 'rulesEditor': 'ルールエディタ', 'rulesGallery': 'ルールギャラリー', 'rulesHelp': 'ルールヘルプ', 'rulesSettings': 'ルール設定', 'ruleTrigger': 'ルールトリガー', 'notificationEditor': '通知エディター', 'healthCheck': 'ヘルスチェック', 'fileServer': 'ファイルサーバー', 'skills': 'AI・MCP', 'citations': '引用'};
  566425:         r2[0] = r1;
  566426:         r1 = {'toggleRecording': '記録切替', 'toggleRecordingSubtitle': '記録開始または終了', 'joinStudy': '研究に参加', 'joinStudySubtitle': 'コードまたはQRコード', 'dontDeleteMe': '削除しないで！', 'problemsHelp': '問題がありますか？', 'hereToHelp': 'サポートします'};
  566427:         r2[1] = r1;
  566428:         r1 = {'saveAsImage': '画像として保存', 'cancel': 'キャンセル', 'ok': 'OK', 'delete': '削除', 'done': '完了', 'tags': 'タグ', 'export': 'エクスポート', 'select': '選択', 'selectAll': 'すべて選択', 'add': '追加', 'later': '後で', 'continue': '続ける', 'continueToApp': 'アプリへ進む', 'openSettings': '設定を開く', 'upgrade': 'アップグレード', 'error': 'エラー', 'discard': '破棄', 'upload': 'アップロード', 'success': '成功'};
  566429:         r2[2] = r1;
  566430:         r1 = {'activated': 'ライセンス認証完了', 'activatedMessage': 'ライセンスが認証されました'};
  566431:         r2[3] = r1;
  566432:         r1 = {'requiredField': 'このフィールドは必須です。'};
~~~

#### Source line 566707 — no nearby function marker

~~~text
  566702:     r8 = r0.__d;
  566703:     r7 = 1555;
  566704:     r6 = new Array(0);
  566705:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
  566706:         r2 = {'screenTitle': null, 'quickActions': null, 'common': null, 'license': null, 'validation': null, 'api': null, 'stories': null, 'addStory': null, 'storyTemplate': null, 'storyWizard': null, 'createStory': null, 'cloudUpload': null, 'appIconScreen': null, 'storyDetails': null, 'recordings': null, 'about': null, 'sensorSettings': null, 'logger': null, 'settings': null, 'settingsSections': null, 'exportFormats': null, 'detailsScreen': null, 'addStudy': null, 'joinStudy': null, 'sandbox': null, 'citations': null, 'studyDetail': null, 'exportScreen': null, 'tagsScreen': null, 'studiesScreen': null, 'sensors': null, 'stateAlerts': null, 'plotsScreen': null, 'deepLinks': null, 'cloudScreen': null, 'backupsScreen': null, 'healthCheck': null, 'skills': null, 'fileServer': null, 'liveActivity': null, 'stream': null, 'emojiPicker': null};
  566707:         r1 = {'logger': 'Logger', 'recordings': 'Aufnahmen', 'studies': 'Studien', 'stories': 'Geschichten', 'about': 'Über', 'settings': 'Einstellungen', 'viewSensor': 'Sensor anzeigen', 'details': 'Details', 'settingsPreview': 'Einstellungsvorschau', 'questionnaire': 'Fragebogen', 'whatsNew': 'Neuigkeiten', 'plot': 'Diagramm', 'tags': 'Tags', 'subscribe': 'Abonnieren', 'appIcon': 'App-Symbol', 'export': 'Export', 'addStudy': 'Studie hinzufügen', 'studyDetail': 'Studiendetails', 'aggregationSettings': 'Aggregationseinstellungen', 'parquetSettings': 'Parquet-Einstellungen', 'joinStudy': 'Studie beitreten', 'allSettings': 'Alle Einstellungen', 'mapSelector': 'Kartenauswahl', 'console': 'Konsole', 'cloud': 'Cloud', 'cloudRecording': 'Cloud-Aufnahme', 'cloudRecordingUpload': 'Cloud-Upload', 'storyDetails': 'Story-Details', 'addStory': 'Story hinzufügen', 'createStory': 'Story erstellen', 'storyTemplate': 'Story-Vorlage', 'storyTemplateDetails': 'Vorlagendetails', 'storyWizard': 'Story-Assistent', 'infoEditor': 'Info-Editor', 'update': 'Aktualisieren', 'createStudy': 'Studie erstellen', 'rulesEditor': 'Regeleditor', 'rulesGallery': 'Regelgalerie', 'rulesHelp': 'Regelhilfe', 'rulesSettings': 'Regeleinstellungen', 'ruleTrigger': 'Regelauslöser', 'notificationEditor': 'Benachrichtigungseditor', 'healthCheck': 'Gesundheitscheck', 'fileServer': 'Dateiserver', 'skills': 'KI & MCP', 'citations': 'Zitationen'};
  566708:         r2[0] = r1;
  566709:         r1 = {'toggleRecording': 'Aufnahme umschalten', 'toggleRecordingSubtitle': 'Aufnahme starten oder beenden', 'joinStudy': 'Studie beitreten', 'joinStudySubtitle': 'Mit Code oder QR-Code', 'dontDeleteMe': 'Warte! Lösche mich nicht!', 'problemsHelp': 'Probleme? Wir können helfen!', 'hereToHelp': 'Wir sind für Sie da'};
  566710:         r2[1] = r1;
  566711:         r1 = {'saveAsImage': 'Als Bild speichern', 'cancel': 'Abbrechen', 'ok': 'OK', 'delete': 'Löschen', 'done': 'Fertig', 'tags': 'Tags', 'export': 'Export', 'select': 'Auswählen', 'selectAll': 'Alle', 'add': 'Hinzufügen', 'later': 'Später', 'continue': 'Fortfahren', 'continueToApp': 'Weiter zur App', 'openSettings': 'Einstellungen öffnen', 'upgrade': 'Upgrade', 'error': 'Fehler', 'discard': 'Verwerfen', 'upload': 'Hochladen', 'success': 'Erfolg'};
  566712:         r2[2] = r1;
  566713:         r1 = {'activated': 'Lizenz aktiviert', 'activatedMessage': 'Ihre Lizenz wurde aktiviert'};
  566714:         r2[3] = r1;
  566715:         r1 = {'requiredField': 'Dieses Feld ist erforderlich und darf nicht leer sein.'};
~~~

#### Source line 566990 — no nearby function marker

~~~text
  566985:     r8 = r0.__d;
  566986:     r7 = 1556;
  566987:     r6 = new Array(0);
  566988:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
  566989:         r2 = {'screenTitle': null, 'quickActions': null, 'common': null, 'license': null, 'validation': null, 'api': null, 'stories': null, 'addStory': null, 'storyTemplate': null, 'storyWizard': null, 'createStory': null, 'cloudUpload': null, 'appIconScreen': null, 'storyDetails': null, 'recordings': null, 'about': null, 'sensorSettings': null, 'logger': null, 'settings': null, 'settingsSections': null, 'exportFormats': null, 'detailsScreen': null, 'addStudy': null, 'joinStudy': null, 'sandbox': null, 'citations': null, 'studyDetail': null, 'exportScreen': null, 'tagsScreen': null, 'studiesScreen': null, 'sensors': null, 'stateAlerts': null, 'plotsScreen': null, 'deepLinks': null, 'cloudScreen': null, 'backupsScreen': null, 'healthCheck': null, 'skills': null, 'fileServer': null, 'liveActivity': null, 'stream': null, 'emojiPicker': null};
  566990:         r1 = {'logger': 'Enregistreur', 'recordings': 'Captures', 'studies': 'Études', 'stories': 'Histoires', 'about': 'À propos', 'settings': 'Paramètres', 'viewSensor': 'Voir le capteur', 'details': 'Détails', 'settingsPreview': 'Aperçu des paramètres', 'questionnaire': 'Questionnaire', 'whatsNew': 'Nouveautés', 'plot': 'Graphique', 'tags': 'Tags', 'subscribe': "S'abonner", 'appIcon': "Icône de l'application", 'export': 'Exporter', 'addStudy': 'Ajouter une étude', 'studyDetail': "Détails de l'étude", 'aggregationSettings': "Paramètres d'agrégation", 'parquetSettings': 'Paramètres Parquet', 'joinStudy': 'Rejoindre une étude', 'allSettings': 'Tous les paramètres', 'mapSelector': 'Sélecteur de carte', 'console': 'Console', 'cloud': 'Cloud', 'cloudRecording': 'Enregistrement Cloud', 'cloudRecordingUpload': "Téléchargement d'enregistrement Cloud", 'storyDetails': "Détails de l'histoire", 'addStory': 'Ajouter une histoire', 'createStory': 'Créer une histoire', 'storyTemplate': "Modèle d'histoire", 'storyTemplateDetails': "Détails du modèle d'histoire", 'storyWizard': "Assistant d'histoire", 'infoEditor': "Éditeur d'infos", 'update': 'Mettre à jour', 'createStudy': 'Créer une étude', 'rulesEditor': 'Éditeur de règles', 'rulesGallery': 'Galerie de règles', 'rulesHelp': 'Aide aux règles', 'rulesSettings': 'Paramètres des règles', 'ruleTrigger': 'Déclencheur de règle', 'notificationEditor': 'Éditeur de notification', 'healthCheck': 'Bilan de santé', 'fileServer': 'Serveur de fichiers', 'skills': 'IA et MCP', 'citations': 'Citations'};
  566991:         r2[0] = r1;
  566992:         r1 = {'toggleRecording': "Basculer l'enregistrement", 'toggleRecordingSubtitle': "Démarrer ou arrêter l'enregistrement", 'joinStudy': 'Rejoindre une étude', 'joinStudySubtitle': 'Avec un code ou un QR code', 'dontDeleteMe': 'Attendez ! Ne me supprimez pas !', 'problemsHelp': 'Des problèmes ? Nous pouvons aider !', 'hereToHelp': 'Nous sommes là pour vous aider'};
  566993:         r2[1] = r1;
  566994:         r1 = {'saveAsImage': 'Enregistrer en image', 'cancel': 'Annuler', 'ok': 'OK', 'delete': 'Supprimer', 'done': 'Terminé', 'tags': 'Tags', 'export': 'Exporter', 'select': 'Sélectionner', 'selectAll': 'Tout', 'add': 'Ajouter', 'later': 'Plus tard', 'continue': 'Continuer', 'continueToApp': "Continuer vers l'app", 'openSettings': 'Ouvrir les paramètres', 'upgrade': 'Mettre à niveau', 'error': 'Erreur', 'discard': 'Abandonner', 'upload': 'Télécharger', 'success': 'Succès'};
  566995:         r2[2] = r1;
  566996:         r1 = {'activated': 'Licence activée', 'activatedMessage': 'Votre licence a été activée'};
  566997:         r2[3] = r1;
  566998:         r1 = {'requiredField': 'Ce champ est obligatoire et ne peut pas être vide.'};
~~~

#### Source line 567273 — no nearby function marker

~~~text
  567268:     r8 = r0.__d;
  567269:     r7 = 1557;
  567270:     r6 = new Array(0);
  567271:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
  567272:         r2 = {'screenTitle': null, 'quickActions': null, 'common': null, 'license': null, 'validation': null, 'api': null, 'stories': null, 'addStory': null, 'storyTemplate': null, 'storyWizard': null, 'createStory': null, 'cloudUpload': null, 'appIconScreen': null, 'storyDetails': null, 'recordings': null, 'about': null, 'sensorSettings': null, 'logger': null, 'settings': null, 'settingsSections': null, 'exportFormats': null, 'detailsScreen': null, 'addStudy': null, 'joinStudy': null, 'sandbox': null, 'citations': null, 'studyDetail': null, 'exportScreen': null, 'tagsScreen': null, 'studiesScreen': null, 'sensors': null, 'stateAlerts': null, 'plotsScreen': null, 'deepLinks': null, 'cloudScreen': null, 'backupsScreen': null, 'healthCheck': null, 'skills': null, 'fileServer': null, 'liveActivity': null, 'stream': null, 'emojiPicker': null};
  567273:         r1 = {'logger': 'Registrador', 'recordings': 'Gravações', 'studies': 'Estudos', 'stories': 'Histórias', 'about': 'Sobre', 'settings': 'Configurações', 'viewSensor': 'Visualizar Sensor', 'details': 'Detalhes', 'settingsPreview': 'Visualização de Configurações', 'questionnaire': 'Questionário', 'whatsNew': 'Novidades', 'plot': 'Gráfico', 'tags': 'Tags', 'subscribe': 'Assinar', 'appIcon': 'Ícone do App', 'export': 'Exportar', 'addStudy': 'Adicionar Estudo', 'studyDetail': 'Detalhes do Estudo', 'aggregationSettings': 'Configurações de Agregação', 'parquetSettings': 'Configurações do Parquet', 'joinStudy': 'Participar de Estudo', 'allSettings': 'Todas as Configurações', 'mapSelector': 'Seletor de Mapa', 'console': 'Console', 'cloud': 'Nuvem', 'cloudRecording': 'Gravação em Nuvem', 'cloudRecordingUpload': 'Upload de Gravação em Nuvem', 'storyDetails': 'Detalhes da História', 'addStory': 'Adicionar História', 'createStory': 'Criar História', 'storyTemplate': 'Modelo de História', 'storyTemplateDetails': 'Detalhes do Modelo de História', 'storyWizard': 'Assistente de História', 'infoEditor': 'Editor de Informações', 'update': 'Atualizar', 'createStudy': 'Criar estudo', 'rulesEditor': 'Editor de regras', 'rulesGallery': 'Galeria de regras', 'rulesHelp': 'Ajuda de regras', 'rulesSettings': 'Configurações de regras', 'ruleTrigger': 'Gatilho de regra', 'notificationEditor': 'Editor de notificação', 'healthCheck': 'Verificação de saúde', 'fileServer': 'Servidor de Arquivos', 'skills': 'IA e MCP', 'citations': 'Citações'};
  567274:         r2[0] = r1;
  567275:         r1 = {'toggleRecording': 'Alternar Gravação', 'toggleRecordingSubtitle': 'Iniciar ou Encerrar Gravação', 'joinStudy': 'Participar de Estudo', 'joinStudySubtitle': 'Com Código ou QR Code', 'dontDeleteMe': 'Espere! Não Me Exclua!', 'problemsHelp': 'Problemas? Podemos Ajudar!', 'hereToHelp': 'Estamos Aqui Para Ajudar'};
  567276:         r2[1] = r1;
  567277:         r1 = {'saveAsImage': 'Salvar como imagem', 'cancel': 'Cancelar', 'ok': 'OK', 'delete': 'Excluir', 'done': 'Concluído', 'tags': 'Tags', 'export': 'Exportar', 'select': 'Selecionar', 'selectAll': 'Tudo', 'add': 'Adicionar', 'later': 'Depois', 'continue': 'Continuar', 'continueToApp': 'Continuar para o app', 'openSettings': 'Abrir Configurações', 'upgrade': 'Atualizar', 'error': 'Erro', 'discard': 'Descartar', 'upload': 'Enviar', 'success': 'Sucesso'};
  567278:         r2[2] = r1;
  567279:         r1 = {'activated': 'Licença Ativada', 'activatedMessage': 'Sua licença foi ativada'};
  567280:         r2[3] = r1;
  567281:         r1 = {'requiredField': 'Este campo é obrigatório e não pode estar vazio.'};
~~~

#### Source line 567556 — no nearby function marker

~~~text
  567551:     r8 = r0.__d;
  567552:     r7 = 1558;
  567553:     r6 = new Array(0);
  567554:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
  567555:         r2 = {'screenTitle': null, 'quickActions': null, 'common': null, 'license': null, 'validation': null, 'api': null, 'stories': null, 'addStory': null, 'storyTemplate': null, 'storyWizard': null, 'createStory': null, 'cloudUpload': null, 'appIconScreen': null, 'storyDetails': null, 'recordings': null, 'about': null, 'sensorSettings': null, 'plotsScreen': null, 'logger': null, 'settings': null, 'settingsSections': null, 'exportFormats': null, 'detailsScreen': null, 'addStudy': null, 'joinStudy': null, 'sandbox': null, 'citations': null, 'studyDetail': null, 'exportScreen': null, 'tagsScreen': null, 'studiesScreen': null, 'sensors': null, 'stateAlerts': null, 'deepLinks': null, 'cloudScreen': null, 'backupsScreen': null, 'healthCheck': null, 'skills': null, 'fileServer': null, 'liveActivity': null, 'stream': null, 'emojiPicker': null};
  567556:         r1 = {'logger': '로거', 'recordings': '녹화', 'studies': '연구', 'stories': '스토리', 'about': '정보', 'settings': '설정', 'viewSensor': '센서 보기', 'details': '세부정보', 'settingsPreview': '설정 미리보기', 'questionnaire': '설문조사', 'whatsNew': '새로운 기능', 'plot': '그래프', 'tags': '태그', 'subscribe': '구독', 'appIcon': '앱 아이콘', 'export': '내보내기', 'addStudy': '연구 추가', 'studyDetail': '연구 상세정보', 'aggregationSettings': '집계 설정', 'parquetSettings': 'Parquet 설정', 'joinStudy': '연구 참여', 'allSettings': '모든 설정', 'mapSelector': '지도 선택기', 'console': '콘솔', 'cloud': '클라우드', 'cloudRecording': '클라우드 녹화', 'cloudRecordingUpload': '클라우드 업로드', 'storyDetails': '스토리 상세정보', 'addStory': '스토리 추가', 'createStory': '스토리 생성', 'storyTemplate': '스토리 템플릿', 'storyTemplateDetails': '템플릿 상세정보', 'storyWizard': '스토리 마법사', 'infoEditor': '정보 편집기', 'update': '업데이트', 'createStudy': '연구 만들기', 'rulesEditor': '규칙 편집기', 'rulesGallery': '규칙 갤러리', 'rulesHelp': '규칙 도움말', 'rulesSettings': '규칙 설정', 'ruleTrigger': '규칙 트리거', 'notificationEditor': '알림 편집기', 'healthCheck': '헬스 체크', 'fileServer': '파일 서버', 'skills': 'AI 및 MCP', 'citations': '인용'};
  567557:         r2[0] = r1;
  567558:         r1 = {'toggleRecording': '녹화 전환', 'toggleRecordingSubtitle': '녹화 시작 또는 종료', 'joinStudy': '연구 참여', 'joinStudySubtitle': '코드 또는 QR 코드로', 'dontDeleteMe': '기다려! 삭제하지 마세요!', 'problemsHelp': '문제가 있나요? 도와드릴게요!', 'hereToHelp': '언제든 도와드립니다'};
  567559:         r2[1] = r1;
  567560:         r1 = {'saveAsImage': '이미지로 저장', 'cancel': '취소', 'ok': '확인', 'delete': '삭제', 'done': '완료', 'tags': '태그', 'export': '내보내기', 'select': '선택', 'selectAll': '모두 선택', 'add': '추가', 'later': '나중에', 'continue': '계속', 'continueToApp': '앱으로 계속', 'openSettings': '설정 열기', 'upgrade': '업그레이드', 'error': '오류', 'discard': '폐기', 'upload': '업로드', 'success': '성공'};
  567561:         r2[2] = r1;
  567562:         r1 = {'activated': '라이선스 활성화됨', 'activatedMessage': '라이선스가 활성화되었습니다'};
  567563:         r2[3] = r1;
  567564:         r1 = {'requiredField': '이 필드는 필수이며 비워둘 수 없습니다.'};
~~~

#### Source line 567839 — no nearby function marker

~~~text
  567834:     r8 = r0.__d;
  567835:     r7 = 1559;
  567836:     r6 = new Array(0);
  567837:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
  567838:         r2 = {'screenTitle': null, 'quickActions': null, 'common': null, 'license': null, 'validation': null, 'api': null, 'stories': null, 'addStory': null, 'storyTemplate': null, 'storyWizard': null, 'createStory': null, 'cloudUpload': null, 'appIconScreen': null, 'storyDetails': null, 'recordings': null, 'about': null, 'sensorSettings': null, 'plotsScreen': null, 'logger': null, 'settings': null, 'settingsSections': null, 'exportFormats': null, 'detailsScreen': null, 'addStudy': null, 'joinStudy': null, 'sandbox': null, 'citations': null, 'studyDetail': null, 'exportScreen': null, 'tagsScreen': null, 'studiesScreen': null, 'sensors': null, 'stateAlerts': null, 'deepLinks': null, 'cloudScreen': null, 'backupsScreen': null, 'healthCheck': null, 'skills': null, 'fileServer': null, 'liveActivity': null, 'stream': null, 'emojiPicker': null};
  567839:         r1 = {'logger': 'लॉगर', 'recordings': 'रिकॉर्ड', 'studies': 'अध्ययन', 'stories': 'कहानियाँ', 'about': 'परिचय', 'settings': 'सेटिंग्स', 'viewSensor': 'सेंसर देखें', 'details': 'विवरण', 'settingsPreview': 'सेटिंग्स पूर्वावलोकन', 'questionnaire': 'प्रश्नावली', 'whatsNew': 'नया क्या है', 'plot': 'प्लॉट', 'tags': 'टैग', 'subscribe': 'सदस्यता लें', 'appIcon': 'ऐप आइकन', 'export': 'निर्यात करें', 'addStudy': 'अध्ययन जोड़ें', 'studyDetail': 'अध्ययन विवरण', 'aggregationSettings': 'एकत्रीकरण सेटिंग्स', 'parquetSettings': 'Parquet सेटिंग्स', 'joinStudy': 'अध्ययन में शामिल हों', 'allSettings': 'सभी सेटिंग्स', 'mapSelector': 'मानचित्र चयनकर्ता', 'console': 'कंसोल', 'cloud': 'क्लाउड', 'cloudRecording': 'क्लाउड रिकॉर्डिंग', 'cloudRecordingUpload': 'क्लाउड रिकॉर्डिंग अपलोड', 'storyDetails': 'स्टोरी विवरण', 'addStory': 'स्टोरी जोड़ें', 'createStory': 'स्टोरी बनाएँ', 'storyTemplate': 'स्टोरी टेम्पलेट', 'storyTemplateDetails': 'स्टोरी टेम्पलेट विवरण', 'storyWizard': 'स्टोरी विज़ार्ड', 'infoEditor': 'सूचना संपादक', 'update': 'अपडेट', 'createStudy': 'अध्ययन बनाएं', 'rulesEditor': 'नियम संपादक', 'rulesGallery': 'नियम गैलरी', 'rulesHelp': 'नियम सहायता', 'rulesSettings': 'नियम सेटिंग्स', 'ruleTrigger': 'नियम ट्रिगर', 'notificationEditor': 'सूचना संपादक', 'healthCheck': 'हेल्थ चेक', 'fileServer': 'फ़ाइल सर्वर', 'skills': 'AI और MCP', 'citations': 'उद्धरण'};
  567840:         r2[0] = r1;
  567841:         r1 = {'toggleRecording': 'रिकॉर्डिंग टॉगल करें', 'toggleRecordingSubtitle': 'रिकॉर्डिंग शुरू या समाप्त करें', 'joinStudy': 'अध्ययन में शामिल हों', 'joinStudySubtitle': 'कोड या QR कोड के साथ', 'dontDeleteMe': 'रुकें! मुझे डिलीट न करें!', 'problemsHelp': 'समस्याएं? हम मदद कर सकते हैं!', 'hereToHelp': 'हम आपकी मदद के लिए यहाँ हैं'};
  567842:         r2[1] = r1;
  567843:         r1 = {'saveAsImage': 'छवि के रूप में सहेजें', 'cancel': 'रद्द करें', 'ok': 'ठीक है', 'delete': 'डिलीट करें', 'done': 'हो गया', 'tags': 'टैग', 'export': 'निर्यात', 'select': 'चुनें', 'selectAll': 'सभी', 'add': 'जोड़ें', 'later': 'बाद में', 'continue': 'जारी रखें', 'continueToApp': 'ऐप पर जारी रखें', 'openSettings': 'सेटिंग्स खोलें', 'upgrade': 'अपग्रेड करें', 'error': 'त्रुटि', 'discard': 'खारिज करें', 'upload': 'अपलोड करें', 'success': 'सफलता'};
  567844:         r2[2] = r1;
  567845:         r1 = {'activated': 'लाइसेंस सक्रिय हो गया', 'activatedMessage': 'आपका लाइसेंस सक्रिय कर दिया गया है'};
  567846:         r2[3] = r1;
  567847:         r1 = {'requiredField': 'यह फ़ील्ड अनिवार्य है और इसे खाली नहीं छोड़ा जा सकता।'};
~~~

#### Source line 568122 — no nearby function marker

~~~text
  568117:     r8 = r0.__d;
  568118:     r7 = 1560;
  568119:     r6 = new Array(0);
  568120:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
  568121:         r2 = {'screenTitle': null, 'quickActions': null, 'common': null, 'license': null, 'validation': null, 'api': null, 'stories': null, 'addStory': null, 'storyTemplate': null, 'storyWizard': null, 'createStory': null, 'cloudUpload': null, 'appIconScreen': null, 'storyDetails': null, 'recordings': null, 'about': null, 'sensorSettings': null, 'plotsScreen': null, 'logger': null, 'settings': null, 'settingsSections': null, 'exportFormats': null, 'detailsScreen': null, 'addStudy': null, 'joinStudy': null, 'sandbox': null, 'citations': null, 'studyDetail': null, 'exportScreen': null, 'tagsScreen': null, 'studiesScreen': null, 'sensors': null, 'stateAlerts': null, 'deepLinks': null, 'cloudScreen': null, 'backupsScreen': null, 'healthCheck': null, 'skills': null, 'fileServer': null, 'liveActivity': null, 'stream': null, 'emojiPicker': null};
  568122:         r1 = {'logger': 'Ghi dữ liệu', 'recordings': 'Bản ghi', 'studies': 'Nghiên cứu', 'stories': 'Câu chuyện', 'about': 'Giới thiệu', 'settings': 'Cài đặt', 'viewSensor': 'Xem cảm biến', 'details': 'Chi tiết', 'settingsPreview': 'Xem trước cài đặt', 'questionnaire': 'Bảng câu hỏi', 'whatsNew': 'Có gì mới', 'plot': 'Biểu đồ', 'tags': 'Nhãn', 'subscribe': 'Đăng ký', 'appIcon': 'Biểu tượng ứng dụng', 'export': 'Xuất dữ liệu', 'addStudy': 'Thêm nghiên cứu', 'studyDetail': 'Chi tiết nghiên cứu', 'aggregationSettings': 'Cài đặt tổng hợp', 'parquetSettings': 'Cài đặt Parquet', 'joinStudy': 'Tham gia nghiên cứu', 'allSettings': 'Tất cả cài đặt', 'mapSelector': 'Chọn bản đồ', 'console': 'Bảng điều khiển', 'cloud': 'Đám mây', 'cloudRecording': 'Bản ghi đám mây', 'cloudRecordingUpload': 'Tải bản ghi lên đám mây', 'storyDetails': 'Chi tiết câu chuyện', 'addStory': 'Thêm câu chuyện', 'createStory': 'Tạo câu chuyện', 'storyTemplate': 'Mẫu câu chuyện', 'storyTemplateDetails': 'Chi tiết mẫu câu chuyện', 'storyWizard': 'Trình hướng dẫn câu chuyện', 'infoEditor': 'Trình chỉnh sửa thông tin', 'update': 'Cập nhật', 'createStudy': 'Tạo nghiên cứu', 'rulesEditor': 'Trình chỉnh sửa quy tắc', 'rulesGallery': 'Thư viện quy tắc', 'rulesHelp': 'Trợ giúp quy tắc', 'rulesSettings': 'Cài đặt quy tắc', 'ruleTrigger': 'Trình kích hoạt quy tắc', 'notificationEditor': 'Trình chỉnh sửa thông báo', 'healthCheck': 'Kiểm Tra Sức Khỏe', 'fileServer': 'Máy chủ tệp', 'skills': 'AI & MCP', 'citations': 'Trích dẫn'};
  568123:         r2[0] = r1;
  568124:         r1 = {'toggleRecording': 'Bật/Tắt ghi', 'toggleRecordingSubtitle': 'Bắt đầu hoặc kết thúc ghi', 'joinStudy': 'Tham gia nghiên cứu', 'joinStudySubtitle': 'Bằng mã hoặc mã QR', 'dontDeleteMe': 'Khoan! Đừng xóa tôi!', 'problemsHelp': 'Gặp vấn đề? Chúng tôi có thể giúp!', 'hereToHelp': 'Chúng tôi sẵn sàng giúp đỡ'};
  568125:         r2[1] = r1;
  568126:         r1 = {'saveAsImage': 'Lưu dưới dạng ảnh', 'cancel': 'Hủy', 'ok': 'OK', 'delete': 'Xóa', 'done': 'Xong', 'tags': 'Nhãn', 'export': 'Xuất', 'select': 'Chọn', 'selectAll': 'Tất cả', 'add': 'Thêm', 'later': 'Để sau', 'continue': 'Tiếp tục', 'continueToApp': 'Tiếp tục vào ứng dụng', 'openSettings': 'Mở cài đặt', 'upgrade': 'Nâng cấp', 'error': 'Lỗi', 'discard': 'Hủy bỏ', 'upload': 'Tải lên', 'success': 'Thành công'};
  568127:         r2[2] = r1;
  568128:         r1 = {'activated': 'Đã kích hoạt giấy phép', 'activatedMessage': 'Giấy phép của bạn đã được kích hoạt'};
  568129:         r2[3] = r1;
  568130:         r1 = {'requiredField': 'Trường này là bắt buộc và không được để trống.'};
~~~

#### Source line 568405 — no nearby function marker

~~~text
  568400:     r8 = r0.__d;
  568401:     r7 = 1561;
  568402:     r6 = new Array(0);
  568403:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
  568404:         r2 = {'screenTitle': null, 'quickActions': null, 'common': null, 'license': null, 'validation': null, 'api': null, 'stories': null, 'addStory': null, 'storyTemplate': null, 'storyWizard': null, 'createStory': null, 'cloudUpload': null, 'appIconScreen': null, 'storyDetails': null, 'recordings': null, 'about': null, 'sensorSettings': null, 'plotsScreen': null, 'logger': null, 'settings': null, 'settingsSections': null, 'exportFormats': null, 'detailsScreen': null, 'addStudy': null, 'joinStudy': null, 'sandbox': null, 'citations': null, 'studyDetail': null, 'exportScreen': null, 'tagsScreen': null, 'studiesScreen': null, 'sensors': null, 'stateAlerts': null, 'deepLinks': null, 'cloudScreen': null, 'backupsScreen': null, 'healthCheck': null, 'skills': null, 'fileServer': null, 'liveActivity': null, 'stream': null, 'emojiPicker': null};
  568405:         r1 = {'logger': 'Kaydedici', 'recordings': 'Kayıtlar', 'studies': 'Çalışmalar', 'stories': 'Hikayeler', 'about': 'Hakkında', 'settings': 'Ayarlar', 'viewSensor': 'Sensörü Görüntüle', 'details': 'Detaylar', 'settingsPreview': 'Ayar Önizleme', 'questionnaire': 'Anket', 'whatsNew': 'Yenilikler', 'plot': 'Grafik', 'tags': 'Etiketler', 'subscribe': 'Abone Ol', 'appIcon': 'Uygulama Simgesi', 'export': 'Dışa Aktar', 'addStudy': 'Çalışma Ekle', 'studyDetail': 'Çalışma Detayı', 'aggregationSettings': 'Toplama Ayarları', 'parquetSettings': 'Parquet Ayarları', 'joinStudy': 'Çalışmaya Katıl', 'allSettings': 'Tüm Ayarlar', 'mapSelector': 'Harita Seçici', 'console': 'Konsol', 'cloud': 'Bulut', 'cloudRecording': 'Bulut Kaydı', 'cloudRecordingUpload': 'Bulut Kaydı Yükleme', 'storyDetails': 'Hikaye Detayları', 'addStory': 'Hikaye Ekle', 'createStory': 'Hikaye Oluştur', 'storyTemplate': 'Hikaye Şablonu', 'storyTemplateDetails': 'Hikaye Şablonu Detayları', 'storyWizard': 'Hikaye Sihirbazı', 'infoEditor': 'Bilgi Düzenleyici', 'update': 'Güncelle', 'createStudy': 'Çalışma Oluştur', 'rulesEditor': 'Kural Düzenleyici', 'rulesGallery': 'Kural Galerisi', 'rulesHelp': 'Kural Yardımı', 'rulesSettings': 'Kural Ayarları', 'ruleTrigger': 'Kural Tetikleyici', 'notificationEditor': 'Bildirim Düzenleyici', 'healthCheck': 'Sağlık Kontrolü', 'fileServer': 'Dosya Sunucusu', 'skills': 'Yapay Zekâ ve MCP', 'citations': 'Atıflar'};
  568406:         r2[0] = r1;
  568407:         r1 = {'toggleRecording': 'Kaydı Aç/Kapat', 'toggleRecordingSubtitle': 'Kaydı Başlat veya Bitir', 'joinStudy': 'Çalışmaya Katıl', 'joinStudySubtitle': 'Kod veya QR Kodu ile', 'dontDeleteMe': 'Dur! Beni Silme!', 'problemsHelp': 'Sorun mu var? Yardımcı Olabiliriz!', 'hereToHelp': 'Yardıma Hazırız'};
  568408:         r2[1] = r1;
  568409:         r1 = {'saveAsImage': 'Resim olarak kaydet', 'cancel': 'İptal', 'ok': 'Tamam', 'delete': 'Sil', 'done': 'Bitti', 'tags': 'Etiketler', 'export': 'Dışa Aktar', 'select': 'Seç', 'selectAll': 'Tümü', 'add': 'Ekle', 'later': 'Daha Sonra', 'continue': 'Devam', 'continueToApp': 'Uygulamaya Devam Et', 'openSettings': 'Ayarları Aç', 'upgrade': 'Yükselt', 'error': 'Hata', 'discard': 'Vazgeç', 'upload': 'Yükle', 'success': 'Başarılı'};
  568410:         r2[2] = r1;
  568411:         r1 = {'activated': 'Lisans Etkinleştirildi', 'activatedMessage': 'Lisansınız etkinleştirildi'};
  568412:         r2[3] = r1;
  568413:         r1 = {'requiredField': 'Bu alan zorunludur ve boş bırakılamaz.'};
~~~

#### Source line 568688 — no nearby function marker

~~~text
  568683:     r8 = r0.__d;
  568684:     r7 = 1562;
  568685:     r6 = new Array(0);
  568686:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
  568687:         r2 = {'screenTitle': null, 'quickActions': null, 'common': null, 'license': null, 'validation': null, 'api': null, 'stories': null, 'addStory': null, 'storyTemplate': null, 'storyWizard': null, 'createStory': null, 'cloudUpload': null, 'appIconScreen': null, 'storyDetails': null, 'recordings': null, 'about': null, 'sensorSettings': null, 'plotsScreen': null, 'logger': null, 'settings': null, 'settingsSections': null, 'exportFormats': null, 'detailsScreen': null, 'addStudy': null, 'joinStudy': null, 'sandbox': null, 'citations': null, 'studyDetail': null, 'exportScreen': null, 'tagsScreen': null, 'studiesScreen': null, 'sensors': null, 'stateAlerts': null, 'deepLinks': null, 'cloudScreen': null, 'backupsScreen': null, 'healthCheck': null, 'skills': null, 'fileServer': null, 'liveActivity': null, 'stream': null, 'emojiPicker': null};
  568688:         r1 = {'logger': 'Perekam', 'recordings': 'Rekaman', 'studies': 'Studi', 'stories': 'Cerita', 'about': 'Tentang', 'settings': 'Pengaturan', 'viewSensor': 'Lihat Sensor', 'details': 'Detail', 'settingsPreview': 'Pratinjau Pengaturan', 'questionnaire': 'Kuesioner', 'whatsNew': 'Yang Baru', 'plot': 'Grafik', 'tags': 'Label', 'subscribe': 'Berlangganan', 'appIcon': 'Ikon Aplikasi', 'export': 'Ekspor', 'addStudy': 'Tambah Studi', 'studyDetail': 'Detail Studi', 'aggregationSettings': 'Pengaturan Agregasi', 'parquetSettings': 'Pengaturan Parquet', 'joinStudy': 'Gabung Studi', 'allSettings': 'Semua Pengaturan', 'mapSelector': 'Pemilih Peta', 'console': 'Konsol', 'cloud': 'Cloud', 'cloudRecording': 'Rekaman Cloud', 'cloudRecordingUpload': 'Unggah Rekaman Cloud', 'storyDetails': 'Detail Cerita', 'addStory': 'Tambah Cerita', 'createStory': 'Buat Cerita', 'storyTemplate': 'Template Cerita', 'storyTemplateDetails': 'Detail Template Cerita', 'storyWizard': 'Panduan Cerita', 'infoEditor': 'Editor Info', 'update': 'Perbarui', 'createStudy': 'Buat Studi', 'rulesEditor': 'Editor Aturan', 'rulesGallery': 'Galeri Aturan', 'rulesHelp': 'Bantuan Aturan', 'rulesSettings': 'Pengaturan Aturan', 'ruleTrigger': 'Pemicu Aturan', 'notificationEditor': 'Editor Notifikasi', 'healthCheck': 'Health Check', 'fileServer': 'Server File', 'skills': 'AI & MCP', 'citations': 'Sitasi'};
  568689:         r2[0] = r1;
  568690:         r1 = {'toggleRecording': 'Aktifkan/Nonaktifkan Rekaman', 'toggleRecordingSubtitle': 'Mulai atau Akhiri Rekaman', 'joinStudy': 'Gabung Studi', 'joinStudySubtitle': 'Dengan Kode atau Kode QR', 'dontDeleteMe': 'Tunggu! Jangan Hapus Saya!', 'problemsHelp': 'Ada Masalah? Kami Bisa Bantu!', 'hereToHelp': 'Kami Siap Membantu'};
  568691:         r2[1] = r1;
  568692:         r1 = {'saveAsImage': 'Simpan sebagai gambar', 'cancel': 'Batal', 'ok': 'OK', 'delete': 'Hapus', 'done': 'Selesai', 'tags': 'Label', 'export': 'Ekspor', 'select': 'Pilih', 'selectAll': 'Semua', 'add': 'Tambah', 'later': 'Nanti', 'continue': 'Lanjutkan', 'continueToApp': 'Lanjutkan ke Aplikasi', 'openSettings': 'Buka Pengaturan', 'upgrade': 'Tingkatkan', 'error': 'Kesalahan', 'discard': 'Buang', 'upload': 'Unggah', 'success': 'Berhasil'};
  568693:         r2[2] = r1;
  568694:         r1 = {'activated': 'Lisensi Diaktifkan', 'activatedMessage': 'Lisensi Anda telah diaktifkan'};
  568695:         r2[3] = r1;
  568696:         r1 = {'requiredField': 'Kolom ini wajib diisi dan tidak boleh kosong.'};
~~~

#### Source line 1056940 — ParquetSettingsScreen (line 1056940)

~~~text
 1056935:                 r1[0] = r4;
 1056936:                 r1 = r3.bind(r0)(r2, r1);
 1056937:                 return r1;
 1056938:             };
 1056939:             var _closure0_slot12 = r4;
 1056940:             r4 = function(a0) { // Original name: ParquetSettingsScreen, environment: r2
 1056941:                 _fun18332: for(var _fun18332_ip = 0; ; ) switch(_fun18332_ip) {
 1056942: case 0:
 1056943:                     r3 = a0;
 1056944:                     r11 = r3.navigation;
 1056945:                     var _closure1_slot0 = r11;
 1056946:                     r1 = undefined;
 1056947:                     var _closure1_slot1 = r1;
 1056948:                     var _closure1_slot2 = r1;
~~~

### Aggregation Settings

Occurrences: 4

#### Source line 222092 — options (line 222077)

~~~text
  222087:                     r17[2] = r21;
  222088:                     r17 = r20.bind(r0)(r19, r17);
  222089:                     r14[18] = r17;
  222090:                     r20 = r16.jsx;
  222091:                     r19 = r15.Screen;
  222092:                     r17 = {'name': 'Aggregation Settings', 'component': null, 'options': null};
  222093:                     r21 = _closure0_slot14;
  222094:                     r21 = r21.default;
  222095:                     r17[1] = r21;
  222096:                     r21 = function() { // Original name: options, environment: r18
  222097:                         r0 = {'title': null};
  222098:                         r1 = _closure0_slot75;
  222099:                         r3 = r1.i18n;
  222100:                         r2 = r3.t;
~~~

#### Source line 565292 — get (line 565207)

~~~text
  565287:     r8 = r0.__d;
  565288:     r7 = 1550;
  565289:     r6 = new Array(0);
  565290:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
  565291:         r2 = {'screenTitle': null, 'quickActions': null, 'common': null, 'license': null, 'validation': null, 'api': null, 'stories': null, 'addStory': null, 'storyTemplate': null, 'storyWizard': null, 'createStory': null, 'cloudUpload': null, 'appIconScreen': null, 'storyDetails': null, 'recordings': null, 'about': null, 'sensorSettings': null, 'plotsScreen': null, 'logger': null, 'settings': null, 'settingsSections': null, 'exportFormats': null, 'detailsScreen': null, 'addStudy': null, 'joinStudy': null, 'sandbox': null, 'citations': null, 'studyDetail': null, 'exportScreen': null, 'tagsScreen': null, 'studiesScreen': null, 'sensors': null, 'stateAlerts': null, 'deepLinks': null, 'cloudScreen': null, 'backupsScreen': null, 'healthCheck': null, 'skills': null, 'fileServer': null, 'liveActivity': null, 'stream': null, 'emojiPicker': null};
  565292:         r1 = {'logger': 'Logger', 'recordings': 'Recordings', 'studies': 'Studies', 'stories': 'Stories', 'about': 'About', 'settings': 'Settings', 'viewSensor': 'View Sensor', 'details': 'Details', 'settingsPreview': 'Settings Preview', 'questionnaire': 'Questionnaire', 'whatsNew': "What's New", 'healthCheck': 'Health Check', 'plot': 'Plot', 'tags': 'Tags', 'subscribe': 'Subscribe', 'appIcon': 'App Icon', 'export': 'Export', 'addStudy': 'Add Study', 'studyDetail': 'Study Detail', 'aggregationSettings': 'Aggregation Settings', 'parquetSettings': 'Parquet Settings', 'joinStudy': 'Join Study', 'allSettings': 'All Settings', 'mapSelector': 'Map Selector', 'console': 'Console', 'cloud': 'Cloud', 'cloudRecording': 'Cloud Recording', 'cloudRecordingUpload': 'Cloud Recording Upload', 'storyDetails': 'Story Details', 'addStory': 'Add Story', 'createStory': 'Create Story', 'storyTemplate': 'Story Template', 'storyTemplateDetails': 'Story Template Details', 'storyWizard': 'Story Wizard', 'infoEditor': 'Info Editor', 'update': 'Update', 'createStudy': 'Create Study', 'rulesEditor': 'Rules Editor', 'rulesGallery': 'Rules Gallery', 'rulesHelp': 'Rules Help', 'rulesSettings': 'Rules Settings', 'ruleTrigger': 'Rule Trigger', 'notificationEditor': 'Notification Editor', 'fileServer': 'File Server', 'skills': 'AI & MCP', 'citations': 'Citations'};
  565293:         r2[0] = r1;
  565294:         r1 = {'toggleRecording': 'Toggle Recording', 'toggleRecordingSubtitle': 'Start or End Recording', 'joinStudy': 'Join Study', 'joinStudySubtitle': 'With Code or QR Code', 'dontDeleteMe': "Wait! Don't Delete Me!", 'problemsHelp': 'Problems? We Can Help!', 'hereToHelp': "We're Here to Help"};
  565295:         r2[1] = r1;
  565296:         r1 = {'saveAsImage': 'Save as Image', 'cancel': 'Cancel', 'ok': 'OK', 'delete': 'Delete', 'done': 'Done', 'tags': 'Tags', 'export': 'Export', 'select': 'Select', 'selectAll': 'All', 'add': 'Add', 'later': 'Later', 'continue': 'Continue', 'continueToApp': 'Continue to App', 'openSettings': 'Open Settings', 'upgrade': 'Upgrade', 'error': 'Error', 'success': 'Success', 'discard': 'Discard', 'upload': 'Upload'};
  565297:         r2[2] = r1;
  565298:         r1 = {'activated': 'License Activated', 'activatedMessage': 'Your license has been activated'};
  565299:         r2[3] = r1;
  565300:         r1 = {'requiredField': 'This field is required and cannot be empty.'};
~~~

#### Source line 1054617 — onPress (line 1054612)

~~~text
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
~~~

#### Source line 1375791 — getExportOptions (line 1375671)

~~~text
 1375786:                     r9[1] = r14;
 1375787:                     r17 = r11.renderIf;
 1375788:                     r19 = r12.title;
 1375789:                     r18 = r10.jsx;
 1375790:                     r14 = _closure0_slot20;
 1375791:                     r13 = {'aggregateOptions': null, 'navigation': null, 'screen': 'Aggregation Settings'};
 1375792:                     r13[0] = r20;
 1375793:                     r13[1] = r15;
 1375794:                     r13 = r18.bind(r0)(r14, r13);
 1375795:                     r18 = 'Combined CSV';
 1375796:                     r1 = r19 === r18;
 1375797:                     r13 = r17.bind(r0)(r1, r13);
 1375798:                     r9[2] = r13;
 1375799:                     r11 = r11.renderIf;
~~~

### Parquet Settings

Occurrences: 4

#### Source line 222111 — options (line 222096)

~~~text
  222106:                     r17[2] = r21;
  222107:                     r17 = r20.bind(r0)(r19, r17);
  222108:                     r14[19] = r17;
  222109:                     r20 = r16.jsx;
  222110:                     r19 = r15.Screen;
  222111:                     r17 = {'name': 'Parquet Settings', 'component': null, 'options': null};
  222112:                     r21 = _closure0_slot15;
  222113:                     r21 = r21.default;
  222114:                     r17[1] = r21;
  222115:                     r21 = function() { // Original name: options, environment: r18
  222116:                         r0 = {'title': null};
  222117:                         r1 = _closure0_slot75;
  222118:                         r3 = r1.i18n;
  222119:                         r2 = r3.t;
~~~

#### Source line 565292 — get (line 565207)

~~~text
  565287:     r8 = r0.__d;
  565288:     r7 = 1550;
  565289:     r6 = new Array(0);
  565290:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
  565291:         r2 = {'screenTitle': null, 'quickActions': null, 'common': null, 'license': null, 'validation': null, 'api': null, 'stories': null, 'addStory': null, 'storyTemplate': null, 'storyWizard': null, 'createStory': null, 'cloudUpload': null, 'appIconScreen': null, 'storyDetails': null, 'recordings': null, 'about': null, 'sensorSettings': null, 'plotsScreen': null, 'logger': null, 'settings': null, 'settingsSections': null, 'exportFormats': null, 'detailsScreen': null, 'addStudy': null, 'joinStudy': null, 'sandbox': null, 'citations': null, 'studyDetail': null, 'exportScreen': null, 'tagsScreen': null, 'studiesScreen': null, 'sensors': null, 'stateAlerts': null, 'deepLinks': null, 'cloudScreen': null, 'backupsScreen': null, 'healthCheck': null, 'skills': null, 'fileServer': null, 'liveActivity': null, 'stream': null, 'emojiPicker': null};
  565292:         r1 = {'logger': 'Logger', 'recordings': 'Recordings', 'studies': 'Studies', 'stories': 'Stories', 'about': 'About', 'settings': 'Settings', 'viewSensor': 'View Sensor', 'details': 'Details', 'settingsPreview': 'Settings Preview', 'questionnaire': 'Questionnaire', 'whatsNew': "What's New", 'healthCheck': 'Health Check', 'plot': 'Plot', 'tags': 'Tags', 'subscribe': 'Subscribe', 'appIcon': 'App Icon', 'export': 'Export', 'addStudy': 'Add Study', 'studyDetail': 'Study Detail', 'aggregationSettings': 'Aggregation Settings', 'parquetSettings': 'Parquet Settings', 'joinStudy': 'Join Study', 'allSettings': 'All Settings', 'mapSelector': 'Map Selector', 'console': 'Console', 'cloud': 'Cloud', 'cloudRecording': 'Cloud Recording', 'cloudRecordingUpload': 'Cloud Recording Upload', 'storyDetails': 'Story Details', 'addStory': 'Add Story', 'createStory': 'Create Story', 'storyTemplate': 'Story Template', 'storyTemplateDetails': 'Story Template Details', 'storyWizard': 'Story Wizard', 'infoEditor': 'Info Editor', 'update': 'Update', 'createStudy': 'Create Study', 'rulesEditor': 'Rules Editor', 'rulesGallery': 'Rules Gallery', 'rulesHelp': 'Rules Help', 'rulesSettings': 'Rules Settings', 'ruleTrigger': 'Rule Trigger', 'notificationEditor': 'Notification Editor', 'fileServer': 'File Server', 'skills': 'AI & MCP', 'citations': 'Citations'};
  565293:         r2[0] = r1;
  565294:         r1 = {'toggleRecording': 'Toggle Recording', 'toggleRecordingSubtitle': 'Start or End Recording', 'joinStudy': 'Join Study', 'joinStudySubtitle': 'With Code or QR Code', 'dontDeleteMe': "Wait! Don't Delete Me!", 'problemsHelp': 'Problems? We Can Help!', 'hereToHelp': "We're Here to Help"};
  565295:         r2[1] = r1;
  565296:         r1 = {'saveAsImage': 'Save as Image', 'cancel': 'Cancel', 'ok': 'OK', 'delete': 'Delete', 'done': 'Done', 'tags': 'Tags', 'export': 'Export', 'select': 'Select', 'selectAll': 'All', 'add': 'Add', 'later': 'Later', 'continue': 'Continue', 'continueToApp': 'Continue to App', 'openSettings': 'Open Settings', 'upgrade': 'Upgrade', 'error': 'Error', 'success': 'Success', 'discard': 'Discard', 'upload': 'Upload'};
  565297:         r2[2] = r1;
  565298:         r1 = {'activated': 'License Activated', 'activatedMessage': 'Your license has been activated'};
  565299:         r2[3] = r1;
  565300:         r1 = {'requiredField': 'This field is required and cannot be empty.'};
~~~

#### Source line 1057058 — onPress (line 1057053)

~~~text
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
~~~

#### Source line 1375802 — getExportOptions (line 1375671)

~~~text
 1375797:                     r13 = r17.bind(r0)(r1, r13);
 1375798:                     r9[2] = r13;
 1375799:                     r11 = r11.renderIf;
 1375800:                     r13 = r12.title;
 1375801:                     r12 = r10.jsx;
 1375802:                     r10 = {'aggregateOptions': null, 'navigation': null, 'screen': 'Parquet Settings'};
 1375803:                     r10[0] = r16;
 1375804:                     r10[1] = r15;
 1375805:                     r10 = r12.bind(r0)(r14, r10);
 1375806:                     r12 = 'Parquet in Zip File';
 1375807:                     r1 = r13 === r12;
 1375808:                     r10 = r11.bind(r0)(r1, r10);
 1375809:                     r9[3] = r10;
 1375810:                     r6[1] = r9;
~~~

### AGGREGATION_OPTION

Occurrences: 9

#### Source line 1060650 — makePath (line 1060597)

~~~text
 1060645: case 108:
 1060646:                             r4 = 'DEVICE_ID';
 1060647:                             if(!(r5 !== r4)) { _fun28266_ip = 207; continue _fun28266 }
 1060648: case 116:
 1060649:                             r1 = undefined;
 1060650:                             r4 = 'AGGREGATION_OPTION';
 1060651:                             if(!(r5 === r4)) { _fun28266_ip = 423; continue _fun28266 }
 1060652: case 129:
 1060653:                             r4 = r2.resamplingInterval;
 1060654:                             r8 = '-';
 1060655:                             r5 = r4 + r8;
 1060656:                             r4 = r2.numericalGrouping;
 1060657:                             r4 = r5 + r4;
 1060658:                             r5 = r2.categoricalGrouping;
~~~

#### Source line 1067604 — getFormatOptions (line 1067481)

~~~text
 1067599:             r3[14] = r4;
 1067600:             r4 = {'sequence': null, 'id': 'DATETIME_UTC_EPOCH'};
 1067601:             r5 = ['DATETIME_UTC_EPOCH'];
 1067602:             r4[0] = r5;
 1067603:             r3[15] = r4;
 1067604:             r4 = {'sequence': null, 'id': 'DATETIME_UTC_FORMATTED-AGGREGATION_OPTION'};
 1067605:             r5 = ['DATETIME_UTC_FORMATTED', 'AGGREGATION_OPTION'];
 1067606:             r4[0] = r5;
 1067607:             r3[16] = r4;
 1067608:             r4 = {'sequence': null, 'id': 'RECORDING_NAME-AGGREGATION_OPTION'};
 1067609:             r5 = ['RECORDING_NAME', 'AGGREGATION_OPTION'];
 1067610:             r4[0] = r5;
 1067611:             r3[17] = r4;
 1067612:             var _closure0_slot32 = r3;
~~~

#### Source line 1067605 — getFormatOptions (line 1067481)

~~~text
 1067600:             r4 = {'sequence': null, 'id': 'DATETIME_UTC_EPOCH'};
 1067601:             r5 = ['DATETIME_UTC_EPOCH'];
 1067602:             r4[0] = r5;
 1067603:             r3[15] = r4;
 1067604:             r4 = {'sequence': null, 'id': 'DATETIME_UTC_FORMATTED-AGGREGATION_OPTION'};
 1067605:             r5 = ['DATETIME_UTC_FORMATTED', 'AGGREGATION_OPTION'];
 1067606:             r4[0] = r5;
 1067607:             r3[16] = r4;
 1067608:             r4 = {'sequence': null, 'id': 'RECORDING_NAME-AGGREGATION_OPTION'};
 1067609:             r5 = ['RECORDING_NAME', 'AGGREGATION_OPTION'];
 1067610:             r4[0] = r5;
 1067611:             r3[17] = r4;
 1067612:             var _closure0_slot32 = r3;
 1067613:             r1 = r1.default;
~~~

#### Source line 1067608 — getFormatOptions (line 1067481)

~~~text
 1067603:             r3[15] = r4;
 1067604:             r4 = {'sequence': null, 'id': 'DATETIME_UTC_FORMATTED-AGGREGATION_OPTION'};
 1067605:             r5 = ['DATETIME_UTC_FORMATTED', 'AGGREGATION_OPTION'];
 1067606:             r4[0] = r5;
 1067607:             r3[16] = r4;
 1067608:             r4 = {'sequence': null, 'id': 'RECORDING_NAME-AGGREGATION_OPTION'};
 1067609:             r5 = ['RECORDING_NAME', 'AGGREGATION_OPTION'];
 1067610:             r4[0] = r5;
 1067611:             r3[17] = r4;
 1067612:             var _closure0_slot32 = r3;
 1067613:             r1 = r1.default;
 1067614:             r1 = r1.fs;
 1067615:             r1 = r1.dirs;
 1067616:             r1 = r1.DocumentDir;
~~~

#### Source line 1067609 — getFormatOptions (line 1067481)

~~~text
 1067604:             r4 = {'sequence': null, 'id': 'DATETIME_UTC_FORMATTED-AGGREGATION_OPTION'};
 1067605:             r5 = ['DATETIME_UTC_FORMATTED', 'AGGREGATION_OPTION'];
 1067606:             r4[0] = r5;
 1067607:             r3[16] = r4;
 1067608:             r4 = {'sequence': null, 'id': 'RECORDING_NAME-AGGREGATION_OPTION'};
 1067609:             r5 = ['RECORDING_NAME', 'AGGREGATION_OPTION'];
 1067610:             r4[0] = r5;
 1067611:             r3[17] = r4;
 1067612:             var _closure0_slot32 = r3;
 1067613:             r1 = r1.default;
 1067614:             r1 = r1.fs;
 1067615:             r1 = r1.dirs;
 1067616:             r1 = r1.DocumentDir;
 1067617:             var _closure0_slot33 = r1;
~~~

#### Source line 1374180 — onPress (line 1374174)

~~~text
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
~~~

#### Source line 1374333 — onPress (line 1374327)

~~~text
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
~~~

#### Source line 1375395 — NamingPatternToken (line 1375384)

~~~text
 1375390:                     if(!(typeof r1 !== 'object')) { _fun20989_ip = 32; continue _fun20989 }
 1375391: case 24:
 1375392:                     r14 = 'Trying to call a non-function';
 1375393:                     r1 = throwTypeError(r15);
 1375394: case 32:
 1375395:                     r8 = {'RECORDING_NAME': null, 'DATETIME_LOCAL_FORMATTED': null, 'DATETIME_UTC_FORMATTED': null, 'DEVICE_ID': null, 'PLATFORM': null, 'DATETIME_UTC_EPOCH': null, 'AGGREGATION_OPTION': null};
 1375396:                     r1 = _closure0_slot6;
 1375397:                     r5 = r1.i18n;
 1375398:                     r3 = r5.t;
 1375399:                     r2 = 'exportScreen.tokens.name';
 1375400:                     r2 = r3.bind(r5)(r2);
 1375401:                     r8[0] = r2;
 1375402:                     r5 = r1.i18n;
 1375403:                     r3 = r5.t;
~~~

#### Source line 1375888 — getTokenTitleToReadable (line 1375885)

~~~text
 1375883:             r2 = 'NamingPatternTokens';
 1375884:             r4['displayName'] = r2;
 1375885:             r2 = function() { // Original name: getTokenTitleToReadable, environment: r3
 1375886:             };
 1375887:             var _closure0_slot25 = r2;
 1375888:             r2 = {'RECORDING_NAME': 'file', 'DATETIME_LOCAL_FORMATTED': 'clock', 'DATETIME_UTC_FORMATTED': 'clock', 'DEVICE_ID': 'mobile-alt', 'PLATFORM': 'mobile-alt', 'DATETIME_UTC_EPOCH': 'clock', 'AGGREGATION_OPTION': 'lightbulb'};
 1375889:             var _closure0_slot26 = r2;
 1375890:             return r1;
 1375891:         }
 1375892:     };
 1375893:     r3 = r8.bind(r2)(r3, r7, r6);
 1375894:     r8 = r0.__d;
 1375895:     r7 = 2921;
 1375896:     r6 = [53, 295, 615, 2403, 1563, 2922, 230];
~~~

### PARQUET_FORMAT

Occurrences: 7

#### Source line 573704 — get (line 573699)

~~~text
  573699:             r4 = function() { // Original name: get, environment: r3
  573700:                 r0 = _closure0_slot69;
  573701:                 return r0;
  573702:             };
  573703:             r7[1] = r4;
  573704:             r4 = 'PARQUET_FORMAT';
  573705:             r4 = r8.bind(r10)(r6, r4, r7);
  573706:             r4 = function(a0) { // Original name: getParquetPrecision
  573707:                 _fun13822: for(var _fun13822_ip = 0; ; ) switch(_fun13822_ip) {
  573708: case 0:
  573709:                     r3 = a0;
  573710:                     r0 = null;
  573711:                     r1 = r3 == r0;
  573712:                     r2 = undefined;
~~~

#### Source line 1062019 — no nearby function marker

~~~text
 1062014:                                                             r49 = _closure1_slot1;
 1062015:                                                             if(!(r49 !== r31)) { _fun39997_ip = 2634; continue _fun39997 }
 1062016: case 2370:
 1062017:                                                             r50 = _closure1_slot1;
 1062018:                                                             r49 = _closure0_slot18;
 1062019:                                                             r49 = r49.PARQUET_FORMAT;
 1062020:                                                             if(!(r50 !== r49)) { _fun39997_ip = 2584; continue _fun39997 }
 1062021: case 2395:
 1062022:                                                             r50 = _closure2_slot8;
 1062023:                                                             r52 = _closure1_slot1;
 1062024:                                                             r51 = r50;
 1062025:                                                             if(!(r52 !== r32)) { _fun39997_ip = 2491; continue _fun39997 }
 1062026: case 2414:
 1062027:                                                             r54 = _env_r51_slot2;
~~~

#### Source line 1062280 — no nearby function marker

~~~text
 1062275:                                             r22 = _closure1_slot1;
 1062276:                                             if(!(r22 !== r14)) { _fun39578_ip = 623; continue _fun39578 }
 1062277: case 544:
 1062278:                                             r22 = _closure1_slot1;
 1062279:                                             r21 = _closure1_slot18;
 1062280:                                             r21 = r21.PARQUET_FORMAT;
 1062281:                                             if(!(r22 !== r21)) { _fun39578_ip = 623; continue _fun39578 }
 1062282: case 566:
 1062283:                                             r21 = _closure2_slot1;
 1062284:                                             r22 = _closure2_slot2;
 1062285:                                             r23 = _closure1_slot9;
 1062286:                                             r22 = r23.push;
 1062287:                                             r24 = _closure1_slot1;
 1062288:                                             r21 = r16.HermesInternal;
~~~

#### Source line 1062707 — no nearby function marker

~~~text
 1062702:                                                 r2 = '/';
 1062703:                                                 r5 = '';
 1062704:                                                 r0 = a0;
 1062705:                                                 r2 = r3.bind(r5)(r4, r2, r0);
 1062706:                                                 r0 = _env_r1_slot18;
 1062707:                                                 r3 = r0.PARQUET_FORMAT;
 1062708:                                                 r0 = ['.json', '.zip', '.csv', '.xlsx', '.kml', '.sqlite'];
 1062709:                                                 r0[6] = r3;
 1062710:                                                 r3 = r0;
 1062711:                                                 r4 = r3[Symbol.iterator];
 1062712:                                                 r3 = r4().next;
 1062713:                                                 r0 = undefined;
 1062714: case 70:
 1062715:                                                 r7 = r3;
~~~

#### Source line 1067512 — getFormatOptions (line 1067481)

~~~text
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
~~~

#### Source line 1147524 — DetailSection (line 1147432)

~~~text
 1147519:                     r3 = r7 === r6;
 1147520: case 374:
 1147521:                     r6 = '.csv';
 1147522:                     if(!(r43 !== r6)) { _fun18507_ip = 451; continue _fun18507 }
 1147523: case 382:
 1147524:                     r6 = r20.PARQUET_FORMAT;
 1147525:                     r41 = undefined;
 1147526:                     if(!(r43 === r6)) { _fun18507_ip = 548; continue _fun18507 }
 1147527: case 397:
 1147528:                     r6 = r20.getParquetPrecision;
 1147529:                     r12 = r6.bind(r1)(r29);
 1147530:                     r6 = r20.getParquetCompression;
 1147531:                     r59 = r6.bind(r1)(r29);
 1147532:                     r6 = r32.HermesInternal;
~~~

#### Source line 1374393 — onPress (line 1374327)

~~~text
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
~~~

## Navigation API calls inside ExportScreen

Scanned source lines 1374671–1379670; found 9 navigation-like call lines.

### Source line 1375174

~~~text
 1375167:                     r18 = r24.jsx;
 1375168:                     r17 = r22.TouchableOpacity;
 1375169:                     r14 = {'disabled': null, 'onPress': null, 'children': null};
 1375170:                     r4 = r26 !== r4;
 1375171:                     r14[0] = r4;
 1375172:                     r20 = function() { // Original name: onPress, environment: r19
 1375173:                         r2 = _closure1_slot0;
 1375174:                         r1 = r2.navigate;
 1375175:                         r0 = 'File Server';
 1375176:                         r0 = r1.bind(r2)(r0);
 1375177:                         return r0;
 1375178:                     };
 1375179:                     r14[1] = r20;
 1375180:                     r25 = r24.jsxs;
 1375181:                     r21 = r22.View;
 1375182:                     r20 = {'style': null, 'children': null};
 1375183:                     r31 = {'flexDirection': 'row', 'alignItems': 'center', 'justifyContent': 'center', 'width': '90%', 'alignSelf': 'center', 'marginBottom': 10};
 1375184:                     r20[0] = r31;
~~~

### Source line 1375256

~~~text
 1375249:                         r17 = undefined;
 1375250:                         r16 = r8;
 1375251:                         r11 = r5;
 1375252:                         r3 = r18[r9](r17, r16, r15, r14, r13, r12, r11, r10);
 1375253:                         r2 = r3.then;
 1375254:                         r1 = function() { // Environment: r1
 1375255:                             r2 = _closure1_slot0;
 1375256:                             r1 = r2.goBack;
 1375257:                             r1 = r1.bind(r2)();
 1375258:                             r0 = undefined;
 1375259:                             return r0;
 1375260:                         };
 1375261:                         r1 = r2.bind(r3)(r1);
 1375262:                         return r0;
 1375263:                     };
 1375264:                     r15[1] = r19;
 1375265:                     r21 = r24.jsx;
 1375266:                     r20 = r22.View;
~~~

### Source line 1376021

~~~text
 1376014:                             r4 = r4.bind(r5)(r3);
 1376015:                             r3 = r4.forEach;
 1376016:                             r2 = function(a0) { // Environment: r2
 1376017:                                 _fun35745: for(var _fun35745_ip = 0; ; ) switch(_fun35745_ip) {
 1376018: case 0:
 1376019:                                     r8 = a0;
 1376020:                                     r5 = _closure1_slot1;
 1376021:                                     r4 = r8.replace;
 1376022:                                     r7 = '';
 1376023:                                     r6 = ' ';
 1376024:                                     r9 = r4.bind(r8)(r6, r7);
 1376025:                                     r4 = 'Enabled';
 1376026:                                     r10 = r9 + r4;
 1376027:                                     r9 = _closure1_slot0;
 1376028:                                     r3 = _closure2_slot0;
 1376029:                                     r4 = r9[r3];
 1376030:                                     r4 = r4[r8];
 1376031:                                     r0 = null;
~~~

### Source line 1376045

~~~text
 1376038: case 74:
 1376039:                                     r4 = 'No';
 1376040:                                     if(!r11) { _fun35745_ip = 85; continue _fun35745 }
 1376041: case 81:
 1376042:                                     r4 = 'Yes';
 1376043: case 85:
 1376044:                                     r5[r10] = r4;
 1376045:                                     r4 = r8.replace;
 1376046:                                     r6 = r4.bind(r8)(r6, r7);
 1376047:                                     r4 = 'SamplingGap';
 1376048:                                     r4 = r6 + r4;
 1376049:                                     r6 = global;
 1376050:                                     r7 = r6.JSON;
 1376051:                                     r6 = r7.stringify;
 1376052:                                     r3 = r9[r3];
 1376053:                                     r8 = r3[r8];
 1376054:                                     r0 = r8 == r0;
 1376055:                                     r3 = undefined;
~~~

### Source line 1376624

~~~text
 1376617:                             r0 = 0;
 1376618:                             r6 = r0 < r10;
 1376619:                             r4 = 1;
 1376620:                             r5 = 50;
 1376621:                             r1 = 0;
 1376622:                             if(!r6) { _fun30000_ip = 109; continue _fun30000 }
 1376623: case 46:
 1376624:                             r10 = r9.push;
 1376625:                             r10 = r10.bind(r9)(r0);
 1376626:                             r10 = _closure1_slot6;
 1376627:                             r10 = r10[r1];
 1376628:                             r3 = r1;
 1376629:                             r2 = r0;
 1376630:                             r6 = r5;
 1376631:                             if(!r10) { _fun30000_ip = 80; continue _fun30000 }
 1376632: case 76:
 1376633:                             r6 = _closure0_slot50;
 1376634: case 80:
~~~

### Source line 1377358

~~~text
 1377351:                 r13 = r12.default;
 1377352:                 r13 = r13.regularFont;
 1377353:                 r11[3] = r13;
 1377354:                 r4[0] = r11;
 1377355:                 r11 = global;
 1377356:                 r14 = r11.Date;
 1377357:                 r13 = r11.parseInt;
 1377358:                 r16 = r17.replace;
 1377359:                 r15 = '';
 1377360:                 r11 = '.jpg';
 1377361:                 r11 = r16.bind(r17)(r11, r15);
 1377362:                 r0 = undefined;
 1377363:                 r19 = r13.bind(r0)(r11);
 1377364:                 r13 = Object.create(r14.prototype);
 1377365:                 r20 = r13;
 1377366:                 r11 = new r21[r14](r20, r19);
 1377367:                 r13 = r11 instanceof Object ? r11 : r13;
 1377368:                 r11 = r13.toLocaleString;
~~~

### Source line 1377858

~~~text
 1377851:                             };
 1377852:                             r6 = r4.bind(r5)(r3);
 1377853:                             r3 = r6.length;
 1377854:                             r0 = 0;
 1377855:                             if(!(!(r3 > r0))) { _fun30015_ip = 104; continue _fun30015 }
 1377856: case 85:
 1377857:                             r3 = _closure1_slot0;
 1377858:                             r2 = r3.pop;
 1377859:                             r0 = 1;
 1377860:                             r2 = r2.bind(r3)(r0);
 1377861:                             return r1;
 1377862: case 104:
 1377863:                             r2 = _closure0_slot11;
 1377864:                             r5 = r2.Alert;
 1377865:                             r4 = r5.alert;
 1377866:                             r3 = r6.map;
 1377867:                             r2 = function(a0) {
 1377868:                                 r0 = a0;
~~~

### Source line 1379205

~~~text
 1379198:                                         r7 = _env_r5_slot6;
 1379199:                                         r8 = r7 - r14;
 1379200:                                         r7 = _env_r5_slot5;
 1379201:                                         r7 = r8 % r7;
 1379202:                                         if(!(r7 !== r12)) { _fun39107_ip = 132; continue _fun39107 }
 1379203: case 114:
 1379204:                                         r8 = _env_r5_slot4;
 1379205:                                         r7 = r8.push;
 1379206:                                         r5 = _env_r5_slot3;
 1379207:                                         r5 = r7.bind(r8)(r5);
 1379208: case 132:
 1379209:                                         r7 = _closure3_slot0;
 1379210:                                         r8 = _closure3_slot1;
 1379211:                                         r5 = _env_r7_slot7;
 1379212:                                         r5 = r5 < r14;
 1379213:                                         _env_r7_slot9 = r5;
 1379214:                                         r10 = _closure2_slot8;
 1379215:                                         r13 = _closure1_slot60;
~~~

### Source line 1379467

~~~text
 1379460:                                                         r16 = _env_r15_slot5;
 1379461:                                                         r16 = r17 % r16;
 1379462:                                                         if(!(r16 === r13)) { _fun39961_ip = 430; continue _fun39961 }
 1379463: case 306:
 1379464:                                                         r17 = _closure4_slot4;
 1379465:                                                         r16 = _closure4_slot5;
 1379466:                                                         r19 = _env_r16_slot4;
 1379467:                                                         r18 = r19.push;
 1379468:                                                         r17 = _env_r17_slot3;
 1379469:                                                         r17 = r18.bind(r19)(r17);
 1379470:                                                         r17 = _env_r16_slot4;
 1379471:                                                         r17 = r17.length;
 1379472:                                                         r16 = _env_r16_slot1;
 1379473:                                                         if(!(r17 > r16)) { _fun39961_ip = 395; continue _fun39961 }
 1379474: case 349:
 1379475:                                                         r17 = _closure4_slot5;
 1379476:                                                         r16 = _env_r17_slot0;
 1379477:                                                         if(r16) { _fun39961_ip = 404; continue _fun39961 }
~~~

## Focused child-route and option references in ExportScreen

Found 7 matching source lines in the ExportScreen window.

### Source line 1375243

~~~text
 1375238:                         r8 = _closure1_slot8;
 1375239:                         r3 = _closure1_slot6;
 1375240:                         r15 = r3.format;
 1375241:                         r14 = r3.name;
 1375242:                         r2 = _closure0_slot10;
 1375243:                         r2 = r2.getAggregationFromState;
 1375244:                         r5 = _closure1_slot1;
 1375245:                         r0 = undefined;
 1375246:                         r13 = r2.bind(r0)(r5);
 1375247:                         r12 = _closure1_slot5;
 1375248:                         r10 = _closure1_slot2;
 1375249:                         r17 = undefined;
 1375250:                         r16 = r8;
 1375251:                         r11 = r5;
~~~

### Source line 1375395

~~~text
 1375390:                     if(!(typeof r1 !== 'object')) { _fun20989_ip = 32; continue _fun20989 }
 1375391: case 24:
 1375392:                     r14 = 'Trying to call a non-function';
 1375393:                     r1 = throwTypeError(r15);
 1375394: case 32:
 1375395:                     r8 = {'RECORDING_NAME': null, 'DATETIME_LOCAL_FORMATTED': null, 'DATETIME_UTC_FORMATTED': null, 'DEVICE_ID': null, 'PLATFORM': null, 'DATETIME_UTC_EPOCH': null, 'AGGREGATION_OPTION': null};
 1375396:                     r1 = _closure0_slot6;
 1375397:                     r5 = r1.i18n;
 1375398:                     r3 = r5.t;
 1375399:                     r2 = 'exportScreen.tokens.name';
 1375400:                     r2 = r3.bind(r5)(r2);
 1375401:                     r8[0] = r2;
 1375402:                     r5 = r1.i18n;
 1375403:                     r3 = r5.t;
~~~

### Source line 1375685

~~~text
 1375680:                     r12 = r2.option;
 1375681:                     r28 = r2.accentColor;
 1375682:                     r15 = r2.navigation;
 1375683:                     r27 = r2.subscription;
 1375684:                     r20 = r2.aggregateOptions;
 1375685:                     r16 = r2.parquetOptions;
 1375686:                     r10 = _closure0_slot15;
 1375687:                     r4 = r10.jsxs;
 1375688:                     r14 = _closure0_slot4;
 1375689:                     r3 = r14.View;
 1375690:                     r2 = {'style': null, 'children': null};
 1375691:                     r5 = {'flexDirection': 'row', 'alignItems': 'center', 'marginBottom': 12};
 1375692:                     r2[0] = r5;
 1375693:                     r7 = r10.jsx;
~~~

### Source line 1375791

~~~text
 1375786:                     r9[1] = r14;
 1375787:                     r17 = r11.renderIf;
 1375788:                     r19 = r12.title;
 1375789:                     r18 = r10.jsx;
 1375790:                     r14 = _closure0_slot20;
 1375791:                     r13 = {'aggregateOptions': null, 'navigation': null, 'screen': 'Aggregation Settings'};
 1375792:                     r13[0] = r20;
 1375793:                     r13[1] = r15;
 1375794:                     r13 = r18.bind(r0)(r14, r13);
 1375795:                     r18 = 'Combined CSV';
 1375796:                     r1 = r19 === r18;
 1375797:                     r13 = r17.bind(r0)(r1, r13);
 1375798:                     r9[2] = r13;
 1375799:                     r11 = r11.renderIf;
~~~

### Source line 1375802

~~~text
 1375797:                     r13 = r17.bind(r0)(r1, r13);
 1375798:                     r9[2] = r13;
 1375799:                     r11 = r11.renderIf;
 1375800:                     r13 = r12.title;
 1375801:                     r12 = r10.jsx;
 1375802:                     r10 = {'aggregateOptions': null, 'navigation': null, 'screen': 'Parquet Settings'};
 1375803:                     r10[0] = r16;
 1375804:                     r10[1] = r15;
 1375805:                     r10 = r12.bind(r0)(r14, r10);
 1375806:                     r12 = 'Parquet in Zip File';
 1375807:                     r1 = r13 === r12;
 1375808:                     r10 = r11.bind(r0)(r1, r10);
 1375809:                     r9[3] = r10;
 1375810:                     r6[1] = r9;
~~~

### Source line 1375806

~~~text
 1375801:                     r12 = r10.jsx;
 1375802:                     r10 = {'aggregateOptions': null, 'navigation': null, 'screen': 'Parquet Settings'};
 1375803:                     r10[0] = r16;
 1375804:                     r10[1] = r15;
 1375805:                     r10 = r12.bind(r0)(r14, r10);
 1375806:                     r12 = 'Parquet in Zip File';
 1375807:                     r1 = r13 === r12;
 1375808:                     r10 = r11.bind(r0)(r1, r10);
 1375809:                     r9[3] = r10;
 1375810:                     r6[1] = r9;
 1375811:                     r6 = r8.bind(r0)(r7, r6);
 1375812:                     r5[1] = r6;
 1375813:                     r2[1] = r5;
 1375814:                     r2 = r4.bind(r0)(r3, r2);
~~~

### Source line 1375888

~~~text
 1375883:             r2 = 'NamingPatternTokens';
 1375884:             r4['displayName'] = r2;
 1375885:             r2 = function() { // Original name: getTokenTitleToReadable, environment: r3
 1375886:             };
 1375887:             var _closure0_slot25 = r2;
 1375888:             r2 = {'RECORDING_NAME': 'file', 'DATETIME_LOCAL_FORMATTED': 'clock', 'DATETIME_UTC_FORMATTED': 'clock', 'DEVICE_ID': 'mobile-alt', 'PLATFORM': 'mobile-alt', 'DATETIME_UTC_EPOCH': 'clock', 'AGGREGATION_OPTION': 'lightbulb'};
 1375889:             var _closure0_slot26 = r2;
 1375890:             return r1;
 1375891:         }
 1375892:     };
 1375893:     r3 = r8.bind(r2)(r3, r7, r6);
 1375894:     r8 = r0.__d;
 1375895:     r7 = 2921;
 1375896:     r6 = [53, 295, 615, 2403, 1563, 2922, 230];
~~~

## Interpretation boundary

- The ExportScreen entry route is statically closed by the dedicated proof above: the shared AggregationOptions press handler calls navigation.navigate(screen), with exact screen props for both advanced routes.
- The child-return action remains runtime/platform-open because the entry component does not implement a back dispatch; the beforeRemove action is supplied by the navigation runtime.
- Do not infer POP, GO_BACK, REMOVE or RESET from the presence of a back button alone.

