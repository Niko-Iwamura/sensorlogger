# Remaining Settings controls — static trace (Android 1.72)

**Scope:** original Sensor Logger Android 1.72 only.

**Evidence boundary:** this report extracts reconstructed Hermes pseudo-source. It establishes static source paths, not device behavior. Pseudo-source line labels are navigation locators, not byte offsets or original JavaScript.

- Input: analysis/original-apk-1.72/original-app-pseudo-1.72.js.gz
- Pseudo-source lines: 1,552,155

## 1. Targeted source windows

### LocationNavigation and LocationPrewarm getter/setter definitions — pseudo-source 572,700–572,875

~~~text
   572700:                             r3 = r3.bind(r4)(r5);
   572701: case 61:
   572702:                             r2 = _closure1_slot2;
   572703:                             r2 = r2.bind(r0)();
   572704:                             return r0;
   572705:                         }
   572706:                     };
   572707:                     r5[1] = r10;
   572708:                     r6[1] = r5;
   572709:                     r5 = 'Enable Requirements';
   572710:                     r5 = r8.bind(r9)(r5, r7, r6);
   572711:                     return r1;
   572712: case 272:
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
   572729:                 _fun13769: for(var _fun13769_ip = 0; ; ) switch(_fun13769_ip) {
   572730: case 0:
   572731:                     r3 = a0;
   572732:                     r0 = null;
   572733:                     r1 = r3 == r0;
   572734:                     r2 = undefined;
   572735:                     if(r1) { _fun13769_ip = 20; continue _fun13769 }
   572736: case 14:
   572737:                     r2 = r3.locationNavigation;
   572738: case 20:
   572739:                     if(!(r2 == r0)) { _fun13769_ip = 26; continue _fun13769 }
   572740: case 24:
   572741:                     r2 = false;
   572742: case 26:
   572743:                     return r2;
   572744:                 }
   572745:             };
   572746:             r6['getLocationNavigation'] = r8;
   572747:             r8 = function(a0, a1) { // Original name: setLocationNavigation
   572748:                 r2 = {'locationNavigation': null};
   572749:                 r1 = a1;
   572750:                 r2[0] = r1;
   572751:                 r0 = undefined;
   572752:                 r1 = a0;
   572753:                 r1 = r1.bind(r0)(r2);
   572754:                 return r1;
   572755:             };
   572756:             r6['setLocationNavigation'] = r8;
   572757:             r8 = function(a0) { // Original name: getLocationPrewarm
   572758:                 _fun13771: for(var _fun13771_ip = 0; ; ) switch(_fun13771_ip) {
   572759: case 0:
   572760:                     r3 = a0;
   572761:                     r0 = null;
   572762:                     r1 = r3 == r0;
   572763:                     r2 = undefined;
   572764:                     if(r1) { _fun13771_ip = 20; continue _fun13771 }
   572765: case 14:
   572766:                     r2 = r3.locationPrewarm;
   572767: case 20:
   572768:                     if(!(r2 == r0)) { _fun13771_ip = 26; continue _fun13771 }
   572769: case 24:
   572770:                     r2 = false;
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
   572787:                 _fun13773: for(var _fun13773_ip = 0; ; ) switch(_fun13773_ip) {
   572788: case 0:
   572789:                     r3 = a0;
   572790:                     r0 = null;
   572791:                     r1 = r3 == r0;
   572792:                     r2 = undefined;
   572793:                     if(r1) { _fun13773_ip = 20; continue _fun13773 }
   572794: case 14:
   572795:                     r2 = r3.unlockedFeatureFlags;
   572796: case 20:
   572797:                     if(!(r2 == r0)) { _fun13773_ip = 26; continue _fun13773 }
   572798: case 24:
   572799:                     r2 = {};
   572800: case 26:
   572801:                     return r2;
   572802:                 }
   572803:             };
   572804:             r6['getUnlockedFeatureFlags'] = r8;
   572805:             r8 = function(a0, a1) { // Original name: isFeatureFlagUnlocked
   572806:                 _fun13774: for(var _fun13774_ip = 0; ; ) switch(_fun13774_ip) {
   572807: case 0:
   572808:                     r3 = a0;
   572809:                     r1 = null;
   572810:                     r2 = r3 == r1;
   572811:                     r0 = undefined;
   572812:                     r5 = undefined;
   572813:                     if(r2) { _fun13774_ip = 22; continue _fun13774 }
   572814: case 16:
   572815:                     r5 = r3.unlockedFeatureFlags;
   572816: case 22:
   572817:                     if(!(r5 == r1)) { _fun13774_ip = 28; continue _fun13774 }
   572818: case 26:
   572819:                     r5 = {};
   572820: case 28:
   572821:                     r3 = a1;
   572822:                     r4 = global;
   572823:                     r4 = r4.Boolean;
   572824:                     r3 = r5[r3];
   572825:                     r3 = r4.bind(r0)(r3);
   572826:                     return r3;
   572827:                 }
   572828:             };
   572829:             r6['isFeatureFlagUnlocked'] = r8;
   572830:             r8 = function(a0, a1) { // Original name: unlockFeatureFlag
   572831:                 r2 = a1;
   572832:                 var _closure0_slot0 = r2;
   572833:                 r0 = undefined;
   572834:                 r2 = function(a0) { // Environment: r1
   572835:                     _fun25702: for(var _fun25702_ip = 0; ; ) switch(_fun25702_ip) {
   572836: case 0:
   572837:                         r2 = a0;
   572838:                         r0 = null;
   572839:                         r1 = r2 == r0;
   572840:                         r4 = undefined;
   572841:                         if(r1) { _fun25702_ip = 20; continue _fun25702 }
   572842: case 14:
   572843:                         r4 = r2.unlockedFeatureFlags;
   572844: case 20:
   572845:                         if(!(r4 == r0)) { _fun25702_ip = 26; continue _fun25702 }
   572846: case 24:
   572847:                         r4 = {};
   572848: case 26:
   572849:                         r3 = {};
   572850:                         r6 = r3;
   572851:                         r5 = r4;
   572852:                         r4 = copyDataProperties(r7, r6);
   572853:                         r4 = _closure0_slot0;
   572854:                         r0 = true;
   572855:                         r3[4] = r0;
   572856:                         r2 = {'unlockedFeatureFlags': null};
   572857:                         r2[0] = r3;
   572858:                         r3 = 'prewarm';
   572859:                         if(!(r4 === r3)) { _fun25702_ip = 76; continue _fun25702 }
   572860: case 70:
   572861:                         r2['locationPrewarm'] = r0;
   572862: case 76:
   572863:                         return r2;
   572864:                     }
   572865:                 };
   572866:                 r1 = a0;
   572867:                 r1 = r1.bind(r0)(r2);
   572868:                 return r1;
   572869:             };
   572870:             r6['unlockFeatureFlag'] = r8;
   572871:             r8 = function(a0) { // Original name: getRssiThreshold
   572872:                 _fun13776: for(var _fun13776_ip = 0; ; ) switch(_fun13776_ip) {
   572873: case 0:
   572874:                     r3 = a0;
   572875:                     r0 = null;
~~~

### Annotation Presets getter default and persisted-state setter — pseudo-source 572,950–573,025

~~~text
   572950:             r6['getAccentColor'] = r8;
   572951:             r8 = function(a0, a1) { // Original name: setAccentColor
   572952:                 r2 = {'accent': null};
   572953:                 r1 = a1;
   572954:                 r2[0] = r1;
   572955:                 r0 = undefined;
   572956:                 r1 = a0;
   572957:                 r1 = r1.bind(r0)(r2);
   572958:                 return r1;
   572959:             };
   572960:             r6['setAccentColor'] = r8;
   572961:             r8 = function(a0) { // Original name: getSensorSectionOrder, environment: r3
   572962:                 _fun13782: for(var _fun13782_ip = 0; ; ) switch(_fun13782_ip) {
   572963: case 0:
   572964:                     r3 = a0;
   572965:                     r0 = null;
   572966:                     r1 = r3 == r0;
   572967:                     r2 = undefined;
   572968:                     if(r1) { _fun13782_ip = 20; continue _fun13782 }
   572969: case 14:
   572970:                     r2 = r3.sensorSectionOrder;
   572971: case 20:
   572972:                     if(!(r2 == r0)) { _fun13782_ip = 31; continue _fun13782 }
   572973: case 24:
   572974:                     r2 = _closure0_slot46;
   572975: case 31:
   572976:                     return r2;
   572977:                 }
   572978:             };
   572979:             r6['getSensorSectionOrder'] = r8;
   572980:             r8 = function(a0, a1) { // Original name: setSensorSectionOrder
   572981:                 r2 = {'sensorSectionOrder': null};
   572982:                 r1 = a1;
   572983:                 r2[0] = r1;
   572984:                 r0 = undefined;
   572985:                 r1 = a0;
   572986:                 r1 = r1.bind(r0)(r2);
   572987:                 return r1;
   572988:             };
   572989:             r6['setSensorSectionOrder'] = r8;
   572990:             r8 = function(a0) { // Original name: getAnnotationPresets
   572991:                 _fun13784: for(var _fun13784_ip = 0; ; ) switch(_fun13784_ip) {
   572992: case 0:
   572993:                     r3 = a0;
   572994:                     r0 = null;
   572995:                     r1 = r3 == r0;
   572996:                     r2 = undefined;
   572997:                     if(r1) { _fun13784_ip = 20; continue _fun13784 }
   572998: case 14:
   572999:                     r2 = r3.annotationPresets;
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
~~~

### OrderAnnotations component, row handlers, drag completion, and adjacent sampling component — pseudo-source 1,176,100–1,176,470

~~~text
  1176100:                         r16 = r17.bind(r0)(r16, r11);
  1176101:                         r11 = new Array(3);
  1176102:                         r11[0] = r16;
  1176103:                         r17 = r13.jsx;
  1176104:                         r16 = r14.Text;
  1176105:                         r14 = {'style': null, 'children': null};
  1176106:                         r19 = {'color': null, 'fontSize': 16, 'fontFamily': null};
  1176107:                         r19[0] = r20;
  1176108:                         r20 = r15.default;
  1176109:                         r20 = r20.boldFont;
  1176110:                         r19[2] = r20;
  1176111:                         r14[0] = r19;
  1176112:                         r19 = _closure0_slot91;
  1176113:                         r18 = r2.key;
  1176114:                         r18 = r19[r18];
  1176115:                         if(!(r18 == r1)) { _fun28904_ip = 305; continue _fun28904 }
  1176116: case 300:
  1176117:                         r18 = r2.key;
  1176118: case 305:
  1176119:                         r2 = {'children': null};
  1176120:                         r14[1] = r18;
  1176121:                         r14 = r17.bind(r0)(r16, r14);
  1176122:                         r11[1] = r14;
  1176123:                         r14 = r13.jsx;
  1176124:                         r13 = r12.default;
  1176125:                         r12 = {'name': 'reorder-three', 'size': 20, 'color': null, 'style': null};
  1176126:                         r15 = r15.default;
  1176127:                         r15 = r15.grey5;
  1176128:                         r12[2] = r15;
  1176129:                         r15 = {'marginLeft': 'auto'};
  1176130:                         r12[3] = r15;
  1176131:                         r12 = r14.bind(r0)(r13, r12);
  1176132:                         r11[2] = r12;
  1176133:                         r8[1] = r11;
  1176134:                         r8 = r10.bind(r0)(r9, r8);
  1176135:                         r5[4] = r8;
  1176136:                         r5 = r7.bind(r0)(r6, r5);
  1176137:                         r2[0] = r5;
  1176138:                         r2 = r4.bind(r0)(r3, r2);
  1176139:                         return r2;
  1176140:                     }
  1176141:                 };
  1176142:                 r2[1] = r7;
  1176143:                 r7 = function(a0) { // Original name: keyExtractor
  1176144:                     r0 = a0;
  1176145:                     r0 = r0.key;
  1176146:                     return r0;
  1176147:                 };
  1176148:                 r2[2] = r7;
  1176149:                 r1 = !r6;
  1176150:                 r2[3] = r1;
  1176151:                 r6 = {'flexGrow': 0, 'marginBottom': 15};
  1176152:                 r2[5] = r6;
  1176153:                 r5 = function(a0) { // Original name: onDragEnd, environment: r5
  1176154:                     _fun28906: for(var _fun28906_ip = 0; ; ) switch(_fun28906_ip) {
  1176155: case 0:
  1176156:                         r1 = a0;
  1176157:                         r7 = r1.data;
  1176158:                         r3 = _closure1_slot3;
  1176159:                         if(r3) { _fun28906_ip = 115; continue _fun28906 }
  1176160: case 21:
  1176161:                         r3 = _closure0_slot26;
  1176162:                         r5 = r3.setCameraLensOrder;
  1176163:                         r4 = _closure1_slot1;
  1176164:                         r6 = r7.map;
  1176165:                         r0 = undefined;
  1176166:                         r3 = function(a0) {
  1176167:                             r0 = a0;
  1176168:                             r0 = r0.key;
  1176169:                             return r0;
  1176170:                         };
  1176171:                         r3 = r6.bind(r7)(r3);
  1176172:                         r3 = r5.bind(r0)(r4, r3);
  1176173:                         r3 = _closure0_slot28;
  1176174:                         r6 = r3.subscriptionNag;
  1176175:                         r5 = _closure1_slot0;
  1176176:                         r11 = _closure1_slot4;
  1176177:                         r3 = _closure0_slot36;
  1176178:                         r8 = r3.i18n;
  1176179:                         r7 = r8.t;
  1176180:                         r3 = 'settings.camera.cameraLensOrder';
  1176181:                         r9 = r7.bind(r8)(r3);
  1176182:                         r10 = function() { // Environment: r2
  1176183:                             r1 = _closure0_slot26;
  1176184:                             r2 = r1.setCameraLensOrder;
  1176185:                             r1 = _closure1_slot1;
  1176186:                             r0 = undefined;
  1176187:                             r1 = r2.bind(r0)(r1, r0);
  1176188:                             return r1;
  1176189:                         };
  1176190:                         r13 = undefined;
  1176191:                         r12 = r5;
  1176192:                         r2 = r14[r6](r13, r12, r11, r10, r9);
  1176193:                         return r0;
  1176194: case 115:
  1176195:                         r1 = _closure0_slot28;
  1176196:                         r1 = r1.alertInStudy;
  1176197:                         r0 = undefined;
  1176198:                         r1 = r1.bind(r0)();
  1176199:                         return r0;
  1176200:                     }
  1176201:                 };
  1176202:                 r2[6] = r5;
  1176203:                 r2 = r4.bind(r0)(r3, r2);
  1176204:                 return r2;
  1176205:             };
  1176206:             var _closure0_slot93 = r2;
  1176207:             r2 = function(a0) { // Original name: OrderAnnotations, environment: r3
  1176208:                 r2 = a0;
  1176209:                 r8 = r2.state;
  1176210:                 var _closure1_slot0 = r8;
  1176211:                 r3 = r2.setState;
  1176212:                 var _closure1_slot1 = r3;
  1176213:                 r3 = r2.accentColor;
  1176214:                 var _closure1_slot2 = r3;
  1176215:                 r6 = r2.isInStudy;
  1176216:                 var _closure1_slot3 = r6;
  1176217:                 r2 = _closure0_slot42;
  1176218:                 r4 = r2.jsx;
  1176219:                 r2 = _closure0_slot10;
  1176220:                 r3 = r2.default;
  1176221:                 r2 = {'data': null, 'dragEnabled': null, 'renderItem': null, 'keyExtractor': null, 'onDragEnd': null};
  1176222:                 r7 = _closure0_slot26;
  1176223:                 r7 = r7.getAnnotationPresets;
  1176224:                 r0 = undefined;
  1176225:                 r9 = r7.bind(r0)(r8);
  1176226:                 r8 = r9.map;
  1176227:                 r7 = function(a0) {
  1176228:                     r0 = {'key': null};
  1176229:                     r1 = a0;
  1176230:                     r0[0] = r1;
  1176231:                     return r0;
  1176232:                 };
  1176233:                 r7 = r8.bind(r9)(r7);
  1176234:                 r2[0] = r7;
  1176235:                 r1 = !r6;
  1176236:                 r2[1] = r1;
  1176237:                 r6 = function(a0) { // Original name: renderItem, environment: r5
  1176238:                     _fun28907: for(var _fun28907_ip = 0; ; ) switch(_fun28907_ip) {
  1176239: case 0:
  1176240:                         r1 = a0;
  1176241:                         r22 = r1.item;
  1176242:                         var _closure2_slot0 = r22;
  1176243:                         r9 = r1.drag;
  1176244:                         r7 = r1.isActive;
  1176245:                         r15 = _closure0_slot42;
  1176246:                         r3 = r15.jsx;
  1176247:                         r8 = _closure0_slot9;
  1176248:                         r2 = r8.ScaleDecorator;
  1176249:                         r6 = r15.jsx;
  1176250:                         r1 = _closure0_slot6;
  1176251:                         r5 = r1.TouchableOpacity;
  1176252:                         r4 = {'style': null, 'onLongPress': null, 'delayLongPress': null, 'disabled': null, 'children': null};
  1176253:                         r10 = {'paddingHorizontal': 20, 'paddingVertical': 5};
  1176254:                         r4[0] = r10;
  1176255:                         r4[1] = r9;
  1176256:                         r8 = r8.DRAG_LONG_PRESS_DELAY_MS;
  1176257:                         r4[2] = r8;
  1176258:                         if(r7) { _fun28907_ip = 108; continue _fun28907 }
  1176259: case 104:
  1176260:                         r7 = _closure1_slot3;
  1176261: case 108:
  1176262:                         r4[3] = r7;
  1176263:                         r9 = r15.jsxs;
  1176264:                         r8 = r1.View;
  1176265:                         r7 = {'style': null, 'children': null};
  1176266:                         r10 = {'flexDirection': 'row', 'alignItems': 'center', 'backgroundColor': null, 'padding': 10, 'borderRadius': 5};
  1176267:                         r17 = _closure0_slot19;
  1176268:                         r12 = r17.default;
  1176269:                         r12 = r12.lightgrey5;
  1176270:                         r10[2] = r12;
  1176271:                         r7[0] = r10;
  1176272:                         r13 = r15.jsxs;
  1176273:                         r12 = r1.View;
  1176274:                         r10 = {'style': null, 'children': null};
  1176275:                         r18 = {'flexDirection': 'row', 'alignItems': 'center', 'flex': 1};
  1176276:                         r10[0] = r18;
  1176277:                         r20 = r15.jsx;
  1176278:                         r14 = _closure0_slot1;
  1176279:                         r19 = r14.default;
  1176280:                         r18 = {'name': 'bookmarks', 'size': 20, 'color': null, 'style': null};
  1176281:                         r24 = _closure1_slot2;
  1176282:                         r18[2] = r24;
  1176283:                         r21 = {'marginRight': 8};
  1176284:                         r18[3] = r21;
  1176285:                         r0 = undefined;
  1176286:                         r19 = r20.bind(r0)(r19, r18);
  1176287:                         r18 = new Array(2);
  1176288:                         r18[0] = r19;
  1176289:                         r21 = r15.jsx;
  1176290:                         r20 = r1.Text;
  1176291:                         r19 = {'style': null, 'children': null};
  1176292:                         r23 = {'color': null, 'fontSize': 16, 'fontFamily': null};
  1176293:                         r23[0] = r24;
  1176294:                         r24 = r17.default;
  1176295:                         r24 = r24.boldFont;
  1176296:                         r23[2] = r24;
  1176297:                         r19[0] = r23;
  1176298:                         r22 = r22.key;
  1176299:                         r19[1] = r22;
  1176300:                         r19 = r21.bind(r0)(r20, r19);
  1176301:                         r18[1] = r19;
  1176302:                         r10[1] = r18;
  1176303:                         r12 = r13.bind(r0)(r12, r10);
  1176304:                         r10 = new Array(2);
  1176305:                         r10[0] = r12;
  1176306:                         r12 = _closure1_slot3;
  1176307:                         r11 = !r12;
  1176308:                         if(r12) { _fun28907_ip = 430; continue _fun28907 }
  1176309: case 340:
  1176310:                         r13 = r15.jsx;
  1176311:                         r12 = r1.TouchableOpacity;
  1176312:                         r1 = {'onPress': null, 'children': null};
  1176313:                         r16 = function() { // Original name: onPress, environment: r16
  1176314:                             r2 = _closure0_slot6;
  1176315:                             r5 = r2.Alert;
  1176316:                             r4 = r5.alert;
  1176317:                             r7 = _closure0_slot36;
  1176318:                             r3 = r7.i18n;
  1176319:                             r2 = r3.t;
  1176320:                             r1 = 'settings.annotationPresets.deleteAnnotationPreset';
  1176321:                             r3 = r2.bind(r3)(r1);
  1176322:                             r6 = r7.i18n;
  1176323:                             r2 = r6.t;
  1176324:                             r1 = 'settings.annotationPresets.deleteAnnotationPresetMessage';
  1176325:                             r2 = r2.bind(r6)(r1);
  1176326:                             r6 = {'text': null, 'style': 'cancel'};
  1176327:                             r9 = r7.i18n;
  1176328:                             r8 = r9.t;
  1176329:                             r1 = 'common.cancel';
  1176330:                             r1 = r8.bind(r9)(r1);
  1176331:                             r6[0] = r1;
  1176332:                             r1 = new Array(2);
  1176333:                             r1[0] = r6;
  1176334:                             r6 = {'text': null, 'onPress': null};
  1176335:                             r9 = r7.i18n;
  1176336:                             r8 = r9.t;
  1176337:                             r7 = 'common.delete';
  1176338:                             r7 = r8.bind(r9)(r7);
  1176339:                             r6[0] = r7;
  1176340:                             r7 = function() { // Original name: onPress, environment: r7
  1176341:                                 r4 = _closure0_slot26;
  1176342:                                 r3 = r4.setAnnotationPresets;
  1176343:                                 r2 = _closure1_slot1;
  1176344:                                 r4 = r4.getAnnotationPresets;
  1176345:                                 r1 = _closure1_slot0;
  1176346:                                 r0 = undefined;
  1176347:                                 r5 = r4.bind(r0)(r1);
  1176348:                                 r4 = r5.filter;
  1176349:                                 r1 = function(a0) { // Environment: r1
  1176350:                                     r1 = _closure2_slot0;
  1176351:                                     r2 = r1.key;
  1176352:                                     r1 = a0;
  1176353:                                     r0 = r1 !== r2;
  1176354:                                     return r0;
  1176355:                                 };
  1176356:                                 r1 = r4.bind(r5)(r1);
  1176357:                                 r1 = r3.bind(r0)(r2, r1);
  1176358:                                 return r0;
  1176359:                             };
  1176360:                             r6[1] = r7;
  1176361:                             r1[1] = r6;
  1176362:                             r1 = r4.bind(r5)(r3, r2, r1);
  1176363:                             r0 = undefined;
  1176364:                             return r0;
  1176365:                         };
  1176366:                         r1[0] = r16;
  1176367:                         r16 = r15.jsx;
  1176368:                         r15 = r14.default;
  1176369:                         r14 = {'name': 'trash', 'size': 20, 'color': null, 'style': null};
  1176370:                         r17 = r17.default;
  1176371:                         r17 = r17.grey5;
  1176372:                         r14[2] = r17;
  1176373:                         r17 = {'marginLeft': 'auto'};
  1176374:                         r14[3] = r17;
  1176375:                         r14 = r16.bind(r0)(r15, r14);
  1176376:                         r1[1] = r14;
  1176377:                         r11 = r13.bind(r0)(r12, r1);
  1176378: case 430:
  1176379:                         r1 = {'children': null};
  1176380:                         r10[1] = r11;
  1176381:                         r7[1] = r10;
  1176382:                         r7 = r9.bind(r0)(r8, r7);
  1176383:                         r4[4] = r7;
  1176384:                         r4 = r6.bind(r0)(r5, r4);
  1176385:                         r1[0] = r4;
  1176386:                         r1 = r3.bind(r0)(r2, r1);
  1176387:                         return r1;
  1176388:                     }
  1176389:                 };
  1176390:                 r2[2] = r6;
  1176391:                 r6 = function(a0) { // Original name: keyExtractor
  1176392:                     r0 = a0;
  1176393:                     r0 = r0.key;
  1176394:                     return r0;
  1176395:                 };
  1176396:                 r2[3] = r6;
  1176397:                 r5 = function(a0) { // Original name: onDragEnd, environment: r5
  1176398:                     _fun28910: for(var _fun28910_ip = 0; ; ) switch(_fun28910_ip) {
  1176399: case 0:
  1176400:                         r2 = a0;
  1176401:                         r5 = r2.data;
  1176402:                         r2 = _closure1_slot3;
  1176403:                         if(r2) { _fun28910_ip = 60; continue _fun28910 }
  1176404: case 18:
  1176405:                         r2 = _closure0_slot26;
  1176406:                         r3 = r2.setAnnotationPresets;
  1176407:                         r2 = _closure1_slot1;
  1176408:                         r4 = r5.map;
  1176409:                         r0 = undefined;
  1176410:                         r1 = function(a0) {
  1176411:                             r0 = a0;
  1176412:                             r0 = r0.key;
  1176413:                             return r0;
  1176414:                         };
  1176415:                         r1 = r4.bind(r5)(r1);
  1176416:                         r1 = r3.bind(r0)(r2, r1);
  1176417:                         return r0;
  1176418: case 60:
  1176419:                         r0 = undefined;
  1176420:                         return r0;
  1176421:                     }
  1176422:                 };
  1176423:                 r2[4] = r5;
  1176424:                 r2 = r4.bind(r0)(r3, r2);
  1176425:                 return r2;
  1176426:             };
  1176427:             var _closure0_slot94 = r2;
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
~~~

### Settings component getter reads and captured local-setting values — pseudo-source 1,181,670–1,181,765

~~~text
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
  1181756:                     r1 = r4.getStorageLocation;
  1181757:                     r1 = r1.bind(r3)(r15);
  1181758:                     r1 = r4.getAudioIndicator;
  1181759:                     r34 = r1.bind(r3)(r15);
  1181760:                     r1 = r4.getIntervalTone;
  1181761:                     r46 = r1.bind(r3)(r15);
  1181762:                     r1 = r4.getIntervalToneSeconds;
  1181763:                     r1 = r1.bind(r3)(r15);
  1181764:                     _closure1_slot10 = r1;
  1181765:                     r6 = r4.getIntervalToneType;
~~~

### Annotation Presets screen, Add dialog, persistence setter, and app-level add gate — pseudo-source 1,182,160–1,182,435

~~~text
  1182160: case 1821:
  1182161:                     r4 = 'meshtastic';
  1182162:                     if(!(r40 !== r4)) { _fun18701_ip = 4731; continue _fun18701 }
  1182163: case 1832:
  1182164:                     r4 = 'samplingFrequencies';
  1182165:                     if(!(r40 !== r4)) { _fun18701_ip = 4495; continue _fun18701 }
  1182166: case 1843:
  1182167:                     r4 = 'saveExportAndRestore';
  1182168:                     if(!(r40 !== r4)) { _fun18701_ip = 3770; continue _fun18701 }
  1182169: case 1854:
  1182170:                     r4 = 'standardisation';
  1182171:                     if(!(r40 !== r4)) { _fun18701_ip = 3555; continue _fun18701 }
  1182172: case 1865:
  1182173:                     r4 = r40.startsWith;
  1182174:                     r25 = 'sensorZoo_';
  1182175:                     r4 = r4.bind(r40)(r25);
  1182176:                     if(r4) { _fun18701_ip = 2630; continue _fun18701 }
  1182177: case 1885:
  1182178:                     r4 = 'sensorZooBackup';
  1182179:                     if(!(r40 !== r4)) { _fun18701_ip = 2478; continue _fun18701 }
  1182180: case 1896:
  1182181:                     r4 = 'orderSensors';
  1182182:                     if(!(r40 !== r4)) { _fun18701_ip = 2321; continue _fun18701 }
  1182183: case 1907:
  1182184:                     r4 = 'annotationPresets';
  1182185:                     if(!(r40 !== r4)) { _fun18701_ip = 1917; continue _fun18701 }
  1182186: case 1915:
  1182187:                     return r3;
  1182188: case 1917:
  1182189:                     r70 = _closure0_slot42;
  1182190:                     r53 = r70.jsxs;
  1182191:                     r23 = r70.Fragment;
  1182192:                     r64 = r70.jsx;
  1182193:                     r4 = _closure0_slot24;
  1182194:                     r62 = r4.Prompt;
  1182195:                     r4 = {'title': null, 'message': null, 'isVisible': null, 'setDialog': null, 'submitButtonText': null, 'onSubmit': null, 'primaryColor': null};
  1182196:                     r73 = _closure0_slot36;
  1182197:                     r72 = r73.i18n;
  1182198:                     r71 = r72.t;
  1182199:                     r69 = 'settings.annotationPresets.addAnnotationPreset';
  1182200:                     r69 = r71.bind(r72)(r69);
  1182201:                     r4[0] = r69;
  1182202:                     r72 = r73.i18n;
  1182203:                     r71 = r72.t;
  1182204:                     r69 = 'settings.annotationPresets.addAnnotationPresetMessage';
  1182205:                     r69 = r71.bind(r72)(r69);
  1182206:                     r4[1] = r69;
  1182207:                     r4[2] = r68;
  1182208:                     r68 = function(a0) { // Original name: setDialog, environment: r12
  1182209:                         r2 = _closure1_slot13;
  1182210:                         r0 = undefined;
  1182211:                         r1 = a0;
  1182212:                         r1 = r2.bind(r0)(r1);
  1182213:                         return r1;
  1182214:                     };
  1182215:                     r4[3] = r68;
  1182216:                     r71 = r73.i18n;
  1182217:                     r69 = r71.t;
  1182218:                     r68 = 'common.add';
  1182219:                     r68 = r69.bind(r71)(r68);
  1182220:                     r4[4] = r68;
  1182221:                     r68 = function(a0) { // Original name: onSubmit, environment: r12
  1182222:                         _fun28895: for(var _fun28895_ip = 0; ; ) switch(_fun28895_ip) {
  1182223: case 0:
  1182224:                             r3 = a0;
  1182225:                             r2 = r3.trim;
  1182226:                             r7 = r2.bind(r3)();
  1182227:                             r2 = '';
  1182228:                             if(!(r7 !== r2)) { _fun28895_ip = 250; continue _fun28895 }
  1182229: case 23:
  1182230:                             r3 = _closure0_slot26;
  1182231:                             r5 = r3.getAnnotationPresets;
  1182232:                             r6 = _closure1_slot4;
  1182233:                             r1 = undefined;
  1182234:                             r8 = r5.bind(r1)(r6);
  1182235:                             r5 = r8.includes;
  1182236:                             r5 = r5.bind(r8)(r7);
  1182237:                             if(r5) { _fun28895_ip = 182; continue _fun28895 }
  1182238: case 63:
  1182239:                             r5 = r7.length;
  1182240:                             r0 = 100;
  1182241:                             if(!(!(r5 > r0))) { _fun28895_ip = 114; continue _fun28895 }
  1182242: case 75:
  1182243:                             r5 = r3.setAnnotationPresets;
  1182244:                             r4 = _closure1_slot5;
  1182245:                             r3 = r3.getAnnotationPresets;
  1182246:                             r6 = r3.bind(r1)(r6);
  1182247:                             r3 = r6.concat;
  1182248:                             r3 = r3.bind(r6)(r7);
  1182249:                             r3 = r5.bind(r1)(r4, r3);
  1182250:                             return r1;
  1182251: case 114:
  1182252:                             r3 = _closure0_slot6;
  1182253:                             r6 = r3.Alert;
  1182254:                             r5 = r6.alert;
  1182255:                             r3 = _closure0_slot36;
  1182256:                             r7 = r3.i18n;
  1182257:                             r4 = r7.t;
  1182258:                             r3 = 'settings.annotationPresets.presetTooLong';
  1182259:                             r4 = r4.bind(r7)(r3);
  1182260:                             r3 = _closure0_slot36;
  1182261:                             r8 = r3.i18n;
  1182262:                             r7 = r8.t;
  1182263:                             r3 = 'settings.annotationPresets.presetTooLongMessage';
  1182264:                             r3 = r7.bind(r8)(r3);
  1182265:                             r3 = r5.bind(r6)(r4, r3);
  1182266:                             return r1;
  1182267: case 182:
  1182268:                             r3 = _closure0_slot6;
  1182269:                             r5 = r3.Alert;
  1182270:                             r4 = r5.alert;
  1182271:                             r3 = _closure0_slot36;
  1182272:                             r7 = r3.i18n;
  1182273:                             r6 = r7.t;
  1182274:                             r3 = 'settings.annotationPresets.duplicateAnnotation';
  1182275:                             r3 = r6.bind(r7)(r3);
  1182276:                             r2 = _closure0_slot36;
  1182277:                             r7 = r2.i18n;
  1182278:                             r6 = r7.t;
  1182279:                             r2 = 'settings.annotationPresets.duplicateAnnotationMessage';
  1182280:                             r2 = r6.bind(r7)(r2);
  1182281:                             r2 = r4.bind(r5)(r3, r2);
  1182282:                             return r1;
  1182283: case 250:
  1182284:                             r3 = _closure0_slot6;
  1182285:                             r5 = r3.Alert;
  1182286:                             r4 = r5.alert;
  1182287:                             r3 = _closure0_slot36;
  1182288:                             r7 = r3.i18n;
  1182289:                             r6 = r7.t;
  1182290:                             r3 = 'settings.annotationPresets.emptyAnnotation';
  1182291:                             r3 = r6.bind(r7)(r3);
  1182292:                             r2 = _closure0_slot36;
  1182293:                             r7 = r2.i18n;
  1182294:                             r6 = r7.t;
  1182295:                             r2 = 'settings.annotationPresets.emptyAnnotationMessage';
  1182296:                             r2 = r6.bind(r7)(r2);
  1182297:                             r2 = r4.bind(r5)(r3, r2);
  1182298:                             r1 = undefined;
  1182299:                             return r1;
  1182300:                         }
  1182301:                     };
  1182302:                     r4[5] = r68;
  1182303:                     r4[6] = r11;
  1182304:                     r4 = r64.bind(r3)(r62, r4);
  1182305:                     r62 = new Array(4);
  1182306:                     r62[0] = r4;
  1182307:                     r69 = r70.jsx;
  1182308:                     r4 = _closure0_slot6;
  1182309:                     r68 = r4.Text;
  1182310:                     r64 = {'style': null, 'children': null};
  1182311:                     r71 = {};
  1182312:                     r80 = _closure0_slot44;
  1182313:                     r81 = r71;
  1182314:                     r72 = copyDataProperties(r82, r81);
  1182315:                     r72 = 15;
  1182316:                     r71['marginBottom'] = r72;
  1182317:                     r64[0] = r71;
  1182318:                     r74 = r73.i18n;
  1182319:                     r72 = r74.t;
  1182320:                     r71 = 'settings.annotationPresets.infoText';
  1182321:                     r71 = r72.bind(r74)(r71);
  1182322:                     r64[1] = r71;
  1182323:                     r64 = r69.bind(r3)(r68, r64);
  1182324:                     r62[1] = r64;
  1182325:                     r69 = r70.jsx;
  1182326:                     r68 = _closure0_slot94;
  1182327:                     r64 = {'state': null, 'setState': null, 'accentColor': null, 'isInStudy': null};
  1182328:                     r64[0] = r15;
  1182329:                     r64[1] = r13;
  1182330:                     r64[2] = r11;
  1182331:                     r64[3] = r8;
  1182332:                     r64 = r69.bind(r3)(r68, r64);
  1182333:                     r62[2] = r64;
  1182334:                     r64 = !r8;
  1182335:                     if(r8) { _fun18701_ip = 2299; continue _fun18701 }
  1182336: case 2192:
  1182337:                     r69 = r70.jsx;
  1182338:                     r68 = r4.View;
  1182339:                     r4 = {'style': null, 'children': null};
  1182340:                     r71 = {'marginLeft': 'auto', 'marginRight': 20, 'marginVertical': 15};
  1182341:                     r4[0] = r71;
  1182342:                     r72 = r70.jsx;
  1182343:                     r70 = _closure0_slot28;
  1182344:                     r71 = r70.PillButton;
  1182345:                     r70 = {'icon': 'plus', 'text': null, 'backgroundColor': null, 'onPress': null};
  1182346:                     r75 = r73.i18n;
  1182347:                     r74 = r75.t;
  1182348:                     r73 = 'settings.annotationPresets.addPreset';
  1182349:                     r73 = r74.bind(r75)(r73);
  1182350:                     r70[1] = r73;
  1182351:                     r70[2] = r11;
  1182352:                     r73 = function() { // Original name: onPress, environment: r12
  1182353:                         _fun28896: for(var _fun28896_ip = 0; ; ) switch(_fun28896_ip) {
  1182354: case 0:
  1182355:                             r5 = _closure0_slot26;
  1182356:                             r6 = r5.getAnnotationPresets;
  1182357:                             r4 = _closure1_slot4;
  1182358:                             r2 = undefined;
  1182359:                             r4 = r6.bind(r2)(r4);
  1182360:                             r4 = r4.length;
  1182361:                             r5 = r5.freeTierLimits;
  1182362:                             r5 = r5.annotationPresets;
  1182363:                             if(!(r4 >= r5)) { _fun28896_ip = 58; continue _fun28896 }
  1182364: case 48:
  1182365:                             r5 = _closure1_slot8;
  1182366:                             r1 = null;
  1182367:                             if(!(r5 != r1)) { _fun28896_ip = 142; continue _fun28896 }
  1182368: case 58:
  1182369:                             r0 = 100;
  1182370:                             if(!(!(r4 >= r0))) { _fun28896_ip = 78; continue _fun28896 }
  1182371: case 65:
  1182372:                             r4 = _closure1_slot13;
  1182373:                             r1 = true;
  1182374:                             r4 = r4.bind(r2)(r1);
  1182375:                             return r2;
  1182376: case 78:
  1182377:                             r4 = _closure0_slot6;
  1182378:                             r7 = r4.Alert;
  1182379:                             r6 = r7.alert;
  1182380:                             r4 = _closure0_slot36;
  1182381:                             r10 = r4.i18n;
  1182382:                             r8 = r10.t;
  1182383:                             r5 = 'settings.annotationPresets.maximumPresetsReached';
  1182384:                             r5 = r8.bind(r10)(r5);
  1182385:                             r10 = r4.i18n;
  1182386:                             r8 = r10.t;
  1182387:                             r4 = 'settings.annotationPresets.maximumPresetsReachedMessage';
  1182388:                             r4 = r8.bind(r10)(r4);
  1182389:                             r4 = r6.bind(r7)(r5, r4);
  1182390:                             return r2;
  1182391: case 142:
  1182392:                             r4 = _closure0_slot6;
  1182393:                             r7 = r4.Alert;
  1182394:                             r6 = r7.alert;
  1182395:                             r10 = _closure0_slot36;
  1182396:                             r5 = r10.i18n;
  1182397:                             r4 = r5.t;
  1182398:                             r3 = 'settings.annotationPresets.subscribeToAddMorePresets';
  1182399:                             r5 = r4.bind(r5)(r3);
  1182400:                             r8 = r10.i18n;
  1182401:                             r4 = r8.t;
  1182402:                             r3 = 'settings.annotationPresets.subscribeToAddMorePresetsMessage';
  1182403:                             r4 = r4.bind(r8)(r3);
  1182404:                             r8 = {'text': null, 'style': 'cancel'};
  1182405:                             r12 = r10.i18n;
  1182406:                             r11 = r12.t;
  1182407:                             r3 = 'settings.annotationPresets.okay';
  1182408:                             r3 = r11.bind(r12)(r3);
  1182409:                             r8[0] = r3;
  1182410:                             r3 = new Array(2);
  1182411:                             r3[0] = r8;
  1182412:                             r8 = {'text': null, 'onPress': null};
  1182413:                             r12 = r10.i18n;
  1182414:                             r11 = r12.t;
  1182415:                             r10 = 'settings.annotationPresets.upgradeButton';
  1182416:                             r10 = r11.bind(r12)(r10);
  1182417:                             r8[0] = r10;
  1182418:                             r9 = function() { // Original name: onPress, environment: r9
  1182419:                                 r4 = _closure1_slot0;
  1182420:                                 r3 = r4.navigate;
  1182421:                                 r2 = 'Subscribe';
  1182422:                                 r1 = {'logReason': 'Subscription nag: annotation presets'};
  1182423:                                 r1 = r3.bind(r4)(r2, r1);
  1182424:                                 r0 = undefined;
  1182425:                                 return r0;
  1182426:                             };
  1182427:                             r8[1] = r9;
  1182428:                             r3[1] = r8;
  1182429:                             r3 = r6.bind(r7)(r5, r4, r3);
  1182430:                             return r2;
  1182431:                         }
  1182432:                     };
  1182433:                     r70[3] = r73;
  1182434:                     r70 = r72.bind(r3)(r71, r70);
  1182435:                     r4[1] = r70;
~~~

### Location Prewarm Settings row and its feature-flag gate — pseudo-source 1,184,200–1,184,320

~~~text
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
~~~

### Logger recording-start LocationNavigation read and subsequent descriptor construction — pseudo-source 1,441,600–1,441,700

~~~text
  1441600:                             r61 = r61.sampleFrequencyMs;
  1441601:                             r58[1] = r61;
  1441602:                             r58 = r59.bind(r60)(r58);
  1441603: case 2787:
  1441604:                             r58 = _closure1_slot19;
  1441605:                             r59 = _env_r58_slot25;
  1441606:                             if(!r59) { _fun35908_ip = 2849; continue _fun35908 }
  1441607: case 2798:
  1441608:                             r58 = _env_r58_slot1;
  1441609:                             r59 = r58.sensors;
  1441610:                             r58 = r59.indexOf;
  1441611:                             r58 = r58.bind(r59)(r26);
  1441612:                             if(!(r58 === r32)) { _fun35908_ip = 2849; continue _fun35908 }
  1441613: case 2822:
  1441614:                             r59 = _closure1_slot19;
  1441615:                             r61 = _env_r59_slot24;
  1441616:                             r60 = r61.filter;
  1441617:                             r58 = function(a0) {
  1441618:                                 r1 = a0;
  1441619:                                 r2 = r1.name;
  1441620:                                 r1 = 'Accelerometer';
  1441621:                                 r0 = r2 !== r1;
  1441622:                                 return r0;
  1441623:                             };
  1441624:                             r58 = r60.bind(r61)(r58);
  1441625:                             _env_r59_slot24 = r58;
  1441626: case 2849:
  1441627:                             r58 = _closure1_slot19;
  1441628:                             r61 = _env_r58_slot24;
  1441629:                             r60 = r61.find;
  1441630:                             r59 = function(a0) {
  1441631:                                 r1 = a0;
  1441632:                                 r2 = r1.name;
  1441633:                                 r1 = 'Location';
  1441634:                                 r0 = r2 === r1;
  1441635:                                 return r0;
  1441636:                             };
  1441637:                             r59 = r60.bind(r61)(r59);
  1441638:                             _env_r58_slot26 = r59;
  1441639:                             r58 = _env_r58_slot26;
  1441640:                             if(!r58) { _fun35908_ip = 3020; continue _fun35908 }
  1441641: case 2886:
  1441642:                             r58 = _closure1_slot19;
  1441643:                             r59 = _closure1_slot20;
  1441644:                             r59 = _env_r59_slot38;
  1441645:                             r59 = r59.getAdditionalLocation;
  1441646:                             r58 = _env_r58_slot1;
  1441647:                             r58 = r59.bind(r55)(r58);
  1441648:                             if(!r58) { _fun35908_ip = 3020; continue _fun35908 }
  1441649: case 2916:
  1441650:                             r61 = _closure1_slot19;
  1441651:                             r62 = _closure1_slot20;
  1441652:                             r60 = _env_r61_slot24;
  1441653:                             r59 = r60.push;
  1441654:                             r58 = {'name': 'LocationNetwork', 'sampleFrequencyMs': null};
  1441655:                             r63 = _env_r62_slot38;
  1441656:                             r64 = r63.getSensorSpeed;
  1441657:                             r63 = _env_r61_slot1;
  1441658:                             r63 = r64.bind(r55)(r63, r27);
  1441659:                             r58[1] = r63;
  1441660:                             r58 = r59.bind(r60)(r58);
  1441661:                             r60 = _env_r61_slot24;
  1441662:                             r59 = r60.push;
  1441663:                             r58 = {'name': 'LocationGps', 'sampleFrequencyMs': null};
  1441664:                             r62 = _env_r62_slot38;
  1441665:                             r62 = r62.getSensorSpeed;
  1441666:                             r61 = _env_r61_slot1;
  1441667:                             r61 = r62.bind(r55)(r61, r27);
  1441668:                             r58[1] = r61;
  1441669:                             r58 = r59.bind(r60)(r58);
  1441670: case 3020:
  1441671:                             r58 = _closure1_slot19;
  1441672:                             r59 = _env_r58_slot26;
  1441673:                             if(!r59) { _fun35908_ip = 3054; continue _fun35908 }
  1441674: case 3031:
  1441675:                             r59 = _closure1_slot20;
  1441676:                             r59 = _env_r59_slot38;
  1441677:                             r59 = r59.getLocationNavigation;
  1441678:                             r58 = _env_r58_slot1;
  1441679:                             r58 = r59.bind(r55)(r58);
  1441680: case 3054:
  1441681:                             r58 = _closure1_slot19;
  1441682:                             r61 = ['Battery', 'Battery Temp', 'Brightness', 'Network', 'WiFi'];
  1441683:                             r60 = r61.forEach;
  1441684:                             r59 = function(a0) { // Environment: r58
  1441685:                                 _fun38091: for(var _fun38091_ip = 0; ; ) switch(_fun38091_ip) {
  1441686: case 0:
  1441687:                                     NewInnerEnvironmentToken(dest_register=2, parent_register=1, number_of_slots=1);
  1441688:                                     r6 = a0;
  1441689:                                     _env_r2_slot0 = r6;
  1441690:                                     r4 = _env_r3_slot24;
  1441691:                                     r3 = r4.find;
  1441692:                                     r2 = function(a0) { // Environment: r2
  1441693:                                         r1 = a0;
  1441694:                                         r2 = r1.name;
  1441695:                                         r1 = _env_r1_slot0;
  1441696:                                         r0 = r2 === r1;
  1441697:                                         return r0;
  1441698:                                     };
  1441699:                                     r4 = r3.bind(r4)(r2);
  1441700:                                     if(!r4) { _fun38091_ip = 86; continue _fun38091 }
~~~

### Logger focus-bound Location Prewarm effect, permission check, watcher callback, and cleanup — pseudo-source 1,447,225–1,447,580

~~~text
  1447225:                     r0 = r3.getSensorEnabled;
  1447226:                     r7 = 'Microphone';
  1447227:                     r0 = r0.bind(r4)(r2, r7);
  1447228:                     if(!r0) { _fun21628_ip = 1960; continue _fun21628 }
  1447229: case 1940:
  1447230:                     r5 = r3.getSensorSpeed;
  1447231:                     r7 = r5.bind(r4)(r2, r7);
  1447232:                     r5 = 'disable';
  1447233:                     r0 = r7 !== r5;
  1447234: case 1960:
  1447235:                     _closure1_slot39 = r0;
  1447236:                     r0 = r3.getRulesEnabled;
  1447237:                     r24 = r0.bind(r4)(r2);
  1447238:                     _closure1_slot40 = r24;
  1447239:                     r0 = r3.getRules;
  1447240:                     r15 = r0.bind(r4)(r2);
  1447241:                     r17 = r15.length;
  1447242:                     _closure1_slot41 = r17;
  1447243:                     r0 = r3.getSensorSectionOrder;
  1447244:                     r11 = r0.bind(r4)(r2);
  1447245:                     r0 = r3.getCheckpoint;
  1447246:                     r0 = r0.bind(r4)(r2);
  1447247:                     r5 = r3.getAnnotationPresets;
  1447248:                     r5 = r5.bind(r4)(r2);
  1447249:                     r7 = r3.getCustomerId;
  1447250:                     r45 = r7.bind(r4)(r2);
  1447251:                     _closure1_slot42 = r45;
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
  1447276:                     r50 = new Array(4);
  1447277:                     r50[0] = r29;
  1447278:                     r50[1] = r23;
  1447279:                     r50[2] = r36;
  1447280:                     r50[3] = r26;
  1447281:                     r36 = function() { // Environment: r22
  1447282:                         _fun30392: for(var _fun30392_ip = 0; ; ) switch(_fun30392_ip) {
  1447283: case 0:
  1447284:                             r2 = _closure1_slot45;
  1447285:                             if(!r2) { _fun30392_ip = 64; continue _fun30392 }
  1447286: case 10:
  1447287:                             r2 = _closure1_slot46;
  1447288:                             if(!r2) { _fun30392_ip = 64; continue _fun30392 }
  1447289: case 17:
  1447290:                             r2 = _closure1_slot44;
  1447291:                             if(!r2) { _fun30392_ip = 64; continue _fun30392 }
  1447292: case 24:
  1447293:                             r1 = _closure1_slot1;
  1447294:                             if(r1) { _fun30392_ip = 64; continue _fun30392 }
  1447295: case 31:
  1447296:                             r2 = async function() { // Original name: startPrewarming, environment: r1
  1447297:                                 r0 = undefined;
  1447298:                                 r2 = undefined;
  1447299:                                 r2 = arguments;
  1447300:                                 r4 = r2;
  1447301:                                 r3 = makeAsyncIterator;
  1447302:                                 r2 = function* () { // Original name: ?anon_2_startPrewarming, environment: r2
  1447303:                                     r0 = 0;
  1447304:                                     var _closure3_slot4 = r0;
  1447305:                                     var _closure3_slot5 = r0;
  1447306:                                     var _closure3_slot3 = r0;
  1447307:                                     r1 = function* () { // Original name: ?anon_2_startPrewarming, environment: r1
  1447308:                                         _fun39143: for(var _fun39143_ip = 0; ; ) switch(_fun39143_ip) {
  1447309: case 0:
  1447310:                                             r0 = _closure3_slot5;
  1447311:                                             r2 = r0;
  1447312:                                             r4 = 2;
  1447313:                                             if(!(r0 !== r4)) { _fun39143_ip = 537; continue _fun39143 }
  1447314: case 20:
  1447315:                                             r0 = arguments[1];
  1447316:                                             r3 = arguments[0];
  1447317:                                             r15 = r2;
  1447318:                                             r7 = 3;
  1447319:                                             r5 = 1;
  1447320:                                             r14 = 0;
  1447321:                                             r11 = undefined;
  1447322:                                             r9 = 'granted';
  1447323:                                             r8 = null;
  1447324:                                             if(!(r15 !== r7)) { _fun39143_ip = 507; continue _fun39143 }
  1447325: case 63: // try_start_0
  1447326:                                             r2 = r4;
  1447327:                                             _closure3_slot5 = r4;
  1447328:                                             r15 = _closure3_slot4;
  1447329:                                             if(!(r14 !== r15)) { _fun39143_ip = 372; continue _fun39143 }
  1447330: case 81:
  1447331:                                             if(!(r5 !== r15)) { _fun39143_ip = 349; continue _fun39143 }
  1447332: case 88:
  1447333:                                             if(!(r4 !== r15)) { _fun39143_ip = 186; continue _fun39143 }
  1447334: case 92:
  1447335:                                             if(!(r3 !== r5)) { _fun39143_ip = 177; continue _fun39143 }
  1447336: case 96:
  1447337:                                             if(!(r3 !== r4)) { _fun39143_ip = 154; continue _fun39143 }
  1447338: case 100:
  1447339:                                             r16 = _closure3_slot0;
  1447340:                                             r15 = _closure3_slot1;
  1447341:                                             _env_r16_slot1 = r0;
  1447342:                                             r17 = _env_r15_slot1;
  1447343:                                             r16 = _env_r16_slot1;
  1447344:                                             if(r17) { _fun39143_ip = 132; continue _fun39143 }
  1447345: case 123:
  1447346:                                             _env_r15_slot0 = r16;
  1447347:                                             _fun39143_ip = 311; continue _fun39143;
  1447348: case 132:
  1447349:                                             r15 = r16.remove;
  1447350:                                             if(!(r15 != r8)) { _fun39143_ip = 311; continue _fun39143 }
  1447351: case 145:
  1447352:                                             r15 = r15.bind(r16)();
  1447353:                                             _fun39143_ip = 311; continue _fun39143;
  1447354: case 154:
  1447355:                                             _closure3_slot3 = r14;
  1447356:                                             r2 = r7;
  1447357:                                             _closure3_slot5 = r7;
  1447358: case 165: // try_end0
  1447359:                                             r15 = {'value': null, 'done': true};
  1447360:                                             r15[0] = r0;
  1447361:                                             return r15;
  1447362: case 177: // try_start_1
  1447363:                                             r2 = r7;
  1447364:                                             _closure3_slot5 = r7;
  1447365:                                             throw r0;
  1447366: case 186:
  1447367:                                             if(!(r3 !== r5)) { _fun39143_ip = 340; continue _fun39143 }
  1447368: case 193:
  1447369:                                             if(!(r3 !== r4)) { _fun39143_ip = 317; continue _fun39143 }
  1447370: case 197:
  1447371:                                             r15 = _closure3_slot0;
  1447372:                                             r16 = r0.status;
  1447373:                                             _env_r15_slot0 = r16;
  1447374:                                             r15 = _env_r15_slot0;
  1447375:                                             if(!(r15 === r9)) { _fun39143_ip = 311; continue _fun39143 }
  1447376: case 218:
  1447377:                                             r16 = _closure3_slot1;
  1447378:                                             r15 = _env_r16_slot1;
  1447379:                                             if(r15) { _fun39143_ip = 311; continue _fun39143 }
  1447380: case 229:
  1447381:                                             r15 = _closure3_slot0;
  1447382:                                             r18 = _closure1_slot10;
  1447383:                                             r17 = r18.watchPositionAsync;
  1447384:                                             r16 = {'accuracy': null, 'timeInterval': 1000, 'distanceInterval': 0};
  1447385:                                             r19 = _closure1_slot10;
  1447386:                                             r19 = r19.Accuracy;
  1447387:                                             r19 = r19.High;
  1447388:                                             r16[0] = r19;
  1447389:                                             r15 = function(a0) { // Environment: r15
  1447390:                                                 _fun39641: for(var _fun39641_ip = 0; ; ) switch(_fun39641_ip) {
  1447391: case 0:
  1447392:                                                     r4 = a0;
  1447393:                                                     r2 = null;
  1447394:                                                     r3 = r4 == r2;
  1447395:                                                     r1 = undefined;
  1447396:                                                     r5 = undefined;
  1447397:                                                     if(r3) { _fun39641_ip = 37; continue _fun39641 }
  1447398: case 16:
  1447399:                                                     r4 = r4.coords;
  1447400:                                                     r3 = r4 == r2;
  1447401:                                                     r5 = undefined;
  1447402:                                                     if(r3) { _fun39641_ip = 37; continue _fun39641 }
  1447403: case 31:
  1447404:                                                     r5 = r4.accuracy;
  1447405: case 37:
  1447406:                                                     var _closure3_slot0 = r5;
  1447407:                                                     if(!(r5 != r2)) { _fun39641_ip = 76; continue _fun39641 }
  1447408: case 51:
  1447409:                                                     r0 = 0;
  1447410:                                                     if(!(!(r5 < r0))) { _fun39641_ip = 76; continue _fun39641 }
  1447411: case 57:
  1447412:                                                     r5 = _closure2_slot19;
  1447413:                                                     r4 = function(a0) { // Environment: r4
  1447414:                                                         _fun39868: for(var _fun39868_ip = 0; ; ) switch(_fun39868_ip) {
  1447415: case 0:
  1447416:                                                             r1 = a0;
  1447417:                                                             r0 = global;
  1447418:                                                             r3 = r0.Math;
  1447419:                                                             r2 = r3.round;
  1447420:                                                             r0 = _closure3_slot0;
  1447421:                                                             r0 = r2.bind(r3)(r0);
  1447422:                                                             if(!(r1 === r0)) { _fun39868_ip = 35; continue _fun39868 }
  1447423: case 32:
  1447424:                                                             r0 = r1;
  1447425: case 35:
  1447426:                                                             return r0;
  1447427:                                                         }
  1447428:                                                     };
  1447429:                                                     r4 = r5.bind(r1)(r4);
  1447430:                                                     return r1;
  1447431: case 76:
  1447432:                                                     return r1;
  1447433:                                                 }
  1447434:                                             };
  1447435:                                             r16 = r17.bind(r18)(r16, r15);
  1447436:                                             _closure3_slot4 = r7;
  1447437:                                             r2 = r5;
  1447438:                                             _closure3_slot5 = r5;
  1447439: case 299: // try_end1
  1447440:                                             r15 = {'value': null, 'done': false};
  1447441:                                             r15[0] = r16;
  1447442:                                             return r15;
  1447443: case 311: // try_start_2
  1447444:                                             _closure3_slot3 = r14;
  1447445:                                             _fun39143_ip = 357; continue _fun39143;
  1447446: case 317:
  1447447:                                             _closure3_slot3 = r14;
  1447448:                                             r2 = r7;
  1447449:                                             _closure3_slot5 = r7;
  1447450: case 328: // try_end2
  1447451:                                             r15 = {'value': null, 'done': true};
  1447452:                                             r15[0] = r0;
  1447453:                                             return r15;
  1447454: case 340: // try_start_3
  1447455:                                             r2 = r7;
  1447456:                                             _closure3_slot5 = r7;
  1447457:                                             throw r0;
  1447458: case 349:
  1447459:                                             r6 = _closure3_slot2;
  1447460:                                             _closure3_slot3 = r14;
  1447461: case 357:
  1447462:                                             r2 = r7;
  1447463:                                             _closure3_slot5 = r7;
  1447464: case 364: // try_end3
  1447465:                                             r15 = {'value': undefined, 'done': true};
  1447466:                                             return r15;
  1447467: case 372: // try_start_4
  1447468:                                             if(!(r3 !== r5)) { _fun39143_ip = 463; continue _fun39143 }
  1447469: case 376:
  1447470:                                             if(!(r3 !== r4)) { _fun39143_ip = 444; continue _fun39143 }
  1447471: case 380:
  1447472:                                             var _closure3_slot1 = r13;
  1447473:                                             var _closure3_slot0 = r15;
  1447474:                                             var _closure3_slot0 = r11;
  1447475:                                             var _closure3_slot1 = r11;
  1447476:                                             _closure3_slot3 = r5;
  1447477:                                             r16 = _closure1_slot10;
  1447478:                                             r15 = r16.getForegroundPermissionsAsync;
  1447479:                                             r16 = r15.bind(r16)();
  1447480:                                             _closure3_slot4 = r4;
  1447481:                                             r2 = r5;
  1447482:                                             _closure3_slot5 = r5;
  1447483: case 432: // try_end4
  1447484:                                             r15 = {'value': null, 'done': false};
  1447485:                                             r15[0] = r16;
  1447486:                                             return r15;
  1447487: case 444: // try_start_5
  1447488:                                             r2 = r7;
  1447489:                                             _closure3_slot5 = r7;
  1447490: case 451: // try_end5
  1447491:                                             r15 = {'value': null, 'done': true};
  1447492:                                             r15[0] = r0;
  1447493:                                             return r15;
  1447494: case 463: // try_start_6
  1447495:                                             r2 = r7;
  1447496:                                             _closure3_slot5 = r7;
  1447497:                                             throw r0;
  1447498: case 472: // try_end6 // catch_target0 // catch_target1 // catch_target2 // catch_target3 // catch_target4 // catch_target5 // catch_target6
  1447499:                                             CatchBlockStart(arg_register=15);
  1447500:                                             r6 = r15;
  1447501:                                             var _closure3_slot2 = r15;
  1447502:                                             r15 = _closure3_slot3;
  1447503:                                             if(!(r14 !== r15)) { _fun39143_ip = 498; continue _fun39143 }
  1447504: case 489:
  1447505:                                             _closure3_slot4 = r5;
  1447506:                                             _fun39143_ip = 63; continue _fun39143;
  1447507: case 498:
  1447508:                                             r2 = r7;
  1447509:                                             _closure3_slot5 = r7;
  1447510:                                             throw r6;
  1447511: case 507:
  1447512:                                             if(!(r3 !== r5)) { _fun39143_ip = 535; continue _fun39143 }
  1447513: case 511:
  1447514:                                             if(!(r3 !== r4)) { _fun39143_ip = 523; continue _fun39143 }
  1447515: case 515:
  1447516:                                             r3 = {'value': undefined, 'done': true};
  1447517:                                             return r3;
  1447518: case 523:
  1447519:                                             r3 = {'value': null, 'done': true};
  1447520:                                             r3[0] = r0;
  1447521:                                             return r3;
  1447522: case 535:
  1447523:                                             throw r0;
  1447524: case 537:
  1447525:                                             r0 = 3;
  1447526:                                             r2 = r0;
  1447527:                                             _closure3_slot5 = r0;
  1447528:                                             r21 = 'Generator functions may not be called on executing generators';
  1447529:                                             r0 = throwTypeError(r22);
  1447530:                                         }
  1447531:                                     };
  1447532:                                     return r1;
  1447533:                                 };
  1447534:                                 r1 = this;
  1447535:                                 r2 = r3.bind(r0)(r2, r1, r4);
  1447536:                                 return r2;
  1447537:                             };
  1447538:                             r0 = null;
  1447539:                             var _closure2_slot0 = r0;
  1447540:                             r0 = false;
  1447541:                             var _closure2_slot1 = r0;
  1447542:                             r0 = undefined;
  1447543:                             r2 = r2.bind(r0)();
  1447544:                             r1 = function() { // Environment: r1
  1447545:                                 _fun35923: for(var _fun35923_ip = 0; ; ) switch(_fun35923_ip) {
  1447546: case 0:
  1447547:                                     r0 = true;
  1447548:                                     _closure2_slot1 = r0;
  1447549:                                     r3 = _closure1_slot19;
  1447550:                                     r1 = null;
  1447551:                                     r0 = undefined;
  1447552:                                     r3 = r3.bind(r0)(r1);
  1447553:                                     r3 = _closure2_slot0;
  1447554:                                     if(!r3) { _fun35923_ip = 60; continue _fun35923 }
  1447555: case 32:
  1447556:                                     r3 = r3.remove;
  1447557:                                     if(!(typeof r3 === 'object')) { _fun35923_ip = 60; continue _fun35923 }
  1447558: case 46:
  1447559:                                     r3 = _closure2_slot0;
  1447560:                                     r2 = r3.remove;
  1447561:                                     r2 = r2.bind(r3)();
  1447562: case 60:
  1447563:                                     return r0;
  1447564:                                 }
  1447565:                             };
  1447566:                             return r1;
  1447567: case 64:
  1447568:                             r0 = undefined;
  1447569:                             return r0;
  1447570:                         }
  1447571:                     };
  1447572:                     r36 = r51.bind(r49)(r36, r50);
  1447573:                     r36 = _closure0_slot63;
  1447574:                     r50 = r36.useMeshtasticLastSent;
  1447575:                     r58 = r50.bind(r4)();
  1447576:                     r50 = _closure0_slot124;
  1447577:                     r50 = r50.bind(r25)();
  1447578:                     r51 = r49.useState;
  1447579:                     r51 = r51.bind(r49)(r27);
  1447580:                     r64 = r51;
~~~

## 2. Static source-to-effect conclusions

### ST-05 — Location Prewarm and LocationNavigation

- Location Prewarm defaults to false. Its Settings row is rendered only when the original app prewarm feature flag is unlocked; that product gate is not a rebuild requirement.
- LoggerScreen effect dependencies include the Prewarm value, Location sensor enabled state, screen focus, and one additional captured guard. It starts only when Prewarm and Location are enabled, the screen is focused, and the guard permits it.
- The async path calls getForegroundPermissionsAsync() and starts watchPositionAsync() only when permission status is granted. No permission-request API is called by this path.
- The watcher uses High accuracy, timeInterval 1000 ms, and distanceInterval 0. Its callback reads reported accuracy and updates the displayed prewarming accuracy.
- Cleanup marks the effect inactive and removes the captured location subscription. The watcher is separate from the native recording Location provider and does not establish a change to recording sample cadence.
- getLocationNavigation defaults to false. The whole-bundle census below finds only its definition/registration, one Settings-component getter read whose result is overwritten immediately, and one Logger-start read whose result is overwritten before subsequent descriptor handling. setLocationNavigation has no recovered callsite beyond its definition/registration. No visible local Settings row or effective local consumer is recovered. Classify it as inert legacy/compatibility state, not an active Android feature.

### ST-06 — Annotation Presets reorder/delete

- OrderAnnotations reads persisted preset strings, maps them to draggable row objects, and enables dragging only outside Study mode.
- onDragEnd maps the reordered rows back to strings and calls setAnnotationPresets(stateUpdater, strings). This is the exact persisted-state setter, not merely a local component-state change.
- The delete icon opens a confirmation alert with Cancel and Delete actions. Cancel performs no state mutation. Confirm filters the selected name from the current list and calls the same setAnnotationPresets helper.
- The getter returns the default two presets only when the stored value is null/missing. Deleting the final preset therefore stores and preserves an empty array; it does not restore defaults.
- The Add flow is separate. Its duplicate/length checks and original three-preset product cap do not limit reorder/delete semantics and must not be copied into the rebuild.

## 3. Whole-bundle identifier census

The following counts include function declarations, property registration, and callsites. Use the source windows above to distinguish those roles; a getter/setter definition alone is not evidence of a UI control or a live consumer.

| Identifier | Occurrences | Pseudo-source lines |
|---|---:|---|
| getLocationNavigation | 4 | 572728, 572746, 1181727, 1441677 |
| setLocationNavigation | 2 | 572747, 572756 |
| getLocationPrewarm | 4 | 572757, 572775, 1181729, 1447268 |
| setLocationPrewarm | 3 | 572776, 572785, 1184298 |
| getAnnotationPresets | 8 | 572990, 573008, 1176223, 1176344, 1182231, 1182245, 1182356, 1447247 |
| setAnnotationPresets | 5 | 573009, 573018, 1176342, 1176406, 1182243 |
| OrderAnnotations | 1 | 1176207 |
| onDragEnd | 23 | 1175906, 1175987, 1176046, 1176153, 1176221, 1176397, 1187491, 1188800, 1189272, 1189291, 1191230, 1395299, 1395320, 1395481, 1395517, 1474325, 1474336, 1527149, 1527153, 1544349, 1544375, 1545044, 1545086 |

## 4. Interpretation guardrails

- Location Prewarm is a separate Settings preference and LoggerScreen focus effect. Do not equate its watcher with the recording Location provider or claim it changes recording cadence without a traced consumer.
- LocationNavigation must be classified from the full getter/setter/consumer census, not from its preference name or the presence of a clean-install default.
- Annotation Presets reorder/delete completion requires joining the OrderAnnotations callbacks to the exact persisted-state setter. The Add flow is separate and must not be used as evidence for reorder/delete.
- Original subscription/quota/preset caps are product restrictions and are not rebuild requirements.

## 5. Runtime boundary

Permission prompts, actual foreground watcher delivery, accuracy updates, effect timing during route transitions, drag gestures, delete confirmation behavior, and persisted-state behavior on device remain runtime questions unless a separate recorded fixture establishes them.
