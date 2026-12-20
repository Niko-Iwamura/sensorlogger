# Export helper pseudo-source windows — Sensor Logger 1.72

Source: inspection/focused/original-app-pseudo-1.72.js.gz
This is reconstructed Hermes pseudo-source, not original JavaScript. Numeric labels are decompiler source-window positions, not original JS lines or raw HBC byte offsets.
Total pseudo-source lines: 1552155

## Function: prepareExport

Occurrences: 1

### Occurrence 1: pseudo-source line 1060945

~~~text
 1060937:                     };
 1060938:                     return r1;
 1060939:                 };
 1060940:                 r1 = this;
 1060941:                 r1 = r3.bind(r0)(r2, r1, r4);
 1060942:                 return r1;
 1060943:             };
 1060944:             var _closure0_slot36 = r10;
 1060945:             r9 = async function(a0, a1, a2, a3, a4, a5) { // Original name: prepareExport, environment: r2
 1060946:                 r0 = undefined;
 1060947:                 r1 = undefined;
 1060948:                 r1 = arguments;
 1060949:                 r4 = r1;
 1060950:                 r3 = makeAsyncIterator;
 1060951:                 r2 = function* (a0, a1, a2, a3, a4, a5) { // Original name: ?anon_2_prepareExport, environment: r1
 1060952:                     r2 = a0;
 1060953:                     var _closure1_slot0 = r2;
 1060954:                     r2 = a1;
 1060955:                     var _closure1_slot1 = r2;
 1060956:                     r2 = a2;
 1060957:                     var _closure1_slot2 = r2;
 1060958:                     r2 = a3;
 1060959:                     var _closure1_slot3 = r2;
 1060960:                     r2 = a4;
 1060961:                     var _closure1_slot4 = r2;
 1060962:                     r2 = a5;
 1060963:                     var _closure1_slot5 = r2;
 1060964:                     r0 = 0;
 1060965:                     var _closure1_slot8 = r0;
 1060966:                     var _closure1_slot9 = r0;
 1060967:                     r1 = function* (a0, a1, a2, a3, a4, a5) { // Original name: ?anon_2_prepareExport, environment: r1
 1060968:                         _fun34916: for(var _fun34916_ip = 0; ; ) switch(_fun34916_ip) {
 1060969: case 0:
 1060970:                             r0 = _closure1_slot9;
 1060971:                             r2 = r0;
 1060972:                             r4 = 2;
 1060973:                             if(!(r0 !== r4)) { _fun34916_ip = 737; continue _fun34916 }
 1060974: case 20:
 1060975:                             r0 = a1;
 1060976:                             r3 = a0;
 1060977:                             r5 = r2;
 1060978:                             r6 = 3;
 1060979:                             if(!(r5 !== r6)) { _fun34916_ip = 704; continue _fun34916 }
 1060980: case 39: // try_start_0
 1060981:                             r2 = r4;
 1060982:                             _closure1_slot9 = r4;
 1060983:                             r5 = _closure1_slot8;
 1060984:                             r7 = 0;
 1060985:                             if(!(r7 !== r5)) { _fun34916_ip = 283; continue _fun34916 }
 1060986: case 59:
 1060987:                             r5 = 1;
 1060988:                             if(!(r3 !== r5)) { _fun34916_ip = 274; continue _fun34916 }
 1060989: case 69:
 1060990:                             if(!(r3 !== r4)) { _fun34916_ip = 255; continue _fun34916 }
 1060991: case 76:
 1060992:                             r5 = _closure1_slot6;
 1060993:                             r8 = _closure1_slot7;
 1060994:                             r8 = _env_r8_slot5;
 1060995:                             r9 = r8.deactivateKeepAwake;
 1060996:                             r8 = 'export';
 1060997:                             r10 = undefined;
 1060998:                             r8 = r9.bind(r10)(r8);
 1060999:                             r9 = _env_r5_slot4;
 1061000:                             r8 = false;
 1061001:                             r8 = r9.bind(r10)(r8);
 1061002:                             r5 = _env_r5_slot10;
 1061003:                             r5 = r5.length;
 1061004:                             if(!(r5 > r7)) { _fun34916_ip = 228; continue _fun34916 }
 1061005: case 129:
 1061006:                             r5 = _closure1_slot6;
 1061007:                             r7 = _closure1_slot7;
 1061008:                             r8 = _env_r7_slot10;
 1061009:                             r9 = r8.Alert;
 1061010:                             r8 = r9.alert;
 1061011:                             r10 = _env_r7_slot28;
 1061012:                             r12 = r10.i18n;
 1061013:                             r11 = r12.t;
 1061014:                             r7 = 'detailsScreen.alerts.keptAsCsv.title';
 1061015:                             r7 = r11.bind(r12)(r7);
 1061016:                             r12 = r10.i18n;
 1061017:                             r11 = r12.t;
 1061018:                             r10 = {'files': null};
 1061019:                             r14 = _env_r5_slot10;
 1061020:                             r13 = r14.join;
 1061021:                             r5 = '\n';
 1061022:                             r5 = r13.bind(r14)(r5);
 1061023:                             r10[0] = r5;
 1061024:                             r5 = 'detailsScreen.alerts.keptAsCsv.message';
 1061025:                             r5 = r11.bind(r12)(r5, r10);
 1061026:                             r5 = r8.bind(r9)(r7, r5);
 1061027: case 228:
 1061028:                             r5 = _closure1_slot6;
 1061029:                             r7 = _env_r5_slot9;
 1061030:                             r2 = r6;
 1061031:                             _closure1_slot9 = r6;
 1061032: case 243: // try_end0
 1061033:                             r5 = {'value': null, 'done': true};
 1061034:                             r5[0] = r7;
 1061035:                             return r5;
 1061036: case 255: // try_start_1
 1061037:                             r2 = r6;
 1061038:                             _closure1_slot9 = r6;
 1061039: case 262: // try_end1
 1061040:                             r5 = {'value': null, 'done': true};
 1061041:                             r5[0] = r0;
 1061042:                             return r5;
 1061043: case 274: // try_start_2
 1061044:                             r2 = r6;
 1061045:                             _closure1_slot9 = r6;
 1061046:                             throw r0;
 1061047: case 283:
 1061048:                             r5 = 1;
 1061049:                             if(!(r3 !== r5)) { _fun34916_ip = 684; continue _fun34916 }
 1061050: case 293:
 1061051:                             if(!(r3 !== r4)) { _fun34916_ip = 665; continue _fun34916 }
 1061052: case 300:
 1061053:                             var _closure1_slot7 = r8;
 1061054:                             var _closure1_slot6 = r7;
 1061055:                             r11 = _closure1_slot0;
 1061056:                             var _closure1_slot0 = r11;
 1061057:                             r19 = _closure1_slot1;
 1061058:                             var _closure1_slot1 = r19;
 1061059:                             r18 = _closure1_slot2;
 1061060:                             var _closure1_slot2 = r18;
 1061061:                             r17 = _closure1_slot3;
 1061062:                             var _closure1_slot3 = r17;
 1061063:                             r10 = _closure1_slot4;
 1061064:                             var _closure1_slot4 = r10;
 1061065:                             r13 = _closure1_slot5;
 1061066:                             r9 = undefined;
 1061067:                             var _closure1_slot5 = r9;
 1061068:                             var _closure1_slot6 = r9;
 1061069:                             var _closure1_slot7 = r9;
 1061070:                             var _closure1_slot8 = r9;
 1061071:                             var _closure1_slot9 = r9;
 1061072:                             var _closure1_slot10 = r9;
 1061073:                             r16 = _closure0_slot4;
 1061074:                             r15 = r16.captureMessage;
 1061075:                             r14 = {'level': 'info', 'extra': null};
 1061076:                             r12 = {'deviceId': null, 'customerId': null, 'exportType': null, 'exportName': null, 'agg': null, 'numRecordings': null, 'numRecordingsShared': null};
 1061077:                             r20 = r13.uniqueId;
 1061078:                             r12[0] = r20;
 1061079:                             r20 = r13.customerId;
 1061080:                             r12[1] = r20;
 1061081:                             r12[2] = r19;
 1061082:                             r12[3] = r18;
 1061083:                             r12[4] = r17;
 1061084:                             r17 = r13.recordings;
 1061085:                             r17 = r17.length;
 1061086:                             r12[5] = r17;
 1061087:                             r17 = r11.length;
 1061088:                             r12[6] = r17;
 1061089:                             r14[1] = r12;
 1061090:                             r12 = 'Exporting recordings';
 1061091:                             r12 = r15.bind(r16)(r12, r14);
 1061092:                             r15 = _closure0_slot32;
 1061093:                             r14 = r15.find;
 1061094:                             r12 = function(a0) { // Environment: r7
 1061095:                                 r1 = a0;
 1061096:                                 r2 = r1.id;
 1061097:                                 r1 = _closure1_slot2;
 1061098:                                 r0 = r2 === r1;
 1061099:                                 return r0;
 1061100:                             };
 1061101:                             r12 = r14.bind(r15)(r12);
 1061102:                             r15 = r12.sequence;
 1061103:                             _closure1_slot5 = r15;
 1061104:                             r12 = ['DATETIME_LOCAL_FORMATTED', 'DATETIME_UTC_FORMATTED', 'DATETIME_UTC_EPOCH'];
 1061105:                             _closure1_slot6 = r12;
 1061106:                             r14 = r15.every;
 1061107:                             r12 = function(a0) { // Environment: r7
 1061108:                                 r3 = _closure1_slot6;
 1061109:                                 r2 = r3.includes;
 1061110:                                 r1 = a0;
 1061111:                                 r1 = r2.bind(r3)(r1);
 1061112:                                 r0 = !r1;
 1061113:                                 return r0;
 1061114:                             };
 1061115:                             r12 = r14.bind(r15)(r12);
 1061116:                             _closure1_slot7 = r12;
 1061117:                             r12 = _closure0_slot18;
 1061118:                             r12 = r12.getUniqueDeviceId;
 1061119:                             r12 = r12.bind(r9)(r13);
 1061120:                             _closure1_slot8 = r12;
 1061121:                             r8 = _closure0_slot5;
 1061122:                             r12 = r8.activateKeepAwakeAsync;
 1061123:                             r8 = 'export';
 1061124:                             r8 = r12.bind(r9)(r8);
 1061125:                             r8 = true;
 1061126:                             r8 = r10.bind(r9)(r8);
 1061127:                             r8 = new Array(0);
 1061128:                             _closure1_slot9 = r8;
 1061129:                             r8 = new Array(0);
 1061130:                             _closure1_slot10 = r8;
 1061131:                             r8 = global;
 1061132:                             r9 = r8.Promise;
 1061133:                             r8 = r9.all;
 1061134:                             r10 = r11.map;
 1061135:                             r7 = async function(a0) { // Environment: r7
 1061136:                                 r0 = undefined;
 1061137:                                 r1 = undefined;
 1061138:                                 r1 = arguments;
 1061139:                                 r4 = r1;
 1061140:                                 r3 = makeAsyncIterator;
 1061141:                                 r2 = function* (a0) { // Original name: ?anon_0_, environment: r1
 1061142:                                     r2 = a0;
 1061143:                                     var _closure2_slot0 = r2;
 1061144:                                     r0 = 0;
 1061145:                                     var _closure2_slot5 = r0;
 1061146:                                     var _closure2_slot6 = r0;
 1061147:                                     var _closure2_slot4 = r0;
 1061148:                                     r1 = function* (a0) { // Original name: ?anon_0_, environment: r1
 1061149:                                         _fun39578: for(var _fun39578_ip = 0; ; ) switch(_fun39578_ip) {
 1061150: case 0:
 1061151:                                             r0 = _closure2_slot6;
 1061152:                                             r2 = r0;
 1061153:                                             r4 = 2;
 1061154:                                             if(!(r0 !== r4)) { _fun39578_ip = 908; continue _fun39578 }
 1061155: case 20:
 1061156:                                             r0 = arguments[1];
 1061157:                                             r3 = a0;
 1061158:                                             r21 = r2;
 1061159:                                             r7 = 3;
 1061160:                                             r20 = 0;
 1061161:                                             r18 = undefined;
 1061162:                                             r5 = 1;
 1061163:                                             r16 = global;
 1061164:                                             r15 = 'file://';
 1061165:                                             r14 = '.csv';
 1061166:                                             r13 = '/';
 1061167:                                             r12 = '';
 1061168:                                             r11 = '.tmp';
 1061169:                                             r10 = 5;
 1061170:                                             r9 = 4;
 1061171:                                             r8 = null;
 1061172:                                             if(!(r21 !== r7)) { _fun39578_ip = 878; continue _fun39578 }
 1061173: case 83: // try_start_0
 1061174:                                             r2 = r4;
 1061175:                                             _closure2_slot6 = r4;
 1061176:                                             r21 = _closure2_slot5;
 1061177:                                             if(!(r20 !== r21)) { _fun39578_ip = 705; continue _fun39578 }
 1061178: case 101:
 1061179:                                             if(!(r5 !== r21)) { _fun39578_ip = 390; continue _fun39578 }
 1061180: case 108:
 1061181:                                             if(!(r4 !== r21)) { _fun39578_ip = 321; continue _fun39578 }
 1061182: case 115:
 1061183:                                             if(!(r7 !== r21)) { _fun39578_ip = 285; continue _fun39578 }
 1061184: case 122:
 1061185:                                             if(!(r9 !== r21)) { _fun39578_ip = 239; continue _fun39578 }
 1061186: case 126:
 1061187:                                             if(!(r3 !== r5)) { _fun39578_ip = 230; continue _fun39578 }
 1061188: case 130:
 1061189:                                             if(!(r3 !== r4)) { _fun39578_ip = 207; continue _fun39578 }
 1061190: case 134:
 1061191:                                             _closure2_slot4 = r20;
 1061192:                                             r21 = _closure2_slot1;
 1061193:                                             r21 = _env_r21_slot2;
 1061194:                                             if(!(r21 != r8)) { _fun39578_ip = 192; continue _fun39578 }
 1061195: case 150:
 1061196:                                             r21 = _closure2_slot1;
 1061197:                                             r22 = _closure2_slot2;
 1061198:                                             r23 = _env_r22_slot9;
 1061199:                                             r22 = r23.push;
 1061200:                                             r24 = _env_r21_slot2;
 1061201:                                             r21 = r16.HermesInternal;
 1061202:                                             r21 = r21.concat;
 1061203:                                             r21 = r21.bind(r15)(r24);
 1061204:                                             r21 = r22.bind(r23)(r21);
 1061205: case 192:
 1061206:                                             r2 = r7;
 1061207:                                             _closure2_slot6 = r7;
 1061208: case 199: // try_end0
 1061209:                                             r21 = {'value': undefined, 'done': true};
 1061210:                                             return r21;
 1061211: case 207: // try_start_1
 1061212:                                             _closure2_slot4 = r20;
 1061213:                                             r2 = r7;
 1061214:                                             _closure2_slot6 = r7;
 1061215: case 218: // try_end1
 1061216:                                             r21 = {'value': null, 'done': true};
 1061217:                                             r21[0] = r0;
 1061218:                                             return r21;
 1061219: case 230: // try_start_2
 1061220:                                             r2 = r7;
 1061221:                                             _closure2_slot6 = r7;
 1061222:                                             throw r0;
 1061223: case 239:
 1061224:                                             if(!(r3 !== r5)) { _fun39578_ip = 276; continue _fun39578 }
 1061225: case 243:
 1061226:                                             if(!(r3 !== r4)) { _fun39578_ip = 257; continue _fun39578 }
 1061227: case 247:
 1061228:                                             r21 = _closure2_slot1;
 1061229:                                             r21 = _env_r21_slot5;
 1061230:                                             throw r21;
 1061231: case 257:
 1061232:                                             r2 = r7;
 1061233:                                             _closure2_slot6 = r7;
 1061234: case 264: // try_end2
 1061235:                                             r21 = {'value': null, 'done': true};
 1061236:                                             r21[0] = r0;
 1061237:                                             return r21;
 1061238: case 276: // try_start_3
 1061239:                                             r2 = r7;
 1061240:                                             _closure2_slot6 = r7;
 1061241:                                             throw r0;
 1061242: case 285:
 1061243:                                             if(!(r3 !== r5)) { _fun39578_ip = 312; continue _fun39578 }
 1061244: case 289:
 1061245:                                             if(!(r3 === r4)) { _fun39578_ip = 407; continue _fun39578 }
 1061246: case 293:
 1061247:                                             r2 = r7;
 1061248:                                             _closure2_slot6 = r7;
 1061249: case 300: // try_end3
 1061250:                                             r21 = {'value': null, 'done': true};
 1061251:                                             r21[0] = r0;
 1061252:                                             return r21;
 1061253: case 312: // try_start_4
 1061254:                                             r2 = r7;
 1061255:                                             _closure2_slot6 = r7;
 1061256:                                             throw r0;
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
 1061275: case 390: // try_start_5
 1061276:                                             if(!(r3 !== r5)) { _fun39578_ip = 696; continue _fun39578 }
 1061277: case 397:
 1061278:                                             if(!(r3 !== r4)) { _fun39578_ip = 677; continue _fun39578 }
 1061279: case 404:
 1061280:                                             if(r0) { _fun39578_ip = 525; continue _fun39578 }
 1061281: case 407:
 1061282:                                             r22 = _closure2_slot1;
 1061283:                                             r21 = _closure2_slot2;
 1061284:                                             r24 = _closure1_slot33;
 1061285:                                             r21 = _closure1_slot0;
 1061286:                                             r23 = r21.path;
 1061287:                                             r21 = r16.HermesInternal;
 1061288:                                             r21 = r21.concat;
 1061289:                                             r21 = r21.bind(r12)(r24, r13, r23);
 1061290:                                             _closure1_slot3 = r21;
 1061291:                                             r21 = _closure1_slot1;
 1061292:                                             r21 = r21 + r11;
 1061293:                                             _closure1_slot4 = r21;
 1061294:                                             r21 = _closure2_slot1;
 1061295:                                             r22 = _closure2_slot2;
 1061296:                                             _closure2_slot4 = r5;
 1061297:                                             r22 = _closure1_slot21;
 1061298:                                             r22 = r22.queueExportTask;
 1061299:                                             r21 = async function() { // Environment: r21
 1061300:                                                 r0 = undefined;
 1061301:                                                 r1 = undefined;
 1061302:                                                 r1 = arguments;
 1061303:                                                 r4 = r1;
 1061304:                                                 r3 = makeAsyncIterator;
 1061305:                                                 r2 = function* () { // Original name: ?anon_0_, environment: r1
 1061306:                                                     r0 = 0;
 1061307:                                                     var _closure2_slot12 = r0;
 1061308:                                                     var _closure2_slot13 = r0;
 1061309:                                                     var _closure2_slot10 = r0;
 1061310:                                                     r1 = function* () { // Original name: ?anon_0_, environment: r1
 1061311:                                                         _fun39997: for(var _fun39997_ip = 0; ; ) switch(_fun39997_ip) {
 1061312: case 0:
 1061313:                                                             r0 = _closure2_slot13;
 1061314:                                                             r2 = r0;
 1061315:                                                             r4 = 2;
 1061316:                                                             if(!(r0 !== r4)) { _fun39997_ip = 3193; continue _fun39997 }
 1061317: case 20:
 1061318:                                                             r0 = arguments[1];
 1061319:                                                             r3 = arguments[0];
 1061320:                                                             r48 = r2;
 1061321:                                                             r7 = 3;
 1061322:                                                             r47 = 9;
 1061323:                                                             r46 = 11;
 1061324:                                                             r45 = 16;
 1061325:                                                             r5 = 1;
 1061326:                                                             r44 = 0;
 1061327:                                                             r42 = undefined;
 1061328:                                                             r40 = 4;
 1061329:                                                             r39 = 5;
 1061330:                                                             r38 = 6;
 1061331:                                                             r37 = 7;
 1061332:                                                             r36 = 8;
 1061333:                                                             r35 = 21;
 1061334:                                                             r34 = null;
 1061335:                                                             r33 = 22;
 1061336:                                                             r32 = '.sqlite';
 1061337:                                                             r31 = '.csv';
 1061338:                                                             r30 = '.kml';
 1061339:                                                             r29 = '.xlsx';
 1061340:                                                             r28 = '.json';
 1061341:                                                             r27 = '.zip';
 1061342:                                                             r26 = 'logger.lowStorageSpace';
 1061343:                                                             r25 = 'logger.lowStorageMessage';
 1061344:                                                             r24 = 1.5;
 1061345:                                                             r23 = '.dir.tmp';
 1061346:                                                             r22 = 12;
 1061347:                                                             r21 = 10;
 1061348:                                                             r20 = global;
 1061349:                                                             r19 = '\n\n';
 1061350:                                                             r18 = '';
 1061351:                                                             r17 = 17;
 1061352:                                                             r16 = 'detailsScreen.alerts.failedToExport.title';
 1061353:                                                             r15 = 'detailsScreen.alerts.failedToExport.message';
 1061354:                                                             r14 = 14;
 1061355:                                                             r13 = 13;
 1061356:                                                             r12 = 15;
 1061357:                                                             r11 = 20;
 1061358:                                                             r10 = ': ';
 1061359:                                                             r9 = 18;
 1061360:                                                             r8 = 19;
 1061361:                                                             if(!(r48 !== r7)) { _fun39997_ip = 3163; continue _fun39997 }
 1061362: case 180: // try_start_0
 1061363:                                                             r2 = r4;
 1061364:                                                             _closure2_slot13 = r4;
 1061365:                                                             r48 = _closure2_slot12;
 1061366:                                                             SwitchImm(value_reg=48, jump_table_address=3211, default_jump_address=3039, unsigned_min_value=0, unsigned_max_value=21) // Switch table: [2950, 2293, 2062, 2006, 1954, 1902, 1850, 1798, 1505, 1436, 1394, 1180, 1034, 702, 643, 584, 564, 424, 365, 314, 258, 209];
 1061367: case 209:
 1061368:                                                             if(!(r3 !== r5)) { _fun39997_ip = 249; continue _fun39997 }
 1061369: case 213:
 1061370:                                                             if(!(r3 !== r4)) { _fun39997_ip = 230; continue _fun39997 }
 1061371: case 217:
 1061372:                                                             r51 = _closure2_slot8;
 1061373:                                                             _env_r51_slot2 = r0;
 1061374:                                                             _fun39997_ip = 2414; continue _fun39997;
 1061375: case 230:
 1061376:                                                             r2 = r7;
 1061377:                                                             _closure2_slot13 = r7;
 1061378: case 237: // try_end0
 1061379:                                                             r48 = {'value': null, 'done': true};
 1061380:                                                             r48[0] = r0;
 1061381:                                                             return r48;
 1061382: case 249: // try_start_1
 1061383:                                                             r2 = r7;
 1061384:                                                             _closure2_slot13 = r7;
 1061385:                                                             throw r0;
 1061386: case 258:
 1061387:                                                             if(!(r3 !== r5)) { _fun39997_ip = 305; continue _fun39997 }
 1061388: case 262:
 1061389:                                                             if(!(r3 !== r4)) { _fun39997_ip = 286; continue _fun39997 }
 1061390: case 266:
 1061391:                                                             r48 = _closure2_slot8;
 1061392:                                                             r49 = _env_r48_slot4;
 1061393:                                                             _env_r48_slot2 = r49;
 1061394:                                                             r51 = r48;
 1061395:                                                             _fun39997_ip = 2414; continue _fun39997;
 1061396: case 286:
 1061397:                                                             r2 = r7;
 1061398:                                                             _closure2_slot13 = r7;
 1061399: case 293: // try_end1
 1061400:                                                             r48 = {'value': null, 'done': true};
 1061401:                                                             r48[0] = r0;
 1061402:                                                             return r48;
 1061403: case 305: // try_start_2
 1061404:                                                             r2 = r7;
 1061405:                                                             _closure2_slot13 = r7;
 1061406:                                                             throw r0;
 1061407: case 314:
 1061408:                                                             if(!(r3 !== r5)) { _fun39997_ip = 356; continue _fun39997 }
 1061409: case 318:
 1061410:                                                             if(!(r3 !== r4)) { _fun39997_ip = 337; continue _fun39997 }
 1061411: case 322:
 1061412:                                                             r2 = r7;
 1061413:                                                             _closure2_slot13 = r7;
 1061414: case 329: // try_end2
 1061415:                                                             r48 = {'value': undefined, 'done': true};
 1061416:                                                             return r48;
 1061417: case 337: // try_start_3
 1061418:                                                             r2 = r7;
 1061419:                                                             _closure2_slot13 = r7;
 1061420: case 344: // try_end3
 1061421:                                                             r48 = {'value': null, 'done': true};
 1061422:                                                             r48[0] = r0;
 1061423:                                                             return r48;
 1061424: case 356: // try_start_4
 1061425:                                                             r2 = r7;
 1061426:                                                             _closure2_slot13 = r7;
 1061427:                                                             throw r0;
 1061428: case 365:
 1061429:                                                             if(!(r3 !== r5)) { _fun39997_ip = 415; continue _fun39997 }
 1061430: case 369:
 1061431:                                                             if(!(r3 !== r4)) { _fun39997_ip = 396; continue _fun39997 }
 1061432: case 373:
 1061433:                                                             r2 = r7;
 1061434:                                                             _closure2_slot13 = r7;
 1061435: case 380: // try_end4
 1061436:                                                             r49 = _closure2_slot4;
 1061437:                                                             r48 = {'value': null, 'done': true};
 1061438:                                                             r48[0] = r49;
 1061439:                                                             return r48;
 1061440: case 396: // try_start_5
 1061441:                                                             r2 = r7;
 1061442:                                                             _closure2_slot13 = r7;
 1061443: case 403: // try_end5
 1061444:                                                             r48 = {'value': null, 'done': true};
 1061445:                                                             r48[0] = r0;
 1061446:                                                             return r48;
 1061447: case 415: // try_start_6
 1061448:                                                             r2 = r7;
 1061449:                                                             _closure2_slot13 = r7;
 1061450:                                                             throw r0;
 1061451: case 424:
 1061452:                                                             if(!(r3 !== r5)) { _fun39997_ip = 555; continue _fun39997 }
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
 1061486: case 555: // try_start_8
 1061487:                                                             r2 = r7;
 1061488:                                                             _closure2_slot13 = r7;
 1061489:                                                             throw r0;
 1061490: case 564:
 1061491:                                                             r48 = _closure2_slot11;
 1061492:                                                             r6 = r48;
 1061493:                                                             _closure2_slot10 = r4;
 1061494:                                                             r49 = _closure2_slot1;
 1061495:                                                             r49.return();
 1061496:                                                             throw r48;
 1061497: case 584:
 1061498:                                                             if(!(r3 !== r5)) { _fun39997_ip = 634; continue _fun39997 }
 1061499: case 588:
 1061500:                                                             if(!(r3 !== r4)) { _fun39997_ip = 615; continue _fun39997 }
 1061501: case 592:
 1061502:                                                             r2 = r7;
 1061503:                                                             _closure2_slot13 = r7;
 1061504: case 599: // try_end8
 1061505:                                                             r49 = _closure2_slot5;
 1061506:                                                             r48 = {'value': null, 'done': true};
 1061507:                                                             r48[0] = r49;
 1061508:                                                             return r48;
 1061509: case 615: // try_start_9
 1061510:                                                             r2 = r7;
 1061511:                                                             _closure2_slot13 = r7;
 1061512: case 622: // try_end9
 1061513:                                                             r48 = {'value': null, 'done': true};
 1061514:                                                             r48[0] = r0;
 1061515:                                                             return r48;
 1061516: case 634: // try_start_10
 1061517:                                                             r2 = r7;
 1061518:                                                             _closure2_slot13 = r7;
 1061519:                                                             throw r0;
 1061520: case 643:
 1061521:                                                             if(!(r3 !== r5)) { _fun39997_ip = 693; continue _fun39997 }
 1061522: case 647:
 1061523:                                                             if(!(r3 !== r4)) { _fun39997_ip = 674; continue _fun39997 }
 1061524: case 651:
 1061525:                                                             r2 = r7;
 1061526:                                                             _closure2_slot13 = r7;
 1061527: case 658: // try_end10
 1061528:                                                             r49 = _closure2_slot6;
 1061529:                                                             r48 = {'value': null, 'done': true};
 1061530:                                                             r48[0] = r49;
 1061531:                                                             return r48;
 1061532: case 674: // try_start_11
 1061533:                                                             r2 = r7;
 1061534:                                                             _closure2_slot13 = r7;
 1061535: case 681: // try_end11
 1061536:                                                             r48 = {'value': null, 'done': true};
 1061537:                                                             r48[0] = r0;
 1061538:                                                             return r48;
 1061539: case 693: // try_start_12
 1061540:                                                             r2 = r7;
 1061541:                                                             _closure2_slot13 = r7;
 1061542:                                                             throw r0;
 1061543: case 702:
 1061544:                                                             if(!(r3 !== r5)) { _fun39997_ip = 1025; continue _fun39997 }
 1061545: case 709:
 1061546:                                                             var _closure2_slot5 = r0;
 1061547:                                                             if(!(r3 !== r4)) { _fun39997_ip = 967; continue _fun39997 }
 1061548: case 720:
 1061549:                                                             r48 = _closure2_slot9;
 1061550:                                                             r48 = _env_r48_slot5;
 1061551:                                                             r48 = r48.keptAsCsv;
 1061552:                                                             var _closure2_slot2 = r48;
 1061553:                                                             r49 = r48;
 1061554:                                                             r48 = r49[Symbol.iterator];
 1061555:                                                             r49 = r48().next;
 1061556:                                                             _closure2_slot2 = r49;
 1061557:                                                             var _closure2_slot1 = r48;
 1061558: case 752:
 1061559:                                                             r49 = _closure2_slot2;
 1061560:                                                             r48 = _closure2_slot1;
 1061561:                                                             r50 = r49().value;
 1061562:                                                             _closure2_slot1 = r48;
 1061563:                                                             if(!(r48 !== r42)) { _fun39997_ip = 909; continue _fun39997 }
 1061564: case 775:
 1061565:                                                             r49 = _closure2_slot9;
 1061566:                                                             r48 = _closure2_slot8;
 1061567:                                                             _closure2_slot10 = r7;
 1061568:                                                             _closure0_slot6 = r50;
 1061569:                                                             r50 = _closure1_slot10;
 1061570:                                                             r49 = r50.push;
 1061571:                                                             r48 = _closure1_slot0;
 1061572:                                                             r48 = r48.length;
 1061573:                                                             if(!(!(r48 > r5))) { _fun39997_ip = 827; continue _fun39997 }
 1061574: case 817:
 1061575:                                                             r48 = _closure2_slot9;
 1061576:                                                             r48 = _closure1_slot6;
 1061577:                                                             _fun39997_ip = 895; continue _fun39997;
 1061578: case 827:
 1061579:                                                             r52 = _closure2_slot8;
 1061580:                                                             r52 = _env_r52_slot0;
 1061581:                                                             r52 = r52.title;
 1061582:                                                             var _closure2_slot3 = r52;
 1061583:                                                             if(!(r52 == r34)) { _fun39997_ip = 865; continue _fun39997 }
 1061584: case 848:
 1061585:                                                             r52 = _closure2_slot8;
 1061586:                                                             r52 = _env_r52_slot0;
 1061587:                                                             r52 = r52.path;
 1061588:                                                             _closure2_slot3 = r52;
 1061589: case 865:
 1061590:                                                             r52 = _closure2_slot9;
 1061591:                                                             r54 = _closure2_slot3;
 1061592:                                                             r53 = _env_r52_slot6;
 1061593:                                                             r52 = r20.HermesInternal;
 1061594:                                                             r52 = r52.concat;
 1061595:                                                             r48 = r52.bind(r18)(r54, r10, r53);
 1061596: case 895:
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
 1061630: case 1025: // try_start_14
 1061631:                                                             r2 = r7;
 1061632:                                                             _closure2_slot13 = r7;
 1061633:                                                             throw r0;
 1061634: case 1034:
 1061635:                                                             if(!(r3 !== r5)) { _fun39997_ip = 1171; continue _fun39997 }
 1061636: case 1041:
 1061637:                                                             var _closure2_slot6 = r0;
 1061638:                                                             if(!(r3 !== r4)) { _fun39997_ip = 1113; continue _fun39997 }
 1061639: case 1049:
 1061640:                                                             r49 = _closure2_slot9;
 1061641:                                                             r48 = _closure2_slot8;
 1061642:                                                             _closure0_slot5 = r0;
 1061643:                                                             r50 = _closure0_slot15;
 1061644:                                                             r50 = r50.zip;
 1061645:                                                             r49 = _closure0_slot4;
 1061646:                                                             r48 = _closure1_slot4;
 1061647:                                                             r49 = r50.bind(r42)(r49, r48, r44);
 1061648:                                                             _closure2_slot12 = r13;
 1061649:                                                             r2 = r5;
 1061650:                                                             _closure2_slot13 = r5;
 1061651: case 1101: // try_end14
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
 1061670: case 1171: // try_start_16
 1061671:                                                             r2 = r7;
 1061672:                                                             _closure2_slot13 = r7;
 1061673:                                                             throw r0;
 1061674: case 1180:
 1061675:                                                             r48 = _closure2_slot9;
 1061676:                                                             r49 = _closure2_slot8;
 1061677:                                                             r50 = _closure2_slot11;
 1061678:                                                             r6 = r50;
 1061679:                                                             _closure2_slot10 = r5;
 1061680:                                                             _closure1_slot7 = r50;
 1061681:                                                             r53 = _closure0_slot4;
 1061682:                                                             r52 = r53.captureException;
 1061683:                                                             r50 = _closure1_slot7;
 1061684:                                                             r50 = r52.bind(r53)(r50);
 1061685:                                                             r50 = _closure0_slot10;
 1061686:                                                             r53 = r50.Alert;
 1061687:                                                             r52 = r53.alert;
 1061688:                                                             r50 = _closure0_slot28;
 1061689:                                                             r54 = r50.i18n;
 1061690:                                                             r50 = r54.t;
 1061691:                                                             r50 = r50.bind(r54)(r16);
 1061692:                                                             r49 = _closure0_slot28;
 1061693:                                                             r54 = r49.i18n;
 1061694:                                                             r49 = r54.t;
 1061695:                                                             r55 = r49.bind(r54)(r15);
 1061696:                                                             r49 = _closure1_slot7;
 1061697:                                                             r54 = r49 == r34;
 1061698:                                                             r48 = undefined;
 1061699:                                                             if(r54) { _fun39997_ip = 1296; continue _fun39997 }
 1061700: case 1291:
 1061701:                                                             r48 = r49.message;
 1061702: case 1296:
 1061703:                                                             var _closure2_slot0 = r48;
 1061704:                                                             if(!(r48 == r34)) { _fun39997_ip = 1316; continue _fun39997 }
 1061705: case 1304:
 1061706:                                                             r48 = _closure2_slot9;
 1061707:                                                             r48 = _closure1_slot7;
 1061708:                                                             _closure2_slot0 = r48;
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
 1061727: case 1394: // try_start_17
 1061728:                                                             if(!(r3 !== r5)) { _fun39997_ip = 1427; continue _fun39997 }
 1061729: case 1398:
 1061730:                                                             if(!(r3 !== r4)) { _fun39997_ip = 1408; continue _fun39997 }
 1061731: case 1402:
 1061732:                                                             r48 = _closure2_slot7;
 1061733:                                                             throw r48;
 1061734: case 1408:
 1061735:                                                             r2 = r7;
 1061736:                                                             _closure2_slot13 = r7;
 1061737: case 1415: // try_end17
 1061738:                                                             r48 = {'value': null, 'done': true};
 1061739:                                                             r48[0] = r0;
 1061740:                                                             return r48;
 1061741: case 1427: // try_start_18
 1061742:                                                             r2 = r7;
 1061743:                                                             _closure2_slot13 = r7;
 1061744:                                                             throw r0;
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
 1061763: case 1505: // try_start_19
 1061764:                                                             if(!(r3 !== r5)) { _fun39997_ip = 1789; continue _fun39997 }
 1061765: case 1512:
 1061766:                                                             if(!(r3 !== r4)) { _fun39997_ip = 1770; continue _fun39997 }
 1061767: case 1519:
 1061768:                                                             r48 = _closure2_slot9;
 1061769:                                                             r49 = _closure2_slot8;
 1061770:                                                             _closure1_slot2 = r0;
 1061771:                                                             r49 = _closure0_slot27;
 1061772:                                                             r49 = r49.Paths;
 1061773:                                                             r49 = r49.availableDiskSpace;
 1061774:                                                             _closure1_slot3 = r49;
 1061775:                                                             r49 = _closure1_slot3;
 1061776:                                                             r48 = _closure1_slot2;
 1061777:                                                             r48 = r48 * r4;
 1061778:                                                             if(!(!(r49 < r48))) { _fun39997_ip = 1689; continue _fun39997 }
 1061779: case 1571:
 1061780:                                                             r48 = _closure2_slot9;
 1061781:                                                             r53 = _closure2_slot8;
 1061782:                                                             r49 = _env_r53_slot1;
 1061783:                                                             r49 = r49 + r23;
 1061784:                                                             _closure1_slot4 = r49;
 1061785:                                                             _closure2_slot10 = r4;
 1061786:                                                             r49 = _closure0_slot11;
 1061787:                                                             r52 = r49.exportRecording;
 1061788:                                                             r50 = _env_r53_slot3;
 1061789:                                                             r49 = _closure1_slot4;
 1061790:                                                             r48 = {'format': 'parquet', 'parquetCompressionLevel': null, 'parquetCompact': null};
 1061791:                                                             r54 = _closure1_slot3;
 1061792:                                                             r54 = r54.parquetCompressionLevel;
 1061793:                                                             r48[1] = r54;
 1061794:                                                             r53 = _closure1_slot3;
 1061795:                                                             r53 = r53.parquetCompact;
 1061796:                                                             r48[2] = r53;
 1061797:                                                             r49 = r52.bind(r42)(r50, r49, r48);
 1061798:                                                             _closure2_slot12 = r22;
 1061799:                                                             r2 = r5;
 1061800:                                                             _closure2_slot13 = r5;
 1061801: case 1677: // try_end19
 1061802:                                                             r48 = {'value': null, 'done': false};
 1061803:                                                             r48[0] = r49;
 1061804:                                                             return r48;
 1061805: case 1689: // try_start_20
 1061806:                                                             r48 = _closure2_slot8;
 1061807:                                                             r49 = _closure0_slot10;
 1061808:                                                             r52 = r49.Alert;
 1061809:                                                             r50 = r52.alert;
 1061810:                                                             r49 = _closure0_slot28;
 1061811:                                                             r53 = r49.i18n;
 1061812:                                                             r49 = r53.t;
 1061813:                                                             r49 = r49.bind(r53)(r26);
 1061814:                                                             r48 = _closure0_slot28;
 1061815:                                                             r53 = r48.i18n;
 1061816:                                                             r48 = r53.t;
 1061817:                                                             r48 = r48.bind(r53)(r25);
 1061818:                                                             r48 = r50.bind(r52)(r49, r48);
 1061819:                                                             r2 = r7;
 1061820:                                                             _closure2_slot13 = r7;
 1061821: case 1762: // try_end20
 1061822:                                                             r48 = {'value': undefined, 'done': true};
 1061823:                                                             return r48;
 1061824: case 1770: // try_start_21
 1061825:                                                             r2 = r7;
 1061826:                                                             _closure2_slot13 = r7;
 1061827: case 1777: // try_end21
 1061828:                                                             r48 = {'value': null, 'done': true};
 1061829:                                                             r48[0] = r0;
 1061830:                                                             return r48;
 1061831: case 1789: // try_start_22
 1061832:                                                             r2 = r7;
 1061833:                                                             _closure2_slot13 = r7;
 1061834:                                                             throw r0;
 1061835: case 1798:
 1061836:                                                             if(!(r3 !== r5)) { _fun39997_ip = 1841; continue _fun39997 }
 1061837: case 1802:
 1061838:                                                             if(!(r3 !== r4)) { _fun39997_ip = 1822; continue _fun39997 }
 1061839: case 1806:
 1061840:                                                             r48 = _closure2_slot8;
 1061841:                                                             _closure0_slot2 = r0;
 1061842:                                                             r51 = r48;
 1061843:                                                             _fun39997_ip = 2414; continue _fun39997;
 1061844: case 1822:
 1061845:                                                             r2 = r7;
 1061846:                                                             _closure2_slot13 = r7;
 1061847: case 1829: // try_end22
 1061848:                                                             r48 = {'value': null, 'done': true};
 1061849:                                                             r48[0] = r0;
 1061850:                                                             return r48;
 1061851: case 1841: // try_start_23
 1061852:                                                             r2 = r7;
 1061853:                                                             _closure2_slot13 = r7;
 1061854:                                                             throw r0;
 1061855: case 1850:
 1061856:                                                             if(!(r3 !== r5)) { _fun39997_ip = 1893; continue _fun39997 }
 1061857: case 1854:
 1061858:                                                             if(!(r3 !== r4)) { _fun39997_ip = 1874; continue _fun39997 }
 1061859: case 1858:
 1061860:                                                             r48 = _closure2_slot8;
 1061861:                                                             _closure0_slot2 = r0;
 1061862:                                                             r51 = r48;
 1061863:                                                             _fun39997_ip = 2414; continue _fun39997;
 1061864: case 1874:
 1061865:                                                             r2 = r7;
 1061866:                                                             _closure2_slot13 = r7;
 1061867: case 1881: // try_end23
 1061868:                                                             r48 = {'value': null, 'done': true};
 1061869:                                                             r48[0] = r0;
 1061870:                                                             return r48;
 1061871: case 1893: // try_start_24
 1061872:                                                             r2 = r7;
 1061873:                                                             _closure2_slot13 = r7;
 1061874:                                                             throw r0;
 1061875: case 1902:
 1061876:                                                             if(!(r3 !== r5)) { _fun39997_ip = 1945; continue _fun39997 }
 1061877: case 1906:
 1061878:                                                             if(!(r3 !== r4)) { _fun39997_ip = 1926; continue _fun39997 }
 1061879: case 1910:
 1061880:                                                             r48 = _closure2_slot8;
 1061881:                                                             _closure0_slot2 = r0;
 1061882:                                                             r51 = r48;
 1061883:                                                             _fun39997_ip = 2414; continue _fun39997;
 1061884: case 1926:
 1061885:                                                             r2 = r7;
 1061886:                                                             _closure2_slot13 = r7;
 1061887: case 1933: // try_end24
 1061888:                                                             r48 = {'value': null, 'done': true};
 1061889:                                                             r48[0] = r0;
 1061890:                                                             return r48;
 1061891: case 1945: // try_start_25
 1061892:                                                             r2 = r7;
 1061893:                                                             _closure2_slot13 = r7;
 1061894:                                                             throw r0;
 1061895: case 1954:
 1061896:                                                             if(!(r3 !== r5)) { _fun39997_ip = 1997; continue _fun39997 }
 1061897: case 1958:
 1061898:                                                             if(!(r3 !== r4)) { _fun39997_ip = 1978; continue _fun39997 }
 1061899: case 1962:
 1061900:                                                             r48 = _closure2_slot8;
 1061901:                                                             _closure0_slot2 = r0;
 1061902:                                                             r51 = r48;
 1061903:                                                             _fun39997_ip = 2414; continue _fun39997;
 1061904: case 1978:
 1061905:                                                             r2 = r7;
 1061906:                                                             _closure2_slot13 = r7;
 1061907: case 1985: // try_end25
 1061908:                                                             r48 = {'value': null, 'done': true};
 1061909:                                                             r48[0] = r0;
 1061910:                                                             return r48;
 1061911: case 1997: // try_start_26
 1061912:                                                             r2 = r7;
 1061913:                                                             _closure2_slot13 = r7;
 1061914:                                                             throw r0;
 1061915: case 2006:
 1061916:                                                             if(!(r3 !== r5)) { _fun39997_ip = 2053; continue _fun39997 }
 1061917: case 2010:
 1061918:                                                             if(!(r3 !== r4)) { _fun39997_ip = 2034; continue _fun39997 }
 1061919: case 2014:
 1061920:                                                             r48 = _closure2_slot8;
 1061921:                                                             r49 = _closure0_slot4;
 1061922:                                                             _closure0_slot2 = r49;
 1061923:                                                             r51 = r48;
 1061924:                                                             _fun39997_ip = 2414; continue _fun39997;
 1061925: case 2034:
 1061926:                                                             r2 = r7;
 1061927:                                                             _closure2_slot13 = r7;
 1061928: case 2041: // try_end26
 1061929:                                                             r48 = {'value': null, 'done': true};
 1061930:                                                             r48[0] = r0;
 1061931:                                                             return r48;
 1061932: case 2053: // try_start_27
 1061933:                                                             r2 = r7;
 1061934:                                                             _closure2_slot13 = r7;
 1061935:                                                             throw r0;
 1061936: case 2062:
 1061937:                                                             if(!(r3 !== r5)) { _fun39997_ip = 2284; continue _fun39997 }
 1061938: case 2069:
 1061939:                                                             if(!(r3 !== r4)) { _fun39997_ip = 2265; continue _fun39997 }
 1061940: case 2076:
 1061941:                                                             r48 = _closure2_slot9;
 1061942:                                                             r49 = _closure2_slot8;
 1061943:                                                             _closure0_slot0 = r0;
 1061944:                                                             r49 = _closure0_slot27;
 1061945:                                                             r49 = r49.Paths;
 1061946:                                                             r49 = r49.availableDiskSpace;
 1061947:                                                             _closure0_slot1 = r49;
 1061948:                                                             r49 = _closure0_slot1;
 1061949:                                                             r48 = _closure0_slot0;
 1061950:                                                             r48 = r48 * r24;
 1061951:                                                             if(!(!(r49 < r48))) { _fun39997_ip = 2184; continue _fun39997 }
 1061952: case 2128:
 1061953:                                                             r48 = _closure2_slot8;
 1061954:                                                             r49 = _closure0_slot15;
 1061955:                                                             r50 = r49.zip;
 1061956:                                                             r49 = _closure0_slot3;
 1061957:                                                             r48 = _closure0_slot4;
 1061958:                                                             r49 = r50.bind(r42)(r49, r48, r4);
 1061959:                                                             _closure2_slot12 = r7;
 1061960:                                                             r2 = r5;
 1061961:                                                             _closure2_slot13 = r5;
 1061962: case 2172: // try_end27
 1061963:                                                             r48 = {'value': null, 'done': false};
 1061964:                                                             r48[0] = r49;
 1061965:                                                             return r48;
 1061966: case 2184: // try_start_28
 1061967:                                                             r48 = _closure2_slot8;
 1061968:                                                             r49 = _closure0_slot10;
 1061969:                                                             r52 = r49.Alert;
 1061970:                                                             r50 = r52.alert;
 1061971:                                                             r49 = _closure0_slot28;
 1061972:                                                             r53 = r49.i18n;
 1061973:                                                             r49 = r53.t;
 1061974:                                                             r49 = r49.bind(r53)(r26);
 1061975:                                                             r48 = _closure0_slot28;
 1061976:                                                             r53 = r48.i18n;
 1061977:                                                             r48 = r53.t;
 1061978:                                                             r48 = r48.bind(r53)(r25);
 1061979:                                                             r48 = r50.bind(r52)(r49, r48);
 1061980:                                                             r2 = r7;
 1061981:                                                             _closure2_slot13 = r7;
 1061982: case 2257: // try_end28
 1061983:                                                             r48 = {'value': undefined, 'done': true};
 1061984:                                                             return r48;
 1061985: case 2265: // try_start_29
 1061986:                                                             r2 = r7;
 1061987:                                                             _closure2_slot13 = r7;
 1061988: case 2272: // try_end29
 1061989:                                                             r48 = {'value': null, 'done': true};
 1061990:                                                             r48[0] = r0;
 1061991:                                                             return r48;
 1061992: case 2284: // try_start_30
 1061993:                                                             r2 = r7;
 1061994:                                                             _closure2_slot13 = r7;
 1061995:                                                             throw r0;
 1061996: case 2293:
 1061997:                                                             if(!(r3 !== r5)) { _fun39997_ip = 2941; continue _fun39997 }
 1061998: case 2300:
 1061999:                                                             if(!(r3 !== r4)) { _fun39997_ip = 2922; continue _fun39997 }
 1062000: case 2307:
 1062001:                                                             r48 = _closure2_slot8;
 1062002:                                                             r49 = _closure1_slot1;
 1062003:                                                             if(!(r49 !== r27)) { _fun39997_ip = 2876; continue _fun39997 }
 1062004: case 2326:
 1062005:                                                             r49 = _closure1_slot1;
 1062006:                                                             if(!(r49 !== r28)) { _fun39997_ip = 2814; continue _fun39997 }
 1062007: case 2337:
 1062008:                                                             r49 = _closure1_slot1;
 1062009:                                                             if(!(r49 !== r29)) { _fun39997_ip = 2769; continue _fun39997 }
 1062010: case 2348:
 1062011:                                                             r49 = _closure1_slot1;
 1062012:                                                             if(!(r49 !== r30)) { _fun39997_ip = 2707; continue _fun39997 }
 1062013: case 2359:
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
 1062028:                                                             r52 = _env_r51_slot4;
 1062029:                                                             if(!(r54 === r52)) { _fun39997_ip = 3059; continue _fun39997 }
 1062030: case 2429:
 1062031:                                                             r52 = _closure0_slot12;
 1062032:                                                             r52 = r52.default;
 1062033:                                                             r55 = r52.fs;
 1062034:                                                             r54 = r55.mv;
 1062035:                                                             r52 = _env_r51_slot4;
 1062036:                                                             r51 = _env_r51_slot1;
 1062037:                                                             r52 = r54.bind(r55)(r52, r51);
 1062038:                                                             _closure2_slot12 = r33;
 1062039:                                                             r2 = r5;
 1062040:                                                             _closure2_slot13 = r5;
 1062041: case 2479: // try_end30
 1062042:                                                             r51 = {'value': null, 'done': false};
 1062043:                                                             r51[0] = r52;
 1062044:                                                             return r51;
 1062045: case 2491: // try_start_31
 1062046:                                                             r54 = _closure0_slot41;
 1062047:                                                             r52 = _closure0_slot3;
 1062048:                                                             r51 = _closure0_slot4;
 1062049:                                                             r50 = _closure0_slot0;
 1062050:                                                             r50 = r50.tags;
 1062051:                                                             r49 = _closure1_slot0;
 1062052:                                                             r55 = r49.length;
 1062053:                                                             r49 = null;
 1062054:                                                             if(!(r55 === r5)) { _fun39997_ip = 2543; continue _fun39997 }
 1062055: case 2531:
 1062056:                                                             r55 = _closure2_slot8;
 1062057:                                                             r49 = _closure1_slot4;
 1062058: case 2543:
 1062059:                                                             r60 = undefined;
 1062060:                                                             r59 = r52;
 1062061:                                                             r58 = r51;
 1062062:                                                             r57 = r50;
 1062063:                                                             r56 = r49;
 1062064:                                                             r50 = r61[r54](r60, r59, r58, r57, r56);
 1062065:                                                             _closure2_slot12 = r35;
 1062066:                                                             r2 = r5;
 1062067:                                                             _closure2_slot13 = r5;
 1062068: case 2572: // try_end31
 1062069:                                                             r49 = {'value': null, 'done': false};
 1062070:                                                             r49[0] = r50;
 1062071:                                                             return r49;
 1062072: case 2584: // try_start_32
 1062073:                                                             r49 = _closure2_slot8;
 1062074:                                                             r50 = _closure0_slot21;
 1062075:                                                             r50 = r50.getFolderSize;
 1062076:                                                             r49 = _closure1_slot3;
 1062077:                                                             r50 = r50.bind(r42)(r49);
 1062078:                                                             _closure2_slot12 = r36;
 1062079:                                                             r2 = r5;
 1062080:                                                             _closure2_slot13 = r5;
 1062081: case 2622: // try_end32
 1062082:                                                             r49 = {'value': null, 'done': false};
 1062083:                                                             r49[0] = r50;
 1062084:                                                             return r49;
 1062085: case 2634: // try_start_33
 1062086:                                                             r49 = _closure0_slot11;
 1062087:                                                             r52 = r49.exportRecording;
 1062088:                                                             r51 = _closure0_slot3;
 1062089:                                                             r50 = _closure0_slot4;
 1062090:                                                             r49 = {'format': 'csv'};
 1062091:                                                             r58 = _closure1_slot3;
 1062092:                                                             r59 = r49;
 1062093:                                                             r53 = copyDataProperties(r60, r59);
 1062094:                                                             r50 = r52.bind(r42)(r51, r50, r49);
 1062095:                                                             _closure2_slot12 = r37;
 1062096:                                                             r2 = r5;
 1062097:                                                             _closure2_slot13 = r5;
 1062098: case 2695: // try_end33
 1062099:                                                             r49 = {'value': null, 'done': false};
 1062100:                                                             r49[0] = r50;
 1062101:                                                             return r49;
 1062102: case 2707: // try_start_34
 1062103:                                                             r49 = _closure0_slot11;
 1062104:                                                             r52 = r49.exportRecording;
 1062105:                                                             r51 = _closure0_slot3;
 1062106:                                                             r50 = _closure0_slot4;
 1062107:                                                             r49 = {'format': 'kml'};
 1062108:                                                             r50 = r52.bind(r42)(r51, r50, r49);
 1062109:                                                             _closure2_slot12 = r38;
 1062110:                                                             r2 = r5;
 1062111:                                                             _closure2_slot13 = r5;
 1062112: case 2757: // try_end34
 1062113:                                                             r49 = {'value': null, 'done': false};
 1062114:                                                             r49[0] = r50;
 1062115:                                                             return r49;
 1062116: case 2769: // try_start_35
 1062117:                                                             r51 = _closure0_slot44;
 1062118:                                                             r50 = _closure0_slot3;
 1062119:                                                             r49 = _closure0_slot4;
 1062120:                                                             r50 = r51.bind(r42)(r50, r49);
 1062121:                                                             _closure2_slot12 = r39;
 1062122:                                                             r2 = r5;
 1062123:                                                             _closure2_slot13 = r5;
 1062124: case 2802: // try_end35
 1062125:                                                             r49 = {'value': null, 'done': false};
 1062126:                                                             r49[0] = r50;
 1062127:                                                             return r49;
 1062128: case 2814: // try_start_36
 1062129:                                                             r49 = _closure0_slot11;
 1062130:                                                             r52 = r49.exportRecording;
 1062131:                                                             r51 = _closure0_slot3;
 1062132:                                                             r50 = _closure0_slot4;
 1062133:                                                             r49 = {'format': 'json'};
 1062134:                                                             r50 = r52.bind(r42)(r51, r50, r49);
 1062135:                                                             _closure2_slot12 = r40;
 1062136:                                                             r2 = r5;
 1062137:                                                             _closure2_slot13 = r5;
 1062138: case 2864: // try_end36
 1062139:                                                             r49 = {'value': null, 'done': false};
 1062140:                                                             r49[0] = r50;
 1062141:                                                             return r49;
 1062142: case 2876: // try_start_37
 1062143:                                                             r49 = _closure0_slot21;
 1062144:                                                             r49 = r49.getFolderSize;
 1062145:                                                             r48 = _closure0_slot3;
 1062146:                                                             r49 = r49.bind(r42)(r48);
 1062147:                                                             _closure2_slot12 = r4;
 1062148:                                                             r2 = r5;
 1062149:                                                             _closure2_slot13 = r5;
 1062150: case 2910: // try_end37
 1062151:                                                             r48 = {'value': null, 'done': false};
 1062152:                                                             r48[0] = r49;
 1062153:                                                             return r48;
 1062154: case 2922: // try_start_38
 1062155:                                                             r2 = r7;
 1062156:                                                             _closure2_slot13 = r7;
 1062157: case 2929: // try_end38
 1062158:                                                             r48 = {'value': null, 'done': true};
 1062159:                                                             r48[0] = r0;
 1062160:                                                             return r48;
 1062161: case 2941: // try_start_39
 1062162:                                                             r2 = r7;
 1062163:                                                             _closure2_slot13 = r7;
 1062164:                                                             throw r0;
 1062165: case 2950:
 1062166:                                                             var _closure2_slot8 = r43;
 1062167:                                                             var _closure2_slot9 = r48;
 1062168:                                                             var _closure3_slot0 = r42;
 1062169:                                                             var _closure3_slot1 = r42;
 1062170:                                                             var _closure3_slot2 = r42;
 1062171:                                                             var _closure3_slot3 = r42;
 1062172:                                                             var _closure3_slot4 = r42;
 1062173:                                                             var _closure3_slot5 = r42;
 1062174:                                                             var _closure3_slot6 = r42;
 1062175:                                                             r48 = _closure0_slot21;
 1062176:                                                             r50 = r48.writeTagsCsv;
 1062177:                                                             r49 = _closure1_slot0;
 1062178:                                                             r48 = _closure1_slot3;
 1062179:                                                             r49 = r50.bind(r42)(r49, r48);
 1062180:                                                             _closure2_slot12 = r5;
 1062181:                                                             r2 = r5;
 1062182:                                                             _closure2_slot13 = r5;
 1062183: case 3027: // try_end39
 1062184:                                                             r48 = {'value': null, 'done': false};
 1062185:                                                             r48[0] = r49;
 1062186:                                                             return r48;
 1062187: case 3039: // try_start_40
 1062188:                                                             if(!(r3 !== r5)) { _fun39997_ip = 3093; continue _fun39997 }
 1062189: case 3043:
 1062190:                                                             if(!(r3 !== r4)) { _fun39997_ip = 3074; continue _fun39997 }
 1062191: case 3047:
 1062192:                                                             r49 = _closure2_slot8;
 1062193:                                                             r48 = _closure0_slot1;
 1062194:                                                             _closure0_slot2 = r48;
 1062195: case 3059:
~~~

## Function: sharePaths

Occurrences: 1

### Occurrence 1: pseudo-source line 1060759

~~~text
 1060751: case 155:
 1060752:                     r2 = r4[r0];
 1060753: case 159:
 1060754:                     r2 = r3 + r2;
 1060755:                     return r2;
 1060756:                 }
 1060757:             };
 1060758:             var _closure0_slot35 = r1;
 1060759:             r10 = async function(a0, a1, a2, a3, a4, a5, a6) { // Original name: sharePaths, environment: r2
 1060760:                 r0 = undefined;
 1060761:                 r1 = undefined;
 1060762:                 r1 = arguments;
 1060763:                 r4 = r1;
 1060764:                 r3 = makeAsyncIterator;
 1060765:                 r2 = function* (a0, a1, a2, a3, a4, a5, a6) { // Original name: ?anon_0_sharePaths, environment: r1
 1060766:                     r2 = a0;
 1060767:                     var _closure1_slot0 = r2;
 1060768:                     r2 = a1;
 1060769:                     var _closure1_slot1 = r2;
 1060770:                     r2 = a2;
 1060771:                     var _closure1_slot2 = r2;
 1060772:                     r2 = a3;
 1060773:                     var _closure1_slot3 = r2;
 1060774:                     r2 = a4;
 1060775:                     var _closure1_slot4 = r2;
 1060776:                     r2 = a5;
 1060777:                     var _closure1_slot5 = r2;
 1060778:                     r2 = a6;
 1060779:                     var _closure1_slot6 = r2;
 1060780:                     r0 = 0;
 1060781:                     var _closure1_slot9 = r0;
 1060782:                     var _closure1_slot10 = r0;
 1060783:                     r1 = function* (a0, a1, a2, a3, a4, a5, a6) { // Original name: ?anon_0_sharePaths, environment: r1
 1060784:                         _fun34915: for(var _fun34915_ip = 0; ; ) switch(_fun34915_ip) {
 1060785: case 0:
 1060786:                             r0 = _closure1_slot10;
 1060787:                             r2 = r0;
 1060788:                             r4 = 2;
 1060789:                             if(!(r0 !== r4)) { _fun34915_ip = 476; continue _fun34915 }
 1060790: case 20:
 1060791:                             r0 = a1;
 1060792:                             r3 = a0;
 1060793:                             r5 = r2;
 1060794:                             r6 = 3;
 1060795:                             if(!(r5 !== r6)) { _fun34915_ip = 443; continue _fun34915 }
 1060796: case 39: // try_start_0
 1060797:                             r2 = r4;
 1060798:                             _closure1_slot10 = r4;
 1060799:                             r5 = _closure1_slot9;
 1060800:                             r7 = 0;
 1060801:                             if(!(r7 !== r5)) { _fun34915_ip = 281; continue _fun34915 }
 1060802: case 59:
 1060803:                             r5 = 1;
 1060804:                             if(!(r3 !== r5)) { _fun34915_ip = 272; continue _fun34915 }
 1060805: case 69:
 1060806:                             if(!(r3 !== r4)) { _fun34915_ip = 253; continue _fun34915 }
 1060807: case 76:
 1060808:                             r5 = _closure1_slot7;
 1060809:                             _env_r5_slot4 = r0;
 1060810:                             r8 = _env_r5_slot4;
 1060811:                             r8 = r8.length;
 1060812:                             r5 = _env_r5_slot0;
 1060813:                             r5 = r5.length;
 1060814:                             if(!(r8 < r5)) { _fun34915_ip = 188; continue _fun34915 }
 1060815: case 106:
 1060816:                             r5 = _closure1_slot7;
 1060817:                             r8 = _env_r5_slot1;
 1060818:                             r5 = '.kml';
 1060819:                             if(!(r8 === r5)) { _fun34915_ip = 188; continue _fun34915 }
 1060820: case 122:
 1060821:                             r5 = _closure1_slot8;
 1060822:                             r8 = _env_r5_slot10;
 1060823:                             r10 = r8.Alert;
 1060824:                             r9 = r10.alert;
 1060825:                             r5 = _env_r5_slot28;
 1060826:                             r12 = r5.i18n;
 1060827:                             r11 = r12.t;
 1060828:                             r8 = 'detailsScreen.alerts.missingLocationData.title';
 1060829:                             r8 = r11.bind(r12)(r8);
 1060830:                             r12 = r5.i18n;
 1060831:                             r11 = r12.t;
 1060832:                             r5 = 'detailsScreen.alerts.missingLocationData.message';
 1060833:                             r5 = r11.bind(r12)(r5);
 1060834:                             r5 = r9.bind(r10)(r8, r5);
 1060835: case 188:
 1060836:                             r5 = _closure1_slot7;
 1060837:                             r5 = _env_r5_slot4;
 1060838:                             r5 = r5.length;
 1060839:                             if(!(r5 > r7)) { _fun34915_ip = 238; continue _fun34915 }
 1060840: case 205:
 1060841:                             r5 = _closure1_slot7;
 1060842:                             r7 = _closure1_slot8;
 1060843:                             r10 = _env_r7_slot39;
 1060844:                             r9 = _env_r5_slot4;
 1060845:                             r8 = _env_r5_slot2;
 1060846:                             r7 = _env_r5_slot3;
 1060847:                             r5 = undefined;
 1060848:                             r5 = r10.bind(r5)(r9, r8, r7);
 1060849: case 238:
 1060850:                             r2 = r6;
 1060851:                             _closure1_slot10 = r6;
 1060852: case 245: // try_end0
 1060853:                             r5 = {'value': undefined, 'done': true};
 1060854:                             return r5;
 1060855: case 253: // try_start_1
 1060856:                             r2 = r6;
 1060857:                             _closure1_slot10 = r6;
 1060858: case 260: // try_end1
 1060859:                             r5 = {'value': null, 'done': true};
 1060860:                             r5[0] = r0;
 1060861:                             return r5;
 1060862: case 272: // try_start_2
 1060863:                             r2 = r6;
 1060864:                             _closure1_slot10 = r6;
 1060865:                             throw r0;
 1060866: case 281:
 1060867:                             r5 = 1;
 1060868:                             if(!(r3 !== r5)) { _fun34915_ip = 423; continue _fun34915 }
 1060869: case 291:
 1060870:                             if(!(r3 !== r4)) { _fun34915_ip = 404; continue _fun34915 }
 1060871: case 295:
 1060872:                             var _closure1_slot8 = r7;
 1060873:                             var _closure1_slot7 = r15;
 1060874:                             r14 = _closure1_slot0;
 1060875:                             var _closure2_slot0 = r14;
 1060876:                             r13 = _closure1_slot1;
 1060877:                             var _closure2_slot1 = r13;
 1060878:                             r19 = _closure1_slot2;
 1060879:                             r18 = _closure1_slot3;
 1060880:                             r17 = _closure1_slot4;
 1060881:                             r9 = _closure1_slot5;
 1060882:                             var _closure2_slot2 = r9;
 1060883:                             r8 = _closure1_slot6;
 1060884:                             var _closure2_slot3 = r8;
 1060885:                             r8 = undefined;
 1060886:                             var _closure2_slot4 = r8;
 1060887:                             r7 = _closure0_slot37;
 1060888:                             r22 = undefined;
 1060889:                             r21 = r14;
 1060890:                             r20 = r13;
 1060891:                             r16 = r9;
 1060892:                             r7 = r23[r7](r22, r21, r20, r19, r18, r17, r16);
 1060893:                             _closure1_slot9 = r5;
 1060894:                             r2 = r5;
 1060895:                             _closure1_slot10 = r5;
 1060896: case 392: // try_end2
 1060897:                             r5 = {'value': null, 'done': false};
 1060898:                             r5[0] = r7;
 1060899:                             return r5;
 1060900: case 404: // try_start_3
 1060901:                             r2 = r6;
 1060902:                             _closure1_slot10 = r6;
 1060903: case 411: // try_end3
 1060904:                             r5 = {'value': null, 'done': true};
 1060905:                             r5[0] = r0;
 1060906:                             return r5;
 1060907: case 423: // try_start_4
 1060908:                             r2 = r6;
 1060909:                             _closure1_slot10 = r6;
 1060910:                             throw r0;
 1060911: case 432: // try_end4 // catch_target0 // catch_target1 // catch_target2 // catch_target3 // catch_target4
 1060912:                             CatchBlockStart(arg_register=5);
 1060913:                             r2 = r6;
 1060914:                             _closure1_slot10 = r6;
 1060915:                             throw r5;
 1060916: case 443:
 1060917:                             r5 = 1;
 1060918:                             if(!(r3 !== r5)) { _fun34915_ip = 474; continue _fun34915 }
 1060919: case 450:
 1060920:                             if(!(r3 !== r4)) { _fun34915_ip = 462; continue _fun34915 }
 1060921: case 454:
 1060922:                             r3 = {'value': undefined, 'done': true};
 1060923:                             return r3;
 1060924: case 462:
 1060925:                             r3 = {'value': null, 'done': true};
 1060926:                             r3[0] = r0;
 1060927:                             return r3;
 1060928: case 474:
 1060929:                             throw r0;
 1060930: case 476:
 1060931:                             r0 = 3;
 1060932:                             r2 = r0;
 1060933:                             _closure1_slot10 = r0;
 1060934:                             r21 = 'Generator functions may not be called on executing generators';
 1060935:                             r0 = throwTypeError(r22);
 1060936:                         }
 1060937:                     };
 1060938:                     return r1;
 1060939:                 };
 1060940:                 r1 = this;
 1060941:                 r1 = r3.bind(r0)(r2, r1, r4);
 1060942:                 return r1;
 1060943:             };
 1060944:             var _closure0_slot36 = r10;
 1060945:             r9 = async function(a0, a1, a2, a3, a4, a5) { // Original name: prepareExport, environment: r2
 1060946:                 r0 = undefined;
 1060947:                 r1 = undefined;
 1060948:                 r1 = arguments;
 1060949:                 r4 = r1;
 1060950:                 r3 = makeAsyncIterator;
 1060951:                 r2 = function* (a0, a1, a2, a3, a4, a5) { // Original name: ?anon_2_prepareExport, environment: r1
 1060952:                     r2 = a0;
 1060953:                     var _closure1_slot0 = r2;
 1060954:                     r2 = a1;
 1060955:                     var _closure1_slot1 = r2;
 1060956:                     r2 = a2;
 1060957:                     var _closure1_slot2 = r2;
 1060958:                     r2 = a3;
 1060959:                     var _closure1_slot3 = r2;
 1060960:                     r2 = a4;
 1060961:                     var _closure1_slot4 = r2;
 1060962:                     r2 = a5;
 1060963:                     var _closure1_slot5 = r2;
 1060964:                     r0 = 0;
 1060965:                     var _closure1_slot8 = r0;
 1060966:                     var _closure1_slot9 = r0;
 1060967:                     r1 = function* (a0, a1, a2, a3, a4, a5) { // Original name: ?anon_2_prepareExport, environment: r1
 1060968:                         _fun34916: for(var _fun34916_ip = 0; ; ) switch(_fun34916_ip) {
 1060969: case 0:
 1060970:                             r0 = _closure1_slot9;
 1060971:                             r2 = r0;
 1060972:                             r4 = 2;
 1060973:                             if(!(r0 !== r4)) { _fun34916_ip = 737; continue _fun34916 }
 1060974: case 20:
 1060975:                             r0 = a1;
 1060976:                             r3 = a0;
 1060977:                             r5 = r2;
 1060978:                             r6 = 3;
 1060979:                             if(!(r5 !== r6)) { _fun34916_ip = 704; continue _fun34916 }
 1060980: case 39: // try_start_0
 1060981:                             r2 = r4;
 1060982:                             _closure1_slot9 = r4;
 1060983:                             r5 = _closure1_slot8;
 1060984:                             r7 = 0;
 1060985:                             if(!(r7 !== r5)) { _fun34916_ip = 283; continue _fun34916 }
 1060986: case 59:
 1060987:                             r5 = 1;
 1060988:                             if(!(r3 !== r5)) { _fun34916_ip = 274; continue _fun34916 }
 1060989: case 69:
 1060990:                             if(!(r3 !== r4)) { _fun34916_ip = 255; continue _fun34916 }
 1060991: case 76:
 1060992:                             r5 = _closure1_slot6;
 1060993:                             r8 = _closure1_slot7;
 1060994:                             r8 = _env_r8_slot5;
 1060995:                             r9 = r8.deactivateKeepAwake;
 1060996:                             r8 = 'export';
 1060997:                             r10 = undefined;
 1060998:                             r8 = r9.bind(r10)(r8);
 1060999:                             r9 = _env_r5_slot4;
 1061000:                             r8 = false;
 1061001:                             r8 = r9.bind(r10)(r8);
 1061002:                             r5 = _env_r5_slot10;
 1061003:                             r5 = r5.length;
 1061004:                             if(!(r5 > r7)) { _fun34916_ip = 228; continue _fun34916 }
 1061005: case 129:
 1061006:                             r5 = _closure1_slot6;
 1061007:                             r7 = _closure1_slot7;
 1061008:                             r8 = _env_r7_slot10;
 1061009:                             r9 = r8.Alert;
 1061010:                             r8 = r9.alert;
 1061011:                             r10 = _env_r7_slot28;
 1061012:                             r12 = r10.i18n;
 1061013:                             r11 = r12.t;
 1061014:                             r7 = 'detailsScreen.alerts.keptAsCsv.title';
 1061015:                             r7 = r11.bind(r12)(r7);
 1061016:                             r12 = r10.i18n;
 1061017:                             r11 = r12.t;
 1061018:                             r10 = {'files': null};
 1061019:                             r14 = _env_r5_slot10;
 1061020:                             r13 = r14.join;
 1061021:                             r5 = '\n';
 1061022:                             r5 = r13.bind(r14)(r5);
 1061023:                             r10[0] = r5;
 1061024:                             r5 = 'detailsScreen.alerts.keptAsCsv.message';
 1061025:                             r5 = r11.bind(r12)(r5, r10);
 1061026:                             r5 = r8.bind(r9)(r7, r5);
 1061027: case 228:
 1061028:                             r5 = _closure1_slot6;
 1061029:                             r7 = _env_r5_slot9;
 1061030:                             r2 = r6;
 1061031:                             _closure1_slot9 = r6;
 1061032: case 243: // try_end0
 1061033:                             r5 = {'value': null, 'done': true};
 1061034:                             r5[0] = r7;
 1061035:                             return r5;
 1061036: case 255: // try_start_1
 1061037:                             r2 = r6;
 1061038:                             _closure1_slot9 = r6;
 1061039: case 262: // try_end1
 1061040:                             r5 = {'value': null, 'done': true};
 1061041:                             r5[0] = r0;
 1061042:                             return r5;
 1061043: case 274: // try_start_2
 1061044:                             r2 = r6;
 1061045:                             _closure1_slot9 = r6;
 1061046:                             throw r0;
 1061047: case 283:
 1061048:                             r5 = 1;
 1061049:                             if(!(r3 !== r5)) { _fun34916_ip = 684; continue _fun34916 }
 1061050: case 293:
 1061051:                             if(!(r3 !== r4)) { _fun34916_ip = 665; continue _fun34916 }
 1061052: case 300:
 1061053:                             var _closure1_slot7 = r8;
 1061054:                             var _closure1_slot6 = r7;
 1061055:                             r11 = _closure1_slot0;
 1061056:                             var _closure1_slot0 = r11;
 1061057:                             r19 = _closure1_slot1;
 1061058:                             var _closure1_slot1 = r19;
 1061059:                             r18 = _closure1_slot2;
 1061060:                             var _closure1_slot2 = r18;
 1061061:                             r17 = _closure1_slot3;
 1061062:                             var _closure1_slot3 = r17;
 1061063:                             r10 = _closure1_slot4;
 1061064:                             var _closure1_slot4 = r10;
 1061065:                             r13 = _closure1_slot5;
 1061066:                             r9 = undefined;
 1061067:                             var _closure1_slot5 = r9;
 1061068:                             var _closure1_slot6 = r9;
 1061069:                             var _closure1_slot7 = r9;
 1061070:                             var _closure1_slot8 = r9;
 1061071:                             var _closure1_slot9 = r9;
 1061072:                             var _closure1_slot10 = r9;
 1061073:                             r16 = _closure0_slot4;
 1061074:                             r15 = r16.captureMessage;
 1061075:                             r14 = {'level': 'info', 'extra': null};
 1061076:                             r12 = {'deviceId': null, 'customerId': null, 'exportType': null, 'exportName': null, 'agg': null, 'numRecordings': null, 'numRecordingsShared': null};
 1061077:                             r20 = r13.uniqueId;
 1061078:                             r12[0] = r20;
 1061079:                             r20 = r13.customerId;
 1061080:                             r12[1] = r20;
 1061081:                             r12[2] = r19;
 1061082:                             r12[3] = r18;
 1061083:                             r12[4] = r17;
 1061084:                             r17 = r13.recordings;
 1061085:                             r17 = r17.length;
 1061086:                             r12[5] = r17;
 1061087:                             r17 = r11.length;
 1061088:                             r12[6] = r17;
 1061089:                             r14[1] = r12;
 1061090:                             r12 = 'Exporting recordings';
 1061091:                             r12 = r15.bind(r16)(r12, r14);
 1061092:                             r15 = _closure0_slot32;
 1061093:                             r14 = r15.find;
 1061094:                             r12 = function(a0) { // Environment: r7
 1061095:                                 r1 = a0;
 1061096:                                 r2 = r1.id;
 1061097:                                 r1 = _closure1_slot2;
 1061098:                                 r0 = r2 === r1;
 1061099:                                 return r0;
 1061100:                             };
 1061101:                             r12 = r14.bind(r15)(r12);
 1061102:                             r15 = r12.sequence;
 1061103:                             _closure1_slot5 = r15;
 1061104:                             r12 = ['DATETIME_LOCAL_FORMATTED', 'DATETIME_UTC_FORMATTED', 'DATETIME_UTC_EPOCH'];
 1061105:                             _closure1_slot6 = r12;
 1061106:                             r14 = r15.every;
 1061107:                             r12 = function(a0) { // Environment: r7
 1061108:                                 r3 = _closure1_slot6;
 1061109:                                 r2 = r3.includes;
 1061110:                                 r1 = a0;
 1061111:                                 r1 = r2.bind(r3)(r1);
 1061112:                                 r0 = !r1;
 1061113:                                 return r0;
 1061114:                             };
 1061115:                             r12 = r14.bind(r15)(r12);
 1061116:                             _closure1_slot7 = r12;
 1061117:                             r12 = _closure0_slot18;
 1061118:                             r12 = r12.getUniqueDeviceId;
 1061119:                             r12 = r12.bind(r9)(r13);
 1061120:                             _closure1_slot8 = r12;
 1061121:                             r8 = _closure0_slot5;
 1061122:                             r12 = r8.activateKeepAwakeAsync;
 1061123:                             r8 = 'export';
 1061124:                             r8 = r12.bind(r9)(r8);
 1061125:                             r8 = true;
 1061126:                             r8 = r10.bind(r9)(r8);
 1061127:                             r8 = new Array(0);
 1061128:                             _closure1_slot9 = r8;
 1061129:                             r8 = new Array(0);
 1061130:                             _closure1_slot10 = r8;
 1061131:                             r8 = global;
 1061132:                             r9 = r8.Promise;
 1061133:                             r8 = r9.all;
 1061134:                             r10 = r11.map;
 1061135:                             r7 = async function(a0) { // Environment: r7
 1061136:                                 r0 = undefined;
 1061137:                                 r1 = undefined;
 1061138:                                 r1 = arguments;
 1061139:                                 r4 = r1;
 1061140:                                 r3 = makeAsyncIterator;
 1061141:                                 r2 = function* (a0) { // Original name: ?anon_0_, environment: r1
 1061142:                                     r2 = a0;
 1061143:                                     var _closure2_slot0 = r2;
 1061144:                                     r0 = 0;
 1061145:                                     var _closure2_slot5 = r0;
 1061146:                                     var _closure2_slot6 = r0;
 1061147:                                     var _closure2_slot4 = r0;
 1061148:                                     r1 = function* (a0) { // Original name: ?anon_0_, environment: r1
 1061149:                                         _fun39578: for(var _fun39578_ip = 0; ; ) switch(_fun39578_ip) {
 1061150: case 0:
 1061151:                                             r0 = _closure2_slot6;
 1061152:                                             r2 = r0;
 1061153:                                             r4 = 2;
 1061154:                                             if(!(r0 !== r4)) { _fun39578_ip = 908; continue _fun39578 }
 1061155: case 20:
 1061156:                                             r0 = arguments[1];
 1061157:                                             r3 = a0;
 1061158:                                             r21 = r2;
 1061159:                                             r7 = 3;
 1061160:                                             r20 = 0;
 1061161:                                             r18 = undefined;
 1061162:                                             r5 = 1;
 1061163:                                             r16 = global;
 1061164:                                             r15 = 'file://';
 1061165:                                             r14 = '.csv';
 1061166:                                             r13 = '/';
 1061167:                                             r12 = '';
 1061168:                                             r11 = '.tmp';
 1061169:                                             r10 = 5;
 1061170:                                             r9 = 4;
 1061171:                                             r8 = null;
 1061172:                                             if(!(r21 !== r7)) { _fun39578_ip = 878; continue _fun39578 }
 1061173: case 83: // try_start_0
 1061174:                                             r2 = r4;
 1061175:                                             _closure2_slot6 = r4;
 1061176:                                             r21 = _closure2_slot5;
 1061177:                                             if(!(r20 !== r21)) { _fun39578_ip = 705; continue _fun39578 }
 1061178: case 101:
 1061179:                                             if(!(r5 !== r21)) { _fun39578_ip = 390; continue _fun39578 }
 1061180: case 108:
 1061181:                                             if(!(r4 !== r21)) { _fun39578_ip = 321; continue _fun39578 }
 1061182: case 115:
 1061183:                                             if(!(r7 !== r21)) { _fun39578_ip = 285; continue _fun39578 }
 1061184: case 122:
 1061185:                                             if(!(r9 !== r21)) { _fun39578_ip = 239; continue _fun39578 }
 1061186: case 126:
 1061187:                                             if(!(r3 !== r5)) { _fun39578_ip = 230; continue _fun39578 }
 1061188: case 130:
 1061189:                                             if(!(r3 !== r4)) { _fun39578_ip = 207; continue _fun39578 }
 1061190: case 134:
 1061191:                                             _closure2_slot4 = r20;
 1061192:                                             r21 = _closure2_slot1;
 1061193:                                             r21 = _env_r21_slot2;
 1061194:                                             if(!(r21 != r8)) { _fun39578_ip = 192; continue _fun39578 }
 1061195: case 150:
 1061196:                                             r21 = _closure2_slot1;
 1061197:                                             r22 = _closure2_slot2;
 1061198:                                             r23 = _env_r22_slot9;
 1061199:                                             r22 = r23.push;
 1061200:                                             r24 = _env_r21_slot2;
 1061201:                                             r21 = r16.HermesInternal;
 1061202:                                             r21 = r21.concat;
 1061203:                                             r21 = r21.bind(r15)(r24);
 1061204:                                             r21 = r22.bind(r23)(r21);
 1061205: case 192:
 1061206:                                             r2 = r7;
 1061207:                                             _closure2_slot6 = r7;
 1061208: case 199: // try_end0
 1061209:                                             r21 = {'value': undefined, 'done': true};
 1061210:                                             return r21;
 1061211: case 207: // try_start_1
 1061212:                                             _closure2_slot4 = r20;
 1061213:                                             r2 = r7;
 1061214:                                             _closure2_slot6 = r7;
 1061215: case 218: // try_end1
 1061216:                                             r21 = {'value': null, 'done': true};
 1061217:                                             r21[0] = r0;
 1061218:                                             return r21;
 1061219: case 230: // try_start_2
 1061220:                                             r2 = r7;
 1061221:                                             _closure2_slot6 = r7;
 1061222:                                             throw r0;
 1061223: case 239:
 1061224:                                             if(!(r3 !== r5)) { _fun39578_ip = 276; continue _fun39578 }
 1061225: case 243:
 1061226:                                             if(!(r3 !== r4)) { _fun39578_ip = 257; continue _fun39578 }
 1061227: case 247:
 1061228:                                             r21 = _closure2_slot1;
 1061229:                                             r21 = _env_r21_slot5;
 1061230:                                             throw r21;
 1061231: case 257:
 1061232:                                             r2 = r7;
 1061233:                                             _closure2_slot6 = r7;
 1061234: case 264: // try_end2
 1061235:                                             r21 = {'value': null, 'done': true};
 1061236:                                             r21[0] = r0;
 1061237:                                             return r21;
 1061238: case 276: // try_start_3
 1061239:                                             r2 = r7;
 1061240:                                             _closure2_slot6 = r7;
 1061241:                                             throw r0;
 1061242: case 285:
 1061243:                                             if(!(r3 !== r5)) { _fun39578_ip = 312; continue _fun39578 }
 1061244: case 289:
 1061245:                                             if(!(r3 === r4)) { _fun39578_ip = 407; continue _fun39578 }
 1061246: case 293:
 1061247:                                             r2 = r7;
 1061248:                                             _closure2_slot6 = r7;
 1061249: case 300: // try_end3
 1061250:                                             r21 = {'value': null, 'done': true};
 1061251:                                             r21[0] = r0;
 1061252:                                             return r21;
 1061253: case 312: // try_start_4
 1061254:                                             r2 = r7;
 1061255:                                             _closure2_slot6 = r7;
 1061256:                                             throw r0;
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
 1061275: case 390: // try_start_5
 1061276:                                             if(!(r3 !== r5)) { _fun39578_ip = 696; continue _fun39578 }
 1061277: case 397:
 1061278:                                             if(!(r3 !== r4)) { _fun39578_ip = 677; continue _fun39578 }
 1061279: case 404:
 1061280:                                             if(r0) { _fun39578_ip = 525; continue _fun39578 }
 1061281: case 407:
 1061282:                                             r22 = _closure2_slot1;
 1061283:                                             r21 = _closure2_slot2;
 1061284:                                             r24 = _closure1_slot33;
 1061285:                                             r21 = _closure1_slot0;
 1061286:                                             r23 = r21.path;
 1061287:                                             r21 = r16.HermesInternal;
 1061288:                                             r21 = r21.concat;
 1061289:                                             r21 = r21.bind(r12)(r24, r13, r23);
 1061290:                                             _closure1_slot3 = r21;
 1061291:                                             r21 = _closure1_slot1;
 1061292:                                             r21 = r21 + r11;
 1061293:                                             _closure1_slot4 = r21;
 1061294:                                             r21 = _closure2_slot1;
 1061295:                                             r22 = _closure2_slot2;
 1061296:                                             _closure2_slot4 = r5;
 1061297:                                             r22 = _closure1_slot21;
 1061298:                                             r22 = r22.queueExportTask;
 1061299:                                             r21 = async function() { // Environment: r21
 1061300:                                                 r0 = undefined;
 1061301:                                                 r1 = undefined;
 1061302:                                                 r1 = arguments;
 1061303:                                                 r4 = r1;
 1061304:                                                 r3 = makeAsyncIterator;
 1061305:                                                 r2 = function* () { // Original name: ?anon_0_, environment: r1
 1061306:                                                     r0 = 0;
 1061307:                                                     var _closure2_slot12 = r0;
 1061308:                                                     var _closure2_slot13 = r0;
 1061309:                                                     var _closure2_slot10 = r0;
 1061310:                                                     r1 = function* () { // Original name: ?anon_0_, environment: r1
 1061311:                                                         _fun39997: for(var _fun39997_ip = 0; ; ) switch(_fun39997_ip) {
 1061312: case 0:
 1061313:                                                             r0 = _closure2_slot13;
 1061314:                                                             r2 = r0;
 1061315:                                                             r4 = 2;
 1061316:                                                             if(!(r0 !== r4)) { _fun39997_ip = 3193; continue _fun39997 }
 1061317: case 20:
 1061318:                                                             r0 = arguments[1];
 1061319:                                                             r3 = arguments[0];
 1061320:                                                             r48 = r2;
 1061321:                                                             r7 = 3;
 1061322:                                                             r47 = 9;
 1061323:                                                             r46 = 11;
 1061324:                                                             r45 = 16;
 1061325:                                                             r5 = 1;
 1061326:                                                             r44 = 0;
 1061327:                                                             r42 = undefined;
 1061328:                                                             r40 = 4;
 1061329:                                                             r39 = 5;
 1061330:                                                             r38 = 6;
 1061331:                                                             r37 = 7;
 1061332:                                                             r36 = 8;
 1061333:                                                             r35 = 21;
 1061334:                                                             r34 = null;
 1061335:                                                             r33 = 22;
 1061336:                                                             r32 = '.sqlite';
 1061337:                                                             r31 = '.csv';
 1061338:                                                             r30 = '.kml';
 1061339:                                                             r29 = '.xlsx';
 1061340:                                                             r28 = '.json';
 1061341:                                                             r27 = '.zip';
 1061342:                                                             r26 = 'logger.lowStorageSpace';
 1061343:                                                             r25 = 'logger.lowStorageMessage';
 1061344:                                                             r24 = 1.5;
 1061345:                                                             r23 = '.dir.tmp';
 1061346:                                                             r22 = 12;
 1061347:                                                             r21 = 10;
 1061348:                                                             r20 = global;
 1061349:                                                             r19 = '\n\n';
 1061350:                                                             r18 = '';
 1061351:                                                             r17 = 17;
 1061352:                                                             r16 = 'detailsScreen.alerts.failedToExport.title';
 1061353:                                                             r15 = 'detailsScreen.alerts.failedToExport.message';
 1061354:                                                             r14 = 14;
 1061355:                                                             r13 = 13;
 1061356:                                                             r12 = 15;
 1061357:                                                             r11 = 20;
 1061358:                                                             r10 = ': ';
 1061359:                                                             r9 = 18;
 1061360:                                                             r8 = 19;
 1061361:                                                             if(!(r48 !== r7)) { _fun39997_ip = 3163; continue _fun39997 }
 1061362: case 180: // try_start_0
 1061363:                                                             r2 = r4;
 1061364:                                                             _closure2_slot13 = r4;
 1061365:                                                             r48 = _closure2_slot12;
 1061366:                                                             SwitchImm(value_reg=48, jump_table_address=3211, default_jump_address=3039, unsigned_min_value=0, unsigned_max_value=21) // Switch table: [2950, 2293, 2062, 2006, 1954, 1902, 1850, 1798, 1505, 1436, 1394, 1180, 1034, 702, 643, 584, 564, 424, 365, 314, 258, 209];
 1061367: case 209:
 1061368:                                                             if(!(r3 !== r5)) { _fun39997_ip = 249; continue _fun39997 }
 1061369: case 213:
 1061370:                                                             if(!(r3 !== r4)) { _fun39997_ip = 230; continue _fun39997 }
 1061371: case 217:
 1061372:                                                             r51 = _closure2_slot8;
 1061373:                                                             _env_r51_slot2 = r0;
 1061374:                                                             _fun39997_ip = 2414; continue _fun39997;
 1061375: case 230:
 1061376:                                                             r2 = r7;
 1061377:                                                             _closure2_slot13 = r7;
 1061378: case 237: // try_end0
 1061379:                                                             r48 = {'value': null, 'done': true};
 1061380:                                                             r48[0] = r0;
 1061381:                                                             return r48;
 1061382: case 249: // try_start_1
 1061383:                                                             r2 = r7;
 1061384:                                                             _closure2_slot13 = r7;
 1061385:                                                             throw r0;
 1061386: case 258:
 1061387:                                                             if(!(r3 !== r5)) { _fun39997_ip = 305; continue _fun39997 }
 1061388: case 262:
 1061389:                                                             if(!(r3 !== r4)) { _fun39997_ip = 286; continue _fun39997 }
 1061390: case 266:
 1061391:                                                             r48 = _closure2_slot8;
 1061392:                                                             r49 = _env_r48_slot4;
 1061393:                                                             _env_r48_slot2 = r49;
 1061394:                                                             r51 = r48;
 1061395:                                                             _fun39997_ip = 2414; continue _fun39997;
 1061396: case 286:
 1061397:                                                             r2 = r7;
 1061398:                                                             _closure2_slot13 = r7;
 1061399: case 293: // try_end1
 1061400:                                                             r48 = {'value': null, 'done': true};
 1061401:                                                             r48[0] = r0;
 1061402:                                                             return r48;
 1061403: case 305: // try_start_2
 1061404:                                                             r2 = r7;
 1061405:                                                             _closure2_slot13 = r7;
 1061406:                                                             throw r0;
 1061407: case 314:
 1061408:                                                             if(!(r3 !== r5)) { _fun39997_ip = 356; continue _fun39997 }
 1061409: case 318:
 1061410:                                                             if(!(r3 !== r4)) { _fun39997_ip = 337; continue _fun39997 }
 1061411: case 322:
 1061412:                                                             r2 = r7;
 1061413:                                                             _closure2_slot13 = r7;
 1061414: case 329: // try_end2
 1061415:                                                             r48 = {'value': undefined, 'done': true};
 1061416:                                                             return r48;
 1061417: case 337: // try_start_3
 1061418:                                                             r2 = r7;
 1061419:                                                             _closure2_slot13 = r7;
 1061420: case 344: // try_end3
 1061421:                                                             r48 = {'value': null, 'done': true};
 1061422:                                                             r48[0] = r0;
 1061423:                                                             return r48;
 1061424: case 356: // try_start_4
 1061425:                                                             r2 = r7;
 1061426:                                                             _closure2_slot13 = r7;
 1061427:                                                             throw r0;
 1061428: case 365:
 1061429:                                                             if(!(r3 !== r5)) { _fun39997_ip = 415; continue _fun39997 }
 1061430: case 369:
 1061431:                                                             if(!(r3 !== r4)) { _fun39997_ip = 396; continue _fun39997 }
 1061432: case 373:
 1061433:                                                             r2 = r7;
 1061434:                                                             _closure2_slot13 = r7;
 1061435: case 380: // try_end4
 1061436:                                                             r49 = _closure2_slot4;
 1061437:                                                             r48 = {'value': null, 'done': true};
 1061438:                                                             r48[0] = r49;
 1061439:                                                             return r48;
 1061440: case 396: // try_start_5
 1061441:                                                             r2 = r7;
 1061442:                                                             _closure2_slot13 = r7;
 1061443: case 403: // try_end5
 1061444:                                                             r48 = {'value': null, 'done': true};
 1061445:                                                             r48[0] = r0;
 1061446:                                                             return r48;
 1061447: case 415: // try_start_6
 1061448:                                                             r2 = r7;
 1061449:                                                             _closure2_slot13 = r7;
 1061450:                                                             throw r0;
 1061451: case 424:
 1061452:                                                             if(!(r3 !== r5)) { _fun39997_ip = 555; continue _fun39997 }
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
 1061486: case 555: // try_start_8
 1061487:                                                             r2 = r7;
 1061488:                                                             _closure2_slot13 = r7;
 1061489:                                                             throw r0;
 1061490: case 564:
 1061491:                                                             r48 = _closure2_slot11;
 1061492:                                                             r6 = r48;
 1061493:                                                             _closure2_slot10 = r4;
 1061494:                                                             r49 = _closure2_slot1;
 1061495:                                                             r49.return();
 1061496:                                                             throw r48;
 1061497: case 584:
 1061498:                                                             if(!(r3 !== r5)) { _fun39997_ip = 634; continue _fun39997 }
 1061499: case 588:
 1061500:                                                             if(!(r3 !== r4)) { _fun39997_ip = 615; continue _fun39997 }
 1061501: case 592:
 1061502:                                                             r2 = r7;
 1061503:                                                             _closure2_slot13 = r7;
 1061504: case 599: // try_end8
 1061505:                                                             r49 = _closure2_slot5;
 1061506:                                                             r48 = {'value': null, 'done': true};
 1061507:                                                             r48[0] = r49;
 1061508:                                                             return r48;
 1061509: case 615: // try_start_9
 1061510:                                                             r2 = r7;
 1061511:                                                             _closure2_slot13 = r7;
 1061512: case 622: // try_end9
 1061513:                                                             r48 = {'value': null, 'done': true};
 1061514:                                                             r48[0] = r0;
 1061515:                                                             return r48;
 1061516: case 634: // try_start_10
 1061517:                                                             r2 = r7;
 1061518:                                                             _closure2_slot13 = r7;
 1061519:                                                             throw r0;
 1061520: case 643:
 1061521:                                                             if(!(r3 !== r5)) { _fun39997_ip = 693; continue _fun39997 }
 1061522: case 647:
 1061523:                                                             if(!(r3 !== r4)) { _fun39997_ip = 674; continue _fun39997 }
 1061524: case 651:
 1061525:                                                             r2 = r7;
 1061526:                                                             _closure2_slot13 = r7;
 1061527: case 658: // try_end10
 1061528:                                                             r49 = _closure2_slot6;
 1061529:                                                             r48 = {'value': null, 'done': true};
 1061530:                                                             r48[0] = r49;
 1061531:                                                             return r48;
 1061532: case 674: // try_start_11
 1061533:                                                             r2 = r7;
 1061534:                                                             _closure2_slot13 = r7;
 1061535: case 681: // try_end11
 1061536:                                                             r48 = {'value': null, 'done': true};
 1061537:                                                             r48[0] = r0;
 1061538:                                                             return r48;
 1061539: case 693: // try_start_12
 1061540:                                                             r2 = r7;
 1061541:                                                             _closure2_slot13 = r7;
 1061542:                                                             throw r0;
 1061543: case 702:
 1061544:                                                             if(!(r3 !== r5)) { _fun39997_ip = 1025; continue _fun39997 }
 1061545: case 709:
 1061546:                                                             var _closure2_slot5 = r0;
 1061547:                                                             if(!(r3 !== r4)) { _fun39997_ip = 967; continue _fun39997 }
 1061548: case 720:
 1061549:                                                             r48 = _closure2_slot9;
 1061550:                                                             r48 = _env_r48_slot5;
 1061551:                                                             r48 = r48.keptAsCsv;
 1061552:                                                             var _closure2_slot2 = r48;
 1061553:                                                             r49 = r48;
 1061554:                                                             r48 = r49[Symbol.iterator];
 1061555:                                                             r49 = r48().next;
 1061556:                                                             _closure2_slot2 = r49;
 1061557:                                                             var _closure2_slot1 = r48;
 1061558: case 752:
 1061559:                                                             r49 = _closure2_slot2;
 1061560:                                                             r48 = _closure2_slot1;
 1061561:                                                             r50 = r49().value;
 1061562:                                                             _closure2_slot1 = r48;
 1061563:                                                             if(!(r48 !== r42)) { _fun39997_ip = 909; continue _fun39997 }
 1061564: case 775:
 1061565:                                                             r49 = _closure2_slot9;
 1061566:                                                             r48 = _closure2_slot8;
 1061567:                                                             _closure2_slot10 = r7;
 1061568:                                                             _closure0_slot6 = r50;
 1061569:                                                             r50 = _closure1_slot10;
 1061570:                                                             r49 = r50.push;
 1061571:                                                             r48 = _closure1_slot0;
 1061572:                                                             r48 = r48.length;
 1061573:                                                             if(!(!(r48 > r5))) { _fun39997_ip = 827; continue _fun39997 }
 1061574: case 817:
 1061575:                                                             r48 = _closure2_slot9;
 1061576:                                                             r48 = _closure1_slot6;
 1061577:                                                             _fun39997_ip = 895; continue _fun39997;
 1061578: case 827:
 1061579:                                                             r52 = _closure2_slot8;
 1061580:                                                             r52 = _env_r52_slot0;
 1061581:                                                             r52 = r52.title;
 1061582:                                                             var _closure2_slot3 = r52;
 1061583:                                                             if(!(r52 == r34)) { _fun39997_ip = 865; continue _fun39997 }
 1061584: case 848:
 1061585:                                                             r52 = _closure2_slot8;
 1061586:                                                             r52 = _env_r52_slot0;
 1061587:                                                             r52 = r52.path;
 1061588:                                                             _closure2_slot3 = r52;
 1061589: case 865:
 1061590:                                                             r52 = _closure2_slot9;
 1061591:                                                             r54 = _closure2_slot3;
 1061592:                                                             r53 = _env_r52_slot6;
 1061593:                                                             r52 = r20.HermesInternal;
 1061594:                                                             r52 = r52.concat;
 1061595:                                                             r48 = r52.bind(r18)(r54, r10, r53);
 1061596: case 895:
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
~~~

## Function: makePath

Occurrences: 1

### Occurrence 1: pseudo-source line 1060597

~~~text
 1060589:                     r7[1] = r10;
 1060590:                     r7 = r9.bind(r2)(r8, r7);
 1060591:                     r4[3] = r7;
 1060592:                     r4 = r6.bind(r2)(r5, r4);
 1060593:                     return r4;
 1060594:                 }
 1060595:             };
 1060596:             var _closure0_slot34 = r11;
 1060597:             r1 = function(a0, a1, a2, a3, a4, a5) { // Original name: makePath, environment: r2
 1060598:                 _fun18360: for(var _fun18360_ip = 0; ; ) switch(_fun18360_ip) {
 1060599: case 0:
 1060600:                     r6 = a3;
 1060601:                     r3 = _closure0_slot33;
 1060602:                     r2 = '/';
 1060603:                     r3 = r3 + r2;
 1060604:                     r4 = a0;
 1060605:                     var _closure1_slot0 = r4;
 1060606:                     r4 = a1;
 1060607:                     var _closure1_slot1 = r4;
 1060608:                     r4 = a2;
 1060609:                     var _closure1_slot2 = r4;
 1060610:                     r4 = a4;
 1060611:                     var _closure1_slot3 = r4;
 1060612:                     r4 = a5;
 1060613:                     var _closure1_slot4 = r4;
 1060614:                     r4 = r6.map;
 1060615:                     r2 = function(a0) { // Environment: r2
 1060616:                         _fun28266: for(var _fun28266_ip = 0; ; ) switch(_fun28266_ip) {
 1060617: case 0:
 1060618:                             r5 = a0;
 1060619:                             r6 = _closure1_slot1;
 1060620:                             r1 = global;
 1060621:                             r3 = r1.Date;
 1060622:                             r10 = _closure1_slot2;
 1060623:                             r4 = Object.create(r3.prototype);
 1060624:                             r11 = r4;
 1060625:                             r3 = new r12[r3](r11, r10);
 1060626:                             r1 = _closure1_slot0;
 1060627:                             r7 = _closure1_slot3;
 1060628:                             r2 = _closure1_slot4;
 1060629:                             r8 = 'RECORDING_NAME';
 1060630:                             if(!(r5 !== r8)) { _fun28266_ip = 386; continue _fun28266 }
 1060631: case 56:
 1060632:                             r3 = r3 instanceof Object ? r3 : r4;
 1060633:                             r4 = 'DATETIME_LOCAL_FORMATTED';
 1060634:                             if(!(r5 !== r4)) { _fun28266_ip = 256; continue _fun28266 }
 1060635: case 71:
 1060636:                             r4 = 'DATETIME_UTC_FORMATTED';
 1060637:                             if(!(r5 !== r4)) { _fun28266_ip = 423; continue _fun28266 }
 1060638: case 82:
 1060639:                             r4 = 'DATETIME_UTC_EPOCH';
 1060640:                             if(!(r5 !== r4)) { _fun28266_ip = 241; continue _fun28266 }
 1060641: case 93:
 1060642:                             r1 = 'android';
 1060643:                             r4 = 'PLATFORM';
 1060644:                             if(!(r5 !== r4)) { _fun28266_ip = 423; continue _fun28266 }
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
 1060659:                             r4 = r4 + r8;
 1060660:                             r4 = r4 + r5;
 1060661:                             r5 = r2.upsampling;
 1060662:                             r4 = r4 + r8;
 1060663:                             r4 = r4 + r5;
 1060664:                             r5 = r2.groupingAbsolute;
 1060665:                             r2 = '';
 1060666:                             if(!r5) { _fun28266_ip = 198; continue _fun28266 }
 1060667: case 194:
 1060668:                             r2 = '-abs';
 1060669: case 198:
 1060670:                             r1 = r4 + r2;
 1060671:                             _fun28266_ip = 423; continue _fun28266;
 1060672: case 207:
 1060673:                             r5 = r7.replace;
 1060674:                             r4 = '';
 1060675:                             r2 = /-/g;
 1060676:                             r1 = r5.bind(r7)(r2, r4);
 1060677:                             _fun28266_ip = 423; continue _fun28266;
 1060678: case 241:
 1060679:                             r2 = r3.getTime;
 1060680:                             r1 = r2.bind(r3)();
 1060681:                             _fun28266_ip = 423; continue _fun28266;
 1060682: case 256:
 1060683:                             r2 = r3.toLocaleDateString;
 1060684:                             r5 = r2.bind(r3)();
 1060685:                             r4 = r5.split;
 1060686:                             r2 = '/';
 1060687:                             r4 = r4.bind(r5)(r2);
 1060688:                             r2 = r4[r2];
 1060689:                             r7 = r4[r1];
 1060690:                             r4 = r4[r0];
 1060691:                             r5 = '-';
 1060692:                             r2 = r2 + r5;
 1060693:                             r2 = r2 + r7;
 1060694:                             r2 = r2 + r5;
 1060695:                             r4 = r2 + r4;
 1060696:                             r2 = r3.toLocaleTimeString;
 1060697:                             r3 = r2.bind(r3)();
 1060698:                             r2 = '_';
 1060699:                             r2 = r4 + r2;
 1060700:                             r4 = r2 + r3;
 1060701:                             r3 = r4.replace;
 1060702:                             r2 = /\//g;
 1060703:                             r4 = r3.bind(r4)(r2, r5);
 1060704:                             r3 = r4.replace;
 1060705:                             r2 = /:/g;
 1060706:                             r1 = r3.bind(r4)(r2, r5);
 1060707:                             _fun28266_ip = 423; continue _fun28266;
 1060708: case 386:
 1060709:                             r2 = undefined;
 1060710:                             if(!r6) { _fun28266_ip = 420; continue _fun28266 }
 1060711: case 391:
 1060712:                             r5 = r6.replace;
 1060713:                             r4 = '_';
 1060714:                             r3 = /[^a-zA-Z0-9\-]+/g;
 1060715:                             r2 = r5.bind(r6)(r3, r4);
 1060716: case 420:
 1060717:                             r1 = r2;
 1060718: case 423:
 1060719:                             return r1;
 1060720:                         }
 1060721:                     };
 1060722:                     r6 = r4.bind(r6)(r2);
 1060723:                     r4 = r6.filter;
 1060724:                     r1 = undefined;
 1060725:                     r2 = function(a0) {
 1060726:                         r0 = undefined;
 1060727:                         r1 = a0;
 1060728:                         r0 = r1 !== r0;
 1060729:                         return r0;
 1060730:                     };
 1060731:                     r4 = r4.bind(r6)(r2);
 1060732:                     r2 = r4.length;
 1060733:                     r0 = 1;
 1060734:                     if(!(r2 !== r0)) { _fun18360_ip = 155; continue _fun18360 }
 1060735: case 103:
 1060736:                     r2 = r4.length;
 1060737:                     r0 = 0;
 1060738:                     if(!(r2 !== r0)) { _fun18360_ip = 130; continue _fun18360 }
 1060739: case 114:
 1060740:                     r6 = r4.join;
 1060741:                     r2 = '-';
 1060742:                     r2 = r6.bind(r4)(r2);
 1060743:                     _fun18360_ip = 159; continue _fun18360;
 1060744: case 130:
 1060745:                     r5 = _closure0_slot28;
 1060746:                     r7 = r5.i18n;
 1060747:                     r6 = r7.t;
 1060748:                     r5 = 'detailsScreen.untitled';
 1060749:                     r2 = r6.bind(r7)(r5);
 1060750:                     _fun18360_ip = 159; continue _fun18360;
 1060751: case 155:
 1060752:                     r2 = r4[r0];
 1060753: case 159:
 1060754:                     r2 = r3 + r2;
 1060755:                     return r2;
 1060756:                 }
 1060757:             };
 1060758:             var _closure0_slot35 = r1;
 1060759:             r10 = async function(a0, a1, a2, a3, a4, a5, a6) { // Original name: sharePaths, environment: r2
 1060760:                 r0 = undefined;
 1060761:                 r1 = undefined;
 1060762:                 r1 = arguments;
 1060763:                 r4 = r1;
 1060764:                 r3 = makeAsyncIterator;
 1060765:                 r2 = function* (a0, a1, a2, a3, a4, a5, a6) { // Original name: ?anon_0_sharePaths, environment: r1
 1060766:                     r2 = a0;
 1060767:                     var _closure1_slot0 = r2;
 1060768:                     r2 = a1;
 1060769:                     var _closure1_slot1 = r2;
 1060770:                     r2 = a2;
 1060771:                     var _closure1_slot2 = r2;
 1060772:                     r2 = a3;
 1060773:                     var _closure1_slot3 = r2;
 1060774:                     r2 = a4;
 1060775:                     var _closure1_slot4 = r2;
 1060776:                     r2 = a5;
 1060777:                     var _closure1_slot5 = r2;
 1060778:                     r2 = a6;
 1060779:                     var _closure1_slot6 = r2;
 1060780:                     r0 = 0;
 1060781:                     var _closure1_slot9 = r0;
 1060782:                     var _closure1_slot10 = r0;
 1060783:                     r1 = function* (a0, a1, a2, a3, a4, a5, a6) { // Original name: ?anon_0_sharePaths, environment: r1
 1060784:                         _fun34915: for(var _fun34915_ip = 0; ; ) switch(_fun34915_ip) {
 1060785: case 0:
 1060786:                             r0 = _closure1_slot10;
 1060787:                             r2 = r0;
 1060788:                             r4 = 2;
 1060789:                             if(!(r0 !== r4)) { _fun34915_ip = 476; continue _fun34915 }
 1060790: case 20:
 1060791:                             r0 = a1;
 1060792:                             r3 = a0;
 1060793:                             r5 = r2;
 1060794:                             r6 = 3;
 1060795:                             if(!(r5 !== r6)) { _fun34915_ip = 443; continue _fun34915 }
 1060796: case 39: // try_start_0
 1060797:                             r2 = r4;
 1060798:                             _closure1_slot10 = r4;
 1060799:                             r5 = _closure1_slot9;
 1060800:                             r7 = 0;
 1060801:                             if(!(r7 !== r5)) { _fun34915_ip = 281; continue _fun34915 }
 1060802: case 59:
 1060803:                             r5 = 1;
 1060804:                             if(!(r3 !== r5)) { _fun34915_ip = 272; continue _fun34915 }
 1060805: case 69:
 1060806:                             if(!(r3 !== r4)) { _fun34915_ip = 253; continue _fun34915 }
 1060807: case 76:
 1060808:                             r5 = _closure1_slot7;
 1060809:                             _env_r5_slot4 = r0;
 1060810:                             r8 = _env_r5_slot4;
 1060811:                             r8 = r8.length;
 1060812:                             r5 = _env_r5_slot0;
 1060813:                             r5 = r5.length;
 1060814:                             if(!(r8 < r5)) { _fun34915_ip = 188; continue _fun34915 }
 1060815: case 106:
 1060816:                             r5 = _closure1_slot7;
 1060817:                             r8 = _env_r5_slot1;
 1060818:                             r5 = '.kml';
 1060819:                             if(!(r8 === r5)) { _fun34915_ip = 188; continue _fun34915 }
 1060820: case 122:
 1060821:                             r5 = _closure1_slot8;
 1060822:                             r8 = _env_r5_slot10;
 1060823:                             r10 = r8.Alert;
 1060824:                             r9 = r10.alert;
 1060825:                             r5 = _env_r5_slot28;
 1060826:                             r12 = r5.i18n;
 1060827:                             r11 = r12.t;
 1060828:                             r8 = 'detailsScreen.alerts.missingLocationData.title';
 1060829:                             r8 = r11.bind(r12)(r8);
 1060830:                             r12 = r5.i18n;
 1060831:                             r11 = r12.t;
 1060832:                             r5 = 'detailsScreen.alerts.missingLocationData.message';
 1060833:                             r5 = r11.bind(r12)(r5);
 1060834:                             r5 = r9.bind(r10)(r8, r5);
 1060835: case 188:
 1060836:                             r5 = _closure1_slot7;
 1060837:                             r5 = _env_r5_slot4;
 1060838:                             r5 = r5.length;
 1060839:                             if(!(r5 > r7)) { _fun34915_ip = 238; continue _fun34915 }
 1060840: case 205:
 1060841:                             r5 = _closure1_slot7;
 1060842:                             r7 = _closure1_slot8;
 1060843:                             r10 = _env_r7_slot39;
 1060844:                             r9 = _env_r5_slot4;
 1060845:                             r8 = _env_r5_slot2;
 1060846:                             r7 = _env_r5_slot3;
 1060847:                             r5 = undefined;
 1060848:                             r5 = r10.bind(r5)(r9, r8, r7);
 1060849: case 238:
 1060850:                             r2 = r6;
 1060851:                             _closure1_slot10 = r6;
 1060852: case 245: // try_end0
 1060853:                             r5 = {'value': undefined, 'done': true};
 1060854:                             return r5;
 1060855: case 253: // try_start_1
 1060856:                             r2 = r6;
 1060857:                             _closure1_slot10 = r6;
 1060858: case 260: // try_end1
 1060859:                             r5 = {'value': null, 'done': true};
 1060860:                             r5[0] = r0;
 1060861:                             return r5;
 1060862: case 272: // try_start_2
 1060863:                             r2 = r6;
 1060864:                             _closure1_slot10 = r6;
 1060865:                             throw r0;
 1060866: case 281:
 1060867:                             r5 = 1;
 1060868:                             if(!(r3 !== r5)) { _fun34915_ip = 423; continue _fun34915 }
 1060869: case 291:
 1060870:                             if(!(r3 !== r4)) { _fun34915_ip = 404; continue _fun34915 }
 1060871: case 295:
 1060872:                             var _closure1_slot8 = r7;
 1060873:                             var _closure1_slot7 = r15;
 1060874:                             r14 = _closure1_slot0;
 1060875:                             var _closure2_slot0 = r14;
 1060876:                             r13 = _closure1_slot1;
 1060877:                             var _closure2_slot1 = r13;
 1060878:                             r19 = _closure1_slot2;
 1060879:                             r18 = _closure1_slot3;
 1060880:                             r17 = _closure1_slot4;
 1060881:                             r9 = _closure1_slot5;
 1060882:                             var _closure2_slot2 = r9;
 1060883:                             r8 = _closure1_slot6;
 1060884:                             var _closure2_slot3 = r8;
 1060885:                             r8 = undefined;
 1060886:                             var _closure2_slot4 = r8;
 1060887:                             r7 = _closure0_slot37;
 1060888:                             r22 = undefined;
 1060889:                             r21 = r14;
 1060890:                             r20 = r13;
 1060891:                             r16 = r9;
 1060892:                             r7 = r23[r7](r22, r21, r20, r19, r18, r17, r16);
 1060893:                             _closure1_slot9 = r5;
 1060894:                             r2 = r5;
 1060895:                             _closure1_slot10 = r5;
 1060896: case 392: // try_end2
 1060897:                             r5 = {'value': null, 'done': false};
 1060898:                             r5[0] = r7;
 1060899:                             return r5;
 1060900: case 404: // try_start_3
 1060901:                             r2 = r6;
 1060902:                             _closure1_slot10 = r6;
 1060903: case 411: // try_end3
 1060904:                             r5 = {'value': null, 'done': true};
 1060905:                             r5[0] = r0;
 1060906:                             return r5;
 1060907: case 423: // try_start_4
 1060908:                             r2 = r6;
 1060909:                             _closure1_slot10 = r6;
 1060910:                             throw r0;
 1060911: case 432: // try_end4 // catch_target0 // catch_target1 // catch_target2 // catch_target3 // catch_target4
 1060912:                             CatchBlockStart(arg_register=5);
 1060913:                             r2 = r6;
 1060914:                             _closure1_slot10 = r6;
 1060915:                             throw r5;
 1060916: case 443:
 1060917:                             r5 = 1;
 1060918:                             if(!(r3 !== r5)) { _fun34915_ip = 474; continue _fun34915 }
 1060919: case 450:
 1060920:                             if(!(r3 !== r4)) { _fun34915_ip = 462; continue _fun34915 }
 1060921: case 454:
 1060922:                             r3 = {'value': undefined, 'done': true};
 1060923:                             return r3;
 1060924: case 462:
 1060925:                             r3 = {'value': null, 'done': true};
 1060926:                             r3[0] = r0;
 1060927:                             return r3;
 1060928: case 474:
 1060929:                             throw r0;
 1060930: case 476:
 1060931:                             r0 = 3;
 1060932:                             r2 = r0;
 1060933:                             _closure1_slot10 = r0;
 1060934:                             r21 = 'Generator functions may not be called on executing generators';
 1060935:                             r0 = throwTypeError(r22);
 1060936:                         }
 1060937:                     };
 1060938:                     return r1;
 1060939:                 };
 1060940:                 r1 = this;
 1060941:                 r1 = r3.bind(r0)(r2, r1, r4);
 1060942:                 return r1;
 1060943:             };
 1060944:             var _closure0_slot36 = r10;
 1060945:             r9 = async function(a0, a1, a2, a3, a4, a5) { // Original name: prepareExport, environment: r2
 1060946:                 r0 = undefined;
 1060947:                 r1 = undefined;
 1060948:                 r1 = arguments;
 1060949:                 r4 = r1;
 1060950:                 r3 = makeAsyncIterator;
 1060951:                 r2 = function* (a0, a1, a2, a3, a4, a5) { // Original name: ?anon_2_prepareExport, environment: r1
 1060952:                     r2 = a0;
 1060953:                     var _closure1_slot0 = r2;
 1060954:                     r2 = a1;
 1060955:                     var _closure1_slot1 = r2;
 1060956:                     r2 = a2;
 1060957:                     var _closure1_slot2 = r2;
 1060958:                     r2 = a3;
 1060959:                     var _closure1_slot3 = r2;
 1060960:                     r2 = a4;
 1060961:                     var _closure1_slot4 = r2;
 1060962:                     r2 = a5;
 1060963:                     var _closure1_slot5 = r2;
 1060964:                     r0 = 0;
 1060965:                     var _closure1_slot8 = r0;
 1060966:                     var _closure1_slot9 = r0;
 1060967:                     r1 = function* (a0, a1, a2, a3, a4, a5) { // Original name: ?anon_2_prepareExport, environment: r1
 1060968:                         _fun34916: for(var _fun34916_ip = 0; ; ) switch(_fun34916_ip) {
 1060969: case 0:
 1060970:                             r0 = _closure1_slot9;
 1060971:                             r2 = r0;
 1060972:                             r4 = 2;
 1060973:                             if(!(r0 !== r4)) { _fun34916_ip = 737; continue _fun34916 }
 1060974: case 20:
 1060975:                             r0 = a1;
 1060976:                             r3 = a0;
 1060977:                             r5 = r2;
 1060978:                             r6 = 3;
 1060979:                             if(!(r5 !== r6)) { _fun34916_ip = 704; continue _fun34916 }
 1060980: case 39: // try_start_0
 1060981:                             r2 = r4;
 1060982:                             _closure1_slot9 = r4;
 1060983:                             r5 = _closure1_slot8;
 1060984:                             r7 = 0;
 1060985:                             if(!(r7 !== r5)) { _fun34916_ip = 283; continue _fun34916 }
 1060986: case 59:
 1060987:                             r5 = 1;
 1060988:                             if(!(r3 !== r5)) { _fun34916_ip = 274; continue _fun34916 }
 1060989: case 69:
 1060990:                             if(!(r3 !== r4)) { _fun34916_ip = 255; continue _fun34916 }
 1060991: case 76:
 1060992:                             r5 = _closure1_slot6;
 1060993:                             r8 = _closure1_slot7;
 1060994:                             r8 = _env_r8_slot5;
 1060995:                             r9 = r8.deactivateKeepAwake;
 1060996:                             r8 = 'export';
 1060997:                             r10 = undefined;
 1060998:                             r8 = r9.bind(r10)(r8);
 1060999:                             r9 = _env_r5_slot4;
 1061000:                             r8 = false;
 1061001:                             r8 = r9.bind(r10)(r8);
 1061002:                             r5 = _env_r5_slot10;
 1061003:                             r5 = r5.length;
 1061004:                             if(!(r5 > r7)) { _fun34916_ip = 228; continue _fun34916 }
 1061005: case 129:
 1061006:                             r5 = _closure1_slot6;
 1061007:                             r7 = _closure1_slot7;
 1061008:                             r8 = _env_r7_slot10;
 1061009:                             r9 = r8.Alert;
 1061010:                             r8 = r9.alert;
 1061011:                             r10 = _env_r7_slot28;
 1061012:                             r12 = r10.i18n;
 1061013:                             r11 = r12.t;
 1061014:                             r7 = 'detailsScreen.alerts.keptAsCsv.title';
 1061015:                             r7 = r11.bind(r12)(r7);
 1061016:                             r12 = r10.i18n;
 1061017:                             r11 = r12.t;
~~~

## Function: sqlite

Occurrences: 1

### Occurrence 1: pseudo-source line 1063529

~~~text
 1063521:                     };
 1063522:                     return r1;
 1063523:                 };
 1063524:                 r1 = this;
 1063525:                 r1 = r3.bind(r0)(r2, r1, r4);
 1063526:                 return r1;
 1063527:             };
 1063528:             var _closure0_slot40 = r6;
 1063529:             r1 = async function(a0, a1, a2, a3) { // Original name: sqlite, environment: r2
 1063530:                 r0 = undefined;
 1063531:                 r2 = undefined;
 1063532:                 r2 = arguments;
 1063533:                 r4 = r2;
 1063534:                 r3 = makeAsyncIterator;
 1063535:                 r2 = function* (a0, a1, a2, a3) { // Original name: ?anon_2_sqlite, environment: r2
 1063536:                     r2 = a0;
 1063537:                     var _closure1_slot0 = r2;
 1063538:                     r2 = a1;
 1063539:                     var _closure1_slot1 = r2;
 1063540:                     r2 = a2;
 1063541:                     var _closure1_slot2 = r2;
 1063542:                     r2 = a3;
 1063543:                     var _closure1_slot3 = r2;
 1063544:                     r0 = 0;
 1063545:                     var _closure1_slot8 = r0;
 1063546:                     var _closure1_slot9 = r0;
 1063547:                     var _closure1_slot7 = r0;
 1063548:                     r1 = function* (a0, a1, a2, a3) { // Original name: ?anon_2_sqlite, environment: r1
 1063549:                         _fun34920: for(var _fun34920_ip = 0; ; ) switch(_fun34920_ip) {
 1063550: case 0:
 1063551:                             r0 = _closure1_slot9;
 1063552:                             r2 = r0;
 1063553:                             r4 = 2;
 1063554:                             if(!(r0 !== r4)) { _fun34920_ip = 1687; continue _fun34920 }
 1063555: case 20:
 1063556:                             r0 = a1;
 1063557:                             r3 = a0;
 1063558:                             r29 = r2;
 1063559:                             r7 = 3;
 1063560:                             r5 = 1;
 1063561:                             r28 = 0;
 1063562:                             r26 = undefined;
 1063563:                             r25 = 'PRAGMA mmap_size=268435456;';
 1063564:                             r24 = 4;
 1063565:                             r23 = global;
 1063566:                             r22 = 'failed sqlite';
 1063567:                             r21 = 'detailsScreen.alerts.failedToExport.title';
 1063568:                             r20 = 'detailsScreen.alerts.failedToExport.message';
 1063569:                             r19 = 5;
 1063570:                             r18 = 'CREATE TABLE IF NOT EXISTS StudyMetadata (title TEXT, description TEXT, asked TEXT, optional BOOLEAN, value TEXT);';
 1063571:                             r17 = '/';
 1063572:                             r16 = 'utf8';
 1063573:                             r15 = 6;
 1063574:                             r14 = 7;
 1063575:                             r13 = ', ';
 1063576:                             r12 = ';';
 1063577:                             r11 = 'INSERT INTO Tags VALUES ';
 1063578:                             r10 = 'CREATE TABLE IF NOT EXISTS Tags (tag TEXT);';
 1063579:                             r9 = null;
 1063580:                             r8 = 'INSERT INTO StudyMetadata VALUES ';
 1063581:                             if(!(r29 !== r7)) { _fun34920_ip = 1657; continue _fun34920 }
 1063582: case 113: // try_start_0
 1063583:                             r2 = r4;
 1063584:                             _closure1_slot9 = r4;
 1063585:                             r29 = _closure1_slot8;
 1063586:                             if(!(r28 !== r29)) { _fun34920_ip = 1348; continue _fun34920 }
 1063587: case 131:
 1063588:                             if(!(r5 !== r29)) { _fun34920_ip = 1317; continue _fun34920 }
 1063589: case 138:
 1063590:                             if(!(r4 !== r29)) { _fun34920_ip = 1158; continue _fun34920 }
 1063591: case 145:
 1063592:                             if(!(r7 !== r29)) { _fun34920_ip = 1063; continue _fun34920 }
 1063593: case 152:
 1063594:                             if(!(r24 !== r29)) { _fun34920_ip = 568; continue _fun34920 }
 1063595: case 159:
 1063596:                             if(!(r19 !== r29)) { _fun34920_ip = 470; continue _fun34920 }
 1063597: case 166:
 1063598:                             if(!(r15 !== r29)) { _fun34920_ip = 277; continue _fun34920 }
 1063599: case 170:
 1063600:                             if(!(r3 !== r5)) { _fun34920_ip = 268; continue _fun34920 }
 1063601: case 174:
 1063602:                             if(!(r3 !== r4)) { _fun34920_ip = 227; continue _fun34920 }
 1063603: case 178:
 1063604:                             _closure1_slot7 = r28;
 1063605:                             r29 = _closure1_slot4;
 1063606:                             r30 = _env_r29_slot4;
 1063607:                             r29 = r30.close;
 1063608:                             r29 = r29.bind(r30)();
 1063609:                             r29 = _closure1_slot4;
 1063610:                             r30 = _env_r29_slot1;
 1063611:                             r2 = r7;
 1063612:                             _closure1_slot9 = r7;
 1063613: case 215: // try_end0
 1063614:                             r29 = {'value': null, 'done': true};
 1063615:                             r29[0] = r30;
 1063616:                             return r29;
 1063617: case 227: // try_start_1
 1063618:                             _closure1_slot7 = r28;
 1063619:                             r29 = _closure1_slot4;
 1063620:                             r30 = _env_r29_slot4;
 1063621:                             r29 = r30.close;
 1063622:                             r29 = r29.bind(r30)();
 1063623:                             r2 = r7;
 1063624:                             _closure1_slot9 = r7;
 1063625: case 256: // try_end1
 1063626:                             r29 = {'value': null, 'done': true};
 1063627:                             r29[0] = r0;
 1063628:                             return r29;
 1063629: case 268: // try_start_2
 1063630:                             r2 = r7;
 1063631:                             _closure1_slot9 = r7;
 1063632:                             throw r0;
 1063633: case 277:
 1063634:                             if(!(r3 !== r5)) { _fun34920_ip = 461; continue _fun34920 }
 1063635: case 284:
 1063636:                             if(!(r3 !== r4)) { _fun34920_ip = 420; continue _fun34920 }
 1063637: case 291:
 1063638:                             r29 = _closure1_slot4;
 1063639:                             r32 = _closure1_slot5;
 1063640:                             _env_r29_slot14 = r0;
 1063641:                             r33 = r23.JSON;
 1063642:                             r31 = r33.parse;
 1063643:                             r30 = _env_r29_slot14;
 1063644:                             r30 = r31.bind(r33)(r30);
 1063645:                             _env_r29_slot15 = r30;
 1063646:                             r33 = _env_r29_slot15;
 1063647:                             r31 = r33.map;
 1063648:                             r30 = function(a0) {
 1063649:                                 _fun37765: for(var _fun37765_ip = 0; ; ) switch(_fun37765_ip) {
 1063650: case 0:
 1063651:                                     r2 = a0;
 1063652:                                     r6 = r2.title;
 1063653:                                     r0 = null;
 1063654:                                     r1 = r6 == r0;
 1063655:                                     r10 = 'NULL';
 1063656:                                     r9 = r10;
 1063657:                                     if(r1) { _fun37765_ip = 105; continue _fun37765 }
 1063658: case 24:
 1063659:                                     r3 = global;
 1063660:                                     r5 = r3.Array;
 1063661:                                     r4 = r5.isArray;
 1063662:                                     r4 = r4.bind(r5)(r6);
 1063663:                                     if(r4) { _fun37765_ip = 68; continue _fun37765 }
 1063664: case 45:
 1063665:                                     r4 = r3.HermesInternal;
 1063666:                                     r5 = r4.concat;
 1063667:                                     r4 = '"';
 1063668:                                     r9 = r5.bind(r4)(r6, r4);
 1063669:                                     _fun37765_ip = 105; continue _fun37765;
 1063670: case 68:
 1063671:                                     r5 = r3.JSON;
 1063672:                                     r4 = r5.stringify;
 1063673:                                     r5 = r4.bind(r5)(r6);
 1063674:                                     r3 = r3.HermesInternal;
 1063675:                                     r4 = r3.concat;
 1063676:                                     r3 = '"';
 1063677:                                     r9 = r4.bind(r3)(r5, r3);
 1063678: case 105:
 1063679:                                     r6 = r2.description;
 1063680:                                     r1 = r6 == r0;
 1063681:                                     r8 = r10;
 1063682:                                     if(r1) { _fun37765_ip = 201; continue _fun37765 }
 1063683: case 120:
 1063684:                                     r3 = global;
 1063685:                                     r5 = r3.Array;
 1063686:                                     r4 = r5.isArray;
 1063687:                                     r4 = r4.bind(r5)(r6);
 1063688:                                     if(r4) { _fun37765_ip = 164; continue _fun37765 }
 1063689: case 141:
 1063690:                                     r4 = r3.HermesInternal;
 1063691:                                     r5 = r4.concat;
 1063692:                                     r4 = '"';
 1063693:                                     r8 = r5.bind(r4)(r6, r4);
 1063694:                                     _fun37765_ip = 201; continue _fun37765;
 1063695: case 164:
 1063696:                                     r5 = r3.JSON;
 1063697:                                     r4 = r5.stringify;
 1063698:                                     r5 = r4.bind(r5)(r6);
 1063699:                                     r3 = r3.HermesInternal;
 1063700:                                     r4 = r3.concat;
 1063701:                                     r3 = '"';
 1063702:                                     r8 = r4.bind(r3)(r5, r3);
 1063703: case 201:
 1063704:                                     r6 = r2.asked;
 1063705:                                     r1 = r6 == r0;
 1063706:                                     r7 = r10;
 1063707:                                     if(r1) { _fun37765_ip = 298; continue _fun37765 }
 1063708: case 217:
 1063709:                                     r3 = global;
 1063710:                                     r5 = r3.Array;
 1063711:                                     r4 = r5.isArray;
 1063712:                                     r4 = r4.bind(r5)(r6);
 1063713:                                     if(r4) { _fun37765_ip = 261; continue _fun37765 }
 1063714: case 238:
 1063715:                                     r4 = r3.HermesInternal;
 1063716:                                     r5 = r4.concat;
 1063717:                                     r4 = '"';
 1063718:                                     r7 = r5.bind(r4)(r6, r4);
 1063719:                                     _fun37765_ip = 298; continue _fun37765;
 1063720: case 261:
 1063721:                                     r5 = r3.JSON;
 1063722:                                     r4 = r5.stringify;
 1063723:                                     r5 = r4.bind(r5)(r6);
 1063724:                                     r3 = r3.HermesInternal;
 1063725:                                     r4 = r3.concat;
 1063726:                                     r3 = '"';
 1063727:                                     r7 = r4.bind(r3)(r5, r3);
 1063728: case 298:
 1063729:                                     r6 = r2.optional;
 1063730:                                     r5 = r2.value;
 1063731:                                     r0 = r5 == r0;
 1063732:                                     if(r0) { _fun37765_ip = 397; continue _fun37765 }
 1063733: case 316:
 1063734:                                     r2 = global;
 1063735:                                     r4 = r2.Array;
 1063736:                                     r3 = r4.isArray;
 1063737:                                     r3 = r3.bind(r4)(r5);
 1063738:                                     if(r3) { _fun37765_ip = 360; continue _fun37765 }
 1063739: case 337:
 1063740:                                     r3 = r2.HermesInternal;
 1063741:                                     r4 = r3.concat;
 1063742:                                     r3 = '"';
 1063743:                                     r10 = r4.bind(r3)(r5, r3);
 1063744:                                     _fun37765_ip = 397; continue _fun37765;
 1063745: case 360:
 1063746:                                     r4 = r2.JSON;
 1063747:                                     r3 = r4.stringify;
 1063748:                                     r4 = r3.bind(r4)(r5);
 1063749:                                     r2 = r2.HermesInternal;
 1063750:                                     r3 = r2.concat;
 1063751:                                     r2 = '"';
 1063752:                                     r10 = r3.bind(r2)(r4, r2);
 1063753: case 397:
 1063754:                                     r2 = global;
 1063755:                                     r2 = r2.HermesInternal;
 1063756:                                     r5 = r2.concat;
 1063757:                                     r11 = ')';
 1063758:                                     r3 = ', ';
 1063759:                                     r21 = '(';
 1063760:                                     r20 = r9;
 1063761:                                     r19 = r3;
 1063762:                                     r18 = r8;
 1063763:                                     r17 = r3;
 1063764:                                     r16 = r7;
 1063765:                                     r15 = r3;
 1063766:                                     r14 = r6;
 1063767:                                     r13 = r3;
 1063768:                                     r12 = r10;
 1063769:                                     r2 = r22[r5](r21, r20, r19, r18, r17, r16, r15, r14, r13, r12, r11);
 1063770:                                     return r2;
 1063771:                                 }
 1063772:                             };
 1063773:                             r31 = r31.bind(r33)(r30);
 1063774:                             r30 = r31.join;
 1063775:                             r31 = r30.bind(r31)(r13);
 1063776:                             r30 = r23.HermesInternal;
 1063777:                             r30 = r30.concat;
 1063778:                             r30 = r30.bind(r8)(r31, r12);
 1063779:                             _env_r29_slot16 = r30;
 1063780:                             r31 = _env_r29_slot10;
 1063781:                             r30 = r31.push;
 1063782:                             r34 = _env_r32_slot43;
 1063783:                             r33 = _env_r29_slot4;
 1063784:                             r32 = _env_r29_slot16;
 1063785:                             r29 = new Array(0);
 1063786:                             r29 = r34.bind(r28)(r33, r32, r29);
 1063787:                             r29 = r30.bind(r31)(r29);
 1063788:                             _fun34920_ip = 838; continue _fun34920;
 1063789: case 420:
 1063790:                             _closure1_slot7 = r28;
 1063791:                             r29 = _closure1_slot4;
 1063792:                             r30 = _env_r29_slot4;
 1063793:                             r29 = r30.close;
 1063794:                             r29 = r29.bind(r30)();
 1063795:                             r2 = r7;
 1063796:                             _closure1_slot9 = r7;
 1063797: case 449: // try_end2
 1063798:                             r29 = {'value': null, 'done': true};
 1063799:                             r29[0] = r0;
 1063800:                             return r29;
 1063801: case 461: // try_start_3
 1063802:                             r2 = r7;
 1063803:                             _closure1_slot9 = r7;
 1063804:                             throw r0;
 1063805: case 470:
 1063806:                             if(!(r3 !== r5)) { _fun34920_ip = 559; continue _fun34920 }
 1063807: case 474:
 1063808:                             if(!(r3 !== r4)) { _fun34920_ip = 518; continue _fun34920 }
 1063809: case 478:
 1063810:                             r29 = _closure1_slot4;
 1063811:                             r30 = _env_r29_slot9;
 1063812:                             r30 = r30 + 1;
 1063813:                             _env_r29_slot9 = r30;
 1063814:                             r30 = _env_r29_slot9;
 1063815:                             r29 = _env_r29_slot6;
 1063816:                             r29 = r29.length;
 1063817:                             if(!(!(r30 < r29))) { _fun34920_ip = 978; continue _fun34920 }
 1063818: case 513:
 1063819:                             _fun34920_ip = 669; continue _fun34920;
 1063820: case 518:
 1063821:                             _closure1_slot7 = r28;
 1063822:                             r29 = _closure1_slot4;
 1063823:                             r30 = _env_r29_slot4;
 1063824:                             r29 = r30.close;
 1063825:                             r29 = r29.bind(r30)();
 1063826:                             r2 = r7;
 1063827:                             _closure1_slot9 = r7;
 1063828: case 547: // try_end3
 1063829:                             r29 = {'value': null, 'done': true};
 1063830:                             r29[0] = r0;
 1063831:                             return r29;
 1063832: case 559: // try_start_4
 1063833:                             r2 = r7;
 1063834:                             _closure1_slot9 = r7;
 1063835:                             throw r0;
 1063836: case 568:
 1063837:                             if(!(r3 !== r5)) { _fun34920_ip = 1054; continue _fun34920 }
 1063838: case 575:
 1063839:                             if(!(r3 !== r4)) { _fun34920_ip = 1013; continue _fun34920 }
 1063840: case 582:
 1063841:                             r29 = _closure1_slot4;
 1063842:                             _env_r29_slot5 = r0;
 1063843:                             r32 = _env_r29_slot5;
 1063844:                             r31 = r32.filter;
 1063845:                             r30 = function(a0) {
 1063846:                                 r2 = a0;
 1063847:                                 r1 = r2.endsWith;
 1063848:                                 r0 = '.csv';
 1063849:                                 r0 = r1.bind(r2)(r0);
 1063850:                                 return r0;
 1063851:                             };
 1063852:                             r30 = r31.bind(r32)(r30);
 1063853:                             _env_r29_slot6 = r30;
 1063854:                             r32 = _env_r29_slot5;
 1063855:                             r31 = r32.find;
 1063856:                             r30 = function(a0) {
 1063857:                                 r2 = 'StudyMetadata.json';
 1063858:                                 r1 = a0;
 1063859:                                 r0 = r1 === r2;
 1063860:                                 return r0;
 1063861:                             };
 1063862:                             r30 = r31.bind(r32)(r30);
 1063863:                             _env_r29_slot7 = r30;
 1063864:                             r30 = async function() { // Original name: _loop, environment: r29
 1063865:                                 r0 = undefined;
 1063866:                                 r2 = undefined;
 1063867:                                 r2 = arguments;
 1063868:                                 r4 = r2;
 1063869:                                 r3 = makeAsyncIterator;
 1063870:                                 r2 = function* () { // Original name: ?anon_2__loop, environment: r2
 1063871:                                     r0 = 0;
 1063872:                                     var _closure0_slot1 = r0;
 1063873:                                     var _closure0_slot2 = r0;
 1063874:                                     r1 = function* () { // Original name: ?anon_2__loop, environment: r1
 1063875:                                         _fun39580: for(var _fun39580_ip = 0; ; ) switch(_fun39580_ip) {
 1063876: case 0:
 1063877:                                             r0 = _closure0_slot2;
 1063878:                                             r2 = r0;
 1063879:                                             r4 = 2;
 1063880:                                             if(!(r0 !== r4)) { _fun39580_ip = 367; continue _fun39580 }
 1063881: case 20:
 1063882:                                             r0 = arguments[1];
 1063883:                                             r3 = arguments[0];
 1063884:                                             r5 = r2;
 1063885:                                             r6 = 3;
 1063886:                                             if(!(r5 !== r6)) { _fun39580_ip = 334; continue _fun39580 }
 1063887: case 39: // try_start_0
 1063888:                                             r2 = r4;
 1063889:                                             _closure0_slot2 = r4;
 1063890:                                             r5 = _closure0_slot1;
 1063891:                                             r13 = 0;
 1063892:                                             if(!(r13 !== r5)) { _fun39580_ip = 149; continue _fun39580 }
 1063893: case 56:
 1063894:                                             r9 = 1;
 1063895:                                             if(!(r3 !== r9)) { _fun39580_ip = 140; continue _fun39580 }
 1063896: case 63:
 1063897:                                             if(!(r3 !== r4)) { _fun39580_ip = 121; continue _fun39580 }
 1063898: case 67:
 1063899:                                             r7 = _closure0_slot0;
 1063900:                                             r8 = _env_r7_slot3;
 1063901:                                             if(!r8) { _fun39580_ip = 106; continue _fun39580 }
 1063902: case 78:
 1063903:                                             r5 = _env_r7_slot9;
 1063904:                                             r7 = _env_r7_slot6;
 1063905:                                             r7 = r7.length;
 1063906:                                             r5 = r5 + r9;
 1063907:                                             r7 = r5 / r7;
 1063908:                                             r5 = undefined;
 1063909:                                             r5 = r8.bind(r5)(r7);
 1063910: case 106:
 1063911:                                             r2 = r6;
 1063912:                                             _closure0_slot2 = r6;
 1063913: case 113: // try_end0
 1063914:                                             r5 = {'value': undefined, 'done': true};
 1063915:                                             return r5;
 1063916: case 121: // try_start_1
 1063917:                                             r2 = r6;
 1063918:                                             _closure0_slot2 = r6;
 1063919: case 128: // try_end1
 1063920:                                             r5 = {'value': null, 'done': true};
 1063921:                                             r5[0] = r0;
 1063922:                                             return r5;
 1063923: case 140: // try_start_2
 1063924:                                             r2 = r6;
 1063925:                                             _closure0_slot2 = r6;
 1063926:                                             throw r0;
 1063927: case 149:
 1063928:                                             r5 = 1;
 1063929:                                             if(!(r3 !== r5)) { _fun39580_ip = 314; continue _fun39580 }
 1063930: case 159:
 1063931:                                             if(!(r3 !== r4)) { _fun39580_ip = 295; continue _fun39580 }
 1063932: case 166:
 1063933:                                             var _closure0_slot0 = r8;
 1063934:                                             NewInnerEnvironmentToken(dest_register=7, parent_register=8, number_of_slots=3);
 1063935:                                             r11 = undefined;
 1063936:                                             _env_r7_slot0 = r11;
 1063937:                                             _env_r7_slot1 = r11;
 1063938:                                             _env_r7_slot2 = r11;
 1063939:                                             r10 = _env_r8_slot6;
 1063940:                                             r9 = _env_r8_slot9;
 1063941:                                             r9 = r10[r9];
 1063942:                                             r12 = r9.substring;
 1063943:                                             r14 = r9.length;
 1063944:                                             r10 = 4;
 1063945:                                             r10 = r14 - r10;
 1063946:                                             r10 = r12.bind(r9)(r13, r10);
 1063947:                                             _env_r7_slot0 = r10;
 1063948:                                             r10 = _env_r10_slot40;
 1063949:                                             r12 = _env_r8_slot0;
 1063950:                                             r8 = '/';
 1063951:                                             r8 = r12 + r8;
 1063952:                                             r9 = r8 + r9;
 1063953:                                             r8 = false;
 1063954:                                             r7 = async function(a0) { // Environment: r7
 1063955:                                                 r0 = undefined;
 1063956:                                                 r1 = undefined;
 1063957:                                                 r1 = arguments;
 1063958:                                                 r4 = r1;
 1063959:                                                 r3 = makeAsyncIterator;
 1063960:                                                 r2 = function* (a0) { // Original name: ?anon_0_, environment: r1
 1063961:                                                     r2 = a0;
 1063962:                                                     var _closure0_slot0 = r2;
 1063963:                                                     r0 = 0;
 1063964:                                                     var _closure0_slot3 = r0;
 1063965:                                                     var _closure0_slot2 = r0;
 1063966:                                                     r1 = function* (a0) { // Original name: ?anon_0_, environment: r1
 1063967:                                                         _fun39998: for(var _fun39998_ip = 0; ; ) switch(_fun39998_ip) {
 1063968: case 0:
 1063969:                                                             r0 = _closure0_slot2;
 1063970:                                                             r2 = r0;
 1063971:                                                             r4 = 2;
 1063972:                                                             if(!(r0 !== r4)) { _fun39998_ip = 682; continue _fun39998 }
 1063973: case 20:
 1063974:                                                             r0 = arguments[1];
 1063975:                                                             r3 = a0;
 1063976:                                                             r5 = r2;
 1063977:                                                             r6 = 3;
 1063978:                                                             if(!(r5 !== r6)) { _fun39998_ip = 649; continue _fun39998 }
 1063979: case 39: // try_start_0
 1063980:                                                             r2 = r4;
 1063981:                                                             _closure0_slot2 = r4;
 1063982:                                                             r5 = _closure0_slot3;
 1063983:                                                             r17 = 0;
 1063984:                                                             if(!(r17 !== r5)) { _fun39998_ip = 98; continue _fun39998 }
 1063985: case 56:
 1063986:                                                             r5 = 1;
 1063987:                                                             if(!(r3 !== r5)) { _fun39998_ip = 89; continue _fun39998 }
 1063988: case 63:
 1063989:                                                             if(!(r3 === r4)) { _fun39998_ip = 361; continue _fun39998 }
 1063990: case 70:
 1063991:                                                             r2 = r6;
 1063992:                                                             _closure0_slot2 = r6;
 1063993: case 77: // try_end0
 1063994:                                                             r5 = {'value': null, 'done': true};
 1063995:                                                             r5[0] = r0;
 1063996:                                                             return r5;
 1063997: case 89: // try_start_1
 1063998:                                                             r2 = r6;
 1063999:                                                             _closure0_slot2 = r6;
 1064000:                                                             throw r0;
 1064001: case 98:
 1064002:                                                             r16 = _closure0_slot0;
 1064003:                                                             r9 = new Array(0);
 1064004:                                                             r5 = _env_r7_slot2;
 1064005:                                                             r10 = null;
 1064006:                                                             if(!(r5 == r10)) { _fun39998_ip = 352; continue _fun39998 }
 1064007: case 122:
 1064008:                                                             r8 = r16[r0];
 1064009:                                                             r5 = r8.split;
 1064010:                                                             r12 = ',';
 1064011:                                                             r8 = r5.bind(r8)(r12);
 1064012:                                                             r11 = r16[r1];
 1064013:                                                             r5 = r11.split;
 1064014:                                                             r5 = r5.bind(r11)(r12);
 1064015:                                                             var _closure0_slot1 = r5;
 1064016:                                                             if(!(r5 == r10)) { _fun39998_ip = 166; continue _fun39998 }
 1064017: case 162:
 1064018:                                                             _closure0_slot1 = r8;
 1064019: case 166:
 1064020:                                                             r10 = _closure0_slot1;
 1064021:                                                             var _closure1_slot0 = r10;
 1064022:                                                             r18 = _env_r7_slot0;
 1064023:                                                             r10 = r8.map;
 1064024:                                                             r5 = function(a0, a1) { // Environment: r5
 1064025:                                                                 _fun40028: for(var _fun40028_ip = 0; ; ) switch(_fun40028_ip) {
 1064026: case 0:
 1064027:                                                                     r4 = a0;
 1064028:                                                                     r3 = r4.replace;
 1064029:                                                                     r2 = '_';
 1064030:                                                                     r1 = / /g;
 1064031:                                                                     r5 = r3.bind(r4)(r1, r2);
 1064032:                                                                     r2 = _closure1_slot0;
 1064033:                                                                     r1 = a1;
 1064034:                                                                     r3 = r2[r1];
 1064035:                                                                     r1 = global;
 1064036:                                                                     r2 = r1.isNaN;
 1064037:                                                                     r0 = undefined;
 1064038:                                                                     r2 = r2.bind(r0)(r3);
 1064039:                                                                     if(r2) { _fun40028_ip = 125; continue _fun40028 }
 1064040: case 64:
 1064041:                                                                     r4 = r3.includes;
 1064042:                                                                     r2 = '.';
 1064043:                                                                     r2 = r4.bind(r3)(r2);
 1064044:                                                                     if(r2) { _fun40028_ip = 119; continue _fun40028 }
 1064045: case 81:
 1064046:                                                                     r4 = r3.includes;
 1064047:                                                                     r2 = 'e';
 1064048:                                                                     r2 = r4.bind(r3)(r2);
 1064049:                                                                     if(r2) { _fun40028_ip = 119; continue _fun40028 }
 1064050: case 98:
 1064051:                                                                     r4 = r3.includes;
 1064052:                                                                     r2 = 'E';
 1064053:                                                                     r2 = r4.bind(r3)(r2);
 1064054:                                                                     r4 = 'INTEGER';
 1064055:                                                                     if(!r2) { _fun40028_ip = 167; continue _fun40028 }
 1064056: case 119:
 1064057:                                                                     r4 = 'REAL';
 1064058:                                                                     _fun40028_ip = 167; continue _fun40028;
 1064059: case 125:
 1064060:                                                                     r2 = r3.toLowerCase;
 1064061:                                                                     r6 = r2.bind(r3)();
 1064062:                                                                     r2 = 'true';
 1064063:                                                                     if(!(r6 !== r2)) { _fun40028_ip = 163; continue _fun40028 }
 1064064: case 142:
 1064065:                                                                     r2 = r3.toLowerCase;
 1064066:                                                                     r3 = r2.bind(r3)();
 1064067:                                                                     r4 = 'TEXT';
 1064068:                                                                     r2 = 'false';
 1064069:                                                                     if(!(r3 === r2)) { _fun40028_ip = 167; continue _fun40028 }
 1064070: case 163:
 1064071:                                                                     r4 = 'BOOLEAN';
 1064072: case 167:
 1064073:                                                                     r1 = r1.HermesInternal;
 1064074:                                                                     r3 = r1.concat;
 1064075:                                                                     r2 = ' ';
 1064076:                                                                     r1 = '';
 1064077:                                                                     r1 = r3.bind(r1)(r5, r2, r4);
 1064078:                                                                     return r1;
 1064079:                                                                 }
 1064080:                                                             };
 1064081:                                                             r10 = r10.bind(r8)(r5);
 1064082:                                                             r5 = r10.join;
 1064083:                                                             r12 = ', ';
 1064084:                                                             r25 = r5.bind(r10)(r12);
 1064085:                                                             r5 = global;
 1064086:                                                             r10 = r5.HermesInternal;
 1064087:                                                             r14 = r10.concat;
 1064088:                                                             r24 = ');';
 1064089:                                                             r26 = '" (';
 1064090:                                                             r28 = 'CREATE TABLE IF NOT EXISTS "';
 1064091:                                                             r27 = r18;
 1064092:                                                             r10 = r29[r14](r28, r27, r26, r25, r24);
 1064093:                                                             r8 = r8.length;
 1064094:                                                             _env_r7_slot1 = r8;
 1064095:                                                             r13 = r5.Array;
 1064096:                                                             r11 = _env_r7_slot1;
 1064097:                                                             r8 = undefined;
 1064098:                                                             r13 = r13.bind(r8)(r11);
 1064099:                                                             r11 = r13.fill;
 1064100:                                                             r8 = '?';
 1064101:                                                             r11 = r11.bind(r13)(r8);
 1064102:                                                             r8 = r11.join;
 1064103:                                                             r12 = r8.bind(r11)(r12);
 1064104:                                                             r5 = r5.HermesInternal;
 1064105:                                                             r11 = r5.concat;
 1064106:                                                             r8 = ')';
 1064107:                                                             r5 = '(';
 1064108:                                                             r5 = r11.bind(r5)(r12, r8);
 1064109:                                                             _env_r7_slot2 = r5;
 1064110:                                                             r8 = r9.push;
 1064111:                                                             r5 = new Array(1);
 1064112:                                                             r5[0] = r10;
 1064113:                                                             r5 = r8.bind(r9)(r5);
 1064114:                                                             r5 = r16.shift;
 1064115:                                                             r5 = r5.bind(r16)();
 1064116: case 352:
 1064117:                                                             r5 = r16.length;
 1064118:                                                             if(!(!(r5 > r17))) { _fun39998_ip = 376; continue _fun39998 }
 1064119: case 361:
 1064120:                                                             r2 = r6;
 1064121:                                                             _closure0_slot2 = r6;
 1064122: case 368: // try_end1
 1064123:                                                             r5 = {'value': undefined, 'done': true};
 1064124:                                                             return r5;
 1064125: case 376: // try_start_2
 1064126:                                                             r11 = _env_r7_slot0;
 1064127:                                                             r5 = global;
 1064128:                                                             r5 = r5.HermesInternal;
 1064129:                                                             r10 = r5.concat;
 1064130:                                                             r8 = '" VALUES ';
 1064131:                                                             r5 = 'INSERT INTO "';
 1064132:                                                             r12 = r10.bind(r5)(r11, r8);
 1064133:                                                             r11 = new Array(0);
 1064134:                                                             r5 = r16.length;
 1064135:                                                             r8 = r17 < r5;
 1064136:                                                             r5 = 1;
 1064137:                                                             r15 = '';
 1064138:                                                             r14 = ',';
 1064139:                                                             r13 = 0;
 1064140:                                                             r10 = r12;
 1064141:                                                             if(!r8) { _fun39998_ip = 566; continue _fun39998 }
 1064142: case 442:
 1064143:                                                             r18 = r16[r13];
 1064144:                                                             r8 = r18.split;
 1064145:                                                             r22 = r8.bind(r18)(r14);
 1064146:                                                             r21 = r22.length;
 1064147:                                                             r18 = _env_r7_slot1;
 1064148:                                                             r8 = r13;
 1064149:                                                             r20 = r12;
 1064150:                                                             r19 = r20;
 1064151:                                                             if(!(r21 === r18)) { _fun39998_ip = 547; continue _fun39998 }
 1064152: case 478:
 1064153:                                                             r21 = r14;
 1064154:                                                             if(!(r8 === r17)) { _fun39998_ip = 488; continue _fun39998 }
 1064155: case 485:
 1064156:                                                             r21 = r15;
 1064157: case 488:
 1064158:                                                             r18 = _env_r7_slot2;
 1064159:                                                             r18 = r21 + r18;
 1064160:                                                             r21 = r20 + r18;
 1064161:                                                             r18 = r22.length;
 1064162:                                                             r18 = r17 < r18;
 1064163:                                                             r20 = 0;
 1064164:                                                             r19 = r21;
 1064165:                                                             if(!r18) { _fun39998_ip = 547; continue _fun39998 }
 1064166: case 517:
 1064167:                                                             r23 = r11.push;
 1064168:                                                             r18 = r22[r20];
 1064169:                                                             r18 = r23.bind(r11)(r18);
 1064170:                                                             r20 = r20 + r5;
 1064171:                                                             r18 = r22.length;
 1064172:                                                             r19 = r21;
 1064173:                                                             if(r20 < r18) { _fun39998_ip = 517; continue _fun39998 }
 1064174: case 547:
 1064175:                                                             r13 = r8 + r5;
 1064176:                                                             r8 = r16.length;
 1064177:                                                             r12 = r19;
 1064178:                                                             r10 = r12;
 1064179:                                                             if(r13 < r8) { _fun39998_ip = 442; continue _fun39998 }
 1064180: case 566:
 1064181:                                                             r8 = ';';
 1064182:                                                             r12 = r10 + r8;
 1064183:                                                             r10 = r9.push;
 1064184:                                                             r8 = new Array(2);
 1064185:                                                             r8[0] = r12;
 1064186:                                                             r8[1] = r11;
 1064187:                                                             r8 = r10.bind(r9)(r8);
 1064188:                                                             r8 = _env_r7_slot4;
 1064189:                                                             r7 = r8.executeBatch;
 1064190:                                                             r7 = r7.bind(r8)(r9);
 1064191:                                                             _closure0_slot3 = r5;
 1064192:                                                             r2 = r5;
 1064193:                                                             _closure0_slot2 = r5;
 1064194: case 626: // try_end2
 1064195:                                                             r5 = {'value': null, 'done': false};
 1064196:                                                             r5[0] = r7;
 1064197:                                                             return r5;
 1064198: case 638: // catch_target0 // catch_target1 // catch_target2
 1064199:                                                             CatchBlockStart(arg_register=5);
 1064200:                                                             r2 = r6;
 1064201:                                                             _closure0_slot2 = r6;
 1064202:                                                             throw r5;
 1064203: case 649:
 1064204:                                                             r5 = 1;
 1064205:                                                             if(!(r3 !== r5)) { _fun39998_ip = 680; continue _fun39998 }
 1064206: case 656:
 1064207:                                                             if(!(r3 !== r4)) { _fun39998_ip = 668; continue _fun39998 }
 1064208: case 660:
 1064209:                                                             r3 = {'value': undefined, 'done': true};
 1064210:                                                             return r3;
 1064211: case 668:
 1064212:                                                             r3 = {'value': null, 'done': true};
 1064213:                                                             r3[0] = r0;
 1064214:                                                             return r3;
 1064215: case 680:
 1064216:                                                             throw r0;
 1064217: case 682:
 1064218:                                                             r0 = 3;
 1064219:                                                             r2 = r0;
 1064220:                                                             _closure0_slot2 = r0;
 1064221:                                                             r27 = 'Generator functions may not be called on executing generators';
 1064222:                                                             r0 = throwTypeError(r28);
 1064223:                                                         }
 1064224:                                                     };
 1064225:                                                     return r1;
 1064226:                                                 };
 1064227:                                                 r1 = this;
 1064228:                                                 r1 = r3.bind(r0)(r2, r1, r4);
 1064229:                                                 return r1;
 1064230:                                             };
 1064231:                                             r7 = r10.bind(r11)(r9, r8, r7);
 1064232:                                             _closure0_slot1 = r5;
 1064233:                                             r2 = r5;
 1064234:                                             _closure0_slot2 = r5;
 1064235: case 283: // try_end2
 1064236:                                             r5 = {'value': null, 'done': false};
 1064237:                                             r5[0] = r7;
 1064238:                                             return r5;
 1064239: case 295: // try_start_3
 1064240:                                             r2 = r6;
 1064241:                                             _closure0_slot2 = r6;
 1064242: case 302: // try_end3
 1064243:                                             r5 = {'value': null, 'done': true};
 1064244:                                             r5[0] = r0;
 1064245:                                             return r5;
 1064246: case 314: // try_start_4
 1064247:                                             r2 = r6;
 1064248:                                             _closure0_slot2 = r6;
 1064249:                                             throw r0;
 1064250: case 323: // try_end4 // catch_target0 // catch_target1 // catch_target2 // catch_target3 // catch_target4
 1064251:                                             CatchBlockStart(arg_register=5);
 1064252:                                             r2 = r6;
 1064253:                                             _closure0_slot2 = r6;
 1064254:                                             throw r5;
 1064255: case 334:
 1064256:                                             r5 = 1;
 1064257:                                             if(!(r3 !== r5)) { _fun39580_ip = 365; continue _fun39580 }
 1064258: case 341:
 1064259:                                             if(!(r3 !== r4)) { _fun39580_ip = 353; continue _fun39580 }
 1064260: case 345:
 1064261:                                             r3 = {'value': undefined, 'done': true};
 1064262:                                             return r3;
 1064263: case 353:
 1064264:                                             r3 = {'value': null, 'done': true};
 1064265:                                             r3[0] = r0;
 1064266:                                             return r3;
 1064267: case 365:
 1064268:                                             throw r0;
 1064269: case 367:
 1064270:                                             r0 = 3;
 1064271:                                             r2 = r0;
 1064272:                                             _closure0_slot2 = r0;
 1064273:                                             r17 = 'Generator functions may not be called on executing generators';
 1064274:                                             r0 = throwTypeError(r18);
 1064275:                                         }
 1064276:                                     };
 1064277:                                     return r1;
 1064278:                                 };
 1064279:                                 r1 = this;
 1064280:                                 r2 = r3.bind(r0)(r2, r1, r4);
 1064281:                                 return r2;
 1064282:                             };
 1064283:                             _env_r29_slot8 = r30;
 1064284:                             _env_r29_slot9 = r28;
 1064285:                             r30 = _env_r29_slot9;
 1064286:                             r29 = _env_r29_slot6;
 1064287:                             r29 = r29.length;
 1064288:                             if(!(!(r30 < r29))) { _fun34920_ip = 978; continue _fun34920 }
 1064289: case 669:
 1064290:                             r29 = _closure1_slot4;
 1064291:                             r30 = _closure1_slot5;
 1064292:                             r31 = new Array(0);
 1064293:                             _env_r29_slot10 = r31;
 1064294:                             _env_r29_slot11 = r10;
 1064295:                             r32 = _env_r30_slot42;
 1064296:                             r31 = _env_r29_slot4;
 1064297:                             r30 = _env_r29_slot11;
 1064298:                             r30 = r32.bind(r28)(r31, r30);
 1064299:                             r29 = _env_r29_slot2;
 1064300:                             if(!(r29 != r9)) { _fun34920_ip = 827; continue _fun34920 }
 1064301: case 715:
 1064302:                             r29 = _closure1_slot4;
 1064303:                             r29 = _env_r29_slot2;
 1064304:                             r29 = r29.length;
 1064305:                             if(!(r29 > r28)) { _fun34920_ip = 827; continue _fun34920 }
 1064306: case 732:
 1064307:                             r29 = _closure1_slot4;
 1064308:                             r32 = _closure1_slot5;
 1064309:                             r33 = _env_r29_slot2;
 1064310:                             r31 = r33.map;
 1064311:                             r30 = function(a0) {
 1064312:                                 r0 = global;
 1064313:                                 r0 = r0.HermesInternal;
 1064314:                                 r3 = r0.concat;
 1064315:                                 r2 = '")';
 1064316:                                 r1 = '("';
 1064317:                                 r0 = a0;
 1064318:                                 r0 = r3.bind(r1)(r0, r2);
 1064319:                                 return r0;
 1064320:                             };
 1064321:                             r31 = r31.bind(r33)(r30);
 1064322:                             r30 = r31.join;
 1064323:                             r31 = r30.bind(r31)(r13);
 1064324:                             r30 = r23.HermesInternal;
 1064325:                             r30 = r30.concat;
 1064326:                             r30 = r30.bind(r11)(r31, r12);
 1064327:                             _env_r29_slot12 = r30;
 1064328:                             r31 = _env_r29_slot10;
 1064329:                             r30 = r31.push;
 1064330:                             r34 = _env_r32_slot43;
 1064331:                             r33 = _env_r29_slot4;
 1064332:                             r32 = _env_r29_slot12;
 1064333:                             r29 = new Array(0);
 1064334:                             r29 = r34.bind(r28)(r33, r32, r29);
 1064335:                             r29 = r30.bind(r31)(r29);
 1064336: case 827:
 1064337:                             r29 = _closure1_slot4;
 1064338:                             r30 = _env_r29_slot7;
 1064339:                             if(r30) { _fun34920_ip = 886; continue _fun34920 }
 1064340: case 838:
 1064341:                             r30 = _closure1_slot4;
 1064342:                             r32 = r23.Promise;
 1064343:                             r31 = r32.all;
 1064344:                             r30 = _env_r30_slot10;
 1064345:                             r31 = r31.bind(r32)(r30);
 1064346:                             _closure1_slot8 = r14;
 1064347:                             r2 = r5;
 1064348:                             _closure1_slot9 = r5;
 1064349: case 874: // try_end4
 1064350:                             r30 = {'value': null, 'done': false};
 1064351:                             r30[0] = r31;
 1064352:                             return r30;
 1064353: case 886: // try_start_5
 1064354:                             r30 = _closure1_slot5;
 1064355:                             _env_r29_slot13 = r18;
 1064356:                             r33 = _env_r30_slot42;
 1064357:                             r32 = _env_r29_slot4;
 1064358:                             r31 = _env_r29_slot13;
 1064359:                             r31 = r33.bind(r28)(r32, r31);
 1064360:                             r30 = _env_r30_slot12;
 1064361:                             r30 = r30.default;
 1064362:                             r31 = r30.fs;
 1064363:                             r30 = r31.readFile;
 1064364:                             r32 = _env_r29_slot0;
 1064365:                             r32 = r32 + r17;
 1064366:                             r29 = _env_r29_slot7;
 1064367:                             r29 = r32 + r29;
 1064368:                             r30 = r30.bind(r31)(r29, r16);
 1064369:                             _closure1_slot8 = r15;
 1064370:                             r2 = r5;
 1064371:                             _closure1_slot9 = r5;
 1064372: case 966: // try_end5
 1064373:                             r29 = {'value': null, 'done': false};
 1064374:                             r29[0] = r30;
 1064375:                             return r29;
 1064376: case 978: // try_start_6
 1064377:                             r29 = _closure1_slot4;
 1064378:                             r29 = _env_r29_slot8;
 1064379:                             r30 = r29.bind(r26)();
 1064380:                             _closure1_slot8 = r19;
 1064381:                             r2 = r5;
 1064382:                             _closure1_slot9 = r5;
 1064383: case 1001: // try_end6
 1064384:                             r29 = {'value': null, 'done': false};
 1064385:                             r29[0] = r30;
 1064386:                             return r29;
 1064387: case 1013: // try_start_7
 1064388:                             _closure1_slot7 = r28;
 1064389:                             r29 = _closure1_slot4;
 1064390:                             r30 = _env_r29_slot4;
 1064391:                             r29 = r30.close;
 1064392:                             r29 = r29.bind(r30)();
 1064393:                             r2 = r7;
 1064394:                             _closure1_slot9 = r7;
 1064395: case 1042: // try_end7
 1064396:                             r29 = {'value': null, 'done': true};
 1064397:                             r29[0] = r0;
 1064398:                             return r29;
 1064399: case 1054: // try_start_8
 1064400:                             r2 = r7;
 1064401:                             _closure1_slot9 = r7;
 1064402:                             throw r0;
 1064403: case 1063:
 1064404:                             if(!(r3 !== r5)) { _fun34920_ip = 1149; continue _fun34920 }
 1064405: case 1067:
 1064406:                             if(!(r3 !== r4)) { _fun34920_ip = 1108; continue _fun34920 }
 1064407: case 1071:
 1064408:                             _closure1_slot7 = r28;
 1064409:                             r29 = _closure1_slot4;
 1064410:                             r30 = _env_r29_slot4;
 1064411:                             r29 = r30.close;
 1064412:                             r29 = r29.bind(r30)();
 1064413:                             r2 = r7;
 1064414:                             _closure1_slot9 = r7;
 1064415: case 1100: // try_end8
 1064416:                             r29 = {'value': null, 'done': true};
 1064417:                             return r29;
 1064418: case 1108: // try_start_9
 1064419:                             _closure1_slot7 = r28;
 1064420:                             r29 = _closure1_slot4;
 1064421:                             r30 = _env_r29_slot4;
 1064422:                             r29 = r30.close;
 1064423:                             r29 = r29.bind(r30)();
 1064424:                             r2 = r7;
 1064425:                             _closure1_slot9 = r7;
 1064426: case 1137: // try_end9
 1064427:                             r29 = {'value': null, 'done': true};
 1064428:                             r29[0] = r0;
 1064429:                             return r29;
 1064430: case 1149: // try_start_10
 1064431:                             r2 = r7;
 1064432:                             _closure1_slot9 = r7;
 1064433:                             throw r0;
 1064434: case 1158:
 1064435:                             r29 = _closure1_slot4;
 1064436:                             r30 = _closure1_slot5;
 1064437:                             r31 = _closure1_slot6;
 1064438:                             r6 = r31;
 1064439:                             _closure1_slot7 = r5;
 1064440:                             _env_r29_slot17 = r31;
 1064441:                             r33 = r23.console;
 1064442:                             r32 = r33.error;
 1064443:                             r31 = _env_r29_slot17;
 1064444:                             r31 = r32.bind(r33)(r22, r31);
 1064445:                             r33 = _env_r30_slot4;
 1064446:                             r32 = r33.captureException;
 1064447:                             r31 = _env_r29_slot17;
 1064448:                             r31 = r32.bind(r33)(r31);
 1064449:                             r31 = _env_r30_slot10;
 1064450:                             r34 = r31.Alert;
 1064451:                             r33 = r34.alert;
 1064452:                             r31 = _env_r30_slot28;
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
 1064471: case 1317: // try_start_11
 1064472:                             r30 = _closure1_slot4;
 1064473:                             r29 = _closure1_slot6;
 1064474:                             r6 = r29;
 1064475:                             _closure1_slot7 = r28;
 1064476:                             r31 = _env_r30_slot4;
 1064477:                             r30 = r31.close;
 1064478:                             r30 = r30.bind(r31)();
 1064479:                             throw r29;
 1064480: case 1348:
 1064481:                             if(!(r3 !== r5)) { _fun34920_ip = 1600; continue _fun34920 }
 1064482: case 1355:
 1064483:                             if(!(r3 !== r4)) { _fun34920_ip = 1581; continue _fun34920 }
 1064484: case 1362:
 1064485:                             var _closure1_slot5 = r27;
 1064486:                             var _closure1_slot4 = r29;
 1064487:                             r31 = _closure1_slot0;
 1064488:                             var _closure1_slot0 = r31;
 1064489:                             r34 = _closure1_slot1;
 1064490:                             var _closure1_slot1 = r34;
 1064491:                             r30 = _closure1_slot2;
 1064492:                             var _closure1_slot2 = r30;
 1064493:                             r30 = _closure1_slot3;
 1064494:                             var _closure1_slot3 = r30;
 1064495:                             var _closure1_slot4 = r26;
 1064496:                             var _closure1_slot5 = r26;
 1064497:                             var _closure1_slot6 = r26;
 1064498:                             var _closure1_slot7 = r26;
 1064499:                             var _closure1_slot8 = r26;
 1064500:                             var _closure1_slot9 = r26;
 1064501:                             var _closure1_slot10 = r26;
 1064502:                             var _closure1_slot11 = r26;
 1064503:                             var _closure1_slot12 = r26;
 1064504:                             var _closure1_slot13 = r26;
 1064505:                             var _closure1_slot14 = r26;
 1064506:                             var _closure1_slot15 = r26;
 1064507:                             var _closure1_slot16 = r26;
 1064508:                             r32 = r34.substring;
 1064509:                             r33 = _closure0_slot33;
 1064510:                             r30 = r33.length;
 1064511:                             r30 = r30 + r5;
 1064512:                             r34 = r32.bind(r34)(r30);
 1064513:                             r30 = _closure0_slot3;
 1064514:                             r32 = r30.open;
 1064515:                             r30 = {'name': null, 'location': null};
 1064516:                             r30[0] = r34;
 1064517:                             r30[1] = r33;
 1064518:                             r30 = r32.bind(r26)(r30);
 1064519:                             _closure1_slot4 = r30;
 1064520:                             _closure1_slot7 = r4;
 1064521:                             r29 = _closure0_slot42;
 1064522:                             r29 = r29.bind(r28)(r30, r25);
 1064523:                             r29 = _closure0_slot12;
 1064524:                             r29 = r29.default;
 1064525:                             r30 = r29.fs;
 1064526:                             r29 = r30.ls;
 1064527:                             r30 = r29.bind(r30)(r31);
 1064528:                             _closure1_slot8 = r24;
 1064529:                             r2 = r5;
 1064530:                             _closure1_slot9 = r5;
 1064531: case 1569: // try_end11
 1064532:                             r29 = {'value': null, 'done': false};
 1064533:                             r29[0] = r30;
 1064534:                             return r29;
 1064535: case 1581: // try_start_12
 1064536:                             r2 = r7;
 1064537:                             _closure1_slot9 = r7;
 1064538: case 1588: // try_end12
 1064539:                             r29 = {'value': null, 'done': true};
 1064540:                             r29[0] = r0;
 1064541:                             return r29;
 1064542: case 1600: // try_start_13
 1064543:                             r2 = r7;
 1064544:                             _closure1_slot9 = r7;
 1064545:                             throw r0;
 1064546: case 1609: // try_end13 // catch_target0 // catch_target1 // catch_target2 // catch_target3 // catch_target4 // catch_target5 // catch_target6 // catch_target7 // catch_target8 // catch_target9 // catch_target10 // catch_target11 // catch_target12 // catch_target13
 1064547:                             CatchBlockStart(arg_register=29);
 1064548:                             r6 = r29;
 1064549:                             var _closure1_slot6 = r29;
 1064550:                             r29 = _closure1_slot7;
 1064551:                             if(!(r28 !== r29)) { _fun34920_ip = 1648; continue _fun34920 }
 1064552: case 1626:
 1064553:                             if(!(r5 !== r29)) { _fun34920_ip = 1639; continue _fun34920 }
 1064554: case 1630:
 1064555:                             _closure1_slot8 = r4;
 1064556:                             _fun34920_ip = 113; continue _fun34920;
 1064557: case 1639:
 1064558:                             _closure1_slot8 = r5;
 1064559:                             _fun34920_ip = 113; continue _fun34920;
 1064560: case 1648:
 1064561:                             r2 = r7;
 1064562:                             _closure1_slot9 = r7;
 1064563:                             throw r6;
 1064564: case 1657:
 1064565:                             if(!(r3 !== r5)) { _fun34920_ip = 1685; continue _fun34920 }
 1064566: case 1661:
 1064567:                             if(!(r3 !== r4)) { _fun34920_ip = 1673; continue _fun34920 }
 1064568: case 1665:
 1064569:                             r3 = {'value': undefined, 'done': true};
 1064570:                             return r3;
 1064571: case 1673:
 1064572:                             r3 = {'value': null, 'done': true};
 1064573:                             r3[0] = r0;
 1064574:                             return r3;
 1064575: case 1685:
 1064576:                             throw r0;
 1064577: case 1687:
 1064578:                             r0 = 3;
 1064579:                             r2 = r0;
 1064580:                             _closure1_slot9 = r0;
 1064581:                             r38 = 'Generator functions may not be called on executing generators';
 1064582:                             r0 = throwTypeError(r39);
 1064583:                         }
 1064584:                     };
 1064585:                     return r1;
 1064586:                 };
 1064587:                 r1 = this;
 1064588:                 r2 = r3.bind(r0)(r2, r1, r4);
 1064589:                 return r2;
 1064590:             };
 1064591:             var _closure0_slot41 = r1;
 1064592:             r0 = undefined;
 1064593:             r1 = function(a0, a1) { // Original name: runSqlSync
 1064594:                 r2 = a0;
 1064595:                 r1 = r2.executeRawSync;
 1064596:                 r0 = a1;
 1064597:                 r0 = r1.bind(r2)(r0);
 1064598:                 return r0;
 1064599:             };
 1064600:             var _closure0_slot42 = r1;
 1064601:             r1 = function(a0, a1, a2) { // Original name: runSql
 1064602:                 r3 = a0;
 1064603:                 r2 = r3.executeRaw;
 1064604:                 r1 = a2;
 1064605:                 r0 = a1;
 1064606:                 r0 = r2.bind(r3)(r0, r1);
 1064607:                 return r0;
 1064608:             };
 1064609:             var _closure0_slot43 = r1;
 1064610:             r1 = async function(a0, a1) { // Original name: xlsx, environment: r2
 1064611:                 r0 = undefined;
 1064612:                 r2 = undefined;
 1064613:                 r2 = arguments;
 1064614:                 r4 = r2;
 1064615:                 r3 = makeAsyncIterator;
 1064616:                 r2 = function* (a0, a1) { // Original name: ?anon_2_xlsx, environment: r2
 1064617:                     r2 = a0;
 1064618:                     var _closure1_slot0 = r2;
 1064619:                     r2 = a1;
 1064620:                     var _closure1_slot1 = r2;
 1064621:                     r0 = 0;
 1064622:                     var _closure1_slot4 = r0;
 1064623:                     var _closure1_slot5 = r0;
 1064624:                     r1 = function* (a0, a1) { // Original name: ?anon_2_xlsx, environment: r1
 1064625:                         _fun34921: for(var _fun34921_ip = 0; ; ) switch(_fun34921_ip) {
 1064626: case 0:
 1064627:                             r0 = _closure1_slot5;
 1064628:                             r2 = r0;
 1064629:                             r4 = 2;
 1064630:                             if(!(r0 !== r4)) { _fun34921_ip = 687; continue _fun34921 }
 1064631: case 20:
 1064632:                             r0 = a1;
 1064633:                             r3 = a0;
 1064634:                             r5 = r2;
 1064635:                             r6 = 3;
 1064636:                             if(!(r5 !== r6)) { _fun34921_ip = 654; continue _fun34921 }
 1064637: case 39: // try_start_0
 1064638:                             r2 = r4;
 1064639:                             _closure1_slot5 = r4;
 1064640:                             r7 = _closure1_slot4;
 1064641:                             r8 = 0;
 1064642:                             if(!(r8 !== r7)) { _fun34921_ip = 500; continue _fun34921 }
 1064643: case 59:
 1064644:                             r5 = 1;
 1064645:                             if(!(r5 !== r7)) { _fun34921_ip = 212; continue _fun34921 }
 1064646: case 69:
 1064647:                             if(!(r4 !== r7)) { _fun34921_ip = 136; continue _fun34921 }
 1064648: case 73:
 1064649:                             if(!(r3 !== r5)) { _fun34921_ip = 127; continue _fun34921 }
 1064650: case 77:
 1064651:                             if(!(r3 !== r4)) { _fun34921_ip = 108; continue _fun34921 }
 1064652: case 81:
 1064653:                             r7 = _closure1_slot2;
 1064654:                             r9 = _env_r7_slot1;
 1064655:                             r2 = r6;
 1064656:                             _closure1_slot5 = r6;
 1064657: case 96: // try_end0
 1064658:                             r7 = {'value': null, 'done': true};
 1064659:                             r7[0] = r9;
 1064660:                             return r7;
 1064661: case 108: // try_start_1
 1064662:                             r2 = r6;
 1064663:                             _closure1_slot5 = r6;
 1064664: case 115: // try_end1
 1064665:                             r7 = {'value': null, 'done': true};
 1064666:                             r7[0] = r0;
 1064667:                             return r7;
 1064668: case 127: // try_start_2
 1064669:                             r2 = r6;
 1064670:                             _closure1_slot5 = r6;
 1064671:                             throw r0;
 1064672: case 136:
 1064673:                             if(!(r3 !== r5)) { _fun34921_ip = 203; continue _fun34921 }
 1064674: case 140:
 1064675:                             if(!(r3 !== r4)) { _fun34921_ip = 184; continue _fun34921 }
 1064676: case 144:
 1064677:                             r7 = _closure1_slot2;
 1064678:                             r9 = _env_r7_slot5;
 1064679:                             r9 = r9 + 1;
 1064680:                             _env_r7_slot5 = r9;
 1064681:                             r9 = _env_r7_slot5;
 1064682:                             r7 = _env_r7_slot2;
 1064683:                             r7 = r7.length;
 1064684:                             if(!(!(r9 < r7))) { _fun34921_ip = 435; continue _fun34921 }
 1064685: case 179:
 1064686:                             _fun34921_ip = 334; continue _fun34921;
 1064687: case 184:
 1064688:                             r2 = r6;
 1064689:                             _closure1_slot5 = r6;
 1064690: case 191: // try_end2
 1064691:                             r7 = {'value': null, 'done': true};
 1064692:                             r7[0] = r0;
 1064693:                             return r7;
 1064694: case 203: // try_start_3
 1064695:                             r2 = r6;
 1064696:                             _closure1_slot5 = r6;
 1064697:                             throw r0;
 1064698: case 212:
 1064699:                             if(!(r3 !== r5)) { _fun34921_ip = 491; continue _fun34921 }
 1064700: case 219:
 1064701:                             if(!(r3 !== r4)) { _fun34921_ip = 472; continue _fun34921 }
 1064702: case 226:
 1064703:                             r7 = _closure1_slot2;
 1064704:                             r9 = _closure1_slot3;
 1064705:                             r11 = r0.filter;
 1064706:                             r10 = undefined;
 1064707:                             r10 = function(a0) { // Environment: r10
 1064708:                                 r2 = a0;
 1064709:                                 r1 = r2.endsWith;
 1064710:                                 r0 = '.csv';
 1064711:                                 r0 = r1.bind(r2)(r0);
 1064712:                                 return r0;
 1064713:                             };
 1064714:                             r11 = r11.bind(r0)(r10);
 1064715:                             r10 = r11.sort;
 1064716:                             r11 = r10.bind(r11)();
 1064717:                             r10 = r11.reverse;
 1064718:                             r10 = r10.bind(r11)();
 1064719:                             _env_r7_slot2 = r10;
 1064720:                             r9 = _env_r9_slot23;
 1064721:                             r9 = r9.default;
 1064722:                             r10 = r9.utils;
 1064723:                             r9 = r10.book_new;
 1064724:                             r9 = r9.bind(r10)();
 1064725:                             _env_r7_slot3 = r9;
 1064726:                             r9 = async function() { // Original name: _loop2, environment: r7
 1064727:                                 r0 = undefined;
 1064728:                                 r2 = undefined;
 1064729:                                 r2 = arguments;
 1064730:                                 r4 = r2;
 1064731:                                 r3 = makeAsyncIterator;
 1064732:                                 r2 = function* () { // Original name: ?anon_2__loop2, environment: r2
 1064733:                                     r0 = 0;
 1064734:                                     var _closure0_slot2 = r0;
 1064735:                                     var _closure0_slot3 = r0;
 1064736:                                     r1 = function* () { // Original name: ?anon_2__loop2, environment: r1
 1064737:                                         _fun39581: for(var _fun39581_ip = 0; ; ) switch(_fun39581_ip) {
 1064738: case 0:
 1064739:                                             r0 = _closure0_slot3;
 1064740:                                             r2 = r0;
 1064741:                                             r4 = 2;
 1064742:                                             if(!(r0 !== r4)) { _fun39581_ip = 424; continue _fun39581 }
 1064743: case 20:
 1064744:                                             r0 = arguments[1];
 1064745:                                             r3 = arguments[0];
 1064746:                                             r5 = r2;
 1064747:                                             r6 = 3;
 1064748:                                             if(!(r5 !== r6)) { _fun39581_ip = 391; continue _fun39581 }
 1064749: case 39: // try_start_0
 1064750:                                             r2 = r4;
 1064751:                                             _closure0_slot3 = r4;
 1064752:                                             r5 = _closure0_slot2;
 1064753:                                             r13 = 0;
 1064754:                                             if(!(r13 !== r5)) { _fun39581_ip = 195; continue _fun39581 }
 1064755: case 59:
 1064756:                                             r5 = 1;
 1064757:                                             if(!(r3 !== r5)) { _fun39581_ip = 186; continue _fun39581 }
 1064758: case 66:
 1064759:                                             if(!(r3 !== r4)) { _fun39581_ip = 167; continue _fun39581 }
 1064760: case 70:
 1064761:                                             r5 = _closure0_slot0;
 1064762:                                             r7 = _closure0_slot1;
 1064763:                                             r8 = _env_r8_slot23;
 1064764:                                             r9 = r8.default;
 1064765:                                             r11 = r9.utils;
 1064766:                                             r10 = r11.aoa_to_sheet;
 1064767:                                             r9 = _env_r5_slot1;
 1064768:                                             r9 = r10.bind(r11)(r9);
 1064769:                                             _env_r5_slot2 = r9;
 1064770:                                             r8 = r8.default;
 1064771:                                             r10 = r8.utils;
 1064772:                                             r9 = r10.book_append_sheet;
 1064773:                                             r8 = _env_r7_slot3;
 1064774:                                             r7 = _env_r5_slot2;
 1064775:                                             r5 = _env_r5_slot0;
 1064776:                                             r5 = r9.bind(r10)(r8, r7, r5);
 1064777:                                             r2 = r6;
 1064778:                                             _closure0_slot3 = r6;
 1064779: case 159: // try_end0
 1064780:                                             r5 = {'value': undefined, 'done': true};
 1064781:                                             return r5;
 1064782: case 167: // try_start_1
 1064783:                                             r2 = r6;
 1064784:                                             _closure0_slot3 = r6;
 1064785: case 174: // try_end1
 1064786:                                             r5 = {'value': null, 'done': true};
 1064787:                                             r5[0] = r0;
 1064788:                                             return r5;
 1064789: case 186: // try_start_2
 1064790:                                             r2 = r6;
 1064791:                                             _closure0_slot3 = r6;
 1064792:                                             throw r0;
 1064793: case 195:
 1064794:                                             r5 = 1;
 1064795:                                             if(!(r3 !== r5)) { _fun39581_ip = 371; continue _fun39581 }
 1064796: case 205:
 1064797:                                             if(!(r3 !== r4)) { _fun39581_ip = 352; continue _fun39581 }
 1064798: case 212:
 1064799:                                             var _closure0_slot1 = r8;
 1064800:                                             var _closure0_slot0 = r7;
 1064801:                                             r11 = undefined;
 1064802:                                             var _closure1_slot0 = r11;
 1064803:                                             var _closure1_slot1 = r11;
 1064804:                                             var _closure1_slot2 = r11;
 1064805:                                             r10 = _env_r8_slot2;
 1064806:                                             r9 = _env_r8_slot5;
 1064807:                                             r9 = r10[r9];
 1064808:                                             r12 = r9.substring;
 1064809:                                             r14 = r9.length;
 1064810:                                             r10 = 4;
 1064811:                                             r10 = r14 - r10;
 1064812:                                             r10 = r12.bind(r9)(r13, r10);
 1064813:                                             _closure1_slot0 = r10;
 1064814:                                             r10 = new Array(0);
 1064815:                                             _closure1_slot1 = r10;
 1064816:                                             r10 = _env_r10_slot40;
 1064817:                                             r12 = _env_r8_slot0;
 1064818:                                             r8 = '/';
 1064819:                                             r8 = r12 + r8;
 1064820:                                             r9 = r8 + r9;
 1064821:                                             r8 = false;
 1064822:                                             r7 = function(a0) { // Environment: r7
 1064823:                                                 _fun39832: for(var _fun39832_ip = 0; ; ) switch(_fun39832_ip) {
 1064824: case 0:
 1064825:                                                     r8 = a0;
 1064826:                                                     r6 = r8.length;
 1064827:                                                     r0 = 0;
 1064828:                                                     if(!(r0 < r6)) { _fun39832_ip = 101; continue _fun39832 }
 1064829: case 17:
 1064830:                                                     r6 = _closure1_slot1;
 1064831:                                                     r6 = r6.length;
 1064832:                                                     r3 = 10000;
 1064833:                                                     r4 = r6 < r3;
 1064834:                                                     r7 = ',';
 1064835:                                                     r2 = 1;
 1064836:                                                     r0 = 0;
 1064837:                                                     if(!r4) { _fun39832_ip = 101; continue _fun39832 }
 1064838: case 48:
 1064839:                                                     r6 = _closure1_slot1;
 1064840:                                                     r10 = r6.push;
 1064841:                                                     r11 = r8[r0];
 1064842:                                                     r9 = r11.split;
 1064843:                                                     r9 = r9.bind(r11)(r7);
 1064844:                                                     r9 = r10.bind(r6)(r9);
 1064845:                                                     r1 = r0 + r2;
 1064846:                                                     r9 = r8.length;
 1064847:                                                     if(!(r1 < r9)) { _fun39832_ip = 101; continue _fun39832 }
 1064848: case 89:
 1064849:                                                     r6 = r6.length;
 1064850:                                                     r0 = r1;
 1064851:                                                     if(r6 < r3) { _fun39832_ip = 48; continue _fun39832 }
 1064852: case 101:
 1064853:                                                     r5 = _closure1_slot1;
 1064854:                                                     r5 = r5.length;
 1064855:                                                     r2 = 10000;
 1064856:                                                     if(!(!(r5 >= r2))) { _fun39832_ip = 124; continue _fun39832 }
 1064857: case 120:
 1064858:                                                     r4 = undefined;
 1064859:                                                     return r4;
 1064860: case 124:
 1064861:                                                     r4 = true;
 1064862:                                                     return r4;
 1064863:                                                 }
 1064864:                                             };
 1064865:                                             r7 = r10.bind(r11)(r9, r8, r7);
 1064866:                                             _closure0_slot2 = r5;
 1064867:                                             r2 = r5;
 1064868:                                             _closure0_slot3 = r5;
 1064869: case 340: // try_end2
 1064870:                                             r5 = {'value': null, 'done': false};
 1064871:                                             r5[0] = r7;
 1064872:                                             return r5;
 1064873: case 352: // try_start_3
 1064874:                                             r2 = r6;
 1064875:                                             _closure0_slot3 = r6;
 1064876: case 359: // try_end3
 1064877:                                             r5 = {'value': null, 'done': true};
 1064878:                                             r5[0] = r0;
 1064879:                                             return r5;
 1064880: case 371: // try_start_4
 1064881:                                             r2 = r6;
 1064882:                                             _closure0_slot3 = r6;
 1064883:                                             throw r0;
 1064884: case 380: // try_end4 // catch_target0 // catch_target1 // catch_target2 // catch_target3 // catch_target4
 1064885:                                             CatchBlockStart(arg_register=5);
 1064886:                                             r2 = r6;
 1064887:                                             _closure0_slot3 = r6;
 1064888:                                             throw r5;
 1064889: case 391:
 1064890:                                             r5 = 1;
 1064891:                                             if(!(r3 !== r5)) { _fun39581_ip = 422; continue _fun39581 }
 1064892: case 398:
 1064893:                                             if(!(r3 !== r4)) { _fun39581_ip = 410; continue _fun39581 }
 1064894: case 402:
 1064895:                                             r3 = {'value': undefined, 'done': true};
 1064896:                                             return r3;
 1064897: case 410:
 1064898:                                             r3 = {'value': null, 'done': true};
 1064899:                                             r3[0] = r0;
 1064900:                                             return r3;
 1064901: case 422:
 1064902:                                             throw r0;
 1064903: case 424:
 1064904:                                             r0 = 3;
 1064905:                                             r2 = r0;
 1064906:                                             _closure0_slot3 = r0;
 1064907:                                             r17 = 'Generator functions may not be called on executing generators';
 1064908:                                             r0 = throwTypeError(r18);
 1064909:                                         }
 1064910:                                     };
 1064911:                                     return r1;
 1064912:                                 };
 1064913:                                 r1 = this;
 1064914:                                 r2 = r3.bind(r0)(r2, r1, r4);
 1064915:                                 return r2;
 1064916:                             };
 1064917:                             _env_r7_slot4 = r9;
 1064918:                             _env_r7_slot5 = r8;
 1064919:                             r8 = _env_r7_slot5;
 1064920:                             r7 = _env_r7_slot2;
 1064921:                             r7 = r7.length;
 1064922:                             if(!(!(r8 < r7))) { _fun34921_ip = 435; continue _fun34921 }
 1064923: case 334:
 1064924:                             r7 = _closure1_slot2;
 1064925:                             r8 = _closure1_slot3;
 1064926:                             r9 = _env_r8_slot12;
 1064927:                             r9 = r9.default;
 1064928:                             r11 = r9.fs;
 1064929:                             r10 = r11.writeFile;
 1064930:                             r9 = _env_r7_slot1;
 1064931:                             r8 = _env_r8_slot23;
 1064932:                             r13 = r8.default;
 1064933:                             r12 = r13.write;
 1064934:                             r8 = _env_r7_slot3;
 1064935:                             r7 = {'type': 'base64', 'bookType': 'xlsx'};
 1064936:                             r8 = r12.bind(r13)(r8, r7);
 1064937:                             r7 = 'base64';
 1064938:                             r8 = r10.bind(r11)(r9, r8, r7);
 1064939:                             _closure1_slot4 = r6;
 1064940:                             r2 = r5;
 1064941:                             _closure1_slot5 = r5;
 1064942: case 423: // try_end3
 1064943:                             r7 = {'value': null, 'done': false};
 1064944:                             r7[0] = r8;
 1064945:                             return r7;
 1064946: case 435: // try_start_4
 1064947:                             r7 = _closure1_slot2;
 1064948:                             r8 = _env_r7_slot4;
 1064949:                             r7 = undefined;
 1064950:                             r7 = r8.bind(r7)();
 1064951:                             _closure1_slot4 = r4;
 1064952:                             r2 = r5;
 1064953:                             _closure1_slot5 = r5;
 1064954: case 460: // try_end4
 1064955:                             r5 = {'value': null, 'done': false};
 1064956:                             r5[0] = r7;
 1064957:                             return r5;
 1064958: case 472: // try_start_5
 1064959:                             r2 = r6;
 1064960:                             _closure1_slot5 = r6;
 1064961: case 479: // try_end5
 1064962:                             r5 = {'value': null, 'done': true};
 1064963:                             r5[0] = r0;
 1064964:                             return r5;
 1064965: case 491: // try_start_6
 1064966:                             r2 = r6;
 1064967:                             _closure1_slot5 = r6;
 1064968:                             throw r0;
 1064969: case 500:
 1064970:                             r5 = 1;
 1064971:                             if(!(r3 !== r5)) { _fun34921_ip = 634; continue _fun34921 }
 1064972: case 510:
 1064973:                             if(!(r3 !== r4)) { _fun34921_ip = 615; continue _fun34921 }
 1064974: case 514:
 1064975:                             var _closure1_slot3 = r7;
 1064976:                             var _closure1_slot2 = r10;
 1064977:                             r9 = _closure1_slot0;
 1064978:                             var _closure1_slot0 = r9;
 1064979:                             r8 = _closure1_slot1;
~~~

## Function: xlsx

Occurrences: 1

### Occurrence 1: pseudo-source line 1064610

~~~text
 1064602:                 r3 = a0;
 1064603:                 r2 = r3.executeRaw;
 1064604:                 r1 = a2;
 1064605:                 r0 = a1;
 1064606:                 r0 = r2.bind(r3)(r0, r1);
 1064607:                 return r0;
 1064608:             };
 1064609:             var _closure0_slot43 = r1;
 1064610:             r1 = async function(a0, a1) { // Original name: xlsx, environment: r2
 1064611:                 r0 = undefined;
 1064612:                 r2 = undefined;
 1064613:                 r2 = arguments;
 1064614:                 r4 = r2;
 1064615:                 r3 = makeAsyncIterator;
 1064616:                 r2 = function* (a0, a1) { // Original name: ?anon_2_xlsx, environment: r2
 1064617:                     r2 = a0;
 1064618:                     var _closure1_slot0 = r2;
 1064619:                     r2 = a1;
 1064620:                     var _closure1_slot1 = r2;
 1064621:                     r0 = 0;
 1064622:                     var _closure1_slot4 = r0;
 1064623:                     var _closure1_slot5 = r0;
 1064624:                     r1 = function* (a0, a1) { // Original name: ?anon_2_xlsx, environment: r1
 1064625:                         _fun34921: for(var _fun34921_ip = 0; ; ) switch(_fun34921_ip) {
 1064626: case 0:
 1064627:                             r0 = _closure1_slot5;
 1064628:                             r2 = r0;
 1064629:                             r4 = 2;
 1064630:                             if(!(r0 !== r4)) { _fun34921_ip = 687; continue _fun34921 }
 1064631: case 20:
 1064632:                             r0 = a1;
 1064633:                             r3 = a0;
 1064634:                             r5 = r2;
 1064635:                             r6 = 3;
 1064636:                             if(!(r5 !== r6)) { _fun34921_ip = 654; continue _fun34921 }
 1064637: case 39: // try_start_0
 1064638:                             r2 = r4;
 1064639:                             _closure1_slot5 = r4;
 1064640:                             r7 = _closure1_slot4;
 1064641:                             r8 = 0;
 1064642:                             if(!(r8 !== r7)) { _fun34921_ip = 500; continue _fun34921 }
 1064643: case 59:
 1064644:                             r5 = 1;
 1064645:                             if(!(r5 !== r7)) { _fun34921_ip = 212; continue _fun34921 }
 1064646: case 69:
 1064647:                             if(!(r4 !== r7)) { _fun34921_ip = 136; continue _fun34921 }
 1064648: case 73:
 1064649:                             if(!(r3 !== r5)) { _fun34921_ip = 127; continue _fun34921 }
 1064650: case 77:
 1064651:                             if(!(r3 !== r4)) { _fun34921_ip = 108; continue _fun34921 }
 1064652: case 81:
 1064653:                             r7 = _closure1_slot2;
 1064654:                             r9 = _env_r7_slot1;
 1064655:                             r2 = r6;
 1064656:                             _closure1_slot5 = r6;
 1064657: case 96: // try_end0
 1064658:                             r7 = {'value': null, 'done': true};
 1064659:                             r7[0] = r9;
 1064660:                             return r7;
 1064661: case 108: // try_start_1
 1064662:                             r2 = r6;
 1064663:                             _closure1_slot5 = r6;
 1064664: case 115: // try_end1
 1064665:                             r7 = {'value': null, 'done': true};
 1064666:                             r7[0] = r0;
 1064667:                             return r7;
 1064668: case 127: // try_start_2
 1064669:                             r2 = r6;
 1064670:                             _closure1_slot5 = r6;
 1064671:                             throw r0;
 1064672: case 136:
 1064673:                             if(!(r3 !== r5)) { _fun34921_ip = 203; continue _fun34921 }
 1064674: case 140:
 1064675:                             if(!(r3 !== r4)) { _fun34921_ip = 184; continue _fun34921 }
 1064676: case 144:
 1064677:                             r7 = _closure1_slot2;
 1064678:                             r9 = _env_r7_slot5;
 1064679:                             r9 = r9 + 1;
 1064680:                             _env_r7_slot5 = r9;
 1064681:                             r9 = _env_r7_slot5;
 1064682:                             r7 = _env_r7_slot2;
 1064683:                             r7 = r7.length;
 1064684:                             if(!(!(r9 < r7))) { _fun34921_ip = 435; continue _fun34921 }
 1064685: case 179:
 1064686:                             _fun34921_ip = 334; continue _fun34921;
 1064687: case 184:
 1064688:                             r2 = r6;
 1064689:                             _closure1_slot5 = r6;
 1064690: case 191: // try_end2
 1064691:                             r7 = {'value': null, 'done': true};
 1064692:                             r7[0] = r0;
 1064693:                             return r7;
 1064694: case 203: // try_start_3
 1064695:                             r2 = r6;
 1064696:                             _closure1_slot5 = r6;
 1064697:                             throw r0;
 1064698: case 212:
 1064699:                             if(!(r3 !== r5)) { _fun34921_ip = 491; continue _fun34921 }
 1064700: case 219:
 1064701:                             if(!(r3 !== r4)) { _fun34921_ip = 472; continue _fun34921 }
 1064702: case 226:
 1064703:                             r7 = _closure1_slot2;
 1064704:                             r9 = _closure1_slot3;
 1064705:                             r11 = r0.filter;
 1064706:                             r10 = undefined;
 1064707:                             r10 = function(a0) { // Environment: r10
 1064708:                                 r2 = a0;
 1064709:                                 r1 = r2.endsWith;
 1064710:                                 r0 = '.csv';
 1064711:                                 r0 = r1.bind(r2)(r0);
 1064712:                                 return r0;
 1064713:                             };
 1064714:                             r11 = r11.bind(r0)(r10);
 1064715:                             r10 = r11.sort;
 1064716:                             r11 = r10.bind(r11)();
 1064717:                             r10 = r11.reverse;
 1064718:                             r10 = r10.bind(r11)();
 1064719:                             _env_r7_slot2 = r10;
 1064720:                             r9 = _env_r9_slot23;
 1064721:                             r9 = r9.default;
 1064722:                             r10 = r9.utils;
 1064723:                             r9 = r10.book_new;
 1064724:                             r9 = r9.bind(r10)();
 1064725:                             _env_r7_slot3 = r9;
 1064726:                             r9 = async function() { // Original name: _loop2, environment: r7
 1064727:                                 r0 = undefined;
 1064728:                                 r2 = undefined;
 1064729:                                 r2 = arguments;
 1064730:                                 r4 = r2;
 1064731:                                 r3 = makeAsyncIterator;
 1064732:                                 r2 = function* () { // Original name: ?anon_2__loop2, environment: r2
 1064733:                                     r0 = 0;
 1064734:                                     var _closure0_slot2 = r0;
 1064735:                                     var _closure0_slot3 = r0;
 1064736:                                     r1 = function* () { // Original name: ?anon_2__loop2, environment: r1
 1064737:                                         _fun39581: for(var _fun39581_ip = 0; ; ) switch(_fun39581_ip) {
 1064738: case 0:
 1064739:                                             r0 = _closure0_slot3;
 1064740:                                             r2 = r0;
 1064741:                                             r4 = 2;
 1064742:                                             if(!(r0 !== r4)) { _fun39581_ip = 424; continue _fun39581 }
 1064743: case 20:
 1064744:                                             r0 = arguments[1];
 1064745:                                             r3 = arguments[0];
 1064746:                                             r5 = r2;
 1064747:                                             r6 = 3;
 1064748:                                             if(!(r5 !== r6)) { _fun39581_ip = 391; continue _fun39581 }
 1064749: case 39: // try_start_0
 1064750:                                             r2 = r4;
 1064751:                                             _closure0_slot3 = r4;
 1064752:                                             r5 = _closure0_slot2;
 1064753:                                             r13 = 0;
 1064754:                                             if(!(r13 !== r5)) { _fun39581_ip = 195; continue _fun39581 }
 1064755: case 59:
 1064756:                                             r5 = 1;
 1064757:                                             if(!(r3 !== r5)) { _fun39581_ip = 186; continue _fun39581 }
 1064758: case 66:
 1064759:                                             if(!(r3 !== r4)) { _fun39581_ip = 167; continue _fun39581 }
 1064760: case 70:
 1064761:                                             r5 = _closure0_slot0;
 1064762:                                             r7 = _closure0_slot1;
 1064763:                                             r8 = _env_r8_slot23;
 1064764:                                             r9 = r8.default;
 1064765:                                             r11 = r9.utils;
 1064766:                                             r10 = r11.aoa_to_sheet;
 1064767:                                             r9 = _env_r5_slot1;
 1064768:                                             r9 = r10.bind(r11)(r9);
 1064769:                                             _env_r5_slot2 = r9;
 1064770:                                             r8 = r8.default;
 1064771:                                             r10 = r8.utils;
 1064772:                                             r9 = r10.book_append_sheet;
 1064773:                                             r8 = _env_r7_slot3;
 1064774:                                             r7 = _env_r5_slot2;
 1064775:                                             r5 = _env_r5_slot0;
 1064776:                                             r5 = r9.bind(r10)(r8, r7, r5);
 1064777:                                             r2 = r6;
 1064778:                                             _closure0_slot3 = r6;
 1064779: case 159: // try_end0
 1064780:                                             r5 = {'value': undefined, 'done': true};
 1064781:                                             return r5;
 1064782: case 167: // try_start_1
 1064783:                                             r2 = r6;
 1064784:                                             _closure0_slot3 = r6;
 1064785: case 174: // try_end1
 1064786:                                             r5 = {'value': null, 'done': true};
 1064787:                                             r5[0] = r0;
 1064788:                                             return r5;
 1064789: case 186: // try_start_2
 1064790:                                             r2 = r6;
 1064791:                                             _closure0_slot3 = r6;
 1064792:                                             throw r0;
 1064793: case 195:
 1064794:                                             r5 = 1;
 1064795:                                             if(!(r3 !== r5)) { _fun39581_ip = 371; continue _fun39581 }
 1064796: case 205:
 1064797:                                             if(!(r3 !== r4)) { _fun39581_ip = 352; continue _fun39581 }
 1064798: case 212:
 1064799:                                             var _closure0_slot1 = r8;
 1064800:                                             var _closure0_slot0 = r7;
 1064801:                                             r11 = undefined;
 1064802:                                             var _closure1_slot0 = r11;
 1064803:                                             var _closure1_slot1 = r11;
 1064804:                                             var _closure1_slot2 = r11;
 1064805:                                             r10 = _env_r8_slot2;
 1064806:                                             r9 = _env_r8_slot5;
 1064807:                                             r9 = r10[r9];
 1064808:                                             r12 = r9.substring;
 1064809:                                             r14 = r9.length;
 1064810:                                             r10 = 4;
 1064811:                                             r10 = r14 - r10;
 1064812:                                             r10 = r12.bind(r9)(r13, r10);
 1064813:                                             _closure1_slot0 = r10;
 1064814:                                             r10 = new Array(0);
 1064815:                                             _closure1_slot1 = r10;
 1064816:                                             r10 = _env_r10_slot40;
 1064817:                                             r12 = _env_r8_slot0;
 1064818:                                             r8 = '/';
 1064819:                                             r8 = r12 + r8;
 1064820:                                             r9 = r8 + r9;
 1064821:                                             r8 = false;
 1064822:                                             r7 = function(a0) { // Environment: r7
 1064823:                                                 _fun39832: for(var _fun39832_ip = 0; ; ) switch(_fun39832_ip) {
 1064824: case 0:
 1064825:                                                     r8 = a0;
 1064826:                                                     r6 = r8.length;
 1064827:                                                     r0 = 0;
 1064828:                                                     if(!(r0 < r6)) { _fun39832_ip = 101; continue _fun39832 }
 1064829: case 17:
 1064830:                                                     r6 = _closure1_slot1;
 1064831:                                                     r6 = r6.length;
 1064832:                                                     r3 = 10000;
 1064833:                                                     r4 = r6 < r3;
 1064834:                                                     r7 = ',';
 1064835:                                                     r2 = 1;
 1064836:                                                     r0 = 0;
 1064837:                                                     if(!r4) { _fun39832_ip = 101; continue _fun39832 }
 1064838: case 48:
 1064839:                                                     r6 = _closure1_slot1;
 1064840:                                                     r10 = r6.push;
 1064841:                                                     r11 = r8[r0];
 1064842:                                                     r9 = r11.split;
 1064843:                                                     r9 = r9.bind(r11)(r7);
 1064844:                                                     r9 = r10.bind(r6)(r9);
 1064845:                                                     r1 = r0 + r2;
 1064846:                                                     r9 = r8.length;
 1064847:                                                     if(!(r1 < r9)) { _fun39832_ip = 101; continue _fun39832 }
 1064848: case 89:
 1064849:                                                     r6 = r6.length;
 1064850:                                                     r0 = r1;
 1064851:                                                     if(r6 < r3) { _fun39832_ip = 48; continue _fun39832 }
 1064852: case 101:
 1064853:                                                     r5 = _closure1_slot1;
 1064854:                                                     r5 = r5.length;
 1064855:                                                     r2 = 10000;
 1064856:                                                     if(!(!(r5 >= r2))) { _fun39832_ip = 124; continue _fun39832 }
 1064857: case 120:
 1064858:                                                     r4 = undefined;
 1064859:                                                     return r4;
 1064860: case 124:
 1064861:                                                     r4 = true;
 1064862:                                                     return r4;
 1064863:                                                 }
 1064864:                                             };
 1064865:                                             r7 = r10.bind(r11)(r9, r8, r7);
 1064866:                                             _closure0_slot2 = r5;
 1064867:                                             r2 = r5;
 1064868:                                             _closure0_slot3 = r5;
 1064869: case 340: // try_end2
 1064870:                                             r5 = {'value': null, 'done': false};
 1064871:                                             r5[0] = r7;
 1064872:                                             return r5;
 1064873: case 352: // try_start_3
 1064874:                                             r2 = r6;
 1064875:                                             _closure0_slot3 = r6;
 1064876: case 359: // try_end3
 1064877:                                             r5 = {'value': null, 'done': true};
 1064878:                                             r5[0] = r0;
 1064879:                                             return r5;
 1064880: case 371: // try_start_4
 1064881:                                             r2 = r6;
 1064882:                                             _closure0_slot3 = r6;
 1064883:                                             throw r0;
 1064884: case 380: // try_end4 // catch_target0 // catch_target1 // catch_target2 // catch_target3 // catch_target4
 1064885:                                             CatchBlockStart(arg_register=5);
 1064886:                                             r2 = r6;
 1064887:                                             _closure0_slot3 = r6;
 1064888:                                             throw r5;
 1064889: case 391:
 1064890:                                             r5 = 1;
 1064891:                                             if(!(r3 !== r5)) { _fun39581_ip = 422; continue _fun39581 }
 1064892: case 398:
 1064893:                                             if(!(r3 !== r4)) { _fun39581_ip = 410; continue _fun39581 }
 1064894: case 402:
 1064895:                                             r3 = {'value': undefined, 'done': true};
 1064896:                                             return r3;
 1064897: case 410:
 1064898:                                             r3 = {'value': null, 'done': true};
 1064899:                                             r3[0] = r0;
 1064900:                                             return r3;
 1064901: case 422:
 1064902:                                             throw r0;
 1064903: case 424:
 1064904:                                             r0 = 3;
 1064905:                                             r2 = r0;
 1064906:                                             _closure0_slot3 = r0;
 1064907:                                             r17 = 'Generator functions may not be called on executing generators';
 1064908:                                             r0 = throwTypeError(r18);
 1064909:                                         }
 1064910:                                     };
 1064911:                                     return r1;
 1064912:                                 };
 1064913:                                 r1 = this;
 1064914:                                 r2 = r3.bind(r0)(r2, r1, r4);
 1064915:                                 return r2;
 1064916:                             };
 1064917:                             _env_r7_slot4 = r9;
 1064918:                             _env_r7_slot5 = r8;
 1064919:                             r8 = _env_r7_slot5;
 1064920:                             r7 = _env_r7_slot2;
 1064921:                             r7 = r7.length;
 1064922:                             if(!(!(r8 < r7))) { _fun34921_ip = 435; continue _fun34921 }
 1064923: case 334:
 1064924:                             r7 = _closure1_slot2;
 1064925:                             r8 = _closure1_slot3;
 1064926:                             r9 = _env_r8_slot12;
 1064927:                             r9 = r9.default;
 1064928:                             r11 = r9.fs;
 1064929:                             r10 = r11.writeFile;
 1064930:                             r9 = _env_r7_slot1;
 1064931:                             r8 = _env_r8_slot23;
 1064932:                             r13 = r8.default;
 1064933:                             r12 = r13.write;
 1064934:                             r8 = _env_r7_slot3;
 1064935:                             r7 = {'type': 'base64', 'bookType': 'xlsx'};
 1064936:                             r8 = r12.bind(r13)(r8, r7);
 1064937:                             r7 = 'base64';
 1064938:                             r8 = r10.bind(r11)(r9, r8, r7);
 1064939:                             _closure1_slot4 = r6;
 1064940:                             r2 = r5;
 1064941:                             _closure1_slot5 = r5;
 1064942: case 423: // try_end3
 1064943:                             r7 = {'value': null, 'done': false};
 1064944:                             r7[0] = r8;
 1064945:                             return r7;
 1064946: case 435: // try_start_4
 1064947:                             r7 = _closure1_slot2;
 1064948:                             r8 = _env_r7_slot4;
 1064949:                             r7 = undefined;
 1064950:                             r7 = r8.bind(r7)();
 1064951:                             _closure1_slot4 = r4;
 1064952:                             r2 = r5;
 1064953:                             _closure1_slot5 = r5;
 1064954: case 460: // try_end4
 1064955:                             r5 = {'value': null, 'done': false};
 1064956:                             r5[0] = r7;
 1064957:                             return r5;
 1064958: case 472: // try_start_5
 1064959:                             r2 = r6;
 1064960:                             _closure1_slot5 = r6;
 1064961: case 479: // try_end5
 1064962:                             r5 = {'value': null, 'done': true};
 1064963:                             r5[0] = r0;
 1064964:                             return r5;
 1064965: case 491: // try_start_6
 1064966:                             r2 = r6;
 1064967:                             _closure1_slot5 = r6;
 1064968:                             throw r0;
 1064969: case 500:
 1064970:                             r5 = 1;
 1064971:                             if(!(r3 !== r5)) { _fun34921_ip = 634; continue _fun34921 }
 1064972: case 510:
 1064973:                             if(!(r3 !== r4)) { _fun34921_ip = 615; continue _fun34921 }
 1064974: case 514:
 1064975:                             var _closure1_slot3 = r7;
 1064976:                             var _closure1_slot2 = r10;
 1064977:                             r9 = _closure1_slot0;
 1064978:                             var _closure1_slot0 = r9;
 1064979:                             r8 = _closure1_slot1;
 1064980:                             var _closure1_slot1 = r8;
 1064981:                             r8 = undefined;
 1064982:                             var _closure1_slot2 = r8;
 1064983:                             var _closure1_slot3 = r8;
 1064984:                             var _closure1_slot4 = r8;
 1064985:                             var _closure1_slot5 = r8;
 1064986:                             r7 = _closure0_slot12;
 1064987:                             r7 = r7.default;
 1064988:                             r8 = r7.fs;
 1064989:                             r7 = r8.ls;
 1064990:                             r7 = r7.bind(r8)(r9);
 1064991:                             _closure1_slot4 = r5;
 1064992:                             r2 = r5;
 1064993:                             _closure1_slot5 = r5;
 1064994: case 603: // try_end6
 1064995:                             r5 = {'value': null, 'done': false};
 1064996:                             r5[0] = r7;
 1064997:                             return r5;
 1064998: case 615: // try_start_7
 1064999:                             r2 = r6;
 1065000:                             _closure1_slot5 = r6;
 1065001: case 622: // try_end7
 1065002:                             r5 = {'value': null, 'done': true};
 1065003:                             r5[0] = r0;
 1065004:                             return r5;
 1065005: case 634: // try_start_8
 1065006:                             r2 = r6;
 1065007:                             _closure1_slot5 = r6;
 1065008:                             throw r0;
 1065009: case 643: // try_end8 // catch_target0 // catch_target1 // catch_target2 // catch_target3 // catch_target4 // catch_target5 // catch_target6 // catch_target7 // catch_target8
 1065010:                             CatchBlockStart(arg_register=5);
 1065011:                             r2 = r6;
 1065012:                             _closure1_slot5 = r6;
 1065013:                             throw r5;
 1065014: case 654:
 1065015:                             r5 = 1;
 1065016:                             if(!(r3 !== r5)) { _fun34921_ip = 685; continue _fun34921 }
 1065017: case 661:
 1065018:                             if(!(r3 !== r4)) { _fun34921_ip = 673; continue _fun34921 }
 1065019: case 665:
 1065020:                             r3 = {'value': undefined, 'done': true};
 1065021:                             return r3;
 1065022: case 673:
 1065023:                             r3 = {'value': null, 'done': true};
 1065024:                             r3[0] = r0;
 1065025:                             return r3;
 1065026: case 685:
 1065027:                             throw r0;
 1065028: case 687:
 1065029:                             r0 = 3;
 1065030:                             r2 = r0;
 1065031:                             _closure1_slot5 = r0;
 1065032:                             r16 = 'Generator functions may not be called on executing generators';
 1065033:                             r0 = throwTypeError(r17);
 1065034:                         }
 1065035:                     };
 1065036:                     return r1;
 1065037:                 };
 1065038:                 r1 = this;
 1065039:                 r2 = r3.bind(r0)(r2, r1, r4);
 1065040:                 return r2;
 1065041:             };
 1065042:             var _closure0_slot44 = r1;
 1065043:             r1 = function(a0) { // Original name: DetailsScreen, environment: r2
 1065044:                 _fun18371: for(var _fun18371_ip = 0; ; ) switch(_fun18371_ip) {
 1065045: case 0:
 1065046:                     r13 = a0;
 1065047:                     r12 = r13.route;
 1065048:                     r24 = r13.navigation;
 1065049:                     var _closure1_slot0 = r24;
 1065050:                     r4 = undefined;
 1065051:                     var _closure1_slot1 = r4;
 1065052:                     var _closure1_slot2 = r4;
 1065053:                     var _closure1_slot3 = r4;
 1065054:                     var _closure1_slot4 = r4;
 1065055:                     var _closure1_slot5 = r4;
 1065056:                     var _closure1_slot6 = r4;
 1065057:                     var _closure1_slot7 = r4;
 1065058:                     var _closure1_slot8 = r4;
 1065059:                     var _closure1_slot9 = r4;
 1065060:                     var _closure1_slot10 = r4;
 1065061:                     var _closure1_slot11 = r4;
 1065062:                     var _closure1_slot12 = r4;
 1065063:                     var _closure1_slot13 = r4;
 1065064:                     var _closure1_slot14 = r4;
 1065065:                     r12 = r12.params;
 1065066:                     r25 = r12.path;
 1065067:                     _closure1_slot1 = r25;
 1065068:                     r14 = _closure0_slot18;
 1065069:                     r12 = r14.useStore;
 1065070:                     r13 = r12.bind(r4)();
 1065071:                     r15 = r13;
 1065072:                     r12 = r15[Symbol.iterator];
 1065073:                     r15 = r12().next;
 1065074:                     r13 = r15;
 1065075:                     r13 = r13().value;
 1065076:                     r16 = r12;
 1065077:                     r3 = r16 === r4;
 1065078:                     r17 = undefined;
 1065079:                     if(r3) { _fun18371_ip = 138; continue _fun18371 }
 1065080: case 135:
 1065081:                     r17 = r13;
 1065082: case 138:
 1065083:                     _closure1_slot2 = r17;
 1065084:                     r13 = undefined;
 1065085:                     if(r3) { _fun18371_ip = 172; continue _fun18371 }
 1065086: case 147:
 1065087:                     r15 = r15().value;
 1065088:                     r16 = r12;
 1065089:                     r5 = r16 === r4;
 1065090:                     r13 = undefined;
 1065091:                     r3 = r5;
 1065092:                     if(r5) { _fun18371_ip = 172; continue _fun18371 }
 1065093: case 166:
 1065094:                     r13 = r15;
 1065095:                     r3 = r5;
 1065096: case 172:
 1065097:                     _closure1_slot3 = r13;
 1065098:                     if(r3) { _fun18371_ip = 182; continue _fun18371 }
 1065099: case 179:
 1065100:                     r12.return();
 1065101: case 182:
 1065102:                     r21 = _closure0_slot9;
 1065103:                     r12 = r21.useState;
 1065104:                     r6 = false;
 1065105:                     r15 = r12.bind(r21)(r6);
 1065106:                     r13 = r15;
 1065107:                     r12 = r13[Symbol.iterator];
 1065108:                     r13 = r12().next;
 1065109:                     r15 = r13;
 1065110:                     r15 = r15().value;
 1065111:                     r16 = r12;
 1065112:                     r3 = r16 === r4;
 1065113:                     r29 = undefined;
 1065114:                     if(r3) { _fun18371_ip = 226; continue _fun18371 }
 1065115: case 223:
 1065116:                     r29 = r15;
 1065117: case 226:
 1065118:                     r28 = undefined;
 1065119:                     if(r3) { _fun18371_ip = 256; continue _fun18371 }
 1065120: case 231:
 1065121:                     r13 = r13().value;
 1065122:                     r15 = r12;
 1065123:                     r5 = r15 === r4;
 1065124:                     r28 = undefined;
 1065125:                     r3 = r5;
 1065126:                     if(r5) { _fun18371_ip = 256; continue _fun18371 }
 1065127: case 250:
 1065128:                     r28 = r13;
 1065129:                     r3 = r5;
 1065130: case 256:
 1065131:                     _closure1_slot4 = r28;
 1065132:                     if(r3) { _fun18371_ip = 266; continue _fun18371 }
 1065133: case 263:
 1065134:                     r12.return();
 1065135: case 266:
 1065136:                     r12 = r21.useState;
 1065137:                     r13 = r12.bind(r21)();
 1065138:                     r15 = r13;
 1065139:                     r12 = r15[Symbol.iterator];
 1065140:                     r15 = r12().next;
 1065141:                     r13 = r15;
 1065142:                     r13 = r13().value;
 1065143:                     r16 = r12;
 1065144:                     r3 = r16 === r4;
 1065145:                     r26 = undefined;
 1065146:                     if(r3) { _fun18371_ip = 303; continue _fun18371 }
 1065147: case 300:
 1065148:                     r26 = r13;
 1065149: case 303:
 1065150:                     r13 = undefined;
 1065151:                     if(r3) { _fun18371_ip = 333; continue _fun18371 }
 1065152: case 308:
 1065153:                     r15 = r15().value;
 1065154:                     r16 = r12;
 1065155:                     r5 = r16 === r4;
 1065156:                     r13 = undefined;
 1065157:                     r3 = r5;
 1065158:                     if(r5) { _fun18371_ip = 333; continue _fun18371 }
 1065159: case 327:
 1065160:                     r13 = r15;
 1065161:                     r3 = r5;
 1065162: case 333:
 1065163:                     _closure1_slot5 = r13;
 1065164:                     if(r3) { _fun18371_ip = 343; continue _fun18371 }
 1065165: case 340:
 1065166:                     r12.return();
 1065167: case 343:
 1065168:                     r12 = r21.useState;
 1065169:                     r13 = r12.bind(r21)(r6);
 1065170:                     r15 = r13;
 1065171:                     r12 = r15[Symbol.iterator];
 1065172:                     r15 = r12().next;
 1065173:                     r13 = r15;
 1065174:                     r13 = r13().value;
 1065175:                     r16 = r12;
 1065176:                     r3 = r16 === r4;
 1065177:                     r35 = undefined;
 1065178:                     if(r3) { _fun18371_ip = 381; continue _fun18371 }
 1065179: case 378:
 1065180:                     r35 = r13;
 1065181: case 381:
 1065182:                     r13 = undefined;
 1065183:                     if(r3) { _fun18371_ip = 411; continue _fun18371 }
 1065184: case 386:
 1065185:                     r15 = r15().value;
 1065186:                     r16 = r12;
 1065187:                     r5 = r16 === r4;
 1065188:                     r13 = undefined;
 1065189:                     r3 = r5;
 1065190:                     if(r5) { _fun18371_ip = 411; continue _fun18371 }
 1065191: case 405:
 1065192:                     r13 = r15;
 1065193:                     r3 = r5;
 1065194: case 411:
 1065195:                     _closure1_slot6 = r13;
 1065196:                     if(r3) { _fun18371_ip = 421; continue _fun18371 }
 1065197: case 418:
 1065198:                     r12.return();
 1065199: case 421:
 1065200:                     r12 = r21.useState;
 1065201:                     r13 = r12.bind(r21)(r6);
 1065202:                     r15 = r13;
 1065203:                     r12 = r15[Symbol.iterator];
 1065204:                     r15 = r12().next;
 1065205:                     r13 = r15;
 1065206:                     r13 = r13().value;
 1065207:                     r16 = r12;
 1065208:                     r3 = r16 === r4;
 1065209:                     r42 = undefined;
 1065210:                     if(r3) { _fun18371_ip = 459; continue _fun18371 }
 1065211: case 456:
 1065212:                     r42 = r13;
 1065213: case 459:
 1065214:                     r13 = undefined;
 1065215:                     if(r3) { _fun18371_ip = 489; continue _fun18371 }
 1065216: case 464:
 1065217:                     r15 = r15().value;
 1065218:                     r16 = r12;
 1065219:                     r5 = r16 === r4;
 1065220:                     r13 = undefined;
 1065221:                     r3 = r5;
 1065222:                     if(r5) { _fun18371_ip = 489; continue _fun18371 }
 1065223: case 483:
 1065224:                     r13 = r15;
 1065225:                     r3 = r5;
 1065226: case 489:
 1065227:                     _closure1_slot7 = r13;
 1065228:                     if(r3) { _fun18371_ip = 499; continue _fun18371 }
 1065229: case 496:
 1065230:                     r12.return();
 1065231: case 499:
 1065232:                     r12 = r21.useState;
 1065233:                     r1 = 0;
 1065234:                     r13 = r12.bind(r21)(r1);
 1065235:                     r15 = r13;
 1065236:                     r12 = r15[Symbol.iterator];
 1065237:                     r15 = r12().next;
 1065238:                     r13 = r15;
 1065239:                     r13 = r13().value;
 1065240:                     r16 = r12;
 1065241:                     r3 = r16 === r4;
 1065242:                     r44 = undefined;
 1065243:                     if(r3) { _fun18371_ip = 539; continue _fun18371 }
 1065244: case 536:
 1065245:                     r44 = r13;
 1065246: case 539:
 1065247:                     r13 = undefined;
 1065248:                     if(r3) { _fun18371_ip = 569; continue _fun18371 }
 1065249: case 544:
 1065250:                     r15 = r15().value;
 1065251:                     r16 = r12;
 1065252:                     r5 = r16 === r4;
 1065253:                     r13 = undefined;
 1065254:                     r3 = r5;
 1065255:                     if(r5) { _fun18371_ip = 569; continue _fun18371 }
 1065256: case 563:
 1065257:                     r13 = r15;
 1065258:                     r3 = r5;
 1065259: case 569:
 1065260:                     _closure1_slot8 = r13;
 1065261:                     if(r3) { _fun18371_ip = 579; continue _fun18371 }
 1065262: case 576:
 1065263:                     r12.return();
 1065264: case 579:
 1065265:                     r12 = r14.getAccentColor;
 1065266:                     r23 = r12.bind(r4)(r17);
 1065267:                     r12 = r14.getCustomerId;
 1065268:                     r38 = r12.bind(r4)(r17);
 1065269:                     r12 = _closure0_slot22;
 1065270:                     r12 = r12.useHorizontalSafePadding;
 1065271:                     r22 = r12.bind(r4)();
 1065272:                     r15 = r21.useCallback;
 1065273:                     r13 = new Array(1);
 1065274:                     r13[0] = r25;
 1065275:                     r12 = function() { // Environment: r39
 1065276:                         r3 = _closure0_slot12;
 1065277:                         r3 = r3.default;
 1065278:                         r4 = r3.fs;
 1065279:                         r3 = r4.ls;
 1065280:                         r8 = _closure0_slot33;
 1065281:                         r7 = _closure1_slot1;
 1065282:                         r2 = global;
 1065283:                         r2 = r2.HermesInternal;
 1065284:                         r6 = r2.concat;
 1065285:                         r5 = '/';
 1065286:                         r2 = '';
 1065287:                         r2 = r6.bind(r2)(r8, r5, r7);
 1065288:                         r3 = r3.bind(r4)(r2);
 1065289:                         r2 = r3.then;
 1065290:                         r1 = function(a0) { // Environment: r1
 1065291:                             r2 = a0;
 1065292:                             r3 = r2.sort;
 1065293:                             r0 = undefined;
 1065294:                             r1 = function(a0, a1) {
 1065295:                                 _fun37768: for(var _fun37768_ip = 0; ; ) switch(_fun37768_ip) {
 1065296: case 0:
 1065297:                                     r3 = a0;
 1065298:                                     r2 = a1;
 1065299:                                     r1 = r3.includes;
 1065300:                                     r4 = 'Result';
 1065301:                                     r6 = r1.bind(r3)(r4);
 1065302:                                     r1 = r2.includes;
 1065303:                                     r5 = r1.bind(r2)(r4);
 1065304:                                     r1 = r3.includes;
 1065305:                                     r7 = 'Metadata';
 1065306:                                     r4 = r1.bind(r3)(r7);
 1065307:                                     r1 = r2.includes;
 1065308:                                     r1 = r1.bind(r2)(r7);
 1065309:                                     if(!r6) { _fun37768_ip = 68; continue _fun37768 }
 1065310: case 57:
 1065311:                                     if(r5) { _fun37768_ip = 68; continue _fun37768 }
 1065312: case 60:
 1065313:                                     r0 = -1;
 1065314:                                     return r0;
 1065315: case 68:
 1065316:                                     if(r6) { _fun37768_ip = 79; continue _fun37768 }
 1065317: case 71:
 1065318:                                     if(!r5) { _fun37768_ip = 79; continue _fun37768 }
 1065319: case 74:
 1065320:                                     r0 = 1;
 1065321:                                     return r0;
 1065322: case 79:
 1065323:                                     if(!r4) { _fun37768_ip = 93; continue _fun37768 }
 1065324: case 82:
 1065325:                                     if(r1) { _fun37768_ip = 93; continue _fun37768 }
 1065326: case 85:
 1065327:                                     r0 = -1;
 1065328:                                     return r0;
 1065329: case 93:
 1065330:                                     if(r4) { _fun37768_ip = 104; continue _fun37768 }
 1065331: case 96:
 1065332:                                     if(!r1) { _fun37768_ip = 104; continue _fun37768 }
 1065333: case 99:
 1065334:                                     r0 = 1;
 1065335:                                     return r0;
 1065336: case 104:
 1065337:                                     r1 = r3.localeCompare;
 1065338:                                     r1 = r1.bind(r3)(r2);
 1065339:                                     return r1;
 1065340:                                 }
 1065341:                             };
 1065342:                             r1 = r3.bind(r2)(r1);
 1065343:                             r1 = _closure1_slot5;
 1065344:                             r1 = r1.bind(r0)(r2);
 1065345:                             return r0;
 1065346:                         };
 1065347:                         r1 = r2.bind(r3)(r1);
 1065348:                         r0 = undefined;
 1065349:                         return r0;
 1065350:                     };
 1065351:                     r16 = r15.bind(r21)(r12, r13);
 1065352:                     _closure1_slot9 = r16;
 1065353:                     r15 = r21.useEffect;
 1065354:                     r13 = new Array(1);
 1065355:                     r13[0] = r16;
 1065356:                     r12 = function() { // Environment: r39
 1065357:                         r1 = _closure1_slot9;
 1065358:                         r0 = undefined;
 1065359:                         r1 = r1.bind(r0)();
 1065360:                         return r0;
 1065361:                     };
 1065362:                     r12 = r15.bind(r21)(r12, r13);
 1065363:                     r12 = r14.getRecording;
 1065364:                     r13 = r12.bind(r4)(r17, r25);
 1065365:                     _closure1_slot10 = r13;
 1065366:                     r3 = null;
 1065367:                     r5 = r13 == r3;
 1065368:                     r15 = undefined;
 1065369:                     if(r5) { _fun18371_ip = 699; continue _fun18371 }
 1065370: case 694:
~~~

## Function: readLines2

Occurrences: 1

### Occurrence 1: pseudo-source line 1063254

~~~text
 1063246:                     };
 1063247:                     return r1;
 1063248:                 };
 1063249:                 r1 = this;
 1063250:                 r2 = r3.bind(r0)(r2, r1, r4);
 1063251:                 return r2;
 1063252:             };
 1063253:             var _closure0_slot39 = r1;
 1063254:             r6 = async function(a0, a1, a2) { // Original name: readLines2, environment: r2
 1063255:                 r0 = undefined;
 1063256:                 r1 = undefined;
 1063257:                 r1 = arguments;
 1063258:                 r4 = r1;
 1063259:                 r3 = makeAsyncIterator;
 1063260:                 r2 = function* (a0, a1, a2) { // Original name: ?anon_0_readLines2, environment: r1
 1063261:                     r2 = a0;
 1063262:                     var _closure1_slot0 = r2;
 1063263:                     r2 = a1;
 1063264:                     var _closure1_slot1 = r2;
 1063265:                     r2 = a2;
 1063266:                     var _closure1_slot2 = r2;
 1063267:                     r0 = 0;
 1063268:                     var _closure1_slot5 = r0;
 1063269:                     var _closure1_slot8 = r0;
 1063270:                     var _closure1_slot7 = r0;
 1063271:                     r1 = function* (a0, a1, a2) { // Original name: ?anon_0_readLines2, environment: r1
 1063272:                         _fun34919: for(var _fun34919_ip = 0; ; ) switch(_fun34919_ip) {
 1063273: case 0:
 1063274:                             r0 = _closure1_slot8;
 1063275:                             r2 = r0;
 1063276:                             r4 = 2;
 1063277:                             if(!(r0 !== r4)) { _fun34919_ip = 840; continue _fun34919 }
 1063278: case 20:
 1063279:                             r0 = a1;
 1063280:                             r3 = a0;
 1063281:                             r19 = r2;
 1063282:                             r7 = 3;
 1063283:                             r5 = 1;
 1063284:                             r18 = 0;
 1063285:                             r17 = undefined;
 1063286:                             r16 = false;
 1063287:                             r15 = '';
 1063288:                             r14 = null;
 1063289:                             r13 = '\n';
 1063290:                             r11 = 262144;
 1063291:                             r10 = global;
 1063292:                             r9 = 'utf-8';
 1063293:                             r8 = true;
 1063294:                             if(!(r19 !== r7)) { _fun34919_ip = 810; continue _fun34919 }
 1063295: case 75: // try_start_0
 1063296:                             r2 = r4;
 1063297:                             _closure1_slot8 = r4;
 1063298:                             r19 = _closure1_slot5;
 1063299:                             if(!(r18 !== r19)) { _fun34919_ip = 230; continue _fun34919 }
 1063300: case 93:
 1063301:                             if(!(r5 !== r19)) { _fun34919_ip = 199; continue _fun34919 }
 1063302: case 97:
 1063303:                             if(!(r3 !== r5)) { _fun34919_ip = 190; continue _fun34919 }
 1063304: case 101:
 1063305:                             if(!(r3 !== r4)) { _fun34919_ip = 149; continue _fun34919 }
 1063306: case 105:
 1063307:                             r19 = _closure1_slot4;
 1063308:                             _env_r19_slot11 = r0;
 1063309:                             r20 = _env_r19_slot11;
 1063310:                             if(r20) { _fun34919_ip = 710; continue _fun34919 }
 1063311: case 123:
 1063312:                             r20 = _env_r19_slot2;
 1063313:                             r20 = r20.offset;
 1063314:                             r19 = _env_r19_slot3;
 1063315:                             if(!(!(r20 < r19))) { _fun34919_ip = 434; continue _fun34919 }
 1063316: case 144:
 1063317:                             _fun34919_ip = 710; continue _fun34919;
 1063318: case 149:
 1063319:                             _closure1_slot7 = r18;
 1063320:                             r19 = _closure1_slot4;
 1063321:                             r20 = _env_r19_slot2;
 1063322:                             r19 = r20.close;
 1063323:                             r19 = r19.bind(r20)();
 1063324:                             r2 = r7;
 1063325:                             _closure1_slot8 = r7;
 1063326: case 178: // try_end0
 1063327:                             r19 = {'value': null, 'done': true};
 1063328:                             r19[0] = r0;
 1063329:                             return r19;
 1063330: case 190: // try_start_1
 1063331:                             r2 = r7;
 1063332:                             _closure1_slot8 = r7;
 1063333:                             throw r0;
 1063334: case 199:
 1063335:                             r20 = _closure1_slot4;
 1063336:                             r19 = _closure1_slot6;
 1063337:                             r6 = r19;
 1063338:                             _closure1_slot7 = r18;
 1063339:                             r21 = _env_r20_slot2;
 1063340:                             r20 = r21.close;
 1063341:                             r20 = r20.bind(r21)();
 1063342:                             throw r19;
 1063343: case 230:
 1063344:                             if(!(r3 !== r5)) { _fun34919_ip = 766; continue _fun34919 }
 1063345: case 237:
 1063346:                             if(!(r3 !== r4)) { _fun34919_ip = 747; continue _fun34919 }
 1063347: case 244:
 1063348:                             var _closure1_slot4 = r21;
 1063349:                             r20 = _closure1_slot0;
 1063350:                             r19 = _closure1_slot1;
 1063351:                             var _closure2_slot0 = r19;
 1063352:                             r19 = _closure1_slot2;
 1063353:                             var _closure2_slot1 = r19;
 1063354:                             var _closure2_slot2 = r17;
 1063355:                             var _closure2_slot3 = r17;
 1063356:                             var _closure2_slot4 = r17;
 1063357:                             var _closure2_slot5 = r17;
 1063358:                             var _closure2_slot6 = r17;
 1063359:                             var _closure2_slot7 = r17;
 1063360:                             var _closure2_slot8 = r17;
 1063361:                             var _closure2_slot9 = r17;
 1063362:                             var _closure2_slot10 = r17;
 1063363:                             var _closure2_slot11 = r17;
 1063364:                             r19 = _closure0_slot27;
 1063365:                             r22 = r19.File;
 1063366:                             r19 = _closure0_slot21;
 1063367:                             r19 = r19.toFileUri;
 1063368:                             r25 = r19.bind(r17)(r20);
 1063369:                             r20 = Object.create(r22.prototype);
 1063370:                             r26 = r20;
 1063371:                             r19 = new r27[r22](r26, r25);
 1063372:                             r20 = r19 instanceof Object ? r19 : r20;
 1063373:                             r19 = r20.open;
 1063374:                             r19 = r19.bind(r20)();
 1063375:                             _closure2_slot2 = r19;
 1063376:                             _closure1_slot7 = r5;
 1063377:                             r20 = r19.size;
 1063378:                             _closure2_slot3 = r20;
 1063379:                             _closure2_slot4 = r11;
 1063380:                             _closure2_slot5 = r15;
 1063381:                             r22 = r10.TextDecoder;
 1063382:                             r23 = Object.create(r22.prototype);
 1063383:                             r26 = r23;
 1063384:                             r25 = r9;
 1063385:                             r22 = new r27[r22](r26, r25);
 1063386:                             r22 = r22 instanceof Object ? r22 : r23;
 1063387:                             _closure2_slot6 = r22;
 1063388:                             _closure2_slot7 = r8;
 1063389:                             r19 = r19.offset;
 1063390:                             if(!(r19 < r20)) { _fun34919_ip = 710; continue _fun34919 }
 1063391: case 434:
 1063392:                             r19 = _closure1_slot4;
 1063393:                             r22 = _env_r19_slot2;
 1063394:                             r21 = r22.readBytesSync;
 1063395:                             r20 = _env_r19_slot4;
 1063396:                             r20 = r21.bind(r22)(r20);
 1063397:                             _env_r19_slot8 = r20;
 1063398:                             r19 = _env_r19_slot8;
 1063399:                             r19 = r19.length;
 1063400:                             if(!(r19 !== r18)) { _fun34919_ip = 710; continue _fun34919 }
 1063401: case 477:
 1063402:                             r19 = _closure1_slot4;
 1063403:                             r23 = _env_r19_slot6;
 1063404:                             r22 = r23.decode;
 1063405:                             r21 = _env_r19_slot8;
 1063406:                             r20 = {'stream': true};
 1063407:                             r20 = r22.bind(r23)(r21, r20);
 1063408:                             _env_r19_slot9 = r20;
 1063409:                             r21 = _env_r19_slot5;
 1063410:                             r20 = _env_r19_slot9;
 1063411:                             r21 = r21 + r20;
 1063412:                             r20 = r21.split;
 1063413:                             r20 = r20.bind(r21)(r13);
 1063414:                             _env_r19_slot10 = r20;
 1063415:                             r20 = _env_r19_slot2;
 1063416:                             r20 = r20.offset;
 1063417:                             r19 = _env_r19_slot3;
 1063418:                             if(!(r20 !== r19)) { _fun34919_ip = 598; continue _fun34919 }
 1063419: case 555:
 1063420:                             r19 = _closure1_slot4;
 1063421:                             r20 = _env_r19_slot10;
 1063422:                             r19 = r20.pop;
 1063423:                             r19 = r19.bind(r20)();
 1063424:                             var _closure1_slot3 = r19;
 1063425:                             if(!(r19 == r14)) { _fun34919_ip = 584; continue _fun34919 }
 1063426: case 580:
 1063427:                             _closure1_slot3 = r15;
 1063428: case 584:
 1063429:                             r19 = _closure1_slot4;
 1063430:                             r20 = _closure1_slot3;
 1063431:                             _env_r19_slot5 = r20;
 1063432:                             _fun34919_ip = 609; continue _fun34919;
 1063433: case 598:
 1063434:                             r20 = _closure1_slot4;
 1063435:                             _env_r20_slot5 = r15;
 1063436:                             r19 = r20;
 1063437: case 609:
 1063438:                             r20 = _env_r19_slot0;
 1063439:                             if(!r20) { _fun34919_ip = 641; continue _fun34919 }
 1063440: case 616:
 1063441:                             r20 = _env_r19_slot7;
 1063442:                             if(!r20) { _fun34919_ip = 641; continue _fun34919 }
 1063443: case 623:
 1063444:                             _env_r19_slot7 = r16;
 1063445:                             r20 = _env_r19_slot10;
 1063446:                             r19 = r20.shift;
 1063447:                             r19 = r19.bind(r20)();
 1063448: case 641:
 1063449:                             r22 = _closure1_slot4;
 1063450:                             r21 = _env_r22_slot1;
 1063451:                             r20 = _env_r22_slot10;
 1063452:                             r19 = {'offset': null, 'size': null};
 1063453:                             r23 = _env_r22_slot2;
 1063454:                             r23 = r23.offset;
 1063455:                             r19[0] = r23;
 1063456:                             r22 = _env_r22_slot3;
 1063457:                             r19[1] = r22;
 1063458:                             r20 = r21.bind(r17)(r20, r19);
 1063459:                             _closure1_slot5 = r4;
 1063460:                             r2 = r5;
 1063461:                             _closure1_slot8 = r5;
 1063462: case 698: // try_end1
 1063463:                             r19 = {'value': null, 'done': false};
 1063464:                             r19[0] = r20;
 1063465:                             return r19;
 1063466: case 710: // try_start_2
 1063467:                             _closure1_slot7 = r18;
 1063468:                             r19 = _closure1_slot4;
 1063469:                             r20 = _env_r19_slot2;
 1063470:                             r19 = r20.close;
 1063471:                             r19 = r19.bind(r20)();
 1063472:                             r2 = r7;
 1063473:                             _closure1_slot8 = r7;
 1063474: case 739: // try_end2
 1063475:                             r19 = {'value': undefined, 'done': true};
 1063476:                             return r19;
 1063477: case 747: // try_start_3
 1063478:                             r2 = r7;
 1063479:                             _closure1_slot8 = r7;
 1063480: case 754: // try_end3
 1063481:                             r19 = {'value': null, 'done': true};
 1063482:                             r19[0] = r0;
 1063483:                             return r19;
 1063484: case 766: // try_start_4
 1063485:                             r2 = r7;
 1063486:                             _closure1_slot8 = r7;
 1063487:                             throw r0;
 1063488: case 775: // try_end4 // catch_target0 // catch_target1 // catch_target2 // catch_target3 // catch_target4
 1063489:                             CatchBlockStart(arg_register=19);
 1063490:                             r6 = r19;
 1063491:                             var _closure1_slot6 = r19;
 1063492:                             r19 = _closure1_slot7;
 1063493:                             if(!(r18 !== r19)) { _fun34919_ip = 801; continue _fun34919 }
 1063494: case 792:
 1063495:                             _closure1_slot5 = r5;
 1063496:                             _fun34919_ip = 75; continue _fun34919;
 1063497: case 801:
 1063498:                             r2 = r7;
 1063499:                             _closure1_slot8 = r7;
 1063500:                             throw r6;
 1063501: case 810:
 1063502:                             if(!(r3 !== r5)) { _fun34919_ip = 838; continue _fun34919 }
 1063503: case 814:
 1063504:                             if(!(r3 !== r4)) { _fun34919_ip = 826; continue _fun34919 }
 1063505: case 818:
 1063506:                             r3 = {'value': undefined, 'done': true};
 1063507:                             return r3;
 1063508: case 826:
 1063509:                             r3 = {'value': null, 'done': true};
 1063510:                             r3[0] = r0;
 1063511:                             return r3;
 1063512: case 838:
 1063513:                             throw r0;
 1063514: case 840:
 1063515:                             r0 = 3;
 1063516:                             r2 = r0;
 1063517:                             _closure1_slot8 = r0;
 1063518:                             r25 = 'Generator functions may not be called on executing generators';
 1063519:                             r0 = throwTypeError(r26);
 1063520:                         }
 1063521:                     };
 1063522:                     return r1;
 1063523:                 };
 1063524:                 r1 = this;
 1063525:                 r1 = r3.bind(r0)(r2, r1, r4);
 1063526:                 return r1;
 1063527:             };
 1063528:             var _closure0_slot40 = r6;
 1063529:             r1 = async function(a0, a1, a2, a3) { // Original name: sqlite, environment: r2
 1063530:                 r0 = undefined;
 1063531:                 r2 = undefined;
 1063532:                 r2 = arguments;
 1063533:                 r4 = r2;
 1063534:                 r3 = makeAsyncIterator;
 1063535:                 r2 = function* (a0, a1, a2, a3) { // Original name: ?anon_2_sqlite, environment: r2
 1063536:                     r2 = a0;
 1063537:                     var _closure1_slot0 = r2;
 1063538:                     r2 = a1;
 1063539:                     var _closure1_slot1 = r2;
 1063540:                     r2 = a2;
 1063541:                     var _closure1_slot2 = r2;
 1063542:                     r2 = a3;
 1063543:                     var _closure1_slot3 = r2;
 1063544:                     r0 = 0;
 1063545:                     var _closure1_slot8 = r0;
 1063546:                     var _closure1_slot9 = r0;
 1063547:                     var _closure1_slot7 = r0;
 1063548:                     r1 = function* (a0, a1, a2, a3) { // Original name: ?anon_2_sqlite, environment: r1
 1063549:                         _fun34920: for(var _fun34920_ip = 0; ; ) switch(_fun34920_ip) {
 1063550: case 0:
 1063551:                             r0 = _closure1_slot9;
 1063552:                             r2 = r0;
 1063553:                             r4 = 2;
 1063554:                             if(!(r0 !== r4)) { _fun34920_ip = 1687; continue _fun34920 }
 1063555: case 20:
 1063556:                             r0 = a1;
 1063557:                             r3 = a0;
 1063558:                             r29 = r2;
 1063559:                             r7 = 3;
 1063560:                             r5 = 1;
 1063561:                             r28 = 0;
 1063562:                             r26 = undefined;
 1063563:                             r25 = 'PRAGMA mmap_size=268435456;';
 1063564:                             r24 = 4;
 1063565:                             r23 = global;
 1063566:                             r22 = 'failed sqlite';
 1063567:                             r21 = 'detailsScreen.alerts.failedToExport.title';
 1063568:                             r20 = 'detailsScreen.alerts.failedToExport.message';
 1063569:                             r19 = 5;
 1063570:                             r18 = 'CREATE TABLE IF NOT EXISTS StudyMetadata (title TEXT, description TEXT, asked TEXT, optional BOOLEAN, value TEXT);';
 1063571:                             r17 = '/';
 1063572:                             r16 = 'utf8';
 1063573:                             r15 = 6;
 1063574:                             r14 = 7;
 1063575:                             r13 = ', ';
 1063576:                             r12 = ';';
 1063577:                             r11 = 'INSERT INTO Tags VALUES ';
 1063578:                             r10 = 'CREATE TABLE IF NOT EXISTS Tags (tag TEXT);';
 1063579:                             r9 = null;
 1063580:                             r8 = 'INSERT INTO StudyMetadata VALUES ';
 1063581:                             if(!(r29 !== r7)) { _fun34920_ip = 1657; continue _fun34920 }
 1063582: case 113: // try_start_0
 1063583:                             r2 = r4;
 1063584:                             _closure1_slot9 = r4;
 1063585:                             r29 = _closure1_slot8;
 1063586:                             if(!(r28 !== r29)) { _fun34920_ip = 1348; continue _fun34920 }
 1063587: case 131:
 1063588:                             if(!(r5 !== r29)) { _fun34920_ip = 1317; continue _fun34920 }
 1063589: case 138:
 1063590:                             if(!(r4 !== r29)) { _fun34920_ip = 1158; continue _fun34920 }
 1063591: case 145:
 1063592:                             if(!(r7 !== r29)) { _fun34920_ip = 1063; continue _fun34920 }
 1063593: case 152:
 1063594:                             if(!(r24 !== r29)) { _fun34920_ip = 568; continue _fun34920 }
 1063595: case 159:
 1063596:                             if(!(r19 !== r29)) { _fun34920_ip = 470; continue _fun34920 }
 1063597: case 166:
 1063598:                             if(!(r15 !== r29)) { _fun34920_ip = 277; continue _fun34920 }
 1063599: case 170:
 1063600:                             if(!(r3 !== r5)) { _fun34920_ip = 268; continue _fun34920 }
 1063601: case 174:
 1063602:                             if(!(r3 !== r4)) { _fun34920_ip = 227; continue _fun34920 }
 1063603: case 178:
 1063604:                             _closure1_slot7 = r28;
 1063605:                             r29 = _closure1_slot4;
 1063606:                             r30 = _env_r29_slot4;
 1063607:                             r29 = r30.close;
 1063608:                             r29 = r29.bind(r30)();
 1063609:                             r29 = _closure1_slot4;
 1063610:                             r30 = _env_r29_slot1;
 1063611:                             r2 = r7;
 1063612:                             _closure1_slot9 = r7;
 1063613: case 215: // try_end0
 1063614:                             r29 = {'value': null, 'done': true};
 1063615:                             r29[0] = r30;
 1063616:                             return r29;
 1063617: case 227: // try_start_1
 1063618:                             _closure1_slot7 = r28;
 1063619:                             r29 = _closure1_slot4;
 1063620:                             r30 = _env_r29_slot4;
 1063621:                             r29 = r30.close;
 1063622:                             r29 = r29.bind(r30)();
 1063623:                             r2 = r7;
 1063624:                             _closure1_slot9 = r7;
 1063625: case 256: // try_end1
 1063626:                             r29 = {'value': null, 'done': true};
 1063627:                             r29[0] = r0;
 1063628:                             return r29;
 1063629: case 268: // try_start_2
 1063630:                             r2 = r7;
 1063631:                             _closure1_slot9 = r7;
 1063632:                             throw r0;
 1063633: case 277:
 1063634:                             if(!(r3 !== r5)) { _fun34920_ip = 461; continue _fun34920 }
 1063635: case 284:
 1063636:                             if(!(r3 !== r4)) { _fun34920_ip = 420; continue _fun34920 }
 1063637: case 291:
 1063638:                             r29 = _closure1_slot4;
 1063639:                             r32 = _closure1_slot5;
 1063640:                             _env_r29_slot14 = r0;
 1063641:                             r33 = r23.JSON;
 1063642:                             r31 = r33.parse;
 1063643:                             r30 = _env_r29_slot14;
 1063644:                             r30 = r31.bind(r33)(r30);
 1063645:                             _env_r29_slot15 = r30;
 1063646:                             r33 = _env_r29_slot15;
 1063647:                             r31 = r33.map;
 1063648:                             r30 = function(a0) {
 1063649:                                 _fun37765: for(var _fun37765_ip = 0; ; ) switch(_fun37765_ip) {
 1063650: case 0:
 1063651:                                     r2 = a0;
 1063652:                                     r6 = r2.title;
 1063653:                                     r0 = null;
 1063654:                                     r1 = r6 == r0;
 1063655:                                     r10 = 'NULL';
 1063656:                                     r9 = r10;
 1063657:                                     if(r1) { _fun37765_ip = 105; continue _fun37765 }
 1063658: case 24:
 1063659:                                     r3 = global;
 1063660:                                     r5 = r3.Array;
 1063661:                                     r4 = r5.isArray;
 1063662:                                     r4 = r4.bind(r5)(r6);
 1063663:                                     if(r4) { _fun37765_ip = 68; continue _fun37765 }
 1063664: case 45:
 1063665:                                     r4 = r3.HermesInternal;
 1063666:                                     r5 = r4.concat;
 1063667:                                     r4 = '"';
 1063668:                                     r9 = r5.bind(r4)(r6, r4);
 1063669:                                     _fun37765_ip = 105; continue _fun37765;
 1063670: case 68:
 1063671:                                     r5 = r3.JSON;
 1063672:                                     r4 = r5.stringify;
 1063673:                                     r5 = r4.bind(r5)(r6);
 1063674:                                     r3 = r3.HermesInternal;
 1063675:                                     r4 = r3.concat;
 1063676:                                     r3 = '"';
 1063677:                                     r9 = r4.bind(r3)(r5, r3);
 1063678: case 105:
 1063679:                                     r6 = r2.description;
 1063680:                                     r1 = r6 == r0;
 1063681:                                     r8 = r10;
 1063682:                                     if(r1) { _fun37765_ip = 201; continue _fun37765 }
 1063683: case 120:
 1063684:                                     r3 = global;
~~~

## Function: writeTagsCsv

Occurrences: 1

### Occurrence 1: pseudo-source line 685234

~~~text
  685226: case 64:
  685227:                     r2 = 'Result';
  685228:                     r1 = r3 === r2;
  685229: case 72:
  685230:                     return r1;
  685231:                 }
  685232:             };
  685233:             r6['checkReserved'] = r17;
  685234:             r17 = async function(a0, a1) { // Original name: writeTagsCsv, environment: r4
  685235:                 r0 = undefined;
  685236:                 r1 = undefined;
  685237:                 r1 = arguments;
  685238:                 r4 = r1;
  685239:                 r3 = makeAsyncIterator;
  685240:                 r2 = function* (a0, a1) { // Original name: ?anon_2_writeTagsCsv, environment: r1
  685241:                     r2 = a0;
  685242:                     var _closure1_slot0 = r2;
  685243:                     r2 = a1;
  685244:                     var _closure1_slot1 = r2;
  685245:                     r0 = 0;
  685246:                     var _closure1_slot4 = r0;
  685247:                     var _closure1_slot3 = r0;
  685248:                     r1 = function* (a0, a1) { // Original name: ?anon_2_writeTagsCsv, environment: r1
  685249:                         _fun32878: for(var _fun32878_ip = 0; ; ) switch(_fun32878_ip) {
  685250: case 0:
  685251:                             r0 = _closure1_slot3;
  685252:                             r2 = r0;
  685253:                             r4 = 2;
  685254:                             if(!(r0 !== r4)) { _fun32878_ip = 367; continue _fun32878 }
  685255: case 20:
  685256:                             r0 = a1;
  685257:                             r3 = a0;
  685258:                             r5 = r2;
  685259:                             r6 = 3;
  685260:                             if(!(r5 !== r6)) { _fun32878_ip = 334; continue _fun32878 }
  685261: case 39: // try_start_0
  685262:                             r2 = r4;
  685263:                             _closure1_slot3 = r4;
  685264:                             r5 = _closure1_slot4;
  685265:                             r8 = 0;
  685266:                             if(!(r8 !== r5)) { _fun32878_ip = 95; continue _fun32878 }
  685267: case 56:
  685268:                             r5 = 1;
  685269:                             if(!(r3 !== r5)) { _fun32878_ip = 86; continue _fun32878 }
  685270: case 63:
  685271:                             if(!(r3 === r4)) { _fun32878_ip = 173; continue _fun32878 }
  685272: case 67:
  685273:                             r2 = r6;
  685274:                             _closure1_slot3 = r6;
  685275: case 74: // try_end0
  685276:                             r5 = {'value': null, 'done': true};
  685277:                             r5[0] = r0;
  685278:                             return r5;
  685279: case 86: // try_start_1
  685280:                             r2 = r6;
  685281:                             _closure1_slot3 = r6;
  685282:                             throw r0;
  685283: case 95:
  685284:                             r5 = 1;
  685285:                             if(!(r3 !== r5)) { _fun32878_ip = 314; continue _fun32878 }
  685286: case 105:
  685287:                             if(!(r3 !== r4)) { _fun32878_ip = 295; continue _fun32878 }
  685288: case 112:
  685289:                             r7 = _closure1_slot0;
  685290:                             r13 = _closure1_slot1;
  685291:                             r9 = r7.tags;
  685292:                             var _closure1_slot2 = r9;
  685293:                             r7 = null;
  685294:                             if(!(r9 == r7)) { _fun32878_ip = 143; continue _fun32878 }
  685295: case 135:
  685296:                             r7 = new Array(0);
  685297:                             _closure1_slot2 = r7;
  685298: case 143:
  685299:                             r10 = _closure1_slot2;
  685300:                             r9 = r10.filter;
  685301:                             r7 = undefined;
  685302:                             r7 = function(a0) { // Environment: r7
  685303:                                 _fun36680: for(var _fun36680_ip = 0; ; ) switch(_fun36680_ip) {
  685304: case 0:
  685305:                                     r3 = a0;
  685306:                                     r2 = r3.startsWith;
  685307:                                     r1 = 'studyName:';
  685308:                                     r1 = r2.bind(r3)(r1);
  685309:                                     if(r1) { _fun36680_ip = 28; continue _fun36680 }
  685310: case 20:
  685311:                                     r2 = 'To Upload';
  685312:                                     r1 = r3 === r2;
  685313: case 28:
  685314:                                     if(r1) { _fun36680_ip = 39; continue _fun36680 }
  685315: case 31:
  685316:                                     r2 = 'Uploaded';
  685317:                                     r1 = r3 === r2;
  685318: case 39:
  685319:                                     if(r1) { _fun36680_ip = 50; continue _fun36680 }
  685320: case 42:
  685321:                                     r2 = 'Story';
  685322:                                     r1 = r3 === r2;
  685323: case 50:
  685324:                                     if(r1) { _fun36680_ip = 61; continue _fun36680 }
  685325: case 53:
  685326:                                     r2 = 'Stream';
  685327:                                     r1 = r3 === r2;
  685328: case 61:
  685329:                                     if(r1) { _fun36680_ip = 72; continue _fun36680 }
  685330: case 64:
  685331:                                     r2 = 'Result';
  685332:                                     r1 = r3 === r2;
  685333: case 72:
  685334:                                     r0 = !r1;
  685335:                                     return r0;
  685336:                                 }
  685337:                             };
  685338:                             r12 = r9.bind(r10)(r7);
  685339:                             r7 = r12.length;
  685340:                             if(!(!(r7 > r8))) { _fun32878_ip = 188; continue _fun32878 }
  685341: case 173:
  685342:                             r2 = r6;
  685343:                             _closure1_slot3 = r6;
  685344: case 180: // try_end1
  685345:                             r7 = {'value': undefined, 'done': true};
  685346:                             return r7;
  685347: case 188: // try_start_2
  685348:                             r7 = _closure0_slot16;
  685349:                             r7 = r7.default;
  685350:                             r11 = r7.fs;
  685351:                             r10 = r11.writeFile;
  685352:                             r7 = global;
  685353:                             r7 = r7.HermesInternal;
  685354:                             r9 = r7.concat;
  685355:                             r8 = '/Tags.csv';
  685356:                             r7 = '';
  685357:                             r9 = r9.bind(r7)(r13, r8);
  685358:                             r8 = r12.join;
  685359:                             r7 = '\n';
  685360:                             r8 = r8.bind(r12)(r7);
  685361:                             r7 = 'tag\n';
  685362:                             r8 = r7 + r8;
  685363:                             r7 = 'utf8';
  685364:                             r7 = r10.bind(r11)(r9, r8, r7);
  685365:                             _closure1_slot4 = r5;
  685366:                             r2 = r5;
  685367:                             _closure1_slot3 = r5;
  685368: case 283: // try_end2
  685369:                             r5 = {'value': null, 'done': false};
  685370:                             r5[0] = r7;
  685371:                             return r5;
  685372: case 295: // try_start_3
  685373:                             r2 = r6;
  685374:                             _closure1_slot3 = r6;
  685375: case 302: // try_end3
  685376:                             r5 = {'value': null, 'done': true};
  685377:                             r5[0] = r0;
  685378:                             return r5;
  685379: case 314: // try_start_4
  685380:                             r2 = r6;
  685381:                             _closure1_slot3 = r6;
  685382:                             throw r0;
  685383: case 323: // try_end4 // catch_target0 // catch_target1 // catch_target2 // catch_target3 // catch_target4
  685384:                             CatchBlockStart(arg_register=5);
  685385:                             r2 = r6;
  685386:                             _closure1_slot3 = r6;
  685387:                             throw r5;
  685388: case 334:
  685389:                             r5 = 1;
  685390:                             if(!(r3 !== r5)) { _fun32878_ip = 365; continue _fun32878 }
  685391: case 341:
  685392:                             if(!(r3 !== r4)) { _fun32878_ip = 353; continue _fun32878 }
  685393: case 345:
  685394:                             r3 = {'value': undefined, 'done': true};
  685395:                             return r3;
  685396: case 353:
  685397:                             r3 = {'value': null, 'done': true};
  685398:                             r3[0] = r0;
  685399:                             return r3;
  685400: case 365:
  685401:                             throw r0;
  685402: case 367:
  685403:                             r0 = 3;
  685404:                             r2 = r0;
  685405:                             _closure1_slot3 = r0;
  685406:                             r16 = 'Generator functions may not be called on executing generators';
  685407:                             r0 = throwTypeError(r17);
  685408:                         }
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
  685427:             r15 = 'titleTextStyle';
  685428:             r15 = r17.bind(r18)(r6, r15, r16);
  685429:             r6['BetaBadge'] = r14;
  685430:             r14 = function() { // Original name: OffBadge, environment: r4
  685431:                 r1 = _closure0_slot23;
  685432:                 r3 = r1.jsx;
  685433:                 r2 = _closure0_slot34;
  685434:                 r1 = {'accentColor': null, 'text': 'Off'};
  685435:                 r4 = _closure0_slot10;
  685436:                 r4 = r4.default;
  685437:                 r4 = r4.lightgrey1;
  685438:                 r1[0] = r4;
  685439:                 r0 = undefined;
  685440:                 r1 = r3.bind(r0)(r2, r1);
  685441:                 return r1;
  685442:             };
  685443:             r6['OffBadge'] = r14;
  685444:             r14 = function() { // Original name: OnBadge, environment: r4
  685445:                 r1 = _closure0_slot23;
  685446:                 r3 = r1.jsx;
  685447:                 r2 = _closure0_slot34;
  685448:                 r1 = {'accentColor': null, 'text': 'On'};
  685449:                 r4 = _closure0_slot10;
  685450:                 r4 = r4.default;
  685451:                 r4 = r4.lightgrey1;
  685452:                 r1[0] = r4;
  685453:                 r0 = undefined;
  685454:                 r1 = r3.bind(r0)(r2, r1);
  685455:                 return r1;
  685456:             };
  685457:             r6['OnBadge'] = r14;
  685458:             r14 = function(a0) { // Original name: SectionHeader, environment: r4
  685459:                 _fun15501: for(var _fun15501_ip = 0; ; ) switch(_fun15501_ip) {
  685460: case 0:
  685461:                     r2 = a0;
  685462:                     r16 = r2.title;
  685463:                     r17 = r2.icon;
  685464:                     r13 = r2.accentColor;
  685465:                     r12 = r2.beta;
  685466:                     r10 = r2.proBadge;
  685467:                     r9 = r2.onBadge;
  685468:                     r7 = r2.offBadge;
  685469:                     r19 = r2.style;
  685470:                     r8 = _closure0_slot23;
  685471:                     r4 = r8.jsxs;
  685472:                     r11 = _closure0_slot8;
  685473:                     r3 = r11.View;
  685474:                     r2 = {'style': null, 'children': null};
  685475:                     r5 = {'flexDirection': 'row', 'alignItems': 'center', 'paddingLeft': 20, 'paddingVertical': 15, 'backgroundColor': null};
  685476:                     r15 = _closure0_slot10;
  685477:                     r15 = r15.default;
  685478:                     r15 = r15.white;
  685479:                     r5[4] = r15;
  685480:                     r20 = r5;
  685481:                     r14 = copyDataProperties(r21, r20);
  685482:                     r2[0] = r5;
  685483:                     r15 = r8.jsx;
  685484:                     r5 = _closure0_slot1;
  685485:                     r14 = r5.default;
  685486:                     r5 = {'name': null, 'size': 20, 'color': null};
  685487:                     r5[0] = r17;
  685488:                     r5[2] = r13;
  685489:                     r1 = undefined;
  685490:                     r14 = r15.bind(r1)(r14, r5);
  685491:                     r5 = new Array(6);
  685492:                     r5[0] = r14;
  685493:                     r15 = r8.jsx;
  685494:                     r14 = r11.Text;
  685495:                     r11 = {'style': null, 'children': null};
  685496:                     r17 = {};
  685497:                     r19 = _closure0_slot32;
  685498:                     r20 = r17;
  685499:                     r18 = copyDataProperties(r21, r20);
  685500:                     r0 = 5;
  685501:                     r17['paddingLeft'] = r0;
  685502:                     r17['color'] = r13;
  685503:                     r11[0] = r17;
  685504:                     r11[1] = r16;
  685505:                     r11 = r15.bind(r1)(r14, r11);
  685506:                     r5[1] = r11;
  685507:                     r11 = r8.jsx;
  685508:                     r8 = _closure0_slot33;
  685509:                     r6 = {'accentColor': null};
  685510:                     r6[0] = r13;
  685511:                     r11 = r11.bind(r1)(r8, r6);
  685512:                     r8 = null;
  685513:                     if(!r12) { _fun15501_ip = 252; continue _fun15501 }
  685514: case 249:
  685515:                     r8 = r11;
  685516: case 252:
  685517:                     r5[2] = r8;
  685518:                     r8 = null;
  685519:                     if(!r10) { _fun15501_ip = 264; continue _fun15501 }
  685520: case 261:
  685521:                     r8 = r10;
  685522: case 264:
  685523:                     r5[3] = r8;
  685524:                     r8 = null;
  685525:                     if(!r9) { _fun15501_ip = 276; continue _fun15501 }
  685526: case 273:
  685527:                     r8 = r9;
  685528: case 276:
  685529:                     r5[4] = r8;
  685530:                     r6 = null;
  685531:                     if(!r7) { _fun15501_ip = 288; continue _fun15501 }
  685532: case 285:
  685533:                     r6 = r7;
  685534: case 288:
  685535:                     r5[5] = r6;
  685536:                     r2[1] = r5;
  685537:                     r2 = r4.bind(r1)(r3, r2);
  685538:                     return r2;
  685539:                 }
  685540:             };
  685541:             r6['SectionHeader'] = r14;
  685542:             r6['NewBadge'] = r13;
  685543:             r13 = function(a0) { // Original name: getStudyMeta, environment: r4
  685544:                 _fun15503: for(var _fun15503_ip = 0; ; ) switch(_fun15503_ip) {
  685545: case 0:
  685546:                     r2 = _closure0_slot9;
  685547:                     r4 = r2.getActiveStudy;
  685548:                     r0 = undefined;
  685549:                     r3 = a0;
  685550:                     r5 = r4.bind(r0)(r3);
  685551:                     r1 = null;
  685552:                     if(!(r5 != r1)) { _fun15503_ip = 199; continue _fun15503 }
  685553: case 32:
  685554:                     r3 = r2.decodeConfig;
  685555:                     r2 = r5.config;
  685556:                     r4 = r3.bind(r0)(r2, r1);
  685557:                     r2 = {'tags': null, 'studyInfo': null};
  685558:                     r6 = r5.studyName;
  685559:                     r3 = 'studyName:';
  685560:                     r6 = r3 + r6;
  685561:                     r3 = ['To Upload'];
  685562:                     r3[1] = r6;
  685563:                     r2[0] = r3;
  685564:                     r3 = {'studyId': null, 'fileName': null, 'fileFormat': null, 'resampling': null, 'numericDownsampling': null, 'numericDownsamplingAbs': null, 'categoricalDownsampling': null, 'upsampling': null, 'parquetPrecision': null, 'parquetCompression': null};
  685565:                     r5 = r5.studyId;
  685566:                     r3[0] = r5;
  685567:                     r5 = r4.fileName;
  685568:                     r3[1] = r5;
  685569:                     r5 = r4.fileFormat;
  685570:                     r3[2] = r5;
  685571:                     r5 = r4.resampling;
  685572:                     r3[3] = r5;
  685573:                     r5 = r4.numericDownsampling;
  685574:                     r3[4] = r5;
  685575:                     r5 = r4.numericDownsamplingAbs;
  685576:                     r3[5] = r5;
  685577:                     r5 = r4.categoricalDownsampling;
  685578:                     r3[6] = r5;
  685579:                     r5 = r4.upsampling;
  685580:                     r3[7] = r5;
  685581:                     r5 = r4.parquetPrecision;
  685582:                     r3[8] = r5;
  685583:                     r4 = r4.parquetCompression;
  685584:                     r3[9] = r4;
  685585:                     r2[1] = r3;
  685586:                     return r2;
  685587: case 199:
  685588:                     r2 = {};
  685589:                     return r2;
  685590:                 }
  685591:             };
  685592:             r6['getStudyMeta'] = r13;
  685593:             r13 = function(a0) { // Original name: aggregateSamplingDiagnosis
  685594:                 r4 = a0;
~~~

## Function: zip

Occurrences: 3

### Occurrence 1: pseudo-source line 563106

~~~text
  563098:         r2 = a6;
  563099:         r4 = r2[r0];
  563100:         r0 = undefined;
  563101:         r4 = r3.bind(r0)(r4);
  563102:         var _closure0_slot0 = r4;
  563103:         r2 = r2[r1];
  563104:         r2 = r3.bind(r0)(r2);
  563105:         var _closure0_slot1 = r2;
  563106:         r2 = function(a0, a1) { // Original name: zipObject, environment: r1
  563107:             _fun13650: for(var _fun13650_ip = 0; ; ) switch(_fun13650_ip) {
  563108: case 0:
  563109:                 r4 = a0;
  563110:                 r3 = _closure0_slot1;
  563111:                 if(r4) { _fun13650_ip = 17; continue _fun13650 }
  563112: case 13:
  563113:                 r4 = new Array(0);
  563114: case 17:
  563115:                 r2 = a1;
  563116:                 if(r2) { _fun13650_ip = 27; continue _fun13650 }
  563117: case 23:
  563118:                 r2 = new Array(0);
  563119: case 27:
  563120:                 r1 = _closure0_slot0;
  563121:                 r0 = undefined;
  563122:                 r1 = r3.bind(r0)(r4, r2, r1);
  563123:                 return r1;
  563124:             }
  563125:         };
  563126:         r1 = a4;
  563127:         r1['exports'] = r2;
  563128:         return r0;
  563129:     };
  563130:     r3 = r8.bind(r2)(r3, r7, r6);
  563131:     r8 = r0.__d;
  563132:     r7 = 1537;
  563133:     r6 = new Array(0);
  563134:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
  563135:         r0 = undefined;
  563136:         r2 = function(a0, a1, a2) { // Original name: baseZipObject
  563137:             _fun13651: for(var _fun13651_ip = 0; ; ) switch(_fun13651_ip) {
  563138: case 0:
  563139:                 r10 = a0;
  563140:                 r9 = a1;
  563141:                 r8 = a2;
  563142:                 r7 = r10.length;
  563143:                 r6 = r9.length;
  563144:                 r5 = {};
  563145:                 r0 = 0;
  563146:                 r4 = r0 < r7;
  563147:                 r3 = undefined;
  563148:                 r2 = 1;
  563149:                 if(!r4) { _fun13651_ip = 70; continue _fun13651 }
  563150: case 35:
  563151:                 r4 = r0 < r6;
  563152:                 r1 = r0;
  563153:                 r12 = undefined;
  563154:                 if(!r4) { _fun13651_ip = 51; continue _fun13651 }
  563155: case 47:
  563156:                 r12 = r9[r1];
  563157: case 51:
  563158:                 r11 = r10[r1];
  563159:                 r11 = r8.bind(r3)(r5, r11, r12);
  563160:                 r0 = r1 + r2;
  563161:                 if(r0 < r7) { _fun13651_ip = 35; continue _fun13651 }
  563162: case 70:
  563163:                 return r5;
  563164:             }
  563165:         };
  563166:         r1 = a4;
  563167:         r1['exports'] = r2;
  563168:         return r0;
  563169:     };
  563170:     r3 = r8.bind(r2)(r3, r7, r6);
  563171:     r8 = r0.__d;
  563172:     r7 = 1538;
  563173:     r6 = [1477, 1486, 1476];
  563174:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
  563175:         r4 = a1;
  563176:         r2 = a5;
  563177:         r3 = a6;
  563178:         r5 = global;
  563179:         r8 = r5.Object;
  563180:         r7 = r8.defineProperty;
  563181:         r6 = '__esModule';
  563182:         r5 = {'value': true};
  563183:         r5 = r7.bind(r8)(r2, r6, r5);
  563184:         r0 = undefined;
  563185:         r2['numberToHumanSize'] = r0;
  563186:         r5 = r3[r0];
  563187:         r5 = r4.bind(r0)(r5);
  563188:         var _closure0_slot0 = r5;
  563189:         r5 = r3[r1];
  563190:         r5 = r4.bind(r0)(r5);
  563191:         var _closure0_slot1 = r5;
  563192:         r3 = r3[r2];
  563193:         r3 = r4.bind(r0)(r3);
  563194:         var _closure0_slot2 = r3;
  563195:         r3 = ['byte', 'kb', 'mb', 'gb', 'tb', 'pb', 'eb'];
  563196:         var _closure0_slot3 = r3;
  563197:         r1 = function(a0, a1, a2) { // Original name: numberToHumanSize, environment: r1
  563198:             _fun13652: for(var _fun13652_ip = 0; ; ) switch(_fun13652_ip) {
  563199: case 0:
  563200:                 r3 = a2;
  563201:                 r4 = _closure0_slot2;
  563202:                 r5 = r4.expandRoundMode;
  563203:                 r4 = r3.roundMode;
  563204:                 r2 = undefined;
  563205:                 r9 = r5.bind(r2)(r4);
  563206:                 r7 = _closure0_slot0;
  563207:                 r8 = r7.BigNumber;
  563208:                 r5 = Object.create(r8.prototype);
  563209:                 r16 = a1;
  563210:                 r17 = r5;
  563211:                 r4 = new r18[r8](r17, r16);
  563212:                 r5 = r4 instanceof Object ? r4 : r5;
  563213:                 r4 = r5.abs;
  563214:                 r12 = r4.bind(r5)();
  563215:                 r4 = r12.lt;
  563216:                 r1 = 1024;
  563217:                 r14 = r4.bind(r12)(r1);
  563218:                 r13 = _closure0_slot3;
  563219:                 r4 = r13.length;
  563220:                 r0 = 1;
  563221:                 r0 = r4 - r0;
  563222:                 r10 = r7.BigNumber;
  563223:                 r4 = global;
  563224:                 r11 = r4.Math;
  563225:                 r8 = r11.log;
  563226:                 r5 = r12.toNumber;
  563227:                 r5 = r5.bind(r12)();
  563228:                 r16 = r8.bind(r11)(r5);
  563229:                 r8 = Object.create(r10.prototype);
  563230:                 r17 = r8;
  563231:                 r5 = new r18[r10](r17, r16);
  563232:                 r10 = r5 instanceof Object ? r5 : r8;
  563233:                 r8 = r10.div;
  563234:                 r11 = r4.Math;
  563235:                 r5 = r11.log;
  563236:                 r5 = r5.bind(r11)(r1);
  563237:                 r10 = r8.bind(r10)(r5);
  563238:                 r8 = r10.integerValue;
  563239:                 r5 = r7.BigNumber;
  563240:                 r5 = r5.ROUND_DOWN;
  563241:                 r8 = r8.bind(r10)(r5);
  563242:                 r5 = r8.toNumber;
  563243:                 r10 = r5.bind(r8)();
  563244:                 r8 = r4.Math;
  563245:                 r5 = r8.min;
  563246:                 r5 = r5.bind(r8)(r0, r10);
  563247:                 if(r14) { _fun13652_ip = 333; continue _fun13652 }
  563248: case 229:
  563249:                 r8 = r7.BigNumber;
  563250:                 r6 = _closure0_slot1;
  563251:                 r10 = r6.roundNumber;
  563252:                 r7 = r12.div;
  563253:                 r11 = r4.Math;
  563254:                 r6 = r11.pow;
  563255:                 r6 = r6.bind(r11)(r1, r5);
  563256:                 r7 = r7.bind(r12)(r6);
  563257:                 r6 = {'significant': null, 'precision': null, 'roundMode': null};
  563258:                 r11 = r3.significant;
  563259:                 r6[0] = r11;
  563260:                 r11 = r3.precision;
  563261:                 r6[1] = r11;
  563262:                 r11 = r3.roundMode;
  563263:                 r6[2] = r11;
  563264:                 r16 = r10.bind(r2)(r7, r6);
  563265:                 r7 = Object.create(r8.prototype);
  563266:                 r17 = r7;
  563267:                 r6 = new r18[r8](r17, r16);
  563268:                 r8 = r6 instanceof Object ? r6 : r7;
  563269:                 _fun13652_ip = 343; continue _fun13652;
  563270: case 333:
  563271:                 r6 = r12.integerValue;
  563272:                 r8 = r6.bind(r12)();
  563273: case 343:
  563274:                 r10 = a0;
  563275:                 r11 = r10.translate;
  563276:                 r7 = 'number.human.storage_units.format';
  563277:                 r6 = {'defaultValue': '%n %u'};
  563278:                 r7 = r11.bind(r10)(r7, r6);
  563279:                 r6 = r10.translate;
  563280:                 r11 = 'byte';
  563281:                 if(r14) { _fun13652_ip = 389; continue _fun13652 }
  563282: case 385:
  563283:                 r11 = r13[r5];
  563284: case 389:
  563285:                 r4 = r4.HermesInternal;
  563286:                 r5 = r4.concat;
  563287:                 r4 = 'number.human.storage_units.units.';
  563288:                 r5 = r5.bind(r4)(r11);
  563289:                 r4 = {'count': null};
  563290:                 r11 = r12.integerValue;
  563291:                 r12 = r11.bind(r12)();
  563292:                 r11 = r12.toNumber;
  563293:                 r11 = r11.bind(r12)();
  563294:                 r4[0] = r11;
  563295:                 r6 = r6.bind(r10)(r5, r4);
  563296:                 r5 = r8.toFixed;
  563297:                 r4 = r3.precision;
  563298:                 r9 = r5.bind(r8)(r4, r9);
  563299:                 r3 = r3.stripInsignificantZeros;
  563300:                 r5 = r9;
  563301:                 if(!r3) { _fun13652_ip = 533; continue _fun13652 }
  563302: case 475:
  563303:                 r8 = r9.replace;
  563304:                 r4 = '$1';
  563305:                 r3 = /(\..*?)0+$/;
  563306:                 r9 = r8.bind(r9)(r3, r4);
  563307:                 r8 = r9.replace;
  563308:                 r4 = '';
  563309:                 r3 = /\.$/;
  563310:                 r5 = r8.bind(r9)(r3, r4);
  563311: case 533:
  563312:                 r4 = r7.replace;
  563313:                 r3 = '%n';
  563314:                 r5 = r4.bind(r7)(r3, r5);
  563315:                 r4 = r5.replace;
  563316:                 r3 = '%u';
  563317:                 r3 = r4.bind(r5)(r3, r6);
  563318:                 return r3;
  563319:             }
  563320:         };
  563321:         r2['numberToHumanSize'] = r1;
  563322:         return r0;
  563323:     };
  563324:     r3 = r8.bind(r2)(r3, r7, r6);
  563325:     r8 = r0.__d;
  563326:     r7 = 1539;
  563327:     r6 = new Array(0);
  563328:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
  563329:         r2 = a5;
  563330:         r1 = global;
  563331:         r5 = r1.Object;
  563332:         r4 = r5.defineProperty;
  563333:         r3 = '__esModule';
  563334:         r1 = {'value': true};
  563335:         r1 = r4.bind(r5)(r2, r3, r1);
  563336:         r0 = undefined;
  563337:         r2['parseDate'] = r0;
  563338:         r1 = function(a0) { // Original name: parseDate
  563339:             _fun13653: for(var _fun13653_ip = 0; ; ) switch(_fun13653_ip) {
  563340: case 0:
  563341:                 r5 = a0;
  563342:                 r6 = global;
  563343:                 r7 = r6.Date;
  563344:                 r2 = r5 instanceof r7;
  563345:                 if(r2) { _fun13653_ip = 744; continue _fun13653 }
  563346: case 21:
  563347:                 if(!(typeof r5 !== 'bigint')) { _fun13653_ip = 710; continue _fun13653 }
  563348: case 29:
  563349:                 r7 = r6.String;
  563350:                 r8 = Object.create(r7.prototype);
  563351:                 r25 = r8;
  563352:                 r24 = r5;
  563353:                 r7 = new r26[r7](r25, r24);
  563354:                 r9 = r7 instanceof Object ? r7 : r8;
  563355:                 r8 = r9.match;
  563356:                 r7 = /(\d{4})-(\d{2})-(\d{2})(?:[ T](\d{2}):(\d{2}):(\d{2})(?:[.,](\d{1,3}))?)?(Z|\+00:?00)?/;
  563357:                 r7 = r8.bind(r9)(r7);
  563358:                 if(r7) { _fun13653_ip = 327; continue _fun13653 }
  563359: case 83:
  563360:                 r9 = r5.match;
  563361:                 r8 = /([A-Z][a-z]{2}) ([A-Z][a-z]{2}) (\d+) (\d+:\d+:\d+) ([+-]\d+) (\d+)/;
  563362:                 r8 = r9.bind(r5)(r8);
  563363:                 if(!r8) { _fun13653_ip = 276; continue _fun13653 }
  563364: case 113:
  563365:                 r8 = r6.Date;
  563366:                 r9 = Object.create(r8.prototype);
  563367:                 r25 = r9;
  563368:                 r8 = new r26[r8](r25);
  563369:                 r10 = r8 instanceof Object ? r8 : r9;
  563370:                 r9 = r10.setTime;
  563371:                 r12 = r6.Date;
  563372:                 r11 = r12.parse;
  563373:                 r8 = r6.RegExp;
  563374:                 r8 = r8["$1"];
  563375:                 r14 = new Array(6);
  563376:                 r14[0] = r8;
  563377:                 r8 = r6.RegExp;
  563378:                 r8 = r8["$2"];
  563379:                 r14[1] = r8;
  563380:                 r8 = r6.RegExp;
  563381:                 r8 = r8["$3"];
  563382:                 r14[2] = r8;
  563383:                 r8 = r6.RegExp;
  563384:                 r8 = r8["$6"];
  563385:                 r14[3] = r8;
  563386:                 r8 = r6.RegExp;
  563387:                 r8 = r8["$4"];
  563388:                 r14[4] = r8;
  563389:                 r8 = r6.RegExp;
  563390:                 r8 = r8["$5"];
  563391:                 r14[5] = r8;
  563392:                 r13 = r14.join;
  563393:                 r8 = ' ';
  563394:                 r8 = r13.bind(r14)(r8);
  563395:                 r8 = r11.bind(r12)(r8);
  563396:                 r8 = r9.bind(r10)(r8);
  563397: case 276:
  563398:                 r8 = r6.Date;
  563399:                 r9 = Object.create(r8.prototype);
  563400:                 r25 = r9;
  563401:                 r8 = new r26[r8](r25);
  563402:                 r8 = r8 instanceof Object ? r8 : r9;
  563403:                 r10 = r8.setTime;
  563404:                 r11 = r6.Date;
  563405:                 r9 = r11.parse;
  563406:                 r9 = r9.bind(r11)(r5);
  563407:                 r9 = r10.bind(r8)(r9);
  563408:                 return r8;
  563409: case 327:
  563410:                 r8 = r7.slice;
  563411:                 r1 = 8;
  563412:                 r0 = 1;
  563413:                 r10 = r8.bind(r7)(r0, r1);
  563414:                 r9 = r10.map;
  563415:                 r3 = undefined;
  563416:                 r8 = function(a0) {
  563417:                     _fun25662: for(var _fun25662_ip = 0; ; ) switch(_fun25662_ip) {
  563418: case 0:
  563419:                         r2 = global;
  563420:                         r3 = r2.parseInt;
  563421:                         r0 = 10;
  563422:                         r1 = undefined;
  563423:                         r2 = a0;
  563424:                         r2 = r3.bind(r1)(r2, r0);
  563425:                         if(r2) { _fun25662_ip = 27; continue _fun25662 }
  563426: case 25:
  563427:                         r2 = 0;
  563428: case 27:
  563429:                         return r2;
  563430:                     }
  563431:                 };
  563432:                 r10 = r9.bind(r10)(r8);
  563433:                 r8 = r10[r1];
  563434:                 r1 = r8 - r0;
  563435:                 r10[r0] = r1;
  563436:                 r9 = r10;
  563437:                 r8 = r9[Symbol.iterator];
  563438:                 r9 = r8().next;
  563439:                 r10 = r9;
  563440:                 r10 = r10().value;
  563441:                 r11 = r8;
  563442:                 r2 = r11 === r3;
  563443:                 r16 = undefined;
  563444:                 if(r2) { _fun13653_ip = 401; continue _fun13653 }
  563445: case 398:
  563446:                 r16 = r10;
  563447: case 401:
  563448:                 r15 = undefined;
  563449:                 if(r2) { _fun13653_ip = 434; continue _fun13653 }
  563450: case 406:
  563451:                 r10 = r9;
  563452:                 r10 = r10().value;
  563453:                 r11 = r8;
  563454:                 r4 = r11 === r3;
  563455:                 r15 = undefined;
  563456:                 r2 = r4;
  563457:                 if(r4) { _fun13653_ip = 434; continue _fun13653 }
  563458: case 428:
  563459:                 r15 = r10;
  563460:                 r2 = r4;
  563461: case 434:
  563462:                 r14 = undefined;
  563463:                 if(r2) { _fun13653_ip = 467; continue _fun13653 }
  563464: case 439:
  563465:                 r10 = r9;
  563466:                 r10 = r10().value;
~~~

### Occurrence 2: pseudo-source line 1077841

~~~text
 1077833:                 r2 = r1.bind(r6)(r0);
 1077834: case 235:
 1077835:                 r1 = a2;
 1077836:                 r1 = r4.bind(r5)(r3, r2, r1);
 1077837:                 return r1;
 1077838:             }
 1077839:         };
 1077840:         var _closure0_slot11 = r3;
 1077841:         r3 = function(a0, a1, a2) { // Original name: zipWithPassword, environment: r4
 1077842:             _fun18496: for(var _fun18496_ip = 0; ; ) switch(_fun18496_ip) {
 1077843: case 0:
 1077844:                 r9 = arguments[3];
 1077845:                 r1 = undefined;
 1077846:                 if(!(r9 === r1)) { _fun18496_ip = 13; continue _fun18496 }
 1077847: case 9:
 1077848:                 r9 = '';
 1077849: case 13:
 1077850:                 r8 = arguments[4];
 1077851:                 if(!(r8 === r1)) { _fun18496_ip = 27; continue _fun18496 }
 1077852: case 23:
 1077853:                 r8 = _closure0_slot5;
 1077854: case 27:
 1077855:                 r2 = _closure0_slot1;
 1077856:                 if(r2) { _fun18496_ip = 145; continue _fun18496 }
 1077857: case 34:
 1077858:                 r2 = _closure0_slot0;
 1077859:                 r6 = r2.TurboModuleRegistry;
 1077860:                 r5 = r6.get;
 1077861:                 r4 = 'RNZipArchive';
 1077862:                 r4 = r5.bind(r6)(r4);
 1077863:                 _closure0_slot1 = r4;
 1077864:                 if(r4) { _fun18496_ip = 84; continue _fun18496 }
 1077865: case 65:
 1077866:                 r5 = r2.NativeModules;
 1077867:                 r5 = r5.RNZipArchive;
 1077868:                 _closure0_slot1 = r5;
 1077869:                 r4 = r5;
 1077870: case 84:
 1077871:                 if(r4) { _fun18496_ip = 116; continue _fun18496 }
 1077872: case 87:
 1077873:                 r4 = global;
 1077874:                 r6 = r4.Error;
 1077875:                 r5 = Object.create(r6.prototype);
 1077876:                 r18 = 'react-native-zip-archive: Native module not found. Please ensure the library is properly linked and you are using React Native >= 0.70.0';
 1077877:                 r19 = r5;
 1077878:                 r4 = new r20[r6](r19, r18);
 1077879:                 r4 = r4 instanceof Object ? r4 : r5;
 1077880:                 throw r4;
 1077881: case 116:
 1077882:                 r5 = r2.NativeEventEmitter;
 1077883:                 r18 = _closure0_slot1;
 1077884:                 r4 = Object.create(r5.prototype);
 1077885:                 r19 = r4;
 1077886:                 r2 = new r20[r5](r19, r18);
 1077887:                 r2 = r2 instanceof Object ? r2 : r4;
 1077888:                 _closure0_slot2 = r2;
 1077889: case 145:
 1077890:                 r10 = a0;
 1077891:                 r11 = a1;
 1077892:                 r7 = a2;
 1077893:                 r6 = _closure0_slot1;
 1077894:                 r2 = global;
 1077895:                 r4 = r2.Array;
 1077896:                 r2 = r4.isArray;
 1077897:                 r2 = r2.bind(r4)(r10);
 1077898:                 if(r2) { _fun18496_ip = 310; continue _fun18496 }
 1077899: case 182:
 1077900:                 r5 = r6.zipFolderWithPassword;
 1077901:                 r2 = _closure0_slot3;
 1077902:                 if(!(typeof r2 !== 'object')) { _fun18496_ip = 208; continue _fun18496 }
 1077903: case 200:
 1077904:                 r18 = 'Trying to call a non-function';
 1077905:                 r4 = throwTypeError(r19);
 1077906: case 208:
 1077907:                 r4 = r10.startsWith;
 1077908:                 r12 = 'file://';
 1077909:                 r13 = r4.bind(r10)(r12);
 1077910:                 r4 = r10;
 1077911:                 if(!r13) { _fun18496_ip = 241; continue _fun18496 }
 1077912: case 228:
 1077913:                 r13 = r10.slice;
 1077914:                 r0 = 7;
 1077915:                 r4 = r13.bind(r10)(r0);
 1077916: case 241:
 1077917:                 if(!(typeof r2 !== 'object')) { _fun18496_ip = 257; continue _fun18496 }
 1077918: case 249:
 1077919:                 r18 = 'Trying to call a non-function';
 1077920:                 r2 = throwTypeError(r19);
 1077921: case 257:
 1077922:                 r2 = r11.startsWith;
 1077923:                 r12 = r2.bind(r11)(r12);
 1077924:                 r2 = r11;
 1077925:                 if(!r12) { _fun18496_ip = 286; continue _fun18496 }
 1077926: case 273:
 1077927:                 r12 = r11.slice;
 1077928:                 r0 = 7;
 1077929:                 r2 = r12.bind(r11)(r0);
 1077930: case 286:
 1077931:                 r19 = r6;
 1077932:                 r18 = r4;
 1077933:                 r17 = r2;
 1077934:                 r16 = r7;
 1077935:                 r15 = r9;
 1077936:                 r14 = r8;
 1077937:                 r2 = r20[r5](r19, r18, r17, r16, r15, r14);
 1077938:                 _fun18496_ip = 401; continue _fun18496;
 1077939: case 310:
 1077940:                 r5 = r6.zipFilesWithPassword;
 1077941:                 r4 = r10.map;
 1077942:                 r3 = _closure0_slot3;
 1077943:                 r4 = r4.bind(r10)(r3);
 1077944:                 if(!(typeof r3 !== 'object')) { _fun18496_ip = 346; continue _fun18496 }
 1077945: case 338:
 1077946:                 r18 = 'Trying to call a non-function';
 1077947:                 r3 = throwTypeError(r19);
 1077948: case 346:
 1077949:                 r10 = r11.startsWith;
 1077950:                 r3 = 'file://';
 1077951:                 r10 = r10.bind(r11)(r3);
 1077952:                 r3 = r11;
 1077953:                 if(!r10) { _fun18496_ip = 379; continue _fun18496 }
 1077954: case 366:
 1077955:                 r10 = r11.slice;
 1077956:                 r0 = 7;
 1077957:                 r3 = r10.bind(r11)(r0);
 1077958: case 379:
 1077959:                 r19 = r6;
 1077960:                 r18 = r4;
 1077961:                 r17 = r3;
 1077962:                 r16 = r7;
 1077963:                 r15 = r9;
 1077964:                 r14 = r8;
 1077965:                 r2 = r20[r5](r19, r18, r17, r16, r15, r14);
 1077966: case 401:
 1077967:                 return r2;
 1077968:             }
 1077969:         };
 1077970:         var _closure0_slot12 = r3;
 1077971:         r3 = function(a0, a1) { // Original name: zip, environment: r4
 1077972:             _fun18497: for(var _fun18497_ip = 0; ; ) switch(_fun18497_ip) {
 1077973: case 0:
 1077974:                 r7 = arguments[2];
 1077975:                 r1 = undefined;
 1077976:                 if(!(r7 === r1)) { _fun18497_ip = 16; continue _fun18497 }
 1077977: case 12:
 1077978:                 r7 = _closure0_slot5;
 1077979: case 16:
 1077980:                 r2 = _closure0_slot1;
 1077981:                 if(r2) { _fun18497_ip = 134; continue _fun18497 }
 1077982: case 23:
 1077983:                 r2 = _closure0_slot0;
 1077984:                 r6 = r2.TurboModuleRegistry;
 1077985:                 r5 = r6.get;
 1077986:                 r4 = 'RNZipArchive';
 1077987:                 r4 = r5.bind(r6)(r4);
 1077988:                 _closure0_slot1 = r4;
 1077989:                 if(r4) { _fun18497_ip = 73; continue _fun18497 }
 1077990: case 54:
 1077991:                 r5 = r2.NativeModules;
 1077992:                 r5 = r5.RNZipArchive;
 1077993:                 _closure0_slot1 = r5;
 1077994:                 r4 = r5;
 1077995: case 73:
 1077996:                 if(r4) { _fun18497_ip = 105; continue _fun18497 }
 1077997: case 76:
 1077998:                 r4 = global;
 1077999:                 r6 = r4.Error;
 1078000:                 r5 = Object.create(r6.prototype);
 1078001:                 r14 = 'react-native-zip-archive: Native module not found. Please ensure the library is properly linked and you are using React Native >= 0.70.0';
 1078002:                 r15 = r5;
 1078003:                 r4 = new r16[r6](r15, r14);
 1078004:                 r4 = r4 instanceof Object ? r4 : r5;
 1078005:                 throw r4;
 1078006: case 105:
 1078007:                 r5 = r2.NativeEventEmitter;
 1078008:                 r14 = _closure0_slot1;
 1078009:                 r4 = Object.create(r5.prototype);
 1078010:                 r15 = r4;
 1078011:                 r2 = new r16[r5](r15, r14);
 1078012:                 r2 = r2 instanceof Object ? r2 : r4;
 1078013:                 _closure0_slot2 = r2;
 1078014: case 134:
 1078015:                 r8 = a0;
 1078016:                 r9 = a1;
 1078017:                 r6 = _closure0_slot1;
 1078018:                 r2 = global;
 1078019:                 r4 = r2.Array;
 1078020:                 r2 = r4.isArray;
 1078021:                 r2 = r2.bind(r4)(r8);
 1078022:                 if(r2) { _fun18497_ip = 278; continue _fun18497 }
 1078023: case 165:
 1078024:                 r5 = r6.zipFolder;
 1078025:                 r2 = _closure0_slot3;
 1078026:                 if(!(typeof r2 !== 'object')) { _fun18497_ip = 191; continue _fun18497 }
 1078027: case 183:
 1078028:                 r14 = 'Trying to call a non-function';
 1078029:                 r4 = throwTypeError(r15);
 1078030: case 191:
 1078031:                 r4 = r8.startsWith;
 1078032:                 r10 = 'file://';
 1078033:                 r11 = r4.bind(r8)(r10);
 1078034:                 r4 = r8;
 1078035:                 if(!r11) { _fun18497_ip = 224; continue _fun18497 }
 1078036: case 211:
 1078037:                 r11 = r8.slice;
 1078038:                 r0 = 7;
 1078039:                 r4 = r11.bind(r8)(r0);
 1078040: case 224:
 1078041:                 if(!(typeof r2 !== 'object')) { _fun18497_ip = 240; continue _fun18497 }
 1078042: case 232:
 1078043:                 r14 = 'Trying to call a non-function';
 1078044:                 r2 = throwTypeError(r15);
 1078045: case 240:
 1078046:                 r2 = r9.startsWith;
 1078047:                 r10 = r2.bind(r9)(r10);
 1078048:                 r2 = r9;
 1078049:                 if(!r10) { _fun18497_ip = 269; continue _fun18497 }
 1078050: case 256:
 1078051:                 r10 = r9.slice;
 1078052:                 r0 = 7;
 1078053:                 r2 = r10.bind(r9)(r0);
 1078054: case 269:
 1078055:                 r2 = r5.bind(r6)(r4, r2, r7);
 1078056:                 _fun18497_ip = 354; continue _fun18497;
 1078057: case 278:
 1078058:                 r5 = r6.zipFiles;
 1078059:                 r4 = r8.map;
 1078060:                 r3 = _closure0_slot3;
 1078061:                 r4 = r4.bind(r8)(r3);
 1078062:                 if(!(typeof r3 !== 'object')) { _fun18497_ip = 314; continue _fun18497 }
 1078063: case 306:
 1078064:                 r14 = 'Trying to call a non-function';
 1078065:                 r3 = throwTypeError(r15);
 1078066: case 314:
 1078067:                 r8 = r9.startsWith;
 1078068:                 r3 = 'file://';
 1078069:                 r8 = r8.bind(r9)(r3);
 1078070:                 r3 = r9;
 1078071:                 if(!r8) { _fun18497_ip = 347; continue _fun18497 }
 1078072: case 334:
 1078073:                 r8 = r9.slice;
 1078074:                 r0 = 7;
 1078075:                 r3 = r8.bind(r9)(r0);
 1078076: case 347:
 1078077:                 r2 = r5.bind(r6)(r4, r3, r7);
 1078078: case 354:
 1078079:                 return r2;
 1078080:             }
 1078081:         };
 1078082:         var _closure0_slot13 = r3;
 1078083:         r3 = function(a0, a1) { // Original name: unzipAssets, environment: r4
 1078084:             _fun18498: for(var _fun18498_ip = 0; ; ) switch(_fun18498_ip) {
 1078085: case 0:
 1078086:                 r2 = _closure0_slot1;
 1078087:                 if(r2) { _fun18498_ip = 121; continue _fun18498 }
 1078088: case 10:
 1078089:                 r2 = _closure0_slot0;
 1078090:                 r5 = r2.TurboModuleRegistry;
 1078091:                 r4 = r5.get;
 1078092:                 r3 = 'RNZipArchive';
 1078093:                 r3 = r4.bind(r5)(r3);
 1078094:                 _closure0_slot1 = r3;
 1078095:                 if(r3) { _fun18498_ip = 60; continue _fun18498 }
 1078096: case 41:
 1078097:                 r4 = r2.NativeModules;
 1078098:                 r4 = r4.RNZipArchive;
 1078099:                 _closure0_slot1 = r4;
 1078100:                 r3 = r4;
 1078101: case 60:
 1078102:                 if(r3) { _fun18498_ip = 92; continue _fun18498 }
 1078103: case 63:
 1078104:                 r3 = global;
 1078105:                 r5 = r3.Error;
 1078106:                 r4 = Object.create(r5.prototype);
 1078107:                 r9 = 'react-native-zip-archive: Native module not found. Please ensure the library is properly linked and you are using React Native >= 0.70.0';
 1078108:                 r10 = r4;
 1078109:                 r3 = new r11[r5](r10, r9);
 1078110:                 r3 = r3 instanceof Object ? r3 : r4;
 1078111:                 throw r3;
 1078112: case 92:
 1078113:                 r4 = r2.NativeEventEmitter;
 1078114:                 r9 = _closure0_slot1;
 1078115:                 r3 = Object.create(r4.prototype);
 1078116:                 r10 = r3;
 1078117:                 r2 = new r11[r4](r10, r9);
 1078118:                 r2 = r2 instanceof Object ? r2 : r3;
 1078119:                 _closure0_slot2 = r2;
 1078120: case 121:
 1078121:                 r4 = _closure0_slot1;
 1078122:                 r2 = r4.unzipAssets;
 1078123:                 if(r2) { _fun18498_ip = 163; continue _fun18498 }
 1078124: case 134:
 1078125:                 r2 = global;
 1078126:                 r5 = r2.Error;
 1078127:                 r3 = Object.create(r5.prototype);
 1078128:                 r9 = 'unzipAssets not supported on this platform';
 1078129:                 r10 = r3;
 1078130:                 r2 = new r11[r5](r10, r9);
 1078131:                 r2 = r2 instanceof Object ? r2 : r3;
 1078132:                 throw r2;
 1078133: case 163:
 1078134:                 r3 = r4.unzipAssets;
 1078135:                 r1 = _closure0_slot3;
 1078136:                 if(!(typeof r1 !== 'object')) { _fun18498_ip = 189; continue _fun18498 }
 1078137: case 181:
 1078138:                 r9 = 'Trying to call a non-function';
 1078139:                 r2 = throwTypeError(r10);
 1078140: case 189:
 1078141:                 r7 = a0;
 1078142:                 r2 = r7.startsWith;
 1078143:                 r5 = 'file://';
 1078144:                 r6 = r2.bind(r7)(r5);
 1078145:                 r2 = r7;
 1078146:                 if(!r6) { _fun18498_ip = 225; continue _fun18498 }
 1078147: case 212:
 1078148:                 r6 = r7.slice;
 1078149:                 r0 = 7;
 1078150:                 r2 = r6.bind(r7)(r0);
 1078151: case 225:
 1078152:                 if(!(typeof r1 !== 'object')) { _fun18498_ip = 241; continue _fun18498 }
 1078153: case 233:
 1078154:                 r9 = 'Trying to call a non-function';
 1078155:                 r1 = throwTypeError(r10);
 1078156: case 241:
 1078157:                 r6 = a1;
 1078158:                 r1 = r6.startsWith;
 1078159:                 r5 = r1.bind(r6)(r5);
 1078160:                 r1 = r6;
 1078161:                 if(!r5) { _fun18498_ip = 273; continue _fun18498 }
 1078162: case 260:
 1078163:                 r5 = r6.slice;
 1078164:                 r0 = 7;
 1078165:                 r1 = r5.bind(r6)(r0);
 1078166: case 273:
 1078167:                 r1 = r3.bind(r4)(r2, r1);
 1078168:                 return r1;
 1078169:             }
 1078170:         };
 1078171:         var _closure0_slot14 = r3;
 1078172:         r3 = function(a0) { // Original name: subscribe, environment: r4
 1078173:             _fun18499: for(var _fun18499_ip = 0; ; ) switch(_fun18499_ip) {
 1078174: case 0:
 1078175:                 r1 = _closure0_slot1;
 1078176:                 if(r1) { _fun18499_ip = 121; continue _fun18499 }
 1078177: case 10:
 1078178:                 r1 = _closure0_slot0;
 1078179:                 r4 = r1.TurboModuleRegistry;
 1078180:                 r3 = r4.get;
 1078181:                 r2 = 'RNZipArchive';
 1078182:                 r2 = r3.bind(r4)(r2);
 1078183:                 _closure0_slot1 = r2;
 1078184:                 if(r2) { _fun18499_ip = 60; continue _fun18499 }
 1078185: case 41:
 1078186:                 r3 = r1.NativeModules;
 1078187:                 r3 = r3.RNZipArchive;
 1078188:                 _closure0_slot1 = r3;
 1078189:                 r2 = r3;
 1078190: case 60:
 1078191:                 if(r2) { _fun18499_ip = 92; continue _fun18499 }
 1078192: case 63:
 1078193:                 r2 = global;
 1078194:                 r4 = r2.Error;
 1078195:                 r3 = Object.create(r4.prototype);
 1078196:                 r6 = 'react-native-zip-archive: Native module not found. Please ensure the library is properly linked and you are using React Native >= 0.70.0';
 1078197:                 r7 = r3;
 1078198:                 r2 = new r8[r4](r7, r6);
 1078199:                 r2 = r2 instanceof Object ? r2 : r3;
 1078200:                 throw r2;
 1078201: case 92:
~~~

### Occurrence 3: pseudo-source line 1077971

~~~text
 1077963:                 r15 = r9;
 1077964:                 r14 = r8;
 1077965:                 r2 = r20[r5](r19, r18, r17, r16, r15, r14);
 1077966: case 401:
 1077967:                 return r2;
 1077968:             }
 1077969:         };
 1077970:         var _closure0_slot12 = r3;
 1077971:         r3 = function(a0, a1) { // Original name: zip, environment: r4
 1077972:             _fun18497: for(var _fun18497_ip = 0; ; ) switch(_fun18497_ip) {
 1077973: case 0:
 1077974:                 r7 = arguments[2];
 1077975:                 r1 = undefined;
 1077976:                 if(!(r7 === r1)) { _fun18497_ip = 16; continue _fun18497 }
 1077977: case 12:
 1077978:                 r7 = _closure0_slot5;
 1077979: case 16:
 1077980:                 r2 = _closure0_slot1;
 1077981:                 if(r2) { _fun18497_ip = 134; continue _fun18497 }
 1077982: case 23:
 1077983:                 r2 = _closure0_slot0;
 1077984:                 r6 = r2.TurboModuleRegistry;
 1077985:                 r5 = r6.get;
 1077986:                 r4 = 'RNZipArchive';
 1077987:                 r4 = r5.bind(r6)(r4);
 1077988:                 _closure0_slot1 = r4;
 1077989:                 if(r4) { _fun18497_ip = 73; continue _fun18497 }
 1077990: case 54:
 1077991:                 r5 = r2.NativeModules;
 1077992:                 r5 = r5.RNZipArchive;
 1077993:                 _closure0_slot1 = r5;
 1077994:                 r4 = r5;
 1077995: case 73:
 1077996:                 if(r4) { _fun18497_ip = 105; continue _fun18497 }
 1077997: case 76:
 1077998:                 r4 = global;
 1077999:                 r6 = r4.Error;
 1078000:                 r5 = Object.create(r6.prototype);
 1078001:                 r14 = 'react-native-zip-archive: Native module not found. Please ensure the library is properly linked and you are using React Native >= 0.70.0';
 1078002:                 r15 = r5;
 1078003:                 r4 = new r16[r6](r15, r14);
 1078004:                 r4 = r4 instanceof Object ? r4 : r5;
 1078005:                 throw r4;
 1078006: case 105:
 1078007:                 r5 = r2.NativeEventEmitter;
 1078008:                 r14 = _closure0_slot1;
 1078009:                 r4 = Object.create(r5.prototype);
 1078010:                 r15 = r4;
 1078011:                 r2 = new r16[r5](r15, r14);
 1078012:                 r2 = r2 instanceof Object ? r2 : r4;
 1078013:                 _closure0_slot2 = r2;
 1078014: case 134:
 1078015:                 r8 = a0;
 1078016:                 r9 = a1;
 1078017:                 r6 = _closure0_slot1;
 1078018:                 r2 = global;
 1078019:                 r4 = r2.Array;
 1078020:                 r2 = r4.isArray;
 1078021:                 r2 = r2.bind(r4)(r8);
 1078022:                 if(r2) { _fun18497_ip = 278; continue _fun18497 }
 1078023: case 165:
 1078024:                 r5 = r6.zipFolder;
 1078025:                 r2 = _closure0_slot3;
 1078026:                 if(!(typeof r2 !== 'object')) { _fun18497_ip = 191; continue _fun18497 }
 1078027: case 183:
 1078028:                 r14 = 'Trying to call a non-function';
 1078029:                 r4 = throwTypeError(r15);
 1078030: case 191:
 1078031:                 r4 = r8.startsWith;
 1078032:                 r10 = 'file://';
 1078033:                 r11 = r4.bind(r8)(r10);
 1078034:                 r4 = r8;
 1078035:                 if(!r11) { _fun18497_ip = 224; continue _fun18497 }
 1078036: case 211:
 1078037:                 r11 = r8.slice;
 1078038:                 r0 = 7;
 1078039:                 r4 = r11.bind(r8)(r0);
 1078040: case 224:
 1078041:                 if(!(typeof r2 !== 'object')) { _fun18497_ip = 240; continue _fun18497 }
 1078042: case 232:
 1078043:                 r14 = 'Trying to call a non-function';
 1078044:                 r2 = throwTypeError(r15);
 1078045: case 240:
 1078046:                 r2 = r9.startsWith;
 1078047:                 r10 = r2.bind(r9)(r10);
 1078048:                 r2 = r9;
 1078049:                 if(!r10) { _fun18497_ip = 269; continue _fun18497 }
 1078050: case 256:
 1078051:                 r10 = r9.slice;
 1078052:                 r0 = 7;
 1078053:                 r2 = r10.bind(r9)(r0);
 1078054: case 269:
 1078055:                 r2 = r5.bind(r6)(r4, r2, r7);
 1078056:                 _fun18497_ip = 354; continue _fun18497;
 1078057: case 278:
 1078058:                 r5 = r6.zipFiles;
 1078059:                 r4 = r8.map;
 1078060:                 r3 = _closure0_slot3;
 1078061:                 r4 = r4.bind(r8)(r3);
 1078062:                 if(!(typeof r3 !== 'object')) { _fun18497_ip = 314; continue _fun18497 }
 1078063: case 306:
 1078064:                 r14 = 'Trying to call a non-function';
 1078065:                 r3 = throwTypeError(r15);
 1078066: case 314:
 1078067:                 r8 = r9.startsWith;
 1078068:                 r3 = 'file://';
 1078069:                 r8 = r8.bind(r9)(r3);
 1078070:                 r3 = r9;
 1078071:                 if(!r8) { _fun18497_ip = 347; continue _fun18497 }
 1078072: case 334:
 1078073:                 r8 = r9.slice;
 1078074:                 r0 = 7;
 1078075:                 r3 = r8.bind(r9)(r0);
 1078076: case 347:
 1078077:                 r2 = r5.bind(r6)(r4, r3, r7);
 1078078: case 354:
 1078079:                 return r2;
 1078080:             }
 1078081:         };
 1078082:         var _closure0_slot13 = r3;
 1078083:         r3 = function(a0, a1) { // Original name: unzipAssets, environment: r4
 1078084:             _fun18498: for(var _fun18498_ip = 0; ; ) switch(_fun18498_ip) {
 1078085: case 0:
 1078086:                 r2 = _closure0_slot1;
 1078087:                 if(r2) { _fun18498_ip = 121; continue _fun18498 }
 1078088: case 10:
 1078089:                 r2 = _closure0_slot0;
 1078090:                 r5 = r2.TurboModuleRegistry;
 1078091:                 r4 = r5.get;
 1078092:                 r3 = 'RNZipArchive';
 1078093:                 r3 = r4.bind(r5)(r3);
 1078094:                 _closure0_slot1 = r3;
 1078095:                 if(r3) { _fun18498_ip = 60; continue _fun18498 }
 1078096: case 41:
 1078097:                 r4 = r2.NativeModules;
 1078098:                 r4 = r4.RNZipArchive;
 1078099:                 _closure0_slot1 = r4;
 1078100:                 r3 = r4;
 1078101: case 60:
 1078102:                 if(r3) { _fun18498_ip = 92; continue _fun18498 }
 1078103: case 63:
 1078104:                 r3 = global;
 1078105:                 r5 = r3.Error;
 1078106:                 r4 = Object.create(r5.prototype);
 1078107:                 r9 = 'react-native-zip-archive: Native module not found. Please ensure the library is properly linked and you are using React Native >= 0.70.0';
 1078108:                 r10 = r4;
 1078109:                 r3 = new r11[r5](r10, r9);
 1078110:                 r3 = r3 instanceof Object ? r3 : r4;
 1078111:                 throw r3;
 1078112: case 92:
 1078113:                 r4 = r2.NativeEventEmitter;
 1078114:                 r9 = _closure0_slot1;
 1078115:                 r3 = Object.create(r4.prototype);
 1078116:                 r10 = r3;
 1078117:                 r2 = new r11[r4](r10, r9);
 1078118:                 r2 = r2 instanceof Object ? r2 : r3;
 1078119:                 _closure0_slot2 = r2;
 1078120: case 121:
 1078121:                 r4 = _closure0_slot1;
 1078122:                 r2 = r4.unzipAssets;
 1078123:                 if(r2) { _fun18498_ip = 163; continue _fun18498 }
 1078124: case 134:
 1078125:                 r2 = global;
 1078126:                 r5 = r2.Error;
 1078127:                 r3 = Object.create(r5.prototype);
 1078128:                 r9 = 'unzipAssets not supported on this platform';
 1078129:                 r10 = r3;
 1078130:                 r2 = new r11[r5](r10, r9);
 1078131:                 r2 = r2 instanceof Object ? r2 : r3;
 1078132:                 throw r2;
 1078133: case 163:
 1078134:                 r3 = r4.unzipAssets;
 1078135:                 r1 = _closure0_slot3;
 1078136:                 if(!(typeof r1 !== 'object')) { _fun18498_ip = 189; continue _fun18498 }
 1078137: case 181:
 1078138:                 r9 = 'Trying to call a non-function';
 1078139:                 r2 = throwTypeError(r10);
 1078140: case 189:
 1078141:                 r7 = a0;
 1078142:                 r2 = r7.startsWith;
 1078143:                 r5 = 'file://';
 1078144:                 r6 = r2.bind(r7)(r5);
 1078145:                 r2 = r7;
 1078146:                 if(!r6) { _fun18498_ip = 225; continue _fun18498 }
 1078147: case 212:
 1078148:                 r6 = r7.slice;
 1078149:                 r0 = 7;
 1078150:                 r2 = r6.bind(r7)(r0);
 1078151: case 225:
 1078152:                 if(!(typeof r1 !== 'object')) { _fun18498_ip = 241; continue _fun18498 }
 1078153: case 233:
 1078154:                 r9 = 'Trying to call a non-function';
 1078155:                 r1 = throwTypeError(r10);
 1078156: case 241:
 1078157:                 r6 = a1;
 1078158:                 r1 = r6.startsWith;
 1078159:                 r5 = r1.bind(r6)(r5);
 1078160:                 r1 = r6;
 1078161:                 if(!r5) { _fun18498_ip = 273; continue _fun18498 }
 1078162: case 260:
 1078163:                 r5 = r6.slice;
 1078164:                 r0 = 7;
 1078165:                 r1 = r5.bind(r6)(r0);
 1078166: case 273:
 1078167:                 r1 = r3.bind(r4)(r2, r1);
 1078168:                 return r1;
 1078169:             }
 1078170:         };
 1078171:         var _closure0_slot14 = r3;
 1078172:         r3 = function(a0) { // Original name: subscribe, environment: r4
 1078173:             _fun18499: for(var _fun18499_ip = 0; ; ) switch(_fun18499_ip) {
 1078174: case 0:
 1078175:                 r1 = _closure0_slot1;
 1078176:                 if(r1) { _fun18499_ip = 121; continue _fun18499 }
 1078177: case 10:
 1078178:                 r1 = _closure0_slot0;
 1078179:                 r4 = r1.TurboModuleRegistry;
 1078180:                 r3 = r4.get;
 1078181:                 r2 = 'RNZipArchive';
 1078182:                 r2 = r3.bind(r4)(r2);
 1078183:                 _closure0_slot1 = r2;
 1078184:                 if(r2) { _fun18499_ip = 60; continue _fun18499 }
 1078185: case 41:
 1078186:                 r3 = r1.NativeModules;
 1078187:                 r3 = r3.RNZipArchive;
 1078188:                 _closure0_slot1 = r3;
 1078189:                 r2 = r3;
 1078190: case 60:
 1078191:                 if(r2) { _fun18499_ip = 92; continue _fun18499 }
 1078192: case 63:
 1078193:                 r2 = global;
 1078194:                 r4 = r2.Error;
 1078195:                 r3 = Object.create(r4.prototype);
 1078196:                 r6 = 'react-native-zip-archive: Native module not found. Please ensure the library is properly linked and you are using React Native >= 0.70.0';
 1078197:                 r7 = r3;
 1078198:                 r2 = new r8[r4](r7, r6);
 1078199:                 r2 = r2 instanceof Object ? r2 : r3;
 1078200:                 throw r2;
 1078201: case 92:
 1078202:                 r3 = r1.NativeEventEmitter;
 1078203:                 r6 = _closure0_slot1;
 1078204:                 r2 = Object.create(r3.prototype);
 1078205:                 r7 = r2;
 1078206:                 r1 = new r8[r3](r7, r6);
 1078207:                 r1 = r1 instanceof Object ? r1 : r2;
 1078208:                 _closure0_slot2 = r1;
 1078209: case 121:
 1078210:                 r3 = a0;
 1078211:                 r2 = _closure0_slot2;
 1078212:                 r1 = r2.addListener;
 1078213:                 r0 = 'zipArchiveProgressEvent';
 1078214:                 r0 = r1.bind(r2)(r0, r3);
 1078215:                 return r0;
 1078216:             }
 1078217:         };
 1078218:         var _closure0_slot15 = r3;
 1078219:         r3 = function(a0) { // Original name: getUncompressedSize, environment: r4
 1078220:             _fun18500: for(var _fun18500_ip = 0; ; ) switch(_fun18500_ip) {
 1078221: case 0:
 1078222:                 r5 = arguments[1];
 1078223:                 r1 = undefined;
 1078224:                 if(!(r5 === r1)) { _fun18500_ip = 13; continue _fun18500 }
 1078225: case 9:
 1078226:                 r5 = 'UTF-8';
 1078227: case 13:
 1078228:                 r3 = _closure0_slot1;
 1078229:                 if(r3) { _fun18500_ip = 134; continue _fun18500 }
 1078230: case 23:
 1078231:                 r3 = _closure0_slot0;
 1078232:                 r7 = r3.TurboModuleRegistry;
 1078233:                 r6 = r7.get;
 1078234:                 r4 = 'RNZipArchive';
 1078235:                 r4 = r6.bind(r7)(r4);
 1078236:                 _closure0_slot1 = r4;
 1078237:                 if(r4) { _fun18500_ip = 73; continue _fun18500 }
 1078238: case 54:
 1078239:                 r6 = r3.NativeModules;
 1078240:                 r6 = r6.RNZipArchive;
 1078241:                 _closure0_slot1 = r6;
 1078242:                 r4 = r6;
 1078243: case 73:
 1078244:                 if(r4) { _fun18500_ip = 105; continue _fun18500 }
 1078245: case 76:
 1078246:                 r4 = global;
 1078247:                 r7 = r4.Error;
 1078248:                 r6 = Object.create(r7.prototype);
 1078249:                 r9 = 'react-native-zip-archive: Native module not found. Please ensure the library is properly linked and you are using React Native >= 0.70.0';
 1078250:                 r10 = r6;
 1078251:                 r4 = new r11[r7](r10, r9);
 1078252:                 r4 = r4 instanceof Object ? r4 : r6;
 1078253:                 throw r4;
 1078254: case 105:
 1078255:                 r6 = r3.NativeEventEmitter;
 1078256:                 r9 = _closure0_slot1;
 1078257:                 r4 = Object.create(r6.prototype);
 1078258:                 r10 = r4;
 1078259:                 r3 = new r11[r6](r10, r9);
 1078260:                 r3 = r3 instanceof Object ? r3 : r4;
 1078261:                 _closure0_slot2 = r3;
 1078262: case 134:
 1078263:                 r4 = _closure0_slot1;
 1078264:                 r3 = r4.getUncompressedSize;
 1078265:                 r2 = _closure0_slot3;
 1078266:                 if(!(typeof r2 !== 'object')) { _fun18500_ip = 164; continue _fun18500 }
 1078267: case 156:
 1078268:                 r9 = 'Trying to call a non-function';
 1078269:                 r2 = throwTypeError(r10);
 1078270: case 164:
 1078271:                 r7 = a0;
 1078272:                 r6 = r7.startsWith;
 1078273:                 r2 = 'file://';
 1078274:                 r6 = r6.bind(r7)(r2);
 1078275:                 r2 = r7;
 1078276:                 if(!r6) { _fun18500_ip = 200; continue _fun18500 }
 1078277: case 187:
 1078278:                 r6 = r7.slice;
 1078279:                 r0 = 7;
 1078280:                 r2 = r6.bind(r7)(r0);
 1078281: case 200:
 1078282:                 r2 = r3.bind(r4)(r2, r5);
 1078283:                 return r2;
 1078284:             }
 1078285:         };
 1078286:         var _closure0_slot16 = r3;
 1078287:         return r1;
 1078288:     };
 1078289:     r3 = r8.bind(r2)(r3, r7, r6);
 1078290:     r8 = r0.__d;
 1078291:     r7 = 2482;
 1078292:     r6 = new Array(0);
 1078293:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
 1078294:         _fun2489: for(var _fun2489_ip = 0; ; ) switch(_fun2489_ip) {
 1078295: case 0:
 1078296:             r0 = a1;
 1078297:             var _closure0_slot0 = r0;
 1078298:             r3 = a5;
 1078299:             r2 = function(a0) { // Original name: make_xlsx_lib, environment: r4
 1078300:                 _fun18501: for(var _fun18501_ip = 0; ; ) switch(_fun18501_ip) {
 1078301: case 0:
 1078302:                     r4 = a0;
 1078303:                     var _closure1_slot0 = r4;
 1078304:                     r0 = undefined;
 1078305:                     r2 = function(a0) { // Original name: d
 1078306:                         _fun28362: for(var _fun28362_ip = 0; ; ) switch(_fun28362_ip) {
 1078307: case 0:
 1078308:                             r7 = a0;
 1078309:                             r8 = new Array(0);
 1078310:                             r6 = r7.length;
 1078311:                             r2 = 1;
 1078312:                             r1 = r6 >> r2;
 1078313:                             r6 = global;
 1078314:                             r4 = 2;
 1078315:                             r5 = 8;
 1078316:                             r0 = 0;
 1078317:                             if(!(r0 < r1)) { _fun28362_ip = 107; continue _fun28362 }
 1078318: case 33:
 1078319:                             r11 = r6.String;
 1078320:                             r10 = r11.fromCharCode;
 1078321:                             r9 = r7.charCodeAt;
 1078322:                             r1 = r4 * r0;
 1078323:                             r3 = r1 + r2;
 1078324:                             r9 = r9.bind(r7)(r3);
 1078325:                             r12 = r7.charCodeAt;
 1078326:                             r12 = r12.bind(r7)(r1);
 1078327:                             r1 = r12 << r5;
 1078328:                             r9 = r9 + r1;
 1078329:                             r9 = r10.bind(r11)(r9);
 1078330:                             r8[r0] = r9;
 1078331:                             r0 = r0 + r2;
~~~

## String and operation anchors

### Anchor: PARQUET_FORMAT
Occurrences: 7

First source locations: 573704, 1062019, 1062280, 1062707, 1067512, 1147524, 1374393

#### Match 1: line 573704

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
~~~

#### Match 2: line 1062019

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
 1062028:                                                             r52 = _env_r51_slot4;
 1062029:                                                             if(!(r54 === r52)) { _fun39997_ip = 3059; continue _fun39997 }
 1062030: case 2429:
 1062031:                                                             r52 = _closure0_slot12;
 1062032:                                                             r52 = r52.default;
 1062033:                                                             r55 = r52.fs;
 1062034:                                                             r54 = r55.mv;
 1062035:                                                             r52 = _env_r51_slot4;
 1062036:                                                             r51 = _env_r51_slot1;
 1062037:                                                             r52 = r54.bind(r55)(r52, r51);
 1062038:                                                             _closure2_slot12 = r33;
 1062039:                                                             r2 = r5;
 1062040:                                                             _closure2_slot13 = r5;
 1062041: case 2479: // try_end30
 1062042:                                                             r51 = {'value': null, 'done': false};
 1062043:                                                             r51[0] = r52;
 1062044:                                                             return r51;
 1062045: case 2491: // try_start_31
 1062046:                                                             r54 = _closure0_slot41;
 1062047:                                                             r52 = _closure0_slot3;
~~~

#### Match 3: line 1062280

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
 1062289:                                             r21 = r21.concat;
 1062290:                                             r21 = r21.bind(r15)(r24);
 1062291:                                             r21 = r22.bind(r23)(r21);
 1062292:                                             r2 = r7;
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
~~~

#### Match 4: line 1062707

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
 1062731: case 125:
 1062732:                                                 r1 = _env_r1_slot21;
 1062733:                                                 r1 = r1.safeUnlink;
 1062734:                                                 r1 = r1.bind(r0)(r2);
 1062735:                                                 return r0;
~~~

#### Match 5: line 1067512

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
~~~

#### Match 6: line 1147524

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
 1147533:                     r10 = r6.concat;
 1147534:                     r58 = '.';
 1147535:                     r60 = '. Compression: ';
 1147536:                     r62 = 'Precision: ';
 1147537:                     r61 = r12;
 1147538:                     r41 = r63[r10](r62, r61, r60, r59, r58);
 1147539:                     _fun18507_ip = 548; continue _fun18507;
 1147540: case 451:
 1147541:                     r6 = r20.getResampling;
 1147542:                     r51 = r6.bind(r1)(r29);
 1147543:                     r6 = r20.getNumericDownsampling;
 1147544:                     r59 = r6.bind(r1)(r29);
 1147545:                     r6 = r20.getNumericDownsamplingAbs;
 1147546:                     r55 = r6.bind(r1)(r29);
 1147547:                     r6 = r20.getCategoricalDownsampling;
 1147548:                     r57 = r6.bind(r1)(r29);
 1147549:                     r6 = r20.getUpsampling;
 1147550:                     r53 = r6.bind(r1)(r29);
 1147551:                     r6 = r32.HermesInternal;
 1147552:                     r13 = r6.concat;
~~~

### Anchor: .parquet.zip
Occurrences: 1

First source locations: 575829

#### Match 1: line 575829

~~~text
  575824:             var _closure0_slot61 = r2;
  575825:             r2 = [1, 3, 12, 24];
  575826:             var _closure0_slot65 = r2;
  575827:             r2 = ['Relative', 'Time of Day'];
  575828:             var _closure0_slot66 = r2;
  575829:             r2 = '.parquet.zip';
  575830:             var _closure0_slot69 = r2;
  575831:             return r1;
  575832:         }
  575833:     };
  575834:     r3 = r8.bind(r2)(r3, r7, r6);
  575835:     r8 = r0.__d;
  575836:     r7 = 1564;
  575837:     r6 = [1565, 1569];
  575838:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
  575839:         _fun1571: for(var _fun1571_ip = 0; ; ) switch(_fun1571_ip) {
  575840: case 0:
  575841:             r4 = a1;
  575842:             r8 = a5;
  575843:             r3 = a6;
  575844:             r1 = global;
  575845:             r9 = r1.Object;
  575846:             r7 = r9.defineProperty;
  575847:             r6 = '__esModule';
  575848:             r5 = {'value': true};
  575849:             r5 = r7.bind(r9)(r8, r6, r5);
  575850:             r9 = r1.Object;
  575851:             r7 = r9.defineProperty;
  575852:             r6 = {'enumerable': true, 'get': null};
  575853:             r5 = function() { // Original name: get, environment: r2
  575854:                 r0 = _closure0_slot0;
  575855:                 r0 = r0.useAsyncStorage;
  575856:                 return r0;
  575857:             };
~~~

### Anchor: keptAsCsv
Occurrences: 16

First source locations: 565427, 565708, 565993, 566276, 566559, 566840, 567123, 567406, 567691, 567974, 568257, 568540, 568823, 1061014, 1061024, 1061551

#### Match 1: line 565427

~~~text
  565422:         r1[5] = r3;
  565423:         r3 = {'description': 'Export each sensor to a compressed Parquet file, packaged into a zip file.'};
  565424:         r1[6] = r3;
  565425:         r2[21] = r1;
  565426:         r1 = {'untitled': 'Untitled', 'untitledRecording': 'Untitled Recording', 'renameRecording': 'Rename Recording', 'fileCount': 'Found %{count} files for this recording', 'alerts': null, 'hintBar': null, 'buttons': null, 'actionSheet': null};
  565427:         r3 = {'missingLocationData': null, 'feedback': null, 'failedToExport': null, 'keptAsCsv': null, 'confirmDeletion': null, 'alreadyUploaded': null};
  565428:         r4 = {'title': 'Missing Location Data', 'message': 'One or more recordings do not contain location data, and thus cannot be exported to KML.'};
  565429:         r3[0] = r4;
  565430:         r4 = {'title': 'Feedback', 'message': "Thanks for using Sensor Logger! We'd love to hear any feedback you have.", 'noThanks': 'No Thanks', 'provideFeedback': 'Provide Feedback'};
  565431:         r3[1] = r4;
  565432:         r4 = {'title': 'Failed to export', 'message': 'An error occurred during export.'};
  565433:         r3[2] = r4;
  565434:         r4 = {'title': 'Some files kept as CSV', 'message': 'These files have rows that do not match their header, so they are included as CSV instead of Parquet:\n\n%{files}'};
  565435:         r3[3] = r4;
  565436:         r4 = {'title': 'Confirm Deletion', 'message': 'Are you sure you want to delete %{title}?'};
  565437:         r3[4] = r4;
  565438:         r4 = {'title': 'Already Uploaded', 'message': 'This recording has already been uploaded.'};
  565439:         r3[5] = r4;
  565440:         r1[4] = r3;
  565441:         r3 = {'partOfStudy': 'Part of a Study', 'uploadingRecording': 'Uploading Recording: %{progress}%', 'keepAppOpen': 'Keep the app open until the upload is complete.', 'uploadToCloud': 'Please upload this recording to Sensor Logger Cloud. Tap for more.', 'studyNoLongerExists': 'You made this recording for a Study that no longer exists.'};
  565442:         r1[5] = r3;
  565443:         r3 = {'rename': 'Rename', 'upload': 'Upload', 'analysisResources': 'Analysis Resources'};
  565444:         r1[6] = r3;
  565445:         r3 = {'freeTutorials': 'Free Tutorials & Sample Code', 'unitsDocumentation': 'Units & Documentation', 'buildDashboards': 'Build Dashboards'};
  565446:         r1[7] = r3;
  565447:         r2[22] = r1;
  565448:         r1 = {'investigator': null, 'participant': null, 'studyActiveAlert': null, 'tip': 'Join a Study by scanning a QR code provided by the Study investigator.'};
  565449:         r3 = {'title': 'I am an Investigator', 'subtitle': 'I would like to create a new Study so others can record and share their data with me.', 'callToAction': 'Create a Study'};
  565450:         r1[0] = r3;
  565451:         r3 = {'title': 'I am a Participant', 'subtitle': 'I would like to join a Study so I can record and share my data with an investigator.', 'callToAction': 'Find a Study'};
  565452:         r1[1] = r3;
  565453:         r3 = {'title': 'Study Active', 'message': 'You currently have an active Study. You must first deactivate it before creating a new one.', 'deactivate': 'Deactivate & Continue'};
  565454:         r1[2] = r3;
  565455:         r2[23] = r1;
~~~

#### Match 2: line 565708

~~~text
  565703:         r1[5] = r3;
  565704:         r3 = {'description': 'Exporta cada sensor a un archivo Parquet comprimido, empaquetado en un archivo zip.'};
  565705:         r1[6] = r3;
  565706:         r2[20] = r1;
  565707:         r1 = {'untitled': 'Sin título', 'untitledRecording': 'Grabación sin título', 'renameRecording': 'Renombrar grabación', 'fileCount': 'Se encontraron %{count} archivos para esta grabación', 'alerts': null, 'hintBar': null, 'buttons': null, 'actionSheet': null};
  565708:         r3 = {'missingLocationData': null, 'feedback': null, 'failedToExport': null, 'keptAsCsv': null, 'confirmDeletion': null, 'alreadyUploaded': null};
  565709:         r4 = {'title': 'Datos de ubicación faltantes', 'message': 'Una o más grabaciones no contienen datos de ubicación y, por lo tanto, no se pueden exportar a KML.'};
  565710:         r3[0] = r4;
  565711:         r4 = {'title': 'Comentarios', 'message': '¡Gracias por usar Sensor Logger! Nos encantaría escuchar tus comentarios.', 'noThanks': 'No, gracias', 'provideFeedback': 'Proporcionar comentarios'};
  565712:         r3[1] = r4;
  565713:         r4 = {'title': 'Error al exportar', 'message': 'Ocurrió un error durante la exportación'};
  565714:         r3[2] = r4;
  565715:         r4 = {'title': 'Algunos archivos se mantienen como CSV', 'message': 'Estos archivos tienen filas que no coinciden con su encabezado, por lo que se incluyen como CSV en lugar de Parquet:\n\n%{files}'};
  565716:         r3[3] = r4;
  565717:         r4 = {'title': 'Confirmar eliminación', 'message': '¿Estás seguro de que quieres eliminar %{title}?'};
  565718:         r3[4] = r4;
  565719:         r4 = {'title': 'Ya subido', 'message': 'Esta grabación ya ha sido subida.'};
  565720:         r3[5] = r4;
  565721:         r1[4] = r3;
  565722:         r3 = {'partOfStudy': 'Parte de un estudio', 'uploadingRecording': 'Subiendo grabación: %{progress}%', 'keepAppOpen': 'Mantén la aplicación abierta hasta que se complete la carga.', 'uploadToCloud': 'Por favor, sube esta grabación a Sensor Logger Cloud. Toca para más información.', 'studyNoLongerExists': 'Hiciste esta grabación para un estudio que ya no existe.'};
  565723:         r1[5] = r3;
  565724:         r3 = {'rename': 'Renombrar', 'upload': 'Subir', 'analysisResources': 'Recursos de análisis'};
  565725:         r1[6] = r3;
  565726:         r3 = {'freeTutorials': 'Tutoriales gratuitos y código de ejemplo', 'unitsDocumentation': 'Unidades y documentación', 'buildDashboards': 'Crear historia'};
  565727:         r1[7] = r3;
  565728:         r2[21] = r1;
  565729:         r1 = {'investigator': null, 'participant': null, 'studyActiveAlert': null, 'tip': 'Únete a un estudio escaneando un código QR proporcionado por el investigador del estudio.'};
  565730:         r3 = {'title': 'Soy un investigador', 'subtitle': 'Me gustaría crear un nuevo estudio para que otros puedan registrar y compartir sus datos conmigo.', 'callToAction': 'Crear un estudio'};
  565731:         r1[0] = r3;
  565732:         r3 = {'title': 'Soy un participante', 'subtitle': 'Me gustaría unirme a un estudio para poder registrar y compartir mis datos con un investigador.', 'callToAction': 'Buscar un estudio'};
  565733:         r1[1] = r3;
  565734:         r3 = {'title': 'Estudio activo', 'message': 'Actualmente tienes un estudio activo. Primero debes desactivarlo antes de crear uno nuevo.', 'deactivate': 'Desactivar y continuar'};
  565735:         r1[2] = r3;
  565736:         r2[22] = r1;
~~~

#### Match 3: line 565993

~~~text
  565988:         r1[5] = r3;
  565989:         r3 = {'description': '将每个传感器导出为压缩的Parquet文件，并打包成zip文件。'};
  565990:         r1[6] = r3;
  565991:         r2[21] = r1;
  565992:         r1 = {'untitled': '无标题', 'untitledRecording': '无标题数据记录', 'renameRecording': '重新命名数据记录', 'fileCount': '找到此数据记录的 %{count} 个文件', 'alerts': null, 'hintBar': null, 'buttons': null, 'actionSheet': null};
  565993:         r3 = {'missingLocationData': null, 'feedback': null, 'failedToExport': null, 'keptAsCsv': null, 'confirmDeletion': null, 'alreadyUploaded': null};
  565994:         r4 = {'title': '缺少位置数据', 'message': '一个或多个数据记录不包含位置数据，因此无法导出为KML。'};
  565995:         r3[0] = r4;
  565996:         r4 = {'title': '反馈', 'message': '感谢使用Sensor Logger！我们很乐意听取您的任何反馈。', 'noThanks': '不用了，谢谢', 'provideFeedback': '提供反馈'};
  565997:         r3[1] = r4;
  565998:         r4 = {'title': '导出失败', 'message': '导出过程中发生错误'};
  565999:         r3[2] = r4;
  566000:         r4 = {'title': '部分文件保留为CSV', 'message': '这些文件中有与表头不一致的行，因此以CSV而非Parquet格式包含在内：\n\n%{files}'};
  566001:         r3[3] = r4;
  566002:         r4 = {'title': '确认删除', 'message': '您确定要删除 %{title} 吗？'};
  566003:         r3[4] = r4;
  566004:         r4 = {'title': '已上传', 'message': '此数据记录已经上传。'};
  566005:         r3[5] = r4;
  566006:         r1[4] = r3;
  566007:         r3 = {'partOfStudy': '研究的一部分', 'uploadingRecording': '上传数据记录中：%{progress}%', 'keepAppOpen': '保持应用打开，直到上传完成。', 'uploadToCloud': '请将此数据记录上传到Sensor Logger Cloud。点击了解更多。', 'studyNoLongerExists': '您为一个不再存在的研究制作了此数据记录。'};
  566008:         r1[5] = r3;
  566009:         r3 = {'rename': '重新命名', 'upload': '上传', 'analysisResources': '分析资源'};
  566010:         r1[6] = r3;
  566011:         r3 = {'freeTutorials': '免费教程和示例代码', 'unitsDocumentation': '单位和文档', 'buildDashboards': '构建故事'};
  566012:         r1[7] = r3;
  566013:         r2[22] = r1;
  566014:         r1 = {'investigator': null, 'participant': null, 'studyActiveAlert': null, 'tip': '通过扫描研究调查员提供的二维码加入研究。'};
  566015:         r3 = {'title': '我是研究员', 'subtitle': '我想创建一项新研究，以便其他人可以记录并与我分享他们的数据。', 'callToAction': '创建研究'};
  566016:         r1[0] = r3;
  566017:         r3 = {'title': '我是参与者', 'subtitle': '我想加入一项研究，以便我可以记录并与研究员分享我的数据。', 'callToAction': '查找研究'};
  566018:         r1[1] = r3;
  566019:         r3 = {'title': '研究已激活', 'message': '您当前有一项活动研究。您必须先停用它才能创建新研究。', 'deactivate': '停止并继续'};
  566020:         r1[2] = r3;
  566021:         r2[23] = r1;
~~~

#### Match 4: line 566276

~~~text
  566271:         r1[5] = r3;
  566272:         r3 = {'description': '將每個感測器匯出為壓縮的Parquet檔案，並打包成zip檔案。'};
  566273:         r1[6] = r3;
  566274:         r2[21] = r1;
  566275:         r1 = {'untitled': '無標題', 'untitledRecording': '無標題數據記錄', 'renameRecording': '重新命名數據記錄', 'fileCount': '找到此數據記錄的 %{count} 個檔案', 'alerts': null, 'hintBar': null, 'buttons': null, 'actionSheet': null};
  566276:         r3 = {'missingLocationData': null, 'feedback': null, 'failedToExport': null, 'keptAsCsv': null, 'confirmDeletion': null, 'alreadyUploaded': null};
  566277:         r4 = {'title': '缺少位置數據', 'message': '一個或多個數據記錄不包含位置數據，因此無法匯出為KML。'};
  566278:         r3[0] = r4;
  566279:         r4 = {'title': '反饋', 'message': '感謝使用Sensor Logger！我們很樂意聽取您的任何反饋。', 'noThanks': '不用了，謝謝', 'provideFeedback': '提供反饋'};
  566280:         r3[1] = r4;
  566281:         r4 = {'title': '匯出失敗', 'message': '匯出過程中發生錯誤'};
  566282:         r3[2] = r4;
  566283:         r4 = {'title': '部分檔案保留為CSV', 'message': '這些檔案中有與標頭不一致的列，因此以CSV而非Parquet格式包含在內：\n\n%{files}'};
  566284:         r3[3] = r4;
  566285:         r4 = {'title': '確認刪除', 'message': '您確定要刪除 %{title} 嗎？'};
  566286:         r3[4] = r4;
  566287:         r4 = {'title': '已上傳', 'message': '此數據記錄已經上傳。'};
  566288:         r3[5] = r4;
  566289:         r1[4] = r3;
  566290:         r3 = {'partOfStudy': '研究的一部分', 'uploadingRecording': '上傳數據記錄中：%{progress}%', 'keepAppOpen': '保持應用打開，直到上傳完成。', 'uploadToCloud': '請將此數據記錄上傳到Sensor Logger Cloud。點擊瞭解更多。', 'studyNoLongerExists': '您為一個不再存在的研究製作了此數據記錄。'};
  566291:         r1[5] = r3;
  566292:         r3 = {'rename': '重新命名', 'upload': '上傳', 'analysisResources': '分析資源'};
  566293:         r1[6] = r3;
  566294:         r3 = {'freeTutorials': '免費教程和示例代碼', 'unitsDocumentation': '單位和文檔', 'buildDashboards': '建立故事'};
  566295:         r1[7] = r3;
  566296:         r2[22] = r1;
  566297:         r1 = {'investigator': null, 'participant': null, 'studyActiveAlert': null, 'tip': '通過掃描研究調查員提供的二維碼加入研究。'};
  566298:         r3 = {'title': '我是研究員', 'subtitle': '我想建立一項新研究，以便其他人可以記錄並與我分享他們的數據。', 'callToAction': '建立研究'};
  566299:         r1[0] = r3;
  566300:         r3 = {'title': '我是參與者', 'subtitle': '我想加入一項研究，以便我可以記錄並與研究員分享我的數據。', 'callToAction': '查找研究'};
  566301:         r1[1] = r3;
  566302:         r3 = {'title': '研究已啟動', 'message': '您當前有一項活動研究。您必須先停用它才能建立新研究。', 'deactivate': '停止並繼續'};
  566303:         r1[2] = r3;
  566304:         r2[23] = r1;
~~~

#### Match 5: line 566559

~~~text
  566554:         r1[5] = r3;
  566555:         r3 = {'description': '各センサーを圧縮されたParquetファイルにエクスポートし、zipファイルにまとめます。'};
  566556:         r1[6] = r3;
  566557:         r2[21] = r1;
  566558:         r1 = {'untitled': '無題', 'untitledRecording': '無題のデータ記録', 'renameRecording': 'データ記録名を変更', 'fileCount': 'このデータ記録の%{count}個のファイルが見つかりました', 'alerts': null, 'hintBar': null, 'buttons': null, 'actionSheet': null};
  566559:         r3 = {'missingLocationData': null, 'feedback': null, 'failedToExport': null, 'keptAsCsv': null, 'confirmDeletion': null, 'alreadyUploaded': null};
  566560:         r4 = {'title': '位置情報データがありません', 'message': '1つ以上のデータ記録に位置情報データが含まれていないため、KMLにエクスポートできません。'};
  566561:         r3[0] = r4;
  566562:         r4 = {'title': 'フィードバック', 'message': 'Sensor Loggerをご利用いただきありがとうございます！フィードバックをお聞かせください。', 'noThanks': 'いいえ、結構です', 'provideFeedback': 'フィードバックを提供'};
  566563:         r3[1] = r4;
  566564:         r4 = {'title': 'エクスポートに失敗しました', 'message': 'エクスポート中にエラーが発生しました'};
  566565:         r3[2] = r4;
  566566:         r4 = {'title': '一部のファイルはCSVのままです', 'message': 'これらのファイルにはヘッダーと一致しない行があるため、ParquetではなくCSVのまま含まれています：\n\n%{files}'};
  566567:         r3[3] = r4;
  566568:         r4 = {'title': '削除の確認', 'message': '%{title}を削除してもよろしいですか？'};
  566569:         r3[4] = r4;
  566570:         r4 = {'title': '既にアップロード済み', 'message': 'このデータ記録は既にアップロードされています。'};
  566571:         r3[5] = r4;
  566572:         r1[4] = r3;
  566573:         r3 = {'partOfStudy': '研究の一部', 'uploadingRecording': 'データ記録をアップロード中: %{progress}%', 'keepAppOpen': 'アップロードが完了するまでアプリを開いたままにしてください。', 'uploadToCloud': 'このデータ記録をSensor Logger Cloudにアップロードしてください。タップして詳細を確認してください。', 'studyNoLongerExists': 'このデータ記録は、既に存在しない研究用に作成されました。'};
  566574:         r1[5] = r3;
  566575:         r3 = {'rename': '名前変更', 'upload': 'アップロード', 'analysisResources': '分析リソース'};
  566576:         r1[6] = r3;
  566577:         r3 = {'freeTutorials': '無料チュートリアルとサンプルコード', 'unitsDocumentation': '単位とドキュメント', 'buildDashboards': 'ストーリーを作成'};
  566578:         r1[7] = r3;
  566579:         r2[22] = r1;
  566580:         r1 = {'investigator': null, 'participant': null, 'studyActiveAlert': null, 'tip': '研究調査員が提供するQRコードをスキャンして研究に参加します。'};
  566581:         r3 = {'title': '私は調査員です', 'subtitle': '他の人がデータを記録して共有できるように、新しい研究を作成したいと思います。', 'callToAction': '研究を作成'};
  566582:         r1[0] = r3;
  566583:         r3 = {'title': '私は参加者です', 'subtitle': '調査員とデータを記録して共有できるように、研究に参加したいと思います。', 'callToAction': '研究を見つける'};
  566584:         r1[1] = r3;
  566585:         r3 = {'title': '研究がアクティブです', 'message': '現在アクティブな研究があります。新しい研究を作成する前に、まずそれを非アクティブ化する必要があります。', 'deactivate': '停止して続行'};
  566586:         r1[2] = r3;
  566587:         r2[23] = r1;
~~~

#### Match 6: line 566840

~~~text
  566835:         r1[5] = r3;
  566836:         r3 = {'description': 'Exportiert jeden Sensor in eine komprimierte Parquet-Datei, gepackt in eine ZIP-Datei.'};
  566837:         r1[6] = r3;
  566838:         r2[20] = r1;
  566839:         r1 = {'untitled': 'Ohne Titel', 'untitledRecording': 'Unbenannte Aufnahme', 'renameRecording': 'Aufnahme umbenennen', 'fileCount': '%{count} Dateien für diese Aufnahme gefunden', 'alerts': null, 'hintBar': null, 'buttons': null, 'actionSheet': null};
  566840:         r3 = {'missingLocationData': null, 'feedback': null, 'failedToExport': null, 'keptAsCsv': null, 'confirmDeletion': null, 'alreadyUploaded': null};
  566841:         r4 = {'title': 'Fehlende Standortdaten', 'message': 'Eine oder mehrere Aufnahmen enthalten keine Standortdaten und können daher nicht nach KML exportiert werden.'};
  566842:         r3[0] = r4;
  566843:         r4 = {'title': 'Feedback', 'message': 'Vielen Dank für die Verwendung von Sensor Logger! Wir würden uns über Ihr Feedback freuen.', 'noThanks': 'Nein danke', 'provideFeedback': 'Feedback geben'};
  566844:         r3[1] = r4;
  566845:         r4 = {'title': 'Export fehlgeschlagen', 'message': 'Beim Export ist ein Fehler aufgetreten'};
  566846:         r3[2] = r4;
  566847:         r4 = {'title': 'Einige Dateien als CSV beibehalten', 'message': 'Diese Dateien enthalten Zeilen, die nicht zu ihrer Kopfzeile passen, und sind daher als CSV statt als Parquet enthalten:\n\n%{files}'};
  566848:         r3[3] = r4;
  566849:         r4 = {'title': 'Löschen bestätigen', 'message': 'Möchten Sie %{title} wirklich löschen?'};
  566850:         r3[4] = r4;
  566851:         r4 = {'title': 'Bereits hochgeladen', 'message': 'Diese Aufnahme wurde bereits hochgeladen.'};
  566852:         r3[5] = r4;
  566853:         r1[4] = r3;
  566854:         r3 = {'partOfStudy': 'Teil einer Studie', 'uploadingRecording': 'Aufnahme wird hochgeladen: %{progress}%', 'keepAppOpen': 'Halten Sie die App geöffnet, bis der Upload abgeschlossen ist.', 'uploadToCloud': 'Bitte laden Sie diese Aufnahme in die Sensor Logger Cloud hoch. Tippen für mehr.', 'studyNoLongerExists': 'Sie haben diese Aufnahme für eine Studie gemacht, die nicht mehr existiert.'};
  566855:         r1[5] = r3;
  566856:         r3 = {'rename': 'Umbenennen', 'upload': 'Hochladen', 'analysisResources': 'Analyse-Ressourcen'};
  566857:         r1[6] = r3;
  566858:         r3 = {'freeTutorials': 'Kostenlose Tutorials & Beispielcode', 'unitsDocumentation': 'Einheiten & Dokumentation', 'buildDashboards': 'Story erstellen'};
  566859:         r1[7] = r3;
  566860:         r2[21] = r1;
  566861:         r1 = {'investigator': null, 'participant': null, 'studyActiveAlert': null, 'tip': 'Treten Sie einer Studie bei, indem Sie einen vom Studienforscher bereitgestellten QR-Code scannen.'};
  566862:         r3 = {'title': 'Ich bin ein Forscher', 'subtitle': 'Ich möchte eine neue Studie erstellen, damit andere ihre Daten aufzeichnen und mit mir teilen können.', 'callToAction': 'Studie erstellen'};
  566863:         r1[0] = r3;
  566864:         r3 = {'title': 'Ich bin ein Teilnehmer', 'subtitle': 'Ich möchte einer Studie beitreten, damit ich meine Daten aufzeichnen und mit einem Forscher teilen kann.', 'callToAction': 'Studie finden'};
  566865:         r1[1] = r3;
  566866:         r3 = {'title': 'Studie aktiv', 'message': 'Sie haben derzeit eine aktive Studie. Sie müssen sie zuerst deaktivieren, bevor Sie eine neue erstellen.', 'deactivate': 'Deaktivieren & Fortfahren'};
  566867:         r1[2] = r3;
  566868:         r2[22] = r1;
~~~

### Anchor: parquetCompressionLevel
Occurrences: 3

First source locations: 1057242, 1061790, 1061792

#### Match 1: line 1057242

~~~text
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
~~~

#### Match 2: line 1061790

~~~text
 1061785:                                                             _closure2_slot10 = r4;
 1061786:                                                             r49 = _closure0_slot11;
 1061787:                                                             r52 = r49.exportRecording;
 1061788:                                                             r50 = _env_r53_slot3;
 1061789:                                                             r49 = _closure1_slot4;
 1061790:                                                             r48 = {'format': 'parquet', 'parquetCompressionLevel': null, 'parquetCompact': null};
 1061791:                                                             r54 = _closure1_slot3;
 1061792:                                                             r54 = r54.parquetCompressionLevel;
 1061793:                                                             r48[1] = r54;
 1061794:                                                             r53 = _closure1_slot3;
 1061795:                                                             r53 = r53.parquetCompact;
 1061796:                                                             r48[2] = r53;
 1061797:                                                             r49 = r52.bind(r42)(r50, r49, r48);
 1061798:                                                             _closure2_slot12 = r22;
 1061799:                                                             r2 = r5;
 1061800:                                                             _closure2_slot13 = r5;
 1061801: case 1677: // try_end19
 1061802:                                                             r48 = {'value': null, 'done': false};
 1061803:                                                             r48[0] = r49;
 1061804:                                                             return r48;
 1061805: case 1689: // try_start_20
 1061806:                                                             r48 = _closure2_slot8;
 1061807:                                                             r49 = _closure0_slot10;
 1061808:                                                             r52 = r49.Alert;
 1061809:                                                             r50 = r52.alert;
 1061810:                                                             r49 = _closure0_slot28;
 1061811:                                                             r53 = r49.i18n;
 1061812:                                                             r49 = r53.t;
 1061813:                                                             r49 = r49.bind(r53)(r26);
 1061814:                                                             r48 = _closure0_slot28;
 1061815:                                                             r53 = r48.i18n;
 1061816:                                                             r48 = r53.t;
 1061817:                                                             r48 = r48.bind(r53)(r25);
 1061818:                                                             r48 = r50.bind(r52)(r49, r48);
~~~

#### Match 3: line 1061792

~~~text
 1061787:                                                             r52 = r49.exportRecording;
 1061788:                                                             r50 = _env_r53_slot3;
 1061789:                                                             r49 = _closure1_slot4;
 1061790:                                                             r48 = {'format': 'parquet', 'parquetCompressionLevel': null, 'parquetCompact': null};
 1061791:                                                             r54 = _closure1_slot3;
 1061792:                                                             r54 = r54.parquetCompressionLevel;
 1061793:                                                             r48[1] = r54;
 1061794:                                                             r53 = _closure1_slot3;
 1061795:                                                             r53 = r53.parquetCompact;
 1061796:                                                             r48[2] = r53;
 1061797:                                                             r49 = r52.bind(r42)(r50, r49, r48);
 1061798:                                                             _closure2_slot12 = r22;
 1061799:                                                             r2 = r5;
 1061800:                                                             _closure2_slot13 = r5;
 1061801: case 1677: // try_end19
 1061802:                                                             r48 = {'value': null, 'done': false};
 1061803:                                                             r48[0] = r49;
 1061804:                                                             return r48;
 1061805: case 1689: // try_start_20
 1061806:                                                             r48 = _closure2_slot8;
 1061807:                                                             r49 = _closure0_slot10;
 1061808:                                                             r52 = r49.Alert;
 1061809:                                                             r50 = r52.alert;
 1061810:                                                             r49 = _closure0_slot28;
 1061811:                                                             r53 = r49.i18n;
 1061812:                                                             r49 = r53.t;
 1061813:                                                             r49 = r49.bind(r53)(r26);
 1061814:                                                             r48 = _closure0_slot28;
 1061815:                                                             r53 = r48.i18n;
 1061816:                                                             r48 = r53.t;
 1061817:                                                             r48 = r48.bind(r53)(r25);
 1061818:                                                             r48 = r50.bind(r52)(r49, r48);
 1061819:                                                             r2 = r7;
 1061820:                                                             _closure2_slot13 = r7;
~~~

### Anchor: parquetCompact
Occurrences: 3

First source locations: 1057242, 1061790, 1061795

#### Match 1: line 1057242

~~~text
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
~~~

#### Match 2: line 1061790

~~~text
 1061785:                                                             _closure2_slot10 = r4;
 1061786:                                                             r49 = _closure0_slot11;
 1061787:                                                             r52 = r49.exportRecording;
 1061788:                                                             r50 = _env_r53_slot3;
 1061789:                                                             r49 = _closure1_slot4;
 1061790:                                                             r48 = {'format': 'parquet', 'parquetCompressionLevel': null, 'parquetCompact': null};
 1061791:                                                             r54 = _closure1_slot3;
 1061792:                                                             r54 = r54.parquetCompressionLevel;
 1061793:                                                             r48[1] = r54;
 1061794:                                                             r53 = _closure1_slot3;
 1061795:                                                             r53 = r53.parquetCompact;
 1061796:                                                             r48[2] = r53;
 1061797:                                                             r49 = r52.bind(r42)(r50, r49, r48);
 1061798:                                                             _closure2_slot12 = r22;
 1061799:                                                             r2 = r5;
 1061800:                                                             _closure2_slot13 = r5;
 1061801: case 1677: // try_end19
 1061802:                                                             r48 = {'value': null, 'done': false};
 1061803:                                                             r48[0] = r49;
 1061804:                                                             return r48;
 1061805: case 1689: // try_start_20
 1061806:                                                             r48 = _closure2_slot8;
 1061807:                                                             r49 = _closure0_slot10;
 1061808:                                                             r52 = r49.Alert;
 1061809:                                                             r50 = r52.alert;
 1061810:                                                             r49 = _closure0_slot28;
 1061811:                                                             r53 = r49.i18n;
 1061812:                                                             r49 = r53.t;
 1061813:                                                             r49 = r49.bind(r53)(r26);
 1061814:                                                             r48 = _closure0_slot28;
 1061815:                                                             r53 = r48.i18n;
 1061816:                                                             r48 = r53.t;
 1061817:                                                             r48 = r48.bind(r53)(r25);
 1061818:                                                             r48 = r50.bind(r52)(r49, r48);
~~~

#### Match 3: line 1061795

~~~text
 1061790:                                                             r48 = {'format': 'parquet', 'parquetCompressionLevel': null, 'parquetCompact': null};
 1061791:                                                             r54 = _closure1_slot3;
 1061792:                                                             r54 = r54.parquetCompressionLevel;
 1061793:                                                             r48[1] = r54;
 1061794:                                                             r53 = _closure1_slot3;
 1061795:                                                             r53 = r53.parquetCompact;
 1061796:                                                             r48[2] = r53;
 1061797:                                                             r49 = r52.bind(r42)(r50, r49, r48);
 1061798:                                                             _closure2_slot12 = r22;
 1061799:                                                             r2 = r5;
 1061800:                                                             _closure2_slot13 = r5;
 1061801: case 1677: // try_end19
 1061802:                                                             r48 = {'value': null, 'done': false};
 1061803:                                                             r48[0] = r49;
 1061804:                                                             return r48;
 1061805: case 1689: // try_start_20
 1061806:                                                             r48 = _closure2_slot8;
 1061807:                                                             r49 = _closure0_slot10;
 1061808:                                                             r52 = r49.Alert;
 1061809:                                                             r50 = r52.alert;
 1061810:                                                             r49 = _closure0_slot28;
 1061811:                                                             r53 = r49.i18n;
 1061812:                                                             r49 = r53.t;
 1061813:                                                             r49 = r49.bind(r53)(r26);
 1061814:                                                             r48 = _closure0_slot28;
 1061815:                                                             r53 = r48.i18n;
 1061816:                                                             r48 = r53.t;
 1061817:                                                             r48 = r48.bind(r53)(r25);
 1061818:                                                             r48 = r50.bind(r52)(r49, r48);
 1061819:                                                             r2 = r7;
 1061820:                                                             _closure2_slot13 = r7;
 1061821: case 1762: // try_end20
 1061822:                                                             r48 = {'value': undefined, 'done': true};
 1061823:                                                             return r48;
~~~

### Anchor: StudyMetadata
Occurrences: 14

First source locations: 1062822, 1063570, 1063580, 1063857, 1377429, 1378957, 1379139, 1380778, 1380841, 1380921, 1384774, 1384795, 1441146, 1523503

#### Match 1: line 1062822

~~~text
 1062817:                             r9 = _env_r7_slot0;
 1062818:                             r22 = r9.path;
 1062819:                             r9 = global;
 1062820:                             r9 = r9.HermesInternal;
 1062821:                             r12 = r9.concat;
 1062822:                             r21 = '/StudyMetadata.json';
 1062823:                             r23 = '/';
 1062824:                             r25 = '';
 1062825:                             r9 = r26[r12](r25, r24, r23, r22, r21);
 1062826:                             _env_r7_slot9 = r9;
 1062827:                             r8 = _env_r8_slot12;
 1062828:                             r8 = r8.default;
 1062829:                             r9 = r8.fs;
 1062830:                             r8 = r9.exists;
 1062831:                             r7 = _env_r7_slot9;
 1062832:                             r7 = r8.bind(r9)(r7);
 1062833:                             _closure1_slot9 = r4;
 1062834:                             r2 = r5;
 1062835:                             _closure1_slot10 = r5;
 1062836: case 826: // try_end6
 1062837:                             r5 = {'value': null, 'done': false};
 1062838:                             r5[0] = r7;
 1062839:                             return r5;
 1062840: case 838: // try_start_7
 1062841:                             r5 = _closure1_slot7;
 1062842:                             r8 = _env_r5_slot2;
 1062843:                             r7 = false;
 1062844:                             r5 = undefined;
 1062845:                             r5 = r8.bind(r5)(r7);
 1062846:                             r2 = r6;
 1062847:                             _closure1_slot10 = r6;
 1062848: case 862: // try_end7
 1062849:                             r5 = {'value': undefined, 'done': true};
 1062850:                             return r5;
~~~

#### Match 2: line 1063570

~~~text
 1063565:                             r23 = global;
 1063566:                             r22 = 'failed sqlite';
 1063567:                             r21 = 'detailsScreen.alerts.failedToExport.title';
 1063568:                             r20 = 'detailsScreen.alerts.failedToExport.message';
 1063569:                             r19 = 5;
 1063570:                             r18 = 'CREATE TABLE IF NOT EXISTS StudyMetadata (title TEXT, description TEXT, asked TEXT, optional BOOLEAN, value TEXT);';
 1063571:                             r17 = '/';
 1063572:                             r16 = 'utf8';
 1063573:                             r15 = 6;
 1063574:                             r14 = 7;
 1063575:                             r13 = ', ';
 1063576:                             r12 = ';';
 1063577:                             r11 = 'INSERT INTO Tags VALUES ';
 1063578:                             r10 = 'CREATE TABLE IF NOT EXISTS Tags (tag TEXT);';
 1063579:                             r9 = null;
 1063580:                             r8 = 'INSERT INTO StudyMetadata VALUES ';
 1063581:                             if(!(r29 !== r7)) { _fun34920_ip = 1657; continue _fun34920 }
 1063582: case 113: // try_start_0
 1063583:                             r2 = r4;
 1063584:                             _closure1_slot9 = r4;
 1063585:                             r29 = _closure1_slot8;
 1063586:                             if(!(r28 !== r29)) { _fun34920_ip = 1348; continue _fun34920 }
 1063587: case 131:
 1063588:                             if(!(r5 !== r29)) { _fun34920_ip = 1317; continue _fun34920 }
 1063589: case 138:
 1063590:                             if(!(r4 !== r29)) { _fun34920_ip = 1158; continue _fun34920 }
 1063591: case 145:
 1063592:                             if(!(r7 !== r29)) { _fun34920_ip = 1063; continue _fun34920 }
 1063593: case 152:
 1063594:                             if(!(r24 !== r29)) { _fun34920_ip = 568; continue _fun34920 }
 1063595: case 159:
 1063596:                             if(!(r19 !== r29)) { _fun34920_ip = 470; continue _fun34920 }
 1063597: case 166:
 1063598:                             if(!(r15 !== r29)) { _fun34920_ip = 277; continue _fun34920 }
~~~

#### Match 3: line 1063580

~~~text
 1063575:                             r13 = ', ';
 1063576:                             r12 = ';';
 1063577:                             r11 = 'INSERT INTO Tags VALUES ';
 1063578:                             r10 = 'CREATE TABLE IF NOT EXISTS Tags (tag TEXT);';
 1063579:                             r9 = null;
 1063580:                             r8 = 'INSERT INTO StudyMetadata VALUES ';
 1063581:                             if(!(r29 !== r7)) { _fun34920_ip = 1657; continue _fun34920 }
 1063582: case 113: // try_start_0
 1063583:                             r2 = r4;
 1063584:                             _closure1_slot9 = r4;
 1063585:                             r29 = _closure1_slot8;
 1063586:                             if(!(r28 !== r29)) { _fun34920_ip = 1348; continue _fun34920 }
 1063587: case 131:
 1063588:                             if(!(r5 !== r29)) { _fun34920_ip = 1317; continue _fun34920 }
 1063589: case 138:
 1063590:                             if(!(r4 !== r29)) { _fun34920_ip = 1158; continue _fun34920 }
 1063591: case 145:
 1063592:                             if(!(r7 !== r29)) { _fun34920_ip = 1063; continue _fun34920 }
 1063593: case 152:
 1063594:                             if(!(r24 !== r29)) { _fun34920_ip = 568; continue _fun34920 }
 1063595: case 159:
 1063596:                             if(!(r19 !== r29)) { _fun34920_ip = 470; continue _fun34920 }
 1063597: case 166:
 1063598:                             if(!(r15 !== r29)) { _fun34920_ip = 277; continue _fun34920 }
 1063599: case 170:
 1063600:                             if(!(r3 !== r5)) { _fun34920_ip = 268; continue _fun34920 }
 1063601: case 174:
 1063602:                             if(!(r3 !== r4)) { _fun34920_ip = 227; continue _fun34920 }
 1063603: case 178:
 1063604:                             _closure1_slot7 = r28;
 1063605:                             r29 = _closure1_slot4;
 1063606:                             r30 = _env_r29_slot4;
 1063607:                             r29 = r30.close;
 1063608:                             r29 = r29.bind(r30)();
~~~

#### Match 4: line 1063857

~~~text
 1063852:                             r30 = r31.bind(r32)(r30);
 1063853:                             _env_r29_slot6 = r30;
 1063854:                             r32 = _env_r29_slot5;
 1063855:                             r31 = r32.find;
 1063856:                             r30 = function(a0) {
 1063857:                                 r2 = 'StudyMetadata.json';
 1063858:                                 r1 = a0;
 1063859:                                 r0 = r1 === r2;
 1063860:                                 return r0;
 1063861:                             };
 1063862:                             r30 = r31.bind(r32)(r30);
 1063863:                             _env_r29_slot7 = r30;
 1063864:                             r30 = async function() { // Original name: _loop, environment: r29
 1063865:                                 r0 = undefined;
 1063866:                                 r2 = undefined;
 1063867:                                 r2 = arguments;
 1063868:                                 r4 = r2;
 1063869:                                 r3 = makeAsyncIterator;
 1063870:                                 r2 = function* () { // Original name: ?anon_2__loop, environment: r2
 1063871:                                     r0 = 0;
 1063872:                                     var _closure0_slot1 = r0;
 1063873:                                     var _closure0_slot2 = r0;
 1063874:                                     r1 = function* () { // Original name: ?anon_2__loop, environment: r1
 1063875:                                         _fun39580: for(var _fun39580_ip = 0; ; ) switch(_fun39580_ip) {
 1063876: case 0:
 1063877:                                             r0 = _closure0_slot2;
 1063878:                                             r2 = r0;
 1063879:                                             r4 = 2;
 1063880:                                             if(!(r0 !== r4)) { _fun39580_ip = 367; continue _fun39580 }
 1063881: case 20:
 1063882:                                             r0 = arguments[1];
 1063883:                                             r3 = arguments[0];
 1063884:                                             r5 = r2;
 1063885:                                             r6 = 3;
~~~

#### Match 5: line 1377429

~~~text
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
~~~

#### Match 6: line 1378957

~~~text
 1378952:                             r2 = 'Camera';
 1378953:                             if(!(r5 !== r2)) { _fun30031_ip = 277; continue _fun30031 }
 1378954: case 36:
 1378955:                             r2 = r4.params;
 1378956:                             r6 = r2.name;
 1378957:                             r2 = 'StudyMetadata.json';
 1378958:                             if(!(r6 !== r2)) { _fun30031_ip = 211; continue _fun30031 }
 1378959: case 60:
 1378960:                             r15 = _closure0_slot40;
 1378961:                             r2 = r4.params;
 1378962:                             r13 = r2.path;
 1378963:                             r2 = r4.params;
 1378964:                             r11 = r2.name;
 1378965:                             r2 = global;
 1378966:                             r2 = r2.HermesInternal;
 1378967:                             r7 = r2.concat;
 1378968:                             r6 = '/';
 1378969:                             r16 = 'file://';
 1378970:                             r14 = r6;
 1378971:                             r12 = r6;
 1378972:                             r2 = r17[r7](r16, r15, r14, r13, r12, r11);
 1378973:                             var _closure1_slot0 = r4;
 1378974:                             var _closure1_slot1 = r2;
 1378975:                             var _closure1_slot2 = r1;
 1378976:                             r2 = r3.setOptions;
 1378977:                             r1 = {'title': null, 'headerRight': null};
 1378978:                             r7 = _closure0_slot35;
 1378979:                             r8 = r7.fixName;
 1378980:                             r7 = r4.params;
 1378981:                             r10 = r7.name;
 1378982:                             r9 = r10.split;
 1378983:                             r7 = '.';
 1378984:                             r7 = r9.bind(r10)(r7);
 1378985:                             r7 = r7[r0];
~~~

### Anchor: mmap_size
Occurrences: 1

First source locations: 1063563

#### Match 1: line 1063563

~~~text
 1063558:                             r29 = r2;
 1063559:                             r7 = 3;
 1063560:                             r5 = 1;
 1063561:                             r28 = 0;
 1063562:                             r26 = undefined;
 1063563:                             r25 = 'PRAGMA mmap_size=268435456;';
 1063564:                             r24 = 4;
 1063565:                             r23 = global;
 1063566:                             r22 = 'failed sqlite';
 1063567:                             r21 = 'detailsScreen.alerts.failedToExport.title';
 1063568:                             r20 = 'detailsScreen.alerts.failedToExport.message';
 1063569:                             r19 = 5;
 1063570:                             r18 = 'CREATE TABLE IF NOT EXISTS StudyMetadata (title TEXT, description TEXT, asked TEXT, optional BOOLEAN, value TEXT);';
 1063571:                             r17 = '/';
 1063572:                             r16 = 'utf8';
 1063573:                             r15 = 6;
 1063574:                             r14 = 7;
 1063575:                             r13 = ', ';
 1063576:                             r12 = ';';
 1063577:                             r11 = 'INSERT INTO Tags VALUES ';
 1063578:                             r10 = 'CREATE TABLE IF NOT EXISTS Tags (tag TEXT);';
 1063579:                             r9 = null;
 1063580:                             r8 = 'INSERT INTO StudyMetadata VALUES ';
 1063581:                             if(!(r29 !== r7)) { _fun34920_ip = 1657; continue _fun34920 }
 1063582: case 113: // try_start_0
 1063583:                             r2 = r4;
 1063584:                             _closure1_slot9 = r4;
 1063585:                             r29 = _closure1_slot8;
 1063586:                             if(!(r28 !== r29)) { _fun34920_ip = 1348; continue _fun34920 }
 1063587: case 131:
 1063588:                             if(!(r5 !== r29)) { _fun34920_ip = 1317; continue _fun34920 }
 1063589: case 138:
 1063590:                             if(!(r4 !== r29)) { _fun34920_ip = 1158; continue _fun34920 }
 1063591: case 145:
~~~

### Anchor: serviceUUIDs
Occurrences: 29

First source locations: 649484, 650963, 650966, 650995, 652157, 652160, 652182, 653395, 653398, 653411, 653514, 653519, 653575, 653582, 653615, 653625, 653628, 653632, 653697, 653700, 653723, 656646, 656773, 1335757, 1335762, 1335766, 1442072, 1442081, 1442223

#### Match 1: line 649484

~~~text
  649479:                                 return r0;
  649480:                             };
  649481:                             r27 = r27.bind(r28)(r25);
  649482:                             r25 = r27.join;
  649483:                             r25 = r25.bind(r27)(r12);
  649484:                             r26['serviceUUIDs'] = r25;
  649485:                             r25 = _env_r24_slot39;
  649486:                             r24 = _env_r23_slot0;
  649487:                             r23 = _env_r23_slot2;
  649488:                             r25[r24] = r23;
  649489:                             _closure1_slot5 = r5;
  649490:                             _fun32809_ip = 1000; continue _fun32809;
  649491: case 673:
  649492:                             _closure1_slot5 = r21;
  649493:                             r23 = _closure1_slot2;
  649494:                             r24 = _closure1_slot3;
  649495:                             r24 = _env_r24_slot56;
  649496:                             r23 = _env_r23_slot0;
  649497:                             r23 = r24[r23];
  649498:                             if(!(r23 == r20)) { _fun32809_ip = 758; continue _fun32809 }
  649499: case 701:
  649500:                             r23 = _closure1_slot2;
  649501:                             r24 = _closure1_slot3;
  649502:                             r24 = _env_r24_slot15;
  649503:                             r23 = _env_r23_slot0;
  649504:                             r23 = r24.bind(r21)(r23);
  649505:                             if(r23) { _fun32809_ip = 758; continue _fun32809 }
  649506: case 725:
  649507:                             r23 = _closure1_slot2;
  649508:                             r24 = _closure1_slot3;
  649509:                             r24 = _env_r24_slot5;
  649510:                             r25 = r24.default;
  649511:                             r24 = r25.disconnect;
  649512:                             r23 = _env_r23_slot0;
~~~

#### Match 2: line 650963

~~~text
  650958:                 r10 = r2;
  650959:                 r9 = r4;
  650960:                 r3 = copyDataProperties(r11, r10);
  650961:                 r3 = global;
  650962:                 r5 = r3.Set;
  650963:                 r6 = r6.serviceUUIDs;
  650964:                 r7 = new Array(2);
  650965:                 r7[0] = r6;
  650966:                 r4 = r4.serviceUUIDs;
  650967:                 r7[1] = r4;
  650968:                 r6 = r7.filter;
  650969:                 r4 = r3.Boolean;
  650970:                 r7 = r6.bind(r7)(r4);
  650971:                 r6 = r7.flatMap;
  650972:                 r1 = undefined;
  650973:                 r4 = function(a0) {
  650974:                     r2 = a0;
  650975:                     r1 = r2.split;
  650976:                     r0 = '|';
  650977:                     r0 = r1.bind(r2)(r0);
  650978:                     return r0;
  650979:                 };
  650980:                 r6 = r6.bind(r7)(r4);
  650981:                 r4 = r6.filter;
  650982:                 r3 = r3.Boolean;
  650983:                 r10 = r4.bind(r6)(r3);
  650984:                 r4 = Object.create(r5.prototype);
  650985:                 r11 = r4;
  650986:                 r3 = new r12[r5](r11, r10);
  650987:                 r5 = new Array(0);
  650988:                 r8 = 0;
  650989:                 r9 = r3 instanceof Object ? r3 : r4;
  650990:                 r10 = r5;
  650991:                 r0 = arraySpread(r11, r10, r9);
~~~

#### Match 3: line 650966

~~~text
  650961:                 r3 = global;
  650962:                 r5 = r3.Set;
  650963:                 r6 = r6.serviceUUIDs;
  650964:                 r7 = new Array(2);
  650965:                 r7[0] = r6;
  650966:                 r4 = r4.serviceUUIDs;
  650967:                 r7[1] = r4;
  650968:                 r6 = r7.filter;
  650969:                 r4 = r3.Boolean;
  650970:                 r7 = r6.bind(r7)(r4);
  650971:                 r6 = r7.flatMap;
  650972:                 r1 = undefined;
  650973:                 r4 = function(a0) {
  650974:                     r2 = a0;
  650975:                     r1 = r2.split;
  650976:                     r0 = '|';
  650977:                     r0 = r1.bind(r2)(r0);
  650978:                     return r0;
  650979:                 };
  650980:                 r6 = r6.bind(r7)(r4);
  650981:                 r4 = r6.filter;
  650982:                 r3 = r3.Boolean;
  650983:                 r10 = r4.bind(r6)(r3);
  650984:                 r4 = Object.create(r5.prototype);
  650985:                 r11 = r4;
  650986:                 r3 = new r12[r5](r11, r10);
  650987:                 r5 = new Array(0);
  650988:                 r8 = 0;
  650989:                 r9 = r3 instanceof Object ? r3 : r4;
  650990:                 r10 = r5;
  650991:                 r0 = arraySpread(r11, r10, r9);
  650992:                 r4 = r5.join;
  650993:                 r3 = '|';
  650994:                 r3 = r4.bind(r5)(r3);
~~~

#### Match 4: line 650995

~~~text
  650990:                 r10 = r5;
  650991:                 r0 = arraySpread(r11, r10, r9);
  650992:                 r4 = r5.join;
  650993:                 r3 = '|';
  650994:                 r3 = r4.bind(r5)(r3);
  650995:                 r2['serviceUUIDs'] = r3;
  650996:                 return r2;
  650997:             };
  650998:             r8['mergePeripheralMeta'] = r9;
  650999:             r9 = async function() { // Original name: disconnectAll, environment: r6
  651000:                 r0 = undefined;
  651001:                 r1 = undefined;
  651002:                 r1 = arguments;
  651003:                 r4 = r1;
  651004:                 r3 = makeAsyncIterator;
  651005:                 r2 = function* () { // Original name: ?anon_0_disconnectAll, environment: r1
  651006:                     r0 = 0;
  651007:                     var _closure1_slot20 = r0;
  651008:                     var _closure1_slot21 = r0;
  651009:                     var _closure1_slot19 = r0;
  651010:                     r1 = function* () { // Original name: ?anon_0_disconnectAll, environment: r1
  651011:                         _fun32811: for(var _fun32811_ip = 0; ; ) switch(_fun32811_ip) {
  651012: case 0:
  651013:                             r0 = _closure1_slot21;
  651014:                             r2 = r0;
  651015:                             r4 = 2;
  651016:                             if(!(r0 !== r4)) { _fun32811_ip = 2101; continue _fun32811 }
  651017: case 20:
  651018:                             r0 = arguments[1];
  651019:                             r3 = arguments[0];
  651020:                             r28 = r2;
  651021:                             r26 = 3;
  651022:                             r25 = 15;
  651023:                             r5 = 1;
~~~

#### Match 5: line 652157

~~~text
  652152:                             r16 = r8;
  652153:                             r15 = r10;
  652154:                             r9 = copyDataProperties(r17, r16);
  652155:                             r9 = global;
  652156:                             r11 = r9.Set;
  652157:                             r12 = r12.serviceUUIDs;
  652158:                             r13 = new Array(2);
  652159:                             r13[0] = r12;
  652160:                             r10 = r10.serviceUUIDs;
  652161:                             r13[1] = r10;
  652162:                             r12 = r13.filter;
  652163:                             r10 = r9.Boolean;
  652164:                             r13 = r12.bind(r13)(r10);
  652165:                             r12 = r13.flatMap;
  652166:                             r10 = /* fn#26070 already emitted */;
  652167:                             r12 = r12.bind(r13)(r10);
  652168:                             r10 = r12.filter;
  652169:                             r9 = r9.Boolean;
  652170:                             r16 = r10.bind(r12)(r9);
  652171:                             r10 = Object.create(r11.prototype);
  652172:                             r17 = r10;
  652173:                             r9 = new r18[r11](r17, r16);
  652174:                             r11 = new Array(0);
  652175:                             r14 = 0;
  652176:                             r15 = r9 instanceof Object ? r9 : r10;
  652177:                             r16 = r11;
  652178:                             r0 = arraySpread(r17, r16, r15);
  652179:                             r10 = r11.join;
  652180:                             r9 = '|';
  652181:                             r9 = r10.bind(r11)(r9);
  652182:                             r8['serviceUUIDs'] = r9;
  652183:                             r5 = r8;
  652184: case 211:
  652185:                             r8 = _closure1_slot1;
~~~

#### Match 6: line 652160

~~~text
  652155:                             r9 = global;
  652156:                             r11 = r9.Set;
  652157:                             r12 = r12.serviceUUIDs;
  652158:                             r13 = new Array(2);
  652159:                             r13[0] = r12;
  652160:                             r10 = r10.serviceUUIDs;
  652161:                             r13[1] = r10;
  652162:                             r12 = r13.filter;
  652163:                             r10 = r9.Boolean;
  652164:                             r13 = r12.bind(r13)(r10);
  652165:                             r12 = r13.flatMap;
  652166:                             r10 = /* fn#26070 already emitted */;
  652167:                             r12 = r12.bind(r13)(r10);
  652168:                             r10 = r12.filter;
  652169:                             r9 = r9.Boolean;
  652170:                             r16 = r10.bind(r12)(r9);
  652171:                             r10 = Object.create(r11.prototype);
  652172:                             r17 = r10;
  652173:                             r9 = new r18[r11](r17, r16);
  652174:                             r11 = new Array(0);
  652175:                             r14 = 0;
  652176:                             r15 = r9 instanceof Object ? r9 : r10;
  652177:                             r16 = r11;
  652178:                             r0 = arraySpread(r17, r16, r15);
  652179:                             r10 = r11.join;
  652180:                             r9 = '|';
  652181:                             r9 = r10.bind(r11)(r9);
  652182:                             r8['serviceUUIDs'] = r9;
  652183:                             r5 = r8;
  652184: case 211:
  652185:                             r8 = _closure1_slot1;
  652186:                             if(!r8) { _fun26075_ip = 293; continue _fun26075 }
  652187: case 218:
  652188:                             r7 = r5.isConnectable;
~~~

### Anchor: _decoded
Occurrences: 17

First source locations: 317034, 1072393, 1072401, 1072408, 1072410, 1381004, 1381008, 1439105, 1439113, 1439120, 1439122, 1441982, 1442203, 1471240, 1471248, 1471255, 1471257

#### Match 1: line 317034

~~~text
  317029:         r3 = function() { // Original name: get, environment: r2
  317030:             r0 = _closure0_slot366;
  317031:             return r0;
  317032:         };
  317033:         r4[1] = r3;
  317034:         r3 = 'HTTP_DECODED_RESPONSE_CONTENT_LENGTH';
  317035:         r3 = r5.bind(r7)(r6, r3, r4);
  317036:         r7 = r1.Object;
  317037:         r5 = r7.defineProperty;
  317038:         r4 = {'enumerable': true, 'get': null};
  317039:         r3 = function() { // Original name: get, environment: r2
  317040:             r0 = _closure0_slot367;
  317041:             return r0;
  317042:         };
  317043:         r4[1] = r3;
  317044:         r3 = 'HTTP_FLAVOR';
  317045:         r3 = r5.bind(r7)(r6, r3, r4);
  317046:         r7 = r1.Object;
  317047:         r5 = r7.defineProperty;
  317048:         r4 = {'enumerable': true, 'get': null};
  317049:         r3 = function() { // Original name: get, environment: r2
  317050:             r0 = _closure0_slot368;
  317051:             return r0;
  317052:         };
  317053:         r4[1] = r3;
  317054:         r3 = 'HTTP_FRAGMENT';
  317055:         r3 = r5.bind(r7)(r6, r3, r4);
  317056:         r7 = r1.Object;
  317057:         r5 = r7.defineProperty;
  317058:         r4 = {'enumerable': true, 'get': null};
  317059:         r3 = function() { // Original name: get, environment: r2
  317060:             r0 = _closure0_slot369;
  317061:             return r0;
  317062:         };
~~~

#### Match 2: line 1072393

~~~text
 1072388:                     r3 = r0.values;
 1072389:                     r4 = r3 == r1;
 1072390:                     r2 = undefined;
 1072391:                     if(r4) { _fun18446_ip = 34; continue _fun18446 }
 1072392: case 28:
 1072393:                     r2 = r3._decoded;
 1072394: case 34:
 1072395:                     if(!(r2 != r1)) { _fun18446_ip = 168; continue _fun18446 }
 1072396: case 41: // try_start_0
 1072397:                     r2 = global;
 1072398:                     r4 = r2.JSON;
 1072399:                     r3 = r4.parse;
 1072400:                     r2 = r0.values;
 1072401:                     r7 = r2._decoded;
 1072402:                     r6 = r7.replaceAll;
 1072403:                     r5 = ',';
 1072404:                     r2 = '|';
 1072405:                     r2 = r6.bind(r7)(r2, r5);
 1072406:                     r3 = r3.bind(r4)(r2);
 1072407:                     r4 = r0.values;
 1072408:                     r2 = r4._decoded;
 1072409:                     r10 = {};
 1072410:                     r8 = Object.assign(Object.create(r1), {'_decoded': 0});
 1072411:                     r9 = r4;
 1072412:                     r4 = copyDataProperties(r11, r10, r9);
 1072413:                     r1 = {};
 1072414:                     r10 = r1;
 1072415:                     r9 = r0;
 1072416:                     r2 = copyDataProperties(r11, r10);
 1072417:                     r2 = {};
 1072418:                     r10 = r2;
 1072419:                     r9 = r4;
 1072420:                     r4 = copyDataProperties(r11, r10);
 1072421:                     r10 = r2;
~~~

#### Match 3: line 1072401

~~~text
 1072396: case 41: // try_start_0
 1072397:                     r2 = global;
 1072398:                     r4 = r2.JSON;
 1072399:                     r3 = r4.parse;
 1072400:                     r2 = r0.values;
 1072401:                     r7 = r2._decoded;
 1072402:                     r6 = r7.replaceAll;
 1072403:                     r5 = ',';
 1072404:                     r2 = '|';
 1072405:                     r2 = r6.bind(r7)(r2, r5);
 1072406:                     r3 = r3.bind(r4)(r2);
 1072407:                     r4 = r0.values;
 1072408:                     r2 = r4._decoded;
 1072409:                     r10 = {};
 1072410:                     r8 = Object.assign(Object.create(r1), {'_decoded': 0});
 1072411:                     r9 = r4;
 1072412:                     r4 = copyDataProperties(r11, r10, r9);
 1072413:                     r1 = {};
 1072414:                     r10 = r1;
 1072415:                     r9 = r0;
 1072416:                     r2 = copyDataProperties(r11, r10);
 1072417:                     r2 = {};
 1072418:                     r10 = r2;
 1072419:                     r9 = r4;
 1072420:                     r4 = copyDataProperties(r11, r10);
 1072421:                     r10 = r2;
 1072422:                     r9 = r3;
 1072423:                     r3 = copyDataProperties(r11, r10);
 1072424:                     r1['values'] = r2;
 1072425: case 162: // try_end0
 1072426:                     return r1;
 1072427: case 164: // catch_target0
 1072428:                     CatchBlockStart(arg_register=1);
 1072429:                     return r0;
~~~

#### Match 4: line 1072408

~~~text
 1072403:                     r5 = ',';
 1072404:                     r2 = '|';
 1072405:                     r2 = r6.bind(r7)(r2, r5);
 1072406:                     r3 = r3.bind(r4)(r2);
 1072407:                     r4 = r0.values;
 1072408:                     r2 = r4._decoded;
 1072409:                     r10 = {};
 1072410:                     r8 = Object.assign(Object.create(r1), {'_decoded': 0});
 1072411:                     r9 = r4;
 1072412:                     r4 = copyDataProperties(r11, r10, r9);
 1072413:                     r1 = {};
 1072414:                     r10 = r1;
 1072415:                     r9 = r0;
 1072416:                     r2 = copyDataProperties(r11, r10);
 1072417:                     r2 = {};
 1072418:                     r10 = r2;
 1072419:                     r9 = r4;
 1072420:                     r4 = copyDataProperties(r11, r10);
 1072421:                     r10 = r2;
 1072422:                     r9 = r3;
 1072423:                     r3 = copyDataProperties(r11, r10);
 1072424:                     r1['values'] = r2;
 1072425: case 162: // try_end0
 1072426:                     return r1;
 1072427: case 164: // catch_target0
 1072428:                     CatchBlockStart(arg_register=1);
 1072429:                     return r0;
 1072430: case 168:
 1072431:                     return r0;
 1072432:                 }
 1072433:             };
 1072434:             var _closure0_slot26 = r3;
 1072435:             r3 = global;
 1072436:             r11 = r3.Object;
~~~

#### Match 5: line 1072410

~~~text
 1072405:                     r2 = r6.bind(r7)(r2, r5);
 1072406:                     r3 = r3.bind(r4)(r2);
 1072407:                     r4 = r0.values;
 1072408:                     r2 = r4._decoded;
 1072409:                     r10 = {};
 1072410:                     r8 = Object.assign(Object.create(r1), {'_decoded': 0});
 1072411:                     r9 = r4;
 1072412:                     r4 = copyDataProperties(r11, r10, r9);
 1072413:                     r1 = {};
 1072414:                     r10 = r1;
 1072415:                     r9 = r0;
 1072416:                     r2 = copyDataProperties(r11, r10);
 1072417:                     r2 = {};
 1072418:                     r10 = r2;
 1072419:                     r9 = r4;
 1072420:                     r4 = copyDataProperties(r11, r10);
 1072421:                     r10 = r2;
 1072422:                     r9 = r3;
 1072423:                     r3 = copyDataProperties(r11, r10);
 1072424:                     r1['values'] = r2;
 1072425: case 162: // try_end0
 1072426:                     return r1;
 1072427: case 164: // catch_target0
 1072428:                     CatchBlockStart(arg_register=1);
 1072429:                     return r0;
 1072430: case 168:
 1072431:                     return r0;
 1072432:                 }
 1072433:             };
 1072434:             var _closure0_slot26 = r3;
 1072435:             r3 = global;
 1072436:             r11 = r3.Object;
 1072437:             r10 = r11.defineProperty;
 1072438:             r9 = '__esModule';
~~~

#### Match 6: line 1381004

~~~text
 1380999: case 164:
 1381000:                     r6 = {};
 1381001: case 166:
 1381002:                     r12 = r8.bind(r10)(r6);
 1381003:                     r8 = r12.includes;
 1381004:                     r6 = '_decoded';
 1381005:                     r8 = r8.bind(r12)(r6);
 1381006:                     r10 = r12.filter;
 1381007:                     r6 = function(a0) {
 1381008:                         r2 = '_decoded';
 1381009:                         r1 = a0;
 1381010:                         r0 = r1 !== r2;
 1381011:                         return r0;
 1381012:                     };
 1381013:                     r6 = r10.bind(r12)(r6);
 1381014:                     _closure1_slot0 = r6;
 1381015:                     r10 = r11.useMemo;
 1381016:                     r6 = new Array(0);
 1381017:                     r5 = function() { // Environment: r5
 1381018:                         r1 = _closure0_slot31;
 1381019:                         r2 = r1.computePlottables;
 1381020:                         r1 = _closure1_slot0;
 1381021:                         r0 = undefined;
 1381022:                         r1 = r2.bind(r0)(r1);
 1381023:                         return r1;
 1381024:                     };
 1381025:                     r5 = r10.bind(r11)(r5, r6);
 1381026:                     r6 = r4.Object;
 1381027:                     r4 = r6.keys;
 1381028:                     r12 = r4.bind(r6)(r5);
 1381029:                     r4 = r12.length;
 1381030:                     if(!(r4 !== r0)) { _fun21011_ip = 514; continue _fun21011 }
 1381031: case 252:
 1381032:                     r4 = r12[r13];
~~~

### Anchor: 10000
Occurrences: 188

First source locations: 96566, 263039, 293384, 293514, 293561, 293750, 293797, 296814, 347226, 371413, 391321, 445875, 447360, 475621, 477009, 477264, 477531, 530602, 530707, 546063, 551773, 551775, 551874, 551921, 551959, 552018, 552475, 552794, 552871, 552920

#### Match 1: line 96566

~~~text
   96561:                     if(!(r0 !== r12)) { _fun4410_ip = 117; continue _fun4410 }
   96562: case 109:
   96563:                     r2 = 5000;
   96564:                     _fun4410_ip = 136; continue _fun4410;
   96565: case 117:
   96566:                     r2 = 10000;
   96567:                     _fun4410_ip = 136; continue _fun4410;
   96568: case 125:
   96569:                     r2 = 1073741823;
   96570:                     _fun4410_ip = 136; continue _fun4410;
   96571: case 133:
   96572:                     r2 = 250;
   96573: case 136:
   96574:                     r13 = a1;
   96575:                     r10 = r8 + r2;
   96576:                     r7 = {'id': null, 'callback': null, 'priorityLevel': null, 'startTime': null, 'expirationTime': null, 'sortIndex': 4294967295};
   96577:                     r14 = _closure0_slot8;
   96578:                     r14 = parseFloat(r14);
   96579:                     r15 = r14 + 1;
   96580:                     _closure0_slot8 = r15;
   96581:                     r7[0] = r14;
   96582:                     r7[1] = r13;
   96583:                     r7[2] = r12;
   96584:                     r7[3] = r8;
   96585:                     r7[4] = r10;
   96586:                     if(!(!(r8 > r11))) { _fun4410_ip = 343; continue _fun4410 }
   96587: case 194:
   96588:                     r7['sortIndex'] = r10;
   96589:                     r12 = _closure0_slot6;
   96590:                     r10 = r12.length;
   96591:                     r13 = r12.push;
   96592:                     r13 = r13.bind(r12)(r7);
   96593:                     r2 = 0;
   96594:                     if(!(r2 < r10)) { _fun4410_ip = 293; continue _fun4410 }
~~~

#### Match 2: line 263039

~~~text
  263034:                 r0 = r7 * r0;
  263035:                 r6 = r6[r2];
  263036:                 r1 = 722;
  263037:                 r3 = r6 * r1;
  263038:                 r1 = 128;
  263039:                 r4 = 10000;
  263040:                 r0 = r2 + r0;
  263041:                 r0 = r0 + r3;
  263042:                 r0 = r0 / r4;
  263043:                 r5 = r0 < r1;
  263044:                 return r5;
  263045:             };
  263046:             r4[39] = r6;
  263047:             r6 = function() { // Original name: isLight
  263048:                 r2 = this;
  263049:                 r1 = r2.isDark;
  263050:                 r1 = r1.bind(r2)();
  263051:                 r0 = !r1;
  263052:                 return r0;
  263053:             };
  263054:             r4[40] = r6;
  263055:             r6 = function() { // Original name: negate
  263056:                 _fun7176: for(var _fun7176_ip = 0; ; ) switch(_fun7176_ip) {
  263057: case 0:
  263058:                     r6 = this;
  263059:                     r5 = r6.rgb;
  263060:                     r5 = r5.bind(r6)();
  263061:                     r1 = 255;
  263062:                     r2 = 1;
  263063:                     r4 = 3;
  263064:                     r0 = 0;
  263065: case 23:
  263066:                     r6 = r5.color;
  263067:                     r7 = r5.color;
~~~

#### Match 3: line 293384

~~~text
  293379: case 103:
  293380:                 return r2;
  293381: case 105:
  293382:                 r2 = r3[r0];
  293383:                 r4 = r3[r1];
  293384:                 r0 = 1000000000;
  293385:                 r0 = r4 / r0;
  293386:                 r2 = r2 + r0;
  293387:                 return r2;
  293388: case 129:
  293389:                 r0 = 9999999999.0;
  293390:                 r2 = r3;
  293391:                 if(!(r2 > r0)) { _fun8169_ip = 156; continue _fun8169 }
  293392: case 146:
  293393:                 r0 = 1000;
  293394:                 r2 = r3 / r0;
  293395: case 156:
  293396:                 return r2;
  293397:             }
  293398:         };
  293399:         var _closure0_slot22 = r3;
  293400:         r3 = function(a0) { // Original name: spanToJSON, environment: r4
  293401:             _fun8170: for(var _fun8170_ip = 0; ; ) switch(_fun8170_ip) {
  293402: case 0:
  293403:                 r4 = a0;
  293404:                 r3 = r4.getSpanJSON;
  293405:                 if(!(typeof r3 !== 'object')) { _fun8170_ip = 716; continue _fun8170 }
  293406: case 17:
  293407:                 r3 = r4.spanContext;
  293408:                 r3 = r3.bind(r4)();
  293409:                 r10 = r3.spanId;
  293410:                 r6 = r3.traceId;
  293411:                 r3 = r4.attributes;
  293412:                 r1 = !r3;
~~~

#### Match 4: line 293514

~~~text
  293509:                 r5 = r10;
  293510:                 _fun8170_ip = 409; continue _fun8170;
  293511: case 355:
  293512:                 r10 = r12[r0];
  293513:                 r13 = r12[r1];
  293514:                 r0 = 1000000000;
  293515:                 r0 = r13 / r0;
  293516:                 r5 = r10 + r0;
  293517:                 _fun8170_ip = 409; continue _fun8170;
  293518: case 379:
  293519:                 r0 = 9999999999.0;
  293520:                 r10 = r12;
  293521:                 if(!(r10 > r0)) { _fun8170_ip = 406; continue _fun8170 }
  293522: case 396:
  293523:                 r0 = 1000;
  293524:                 r10 = r12 / r0;
  293525: case 406:
  293526:                 r5 = r10;
  293527: case 409:
  293528:                 r3[5] = r5;
  293529:                 if(!(typeof r11 !== 'bigint')) { _fun8170_ip = 539; continue _fun8170 }
  293530: case 421:
  293531:                 r5 = global;
  293532:                 r12 = r5.Array;
  293533:                 r10 = r12.isArray;
  293534:                 r10 = r10.bind(r12)(r11);
  293535:                 if(r10) { _fun8170_ip = 515; continue _fun8170 }
  293536: case 442:
  293537:                 r5 = r5.Date;
  293538:                 r1 = r11 instanceof r5;
  293539:                 if(r1) { _fun8170_ip = 473; continue _fun8170 }
  293540: case 455:
  293541:                 r5 = _closure0_slot9;
  293542:                 r5 = r5.timestampInSeconds;
~~~

#### Match 5: line 293561

~~~text
  293556:                 r5 = r10;
  293557:                 _fun8170_ip = 569; continue _fun8170;
  293558: case 515:
  293559:                 r10 = r11[r0];
  293560:                 r12 = r11[r1];
  293561:                 r0 = 1000000000;
  293562:                 r0 = r12 / r0;
  293563:                 r5 = r10 + r0;
  293564:                 _fun8170_ip = 569; continue _fun8170;
  293565: case 539:
  293566:                 r0 = 9999999999.0;
  293567:                 r10 = r11;
  293568:                 if(!(r10 > r0)) { _fun8170_ip = 566; continue _fun8170 }
  293569: case 556:
  293570:                 r0 = 1000;
  293571:                 r10 = r11 / r0;
  293572: case 566:
  293573:                 r5 = r10;
  293574: case 569:
  293575:                 if(r5) { _fun8170_ip = 574; continue _fun8170 }
  293576: case 572:
  293577:                 r5 = undefined;
  293578: case 574:
  293579:                 r3[6] = r5;
  293580:                 r5 = undefined;
  293581:                 if(!r9) { _fun8170_ip = 638; continue _fun8170 }
  293582: case 583:
  293583:                 r12 = r9.code;
  293584:                 r10 = _closure0_slot5;
  293585:                 r11 = r10.SPAN_STATUS_UNSET;
  293586:                 r5 = undefined;
  293587:                 if(!(r12 !== r11)) { _fun8170_ip = 638; continue _fun8170 }
  293588: case 604:
  293589:                 r11 = r9.code;
~~~

#### Match 6: line 293750

~~~text
  293745:                 r5 = r7;
  293746:                 _fun8171_ip = 425; continue _fun8171;
  293747: case 371:
  293748:                 r7 = r12[r0];
  293749:                 r13 = r12[r1];
  293750:                 r0 = 1000000000;
  293751:                 r0 = r13 / r0;
  293752:                 r5 = r7 + r0;
  293753:                 _fun8171_ip = 425; continue _fun8171;
  293754: case 395:
  293755:                 r0 = 9999999999.0;
  293756:                 r7 = r12;
  293757:                 if(!(r7 > r0)) { _fun8171_ip = 422; continue _fun8171 }
  293758: case 412:
  293759:                 r0 = 1000;
  293760:                 r7 = r12 / r0;
  293761: case 422:
  293762:                 r5 = r7;
  293763: case 425:
  293764:                 r3[4] = r5;
  293765:                 if(!(typeof r11 !== 'bigint')) { _fun8171_ip = 555; continue _fun8171 }
  293766: case 437:
  293767:                 r5 = global;
  293768:                 r12 = r5.Array;
  293769:                 r7 = r12.isArray;
  293770:                 r7 = r7.bind(r12)(r11);
  293771:                 if(r7) { _fun8171_ip = 531; continue _fun8171 }
  293772: case 458:
  293773:                 r5 = r5.Date;
  293774:                 r1 = r11 instanceof r5;
  293775:                 if(r1) { _fun8171_ip = 489; continue _fun8171 }
  293776: case 471:
  293777:                 r5 = _closure0_slot9;
  293778:                 r5 = r5.timestampInSeconds;
~~~

### Anchor: forwardFill
Occurrences: 1

First source locations: 1055447

#### Match 1: line 1055447

~~~text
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
~~~

### Anchor: resamplingInterval
Occurrences: 2

First source locations: 1055433, 1060653

#### Match 1: line 1055433

~~~text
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
~~~

#### Match 2: line 1060653

~~~text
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
 1060659:                             r4 = r4 + r8;
 1060660:                             r4 = r4 + r5;
 1060661:                             r5 = r2.upsampling;
 1060662:                             r4 = r4 + r8;
 1060663:                             r4 = r4 + r5;
 1060664:                             r5 = r2.groupingAbsolute;
 1060665:                             r2 = '';
 1060666:                             if(!r5) { _fun28266_ip = 198; continue _fun28266 }
 1060667: case 194:
 1060668:                             r2 = '-abs';
 1060669: case 198:
 1060670:                             r1 = r4 + r2;
 1060671:                             _fun28266_ip = 423; continue _fun28266;
 1060672: case 207:
 1060673:                             r5 = r7.replace;
 1060674:                             r4 = '';
 1060675:                             r2 = /-/g;
 1060676:                             r1 = r5.bind(r7)(r2, r4);
 1060677:                             _fun28266_ip = 423; continue _fun28266;
 1060678: case 241:
 1060679:                             r2 = r3.getTime;
 1060680:                             r1 = r2.bind(r3)();
 1060681:                             _fun28266_ip = 423; continue _fun28266;
~~~

### Anchor: DATETIME_UTC_FORMATTED
Occurrences: 23

First source locations: 569485, 1060636, 1061104, 1067544, 1067545, 1067548, 1067549, 1067552, 1067553, 1067564, 1067565, 1067568, 1067569, 1067572, 1067573, 1067596, 1067597, 1067604, 1067605, 1374350, 1375395, 1375888, 1450413

#### Match 1: line 569485

~~~text
  569480: case 14:
  569481:                     r2 = r3.fileName;
  569482: case 20:
  569483:                     if(!(r2 == r0)) { _fun13820_ip = 28; continue _fun13820 }
  569484: case 24:
  569485:                     r2 = 'RECORDING_NAME-DATETIME_UTC_FORMATTED';
  569486: case 28:
  569487:                     return r2;
  569488:                 }
  569489:             };
  569490:             var _closure0_slot68 = r4;
  569491:             r9 = global;
  569492:             r16 = r9.Object;
  569493:             r15 = r16.defineProperty;
  569494:             r14 = '__esModule';
  569495:             r13 = {'value': true};
  569496:             r13 = r15.bind(r16)(r6, r14, r13);
  569497:             r16 = r9.Object;
  569498:             r15 = r16.defineProperty;
  569499:             r14 = {'enumerable': true, 'get': null};
  569500:             r13 = function() { // Original name: get, environment: r3
  569501:                 r0 = _closure0_slot41;
  569502:                 r0 = r0.getSensorEnabled;
  569503:                 return r0;
  569504:             };
  569505:             r14[1] = r13;
  569506:             r13 = 'getSensorEnabled';
  569507:             r13 = r15.bind(r16)(r6, r13, r14);
  569508:             r16 = r9.Object;
  569509:             r15 = r16.defineProperty;
  569510:             r14 = {'enumerable': true, 'get': null};
  569511:             r13 = function() { // Original name: get, environment: r3
  569512:                 r0 = _closure0_slot41;
  569513:                 r0 = r0.getSensorSpeed;
~~~

#### Match 2: line 1060636

~~~text
 1060631: case 56:
 1060632:                             r3 = r3 instanceof Object ? r3 : r4;
 1060633:                             r4 = 'DATETIME_LOCAL_FORMATTED';
 1060634:                             if(!(r5 !== r4)) { _fun28266_ip = 256; continue _fun28266 }
 1060635: case 71:
 1060636:                             r4 = 'DATETIME_UTC_FORMATTED';
 1060637:                             if(!(r5 !== r4)) { _fun28266_ip = 423; continue _fun28266 }
 1060638: case 82:
 1060639:                             r4 = 'DATETIME_UTC_EPOCH';
 1060640:                             if(!(r5 !== r4)) { _fun28266_ip = 241; continue _fun28266 }
 1060641: case 93:
 1060642:                             r1 = 'android';
 1060643:                             r4 = 'PLATFORM';
 1060644:                             if(!(r5 !== r4)) { _fun28266_ip = 423; continue _fun28266 }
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
 1060659:                             r4 = r4 + r8;
 1060660:                             r4 = r4 + r5;
 1060661:                             r5 = r2.upsampling;
 1060662:                             r4 = r4 + r8;
 1060663:                             r4 = r4 + r5;
 1060664:                             r5 = r2.groupingAbsolute;
~~~

#### Match 3: line 1061104

~~~text
 1061099:                                 return r0;
 1061100:                             };
 1061101:                             r12 = r14.bind(r15)(r12);
 1061102:                             r15 = r12.sequence;
 1061103:                             _closure1_slot5 = r15;
 1061104:                             r12 = ['DATETIME_LOCAL_FORMATTED', 'DATETIME_UTC_FORMATTED', 'DATETIME_UTC_EPOCH'];
 1061105:                             _closure1_slot6 = r12;
 1061106:                             r14 = r15.every;
 1061107:                             r12 = function(a0) { // Environment: r7
 1061108:                                 r3 = _closure1_slot6;
 1061109:                                 r2 = r3.includes;
 1061110:                                 r1 = a0;
 1061111:                                 r1 = r2.bind(r3)(r1);
 1061112:                                 r0 = !r1;
 1061113:                                 return r0;
 1061114:                             };
 1061115:                             r12 = r14.bind(r15)(r12);
 1061116:                             _closure1_slot7 = r12;
 1061117:                             r12 = _closure0_slot18;
 1061118:                             r12 = r12.getUniqueDeviceId;
 1061119:                             r12 = r12.bind(r9)(r13);
 1061120:                             _closure1_slot8 = r12;
 1061121:                             r8 = _closure0_slot5;
 1061122:                             r12 = r8.activateKeepAwakeAsync;
 1061123:                             r8 = 'export';
 1061124:                             r8 = r12.bind(r9)(r8);
 1061125:                             r8 = true;
 1061126:                             r8 = r10.bind(r9)(r8);
 1061127:                             r8 = new Array(0);
 1061128:                             _closure1_slot9 = r8;
 1061129:                             r8 = new Array(0);
 1061130:                             _closure1_slot10 = r8;
 1061131:                             r8 = global;
 1061132:                             r9 = r8.Promise;
~~~

#### Match 4: line 1067544

~~~text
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
~~~

#### Match 5: line 1067545

~~~text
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
~~~

#### Match 6: line 1067548

~~~text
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
~~~

### Anchor: Tags.csv
Occurrences: 3

First source locations: 685355, 1066412, 1165433

#### Match 1: line 685355

~~~text
  685350:                             r11 = r7.fs;
  685351:                             r10 = r11.writeFile;
  685352:                             r7 = global;
  685353:                             r7 = r7.HermesInternal;
  685354:                             r9 = r7.concat;
  685355:                             r8 = '/Tags.csv';
  685356:                             r7 = '';
  685357:                             r9 = r9.bind(r7)(r13, r8);
  685358:                             r8 = r12.join;
  685359:                             r7 = '\n';
  685360:                             r8 = r8.bind(r12)(r7);
  685361:                             r7 = 'tag\n';
  685362:                             r8 = r7 + r8;
  685363:                             r7 = 'utf8';
  685364:                             r7 = r10.bind(r11)(r9, r8, r7);
  685365:                             _closure1_slot4 = r5;
  685366:                             r2 = r5;
  685367:                             _closure1_slot3 = r5;
  685368: case 283: // try_end2
  685369:                             r5 = {'value': null, 'done': false};
  685370:                             r5[0] = r7;
  685371:                             return r5;
  685372: case 295: // try_start_3
  685373:                             r2 = r6;
  685374:                             _closure1_slot3 = r6;
  685375: case 302: // try_end3
  685376:                             r5 = {'value': null, 'done': true};
  685377:                             r5[0] = r0;
  685378:                             return r5;
  685379: case 314: // try_start_4
  685380:                             r2 = r6;
  685381:                             _closure1_slot3 = r6;
  685382:                             throw r0;
  685383: case 323: // try_end4 // catch_target0 // catch_target1 // catch_target2 // catch_target3 // catch_target4
~~~

#### Match 2: line 1066412

~~~text
 1066407:                             r3 = a0;
 1066408:                             r2 = 'Manifest.csv';
 1066409:                             r0 = r3 !== r2;
 1066410:                             if(!r0) { _fun28294_ip = 22; continue _fun28294 }
 1066411: case 14:
 1066412:                             r2 = 'Tags.csv';
 1066413:                             r0 = r3 !== r2;
 1066414: case 22:
 1066415:                             if(!r0) { _fun28294_ip = 33; continue _fun28294 }
 1066416: case 25:
 1066417:                             r2 = 'SensorZoo.json';
 1066418:                             r0 = r3 !== r2;
 1066419: case 33:
 1066420:                             return r0;
 1066421:                         }
 1066422:                     };
 1066423:                     r3 = r5.bind(r7)(r4);
 1066424: case 71:
 1066425:                     if(r3) { _fun18372_ip = 78; continue _fun18372 }
 1066426: case 74:
 1066427:                     r3 = new Array(0);
 1066428: case 78:
 1066429:                     r9 = _closure0_slot9;
 1066430:                     r5 = r9.useState;
 1066431:                     r4 = global;
 1066432:                     r4 = r4.Set;
 1066433:                     r8 = Object.create(r4.prototype);
 1066434:                     r24 = r8;
 1066435:                     r4 = new r25[r4](r24);
 1066436:                     r4 = r4 instanceof Object ? r4 : r8;
 1066437:                     r5 = r5.bind(r9)(r4);
 1066438:                     r8 = r5;
 1066439:                     r4 = r8[Symbol.iterator];
 1066440:                     r8 = r4().next;
~~~

#### Match 3: line 1165433

~~~text
 1165428: case 549:
 1165429:                 return r3;
 1165430:             }
 1165431:         };
 1165432:         r3['buildRecordingMeta'] = r1;
 1165433:         r1 = ['metadata.csv', 'tags.csv', 'manifest.csv'];
 1165434:         var _closure0_slot0 = r1;
 1165435:         r0 = undefined;
 1165436:         return r0;
 1165437:     };
 1165438:     r3 = r8.bind(r2)(r3, r7, r6);
 1165439:     r8 = r0.__d;
 1165440:     r7 = 2502;
 1165441:     r6 = [53];
 1165442:     r3 = function(a0, a1, a2, a3, a4, a5, a6) {
 1165443:         _fun2509: for(var _fun2509_ip = 0; ; ) switch(_fun2509_ip) {
 1165444: case 0:
 1165445:             r5 = a5;
 1165446:             r2 = function(a0) { // Original name: subscribe, environment: r3
 1165447:                 r3 = a0;
 1165448:                 var _closure1_slot0 = r3;
 1165449:                 r2 = _closure0_slot2;
 1165450:                 r1 = r2.add;
 1165451:                 r1 = r1.bind(r2)(r3);
 1165452:                 r0 = function() { // Environment: r0
 1165453:                     r2 = _closure0_slot2;
 1165454:                     r1 = r2.delete;
 1165455:                     r0 = _closure1_slot0;
 1165456:                     r0 = r1.bind(r2)(r0);
 1165457:                     return r0;
 1165458:                 };
 1165459:                 return r0;
 1165460:             };
 1165461:             var _closure0_slot3 = r2;
~~~

### Anchor: writeTagsCsv
Occurrences: 6

First source locations: 685234, 685240, 685248, 685416, 1062176, 1164536

#### Match 1: line 685234

~~~text
  685229: case 72:
  685230:                     return r1;
  685231:                 }
  685232:             };
  685233:             r6['checkReserved'] = r17;
  685234:             r17 = async function(a0, a1) { // Original name: writeTagsCsv, environment: r4
  685235:                 r0 = undefined;
  685236:                 r1 = undefined;
  685237:                 r1 = arguments;
  685238:                 r4 = r1;
  685239:                 r3 = makeAsyncIterator;
  685240:                 r2 = function* (a0, a1) { // Original name: ?anon_2_writeTagsCsv, environment: r1
  685241:                     r2 = a0;
  685242:                     var _closure1_slot0 = r2;
  685243:                     r2 = a1;
  685244:                     var _closure1_slot1 = r2;
  685245:                     r0 = 0;
  685246:                     var _closure1_slot4 = r0;
  685247:                     var _closure1_slot3 = r0;
  685248:                     r1 = function* (a0, a1) { // Original name: ?anon_2_writeTagsCsv, environment: r1
  685249:                         _fun32878: for(var _fun32878_ip = 0; ; ) switch(_fun32878_ip) {
  685250: case 0:
  685251:                             r0 = _closure1_slot3;
  685252:                             r2 = r0;
  685253:                             r4 = 2;
  685254:                             if(!(r0 !== r4)) { _fun32878_ip = 367; continue _fun32878 }
  685255: case 20:
  685256:                             r0 = a1;
  685257:                             r3 = a0;
  685258:                             r5 = r2;
  685259:                             r6 = 3;
  685260:                             if(!(r5 !== r6)) { _fun32878_ip = 334; continue _fun32878 }
  685261: case 39: // try_start_0
  685262:                             r2 = r4;
~~~

#### Match 2: line 685240

~~~text
  685235:                 r0 = undefined;
  685236:                 r1 = undefined;
  685237:                 r1 = arguments;
  685238:                 r4 = r1;
  685239:                 r3 = makeAsyncIterator;
  685240:                 r2 = function* (a0, a1) { // Original name: ?anon_2_writeTagsCsv, environment: r1
  685241:                     r2 = a0;
  685242:                     var _closure1_slot0 = r2;
  685243:                     r2 = a1;
  685244:                     var _closure1_slot1 = r2;
  685245:                     r0 = 0;
  685246:                     var _closure1_slot4 = r0;
  685247:                     var _closure1_slot3 = r0;
  685248:                     r1 = function* (a0, a1) { // Original name: ?anon_2_writeTagsCsv, environment: r1
  685249:                         _fun32878: for(var _fun32878_ip = 0; ; ) switch(_fun32878_ip) {
  685250: case 0:
  685251:                             r0 = _closure1_slot3;
  685252:                             r2 = r0;
  685253:                             r4 = 2;
  685254:                             if(!(r0 !== r4)) { _fun32878_ip = 367; continue _fun32878 }
  685255: case 20:
  685256:                             r0 = a1;
  685257:                             r3 = a0;
  685258:                             r5 = r2;
  685259:                             r6 = 3;
  685260:                             if(!(r5 !== r6)) { _fun32878_ip = 334; continue _fun32878 }
  685261: case 39: // try_start_0
  685262:                             r2 = r4;
  685263:                             _closure1_slot3 = r4;
  685264:                             r5 = _closure1_slot4;
  685265:                             r8 = 0;
  685266:                             if(!(r8 !== r5)) { _fun32878_ip = 95; continue _fun32878 }
  685267: case 56:
  685268:                             r5 = 1;
~~~

#### Match 3: line 685248

~~~text
  685243:                     r2 = a1;
  685244:                     var _closure1_slot1 = r2;
  685245:                     r0 = 0;
  685246:                     var _closure1_slot4 = r0;
  685247:                     var _closure1_slot3 = r0;
  685248:                     r1 = function* (a0, a1) { // Original name: ?anon_2_writeTagsCsv, environment: r1
  685249:                         _fun32878: for(var _fun32878_ip = 0; ; ) switch(_fun32878_ip) {
  685250: case 0:
  685251:                             r0 = _closure1_slot3;
  685252:                             r2 = r0;
  685253:                             r4 = 2;
  685254:                             if(!(r0 !== r4)) { _fun32878_ip = 367; continue _fun32878 }
  685255: case 20:
  685256:                             r0 = a1;
  685257:                             r3 = a0;
  685258:                             r5 = r2;
  685259:                             r6 = 3;
  685260:                             if(!(r5 !== r6)) { _fun32878_ip = 334; continue _fun32878 }
  685261: case 39: // try_start_0
  685262:                             r2 = r4;
  685263:                             _closure1_slot3 = r4;
  685264:                             r5 = _closure1_slot4;
  685265:                             r8 = 0;
  685266:                             if(!(r8 !== r5)) { _fun32878_ip = 95; continue _fun32878 }
  685267: case 56:
  685268:                             r5 = 1;
  685269:                             if(!(r3 !== r5)) { _fun32878_ip = 86; continue _fun32878 }
  685270: case 63:
  685271:                             if(!(r3 === r4)) { _fun32878_ip = 173; continue _fun32878 }
  685272: case 67:
  685273:                             r2 = r6;
  685274:                             _closure1_slot3 = r6;
  685275: case 74: // try_end0
  685276:                             r5 = {'value': null, 'done': true};
~~~

#### Match 4: line 685416

~~~text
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
  685427:             r15 = 'titleTextStyle';
  685428:             r15 = r17.bind(r18)(r6, r15, r16);
  685429:             r6['BetaBadge'] = r14;
  685430:             r14 = function() { // Original name: OffBadge, environment: r4
  685431:                 r1 = _closure0_slot23;
  685432:                 r3 = r1.jsx;
  685433:                 r2 = _closure0_slot34;
  685434:                 r1 = {'accentColor': null, 'text': 'Off'};
  685435:                 r4 = _closure0_slot10;
  685436:                 r4 = r4.default;
  685437:                 r4 = r4.lightgrey1;
  685438:                 r1[0] = r4;
  685439:                 r0 = undefined;
  685440:                 r1 = r3.bind(r0)(r2, r1);
  685441:                 return r1;
  685442:             };
  685443:             r6['OffBadge'] = r14;
  685444:             r14 = function() { // Original name: OnBadge, environment: r4
~~~

#### Match 5: line 1062176

~~~text
 1062171:                                                             var _closure3_slot3 = r42;
 1062172:                                                             var _closure3_slot4 = r42;
 1062173:                                                             var _closure3_slot5 = r42;
 1062174:                                                             var _closure3_slot6 = r42;
 1062175:                                                             r48 = _closure0_slot21;
 1062176:                                                             r50 = r48.writeTagsCsv;
 1062177:                                                             r49 = _closure1_slot0;
 1062178:                                                             r48 = _closure1_slot3;
 1062179:                                                             r49 = r50.bind(r42)(r49, r48);
 1062180:                                                             _closure2_slot12 = r5;
 1062181:                                                             r2 = r5;
 1062182:                                                             _closure2_slot13 = r5;
 1062183: case 3027: // try_end39
 1062184:                                                             r48 = {'value': null, 'done': false};
 1062185:                                                             r48[0] = r49;
 1062186:                                                             return r48;
 1062187: case 3039: // try_start_40
 1062188:                                                             if(!(r3 !== r5)) { _fun39997_ip = 3093; continue _fun39997 }
 1062189: case 3043:
 1062190:                                                             if(!(r3 !== r4)) { _fun39997_ip = 3074; continue _fun39997 }
 1062191: case 3047:
 1062192:                                                             r49 = _closure2_slot8;
 1062193:                                                             r48 = _closure0_slot1;
 1062194:                                                             _closure0_slot2 = r48;
 1062195: case 3059:
 1062196:                                                             r2 = r7;
 1062197:                                                             _closure2_slot13 = r7;
 1062198: case 3066: // try_end40
 1062199:                                                             r48 = {'value': undefined, 'done': true};
 1062200:                                                             return r48;
 1062201: case 3074: // try_start_41
 1062202:                                                             r2 = r7;
 1062203:                                                             _closure2_slot13 = r7;
 1062204: case 3081: // try_end41
~~~

#### Match 6: line 1164536

~~~text
 1164531:                                             _closure0_slot2 = r6;
 1164532:                                             throw r0;
 1164533: case 320:
 1164534:                                             var _closure0_slot0 = r5;
 1164535:                                             r7 = _env_r7_slot6;
 1164536:                                             r9 = r7.writeTagsCsv;
 1164537:                                             r8 = _env_r5_slot3;
 1164538:                                             r7 = _env_r5_slot4;
 1164539:                                             r5 = undefined;
 1164540:                                             r7 = r9.bind(r5)(r8, r7);
 1164541:                                             r5 = 1;
 1164542:                                             _closure0_slot1 = r5;
 1164543:                                             r2 = r5;
 1164544:                                             _closure0_slot2 = r5;
 1164545: case 371: // try_end6
 1164546:                                             r5 = {'value': null, 'done': false};
 1164547:                                             r5[0] = r7;
 1164548:                                             return r5;
 1164549: case 383: // catch_target0 // catch_target1 // catch_target2 // catch_target3 // catch_target4 // catch_target5 // catch_target6
 1164550:                                             CatchBlockStart(arg_register=5);
 1164551:                                             r2 = r6;
 1164552:                                             _closure0_slot2 = r6;
 1164553:                                             throw r5;
 1164554: case 394:
 1164555:                                             r5 = 1;
 1164556:                                             if(!(r3 !== r5)) { _fun39596_ip = 425; continue _fun39596 }
 1164557: case 401:
 1164558:                                             if(!(r3 !== r4)) { _fun39596_ip = 413; continue _fun39596 }
 1164559: case 405:
 1164560:                                             r3 = {'value': undefined, 'done': true};
 1164561:                                             return r3;
 1164562: case 413:
 1164563:                                             r3 = {'value': null, 'done': true};
 1164564:                                             r3[0] = r0;
~~~

### Anchor: sqlite
Occurrences: 91

First source locations: 565306, 565410, 565421, 565474, 565589, 565691, 565702, 565755, 565872, 565976, 565987, 566040, 566155, 566259, 566270, 566323, 566438, 566542, 566553, 566606, 566721, 566823, 566834, 566887, 567004, 567106, 567117, 567170, 567287, 567389

#### Match 1: line 565306

~~~text
  565301:         r2[4] = r1;
  565302:         r1 = {'noInternet': 'You are not connected to the internet.', 'genericError': 'There was an error. Please try again later.', 'uploadError': 'There was an error during upload: %{error}'};
  565303:         r2[5] = r1;
  565304:         r1 = {'storiesTab': 'Stories', 'recordingsTab': 'Recordings', 'create': 'Create', 'upload': 'Upload', 'connectToInternet': 'Connect to the Internet', 'noConnectionSubtitle': 'Unable to load stories and recordings without a connection.', 'whatAreStories': 'What are Stories?', 'whatBullet1': 'Dashboard visualisations of recordings', 'whatBullet2': 'Hosted on the web for easy sharing', 'whatBullet3': 'Data processing with minimal coding', 'tellStoriesWithData': 'Tell Stories with Data', 'tellStoriesSubtitle': 'Create data-driven stories with your recordings and share them on the web.', 'foundStories': 'Found %{count} %{noun} you own. Create more from scratch, duplicate an existing Story or start from a template.', 'storyNounSingular': 'Story', 'storyNounPlural': 'Stories', 'learnTo': 'Learn to:', 'uploadRecordings': 'Upload Recordings', 'uploadRecordingsSubtitle': 'Upload recordings to Sensor Logger Cloud to be used in Stories.', 'uploaded': 'Uploaded %{date}', 'recorded': 'Recorded %{date}'};
  565305:         r2[6] = r1;
  565306:         r1 = {'templateTitle': 'Start from a Template', 'templateSubtitle': 'Start with a pre-made template and customize it to fit the story you want to tell with your data.', 'templateAction': 'View Gallery', 'scratchTitle': 'Start from Scratch', 'scratchSubtitle': "I know what I am doing and I'm familiar with the basics of SQLite.", 'scratchAction': 'Create', 'duplicateTitle': 'Duplicate an Existing Story', 'duplicateSubtitle': 'I want to build on top of an existing Story and make it my own.', 'duplicateAction': 'Make a Copy', 'footnote': 'Anyone with the link can view and make copies of your story. Do not put sensitive information.'};
  565307:         r2[7] = r1;
  565308:         r1 = {'instruction': 'Start from a template and create your own data story.', 'footnote': 'You can also create Stories based on Stories others have made.', 'previewWithRealData': 'Preview with Real Data', 'whatIsItAbout': 'What is It About?', 'whatSensors': 'What Sensors are Used?', 'whatWillILearn': 'What Will I Learn?', 'category': 'Category', 'previewFootnote': 'You can also preview this template using your own recordings. Just visit the link and swap out the data in the Sources.', 'useTemplate': 'Use Template', 'copiedToClipboard': 'Copied to Clipboard', 'visitLink': 'Visit %{link} in any web browser, preferably on a larger screen or computer.'};
  565309:         r2[8] = r1;
  565310:         r1 = {'steps': 'Steps', 'creatingStory': 'Creating Story...', 'uploading': 'Uploading %{progress}%', 'uploadAndContinue': 'Upload Recording & Continue', 'openAndDone': 'Open Story & Done', 'whatIsStory': 'What is a Story?', 'whatIsStoryDescription': 'Story is a dashboard tool. It is designed to let you build custom visualisations using recordings made with Sensor Logger.', 'howDoesItWork': 'How Does it Work?', 'howDoesItWorkDescription': 'Upload this recording to Sensor Logger Cloud. Once uploaded, you will have a link to view and build the Story on the web. Only you will have access to any uploaded recording and created Story, unless you share the link with others.', 'viewExamples': 'View Examples', 'viewExamplesDescription': 'Tap to view a gallery of example Stories for inspiration.', 'freeFootnote': 'Story is free to use. Every user gets a small amount of free Sensor Logger Cloud storage. If you wish to upload more, consider upgrading to one of the paid tiers.', 'whatsNext': "What's Next?", 'whatsNextDescription': 'A new Story has been created with this recording attached. Visit this link on any browser to continue. You can edit and build your Story there.', 'viewStory': 'View Story', 'storiesTabFootnote': 'You can always find this link, and all other Stories you own, under the Stories tab in the app.'};
  565311:         r2[9] = r1;
  565312:         r1 = {'intro': 'Create dashboard-style notebooks using your Sensor Logger recordings to tell data-driven stories, hosted on the web for easy sharing.', 'sectionWhatIsStory': 'What is a Story?', 'sectionDuplicate': 'Duplicate a Story', 'sectionFromTemplate': 'From Template', 'sectionOverview': 'Overview', 'sectionGoodToKnow': 'Good to Know', 'selectedTemplate': 'Selected Template', 'duplicateDescription': "Make a copy of an existing story to use as a template for a new one. You can find the 10-digit code at the lower right corner of the Story's page on the web.", 'enterCode': 'Enter Code', 'checkCode': 'Check Code', 'invalidCode': 'Invalid Code', 'invalidCodeMessage': 'The code must be 10 characters long.', 'duplicatingStory': 'Duplicating Story', 'copySuffix': ' (Copy)', 'titleLabel': 'Title', 'titlePlaceholder': 'My Story', 'titleDescription': 'Give your story a title. You can change this later.', 'descriptionLabel': 'Description', 'descriptionPlaceholder': 'My story description', 'descriptionDescription': 'Describe what your story is about. You can change this later.', 'emojiLabel': 'Emoji', 'emojiDescription': 'Choose an emoji to represent your story. You can change this later.', 'changeEmoji': 'Change Emoji', 'createdFromTemplate': ' Created from template.', 'discardTitle': 'Discard Story?', 'discardMessage': 'You have not finished creating your story. Are you sure you want to discard it?', 'titleRequired': 'Title is required', 'titleRequiredMessage': 'Please enter a title for your story.', 'descriptionRequired': 'Description is required', 'descriptionRequiredMessage': 'Please enter a description for your story.', 'createButton': 'Create Story', 'tipManaged': 'Stories are created and managed in the Sensor Logger app, but viewed and edited on the web.', 'tipDesktop': 'While Stories are mobile-compatible, it is designed to be interacted with on a computer.', 'tipLink': "Anyone with the Story's link can view it, so be careful with sensitive data.", 'tipLock': 'To prevent unwanted edits, you can lock your Story in the Sensor Logger app.', 'tipTemplate': 'Consider creating a Story based on a template to get started.'};
  565313:         r2[10] = r1;
  565314:         r1 = {'instruction': 'Tap to upload a recording to the cloud. Once uploaded, they can be used for Stories and shared with others.', 'whatIsBackedUp': 'What is Backed Up?', 'backedUpYesSensor': '✓ Sensor readings & metadata', 'backedUpYesTags': '✓ Tags and Study questionnaire answers', 'backedUpNoMedia': '✘ Audio, images and videos', 'noRecordings': 'No recordings to upload. Recordings will appear here once you have made some.', 'keepOpen': 'Keep Sensor Logger open while uploading to ensure the process completes.', 'tooManyConcurrent': 'Too Many Concurrent Uploads', 'tooManyConcurrentMessage': 'Please wait for the current uploads to complete.', 'uploadError': 'This recording could not be uploaded.', 'note': 'Note: %{warning}'};
  565315:         r2[11] = r1;
  565316:         r1 = {'intro': 'These icons are designed with acceleration data measured on roller coasters using this app. Choose your favourite as you explore the thrills across Europe as seen through sensors.', 'useThisIcon': 'Use This Icon', 'customIcons': 'Custom Icons', 'customIconsMessage': 'Subscribe to any paid tiers to unlock custom icons.'};
  565317:         r2[12] = r1;
  565318:         r1 = {'deleteStory': 'Delete Story', 'deleteStoryMessage': 'Are you sure you want to delete this Story?', 'submitAsTemplate': 'Submit as Template', 'submitAsTemplateMessage': 'If you think other users may benefit from this Story, you can submit it as a template for others to browse, use and build upon. Your submission will be reviewed.', 'submit': 'Submit', 'tabAccess': 'Access', 'tabMetadata': 'Metadata', 'storyNotFound': 'Story not found', 'untitledStory': 'Untitled Story', 'storyAccessId': 'Story Access ID', 'delete': 'Delete', 'refresh': 'Refresh', 'duplicate': 'Duplicate', 'lock': 'Lock', 'unlock': 'Unlock', 'metaTitle': 'Title', 'metaTitleInfo': 'The title of the Story.', 'metaDescription': 'Description', 'metaDescriptionInfo': 'A brief description of the Story.', 'metaLockedState': 'Locked State', 'metaLocked': 'Locked, meaning it cannot be edited in the browser.', 'metaUnlocked': 'Unlocked, meaning it can be edited in the browser, by anyone with the link', 'metaLockedInfo': 'Locking a Story prevents it from being edited in the browser. It can still be viewed by anyone with the link.', 'metaCreatedOn': 'Created On', 'metaCreatedOnInfo': 'The date and time the Story was created.', 'metaUpdatedOn': 'Updated On', 'metaUpdatedOnInfo': 'The last time the Story was updated.', 'metaPublishedVersion': 'Published Version', 'metaPublishedVersionInfo': 'The currently published version of the Story. You can roll forward and backward to different versions in the Versions menu.', 'metaFootnote': 'Edit these details by visiting the Story via the link on any web browser.', 'submitAsTemplateButton': 'Submit as Template', 'viewWithLink': 'View with Link', 'openLinkInstruction': 'Open the link %{link} in any web browser.', 'viewWithQR': 'View with QR Code', 'scanQRInstruction': 'Scan or save and share the QR code to view the Story on any device.', 'regenerateWarning': 'Anyone with the link can view, share and make copies of your Story. To invalidate previous codes and links, generate a new link.', 'generateNewLink': 'Generate New Link'};
  565319:         r2[13] = r1;
  565320:         r1 = {'backup': 'Backup', 'noRecordings': 'No Recordings', 'createRecordings': 'Create recordings using the logger.', 'noMatchingTags': 'No recordings match the selected tags.', 'confirmDeletion': 'Confirm Deletion', 'deleteConfirmation': 'Are you sure you want to delete %{count} recordings?', 'selected': 'selected', 'showingCount': 'Showing %{filtered} of %{total} Recording%{plural}', 'clearExportCache': 'Clear Export Cache', 'nothingToClear': 'Nothing To Clear', 'noCachedExports': 'No cached exports to delete as no recordings have been exported.', 'cacheCleared': 'Cache Cleared', 'cacheDeletedMessage': 'Deleted %{count} cached export files, freeing up %{size} MB of space.', 'untitledRecording': 'Untitled Recording', 'showAll': 'Show All', 'sortOptions': null};
  565321:         r3 = {'newest': 'Newest', 'oldest': 'Oldest', 'longestDuration': 'Longest Duration', 'shortestDuration': 'Shortest Duration', 'nameAZ': 'Name (A-Z)', 'nameZA': 'Name (Z-A)'};
  565322:         r1[15] = r3;
  565323:         r2[14] = r1;
  565324:         r1 = {'sectionCustomise': 'Customise', 'sectionUpgrades': 'Upgrades', 'sectionResources': 'Resources', 'sectionReferences': 'References', 'sectionSupport': 'Support', 'sectionInfo': 'Info', 'theme': 'Theme', 'colours': 'Colours', 'subscribe': 'Subscribe', 'subscribeSubtext': 'Additional paid features', 'cloud': 'Sensor Logger Cloud', 'cloudSubtext': 'For Studies, Stories & Backup', 'appIcon': 'App Icon', 'appIconSubtext': 'Change the Icon', 'language': 'Language', 'languageSubtext': 'Change the Language', 'helpMe': 'Help Me!', 'helpSubtext': 'Useful documentation', 'feedback': 'Feedback', 'feedbackSubtext': 'Help improve Sensor Logger', 'resources': 'Resources', 'resourcesSubtext': 'Tutorials & sample code', 'whatsNew': "What's New", 'whatsNewSubtext': 'Release notes', 'healthCheck': 'Health Check', 'healthCheckSubtext': 'Diagnose Recording Issues', 'privacy': 'Privacy', 'privacySubtext': 'tldr: Your data stays private', 'terms': 'Terms of Service', 'termsSubtext': 'tldr: The fine print', 'aboutItem': 'About', 'aboutSubtext': 'Sensor Logger website', 'loggerLabsSubtext': 'Explore other loggers', 'unitReference': 'Unit Reference', 'unitSubtext': 'Guide to units', 'coordinateReference': 'Coordinate Reference', 'coordinateSubtext': 'Guide to axis definitions', 'samplingReference': 'Sampling Reference', 'samplingSubtext': 'Guide to sampling rates', 'deepLinksReference': 'Deep Link Reference', 'deepLinksSubtextIos': 'Automate with iOS Shortcuts', 'deepLinksSubtextAndroid': 'For easy automation', 'skills': 'AI & MCP', 'skillsSubtext': 'Skills, plugins & connectors', 'sandboxSubtext': 'Mini games and experiments', 'zooSubtext': 'Open source algorithms', 'citations': 'Citations', 'citationsSubtext': 'Cite Sensor Logger in your work', 'emailSupport': 'Email Support', 'emailSubtext': 'For Pro & Ultimate users', 'versionBuild': 'Version %{version} Build %{build}', 'update': 'Update', 'moreInspiration': 'More Inspiration', 'physicist': 'Physicist', 'reservedColours': 'Reserved Colours', 'reservedColoursMessage': 'This colour is reserved for subscribers. Subscribe to Sensor Logger to unlock this colour.'};
  565325:         r2[15] = r1;
  565326:         r1 = {'waitingForData': 'Waiting for Data', 'waitingForDataSubtitle': 'Waiting for values to be reported by the sensors.', 'noPlottableData': 'No Plottable Data', 'noPlottableDataSubtitle': 'This Bluetooth data does not contain any plottable fields.', 'selectData': 'Select Data', 'samples': 'Samples', 'connectingDevice': 'Connecting to device for additional data.', 'totalAccelerationWarning': 'Sensor Logger is showing total acceleration (including gravity) as your device lacks the sensors to record acceleration without gravity.', 'compassCalibrationWarning': "Both 'Compass Calibration' and 'Motion Calibration & Distance' need to be enabled in Settings > Privacy & Security > Location Services > System Services, else data will be reported as 0 or files will be empty.", 'latestReadings': 'Latest Readings', 'waitingForSensor': 'Waiting to receive data from sensor...', 'liveReadings': 'Live readings from this sensor are shown below.', 'decodedData': 'Decoded Data', 'waitingForAdditional': 'Waiting for additional data from sensor...', 'decodedInfo': 'Decoded the following information. Tap to copy.', 'deviceInformation': 'Device Information', 'deviceInformationDescription': 'Read from the connected device on connection.', 'sensorInformation': 'Sensor Information', 'sensorInfoDescription': 'The device manufacturer has provided the following information about this sensor. Tap to copy.', 'bluetoothResources': 'Bluetooth Resources', 'analysisResources': 'Analysis Resources', 'cameraPermission': "Waiting for Camera. Check Sensor Logger's camera permissions in the Settings app if this persists.", 'instantaneous': 'Instantaneous', 'rollingAverage': 'Rolling Average', 'description': 'Description', 'importantNotes': 'Important Notes', 'watchConnectionReliability': 'How to improve watch connection reliability?', 'sampling': 'Sampling', 'settingShortcuts': 'Setting Shortcuts', 'units': 'Units', 'viewUnitReference': 'View Unit Reference', 'viewCoordinateReference': 'View Coordinate Reference', 'standardisationEnabled': 'Units and coordinates standardisation is on. Tap to learn.'};
  565327:         r2[16] = r1;
  565328:         r1 = {'annotationHint': 'To add annotations during a recording session, tap the pencil icon on the Logger screen. Press and hold to control the duration.', 'loadingData': 'Loading %{progress}%', 'samplingThinned': 'Showing all data. Sampling at 1:%{stride}.', 'samplingCutOff': 'Showing first %{percent}% of data.', 'samplingCutOffThinned': 'Showing first %{percent}% of data. Sampling at 1:%{stride}.', 'samplingInfoTitle': 'Sampled data', 'samplingInfo': 'To keep plotting fast, the plot shows 1 in every %{stride} samples. Export the recording to get every sample.', 'samplingLoadAll': 'Tap to load all.', 'samplingMetricsFootnote': 'These metrics are calculated from the samples shown.', 'exportPlot': 'Export Plot', 'secondsElapsed': 'Seconds Elapsed', 'buildDashboard': 'Build Dashboard', 'stopPlaying': 'Stop Playing', 'startPlaying': 'Start Playing', 'noImages': 'No Images', 'noImagesSubtitle': 'No images were recorded during this session. To capture an image, the camera viewfinder must be visible on the screen and the phone screen must be on.', 'tapToExpand': 'Tap images to expand', 'showingFiles': 'Showing %{count} files', 'imageN': 'Image %{n}', 'noData': 'No Data', 'noMqttData': 'No MQTT messages were recorded during this session, this could be due to no messages sent or a failure to connect to the broker.', 'noSensorData': 'This sensor did not report any data. This could be due to lack of sensor permissions or a low sampling frequency.', 'noSensorDataExtended': 'This sensor did not report any data. This may be due to lack of permissions, low sampling frequency or an unsupported sensor on this device.', 'noAnnotation': 'No Annotation', 'nothingTriggered': 'Nothing Triggered or Logging Disabled', 'nothingTriggeredSubtitle': 'No rules were triggered during this recording session. Rules are evaluated on every new data point, and at least once every minute. You may have also disabled rules logging -- See the advanced settings in Rules Engine.', 'showingUpTo100': 'Showing up to 100 items, please export to see all.', 'copied': 'Copied', 'noPlottableData': 'No Plottable Data', 'noPlottableDataSubtitle': 'This Bluetooth data does not contain any plottable fields.', 'selectData': 'Select Data', 'displayInDegrees': 'Display in Degrees', 'proportionalScale': 'Proportional Scale', 'location': 'Location', 'noLocation': 'No location data was recorded during this session.', 'neverOnRoute': 'Never on the Route', 'neverOnRouteSubtitle': 'No fix in this recording was within the maximum offset of the route.', 'loadingMap': 'Loading map, internet connection required.', 'reverseGeocoding': 'Reverse Geocoding', 'reverseGeocodingNotReady': 'Not ready yet, internet connection required.', 'reverseGeocodingFootnote': 'Reverse geocoding is based on the first coordinates of the recording.', 'noComment': 'No Comment', 'maxRate': 'Max Rate', 'rulesHint': 'Every time a rule is triggered, it is logged here. Rules are evaluated on every new data point, and at least once every minute.', 'bluetoothSensorsFootnote': '%{count} Bluetooth sensors. If a toggled sensor is not appearing here, it might not have advertised during the recording session.', 'mapStandard': 'Standard', 'mapHybrid': 'Hybrid', 'mapSatellite': 'Satellite', 'mapTerrain': 'Terrain', 'mapMuted': 'Muted', 'speed': 'Speed', 'altitude': 'Altitude', 'map': 'Map', 'coords': 'Coords', 'address': 'Address', 'linearReferencing': 'Linear Ref', 'route': 'Route', 'wkbrewEncoding': 'Creating Link', 'wkbrewEncodingNotReady': 'Encoding the track, this can take a moment.', 'wkbrewExplanation': "WKBrew is a free tool for viewing, sharing and converting geometry. The link below encodes this recording's GPS track entirely within the URL, with nothing stored anywhere else. Open it in any browser to view the track or convert it to GeoJSON, WKT and more.", 'wkbrewCopyLink': 'Copy Link', 'wkbrewOpen': 'Open', 'wkbrewSimplified': "To fit within WKBrew's URL length limit, the link encodes a simplified track of %{used} out of %{total} recorded points.", 'wkbrewSampledFootnote': 'The link encodes the sampled track rather than every recorded point.', 'summary': 'Summary', 'variableFormatTitle': 'Variable Format Data', 'variableFormatSubtitle': 'This sensor reports variable fields that cannot be plotted. Please export as JSON to view the data.'};
  565329:         r2[17] = r1;
  565330:         r1 = {'startRecording': 'Start Recording', 'end': 'End', 'endRecording': 'End Recording', 'paused': 'Paused', 'seconds': 'seconds', 'note': 'Note:', 'httpPush': 'HTTP Push', 'httpPushDataDropped': 'HTTP Push: Data Dropped', 'skipWriting': 'Stream Only, No Local Recording', 'mqtt': 'MQTT', 'mqttPush': 'MQTT Push', 'mqttPushDataDropped': 'MQTT Push: Data Dropped', 'pushInterruptionNotificationBody': 'Data is not getting through. Check your connection and server.', 'mqttSubscribe': 'MQTT Subscribe', 'meshtasticPush': 'Meshtastic Push', 'meshtasticPushLastSent': 'Meshtastic Push (Last Sent %{time})', 'coordinatesCloaked': 'Coordinates Cloaked', 'checkpointEnabledHour': 'Checkpoint Enabled Every Hour', 'checkpointEnabledHours': 'Checkpoint Enabled Every %{value} Hours', 'checkpointEnabledSchedule': 'Checkpoint Enabled: %{value}', 'ntpEnabled': 'NTP Enabled', 'locationPrewarming': 'Location Pre-Warming (Waiting)', 'locationPrewarmingAccuracy': 'Location Pre-Warming (±%{accuracy} m)', 'oneRuleEnabled': '1 Rule Enabled', 'nRulesEnabled': '%{count} Rules Enabled', 'endRecordingConfirm': 'Are you sure you want to end this recording session?', 'continueRecording': 'Continue Recording', 'recordingTapToWake': 'Recording (Tap to Wake)', 'endNow': 'End Now', 'renameRecording': 'Rename Recording', 'saveAndExport': 'Save & Export', 'annotations': 'Annotations', 'annotationPanelHint': 'Tap a preset to log a timestamped annotation, or enter a custom one.', 'annotationPanelCustomiseHint': 'Customise presets in settings.', 'custom': 'Custom', 'addCustomAnnotation': 'Add Custom Annotation', 'addAnnotationMessage': 'Record a comment associated with timestamp %{time} and press duration %{duration}ms. Leave empty to only bookmark the timestamp.', 'problematicPermission': 'Problematic Permission', 'locationPermissionMessage': 'Location access should be set to Always for continuous background measurements, or at least While Using the App for foreground recording.', 'sensorPermissionMessage': 'Please enable the permission for this sensor in the Settings app.', 'orientationOffset': 'Orientation Offset', 'orientationOffsetMessage': 'Sets the angle values to zero for calibration or mounting purposes. Takes effect the moment Set Zero is tapped, and lasts until the end of this recording session. Does not affect other sensors or alter previous orientation readings.', 'setZero': 'Set Zero', 'cameraControls': 'Camera Controls', 'cameraControlsLarge': 'Tap anywhere on the preview to focus, Pinch to zoom. Use the exposure slider to adjust brightness.', 'cameraControlsSmall': 'Tap anywhere on the preview to focus, Pinch to zoom. Expand the camera to see exposure controls.', 'tapToExpand': 'Tap to expand & control', 'keepAwakeAlert': 'Keep Awake', 'keepAwakeAlertMessage': 'This sensor may not work reliably when the screen is off. Would you like to keep the screen on during a recording? You can always change this later in the Settings.', 'keepAwakeNo': 'No Thanks', 'keepAwakeYes': 'Keep Screen On & Dim', 'serverError': 'Server Error', 'serverErrorMessage': 'The HTTP Push server responded with an error message: %{message}.', 'serverErrorCode': 'The HTTP Push server responded with code 499 indicating a server side error', 'maxRecordingsReached': 'Maximum Number of Stored Recordings Reached', 'maxRecordingsMessage': 'Sensor Logger can be used for free, for up to 10 locally stored recordings. To continue for free, export and delete some of your existing recordings. Alternatively, consider upgrading to any paid subscription, which unlocks the storing of unlimited recordings amongst other additional features.', 'noSensorsEnabled': 'No Sensors Enabled', 'noSensorsMessage': 'No sensors are toggled for this recording. Switch on the sensors you want to log data from.', 'watchDisconnected': 'Watch Disconnected', 'watchDisconnectedMessage': 'Watch measurements will not be recorded until the companion watch app is opened.', 'batteryLevelLow': 'Battery Level Low', 'batteryLevelMessage': 'The battery level is %{level}%. Sensor Logger may consume high power during recording.', 'lowStorageSpace': 'Low Storage Space', 'lowStorageMessage': 'This device has limited storage space remaining, you may wish to free up space.', 'notConnectedInternet': 'Not Connected To Internet', 'notConnectedMessage': 'This recording will only be saved locally. To contribute to the Study, you should upload it later from the Recordings page.', 'uploadRecording': 'Upload Recording', 'uploadToCloud': 'Upload the recording to Sensor Logger Cloud so the Study investigator can download it later.', 'uploadToBucket': 'Upload the recording to a storage Bucket that the investigator has set up.', 'uploadNow': 'Upload Now', 'uploadAndDelete': 'Upload and Delete', 'uploadAndDeleteMessage': 'This recording will be deleted from your device after it is uploaded successfully.', 'uploadInstructions': 'Upload Instructions', 'uploadInstructionsDefault': 'The Study investigator has not provided any upload instructions. You may contact the Study investigator for more information.', 'unknownDelivery': 'Unknown Delivery Mechanism', 'unknownDeliveryMessage': 'The Study investigator has specified an unknown delivery mechanism. You may contact the Study investigator for more information.', 'mqttError': 'MQTT Error', 'mqttErrorMessage': 'An error occurred while setting up the MQTT client: %{error}', 'installWatchApp': 'Install Watch App', 'installWearOSApp': 'Install WearOS App', 'watchConnected': 'Watch Connected', 'clear': 'Clear', 'scanning': 'Scanning', 'scan': 'Scan', 'potentialConfigIssues': 'Potential Configuration Issues', 'tapToScanDevices': 'Tap to scan for individual devices', 'sensorEnabled': 'enabled', 'sensorDisabled': 'disabled', 'offRoute': 'Off route', 'allBluetoothSensors': 'All Bluetooth Sensors', 'bluetoothUpgradeMessage': 'Upgrade to unlock recording all Bluetooth sensors at once, or scan and enable individual sensors for free.', 'recoveredStudyTitle': 'Recovered Recording', 'recoveredStudyMessage': 'We found a recording from your last Study session.', 'hintBar': null, 'sectionTitles': null};
  565331:         r3 = {'studyActive': 'Study Active', 'studyActiveMessage': 'Participating in "%{studyName}". Settings are prescribed. Tap for more.', 'studySettingsLocked': 'The configuration here is prescribed by the investigator. Leave the Study to change these.', 'exporting': 'Exporting Recording...', 'uploading': 'Uploading Recording: %{progress}%', 'keepAppOpen': 'Keep the app open until the upload is complete.'};
  565332:         r1[93] = r3;
  565333:         r3 = {'inertialSensors': 'Inertial Sensors', 'nonInertialSensors': 'Non-inertial Sensors', 'vision': 'Vision', 'watch': 'Watch', 'otherSensors': 'Other Sensors', 'deviceProperties': 'Device Properties', 'bluetoothBeacons': 'Bluetooth Beacons'};
  565334:         r1[94] = r3;
~~~

#### Match 2: line 565410

~~~text
  565405:         r3 = {'description': 'Advanced settings for the device.'};
  565406:         r1[11] = r3;
  565407:         r3 = {'description': 'Use QR code to share settings.'};
  565408:         r1[12] = r3;
  565409:         r2[20] = r1;
  565410:         r1 = {'csvZip': null, 'json': null, 'combinedCsv': null, 'excelSheets': null, 'kml': null, 'sqlite': null, 'parquet': null};
  565411:         r3 = {'description': 'Export all data to CSV, per sensor, and packages them into a zip file.'};
  565412:         r1[0] = r3;
  565413:         r3 = {'description': 'Packages data into a single json file, excluding audio and images.'};
  565414:         r1[1] = r3;
  565415:         r3 = {'description': 'Resamples, combines and aggregates into a single CSV, aligning all timestamps.'};
  565416:         r1[2] = r3;
  565417:         r3 = {'description': 'Export to .xlsx. Max 10K rows per sensor, organised into worksheets.'};
  565418:         r1[3] = r3;
  565419:         r3 = {'description': 'Export GPS data to a KML file. Only includes location data.'};
  565420:         r1[4] = r3;
  565421:         r3 = {'description': 'Export to a SQLite database, organised into tables by sensor. Includes metadata & tags.'};
  565422:         r1[5] = r3;
  565423:         r3 = {'description': 'Export each sensor to a compressed Parquet file, packaged into a zip file.'};
  565424:         r1[6] = r3;
  565425:         r2[21] = r1;
  565426:         r1 = {'untitled': 'Untitled', 'untitledRecording': 'Untitled Recording', 'renameRecording': 'Rename Recording', 'fileCount': 'Found %{count} files for this recording', 'alerts': null, 'hintBar': null, 'buttons': null, 'actionSheet': null};
  565427:         r3 = {'missingLocationData': null, 'feedback': null, 'failedToExport': null, 'keptAsCsv': null, 'confirmDeletion': null, 'alreadyUploaded': null};
  565428:         r4 = {'title': 'Missing Location Data', 'message': 'One or more recordings do not contain location data, and thus cannot be exported to KML.'};
  565429:         r3[0] = r4;
  565430:         r4 = {'title': 'Feedback', 'message': "Thanks for using Sensor Logger! We'd love to hear any feedback you have.", 'noThanks': 'No Thanks', 'provideFeedback': 'Provide Feedback'};
  565431:         r3[1] = r4;
  565432:         r4 = {'title': 'Failed to export', 'message': 'An error occurred during export.'};
  565433:         r3[2] = r4;
  565434:         r4 = {'title': 'Some files kept as CSV', 'message': 'These files have rows that do not match their header, so they are included as CSV instead of Parquet:\n\n%{files}'};
  565435:         r3[3] = r4;
  565436:         r4 = {'title': 'Confirm Deletion', 'message': 'Are you sure you want to delete %{title}?'};
  565437:         r3[4] = r4;
  565438:         r4 = {'title': 'Already Uploaded', 'message': 'This recording has already been uploaded.'};
~~~

#### Match 3: line 565421

~~~text
  565416:         r1[2] = r3;
  565417:         r3 = {'description': 'Export to .xlsx. Max 10K rows per sensor, organised into worksheets.'};
  565418:         r1[3] = r3;
  565419:         r3 = {'description': 'Export GPS data to a KML file. Only includes location data.'};
  565420:         r1[4] = r3;
  565421:         r3 = {'description': 'Export to a SQLite database, organised into tables by sensor. Includes metadata & tags.'};
  565422:         r1[5] = r3;
  565423:         r3 = {'description': 'Export each sensor to a compressed Parquet file, packaged into a zip file.'};
  565424:         r1[6] = r3;
  565425:         r2[21] = r1;
  565426:         r1 = {'untitled': 'Untitled', 'untitledRecording': 'Untitled Recording', 'renameRecording': 'Rename Recording', 'fileCount': 'Found %{count} files for this recording', 'alerts': null, 'hintBar': null, 'buttons': null, 'actionSheet': null};
  565427:         r3 = {'missingLocationData': null, 'feedback': null, 'failedToExport': null, 'keptAsCsv': null, 'confirmDeletion': null, 'alreadyUploaded': null};
  565428:         r4 = {'title': 'Missing Location Data', 'message': 'One or more recordings do not contain location data, and thus cannot be exported to KML.'};
  565429:         r3[0] = r4;
  565430:         r4 = {'title': 'Feedback', 'message': "Thanks for using Sensor Logger! We'd love to hear any feedback you have.", 'noThanks': 'No Thanks', 'provideFeedback': 'Provide Feedback'};
  565431:         r3[1] = r4;
  565432:         r4 = {'title': 'Failed to export', 'message': 'An error occurred during export.'};
  565433:         r3[2] = r4;
  565434:         r4 = {'title': 'Some files kept as CSV', 'message': 'These files have rows that do not match their header, so they are included as CSV instead of Parquet:\n\n%{files}'};
  565435:         r3[3] = r4;
  565436:         r4 = {'title': 'Confirm Deletion', 'message': 'Are you sure you want to delete %{title}?'};
  565437:         r3[4] = r4;
  565438:         r4 = {'title': 'Already Uploaded', 'message': 'This recording has already been uploaded.'};
  565439:         r3[5] = r4;
  565440:         r1[4] = r3;
  565441:         r3 = {'partOfStudy': 'Part of a Study', 'uploadingRecording': 'Uploading Recording: %{progress}%', 'keepAppOpen': 'Keep the app open until the upload is complete.', 'uploadToCloud': 'Please upload this recording to Sensor Logger Cloud. Tap for more.', 'studyNoLongerExists': 'You made this recording for a Study that no longer exists.'};
  565442:         r1[5] = r3;
  565443:         r3 = {'rename': 'Rename', 'upload': 'Upload', 'analysisResources': 'Analysis Resources'};
  565444:         r1[6] = r3;
  565445:         r3 = {'freeTutorials': 'Free Tutorials & Sample Code', 'unitsDocumentation': 'Units & Documentation', 'buildDashboards': 'Build Dashboards'};
  565446:         r1[7] = r3;
  565447:         r2[22] = r1;
  565448:         r1 = {'investigator': null, 'participant': null, 'studyActiveAlert': null, 'tip': 'Join a Study by scanning a QR code provided by the Study investigator.'};
  565449:         r3 = {'title': 'I am an Investigator', 'subtitle': 'I would like to create a new Study so others can record and share their data with me.', 'callToAction': 'Create a Study'};
~~~

#### Match 4: line 565474

~~~text
  565469:         r3 = {'deleteStudyTitle': 'Delete Study', 'deleteStudyMessage': 'Are you sure you want to delete this Study? This action cannot be undone and all data collected will be deleted.', 'studyActive': 'Study Active', 'activeStudyDuplicateMessage': 'You currently have an active Study. You must first deactivate it before duplicating a Study.', 'activeStudyEditMessage': 'You currently have an active Study. You must first deactivate it before editing a Study.', 'studyEnded': 'Study Ended', 'studyEndedEditMessage': 'This Study has ended and can no longer be edited. You can reactivate it to make changes.', 'studyTooOld': 'Study Too Old', 'studyTooOldMessage': "This Study has been inactive for more than 90 days. In accordance with Sensor Logger's data privacy and retention policy, data associated with this Study has already been purged. You will need to create a new Study.", 'subscriptionRequired': 'Subscription Required', 'reactivateSubscriptionMessage': "You need to be subscribed to any one of the paid tiers to reactivate a Study. Otherwise, you can duplicate this Study under 'Manage'.", 'joinedStudy': 'Joined Study'};
  565470:         r1[1] = r3;
  565471:         r3 = {'studyEnded': 'Study Ended', 'studyEndedMessage1': 'Participants can no longer join or contribute. This Study and uploaded recordings will be deleted 90 days after it ended.', 'studyEndedMessage2': 'Contact the investigator or leave the Study.', 'studyEndedMessage3': 'Contact the investigator for more information.', 'studyEndedMessage4': 'It cannot be joined. Contact the Study investigator.', 'studyEndedMessage5': 'Participants can no longer contribute. You may extend the Study duration or delete the Study.', 'viewingAsInvestigator': 'Viewing as Investigator', 'viewingAsInvestigatorMessage': 'You can view the Study as a participant from the Studies screen.', 'viewingAsParticipant': 'Viewing as Participant', 'viewingAsParticipantMessage': 'You own this Study. View it as an investigator from the Studies screen.'};
  565472:         r1[105] = r3;
  565473:         r2[27] = r1;
  565474:         r1 = {'fileFormat': 'File Format', 'namingPattern': 'Naming Pattern', 'resample': 'Resample', 'downsample': 'Downsample', 'upsample': 'Upsample', 'precision': 'Precision', 'compression': 'Compression', 'namingPatternReset': 'Naming Pattern Reset', 'namingPatternResetMessage': 'Because you have selected a file format that does not perform any aggregation, the naming pattern has been reset to the default.', 'advancedExportFormats': 'Advanced Export Formats', 'advancedExportFormatsMessage': 'Exporting Combined CSV, Excel, KML, SQLite or Parquet is only available to paying subscribers.', 'incompatibleNamingPattern': 'Incompatible Naming Pattern', 'incompatibleNamingPatternMessage': 'Because you have selected a file format that does not perform any aggregation, you cannot select a naming pattern that includes aggregators.', 'customFileNames': 'Custom File Names', 'customFileNamesMessage': 'Custom file name is only available to paying subscribers.', 'help': 'Help', 'footerNote': 'Local times are determined at the time of export, not at the time of recording. Exports are cached. Reduce the storage usage by periodically using the "Clear Export Cache" button on the Recordings screen, without any risk of data loss.', 'exportRecording': 'Export Recording', 'exportRecordings': 'Export %{count} Recordings', 'fileServerTip': 'Large Export? Try Local File Server.', 'tokens': null};
  565475:         r3 = {'name': 'Name', 'local': 'Local', 'utc': 'UTC', 'device': 'Device', 'platform': 'Platform', 'epoch': 'Epoch', 'aggregators': 'Aggregators'};
  565476:         r1[20] = r3;
  565477:         r2[28] = r1;
  565478:         r1 = {'bulkModeInstruction': 'Adding tags to %{count} recordings. Create new tags or tap to assign/unassign tags across all selected recordings.', 'singleModeInstruction': 'Add tags to recordings to help you better organise and filter them. Create new tags, tap to assign and unassign tags.', 'enterNewTag': 'Enter a New Tag', 'addTag': 'Add Tag', 'tagTooLong': 'Tag Too Long', 'tagTooLongMessage': 'Tags must be less than 20 characters long.', 'invalidTag': 'Invalid Tag', 'invalidTagMessage': 'This tag is reserved for internal use. Please choose another tag.', 'deleteTag': 'Delete Tag?', 'deleteTagMessage': 'This tag is not associated with any other recordings. Would you like to delete it?', 'keepTag': 'Keep Tag', 'deleteTagButton': 'Delete Tag', 'noTags': 'No Tags', 'noTagsSubtitle': 'Add a tag to a recording to help you better organise and filter them.', 'bulkModeTip': 'Tags with a checkmark are applied to all selected recordings. Tags with a dashed border are partially applied. Tap any tag to toggle across all selected recordings.', 'singleModeTip': 'Once a tag has been disassociated from all recordings, it will be deleted.'};
  565479:         r2[29] = r1;
  565480:         r1 = {'asParticipant': 'As Participant', 'asInvestigator': 'As Investigator', 'by': 'By %{investigatorName}', 'createJoin': 'Create / Join', 'joinStudy': 'Join a Study', 'joinStudySubtitle': 'Contribute your recordings to other researchers easily and securely.', 'createStudy': 'Create Study', 'createStudySubtitle': 'Request data from other Sensor Logger users seamlessly.', 'whatAreStudies': 'What are Studies?', 'bullet1': 'Collect data for research in a group', 'bullet2': 'Gather recordings from friends for hobbies', 'bullet3': 'Record consistently across devices', 'foundStudies': 'Found %{count} Studies.%{activeText}', 'activeText': ' One Study active.', 'cloudStorageExplanation': 'Cloud storage across all your Studies, Stories, Backups & Streams. Upgrade subscription to increase.'};
  565481:         r2[30] = r1;
  565482:         r1 = {'batteryWarning': 'High sampling frequency may drain battery quickly.', 'changeSamplingFrequency': 'Change Sampling Frequency', 'logAdditionalData': 'Log Additional Data', 'gpsConfiguration': 'GPS Configuration', 'cameraConfiguration': 'Camera Configuration', 'microphoneConfiguration': 'Microphone Configuration', 'accelerometer': null, 'gravity': null, 'gyroscope': null, 'orientation': null, 'magnetometer': null, 'compass': null, 'barometer': null, 'bluetooth': null, 'location': null, 'camera': null, 'heartRate': null, 'wristMotion': null, 'watchLocation': null, 'watchBarometer': null, 'watchMagnetometer': null, 'watchCompass': null, 'watchMicrophone': null, 'microphone': null, 'light': null, 'hinge': null, 'pedometer': null, 'headphone': null, 'battery': null, 'batteryTemp': null, 'brightness': null, 'network': null, 'wifi': null, 'activity': null};
  565483:         r3 = {'subtitle': 'Linear Acceleration', 'description': "Measures the acceleration in the device's coordinate system. The influence of the gravity has been removed. This post-processing is performed by the operating system, not by this app. When available, an additional file named TotalAcceleration is recorded, containing the sum of the linear acceleration and the gravitational acceleration vector.", 'units': "Reports in m/s². Always in the device's coordinate system (x, y, z). Assumes g to be 9.80665m/s²."};
  565484:         r1[6] = r3;
  565485:         r3 = {'subtitle': 'Gravity Vector', 'description': 'Measures the acceleration due to gravity. This is the contribution of the gravitational acceleration vector to the total acceleration vector.', 'units': "Reports in m/s². Always in the device's coordinate system (x, y, z). Assumes g to be 9.80665m/s²."};
  565486:         r1[7] = r3;
  565487:         r3 = {'subtitle': 'Rotation Rate', 'description': "Measures the device rotation rate in the device's coordinate system.", 'units': 'Angular velocity is reported in radians per second in (x, y, z).'};
  565488:         r1[8] = r3;
  565489:         r3 = {'subtitle': 'Device Orientation', 'description': "Measures the pitch, roll and yaw of the device with respect to the device's coordinate system. When available, the quaternions are also recorded.", 'units': 'Pitch, roll and yaw are reported in radians. Quaternions are reported in the form of (qx, qy, qz, qw).', 'warning': 'When available, it is recommended that you should use quaternions instead of the pitch, roll and yaw.'};
  565490:         r1[9] = r3;
  565491:         r3 = {'subtitle': 'Magnetic Field', 'description': "Measures the vector of the local magnetic field in the device's coordinate system.", 'units': 'Reports in microteslas.', 'warning': 'Readings can be influenced by any strong local magnetic field.'};
  565492:         r1[10] = r3;
  565493:         r3 = {'subtitle': 'Magnetic Bearing', 'description': 'Measures the compass heading with respect to the device, derived from the local magnetic field. Does not support device tilt compensation, so the device must be held flat.', 'units': 'Reports in degrees.', 'warning': 'Readings can be influenced by any strong local magnetic field.'};
  565494:         r1[11] = r3;
  565495:         r3 = {'subtitle': 'Altitude & Pressure', 'description': 'Measures atmospheric pressure and relative altitude changes.', 'units': 'Pressure is reported in mbar, and relative altitude is reported in meters since the start of the recording.'};
  565496:         r1[12] = r3;
  565497:         r3 = {'subtitle': 'All Nearby Devices', 'description': 'Bluetooth is a wireless technology standard used for exchanging data between fixed and mobile devices over short distances.', 'frequency': 'Dependent on bluetooth device, usually as frequently as the device advertises itself.', 'units': "The Received Signal Strength Indicator (RSSI) is measured in dBm. A greater negative value indicates a weaker signal. The manufacturer's data is logged raw to maximise compatibility. You have to decode it yourself.", 'warning': 'Bluetooth data is recorded only when the app is open and the screen is on. Some information is only available from bluetooth devices which are paired to your phone. All commas in the names are replaced with dashes; In CSV exports, comma separated lists are delimited by pipes.', 'configuration': 'Bluetooth Configuration', 'deviceDescription': '%{name} is a nearby Bluetooth device. This device %{connectableStatus}. The full device ID is %{id}.', 'thisDevice': 'This', 'connectable': 'is connectable', 'notConnectable': 'is not connectable', 'deviceWarning': "Bluetooth data is recorded only when the app is open and the screen is on. You may have to pair this device in your phone's settings to view more information, such as its name. All commas in the names are replaced with dashes; In CSV exports, comma separated lists are delimited by pipes.", 'statusActive': 'Active', 'statusIdle': 'Idle', 'statusOffline': 'Offline', 'missingPermissions': 'Missing Permissions', 'bluetoothPermissionMessage': 'You need to grant Bluetooth permissions in settings to use this feature.'};
  565498:         r1[13] = r3;
  565499:         r3 = {'subtitle': 'GPS Coordinates', 'description': 'Measures the GPS coordinates and altitude. Longitude and latitude are reported in degrees. Unless otherwise stated in the exported data, altitude refers to the ellipsoidal altitude (WGS84). In some cases, the altitude above mean sea level is also reported. Also logs speed and bearing.', 'units': 'Latitude is in degrees, with positive values indicating locations north of the equator (within -90 to 90 degrees), while longitude, also in degrees, uses positive values to denote locations east of the meridian line (within -180 to 180 degrees). Altitude is in meters, and is the height above the WGS84 ellipsoid. Bearing, in degrees from 0 to 360, is the direction relative to due north, with negative values indicating invalid data. Bearing accuracy, also in degrees, represents the accuracy of the bearing measurement, with negative values denoting invalid data. Horizontal and vertical accuracies are in meters. Speed and Speed accuracy are both in meters per second.', 'warning': 'The accuracy of the GPS sensor is dependent on the signal strength.'};
  565500:         r1[14] = r3;
  565501:         r3 = {'subtitle': 'Images or Video', 'description': 'Captures images at set intervals or continuously as a video from the device camera, depending on the Camera Mode in settings. If the mode is set to Images, the captured images are timestamped and synchronized with other measurements. If the mode is set to Video, a single video file is created. By default it has no audio track, but if the Microphone sensor is also enabled, audio will be included. See the documentation on how to align video timestamps with other sensor data. In either case, you can choose to use the front or rear camera, and set a lens preference (Wide, Ultra Wide, Telephoto) if your device supports multiple lenses.', 'units': 'in JPG format (Image Mode) or MP4 format (Video Mode).', 'warning': 'To capture images or videos, the camera viewfinder must be visible on the screen and the phone screen must be on. When images are captured, your device may play a shutter sound. Mute your device to prevent this, especially if the Microphone sensor is enabled.'};
  565502:         r1[15] = r3;
~~~

#### Match 5: line 565589

~~~text
  565584:         r2[4] = r1;
  565585:         r1 = {'noInternet': 'No estás conectado a Internet.', 'genericError': 'Ocurrió un error. Por favor, inténtalo de nuevo más tarde.', 'uploadError': 'Hubo un error durante la carga: %{error}'};
  565586:         r2[5] = r1;
  565587:         r1 = {'storiesTab': 'Historias', 'recordingsTab': 'Registros', 'create': 'Crear', 'upload': 'Subir', 'connectToInternet': 'Conectar a Internet', 'noConnectionSubtitle': 'No se pueden cargar historias y grabaciones sin conexión.', 'whatAreStories': '¿Qué son las Historias?', 'whatBullet1': 'Visualiza grabaciones como gráficos', 'whatBullet2': 'Comparte fácilmente desde la web', 'whatBullet3': 'Procesa datos con mínima programación', 'tellStoriesWithData': 'Cuenta Historias con Datos', 'tellStoriesSubtitle': 'Crea historias basadas en datos con tus grabaciones y compártelas en la web.', 'foundStories': 'Se encontraron %{count} %{noun} que posees. Crea más desde cero, duplica una existente o comienza con una plantilla.', 'storyNounSingular': 'Historia', 'storyNounPlural': 'Historias', 'learnTo': 'Aprende a:', 'uploadRecordings': 'Subir Grabaciones', 'uploadRecordingsSubtitle': 'Sube grabaciones a Sensor Logger Cloud para usarlas en Historias.', 'uploaded': 'Subida %{date}', 'recorded': 'Grabada %{date}'};
  565588:         r2[6] = r1;
  565589:         r1 = {'templateTitle': 'Empezar desde una plantilla', 'templateSubtitle': 'Comienza con una plantilla prediseñada y personalízala para contar la historia que quieres con tus datos.', 'templateAction': 'Ver galería', 'scratchTitle': 'Empezar desde cero', 'scratchSubtitle': 'Sé lo que hago y estoy familiarizado con los conceptos básicos de SQLite.', 'scratchAction': 'Crear', 'duplicateTitle': 'Duplicar una historia existente', 'duplicateSubtitle': 'Quiero construir sobre una historia existente y hacerla mía.', 'duplicateAction': 'Hacer una copia', 'footnote': 'Cualquier persona con el enlace puede ver y copiar tu historia. No incluyas información sensible.'};
  565590:         r2[7] = r1;
  565591:         r1 = {'instruction': 'Empieza con una plantilla y crea tu propia historia de datos.', 'footnote': 'También puedes crear historias basadas en historias de otros.', 'previewWithRealData': 'Vista previa con datos reales', 'whatIsItAbout': '¿De qué trata?', 'whatSensors': '¿Qué sensores se usan?', 'whatWillILearn': '¿Qué aprenderé?', 'category': 'Categoría', 'previewFootnote': 'También puedes previsualizar esta plantilla con tus propias grabaciones. Solo visita el enlace y cambia los datos en las Fuentes.', 'useTemplate': 'Usar plantilla', 'copiedToClipboard': 'Copiado al portapapeles', 'visitLink': 'Visita %{link} en cualquier navegador web, preferiblemente en una pantalla más grande o computadora.'};
  565592:         r2[8] = r1;
  565593:         r1 = {'steps': 'Pasos', 'creatingStory': 'Creando Historia...', 'uploading': 'Subiendo %{progress}%', 'uploadAndContinue': 'Subir grabación y continuar', 'openAndDone': 'Abrir historia y listo', 'whatIsStory': '¿Qué es una Historia?', 'whatIsStoryDescription': 'Historia es una herramienta de panel de control. Está diseñada para permitirte crear visualizaciones personalizadas usando grabaciones hechas con Sensor Logger.', 'howDoesItWork': '¿Cómo funciona?', 'howDoesItWorkDescription': 'Sube esta grabación a Sensor Logger Cloud. Una vez subida, tendrás un enlace para ver y construir la historia en la web. Solo tú tendrás acceso a cualquier grabación subida e historia creada, a menos que compartas el enlace con otros.', 'viewExamples': 'Ver ejemplos', 'viewExamplesDescription': 'Toca para ver una galería de historias de ejemplo como inspiración.', 'freeFootnote': 'Historia es gratis. Cada usuario obtiene una pequeña cantidad de almacenamiento gratuito en Sensor Logger Cloud. Si deseas subir más, considera actualizar a uno de los planes de pago.', 'whatsNext': '¿Qué sigue?', 'whatsNextDescription': 'Se ha creado una nueva historia con esta grabación adjunta. Visita este enlace en cualquier navegador para continuar. Allí puedes editar y construir tu historia.', 'viewStory': 'Ver historia', 'storiesTabFootnote': 'Siempre puedes encontrar este enlace, y todas las demás historias que posees, en la pestaña Historias de la app.'};
  565594:         r2[9] = r1;
  565595:         r1 = {'intro': 'Crea cuadernos estilo panel de control usando tus grabaciones de Sensor Logger para contar historias basadas en datos, alojadas en la web para compartir fácilmente.', 'sectionWhatIsStory': '¿Qué es una Historia?', 'sectionDuplicate': 'Duplicar una Historia', 'sectionFromTemplate': 'Desde Plantilla', 'sectionOverview': 'Descripción General', 'sectionGoodToKnow': 'Bueno Saberlo', 'selectedTemplate': 'Plantilla Seleccionada', 'duplicateDescription': 'Haz una copia de una historia existente para usarla como plantilla para una nueva. Puedes encontrar el código de 10 dígitos en la esquina inferior derecha de la página de la Historia en la web.', 'enterCode': 'Ingresar Código', 'checkCode': 'Verificar Código', 'invalidCode': 'Código Inválido', 'invalidCodeMessage': 'El código debe tener 10 caracteres.', 'duplicatingStory': 'Duplicando Historia', 'copySuffix': ' (Copia)', 'titleLabel': 'Título', 'titlePlaceholder': 'Mi Historia', 'titleDescription': 'Dale un título a tu historia. Puedes cambiarlo más tarde.', 'descriptionLabel': 'Descripción', 'descriptionPlaceholder': 'La descripción de mi historia', 'descriptionDescription': 'Describe de qué trata tu historia. Puedes cambiarlo más tarde.', 'emojiLabel': 'Emoji', 'emojiDescription': 'Elige un emoji para representar tu historia. Puedes cambiarlo más tarde.', 'changeEmoji': 'Cambiar Emoji', 'createdFromTemplate': ' Creada desde plantilla.', 'discardTitle': '¿Descartar Historia?', 'discardMessage': 'No has terminado de crear tu historia. ¿Estás seguro de que quieres descartarla?', 'titleRequired': 'El título es obligatorio', 'titleRequiredMessage': 'Por favor, ingresa un título para tu historia.', 'descriptionRequired': 'La descripción es obligatoria', 'descriptionRequiredMessage': 'Por favor, ingresa una descripción para tu historia.', 'createButton': 'Crear Historia', 'tipManaged': 'Las historias se crean y gestionan en la app de Sensor Logger, pero se visualizan y editan en la web.', 'tipDesktop': 'Aunque las historias son compatibles con dispositivos móviles, están diseñadas para interactuar con ellas en una computadora.', 'tipLink': 'Cualquier persona con el enlace de la historia puede verla, así que ten cuidado con los datos sensibles.', 'tipLock': 'Para evitar ediciones no deseadas, puedes bloquear tu historia en la app de Sensor Logger.', 'tipTemplate': 'Considera crear una historia basada en una plantilla para comenzar.'};
  565596:         r2[10] = r1;
  565597:         r1 = {'instruction': 'Toca para subir una grabación a la nube. Una vez subida, se puede usar en Historias y compartir con otros.', 'whatIsBackedUp': '¿Qué se respalda?', 'backedUpYesSensor': '✓ Lecturas de sensores y metadatos', 'backedUpYesTags': '✓ Tags y respuestas de cuestionarios de estudio', 'backedUpNoMedia': '✘ Audio, imágenes y videos', 'noRecordings': 'No hay grabaciones para subir. Las grabaciones aparecerán aquí una vez que hayas creado algunas.', 'keepOpen': 'Mantén Sensor Logger abierto mientras se sube para asegurar que el proceso se complete.', 'tooManyConcurrent': 'Demasiadas subidas simultáneas', 'tooManyConcurrentMessage': 'Por favor espera a que las subidas actuales se completen.', 'uploadError': 'No se pudo subir esta grabación.', 'note': 'Nota: %{warning}'};
  565598:         r2[11] = r1;
  565599:         r1 = {'intro': 'Estos iconos están diseñados con datos de aceleración medidos en montañas rusas usando esta app. Elige tu favorito mientras exploras las emociones de Europa a través de sensores.', 'useThisIcon': 'Usar este icono', 'customIcons': 'Iconos personalizados', 'customIconsMessage': 'Suscríbete a cualquier plan de pago para desbloquear iconos personalizados.'};
  565600:         r2[12] = r1;
  565601:         r1 = {'deleteStory': 'Eliminar historia', 'deleteStoryMessage': '¿Estás seguro de que quieres eliminar esta historia?', 'submitAsTemplate': 'Enviar como plantilla', 'submitAsTemplateMessage': 'Si crees que otros usuarios podrían beneficiarse de esta historia, puedes enviarla como plantilla para que otros la vean, usen y desarrollen. Tu envío será revisado.', 'submit': 'Enviar', 'tabAccess': 'Acceso', 'tabMetadata': 'Metadatos', 'storyNotFound': 'Historia no encontrada', 'untitledStory': 'Historia sin título', 'storyAccessId': 'ID de acceso de la historia', 'delete': 'Eliminar', 'refresh': 'Actualizar', 'duplicate': 'Duplicar', 'lock': 'Bloquear', 'unlock': 'Desbloquear', 'metaTitle': 'Título', 'metaTitleInfo': 'El título de la historia.', 'metaDescription': 'Descripción', 'metaDescriptionInfo': 'Una breve descripción de la historia.', 'metaLockedState': 'Estado de bloqueo', 'metaLocked': 'Bloqueada, lo que significa que no se puede editar en el navegador.', 'metaUnlocked': 'Desbloqueada, lo que significa que cualquier persona con el enlace puede editarla en el navegador.', 'metaLockedInfo': 'Bloquear una historia impide que se edite en el navegador. Aún puede ser vista por cualquier persona con el enlace.', 'metaCreatedOn': 'Creada el', 'metaCreatedOnInfo': 'La fecha y hora en que se creó la historia.', 'metaUpdatedOn': 'Actualizada el', 'metaUpdatedOnInfo': 'La última vez que se actualizó la historia.', 'metaPublishedVersion': 'Versión publicada', 'metaPublishedVersionInfo': 'La versión actualmente publicada de la historia. Puedes avanzar y retroceder a diferentes versiones en el menú de Versiones.', 'metaFootnote': 'Edita estos detalles visitando la historia a través del enlace en cualquier navegador web.', 'submitAsTemplateButton': 'Enviar como plantilla', 'viewWithLink': 'Ver con enlace', 'openLinkInstruction': 'Abre el enlace %{link} en cualquier navegador web.', 'viewWithQR': 'Ver con código QR', 'scanQRInstruction': 'Escanea o guarda y comparte el código QR para ver la historia en cualquier dispositivo.', 'regenerateWarning': 'Cualquier persona con el enlace puede ver, compartir y hacer copias de tu historia. Para invalidar códigos y enlaces anteriores, genera un nuevo enlace.', 'generateNewLink': 'Generar nuevo enlace'};
  565602:         r2[13] = r1;
  565603:         r1 = {'backup': 'Respaldo', 'noRecordings': 'Sin Grabaciones', 'createRecordings': 'Crea grabaciones usando el registrador.', 'noMatchingTags': 'No hay grabaciones con las etiquetas seleccionadas.', 'confirmDeletion': 'Confirmar Eliminación', 'deleteConfirmation': '¿Eliminar %{count} grabaciones?', 'selected': 'seleccionadas', 'showingCount': 'Mostrando %{filtered} de %{total} Grabaciones', 'clearExportCache': 'Limpiar Caché', 'nothingToClear': 'Nada que Limpiar', 'noCachedExports': 'No hay exportaciones en caché para eliminar.', 'cacheCleared': 'Caché Limpiado', 'cacheDeletedMessage': 'Se eliminaron %{count} archivos de caché, liberando %{size} MB.', 'untitledRecording': 'Sin Título', 'showAll': 'Mostrar Todo', 'sortOptions': null};
  565604:         r3 = {'newest': 'Más Reciente', 'oldest': 'Más Antiguo', 'longestDuration': 'Mayor Duración', 'shortestDuration': 'Menor Duración', 'nameAZ': 'Nombre (A-Z)', 'nameZA': 'Nombre (Z-A)'};
  565605:         r1[15] = r3;
  565606:         r2[14] = r1;
  565607:         r1 = {'sectionCustomise': 'Personalizar', 'sectionUpgrades': 'Mejoras', 'sectionResources': 'Recursos', 'sectionReferences': 'Referencias', 'sectionSupport': 'Soporte', 'sectionInfo': 'Info', 'theme': 'Tema', 'colours': 'Colores', 'subscribe': 'Suscripción', 'subscribeSubtext': 'Funciones premium', 'cloud': 'Sensor Logger Cloud', 'cloudSubtext': 'Para Estudios, Historias y Respaldo', 'appIcon': 'Icono de la app', 'appIconSubtext': 'Cambiar el Icono', 'helpMe': 'Ayuda', 'helpSubtext': 'Documentación útil', 'feedback': 'Comentarios', 'feedbackSubtext': 'Ayuda a mejorar Sensor Logger', 'resources': 'Recursos', 'resourcesSubtext': 'Tutoriales y código', 'whatsNew': 'Novedades', 'whatsNewSubtext': 'Notas de la versión', 'privacy': 'Privacidad', 'privacySubtext': 'tldr: Tus datos son privados', 'terms': 'Términos del Servicio', 'termsSubtext': 'tldr: La letra pequeña', 'aboutItem': 'Acerca de', 'aboutSubtext': 'Sitio web de Sensor Logger', 'loggerLabsSubtext': 'Explora otras apps', 'unitReference': 'Referencia de Unidades', 'unitSubtext': 'Guía de unidades', 'coordinateReference': 'Referencia de Coordenadas', 'coordinateSubtext': 'Guía de ejes', 'samplingReference': 'Referencia de Muestreo', 'samplingSubtext': 'Guía de frecuencias', 'deepLinksReference': 'Referencia de vínculos directos', 'deepLinksSubtextIos': 'Automatiza con iOS Shortcuts', 'deepLinksSubtextAndroid': 'Para automatización fácil', 'skills': 'IA y MCP', 'skillsSubtext': 'Skills, plugins y conectores', 'sandboxSubtext': 'Minijuegos y experimentos', 'zooSubtext': 'Algoritmos de código abierto', 'citations': 'Citas', 'citationsSubtext': 'Cita Sensor Logger en tu trabajo', 'emailSupport': 'Soporte por Email', 'emailSubtext': 'Para usuarios Pro y Ultimate', 'versionBuild': 'Versión %{version} Build %{build}', 'update': 'Actualizar', 'moreInspiration': 'Más Inspiración', 'physicist': 'Físico', 'reservedColours': 'Colores Reservados', 'reservedColoursMessage': 'Este color está reservado para suscriptores. Suscríbete a Sensor Logger para desbloquearlo.', 'language': 'Idioma', 'languageSubtext': 'Cambiar el idioma', 'healthCheck': 'Chequeo de salud', 'healthCheckSubtext': 'Diagnosticar problemas de grabación'};
  565608:         r2[15] = r1;
  565609:         r1 = {'waitingForData': 'Esperando Datos', 'waitingForDataSubtitle': 'Esperando valores de los sensores.', 'noPlottableData': 'Sin Datos Graficables', 'noPlottableDataSubtitle': 'Estos datos Bluetooth no contienen campos graficables.', 'selectData': 'Seleccionar Datos', 'samples': 'Muestras', 'connectingDevice': 'Conectando al dispositivo para datos adicionales.', 'totalAccelerationWarning': 'Sensor Logger muestra aceleración total (incluida gravedad) ya que tu dispositivo carece de sensores para aceleración sin gravedad.', 'compassCalibrationWarning': "'Calibración de Brújula' y 'Calibración de Movimiento y Distancia' deben estar habilitadas en Ajustes > Privacidad > Servicios de Ubicación > Servicios del Sistema, sino se reportarán como 0 o los archivos estarán vacíos.", 'latestReadings': 'Últimas Lecturas', 'waitingForSensor': 'Esperando datos del sensor...', 'liveReadings': 'Lecturas en vivo de este sensor.', 'decodedData': 'Datos Decodificados', 'waitingForAdditional': 'Esperando datos adicionales...', 'decodedInfo': 'Información decodificada. Toca para copiar.', 'deviceInformation': 'Información del Dispositivo', 'deviceInformationDescription': 'Leída desde el dispositivo conectado.', 'sensorInformation': 'Info del Sensor', 'sensorInfoDescription': 'El fabricante proporcionó esta información. Toca para copiar.', 'bluetoothResources': 'Recursos Bluetooth', 'analysisResources': 'Recursos de Análisis', 'cameraPermission': 'Esperando cámara. Verifica los permisos de Sensor Logger en Ajustes si persiste.', 'instantaneous': 'Instantáneo', 'rollingAverage': 'Promedio Móvil', 'description': 'Descripción', 'importantNotes': 'Notas Importantes', 'watchConnectionReliability': '¿Cómo mejorar la confiabilidad de conexión del reloj?', 'sampling': 'Muestreo', 'settingShortcuts': 'Atajos de Configuración', 'units': 'Unidades', 'viewUnitReference': 'Ver Referencia de Unidades', 'viewCoordinateReference': 'Ver Referencia de Coordenadas', 'standardisationEnabled': 'La estandarización de unidades y coordenadas está activada. Toca para aprender.'};
  565610:         r2[16] = r1;
  565611:         r1 = {'startRecording': 'Iniciar Grabación', 'end': 'Fin', 'endRecording': 'Fin grabación', 'paused': 'Pausado', 'seconds': 'segundos', 'note': 'Nota:', 'httpPush': 'HTTP Push', 'httpPushDataDropped': 'HTTP Push: Datos descartados', 'skipWriting': 'Solo Transmitir, Sin Grabación Local', 'mqtt': 'MQTT', 'mqttPush': 'MQTT Push', 'mqttPushDataDropped': 'MQTT Push: Datos descartados', 'pushInterruptionNotificationBody': 'Los datos no están llegando. Revisa tu conexión y tu servidor.', 'mqttSubscribe': 'MQTT Subscribe', 'meshtasticPush': 'Meshtastic Push', 'meshtasticPushLastSent': 'Meshtastic Push (último envío %{time})', 'coordinatesCloaked': 'Coordenadas ocultas', 'checkpointEnabledHour': 'Checkpoint activado cada hora', 'checkpointEnabledHours': 'Checkpoint activado cada %{value} horas', 'checkpointEnabledSchedule': 'Checkpoint activado: %{value}', 'ntpEnabled': 'NTP activado', 'locationPrewarming': 'Precalentamiento de Location (Esperando)', 'locationPrewarmingAccuracy': 'Precalentamiento de Location (±%{accuracy} m)', 'oneRuleEnabled': '1 regla activada', 'nRulesEnabled': '%{count} reglas activadas', 'endRecordingConfirm': '¿Finalizar esta sesión de grabación?', 'continueRecording': 'Continuar Grabando', 'recordingTapToWake': 'Grabando (toca para activar)', 'endNow': 'Finalizar Ahora', 'renameRecording': 'Renombrar Grabación', 'saveAndExport': 'Guardar y Exportar', 'annotations': 'Anotaciones', 'annotationPanelHint': 'Toca un ajuste predefinido para registrar una anotación con marca de tiempo, o ingresa una personalizada.', 'annotationPanelCustomiseHint': 'Personaliza los ajustes predefinidos en la configuración.', 'custom': 'Introducir', 'addCustomAnnotation': 'Agregar Anotación', 'addAnnotationMessage': 'Registra un comentario en la marca de tiempo %{time} con duración de pulsación de %{duration}ms. Deja vacío para solo marcar la hora.', 'problematicPermission': 'Permiso Problemático', 'locationPermissionMessage': 'El acceso a ubicación debe configurarse en Siempre para mediciones continuas en segundo plano, o al menos Durante el Uso para grabación en primer plano.', 'sensorPermissionMessage': 'Habilita el permiso para este sensor en Ajustes.', 'orientationOffset': 'Compensación de Orientación', 'orientationOffsetMessage': 'Establece los valores de ángulo a cero para calibración o montaje. Tiene efecto al tocar Establecer Cero y dura hasta el final de esta sesión. No afecta otros sensores ni lecturas previas.', 'setZero': 'Establecer Cero', 'cameraControls': 'Controles de Cámara', 'cameraControlsLarge': 'Toca en cualquier lugar para enfocar, pellizca para zoom. Usa el control de exposición para ajustar el brillo.', 'cameraControlsSmall': 'Toca en cualquier lugar para enfocar, pellizca para zoom. Expande la cámara para ver controles de exposición.', 'tapToExpand': 'Toca para expandir', 'keepAwakeAlert': 'Mantener activo', 'keepAwakeAlertMessage': 'Este sensor puede no funcionar de manera confiable cuando la pantalla está apagada. ¿Desea mantener la pantalla encendida durante la grabación? Siempre puede cambiar esto más tarde en Configuración.', 'keepAwakeNo': 'No, gracias', 'keepAwakeYes': 'Mantener pantalla y atenuar', 'serverError': 'Error del Servidor', 'serverErrorMessage': 'El servidor HTTP Push respondió con error: %{message}.', 'serverErrorCode': 'El servidor HTTP Push respondió con código 499 indicando un error del servidor', 'maxRecordingsReached': 'Límite de Grabaciones Alcanzado', 'maxRecordingsMessage': 'Sensor Logger es gratis hasta 10 grabaciones locales. Para continuar gratis, exporta y elimina grabaciones existentes. O actualiza a una suscripción paga para grabaciones ilimitadas.', 'noSensorsEnabled': 'Sin Sensores Habilitados', 'noSensorsMessage': 'No hay sensores activados para esta grabación. Activa los sensores de los que deseas registrar datos.', 'watchDisconnected': 'Reloj Desconectado', 'watchDisconnectedMessage': 'Las mediciones del reloj no se grabarán hasta que se abra la app del reloj.', 'batteryLevelLow': 'Batería Baja', 'batteryLevelMessage': 'La batería está al %{level}%. Sensor Logger puede consumir mucha energía durante la grabación.', 'lowStorageSpace': 'Poco Espacio', 'lowStorageMessage': 'Este dispositivo tiene poco espacio de almacenamiento, considera liberar espacio.', 'notConnectedInternet': 'Sin Conexión a Internet', 'notConnectedMessage': 'Esta grabación solo se guardará localmente. Para contribuir al estudio, súbela más tarde desde la página de Grabaciones.', 'uploadRecording': 'Subir Grabación', 'uploadToCloud': 'Sube la grabación a Sensor Logger Cloud para que el investigador la descargue más tarde.', 'uploadToBucket': 'Sube la grabación al almacenamiento configurado por el investigador.', 'uploadNow': 'Subir Ahora', 'uploadAndDelete': 'Subir y Eliminar', 'uploadAndDeleteMessage': 'Esta grabación se eliminará de su dispositivo después de subirse correctamente.', 'uploadInstructions': 'Instrucciones de Subida', 'uploadInstructionsDefault': 'El investigador no proporcionó instrucciones de subida. Puedes contactarlo para más información.', 'unknownDelivery': 'Mecanismo Desconocido', 'unknownDeliveryMessage': 'El investigador especificó un mecanismo de entrega desconocido. Contacta al investigador para más información.', 'mqttError': 'Error MQTT', 'mqttErrorMessage': 'Ocurrió un error al configurar el cliente MQTT: %{error}', 'installWatchApp': 'Instalar App Reloj', 'installWearOSApp': 'Instalar WearOS', 'watchConnected': 'Reloj Conectado', 'clear': 'Limpiar', 'scanning': 'Escaneando', 'scan': 'Escanear', 'potentialConfigIssues': 'Posibles problemas de configuración', 'tapToScanDevices': 'Toca para buscar dispositivos individuales', 'sensorEnabled': 'Habilitado', 'sensorDisabled': 'Deshabilitado', 'offRoute': 'Fuera de ruta', 'allBluetoothSensors': 'Todos los sensores Bluetooth', 'bluetoothUpgradeMessage': 'Actualiza para desbloquear la grabación de todos los sensores Bluetooth a la vez, o escanea y habilita sensores individuales gratis.', 'recoveredStudyTitle': 'Grabación recuperada', 'recoveredStudyMessage': 'Hemos encontrado una grabación de su última sesión de Estudio.', 'hintBar': null, 'sectionTitles': null};
  565612:         r3 = {'studyActive': 'Estudio activo', 'studyActiveMessage': 'Participando en "%{studyName}". La configuración está prescrita. Toca para más.', 'studySettingsLocked': 'La configuración aquí está prescrita por el investigador. Abandona el estudio para cambiarla.', 'exporting': 'Exportando grabación...', 'uploading': 'Subiendo grabación: %{progress}%', 'keepAppOpen': 'Mantén la aplicación abierta hasta que se complete la carga.'};
  565613:         r1[93] = r3;
  565614:         r3 = {'inertialSensors': 'Sensores inerciales', 'nonInertialSensors': 'Sensores no inerciales', 'vision': 'Visión', 'watch': 'Reloj', 'otherSensors': 'Otros sensores', 'deviceProperties': 'Propiedades del dispositivo', 'bluetoothBeacons': 'Balizas Bluetooth'};
  565615:         r1[94] = r3;
  565616:         r2[17] = r1;
  565617:         r1 = {'language': 'Idioma', 'troubleshooting': 'Para solucionar problemas, toca para visitar tszheichoi.com/sensorloggerhelp', 'resetToDefaults': 'Restablecer', 'restoreSettingsTitle': 'Restaurar ajustes predeterminados', 'restoreSettingsMessage': '¿Está seguro de que desea restaurar todos los ajustes a sus valores predeterminados? Los datos recopilados no se verán afectados.', 'restore': 'Restaurar', 'sendPhotos': 'Enviar imágenes', 'sendPhotosSubtitle': 'Incluir imágenes en los datos cuando la cámara está activada. Imágenes codificadas en cadena base64 de los bytes JPEG. El modo de vídeo no es compatible.', 'streamDescription': 'Durante la grabación, los datos se transmiten a Sensor Logger Cloud, donde puedes verlos en directo en Mission Control y descargarlos como archivos zip por horas, durante y después de la grabación.', 'streamEnableSubtitle': 'Cada grabación recibe un enlace privado a su Stream. Cualquiera con el enlace puede verlo, y cuenta para tu almacenamiento en la nube.', 'streamSendImagesSubtitle': 'Incluye imágenes en el Stream cuando la cámara está activada. El modo de vídeo no es compatible.', 'manageStreamsDescription': 'Abre los detalles de una grabación para ver, compartir o eliminar su Stream. Para ver todos tus Streams, incluidos los de grabaciones eliminadas de este dispositivo, verifica un correo electrónico en Sensor Logger Cloud y luego visita sensorlogger.app/account con ese correo.', 'stream': null, 'skipWritingTitle': 'No guardar localmente', 'skipWritingSubtitle': 'No guardar datos en el dispositivo para ahorrar espacio y solo transmitir al servidor. Los datos se perderán si la transferencia falla.', 'paid': 'Pago', 'sectionTitle': null, 'recordingMechanism': null, 'workflow': null, 'timestamps': null, 'clock': null, 'checkpoint': null, 'audioIndicator': null, 'additionalData': null, 'watch': null, 'camera': null, 'microphone': null, 'location': null, 'bluetooth': null, 'export': null, 'annotationPresets': null, 'samplingFrequencies': null, 'standardisation': null, 'sensorFusion': null, 'orderSensors': null, 'samplingReference': null, 'subscribersOnly': 'Esta función solo está disponible para suscriptores.', 'pushInterruptions': null};
~~~

#### Match 6: line 565691

~~~text
  565686:         r3 = {'description': 'Configuración avanzada para el dispositivo.'};
  565687:         r1[11] = r3;
  565688:         r3 = {'description': 'Usa código QR para compartir configuraciones.'};
  565689:         r1[12] = r3;
  565690:         r2[19] = r1;
  565691:         r1 = {'csvZip': null, 'json': null, 'combinedCsv': null, 'excelSheets': null, 'kml': null, 'sqlite': null, 'parquet': null};
  565692:         r3 = {'description': 'Exporta todos los datos a CSV, por sensor, y los empaqueta en un archivo zip.'};
  565693:         r1[0] = r3;
  565694:         r3 = {'description': 'Empaqueta los datos en un solo archivo json, excluyendo audio e imágenes.'};
  565695:         r1[1] = r3;
  565696:         r3 = {'description': 'Remuestrea, combina y agrega en un solo CSV, alineando todas las marcas de tiempo.'};
  565697:         r1[2] = r3;
  565698:         r3 = {'description': 'Exporta a .xlsx. Máximo 10K filas por sensor, organizado en hojas de trabajo.'};
  565699:         r1[3] = r3;
  565700:         r3 = {'description': 'Exporta datos GPS a un archivo KML. Solo incluye datos de ubicación.'};
  565701:         r1[4] = r3;
  565702:         r3 = {'description': 'Exporta a una base de datos SQLite, organizada en tablas por sensor. Incluye metadatos y etiquetas.'};
  565703:         r1[5] = r3;
  565704:         r3 = {'description': 'Exporta cada sensor a un archivo Parquet comprimido, empaquetado en un archivo zip.'};
  565705:         r1[6] = r3;
  565706:         r2[20] = r1;
  565707:         r1 = {'untitled': 'Sin título', 'untitledRecording': 'Grabación sin título', 'renameRecording': 'Renombrar grabación', 'fileCount': 'Se encontraron %{count} archivos para esta grabación', 'alerts': null, 'hintBar': null, 'buttons': null, 'actionSheet': null};
  565708:         r3 = {'missingLocationData': null, 'feedback': null, 'failedToExport': null, 'keptAsCsv': null, 'confirmDeletion': null, 'alreadyUploaded': null};
  565709:         r4 = {'title': 'Datos de ubicación faltantes', 'message': 'Una o más grabaciones no contienen datos de ubicación y, por lo tanto, no se pueden exportar a KML.'};
  565710:         r3[0] = r4;
  565711:         r4 = {'title': 'Comentarios', 'message': '¡Gracias por usar Sensor Logger! Nos encantaría escuchar tus comentarios.', 'noThanks': 'No, gracias', 'provideFeedback': 'Proporcionar comentarios'};
  565712:         r3[1] = r4;
  565713:         r4 = {'title': 'Error al exportar', 'message': 'Ocurrió un error durante la exportación'};
  565714:         r3[2] = r4;
  565715:         r4 = {'title': 'Algunos archivos se mantienen como CSV', 'message': 'Estos archivos tienen filas que no coinciden con su encabezado, por lo que se incluyen como CSV en lugar de Parquet:\n\n%{files}'};
  565716:         r3[3] = r4;
  565717:         r4 = {'title': 'Confirmar eliminación', 'message': '¿Estás seguro de que quieres eliminar %{title}?'};
  565718:         r3[4] = r4;
  565719:         r4 = {'title': 'Ya subido', 'message': 'Esta grabación ya ha sido subida.'};
~~~

### Anchor: book_append_sheet
Occurrences: 2

First source locations: 1064772, 1146476

#### Match 1: line 1064772

~~~text
 1064767:                                             r9 = _env_r5_slot1;
 1064768:                                             r9 = r10.bind(r11)(r9);
 1064769:                                             _env_r5_slot2 = r9;
 1064770:                                             r8 = r8.default;
 1064771:                                             r10 = r8.utils;
 1064772:                                             r9 = r10.book_append_sheet;
 1064773:                                             r8 = _env_r7_slot3;
 1064774:                                             r7 = _env_r5_slot2;
 1064775:                                             r5 = _env_r5_slot0;
 1064776:                                             r5 = r9.bind(r10)(r8, r7, r5);
 1064777:                                             r2 = r6;
 1064778:                                             _closure0_slot3 = r6;
 1064779: case 159: // try_end0
 1064780:                                             r5 = {'value': undefined, 'done': true};
 1064781:                                             return r5;
 1064782: case 167: // try_start_1
 1064783:                                             r2 = r6;
 1064784:                                             _closure0_slot3 = r6;
 1064785: case 174: // try_end1
 1064786:                                             r5 = {'value': null, 'done': true};
 1064787:                                             r5[0] = r0;
 1064788:                                             return r5;
 1064789: case 186: // try_start_2
 1064790:                                             r2 = r6;
 1064791:                                             _closure0_slot3 = r6;
 1064792:                                             throw r0;
 1064793: case 195:
 1064794:                                             r5 = 1;
 1064795:                                             if(!(r3 !== r5)) { _fun39581_ip = 371; continue _fun39581 }
 1064796: case 205:
 1064797:                                             if(!(r3 !== r4)) { _fun39581_ip = 352; continue _fun39581 }
 1064798: case 212:
 1064799:                                             var _closure0_slot1 = r8;
 1064800:                                             var _closure0_slot0 = r7;
~~~

#### Match 2: line 1146476

~~~text
 1146471:                     };
 1146472:                     r10 = r10.bind(r0)();
 1146473:                     var _closure1_slot278 = r10;
 1146474:                     r10 = /"/g;
 1146475:                     var _closure1_slot296 = r10;
 1146476:                     r10 = {'encode_col': null, 'encode_row': null, 'encode_cell': null, 'encode_range': null, 'decode_col': null, 'decode_row': null, 'split_cell': null, 'decode_cell': null, 'decode_range': null, 'format_cell': null, 'sheet_new': null, 'sheet_add_aoa': null, 'sheet_add_json': null, 'sheet_add_dom': null, 'aoa_to_sheet': null, 'json_to_sheet': null, 'table_to_sheet': null, 'table_to_book': null, 'sheet_to_csv': null, 'sheet_to_txt': null, 'sheet_to_json': null, 'sheet_to_html': null, 'sheet_to_formulae': null, 'sheet_to_row_object_array': null, 'sheet_get_cell': null, 'book_new': null, 'book_append_sheet': null, 'book_set_sheet_visibility': null, 'cell_set_number_format': null, 'cell_set_hyperlink': null, 'cell_set_internal_link': null, 'cell_add_comment': null, 'sheet_set_array_formula': null, 'consts': null};
 1146477:                     r10[0] = r42;
 1146478:                     r10[1] = r41;
 1146479:                     r10[2] = r40;
 1146480:                     r10[3] = r39;
 1146481:                     r10[4] = r38;
 1146482:                     r10[5] = r37;
 1146483:                     r10[6] = r36;
 1146484:                     r10[7] = r35;
 1146485:                     r10[8] = r34;
 1146486:                     r10[9] = r33;
 1146487:                     r10[10] = r32;
 1146488:                     r10[11] = r31;
 1146489:                     r10[12] = r30;
 1146490:                     r10[13] = r29;
 1146491:                     r10[14] = r28;
 1146492:                     r10[15] = r27;
 1146493:                     r10[16] = r26;
 1146494:                     r10[17] = r25;
 1146495:                     r10[18] = r24;
 1146496:                     r10[19] = r23;
 1146497:                     r10[20] = r20;
 1146498:                     r10[21] = r22;
 1146499:                     r10[22] = r21;
 1146500:                     r10[23] = r20;
 1146501:                     r10[24] = r19;
 1146502:                     r10[25] = r18;
 1146503:                     r10[26] = r17;
 1146504:                     r10[27] = r14;
~~~

### Anchor: readBytesSync
Occurrences: 3

First source locations: 682886, 1063394, 1353751

#### Match 1: line 682886

~~~text
  682881:                                     r10 = 1024;
  682882:                                     r5 = r11 - r10;
  682883:                                     r0 = 0;
  682884:                                     r5 = r8.bind(r9)(r0, r5);
  682885:                                     r7['offset'] = r5;
  682886:                                     r8 = r7.readBytesSync;
  682887:                                     r9 = r1.Math;
  682888:                                     r5 = r9.min;
  682889:                                     r5 = r5.bind(r9)(r10, r11);
  682890:                                     r8 = r8.bind(r7)(r5);
  682891:                                     r5 = r7.close;
  682892:                                     r5 = r5.bind(r7)();
  682893:                                     r5 = r1.TextDecoder;
  682894:                                     r7 = Object.create(r5.prototype);
  682895:                                     r14 = r7;
  682896:                                     r5 = new r15[r5](r14);
  682897:                                     r7 = r5 instanceof Object ? r5 : r7;
  682898:                                     r5 = r7.decode;
  682899:                                     r7 = r5.bind(r7)(r8);
  682900:                                     r5 = r7.trimEnd;
  682901:                                     r8 = r5.bind(r7)();
  682902:                                     r6 = r8;
  682903:                                     r7 = r8.lastIndexOf;
  682904:                                     r5 = '\n';
  682905:                                     r7 = r7.bind(r8)(r5);
  682906:                                     r3 = r7;
  682907:                                     r5 = -1;
  682908:                                     if(!(r7 !== r5)) { _fun36690_ip = 307; continue _fun36690 }
  682909: case 230:
  682910:                                     r5 = r1.parseFloat;
  682911:                                     r7 = r6;
  682912:                                     r6 = r7.substring;
  682913:                                     r8 = r3;
  682914:                                     r3 = 1;
~~~

#### Match 2: line 1063394

~~~text
 1063389:                             r19 = r19.offset;
 1063390:                             if(!(r19 < r20)) { _fun34919_ip = 710; continue _fun34919 }
 1063391: case 434:
 1063392:                             r19 = _closure1_slot4;
 1063393:                             r22 = _env_r19_slot2;
 1063394:                             r21 = r22.readBytesSync;
 1063395:                             r20 = _env_r19_slot4;
 1063396:                             r20 = r21.bind(r22)(r20);
 1063397:                             _env_r19_slot8 = r20;
 1063398:                             r19 = _env_r19_slot8;
 1063399:                             r19 = r19.length;
 1063400:                             if(!(r19 !== r18)) { _fun34919_ip = 710; continue _fun34919 }
 1063401: case 477:
 1063402:                             r19 = _closure1_slot4;
 1063403:                             r23 = _env_r19_slot6;
 1063404:                             r22 = r23.decode;
 1063405:                             r21 = _env_r19_slot8;
 1063406:                             r20 = {'stream': true};
 1063407:                             r20 = r22.bind(r23)(r21, r20);
 1063408:                             _env_r19_slot9 = r20;
 1063409:                             r21 = _env_r19_slot5;
 1063410:                             r20 = _env_r19_slot9;
 1063411:                             r21 = r21 + r20;
 1063412:                             r20 = r21.split;
 1063413:                             r20 = r20.bind(r21)(r13);
 1063414:                             _env_r19_slot10 = r20;
 1063415:                             r20 = _env_r19_slot2;
 1063416:                             r20 = r20.offset;
 1063417:                             r19 = _env_r19_slot3;
 1063418:                             if(!(r20 !== r19)) { _fun34919_ip = 598; continue _fun34919 }
 1063419: case 555:
 1063420:                             r19 = _closure1_slot4;
 1063421:                             r20 = _env_r19_slot10;
 1063422:                             r19 = r20.pop;
~~~

#### Match 3: line 1353751

~~~text
 1353746:                             if(r45) { _fun35670_ip = 748; continue _fun35670 }
 1353747: case 606:
 1353748:                             r45 = _closure1_slot9;
 1353749:                             r46 = _closure1_slot8;
 1353750:                             r48 = _env_r45_slot4;
 1353751:                             r47 = r48.readBytesSync;
 1353752:                             r51 = r25.Math;
 1353753:                             r50 = r51.min;
 1353754:                             r49 = _env_r46_slot7;
 1353755:                             r52 = _env_r45_slot9;
 1353756:                             r46 = _env_r45_slot12;
 1353757:                             r46 = r52 - r46;
 1353758:                             r46 = r50.bind(r51)(r49, r46);
 1353759:                             r46 = r47.bind(r48)(r46);
 1353760:                             _env_r45_slot13 = r46;
 1353761:                             r45 = _env_r45_slot13;
 1353762:                             r45 = r45.length;
 1353763:                             if(!(r45 !== r30)) { _fun35670_ip = 748; continue _fun35670 }
 1353764: case 679:
 1353765:                             r45 = _closure1_slot9;
 1353766:                             r48 = _closure1_slot8;
 1353767:                             r47 = _env_r48_slot31;
 1353768:                             r46 = _env_r45_slot0;
 1353769:                             r48 = _env_r48_slot4;
 1353770:                             r49 = r48.Buffer;
 1353771:                             r48 = r49.from;
 1353772:                             r45 = _env_r45_slot13;
 1353773:                             r45 = r48.bind(r49)(r45);
 1353774:                             r46 = r47.bind(r30)(r46, r45);
 1353775:                             _closure1_slot13 = r7;
 1353776:                             r2 = r5;
 1353777:                             _closure1_slot14 = r5;
 1353778: case 736: // try_end2
 1353779:                             r45 = {'value': null, 'done': false};
~~~

