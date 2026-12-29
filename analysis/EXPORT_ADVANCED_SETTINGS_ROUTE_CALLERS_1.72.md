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

## ExportScreen dependency-module continuation

### Module registration marker at source line 1375895

~~~text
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
 1376950:                         r7 = _closure1_slot7;
 1376951:                         r1[0] = r7;
 1376952:                         r7 = _closure1_slot6;
 1376953:                         r7 = r7[r4];
 1376954:                         r1[1] = r7;
 1376955:                         r1[2] = r6;
 1376956:                         r5 = _closure1_slot0;
 1376957:                         r1[3] = r5;
 1376958:                         r1[4] = r4;
 1376959:                         r0 = undefined;
 1376960:                         r1 = r3.bind(r0)(r2, r1);
 1376961:                         return r1;
 1376962:                     };
 1376963:                     r14[5] = r18;
 1376964:                     r17 = function() { // Original name: ListFooterComponent, environment: r17
 1376965:                         r1 = _closure0_slot39;
 1376966:                         r3 = r1.jsx;
 1376967:                         r1 = _closure0_slot11;
 1376968:                         r2 = r1.Text;
 1376969:                         r1 = {'style': null, 'children': null};
 1376970:                         r5 = {'fontSize': 15, 'textAlign': 'center', 'color': null, 'paddingTop': 20, 'paddingBottom': 50, 'fontFamily': null};
 1376971:                         r6 = _closure0_slot25;
 1376972:                         r7 = r6.default;
 1376973:                         r7 = r7.lightgrey1;
 1376974:                         r5[2] = r7;
 1376975:                         r6 = r6.default;
 1376976:                         r6 = r6.regularFont;
 1376977:                         r5[5] = r6;
 1376978:                         r1[0] = r5;
 1376979:                         r4 = _closure0_slot23;
 1376980:                         r7 = r4.i18n;
 1376981:                         r6 = r7.t;
 1376982:                         r5 = {'count': null};
 1376983:                         r4 = _closure1_slot4;
 1376984:                         r4 = r4.length;
 1376985:                         r5[0] = r4;
 1376986:                         r4 = 'plotsScreen.showingFiles';
 1376987:                         r4 = r6.bind(r7)(r4, r5);
 1376988:                         r1[1] = r4;
 1376989:                         r0 = undefined;
 1376990:                         r1 = r3.bind(r0)(r2, r1);
 1376991:                         return r1;
 1376992:                     };
 1376993:                     r14[6] = r17;
 1376994:                     r14 = r16.bind(r2)(r15, r14);
 1376995:                     r12[1] = r14;
 1376996:                     r4[1] = r12;
 1376997:                     r4 = r6.bind(r2)(r5, r4);
 1376998:                     return r4;
 1376999: case 789:
 1377000:                     r6 = r11.jsx;
 1377001:                     r4 = _closure0_slot11;
 1377002:                     r5 = r4.View;
 1377003:                     r4 = {'style': null, 'children': null};
 1377004:                     r12 = {'backgroundColor': null, 'height': '100%'};
 1377005:                     r14 = _closure0_slot25;
 1377006:                     r14 = r14.default;
 1377007:                     r14 = r14.white;
 1377008:                     r12[0] = r14;
 1377009:                     r4[0] = r12;
 1377010:                     r12 = r11.jsx;
 1377011:                     r11 = r10.VideoView;
 1377012:                     r10 = {'player': null, 'style': null, 'contentFit': 'contain', 'nativeControls': true};
 1377013:                     r10[0] = r13;
 1377014:                     r13 = {'width': '80%', 'height': '80%', 'borderRadius': 10, 'marginLeft': 'auto', 'marginRight': 'auto', 'marginVertical': 30};
 1377015:                     r10[1] = r13;
 1377016:                     r10 = r12.bind(r2)(r11, r10);
 1377017:                     r4[1] = r10;
 1377018:                     r4 = r6.bind(r2)(r5, r4);
 1377019:                     return r4;
 1377020: case 898:
 1377021:                     r4 = _closure0_slot39;
 1377022:                     r6 = r4.jsx;
 1377023:                     r4 = _closure0_slot31;
 1377024:                     r5 = r4.ZeroState;
 1377025:                     r4 = {'iconName': 'images', 'title': null, 'subtitle': null, 'accentColor': null, 'additionalStyles': null};
 1377026:                     r9 = _closure0_slot23;
 1377027:                     r12 = r9.i18n;
 1377028:                     r11 = r12.t;
 1377029:                     r10 = 'plotsScreen.noImages';
 1377030:                     r10 = r11.bind(r12)(r10);
 1377031:                     r4[1] = r10;
 1377032:                     r11 = r9.i18n;
 1377033:                     r10 = r11.t;
 1377034:                     r9 = 'plotsScreen.noImagesSubtitle';
 1377035:                     r9 = r10.bind(r11)(r9);
 1377036:                     r4[2] = r9;
 1377037:                     r4[3] = r8;
 1377038:                     r4[4] = r7;
 1377039:                     r4 = r6.bind(r2)(r5, r4);
 1377040:                     return r4;
 1377041: case 993:
 1377042:                     return r1;
 1377043:                 }
 1377044:             };
 1377045:             var _closure0_slot51 = r3;
 1377046:             r3 = function(a0) { // Original name: RenderImage, environment: r4
 1377047:                 _fun21000: for(var _fun21000_ip = 0; ; ) switch(_fun21000_ip) {
 1377048: case 0:
 1377049:                     r7 = a0;
 1377050:                     r8 = r7.setLargeView;
 1377051:                     var _closure1_slot0 = r8;
 1377052:                     r23 = r7.largeView;
 1377053:                     r22 = r7.item;
 1377054:                     r21 = r7.path;
 1377055:                     r7 = r7.index;
 1377056:                     var _closure1_slot1 = r7;
 1377057:                     r5 = undefined;
 1377058:                     var _closure1_slot2 = r5;
 1377059:                     r37 = _closure0_slot40;
 1377060:                     r19 = global;
 1377061:                     r7 = r19.HermesInternal;
 1377062:                     r10 = r7.concat;
 1377063:                     r34 = '/Camera/';
 1377064:                     r36 = '/';
 1377065:                     r38 = '';
 1377066:                     r35 = r21;
 1377067:                     r33 = r22;
 1377068:                     r26 = r39[r10](r38, r37, r36, r35, r34, r33);
 1377069:                     r8 = _closure0_slot10;
 1377070:                     r9 = r8.useState;
 1377071:                     r7 = new Array(0);
 1377072:                     r10 = r9.bind(r8)(r7);
 1377073:                     r9 = r10;
 1377074:                     r7 = r9[Symbol.iterator];
 1377075:                     r9 = r7().next;
 1377076:                     r10 = r9;
 1377077:                     r10 = r10().value;
 1377078:                     r12 = r7;
 1377079:                     r4 = r12 === r5;
 1377080:                     r25 = undefined;
 1377081:                     if(r4) { _fun21000_ip = 139; continue _fun21000 }
 1377082: case 136:
 1377083:                     r25 = r10;
 1377084: case 139:
 1377085:                     _closure1_slot2 = r25;
 1377086:                     if(r4) { _fun21000_ip = 157; continue _fun21000 }
 1377087: case 146:
 1377088:                     r9 = r9().value;
 1377089:                     r9 = r7;
 1377090:                     r4 = r9 === r5;
 1377091: case 157:
 1377092:                     if(r4) { _fun21000_ip = 163; continue _fun21000 }
 1377093: case 160:
 1377094:                     r7.return();
 1377095: case 163:
 1377096:                     r10 = r8.useEffect;
 1377097:                     r9 = new Array(1);
 1377098:                     r9[0] = r23;
 1377099:                     r7 = function() { // Environment: r20
 1377100:                         r1 = _closure1_slot2;
 1377101:                         r1 = r1.length;
 1377102:                         r0 = undefined;
 1377103:                         return r0;
 1377104:                     };
 1377105:                     r7 = r10.bind(r8)(r7, r9);
 1377106:                     r7 = r8.useState;
 1377107:                     r2 = 0;
 1377108:                     r9 = r7.bind(r8)(r2);
 1377109:                     r8 = r9;
 1377110:                     r7 = r8[Symbol.iterator];
 1377111:                     r8 = r7().next;
 1377112:                     r9 = r8;
 1377113:                     r9 = r9().value;
 1377114:                     r10 = r7;
 1377115:                     r4 = r10 === r5;
 1377116:                     r24 = undefined;
 1377117:                     if(r4) { _fun21000_ip = 227; continue _fun21000 }
 1377118: case 224:
 1377119:                     r24 = r9;
 1377120: case 227:
 1377121:                     r28 = undefined;
 1377122:                     if(r4) { _fun21000_ip = 257; continue _fun21000 }
 1377123: case 232:
 1377124:                     r8 = r8().value;
 1377125:                     r9 = r7;
 1377126:                     r6 = r9 === r5;
 1377127:                     r28 = undefined;
 1377128:                     r4 = r6;
 1377129:                     if(r6) { _fun21000_ip = 257; continue _fun21000 }
 1377130: case 251:
 1377131:                     r28 = r8;
 1377132:                     r4 = r6;
 1377133: case 257:
 1377134:                     if(r4) { _fun21000_ip = 263; continue _fun21000 }
 1377135: case 260:
 1377136:                     r7.return();
 1377137: case 263:
 1377138:                     r12 = _closure0_slot39;
 1377139:                     r9 = r12.jsxs;
 1377140:                     r16 = _closure0_slot11;
 1377141:                     r8 = r16.View;
 1377142:                     r7 = {'style': null, 'children': null};
 1377143:                     r10 = {'alignItems': 'center', 'width': '100%'};
 1377144:                     r7[0] = r10;
 1377145:                     r14 = r12.jsxs;
 1377146:                     r13 = r16.View;
 1377147:                     r10 = _closure0_slot49;
 1377148:                     if(r23) { _fun21000_ip = 361; continue _fun21000 }
 1377149: case 318:
 1377150:                     r15 = {};
 1377151:                     r37 = r15;
 1377152:                     r36 = r10;
 1377153:                     r17 = copyDataProperties(r38, r37);
 1377154:                     r17 = 'row';
 1377155:                     r15['flexDirection'] = r17;
 1377156:                     r1 = 20;
 1377157:                     r15['marginTop'] = r1;
 1377158:                     r17 = 'space-between';
 1377159:                     r15['justifyContent'] = r17;
 1377160:                     _fun21000_ip = 364; continue _fun21000;
 1377161: case 361:
 1377162:                     r15 = r10;
 1377163: case 364:
 1377164:                     r10 = {'style': null, 'children': null};
 1377165:                     r10[0] = r15;
 1377166:                     r18 = r12.jsx;
 1377167:                     r17 = _closure0_slot53;
 1377168:                     r15 = {'item': null, 'path': null};
 1377169:                     r15[0] = r22;
 1377170:                     r15[1] = r21;
 1377171:                     r17 = r18.bind(r5)(r17, r15);
 1377172:                     r15 = new Array(3);
 1377173:                     r15[0] = r17;
 1377174:                     r17 = _closure0_slot31;
 1377175:                     r21 = r17.renderIf;
 1377176:                     r17 = r25.length;
 1377177:                     r1 = 1;
 1377178:                     r18 = r17 > r1;
 1377179:                     if(!r18) { _fun21000_ip = 439; continue _fun21000 }
 1377180: case 436:
 1377181:                     r18 = r23;
 1377182: case 439:
 1377183:                     r27 = r12.jsx;
 1377184:                     r17 = _closure0_slot28;
 1377185:                     r22 = r17.ScrollableSegmentedControl;
 1377186:                     r17 = {'values': null, 'selectedIndex': null, 'style': null, 'accentColor': null, 'onChange': null};
 1377187:                     r29 = r25.length;
 1377188:                     r32 = r19.Array;
 1377189:                     r31 = r32.from;
 1377190:                     r30 = {'length': null};
 1377191:                     r30[0] = r29;
 1377192:                     r29 = function(a0, a1) { // Environment: r11
 1377193:                         r1 = _closure0_slot23;
 1377194:                         r4 = r1.i18n;
 1377195:                         r3 = r4.t;
 1377196:                         r2 = {'n': null};
 1377197:                         r0 = 1;
 1377198:                         r1 = a1;
 1377199:                         r1 = r1 + r0;
 1377200:                         r2[0] = r1;
 1377201:                         r1 = 'plotsScreen.imageN';
 1377202:                         r1 = r3.bind(r4)(r1, r2);
 1377203:                         return r1;
 1377204:                     };
 1377205:                     r29 = r31.bind(r32)(r30, r29);
 1377206:                     r17[0] = r29;
 1377207:                     r17[1] = r24;
 1377208:                     r29 = {'marginHorizontal': 20, 'marginBottom': 10, 'width': '100%'};
 1377209:                     r17[2] = r29;
 1377210:                     r29 = _closure0_slot25;
 1377211:                     r29 = r29.default;
 1377212:                     r29 = r29.grey3;
 1377213:                     r17[3] = r29;
 1377214:                     r17[4] = r28;
 1377215:                     r17 = r27.bind(r5)(r22, r17);
 1377216:                     r17 = r21.bind(r5)(r18, r17);
 1377217:                     r15[1] = r17;
 1377218:                     r18 = r12.jsx;
 1377219:                     r17 = r16.TouchableOpacity;
 1377220:                     r16 = {'onPress': null, 'style': null, 'children': null};
 1377221:                     r20 = function() { // Original name: onPress, environment: r20
 1377222:                         r2 = _closure1_slot0;
 1377223:                         r0 = undefined;
 1377224:                         r1 = function(a0) { // Environment: r1
 1377225:                             r2 = new Array(0);
 1377226:                             r5 = 0;
 1377227:                             r6 = a0;
 1377228:                             r7 = r2;
 1377229:                             r0 = arraySpread(r8, r7, r6);
 1377230:                             r3 = _closure1_slot1;
 1377231:                             r4 = r2[r3];
 1377232:                             r1 = !r4;
 1377233:                             r2[r3] = r1;
 1377234:                             return r2;
 1377235:                         };
 1377236:                         r1 = r2.bind(r0)(r1);
 1377237:                         return r0;
 1377238:                     };
 1377239:                     r16[0] = r20;
 1377240:                     r21 = undefined;
 1377241:                     if(!r23) { _fun21000_ip = 591; continue _fun21000 }
 1377242: case 587:
 1377243:                     r21 = '100%';
 1377244: case 591:
 1377245:                     r20 = {'width': null, 'alignItems': null};
 1377246:                     r20[0] = r21;
 1377247:                     r21 = undefined;
 1377248:                     if(!r23) { _fun21000_ip = 610; continue _fun21000 }
 1377249: case 606:
 1377250:                     r21 = 'center';
 1377251: case 610:
 1377252:                     r20[1] = r21;
 1377253:                     r16[1] = r20;
 1377254:                     r22 = r12.jsx;
 1377255:                     r20 = _closure0_slot0;
 1377256:                     r21 = r20.default;
 1377257:                     r20 = r25.length;
 1377258:                     if(!(r20 > r1)) { _fun21000_ip = 645; continue _fun21000 }
 1377259: case 641:
 1377260:                     if(!(r24 === r2)) { _fun21000_ip = 667; continue _fun21000 }
 1377261: case 645:
 1377262:                     r19 = r19.HermesInternal;
 1377263:                     r20 = r19.concat;
 1377264:                     r19 = 'file://';
 1377265:                     r26 = r20.bind(r19)(r26);
 1377266:                     _fun21000_ip = 685; continue _fun21000;
 1377267: case 667:
 1377268:                     r19 = r25[r24];
 1377269:                     r20 = r19.img;
 1377270:                     r19 = 'data:image/jpeg;base64,';
 1377271:                     r26 = r19 + r20;
 1377272: case 685:
 1377273:                     r20 = {'source': null, 'objectFit': 'contain', 'style': null};
 1377274:                     r19 = {'uri': null};
 1377275:                     r19[0] = r26;
 1377276:                     r20[0] = r19;
 1377277:                     r0 = 50;
 1377278:                     if(!r23) { _fun21000_ip = 717; continue _fun21000 }
 1377279: case 711:
 1377280:                     r0 = 300;
 1377281: case 717:
 1377282:                     r19 = {'width': null, 'height': null, 'transform': null};
 1377283:                     r19[0] = r0;
 1377284:                     r0 = 70;
 1377285:                     if(!r23) { _fun21000_ip = 739; continue _fun21000 }
 1377286: case 733:
 1377287:                     r0 = 300;
 1377288: case 739:
 1377289:                     r19[1] = r0;
 1377290:                     r26 = r25.length;
 1377291:                     if(!(r26 > r1)) { _fun21000_ip = 756; continue _fun21000 }
 1377292: case 752:
 1377293:                     if(!(r24 === r2)) { _fun21000_ip = 762; continue _fun21000 }
 1377294: case 756:
 1377295:                     r24 = new Array(0);
 1377296:                     _fun21000_ip = 772; continue _fun21000;
 1377297: case 762:
 1377298:                     r25 = r25[r0];
 1377299:                     r24 = r25.deg;
 1377300: case 772:
 1377301:                     r19[2] = r24;
 1377302:                     r20[2] = r19;
 1377303:                     r19 = 'small';
 1377304:                     if(!r23) { _fun21000_ip = 791; continue _fun21000 }
 1377305: case 787:
 1377306:                     r19 = 'large';
 1377307: case 791:
 1377308:                     r19 = r22.bind(r5)(r21, r20, r19);
 1377309:                     r16[2] = r19;
 1377310:                     r16 = r18.bind(r5)(r17, r16);
 1377311:                     r15[2] = r16;
 1377312:                     r10[1] = r15;
 1377313:                     r13 = r14.bind(r5)(r13, r10);
 1377314:                     r10 = new Array(2);
 1377315:                     r10[0] = r13;
 1377316:                     r13 = r12.jsx;
 1377317:                     r11 = _closure0_slot33;
 1377318:                     r12 = r11.Divider;
 1377319:                     r11 = {'style': null};
 1377320:                     r14 = {'width': '100%'};
 1377321:                     r11[0] = r14;
 1377322:                     r11 = r13.bind(r5)(r12, r11);
 1377323:                     r10[1] = r11;
 1377324:                     r7[1] = r10;
 1377325:                     r7 = r9.bind(r5)(r8, r7);
 1377326:                     return r7;
 1377327:                 }
 1377328:             };
 1377329:             var _closure0_slot52 = r3;
 1377330:             r3 = function(a0) { // Original name: ImageHeader, environment: r4
 1377331:                 r1 = a0;
 1377332:                 r17 = r1.item;
 1377333:                 var _closure1_slot0 = r17;
 1377334:                 r1 = r1.path;
 1377335:                 var _closure1_slot1 = r1;
 1377336:                 r9 = _closure0_slot39;
 1377337:                 r3 = r9.jsxs;
 1377338:                 r5 = _closure0_slot11;
 1377339:                 r2 = r5.View;
 1377340:                 r1 = {'style': null, 'children': null};
 1377341:                 r4 = {'flexDirection': 'row', 'alignItems': 'center'};
 1377342:                 r1[0] = r4;
 1377343:                 r7 = r9.jsx;
 1377344:                 r6 = r5.Text;
 1377345:                 r4 = {'style': null, 'children': null};
 1377346:                 r11 = {'fontSize': 18, 'marginVertical': 15, 'color': null, 'fontFamily': null};
 1377347:                 r12 = _closure0_slot25;
 1377348:                 r13 = r12.default;
 1377349:                 r13 = r13.grey3;
 1377350:                 r11[2] = r13;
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
 1377369:                 r11 = r11.bind(r13)();
 1377370:                 r4[1] = r11;
 1377371:                 r6 = r7.bind(r0)(r6, r4);
 1377372:                 r4 = new Array(2);
 1377373:                 r4[0] = r6;
 1377374:                 r7 = r9.jsx;
 1377375:                 r6 = r5.TouchableOpacity;
 1377376:                 r5 = {'onPress': null, 'children': null};
 1377377:                 r10 = function() { // Original name: onPress, environment: r10
 1377378:                     r6 = _closure0_slot4;
 1377379:                     r3 = r6.captureMessage;
 1377380:                     r2 = {'level': 'info', 'extra': null};
 1377381:                     r1 = {'exportType': 'standalone image'};
 1377382:                     r2[1] = r1;
 1377383:                     r1 = 'Exporting recordings';
 1377384:                     r1 = r3.bind(r6)(r1, r2);
 1377385:                     r1 = _closure0_slot18;
 1377386:                     r3 = r1.default;
 1377387:                     r2 = r3.open;
 1377388:                     r1 = {'url': null};
 1377389:                     r15 = _closure0_slot40;
 1377390:                     r13 = _closure1_slot1;
 1377391:                     r11 = _closure1_slot0;
 1377392:                     r4 = global;
 1377393:                     r4 = r4.HermesInternal;
 1377394:                     r7 = r4.concat;
 1377395:                     r12 = '/Camera/';
 1377396:                     r14 = '/';
 1377397:                     r16 = 'file://';
 1377398:                     r4 = r17[r7](r16, r15, r14, r13, r12, r11);
 1377399:                     r1[0] = r4;
 1377400:                     r3 = r2.bind(r3)(r1);
 1377401:                     r2 = r3.catch;
 1377402:                     r0 = undefined;
 1377403:                     r1 = function() {
 1377404:                         r0 = undefined;
 1377405:                         return r0;
 1377406:                     };
 1377407:                     r1 = r2.bind(r3)(r1);
 1377408:                     return r0;
 1377409:                 };
 1377410:                 r5[0] = r10;
 1377411:                 r10 = r9.jsx;
 1377412:                 r8 = _closure0_slot3;
 1377413:                 r9 = r8.default;
 1377414:                 r8 = {'name': 'share', 'size': 20, 'style': null};
 1377415:                 r11 = {'color': null, 'marginLeft': 5};
 1377416:                 r12 = r12.default;
 1377417:                 r12 = r12.grey3;
 1377418:                 r11[0] = r12;
 1377419:                 r8[2] = r11;
 1377420:                 r8 = r10.bind(r0)(r9, r8);
 1377421:                 r5[1] = r8;
 1377422:                 r5 = r7.bind(r0)(r6, r5);
 1377423:                 r4[1] = r5;
 1377424:                 r1[1] = r4;
 1377425:                 r1 = r3.bind(r0)(r2, r1);
 1377426:                 return r1;
 1377427:             };
 1377428:             var _closure0_slot53 = r3;
 1377429:             r11 = function(a0) { // Original name: StudyMetadataView, environment: r4
 1377430:                 _fun21002: for(var _fun21002_ip = 0; ; ) switch(_fun21002_ip) {
 1377431: case 0:
 1377432:                     r5 = a0;
 1377433:                     r20 = r5.text;
 1377434:                     r4 = r5.navigation;
 1377435:                     var _closure1_slot0 = r4;
 1377436:                     r6 = r5.action;
 1377437:                     var _closure1_slot1 = r6;
 1377438:                     r6 = r5.isEditable;
 1377439:                     var _closure1_slot2 = r6;
 1377440:                     r6 = r5.askedType;
 1377441:                     var _closure1_slot3 = r6;
 1377442:                     r17 = r5.initialMetadata;
 1377443:                     r10 = r5.showContinueButton;
 1377444:                     r2 = undefined;
 1377445:                     if(!(r10 === r2)) { _fun21002_ip = 70; continue _fun21002 }
 1377446: case 68:
 1377447:                     r10 = true;
 1377448: case 70:
 1377449:                     r9 = r5.showReadOnlyStudyQuestionnaire;
 1377450:                     if(!(r9 === r2)) { _fun21002_ip = 82; continue _fun21002 }
 1377451: case 80:
 1377452:                     r9 = true;
 1377453: case 82:
 1377454:                     var _closure1_slot4 = r2;
 1377455:                     var _closure1_slot5 = r2;
 1377456:                     var _closure1_slot6 = r2;
 1377457:                     var _closure1_slot7 = r2;
 1377458:                     r5 = _closure0_slot29;
 1377459:                     r6 = r5.useStore;
 1377460:                     r6 = r6.bind(r2)();
 1377461:                     r11 = r6;
 1377462:                     r7 = r11[Symbol.iterator];
 1377463:                     r11 = r7().next;
 1377464:                     r6 = r11;
 1377465:                     r12 = r6().value;
 1377466:                     r6 = r7;
 1377467:                     r1 = r6 === r2;
 1377468:                     r6 = undefined;
 1377469:                     if(r1) { _fun21002_ip = 143; continue _fun21002 }
 1377470: case 140:
 1377471:                     r6 = r12;
 1377472: case 143:
 1377473:                     if(r1) { _fun21002_ip = 157; continue _fun21002 }
 1377474: case 146:
 1377475:                     r11 = r11().value;
 1377476:                     r11 = r7;
 1377477:                     r1 = r11 === r2;
 1377478: case 157:
 1377479:                     if(r1) { _fun21002_ip = 163; continue _fun21002 }
 1377480: case 160:
 1377481:                     r7.return();
 1377482: case 163:
 1377483:                     r5 = r5.getAccentColor;
 1377484:                     r14 = r5.bind(r2)(r6);
 1377485:                     _closure1_slot4 = r14;
 1377486:                     r11 = _closure0_slot10;
 1377487:                     r6 = r11.useState;
 1377488:                     r5 = {'value': null, 'hasChanges': false};
 1377489:                     r7 = global;
 1377490:                     r15 = r7.JSON;
 1377491:                     r12 = r15.parse;
 1377492:                     r16 = r7.JSON;
 1377493:                     r7 = r16.stringify;
 1377494:                     r7 = r7.bind(r16)(r17);
 1377495:                     r7 = r12.bind(r15)(r7);
 1377496:                     r5[0] = r7;
 1377497:                     r6 = r6.bind(r11)(r5);
 1377498:                     r7 = r6;
 1377499:                     r5 = r7[Symbol.iterator];
 1377500:                     r7 = r5().next;
 1377501:                     r6 = r7;
 1377502:                     r6 = r6().value;
 1377503:                     r12 = r5;
 1377504:                     r1 = r12 === r2;
 1377505:                     r17 = undefined;
 1377506:                     if(r1) { _fun21002_ip = 265; continue _fun21002 }
 1377507: case 262:
 1377508:                     r17 = r6;
 1377509: case 265:
 1377510:                     _closure1_slot5 = r17;
 1377511:                     r6 = undefined;
 1377512:                     if(r1) { _fun21002_ip = 299; continue _fun21002 }
 1377513: case 274:
 1377514:                     r7 = r7().value;
 1377515:                     r12 = r5;
 1377516:                     r3 = r12 === r2;
 1377517:                     r6 = undefined;
 1377518:                     r1 = r3;
 1377519:                     if(r3) { _fun21002_ip = 299; continue _fun21002 }
 1377520: case 293:
 1377521:                     r6 = r7;
 1377522:                     r1 = r3;
 1377523: case 299:
 1377524:                     _closure1_slot6 = r6;
 1377525:                     if(r1) { _fun21002_ip = 309; continue _fun21002 }
 1377526: case 306:
 1377527:                     r5.return();
 1377528: case 309:
 1377529:                     r5 = r11.useState;
 1377530:                     r1 = true;
 1377531:                     r6 = r5.bind(r11)(r1);
 1377532:                     r12 = r6;
 1377533:                     r5 = r12[Symbol.iterator];
 1377534:                     r12 = r5().next;
 1377535:                     r6 = r12;
 1377536:                     r6 = r6().value;
 1377537:                     r7 = r5;
 1377538:                     r1 = r7 === r2;
 1377539:                     r7 = undefined;
 1377540:                     if(r1) { _fun21002_ip = 349; continue _fun21002 }
 1377541: case 346:
 1377542:                     r7 = r6;
 1377543: case 349:
 1377544:                     r6 = undefined;
 1377545:                     if(r1) { _fun21002_ip = 379; continue _fun21002 }
 1377546: case 354:
 1377547:                     r12 = r12().value;
 1377548:                     r15 = r5;
 1377549:                     r3 = r15 === r2;
 1377550:                     r6 = undefined;
 1377551:                     r1 = r3;
 1377552:                     if(r3) { _fun21002_ip = 379; continue _fun21002 }
 1377553: case 373:
 1377554:                     r6 = r12;
 1377555:                     r1 = r3;
 1377556: case 379:
 1377557:                     _closure1_slot7 = r6;
 1377558:                     if(r1) { _fun21002_ip = 389; continue _fun21002 }
 1377559: case 386:
 1377560:                     r5.return();
 1377561: case 389:
 1377562:                     r6 = r11.useEffect;
 1377563:                     r5 = new Array(2);
 1377564:                     r5[0] = r4;
 1377565:                     r5[1] = r17;
 1377566:                     r4 = function() { // Environment: r13
 1377567:                         r3 = _closure1_slot0;
 1377568:                         r2 = r3.addListener;
 1377569:                         r1 = 'beforeRemove';
 1377570:                         r0 = function(a0) { // Environment: r0
 1377571:                             _fun35751: for(var _fun35751_ip = 0; ; ) switch(_fun35751_ip) {
 1377572: case 0:
 1377573:                                 r1 = a0;
 1377574:                                 r1 = r1.data;
 1377575:                                 r1 = r1.action;
 1377576:                                 r2 = r1.type;
 1377577:                                 r1 = 'RESET';
 1377578:                                 if(!(r2 !== r1)) { _fun35751_ip = 52; continue _fun35751 }
 1377579: case 27:
 1377580:                                 r2 = _closure1_slot1;
 1377581:                                 r1 = _closure1_slot5;
 1377582:                                 r1 = r1.value;
 1377583:                                 r0 = undefined;
 1377584:                                 r1 = r2.bind(r0)(r1);
 1377585:                                 return r0;
 1377586: case 52:
 1377587:                                 r0 = undefined;
 1377588:                                 return r0;
 1377589:                             }
 1377590:                         };
 1377591:                         r0 = r2.bind(r3)(r1, r0);
 1377592:                         return r0;
 1377593:                     };
 1377594:                     r4 = r6.bind(r11)(r4, r5);
 1377595:                     r6 = r17.value;
 1377596:                     r5 = r6.filter;
 1377597:                     r4 = function(a0) {
 1377598:                         r1 = a0;
 1377599:                         r2 = r1.asked;
 1377600:                         r1 = 'Join Study';
 1377601:                         r0 = r2 === r1;
 1377602:                         return r0;
 1377603:                     };
 1377604:                     r24 = r5.bind(r6)(r4);
 1377605:                     r11 = _closure0_slot39;
 1377606:                     r6 = r11.jsxs;
 1377607:                     r21 = _closure0_slot11;
 1377608:                     r5 = r21.ScrollView;
 1377609:                     r4 = {'keyboardShouldPersistTaps': 'handled', 'automaticallyAdjustKeyboardInsets': true, 'automaticallyAdjustsScrollIndicatorInsets': false, 'style': null, 'contentContainerStyle': null, 'scrollEnabled': null, 'children': null};
 1377610:                     r12 = {'backgroundColor': null};
 1377611:                     r15 = _closure0_slot25;
 1377612:                     r15 = r15.default;
 1377613:                     r15 = r15.white;
 1377614:                     r12[0] = r15;
 1377615:                     r4[3] = r12;
 1377616:                     r12 = {'paddingBottom': 40};
 1377617:                     r4[4] = r12;
 1377618:                     r4[5] = r7;
 1377619:                     r15 = r11.jsxs;
 1377620:                     r12 = r21.View;
 1377621:                     r7 = {'style': null, 'children': null};
 1377622:                     r16 = {'paddingHorizontal': 20, 'paddingBottom': 20};
 1377623:                     r7[0] = r16;
 1377624:                     r19 = r11.jsx;
 1377625:                     r18 = r21.Text;
 1377626:                     r16 = {'style': null, 'children': null};
 1377627:                     r25 = _closure0_slot46;
 1377628:                     r16[0] = r25;
 1377629:                     r16[1] = r20;
 1377630:                     r18 = r19.bind(r2)(r18, r16);
 1377631:                     r16 = new Array(2);
 1377632:                     r16[0] = r18;
 1377633:                     r19 = r17.value;
 1377634:                     r18 = r19.filter;
 1377635:                     r17 = function(a0) { // Environment: r13
 1377636:                         _fun30012: for(var _fun30012_ip = 0; ; ) switch(_fun30012_ip) {
 1377637: case 0:
 1377638:                             r3 = _closure1_slot3;
 1377639:                             r0 = null;
 1377640:                             r0 = r3 == r0;
 1377641:                             if(r0) { _fun30012_ip = 29; continue _fun30012 }
 1377642: case 16:
 1377643:                             r2 = a0;
 1377644:                             r2 = r2.asked;
 1377645:                             r0 = r2 === r3;
 1377646: case 29:
 1377647:                             return r0;
 1377648:                         }
 1377649:                     };
 1377650:                     r19 = r18.bind(r19)(r17);
 1377651:                     r18 = r19.map;
 1377652:                     r17 = function(a0, a1) { // Environment: r13
 1377653:                         r4 = a1;
 1377654:                         r2 = _closure0_slot39;
 1377655:                         r3 = r2.jsx;
 1377656:                         r2 = _closure0_slot55;
 1377657:                         r1 = {'item': null, 'accentColor': null, 'counter': null, 'setMetadata': null, 'metadata': null, 'isEditable': null, 'askedType': null, 'setScrollEnabled': null};
 1377658:                         r6 = a0;
 1377659:                         r1[0] = r6;
 1377660:                         r6 = _closure1_slot4;
 1377661:                         r1[1] = r6;
 1377662:                         r1[2] = r4;
 1377663:                         r6 = _closure1_slot6;
 1377664:                         r1[3] = r6;
 1377665:                         r6 = _closure1_slot5;
 1377666:                         r1[4] = r6;
 1377667:                         r6 = _closure1_slot2;
 1377668:                         r1[5] = r6;
 1377669:                         r6 = _closure1_slot3;
 1377670:                         r1[6] = r6;
 1377671:                         r5 = _closure1_slot7;
 1377672:                         r1[7] = r5;
 1377673:                         r0 = undefined;
 1377674:                         r1 = r3.bind(r0)(r2, r1, r4);
 1377675:                         return r1;
 1377676:                     };
 1377677:                     r17 = r18.bind(r19)(r17);
 1377678:                     r16[1] = r17;
 1377679:                     r7[1] = r16;
 1377680:                     r12 = r15.bind(r2)(r12, r7);
 1377681:                     r7 = new Array(3);
 1377682:                     r7[0] = r12;
 1377683:                     if(!r9) { _fun21002_ip = 651; continue _fun21002 }
 1377684: case 640:
 1377685:                     r12 = r24.length;
 1377686:                     r0 = 0;
 1377687:                     r9 = r12 > r0;
 1377688: case 651:
 1377689:                     if(!r9) { _fun21002_ip = 821; continue _fun21002 }
 1377690: case 657:
 1377691:                     r16 = r11.jsxs;
 1377692:                     r15 = r21.View;
 1377693:                     r12 = {'style': null, 'children': null};
 1377694:                     r17 = {'marginTop': 10, 'marginBottom': 30};
~~~

Function markers in this module window:
- Line 1375885: r2 = function() { // Original name: getTokenTitleToReadable, environment: r3
- Line 1375903: r4 = function() { // Original name: GlobalSensorSettingsPreview, environment: r2
- Line 1376107: r4 = function() { // Original name: get, environment: r2
- Line 1376158: r3 = function(a0) { // Original name: AudioButton, environment: r4
- Line 1376319: r13 = function() { // Original name: onPress, environment: r13
- Line 1376382: r3 = function(a0, a1, a2, a3) { // Original name: setHeaderShareUrl, environment: r4
- Line 1376403: r4 = function() { // Original name: headerRight, environment: r4
- Line 1376411: r5 = function() { // Original name: onPress, environment: r11
- Line 1376473: r3 = function(a0) { // Original name: CameraView, environment: r4
- Line 1376654: r1 = async function() { // Original name: inner, environment: r1
- Line 1376660: r2 = function* () { // Original name: ?anon_2_inner, environment: r2
- Line 1376664: r1 = function* () { // Original name: ?anon_2_inner, environment: r1
- Line 1376916: r18 = function(a0) { // Original name: keyExtractor
- Line 1376921: r18 = function(a0, a1) { // Original name: getItemLayout, environment: r17
- Line 1376942: r18 = function(a0) { // Original name: renderItem, environment: r17
- Line 1376964: r17 = function() { // Original name: ListFooterComponent, environment: r17
- Line 1377046: r3 = function(a0) { // Original name: RenderImage, environment: r4
- Line 1377221: r20 = function() { // Original name: onPress, environment: r20
- Line 1377330: r3 = function(a0) { // Original name: ImageHeader, environment: r4
- Line 1377377: r10 = function() { // Original name: onPress, environment: r10
- Line 1377429: r11 = function(a0) { // Original name: StudyMetadataView, environment: r4

### Module registration marker at source line 1376150

~~~text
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
 1376950:                         r7 = _closure1_slot7;
 1376951:                         r1[0] = r7;
 1376952:                         r7 = _closure1_slot6;
 1376953:                         r7 = r7[r4];
 1376954:                         r1[1] = r7;
 1376955:                         r1[2] = r6;
 1376956:                         r5 = _closure1_slot0;
 1376957:                         r1[3] = r5;
 1376958:                         r1[4] = r4;
 1376959:                         r0 = undefined;
 1376960:                         r1 = r3.bind(r0)(r2, r1);
 1376961:                         return r1;
 1376962:                     };
 1376963:                     r14[5] = r18;
 1376964:                     r17 = function() { // Original name: ListFooterComponent, environment: r17
 1376965:                         r1 = _closure0_slot39;
 1376966:                         r3 = r1.jsx;
 1376967:                         r1 = _closure0_slot11;
 1376968:                         r2 = r1.Text;
 1376969:                         r1 = {'style': null, 'children': null};
 1376970:                         r5 = {'fontSize': 15, 'textAlign': 'center', 'color': null, 'paddingTop': 20, 'paddingBottom': 50, 'fontFamily': null};
 1376971:                         r6 = _closure0_slot25;
 1376972:                         r7 = r6.default;
 1376973:                         r7 = r7.lightgrey1;
 1376974:                         r5[2] = r7;
 1376975:                         r6 = r6.default;
 1376976:                         r6 = r6.regularFont;
 1376977:                         r5[5] = r6;
 1376978:                         r1[0] = r5;
 1376979:                         r4 = _closure0_slot23;
 1376980:                         r7 = r4.i18n;
 1376981:                         r6 = r7.t;
 1376982:                         r5 = {'count': null};
 1376983:                         r4 = _closure1_slot4;
 1376984:                         r4 = r4.length;
 1376985:                         r5[0] = r4;
 1376986:                         r4 = 'plotsScreen.showingFiles';
 1376987:                         r4 = r6.bind(r7)(r4, r5);
 1376988:                         r1[1] = r4;
 1376989:                         r0 = undefined;
 1376990:                         r1 = r3.bind(r0)(r2, r1);
 1376991:                         return r1;
 1376992:                     };
 1376993:                     r14[6] = r17;
 1376994:                     r14 = r16.bind(r2)(r15, r14);
 1376995:                     r12[1] = r14;
 1376996:                     r4[1] = r12;
 1376997:                     r4 = r6.bind(r2)(r5, r4);
 1376998:                     return r4;
 1376999: case 789:
 1377000:                     r6 = r11.jsx;
 1377001:                     r4 = _closure0_slot11;
 1377002:                     r5 = r4.View;
 1377003:                     r4 = {'style': null, 'children': null};
 1377004:                     r12 = {'backgroundColor': null, 'height': '100%'};
 1377005:                     r14 = _closure0_slot25;
 1377006:                     r14 = r14.default;
 1377007:                     r14 = r14.white;
 1377008:                     r12[0] = r14;
 1377009:                     r4[0] = r12;
 1377010:                     r12 = r11.jsx;
 1377011:                     r11 = r10.VideoView;
 1377012:                     r10 = {'player': null, 'style': null, 'contentFit': 'contain', 'nativeControls': true};
 1377013:                     r10[0] = r13;
 1377014:                     r13 = {'width': '80%', 'height': '80%', 'borderRadius': 10, 'marginLeft': 'auto', 'marginRight': 'auto', 'marginVertical': 30};
 1377015:                     r10[1] = r13;
 1377016:                     r10 = r12.bind(r2)(r11, r10);
 1377017:                     r4[1] = r10;
 1377018:                     r4 = r6.bind(r2)(r5, r4);
 1377019:                     return r4;
 1377020: case 898:
 1377021:                     r4 = _closure0_slot39;
 1377022:                     r6 = r4.jsx;
 1377023:                     r4 = _closure0_slot31;
 1377024:                     r5 = r4.ZeroState;
 1377025:                     r4 = {'iconName': 'images', 'title': null, 'subtitle': null, 'accentColor': null, 'additionalStyles': null};
 1377026:                     r9 = _closure0_slot23;
 1377027:                     r12 = r9.i18n;
 1377028:                     r11 = r12.t;
 1377029:                     r10 = 'plotsScreen.noImages';
 1377030:                     r10 = r11.bind(r12)(r10);
 1377031:                     r4[1] = r10;
 1377032:                     r11 = r9.i18n;
 1377033:                     r10 = r11.t;
 1377034:                     r9 = 'plotsScreen.noImagesSubtitle';
 1377035:                     r9 = r10.bind(r11)(r9);
 1377036:                     r4[2] = r9;
 1377037:                     r4[3] = r8;
 1377038:                     r4[4] = r7;
 1377039:                     r4 = r6.bind(r2)(r5, r4);
 1377040:                     return r4;
 1377041: case 993:
 1377042:                     return r1;
 1377043:                 }
 1377044:             };
 1377045:             var _closure0_slot51 = r3;
 1377046:             r3 = function(a0) { // Original name: RenderImage, environment: r4
 1377047:                 _fun21000: for(var _fun21000_ip = 0; ; ) switch(_fun21000_ip) {
 1377048: case 0:
 1377049:                     r7 = a0;
 1377050:                     r8 = r7.setLargeView;
 1377051:                     var _closure1_slot0 = r8;
 1377052:                     r23 = r7.largeView;
 1377053:                     r22 = r7.item;
 1377054:                     r21 = r7.path;
 1377055:                     r7 = r7.index;
 1377056:                     var _closure1_slot1 = r7;
 1377057:                     r5 = undefined;
 1377058:                     var _closure1_slot2 = r5;
 1377059:                     r37 = _closure0_slot40;
 1377060:                     r19 = global;
 1377061:                     r7 = r19.HermesInternal;
 1377062:                     r10 = r7.concat;
 1377063:                     r34 = '/Camera/';
 1377064:                     r36 = '/';
 1377065:                     r38 = '';
 1377066:                     r35 = r21;
 1377067:                     r33 = r22;
 1377068:                     r26 = r39[r10](r38, r37, r36, r35, r34, r33);
 1377069:                     r8 = _closure0_slot10;
 1377070:                     r9 = r8.useState;
 1377071:                     r7 = new Array(0);
 1377072:                     r10 = r9.bind(r8)(r7);
 1377073:                     r9 = r10;
 1377074:                     r7 = r9[Symbol.iterator];
 1377075:                     r9 = r7().next;
 1377076:                     r10 = r9;
 1377077:                     r10 = r10().value;
 1377078:                     r12 = r7;
 1377079:                     r4 = r12 === r5;
 1377080:                     r25 = undefined;
 1377081:                     if(r4) { _fun21000_ip = 139; continue _fun21000 }
 1377082: case 136:
 1377083:                     r25 = r10;
 1377084: case 139:
 1377085:                     _closure1_slot2 = r25;
 1377086:                     if(r4) { _fun21000_ip = 157; continue _fun21000 }
 1377087: case 146:
 1377088:                     r9 = r9().value;
 1377089:                     r9 = r7;
 1377090:                     r4 = r9 === r5;
 1377091: case 157:
 1377092:                     if(r4) { _fun21000_ip = 163; continue _fun21000 }
 1377093: case 160:
 1377094:                     r7.return();
 1377095: case 163:
 1377096:                     r10 = r8.useEffect;
 1377097:                     r9 = new Array(1);
 1377098:                     r9[0] = r23;
 1377099:                     r7 = function() { // Environment: r20
 1377100:                         r1 = _closure1_slot2;
 1377101:                         r1 = r1.length;
 1377102:                         r0 = undefined;
 1377103:                         return r0;
 1377104:                     };
 1377105:                     r7 = r10.bind(r8)(r7, r9);
 1377106:                     r7 = r8.useState;
 1377107:                     r2 = 0;
 1377108:                     r9 = r7.bind(r8)(r2);
 1377109:                     r8 = r9;
 1377110:                     r7 = r8[Symbol.iterator];
 1377111:                     r8 = r7().next;
 1377112:                     r9 = r8;
 1377113:                     r9 = r9().value;
 1377114:                     r10 = r7;
 1377115:                     r4 = r10 === r5;
 1377116:                     r24 = undefined;
 1377117:                     if(r4) { _fun21000_ip = 227; continue _fun21000 }
 1377118: case 224:
 1377119:                     r24 = r9;
 1377120: case 227:
 1377121:                     r28 = undefined;
 1377122:                     if(r4) { _fun21000_ip = 257; continue _fun21000 }
 1377123: case 232:
 1377124:                     r8 = r8().value;
 1377125:                     r9 = r7;
 1377126:                     r6 = r9 === r5;
 1377127:                     r28 = undefined;
 1377128:                     r4 = r6;
 1377129:                     if(r6) { _fun21000_ip = 257; continue _fun21000 }
 1377130: case 251:
 1377131:                     r28 = r8;
 1377132:                     r4 = r6;
 1377133: case 257:
 1377134:                     if(r4) { _fun21000_ip = 263; continue _fun21000 }
 1377135: case 260:
 1377136:                     r7.return();
 1377137: case 263:
 1377138:                     r12 = _closure0_slot39;
 1377139:                     r9 = r12.jsxs;
 1377140:                     r16 = _closure0_slot11;
 1377141:                     r8 = r16.View;
 1377142:                     r7 = {'style': null, 'children': null};
 1377143:                     r10 = {'alignItems': 'center', 'width': '100%'};
 1377144:                     r7[0] = r10;
 1377145:                     r14 = r12.jsxs;
 1377146:                     r13 = r16.View;
 1377147:                     r10 = _closure0_slot49;
 1377148:                     if(r23) { _fun21000_ip = 361; continue _fun21000 }
 1377149: case 318:
 1377150:                     r15 = {};
 1377151:                     r37 = r15;
 1377152:                     r36 = r10;
 1377153:                     r17 = copyDataProperties(r38, r37);
 1377154:                     r17 = 'row';
 1377155:                     r15['flexDirection'] = r17;
 1377156:                     r1 = 20;
 1377157:                     r15['marginTop'] = r1;
 1377158:                     r17 = 'space-between';
 1377159:                     r15['justifyContent'] = r17;
 1377160:                     _fun21000_ip = 364; continue _fun21000;
 1377161: case 361:
 1377162:                     r15 = r10;
 1377163: case 364:
 1377164:                     r10 = {'style': null, 'children': null};
 1377165:                     r10[0] = r15;
 1377166:                     r18 = r12.jsx;
 1377167:                     r17 = _closure0_slot53;
 1377168:                     r15 = {'item': null, 'path': null};
 1377169:                     r15[0] = r22;
 1377170:                     r15[1] = r21;
 1377171:                     r17 = r18.bind(r5)(r17, r15);
 1377172:                     r15 = new Array(3);
 1377173:                     r15[0] = r17;
 1377174:                     r17 = _closure0_slot31;
 1377175:                     r21 = r17.renderIf;
 1377176:                     r17 = r25.length;
 1377177:                     r1 = 1;
 1377178:                     r18 = r17 > r1;
 1377179:                     if(!r18) { _fun21000_ip = 439; continue _fun21000 }
 1377180: case 436:
 1377181:                     r18 = r23;
 1377182: case 439:
 1377183:                     r27 = r12.jsx;
 1377184:                     r17 = _closure0_slot28;
 1377185:                     r22 = r17.ScrollableSegmentedControl;
 1377186:                     r17 = {'values': null, 'selectedIndex': null, 'style': null, 'accentColor': null, 'onChange': null};
 1377187:                     r29 = r25.length;
 1377188:                     r32 = r19.Array;
 1377189:                     r31 = r32.from;
 1377190:                     r30 = {'length': null};
 1377191:                     r30[0] = r29;
 1377192:                     r29 = function(a0, a1) { // Environment: r11
 1377193:                         r1 = _closure0_slot23;
 1377194:                         r4 = r1.i18n;
 1377195:                         r3 = r4.t;
 1377196:                         r2 = {'n': null};
 1377197:                         r0 = 1;
 1377198:                         r1 = a1;
 1377199:                         r1 = r1 + r0;
 1377200:                         r2[0] = r1;
 1377201:                         r1 = 'plotsScreen.imageN';
 1377202:                         r1 = r3.bind(r4)(r1, r2);
 1377203:                         return r1;
 1377204:                     };
 1377205:                     r29 = r31.bind(r32)(r30, r29);
 1377206:                     r17[0] = r29;
 1377207:                     r17[1] = r24;
 1377208:                     r29 = {'marginHorizontal': 20, 'marginBottom': 10, 'width': '100%'};
 1377209:                     r17[2] = r29;
 1377210:                     r29 = _closure0_slot25;
 1377211:                     r29 = r29.default;
 1377212:                     r29 = r29.grey3;
 1377213:                     r17[3] = r29;
 1377214:                     r17[4] = r28;
 1377215:                     r17 = r27.bind(r5)(r22, r17);
 1377216:                     r17 = r21.bind(r5)(r18, r17);
 1377217:                     r15[1] = r17;
 1377218:                     r18 = r12.jsx;
 1377219:                     r17 = r16.TouchableOpacity;
 1377220:                     r16 = {'onPress': null, 'style': null, 'children': null};
 1377221:                     r20 = function() { // Original name: onPress, environment: r20
 1377222:                         r2 = _closure1_slot0;
 1377223:                         r0 = undefined;
 1377224:                         r1 = function(a0) { // Environment: r1
 1377225:                             r2 = new Array(0);
 1377226:                             r5 = 0;
 1377227:                             r6 = a0;
 1377228:                             r7 = r2;
 1377229:                             r0 = arraySpread(r8, r7, r6);
 1377230:                             r3 = _closure1_slot1;
 1377231:                             r4 = r2[r3];
 1377232:                             r1 = !r4;
 1377233:                             r2[r3] = r1;
 1377234:                             return r2;
 1377235:                         };
 1377236:                         r1 = r2.bind(r0)(r1);
 1377237:                         return r0;
 1377238:                     };
 1377239:                     r16[0] = r20;
 1377240:                     r21 = undefined;
 1377241:                     if(!r23) { _fun21000_ip = 591; continue _fun21000 }
 1377242: case 587:
 1377243:                     r21 = '100%';
 1377244: case 591:
 1377245:                     r20 = {'width': null, 'alignItems': null};
 1377246:                     r20[0] = r21;
 1377247:                     r21 = undefined;
 1377248:                     if(!r23) { _fun21000_ip = 610; continue _fun21000 }
 1377249: case 606:
 1377250:                     r21 = 'center';
 1377251: case 610:
 1377252:                     r20[1] = r21;
 1377253:                     r16[1] = r20;
 1377254:                     r22 = r12.jsx;
 1377255:                     r20 = _closure0_slot0;
 1377256:                     r21 = r20.default;
 1377257:                     r20 = r25.length;
 1377258:                     if(!(r20 > r1)) { _fun21000_ip = 645; continue _fun21000 }
 1377259: case 641:
 1377260:                     if(!(r24 === r2)) { _fun21000_ip = 667; continue _fun21000 }
 1377261: case 645:
 1377262:                     r19 = r19.HermesInternal;
 1377263:                     r20 = r19.concat;
 1377264:                     r19 = 'file://';
 1377265:                     r26 = r20.bind(r19)(r26);
 1377266:                     _fun21000_ip = 685; continue _fun21000;
 1377267: case 667:
 1377268:                     r19 = r25[r24];
 1377269:                     r20 = r19.img;
 1377270:                     r19 = 'data:image/jpeg;base64,';
 1377271:                     r26 = r19 + r20;
 1377272: case 685:
 1377273:                     r20 = {'source': null, 'objectFit': 'contain', 'style': null};
 1377274:                     r19 = {'uri': null};
 1377275:                     r19[0] = r26;
 1377276:                     r20[0] = r19;
 1377277:                     r0 = 50;
 1377278:                     if(!r23) { _fun21000_ip = 717; continue _fun21000 }
 1377279: case 711:
 1377280:                     r0 = 300;
 1377281: case 717:
 1377282:                     r19 = {'width': null, 'height': null, 'transform': null};
 1377283:                     r19[0] = r0;
 1377284:                     r0 = 70;
 1377285:                     if(!r23) { _fun21000_ip = 739; continue _fun21000 }
 1377286: case 733:
 1377287:                     r0 = 300;
 1377288: case 739:
 1377289:                     r19[1] = r0;
 1377290:                     r26 = r25.length;
 1377291:                     if(!(r26 > r1)) { _fun21000_ip = 756; continue _fun21000 }
 1377292: case 752:
 1377293:                     if(!(r24 === r2)) { _fun21000_ip = 762; continue _fun21000 }
 1377294: case 756:
 1377295:                     r24 = new Array(0);
 1377296:                     _fun21000_ip = 772; continue _fun21000;
 1377297: case 762:
 1377298:                     r25 = r25[r0];
 1377299:                     r24 = r25.deg;
 1377300: case 772:
 1377301:                     r19[2] = r24;
 1377302:                     r20[2] = r19;
 1377303:                     r19 = 'small';
 1377304:                     if(!r23) { _fun21000_ip = 791; continue _fun21000 }
 1377305: case 787:
 1377306:                     r19 = 'large';
 1377307: case 791:
 1377308:                     r19 = r22.bind(r5)(r21, r20, r19);
 1377309:                     r16[2] = r19;
 1377310:                     r16 = r18.bind(r5)(r17, r16);
 1377311:                     r15[2] = r16;
 1377312:                     r10[1] = r15;
 1377313:                     r13 = r14.bind(r5)(r13, r10);
 1377314:                     r10 = new Array(2);
 1377315:                     r10[0] = r13;
 1377316:                     r13 = r12.jsx;
 1377317:                     r11 = _closure0_slot33;
 1377318:                     r12 = r11.Divider;
 1377319:                     r11 = {'style': null};
 1377320:                     r14 = {'width': '100%'};
 1377321:                     r11[0] = r14;
 1377322:                     r11 = r13.bind(r5)(r12, r11);
 1377323:                     r10[1] = r11;
 1377324:                     r7[1] = r10;
 1377325:                     r7 = r9.bind(r5)(r8, r7);
 1377326:                     return r7;
 1377327:                 }
 1377328:             };
 1377329:             var _closure0_slot52 = r3;
 1377330:             r3 = function(a0) { // Original name: ImageHeader, environment: r4
 1377331:                 r1 = a0;
 1377332:                 r17 = r1.item;
 1377333:                 var _closure1_slot0 = r17;
 1377334:                 r1 = r1.path;
 1377335:                 var _closure1_slot1 = r1;
 1377336:                 r9 = _closure0_slot39;
 1377337:                 r3 = r9.jsxs;
 1377338:                 r5 = _closure0_slot11;
 1377339:                 r2 = r5.View;
 1377340:                 r1 = {'style': null, 'children': null};
 1377341:                 r4 = {'flexDirection': 'row', 'alignItems': 'center'};
 1377342:                 r1[0] = r4;
 1377343:                 r7 = r9.jsx;
 1377344:                 r6 = r5.Text;
 1377345:                 r4 = {'style': null, 'children': null};
 1377346:                 r11 = {'fontSize': 18, 'marginVertical': 15, 'color': null, 'fontFamily': null};
 1377347:                 r12 = _closure0_slot25;
 1377348:                 r13 = r12.default;
 1377349:                 r13 = r13.grey3;
 1377350:                 r11[2] = r13;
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
 1377369:                 r11 = r11.bind(r13)();
 1377370:                 r4[1] = r11;
 1377371:                 r6 = r7.bind(r0)(r6, r4);
 1377372:                 r4 = new Array(2);
 1377373:                 r4[0] = r6;
 1377374:                 r7 = r9.jsx;
 1377375:                 r6 = r5.TouchableOpacity;
 1377376:                 r5 = {'onPress': null, 'children': null};
 1377377:                 r10 = function() { // Original name: onPress, environment: r10
 1377378:                     r6 = _closure0_slot4;
 1377379:                     r3 = r6.captureMessage;
 1377380:                     r2 = {'level': 'info', 'extra': null};
 1377381:                     r1 = {'exportType': 'standalone image'};
 1377382:                     r2[1] = r1;
 1377383:                     r1 = 'Exporting recordings';
 1377384:                     r1 = r3.bind(r6)(r1, r2);
 1377385:                     r1 = _closure0_slot18;
 1377386:                     r3 = r1.default;
 1377387:                     r2 = r3.open;
 1377388:                     r1 = {'url': null};
 1377389:                     r15 = _closure0_slot40;
 1377390:                     r13 = _closure1_slot1;
 1377391:                     r11 = _closure1_slot0;
 1377392:                     r4 = global;
 1377393:                     r4 = r4.HermesInternal;
 1377394:                     r7 = r4.concat;
 1377395:                     r12 = '/Camera/';
 1377396:                     r14 = '/';
 1377397:                     r16 = 'file://';
 1377398:                     r4 = r17[r7](r16, r15, r14, r13, r12, r11);
 1377399:                     r1[0] = r4;
 1377400:                     r3 = r2.bind(r3)(r1);
 1377401:                     r2 = r3.catch;
 1377402:                     r0 = undefined;
 1377403:                     r1 = function() {
 1377404:                         r0 = undefined;
 1377405:                         return r0;
 1377406:                     };
 1377407:                     r1 = r2.bind(r3)(r1);
 1377408:                     return r0;
 1377409:                 };
 1377410:                 r5[0] = r10;
 1377411:                 r10 = r9.jsx;
 1377412:                 r8 = _closure0_slot3;
 1377413:                 r9 = r8.default;
 1377414:                 r8 = {'name': 'share', 'size': 20, 'style': null};
 1377415:                 r11 = {'color': null, 'marginLeft': 5};
 1377416:                 r12 = r12.default;
 1377417:                 r12 = r12.grey3;
 1377418:                 r11[0] = r12;
 1377419:                 r8[2] = r11;
 1377420:                 r8 = r10.bind(r0)(r9, r8);
 1377421:                 r5[1] = r8;
 1377422:                 r5 = r7.bind(r0)(r6, r5);
 1377423:                 r4[1] = r5;
 1377424:                 r1[1] = r4;
 1377425:                 r1 = r3.bind(r0)(r2, r1);
 1377426:                 return r1;
 1377427:             };
 1377428:             var _closure0_slot53 = r3;
 1377429:             r11 = function(a0) { // Original name: StudyMetadataView, environment: r4
 1377430:                 _fun21002: for(var _fun21002_ip = 0; ; ) switch(_fun21002_ip) {
 1377431: case 0:
 1377432:                     r5 = a0;
 1377433:                     r20 = r5.text;
 1377434:                     r4 = r5.navigation;
 1377435:                     var _closure1_slot0 = r4;
 1377436:                     r6 = r5.action;
 1377437:                     var _closure1_slot1 = r6;
 1377438:                     r6 = r5.isEditable;
 1377439:                     var _closure1_slot2 = r6;
 1377440:                     r6 = r5.askedType;
 1377441:                     var _closure1_slot3 = r6;
 1377442:                     r17 = r5.initialMetadata;
 1377443:                     r10 = r5.showContinueButton;
 1377444:                     r2 = undefined;
 1377445:                     if(!(r10 === r2)) { _fun21002_ip = 70; continue _fun21002 }
 1377446: case 68:
 1377447:                     r10 = true;
 1377448: case 70:
 1377449:                     r9 = r5.showReadOnlyStudyQuestionnaire;
 1377450:                     if(!(r9 === r2)) { _fun21002_ip = 82; continue _fun21002 }
 1377451: case 80:
 1377452:                     r9 = true;
 1377453: case 82:
 1377454:                     var _closure1_slot4 = r2;
 1377455:                     var _closure1_slot5 = r2;
 1377456:                     var _closure1_slot6 = r2;
 1377457:                     var _closure1_slot7 = r2;
 1377458:                     r5 = _closure0_slot29;
 1377459:                     r6 = r5.useStore;
 1377460:                     r6 = r6.bind(r2)();
 1377461:                     r11 = r6;
 1377462:                     r7 = r11[Symbol.iterator];
 1377463:                     r11 = r7().next;
 1377464:                     r6 = r11;
 1377465:                     r12 = r6().value;
 1377466:                     r6 = r7;
 1377467:                     r1 = r6 === r2;
 1377468:                     r6 = undefined;
 1377469:                     if(r1) { _fun21002_ip = 143; continue _fun21002 }
 1377470: case 140:
 1377471:                     r6 = r12;
 1377472: case 143:
 1377473:                     if(r1) { _fun21002_ip = 157; continue _fun21002 }
 1377474: case 146:
 1377475:                     r11 = r11().value;
 1377476:                     r11 = r7;
 1377477:                     r1 = r11 === r2;
 1377478: case 157:
 1377479:                     if(r1) { _fun21002_ip = 163; continue _fun21002 }
 1377480: case 160:
 1377481:                     r7.return();
 1377482: case 163:
 1377483:                     r5 = r5.getAccentColor;
 1377484:                     r14 = r5.bind(r2)(r6);
 1377485:                     _closure1_slot4 = r14;
 1377486:                     r11 = _closure0_slot10;
 1377487:                     r6 = r11.useState;
 1377488:                     r5 = {'value': null, 'hasChanges': false};
 1377489:                     r7 = global;
 1377490:                     r15 = r7.JSON;
 1377491:                     r12 = r15.parse;
 1377492:                     r16 = r7.JSON;
 1377493:                     r7 = r16.stringify;
 1377494:                     r7 = r7.bind(r16)(r17);
 1377495:                     r7 = r12.bind(r15)(r7);
 1377496:                     r5[0] = r7;
 1377497:                     r6 = r6.bind(r11)(r5);
 1377498:                     r7 = r6;
 1377499:                     r5 = r7[Symbol.iterator];
 1377500:                     r7 = r5().next;
 1377501:                     r6 = r7;
 1377502:                     r6 = r6().value;
 1377503:                     r12 = r5;
 1377504:                     r1 = r12 === r2;
 1377505:                     r17 = undefined;
 1377506:                     if(r1) { _fun21002_ip = 265; continue _fun21002 }
 1377507: case 262:
 1377508:                     r17 = r6;
 1377509: case 265:
 1377510:                     _closure1_slot5 = r17;
 1377511:                     r6 = undefined;
 1377512:                     if(r1) { _fun21002_ip = 299; continue _fun21002 }
 1377513: case 274:
 1377514:                     r7 = r7().value;
 1377515:                     r12 = r5;
 1377516:                     r3 = r12 === r2;
 1377517:                     r6 = undefined;
 1377518:                     r1 = r3;
 1377519:                     if(r3) { _fun21002_ip = 299; continue _fun21002 }
 1377520: case 293:
 1377521:                     r6 = r7;
 1377522:                     r1 = r3;
 1377523: case 299:
 1377524:                     _closure1_slot6 = r6;
 1377525:                     if(r1) { _fun21002_ip = 309; continue _fun21002 }
 1377526: case 306:
 1377527:                     r5.return();
 1377528: case 309:
 1377529:                     r5 = r11.useState;
 1377530:                     r1 = true;
 1377531:                     r6 = r5.bind(r11)(r1);
 1377532:                     r12 = r6;
 1377533:                     r5 = r12[Symbol.iterator];
 1377534:                     r12 = r5().next;
 1377535:                     r6 = r12;
 1377536:                     r6 = r6().value;
 1377537:                     r7 = r5;
 1377538:                     r1 = r7 === r2;
 1377539:                     r7 = undefined;
 1377540:                     if(r1) { _fun21002_ip = 349; continue _fun21002 }
 1377541: case 346:
 1377542:                     r7 = r6;
 1377543: case 349:
 1377544:                     r6 = undefined;
 1377545:                     if(r1) { _fun21002_ip = 379; continue _fun21002 }
 1377546: case 354:
 1377547:                     r12 = r12().value;
 1377548:                     r15 = r5;
 1377549:                     r3 = r15 === r2;
 1377550:                     r6 = undefined;
 1377551:                     r1 = r3;
 1377552:                     if(r3) { _fun21002_ip = 379; continue _fun21002 }
 1377553: case 373:
 1377554:                     r6 = r12;
 1377555:                     r1 = r3;
 1377556: case 379:
 1377557:                     _closure1_slot7 = r6;
 1377558:                     if(r1) { _fun21002_ip = 389; continue _fun21002 }
 1377559: case 386:
 1377560:                     r5.return();
 1377561: case 389:
 1377562:                     r6 = r11.useEffect;
 1377563:                     r5 = new Array(2);
 1377564:                     r5[0] = r4;
 1377565:                     r5[1] = r17;
 1377566:                     r4 = function() { // Environment: r13
 1377567:                         r3 = _closure1_slot0;
 1377568:                         r2 = r3.addListener;
 1377569:                         r1 = 'beforeRemove';
 1377570:                         r0 = function(a0) { // Environment: r0
 1377571:                             _fun35751: for(var _fun35751_ip = 0; ; ) switch(_fun35751_ip) {
 1377572: case 0:
 1377573:                                 r1 = a0;
 1377574:                                 r1 = r1.data;
 1377575:                                 r1 = r1.action;
 1377576:                                 r2 = r1.type;
 1377577:                                 r1 = 'RESET';
 1377578:                                 if(!(r2 !== r1)) { _fun35751_ip = 52; continue _fun35751 }
 1377579: case 27:
 1377580:                                 r2 = _closure1_slot1;
 1377581:                                 r1 = _closure1_slot5;
 1377582:                                 r1 = r1.value;
 1377583:                                 r0 = undefined;
 1377584:                                 r1 = r2.bind(r0)(r1);
 1377585:                                 return r0;
 1377586: case 52:
 1377587:                                 r0 = undefined;
 1377588:                                 return r0;
 1377589:                             }
 1377590:                         };
 1377591:                         r0 = r2.bind(r3)(r1, r0);
 1377592:                         return r0;
 1377593:                     };
 1377594:                     r4 = r6.bind(r11)(r4, r5);
 1377595:                     r6 = r17.value;
 1377596:                     r5 = r6.filter;
 1377597:                     r4 = function(a0) {
 1377598:                         r1 = a0;
 1377599:                         r2 = r1.asked;
 1377600:                         r1 = 'Join Study';
 1377601:                         r0 = r2 === r1;
 1377602:                         return r0;
 1377603:                     };
 1377604:                     r24 = r5.bind(r6)(r4);
 1377605:                     r11 = _closure0_slot39;
 1377606:                     r6 = r11.jsxs;
 1377607:                     r21 = _closure0_slot11;
 1377608:                     r5 = r21.ScrollView;
 1377609:                     r4 = {'keyboardShouldPersistTaps': 'handled', 'automaticallyAdjustKeyboardInsets': true, 'automaticallyAdjustsScrollIndicatorInsets': false, 'style': null, 'contentContainerStyle': null, 'scrollEnabled': null, 'children': null};
 1377610:                     r12 = {'backgroundColor': null};
 1377611:                     r15 = _closure0_slot25;
 1377612:                     r15 = r15.default;
 1377613:                     r15 = r15.white;
 1377614:                     r12[0] = r15;
 1377615:                     r4[3] = r12;
 1377616:                     r12 = {'paddingBottom': 40};
 1377617:                     r4[4] = r12;
 1377618:                     r4[5] = r7;
 1377619:                     r15 = r11.jsxs;
 1377620:                     r12 = r21.View;
 1377621:                     r7 = {'style': null, 'children': null};
 1377622:                     r16 = {'paddingHorizontal': 20, 'paddingBottom': 20};
 1377623:                     r7[0] = r16;
 1377624:                     r19 = r11.jsx;
 1377625:                     r18 = r21.Text;
 1377626:                     r16 = {'style': null, 'children': null};
 1377627:                     r25 = _closure0_slot46;
 1377628:                     r16[0] = r25;
 1377629:                     r16[1] = r20;
 1377630:                     r18 = r19.bind(r2)(r18, r16);
 1377631:                     r16 = new Array(2);
 1377632:                     r16[0] = r18;
 1377633:                     r19 = r17.value;
 1377634:                     r18 = r19.filter;
 1377635:                     r17 = function(a0) { // Environment: r13
 1377636:                         _fun30012: for(var _fun30012_ip = 0; ; ) switch(_fun30012_ip) {
 1377637: case 0:
 1377638:                             r3 = _closure1_slot3;
 1377639:                             r0 = null;
 1377640:                             r0 = r3 == r0;
 1377641:                             if(r0) { _fun30012_ip = 29; continue _fun30012 }
 1377642: case 16:
 1377643:                             r2 = a0;
 1377644:                             r2 = r2.asked;
 1377645:                             r0 = r2 === r3;
 1377646: case 29:
 1377647:                             return r0;
 1377648:                         }
 1377649:                     };
 1377650:                     r19 = r18.bind(r19)(r17);
 1377651:                     r18 = r19.map;
 1377652:                     r17 = function(a0, a1) { // Environment: r13
 1377653:                         r4 = a1;
 1377654:                         r2 = _closure0_slot39;
 1377655:                         r3 = r2.jsx;
 1377656:                         r2 = _closure0_slot55;
 1377657:                         r1 = {'item': null, 'accentColor': null, 'counter': null, 'setMetadata': null, 'metadata': null, 'isEditable': null, 'askedType': null, 'setScrollEnabled': null};
 1377658:                         r6 = a0;
 1377659:                         r1[0] = r6;
 1377660:                         r6 = _closure1_slot4;
 1377661:                         r1[1] = r6;
 1377662:                         r1[2] = r4;
 1377663:                         r6 = _closure1_slot6;
 1377664:                         r1[3] = r6;
 1377665:                         r6 = _closure1_slot5;
 1377666:                         r1[4] = r6;
 1377667:                         r6 = _closure1_slot2;
 1377668:                         r1[5] = r6;
 1377669:                         r6 = _closure1_slot3;
 1377670:                         r1[6] = r6;
 1377671:                         r5 = _closure1_slot7;
 1377672:                         r1[7] = r5;
 1377673:                         r0 = undefined;
 1377674:                         r1 = r3.bind(r0)(r2, r1, r4);
 1377675:                         return r1;
 1377676:                     };
 1377677:                     r17 = r18.bind(r19)(r17);
 1377678:                     r16[1] = r17;
 1377679:                     r7[1] = r16;
 1377680:                     r12 = r15.bind(r2)(r12, r7);
 1377681:                     r7 = new Array(3);
 1377682:                     r7[0] = r12;
 1377683:                     if(!r9) { _fun21002_ip = 651; continue _fun21002 }
 1377684: case 640:
 1377685:                     r12 = r24.length;
 1377686:                     r0 = 0;
 1377687:                     r9 = r12 > r0;
 1377688: case 651:
 1377689:                     if(!r9) { _fun21002_ip = 821; continue _fun21002 }
 1377690: case 657:
 1377691:                     r16 = r11.jsxs;
 1377692:                     r15 = r21.View;
 1377693:                     r12 = {'style': null, 'children': null};
 1377694:                     r17 = {'marginTop': 10, 'marginBottom': 30};
 1377695:                     r12[0] = r17;
 1377696:                     r19 = r11.jsx;
 1377697:                     r17 = _closure0_slot33;
 1377698:                     r18 = r17.ThinDivider;
 1377699:                     r17 = {};
 1377700:                     r18 = r19.bind(r2)(r18, r17);
 1377701:                     r17 = new Array(2);
 1377702:                     r17[0] = r18;
 1377703:                     r20 = r11.jsxs;
 1377704:                     r19 = r21.View;
 1377705:                     r18 = {'style': null, 'children': null};
 1377706:                     r22 = {'paddingHorizontal': 20};
 1377707:                     r18[0] = r22;
 1377708:                     r23 = r11.jsx;
 1377709:                     r22 = r21.Text;
 1377710:                     r21 = {'style': null, 'children': "You've already answered the following questions when you joined the study. These cannot be changed."};
 1377711:                     r21[0] = r25;
 1377712:                     r22 = r23.bind(r2)(r22, r21);
 1377713:                     r21 = new Array(2);
 1377714:                     r21[0] = r22;
 1377715:                     r23 = r24.map;
 1377716:                     r22 = function(a0, a1) { // Environment: r13
 1377717:                         r4 = a1;
 1377718:                         r2 = _closure0_slot39;
 1377719:                         r3 = r2.jsx;
 1377720:                         r2 = _closure0_slot55;
 1377721:                         r1 = {'item': null, 'accentColor': null, 'counter': null, 'setMetadata': null, 'metadata': null, 'isEditable': null, 'askedType': null, 'setScrollEnabled': null};
 1377722:                         r6 = a0;
 1377723:                         r1[0] = r6;
 1377724:                         r6 = _closure1_slot4;
 1377725:                         r1[1] = r6;
 1377726:                         r1[2] = r4;
 1377727:                         r6 = _closure1_slot6;
 1377728:                         r1[3] = r6;
 1377729:                         r6 = _closure1_slot5;
 1377730:                         r1[4] = r6;
 1377731:                         r6 = _closure1_slot2;
 1377732:                         r1[5] = r6;
 1377733:                         r6 = _closure1_slot3;
 1377734:                         r1[6] = r6;
 1377735:                         r5 = _closure1_slot7;
 1377736:                         r1[7] = r5;
 1377737:                         r0 = undefined;
 1377738:                         r1 = r3.bind(r0)(r2, r1, r4);
 1377739:                         return r1;
 1377740:                     };
 1377741:                     r22 = r23.bind(r24)(r22);
 1377742:                     r21[1] = r22;
 1377743:                     r18[1] = r21;
 1377744:                     r18 = r20.bind(r2)(r19, r18);
 1377745:                     r17[1] = r18;
 1377746:                     r12[1] = r17;
 1377747:                     r9 = r16.bind(r2)(r15, r12);
 1377748: case 821:
 1377749:                     r7[1] = r9;
 1377750:                     r9 = _closure0_slot31;
 1377751:                     r9 = r9.renderIf;
 1377752:                     r12 = r11.jsx;
 1377753:                     r8 = _closure0_slot38;
 1377754:                     r11 = r8.BottomContinueButton;
 1377755:                     r8 = {'text': 'Continue', 'accentColor': null, 'onPress': null, 'style': null};
 1377756:                     r8[1] = r14;
 1377757:                     r13 = function() { // Original name: onPress, environment: r13
 1377758:                         _fun30015: for(var _fun30015_ip = 0; ; ) switch(_fun30015_ip) {
 1377759: case 0:
 1377760:                             r3 = _closure1_slot5;
 1377761:                             r5 = r3.value;
 1377762:                             r4 = r5.filter;
 1377763:                             r3 = function(a0) { // Environment: r2
 1377764:                                 _fun35752: for(var _fun35752_ip = 0; ; ) switch(_fun35752_ip) {
 1377765: case 0:
 1377766:                                     r3 = _closure1_slot3;
 1377767:                                     r0 = null;
 1377768:                                     r0 = r3 == r0;
 1377769:                                     if(r0) { _fun35752_ip = 29; continue _fun35752 }
 1377770: case 16:
 1377771:                                     r2 = a0;
 1377772:                                     r2 = r2.asked;
 1377773:                                     r0 = r2 === r3;
 1377774: case 29:
 1377775:                                     return r0;
 1377776:                                 }
 1377777:                             };
 1377778:                             r5 = r4.bind(r5)(r3);
 1377779:                             r4 = r5.filter;
 1377780:                             r1 = undefined;
 1377781:                             r3 = function(a0) {
 1377782:                                 r1 = a0;
 1377783:                                 r1 = r1.optional;
 1377784:                                 r0 = false;
 1377785:                                 r0 = r1 === r0;
 1377786:                                 return r0;
 1377787:                             };
 1377788:                             r5 = r4.bind(r5)(r3);
 1377789:                             r4 = r5.filter;
 1377790:                             r3 = function(a0) {
 1377791:                                 _fun35754: for(var _fun35754_ip = 0; ; ) switch(_fun35754_ip) {
 1377792: case 0:
 1377793:                                     r4 = a0;
 1377794:                                     r2 = r4.value;
 1377795:                                     r1 = null;
 1377796:                                     r2 = r2 == r1;
 1377797:                                     if(r2) { _fun35754_ip = 30; continue _fun35754 }
 1377798: case 17:
 1377799:                                     r5 = r4.value;
 1377800:                                     r3 = '';
 1377801:                                     r2 = r5 === r3;
 1377802: case 30:
 1377803:                                     if(r2) { _fun35754_ip = 78; continue _fun35754 }
 1377804: case 33:
 1377805:                                     r3 = global;
 1377806:                                     r6 = r3.Array;
 1377807:                                     r5 = r6.isArray;
 1377808:                                     r3 = r4.value;
 1377809:                                     r3 = r5.bind(r6)(r3);
 1377810:                                     if(!r3) { _fun35754_ip = 75; continue _fun35754 }
 1377811: case 59:
 1377812:                                     r4 = r4.value;
 1377813:                                     r4 = r4.length;
 1377814:                                     r0 = 0;
 1377815:                                     r3 = r4 === r0;
 1377816: case 75:
 1377817:                                     r2 = r3;
 1377818: case 78:
 1377819:                                     return r2;
 1377820:                                 }
 1377821:                             };
 1377822:                             r5 = r4.bind(r5)(r3);
 1377823:                             r4 = r5.filter;
 1377824:                             r3 = function(a0) {
 1377825:                                 _fun35755: for(var _fun35755_ip = 0; ; ) switch(_fun35755_ip) {
 1377826: case 0:
 1377827:                                     r2 = a0;
 1377828:                                     r3 = r2.value;
 1377829:                                     r1 = null;
 1377830:                                     if(!(r3 != r1)) { _fun35755_ip = 69; continue _fun35755 }
 1377831: case 14:
 1377832:                                     r3 = r2.value;
 1377833:                                     if(!(typeof r3 !== 'boolean')) { _fun35755_ip = 45; continue _fun35755 }
 1377834: case 27:
 1377835:                                     r3 = r2.value;
 1377836:                                     r3 = r3.length;
 1377837:                                     r0 = 0;
 1377838:                                     r1 = r3 === r0;
 1377839:                                     return r1;
 1377840: case 45:
 1377841:                                     r3 = r2.value;
 1377842:                                     r2 = r3.trim;
 1377843:                                     r3 = r2.bind(r3)();
 1377844:                                     r2 = '';
 1377845:                                     r1 = r3 === r2;
 1377846:                                     return r1;
 1377847: case 69:
 1377848:                                     r1 = true;
 1377849:                                     return r1;
 1377850:                                 }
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
 1377869:                                 r0 = r0.title;
 1377870:                                 return r0;
 1377871:                             };
 1377872:                             r6 = r3.bind(r6)(r2);
 1377873:                             r3 = r6.join;
 1377874:                             r2 = ', ';
 1377875:                             r3 = r3.bind(r6)(r2);
 1377876:                             r2 = 'Please fill out all required fields before continuing: ';
 1377877:                             r3 = r2 + r3;
 1377878:                             r2 = 'Error';
 1377879:                             r2 = r4.bind(r5)(r2, r3);
 1377880:                             return r1;
 1377881:                         }
 1377882:                     };
 1377883:                     r8[2] = r13;
 1377884:                     r13 = {'marginTop': 20, 'marginBottom': 30};
 1377885:                     r8[3] = r13;
 1377886:                     r8 = r12.bind(r2)(r11, r8);
 1377887:                     r8 = r9.bind(r2)(r10, r8);
 1377888:                     r7[2] = r8;
 1377889:                     r4[6] = r7;
 1377890:                     r4 = r6.bind(r2)(r5, r4);
 1377891:                     return r4;
 1377892:                 }
 1377893:             };
 1377894:             var _closure0_slot54 = r11;
 1377895:             r3 = function(a0) { // Original name: QuestionAnswer, environment: r4
 1377896:                 _fun21003: for(var _fun21003_ip = 0; ; ) switch(_fun21003_ip) {
 1377897: case 0:
 1377898:                     r6 = a0;
 1377899:                     r4 = r6.item;
 1377900:                     var _closure1_slot0 = r4;
 1377901:                     r18 = r6.accentColor;
 1377902:                     var _closure1_slot1 = r18;
 1377903:                     r17 = r6.counter;
 1377904:                     r7 = r6.setMetadata;
 1377905:                     var _closure1_slot2 = r7;
 1377906:                     r7 = r6.metadata;
 1377907:                     var _closure1_slot3 = r7;
 1377908:                     r7 = r6.isEditable;
 1377909:                     var _closure1_slot4 = r7;
 1377910:                     r7 = r6.askedType;
 1377911:                     var _closure1_slot5 = r7;
 1377912:                     r6 = r6.setScrollEnabled;
 1377913:                     var _closure1_slot6 = r6;
 1377914:                     r6 = global;
 1377915:                     r8 = r6.Object;
 1377916:                     r7 = r8.keys;
 1377917:                     r6 = _closure0_slot34;
 1377918:                     r6 = r6.newFieldMapping;
 1377919:                     r8 = r7.bind(r8)(r6);
 1377920:                     r7 = r8.indexOf;
 1377921:                     r6 = r4.type;
 1377922:                     r6 = r7.bind(r8)(r6);
 1377923:                     r0 = -1;
 1377924:                     if(!(r6 !== r0)) { _fun21003_ip = 767; continue _fun21003 }
 1377925: case 140:
 1377926:                     r15 = _closure0_slot39;
 1377927:                     r7 = r15.jsxs;
 1377928:                     r6 = _closure0_slot10;
 1377929:                     r6 = r6.Fragment;
 1377930:                     r11 = r15.jsxs;
 1377931:                     r14 = _closure0_slot11;
 1377932:                     r10 = r14.View;
 1377933:                     r8 = {'style': null, 'children': null};
 1377934:                     r12 = {'flexDirection': 'row', 'justifyContent': 'space-between', 'marginTop': 10};
 1377935:                     r8[0] = r12;
 1377936:                     r16 = r15.jsx;
 1377937:                     r13 = r14.Text;
 1377938:                     r12 = {'style': null, 'children': null};
 1377939:                     r19 = {'fontSize': 18, 'color': null, 'fontFamily': null};
 1377940:                     r19[1] = r18;
 1377941:                     r18 = _closure0_slot25;
 1377942:                     r20 = r18.default;
 1377943:                     r20 = r20.boldFont;
 1377944:                     r19[2] = r20;
 1377945:                     r12[0] = r19;
 1377946:                     r0 = 1;
 1377947:                     r20 = r17 + r0;
 1377948:                     r19 = r4.title;
 1377949:                     r17 = r19.trim;
~~~

Function markers in this module window:
- Line 1376158: r3 = function(a0) { // Original name: AudioButton, environment: r4
- Line 1376319: r13 = function() { // Original name: onPress, environment: r13
- Line 1376382: r3 = function(a0, a1, a2, a3) { // Original name: setHeaderShareUrl, environment: r4
- Line 1376403: r4 = function() { // Original name: headerRight, environment: r4
- Line 1376411: r5 = function() { // Original name: onPress, environment: r11
- Line 1376473: r3 = function(a0) { // Original name: CameraView, environment: r4
- Line 1376654: r1 = async function() { // Original name: inner, environment: r1
- Line 1376660: r2 = function* () { // Original name: ?anon_2_inner, environment: r2
- Line 1376664: r1 = function* () { // Original name: ?anon_2_inner, environment: r1
- Line 1376916: r18 = function(a0) { // Original name: keyExtractor
- Line 1376921: r18 = function(a0, a1) { // Original name: getItemLayout, environment: r17
- Line 1376942: r18 = function(a0) { // Original name: renderItem, environment: r17
- Line 1376964: r17 = function() { // Original name: ListFooterComponent, environment: r17
- Line 1377046: r3 = function(a0) { // Original name: RenderImage, environment: r4
- Line 1377221: r20 = function() { // Original name: onPress, environment: r20
- Line 1377330: r3 = function(a0) { // Original name: ImageHeader, environment: r4
- Line 1377377: r10 = function() { // Original name: onPress, environment: r10
- Line 1377429: r11 = function(a0) { // Original name: StudyMetadataView, environment: r4
- Line 1377757: r13 = function() { // Original name: onPress, environment: r13
- Line 1377895: r3 = function(a0) { // Original name: QuestionAnswer, environment: r4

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

- A child component marker/export is not itself proof that ExportScreen navigates to it.
- A format option naming an advanced screen is not proof of the route action emitted on selection.
- A navigate/push call must be tied to the exact route string and action type before concluding the beforeRemove save branch.
- If the ExportScreen call graph does not contain a route action, keep the exact child-return action runtime-open; do not infer POP merely because the UI has a back button.

